// Funkcije in premice v besedilu (seznam vrzeli niti »Povečaj pokritost matematičnega preverjanja«, 10. 12. 2026):
// ničle, definicijsko območje (koren, logaritem), naraščanje in padanje polinoma, inverzna funkcija (linearna in
// lomljena linearna), vrednost kompozituma, pol in vodoravna asimptota racionalne funkcije, enačba premice skozi dve
// točki ali skozi točko vzporedno / pravokotno na dano premico.
//
// Zaprti svet kot v predloge.js: vsaka predloga je cel stavek (^…$), podatki imajo točno vlogo, vse drugo vrne null.
// Množice rešitev računa točni reševalec resi.js (celična razdelitev), vrednosti vrednosti.js, vse v ℚ(√m).
import { zetoni, razcleni, verigaRelacij } from "./zapis.js";
import { vRf, primerjaj as primerjajMnozico } from "./resi.js";
import { rf, rfadd, rfmul, rfdiv, rfsub, konst, X, pocisti, stopnja, pvred, rfvred, racionalniRazcep, nicle } from "./polinomi.js";
import { Q, NIC, qadd, qsub, qmul, qdiv, qneg, qzero, qeq, qstr, qsign, R, jeRac, sjeEnak, sadd, ssign, med, izMeje } from "./stevila.js";
import { vrednost, enakaVrednost, primerjajVrednost } from "./vrednosti.js";
import { intervaliOdgovora } from "../jedro-vr.js";

export const LEAN_FUNKCIJE = Object.freeze({
  nicle: ["alg_011", "fun_032"],
  obmocje: ["pow_006", "fun_024", "alg_014"],
  monotonost: ["der_017", "der_003", "alg_014"],
  inverzna: ["fun_002"],
  kompozitum: ["fun_001"],
  asimptote: ["fun_038", "fun_037"],
  premica: ["fun_007", "fun_008", "fun_009", "fun_011"],
});

const F = String.raw`([a-z])\s*\(\s*x\s*\)\s*=\s*`; // »f(x) = «
const KONEC = String.raw`\s*[.?]?$`;
const izrazX = (s) => razcleni(zetoni(s), ["x"]);
// racionalna funkcija v x; zapis, ki bi pri pretvorbi izgubil definicijsko območje (»x/(1/x)«, »x^0«, »x^-1«),
// je brez sodbe: vRf krajša in tako skrije luknje
const imaX = (n) => n.t === "var" || ["a", "b"].some((k) => n[k] && imaX(n[k])) || (n.args || []).some(imaX);
function brezLukenj(n) {
  if (n.t === "op" && n.op === "pow" && imaX(n.a) && !(n.b.t === "num" && n.b.q[1] === 1n && n.b.q[0] > 0n)) return false;
  if (n.t === "op" && n.op === "div" && imaX(n.b) && imaDeljenjeZX(n.b)) return false;
  return ["a", "b"].every((k) => !n[k] || brezLukenj(n[k])) && (n.args || []).every(brezLukenj);
}
const imaDeljenjeZX = (n) => (n.t === "op" && n.op === "div" && imaX(n.b)) || ["a", "b"].some((k) => n[k] && imaDeljenjeZX(n[k])) || (n.args || []).some(imaDeljenjeZX);
const rfX = (s) => {
  const n = izrazX(s);
  if (!brezLukenj(n)) throw Error("zapis skrije definicijsko območje");
  return vRf(n, "x");
};
// imenovalci z x v zapisu (stopnja vsakega imenovalca); za inverzno funkcijo
const imenovalciX = (n, out = []) => {
  if (n.t === "op" && n.op === "div" && imaX(n.b)) out.push(stopnja(vRf(n.b, "x").n));
  for (const k of ["a", "b"]) if (n[k]) imenovalciX(n[k], out);
  for (const a of n.args || []) imenovalciX(a, out);
  return out;
};
// izraz brez vejic in podpičij (vejica je seznam ali decimalna vejica: brez sodbe)
const cist = (s) => !/[,;]/.test(s) && s.trim().length > 0;

