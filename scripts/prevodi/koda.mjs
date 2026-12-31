// Prevod besedil v izvorni kodi JS (generatorji nalog, simulacije, 3D, zasloni) v angleščino: izločanje in sestavljanje slovarja.
//   node scripts/prevodi/koda.mjs izloci <datoteka.js> [<izhod.txt>]      vrstice za prevajalca »št|besedilo«
//   node scripts/prevodi/koda.mjs sestavi <datoteka.js> <prevod.txt>      preveri in zapiše server/prevodi/en/koda/<pot>.json
//   node scripts/prevodi/koda.mjs vse <mapa> [<mapa svežnjev>]            izloči vse; besedilo, ki se ponovi, le v prvi datoteki
//   node scripts/prevodi/koda.mjs sestavi-vse <mapa prevodov>             sestavi vse in dopolni ponovljena besedila
//   node scripts/prevodi/koda.mjs dopolni                                 samo dopolni ponovljena besedila (po popravku slovarja)
//   node scripts/prevodi/koda.mjs preveri [<semen>]                       slovenske in angleške naloge istega semena: ista števila in odgovor
//   node scripts/prevodi/koda.mjs stanje                                  neprevedena besedila po datotekah
// Navodila prevajalcu: scripts/prevodi/NAVODILA-KODA.md. Kako prevod zaživi: server/prevodi/pretvornik.js in moduli.js.
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { analiziraj } from "../../server/prevodi/pretvornik.js";
import { potSlovarja } from "../../server/prevodi/moduli.js";
import { formulaEn, slovenskaFormula } from "./lekcije.mjs";

const KOREN = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..");
const relativna = (f) => path.relative(KOREN, path.resolve(f)).split(path.sep).join("/");
const NAJVEC_DEL = 40_000;
const imeDatoteke = (rel) => rel.replace(/\.js$/, "").replaceAll("/", "__");

// ---------- slovenske besede (iz lekcij in slovarja vmesnika), da izločimo oznake in kodo ----------
let BESEDE = null;
function besednjak() {
  if (BESEDE) return BESEDE;
  const shramba = path.join(os.tmpdir(), "evklid-besednjak-3.json");
  try {
    const x = JSON.parse(fs.readFileSync(shramba, "utf8"));
    return (BESEDE = { sl: new Set(x.sl), en: new Set(x.en) });
  } catch {}
  const zberi = (mapa, koncnica) => {
    const n = new Map();
    for (const f of fs.existsSync(mapa) ? fs.readdirSync(mapa, { recursive: true }) : []) {
      if (!f.endsWith(koncnica)) continue;
      for (const b of fs.readFileSync(path.join(mapa, f), "utf8").replace(/\$[^$]*\$/g, " ").toLowerCase().match(/[a-zčšžćđ]{2,}/g) || []) n.set(b, (n.get(b) || 0) + 1);
    }
    return n;
  };
  const S = zberi(path.join(KOREN, "content", "lessons"), ".md");
  const E = zberi(path.join(KOREN, "content", "prevodi", "en", "lessons"), ".md");
  // V obeh jezikih (»test«, »program«, a tudi »levo« iz skladnje risb v prevodih): šteje jezik, v katerem je razmeroma pogostejša.
  const vsota = (m) => [...m.values()].reduce((a, b) => a + b, 1);
  const vs = vsota(S), ve = vsota(E);
  const sl = [...S].filter(([, k]) => k > 1).map(([b]) => b);
  const en = [...E].filter(([b, k]) => k > 1 && k / ve > ((S.get(b) || 0) / vs) * 0.7).map(([b]) => b);
  const zacasno = path.join(fs.mkdtempSync(path.join(os.tmpdir(), "evklid-besednjak-")), "b.json");
  fs.writeFileSync(zacasno, JSON.stringify({ sl, en }), { flag: "wx", mode: 0o600 });
  fs.renameSync(zacasno, shramba); // naenkrat: vzporedni prevajalec nikoli ne prebere pol datoteke
  fs.rmSync(path.dirname(zacasno), { recursive: true, force: true });
  return (BESEDE = { sl: new Set(sl), en: new Set(en) });
}

