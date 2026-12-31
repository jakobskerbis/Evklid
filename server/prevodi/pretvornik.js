// Prevod besedil v izvorni kodi JS (naročilo j, 30. 12. 2026: »Naj bo prevod vsega v angleščino prioriteta«).
// Slovenski moduli ostanejo edini vir; angleška različica nastane iz njih in slovarja (server/prevodi/en/koda/<pot>.json).
// Zakaj tako: brez podvojene kode in brez sprememb v modulih, ki jih urejajo druge niti. Modul brez slovarja je nespremenjen.
//   - predloga `Masa je ${m} kg` ima v slovarju ključ »Masa je ⟨1⟩ kg«; izrazi se izračunajo v istem vrstnem redu,
//   - navaden niz zamenjamo v kodi samo, če zanesljivo ni ključ ali oznaka; sicer ostane slovenski in se prevede ob
//     izpisu (public/prevod-kode.js: vstavljen izraz v predlogi, join, textContent …), zato se logika nikoli ne spremeni,
//   - koda, ki bere besedilo z zaslona (vodeni poskusi): regularni izraz ima v slovarju ključ »/S propipeto si/« z angleškim
//     izrazom, niz gre skozi kotNaZaslonu(niz) (public/sim/kot-na-zaslonu.js). Test: test/jezik/koda-bere-zaslon.test.js.
// Orodje za prevajalce: scripts/prevodi/koda.mjs. Testi: test/vsebina/prevod-kode.test.js.
import { parse } from "acorn";

export const RAZLICICA = 3; // del predpomnilnika prevedenih modulov (server/prevodi/moduli.js)
const IME = "ŧ";

const PRIMERJAVE = new Set(["===", "!==", "==", "!=", "in"]);
// Klici, katerih nizi so oznake, ne besedilo.
const OZNAKE = new Set(
  `includes indexOf lastIndexOf startsWith endsWith has get delete querySelector querySelectorAll getElementById getElementsByClassName
  createElement createElementNS addEventListener removeEventListener closest matches getAttribute hasAttribute removeAttribute toggleAttribute
  toggle contains split match matchAll test getItem setItem removeItem getContext getPropertyValue setProperty localeCompare
  toLocaleLowerCase toLocaleUpperCase toLocaleString toLocaleDateString normalize postMessage prepare require import fetch exec log warn error`.split(/\s+/),
);
const NA_PLATNO = new Set(["fillText", "strokeText", "measureText"]);
const DOM_LASTNOSTI = new Set(["textContent", "innerText", "title", "placeholder", "ariaLabel", "alt"]);
const DOM_ATRIBUTI = new Set(["aria-label", "title", "placeholder", "alt", "aria-description", "aria-roledescription", "aria-valuetext", "data-tip"]);
const DOM_KLICI = new Set(["append", "prepend", "replaceChildren", "createTextNode", "before", "after"]);
const BESEDILNI_KLJUCI = new Set(["label", "title", "aria-label", "ariaLabel", "placeholder", "hint", "desc", "opis", "namig", "napis", "naslov", "text", "besedilo", "alt"]);
// Lastnosti in klici, katerih nizi so oznake (id teme, slog, naslov), tudi če so iz več besed.
const KLJUCI_OZNAK = new Set("id ids type kind topic topics subject path cls class className style css href src url tag icon ikona fill stroke color barva font key method headers unitId".split(" "));
const KLICI_OZNAK = /(?:Ids?|^topics?|^teme?|^pathOf)$/;
const KOT_NA_ZASLONU = "kotNaZaslonu"; // public/sim/kot-na-zaslonu.js: koda, ki bere besedilo z zaslona, ga išče prevedenega
const PREDPONE = "ŧŧ"; // ime pomožnega uvoza

const jeNiz = (n) => n?.type === "Literal" && typeof n.value === "string";
const jePredloga = (n) => n?.type === "TemplateLiteral";
const imeKlica = (n) => (n?.type === "MemberExpression" && !n.computed ? n.property.name : n?.type === "Identifier" ? n.name : null);
const lastnost = (n) => (n?.type === "MemberExpression" ? (n.computed ? (jeNiz(n.property) ? n.property.value : null) : n.property.name) : null);

