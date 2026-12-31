// Service worker: aplikacija se odpre tudi brez povezave in ponovno ne prenaša knjižnic.
// - knjižnice in pisave (/vendor/): najprej iz predpomnilnika (se ne spreminjajo); brez kopije s strežnika, nikoli iz
//   predpomnilnika brskalnika (tam je lahko starejša različica knjižnice, cacheFirst),
// - vstopna stran (/ z ali brez poizvedbe, npr. /?pogled=chat, /?koda=): kopija iste različice takoj, omrežje jo preveri
//   v ozadju (stale-while-revalidate, entryPage); brez take kopije najprej omrežje s kratkim rokom (1 s), ob izpadu ali
//   počasni povezavi shranjena kopija (ena, pod »/«). Vsak odgovor strežnika pove
//   različico datotek (glava X-Evklid-App, server/app.js). Če je drugačna od APP tega service workerja, ta do
//   zamenjave ne postreže nobene shranjene kopije več (outdated): nova stran tako nikoli ne dobi starih modulov,
// - stran, ki ji je bila postrežena shranjena (starejša) vstopna stran, ker je omrežje zamujalo, pove svojo
//   različico (sporočilo »page-app«, public/app.js): leni moduli zanjo pridejo iz kopij iste različice, dokler se
//   ne osveži, nikoli iz druge različice kot njen app.js,
// - datoteke aplikacije (.js, .css, slike …): takoj iz predpomnilnika, če jih je shranila ista različica
//   aplikacije (APP spodaj, strežnik jo dopolni ob zagonu); sicer najprej omrežje. Tako se odprtje in vsak
//   zaslon odpreta brez čakanja na omrežje, nova različica pa pride takoj, ko jo strežnik objavi,
// - javni API (učbenik, teme, poti, formule …): najprej omrežje (vedno najnovejša različica), ob izpadu
//   ali zelo počasni povezavi zadnja shranjena kopija,
// - osebni API (profili, pogovori, napredek, račun, šola …) se nikoli ne shrani (P7, zasebnost na skupnih
//   računalnikih); vaje brez povezave imajo svoj paket (public/offline.js), ki se ob odjavi pobriše,
// - 3D modeli (/3d/modeli/*.glb?v=…): najprej iz svojega predpomnilnika (MODELS), ki ostane tudi ob novi
//   različici knjižnic; ?v= je zgoščena vrednost vsebine (server/orodja/tri-d.js), zato nov izvoz pride sam,
//   stara kopija iste datoteke pa se ob tem pobriše,
// - pošiljanje (POST …) gre vedno na strežnik; vaje brez povezave ureja public/offline.js,
// - naslov z žetonom ali kodo v poizvedbi (POLJA_ZETONA: /?reset=, /?gost=, /placaj.html?t= …) se nikoli ne shrani.
// Strežnik ime spodaj dopolni z različico knjižnic (server/jedro/razlicica.js): ob novi knjižnici se
// stari predpomnilnik pobriše. Nove datoteke aplikacije pridejo same: nova različica (APP) pomeni,
// da nobena shranjena kopija ni več »sveža«, zato gre vsaka najprej na omrežje in se shrani znova.
const VERSION = "evklid-v1";
// Različica datotek aplikacije (server/jedro/razlicica.js staticVersion: commit + prstni odtis mape public/).
// Prazna (npr. sw.js brez strežnika): datoteke aplikacije gredo kot prej najprej na omrežje.
const APP = "";
const APP_FILE = /\.(?:m?js|css|svg|png|jpe?g|webp|avif|gif|woff2?)$/i; // statične datoteke iz public/
const STAMP = "X-Evklid-App"; // glava v shranjeni kopiji: katera različica jo je shranila
const STATIC = `${VERSION}-static`;
// »-2« (27. 11. 2026): iPad je imel v predpomnilniku knjižnic star three.module.js (0.186) ob novem three.core.js
// (0.187) – »Indirectly exported binding name 'CubeUVReflectionMapping' is not found«. Novo ime ob aktivaciji pobriše
// tako zastrupljene kopije (activate spodaj); knjižnice se prenesejo enkrat znova.
const VENDOR = `${VERSION}-vendor-2`;
// Stara imena predpomnilnika knjižnic (brez številke ali z drugo številko), ki jih activate pobriše.
const OLD_VENDOR = /-vendor(-\d+)?$/;
// Samo javni odgovori API (enaki za vse uporabnike). Prej »-api« z vsemi odgovori: ob aktivaciji se pobriše.
const API = `${VERSION}-api-javni`;
const OLD_API = `${VERSION}-api`;
const MODELS = "evklid-3d-v1"; // nova številka samo ob spremembi oblike shranjenih modelov
const SHELL = ["/"];
const ENTRY = "/"; // ključ shranjene vstopne strani (tudi za /index.html in /?…)
// API, ki ga ne shranjujemo (prijava, plačila, osebni podatki računa). /api/mobile/web (vstop v splet iz
// aplikacije, server/mobile/web-session.js) gre mimo, da ostanejo glave aplikacije in brez povezave aplikacija
// pokaže svoj zaslon »Ni povezave« (sicer: 400 brez glav ali kopija »/« na tem naslovu).
const NO_CACHE = /^\/api\/(auth|billing|account|stripe|usage|mobile)/;
// Javni API brez osebnih podatkov: samo ti odgovori gredo v predpomnilnik (vse ostalo samo omrežje).
const PUBLIC_API = /^\/api\/(topic|lesson|paths|programs|references|formulas|textbook|exam-papers)(\/|$)/;
// Lekcija za učenca (osebna: test predznanja, paket) se ne shrani; ob ogledu shranimo javno kopijo iste lekcije
// (/api/lesson?id=, brez učenčevih polj), da se obiskana lekcija bere tudi brez povezave (public/textbook.js).
const STUDENT_LESSON = /^\/api\/students\/\d+\/lesson$/;
// Polja obrazcev z geslom ali osebnimi podatki: enako kot server/app.js POLJA_OBRAZCA (fetch spodaj).
const POLJA_OBRAZCA = /^(?:(?:current_|new_|profile_)?password|other_pw_.*|birth_(?:year|date)|parent_email)$/;
// Polja poizvedbe z žetonom ali kodo iz povezave: ponastavitev gesla (/?reset=), potrditev e-naslova (/?verify=,
// /api/auth/verify?token=), povabilo gosta (/?gost=), koda razreda ali vabila (?koda=), skupno geslo (/?geslo=,
// server/accounts/gate.js), plačilo staršev (/placaj.html?t=) in vrnitev s Stripa (&session_id=). Naslova s takim poljem ne shranimo
// (ne kot ključ ne kot Response.url): stran ga je ob počasnem omrežju poslala v »precache« (location.href, preden
// public/account.js počisti naslov), druge strani (/vabilo, /placaj.html) pa so se shranile pod polnim naslovom, in žeton
// je ostal v Cache Storage na napravi. Vstopna stran je shranjena pod ENTRY, zato se odpre kot prej.
// Enako kot server/app.js POLJA_ZETONA (tam: Cache-Control: no-store za take strani).
const POLJA_ZETONA = /^(?:reset|verify|gost|token|koda|geslo|t|session_id)$/;
const zZetonom = (u) => [...new URL(u.url || u, self.location.origin).searchParams.keys()].some((k) => POLJA_ZETONA.test(k));
// lang: lekcija v angleščini (»&lang=en«, public/i18n-osnova.js jezikVsebine) ima svojo kopijo.
async function storePublicLesson(id, lang) {
  const cache = await caches.open(API);
  const url = `${self.location.origin}/api/lesson?id=${encodeURIComponent(id)}${lang === "en" ? "&lang=en" : ""}`;
  if (await cache.match(url)) return;
  const res = await fetch(url, { credentials: "same-origin" });
  if (res.ok && !privateRes(res)) await cache.put(url, res);
}
// Odgovor, ki ga strežnik označi kot zaseben, se ne shrani (tudi na javni poti).
const privateRes = (res) => /no-store|private/i.test(res.headers.get("cache-control") || "");
// Vstopna stran (N-08b, j 26. 11. 2026 »Vse tri«, namesto pravila 10. 11. »čaka omrežje do 1 s«): shranjena kopija
// različice tega service workerja se odpre takoj, brez čakanja omrežja (entryPage). Omrežje jo preveri v ozadju
// (ENTRY_PREVERI ms po odprtju, da ne tekmuje z zagonom); če ima strežnik novo različico, se stran sama enkrat osveži
// s posnetkom zaslona (public/app.js reloadOnceFor, zacetek.js PRENOS). Brez take kopije (prvi obisk, druga različica,
// zastarelo) vstopna stran čaka omrežje največ 1 s (entry), nato shranjeno kopijo.
const TIMEOUT = { entry: 1000, static: 4000, api: 7000 };
const ENTRY_PREVERI = 3000;
// Rok preverjanja v ozadju: dokler teče, je service worker zaseden (e.waitUntil) in nov service worker ga čaka; brez roka
// bi ga zataknjena povezava (telefon med omrežji, tunel brez odgovora) zadržala za nedoločen čas.
const ENTRY_ROK = 15000;
// Strežnik je objavil novo različico datotek (vstopna stran z drugačno X-Evklid-App): stare kopije niso več sveže.
let outdated = false;
// Odprte strani in različica, ki jo izvajajo (clientId → APP strani; sporočilo »page-app«). Ob ponovnem zagonu
// service workerja se izgubi; strani ga pošljejo znova ob vsaki menjavi service workerja.
const pages = new Map();

