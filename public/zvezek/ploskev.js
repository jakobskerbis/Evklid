// 3D graf ploskve z = f(x, y) na strani zvezka (ideja 39). Ploskev je narisana kot žična mreža s ploskvicami, ki
// jih barva po višini (modra nizko → zelena → rumena visoko, kot 3D graf kalkulatorja), v okvirju kocke z osmi x, y, z.
// Pogled (zasuk okoli osi z in nagib) je shranjen na predmetu (r3), zato je enak na vseh napravah in v PDF.
// Brez DOM: riše na dani 2D kontekst (preizkusi v test/zvezek-ploskev.test.js).

export const ZASUK = Object.freeze({ a: -40, e: 30, aMin: -180, aMax: 180, eMin: 0, eMax: 85 });
export const ROB_PLOSKVE = 3; // x in y od −3 do 3 (kot 3D graf kalkulatorja)
const N = 32; // mreža N × N ploskvic

// Vzorci f na mreži in določi višine. Skrajne vrednosti (1/(x² + y²) …) obreže na 2.–98. percentil, da ostane berljiva.
export function vzorciPloskev(f, { rob = ROB_PLOSKVE, n = N } = {}) {
  const z = [];
  for (let i = 0; i <= n; i++) {
    const vrsta = [];
    for (let j = 0; j <= n; j++) {
      const x = -rob + (2 * rob * i) / n;
      const y = -rob + (2 * rob * j) / n;
      let v;
      try {
        v = f(x, y);
      } catch {
        v = NaN;
      }
      vrsta.push(Number.isFinite(v) ? v : NaN);
    }
    z.push(vrsta);
  }
  const vse = z.flat().filter(Number.isFinite).sort((a, b) => a - b);
  if (!vse.length) return null;
  let zmin = vse[0], zmax = vse[vse.length - 1];
  if (vse.length > 20) {
    const lo = vse[Math.floor(vse.length * 0.02)];
    const hi = vse[Math.ceil(vse.length * 0.98) - 1];
    if (zmax - zmin > 20 * (hi - lo || 1)) (zmin = lo), (zmax = hi);
  }
  // ogromne vrednosti (1e308·x·y): razpon ni končen, vzamemo 2.–98. percentil; če tudi ta ni končen, ploskve ni
  if (!Number.isFinite(zmax - zmin)) (zmin = vse[Math.floor(vse.length * 0.02)]), (zmax = vse[Math.ceil(vse.length * 0.98) - 1]);
  if (!Number.isFinite(zmax - zmin)) return null;
  if (zmax - zmin < 1e-12) (zmin -= 1), (zmax += 1);
  return { z, zmin, zmax, rob, n };
}

// Desnosučna projekcija kocke [−1, 1]³ (os x desno, y v globino, z gor; zasuk a okoli osi z, nagib e od zgoraj):
// vrne (X, Y, Z) → { sx, sy (navzdol), d (večja = bližje gledalcu) }
export function projekcija(a, e) {
  const az = (a * Math.PI) / 180, el = (e * Math.PI) / 180;
  const ca = Math.cos(az), sa = Math.sin(az), ce = Math.cos(el), se = Math.sin(el);
  return (X, Y, Z) => {
    const x1 = X * ca - Y * sa; // desno
    const y1 = X * sa + Y * ca; // v globino (stran od gledalca)
    return { sx: x1, sy: -(Z * ce + y1 * se), d: Z * se - y1 * ce };
  };
}

// Barva po višini t ∈ [0, 1]; senca (osvetlitev ploskvice) 0.6–1.15
export function barvaVisine(t, senca = 1) {
  const h = 230 - 180 * t;
  const l = (38 + 22 * t) * senca;
  return `hsl(${h.toFixed(0)} 70% ${Math.max(10, Math.min(92, l)).toFixed(1)}%)`;
}

/**
 * Nariše ploskev na g v pravokotnik w × h.
 * o: { f(x, y), a (zasuk °), e (nagib °), rob (x, y od −rob do rob), stopinje (oznake z °), osi (barva), pisava,
 *     fmt(število) → besedilo, spodaj (px prostora spodaj) }
 * Vrne { zmin, zmax } ali null, ko f nima nobene realne vrednosti.
 */
