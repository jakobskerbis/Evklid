// Angleške javne strani: kateri odstavki še nimajo prevoda v server/prevodi/en/strani.json.
//   node scripts/prevodi/strani.mjs            izpiše manjkajoče in odvečne ključe
//   node scripts/prevodi/strani.mjs izloci <datoteka>   zapiše manjkajoče kot »št|besedilo«
//   node scripts/prevodi/strani.mjs dodaj <izločeno> <prevedeno>   vpiše prevode (»št|prevod«) v slovar
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { prevediStran } from "../../server/jedro/strani-en.js";
import { aboutPage, reportStatsHtml, whyPage } from "../../server/jedro/vidnost.js";
import { solePage } from "../../server/accounts/sole.js";
import { publishedHtml } from "../../server/accounts/pogoji-stran.js";
import { storeHtml } from "../../server/mobile/trgovina.js";

const koren = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..");
const SLOVAR = path.join(koren, "server/prevodi/en/strani.json");
const beri = (f) => fs.readFileSync(path.join(koren, "public", f), "utf8");

// Števec prijav napak (reportStatsHtml): vse slovnične oblike števila prijav in rešenih.
const STEVCI = [{ total: 0, fixed: 0 }, ...[1, 2, 3, 5].flatMap((total) => [0, 1, 2, 3, 5].map((fixed) => ({ total, fixed })))];

/** Vse različice slovenskih strani, ki jih lahko pošlje strežnik. */
export function razlicice() {
  return {
    "/o-evklidu": [aboutPage(), aboutPage(true)],
    "/zakaj-evklid": [whyPage(), whyPage(undefined, true)],
    "/starsi.html": [beri("starsi.html"), storeHtml(beri("starsi.html"), true)],
    "/garancija.html": [beri("garancija.html"), storeHtml(beri("garancija.html"), true)],
    "/sole": [true, false].flatMap((pilot) => [true, false].map((narocila) => solePage({ pilot, narocila }))),
    "/pogoji.html": [beri("pogoji.html"), publishedHtml(beri("pogoji.html"))],
    "/zasebnost.html": [beri("zasebnost.html")],
  };
}
export function kljuci() {
  const vsi = new Map();
  for (const [pot, strani] of Object.entries(razlicice())) for (const html of strani) prevediStran(html, (k) => void (vsi.has(k) || vsi.set(k, pot)));
  for (const st of STEVCI) prevediStran(reportStatsHtml(st), (k) => void (vsi.has(k) || vsi.set(k, "/zakaj-evklid")));
  return vsi;
}

const beriSlovar = () => {
  try {
    return JSON.parse(fs.readFileSync(SLOVAR, "utf8"));
  } catch (e) {
    if (e.code === "ENOENT") return {};
    throw e;
  }
};

if (process.argv[1] === fileURLToPath(import.meta.url)) {
  const [, , ukaz, a, b] = process.argv;
  const slovar = beriSlovar();
  const vsi = kljuci();
  const manjka = [...vsi.keys()].filter((k) => !(k in slovar));
  if (ukaz === "izloci") fs.writeFileSync(a, manjka.map((k, i) => `${i + 1}|${k}`).join("\n") + "\n");
  if (ukaz === "dodaj") {
    const vrstice = (f) => new Map(fs.readFileSync(f, "utf8").split("\n").filter(Boolean).map((v) => [v.slice(0, v.indexOf("|")), v.slice(v.indexOf("|") + 1)]));
    const izvirno = vrstice(a);
    for (const [n, en] of vrstice(b)) {
      const sl = izvirno.get(n);
      if (!sl) throw new Error(`Neznana vrstica ${n}`);
      const mesta = (s) => (s.match(/⟨\d+⟩|<\/?\d+\/?>/g) || []).sort().join(" ");
      if (mesta(sl) !== mesta(en)) console.error(`Mesta se ne ujemajo (${n}): ${mesta(sl)} | ${mesta(en)}`);
      slovar[sl] = en;
    }
    fs.writeFileSync(SLOVAR, JSON.stringify(Object.fromEntries([...vsi.keys()].filter((k) => k in slovar).map((k) => [k, slovar[k]])), null, 0).replace(/","/g, '",\n"').replace(/^\{/, "{\n").replace(/\}$/, "\n}\n"));
  }
  if (!ukaz) for (const k of manjka) console.log(`${vsi.get(k)}: ${k}`);
  console.log(`Odstavkov ${vsi.size}, brez prevoda ${ukaz === "dodaj" ? [...vsi.keys()].filter((k) => !(k in slovar)).length : manjka.length}, odvečnih ${Object.keys(slovar).filter((k) => !vsi.has(k)).length}`);
  process.exit(0);
}
