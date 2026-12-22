// Nastavitve se shranijo same (UX-135): vsaka sprememba v obrazcu gre takoj na strežnik, brez gumba »Shrani«.
// Pošljejo se samo spremenjena polja (primerjava s stanjem ob izpolnitvi obrazca). Ob izpadu povezave sprememba počaka
// in se pošlje znova sama ali z gumbom »Poskusi znova«; če jo strežnik zavrne, se v obrazec vrne shranjena vrednost.

// Polja, ki imajo smisel samo skupaj: ob spremembi enega gre cela skupina.
const SKUPINE = [
  ["school_system", "educational_track", "study_program", "curriculum_level", "subject", "study_course"],
  ["goal", "goal_date", "goal_reminder"],
];
const V_PROFILU = ["name", "manual_weaknesses"]; // niso v settings

// Razlika med dvema stanjema obrazca. V »zdaj« undefined pomeni, da polje trenutno ni veljavno (ne pošlje se);
// v »prej« pa, da se je ob izpolnitvi še nalagalo: prva znana vrednost ni učenčeva sprememba.
export function razlika(prej, zdaj) {
  const out = {};
  for (const k of Object.keys(zdaj)) if (zdaj[k] !== undefined && prej[k] !== undefined && zdaj[k] !== prej[k]) out[k] = zdaj[k];
  for (const s of SKUPINE) if (s.some((k) => k in out)) for (const k of s) if (zdaj[k] !== undefined) out[k] = zdaj[k];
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

// beri(): polja obrazca; idProfila(): odprt profil; shrani(id, telo) → profil; shranjeno(profil), napolni(): app.js;
// nalaga(): predmeti študijskega programa so še na poti; stanje("ok" | "napaka" | "zavrnjeno" | "", err): sporočilo učencu.
export function samodejno({ beri, idProfila, shrani, shranjeno, napolni, nalaga = () => false, stanje, cakajMs = CAKAJ_MS }) {
  let osnova = null; // zadnje poslano ali prebrano stanje obrazca
  let profil = null; // profil, ki mu osnova pripada
  let caka = {}; // neposlane spremembe profila
  let poteka = false;
  let ura = null;
  let poskus = 0;
  let znova = false; // obrazec je bil med čakanjem izpolnjen s starimi podatki

  async function poslji() {
    if (poteka || !Object.keys(caka).length) return;
    clearTimeout(ura);
    poteka = true;
    const id = profil;
    const paket = caka;
    caka = {};
    try {
      const nov = await shrani(id, telo(paket));
      poteka = false;
      poskus = 0;
      if (id !== profil) return poslji();
      shranjeno(nov);
      if (Object.keys(caka).length) return poslji();
      stanje("ok");
      if (znova) napolni();
    } catch (err) {
      poteka = false;
      if (id !== profil) return poslji();
      if (zavrnjeno(err)) {
        // Zavrnjeno ime ne sme odnesti drugih sprememb iz istega paketa.
        const { name, ...ostalo } = paket;
        if (name !== undefined) caka = { ...ostalo, ...caka };
        stanje("zavrnjeno", err);
        znova = true;
        if (Object.keys(caka).length) return poslji();
        napolni();
      } else {
        caka = { ...paket, ...caka };
        stanje("napaka", err);
        ura = setTimeout(poslji, Math.min(cakajMs * 2 ** poskus++, 120_000));
      }
    }
  }

  return {
    // Obrazec je izpolnjen iz profila: od tu naprej je vsaka razlika učenčeva sprememba.
    izpolnjen() {
      if (profil !== idProfila()) {
        profil = idProfila();
        caka = {};
        stanje("");
      }
      osnova = beri();
      if (!nalaga()) for (const k of Object.keys(osnova)) osnova[k] ??= null;
      znova = poteka || !!Object.keys(caka).length;
      if (znova) poslji();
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
      Object.assign(caka, nove);
      poslji();
    },
    poslji,
  };
}

// Obrazec Nastavitve: branje polj in poslušalci. d: { t, toast, idProfila, solaIzbrana, nalaga, shrani, shranjeno, napolni, cilj }.
export function initSamodejno(form, d) {
  const vrstica = form.querySelector("#settings-state");
  const beri = () => {
    const sola = d.solaIzbrana();
    const uni = form.educational_track.value === "UNIVERZA";
    const predmet = uni ? form.study_course.selectedOptions[0] : null;
    const zaIzbiro = sola && !(uni && (d.nalaga() || !predmet));
    const datum = form.goal_date;
    // Datum, ki se še tipka (nepopolno ali leto 0002), ni nova vrednost.
    const datumOk = !datum || !(datum.validity.badInput || (datum.validity.rangeUnderflow && datum.value !== datum.defaultValue));
    const cilj = d.cilj();
    return {
      name: form.name.value.trim() || undefined,
      manual_weaknesses: form.manual_weaknesses.value,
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
      goal: cilj.goal,
      goal_date: datumOk ? cilj.goal_date : undefined,
      goal_reminder: cilj.goal_reminder,
    };
  };
  // Mirno stanje: spremembe se shranijo same; nedokončana izbira šole se ne, zato vrstica pove, kaj manjka.
  const mirno = () => d.t(d.solaIzbrana() ? "set.autosave" : "set.finishSchool");
  const s = samodejno({
    ...d,
    beri,
    stanje(kaj, err) {
      vrstica.classList.toggle("warn", kaj === "napaka");
      vrstica.querySelector("span").textContent = kaj === "napaka" ? d.t("set.notSaved") : mirno();
      vrstica.querySelector("button").hidden = kaj !== "napaka";
      if (kaj === "ok") d.toast(d.t("common.saved"), "check");
      if (kaj === "napaka") d.toast(d.t("set.notSaved"));
      if (kaj === "zavrnjeno") d.toast(err?.message || d.t("set.notSaved"));
    },
  });
  // Po dogodku: najprej se odzovejo polja sama (izbira šole, cilj, stikala), nato primerjava s shranjenim.
  const kmalu = () =>
    setTimeout(() => {
      s.preveri();
      if (!vrstica.classList.contains("warn")) vrstica.querySelector("span").textContent = mirno();
    });
  form.addEventListener("change", (e) => (e.target.name === "pace" ? d.toast(d.t("common.saved"), "check") : kmalu()));
  form.addEventListener("click", kmalu);
  form.addEventListener("focusout", (e) => {
    if (e.target === form.elements.name && !e.target.value.trim()) e.target.value = d.ime(); // prazno ime: ostane shranjeno
    kmalu();
  });
  vrstica.querySelector("button").addEventListener("click", s.poslji);
  window.addEventListener("online", s.poslji);
  return s;
}
