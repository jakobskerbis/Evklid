// Interaktivna skica lekcije o presnovi lipidov: jetrna celica, v kateri malonil-CoA hkrati gradi maščobo in zavira CPT1.
// Učenec premika razmerje inzulin/glukagon in lahko izklopi zavoro. Bilanca je na 100 molekul palmitoil-CoA v citosolu.
const ZAVORA = 8; // pri polni ACC je malonil-CoA osemkrat nad konstanto zaviranja (izbrano za prikaz)
const SIRINA = 16; // px za 100 acil-CoA oziroma 800 acetil-CoA

const st = (v) => Math.round(v).toLocaleString("sl-SI");
const n = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${n(x)}" y="${n(y)}" class="${k}">${s}</text>`;

function bilanca(korak, zavora) {
  const acc = 1 - korak / 10;
  const vstop = Math.round(100 / (1 + (zavora ? ZAVORA * acc : 0)));
  const acetil = 8 * vstop;
  const cikel = Math.min(acetil, 150 + 150 * acc); // ob stradanju oksaloacetat odhaja v glukoneogenezo
  const sinteza = 800 * acc;
  const nazaj = Math.min(acetil - cikel, sinteza); // presežek gre najprej kot citrat v sintezo, če ta teče
  const ketoni = Math.floor((acetil - cikel - nazaj) / 2);
  return { acc, vstop, acetil, cikel, sinteza, nazaj, ketoni, glukoza: sinteza - nazaj };
}
const obdobje = (k) => (k <= 1 ? "po obroku" : k <= 6 ? "med obroki" : k <= 9 ? "ponoči" : "2 dni brez hrane");

// Ravna puščica s širino toka; brez toka ostane tanka pikčasta sled.
function tok(x1, y1, x2, y2, delez, vrsta) {
  const d = Math.hypot(x2 - x1, y2 - y1);
  const ux = (x2 - x1) / d;
  const uy = (y2 - y1) / d;
  if (delez <= 0.001) return `<path class="tok ${vrsta}" style="stroke-width:1.5;stroke-dasharray:1 5;stroke-linecap:round" d="M${n(x1)} ${n(y1)}L${n(x2)} ${n(y2)}"/>`;
  const w = Math.max(1.5, SIRINA * delez);
  const g = w / 2 + 4.5;
  const l = Math.min(12, d * 0.45);
  const bx = x2 - ux * l;
  const by = y2 - uy * l;
  return `<path class="tok ${vrsta}" style="stroke-width:${n(w)}" d="M${n(x1)} ${n(y1)}L${n(bx + ux)} ${n(by + uy)}"/><path class="p-${vrsta}" d="M${n(x2)} ${n(y2)}L${n(bx - uy * g)} ${n(by + ux * g)}L${n(bx + uy * g)} ${n(by - ux * g)}Z"/>`;
}

export const SKICE = {};

