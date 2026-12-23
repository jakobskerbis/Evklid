// »Pozabljeno geslo« in »Novo geslo« (povezava iz e-pošte). Iz account.js, naloži se šele ob uporabi.
import { t } from "./i18n-zasloni.js";
import { icon } from "./icons.js";
import { $, api, bindLinks, bindPasswordToggle, busy, continueFlow, esc, goAuth, lossList, lossOf, shell, showError, toast } from "./account.js";
import { zaslonZamenjan } from "./racun-ux.js";

export function renderForgot() {
  shell(`
    <h1>${esc(t("mob.forgot"))}</h1>
    <p class="muted">${esc(t("mob.forgotText"))}</p>
    <form method="post" id="auth-form" class="card form">
      <label>${esc(t("mob.email"))} <input name="email" type="email" required autocomplete="username"></label>
      <p class="form-error" hidden></p>
      <button class="primary" type="submit">${esc(t("mob.forgotSend"))}</button>
    </form>
    <p class="auth-links"><a href="#" data-go="login">${esc(t("mob.signIn"))}</a></p>`);
  bindLinks();
  $("#auth-form").addEventListener("submit", async (e) => {
    e.preventDefault();
    if (e.target.querySelector('button[type="submit"]')?.disabled) return;
    busy(e.target, true);
    try {
      const r = await api("/api/auth/forgot", { method: "POST", body: { email: e.target.email.value } });
      e.target.outerHTML = `<div class="card"><p role="status">${esc(t("mob.forgotSent"))}</p>${
        r.dev_reset_url ? `<p class="muted">Razvojni način (e-pošta ni nastavljena): <a href="${esc(r.dev_reset_url)}">nastavi geslo</a></p>` : ""
      }</div>`;
    } catch (err) {
      busy(e.target, false);
      showError(e.target, err);
    }
  });
}

export function renderReset(token) {
  shell(`
    <h1>${esc(t("mob.newPassword"))}</h1>
    <form method="post" id="auth-form" class="card form">
      <div id="reset-loss" class="warn" role="alert" hidden></div>
      <div class="pw-field">
        <label for="reset-password">${esc(t("mob.newPassword"))}</label>
        <div class="pw-row">
          <input id="reset-password" name="password" type="password" required minlength="8" autocomplete="new-password" aria-describedby="reset-password-hint">
          <button type="button" class="pw-toggle" aria-controls="reset-password" aria-pressed="false" aria-label="${esc(t("auth.showPassword"))}" title="${esc(t("auth.showPassword"))}">${icon("eye")}</button>
        </div>
        <p class="muted small" id="reset-password-hint">${esc(t("mob.passwordShort"))}</p>
      </div>
      <p class="form-error" role="alert" hidden></p>
      <button class="primary" type="submit">${esc(t("lock.save"))}</button>
      <button id="reset-cancel" class="ghost" type="button" hidden>${esc(t("reset.cancel"))}</button>
    </form>
    <p class="auth-links"><a href="#" data-go="forgot">${esc(t("reset.newLink"))}</a> · <a href="#" data-go="login">${esc(t("mob.signIn"))}</a></p>`);
  bindPasswordToggle($("#auth-form"));
  bindLinks();
  // AUDIT-135: na nepotrjenem računu novo geslo izbriše profile in shranjeno kodo (#747, #819). Zaslon to pove pred
  // shranjevanjem; gumb se glasi »Izbriši in shrani geslo«, »Prekliči« vodi na prijavo in ne spremeni ničesar.
  // Enter ali dotik potrdi izbris šele, ko je opozorilo na zaslonu vsaj sekundo.
  let warned = 0;
  const VIDNO_MS = 1000;
  let loss = lossOf("/api/auth/reset", token);
  const warn = (d) => {
    const box = $("#reset-loss");
    if (!d || !box || warned) return;
    warned = performance.now();
    box.innerHTML = `<p><b>${esc(t("reset.lossTitle"))}</b></p><p>${esc(t("reset.lossSave"))}</p>${lossList(d)}<p>${esc(t("reset.lossWhy"))} ${esc(t("reset.lossKeep"))}</p>`;
    box.hidden = false;
    $('#auth-form button[type="submit"]').textContent = t("reset.saveDelete");
    $('#auth-form button[type="submit"]').className = "danger";
    $("#reset-cancel").hidden = false;
    zaslonZamenjan(); // drugi dotik dvojnega dotika ne potrdi pravkar pokazanega izbrisa
  };
  loss.then(warn, () => {}); // brez odgovora vpraša znova ob oddaji
  $("#reset-cancel").addEventListener("click", () => goAuth("login"));
  $("#auth-form").addEventListener("submit", async (e) => {
    e.preventDefault();
    const f = e.target;
    if (f.querySelector('button[type="submit"]')?.disabled) return;
    busy(f, true);
    try {
      // Oddaja pred odgovorom strežnika: najprej opozorilo, shrani šele naslednji klik.
      // Ali je bilo opozorilo na zaslonu ob kliku (odgovor, ki pride med čakanjem, ga pokaže šele zdaj).
      const videno = warned && performance.now() - warned > VIDNO_MS;
      // Vprašanje o izbrisu ni uspelo: vpraša znova; če spet ne uspe, pokaže napako in ne shrani ničesar.
      const d = await loss.catch(() => (loss = lossOf("/api/auth/reset", token)));
      if (d && !videno) return busy(f, false), warn(d);
      await api("/api/auth/reset", { method: "POST", body: { token, password: f.password.value } });
      toast(`${t("reset.saved")} ✓`);
      await continueFlow();
    } catch (err) {
      busy(f, false);
      // 400 ob dovolj dolgem geslu: povezava ne velja več (strežnik to pove samo v slovenščini).
      showError(f, err.status === 400 && f.password.value.length >= 8 ? { message: t("reset.expired") } : err);
    }
  });
}
