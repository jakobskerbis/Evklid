#!/usr/bin/env node
// Mesečna knjiga plačanih meritev inštruktorja (delovni tok »Meritev«, .github/workflows/meri.yml).
// Pravilo j: plačane meritve skupaj največ 60 $ na mesec, vsaka s trdo mejo na zagon. Mejo na zagon delovni tok
// uveljavlja že od 17. 11. 2026, mesečne vsote pa ni seštevalo nič: 1.–3. 12. 2026 je bilo 125 zagonov za 67,71 $
// (AUDIT-157). Ta skripta jo sešteva in zagon ustavi, preden bi mesec presegel mejo (j, 3. 12. 2026).
//
//   node scripts/meritve/meritve-knjiga.mjs rezerviraj   pred meritvijo: če bi vsota meseca skupaj z mejo tega zagona presegla
//                                                mesečno mejo, konča z 1 (meritev se ne začne); sicer rezervira mejo
//                                                tega zagona.
//   node scripts/meritve/meritve-knjiga.mjs poravnaj     po meritvi: po uspešni meritvi rezervacijo zamenja strošek iz dnevnika
//                                                (meri.log). Brez zneska v dnevniku ali če zagon ni uspel (napaka,
//                                                prekinitev, izgubljen izvajalnik), šteje najmanj cela meja zagona:
//                                                zadnji izpisani znesek ne pove, kaj je bilo plačano za njim.
//                                                Rezervacija se sprosti samo z dokazom, da se plačani korak ni začel
//                                                (PLACANO=ne).
//                                                Preizkus brez klicev (--suho) zneska ne izpiše: z max_usd 0.01
//                                                šteje cent, ne cele privzete meje.
//
// Knjiga je zadeva v GitHubu (NASLOV, OZNAKA): trajna (predpomnilnik Actions se po 7 dneh brez dostopa izbriše, zato
// za mesečno mejo ni dovolj), vidna j, branje in pisanje sta po en klic. Stanje je zapis JSON v komentarju HTML na
// koncu besedila zadeve; neberljivo stanje zagon zavrne (ne začne znova od 0). Mesec je koledarski po UTC.
// Mejo zviša j: sporočilo niti, ta dopolni MEJE_MESECEV (PR; združitev potrdi j).
// Delovni tok vzame to datoteko iz zadnjega main (ne iz vnosa »sha«), zato meja velja tudi za meritev starejše kode.
// Brez odvisnosti (samo Node): posla knjige ne poganjata npm ci.
import fs from "node:fs";
import path from "node:path";
import { pathToFileURL } from "node:url";

export const MEJA_USD = 60;
// Izjeme po mesecih, npr. { "2026-12": 100 }. Vpiše jih nit po j-jevem sporočilu.
// 2026-12: j 3. 12. 2026 na kartici načrta »Dvig AI-inštruktorja na 8,8«: »Odobri, december do 160 $«.
export const MEJE_MESECEV = { "2026-12": 160 };
// Največ na zagon; isto število kot v koraku »Preveri vnose« v meri.yml (test/skripte/meritve-knjiga.test.js ju primerja).
export const NAJVEC_NA_ZAGON_USD = 2;
// Poraba pred uvedbo knjige, sešteta iz dnevnikov zagonov (AUDIT-157). Velja samo, ko knjiga za ta mesec še ne obstaja.
export const ZACETNO = { "2026-12": { usd: 67.71, zagonov: 125 } };
export const NASLOV = "Plačane meritve: mesečna poraba";
export const OZNAKA = "knjiga-meritev";
// Avtor zadev, ki jih ustvari delovni tok z žetonom GITHUB_TOKEN.
export const AVTOR = "github-actions[bot]";
const ZADNJIH = 30; // zagonov v tabeli
const PREJSNJIH = 12; // mesecev v seznamu
const MESECI = ["januar", "februar", "marec", "april", "maj", "junij", "julij", "avgust", "september", "oktober", "november", "december"];

