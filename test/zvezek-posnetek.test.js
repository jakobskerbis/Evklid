// Posnetek pisanja (ideja 20): časovnica potez, stanje ob času, privzeta hitrost.
import { test } from "node:test";
import assert from "node:assert/strict";
import {
  casovnica,
  stanjeOb,
  privzetaHitrost,
  delPoti,
  TOCKA_MS,
  RAVNA_TOCKA,
  PREMOR_MS,
  CILJ_MS,
  HITROSTI,
} from "../public/zvezek/posnetek.js";

const s = (n) => ({
  o: "pero",
  b: "modra",
  d: 0,
  pts: Array.from({ length: n }, (_, i) => [i, i, 0.5]),
});

test("časovnica: poteze po vrsti, trajanje po točkah, premor med njimi", () => {
  const c = casovnica([s(10), s(1), s(30)]);
  assert.deepEqual(
    c.deli.map((d) => d.d),
    [10 * TOCKA_MS, TOCKA_MS, 30 * TOCKA_MS],
  );
  assert.deepEqual(
    c.deli.map((d) => d.od),
    [0, 10 * TOCKA_MS + PREMOR_MS, 11 * TOCKA_MS + 2 * PREMOR_MS],
  );
  assert.equal(c.skupaj, 41 * TOCKA_MS + 2 * PREMOR_MS);
  assert.deepEqual(casovnica([]), { deli: [], skupaj: 0 });
});

test("stanje ob času: cele poteze in točke naslednje", () => {
  const c = casovnica([s(10), s(20)]);
  assert.deepEqual(stanjeOb(c, 0), { cele: 0, tock: 0, f: 0 });
  assert.deepEqual(stanjeOb(c, 5 * TOCKA_MS), { cele: 0, tock: 5, f: 0.5 });
  assert.deepEqual(
    stanjeOb(c, 10 * TOCKA_MS + 1),
    { cele: 1, tock: 0, f: 0 },
    "med premorom",
  );
  assert.deepEqual(stanjeOb(c, 10 * TOCKA_MS + PREMOR_MS + 3 * TOCKA_MS), {
    cele: 1,
    tock: 3,
    f: 3 / 20,
  });
  assert.deepEqual(stanjeOb(c, c.skupaj), { cele: 2, tock: 0, f: 0 });
});

test("privzeta hitrost: posnetek do 90 s, sicer najhitrejša", () => {
  assert.equal(privzetaHitrost(10_000), 1);
  assert.equal(privzetaHitrost(CILJ_MS + 1), 2);
  assert.equal(privzetaHitrost(5 * CILJ_MS), 8);
  assert.equal(privzetaHitrost(1e9), HITROSTI.at(-1));
});

test("ravna črta in lik: trajanje po dolžini, riše se postopno (ne naenkrat)", () => {
  const ravna = {
    o: "pero",
    b: "modra",
    d: 0,
    r: 1,
    pts: [
      [0, 0, 0.5],
      [500, 0, 0.5],
    ],
  };
  assert.equal(casovnica([ravna]).deli[0].d, (500 / RAVNA_TOCKA) * TOCKA_MS);
  assert.deepEqual(delPoti(ravna.pts, 0.5), [
    [0, 0, 0.5],
    [250, 0, 0.5],
  ]);
  assert.equal(delPoti(ravna.pts, 1), ravna.pts);
  // lik (lomljenka): polovica obsega kvadrata se konča v nasprotnem oglišču
  const kv = [
    [0, 0],
    [100, 0],
    [100, 100],
    [0, 100],
    [0, 0],
  ].map(([x, y]) => [x, y, 0.5]);
  assert.deepEqual(delPoti(kv, 0.5), [
    [0, 0, 0.5],
    [100, 0, 0.5],
    [100, 100, 0.5],
  ]);
  assert.deepEqual(delPoti(kv, 0.625), [
    [0, 0, 0.5],
    [100, 0, 0.5],
    [100, 100, 0.5],
    [50, 100, 0.5],
  ]);
  assert.deepEqual(delPoti(kv, 0), [
    [0, 0, 0.5],
    [0, 0, 0.5],
  ]);
});

