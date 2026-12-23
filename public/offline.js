// Vaje brez povezave (lahki način).
// Ko je povezava, odjemalec enkrat na dan prenese paket nalog za trenutno učno pot
// (naloge z rešitvami, ~30 KB stisnjeno). Brez povezave vadnica jemlje naloge iz paketa
// in jih preverja v brskalniku (isti check.js kot strežnik). Odgovori čakajo v vrsti in
// se ob ponovni povezavi pošljejo strežniku, ki vsako nalogo iz semena ustvari znova,
// odgovor preveri še enkrat in podeli XP.

// Preverjanje (check.js) in razčlenjevalnik izrazov za cel zapis (»5√7« pri iskanem b) nista del prvega izrisa Učne poti
// (~30 KB stisnjeno): app.js ju naloži po njem (zasloniPozneje), da ju service worker shrani za delo brez povezave.
// Klic iz paketa pred tem ju počaka (offlineApi vrne obljubo). Brez razčlenjevalnika preverjanje dela kot prej.
let checkAnswer = null;
let offlineTask = null; // enote pri nalogi iz paketa (public/enote-izbira.js), skupaj s check.js
let MATH = null;
let preverjanje = null;
export const pripraviPreverjanje = () =>
  (preverjanje ||= Promise.all([import("/practice/check.js"), import("./graph/math.js").catch(() => null), import("./enote-izbira.js")]).then(
    ([c, m, e]) => {
      checkAnswer = c.checkAnswer;
      MATH = m;
      offlineTask = e.offlineTask;
    },
    (err) => {
      preverjanje = null; // brez povezave in brez kopije: naslednji klic poskusi znova
      throw err;
    },
  ));

// Enako kot hintSteps v server/practice/index.js: podatki → formula → namig.
function hintSteps(t) {
  const steps = [];
  const given = t.data?.given?.filter(Boolean) || [];
  if (given.length) steps.push({ kind: "data", given, find: t.data?.find?.filter(Boolean) || [] });
  const formula = t.formula ? [].concat(t.formula).filter(Boolean) : [];
  if (formula.length) steps.push({ kind: "formula", formula });
  if (t.hint) steps.push({ kind: "hint", text: t.hint });
  return steps;
}

const PACK = (sid) => `evklid.offline.pack.${sid}`;
const QUEUE = (sid) => `evklid.offline.queue.${sid}`;
// Strežnik je v zadnjih 24 urah že izdal največ paketov (429, drseče okno): 6 ur ne sprašujemo znova.
const LIMIT = (sid) => `evklid.offline.limit.${sid}`;
const LIMIT_MS = 6 * 3600e3;
const DAY = 86400000;
// Paket iz različice pred PR 786 ima pri nalogi z enoto le »unit« (brez hasUnit in units): naloga bi skrila
// enote, preverjanje pa bi enoto zahtevalo. Tak paket je zastarel (osveži ga, ko je povezava).
export const isStalePack = (pack) =>
  Object.values(pack?.tasks || {}).some((list) => Array.isArray(list) && list.some((x) => x?.task && x.task.hasUnit === undefined && !!(x.task.unit || x.answer?.unit)));

const read = (key, fallback) => {
  try {
    return JSON.parse(localStorage.getItem(key)) ?? fallback;
  } catch {
    return fallback;
  }
};
// Poln pomnilnik naprave: posnetek zadnjega zaslona (do ~0,5 MB, public/posnetek.js) je najmanj pomemben, zato ga
// najprej pobrišemo in poskusimo znova (vrsta neposlanih odgovorov in paketi vaj imajo prednost; pregled #560 A5).
const SHOT = "evklid.zadnji-posnetek";
const write = (key, value) => {
  let s;
  try {
    s = JSON.stringify(value);
    localStorage.setItem(key, s);
    return true;
  } catch {}
  try {
    if (s === undefined || localStorage.getItem(SHOT) == null) return false;
    localStorage.removeItem(SHOT);
    localStorage.setItem(key, s);
    return true;
  } catch {
    return false;
  }
};

export const getPack = (sid) => read(PACK(sid), null);
export const pendingCount = (sid) => read(QUEUE(sid), []).length;
export const packTaskCount = (sid) => Object.values(getPack(sid)?.tasks || {}).reduce((n, list) => n + list.length, 0);

