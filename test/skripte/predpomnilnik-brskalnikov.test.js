// Namestitev brskalnikov v CI (30. 12. 2026): paketi iz predpomnilnika, ki ga main pripravi za vse PR-je. Če se ključ ali
// različica v obeh delovnih tokovih razideta, bi vsak posel spet prenašal pakete z ogledala (zastoji po 13 min).
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";

const beri = (p) => fs.readFileSync(new URL(`../../${p}`, import.meta.url), "utf8");
const testi = beri(".github/workflows/testi.yml");
const priprava = beri(".github/workflows/predpomnilnik-brskalnikov.yml");
const razlicica = (s) => /PLAYWRIGHT_VERSION: "([\d.]+)"/.exec(s)[1];

test("predpomnilnik brskalnikov: ista različica in isti ključ v testi.yml in v pripravi na main", () => {
  assert.equal(razlicica(testi), razlicica(priprava));
  // ${{ … }} in $SPREMENLJIVKA zapisana enotno
  const enotno = (k) => k.replace(/\$\{\{ env\.PLAYWRIGHT_VERSION \}\}|\$PLAYWRIGHT_VERSION/g, "V").replace(/\$\{\{ steps\.slika\.outputs\.v \}\}/g, "SLIKA").replace("${ImageOS:-ubuntu}-${ImageVersion:-brez}", "SLIKA");
  const kljuci = [...testi.matchAll(/ key: (apt2-.*)$/gm)].map((m) => enotno(m[1]));
  assert.equal(kljuci.length, 2, "testi in preveri");
  assert.match(testi, /echo "v=\$\{ImageOS:-ubuntu\}-\$\{ImageVersion:-brez\}"/);
  const predloga = enotno(/kljuc=(apt2-[^"]*)"/.exec(priprava)[1]);
  const kombinacije = /brskalniki: \[(.*)\]/.exec(priprava)[1].split(", ");
  assert.deepEqual(kombinacije.map((b) => predloga.replace("${{ matrix.brskalniki }}", b)).sort(), kljuci.sort());
  for (const b of kombinacije) assert.ok(testi.includes(`namesti-brskalnike.sh ${b.replace("-", " ")}\n`), b);
  assert.doesNotMatch(testi, /run:.*--with-deps/, "--with-deps nadgradi tudi pakete, ki jih slika že ima");
  // ročna meritev zmogljivosti bere isti predpomnilnik
  const meritev = beri(".github/workflows/meritev-zmogljivosti.yml");
  assert.equal(razlicica(meritev), razlicica(testi));
  assert.ok(kljuci.includes(enotno(/ key: (apt2-.*)$/m.exec(meritev)[1])));
});
