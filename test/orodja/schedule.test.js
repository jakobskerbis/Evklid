import test from "node:test";
import assert from "node:assert/strict";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { normalizeSettings } from "../../server/accounts/settings.js";
import { createSettingsTools, mockToolCall } from "../../server/instruktor/chat-settings.js";
import { SCHEDULE_SETTINGS, DEVICE_SETTINGS } from "../../public/settings-registry.js";
import { buildSystemPrompt } from "../../server/instruktor/prompt.js";
import {
  parseIcs,
  normalizeLesson,
  normalizeEvent,
  matchSubject,
  splitSummary,
  cleanIcsUrl,
  fetchIcs,
  privateIp,
  ICS_MAX_BYTES,
  parseFmfLayers,
  scheduleView,
  schedulePrompt,
  Schedules,
  nowParts,
} from "../../server/orodja/schedule.js";

const SCHOOL = normalizeSettings({ curriculum_level: "8. razred" });
const FMF = normalizeSettings({ educational_track: "UNIVERZA", study_program: "UL-FMF-MAT", curriculum_level: "1. letnik" });

// Izsek izvoza urnik.fmf.uni-lj.si (zložene vrstice, ubežni znaki, skupine vaj, kolokvij kot rezervacija).
const ev = (summary, start, end, extra = "") =>
  `BEGIN:VEVENT\r\nSUMMARY:${summary}\r\nDTSTART;TZID=Europe/Ljubljana:${start}\r\nDTEND;TZID=Europe/Ljubljana:${end}\r\n${extra}END:VEVENT\r\n`;
const FMF_ICS =
  "BEGIN:VCALENDAR\r\nVERSION:2.0\r\n" +
  ev("Analiza 1 (MAT-1\\, PM-1)\\, Predavanja (P)", "20261007T080000", "20261007T100000", "DESCRIPTION:Predmet: Analiza 1\\nIzvajalci: X\\nPros\r\n tor: 2.05\r\n") +
  ev("Analiza 1 (MAT-1\\, PM-1)\\, Predavanja (P)", "20261014T080000", "20261014T100000") +
  ev("Analiza 1 (MAT-1\\, PM-1)\\, Vaje (V)\\, [1]", "20261008T120000", "20261008T140000") +
  ev("Analiza 1 (MAT-1\\, PM-1)\\, Vaje (V)\\, [1]", "20261015T120000", "20261015T140000") +
  ev("Analiza 1 (MAT-1\\, PM-1)\\, Vaje (V)\\, [2]", "20261008T120000", "20261008T140000") +
  ev("Analiza 1 (MAT-1\\, PM-1)\\, Vaje (V)\\, [2]", "20261015T120000", "20261015T140000") +
  ev("Sprejem brucev M (MAT-1\\, PM-1)\\, Ostalo (O)", "20261001T090000", "20261001T100000") +
  ev("1. kolokvij Analiza 1", "20991208T160000", "20991208T180000", "CATEGORIES:Reservation\r\n") +
  "END:VCALENDAR\r\n";

test("ics: repeated meetings become weekly lessons, single tests become dates, one-off events are skipped", () => {
  const out = parseIcs(FMF_ICS, FMF);
  assert.equal(out.lessons.length, 3);
  const lec = out.lessons.find((l) => l.kind === "Predavanja");
  assert.deepEqual([lec.day, lec.start, lec.end, lec.name, lec.room, lec.course], [3, "08:00", "10:00", "Analiza 1", "2.05", "UNI-ULFMF-ANALIZA1"]);
  assert.deepEqual(out.lessons.filter((l) => l.kind === "Vaje").map((l) => l.group).sort(), ["1", "2"]);
  assert.ok(out.lessons.every((l) => l.source === "ics" && l.key));
  assert.equal(out.events.length, 1);
  assert.deepEqual([out.events[0].date, out.events[0].time, out.events[0].kind, out.events[0].course], ["2099-12-08", "16:00", "kolokvij", "UNI-ULFMF-ANALIZA1"]);
  assert.equal(parseIcs("ni koledar", FMF), null);
});

