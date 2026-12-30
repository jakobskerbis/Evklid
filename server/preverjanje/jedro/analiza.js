// Odvod in integral racionalnih funkcij (katalog RIC 4.13, 4.14): točno, brez približkov.
//   - odvod: f'(x) za racionalno funkcijo; odgovor je izraz v x, enakost racionalnih funkcij je točna;
//   - tangenta: y = k·x + n v točki x0;
//   - stacionarne točke: ničle odvoda (v definicijskem območju);
//   - nedoločeni integral: odgovor F je pravilen, ko je F' = f (konstanta »+ C« je dovoljena in ni obvezna za sodbo);
//   - določeni integral polinoma: točna vrednost.
// Naloga: »Odvajaj f(x) = …«, »Zapiši enačbo tangente na graf f(x) = … v točki x0 = …«, »∫ (…) dx«,
// »∫_0^2 (…) dx«. Funkcije (sin, ln, e^x, koreni): napaka (brez sodbe), to presodi SymPy.
import { Q, NIC, qsub, qmul, qdiv, qzero, R, jeRac, sjeEnak } from "./stevila.js";
import { pocisti, psub, pmul, pvred, rf, rfvred, nicle, stopnja } from "./polinomi.js";
import { zetoni, razcleni } from "./zapis.js";
import { vRf, pogoji, vObmocju } from "./resi.js";
import { vrednost, enakaVrednost } from "./vrednosti.js";

export const LEAN_ANALIZA = Object.freeze({
  odvod: ["der_001"],
  tangenta: ["der_001"],
  stacionarne: ["der_019"],
  integral: ["int_002"],
  dolocen: ["int_002", "int_014"],
});

const drevo = (s, x = "x") => razcleni(zetoni(String(s).replace(/·/g, "*")), [x]);
const izraz = (s, x = "x") => vRf(drevo(s, x), x);
// zapis odgovora z deljenjem v imenovalcu (»2/(1/x)«) ali z x^0 se okrajša in skrije luknjo: brez sodbe
const deliZX = (n) => (n.t === "op" && ((n.op === "div" && imaX(n.b)) || (n.op === "pow" && n.b.t === "neg" && imaX(n.a)))) || otroci(n).some(deliZX);
const imaX = (n) => n.t === "var" || otroci(n).some(imaX);
const otroci = (n) => [n.a, n.b, ...(n.args || [])].filter((u) => u && typeof u === "object");
const nic = (n) => n.t === "num" && qzero(n.q);
const skriteLuknje = (n) => (n.t === "op" && ((n.op === "pow" && nic(n.b) && imaX(n.a)) || (n.op === "div" && deliZX(n.b)) || (n.op === "pow" && n.b.t === "neg" && deliZX(n.a)))) || otroci(n).some(skriteLuknje);
function izrazOdgovora(s) {
  const n = drevo(s);
  if (skriteLuknje(n)) throw Error("zapis odgovora skrije definicijsko območje");
  return vRf(n, "x");
}
const pod = (p) => pocisti(p.slice(1).map((c, i) => [c[0] * BigInt(i + 1), c[1]]).map((c) => Q(c[0], c[1])));
const odvod = (f) => rf(psub(pmul(pod(f.n), f.d), pmul(f.n, pod(f.d))), pmul(f.d, f.d));
const enaki = (u, v) => !psub(pmul(u.n, v.d), pmul(v.n, u.d)).length;
function integralPolinoma(p) {
  return pocisti([NIC, ...p.map((c, i) => Q(c[0], c[1] * BigInt(i + 1)))]);
}

