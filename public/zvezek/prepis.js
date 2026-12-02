// Zvezek: okence ob izboru z lasom (»Izračunaj«, »Nariši graf«) in plošča s prepisom (2. različica).
// Plošča ni modalno okno: Evklidova tipkovnica (public/tipkovnica.js) ostane pod njo uporabna, zapis na strani viden.
// Prepis je vedno natipkan in popravljiv, preden Evklid kaj zapiše na stran (načelo public/zvezek/evklid.js).
import { configureKeyboard, hideKeyboard } from "../tipkovnica-lena.js";
import { izracunaj, MAX_VNOS } from "./evklid.js";

// Okence ob izboru: postavi se nad izbor (ali pod njega, če zgoraj ni prostora), vedno na zaslonu.
export function ustvariOkenceIzbora(oder, { t, esc, icon, obIzberi }) {
  const el = document.createElement("div");
  el.className = "zv-izbor-okence";
  el.setAttribute("role", "toolbar");
  el.setAttribute("aria-label", t("zv.lasso"));
  el.hidden = true;
  el.innerHTML = `<button type="button" class="zv-izbor-gumb" data-namen="racun">${icon("calculator")}<span>${esc(t("zv.calc"))}</span></button><button type="button" class="zv-izbor-gumb" data-namen="graf">${icon("chart-spline")}<span>${esc(t("zv.graph"))}</span></button><button type="button" class="zv-gumb" data-namen="" aria-label="${esc(t("zv.close"))}" title="${esc(t("zv.close"))}">${icon("x")}</button>`;
  oder.append(el);
  // Dotik okenca ne sme začeti poteze na platnu pod njim.
  el.addEventListener("pointerdown", (e) => e.stopPropagation());
  el.addEventListener("click", (e) => {
    const b = e.target.closest("button[data-namen]");
    if (b) obIzberi(b.dataset.namen || null);
  });
  return {
    // r: okvir izbora na zaslonu (pogon.naZaslonu) ali null (skrij)
    postavi(r) {
      if (!r) return void (el.hidden = true);
      el.hidden = false;
      const w = el.offsetWidth, h = el.offsetHeight;
      const x = Math.max(8, Math.min(r.vw - w - 8, r.x + r.w / 2 - w / 2));
      let y = r.y - h - 14;
      if (y < 8) y = Math.min(r.vh - h - 8, r.y + r.h + 14);
      el.style.transform = `translate(${Math.round(x)}px, ${Math.round(Math.max(8, y))}px)`;
    },
    unici: () => el.remove(),
  };
}

