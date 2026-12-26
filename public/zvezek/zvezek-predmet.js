// Zvezek, del urejevalnika (iz zvezek.js odpriZvezek): element živega predmeta na strani (račun, graf, tabela, naloga,
// vaja …), naloga s točkovnikom in podobna naloga. Stanje urejevalnika pride prek ur (getterji v zvezek.js).
import { currentLang } from "../i18n.js";
import { uiChain, LIVE_UI_LANGUAGES } from "../i18n/languages.js";
import { icon } from "../icons.js";
import { barvaHex, mereStrani, obseg, jeNeskoncna } from "./poteza.js";
import { crniloNaTemnem } from "./stran.js";
import { okence } from "./knjiznica.js";
import { izrisiKorak, izrisiNamig, spremenljivkeNa, izrisiTabelo, izrisiGraf, izrisiTisk, izrisiRacun, zahtevajPodobno, MAX_VNOS, noviId } from "./evklid.js";
import { vrstaPapirja, KARO, CRTE } from "./oblike.js";
import { izrisiPovezavo } from "./povezave.js";
import { izrisiOznako } from "./oznake.js";
import { htmlVaje, htmlFotoNaloge, najdiNalogo, htmlNaloge, htmlResitveVaje, poravnajVrstice, htmlTockovnika, kljucDela, stejDel, vsotaTock } from "./naloga.js";

// mere za izris živih predmetov (desni in spodnji rob, zgornji rob y0): neskončna tabla svoj obseg
const mereZaPredmete = (stran) => (jeNeskoncna(stran) ? { mere: obseg(stran).slice(2), y0: obseg(stran)[1] } : { mere: mereStrani(stran), y0: 0 });

