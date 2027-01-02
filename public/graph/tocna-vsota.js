// Računanje brez izgube v plavajoči vejici: produkt kot vsota dveh števil (Dekker) in vsota prek delnih vsot
// (Shewchuk). Uporabljata vektorji (AUDIT-419) in statistika (AUDIT-444).
export function dvojniProdukt(a, b) {
  const p = a * b;
  if (!Number.isFinite(p) || Math.abs(a) > 1e150 || Math.abs(b) > 1e150) return [p];
  const razcep = (x) => {
    const t = 134217729 * x;
    const h = t - (t - x);
    return [h, x - h];
  };
  const [ah, al] = razcep(a);
  const [bh, bl] = razcep(b);
  return [p, ah * bh - p + ah * bl + al * bh + al * bl];
}
export function tocnaVsota(xs) {
  if (!xs.every(Number.isFinite)) return xs.reduce((s, x) => s + x, 0);
  const delne = [];
  for (let x of xs) {
    let i = 0;
    for (let y of delne) {
      if (Math.abs(x) < Math.abs(y)) [x, y] = [y, x];
      const hi = x + y;
      if (!Number.isFinite(hi)) return tocnaVsota(xs.map((v) => v / 1024)) * 1024; // preliv vmesne vsote: [10³⁰⁸, 10³⁰⁸, −10³⁰⁸] je 10³⁰⁸
      const lo = y - (hi - x);
      if (lo) delne[i++] = lo;
      x = hi;
    }
    delne.length = i;
    delne.push(x);
  }
  return delne.reduce((s, x) => s + x, 0);
}
