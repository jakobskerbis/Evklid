// Računi z enotami v zvezku (ideja 14): zapis roke → žetoni enot kalkulatorja (public/zvezek/evklid.js vEnote),
// rezultat in napake računa kalkulator (public/graph/scicore.js, enote.js).
import { test } from "node:test";
import assert from "node:assert/strict";
import { vEnote, izracunaj, presodiKorak, zapisVrednosti } from "../public/zvezek/evklid.js";
import { knownUnit } from "../public/graph/enote.js";

test("enote: enota takoj za številom postane žeton, spremenljivke in enačbe ostanejo, kot so", () => {
  const v = (s, sprem) => vEnote(s, knownUnit, sprem);
  assert.equal(v("5 km + 300 m"), "5⟦km⟧ + 300⟦m⟧");
  assert.equal(v("72 km/h → m/s"), "72⟦km/h⟧→⟦m/s⟧");
  assert.equal(v("72 km/h -> m/s"), "72⟦km/h⟧→⟦m/s⟧");
  assert.equal(v("2 h + 30 min v min"), "2⟦h⟧ + 30⟦min⟧→⟦min⟧");
  assert.equal(v("5 m^2 + 20 dm^2"), "5⟦m²⟧ + 20⟦dm²⟧");
  assert.equal(v("2 l + 300 ml"), "2⟦L⟧ + 300⟦mL⟧");
  assert.equal(v("20 °C → K"), "20⟦°C⟧→⟦K⟧");
  assert.equal(v("3,5 kg · 2"), "3,5⟦kg⟧ · 2");
  for (const s of ["2x + 3 m", "2a + 3a", "m = 3", "2 m = 6", "sin(30°)", "30°", "5 + 3", "2 km → x", "5 km → m → cm", "3 e"]) assert.equal(v(s), null, s);
  // črka, ki je na strani spremenljivka (m = 3), ni enota, tudi s potenco ali v ulomku enote
  assert.equal(v("2 m + 1", ["m"]), null);
  assert.equal(v("4 m^2", ["m"]), null);
  assert.equal(v("3 s/t", ["s", "t"]), null);
  assert.equal(v("5 km", ["k", "m"]), null);
  // enočrkovna enota le s presledkom (2t + 3t je račun s spremenljivko), veččrkovna tudi brez
  for (const s of ["2t+3t", "3t^2 + 2t", "2m+3m"]) assert.equal(v(s), null, s);
  assert.equal(v("5km"), "5⟦km⟧");
  // količine druga ob drugi se seštejejo, ulomek pred enoto je število
  assert.equal(v("2 h 30 min"), "2⟦h⟧ + 30⟦min⟧");
  assert.equal(v("1/2 h → min"), "(1/2)⟦h⟧→⟦min⟧");
  assert.equal(v("2 m ^ 2"), v("2 m^2"));
  assert.equal(v("5 mg/l"), "5⟦mg/L⟧");
});

test("enote: rezultat z enoto, pretvorba in napaka kalkulatorja", async () => {
  const r = async (s) => izracunaj(s, { comma: true });
  assert.equal((await r("5 km + 300 m")).rez, "= 5{,}3\\,\\mathrm{km}");
  assert.equal((await r("72 km/h → m/s")).rez, "= 20\\,\\mathrm{m/s}");
  assert.match((await r("10 N · 2 m")).rez, /= 20\\,\\mathrm\{J\}/);
  assert.match((await r("2 h + 30 min v min")).rez, /= 150\\,\\mathrm\{min\}/);
  assert.deepEqual((await r("5 m + 2 s")).napaka, { kljuc: "sc.errUnitMismatch" });
  assert.equal((await r("5 km → kg")).napaka?.kljuc, "sc.errUnitConvert");
  assert.equal((await r("2 h 30 min v min")).rez, "= 150\\,\\mathrm{min}");
  assert.equal((await r("5 m 20 cm")).rez, "= 5{,}2\\,\\mathrm{m}");
  assert.equal((await r("1/2 h → min")).rez, "= 30\\,\\mathrm{min}");
  // razmerje količin je število; zaokrožen rezultat z ≈
  assert.equal((await r("2 m / 4 m")).rez, "= 0{,}5");
  assert.equal((await r("5 km / 500 m")).rez, "= 10");
  assert.equal((await r("10 m / 3 s")).rez, "\\approx 3{,}33333\\,\\mathrm{m/s}");
  // spremenljivka s strani ostane spremenljivka: m = 3 → 4·m² = 36
  assert.equal((await izracunaj("4 m^2", { comma: true, vars: { m: 3 } })).rez, "= 36");
  // brez enot kot prej
  assert.equal((await r("2+3*4")).rez, "= 14");
  assert.equal((await izracunaj("5 km + 300 m", { comma: false })).rez, "= 5.3\\,\\mathrm{km}");
});

