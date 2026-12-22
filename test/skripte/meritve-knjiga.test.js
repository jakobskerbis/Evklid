// Mesečna knjiga plačanih meritev (scripts/meritve/meritve-knjiga.mjs) in njena posla v .github/workflows/meri.yml.
// Brez GitHuba in brez klicev modela: čiste funkcije, ukaza z nadomestnim API v pomnilniku in zgradba delovnega toka.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import http from "node:http";
import { spawn, spawnSync } from "node:child_process";
import { fileURLToPath } from "node:url";
import {
  MEJA_USD,
  MEJE_MESECEV,
  NAJVEC_NA_ZAGON_USD,
  ZACETNO,
  NASLOV,
  OZNAKA,
  AVTOR,
  mejaZagona,
  mejaZa,
  mesecUtc,
  prazno,
  poraba,
  naMesec,
  rezerviraj,
  poravnaj,
  jeVpisan,
  strosekIzDnevnika,
  preberi,
  besedilo,
  githubApi,
  ukazRezerviraj,
  ukazPoravnaj,
} from "../../scripts/meritve/meritve-knjiga.mjs";

const SKRIPTA = fileURLToPath(new URL("../../scripts/meritve/meritve-knjiga.mjs", import.meta.url));
const y = fs.readFileSync(new URL("../../.github/workflows/meri.yml", import.meta.url), "utf8");

test("meja: 60 $ na mesec (pravilo j), izjeme samo po mesecih; mesec je koledarski po UTC", () => {
  assert.equal(MEJA_USD, 60);
  assert.equal(mejaZa("2027-03"), 60);
  // Vsaka izjema je zapisana za točno določen mesec in je število nad privzeto mejo (zvišanje, ne tiha znižana meja).
  for (const [m, v] of Object.entries(MEJE_MESECEV)) assert.ok(/^\d{4}-(0[1-9]|1[0-2])$/.test(m) && Number.isFinite(v) && v > MEJA_USD && v <= 300, `${m}: ${v}`);
  assert.equal(mesecUtc(new Date("2026-12-31T23:59:59Z")), "2026-12");
  assert.equal(mesecUtc(new Date("2027-01-01T00:00:00Z")), "2027-01");
});

test("meja zagona: isto pravilo kot korak »Preveri vnose« v meri.yml (število, nad 0, nad 2 se zniža na 2)", () => {
  assert.equal(mejaZagona("2"), 2);
  assert.equal(mejaZagona("0.5"), 0.5);
  assert.equal(mejaZagona("100"), 2);
  assert.equal(mejaZagona("2.5"), 2);
  for (const slabo of ["0", "0.0", "-1", "abc", "1e9", "", " 2", "2 ", ".5", undefined, null]) assert.equal(mejaZagona(slabo), null, String(slabo));
  // Delovni tok in skripta morata imeti isto največjo mejo na zagon in isti vzorec števila.
  const m = /if \(m \+ 0 > (\d+)\) m = \1;/.exec(y);
  assert.ok(m, "znižanje meje v meri.yml");
  assert.equal(Number(m[1]), NAJVEC_NA_ZAGON_USD);
  assert.ok(y.includes('"$MAX_USD" =~ ^[0-9]+(\\.[0-9]+)?$'));
});

test("strošek iz dnevnika: oblike, kot jih izpišejo scripts/meri-*.mjs; velja največji znesek, ocene in meje ne štejejo", () => {
  // meri-zlati-nabor, meri-pot-vadnice: tekoča vsota za vsakim pogovorom.
  assert.equal(strosekIzDnevnika("bio-01: 4/4 (2 ocenjevalci); skupaj 0.211 $\nkem-03: 3/4 (2 ocenjevalci); skupaj 0.622 $\nfiz-02: napaka Error\n"), 0.622);
  // Vzporedni pogovori se lahko izpišejo v drugem vrstnem redu: velja največja vsota, ne zadnja vrstica.
  assert.equal(strosekIzDnevnika("a: ok; skupaj 0.700 $\nb: ok; skupaj 0.650 $\n"), 0.7);
  assert.equal(strosekIzDnevnika("\nSkupaj 0,123 $ (ustavljeno pred mejo --max-usd 2 $).\n"), 0.123); // meri-hitri-korak
  assert.equal(strosekIzDnevnika("IZID: 12/12 odgovorov; strošek 0.4312 $. Odgovori: data/meri-primerjava.json"), 0.4312);
  assert.equal(strosekIzDnevnika("\nStrošek 1.2040 $ (ustavljeno pred mejo 2 $)."), 1.204); // meri-preizkus3
  assert.equal(strosekIzDnevnika("[3/30] s        pravilno      mat-1  (skupaj 0.52 $)\nStrošek: 0.61 $ (aplikacija 0.40 $, ocenjevalec 0.21 $). Odgovori: x"), 0.61); // primerjava-modelov.js
  assert.equal(strosekIzDnevnika("s01: skener ustavljeno pred mejo 2 $ (porabljeno 1.8123 $, rezerva 0.3000 $)"), 1.8123);
  assert.equal(strosekIzDnevnika("IZID: nič ni bilo izmerjeno (meja 0,5 $). Strošek 0,0000 $."), 0); // 0 je znesek, ne »ni zneska«
  // meri-nujno-ziv poravna znesek s presledki; tudi tabulator. Prelom vrstice med besedo in zneskom ni znesek.
  assert.equal(strosekIzDnevnika("Strošek:             0,0171 $ skupaj, 0,00006 $ na sporočilo"), 0.0171);
  assert.equal(strosekIzDnevnika("skupaj\t0.5 $"), 0.5);
  assert.equal(strosekIzDnevnika("skupaj\n0.5 $"), null);
  // Ne štejejo: meja, rezerva, ocena pred zagonom, centi, del stroška z besedo vmes, daljša beseda.
  for (const brez of [
    "12 primerov, 3 krogi; način think (claude-haiku-5-5); najslabši primer na krog 0.210 $; meja 2 $.",
    "Rezerva pred vsakim sporočilom 0.412 $ (najslabši primer); meja 2 $. Ob meji se ustavi.",
    "Ocena stroška: ~1.70 $ (meja --max-usd 2 $)",
    "Strošek aplikacije na korak (brez ocenjevalca): inštruktor 0.123 ¢, vse skupaj 0.456 ¢.",
    "Strošek: aplikacija 0.1234 $, ocenjevalec 0.0567 $.",
    "preskupaj 5 $",
    // meri-naval: »skupaj« je tu čas zahteve, znesek za njim je cena ene zahteve.
    "#11  HTTP 200  vrsta 7→6→5→2→1 (na vrsti 5,7 s)  prvo besedilo 6,4 s  skupaj 6,8 s  0.0006 $",
    "suho (brez klicev)",
    "",
  ])
    assert.equal(strosekIzDnevnika(brez), null, brez);
  // Ocena pred zagonom ni poraba (meri-k10-priprava, zagon 45792712703: ocena 1,28 $ pri meji 2 $, plačano 0,0997 $).
  const k10 = "10 kompletov; razlage 2 na komplet (claude-sonnet-5-5), najslabši klic 0.0640 $, najslabše skupaj 1.280 $; meja 2 $.";
  assert.equal(strosekIzDnevnika(`${k10}\nSkupaj 0.0997 $ (meja 2 $). Izid: data/meri-k10-evklid.json`), 0.0997);
  // Samo ocena (skripta je padla pred prvim klicem ali med njim): ni zneska, zato šteje cela meja zagona.
  for (const ocena of [k10, "Najslabši strošek 1.5 $", "najslabše\tskupaj 1.280 $", "NAJSLABŠE  SKUPAJ 1.280 $"]) assert.equal(strosekIzDnevnika(ocena), null, ocena);
  // Beseda »najslabši« drugje v vrstici dejanske vsote ne skrije; druge besede na »naj« tudi ne.
  assert.equal(strosekIzDnevnika("Rezerva 0.412 $ (najslabši primer); skupaj 0.300 $"), 0.3);
  assert.equal(strosekIzDnevnika("največ skupaj 0.500 $"), 0.5);
});