// Plošča s prepisom. odpri({ namen, berem, vnos, sporocilo, obstojec }) → Promise { dejanje: "racun" | "graf" |
// "odstrani" | null, vnos }. berem: Promise prepisa ({ text, message }), med branjem plošča kaže »Berem zapis …«.
export function ustvariPloscoPrepisa(koren, { t, esc, icon, izrisiTex, comma }) {
  let odprta = null; // { razresi, el }
  const zapri = (rezultat) => {
    if (!odprta) return;
    const { razresi, el } = odprta;
    odprta = null;
    hideKeyboard();
    el.remove();
    razresi(rezultat);
  };
  function odpri({ namen = "racun", berem = null, vnos = "", obstojec = null } = {}) {
    zapri({ dejanje: null });
    return new Promise((razresi) => {
      const el = document.createElement("section");
      el.className = "zv-prepis";
      el.setAttribute("aria-labelledby", "zv-prepis-naslov");
      el.innerHTML = `<div class="zv-prepis-glava"><h2 id="zv-prepis-naslov">${esc(t(obstojec ? "zv.editTitle" : "zv.readTitle"))}</h2><button type="button" class="zv-gumb" data-zapri aria-label="${esc(t("zv.close"))}" title="${esc(t("zv.close"))}">${icon("x")}</button></div>
        <p class="zv-prepis-stanje muted" role="status" aria-live="polite"></p>
        <label class="zv-prepis-polje"><span class="sr-only">${esc(t("zv.readField"))}</span><input type="text" maxlength="${MAX_VNOS}" autocomplete="off" autocapitalize="off" spellcheck="false" enterkeyhint="done"></label>
        <div class="zv-prepis-predogled" aria-live="polite"><span class="zv-prepis-vnos"></span><span class="zv-prepis-rez"></span></div>
        <div class="zv-prepis-gumbi">
          ${obstojec ? `<button type="button" class="ghost zv-odstrani" data-dejanje="odstrani">${icon("trash-2")}<span>${esc(t("zv.remove"))}</span></button>` : ""}
          <button type="button" class="${namen === "graf" ? "primary" : "secondary"}" data-dejanje="graf" disabled>${icon("chart-spline")}<span>${esc(t("zv.graph"))}</span></button>
          <button type="button" class="${namen === "graf" ? "secondary" : "primary"}" data-dejanje="racun" disabled>${icon("calculator")}<span>${esc(t("zv.write"))}</span></button>
        </div>`;
      koren.append(el);
      odprta = { razresi, el };
      const polje = el.querySelector("input");
      const stanje = el.querySelector(".zv-prepis-stanje");
      const vnosEl = el.querySelector(".zv-prepis-vnos");
      const rezEl = el.querySelector(".zv-prepis-rez");
      const gRacun = el.querySelector('[data-dejanje="racun"]');
      const gGraf = el.querySelector('[data-dejanje="graf"]');
      configureKeyboard(polje, { math: true, parsed: true, layers: ["num", "fx", "sym", "abc"], start: "num", enter: "go", enterText: t("zv.ok"), onEnter: () => potrdi() });
      let zadnji = null;
      let st = 0;
      async function osvezi() {
        const moj = ++st;
        const besedilo = polje.value;
        const r = besedilo.trim() ? await izracunaj(besedilo, { comma }).catch(() => null) : null;
        if (moj !== st || !odprta || odprta.el !== el) return;
        zadnji = r;
        vnosEl.innerHTML = r?.tex ? izrisiTex(r.tex) : "";
        rezEl.innerHTML = r?.rez ? izrisiTex(r.rez) : "";
        const napaka = besedilo.trim() && r?.napaka ? t(r.napaka.kljuc, r.napaka.vars || {}) : "";
        stanje.textContent = napaka || (besedilo.trim() ? "" : t("zv.typeIt"));
        stanje.classList.toggle("zv-prepis-napaka", !!napaka && !!besedilo.trim());
        gRacun.disabled = !r?.rez;
        gGraf.disabled = !r?.graf;
      }
      let casovnik = 0;
      polje.addEventListener("input", () => {
        clearTimeout(casovnik);
        casovnik = setTimeout(osvezi, 120);
      });
      function potrdi(dejanje) {
        const d = dejanje || (namen === "graf" && !gGraf.disabled ? "graf" : !gRacun.disabled ? "racun" : !gGraf.disabled ? "graf" : null);
        if (!d) return;
        if (d !== "odstrani" && (d === "racun" ? gRacun.disabled : gGraf.disabled)) return;
        zapri({ dejanje: d, vnos: polje.value.trim().slice(0, MAX_VNOS), izracun: zadnji });
      }
      el.addEventListener("click", (e) => {
        const b = e.target.closest("button");
        if (!b) return;
        if (b.hasAttribute("data-zapri")) return zapri({ dejanje: null });
        if (b.dataset.dejanje) potrdi(b.dataset.dejanje);
      });
      el.addEventListener("keydown", (e) => {
        if (e.key === "Escape") zapri({ dejanje: null });
        else if (e.key === "Enter" && e.target === polje) (e.preventDefault(), potrdi());
      });
      const zacni = (besedilo) => {
        polje.value = besedilo || "";
        osvezi();
        polje.focus({ preventScroll: true });
      };
      if (!berem) return zacni(vnos);
      polje.disabled = true;
      stanje.textContent = t("zv.reading");
      el.classList.add("zv-berem");
      berem.then(
        (r) => {
          if (!odprta || odprta.el !== el) return;
          polje.disabled = false;
          el.classList.remove("zv-berem");
          zacni(r?.text || "");
          if (!r?.text) stanje.textContent = r?.message || t("zv.readFail");
        },
        (e) => {
          if (!odprta || odprta.el !== el) return;
          polje.disabled = false;
          el.classList.remove("zv-berem");
          zacni("");
          stanje.textContent = e?.message || t("zv.readFail");
          stanje.classList.add("zv-prepis-napaka");
        },
      );
    });
  }
  return { odpri, zapri: () => zapri({ dejanje: null }), get odprta() {
    return !!odprta;
  } };
}
