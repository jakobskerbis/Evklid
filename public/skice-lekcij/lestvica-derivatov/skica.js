// Interaktivna skica lekcije o karboksilnih kislinah: učenec izbere derivat in nukleofil, vmesni produkt pa izrine
// skupino, ki je šibkejša baza (nižji pKa konjugirane kisline). Od tod vrstni red derivatov in smer pretvorb.
// skupina: zapis ob ogljiku, odide: delec po izstopu, pk: pKa konjugirane kisline
const D = {
  cl: { ime: "acilklorid", skupina: "Cl", odide: "Cl⁻", formula: "R–CO–Cl", pk: -7 },
  anh: { ime: "anhidrid", skupina: "OCOR", odide: "RCOO⁻", formula: "R–CO–O–CO–R", pk: 4.8 },
  ester: { ime: "ester", skupina: "OR′", odide: "R′O⁻", formula: "R–CO–OR′", pk: 16 },
  amid: { ime: "amid", skupina: "NH₂", odide: "⁻NH₂", formula: "R–CO–NH₂", pk: 38 },
  ksl: { ime: "karboksilat", skupina: "OH", odide: "OH⁻", formula: "R–COO⁻", pk: 15.7 },
};
const LESTVICA = ["cl", "anh", "ester", "amid", "ksl"];
const NUKLEOFIL = { cl: "Cl⁻", anh: "RCOO⁻", ester: "R′OH", amid: "NH₃", ksl: "OH⁻" };
const V_TOZ = { cl: "acilklorida", anh: "anhidrida", ester: "estra", amid: "amida" };

/** Izid: "brez" (nukleofil se ne adira), "isto" (enaki skupini), "naprej" ali "nazaj". */
function izid(z, nu) {
  if (z === "ksl") return "brez";
  if (z === nu) return "isto";
  if (nu === "ksl" && z === "ester") return "naprej"; // 15,7 proti 16: odloči oddaja protona nastale kisline
  return D[nu].pk > D[z].pk ? "naprej" : "nazaj";
}

function razlaga(z, nu) {
  const i = izid(z, nu);
  const k = (v) => String(v).replace("-", "−").replace(".", ",");
  if (i === "brez") return `Karboksilat ima negativen naboj in ga resonanca stabilizira. Nukleofila ${NUKLEOFIL[nu]} ne privlači, zato do vmesnega produkta sploh ne pride.`;
  if (i === "isto") return z === "ester" ? "Skupini sta enako močni bazi, zato izstopi lahko katera koli. Z drugim alkoholom nastane zmes estrov (transesterifikacija)." : "Skupini sta enaki. Katera koli izstopi, dobimo isti derivat.";
  if (nu === "ksl" && z === "ester") return "Bazi sta skoraj enako močni (15,7 in 16), zato bi reakcija ostala na pol poti. Nastala kislina pa takoj odda proton in karboksilat se ne vrne: to je umiljenje.";
  if (nu === "ksl" && z === "amid") return "OH⁻ je mnogo šibkejša baza kot ⁻NH₂, zato skoraj vedno izstopi OH⁻ in amid ostane. Le s koncentrirano bazo in segrevanjem hidroliza počasi steče.";
  if (i === "nazaj") {
    const pot = nu === "cl" || nu === "anh" ? "Potrebna je hidroliza do kisline in nato njena aktivacija." : "Najprej je potrebna hidroliza do kisline, šele nato estrenje.";
    return `${D[nu].odide} je šibkejša baza kot ${D[z].odide} (${k(D[nu].pk)} proti ${k(D[z].pk)}), zato nukleofil spet odide in ostane ${D[z].ime}. ${pot}`;
  }
  const konec = nu === "ksl" ? "Nastala kislina v bazičnem takoj preide v karboksilat." : nu === "amid" ? `Iz ${V_TOZ[z]} nastane amid.` : `Iz ${V_TOZ[z]} nastane ${D[nu].ime}.`;
  return `${D[z].odide} je šibkejša baza kot ${D[nu].odide} (${k(D[z].pk)} proti ${k(D[nu].pk)}), zato izstopi. ${konec}`;
}

const n = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${n(x)}" y="${n(y)}" class="${k}">${s}</text>`;
const vez = (x1, y1, x2, y2, k = "") => `<path class="vez ${k}" d="M${n(x1)} ${n(y1)}L${n(x2)} ${n(y2)}"/>`;