test("rezervacija: šteje cela meja zagona; zagon, ki bi mesec presegel, se zavrne; točno do meje gre", () => {
  const s0 = { ...prazno("2027-01"), usd: 56.5 };
  const a = rezerviraj(s0, { mesec: "2027-01", zagon: "1.1", max: 2 });
  assert.equal(a.ok, true);
  assert.deepEqual(a.stanje.rezervacije, { "1.1": 2 });
  assert.equal(poraba(a.stanje), 58.5);
  assert.equal(s0.rezervacije["1.1"], undefined, "vhodno stanje ostane nespremenjeno");
  // 58,5 + 2 > 60: zavrnjeno, stanje brez nove rezervacije; z manjšo mejo zagona (1,5) gre točno do 60.
  const b = rezerviraj(a.stanje, { mesec: "2027-01", zagon: "2.1", max: 2 });
  assert.deepEqual([b.ok, b.poraba, b.meja, Object.keys(b.stanje.rezervacije)], [false, 58.5, 60, ["1.1"]]);
  const c = rezerviraj(a.stanje, { mesec: "2027-01", zagon: "2.1", max: 1.5 });
  assert.equal(c.ok, true);
  assert.equal(poraba(c.stanje), 60);
  assert.equal(rezerviraj(c.stanje, { mesec: "2027-01", zagon: "3.1", max: 0.01 }).ok, false);
  // Višja meja meseca (izjema j) zagon spet dovoli; pokvarjena vsota ga zavrne.
  assert.equal(rezerviraj(c.stanje, { mesec: "2027-01", zagon: "3.1", max: 2, meja: 100 }).ok, true);
  assert.equal(rezerviraj({ ...s0, usd: NaN }, { mesec: "2027-01", zagon: "9.1", max: 2 }).ok, false);
});

test("december 2026: knjiga začne pri porabi pred uvedbo (67,71 $, 125 zagonov); meja 160 $ (j 3. 12.)", () => {
  assert.deepEqual(ZACETNO["2026-12"], { usd: 67.71, zagonov: 125 });
  const s = prazno("2026-12");
  assert.deepEqual([s.usd, s.zagonov], [67.71, 125]);
  assert.equal(mejaZa("2026-12"), 160);
  assert.equal(rezerviraj(s, { mesec: "2026-12", zagon: "1.1", max: 2 }).ok, true);
  assert.equal(rezerviraj({ ...s, usd: 159 }, { mesec: "2026-12", zagon: "1.1", max: 2 }).ok, false);
  assert.deepEqual([prazno("2027-01").usd, prazno("2027-01").zagonov], [0, 0]);
});

test("poravnava: rezervacijo zamenja strošek; nezačet plačani korak jo sprosti in pusti vrstico z 0 $; brez rezervacije gre v tekoči mesec", () => {
  const r = rezerviraj(prazno("2027-01"), { mesec: "2027-01", zagon: "7.1", max: 2 }).stanje;
  const p = poravnaj(r, { mesec: "2027-01", zagon: "7.1", steje: true, usd: 0.6221, vir: "dnevnik", skripta: "meri-zlati-nabor.mjs", cas: "2027-01-05 10:00" });
  assert.deepEqual([p.usd, p.zagonov, p.rezervacije, poraba(p)], [0.6221, 1, {}, 0.6221]);
  assert.deepEqual(p.zadnji, [{ zagon: "7.1", usd: 0.6221, vir: "dnevnik", skripta: "meri-zlati-nabor.mjs", cas: "2027-01-05 10:00" }]);
  // Plačani korak se ni začel: nič ne šteje (tudi če bi klicatelj podal znesek), vrstica v tabeli pove zakaj.
  const n = poravnaj(r, { mesec: "2027-01", zagon: "7.1", steje: false, usd: 1.5, vir: "dnevnik", skripta: "meri-skener.mjs", cas: "2027-01-05 10:00" });
  assert.deepEqual([n.usd, n.zagonov, n.rezervacije, n.zadnji], [0, 0, {}, [{ zagon: "7.1", usd: 0, vir: "nic", skripta: "meri-skener.mjs", cas: "2027-01-05 10:00" }]]);
  // Že vpisan zagon: brez rezervacije in z vrstico v tabeli (poravnan ali sproščen). Zagon z rezervacijo še ni vpisan.
  assert.deepEqual([jeVpisan(r, "7.1"), jeVpisan(p, "7.1"), jeVpisan(n, "7.1"), jeVpisan(p, "8.1"), jeVpisan(prazno("2027-01"), "7.1")], [false, true, true, false, false]);
  assert.equal(jeVpisan({ ...p, rezervacije: { "7.1": 2 } }, "7.1"), false);
  // Drug poskus istega zagona je drug ključ: vrstica za 7.1 ne pomeni, da je vpisan tudi 7.2.
  assert.equal(jeVpisan(p, "7.2"), false);
  // Zagon čez polnoč zadnjega dne: rezervacija je v starem mesecu, strošek ostane tam.
  const cez = poravnaj(r, { mesec: "2027-02", zagon: "7.1", steje: true, usd: 1, vir: "dnevnik" });
  assert.deepEqual([cez.mesec, cez.usd], ["2027-01", 1]);
  // Rezervacije ni (knjiga vmes popravljena): strošek se vseeno vpiše, v tekoči mesec.
  const brez = poravnaj(p, { mesec: "2027-02", zagon: "8.1", steje: true, usd: 0.5, vir: "meja" });
  assert.deepEqual([brez.mesec, brez.usd, brez.zagonov, brez.prej], ["2027-02", 0.5, 1, [{ mesec: "2027-01", usd: 0.6221, zagonov: 1 }]]);
  // Tabela zadnjih zagonov ne raste brez konca.
  let s = prazno("2027-01");
  for (let i = 0; i < 40; i++) s = poravnaj(s, { mesec: "2027-01", zagon: `${i}.1`, steje: true, usd: 0.1, vir: "dnevnik" });
  assert.deepEqual([s.zadnji.length, s.zadnji[0].zagon, s.zagonov, s.usd], [30, "39.1", 40, 4]);
});

test("nov mesec: prejšnji gre v seznam z neporavnanimi rezervacijami vred; nazaj se mesec ne vrne", () => {
  const dec = { ...prazno("2026-12"), rezervacije: { "5.1": 2 } };
  const jan = naMesec(dec, "2027-01");
  assert.deepEqual(jan, { mesec: "2027-01", usd: 0, zagonov: 0, rezervacije: {}, zadnji: [], prej: [{ mesec: "2026-12", usd: 69.71, zagonov: 126 }] });
  assert.equal(naMesec(jan, "2027-01"), jan);
  assert.equal(naMesec(jan, "2026-12"), jan);
  let s = jan;
  for (let m = 2; m <= 12; m++) s = naMesec(s, `2027-${String(m).padStart(2, "0")}`);
  s = naMesec(naMesec(s, "2028-01"), "2028-02");
  assert.equal(s.prej.length, 12);
  assert.equal(s.prej[0].mesec, "2028-01");
});