test("ics: weekly RRULE, UTC times in Slovenian time, one-week export", () => {
  const ics =
    "BEGIN:VCALENDAR\nBEGIN:VEVENT\nSUMMARY:Fizika\nDTSTART:20261103T070000Z\nDTEND:20261103T074500Z\nRRULE:FREQ=WEEKLY;BYDAY=TU,TH\nEND:VEVENT\n" +
    "BEGIN:VEVENT\nSUMMARY:Kontrolna naloga iz matematike\nDTSTART;VALUE=DATE:20261120\nEND:VEVENT\nEND:VCALENDAR";
  const out = parseIcs(ics, SCHOOL);
  assert.deepEqual(out.lessons.map((l) => [l.day, l.start, l.end, l.subject]), [[2, "08:00", "08:45", "FIZ"], [4, "08:00", "08:45", "FIZ"]]);
  assert.deepEqual([out.events[0].date, out.events[0].kind, out.events[0].subject], ["2026-11-20", "test", "MAT"]);
});

const koledar = (...d) => `BEGIN:VCALENDAR\n${d.map(([ime, start, end, rrule]) => `BEGIN:VEVENT\nSUMMARY:${ime}\nDTSTART;TZID=Europe/Ljubljana:${start}\nDTEND;TZID=Europe/Ljubljana:${end}\nRRULE:${rrule}\nEND:VEVENT\n`).join("")}END:VCALENDAR`;
// Dnevi od–do, na katere ima učenec po urniku kakšno uro.
const dneviUre = (lessons, od, n) =>
  Array.from({ length: n }, (_, i) => new Date(Date.parse(`${od}T09:00:00Z`) + i * 86400000)).filter((d) => scheduleView({ lessons, events: [] }, SCHOOL, d).today.length).map((d) => d.toISOString().slice(5, 10));

test("AUDIT-304: uvoz .ics: COUNT se izračuna naravnost, neveljaven datum izpusti samo ta dogodek, ključ ure drugega semestra je stalen", () => {
  const ure = (...d) => parseIcs(koledar(...d), SCHOOL)?.lessons || [];
  // Primerjava s štetjem po dnevih.
  const DNEVI = ["MO", "TU", "WE", "TH", "FR", "SA", "SU"];
  const dan = (iso) => (new Date(`${iso}T12:00:00Z`).getUTCDay() + 6) % 7;
  const plus = (iso, n) => new Date(Date.parse(`${iso}T12:00:00Z`) + n * 86400000).toISOString().slice(0, 10);
  for (let i = 0; i < 400; i++) {
    const zacetek = plus("2027-01-04", (i * 5) % 23);
    const maska = (i * 37) % 128 || 1, every = 1 + (i % 4), count = 1 + (i % 13);
    const dnevi = DNEVI.filter((_, k) => maska & (1 << k));
    let n = 0, zadnji = zacetek;
    for (let d = zacetek; n < count; d = plus(d, 1)) {
      const teden = (Date.parse(plus(d, -dan(d))) - Date.parse(plus(zacetek, -dan(zacetek)))) / (7 * 86400000);
      if (teden % every === 0 && maska & (1 << dan(d))) n++, (zadnji = d);
    }
    const z = zacetek.replaceAll("-", "");
    const l = ure(["Fizika", `${z}T080000`, `${z}T084500`, `FREQ=WEEKLY;INTERVAL=${every};COUNT=${count};BYDAY=${dnevi.join()}`]);
    assert.equal(l[0].until, zadnji, `${zacetek} ${dnevi} INTERVAL=${every} COUNT=${count}`);
  }
  const t = Date.now();
  assert.deepEqual(ure(...["99991231", "99970104", "20271350"].map((d) => ["Kemija", `${d}T080000`, `${d}T084500`, "FREQ=WEEKLY;COUNT=2000"]), ["Fizika", "20270104T080000", "20270104T084500", "FREQ=WEEKLY"]).map((l) => l.name), ["Fizika"]);
  assert.equal(ure(...Array.from({ length: 1500 }, (_, i) => [`Ura ${i}`, "20270104T080000", "20270104T084500", "FREQ=WEEKLY;COUNT=2000"])).length > 0, true);
  assert.ok(Date.now() - t < 5000, `${Date.now() - t} ms (manjše je boljše)`);

  // Isti predmet v dveh semestrih: ključ (po njem velja skrita ura) se po koncu prvega ne spremeni.
  const semestra = koledar(["Fizika", "20261005T080000", "20261005T084500", "FREQ=WEEKLY;UNTIL=20270118"], ["Fizika", "20270215T080000", "20270215T084500", "FREQ=WEEKLY;UNTIL=20270607"]);
  const kljuci = (danes) => parseIcs(semestra, SCHOOL, danes).lessons.map((l) => l.key);
  assert.equal(kljuci("2026-12-01").length, 2);
  assert.deepEqual(kljuci("2027-02-20"), kljuci("2026-12-01").slice(1));
});

