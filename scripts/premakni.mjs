#!/usr/bin/env node
// Premik datotek v nove mape s popravkom vseh poti (j 9. 12. 2026: »razdelitev kode po mapah za lažji pregled in
// recenzije«; načrt: https://claude.ai/artifact/SFoFKPPyKfxuDjQ9aBEin2). Orodje datotek ne spreminja po vsebini,
// samo premakne (git mv) in popravi poti, ki kažejo nanje ali iz njih:
//   1. relativne poti v narekovajih ("./x.js", "../server/db.js") in povezave v Markdownu (](../x.md)), če kažejo na
//      datoteko ali mapo v repozitoriju; pot se preračuna iz nove lege obeh datotek;
//   2. path.join/resolve(<mapa te datoteke>, "..", "public", …) in new URL("..", import.meta.url) v premaknjenih
//      datotekah (mapa datoteke = here/__dirname/import.meta.dirname/path.dirname(fileURLToPath(import.meta.url)));
//   3. poti od korena (server/app.js, test/x.test.js, scripts/y.mjs) v vseh besedilnih datotekah: koda, delovni tokovi,
//      dokumenti, CLAUDE.md, skill, test/trajanja.json.
// Na koncu izpiše vrstice premaknjenih datotek, ki jih orodje ne zna preveriti (dinamične poti z ${…}, ".." v
// drugih oblikah), za ročni pregled. Pravilnost potrdijo npm test, test/struktura-uvozi.test.js in preverjanje aplikacije.
//
//   node scripts/premakni.mjs [--suho] <od> <do> [<od> <do> …]   (od/do: datoteka ali mapa, od korena repozitorija)
//   node scripts/premakni.mjs [--suho] --iz premiki.txt          (vrstica: »od do«, # komentar)
// --suho: samo izpiše, kaj bi se spremenilo.
import fs from "node:fs";
import path from "node:path";
import { execFileSync } from "node:child_process";
import { fileURLToPath } from "node:url";

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const P = path.posix;

// Besedilne datoteke, v katerih iščemo poti. Velike podatkovne datoteke brez poti preskočimo.
const BESEDILO = /\.(m?js|cjs|json|md|ya?ml|html|css|sh|py|bat|command|txt|toml|lean)$|(^|\/)(Dockerfile|CLAUDE\.md|\.gitignore|\.dockerignore)$/;
const PRESKOCI = /(^|\/)(node_modules|\.git)\/|^content\/lessons\/|^server\/university-extra\.js$|package-lock\.json$|\.min\.js$/;
const NAJVEC = 3 * 1024 * 1024;

export function gitDatoteke(root = ROOT) {
  return execFileSync("git", ["ls-files", "-z"], { cwd: root, encoding: "utf8", maxBuffer: 64 << 20 })
    .split("\0")
    .filter(Boolean);
}

// Razširi premike map v premike datotek. Vrne Map(stara → nova) in Map(stara mapa → nova mapa).
export function razsiriPremike(pari, datoteke) {
  const set = new Set(datoteke);
  const dat = new Map();
  const mape = new Map();
  for (const [od0, do0] of pari) {
    const od = P.normalize(od0).replace(/\/$/, "");
    const dO = P.normalize(do0).replace(/\/$/, "");
    if (set.has(od)) {
      const cilj = do0.endsWith("/") ? P.join(dO, P.basename(od)) : dO;
      dat.set(od, cilj);
      continue;
    }
    const pod = datoteke.filter((f) => f.startsWith(od + "/"));
    if (!pod.length) throw new Error(`Ni datoteke ali mape v gitu: ${od}`);
    mape.set(od, dO);
    for (const f of pod) dat.set(f, dO + f.slice(od.length));
  }
  for (const [od, cilj] of dat) {
    if (set.has(cilj) && !dat.has(cilj)) throw new Error(`Cilj že obstaja: ${cilj} (iz ${od})`);
  }
  const cilji = [...dat.values()];
  if (new Set(cilji).size !== cilji.length) throw new Error("Dve datoteki imata isti cilj");
  return { dat, mape };
}