const na4 = (x) => Math.round(x * 1e4) / 1e4;
export const dolarji = (x) => `${Number(x).toFixed(2).replace(".", ",")} $`;
export const mesecUtc = (d = new Date()) => d.toISOString().slice(0, 7);
export const imeMeseca = (mesec) => `${MESECI[Number(mesec.slice(5)) - 1]} ${mesec.slice(0, 4)}`;
export const mejaZa = (mesec) => MEJE_MESECEV[mesec] ?? MEJA_USD;

// Meja zagona iz vnosa »max_usd«, po istem pravilu kot korak »Preveri vnose«: število, več kot 0, nad 2 se zniža na 2.
export function mejaZagona(vnos) {
  if (!/^[0-9]+(\.[0-9]+)?$/.test(String(vnos ?? ""))) return null;
  const m = Math.min(Number(vnos), NAJVEC_NA_ZAGON_USD);
  return m > 0 ? m : null;
}

export const prazno = (mesec) => ({ mesec, usd: ZACETNO[mesec]?.usd ?? 0, zagonov: ZACETNO[mesec]?.zagonov ?? 0, rezervacije: {}, zadnji: [], prej: [] });
const vsotaRezervacij = (s) => Object.values(s.rezervacije).reduce((a, b) => a + b, 0);
// Poraba meseca: potrjeni stroški in rezervacije zagonov, ki še tečejo ali se niso poravnali (ti štejejo celo mejo).
export const poraba = (s) => na4(s.usd + vsotaRezervacij(s));

// Nov mesec: prejšnji gre v seznam (z neporavnanimi rezervacijami vred), novi začne pri 0 oziroma pri ZACETNO.
export function naMesec(s, mesec) {
  if (mesec <= s.mesec) return s;
  const prej = [{ mesec: s.mesec, usd: poraba(s), zagonov: s.zagonov + Object.keys(s.rezervacije).length }, ...s.prej].slice(0, PREJSNJIH);
  return { ...prazno(mesec), prej };
}

// Pred meritvijo. Rezervira celo mejo zagona, da mesečna meja drži tudi, če zagon pade ali se ne poravna.
export function rezerviraj(stanje, { mesec, zagon, max, meja = mejaZa(mesec) }) {
  const s = naMesec(stanje, mesec);
  const zdaj = poraba(s);
  // Tudi NaN zavrne.
  if (!(zdaj + max <= meja + 1e-9)) return { ok: false, stanje: s, poraba: zdaj, meja };
  return { ok: true, stanje: { ...s, rezervacije: { ...s.rezervacije, [zagon]: max } }, poraba: zdaj, meja };
}

// Po meritvi. steje = false: dokazano je, da se plačani korak ni začel; rezervacija se sprosti, zagon pa ostane v
// tabeli z 0 $. Vsak končan zagon ima tako svojo vrstico in jeVpisan ga prepozna.
export function poravnaj(stanje, { mesec, zagon, steje, usd = 0, vir = "", skripta = "", cas = "" }) {
  // Rezervacije ni (npr. knjiga je bila vmes ročno popravljena): strošek gre v tekoči mesec.
  const s = zagon in stanje.rezervacije ? stanje : naMesec(stanje, mesec);
  const rezervacije = { ...s.rezervacije };
  delete rezervacije[zagon];
  const vrstica = steje ? { zagon, usd: na4(usd), vir, skripta, cas } : { zagon, usd: 0, vir: "nic", skripta, cas };
  return { ...s, rezervacije, usd: steje ? na4(s.usd + usd) : s.usd, zagonov: s.zagonov + (steje ? 1 : 0), zadnji: [vrstica, ...s.zadnji].slice(0, ZADNJIH) };
}
// Zagon je že vpisan: rezervacije nima več, vrstico v tabeli pa ima. Ponovljena poravnava (»Re-run failed jobs«) ga
// zato ne šteje še enkrat in mu vpisanega stroška ne spremeni. Tabela hrani zadnjih ZADNJIH zagonov tekočega meseca;
// starejši zagon bi ponovna poravnava štela znova (preveč, ne premalo).
export const jeVpisan = (s, zagon) => !(zagon in s.rezervacije) && s.zadnji.some((z) => z.zagon === zagon);

