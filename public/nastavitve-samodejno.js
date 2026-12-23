// Nastavitve se shranijo same (UX-135): vsaka sprememba v obrazcu gre takoj na strežnik, brez gumba »Shrani«.
// Pošljejo se samo spremenjena polja (primerjava s stanjem ob izpolnitvi obrazca). Ob izpadu povezave sprememba počaka
// in se pošlje znova sama ali z gumbom »Poskusi znova«; če jo strežnik zavrne, se v obrazec vrne shranjena vrednost.

const V_PROFILU = ["name", "manual_weaknesses"]; // niso v settings

// Razlika med dvema stanjema obrazca. V »zdaj« undefined pomeni, da polje trenutno ni veljavno (ne pošlje se);
// v »prej« pa, da se je ob izpolnitvi še nalagalo: prva znana vrednost ni učenčeva sprememba.
export function razlika(prej, zdaj) {
  const out = {};
  for (const k of Object.keys(zdaj)) if (zdaj[k] !== undefined && prej[k] !== undefined && zdaj[k] !== prej[k]) out[k] = zdaj[k];
  return out;
}

export function telo(polja) {
  const out = {};
  const settings = {};
  for (const [k, v] of Object.entries(polja)) (V_PROFILU.includes(k) ? out : settings)[k] = v;
  if (Object.keys(settings).length) out.settings = settings;
  return out;
}

// Strežnik je vrednost zavrnil (npr. neprimerno ime); ponovni poskus ne pomaga. Vse drugo je začasno, tudi 409 (profil
// je odprt na drugi napravi), 423 (zaklenjen) in 401 (prijava je potekla).
const zavrnjeno = (err) => [400, 404, 413, 422].includes(err?.status);

const CAKAJ_MS = 10_000; // ponovni poskus po izpadu; vsak naslednji čaka dvakrat dlje, največ 2 min

// Neposlane spremembe profila v napravi (polje → { v, t }): preživijo osvežitev strani, menjavo profila in odhod iz
// Nastavitev, pošljejo pa se samo v svoj profil in vsaka najpozneje v enem dnevu (potem bi lahko prepisala novejšo z
// druge naprave). Berejo se vsakič znova, da stara iz enega zavihka ne prepiše novejše iz drugega. Odjava in izbris
// profila jih pobrišeta (offline.js PRIVATE_KEYS, clearProfile).
const DAN = 86_400_000;
const kljucCaka = (id) => `evklid.nastavitve.${id}`;
export function vNapravi() {
  const spomin = {}; // brez localStorage (zaseben način, polna shramba)
  return {
    beri(id) {
      let c = spomin[id];
      try {
        c ||= JSON.parse(localStorage.getItem(kljucCaka(id)) || "{}");
      } catch {}
      return Object.fromEntries(Object.entries(c || {}).filter(([, z]) => Date.now() - z?.t < DAN));
    },
    profili() {
      try {
        return Object.keys(localStorage).map((k) => /^evklid\.nastavitve\.(\d+)$/.exec(k)?.[1]).filter(Boolean);
      } catch {
        return [];
      }
    },
    pisi(id, c) {
      try {
        if (Object.keys(c).length) localStorage.setItem(kljucCaka(id), JSON.stringify(c));
        else localStorage.removeItem(kljucCaka(id));
        delete spomin[id];
      } catch {
        spomin[id] = c;
      }
    },
  };
}
const vrednosti = (c) => Object.fromEntries(Object.entries(c).map(([k, z]) => [k, z.v]));

const enako = (a, b) => JSON.stringify(a ?? null) === JSON.stringify(b ?? null);

// En zavihek naenkrat pošilja nastavitve profila (AUDIT-304): starejša zahteva prvega zavihka, ki je še na poti, sicer
// prepiše novejšo izbiro drugega. Brskalnik brez zaklepov (ali stran brez https) pošlje kot prej. Na drug zavihek čaka
// največ KLJUC_MS (dlje kot rok zahteve v app.js), nato pošlje brez zaklepa, da sprememba nikoli ne obvisi.
const KLJUC_MS = 20_000;
export async function poVrsti(id, delo, { locks = globalThis.navigator?.locks, cakaj = KLJUC_MS } = {}) {
  if (!locks) return delo();
  const stop = new AbortController();
  const ura = setTimeout(() => stop.abort(), cakaj);
  let zacetek = false;
  try {
    return await locks.request(kljucCaka(id), { signal: stop.signal }, () => ((zacetek = true), clearTimeout(ura), delo()));
  } catch (err) {
    if (zacetek) throw err;
    return delo();
  } finally {
    clearTimeout(ura);
  }
}