test("besedilo zadeve: človeku vsota in meja, skripti stanje; neveljaven zapis je null (zagon se zavrne)", () => {
  const s = poravnaj(rezerviraj(prazno("2026-12"), { mesec: "2026-12", zagon: "47.1", max: 2, meja: 100 }).stanje, { mesec: "2026-12", zagon: "47.1", steje: true, usd: 0.622, vir: "dnevnik", skripta: "meri-zlati-nabor.mjs", cas: "2026-12-04 09:15" });
  const t = besedilo(s, { osnova: "https://github.com/x/y" });
  assert.match(t, /^Koliko so ta mesec stale plačane meritve inštruktorja/);
  assert.match(t, /\*\*december 2026: 68,33 \$ od 160,00 \$\*\* \(plačanih zagonov: 126\)\./);
  assert.doesNotMatch(t, /Meja je dosežena/);
  assert.match(besedilo({ ...prazno("2026-12"), usd: 160 }), /\*\*Meja je dosežena: nova meritev se ne začne, dokler j meje ne zviša\.\*\*/);
  assert.match(t, /\| 2026-12-04 09:15 \| meri-zlati-nabor\.mjs \| 0,62 \$ \| iz dnevnika, \[zagon\]\(https:\/\/github\.com\/x\/y\/actions\/runs\/47\) \|/);
  assert.deepEqual(preberi(t), s);
  // Pod mejo ni opozorila; rezervacija je vidna.
  const pod = besedilo(rezerviraj(prazno("2027-01"), { mesec: "2027-01", zagon: "1.1", max: 2 }).stanje);
  assert.doesNotMatch(pod, /Meja je dosežena/);
  assert.match(pod, /\*\*januar 2027: 2,00 \$ od 60,00 \$\*\* \(plačanih zagonov: 0; všteta je rezervacija 2,00 \$ za zagone, ki še tečejo ali niso sporočili izida\)\./);
  const sPrej = besedilo({ ...prazno("2027-02"), prej: [{ mesec: "2027-01", usd: 12.3, zagonov: 20 }] });
  assert.match(sPrej, /Prejšnji meseci: januar 2027 12,30 \$\./);
  // »Meja je dosežena« pove, da ne gre niti zagon za 1 cent: pri 59,99 $ še gre, pri 59,995 $ ne več.
  assert.doesNotMatch(besedilo({ ...prazno("2027-01"), usd: 59.99 }), /Meja je dosežena/);
  assert.match(besedilo({ ...prazno("2027-01"), usd: 59.995 }), /Meja je dosežena/);
  // Tabela pove, kako je bil zagon štet: tudi neuspel (cela meja) in nezačet (0 $).
  let vsi = prazno("2027-01");
  for (const [i, vir] of ["dnevnik", "meja", "prekinjen", "napaka"].entries()) vsi = poravnaj(vsi, { mesec: "2027-01", zagon: `${i}.1`, steje: true, usd: 2, vir });
  vsi = poravnaj(vsi, { mesec: "2027-01", zagon: "9.1", steje: false });
  const tabela = besedilo(vsi);
  for (const kako of ["0,00 \\$ \\| plačani del se ni začel", "2,00 \\$ \\| cela meja zagona \\(zagon ni uspel\\)", "2,00 \\$ \\| cela meja zagona \\(zagon prekinjen\\)", "2,00 \\$ \\| cela meja zagona \\(zneska v dnevniku ni\\)", "2,00 \\$ \\| iz dnevnika"]) assert.match(tabela, new RegExp(`\\| ${kako}, \\[zagon\\]`), kako);
  // Nezačet zagon je v tabeli, med plačane pa ne šteje.
  assert.match(tabela, /\*\*januar 2027: 8,00 \$ od 60,00 \$\*\* \(plačanih zagonov: 4\)\./);
  assert.deepEqual(preberi(tabela), vsi);
  // Pravila so zapisana v zadevi sami: kaj šteje, kaj ne in v kateri mesec.
  assert.match(tabela, /Kako šteje: .*»skupaj«, »strošek« ali »porabljeno« \(ocena »najslabše …« pred zagonom ne šteje\)\. Če zneska ni ali zagon ni uspel \(napaka, prekinitev\), šteje najmanj cela meja zagona\. Če se plačani del ni začel, zagon ne šteje \(v tabeli je z 0 \$\)\. Zagon šteje v mesec, v katerem se je začel /);
  // Neveljavno: brez zapisa, pokvarjen JSON, napačne vrste. Nikoli tiho »0 porabljeno«.
  const slabi = [
    "",
    "besedilo brez zapisa",
    "<!-- knjiga-meritev {pokvarjeno -->",
    t.replace('"usd":68.332', '"usd":"68"').replace(/"usd":\d+\.\d+,"zagonov"/, '"usd":"x","zagonov"'),
    t.replace('"mesec":"2026-12"', '"mesec":"2026-13"'),
    t.replace('"rezervacije":{}', '"rezervacije":[]'),
    t.replace('"zagonov":126', '"zagonov":-1'),
    // Negativna vsota bi mejo tiho odmaknila; rezervacija kot besedilo bi se pri seštevanju zlepila (»02«).
    t.replace('"usd":68.332', '"usd":-100'),
    t.replace('"rezervacije":{}', '"rezervacije":{"1.1":"2"}'),
    t.replace('"rezervacije":{}', '"rezervacije":{"1.1":-2}'),
    t.replace('"usd":0.622', '"usd":"0.622"'),
    t.replace('"usd":0.622', '"usd":-1'),
    t.replace('"zadnji":[{', '"zadnji":[null,{'),
    sPrej.replace('"usd":12.3', '"usd":-1'),
    sPrej.replace('"mesec":"2027-01"', '"mesec":"januar"'),
  ];
  // Vsaka zamenjava je res spremenila besedilo (sicer test ne bi preveril ničesar).
  assert.equal(new Set(slabi).size, slabi.length);
  for (const slabo of slabi) assert.equal(preberi(slabo), null, slabo.slice(-120));
  assert.notEqual(preberi(sPrej), null);
  assert.equal(preberi(null), null);
});

// Nadomestni API v pomnilniku: zadeve, oznake in dnevnik klicev.
function lazniApi({ zadeve = [], oznake = [], napaka = null } = {}) {
  const klici = [];
  const api = async (metoda, pot, telo) => {
    klici.push([metoda, pot.split("?")[0]]);
    if (napaka && napaka(metoda, pot)) throw Object.assign(new Error(`GitHub ${metoda} ${pot}: 500`), { status: 500 });
    if (metoda === "GET" && pot.startsWith("/issues?")) {
      // Dve sledi: po oznaki in po avtorju (delovni tok); obe najstarejše najprej.
      if (pot === `/issues?state=all&labels=${OZNAKA}&per_page=100&sort=created&direction=asc`) return zadeve.filter((z) => (z.labels || []).includes(OZNAKA));
      assert.equal(pot, `/issues?state=all&creator=${encodeURIComponent(AVTOR)}&per_page=100&sort=created&direction=asc`);
      return zadeve.filter((z) => z.user?.login === AVTOR);
    }
    if (metoda === "POST" && pot === "/labels") {
      if (oznake.includes(telo.name)) throw Object.assign(new Error("422"), { status: 422 });
      oznake.push(telo.name);
      return {};
    }
    if (metoda === "POST" && pot === "/issues") {
      const z = { number: 1000 + zadeve.length, title: telo.title, body: telo.body, labels: telo.labels, user: { login: AVTOR } };
      zadeve.push(z);
      return z;
    }
    const m = /^\/issues\/(\d+)$/.exec(pot);
    if (metoda === "PATCH" && m) {
      const z = zadeve.find((x) => x.number === Number(m[1]));
      z.body = telo.body;
      return z;
    }
    throw new Error(`nepričakovan klic ${metoda} ${pot}`);
  };
  return { api, zadeve, oznake, klici };
}
const okolje = (dodatno = {}) => ({ GITHUB_REPOSITORY: "x/y", GITHUB_RUN_ID: "500", GITHUB_RUN_ATTEMPT: "1", GITHUB_SERVER_URL: "https://github.com", MAX_USD: "2", SKRIPTA: "scripts/meritve/meri-zlati-nabor.mjs", ...dodatno });
const JAN = new Date("2027-01-05T10:00:00Z");

test("ukaza: prvi zagon meseca ustvari zadevo z oznako in rezervira; poravnava vpiše strošek iz dnevnika", async () => {
  const g = lazniApi();
  const izpis = [];
  assert.equal(await ukazRezerviraj({ api: g.api, env: okolje(), zdaj: JAN, log: (v) => izpis.push(v) }), 0);
  assert.deepEqual(g.klici, [["GET", "/issues"], ["GET", "/issues"], ["POST", "/labels"], ["POST", "/issues"]]);
  assert.deepEqual([g.zadeve[0].title, g.zadeve[0].labels, g.oznake], [NASLOV, [OZNAKA], [OZNAKA]]);
  assert.deepEqual(preberi(g.zadeve[0].body).rezervacije, { "500.1": 2 });
  assert.match(izpis.join("\n"), /Mesečna knjiga: januar 2027: 0,00 \$ od 60,00 \$; za ta zagon rezervirano 2,00 \$\./);

  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "knjiga-"));
  const povzetek = path.join(dir, "povzetek.md");
  const env = okolje({ POSKUS: "1", PLACANO: "da", IZID: "success", DNEVNIK: "meritev/meri.log", GITHUB_STEP_SUMMARY: povzetek });
  assert.equal(await ukazPoravnaj({ api: g.api, env, zdaj: JAN, log: (v) => izpis.push(v), beri: (f) => (f === "meritev/meri.log" ? "a: ok; skupaj 0.622 $\n" : null) }), 0);
  const s = preberi(g.zadeve[0].body);
  assert.deepEqual([s.usd, s.zagonov, s.rezervacije], [0.622, 1, {}]);
  assert.deepEqual(s.zadnji[0], { zagon: "500.1", usd: 0.622, vir: "dnevnik", skripta: "meri-zlati-nabor.mjs", cas: "2027-01-05 10:00" });
  assert.equal(g.zadeve.length, 1, "druga zadeva se ne odpre");
  assert.match(fs.readFileSync(povzetek, "utf8"), /### Plačane meritve ta mesec\nTa zagon: 0,62 \$ \(iz dnevnika\)\. januar 2027: 0,62 \$ od 60,00 \$\./);
  fs.rmSync(dir, { recursive: true, force: true });
});