// Karbonilna spojina: C v sredini, O navzgor, R levo spodaj, skupina desno spodaj (koti 120°).
function karbonil(x, y, skupina, kl, naboj = false) {
  let a = vez(x - 2.5, y - 11, x - 2.5, y - 27) + vez(x + 2.5, y - 11, x + 2.5, y - 27) + T(x, y - 32, "O", "sr at");
  a += vez(x - 9, y + 5, x - 20, y + 12) + T(x - 27, y + 23, "R", "sr at");
  a += vez(x + 9, y + 5, x + 20, y + 12) + T(x + 22, y + 23, naboj ? "O⁻" : skupina, `at sk ${kl}`);
  return a + T(x, y + 5, "C", "sr at");
}
// Tetraedrični vmesni produkt: O⁻ navzgor, R levo, stara skupina Z desno, nukleofil navzdol.
function tetraeder(x, y, z, nu, odhaja) {
  let a = vez(x, y - 11, x, y - 27) + T(x - 5.5, y - 32, "O⁻", "at");
  a += vez(x - 9, y + 5, x - 20, y + 12) + T(x - 27, y + 23, "R", "sr at");
  a += vez(x + 9, y + 5, x + 20, y + 12, odhaja === "z" ? "odh" : "") + T(x + 22, y + 23, z, "at sk z");
  a += vez(x, y + 11, x, y + 29, odhaja === "nu" ? "odh" : "") + T(x, y + 44, nu, "sr at nu");
  return a + T(x, y + 5, "C", "sr at");
}
function puscica(x1, y1, x2, y2, k = "pot", g = "gl") {
  const d = Math.hypot(x2 - x1, y2 - y1);
  const u = [(x2 - x1) / d, (y2 - y1) / d];
  const b = [x2 - 10 * u[0], y2 - 10 * u[1]];
  return `<path class="${k}" d="M${n(x1)} ${n(y1)}L${n(b[0])} ${n(b[1])}"/><path class="${g}" d="M${n(x2)} ${n(y2)}L${n(b[0] - 6 * u[1])} ${n(b[1] + 6 * u[0])}L${n(b[0] + 6 * u[1])} ${n(b[1] - 6 * u[0])}Z"/>`;
}

export const SKICE = {};