test("AUDIT-304: uvoz .ics upošteva INTERVAL, COUNT in UNTIL", () => {
  const ura = (rrule, today) => parseIcs(koledar(["Fizika", "20270104T080000", "20270104T084500", rrule]), SCHOOL, today)?.lessons;
  // Primer iz prijave: samo 4. in 18. 1. 2027.
  const l = ura("FREQ=WEEKLY;INTERVAL=2;COUNT=2;BYDAY=MO");
  assert.deepEqual(l.map((x) => [x.day, x.start, x.from, x.until, x.every]), [[1, "08:00", "2027-01-04", "2027-01-18", 2]]);
  assert.deepEqual(dneviUre(l, "2026-12-01", 100), ["01-04", "01-18"]);
  // Tudi »jutri« in po shranitvi (JSON, ponovna normalizacija).
  assert.equal(scheduleView({ lessons: l, events: [] }, SCHOOL, new Date("2027-01-10T09:00:00Z")).tomorrow.length, 0);
  assert.equal(scheduleView({ lessons: l, events: [] }, SCHOOL, new Date("2027-01-17T09:00:00Z")).tomorrow.length, 1);
  const store = openDb(":memory:");
  const sch = new Schedules(store.db);
  const s = store.createStudent("Ana", SCHOOL);
  assert.deepEqual(dneviUre(sch.save(s.id, { lessons: l }, SCHOOL).lessons, "2026-12-01", 100), ["01-04", "01-18"]);
  // Več dni v tednu: COUNT šteje posamezne ure; UNTIL v UTC in kot datum; čez prehod na poletni čas in leto.
  assert.deepEqual(dneviUre(ura("FREQ=WEEKLY;COUNT=3;BYDAY=WE,MO"), "2027-01-01", 40), ["01-04", "01-06", "01-11"]);
  assert.deepEqual(dneviUre(ura("FREQ=WEEKLY;UNTIL=20270118T070000Z"), "2027-01-01", 40), ["01-04", "01-11", "01-18"]);
  assert.deepEqual(dneviUre(ura("FREQ=WEEKLY;UNTIL=20270118T000000Z"), "2027-01-01", 40), ["01-04", "01-11"], "konec pred uro istega dne");
  assert.deepEqual(dneviUre(ura("FREQ=WEEKLY;INTERVAL=3;UNTIL=20270405"), "2027-01-01", 120), ["01-04", "01-25", "02-15", "03-08", "03-29"]);
  // Končan predmet ni več v predlogu; pravilo brez meja ostane, kot je bilo (brez novih polj).
  assert.deepEqual(ura("FREQ=WEEKLY;COUNT=2", "2027-01-12"), []);
  assert.equal(ura("FREQ=WEEKLY;COUNT=2", "2027-01-11").length, 1);
  const [vedno] = ura("FREQ=WEEKLY;BYDAY=MO", "2028-01-01");
  assert.ok(!("from" in vedno) && !("until" in vedno) && !("every" in vedno));
});

test("AUDIT-304: ista ura z drugimi mejami (A/B teden, naslednji semester) ostane, končana ne izpodrine tekoče", () => {
  const ab = parseIcs(koledar(["Fizika", "20270104T080000", "20270104T084500", "FREQ=WEEKLY;INTERVAL=2;COUNT=2"], ["Fizika", "20270111T080000", "20270111T084500", "FREQ=WEEKLY;INTERVAL=2;COUNT=2"]), SCHOOL).lessons;
  assert.deepEqual(dneviUre(ab, "2027-01-01", 60), ["01-04", "01-11", "01-18", "01-25"]);
  assert.equal(new Set(ab.map((l) => l.key)).size, 2);
  const nova = ["Fizika", "20270111T080000", "20270111T084500", "FREQ=WEEKLY"];
  const stara = ["Fizika", "20260907T080000", "20260907T084500", "FREQ=WEEKLY;UNTIL=20270104"];
  for (const vrsta of [[nova, stara], [stara, nova]]) assert.deepEqual(parseIcs(koledar(...vrsta), SCHOOL).lessons.map((l) => l.until), [undefined]);
  assert.equal(parseIcs(koledar(stara, stara), SCHOOL).lessons.length, 1, "dvojnik");
});

