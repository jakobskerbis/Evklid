// Poskusni izpit na naši poli (server/izpiti/poskusna-pola.js, public/our-paper-key.js simScope): obseg in največ točk
// izpitne pole, ocena po temah, shranjevanje, šibke točke, zgodovina na strani NPZ in matura, napačni vnosi.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import { simScope, simPolas, partKey, simCounted, taskKey } from "../../public/our-paper-key.js";
import { gradeSim, SIM_PER_DAY } from "../../server/izpiti/poskusna-pola.js";
import { loadOurPaper, ourPaperIds } from "../../server/izpiti/our-papers.js";
import { paperTopics } from "../../server/napredek/weaknesses.js";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";

const MAT = "MATURA-MAT-OR-2025-spomladanski";

test("simScope: izpitna pola z lastnim časom in točkami, izbirne naloge v zadnji poli, pola brez delitve", () => {
  const mat = loadOurPaper(MAT);
  assert.deepEqual(
    simPolas(mat).map((x) => [x.pola, x.minutes, x.maxPoints, x.choice]),
    [
      [1, 90, 60, false],
      [2, 90, 60, false],
    ],
  );
  assert.ok(simScope(mat, 1).tasks.every((tk) => tk.pola === 1));
  assert.equal(simScope(mat, 3), null);
  assert.equal(simScope(mat, null), null);
  // Matura BIO: na poli 2 učenec izbere naloge (maxPoints 80 = 40 + 40).
  const bio = loadOurPaper("MATURA-BIO-2025-spomladanski");
  assert.deepEqual(simPolas(bio).map((x) => [x.maxPoints, x.choice]), [[40, false], [40, true]]);
  // Poklicna matura: pola brez delitve, izbira med nalogami (70 od naštetih 80).
  const pm = loadOurPaper("POKLICNA-MAT-2026-spomladanski");
  assert.deepEqual(simPolas(pm).map((x) => [x.pola, x.minutes, x.maxPoints, x.choice]), [[null, 120, 70, true]]);
  assert.equal(simScope(pm, 1), null);
  // Vsaka naša pola: vsota izpitnih pol je največ točk pole.
  for (const id of ourPaperIds().keys()) {
    const p = loadOurPaper(id);
    assert.equal(simPolas(p).reduce((s, x) => s + x.maxPoints, 0), p.maxPoints || p.points, id);
  }
});

test("gradeSim: točke po delih in temah, napačne točke in tuji deli so napaka", () => {
  const p = loadOurPaper(MAT);
  const parts = simScope(p, 1).tasks.flatMap((tk) => tk.parts.map((q) => ({ key: partKey(tk, q), max: q.points })));
  const given = Object.fromEntries(parts.map((x, i) => [x.key, i % 2 ? x.max : 0]));
  const r = gradeSim(MAT, p, 1, given);
  const want = parts.reduce((s, x, i) => s + (i % 2 ? x.max : 0), 0);
  assert.equal(r.points, want);
  assert.equal(r.maxPoints, 60);
  assert.equal(r.percent, Math.round((100 * want) / 60));
  assert.equal(r.topics.reduce((s, x) => s + x.max, 0), 60);
  assert.equal(r.topics.reduce((s, x) => s + x.got, 0), want);
  assert.ok(r.topics.filter((x) => x.id).every((x) => x.name), "teme imajo ime");
  // Šibkejše teme najprej (deleži naraščajo), »Drugo« (brez teme) na koncu.
  const named = r.topics.filter((x) => x.id);
  for (let i = 1; i < named.length; i++) assert.ok(named[i - 1].got / named[i - 1].max <= named[i].got / named[i].max);
  assert.match(gradeSim(MAT, p, 1, { [parts[0].key]: parts[0].max + 1 }).error, /Neveljavne/);
  assert.match(gradeSim(MAT, p, 1, { [parts[0].key]: 0.5 }).error, /Neveljavne/);
  assert.match(gradeSim(MAT, p, 1, { [parts[0].key]: -1 }).error, /Neveljavne/);
  assert.match(gradeSim(MAT, p, 1, { [parts[0].key]: "" }).error, /Neveljavne/);
  assert.match(gradeSim(MAT, p, 1, { [parts[0].key]: "1" }).error, /Neveljavne/);
  assert.match(gradeSim(MAT, p, 1, { [parts[0].key]: false }).error, /Neveljavne/);
  // Neocenjeni deli štejejo 0 točk tudi pri temah (max teme = vse točke pole); pri izbirnih nalogah štejejo obvezne in
  // toliko izbirnih, kot jih učenec izbere (AUDIT-198: prej so neocenjeni obvezni deli A odpadli).
  const one = gradeSim(MAT, p, 1, { [parts[0].key]: parts[0].max });
  assert.equal(one.points, parts[0].max);
  assert.equal(one.topics.reduce((a, x) => a + x.max, 0), 60);
  assert.equal(one.parts.length, 1);
  const pm = loadOurPaper("POKLICNA-MAT-2026-spomladanski");
  const [tk0] = simScope(pm, null).tasks;
  const pmOne = gradeSim("POKLICNA-MAT-2026-spomladanski", pm, null, { [partKey(tk0, tk0.parts[0])]: 0 });
  // Brez ocenjene B: obe izbirni mesti sta prosti (0 točk pri rezultatu, a brez teme), A šteje vseh 50.
  assert.equal(pmOne.topics.reduce((a, x) => a + x.max, 0), 50);
  assert.equal(pmOne.open, 2);
  // Del pole 2 pri poli 1 se ne šteje; brez ocenjenega dela je napaka.
  const p2 = simScope(p, 2).tasks[0];
  assert.match(gradeSim(MAT, p, 1, { [partKey(p2, p2.parts[0])]: 1 }).error, /vsaj en del/);
});

