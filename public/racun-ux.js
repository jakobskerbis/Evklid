// Drobne poti računa (docs/NACRT-UX-UI.md UX-115, 136, 140): obvestilo na naslednjem zaslonu, zaščita pred dvojnim
// dotikom ob menjavi zaslona in osnutek registracije. Brez uvozov: del prvega nalaganja (account.js).
const esc = (s) => String(s).replace(/[&<>"]/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" })[c]);

/** Sporočilo po registraciji (npr. koda vabila) stoji v besedilu naslednjega zaslona, ne čez njegova polja (UX-115). */
let besedilo = "";
export const obvestilo = {
  zapomni: (b) => (besedilo = b),
  html() {
    const b = besedilo;
    besedilo = "";
    return b ? `<p class="auth-note" role="status">${esc(b)}</p>` : "";
  },
};

/** Drugi dotik dvojnega dotika je po hitri menjavi zaslona pritisnil gumb na novem zaslonu (UX-136): dotik, ki je v pol
 *  sekunde po prejšnjem na istem mestu, zaslon pa se je med njima zamenjal, zato ne naredi nič. Miška in tipkovnica nista prizadeti. */
const DVOJNI_MS = 500;
const BLIZU_PX = 40;
let zadnji = null; // { t, x, y } zadnjega dotika
let zamenjan = -1; // čas zadnje menjave zaslona
export const jeDvojni = (e, prej, menjava) =>
  !!prej && menjava > prej.t && e.timeStamp - prej.t < DVOJNI_MS && Math.hypot(e.clientX - prej.x, e.clientY - prej.y) < BLIZU_PX;
export const zaslonZamenjan = () => (zamenjan = performance.now());
globalThis.addEventListener?.("click", (e) => {
  if (e.detail === 0 || (e.pointerType ? e.pointerType === "mouse" : !matchMedia("(pointer: coarse)").matches)) return; // klic click(), Enter, miška
  if (jeDvojni(e, zadnji, zamenjan)) e.preventDefault(), e.stopImmediatePropagation();
  zadnji = { t: e.timeStamp, x: e.clientX, y: e.clientY };
}, true);

/** Vpisano v registraciji preživi »Kaj je Evklid?« in Nazaj (UX-140): samo v tem zavihku, brez gesla in soglasij. */
const KLJUC = "evklid.registracija";
const POLJA = ["name", "email", "birth_date", "code"];
export const osnutek = {
  vezi(f) {
    try {
      const o = JSON.parse(sessionStorage.getItem(KLJUC) || "{}");
      for (const p of POLJA) if (o[p] && f[p] && !f[p].value) f[p].value = o[p];
    } catch {}
    f.addEventListener("input", () => {
      try {
        sessionStorage.setItem(KLJUC, JSON.stringify(Object.fromEntries(POLJA.map((p) => [p, f[p]?.value || ""]))));
      } catch {}
    });
  },
  pobrisi() {
    try {
      sessionStorage.removeItem(KLJUC);
    } catch {}
  },
};
