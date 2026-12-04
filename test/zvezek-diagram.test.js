import { test } from "node:test";
import assert from "node:assert/strict";
import { urediDiagram, konicaOb, vrstaRavne } from "../public/zvezek/diagram.js";

// prostoročna poteza skozi oglišča (zgoščena, z rahlim tresenjem)
const crta = (oglisca, korak = 4) => {
  const out = [];
  let n = 0;
  for (let i = 0; i + 1 < oglisca.length; i++) {
    const [a, b] = [oglisca[i], oglisca[i + 1]];
    const k = Math.max(1, Math.round(Math.hypot(b[0] - a[0], b[1] - a[1]) / korak));
    for (let j = 0; j < k; j++, n++) out.push([a[0] + ((b[0] - a[0]) * j) / k + Math.sin(n * 1.7) * 1.2, a[1] + ((b[1] - a[1]) * j) / k + Math.cos(n * 2.3) * 1.2, 0.5]);
  }
  out.push([...oglisca.at(-1), 0.5]);
  return out;
};
const pero = (pts) => ({ o: "pero", b: "modra", d: 0, pts });
const skatla = (x0, y0, x1, y1) => pero(crta([[x0, y0], [x1, y0], [x1, y1], [x0, y1], [x0 + 2, y0 + 1]]));
const blizu = (p, q, r = 1.5) => Math.hypot(p[0] - q[0], p[1] - q[1]) <= r;

test("ideja 43: skica sile na telo → pravokotnik, puščica iz dveh potez s prijemališčem v središču, navpično", () => {
  const telo = skatla(300, 300, 500, 420); // središče (400, 360)
  const sila = pero(crta([[404, 364], [409, 540]])); // skoraj navpično navzdol, začne blizu središča
  const konica = pero(crta([[394, 522], [409, 541], [424, 521]], 2)); // »V« ob spodnjem koncu
  const crka = pero(crta([[420, 560], [420, 580], [432, 580]], 2)); // oznaka (majhna): ostane
  const { nove, odstrani, spremenjenih } = urediDiagram([telo, sila, konica, crka]);
  assert.deepEqual(odstrani, [2]);
  assert.equal(nove[2], null);
  assert.equal(nove[3], crka);
  assert.equal(spremenjenih, 3);
  assert.equal(nove[0].r, 1);
  assert.equal(vrstaRavne(nove[0].pts), "lik");
  const p = nove[1].pts;
  assert.equal(vrstaRavne(p), "puscica");
  assert.ok(blizu(p[0], [400, 360], 3), `prijemališče ${p[0]}`);
  assert.ok(Math.abs(p[1][0] - p[0][0]) < 1e-9, "navpična sila");
  assert.ok(p[1][1] > 520, "konica spodaj");
  assert.ok(nove[1].okvir && nove[1].r === 1);
});

test("ideja 43: dve škatli v vrsto in povezovalnik od roba do roba", () => {
  const a = skatla(100, 200, 220, 280); // središče y 240
  const b = skatla(400, 208, 520, 288); // središče y 248 → poravnano
  const vez = pero(crta([[230, 236], [392, 252]]));
  const { nove } = urediDiagram([a, b, vez]);
  const cy = (s) => (s.okvir.y0 + s.okvir.y1) / 2;
  assert.ok(Math.abs(cy(nove[0]) - cy(nove[1])) < 1e-6, "v isti vrsti");
  const [A, B] = nove[2].pts;
  assert.ok(Math.abs(A[0] - nove[0].okvir.x1) < 2.5, `začetek na desnem robu ${A}`);
  assert.ok(Math.abs(B[0] - nove[1].okvir.x0) < 2.5, `konec na levem robu ${B}`);
});

test("ideja 43: brez oblik ni sprememb (besedilo ostane), konica le ob koncu daljice", () => {
  const besedilo = [pero(crta([[10, 10], [14, 30], [20, 12]], 2)), pero(crta([[30, 10], [30, 30]], 2))];
  const r = urediDiagram(besedilo);
  assert.equal(r.spremenjenih, 0);
  assert.deepEqual(r.nove, besedilo);
  assert.equal(konicaOb([0, 0], [200, 0], crta([[100, -15], [120, 0], [100, 15]], 2)), null);
  const u = konicaOb([0, 0], [200, 0], crta([[182, -14], [200, 0], [182, 14]], 2));
  assert.ok(u && blizu(u.do, [200, 0]) && u.krak > 15);
  // označevalnik in že ravne oblike brez povezav ostanejo
  const ozn = { o: "oznacevalec", b: "rumena", d: 0, pts: crta([[0, 0], [300, 0]]) };
  assert.equal(urediDiagram([ozn]).nove[0], ozn);
});

