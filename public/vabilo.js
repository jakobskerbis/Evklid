// Stran /vabilo (j 2026-11-15, 4. korak načrta pilota): koda iz povezave (?koda=…) ali vpisana, preverjanje
// POST /api/vabilo (server/vabila.js). Veljavna koda: dobrodošlica pilota in en gumb »Ustvari račun« (registracija
// z virom pilot, public/vir.js → students.vir). Koda ostane v tem brskalniku (localStorage evklid.vabilo), registracija
// (public/account.js) jo pošlje kot invite: po potrditvi e-naslova je račun samodejno v pilotu (#751, server/vabila.js).
import { t, locale } from "./i18n.js";

export const KEY = "evklid.vabilo";
// Hash #registracija odpre obrazec za nov račun (public/account.js AUTH_HASH). Brez poizvedbe: account.js ob
// poizvedbi naslov počisti skupaj s hashem, ?koda= pa bi bila koda razreda. Vir »pilot« zato zapišemo tukaj.
export const REGISTER = "/#registracija";
export const SOURCE = "pilot";

const $ = (s) => document.querySelector(s);
const esc = (s) => String(s ?? "").replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[c]);
const form = $("#vab-form");
const input = $("#vab-koda");
const out = $("#vab-out");
const btn = form.querySelector("button");

document.title = t("vab.docTitle");
if (document.documentElement.dir === "rtl") $("#vab-home").textContent = "→ Evklid";

const fmtDay = (d) => new Date(`${d}T12:00:00`).toLocaleDateString(locale(), { day: "numeric", month: "numeric", year: "numeric" });
const remember = (code) => {
  try {
    localStorage.setItem(KEY, code);
  } catch {}
};

// Vir za analitiko rasti (public/vir.js, prvi vir velja). Modul se naloži šele zdaj, ko ?koda= ni več v naslovu,
// sicer bi ga ob uvozu zapisal kot »razred«.
const markSource = () => import("./vir.js").then((m) => m.captureSource(`?vir=${SOURCE}`)).catch(() => {});

function showOk(day) {
  markSource();
  form.hidden = true;
  out.innerHTML = `<div class="card vab-ok">
    <h2>${esc(t("vab.okTitle"))}</h2>
    <h3>${esc(t("vab.getTitle"))}</h3>
    <ul><li>${esc(t("vab.get1", { date: fmtDay(day) }))}</li><li>${esc(t("vab.get2"))}</li></ul>
    <h3>${esc(t("vab.askTitle"))}</h3>
    <ul><li><b>${esc(t("vab.ask0"))}</b></li><li>${esc(t("vab.ask1"))}</li><li>${esc(t("vab.ask2", { tab: t("nav.me"), btn: t("fb.cardBtn") }))}</li></ul>
    <a class="btn-primary" id="vab-create" href="${REGISTER}">${esc(t("vab.create"))}</a>
    <p class="muted small">${esc(t("vab.adult"))} ${esc(t("vab.confirm"))}</p>
  </div>`;
  $("#vab-create").focus({ preventScroll: true });
}

// Naslov k besedilu; porabljena koda (#751) vodi na prijavo, neznana na navadno registracijo.
const BAD_TITLE = { "vab.badText": "vab.badTitle", "vab.usedText": "vab.usedTitle" };
function showBad(key) {
  const link = key === "vab.badText" ? ["/#registracija", "vab.register"] : key === "vab.usedText" ? ["/#prijava", "vab.login"] : null;
  out.innerHTML = `<div class="card vab-bad" role="alert">
    <h2>${esc(t(BAD_TITLE[key] || "vab.errTitle"))}</h2>
    <p>${esc(t(key))}</p>
    ${link ? `<p><a href="${link[0]}">${esc(t(link[1]))}</a></p>` : ""}
  </div>`;
}

async function check(code) {
  code = String(code || "").trim();
  if (!code) {
    out.innerHTML = `<p class="vab-hint">${esc(t("vab.enter"))}</p>`;
    return input.focus();
  }
  btn.disabled = true;
  btn.textContent = t("vab.checking");
  try {
    const res = await fetch("/api/vabilo", { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ koda: code }) });
    const r = await res.json().catch(() => ({}));
    // tooMany: preveč napačnih kod s tega naslova (15 min); busy: skupna meja napačnih kod, brez obljube časa.
    if (res.status === 429) return showBad(r.busy ? "vab.busy" : "vab.tooMany");
    if (!res.ok) return showBad("vab.error");
    if (!r.ok) return showBad(r.used ? "vab.usedText" : "vab.badText");
    remember(code.toLowerCase());
    showOk(r.do);
  } catch {
    showBad("vab.error");
  } finally {
    btn.disabled = false;
    btn.textContent = t("vab.check");
  }
}

form.addEventListener("submit", (e) => {
  e.preventDefault();
  check(input.value);
});

// Koda iz povezave: v polje, iz naslova ven (ni je v zgodovini ali v povezavi, ki bi jo kdo delil naprej), preveri.
const q = new URLSearchParams(location.search);
const fromLink = (q.get("koda") || "").slice(0, 64);
if (fromLink) {
  q.delete("koda");
  history.replaceState(null, "", location.pathname + (q.size ? `?${q}` : "") + location.hash);
  input.value = fromLink;
  check(fromLink);
}
