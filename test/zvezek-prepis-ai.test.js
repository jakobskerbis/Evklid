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

test("neskončna tabla, korak 8: slika rokopisa zajame okvir črnila; NAJVEC_IZREZOV = 1 (več izrezov čaka na odločitev j o ceni AI)", async () => {
  const { izreziRokopisa, NAJVEC_IZREZOV, ROKOPIS_PX } = await import("../public/zvezek/poteza.js");
  assert.equal(NAJVEC_IZREZOV, 1);
  assert.equal(ROKOPIS_PX, 1600);
  const crta = (x, y) => ({ o: "pero", b: "modra", d: 0, pts: [[x, y, 0.5], [x + 100, y, 0.5]] });
  const st = { format: "neskoncna", ob: [-8000, -4000, 8000, 4000], poteze: [crta(-3000, -3000), crta(1900, 1000), { ...crta(-7900, 3900), o: "trak" }], predmeti: [] };
  // en izrez: okvir črnila (brez trakov) z robom 20, ne ves obseg
  const [b] = izreziRokopisa(st);
  assert.equal(izreziRokopisa(st).length, 1);
  assert.ok(b[0] < -3000 && b[0] >= -3022 && b[2] > 2000 && b[2] <= 2022 && b[1] >= -3022 && b[3] <= 1022, JSON.stringify(b));
  // do 4 izrezi (le za preizkus funkcije): črnilo 5000 × 4000 v 2 × 2 izreza z merilom vsaj 0,5
  const vec = izreziRokopisa(st, { najvec: 4 });
  assert.ok(vec.length > 1 && vec.length <= 4, JSON.stringify(vec));
  for (const [x0, y0, x1, y1] of vec) assert.ok(ROKOPIS_PX / Math.max(x1 - x0, y1 - y0) >= 0.5, JSON.stringify([x0, y0, x1, y1]));
  // druge strani: vsa stran kot doslej; prazna tabla: obseg
  assert.deepEqual(izreziRokopisa({ format: "a4", poteze: [crta(10, 10)] }), [[0, 0, 800, 1120]]);
  assert.deepEqual(izreziRokopisa({ ...st, poteze: [] }), [st.ob]);
});