// Ali pot (od korena) obstaja kot datoteka ali mapa v gitu.
function obstojece(datoteke) {
  const f = new Set(datoteke);
  const d = new Set([""]);
  for (const x of datoteke) {
    let p = P.dirname(x);
    while (p !== "." && !d.has(p)) {
      d.add(p);
      p = P.dirname(p);
    }
  }
  d.delete("");
  // node_modules ni v gitu, a testi in skripte berejo iz njega (pisave, knjižnice).
  const npm = (p) => (p === "node_modules" || p.startsWith("node_modules/")) && fs.existsSync(path.join(ROOT, p));
  return { jeDatoteka: (p) => f.has(p) || npm(p), jeMapa: (p) => d.has(p) || npm(p) };
}

// Nova lega poti (datoteke ali mape) po premikih.
function novaLega(p, dat, mape) {
  if (dat.has(p)) return dat.get(p);
  for (const [od, dO] of mape) if (p === od || p.startsWith(od + "/")) return dO + p.slice(od.length);
  return p;
}

function relativno(izMape, cilj, obdrziPiko) {
  let r = P.relative(izMape, cilj) || ".";
  if (!r.startsWith(".") && obdrziPiko) r = "./" + r;
  return r;
}

const MAPA_DATOTEKE = String.raw`(?:here|__dirname|dir|import\.meta\.dirname|path\.dirname\(fileURLToPath\(import\.meta\.url\)\))`;

