// Interaktivna skica lekcije Uvod v kvantno mehaniko: elektroni posamič skozi dve reži (Fraunhoferjev uklon).
// Verjetnost za lego x na zaslonu: cos²(πdx/λD)·sinc²(πax/λD), pri eni odprti reži samo sinc². Premik posamezne reže
// (d/2 = 125 nm) je na zaslonu nemerljiv. Zadetke žrebamo po točni verjetnosti s semenom, zato se poskus da ponoviti.
const { PI, sin, cos, min, max, abs, floor, ceil } = Math;
const LAMBDA = 50e-12; // m, približno 600 eV
const RAZMIK = 250e-9;
const SIRINA = 60e-9;
const DALJAVA = 1;
const ROB = 0.8; // mm, prikazani del zaslona: od −ROB do ROB
const PROGA = ((LAMBDA * DALJAVA) / RAZMIK) * 1000; // mm
const PAS = 0.02; // mm, polovica širine označenega pasu
const N = 1000;
const KOSEV = 64;
const SEME = 124; // prvi poskus: običajen izid, prvi zadetek ni na robu zaslona
const TRAJA = 11; // s, za stokrat več zadetkov

const st = (v, d = 0) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d, useGrouping: false }).replace("-", "−");
const r1 = (v) => +v.toFixed(1);
const T = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;
const sinc2 = (u) => (abs(u) < 1e-9 ? 1 : (sin(u) / u) ** 2);
/** Relativna verjetnostna gostota (največ 1) pri legi x v mm. */
const gostota = (x, rezi) => {
  const k = (PI * x) / 1000 / (LAMBDA * DALJAVA);
  return sinc2(k * SIRINA) * (rezi === "obe" ? cos(k * RAZMIK) ** 2 : 1);
};
const VSOTA = {};
for (const r of ["obe", "leva", "desna"]) {
  VSOTA[r] = 0;
  for (let i = 0; i < 4000; i++) VSOTA[r] += (gostota(-ROB + ((i + 0.5) * 2 * ROB) / 4000, r) * 2 * ROB) / 4000;
}
const nakljucno = (a) => () => {
  a = (a + 0x6d2b79f5) | 0;
  let t = Math.imul(a ^ (a >>> 15), 1 | a);
  t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;
  return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
};
/** N zadetkov [x v mm, višina 0–1]; ista številka poskusa in ista reža dasta iste zadetke. */
const poskus = (stevilka, rezi) => {
  const u = nakljucno((stevilka + SEME) * 1009 + { obe: 0, leva: 1, desna: 2 }[rezi] * 101);
  const z = [];
  while (z.length < N) {
    const x = ROB * (2 * u() - 1);
    if (u() < gostota(x, rezi)) z.push([x, u()]);
  }
  return z;
};
const vPasu = (x) => abs(abs(x / PROGA - floor(x / PROGA)) - 0.5) * PROGA < PAS;
const prestej = (z) => z.filter(([x]) => vPasu(x)).length;

export const SKICE = {};

