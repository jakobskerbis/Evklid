// Samodejna preverjanja zaslona (dostopnost, videz, jezik), ki tečejo brez modela ob vsakem novem zaslonu.
// Z nameščenim axe-core (npm install --no-save axe-core) dodajo še njegova pravila WCAG 2.2 AA; brez njega
// tečejo lastna preverjanja (imena gumbov in polj, alt, kontrast, velikost ciljev in pisave, vodoravno drsenje,
// neprevedeni ključi, odrezano besedilo, jezik strani).
import fs from "node:fs";
import { createRequire } from "node:module";

const require = createRequire(import.meta.url);
let AXE = undefined;
export function axeSource() {
  if (AXE !== undefined) return AXE;
  try {
    AXE = fs.readFileSync(require.resolve("axe-core/axe.min.js"), "utf8");
  } catch {
    AXE = null;
  }
  return AXE;
}

// Resnost po vplivu axe-core.
const AXE_RESNOST = { critical: "visoka", serious: "visoka", moderate: "srednja", minor: "nizka" };

// V strani: lastna preverjanja. Vrne seznam { id, resnost, opis, primeri, wcag }.
function lastnaPreverjanja({ dotik, brezKontrasta, jezik }) {
  const out = [];
  const vidno = (el) => {
    if (!el.isConnected) return false;
    const r = el.getBoundingClientRect();
    if (r.width <= 2 || r.height <= 2) return false; // tudi .sr-only (1 × 1 px, samo za bralnik)
    const s = getComputedStyle(el);
    return s.visibility !== "hidden" && s.display !== "none" && parseFloat(s.opacity) > 0.05 && !el.closest("[inert],[aria-hidden=true],[hidden]");
  };
  const opis = (el) => {
    const t = (el.getAttribute("aria-label") || el.innerText || el.getAttribute("title") || el.getAttribute("placeholder") || el.value || "").trim().replace(/\s+/g, " ");
    const id = el.id ? `#${el.id}` : el.className && typeof el.className === "string" ? "." + el.className.trim().split(/\s+/).slice(0, 2).join(".") : "";
    return `${el.tagName.toLowerCase()}${id}${t ? ` »${t.slice(0, 40)}«` : ""}`;
  };
  const ime = (el) => {
    if (el.getAttribute("aria-label")?.trim()) return true;
    const lb = el.getAttribute("aria-labelledby");
    if (lb && lb.split(/\s+/).some((i) => document.getElementById(i)?.textContent.trim())) return true;
    if (el.innerText?.trim()) return true;
    if (el.getAttribute("title")?.trim()) return true;
    if ([...el.querySelectorAll("img[alt]")].some((i) => i.alt.trim())) return true;
    if ([...el.querySelectorAll("svg title")].some((t) => t.textContent.trim())) return true;
    if (el.tagName === "INPUT" && ["submit", "button"].includes(el.type) && el.value.trim()) return true;
    return false;
  };
  const dodaj = (id, resnost, besedilo, primeri, wcag) => primeri.length && out.push({ id, resnost, opis: besedilo, primeri: primeri.slice(0, 5), stevilo: primeri.length, wcag });

  const W = document.documentElement;
  if (W.scrollWidth > innerWidth + 2) {
    const siroki = [...document.querySelectorAll("body *")].filter((e) => vidno(e) && e.getBoundingClientRect().right > innerWidth + 2 && getComputedStyle(e).position !== "fixed").slice(-3).map(opis);
    dodaj("vodoravno-drsenje", "srednja", `Stran se drsi vodoravno (širina ${W.scrollWidth} px pri oknu ${innerWidth} px).`, siroki.length ? siroki : ["(cela stran)"], "1.4.10");
  }
  const interaktivni = [...document.querySelectorAll("a[href],button,[role=button],[role=link],[role=tab],[role=menuitem],[role=checkbox],[role=switch],input:not([type=hidden]),select,textarea,summary,[tabindex]:not([tabindex='-1'])")].filter(vidno);
  dodaj("gumb-brez-imena", "visoka", "Gumbi ali povezave brez imena (bralnik zaslona prebere le »gumb«).", interaktivni.filter((e) => !["INPUT", "SELECT", "TEXTAREA"].includes(e.tagName) && !ime(e)).map(opis), "4.1.2");
  const polja = interaktivni.filter((e) => ["INPUT", "SELECT", "TEXTAREA"].includes(e.tagName) && !["submit", "button", "reset", "image"].includes(e.type));
  const brezOznake = polja.filter((e) => !(e.labels?.length || e.getAttribute("aria-label")?.trim() || e.getAttribute("aria-labelledby") || e.getAttribute("title")?.trim()));
  dodaj("polje-brez-oznake", "visoka", "Polja brez oznake (samo namig v polju ali nič).", brezOznake.map(opis), "1.3.1, 3.3.2");
  dodaj("slika-brez-alt", "srednja", "Slike brez atributa alt.", [...document.querySelectorAll("img")].filter((i) => vidno(i) && !i.hasAttribute("alt") && !i.closest("[aria-hidden=true]")).map((i) => `img ${i.src.split("/").pop().slice(0, 40)}`), "1.1.1");

  // Velikost ciljev: WCAG 2.5.8 (24 × 24 px); na dotik priporočilo 44 × 44 px. Povezave sredi besedila so izjema.
  const vBesedilu = (e) => e.tagName === "A" && (e.parentElement?.innerText || "").length > (e.innerText || "").length + 20;
  const majhni = [];
  const zaPrst = [];
  for (const e of interaktivni) {
    if (vBesedilu(e) || ["INPUT"].includes(e.tagName) && ["checkbox", "radio"].includes(e.type) && e.labels?.length) continue;
    const r = e.getBoundingClientRect();
    if (r.width < 24 || r.height < 24) majhni.push(`${opis(e)} ${Math.round(r.width)}×${Math.round(r.height)}`);
    else if (dotik && (r.width < 44 || r.height < 44)) zaPrst.push(`${opis(e)} ${Math.round(r.width)}×${Math.round(r.height)}`);
  }
  dodaj("majhen-cilj", "srednja", "Premajhni cilji za klik ali dotik (pod 24 × 24 px).", majhni, "2.5.8");
  if (dotik) dodaj("cilj-za-prst", "nizka", "Cilji za dotik pod priporočenimi 44 × 44 px.", zaPrst, "2.5.5");

  // Pisava pod 12 px v vidnem besedilu.
  const drobna = [];
  const listi = [...document.querySelectorAll("body *")].filter((e) => e.childElementCount === 0 && e.textContent.trim().length > 1 && vidno(e));
  for (const e of listi) if (parseFloat(getComputedStyle(e).fontSize) < 12) drobna.push(`${opis(e)} (${getComputedStyle(e).fontSize})`);
  dodaj("drobna-pisava", "nizka", "Besedilo, manjše od 12 px.", drobna, "1.4.4");

  // Odrezano besedilo (tropičje ali skrit presežek), ki ga uporabnik ne more prebrati v celoti.
  const odrezano = listi.filter((e) => {
    const s = getComputedStyle(e);
    return (s.textOverflow === "ellipsis" || s.overflow === "hidden") && e.scrollWidth > e.clientWidth + 2 && !e.title;
  });
  dodaj("odrezano-besedilo", "nizka", "Odrezano besedilo brez načina, da se prebere v celoti.", odrezano.map(opis), "1.4.10");

  // Neprevedeni ključi (npr. »nav.path«) v vidnem besedilu.
  const kljuci = new Set();
  for (const m of (document.body.innerText || "").matchAll(/(?<![\w@/.])([a-z]{2,14}\.[a-z][a-zA-Z0-9]{2,30})(?![\w/.(@])/g)) {
    if (!/\.(html|js|css|app|si|com|pdf|png|svg)$/.test(m[1]) && /[A-Z]|^(nav|set|auth|tb|lp|pp|gm|fc|child|birth|err|ui)\./.test(m[1])) kljuci.add(m[1]);
  }
  dodaj("neprevedeno", "srednja", "Na zaslonu so neprevedeni ključi besedil.", [...kljuci], "3.1.1");

  // Jezik strani (bralnik zaslona izbere izgovorjavo po lang).
  const lang = document.documentElement.lang || "";
  if (!lang) dodaj("brez-jezika", "srednja", "Stran nima atributa lang.", ["<html>"], "3.1.1");
  else if (jezik && lang.slice(0, 2) !== jezik.slice(0, 2)) dodaj("jezik-strani", "nizka", `Atribut lang je »${lang}«, uporabnik ima jezik »${jezik}«.`, ["<html>"], "3.1.1");

  // Kontrast (samo brez axe-core; axe ga preveri natančneje).
  if (!brezKontrasta) {
    const rgb = (c) => (c.match(/[\d.]+/g) || []).map(Number);
    const lum = ([r, g, b]) => {
      const f = (v) => ((v /= 255) <= 0.03928 ? v / 12.92 : ((v + 0.055) / 1.055) ** 2.4);
      return 0.2126 * f(r) + 0.7152 * f(g) + 0.0722 * f(b);
    };
    const ozadje = (e) => {
      for (let x = e; x; x = x.parentElement) {
        const s = getComputedStyle(x);
        if (s.backgroundImage !== "none") return null;
        const c = rgb(s.backgroundColor);
        if (c.length >= 3 && (c[3] === undefined || c[3] > 0.9)) return c;
      }
      return [255, 255, 255];
    };
    const slabi = [];
    for (const e of listi.slice(0, 600)) {
      const s = getComputedStyle(e);
      const bg = ozadje(e);
      const fg = rgb(s.color);
      if (!bg || fg.length < 3 || (fg[3] !== undefined && fg[3] < 0.9)) continue;
      const [a, b] = [lum(fg), lum(bg)].sort((x, y) => y - x);
      const ratio = (a + 0.05) / (b + 0.05);
      const velik = parseFloat(s.fontSize) >= 24 || (parseFloat(s.fontSize) >= 18.66 && Number(s.fontWeight) >= 700);
      if (ratio < (velik ? 3 : 4.5)) slabi.push(`${opis(e)} ${ratio.toFixed(1)}:1`);
    }
    dodaj("kontrast", "srednja", "Premajhen kontrast besedila.", slabi, "1.4.3");
  }
  return out;
}

/**
 * Preverjanja enega zaslona. Vrne seznam najdb { id, vir, resnost, opis, primeri, stevilo, wcag }.
 */
export async function preveriZaslon(page, u) {
  const dotik = u.naprava !== "racunalnik";
  const axe = axeSource();
  const najdbe = [];
  if (axe) {
    try {
      // Prek evaluate in ne <script>: stroga CSP aplikacije (script-src 'self') vrinjen skript zavrne.
      if (!(await page.evaluate(() => !!window.axe))) await page.evaluate(`${axe};0`);
      const r = await page.evaluate(async () => {
        const res = await window.axe.run(document, { runOnly: { type: "tag", values: ["wcag2a", "wcag2aa", "wcag21a", "wcag21aa", "wcag22aa", "best-practice"] }, resultTypes: ["violations"] });
        return res.violations.map((v) => ({ id: v.id, impact: v.impact, help: v.help, tags: v.tags, nodes: v.nodes.map((n) => n.target.join(" ")) }));
      });
      for (const v of r) {
        const wcag = v.tags.filter((t) => /^wcag\d{3,4}$/.test(t)).map((t) => t.slice(4).split("").join(".")).join(", ");
        najdbe.push({ id: `axe:${v.id}`, vir: "axe-core", resnost: AXE_RESNOST[v.impact] || "nizka", opis: v.help, primeri: v.nodes.slice(0, 5), stevilo: v.nodes.length, wcag });
      }
    } catch (e) {
      najdbe.push({ id: "axe-napaka", vir: "axe-core", resnost: "nizka", opis: `axe-core ni tekel: ${e.message.split("\n")[0].slice(0, 120)}`, primeri: [], stevilo: 0 });
    }
  }
  try {
    const lastne = await page.evaluate(lastnaPreverjanja, { dotik, brezKontrasta: !!axe, jezik: u.okolje?.jezik || "sl-SI" });
    // Z axe-core se lastna preverjanja, ki jih axe že pokrije, ne podvajajo.
    const podvojeno = axe ? new Set(["gumb-brez-imena", "polje-brez-oznake", "slika-brez-alt", "brez-jezika", "majhen-cilj"]) : new Set();
    for (const n of lastne) if (!podvojeno.has(n.id)) najdbe.push({ vir: "evklid-sim", ...n });
  } catch (e) {
    najdbe.push({ id: "preverjanje-napaka", vir: "evklid-sim", resnost: "nizka", opis: `Preverjanje ni teklo: ${e.message.split("\n")[0].slice(0, 120)}`, primeri: [], stevilo: 0 });
  }
  return najdbe;
}

// Ključ zaslona: isti pogled na isti napravi se preveri enkrat.
export const kljucZaslona = (snap) => `${snap.url.split("?")[0].split("#")[0]}|${snap.pogled || ""}`;