// Popravi besedilo ene datoteke. stara/nova: lega te datoteke pred premikom in po njem.
export function popraviBesedilo(src, stara, nova, ctx) {
  const { dat, mape, jeDatoteka, jeMapa, korenske } = ctx;
  const staraMapa = P.dirname(stara);
  const novaMapa = P.dirname(nova);
  const premaknjena = stara !== nova;
  let n = 0;
  let out = src;

  // 1. relativne poti v narekovajih in povezave v Markdownu
  const jeKoren = (p) => p === "." || p === "";
  const relativna = (lit) => {
    // Predloga z ${…}: popravimo samo stalni začetek do zadnje »/« pred prvim ${ (npr. `../public/${f}`).
    const i = lit.indexOf("${");
    if (i >= 0) {
      const j = lit.lastIndexOf("/", i);
      if (j < 0) return null;
      const glava = lit.slice(0, j + 1);
      const cilj = P.normalize(P.join(staraMapa, glava)).replace(/\/$/, "");
      if (cilj.startsWith("..") || !(jeKoren(cilj) || jeMapa(cilj))) return null;
      const novCilj = jeKoren(cilj) ? "" : novaLega(cilj, dat, mape);
      if (!premaknjena && novCilj === cilj) return null;
      let r = relativno(novaMapa, novCilj, glava.startsWith("./"));
      if (r === "") r = ".";
      const nov = r + "/" + lit.slice(j + 1);
      return nov === lit ? null : nov;
    }
    const m = /^(\.{1,2}(?:\/[^?#]*)?)([?#].*)?$/.exec(lit);
    if (!m) return null;
    const telo = m[1];
    const rep = m[2] || "";
    const konecPoSlash = telo.endsWith("/") && telo.length > 1;
    const cilj = P.normalize(P.join(staraMapa, telo)).replace(/\/$/, "");
    if (cilj.startsWith("..")) return null;
    if (!jeDatoteka(cilj) && !jeMapa(cilj) && !(jeKoren(cilj) && konecPoSlash)) return null;
    const novCilj = jeKoren(cilj) ? "" : novaLega(cilj, dat, mape);
    if (!premaknjena && novCilj === cilj) return null;
    let r = relativno(novaMapa, novCilj, telo.startsWith("./") || telo === ".");
    if (konecPoSlash && !r.endsWith("/")) r += "/";
    const nov = r + rep;
    return nov === lit ? null : nov;
  };
  out = out.replace(/(["'`])(\.{1,2}\/[^"'`\n]*?)\1/g, (cel, q, lit) => {
    const r = relativna(lit);
    if (r == null) return cel;
    n++;
    return q + r + q;
  });
  out = out.replace(/(\]\()(\.{1,2}\/[^)\s]+)(\))/g, (cel, a, lit, b) => {
    const r = relativna(lit);
    if (r == null) return cel;
    n++;
    return a + r + b;
  });
  if (premaknjena) {
    // new URL("..", import.meta.url) in new URL(".", import.meta.url)
    out = out.replace(/new URL\((["'])(\.{1,2})\1(\s*,\s*import\.meta\.url\))/g, (cel, q, lit, rep) => {
      const cilj = P.normalize(P.join(staraMapa, lit));
      let r = relativno(novaMapa, cilj === "." ? "" : cilj, lit === ".");
      if (r === "") r = ".";
      if (!r.endsWith("/") && r !== "." && r !== "..") r += "/";
      if (r === lit) return cel;
      n++;
      return `new URL(${q}${r}${q}${rep}`;
    });
    // path.join(<mapa datoteke>, "..", "x", …) z nizi
    const re = new RegExp(String.raw`(path\.(?:join|resolve)\(\s*${MAPA_DATOTEKE})((?:\s*,\s*(["'])[^"'\`$\n]*\3)+)(?=\s*[,)])`, "g");
    out = out.replace(re, (cel, glava, args) => {
      const deli = [...args.matchAll(/(["'])([^"'`$\n]*)\1/g)].map((x) => x[2]);
      if (!deli.length || !deli.every((d) => d && !d.startsWith("/"))) return cel;
      const cilj = P.normalize(P.join(staraMapa, ...deli));
      if (cilj.startsWith("..")) return cel;
      // Mapa ali datoteka mora obstajati; pri zadnjem delu (npr. ime datoteke, ki nastane ob zagonu) zadošča mapa.
      if (!jeDatoteka(cilj) && !jeMapa(cilj) && !jeMapa(P.dirname(cilj)) && P.dirname(cilj) !== ".") return cel;
      const novCilj = novaLega(cilj, dat, mape);
      const r = P.relative(novaMapa, novCilj);
      const nd = r ? r.split("/") : [];
      if (!nd.length) return cel;
      const q = args.match(/["']/)[0];
      const nov = glava + nd.map((d) => `, ${q}${d}${q}`).join("");
      if (nov === cel) return cel;
      n++;
      return nov;
    });
  }

  // 3. poti od korena: točno ujemanje s staro potjo datoteke ali mape (meja: ne del daljše poti).
  if (korenske.re) {
    out = out.replace(korenske.re, (cel, pred, p) => {
      const nov = korenske.map.get(p);
      if (!nov) return cel;
      n++;
      return pred + nov;
    });
  }
  return { besedilo: out, sprememb: n };
}

function korenskiVzorec(dat, mape) {
  const map = new Map();
  for (const [a, b] of dat) map.set(a, b);
  for (const [a, b] of mape) {
    map.set(a, b);
    map.set(a + "/", b + "/");
  }
  if (!map.size) return { re: null, map };
  const kljuci = [...map.keys()].sort((a, b) => b.length - a.length).map((k) => k.replace(/[.*+?^${}()|[\]\\]/g, "\\$&"));
  // Pred potjo ne sme biti znak poti (da »server/x.js« v »public/server/x.js« ali »../server/x.js« ostane);
  // za njo ne znak imena (da »test/a.js« ne ujame »test/a.jsx«).
  // Izjema: povezave na GitHub (blob/main/…, tree/main/…).
  const re = new RegExp(String.raw`(^|[^\w./@-]|(?:blob|tree|raw)\/main\/)(${kljuci.join("|")})(?![\w-]|\.[\w])`, "gm");
  return { re, map };
}

// Vrstice premaknjenih datotek, ki jih je treba pogledati ročno.
// Dinamične poti do datotek (${…} ob mapi ali ..), ".." zunaj path.join(here, …), cwd in branje map.
const SUMLJIVO = /(`[^`]*(\.\.\/|\b(here|root|ROOT|__dirname|dir)\b)[^`]*\$\{|["'`]\.\.["'`]|__dirname|import\.meta\.dirname|process\.cwd\(\)|readdirSync\()/;

export function premakni(pari, { suho = false, root = ROOT, izpis = console.log } = {}) {
  const datoteke = gitDatoteke(root);
  const { dat, mape } = razsiriPremike(pari, datoteke);
  const { jeDatoteka, jeMapa } = obstojece(datoteke);
  const ctx = { dat, mape, jeDatoteka, jeMapa, korenske: korenskiVzorec(dat, mape) };
  const spremembe = [];
  for (const f of datoteke) {
    if (!BESEDILO.test(f) || PRESKOCI.test(f)) continue;
    const abs = path.join(root, f);
    let st;
    try {
      st = fs.statSync(abs);
    } catch {
      continue;
    }
    if (!st.isFile() || st.size > NAJVEC) continue;
    const src = fs.readFileSync(abs, "utf8");
    const nova = dat.get(f) || f;
    const { besedilo, sprememb } = popraviBesedilo(src, f, nova, ctx);
    if (sprememb) spremembe.push({ f, besedilo, sprememb });
  }
  const sumljivo = [];
  for (const [od, dO] of dat) {
    if (!/\.(m?js|cjs)$/.test(od) || P.dirname(od) === P.dirname(dO)) continue;
    const src = (spremembe.find((s) => s.f === od) || {}).besedilo ?? fs.readFileSync(path.join(root, od), "utf8");
    src.split("\n").forEach((l, i) => {
      if (SUMLJIVO.test(l)) sumljivo.push(`${dO}:${i + 1}: ${l.trim().slice(0, 160)}`);
    });
  }
  izpis(`Premikov: ${dat.size} datotek; popravljenih datotek: ${spremembe.length}, poti: ${spremembe.reduce((v, s) => v + s.sprememb, 0)}`);
  if (suho) {
    for (const [a, b] of dat) izpis(`  ${a} → ${b}`);
    for (const s of spremembe) izpis(`  popravek ${s.f} (${s.sprememb})`);
  } else {
    for (const s of spremembe) fs.writeFileSync(path.join(root, s.f), s.besedilo);
    for (const [a, b] of dat) {
      fs.mkdirSync(path.dirname(path.join(root, b)), { recursive: true });
      execFileSync("git", ["mv", a, b], { cwd: root });
    }
    // Prazne mape, ki ostanejo za premaknjenimi datotekami.
    const izvori = new Set([...dat.keys()].map((a) => P.dirname(a)));
    for (const m of [...izvori].sort((x, y) => y.length - x.length)) {
      for (let d = m; d !== "."; d = P.dirname(d)) {
        const abs = path.join(root, d);
        if (!fs.existsSync(abs) || fs.readdirSync(abs).length) break;
        fs.rmdirSync(abs);
      }
    }
  }
  if (sumljivo.length) {
    izpis(`\nRočno preglej (${sumljivo.length} vrstic v premaknjenih datotekah):`);
    for (const s of sumljivo) izpis("  " + s);
  }
  return { dat, spremembe, sumljivo };
}

if (process.argv[1] && fileURLToPath(import.meta.url) === path.resolve(process.argv[1])) {
  const args = process.argv.slice(2);
  const suho = args.includes("--suho");
  const ostalo = args.filter((a) => a !== "--suho");
  let pari = [];
  const iz = ostalo.indexOf("--iz");
  if (iz >= 0) {
    pari = fs
      .readFileSync(ostalo[iz + 1], "utf8")
      .split("\n")
      .map((l) => l.replace(/#.*/, "").trim())
      .filter(Boolean)
      .map((l) => l.split(/\s+/));
  } else {
    for (let i = 0; i + 1 < ostalo.length; i += 2) pari.push([ostalo[i], ostalo[i + 1]]);
  }
  if (!pari.length || pari.some((p) => p.length !== 2)) {
    console.error("Uporaba: node scripts/premakni.mjs [--suho] <od> <do> … | --iz premiki.txt");
    process.exit(2);
  }
  premakni(pari, { suho });
}