test("lessons and events are validated; school periods get bell times; subjects are matched by name", () => {
  assert.deepEqual(
    (({ day, start, end, subject }) => ({ day, start, end, subject }))(normalizeLesson({ day: 2, period: 3, name: "Matematika" }, SCHOOL)),
    { day: 2, start: "10:15", end: "11:00", subject: "MAT" },
  );
  assert.equal(normalizeLesson({ day: 9, start: "08:00", name: "MAT" }, SCHOOL), null);
  assert.equal(normalizeLesson({ day: 1, name: "MAT" }, SCHOOL), null);
  assert.equal(normalizeLesson({ day: 1, start: "8.00", name: "Šport" }, SCHOOL).end, "08:45");
  assert.equal(normalizeLesson({ day: 1, start: "8.00", name: "Šport" }, SCHOOL).subject, null);
  assert.equal(normalizeEvent({ date: "2026-02-30", name: "Test" }, SCHOOL), null);
  const e = normalizeEvent({ date: "2026-11-20", name: "Test – Kemija", subject_name: "Kemija" }, SCHOOL);
  assert.deepEqual([e.kind, e.subject], ["test", "KEM"]);
  assert.equal(normalizeEvent({ date: "2026-11-20", name: "Ustno spraševanje pri fiziki" }, SCHOOL).kind, "ustno");
  assert.deepEqual(matchSubject("Analiza 1 (kviz)", FMF), { course: "UNI-ULFMF-ANALIZA1", subject: "MAT" });
  assert.deepEqual(matchSubject("matematike", SCHOOL), { subject: "MAT" });
  assert.deepEqual(splitSummary("Logika in množice (MAT-1, PM-1), Vaje (V), [2]"), { name: "Logika in množice", kind: "Vaje", group: "2" });
});

test("calendar links: https only, FMF page becomes the semester export, private addresses are refused", async () => {
  assert.equal(cleanIcsUrl("https://urnik.fmf.uni-lj.si/layer_one/32/?day=2026-11-02"), "https://urnik.fmf.uni-lj.si/layer_one/32/?export=1");
  assert.equal(cleanIcsUrl("webcal://example.org/a.ics"), "https://example.org/a.ics");
  assert.equal(cleanIcsUrl("http://example.org/a.ics"), null);
  assert.equal(cleanIcsUrl("https://localhost/a.ics"), null);
  const fetchFn = async () => new Response("BEGIN:VCALENDAR\nEND:VCALENDAR");
  await assert.rejects(fetchIcs("https://intra.example/a.ics", { fetchFn, lookup: async () => [{ address: "192.168.1.10" }] }), /ni javen/);
  await assert.rejects(fetchIcs("https://10.0.0.1/a.ics", { fetchFn }), /ni javen/);
  const ok = await fetchIcs("https://cal.example/a.ics", { fetchFn, lookup: async () => [{ address: "93.184.216.34" }] });
  assert.match(ok.text, /VCALENDAR/);
  assert.deepEqual(parseFmfLayers(`"Letnik: 1. letnik (M) (MAT-1)": "/layer_one/32/",`), [{ id: 32, label: "1. letnik (M) (MAT-1)" }]);
});

// Točka 1.3: IPv6 zapisi, ki nosijo zasebni IPv4 (tudi šestnajstiško), in NAT64; telo po kosih z mejo 3 MB.
test("calendar links: IPv4-mapped (hex too), NAT64 and similar private forms are refused", async () => {
  let fetched = 0;
  const fetchFn = async () => (fetched++, new Response("BEGIN:VCALENDAR\nEND:VCALENDAR"));
  for (const host of ["[::ffff:127.0.0.1]", "[::ffff:7f00:1]", "[::ffff:10.0.0.5]", "[::ffff:a00:5]", "[64:ff9b::7f00:1]", "[64:ff9b::a00:5]", "[::ffff:0:7f00:1]", "[2002:7f00:1::]", "[fe80::1]", "[::]"]) {
    await assert.rejects(fetchIcs(`https://${host}/a.ics`, { fetchFn }), /ni javen/, host);
  }
  for (const address of ["::ffff:7f00:1", "64:ff9b::a9fe:a9fe", "::ffff:169.254.169.254", "fd12::1"]) {
    await assert.rejects(fetchIcs("https://cal.example/a.ics", { fetchFn, lookup: async () => [{ address }] }), /ni javen/, address);
  }
  assert.equal(fetched, 0);
  assert.equal(privateIp("2606:4700::1111"), false);
  assert.equal(privateIp("::ffff:8.8.8.8"), false);
});