// Napaka omrežja (fetch ni uspel ali service worker javi, da ni povezave).
export class OfflineError extends Error {
  constructor() {
    super("offline");
    this.offline = true;
  }
}

// AUDIT-229: ob menjavi poti med prenosom se prenosa za isti profil prekrivata. Shrani se le odgovor za pot, ki jo profil
// zadnjo zahteva (tudi če je bila takrat že v svežem paketu); pozni odgovor za prejšnjo pot ne prepiše paketa. Starejši
// odgovor za to pot se shrani (bolje kot paket druge poti), razen če je že shranjen odgovor novejše zahteve iste poti.
// Izbris profila in odjava pozabita profil: pozni odgovor ne zapiše ničesar.
const packWant = new Map(); // profil → zadnja zahtevana pot
const packSaved = new Map(); // profil → { path, n } zadnji shranjeni odgovor
let packN = 0, packFloor = 0; // odjava: zahteve do packFloor ne zapišejo ničesar
const packWipe = new Map(); // profil → zadnja zahteva pred izbrisom profila
const pozno = (id, n) => n <= Math.max(packFloor, packWipe.get(id) || 0);

// Prenese nov paket, če je stari starejši od dneva ali za drugo pot.
export async function refreshPack(api, sid, pathKey, { force = false } = {}) {
  const id = String(sid);
  const n = ++packN;
  packWant.set(id, pathKey);
  if (!navigator.onLine) return getPack(sid);
  const old = getPack(sid);
  // Paket iz različice pred PR 786 (enota brez hasUnit) je zastarel tudi, če je mlajši od dneva.
  if (!force && old && old.path === pathKey && Date.now() - Date.parse(old.created) < DAY && !isStalePack(old)) return old;
  const limitAt = Number(read(LIMIT(sid), 0)) || 0;
  if (limitAt && Date.now() - limitAt < LIMIT_MS && Date.now() >= limitAt) return old;
  try {
    const pack = await api(`/api/students/${sid}/offline-pack?path=${encodeURIComponent(pathKey)}`);
    const last = packSaved.get(id);
    if (pozno(id, n) || packWant.get(id) !== pathKey || (last?.path === pathKey && last.n > n)) return getPack(sid);
    // Če ni prostora (zasebno okno, poln pomnilnik), paket preprosto ni na voljo.
    if (!write(PACK(sid), pack)) return old;
    packSaved.set(id, { path: pathKey, n });
    return pack;
  } catch (err) {
    if (err?.status === 429 && packWant.has(id) && !pozno(id, n)) write(LIMIT(sid), Date.now());
    return old;
  }
}

// Pošlje odgovore iz vrste. Vrne { synced, correct, xp } ali null, če ni česa poslati.
export async function syncOffline(api, sid) {
  const queue = read(QUEUE(sid), []);
  if (!queue.length || !navigator.onLine) return null;
  const out = await api(`/api/students/${sid}/offline-sync`, { method: "POST", body: { results: queue } });
  // Odstranimo samo poslane (med pošiljanjem so lahko prišli novi).
  const rest = read(QUEUE(sid), []).slice(queue.length);
  write(QUEUE(sid), rest);
  return out;
}