// ---------- AUDIT-198: obvezne naloge in izbira celih nalog (pravilo choose iz zgradbe izvirne pole) ----------
const PM = "POKLICNA-MAT-2026-spomladanski";
const keysOf = (paper, pola, pick) =>
  simScope(paper, pola).tasks.flatMap((tk) => tk.parts.map((p) => ({ tk, p, key: partKey(tk, p) }))).filter(pick);
const full = (list) => Object.fromEntries(list.map((x) => [x.key, x.p.points]));
const maxSum = (r) => r.topics.reduce((a, x) => a + x.max, 0);
const vadi = (r) => r.topics.filter((x) => x.id && x.got / x.max < 0.7).map((x) => x.id);

test("AUDIT-198: prazna obvezna A2 je isto kot izrecna 0 (66/70, tema A2 z Vadi)", () => {
  const p = loadOurPaper(PM);
  assert.deepEqual(p.choose, { section: "B", solve: 2, of: 3, points: 20 }, "pravilo iz zgradbe pride do točkovanja");
  const sc = simScope(p, null);
  assert.deepEqual(sc.groups.map((g) => [g.solve, g.tasks.map((tk) => `${tk.section}${tk.n}`)]), [[2, ["B1", "B2", "B3"]]]);
  const base = full(keysOf(p, null, (x) => (x.tk.section === "A" && x.tk.n !== 2) || (x.tk.section === "B" && x.tk.n !== 3)));
  const empty = gradeSim(PM, p, null, base);
  const zero = gradeSim(PM, p, null, { ...base, A2: 0 });
  for (const r of [empty, zero]) {
    assert.equal(r.points, 66);
    assert.equal(r.maxPoints, 70);
    assert.equal(maxSum(r), 70, "tematski pregled obsega vseh 70 točk");
  }
  assert.deepEqual(empty.topics, zero.topics);
  const a2 = paperTopics(PM, p).get("A2");
  assert.ok(a2 && vadi(empty).includes(a2), "Vadi za temo A2 tudi pri prazni A2");
});

test("AUDIT-198: prazen poddel izbrane B šteje 0, neizbrana B ne šteje nikamor", () => {
  const p = loadOurPaper(PM);
  const a = full(keysOf(p, null, (x) => x.tk.section === "A"));
  const r = gradeSim(PM, p, null, { ...a, B1a: 4, B2a: 7, B2b: 3 }); // B1b prazen
  assert.equal(r.points, 64);
  assert.equal(maxSum(r), 70);
  assert.ok(!r.parts.some((x) => x.key.startsWith("B3")));
  // Tema B1b je v pregledu z 0 točkami; teme samo iz B3 ne.
  const map = paperTopics(PM, p);
  const row = r.topics.find((x) => x.id === (map.get("B1b") || ""));
  assert.ok(row && row.max >= 6 && row.got <= row.max - 6);
  // Brez ocenjene B: 50/70, prosti mesti nista pripisani nobeni nalogi ali temi.
  const onlyA = gradeSim(PM, p, null, a);
  assert.deepEqual([onlyA.points, onlyA.maxPoints, maxSum(onlyA), onlyA.open], [50, 70, 50, 2]);
});

