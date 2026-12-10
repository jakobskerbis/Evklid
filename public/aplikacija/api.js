// Klici API: api, apiCall, strežnik ob posodobitvi, predpomnjenje odgovorov.
// Del public/app.js (vstopni modul): samo deklaracije, brez kode, ki se izvede ob nalaganju; app.js jih uvozi in kliče.
import { apiWarm, state, lastInput } from "../app.js";
import { fetchThroughRestart as fetchRetry } from "../vmesnik/restart-retry.js";
import { offlineApi, offlineBootApi } from "../offline.js";
import { t } from "../i18n-osnova.js";
import { syncOfflineBanner } from "./nastavitve.js";

const $ = (sel) => document.querySelector(sel);
// Delo ob nedejavnosti glavne niti (priprava naslednjih zaslonov), da ne zakasni dotikov.
const whenIdle = (fn, timeout = 2000) => (window.requestIdleCallback ? requestIdleCallback((d) => fn(d), { timeout }) : setTimeout(fn, 200));
// Gradnja vnaprej (kalkulator, orodja) samo, ko se učenec ni dotaknil zaslona vsaj 0,8 s: dolga naloga ne zakasni tapa.
const whenQuiet = (fn) => whenIdle(() => (Date.now() - lastInput < 800 ? setTimeout(() => whenQuiet(fn), 400) : fn()));
// Brez povezave odgovori vadnica iz shranjenega paketa nalog (public/offline.js).
// Za zagon brez povezave še seznam profilov (osebni odgovori API niso v predpomnilniku, P7).
// Naloga ali odgovor iz paketa lahko čaka na check.js (offline.js pripraviPreverjanje vrne obljubo): če klica paket ne
// zna (undefined) ali se check.js ne naloži (brez povezave in brez kopije), klicatelj dobi isto prevedeno sporočilo
// brez povezave (offline: true) kot pri vsakem drugem klicu, nikoli undefined ali surove napake uvoza.
const fromPack = (url, opts, napaka) => {
  const v = (state.student ? offlineApi(state.student.id, url, opts) : undefined) ?? offlineBootApi(url, opts);
  if (!(v instanceof Promise)) return v;
  return v.then(
    (r) => (r === undefined ? Promise.reject(napaka()) : r),
    () => Promise.reject(napaka()),
  );
};
const brezPovezave = (msg) => () => Object.assign(new Error(msg()), { offline: true });
// Računalnik z Evklidom je ugasnjen ali okno ni odprto: ngrok ali Cloudflare vrneta
// svojo napako. Takrat delamo kot brez povezave (vaje iz shranjenega paketa).
// Napaka v JSON pride od našega strežnika (npr. 502, ko branje rokopisa ne uspe):
// strežnik dela, zato pokažemo njegovo sporočilo, ne »Ni povezave«.
function serverDown(res) {
  const code = res.headers.get("ngrok-error-code");
  const ours = /json/i.test(res.headers.get("content-type") || "");
  const down = !!(code && code !== "ERR_NGROK_6024") || (!ours && [502, 503, 504, 530].includes(res.status));
  if (down !== serverIsDown) {
    serverIsDown = !!down;
    setTimeout(() => syncOfflineBanner(), 0);
  }
  return down;
}
let serverIsDown = false;

// Med objavo nove različice: tiho ponovimo, pasica »Evklid se posodablja …« (public/vmesnik/restart-retry.js).
// Samo stran gostitelja 502/503/504 (Render med ponovnim zagonom); izpad tunela (ngrok, 530) gre takoj na vaje brez povezave.
const restarting = (res) => !res.headers.get("ngrok-error-code") && !/json/i.test(res.headers.get("content-type") || "") && [502, 503, 504].includes(res.status);
let serverUpdating = false;
function setUpdating(on) {
  if (on === serverUpdating) return;
  serverUpdating = on;
  setTimeout(() => syncOfflineBanner(), 0);
}
async function fetchThroughRestart(url, init) {
  try {
    return await fetchRetry(url, init, { busy: (r) => (restarting(r) && (setUpdating(true), true)) });
  } finally {
    setUpdating(false);
  }
}

// Napaka strežnika v jeziku vmesnika: code je ključ i18n (npr. »block.daily« iz server/poraba/usage.js blockInfo),
// error je slovensko besedilo strežnika (rezerva, če ključa ni). Samo imenski prostori, ki jih strežnik
// pošilja kot kode napak (usage.js block.*, gradiva.js gr.*, kviz.js kv.*/comp.*, progress.js chk.*), da
// drugačna koda (npr. iz drugega vira) ne pokaže nepovezanega besedila.
const ERROR_CODE = /^(block|gr|kv|comp|chk)\.[A-Za-z]+$/;
// hint: neobvezen drugi ključ (npr. »block.hintGuest«), ki ga dodamo za razlogom, kako do več vprašanj.
const serverError = (err, status) => {
  const own = typeof err?.code === "string" && ERROR_CODE.test(err.code) ? t(err.code, err.params || {}) : null;
  if (!own || own === err.code) return err?.error || t("common.error", { status });
  const hint = typeof err.hint === "string" && ERROR_CODE.test(err.hint) ? t(err.hint) : "";
  return hint && hint !== err.hint ? `${own} ${hint}` : own;
};

