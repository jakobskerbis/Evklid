// Katera polja odgovora JSON smejo v angleščini dobiti prevod (server/prevodi/sporocila.js). Seznam je dovolilni: kar tu
// ni našteto, ostane, kot je. Tako se ne more prevesti nič, kar je napisal uporabnik (profil z imenom »Kemija«, pogovor
// »Ulomki«, naslov priprave, zapiski, odgovori), in ne besedilo soglasja, ki ga hranimo v slovenščini.
//
// Pot polja je brez številk v seznamih: units[0].topics[3].name → units.topics.name. Novo polje s strežniškim besedilom
// dodaj sem (test/jezik/sporocila-polja.test.js), nikoli pa polja, v katero piše uporabnik.

// Sporočila strežnika, ki jih noben uporabnik ne piše: v vsakem odgovoru, a samo na vrhu.
const SPOROCILA = new Set(["error", "promo_error", "selfExplain"]);
// Imena iz učnega načrta, ki jih v odgovor vedno vpiše strežnik: povsod.
const IMENA = new Set(["topicName", "topic_name", "pathLabel", "unitTitles", "facultyName", "universityName"]);
// Predmet, ki ga nosi ime (name, label …), ima id ali ključ iz učnega načrta: MAT-OS-8/3/2, UL-FKKT-KEM. Id-ji profilov,
// pogovorov, razredov in zapiskov so števila ali naključni nizi, zato ne ustrezajo.
const ID_NACRTA = /^(?:(?:MAT|FIZ|KEM|BIO|NAR|GEO|RAC|EKO)-[A-Z0-9]|(?:UL|UM|UP|UNG)-[A-Z])/;
const OB_ID = new Set(["name", "label", "title", "unit", "goals", "topic", "faculty", "university"]);

// Izvoz podatkov (pravica do prenosa) mora biti natanko to, kar hranimo; prevede se samo napaka.
const BREZ_PREVODA = /\/(?:export|izvoz)$/;
// Tu imena pišejo učenci, starši, učitelji ali skrbnik: id iz učnega načrta ne dokazuje, da je ime strežnikovo.
const LASTNA_IMENA = /^\/api\/(?:students\/\d+\/(?:zvezek|schedule|graphs|groups|leagues|feedback|priprave)|leagues|schools?|teacher|admin|ucitelj)\b/;

const UCENEC = String.raw`^/api/students/\d+/`;
const PONUDBA = ["plans.label", "school_plans.label", "upgrade.options.label"];
const POLJA = [
  // Ponudba in plačila (oznake paketov). Soglasij (consents.*, adult_text, withdrawal_text, podari.text) namenoma ni.
  [/^\/api\/account(?:\/(?:prices|promo))?$/, PONUDBA],
  [/^\/api\/billing\//, [...PONUDBA, ...PONUDBA.map((p) => `account.${p}`), "message"]],
  [/^\/api\/pay\//, ["plan.label"]],
  [/^\/api\/withdrawal$/, ["withdrawal.contract_text", "message"]],
  [/^\/api\/(?:paths|programs)$/, ["label", "name", "faculty", "university"]],
  [/^\/api\/textbook\/toc$/, ["label", "units.title", "units.topics.name"]],
  [/^\/api\/admin\/schools\/\d+\/licences$/, ["warning"]],
  [/^\/api\/exam-papers$/, ["source.name"]],
  [`${UCENEC}pass-offer$`, ["passes.label"]],
  [`${UCENEC}level-up$`, ["next.label", "current.label"]],
  [`${UCENEC}path$`, ["label", "next.name", "next.goals", "danes.next.name", "message", "units.title", "units.suggest.unit", "units.suggest.topic.name", "units.topics.name", "units.topics.goals"]],
  [`${UCENEC}(?:exams|competition)$`, ["message", "label", "name", "full", "country", "about", "subjectName", "subjects.name", "exams.own.name", "exams.own.country", "exams.other.name", "exams.other.country", "competitions", "next.name", "next.goals", "units.title", "units.suggest.unit", "units.suggest.topic.name", "units.topics.name", "units.topics.goals"]],
  [`${UCENEC}progress$`, ["topics.topic", "weak.topic"]],
  [`${UCENEC}flashcards(?:/|$)`, ["cards.topic", "card.topic"]],
  [`${UCENEC}kviz(?:/|$)`, ["topic", "games.topic"]],
  [`${UCENEC}vrzeli$`, ["teme.topic"]],
  [`${UCENEC}vitrina$`, ["classes.list.items.topic.name"]],
  [`${UCENEC}assignments$`, ["classes.items.title"]], // naslov naloge v razredu je vedno ime teme (schools.js)
  [`${UCENEC}tasks/\\d+/`, ["message"]],
  [`${UCENEC}calc/read$`, ["message"]],
  [`${UCENEC}schedule(?:/|$)`, ["courses.name", "sources.name", "sources.layers.label"]], // predmeti programa in javni urniki; imena v urniku so učenčeva
  [`${UCENEC}ustno(?:/|$)`, ["vprasanja.besedilo", "vprasanja.govor", "pojmi.pojem", "ponovi.besedilo", "znas.besedilo", "snov.teme.name", "lekcije.name"]],
].map(([re, polja]) => [new RegExp(re), new Set(polja)]);

/** Pravila za pot zahteve: katera polja in ali smemo prevesti imena ob id-ju iz učnega načrta. */
export function pravilaPoti(pot) {
  if (BREZ_PREVODA.test(pot)) return { izvoz: true };
  const polja = new Set();
  for (const [re, p] of POLJA) if (re.test(pot)) for (const x of p) polja.add(x);
  return { imena: !LASTNA_IMENA.test(pot), polja };
}
/** Ali sme niz na poti `polje` (zadnji ključ `kljuc`, starš `oce`) dobiti prevod. */
export const smePrevesti = ({ izvoz, imena, polja }, polje, kljuc, oce) =>
  izvoz ? polje === "error" : SPOROCILA.has(polje) || polja.has(polje) || IMENA.has(kljuc) || (imena && OB_ID.has(kljuc) && (jeNacrt(oce?.id) || jeNacrt(oce?.key)));
const jeNacrt = (id) => typeof id === "string" && ID_NACRTA.test(id);

// Naslov pogovora: privzeti naslov strežnika prevedemo, naslova iz učenčevega vprašanja (»Ulomki«) pa ne.
const STREZNIKOV_NASLOV = /^(?:Nov pogovor|Naloga s fotografije|Naloga: vadnica)$/;
const NASLOV_S_TEMO = /^(?:Tema|Naloga): (.+)$/;
const POGOVORI = new RegExp(`${UCENEC}conversations$|^/api/conversations/\\d+$|${UCENEC}tasks/\\d+/help$`);
export const jePogovor = (pot, polje) => Boolean(pot) && POGOVORI.test(pot) && (polje === "title" || polje === "conversation.title");
export const streznikovNaslov = (s, imeEn) => STREZNIKOV_NASLOV.test(s) || Boolean(imeEn(NASLOV_S_TEMO.exec(s)?.[1]));
