// Sistem linearnih enačb (iz scisolve.js): koeficienti iz vrednosti G = L − R, Gaussova eliminacija z delnim pivotiranjem.

const near = (a, b, eps = 1e-9) => Math.abs(a - b) <= eps * Math.max(1, Math.abs(a), Math.abs(b));
// celo število le ob šumu zaokrožitve (10⁻¹²): 10⁹ + 0,5 in 1 + 2⁻³¹ nista celi (AUDIT-384; prej 10⁻⁹)
const clean = (x) => (Math.abs(x - Math.round(x)) < 1e-12 * Math.max(1, Math.abs(x)) ? Math.round(x) : Math.abs(x) < 1e-12 ? 0 : x);

/** Gs: funkcije G(vec) = L − R (z G.mera = |L| + |R|); vrne { kind: "system", values | none | many } ali null (ni linearen). */
export function solveLinear(Gs, unknowns) {
  const n = unknowns.length;
  const at = (vec) => Gs.map((G) => G(vec));
  const zero = new Array(n).fill(0);
  const c0 = at(zero);
  if (c0.some((x) => !Number.isFinite(x))) return null;
  // šum je relativen na velikost členov |L| + |R|: 96,8(x − 88,6) = 96,8x − 8576,48 je 0 = 0 (AUDIT-301)
  const mera = Gs.map((G) => G.mera?.(zero) ?? 1);
  const A = Gs.map(() => new Array(n).fill(0));
  // korak s: pri velikem prostem členu (0,001x + y = 10⁶) je f(e) − f(0) skoraj sam šum zaokrožitve, zato koeficient
  // beremo v točki s·e, s ≈ 2²⁰ · velikost členov (AUDIT-341); kjer račun tam ni končen, ostane s = 1
  const s0 = 2 ** Math.min(600, 20 + Math.max(0, Math.ceil(Math.log2(Math.max(1, ...mera, ...c0.map(Math.abs))))));
  for (let j = 0; j < n; j++) {
    let s = s0;
    let e = zero.slice();
    e[j] = s;
    let cj = at(e);
    if (!cj.every(Number.isFinite)) {
      s = 1;
      e = zero.slice();
      e[j] = 1;
      cj = at(e);
    }
    for (let i = 0; i < Gs.length; i++) {
      const d = cj[i] - c0[i];
      const a = d / s;
      A[i][j] = Math.abs(d) < 1e-13 * Math.max(mera[i], Gs[i].mera?.(e) ?? 1) ? 0 : Math.round(a) === 0 ? a : clean(a); // 10⁻⁹ ni 0
    }
  }
  // linearnost: preverimo v naključni točki
  const probe = unknowns.map((_, j) => 0.73 + 1.37 * j);
  const want = at(probe);
  for (let i = 0; i < Gs.length; i++) {
    const lin = c0[i] + A[i].reduce((s, a, j) => s + a * probe[j], 0);
    if (!near(lin, want[i], 1e-8)) return null;
  }
  // Gaussova eliminacija z delnim pivotiranjem
  const k2 = (m) => (m > 0 && Number.isFinite(m) ? 2 ** -Math.round(Math.log2(m)) : 1); // merilo vrstice: potenca 2 (točno)
  const M = A.map((row, i) => [...row, Math.abs(c0[i]) < 1e-13 * mera[i] ? 0 : -c0[i]].map((v) => v * k2(Math.max(...row.map(Math.abs))))); // vrstice ~1: 10⁻⁶ ob 10⁶ (AUDIT-301)
  const stolpec = A[0].map((_, j) => Math.max(...M.map((r) => Math.abs(r[j]))));
  let rank = 0;
  const pivCol = [];
  for (let col = 0; col < n && rank < M.length; col++) {
    let best = rank;
    for (let i = rank + 1; i < M.length; i++) if (Math.abs(M[i][col]) > Math.abs(M[best][col])) best = i;
    if (!(Math.abs(M[best][col]) > Math.max(1e-13 * stolpec[col], 1e-14))) continue; // relativno na stolpec (AUDIT-301)
    [M[rank], M[best]] = [M[best], M[rank]];
    for (let i = 0; i < M.length; i++) {
      if (i === rank) continue;
      const f = M[i][col] / M[rank][col];
      for (let k = col; k <= n; k++) M[i][k] -= f * M[rank][k];
    }
    pivCol.push(col);
    rank++;
  }
  // protislovje: ostanek desne strani nad šumom zaokrožitve členov (x + y = 2, x + y = 2 + 10⁻¹⁰ nima rešitve, AUDIT-341)
  const sum = Math.max(...A.map((row, i) => k2(Math.max(...row.map(Math.abs))) * Math.max(mera[i], Math.abs(c0[i]))));
  const inconsistent = M.slice(rank).some((row) => Math.abs(row[n]) > 4e-15 * Math.max(sum, ...row.map(Math.abs)));
  if (inconsistent) return { kind: "system", unknowns, none: true };
  if (rank < n) return { kind: "system", unknowns, many: true };
  const values = new Array(n);
  pivCol.forEach((col, r) => (values[col] = M[r][n] / M[r][col]));
  // celo število le, kadar ga potrdijo enačbe: zaokrožena neznanka ne sme povečati ostanka nad šum zaokrožitve členov
  // (−30 + 6·10⁻¹⁰ ob −2·10⁷ je −30; 10⁹ + 0,5 ni 10⁹ + 1: ostanek 1; AUDIT-384, prej zaokroževanje na 10⁻⁹)
  // slabo pogojen sistem (−8,00001x + 1,000001y, x − 1,000001y): rešitev je manj natančna, ostanek dovolimo večji za
  // razmerje pivotov K (ocena pogojenosti vrstic, merjenih na ~1)
  const piv = pivCol.map((col, r) => Math.abs(M[r][col]));
  const K = Math.max(1, Math.max(...piv) / Math.min(...piv));
  const r0 = Gs.map((G) => Math.abs(G(values)));
  const velja = (vec) => Gs.every((G, i) => Math.abs(G(vec)) <= Math.max(4 * r0[i], 64 * K * Number.EPSILON * (G.mera?.(vec) ?? 1)));
  const celo = values.map((x) => (Math.abs(x) < 1e-12 ? 0 : Math.round(x)));
  const blizu = values.map((x, j) => celo[j] !== x && Math.abs(x - celo[j]) < 1e-9 * Math.max(1, Math.abs(x)));
  // najprej vse skupaj (slabo pogojen sistem: napaki x in y sta povezani, 100x + 99y = 199), nato vsako posebej
  const skupaj = values.map((x, j) => (blizu[j] ? celo[j] : x));
  if (blizu.some(Boolean) && velja(skupaj)) skupaj.forEach((x, j) => (values[j] = x));
  else
    blizu.forEach((b, j) => {
      const poskus = values.slice();
      poskus[j] = celo[j];
      if (b && velja(poskus)) values[j] = celo[j];
    });
  // šum rešitve za izpis (systemTex): bližje celemu od tega ni »necelo«
  return { kind: "system", unknowns, values, sum: 64 * K * Number.EPSILON * Math.max(1, ...values.map(Math.abs)) };
}