function* otroci(n) {
  for (const k in n) {
    if (k === "type" || k === "start" || k === "end") continue;
    const v = n[k];
    if (Array.isArray(v)) {
      for (const x of v) if (x && typeof x.type === "string") yield [x, k];
    } else if (v && typeof v.type === "string") yield [v, k];
  }
}
export const razcleni = (src) => parse(src, { ecmaVersion: "latest", sourceType: "module", allowHashBang: true });

// X[0].toUpperCase() + X.slice(1) → X (ali null)
const prvaVelika = (a, b, src) => {
  if (a?.type !== "CallExpression" || !/^to(?:Locale)?UpperCase$/.test(imeKlica(a.callee) || "") || b?.type !== "CallExpression" || !["slice", "substring"].includes(imeKlica(b.callee))) return null;
  if (b.arguments.length !== 1 || b.arguments[0].value !== 1) return null;
  const x = a.callee.object;
  const vir = x?.type === "MemberExpression" && x.computed && x.property.value === 0 ? x.object : x?.type === "CallExpression" && imeKlica(x.callee) === "charAt" && (x.arguments[0]?.value ?? 0) === 0 ? x.callee.object : null;
  if (!vir) return null;
  return src.slice(vir.start, vir.end) === src.slice(b.callee.object.start, b.callee.object.end) ? vir : null;
};