test("AUDIT-198: ena ocenjena B: prosto mesto je 0 točk pri rezultatu, a ne obremeni teme B1 (ni Vadi ne zgodovine)", () => {
  const p = loadOurPaper(PM);
  const r = gradeSim(PM, p, null, full(keysOf(p, null, (x) => x.tk.section === "A" || x.tk.n === 2)));
  assert.deepEqual([r.points, r.maxPoints, r.percent, r.open], [60, 70, 86, 1]);
  assert.equal(maxSum(r), 60, "B1 in B3 nista v tematskem pregledu");
  assert.ok(r.topics.every((x) => x.got === x.max), "brez Vadi za nerešeno izbirno nalogo");
  assert.deepEqual(vadi(r), []);
});

test("AUDIT-198: samodejno ocenjen del ne prevzame izbirnega mesta pred nalogo, ki jo je učenec ocenil sam", () => {
  const BIO = "MATURA-BIO-2025-spomladanski";
  const bio = loadOurPaper(BIO);
  const sc = simScope(bio, 2);
  const b7 = full(keysOf(bio, 2, (x) => x.tk.n === 7));
  const given = { ...b7, "2-B6h": 1 };
  const names = (c) => [...c.tasks].filter((tk) => tk.section === "B").map((tk) => tk.n);
  assert.deepEqual(names(simCounted(sc, given)), [6], "brez podatka o samodejni oceni šteje prva po vrsti");
  assert.deepEqual(names(simCounted(sc, given, ["2-B6h"])), [7], "B7 (ocenil učenec) pred B6 (samo samodejno)");
  // Samo samodejno ocenjena naloga zasede mesto, kadar druge ni.
  assert.deepEqual(names(simCounted(sc, { "2-B6h": 1 }, ["2-B6h"])), [6]);
  // Odjemalec pošlje samo točke štetih nalog, zato strežnik izbere isto (B7, 10/10 pri delu B).
  const r = gradeSim(BIO, bio, 2, b7);
  assert.deepEqual([r.points, r.open], [10, 3]);
});

test("AUDIT-198: tretja ocenjena B ne poviša rezultata ne največ točk po temah (štejeta prvi ocenjeni)", () => {
  const p = loadOurPaper(PM);
  const r = gradeSim(PM, p, null, full(keysOf(p, null, () => true)));
  assert.equal(r.points, 70);
  assert.equal(maxSum(r), 70);
  assert.deepEqual(r.parts.filter((x) => x.key.startsWith("B")).map((x) => x.key), ["B1a", "B1b", "B2a", "B2b"]);
  // Prazna A2 in vse tri B: 66/70, ne 70/70 (prej) in tematski pregled 70, ne 76.
  const r2 = gradeSim(PM, p, null, full(keysOf(p, null, (x) => !(x.tk.section === "A" && x.tk.n === 2))));
  assert.equal(r2.points, 66);
  assert.equal(maxSum(r2), 70);
  // B1 z 0 točkami je ocenjena, zato štejeta B1 in B2 (prvi ocenjeni po vrsti), B3 ne.
  const r3 = gradeSim(PM, p, null, { ...full(keysOf(p, null, (x) => x.tk.section === "A" || x.tk.n > 1)), B1a: 0 });
  assert.equal(r3.points, 60);
  assert.equal(maxSum(r3), 70);
  // B2 in B3 brez B1: štejeta B2 in B3.
  const r4 = gradeSim(PM, p, null, full(keysOf(p, null, (x) => x.tk.section === "A" || x.tk.n > 1)));
  assert.equal(r4.points, 70);
});

