// Samodejne strani iz registra odločitev. Vsebina je odvisna samo od zapisov ADR (brez ure in brez omrežja), zato ponovni
// zagon brez spremembe ne naredi razlike, CI pa lahko svežino preveri bajt za bajtom.
import fs from "node:fs";
import path from "node:path";
import { createHash } from "node:crypto";
import { TEME, STANJA, ZAVEZUJE, NEPREVERJENO, razdelki, datumSl, celica } from "./format.mjs";
import { nadomestitev, manjkajoce, MAPA, lokalne, vse, zapecati } from "./odlocitve.mjs";

const GH = "https://github.com/jakobskerbis/Evklid";
const SKILL = `${GH}/blob/main/.claude/skills/kako-odloca-j/SKILL.md`;
export const UKAZ = "node scripts/spomin.mjs ustvari";

const enovrstica = (s) => celica(String(s || "").replace(/^- /gm, "").replace(/\n+/g, " "));
const seznam = (z, k) => z.meta[k] || [];
const zavezuje = (z) => ZAVEZUJE.includes(z.meta.stanje);
const padajoce = (a, b) => String(b.meta.velja_od).localeCompare(String(a.meta.velja_od)) || b.id.localeCompare(a.id);

function glava(vsi) {
  const odtis = createHash("sha256").update(vsi.map((z) => z.besedilo).join("\0")).digest("hex").slice(0, 10);
  const zadnja = vsi.map((z) => z.meta.spremenjeno || "").sort().at(-1) || "";
  return `> [!info] Samodejna stran, ne urejaj je ročno\n> Vir: ${vsi.length} zapisov v \`${MAPA}/\`, zadnja sprememba zapisa ${zadnja.replace("T", " ").replace("Z", " UTC")}, odtis virov \`${odtis}\`.\n> Skript \`scripts/spomin/dokumenti.mjs\`; znova: \`${UKAZ}\`.`;
}

const pov = (z, od, besedilo = z.id) => `[${besedilo}](${od}${z.id}.md)`;
const povId = (id, od) => `[${id}](${od}${id}.md)`;
const pr = (n) => { const s = String(n).replace("#", ""); return `[#${s}](${GH}/pull/${s})`; };
const pravila = (z) => seznam(z, "pravila").map((b) => `[${b}](${SKILL})`).join(", ");

