// Vstopni modul /app.js kot ena datoteka (j 10. 12. 2026, »Razdeli, strežnik jo sestavi«): izvorna koda ostane razdeljena na
// public/app.js in njegove dele v public/aplikacija/*.js (berljivo), brskalnik pa dobi en modul. Ločeni deli so pomenili
// 9 zahtev več in ~13 KB več prenosa ob prvem odprtju (vsaka datoteka stisnjena posebej).
//
// Sestava je preprosta in natančna le za ta primer: deli so nastali iz enega app.js, zato imajo imena na vrhu modula
// enolična in se uvažajo pod istim imenom. Sestavljen modul je zato isti en obseg imen kot nekoč en app.js:
//  - uvozi med deli (./x.js v aplikacija/, ../app.js) odpadejo, ime se nanaša na isto deklaracijo (žive vezave ostanejo);
//  - deli se izvedejo v vrstnem redu, kot bi jih izvedel brskalnik (ESM, globinsko po vrstnem redu uvozov, krožni uvozi
//    preskočeni), app.js zadnji; const/let/class ostanejo (TDZ enak), koda delov je nespremenjena;
//  - zunanji uvozi (drugi moduli iz public/) gredo na vrh v vrstnem redu, v katerem bi se prvič izvedli, s potjo glede
//    na /app.js; dinamični import("../x.js") v delih postane import("./x.js") (isti naslov, zdaj glede na /app.js);
//  - izvozi app.js ostanejo, kot so (vadnica.js, kalkulator-zaslon.js, vrzeli.js uvažajo iz ./app.js isto kot prej).
// Vse, česar ta preprosta sestava ne zna natančno (preimenovan uvoz med deli, izvoz »as«, export … from, import.meta v
// delu, dinamični uvoz brez poti ../, zunanji modul, ki bi se prvič izvedel šele za kodo dela …), je napaka: strežnik
// takrat streže nesestavljene datoteke kot prej (deluje, le počasneje), test/jedro/app-sestava.test.js pa pade.
import fs from "node:fs";
import path from "node:path";

export const SESTAVA_VSTOP = "app.js";
export const SESTAVA_MAPA = "aplikacija";
// EVKLID_SESTAVA=0: nesestavljene datoteke kot prej (primerjava, zasilni izklop).
export const sestavaVklopljena = (env = process.env) => env.EVKLID_SESTAVA !== "0";
// Ali je datoteka (absolutna pot) del sestavljenega /app.js (ne nalaga se posebej): server/jedro/startup-files.js.
export const delSestave = (publicDir, abs) => sestavaVklopljena() && abs.startsWith(path.join(publicDir, SESTAVA_MAPA) + path.sep);