self.addEventListener("install", (e) => {
  e.waitUntil(caches.open(STATIC).then((c) => Promise.all(SHELL.map((u) => fetch(u).then((res) => put(c, u, res))))).catch(() => null));
  self.skipWaiting();
});

self.addEventListener("activate", (e) => {
  e.waitUntil(
    caches
      .keys()
      .then((keys) => Promise.all(keys.filter((k) => (!k.startsWith(VERSION) && k !== MODELS) || k === OLD_API || (k !== VENDOR && OLD_VENDOR.test(k))).map((k) => caches.delete(k))))
      .then(dropTokens)
      // kopije drugih različic pobrišemo samo, ko ni odprte strani (stara stran še potrebuje svoje lene module)
      .then(() => self.clients.matchAll({ type: "window" }))
      .then((open) => (open.length ? null : pruneStatic()))
      .then(() => self.clients.claim())
      // Odprte strani izvedo različico novega service workerja; stara stran se osveži (public/app.js).
      .then(() => self.clients.matchAll({ type: "window" }))
      .then((list) => list.forEach((c) => c.postMessage({ type: "app-version", app: APP })))
      .catch(() => null),
  );
});

// Kopije pod naslovom z žetonom, ki jih je shranil starejši service worker (pred POLJA_ZETONA), pobrišemo ob aktivaciji.
async function dropTokens() {
  try {
    for (const n of await caches.keys()) {
      const c = await caches.open(n);
      for (const r of await c.keys()) if (zZetonom(r)) await c.delete(r);
    }
  } catch {}
}