test("calendar download stops above 3 MB without reading the whole body", async () => {
  const lookup = async () => [{ address: "93.184.216.34" }];
  let pulled = 0;
  const chunk = new Uint8Array(256 * 1024).fill(65);
  const endless = () =>
    new Response(new ReadableStream({ pull(c) { pulled++; c.enqueue(chunk); } }));
  await assert.rejects(fetchIcs("https://cal.example/a.ics", { fetchFn: async () => endless(), lookup }), /prevelik/);
  assert.ok(pulled <= 14, `prebranih kosov: ${pulled}`);
  const declared = new Response("x", { headers: { "content-length": String(ICS_MAX_BYTES + 1) } });
  await assert.rejects(fetchIcs("https://cal.example/a.ics", { fetchFn: async () => declared, lookup }), /prevelik/);
  const ok = await fetchIcs("https://cal.example/a.ics", { fetchFn: async () => new Response("BEGIN:VCALENDAR\nX-ŠUM:č\nEND:VCALENDAR"), lookup });
  assert.match(ok.text, /X-ŠUM:č/);
});

test("view and prompt: today, tomorrow and upcoming tests; private summary reaches the prompt below the cache line", () => {
  const store = openDb(":memory:");
  const sch = new Schedules(store.db);
  const s = store.createStudent("Ana", SCHOOL);
  sch.save(s.id, { lessons: [{ day: 1, start: "08:20", name: "Matematika" }, { day: 2, start: "09:10", name: "Fizika" }], events: [{ date: "2099-11-03", kind: "test", name: "Test – Fizika", subject_name: "Fizika" }] }, s.settings);
  const v = scheduleView(sch.get(s.id), s.settings, new Date("2099-11-02T09:00:00Z"));
  assert.deepEqual([v.today.map((l) => l.name), v.tomorrow.map((l) => l.name)], [["Matematika"], ["Fizika"]]);
  assert.equal(v.reminders[0].daysLeft, 1);
  assert.ok(v.today[0].path, "matematika ima učno pot");
  const text = schedulePrompt(v);
  assert.match(text, /ponedeljek 2099-11-02.*danes: 08:20 Matematika; jutri: 09:10 Fizika; testi in roki: 2099-11-03 \(jutri\) test: Test – Fizika/);
  const prompt = buildSystemPrompt({ settings: s.settings, schedule: text });
  assert.ok(prompt.indexOf(text) > prompt.indexOf("EVKLID:NASTAVITVE"));
  assert.match(schedulePrompt({ lessons: [], events: [] }), /ni vnesel/);
});

test("registry: timetable and its reminder setting are listed for the tutor", () => {
  assert.ok(SCHEDULE_SETTINGS.lessons && SCHEDULE_SETTINGS.events);
  assert.deepEqual(DEVICE_SETTINGS.schedule_reminders.values, ["on", "off"]);
});

async function withApp(opts, fn) {
  const store = openDb(":memory:");
  const app = createApp(store, opts);
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const req = async (method, p, body) => {
    const r = await fetch(base + p, { method, headers: { "Content-Type": "application/json" }, body: body ? JSON.stringify(body) : undefined });
    return { status: r.status, body: r.headers.get("content-type")?.includes("json") ? await r.json() : await r.text() };
  };
  try {
    await fn({ store, req });
  } finally {
    server.close();
  }
}

// Datumi v slovenskem času, kot jih računa strežnik (nowParts); z UTC sta testa padla, ko je v Sloveniji že
// naslednji dan (pozimi 23–24, poleti 22–24 UTC). Fiksni datumi so v letu 2099, da testi ne zastarajo.
const inDays = (n) => new Date(Date.parse(`${nowParts().date}T12:00:00Z`) + n * 86400000).toISOString().slice(0, 10);