// Statični uvoz na začetku vrstice (slog kode: en uvoz na stavek); del pred »from« brez narekovajev in podpičij.
const UVOZ = /^import\s*(?:([^"';]*?)\s*from\s*)?(["'])([^"'\n]+)\2[^\S\n]*;?/gm;
const IZVOZ = /^export\s*\{([^}]*)\}(?!\s*from\b)[^\S\n]*;?/gm; // ne export { … } from
const ZACETEK_UVOZA = /^import(?:\s+[\w$*{]|\s*["'{*])/gm; // vsak statični uvoz (ne import(, import.meta ali importX)
const DINAMICNI = /\bimport\s*\(\s*(["'`])(\.\.\/)?/g;

const napaka = (f, msg) => {
  throw new Error(`sestava app.js: ${f}: ${msg}`);
};

// »{ a, b as c }«, »* as x«, »d« ali »d, { … }« → [{ uvozeno, ime }] (uvozeno "*" = imenski prostor, "default" = privzeto).
function specifikatorji(f, klavzula) {
  const out = [];
  let rest = klavzula.trim();
  const zav = rest.match(/\{([^}]*)\}/);
  if (zav) {
    for (const del of zav[1].split(",").map((s) => s.trim()).filter(Boolean)) {
      const m = del.match(/^([\w$]+)(?:\s+as\s+([\w$]+))?$/);
      if (!m) napaka(f, `nerazumljen uvoz »${del}«`);
      out.push({ uvozeno: m[1], ime: m[2] || m[1] });
    }
    rest = rest.replace(zav[0], "");
  }
  for (const del of rest.split(",").map((s) => s.trim()).filter(Boolean)) {
    const ns = del.match(/^\*\s*as\s+([\w$]+)$/);
    if (ns) out.push({ uvozeno: "*", ime: ns[1] });
    else if (/^[\w$]+$/.test(del)) out.push({ uvozeno: "default", ime: del });
    else napaka(f, `nerazumljen uvoz »${del}«`);
  }
  return out;
}

const rel = (publicDir, abs) => path.relative(publicDir, abs).split(path.sep).join("/");

// Prebere en del: uvozi (v vrstnem redu), izvozi (imena) in telo brez uvozov (pri delih brez izvoza).
function preberi(publicDir, abs) {
  const f = rel(publicDir, abs);
  const src = fs.readFileSync(abs, "utf8");
  const vstop = f === SESTAVA_VSTOP;
  const uvozi = [];
  for (const m of src.matchAll(UVOZ)) uvozi.push({ od: m.index, do: m.index + m[0].length, spec: m[3], spec_: specifikatorji(f, m[1] || "") });
  if ((src.match(ZACETEK_UVOZA) || []).length !== uvozi.length) napaka(f, "uvoz v obliki, ki je sestava ne pozna");
  const izvozi = [];
  const izvozniStavki = [];
  for (const m of src.matchAll(IZVOZ)) {
    izvozniStavki.push({ od: m.index, do: m.index + m[0].length });
    for (const del of m[1].split(",").map((s) => s.trim()).filter(Boolean)) {
      if (!/^[\w$]+$/.test(del)) napaka(f, `izvoz »${del}« (preimenovan izvoz sestava ne podpira)`);
      izvozi.push(del);
    }
  }
  if (vstop) for (const m of src.matchAll(/^export\s+(?:async\s+)?(?:function\s*\*?|class|const|let|var)\s+([\w$]+)/gm)) izvozi.push(m[1]);
  // Deli izvažajo samo z export { … }; (izvozi odpadejo, imena so v skupnem obsegu). Izvozi app.js ostanejo, kot so, razen
  // export … from (to je tudi uvoz, ki ga sestava ne bi postavila na pravo mesto).
  if (vstop ? /^export\s*(?:\*|\{[^}]*\}\s*from\b)/m.test(src) : (src.match(/^export\b/gm) || []).length !== izvozniStavki.length)
    napaka(f, vstop ? "export … from v app.js" : "izvoz v obliki, ki je sestava ne pozna (samo export { … };)");
  // Uvozi gredo ven; izvozi delov tudi (imena so v skupnem obsegu), izvozi app.js ostanejo.
  const izrezi = [...uvozi, ...(vstop ? [] : izvozniStavki)].sort((a, b) => a.od - b.od);
  let telo = "";
  let i = 0;
  for (const r of izrezi) {
    telo += src.slice(i, r.od);
    i = r.do;
  }
  telo += src.slice(i);
  if (!vstop) {
    if (/\bimport\s*\.\s*meta\b/.test(telo)) napaka(f, "import.meta v delu (naslov modula bi bil /app.js)");
    // Dinamični uvozi delov so glede na /aplikacija/: v sestavi glede na /app.js (ena mapa višje).
    telo = telo.replace(DINAMICNI, (m, q, gor) => {
      if (!gor) napaka(f, `dinamični uvoz brez poti ../ (${m}…)`);
      return m.slice(0, -3) + "./";
    });
  }
  return { abs, f, vstop, uvozi, izvozi, telo };
}

// Sestavi /app.js iz public/app.js in delov v public/aplikacija/, ki jih uvaža. Vrne { koda, datoteke (absolutne poti
// delov), zunanji (poti zunanjih modulov glede na /app.js, v vrstnem redu prve izvedbe) }. Napaka: sestave ni.
export function sestaviApp(publicDir) {
  const vstop = path.join(publicDir, SESTAVA_VSTOP);
  const mapa = path.join(publicDir, SESTAVA_MAPA) + path.sep;
  const notranji = (abs) => abs === vstop || abs.startsWith(mapa);
  const deli = new Map(); // abs → prebran del
  const vrsta = []; // vrstni red izvedbe delov (ESM)
  const zunanji = new Map(); // pot → { spec_: [], prvi: zaporedna številka }
  const imena = new Map(); // ime uvoza na vrhu → "pot\0uvozeno"
  let izvedenih = 0; // koliko delov se je do te točke že izvedlo
  const obisci = (abs) => {
    const d = preberi(publicDir, abs);
    deli.set(abs, d);
    for (const u of d.uvozi) {
      const cilj = u.spec.startsWith(".") ? path.resolve(path.dirname(abs), u.spec) : null;
      if (cilj && notranji(cilj)) {
        if (!fs.existsSync(cilj)) napaka(d.f, `ni datoteke ${u.spec}`);
        for (const s of u.spec_) if (s.uvozeno !== s.ime || s.uvozeno === "*" || s.uvozeno === "default") napaka(d.f, `uvoz »${s.uvozeno}« iz ${u.spec} pod drugim imenom ali kot celota`);
        if (!deli.has(cilj)) obisci(cilj);
        continue;
      }
      let pot = u.spec;
      if (cilj) {
        if (!cilj.startsWith(publicDir + path.sep)) napaka(d.f, `uvoz ${u.spec} zunaj public/`);
        pot = `./${rel(publicDir, cilj)}`;
      }
      let z = zunanji.get(pot);
      if (!z) {
        // Zunanji modul, ki bi se prvič izvedel šele za kodo kakega dela: v sestavi bi se izvedel pred njo (drug vrstni red).
        if (izvedenih) napaka(d.f, `${u.spec} se prvič uvozi šele za kodo drugega dela; uvozi ga prej (v app.js pred deli)`);
        zunanji.set(pot, (z = { spec_: [] }));
      }
      for (const s of u.spec_) {
        const kljuc = `${pot}\0${s.uvozeno}`;
        const prej = imena.get(s.ime);
        if (prej && prej !== kljuc) napaka(d.f, `ime »${s.ime}« je v drugem delu uvoženo od drugod`);
        if (!prej) {
          imena.set(s.ime, kljuc);
          z.spec_.push(s);
        }
      }
    }
    vrsta.push(d);
    izvedenih++;
  };
  obisci(vstop);
  // Uvoženo ime iz drugega dela mora ta del izvoziti pod istim imenom (sicer v skupnem obsegu ne obstaja).
  for (const d of vrsta)
    for (const u of d.uvozi) {
      const cilj = u.spec.startsWith(".") ? path.resolve(path.dirname(d.abs), u.spec) : null;
      if (!cilj || !notranji(cilj)) continue;
      const izv = new Set(deli.get(cilj).izvozi);
      for (const s of u.spec_) if (!izv.has(s.ime)) napaka(d.f, `»${s.ime}« ni izvožen iz ${u.spec}`);
    }
  // Imena na vrhu, ki jih esbuild pri preverjanju ne ujame kot podvojena (function/var dvakrat): ločeno po delih.
  const vrh = new Map();
  for (const d of vrsta)
    for (const m of d.telo.matchAll(/^(?:async\s+)?(?:function\s*\*?\s*([\w$]+)|var\s+([\w$]+))/gm)) {
      const ime = m[1] || m[2];
      if (vrh.has(ime) || imena.has(ime)) napaka(d.f, `ime »${ime}« je na vrhu že v ${vrh.get(ime) || "uvozih"}`);
      vrh.set(ime, d.f);
    }
  const glava = [...zunanji].map(([pot, z]) => {
    const ns = z.spec_.filter((s) => s.uvozeno === "*");
    const priv = z.spec_.filter((s) => s.uvozeno === "default");
    const imen = z.spec_.filter((s) => s.uvozeno !== "*" && s.uvozeno !== "default");
    const vrstice = [];
    // Imenski prostor ne gre v isti stavek z imenskimi uvozi: vsak svoj stavek (isti modul, isti vrstni red izvedbe).
    for (const s of ns) vrstice.push(`import * as ${s.ime} from "${pot}";`);
    const del = [...priv.map((s) => s.ime), ...(imen.length ? [`{ ${imen.map((s) => (s.uvozeno === s.ime ? s.ime : `${s.uvozeno} as ${s.ime}`)).join(", ")} }`] : [])];
    if (del.length) vrstice.push(`import ${del.join(", ")} from "${pot}";`);
    if (!vrstice.length) vrstice.push(`import "${pot}";`);
    return vrstice.join("\n");
  });
  const koda = [
    `// /app.js: sestavljen iz public/app.js in public/aplikacija/*.js (server/jedro/sestava-app.js). Uredi izvorne datoteke.`,
    ...glava,
    ...vrsta.map((d) => `\n// ---- ${d.f} ----\n${d.telo.trim()}\n`),
  ].join("\n");
  return { koda, datoteke: vrsta.map((d) => d.abs), zunanji: [...zunanji.keys()] };
}

// Preverjanje sestave z esbuild (razčlenjevalnik, ki ga strežnik že ima za krčenje): koda se razčleni (podvojena imena
// let/const/class/import so napaka), statični uvozi so natanko zunanji moduli, dinamični ne gredo več v ../, izvozi so
// isti kot izvozi public/app.js.
export async function preveriSestavo(publicDir, { koda, zunanji }) {
  const esbuild = await import("esbuild");
  const zunaj = { name: "zunaj", setup: (b) => b.onResolve({ filter: /.*/ }, (a) => (a.kind === "entry-point" ? undefined : { path: a.path, external: true })) };
  const meta = async (opts) => {
    const r = await esbuild.build({ ...opts, bundle: true, write: false, format: "esm", metafile: true, logLevel: "silent", outdir: "/sestava", plugins: [zunaj] });
    return { vhod: Object.values(r.metafile.inputs)[0], izhod: Object.values(r.metafile.outputs).find((o) => o.exports) };
  };
  const [s, a] = await Promise.all([
    meta({ stdin: { contents: koda, sourcefile: "sestava-app.js", resolveDir: publicDir, loader: "js" } }),
    meta({ entryPoints: [path.join(publicDir, SESTAVA_VSTOP)] }),
  ]);
  // Dinamični uvoz s predlogo (import(`./x.js?r=${n}`)) esbuild zapiše kot vzorec z »*« med statičnimi: tak ni statičen.
  const dinamicen = (u) => u.kind === "dynamic-import" || u.path.includes("*");
  const staticni = [...new Set(s.vhod.imports.filter((u) => u.kind === "import-statement" && !dinamicen(u)).map((u) => u.path))];
  if (staticni.join("\n") !== zunanji.join("\n")) throw new Error(`sestava app.js: statični uvozi niso zunanji moduli (${staticni.filter((p) => !zunanji.includes(p)).join(", ") || "vrstni red"})`);
  const gor = s.vhod.imports.filter((u) => dinamicen(u) && /^\.\.\/|^\.\/aplikacija\//.test(u.path));
  if (gor.length) throw new Error(`sestava app.js: dinamični uvoz ${gor[0].path}`);
  const izv = (m) => [...m.izhod.exports].sort().join(",");
  if (izv(s) !== izv(a)) throw new Error("sestava app.js: izvozi niso enaki izvozom public/app.js");
}