test("enote: število v e-zapisu pred enoto (AUDIT-381)", async () => {
  const v = (s) => vEnote(s, knownUnit);
  assert.equal(v("2,5e-3 m → mm"), "0,0025⟦m⟧→⟦mm⟧");
  assert.equal(v("3E2 m"), "300⟦m⟧");
  assert.equal(v("1.5e−2 kg"), "0.015⟦kg⟧", "pika in unicode minus");
  assert.equal(v("5e3 m 2e2 cm"), "5000⟦m⟧ + 200⟦cm⟧", "količini druga ob drugi se seštejeta");
  assert.equal(v("2e + 3 m"), null, "e brez eksponenta ostane črka (ni račun z enotami)");
  const r = async (s) => (await izracunaj(s, { comma: true })).rez;
  assert.equal(await r("2,5e-3 m → mm"), "= 2{,}5\\,\\mathrm{mm}");
  assert.equal(await r("3e2 m → km"), "= 0{,}3\\,\\mathrm{km}");
  assert.equal(await r("1e3 kg -> g"), "= 1000000\\,\\mathrm{g}");
  assert.equal(await r("3e2 m + 2 m"), "= 302\\,\\mathrm{m}");
  assert.equal(await r("2,5·10^-3 m → mm"), "= 2{,}5\\,\\mathrm{mm}", "zapis z ·10^ kot prej");
  assert.equal(await r("5e3 m 2e2 cm"), "= 5002\\,\\mathrm{m}");
  assert.equal(await r("1/2e3 m"), "= 0{,}0005\\,\\mathrm{m}");
  assert.equal(await r("5e3 eV → keV"), "= 5\\,\\mathrm{keV}");
});

test("enote: e-zapis tik pred enoto in brez vodilne ničle (AUDIT-394)", async () => {
  const v = (s) => vEnote(s, knownUnit);
  assert.equal(v("3e2km → m"), "300⟦km⟧→⟦m⟧");
  assert.equal(v(".5e3 km → m"), "500⟦km⟧→⟦m⟧");
  assert.equal(v("2e3m"), null, "enočrkovna enota brez presledka ostane kot pri 2t (spremenljivka)");
  assert.equal(v("x2e3 m"), null, "sredi besede ni število");
  const r = async (s) => (await izracunaj(s, { comma: true })).rez;
  assert.equal(await r("3e2km → m"), "= 300000\\,\\mathrm{m}");
  assert.equal(await r("1e3kg → g"), "= 1000000\\,\\mathrm{g}");
  assert.equal(await r("2.5e-3mm → m"), "= 0{,}0000025\\,\\mathrm{m}");
  assert.equal(await r(".5e3 km → m"), "= 500000\\,\\mathrm{m}");
  assert.equal(await r("3e2km + 2 km"), "= 302\\,\\mathrm{km}");
  // zapisi s presledkom ostanejo enaki (AUDIT-381)
  assert.equal(await r("3e2 km → m"), "= 300000\\,\\mathrm{m}");
  assert.equal(await r("2,5e-3 m → mm"), "= 2{,}5\\,\\mathrm{mm}");
});

