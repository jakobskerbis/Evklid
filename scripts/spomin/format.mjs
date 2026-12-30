// Oblika zapisov projektnega spomina (j, 30. 12. 2026): glava YAML (preprosta podmnožica, ki jo bere tudi Obsidian)
// in telo Markdown. Brez odvisnosti, da teče tudi v novi niti pred `npm install`.

export const STANJA = ["PREDLAGANO", "ČAKA NA ODOBRITEV", "ODOBRENO", "VELJAVNO", "NADOMEŠČENO", "PREKLICANO", "ZAVRNJENO", "POSKUSNO"];
// Stanja, v katerih odločitev zdaj zavezuje niti.
export const ZAVEZUJE = ["ODOBRENO", "VELJAVNO", "POSKUSNO"];
// Odobritev, združitev, objava in preverjanje so štiri različne stvari. PRAVILO DELA nima kode, ki bi jo objavili.
export const IZVEDBE = ["NI ZAČETO", "V IZVEDBI", "PR ODPRT", "ZDRUŽENO", "OBJAVLJENO", "PREVERJENO V PRODUKCIJI", "BLOKIRANO", "PRAVILO DELA", "NEPREVERJENO"];
export const VRSTE = ["polna", "kratka"];
// Teme so razdelki strani Navodila (vrstni red velja tudi tam).
export const TEME = [
  "Odločanje in združevanje", "Kakovost in pregledi", "Matematika in preverjanje", "Inštruktor", "Vsebina", "Videz in uporaba",
  "Objava", "Denar in stroški", "Pilot", "Poročanje", "Zasebnost in varnost", "Prednost in zamrznitve", "Razvojna orodja", "Koda in zgradba",
];
export const SEZNAMI = ["aliases", "dokazi", "pravila", "nadomesca", "nadomescena_z", "izjema_od", "povezane", "pr", "issues", "commiti", "datoteke", "tags"];
export const POLJA = [
  "id", "naslov", "vrsta", "stanje", "izvedba", "tema", "podrocje", "nastalo", "velja_od", "spremenjeno", "lastnik", "predlagal", "potrdil",
  "odobritev", "vir", "dokazi", "pravila", "nadomesca", "nadomescena_z", "izjema_od", "povezane", "pr", "issues", "commiti", "datoteke",
  "kljuc", "navodilo", "razlaga", "pregled_ob", "odtis", "aliases", "tags",
];
export const OBVEZNA = ["id", "naslov", "vrsta", "stanje", "izvedba", "tema", "podrocje", "nastalo", "velja_od", "spremenjeno", "lastnik", "predlagal", "potrdil", "odobritev", "vir"];
export const RAZDELKI_ADR = ["Kontekst", "Odločitev", "Razlog", "Možnosti, ki niso bile izbrane", "Koristi, tveganja in posledice", "Preverjanje"];
export const NEPREVERJENO = "NEPREVERJENO";

const odcitaj = (v) => {
  const t = v.trim();
  if (/^"(?:[^"\\]|\\.)*"$/.test(t)) return JSON.parse(t);
  if (/^'.*'$/.test(t)) return t.slice(1, -1).replace(/''/g, "'");
  return t;
};

// Razdeli »a, "b, c", d« na vejicah zunaj narekovajev.
function razdeli(t) {
  const out = [];
  let zdaj = "", v = false;
  for (let i = 0; i < t.length; i++) {
    const c = t[i];
    if (c === "\\" && v) { zdaj += c + (t[++i] ?? ""); continue; }
    if (c === '"') v = !v;
    if (c === "," && !v) { out.push(zdaj); zdaj = ""; continue; }
    zdaj += c;
  }
  out.push(zdaj);
  return out.map(odcitaj).filter((x) => x !== "");
}

