// Interaktivna skica lekcije o nukleinskih kislinah: replikacijske vilice, vodilna in zaostajajoča veriga.
// Model: vilice in polimeraza potujejo 1000 nt/s, primaza začne nov fragment vsakih 1500 nt poti vilic. Ko so vilice
// pri x, je zadnji začetek pri 1500·k (k = ⌊x/1500⌋), njegov fragment je dolg x − 1500·k, prejšnji so končani.
const { floor, max } = Math;
const FR = 1500;
const HITROST = 1000;
const MEJA = 6000;

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d });
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;

export const SKICE = {};

SKICE.fragmenti = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const drs = el.querySelector("input");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);

  const slika = () => {
    const W = svg.clientWidth;
    if (!W) return;
    const x = +drs.value;
    const k = floor(x / FR);
    const dolg = x - FR * k;
    const spoji = max(0, k - 2);
    const V = 262;
    const L = 34;
    const X = (n) => L + (n / MEJA) * (W - L - 84);
    const [G, S] = [58, 206]; // matrici
    const Y = 132; // os dvojne vijačnice
    const vil = X(x);
    const D = W - 26;
    let a = "";
    // Matrici: levo razprti, desno od vilic skupaj.
    for (let i = vil + 32; i < D; i += 8) a += `<path class="par" d="M${r2(i)} ${Y - 7}V${Y + 7}"/>`;
    a += `<path class="mat" d="M${L} ${G}H${r2(vil)}L${r2(vil + 28)} ${Y - 8}H${D}"/><path class="mat" d="M${L} ${S}H${r2(vil)}L${r2(vil + 28)} ${Y + 8}H${D}"/>`;
    a += T(L - 8, G + 5, "3′", "de") + T(L - 8, S + 5, "5′", "de") + T(D + 6, Y - 5, "5′") + T(D + 6, Y + 14, "3′");
    a += `<path class="meja" d="M${L} ${G + 6}V${S - 6}"/>` + T(L, V - 8, "začetno mesto", "mu");
    // Smer vilic.
    a += T(W - 40, 22, "smer vilic", "de") + `<path class="smer" d="M${W - 34} 17.5H${W - 14}"/><path class="p-smer" d="M${W - 6} 17.5l-9 -5v10z"/>`;
    // Vodilna veriga: en začetek, raste do vilic.
    const yv = G + 18;
    if (x > 0) {
      a += `<path class="vod" d="M${L + 3} ${yv}H${r2(max(L + 3, vil - 9))}"/><path class="p-vod" d="M${r2(vil)} ${yv}l-11 -7v14z"/>`;
      a += `<rect class="rna" x="${L + 1}" y="${yv - 5}" width="8" height="10"/>`;
    }
    a += T(L, G - 12, "vodilna veriga");
    // Zaostajajoča veriga: fragment i raste od 1500·i v levo.
    const yz = S - 18;
    for (let i = 1; i <= k; i++) {
      const desno = X(FR * i);
      const len = i < k ? FR : dolg;
      const levo = X(FR * i - len);
      const spojen = i <= k - 2; // na desni že povezan z naslednjim, RNA zamenjana
      const povezanLevo = i > 1 && i <= k - 1; // na levi se nadaljuje v prejšnjega
      a += `<path class="zao" d="M${r2(desno)} ${yz}H${r2(povezanLevo ? levo : Math.min(desno, levo + 9))}"/>`;
      if (len > 0 && !povezanLevo) a += `<path class="p-zao" d="M${r2(levo + (i < k ? 1 : 0))} ${yz}l11 -7v14z"/>`;
      if (!spojen) a += `<rect class="rna" x="${r2(desno - 8)}" y="${yz - 5}" width="8" height="10"/>`;
    }
    a += T(L, S + 21, "zaostajajoča veriga");
    svg.setAttribute("viewBox", `0 0 ${W} ${V}`);
    svg.setAttribute("height", V);
    svg.innerHTML = a;

    const zao = k ? x - FR : 0;
    svg.setAttribute("aria-label", `Vilice so pri ${x} nukleotidih. Vodilna veriga je ena in dolga ${x}, zaostajajoča ima ${k} začetkov in je dolga skupaj ${zao} nukleotidov.`);
    drs.setAttribute("aria-valuetext", `${x} nukleotidov`);
    m("x", `${x} nt`);
    m("z", `${x ? 1 : 0} / ${k}`);
    m("d", `${x} / ${zao}`);
    m("t", `${st(x / HITROST, 1)} s`);
    m("l", String(spoji));
    el.querySelector(".stanje").textContent = !x
      ? "Vilice so na začetnem mestu, sinteza se še ni začela."
      : !k
        ? "Zgoraj sinteza že teče. Spodaj je matrica odkrita, prvega začetka pa še ni."
        : !dolg
          ? `Primaza je pravkar naredila začetek fragmenta ${k}${k > 2 ? `; fragmenta ${k - 2} in ${k - 1} sta povezana` : ""}.`
          : `Fragment ${k} raste v levo, vilice gredo v desno in odkrivajo novo matrico.`;
  };
  drs.addEventListener("input", slika);

  let sir = 0;
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