test("AUDIT-198: matura BIO pola 2 (A 3 od 5, B 1 od 2) in FIZ pola 2 (3 od 6) s svojim pravilom", () => {
  const BIO = "MATURA-BIO-2025-spomladanski";
  const bio = loadOurPaper(BIO);
  assert.deepEqual(simScope(bio, 1).groups, []);
  assert.deepEqual(simScope(bio, 2).groups.map((g) => [g.solve, g.tasks.length]), [[3, 5], [1, 2]]);
  const all = gradeSim(BIO, bio, 2, full(keysOf(bio, 2, () => true)));
  assert.deepEqual([all.points, all.maxPoints, maxSum(all)], [40, 40, 40]);
  assert.deepEqual([...new Set(all.parts.map((x) => x.key.replace(/[a-z]$/, "")))], ["2-A1", "2-A2", "2-A3", "2-B6"]);
  // Samo A4 in B7 ocenjeni: štejeta A4 in B7, dve mesti v delu A sta prosti (0 točk, brez teme).
  const some = gradeSim(BIO, bio, 2, full(keysOf(bio, 2, (x) => (x.tk.section === "A" && x.tk.n === 4) || x.tk.n === 7)));
  assert.deepEqual([some.points, some.maxPoints, maxSum(some), some.open], [20, 40, 20, 2]);
  const FIZ = "MATURA-FIZ-2025-spomladanski";
  const fiz = loadOurPaper(FIZ);
  assert.deepEqual(simScope(fiz, 2).groups.map((g) => [g.solve, g.tasks.length]), [[3, 6]]);
  const f = gradeSim(FIZ, fiz, 2, full(keysOf(fiz, 2, (x) => x.tk.n >= 4)));
  assert.deepEqual([f.points, f.maxPoints, maxSum(f)], [45, 45, 45]);
  const f6 = gradeSim(FIZ, fiz, 2, full(keysOf(fiz, 2, (x) => x.tk.n === 6)));
  assert.deepEqual([f6.points, f6.maxPoints, maxSum(f6), f6.open], [15, 45, 15, 2]);
  // Pola 1 nima izbire: neocenjeni deli štejejo 0, obseg vseh 35 točk.
  const [t1] = simScope(fiz, 1).tasks;
  assert.equal(maxSum(gradeSim(FIZ, fiz, 1, { [partKey(t1, t1.parts[0])]: 1 })), 35);
});

test("AUDIT-198: vsaka pola z izbiro ima pravilo, ki se izide z največ točkami; pole brez izbire nespremenjene", () => {
  for (const id of ourPaperIds().keys()) {
    const p = loadOurPaper(id);
    for (const sc of simPolas(p)) {
      const pts = (tk) => tk.parts.reduce((a, q) => a + q.points, 0);
      const listed = sc.tasks.reduce((a, tk) => a + pts(tk), 0);
      if (!sc.choice) {
        assert.equal(sc.maxPoints, listed, `${id} ${sc.pola}: brez izbire šteje vse`);
        continue;
      }
      const inGroup = new Set(sc.groups.flatMap((g) => g.tasks));
      const mandatory = sc.tasks.filter((tk) => !inGroup.has(tk)).reduce((a, tk) => a + pts(tk), 0);
      const chosen = sc.groups.reduce((a, g) => {
        assert.equal(new Set(g.tasks.map(pts)).size, 1, `${id}: naloge skupine imajo enako točk`);
        return a + g.solve * pts(g.tasks[0]);
      }, 0);
      assert.equal(mandatory + chosen, sc.maxPoints, `${id} ${sc.pola}: obvezne + izbrane = največ točk`);
    }
  }
  // Pola brez izbire (NPZ): en ocenjen del, ostali 0, obseg vse točke pole.
  const NPZ = "NPZ9-MAT-2024-redni";
  const npz = loadOurPaper(NPZ);
  assert.equal(npz.choose, undefined);
  const sc = simScope(npz, null);
  assert.deepEqual([sc.choice, sc.groups], [false, []]);
  const [t0] = sc.tasks;
  const r = gradeSim(NPZ, npz, null, { [partKey(t0, t0.parts[0])]: t0.parts[0].points });
  assert.deepEqual([r.points, r.maxPoints, maxSum(r), r.parts.length], [t0.parts[0].points, npz.points, npz.points, 1]);
});

