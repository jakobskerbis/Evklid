// Delovni zapisi niti na živi veji: docs/wiki/spomin/niti/<nit>.md. Zapis je edino, iz česar lahko nit po izgubi pogovora
// nadaljuje, zato vsako dejstvo dobi čas, stanje Gita pa ukaz prebere sam.
import { razcleni, sestavi, razdelki, slug, zdajUtc, ocisti, tajno } from "./format.mjs";
import { VEJA, beri, beriMapo, git, ref, zapisiNaVejo } from "./ziva-veja.mjs";

export const NITI = "docs/wiki/spomin/niti";
export const ARHIV = `${NITI}/arhiv`;
const DNEVNIK = `${ARHIV}/dnevnik`; // posebna mapa, da nit »X dnevnik« ne trči z dnevnikom niti »X«
export const STANJA_NITI = ["DEJAVNA", "ČAKA NA J", "BLOKIRANA", "PREMOR", "KONČANA"];
export const ZASTARI_UR = 48;
const POLJA_NITI = ["nit", "stanje", "profil", "podrocje", "lastnik", "veja", "commit", "pr", "adr", "rok", "zacetek", "posodobljeno", "prebral"];
// Zamenjaj = eno samo trenutno besedilo; dodaj = dnevnik s časi (najnovejše zgoraj); odprto = seznam, ki ga --reseno krajša.
export const RAZDELKI = [
  ["Naročilo", "zamenjaj", "narocilo"], ["Merila uspeha", "zamenjaj", "merila"], ["Obseg in meje", "zamenjaj", "obseg"],
  ["Zdaj", "zamenjaj", "zdaj"], ["Naslednji korak", "zamenjaj", "naslednji"],
  ["Čaka j", "odprto", "caka"], ["Blokade", "odprto", "blokada"], ["Odprta vprašanja", "odprto", "vprasanje"], ["Neizvedeno in znane napake", "odprto", "odprto"],
  ["Navodila j v tej niti", "dodaj", "navodilo"], ["Odobritve", "dodaj", "odobritev"], ["Opravljeno", "dodaj", "opravljeno"],
  ["Testi", "dodaj", "test"], ["Neuspeli poskusi", "dodaj", "poskus"], ["Ugotovitve", "dodaj", "ugotovitev"],
  ["Neshranjene spremembe", "zamenjaj", "neshranjeno"],
];
const NAJVEC = 25;
export const potNiti = (ime) => `${NITI}/${slug(ime)}.md`;

export function stanjeGita(koren) {
  const x = (...a) => git(koren, a, { dovoli: true }).izpis.trim();
  const veja = x("branch", "--show-current") || "(ločen HEAD)";
  const spremenjene = git(koren, ["status", "--porcelain", "--untracked-files=normal"], { dovoli: true }).izpis.split("\n").filter(Boolean).map((v) => v.slice(3));
  const neposlani = Number(x("rev-list", "--count", "@{upstream}..HEAD") || NaN);
  return { veja, commit: x("rev-parse", "--short=12", "HEAD"), spremenjene, neposlani };
}

const vrstice = (t) => (t ? t.split(/\n(?=- )/).map((v) => v.trim()).filter(Boolean) : []);

