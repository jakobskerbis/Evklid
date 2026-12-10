#!/usr/bin/env node
// Graf uvozov iz sintaktičnega drevesa (acorn), ne iz regularnih izrazov (MOVE-001, ARCH-002; zunanja recenzija 9e95602).
// Za vsak modul ES v server/, public/, scripts/ in test/ zbere statične uvoze, ponovne izvoze (export … from), dinamične
// uvoze z nizom (import("./x.js")) in izvoze. Iz tega:
//   - nerazrešeni uvozi (pot ne kaže na datoteko) in uvožena imena, ki jih ciljni modul ne izvaža (tudi prek export *);
//   - krožni statični uvozi med moduli (močno povezane komponente, Tarjan) in ločeno krogi med mapami;
//   - povezave med področnimi mapami (server/accounts → server/pilot …).
// Uporaba: test/skripte/odvisnosti.test.js (varovalo z dovoljenji v test/skripte/odvisnosti-meje.json) in meritve:
//   node scripts/preverjanje/graf-uvozov.mjs            povzetek (števila, cikli, krožne mape)
//   node scripts/preverjanje/graf-uvozov.mjs --json     vse v JSON
import fs from "node:fs";
import path from "node:path";
import { execFileSync } from "node:child_process";
import { fileURLToPath } from "node:url";
import * as acorn from "acorn";

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..", "..");
const P = path.posix;
export const KORENI = ["server", "public", "scripts", "test"];
const KODA = /\.(m?js)$/;
// Knjižnice tretjih oseb in vnaprej zgrajene datoteke.
const TUJE = /(?:^|\/)(?:node_modules|vendor|lib)\/|(?:\.min\.js$)/;
// Poti, ki jih ni v gitu, ker jih ustvari ali postreže strežnik (kot v test/skripte/struktura-uvozi.test.js).
export const NAVIDEZNE = /^(node_modules|data)\/|^public\/(vendor\/|lene-odvisnosti\.js$|i18n\/zasloni-sl\.js$|3d\/modeli\/seznam\.json$)/;

function gitDatoteke(root) {
  return execFileSync("git", ["ls-files", "-z"], { cwd: root, encoding: "utf8", maxBuffer: 64 << 20 })
    .split("\0")
    .filter(Boolean);
}

function imenaVzorca(p, out) {
  if (!p) return;
  if (p.type === "Identifier") out.push(p.name);
  else if (p.type === "ObjectPattern") for (const q of p.properties) imenaVzorca(q.value ?? q.argument, out);
  else if (p.type === "ArrayPattern") for (const e of p.elements) imenaVzorca(e, out);
  else if (p.type === "AssignmentPattern") imenaVzorca(p.left, out);
  else if (p.type === "RestElement") imenaVzorca(p.argument, out);
}
const ime = (n) => n.name ?? n.value;

/** Razčleni en modul: { uvozi: [{ spec, vrstica, dinamicen, imena, privzeto }], izvozi: Set, zvezde: [spec], napaka }. */
export function razcleni(src) {
  let ast;
  try {
    ast = acorn.parse(src, { ecmaVersion: "latest", sourceType: "module", locations: true, allowHashBang: true, allowAwaitOutsideFunction: true });
  } catch (e) {
    return { uvozi: [], izvozi: new Set(), zvezde: [], napaka: e.message };
  }
  const uvozi = [];
  const izvozi = new Set();
  const zvezde = [];
  for (const s of ast.body) {
    const vrstica = s.loc.start.line;
    if (s.type === "ImportDeclaration")
      uvozi.push({ spec: s.source.value, vrstica, dinamicen: false, imena: s.specifiers.filter((x) => x.type === "ImportSpecifier").map((x) => ime(x.imported)), privzeto: s.specifiers.some((x) => x.type === "ImportDefaultSpecifier") });
    else if (s.type === "ExportNamedDeclaration") {
      const d = s.declaration;
      if (d?.id) izvozi.add(d.id.name);
      if (d?.declarations) for (const v of d.declarations) {
        const o = [];
        imenaVzorca(v.id, o);
        o.forEach((x) => izvozi.add(x));
      }
      for (const sp of s.specifiers || []) izvozi.add(ime(sp.exported));
      if (s.source) uvozi.push({ spec: s.source.value, vrstica, dinamicen: false, imena: s.specifiers.map((x) => ime(x.local)), privzeto: false });
    } else if (s.type === "ExportDefaultDeclaration") izvozi.add("default");
    else if (s.type === "ExportAllDeclaration") {
      if (s.exported) izvozi.add(ime(s.exported));
      else zvezde.push(s.source.value);
      uvozi.push({ spec: s.source.value, vrstica, dinamicen: false, imena: [], privzeto: false });
    }
  }
  // Dinamični uvozi kjerkoli v drevesu.
  const obisci = (n) => {
    if (!n || typeof n.type !== "string") return;
    if (n.type === "ImportExpression") {
      if (n.source.type === "Literal" && typeof n.source.value === "string") uvozi.push({ spec: n.source.value, vrstica: n.loc.start.line, dinamicen: true, imena: [], privzeto: false });
      else if (n.source.type === "TemplateLiteral" && n.source.expressions.length === 0) uvozi.push({ spec: n.source.quasis[0].value.cooked, vrstica: n.loc.start.line, dinamicen: true, imena: [], privzeto: false });
    }
    for (const k in n) {
      if (k === "loc") continue;
      const v = n[k];
      if (Array.isArray(v)) for (const x of v) x && typeof x.type === "string" && obisci(x);
      else if (v && typeof v.type === "string") obisci(v);
    }
  };
  obisci(ast);
  return { uvozi, izvozi, zvezde, napaka: null };
}