// Strošek iz dnevnika meritve: znesek takoj za besedo »skupaj«, »strošek« ali »porabljeno« (tako ga izpišejo
// scripts/meri-*.mjs: »skupaj 0.622 $«, »Skupaj 0,123 $«, »strošek 0.1234 $«, »Strošek:   0,0171 $ skupaj«, »porabljeno 0.4 $«).
// Skripte izpisujejo tekočo vsoto, zato velja največji znesek: raje preveč kot premalo. Ocena pred zagonom
// (»najslabše skupaj … $«, »najslabši strošek … $«) ni poraba in ne šteje: meri-k10-priprava jo izpiše ob vsakem
// zagonu in je večja od meje zagona. Brez zneska vrne null in zagon šteje celo mejo.
export function strosekIzDnevnika(besedilo) {
  let najvec = null;
  for (const m of String(besedilo).matchAll(/(?<![\p{L}\p{N}])(?<!najslab\p{L}*[ \t]+)(?:skupaj|stro[sš]ek|porabljeno):?[ \t]+(\d+(?:[.,]\d+)?) ?\$/giu)) {
    const x = Number(m[1].replace(",", "."));
    if (Number.isFinite(x) && (najvec == null || x > najvec)) najvec = x;
  }
  return najvec;
}

const jeZnesek = (x) => typeof x === "number" && Number.isFinite(x) && x >= 0;
const jeMesec = (x) => typeof x === "string" && /^\d{4}-(0[1-9]|1[0-2])$/.test(x);
// Stanje iz besedila zadeve; null, če zapisa ni ali ni veljaven (klicatelj zagon zavrne).
export function preberi(besedilo) {
  const m = /<!-- knjiga-meritev (\{.*\}) -->/.exec(String(besedilo ?? ""));
  if (!m) return null;
  let s;
  try {
    s = JSON.parse(m[1]);
  } catch {
    return null;
  }
  const ok =
    s &&
    jeMesec(s.mesec) &&
    jeZnesek(s.usd) &&
    Number.isInteger(s.zagonov) &&
    s.zagonov >= 0 &&
    s.rezervacije &&
    typeof s.rezervacije === "object" &&
    !Array.isArray(s.rezervacije) &&
    Object.values(s.rezervacije).every(jeZnesek) &&
    Array.isArray(s.zadnji) &&
    s.zadnji.every((z) => z && jeZnesek(z.usd)) &&
    Array.isArray(s.prej) &&
    s.prej.every((p) => p && jeMesec(p.mesec) && jeZnesek(p.usd));
  return ok ? { mesec: s.mesec, usd: s.usd, zagonov: s.zagonov, rezervacije: s.rezervacije, zadnji: s.zadnji, prej: s.prej } : null;
}

const VIRI = {
  dnevnik: "iz dnevnika",
  meja: "cela meja zagona (zneska v dnevniku ni)",
  prekinjen: "cela meja zagona (zagon prekinjen)",
  napaka: "cela meja zagona (zagon ni uspel)",
  nic: "plačani del se ni začel",
};
const povezava = (zagon, osnova) => `${osnova}/actions/runs/${String(zagon).split(".")[0]}`;