// Odjava ali menjava računa (public/offline.js clearPrivate): pobriše vse predpomnilnike API.
self.addEventListener("message", (e) => {
  if (e.data?.type !== "clear-private") return;
  e.waitUntil(caches.keys().then((keys) => Promise.all(keys.filter((k) => /-api(-|$)/.test(k)).map((k) => caches.delete(k)))));
});

// Stran pove, katero različico izvaja (public/app.js ob zagonu in ob menjavi service workerja).
self.addEventListener("message", (e) => {
  if (e.data?.type !== "page-app" || typeof e.data.app !== "string" || !e.source?.id) return;
  pages.set(e.source.id, e.data.app);
  asking.get(e.source.id)?.();
});

// Stran ve, da strežnik že ima novo različico (public/app.js, pred osvežitvijo): pobriši stare kopije, da
// osvežitev ob počasnem omrežju ne dobi znova stare vstopne strani iz predpomnilnika. Odgovor: e.ports[0].
self.addEventListener("message", (e) => {
  if (e.data?.type !== "app-stale" || typeof e.data.app !== "string") return;
  const done = Promise.resolve(dropStale(e.data.app)).finally(() => e.ports?.[0]?.postMessage("ok"));
  e.waitUntil(done);
});

// Stran ob prvem obisku pošlje seznam že naloženih datotek (po kosih), da jih shranimo za brez povezave; »ok« ob koncu kosa.
self.addEventListener("message", (e) => {
  if (e.data?.type !== "precache" || !Array.isArray(e.data.urls)) return;
  const same = e.data.urls.filter((u) => {
    try {
      const url = new URL(u, self.location.origin);
      return url.origin === self.location.origin && !url.pathname.startsWith("/api/") && !zZetonom(url);
    } catch {
      return false;
    }
  });
  e.waitUntil(
    Promise.all(
      same.map(async (u) => {
        const statics = await caches.open(STATIC);
        const cache = new URL(u, self.location.origin).pathname.startsWith("/vendor/") ? await caches.open(VENDOR) : statics;
        const hit = await cache.match(u);
        if (hit && (cache !== statics || fresh(hit))) return;
        // Stran je datoteko pravkar prenesla: kopija iz predpomnilnika brskalnika (force-cache) brez ponovnega klica
        // strežnika. Prej je šel vsak naslov še enkrat na strežnik (ob prvem obisku ~190 zahtev; meritev 21. 11. 2026).
        // Različico pove shranjena glava X-Evklid-App (put, fresh); česar brskalnik nima, pride z omrežja kot prej.
        // Samo datoteke aplikacije: vstopno stran in drug HTML vedno preveri strežnik (stara kopija iz predpomnilnika
        // brskalnika bi lahko prepisala kopijo vstopne strani; pregled PR #919).
        // Knjižnice (/vendor/) pa nikoli iz predpomnilnika brskalnika: tam je lahko datoteka starejše različice knjižnice
        // (naslov je brez različice, max-age teden), ki bi ostala v VENDOR do naslednje nove knjižnice. Tako je iPad dobil
        // star three.module.js ob novem three.core.js (27. 11. 2026). »no-cache«: strežnik preveri (ETag, 304 brez telesa).
        const pot = new URL(u, self.location.origin).pathname;
        // Tudi 3D ikone: v brskalniku so dan (max-age) z glavo prejšnje različice, taka kopija bi bila takoj spet zavržena.
        const res = await fetch(u, cache !== statics || pot.startsWith("/ikone-3d/") ? { cache: "no-cache" } : APP_FILE.test(pot) ? { cache: "force-cache" } : undefined).catch(() => null);
        if (res?.ok) await put(cache, u, res);
      }),
    ).finally(() => e.ports?.[0]?.postMessage("ok")), // stran pošilja seznam po kosih (public/app.js predpomni)
  );
});