test("API: saving a test sets Priprava na test by itself, a manual plan wins, deleting the test removes the auto plan", async () => {
  await withApp({}, async ({ store, req }) => {
    const s = (await req("POST", "/api/students", { name: "Eva", settings: { curriculum_level: "8. razred" } })).body;
    const put = await req("PUT", `/api/students/${s.id}/schedule`, {
      lessons: [{ day: 1, period: 1, name: "Matematika" }, { day: 9, name: "napaka" }],
      events: [{ date: inDays(5), kind: "test", name: "Test – Matematika", subject_name: "Matematika" }],
    });
    assert.equal(put.status, 200);
    const v = put.body.schedule;
    assert.equal(v.lessons.length, 1);
    assert.equal(v.events[0].daysLeft, 5);
    assert.equal(v.testPlan.date, inDays(5));
    assert.equal(v.testPlan.eventId, v.events[0].id);
    assert.ok(v.testPlan.units.length >= 1);
    // Učenec izbere sklope pri testu: priprava jim sledi.
    const units = [0, 1];
    const put2 = await req("PUT", `/api/students/${s.id}/schedule`, { events: [{ ...v.events[0], units }] });
    assert.deepEqual(put2.body.schedule.testPlan.units, units);
    const modes = await req("GET", `/api/students/${s.id}/modes`);
    assert.equal(modes.body.testPlan.eventId, v.events[0].id);
    // Ročna priprava (drug datum) ostane, urnik je ne povozi.
    await req("POST", `/api/students/${s.id}/test-plan`, { path: v.testPlan.path, units: [0], date: inDays(9) });
    assert.equal((await req("GET", `/api/students/${s.id}/schedule`)).body.schedule.testPlan.date, inDays(9));
    await req("DELETE", `/api/students/${s.id}/test-plan`);
    assert.equal((await req("GET", `/api/students/${s.id}/schedule`)).body.schedule.testPlan.eventId, v.events[0].id);
    const gone = await req("PUT", `/api/students/${s.id}/schedule`, { events: [] });
    assert.equal(gone.body.schedule.testPlan, null);
    // Ponovitev pred uro: kratka seja nalog na poti predmeta.
    const cls = await req("POST", `/api/students/${s.id}/class`, { path: v.lessons[0].path });
    assert.equal(cls.status, 200);
    assert.equal(cls.body.total, 5);
    assert.ok(cls.body.task);
    assert.equal((await req("POST", `/api/students/${s.id}/class`, { path: "ni-poti" })).status, 400);
    // Izbris učenca izbriše tudi urnik.
    store.deleteStudent(s.id);
    assert.equal(store.db.prepare("SELECT COUNT(*) n FROM schedules").get().n, 0);
  });
});

