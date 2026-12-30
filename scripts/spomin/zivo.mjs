// Pregledi na živi veji iz delovnih zapisov niti, čakajočih odločitev, registra napak in GitHuba. Ne kliče AI. Zapiše samo,
// kadar se vsebina spremeni, zato ni praznih commitov; [skip ci] in GITHUB_TOKEN ne sprožita novih zagonov.
import { execFile } from "node:child_process";
import { datumSl, celica, ZAVEZUJE, zdajUtc } from "./format.mjs";
import { VEJA, GLAVNA, beri, ref, git, zapisiNaVejo } from "./ziva-veja.mjs";
import { CAKAJO, MAPA, izVeje, prekrij, pokriva, napakeZapisa, napakeRegistra } from "./odlocitve.mjs";
import { vseNiti, zastarela, ZASTARI_UR } from "./niti.mjs";

const GH = "https://github.com/jakobskerbis/Evklid";
export const SPOMIN = "docs/wiki/spomin";
const kratko = (s, n = 180) => { const t = celica(String(s || "").replace(/^- /gm, "")); return t.length > n ? t.slice(0, n - 1).replace(/\s+\S*$/, "") + " …" : t; };
const seznam = (t) => (t ? t.split(/\n(?=- )/).map((v) => v.replace(/^- /, "").replace(/\s*\n\s*/g, " ").trim()).filter(Boolean) : []);

// GitHub REST: v delovnem toku z žetonom, v niti z `gh`. Brez dostopa vrne null (pregled to pove, ne ugiba).
export async function gh(pot) {
  if (process.env.SPOMIN_BREZ_OMREZJA) return null;
  const zeton = process.env.GITHUB_TOKEN;
  try {
    if (zeton && process.env.GITHUB_ACTIONS) {
      const r = await fetch(`https://api.github.com/repos/jakobskerbis/Evklid/${pot}`, { headers: { authorization: `Bearer ${zeton}`, accept: "application/vnd.github+json" }, signal: AbortSignal.timeout(20000) });
      return r.ok ? await r.json() : null;
    }
    return await new Promise((ok) => execFile("gh", ["api", `repos/jakobskerbis/Evklid/${pot}`], { encoding: "utf8", maxBuffer: 1 << 26, timeout: 30000 }, (e, izpis) => { try { ok(e ? null : JSON.parse(izpis)); } catch { ok(null); } }));
  } catch { return null; }
}

export function odprteNapake(register) {
  if (!register) return null;
  const out = [];
  for (const v of register.split("\n")) {
    if (!/^\| AUDIT-\d/.test(v)) continue;
    const f = v.split(/(?<!\\)\|/).map((s) => s.trim());
    const stanje = f[f.length - 5] || "";
    if (/^P[01]$/.test(f[2]) && !/^(zaključeno|zaprto|zavrnjeno|podvojeno)/i.test(stanje)) out.push({ id: f[1], p: f[2], stanje, kaj: f[4] || f[3] || "" });
  }
  return out;
}

