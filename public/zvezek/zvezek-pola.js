// Zvezek, del urejevalnika (iz zvezek.js odpriZvezek): naloga s pole na stran, pola v zvezku (funkcija 13) in
// fotografija naloge. Stanje urejevalnika pride prek ur (getterji v zvezek.js).
import { FORMATI } from "./poteza.js";
import { okence } from "./knjiznica.js";
import { predmetIzZapisa, noviId } from "./evklid.js";
import { KARO, CRTE } from "./oblike.js";
import { naloziPolo, povzetek, kljucNaloge, najdiNalogo, htmlNaloge, vsotaTock, popraviPrepis, htmlFotoNaloge, poravnajVrstice } from "./naloga.js";

export function ustvariPolo(ur) {
  // Gumb »Naloga« v traku strani: izbira pole in naloge, naloga se prilepi na vrh nove strani za tekočo.
  async function prilepiNalogo() {
    let papers;
    try {
      papers = ur.urejenePole(await ur.naloziKatalog());
    } catch (e) {
      return ur.D.toast(ur.napakaBesedilo({ mreza: true }));
    }
    if (!papers.length) return ur.D.toast(ur.t("zv.task.none"));
    const moznosti = papers.map((e) => `<option value="${ur.esc(e.id)}">${ur.esc(ur.kratkaOznaka(e))}</option>`).join("");
    const html = `<h2>${ur.esc(ur.t("zv.task.pick"))}</h2>
      <label class="zv-polje"><span>${ur.esc(ur.t("zv.task.paper"))}</span><select name="pola" required>${moznosti}</select></label>
      <label class="zv-polje zv-n-izbira"><span>${ur.esc(ur.t("zv.task.task"))}</span><select name="naloga" required disabled><option value="">${ur.esc(ur.t("zv.task.loading"))}</option></select></label>`;
    const napolni = async (d) => {
      const pola = d.querySelector("[name=pola]"), naloga = d.querySelector("[name=naloga]");
      const id = pola.value;
      naloga.disabled = true;
      try {
        const paper = await naloziPolo(id);
        if (pola.value !== id) return;
        // »Naloga A3 · 1. pola – začetek besedila«
        naloga.innerHTML = paper.tasks
          .map((tk) => {
            const ime = [ur.t("zv.task.title", { n: `${tk.section || ""}${tk.n}` }), tk.pola ? ur.t("zv.task.pola", { n: tk.pola }) : ""].filter(Boolean).join(" · ");
            const zacetek = povzetek(tk.intro || tk.parts[0]?.text, 48);
            return `<option value="${ur.esc(kljucNaloge(tk))}">${ur.esc(zacetek ? `${ime} – ${zacetek}…` : ime)}</option>`;
          })
          .join("");
        naloga.disabled = false;
      } catch {
        if (pola.value !== id) return;
        naloga.innerHTML = `<option value="">${ur.esc(ur.t("zv.task.missing"))}</option>`;
      }
    };
    const v = await okence(html, { t: ur.t, esc: ur.esc, potrdi: ur.t("zv.task.insert"), ob: (d) => (d.querySelector("[name=pola]").addEventListener("change", () => napolni(d)), napolni(d)) });
    if (!v?.pola || !v.naloga) return;
    const vnos = `${v.pola}#${v.naloga}`;
    const r = await najdiNalogo(vnos).catch(() => null);
    if (!r) return ur.D.toast(ur.t("zv.task.missing"));
    await ur.katex;
    await naVrhNoveStrani({ vrsta: "naloga", vnos }, htmlNaloge(r.paper, r.tk, { rich: ur.bogato, esc: ur.esc, t: ur.t, vir: ur.oznakaPole(v.pola, papers), podobna: !ur.samoBranje }));
  }
  // Naloga (ali naloga s fotografije) na vrhu nove strani za tekočo: mere po izrisu (html), predmet preverjen kot ob
  // branju s strežnika (stran, ki je strežnik ne sprejme, se ne bi več shranila).
  async function naVrhNoveStrani(predmet, html) {
    if (!ur.koren.isConnected) return; // zvezek je že zaprt (okence je ostalo čez knjižnico)
    const mere = await mereNaloge(predmet.vrsta, html, ur.strani[ur.pogon.tekoca]?.predloga);
    const novo = predmetIzZapisa({ ...predmet, id: noviId(), x: ur.ROB_NALOGE, y: ur.ROB_NALOGE, w: FORMATI.a4[0] - 2 * ur.ROB_NALOGE, ...mere, c: ur.comma ? 1 : 0 });
    if (!novo) return ur.D.toast(ur.t(predmet.vrsta === "foto" ? "zv.photo.fail" : predmet.vrsta === "vaja" ? "zv.similar.fail" : "zv.task.missing"));
    const i = ur.pogon.tekoca;
    // naloga je postavljena za A4 pokončno (funkcija 30): nova stran je taka, tudi v zvezku z drugo velikostjo
    await ur.novaStranZa(i, [], [novo], undefined, "a4");
    ur.pogon.pojdiNaStran(i + 1);
  }
  // Pola v zvezku (funkcija 13): prva naloga na prvo (prazno) stran, vsaka naslednja na novo stran za zadnjo. Meja
  // strani (strežnik) ustavi polnjenje z napako; že dodane naloge ostanejo.
  // Prva naloga gre na prazno prvo stran brez koraka zgodovine (Razveljavi je ne odstrani, kot nalog na novih straneh).
  // zc: začetek reševanja (minute od 1970), za porabljen čas ob oddaji.
  let polnimPolo = false;
  async function napolniPolo(vnosi) {
    polnimPolo = true;
    let dodanih = 0;
    try {
      const papers = await ur.naloziKatalog().catch(() => null);
      await ur.katex;
      const zc = Math.floor(Date.now() / 60000);
      for (const vnos of vnosi) {
        if (!ur.koren.isConnected) return;
        const r = await najdiNalogo(vnos).catch(() => null);
        if (!r) continue;
        const html = htmlNaloge(r.paper, r.tk, { rich: ur.bogato, esc: ur.esc, t: ur.t, vir: ur.oznakaPole(r.paper.id, papers), zaklenjeno: true, podobna: !ur.samoBranje });
        const mere = await mereNaloge("naloga", html, ur.strani.at(-1)?.predloga);
        const novo = predmetIzZapisa({ vrsta: "naloga", vnos, id: noviId(), x: ur.ROB_NALOGE, y: ur.ROB_NALOGE, w: FORMATI.a4[0] - 2 * ur.ROB_NALOGE, ...mere, c: ur.comma ? 1 : 0, pz: 1, zc });
        if (!novo || !ur.koren.isConnected) continue;
        // prazna prva stran (učenec morda že piše: tedaj gre naloga na novo stran)
        const prva = !dodanih && ur.strani.length === 1 && !ur.strani[0].poteze.length && !ur.strani[0].predmeti.length && !ur.strani[0].format;
        try {
          if (prva) {
            ur.strani[0].predmeti.push(novo);
            ur.pogon.osveziPredmete(0);
            await ur.shramba.shraniZdaj(ur.zid, ur.strani[0]);
          } else await ur.novaStranZa(ur.strani.length - 1, [], [novo], undefined, "a4");
        } catch (e) {
          ur.c.napaka(e);
          break;
        }
        dodanih++;
      }
    } finally {
      polnimPolo = false;
      if (ur.koren.isConnected) {
        ur.oznaciPolo();
        ur.pogon.pojdiNaStran(0);
        if (dodanih < vnosi.length)
          await okence(`<h2>${ur.esc(ur.t("zv.exam.new"))}</h2><p>${ur.esc(ur.t("zv.exam.partial", { a: dodanih, b: vnosi.length }))}</p>`, { t: ur.t, esc: ur.esc, potrdi: ur.t("zv.close"), brezPreklica: true });
      }
    }
  }
  // Skupaj točk oddane pole (pz 2) istega izpita v tem zvezku, za točkovnik.
  async function skupajPole(paperId) {
    const naloge = ur.strani.flatMap((st) => st.predmeti.filter((p) => p.vrsta === "naloga" && p.pz === 2 && p.vnos.startsWith(`${paperId}#`)));
    let got = 0, max = 0;
    for (const p of naloge) {
      const r = await najdiNalogo(p.vnos).catch(() => null);
      if (!r) continue;
      const v = vsotaTock(r.tk, p.tocke || {});
      got += v.got;
      max += v.max;
    }
    return naloge.length > 1 ? { got, max } : null;
  }
  // »Oddaj polo«: po potrditvi se točkovnik odklene pri vseh nalogah pole v tem zvezku (vsaka stran je en korak
  // zgodovine; Razveljavi bi ga spet zaklenil).
  async function oddajPolo() {
    if (ur.samoBranje) return ur.D.toast(ur.t("zv.readOnly"));
    if (polnimPolo) return ur.D.toast(ur.t("zv.exam.filling"));
    const ok = await okence(`<h2>${ur.esc(ur.t("zv.exam.submit"))}</h2><p>${ur.esc(ur.t("zv.exam.confirm"))}</p>`, { t: ur.t, esc: ur.esc, potrdi: ur.t("zv.exam.submit") });
    if (!ok) return;
    let zc = Infinity, prva = null;
    for (const st of ur.strani)
      for (const p of [...st.predmeti])
        if (p.vrsta === "naloga" && p.pz === 1) {
          if (p.zc < zc) zc = p.zc;
          prva ||= p;
          ur.pogon.zamenjajPredmet(p, { ...p, id: noviId(), pz: 2 });
        }
    ur.oznaciPolo();
    // porabljen čas glede na dovoljenega (minute dela pole ali cele pole)
    let cas = "";
    const r = prva && (await najdiNalogo(prva.vnos).catch(() => null));
    if (r && Number.isFinite(zc)) {
      const deli = new Set(ur.strani.flatMap((st) => st.predmeti.filter((p) => p.vrsta === "naloga" && p.pz === 2 && p.vnos.startsWith(`${r.paper.id}#`)).map((p) => p.vnos.split("#")[1].split("-")[0])));
      const dovoljeno = r.paper.polas?.length && deli.size === 1 ? r.paper.polas.find((x) => String(x.pola) === [...deli][0])?.minutes : r.paper.minutes;
      const porabljeno = Math.max(0, Math.floor(Date.now() / 60000) - zc);
      cas = dovoljeno ? ur.t("zv.exam.time", { min: porabljeno, max: dovoljeno }) : "";
    }
    ur.D.toast([ur.t("zv.exam.done"), cas].filter(Boolean).join(" "));
  }
  // Fotografija naloge (ideja 13, j 3. 12. 2026): fotografija gre na branje kot kamera v Inštruktorju
  // (/scan/read-task, strežnik je ne shrani), učenec prepis pregleda, nato se prilepi na vrh nove strani.
  let izbiraFoto = null;
  let beremFoto = false; // eno branje naenkrat (vsako branje je plačan klic)
  const gumbFoto = (zaseden) => {
    const b = ur.koren.querySelector("[data-zv-foto]");
    if (b) (b.disabled = zaseden), b.setAttribute("aria-busy", String(zaseden));
  };
  function prilepiFoto() {
    if (beremFoto) return ur.D.toast(ur.t("zv.photo.reading"));
    izbiraFoto ||= Object.assign(document.createElement("input"), { type: "file", accept: "image/*", hidden: true });
    izbiraFoto.value = "";
    izbiraFoto.onchange = () => {
      const f = izbiraFoto.files?.[0];
      if (!f || beremFoto) return;
      beremFoto = true;
      gumbFoto(true);
      preberiFoto(f)
        .catch((e) => ur.c.napaka(e))
        .finally(() => ((beremFoto = false), gumbFoto(false)));
    };
    ur.koren.append(izbiraFoto);
    izbiraFoto.click();
  }
  async function preberiFoto(datoteka) {
    let slika;
    try {
      slika = await ur.pomanjsajFoto(datoteka);
    } catch {
      return ur.D.toast(ur.t("zv.photo.fail"));
    }
    ur.D.toast(ur.t("zv.photo.reading"));
    let r;
    try {
      const res = await fetch(`/api/students/${encodeURIComponent(ur.D.getStudent()?.id)}/scan/read-task`, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ image: slika }) });
      r = await res.json().catch(() => ({}));
      if (!res.ok) return ur.D.toast(ur.napakaBranja(r, res.status));
      if (r.mock) return ur.D.toast(ur.t("zv.photo.unavailable"));
    } catch {
      return ur.D.toast(ur.napakaBesedilo({ mreza: true }));
    }
    if (!ur.koren.isConnected) return; // učenec je med branjem zapustil zvezek
    const besedilo = popraviPrepis(r.text).slice(0, ur.MAX_BESEDILA_FOTO).trim();
    if (!besedilo) return ur.D.toast(ur.t(r.unrelated ? "zv.photo.unrelated" : "zv.photo.fail"));
    const predmet = { vrsta: "foto", vnos: povzetek(besedilo) || ur.t("zv.photo.title"), besedilo, ...(r.figure ? { sl: 1 } : {}) };
    await ur.katex;
    const html = htmlFotoNaloge(predmet, { rich: ur.bogato, esc: ur.esc, t: ur.t });
    const ok = await okence(
      `<h2>${ur.esc(ur.t("zv.photo.check"))}</h2><p class="muted">${ur.esc(ur.t("zv.photo.checkHint"))}</p><div class="zv-foto-predogled zv-predmet" data-vrsta="foto">${html}</div>${r.more ? `<p class="zv-n-opomba">${ur.esc(ur.t("zv.photo.more"))}</p>` : ""}`,
      { t: ur.t, esc: ur.esc, potrdi: ur.t("zv.task.insert") },
    );
    if (ok) await naVrhNoveStrani(predmet, html);
  }
  // Mere naloge na strani: izris v nevidnem elementu iste širine, višina zaokrožena navzgor na cel kvadratek. Naloga,
  // daljša od strani, se pomanjša (m, v odstotkih, najmanj 30): izris v širšem stolpcu, pomanjšan na širino strani.
  async function mereNaloge(vrsta, html, predloga) {
    const [W, H] = FORMATI.a4; // naloge so na straneh A4 pokončno (naVrhNoveStrani)
    const w = W - 2 * ur.ROB_NALOGE, najvec = H - 2 * ur.ROB_NALOGE;
    const korak = ur.korakPapirja(predloga);
    const el = document.createElement("div");
    el.className = "zv-predmet";
    el.dataset.vrsta = vrsta;
    Object.assign(el.style, { width: `${w}px`, visibility: "hidden", transform: "none" });
    ur.platno.append(el);
    const naKaro = (v) => Math.max(2 * KARO, Math.ceil((v + KARO / 2) / KARO) * KARO);
    // izris kot na strani (pomanjšana v ovoju vMerilu), poravnan na vrstice papirja nove strani
    const izmeri = async (m) => {
      el.innerHTML = m ? ur.vMerilu({ w, m }, html) : html;
      await document.fonts?.ready;
      await new Promise((ok) => requestAnimationFrame(ok));
      poravnajVrstice(el, { korak, y: ur.ROB_NALOGE, m, crte: korak === CRTE });
      return naKaro(m ? (el.firstElementChild.offsetHeight * m) / 100 : el.offsetHeight);
    };
    let mere = { h: await izmeri(0) };
    for (let m = 95; mere.h > najvec && m >= 30; m -= 5) mere = { h: await izmeri(m), m };
    el.remove();
    return { ...mere, h: Math.min(najvec, mere.h) };
  }
  return { prilepiNalogo, naVrhNoveStrani, napolniPolo, skupajPole, oddajPolo, prilepiFoto };
}
