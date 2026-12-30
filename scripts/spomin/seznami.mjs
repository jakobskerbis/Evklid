// Dodatne samodejne strani wikija (kliče jih scripts/wiki.mjs): merila kakovosti, pokritost učnih načrtov, delovni tokovi in
// deli kode z lastniki. Vse iz datotek repozitorija, brez omrežja in brez AI.
import fs from "node:fs";
import path from "node:path";
import { spawnSync } from "node:child_process";
import { celica } from "./format.mjs";

const GH = "https://github.com/jakobskerbis/Evklid";
const beri = (koren, rel) => fs.readFileSync(path.join(koren, rel), "utf8").replace(/\r\n/g, "\n");
const gitDatum = (koren, rel) => spawnSync("git", ["log", "-1", "--format=%cs", "--", rel], { cwd: koren, encoding: "utf8" }).stdout?.trim() || "NEPREVERJENO";
const glava = (naslov, vir, datum) => [`# ${naslov}`, "", `> Samodejno ustvarjeno z \`node scripts/wiki.mjs\` (${datum}); vir: ${vir}. Ne urejaj ročno. Nazaj na [Domov](../Domov.md).`, ""];

// CSV z narekovaji (polje lahko vsebuje vejico, narekovaj "" in novo vrstico).
export function csv(t) {
  const v = [[]];
  let p = "", vN = false;
  for (let i = 0; i < t.length; i++) {
    const c = t[i];
    if (vN) { if (c === '"' && t[i + 1] === '"') { p += '"'; i++; } else if (c === '"') vN = false; else p += c; }
    else if (c === '"') vN = true;
    else if (c === ",") { v.at(-1).push(p); p = ""; }
    else if (c === "\n") { v.at(-1).push(p); p = ""; v.push([]); }
    else p += c;
  }
  if (p || v.at(-1).length) v.at(-1).push(p);
  return v.filter((x) => x.length > 1);
}

export function stranMerila(koren, datum) {
  const vir = "docs/kakovost/register-150.csv";
  const [, ...r] = csv(beri(koren, vir));
  const poStanju = new Map(), poPodrocju = new Map();
  for (const x of r) {
    poStanju.set(x[10], (poStanju.get(x[10]) || 0) + 1);
    if (!poPodrocju.has(x[1])) poPodrocju.set(x[1], []);
    poPodrocju.get(x[1]).push(x);
  }
  const out = glava("Merila kakovosti (150)", `\`${vir}\`, nazadnje spremenjen ${gitDatum(koren, vir)}`, datum);
  out.push(`Meril: **${r.length}** na ${poPodrocju.size} področjih. Stanje po registru: ${[...poStanju].map(([k, n]) => `${k} **${n}**`).join(", ")}.`, "",
    "Stanje pove, kaj je zapisal lastnik merila, **ne** kaj je danes izmerjeno; če je datum registra star, so stanja lahko zastarela.", "Pravila merjenja: [Kakovost](../../kakovost/README.md).", "");
  for (const [p, s] of poPodrocju) {
    out.push(`## ${p}`, "", "| Merilo | Smer | Izhodišče 10. 12. | Cilj | Prednost | Lastnik | Stanje |", "|---|---|---|---|---|---|---|");
    for (const x of s) out.push(`| **${x[0]}** ${celica(x[2])} | ${celica(x[4])} | ${celica(x[5])} | ${celica(x[6])} | ${celica(x[7])} | ${celica(x[8])} | ${celica(x[10])} |`);
    out.push("");
  }
  return out.join("\n");
}

export function stranPokritost(koren, datum) {
  const r = spawnSync(process.execPath, ["scripts/napredek.js", "--json"], { cwd: koren, encoding: "utf8", maxBuffer: 1 << 26 });
  const out = glava("Pokritost učnih načrtov", "`scripts/napredek.js` (teme v `server/vsebina/`, lekcije v `content/lessons/`)", datum);
  if (r.status !== 0) return [...out, `Podatkov ni bilo mogoče izračunati: ${celica(r.stderr.split("\n")[0])}`, ""].join("\n");
  const { lekcije: l } = JSON.parse(r.stdout);
  const odst = (a, b) => (b ? `${Math.floor((1000 * a) / b) / 10} %`.replace(".", ",") : "");
  const v = (ime, x) => `| ${ime} | ${x.teme} | ${x.lekcije} (${odst(x.lekcije, x.teme)}) | ${x.novaRaven} | ${x.vaje} (${odst(x.vaje, x.teme)}) |`;
  out.push(`Lekcij: **${l.skupaj}**. Večje je boljše; cilj za šolo in tekmovanja je 100 %, za fakulteto najprej teme iz vsaj 5 programov ([ADR](../Odlocitve.md)).`, "",
    "| Del | Tem v načrtu | Z lekcijo | Na novi ravni | Z generatorjem vaj |", "|---|---:|---:|---:|---:|",
    v("Osnovna in srednja šola", l.sola), v("Tekmovanja", l.tek), v("Fakulteta", l.faks), v("od tega 1. letnik", l.faks1), "",
    "Da lekcija obstaja, ne pomeni, da jo je pregledal človek: vsebino preverita program in dva pregledovalca AI ([Pregled](../../pregled.md)).", "Po poteh: [Lekcije](lekcije.md).", "");
  return out.join("\n");
}