/** Besedila v kodi: { predloge: [{ node, kljuc, izrazi }], nizi: [{ node, kljuc, neposredno, oznaka }], ast … } */
export function analiziraj(src, { streznik = false } = {}) {
  const ast = razcleni(src);
  const kljuci = new Set(); // imena lastnosti in spremenljivk: niz z istim imenom je lahko ključ
  const primerjani = new Set();
  const predloge = [];
  const nizi = [];
  const vzorci = []; // regularni izrazi: ključ v slovarju je /vzorec/zastavice (koda, ki preizkuša prevedeno besedilo)
  const preizkusi = []; // pogoji na začetku, koncu ali vzorcu niza: x.startsWith("dan"), /na$/.test(x)
  const popravki = []; // { start, end, vrsta, … } ne glede na slovar: ločila, ponori, uvozi

  // Sestavi ključ predloge iz delov: niz ali izraz.
  const izDelov = (node, deli) => {
    const izrazi = [];
    let kljuc = "";
    for (let i = 0; i < deli.length; i++) {
      const d = deli[i];
      if (typeof d === "string") {
        kljuc += d;
        continue;
      }
      let j = i + 1;
      while (deli[j] === "") j++;
      const v = typeof deli[j] === "object" ? prvaVelika(d, deli[j], src) : null;
      izrazi.push(v ? { node: v, velika: true } : { node: d });
      kljuc += `⟨${izrazi.length}⟩`;
      if (v) i = j;
    }
    return { node, kljuc, izrazi };
  };
  const deliPredloge = (n) => n.quasis.flatMap((q, i) => (i < n.expressions.length ? [q.value.cooked ?? "", n.expressions[i]] : [q.value.cooked ?? ""]));
  // Veriga »"a" + x + `b ${c}`« kot ena predloga; seštevanje pred prvim nizom ostane en izraz.
  const verigaPlus = (n) => {
    const cleni = [];
    let x = n;
    while (x.type === "BinaryExpression" && x.operator === "+") {
      cleni.unshift(x.right);
      x = x.left;
    }
    cleni.unshift(x);
    const prvi = cleni.findIndex((c) => jeNiz(c) || jePredloga(c));
    if (prvi < 0) return null;
    const deli = [];
    if (prvi === 1) deli.push(cleni[0]);
    else if (prvi > 1) {
      // vozlišče, ki pokriva člene pred prvim nizom
      let y = n;
      for (let k = cleni.length - 1; k >= prvi; k--) y = y.left;
      deli.push(y);
    }
    for (const c of cleni.slice(prvi)) deli.push(...(jeNiz(c) ? [c.value] : jePredloga(c) ? deliPredloge(c) : [c]));
    return deli;
  };

  // Soseda niza: naslednji (sicer prejšnji) niz v seznamu ali druga veja pogoja. Ključ »pet|sob« ali »Ne|Da« v slovarju loči pomena iste besede.
  const sosede = new Map();
  const zapomniSosede = (xs) => xs.forEach((x, i) => {
    const y = xs[i + 1] || xs[i - 1];
    if (x && jeNiz(x) && y && jeNiz(y)) sosede.set(x, y.value);
  });
  const obdelaj = (n, st, vloga) => {
    if (n?.type === "ArrayExpression") zapomniSosede(n.elements);
    if (n?.type === "ConditionalExpression") zapomniSosede([n.consequent, n.alternate]);
    // st: { oznaka: niz je oznaka, kljuc: ime lastnosti, ki ji je dodeljen }
    if (jeNiz(n)) {
      if (st.oznaka || KLJUCI_OZNAK.has(st.kljuc)) primerjani.add(n.value);
      else nizi.push({ node: n, kljuc: n.value, pod: st.kljuc || null });
      return;
    }
    if (n.regex) {
      vzorci.push({ node: n, kljuc: `/${n.regex.pattern}/${n.regex.flags}` });
      return;
    }
    if (jePredloga(n)) {
      if (st.oznaka || KLJUCI_OZNAK.has(st.kljuc)) {
        for (const e of n.expressions) obdelaj(e, {});
        return;
      }
      const p = izDelov(n, deliPredloge(n));
      predloge.push(p);
      for (const e of p.izrazi) obdelaj(e.node, {});
      return;
    }
    switch (n.type) {
      case "ImportDeclaration":
      case "ExportAllDeclaration":
      case "ExportNamedDeclaration":
        if (n.source) popravki.push({ start: n.source.start, end: n.source.end, vrsta: "uvoz", spec: n.source.value });
        if (n.declaration) obdelaj(n.declaration, {});
        return;
      case "ImportExpression":
        popravki.push({ start: n.source.start, end: n.source.end, vrsta: jeNiz(n.source) ? "uvoz" : "uvozIzraz", spec: n.source.value, node: n.source });
        if (!jeNiz(n.source) && !jePredloga(n.source)) obdelaj(n.source, { oznaka: true });
        return;
      case "TaggedTemplateExpression":
        // String.raw`…\\text{vzorca}…`: ključ je surovo besedilo (kot v LaTeX-u); brez prevoda ostane nespremenjen
        if (n.tag.type === "MemberExpression" && n.tag.object.name === "String" && n.tag.property.name === "raw" && !st.oznaka) {
          const p = izDelov(n, n.quasi.quasis.flatMap((q, i) => (i < n.quasi.expressions.length ? [q.value.raw, n.quasi.expressions[i]] : [q.value.raw])));
          p.surova = true;
          predloge.push(p);
        }
        for (const e of n.quasi.expressions) obdelaj(e, {});
        return;
      case "BinaryExpression": {
        if (PRIMERJAVE.has(n.operator)) {
          obdelaj(n.left, { oznaka: true });
          obdelaj(n.right, { oznaka: true });
          return;
        }
        if (n.operator === "+" && !st.oznaka) {
          const deli = verigaPlus(n);
          if (deli) {
            const p = izDelov(n, deli);
            p.plus = true;
            predloge.push(p);
            for (const e of p.izrazi) obdelaj(e.node, {});
            return;
          }
        }
        break;
      }
      case "SwitchCase":
        if (n.test) obdelaj(n.test, { oznaka: true });
        for (const c of n.consequent) obdelaj(c, {});
        return;
      case "MemberExpression":
        // new URL(pot, import.meta.url).href je pogosto naslov modula za import() ali modulepreload
        if (n.object.type === "NewExpression" && n.object.callee.name === "URL" && n.object.arguments[1] && src.slice(n.object.arguments[1].start, n.object.arguments[1].end) === "import.meta.url" && n.property.name === "href")
          popravki.push({ start: n.start, end: n.end, vrsta: "uvozIzraz", node: n });
        obdelaj(n.object, {});
        if (n.computed) obdelaj(n.property, { oznaka: true });
        else kljuci.add(n.property.name);
        return;
      case "ObjectExpression": {
        // Ključi v narekovajih ali s šumniki so pogosto tudi izpisani (skupine, vrste), z njimi vred sosednji: { opisni, vrstni,
        // številski }. V kodi ostanejo, prevedejo se le ob izpisu.
        const k = n.properties.filter((p) => p.type === "Property" && !p.computed).map((p) => p.key);
        if (k.some((x) => /[čšž]|^[a-z]{3,}.*\s/i.test(String(x.value ?? x.name)))) for (const x of k) nizi.push({ node: x, kljuc: String(x.value ?? x.name), pod: null, kljucPredmeta: true });
        for (const p of n.properties) obdelaj(p, {});
        return;
      }
      case "Property":
      case "PropertyDefinition":
      case "MethodDefinition":
        if (!n.computed) {
          kljuci.add(n.key.name ?? String(n.key.value));
        }
        else obdelaj(n.key, { oznaka: true });
        if (!streznik && !n.computed && /^(?:textContent|innerText|ariaLabel|placeholder)$/.test(n.key.name || "") && n.value && !n.shorthand && !jeNiz(n.value)) popravki.push({ start: n.value.start, end: n.value.end, vrsta: "ponor", node: n.value });
        if (n.value) obdelaj(n.value, { kljuc: n.computed ? null : n.key.name ?? String(n.key.value) });
        return;
      case "Identifier":
        return;
      case "ExpressionStatement":
        if (n.directive) return;
        break;
      case "NewExpression":
      case "CallExpression": {
        const ime = imeKlica(n.callee);
        obdelaj(n.callee, {});
        const a = n.arguments;
        if (ime === "replace" || ime === "replaceAll") {
          // decimalna vejica: .replace(".", ",") → pika
          const isci = a[0]?.regex ? a[0].regex.pattern : a[0]?.value;
          if ([".", "\\.", "[.,]", "[,.]"].includes(isci) && jeNiz(a[1]) && [",", "{,}"].includes(a[1].value)) popravki.push({ start: a[1].start, end: a[1].end, vrsta: "pika" });
          // "A, B, C" → "A, B in C": .replace(/, ([^,]*)$/, " in $1")
          if (jeNiz(a[1]) && a[1].value === " in $1") popravki.push({ start: a[1].start, end: a[1].end, vrsta: "in" });
          // "kalcijev hidroksid".replace("hidroksid", "klorid"): ime mora biti pri zamenjavi še slovensko, prevede se ob izpisu.
          if (streznik && jeNiz(a[0]) && jeNiz(a[1]) && /^\p{L}{4,}$/u.test(a[0].value)) preizkusi.push((x) => x.includes(a[0].value));
          a.forEach((x, i) => obdelaj(x, { oznaka: i === 0 || jeNiz(x) }));
          return;
        }
        if (ime === "toLocaleString" || ime === "NumberFormat" || ime === "DateTimeFormat" || ime === "toLocaleDateString") {
          if (jeNiz(a[0]) && /^sl(?:-SI)?$/.test(a[0].value)) popravki.push({ start: a[0].start, end: a[0].end, vrsta: "en-GB" });
          return;
        }
        if (ime === "setAttribute" && jeNiz(a[0])) {
          if (DOM_ATRIBUTI.has(a[0].value) && a[1]) {
            popravki.push({ start: a[1].start, end: a[1].end, vrsta: "ponor", node: a[1] });
            obdelaj(a[1], {});
          } else if (a[1]) obdelaj(a[1], { oznaka: true });
          return;
        }
        // setAttribute(ime, vrednost) v pomožnih funkcijah (kit.js h, s): prevede se le vidno ime lastnosti
        if (ime === "setAttribute" && a.length === 2 && a[0].type === "Identifier") popravki.push({ start: a[1].start, end: a[1].end, vrsta: "lastnost", ime: a[0].name, node: a[1] });
        if (DOM_KLICI.has(ime) && !streznik) for (const x of a) if (x.type !== "SpreadElement" && !jeNiz(x) && !jePredloga(x)) popravki.push({ start: x.start, end: x.end, vrsta: "ponor", node: x });
        // besedilo na platnu (napisi v 3D, meritve): izmerjena širina mora veljati za prevedeni napis
        if (NA_PLATNO.has(ime) && !streznik && a[0] && a[0].type !== "SpreadElement") popravki.push({ start: a[0].start, end: a[0].end, vrsta: "ponor", node: a[0] });
        if (ime === "join" && n.callee.type === "MemberExpression" && !n.optional && !n.callee.optional && a.length === 1 && jeNiz(a[0]) && /[ ,;\n]/.test(a[0].value)) {
          popravki.push({ start: n.start, end: n.end, vrsta: "join", polje: n.callee.object, locilo: a[0] });
          nizi.push({ node: a[0], kljuc: a[0].value, pod: null });
          return;
        }
        if (/^(?:startsWith|endsWith|includes|indexOf)$/.test(ime || "") && n.callee.type === "MemberExpression" && jeNiz(a[0]) && /[a-zčšž]{2}/i.test(a[0].value)) {
          const d = a[0].value;
          preizkusi.push(ime === "startsWith" ? (x) => x.startsWith(d) : ime === "endsWith" ? (x) => x.endsWith(d) : (x) => x !== d && x.includes(d));
        }
        const vzorec = n.callee.object?.regex || (/^(?:match|replace|search|split)$/.test(ime || "") && a[0]?.regex);
        if (vzorec && /[a-zčšž]{2}/i.test(vzorec.pattern.replace(/\\\w|\[[^\]]*\]/g, ""))) {
          const re = new RegExp(vzorec.pattern, vzorec.flags.replace(/[gy]/g, ""));
          preizkusi.push((x) => re.test(x));
        }
        if (ime === KOT_NA_ZASLONU && !streznik && n.callee.type === "Identifier") for (const x of a) popravki.push({ start: x.start, end: x.end, vrsta: "ponor", node: x });
        const oznaka = (OZNAKE.has(ime) && (n.callee.type !== "Identifier" || /^(?:require|prepare|fetch)$/.test(ime))) || KLICI_OZNAK.test(ime || "") || /^(?:RegExp|URL|Error|TypeError|Worker|CustomEvent|Event)$/.test(ime || "") || lastnost(n.callee?.object) === "classList" || (n.callee?.type === "MemberExpression" && n.callee.object.name === "document" && ime !== "createTextNode");
        for (const x of a) obdelaj(x, { oznaka: oznaka && (jeNiz(x) || jePredloga(x) || x.type === "ArrayExpression") });
        return;
      }
      case "AssignmentExpression": {
        const l = lastnost(n.left);
        obdelaj(n.left, {});
        if (l && DOM_LASTNOSTI.has(l) && n.operator === "=" && !streznik) popravki.push({ start: n.right.start, end: n.right.end, vrsta: "ponor", node: n.right });
        // innerHTML = spremenljivka: besedilo, ki ga je koda prej preizkusila in je zato ostalo slovensko
        if (l === "innerHTML" && n.operator === "=" && !streznik && !jeNiz(n.right) && !jePredloga(n.right)) popravki.push({ start: n.right.start, end: n.right.end, vrsta: "ponor", node: n.right });
        obdelaj(n.right, { oznaka: /^(?:className|id|type|href|src|htmlFor|cssText|name|rel|role|d|transform|fill|stroke)$/.test(l || "") && (jeNiz(n.right) || jePredloga(n.right)), kljuc: l });
        return;
      }
      default:
    }
    const prenesi = n.type === "ConditionalExpression" || n.type === "LogicalExpression" || n.type === "ArrayExpression" || n.type === "ChainExpression" || n.type === "ParenthesizedExpression";
    for (const [x, k] of otroci(n)) obdelaj(x, prenesi && k !== "test" ? st : {});
  };
  obdelaj(ast, {});
  for (const x of nizi) {
    x.soseda = sosede.get(x.node);
    x.preizkusen = /\p{L}/u.test(x.kljuc) && preizkusi.some((p) => p(x.kljuc));
    x.oznaka = x.kljucPredmeta || primerjani.has(x.kljuc) || kljuci.has(x.kljuc) || x.preizkusen;
    const presledek = /\S\s+\S/.test(x.kljuc);
    x.neposredno = !x.oznaka && (presledek || BESEDILNI_KLJUCI.has(x.pod)) && !(streznik && !presledek);
  }
  return { ast, src, predloge, nizi, popravki, vzorci, kljuci, primerjani };
}