// Povezava do računalnika je prekinjena (ngrok ali Cloudflare javita, da strežnik ne teče):
// obravnavamo kot brez povezave, da se aplikacija odpre iz shranjene kopije.
// ERR_NGROK_6024 je samo opozorilna stran ngrok ob prvem obisku, ta ni izpad.
function tunnelDown(res) {
  const code = res.headers.get("ngrok-error-code");
  // JSON z napako je odgovor našega strežnika (deluje), ne napaka tunela.
  const ours = /json/i.test(res.headers.get("content-type") || "");
  return (code && code !== "ERR_NGROK_6024") || (!ours && [502, 504, 530].includes(res.status));
}

function withTimeout(promise, ms) {
  return new Promise((resolve, reject) => {
    const t = setTimeout(() => reject(new Error("timeout")), ms);
    promise.then(
      (v) => {
        clearTimeout(t);
        resolve(v);
      },
      (err) => {
        clearTimeout(t);
        reject(err);
      },
    );
  });
}

// Shranjena kopija datoteke aplikacije z oznako različice, ki jo je shranila (glava STAMP).
// Odgovor, ki je nastal s preusmeritvijo, shranimo kot nov odgovor (brskalnik sicer zavrne preusmerjen
// odgovor za navigacijo).
// Oznaka je različica, ki jo je poslal strežnik (glava X-Evklid-App na vsakem odgovoru), ne APP tega service
// workerja: datoteka nove različice nikoli ne dobi stare oznake (tudi ko se zastarel SW vmes znova zažene).
// Odgovor brez oznake strežnika (stari strežnik) dobi APP. Zasebnega odgovora (no-store) ne shranimo. Glavi
// stiskanja odstranimo, ker je telo že razpakirano (Safari bi sicer lahko zavrnil kopijo).
async function put(cache, req, res) {
  if (!res?.ok || privateRes(res)) return;
  const headers = new Headers(res.headers);
  headers.set(STAMP, res.headers.get(STAMP) || APP);
  headers.delete("content-encoding");
  headers.delete("content-length");
  await cache.put(req, new Response(await res.blob(), { status: res.status, statusText: res.statusText, headers }));
}
// Različica, ki jo izvaja stran, iz katere je zahteva (prazno: neznana, npr. stran brez oznake). Strani, ki je ta
// service worker ni naložil (odprta pred menjavo ali ponovnim zagonom service workerja), enkrat vprašamo
// (»which-app«, public/app.js odgovori s »page-app«), največ 400 ms; odgovor velja do konca strani.
const asking = new Map(); // clientId → razreši čakanje na odgovor
const asked = new Set();
async function pageApp(id) {
  if (!id || pages.has(id)) return (id && pages.get(id)) || "";
  if (!APP || asked.has(id)) return "";
  asked.add(id);
  try {
    // matchAll (ne clients.get, ki pri strani med nalaganjem čaka na konec navigacije)
    const c = (await self.clients.matchAll({ type: "window" })).find((x) => x.id === id);
    if (!c) return "";
    await new Promise((done) => {
      const t = setTimeout(done, 400);
      asking.set(id, () => (clearTimeout(t), done()));
      c.postMessage({ type: "which-app" });
    });
  } catch {}
  asking.delete(id);
  return pages.get(id) || "";
}
// Kopija je sveža za to stran: iste različice kot stran (stara stran iz predpomnilnika dobi svoje stare module),
// sicer iste različice kot ta service worker, dokler strežnik ne objavi nove. page: različica strani (pageApp).
function fresh(hit, page = "") {
  const stamp = hit?.headers.get(STAMP);
  if (!APP || !stamp) return false;
  if (page) return stamp === page;
  return !outdated && stamp === APP;
}
// Odgovor z omrežja: ali je strežnik že na drugi različici datotek? (ne kličemo registration.update(): brskalnik
// novi service worker poišče sam ob navigaciji, klic iz fetch pa ga je pustil čakati 20–30 s; pregled B2 P1-2)
function noteVersion(res) {
  const v = res.headers.get(STAMP);
  if (APP && v && v !== APP) outdated = true;
  return v;
}
// Pobriše kopije, ki jih ne izvaja nobena odprta stran in niso različice keep (ali APP). Brskalnik lahko service
// worker vmes ustavi in znova zažene (outdated se izgubi), zato stare kopije res pobrišemo.
async function pruneStatic(keep = APP) {
  try {
    // (ne clients.get: za stran, ki se šele nalaga, čaka na konec njene navigacije – zastoj, če jo čaka ta odgovor)
    const live = await self.clients.matchAll({ type: "window" });
    const open = new Set(live.map((c) => pages.get(c.id)).filter(Boolean));
    if (pages.size > 50) for (const id of pages.keys()) if (!live.some((c) => c.id === id)) pages.delete(id);
    const c = await caches.open(STATIC);
    for (const req of await c.keys()) {
      const stamp = (await c.match(req))?.headers.get(STAMP);
      if (stamp !== keep && !open.has(stamp)) await c.delete(req);
    }
  } catch {}
}
function dropStale(v) {
  if (!APP || !v || v === APP) return;
  outdated = true;
  return pruneStatic(v);
}