// besedilo naloge → { vrsta, f, x0?, meje? }
function naloga(s) {
  s = String(s).replace(/−/g, "-");
  const integ = /∫\s*(?:_\{?(-?\d+(?:\/\d+)?)\}?\s*\^\{?(-?\d+(?:\/\d+)?)\}?)?\s*(.+?)\s*d\s*x\b/.exec(s);
  if (integ) {
    const f = izraz(integ[3]);
    if (integ[1] !== undefined) return { vrsta: "dolocen", f, meje: [integ[1], integ[2]] };
    return { vrsta: "integral", f };
  }
  // konec predpisa: »v točki«, »pri«, ločilo s presledkom ali konec (decimalna pika in vejica ostaneta v predpisu)
  // predpis do »v točki« ali do konca naloge (predloga v zaprto.js zagotovi, da vmes ni drugih besed)
  const mf = /f\s*\(\s*x\s*\)\s*=\s*(.+?)(?=\s+v točki|\s*\.?\s*$)/.exec(s);
  if (!mf) throw Error("funkcija");
  const f = izraz(mf[1]);
  // AUDIT-303: dvojni ulomek (»1/(1/x)«) se okrajša v x, v 0 pa ni definiran, zato pogoje bere z zapisa
  const pogs = pogoji(drevo(mf[1]), "x");
  if (/tangent/i.test(s)) {
    // celo število, decimalno (vejica ali pika) ali ulomek; za njim konec naloge
    const m = /x_?0\s*=\s*(-?\d+(?:[.,]\d+)?(?:\/\d+)?)\s*\.?\s*$/.exec(s);
    if (!m) throw Error("točka");
    return { vrsta: "tangenta", f, pogs, x0: vrednost(m[1].replace(",", ".")) };
  }
  // ekstremi niso isto kot stacionarne točke (x^3 ima stacionarno točko 0, ekstrema pa ne): brez sodbe
  if (/ekstrem|maksim|minim|nara[šs][čc]|pada/i.test(s)) throw Error("ekstremi");
  if (/stacionarn/i.test(s)) return { vrsta: "stacionarne", f, pogs };
  // odvod v točki je število, ne funkcija: tega ta del ne presoja
  if (/v točki|\bpri\s+x|f\s*['′]\s*\(\s*[-\d]/i.test(s)) throw Error("odvod v točki");
  if (/odvaj|odvod/i.test(s)) return { vrsta: "odvod", f };
  throw Error("vprašanje");
}
const racionalno = (v) => {
  if (v.size > 1 || (v.size === 1 && !v.has("1|0"))) throw Error("ni racionalno");
  return v.size ? v.get("1|0") : NIC;
};

// Odgovor ne sme imeti manjšega definicijskega območja kot naloga (»2x^2/x« ni enako »2x« pri x = 0):
// vsaka realna ničla imenovalca odgovora mora biti tudi ničla imenovalca funkcije iz naloge.
function obmocjeKot(g, f) {
  if (stopnja(g.d) <= 0) return;
  if (stopnja(f.d) <= 0) throw Error("odgovor ima imenovalec, naloga ne");
  for (const t of nicle(g.d)) if (!sjeEnak(pvred(f.d, t), R(NIC))) throw Error("odgovor ni definiran povsod, kjer je naloga");
}

export function primerjajAnalizo(besedilo, odgovor) {
  const n = naloga(besedilo);
  const lean = LEAN_ANALIZA[n.vrsta];
  const o = String(odgovor).trim().replace(/[.!]+$/, "");
  switch (n.vrsta) {
    case "odvod": {
      const g = izrazOdgovora(o.replace(/^(?:f'\s*\(\s*x\s*\)|y'|f')\s*=\s*/, ""));
      obmocjeKot(g, n.f);
      return { izid: enaki(g, odvod(n.f)) ? "enako" : "napaka", lean };
    }
    case "integral": {
      const s = o.replace(/^F\s*\(\s*x\s*\)\s*=\s*/, "").replace(/\s*\+\s*C\s*$/, "");
      if (/\bC\b/.test(s)) throw Error("konstanta");
      const F = izrazOdgovora(s);
      obmocjeKot(F, n.f);
      return { izid: enaki(odvod(F), n.f) ? "enako" : "napaka", lean };
    }
    case "dolocen": {
      if (stopnja(n.f.d) !== 0) throw Error("samo polinom");
      const P = rf(integralPolinoma(n.f.n.map((c) => qdiv(c, n.f.d[0]))));
      const [a, b] = n.meje.map((m) => R(racionalno(vrednost(m))));
      const v = qsub(rfvred(P, b).p, rfvred(P, a).p);
      if (enakaVrednost(vrednost(o.replace(/(\d),(\d)/g, "$1.$2")), vrednost(`${v[0]}/${v[1]}`))) return { izid: "enako", lean };
      if (/\d[.,]\d/.test(o)) throw Error("decimalni odgovor: morda zaokrožitev");
      return { izid: "napaka", lean };
    }
    case "tangenta": {
      const x0 = R(racionalno(n.x0));
      const y0 = rfvred(n.f, x0);
      const k = rfvred(odvod(n.f), x0);
      if (y0 === null || k === null || !vObmocju(n.pogs, x0)) throw Error("točka zunaj območja");
      // y = k(x − x0) + y0 → kot racionalna funkcija
      const m = /^y\s*=\s*(.+)$/.exec(o);
      if (!m) throw Error("odgovor");
      const t = izrazOdgovora(m[1].replace(/(\d),(\d)/g, "$1.$2"));
      // tangenta je premica: odgovor brez imenovalca z x
      if (stopnja(t.d) > 0) throw Error("odgovor ni premica");
      if (!jeRac(y0) || !jeRac(k)) throw Error("iracionalno");
      const prava = rf(pocisti([qsub(y0.p, qmul(k.p, x0.p)), k.p]));
      if (enaki(t, prava)) return { izid: "enako", lean };
      if (/\d[.,]\d/.test(m[1])) throw Error("decimalni odgovor: morda zaokrožitev");
      return { izid: "napaka", lean };
    }
    case "stacionarne": {
      const d = odvod(n.f);
      // konstantna funkcija: stacionarna je vsaka točka, odgovora s točkami ne presojamo
      if (stopnja(d.n) < 0) throw Error("konstanta");
      const tocke = (stopnja(d.n) >= 1 ? nicle(d.n) : []).filter((t) => rfvred(n.f, t) !== null && vObmocju(n.pogs, t));
      const trdi = o.split(/\s*[,;]\s*|\s+ali\s+|\s+in\s+/).map((d0) => {
        const mm = /^x_?\d?\s*=\s*(.+)$/.exec(d0.trim());
        if (!mm) throw Error("odgovor");
        const v = vrednost(mm[1]);
        if (v.size > 1 || (v.size === 1 && !v.has("1|0"))) throw Error("iracionalna točka v odgovoru");
        return R(v.size ? v.get("1|0") : NIC);
      });
      if (tocke.some((t) => !jeRac(t))) throw Error("iracionalne točke");
      const manjka = tocke.filter((t) => !trdi.some((u) => sjeEnak(t, u))).length;
      const dodatne = trdi.filter((u) => !tocke.some((t) => sjeEnak(t, u))).length;
      return { izid: manjka && dodatne ? "oboje" : manjka ? "manjka" : dodatne ? "odvec" : "enako", lean };
    }
    default:
      throw Error("vprašanje");
  }
}
