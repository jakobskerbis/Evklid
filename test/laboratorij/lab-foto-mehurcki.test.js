// Mehurčki fotografskega prikaza (public/sim/foto-mehurcki.js): vstajajo s prikazane kovine in se ustavijo pod gladino.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import { mehurcki } from "../../public/sim/foto-mehurcki.js";
import { izvoriZrnc, prikazKovine } from "../../public/sim/foto-kovine.js";

const meta = JSON.parse(fs.readFileSync("public/sim/foto/kovine/meta.json", "utf8"));
class El {
  constructor() { this.a = {}; this.children = []; }
  setAttribute(k, v) { this.a[k] = String(v); }
  appendChild(c) { this.children.push(c); return c; }
  append(...c) { this.children.push(...c); }
}
// Vsi mehurčki: x, začetna višina in višina na koncu poti (brez bočnega odmika).
function narisi(moznosti) {
  const prej = globalThis.document;
  globalThis.document = { createElementNS: () => new El() };
  try {
    const c = Object.assign(new El(), { _sig: [], _uid: "t" });
    mehurcki(c, moznosti);
    const krogi = c.children.flatMap((g) => { const d = +/--d:(-?[\d.]+)px/.exec(g.a.style)[1]; return g.children.map((k) => ({ x: +k.a.cx, y: +k.a.cy, konec: +k.a.cy + d })); });
    return { krogi, sig: c._sig.join("|") };
  } finally {
    globalThis.document = prej;
  }
}
const OSN = { x: 50, w: 30, y0: 100, y1: 20, n: 60, r: [0.5, 2], v: 40, key: 9 };

test("mehurčki začnejo na izvoru ali nad njim in ne gredo čez gladino", () => {
  for (const m of [OSN, { ...OSN, visina: 12 }, { ...OSN, razprseno: true }, { ...OSN, n: 2 }]) {
    const { krogi } = narisi(m);
    assert.equal(krogi.length, m.n);
    for (const k of krogi) {
      assert.ok(k.konec >= m.y1 - 0.02, `konec ${k.konec} nad gladino ${m.y1}`);
      assert.ok(k.y <= m.y0 + (m.visina || 0) + 0.02 && k.y > m.y1, `začetek ${k.y}`);
    }
  }
  assert.equal(narisi({ ...OSN, n: 0 }).krogi.length, 0);
  assert.notEqual(narisi(OSN).sig, narisi({ ...OSN, visina: 12 }).sig, "sprememba višine nariše plast znova");
});

test("zrnca: vsak mehurček vstane s prikazanega zrnca, v obeh pogledih z istega", () => {
  for (const [kovina, m] of [["Zn", 0.05], ["Zn", 0.5], ["Mg", 0.05], ["Fe", 0.2]]) {
    const pk = prikazKovine(kovina, "granule", m, meta.kovina), delezi = [];
    for (const pogled of ["k-bucka", "dno-bucka", "k-casa", "dno-casa"]) {
      const [xa, xb] = meta.kovina.obseg[`${pogled}-zrnca`], izvori = izvoriZrnc(xa, xb, pk, meta), zrno = (meta.kovina.zrnca.d / 29.9) * (xb - xa);
      assert.equal(izvori.length, pk.k, `${kovina} ${m} g`);
      assert.ok(izvori.every((x) => x > xa && x < xb));
      for (const k of narisi({ ...OSN, izvori, r: [0.3, zrno / 4] }).krogi) assert.ok(izvori.some((x) => Math.abs(x - k.x) < zrno / 2), `${kovina} ${m} g, ${pogled}: mehurček pri ${k.x} ni nad zrncem`);
      delezi.push(izvori.map((x) => ((x - xa) / (xb - xa)).toFixed(3)).join());
    }
    assert.equal(new Set(delezi).size, 1);
  }
  assert.equal(izvoriZrnc(0, 1, prikazKovine("Mg", "trak", 0.05, meta.kovina), meta), null);
});
