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
// Shrani jih ob zagonu in po menjavi sloga (Igriv → Čist: ob zagonu je bil seznam prazen; AUDIT-387), a le enkrat: ko so
// vse v predpomnilniku, menjava barve ne naredi ničesar. Če slik ni mogoče dobiti (menjava že brez povezave), dobi <html>
// razred brez-3d in globina.css pokaže črtne ikone; ob vrnitvi povezave se poskus ponovi.
export const ikoneBrezPovezave = (shrani) => {
  const koren = document.documentElement;
  const manjka = async (urls) => {
    for (const u of urls) if (!(await caches.match(u))) return u;
    return "";
  };
  const seNalozi = (u) => new Promise((ok) => Object.assign(new Image(), { onload: () => ok(true), onerror: () => ok(false), src: u }));
  let gotovo = false;
  const uredi = async () => {
    const urls = gotovo ? [] : ikone3d();
    if (!urls.length) return;
    if (await manjka(urls)) {
      if (!navigator.onLine) koren.classList.add("brez-3d"); // takoj, ne šele po neuspelih prenosih
      await shrani(urls);
    }
    const u = await manjka(urls);
    gotovo = !u;
    koren.classList.toggle("brez-3d", !!u && !(await seNalozi(u)));
  };
  let vrsta = Promise.resolve();
  const zazeni = () => (vrsta = vrsta.then(uredi).catch(() => {}));
  addEventListener("evklid:theme", zazeni);
  addEventListener("online", zazeni);
  return zazeni();
};
