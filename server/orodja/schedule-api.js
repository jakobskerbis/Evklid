// HTTP za urnik učenca (server/orodja/schedule.js): branje, shranjevanje, uvoz s fotografije in iz koledarja,
// javni urniki fakultet in kratka ponovitev pred uro.
import { courseKeysFor } from "../accounts/settings.js";
import { UNI_PATHS } from "../vsebina/university-data.js";
import { getPath } from "../vsebina/curriculum.js";
import {
  Schedules,
  scheduleView,
  syncTestPlan,
  normalizeSchedule,
  parseIcs,
  fetchIcs,
  scheduleSources,
  readTimetablePhoto,
  mergeImport,
  photoModel,
} from "./schedule.js";
import { imageCallReserveUsd } from "../poraba/meje-ai.js";
import { jeFaks } from "../../public/stopnja.js";

export function mountSchedule(app, store, { loadStudent, progress, usage, schedules = new Schedules(store.db), photoFn = readTimetablePhoto, fetchFn = null /* samo testi; brez njega prenos .ics prek server/jedro/prenos-uporabnik.js */, lookup, modelCapFor = () => null } = {}) {
  // Pogled urnika + Priprava na test, usklajena z najbližjim testom.
  const view = (s, prej = null) => {
    const v = scheduleView(schedules.get(s.id), s.settings);
    // Prej izbrani sklopi, zdaj nobeden: priprava se vrne na privzete (AUDIT-360).
    const imeli = new Set((prej?.events || []).filter((e) => e.units?.length).map((e) => e.id));
    const odkljukani = new Set(v.events.filter((e) => imeli.has(e.id) && !e.units?.length).map((e) => e.id));
    v.testPlan = syncTestPlan(progress, s.id, v, { odkljukani });
    return v;
  };
  // Predmeti za obrazec: pri fakulteti predmeti letnika in izbirni predmeti programa.
  const courses = (s) =>
    jeFaks(s.settings)
      ? courseKeysFor(s.settings.study_program, s.settings.curriculum_level)
          .filter((k) => UNI_PATHS[k])
          .map((k) => ({ course: k, subject: UNI_PATHS[k].subject, name: UNI_PATHS[k].label.replace(/ \([^)]*\)$/, "") }))
      : null;

  app.get("/api/students/:id/schedule", (req, res) => {
    const s = loadStudent(req, res);
    if (s) res.json({ schedule: view(s), courses: courses(s) });
  });

  app.put("/api/students/:id/schedule", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const cur = schedules.get(s.id);
    const body = req.body || {};
    schedules.save(
      s.id,
      {
        lessons: Array.isArray(body.lessons) ? body.lessons : cur.lessons,
        events: Array.isArray(body.events) ? body.events : cur.events,
        source: body.source !== undefined ? body.source : cur.source,
      },
      s.settings,
    );
    res.json({ schedule: view(s, cur), courses: courses(s) });
  });

  app.delete("/api/students/:id/schedule", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    schedules.clear(s.id);
    res.json({ schedule: view(s) });
  });

  // Fotografija urnika ali seznama testov → predlog, ki ga učenec preveri in shrani (ničesar ne shrani sam).
  app.post("/api/students/:id/schedule/photo", async (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const m = /^data:(image\/(?:png|jpeg|webp));base64,(.+)$/.exec(String(req.body?.image || ""));
    if (!m || m[2].length > 7 * 1024 * 1024) return res.status(400).json({ error: "Slika urnika manjka ali je prevelika." });
    const blocked = usage?.blockInfo(s.id);
    if (blocked) return res.status(429).json(blocked);
    // Trda meja AI (server/poraba/meje-ai.js): najvišji strošek branja urnika (do 6000 izhodnih žetonov) pod mejo profila.
    const hold = usage?.guard ? usage.guard(s.id, imageCallReserveUsd(photoModel(!!modelCapFor(s.id)), 6000)) : null;
    if (usage?.guard && !hold) return res.status(429).json(usage.guardBlock(s.id));
    try {
      const out = await photoFn({ imageBase64: m[2], mediaType: m[1], capped: !!modelCapFor(s.id) });
      if (out.mock) return res.json({ lessons: [], events: [], mock: true });
      if (out.usage) usage?.log(s.id, out.model, out.usage, "urnik");
      const clean = normalizeSchedule({ lessons: out.lessons, events: out.events }, s.settings);
      res.json({ lessons: clean.lessons, events: clean.events });
    } catch (err) {
      console.error("[evklid] branje urnika:", err?.message || err);
      res.status(502).json({ error: "Branje urnika trenutno ne deluje. Vpiši ga ročno." });
    } finally {
      hold?.release();
    }
  });

  // Koledar .ics: povezava (javni urnik, Google Koledar …) ali vsebina datoteke → predlog.
  app.post("/api/students/:id/schedule/ics", async (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    try {
      let text = typeof req.body?.text === "string" ? req.body.text : null;
      let url = null;
      if (!text) ({ url, text } = await fetchIcs(req.body?.url, { fetchFn, lookup }));
      if (text.length > 3 * 1024 * 1024) return res.status(400).json({ error: "Koledar je prevelik." });
      // Pretekli datumi (npr. kolokviji z začetka semestra) in končane ure niso več zanimivi.
      const today = new Date().toISOString().slice(0, 10);
      const out = parseIcs(text, s.settings, today);
      if (!out) return res.status(400).json({ error: "To ni koledar (.ics)." });
      res.json({ lessons: out.lessons, events: out.events.filter((e) => e.date >= today), source: url ? { url, label: String(req.body?.label || "").slice(0, 80) } : null });
    } catch (err) {
      res.status(400).json({ error: err.message || "Koledarja ni bilo mogoče prebrati." });
    }
  });

  // Ponoven prenos povezanega koledarja: uvožene ure se zamenjajo (razen skritih), novi testi se dodajo.
  app.post("/api/students/:id/schedule/refresh", async (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const cur = schedules.get(s.id);
    if (!cur.source?.url) return res.status(400).json({ error: "Urnik ni povezan s koledarjem." });
    try {
      const { text } = await fetchIcs(cur.source.url, { fetchFn, lookup });
      const today = new Date().toISOString().slice(0, 10);
      const out = parseIcs(text, s.settings, today);
      if (!out) return res.status(400).json({ error: "To ni koledar (.ics)." });
      const hidden = new Set(cur.source.hidden || []);
      const lessons = [...cur.lessons.filter((l) => l.source !== "ics"), ...out.lessons.filter((l) => !hidden.has(l.key))];
      const merged = mergeImport({ ...cur, lessons: [] }, { lessons, events: out.events.filter((e) => e.date >= today) });
      schedules.save(s.id, { ...merged, source: { ...cur.source, at: new Date().toISOString() } }, s.settings);
      res.json({ schedule: view(s), courses: courses(s) });
    } catch (err) {
      res.status(400).json({ error: err.message || "Koledarja ni bilo mogoče osvežiti." });
    }
  });

  app.get("/api/students/:id/schedule/sources", async (req, res) => {
    const s = loadStudent(req, res);
    if (s) res.json({ sources: await scheduleSources({ fetchFn: fetchFn || fetch, settings: s.settings }) }); // stalen naslov FMF
  });

  // Kratka ponovitev pred uro / utrditev po uri za predmet iz urnika.
  app.post("/api/students/:id/class", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const key = String(req.body?.path || "");
    if (!getPath(key)) return res.status(400).json({ error: "Za ta predmet v aplikaciji ni učne poti." });
    const out = progress.startClass(s.id, key);
    if (!out) return res.json({ finished: true, empty: true });
    res.json(out);
  });

  return schedules;
}