// Besedilo zadeve: za človeka zgoraj, stanje za skripto v komentarju na koncu.
export function besedilo(s, { meja = mejaZa(s.mesec), osnova = "" } = {}) {
  const p = poraba(s);
  const rez = vsotaRezervacij(s);
  const v = [
    "Koliko so ta mesec stale plačane meritve inštruktorja (Actions → Meritev). Knjigo piše delovni tok sam; ročno je ne urejaj.",
    "",
    `**${imeMeseca(s.mesec)}: ${dolarji(p)} od ${dolarji(meja)}** (plačanih zagonov: ${s.zagonov}${rez > 0 ? `; všteta je rezervacija ${dolarji(rez)} za zagone, ki še tečejo ali niso sporočili izida` : ""}).`,
  ];
  if (!(p + 0.01 <= meja)) v.push("", "**Meja je dosežena: nova meritev se ne začne, dokler j meje ne zviša.**");
  if (s.zadnji.length) {
    v.push("", `Zadnji zagoni (največ ${ZADNJIH}):`, "", "| Čas (UTC) | Skripta | Strošek | Kako šteto |", "|---|---|---|---|");
    for (const z of s.zadnji) v.push(`| ${z.cas || ""} | ${z.skripta || ""} | ${dolarji(z.usd)} | ${VIRI[z.vir] || ""}, [zagon](${povezava(z.zagon, osnova)}) |`);
  }
  if (s.prej.length) v.push("", `Prejšnji meseci: ${s.prej.map((x) => `${imeMeseca(x.mesec)} ${dolarji(x.usd)}`).join("; ")}.`);
  v.push(
    "",
    `Kako šteje: pred meritvijo se rezervira cela meja zagona (max_usd, največ ${NAJVEC_NA_ZAGON_USD} $); če bi mesec z njo presegel mejo, se meritev ne začne. Po uspešni meritvi rezervacijo zamenja strošek iz dnevnika: največji znesek za besedo »skupaj«, »strošek« ali »porabljeno« (ocena »najslabše …« pred zagonom ne šteje). Če zneska ni ali zagon ni uspel (napaka, prekinitev), šteje najmanj cela meja zagona. Če se plačani del ni začel, zagon ne šteje (v tabeli je z 0 $). Zagon šteje v mesec, v katerem se je začel (koledarski mesec po UTC). Mesečno mejo določa \`scripts/meritve/meritve-knjiga.mjs\` (pravilo j: ${MEJA_USD} $ na mesec; izjeme po mesecih v MEJE_MESECEV).`,
    "",
    `<!-- knjiga-meritev ${JSON.stringify(s)} -->`,
  );
  return v.join("\n");
}

// Klic REST GitHuba za ta repozitorij. Napaka (tudi 4xx/5xx) vrže: brez prebrane knjige se meritev ne začne.
export function githubApi({ token, repo, url = "https://api.github.com", fetchFn = fetch }) {
  return async (metoda, pot, telo) => {
    const r = await fetchFn(`${url}/repos/${repo}${pot}`, {
      method: metoda,
      headers: { authorization: `Bearer ${token}`, accept: "application/vnd.github+json", "x-github-api-version": "2022-11-28", "content-type": "application/json" },
      body: telo ? JSON.stringify(telo) : undefined,
      signal: AbortSignal.timeout(30000),
    });
    if (!r.ok) throw Object.assign(new Error(`GitHub ${metoda} ${pot.split("?")[0]}: ${r.status}`), { status: r.status });
    return r.json();
  };
}

// Zadeva knjige po dveh neodvisnih sledeh: oznaka ali (ustvaril jo je delovni tok in naslov je natančno NASLOV).
// Izbrisana oznaka ali preimenovana zadeva zato knjige ne ponastavi (nova bi začela od 0); oboje hkrati jo. Seznam
// zadev, ne iskalnik: ta novo zadevo vidi šele čez čas in bi naslednji zagon odprl drugo. Več zadetkov: najstarejša
// (najstarejših 100 po vsaki sledi; knjiga nastane ob prvem zagonu, zato je med njimi).
async function najdiZadevo(api) {
  const seznam = (filter) => api("GET", `/issues?state=all&${filter}&per_page=100&sort=created&direction=asc`);
  const zOznako = await seznam(`labels=${encodeURIComponent(OZNAKA)}`);
  const odToka = (await seznam(`creator=${encodeURIComponent(AVTOR)}`)).filter((x) => x.title === NASLOV);
  const z = [...zOznako, ...odToka].filter((x) => !x.pull_request).sort((a, b) => a.number - b.number)[0];
  return z ? { number: z.number, body: z.body || "" } : null;
}
async function ustvariZadevo(api, telo) {
  try {
    await api("POST", "/labels", { name: OZNAKA, color: "ededed", description: "Mesečna knjiga plačanih meritev (piše jo delovni tok Meritev)" });
  } catch (e) {
    if (e.status !== 422) throw e; // 422: oznaka že obstaja
  }
  return (await api("POST", "/issues", { title: NASLOV, body: telo, labels: [OZNAKA] })).number;
}
const shrani = (api, zadeva, telo) => (zadeva ? api("PATCH", `/issues/${zadeva.number}`, { body: telo }) : ustvariZadevo(api, telo));