// ---------- predloge nalog ----------
function stevec(t) {
  const [a, b = "1"] = t.split("/");
  return [BigInt(a), BigInt(b)];
}
const q = (t) => Q(...stevec(t));
const TOCKA = String.raw`\(\s*(-?\d+(?:/\d+)?)\s*,\s*(-?\d+(?:/\d+)?)\s*\)`;
const PREDLOGE = [
  // »Poišči ničle polinoma p(x) = x^3 - 4x.«
  ["nicle", new RegExp(String.raw`^(?:Poišči|Določi|Izračunaj)\s+(?:vse\s+)?(?:realne\s+)?ničle\s+(?:polinoma|funkcije)\s+${F}(.+?)${KONEC}`, "iu"),
    (m) => {
      if (!cist(m[2])) return null;
      // »ničle« brez »realne«: pri nerealnih ničlah bi lahko šlo za kompleksne, brez sodbe
      const { ostanek } = racionalniRazcep(rfX(m[2]).n);
      if (ostanek.length === 3 && !/realne/i.test(m[0])) {
        const [c, b, a] = ostanek;
        if (qsign(qsub(qmul(b, b), qmul(Q(4n), qmul(a, c)))) < 0) return null;
      }
      return { vrsta: "nicle", naloga: `${m[2]} = 0` };
    }],
  // »Določi definicijsko območje funkcije f(x) = sqrt(6 - 2x).«
  ["obmocje", new RegExp(String.raw`^Določi\s+(?:naravno\s+)?definicijsko\s+območje\s+funkcije\s+${F}(.+?)${KONEC}`, "iu"),
    (m) => {
      const z = /^(sqrt|√|ln|lg|log_\{?\d+\}?)\s*\((.+)\)$/.exec(m[2].trim());
      if (!z || !cist(z[2]) || izrazX(m[2]).t !== "fn") return null;
      const baza = /^log_\{?(\d+)\}?$/.exec(z[1]);
      if (baza && (Number(baza[1]) < 2)) return null; // osnova 0 ali 1 ni logaritem
      rfX(z[2]); // notranjost mora biti racionalna v x
      return { vrsta: "obmocje", naloga: `${z[2]} ${/sqrt|√/.test(z[1]) ? ">=" : ">"} 0` };
    }],
  // »Na katerem intervalu narašča f(x) = x^2 - 4x?«
  ["monotonost", new RegExp(String.raw`^(?:Na\s+katerem\s+intervalu|Na\s+katerih\s+intervalih|Kje)\s+(narašča|pada)\s+(?:funkcija\s+)?${F}(.+?)${KONEC}`, "iu"),
    (m) => {
      if (!cist(m[3])) return null;
      const p = rfX(m[3]);
      if (stopnja(p.d) !== 0 || stopnja(p.n) < 2) return null; // samo polinom stopnje vsaj 2
      const c = qdiv(Q(1n), p.d[0]);
      const odv = p.n.slice(1).map((a, i) => qmul(qmul(a, Q(BigInt(i + 1))), c));
      const izraz = odv.map((a, i) => (qzero(a) ? null : i === 0 ? `(${qstr(a)})` : `(${qstr(a)})*x${i > 1 ? `^${i}` : ""}`)).filter(Boolean).join(" + ");
      const glagol = m[1].toLowerCase();
      const zn = glagol === "narašča" ? ">" : "<";
      return { vrsta: "monotonost", naloga: `${izraz} ${zn} 0`, odv, glagol, intervali: maksimalni(odv, glagol === "narašča" ? 1 : -1) };
    }],
  // »Poišči inverzno funkcijo k f(x) = 3x - 6.«
  ["inverzna", new RegExp(String.raw`^(?:Poišči|Določi|Zapiši|Izračunaj)\s+(?:predpis\s+)?inverzn\w+\s+funkcij\w+\s+(?:k\s+|za\s+)?(?:funkciji\s+|funkcije\s+)?${F}(.+?)${KONEC}`, "iu"),
    (m) => {
      if (!cist(m[2])) return null;
      const f = rfX(m[2]);
      // linearna ax + b (a ≠ 0) ali lomljena linearna (ax + b)/(cx + d), ad − bc ≠ 0
      if (stopnja(f.n) > 1 || stopnja(f.d) > 1 || stopnja(f.n) < 0) return null;
      const [b, a] = [f.n[0] || NIC, f.n[1] || NIC];
      const [d, c] = [f.d[0] || NIC, f.d[1] || NIC];
      if (qzero(qsub(qmul(a, d), qmul(b, c)))) return null;
      return { vrsta: "inverzna", f };
    }],
  // »f(x) = x^2 + 1, g(x) = 2x - 3. Izračunaj (f ∘ g)(2).«
  ["kompozitum", new RegExp(String.raw`^${F}(.+?),\s*${F}(.+?)\.\s*Izračunaj\s+(?:\(\s*([a-z])\s*∘\s*([a-z])\s*\)\s*\(\s*(-?\d+(?:/\d+)?)\s*\)|([a-z])\s*\(\s*([a-z])\s*\(\s*(-?\d+(?:/\d+)?)\s*\)\s*\))${KONEC}`, "iu"),
    (m) => {
      if (m[1] === m[3] || !cist(m[2]) || !cist(m[4])) return null;
      const [zun, not, t] = m[5] ? [m[5], m[6], m[7]] : [m[8], m[9], m[10]];
      const fun = { [m[1]]: rfX(m[2]), [m[3]]: rfX(m[4]) };
      if (!fun[zun] || !fun[not]) return null;
      const g = rfvred(fun[not], R(Q(...stevec(t))));
      if (!g) return null;
      const v = rfvred(fun[zun], g);
      if (!v || !jeRac(v)) return null;
      return { vrsta: "kompozitum", izraz: qstr(v.p), oznake: [`(${zun}∘${not})(${t})`, `${zun}(${not}(${t}))`] };
    }],
  // »Določi pol in vodoravno asimptoto funkcije f(x) = (2x + 1)/(x - 3).«
  ["asimptote", new RegExp(String.raw`^Določi\s+(pol(?:e)?|vodoravno\s+asimptoto|pol(?:e)?\s+in\s+vodoravno\s+asimptoto)\s+funkcije\s+${F}(.+?)${KONEC}`, "iu"),
    (m) => {
      if (!cist(m[3])) return null;
      const f = rfX(m[3]);
      if (stopnja(f.d) < 1) return null;
      // konstantna funkcija z luknjo (»(-2x + 4)/(-x + 2)«): asimptota in pol nista enoznačna
      if (stopnja(f.n) === stopnja(f.d) && f.n.every((c, i) => qzero(qsub(qmul(c, f.d.at(-1)), qmul(f.d[i], f.n.at(-1)))))) return null;
      const polI = /pol/i.test(m[1]), asI = /asimptot/i.test(m[1]);
      let poli = null, asimptota = null;
      if (polI) {
        const { ostanek } = racionalniRazcep(f.d);
        if (ostanek.length > 3) return null; // ničle imenovalca niso vse znane
        poli = nicle(f.d);
        // skupna ničla števca in imenovalca: odpravljiva ali višja stopnja, brez sodbe
        if (poli.some((p) => { const v = pvred(f.n, p); return qzero(v.p) && qzero(v.q); })) return null;
        if (!poli.length) return null;
      }
      if (asI) {
        const dn = stopnja(f.n), dd = stopnja(f.d);
        if (dn > dd) return null; // nima vodoravne asimptote
        asimptota = R(dn < dd ? NIC : qdiv(f.n[dn], f.d[dd]));
      }
      return { vrsta: "asimptote", poli, asimptota };
    }],
  // »Zapiši enačbo premice skozi točki A(1, 2) in B(3, 8).« / »…, ki gre skozi T(2, 1) in je vzporedna premici y = 3x - 4.«
  ["premica", new RegExp(String.raw`^Zapiši\s+enačbo\s+premice,?\s+(?:ki\s+gre\s+)?skozi\s+(?:točki\s+)?([A-Z])\s*${TOCKA}\s+in\s+(?:([A-Z])\s*${TOCKA}|je\s+(vzporedna\s+premici|pravokotna\s+na\s+premico)\s+(y\s*=\s*[^,;]+?))${KONEC}`, "u"),
    (m) => {
      const A = [q(m[2]), q(m[3])];
      if (m[4]) {
        if (m[4] === m[1]) return null;
        const B = [q(m[5]), q(m[6])];
        if (qeq(A[0], B[0]) && qeq(A[1], B[1])) return null;
        // (y2 − y1)(x − x1) − (x2 − x1)(y − y1) = 0
        const dy = qsub(B[1], A[1]), dx = qsub(B[0], A[0]);
        return { vrsta: "premica", p: [dy, qneg(dx), qsub(qmul(dx, A[1]), qmul(dy, A[0]))] };
      }
      const l = linearnaXY(m[8]);
      if (!l || qzero(l[1])) return null; // dana premica v obliki y = kx + n
      let [a, b] = [l[0], l[1]];
      if (/pravokotna/.test(m[7])) [a, b] = [qneg(b), a];
      return { vrsta: "premica", p: [a, b, qneg(qadd(qmul(a, A[0]), qmul(b, A[1])))] };
    }],
];

