// Stikalo starša v zavihku Račun (j 9. 12. 2026, »Izklop za <15, starš vklopi«): »Dovoli iskanje po rokopisu« v Zvezku
// za profile mlajše od 15 let, privzeto izklopljeno (server/zvezek.js /api/account/zvezek-iskanje). Vzor: glas pri
// ustnem (public/ustno/starsi.js). Kartica se naloži samo računu z Zvezkom (racun.js, status.zvezek) in pokaže le, ko ima profil pod 15 let.
import { currentLang } from "../i18n.js";
import { uiChain, LIVE_UI_LANGUAGES } from "../i18n/languages.js";
import { icon } from "../icons.js";

const esc = (s) => String(s ?? "").replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[c]);
// Besedila Zvezka (sl.js) se naložijo šele, ko ima račun Zvezek (pot obstaja).
async function besedila() {
  const SL = (await import("./sl.js")).default;
  const code = uiChain(currentLang()).find((c) => LIVE_UI_LANGUAGES.includes(c));
  if (!code || code === "sl") return SL;
  try {
    const r = await fetch(`/zvezek/i18n/${code}.json`);
    return r.ok ? { ...SL, ...(await r.json()) } : SL;
  } catch {
    return SL;
  }
}

export async function karticaIskanja(el, api, { zame = false } = {}) {
  if (!el || zame) return; // »Zame«: imetnik je star vsaj 15 let, dovoljenje ni potrebno
  let r, d;
  try {
    r = await api("/api/account/zvezek-iskanje");
    d = await besedila();
  } catch {
    return; // račun brez Zvezka: pot ne obstaja
  }
  if (!el.isConnected || !r?.profili?.some((p) => p.pod15)) return;
  const t = (k) => d[k] ?? k;
  el.innerHTML = `<div class="card zv-starsi">
    <h2>${icon("search")} ${esc(t("zv.parent.title"))}</h2>
    <p class="muted">${esc(t("zv.parent.desc"))}</p>
    ${r.profili
      .map((p) =>
        p.pod15
          ? `<label class="check"><input type="checkbox" data-zv-iskanje="${p.id}" ${p.dovoljeno ? "checked" : ""}><span><b dir="auto">${esc(p.ime)}</b>: ${esc(t("zv.parent.allow"))}</span></label>`
          : `<p><b dir="auto">${esc(p.ime)}</b>: ${esc(t("zv.parent.over15"))}</p>`,
      )
      .join("")}
    <p class="muted small" role="status" aria-live="polite"></p>
  </div>`;
  const status = el.querySelector('[role="status"]');
  el.querySelectorAll("[data-zv-iskanje]").forEach((cb) =>
    cb.addEventListener("change", async () => {
      cb.disabled = true;
      try {
        await api("/api/account/zvezek-iskanje", { method: "POST", body: { student_id: Number(cb.dataset.zvIskanje), dovoli: cb.checked } });
        status.textContent = t("zv.parent.saved");
      } catch (e) {
        cb.checked = !cb.checked;
        status.textContent = e?.message || "";
      } finally {
        cb.disabled = false;
      }
    }),
  );
}
