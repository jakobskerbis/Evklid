// »Preveri se« v spletnem učbeniku: vpiši število in razvrsti (vrste z poljem type, public/preveri-se.js).
// Naloži se samo pri lekciji s takim vprašanjem (public/textbook.js), zato prvo odprtje aplikacije ne raste.
// Odziv je enak kot pri izbiri (»Pravilno!«, »Ni čisto tako.« z razlago »~«); prvi odgovor gre med šibke točke.
import { t } from "./i18n.js";
import { vnosAngleski, checkNumber, orderOk, orderHits, moveItem, placeItem } from "./preveri-se.js";

// Gumbi vsaj 44 px, deluje pri širini 360 px; slogi tu, ker jih drugje ni treba nalagati.
const CSS = `
.tb-vnos { display: flex; flex-wrap: wrap; align-items: center; gap: 8px; }
.tb-vnos input { flex: 1 1 8em; max-width: 14em; min-height: 44px; font-size: 1rem; }
.tb-vnos input.ok { border-color: var(--ok); }
.tb-vnos input.bad { border-color: var(--danger); }
.tb-vnos-enota { font-weight: 600; }
.tb-vnos button { min-height: 44px; }
.tb-vnos-prazno { margin: 4px 0; }
.tb-order-hint { margin: 0 0 6px; font-size: 0.92rem; }
.tb-checks ol.tb-order { list-style: none; padding: 0; margin: 0 0 8px; display: grid; gap: 6px; }
.tb-order-item { display: flex; align-items: stretch; gap: 4px; margin: 0; }
.tb-order-pick { flex: 1; min-width: 0; min-height: 44px; display: flex; align-items: center; justify-content: flex-start; gap: 10px; text-align: start; padding: 6px 10px; font-weight: 400; }
.tb-order-pick p { margin: 0; }
.tb-order-pick .katex { pointer-events: none; }
.tb-order-n { flex: none; width: 1.8em; height: 1.8em; border-radius: 50%; border: 2px dashed var(--border); display: inline-flex; align-items: center; justify-content: center; font-weight: 800; }
.tb-order-item.placed .tb-order-n { border-style: solid; border-color: var(--accent); background: var(--accent-soft); }
.tb-order-txt { min-width: 0; overflow-wrap: anywhere; }
.tb-order-mv { flex: none; width: 44px; min-height: 44px; padding: 0; display: inline-flex; align-items: center; justify-content: center; }
.tb-order-mv svg { width: 20px; height: 20px; }
.tb-order-up { display: inline-flex; transform: rotate(180deg); }
.tb-order-item.ok .tb-order-pick { border-color: var(--ok) !important; background: color-mix(in srgb, var(--ok) 15%, transparent) !important; }
.tb-order-item.bad .tb-order-pick { border-color: var(--danger) !important; border-style: dashed !important; }
.tb-order-mark { flex: none; margin-inline-start: auto; display: inline-flex; }
.tb-order-mark svg { width: 20px; height: 20px; }
.tb-order-item.ok .tb-order-mark { color: var(--ok); }
.tb-order-item.bad .tb-order-mark { color: var(--danger); }
.tb-order-actions { display: flex; flex-wrap: wrap; gap: 8px; }
.tb-order-actions button { min-height: 44px; }
.tb-order-mv:disabled, .tb-order-actions button:disabled { opacity: 0.4; cursor: default; }
`;
function addStyle() {
  if (document.getElementById("preveri-se-css")) return;
  const st = document.createElement("style");
  st.id = "preveri-se-css";
  st.textContent = CSS;
  document.head.appendChild(st);
}

const L = "abcdefgh";

/**
 * Dopolni vprašanja .tb-typed v korenu: vnos števila ali seznam za razvrščanje (interactive), sicer prazno črto
 * oziroma premešane elemente z rešitvijo pod »Rešitev«. h: { checks, interactive, R, esc, ic, send, fit }.
 */