test("ideja 43: na karu se daljica pripne na presečišče, konica, narisana malo mimo, se vseeno zlije", () => {
  const sila = pero(crta([[403, 363], [409, 540]]));
  const konica = pero(crta([[394, 522], [409, 541], [424, 521]], 3));
  const { nove, odstrani } = urediDiagram([sila, konica], { karo: true });
  assert.deepEqual(odstrani, [1]);
  assert.deepEqual(nove[0].pts.slice(0, 2).map(([x, y]) => [x, y]), [[400, 360], [400, 540]]);
});

test("ideja 43 (pregled): številke, ulomkova črta, tla, majhni liki in kot ravnila ostanejo", () => {
  const telo = skatla(300, 300, 500, 420);
  const ena = pero(crta([[340, 330], [342, 370]], 2)); // »1« v telesu
  const enaZunaj = pero(crta([[510, 330], [512, 370]], 2)); // »1« ob desnem robu
  const ulomek = pero(crta([[330, 362], [380, 361]], 3)); // ulomkova črta v telesu (blizu središča)
  const tla = pero(crta([[290, 424], [510, 424]])); // tla tik pod telesom
  const nic = pero(crta([[560, 300], [571, 306], [571, 324], [560, 330], [549, 324], [549, 306], [559, 300]], 2)); // »0«
  const { nove } = urediDiagram([telo, ena, enaZunaj, ulomek, tla, nic]);
  assert.equal(nove[1], ena);
  assert.equal(nove[2], enaZunaj);
  assert.equal(nove[5], nic, "majhna ničla ni osmerokotnik");
  const [u0, u1] = nove[3].pts;
  assert.ok(Math.abs(u0[0] - 330) < 3 && Math.abs(u1[0] - 380) < 3, `ulomkova črta ostane ${u0} ${u1}`);
  assert.ok(nove[4].pts.every(([, y]) => Math.abs(y - 424) < 2.5), "tla ne skočijo na rob telesa");
  // že ravna črta (ravnilo) pod kotom 40° ohrani kot
  const r = 150, k = (40 * Math.PI) / 180;
  const ravnilo = { o: "pero", b: "modra", d: 0, r: 1, pts: [[100, 700, 0.5], [100 + r * Math.cos(k), 700 - r * Math.sin(k), 0.5]] };
  assert.equal(urediDiagram([ravnilo]).nove[0], ravnilo);
  // trenje: rep puščice ob spodnji ploskvi (ne na desnem robu)
  const trenje = { o: "pero", b: "modra", d: 0, r: 1, pts: [[450, 410], [580, 410], [566, 402], [580, 410], [566, 418]].map(([x, y]) => [x, y, 0.5]) };
  const t = urediDiagram([telo, trenje]).nove[1].pts;
  assert.ok(Math.abs(t[0][0] - 450) < 1 && Math.abs(t[0][1] - 420) < 2, `rep na spodnji ploskvi ${t[0]}`);
});

test("ideja 43 (pregled): na karu poravnava le za cele kvadratke (liki ostanejo na črtah)", () => {
  const a = { o: "pero", b: "modra", d: 0, r: 1, pts: [[300, 300], [400, 300], [400, 420], [300, 420], [300, 300]].map(([x, y]) => [x, y, 0.5]) };
  const b = { o: "pero", b: "modra", d: 0, r: 1, pts: [[500, 300], [600, 300], [600, 440], [500, 440], [500, 300]].map(([x, y]) => [x, y, 0.5]) };
  const r = urediDiagram([a, b], { karo: true });
  assert.equal(r.spremenjenih, 0);
  const c = { ...b, pts: b.pts.map(([x, y]) => [x, y + 20, 0.5]) }; // središči 360 in 390: 30 > prag, brez poravnave
  assert.equal(urediDiagram([a, c], { karo: true }).spremenjenih, 0);
  const d = { ...a, pts: a.pts.map(([x, y]) => [x + 200, y + 10, 0.5]) }; // središče 370, premik −10 ni cel kvadratek
  assert.equal(urediDiagram([a, d], { karo: true }).spremenjenih, 0);
  const e = { ...a, pts: a.pts.map(([x, y]) => [x + 200, y + 0, 0.5]) };
  assert.equal(urediDiagram([a, e], { karo: true }).spremenjenih, 0, "že poravnana");
});

