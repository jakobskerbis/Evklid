// Izločanje enega zrnca sluzi na vrhu čašaste celice (eksocitoza), korak za korakom: zrnce se prisloni ob membrano, membrani
// se zlijeta, odprtina se širi, mucin nabrekne in izteče, membrana zrnca postane del celične membrane.
// Vse v µm. Ob zlitju se ploščina membrane zrnca ohrani: jamica je krogelna kapica s ploščino 4πR0² (R raste, kot β se odpira).
export const KORAKI = [
  [0, "1 · Zrnce se prisloni ob celično membrano"],
  [16, "2 · Membrani se zlijeta, nastane odprtina"],
  [34, "3 · Mucin vpije vodo, nabrekne in izteče"],
  [70, "4 · Membrana zrnca je del celične membrane, mucin se zlije s sluzjo"],
];
const KON = KORAKI[1][0], BM = 172 * Math.PI / 180;

export function izlocanje(THREE, { V, trak, izTock }, { R0, yVrh, DA, TM, preslikaj, plasti, hi }) {
  const gl = (a, b, x) => { const t = Math.min(1, Math.max(0, (x - a) / (b - a))); return t * t * (3 - 2 * t); };
  const lerp = (a, b, t) => a + (b - a) * t;
  const y0 = yVrh(0), RAZMIK = 0.02;
  // stanje pri v ∈ [0, 100]: R in β jamice, lega zrnca pred zlitjem, nabrekel mucin; naslednje: pod poravnano membrano se
  // pokaže novo zrnce (0 … 1), ki je pri 100 % na začetni legi, zato se predvajanje nadaljuje brez skoka
  function stanje(v) {
    const yz = y0 - TM - RAZMIK - R0 - 0.22 * (1 - (v < KON ? gl(0, 0.8, v / KON) : 0));
    if (v < KON) return { v, zlito: false, yz, naslednje: 1 };
    const beta = v < 34 ? lerp(0.28, 0.75, gl(KON, 34, v)) : v < 70 ? lerp(0.75, 1.9, gl(34, 70, v)) : lerp(1.9, BM, gl(70, 92, v));
    const R = R0 * Math.sqrt(2 / (1 + Math.cos(beta)));
    // zaobljen rob odprtine (polmer rf): dokler je odprtina ozka, jo s površino celice povezuje kratek vrat
    const rn = R * Math.sin(beta), rf = 0.17 * (1 - gl(1.1, 1.55, beta)), xf = rn + rf, yc = beta < 1.55 ? -rf - Math.sqrt(Math.max(0, (R + rf) ** 2 - xf * xf)) : -R * Math.cos(beta);
    return { v, zlito: true, yz, naslednje: gl(88, 94, v), beta, R, rn, rf, xf, yc, plitvo: 1 - gl(90, 97, v) }; // yc: središče jamice glede na površino
  }
  const M = hi ? 60 : 24, NF = hi ? 48 : 16;
  // prečni prerez membrane od roba (DA) do osi: [polmer, y] zunanje ploskve
  function obris(s) {
    const T = [];
    if (!s.zlito || s.plitvo < 1e-3) for (let i = 0; i <= 40; i++) { const d = DA * (1 - i / 40); T.push([d, yVrh(d)]); }
    else {
      const yn = yVrh(s.xf), a0 = Math.atan2(s.xf, -s.rf - s.yc);
      for (let i = 0; i <= 30; i++) { const d = lerp(DA, s.xf, i / 30); T.push([d, yVrh(d)]); }
      if (s.rf > 1e-3) for (let i = 1; i <= 16; i++) { const a = lerp(0, Math.PI - a0, i / 16); T.push([s.xf - s.rf * Math.sin(a), yn - s.rf + s.rf * Math.cos(a)]); }
      for (let i = 1; i <= 50; i++) { const a = lerp(a0, Math.PI, i / 50); T.push([Math.max(0, s.R * Math.sin(a)), yn + (s.yc + s.R * Math.cos(a)) * s.plitvo]); }
    }
    let P = enako(T);
    for (let n = 0; n < (hi ? 5 : 2); n++) P = P.map((p, i) => (i === 0 || i === M ? p : [(P[i - 1][0] + 2 * p[0] + P[i + 1][0]) / 4, (P[i - 1][1] + 2 * p[1] + P[i + 1][1]) / 4]));
    return P;
  }
  function enako(T) { // M + 1 točk, enakomerno po dolžini
    const L = [0]; for (let i = 1; i < T.length; i++) L.push(L[i - 1] + Math.hypot(T[i][0] - T[i - 1][0], T[i][1] - T[i - 1][1]));
    const out = []; let j = 1;
    for (let i = 0; i <= M; i++) { const s = (i / M) * L.at(-1); while (j < T.length - 1 && L[j] < s) j++; const f = (s - L[j - 1]) / (L[j] - L[j - 1] || 1); out.push([lerp(T[j - 1][0], T[j][0], f), lerp(T[j - 1][1], T[j][1], f)]); }
    return out;
  }
  const zamakni = (P, k) => P.map((p, i) => { const a = P[Math.max(0, i - 1)], b = P[Math.min(M, i + 1)], l = Math.hypot(b[0] - a[0], b[1] - a[1]) || 1; return i === M ? [0, p[1] - k] : [Math.max(0, p[0] - ((b[1] - a[1]) / l) * k), p[1] + ((b[0] - a[0]) / l) * k]; });
  const kot = (j, n) => Math.PI * (1 + j / n);

  // Nabrekel mucin: polmer po višini, od dna jamice do vrha oblaka.
  function mucin(s) {
    if (!s.zlito || s.v > 98) return null;
    const e = gl(24, 72, s.v), yc = y0 + s.yc, dno = yc - s.R + 0.05;
    const Rb = lerp(0.12, 1.15, e) + 0.55 * gl(72, 97, s.v), yb = y0 + lerp(-0.1, 1.25, e) + 0.9 * gl(72, 97, s.v), odmik = gl(72, 90, s.v);
    const yd = lerp(dno, yb - Rb * 0.8, odmik), yg = yb + Rb, vrat = Math.max(0.1, Math.min(s.rn, 0.62) * 0.86);
    const T = [], K = hi ? 34 : 14;
    for (let i = 0; i <= K; i++) {
      const y = lerp(yd, yg, 0.5 - 0.5 * Math.cos((i / K) * Math.PI));
      const jam = y < y0 ? Math.sqrt(Math.max(0, (s.R - 0.05) ** 2 - (y - yc) ** 2)) * (1 - odmik) : 0, obl = Math.sqrt(Math.max(0, Rb * Rb - (y - yb) ** 2)), vr = y > yc && y < yb ? vrat * (1 - odmik) * Math.min(1, (y - yd) / 0.15) : 0;
      const omeji = y < y0 - 0.02 ? Math.max(s.rn * 0.94 * gl(yc, y0, y), jam) : Infinity; // v odprtini ne širši od nje
      T.push([i === 0 || i === K ? 0 : Math.min(omeji, Math.pow(jam ** 4 + obl ** 4 + vr ** 4, 0.25)), y]);
    }
    return { T, prosojnost: lerp(0.95, 0.5, e) * (1 - gl(86, 98, s.v)) };
  }

  // ---------- mreže s stalno zgradbo; postavi(v) premakne le oglišča ----------
  const nov = (n, idx) => { const g = new THREE.BufferGeometry(); g.setAttribute("position", new THREE.BufferAttribute(new Float32Array(3 * n), 3)); g.setAttribute("normal", new THREE.BufferAttribute(new Float32Array(3 * n), 3)); g.setIndex(idx); return g; };
  const mrezaIdx = (nu, nv, obrni) => { const idx = []; for (let j = 0; j < nv; j++) for (let i = 0; i < nu; i++) { const a = j * (nu + 1) + i, b = a + 1, d = a + nu + 1, e = d + 1; if (obrni) idx.push(a, d, b, b, d, e); else idx.push(a, b, d, b, e, d); } return idx; };
  const zunaj = nov((M + 1) * (NF + 1), mrezaIdx(M, NF, false)), znotraj = nov((M + 1) * (NF + 1), mrezaIdx(M, NF, true));
  const K = hi ? 34 : 14, oblak = nov((K + 1) * (NF + 1), mrezaIdx(K, NF, true));
  const oblakRez = nov(2 * (K + 1), (() => { const x = []; for (let i = 0; i < K; i++) { const a = 2 * i; x.push(a, a + 1, a + 2, a + 1, a + 3, a + 2); } return x; })());
  let rez = null; // trak prereza membrane: levo in desno
  const pisi = (g, n, f) => { const p = g.attributes.position; for (let i = 0; i < n; i++) { const q = f(i); p.setXYZ(i, q.x, q.y, q.z); } p.needsUpdate = true; g.computeVertexNormals(); g.computeBoundingSphere(); g.computeBoundingBox(); };
  function trakova(P, Q) {
    return [Math.PI, 2 * Math.PI].map((f) => trak(Q.map(([d, y]) => preslikaj(d, y, f)), P.map(([d, y]) => preslikaj(d, y, f)), plasti, { zam: 0.004 }));
  }
  function postavi(v) {
    const s = stanje(v), P = obris(s), Q = zamakni(P, TM), m = mucin(s);
    pisi(zunaj, (M + 1) * (NF + 1), (i) => { const [d, y] = P[i % (M + 1)]; return preslikaj(d, y, kot(Math.floor(i / (M + 1)), NF)); });
    pisi(znotraj, (M + 1) * (NF + 1), (i) => { const [d, y] = Q[i % (M + 1)]; return preslikaj(d, y, kot(Math.floor(i / (M + 1)), NF)); });
    const T = trakova(P, Q), n = T[0].attributes.position.count;
    if (!rez) {
      rez = izTock(T.flatMap((g) => Array.from({ length: n }, (_, i) => V().fromBufferAttribute(g.attributes.position, i))), T.flatMap((g, k) => Array.from(g.index.array, (x) => x + k * n)), T.flatMap((g) => Array.from(g.attributes.color.array)));
    } else T.forEach((g, k) => rez.attributes.position.array.set(g.attributes.position.array, 3 * n * k));
    T.forEach((g) => g.dispose());
    rez.attributes.position.needsUpdate = true;
    const no = rez.attributes.normal; for (let i = 0; i < no.count; i++) no.setXYZ(i, 0, 0, 1);
    no.needsUpdate = true; rez.computeBoundingSphere(); rez.computeBoundingBox();
    if (m) {
      pisi(oblak, (K + 1) * (NF + 1), (i) => { const [d, y] = m.T[i % (K + 1)], f = kot(Math.floor(i / (K + 1)), NF); return V(d * Math.cos(f), y, Math.min(0, d * Math.sin(f)) - 0.004); });
      pisi(oblakRez, 2 * (K + 1), (i) => { const [d, y] = m.T[i >> 1]; return V((i % 2 ? 1 : -1) * d, y, 0.001); });
    }
    return { ...s, mucin: m, obris: P };
  }
  return { postavi, stanje, obris, mucin, geometrije: () => ({ zunaj, znotraj, rez, oblak, oblakRez }), korak: (v) => KORAKI.filter(([a]) => v >= a).at(-1)[1] };
}