export function narisiPloskev(g, w, h0, { f, a = ZASUK.a, e = ZASUK.e, rob: robXY = ROB_PLOSKVE, stopinje = false, osi = "#155C39", pisava = "sans-serif", fmt = (v) => String(v), spodaj = 0 }) {
  const h = Math.max(60, h0 - spodaj); // spodaj: prostor za drsnika pogleda (ploskev ostane nad njima)
  const m = vzorciPloskev(f, { rob: robXY });
  if (!m) return null;
  const { z, zmin, zmax, rob, n } = m;
  const el = (e * Math.PI) / 180, az = (a * Math.PI) / 180;
  const ce = Math.cos(el), se = Math.sin(el), sa = Math.sin(az), ca = Math.cos(az);
  // kocka [−1, 1]³ → zaslon
  const S = Math.min(w / (2 * Math.SQRT2 + 0.5), h / (2 * (ce + se * Math.SQRT2) + 0.6)) * 0.95;
  const cx = w / 2, cy = h / 2 + S * 0.08;
  const P0 = projekcija(a, e);
  const P = (X, Y, Z) => {
    const q = P0(X, Y, Z);
    return { sx: cx + q.sx * S, sy: cy + q.sy * S, d: q.d };
  };
  const zn = (v) => ((v - zmin) / (zmax - zmin)) * 2 - 1;
  const t = (v) => Math.max(0, Math.min(1, (v - zmin) / (zmax - zmin)));
  g.save();
  g.lineJoin = "round";
  g.lineCap = "round";
  // zadnji robovi kocke (za ploskvijo)
  const oglisca = [];
  for (const X of [-1, 1]) for (const Y of [-1, 1]) for (const Z of [-1, 1]) oglisca.push([X, Y, Z]);
  const robovi = [];
  for (let i = 0; i < 8; i++) for (let j = i + 1; j < 8; j++) if (oglisca[i].filter((c, k) => c !== oglisca[j][k]).length === 1) robovi.push([oglisca[i], oglisca[j]]);
  const sredina = (r) => P(...r[0].map((c, k) => (c + r[1][k]) / 2)).d;
  const dMed = robovi.map(sredina).sort((x, y) => x - y)[6]; // zadnjih 6 robov od 12 (pribl. tisti za ploskvijo)
  const risiRob = (r) => {
    const p0 = P(...r[0]), p1 = P(...r[1]);
    g.beginPath();
    g.moveTo(p0.sx, p0.sy);
    g.lineTo(p1.sx, p1.sy);
    g.stroke();
  };
  g.strokeStyle = osi;
  g.globalAlpha = 0.45;
  g.lineWidth = 1;
  robovi.filter((r) => sredina(r) < dMed).forEach(risiRob);
  g.globalAlpha = 1;
  // ploskvice od zadaj naprej (slikarjev algoritem)
  const ploskvice = [];
  const k = 2 / n;
  for (let i = 0; i < n; i++)
    for (let j = 0; j < n; j++) {
      const v = [z[i][j], z[i + 1][j], z[i + 1][j + 1], z[i][j + 1]];
      if (!v.every(Number.isFinite)) continue;
      const X0 = -1 + i * k, Y0 = -1 + j * k;
      // pol (vrednosti pod in nad lestvico v isti ploskvici): navpična stena bi lagala, ploskvica se izpusti
      if (Math.min(...v) < zmin && Math.max(...v) > zmax) continue;
      const vz = v.map((q) => Math.max(-1, Math.min(1, zn(q))));
      const tocke = [P(X0, Y0, vz[0]), P(X0 + k, Y0, vz[1]), P(X0 + k, Y0 + k, vz[2]), P(X0, Y0 + k, vz[3])];
      // osvetlitev: naklon ploskvice (normala) proti svetlobi od zgoraj levo
      const dx = (vz[1] - vz[0] + vz[2] - vz[3]) / 2, dy = (vz[3] - vz[0] + vz[2] - vz[1]) / 2;
      const nn = Math.hypot(dx, dy, k);
      const senca = 0.75 + 0.4 * ((-dx * 0.4 - dy * 0.3 + k * 0.87) / nn);
      // globina le po vodoravni legi središča (za ploskev z = f(x, y), gledano od zgoraj, je ta vrstni red točen)
      ploskvice.push({ tocke, d: -((X0 + k / 2) * sa + (Y0 + k / 2) * ca), barva: barvaVisine(t(v.reduce((s, q) => s + q, 0) / 4), senca) });
    }
  ploskvice.sort((p1, p2) => p1.d - p2.d);
  g.lineWidth = 0.6;
  for (const q of ploskvice) {
    g.beginPath();
    g.moveTo(q.tocke[0].sx, q.tocke[0].sy);
    for (let x = 1; x < 4; x++) g.lineTo(q.tocke[x].sx, q.tocke[x].sy);
    g.closePath();
    g.fillStyle = q.barva;
    g.fill();
    g.strokeStyle = "rgba(20, 40, 30, 0.35)";
    g.stroke();
  }
  // sprednji robovi kocke
  g.strokeStyle = osi;
  g.lineWidth = 1.2;
  robovi.filter((r) => sredina(r) >= dMed).forEach(risiRob);
  // osi: oznake x, y, z in meje na robovih kocke, ki so najbližje gledalcu spodaj
  g.fillStyle = osi;
  g.font = `600 16px ${pisava}`;
  g.textAlign = "center";
  g.textBaseline = "middle";
  const pisi = (besedilo, X, Y, Z, zamik = [0, 0]) => {
    const q = P(X, Y, Z);
    g.save();
    g.lineWidth = 3.5;
    g.strokeStyle = "#fffefb";
    g.strokeText(besedilo, q.sx + zamik[0], q.sy + zamik[1]);
    g.restore();
    g.fillText(besedilo, q.sx + zamik[0], q.sy + zamik[1]);
  };
  // rob ob osi x: tisti z Y = ±1, ki je bližje gledalcu; enako za y
  const Yx = P(0, -1, -1).d > P(0, 1, -1).d ? -1 : 1;
  const Xy = P(-1, 0, -1).d > P(1, 0, -1).d ? -1 : 1;
  const ven = (X, Y) => {
    const q = P(X * 1.25, Y * 1.25, -1), o = P(X, Y, -1);
    return [q.sx - o.sx, q.sy - o.sy];
  };
  // meje ob koncih robov, a malo navznoter (oglišča si delita os x, y in z: oznake se ne prekrivajo)
  const K = 0.78;
  const meja = (v) => fmt(v) + (stopinje ? "°" : "");
  // os, ki jo vidimo od konca (rob kocke na zaslonu krajši od 40 px), dobi le ime
  const dolzina = (A, B) => Math.hypot(P(...A).sx - P(...B).sx, P(...A).sy - P(...B).sy);
  pisi("x", 0, Yx, -1, ven(0, Yx));
  if (dolzina([-1, Yx, -1], [1, Yx, -1]) >= 40) (pisi(meja(-rob), -K, Yx, -1, ven(0, Yx)), pisi(meja(rob), K, Yx, -1, ven(0, Yx)));
  pisi("y", Xy, 0, -1, ven(Xy, 0));
  if (dolzina([Xy, -1, -1], [Xy, 1, -1]) >= 40) (pisi(meja(-rob), Xy, -K, -1, ven(Xy, 0)), pisi(meja(rob), Xy, K, -1, ven(Xy, 0)));
  // os z na zadnjem navpičnem robu, ki je še viden ob strani
  const navpicni = [[-1, -1], [-1, 1], [1, -1], [1, 1]].map(([X, Y]) => ({ X, Y, q: P(X, Y, 0) }));
  const levo = navpicni.reduce((m1, m2) => (m2.q.sx < m1.q.sx ? m2 : m1));
  const zz = (v) => fmt(Math.abs(v) >= 1e5 || (v !== 0 && Math.abs(v) < 1e-3) ? v.toExponential(1) : Math.abs(v) >= 100 ? Math.round(v) : Number(v.toPrecision(3)));
  g.textAlign = "right";
  // navpični rob se z nagibom krajša: oznake z vsaj 1,5 vrstice narazen (najprej izpade »z«, nato spodnja meja)
  const visina = Math.abs(P(levo.X, levo.Y, 1).sy - P(levo.X, levo.Y, -1).sy);
  pisi(zz(zmax), levo.X, levo.Y, 1, [-8, 0]);
  if (visina >= 24) pisi(zz(zmin), levo.X, levo.Y, -1, [-8, -6]); // malo nad ogliščem (tam sta meji osi x, y)
  if (visina >= 54) pisi("z", levo.X, levo.Y, 0, [-8, 0]);
  g.restore();
  return { zmin, zmax };
}