SKICE.jetra = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const drs = el.querySelector("input");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let zavora = true;
  let W = 0;

  const slika = () => {
    if (!W) return;
    const k = +drs.value;
    const s = bilanca(k, zavora);
    const L = Math.max(72, W * 0.24);
    const D = W - Math.max(62, W * 0.2);
    const M1 = 212;
    const M2 = 236;
    let a = `<rect class="cit" width="${W}" height="${M1}"/><rect class="mat" y="${M2}" width="${W}" height="${420 - M2}"/>`;
    a += T(8, M1 - 9, "citosol", "mu i") + T(8, M2 + 19, "matriks", "mu i");
    // Zaviranje: od malonil-CoA do vrat.
    const cilj = [L + 34, M1 - 6];
    const zx = D - 44;
    const zy = 112;
    const zd = Math.hypot(zx - cilj[0], zy - cilj[1]);
    const px = (9 * (cilj[1] - zy)) / zd; // prečka na koncu črte, pravokotno nanjo
    const py = (9 * (zx - cilj[0])) / zd;
    if (zavora) a += `<path class="zav" style="stroke-width:${n(1 + 4 * s.acc)};opacity:${s.acc ? 1 : 0.35}" d="M${n(zx)} ${zy}L${cilj.join(" ")}"/><path class="kriz" style="opacity:${s.acc ? 1 : 0.35}" d="M${n(cilj[0] - px)} ${n(cilj[1] - py)}L${n(cilj[0] + px)} ${n(cilj[1] + py)}"/>`;
    else a += `<path class="zav ni" d="M${n(zx)} ${zy}L${cilj.join(" ")}"/>`;
    const sr = [(zx + cilj[0]) / 2, (zy + cilj[1]) / 2];
    a += T(sr[0], sr[1] + 4, zavora ? (s.acc > 0 ? "zavira" : "ne zavira") : "✕ prekinjeno", `sr ob k ${zavora && s.acc > 0 ? "t-ne" : "mu"}`);
    // Levo: acil-CoA v triacilglicerole ali skozi CPT1.
    a += tok(L, 72, L, 34, (100 - s.vstop) / 100, "glu") + T(L, 24, "triacilgliceroli", "sr k");
    a += T(L + 16, 57, st(100 - s.vstop), "mu ob");
    a += tok(D - 34, 30, L + 40, 76, s.acc, "sin");
    a += T(L, 90, "acil-CoA", "sr k");
    a += tok(L, 99, L, 284, s.vstop / 100, "raz");
    // Desno: citrat → malonil-CoA → palmitat.
    a += tok(D, 100, D, 34, s.acc, "sin") + T(D, 24, "palmitat", "sr k");
    a += tok(D, 178, D, 124, s.acc, "sin") + T(D, 117, "malonil-CoA", "sr k ob") + T(D + 14, 156, "ACC", "k ob");
    a += T(D, 194, "citrat", "sr k ob");
    // Membrana in vrata.
    const reza = 3 + 0.21 * s.vstop;
    a += `<rect class="mem" x="-2" y="${M1}" width="${n(L - 27 + 2)}" height="24"/><rect class="mem" x="${n(L + 27)}" y="${M1}" width="${n(W - L - 25)}" height="24"/>`;
    a += `<rect class="vr" x="${n(L - 32)}" y="${M1 - 4}" width="${n(32 - reza / 2 - 1)}" height="32" rx="3"/><rect class="vr" x="${n(L + reza / 2 + 1)}" y="${M1 - 4}" width="${n(32 - reza / 2 - 1)}" height="32" rx="3"/>`;
    a += T(L - 38, M1 + 17, "CPT1", "de k") + T(L - 14, 160, `${s.vstop}`, "de k ob") + T(L - 14, 176, "od 100", "de mu ob");
    // Matriks: acetil-CoA → cikel, nazaj v citrat ali v ketonska telesa.
    a += T(L, 302, "acetil-CoA", "sr k");
    const cx = D;
    a += tok(L + 42, 298, cx - 36, 298, s.cikel / 800, "raz");
    a += T(cx, 295, "citratni", "sr k ob") + T(cx, 310, "cikel", "sr k ob");
    a += tok(L + 40, 286, cx - 22, 206, s.nazaj / 800, "sin");
    a += tok(cx, 280, cx, 202, s.glukoza / 800, "glu");
    a += tok(cx, 378, cx, 318, s.glukoza / 800, "glu") + T(cx, 394, "glukoza", "sr k");
    a += tok(L, 312, L, 370, s.ketoni / 400, "ket") + T(L, 388, "ketonska telesa", "sr k") + T(L, 405, s.ketoni ? `${st(s.ketoni)}, v kri` : "ne nastajajo", "sr mu");
    a += T(L + 14, 268, "β-oksidacija", "ob") + T((L + 42 + cx - 36) / 2, 318, st(s.cikel), "sr mu ob"); // napisi nad puščicami
    svg.innerHTML = a;

    el.querySelector('[data-o="h"]').textContent = obdobje(k);
    drs.setAttribute("aria-valuetext", `${obdobje(k)}, aktivnost ACC ${st(100 * s.acc)} odstotkov`);
    el.querySelectorAll("[data-z]").forEach((b) => b.setAttribute("aria-pressed", (b.dataset.z === "1") === zavora));
    m("a", `${st(100 * s.acc)} %`);
    m("c", st(s.vstop));
    m("ac", st(s.acetil));
    m("k", st(s.ketoni));
    svg.setAttribute("aria-label", `Jetrna celica, ${obdobje(k)}. Aktivnost ACC ${st(100 * s.acc)} %. Od 100 acil-CoA jih gre ${s.vstop} skozi CPT1, drugi v triacilglicerole. Iz β-oksidacije nastane ${st(s.acetil)} acetil-CoA in iz njih ${st(s.ketoni)} ketonskih teles.${zavora ? "" : " Malonil-CoA ne zavira CPT1."}`);
    let t;
    if (!zavora && s.acc >= 0.5) t = "Sinteza in razgradnja tečeta hkrati: celica reže verige, ki jih je pravkar sestavila, in pri tem izgublja ATP.";
    else if (!zavora) t = s.acc > 0 ? "CPT1 je odprt ne glede na malonil-CoA. Manj ko je ACC aktivna, manj je krožnega toka." : "Malonil-CoA ni, zato je vseeno, ali zavora deluje. Slika je enaka kot z delujočo zavoro.";
    else if (k <= 1) t = "ACC dela, malonil-CoA je veliko: sinteza teče, CPT1 je skoraj zaprt.";
    else if (s.ketoni) t = k === 10 ? "Malonil-CoA ni, CPT1 je odprt. Acetil-CoA je preveč za citratni cikel, zato gre večina v ketonska telesa." : "Malonil-CoA je malo in CPT1 se odpira. Prvi presežek acetil-CoA že gre v ketonska telesa.";
    else t = "Malonil-CoA pada, CPT1 se počasi odpira. Citratni cikel in sinteza še porabita ves acetil-CoA.";
    el.querySelector(".stanje").textContent = t;
  };

  drs.addEventListener("input", slika);
  el.querySelectorAll("[data-z]").forEach((b) =>
    b.addEventListener("click", () => {
      zavora = b.dataset.z === "1";
      slika();
    }),
  );
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (!w || w === W) return;
    W = w;
    svg.setAttribute("viewBox", `0 0 ${W} 416`);
    slika();
  }).observe(svg.parentNode);
};