SKICE.rezi = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const g = el.querySelector('[data-g="slika"]');
  const gumb = (k) => el.querySelector(`[data-a="${k}"]`);
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  const mirno = matchMedia("(prefers-reduced-motion: reduce)");
  const H = 344;

  let faza = "napoved";
  let krog = 1; // 1 = obe reži, 2 = ena reža, 3 = prosto
  let rezi = "obe";
  let stevilka = 1;
  let z = poskus(1, "obe");
  let n = 0;
  let cilj = 1;
  let pavza = false;
  let anim = 0;
  let vir = null; // gumb, s katerim se je tek začel: po koncu se fokus vrne nanj, če je še viden
  let vPasovih = { obe: null, ena: null };
  let izbira = {};
  const polno = () => n === N;

  const nastavi = (f) => {
    faza = f;
    el.dataset.faza = f;
  };

  const risi = (k, koliko, W) => {
    // k: podatki { z, rezi }; vrne pike, stolpce in (ob koncu) krivuljo verjetnosti
    const X = (x) => W / 2 + (x / ROB) * (W / 2 - 12);
    const Z0 = 104;
    const ZH = 96;
    const S0 = 318;
    const SH = 92;
    const zad = k.z.slice(0, koliko);
    const deb = koliko <= 10 ? 6 : koliko < 150 ? 4 : 2.8;
    let a = "";
    if (koliko) a += `<path class="pike" style="stroke-width:${deb}" d="${zad.map(([x, y]) => `M${r1(X(x))} ${r1(Z0 + 6 + y * (ZH - 12))}h0`).join("")}"/>`;
    const kosi = new Array(KOSEV).fill(0);
    for (const [x] of zad) kosi[min(KOSEV - 1, floor(((x + ROB) / 2 / ROB) * KOSEV))]++;
    const vrh = max(4, ...kosi);
    const lestvica = vrh <= 4 ? 4 : vrh <= 10 ? 10 : ceil(vrh / 20) * 20;
    const Y = (v) => S0 - (v / lestvica) * SH;
    const sir = (W - 24) / KOSEV;
    a += `<path class="stolpci" d="${kosi.map((v, i) => (v ? `M${r1(12 + i * sir + 0.5)} ${S0}V${r1(Y(v))}h${r1(sir - 1)}V${S0}z` : "")).join("")}"/>`;
    if (koliko === N) {
      const f = (N * 2 * ROB) / KOSEV / VSOTA[k.rezi];
      let d = "";
      for (let i = 0; i <= 320; i++) {
        const x = -ROB + (i / 320) * 2 * ROB;
        d += `${i ? "L" : "M"}${r1(X(x))} ${r1(Y(f * gostota(x, k.rezi)))}`;
      }
      a += `<path class="verj" d="${d}"/>` + T(W - 14, S0 - SH - 1, "verjetnost", "verjt de ob");
    }
    if (koliko) a += T(14, S0 - SH - 1, `do ${lestvica} na stolpec`, "mu ob");
    return a;
  };
  const pasovi = (W) => {
    let a = "";
    for (let q = -3.5; q <= 3.5; q++) {
      const x = W / 2 + ((q * PROGA) / ROB) * (W / 2 - 12);
      const s = max(4, (2 * PAS * (W / 2 - 12)) / ROB);
      a += `<rect class="pas" x="${r1(x - s / 2)}" y="104" width="${r1(s)}" height="214"/><path class="pask" d="M${r1(x)} 104l-4-7h8z"/>`;
    }
    return a;
  };

  const slika = () => {
    m("n", n);
    const znan = krog > 1 || polno();
    m("razmik", znan ? `${st(PROGA, 2)} mm` : "?");
    m("obe", vPasovih.obe ?? "?");
    m("ena", vPasovih.ena ?? "?");
    m("tobe", prestej(poskus(1, "obe")));
    m("tena", prestej(poskus(1, "leva")));
    const W = svg.clientWidth;
    if (!W) return;
    const c = W / 2;
    // V drugem krogu režo zapremo že pred napovedjo.
    const zaprta = { leva: rezi === "desna", desna: rezi === "leva" };
    let a = `<circle class="izvir" cx="${c}" cy="12" r="6"/>` + T(c + 14, 16.5, "izvir elektronov", "mu");
    a += `<path class="stena" d="M${c - 90} 48H${c - 22}M${c - 12} 48H${c + 12}M${c + 22} 48H${c + 90}"/>`;
    if (zaprta.leva) a += `<path class="zaprta" d="M${c - 23} 48H${c - 11}"/>`;
    if (zaprta.desna) a += `<path class="zaprta" d="M${c + 11} 48H${c + 23}"/>`;
    a += zaprta.leva || zaprta.desna ? T(zaprta.leva ? c - 17 : c + 17, 68, "zaprta", "sr k") : T(c, 68, "reži", "sr mu");
    a += T(12, 94, "zaslon", "mu");
    a += `<rect class="zaslon" x="12" y="104" width="${W - 24}" height="96" rx="3"/>`;
    if (faza === "napoved" && krog === 1) a += T(c, 157, "?", "sr k navod") + `<g class="odg">${pasovi(W)}${risi({ z, rezi }, N, W)}</g>`;
    else {
      if (znan) a += pasovi(W);
      a += risi({ z, rezi: prikazane() }, n, W);
      const zadnji = z[n - 1];
      if (n && n <= 10) a += `<circle class="nova" cx="${r1(c + (zadnji[0] / ROB) * (c - 12))}" cy="${r1(110 + zadnji[1] * 84)}" r="8"/>`;
    }
    a += `<path class="os" d="M12 318H${W - 12}"/>`;
    for (const x of [-0.8, -0.4, 0, 0.4, 0.8]) {
      const px = c + (x / ROB) * (c - 12);
      a += `<path class="os" d="M${r1(px)} 318v5"/>` + T(px + (x === -ROB ? -8 : x === ROB ? 8 : 0), 336, st(x, x ? 1 : 0) + (x === ROB ? " mm" : ""), x === -ROB ? "mu" : x === ROB ? "mu de" : "mu sr");
    }
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    const odprte = rezi === "obe" ? "Odprti sta obe reži." : `Odprta je samo ${rezi} reža.`;
    svg.setAttribute("aria-label", `${odprte} ${faza === "napoved" ? (krog === 1 ? "Zadetki se pokažejo po napovedi." : "Na zaslonu so še zadetki poskusa z obema režama.") : `Na zaslonu je ${n} zadetkov.${polno() ? (rezi === "obe" ? " Tvorijo enako razmaknjene proge." : " Tvorijo eno široko liso brez prog.") : ""}`}`);
    g.innerHTML = a;
  };
  // Med napovedjo v drugem krogu so na zaslonu še zadetki prvega.
  const prikazane = () => (krog === 2 && faza === "napoved" ? "obe" : rezi);

  const BES = { pika: "ena pika", proge: "proge", lisa: "bleda lisa", pike: "pike brez vidnega vzorca", dve: "dve lisi", ena: "ena lisa brez prog", manj: "še manj", enako: "približno enako", vec: "več" };
  const PRAV = { e1: "pika", e10: "pike", e1000: "proge", pas: "vec" };
  const sodba = (q) => ` Tvoja napoved: ${BES[izbira[q]]}. ${izbira[q] === PRAV[q] ? "Drži." : "Ne drži."}`;
  const povej = () => {
    let s;
    if (faza === "napoved") {
      const manjka = krog === 1 ? !(izbira.e1 && izbira.e10 && izbira.e1000) : !izbira.pas;
      gumb("pozeni").disabled = manjka;
      s = krog === 1 ? (manjka ? "Izberi vse tri napovedi." : "Napoved je oddana. Pošlji prvi elektron.") : manjka ? "Desno režo smo zaprli. Izberi napoved, nato pošljemo novih 1000 elektronov." : "Napoved je oddana. Pošlji elektrone.";
    } else if (faza === "tece") s = pavza ? "Ustavljeno." : n ? "Elektroni prihajajo posamič …" : "Prvi elektron je v napravi …";
    else if (krog === 1 && n === 1) s = `En elektron, ena pika.${sodba("e1")}`;
    else if (krog === 1 && n < 10) s = `${n} ${n === 2 ? "elektrona, 2 piki" : n < 5 ? `elektroni, ${n} pike` : `elektronov, ${n} pik`}. Znaš napovedati, kam bo padel naslednji?`;
    else if (krog === 1 && n === 10) s = `10 elektronov, 10 pik na videz brez reda.${sodba("e10")}`;
    else if (krog === 1) s = `Iz 1000 pik so nastale proge.${sodba("e1000")} Oranžni pasovi označujejo temna mesta.`;
    else if (krog === 2) s = `Z eno režo je v pasovih ${vPasovih.ena} zadetkov, z obema jih je bilo ${vPasovih.obe}.${sodba("pas")}`;
    else s = `Poskus št. ${stevilka}, ${rezi === "obe" ? "obe reži odprti" : `odprta samo ${rezi} reža`}: v pasovih je ${prestej(z)} od 1000 zadetkov.`;
    el.querySelector(".stanje").textContent = s;
    m("naloga", krog === 1 ? "Napovej, kaj bo na zaslonu po 1, po 10 in po 1000 elektronih." : krog === 2 ? "Zdaj je ena reža zaprta. Napovej, kaj bo v oranžnih pasovih, kjer je bilo prej temno." : "Menjaj odprti reži in poženi nov poskus: katere lastnosti slike se ponovijo in katere ne?");
    el.querySelector('[data-k="k1"]').hidden = krog !== 1;
    el.querySelector('[data-k="k2"]').hidden = krog !== 2;
    el.querySelector('[data-k="prosto"]').hidden = krog !== 3;
    gumb("naprej").hidden = krog === 3;
    gumb("naprej").textContent = n < 10 ? "Nadaljuj do 10" : n < N ? "Nadaljuj do 1000" : krog === 1 ? "Zapri eno režo" : "Preizkusi sam";
    gumb("en").hidden = n >= 10;
    gumb("nov").hidden = gumb("isti").hidden = krog !== 3;
    gumb("pozeni").textContent = krog === 1 ? "Pošlji prvi elektron" : "Pošlji elektrone";
    for (const b of el.querySelectorAll("[data-q]")) b.setAttribute("aria-pressed", String(izbira[b.dataset.q] === b.dataset.v));
    for (const b of el.querySelectorAll("[data-r]")) b.setAttribute("aria-pressed", String(b.dataset.r === rezi));
  };

  const koncaj = () => {
    const fokus = root.activeElement === gumb("pavza") || root.activeElement === gumb("pozeni");
    n = cilj;
    pavza = false;
    if (polno()) vPasovih[rezi === "obe" ? "obe" : "ena"] = prestej(z);
    if (krog === 2 && polno()) el.querySelector(".opazi").classList.add("vidno");
    nastavi("konec");
    slika();
    povej();
    if (fokus) (vir?.offsetParent ? vir : gumb(krog === 3 ? "nov" : "naprej")).focus({ preventScroll: true });
  };
  const teci = () => {
    pavza = false;
    gumb("pavza").textContent = "Ustavi";
    let prej = 0;
    let q = 0; // delež do naslednjega elektrona, dokler jih je malo
    let zvezno = n;
    const okvir = (t) => {
      if (!el.isConnected) return;
      const dt = prej ? min(0.05, (t - prej) / 1000) : 0;
      prej = t;
      const star = n;
      if (n < 10 && krog === 1) {
        q += dt / 0.9;
        if (q >= 1) {
          q -= 1;
          n++;
        }
      } else {
        zvezno = max(zvezno, 1) * 100 ** ((dt * (krog === 1 ? 1 : 1.6)) / TRAJA);
        n = min(cilj, floor(zvezno));
      }
      if (n >= cilj) return koncaj();
      if (n !== star) slika();
      if (!star && n) povej();
      anim = requestAnimationFrame(okvir);
    };
    anim = requestAnimationFrame(okvir);
    povej();
  };
  /** Na telefonu je gumb za zagon precej pod sliko: ob zagonu jo pripeljemo v pogled skupaj z gumbi pod njo. */
  const pokazi = () => el.querySelector(".oder").scrollIntoView({ block: "nearest", behavior: mirno.matches ? "auto" : "smooth" });
  const pozeni = (do_) => {
    cancelAnimationFrame(anim);
    cilj = do_;
    if (mirno.matches) {
      koncaj();
      return pokazi();
    }
    vir = root.activeElement;
    nastavi("tece");
    slika();
    teci();
    pokazi();
    gumb("pavza").focus({ preventScroll: true });
  };
  const odZacetka = () => {
    z = poskus(stevilka, rezi);
    n = 0;
    pozeni(N);
  };

  for (const b of el.querySelectorAll("[data-q]"))
    b.addEventListener("click", () => {
      izbira[b.dataset.q] = b.dataset.v;
      povej();
    });
  gumb("pozeni").addEventListener("click", () => (krog === 1 ? pozeni(1) : odZacetka()));
  gumb("pavza").addEventListener("click", () => {
    if (pavza) return teci();
    cancelAnimationFrame(anim);
    pavza = true;
    gumb("pavza").textContent = "Nadaljuj";
    povej();
  });
  gumb("en").addEventListener("click", () => pozeni(n + 1));
  gumb("naprej").addEventListener("click", () => {
    if (!polno()) return pozeni(n < 10 ? 10 : N);
    if (krog === 1) {
      krog = 2;
      rezi = "leva";
      nastavi("napoved");
    } else krog = 3;
    slika();
    povej();
    el.querySelector(krog === 2 ? '[data-q="pas"]' : '[data-r="obe"]').focus({ preventScroll: true });
  });
  gumb("nov").addEventListener("click", () => {
    stevilka++;
    odZacetka();
  });
  gumb("isti").addEventListener("click", odZacetka);
  for (const b of el.querySelectorAll("[data-r]"))
    b.addEventListener("click", () => {
      rezi = b.dataset.r;
      odZacetka();
    });
  gumb("nova").addEventListener("click", () => {
    krog = 1;
    rezi = "obe";
    stevilka = 1;
    z = poskus(1, "obe");
    n = 0;
    izbira = {};
    vPasovih = { obe: null, ena: null };
    el.querySelector(".opazi").classList.remove("vidno");
    nastavi("napoved");
    slika();
    povej();
    el.querySelector("[data-q]").focus({ preventScroll: true });
  });

  slika();
  povej();
  let sir = 0;
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