export function navodila(vsi) {
  const od = "odlocitve/";
  const velja = vsi.filter((z) => zavezuje(z) && z.meta.navodilo);
  const neVelja = vsi.filter((z) => ["NADOMEŠČENO", "PREKLICANO"].includes(z.meta.stanje)).sort((a, b) => b.id.localeCompare(a.id));
  const po = new Map(vsi.map((z) => [z.id, z]));
  const out = [
    "---", "razdelek: Začetek", "opis: Katera navodila j veljajo zdaj in katera so zamenjana", "aliases: [Tvoja veljavna navodila, Veljavna navodila, Navodila j]", "tags: [wiki/zacetek]", "---",
    "# Tvoja veljavna navodila", "", "[Domov](Domov.md) › Začetek", "",
    "> [!summary] Na kratko",
    `> - **${velja.length}** navodil, ki **veljajo zdaj**, po temah, z datumom in povezavo na odločitev (zakaj, kdo je potrdil, dokaz).`,
    "> - Zamenjana navodila so na dnu pod »Ne velja več«; pri vsakem piše, s čim so zamenjana.",
    "> - Kjer odločitev vsebuje tudi **razlago koordinatorja**, je ta napisana ločeno in ni beseda j.",
    "> - Oznake **B…** kažejo na podrobnosti v [Kako odloča j](" + SKILL + ") (§b).", "",
    glava(vsi), "",
    "Kronika vseh odločitev je v [Odločitvah](Odlocitve.md), neznane besede (PR, CI, zlati nabor …) so v [Slovarju](Slovar.md). Repozitorij je",
    "javen, zato tu ni navodil o osebnih stvareh, zneskih porabe in Claudovih omejitvah.", "",
  ];
  for (const t of TEME) {
    const s = velja.filter((z) => z.meta.tema === t).sort(padajoce);
    if (!s.length) continue;
    out.push(`## ${t}`, "", "| Navodilo | Velja od | Odločitev |", "|---|---|---|");
    for (const z of s) {
      const opombe = [z.meta.razlaga && `*Razlaga koordinatorja (ne beseda j):* ${z.meta.razlaga}`, z.meta.stanje !== "VELJAVNO" && `**${z.meta.stanje}**`, z.meta.potrdil === NEPREVERJENO && `**Potrditev: ${NEPREVERJENO}**`].filter(Boolean).join(" ");
      out.push(`| ${celica(z.meta.navodilo)}${opombe ? ` ${celica(opombe)}` : ""} | ${datumSl(z.meta.velja_od)} | ${[pov(z, od), pravila(z)].filter(Boolean).join(", ")} |`);
    }
    out.push("");
  }
  out.push("## Ne velja več", "", "| Prej | Zamenjano z |", "|---|---|");
  for (const z of neVelja) {
    const nasl = seznam(z, "nadomescena_z").map((i) => (po.has(i) ? `${povId(i, od)} ${celica(po.get(i).meta.naslov)} (${datumSl(po.get(i).meta.velja_od)})` : i)).join("; ");
    out.push(`| ${pov(z, od)} ${celica(z.meta.naslov)} (${datumSl(z.meta.velja_od)}) | ${nasl || "preklicano brez naslednice"} |`);
  }
  out.push("", "## Kako se ta stran posodablja", "", "Nit odločitev zapiše z `node scripts/spomin.mjs odlocitev` ([kako](spomin/ZACNI-TUKAJ.md)); ta stran in [Odločitve](Odlocitve.md)", `nastaneta samodejno. CI ne spusti PR, v katerem sta zastareli.`, "",
    "## Glej tudi", "", "- [Koordinacija](../koordinacija.md): lastništvo datotek in kaj sme nit sama", "- [Odločitve](Odlocitve.md): kdaj je bilo kaj odločeno in zakaj", "- [Zavrnjene rešitve](spomin/ZAVRNJENE-RESITVE.md): kaj smo že poskusili ali zavrnili", "- [Pot spremembe](Pot-spremembe.md): kje v poti spremembe pride tvoja kartica");
  return out.join("\n") + "\n";
}

const MESECI = ["januar", "februar", "marec", "april", "maj", "junij", "julij", "avgust", "september", "oktober", "november", "december"];
export function kronika(vsi) {
  const od = "odlocitve/";
  const st = Object.fromEntries(STANJA.map((s) => [s, vsi.filter((z) => z.meta.stanje === s).length]));
  const nepr = vsi.filter((z) => zavezuje(z) && z.meta.potrdil === NEPREVERJENO).length;
  const out = [
    "---", "razdelek: Zgodovina", "opis: Kronika vseh odločitev j o razvoju, najnovejše zgoraj", "aliases: [Odločitve, Kronika odločitev]", "tags: [wiki/zgodovina]", "---",
    "# Odločitve", "", "[Domov](Domov.md) › Zgodovina", "",
    "> [!summary] Na kratko",
    `> - Kronika **${vsi.length}** odločitev, **od najnovejše**. Klik na številko odpre razlog, možnosti, ki niso bile izbrane, dokaz odobritve in PR.`,
    `> - ${STANJA.filter((s) => st[s]).map((s) => `${s}: **${st[s]}**`).join(", ")}. Veljavnih s potrditvijo ${NEPREVERJENO}: **${nepr}** (manjše je boljše, cilj 0).`,
    "> - Samo to, kar velja zdaj: [Tvoja veljavna navodila](Navodila.md). Po področjih in s stanjem izvedbe: [Register](samodejno/register-odlocitev.md).", "",
    glava(vsi), "",
  ];
  let mesec = "";
  for (const z of [...vsi].sort(padajoce)) {
    const m = String(z.meta.velja_od).slice(0, 7);
    if (m !== mesec) { mesec = m; const [l, n] = m.split("-"); out.push("", `## ${n ? `${MESECI[n - 1][0].toUpperCase()}${MESECI[n - 1].slice(1)} ${l}` : "Datum ni znan"}`, "", "| Datum | Odločitev | Stanje |", "|---|---|---|"); }
    const zam = z.meta.stanje === "NADOMEŠČENO" ? seznam(z, "nadomescena_z") : [];
    out.push(`| ${datumSl(z.meta.velja_od)} | ${pov(z, od)} ${celica(z.meta.naslov)} | ${z.meta.stanje}${zam.length ? ` → ${zam.map((i) => povId(i, od)).join(", ")}` : ""} |`);
  }
  out.push("", "## Kako dodam odločitev", "", "`node scripts/spomin.mjs odlocitev \"<naslov>\" …` (vsa polja: ukaz brez argumentov). Osnutek lahko napišeš tudi v Obsidianu iz predloge", "[Odločitev](predloge/Odlocitev.md) v `wiki/zapiski/`; nit ga nato vnese v register.", "", "## Glej tudi", "", "- [Tvoja veljavna navodila](Navodila.md)", "- [Zavrnjene rešitve](spomin/ZAVRNJENE-RESITVE.md)", "- [Zgodovina](Zgodovina.md)");
  return out.join("\n").replace(/\n{3,}/g, "\n\n") + "\n";
}