// Najprej omrežje; uspešen odgovor shranimo, ob napaki ali izteku časa vrnemo shranjenega.
// Shranjena kopija ob počasnem omrežju ali izpadu: samo različice, ki jo izvaja stran (oziroma APP, dokler strežnik
// ne objavi nove). Vstopne strani zastarel service worker ne postreže iz predpomnilnika (počaka omrežje).
function usable(hit, entry, page, cacheName, nav = false) {
  const stamp = hit.headers.get(STAMP);
  // strani strežnika (učbenik, /3d …) brez povezave: shranjena kopija je boljša kot nič (pregled A2, P3-8)
  if (cacheName !== STATIC || !APP || !stamp || (nav && !entry)) return true;
  if (entry) return !outdated;
  const want = page || (outdated ? "" : APP);
  return stamp === want;
}
// entry: vstopna stran (shranjena pod ENTRY, ne glede na poizvedbo); clientId: stran, ki je zahtevala datoteko;
// onPage(v): različica vstopne strani, ki je bila postrežena (z omrežja ali shranjena kopija).
async function networkFirst(req, cacheName, ms, { entry = false, page = "", onPage = null, key: fileKey = null } = {}) {
  const cache = await caches.open(cacheName);
  const key = entry ? ENTRY : fileKey || req;
  const net = fetch(req).then((res) => {
    if (tunnelDown(res)) throw new Error("tunnel down");
    const v = cacheName === STATIC ? noteVersion(res) : null;
    if (req.mode === "navigate") onPage?.(v || APP);
    // nova različica vstopne strani: najprej pobriše kopije, ki jih nobena odprta stran ne izvaja
    if (entry && APP && v && v !== APP) return Promise.resolve(dropStale(v)).then(() => (put(cache, key, res.clone()).catch(() => null), res));
    if (res.ok && res.type === "basic" && !privateRes(res) && !zZetonom(key)) (cacheName === STATIC ? put(cache, key, res.clone()) : cache.put(req, res.clone())).catch(() => null);
    return res;
  });
  try {
    return await withTimeout(net, ms);
  } catch {
    const hit = await cache.match(key);
    if (hit && usable(hit, entry, page, cacheName, req.mode === "navigate")) {
      if (req.mode === "navigate") onPage?.(hit.headers.get(STAMP) || APP);
      // Odgovor z omrežja, ki ga ne bomo uporabili, prekinemo: neprebrano telo bi service worker držalo »zasedenega«
      // in novi service worker bi čakal (waiting). Kopija za predpomnilnik (clone) se prebere neodvisno.
      net.then((r) => r?.body?.cancel?.().catch(() => null)).catch(() => null);
      return hit;
    }
    try {
      return await net; // počasna povezava brez kopije: vseeno počakamo na omrežje
    } catch {
      if (req.mode === "navigate") return (await caches.match(ENTRY)) || Response.error();
      return new Response(JSON.stringify({ error: "offline", offline: true }), {
        status: 503,
        headers: { "Content-Type": "application/json", "X-Offline": "1" },
      });
    }
  }
}