// Odgovor API iz paketa za klice, ki jih vadnica potrebuje. Vrne undefined, če klica ne zna.
let lastTask = null;
export function offlineApi(sid, url, opts = {}) {
  const pack = getPack(sid);
  if (!pack) return undefined;
  const u = new URL(url, location.origin);
  const p = u.pathname;
  // Naloga ali odgovor iz paketa potrebuje check.js: če še ni naložen, počakamo nanj (app.js fromPack počaka obljubo;
  // undefined ali neuspel uvoz tam postane prevedeno sporočilo brez povezave).
  if (!checkAnswer && (p === `/api/students/${sid}/practice/next` || /^\/api\/students\/\d+\/tasks\/off-[^/]+\/answer$/.test(p))) {
    return pripraviPreverjanje().then(() => offlineApi(sid, url, opts));
  }
  const body = typeof opts.body === "string" ? JSON.parse(opts.body || "{}") : opts.body || {};

  if (p === "/api/topic") {
    const t = pack.topics[u.searchParams.get("id")];
    return t ? { ...t, explanation: null, offline: true } : undefined;
  }
  if (p === `/api/students/${sid}/path`) {
    const key = u.searchParams.get("key");
    return !key || key === pack.path ? { ...pack.view, defaultKey: pack.path, offline: true } : undefined;
  }
  if (p === `/api/students/${sid}/practice/next`) {
    const list = pack.tasks[body.topic_id];
    if (!list?.length) return undefined;
    // Po vrsti, da se naloge ne ponavljajo; ko zmanjka, gremo v krog (ista naloga nikoli dvakrat zapored).
    const done = new Set(read(QUEUE(sid), []).map((r) => `${r.topic_id}:${r.seed}`));
    const item = list.find((x) => !done.has(`${body.topic_id}:${x.seed}`)) || list[(list.findIndex((x) => x.seed === lastTask?.seed) + 1) % list.length];
    lastTask = { ...item, topic_id: body.topic_id, attempts: 0, id: `off-${item.seed}` };
    return { task: { id: lastTask.id, mode: "practice", ...offlineTask(item.task, item.answer, checkAnswer) }, state: { level: item.level, streak: 0 }, offline: true };
  }
  const m = /^\/api\/students\/\d+\/tasks\/(off-[^/]+)\/(answer|help|skip|read|hint)$/.exec(p);
  if (m && lastTask?.id === decodeURIComponent(m[1])) {
    if (m[2] === "hint") {
      const steps = hintSteps({ ...lastTask.task, hint: lastTask.hint });
      return { steps: steps.slice(0, Math.max(1, Number(body.step) || 1)), total: steps.length, offline: true };
    }
    if (m[2] !== "answer") throw new OfflineError();
    const res = checkAnswer(lastTask.answer, body.answer, { convert: true, text: lastTask.task?.text, find: lastTask.task?.data?.find, math: MATH });
    const out = { kind: res.kind, message: res.message || null, ...(res.code ? { code: res.code, params: res.params || {} } : {}), offline: true };
    if (["format", "unit", "simplify"].includes(res.kind)) return { ...out, retry: true };
    lastTask.attempts += 1;
    // V vrsto gre samo prvi odgovor (tako kot prvi poskus na strežniku).
    if (lastTask.attempts === 1) {
      const queue = read(QUEUE(sid), []);
      queue.push({ topic_id: lastTask.topic_id, level: lastTask.level, seed: lastTask.seed, answer: String(body.answer ?? ""), at: new Date().toISOString() });
      write(QUEUE(sid), queue);
    }
    if (res.kind === "correct") return { ...out, correct: true, solution: lastTask.solution };
    return { ...out, correct: false, hint: lastTask.hint, ...(res.mistake ? { mistake: res.mistake } : {}), ...(lastTask.attempts >= 3 ? { solution: lastTask.solution, final: true, ...(lastTask.answer?.type === "choice" && { correctIndex: lastTask.answer.index }) } : {}) };
  }
  return undefined;
}

