// Fotografski prikaz poskusa lab-hitrost (public/sim/foto-hitrost.js, scripts/lab-foto/prizor_hitrost.py): sloji, merila in
// sidra se ujemajo z modelom, količine na sliki so iz modela. Splošna preverjanja slojev in stikala: lab-foto.test.js.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import { prednalozi, visinaIzProstornine } from "../../public/sim/foto.js";
import { playwright, serve, odpri } from "./laboratorij-pomoc.js";
import { OKNA_HITROST, prikazMarmorja, kljucHitrosti, eksponentMotnosti, motnostPrahu, slojiPrelitja, visiniPene } from "../../public/sim/foto-hitrost.js";
import { MARMOR, MARMOR_OBLIKE, MARMOR_MASE, KATALIZATORJI, PEROKSID, TIO, MarmorBench, TiosulfatBench } from "../../public/sim/lab-model-reakcije.js";

const meta = (p) => JSON.parse(fs.readFileSync(`public/sim/foto/${p}/meta.json`, "utf8"));
const m = meta("hitrost");
const blizu = (a, b, d, t) => assert.ok(Math.abs(a - b) <= d, `${t}: ${a} ≠ ${b} (± ${d})`);
const ima = (n) => assert.ok(m.sloji[n], `manjka sloj ${n}`);

test("hitrost: za vsako obliko marmorja in vsak katalizator obstaja sloj", () => {
  for (const o of Object.keys(MARMOR_OBLIKE)) for (const pre of ["m", "dnoM"]) (ima(`${pre}-${o}`), ima(`${pre}-${o}-id`));
  for (const k of Object.keys(KATALIZATORJI)) if (k !== "brez") (ima(`p-${k}`), ima(`dnoP-${k}`));
  ["marmor", "m-polna", "m-pena", "m-vata", "m-vata-mokra", "m-prelito", "dnoM", "dnoM-pena", "dnoP-pena", "tio", "t-polna", "t-debelina", "t-valj-prazen", "kriz", "kriz-prazen", "kriz-maska", "dnoP", "dnoP-debelina", "p-odprta", "p-odprta-debelina", "p-zaprta", "p-zaprta-debelina"].forEach(ima);
});

test("hitrost: ob razlitju pene je vata mokra; njen sloj se naloži, še preden je potreben, in to enkrat", () => {
  const st = (x) => slojiPrelitja({ kos: { oblika: "prah" }, pena: 0, prelito: false, ...x });
  assert.equal(st().vata, "m-vata");
  assert.equal(st({ prelito: true }).vata, "m-vata-mokra");
  for (const x of [{}, { kos: { oblika: "kosi" }, pena: 30 }]) assert.deepEqual(st(x).vnaprej, ["m-vata-mokra", "m-prelito"]);
  assert.deepEqual(st({ kos: { oblika: "kosi" }, pena: 5 }).vnaprej, [], "pri koščkih brez pene prenosa ni");
  const klici = [], paket = { pred: (ime) => (klici.push(ime), Promise.reject(new Error("brez povezave"))) };
  for (let i = 0; i < 3; i++) prednalozi(paket, st().vnaprej);
  assert.deepEqual(klici, ["m-vata-mokra", "m-prelito"]);
});

test("hitrost: merila, gladine in okna", () => {
  const S = m.sidra;
  for (const n of ["marmor", "tio"]) blizu(S[n].merilo20[1] - S[n].merilo20[0], 20 * m.merila.vodoravno[n], 0.01, `${n}: merilo 2 cm`);
  // bučka 100 mL kot pri lab-kovine; gladine izrisov so pri prostorninah iz modela
  for (const V of [MARMOR.Vkis, 50 + TIO.Vkis, PEROKSID.Vskupaj]) blizu(m.bucka.gladina[V], visinaIzProstornine(m.bucka.VodH, V), 0.05, `gladina ${V} mL`);
  blizu(S.marmor.buckaDno[1] - S.marmor.buckaVrh[1], m.bucka.visina - m.bucka.dno, 0.01, "višina bučke");
  for (const [okno, sloj] of [["dnoM", "dnoM"], ["kriz", "kriz"], ["dnoP", "dnoP"]]) assert.deepEqual(OKNA_HITROST[okno].slice(2), [m.sloji[sloj].w, m.sloji[sloj].h], okno);
  // okna povečav ne prekrijejo štoparice ali bučke
  assert.ok(OKNA_HITROST.dnoM[1] + OKNA_HITROST.dnoM[3] + 20 < S.marmor.lcdStoparica[0][1] && OKNA_HITROST.dnoM[0] > S.marmor.buckaDno[0] + 40);
  assert.ok(OKNA_HITROST.kriz[1] + OKNA_HITROST.kriz[3] + 16 < S.tio.lcdStoparica[0][1]);
});