async function podatkiGithuba(odlocitve, niti) {
  const pri = [];
  for (let s = 1; s <= 3; s++) { const x = await gh(`pulls?state=open&per_page=100&page=${s}`); if (!x) return { pri: null, zdruzeni: new Map(), objavljeno: null }; pri.push(...x); if (x.length < 100) break; }
  const odprti = new Set(pri.map((p) => String(p.number)));
  const iskani = new Set([...odlocitve.filter((z) => ["PR ODPRT", "V IZVEDBI"].includes(z.meta.izvedba)).flatMap((z) => z.meta.pr || []), ...niti.flatMap((z) => [].concat(z.meta.pr || []))].map((x) => String(x).replace("#", "")).filter((x) => /^\d+$/.test(x) && !odprti.has(x)));
  const zdruzeni = new Map();
  await Promise.all([...iskani].slice(0, 40).map(async (n) => { const p = await gh(`pulls/${n}`); if (p) zdruzeni.set(n, p.merged_at ? `združen ${datumSl(p.merged_at)}` : p.state === "closed" ? "zaprt brez združitve" : p.state); }));
  // Odprti PR iz zapisov niti: ali je v sporu ali za main in kaj pravi CI. Zapis niti to lahko zamudi.
  const vNitih = new Set(niti.flatMap((z) => [].concat(z.meta.pr || [])).map((x) => String(x).replace("#", "")));
  const stanjePr = new Map(await Promise.all(pri.filter((p) => vNitih.has(String(p.number))).slice(0, 25).map(async (p) => {
    const [x, c] = await Promise.all([gh(`pulls/${p.number}`), gh(`commits/${p.head.sha}/check-runs?per_page=100`)]);
    const runi = c?.check_runs || [];
    const padli = runi.filter((r) => ["failure", "timed_out"].includes(r.conclusion)).length;
    const ci = !c ? "" : !runi.length ? "CI ni tekel" : padli ? `CI rdeč (${padli})` : runi.some((r) => r.status !== "completed") ? "CI teče" : runi.some((r) => r.conclusion === "cancelled") ? "CI preklican" : "CI zelen";
    return [String(p.number), [{ dirty: "**spor z main**", behind: "za main" }[x?.mergeable_state], ci].filter(Boolean).join(", ")];
  })));
  let objavljeno = null;
  if (!process.env.SPOMIN_BREZ_OMREZJA) try { const r = await fetch("https://evklid.app/healthz/stanje", { signal: AbortSignal.timeout(15000) }); if (r.ok) objavljeno = String((await r.json()).razlicica || "").slice(0, 12) || null; } catch { /* iz sej ni dosegljivo */ }
  let neobjavljeno = null;
  if (objavljeno) { const c = await gh(`compare/${objavljeno}...${GLAVNA}`); if (c?.commits) neobjavljeno = c.commits.map((x) => x.commit.message.split("\n")[0]); }
  return { pri, zdruzeni, objavljeno, neobjavljeno, stanjePr };
}

// Seja brez dostopa do GitHuba ali evklid.app ne sme pobrisati podatkov, ki jih je prejšnja seja prebrala (strani bi se sicer
// izmenjevale). Zadnji znani podatki so v datoteki JSON na živi veji.
const PODATKI_GH = `${SPOMIN}/github.json`;
export function dopolniGithub(novo, staro) {
  let s = {};
  try { s = JSON.parse(staro || "{}") || {}; } catch { /* pokvarjena datoteka: začni znova iz svežih podatkov */ }
  if (!Array.isArray(s.pri)) s = {};
  const pri = novo.pri ? novo.pri.map((p) => ({ number: p.number, title: p.title, draft: Boolean(p.draft), head: { ref: p.head?.ref } })) : s.pri ?? null;
  const zemljevid = (n, st) => new Map(novo.pri ? n : Object.entries(st || {}));
  const g = { pri, zdruzeni: zemljevid(novo.zdruzeni, s.zdruzeni), stanjePr: zemljevid(novo.stanjePr || [], s.stanjePr), objavljeno: novo.objavljeno || s.objavljeno || null, neobjavljeno: novo.neobjavljeno || s.neobjavljeno || null };
  return { github: g, json: JSON.stringify({ ...g, zdruzeni: Object.fromEntries(g.zdruzeni), stanjePr: Object.fromEntries(g.stanjePr) }, null, 1) + "\n" };
}