test("ideja 43 (drugi pregled): kratka sila mg ostane cela, dolga os z majhno konico, drugi pritisk brez sprememb", () => {
  const telo = skatla(300, 300, 440, 380); // središče (370, 340)
  const mg = pero(crta([[371, 341], [370, 395]]));
  const glava = pero(crta([[363, 386], [370, 396], [377, 386]], 2));
  const r = urediDiagram([telo, mg, glava]);
  const p = r.nove[1].pts;
  assert.equal(vrstaRavne(p), "puscica");
  assert.ok(blizu(p[0], [370, 340], 2) && p[1][1] > 392, `mg ${p[0]} → ${p[1]}`);
  // os y (dolga 295) z 12 px konico
  const os = pero(crta([[401, 600], [400, 305]]));
  const k = pero(crta([[392, 316], [400, 304], [408, 316]], 2));
  const o = urediDiagram([os, k]);
  assert.deepEqual(o.odstrani, [1]);
  assert.equal(vrstaRavne(o.nove[0].pts), "puscica");
  // tri škatle s središči 130, 138, 146: vse v vrsto naenkrat; drugi pritisk nič ne spremeni (oblik > 0)
  const s3 = [100, 300, 500].map((x, i) => skatla(x, 100 + 8 * i, x + 100, 160 + 8 * i));
  const prvic = urediDiagram(s3);
  const cy = prvic.nove.map((s) => (s.okvir.y0 + s.okvir.y1) / 2);
  assert.ok(Math.max(...cy) - Math.min(...cy) < 1e-6, JSON.stringify(cy));
  const drugic = urediDiagram(prvic.nove);
  assert.equal(drugic.spremenjenih, 0);
  assert.ok(drugic.oblik >= 3);
});

test("ideja 43 (drugi pregled): klanec in klada se ne poravnata, upor se zravna, polna stran hitro", () => {
  const klanec = pero(crta([[100, 500], [500, 500], [500, 270], [102, 498]]));
  const klada = pero(crta([[380, 330], [440, 296], [460, 330], [400, 364], [381, 331]]));
  const r = urediDiagram([klanec, klada]);
  for (const s of r.nove) if (s.r) assert.ok(s.okvir.x1 > 0); // brez napake
  const ok = (s) => [(s.okvir.x0 + s.okvir.x1) / 2, (s.okvir.y0 + s.okvir.y1) / 2];
  const k0 = urediDiagram([klanec]).nove[0], k1 = r.nove[0];
  assert.ok(blizu(ok(k0), ok(k1), 0.01), "klanec ni premaknjen zaradi klade");
  // upor 60 × 16 postane pravokotnik
  const upor = skatla(200, 200, 260, 216);
  assert.equal(urediDiagram([upor]).nove[0].r, 1);
  // 3000 potez (100 škatel, 400 črt, ostalo črke): pod 1,5 s tudi na počasnejši napravi
  const poteze = [];
  for (let i = 0; i < 100; i++) poteze.push(skatla(40 + (i % 10) * 70, 40 + Math.floor(i / 10) * 100, 90 + (i % 10) * 70, 90 + Math.floor(i / 10) * 100));
  for (let i = 0; i < 400; i++) poteze.push(pero(crta([[20 + (i % 20) * 38, 20 + Math.floor(i / 20) * 50], [50 + (i % 20) * 38, 60 + Math.floor(i / 20) * 50]])));
  while (poteze.length < 3000) {
    const x = (poteze.length * 37) % 760, y = (poteze.length * 53) % 1080;
    poteze.push(pero(crta([[x, y], [x + 4, y + 12], [x + 8, y]], 2)));
  }
  const t0 = performance.now();
  urediDiagram(poteze);
  const ms = performance.now() - t0;
  console.log(`# uredi diagram, 3000 potez: ${Math.round(ms)} ms (manjše je boljše; cilj pod 500 ms)`);
  assert.ok(ms < 1500, `${ms} ms`);
});
