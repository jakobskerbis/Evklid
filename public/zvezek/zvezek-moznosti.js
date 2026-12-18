// Zvezek, del urejevalnika (iz zvezek.js odpriZvezek): možnosti strani (funkcija 9: premakni, podvoji, kopiraj,
// bralnik, različice) in različice strani. Stanje urejevalnika pride prek ur (getterji v zvezek.js).
import { locale } from "../i18n-osnova.js";
import { icon } from "../icons.js";
import { izZapisa, jeNeskoncna } from "./poteza.js";
import { narisiSlicico } from "./stran.js";
import { vsebinaRazlicice } from "./kosi-vse.js"; // tabla iz kosov: glava in vsi kosi različice
import { okence } from "./knjiznica.js";

export function ustvariMoznostiStrani(ur) {
  // Možnosti strani (funkcija 9): premakni, podvoji, kopiraj v drug zvezek. Odpre jih dotik sličice tekoče strani ali
  // dolg pritisk (desni klik) na katero koli sličico.
  async function moznostiStrani(i) {
    const st = ur.strani[i];
    if (!st) return;
    const n = ur.strani.length;
    // zrcalno: ikona v drugo smer (nabor ikon ima le puščice v desno)
    const gumb = (akcija, ikona, kljuc, onemogocen = false, zrcalno = false) =>
      `<button type="button" class="ghost zv-moznost" data-akcija="${akcija}"${onemogocen ? " disabled" : ""}><span class="zv-ikona${zrcalno ? " zv-zrcalno" : ""}" aria-hidden="true">${icon(ikona)}</span><span>${ur.esc(ur.t(kljuc))}</span></button>`;
    let akcija = null;
    await okence(
      `<h2>${ur.esc(ur.t("zv.pageMenu.title", { i: i + 1 }))}</h2><div class="zv-moznosti">${[
        gumb("zacetek", "skip-forward", "zv.pageMenu.first", i === 0, true),
        gumb("prej", "chevron-right", "zv.pageMenu.earlier", i === 0, true),
        gumb("pozneje", "chevron-right", "zv.pageMenu.later", i === n - 1),
        gumb("konec", "skip-forward", "zv.pageMenu.last", i === n - 1),
        gumb("podvoji", "copy", "zv.pageMenu.duplicate"),
        gumb("kopiraj", "notebook-pen", "zv.pageMenu.copyTo"),
        gumb("razlicice", "rotate-ccw", "zv.pageMenu.versions"),
        gumb("beri", "volume-2", "zv.pageMenu.read"),
        // neskončna tabla: ves obseg na zaslonu (brez nove ikone v glavi; načrt, priloga D)
        jeNeskoncna(st) ? gumb("celo", "maximize", "zv.pageMenu.fit") : "",
      ].join("")}</div>`,
      {
        t: ur.t,
        esc: ur.esc,
        potrdi: ur.t("zv.close"),
        brezPreklica: true,
        razred: "zv-moznosti-okence",
        ob: (d) => {
          d.querySelectorAll("[data-akcija]").forEach((x) => x.addEventListener("click", () => ((akcija = x.dataset.akcija), d.close())));
          d.querySelector("[data-akcija]:not([disabled])")?.focus();
        },
      },
    );
    const nazaj = (s = st) => ur.slicice.querySelector(`.zv-slicica[data-i="${ur.strani.indexOf(s)}"]`)?.focus({ preventScroll: true });
    if (!akcija) return nazaj();
    if (akcija === "podvoji") {
      const { stran } = await ur.shramba.kopirajStran(ur.zid, st.id);
      if (ur.strani.indexOf(st) < 0) return; // med čakanjem izbrisana
      const kopija = ur.stranIzStreznika(stran);
      ur.pogon.dodajStran(kopija, ur.strani.indexOf(st) + 1);
      ur.izrisiSlicice();
      ur.steviloPotez();
      ur.pogon.pojdiNaStran(ur.strani.indexOf(kopija));
      ur.D.toast(ur.t("zv.pageMenu.duplicated"));
      ur.slicice.querySelector(`.zv-slicica[data-i="${ur.strani.indexOf(kopija)}"]`)?.focus({ preventScroll: true });
      return;
    }
    if (akcija === "beri") return ur.bralnikStrani(st).finally(() => nazaj());
    if (akcija === "celo") return void (ur.strani.indexOf(st) >= 0 && ur.pogon.pokaziCelo(ur.strani.indexOf(st)), nazaj());
    if (akcija === "razlicice") return razliciceStrani(st).then((nova) => nazaj(nova || st), (e) => (nazaj(), Promise.reject(e)));
    if (akcija === "kopiraj") {
      const drugi = (await ur.shramba.seznam()).zvezki.filter((z) => z.id !== ur.zid);
      if (!drugi.length) return void (ur.D.toast(ur.t("zv.pageMenu.noOther")), nazaj());
      const v = await okence(
        `<h2>${ur.esc(ur.t("zv.pageMenu.copyTitle", { i: ur.strani.indexOf(st) + 1 }))}</h2><fieldset class="zv-rezultat-izbira zv-kam"><legend class="sr-only">${ur.esc(ur.t("zv.pageMenu.copyTo"))}</legend>${drugi
          .map((z, k) => `<label><input type="radio" name="v" value="${z.id}"${k ? "" : " checked"}><span><b dir="auto">${ur.esc(z.naslov)}</b></span></label>`)
          .join("")}</fieldset>`,
        { t: ur.t, esc: ur.esc, potrdi: ur.t("zv.pageMenu.copy"), ob: (d) => d.querySelector("input[name=v]:checked")?.focus() },
      );
      if (!v?.v) return nazaj();
      await ur.shramba.kopirajStran(ur.zid, st.id, Number(v.v));
      // ime osamljeno (U+2068 … U+2069), da besedilo z desne na levo ne premeša narekovajev
      ur.D.toast(ur.t("zv.pageMenu.copied", { ime: `\u2068${drugi.find((z) => String(z.id) === v.v)?.naslov || ""}\u2069` }));
      return nazaj();
    }
    const od = ur.strani.indexOf(st);
    const na = { zacetek: 0, prej: od - 1, pozneje: od + 1, konec: ur.strani.length - 1 }[akcija];
    if (na == null || na === od || na < 0 || na >= ur.strani.length) return nazaj();
    const { strani: red } = await ur.shramba.premakniStran(ur.zid, st.id, na);
    if (ur.strani.indexOf(st) < 0) return; // med čakanjem izbrisana
    // vrstni red s strežnika (tudi spremembe z druge naprave); strani, ki jih strežnik še nima, ostanejo na koncu
    red.forEach((id, k) => {
      const od = ur.strani.findIndex((x) => x.id === id);
      if (od >= 0 && od !== k && k < ur.strani.length) ur.pogon.premakniStran(od, k);
    });
    ur.izrisiSlicice();
    ur.pogon.pojdiNaStran(ur.strani.indexOf(st));
    const m = ur.t("zv.pageMenu.moved", { i: ur.strani.indexOf(st) + 1 });
    ur.D.toast(m);
    nazaj();
  }
  // Zgodovina različic strani (funkcija 35): seznam prejšnjih stanj (strežnik jih shrani sproti), predogled izbrane in
  // »Vrni to različico«. Trenutno stanje ostane med različicami (vrnitev se da preklicati z novo vrnitvijo).
  // Čas različice: do ene ure »pred N minutami« z uro, nato »danes 14:05«, »včeraj 9:30«, starejše datum in ura. Enaki
  // napisi (različici v isti minuti) dobijo še sekunde.
  const casRazlicice = (iso, { sekunde = false } = {}) => {
    const d = new Date(iso);
    const loc = locale() || "sl";
    try {
      const ura = d.toLocaleTimeString(loc, { hour: "numeric", minute: "2-digit", ...(sekunde ? { second: "2-digit" } : {}) });
      const min = Math.round((Date.now() - d.getTime()) / 60_000);
      const rtf = new Intl.RelativeTimeFormat(loc, { numeric: "auto" });
      if (min < 60) return `${rtf.format(-Math.max(1, min), "minute")} (${ura})`;
      const danes = new Date();
      danes.setHours(0, 0, 0, 0);
      const dni = Math.ceil((danes - d) / 86_400_000); // 0 = danes, 1 = včeraj
      if (dni <= 1) return `${rtf.format(-dni, "day")} ${ura}`;
      return `${d.toLocaleDateString(loc, { day: "numeric", month: "numeric" })} ${ura}`;
    } catch {
      return d.toISOString().slice(0, sekunde ? 19 : 16).replace("T", " ");
    }
  };
  const napisiRazlicic = (razlicice) => {
    const n = razlicice.map((r) => casRazlicice(r.cas));
    return n.map((x, k) => (n.indexOf(x) !== n.lastIndexOf(x) ? casRazlicice(razlicice[k].cas, { sekunde: true }) : x));
  };
  // Vrne novo (vrnjeno) stran ali nič.
  async function razliciceStrani(st) {
    const { razlicice, minut = 15, dni = 30 } = await ur.shramba.razlicice(ur.zid, st.id);
    if (ur.strani.indexOf(st) < 0) return;
    if (!razlicice.length) return void ur.D.toast(ur.t("zv.versions.none"));
    const vsebine = new Map();
    const napisi = napisiRazlicic(razlicice);
    const v = await okence(
      `<h2>${ur.esc(ur.t("zv.versions.title", { i: ur.strani.indexOf(st) + 1 }))}</h2><p class="muted zv-razlicice-opis">${ur.esc(ur.t("zv.versions.about", { min: minut, dni }))}</p><div class="zv-razlicice"><fieldset class="zv-rezultat-izbira zv-razlicice-seznam"><legend class="sr-only">${ur.esc(ur.t("zv.pageMenu.versions"))}</legend>${razlicice
        .map((r, k) => `<label><input type="radio" name="v" value="${r.id}"${k ? "" : " checked"}><span><b>${ur.esc(napisi[k])}</b></span></label>`)
        .join("")}</fieldset><div class="zv-razlicica-ogled"><canvas class="zv-razlicica-predogled" role="img" aria-label="${ur.esc(ur.t("zv.versions.preview"))}"></canvas><p class="muted zv-razlicica-predmeti" hidden></p></div></div>`,
      {
        t: ur.t,
        esc: ur.esc,
        potrdi: ur.t("zv.versions.restore"),
        razred: "zv-razlicice-okence",
        ob: (d) => {
          const cv = d.querySelector(".zv-razlicica-predogled");
          const opomba = d.querySelector(".zv-razlicica-predmeti");
          const pokazi = async (rid) => {
            cv.dataset.rid = rid;
            cv.removeAttribute("data-nalozeno");
            // stari predogled ne sme ostati ob novi izbiri (počasno nalaganje, napaka)
            cv.getContext("2d")?.clearRect(0, 0, cv.width, cv.height);
            opomba.hidden = true;
            try {
              if (!vsebine.has(rid)) vsebine.set(rid, ur.shramba.razlicica(ur.zid, st.id, rid).then(vsebinaRazlicice));
              const vs = await vsebine.get(rid);
              if (cv.dataset.rid !== rid) return; // medtem izbrana druga
              if (vs?.neberljivih) ur.D.toast(ur.t("zv.chunks.unreadable", { n: vs.neberljivih })); // kosi različice, ki jih ni
              narisiSlicico(cv, { predloga: st.predloga, format: st.format, ...(vs?.ob ? { ob: vs.ob } : {}), poteze: (vs?.poteze || []).map(izZapisa), predmeti: [] });
              // sličica riše le poteze: predmeti (izračuni, grafi, slike, tiskano) se le preštejejo
              const np = ur.predmetiIz(vs, st.format).length;
              opomba.hidden = !np;
              opomba.textContent = np ? ur.t("zv.versions.objects", { n: np }) : "";
              cv.dataset.nalozeno = "1";
            } catch (e) {
              vsebine.delete(rid);
              if (cv.dataset.rid === rid) ur.D.toast(ur.napakaBesedilo(e));
            }
          };
          d.querySelectorAll("input[name=v]").forEach((x) => x.addEventListener("change", () => pokazi(x.value)));
          const prvi = d.querySelector("input[name=v]:checked");
          prvi?.focus();
          if (prvi) pokazi(prvi.value);
        },
      },
    );
    if (!v?.v || ur.strani.indexOf(st) < 0) return;
    const k = razlicice.findIndex((r) => String(r.id) === v.v);
    // med vrnitvijo je zvezek zaklenjen: poteza na stari strani bi se izgubila, ko jo zamenja vrnjena
    ur.koren.inert = true;
    ur.koren.setAttribute("aria-busy", "true");
    let stran;
    try {
      ({ stran } = await ur.shramba.obnoviRazlicico(ur.zid, st, Number(v.v)));
    } catch (e) {
      if (e?.status !== 409 || e?.code !== "zvezek_razlicica") throw e;
      // stran je bila spremenjena drugje: naloži najnovejšo, da naslednji poskus ne dobi znova spora
      const sveze = (await ur.shramba.odpri(ur.zid).catch(() => null))?.strani.find((s) => s.id === st.id);
      if (sveze && ur.strani.indexOf(st) >= 0) {
        const nova = ur.stranIzStreznika(sveze);
        ur.pogon.zamenjajStran(ur.strani.indexOf(st), nova);
        ur.izrisiSlicice();
        ur.steviloPotez();
        ur.D.toast(ur.t("zv.versions.changed"));
        return nova;
      }
      throw e;
    } finally {
      ur.koren.inert = false;
      ur.koren.removeAttribute("aria-busy");
    }
    const i = ur.strani.indexOf(st);
    if (i < 0) return; // med čakanjem izbrisana
    const nova = ur.stranIzStreznika(stran);
    ur.pogon.zamenjajStran(i, nova);
    ur.izrisiSlicice();
    ur.steviloPotez();
    ur.D.toast(ur.t("zv.versions.restored", { cas: k >= 0 ? napisi[k] : "" }));
    return nova;
  }
  return { moznostiStrani };
}