// Čista funkcija: staro besedilo zapisa + vnosi → novo besedilo in odrezani stari vnosi za arhiv.
export function posodobi(staro, ime, vnosi, { cas = zdajUtc(), git: g } = {}) {
  const { meta, telo } = staro ? razcleni(staro) : { meta: { nit: ime, stanje: "DEJAVNA", profil: "A", zacetek: cas.slice(0, 10) }, telo: "" };
  const r = razdelki(telo);
  const arhiv = [];
  for (const [naslov, nacin, kljuc] of RAZDELKI) {
    const v = [].concat(vnosi[kljuc] ?? []).filter((x) => x !== undefined && String(x).trim() !== "").map(ocisti);
    if (!v.length) continue;
    if (nacin === "zamenjaj") { r.set(naslov, v.length > 1 ? v.map((x) => `- ${x}`).join("\n") : String(v[0])); continue; }
    const zdaj = vrstice(r.get(naslov));
    const novi = v.map((x) => `- ${cas.replace("T", " ")}: ${String(x).replace(/\s*\n\s*/g, " ")}`);
    const brezCasa = (x) => x.replace(/^- [\d-]+ [\d:]+Z: /, "");
    // Dnevnik primerja samo z zadnjim vnosom: »zelen, rdeč, zelen« so trije dogodki. Odprte vrstice se ne podvajajo nikoli.
    const primerjaj = nacin === "dodaj" ? zdaj.slice(0, 1) : zdaj;
    const vsi = [...novi.filter((n) => !primerjaj.some((s) => brezCasa(s) === brezCasa(n))).reverse(), ...zdaj];
    if (nacin === "dodaj" && vsi.length > NAJVEC) arhiv.push(`### ${naslov}`, ...vsi.splice(NAJVEC));
    r.set(naslov, vsi.join("\n"));
  }
  const neujeto = [];
  for (const iskano of [].concat(vnosi.reseno ?? [])) {
    if (!String(iskano).trim()) throw new Error("NEVELJAVNO\n--reseno je prazen: napiši del vrstice, ki je rešena");
    // Najprej cela vrstica, nato cele besede (»PR 64« ni »PR 646«), nazadnje del besedila.
    const kaj = String(iskano).trim().toLowerCase(), cista = (v) => v.replace(/^- [\d-]+ [\d:]+Z: /, "").toLowerCase();
    const beseda = new RegExp(`(?<![\\p{L}\\p{N}])${kaj.replace(/[.*+?^${}()|[\]\\]/g, "\\$&")}(?![\\p{L}\\p{N}])`, "u");
    const odprte = RAZDELKI.filter(([, nacin]) => nacin === "odprto").flatMap(([naslov]) => vrstice(r.get(naslov)));
    const ujeti = [(v) => cista(v) === kaj, (v) => beseda.test(cista(v)), (v) => !/\d$/.test(kaj) && cista(v).includes(kaj)].map((f) => odprte.filter(f)).find((l) => l.length) || [];
    if (new Set(ujeti.map(cista)).size > 1) throw new Error(`NEVELJAVNO\n--reseno »${iskano}« ustreza več vrsticam, navedi daljši del ene:\n${ujeti.join("\n")}`);
    let n = 0;
    for (const [naslov, nacin] of RAZDELKI) {
      if (nacin !== "odprto") continue;
      const ostane = [];
      for (const v of vrstice(r.get(naslov))) {
        if (!ujeti.includes(v)) { ostane.push(v); continue; }
        n++;
        r.set("Opravljeno", [`- ${cas.replace("T", " ")}: rešeno (${naslov.toLowerCase()}): ${v.replace(/^- /, "")}`, ...vrstice(r.get("Opravljeno"))].join("\n"));
      }
      r.set(naslov, ostane.join("\n"));
    }
    if (!n) neujeto.push(iskano);
  }
  for (const k of ["stanje", "profil", "podrocje", "lastnik", "rok"]) if (vnosi[k]) meta[k] = [].concat(vnosi[k])[0];
  if (vnosi.adr) meta.adr = [...new Set([].concat(meta.adr || [], vnosi.adr))];
  if (vnosi.pr) {
    // Polje pr so samo številke: »#12 združen« pregledi iščejo kot PR z imenom »12 združen« in ga ne najdejo nikoli.
    const slab = [].concat(vnosi.pr).find((x) => !/^#?\d+$/.test(String(x).trim()));
    if (slab !== undefined) throw new Error(`NEVELJAVNO\n--pr »${slab}«: napiši samo številko; kaj se je s PR zgodilo, sodi v --opravljeno ali --test`);
    meta.pr = [...new Set([].concat(meta.pr || [], vnosi.pr).flatMap((x) => [...String(x).matchAll(/^\s*(\d+)|#(\d+)/g)].map((m) => m[1] || m[2])))];
  }
  if (g) {
    meta.veja = g.veja; meta.commit = g.commit;
    const n = g.spremenjene.length;
    if (g.tuja) r.set("Neshranjene spremembe", "NEPREVERJENO: zapis je naredila druga nit, delovne mape te niti ne vidi.");
    else r.set("Neshranjene spremembe", [
      n ? `${n} datotek ni v commitu in jih izguba vsebnika izbriše: ${g.spremenjene.slice(0, 15).map((f) => `\`${f}\``).join(", ")}${n > 15 ? " …" : ""}` : "Delovna mapa je čista.",
      Number.isNaN(g.neposlani) ? "Veja nima oddaljene veje: commiti so samo lokalni." : g.neposlani ? `${g.neposlani} commitov še ni na GitHubu.` : "",
    ].filter(Boolean).join(" "));
  }
  meta.posodobljeno = cas;
  const teloN = `# ${meta.nit}\n\n` + RAZDELKI.filter(([n]) => r.get(n)).map(([n]) => `## ${n}\n\n${r.get(n)}`).concat([...r].filter(([n, v]) => n && v && !RAZDELKI.some(([x]) => x === n)).map(([n, v]) => `## ${n}\n\n${v}`)).join("\n\n");
  return { besedilo: sestavi(meta, teloN, POLJA_NITI), arhiv, neujeto };
}

export function preglejZapis(besedilo) {
  const { meta, telo } = razcleni(besedilo);
  const r = razdelki(telo);
  const n = [];
  if (!STANJA_NITI.includes(meta.stanje)) n.push(`neveljavno stanje »${meta.stanje}« (dovoljena: ${STANJA_NITI.join(", ")})`);
  if (meta.stanje !== "KONČANA" && !r.get("Naslednji korak")) n.push("manjka naslednji korak (--naslednji)");
  if (meta.stanje !== "KONČANA" && !r.get("Naročilo")) n.push("manjka naročilo (--narocilo)");
  for (const t of tajno(besedilo)) n.push(`vsebuje ${t}: repozitorij je javen, zapis je zavrnjen`);
  return n;
}

const enako = (a, b) => [a, b].map((x) => String(x).normalize("NFC").trim().replace(/\s+/g, " ").toLowerCase()).reduce((x, y) => x === y);
// Obstoječi zapis niti na dani konici: dejaven ali v arhivu. Dve različni imeni z isto datoteko se ne smeta prepisati.
function najdi(koren, r, ime) {
  for (const pot of [potNiti(ime), `${ARHIV}/${slug(ime)}.md`]) {
    const besedilo = beri(koren, r, pot);
    if (besedilo === null) continue;
    const { meta } = razcleni(besedilo);
    if (!enako(meta.nit, ime)) throw new Error(`NEVELJAVNO\n${pot} pripada niti »${meta.nit}«: uporabi natanko to ime ali svojo nit poimenuj drugače`);
    return { pot, besedilo, arhiv: pot.startsWith(ARHIV) };
  }
  return null;
}

// Zabeleži samo, do kdaj je nit prebrala odločitve. Ničesar drugega ne spremeni: stanje Gita v zapisu je sled dela, ki ga
// svež klon še nima, čas zadnjega zapisa pa pove, kako star je.
export function prebrano(koren, ime, cas) {
  return zapisiNaVejo(koren, (konica) => {
    const z = najdi(koren, konica, ime);
    if (!z) return { spremembe: new Map(), rezultat: {} };
    const { meta, telo } = razcleni(z.besedilo);
    return { spremembe: new Map([[z.pot, sestavi({ ...meta, prebral: cas }, telo, POLJA_NITI)]]), rezultat: { pot: z.pot } };
  }, () => `Spomin: ${ime} je prebrala odločitve`);
}

export function zapisi(koren, ime, vnosi) {
  // --veja: zapis za DRUGO nit (njene delovne mape ne vidim); brez nje velja stanje moje mape.
  const veja = [].concat(vnosi.veja ?? [])[0];
  const g = veja ? { tuja: true, veja, commit: git(koren, ["ls-remote", "origin", `refs/heads/${veja}`], { dovoli: true }).izpis.slice(0, 12) || "NEPREVERJENO", spremenjene: [], neposlani: 0 } : stanjeGita(koren);
  const cas = zdajUtc();
  return zapisiNaVejo(koren, (konica) => {
    const staro = najdi(koren, konica, ime);
    const { besedilo, arhiv, neujeto } = posodobi(staro?.besedilo ?? null, ime, vnosi, { cas, git: g });
    const napake = preglejZapis(besedilo);
    // Zadnja varovalka: noben razdelek starega zapisa ne sme izginiti (seznam odprtih stvari izprazni samo --reseno).
    if (staro) { const n = razdelki(razcleni(besedilo).telo), odprti = vnosi.reseno ? RAZDELKI.filter(([, x]) => x === "odprto").map(([x]) => x) : []; for (const [k, v] of razdelki(razcleni(staro.besedilo).telo)) if (k && v && !n.get(k) && !odprti.includes(k)) napake.push(`zapis bi izgubil razdelek »${k}«`); }
    if (napake.length) throw new Error(`NEVELJAVNO\n${napake.join("\n")}`);
    const koncana = razcleni(besedilo).meta.stanje === "KONČANA";
    const pot = koncana ? `${ARHIV}/${slug(ime)}.md` : potNiti(ime);
    const spremembe = new Map([[pot, besedilo]]);
    if (staro && staro.pot !== pot) spremembe.set(staro.pot, null);
    if (arhiv.length) {
      const ap = `${DNEVNIK}/${slug(ime)}.md`;
      spremembe.set(ap, `${(beri(koren, konica, ap) ?? `# ${ime}: starejši vnosi\n`).trimEnd()}\n\n## Prestavljeno ${cas.slice(0, 10)}\n\n${arhiv.join("\n")}\n`);
    }
    return { spremembe, rezultat: { pot, besedilo, neujeto } };
  }, () => `Spomin: ${ime}`);
}

export function vseNiti(koren, r = ref(VEJA)) {
  return [...beriMapo(koren, r, NITI)].filter(([p]) => !p.startsWith(`${ARHIV}/`)).map(([pot, b]) => ({ pot, ...razcleni(b), razdelki: razdelki(razcleni(b).telo) })).filter((z) => z.meta.nit);
}
export function najdiNit(koren, ime) {
  const z = najdi(koren, ref(VEJA), ime);
  if (!z) return null;
  const { meta, telo } = razcleni(z.besedilo);
  return { pot: z.pot, meta, telo, razdelki: razdelki(telo), arhiv: z.arhiv };
}
export const zastarela = (z, zdaj = Date.now()) => z.meta.stanje === "DEJAVNA" && zdaj - Date.parse(z.meta.posodobljeno) > ZASTARI_UR * 3600e3;
