// Molekulske oblike za modele procesov (sinteza beljakovin, fotosinteza): površje beljakovin in ribosomov iz kroglic
// (aminokisline oziroma nukleotidi), dvojne vijačnice RNA in prosta barva po ogliščih. Brez stanja in brez naključja.

/** Ponovljiv generator psevdonaključnih števil. */
export function nakljucje(a) {
  return () => { a |= 0; a = (a + 0x6d2b79f5) | 0; let t = Math.imul(a ^ (a >>> 15), 1 | a); t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t; return ((t ^ (t >>> 14)) >>> 0) / 4294967296; };
}

export function molekulsko(THREE) {
  // smeri zgosti proti koncema podolgovatega telesa s polosmi oblika = [rx, ry, rz], da so kroglice in oglišča enakomerni
  const poObliki = (u, s) => { if (!s) return u; const v = [u[0] * s[0], u[1] * s[1], u[2] * s[2]], l = Math.hypot(...v); return v.map((x) => x / l); };
  /**
   * Kroglice po površju telesa. ovoj(u) = polmer telesa v smeri u (enotski vektor), prosto(p) = ali sme biti kroglica v točki p.
   * Kroglica, ki bi bila v prepovedanem delu (žleb, prerez), se pomakne proti središču: tako nastane ploskev prereza.
   */
  function kroglicePo({ ovoj, n, r, prosto, barva, seme = 1, oblika = null }) {
    const rnd = nakljucje(seme), out = [];
    for (let i = 0; i < n; i++) {
      const z = 1 - (2 * (i + 0.5)) / n, f = i * 2.399963 + 0.35 * rnd(), q = Math.sqrt(1 - z * z);
      const u = poObliki([q * Math.cos(f), z, q * Math.sin(f)], oblika), R = ovoj(u), rr = r * (0.82 + 0.4 * rnd());
      let s = Math.max(0, R - rr * (0.55 + 0.5 * rnd()));
      const p = () => u.map((v) => v * s);
      while (s > 0 && prosto && !prosto(p(), rr)) s -= 0.008;
      if (s <= 0) continue;
      const t = p();
      out.push({ p: t, r: rr, barva: new THREE.Color(barva(t, u, rnd)) });
    }
    // dno špranj: kjer žarek ne zadene nobene kroglice, je površje tik pod ovojem (sicer bi nastale luknje do središča)
    out.dno = (u) => { const R = ovoj(u) - 0.75 * r; return { R, barva: new THREE.Color(barva(u.map((v) => v * R), u, () => 0.5)) }; };
    return out;
  }
  /**
   * Gladko povezano površje kroglic, gledano iz središča; špranje med kroglicami so temnejše.
   * prosto(p) = ali sme biti površje v točki p; prva prepovedana točka na žarku iz središča je ploskev prereza (barvaReza).
   */
  function povrsje(kroglice, w, h, prosto = null, barvaReza = "#ffffff", oblika = null) {
    const bR = new THREE.Color(barvaReza), KOR = 0.02;
    const doReza = (x, y, z, t) => {
      for (let s = KOR; s < t + KOR; s += KOR) {
        const k = Math.min(s, t);
        if (prosto([x * k, y * k, z * k])) continue;
        let a = k - KOR, b = k;
        for (let i = 0; i < 7; i++) { const c = (a + b) / 2; if (prosto([x * c, y * c, z * c])) a = c; else b = c; }
        return a;
      }
      return t;
    };
    const g = new THREE.SphereGeometry(1, w, h), pa = g.attributes.position, c = new Float32Array(pa.count * 3);
    const K = kroglice.map(({ p, r, barva }) => ({ p, r2: r * r - p[0] ** 2 - p[1] ** 2 - p[2] ** 2, vrh: Math.hypot(...p) + r, r, barva }));
    for (let i = 0; i < pa.count; i++) {
      const [x, y, z] = poObliki([pa.getX(i), pa.getY(i), pa.getZ(i)], oblika);
      let t = 0, e = null;
      for (const k of K) {
        const b = k.p[0] * x + k.p[1] * y + k.p[2] * z, D = b * b + k.r2;
        if (D <= 0) continue;
        const q = b + Math.sqrt(D);
        if (q > t) { t = q; e = k; }
      }
      const dno = kroglice.dno?.([x, y, z]);
      if (dno && dno.R > t) { t = dno.R; e = { vrh: t + 0.8, r: 1, barva: dno.barva }; }
      if (!e) { t = 0.01; e = K[0]; }
      const rez = prosto ? doReza(x, y, z, t) : t;
      if (rez < t) { // ploskev prereza: ravna, z rahlo zrnatostjo notranjosti
        const u = x * rez, v = y * rez, n = z * rez, f = 0.9 + 0.1 * Math.sin(u * 190 + 2 * Math.sin(v * 120)) * Math.sin(v * 170 + n * 90);
        pa.setXYZ(i, u, v, n);
        c[i * 3] = bR.r * f; c[i * 3 + 1] = bR.g * f; c[i * 3 + 2] = bR.b * f;
        continue;
      }
      const f = 1 - 0.5 * Math.min(1, Math.max(0, (e.vrh - t) / e.r));
      pa.setXYZ(i, x * t, y * t, z * t);
      c[i * 3] = e.barva.r * f; c[i * 3 + 1] = e.barva.g * f; c[i * 3 + 2] = e.barva.b * f;
    }
    // šiv in pola krogle: ista točka, ista normala
    g.computeVertexNormals();
    const nr = g.attributes.normal, W = w + 1;
    const enaci = (seznam) => {
      let a = 0, b = 0, d = 0;
      for (const i of seznam) { a += nr.getX(i); b += nr.getY(i); d += nr.getZ(i); }
      const l = Math.hypot(a, b, d) || 1;
      for (const i of seznam) nr.setXYZ(i, a / l, b / l, d / l);
    };
    for (let j = 0; j <= h; j++) enaci([j * W, j * W + w]);
    enaci(Array.from({ length: W }, (_, i) => i)); enaci(Array.from({ length: W }, (_, i) => h * W + i));
    g.setAttribute("color", new THREE.BufferAttribute(c, 3));
    return g;
  }
  /** Lisasta barva: območja okoli semen so beljakovine, ostalo je RNA (ali druga podenota). */
  function lise(osnova, lisa, semena, d) {
    return (p) => (semena.some((s) => Math.hypot(p[0] - s[0], p[1] - s[1], p[2] - s[2]) < d) ? lisa : osnova);
  }
  /**
   * Dvojna vijačnica RNA vzdolž krivulje: verigi in bazni pari. Vrne seznam geometrij [geometrija, barva].
   * n = število baznih parov, r = polmer vijačnice, zavoj = baznih parov na zavoj (RNA, oblika A: 11).
   */
  function vijacnica(tocke, { n, r, debelina, barvi, barvaBaz, faza = 0, stranic = 6, zavoj = 11 }) {
    const kr = new THREE.CatmullRomCurve3(tocke.map((p) => new THREE.Vector3(...p))), N = n * 3;
    const okv = kr.computeFrenetFrames(N, false), a = [], b = [], out = [];
    for (let i = 0; i <= N; i++) {
      const c = kr.getPointAt(i / N), f = faza + ((i / 3) * 2 * Math.PI) / zavoj;
      for (const [s, d] of [[a, 0], [b, 2.6]]) s.push(c.clone().addScaledVector(okv.normals[i], r * Math.cos(f + d)).addScaledVector(okv.binormals[i], r * Math.sin(f + d)));
    }
    [a, b].forEach((s, k) => {
      out.push([new THREE.TubeGeometry(new THREE.CatmullRomCurve3(s), N, debelina, stranic, false), barvi[k]]);
      for (const p of [s[0], s[N]]) out.push([new THREE.SphereGeometry(debelina, stranic, 4).translate(p.x, p.y, p.z), barvi[k]]);
    });
    const Y = new THREE.Vector3(0, 1, 0), q = new THREE.Quaternion(), v = new THREE.Vector3();
    for (let i = 0; i < n; i++) {
      const p = a[i * 3 + 1], s = b[i * 3 + 1], L = v.subVectors(s, p).length();
      const g = new THREE.CylinderGeometry(debelina * 0.72, debelina * 0.72, L, 5, 1, true);
      g.applyQuaternion(q.setFromUnitVectors(Y, v.divideScalar(L)));
      g.translate((p.x + s.x) / 2, (p.y + s.y) / 2, (p.z + s.z) / 2);
      out.push([g, barvaBaz]);
    }
    return { deli: out, konci: { a0: a[0], a1: a[N], b0: b[0], b1: b[N] } };
  }
  return { kroglicePo, povrsje, lise, vijacnica };
}
