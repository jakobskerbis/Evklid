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
// drugih oblikah), za ročni pregled. Pravilnost potrdijo npm test, test/skripte/struktura-uvozi.test.js in preverjanje aplikacije.
//
//   node scripts/premakni.mjs [--suho] <od> <do> [<od> <do> …]   (od/do: datoteka ali mapa, od korena repozitorija)
//   node scripts/premakni.mjs [--suho] --iz premiki.txt          (vrstica: »od do«, # komentar)
// --suho: samo izpiše, kaj bi se spremenilo. Ob napaki sredi premika: git reset --hard && git clean -fd (pred zagonom vse oddano).
import fs from "node:fs";
import path from "node:path";
import { execFileSync } from "node:child_process";
import { fileURLToPath } from "node:url";

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const P = path.posix;

// Besedilne datoteke, v katerih iščemo poti. Velike podatkovne datoteke brez poti preskočimo.
const BESEDILO = /\.(m?js|cjs|tsx?|json|md|ya?ml|html|css|sh|py|bat|command|txt|toml|lean)$|(^|\/)(Dockerfile|CLAUDE\.md|\.gitignore|\.dockerignore|\.env\.example)$/;
const PRESKOCI = /(^|\/)(node_modules|\.git)\/|^content\/lessons\/|^server\/vsebina\/university-extra\.js$|package-lock\.json$|\.min\.js$/;
const NAJVEC = 3 * 1024 * 1024;
// Datoteke, ki jih po CLAUDE.md spreminja samo njihova nit (kalkulator; UI/UX; Zvezek in skener po docs/koordinacija.md).
// Orodje jih ne premika, ne premika ničesar vanje in vanje ne piše: zastarele poti v komentarjih izpiše; če bi
// se v njih zlomila koda (uvoz, url(), pot), se ustavi pred vsako spremembo. Z --tudi-lastniske (samo po dogovoru
// z lastnikom) jih obravnava kot druge.
export const LASTNISKE = [
  /^public\/graph\//,
  /^public\/graph\.css$/,
  /^public\/(vnos-formul|predogled-vnosa|okna)\.js$/,
  /^server\/(practice\/check|live-check|sodba-koraka|lesson-math)\.js$/,
  /^public\/(?!graph\.css$)[^/]+\.css$/,
  /^public\/index\.html$/,
  /^scripts\/posnetki-naprave\.cjs$/,
  /^public\/tipkovnica[^/]*\.js$/,
  /^docs\/NACRT-UX-UI\.md$/,
  /^public\/zvezek\//,
  /^server\/zvezek[^/]*\.js$/,
  /^test\/zvezek[-/]/,
  /^public\/scan\//,
  /^server\/scan\.js$/,
  // docs/koordinacija.md §3: blok RACUN (koordinator B), register revizije, pripravljenost pilota.
  /^server\/racun\.js$/,
  /^docs\/revizija\/register\.md$/,
  /^docs\/pilot-pripravljenost\.md$/,
];
const jeLastniska = (f) => LASTNISKE.some((re) => re.test(f));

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
      // »do« je mapa (s »/« ali obstoječa mapa v gitu): datoteka gre vanjo z istim imenom, kot pri git mv.
      const jeMapaVGitu = datoteke.some((f) => f.startsWith(dO + "/"));
      const cilj = do0.endsWith("/") || jeMapaVGitu ? P.join(dO, P.basename(od)) : dO;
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
function obstojece(datoteke, root = ROOT) {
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
  const npm = (p) => (p === "node_modules" || p.startsWith("node_modules/")) && fs.existsSync(path.join(root, p));
  return { jeDatoteka: (p) => f.has(p) || npm(p), jeMapa: (p) => d.has(p) || npm(p) };
}

// Nova lega poti (datoteke ali mape) po premikih.
function novaLega(p, dat, mape) {
  if (dat.has(p)) return dat.get(p);
  for (const [od, dO] of mape) if (p === od || p.startsWith(od + "/")) return dO + p.slice(od.length);
  return p;
}

const TS_PRIPONE = [".ts", ".tsx", ".js", "/index.ts", "/index.tsx", "/index.js"];