test("enote: e-zapis pod −20 in znak mikro s tipkovnice (AUDIT-405)", async () => {
  const v = (s) => vEnote(s, knownUnit);
  assert.equal(v("1e-6 m → \u00B5m"), "0.000001⟦m⟧→⟦μm⟧", "znak mikro U+00B5 je grška μ");
  assert.equal(v("2 \u2126 + 3 Ω"), "2⟦Ω⟧ + 3⟦Ω⟧", "znak ohm U+2126 je grška Ω");
  assert.equal(v("1e101 m"), null, "varovalka dolžine ostane");
  const r = async (s) => (await izracunaj(s, { comma: true })).rez;
  assert.equal(await r("1,66e-27 kg → g"), "= 1{,}66\\cdot 10^{-24}\\,\\mathrm{g}");
  assert.equal(await r("1e-21 J → eV"), "\\approx 0{,}00624151\\,\\mathrm{eV}", "enota ostane, ≈ le zaradi neskončnega decimalnega zapisa");
  assert.equal(await r("6,626e-34 J"), "= 6{,}626\\cdot 10^{-34}\\,\\mathrm{J}");
  assert.equal(await r("6,022e23 mol"), "= 6{,}022\\cdot 10^{23}\\,\\mathrm{mol}");
  assert.equal(await r("1e-6 m → \u00B5m"), "= 1\\,\\mathrm{\\mu m}");
  assert.equal(await r("0,000001 m → \u00B5m"), "= 1\\,\\mathrm{\\mu m}");
  assert.equal(await r("5 \u00B5m + 3 μm"), "= 8\\,\\mathrm{\\mu m}");
});

test("enote: preveri korak primerja količine z enoto, ne samo števil (AUDIT-438)", async () => {
  const k = (a, b) => presodiKorak(a, b, { comma: true });
  assert.equal(await k("1 m → cm", "100 s → s"), "narobe", "druga razsežnost");
  assert.equal(await k("1 m → cm", "100 s"), "narobe");
  assert.equal(await k("1 m → cm", "100 cm → m"), "prav", "ista količina v drugi enoti");
  assert.equal(await k("1 m → cm", "100 cm"), "prav");
  assert.equal(await k("5 km + 300 m", "5300 m"), "prav");
  assert.equal(await k("5 km + 300 m", "5,4 km"), "narobe");
  assert.equal(await k("72 km/h → m/s", "20 m/s"), "prav");
  assert.equal(await k("1 m → cm", "100"), null, "enota le na eni strani: brez sodbe");
  assert.equal(await k("300 K → °C", "26,85 °C"), null, "°C ni sorazmerna z osnovno enoto: brez sodbe");
  assert.equal(await k("2x = 4", "x = 2"), "prav", "koraki brez enot kot prej");
  // pregled PR: zaokrožena vrednost z enoto ^2, zaokroženo na celo, enota brez presledka
  assert.equal(await k("100 N / (3 kg)", "33,33 m/s^2"), "prav");
  assert.equal(await k("10 m² / 3", "3,33 m^2"), "prav");
  assert.equal(await k("1 km / 3", "333 m"), null, "zaokroženo na celo: brez sodbe");
  assert.equal(await k("1 km / 3", "340 m"), "narobe");
  assert.equal(await k("2 m + 3 m", "5m"), "prav", "enota le na eni strani: kot prej");
});

test("enote: produkt enot in eksponent v oklepaju (AUDIT-421)", async () => {
  const v = (s) => vEnote(s, knownUnit);
  assert.equal(v("3 N·m → J"), "3⟦N·m⟧→⟦J⟧");
  assert.equal(v("2 kg*m/s^2 → N"), "2⟦kg·m/s²⟧→⟦N⟧");
  assert.equal(v("1,66·10^(-27) kg → g"), "1,66·10^(-27)⟦kg⟧→⟦g⟧");
  assert.equal(v("5 m · x"), null, "spremenljivka za piko ni enota");
  assert.equal(v("2 m·g·h"), null, "produkt malih enočrkovnih kosov je zapis s spremenljivkami");
  assert.equal(v("2 s·t"), null);
  const r = async (s) => (await izracunaj(s, { comma: true })).rez;
  assert.equal(await r("6,626e-34 J·s"), "= 6{,}626\\cdot 10^{-34}\\,\\mathrm{J\\cdot s}");
  assert.equal(await r("1,66·10^(-27) kg → g"), "= 1{,}66\\cdot 10^{-24}\\,\\mathrm{g}");
  assert.equal(await r("3 kW·h → J"), "= 10800000\\,\\mathrm{J}");
  assert.equal(await r("2 m · 3 m"), "= 6\\,\\mathrm{m^{2}}", "zmnožek količin kot prej");
});

