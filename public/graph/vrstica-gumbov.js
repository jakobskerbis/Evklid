// AUDIT-199: orodna vrstica grafičnega kalkulatorja (.gc-bar). Napisa »Primeri« in »Moji grafi« sta vidna le, ko gresta
// cela v vrstico; sicer ostaneta samo ikoni (napis za bralnike zaslona, title za miško). Prej sta se pri privzeti
// širini plošče 380 px skrčila na nekaj pikslov, z gumbom »Predvajaj vse« pa je vrstica segla čez ploščo in »Več« na
// graf. Merjenje je v rAF (ne v klicu ResizeObserver, AUDIT-171), širina vrstice od razreda ni odvisna, zato ni zanke.
const stanje = new WeakMap();

// Klic iz refresh() (vsak korak predvajanja drsnikov): ponovno merjenje le, ko se pokaže ali skrije »Predvajaj vse«;
// širino in pisave pokrivata ResizeObserver in document.fonts (pregled: 484 namesto 121 postavitev v 2 s predvajanja).
export function prilagodiVrstico(bar) {
  if (!bar) return;
  const kljuc = !!bar.querySelector(".gc-playall")?.hidden;
  const s = stanje.get(bar);
  if (s) {
    if (s.kljuc === kljuc) return;
    s.kljuc = kljuc;
  } else {
    stanje.set(bar, { cakam: 0, sirina: -1, kljuc });
    if (typeof ResizeObserver === "function") {
      new ResizeObserver((e) => {
        const st = stanje.get(bar);
        const w = Math.round(e[0].contentRect.width);
        if (w !== st.sirina) {
          st.sirina = w;
          nacrtuj(bar);
        }
      }).observe(bar);
    }
    // širina napisov je znana šele s pisavo; tudi pisava, ki se naloži kasneje
    const pisave = globalThis.document?.fonts;
    pisave?.ready?.then(() => nacrtuj(bar));
    pisave?.addEventListener?.("loadingdone", () => nacrtuj(bar));
  }
  nacrtuj(bar);
}

function nacrtuj(bar) {
  const s = stanje.get(bar);
  if (typeof requestAnimationFrame !== "function") return izmeri(bar);
  if (s.cakam) return;
  s.cakam = requestAnimationFrame(() => {
    s.cakam = 0;
    izmeri(bar);
  });
}

// Stopnje: napisi → samo ikone → ožji gumbi → dve vrstici (ozka plošča ob ločnici, do 280 px). Prva, ki gre v vrstico.
const STOPNJE = [[], ["gc-bar-ikone"], ["gc-bar-ikone", "gc-bar-tesno"], ["gc-bar-ikone", "gc-bar-tesno", "gc-bar-vrste"]];
const VSI = STOPNJE.at(-1);

function izmeri(bar) {
  if (typeof getComputedStyle !== "function" || !bar.isConnected) return;
  for (const razredi of STOPNJE) {
    bar.classList.remove(...VSI);
    bar.classList.add(...razredi);
    const napisi = [...bar.querySelectorAll(".gc-text-btn span")].filter((s) => getComputedStyle(s).display !== "none" && getComputedStyle(s).position !== "absolute");
    if (bar.scrollWidth <= bar.clientWidth + 0.5 && !napisi.some((s) => s.scrollWidth > s.clientWidth + 0.5)) return;
  }
}