test("AUDIT-198: izrecna izbira B1/B3 (RIC: najprej štejejo označene naloge) da 55/70 ne glede na B2", () => {
  const p = loadOurPaper(PM);
  const sc = simScope(p, null);
  // A = 46 (A2 = 0), B1 = 7, B3 = 2.
  const base = { ...full(keysOf(p, null, (x) => x.tk.section === "A")), A2: 0, B1a: 4, B1b: 3, B3a: 2, B3b: 0 };
  const b2full = { ...base, B2a: 7, B2b: 3 };
  const b2zero = { ...base, B2a: 0 };
  const izbira = ["B1", "B3"];
  assert.deepEqual(sc.groups[0].tasks.map(taskKey), ["B1", "B2", "B3"]);
  for (const g of [base, b2full, b2zero]) {
    const r = gradeSim(PM, p, null, g, izbira);
    assert.deepEqual([r.points, r.maxPoints, maxSum(r), r.open], [55, 70, 70, 0]);
    assert.ok(!r.parts.some((x) => x.key.startsWith("B2")), "B2 ne šteje ne pri temah ne pri šibkih točkah");
  }
  // Brez oznake ostane dosedanje pravilo: prvi ocenjeni po vrsti (ročna ocena B2 zamenja B3).
  assert.equal(gradeSim(PM, p, null, b2full).points, 63);
  assert.equal(gradeSim(PM, p, null, b2zero).points, 53);
  assert.equal(gradeSim(PM, p, null, base).points, 55);
  // B2 samo samodejno ocenjena (odjemalec): štejeta B1 in B3, tudi brez oznake.
  const names = (c) => [...c.tasks].filter((tk) => tk.section === "B").map(taskKey);
  assert.deepEqual(names(simCounted(sc, b2full, ["B2a", "B2b"])), ["B1", "B3"]);
  assert.deepEqual(names(simCounted(sc, b2full, null, izbira)), ["B1", "B3"]);
  // Manj oznak kot mest: najprej označene, preostalo mesto zapolni prva ocenjena neoznačena (dosedanje pravilo).
  const one = gradeSim(PM, p, null, b2full, ["B3"]);
  assert.deepEqual([one.points, one.open, maxSum(one)], [55, 0, 70], "B3 označena + B1 (prva ocenjena)");
  const b1 = gradeSim(PM, p, null, base, ["B1"]);
  assert.deepEqual([b1.points, b1.maxPoints, b1.open, maxSum(b1)], [55, 70, 0, 70], "B1 označena + B3 ocenjena, ne 53/70 z open 1");
  assert.deepEqual(names(simCounted(sc, base, null, ["B1"])), ["B1", "B3"]);
  // Preostalo mesto: ročno ocenjena pred samo samodejno; prosto ostane le, če ni nobene ocenjene.
  assert.deepEqual(names(simCounted(sc, { ...base, B2a: 7 }, ["B2a"], ["B1"])), ["B1", "B3"]);
  assert.deepEqual(names(simCounted(sc, { ...base, B2a: 7 }, ["B3a", "B3b"], ["B1"])), ["B1", "B2"]);
  const solo = gradeSim(PM, p, null, { ...full(keysOf(p, null, (x) => x.tk.section === "A")), B1a: 4 }, ["B1"]);
  assert.deepEqual([solo.points, solo.open, maxSum(solo)], [54, 1, 60]);
  // Neveljavna izbira: tuja ali obvezna naloga, ponovitev, preveč nalog, ne seznam.
  for (const bad of [["B4"], ["A1"], ["B1", "B1"], ["B1", "B2", "B3"], "B1", { B1: true }, [1]]) assert.match(gradeSim(PM, p, null, b2full, bad).error, /izbira|preveč/i, JSON.stringify(bad));
  // Pola brez izbire: vsaka izbira je neveljavna, prazna je dovoljena.
  assert.match(gradeSim(MAT, loadOurPaper(MAT), 1, { "1-1": 0 }, ["1-1"]).error, /izbira/);
  assert.equal(gradeSim(PM, p, null, b2full, []).points, 63);
});

