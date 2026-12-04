// Ideja 38: matrike in determinante v zvezku. Prepis rokopisa (server/claude.js readCalcInk) pozna zapis matrike,
// izračun v zvezku (public/zvezek/evklid.js izracunaj) iz tega zapisa izračuna determinanto in inverzno matriko.
import test from "node:test";
import assert from "node:assert/strict";

process.env.ANTHROPIC_API_KEY = "sk-test";
process.env.EVKLID_MOCK = "0";
const { readCalcInk, setClient } = await import("../server/claude.js");
const { izracunaj } = await import("../public/zvezek/evklid.js");
test.after(() => setClient(null));

test("readCalcInk: poziv pozna zapis matrike, determinante in inverzne matrike; prepis ostane nespremenjen", async () => {
  const pozivi = [];
  setClient({
    messages: {
      create: async (o) => {
        pozivi.push(o);
        return { content: [{ type: "text", text: "<zapis>det([[1; 2]; [3; 4]])</zapis>" }], usage: { input_tokens: 1, output_tokens: 1 }, model: "m" };
      },
    },
  });
  for (const comma of [true, false]) {
    const r = await readCalcInk({ imageBase64: "AAAA", comma });
    assert.equal(r.text, "det([[1; 2]; [3; 4]])");
  }
  for (const o of pozivi) {
    const besedilo = o.messages[0].content.find((b) => b.type === "text").text;
    assert.match(besedilo, /\[\[a; b\]; \[c; d\]\]/);
    assert.match(besedilo, /det\(\[\[a; b\]; \[c; d\]\]\)/);
    assert.match(besedilo, /inverse\(/);
    assert.match(besedilo, /absolutna vrednost \|…\|/); // navpični črti okoli enega izraza ostaneta absolutna vrednost
  }
});

test("izracunaj: determinanta in inverzna matrika iz zapisa, ki ga vrne prepis", async () => {
  const det = await izracunaj("det([[1; 2]; [3; 4]])");
  assert.equal(det.rez, "= -2");
  assert.match(det.tex, /\\det\\begin\{pmatrix\}1 & 2 \\\\ 3 & 4\\end\{pmatrix\}/);
  assert.equal((await izracunaj("det([[2;0;1];[1;3;2];[1;1;1]])")).rez, "= 0"); // 6+0+1-3-0-4
  assert.equal((await izracunaj("det([[a;b];[c;d]])")).rez, "= ad - bc");
  assert.equal((await izracunaj("det([[1,5; 2]; [3; 4]])")).rez, "= 0"); // decimalna vejica v elementu
  assert.equal((await izracunaj("det([[1.5; 2]; [3; 4]])", { comma: false })).rez, "= 0");
  const inv = await izracunaj("inverse([[1; 2]; [3; 4]])");
  assert.match(inv.rez, /-2 & 1 \\\\ \\frac\{3\}\{2\} & -\\frac\{1\}\{2\}/);
});