/**
 * Zgradi graf vseh modulov ES pod KORENI. Vrne { moduli: Map(pot → { uvozi (z .cilj), izvozi, zvezde, napaka }), obstaja }.
 * CommonJS (.cjs) ni del grafa; datoteke .js brez import/export (klasični skripti v public/) se razčlenijo kot moduli,
 * da je uvoz imena iz datoteke brez izvozov napaka.
 */
export function zgradiGraf(root = ROOT, { koreni = KORENI } = {}) {
  const datoteke = gitDatoteke(root);
  const obstaja = new Set(datoteke);
  const moduli = new Map();
  for (const f of datoteke) {
    if (!KODA.test(f) || TUJE.test(f) || !koreni.some((k) => f.startsWith(`${k}/`))) continue;
    if (!fs.existsSync(path.join(root, f))) continue; // izbrisana lokalno, še ne z git rm
    const m = razcleni(fs.readFileSync(path.join(root, f), "utf8"));
    for (const u of m.uvozi) {
      if (!u.spec.startsWith(".")) continue; // paket (node:…, express …)
      u.cilj = P.normalize(P.join(P.dirname(f), u.spec.replace(/[?#].*$/, "")));
    }
    moduli.set(f, m);
  }
  return { moduli, obstaja };
}

// Videno velja za eno pot (ne za sosednje veje): romb export * (a → b, c → d) prešteje d po obeh vejah; krog samih
// export * ne doda ničesar novega.
function vsiIzvozi(moduli, f, videno = new Set()) {
  const m = moduli.get(f);
  if (!m) return null; // ni modul ES: ne sodimo
  if (videno.has(f)) return new Set();
  videno = new Set(videno).add(f);
  const s = new Set(m.izvozi);
  for (const z of m.zvezde) {
    const sub = vsiIzvozi(moduli, P.normalize(P.join(P.dirname(f), z)), videno);
    if (!sub) return null;
    for (const e of sub) if (e !== "default") s.add(e);
  }
  return s;
}

/** Nerazrešeni relativni uvozi: ["datoteka:vrstica → spec"]. */
export function nerazreseni({ moduli, obstaja }) {
  const out = [];
  for (const [f, m] of moduli)
    for (const u of m.uvozi) if (u.cilj && !obstaja.has(u.cilj) && !NAVIDEZNE.test(u.cilj)) out.push(`${f}:${u.vrstica} → ${u.spec}`);
  return out;
}

/** Uvožena imena, ki jih cilj ne izvaža: ["datoteka:vrstica {ime} ← spec"]. */
export function manjkajocaImena({ moduli }) {
  const out = [];
  for (const [f, m] of moduli)
    for (const u of m.uvozi) {
      if (!u.cilj || !moduli.has(u.cilj)) continue;
      const iz = vsiIzvozi(moduli, u.cilj);
      if (!iz) continue;
      for (const n of u.imena) if (!iz.has(n)) out.push(`${f}:${u.vrstica} {${n}} ← ${u.spec}`);
      if (u.privzeto && !iz.has("default")) out.push(`${f}:${u.vrstica} {default} ← ${u.spec}`);
    }
  return out;
}

export const napakeRazclembe = ({ moduli }) => [...moduli].filter(([, m]) => m.napaka).map(([f, m]) => `${f}: ${m.napaka}`);

/** Močno povezane komponente (Tarjan, iterativno) usmerjenega grafa Map(v → [w]). Samo komponente z vsaj enim krogom. */
export function komponente(g) {
  let i = 0;
  const ind = new Map();
  const low = new Map();
  const sklad = [];
  const na = new Set();
  const out = [];
  for (const s of g.keys()) {
    if (ind.has(s)) continue;
    const delo = [[s, 0]];
    ind.set(s, i);
    low.set(s, i++);
    sklad.push(s);
    na.add(s);
    while (delo.length) {
      const top = delo[delo.length - 1];
      const [v, k] = top;
      const sosedi = g.get(v) || [];
      if (k < sosedi.length) {
        top[1]++;
        const w = sosedi[k];
        if (!ind.has(w)) {
          ind.set(w, i);
          low.set(w, i++);
          sklad.push(w);
          na.add(w);
          delo.push([w, 0]);
        } else if (na.has(w)) low.set(v, Math.min(low.get(v), ind.get(w)));
        continue;
      }
      delo.pop();
      if (delo.length) {
        const u = delo[delo.length - 1][0];
        low.set(u, Math.min(low.get(u), low.get(v)));
      }
      if (low.get(v) === ind.get(v)) {
        const c = [];
        let w;
        do {
          w = sklad.pop();
          na.delete(w);
          c.push(w);
        } while (w !== v);
        if (c.length > 1 || sosedi.includes(v)) out.push(c.sort());
      }
    }
  }
  return out.sort((a, b) => a[0].localeCompare(b[0]));
}

/** Krožni uvozi modulov: samo statični (dinamicni: false) ali vsi. */
export function cikliModulov({ moduli }, { dinamicni = false } = {}) {
  const g = new Map();
  for (const [f, m] of moduli) g.set(f, [...new Set(m.uvozi.filter((u) => u.cilj && moduli.has(u.cilj) && (dinamicni || !u.dinamicen)).map((u) => u.cilj))]);
  return komponente(g);
}

/** Področna mapa modula: server/<mapa>, server/(vrh), public/<mapa> …; test/ in scripts/ kot celota. */
export function podrocje(f) {
  const d = f.split("/");
  if (d[0] === "test" || d[0] === "scripts") return d[0];
  return d.length > 2 ? `${d[0]}/${d[1]}` : `${d[0]}/(vrh)`;
}

/** Povezave med področji: Map("a → b" → [primeri "datoteka:vrstica"]), statični in dinamični uvozi. */
export function povezavePodrocij({ moduli }) {
  const out = new Map();
  for (const [f, m] of moduli)
    for (const u of m.uvozi) {
      if (!u.cilj || !moduli.has(u.cilj)) continue;
      const a = podrocje(f);
      const b = podrocje(u.cilj);
      if (a === b) continue;
      const k = `${a} → ${b}`;
      if (!out.has(k)) out.set(k, []);
      out.get(k).push(`${f}:${u.vrstica}`);
    }
  return out;
}

/** Pari področij, ki uvažata drug iz drugega (krog med mapami, ne nujno med moduli): ["a ↔ b"]. */
export function krozneMape(povezave) {
  const out = [];
  for (const k of povezave.keys()) {
    const [a, b] = k.split(" → ");
    if (a < b && povezave.has(`${b} → ${a}`)) out.push(`${a} ↔ ${b}`);
  }
  return out.sort();
}

if (process.argv[1] && path.resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  const g = zgradiGraf();
  const pov = povezavePodrocij(g);
  const r = {
    modulov: g.moduli.size,
    nerazreseni: nerazreseni(g),
    manjkajocaImena: manjkajocaImena(g),
    napakeRazclembe: napakeRazclembe(g),
    cikliStaticni: cikliModulov(g),
    cikliZDinamicnimi: cikliModulov(g, { dinamicni: true }),
    krozneMapeServer: krozneMape(pov).filter((x) => x.startsWith("server/")),
    krozneMapeVse: krozneMape(pov).length,
  };
  if (process.argv.includes("--json")) console.log(JSON.stringify({ ...r, povezave: Object.fromEntries([...pov].map(([k, v]) => [k, v.length])) }, null, 1));
  else {
    console.log(`modulov ES: ${r.modulov}`);
    for (const k of ["nerazreseni", "manjkajocaImena", "napakeRazclembe"]) console.log(`${k}: ${r[k].length}${r[k].length ? `\n  ${r[k].join("\n  ")}` : ""}`);
    console.log(`krožni statični uvozi (komponent): ${r.cikliStaticni.length}`);
    for (const c of r.cikliStaticni) console.log(`  ${c.join(", ")}`);
    console.log(`krožni uvozi z dinamičnimi (komponent): ${r.cikliZDinamicnimi.length}`);
    console.log(`krožne mape v server/: ${r.krozneMapeServer.length}`);
  }
}
