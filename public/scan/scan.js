// Zaslon »Skeniraj«: fotografija naloge → prepis (uredljiv) → rešitev po korakih.
// - kamera z okvirjem (telefon) ali slika iz galerije / odložišča z izrezom; vpis s tipkami deluje vedno
// - rešitev: lasten reševalnik (solvecore.js, brez AI, deluje brez povezave); težje naloge reši AI na strežniku,
//   ki rešitev preveri (verify.js). Vsak korak ima »Zakaj?« in »Vprašaj Evklida«, več metod, graf, številsko premico.
import { icon, hydrateIcons } from "../icons.js";
import { t } from "../i18n.js";
import { jeOs } from "../stopnja.js";
import { analyze, prep, tex as exprTex, parseTask, izvorOznak, oznakaGrafa } from "./solvecore.js";
import { solve } from "./resi.js"; // solvecore.solve in dodatne poti brez AI (korenske, absolutne, eksponentne enačbe …)
import { configureKeyboard, toggleKeyboard, keyboardOpenFor, keyboardLayer, hideKeyboard } from "../tipkovnica.js";
import { measureSource, problemOf, tiltAngle } from "./kakovost.js";
import { answerParts, soughtParts, soughtNeedsAi } from "./odgovor.js";
import { STATUSES } from "./status.js";
import { unclearCount, hasUnclear, fillUnclear, markUnclear, keepOptions } from "./nejasno.js";
import { zaPolje, izPolja, VIDNA_OZNAKA } from "./zapis-polja.js";
import { plottableFromText } from "../graph/math.js";
import { izrisi } from "../mat/izris.js";

let D = null; // { api, getStudent, toast, escapeHtml, askTutor, openGraph }
const fresh = () => ({
  mode: "capture", // capture | crop | reading | confirm | solution
  image: null, // { url, w, h } za izrez
  problems: [],
  text: "",
  goal: null,
  goals: [],
  result: null,
  method: 0,
  shown: 1, // koliko korakov je razkritih
  ai: null, // { loading, error }
  note: null, // obvestilo nad poljem (npr. brez povezave)
  given: [], // podatki naloge s fotografije (točka, asimptota …), gredo k AI rešitvi
  sought: "", // iskano (»kot, pod katerim graf seka os x«): ni podatek, zato ne izklopi lastnega reševalnika
  unclear: [], // možnosti za vsak nejasen znak [?] v text (P3-5, public/scan/nejasno.js)
  unclearNeed: false, // učenec je pritisnil Reši, a so še oznake [?] (sporočilo v obvestilu o branju, ne rdeča napaka)
  quality: null, // težava fotografije (blur | dark | glare), ki jo zaznamo na napravi pred branjem
  shot: null, // zadnja prebrana fotografija (samo v pomnilniku; za pilot se shrani le ob soglasju)
});
const S = fresh();
// slika iz galerije je blob: URL; sprostimo ga, ko sliko zamenjamo ali zapremo (sicer ostane v pomnilniku)
function setImage(image) {
  const old = S.image?.url;
  if (old?.startsWith?.("blob:") && old !== image?.url) URL.revokeObjectURL(old);
  S.image = image;
}
function resetState() {
  setImage(null);
  Object.assign(S, fresh());
  aiSeq++;
}
let owner = null; // profil, čigar naloga je v S (drug profil začne na praznem zaslonu)
let aiSeq = 0; // odgovor AI za prejšnjo nalogo ne prepiše nove
let aio = null; // public/ai-oznaka/ (AI Act)
let stream = null;
let frame = { x: 0.06, y: 0.34, w: 0.88, h: 0.26 };
let graphView = null;
// sprotna preverba slike v kameri: ostrina, svetloba, odsev, nagib telefona (kakovost.js)
let qTimer = null;
let qLast = null; // težava zadnjega vzorca
let qShown = null; // težava, ki je na zaslonu
let tilt = null; // kot telefona glede na vodoravno (°), null brez senzorja
// Naloga za člane pilota (public/pilot-naloge.js): po branju še »Prebrano prav / narobe«.
let pilotTask = null; // { cond, title, photo: { allowed, days }, rate }
// Kamera v Inštruktorju (j 17. 11.: »default skener nalog, ki nalogo po pregledu preda inštruktorju«): zajem in izrez
// kot sicer, branje celotne naloge (/scan/read-task), učenec prepis popravi, nato gre inštruktorju (onSend).
let tutorMode = null; // { onSend({ text, image }) }
const TUTOR_FRAME = { x: 0.05, y: 0.12, w: 0.9, h: 0.62 }; // besedilna naloga je višja od ene enačbe

export function initScan(deps) {
  D = deps;
  const view = document.getElementById("view-scan");
  document.addEventListener("paste", (e) => {
    if (view && !view.hidden && (S.mode === "capture" || S.mode === "crop")) onPaste(e);
  });
}