export function oziviPreveri(root, h) {
  addStyle();
  const { R, esc } = h;
  const inline = (md) => R(md).replace(/^\s*<p>([\s\S]*)<\/p>\s*$/, "$1");
  const unitOf = (c) => (c.unit ? ` ${inline(c.unit)}` : "");
  for (const el of root.querySelectorAll(".tb-typed:not([data-ziv])")) {
    el.dataset.ziv = "1";
    const qi = Number(el.dataset.q);
    const c = h.checks[qi];
    const body = el.querySelector(".tb-typed-body");
    if (!c || !body) continue;
    if (!h.interactive) {
      body.innerHTML =
        c.type === "stevilo"
          ? `<p class="tb-vnos-prazno">${esc(t("tb.num.label"))}: ________${unitOf(c)}</p>
            <details><summary>${esc(t("task.solution"))}</summary>${inline(c.answer)}${unitOf(c)}${c.why ? ` ${R(c.why)}` : ""}</details>`
          : `<ol type="a">${c.shown.map((k) => `<li>${R(c.items[k])}</li>`).join("")}</ol>
            <details><summary>${esc(t("task.solution"))}</summary>${c.items.map((_, i) => `${L[c.shown.indexOf(i)]})`).join(" → ")} ${c.why ? R(c.why) : ""}</details>`;
      h.fit?.(body);
      continue;
    }
    if (c.type === "stevilo") numberItem(el, body, c, qi, h, unitOf, inline);
    else if (c.type === "razvrsti") orderItem(el, body, c, qi, h);
  }
}

function feedback(el, h, ok, html) {
  const why = el.querySelector(".tb-why");
  why.hidden = false;
  why.className = `tb-why fb ${ok ? "ok" : "bad"}`;
  // En otrok: .fb je flex, zato bi besedilo in odstavki razlage sicer stali v stolpcih.
  why.innerHTML = `<div>${html}</div>`;
  h.fit?.(why);
}
// Pravilen odgovor zaklene polje oziroma gumbe: kdor je bil na njih, gre na razlago (kot pri izbiri, AUDIT-304).
function naRazlago(body) {
  const why = body.querySelector(".tb-why");
  why.tabIndex = -1;
  why.focus({ preventScroll: true });
}
const tryAgain = (whyHtml) => `${t("mob.notQuite")} ${whyHtml ? `${whyHtml} ${t("tbk.tryAgain")}` : t("mob.thinkAgain")}`;
// Opomba brez sodbe: prava vrednost v nedovoljenem zapisu, neznana ali nedovoljena enota ali vnos, ki ni število.
function remarkHtml(r, c, esc, inline) {
  if (r.remark === "unit" || r.remark === "convert") return esc(t(`tb.num.${r.remark}`, { unit: "\u0000" })).replace("\u0000", inline(c.unit || "%"));
  if (r.remark) return esc(t(`tb.num.form.${r.remark}`));
  return esc(t("tb.num.empty"));
}

function numberItem(el, body, c, qi, h, unitOf, inline) {
  const { R, esc } = h;
  const label = esc(t("tb.num.label"));
  // Brez negativnih vrednosti zadošča številska tipkovnica telefona (nekatere nimajo minusa).
  const mode = c.value < 0 || c.wrong.some((w) => w.value < 0) ? "text" : "decimal";
  body.innerHTML = `<form class="tb-vnos" novalidate><input type="text" inputmode="${mode}" autocomplete="off" spellcheck="false" aria-label="${label}" placeholder="${label}">${
    c.unit ? `<span class="tb-vnos-enota">${unitOf(c).trim()}</span>` : ""
  }<button type="submit" class="primary">${esc(t("tb.quiz.check"))}</button></form><div class="tb-why" hidden aria-live="polite"></div>`;
  const form = body.querySelector("form");
  const input = form.querySelector("input");
  form.addEventListener("submit", (e) => {
    e.preventDefault();
    const r = checkNumber(c, input.value);
    // Brez sodbe (ni števila, zapis ali enota, ki je naloga ne dovoli; AUDIT-214, AUDIT-227): nič ne gre med šibke točke.
    if (r.empty) return feedback(body, h, false, remarkHtml(r, c, esc, inline));
    h.send(qi, { v: c.vir ? vnosAngleski(input.value) : input.value });
    input.classList.toggle("ok", r.ok);
    input.classList.toggle("bad", !r.ok);
    const why = r.note === "pct" ? esc(t("tb.num.pct", { typed: r.typed, is: r.is })) : c.wrong[r.wrong]?.why && R(c.wrong[r.wrong].why);
    feedback(body, h, r.ok, r.ok ? `${t("task.correctBang")} ${c.why ? R(c.why) : ""}` : tryAgain(why));
    if (!r.ok) return;
    const bil = form.contains(document.activeElement); // pred zaklepom, ker onemogočen element fokus izgubi
    form.querySelectorAll("input, button").forEach((x) => (x.disabled = true));
    if (bil) naRazlago(body);
  });
}