// Vstopna stran: kopija različice tega service workerja takoj (stale-while-revalidate, N-08b), sicer networkFirst.
// Preverjanje v ozadju (revalidateEntry) je zahteva brez navigacije, zato strežnik vrne javno stran (osebno stran z
// začetnimi podatki sestavi samo za navigacijo, server/jedro/zacetni-podatki.js); zasebna ali no-store bi se vseeno prekinila
// že ob glavah in ne bi bila shranjena. Javna z oznako te različice se shrani kot nova kopija; nova različica na
// strežniku (glava STAMP) pobriše stare kopije, prijava z geslom (401, server/accounts/gate.js) pobriše kopijo vstopne strani,
// da naslednje odprtje pokaže prijavo (sicer bi kopija vedno obšla prijavo in klici API bi vračali 401).
async function entryPage(req, onPage, waitUntil) {
  const cache = await caches.open(STATIC);
  const hit = APP && !outdated ? await cache.match(ENTRY) : null;
  if (!hit || hit.headers.get(STAMP) !== APP) return networkFirst(req, STATIC, TIMEOUT.entry, { entry: true, onPage });
  onPage(APP);
  // waitUntil po await: dovoljen, dokler je obljuba respondWith odprta (spec, Chromium, WebKit); če ga brskalnik vseeno
  // zavrne (InvalidStateError), preverjanje teče brez podaljšanja življenja, stran pa pride (sicer napaka navigacije).
  const later = revalidateEntry(cache);
  try {
    waitUntil(later);
  } catch {}
  return hit;
}
async function revalidateEntry(cache) {
  await new Promise((r) => setTimeout(r, ENTRY_PREVERI));
  const ctl = new AbortController();
  const rok = setTimeout(() => ctl.abort(), ENTRY_ROK);
  try {
    // redirect: "manual" kot pri navigaciji: stara povezava (tunel ngrok ali Cloudflare) strežnik preusmeri na lastno
    // domeno (server/app.js mountOldLinkRedirect). Sledenje bi preusmeritev na drug izvor končalo z napako (CORS) in
    // kopija bi ostala za vedno: aplikacija na stari povezavi bi se vedno odprla iz predpomnilnika, klici API (tudi
    // preusmerjeni) pa ne bi delali. Preusmeritev pomeni, da »/« tu ni več naša vstopna stran: kopijo pobrišemo, da
    // naslednje odprtje gre na omrežje in brskalnik sledi preusmeritvi.
    const res = await fetch(new URL(ENTRY, self.location.origin).href, { credentials: "same-origin", headers: { Accept: "text/html" }, redirect: "manual", signal: ctl.signal });
    if (res.type === "opaqueredirect") return cache.delete(ENTRY);
    if (tunnelDown(res)) return ctl.abort();
    const v = noteVersion(res);
    if (res.status === 401) {
      ctl.abort();
      return cache.delete(ENTRY);
    }
    if (v && v !== APP) {
      ctl.abort();
      return dropStale(v);
    }
    // Brez oznake strežnika (server/app.js jo da vsakemu odgovoru zunaj API) ni naša vstopna stran: npr. opozorilna stran
    // ngrok (ERR_NGROK_6024, status 200) ali stran posrednika. put bi ji dal oznako APP in odpirala bi se takoj.
    if (!res.ok || res.type !== "basic" || privateRes(res) || v !== APP) return ctl.abort();
    await put(cache, ENTRY, res);
  } catch {
  } finally {
    clearTimeout(rok);
  }
}