// ---------- zasebnost (P7) ----------
// Service worker osebnih odgovorov API ne shranjuje več. Da se aplikacija odpre tudi brez povezave, si stran
// zapomni seznam profilov (id, ime, nastavitve, zaklep) tega računa in očiščene nastavitve aplikacije
// (/api/config brez skrbniških zastavic). Ob odjavi, koncu seje, izbrisu ali menjavi računa se osebni
// podatki na napravi pobrišejo (PRIVATE_KEYS); nastavitve videza (jezik, tema, enote …) ostanejo.
const STUDENTS = "evklid.offline.students";
const OWNER = "evklid.offline.owner";
const CONFIG = "evklid.config";
// Osebni podatki na napravi: paketi vaj, vrsta odgovorov, seznam profilov, lastnik naprave in zadnje znano stanje
// prvega preizkusa znanja člana pilota (offline.; offline.pilot: kartica na Učni poti, public/app.js pilotCard),
// zgodovina skenerja (scan.), zapis postopka (work.), kalkulatorja (graph., sci.), ogledani cilji (goalSeen.),
// opomniki urnika (schedule…), točke na lastnih polah (ours.), pozdrav ob novem letniku (levelup.),
// zadnji zaslon s temo ali lekcijo profila (zadnji-zaslon) in njegov posnetek (zadnji-posnetek, public/zacetek.js),
// meritve v laboratoriju (lab.meritve.<profil>.<poskus>, public/sim/lab.js → shramba) in najboljši rezultati
// maturitetnega poskusa (lab.matura.<profil>, public/sim/lab-matura.js).
const PRIVATE_KEYS = /^evklid\.(offline\.|scan\.|work\.|graph\.|sci\.|goalSeen\.|nastavitve\.|schedule|ours\.|levelup\.|lab\.meritve\.|lab\.matura\.|zadnji-zaslon$|zadnji-posnetek$)/;
// Posamezni ključi: učiteljev ključ razreda (dostop do razreda!), ime otroka iz povabila, darilna in
// priporočilna koda iz povezave, koda vabila v pilot (public/vabilo.js), izbrani profil.
const LINK_KEYS = new Set(["evklid_invite_name", "evklid_koda", "evklid_ref", "evklid.vabilo"]);
const PRIVATE_EXACT = new Set(["teacherClasses", "studentId", ...LINK_KEYS]);
export const isPrivateKey = (k) => typeof k === "string" && (PRIVATE_KEYS.test(k) || PRIVATE_EXACT.has(k));

export function saveStudents(list) {
  if (!Array.isArray(list)) return;
  write(STUDENTS, list.map((s) => (s.locked ? { id: s.id, name: s.name, locked: true } : { id: s.id, name: s.name, settings: s.settings })));
}

// Nastavitve aplikacije za zagon brez povezave: samo javni del (brez skrbniških zastavic).
export function saveConfig(cfg) {
  if (!cfg || typeof cfg !== "object") return;
  const { enums, defaults, mock, chat_off, test_notice, daily_questions, model, model_deep } = cfg;
  const feedback = cfg.feedback ? { prompt: !!cfg.feedback.prompt, ai: !!cfg.feedback.ai, admin: false } : undefined;
  write(CONFIG, { enums, defaults, mock, chat_off, test_notice, daily_questions, model, model_deep, feedback, admin: false });
}

// Odgovor brez povezave za zagon: nastavitve, seznam profilov in prazen seznam pogovorov (pogovori niso shranjeni).
export function offlineBootApi(url, opts = {}) {
  if ((opts.method || "GET").toUpperCase() !== "GET") return undefined;
  const p = new URL(url, location.origin).pathname;
  if (p === "/api/config") return read(CONFIG, undefined);
  if (p === "/api/students") return read(STUDENTS, undefined);
  if (/^\/api\/students\/\d+\/conversations$/.test(p)) return [];
  return undefined;
}

// Podatki, ki so samo na tej napravi (za izvoz vseh podatkov), samo za profile tega računa (ids):
// zgodovina skenerja, neposlani odgovori, kalkulatorja, zapisi postopka pri nalogah in meritve v laboratoriju.
export function deviceData(ids = []) {
  const own = new Set(ids.map(String));
  const out = { scanner_history: {}, offline_answers: {}, calculator: {}, task_work: {}, lab_measurements: {}, lab_matura: {} };
  try {
    for (let i = 0; i < localStorage.length; i++) {
      const k = localStorage.key(i);
      const m = /^evklid\.(scan|offline\.queue|graph|sci)\.(.+)$/.exec(k);
      if (m && own.has(m[2])) {
        const box = { scan: "scanner_history", "offline.queue": "offline_answers" }[m[1]];
        if (box) out[box][m[2]] = read(k, []);
        else (out.calculator[m[2]] ||= {})[m[1]] = read(k, null);
      }
      // Zapis postopka je vezan na nalogo, ne na profil; po prijavi drugega računa se pobriše (checkOwner).
      const w = /^evklid\.work\.(.+)$/.exec(k);
      if (w) out.task_work[w[1]] = localStorage.getItem(k);
      // Meritve v laboratoriju: evklid.lab.meritve.<profil>.<poskus> (public/sim/lab.js → shramba).
      const l = /^evklid\.lab\.meritve\.([^.]+)\.(.+)$/.exec(k);
      if (l && own.has(l[1])) (out.lab_measurements[l[1]] ||= {})[l[2]] = read(k, null);
      // Najboljši rezultati maturitetnega poskusa: evklid.lab.matura.<profil> (public/sim/lab-matura.js).
      const mt = /^evklid\.lab\.matura\.([^.]+)$/.exec(k);
      if (mt && own.has(mt[1])) out.lab_matura[mt[1]] = read(k, null);
    }
  } catch {}
  return out;
}

