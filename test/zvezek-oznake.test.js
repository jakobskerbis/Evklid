// Oznake zapisov (funkcija 23): predmet »oznaka« na strežniku in odjemalcu, mesto značke, seznam v kazalu, iskanje.
import { test } from "node:test";
import assert from "node:assert/strict";
import { cistPredmet, OZNAKE_ZAPISOV } from "../server/zvezek.js";
import { predmetIzZapisa, zmoreIzbor } from "../public/zvezek/evklid.js";
import { OZNAKE, mestoOznake, sirinaZnacke, vIzboru, premakniOznako, seznamOznak, htmlSeznamaOznak, izrisiOznako } from "../public/zvezek/oznake.js";
import { htmlKazala } from "../public/zvezek/kazalo.js";
import { isci } from "../public/zvezek/iskanje.js";

const t = (k, v = {}) => k.replace(/^zv\.tag\./, "").replace(/^zv\.tab\.page$/, `str. ${v.n}`) + (v.ime ? `:${v.ime}` : "");
const esc = (s) => String(s).replace(/[&<>"]/g, (c) => `&#${c.charCodeAt(0)};`);
const icon = (n) => `<svg class="i" data-i="${n}"></svg>`;
const oznaka = (vnos, y = 120, x = 60) => ({ vrsta: "oznaka", id: `o${vnos}${y}`, x, y, v: 20, vnos, c: 1, ob: [60, 134, 300, 200] });

test("oznaka: strežnik in odjemalec sprejmeta isto obliko, drugo zavrneta; ni namen lasa", () => {
  assert.deepEqual(OZNAKE_ZAPISOV, [...OZNAKE]);
  for (const v of OZNAKE) {
    const p = oznaka(v);
    assert.deepEqual(cistPredmet(p), p);
    assert.deepEqual(predmetIzZapisa(p), p);
  }
  const { ob, ...brez } = oznaka("ponovi");
  assert.deepEqual(cistPredmet(brez), brez, "ob ni obvezen");
  assert.deepEqual(predmetIzZapisa(brez), brez);
  for (const slab of [{ vnos: "drugo" }, { vnos: "" }, { v: 2 }, { v: undefined }, { ob: [1, 2, 3] }, { ob: [300, 10, 60, 40] }, { ob: [0, 0, 5000, 10] }, { ob: "60,134" }]) {
    assert.equal(cistPredmet({ ...oznaka("ponovi"), ...slab }), null, JSON.stringify(slab));
    assert.equal(predmetIzZapisa({ ...oznaka("ponovi"), ...slab }), null, JSON.stringify(slab));
  }
  assert.equal(zmoreIzbor([{ o: "pero" }]).includes("oznaka"), false);
});

test("oznaka: značka na prostem mestu ob izboru (nad, levo, desno, pod), ne čez zapis ali druge značke", () => {
  const ok = { x0: 100.04, y0: 200, x1: 340, y1: 260 };
  const m = mestoOznake(ok, { w: 90 });
  assert.equal(m.x, 100);
  assert.ok(m.y + m.v / 2 <= 200, "nad izborom");
  assert.deepEqual(m.ob, [100, 200, 340, 260]);
  // zapis tik nad izborom: značka ne gre čezenj, ampak levo ob prvo vrstico
  const crta = { x0: 60, y0: 172, x1: 400, y1: 192 };
  const levo = mestoOznake(ok, { w: 90, ovire: [crta] });
  assert.ok(levo.x + 90 <= 100 && levo.y - levo.v / 2 >= 200, JSON.stringify(levo));
  // levo ni prostora (rob strani): desno ob prvi vrstici
  const desno = mestoOznake({ ...ok, x0: 20 }, { w: 90, ovire: [crta] });
  assert.ok(desno.x >= 340 && desno.y - desno.v / 2 >= 200, JSON.stringify(desno));
  // tudi desno zaprto: pod izborom
  const pod = mestoOznake({ ...ok, x0: 20, x1: 790 }, { w: 90, ovire: [{ ...crta, x0: 0, x1: 800 }] });
  assert.ok(pod.y - pod.v / 2 >= 260, JSON.stringify(pod));
  // druga značka nad istim izborom gre desno od prve
  const prva = { x0: 100, y0: m.y - 10, x1: 190, y1: m.y + 10 };
  const druga = mestoOznake(ok, { w: 90, ovire: [prva] });
  assert.ok(druga.x >= 190 && Math.abs(druga.y - m.y) < 0.01, JSON.stringify(druga));
  // ob vrhu strani: pod izborom; dolga značka ostane na strani
  const vrh = mestoOznake({ x0: 40, y0: 6, x1: 200, y1: 50 }, { w: 90 });
  assert.ok(vrh.y - vrh.v / 2 >= 2 && (vrh.x >= 200 || vrh.y - vrh.v / 2 >= 50), `ob vrhu strani desno ali pod izborom: ${JSON.stringify(vrh)}`);
  assert.ok(mestoOznake({ x0: 700, y0: 300, x1: 799, y1: 320 }, { w: 180 }).x + 180 <= 800, "značka ostane na strani");
  assert.ok(cistPredmet({ vrsta: "oznaka", id: "a1", vnos: "pomembno", c: 0, ...m }));
  // širina po besedilu (z merilom ali oceno)
  assert.ok(sirinaZnacke("Za ponovitev") > sirinaZnacke("Važno"));
  assert.equal(sirinaZnacke("ab", () => 10), 46);
});

test("oznaka: gre z izborom (premik, povečava) in z izbrisom, če je njen označeni del v izboru", () => {
  const p = oznaka("ponovi", 120);
  assert.equal(vIzboru(p, { x0: 58, y0: 130, x1: 302, y1: 204 }), true);
  assert.equal(vIzboru(p, { x0: 100, y0: 130, x1: 302, y1: 204 }), false, "le del označenega");
  assert.equal(vIzboru({ ...p, vrsta: "racun" }, { x0: 0, y0: 0, x1: 800, y1: 800 }), false);
  const q = premakniOznako(p, { x0: 60, y0: 134, x1: 300, y1: 200 }, { x0: 60, y0: 334, x1: 300, y1: 400 });
  assert.deepEqual([q.x, q.y, q.ob], [60, 320, [60, 334, 300, 400]]);
  const v = premakniOznako(p, { x0: 60, y0: 134, x1: 300, y1: 200 }, { x0: 60, y0: 134, x1: 540, y1: 266 });
  assert.deepEqual(v.ob, [60, 134, 540, 266]);
  assert.equal(v.v, 20, "značka ostane enako velika");
});

test("oznaka: seznam v kazalu po vrsti oznak in strani z izrezom, prazen brez oznak; iskanje najde ime oznake", () => {
  const strani = [
    { predmeti: [oznaka("pomembno", 300), { vrsta: "racun", vnos: "2+3", x: 0, y: 0, v: 20, c: 1 }] },
    { predmeti: [oznaka("ponovi", 500), oznaka("ponovi", 120)] },
    { predmeti: [oznaka("ponovi", 80), { vrsta: "oznaka", vnos: "neznana", x: 0, y: 0 }] },
  ];
  assert.deepEqual(seznamOznak(strani).map((o) => [o.p.vnos, o.i, o.p.y]), [["ponovi", 1, 120], ["ponovi", 1, 500], ["ponovi", 2, 80], ["pomembno", 0, 300]]);
  const html = htmlSeznamaOznak(strani, { esc, t, icon });
  assert.equal((html.match(/data-zv-na-stran/g) || []).length, 4);
  assert.match(html, /data-zv-na-stran="1" data-zv-y="120"/);
  assert.match(html, /data-zv-izrez="2:oponovi80"/);
  assert.ok(html.indexOf("ponovi") < html.indexOf("pomembno"));
  assert.doesNotMatch(html, /vprasaj/, "prazne skupine ni");
  assert.match(htmlSeznamaOznak([{ predmeti: [] }], { esc, t, icon }), /empty/);
  // kazalo: razdelek le, ko so oznake
  assert.match(htmlKazala(strani, 0, { esc, t, oznake: html }), /zv-oznake/);
  assert.doesNotMatch(htmlKazala(strani, 0, { esc, t }), /zv-oznake/);
  // iskanje: ime oznake v jeziku vmesnika (brez strešic in velikih črk)
  const z = isci(strani, "VAZNO", { oznake: { ponovi: "Ponovi", vprasaj: "Vprašaj učitelja", pomembno: "Važno" } });
  assert.deepEqual(z.map((x) => x.i), [0]);
  assert.equal(z[0].odlomki[0].vir, "oznaka");
});

test("oznaka: značka z ikono in ubežanim imenom, barva po vrsti", () => {
  const el = { style: { setProperty(k, v) { this[k] = v; } }, attrs: {}, setAttribute(k, v) { this.attrs[k] = v; } };
  izrisiOznako(el, oznaka("vprasaj"), { t: (k, v) => (k === "zv.tag.vprasaj" ? "<b>&" : `${k}${v ? `:${v.ime}` : ""}`), icon });
  assert.match(el.innerHTML, /data-i="circle-help"/);
  assert.match(el.innerHTML, /&#60;b&#62;&#38;/);
  assert.equal(el.style["--zv-oznaka"], "#7B1FA2");
  assert.equal(el.style.height, "20px");
  assert.equal(el.attrs["aria-label"], "zv.tag.label:<b>&");
});