const $v = () => document.querySelector("#view-scan .scan-body");
const esc = (s) => (D?.escapeHtml ? D.escapeHtml(String(s ?? "")) : String(s ?? "").replace(/[&<>"']/g, (c) => `&#${c.charCodeAt(0)};`));
const sid = () => D.getStudent()?.id ?? 0;
const HIST = () => `evklid.scan.${sid()}`;
const coarse = () => window.matchMedia?.("(pointer: coarse)").matches;

// leva in desna stran pri preizkusu (\\sideL, \\sideR iz solvecore.js) v jeziku vmesnika
const sideMacros = () => ({ "\\sideL": `\\text{${t("scan.sideL")}}`, "\\sideR": `\\text{${t("scan.sideR")}}` });
// formula za sporočilo inštruktorju: v $…$, da jo klepet izriše (prej je ostal surov LaTeX, npr. \iff; j 4. 11.)
const texSides = (tx) => String(tx ?? "").replace(/\\sideL/g, `\\text{${t("scan.sideL")}}`).replace(/\\sideR/g, `\\text{${t("scan.sideR")}}`);
const dollars = (tx) => {
  const s = texSides(tx).replace(/\\?\$/g, "").replace(/\s+/g, " ").trim(); // klepet loči $…$ brez \n; \$ bi ubežal zaključnemu $
  return s ? `$${s}$` : "";
};
// naloga za klepet: pri besedilni nalogi je S.text le »P=?«, zato inštruktor dobi še dane podatke
const problemForChat = () => {
  const extra = [...S.given.map(dollars), ...(S.sought ? [`${t("scan.sought")}: ${dollars(S.sought)}`] : [])];
  return extra.length ? `${S.text} (${extra.join(", ")})` : S.text;
};
// odgovor: ena formula prikazno; seznam dejstev po eno v vrstico, v besedilni velikosti, da se dolgo dejstvo prelomi
function answerTex(tex) {
  const parts = answerParts(tex);
  return parts.length > 1 ? parts.map((p) => `<p class="scan-fact">${math(p)}</p>`).join("") : math(tex, true);
}
function math(tx, display = false) {
  try {
    return izrisi(tx, { blok: display, makri: sideMacros() });
  } catch {
    return esc(tx);
  }
}
// iskano: besedilo kot navaden HTML (lomi se med besedami), ostanek kot formula
function soughtHtml(src) {
  const p = soughtParts(src);
  return `<span class="scan-sought-item">${esc(p.text)}${p.text && p.math ? " " : ""}${p.math ? math(p.math) : ""}</span>`;
}
// besedilo z $…$ → HTML s formulami
function rich(str) {
  return String(str ?? "")
    .split(/(\$[^$]+\$)/g)
    .map((p) => (p.startsWith("$") && p.endsWith("$") && p.length > 2 ? math(p.slice(1, -1)) : esc(p)))
    .join("");
}
// ključ i18n s TeX spremenljivkami
function tr(item) {
  if (!item) return "";
  if (typeof item === "string") return rich(item);
  const vars = Object.fromEntries(Object.entries(item.v || {}).map(([k, v]) => [k, `$${v}$`]));
  return rich(t(item.k, vars));
}

// ---------------------------------------------------------------------------

export function showScan({ text = null, goal = null } = {}) {
  if (owner !== sid()) {
    owner = sid();
    resetState();
    pilotTask = null; // naloga pilota prejšnjega profila (skupna naprava) ne velja za novega (B4)
    if (stream) stopCamera();
  }
  if (text) {
    S.text = text;
    S.problems = [];
    S.given = [];
    S.unclear = [];
    S.sought = "";
    S.goal = goal; // npr. »factor« iz kalkulatorja (razstavi)
    return solveNow();
  }
  if (S.mode === "reading") {
    S.mode = "capture";
    setImage(null);
  }
  render();
}

// Tipka Nazaj (telefon): rešitev, prepis ali izrez → nazaj na zajem; na zajemu zapusti zaslon.
/** Začne skeniranje za nalogo pilota (zaslon se odpre na zajemu). */
export function startPilotScan(task) {
  pilotTask = task;
  owner = sid();
  resetState();
  frame = { x: 0.06, y: 0.34, w: 0.88, h: 0.26 };
}

/** Začne skeniranje za Inštruktorja: po pregledu prepisa gre naloga v klepet (onSend). */
export function startTutorScan(onSend) {
  tutorMode = { onSend };
  owner = sid();
  resetState();
  frame = { ...TUTOR_FRAME };
}

export function scanBack() {
  if (S.mode === "capture") return false;
  S.mode = "capture";
  setImage(null);
  S.note = null;
  S.quality = null;
  frame = { x: 0.06, y: 0.34, w: 0.88, h: 0.26 };
  aiSeq++;
  render();
  return true;
}

export function leaveScan() {
  stopCamera();
  pilotTask = null;
  tutorMode = null;
  if (graphView) {
    graphView.destroy?.();
    graphView = null;
  }
}

function render() {
  const box = $v();
  if (!box) return;
  stopCamera(); // tudi pri zajemu: renderCapture zamenja <video>, kamero po potrebi zažene znova
  if (graphView && S.mode !== "solution") {
    graphView.destroy?.();
    graphView = null;
  }
  if (S.mode === "capture") renderCapture(box);
  else if (S.mode === "crop" || S.mode === "reading") renderCrop(box);
  else if (S.mode === "confirm" && tutorMode) renderTutorConfirm(box);
  else if (S.mode === "confirm") renderConfirm(box);
  else renderSolution(box);
  if (pilotTask && S.mode !== "confirm") box.insertAdjacentHTML("afterbegin", `<p class="scan-note card pn-scan-banner">${icon("sparkles")}<span>${esc(pilotTask.title)}</span></p>`);
  hydrateIcons(box);
}

// ---------- 1. zajem ----------

function renderCapture(box) {
  const hist = tutorMode ? [] : history(); // rešene naloge skenerja niso za klepet
  box.innerHTML = `
    <div class="scan-cam card">
      <div class="scan-stage" data-stage>
        <video playsinline muted aria-hidden="true"></video>
        <div class="scan-cam-off" hidden>
          <span class="scan-cam-ic">${icon("scan-line")}</span>
          <p aria-live="polite">${esc(coarse() ? t("scan.camOff") : t("scan.desk"))}</p>
          <button type="button" class="secondary" data-act="cam">${icon("camera")}${esc(t("scan.camOn"))}</button>
        </div>
        ${frameHtml()}
        <p class="scan-q" role="status" aria-live="polite" hidden></p>
      </div>
      <p class="scan-hint muted">${esc(t("scan.hint"))}</p>
      <div class="scan-bar">
        <button type="button" class="scan-side" data-act="gallery">${icon("image")}<span>${esc(t("scan.gallery"))}</span></button>
        <button type="button" class="scan-shutter" data-act="shoot" aria-label="${esc(t("scan.shoot"))}" title="${esc(t("scan.shoot"))}"><span></span></button>
        <button type="button" class="scan-side" data-act="type">${icon("keyboard")}<span>${esc(t("scan.type"))}</span></button>
      </div>
      <button type="button" class="scan-torch ghost icon-only" data-act="torch" hidden aria-label="${esc(t("scan.torch"))}" title="${esc(t("scan.torch"))}" aria-pressed="false">${icon("zap")}</button>
      <input type="file" accept="image/*" data-file hidden>
      <input type="file" accept="image/*" capture="environment" data-shot hidden>
    </div>
    ${
      hist.length
        ? `<section class="scan-hist"><div class="scan-hist-head"><h2>${esc(t("scan.history"))}</h2><button type="button" class="text-btn" data-act="clear">${esc(t("scan.clearHistory"))}</button></div>
      <div class="card list-card">${hist
        .map((h, i) => `<button type="button" class="list-row" data-hist="${i}" aria-label="${esc(h.text || `${t("scan.history")} ${i + 1}`)}"><span class="lr-text"><b class="scan-hist-tex">${math(h.tex || h.text)}</b>${h.answer ? `<small>${math(h.answer)}</small>` : ""}</span>${icon("chevron-right")}</button>`)
        .join("")}</div></section>`
        : ""
    }`;
  const stage = box.querySelector("[data-stage]");
  bindFrame(stage);
  stage.addEventListener("pointerup", askTiltPermission, { once: true }); // pointerdown z dotikom ni »user gesture« (iOS)
  box.querySelector('[data-act="gallery"]').addEventListener("click", () => box.querySelector("[data-file]").click());
  box.querySelector("[data-file]").addEventListener("change", (e) => e.target.files[0] && loadFile(e.target.files[0]));
  box.querySelector("[data-shot]").addEventListener("change", (e) => e.target.files[0] && loadFile(e.target.files[0]));
  box.querySelector('[data-act="type"]').addEventListener("click", () => {
    S.text = "";
    S.problems = [];
    S.given = [];
    S.unclear = [];
    S.sought = "";
    S.note = null;
    S.mode = "confirm";
    render();
  });
  box.querySelector('[data-act="shoot"]').addEventListener("click", shoot);
  box.querySelector('[data-act="cam"]').addEventListener("click", () => {
    askTiltPermission();
    startCamera(true);
  });
  box.querySelector('[data-act="torch"]').addEventListener("click", toggleTorch);
  box.querySelector('[data-act="clear"]')?.addEventListener("click", () => {
    try {
      localStorage.removeItem(HIST());
    } catch {}
    render();
  });
  box.querySelectorAll("[data-hist]").forEach((b) =>
    b.addEventListener("click", () => {
      const h = hist[Number(b.dataset.hist)];
      S.text = h.text;
      S.goal = h.goal || null;
      S.problems = [];
      S.given = Array.isArray(h.given) ? h.given.filter((g) => typeof g === "string").slice(0, 10) : [];
      S.unclear = [];
      S.sought = typeof h.sought === "string" ? h.sought.slice(0, 160) : "";
      solveNow();
    }),
  );
  // Na telefonu kamera začne sama (kot pri Photomathu), na računalniku šele na klik.
  if (coarse()) startCamera(false);
  else showCamOff(true);
}

// Zakaj kamera ne dela (DOMException.name iz getUserMedia): zavrnjena, zasedena ali je ni; sicer splošno sporočilo.
export function camErrorKey(err) {
  const n = err?.name || "";
  if (["NotAllowedError", "SecurityError", "PermissionDeniedError"].includes(n)) return "scan.camDenied";
  if (["NotReadableError", "AbortError", "TrackStartError"].includes(n)) return "scan.camBusy";
  if (["NotFoundError", "OverconstrainedError", "DevicesNotFoundError"].includes(n)) return "scan.camNone";
  return "scan.camOff";
}

function showCamOff(on, msgKey = null) {
  const off = $v()?.querySelector(".scan-cam-off");
  if (off) off.hidden = !on;
  const msg = msgKey && off?.querySelector("p");
  if (msg) msg.textContent = t(msgKey, { btn: t("scan.gallery") });
  const hint = $v()?.querySelector(".scan-cam > .scan-hint");
  if (hint) hint.hidden = on;
  const video = $v()?.querySelector("video");
  if (video) video.hidden = on;
}

const scanHidden = () => document.getElementById("view-scan")?.hidden !== false;
async function startCamera(userAsked) {
  const video = $v()?.querySelector("video");
  if (!video || scanHidden()) return;
  if (!navigator.mediaDevices?.getUserMedia) return showCamOff(true);
  try {
    stopCamera();
    stream = await navigator.mediaDevices.getUserMedia({ video: { facingMode: { ideal: "environment" }, width: { ideal: 1920 }, height: { ideal: 1080 } }, audio: false });
    if (S.mode !== "capture" || !video.isConnected || scanHidden()) return stopCamera();
    video.srcObject = stream;
    await video.play().catch(() => {});
    showCamOff(false);
    const track = stream.getVideoTracks()[0];
    const caps = track?.getCapabilities?.() || {};
    const torch = $v()?.querySelector('[data-act="torch"]');
    if (torch) torch.hidden = !caps.torch;
    startQuality();
  } catch (err) {
    showCamOff(true, camErrorKey(err));
    if (userAsked) $v()?.querySelector("[data-shot]")?.click();
  }
}
function stopCamera() {
  if (stream) stream.getTracks().forEach((tr) => tr.stop());
  stream = null;
  stopQuality();
}

// ---------- preverba slike, preden jo pošljemo v branje ----------

// Sprotno: vsakih 700 ms izmeri okvir v videu; namig se pokaže, ko sta dva zaporedna vzorca enaka
// (en zamegljen vzorec med premikanjem telefona še ni težava), in izgine ob prvem dobrem.
function startQuality() {
  stopQuality();
  window.addEventListener("deviceorientation", onTilt);
  qTimer = setInterval(sampleQuality, 700);
}
function stopQuality() {
  if (qTimer) clearInterval(qTimer);
  qTimer = null;
  qLast = qShown = null;
  tilt = null;
  window.removeEventListener("deviceorientation", onTilt);
}
function onTilt(e) {
  tilt = tiltAngle(e.beta, e.gamma);
}
// iOS dovoli senzor nagiba šele po dotiku in vprašanju; drugje je na voljo brez vprašanja.
function askTiltPermission() {
  const ask = window.DeviceOrientationEvent?.requestPermission;
  try {
    if (typeof ask === "function") ask.call(window.DeviceOrientationEvent).catch(() => {});
  } catch {}
}
function sampleQuality() {
  const video = $v()?.querySelector("video");
  const stage = $v()?.querySelector("[data-stage]");
  if (!stream || !video?.videoWidth || !stage || document.hidden) return;
  const r = frameRect(video.videoWidth, video.videoHeight, stage, "cover");
  const p = problemOf(measureSource(video, r.sx, r.sy, r.sw, r.sh, 1600, 640), tilt);
  if (p === qLast || !p) showQuality(p);
  qLast = p;
}
function showQuality(p) {
  if (p === qShown) return;
  qShown = p;
  const el = $v()?.querySelector(".scan-q");
  if (!el) return;
  el.hidden = !p;
  el.textContent = p ? t(`scan.q.${p}`) : "";
}
async function toggleTorch(e) {
  const track = stream?.getVideoTracks()[0];
  if (!track) return;
  const on = e.currentTarget.getAttribute("aria-pressed") !== "true";
  try {
    await track.applyConstraints({ advanced: [{ torch: on }] });
    e.currentTarget.setAttribute("aria-pressed", String(on));
  } catch {}
}

function shoot() {
  const video = $v()?.querySelector("video");
  if (!stream || !video?.videoWidth) {
    // brez kamere v brskalniku: sistemska kamera telefona
    return $v()?.querySelector("[data-shot]")?.click();
  }
  const stage = $v().querySelector("[data-stage]");
  const r = frameRect(video.videoWidth, video.videoHeight, stage, "cover");
  const bad = problemOf(measureSource(video, r.sx, r.sy, r.sw, r.sh, 1600));
  const url = cropTo(video, video.videoWidth, video.videoHeight, stage, "cover");
  stopCamera();
  setImage({ url: snapshot(video), w: video.videoWidth, h: video.videoHeight });
  // zamegljena ali pretemna slika: ne pošljemo je takoj (branje stane in bi verjetno spodletelo);
  // učenec jo vidi z opozorilom in jo posname znova ali vseeno pritisne »Preberi«
  S.quality = bad === "blur" || bad === "dark" ? bad : null;
  if (S.quality) {
    S.mode = "crop";
    return render();
  }
  readImage(url);
}

function snapshot(video) {
  const c = document.createElement("canvas");
  const k = Math.min(1, 1280 / Math.max(video.videoWidth, video.videoHeight));
  c.width = Math.round(video.videoWidth * k);
  c.height = Math.round(video.videoHeight * k);
  c.getContext("2d").drawImage(video, 0, 0, c.width, c.height);
  return c.toDataURL("image/jpeg", 0.8);
}

// izrez okvirja iz videa ali slike (fit: cover pri videu, contain pri sliki)
function cropTo(src, iw, ih, stage, fit) {
  const { sx, sy, sw, sh } = frameRect(iw, ih, stage, fit);
  const k = Math.min(1, 1600 / Math.max(sw, sh));
  const c = document.createElement("canvas");
  c.width = Math.max(1, Math.round(sw * k));
  c.height = Math.max(1, Math.round(sh * k));
  c.getContext("2d").drawImage(src, sx, sy, sw, sh, 0, 0, c.width, c.height);
  return c.toDataURL("image/jpeg", 0.88);
}

// okvir na zaslonu → pravokotnik v pikah vira
function frameRect(iw, ih, stage, fit) {
  const r = stage.getBoundingClientRect();
  const scale = fit === "cover" ? Math.max(r.width / iw, r.height / ih) : Math.min(r.width / iw, r.height / ih);
  const ox = (r.width - iw * scale) / 2;
  const oy = (r.height - ih * scale) / 2;
  let sx = (frame.x * r.width - ox) / scale;
  let sy = (frame.y * r.height - oy) / scale;
  let sw = (frame.w * r.width) / scale;
  let sh = (frame.h * r.height) / scale;
  // malo roba okoli okvirja (nalogo pogosto odrežemo preozko)
  const pad = 0.04 * Math.max(sw, sh);
  sx = Math.max(0, sx - pad);
  sy = Math.max(0, sy - pad);
  sw = Math.min(iw - sx, sw + 2 * pad);
  sh = Math.min(ih - sy, sh + 2 * pad);
  return { sx, sy, sw, sh };
}

function onPaste(e) {
  const item = [...(e.clipboardData?.items || [])].find((i) => i.type.startsWith("image/"));
  if (!item) return;
  e.preventDefault();
  loadFile(item.getAsFile());
}

export function loadFile(file) {
  if (!file) return;
  const url = URL.createObjectURL(file);
  const img = new Image();
  img.onload = () => {
    setImage({ url, w: img.naturalWidth, h: img.naturalHeight });
    // slika iz galerije: privzeto označimo skoraj vse, učenec okvir zoži
    frame = { x: 0.04, y: 0.04, w: 0.92, h: 0.92 };
    const w = img.naturalWidth;
    const h = img.naturalHeight;
    const p = problemOf(measureSource(img, w * 0.04, h * 0.04, w * 0.92, h * 0.92, 1600));
    S.quality = p === "blur" || p === "dark" ? p : null;
    S.mode = "crop";
    render();
  };
  // brskalnik slike ne zna odpreti (npr. HEIC v Chromu): to ni »ni naloge«, ponovna fotografija ne pomaga
  img.onerror = () => {
    URL.revokeObjectURL(url);
    D.toast(t("scan.imgFormat"));
  };
  img.src = url;
}

// ---------- 2. izrez ----------

function renderCrop(box) {
  const reading = S.mode === "reading";
  box.innerHTML = `
    <div class="scan-cam card">
      <div class="scan-stage contain${reading ? " busy" : ""}" data-stage>
        <img src="${esc(S.image.url)}" alt="${esc(t("scan.photoAlt"))}">
        ${frameHtml()}
        ${reading ? `<div class="scan-reading"><span class="spinner"></span>${esc(t("scan.reading"))}</div>` : ""}
      </div>
      ${S.quality && !reading ? `<p class="scan-warn" role="status">${icon("info")}<span>${esc(t(`scan.q.${S.quality}`))} ${esc(t("scan.q.anyway"))}</span></p>` : `<p class="scan-hint muted">${esc(t("scan.cropHint"))}</p>`}
      <div class="scan-actions">
        <button type="button" class="secondary" data-act="back">${icon("rotate-ccw")}${esc(t("scan.retake"))}</button>
        <button type="button" class="primary" data-act="read" ${reading ? "disabled" : ""}>${icon("scan-text")}${esc(t("scan.read"))}</button>
      </div>
    </div>`;
  const stage = box.querySelector("[data-stage]");
  if (!reading) bindFrame(stage);
  // opozorilo in gumba sta na telefonu lahko pod spodnjo vrstico: pokaži ju
  if (S.quality && !reading) requestAnimationFrame(() => box.querySelector(".scan-actions")?.scrollIntoView?.({ block: "center", behavior: "smooth" }));
  box.querySelector('[data-act="back"]').addEventListener("click", () => {
    S.mode = "capture";
    S.quality = null;
    setImage(null);
    frame = tutorMode ? { ...TUTOR_FRAME } : { x: 0.06, y: 0.34, w: 0.88, h: 0.26 };
    render();
  });
  box.querySelector('[data-act="read"]').addEventListener("click", () => {
    S.quality = null;
    const img = stage.querySelector("img");
    readImage(cropTo(img, img.naturalWidth, img.naturalHeight, stage, "contain"));
  });
}

function frameHtml() {
  return `<div class="scan-frame" role="group" tabindex="0" aria-label="${esc(t("scan.frame"))}" aria-describedby="scan-frame-keys" style="left:${frame.x * 100}%;top:${frame.y * 100}%;width:${frame.w * 100}%;height:${frame.h * 100}%">
    ${["nw", "ne", "sw", "se"].map((c) => `<span class="scan-h ${c}" data-h="${c}"></span>`).join("")}
  </div><span id="scan-frame-keys" class="sr-only">${esc(t("scan.frameKeys"))}</span>`;
}

// tipkovnica: puščice premaknejo okvir, Shift + puščice spremenijo velikost (desni/spodnji rob), korak 2 %
export function nudgeFrame(f, dx, dy, resize) {
  const min = 0.1;
  if (!resize) return { ...f, x: Math.min(1 - f.w, Math.max(0, f.x + dx)), y: Math.min(1 - f.h, Math.max(0, f.y + dy)) };
  return { ...f, w: Math.min(1 - f.x, Math.max(min, f.w + dx)), h: Math.min(1 - f.y, Math.max(min, f.h + dy)) };
}

// vogali okvirja spremenijo velikost, sredina ga premakne (miška, prst, pisalo)
function bindFrame(stage) {
  const el = stage.querySelector(".scan-frame");
  if (!el) return;
  let drag = null;
  const apply = () => {
    el.style.left = `${frame.x * 100}%`;
    el.style.top = `${frame.y * 100}%`;
    el.style.width = `${frame.w * 100}%`;
    el.style.height = `${frame.h * 100}%`;
  };
  el.addEventListener("pointerdown", (e) => {
    const r = stage.getBoundingClientRect();
    drag = { h: e.target.dataset.h || "move", x0: e.clientX, y0: e.clientY, f: { ...frame }, r };
    el.setPointerCapture(e.pointerId);
    e.preventDefault();
  });
  el.addEventListener("pointermove", (e) => {
    if (!drag) return;
    const dx = (e.clientX - drag.x0) / drag.r.width;
    const dy = (e.clientY - drag.y0) / drag.r.height;
    const f = { ...drag.f };
    const min = 0.1;
    if (drag.h === "move") {
      f.x = Math.min(1 - f.w, Math.max(0, f.x + dx));
      f.y = Math.min(1 - f.h, Math.max(0, f.y + dy));
    } else {
      if (drag.h.includes("w")) {
        const nx = Math.min(f.x + f.w - min, Math.max(0, f.x + dx));
        f.w += f.x - nx;
        f.x = nx;
      }
      if (drag.h.includes("e")) f.w = Math.min(1 - f.x, Math.max(min, f.w + dx));
      if (drag.h.includes("n")) {
        const ny = Math.min(f.y + f.h - min, Math.max(0, f.y + dy));
        f.h += f.y - ny;
        f.y = ny;
      }
      if (drag.h.includes("s")) f.h = Math.min(1 - f.y, Math.max(min, f.h + dy));
    }
    frame = f;
    apply();
  });
  const end = () => (drag = null);
  el.addEventListener("pointerup", end);
  el.addEventListener("pointercancel", end);
  el.addEventListener("keydown", (e) => {
    const d = { ArrowLeft: [-1, 0], ArrowRight: [1, 0], ArrowUp: [0, -1], ArrowDown: [0, 1] }[e.key];
    if (!d) return;
    e.preventDefault();
    frame = nudgeFrame(frame, d[0] * 0.02, d[1] * 0.02, e.shiftKey);
    apply();
  });
}

async function readImage(dataUrl) {
  if (tutorMode) return readTask(dataUrl);
  if (!navigator.onLine) {
    S.note = t("scan.offline");
    S.mode = "confirm";
    return render();
  }
  S.mode = "reading";
  S.shot = dataUrl;
  S.readOk = false; // ocena branja za pilot samo, ko je branje res teklo (ne ob izpadu ali v preizkusnem načinu)
  render();
  // zaporedje (AUDIT-350): pozen odziv prve fotografije ne prepiše druge, ki se bere zdaj (kot v readTask)
  const seq = ++aiSeq;
  try {
    const out = await D.api(`/api/students/${sid()}/scan/read`, { method: "POST", body: { image: dataUrl } });
    if (seq !== aiSeq || S.mode !== "reading") return;
    if (out.mock) {
      S.note = t("scan.mock");
      S.problems = [];
      S.given = [];
      S.unclear = [];
      S.sought = "";
      S.text = "";
      S.mode = "confirm";
      return render();
    }
    S.problems = out.problems || [];
    S.readOk = !out.error;
    if (!S.problems.length && pilotTask && S.readOk) {
      // Pilot: tudi neuspešno branje oceni (»Prebrano narobe«), zato ostanemo na prepisu.
      S.given = [];
      S.unclear = [];
      S.sought = "";
      S.text = "";
      S.note = t("scan.readFail");
      S.mode = "confirm";
      return render();
    }
    if (!S.problems.length) {
      S.given = [];
      S.unclear = [];
      S.sought = "";
      D.toast(t("scan.readFail"));
      S.mode = "crop";
      return render();
    }
    S.note = null;
    S.text = S.problems[0].text;
    S.given = [...(S.problems[0].given || [])];
    S.unclear = (S.problems[0].unclear || []).map((o) => [...o]);
    S.sought = S.problems[0].sought || "";
    S.goal = S.problems[0].goal || null;
    S.mode = "confirm";
    render();
  } catch (err) {
    if (seq !== aiSeq || S.mode !== "reading") return;
    D.toast(err?.message || t("scan.readFail"));
    S.mode = S.image ? "crop" : "capture";
    render();
  }
}

// Inštruktor: prepis celotne naloge (vsi predmeti). Ob napaki, brez povezave ali brez branja (preizkusni način)
// gre učenec na pregled s fotografijo: pošlje jo inštruktorju ali nalogo vpiše (nikoli slepa ulica).
async function readTask(dataUrl) {
  S.mode = "reading";
  S.shot = dataUrl;
  S.figure = false;
  S.more = false;
  render();
  const seq = ++aiSeq;
  try {
    if (!navigator.onLine) throw new Error(t("scan.tutorFail"));
    const out = await D.api(`/api/students/${sid()}/scan/read-task`, { method: "POST", body: { image: dataUrl } });
    if (seq !== aiSeq || S.mode !== "reading") return;
    S.text = out.text || "";
    S.figure = !!out.figure;
    S.more = !!out.more;
    S.tasks = Number(out.tasks) || (S.more ? 2 : 1);
    S.note = out.mock ? t("scan.mock") : S.text ? null : t("scan.tutorFail");
  } catch (err) {
    if (seq !== aiSeq || S.mode !== "reading") return;
    S.text = "";
    S.note = err?.limit || err?.status === 429 ? err.message : t("scan.tutorFail");
  }
  S.mode = "confirm";
  render();
}

function renderTutorConfirm(box) {
  const photo = !!S.shot;
  const withPhoto = photo && (S.figure || !S.text.trim());
  box.innerHTML = `
    ${S.note ? `<p class="scan-note card" role="status">${icon("info")}<span>${esc(S.note)}</span></p>` : ""}
    <div class="card scan-confirm scan-tutor">
      <label class="scan-label" for="scan-task">${esc(S.text ? t("scan.inputLabel") : t("scan.typeLabel"))}</label>
      <textarea id="scan-task" rows="5" maxlength="3000" autocomplete="off" spellcheck="true">${esc(S.text)}</textarea>
      <div class="scan-preview scan-task-preview" aria-hidden="true"></div>
      ${S.more ? `<p class="scan-hint muted">${esc(t(S.tasks > 2 ? "scan.tutorMoreMany" : "scan.tutorMore"))}</p>` : ""}
      ${
        photo
          ? `<label class="check-row scan-photo-row"><input type="checkbox" data-photo ${withPhoto ? "checked" : ""}><img src="${esc(S.shot)}" alt="${esc(t("scan.photoAlt"))}"><span><b>${esc(t("scan.tutorPhoto"))}</b>${S.figure ? `<small class="muted">${esc(t("scan.tutorFigure"))}</small>` : ""}</span></label>`
          : ""
      }
      <p class="scan-err" role="alert" hidden></p>
      <div class="scan-actions scan-tutor-actions">
        <button type="button" class="secondary" data-act="retake">${icon("camera")}${esc(t("scan.retake"))}</button>
        <button type="button" class="primary" data-act="send">${icon("send")}${esc(t("scan.tutorSend"))}</button>
      </div>
    </div>`;
  const area = box.querySelector("#scan-task");
  const err = box.querySelector(".scan-err");
  // Predogled: formule ($…$) izrisane, kot jih bo videl inštruktor in učenec v pogovoru.
  const prev = box.querySelector(".scan-task-preview");
  const preview = () => (prev.innerHTML = /\$[^$]+\$/.test(area.value) ? rich(area.value) : "");
  preview();
  area.addEventListener("input", () => {
    S.text = area.value;
    err.hidden = true;
    preview();
  });
  box.querySelector('[data-act="retake"]').addEventListener("click", () => {
    S.mode = "capture";
    S.note = null;
    setImage(null); // sprosti URL prejšnje slike
    S.text = "";
    frame = { ...TUTOR_FRAME };
    render();
  });
  box.querySelector('[data-act="send"]').addEventListener("click", () => {
    const text = area.value.trim();
    const image = photo && box.querySelector("[data-photo]")?.checked ? S.shot : null;
    if (!text && !image) {
      err.textContent = t("scan.tutorEmpty");
      err.hidden = false;
      return area.focus();
    }
    const cb = tutorMode;
    Object.assign(S, fresh());
    tutorMode = null;
    cb.onSend({ text, image });
  });
  // Fokus (dostopnost): prazno polje → polje za nalogo, prebrana naloga → »Pošlji inštruktorju« (vidno brez drsenja).
  requestAnimationFrame(() => (S.text ? box.querySelector('[data-act="send"]') : area)?.focus({ preventScroll: false }));
}

// ---------- 3. prepis (uredljiv) ----------

function renderConfirm(box) {
  const multi = S.problems.length > 1;
  box.innerHTML = `
    ${S.note ? `<p class="scan-note card">${icon("info")}<span>${esc(S.note)}</span></p>` : ""}
    ${multi ? `<p class="scan-label">${esc(t("scan.pick"))}</p><div class="scan-picks">${S.problems.map((p, i) => `<button type="button" class="scan-pick${p.text === S.text ? " on" : ""}" data-pick="${i}" aria-pressed="${p.text === S.text}">${math(p.tex || p.text)}</button>`).join("")}</div>` : ""}
    <div class="card scan-confirm">
      ${S.problems.length ? `<p class="scan-label">${esc(t("scan.readAs"))}</p>` : ""}
      <div class="scan-preview" aria-live="polite"></div>
      <div class="scan-unclear-host" aria-live="polite"></div>
      ${S.given.length ? `<p class="scan-given"><span class="scan-label">${esc(t("scan.given"))}</span>${S.given.map((g) => `<span class="scan-given-item${hasUnclear(g) ? " scan-given-unclear" : ""}">${math(boxUnclear(g))}</span>`).join("")}</p>` : ""}
      ${S.sought ? `<p class="scan-given scan-sought"><span class="scan-label">${esc(t("scan.sought"))}</span>${soughtHtml(S.sought)}</p>` : ""}
      <label class="scan-label" for="scan-input">${esc(S.problems.length ? t("scan.inputLabel") : t("scan.typeLabel"))}</label>
      <div class="scan-input-row">
        <div class="scan-input-wrap">
          <input id="scan-input" type="text" data-izris-v-polju autocomplete="off" autocapitalize="off" spellcheck="false" inputmode="text" placeholder="${esc(t("scan.placeholder"))}" value="${esc(zaPolje(S.text))}">
          <div class="scan-input-izris" aria-hidden="true"></div>
        </div>
        <button type="button" class="ghost icon-only" data-act="sym" aria-label="${esc(t("scan.symbols"))}" title="${esc(t("scan.symbols"))}" aria-expanded="false">${icon("sigma")}</button>
      </div>
      <p class="scan-err" role="alert" hidden></p>
      <div class="scan-actions">
        <button type="button" class="secondary" data-act="retake">${icon("camera")}${esc(t("scan.retake"))}</button>
        <button type="button" class="primary" data-act="solve">${icon("check")}${esc(t("scan.solve"))}</button>
      </div>
    </div>`;
  if (pilotTask && S.shot && S.readOk) bindPilotRate(box);
  const input = box.querySelector("#scan-input");
  // Polje kaže zapis s tipkovnice (zaPolje: ·, √, □ za [?]); naloga (S.text) ostane v prebrani obliki. Dokler učenec
  // polja ne spremeni, gre v reševanje natanko prebrani zapis. naloga() = trenutna naloga iz polja.
  let field = { shown: input.value, text: S.text };
  const naloga = () => (input.value === field.shown ? field.text : izPolja(input.value));
  // Skupni izris vnosa (public/predogled-vnosa.js, kot v klepetu) izriše polje ob prvem vnosu; prebrano nalogo naj
  // izriše že ob odprtju in po izbiri možnosti (»change«: naš poslušalec »input« se ne sproži).
  const izrisPolja = () =>
    import("../predogled-vnosa.js")
      .then((m) => {
        m.initPredogledVnosa();
        if (input.isConnected && input.value) input.dispatchEvent(new Event("change", { bubbles: true }));
      })
      .catch(() => {});
  const setNaloga = (text) => {
    field = { shown: zaPolje(text), text };
    input.value = field.shown;
    izrisPolja();
  };
  let prevField = input.value;
  const prev = box.querySelector(".scan-preview");
  const err = box.querySelector(".scan-err");
  const unclearHost = box.querySelector(".scan-unclear-host");
  const showUnclear = () => {
    const html = unclearBlock();
    if (unclearHost.dataset.html === html) return; // ne prepiši polja, v katerega učenec piše
    unclearHost.dataset.html = html;
    // vpisani znaki v podatkih (še brez ✓) in fokus preživijo zamenjavo obvestila
    const typed = [...unclearHost.querySelectorAll("[data-given-fill]")].map((el) => [el.dataset.givenFill, el.value, el === document.activeElement]);
    unclearHost.innerHTML = html;
    for (const [i, v, f] of typed) {
      const el = unclearHost.querySelector(`[data-given-fill="${i}"]`);
      if (!el) continue;
      el.value = v;
      if (f) el.focus();
    }
    bindGivenInputs();
  };
  // Polje pokaže nalogo kot formulo (j 26. 11.: surov zapis »2*x^2-[?]*x-5=0« ni za učenca): zunaj polja ta izris (cela
  // formula), med urejanjem skupni izris vnosa (public/predogled-vnosa.js, data-izris-v-polju; AUDIT-084), kot v klepetu.
  // Česar skupni izris ne zna (prebrani »x/4«, abs, log), je med urejanjem zapis za tipke (CSS :focus-within).
  // Brez izrisa (napol napisano, napaka) ostane besedilo.
  const wrap = box.querySelector(".scan-input-wrap");
  const fieldIzris = wrap.querySelector(".scan-input-izris");
  const showField = () => {
    const html = input.value.trim() ? inputFormulaHtml(naloga()) : "";
    fieldIzris.innerHTML = html;
    wrap.classList.toggle("ima-izris", !!html);
    // formula, ki ne gre v polje (dolga, visoka), ostane surov zapis: ne pokažemo odrezanega dela (»Prebral sem« nad
    // poljem jo pokaže celo)
    if (html && (fieldIzris.scrollWidth > fieldIzris.clientWidth + 1 || fieldIzris.scrollHeight > fieldIzris.clientHeight + 1)) wrap.classList.remove("ima-izris");
  };
  // Med urejanjem je ta izris skrit (širina 0): dolgo nalogo izmeri znova, ko učenec zapusti polje (pregled AUDIT-084).
  wrap.addEventListener("focusout", () => requestAnimationFrame(() => input.isConnected && showField()));
  // j 26. 11.: dotik na okence □ ga označi, vpisan znak (s katerekoli tipkovnice) ga zamenja. Dotik, ki polje šele
  // odpre, označi okence, najbližje mestu dotika (prej je bil tam izris formule, zapis pod njim je drugače dolg).
  const okenceOb = (p) => {
    const v = input.value;
    if (v[p] === VIDNA_OZNAKA) return p;
    if (v[p - 1] === VIDNA_OZNAKA) return p - 1;
    return -1;
  };
  // Ob odprtju se zaslon lahko premakne (Evklidova tipkovnica), zato »click« včasih ne pride: takrat velja fokus.
  let zaprtoOb = 0; // čas dotika, ki je polje šele odprl (velja le za ta dotik)
  let dotik = 0;
  const sveze = () => performance.now() - zaprtoOb < 700;
  const oznaciOkence = (odprl) => {
    if (document.activeElement !== input || input.selectionStart !== input.selectionEnd) return;
    const p = input.selectionStart;
    let at = okenceOb(p);
    if (at < 0 && odprl) at = najblizjeOkence(p);
    if (at >= 0) input.setSelectionRange(at, at + VIDNA_OZNAKA.length);
  };
  wrap.addEventListener("pointerdown", () => (zaprtoOb = document.activeElement !== input ? performance.now() : 0), true);
  wrap.addEventListener("focusin", () => {
    if (!sveze()) return;
    const n = ++dotik;
    setTimeout(() => n === dotik && oznaciOkence(true), 300);
  });
  wrap.addEventListener("click", () => {
    const odprl = sveze();
    zaprtoOb = 0;
    dotik++;
    // po skupnem izrisu vnosa, ki ob dotiku sam postavi kazalec
    requestAnimationFrame(() => oznaciOkence(odprl));
  });
  // vpis ali premik s tipkami prekliče čakajočo izbiro okenca
  for (const ev of ["keydown", "input"]) input.addEventListener(ev, () => dotik++);
  const okenca = () => {
    const out = [];
    for (let i = input.value.indexOf(VIDNA_OZNAKA); i >= 0; i = input.value.indexOf(VIDNA_OZNAKA, i + 1)) out.push(i);
    return out;
  };
  const najblizjeOkence = (p) => okenca().reduce((a, b) => (a < 0 || Math.abs(b - p) < Math.abs(a - p) ? b : a), -1);
  // dotik na označeno mesto v »Prebral sem« izbere isto okence v polju
  prev.addEventListener("click", (e) => {
    const mesta = [...prev.querySelectorAll(".boxpad, .scan-unclear-mark")];
    const i = mesta.findIndex((m) => {
      const r = m.getBoundingClientRect();
      return e.clientX >= r.left - 6 && e.clientX <= r.right + 6 && e.clientY >= r.top - 6 && e.clientY <= r.bottom + 6;
    });
    const vsa = okenca();
    // le ko se mesta v izrisu ujemajo z okenci v polju (modelov LaTeX ima lahko drugačno število okvirjev)
    if (i < 0 || mesta.length !== vsa.length) return;
    const at = vsa[i];
    input.focus();
    input.setSelectionRange(at, at + VIDNA_OZNAKA.length);
  });
  const update = () => {
    showField();
    // možnosti ostalih oznak ostanejo poravnane, ko učenec eno popravi s tipkami
    const text = naloga();
    const kept = keepOptions(izPolja(prevField), izPolja(input.value), S.unclear);
    prevField = input.value;
    if (kept) S.unclear = kept;
    else if (!hasUnclear(text)) S.unclear = [];
    S.text = text;
    showUnclear();
    const info = analyze(text);
    err.hidden = true;
    if (!text.trim()) {
      // izbrisana naloga: podatki prejšnje ne smejo k novi, vpisani
      S.given = [];
      S.unclear = [];
      S.sought = "";
      box.querySelectorAll(".scan-given").forEach((el) => el.remove());
      showUnclear();
      return (prev.innerHTML = "");
    }
    // nejasni znaki: nespremenjen prepis pokažemo z modelovim LaTeX (\boxed{?}), sicer zapis z označenimi mesti
    if (hasUnclear(text)) {
      const read = S.problems.find((p) => p.text === text && /\\boxed\{\?\}/.test(p.tex || ""));
      return (prev.innerHTML = read ? math(read.tex, true) : `<p class="scan-unclear-text">${markUnclear(text, esc)}</p>`);
    }
    if (info.type === "error") {
      prev.innerHTML = "";
      return;
    }
    prev.innerHTML = problemTexOf(text);
  };
  input.addEventListener("input", () => {
    S.unclearNeed = false;
    update();
  });
  // izbira ene od možnosti za nejasen znak: zamenja ta [?], fokus na naslednjega
  unclearHost.addEventListener("click", (e) => {
    const b = e.target.closest("[data-fill]");
    if (!b) return;
    const i = Number(b.dataset.fill);
    setNaloga(fillUnclear(naloga(), i, b.dataset.val));
    update(); // keepOptions odstrani možnosti zapolnjene oznake
    // fokus na naslednjo izbiro (ne v polje: tam bi se namesto formule pokazal surov zapis)
    (unclearHost.querySelector("[data-fill], [data-given-fill]") || box.querySelector('[data-act="solve"]'))?.focus();
  });
  // nejasen znak v podatku: učenec vpiše, kaj piše na listu (gumb ✓, Enter ali Reši)
  function fillGiven(rerender = true) {
    let changed = false;
    unclearHost.querySelectorAll("[data-given-fill]").forEach((el) => {
      const v = el.value.trim();
      if (!v || hasUnclear(v)) return;
      const i = Number(el.dataset.givenFill);
      S.given[i] = fillUnclear(S.given[i], 0, v);
      changed = true;
    });
    if (changed && rerender) {
      // zaslon se izriše na novo: Evklidova tipkovnica ne sme ostati na odstranjenem polju
      hideKeyboard();
      render();
      (box.querySelector("[data-fill], [data-given-fill]") || box.querySelector('[data-act="solve"]'))?.focus();
    }
    return changed;
  }
  function bindGivenInputs() {
    unclearHost.querySelectorAll("[data-given-fill]").forEach((el) => {
      configureKeyboard(el, { math: true, layers: ["num", "fx", "sym", "abc"], start: "num" });
      el.addEventListener("keydown", (e) => {
        if (e.key === "Enter") {
          e.preventDefault();
          fillGiven();
        }
      });
    });
  }
  unclearHost.addEventListener("click", (e) => {
    if (e.target.closest("[data-given-ok]")) fillGiven();
  });
  input.addEventListener("keydown", (e) => {
    if (e.key === "Enter") {
      e.preventDefault();
      go();
    }
  });
  update();
  // Σ odpre Evklidovo tipkovnico na plasti simbolov (public/tipkovnica.js); Enter = Reši.
  configureKeyboard(input, { math: true, layers: ["num", "fx", "sym", "abc"], start: "num", enter: "go", enterText: t("scan.solve"), parsed: true });
  const symBtn = box.querySelector('[data-act="sym"]');
  symBtn.addEventListener("click", () => toggleKeyboard(input, { layer: "sym" }));
  const sync = () => {
    if (!symBtn.isConnected) return window.removeEventListener("evklid:tipkovnica", sync);
    symBtn.setAttribute("aria-expanded", String(keyboardOpenFor(input) && keyboardLayer() === "sym"));
  };
  window.addEventListener("evklid:tipkovnica", sync);
  box.querySelectorAll("[data-pick]").forEach((b) =>
    b.addEventListener("click", () => {
      const p = S.problems[Number(b.dataset.pick)];
      S.text = p.text;
      S.given = [...(p.given || [])];
      S.unclear = (p.unclear || []).map((o) => [...o]);
      S.sought = p.sought || "";
      S.goal = p.goal || null;
      render();
    }),
  );
  box.querySelector('[data-act="retake"]').addEventListener("click", () => {
    S.mode = "capture";
    S.note = null;
    setImage(null); // sprosti URL prejšnje slike
    frame = tutorMode ? { ...TUTOR_FRAME } : { x: 0.06, y: 0.34, w: 0.88, h: 0.26 };
    render();
  });
  const go = () => {
    // P3-5: neprebran znak popravi učenec, nihče ga ne ugiba (tudi strežnik zavrne [?])
    // vpisan znak v podatku velja tudi brez ✓
    const filled = fillGiven(false);
    if (hasUnclear(naloga()) || S.given.some(hasUnclear)) {
      S.text = naloga();
      S.unclearNeed = true; // sporočilo v obvestilu o branju (ni napaka v zapisu ali računu)
      if (filled) {
        hideKeyboard();
        render(); // pokaže popravljene podatke; sporočilo in fokus v novem zaslonu
      }
      else showUnclear();
      S.unclearNeed = false; // velja do naslednjega vnosa (zaslon ga že kaže)
      // na prvo izbiro; brez možnosti v polje z izbrano oznako
      const in2 = box.querySelector("#scan-input");
      // oznaka je v polju □ (ali »[?]«, če jo je učenec vpisal sam)
      const mark = in2.value.includes(VIDNA_OZNAKA) ? VIDNA_OZNAKA : "[?]";
      const at = in2.value.indexOf(mark);
      const choice = box.querySelector("[data-fill], [data-given-fill]");
      if (choice) choice.focus();
      else if (at >= 0) {
        in2.focus();
        in2.setSelectionRange(at, at + mark.length);
      }
      return;
    }
    const info = analyze(naloga());
    if (info.type === "error" || info.type === "empty") {
      err.textContent = t("scan.parseErr");
      err.hidden = false;
      input.focus();
      return;
    }
    S.text = naloga();
    solveNow();
  };
  box.querySelector('[data-act="solve"]').addEventListener("click", go);
  izrisPolja();
  if (!S.problems.length && !coarse()) input.focus();
}

// Negotovo branje (P3-5): obvestilo o branju je ločeno od napake zapisa (scan-err) in od statusov rešitve; ob vsakem
// nejasnem znaku po vrsti možnosti, ki jih je predlagal model (samo, dokler se število oznak ujema z njimi).
const boxUnclear = (g) => String(g).split("[?]").join("\\boxed{?}");
// Izris naloge v polju za vnos: z oznakami [?] modelov LaTeX (nespremenjen prepis) ali besedilo z označenimi mesti,
// sicer formula iz razčlenjenega zapisa; "" pomeni, da ostane surov zapis (ga ne razumemo).
function inputFormulaHtml(text) {
  if (hasUnclear(text)) {
    const read = S.problems.find((p) => p.text === text && /\\boxed\{\?\}/.test(p.tex || ""));
    return read ? math(read.tex) : `<span class="scan-unclear-text">${markUnclear(text, esc)}</span>`;
  }
  try {
    const info = analyze(text);
    if (info.type === "error" || info.type === "empty") return "";
    if (info.type === "system") return math(info.parts.map((p) => exprTex(parseTask(p))).join(";\\quad "));
    return math(exprTex(parseTask(text)));
  } catch {
    return "";
  }
}
function unclearBlock() {
  const n = unclearCount(S.text);
  if (!n && !S.given.some(hasUnclear)) return "";
  const opts = S.unclear.length === n ? S.unclear : [];
  const rows = opts
    .map((o, i) =>
      o.length
        ? `<div class="scan-unclear-row" role="group" aria-labelledby="scan-unclear-n${i}"><span class="scan-unclear-n" id="scan-unclear-n${i}">${esc(t("scan.unclearN", { n: i + 1 }))}</span>${o.map((v) => `<button type="button" class="scan-unclear-opt" data-fill="${i}" data-val="${esc(v)}">${esc(v)}</button>`).join("")}</div>`
        : "",
    )
    .join("");
  const given = S.given
    .map((g, i) =>
      hasUnclear(g)
        ? `<div class="scan-unclear-row" role="group" aria-labelledby="scan-unclear-g${i}"><span class="scan-unclear-n" id="scan-unclear-g${i}">${math(boxUnclear(g))}</span><input type="text" class="scan-unclear-in" data-given-fill="${i}" maxlength="12" aria-label="${esc(t("scan.unclearGiven"))}" aria-describedby="scan-unclear-g${i}" placeholder="?" autocomplete="off" autocapitalize="off" spellcheck="false"><button type="button" class="scan-unclear-opt" data-given-ok aria-label="${esc(t("scan.unclearApply"))}" title="${esc(t("scan.unclearApply"))}">${icon("check")}</button></div>`
        : "",
    )
    .join("");
  const msg = n > 1 || (n === 1 && S.given.some(hasUnclear)) ? "scan.unclear" : n === 1 ? "scan.unclearOne" : "scan.unclearGivenOnly";
  return `<div class="scan-unclear">${icon("eye")}<div><p><b>${esc(t("scan.unclearTitle"))}</b> ${esc(t(msg))}</p>${rows}${given}${S.unclearNeed ? `<p class="scan-unclear-need">${esc(t("scan.unclearErr"))}</p>` : ""}</div></div>`;
}

// Pilot: ocena branja nad prepisom; fotografija gre na strežnik samo ob kljukici (in samo, kjer jo smemo ponuditi).
function bindPilotRate(box) {
  const task = pilotTask;
  const photo = task.photo?.allowed;
  // Gumba ocene sta enakovredna (nobeden ni poudarjen, sicer bi napihnil »prav«), vrstni red kot »Deluje / Ne deluje«.
  box.insertAdjacentHTML(
    "afterbegin",
    `<div class="card pn-rate">
      <p class="pn-rate-title">${icon("sparkles")}<b>${esc(task.title)}</b></p>
      <p>${esc(t("pn.rateQ"))}</p>
      <label class="scan-label" for="pn-rate-note">${esc(t("pn.note"))}</label>
      <input id="pn-rate-note" type="text" maxlength="300" autocomplete="off" placeholder="${esc(t("pn.scanNotePh"))}">
      ${photo ? `<label class="pn-consent"><input type="checkbox" id="pn-rate-photo"><span><b>${esc(t("pn.photoSave"))}</b><small class="muted">${esc(t("pn.photoRules", { n: task.photo.days }))} ${esc(t("pn.photoAi"))}</small></span></label>` : ""}
      <div class="scan-actions pn-rate-btns">
        <button type="button" class="secondary" data-pn-rate="ok">${icon("circle-check")}${esc(t("pn.ok"))}</button>
        <button type="button" class="secondary" data-pn-rate="bad">${icon("circle-x")}${esc(t("pn.bad"))}</button>
      </div>
    </div>`,
  );
  box.querySelectorAll("[data-pn-rate]").forEach((b) =>
    b.addEventListener("click", async () => {
      if (task !== pilotTask) return;
      box.querySelectorAll("[data-pn-rate]").forEach((x) => (x.disabled = true));
      const consent = !!box.querySelector("#pn-rate-photo")?.checked;
      try {
        await task.rate({
          ok: b.dataset.pnRate === "ok",
          note: box.querySelector("#pn-rate-note").value.trim(),
          consent,
          image: consent ? S.shot : undefined,
          problems: S.problems.map((p) => p.text).filter(Boolean),
        });
        Object.assign(S, fresh()); // ocenjena naloga ne ostane na zaslonu Skeniraj
      } catch (err) {
        D.toast(err?.message || t("scan.readFail"));
        box.querySelectorAll("[data-pn-rate]").forEach((x) => (x.disabled = false));
      }
    }),
  );
}

// ---------- 4. rešitev ----------

function solveNow() {
  const complex = !jeOs(D.getStudent()?.settings) || /SŠ|faks/i.test(D.getStudent()?.settings?.curriculum_level || "");
  // naloga s podatki (»določi a, b, c, če gre graf skozi T(7,2) …«): lastni reševalnik podatkov ne pozna, reši jo AI
  // samo iskana neznanka (»P=?«, »f(x)=?«) brez podatkov: lastni reševalnik bi iz nje naredil izraz (»fx«), zato AI
  const samoNeznanka = /=\s*\?\s*$/.test(S.text);
  let r = S.given.length || samoNeznanka ? { ok: false, goals: [] } : solve(S.text, { goal: S.goal, complex });
  // izraz z iskanim, ki ni poenostavitev (»teme«): lastni reševalnik bi ga le poenostavil, zato AI
  if (soughtNeedsAi(r, { sought: S.sought, goal: S.goal })) r = { ok: false, goals: r.goals || [] };
  S.result = r.ok ? r : null;
  S.goals = r.goals || [];
  S.goal = r.goal || S.goal;
  S.method = 0;
  S.shown = 1;
  S.ai = null;
  aiSeq++;
  S.mode = "solution";
  if (r.ok) remember(r);
  render();
  if (!r.ok) solveAi();
}

async function solveAi() {
  const seq = ++aiSeq;
  if (!navigator.onLine) {
    S.ai = { error: t("scan.offline"), retry: true };
    return render();
  }
  S.ai = { loading: true };
  render();
  // izbrani cilj gre zraven (»Razstavi«, »Odvod« …); ničle izraza = rešitve enačbe izraz = 0
  const text = prep(S.text);
  const body = S.goal === "zeros" ? { text: `${text}=0`, goal: "solve" } : { text, goal: S.goal || null };
  if (S.given.length) body.given = S.given;
  if (S.sought) body.sought = S.sought;
  try {
    const out = await D.api(`/api/students/${sid()}/scan/solve`, { method: "POST", body });
    aio ||= await import("../ai-oznaka/ai-oznaka.js").then(async (m) => (await m.nalozi(), m)).catch(() => null);
    if (seq !== aiSeq || S.mode !== "solution") return;
    if (out.mock || !out.solution) {
      S.ai = { error: t("scan.noSolve") };
      return render();
    }
    S.result = fromAi(out.solution);
    S.method = 0;
    S.shown = 1;
    S.ai = null;
    if (S.result.status !== "wrong") remember(S.result);
    render();
  } catch (err) {
    if (seq !== aiSeq || S.mode !== "solution") return;
    // inštruktor (AI) trenutno ni na voljo: prijazno sporočilo namesto tehnične kode
    S.ai = { error: err?.body?.unavailable ? t("scan.tutorDown") : err?.message || t("scan.aiFail"), retry: true };
    render();
  }
}

function problemTexOf(text) {
  try {
    const info = analyze(text);
    if (info.type === "system") return math(`\\begin{cases} ${info.parts.map((p) => exprTex(parseTask(p))).join(" \\\\ ")} \\end{cases}`, true);
    if (info.type !== "error") return math(exprTex(parseTask(text)), true);
  } catch {}
  return esc(text);
}

function fromAi(sol) {
  return {
    ok: true,
    ai: true,
    kind: sol.kind,
    problemTex: sol.problem_tex,
    answer: { tex: sol.answer_tex },
    methods: sol.methods.map((m, i) => ({ id: `ai${i}`, name: m.name, steps: m.steps.map((s) => ({ title: s.title, tex: s.tex, whyText: s.why })) })),
    verified: !!sol.verified,
    // status s strežnika (public/scan/status.js); starejši strežnik pošlje samo verified
    status: STATUSES.includes(sol.status) ? sol.status : sol.verified ? "verified" : "unverified",
    attempts: Number.isInteger(sol.attempts) ? sol.attempts : 1, // klici AI (samodejne ponovitve na strežniku)
    given: sol.check === "given", // naloga s podatki: »partial« pomeni preračunan račun, ne preverjene formule (public/scan/podatki.js)
    graph: graphOfProblem(sol.problem_tex, S.text),
  };
}

// Naloge, ki jih reši AI: če je v besedilu funkcija ali krivulja (f(x) = …, y = …), jo narišemo kot v kalkulatorju.
// Besedilo (\text{kot, pod katerim …}) in vejice med deli odstranimo, da ostane samo zapis za risanje.
function graphOfProblem(tex, text) {
  const clean = (s) =>
    String(s || "")
      .replace(/\\(text|mathrm|textrm|mbox)\s*\{[^{}]*\}/g, "\\quad ")
      .replace(/,\s*(?:\\[ ,;:!]|\\q?quad|~)\s*|,\s+/g, " \\quad "); // ne decimalne vejice (2,5 ali 2{,}5)
  for (const src of [tex, text]) {
    try {
      const exprs = plottableFromText(`$${clean(src)}$`);
      if (exprs.length) return { exprs };
    } catch {}
  }
  return null;
}

const STATUS_CLASS = { verified: "ok", partial: "mid", numeric: "mid", unverified: "warn", wrong: "bad" };
const STATUS_ICON = { verified: "badge-check", partial: "circle-check", numeric: "circle-check", unverified: "circle-help", wrong: "circle-x" };

function renderSolution(box) {
  const r = S.result;
  const head = `
    <div class="card scan-problem">
      <div class="scan-problem-tex">${r ? math(r.problemTex, true) : problemTexOf(S.text)}</div>
      <button type="button" class="ghost icon-only" data-act="edit" aria-label="${esc(t("scan.edit"))}" title="${esc(t("scan.edit"))}">${icon("pencil")}</button>
    </div>
    ${S.goals?.length > 1 ? `<div class="chip-row scan-goals" role="tablist">${S.goals.map((g) => `<button type="button" role="tab" data-goal="${g}" class="${g === S.goal ? "active" : ""}" aria-selected="${g === S.goal}">${esc(t(`scan.goal.${g}`))}</button>`).join("")}</div>` : ""}`;
  if (!r) {
    box.innerHTML = `${head}
      <div class="card scan-ai-state" aria-live="polite">${S.ai?.loading ? `<span class="spinner"></span><p>${esc(t("scan.solvingAi"))}</p>` : `<p>${esc(S.ai?.error || t("scan.noSolve"))}</p>
        <div class="scan-actions">${S.ai?.retry ? `<button type="button" class="secondary" data-act="retry-ai">${icon("refresh-cw")}${esc(t("scan.retry"))}</button>` : ""}<button type="button" class="secondary" data-act="new">${icon("scan-line")}${esc(t("scan.new"))}</button><button type="button" class="primary" data-act="ask">${icon("message-circle")}${esc(t("scan.askAll"))}</button></div>`}</div>`;
    bindSolution(box);
    return;
  }
  const m = r.methods[Math.min(S.method, r.methods.length - 1)];
  const steps = m.steps;
  const shown = Math.min(S.shown, steps.length);
  const izvori = izvorOznak(steps, r.problemTex);
  // Pet statusov (public/scan/status.js); razlaga je vidno besedilo (na telefonu ni namigov ob prehodu z miško).
  const status = STATUSES.includes(r.status) ? r.status : r.verified ? "verified" : "unverified";
  // Pri »napačno« brez oznake »Rešil Evklid AI« (bi se brala kot »AI je rešil: napačno«); razlaga pove, da gre za odgovor AI.
  const badge = `${r.ai && status !== "wrong" ? `<span class="scan-badge ai">${icon("sparkles")}${esc(t("scan.st.ai"))}</span>` : ""}<span class="scan-badge ${STATUS_CLASS[status]}" data-status="${status}">${icon(STATUS_ICON[status])}${esc(t(`scan.st.${status}`))}</span>`;
  const tipKey = status === "wrong" && r.attempts > 1 ? "scan.st.wrongTipRetried" : status === "partial" && r.given ? "scan.st.partialGivenTip" : `scan.st.${status}Tip`;
  const note = `<p class="scan-status-note">${esc(t(tipKey))}${r.ai && status !== "wrong" && status !== "unverified" ? ` ${esc(t("scan.st.aiSteps"))}` : ""}</p>`;
  if (status === "wrong") {
    // Napačna rešitev se ne pokaže kot odgovor (ne rezultat ne koraki). Strežnik je že sam poskusil večkrat
    // (server/scan.js SOLVE_ATTEMPTS), zato učenca ne prosimo za nov poskus: ostane inštruktor.
    box.innerHTML = `${head}
    <section class="card scan-answer" aria-label="${esc(t("scan.answer"))}" data-ai-generated="true">
      <div class="scan-answer-head"><span class="scan-label">${esc(t("scan.answer"))}</span><span class="scan-badges">${badge}</span></div>
      ${note}
      <div class="scan-actions"><button type="button" class="secondary" data-act="new">${icon("scan-line")}${esc(t("scan.new"))}</button><button type="button" class="primary" data-act="ask">${icon("message-circle")}${esc(t("scan.askAll"))}</button></div>
    </section>
    ${S.ai?.loading ? `<div class="card scan-ai-state"><span class="spinner"></span><p>${esc(t("scan.solvingAi"))}</p></div>` : S.ai?.error ? `<p class="scan-err">${esc(S.ai.error)}</p>` : ""}`;
    bindSolution(box);
    return;
  }
  box.innerHTML = `${head}
    <section class="card scan-answer" aria-label="${esc(t("scan.answer"))}"${r.ai ? ' data-ai-generated="true"' : ""}>
      <div class="scan-answer-head"><span class="scan-label">${esc(t("scan.answer"))}</span><span class="scan-badges">${badge}</span></div>
      <div class="scan-answer-tex">${r.answer.key ? `<p>${esc(t(r.answer.key))}</p>` : ""}${answerTex(r.answer.tex)}</div>
      ${r.answer.approx ? `<div class="scan-approx">${math(r.answer.approx)}</div>` : ""}${status === "verified" && !r.ai ? "" : note}${r.ai && aio ? aio.opombaHtml(D.getStudent()?.settings, "resitev") : ""}
    </section>
    ${r.methods.length > 1 ? `<div class="scan-methods"><span class="scan-label">${esc(t("scan.method"))}</span><div class="seg" role="tablist">${r.methods.map((mm, i) => `<button type="button" role="tab" data-method="${i}" class="${i === S.method ? "active" : ""}" aria-selected="${i === S.method}" tabindex="${i === S.method ? 0 : -1}">${esc(mm.name || t(`scan.m.${mm.id}`))}</button>`).join("")}</div></div>` : ""}
    <section class="scan-steps" aria-label="${esc(t("scan.steps"))}"${r.ai ? ' data-ai-generated="true"' : ""}>
      <h2 class="scan-h2">${esc(t("scan.steps"))}</h2>
      <ol>${steps.slice(0, shown).map((s, i) => stepHtml(s, i, izvori[i])).join("")}</ol>
      ${
        shown < steps.length
          ? `<div class="scan-actions scan-more"><button type="button" class="text-btn" data-act="all">${esc(t("scan.all"))}</button><button type="button" class="primary" data-act="next">${icon("arrow-right")}${esc(t("scan.next"))} <span class="muted">${shown}/${steps.length}</span></button></div>`
          : ""
      }
    </section>
    ${r.numberLine ? `<section class="card scan-nl"><h2 class="scan-h2">${esc(t("scan.numberLine"))}</h2>${numberLineSvg(r.numberLine)}</section>` : ""}
    ${r.graph ? `<section class="card scan-graph"><div class="scan-graph-head"><h2 class="scan-h2">${esc(t("scan.graph"))}</h2><button type="button" class="ghost small" data-act="graph">${icon("maximize-2")}${esc(t("scan.openGraph"))}</button></div><div class="scan-graph-host"></div></section>` : ""}
    <div class="scan-actions scan-foot">
      ${r.ai ? "" : `<button type="button" class="secondary" data-act="retry-ai">${icon("sparkles")}${esc(t("scan.tryAi"))}</button>`}
      <button type="button" class="secondary" data-act="ask">${icon("message-circle")}${esc(t("scan.askAll"))}</button>
      <button type="button" class="primary" data-act="new">${icon("scan-line")}${esc(t("scan.new"))}</button>
    </div>
    ${S.ai?.loading ? `<div class="card scan-ai-state"><span class="spinner"></span><p>${esc(t("scan.solvingAi"))}</p></div>` : S.ai?.error ? `<p class="scan-err">${esc(S.ai.error)}</p>` : ""}`;
  bindSolution(box);
  if (r.graph) drawGraph(box.querySelector(".scan-graph-host"), r.graph, oznakaGrafa(r));
}

// from: vrstica, na katero uporabimo operacijo iz oznake (»x² < 4   / −4«); rezultat je pod njo (solvecore izvorOznak).
function stepHtml(s, i, from) {
  const why = s.why || s.whyText || s.whyTex;
  return `<li class="scan-step" style="--i:${i}">
    <div class="scan-step-head"><span class="scan-step-n" aria-hidden="true">${i + 1}</span><p class="scan-step-title"><span class="sr-only">${esc(t("scan.stepN", { n: i + 1 }))}: </span>${tr(s.title)}</p></div>
    ${
      s.note && from
        ? `<div class="scan-step-math scan-step-izvor"><div class="scan-step-from">${math(`\\displaystyle ${from}`)}<span class="scan-step-note">${math(s.note)}</span></div>${math(s.tex, true)}</div>`
        : `<div class="scan-step-math">${math(s.tex, true)}${s.note ? `<span class="scan-step-note">${math(s.note)}</span>` : ""}</div>`
    }
    <div class="scan-step-actions">
      ${why ? `<button type="button" class="text-btn" data-why="${i}" aria-expanded="false">${icon("lightbulb")}${esc(t("scan.why"))}</button>` : ""}
      <button type="button" class="text-btn" data-ask="${i}">${icon("message-circle")}${esc(t("scan.askStep"))}</button>
    </div>
    ${why ? `<div class="scan-why" hidden>${s.why ? `<p>${tr(s.why)}</p>` : ""}${(s.why2 || []).map((w) => `<p>${tr(w)}</p>`).join("")}${s.whyText ? `<p>${rich(s.whyText)}</p>` : ""}${s.whyTex ? math(s.whyTex, true) : ""}</div>` : ""}
  </li>`;
}

function bindSolution(box) {
  const on = (sel, fn) => box.querySelectorAll(sel).forEach((b) => b.addEventListener("click", fn));
  on('[data-act="edit"]', () => {
    S.mode = "confirm";
    S.note = null;
    render();
  });
  on("[data-goal]", (e) => {
    S.goal = e.currentTarget.dataset.goal;
    solveNow();
  });
  // Po render() (zamenja ves HTML) fokus ostane na izbrani metodi oziroma gre na prvi nov korak (AUDIT-303)
  const izberiMetodo = (i) => {
    S.method = i;
    S.shown = 1;
    render();
    $v()?.querySelector(`[data-method="${i}"]`)?.focus();
  };
  const fokusKorak = (i) => {
    const li = $v()?.querySelectorAll(".scan-step")[i];
    if (!li) return;
    li.tabIndex = -1;
    li.focus({ preventScroll: true });
    li.scrollIntoView({ block: "nearest", behavior: "smooth" });
  };
  on("[data-method]", (e) => izberiMetodo(Number(e.currentTarget.dataset.method)));
  box.querySelectorAll("[data-method]").forEach((b) =>
    b.addEventListener("keydown", (e) => {
      const n = S.result?.methods?.length || 0;
      const i = Number(b.dataset.method);
      const k = { ArrowRight: (i + 1) % n, ArrowLeft: (i - 1 + n) % n, Home: 0, End: n - 1 }[e.key];
      if (k === undefined || !n) return;
      e.preventDefault();
      izberiMetodo(k);
    }),
  );
  on('[data-act="next"]', () => {
    const prej = S.shown;
    S.shown++;
    render();
    fokusKorak(prej);
  });
  on('[data-act="all"]', () => {
    const prej = S.shown;
    S.shown = 999;
    render();
    fokusKorak(prej);
  });
  on("[data-why]", (e) => {
    const li = e.currentTarget.closest(".scan-step");
    const w = li.querySelector(".scan-why");
    w.hidden = !w.hidden;
    e.currentTarget.setAttribute("aria-expanded", String(!w.hidden));
  });
  on("[data-ask]", (e) => {
    const i = Number(e.currentTarget.dataset.ask);
    const s = S.result.methods[S.method].steps[i];
    // TeX spremenljivke naslova v $…$ kot na zaslonu (tr), sicer v klepet pride surov \log_{10}, \iff
    const title = typeof s.title === "string" ? s.title : t(s.title.k, Object.fromEntries(Object.entries(s.title.v || {}).map(([k, v]) => [k, dollars(v)])));
    D.askTutor(t("scan.askStepText", { problem: problemForChat(), n: i + 1, title, tex: dollars(s.tex) }));
  });
  on('[data-act="ask"]', () => D.askTutor(t("scan.askAllText", { problem: problemForChat(), answer: dollars(S.result?.answer?.tex) || "?" })));
  on('[data-act="new"]', () => {
    S.mode = "capture";
    S.result = null;
    setImage(null);
    S.problems = [];
    S.given = [];
    S.unclear = [];
    S.sought = "";
    S.text = "";
    S.goal = null;
    frame = tutorMode ? { ...TUTOR_FRAME } : { x: 0.06, y: 0.34, w: 0.88, h: 0.26 };
    render();
    $v()?.scrollIntoView({ block: "start" });
  });
  on('[data-act="retry-ai"]', () => solveAi());
  on('[data-act="graph"]', () => D.openGraph(grafMod ? grafMod.izraziZaKalkulator(S.result.graph, oznakaGrafa(S.result)) : S.result.graph.exprs));
}

// ---------- graf in številska premica ----------

// oznaka: rešitev naloge na grafu (interval ali točke na osi x, kot na številski premici; solvecore oznakaGrafa)
let grafMod = null; // public/scan/graf.js, naložen ob prvem grafu
async function drawGraph(host, g, oznaka = null) {
  if (!host) return;
  try {
    grafMod = await import("./graf.js");
    if (!host.isConnected) return;
    graphView?.destroy?.();
    graphView = grafMod.narisiGraf(host, g, oznaka, {
      label: (k) => t(`gc.poi.${k}`),
      fmt: (v) => String(Math.round(v * 1000) / 1000).replace(".", ","),
      axisFmt: (v, d) => v.toFixed(Math.max(0, d)).replace(".", ",").replace(/^-/, "−"),
    });
    graphView.canvas.setAttribute("aria-label", t("scan.graph"));
  } catch {
    host.closest(".scan-graph")?.remove();
  }
}

function numberLineSvg({ v, intervals }) {
  const pts = [];
  for (const iv of intervals) for (const e of [iv.lo, iv.hi, iv.point]) if (e != null) pts.push(e);
  const num = (e) => (typeof e.num === "function" ? e.num() : e.num);
  const texOf = (e) => (typeof e.tex === "function" ? e.tex() : e.tex);
  const vals = pts.map(num);
  let lo = vals.length ? Math.min(...vals) : -1;
  let hi = vals.length ? Math.max(...vals) : 1;
  if (hi - lo < 1e-9) {
    lo -= 2;
    hi += 2;
  }
  const pad = (hi - lo) * 0.45;
  lo -= pad;
  hi += pad;
  const W = 320;
  const X = (x) => 16 + ((x - lo) / (hi - lo)) * (W - 32);
  const y = 34;
  const segs = intervals
    .map((iv) => {
      if (iv.point) return "";
      const a = iv.lo == null ? 4 : X(num(iv.lo));
      const b = iv.hi == null ? W - 4 : X(num(iv.hi));
      return `<line x1="${a}" y1="${y}" x2="${b}" y2="${y}" class="nl-seg"/>${iv.lo == null ? `<path d="M10 ${y - 6} L2 ${y} L10 ${y + 6}" class="nl-seg-head"/>` : ""}${iv.hi == null ? `<path d="M${W - 10} ${y - 6} L${W - 2} ${y} L${W - 10} ${y + 6}" class="nl-seg-head"/>` : ""}`;
    })
    .join("");
  const dots = [];
  const labels = [];
  for (const iv of intervals) {
    const ends = iv.point ? [[iv.point, true]] : [[iv.lo, iv.loClosed], [iv.hi, iv.hiClosed]];
    for (const [e, closed] of ends) {
      if (e == null) continue;
      const x = X(num(e));
      dots.push(`<circle cx="${x}" cy="${y}" r="6" class="${closed ? "nl-closed" : "nl-open"}"/>`);
      labels.push(`<foreignObject x="${x - 40}" y="${y + 10}" width="80" height="34"><div xmlns="http://www.w3.org/1999/xhtml" class="nl-label">${math(texOf(e))}</div></foreignObject>`);
    }
  }
  const desc = intervals.length ? intervals.map((iv) => (iv.point ? `${v} = ${texOf(iv.point)}` : `${iv.lo != null ? texOf(iv.lo) : "−∞"} … ${iv.hi != null ? texOf(iv.hi) : "∞"}`)).join("; ") : "∅";
  return `<svg class="scan-nl-svg" viewBox="0 0 ${W} 80" role="img" aria-label="${esc(desc)}">
    <line x1="2" y1="${y}" x2="${W - 2}" y2="${y}" class="nl-axis"/>
    <path d="M${W - 10} ${y - 5} L${W - 2} ${y} L${W - 10} ${y + 5}" class="nl-axis"/>
    ${segs}${dots.join("")}${labels.join("")}
  </svg>`;
}

// ---------- zgodovina ----------

function history() {
  try {
    const h = JSON.parse(localStorage.getItem(HIST()) || "[]");
    return Array.isArray(h) ? h.slice(0, 12) : [];
  } catch {
    return [];
  }
}
function remember(r) {
  const h = history().filter((x) => x.text !== S.text || x.goal !== (S.goal || null));
  h.unshift({ text: S.text, goal: S.goal || null, ...(S.given.length ? { given: S.given } : {}), ...(S.sought ? { sought: S.sought } : {}), tex: r.problemTex, answer: r.answer?.key ? null : r.answer?.tex, at: Date.now() });
  try {
    localStorage.setItem(HIST(), JSON.stringify(h.slice(0, 12)));
  } catch {}
}
