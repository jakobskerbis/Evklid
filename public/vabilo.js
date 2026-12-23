// Stran /vabilo (j 2026-11-15, 4. korak načrta pilota): koda iz povezave (?koda=…) ali vpisana, preverjanje
// POST /api/vabilo (server/accounts/vabila.js). Veljavna koda: dobrodošlica pilota in en gumb »Ustvari račun« (registracija
// z virom pilot, public/vir.js → students.vir). Koda ostane v tem brskalniku (localStorage evklid.vabilo), registracija
// (public/account.js) jo pošlje kot invite: po potrditvi e-naslova je račun samodejno v pilotu (#751, server/accounts/vabila.js).
// Prijavljen račun (ne gost, AUDIT-138, j 1. 12. 2026): namesto »Ustvari račun« gumb »Pridruži se pilotu«, ki kodo pošlje
// na isto pot kot vpis kode v Računu (POST /api/account/promo, server/accounts/poti-racun.js joinPilotByCode).
import { t, locale } from "./i18n.js";
import { zavrzi } from "./odgovor.js";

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

const fmtDay = (d) => new Date(`${d}T12:00:00`).toLocaleDateString(locale(), { day: "numeric", month: "numeric", year: "numeric" }).replace(/ /g, "\u00a0"); // datum se ne prelomi (UX-163)
const remember = (code) => {
  try {
    localStorage.setItem(KEY, code);
  } catch {}
};

// Vir za analitiko rasti (public/vir.js, prvi vir velja). Modul se naloži šele zdaj, ko ?koda= ni več v naslovu,
// sicer bi ga ob uvozu zapisal kot »razred«.
const markSource = () => import("./vir.js").then((m) => m.captureSource(`?vir=${SOURCE}`)).catch(() => {});

// Prijavljen račun (ne gost) ali null: brez računov, brez seje ali gost ostane registracija.
const account = fetch("/api/account/status")
  .then((r) => (r.ok ? r.json() : (zavrzi(r), null))) // 401 brez seje: telo zavržemo
  .then((s) => (s?.logged_in && s.parent && !s.parent.guest && s.parent.email ? s.parent : null))
  .catch(() => null);

async function showOk(day, code) {
  const me = await account;
  if (!me) markSource();
  form.hidden = true;
  const action = me
    ? `<button class="primary" id="vab-join" type="button">${esc(t("vab.join"))}</button>
    <p class="muted small">${esc(t("vab.joinAs", { email: me.email }))}</p>`
    : `<a class="btn-primary" id="vab-create" href="${REGISTER}">${esc(t("vab.create"))}</a>
    <p class="muted small">${esc(t("vab.adult"))} ${esc(t("vab.confirm"))}</p>`;
  out.innerHTML = `<div class="card vab-ok">
    <h2>${esc(t("vab.okTitle"))}</h2>
    <h3>${esc(t("vab.getTitle"))}</h3>
    <ul><li>${esc(t("vab.get1", { date: fmtDay(day) }))}</li><li>${esc(t("vab.get2"))}</li></ul>
    <h3>${esc(t("vab.askTitle"))}</h3>
    <ul><li><b>${esc(t("vab.ask0"))}</b></li><li>${esc(t("vab.ask1"))}</li><li>${esc(t("vab.ask2", { tab: t("nav.me"), btn: t("fb.cardBtn") }))}</li></ul>
    ${action}
  </div>`;
  if (!me) return $("#vab-create").focus({ preventScroll: true });
  const b = $("#vab-join");
  b.addEventListener("click", () => join(code, b));
  b.focus({ preventScroll: true });
}

// Izid vključitve s kodo (strežnik: joined, member, pending = čaka potrditev e-naslova, birth = čaka datum rojstva).
const JOINED = { joined: "vab.joinedText", member: "vab.memberText", pending: "vab.regPending", birth: "vab.joinBirth" };
const JOIN_BAD = { used: "vab.joinUsed", ended: "vab.joinEnded", minor: "vab.joinMinor", removed: "vab.joinRemoved" };
async function join(code, b) {
  b.disabled = true;
  b.textContent = t("vab.checking");
  try {
    const res = await fetch("/api/account/promo", { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ code }) });
    const r = await res.json().catch(() => ({}));
    if (res.status === 429) return showBad(r.busy ? "vab.busy" : "vab.tooMany");
    if (!res.ok) return JOIN_BAD[r.invite] ? showBad(JOIN_BAD[r.invite]) : showBad("vab.error", r.error);
    out.innerHTML = `<div class="card vab-ok" role="status">
      <h2>${esc(t(r.invite === "joined" || r.invite === "member" ? "vab.joinedTitle" : "vab.okTitle"))}</h2>
      <p>${esc(t(JOINED[r.invite] || "vab.joinedText", { date: fmtDay(r.do) }))}</p>
      <a class="btn-primary" id="vab-open" href="/">${esc(t("vab.open"))}</a>
    </div>`;
    $("#vab-open").focus({ preventScroll: true });
  } catch {
    showBad("vab.error");
  }
}

// Naslov k besedilu; porabljena koda (#751) vodi na prijavo, neznana na navadno registracijo.
const BAD_TITLE = { "vab.badText": "vab.badTitle", "vab.usedText": "vab.usedTitle", "vab.joinUsed": "vab.usedTitle" };
function showBad(key, text = "") {
  const link = key === "vab.badText" ? ["/#registracija", "vab.register"] : key === "vab.usedText" ? ["/#prijava", "vab.login"] : null;
  out.innerHTML = `<div class="card vab-bad" role="alert">
    <h2>${esc(t(BAD_TITLE[key] || "vab.errTitle"))}</h2>
    <p>${esc(text || t(key))}</p>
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
    if (!r.ok) {
      try {
        // Shranjena koda, ki ne velja več, se ob naslednjem obisku ne preverja znova (šteje med napačne kode naslova).
        if (localStorage.getItem(KEY)?.toLowerCase() === code.toLowerCase()) localStorage.removeItem(KEY);
      } catch {}
      return showBad(r.used ? "vab.usedText" : "vab.badText");
    }
    remember(code.toLowerCase());
    await showOk(r.do, code);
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
} else {
  // Nazaj z registracije: naslov je že brez kode, shranjena pa še velja (po registraciji jo account.js pobriše) (UX-162).
  let saved = "";
  try {
    saved = localStorage.getItem(KEY) || "";
  } catch {}
  if (saved) (input.value = saved), check(saved);
}