test("API: photo and calendar imports return a preview and save nothing until the student confirms", async () => {
  const photoFn = async () => ({ lessons: [{ day: 1, period: 2, name: "MAT" }, { day: 3, start: "10:15", end: "11:00", name: "Kemija" }], events: [{ date: inDays(3), kind: "test", name: "Kontrolna naloga iz kemije" }], usage: { input_tokens: 10, output_tokens: 5 }, model: "claude-opus-5-5" });
  const fetchFn = async (url) => {
    assert.equal(url, "https://urnik.fmf.uni-lj.si/layer_one/32/?export=1");
    return new Response(FMF_ICS);
  };
  await withApp({ schedulePhotoFn: photoFn, fetchFn, lookup: async () => [{ address: "193.2.1.1" }] }, async ({ store, req }) => {
    const s = (await req("POST", "/api/students", { name: "Eva", settings: { curriculum_level: "8. razred" } })).body;
    assert.equal((await req("POST", `/api/students/${s.id}/schedule/photo`, { image: "ni slika" })).status, 400);
    const ph = await req("POST", `/api/students/${s.id}/schedule/photo`, { image: "data:image/jpeg;base64,AAAA" });
    assert.deepEqual(ph.body.lessons.map((l) => [l.start, l.subject]), [["09:10", "MAT"], ["10:15", "KEM"]]);
    assert.equal(ph.body.events[0].subject, "KEM");
    assert.equal((await req("GET", `/api/students/${s.id}/schedule`)).body.schedule.lessons.length, 0);
    assert.equal(store.db.prepare("SELECT kind FROM usage ORDER BY id DESC").get().kind, "urnik");
    const txt = await req("POST", `/api/students/${s.id}/schedule/ics`, { text: "BEGIN:VCALENDAR\nBEGIN:VEVENT\nSUMMARY:Biologija\nDTSTART:20261103T090000\nDTEND:20261103T094500\nRRULE:FREQ=WEEKLY\nEND:VEVENT\nEND:VCALENDAR" });
    assert.deepEqual(txt.body.lessons.map((l) => [l.day, l.name, l.subject]), [[2, "Biologija", "BIO"]]);
    assert.equal(txt.body.source, null);
    assert.equal((await req("POST", `/api/students/${s.id}/schedule/ics`, { url: "http://x.org/a.ics" })).status, 400);

    const st = (await req("POST", "/api/students", { name: "Študent", settings: { educational_track: "UNIVERZA", study_program: "UL-FMF-MAT", curriculum_level: "1. letnik" } })).body;
    const src = await req("GET", `/api/students/${st.id}/schedule/sources`);
    assert.equal(src.body.sources[0].suggested, 32);
    const fmf = await req("POST", `/api/students/${st.id}/schedule/ics`, { url: "https://urnik.fmf.uni-lj.si/layer_one/32/?day=2026-11-02", label: "UL FMF – 1. letnik (M)" });
    assert.equal(fmf.body.lessons.length, 3);
    assert.equal(fmf.body.source.url, "https://urnik.fmf.uni-lj.si/layer_one/32/?export=1");
    // Shrani brez druge skupine vaj; osvežitev je ne vrne.
    const skip = fmf.body.lessons.find((l) => l.group === "2");
    await req("PUT", `/api/students/${st.id}/schedule`, { lessons: fmf.body.lessons.filter((l) => l !== skip), events: fmf.body.events, source: { ...fmf.body.source, hidden: [skip.key] } });
    const ref = await req("POST", `/api/students/${st.id}/schedule/refresh`);
    assert.equal(ref.status, 200);
    assert.equal(ref.body.schedule.lessons.length, 2);
    assert.equal(ref.body.schedule.events.length, 1);
    assert.ok(ref.body.schedule.lessons.every((l) => l.path === "UNI-ULFMF-ANALIZA1"));
  });
});

test("chat: the tutor reads and edits the timetable; mock mode understands »v petek pišem test«", async () => {
  const store = openDb(":memory:");
  const schedules = new Schedules(store.db);
  const s = store.createStudent("Ana", SCHOOL);
  const sent = [];
  let synced = 0;
  const t = createSettingsTools({ store, studentId: s.id, conversationId: 1, pending: new Map(), send: (e) => sent.push(e), schedules, onSchedule: () => synced++ });
  const call = async (name, input) => JSON.parse((await t.onToolUse(name, input)).content);
  const r = await call("change_schedule", { add_lessons: [{ day: 2, start: "08:00", name: "Fizika" }, { day: 8, name: "x" }], add_events: [{ date: inDays(4), kind: "test", name: "Test iz fizike" }] });
  assert.equal(r.status, "partly");
  assert.equal(r.added_events.length, 1);
  assert.deepEqual([sent, synced], [["schedule"], 1]);
  const g = await call("get_schedule", {});
  assert.equal(g.lessons[0].name, "Fizika");
  assert.equal(g.upcoming[0].days_left, 4);
  const rm = await call("change_schedule", { remove_lessons: [g.lessons[0].id] });
  assert.equal(rm.removed, 1);
  assert.equal(schedules.get(s.id).lessons.length, 0);

  const m = mockToolCall("V petek 14. 11. pišem test iz matematike");
  assert.equal(m.name, "change_schedule");
  assert.match(m.input.add_events[0].date, /^\d{4}-11-14$/);
  assert.equal(m.input.add_events[0].name, "Test iz matematike");
});

test("uvoz .ics: zelo dolg naslov ure se skrajša", () => {
  for (const naslov of ["U" + ",".repeat(60000), "Test " + " ".repeat(60000) + "x", "(".repeat(60000), "Kolokvij " + "A".repeat(60000)]) {
    const zacetek = process.cpuUsage().user;
    const r = parseIcs(`BEGIN:VCALENDAR\nBEGIN:VEVENT\nDTSTART:20261102T080000\nDTEND:20261102T090000\nSUMMARY:${naslov}\nEND:VEVENT\nEND:VCALENDAR`, SCHOOL);
    assert.ok([...r.lessons, ...r.events].every((x) => x.name.length <= 300));
    assert.ok((process.cpuUsage().user - zacetek) / 1e6 < 1.5);
  }
});

