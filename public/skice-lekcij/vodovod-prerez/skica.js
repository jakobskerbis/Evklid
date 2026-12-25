// Interaktivna skica lekcije o optimizaciji na grafih: Ford–Fulkerson na vodovodu iz Primera 3. Učenec izbira povečujoče
// poti (tudi nazaj po cevi, v kateri že teče voda); ko poti ni več, vozlišča, dosegljiva iz V, pokažejo najmanjši prerez.
const CEVI = { VA: 8, VB: 7, BA: 2, AC: 6, AD: 5, BD: 6, CM: 7, DM: 8 };
const VOZLISCA = [..."VABCDM"];
const IMENA = { V: "vodarna V", M: "mesto M" };
const H = 262;
const R = 18;
const { min, hypot } = Math;

const r1 = (v) => +v.toFixed(1);
const nastej = (a) => (a.length < 2 ? a.join("") : `${a.slice(0, -1).join(", ")} in ${a.at(-1)}`);

/** Rezidualna kapaciteta koraka u → v: { cev, nazaj, r } ali null, če cevi med njima ni. */
const korak = (f, u, v) => {
  if (u + v in CEVI) return { cev: u + v, nazaj: false, r: CEVI[u + v] - f[u + v] };
  if (v + u in CEVI) return { cev: v + u, nazaj: true, r: f[v + u] };
  return null;
};
/** Vozlišča, dosegljiva iz V; samoNaprej = brez korakov proti smeri cevi. */
const dosegljiva = (f, samoNaprej = false) => {
  const s = ["V"];
  for (const u of s)
    for (const v of VOZLISCA) {
      const k = korak(f, u, v);
      if (!s.includes(v) && k?.r > 0 && !(samoNaprej && k.nazaj)) s.push(v);
    }
  return s;
};

export const SKICE = {};