// Pobriše osebne podatke na napravi (PRIVATE_KEYS, PRIVATE_EXACT) in predpomnilnik API (service worker).
// Ob odjavi, koncu seje, izbrisu računa in prijavi v drug račun.
export async function clearPrivate() {
  // Stran, ki se zapira (odjava, 401), posnetka in zadnjega zaslona ne zapiše znova (pagehide; pregled #560 A2).
  try {
    globalThis.evklidZacetek?.pozabi?.();
  } catch {}
  packWant.clear(); // AUDIT-229: prenos paketa, ki še teče, po odjavi ne zapiše ničesar (tudi po ponovni prijavi)
  packFloor = packN;
  packSaved.clear();
  try {
    const keys = [];
    for (let i = 0; i < localStorage.length; i++) keys.push(localStorage.key(i));
    for (const k of keys) if (isPrivateKey(k)) localStorage.removeItem(k);
  } catch {}
  dropDrafts(/^evklid\.((osnutek|odgovor)\.|registracija$)/); // osnutki v tem zavihku (app.js, vadnica.js, racun-ux.js)
  // Zvezek (public/zvezek/shramba.js): strani, ki še čakajo na strežnik.
  try {
    globalThis.indexedDB?.deleteDatabase("evklid-zvezek");
  } catch {}
  try {
    navigator.serviceWorker?.controller?.postMessage({ type: "clear-private" });
  } catch {}
  try {
    if (typeof caches !== "undefined") {
      const names = await caches.keys();
      await Promise.all(names.filter((n) => /-api(-|$)/.test(n)).map((n) => caches.delete(n)));
    }
  } catch {}
}

// Osnutki (vprašanje inštruktorju po pogovoru, odgovor naloge po nalogi) so v sessionStorage zavihka:
// »evklid.osnutek.<profil>.<pogovor>«, »evklid.odgovor.<profil>.<naloga>«. Odjava in izbris profila ju pobrišeta.
function dropDrafts(re) {
  try {
    const keys = [];
    for (let i = 0; i < sessionStorage.length; i++) keys.push(sessionStorage.key(i));
    for (const k of keys) if (re.test(k)) sessionStorage.removeItem(k);
  } catch {}
}

// Izbris enega profila: pobrišejo se njegovi podatki na napravi (paket, vrsta, skener, kalkulator, cilji, meritve v laboratoriju …).
export function clearProfile(sid) {
  const id = String(sid);
  packWant.delete(id); // AUDIT-229: prenos paketa, ki še teče, ne zapiše paketa izbrisanega profila
  packWipe.set(id, packN);
  packSaved.delete(id);
  const own = new RegExp(`^evklid\\.(offline\\.pack|offline\\.queue|offline\\.limit|scan|graph|sci|goalSeen|nastavitve|lab\\.matura)\\.${id}$|^evklid\\.(ours|levelup|lab\\.meritve)\\.${id}\\.`);
  try {
    const keys = [];
    for (let i = 0; i < localStorage.length; i++) keys.push(localStorage.key(i));
    for (const k of keys) if (own.test(k)) localStorage.removeItem(k);
    const list = read(STUDENTS, null);
    if (Array.isArray(list)) write(STUDENTS, list.filter((s) => String(s.id) !== id));
    // Zadnji zaslon in njegov posnetek (public/zacetek.js), če sta od tega profila.
    for (const k of ["evklid.zadnji-zaslon", "evklid.zadnji-posnetek"]) if (String(read(k, null)?.s) === id) localStorage.removeItem(k);
  } catch {}
  dropDrafts(new RegExp(`^evklid\\.(osnutek|odgovor)\\.${id}\\.`));
  pozabiZvezekProfila(id);
}
// Zvezek (public/zvezek/shramba.js): strani profila, ki še čakajo na strežnik (ključi »<profil>:<zvezek>:<stran>«).
// Baze, ki je ni, ne ustvarimo (nadgradnjo prekinemo).
function pozabiZvezekProfila(id) {
  try {
    const r = indexedDB.open("evklid-zvezek");
    r.onupgradeneeded = () => r.transaction.abort();
    r.onerror = (e) => e.preventDefault?.();
    r.onsuccess = () => {
      const db = r.result;
      try {
        const tr = db.transaction("vrsta", "readwrite");
        tr.objectStore("vrsta").delete(IDBKeyRange.bound(`${id}:`, `${id}:\uffff`));
        tr.oncomplete = tr.onerror = tr.onabort = () => db.close();
      } catch {
        db.close();
      }
    };
  } catch {}
}