test("hitrost: bučka s peroksidom se prilega sliki poskusa kovine (isti pogled in merilo)", () => {
  const K = meta("kovine"), k = K.sidra.kovine, p = m.sidra.p;
  assert.equal(p.pult, k.pult); assert.equal(p.os, k.os); assert.equal(p.buckaDno, k.buckaDno); assert.equal(p.buckaVrh, k.buckaVrh);
  assert.equal(m.merila.p, K.merila.kovine); assert.equal(m.merila.dnoP, K.merila.dno);
  for (const n of ["p-odprta", "p-zaprta"]) assert.ok(m.sloji[n].x + m.sloji[n].w <= k.brizga.x0 - 4, `${n} ne prekrije lestvice in bata`);
});

test("hitrost: število koščkov po masi, velikost po preostali masi (površina ∝ (m/m₀)^(2/3) kot v modelu)", () => {
  for (const oblika of Object.keys(MARMOR_OBLIKE)) for (const m0 of MARMOR_MASE) {
    const a = prikazMarmorja({ oblika, m0, m: m0 }, m), b = prikazMarmorja({ oblika, m0, m: m0 / 8 }, m);
    assert.equal(a.n, b.n, "koščki se manjšajo, ne izginjajo");
    blizu(b.f / a.f, 0.5, 1e-9, `${oblika} ${m0} g: osminska masa, polovična velikost`);
    assert.ok(a.f > 0.5 && a.f <= 1.1, `${oblika} ${m0} g: merilo ${a.f}`);
    // prostornina narisanih koščkov ustreza masi (5 g je N koščkov pri f = 1)
    if (oblika !== "prah") blizu((a.n / a.N) * a.f ** 3 * m.marmor.masa, m0, 0.02 * m0, `${oblika}: masa na sliki`);
  }
  assert.equal(prikazMarmorja({ oblika: "srednji", m0: 5, m: 5 }, m).n, m.marmor.kosci.srednji.n);
  const { idMin, idMax, kosci } = m.marmor;
  assert.ok((idMax - idMin) / kosci.mali.n > 1 / 255, "sosednja koščka imata različen id");
});

test("hitrost: ključ slike se spremeni ob vidni spremembi, ne pa ob vsakem koraku", () => {
  const B = new MarmorBench({ seed: 1 });
  B.ocala = true; B.nalij(2); B.dodaj("srednji", 5);
  const st = () => ({ nacin: "marmor", V: 40, pena: B.pena, vata: true, kos: { ...B.kos }, mehurcki: B.mehurcki(), ocala: true, hitrost: 1 });
  for (let i = 0; i < 100; i++) B.step(0.1);
  let k = kljucHitrosti(st()), n = 0;
  for (let i = 0; i < 100; i++) { B.step(0.1); const q = kljucHitrosti(st()); if (q !== k) (n++, (k = q)); }
  assert.ok(n > 0 && n < 40, `${n} izrisov v 100 korakih`);
  const T = new TiosulfatBench({ seed: 1 });
  T.ocala = true; T.pripravi(50); T.zlij();
  const kt = () => kljucHitrosti({ nacin: "tio", zmes: true, vidnost: T.vidnost() });
  const zac = kt();
  T.step(20);
  assert.notEqual(kt(), zac);
});