test("ukaz rezerviraj: december 2026 ustvari knjigo z začetno porabo; nad mejo zagon zavrne; blizu meje pove, koliko še gre", async () => {
  const g = lazniApi();
  assert.equal(await ukazRezerviraj({ api: g.api, env: okolje(), zdaj: new Date("2026-12-04T08:00:00Z"), log: () => {} }), 0);
  const s = preberi(g.zadeve[0].body);
  assert.deepEqual([s.usd, s.zagonov, Object.values(s.rezervacije)], [67.71, 125, [2]]);
  const polno = lazniApi({ zadeve: [{ number: 6, title: NASLOV, labels: [OZNAKA], body: besedilo({ ...prazno("2026-12"), usd: 160 }) }] });
  const izpis = [];
  assert.equal(await ukazRezerviraj({ api: polno.api, env: okolje(), zdaj: new Date("2026-12-04T08:00:00Z"), log: (v) => izpis.push(v) }), 1);
  assert.match(izpis[0], /^::error::Mesečna meja plačanih meritev: december 2026: 160,00 \$ od 160,00 \$\. Meritev se ne začne\. Mejo zviša j /);
  assert.match(polno.zadeve[0].body, /Meja je dosežena/);

  const blizu = lazniApi({ zadeve: [{ number: 7, title: NASLOV, labels: [OZNAKA], body: besedilo({ ...prazno("2027-01"), usd: 58.7 }) }] });
  const izpis2 = [];
  assert.equal(await ukazRezerviraj({ api: blizu.api, env: okolje(), zdaj: JAN, log: (v) => izpis2.push(v) }), 1);
  assert.match(izpis2[0], /januar 2027: 58,70 \$ od 60,00 \$\. Meritev se ne začne\. Ta zagon bi rezerviral 2,00 \$, na voljo je še 1,30 \$: zmanjšaj max_usd/);
  assert.equal(await ukazRezerviraj({ api: blizu.api, env: okolje({ MAX_USD: "1.3" }), zdaj: JAN, log: () => {} }), 0);
  assert.equal(poraba(preberi(blizu.zadeve[0].body)), 60);
  // »Na voljo je še« je zaokroženo navzdol: pri 58,704 $ gre zagon z 1,29 $, z 1,30 $ pa ne več.
  const navzdol = lazniApi({ zadeve: [{ number: 7, title: NASLOV, labels: [OZNAKA], body: besedilo({ ...prazno("2027-01"), usd: 58.704 }) }] });
  const izpis3 = [];
  assert.equal(await ukazRezerviraj({ api: navzdol.api, env: okolje(), zdaj: JAN, log: (v) => izpis3.push(v) }), 1);
  assert.match(izpis3[0], /na voljo je še 1,29 \$: zmanjšaj max_usd/);
  assert.equal(await ukazRezerviraj({ api: navzdol.api, env: okolje({ MAX_USD: "1.30" }), zdaj: JAN, log: () => {} }), 1);
  assert.equal(await ukazRezerviraj({ api: navzdol.api, env: okolje({ MAX_USD: "1.29" }), zdaj: JAN, log: () => {} }), 0);
  // Neveljaven max_usd: brez klica GitHuba.
  const g3 = lazniApi();
  assert.equal(await ukazRezerviraj({ api: g3.api, env: okolje({ MAX_USD: "abc" }), zdaj: JAN, log: () => {} }), 1);
  assert.deepEqual(g3.klici, []);
});

