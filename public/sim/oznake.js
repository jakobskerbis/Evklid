// Oznake v slikah simulacij: po vsakem izrisu uredi napise, ki bi se sicer prekrili ali odrezali.
//  1. Številka na osi (.tick), ki jo prekriva pomembnejši napis (ime osi, točke, sile, oznaka drsnika), se skrije.
//  2. Napis, ki sega čez rob slike, se premakne nazaj v sliko (največ PREMIK enot; oznake daleč zunaj slike ostanejo,
//     ker bi ob robu kazale na napačno mesto).
// Deluje za vse simulacije brez sprememb v njih (kot prikaz.js). Izris spremlja MutationObserver; njegov klic pride
// pred prikazom sličice, zato napis med animacijo ne utripa. Dejstva (lege točk, vrednosti) ostanejo nespremenjena.
// Modul nima kode za brskalnik na najvišji ravni (preizkus test/simulacije/oznake.test.js).

export const PREMIK = 40;
const ROB = 2;

// Vidni pravokotnik črk: višina vrstice je večja od črk, zato jo skrčimo na velikost pisave.
export function crke({ left, right, top, bottom }, pisava) {
  const odvec = Math.max(0, (bottom - top - pisava) / 2) + pisava * 0.12;
  return { left: left + 1, right: right - 1, top: top + odvec, bottom: bottom - odvec };
}
export const prekrita = (a, b) => Math.min(a.right, b.right) - Math.max(a.left, b.left) > 1 && Math.min(a.bottom, b.bottom) - Math.max(a.top, b.top) > 1;
// Premik napisa a v okvir slike o: [dx, dy] ali null, če premik ni potreben ali je predaleč.
export function vOkvir(a, o, najvec) {
  const os = (lo, hi, min, max) => (lo < min ? min - lo : hi > max ? max - hi : 0);
  const dx = os(a.left, a.right, o.left, o.right), dy = os(a.top, a.bottom, o.top, o.bottom);
  if ((!dx && !dy) || Math.abs(dx) > najvec || Math.abs(dy) > najvec) return null;
  return [dx, dy];
}

const skrit = (t) => !!t.closest("defs, [display=none]");

function uredi(svg) {
  const okvir = svg.getBoundingClientRect();
  const sirina = svg.viewBox?.baseVal?.width;
  if (!okvir.width || !sirina) return;
  const merilo = okvir.width / sirina;
  // Najprej vse izmerimo, šele nato spreminjamo: brskalnik postavitev izračuna samo enkrat.
  const napisi = [];
  for (const t of svg.querySelectorAll("text")) {
    if (!t.textContent.trim() || skrit(t)) continue;
    const r = t.getBoundingClientRect();
    const c = getComputedStyle(t);
    if (r.width && c.visibility !== "hidden") napisi.push({ t, tick: t.classList.contains("tick"), os: !!t.closest(".axes"), krepko: t.classList.contains("b"), ime: t.classList.contains("axis-label"), r: crke(r, parseFloat(c.fontSize) * merilo) });
  }
  const o = { left: okvir.left + ROB, right: okvir.right - ROB, top: okvir.top + ROB, bottom: okvir.bottom - ROB };
  for (const n of napisi) {
    // napis na telesu (.inv) ostane na njem, tudi ko se telo pelje iz slike
    if (n.os || n.t.classList.contains("inv") || n.t.hasAttribute("transform") || n.t.closest("[transform]") || !n.t.hasAttribute("x")) continue;
    const p = vOkvir(n.r, o, PREMIK * merilo);
    if (!p) continue;
    n.premik = [p[0] / merilo, p[1] / merilo];
    n.r = { left: n.r.left + p[0], right: n.r.right + p[0], top: n.r.top + p[1], bottom: n.r.bottom + p[1] };
  }
  const glavni = napisi.filter((n) => !n.tick);
  for (const n of napisi) {
    if (n.premik) {
      n.t.setAttribute("x", Number(n.t.getAttribute("x")) + n.premik[0]);
      n.t.setAttribute("y", Number(n.t.getAttribute("y") || 0) + n.premik[1]);
    }
    // številke, ki jih simulacija nariše sama (zunaj .axes), umaknemo le imenu osi
    if (n.tick && !n.krepko) n.t.classList.toggle("tick-off", glavni.some((g) => (n.os || g.ime) && prekrita(n.r, g.r)));
  }
}

// Poveže urejanje oznak s simulacijo v root (enkrat; ob ponovnem klicu le uredi znova).
export function urejajOznake(root) {
  const vse = () => {
    for (const svg of root.querySelectorAll("svg.demo-svg:not(.lab-graph)")) uredi(svg);
    opazovalec.takeRecords();
  };
  if (root._oznake) return root._oznake();
  const opazovalec = new MutationObserver(vse);
  root._oznake = vse;
  opazovalec.observe(root, { childList: true, subtree: true });
  // simulacija, prižgana v zaprtem razdelku, dobi velikost šele ob odprtju
  let sirina = root.clientWidth;
  new ResizeObserver(() => sirina !== (sirina = root.clientWidth) && vse()).observe(root);
  vse();
}
