// Prenos zaslonov, ki jih prijavljen učenec najverjetneje odpre takoj po Učni poti (tema in vadnica, Račun, Kartice,
// Kotiček, kalkulator, Urnik, Laboratorij: 8 KB, poskusi šele ob odprtju), z njihovim delom slovarja
// (/i18n/zasloni-sl.js), da prvi klik ne čaka omrežja.
// Modul nima uvozov in je prvi uvoz v app.js: izvede se, ko so vsi moduli prvega odprtja preneseni, a preden se izvedejo
// (~0,5 s procesorja na telefonu, povezava je ta čas prosta). modulepreload samo prenese, ne izvede.
// Pristajalna stran (obiskovalec brez seje) jih ne prenaša. Prvi obisk: učenca pozna seme seje, ki ga strežnik vstavi
// v stran (zacetek.js ucenec); ponovni obisk: localStorage.
// Vse naenkrat (HTTP/2: ena povezava, manjše datoteke pridejo prej). Valovi bi dodali po en krog (~0,56 s na Slow 4G).
// Podatke zaslona app.js zahteva hkrati z modulom (zModulom in prefetchGet v openTopic, loadCompetition, showFlashcards, showCorner).
const ZASLONI = ["./i18n-zasloni.js", "./i18n/zasloni-sl.js", "./vadnica.js", "./naloga-ux.js", "./pad.js", "./crnilo.js", "./enote-izbira.js", "./slike-nalog.js", "./povabi.js", "./check-progress.js", "./games/reward.js", "./flashcards.js", "./kartice-sklopi.js", "./corner.js", "./fokus-okna.js", "./interests.js", "./kalkulator-zaslon.js", "./schedule.js", "./pass-offer.js", "./racun.js", "./garancija-ui.js", "./pilot-naloge.js", "./prijave.js", "./odstop-ui.js", "./credit-card.js", "./laboratorij.js"];
const prenesi = (val) =>
  Promise.all(
    val.map((u) => {
      const l = Object.assign(document.createElement("link"), { rel: "modulepreload", href: new URL(u, import.meta.url).href });
      const p = new Promise((ok) => (l.onload = l.onerror = ok));
      document.head.append(l);
      return p;
    }),
  );
let prenos = Promise.resolve();
try {
  if (!document.querySelector('meta[name="evklid-pristajalna"]') && (window.evklidZacetek?.ucenec || localStorage.getItem("studentId")))
    prenos = prenesi(ZASLONI);
} catch {}
// Ko so zasloni preneseni (ali najpozneje po 6 s): app.js šele takrat začne prenose v ozadju (paket nalog brez povezave,
// oznaka AI, glasovni vnos), da si na počasni povezavi ne delijo pasovne širine z zasloni za prvi klik.
export const vnaprejGotovo = Promise.race([prenos, new Promise((ok) => setTimeout(ok, 6000))]).then(() => {});
// Slike 3D ikon (globina.css) za delo brez povezave: service worker jih shrani zadnje, za moduli. Brez njih bi bile
// ploščice zaslonov, ki jih učenec še ni odprl, brez povezave prazne. Drugi slogi in lahki način jih ne uporabljajo.
export const ikone3d = (doc = document) => {
  if (doc.documentElement.matches('[data-style="igriv"], [data-era], .lite')) return [];
  const list = [...doc.styleSheets].find((s) => /\/globina\.css/.test(s.href || ""));
  return [...(list?.cssRules || [])].map((r) => /url\("?([^")]+)/.exec(r.style?.getPropertyValue("--i3d") || "")?.[1]).filter(Boolean).map((u) => new URL(u, list.href).href);
};
// Shrani jih ob zagonu, po menjavi sloga (Igriv → Čist: ob zagonu je bil seznam prazen; AUDIT-387) in ob izklopu lahkega
// načina, a le enkrat: ko so vse v predpomnilniku z različico te strani (kopije prejšnje različice service worker zavrže),
// menjava barve ne naredi ničesar. Če slik ni mogoče dobiti (npr. menjava brez povezave), dobi <html> razred brez-3d in
// globina.css pokaže črtne ikone; poskus se ponovi ob vrnitvi povezave ali čez 30 s.
export const ikoneBrezPovezave = (shrani) => {
  const koren = document.documentElement;
  const razlicica = document.querySelector('meta[name="evklid-app"]')?.content;
  const manjkajo = async (urls) => {
    const r = [];
    for (const u of urls) {
      const k = await caches.match(u);
      if (!k || (razlicica && k.headers.get("X-Evklid-App") !== razlicica)) r.push(u);
    }
    return r;
  };
  const seNalozi = (u) => new Promise((ok) => {
    setTimeout(ok, 10000, false); // strežnik, ki ne odgovori, ne sme ustaviti vrste
    Object.assign(new Image(), { onload: () => ok(true), onerror: () => ok(false), src: u });
  });
  let gotovo = false, tece = null, znova = false, ura = 0;
  const crtne = (da) => {
    koren.classList.toggle("brez-3d", da);
    clearTimeout(ura);
    if (da && navigator.onLine) ura = setTimeout(zazeni, 30000);
  };
  const uredi = async () => {
    const urls = gotovo ? [] : ikone3d();
    if (!urls.length) return;
    let m = await manjkajo(urls);
    if (m.length) {
      if (!navigator.onLine) crtne(true); // takoj, ne šele po neuspelem prenosu
      if (!(await seNalozi(m[0]))) return crtne(true);
      await shrani(m);
      m = await manjkajo(urls);
    }
    gotovo = !m.length;
    for (const u of m) if (!(await seNalozi(u))) return crtne(true);
    crtne(false);
  };
  // Največ en potek in en čakajoč (vlečenje barve pošlje veliko dogodkov).
  const zazeni = () => {
    znova = true;
    return (tece ??= (async () => {
      while (znova) {
        znova = false;
        await uredi().catch(() => {});
      }
      tece = null;
    })());
  };
  addEventListener("evklid:theme", zazeni);
  addEventListener("online", zazeni);
  let lahek = koren.classList.contains("lite");
  new MutationObserver(() => {
    if (lahek !== (lahek = koren.classList.contains("lite")) && !lahek) zazeni();
  }).observe(koren, { attributes: true, attributeFilter: ["class"] });
  return zazeni();
};