export function register(vsi) {
  const od = "../odlocitve/";
  const out = ["# Register odločitev po področjih", "", `Povezava odločitev ↔ napaka ↔ PR ↔ izvedba. ${"Odobreno, združeno, objavljeno in preverjeno so štiri različna stanja."} Nazaj na [Domov](../Domov.md).`, "", glava(vsi), ""];
  const po = new Map(vsi.map((z) => [z.id, z]));
  for (const t of TEME) {
    const s = vsi.filter((z) => z.meta.tema === t).sort(padajoce);
    if (!s.length) continue;
    out.push(`## ${t} (${s.length})`, "", "| Odločitev | Stanje | Izvedba | PR in napake | Kje v kodi in dokumentih |", "|---|---|---|---|---|");
    for (const z of s) {
      const dat = seznam(z, "datoteke");
      out.push(`| ${pov(z, od)} ${celica(z.meta.naslov)} | ${z.meta.stanje} | ${z.meta.izvedba} | ${[...seznam(z, "pr").map(pr), ...seznam(z, "issues").map((i) => (/^#?\d+$/.test(i) ? pr(i) : celica(i)))].join(", ")} | ${dat.slice(0, 3).map((d) => `\`${celica(d)}\``).join(", ")}${dat.length > 3 ? ` +${dat.length - 3}` : ""} |`);
    }
    out.push("");
  }
  const caka = vsi.filter((z) => ["PREDLAGANO", "ČAKA NA ODOBRITEV"].includes(z.meta.stanje));
  out.push("## Odprte odločitve", "", caka.length ? caka.map((z) => `- ${pov(z, od)} ${z.meta.naslov} (${z.meta.stanje}, lastnik ${z.meta.lastnik})`).join("\n") : "Nobena ni odprta v registru. Živi seznam, tudi kartice: `ODPRTE-ODLOCITVE.md` na živi veji.", "");
  const zap = vsi.filter((z) => seznam(z, "nadomescena_z").length);
  out.push("## Zaporedja nadomestitev", "", ...zap.map((z) => `- ${pov(z, od)} ${z.meta.naslov} → ${seznam(z, "nadomescena_z").map((i) => `${povId(i, od)} ${po.get(i)?.meta.naslov ?? ""}`).join("; ")}`), "");
  const nepr = vsi.filter((z) => zavezuje(z) && (z.meta.potrdil === NEPREVERJENO || z.meta.izvedba === NEPREVERJENO));
  out.push("## Kaj je treba še preveriti", "", "Veljavne odločitve, pri katerih potrditev ali izvedba nima dokaza:", "", ...nepr.map((z) => `- ${pov(z, od)} ${z.meta.naslov}: ${[z.meta.potrdil === NEPREVERJENO && "potrditev", z.meta.izvedba === NEPREVERJENO && "izvedba"].filter(Boolean).join(" in ")}`), "");
  const pregled = vsi.filter((z) => z.meta.pregled_ob && zavezuje(z)).sort((a, b) => a.meta.pregled_ob.localeCompare(b.meta.pregled_ob));
  out.push("## Kdaj odločitev znova presoditi", "", ...pregled.map((z) => `- ${datumSl(z.meta.pregled_ob)}: ${pov(z, od)} ${z.meta.naslov}`));
  return out.join("\n").replace(/\n{3,}/g, "\n\n").trimEnd() + "\n";
}

export function zavrnjene(vsi) {
  const od = "../odlocitve/";
  const K = "Možnosti, ki niso bile izbrane";
  const out = [
    "---", "razdelek: Projektni spomin", "opis: Kaj smo že poskusili ali zavrnili in zakaj", "aliases: [Zavrnjene rešitve]", "tags: [wiki/spomin]", "---",
    "# Zavrnjene rešitve", "", "[Domov](../Domov.md) › [Projektni spomin](ZACNI-TUKAJ.md)", "",
    "> [!summary] Na kratko", "> - Preden predlagaš novo rešitev, poglej, ali je bila že zavrnjena in zakaj.", "> - Ponovno odpiranje je dovoljeno, če se je spremenil razlog; to v predlogu povej.", "", glava(vsi), "",
  ];
  for (const t of TEME) {
    const s = vsi.filter((z) => z.meta.tema === t).map((z) => [z, razdelki(z.telo).get(K)]).filter(([z, b]) => z.meta.stanje === "ZAVRNJENO" || (b && !/^NEPREVERJENO/.test(b)));
    if (!s.length) continue;
    out.push(`## ${t}`, "");
    for (const [z, b] of s) out.push(`- **${pov(z, od)} ${z.meta.naslov}** (${datumSl(z.meta.velja_od)}, ${z.meta.stanje}): ${enovrstica(z.meta.stanje === "ZAVRNJENO" ? `zavrnjeno: ${razdelki(z.telo).get("Razlog") || ""} ${b || ""}` : b)}`);
    out.push("");
  }
  out.push("## Glej tudi", "", "- [Odločitve](../Odlocitve.md)", "- [Pomembne ugotovitve](POMEMBNE-UGOTOVITVE.md)");
  return out.join("\n") + "\n";
}