// Število strani zvezka, ki čakajo na strežnik (vseh profilov; odjava, public/account.js). Baze, ki je ni, ne ustvarimo.
function zvezekNaNapravi() {
  return new Promise((ok) => {
    try {
      const r = indexedDB.open("evklid-zvezek");
      r.onupgradeneeded = () => r.transaction.abort();
      r.onerror = (e) => (e.preventDefault?.(), ok(0));
      r.onsuccess = () => {
        const db = r.result;
        try {
          const q = db.transaction("vrsta").objectStore("vrsta").count();
          q.onsuccess = () => (db.close(), ok(q.result));
          q.onerror = () => (db.close(), ok(0));
        } catch {
          db.close();
          ok(0);
        }
      };
    } catch {
      ok(0);
    }
  });
}

// Pred odjavo (public/account.js, AUDIT-179): strani zvezka, ki čakajo na strežnik, gredo nanj, saj jih clearPrivate
// izbriše. Zvezek, ki ni bil odprt: shramba se naloži le, če so strani na napravi. { ostale, mreza } kot
// posljiPredOdjavo (public/zvezek/shramba.js); ob napaki (shramba se ne naloži) štetje strani na napravi.
export async function zvezekPoslji() {
  try {
    let poslji = globalThis.evklidZvezekPredOdjavo;
    if (!poslji && (await zvezekNaNapravi())) {
      const uvoz = await Promise.race([import("./zvezek/shramba.js"), new Promise((ok) => setTimeout(ok, 4000))]);
      poslji = uvoz?.posljiPredOdjavo;
      if (!poslji) throw new Error("zvezek");
    }
    const r = poslji ? await poslji() : { ostale: 0, mreza: false };
    // Štetje shrambe je lahko prenizko (časovna meja, napaka branja): velja večje, ob razliki učenec potrdi.
    const n = await zvezekNaNapravi();
    return n > r.ostale ? { ostale: n, mreza: false } : r;
  } catch {
    return { ostale: await zvezekNaNapravi(), mreza: globalThis.navigator?.onLine === false };
  }
}

// Ali so na napravi osebni podatki (brez zapisa o lastniku).
function hasPrivate() {
  try {
    for (let i = 0; i < localStorage.length; i++) {
      const k = localStorage.key(i);
      // Ključi iz povezave (povabilo, koda) so od tega obiskovalca, ne od prejšnjega lastnika.
      if (k !== OWNER && !LINK_KEYS.has(k) && isPrivateKey(k)) return true;
    }
  } catch {}
  return false;
}

// Prijava v drug račun na isti napravi: podatki prejšnjega računa se pobrišejo. Neznan lastnik (prva prijava
// po namestitvi te različice) z osebnimi podatki na napravi šteje za tujega. Vrne true, če je bilo kaj pobrisano.
export async function checkOwner(parentId) {
  if (parentId == null) return false;
  const prev = read(OWNER, null);
  if (prev !== parentId && (prev !== null || hasPrivate())) {
    await clearPrivate();
    write(OWNER, parentId);
    return true;
  }
  write(OWNER, parentId);
  return false;
}

// Seja na tej napravi je končana (odjava drugje, iztek seje, odjava vseh drugih naprav): če je naprava imela
// lastnika, se njegovi podatki pobrišejo. Vrne true, če je bilo kaj pobrisano.
export async function endedSession() {
  if (read(OWNER, null) === null) return false;
  await clearPrivate();
  return true;
}