SKICE.izstop = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  let z = "anh";
  let nu = "amid";
  let W = 0;

  // Zgoraj tri strukture z reakcijskima puščicama.
  const reakcija = (w, i) => {
    const X = w < 400 ? [36, w / 2 - 14, w - 65] : [w * 0.15, w * 0.48, w * 0.8];
    const y = 66;
    const s = D[z];
    let a = karbonil(X[0], y, s.skupina, "z", z === "ksl") + T(X[0], y + 54, `+ ${NUKLEOFIL[nu]}`, "sr at nu");
    a += T(X[0], y + 78, D[z].ime, "sr mu");
    const p1 = X[0] + 16;
    const p2 = X[1] - 16;
    const p3 = X[1] + 24;
    const p4 = X[2] - 16;
    const yp = y - 36;
    if (i === "brez") {
      a += puscica(p1, yp, p2, yp) + `<path class="ne" d="M${n((p1 + p2) / 2 - 7)} ${yp - 8}l14 16m0-16l-14 16"/>`;
      return a + T((X[1] + X[2]) / 2, y - 2, "ni adicije:", "sr k t-ne") + T((X[1] + X[2]) / 2, y + 16, "karboksilat ostane", "sr k t-ne");
    }
    const odhaja = i === "nazaj" ? "nu" : i === "naprej" ? "z" : "";
    a += tetraeder(X[1], y, s.skupina, D[nu].skupina, odhaja) + T(X[1], y + 78, "vmesni produkt", "sr mu");
    if (i === "nazaj") {
      a += puscica(p1, yp - 6, p2, yp - 6) + puscica(p2, yp + 6, p1, yp + 6, "ne", "t-ne");
      a += T(X[2] + 4, y - 14, "✕", "sr k t-ne") + T(X[2] + 4, y + 5, "nukleofil", "sr k t-ne") + T(X[2] + 4, y + 22, "spet odide", "sr k t-ne");
      return a;
    }
    a += puscica(p1, yp, p2, yp) + puscica(p3, yp, p4, yp, "da", "gda");
    a += karbonil(X[2], y, D[nu].skupina, "nu", nu === "ksl");
    a += T(X[2], y + 54, i === "isto" ? `+ ${NUKLEOFIL[nu]}` : `+ ${nu === "ksl" && z === "ester" ? "R′OH" : s.odide}`, "sr at z") + T(X[2], y + 78, D[nu].ime, "sr mu");
    return a;
  };

  // Primerjava bazičnosti obeh skupin v vmesnem produktu.
  const bazi = (x, y, w, i) => {
    let a = T(x, y, "Moč baze: pKₐ konjugirane kisline", "k");
    if (i === "brez") return a + T(x, y + 26, "Primerjave ni, ker vmesni produkt ne nastane.", "mu");
    const x0 = x + 62;
    const S = (w - 62 - 92) / 48;
    const izstopi = i === "naprej" ? z : i === "nazaj" ? nu : "";
    [[z, "z"], [nu, "nu"]].forEach(([k, kl], j) => {
      const yy = y + 14 + j * 28;
      const dol = Math.max(4, (D[k].pk + 10) * S);
      a += T(x0 - 8, yy + 14, D[k].odide, `de at ${kl}`) + `<rect class="st-${kl}" x="${n(x0)}" y="${yy + 1}" width="${n(dol)}" height="17" rx="3"/>`;
      const ods = izstopi && k === izstopi;
      a += `<text x="${n(x0 + dol + 7)}" y="${yy + 14}" class="k">${String(D[k].pk).replace("-", "−").replace(".", ",")}${ods ? '<tspan class="k"> izstopi</tspan>' : ""}</text>`;
    });
    return a;
  };

  // Lestvica: izhodni in ciljni derivat, med njima dovoljena ali prepovedana pot.
  const lestvica = (x, y, w, i) => {
    let a = T(x, y, "Bolj reaktiven", "mu") + T(x, y + 14 + 5 * 34 + 14, "Najmanj reaktiven", "mu");
    const xp = x + 44;
    const wp = w - 44;
    const Y = (k) => y + 12 + LESTVICA.indexOf(k) * 34 + 14;
    LESTVICA.forEach((k) => {
      const c = `${k === z ? " iz" : ""}${k === nu && i !== "isto" ? " ci" : ""}`;
      a += `<rect class="pr${c}" x="${n(xp)}" y="${Y(k) - 14}" width="${n(wp)}" height="28" rx="6"/>` + T(xp + 10, Y(k) + 5, D[k].ime, "k") + T(xp + wp - 10, Y(k) + 5, D[k].formula, "de");
    });
    if (z === nu) return a + T(x + 30, Y(z) + 5, "=", "sr k");
    const da = i === "naprej";
    const y1 = Y(z);
    const y2 = Y(nu);
    const xs = x + 20;
    a += `<path class="${da ? "da" : "ne"}"${da ? "" : ' stroke-dasharray="5 6"'} d="M${xp} ${y1}H${xs}V${y2}H${xp - 9}"/><path class="${da ? "gda" : "t-ne"}" d="M${xp - 1} ${y2}l-10-6v12Z"/>`;
    if (!da) a += `<path class="ne" d="M${xs - 7} ${(y1 + y2) / 2 - 7}l14 14m0-14l-14 14"/>`;
    return a;
  };

  const slika = () => {
    if (!W) return;
    const i = izid(z, nu);
    const siroko = W >= 620;
    const w1 = siroko ? W * 0.52 : W;
    svg.setAttribute("viewBox", `0 0 ${W} ${siroko ? 258 : 472}`);
    svg.innerHTML = reakcija(w1, i) + bazi(16, 178, w1 - 32, i) + (siroko ? lestvica(w1 + 12, 26, W - w1 - 28, i) : lestvica(16, 268, W - 32, i));
    const t = razlaga(z, nu);
    svg.setAttribute("aria-label", `Izhodni derivat je ${D[z].ime}, nukleofil ${NUKLEOFIL[nu]}. ${t}`);
    el.querySelectorAll("[data-z]").forEach((b) => b.setAttribute("aria-pressed", b.dataset.z === z));
    el.querySelectorAll("[data-n]").forEach((b) => b.setAttribute("aria-pressed", b.dataset.n === nu));
    el.querySelector(".stanje").textContent = t;
  };

  el.querySelectorAll("[data-z], [data-n]").forEach((b) =>
    b.addEventListener("click", () => {
      if (b.dataset.z) z = b.dataset.z;
      else nu = b.dataset.n;
      slika();
    }),
  );
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (!w || w === W) return;
    W = w;
    slika();
  }).observe(svg.parentNode);
};
