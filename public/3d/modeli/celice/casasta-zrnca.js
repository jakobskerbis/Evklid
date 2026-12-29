// Zrnca sluzi v teki čašaste celice: tesno zlaganje (krogle se odrivajo, dokler ne zapolnijo teke) in oblika vsakega
// zrnca, ki je ob sosedah sploščeno, kot na elektronskih posnetkih. Vse v µm; prostor je polovica z ≤ 0.
export function zrncaSluzi(THREE, { V, mreza, trak, izTock, ikoza }) {
  // rob(p) = razdalja do meje teke (znotraj > 0); ovire = krogle { p, r }, ki ostanejo proste (mesto izločanja).
  // Vrne [{ p, r, rez }]; rez: zrnce prereže ravnina z = 0, sicer je celo za njo.
  function zlozi({ rnd, rob, skatla: [x, y0, y1, z], n, delezReza, ovire }) {
    const Z = [], pari = [], g = V(), e = 1e-2;
    for (let t = 0; t < 60000 && Z.length < n; t++) {
      const rez = Z.length < n * delezReza, r = 0.43 + 0.15 * rnd(), p = V((2 * rnd() - 1) * x, y0 + (y1 - y0) * rnd(), rez ? -0.2 * rnd() : -r - rnd() * z);
      if (rob(p) < r * 0.8 || Z.some((o) => o.p.distanceToSquared(p) < (rez && o.rez ? 1.1 : 0.45) * r * r * 2)) continue;
      Z.push({ p, r, rez });
    }
    for (let it = 0; it < 90; it++) {
      const k = it < 60 ? 0.5 : 0.35;
      if (it % 8 === 0) { // sosednji pari se redko menjajo
        pari.length = 0;
        for (let i = 0; i < Z.length; i++) for (let j = 0; j < i; j++) if (Z[i].p.distanceToSquared(Z[j].p) < (Z[i].r + Z[j].r + 0.35) ** 2) pari.push(Z[i], Z[j]);
      }
      for (let i = 0; i < pari.length; i += 2) {
        const a = pari[i], b = pari[i + 1], dx = a.p.x - b.p.x, dy = a.p.y - b.p.y, dz = a.p.z - b.p.z, s = a.r + b.r, d2 = dx * dx + dy * dy + dz * dz;
        if (d2 >= s * s) continue;
        const d = Math.sqrt(d2) || 1e-3, q = ((s - d) / d) * 0.5 * k;
        a.p.x += dx * q; a.p.y += dy * q; a.p.z += dz * q; b.p.x -= dx * q; b.p.y -= dy * q; b.p.z -= dz * q;
      }
      for (const a of Z) {
        for (const o of ovire) { const d = a.p.distanceTo(o.p), s = a.r * 0.96 + o.r; if (d < s) a.p.addScaledVector(g.subVectors(a.p, o.p).normalize(), s - d); }
        a.p.z = a.rez ? Math.min(0, Math.max(-0.45 * a.r, a.p.z)) : Math.min(-a.r * 0.98, a.p.z);
        for (let w = 0; w < 2; w++) {
          const m = rob(a.p), manjka = a.r * 0.94 - m;
          if (manjka <= 0) break;
          g.set(rob(V(a.p.x + e, a.p.y, a.p.z)) - m, rob(V(a.p.x, a.p.y + e, a.p.z)) - m, rob(V(a.p.x, a.p.y, a.p.z + e)) - m);
          if (g.lengthSq() < 1e-12) break;
          a.p.addScaledVector(g.normalize(), manjka);
        }
        a.p.z = Math.min(a.rez ? 0 : -a.r * 0.98, a.p.z);
      }
    }
    // zrnce, ki je ostalo preveč stisnjeno ali zunaj teke, odpade
    return Z.filter((a, i) => rob(a.p) > a.r * 0.6 && !ovire.some((o) => a.p.distanceTo(o.p) < o.r + a.r * 0.6) && !Z.some((b, j) => j < i && b.p.distanceTo(a.p) < 0.55 * (a.r + b.r)));
  }

  // Ravnine stika s sosedami in s steno teke: [nx, ny, nz, razdalja od središča zrnca].
  function ravnine(Z, i, rob, ovire) {
    const a = Z[i], out = [], e = 1e-2, n = V();
    const dodaj = (b, r) => { const D = a.p.distanceTo(b); n.subVectors(b, a.p).divideScalar(D); out.push([n.x, n.y, n.z, (D * D + a.r * a.r - r * r) / (2 * D) - 0.012]); };
    Z.forEach((b, j) => { if (j !== i && a.p.distanceTo(b.p) < (a.r + b.r) * 1.35) dodaj(b.p, b.r); });
    for (const o of ovire) if (a.p.distanceTo(o.p) < (a.r + o.r) * 1.2) { const D = a.p.distanceTo(o.p); n.subVectors(o.p, a.p).divideScalar(D); out.push([n.x, n.y, n.z, D - o.r]); }
    if (!a.rez) out.push([0, 0, 1, -a.p.z - 0.003]); // cela zrnca ostanejo za ravnino prereza
    const m = rob(a.p);
    if (m < a.r * 1.3) { n.set(rob(V(a.p.x + e, a.p.y, a.p.z)) - m, rob(V(a.p.x, a.p.y + e, a.p.z)) - m, rob(V(a.p.x, a.p.y, a.p.z + e)) - m).normalize(); out.push([-n.x, -n.y, -n.z, m]); }
    return out;
  }
  // Polmer zrnca v smeri d iz točke o (pri prerezanem zrncu leži o v ravnini prereza): krogla, sploščena ob ravninah
  // stika, z zaobljenimi robovi (mehki minimum). Vrne [polmer, delež proste krogle].
  function polmer(a, R, o, d) {
    const ox = o.x - a.p.x, oy = o.y - a.p.y, oz = o.z - a.p.z, b = ox * d.x + oy * d.y + oz * d.z, R0 = a.r * 1.1;
    const pro = -b + Math.sqrt(Math.max(0, b * b - (ox * ox + oy * oy + oz * oz) + R0 * R0));
    let s = 0;
    for (const [x, y, z, h] of R) { const c = d.x * x + d.y * y + d.z * z; if (c < 0.05) continue; const t = Math.max(0.02, h - (ox * x + oy * y + oz * z)) / c, q = pro / t, q2 = q * q, q4 = q2 * q2; s += q4 * q4 * q2; }
    const r = pro * Math.pow(1 + s, -0.1);
    return [r, r / pro];
  }

  const membrana = new THREE.Color(0x2f6fc4), svetla = new THREE.Color(0xa9d2f8), plava = new THREE.Color(0x4f97e0);
  // Oblika vseh zrnc: { cela: geometrije celih, rezana: geometrije polovic, rez: ploskve prereza }.
  function oblike(Z, { rob, ovire, hi, sum, rnd }) {
    const kro = [ikoza(hi ? 3 : 1), ikoza(hi ? 1 : 0)];
    return Z.map((a, i) => {
      if (!hi && a.p.z < -2.2) return null; // povsem skrita za drugimi zrnci: telefon jih ne riše
      const R = ravnine(Z, i, rob, ovire), osv = 0.86 + 0.24 * rnd(), nad = rnd() * 0.35;
      const barvaj = (c, t) => c.setRGB(0.2 + 0.2 * nad, 0.48 + 0.16 * nad, 0.92).multiplyScalar(osv * (0.42 + 0.58 * Math.pow(t, 1.6)));
      const c = new THREE.Color(), d = V();
      if (!a.rez) {
        const { smeri, idx } = kro[a.p.z > (hi ? -1.25 : -0.75) ? 0 : 1], bar = [];
        const T = smeri.map((s) => { const [r, t] = polmer(a, R, a.p, s); barvaj(c, t); bar.push(c.r, c.g, c.b); return a.p.clone().addScaledVector(s, r); });
        return { a, R, g: izTock(T, idx.slice(), bar, (k) => smeri[k]) };
      }
      const o = V(a.p.x, a.p.y, 0), na = hi ? 30 : 10, nb = hi ? 5 : 2, T = [];
      const g = mreza(na, nb, (k, j) => {
        const f = (k / na) * Math.PI * 2, b = (j / nb) * Math.PI / 2; d.set(Math.cos(f) * Math.cos(b), Math.sin(f) * Math.cos(b), j ? -Math.sin(b) : 0);
        const [r, t] = polmer(a, R, o, d), p = o.clone().addScaledVector(d, r); p.t = t; if (!j) T.push(p); return p;
      }, { zaprt: true, barva: (p) => barvaj(c, p.t), smer: (k, p) => V().subVectors(p, o) });
      // vsebina zrnca: strnjen mucin (rahlo lisast), okoli njega membrana zrnca
      const vsebina = mreza(na, hi ? 5 : 2, (k, j) => V().lerpVectors(o, T[k], (0.97 * j) / (hi ? 5 : 2)), { zaprt: true, smer: () => V(0, 0, 1), barva: (p) => c.copy(plava).lerp(svetla, Math.min(1, Math.max(0, 0.55 + 0.5 * sum(p.x * 4.5, p.y * 4.5, i * 3.7)))) });
      const ovoj = trak(T.map((p) => p.clone().lerp(o, 0.075)), T, [[0, 1, membrana]], { zam: 0.004, zaprt: true });
      return { a, R, g, rez: [vsebina, ovoj] };
    }).filter(Boolean);
  }
  return { zlozi, oblike, polmer };
}