// Obljuba, ki jo konec zagona počaka kot klic pogleda (finishStart), npr. klic brez api().
const sledi = (p) => {
  const id = ++apiSeq;
  apiOpen.add(id);
  Promise.resolve(p).finally(() => apiOpen.delete(id)).catch(() => {});
};
// Klic v ozadju (api(url, { ozadje: true })): prenos, ki ga pogled ne prikaže (paket za vaje brez povezave).
const apiOzadje = (url, opts = {}) => api(url, { ...opts, ozadje: true });
// Klici v teku (zaporedna številka): konec zagona počaka, da se prvi pogled napolni, preden zamenja posnetek
// zadnjega zaslona (finishStart).
let apiSeq = 0;
const apiOpen = new Set();
// Isti GET, ki je že v teku (ob zagonu ga zahteva več delov strani hkrati: Učna pot, predlogi v klepetu, urnik …),
// gre na strežnik enkrat. Vsak klic, tudi prvi, dobi svojo kopijo odgovora (structuredClone), zato nobeden ne
// spremeni odgovora drugemu. Zahteva, ki ni GET, pozabi vse GET v teku: GET po njej gre znova na strežnik in
// prebere novo stanje (GET, ki je že v teku, se ne prekine; ostane le zunaj seznama za združevanje).
const apiInFlight = new Map();
const kopija = (v) => (v && typeof v === "object" ? structuredClone(v) : v);
// Vnaprej prenesen GET (kliki.js topli: ob dotiku, v mirovanju ali hkrati z modulom zaslona, ki ga še ni): prvi enak
// klic ga prevzame, če je za istega učenca, mlajši od 60 s in vmes ni bilo nobene spremembe. apiGen šteje spremembe
// (klic, ki ni GET, ob začetku in koncu; sporočilo inštruktorju): vsaka pobriše vse vnaprej prenesene odgovore.
let apiGen = 0;
const sprememba = () => {
  apiWarm.clear();
  apiGen++;
};
const api = (url, opts = {}) => {
  const get = !opts.method && !opts.body && !opts.headers && !opts.signal;
  if (!get) apiInFlight.clear();
  // ohrani: klic, ki ne spremeni ničesar, kar je shranjeno (naloga vadnice vnaprej, prefetchPractice).
  if (!get && !opts.ohrani) sprememba();
  const w = get && apiWarm.take(url);
  if (w) return w.catch(() => api(url));
  if (get && apiInFlight.has(url)) return apiInFlight.get(url).then(kopija);
  const p = (async () => {
    const id = ++apiSeq;
    if (!opts.ozadje) apiOpen.add(id); // klic v ozadju (paket za vaje brez povezave) ne zadrži konca zagona
    try {
      return await apiCall(url, opts);
    } finally {
      apiOpen.delete(id);
    }
  })();
  if (!get) {
    if (!opts.ohrani) p.finally(sprememba).catch(() => {});
    return p;
  }
  apiInFlight.set(url, p);
  const pobrisi = () => apiInFlight.get(url) === p && apiInFlight.delete(url);
  p.then(pobrisi, pobrisi);
  return p.then(kopija);
};
const apiCall = async (url, opts = {}) => {
  // Klic, ki ga je zagon že začel v <head> (public/zacetek.js): enkrat, samo uspešen odgovor; sicer običajna pot.
  if (!opts.method && !opts.body) {
    const early = await window.evklidZacetek?.vnaprej?.(url);
    if (early != null) return early;
  }
  if (/\/tasks\/off-/.test(url)) {
    const napaka = brezPovezave(() => t("off.noConnection"));
    const local = fromPack(url, opts, napaka);
    if (local !== undefined) return local;
    throw napaka();
  }
  const { ozadje, ohrani, ...init } = opts;
  const res = await fetchThroughRestart(url, {
    ...init,
    headers: { "Content-Type": "application/json", ...(opts.headers || {}) },
    body: opts.body && typeof opts.body !== "string" ? JSON.stringify(opts.body) : opts.body,
  });
  if (!res || (res.status === 503 && res.headers.get("X-Offline")) || serverDown(res)) {
    // Gostitelj odgovori, naš strežnik pa ne (npr. med objavo nove različice): ne pišemo »Ni povezave z internetom«.
    // offline: sporočilo je že prevedeno in pove, ali manjka povezava ali odgovor strežnika (npr. 502 med objavo).
    // Brez odgovora ob delujočem internetu (navigator.onLine) ne dela Evklid, ne učenčeva povezava (UX maturanta 11).
    const napaka = brezPovezave(() => (navigator.onLine === false ? t("off.noConnection") : t("off.serverBusy")));
    const local = fromPack(url, opts, napaka);
    if (local !== undefined) return local;
    throw napaka();
  }
  if (!res.ok) {
    const err = await res.json().catch(() => ({}));
    // status: strežnik je odgovoril (napaka ni v povezavi); body: dodatni podatki (npr. unavailable).
    throw Object.assign(new Error(serverError(err, res.status)), { status: res.status, body: err });
  }
  return res.json();
};

export { $, whenIdle, whenQuiet, serverDown, serverIsDown, serverUpdating, fetchThroughRestart, serverError, sledi, apiOzadje, apiSeq, apiOpen, kopija, apiGen, sprememba, api };
