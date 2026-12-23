// Zvezek, del urejevalnika (iz zvezek.js odpriZvezek): bralnik strani (ideja 40, besedila in branje na glas v
// public/zvezek/bralnik.js). Stanje urejevalnika pride prek ur (getterji v zvezek.js).
import { currentLang } from "../i18n.js";
import { uiChain, LIVE_UI_LANGUAGES } from "../i18n/languages.js";
import { icon } from "../icons.js";
import { okence } from "./knjiznica.js";
import { izracunaj } from "./evklid.js";
import { potezPeresa, MIN_POTEZ, besedilaStrani } from "./iskanje.js";
import { deliZaBranje, velikostPisave, PISAVA, shraniVelikost, glasZa, preberi as preberiNaGlas } from "./bralnik.js";

export function ustvariBralnikStrani(ur) {
  async function bralnikStrani(st) {
    const jezik = uiChain(currentLang()).find((c) => LIVE_UI_LANGUAGES.includes(c)) || "sl";
    const rokopisZastarel = () => !ur.samoBranje && potezPeresa(st) >= MIN_POTEZ && ur.prepisi.get(st.id)?.razlicica !== st.razlicica;
    // trak (skrita rešitev) bi ga prepis prebral: rokopis strani s trakom se ne bere. Skriti Evklidovi zapisi ostanejo
    // skriti (le natisnjeno besedilo, kot pri izvozu).
    const zTrakom = () => st.poteze.some((s) => s.o === "trak");
    const deli = () =>
      deliZaBranje(besedilaStrani(st, null, ur.prepisi, ur.imenaOznak)).filter(
        // zastarel prepis (starejša različica strani) se ne pokaže in ne bere: do novega prepisa le stanje (pregled #1498)
        (d) => !(d.vir === "rokopis" && (zTrakom() || rokopisZastarel())) && (!ur.skritiZapisi || ["jz", "rokopis", "tisk", "oznaka", "povezava"].includes(d.vir)),
      );
    let velikost = velikostPisave();
    let ustavi = null;
    let zacenjam = false; // med čakanjem na glasove (do 1,5 s): drugi dotik ne začne drugega branja
    const imaGovor = typeof window.speechSynthesis?.speak === "function";
    await okence(
      `<h2>${ur.esc(ur.t("zv.reader.title", { i: ur.strani.indexOf(st) + 1 }))}</h2><div class="zv-bralnik-orodja"><button type="button" class="ghost" data-bralnik="manj" aria-label="${ur.esc(ur.t("zv.reader.smaller"))}">A−</button><button type="button" class="ghost" data-bralnik="vec" aria-label="${ur.esc(ur.t("zv.reader.larger"))}">A+</button>${imaGovor ? `<button type="button" class="primary" data-bralnik="glas"><span class="zv-ikona" aria-hidden="true">${icon("volume-2")}</span><span>${ur.esc(ur.t("zv.reader.aloud"))}</span></button>` : ""}</div><p class="muted zv-bralnik-stanje" aria-live="polite"></p><div class="zv-bralnik-besedilo" lang="${ur.esc(jezik)}"></div>`,
      {
        t: ur.t,
        esc: ur.esc,
        potrdi: ur.t("zv.close"),
        brezPreklica: true,
        razred: "zv-bralnik-okence",
        ob: (d) => {
          const telo = d.querySelector(".zv-bralnik-besedilo");
          const stanje = d.querySelector(".zv-bralnik-stanje");
          const glas = d.querySelector('[data-bralnik="glas"]');
          const opombe = new Set(); // trajna obvestila (trak, brez glasu jezika)
          const pokaziStanje = (x = "") => (stanje.textContent = x || [...opombe].join(" "));
          let izrisano = "";
          const izrisi = () => {
            const dd = deli();
            const kljuc = JSON.stringify(dd);
            if (zTrakom() && potezPeresa(st) >= MIN_POTEZ) opombe.add(ur.t("zv.reader.covered"));
            if (!stanje.dataset.zaseden) pokaziStanje();
            if (glas) glas.disabled = !dd.length && !ustavi;
            if (kljuc === izrisano) return dd; // nič novega: brez ponovnega izrisa formul (ne utripa, ne skače)
            izrisano = kljuc;
            telo.style.fontSize = `${velikost}px`;
            telo.innerHTML = dd.length ? dd.map((x, k) => `<p data-k="${k}"><span class="zv-bralnik-vir">${ur.esc(ur.t(`zv.search.src.${x.vir}`))}</span> <span class="zv-bralnik-del">${ur.esc(x.besedilo)}</span></p>`).join("") : `<p class="muted">${ur.esc(ur.t("zv.reader.empty"))}</p>`;
            // Evklidovi zapisi kot formula (KaTeX z MathML za bralnik zaslona); brez rezultata (skrit rezultat ostane
            // skrit). Vejica kot pri zapisu (p.c), sicer kot v nastavitvah.
            dd.forEach((x, k) => {
              if (!ur.MATEMATIKA_BRALNIKA.has(x.vir)) return;
              const p = (st.predmeti || []).find((q) => q.vrsta === x.vir && String(q.vnos ?? "").trim() === x.besedilo);
              Promise.all([ur.katex, izracunaj(x.besedilo, { comma: typeof p?.c === "boolean" ? p.c : ur.comma, zaTex: true })])
                .then(([, r]) => {
                  const el = telo.querySelector(`[data-k="${k}"] .zv-bralnik-del`);
                  if (!r?.tex || !el || el.textContent !== x.besedilo || izrisano !== kljuc) return;
                  el.innerHTML = ur.izrisiTex(r.tex);
                })
                .catch(() => {});
            });
            return dd;
          };
          izrisi();
          // samo za branje: prepisi rokopisa še niso naloženi
          if (ur.samoBranje && !ur.prepisiNalozeni) ur.naloziPrepise()?.then(() => d.isConnected && !ustavi && izrisi());
          const pisava = (k) => {
            velikost = Math.max(PISAVA.min, Math.min(PISAVA.max, velikost + k * PISAVA.korak));
            shraniVelikost(velikost);
            telo.style.fontSize = `${velikost}px`;
            d.querySelector('[data-bralnik="manj"]').disabled = velikost <= PISAVA.min;
            d.querySelector('[data-bralnik="vec"]').disabled = velikost >= PISAVA.max;
          };
          pisava(0);
          d.querySelector('[data-bralnik="manj"]').addEventListener("click", () => pisava(-1));
          d.querySelector('[data-bralnik="vec"]').addEventListener("click", () => pisava(1));
          const napisGumba = (bere) => (glas.querySelector("span:last-child").textContent = ur.t(bere ? "zv.reader.stop" : "zv.reader.aloud"));
          let poBranju = false; // prepis je prišel med branjem: izriši po koncu
          let poskus = 0; // vsak dotik »Preberi na glas« svoj poskus; star poskus po čakanju na glasove ne začne
          const konec = () => {
            const u = ustavi;
            ustavi = null;
            zacenjam = false;
            poskus++;
            u?.();
          };
          // glasove naloži že ob odprtju (iOS: govor mora začeti v istem dotiku, brez čakanja)
          let glasJezika = null, glasoviZnani = false;
          if (glas) glasZa(jezik).then((g) => ((glasJezika = g), (glasoviZnani = true), !g && opombe.add(ur.t("zv.reader.noVoice")), d.isConnected && !stanje.dataset.zaseden && pokaziStanje()));
          const zacni = (g) => {
            const dd = izrisi();
            if (!dd.length || !d.isConnected) return void ((zacenjam = false), napisGumba(false));
            zacenjam = false;
            ustavi = preberiNaGlas(dd, {
              jezik,
              glas: g,
              obNapaki: () => d.isConnected && opombe.add(ur.t("zv.reader.blocked")) && pokaziStanje(),
              obDelu: (k) => {
                telo.querySelectorAll("[data-k]").forEach((p) => (Number(p.dataset.k) === k ? p.setAttribute("aria-current", "true") : p.removeAttribute("aria-current")));
                telo.querySelector(`[data-k="${k}"]`)?.scrollIntoView({ block: "nearest" });
                if (k >= 0) return;
                ustavi = null;
                napisGumba(false);
                if (poBranju && d.isConnected) ((poBranju = false), izrisi());
              },
            });
          };
          glas?.addEventListener("click", () => {
            if (ustavi || zacenjam) return void (konec(), napisGumba(false));
            zacenjam = true;
            const moj = ++poskus;
            napisGumba(true);
            // govor začne v istem dotiku, ko so glasovi že znani (iOS); sicer počaka nanje
            if (glasoviZnani) zacni(glasJezika);
            else glasZa(jezik).then((g) => zacenjam && moj === poskus && zacni(g));
          });
          const obOdhodu = () => konec();
          addEventListener("pagehide", obOdhodu);
          d.addEventListener("close", () => (konec(), removeEventListener("pagehide", obOdhodu)));
          // rokopis te različice še ni prepisan: prepiši zdaj (shranjena stran, s povezavo; ista pot kot iskanje)
          if (rokopisZastarel() && !zTrakom()) {
            stanje.dataset.zaseden = "1";
            pokaziStanje(ur.t("zv.reader.reading"));
            (async () => {
              await ur.naloziPrepise();
              if (!ur.prepisiNalozeni) throw new Error("brez seznama prepisov");
              if (!rokopisZastarel()) return;
              await ur.shramba.izprazni().catch(() => {});
              if (!ur.shramba.shranjena(st.id) || navigator.onLine === false || ur.prepisStop || ur.zavrnjena.get(st) === st.razlicica) throw new Error("ni shranjena");
              if (!(await ur.prepisiStran(st))) throw new Error("ni prepisa");
            })()
              .then(() => {
                if (!d.isConnected) return;
                delete stanje.dataset.zaseden;
                pokaziStanje();
                if (ustavi || zacenjam) poBranju = true;
                else izrisi();
              })
              .catch(() => {
                if (!d.isConnected) return;
                delete stanje.dataset.zaseden;
                opombe.add(ur.t("zv.reader.noHandwriting"));
                pokaziStanje();
              });
          }
        },
      },
    );
  }
  return { bralnikStrani };
}