test("AUDIT-198: API sprejme izbiro, zavrne neveljavno, zgodovina ima isti rezultat", async () => {
  const store = openDb(":memory:");
  const app = createApp(store, { streamFn: async () => ({ content: [], text: "", stopReason: "end_turn" }) });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const call = async (path, body) => {
    const res = await fetch(base + path, { method: body ? "POST" : "GET", headers: { "Content-Type": "application/json" }, body: body ? JSON.stringify(body) : undefined });
    return { status: res.status, body: await res.json() };
  };
  try {
    const s = (await call("/api/students", { name: "Eva", settings: { educational_track: "SREDNJA_SOLA", curriculum_level: "4. letnik OR", subject: "MAT" } })).body;
    const p = loadOurPaper(PM);
    const points = { ...full(keysOf(p, null, (x) => x.tk.section === "A")), A2: 0, B1a: 4, B1b: 3, B2a: 7, B2b: 3, B3a: 2, B3b: 0 };
    const url = `/api/students/${s.id}/exam-sim`;
    assert.equal((await call(url, { paper: PM, pola: null, points, izbira: ["B1", "B2", "B3"] })).status, 400);
    assert.equal((await call(url, { paper: PM, pola: null, points, izbira: ["A1"] })).status, 400);
    const r = await call(url, { paper: PM, pola: null, points, izbira: ["B1", "B3"], seconds: 600 });
    assert.equal(r.status, 200);
    assert.deepEqual([r.body.points, r.body.maxPoints, r.body.open], [55, 70, 0]);
    assert.equal(r.body.topics.reduce((a, x) => a + x.max, 0), 70);
    const row = store.db.prepare("SELECT params FROM sessions WHERE student_id = ? AND kind = 'pola'").get(s.id);
    const saved = JSON.parse(row.params);
    assert.deepEqual([saved.points, saved.maxPoints], [55, 70]);
    assert.deepEqual(saved.topics, r.body.topics);
  } finally {
    server.close();
  }
});