// Relativna pot vedno z »./« ali »../«: brez tega bi »schedule.js« v uvozu postal ime paketa.
function relativno(izMape, cilj) {
  let r = P.relative(izMape, cilj) || ".";
  if (!r.startsWith(".")) r = "./" + r;
  return r;
}

// Izrazi, ki so mapa te datoteke, in imena spremenljivk, ki jim je v datoteki dodeljen tak izraz.
const MAPA_IZRAZ = String.raw`(?:__dirname|import\.meta\.dirname|(?:path\d*\.)?dirname\((?:fileURLToPath\(import\.meta\.url\)|new URL\(import\.meta\.url\)\.pathname)\)|fileURLToPath\(new URL\(["']\.\/?["']\s*,\s*import\.meta\.url\)\))`;
function imenaMapeDatoteke(src) {
  const imena = new Set();
  const re = new RegExp(String.raw`\b(?:const|let|var)\s+([A-Za-z_$][\w$]*)\s*=\s*${MAPA_IZRAZ}\s*[;\n]`, "g");
  for (const m of src.matchAll(re)) imena.add(m[1]);
  return [...imena];
}
// Imena spremenljivk za koren repozitorija (path.join(ROOT, "server", "x.js")).
const KOREN_IME = String.raw`(?:ROOT|root|KOREN|koren|REPO|repo)`;
const NIZI = String.raw`((?:\s*,\s*(["'])[^"'\`$\n]*\3)+)(?=\s*[,)])`;
const deliArgumentov = (args) => [...args.matchAll(/(["'])([^"'`$\n]*)\1/g)].map((x) => x[2]);

// Popravi besedilo ene datoteke. stara/nova: lega te datoteke pred premikom in po njem.
export function popraviBesedilo(src, stara, nova, ctx) {
  const { dat, mape, jeDatoteka, jeMapa, korenske } = ctx;
  const staraMapa = P.dirname(stara);
  const novaMapa = P.dirname(nova);
  const premaknjena = stara !== nova;
  const tsUvoz = /\.(tsx?|mts)$/.test(stara);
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
      let novCilj = jeKoren(cilj) ? "" : novaLega(cilj, dat, mape);
      // Začetek imena pred ${ (`./nujno-nabor-${k}.json`): če so se vse take datoteke premaknile v isto mapo, gre pot tja.
      const zacetek = lit.slice(j + 1, i);
      if (zacetek) {
        const mapa = jeKoren(cilj) ? "." : cilj;
        const kam = new Set([...dat].filter(([a]) => P.dirname(a) === mapa && P.basename(a).startsWith(zacetek)).map(([, b]) => P.dirname(b)));
        if (kam.size === 1) novCilj = [...kam][0];
      }
      if (!premaknjena && novCilj === cilj) return null;
      const nov = relativno(novaMapa, novCilj) + "/" + lit.slice(j + 1);
      return nov === lit ? null : nov;
    }
    const m = /^(\.{1,2}(?:\/[^?#]*)?)([?#].*)?$/.exec(lit);
    if (!m) return null;
    const telo = m[1];
    const rep = m[2] || "";
    // Samo »./« ali »../« je niz za primerjavo (s.startsWith("./")), ne pot.
    if (telo === "./" || telo === "../") return null;
    const konecPoSlash = telo.endsWith("/") && telo.length > 1;
    const cilj = P.normalize(P.join(staraMapa, telo)).replace(/\/$/, "");
    if (cilj.startsWith("..")) return null;
    // TypeScript (mobile/) uvaža brez končnice: from "./api" je ./api.ts, ./api.tsx ali ./api/index.ts.
    let pr = "";
    if (tsUvoz && !jeDatoteka(cilj) && !jeMapa(cilj)) pr = TS_PRIPONE.find((e) => jeDatoteka(cilj + e)) || "";
    if (!jeDatoteka(cilj + pr) && !jeMapa(cilj) && !(jeKoren(cilj) && konecPoSlash)) return null;
    let novCilj = jeKoren(cilj) ? "" : novaLega(cilj + pr, dat, mape);
    if (pr) {
      if (!novCilj.endsWith(pr)) return null;
      novCilj = novCilj.slice(0, -pr.length);
    }
    if (!premaknjena && novCilj === cilj) return null;
    let r = relativno(novaMapa, novCilj);
    if (konecPoSlash && !r.endsWith("/")) r += "/";
    const nov = r + rep;
    return nov === lit ? null : nov;
  };
  // Niz znotraj drugega niza na isti vrstici ('… import("../server/app.js") …') je besedilo druge datoteke, ne pot
  // te datoteke: ne popravimo ga, ampak ga izpišemo za ročni pregled.
  const vNizu = (niz, i, q) => {
    const pred = niz.slice(niz.lastIndexOf("\n", i - 1) + 1, i);
    return ["'", '"', "`"].some((o) => o !== q && (pred.split(o).length - 1) % 2 === 1);
  };
  out = out.replace(/(["'`])(\.{1,2}\/[^"'`\n]*?)\1/g, (cel, q, lit, i, niz) => {
    if (vNizu(niz, i, q)) {
      if (relativna(lit) != null) ctx.rocno?.push(`${nova}: ${lit} (niz v nizu, ni popravljeno)`);
      return cel;
    }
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
  // Povezave v Markdownu brez »./« (](pregled.md), ](meritve/x.md)): samo v .md, samo na obstoječe datoteke.
  if (stara.endsWith(".md")) {
    out = out.replace(/(\]\()([^)\s:#/.][^)\s:#]*\.[A-Za-z0-9]+)(#[^)\s]*)?(\))/g, (cel, a, lit, sidro = "", b) => {
      const r = relativna("./" + lit);
      if (r == null) return cel;
      n++;
      return a + r.replace(/^\.\//, "") + sidro + b;
    });
  }
  if (premaknjena) {
    // new URL("..", import.meta.url) in new URL(".", import.meta.url)
    out = out.replace(/new URL\((["'])(\.{1,2})\1(\s*,\s*import\.meta\.url\))/g, (cel, q, lit, rep) => {
      const cilj = P.normalize(P.join(staraMapa, lit));
      let r = relativno(novaMapa, cilj === "." ? "" : cilj);
      if (r === "./.") r = ".";
      if (!r.endsWith("/") && r !== ".") r += "/";
      if (r === lit) return cel;
      n++;
      return `new URL(${q}${r}${q}${rep}`;
    });
  }
  // 2b. path.join/resolve(<mapa te datoteke>, "..", "x", …): samo imena, ki so v datoteki res mapa datoteke.
  const imena = imenaMapeDatoteke(src);
  const glave = [MAPA_IZRAZ, ...imena.map((x) => x.replace(/[.*+?^${}()|[\]\\]/g, "\\$&"))];
  const reMapa = new RegExp(String.raw`((?<![\w.])(?:path\d*\.)?(?:join|resolve)\(\s*(?:${glave.join("|")}))${NIZI}`, "g");
  out = out.replace(reMapa, (cel, glava, args) => {
    const deli = deliArgumentov(args);
    if (!deli.length || !deli.every((d) => d && !d.startsWith("/"))) return cel;
    const cilj = P.normalize(P.join(staraMapa, ...deli));
    if (cilj.startsWith("..")) return cel;
    // Spremenljivka je zagotovo mapa te datoteke, zato ohranimo cilj, tudi če ga ni v gitu (data/, .pylib, datoteka ob zagonu).
    const novCilj = jeKoren(cilj) ? "" : novaLega(cilj, dat, mape);
    if (!premaknjena && novCilj === cilj) return cel;
    const r = P.relative(novaMapa, novCilj);
    const nd = r ? r.split("/") : ["."];
    const q = args.match(/["']/)[0];
    const nov = glava + nd.map((d) => `, ${q}${d}${q}`).join("");
    if (nov === cel) return cel;
    n++;
    return nov;
  });
  // 2c. path.join/resolve(ROOT, "server", "x.js"): pot od korena, razbita na dele.
  const reKoren = new RegExp(String.raw`((?<![\w.])(?:path\d*\.)?(?:join|resolve)\(\s*${KOREN_IME})${NIZI}`, "g");
  out = out.replace(reKoren, (cel, glava, args) => {
    const deli = deliArgumentov(args);
    if (!deli.length || !deli.every((d) => d && !d.startsWith("/") && !d.startsWith("."))) return cel;
    const cilj = P.normalize(P.join(...deli));
    if (!jeDatoteka(cilj) && !jeMapa(cilj)) return cel;
    const novCilj = novaLega(cilj, dat, mape);
    if (novCilj === cilj) return cel;
    // Enako število delov kot prej, če gre (mapa ostane svoj argument); sicer vsak del posebej.
    const q = args.match(/["']/)[0];
    const nov = glava + novCilj.split("/").map((d) => `, ${q}${d}${q}`).join("");
    n++;
    return nov;
  });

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

export function korenskiVzorec(dat, mape = new Map()) {
  const map = new Map();
  for (const [a, b] of dat) map.set(a, b);
  for (const [a, b] of mape) {
    map.set(a, b);
    map.set(a + "/", b + "/");
  }
  // Ista pot v regularnem izrazu (/test\/a\.test\.js/).
  // (Poti v gitu nimajo »\\«; ubežimo ga vseeno, da je izraz pravilen za vsak niz.)
  const ubezi = (x) => x.replace(/[\\/.]/g, "\\$&");
  for (const [a, b] of [...map]) map.set(ubezi(a), ubezi(b));
  if (!map.size) return { re: null, map };
  const kljuci = [...map.keys()].sort((a, b) => b.length - a.length).map((k) => k.replace(/[.*+?^${}()|[\]\\]/g, "\\$&"));
  // Pred potjo ne sme biti znak poti (da »server/x.js« v »public/server/x.js« ali »../server/x.js« ostane);
  // za njo ne znak imena (da »test/a.js« ne ujame »test/a.jsx«).
  // Izjema: povezave na GitHub (blob/main/…, tree/main/…).
  // Tudi »./test/x.mjs« v niz za drug proces (cwd = koren): narekovaj ali presledek, nato »./«.
  const re = new RegExp(String.raw`(^|[^\w./@\\-]|(?:blob|tree|raw)\/main\/|["'\x60\s]\.\/)(${kljuci.join("|")})(?![\w-]|\\?\.[\w])`, "gm");
  return { re, map };
}

// Vrstice premaknjenih datotek, ki jih je treba pogledati ročno.
// Dinamične poti do datotek (${…} ob mapi ali ..), ".." zunaj path.join(here, …), cwd in branje map.
// Spremenjene vrstice, kjer se ne spremeni samo komentar (v kodi ali CSS: uvoz, url() ali pot, ki bi se zlomila).
// Dokumenti so samo besedilo. Primerjamo vrstico brez komentarjev pred popravkom in po njem.
// Koda vrstice brez komentarjev. Nizi '…' "…" in predloge `…` ostanejo koda (»image/*« v nizu ni začetek komentarja);
// blok /* … */, <!-- … --> in predloga lahko segajo čez več vrstic (stanje v st.v). V CSS »//« ni komentar.
function brezKomentarjev(l, st, css) {
  let out = "";
  for (let k = 0; k < l.length; ) {
    if (st.v === "`") {
      if (l[k] === "\\") (out += l.slice(k, k + 2)), (k += 2);
      else {
        if (l[k] === "`") st.v = "";
        out += l[k++];
      }
    } else if (st.v) {
      const e = l.indexOf(st.v, k);
      if (e < 0) return out.trim();
      k = e + st.v.length;
      st.v = "";
    } else if (l[k] === '"' || l[k] === "'") {
      let e = k + 1;
      while (e < l.length && l[e] !== l[k]) e += l[e] === "\\" ? 2 : 1;
      out += l.slice(k, e + 1);
      k = e + 1;
    } else if (l[k] === "`" && !css) (st.v = "`"), (out += l[k++]);
    else if (l.startsWith("/*", k)) (st.v = "*/"), (k += 2);
    else if (l.startsWith("<!--", k)) (st.v = "-->"), (k += 4);
    else if (!css && l.startsWith("//", k)) break;
    else out += l[k++];
  }
  return out.trim();
}
function praveVrstice(prej, potem, f) {
  if (!/\.(m?js|cjs|tsx?|html|css)$/.test(f)) return [];
  const a = prej.split("\n");
  const b = potem.split("\n");
  // Popravek poti, razdeljene čez več vrstic (path.join(ROOT,\n "x")), je vedno koda.
  if (a.length !== b.length) return ["popravek čez več vrstic (koda)"];
  const out = [];
  const css = f.endsWith(".css");
  const sa = { v: "" };
  const sb = { v: "" };
  for (let i = 0; i < a.length; i++) {
    const ka = brezKomentarjev(a[i], sa, css);
    const kb = brezKomentarjev(b[i], sb, css);
    if (a[i] === b[i] || ka === kb) continue;
    out.push(`${i + 1}: ${a[i].trim().slice(0, 120)}`);
  }
  return out;
}

const SUMLJIVO = /(`[^`]*(\.\.\/|\b(here|root|ROOT|__dirname|dir)\b)[^`]*\$\{|["'`]\.\.["'`]|__dirname|import\.meta\.dirname|process\.cwd\(\)|readdirSync\()/;

export function premakni(pari, { suho = false, root = ROOT, izpis = console.log, tudiLastniske = false } = {}) {
  const datoteke = gitDatoteke(root);
  const { dat, mape } = razsiriPremike(pari, datoteke);
  const tuje = tudiLastniske ? [] : [...dat].filter(([a, b]) => jeLastniska(a) || jeLastniska(b)).map(([a, b]) => `${a} → ${b}`);
  // mobile/ (TypeScript z aliasi @/ v tsconfig.json): orodje aliasov ne popravlja, zato tam ne premika.
  const mob = [...dat].filter(([a, b]) => a.startsWith("mobile/") || b.startsWith("mobile/")).map(([a, b]) => `${a} → ${b}`);
  if (mob.length) throw new Error(`Premiki v mobile/ niso podprti (uvozi z @/ ostanejo stari):\n  ${mob.join("\n  ")}`);
  if (tuje.length) throw new Error(`Datoteke drugih niti (CLAUDE.md), premik samo po dogovoru (--tudi-lastniske):\n  ${tuje.join("\n  ")}`);
  const { jeDatoteka, jeMapa } = obstojece(datoteke, root);
  const rocno = [];
  const ctx = { dat, mape, jeDatoteka, jeMapa, korenske: korenskiVzorec(dat, mape), rocno };
  const spremembe = [];
  const lastniske = [];
  const zlomljene = [];
  for (const f of datoteke) {
    if (!BESEDILO.test(f) || PRESKOCI.test(f)) continue;
    const abs = path.join(root, f);
    let buf;
    try {
      buf = fs.readFileSync(abs); // mapa ali pokvarjena povezava: preskoči
    } catch {
      continue;
    }
    if (buf.length > NAJVEC) continue;
    const src = buf.toString("utf8");
    const nova = dat.get(f) || f;
    const { besedilo, sprememb } = popraviBesedilo(src, f, nova, ctx);
    if (!sprememb) continue;
    if (!tudiLastniske && jeLastniska(f)) {
      const prave = praveVrstice(src, besedilo, f);
      lastniske.push(`${f} (${sprememb})`);
      if (prave.length) zlomljene.push(...prave.map((l) => `${f}: ${l}`));
      continue;
    }
    spremembe.push({ f, besedilo, sprememb });
  }
  if (zlomljene.length)
    throw new Error(
      `Premik bi zlomil kodo v datotekah drugih niti (ne komentar; popravek samo po dogovoru z lastnikom, --tudi-lastniske):\n  ${zlomljene.join("\n  ")}`,
    );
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
  if (lastniske.length) {
    izpis(`\nDatoteke drugih niti niso spremenjene (poti v komentarjih ostanejo stare) (${lastniske.length}):`);
    for (const s of lastniske) izpis("  " + s);
  }
  if (rocno.length) {
    izpis(`\nNi popravljeno, preveri (${rocno.length}):`);
    for (const s of rocno) izpis("  " + s);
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
  const tudiLastniske = args.includes("--tudi-lastniske");
  const ostalo = args.filter((a) => a !== "--suho" && a !== "--tudi-lastniske");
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
  try {
    premakni(pari, { suho, tudiLastniske });
  } catch (e) {
    console.error(e.message);
    process.exit(1);
  }
}