export function ustvariPredmete(ur) {
  // Tisk ima celo stran, tudi prirejanja z drugih listov in iz kosov, ki jih urejevalnik ni naložil.
  const stranPredmeta = (p, za) => za.stran ?? ur.strani.find((st) => st.predmeti?.includes(p));
  // za.tisk: izvoz v PDF (ostrina 2 tudi na zaslonu z dpr 1)
  function ustvariPredmet(p, za = {}) {
    const q = za.tisk ? 2 : Math.min(2, Math.max(1, devicePixelRatio || 1));
    const el = document.createElement("div");
    let gotovo;
    el.dataset.pid = p.id; // drsnik po zapisu najde svoj novi element (fokus s tipkovnice)
    el.setAttribute("role", "img");
    el.setAttribute("aria-label", p.vrsta === "korak" ? `${p.pred} → ${p.vnos}` : p.vnos);
    if (p.vrsta === "korak") {
      gotovo = izrisiKorak(el, p, { t: ur.t })
        .then((s) => el.setAttribute("aria-label", `${p.pred} → ${p.vnos}: ${s ? ur.t(`zv.step.${s}`) : ur.t("zv.step.unknown")}`))
        .catch(() => (el.dataset.ok = "0"));
    } else if (p.vrsta === "namig") {
      const predloga = stranPredmeta(p, za)?.predloga;
      izrisiNamig(el, p, { vrstica: vrstaPapirja(predloga) === "karo" ? KARO : vrstaPapirja(predloga) === "crte" ? CRTE : 0 });
    } else if (p.vrsta === "oznaka") {
      izrisiOznako(el, p, { t: ur.t, icon });
    } else if (p.vrsta === "povezava") {
      // povezava (funkcija 24): dotik skoči na stran ali odpre lekcijo ob zvezku
      izrisiPovezavo(el, p, { t: ur.t, esc: ur.esc, icon, strani: ur.strani });
      if (!za.tisk) {
        // radirka (tudi zadnji del pisala) in pisalo s peresom ali označevalcem gredo skozi na stran: pika ob znački
        // ostane zapisana, radirka značko zbriše; povezavi sledijo laso, prst in miška
        let skozi = false;
        let dol = null; // mesto pritiska: vlek čez značko ni dotik
        for (const d of ["pointerdown", "touchstart"])
          el.addEventListener(
            d,
            (e) => {
              if (!e.target.closest?.("button")) return;
              if (d === "pointerdown") {
                dol = [e.clientX, e.clientY];
                const o = ur.orodja?.nastavitve().orodje;
                skozi = o === "radirka" || (e.buttons & 32) !== 0 || (e.pointerType === "pen" && o !== "laso");
              }
              if (skozi) return;
              if ((e.type === "touchstart" || e.pointerType === "touch") && ur.pogon.peroNedavno()) return e.preventDefault();
              e.stopPropagation();
            },
            { passive: false },
          );
        el.addEventListener("click", (e) => {
          const b = e.target.closest("[data-zv-povezava]");
          const vlek = e.detail > 0 && dol && Math.hypot(e.clientX - dol[0], e.clientY - dol[1]) > 12;
          if (b && !(skozi && e.detail > 0) && !vlek) ur.sledi(p);
          skozi = false;
          dol = null;
        });
      }
    } else if (p.vrsta === "naloga") {
      el.style.width = `${p.w}px`;
      el.setAttribute("role", "group");
      gotovo = izrisiNalogo(el, p);
    } else if (p.vrsta === "vaja") {
      el.style.width = `${p.w}px`;
      el.style.height = `${p.h}px`;
      el.setAttribute("role", "group");
      el.setAttribute("aria-label", `${ur.t("zv.similar.title")}: ${p.vnos}`);
      const narisi = () => (el.innerHTML = vMerilu(p, htmlVaje(p, { rich: ur.bogato, esc: ur.esc, t: ur.t, gumbi: !ur.samoBranje && !za.tisk })));
      narisi();
      gotovo = ur.katex.then(narisi).then(() => poravnajNalogo(el, p));
      gumbiNaPredmetu(el);
      el.addEventListener("click", (e) => {
        if (e.target.closest("[data-v-resitev]")) pokaziResitevVaje(p).catch((err) => ur.c.napaka(err));
        if (e.target.closest("[data-v-se]")) podobnaNaloga({ tema: p.tema }).catch((err) => ur.c.napaka(err));
      });
    } else if (p.vrsta === "foto") {
      el.style.width = `${p.w}px`;
      el.style.height = `${p.h}px`;
      el.setAttribute("role", "group");
      const narisi = () => (el.innerHTML = vMerilu(p, htmlFotoNaloge(p, { rich: ur.bogato, esc: ur.esc, t: ur.t })));
      narisi();
      gotovo = ur.katex.then(narisi).then(() => poravnajNalogo(el, p));
    } else if (p.vrsta === "tabela") {
      el.style.width = `${p.w}px`;
      el.style.height = `${p.h}px`;
      const st = stranPredmeta(p, za);
      gotovo = spremenljivkeNa(st?.predmeti, p)
        .then((vars) => izrisiTabelo(el, p, { q, vars, mreza: vrstaPapirja(st?.predloga) === "karo" ? KARO : 0 }))
        .catch(() => (el.dataset.ok = "0"));
    } else if (p.vrsta === "graf") {
      el.style.width = `${p.w}px`;
      el.style.height = `${p.h}px`;
      // na karu se okno grafa poravna na kvadratke strani (cela števila na črtah, kot narisano v zvezek)
      const st = stranPredmeta(p, za);
      const mreza = vrstaPapirja(st?.predloga) === "karo" ? KARO : 0;
      // spremenljivke s strani nad grafom (a = 5)
      const drsniki = !ur.samoBranje && !za.tisk; // 3D ploskev pusti prostor za drsnika pogleda le, ko sta na grafu
      const moznosti = (vars) => ({ label: ur.label, q, mreza, vars, drsniki });
      gotovo = spremenljivkeNa(st?.predmeti, p)
        .then(async (vars) => {
          const r = await izrisiGraf(el, p, moznosti(vars));
          if (!za.tisk) ur.tockeGrafov.set(p, r?.tocke || []);
          // 3D ploskev (ideja 39): drsnika zasuka in nagiba; med vlečenjem ostrina 1 (sproti tudi na iPadu)
          if (r?.ploskev) {
            el.setAttribute("aria-label", ur.t("zv.graph3d.aria", { vnos: p.vnos }));
            if (r.r3 && drsniki) ur.dodajDrsnike(el, p, { a: r.r3[0], e: r.r3[1] }, (v) => izrisiGraf(el, { ...p, r3: [Math.round(v.a), Math.round(v.e)] }, { ...moznosti(vars), q: 1 }), { pogled: true });
            return;
          }
          // označene točke tudi za bralnik zaslona; data-tocke = ključi in mesta (za preizkus dotika)
          const oznacene = (r?.tocke || []).filter((t) => p.oz?.includes(t.k)).map((t) => t.zapis);
          if (oznacene.length) el.setAttribute("aria-label", `${p.vnos}: ${oznacene.join(" ")}`);
          el.dataset.tocke = (r?.tocke || []).map((t) => `${t.k}:${Math.round(t.px)},${Math.round(t.py)}`).join(" ");
          // med vlečenjem: isto okno (osi ne skačejo) in ostrina 1, da je sproti tudi na iPadu; točke se premaknejo
          // (teme ostane teme), dotik zadene, kar je zdaj narisano
          if (r?.parametri && drsniki)
            ur.dodajDrsnike(el, p, r.parametri, async (par) => {
              const q = await izrisiGraf(el, { ...p, par }, { ...moznosti(vars), q: 1, okno: r.okno });
              ur.tockeGrafov.set(p, q?.tocke || []);
            });
        })
        .catch(() => (el.dataset.ok = "0"));
    } else if (p.vrsta === "tisk") {
      // natisnjen zapis (funkcija 31): barva učenčevega črnila (na temnem papirju svetla, kot poteze)
      const hex = barvaHex(p.b);
      el.style.setProperty("--zv-tisk", hex);
      el.style.setProperty("--zv-tisk-temen", crniloNaTemnem(hex));
      const st = stranPredmeta(p, za);
      gotovo = ur.katex.then(() => izrisiTisk(el, p, { izrisiTex: ur.izrisiTex, ...mereZaPredmete(st), predloga: st?.predloga })).catch(() => (el.dataset.ok = "0"));
    } else if (p.sk === 1 && !ur.odkritiVBranju.has(p.id)) {
      // skrit rezultat (funkcija 5): bled »= ?« v velikosti rezultata, dotik ga pokaže
      el.style.fontSize = `${p.v}px`;
      el.classList.add("zv-skrit");
      el.innerHTML = `<span class="zv-skrit-rez" aria-hidden="true">= ?</span>`;
      el.setAttribute("aria-label", ur.t("zv.result.hiddenLabel", { vnos: p.vnos }));
    } else {
      // na karu vsak znak v svoj kvadratek (kot pisano v karo zvezek)
      const st = stranPredmeta(p, za);
      const mreza = vrstaPapirja(st?.predloga) === "karo" ? KARO : 0;
      gotovo = Promise.all([ur.katex, spremenljivkeNa(st?.predmeti, p)])
        .then(([, vars]) => izrisiRacun(el, p, { izrisiTex: ur.izrisiTex, multText: ur.multText, mreza, vars, predloga: st?.predloga, ...mereZaPredmete(st) }))
        .catch(() => (el.dataset.ok = "0"));
    }
    ur.izrisi.set(el, Promise.resolve(gotovo).catch(() => {}));
    return el;
  }
  // Naloga na strani (ideja 12, j 3. 12. 2026): besedilo naloge in gumb »Točkovnik«, ki odpre okence z odgovori,
  // točkovanjem in štetjem točk (točke so v predmetu, vsak − ali + je en korak zgodovine).
  async function izrisiNalogo(el, p) {
    el.style.height = `${p.h}px`;
    el.innerHTML = `<p class="zv-n-sporocilo">${ur.esc(ur.t("zv.task.loading"))}</p>`;
    let r, papers;
    try {
      [r, papers] = await Promise.all([najdiNalogo(p.vnos), ur.naloziKatalog().catch(() => null), ur.katex]);
    } catch {
      r = null;
    }
    if (!r) {
      el.innerHTML = `<p class="zv-n-sporocilo">${ur.esc(ur.t("zv.task.missing"))}</p>`;
      el.setAttribute("aria-label", ur.t("zv.task.missing"));
      return;
    }
    const { paper, tk } = r;
    el.innerHTML = vMerilu(p, htmlNaloge(paper, tk, { rich: ur.bogato, esc: ur.esc, t: ur.t, vir: ur.oznakaPole(paper.id, papers), tocke: p.tocke || {}, zaklenjeno: p.pz === 1, podobna: !ur.samoBranje }));
    el.setAttribute("aria-label", el.querySelector(".zv-n-naslov")?.textContent || p.vnos);
    gumbiNaPredmetu(el);
    el.addEventListener("click", (e) => {
      if (e.target.closest("[data-n-tockovnik]")) odpriTockovnik(p, tk).catch((err) => ur.c.napaka(err));
      if (e.target.closest("[data-n-oddaj]")) ur.oddajPolo().catch((err) => ur.c.napaka(err));
      if (e.target.closest("[data-n-podobna]")) podobnaNaloga({ vnos: p.vnos }).catch((err) => ur.c.napaka(err));
    });
    await poravnajNalogo(el, p);
  }
  // dotik gumba na predmetu ne začne poteze na strani; dlan ob pisalu (iPad) pa ga ne pritisne (kot drsnik na grafu)
  function gumbiNaPredmetu(el) {
    for (const d of ["pointerdown", "touchstart"])
      el.addEventListener(
        d,
        (e) => {
          if (!e.target.closest?.("button")) return;
          if ((e.type === "touchstart" || e.pointerType === "touch") && ur.pogon.peroNedavno()) return e.preventDefault();
          e.stopPropagation();
        },
        { passive: false },
      );
  }
  // Podobna naloga za vajo (funkcija 14, j 3. 12. 2026): Evklid da novo nalogo iste teme iz generatorjev Vadnice
  // (strežnik, brez AI) na vrh nove strani za tekočo. Rešitev je v predmetu, učenec jo odpre sam (»Pokaži rešitev«).
  // Med reševanjem pole je ni (kot namiga in vprašanja inštruktorju).
  let iscemPodobno = false;
  async function podobnaNaloga(telo) {
    if (ur.samoBranje) return ur.D.toast(ur.t("zv.readOnly"));
    if (ur.polaTece()) return ur.D.toast(ur.t("zv.exam.noHelp"));
    if (iscemPodobno) return;
    iscemPodobno = true;
    try {
      let r;
      try {
        r = await zahtevajPodobno(ur.D.getStudent()?.id, telo, { jezik: uiChain(currentLang()).find((c) => LIVE_UI_LANGUAGES.includes(c)) || "sl" });
      } catch (e) {
        return ur.D.toast(e?.mreza ? ur.t("off.noConnection") : ur.t("zv.similar.fail"));
      }
      if (!r.vaja) return ur.D.toast(ur.t("zv.similar.none"));
      if (!ur.koren.isConnected) return;
      const v = r.vaja;
      const predmet = { vrsta: "vaja", vnos: String(v.ime || "").replace(/[\u0000-\u001f\u007f]/g, " ").trim().slice(0, MAX_VNOS) || ur.t("zv.similar.title"), besedilo: v.besedilo, resitev: v.resitev, ...(v.odgovor ? { odgovor: v.odgovor } : {}), tema: v.tema };
      await ur.katex;
      await ur.naVrhNoveStrani(predmet, htmlVaje(predmet, { rich: ur.bogato, esc: ur.esc, t: ur.t }));
    } finally {
      iscemPodobno = false;
    }
  }
  async function pokaziResitevVaje(p) {
    if (ur.polaTece()) return ur.D.toast(ur.t("zv.exam.noHelp")); // med polo ne (kot namig in inštruktor)
    await ur.katex;
    await okence(htmlResitveVaje(p, { rich: ur.bogato, esc: ur.esc, t: ur.t }), { t: ur.t, esc: ur.esc, potrdi: ur.t("zv.close"), brezPreklica: true, razred: "zv-okence-tockovnik" });
  }
  // Velika naloga (ideja 12): pomanjšana na višino strani (m = merilo v odstotkih, izračunano ob lepljenju).
  // Navodila naloge na karo ali črte strani (j 5. 12. 2026, naloga.js poravnajVrstice); prazen papir brez poravnave.
  const korakPapirja = (predloga) => (vrstaPapirja(predloga) === "karo" ? KARO : vrstaPapirja(predloga) === "crte" ? CRTE : 0);
  // Skrita naloga (stran izven pogleda) se poravna, ko dobi velikost. Naloga, shranjena pred poravnavo (njena višina h
  // je izmerjena z nižjimi vrsticami), ostane neporavnana, če poravnana ne bi šla v svoj okvir (prekrila bi pisanje).
  async function poravnajNalogo(el, p) {
    await document.fonts?.ready;
    if (!el.isConnected) await new Promise((ok) => requestAnimationFrame(ok));
    const korak = korakPapirja(ur.strani.find((st) => st.predmeti?.includes(p))?.predloga);
    if (!poravnajVrstice(el, { korak, y: p.y, m: p.m, crte: korak === CRTE })) {
      if (!el.isConnected || typeof ResizeObserver !== "function") return;
      const ro = new ResizeObserver(() => {
        if (!el.isConnected) return ro.disconnect();
        if (el.offsetHeight > 0) ro.disconnect(), poravnajNalogo(el, p);
      });
      ro.observe(el);
      return;
    }
    if (korak && el.scrollHeight > el.clientHeight + 1) poravnajVrstice(el);
  }
  const vMerilu = (p, html) => (p.m ? `<div class="zv-n-vsebina" style="width:${((p.w * 100) / p.m).toFixed(1)}px;transform:scale(${p.m / 100})">${html}</div>` : html);
  async function odpriTockovnik(p, tk) {
    let zdaj = p; // predmet po zadnji spremembi točk (zamenjajPredmet ustvari novega)
    const html = htmlTockovnika(tk, { rich: ur.bogato, esc: ur.esc, t: ur.t, tocke: p.tocke || {}, samoBranje: ur.samoBranje });
    // oddana pola (funkcija 13): pod vsoto naloge še vsota cele pole v tem zvezku
    const paperId = p.vnos.split("#")[0];
    const vsotaPole = async (d) => {
      const s = p.pz === 2 ? await ur.skupajPole(paperId) : null;
      const el = d.querySelector(".zv-n-tpola");
      if (el && s) (el.textContent = ur.t("zv.exam.sum", { got: s.got, max: s.max })), (el.hidden = false);
    };
    await okence(`${html}<p class="zv-n-tpola" aria-live="polite" hidden></p>`, {
      t: ur.t,
      esc: ur.esc,
      potrdi: ur.t("zv.close"),
      brezPreklica: true,
      razred: "zv-okence-tockovnik",
      ob: (d) => (vsotaPole(d), d.addEventListener("click", (e) => {
          const b = e.target.closest("[data-n-d]");
          if (!b || b.disabled || ur.samoBranje) return;
          const k = b.dataset.nDel;
          const del = tk.parts.find((x) => kljucDela(x) === k);
          if (!del) return;
          const v = Math.max(0, Math.min(del.points, (zdaj.tocke?.[k] ?? 0) + Number(b.dataset.nD)));
          if (v === zdaj.tocke?.[k]) return;
          const novo = { ...zdaj, id: noviId(), tocke: { ...(zdaj.tocke || {}), [k]: v } };
          ur.pogon.zamenjajPredmet(zdaj, novo);
          zdaj = novo;
          // samo vrstica tega dela (fokus ostane na gumbu; na skrajni meji gre na drugi gumb)
          const vrsta = d.querySelector(`[data-n-stej="${CSS.escape(k)}"]`);
          vrsta.innerHTML = stejDel(del, v, { esc: ur.esc, t: ur.t });
          const isti = vrsta.querySelector(`[data-n-d="${b.dataset.nD}"]`);
          (isti.disabled ? vrsta.querySelector("button:not(:disabled)") : isti)?.focus();
          const s = vsotaTock(tk, zdaj.tocke);
          d.querySelector(".zv-n-tvsota").textContent = ur.t("zv.task.sum", { got: s.got, max: s.max });
          vsotaPole(d);
        })),
    });
  }
  return { ustvariPredmet, korakPapirja, vMerilu };
}