// beri(): polja obrazca; idProfila(): odprt profil; shrani(id, telo), svez(id) → profil; shranjeno(profil), napolni(): app.js;
// nalaga(): predmeti študijskega programa so še na poti; stanje("ok" | "napaka" | "zavrnjeno" | "tiho", err, prvic).
export function samodejno({ beri, idProfila, shrani, svez = async () => null, shranjeno, napolni, osvezi = napolni, nalaga = () => false, stanje, shramba = vNapravi(), cakajMs = CAKAJ_MS, vrstniRed = poVrsti }) {
  let osnova = null; // zadnje stanje obrazca, že primerjano
  let profil = null; // profil, iz katerega je obrazec izpolnjen
  let poteka = null; // obljuba klica na poti (z vsemi, ki mu sledijo)
  let ura = null;
  let poskus = 0;
  let zavrnitev = false; // sporočila o zavrnjenem imenu »Shranjeno« za druge spremembe ne prekrije
  let vNapaki = false; // vrstica pove, da sprememba ni shranjena
  const umiri = () => {
    clearTimeout(ura);
    poskus = 0;
    vNapaki = false;
    stanje("tiho"); // nič več ne čaka (poslal jo je drug zavihek, čez dan je zastarala): vrstica z napako gre
  };
  const caka = (id) => Object.keys(shramba.beri(id)).length > 0;
  // Spremembo je poslal drug zavihek: tu velja, kar je zdaj shranjeno, sicer bi obrazec kazal staro in izbire ne bi poslal.
  async function prevzemi(id) {
    umiri();
    const nov = await svez(id).catch(() => null);
    if (!nov || id !== idProfila() || caka(id)) return; // medtem nova izbira: velja ta in gre za prevzemom
    shranjeno(nov);
    osvezi();
  }

  // Vedno odprti profil; spremembe drugega počakajo, da je spet odprt. Obljuba velja, ko ni več česa poslati ali je klic padel.
  function poslji() {
    const id = idProfila();
    if (poteka) return poteka;
    const prevzem = vNapaki && !caka(id);
    if (!id || (!prevzem && !caka(id))) return Promise.resolve(vNapaki && umiri());
    clearTimeout(ura);
    return (poteka = (prevzem ? prevzemi(id).then(() => vrsta(idProfila())) : vrsta(id)).finally(() => (poteka = null)));
  }

  async function vrsta(id) {
    for (; id && caka(id); id = idProfila()) if (!(await vrstniRed(id, () => posljiPaket(id)))) return;
  }

  // En klic; true = nadaljuj z naslednjim paketom.
  async function posljiPaket(id) {
    const paket = shramba.beri(id); // prebran šele zdaj, ko je zavihek na vrsti: zadnja izbira iz vseh zavihkov
    if (!Object.keys(paket).length) return await prevzemi(id), true;
    const opravi = (polja) => {
      const c = shramba.beri(id);
      for (const k of polja) if (c[k] && c[k].t === paket[k].t && enako(c[k].v, paket[k].v)) delete c[k]; // medtem spremenjeno ostane
      shramba.pisi(id, c);
    };
    try {
      const nov = await shrani(id, telo(vrednosti(paket)));
      poskus = 0;
      vNapaki = false;
      opravi(Object.keys(paket));
      shranjeno(nov);
      if (id !== idProfila() || caka(id)) return true;
      stanje(zavrnitev ? "tiho" : "ok");
      zavrnitev = false;
      return true;
    } catch (err) {
      // Drug (zaklenjen) profil ni razlog za izgubo: po menjavi profila je zavrnjena samo neveljavna vrednost.
      const zavrni = zavrnjeno(err) && (err.status === 400 || id === idProfila());
      // Zavrnjeno ime ne sme odnesti drugih sprememb iz istega paketa.
      if (zavrni) opravi("name" in paket ? ["name"] : Object.keys(paket));
      if (id !== idProfila()) return true;
      if (zavrni) {
        zavrnitev = true;
        stanje("zavrnjeno", err);
        napolni();
        if (!caka(id)) zavrnitev = false;
        return true;
      }
      vNapaki = true;
      stanje("napaka", err, poskus === 0);
      // Prijava je potekla: samodejni poskusi ne pomagajo, sprememba gre po prijavi (izbira profila v app.js).
      if (err?.status !== 401) ura = setTimeout(poslji, Math.min(cakajMs * 2 ** poskus++, 120_000));
      return false;
    }
  }

  return {
    // Profil z neposlanimi spremembami: obrazec ob ponovnem odprtju pokaže, kar je učenec izbral, ne starega.
    zCakajocim(st) {
      const { settings, ...ostalo } = telo(vrednosti(shramba.beri(st.id)));
      if (ostalo.manual_weaknesses !== undefined) ostalo.manual_weaknesses = ostalo.manual_weaknesses.split(",").map((x) => x.trim()).filter(Boolean);
      return { ...st, ...ostalo, settings: { ...st.settings, ...settings } };
    },
    // Obrazec je izpolnjen iz profila: od tu naprej je vsaka razlika učenčeva sprememba.
    izpolnjen() {
      if (profil !== idProfila()) {
        profil = idProfila();
        poskus = 0;
        stanje("tiho");
      }
      osnova = beri();
      if (!nalaga()) for (const k of Object.keys(osnova)) osnova[k] ??= null;
      poslji();
    },
    preveri() {
      if (!osnova || profil !== idProfila()) return;
      const zdaj = beri();
      const nove = razlika(osnova, zdaj);
      const sprememba = Object.keys(nove).length > 0;
      for (const [k, v] of Object.entries(zdaj)) {
        if (v !== undefined) osnova[k] = v;
        // Učenec je izbral drug program, preden so prišli predmeti prejšnjega: predmet bo treba poslati.
        else if (sprememba) osnova[k] ??= null;
      }
      if (!sprememba) return;
      const c = shramba.beri(profil);
      for (const [k, v] of Object.entries(nove)) c[k] = { v, t: Date.now() };
      shramba.pisi(profil, c);
      poslji();
    },
    // Nastavitev je medtem spremenil inštruktor ali meni profila: velja novejše, čakajoča stara ne gre več čez.
    opusti(prej, nov) {
      const c = shramba.beri(nov.id);
      const prejCaka = Object.keys(c).length;
      for (const k of Object.keys(c)) if (!V_PROFILU.includes(k) && !enako(prej.settings[k], nov.settings[k])) delete c[k];
      shramba.pisi(nov.id, c);
      if (prejCaka && !Object.keys(c).length && nov.id === idProfila()) umiri();
    },
    poslji,
    // Pred odjavo, ki shrambo pobriše (app.js predOdjavo): odprti profil, nato spremembe drugih profilov, vsaka v svojega.
    async odjava() {
      await poslji();
      for (const id of shramba.profili()) if (id !== String(idProfila())) await shrani(id, telo(vrednosti(shramba.beri(id)))).then(() => shramba.pisi(id, {}), () => {});
    },
  };
}