test("tabela vrednosti: zelo velike končne vrednosti niso Infinity (AUDIT-451)", () => {
  assert.equal(zapisVrednosti(5e306, 1), "5·10³⁰⁶");
  assert.equal(zapisVrednosti(-5e306, 0), "−5·10³⁰⁶");
  assert.equal(zapisVrednosti(1e21, 1), "1·10²¹", "ne 1e+21");
  assert.equal(zapisVrednosti(1.2345e15, 1), "1,23·10¹⁵");
  assert.equal(zapisVrednosti(123456.789, 1), "123456,789", "manjše vrednosti kot prej");
});

test("preveri korak: zaokroženo na celo in velike zaokrožene decimalke (AUDIT-454)", async () => {
  const k = (a, b) => presodiKorak(a, b, { comma: true });
  assert.equal(await k("1000/3", "333"), null, "zaokroženo na celo: ali je dovoljeno, ve le naloga");
  assert.equal(await k("7/2", "4"), null);
  assert.equal(await k("1000/3", "334"), "narobe");
  assert.equal(await k("1/3", "0"), "narobe", "ne na 0");
  assert.equal(await k("2000/3", "666,67"), "prav");
  assert.equal(await k("2000/3", "666,7"), "prav");
  assert.equal(await k("2000000/3", "666666,67"), null, "šum računanja večji od pol enote: brez sodbe");
  // pregled PR: šum inverznih kotnih funkcij blizu polovice enote, napačna zadnja števka pri velikih vrednostih
  assert.equal(await k("acos(-1)*100 - 17999,65", "0,3"), "narobe", "0,35 se zaokroži na 0,4");
  assert.equal(await k("acos(-1)*100 - 17999,65", "0,4"), null, "kratka decimalka");
  assert.equal(await k("2*asin(0,5)-59,65", "0,4"), null);
  assert.equal(await k("300300951/1001", "300000,9501"), null);
  assert.equal(await k("1050037/9", "116670,777779"), null);
  assert.equal(await k("-10/4", "-3"), null, "pol stran od 0");
  assert.equal(await k("-10/4", "-2"), "narobe");
  assert.equal(await k("-2/3", "-0,67"), "prav");
  assert.equal(await k("pi", "3,15"), "narobe");
  // odštevanje skoraj enakih števil pusti šum večjega člena; daleč od vrednosti je narobe tudi ob velikem šumu
  assert.equal(await k("acos(-1)*10000 - 1799999,6635", "0,336"), "narobe", "0,3365 se zaokroži na 0,337");
  assert.equal(await k("acos(-1)*10000 - 1799999,6635", "0,34"), null);
  assert.equal(await k("1e12/3", "5,5"), "narobe");
  assert.equal(await k("3x = 1e12", "x = 5,5"), "narobe");
  assert.equal(await k("sqrt(2)*1000", "1414,21"), "prav");
  assert.equal(await k("2000/3", "666,66"), "narobe");
  assert.equal(await k("10/3", "3,33"), "prav", "kot prej");
  assert.equal(await k("3,75", "3,8"), null, "kratka decimalka kot prej");
  assert.equal(await k("x^2 = 2", "x = 1"), "narobe", "rešitev enačbe, zaokrožena na celo, ostane narobe");
  assert.equal(await k("1 km / 3", "333 m"), null);
  assert.equal(await k("1 km / 3", "340 m"), "narobe");
});

test("enote: 1 cal je 4,184 J ali 4,1868 J, preveri korak sprejme obe (AUDIT-455)", async () => {
  const k = (a, b) => presodiKorak(a, b, { comma: true });
  assert.equal(await k("1 cal → J", "4,1868 J"), "prav");
  assert.equal(await k("1 cal → J", "4,184 J"), "prav");
  assert.equal(await k("1 kcal → kJ", "4,1868 kJ"), "prav");
  assert.equal(await k("2 kcal → J", "8373,6 J"), "prav");
  assert.equal(await k("1 cal → J", "4,19 J"), null, "zaokroženo kot 4,18 J: brez križca");
  assert.equal(await k("1 cal → J", "4,18 J"), null);
  assert.equal(await k("1 cal → J", "4,25 J"), "narobe");
  assert.equal(await k("1 cal → J", "5 J"), "narobe");
  // enota kalorije ostane 4,184 J tudi po preverjanju
  assert.equal(await k("1 m → cm", "100 cm"), "prav");
  assert.equal(knownUnit("kcal"), true);
});