// največji intervali, kjer je predznak odvoda ves čas enak `smer` (osamljene ničle odvoda so znotraj: x^3 narašča na ℝ)
function maksimalni(odv, smer) {
  const nicl = nicle(odv); // napaka, ko ničel odvoda ne znamo vseh izračunati
  const vzorci = nicl.length
    ? [sadd(nicl[0], R(Q(-1n))), ...nicl.slice(1).map((t, i) => R(med(nicl[i], t))), sadd(nicl.at(-1), R(Q(1n)))]
    : [R(NIC)];
  const out = [];
  vzorci.forEach((v, i) => {
    if (ssign(pvred(odv, v)) !== smer) return;
    const l = i ? nicl[i - 1] : null, d = i < nicl.length ? nicl[i] : null;
    const zadnji = out.at(-1);
    if (zadnji && zadnji.d && l && sjeEnak(zadnji.d, l)) zadnji.d = d;
    else out.push({ l, d });
  });
  return out;
}

/** Naloga → opis predloge ali null. */
export function funkcija(naloga) {
  const s = String(naloga || "").trim();
  for (const [, re, f] of PREDLOGE) {
    const m = re.exec(s);
    if (!m) continue;
    try {
      return f(m);
    } catch (e) {
      if (!(e instanceof Error) || e instanceof TypeError || e instanceof RangeError) throw e;
      return null;
    }
  }
  return null;
}
export const prepoznaFunkcijo = (naloga) => funkcija(naloga) !== null;