// Obrazec Nastavitve: branje polj in poslušalci. d: { t, toast, idProfila, solaIzbrana, nalaga, shrani, shranjeno, napolni, cilj }.
export function initSamodejno(form, d) {
  const vrstica = form.querySelector("#settings-state");
  const gumb = vrstica.querySelector("button");
  let tipka = null; // besedilno polje, v katerem učenec prav zdaj piše: napol vpisano ni nova vrednost in se ne prepiše
  let odlozeno = false; // obrazec bo izpolnjen, ko konča
  const beri = () => {
    const sola = d.solaIzbrana();
    const uni = form.educational_track.value === "UNIVERZA";
    const predmet = uni ? form.study_course.selectedOptions[0] : null;
    const zaIzbiro = sola && !(uni && (d.nalaga() || !predmet));
    const vnos = (polje) => (tipka === polje ? undefined : polje.value);
    const datum = form.goal_date;
    // Datum, ki se še tipka (nepopolno ali leto 0002), ni nova vrednost.
    const datumOk = !datum || !(datum.validity.badInput || (datum.validity.rangeUnderflow && datum.value !== datum.defaultValue));
    const cilj = d.cilj();
    const vmes = d.ciljVmes(); // samo, kar je učenec spremenil med nedokončano izbiro šole
    return {
      name: vnos(form.elements.name)?.trim() || undefined,
      manual_weaknesses: vnos(form.manual_weaknesses),
      school_system: sola ? form.school_system.value : undefined,
      educational_track: sola ? form.educational_track.value : undefined,
      study_program: sola ? (uni ? form.study_program.value : "") : undefined,
      curriculum_level: sola ? form.curriculum_level.value : undefined,
      subject: zaIzbiro ? (uni ? predmet.dataset.subject : form.subject.value) : undefined,
      study_course: zaIzbiro ? (uni ? form.study_course.value : "") : undefined,
      solving_mode: form.querySelector("input[name=solving_mode]:checked")?.value,
      personality_setting: form.personality_setting.value,
      gender: form.gender.value,
      dialect: form.dialect.value,
      data_mode: form.data_mode.value,
      games: form.games.checked ? "off" : "on",
      detailed: form.detailed.value === "1",
      xp_goal: Number(form.xp_goal.value),
      // Med izbiro šole so cilji še od nepopolne izbire (npr. OŠ brez razreda nima mature).
      goal: sola ? cilj.goal : undefined,
      goal_date: !datumOk ? undefined : sola ? cilj.goal_date : vmes.goal_date,
      goal_reminder: sola ? cilj.goal_reminder : vmes.goal_reminder,
    };
  };
  // Mirno stanje: spremembe se shranijo same; nedokončana izbira šole se ne, zato vrstica pove, da velja še stara.
  const mirno = () => {
    const sola = d.solaIzbrana();
    vrstica.classList.toggle("nedokoncano", !sola);
    vrstica.querySelector("span").textContent = d.t(sola ? "set.autosave" : "set.schoolPending");
  };
  const napolni = () => (tipka ? (odlozeno = true) : d.napolni());
  const s = samodejno({
    ...d,
    beri,
    napolni,
    osvezi: () => d.solaIzbrana() && napolni(), // nedokončana izbira šole ostane
    stanje(kaj, err, prvic) {
      const napaka = kaj === "napaka";
      const izGumba = document.activeElement === gumb;
      vrstica.classList.toggle("warn", napaka);
      gumb.hidden = !napaka;
      if (napaka) vrstica.querySelector("span").textContent = d.t("set.notSaved");
      else mirno();
      if (izGumba && !napaka) vrstica.focus({ preventScroll: true }); // gumb je izginil
      if (kaj === "ok") d.toast(d.t("common.saved"), "check");
      if (napaka && prvic && !vrstica.offsetParent) d.toast(d.t("set.notSaved")); // v Nastavitvah je vrstica vidna
      if (kaj === "zavrnjeno") d.toast(err?.body?.code === "ime_neprimerno" ? d.t("set.nameBad") : err?.message || d.t("set.notSaved"));
    },
  });
  // Po dogodku: najprej se odzovejo polja sama (izbira šole, cilj, stikala), nato primerjava s shranjenim.
  const kmalu = () =>
    setTimeout(() => {
      s.preveri();
      if (!vrstica.classList.contains("warn")) mirno();
      if (odlozeno && !tipka) (odlozeno = false), d.napolni();
    });
  form.addEventListener("input", (e) => {
    if ([form.elements.name, form.manual_weaknesses].includes(e.target)) tipka = e.target;
  });
  form.addEventListener("change", (e) => {
    if (e.target === tipka) tipka = null;
    if (e.target.name === "pace") d.toast(d.t("common.saved"), "check");
    else kmalu();
  });
  form.addEventListener("click", kmalu);
  form.addEventListener("focusout", (e) => {
    if (e.target === tipka) tipka = null;
    if (e.target === form.goal_date && e.target.validity.rangeUnderflow) d.toast(e.target.validationMessage); // pretekli datum, ko je vpisan
    if (e.target === form.elements.name && !e.target.value.trim()) e.target.value = d.ime(); // prazno ime: ostane shranjeno
    kmalu();
  });
  gumb.addEventListener("click", s.poslji);
  window.addEventListener("online", s.poslji);
  return s;
}