// Nov poskus uvoza po napaki (?r=, public/app.js, games/subjects/index.js) je ista datoteka: shranimo in iščemo jo
// brez r, da jo naslednji zagon brez povezave (uvoz brez ?r=) najde v predpomnilniku.
function appFileKey(req) {
  const u = new URL(req.url);
  if (!u.searchParams.has("r")) return req;
  u.searchParams.delete("r");
  return u.href;
}
// Datoteka aplikacije: kopija iste različice takoj (brez omrežja), sicer najprej omrežje.
async function appFile(req, clientId) {
  const cache = await caches.open(STATIC);
  const key = appFileKey(req);
  const hit = await cache.match(key);
  const page = hit ? await pageApp(clientId) : "";
  if (fresh(hit, page)) return hit;
  return networkFirst(req, STATIC, TIMEOUT.static, { page, key });
}

// Knjižnica brez kopije gre na strežnik mimo predpomnilnika brskalnika (»no-cache«, ETag): kopija iz predpomnilnika
// brskalnika je lahko starejša različica knjižnice (naslov brez različice), ki se ne ujema z ostalimi datotekami iste
// knjižnice (three.module.js + three.core.js, 27. 11. 2026), in bi v VENDOR ostala do naslednje nove knjižnice.
async function cacheFirst(req) {
  const cache = await caches.open(VENDOR);
  const hit = await cache.match(req);
  if (hit) return hit;
  const res = await (req.mode === "navigate" ? fetch(req) : fetch(req, { cache: "no-cache" }));
  if (res.ok && !zZetonom(req)) cache.put(req, res.clone()).catch(() => null);
  return res;
}

// 3D model: shranjena kopija s pravo različico (?v=), sicer prenos; ob uspehu pobrišemo starejše različice.
async function modelFirst(req) {
  const cache = await caches.open(MODELS);
  const hit = await cache.match(req);
  if (hit) return hit;
  const res = await fetch(req);
  if (res.ok && res.type === "basic" && new URL(req.url).searchParams.has("v") && !zZetonom(req)) {
    const path = new URL(req.url).pathname;
    const keep = res.clone();
    (async () => {
      // telo je že razpakirano (brotli s strežnika): glavi stiskanja odstranimo kot v put() (Safari bi kopijo zavrnil)
      const headers = new Headers(keep.headers);
      headers.delete("content-encoding");
      headers.delete("content-length");
      const kopija = new Response(await keep.blob(), { status: keep.status, statusText: keep.statusText, headers });
      for (const old of await cache.keys()) if (new URL(old.url).pathname === path) await cache.delete(old);
      await cache.put(req, kopija);
    })().catch(() => null);
  }
  return res;
}