test("AUDIT-304: ponovno »Shrani rezultat« istega pisanja (izgubljen odziv) ostane en rezultat, novo pisanje in odjemalec brez »zacetek« dodata novega", async () => {
  const store = openDb(":memory:");
  const server = createApp(store, { streamFn: async () => ({ content: [], text: "", stopReason: "end_turn" }) }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const call = async (path, body) => {
    const res = await fetch(base + path, { method: body ? "POST" : "GET", headers: { "Content-Type": "application/json" }, body: body ? JSON.stringify(body) : undefined });
    return { status: res.status, body: await res.json() };
  };
  try {
    const mk = async (name) => (await call("/api/students", { name, settings: { educational_track: "SREDNJA_SOLA", curriculum_level: "4. letnik OR", subject: "MAT" } })).body.id;
    const id = await mk("Eva");
    const n = (sid = id) => store.db.prepare("SELECT COUNT(*) AS n FROM sessions WHERE student_id = ? AND kind = 'pola'").get(sid).n;
    const shrani = (o = {}, sid = id) => call(`/api/students/${sid}/exam-sim`, { paper: MAT, pola: 1, points: { "1-A1": 0 }, seconds: 60, zacetek: 1766480000000, ...o });
    const [key, max] = simScope(loadOurPaper(MAT), 1).tasks.flatMap((tk) => tk.parts.map((q) => [partKey(tk, q), q.points]))[0];
    const prvi = await shrani({ points: { [key]: 0 } });
    assert.equal(prvi.status, 200);
    assert.deepEqual((await shrani({ points: { [key]: 0 } })).body, prvi.body);
    assert.equal(n(), 1);
    // Učenec je po neuspelem shranjevanju popravil oceno: velja zadnja, še vedno en rezultat.
    assert.equal((await shrani({ points: { [key]: max } })).body.points, max);
    const { sims } = (await call(`/api/students/${id}/exams`)).body;
    assert.deepEqual(sims.map((x) => x.points), [max]);
    assert.ok(!("zacetek" in sims[0]));
    // Novo pisanje, druga pola, drug učenec in starejši odjemalec: nov rezultat.
    const [key2] = simScope(loadOurPaper(MAT), 2).tasks.flatMap((tk) => tk.parts.map((q) => [partKey(tk, q)]))[0];
    await shrani({ points: { [key]: 0 }, zacetek: 1766480000001 });
    await shrani({ points: { [key2]: 0 }, pola: 2 });
    assert.equal(n(), 3);
    const druga = await mk("Ana");
    await shrani({ points: { [key]: 0 } }, druga);
    assert.equal(n(druga), 1);
    for (const zacetek of [undefined, undefined, "1766480000000", -1, 1.5]) assert.equal((await shrani({ points: { [key]: 0 }, zacetek })).status, 200);
    assert.equal(n(), 8);
    // Ponovitev uspe tudi, ko je dnevna meja že dosežena.
    for (let i = 8; i < SIM_PER_DAY; i++) store.db.prepare("INSERT INTO sessions (id, student_id, kind, params, plan, finished) VALUES (?, ?, 'pola', '{}', '[]', 1)").run(`y${i}`, id);
    assert.equal((await shrani({ points: { [key]: 0 }, zacetek: 5 })).status, 429);
    assert.equal((await shrani({ points: { [key]: 0 } })).status, 200);
  } finally {
    server.close();
  }
});

test("API: shrani poskusno polo, šibke točke, zgodovina na strani NPZ in matura, napačni vnosi 4xx", async () => {
  const store = openDb(":memory:");
  const app = createApp(store, { streamFn: async () => ({ content: [], text: "", stopReason: "end_turn" }) });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const call = async (path, body) => {
    const res = await fetch(base + path, { method: body ? "POST" : "GET", headers: { "Content-Type": "application/json" }, body: body ? JSON.stringify(body) : undefined });
    return { status: res.status, body: await res.json() };
  };
  try {
    const s = (await call("/api/students", { name: "Eva", settings: { educational_track: "SREDNJA_SOLA", curriculum_level: "4. letnik OR", subject: "MAT" } })).body;
    const other = (await call("/api/students", { name: "Ana", settings: { educational_track: "SREDNJA_SOLA", curriculum_level: "4. letnik OR", subject: "MAT" } })).body;
    let v = (await call(`/api/students/${s.id}/exams`)).body;
    assert.deepEqual(v.sims, []);
    const p = loadOurPaper(MAT);
    const map = paperTopics(MAT, p);
    const tasks = simScope(p, 1).tasks;
    const given = {};
    for (const tk of tasks) for (const q of tk.parts) given[partKey(tk, q)] = 0; // vse narobe
    const url = `/api/students/${s.id}/exam-sim`;
    assert.equal((await call(url, { paper: "NPZ9-MAT-1999-redni", pola: 1, points: given })).status, 404);
    assert.equal((await call(url, { paper: "../../package", pola: 1, points: given })).status, 404);
    assert.equal((await call(url, { paper: MAT, pola: 7, points: given })).status, 400);
    assert.equal((await call(url, { paper: MAT, pola: 1, points: [] })).status, 400);
    assert.equal((await call(url, { paper: MAT, pola: 1 })).status, 400);
    assert.equal((await call(url, { paper: MAT, pola: 1, points: { "1-A1": 99 } })).status, 400);
    const r = await call(url, { paper: MAT, pola: 1, points: given, seconds: 5000 });
    assert.equal(r.status, 200);
    assert.equal(r.body.points, 0);
    assert.equal(r.body.maxPoints, 60);
    assert.equal(r.body.open, 0);
    assert.ok(r.body.weak.length > 0 && r.body.weak.length <= 3);
    // Šibke točke: deli s temo štejejo kot napaka (vir »paper«), vsak del enkrat.
    const n = store.db.prepare("SELECT SUM(n) AS n, SUM(wrong) AS w FROM skill_results WHERE student_id = ? AND source = 'paper'").get(s.id);
    assert.ok(n.n > 0 && n.n === n.w, "vsi deli napačni");
    assert.ok(n.n <= map.size);
    await call(url, { paper: MAT, pola: 1, points: given, seconds: 4000 });
    assert.equal(store.db.prepare("SELECT SUM(n) AS n FROM skill_results WHERE student_id = ? AND source = 'paper'").get(s.id).n, n.n, "isti del se ne šteje dvakrat");
    v = (await call(`/api/students/${s.id}/exams`)).body;
    assert.equal(v.sims.length, 2);
    assert.deepEqual(
      { paper: v.sims[0].paper, pola: v.sims[0].pola, points: v.sims[0].points, maxPoints: v.sims[0].maxPoints, seconds: v.sims[0].seconds },
      { paper: MAT, pola: 1, points: 0, maxPoints: 60, seconds: 4000 },
    );
    assert.ok(v.sims[0].weak.every((w) => w.id && w.name && w.got === 0 && w.max > 0));
    // Drug profil ne vidi rezultatov; NPZ stran istega učenca jih ne kaže.
    assert.deepEqual((await call(`/api/students/${other.id}/exams`)).body.sims, []);
    assert.deepEqual((await call(`/api/students/${s.id}/exams?exam=POKLICNA`)).body.sims, []);
    // Odprte seje (spodnja vrstica) ostanejo prazne: poskusna pola je shranjena kot končana.
    assert.ok(!store.db.prepare("SELECT 1 FROM sessions WHERE kind = 'pola' AND finished = 0").get());
    // Varovalka: največ SIM_PER_DAY shranjenih pol na dan.
    for (let i = 2; i < SIM_PER_DAY; i++) store.db.prepare("INSERT INTO sessions (id, student_id, kind, params, plan, finished) VALUES (?, ?, 'pola', '{}', '[]', 1)").run(`x${i}`, s.id);
    assert.equal((await call(url, { paper: MAT, pola: 1, points: given })).status, 429);
  } finally {
    server.close();
  }
});

// AUDIT-194/AUDIT-200: matura je prej za vse predmete vrnila začetek roka (29. 5.), NPZ9 KEM in BIO pa datum tretjega
// predmeta, čeprav ju 2026/27 ni na ministrovem seznamu; zdaj dan pisnega izpita predmeta (RIC) in le predmeti s seznama.
test("uradni datum izpita: NPZ matematika in tretji predmet s seznama, matura po predmetu, mimo roka prazno", async () => {
  const { uradniDatum, tretjiSeznam } = await import("../../public/goal-data.js");
  const nov = "2026-11-25";
  assert.equal(uradniDatum("NPZ9", "MAT", nov), "2027-04-01");
  assert.equal(uradniDatum("NPZ6", "MAT", nov), "2027-04-01");
  assert.equal(uradniDatum("NPZ9", "FIZ", nov), "2027-03-24");
  assert.match(tretjiSeznam("NPZ9", "FIZ", nov), /^https:\/\/www\.gov\.si\//);
  assert.equal(tretjiSeznam("NPZ9", "MAT", nov), "");
  assert.equal(uradniDatum("NPZ9", "KEM", nov), "");
  assert.equal(uradniDatum("NPZ9", "BIO", nov), "");
  assert.equal(uradniDatum("NPZ6", "FIZ", nov), "");
  assert.equal(uradniDatum("MATURA", "MAT", nov), "2027-06-05");
  assert.equal(uradniDatum("MATURA", "BIO", nov), "2027-06-14");
  assert.equal(uradniDatum("MATURA", "FIZ", nov), "2027-06-16");
  assert.equal(uradniDatum("MATURA", "KEM", nov), "2027-06-18");
  assert.equal(uradniDatum("POKLICNA", "MAT", nov), "2027-06-05");
  assert.equal(uradniDatum("POKLICNA", "FIZ", nov), "");
  assert.equal(uradniDatum("SAT", "MAT", nov), "");
  assert.equal(uradniDatum("NPZ9", "MAT", "2027-04-02"), "");
});

test("AUDIT-304: odjemalec ob »Shrani rezultat« pošlje začetek pisanja, ob ponovnem poskusu istega", async () => {
  const pola = fs.readFileSync(new URL("../../public/our-paper.js", import.meta.url), "utf8");
  assert.match(pola, /await onSave\(\{ pola: st\.pola, points,[^\n]*, zacetek: st\.start \}\)/);
  const vadnica = fs.readFileSync(new URL("../../public/vadnica.js", import.meta.url), "utf8");
  const fn = /onSave: (async \(\{ pola, points[\s\S]*?\n      \}),\n/.exec(vadnica)[1];
  const telesa = [];
  const api = async (_, o) => {
    telesa.push(o.body);
    if (telesa.length === 1) throw new Error("izgubljen odziv");
    return { open: 0 };
  };
  const shrani = new Function("api", "sid", "entry", "state", "currentView", "loadExams", "toast", `return ${fn}`)(api, 7, { id: MAT }, { student: { id: 7 } }, "exams", () => {}, () => {});
  const pisanje = { pola: 1, points: { "1-A1": 0 }, seconds: 60, zacetek: 1766480000000 };
  await assert.rejects(shrani(pisanje));
  await shrani(pisanje);
  assert.deepEqual(telesa.map((x) => [x.paper, x.zacetek]), [[MAT, 1766480000000], [MAT, 1766480000000]]);
});
