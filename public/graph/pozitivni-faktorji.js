// Pozitivni faktorji v enačbi ali neenačbi z 0 na eni strani: e^u in exp(u) s polinomom u sta povsod definirana in > 0,
// zato ne vplivata na rešitev. Številsko pa e^(−x²) pri |x| > 27 podteče v 0 in (x − 30)·e^(−x²) > 0 je dal ∅ (prav
// x > 30), = 0 pa »?« (prav x = 30; AUDIT-273). Faktor nadomestimo z 1; graf in zapis ostaneta iz izvirnika.
import { exactPolyIn } from "./cas.js";
import { walk } from "./math.js";

const ZERO = { k: "num", v: 0 };
const nic = (n) => (n.k === "grp" ? nic(n.a) : n.k === "num" && n.v === 0);

export function brezPozitivnihFaktorjev(terms, ops, v, scope) {
  if (terms.length !== 2 || ops.length !== 1 || !["=", "<", "<=", ">", ">=", "!="].includes(ops[0])) return null;
  const i = nic(terms[1]) ? 0 : nic(terms[0]) ? 1 : -1;
  if (i < 0) return null;
  const polinom = (u) => {
    try {
      return !!exactPolyIn(u, ZERO, scope, v);
    } catch {
      return false;
    }
  };
  const pozitiven = (n) =>
    (n.k === "call" && n.f === "exp" && n.args.length === 1 && polinom(n.args[0])) || (n.k === "^" && n.a.k === "const" && n.a.name === "e" && polinom(n.b));
  let najden = false;
  const brez = (n) => {
    if (n.k === "grp") return { ...n, a: brez(n.a) };
    if (n.k === "neg") return { ...n, a: brez(n.a) };
    if (n.k === "*" || n.k === "/") {
      const [a, b] = [n.a, n.b].map((m) => (pozitiven(m.k === "grp" ? m.a : m) ? ((najden = true), { k: "num", v: 1 }) : brez(m)));
      return { ...n, a, b };
    }
    return n;
  };
  const nova = brez(terms[i]);
  if (!najden) return null;
  return i === 0 ? [nova, terms[1]] : [terms[0], nova];
}

// Ali so vsi podizrazi (klici, potence, deljenja) pri x končni: exp(ln x) pri 0 da 0, ln 0 pa ni definiran (AUDIT-329).
const PODIZRAZI = new WeakMap();
export function koncniPodizrazi(node, run, scope, v, x) {
  let fs = PODIZRAZI.get(node);
  if (!fs) {
    fs = [];
    // vsota, integral in odvod vežejo svojo spremenljivko: njihovih podizrazov brez nje ni mogoče izračunati, zato
    // šteje le celota (∑ x/n ≥ 137/60 ima krajišče 1, ∫ t² od 0 do x ≥ 9 krajišče 3)
    const notri = new Set();
    walk(node, (n) => {
      if (notri.has(n)) return;
      const veze = n.k === "sum" || n.k === "int" || n.k === "der";
      if (veze) walk(n, (c) => c !== n && notri.add(c));
      if (n !== node && (veze || n.k === "call" || n.k === "^" || n.k === "/")) fs.push(run(n));
    });
    PODIZRAZI.set(node, fs);
  }
  const s = Object.create(scope);
  s[v] = x;
  return fs.every((f) => {
    try {
      const y = f(s);
      const z = Array.isArray(y) ? (y.length === 1 ? y[0] : NaN) : y;
      return typeof z !== "number" || Number.isFinite(z);
    } catch {
      return false;
    }
  });
}
