// Zvezek, del urejevalnika (iz zvezek.js odpriZvezek): kazalo in iskanje, predstavitev, posnetek pisanja ter izvoz v
// PDF in tisk. Stanje urejevalnika pride prek ur (getterji in setterji v zvezek.js).
import { icon } from "../icons.js";
import { jeNeskoncna } from "./poteza.js";
import { narisiIzrez, jeEpapir } from "./stran.js";
import { okence } from "./knjiznica.js";
import { zacniPredstavitev } from "./predstavitev.js";
import { htmlKazala, cistJezicek } from "./kazalo.js";
import { seznamOznak, htmlSeznamaOznak } from "./oznake.js";
import { htmlIzvoza, natisni, prevecListov } from "./tisk.js";
import { kazaloIskanja, isci, htmlZadetkov } from "./iskanje.js";
import { htmlPosnetka, privzetaHitrost, casovnica, ustvariPredvajalnik, obmocjePosnetka } from "./posnetek.js";
import { najdiNalogo, imeNaloge, povzetek } from "./naloga.js";

export function ustvariOgled(ur) {
  // Tabla iz kosov (zvezek-kosi.js naloziVse): { stran, neberljivih }, stran je kopija z vsemi kosi; napredek v obvestilu
  // (le, ko se kaj bere). Neberljivi kosi v kopiji manjkajo: obvestilo z njihovim številom.
  const celaStran = (st) => ur.naloziVse(st, { obNapredku: (n, vseh) => ur.D.toast(ur.t("zv.chunks.loading", { p: Math.round((100 * n) / vseh) })) });
  const neberljivi = (n) => n && ur.D.toast(ur.t("zv.chunks.unreadable", { n }));
  // Kazalo (ideja 16): skok na stran z jezičkom in jeziček tekoče strani (ime, barva; prazno ime ga odstrani).
  async function odpriKazalo() {
    const i = ur.pogon.tekoca;
    const st = ur.strani[i];
    let skok = null; // dotik strani v seznamu: najprej shrani urejeni jeziček, nato skoči
    let skokY = null; // oznaka zapisa (funkcija 23): mesto na strani
    const oznake = seznamOznak(ur.strani).length ? htmlSeznamaOznak(ur.strani, { esc: ur.esc, t: ur.t, icon }) : "";
    const v = await okence(htmlKazala(ur.strani, i, { esc: ur.esc, t: ur.t, samoBranje: ur.samoBranje, brezRokopisa: !ur.prepisDovoljen, oznake }), {
      t: ur.t,
      esc: ur.esc,
      potrdi: ur.t(ur.samoBranje ? "zv.close" : "zv.save"),
      brezPreklica: ur.samoBranje,
      razred: "zv-okence-kazalo",
      ob: (d) => {
        d.addEventListener("click", (e) => {
          const b = e.target.closest("[data-zv-na-stran]");
          if (!b) return;
          skok = Number(b.dataset.zvNaStran);
          skokY = b.dataset.zvY != null ? Number(b.dataset.zvY) : null;
          d.querySelector("form").requestSubmit();
        });
        // iskanje (ideja 15): zadetki sproti (strani se normalizirajo enkrat, iskanje 120 ms po zadnji črki); Enter skoči
        // na prvi zadetek (ne shrani in ne zapre brez zadetka). Naloge na straneh se najdejo tudi po besedilu, ko se
        // njihove pole naložijo (pole, ki jih je stran že izrisala, so v pomnilniku).
        // izrezi označenih delov strani (kar je označeno, ne le številka strani)
        for (const cv of d.querySelectorAll("canvas[data-zv-izrez]")) {
          const [si, id] = cv.dataset.zvIzrez.split(":");
          const st = ur.strani[Number(si)];
          const p = st?.predmeti.find((x) => x.id === id);
          if (p?.ob) narisiIzrez(cv, st, p.ob);
        }
        const q = d.querySelector("input[name=q]");
        const zadetki = d.querySelector(".zv-iskanje-zadetki");
        const stevilo = d.querySelector("[data-zv-stevilo]");
        const telo = d.querySelector(".zv-kazalo-telo");
        const naloge = new Map();
        let kaz = kazaloIskanja(ur.strani, naloge, ur.prepisi, ur.imenaOznak);
        // rokopis: spremenjene strani se prepišejo v ozadju, zadetki se ob vsakem novem prepisu osvežijo
        ur.poPrepisu = () => {
          if (!d.isConnected) return;
          kaz = kazaloIskanja(ur.strani, naloge, ur.prepisi, ur.imenaOznak);
          if (q.value.trim()) poisci();
        };
        ur.naloziPrepise();
        ur.prepisiVrsto();
        let cakam = 0;
        const poisci = () => {
          clearTimeout(cakam);
          cakam = 0;
          const iscem = !!q.value.trim();
          zadetki.hidden = !iscem;
          telo.hidden = iscem;
          const z = iscem ? isci(kaz, q.value) : [];
          zadetki.innerHTML = iscem ? htmlZadetkov(z, { esc: ur.esc, t: ur.t }) : "";
          stevilo.textContent = iscem ? ur.t("zv.search.count", { n: z.length }) : "";
        };
        q?.addEventListener("input", () => {
          clearTimeout(cakam);
          cakam = setTimeout(poisci, 120);
        });
        const vnosi = new Set(ur.strani.flatMap((st) => (st.predmeti || []).filter((p) => p.vrsta === "naloga").map((p) => p.vnos)));
        if (vnosi.size)
          Promise.all([ur.naloziKatalog().catch(() => null), ...[...vnosi].map((v) => najdiNalogo(v).then((r) => r && [v, r], () => null))]).then(([papers, ...najdene]) => {
            for (const n of najdene)
              if (n) {
                const [v, { paper, tk }] = n;
                naloge.set(v, `${imeNaloge(tk, ur.t)} ${ur.oznakaPole(paper.id, papers)} ${povzetek([tk.intro, ...tk.parts.map((x) => x.text)].filter(Boolean).join(" "), 3000)}`);
              }
            if (naloge.size) ur.poPrepisu?.();
          });
        q?.addEventListener("keydown", (e) => {
          if (e.key !== "Enter" || e.isComposing) return;
          e.preventDefault();
          if (cakam) poisci(); // Enter pred iztekom zamika: zadetki za vpisano besedilo
          zadetki.querySelector("[data-zv-na-stran]")?.click();
        });
      },
    });
    ur.poPrepisu = null;
    if (v && !ur.samoBranje && ur.strani[i] === st) {
      const jz = cistJezicek({ ime: v.ime, b: Number(v.b) });
      if (JSON.stringify(jz) !== JSON.stringify(cistJezicek(st.jz))) {
        if (jz) st.jz = jz;
        else delete st.jz;
        ur.shramba.shraniKasneje(ur.zid, st);
        ur.izrisiSlicice();
      }
    }
    if (skok !== null && ur.koren.isConnected) ur.pogon.pojdiNaStran(skok, skokY);
  }
  // Predstavitev (ideja 42): ena stran čez cel zaslon, laserski kazalec namesto pisanja (public/zvezek/predstavitev.js)
  function predstavi() {
    if (ur.predstavitev) return;
    ur.plosca?.zapri();
    // izbor, okno povečave in lekcija bi ostali pod plastjo (izbor bi Delete še brisal)
    ur.pogon.pocistiIzbor();
    ur.okenceIzbora?.postavi(null);
    if (ur.povecava) ur.zapriPovecavo();
    const zLekcijo = !!ur.lekcija;
    if (zLekcijo) ur.preklopiLekcijo(false);
    ur.predstavitev = zacniPredstavitev(ur.koren, {
      pogon: ur.pogon,
      n: () => ur.strani.length,
      t: ur.t,
      icon,
      esc: ur.esc,
      obKoncu: () => {
        ur.predstavitev = null;
        if (zLekcijo && !ur.zapiram) ur.preklopiLekcijo(true);
      },
    });
  }
  // Posnetek pisanja (ideja 20): tekoča stran se predvaja potezo za potezo; ob zaprtju se predvajanje ustavi.
  async function odpriPosnetek() {
    const i = Math.max(0, ur.pogon.tekoca);
    let st = ur.strani[i];
    try {
      const r = st && (await celaStran(st));
      st = r?.stran;
      neberljivi(r?.neberljivih);
    } catch (e) {
      return ur.D.toast(ur.napakaBesedilo(e));
    }
    if (!st?.poteze.length) return ur.D.toast(ur.t("zv.replay.empty"));
    let pred = null;
    await okence(htmlPosnetka(i, { esc: ur.esc, t: ur.t, icon, hitrost: privzetaHitrost(casovnica(st.poteze).skupaj) }), {
      t: ur.t,
      esc: ur.esc,
      potrdi: ur.t("zv.close"),
      brezPreklica: true,
      razred: "zv-okence-posnetek",
      ob: (d) => {
        // Velikost platna po prostoru, ki ostane okencu (največ višina zaslona − 24 točk): na nizkem zaslonu (telefon
        // ležeče) so gumbi ob platnu (zvezek.css), sicer pod njim; izmeri se, kar ni platno. Ob obratu zaslona se izmeri
        // znova (slika platna ostane, spremeni se le prikazana velikost).
        const oder = d.querySelector(".zv-posnetek-oder");
        const cv = d.querySelector("canvas");
        const mere = () => {
          cv.style.width = cv.style.height = "0px";
          const sd = getComputedStyle(d);
          const so = getComputedStyle(oder);
          const visina = Math.min(innerHeight, visualViewport?.height || innerHeight) - 24;
          const obStrani = getComputedStyle(d.querySelector("form")).display === "grid";
          const okvir = d.offsetHeight - d.clientHeight + parseFloat(sd.paddingTop) + parseFloat(sd.paddingBottom);
          const oderV = parseFloat(so.paddingTop) + parseFloat(so.paddingBottom);
          const ostalo = obStrani ? okvir + oderV : d.scrollHeight + d.offsetHeight - d.clientHeight;
          // ob strani: stolpec gumbov je najmanj 220 točk + razmik 12 (zvezek.css)
          const sirinaMax = obStrani ? d.clientWidth - parseFloat(sd.paddingLeft) - parseFloat(sd.paddingRight) - oderV - 232 : oder.clientWidth - oderV;
          // razmerje območja posnetka (neskončna tabla: okvir črnila; druge strani kot doslej vsa stran)
          const [X0, Y0, X1, Y1] = obmocjePosnetka(st);
          const sirina = Math.floor(Math.max(120, Math.min(720, sirinaMax, ((visina - ostalo) * (X1 - X0)) / (Y1 - Y0))));
          cv.style.height = "";
          return sirina;
        };
        const sirina = mere();
        const obVelikosti = () => (cv.style.width = `${mere()}px`);
        addEventListener("resize", obVelikosti);
        visualViewport?.addEventListener("resize", obVelikosti);
        d.addEventListener("close", () => (removeEventListener("resize", obVelikosti), visualViewport?.removeEventListener("resize", obVelikosti)));
        const gumb = d.querySelector("[data-pn-igraj]");
        pred = ustvariPredvajalnik(cv, st, {
          sirina,
          celePoteze: jeEpapir(),
          obStanju: (igra, konec) => {
            gumb.classList.toggle("zv-pn-igra", igra);
            const o = ur.t(igra ? "zv.replay.pause" : konec ? "zv.replay.again" : "zv.replay.play");
            gumb.setAttribute("aria-label", o);
            gumb.title = o;
            d.dataset.konec = konec ? "1" : "";
          },
        });
        d.addEventListener("click", (e) => {
          const b = e.target.closest("button");
          if (!b) return;
          if (b.hasAttribute("data-pn-igraj")) return b.classList.contains("zv-pn-igra") ? pred.ustavi() : pred.igraj();
          if (b.hasAttribute("data-pn-znova")) return pred.znova();
          if (b.hasAttribute("data-pn-konec")) return pred.doKonca();
          if (b.dataset.pnHitrost) {
            pred.nastaviHitrost(Number(b.dataset.pnHitrost));
            d.querySelectorAll("[data-pn-hitrost]").forEach((x) => x.setAttribute("aria-pressed", String(x === b)));
          }
        });
        // zmanjšano gibanje: posnetek se ne začne sam (učenec pritisne Predvajaj)
        if (!matchMedia("(prefers-reduced-motion: reduce)").matches) pred.igraj();
      },
    });
    pred?.unici();
  }
  // PDF in tisk (ideja 17): tekoča stran ali cel zvezek; Evklidovi zapisi le, če niso skriti.
  let tiskam = false; // ena priprava naenkrat (drugi klik med pripravo ne začne drugega tiska)
  async function izvozi() {
    if (tiskam) return;
    const i = Math.max(0, ur.pogon.tekoca);
    const v = await okence(htmlIzvoza(i, ur.strani.length, { esc: ur.esc, t: ur.t, tabla: ur.strani.some(jeNeskoncna), prevec: ur.strani.some(prevecListov) }), { t: ur.t, esc: ur.esc, potrdi: ur.t("zv.print.go"), razred: "zv-okence-izvoz" });
    if (!v || !ur.koren.isConnected) return;
    if (!globalThis.neZnaTiskati) await import("../ucbenik-priprava.js").catch(() => {});
    if (globalThis.neZnaTiskati?.(navigator.userAgent, typeof window.print === "function")) return ur.D.toast(ur.t("zv.print.unsupported"));
    tiskam = true;
    const gumb = ur.koren.querySelector("[data-zv-tisk]");
    if (gumb) gumb.disabled = true;
    ur.D.toast(ur.t("zv.print.preparing"));
    try {
      let strani = v.obseg === "vse" ? ur.strani : [ur.strani[i]];
      try {
        const cele = [];
        let n = 0;
        for (const st of strani) {
          const r = await celaStran(st); // po vrsti (en napredek naenkrat)
          cele.push(r.stran);
          n += r.neberljivih;
        }
        strani = cele;
        neberljivi(n);
      } catch (e) {
        return ur.D.toast(ur.napakaBesedilo(e));
      }
      if (!ur.koren.isConnected) return;
      const r = await natisni(strani, { naslov: ur.data.zvezek.naslov, ustvariPredmet: ur.ustvariPredmet, ...(ur.skritiZapisi ? { vkljuci: (p) => p.vrsta === "tisk" } : {}), izrisi: ur.izrisi, aktivno: () => ur.koren.isConnected, tabla: v.tabla === "en" ? "en" : "listi" });
      if (r?.nedokoncani) ur.D.toast(ur.t("zv.print.incomplete", { n: r.nedokoncani }));
    } finally {
      tiskam = false;
      if (gumb) gumb.disabled = false;
    }
  }
  return { odpriKazalo, predstavi, odpriPosnetek, izvozi };
}