const cisto = (k) =>
  k
    .replace(/⟨\d+⟩/g, " ")
    .replace(/<\/?[a-zA-Z][^>]*>/g, (z) => ` ${[...z.matchAll(/(?:aria-label|title|alt|placeholder)="([^"]*)"/g)].map((m) => m[1]).join(" ")} `)
    .replace(/<\/?[a-zA-Z][^>]*$|^[^<]*(?<==")[^>]*>/g, " ")
    .replace(/&[a-z]+;/g, " ")
    .replace(/\\(?:text|mathrm|operatorname|textbf|mbox)\s*\{/g, " { ")
    .replace(/\\[a-zA-Z]+/g, " ");
// Enote, funkcije in razredi CSS, ki so tudi v slovarju besed lekcij: sami še niso besedilo.
const NI_BESEDA = /^(?:[kmµn]?mol|kg|kWh|[kMG]Hz|[kMG]?eV|[kM]?Pa|nAs|log|ln|sin|cos|tan|cot|min|max|lim|const|lbl|big|inv|var)$/;
// Beseda, ki je ni v nobenem slovarju besed (»parketu«, »tetrapeptid«, »nogomet«): vprašamo prevajalca. Brez šumnikov zapisana
// slovenska beseda (»tekocina«, »plosca«) in koda (»cpcv«, »nmax«) sta oznaki.
let GOLE = null;
function neznana(k, besede, mera) {
  const { sl, en } = besednjak();
  GOLE ||= new Set([...sl].filter((b) => /[čšž]/.test(b)).map((b) => b.replace(/č/g, "c").replace(/š/g, "s").replace(/ž/g, "z")));
  const golo = k.replace(/⟨\d+⟩/g, "");
  if (/[{}<>#=_/\\$]|\w-\w|\.\w|[a-z][A-Z]|^[A-Z]+$/.test(golo)) return null;
  if (golo.trim().length < mera) return null; // kratice (»vzdus«) so oznake
  const nove = besede.filter((b) => /^[A-Z]?[a-z]{3,}$/.test(b) && !en.has(b.toLowerCase()) && !sl.has(b.toLowerCase()));
  return nove.length && nove.every((b) => /[aeiou]/i.test(b)) && !nove.some((b) => GOLE.has(b.toLowerCase())) ? "?" : null;
}
// Kratke slovenske besede (»⟨1⟩ je ⟨2⟩.«, » v $n$«, »\\text{za } x > 0«), ki jih slovar besed preskoči, ker so videti kot enota ali simbol.
// Štejejo samo zunaj formule ali v \\text{…}; »s« in »h« za številom sta enoti.
const KRATKE = /(?<![\p{L}\d_^\\{'.])(?:je|in|iz|za|od|do|na|po|ob|da|ne|ni|to|ta|en|ena|eno|se|so|si|ko|pa|ali|ima|kot|let|leti|leta|dni|dan|ur|ura|ure|uri|dva|dve|tri|jug|fen|jih|mu|ji|ga|jo|oz|npr|krat|os|lih|sod|le|manj|telo|rob|oba|obe|vsi|vse|pol)(?![\p{L}\d_^'(=])|(?<![\p{L}\d_^\\{'.$⟩)] ?)(?:[vkz]|s(?= [$⟨\p{Ll}]))(?= [$⟨\p{L}])/iu;
const zunajFormul = (k) => {
  const tex = !k.includes("$") && /\\[a-zA-Z]|[_^]\{/.test(k); // cel niz je formula: beseda je lahko samo v \text{…}
  const b = tex ? "" : k.replace(MAT, " ");
  return `${b} ${[...k.matchAll(/\\text\s*\{([^{}]*)\}/g)].map((m) => ` ${m[1]} `).join(" ")}`;
};
const imaKratko = (k) => {
  if (/(?:^|[$⟩] )v (?=[$⟨\d])/.test(k.replace(/\$[^$]*\$/g, "$$")) || /^\$ (?:in|ali) \$/.test(k)) return true; // »$n$ v $1\ \mathrm{L}$«, ločilo "$ in $x = "
  const b = zunajFormul(k).replace(/<[^>]*>/g, " ");
  return KRATKE.test(b) && !/^[A-Z][a-z]?$/.test(b.trim()) && !/\b(?:the|of|and|is)\b/.test(b);
};
/** "da": besedilo; "?": morda oznaka; null: ni slovensko besedilo. */
function vrstaNiza(k, moznosti = {}) {
  const v = vrstaBesed(k, moznosti);
  return v || !moznosti.kratke || /^(?:[\w-]|⟨\d+⟩)*-(?:[\w-]|⟨\d+⟩)*$/.test(k.replace(/-(?=krat|kotnik|mest)/g, " ")) || !imaKratko(k) ? v : /\s/.test(k.trim()) || moznosti.predloga ? "da" : "?";
}
function vrstaBesed(k, { oznaka = false, predloga = false, mera = 0 } = {}) {
  const c = cisto(k);
  if (/^ [vsz] ⟨1⟩$/.test(k)) return "da"; // »tvoja napoved⟨ v mA⟩«
  if (/\b(?:smoothstep|fwidth|diffuseColor|outgoingLight|mvPosition|float \w+ =|#include|clamp|mix|EXT_|KHR_)\b|\bmix\(|abs\(/.test(k)) return null; // senčilnik GLSL
  if (/^(?:[./]|https?:|data:|#|--)\S*$/.test(k.trim()) || (/\d/.test(k) && /^[MmLlHhVvCcSsQqTtAaZz\d\s,.⟨⟩-]+$/.test(k))) return null;
  if (/\b(?:uniform|precision|varying|vec[234]|gl_\w+|void main)\b/.test(k)) return null; // senčilnik GLSL
  if (/^[a-z][\w-]*(?:\.(?:[\w-]|⟨\d+⟩)+)+$/i.test(k) || /^(?:[\w-]|⟨\d+⟩)+[=?](?:[\w=&?.-]|⟨\d+⟩)*$/.test(k)) return null; // ključ i18n, poizvedba
  if (/^(?:[A-Z0-9]{2,}-)+[A-Z0-9]+\/|^url\(|^[a-z]+(?:_[a-z0-9]+)+$|^\w+:[\w-]+$/.test(k)) return null; // id teme, oznaka
  if (/^(?:[a-zčšž]+⟨1⟩|⟨1⟩[a-zčšž]+)$/.test(k)) return null; // id: `lupa${i}`, `${P}telesa`
  if (/^[A-Z]-[a-zčšž]{3,}$/.test(k)) return "?"; // »U-cev«, »U-jedro«
  const sumnik = /[čšžČŠŽ]/.test(c);
  const besede = c.match(/[A-Za-zčšžČŠŽćđ]{2,}/g) || [];
  if (!besede.length) return null;
  const { sl, en } = besednjak();
  const imeSpojine = /(?<![a-z\d])\d(?:,\d)*-[a-z]{4,}|(?<![a-z\d-])[a-z]{3,}-\d(?:,\d)*-[a-z]{2,}/i.test(k); // »pentan-3-on«
  if (!sumnik) {
    const slo = besede.filter((b) => b.length > 2 && sl.has(b.toLowerCase()) && !/[a-z][A-Z]|[A-Z].*[A-Z][a-z]|^[A-Z][a-z]?[A-Z]/.test(b) && !NI_BESEDA.test(b));
    if (!slo.length) return mera && !predloga ? neznana(k, besede, mera) : null;
    if (slo.every((b) => en.has(b.toLowerCase())) && besede.every((b) => en.has(b.toLowerCase()) || b.length < 3)) return null; // že angleško ali enako
    // slog, izbirnik, koda: »display:flex«, ».btn ⟨1⟩«, »linear-gradient(…)«
    if (/[{}]/.test(k) && !/\\|\$|_\{[a-z]{3,}\}/.test(k)) return null;
    if (/(?:^|[;\s"])[a-z-]+:\s*(?:⟨\d+⟩|[\w#%.(-]+)\s*(?:;|$)/.test(k) && !/[A-ZČŠŽ».,?!]/.test(c) && k.includes(";")) return null;
    if (/\[[a-z-]+(?:=|\])|^[.#][a-z][\w-]*(?:[\s,:.>[]|$)/.test(k)) return null;
    // pogoji in pisave CSS, seznami razredov: »(max-width: 760px)«, »500 25px … sans-serif«, »lbl big stroke-none«
    if (/\((?:max|min)-(?:width|height)|\((?:orientation|pointer|hover):|^calc\(|sans-serif/.test(k)) return null;
    if (/^[a-z\d -]+$/.test(k) && /(?:^| )(?:tanko-crevo|gladka-misica|cebula)(?: |$)/.test(k)) return null; // id preparatov (public/mikroskop/mapa.js)
    if (/^(?:[a-z\d-]|⟨\d+⟩|\s)+$/.test(k) && /(?:^|\s)(?:lbl(?:\s|$)|(?:lab|stroke|fill|a3|btn|sim|mik)-)/.test(k)) return null;
    // razredi CSS in oznake: »a3-pill a3-mali«, »MAT-TEK-OS«, »data-lazy«
    const deli = k.replace(/⟨\d+⟩/g, "").trim().split(/\s+/);
    if (!imeSpojine && deli.every((d) => !d || /^[\w-]*-[\w-]*$/.test(d) || /^(?:is|on|off|btn|chip|card|muted|active)$/.test(d)) && deli.some((d) => d.includes("-"))) return null;
    if (/^\s*data-[\w-]+=/.test(k)) return null;
    if (besede.length === 1 && !imeSpojine && !/_\{?[a-z]{3,}/.test(k) && /[-_/]|\d/.test(k.replace(/⟨\d+⟩/g, "")) && !/\s/.test(k.trim()) && !/\\text/.test(k)) return null; // id: »lab-voda«
  }
  if (oznaka || imeSpojine) return "?";
  if (!sumnik && !predloga && !/\s/.test(k.trim()) && /^[a-z]/.test(k)) return "?";
  return "da";
}

// ---------- dvojezična mesta v kodi: { sl: …, en: … }, lang === "sl" ? … : … ----------
function dvojezicna(ast) {
  const out = [];
  const hodi = (n) => {
    if (!n || typeof n !== "object") return;
    if (Array.isArray(n)) return n.forEach(hodi);
    if (n.type === "ObjectExpression") {
      const im = new Set(n.properties.map((p) => p.key?.name ?? p.key?.value));
      if (im.has("sl") && im.has("en")) for (const p of n.properties) if (["sl", "en"].includes(p.key?.name ?? p.key?.value)) out.push([p.value.start, p.value.end]);
    }
    if (n.type === "ConditionalExpression") {
      const niz = (x) => x?.type === "Literal" && (x.value === "sl" || x.value === "en");
      const t = n.test;
      if ((t.type === "BinaryExpression" && (niz(t.left) || niz(t.right))) || (t.type === "Identifier" && /^(?:sl|en|isSl|slo|he|sloven\w*)$/.test(t.name) && t.name !== "he") || (t.type === "MemberExpression" && /^(?:sl|en)$/.test(t.property.name || "")))
        out.push([n.consequent.start, n.alternate.end]);
    }
    if (n.type === "CallExpression" && n.callee.type === "MemberExpression" && n.callee.object.name === "console") out.push([n.start, n.end]);
    if (n.type === "ThrowStatement") out.push([n.start, n.end]);
    for (const k in n) if (k !== "type" && k !== "start" && k !== "end") hodi(n[k]);
  };
  hodi(ast);
  return out;
}

/** Vsi nizi in predloge datoteke (tudi oznake, ki jih izločanje preskoči). */
const vsiKljuci = (datoteka) => {
  const a = analiziraj(fs.readFileSync(datoteka, "utf8"), { streznik: relativna(datoteka).startsWith("server/") });
  return new Set([...a.predloge, ...a.nizi, ...a.vzorci].flatMap((x) => (x.soseda === undefined ? [x.kljuc] : [x.kljuc, `${x.kljuc}|${x.soseda}`])));
};
const slovenskiVzorec = (k) => {
  const { sl, en } = besednjak();
  return (k.replace(/\\[a-zA-Z]/g, " ").match(/[a-zčšž]{3,}/gi) || []).some((b) => /[čšž]/i.test(b) || (sl.has(b.toLowerCase()) && !en.has(b.toLowerCase())));
};
/** Besedila datoteke: [{ kljuc, mozna, namig, izrazi: [koda] }] v vrstnem redu kode, vsako enkrat. */
export function besedila(datoteka) {
  const src = fs.readFileSync(datoteka, "utf8");
  const a = analiziraj(src, { streznik: relativna(datoteka).startsWith("server/") });
  const dvo = dvojezicna(a.ast);
  const kratke = relativna(datoteka).startsWith("server/"); // naloge: cel stavek ostane slovenski, če manjka le »je«
  const mera = relativna(datoteka).startsWith("server/") ? 4 : /^public\/(?:sim|3d|mikroskop|skice|skice-lekcij|ustno)\//.test(relativna(datoteka)) ? 6 : 0;
  const zunaj = (n) => !dvo.some(([s, e]) => n.start >= s && n.end <= e);
  const vsi = [
    ...a.predloge.map((p) => ({ node: p.node, kljuc: p.kljuc, vrsta: vrstaNiza(p.kljuc, { predloga: true, kratke }), izrazi: p.izrazi.map((e) => src.slice(e.node.start, e.node.end).replace(/\s+/g, " ")) })),
    ...a.nizi.map((x) => ({ node: x.node, kljuc: x.kljuc, vrsta: vrstaNiza(x.kljuc, { mera, kratke, oznaka: x.oznaka && !/\S\s+\S/.test(x.kljuc) }), izrazi: [], pod: x.pod })),
    // Regularni izraz s slovensko besedo: ali preizkuša besedilo z zaslona, pove prevajalec (prevod je angleški izraz ali »=«).
    ...a.vzorci.map((x) => ({ node: x.node, kljuc: x.kljuc, vrsta: slovenskiVzorec(x.kljuc) ? "?" : null, izrazi: [], pod: "vzorec" })),
  ]
    .filter((x) => x.vrsta && zunaj(x.node))
    .sort((p, q) => p.node.start - q.node.start);
  const videni = new Map();
  for (const x of vsi) {
    const jedro = x.kljuc;
    if (!videni.has(jedro)) videni.set(jedro, { kljuc: jedro, mozna: x.vrsta === "?", pod: x.pod || null, izrazi: x.izrazi });
  }
  return [...videni.values()];
}

// ---------- vrstice za prevajalca ----------
const MAT = /(?<!\\)\$\$[\s\S]*?(?<!\\)\$\$|(?<!\\)\$(?:\\.|[^$\\])*\$/g;
// Formula z besedo (\text{…} ali indeks m_{raztopine}): zapiše jo prevajalec.
const slovenska = (m) => slovenskaFormula(m) || (m.replace(/\\[a-zA-Z]+/g, " ").match(/[a-zčšž]{4,}/g) || []).some((b) => /[čšž]/.test(b) || (besednjak().sl.has(b) && !/^(?:const|kmol|mmol)$/.test(b)));
function vVrstico(b) {
  let k = 0;
  // Formula brez besed gre v ⟦k:…⟧ (v prevodu zadošča ⟦k⟧); oznake izrazov v njej ostanejo ⟨n⟩.
  const vFormuli = new Set();
  let s = b.kljuc.replace(MAT, (m) => {
    for (const x of m.matchAll(/⟨(\d+)⟩/g)) vFormuli.add(x[1]);
    return slovenska(m) ? m : `⟦${++k}:${m}⟧`;
  });
  const videni = new Set();
  s = s.replace(/⟨(\d+)⟩/g, (z, n) => {
    if (vFormuli.has(n) || videni.has(n)) return z;
    videni.add(n);
    const e = b.izrazi[n - 1] || "";
    return e ? `⟨${n}:${e.length > 48 ? `${e.slice(0, 46)}…` : e}⟩` : z;
  });
  return s.replace(/\r?\n/g, "⏎").trim();
}
export function izloci(datoteka, { brez = null } = {}) {
  return besedila(datoteka)
    .map((b, i) => ({ ...b, n: i + 1 }))
    .filter((b) => !brez?.has(b.kljuc))
    .map((b) => `${b.n}${b.mozna ? "?" : ""}|${vVrstico(b)}${b.mozna && b.pod ? `  ⟦${b.pod}⟧` : ""}`);
}

// ---------- preverjanje in slovar ----------
// Regularni izraz: prevod mora biti veljaven izraz z istim številom skupin.
function preveriVzorec(kljuc, prevod) {
  const m = /^\/(.+)\/([a-z]*)$/s.exec(prevod.trim());
  const skupin = (v) => new RegExp(`${v}|`).exec("").length;
  try {
    if (!m || skupin(m[1]) !== skupin(/^\/(.+)\/[a-z]*$/s.exec(kljuc)[1])) return { en: prevod, napake: ["regularni izraz ima drugo število skupin"], opozorila: [] };
    new RegExp(m[1], m[2]);
    return { en: prevod.trim(), napake: [], opozorila: [] };
  } catch (e) {
    return { en: prevod, napake: [e.message], opozorila: [] };
  }
}
const stevke = (s) => (s.replace(/⟨\d+(?::[^⟩]*)?⟩/g, " ").replace(/\{,\}/g, ".").replace(/(\d),(?=\d)/g, "$1.").match(/\d+(?:\.\d+)?/g) || []).sort().join(" ");
const znacke = (s) => (s.match(/<\/?[a-zA-Z][^\s>/]*/g) || []).sort().join(" ");
const prviOznake = (s) => [...new Set([...s.matchAll(/⟨(\d+)/g)].map((m) => m[1]))].sort();
export function preveriPrevod(kljuc, prevod, { prisilno = false, vzorec = false } = {}) {
  if (vzorec) return preveriVzorec(kljuc, prevod);
  const napake = [], opozorila = [];
  const formule = [...kljuc.matchAll(MAT)].map((m) => m[0]).filter((m) => !slovenska(m));
  const rabljene = new Set();
  let en = prevod.replace(/⟦(\d+)(?::[^⟧]*)?⟧/g, (z, k) => {
    const m = formule[k - 1];
    if (m === undefined) napake.push(`ni formule ${z}`);
    rabljene.add(Number(k));
    return m === undefined ? "" : `\u0001${k}\u0001`;
  });
  if (/[⟦⟧]/.test(en)) napake.push("ostal je znak ⟦ ali ⟧");
  for (let k = 1; k <= formule.length; k++) if (!rabljene.has(k)) napake.push(`manjka formula ⟦${k}⟧`);
  en = en.replace(/⟨(\d+):[^⟩]*⟩/g, "⟨$1⟩").replaceAll("⏎", "\n");
  en = en.replace(/(\d)\{,\}(?=\d)/g, "$1.").replace(/\u0001(\d+)\u0001/g, (_, k) => formulaEn(formule[k - 1]));
  // robovi so del kode (lepljenje nizov): enaki kot v izvirniku
  en = kljuc.match(/^\s*/)[0] + en.trim() + (kljuc.trim() ? kljuc.match(/\s*$/)[0] : "");
  const imaIzraze = prviOznake(kljuc), dobil = prviOznake(en);
  for (const n of dobil) if (!imaIzraze.includes(n)) napake.push(`neznan izraz ⟨${n}⟩`);
  for (const n of imaIzraze) if (!dobil.includes(n)) opozorila.push(`izpuščen izraz ⟨${n}⟩`);
  if ((en.match(/(?<!\\)\$/g) || []).length !== (kljuc.match(/(?<!\\)\$/g) || []).length) napake.push("število znakov $ se razlikuje");
  if (!prisilno && stevke(kljuc) !== stevke(en)) napake.push(`števila se razlikujejo: »${stevke(kljuc)}« / »${stevke(en)}« (če je prav, začni vrstico z »št!|«)`);
  if (znacke(kljuc) !== znacke(en)) napake.push(`oznake HTML se razlikujejo: ${znacke(kljuc)} / ${znacke(en)}`);
  if ((kljuc.match(/\n/g) || []).length !== (en.match(/\n/g) || []).length) opozorila.push("drugo število prelomov ⏎");
  if (/[čšžČŠŽ]/.test(en.replace(/⟨\d+⟩/g, ""))) opozorila.push(`šumnik: ${en.slice(0, 80)}`);
  if (en.trim() === "") napake.push("prazen prevod");
  return { en, napake, opozorila };
}
export function sestavi(datoteka, txt, { kljuci = null } = {}) {
  const vsa = kljuci || besedila(datoteka);
  const slovar = {};
  const napake = [], opozorila = [];
  const videni = new Set();
  for (const v of txt.split(/\r?\n/)) {
    if (!v.trim()) continue;
    const m = /^(\d+)([?!]*)\|(.*)$/.exec(v);
    if (!m) {
      napake.push(`vrstica brez številke: ${v.slice(0, 60)}`);
      continue;
    }
    const b = vsa[m[1] - 1];
    if (!b) {
      napake.push(`${m[1]}: te številke ni v izvirniku`);
      continue;
    }
    videni.add(b.kljuc);
    if (m[3].trim() === "=") continue; // oznaka ali enako: ostane
    const brezPod = b.mozna && b.pod ? m[3].replace(new RegExp(`\\s*⟦${b.pod.replace(/[.*+?^${}()|[\]\\]/g, "\\$&")}⟧\\s*$`), "") : m[3];
    const r = preveriPrevod(b.kljuc, brezPod, { prisilno: m[2].includes("!"), vzorec: b.pod === "vzorec" });
    napake.push(...r.napake.map((x) => `${m[1]}: ${x}`));
    opozorila.push(...r.opozorila.map((x) => `${m[1]}: ${x}`));
    if (!r.napake.length) slovar[b.kljuc] = r.en;
  }
  return { slovar, napake, opozorila, manjka: vsa.filter((b) => !videni.has(b.kljuc)) };
}
// Ključi ob izločanju (»vse« jih shrani): številke vrstic veljajo tudi, če se izvorna datoteka ali filter medtem spremeni.
const potKljucev = (mapa, f) => path.join(mapa, ".kljuci", `${imeDatoteke(relativna(f))}.json`);
function shranjeniKljuci(datoteka, prevod) {
  for (const m of [path.dirname(prevod), path.join(path.dirname(prevod), "..", "koda-in")]) if (fs.existsSync(potKljucev(m, datoteka))) return JSON.parse(fs.readFileSync(potKljucev(m, datoteka), "utf8"));
  return null;
}
export function zapisiSlovar(datoteka, slovar) {
  const c = potSlovarja(path.resolve(datoteka));
  fs.mkdirSync(path.dirname(c), { recursive: true });
  fs.writeFileSync(c, `${JSON.stringify(slovar, null, 0).replace(/","/g, '",\n"').replace(/^\{"/, '{\n"').replace(/"\}$/, '"\n}')}\n`);
}
// Deli iste datoteke (»ime@1«, »ime@2«) lahko sestavlja več prevajalcev hkrati: branje in zapis slovarja sta zaklenjena.
function dodajVSlovar(datoteka, novo) {
  const zaklep = path.join(os.tmpdir(), `evklid-slovar-${imeDatoteke(relativna(datoteka))}.zaklep`);
  for (let i = 0; i < 200; i++) {
    try {
      fs.mkdirSync(zaklep);
      break;
    } catch {
      Atomics.wait(new Int32Array(new SharedArrayBuffer(4)), 0, 0, 50); // po 10 s velja, da je prejšnji umrl
    }
  }
  try {
    zapisiSlovar(datoteka, { ...(beriSlovar(datoteka) || {}), ...novo });
  } finally {
    fs.rmSync(zaklep, { recursive: true, force: true });
  }
}
const beriSlovar = (f) => {
  try {
    return JSON.parse(fs.readFileSync(potSlovarja(path.resolve(f)), "utf8"));
  } catch {
    return null;
  }
};

// ---------- katere datoteke ----------
// Brez: skupni moduli (moduli.js NIKOLI), kalkulator (svoja nit), naloge iger (že dvojezične), slovarji tipkovnice, varnostni zaznavalnik.
const SKUPNI_BREZ = /^public\/(?:games\/subjects\/|tipkovnica|zvezek\/(?:besede|crkovanje)|i18n|vendor|zagon\.js|dotik\.js|prevod-kode\.js|sw\.js|nujno\.js|zacetek\.js|graph\/|settings-registry|regions|formula-data|dialects|mat\/govor|risbe-|our-paper|games\/topics|(?:[\w-]+\/)+sl\.js$)/;
export function datoteke() {
  const js = (m) => fs.readdirSync(path.join(KOREN, m), { recursive: true }).filter((f) => f.endsWith(".js")).map((f) => `${m}/${f.split(path.sep).join("/")}`).sort();
  const gen = [...js("server/practice/generators").filter((f) => !/\/exam-/.test(f)), "server/practice/rng.js", "server/practice/mesta.js"];
  const vse = js("public").filter((f) => !SKUPNI_BREZ.test(f));
  const po = (re) => vse.filter((f) => re.test(f));
  const sim = po(/^public\/sim\//), tri = po(/^public\/3d\//);
  const nar = ["public/sim/nar-data.js", "public/sim/bio-data.js", "public/sim/katalog.js"];
  const ostalo = vse.filter((f) => !sim.includes(f) && !tri.includes(f));
  return [...gen, ...nar, ...sim.filter((f) => !nar.includes(f)), ...tri, ...ostalo];
}
function dopolni() {
  const spomin = new Map();
  const vse = datoteke();
  for (const f of vse) for (const [k, v] of Object.entries(beriSlovar(path.join(KOREN, f)) || {})) if (!spomin.has(k)) spomin.set(k, v);
  let n = 0, d = 0;
  for (const f of vse) {
    const abs = path.join(KOREN, f);
    const star = beriSlovar(abs) || {};
    const nov = {};
    for (const b of besedila(abs)) {
      const v = star[b.kljuc] ?? spomin.get(b.kljuc);
      if (v !== undefined) nov[b.kljuc] = v;
    }
    // Ročno dodana kratka beseda, ki je izločanje ne ponudi (»SKS« → SAS, regularni izraz, »zap.«), ostane, dokler je še v kodi.
    const ostale = Object.keys(star).filter((k) => nov[k] === undefined);
    if (ostale.length) for (const k of ((v) => ostale.filter((x) => v.has(x)))(vsiKljuci(abs))) nov[k] = star[k];
    // Skupni gradniki (kit.js …) nimajo svojih besedil, izpisujejo pa tuja: prazen slovar vklopi prevod ob izpisu.
    const src = fs.readFileSync(abs, "utf8");
    const izpisuje = f.startsWith("public/") && /\.(?:textContent|innerText|placeholder|title|ariaLabel)\s*=|setAttribute\(|\.append\(|createTextNode|innerHTML|`[^`]*<[a-z]/.test(src);
    if (!Object.keys(nov).length && !izpisuje) continue;
    if (JSON.stringify(nov) === JSON.stringify(beriSlovar(abs))) continue;
    zapisiSlovar(abs, nov);
    n++;
    d += Object.keys(nov).length;
  }
  console.log(`dopolnjenih slovarjev ${n} (${d} besedil)`);
}

if (process.argv[1] === fileURLToPath(import.meta.url)) {
  const [ukaz, a, b] = process.argv.slice(2);
  if (ukaz === "izloci") {
    const txt = `${izloci(a).join("\n")}\n`;
    if (b) fs.writeFileSync(b, txt);
    else process.stdout.write(txt);
  } else if (ukaz === "sestavi") {
    const r = sestavi(a, fs.readFileSync(b, "utf8"), { kljuci: shranjeniKljuci(a, b) });
    for (const x of r.napake) console.log(`NAPAKA ${x}`);
    for (const x of r.opozorila) console.log(`opozorilo ${x}`);
    dodajVSlovar(a, r.slovar);
    console.log(`${relativna(a)}: ${Object.keys(r.slovar).length} besedil, napak ${r.napake.length}, brez vrstice ${r.manjka.length}${r.manjka.length ? " (ponovljena iz drugih datotek dopolni »dopolni«)" : ""}`);
    process.exitCode = r.napake.length ? 1 : 0;
  } else if (ukaz === "vse") {
    fs.mkdirSync(a, { recursive: true });
    const videni = new Set();
    const seznam = [];
    for (const f of datoteke()) {
      const abs = path.join(KOREN, f);
      const ze = beriSlovar(abs) || {}; // že prevedeno se ne prevaja znova
      const vrstice = izloci(abs, { brez: { has: (k) => videni.has(k) || ze[k] !== undefined } });
      const vsa = besedila(abs);
      for (const x of vsa) videni.add(x.kljuc);
      if (!vrstice.length) continue;
      fs.mkdirSync(path.join(a, ".kljuci"), { recursive: true });
      fs.writeFileSync(potKljucev(a, abs), JSON.stringify(vsa));
      // Velika datoteka gre v več delov »ime@1«, »ime@2« …: prevajalec vsakega zapiše naenkrat.
      const deli = [[]];
      let v = 0;
      for (const x of vrstice) {
        if (v > NAJVEC_DEL) deli.push([]), (v = 0);
        deli.at(-1).push(x);
        v += Buffer.byteLength(x) + 1;
      }
      deli.forEach((d, i) => {
        const ime = `${imeDatoteke(f)}${deli.length > 1 ? `@${i + 1}` : ""}`;
        const txt = `${d.join("\n")}\n`;
        fs.writeFileSync(path.join(a, `${ime}.txt`), txt);
        seznam.push([ime, Buffer.byteLength(txt), d.length]);
      });
    }
    if (b) {
      fs.mkdirSync(b, { recursive: true });
      let sv = [], vel = 0, n = 0;
      const zapri = () => sv.length && (fs.writeFileSync(path.join(b, `${String(++n).padStart(3, "0")}.txt`), `${sv.join("\n")}\n`), (sv = []), (vel = 0));
      for (const [ime, v] of seznam) {
        if (vel && vel + v > 165_000) zapri();
        sv.push(ime);
        vel += v;
      }
      zapri();
      console.log(`svežnjev ${n}`);
    }
    console.log(`datotek ${seznam.length}, vrstic ${seznam.reduce((s, x) => s + x[2], 0)}, ${Math.round(seznam.reduce((s, x) => s + x[1], 0) / 1024)} KB`);
  } else if (ukaz === "sestavi-vse") {
    let n = 0, slabih = 0;
    for (const f of fs.readdirSync(a).filter((x) => x.endsWith(".txt"))) {
      const abs = path.join(KOREN, `${f.slice(0, -4).replace(/@\d+$/, "").replaceAll("__", "/")}.js`);
      const r = sestavi(abs, fs.readFileSync(path.join(a, f), "utf8"), { kljuci: shranjeniKljuci(abs, path.join(a, f)) });
      for (const x of r.napake) console.log(`${f}: ${x}`);
      slabih += r.napake.length;
      dodajVSlovar(abs, r.slovar);
      n++;
    }
    console.log(`sestavljenih ${n}, napačnih vrstic ${slabih}`);
    dopolni();
  } else if (ukaz === "dopolni") dopolni();
  else if (ukaz === "preveri") {
    // Slovenska in angleška naloga istega semena: ista števila, isti pravi odgovor. Izpiše naloge, ki bi ostale slovenske.
    const { GENERATORS, generateTask } = await import("../../server/practice/index.js");
    const { naloziAngleske } = await import("../../server/practice/naloga-en.js");
    await naloziAngleske();
    const slabi = new Map(), ponovitev = Number(a) || 6;
    let n = 0;
    console.error = (x) => { const k = String(x).replace(/ \(raven.*?\)/, ""); slabi.set(k, (slabi.get(k) || 0) + 1); };
    for (const g of GENERATORS.filter((x) => !x.langs && !/^exam-/.test(x.id)))
      for (const t of g.topics.slice(0, 2)) for (let r = 1; r <= 3; r++) for (let s = 1; s <= ponovitev; s++) n += generateTask(t, r, s * 7919 + r, "en-GB", g.maxYear ?? null, g.id) ? 1 : 0;
    for (const [k, v] of slabi) console.log(`${v}× ${k}`);
    console.log(`nalog ${n}, neujemanj ${[...slabi.values()].reduce((x, y) => x + y, 0)}`);
    process.exitCode = slabi.size ? 1 : 0;
  }
  else if (ukaz === "stanje") {
    let m = 0, v = 0;
    for (const f of datoteke()) {
      const s = beriSlovar(path.join(KOREN, f)) || {};
      const vsa = besedila(path.join(KOREN, f)).filter((x) => !x.mozna);
      const brez = vsa.filter((x) => s[x.kljuc] === undefined).length;
      m += brez;
      v += vsa.length;
      if (brez) console.log(`${brez}/${vsa.length} ${f}`);
    }
    console.log(`neprevedenih ${m} od ${v}`);
  } else console.log(fs.readFileSync(fileURLToPath(import.meta.url), "utf8").split("\n").slice(1, 9).join("\n"));
}
