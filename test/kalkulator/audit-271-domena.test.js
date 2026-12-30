// AUDIT-271, ponovni pregled ChatGPT (#934, komentar 8021160204): pri racionalnih izrazih o izključitvi točk odloča
// definicijsko območje (ničle imenovalcev), ne številska rast. Preverjamo obe meji vsakega intervala in vse
// izključene točke.
import test from "node:test";
import assert from "node:assert/strict";
import { analyze, intervalsTex } from "../../public/graph/scisolve.js";

const I = (s) => analyze(s, { vars: {}, comma: true }).intervals;
const iv = (lo, hi, loIn = false, hiIn = false) => ({ lo, hi, loIn, hiIn });
const R = (...pts) => {
  const ends = [-Infinity, ...pts, Infinity];
  return ends.slice(1).map((hi, k) => iv(ends[k], hi));
};
// meje primerjamo relativno (ničle so številske), vključenost natančno
function enako(s, want) {
  const got = I(s);
  assert.equal(got.length, want.length, `${s}: ${JSON.stringify(got)}`);
  got.forEach((g, k) => {
    const w = want[k];
    for (const key of ["lo", "hi"]) {
      const [a, b] = [g[key], w[key]];
      assert.ok(
        a === b || Math.abs(a - b) <= 1e-9 * Math.max(Math.abs(b), 1e-300),
        `${s}: ${key} ${a} ≠ ${b}`,
      );
    }
    assert.equal(g.loIn, w.loIn, `${s}: loIn ${k}`);
    assert.equal(g.hiIn, w.hiIn, `${s}: hiIn ${k}`);
  });
}

test("AUDIT-271: ozek končen vrh ni pol (1/(1 + (10⁹x)²))", () => {
  enako("1/(1+(10^9*x)^2)>=1", [iv(0, 0, true, true)]);
  enako("1/(1+(10^9*x)^2)>0", R());
  enako("1/(1+(10^9*x)^2)<=1", R());
  enako("1/(x^2+10^(-18))>0", R());
  enako("1/(1+(10^7*x)^2)>0", R());
});

test("AUDIT-271: oddaljeni pol (zunaj goste mreže ±100)", () => {
  enako("1/(x-123)^2>0", R(123));
  enako("1/(x-100)^2>0", R(100));
  enako("1/(x-150)^2>10000", [iv(149.99, 150), iv(150, 150.01)]);
  enako("1/(x-150)^2>=10000", [
    iv(149.99, 150, true),
    iv(150, 150.01, false, true),
  ]);
});

test("AUDIT-271: bližnja pola 1 in 1,01", () => {
  enako("1/(x-1)^2+1/(x-1.01)^2>0", R(1, 1.01));
  enako("1/((x-1)^2*(x-1.01)^2)>0", R(1, 1.01));
});

test("AUDIT-271: zelo ozek pas ob polu (1/x² > 10¹⁶) in odpravljiva nezveznost", () => {
  enako("1/x^2>10^16", [iv(-1e-8, 0), iv(0, 1e-8)]);
  enako("1/x^2>=10^16", [iv(-1e-8, 0, true), iv(0, 1e-8, false, true)]);
  enako("1/x>10^16", [iv(0, 1e-16)]);
  enako("1/(x-7/4)<10^11", [iv(-Infinity, 1.75), iv(1.75 + 1e-11, Infinity)]);
  enako("(x-1)^2/(x-1)^2>0", R(1));
  enako("x/x<2", R(0));
  // pas, ožji od prikaza na 8 mest: zapis z več mesti, ne (5; 5)
  assert.match(
    intervalsTex(analyze("1/(x-5)^2>10^16", { vars: {}, comma: true })),
    /4\{,\}99999999;/,
  );
});