export function stranTokovi(koren, datum) {
  const mapa = ".github/workflows";
  const out = glava("Delovni tokovi GitHub", `\`${mapa}/\``, datum);
  out.push("Kaj teče samo, kdaj in ali sme pisati v repozitorij. Ure urnika so UTC.", "", "| Tok | Kdaj | Pravica pisanja | Za kaj |", "|---|---|---|---|");
  for (const f of fs.readdirSync(path.join(koren, mapa)).filter((x) => /\.ya?ml$/.test(x)).sort()) {
    const t = beri(koren, `${mapa}/${f}`);
    const na = (t.match(/^(?:on|"on"):([\s\S]*?)^(?=[a-z])/m) || [])[1] || "";
    const kdaj = [...[...na.matchAll(/cron:\s*["']([^"']+)/g)].map((m) => `urnik \`${m[1]}\``), /^\s+pull_request:/m.test(na) && "PR", /^\s+push:/m.test(na) && "push", /^\s+merge_group:/m.test(na) && "vrsta združevanja", /workflow_dispatch/.test(na) && "ročno", /workflow_run/.test(na) && "po drugem toku"].filter(Boolean).join(", ");
    const pise = [...new Set([...t.matchAll(/^\s+([a-z-]+): write\b/gm)].map((m) => m[1]))].join(", ");
    const opis = t.split("\n").filter((v) => /^# /.test(v)).map((v) => v.slice(2)).join(" ").split(/(?<=[.!?)])\s+(?=[A-ZČŠŽ])/)[0];
    out.push(`| [${celica((t.match(/^name:\s*(.+)$/m) || [])[1]?.replace(/^["']|["']$/g, "") || f)}](${GH}/blob/main/${mapa}/${f}) | ${celica(kdaj)} | ${pise || "ne"} | ${celica(opis || "").slice(0, 240)} |`);
  }
  return out.join("\n") + "\n";
}

// Lastniki iz docs/koordinacija.md §3: pot ali vzorec → lastnik.
export function lastniki(koordinacija) {
  const razdelek = koordinacija.split(/^## /m).find((x) => /^3\. /.test(x)) || "";
  const out = [];
  for (const v of razdelek.split("\n")) {
    if (!/^\| .*`/.test(v)) continue;
    const [, kaj, kdo] = v.split(/(?<!\\)\|/).map((s) => s.trim());
    for (const [, p] of kaj.split(" razen ")[0].matchAll(/`([^`]+)`/g)) out.push([p, kdo]);
  }
  return out;
}
const ustreza = (vzorec, pot) => new RegExp(`^${vzorec.replace(/[.+?^${}()|[\]\\]/g, "\\$&").replace(/\*/g, "[^/]*")}$`).test(pot);

export function stranDeli(koren, datum) {
  const lastn = lastniki(beri(koren, "docs/koordinacija.md"));
  const js = (dir) => fs.readdirSync(path.join(koren, dir), { withFileTypes: true, recursive: true }).filter((e) => e.isFile() && /\.(m|c)?js$/.test(e.name)).map((e) => path.posix.join(path.relative(koren, e.parentPath ?? e.path).split(path.sep).join("/"), e.name)).sort();
  const vrstic = (rel) => beri(koren, rel).split("\n").length;
  const opis = (rel) => (beri(koren, rel).split("\n").slice(0, 25).find((v) => /^\s*(\/\/|\/\*|\*)\s*\S{3}/.test(v)) || "").replace(/^\s*(\/\/|\/\*+|\*)\s*/, "");
  const zaDatoteke = (p) => [...new Set(lastn.filter(([v]) => p.some((f) => ustreza(v, f))).map(([, k]) => k))].join("; ");
  const out = glava("Deli kode in lastniki", "mape `server/`, `public/`, lastniki iz [Koordinacije](../../koordinacija.md) §3", datum);
  out.push("Kje je kaj in koga vprašati. Brez lastnika = pravila za skupne datoteke. Vsaka datoteka posebej: [Zemljevid kode](../../zemljevid-kode.md); razlaga: [Zgradba](../Zgradba.md).", "");
  for (const vrh of ["server", "public"]) {
    const vse = js(vrh).filter((f) => !/\/(vendor|knjiznice)\//.test(f));
    const skupine = new Map();
    for (const f of vse) { const d = f.split("/"); const k = d.length > 2 ? `${vrh}/${d[1]}/` : `${vrh}/ (vrh mape)`; if (!skupine.has(k)) skupine.set(k, []); skupine.get(k).push(f); }
    out.push(`## ${vrh}/`, "", "| Del | Datotek | Vrstic | Glavna datoteka | Lastnik |", "|---|---:|---:|---|---|");
    for (const [k, s] of skupine) {
      const glavna = s.find((f) => /\/index\.(m|c)?js$/.test(f)) || s.map((f) => [f, vrstic(f)]).sort((a, b) => b[1] - a[1])[0][0];
      out.push(`| \`${k}\` | ${s.length} | ${s.reduce((a, f) => a + vrstic(f), 0)} | [${path.posix.basename(glavna)}](${GH}/blob/main/${glavna}) ${celica(opis(glavna)).slice(0, 140)} | ${celica(zaDatoteke(s)) || "–"} |`);
    }
    out.push("");
  }
  return out.join("\n");
}

export const dodatneStrani = (koren, datum) => ({ "merila.md": stranMerila(koren, datum), "pokritost.md": stranPokritost(koren, datum), "tokovi.md": stranTokovi(koren, datum), "deli-kode.md": stranDeli(koren, datum) });
