// Iskanje v zbirki /3d in v atlasu (pregled 3D 22. 12. 2026, P2-1): celi organi (»srce«), koreni in sopomenke, brez lažnih
// zadetkov sredi besede (»oko« je našel šesterOKOtni jetrni režnjič, »dna« palisaDNAno celico).
import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import { registerHooks } from "node:module";
import { fileURLToPath, pathToFileURL } from "node:url";
import path from "node:path";
import { KLJUCNE, koren, najdi } from "../../public/3d/iskanje.js";
import { PODROCJA } from "../../server/orodja/tri-d.js";
import sl from "../../public/i18n/sl.js";

const D3 = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..", "public", "3d");
// atlas-imena.js uvozi t in currentLang iz /i18n.js (brskalnik); tu zadostuje nadomestek.
const I18N = `data:text/javascript,${encodeURIComponent('export const t = (k) => k; export const currentLang = () => "sl";')}`;
registerHooks({ resolve: (s, c, naprej) => (s === "/i18n.js" ? { url: I18N, shortCircuit: true } : naprej(s, c)) });
const { kazaloAtlasa, isciAtlas, SOPOMENKE, CELOTE } = await import("../../public/3d/atlas-iskanje.js");
const beri = (f) => JSON.parse(fs.readFileSync(path.join(D3, f), "utf8"));
const IMENA = beri("atlas-imena.json");
const strukture = [...beri("atlas-strukture.json"), ...beri("atlas-zenski.json").strukture.map((r) => ({ ...r, zenski: true }))];
const SLOJI = ["koza", "misice", "okostje", "sklepi", "organi", "zile", "zivcevje", "limfni"];
const kazalo = (jezik) => kazaloAtlasa(strukture, IMENA, { jezik, sloji: SLOJI, imeSloja: (id) => sl[`a3.l.${id}`] });
const KAZALO = kazalo("sl");
const prvi = (q, n = 1) => isciAtlas(KAZALO, q).slice(0, n).map((v) => v.prikaz);

const modeli = [];
for (const p of PODROCJA) {
  const f = path.join(D3, "modeli", p, "index.js");
  if (fs.existsSync(f)) for (const m of (await import(pathToFileURL(f).href)).default) modeli.push({ ...m, podrocjeIme: sl[`a3.area.${p}`] });
}
const hub = (q) => najdi(modeli, q).map((m) => m.id);

test("hub: words from the audit find their models, no hits from the middle of a word", () => {
  assert.equal(hub("srce")[0], "organ-srce");
  assert.equal(hub("ledvice")[0], "organ-ledvica");
  assert.equal(hub("sonce")[0], "soncni-sistem");
  assert.equal(hub("valj")[0], "telesa");
  assert.deepEqual(hub("krvna celica").sort(), ["celica-eritrocit", "celica-levkociti", "celica-trombocit"]);
  assert.equal(hub("oko")[0], "organ-oko");
  assert.ok(!hub("oko").includes("organ-jetrni-reznjic"));
  assert.equal(hub("dna")[0], "dnk");
  assert.equal(hub("DNK")[0], "dnk", "the Slovenian abbreviation");
  assert.ok(!hub("dna").includes("celica-palisadna"));
  assert.deepEqual(hub("qwertz"), []);
});

test("hub: the middle of a word counts only when nothing else matches (at least 4 letters)", () => {
  assert.deepEqual(hub("tokotni"), []);
  assert.deepEqual(hub("sterokotni"), ["organ-jetrni-reznjic"]);
  assert.deepEqual(najdi(modeli, "sterokotni", { sredina: false }), []);
  assert.deepEqual(hub("oti"), []);
  assert.equal(koren("sonce"), "sonc");
  assert.equal(koren("oko"), "oko", "a stem keeps at least 3 letters");
});

test("every keyword list belongs to an existing model", () => {
  const ids = new Set([...modeli.map((m) => m.id), "atlas", "mikroskop"]);
  for (const id of Object.keys(KLJUCNE)) assert.ok(ids.has(id), id);
});

test("atlas: whole organs, joints and layers are found, first", () => {
  assert.deepEqual(prvi("srce"), ["Srce"]);
  const srce = isciAtlas(KAZALO, "srce")[0];
  assert.equal(srce.vrsta, "skupina");
  for (const id of ["Left ventricle", "Right atrium", "Coronary sinus"]) assert.ok(srce.ids.includes(id), id);
  assert.deepEqual(prvi("možgani"), ["Možgani"]);
  assert.deepEqual(prvi("koleno"), ["Kolenski sklep"]);
  assert.deepEqual(prvi("kolk"), ["Kolčni sklep"]);
  assert.deepEqual(prvi("komolec"), ["Komolčni sklep"]);
  assert.deepEqual(prvi("medenica"), ["Medenica"]);
  assert.deepEqual(prvi("zrklo"), ["Zrklo"]);
  assert.deepEqual(prvi("oko"), ["Oko"]);
  assert.deepEqual(prvi("maternica"), ["Maternica"], "female organs are found in the male view too");
  assert.equal(isciAtlas(KAZALO, "koža")[0].id, "plast:koza");
});

test("atlas: single structures still come first, also by Latin name", () => {
  assert.deepEqual(prvi("stegnenica", 2).sort(), ["Desna stegnenica", "Leva stegnenica"]);
  assert.deepEqual(prvi("leva stegnenica"), ["Leva stegnenica"]);
  assert.deepEqual(prvi("femur", 2).sort(), ["Desna stegnenica", "Leva stegnenica"]);
  assert.match(prvi("biceps")[0], /^Dvoglava/);
  assert.deepEqual(prvi("želodec"), ["Želodec"]);
  assert.deepEqual(isciAtlas(KAZALO, "s"), [], "one letter is too short");
  assert.deepEqual(isciAtlas(KAZALO, "valj"), []);
  assert.ok(!isciAtlas(KAZALO, "luna").some((v) => /pljuč/i.test(v.prikaz)), "a Slovenian stem does not match English names (Lungs)");
});

test("atlas search works in another interface language (anatomical names, layer names)", () => {
  const de = kazalo("de");
  assert.equal(isciAtlas(de, "heart")[0].prikaz, "Heart");
  assert.equal(isciAtlas(de, "srce")[0].prikaz, "Heart", "the Slovenian name still finds it");
});

test("atlas: »mezenterij« in »oporek« najdeta opornjak tankega črevesa", () => {
  for (const q of ["mezenterij", "oporek", "opornjak tankega črevesa"]) assert.ok(prvi(q, 3).includes("Opornjak tankega črevesa"), `${q}: ${prvi(q, 3)}`);
});

test("atlas: synonyms point to names that exist, every group id is unique and has existing parts", () => {
  const imena = new Set(strukture.flatMap((r) => [r.ime, ...r.pot.map((g) => g.replace(/\.(l|r)$/, ""))]));
  for (const k of Object.keys(SOPOMENKE)) assert.ok(imena.has(k), `SOPOMENKE: ${k}`);
  for (const c of CELOTE) for (const d of c.deli) assert.ok(imena.has(d), `CELOTE ${c.id}: ${d}`);
  const ids = new Set(strukture.map((r) => r.id));
  const skupine = KAZALO.filter((v) => v.ids);
  assert.ok(skupine.length > 100, `${skupine.length} groups`);
  assert.equal(new Set(KAZALO.map((v) => v.id)).size, KAZALO.length);
  for (const v of skupine) assert.ok(v.ids.length > 1 && v.ids.every((x) => ids.has(x)), v.id);
});