const neberljiva = (zadeva, posledica) => `Mesečna knjiga plačanih meritev (zadeva #${zadeva.number}, »${NASLOV}«) ni berljiva, zato ${posledica}. Zadnje veljavno besedilo je v zgodovini urejanj zadeve; povrni ga ali popravi zapis »knjiga-meritev« na koncu.`;
const oznakaZagona = (env, poskus = env.GITHUB_RUN_ATTEMPT || 1) => `${env.GITHUB_RUN_ID}.${poskus}`;
const imeSkripte = (env) => path.basename(String(env.SKRIPTA || "")).replace(/[^a-z0-9.-]/g, "");
const osnovaIz = (env) => `${env.GITHUB_SERVER_URL || "https://github.com"}/${env.GITHUB_REPOSITORY}`;
function povzetek(env, vrstica) {
  if (env.GITHUB_STEP_SUMMARY) fs.appendFileSync(env.GITHUB_STEP_SUMMARY, `${vrstica}\n`);
}

export async function ukazRezerviraj({ api, env, zdaj = new Date(), log = console.log }) {
  const max = mejaZagona(env.MAX_USD);
  if (max == null) {
    log("::error::max_usd mora biti število, večje od 0 (npr. 2 ali 0.5).");
    return 1;
  }
  const mesec = mesecUtc(zdaj);
  const zadeva = await najdiZadevo(api);
  const stanje = zadeva ? preberi(zadeva.body) : prazno(mesec);
  if (!stanje) {
    log(`::error::${neberljiva(zadeva, "se meritev ne začne")}`);
    return 1;
  }
  const r = rezerviraj(stanje, { mesec, zagon: oznakaZagona(env), max });
  // Tudi ob zavrnitvi: knjiga pokaže tekoči mesec (in nastane, če je še ni).
  await shrani(api, zadeva, besedilo(r.stanje, { meja: r.meja, osnova: osnovaIz(env) }));
  const kje = `${imeMeseca(mesec)}: ${dolarji(r.poraba)} od ${dolarji(r.meja)}`;
  if (!r.ok) {
    // Na cente navzdol (60 − 58,7 je v plavajoči vejici 1,2999…): znesek, ki ga zagon res še lahko rezervira.
    const ostane = Math.floor(Math.max(0, na4(r.meja - r.poraba)) * 100 + 1e-6) / 100;
    const kaj = ostane >= 0.01 ? `Ta zagon bi rezerviral ${dolarji(max)}, na voljo je še ${dolarji(ostane)}: zmanjšaj max_usd ali prosi j za višjo mejo.` : "Mejo zviša j (sporočilo niti; MEJE_MESECEV v scripts/meritve/meritve-knjiga.mjs).";
    log(`::error::Mesečna meja plačanih meritev: ${kje}. Meritev se ne začne. ${kaj}`);
    povzetek(env, `### Meritev se ni začela: mesečna meja\n${kje}. ${kaj}`);
    return 1;
  }
  log(`Mesečna knjiga: ${kje}; za ta zagon rezervirano ${dolarji(max)}.`);
  return 0;
}