// Je izraz znotraj besedila HTML (ne v znački)? Za neprevedene predloge z oznakami.
const vZnacki = (kljuc, k) => {
  const pred = kljuc.slice(0, kljuc.indexOf(`⟨${k}⟩`));
  const odprt = pred.lastIndexOf("<");
  if (odprt < 0 || pred.indexOf(">", odprt) >= 0) return false;
  return !/(?:aria-label|title|alt|placeholder)="[^"]*$/.test(pred.slice(odprt)) && /^<\/?[a-zA-Z⟨]/.test(pred.slice(odprt));
};
const ZLEPEK = /^(?:[\w:|/,.-]|⟨\d+⟩)+$/; // »⟨1⟩-⟨2⟩«: sestavljen ključ
// Predloga brez prevoda v brskalniku (»⟨1⟩ (⟨2⟩ kg)«): izraze prevedemo le, kadar je videti kot besedilo, ne kot izbirnik, slog ali pot.
const jeBesedilo = (k) => /\s/.test(k.trim()) && !/[[\]{}#<>;\\]|px|url\(|var\(|rgb|hsl|translate|rotate|scale|matrix|\b[MLQCAZ] ?⟨|^\.|\s\.|^[a-z0-9-]+ ⟨\d+⟩$/.test(k);
const stevilski = (n) => n.type === "Literal" ? typeof n.value === "number" : n.type === "BinaryExpression" ? /^[-*/%]$|^\*\*$/.test(n.operator) : n.type === "UnaryExpression";

/**
 * Prevedena koda modula. slovar: { "slovenski ključ": "prevod" }.
 * samoPonori: navadnih nizov v kodi ne zamenjamo (kdo jih na strežniku primerja s slovenskimi podatki).
 * samoUvoz: modul brez slovarja, ki uvaža prevedene module: spremenijo se samo naslovi uvozov.
 * uvoz(spec): naslov uvoženega modula v prevedeni različici; pomoc: naslov public/prevod-kode.js.
 */
export function pretvori(src, slovar, { uvoz = (s) => s, pomoc = "/prevod-kode.js", streznik = false, samoPonori = false, samoUvoz = false } = {}) {
  const a = analiziraj(src, { streznik });
  const ima = (k) => Object.hasOwn(slovar, k) && typeof slovar[k] === "string";
  const urejanja = [];
  const izris = (n) => obseg(n.start, n.end);
  if (samoUvoz) {
    a.predloge = a.nizi = [];
    a.popravki = a.popravki.filter((x) => x.vrsta === "uvoz" || x.vrsta === "uvozIzraz");
    if (!a.popravki.some((x) => x.vrsta === "uvozIzraz" || uvoz(x.spec) !== x.spec)) return src;
  }
  const klic = (ime, ...arg) => `${IME}.${ime}(${arg.join(", ")})`;
  for (const p of a.predloge) {
    const arg = () => p.izrazi.map((e) => (e.velika ? klic("c", izris(e.node)) : izris(e.node)));
    // X[0].toUpperCase() + X.slice(1) v predlogi brez besed (»⟨1⟩: ⟨2⟩.«) sta dva izraza za eno besedo: predloga ostane, beseda se prevede cela.
    const cela = streznik && !ZLEPEK.test(p.kljuc) && p.izrazi.some((e) => e.velika) ? p.kljuc : null;
    const prevod = ima(p.kljuc) ? slovar[p.kljuc] : cela;
    if (prevod !== null) {
      urejanja.push({ start: p.node.start, end: p.node.end, red: 1, v: () => (p.izrazi.length ? klic("f", JSON.stringify(prevod), ...arg()) : JSON.stringify(prevod)) });
      continue;
    }
    if (p.surova) continue;
    // Sestavljen niz, ki ga koda potem preizkuša (o.startsWith("realna")), ostane slovenski in se prevede ob izpisu.
    if (streznik && a.nizi.some((x) => x.preizkusen && x.node.start >= p.node.start && x.node.end <= p.node.end)) continue;
    const html = p.kljuc.includes("<");
    p.izrazi.forEach((e, i) => {
      if (stevilski(e.node) || (html ? vZnacki(p.kljuc, i + 1) : streznik ? ZLEPEK.test(p.kljuc) : !jeBesedilo(p.kljuc))) return;
      if (e.velika) return; // X[0].toUpperCase() brez prevoda predloge: pustimo (dva izraza)
      if (p.plus && !jePovrsinski(p, e)) return;
      urejanja.push({ start: e.node.start, end: e.node.end, red: 0, v: () => klic("t", izris(e.node)) });
    });
  }
  const besede = {};
  for (const x of a.nizi) {
    const pomen = `${x.kljuc}|${x.soseda}`;
    if (x.soseda !== undefined && ima(pomen)) {
      urejanja.push({ start: x.node.start, end: x.node.end, red: 2, v: () => JSON.stringify(slovar[pomen]) });
      continue;
    }
    if (!ima(x.kljuc)) continue;
    if (x.neposredno && !samoPonori) urejanja.push({ start: x.node.start, end: x.node.end, red: 2, v: () => JSON.stringify(slovar[x.kljuc]) });
    else besede[x.kljuc] = slovar[x.kljuc];
  }
  // Vpisi, ki jih je kdo dodal ročno (ključ predmeta { Luna: 1.62 }, izpisan z Object.entries): prevedejo se ob izpisu.
  if (!samoUvoz && !streznik) {
    const znani = new Set([...a.nizi, ...a.predloge].map((x) => x.kljuc));
    for (const k in slovar) if (!znani.has(k) && !/⟨\d+⟩|^\/.*\/[a-z]*$/.test(k) && ima(k)) besede[k] = slovar[k];
  }
  for (const x of a.vzorci) if (!samoUvoz && ima(x.kljuc)) urejanja.push({ start: x.node.start, end: x.node.end, red: 2, v: () => slovar[x.kljuc] });
  for (const x of a.popravki) {
    if (x.vrsta === "in") urejanja.push({ start: x.start, end: x.end, red: 2, v: () => '" and $1"' });
    else if (x.vrsta === "pika") urejanja.push({ start: x.start, end: x.end, red: 2, v: () => '"."' });
    else if (x.vrsta === "en-GB") urejanja.push({ start: x.start, end: x.end, red: 2, v: () => '"en-GB"' });
    else if (x.vrsta === "uvoz") urejanja.push({ start: x.start, end: x.end, red: 2, v: () => JSON.stringify(uvoz(x.spec)) });
    else if (x.vrsta === "uvozIzraz") urejanja.push({ start: x.start, end: x.end, red: 0, v: () => klic("u", obseg(x.start, x.end)) });
    else if (x.vrsta === "lastnost") urejanja.push({ start: x.start, end: x.end, red: 0, v: () => klic("a", x.ime, obseg(x.start, x.end)) });
    else if (x.vrsta === "ponor") urejanja.push({ start: x.start, end: x.end, red: 0, v: () => klic("t", obseg(x.start, x.end)) });
    else if (x.vrsta === "join") urejanja.push({ start: x.start, end: x.end, red: 1, v: () => klic("j", izris(x.polje), izris(x.locilo)) });
  }
  urejanja.sort((p, q) => p.start - q.start || q.end - p.end || p.red - q.red);
  // Notranja urejanja so v zunanjih (izpiše jih izris); isti obseg: najprej ponor (red 0), nato zamenjava.
  function obseg(od, do_) {
    let out = "", i = od;
    let k = prvi(od);
    for (; k < urejanja.length && urejanja[k].start < do_; k++) {
      const u = urejanja[k];
      if (u.start < i || u.end > do_ || u.vTeku) continue;
      u.vTeku = true;
      const v = u.v();
      u.vTeku = false;
      out += src.slice(i, u.start) + v;
      i = u.end;
    }
    return out + src.slice(i, do_);
  }
  function prvi(od) {
    let l = 0, d = urejanja.length;
    while (l < d) {
      const m = (l + d) >> 1;
      if (urejanja[m].start < od) l = m + 1;
      else d = m;
    }
    return l;
  }
  // Strežnik: besede, ki še nimajo prevoda, da angleška naloga z vstavljeno slovensko besedo ostane slovenska (server/practice/naloga-en.js).
  const manjka = new Set();
  if (streznik)
    for (const x of [...a.nizi, ...a.predloge.filter((p) => !p.surova)])
      if (!ima(x.kljuc)) for (const b of x.kljuc.replace(/\$[^$]*\$/g, " ").replace(/[\w.]*[\\/_-][\w./-]*/g, " ").match(/(?<!\p{L})\p{Ll}{2,}(?!\p{L})/gu) || []) manjka.add(b);
  const telo = obseg(0, src.length);
  const uvozna = `import { prevajalec as ${PREDPONE} } from ${JSON.stringify(pomoc)}; const ${IME} = ${PREDPONE}(${JSON.stringify(besede)}${manjka.size ? `, ${JSON.stringify([...manjka].join(" "))}` : ""}); `;
  // V isti vrstici kot prva vrstica izvirnika: številke vrstic v napakah ostanejo.
  const zacetek = telo.startsWith("#!") ? telo.indexOf("\n") + 1 : 0;
  return telo.slice(0, zacetek) + uvozna + telo.slice(zacetek);
}
// Izraz v verigi »+«, ki ga smemo zaviti (ni del seštevanja pred prvim nizom).
const jePovrsinski = (p, e) => !(e.node.type === "BinaryExpression" && e.node.operator === "+");
