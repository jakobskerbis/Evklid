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

/** Razčleni en modul: { uvozi: [{ spec, vrstica, dinamicen, imena, privzeto }], izvozi: Set, zvezde: [spec], posredni: Map, napaka }. */
export function razcleni(src) {
  let ast;
  try {
    ast = acorn.parse(src, { ecmaVersion: "latest", sourceType: "module", locations: true, allowHashBang: true, allowAwaitOutsideFunction: true });
  } catch (e) {
    return { uvozi: [], izvozi: new Set(), zvezde: [], posredni: new Map(), napaka: e.message };
  }
  const uvozi = [];
  const izvozi = new Set();
  const zvezde = [];
  // Posredni izvozi: ime → { spec, ime } za export { a as b } from "spec" in za import { a } … export { a as b }
  // (izvor imena je modul, iz katerega je uvoženo; ResolveExport sledi tej povezavi).
  const posredni = new Map();
  const uvozeno = new Map();
  for (const s of ast.body)
    if (s.type === "ImportDeclaration")
      for (const x of s.specifiers) {
        if (x.type === "ImportSpecifier") uvozeno.set(x.local.name, { spec: s.source.value, ime: ime(x.imported) });
        else if (x.type === "ImportDefaultSpecifier") uvozeno.set(x.local.name, { spec: s.source.value, ime: "default" });
      }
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
      for (const sp of s.specifiers || []) {
        izvozi.add(ime(sp.exported));
        const vir = s.source ? { spec: s.source.value, ime: ime(sp.local) } : uvozeno.get(ime(sp.local));
        if (vir) posredni.set(ime(sp.exported), vir);
      }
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
  return { uvozi, izvozi, zvezde, posredni, napaka: null };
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

// Izvozi modula z izvorom imena (REV-SRV-006), po pravilih ES (ResolveExport): lastni izvozi (tudi export … from in
// export * as ns) zasenčijo zvezde; izvor sledi posrednim izvozom (export { x } from, import + export { x });
// dva export * as ns iz istega modula sta dvoumna (tako kot v Node/V8); isto ime iz dveh zvezd z različnim izvorom je dvoumno (uvoz tega imena je
// SyntaxError ob nalaganju), enak izvor po dveh poteh (romb) ni. Videno velja za eno pot: krog samih export * ne doda
// ničesar novega. Vrne null, če zvezda kaže na datoteko, ki ni modul ES (tega ne moremo presoditi).
const potModula = (f, spec) => P.normalize(P.join(P.dirname(f), spec.replace(/[?#].*$/, "")));

// Izvor imena: sledi posrednim izvozom do modula, kjer je ime definirano (paket ali datoteka, ki ni modul ES, je izvor
// sama po sebi, npr. "node:fs#readFile"). aktivni = imena »modul#ime« na trenutni poti razreševanja (kot resolveSet v
// ResolveExport, skupen obema funkcijama): ponovno srečano ime je krog in se ne razreši (null), zato se razreševanje vedno
// konča. null pomeni, da ime ni na voljo (krog ali ga cilj nima); tak uvoz v Node vrže SyntaxError.
function izvorImena(moduli, f, e, aktivni) {
  const k = `${f}#${e}`;
  if (aktivni.has(k)) return null;
  aktivni = new Set(aktivni).add(k);
  const vir = moduli.get(f)?.posredni?.get(e);
  if (!vir) return k;
  if (!vir.spec.startsWith(".")) return `${vir.spec}#${vir.ime}`;
  const cilj = potModula(f, vir.spec);
  if (!moduli.has(cilj)) return `${cilj}#${vir.ime}`;
  if (moduli.get(cilj).izvozi.has(vir.ime)) return izvorImena(moduli, cilj, vir.ime, aktivni);
  if (vir.ime === "default") return null; // default ne pride iz export *
  const sub = izvoziZIzvorom(moduli, cilj, new Set(), aktivni);
  return sub?.imena.get(vir.ime) ?? null;
}

function izvoziZIzvorom(moduli, f, videno = new Set(), aktivni = new Set()) {
  const m = moduli.get(f);
  if (!m) return null;
  if (videno.has(f)) return { imena: new Map(), dvoumna: new Set() };
  videno = new Set(videno).add(f);
  const imena = new Map();
  for (const e of m.izvozi) {
    const izvor = izvorImena(moduli, f, e, aktivni);
    if (izvor) imena.set(e, izvor);
  }
  const izZvezd = new Map();
  const dvoumna = new Set();
  for (const z of m.zvezde) {
    const sub = izvoziZIzvorom(moduli, potModula(f, z), videno, aktivni);
    if (!sub) return null;
    for (const d of sub.dvoumna) if (!m.izvozi.has(d)) dvoumna.add(d);
    for (const [e, izvor] of sub.imena) {
      if (e === "default" || m.izvozi.has(e)) continue; // lastni izvoz zasenči zvezdo, tudi ko se sam ne razreši
      if (izZvezd.has(e) && izZvezd.get(e) !== izvor) dvoumna.add(e);
      else izZvezd.set(e, izvor);
    }
  }
  for (const d of dvoumna) izZvezd.delete(d);
  for (const [e, izvor] of izZvezd) imena.set(e, izvor);
  return { imena, dvoumna };
}

/** Moduli z dvoumnimi imeni iz export * (dve zvezdi, različen izvor): ["datoteka: ime"]. */
export function dvoumniIzvozi({ moduli }) {
  const out = [];
  for (const [f, m] of moduli) {
    if (!m.zvezde.length) continue;
    const r = izvoziZIzvorom(moduli, f);
    if (r) for (const d of [...r.dvoumna].sort()) out.push(`${f}: ${d}`);
  }
  return out;
}

/** Uvozi imen, ki jih ni mogoče preveriti (export * vodi v datoteko, ki ni modul ES): ["datoteka:vrstica ← spec"]. */
export function nepreverljiviUvozi({ moduli }) {
  const out = [];
  for (const [f, m] of moduli)
    for (const u of m.uvozi) {
      if (!u.cilj || !moduli.has(u.cilj) || (!u.imena.length && !u.privzeto)) continue;
      if (!izvoziZIzvorom(moduli, u.cilj)) out.push(`${f}:${u.vrstica} ← ${u.spec}`);
    }
  return out;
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
      const r = izvoziZIzvorom(moduli, u.cilj);
      if (!r) continue;
      for (const n of u.imena) if (!r.imena.has(n)) out.push(`${f}:${u.vrstica} {${n}}${r.dvoumna.has(n) ? " (dvoumno: export *)" : ""} ← ${u.spec}`);
      if (u.privzeto && !r.imena.has("default")) out.push(`${f}:${u.vrstica} {default} ← ${u.spec}`);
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

// Sestavni koren: server/app.js sestavi aplikacijo iz vseh področij, server/index.js jo zažene. Po namenu uvažata vse
// in ju nihče ne uvaža (test »server/app.js uvaža v server/ samo server/index.js«), zato sta svoje vozlišče in ne
// del server/(vrh), kjer so skupni moduli (db.js, env.js, brand.js …), ki jih uvažajo področja.
export const SESTAVA = new Set(["server/app.js", "server/index.js"]);

/** Področna mapa modula: server/<mapa>, server/(vrh), server/(sestava), public/<mapa> …; test/ in scripts/ kot celota. */
export function podrocje(f) {
  const d = f.split("/");
  if (d[0] === "test" || d[0] === "scripts") return d[0];
  if (SESTAVA.has(f)) return "server/(sestava)";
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

/** Graf področij (samo tista s predpono) iz povezavePodrocij: Map(a → [b]). */
export function grafPodrocij(povezave, predpona = "server/") {
  const g = new Map();
  for (const k of povezave.keys()) {
    const [a, b] = k.split(" → ");
    if (!a.startsWith(predpona) || !b.startsWith(predpona)) continue;
    if (!g.has(a)) g.set(a, []);
    if (!g.has(b)) g.set(b, []);
    g.get(a).push(b);
  }
  return g;
}

/**
 * Krogi med mapami poljubne dolžine (REV-SRV-006): močno povezane komponente grafa področij (Tarjan) in povezave
 * znotraj njih. Povezava a → b je krožna, če iz b vodi pot nazaj v a; nova taka povezava je nov krog (tudi a → b → c → a,
 * ki ga pari krozneMape ne vidijo). Vrne { komponente: [[mape]], povezave: ["a → b"] }.
 */
export function krogiMap(povezave, predpona = "server/") {
  const g = grafPodrocij(povezave, predpona);
  const komp = komponente(g);
  const v = new Map();
  komp.forEach((c, i) => c.forEach((x) => v.set(x, i)));
  const out = [];
  for (const [a, bs] of g) for (const b of bs) if (v.has(a) && v.get(a) === v.get(b)) out.push(`${a} → ${b}`);
  return { komponente: komp, povezave: out.sort() };
}

/** Najkrajši krog skozi povezavo a → b (pot b … a), za razumljivo sporočilo: ["a", "b", …, "a"] ali null. */
export function krogSkozi(povezave, a, b, predpona = "server/") {
  const g = grafPodrocij(povezave, predpona);
  const prej = new Map([[b, null]]);
  const vrsta = [b];
  while (vrsta.length) {
    const x = vrsta.shift();
    if (x === a) {
      const pot = [];
      for (let y = a; y !== null; y = prej.get(y)) pot.unshift(y);
      return [a, ...pot];
    }
    for (const y of g.get(x) || []) if (!prej.has(y)) {
      prej.set(y, x);
      vrsta.push(y);
    }
  }
  return null;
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
    krogiMapServer: krogiMap(pov),
    dvoumniIzvozi: dvoumniIzvozi(g),
    nepreverljiviUvozi: nepreverljiviUvozi(g),
  };
  if (process.argv.includes("--json")) console.log(JSON.stringify({ ...r, povezave: Object.fromEntries([...pov].map(([k, v]) => [k, v.length])) }, null, 1));
  else {
    console.log(`modulov ES: ${r.modulov}`);
    for (const k of ["nerazreseni", "manjkajocaImena", "napakeRazclembe"]) console.log(`${k}: ${r[k].length}${r[k].length ? `\n  ${r[k].join("\n  ")}` : ""}`);
    console.log(`krožni statični uvozi (komponent): ${r.cikliStaticni.length}`);
    for (const c of r.cikliStaticni) console.log(`  ${c.join(", ")}`);
    console.log(`krožni uvozi z dinamičnimi (komponent): ${r.cikliZDinamicnimi.length}`);
    console.log(`dvosmerni pari map v server/: ${r.krozneMapeServer.length}`);
    for (const k of ["dvoumniIzvozi", "nepreverljiviUvozi"]) console.log(`${k}: ${r[k].length}${r[k].length ? `\n  ${r[k].join("\n  ")}` : ""}`);
    const km = r.krogiMapServer;
    console.log(`krogi map v server/ (Tarjan): komponent ${km.komponente.length}, map v krogih ${km.komponente.flat().length}, krožnih povezav ${km.povezave.length}`);
    for (const c of km.komponente) console.log(`  ${c.join(", ")}`);
  }
}
