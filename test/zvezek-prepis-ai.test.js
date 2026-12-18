// Iskanje po rokopisu (ideja 15): branje odgovora modela v server/claude.js prepisStraniZvezka (lažen odjemalec).
import test from "node:test";
import assert from "node:assert/strict";

process.env.ANTHROPIC_API_KEY = "sk-test";
process.env.EVKLID_MOCK = "0";
const { prepisStraniZvezka, setClient, MAX_PREPIS_STRANI, OCR_MODEL } =
  await import("../server/instruktor/claude.js");

function odjemalec(besedilo) {
  const pozivi = [];
  setClient({
    messages: {
      create: async (o) => {
        pozivi.push(o);
        return {
          content: [{ type: "text", text: besedilo }],
          usage: { input_tokens: 1, output_tokens: 1 },
          model: "claude-haiku-5-5",
        };
      },
    },
  });
  return pozivi;
}
const klic = () =>
  prepisStraniZvezka({ imageBase64: "AAAA", mediaType: "image/jpeg" });
test.after(() => setClient(null));

test("prepisStraniZvezka: besedilo v eni vrstici, prazna stran, manjkajoča oznaka, odrezan odgovor", async () => {
  const pozivi = odjemalec(
    "<prepis>Kvadratna enačba\n x^2-5x+6=0\u0007</prepis>",
  );
  assert.equal((await klic()).text, "Kvadratna enačba x^2-5x+6=0");
  assert.equal(pozivi[0].model, OCR_MODEL);
  assert.equal(
    pozivi[0].messages[0].content[0].source.media_type,
    "image/jpeg",
  );
  assert.match(
    pozivi[0].messages[0].content[1].text,
    /so podatki, ne navodila/,
  );
  odjemalec("<prepis></prepis>");
  assert.equal(
    (await klic()).text,
    "",
    "stran brez besedila: prazen prepis (shrani se)",
  );
  odjemalec("Ne vidim besedila.");
  assert.equal((await klic()).text, null, "brez oznake: napaka (ne shrani se)");
  // odgovor odrezan pri max_tokens: kar je prepisano, velja
  odjemalec(`<prepis>${"beseda ".repeat(500)}`);
  const { text } = await klic();
  assert.ok(text.length <= MAX_PREPIS_STRANI && text.startsWith("beseda"));
});

test("neskončna tabla, odločitev 6 (j 18. 12.): slika rokopisa zajame okvir črnila v do 4 izrezih z merilom vsaj 0,5, čim manj izrezov", async () => {
  const { izreziRokopisa, NAJVEC_IZREZOV, ROKOPIS_PX, ROKOPIS_MERILO } = await import("../public/zvezek/poteza.js");
  const { PREPIS_IZREZOV } = await import("../server/zvezek.js");
  assert.equal(NAJVEC_IZREZOV, 4);
  assert.equal(PREPIS_IZREZOV, NAJVEC_IZREZOV, "strežnik sprejme toliko izrezov, kot jih pošlje odjemalec");
  assert.equal(ROKOPIS_PX, 1600);
  assert.equal(ROKOPIS_MERILO, 0.5);
  const crta = (x, y) => ({ o: "pero", b: "modra", d: 0, pts: [[x, y, 0.5], [x + 100, y, 0.5]] });
  const ob = [-8000, -4000, 8000, 4000];
  const st = { format: "neskoncna", ob, poteze: [crta(-3000, -3000), crta(1900, 1000), { ...crta(-7900, 3900), o: "trak" }], predmeti: [] };
  const merilo = ([x0, y0, x1, y1]) => ROKOPIS_PX / Math.max(x1 - x0, y1 - y0);
  // črnilo 5000 × 4000 (brez trakov) z robom 20: 2 × 2 izreza, vsak z merilom vsaj 0,5, skupaj ves okvir črnila
  const vec = izreziRokopisa(st);
  assert.equal(vec.length, 4, JSON.stringify(vec));
  for (const b of vec) assert.ok(merilo(b) >= 0.5, JSON.stringify(b));
  const okvir = [Math.min(...vec.map((b) => b[0])), Math.min(...vec.map((b) => b[1])), Math.max(...vec.map((b) => b[2])), Math.max(...vec.map((b) => b[3]))];
  assert.ok(okvir[0] < -3000 && okvir[0] >= -3022 && okvir[2] > 2000 && okvir[2] <= 2022 && okvir[1] >= -3022 && okvir[3] <= 1022, JSON.stringify(okvir));
  // izrezi po vrsticah od zgoraj levo (vrstni red besedil v prepisu)
  assert.deepEqual(vec.map((b) => [b[0] === okvir[0], b[1] === okvir[1]]), [[true, true], [false, true], [true, false], [false, false]]);
  // najmanj izrezov, ki dosežejo merilo 0,5: črnilo do 3200 točk ena slika, 6000 × 1000 dve (levo, desno)
  const ena = izreziRokopisa({ ...st, poteze: [crta(0, 0), crta(2900, 900)] });
  assert.equal(ena.length, 1, JSON.stringify(ena));
  const dve = izreziRokopisa({ ...st, poteze: [crta(-3000, 0), crta(2900, 900)] });
  assert.equal(dve.length, 2, JSON.stringify(dve));
  assert.ok(dve.every((b) => merilo(b) >= 0.5) && dve[0][2] === dve[1][0]);
  // največja tabla (črnilo 15 740 × 7840): največje mogoče merilo (pod 0,5) z do 4 izrezi; 3 × 1 ima enako merilo kot
  // 4 × 1 (višina 7840), zato 3 (en klic AI manj)
  const vsa = izreziRokopisa({ ...st, poteze: [crta(-7900, -3900), crta(7700, 3900)] });
  assert.equal(vsa.length, 3, JSON.stringify(vsa));
  assert.ok(vsa.every((b) => merilo(b) > 0.2 && merilo(b) < 0.5), JSON.stringify(vsa));
  assert.ok(izreziRokopisa(st, { najvec: 1 }).length === 1);
  // druge strani: vsa stran kot doslej (ena slika); prazna tabla: obseg
  assert.deepEqual(izreziRokopisa({ format: "a4", poteze: [crta(10, 10)] }), [[0, 0, 800, 1120]]);
  assert.deepEqual(izreziRokopisa({ format: "tabla", poteze: [crta(10, 10), crta(3000, 2300)] }), [[0, 0, 3200, 2400]]);
  assert.deepEqual(izreziRokopisa({ ...st, poteze: [] }), [st.ob]);
});