export const STRANI = {
  "docs/wiki/Navodila.md": navodila,
  "docs/wiki/Odlocitve.md": kronika,
  "docs/wiki/samodejno/register-odlocitev.md": register,
  "docs/wiki/spomin/ZAVRNJENE-RESITVE.md": zavrnjene,
};

// Nadomestitve, zapisane v novi odločitvi, prenese v stare datoteke (ko nit stare datoteke ob vpisu še ni imela).
export function uskladiNadomestitve(koren) {
  let n = 0;
  const izv = lokalne(koren);
  // Vir je najnovejša znana različica (main, živa veja, moja mapa), ne lokalna kopija: ta je lahko brez popravkov druge niti.
  const vsi = vse(koren, { sveze: false }).odlocitve, nove = [];
  for (const z of vsi) {
    const prej = izv.find((x) => x.id === z.id);
    if (!prej || nadomestitev(prej.meta) === nadomestitev(z.meta) || z.meta.stanje !== "NADOMEŠČENO" || prej.rocno || !(z.meta.nadomescena_z || []).some((x) => izv.some((y) => y.id === x))) continue;
    fs.writeFileSync(path.join(koren, MAPA, `${z.id}.md`), zapecati(z.meta, z.telo));
    nove.push(z);
    n++;
  }
  // Na kar nova različica kaže in še čaka na svoj PR, gre zraven.
  for (const z of manjkajoce(vsi, izv.map((x) => x.id), nove)) fs.writeFileSync(path.join(koren, MAPA, `${z.id}.md`), zapecati(z.meta, z.telo));
  return n;
}

export function izracunaj(koren) {
  const vsi = lokalne(koren);
  return Object.fromEntries(Object.entries(STRANI).map(([p, f]) => [p, f(vsi)]));
}
export function ustvari(koren) {
  let popravljeno = 0;
  for (let n, krog = 0; krog < 20 && (n = uskladiNadomestitve(koren)); krog++) popravljeno += n; // prevzeta odločitev lahko nadomesti še katero
  const izid = [];
  for (const [pot, b] of Object.entries(izracunaj(koren))) {
    const abs = path.join(koren, pot);
    let prej = null;
    try { prej = fs.readFileSync(abs, "utf8").replace(/\r\n/g, "\n"); } catch { /* strani še ni */ }
    const enako = prej === b;
    if (!enako) { fs.mkdirSync(path.dirname(abs), { recursive: true }); fs.writeFileSync(abs, b); }
    izid.push({ pot, enako });
  }
  return { popravljeno, izid };
}
export const zastarele = (koren) => Object.entries(izracunaj(koren)).filter(([p, b]) => { const a = path.join(koren, p); return !fs.existsSync(a) || fs.readFileSync(a, "utf8").replace(/\r\n/g, "\n") !== b; }).map(([p]) => p);