test("hitrost: križ na sliki izgine tako kot v modelu (kontrast nad sredino križa = vidnost)", () => {
  const T = new TiosulfatBench({ seed: 1, idealno: true });
  T.ocala = true; T.pripravi(50); T.zlij();
  const L0 = m.bucka.gladina[55], t0 = Math.exp(-L0 / m.bucka.lref); // vrednost sloja debeline nad sredino
  for (let i = 0; i < 6; i++) {
    T.step(8);
    const k = eksponentMotnosti(T.vidnost(), m.bucka.lref, L0);
    blizu(t0 ** k, T.vidnost(), 1e-9, `${8 * (i + 1)} s`);
    assert.ok(t0 ** (k / 2) >= T.vidnost(), "plitvejša raztopina je manj motna");
  }
  assert.ok(T.vidnost() < 0.05, "po 48 s križa skoraj ni več");
});

test("hitrost: pena pri peroksidu je nad gladino, višja pri več pene in ne sega iz bučke", () => {
  const F = JSON.parse(fs.readFileSync("public/sim/foto/hitrost/meta.json", "utf8")).bucka;
  let prej = 0;
  for (const pena of [5, 20, 60]) {
    const [h0, h1] = visiniPene(F, { V: 25, pena });
    assert.ok(Number.isFinite(h1) && h1 > h0 + 1 && h1 > prej && h1 < F.visina, `pena ${pena} mL: ${h0} do ${h1} mm`);
    prej = h1;
  }
});

test("hitrost: prelita pena sega čez rob sklede, konča pa se na ohišju tehtnice", () => {
  const S = m.sidra.marmor, p = m.sloji["m-prelito"], k = m.merila.vodoravno.marmor;
  assert.equal(p.vrsta, "prosojno", "tehtnica in bučka sta pod njo");
  assert.ok(p.x < S.buckaDno[0] && p.y < S.buckaVrh[1], "začne se nad ustjem bučke");
  assert.ok(p.x + p.w > S.buckaDno[0] + 60 * k, "sega čez rob sklede (polmer 60 mm)");
  assert.ok(p.y + p.h > S.buckaDno[1] && p.y + p.h < S.pult - 20, "konča se na ohišju, ne na mizi");
});

test("hitrost: odsevi pred motno raztopino so le na bučki, ne na listu (izrez sloja obsega ves list)", () => {
  const S = m.sidra.tio, p = m.sloji["t-polna"], k = m.merila.vodoravno.tio;
  assert.ok(p.x <= S.buckaDno[0] - (m.kriz.list[0] / 2) * k && p.x + p.w >= S.buckaDno[0] + (m.kriz.list[0] / 2) * k, "svetloba skozi bučko pade na list v istem sloju");
  assert.deepEqual([p.x, p.y, p.w, p.h], ["x", "y", "w", "h"].map((q) => m.sloji["t-debelina"][q]), "debelina ima isti izrez");
});

test("hitrost: motna je kislina s prahom, ne pa s koščki; bolj, kadar burneje reagira", () => {
  const M = m.marmor.masa, k = (oblika, masa, n) => motnostPrahu({ oblika, m: masa }, n, M);
  for (const n of [0, 1, 4]) assert.equal(k("srednji", 5, n), 0);
  assert.equal(k("prah", 5, 0), 0, "brez plina se prah usede");
  assert.ok(k("prah", 5, 4) > k("prah", 5, 1) && k("prah", 5, 4) > k("prah", 1, 4) && k("prah", 1, 1) > 0);
});

test("hitrost: križ sega izpod bučke, da se vidi tudi s strani, in ostane v oknu od zgoraj", () => {
  const { krak } = m.kriz, R = m.sidra.kriz.polmer / m.merila.kriz;
  assert.ok(krak / 2 > R + 10 && (krak / 2) * Math.SQRT1_2 * m.merila.kriz < m.sloji.kriz.w / 2);
});