test("AUDIT-271 pregled #1673: odpravljive nezveznosti brez drobcev, preliv ni ničla, bližnji poli", () => {
  enako("(x^2-4)/(x-2)>=4", [iv(2, Infinity)]);
  enako("(x^2-4)/(x-2)<=4", [iv(-Infinity, 2)]);
  enako("(x^2-1)/(x-1)<=2", [iv(-Infinity, 1)]);
  enako("x^2/x>=0", [iv(0, Infinity)]);
  enako("x^3/x^2>=0", [iv(0, Infinity)]);
  enako("1/(1/x^2)>0", R(0));
  enako("1/(1/x)>=0", [iv(0, Infinity)]);
  enako("x/(x^2-10^(-30))<0", [iv(-Infinity, -1e-15), iv(0, 1e-15)]);
  enako("1/(x^2-10^(-40))<0", [iv(-1e-20, 1e-20)]);
  enako("0<1/x<10^16", [iv(1e-16, Infinity)]);
  // zapis: krajišča, ki se v običajnem prikazu ne ločijo, dobijo več mest (tudi točna 1/3 in 0 ob 10⁻¹⁶)
  const T = (s) => intervalsTex(analyze(s, { vars: {}, comma: true }));
  assert.equal(
    T("1/x>10^16"),
    "0 < x < 1\\cdot 10^{-16} \\quad\\Leftrightarrow\\quad x \\in (0;\\,1\\cdot 10^{-16})",
  );
  assert.doesNotMatch(T("1/(x-1/3)^2>10^16"), /frac/);
  assert.match(T("1/(x-120)^2>10^26"), /119\{,\}9999999999999;/);
  assert.equal(
    T("x^2<4"),
    "-2 < x < 2 \\quad\\Leftrightarrow\\quad x \\in (-2;\\,2)",
  );
});

test("AUDIT-271 pregled 2 #1673: pola 10⁻¹³ narazen, natančen prikaz, hitrost pri stopnji 60", () => {
  const p = 1 + 1e-13;
  enako("1/(x-1)>=1/(x-1-10^(-13))", [iv(1, p)]);
  enako("1/(x-1)<1/(x-1-10^(-13))", [iv(-Infinity, 1), iv(p, Infinity)]);
  enako("1/((x-1)*(x-1-10^(-13)))>=1/((x-1)*(x-1-10^(-13)))", [
    iv(-Infinity, 1),
    iv(1, p),
    iv(p, Infinity),
  ]);
  const T = (s) => intervalsTex(analyze(s, { vars: {}, comma: true }));
  assert.match(
    T("((x-1)^2-10^(-30))/(x-5)>0"),
    /\(0\{,\}999999999999999;\\,1\{,\}000000000000001\)/,
  );
  assert.match(
    T("((x-1)^2-10^(-30))/(x-5)<0"),
    /\(1\{,\}000000000000001;\\,5\)/,
  );
  for (const s of [
    "1<1/((x-1)^20*(x-2)^20*(x-3)^20)<2",
    "1/(x^4-10x^2+1)^15>1",
  ]) {
    const t = performance.now();
    analyze(s, { vars: {}, comma: true });
    assert.ok(performance.now() - t < 2000, s);
  }
});

test("AUDIT-271: kontrole, ki so že bile prav, ostanejo", () => {
  enako("-9/(x+3)^2<=-4", [iv(-4.5, -3, true), iv(-3, -1.5, false, true)]);
  enako("1/((x-2)*(x+3))^2>0", R(-3, 2));
  enako("1/(x-1/3)^4>=16", [
    iv(-1 / 6, 1 / 3, true),
    iv(1 / 3, 5 / 6, false, true),
  ]);
  enako("1/(x-0.123)^2>1000000", [iv(0.122, 0.123), iv(0.123, 0.124)]);
  enako("1/(x-1)^2>4", [iv(0.5, 1), iv(1, 1.5)]);
  enako("1/x^2>=1", [iv(-1, 0, true), iv(0, 1, false, true)]);
  enako("(x+1)/(x-2)^2>0", [iv(-1, 2), iv(2, Infinity)]);
  enako("x^2<4", [iv(-2, 2)]);
  // neracionalni izrazi ostanejo na številskem iskanju polov
  enako("ln(x^2)<0", [iv(-1, 0), iv(0, 1)]);
});
