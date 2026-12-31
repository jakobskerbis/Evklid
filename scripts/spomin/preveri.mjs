// Preverjanje projektnega spomina. NAPAKE so strojno dokazljive in ustavijo CI; SUMI so vsebinski namigi za človeka ali
// nit in nikoli ne ustavijo dela druge niti (izbrisan dokument, zastarel seznam …).
import fs from "node:fs";
import path from "node:path";
import { ZAVEZUJE, tajno } from "./format.mjs";
import { spawnSync } from "node:child_process";
import { MAPA, lokalne, izVeje, napakeZapisa, napakeRegistra } from "./odlocitve.mjs";
import { zastarele, UKAZ } from "./dokumenti.mjs";

const beri = (k, p) => { try { return fs.readFileSync(path.join(k, p), "utf8").replace(/\r\n/g, "\n"); } catch { return null; } };
export function datoteke(koren, mapa, ujema) {
  const abs = path.join(koren, mapa);
  if (!fs.existsSync(abs)) return [];
  return fs.readdirSync(abs, { withFileTypes: true }).flatMap((e) => {
    const rel = path.posix.join(mapa, e.name);
    if (e.name.startsWith(".") || e.name === "node_modules" || rel === "docs/wiki/zapiski") return [];
    return e.isDirectory() ? datoteke(koren, rel, ujema) : ujema.test(e.name) ? [rel] : [];
  });
}
const brezKode = (b) => b.replace(/```[\s\S]*?```/g, "").replace(/`[^`\n]*`/g, "");

export function slabePovezave(koren, poti) {
  const n = [];
  for (const p of poti) for (const [, c] of brezKode(beri(koren, p) || "").matchAll(/\]\(<?([^)\s>]+)>?(?:\s+"[^"]*")?\)/g)) {
    if (/^([a-z][a-z+.-]*:|#|\/)/i.test(c)) continue;
    let cilj;
    try { cilj = decodeURIComponent(c.split("#")[0]); } catch { n.push(`${p}: neberljiva povezava ${c}`); continue; }
    if (cilj && !fs.existsSync(path.resolve(koren, path.dirname(p), cilj))) n.push(`${p}: povezava na neobstoječo datoteko ${c}`);
  }
  return n;
}

// Ukazi v dokumentih, ki kličejo datoteko, ki je ni (ukaz se ne požene: nekateri stanejo ali pišejo).
export function slabiUkazi(koren, poti) {
  const n = new Set();
  for (const p of poti) for (const [, s] of (beri(koren, p) || "").matchAll(/\bnode (?:--[\w=-]+ )*((?:scripts|test|server|sim)\/[\w./-]+\.(?:mjs|cjs|js))\b/g)) if (!fs.existsSync(path.join(koren, s))) n.add(`${p}: ukaz kliče neobstoječo datoteko ${s}`);
  const paket = JSON.parse(beri(koren, "package.json") || "{}").scripts || {};
  for (const p of poti) for (const [, s] of (beri(koren, p) || "").matchAll(/`npm run ([\w:-]+)/g)) if (!paket[s]) n.add(`${p}: »npm run ${s}« ni v package.json`);
  return [...n];
}

// Številke v dokumentih, ki imajo vir v kodi. Nova številka: dodaj vrstico (dokument, vzorec, prava vrednost).
export function slabeStevilke(koren) {
  const plani = beri(koren, "test/placila/stopnje-cene.test.js") || "";
  const prag = plani.match(/minMargin: (0\.\d+)/)?.[1]; const pragSl = prag && String(+(prag * 100).toFixed(1)).replace(".", ",");
  const jeziki = (beri(koren, "public/i18n/languages.js") || "").match(/LIVE_UI_LANGUAGES\s*=\s*\[([^\]]+)\]/)?.[1].split(",").filter((x) => x.trim()).length;
  const pravila = [
    pragSl && ["docs/marza-in-sp.md", /vsaj \*\*(\d+,\d) %\*\* za vsak paket/, pragSl],
    jeziki && ["docs/wiki/Zgradba.md", /samo v (\d+) živih jezikih/, String(jeziki)],
  ].filter(Boolean);
  return pravila.flatMap(([p, re, prava]) => { const m = (beri(koren, p) || "").match(re); return m && m[1] !== prava ? [`${p}: piše ${m[1]}, v kodi je ${prava}`] : []; });
}