self.addEventListener("fetch", (e) => {
  const req = e.request;
  if (req.method !== "GET") return;
  const url = new URL(req.url);
  if (url.origin !== self.location.origin) return;
  // Navigacija s polji obrazcev računa (seznam kot server/app.js POLJA_OBRAZCA): na isto pot brez poizvedbe, preden jo
  // obdela kar koli spodaj.
  if (req.mode === "navigate" && !url.pathname.startsWith("/api/") && [...url.searchParams.keys()].some((k) => POLJA_OBRAZCA.test(k))) {
    e.respondWith(Response.redirect(url.origin + url.pathname, 303));
    return;
  }
  if (url.pathname === "/sw.js" || url.pathname.startsWith("/healthz")) return;
  // Vnaprej izdelan PDF učbenika (server/vsebina/ucbenik-pdf.js): velik prenos z delnimi zahtevki (Range), ki ga brskalnik
  // opravi sam (predpomnilnik HTTP z ETag); kopija v predpomnilniku aplikacije bi le podvojila prostor.
  if (url.pathname.startsWith("/ucbenik-pdf/")) return;
  if (url.pathname.startsWith("/api/")) {
    if (STUDENT_LESSON.test(url.pathname) && url.searchParams.get("id")) {
      e.waitUntil(storePublicLesson(url.searchParams.get("id"), url.searchParams.get("lang")).catch(() => null));
      return;
    }
    if (NO_CACHE.test(url.pathname) || !PUBLIC_API.test(url.pathname)) return;
    e.respondWith(networkFirst(req, API, TIMEOUT.api));
    return;
  }
  if (url.pathname.startsWith("/3d/modeli/") && url.pathname.endsWith(".glb")) {
    e.respondWith(modelFirst(req));
    return;
  }
  if (url.pathname.startsWith("/vendor/")) {
    e.respondWith(cacheFirst(req));
    return;
  }
  // Vstopna stran: vsaka navigacija na / ali /index.html, tudi s poizvedbo (bližnjice ikone /?pogled=, koda
  // razreda /?koda=, /?ref=, /?vir= …; pregled A2 P1-1). Takoj iz predpomnilnika samo statične datoteke
  // aplikacije; strani, ki jih sestavi strežnik (/sole, /ucbenik/…, /3d, /kalkulator.html, manifest), ostanejo
  // najprej omrežje, tudi te pa preverijo različico (noteVersion v networkFirst).
  // Povezava s skupnim geslom (/?geslo=, server/accounts/gate.js) ni vstopna stran: strežnik nastavi piškotek in geslo odstrani iz
  // naslova (shranjena stran bi ga pustila v naslovu, novo geslo pa ne bi prišlo do strežnika).
  const entry = (url.pathname === "/" || url.pathname === "/index.html") && (req.mode === "navigate" || !url.search) && !url.searchParams.has("geslo");
  // Zahteve nove strani dobijo kopije različice strani, ki jo je dobila (fresh): shranjena (starejša) stran svoje
  // stare module, nova stran nove. Zapis velja za novo stran (brskalnik lahko ob osvežitvi isti id uporabi znova).
  const id = req.mode === "navigate" ? e.resultingClientId || "" : "";
  let served = false;
  const onPage = (v) => {
    if (served || !id) return;
    served = true;
    asked.delete(id);
    if (v) pages.set(id, v);
    else pages.delete(id);
  };
  if (entry) {
    e.respondWith(entryPage(req, onPage, (p) => e.waitUntil(p)));
    return;
  }
  // Skice lekcij: slike.html je del istega paketa kot slog.css in skica.js, zato morajo biti iste različice.
  if ((APP_FILE.test(url.pathname) || /^\/skice-lekcij\/.*\.html$/.test(url.pathname)) && req.mode !== "navigate") {
    e.respondWith(appFile(req, e.clientId));
    return;
  }
  e.respondWith(networkFirst(req, STATIC, TIMEOUT.static, { onPage }));
});