// Okolje: POSKUS (poskus zagona, v katerem je tekla knjiga), PLACANO (»da«: plačani korak se je začel; »ne«: posel
// meritve je stekel, a do plačanega koraka ni prišel; prazno: posel izida ni sporočil), IZID (izid posla meritve),
// DNEVNIK (pot do meri.log), MAX_USD, SKRIPTA.
export async function ukazPoravnaj({ api, env, zdaj = new Date(), log = console.log, beri = (f) => (fs.existsSync(f) ? fs.readFileSync(f, "utf8") : null) }) {
  // Ključ je poskus knjige, ne poskus tega posla: ponovljena poravnava (»Re-run failed jobs«) poravna isto rezervacijo.
  if (!/^[1-9]\d*$/.test(String(env.POSKUS ?? ""))) {
    log("::error::Mesečna knjiga plačanih meritev: manjka POSKUS (poskus, v katerem je tekla knjiga). Strošek tega zagona ni vpisan; rezervacija ostane.");
    return 1;
  }
  const zagon = oznakaZagona(env, env.POSKUS);
  const mesec = mesecUtc(zdaj);
  const zadeva = await najdiZadevo(api);
  const stanje = zadeva ? preberi(zadeva.body) : prazno(mesec);
  if (!stanje) {
    log(`::error::${neberljiva(zadeva, "strošek tega zagona ni vpisan")}`);
    return 1;
  }
  if (jeVpisan(stanje, zagon)) {
    log("Mesečna knjiga: ta zagon je že vpisan; nič se ne spremeni.");
    return 0;
  }
  const rezervirano = stanje.rezervacije[zagon] ?? mejaZagona(env.MAX_USD) ?? NAJVEC_NA_ZAGON_USD;
  let vnos;
  // Sprosti samo dokaz (»ne« zapiše posel meritve sam, v istem poskusu kot knjiga), nikoli manjkajoč podatek: brez
  // njega (izgubljen izvajalnik, prekinitev pred začetkom) šteje cela meja. Uspel posel je plačani korak izvedel.
  if (env.PLACANO === "ne" && env.IZID !== "success") vnos = { steje: false };
  else {
    const izDnevnika = strosekIzDnevnika(beri(env.DNEVNIK || "meri.log") ?? "");
    // Zagon, ki ni uspel (napaka, časovna meja, prekinitev), je lahko plačal še kaj po zadnji izpisani vrstici ali
    // za klice, ki so še tekli: šteje cela meja (ali več, če dnevnik pove več).
    if (env.IZID === "success" && izDnevnika != null) vnos = { steje: true, usd: izDnevnika, vir: "dnevnik" };
    else vnos = { steje: true, usd: Math.max(rezervirano, izDnevnika ?? 0), vir: env.IZID === "success" ? "meja" : env.IZID === "cancelled" ? "prekinjen" : "napaka" };
    if (izDnevnika != null && izDnevnika > rezervirano + 1e-9) log(`::warning::Strošek ${dolarji(izDnevnika)} presega mejo zagona ${dolarji(rezervirano)}: skripta meje ni upoštevala.`);
  }
  const novo = poravnaj(stanje, { mesec, zagon, skripta: imeSkripte(env), cas: zdaj.toISOString().slice(0, 16).replace("T", " "), ...vnos });
  const meja = mejaZa(novo.mesec);
  await shrani(api, zadeva, besedilo(novo, { meja, osnova: osnovaIz(env) }));
  const kje = `${imeMeseca(novo.mesec)}: ${dolarji(poraba(novo))} od ${dolarji(meja)}`;
  const kaj = vnos.steje ? `Ta zagon: ${dolarji(vnos.usd)} (${VIRI[vnos.vir]}).` : "Plačani korak se ni začel: ta zagon ne šteje.";
  log(`Mesečna knjiga: ${kaj} ${kje}.`);
  povzetek(env, `### Plačane meritve ta mesec\n${kaj} ${kje}.`);
  return 0;
}

if (process.argv[1] && import.meta.url === pathToFileURL(process.argv[1]).href) {
  const ukaz = { rezerviraj: ukazRezerviraj, poravnaj: ukazPoravnaj }[process.argv[2]];
  if (!ukaz) {
    console.error("Uporaba: node scripts/meritve/meritve-knjiga.mjs rezerviraj | poravnaj (v delovnem toku Meritev)");
    process.exit(2);
  }
  const env = process.env;
  try {
    if (!env.GH_TOKEN || !env.GITHUB_REPOSITORY || !env.GITHUB_RUN_ID) throw new Error("manjka GH_TOKEN, GITHUB_REPOSITORY ali GITHUB_RUN_ID");
    process.exit(await ukaz({ api: githubApi({ token: env.GH_TOKEN, repo: env.GITHUB_REPOSITORY, url: env.GITHUB_API_URL || undefined }), env }));
  } catch (e) {
    // Brez knjige ni meritve (rezerviraj) oziroma rezervacija ostane (poravnaj): obakrat na varni strani.
    console.log(`::error::Mesečna knjiga plačanih meritev: ${e?.message || e}`);
    process.exit(1);
  }
}
