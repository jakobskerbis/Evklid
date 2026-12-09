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