// ---------- odgovori ----------
// »x1 = 0, x2 = 2 in x3 = -2«, »0, 2, -2«, »ničle so x = 0 in x = 2« → »x = 0 ali x = 2 ali …«
function seznamVrednosti(o) {
  const s = o.replace(/^\s*(?:ničl[aei]\s+(?:so|sta|je)|rešitv[ei]\s+(?:so|sta))\s*:?\s*/i, "");
  const kosi = s.split(/,\s+|\s*;\s*|\s+in\s+|\s+ter\s+|\s+ali\s+/);
  if (kosi.length > 12) throw Error("predolg seznam");
  return kosi
    .map((k) => k.trim().replace(/^x\s*_?\s*\{?\d\}?\s*=/, "x ="))
    .map((k) => (/[=<>≤≥]/.test(k) ? k : `x = ${k}`))
    .join(" ali ");
}
// intervalni zapis »(-∞, 3]«, »[2, ∞) ∪ (−∞, −1)«, »D = (-∞, 3]«, »x ∈ [3, ∞)« → neenačbe; null, če ni intervalov
function izIntervalov(o) {
  const s = o.replace(/^\s*(?:D\s*_?\s*\{?f\}?|D\s*\(\s*f\s*\)|D)\s*=\s*/, "").replace(/^\s*x\s*∈\s*/, "");
  if (!/^[[(]/.test(s.trim())) return null;
  const kosi = s.split(/\s*∪\s*|\s+U\s+/);
  const NESK = /^\+?(?:∞|inf)$/, MNESK = /^-(?:∞|inf)$/;
  return kosi
    .map((k) => {
      const m = /^\s*([[(])\s*([^,[\]()]+?)\s*,\s*([^,[\]()]+?)\s*([\])])\s*$/.exec(k);
      if (!m) throw Error("interval");
      const [, l, a, b, d] = m;
      const zl = l === "[", zd = d === "]";
      if ((MNESK.test(a) && zl) || (NESK.test(b) && zd) || NESK.test(a) || MNESK.test(b)) throw Error("neskončnost");
      if (MNESK.test(a) && NESK.test(b)) throw Error("vsa realna števila");
      if (MNESK.test(a)) return `x ${zd ? "<=" : "<"} ${b}`;
      if (NESK.test(b)) return `x ${zl ? ">=" : ">"} ${a}`;
      return `${a} ${zl ? "<=" : "<"} x ${zd ? "<=" : "<"} ${b}`;
    })
    .join(" ali ");
}
function mnozica(naloga, o) {
  const iv = intervaliOdgovora(o, "x");
  if (!iv) throw Error("odgovor ni množica");
  return { iv, r: primerjajMnozico(naloga, iv, "x") };
}
// linearna oblika ax + by + c (iz »L = D«) ali null
function linearnaXY(s) {
  try {
    const { deli, rels } = verigaRelacij(s, ["x", "y"]);
    if (rels.length !== 1 || rels[0] !== "eq") return null;
    const [l, d] = deli.map(lin);
    return [qsub(l[0], d[0]), qsub(l[1], d[1]), qsub(l[2], d[2])];
  } catch (e) {
    if (!(e instanceof Error) || e instanceof TypeError || e instanceof RangeError) throw e;
    return null;
  }
}
function lin(n) {
  const K = (c) => [NIC, NIC, c];
  switch (n.t) {
    case "num":
      return K(n.q);
    case "var":
      return n.ime === "x" ? [Q(1n), NIC, NIC] : [NIC, Q(1n), NIC];
    case "neg":
      return lin(n.a).map(qneg);
    case "op": {
      const a = lin(n.a), b = lin(n.b);
      const konstanta = (v) => qzero(v[0]) && qzero(v[1]);
      if (n.op === "add") return a.map((v, i) => qadd(v, b[i]));
      if (n.op === "sub") return a.map((v, i) => qsub(v, b[i]));
      if (n.op === "mul" && konstanta(a)) return b.map((v) => qmul(v, a[2]));
      if (n.op === "mul" && konstanta(b)) return a.map((v) => qmul(v, b[2]));
      if (n.op === "div" && konstanta(b) && !qzero(b[2])) return a.map((v) => qdiv(v, b[2]));
      throw Error("ni linearno");
    }
    default:
      throw Error("ni linearno");
  }
}
const vrStr = (v) => (jeRac(v) ? qstr(v.p) : `${qstr(v.p)} + (${qstr(v.q)})*√(${v.m})`);

/** Primerjava odgovora z nalogo iz predloge; vrže napako, ko sodbe ni. */
export function primerjajFunkcijo(naloga, odgovor) {
  const f = funkcija(naloga);
  if (!f) throw Error("ni predloge");
  const o = String(odgovor).trim();
  const lean = LEAN_FUNKCIJE[f.vrsta];
  switch (f.vrsta) {
    case "nicle": {
      const { r } = mnozica(f.naloga, seznamVrednosti(o));
      return { izid: r.izid, lean: [...lean, ...r.lean] };
    }
    case "obmocje": {
      const { r } = mnozica(f.naloga, izIntervalov(o) ?? o);
      return { izid: r.izid, lean: [...lean, ...r.lean] };
    }
    case "monotonost": {
      // glagol v odgovoru mora biti glagol naloge (»pada na (2, ∞)« ni odgovor na »narašča«)
      const g = /(?<!\p{L})(narašč\p{L}*|pad\p{L}*)/iu.exec(o);
      if (g && !g[1].toLowerCase().startsWith(f.glagol === "narašča" ? "narašč" : "pad")) throw Error("drug glagol");
      const s = o.replace(/^\s*(?:f\s+)?(?:narašča|pada)\s+(?:na\s+(?:intervalu\s+)?|za\s+)?/i, "").replace(/^\s*na\s+(?:intervalu\s+)?/i, "");
      const iv = intervaliOdgovora(izIntervalov(s) ?? s, "x");
      if (!iv) throw Error("odgovor ni množica");
      const dani = iv.map((t) => ({ l: t.levo && izMeje(t.levo), d: t.desno && izMeje(t.desno) }));
      if (dani.some((t) => t.l && t.d && sjeEnak(t.l, t.d))) throw Error("točka ni interval");
      // enako: isti največji intervali; robna točka (ničla odvoda) je lahko vključena ali ne
      const isti = (a, b) => (a === null ? b === null : b !== null && sjeEnak(a, b));
      const ujema = dani.length === f.intervali.length && dani.every((t) => f.intervali.some((p) => isti(t.l, p.l) && isti(t.d, p.d)));
      if (ujema) return { izid: "enako", lean };
      // sicer sodba le, ko se množici razlikujeta na intervalu, ne le v posameznih točkah
      const r = primerjajMnozico(f.naloga, iv, "x");
      const celica = (c) => c.levo === null || c.desno === null || JSON.stringify(c.levo) !== JSON.stringify(c.desno);
      // vrsta sodbe samo iz razlik na intervalih (posamezna točka ne naredi »oboje«)
      const M = r.manjka.some(celica), O = r.dodatne.some(celica);
      if (M || O) return { izid: M && O ? "oboje" : M ? "manjka" : "odvec", lean };
      throw Error("razlika le v točkah");
    }
    case "inverzna": {
      const m = /^\s*(?:f\s*\^\s*\{?\s*-\s*1\s*\}?|f⁻¹|f\s*\^\s*\(\s*-\s*1\s*\))\s*\(\s*x\s*\)\s*=\s*(.+)$|^\s*y\s*=\s*(.+)$/.exec(o);
      // brez oznake le izraz v x (»(x + 6)/3«); »x = (y + 6)/3« ni zapis inverzne funkcije
      if (!m && /[=<>≤≥]/.test(o)) throw Error("oznaka inverzne funkcije");
      const zapis = m ? m[1] ?? m[2] : o;
      const e = rfX(zapis);
      // brez skrite luknje: pri linearni f inverzna nima imenovalca z x, pri lomljeni linearni največ enega linearnega
      const im = imenovalciX(izrazX(zapis));
      const lomljena = stopnja(f.f.d) === 1;
      if (lomljena ? im.length > 1 || im.some((d) => d !== 1) : im.length > 0) throw Error("imenovalec");
      // f(E(x)) = x kot racionalni funkciji
      const fe = rfdiv(rfadd(rfmul(rf(konst(f.f.n[1] || NIC)), e), rf(konst(f.f.n[0] || NIC))), rfadd(rfmul(rf(konst(f.f.d[1] || NIC)), e), rf(konst(f.f.d[0] || NIC))));
      const razlika = rfsub(fe, rf(X));
      return { izid: pocisti(razlika.n).length === 0 ? "enako" : "napaka", lean };
    }
    case "kompozitum": {
      const m = /^\s*(.+?)\s*=\s*(.+)$/.exec(o);
      let s = o;
      if (m) {
        if (!f.oznake.includes(m[1].replace(/\s+/g, "").replace(/[◦°o](?=[a-z]\))/, "∘"))) throw Error("oznaka");
        s = m[2];
      }
      return { ...primerjajVrednost(f.izraz, s), lean };
    }
    case "asimptote": {
      const kosi = o.split(/,\s+|\s*;\s*|\s+in\s+|\s+ter\s+/);
      const xs = [], ys = [];
      const POLNILO = /^(?:pol(?:i|a)?|je|so|sta|pri|v|vodoravna|asimptota|ima|navpična)$/i;
      for (const k of kosi) {
        const besede = k.trim().split(/\s+/);
        while (besede.length && POLNILO.test(besede[0])) besede.shift();
        const e = /^([xy])\s*=\s*(.+)$/.exec(besede.join(" "));
        if (!e) throw Error("del odgovora");
        const v = vrednost(e[2]);
        const seznam = e[1] === "x" ? xs : ys;
        if (seznam.some((w) => enakaVrednost(w, v))) throw Error("ponovljena vrednost");
        seznam.push(v);
      }
      const ujema = (prave, dane) => dane.every((d) => prave.some((p) => enakaVrednost(vrednost(vrStr(p)), d)));
      if (f.poli) {
        if (!xs.length) throw Error("manjka pol");
        if (!ujema(f.poli, xs)) return { izid: "napaka", lean };
        if (xs.length < f.poli.length) throw Error("manjka pol");
      } else if (xs.length) throw Error("pol ni vprašan");
      if (f.asimptota) {
        if (ys.length !== 1) throw Error("asimptota");
        if (!ujema([f.asimptota], ys)) return { izid: "napaka", lean };
      } else if (ys.length) throw Error("asimptota ni vprašana");
      return { izid: "enako", lean };
    }
    case "premica": {
      const l = linearnaXY(o);
      if (!l || (qzero(l[0]) && qzero(l[1]))) throw Error("odgovor ni premica");
      // sorazmerna (a, b, c)
      const [a, b, c] = f.p;
      const ujema = qzero(qsub(qmul(l[0], b), qmul(l[1], a))) && qzero(qsub(qmul(l[0], c), qmul(l[2], a))) && qzero(qsub(qmul(l[1], c), qmul(l[2], b)));
      return { izid: ujema ? "enako" : "napaka", lean };
    }
  }
  throw Error("vrsta");
}