test("AUDIT-388: gumb pri magneziju izklopi in vklopi fotografijo, tudi ko se eden od paketov slik ne naloži", { timeout: 90000 }, async (t) => {
  if (!playwright) return t.skip("Playwright ni nameščen");
  const b = await playwright.chromium.launch().catch(() => null);
  if (!b) return t.skip("Chromium ni nameščen");
  const srv = await serve();
  t.after(async () => { await b.close(); srv.close(); });
  for (const paket of ["hitrost", "kovine", "(hitrost|kovine)"]) {
    const ctx = await b.newContext({ locale: "sl-SI", serviceWorkers: "block" });
    let zahtevkov = 0;
    const izpad = new RegExp(`/foto/${paket}/meta\\.json`);
    await ctx.route(izpad, (r) => (zahtevkov++, r.fulfill({ status: 503, body: "" })));
    const { p } = await odpri(ctx, `http://127.0.0.1:${srv.address().port}`, "lab-hitrost");
    const gumb = p.locator(".lab-foto-gumb"), izbira = () => p.evaluate(() => localStorage.getItem("evklid.lab.foto"));
    const stanje = (gumbKaze, fotografija) => p.waitForFunction(([v, f]) => document.querySelector(".lab-foto-gumb")?.getAttribute("aria-pressed") === v && !!document.querySelector("svg.lab-foto-on g.lab-foto image") === f, [gumbKaze, fotografija], { timeout: 15000 });
    const nacin = (ime) => p.getByText(ime).first().click();
    if (paket === "hitrost") {
      await stanje("false", false);
      await nacin(/^Mg \+ HCl/);
      await stanje("true", true);
      for (let i = 0; i < 2; i++) {
        const prej = zahtevkov;
        await gumb.click();
        await stanje("false", false);
        assert.equal(await izbira(), "0", "klik fotografijo izklopi");
        await gumb.click();
        await stanje("true", true);
        assert.equal(await izbira(), "1");
        // osnovni paket medtem spet odpove: gumb še vedno kaže, kar je na sliki
        for (let k = 0; k < 50 && zahtevkov === prej; k++) await p.waitForTimeout(100);
        assert.ok(zahtevkov > prej, "klik znova zahteva osnovni paket");
        await p.waitForTimeout(400);
        await stanje("true", true);
      }
      await nacin(/^marmor \+ HCl/); // marmor potrebuje osnovni paket: na sliki je risba in gumb to pokaže takoj
      await p.waitForFunction(() => document.querySelector(".lab-foto-gumb")?.getAttribute("aria-pressed") === "false" && !document.querySelector("svg.lab-foto-on"), null, { timeout: 3000 });
      await ctx.unroute(izpad);
      await gumb.click(); // en klik fotografijo naloži
      await stanje("true", true);
    } else if (paket === "(hitrost|kovine)") { // oba izpadeta, nato je dosegljivo samo stojalo z brizgo
      await stanje("false", false);
      await nacin(/^Mg \+ HCl/);
      await gumb.click();
      await stanje("false", false);
      await ctx.unroute(izpad);
      await ctx.route(/\/foto\/hitrost\/meta\.json/, (r) => r.fulfill({ status: 503, body: "" }));
      await gumb.click();
      await stanje("true", true);
      // po ponastavitvi stari poskus klika ne požre
      await p.getByRole("button", { name: "Ponastavi" }).first().click();
      await stanje("false", false); // počaka, da osnovni paket tudi v novem poskusu odpove: med nalaganjem gumb še kaže vklopljeno
      await ctx.unroute(/\/foto\/hitrost\/meta\.json/);
      await gumb.click();
      await stanje("true", true);
      assert.equal(await izbira(), "1");
      await gumb.click();
      await stanje("false", false);
      assert.equal(await izbira(), "0");
    } else {
      await stanje("true", true);
      await nacin(/^Mg \+ HCl/);
      await stanje("false", false); // po 8 s brez stojala z brizgo
      await gumb.click(); // poskusi znova
      assert.equal(await gumb.getAttribute("aria-pressed"), "true");
      await gumb.click(); // med nalaganjem jo izklopi
      await stanje("false", false);
      assert.equal(await izbira(), "0");
      await nacin(/^marmor \+ HCl/);
      await stanje("false", false);
      await ctx.unroute(izpad);
      await nacin(/^Mg \+ HCl/);
      await gumb.click();
      await p.waitForFunction(() => document.querySelector("svg.lab-foto-on g.lab-foto image"), null, { timeout: 5000 }); // takoj, ne šele po 10 s premora
      await stanje("true", true);
    }
    await ctx.close();
  }
});