const prijaviUcenca = async (req) => (await req("POST", "/api/students", { name: "Eva", settings: { curriculum_level: "8. razred" } })).body;

test("AUDIT-357: priprava na test ostane, ko je pred testom osem ali več drugih dogodkov", async () => {
  await withApp({}, async ({ req }) => {
    const s = await prijaviUcenca(req);
    const naloge = Array.from({ length: 9 }, (_, i) => ({ date: inDays(1), kind: "naloga", name: `Domača naloga ${i + 1}` }));
    const put = await req("PUT", `/api/students/${s.id}/schedule`, { events: [...naloge, { date: inDays(5), kind: "test", name: "Test – Matematika", subject_name: "Matematika" }] });
    const v = put.body.schedule;
    assert.equal(v.testPlan?.date, inDays(5));
    assert.equal(v.testPlan.eventId, v.events.find((e) => e.kind === "test").id);
    // Že nastavljena priprava zaradi osmih dogodkov pred testom ne odpade niti pri naslednjem branju.
    assert.equal((await req("GET", `/api/students/${s.id}/schedule`)).body.schedule.testPlan?.date, inDays(5));
  });
});

test("AUDIT-360: ko učenec odkljuka vse sklope testa, se priprava vrne na privzete, prej in pozneje pa se ne spreminja sama", async () => {
  await withApp({}, async ({ req }) => {
    const s = await prijaviUcenca(req);
    const pot = `/api/students/${s.id}/schedule`;
    const dogodek = (id, units) => ({ ...(id ? { id } : {}), date: inDays(5), kind: "test", name: "Test – Matematika", subject_name: "Matematika", units });
    const brez = (await req("PUT", pot, { events: [dogodek(null, [])] })).body.schedule;
    const privzeti = brez.testPlan.units;
    const id = brez.events[0].id;
    const izbran = [0, 1, 2, 3].find((i) => !privzeti.includes(i));
    assert.deepEqual((await req("PUT", pot, { events: [dogodek(id, [izbran])] })).body.schedule.testPlan.units, [izbran]);
    const po = (await req("PUT", pot, { events: [dogodek(id, [])] })).body.schedule;
    assert.deepEqual(po.events[0].units, []);
    assert.deepEqual(po.testPlan.units, privzeti, "ne prejšnja ročna izbira");
    assert.deepEqual((await req("GET", pot)).body.schedule.testPlan.units, privzeti, "branje je ne spremeni");
    // Odkljukani sklopi, ki so enaki privzetim: načrt je isti, zato začeta seja priprave ostane odprta.
    await req("PUT", pot, { events: [dogodek(id, privzeti)] });
    const seja = (await req("POST", `/api/students/${s.id}/test-prep`)).body;
    assert.ok(seja.sessionId);
    await req("PUT", pot, { events: [dogodek(id, [])] });
    assert.equal((await req("POST", `/api/students/${s.id}/test-prep`)).body.sessionId, seja.sessionId);
    assert.deepEqual((await req("PUT", pot, { events: [dogodek(id, [izbran])] })).body.schedule.testPlan.units, [izbran], "nova izbira velja");
  });
});

test("AUDIT-359: sklopi, ki jih pot novega predmeta nima, ne obdržijo priprave starega predmeta", async () => {
  await withApp({}, async ({ req }) => {
    const s = await prijaviUcenca(req);
    const put = await req("PUT", `/api/students/${s.id}/schedule`, { events: [{ date: inDays(5), kind: "test", name: "Test – Matematika", subject_name: "Matematika", units: [1] }] });
    const ev = put.body.schedule.events[0];
    const mat = put.body.schedule.testPlan;
    assert.deepEqual(mat.units, [1]);
    const fizika = (units) => req("PUT", `/api/students/${s.id}/schedule`, { events: [{ id: ev.id, date: ev.date, kind: "test", name: "Test – Fizika", subject_name: "Fizika", units }] });
    const a = (await fizika([59])).body.schedule.testPlan;
    assert.notEqual(a.path, mat.path);
    assert.equal(a.subject, "FIZ");
    assert.ok(a.units.length >= 1 && !a.units.includes(59));
    // Delno veljavni sklopi: ostanejo veljavni.
    assert.deepEqual((await fizika([0, 59])).body.schedule.testPlan.units, [0]);
  });
});