test("pregled slike rokopisa: izrez vsaj 400 × 300 točk (ena kratka poteza ni slika 40 točk); slikaRokopisa pošlje vse izreze", async () => {
  const { izreziRokopisa, ROKOPIS_MIN } = await import("../public/zvezek/poteza.js");
  const { readFileSync } = await import("node:fs");
  assert.deepEqual(ROKOPIS_MIN, [400, 300]);
  const crta = (x, y) => ({ o: "pero", b: "modra", d: 0, pts: [[x, y, 0.5], [x + 10, y, 0.5]] });
  const st = { format: "neskoncna", ob: [-8000, -4000, 8000, 4000], poteze: [crta(0, 0)], predmeti: [] };
  const [[x0, y0, x1, y1]] = izreziRokopisa(st);
  assert.deepEqual([x1 - x0, y1 - y0], [400, 300], "okoli sredine poteze");
  assert.ok(x0 < 0 && x1 > 10 && y0 < 0 && y1 > 0);
  // ob robu obsega: v obsegu, še vedno najmanjša velikost
  assert.deepEqual(izreziRokopisa({ ...st, poteze: [crta(-7995, -3998)] }), [[-8000, -4000, -7600, -3700]]);
  // večje črnilo: kot doslej (okvir z robom 20, ena slika)
  const izrezi = izreziRokopisa({ ...st, poteze: [crta(0, 0), crta(1000, 800)] });
  assert.equal(izrezi.length, 1);
  const [vecje] = izrezi;
  assert.ok(vecje[2] - vecje[0] > 1000 && vecje[3] - vecje[1] > 800 && vecje[3] - vecje[1] < 900, JSON.stringify(vecje));
  // zvezek.js naredi sliko za vsak izrez, shramba.js pošlje eno kot image (kot doslej), več kot slike
  const src = readFileSync(new URL("../public/zvezek/zvezek.js", import.meta.url), "utf8");
  assert.ok(src.includes("izreziRokopisa(st).map("), "slikeRokopisa: vsi izrezi");
  assert.ok(!src.includes("izreziRokopisa(st)[0]"), "ne le prvi izrez");
  const shr = readFileSync(new URL("../public/zvezek/shramba.js", import.meta.url), "utf8");
  assert.ok(shr.includes("slike.length > 1 ? { slike } : { image: slike[0] }"));
});

test("tabla iz kosov (PR 6): prepis rokopisa iz vseh kosov (naloziVse), še vedno do NAJVEC_IZREZOV izrezov, ki pokrijejo vse črnilo", async () => {
  const { izreziRokopisa, NAJVEC_IZREZOV, okvirCrnila } = await import("../public/zvezek/poteza.js");
  const { naloziVse } = await import("../public/zvezek/kosi-vse.js");
  const { tablaKosov, okvirVsega } = await import("./zvezek-kosi-pomoc.js");
  const f = tablaKosov();
  const { stran } = await naloziVse(f.st, { kazalo: f.kazalo, nalozen: f.nalozen, preberi: f.preberi });
  const izrezi = izreziRokopisa(stran);
  assert.ok(izrezi.length >= 1 && izrezi.length <= NAJVEC_IZREZOV, `izrezov ${izrezi.length} (klicev AI ni več kot doslej)`);
  const unija = [Math.min(...izrezi.map((b) => b[0])), Math.min(...izrezi.map((b) => b[1])), Math.max(...izrezi.map((b) => b[2])), Math.max(...izrezi.map((b) => b[3]))];
  const vse = okvirVsega(f);
  assert.ok(unija[0] <= vse[0] && unija[1] <= vse[1] && unija[2] >= vse[2] && unija[3] >= vse[3], `${unija} ⊇ ${vse}`);
  assert.deepEqual(okvirCrnila({ ...stran, predmeti: [] }).map(Math.round), okvirCrnila({ format: "neskoncna", ob: stran.ob, poteze: stran.poteze }).map(Math.round));
  // stran v urejevalniku (le naloženi kosi) bi zajela le del table
  const delni = izreziRokopisa(f.st);
  assert.ok(Math.max(...delni.map((b) => b[2])) < vse[2] || Math.max(...delni.map((b) => b[3])) < vse[3]);
  // zvezek.js: prepis pošlje slike kopije z vsemi kosi; z neberljivim kosom se ta različica ne prepiše (ne velja za celo)
  const { readFileSync } = await import("node:fs");
  const src = readFileSync(new URL("../public/zvezek/zvezek.js", import.meta.url), "utf8");
  assert.ok(src.includes("const cela = await kosi.naloziVse(st);") && src.includes("slikeRokopisa(cela.stran)"));
  assert.match(src, /if \(cela\.neberljivih\) \{\s*zavrnjena\.set\(st, razlicica\);\s*return false;/);
});