// Razvrsti: dotik elementa ga postavi na naslednje mesto (številka v krogu), puščici ga premakneta za eno mesto.
function orderItem(el, body, c, qi, h) {
  const { R, esc, ic } = h;
  const n = c.items.length;
  let order = c.shown.slice();
  let placed = 0;
  let done = false;
  let touched = false; // »Preveri« pred prvim dotikom ni odgovor (premešani red ni nikoli pravilen)
  let marks = null; // po preverjanju: kateri so na pravem mestu
  body.innerHTML = `<p class="muted tb-order-hint">${esc(t("tb.order.hint"))}</p><ol class="tb-order"></ol>
    <div class="tb-order-actions"><button type="button" class="primary tb-order-check">${esc(t("tb.quiz.check"))}</button><button type="button" class="ghost tb-order-reset">${esc(t("tb.order.reset"))}</button></div>
    <div class="tb-why" hidden aria-live="polite"></div>`;
  const list = body.querySelector(".tb-order");
  const checkBtn = body.querySelector(".tb-order-check");
  const resetBtn = body.querySelector(".tb-order-reset");
  const draw = (focus) => {
    list.innerHTML = order
      .map(
        (k, i) => `<li class="tb-order-item${i < placed ? " placed" : ""}${marks ? (marks[i] ? " ok" : " bad") : ""}">
          <button type="button" class="tb-order-pick" data-i="${i}"${done ? " disabled" : ""}><span class="tb-order-n" aria-hidden="true">${i < placed ? i + 1 : ""}</span><span class="tb-order-txt">${R(c.items[k])}</span>${
            marks ? `<span class="tb-order-mark">${ic(marks[i] ? "check" : "x")}</span>` : ""
          }</button>
          <button type="button" class="tb-order-mv" data-i="${i}" data-d="-1" aria-label="${esc(t("tb.order.up", { pos: i + 1 }))}"${done || i === 0 ? " disabled" : ""}><span class="tb-order-up">${ic("chevron-down")}</span></button>
          <button type="button" class="tb-order-mv" data-i="${i}" data-d="1" aria-label="${esc(t("tb.order.down", { pos: i + 1 }))}"${done || i === n - 1 ? " disabled" : ""}>${ic("chevron-down")}</button>
        </li>`,
      )
      .join("");
    h.fit?.(list);
    if (focus) list.querySelector(focus)?.focus();
  };
  list.addEventListener("click", (e) => {
    const b = e.target.closest("button");
    if (!b || done) return;
    const i = Number(b.dataset.i);
    marks = null;
    touched = true;
    if (b.classList.contains("tb-order-pick")) {
      ({ order, placed } = placeItem(order, placed, i));
      draw(`.tb-order-pick[data-i="${Math.min(placed, n - 1)}"]`);
    } else {
      const d = Number(b.dataset.d);
      order = moveItem(order, i, d);
      // Fokus ostane na isti puščici premaknjenega elementa (na robu na drugi, ker je ta onemogočena).
      const j = Math.max(0, Math.min(n - 1, i + d));
      draw(`.tb-order-mv[data-i="${j}"][data-d="${j === 0 ? 1 : j === n - 1 ? -1 : d}"]`);
    }
  });
  resetBtn.addEventListener("click", () => {
    if (done) return;
    placed = 0;
    marks = null;
    draw();
  });
  checkBtn.addEventListener("click", () => {
    if (!touched) return feedback(body, h, false, esc(t("tb.order.hint")));
    const ok = orderOk(c, order);
    h.send(qi, { order });
    marks = order.map((v, i) => v === i);
    done = ok;
    const bil = body.contains(document.activeElement);
    if (ok) {
      placed = n;
      checkBtn.disabled = true;
      resetBtn.disabled = true;
    }
    draw();
    feedback(body, h, ok, ok ? `${t("task.correctBang")} ${c.why ? R(c.why) : ""}` : `${esc(t("mob.notQuite"))} ${esc(t("tb.order.wrong", { ok: orderHits(order), all: n }))}`);
    if (ok && bil) naRazlago(body);
  });
  draw();
}
