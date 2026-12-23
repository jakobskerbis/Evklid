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

// Strežnik je spremembo zavrnil (npr. neprimerno ime); ponovni poskus ne pomaga. Vse drugo je začasno.
const zavrnjeno = (err) => err?.status >= 400 && err.status < 500 && ![401, 408, 425, 429].includes(err.status);

const CAKAJ_MS = 10_000; // ponovni poskus po izpadu; vsak naslednji čaka dvakrat dlje, največ 2 min

// Neposlane spremembe profila v napravi: preživijo osvežitev strani, menjavo profila in odhod iz Nastavitev, pošljejo pa
// se samo v svoj profil in najpozneje v enem dnevu (potem bi lahko prepisale novejše z druge naprave). Odjava in izbris
// profila jih pobrišeta (offline.js PRIVATE_KEYS, clearProfile).
const DAN = 86_400_000;
export const kljucCaka = (id) => `evklid.nastavitve.${id}`;
export const vNapravi = {
  beri(id) {
    try {
      const z = JSON.parse(localStorage.getItem(kljucCaka(id)) || "null");
      return z?.polja && Date.now() - z.t < DAN ? z.polja : {};
    } catch {
      return {};
    }
  },
  pisi(id, polja) {
    try {
      if (Object.keys(polja).length) localStorage.setItem(kljucCaka(id), JSON.stringify({ t: Date.now(), polja }));
      else localStorage.removeItem(kljucCaka(id));
    } catch {}
  },
};

const enako = (a, b) => JSON.stringify(a ?? null) === JSON.stringify(b ?? null);

// beri(): polja obrazca; idProfila(): odprt profil; shrani(id, telo) → profil; shranjeno(profil), napolni(): app.js;
// nalaga(): predmeti študijskega programa so še na poti; stanje("ok" | "napaka" | "zavrnjeno" | "tiho", err, prvic).
export function samodejno({ beri, idProfila, shrani, shranjeno, napolni, nalaga = () => false, stanje, shramba = vNapravi, cakajMs = CAKAJ_MS }) {
  let osnova = null; // zadnje stanje obrazca, že primerjano
  let profil = null; // profil, iz katerega je obrazec izpolnjen
  let poteka = false;
  let ura = null;
  let poskus = 0;
  let zavrnitev = false; // sporočila o zavrnjenem imenu »Shranjeno« za druge spremembe ne prekrije
  const caka = {}; // profil → neposlane spremembe (kopija tega, kar je v napravi; velja tudi brez localStorage)
  const cakaZa = (id) => (caka[id] ||= shramba.beri(id));
  const zapisi = (id) => shramba.pisi(id, caka[id]);

  async function poslji() {
    const id = idProfila(); // vedno odprti profil; spremembe drugega počakajo, da je spet odprt
    if (poteka || !id || !Object.keys(cakaZa(id)).length) return;
    clearTimeout(ura);
    poteka = true;
    const paket = { ...caka[id] };
    const opravi = (polja) => {
      for (const [k, v] of Object.entries(polja)) if (k in caka[id] && enako(caka[id][k], v)) delete caka[id][k]; // medtem spremenjeno ostane
      zapisi(id);
    };
    try {
      const nov = await shrani(id, telo(paket));
      poteka = false;
      poskus = 0;
      opravi(paket);
      shranjeno(nov);
      if (id !== idProfila() || Object.keys(caka[id]).length) return poslji();
      stanje(zavrnitev ? "tiho" : "ok");
      zavrnitev = false;
    } catch (err) {
      poteka = false;
      // Drug (zaklenjen) profil ni razlog za izgubo: 401 ali 403 po menjavi profila ni zavrnjena vrednost.
      const zavrni = zavrnjeno(err) && (err.status === 400 || id === idProfila());
      // Zavrnjeno ime ne sme odnesti drugih sprememb iz istega paketa.
      if (zavrni) opravi("name" in paket ? { name: paket.name } : paket);
      if (id !== idProfila()) return poslji();
      if (zavrni) {
        zavrnitev = true;
        stanje("zavrnjeno", err);
        napolni();
        if (Object.keys(caka[id]).length) return poslji();
        zavrnitev = false;
      } else {
        stanje("napaka", err, poskus === 0);
        ura = setTimeout(poslji, Math.min(cakajMs * 2 ** poskus++, 120_000));
      }
    }
  }

  return {
    // Profil z neposlanimi spremembami: obrazec ob ponovnem odprtju pokaže, kar je učenec izbral, ne starega.
    zCakajocim(st) {
      const { settings, ...ostalo } = telo(cakaZa(st.id));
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
      Object.assign(cakaZa(profil), nove);
      zapisi(profil);
      poslji();
    },
    // Nastavitev je medtem spremenil inštruktor ali meni profila: velja novejše, čakajoča stara ne gre več čez.
    opusti(prej, nov) {
      const c = cakaZa(nov.id);
      for (const k of Object.keys(c)) if (!V_PROFILU.includes(k) && !enako(prej.settings[k], nov.settings[k])) delete c[k];
      zapisi(nov.id);
    },
    poslji,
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
      goal_date: sola && datumOk ? cilj.goal_date : undefined,
      goal_reminder: sola ? cilj.goal_reminder : undefined,
    };
  };
  // Mirno stanje: spremembe se shranijo same; nedokončana izbira šole se ne, zato vrstica pove, da velja še stara.
  const mirno = () => {
    const sola = d.solaIzbrana();
    vrstica.classList.toggle("nedokoncano", !sola);
    vrstica.querySelector("span").textContent = d.t(sola ? "set.autosave" : "set.schoolPending");
  };
  const s = samodejno({
    ...d,
    beri,
    napolni: () => (tipka ? (odlozeno = true) : d.napolni()),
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
    if (e.target === form.goal_date && e.target.validity.rangeUnderflow) d.toast(e.target.validationMessage); // pretekli datum
    if (e.target.name === "pace") d.toast(d.t("common.saved"), "check");
    else kmalu();
  });
  form.addEventListener("click", kmalu);
  form.addEventListener("focusout", (e) => {
    if (e.target === tipka) tipka = null;
    if (e.target === form.elements.name && !e.target.value.trim()) e.target.value = d.ime(); // prazno ime: ostane shranjeno
    kmalu();
  });
  gumb.addEventListener("click", s.poslji);
  window.addEventListener("online", s.poslji);
  return s;
}