// Nobena odločitev z main ne sme izginiti ali se vrniti na starejšo različico (npr. `git checkout --ours` pri sporu).
// Osnova je v GitHub Actions prvi starš združitvenega commita, drugje skupni prednik z main (veja sme zaostajati za main).
export function glede(koren, osnova) {
  const git = (...a) => { const r = spawnSync("git", a, { cwd: koren, encoding: "utf8" }); return r.status === 0 ? r.stdout.trim() : null; };
  const o = git("rev-parse", "--verify", "-q", `${osnova || (process.env.GITHUB_ACTIONS ? "HEAD^1" : git("merge-base", "HEAD", "refs/remotes/origin/main") || "ni")}^{commit}`);
  if (!o) return { znana: false, napake: [] };
  const tu = new Map(lokalne(koren).map((z) => [z.id, z]));
  return { znana: true, napake: izVeje(koren, o, MAPA, "main").flatMap((m) => {
    const z = tu.get(m.id), popravek = `(node scripts/spomin.mjs prevzemi ${m.id})`;
    if (!z) return [`${m.pot}: odločitve z main v tej veji ni; stara odločitev se nikoli ne izbriše ${popravek}`];
    return z.besedilo.trim() !== m.besedilo.trim() && String(z.meta.spremenjeno) <= String(m.meta.spremenjeno) ? [`${m.pot}: različica v tej veji ni novejša od tiste na main ${popravek}`] : [];
  }) };
}

export async function preveri(koren) {
  const adr = lokalne(koren);
  const napake = [...adr.flatMap(napakeZapisa), ...napakeRegistra(adr), ...glede(koren).napake];
  for (const p of zastarele(koren)) napake.push(`${p} ni usklajen z registrom: poženi ${UKAZ}`);
  const wiki = datoteke(koren, "docs/wiki", /\.md$/);
  const rocne = wiki.filter((p) => !/^docs\/wiki\/samodejno\/(?!register)/.test(p));
  napake.push(...slabePovezave(koren, rocne));
  const spomin = wiki.filter((p) => p.startsWith("docs/wiki/spomin/"));
  for (const p of spomin) for (const t of tajno(beri(koren, p))) napake.push(`${p}: vsebuje ${t} (repozitorij je javen)`);

  const drugi = [...datoteke(koren, "docs", /\.md$/).filter((p) => !p.startsWith("docs/wiki/")), "CLAUDE.md", "README.md", ...datoteke(koren, ".claude/skills", /\.md$/)];
  const sumi = [...slabePovezave(koren, drugi), ...slabiUkazi(koren, [...drugi, ...wiki]), ...slabeStevilke(koren)];
  const danes = new Date().toISOString().slice(0, 10);
  for (const z of adr) {
    for (const d of z.meta.datoteke || []) if (!/[*]/.test(d) && !/^(\/mnt|https?:)/.test(d) && !fs.existsSync(path.join(koren, d))) sumi.push(`${z.id}: datoteke ${d} ni več`);
    if (ZAVEZUJE.includes(z.meta.stanje) && z.meta.pregled_ob && z.meta.pregled_ob < danes) sumi.push(`${z.id}: rok za ponovno presojo je potekel ${z.meta.pregled_ob}`);
  }
  try {
    const { vseStrani } = await import("../wiki.mjs");
    const brezDatuma = (t) => t.replace(/\(\d{4}-\d{2}-\d{2}(, izhodiščni commit \w+)?\)/, "");
    for (const [ime, b] of Object.entries(vseStrani("2000-01-01"))) if (brezDatuma(beri(koren, `docs/wiki/samodejno/${ime}`) || "") !== brezDatuma(b)) sumi.push(`docs/wiki/samodejno/${ime} je zastarel: node scripts/wiki.mjs`);
  } catch (e) { sumi.push(`samodejnih seznamov ni mogoče primerjati: ${e.message}`); }
  return { odlocitev: adr.length, napake: [...new Set(napake)], sumi: [...new Set(sumi)] };
}