test("ukaz rezerviraj: nov mesec začne pri 0; neberljiva knjiga in napaka GitHuba zagon zavrneta (nikoli od 0)", async () => {
  const dec = { ...prazno("2026-12"), usd: 71.2, zagonov: 131 };
  const g = lazniApi({ zadeve: [{ number: 7, title: NASLOV, labels: [OZNAKA], body: besedilo(dec) }] });
  assert.equal(await ukazRezerviraj({ api: g.api, env: okolje(), zdaj: JAN, log: () => {} }), 0);
  const s = preberi(g.zadeve[0].body);
  assert.deepEqual([s.mesec, s.usd, s.rezervacije, s.prej], ["2027-01", 0, { "500.1": 2 }, [{ mesec: "2026-12", usd: 71.2, zagonov: 131 }]]);
  assert.deepEqual(g.klici, [["GET", "/issues"], ["GET", "/issues"], ["PATCH", "/issues/7"]]);

  const pokvarjena = lazniApi({ zadeve: [{ number: 7, title: NASLOV, labels: [OZNAKA], body: "nekdo je besedilo izbrisal" }] });
  const izpis = [];
  assert.equal(await ukazRezerviraj({ api: pokvarjena.api, env: okolje(), zdaj: JAN, log: (v) => izpis.push(v) }), 1);
  assert.match(izpis[0], /^::error::Mesečna knjiga plačanih meritev \(zadeva #7, [^)]*\) ni berljiva, zato se meritev ne začne\./);
  assert.deepEqual(pokvarjena.klici, [["GET", "/issues"], ["GET", "/issues"]]);
  assert.equal(pokvarjena.zadeve[0].body, "nekdo je besedilo izbrisal");

  await assert.rejects(ukazRezerviraj({ api: lazniApi({ napaka: (m) => m === "GET" }).api, env: okolje(), zdaj: JAN, log: () => {} }), /500/);
  await assert.rejects(ukazRezerviraj({ api: lazniApi({ napaka: (m, p) => m === "POST" && p === "/issues" }).api, env: okolje(), zdaj: JAN, log: () => {} }), /500/);
  // Oznake ni mogoče ustvariti (ni »že obstaja«): knjiga brez oznake ne nastane, meritev se ne začne.
  const brezOznake = lazniApi({ napaka: (m, p) => m === "POST" && p === "/labels" });
  await assert.rejects(ukazRezerviraj({ api: brezOznake.api, env: okolje(), zdaj: JAN, log: () => {} }), /500/);
  assert.equal(brezOznake.zadeve.length, 0);
});

test("ukaz rezerviraj: knjigo najde po oznaki ali po avtorju in naslovu (najstarejšo); PR in tuje zadeve preskoči", async () => {
  const prava = besedilo({ ...prazno("2027-01"), usd: 10 });
  const tok = { login: AVTOR };
  // Sled 1, oznaka: preživi preimenovanje zadeve. Zadeva brez oznake, ki je ni ustvaril delovni tok, ni knjiga.
  const g = lazniApi({
    zadeve: [
      { number: 30, title: NASLOV, labels: [OZNAKA], user: tok, body: besedilo({ ...prazno("2027-01"), usd: 59.5 }) },
      { number: 9, title: NASLOV, labels: [OZNAKA], user: tok, body: besedilo(prazno("2027-01")), pull_request: {} },
      { number: 12, title: "Meritve (preimenovano)", labels: [OZNAKA], user: tok, body: prava },
      { number: 5, title: NASLOV, labels: [], user: { login: "nekdo" }, body: besedilo({ ...prazno("2027-01"), usd: 59.9 }) },
    ],
  });
  assert.equal(await ukazRezerviraj({ api: g.api, env: okolje(), zdaj: JAN, log: () => {} }), 0);
  assert.deepEqual(g.klici[2], ["PATCH", "/issues/12"]);
  assert.equal(poraba(preberi(g.zadeve[2].body)), 12);
  // Sled 2, avtor in naslov: preživi izbrisano oznako. Druge zadeve delovnega toka (nočni preizkusi) niso knjiga.
  const brezOznake = lazniApi({
    zadeve: [
      { number: 40, title: "Nočni preizkus aplikacije ne gre skozi", labels: [], user: tok, body: "x" },
      { number: 41, title: NASLOV, labels: [], user: tok, body: prava },
    ],
  });
  assert.equal(await ukazRezerviraj({ api: brezOznake.api, env: okolje(), zdaj: JAN, log: () => {} }), 0);
  assert.deepEqual(brezOznake.klici[2], ["PATCH", "/issues/41"]);
  assert.equal(brezOznake.zadeve.length, 2, "nova knjiga se ne odpre");
  // Brez obeh sledi (oznaka izbrisana in zadeva preimenovana) nastane nova knjiga: znana meja, zapisana v skripti.
  const brezObeh = lazniApi({ zadeve: [{ number: 41, title: "Meritve (preimenovano)", labels: [], user: tok, body: prava }] });
  assert.equal(await ukazRezerviraj({ api: brezObeh.api, env: okolje(), zdaj: JAN, log: () => {} }), 0);
  assert.equal(brezObeh.zadeve.length, 2);
  // Oznaka v repozitoriju že obstaja (422 pri ustvarjanju): knjiga vseeno nastane.
  const zOznako = lazniApi({ oznake: [OZNAKA] });
  assert.equal(await ukazRezerviraj({ api: zOznako.api, env: okolje(), zdaj: JAN, log: () => {} }), 0);
  assert.equal(zOznako.zadeve.length, 1);
});

test("ukaz poravnaj: znesek iz dnevnika samo po uspešni meritvi; neuspel, prekinjen ali neznan zagon šteje celo mejo; sprosti samo dokaz", async () => {
  const z = (rez = { "500.1": 2 }) => lazniApi({ zadeve: [{ number: 7, title: NASLOV, labels: [OZNAKA], body: besedilo({ ...prazno("2027-01"), usd: 5, zagonov: 9, rezervacije: rez }) }] });
  const tek = async (g, env, dnevnik) => {
    const izpis = [];
    const koda = await ukazPoravnaj({ api: g.api, env: okolje({ POSKUS: "1", ...env }), zdaj: JAN, log: (v) => izpis.push(v), beri: () => dnevnik });
    const s = preberi(g.zadeve[0].body);
    return { koda, izpis: izpis.join("\n"), usd: s.usd, zagonov: s.zagonov, rezervacije: s.rezervacije, vir: s.zadnji[0]?.vir };
  };
  // Dokaz, da se plačani korak ni začel (npm ci, SymPy ali preverjanje vnosov je padlo; preklic pred njim): nič porabljeno.
  assert.deepEqual(await tek(z(), { PLACANO: "ne", IZID: "failure" }, "skupaj 1.5 $"), { koda: 0, izpis: "Mesečna knjiga: Plačani korak se ni začel: ta zagon ne šteje. januar 2027: 5,00 $ od 60,00 $.", usd: 5, zagonov: 9, rezervacije: {}, vir: "nic" });
  assert.equal((await tek(z(), { PLACANO: "ne", IZID: "cancelled" }, null)).usd, 5);
  // Brez dokaza (izvajalnik izgubljen, izhod posla ni prišel, posel ustavljen v prvem koraku, neznana vrednost): cela
  // meja zagona, nikoli 0.
  for (const [placano, izid, vir] of [["", "failure", "napaka"], ["", "cancelled", "prekinjen"], ["", "skipped", "napaka"], [undefined, undefined, "napaka"], ["1", "failure", "napaka"], ["NE", "failure", "napaka"]]) {
    const r = await tek(z(), { PLACANO: placano, IZID: izid }, null);
    assert.deepEqual([r.koda, r.usd, r.zagonov, r.vir, r.rezervacije], [0, 7, 10, vir, {}], `${placano}/${izid}`);
  }
  // Uspel posel je plačani korak izvedel: »ne« ob uspehu bi bila napaka v povezavi poslov, zato šteje dnevnik.
  assert.equal((await tek(z(), { PLACANO: "ne", IZID: "success" }, "skupaj 0.400 $")).usd, 5.4);
  // Uspešna meritev: velja znesek iz dnevnika; brez zneska (dnevnik izbrisan, preizkus --suho) cela rezervacija.
  const uspeh = await tek(z(), { PLACANO: "da", IZID: "success" }, "a: ok; skupaj 0.300 $");
  assert.deepEqual([uspeh.usd, uspeh.vir, uspeh.izpis], [5.3, "dnevnik", "Mesečna knjiga: Ta zagon: 0,30 $ (iz dnevnika). januar 2027: 5,30 $ od 60,00 $."]);
  const brezZneska = await tek(z(), { PLACANO: "da", IZID: "success" }, null);
  assert.deepEqual([brezZneska.usd, brezZneska.vir], [7, "meja"]);
  assert.equal((await tek(z({ "500.1": 0.5 }), { PLACANO: "da", IZID: "success", MAX_USD: "0.5" }, "suho (brez klicev)")).usd, 5.5);
  // Meritev ni uspela (napaka skripte, iztek 80 min): izpisani znesek ne pove, kaj je bilo plačano za njim, zato
  // šteje cela meja; če dnevnik pove več, več. Enako ob preklicu.
  const padla = await tek(z(), { PLACANO: "da", IZID: "failure" }, "IZID: 3/30 nalog brez napake, strošek 0.3000 $, meja 2 $ · NI POPOLN");
  assert.deepEqual([padla.usd, padla.vir, padla.zagonov], [7, "napaka", 10]);
  assert.match(padla.izpis, /Ta zagon: 2,00 \$ \(cela meja zagona \(zagon ni uspel\)\)\. januar 2027: 7,00 \$ od 60,00 \$\.$/);
  assert.equal((await tek(z(), { PLACANO: "da", IZID: "failure" }, null)).usd, 7);
  assert.equal((await tek(z(), { PLACANO: "da", IZID: "failure" }, "a: ok; skupaj 2.400 $")).usd, 7.4);
  const preklican = await tek(z(), { PLACANO: "da", IZID: "cancelled" }, "a: ok; skupaj 0.300 $");
  assert.deepEqual([preklican.usd, preklican.vir, preklican.zagonov], [7, "prekinjen", 10]);
  assert.equal((await tek(z(), { PLACANO: "da", IZID: "cancelled" }, "a: ok; skupaj 2.400 $")).usd, 7.4);
  // Skripta je mejo zagona presegla: šteje dejanski strošek, v dnevniku je opozorilo. Brez preseganja opozorila ni.
  const prevec = await tek(z(), { PLACANO: "da", IZID: "success" }, "Strošek 2.3500 $.");
  assert.equal(prevec.usd, 7.35);
  assert.match(prevec.izpis, /::warning::Strošek 2,35 \$ presega mejo zagona 2,00 \$/);
  assert.doesNotMatch(uspeh.izpis + padla.izpis, /::warning::/);
  // Rezervacije ni več (knjiga vmes popravljena): šteje meja iz vnosa; neberljiva knjiga pade in ničesar ne prepiše.
  assert.equal((await tek(z({}), { PLACANO: "da", IZID: "success", MAX_USD: "1.5" }, null)).usd, 6.5);
  const pokvarjena = lazniApi({ zadeve: [{ number: 7, title: NASLOV, labels: [OZNAKA], body: "ni zapisa" }] });
  assert.equal(await ukazPoravnaj({ api: pokvarjena.api, env: okolje({ POSKUS: "1", PLACANO: "da" }), zdaj: JAN, log: () => {}, beri: () => "skupaj 1 $" }), 1);
  assert.equal(pokvarjena.zadeve[0].body, "ni zapisa");
});

test("ukaz poravnaj: ključ je poskus knjige; že vpisan zagon se ne šteje še enkrat (»Re-run failed jobs«)", async () => {
  const zacetno = besedilo({ ...prazno("2027-01"), usd: 5, zagonov: 9, rezervacije: { "500.1": 2 } });
  const g = lazniApi({ zadeve: [{ number: 7, title: NASLOV, labels: [OZNAKA], body: zacetno }] });
  const stanje = () => {
    const s = preberi(g.zadeve[0].body);
    return [s.usd, s.zagonov, s.rezervacije, s.zadnji.map((v) => `${v.zagon} ${v.usd} ${v.vir}`)];
  };
  const tek = async (env, dnevnik = null) => {
    const izpis = [];
    const koda = await ukazPoravnaj({ api: g.api, env: okolje(env), zdaj: JAN, log: (v) => izpis.push(v), beri: () => dnevnik });
    return [koda, izpis.join("\n")];
  };
  const ZE = "Mesečna knjiga: ta zagon je že vpisan; nič se ne spremeni.";
  // Brez številke poskusa knjige (izhod posla ni prišel) se ne ugiba: napaka, rezervacija ostane (šteta cela meja).
  for (const poskus of [undefined, "", "0", "1.5", "x"]) {
    const [koda, izpis] = await tek({ POSKUS: poskus, PLACANO: "da", IZID: "success" }, "skupaj 0.5 $");
    assert.equal(koda, 1, String(poskus));
    assert.match(izpis, /^::error::Mesečna knjiga plačanih meritev: manjka POSKUS/);
  }
  assert.deepEqual(g.klici, [], "brez klica GitHuba");
  assert.equal(g.zadeve[0].body, zacetno);
  // 1. poskus: knjiga in meritev sta uspeli, poravnava je padla (rezervacija 500.1 je ostala). »Re-run failed jobs«
  // ponovi samo poravnavo, v 2. poskusu: poravna rezervacijo 1. poskusa z zneskom iz njegovega dnevnika.
  assert.deepEqual(await tek({ GITHUB_RUN_ATTEMPT: "2", POSKUS: "1", PLACANO: "da", IZID: "success" }, "skupaj 0.500 $"), [0, "Mesečna knjiga: Ta zagon: 0,50 $ (iz dnevnika). januar 2027: 5,50 $ od 60,00 $."]);
  assert.deepEqual(stanje(), [5.5, 10, {}, ["500.1 0.5 dnevnik"]]);
  // Še ena ponovitev (ali ponovljen posel meritve, ki ga ustavi prvi korak: brez izida, posel ni uspel): zagon je že
  // vpisan, zato se nič ne spremeni in GitHub ne dobi pisanja.
  const pred = g.klici.length;
  assert.deepEqual(await tek({ GITHUB_RUN_ATTEMPT: "3", POSKUS: "1", PLACANO: "da", IZID: "success" }, "skupaj 0.900 $"), [0, ZE]);
  assert.deepEqual(await tek({ GITHUB_RUN_ATTEMPT: "3", POSKUS: "1", PLACANO: "", IZID: "failure" }), [0, ZE]);
  assert.deepEqual(stanje(), [5.5, 10, {}, ["500.1 0.5 dnevnik"]]);
  assert.deepEqual(g.klici.slice(pred), [["GET", "/issues"], ["GET", "/issues"], ["GET", "/issues"], ["GET", "/issues"]]);
  // »Re-run all jobs«: knjiga teče znova (2. poskus), zato je to nov ključ z novo rezervacijo.
  assert.equal(await ukazRezerviraj({ api: g.api, env: okolje({ GITHUB_RUN_ATTEMPT: "2" }), zdaj: JAN, log: () => {} }), 0);
  assert.deepEqual(preberi(g.zadeve[0].body).rezervacije, { "500.2": 2 });
  assert.equal((await tek({ GITHUB_RUN_ATTEMPT: "2", POSKUS: "2", PLACANO: "da", IZID: "success" }, "skupaj 0.250 $"))[0], 0);
  assert.deepEqual(stanje(), [5.75, 11, {}, ["500.2 0.25 dnevnik", "500.1 0.5 dnevnik"]]);
  // Sproščen zagon (plačani korak se ni začel) je prav tako vpisan: ponovljen posel meritve ga ne šteje s celo mejo.
  assert.equal(await ukazRezerviraj({ api: g.api, env: okolje({ GITHUB_RUN_ID: "501" }), zdaj: JAN, log: () => {} }), 0);
  assert.equal((await tek({ GITHUB_RUN_ID: "501", POSKUS: "1", PLACANO: "ne", IZID: "failure" }))[0], 0);
  assert.deepEqual(await tek({ GITHUB_RUN_ID: "501", GITHUB_RUN_ATTEMPT: "2", POSKUS: "1", PLACANO: "", IZID: "failure" }), [0, ZE]);
  assert.deepEqual(stanje(), [5.75, 11, {}, ["501.1 0 nic", "500.2 0.25 dnevnik", "500.1 0.5 dnevnik"]]);
  // Najnevarnejši primer: 1. poskus je plačal in padel, njegova poravnava tudi (rezervacija je ostala). Ponovljen
  // posel meritve se v 2. poskusu ustavi v prvem koraku in ne sporoči ničesar: to ni dokaz, šteje cela meja.
  assert.equal(await ukazRezerviraj({ api: g.api, env: okolje({ GITHUB_RUN_ID: "502" }), zdaj: JAN, log: () => {} }), 0);
  assert.equal((await tek({ GITHUB_RUN_ID: "502", GITHUB_RUN_ATTEMPT: "2", POSKUS: "1", PLACANO: "", IZID: "failure" }))[0], 0);
  assert.deepEqual(stanje().slice(0, 3), [7.75, 12, {}]);
  assert.equal(preberi(g.zadeve[0].body).zadnji[0].vir, "napaka");
  // Vpisan je poskus, ne zagon: vrstica 500.1 ne pomeni, da je vpisan tudi 500.3. Brez rezervacije (knjiga vmes
  // popravljena) se zato šteje, ne preskoči.
  assert.equal((await tek({ GITHUB_RUN_ATTEMPT: "3", POSKUS: "3", PLACANO: "da", IZID: "success" }, "skupaj 0.100 $"))[0], 0);
  assert.deepEqual(stanje().slice(0, 3), [7.85, 13, {}]);
  assert.equal(stanje()[3][0], "500.3 0.1 dnevnik");
});

test("ukaz poravnaj: dokler ima zagon rezervacijo, ni vpisan, tudi če je v tabeli že vrstica z istim ključem", async () => {
  // Stanje, ki ga delovni tok sam ne naredi (ročni popravek knjige). Rezervacija pomeni neporavnan zagon: poravnava jo
  // mora zamenjati s stroškom, ne pustiti cele meje za vedno.
  const vrstica = { zagon: "600.1", usd: 0.5, vir: "dnevnik", skripta: "meri-x.mjs", cas: "2027-01-05 10:00" };
  const g = lazniApi({ zadeve: [{ number: 7, title: NASLOV, labels: [OZNAKA], body: besedilo({ ...prazno("2027-01"), usd: 5, zagonov: 9, rezervacije: { "600.1": 2 }, zadnji: [vrstica] }) }] });
  const izpis = [];
  assert.equal(await ukazPoravnaj({ api: g.api, env: okolje({ GITHUB_RUN_ID: "600", POSKUS: "1", PLACANO: "da", IZID: "success" }), zdaj: JAN, log: (v) => izpis.push(v), beri: () => "skupaj 0.250 $" }), 0);
  const s = preberi(g.zadeve[0].body);
  assert.deepEqual([s.usd, s.zagonov, s.rezervacije, s.zadnji.map((v) => `${v.zagon} ${v.usd}`)], [5.25, 10, {}, ["600.1 0.25", "600.1 0.5"]]);
  assert.deepEqual(izpis, ["Mesečna knjiga: Ta zagon: 0,25 $ (iz dnevnika). januar 2027: 5,25 $ od 60,00 $."]);
});

test("githubApi: pot repozitorija, žeton v glavi, napaka HTTP vrže s statusom", async () => {
  const klici = [];
  const fetchFn = async (url, o) => {
    klici.push([url, o.method, o.headers.authorization, o.body]);
    return url.endsWith("/labels") ? { ok: false, status: 422, json: async () => ({}) } : { ok: true, status: 200, json: async () => [{ number: 1 }] };
  };
  const api = githubApi({ token: "t", repo: "x/y", fetchFn });
  assert.deepEqual(await api("GET", "/issues?state=all"), [{ number: 1 }]);
  await assert.rejects(api("POST", "/labels", { name: "a" }), (e) => e.status === 422 && /GitHub POST \/labels: 422/.test(e.message));
  assert.deepEqual(klici, [
    ["https://api.github.com/repos/x/y/issues?state=all", "GET", "Bearer t", undefined],
    ["https://api.github.com/repos/x/y/labels", "POST", "Bearer t", '{"name":"a"}'],
  ]);
});

test("skripta teče brez odvisnosti (posla knjige ne poganjata npm ci); brez žetona ali ukaza konča z napako", () => {
  const src = fs.readFileSync(SKRIPTA, "utf8");
  for (const m of src.matchAll(/^import .* from "([^"]+)";$/gm)) assert.match(m[1], /^node:/, m[1]);
  assert.doesNotMatch(src, /\bimport\(/);
  const tek = (args, env = {}) => spawnSync(process.execPath, [SKRIPTA, ...args], { encoding: "utf8", env: { PATH: process.env.PATH, ...env } });
  assert.equal(tek([]).status, 2);
  const brez = tek(["rezerviraj"], { GITHUB_REPOSITORY: "x/y", GITHUB_RUN_ID: "1", MAX_USD: "2" });
  assert.equal(brez.status, 1);
  assert.match(brez.stdout, /^::error::Mesečna knjiga plačanih meritev: manjka GH_TOKEN/);
});

test("od konca do konca prek HTTP: rezerviraj in poravnaj kot v delovnem toku (pravi fetch, nadomestni GitHub)", async () => {
  // Nadomestni GitHub: seznam zadev po oznaki, oznaka, nova zadeva, sprememba besedila. Vse drugo je 404.
  const zadeve = [];
  const zahteve = [];
  const streznik = http.createServer((req, res) => {
    let telo = "";
    req.on("data", (d) => (telo += d));
    req.on("end", () => {
      zahteve.push(`${req.method} ${req.url} ${req.headers.authorization}`);
      const odg = (koda, o) => (res.writeHead(koda, { "content-type": "application/json" }), res.end(JSON.stringify(o)));
      const t = telo ? JSON.parse(telo) : null;
      if (req.method === "GET" && req.url === `/repos/x/y/issues?state=all&labels=${OZNAKA}&per_page=100&sort=created&direction=asc`) return odg(200, zadeve);
      if (req.method === "GET" && req.url === `/repos/x/y/issues?state=all&creator=${encodeURIComponent(AVTOR)}&per_page=100&sort=created&direction=asc`) return odg(200, []);
      if (req.method === "POST" && req.url === "/repos/x/y/labels") return odg(201, t);
      if (req.method === "POST" && req.url === "/repos/x/y/issues") return zadeve.push({ number: 41, title: t.title, body: t.body, labels: t.labels.map((name) => ({ name })) }), odg(201, zadeve[0]);
      if (req.method === "PATCH" && req.url === "/repos/x/y/issues/41") return (zadeve[0].body = t.body), odg(200, zadeve[0]);
      odg(404, { message: "Not Found" });
    });
  });
  await new Promise((r) => streznik.listen(0, "127.0.0.1", r));
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "knjiga-http-"));
  try {
    const osnovno = { PATH: process.env.PATH, GH_TOKEN: "zeton", GITHUB_API_URL: `http://127.0.0.1:${streznik.address().port}`, GITHUB_REPOSITORY: "x/y", GITHUB_RUN_ID: "900", GITHUB_RUN_ATTEMPT: "2", GITHUB_SERVER_URL: "https://github.com", MAX_USD: "1.5", SKRIPTA: "scripts/meritve/meri-pot-vadnice.mjs", GITHUB_STEP_SUMMARY: path.join(dir, "povzetek.md") };
    const tek = (ukaz, env = {}) =>
      new Promise((resolve) => {
        // Navidezna ura nočnega preizkusa (libfaketime, #1576) velja tudi za podproces, sicer test in skripta vidita
        // različna meseca (AUDIT-258).
        const ura = Object.fromEntries(["LD_PRELOAD", "FAKETIME", "FAKETIME_NO_CACHE", "DONT_FAKE_MONOTONIC", "FAKETIME_DONT_FAKE_MONOTONIC", "TZ"].filter((k) => process.env[k] != null).map((k) => [k, process.env[k]]));
        const p = spawn(process.execPath, [SKRIPTA, ukaz], { env: { ...ura, ...osnovno, ...env }, cwd: dir });
        let izhod = "";
        p.stdout.on("data", (d) => (izhod += d));
        p.stderr.on("data", (d) => (izhod += d));
        p.on("close", (koda) => resolve({ koda, izhod }));
      });
    const mesec = mesecUtc();
    // 1) Knjige še ni: nastane zadeva z oznako in začetno porabo meseca. Izid je odvisen samo od tega, ali je mesec
    //    že nad mejo (december 2026: zavrnjeno).
    const zacetek = ZACETNO[mesec]?.usd ?? 0;
    const prvi = await tek("rezerviraj");
    assert.equal(zadeve.length, 1, prvi.izhod);
    assert.deepEqual([zadeve[0].title, zadeve[0].labels], [NASLOV, [{ name: OZNAKA }]]);
    assert.equal(prvi.koda, zacetek + 1.5 > mejaZa(mesec) ? 1 : 0, prvi.izhod);
    assert.equal(preberi(zadeve[0].body).usd, zacetek);
    if (prvi.koda) assert.match(prvi.izhod, /^::error::Mesečna meja plačanih meritev: /);
    // 2) Knjiga obstaja in je pod mejo (ne glede na datum testa): rezervacija, nato strošek iz dnevnika.
    zadeve[0].body = besedilo({ ...prazno(mesec), usd: 1, zagonov: 3 });
    const r = await tek("rezerviraj");
    assert.equal(r.koda, 0, r.izhod);
    assert.deepEqual(preberi(zadeve[0].body).rezervacije, { "900.2": 1.5 });
    fs.mkdirSync(path.join(dir, "meritev"));
    fs.writeFileSync(path.join(dir, "meritev", "meri.log"), "pot-1 (vaja): opomba da, ocena {}; skupaj 0.412 $\nStrošek: aplikacija 0.3000 $, ocenjevalec 0.1120 $.\n");
    // Brez številke poskusa knjige poravnava pade in rezervacija ostane.
    const brezPoskusa = await tek("poravnaj", { PLACANO: "da", IZID: "success", DNEVNIK: "meritev/meri.log" });
    assert.equal(brezPoskusa.koda, 1, brezPoskusa.izhod);
    assert.match(brezPoskusa.izhod, /^::error::Mesečna knjiga plačanih meritev: manjka POSKUS/);
    assert.deepEqual(preberi(zadeve[0].body).rezervacije, { "900.2": 1.5 });
    // Ponovljena poravnava teče v 3. poskusu, knjiga je tekla v 2.: poravna rezervacijo 900.2.
    const poravnava = { GITHUB_RUN_ATTEMPT: "3", POSKUS: "2", PLACANO: "da", IZID: "success", DNEVNIK: "meritev/meri.log" };
    const po = await tek("poravnaj", poravnava);
    assert.equal(po.koda, 0, po.izhod);
    const s = preberi(zadeve[0].body);
    assert.deepEqual([s.usd, s.zagonov, s.rezervacije, s.zadnji[0]], [1.412, 4, {}, { zagon: "900.2", usd: 0.412, vir: "dnevnik", skripta: "meri-pot-vadnice.mjs", cas: s.zadnji[0].cas }]);
    assert.match(s.zadnji[0].cas, /^\d{4}-\d{2}-\d{2} \d{2}:\d{2}$/);
    assert.match(zadeve[0].body, /\[zagon\]\(https:\/\/github\.com\/x\/y\/actions\/runs\/900\)/);
    assert.match(fs.readFileSync(osnovno.GITHUB_STEP_SUMMARY, "utf8"), /Ta zagon: 0,41 \$ \(iz dnevnika\)/);
    // Še ena ponovitev istega zagona: že vpisan, knjiga ostane enaka.
    const telo = zadeve[0].body;
    const se = await tek("poravnaj", poravnava);
    assert.equal(se.koda, 0, se.izhod);
    assert.match(se.izhod, /ta zagon je že vpisan; nič se ne spremeni/);
    assert.equal(zadeve[0].body, telo);
    assert.ok(zahteve.every((z) => z.endsWith(" Bearer zeton")), zahteve.join("\n"));
    // GitHub ne odgovori pravilno (tu 404 na seznam zadev): ukaz pade, meritev se ne začne.
    const brez = await tek("rezerviraj", { GITHUB_REPOSITORY: "x/drug" });
    assert.equal(brez.koda, 1);
    assert.match(brez.izhod, /^::error::Mesečna knjiga plačanih meritev: GitHub GET \/issues: 404/);
  } finally {
    fs.rmSync(dir, { recursive: true, force: true });
    await new Promise((r) => streznik.close(r));
  }
});

test("meri.yml: knjiga pred meritvijo in poravnava po njej; pisanje zadev samo v poslih knjige, meritev ostane samo za branje", () => {
  const posel = (ime) => {
    const a = y.indexOf(`\n  ${ime}:\n`);
    assert.ok(a > 0, ime);
    const b = y.slice(a + 1).search(/\n {2}[a-z-]+:\n/);
    return y.slice(a, b < 0 ? undefined : a + 1 + b);
  };
  const knjiga = posel("knjiga");
  const meritev = posel("meritev");
  const poravnava = posel("poravnava");
  assert.ok(y.indexOf("\n  knjiga:\n") < y.indexOf("\n  meritev:\n") && y.indexOf("\n  meritev:\n") < y.indexOf("\n  poravnava:\n"));
  // Meritev čaka na knjigo; ker nima always(), se ob zavrnitvi (knjiga pade) preskoči.
  assert.match(meritev, /^    needs: knjiga\n    if: github\.ref == 'refs\/heads\/main'$/m);
  assert.deepEqual(meritev.match(/^    if: .*$/gm), ["    if: github.ref == 'refs/heads/main'"], "pogoj posla meritve je en sam in brez always()");
  // Koraki do plačanega in plačani korak nimajo svojega pogoja in nobene napake ne pogoltnejo: plačani korak teče samo,
  // če so uspeli vsi pred njim (isti poskus kot knjiga, vnosi, SymPy). Edini korak s pogojem je nalaganje artefakta.
  assert.deepEqual(meritev.match(/^ {6}(?:- | {2})if: .*$/gm), ["        if: always() && steps.meritev.outputs.pregledano == 'da'"]);
  assert.equal((meritev.match(/always\(\)|cancelled\(\)|failure\(\)/g) || []).length, 1, "funkcija stanja samo pri nalaganju artefakta");
  assert.doesNotMatch(meritev, /continue-on-error/);
  // Enako rezervacija: ko jo skripta zavrne (meja dosežena), mora pasti posel knjige, sicer bi meritev stekla.
  assert.equal(knjiga.match(/^ {6}(?:- | {2})if: .*$/gm), null);
  assert.doesNotMatch(knjiga, /continue-on-error|always\(\)|cancelled\(\)|failure\(\)/);
  assert.match(knjiga, /^    if: github\.ref == 'refs\/heads\/main'$/m);
  // Poravnava teče tudi ob napaki ali preklicu meritve, a samo, če je rezervacija uspela.
  assert.match(poravnava, /^    needs: \[knjiga, meritev\]\n    if: always\(\) && needs\.knjiga\.result == 'success'$/m);
  // Dovoljenja: zadeve pišeta samo posla knjige; posel meritve nima svojih dovoljenj (velja »contents: read« z vrha).
  assert.equal((y.match(/issues: write/g) || []).length, 2);
  for (const p of [knjiga, poravnava]) assert.match(p, /^    permissions:\n      contents: read\n      issues: write\n    (?:outputs|steps):/m);
  assert.doesNotMatch(meritev, /permissions:|issues:|GH_TOKEN: \$\{\{ github\.token \}\}\n          MAX_USD/);
  // Posla knjige nimata skrivnosti, kode meritve ne poganjata in skripto vzameta iz privzetega commita (zadnji main).
  for (const p of [knjiga, poravnava]) {
    assert.doesNotMatch(p, /secrets\.|npm ci|ref: /);
    assert.match(p, /sparse-checkout: scripts\/meritve\/meritve-knjiga\.mjs\n\s+sparse-checkout-cone-mode: false/);
    assert.match(p, /persist-credentials: false/);
  }
  assert.match(knjiga, /MAX_USD: \$\{\{ inputs\.max_usd \}\}\n\s+SKRIPTA: \$\{\{ inputs\.skripta \}\}\n\s+run: \|\n\s+node scripts\/meritve\/meritve-knjiga\.mjs rezerviraj\n\s+echo "poskus=\$GITHUB_RUN_ATTEMPT" >> "\$GITHUB_OUTPUT"\n/);
  // Številka poskusa gre iz knjige v meritev: prvi korak meritve jo primerja s svojo (glej test spodaj).
  assert.match(knjiga, /^    outputs:\n      poskus: \$\{\{ steps\.rezervacija\.outputs\.poskus \}\}$/m);
  assert.match(knjiga, /- name: Mesečna meja in rezervacija\n        id: rezervacija\n/);
  assert.match(meritev, /\n    steps:\n(?:      #.*\n)*      - name: Isti poskus kot knjiga\n        id: poskus\n        env:\n          POSKUS_KNJIGE: \$\{\{ needs\.knjiga\.outputs\.poskus \}\}\n/);
  // Poravnava dobi poskus knjige (ključ rezervacije), znak »plačano« in izid posla meritve.
  assert.match(poravnava, /POSKUS: \$\{\{ needs\.knjiga\.outputs\.poskus \}\}\n\s+PLACANO: \$\{\{ needs\.meritev\.outputs\.placano \}\}\n\s+IZID: \$\{\{ needs\.meritev\.result \}\}\n\s+DNEVNIK: meritev\/meri\.log\n\s+run: node scripts\/meritve\/meritve-knjiga\.mjs poravnaj\n/);
  // Dnevnik pride iz artefakta poskusa, v katerem je tekla knjiga (meritev ga naloži pod številko svojega poskusa, ki
  // je zaradi prvega koraka ista), samo ko se je plačani korak začel; če ga ni, korak ne podre poravnave.
  assert.match(poravnava, /download-artifact@[0-9a-f]{40} # v\S+\n\s+if: needs\.meritev\.outputs\.placano == 'da'\n\s+continue-on-error: true\n\s+with:\n\s+name: meritev-\$\{\{ needs\.knjiga\.outputs\.poskus \}\}\n\s+path: meritev\n/);
  assert.match(y, /upload-artifact@[^\n]+\n\s+if: always\(\) && [^\n]+\n\s+with:\n(?:\s+#.*\n)*\s+name: meritev-\$\{\{ github\.run_attempt \}\}\n/);
  assert.deepEqual(y.match(/^\s+name: meritev.*$/gm).map((v) => v.trim()), ["name: meritev-${{ github.run_attempt }}", "name: meritev-${{ needs.knjiga.outputs.poskus }}"]);
  // Znak »plačano« v izhodu posla: »da« iz koraka tik pred Meritvijo (za vsemi brezplačnimi preverjanji) ima prednost
  // pred »ne« iz prvega koraka. Drugje se ne zapiše.
  assert.match(meritev, /^    outputs:\n(?:      #.*\n)*      placano: \$\{\{ steps\.placano\.outputs\.placano \|\| steps\.poskus\.outputs\.placano \}\}$/m);
  assert.match(meritev, /- name: Plačani korak se začenja\n        id: placano\n        run: echo "placano=da" >> "\$GITHUB_OUTPUT"\n      - name: Meritev\n/);
  assert.deepEqual(y.match(/placano=\w*/g), ["placano=ne", "placano=da"]);
  assert.ok(meritev.indexOf("- name: SymPy nameščen") < meritev.indexOf("- name: Plačani korak se začenja"));
  // Vrednosti, ki jih bere skripta, so iste kot v delovnem toku.
  const src = fs.readFileSync(SKRIPTA, "utf8");
  assert.match(src, /env\.PLACANO === "ne" && env\.IZID !== "success"/);
  assert.doesNotMatch(src, /env\.PLACANO === "(?!ne")/);
});

test("meri.yml: ponovni zagon samo posla meritve (»Re-run failed jobs«) se ustavi, ker mesečna meja zanj ni bila preverjena", () => {
  const m = y.match(/- name: Isti poskus kot knjiga\n {8}id: poskus\n {8}env:\n {10}POSKUS_KNJIGE: [^\n]+\n {8}run: \|\n((?: {10}.*\n)+)/);
  assert.ok(m, "korak Isti poskus kot knjiga");
  const skripta = m[1].replace(/^ {10}/gm, "");
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "knjiga-poskus-"));
  // Kot GitHub Actions za »shell: bash«: bash --noprofile --norc -eo pipefail. Vrne še izhod koraka (GITHUB_OUTPUT).
  const zagon = (knjiga, poskus) => {
    const out = path.join(dir, "out");
    fs.writeFileSync(out, "");
    const r = spawnSync("bash", ["--noprofile", "--norc", "-eo", "pipefail", "-c", skripta], { env: { PATH: process.env.PATH, POSKUS_KNJIGE: knjiga, GITHUB_RUN_ATTEMPT: poskus, GITHUB_OUTPUT: out }, encoding: "utf8" });
    return { status: r.status, stdout: r.stdout, izhod: fs.readFileSync(out, "utf8") };
  };
  try {
    // Isti poskus: korak uspe in zapiše »ne« (plačani korak se še ni začel; »da« ga pozneje prepiše).
    assert.deepEqual(zagon("1", "1"), { status: 0, stdout: "", izhod: "placano=ne\n" });
    assert.deepEqual(zagon("3", "3"), { status: 0, stdout: "", izhod: "placano=ne\n" });
    // Knjiga je tekla v 1. poskusu, meritev se ponavlja v 2.: brez nove rezervacije se ne začne. Izhoda ne zapiše:
    // »ne« bi poravnavi povedal, da ni bilo plačano nič, čeprav je 1. poskus morda plačal.
    const r = zagon("1", "2");
    assert.equal(r.status, 1);
    assert.match(r.stdout, /^::error::Mesečna meja za ta poskus ni bila preverjena/);
    assert.equal(r.izhod, "");
    // Brez izhoda knjige (npr. izhod posla ni prišel) prav tako ne.
    assert.deepEqual([zagon("", "1").status, zagon("", "1").izhod], [1, ""]);
  } finally {
    fs.rmSync(dir, { recursive: true, force: true });
  }
  // Korak je pred vsem drugim v poslu meritve, tudi pred plačanim korakom.
  assert.ok(y.indexOf("- name: Isti poskus kot knjiga") < y.indexOf("- name: Preveri vnose"));
});