export function razcleni(besedilo) {
  const b = besedilo.replace(/^\uFEFF/, "").replace(/\r\n/g, "\n");
  const m = b.match(/^---\n([\s\S]*?)\n---\n?/);
  if (!m) return { meta: {}, telo: b, brezGlave: true };
  const meta = {};
  let zadnji = null;
  for (const vrsta of m[1].split("\n")) {
    const el = vrsta.match(/^\s+-\s+(.*)$/) || vrsta.match(/^-\s+(.*)$/);
    if (el && zadnji) { if (!Array.isArray(meta[zadnji])) meta[zadnji] = []; meta[zadnji].push(odcitaj(el[1])); continue; }
    const k = vrsta.match(/^([\p{L}_][\p{L}\p{N}_-]*):\s*(.*)$/u);
    if (!k) continue;
    zadnji = k[1];
    const v = k[2].trim();
    meta[zadnji] = /^\[.*\]$/.test(v) ? razdeli(v.slice(1, -1)) : odcitaj(v);
  }
  for (const s of SEZNAMI) if (typeof meta[s] === "string") meta[s] = meta[s] ? [meta[s]] : [];
  return { meta, telo: b.slice(m[0].length) };
}

// Narekovaji, kadar bi YAML vrednost razumel drugače (Obsidian zavrne »: « in # v goli vrednosti).
function napisi(v, vSeznamu = false) {
  const t = String(v).replace(/\s*\n\s*/g, " ").trim();
  if (t === "" || /[:#"'\\{}[\]&*!|>%@`]/.test(t) || (vSeznamu && t.includes(",")) || /^[-?\d]/.test(t) || /^(true|false|null|yes|no|da|ne)$/i.test(t)) return JSON.stringify(t);
  return t;
}

export function sestavi(meta, telo, vrstniRed = POLJA) {
  const kljuci = [...vrstniRed.filter((k) => k in meta), ...Object.keys(meta).filter((k) => !vrstniRed.includes(k))];
  const vrstice = [];
  for (const k of kljuci) {
    const v = meta[k];
    if (v === undefined || v === null || (Array.isArray(v) && !v.length) || v === "") continue;
    vrstice.push(Array.isArray(v) ? `${k}: [${v.map((x) => napisi(x, true)).join(", ")}]` : `${k}: ${/^\d{4}-\d{2}-\d{2}(T[\d:]+Z)?$/.test(v) ? v : napisi(v)}`);
  }
  return `---\n${vrstice.join("\n")}\n---\n${telo.replace(/^\n+/, "").replace(/\s+$/, "")}\n`;
}

// Razdelki »## Naslov« v telesu: Map naslov → besedilo (brez naslova). Pred prvim razdelkom je ključ "".
export function razdelki(telo) {
  const out = new Map([["", ""]]);
  let k = "", koda = false;
  for (const v of telo.replace(/\r\n/g, "\n").split("\n")) {
    if (/^```/.test(v)) koda = !koda;
    const m = !koda && v.match(/^## (.+?)\s*$/);
    if (m) { k = m[1]; if (!out.has(k)) out.set(k, ""); continue; }
    out.set(k, out.get(k) + v + "\n");
  }
  for (const [a, b] of out) out.set(a, b.trim());
  return out;
}

// Besedilo polja ne sme odpreti razdelka ali ograje kode: naslednje branje bi razdelke za njim pogoltnilo.
export const ocisti = (t) => String(t).replace(/\r\n?/g, "\n").replace(/^(\s*)(?:`{3,}|~{3,})/gm, "$1'''").replace(/^#{1,2}(?=\s)/gm, "###");
// Strogo naraščajoč čas spremembe, da ima vsaka različica istega zapisa svoje mesto v zaporedju (natančnost je minuta).
export const casPo = (prej, zdaj = zdajUtc()) => (prej && String(prej) >= zdaj ? zdajUtc(new Date(Date.parse(prej) + 6e4)) : zdaj);

export const zdajUtc = (d = new Date()) => d.toISOString().slice(0, 16) + "Z";
export const slug = (s) => s.normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase().replace(/đ/g, "d").replace(/[^a-z0-9]+/g, "-").replace(/^-|-$/g, "").slice(0, 80).replace(/-$/, "");
export const datumSl = (d) => { const m = String(d || "").match(/^(\d{4})-(\d{2})-(\d{2})/); return m ? `${+m[3]}. ${+m[2]}. ${m[1]}` : String(d || NEPREVERJENO); };
export const celica = (s) => String(s ?? "").replace(/[\\|]/g, "\\$&").replace(/\s+/g, " ").trim();

// Repozitorij je javen: teh vzorcev ne sme biti v nobenem zapisu (ključi, žetoni, e-naslovi, telefonske številke).
const TAJNO = [
  [/\bsk-(?:ant-|proj-)?[A-Za-z0-9_-]{16,}/, "ključ API"],
  [/\b(?:sk|rk|pk|whsec)_(?:live_|test_)?[A-Za-z0-9]{16,}/, "ključ Stripe"],
  [/\b(?:ghp|gho|ghs|ghu|github_pat)_[A-Za-z0-9_]{20,}/, "žeton GitHub"],
  [/\bAKIA[0-9A-Z]{16}\b/, "ključ AWS"],
  [/\bre_[A-Za-z0-9]{8,}_[A-Za-z0-9]{10,}/, "ključ Resend"],
  [/\bAIza[0-9A-Za-z_-]{30,}/, "ključ Google"],
  [/\beyJ[A-Za-z0-9_-]{15,}\.[A-Za-z0-9_-]{10,}/, "žeton JWT"],
  [/-----BEGIN [A-Z ]*PRIVATE KEY-----/, "zasebni ključ"],
  [/\brnd_[A-Za-z0-9]{12,}/, "ključ Render"],
  [/\bBearer\s+[A-Za-z0-9._~+/-]{16,}/i, "žeton Bearer"],
  [/\bglpat-[A-Za-z0-9_-]{12,}/, "žeton GitLab"],
  [/\bxox[abeprs]-[A-Za-z0-9-]{10,}/, "žeton Slack"],
  [/\b[a-z][a-z0-9+]*:\/\/[^\s:/@]+:[^\s@/]{3,}@/i, "geslo v naslovu"],
  [/(?<![A-Za-z])(?:geslo|password|passwd|secret|api[_-]?key|token)["']?\s*(?:=\s*["']?|:\s*["']|:\s*(?=[^\s"'`,;)]*\d))(?!process\.env|\$|\.\.\.|<|\*|…)[^\s"'`,;)]{8,}/i, "geslo ali skrivnost"],
  [/\b[A-Z][A-Z_]*(?:TOKEN|KEY|SECRET|PASS(?:WORD)?)\s*[=:]\s*["']?(?=[^\s"'`]*\d)[A-Za-z0-9+/_.~-]{12,}|\b(?:TOKEN|KEY)\s*=\s*["']?(?=[^\s"'`]*\d)[A-Za-z0-9+/_.~-]{12,}/, "skrivnost v spremenljivki okolja"],
  [/(?<![\w./%+-])(?!git@)[A-Za-z0-9._%+-]+@(?!example\.|anthropic\.com|evklid\.app|users\.noreply\.|\d+x\.)[A-Za-z0-9-]+(?:\.[A-Za-z0-9-]+)*\.[A-Za-z]{2,}\b/, "e-poštni naslov"],
  [/(?<![\d.#-])(?:\+386|00386)[\s\d/-]{8,}|(?<![\w.#/-])\(?0(?:31|40|41|51|64|65|68|69|70|71)\)?(?:[ /-]{0,2}\d){6}(?!\w)/, "telefonska številka"],
];
export function tajno(besedilo) {
  return TAJNO.filter(([re]) => re.test(besedilo)).map(([, ime]) => ime);
}
