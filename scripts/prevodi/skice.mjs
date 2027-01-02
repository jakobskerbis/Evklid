#!/usr/bin/env node
// Angleško besedilo slik in skic lekcij (public/skice-lekcij/<paket>/slike.html, tisk.html): slovarji
// server/prevodi/en/koda/public/skice-lekcij/<paket>/{slike,tisk}.html.json; prevaja server/prevodi/html.js.
//   node scripts/prevodi/skice.mjs stanje    odseki, ki še nimajo prevoda (po paketih)
//   node scripts/prevodi/skice.mjs tisk      dopolni slovarje za tisk.html iz slovarjev slike.html in skica.js: slika za
//                                            tisk je začetno stanje skice, zato je večina besedil že prevedena
//   node scripts/prevodi/skice.mjs sestavi <paket> <datoteka>   vrstice »slovensko ⇒ angleško« v slovar slike.html
// Prevajalec dobi odseke z oznakami v vrstici (<b>, <i>, <sub> …); oznake in števila morajo ostati iste.
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { KOREN, slovar } from "../../server/prevodi/moduli.js";
import { decimalnaPika, zaPrevod } from "../../server/prevodi/html.js";
import { zapisiSlovar } from "./koda.mjs";

const MAPA = path.join(KOREN, "public/skice-lekcij");
export const paketi = () => fs.readdirSync(MAPA).filter((p) => fs.existsSync(path.join(MAPA, p, "slike.html"))).sort();
const pot = (p, f) => path.join(MAPA, p, f);
const beri = (p, f) => (fs.existsSync(pot(p, f)) ? fs.readFileSync(pot(p, f), "utf8") : "");

const oznake = (s) => (s.match(/<[^>]*>/g) || []).sort().join("");
const stevila = (s) => (s.replace(/<[^>]*>|&#?\w+;/g, " ").replace(/(\d),(?=\d)/g, "$1.").match(/\d+(?:\.\d+)?/g) || []).sort().join(" ");
/** Napaka prevoda enega odseka ali null. */
export const napakaOdseka = (sl, en) => (oznake(sl) !== oznake(en) ? "druge oznake" : stevila(sl) !== stevila(en) ? "druga števila" : /[čšžČŠŽ»«]/.test(en) ? "slovenski znak" : null);

/** Odseki brez prevoda: [{ paket, datoteka, kljuc }]. */
export function manjkajo() {
  return paketi().flatMap((paket) => {
    const slike = slovar(pot(paket, "slike.html")), tisk = { ...slike, ...slovar(pot(paket, "tisk.html")) };
    return [["slike.html", slike], ["tisk.html", tisk]].flatMap(([datoteka, s]) => zaPrevod(beri(paket, datoteka)).filter((k) => s[k] === undefined).map((kljuc) => ({ paket, datoteka, kljuc })));
  });
}

// Slovar iz izpisov kode: predloga »Pri kotu ⟨1⟩° kaže …« je vzorec, vstavki se prevedejo posebej.
const enako = (x) => x.replace(/&nbsp;|\u00a0|&#8201;|\u2009/g, " ").replace(/&shy;|\u00ad/g, "").replace(/&gt;/g, ">").replace(/&lt;/g, "<").replace(/&amp;/g, "&").replace(/\s+/g, " ").trim();
function prevajalecIzKode(...slovarji) {
  const besede = new Map(slovarji.flatMap((s) => Object.entries(s)).map(([k, v]) => [enako(k), v]));
  const vzorci = [...besede].filter(([k]) => /⟨\d+⟩/.test(k) && /\p{L}{3,}/u.test(k.replace(/⟨\d+⟩/g, ""))).map(([k, v]) => {
    const mesta = [];
    const re = k.split(/(⟨\d+⟩)/).map((x) => (/^⟨\d+⟩$/.test(x) ? (mesta.push(x), "([\\s\\S]*?)") : x.replace(/[.*+?^${}()|[\]\\]/g, "\\$&"))).join("");
    return { re: new RegExp(`^${re}$`), mesta, v, dolzina: k.length };
  }).sort((a, b) => b.dolzina - a.dolzina);
  const prevedi = (k, globina = 0) => {
    const x = enako(k);
    if (!/\p{L}{3,}/u.test(x.replace(/<[^>]*>/g, " "))) return decimalnaPika(k);
    const v = besede.get(x) ?? besede.get(x[0].toLowerCase() + x.slice(1));
    if (v !== undefined) return v;
    for (const q of globina > 3 ? [] : vzorci) {
      const m = q.re.exec(x);
      if (!m) continue;
      const deli = q.mesta.map((_, i) => prevedi(m[i + 1], globina + 1));
      if (deli.every((d) => d !== undefined)) return q.v.replace(/⟨\d+⟩/g, (z) => deli[q.mesta.indexOf(z)] ?? z);
    }
    return undefined;
  };
  return prevedi;
}
function dopolniTisk() {
  let n = 0;
  for (const p of paketi()) {
    const html = beri(p, "tisk.html"), slike = slovar(pot(p, "slike.html")), star = slovar(pot(p, "tisk.html")), nov = {};
    const prevedi = prevajalecIzKode(slovar(pot(p, "skica.js")), slike);
    for (const k of zaPrevod(html)) {
      if (slike[k] !== undefined) continue;
      const v = star[k] ?? prevedi(k);
      if (v !== undefined) (nov[k] = v), n++;
    }
    if (JSON.stringify(nov) !== JSON.stringify(star)) zapisiSlovar(pot(p, "tisk.html"), nov);
  }
  console.log(`slovarji za tisk: ${n} odsekov`);
}

if (process.argv[1] === fileURLToPath(import.meta.url)) {
  const [ukaz, paket, datoteka] = process.argv.slice(2);
  if (ukaz === "tisk") dopolniTisk();
  else if (ukaz === "sestavi") {
    const s = slovar(pot(paket, "slike.html")), znani = new Set(zaPrevod(beri(paket, "slike.html")));
    for (const v of fs.readFileSync(datoteka, "utf8").split("\n")) {
      const [k, e] = v.split(" ⇒ ");
      if (e === undefined) continue;
      const napaka = znani.has(k) ? napakaOdseka(k, e) : "ni v slike.html";
      if (napaka) console.log(`NAPAKA ${k.slice(0, 80)}: ${napaka}`);
      else s[k] = e;
    }
    zapisiSlovar(pot(paket, "slike.html"), s);
  } else {
    const m = manjkajo();
    for (const x of m) console.log(`${x.paket}/${x.datoteka}: ${x.kljuc}`);
    console.log(`brez prevoda: ${m.length}`);
  }
}