// Niti iz docs/koordinacija.md §2 (»| profil | nit | … |«), da se vidi, katera nima delovnega zapisa.
export function nitiIzKoordinacije(besedilo) {
  const r = (besedilo || "").split(/^## /m).find((x) => /^2\. /.test(x)) || "";
  return r.split("\n").filter((v) => /^\| [AB] \|/.test(v)).map((v) => { const [, profil, nit] = v.split("|").map((s) => s.trim()); return { profil, nit }; });
}

export function strani({ koordinacija = "", niti, main, cakajo, register, github, mainCommit, prejsnje = {}, zdaj = Date.now() }) {
  const vse = prekrij(main, cakajo);
  const naMain = new Set(main.map((z) => z.id));
  const adr = (id) => (naMain.has(id) ? `[${id}](${GH}/blob/main/${MAPA}/${id}.md)` : `[${id}](cakajo/${id}.md)`);
  const nit = (z) => `[${celica(z.meta.nit)}](niti/${z.pot.split("/").pop()})`;
  const dejavne = niti.sort((a, b) => String(b.meta.posodobljeno).localeCompare(String(a.meta.posodobljeno)));
  const stare = dejavne.filter((z) => zastarela(z, zdaj));
  const caka = dejavne.flatMap((z) => seznam(z.razdelki.get("Čaka j")).map((t) => [z, t]));
  const blokade = dejavne.flatMap((z) => seznam(z.razdelki.get("Blokade")).map((t) => [z, t]));
  const predlogi = vse.filter((z) => ["PREDLAGANO", "ČAKA NA ODOBRITEV"].includes(z.meta.stanje));
  const p01 = odprteNapake(register);
  const zadnje = vse.filter((z) => ZAVEZUJE.includes(z.meta.stanje)).sort((a, b) => String(b.meta.spremenjeno).localeCompare(String(a.meta.spremenjeno)) || b.id.localeCompare(a.id)).slice(0, 10);
  const glava = (naslov, opis) => [`# ${naslov}`, "", `> [!info] Samodejna stran, ne urejaj je ročno`, `> ${opis} Skript \`scripts/spomin/zivo.mjs\` (\`node scripts/spomin.mjs osvezi\`), \`main\` na \`${mainCommit}\`. Vsebina nazadnje spremenjena: __CAS__.`, ""];
  const objava = github.objavljeno ? `na evklid.app teče \`${github.objavljeno}\`` : "različice na evklid.app ob zadnji osvežitvi ni bilo mogoče prebrati";
  const S = {};
  S["TRENUTNO-STANJE.md"] = [
    ...glava("Trenutno stanje", "Kdo kaj dela, kaj čaka j in kaj ustavlja delo."),
    `- **Niti z zapisom:** ${dejavne.length}, od tega zastarelih (dejavna, zapis starejši od ${ZASTARI_UR} ur): ${stare.length} (manjše je boljše, cilj 0).`,
    `- **Čaka j:** ${caka.length + predlogi.length}. **Blokade:** ${blokade.length}. **Odprte napake P0/P1:** ${p01 ? `${p01.filter((x) => x.p === "P0").length} / ${p01.filter((x) => x.p === "P1").length} (manjše je boljše, cilj 0)` : "registra ni bilo mogoče prebrati"}.`,
    `- **Objava:** ${objava}. **Odprtih PR:** ${github.pri ? github.pri.length : "ni bilo mogoče prebrati"}.`, "",
    ...(github.neobjavljeno?.length ? ["## Združeno, a še ne objavljeno", "", ...github.neobjavljeno.slice(-40).reverse().map((n) => `- ${kratko(n, 160)}`), ""] : []),
    "## Niti", "", "| Nit | Stanje | Zdaj | Naslednji korak | Zapis |", "|---|---|---|---|---|",
    ...dejavne.map((z) => `| ${nit(z)} | ${z.meta.stanje}${zastarela(z, zdaj) ? " ⚠️ zastarel zapis" : ""} | ${kratko(z.razdelki.get("Zdaj"))} | ${kratko(z.razdelki.get("Naslednji korak"))} | ${String(z.meta.posodobljeno).replace("T", " ")} |`), "",
    "## Zadnje odločitve", "", ...zadnje.map((z) => `- ${datumSl(z.meta.velja_od)} ${adr(z.id)} ${z.meta.naslov}`), "",
    "Podrobno: [aktivne naloge](AKTIVNE-NALOGE.md), [blokade](BLOKADE.md), [odprte odločitve](ODPRTE-ODLOCITVE.md), [opozorila](OPOZORILA.md); " + `[veljavna navodila](${GH}/blob/main/docs/wiki/Navodila.md), [začni tukaj](${GH}/blob/main/${SPOMIN}/ZACNI-TUKAJ.md).`,
  ];
  S["AKTIVNE-NALOGE.md"] = [...glava("Aktivne naloge", "Vsaka naloga ima lastnika, stanje in naslednji korak."), ...dejavne.flatMap((z) => [
    `## ${z.meta.nit}`, "", `- **Stanje:** ${z.meta.stanje}; **profil:** ${z.meta.profil || "NEPREVERJENO"}; **področje:** ${z.meta.podrocje || "NEPREVERJENO"}; ${nit(z)}`,
    `- **Naročilo:** ${kratko(z.razdelki.get("Naročilo"), 260) || "NEPREVERJENO"}`, `- **Naslednji korak:** ${kratko(z.razdelki.get("Naslednji korak"), 400) || "**manjka**"}`,
    `- **Veja:** \`${z.meta.veja || "?"}\` na \`${z.meta.commit || "?"}\`${[].concat(z.meta.pr || []).length ? `; **PR:** ${[].concat(z.meta.pr).map((n) => { const s = String(n).replace("#", ""); const st = github.zdruzeni.get(s) || (github.pri?.some((p) => String(p.number) === s) ? ["odprt", github.stanjePr?.get(s)].filter(Boolean).join(", ") : ""); return `[#${s}](${GH}/pull/${s})${st ? ` (${st})` : ""}`; }).join(", ")}` : ""}`,
    ...(z.razdelki.get("Neizvedeno in znane napake") ? [`- **Neizvedeno in znane napake:** ${kratko(z.razdelki.get("Neizvedeno in znane napake"), 400)}`] : []), "",
  ]),
    "## Odprti PR", "", "Nedokončane spremembe na GitHubu, tudi iz niti brez delovnega zapisa.", "",
    ...(github.pri ? github.pri.map((p) => `- [#${p.number}](${GH}/pull/${p.number})${p.draft ? " (osnutek)" : ""} ${kratko(p.title, 140)} · veja \`${celica(p.head?.ref)}\``) : ["Ni jih bilo mogoče prebrati."]),
  ];
  S["BLOKADE.md"] = [...glava("Blokade", "Kaj ustavlja delo in napake P0/P1, ki ustavijo pilot."), "## Niti", "", ...(blokade.length ? blokade.map(([z, t]) => `- ${nit(z)}: ${t}`) : ["Nobena nit ni zapisala blokade."]), "", "## Odprte napake P0 in P1", "", ...(p01 ? (p01.length ? p01.map((x) => `- **${x.id}** (${x.p}, ${x.stanje}): ${kratko(x.kaj, 200)}`) : ["Ni jih."]) : ["Registra ni bilo mogoče prebrati."]), "", `Vir: [register](${GH}/blob/review/chatgpt-audit/docs/revizija/register.md).`];
  S["ODPRTE-ODLOCITVE.md"] = [...glava("Odprte odločitve", "Kaj čaka na j: kartice iz zapisov niti in predlogi v registru."), "## Iz delovnih zapisov", "", ...(caka.length ? caka.map(([z, t]) => `- ${nit(z)}: ${t}`) : ["Nobena nit ni zapisala, da čaka j."]), "", "## Predlogi v registru (niso odobreni)", "", ...(predlogi.length ? predlogi.map((z) => `- ${adr(z.id)} ${z.meta.naslov} (${z.meta.stanje}, lastnik ${z.meta.lastnik})`) : ["Ni jih."])];

  const op = [];
  for (const z of stare) op.push(`${nit(z)}: zapis je star več kot ${ZASTARI_UR} ur (${String(z.meta.posodobljeno).replace("T", " ")})`);
  for (const z of dejavne) { if (!z.razdelki.get("Naslednji korak")) op.push(`${nit(z)}: ni naslednjega koraka`); if (z.meta.rok && z.meta.rok < new Date(zdaj).toISOString().slice(0, 10)) op.push(`${nit(z)}: rok ${z.meta.rok} je potekel`); }
  for (const { profil, nit: ime } of nitiIzKoordinacije(koordinacija)) if (!niti.some((z) => z.meta.nit === ime)) op.push(`${ime} (profil ${profil}, docs/koordinacija.md §2): ni delovnega zapisa`);
  for (const [n, st] of github.stanjePr || []) if (/spor|rdeč|ni tekel/.test(st)) op.push(`PR [#${n}](${GH}/pull/${n}): ${st}`);
  for (const z of vse) {
    for (const n of z.meta.pr || []) { const st = github.zdruzeni.get(String(n).replace("#", "")); if (st && z.meta.izvedba === "PR ODPRT") op.push(`${adr(z.id)}: PR #${String(n).replace("#", "")} je ${st}, izvedba pa »${z.meta.izvedba}«`); }
    if (z.meta.stanje === "ODOBRENO" && z.meta.izvedba === "NI ZAČETO" && zdaj - Date.parse(z.meta.velja_od) > 14 * 864e5) op.push(`${adr(z.id)}: odobreno pred več kot 14 dnevi, izvedba ni začeta`);
  }
  for (const z of cakajo) { const m = main.find((x) => x.id === z.id); if (m && String(m.meta.spremenjeno) > String(z.meta.spremenjeno) && !pokriva(m, z)) op.push(`${z.id}: na main manjkajo podatki iz čakajočega zapisa; v naslednjem PR poženi \`node scripts/spomin.mjs prevzemi ${z.id}\``); }
  for (const z of cakajo) if (zdaj - Date.parse(z.meta.spremenjeno) > 7 * 864e5) op.push(`${adr(z.id)}: že več kot 7 dni čaka na PR v main`);
  for (const n of [...cakajo.flatMap(napakeZapisa), ...napakeRegistra(vse)]) op.push(`register: ${n}`);
  S["OPOZORILA.md"] = [...glava("Opozorila", "Kar je skript našel sam. Odpravi jih lastnik niti ali koordinator."), ...(op.length ? op.map((x) => `- ${x}`) : ["Ni opozoril."])];

  const out = {};
  const cas = zdajUtc(new Date(zdaj)).replace("T", " ").replace("Z", " UTC");
  // Primerjaj brez časa in brez commita na main: sama sprememba teh dveh ni nova vsebina.
  const jedro = (t) => String(t || "").replace(/`main` na `[^`]*`/, "").replace(/nazadnje spremenjena: [^\n]*/, "");
  for (const [ime, v] of Object.entries(S)) { const b = v.join("\n").replace(/\n{3,}/g, "\n\n").trimEnd() + "\n"; out[`${SPOMIN}/${ime}`] = jedro(prejsnje[`${SPOMIN}/${ime}`]) === jedro(b) ? prejsnje[`${SPOMIN}/${ime}`] : b.replace("__CAS__", cas); }
  return out;
}

export async function osvezi(koren) {
  const { prevzemi } = await import("./ziva-veja.mjs");
  for (const v of [GLAVNA, VEJA]) { const f = prevzemi(koren, v); if (!f.ok) throw new Error(`veje ${v} ni mogoče prebrati: ${f.napaka}`); }
  const main = izVeje(koren, ref(GLAVNA), MAPA, "main");
  const prebrano = await podatkiGithuba(prekrij(main, izVeje(koren, ref(VEJA), CAKAJO, "")), vseNiti(koren));
  return zapisiNaVejo(koren, (konica) => {
    const spremembe = new Map();
    const po = new Map(main.map((z) => [z.id, z]));
    let cakajo = izVeje(koren, konica, CAKAJO, "čaka na PR");
    // Iz čakalnice se umakne samo zapis, katerega vsebina je v celoti že na main (pokriva): številka in čas nista dokaz.
    const koncani = cakajo.filter((z) => pokriva(po.get(z.id), z));
    for (const z of koncani) spremembe.set(z.pot, null);
    cakajo = cakajo.filter((z) => !koncani.includes(z));
    const prejsnje = Object.fromEntries(["TRENUTNO-STANJE", "AKTIVNE-NALOGE", "BLOKADE", "ODPRTE-ODLOCITVE", "OPOZORILA"].map((i) => [`${SPOMIN}/${i}.md`, beri(koren, konica, `${SPOMIN}/${i}.md`)]));
    const { github, json } = dopolniGithub(prebrano, beri(koren, konica, PODATKI_GH));
    if (!process.env.SPOMIN_BREZ_OMREZJA && json !== beri(koren, konica, PODATKI_GH)) spremembe.set(PODATKI_GH, json);
    const s = strani({ koordinacija: beri(koren, ref(GLAVNA), "docs/koordinacija.md"), niti: vseNiti(koren, konica), main, cakajo, register: beri(koren, konica, "docs/revizija/register.md"), github, mainCommit: git(koren, ["rev-parse", "--short=10", ref(GLAVNA)]).trim(), prejsnje });
    for (const [p, b] of Object.entries(s)) if (b !== prejsnje[p]) spremembe.set(p, b);
    return { spremembe, rezultat: { strani: [...spremembe.keys()] } };
  }, () => "Spomin: osveženi pregledi");
}