SKICE.pretok = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const poslji = el.querySelector('[data-g="poslji"]');
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let f, pot, poslane, sporocilo;

  svg.setAttribute("height", H);
  svg.setAttribute("aria-label", "Vodovodno omrežje: vodarna V, postaje A, B, C in D, mesto M");
  svg.innerHTML =
    `<g class="spodaj"></g>` +
    VOZLISCA.map((v) => `<g class="voz" data-v="${v}" role="button" tabindex="0"><circle class="cilj" r="24"/><circle class="obroc" r="${R + 4.5}"/><circle class="krog" r="${R}"/><text class="sr" y="5.5">${v}</text></g>`).join("");
  const spodaj = svg.querySelector(".spodaj");
  const vozli = new Map([...svg.querySelectorAll(".voz")].map((g) => [g.dataset.v, g]));

  const skupaj = () => f.VA + f.VB;
  const ozko = () => min(...pot.slice(1).map((v, i) => korak(f, pot[i], v).r));
  const vCilju = () => pot.at(-1) === "M";
  const koncano = () => !dosegljiva(f).includes("M");

  const lege = (W) => {
    const [a, c] = [W * 0.345, W * 0.655];
    return { V: [27, 131], A: [a, 46], B: [a, 216], C: [c, 46], D: [c, 216], M: [W - 27, 131] };
  };
  // Odmik napisa od sredine cevi in njegova poravnava.
  const NAPIS = { VA: [-9, -9, "de"], VB: [-9, 19, "de"], BA: [-9, 5, "de"], AC: [0, -14, "sr"], AD: [10, -4, ""], BD: [0, 24, "sr"], CM: [10, -8, ""], DM: [10, 19, ""] };

  const cevi = (L, S) => {
    let a = "";
    const konec = S && ((L.A[0] + L.C[0]) / 2);
    if (konec) {
      const rob = `M${r1(konec)} 6V62C${r1(konec)} 92 ${r1(L.C[0] - 14)} 92 ${r1(L.C[0] - 2)} 122S${r1(L.C[0] + 20)} 190 ${r1(L.C[0] + 34)} 256`;
      a += `<path class="stran" d="${rob}H4V6Z"/>`;
    }
    for (const [ime, c] of Object.entries(CEVI)) {
      const [[x1, y1], [x2, y2]] = [L[ime[0]], L[ime[1]]];
      const d = `M${r1(x1)} ${r1(y1)}L${r1(x2)} ${r1(y2)}`;
      a += `<path class="cev" stroke-width="${2 + c * 1.6}" d="${d}"/>`;
      if (f[ime]) a += `<path class="voda" stroke-width="${f[ime] * 1.6}" d="${d}"/>`;
    }
    const puscica = (u, v, t, vel, razred) => {
      const [[x1, y1], [x2, y2]] = [L[u], L[v]];
      const l = hypot(x2 - x1, y2 - y1);
      const [ex, ey] = [(x2 - x1) / l, (y2 - y1) / l];
      const [x, y] = [x1 + ex * (R + (l - 2 * R) * t), y1 + ey * (R + (l - 2 * R) * t)];
      return `<path class="${razred}" d="M${r1(x - vel * (ex + ey))} ${r1(y - vel * (ey - ex))}L${r1(x)} ${r1(y)}L${r1(x - vel * (ex - ey))} ${r1(y - vel * (ey + ex))}"/>`;
    };
    const koraki = pot.slice(1).map((v, i) => [pot[i], v]);
    const naPoti = new Set(koraki.map(([u, v]) => korak(f, u, v).cev));
    for (const ime of Object.keys(CEVI)) if (!naPoti.has(ime)) a += puscica(ime[0], ime[1], 0.86, 6, "smer-rob") + puscica(ime[0], ime[1], 0.86, 6, "smer");
    for (const [u, v] of koraki) {
      const nazaj = korak(f, u, v).nazaj;
      const d = `M${r1(L[u][0])} ${r1(L[u][1])}L${r1(L[v][0])} ${r1(L[v][1])}`;
      a += `<path class="rob" d="${d}"/><path class="pot${nazaj ? " nazaj" : ""}" d="${d}"/>` + puscica(u, v, 0.8, 9, "rob") + puscica(u, v, 0.8, 9, "pot");
    }
    if (konec) {
      a += `<path class="meja" d="M${r1(konec)} 6V62C${r1(konec)} 92 ${r1(L.C[0] - 14)} 92 ${r1(L.C[0] - 2)} 122S${r1(L.C[0] + 20)} 190 ${r1(L.C[0] + 34)} 256"/>`;
      a += `<text x="10" y="24" class="warm">prerez</text>`;
    }
    for (const [ime, c] of Object.entries(CEVI)) {
      const [dx, dy, k] = NAPIS[ime];
      const [x, y] = [(L[ime[0]][0] + L[ime[1]][0]) / 2 + dx, (L[ime[0]][1] + L[ime[1]][1]) / 2 + dy];
      a += `<text x="${r1(x)}" y="${r1(y)}" class="ob ${k}${f[ime] === c ? " polna" : ""}">${f[ime]}/${c}</text>`;
    }
    return a;
  };

  const navodilo = () => {
    const u = pot.at(-1);
    if (vCilju()) return `Na tej poti je prostora za ${ozko()} L/s. Pošlji vodo.`;
    const moznosti = VOZLISCA.filter((v) => !pot.includes(v)).map((v) => ({ v, ...korak(f, u, v) })).filter((k) => k.r > 0);
    const naprej = moznosti.filter((k) => !k.nazaj);
    if (naprej.length) return `Si v ${u}. Prosto naprej: ${nastej(naprej.map((k) => `${k.v} (še ${k.r})`))}.`;
    if (moznosti.length) {
      const { v, cev, r } = moznosti[0];
      return `Iz ${u} v smeri cevi ne gre več. Poglej cev ${cev}: iz ${v} v ${u} teče ${r} L/s. Tapni ${v} in del te vode preusmeri.`;
    }
    return `Iz ${u} ne gre nikamor več. Tapni prejšnjo postajo na poti in poskusi drugače.`;
  };
  const poPosiljki = () => {
    if (koncano()) {
      const s = poslane.some((p) => p.nazaj.length) ? "" : " Zdaj začni znova s potjo V–A–D–M in poglej, kaj se spremeni.";
      return `Poti ni več. Iz V še dosežeš A, B in D. Ven vodita le AC in DM, obe polni: 6 + 8 = 14 L/s. Več ne gre.${s}`;
    }
    if (!dosegljiva(f, true).includes("M")) return `Skupaj ${skupaj()} L/s. Poti samo v smeri cevi ni več. Je to že največ? Pojdi, do koder gre, in poglej, katero vodo lahko preusmeriš.`;
    return `Skupaj ${skupaj()} L/s. Poišči naslednjo pot od V do M.`;
  };

  const slika = () => {
    const konec = koncano();
    const S = konec ? dosegljiva(f) : null;
    const pripravljen = vCilju();
    m("f", `${skupaj()} L/s`);
    m("pot", pot.length > 1 ? pot.join("–") : "–");
    m("ozko", pot.length > 1 ? `${ozko()} L/s` : "–");
    m("prerez", konec ? `${Object.entries(CEVI).reduce((a, [e, c]) => a + (S.includes(e[0]) && !S.includes(e[1]) ? c : 0), 0)} L/s` : "še iščemo");
    poslji.textContent = pripravljen ? `Pošlji ${ozko()} L/s` : "Pošlji";
    poslji.setAttribute("aria-disabled", String(!pripravljen));
    el.querySelector(".stanje").textContent = sporocilo;
    let vsota = 0;
    el.querySelector(".poti").innerHTML =
      poslane.map((p) => `<li>${p.pot.join("–")}${p.nazaj.length ? ` (po ${p.nazaj.join(", ")} nazaj)` : ""}: ${p.r} L/s, skupaj ${(vsota += p.r)}</li>`).join("") || `<li class="prazno">Še nobene.</li>`;
    for (const [v, g] of vozli) {
      g.classList.toggle("napoti", pot.length > 1 ? pot.includes(v) : v === "V" && !konec);
      g.classList.toggle("konec", v === pot.at(-1) && !konec);
      g.classList.toggle("vs", !!S?.includes(v));
      const k = v !== pot.at(-1) && !pot.includes(v) && korak(f, pot.at(-1), v);
      g.setAttribute("aria-label", `${IMENA[v] || `postaja ${v}`}${S ? (S.includes(v) ? ", v prerezu" : ", zunaj prereza") : pot.includes(v) ? ", na poti" : k ? `, prostora za ${k.r} L/s${k.nazaj ? " nazaj" : ""}` : ""}`);
    }
    const W = svg.clientWidth;
    if (!W) return;
    const L = lege(W);
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    for (const [v, g] of vozli) g.setAttribute("transform", `translate(${r1(L[v][0])} ${L[v][1]})`);
    spodaj.innerHTML = cevi(L, S);
  };

  const tapni = (v) => {
    if (koncano()) return;
    const u = pot.at(-1);
    const k = korak(f, u, v);
    if (pot.includes(v)) {
      pot = pot.slice(0, pot.indexOf(v) + 1);
      sporocilo = navodilo();
    } else if (vCilju()) sporocilo = `Pot je že v mestu. Pošlji vodo ali tapni postajo na poti, če jo želiš spremeniti.`;
    else if (!k) sporocilo = `Med ${u} in ${v} ni cevi. ${navodilo()}`;
    else if (k.r > 0) {
      pot.push(v);
      sporocilo = (k.nazaj ? `Po cevi ${k.cev} greš proti puščici: preusmeriš lahko največ ${k.r} L/s. ` : "") + navodilo();
    } else sporocilo = k.nazaj ? `Cev ${k.cev} vodi iz ${v} v ${u} in po njej ne teče nič, zato ni česa preusmeriti.` : `Cev ${k.cev} je polna (${f[k.cev]}/${CEVI[k.cev]}). ${navodilo()}`;
    slika();
  };
  const znova = () => {
    f = Object.fromEntries(Object.keys(CEVI).map((e) => [e, 0]));
    pot = ["V"];
    poslane = [];
    sporocilo = navodilo();
    slika();
  };

  for (const [v, g] of vozli) {
    g.addEventListener("click", () => tapni(v));
    g.addEventListener("keydown", (e) => {
      if (e.key !== "Enter" && e.key !== " ") return;
      e.preventDefault();
      tapni(v);
    });
  }
  poslji.addEventListener("click", () => {
    if (!vCilju()) {
      if (koncano()) return;
      sporocilo = `Pot še ni v mestu M. ${navodilo()}`;
      return slika();
    }
    const r = ozko();
    const koraki = pot.slice(1).map((v, i) => korak(f, pot[i], v));
    for (const k of koraki) f[k.cev] += k.nazaj ? -r : r;
    poslane.push({ pot, r, nazaj: koraki.filter((k) => k.nazaj).map((k) => k.cev) });
    pot = ["V"];
    sporocilo = poPosiljki();
    slika();
  });
  el.querySelector('[data-g="znova"]').addEventListener("click", znova);

  znova();
  let sir = 0;
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