// Predvajalnik s celimi potezami (način E-papir): platno se nariše le, ko je nova poteza cela, delne poteze ni nikoli.
test("predvajalnik, cele poteze (E-papir): izris le ob novi celi potezi, brez delne poteze", async () => {
  const { ustvariPredvajalnik } = await import("../public/zvezek/posnetek.js");
  const klici = (ime) => {
    const n = {};
    const ctx = new Proxy(
      {},
      {
        get: (o, k) => (k in o ? o[k] : (...a) => ((n[k] = (n[k] || 0) + 1), k === "createLinearGradient" || k === "createPattern" ? { addColorStop() {} } : undefined)),
        set: (o, k, v) => ((o[k] = v), true),
      },
    );
    return { ime, n, width: 0, height: 0, style: {}, getContext: () => ctx };
  };
  const g = globalThis;
  const prej = { document: g.document, devicePixelRatio: g.devicePixelRatio, raf: g.requestAnimationFrame, caf: g.cancelAnimationFrame, Path2D: g.Path2D };
  let naslednji = null;
  g.document = { createElement: () => klici("plast") };
  g.devicePixelRatio = 1;
  g.requestAnimationFrame = (f) => ((naslednji = f), 1);
  g.cancelAnimationFrame = () => {};
  g.Path2D = class {
    constructor() {
      return new Proxy({}, { get: () => () => {} });
    }
  };
  try {
    const stran = { predloga: "prazno", poteze: [s(10), s(10)] };
    const pogon = (celePoteze) => {
      const platno = klici("platno");
      const p = ustvariPredvajalnik(platno, stran, { sirina: 400, celePoteze });
      p.nastaviHitrost(1);
      const zacetek = { ...platno.n };
      p.igraj();
      // slike po 10 ms (dt je omejen na 100 ms) do konca: 100 + 150 + 100 ms
      for (let t = 10; naslednji && t <= 1000; t += 10) {
        const f = naslednji;
        naslednji = null;
        f(performance.now() + t);
      }
      return { zacetek, n: platno.n, p };
    };
    const cele = pogon(true);
    // začetna slika (papir) + ena slika ob vsaki celi potezi; tri plasti na sliko (označevalnik, črnilo, trak)
    assert.equal(cele.n.drawImage, cele.zacetek.drawImage + 2 * 3, `izrisi: ${cele.n.drawImage}`);
    // poteza peresa se riše s fill(pot), ravna s stroke; papir »prazno« le s fillRect
    assert.equal((cele.n.stroke || 0) + (cele.n.fill || 0), 0, "na glavnem platnu ni delne poteze");
    const sproti = pogon(false);
    assert.ok(sproti.n.drawImage > cele.n.drawImage * 3, `brez celih potez se riše vsako sliko (${sproti.n.drawImage})`);
    assert.ok((sproti.n.stroke || 0) + (sproti.n.fill || 0) > 0, "delna poteza se riše na glavno platno");
  } finally {
    for (const [k, v] of Object.entries({ document: prej.document, devicePixelRatio: prej.devicePixelRatio, requestAnimationFrame: prej.raf, cancelAnimationFrame: prej.caf, Path2D: prej.Path2D }))
      if (v === undefined) delete g[k];
      else g[k] = v;
  }
});

// Pregled (neskončna tabla): platno posnetka ostane omejeno tudi pri dolgi ozki tabli; navadna stran kot prej.
test("predvajalnik: platno največ 4 MP (okvir črnila 800 × 32000), razmerje po okvirju črnila; stran A4 kot prej", async () => {
  const { ustvariPredvajalnik, obmocjePosnetka, POSNETEK_TOCK } = await import("../public/zvezek/posnetek.js");
  const { OB_MAX } = await import("../public/zvezek/poteza.js");
  const g = globalThis;
  const prej = { document: g.document, devicePixelRatio: g.devicePixelRatio, Path2D: g.Path2D };
  const ctx = () => new Proxy({}, { get: (o, k) => (k in o ? o[k] : () => ({ addColorStop() {} })), set: (o, k, v) => ((o[k] = v), true) });
  const platno = () => ({ width: 0, height: 0, style: {}, getContext: ctx });
  const plasti = [];
  g.document = { createElement: () => (plasti.push(platno()), plasti.at(-1)) };
  g.devicePixelRatio = 2;
  g.Path2D = class {
    constructor() {
      return new Proxy({}, { get: () => () => {} });
    }
  };
  try {
    assert.equal(POSNETEK_TOCK, 4_000_000);
    const M = OB_MAX;
    const crta = (x0, y0, x1, y1) => ({ o: "pero", b: "modra", d: 0, r: 1, pts: [[x0, y0, 0.5], [x1, y1, 0.5]] });
    const ozka = { format: "neskoncna", ob: [-M, -M, M, M], predloga: "karo", poteze: [crta(-380, -M + 60, 380, M - 60)], predmeti: [] };
    const [X0, Y0, X1, Y1] = obmocjePosnetka(ozka);
    assert.ok(X1 - X0 >= 800 && Y1 - Y0 >= 31900, JSON.stringify([X0, Y0, X1, Y1]));
    for (const sirina of [120, 400, 720]) {
      plasti.length = 0;
      const cv = platno();
      ustvariPredvajalnik(cv, ozka, { sirina });
      for (const c of [cv, ...plasti]) assert.ok(c.width * c.height <= 4.2e6, `${sirina}: ${c.width} × ${c.height}`);
      assert.ok(Math.abs(cv.width / cv.height - (X1 - X0) / (Y1 - Y0)) < 0.01, "razmerje okvirja črnila");
      assert.equal(cv.style.width, `${sirina}px`);
    }
    // stran A4: velikost platna kot doslej (širina × dpr)
    const cv = platno();
    ustvariPredvajalnik(cv, { predloga: "karo", poteze: [crta(10, 10, 100, 100)] }, { sirina: 720 });
    assert.deepEqual([cv.width, cv.height], [1440, Math.round(1120 * (720 / 800) * 2)]);
    assert.deepEqual(obmocjePosnetka({ format: "a4l", poteze: [] }), [0, 0, 1120, 800]);
  } finally {
    for (const [k, v] of Object.entries(prej))
      if (v === undefined) delete g[k];
      else g[k] = v;
  }
});
