// Poročilo obhoda: po funkcijah (dosežena, uspeh, ocena, težave in predlogi po perspektivah), dostopnost
// (samodejne najdbe po pravilih), pokritost kataloga, prednostni predlogi in primerjava s prejšnjim obhodom.
import { FUNKCIJE, PODROCJA } from "./funkcije.js";

const RED = { kritično: 0, visoka: 1, srednja: 2, nizka: 3 };
const avg = (xs) => (xs.length ? Math.round((xs.reduce((a, b) => a + b, 0) / xs.length) * 10) / 10 : null);

/** Povzetek rezultatov (za rezultati.json in primerjavo). */
export function povzetekObhoda(rezultati, meta = {}) {
  const funkcije = [];
  for (const f of FUNKCIJE) {
    const rs = rezultati.filter((r) => r.funkcija === f.id);
    if (!rs.length) continue;
    const ocene = rs.filter((r) => r.ocena).map((r) => r.ocena.ocena);
    const tezave = rs.flatMap((r) => (r.ocena?.tezave || []).map((t) => ({ ...t, uporabnik: r.uporabnik }))).sort((a, b) => RED[a.resnost] - RED[b.resnost]);
    const napake = rs.flatMap((r) => r.dogodki.map((d) => ({ ...d, uporabnik: r.uporabnik })));
    funkcije.push({
      id: f.id,
      ime: f.ime,
      podrocje: f.podrocje,
      novo: f.novo,
      preizkusov: rs.length,
      dosezeno: rs.filter((r) => r.dosezeno).length,
      uspelo: { da: rs.filter((r) => r.ocena?.uspelo === "da").length, delno: rs.filter((r) => r.ocena?.uspelo === "delno").length, ne: rs.filter((r) => r.ocena?.uspelo === "ne").length },
      obupali: rs.filter((r) => /obupal/.test(r.konec)).length,
      povprecnaOcena: avg(ocene),
      kriticnih: tezave.filter((t) => t.resnost === "kritično").length,
      tezave,
      predlogi: rs.flatMap((r) => (r.ocena?.predlogi || []).map((p) => ({ predlog: p, uporabnik: r.uporabnik }))),
      dobro: rs.flatMap((r) => (r.ocena?.dobro || []).map((d) => ({ dobro: d, uporabnik: r.uporabnik }))),
      vtisi: rs.filter((r) => r.ocena?.vtis).map((r) => ({ uporabnik: r.uporabnik, vtis: r.ocena.vtis, ocena: r.ocena.ocena, uspelo: r.ocena.uspelo })),
      napake: napake.slice(0, 20),
      stNapak: napake.length,
      najdb: rs.reduce((a, r) => a + r.najdbe.length, 0),
    });
  }
  // Dostopnost in videz: iste najdbe čez vse funkcije in uporabnike.
  const po = new Map();
  for (const r of rezultati)
    for (const n of r.najdbe) {
      const k = n.id;
      const x = po.get(k) || { id: n.id, vir: n.vir, resnost: n.resnost, opis: n.opis, wcag: n.wcag || "", pojavitev: 0, zasloni: new Set(), uporabniki: new Set(), funkcije: new Set(), primeri: [] };
      x.pojavitev += n.stevilo || 1;
      for (const z of n.zasloni || []) x.zasloni.add(z);
      x.uporabniki.add(r.uporabnik);
      x.funkcije.add(r.funkcija);
      for (const p of n.primeri || []) if (x.primeri.length < 6 && !x.primeri.includes(p)) x.primeri.push(p);
      if (RED[n.resnost] < RED[x.resnost]) x.resnost = n.resnost;
      po.set(k, x);
    }
  const dostopnost = [...po.values()]
    .map((x) => ({ ...x, zasloni: [...x.zasloni], uporabniki: [...x.uporabniki], funkcije: [...x.funkcije] }))
    .sort((a, b) => RED[a.resnost] - RED[b.resnost] || b.funkcije.length - a.funkcije.length);
  const ocene = funkcije.map((f) => f.povprecnaOcena).filter((x) => x !== null);
  const preizkuseno = new Set(funkcije.map((f) => f.id));
  const uporabniki = (meta.uporabniki || []).map((u) => {
    const rs = rezultati.filter((r) => r.uporabnik === u.id);
    return { ...u, funkcij: rs.length, dosezeno: rs.filter((r) => r.dosezeno).length, povprecnaOcena: avg(rs.filter((r) => r.ocena).map((r) => r.ocena.ocena)), obupal: rs.filter((r) => /obupal/.test(r.konec)).map((r) => r.funkcija) };
  });
  return {
    ...meta,
    uporabniki,
    funkcije,
    dosezenih: funkcije.filter((f) => f.dosezeno > 0).length,
    povprecnaOcena: avg(ocene),
    kriticnih: funkcije.reduce((a, f) => a + f.kriticnih, 0),
    dostopnost,
    nepreizkuseno: FUNKCIJE.filter((f) => !preizkuseno.has(f.id)).map((f) => f.id),
    nedoseženo: funkcije.filter((f) => !f.dosezeno).map((f) => f.id),
    strosek: Math.round(rezultati.reduce((a, r) => a + (r.cost || 0), 0) * 100) / 100 + (meta.povzetekAi?.cost || 0),
  };
}

/** Primerjava s prejšnjim obhodom: ocene funkcij, dosežene funkcije, najdbe dostopnosti. */
export function primerjajObhod(s, base) {
  if (!base) return null;
  const bf = new Map((base.funkcije || []).map((f) => [f.id, f]));
  const funkcije = s.funkcije
    .filter((f) => bf.has(f.id))
    .map((f) => {
      const b = bf.get(f.id);
      return { id: f.id, ime: f.ime, prej: b.povprecnaOcena, zdaj: f.povprecnaOcena, razlika: f.povprecnaOcena !== null && b.povprecnaOcena !== null ? Math.round((f.povprecnaOcena - b.povprecnaOcena) * 10) / 10 : null, tezavPrej: b.tezave?.length ?? 0, tezavZdaj: f.tezave.length };
    });
  const bd = new Map((base.dostopnost || []).map((d) => [d.id, d]));
  return {
    povprecnaOcena: { prej: base.povprecnaOcena, zdaj: s.povprecnaOcena },
    dosezenih: { prej: base.dosezenih, zdaj: s.dosezenih },
    kriticnih: { prej: base.kriticnih, zdaj: s.kriticnih },
    funkcije,
    noveNajdbe: s.dostopnost.filter((d) => !bd.has(d.id)).map((d) => d.id),
    odpravljeneNajdbe: [...bd.keys()].filter((k) => !s.dostopnost.some((d) => d.id === k)),
  };
}

// Besedilo v celici tabele Markdown: najprej poševnice, nato navpičnice in prelomi (besedilo modela lahko vsebuje oboje).
export const celica = (t) => String(t ?? "").replace(/\\/g, "\\\\").replace(/\|/g, "\\|").replace(/\r?\n/g, " ");
const imeUporabnika = (s, id) => s.uporabniki.find((u) => u.id === id)?.ime || id;
const zvezdice = (x) => (x === null || x === undefined ? "–" : `${x}/5`);

export function markdownObhod(s, cmp) {
  const L = [];
  L.push(`# Obhod digitalnega razreda: vse funkcije Evklida`, "");
  L.push(`Začetek ${s.zacetek} · aplikacija: ${s.aplikacija} · uporabnik: ${s.model} · ocenjevalec: ${s.ocenjevalec} · axe-core: ${s.axe ? "da" : "ne"}${s.strosek ? ` · strošek API ${s.strosek} $` : ""}`, "");
  L.push(`**Preizkušenih funkcij:** ${s.funkcije.length} od ${FUNKCIJE.length} · **doseženih:** ${s.dosezenih} · **povprečna ocena:** ${zvezdice(s.povprecnaOcena)} · **kritičnih težav:** ${s.kriticnih} · **najdb dostopnosti in videza:** ${s.dostopnost.length}`, "");
  if (cmp) {
    L.push(`## Primerjava s prejšnjim obhodom`, "");
    L.push(`Ocena ${zvezdice(cmp.povprecnaOcena.prej)} → ${zvezdice(cmp.povprecnaOcena.zdaj)} · dosežene ${cmp.dosezenih.prej} → ${cmp.dosezenih.zdaj} · kritične ${cmp.kriticnih.prej} → ${cmp.kriticnih.zdaj}`, "");
    const spr = cmp.funkcije.filter((f) => f.razlika);
    if (spr.length) for (const f of spr) L.push(`- ${f.ime}: ${zvezdice(f.prej)} → ${zvezdice(f.zdaj)} (${f.razlika > 0 ? "+" : ""}${f.razlika})`);
    if (cmp.noveNajdbe.length) L.push(`- Nove najdbe dostopnosti: ${cmp.noveNajdbe.join(", ")}`);
    if (cmp.odpravljeneNajdbe.length) L.push(`- Odpravljene najdbe: ${cmp.odpravljeneNajdbe.join(", ")}`);
    L.push("");
  }
  if (s.povzetekAi) {
    L.push(`## Povzetek`, "", s.povzetekAi.povzetek, "", `## Prednostni predlogi izboljšav`, "");
    L.push(`| # | Funkcija | Predlog | Zakaj | Kdo | Resnost | Trud |`, `|---|---|---|---|---|---|---|`);
    s.povzetekAi.predlogi.forEach((p, i) => L.push(`| ${i + 1} | ${celica(p.funkcija)} | ${celica(p.predlog)} | ${celica(p.zakaj)} | ${p.kdo.map((k) => imeUporabnika(s, k)).join(", ")} | ${p.resnost} | ${p.trud} |`));
    L.push("");
  }
  L.push(`## Funkcije`, "");
  L.push(`| Področje | Funkcija | Novo | Preizkusov | Doseženo | Uspelo (da/delno/ne) | Ocena | Težav | Napak strani |`, `|---|---|---|---|---|---|---|---|---|`);
  for (const f of s.funkcije) L.push(`| ${PODROCJA[f.podrocje]} | ${f.ime} | ${f.novo || ""} | ${f.preizkusov} | ${f.dosezeno} | ${f.uspelo.da}/${f.uspelo.delno}/${f.uspelo.ne} | ${zvezdice(f.povprecnaOcena)} | ${f.tezave.length} | ${f.stNapak} |`);
  L.push("");
  for (const f of s.funkcije) {
    if (!f.tezave.length && !f.predlogi.length && !f.vtisi.length && !f.napake.length) continue;
    L.push(`### ${f.ime}`, "");
    for (const v of f.vtisi) L.push(`> **${imeUporabnika(s, v.uporabnik)}** (${v.ocena}/5, ${v.uspelo}): ${v.vtis}`, ">");
    if (f.vtisi.length) L.pop(), L.push("");
    if (f.tezave.length) {
      L.push(`Težave in predlogi:`, "");
      for (const t of f.tezave) L.push(`- **${t.resnost}** (${t.vrsta}, ${imeUporabnika(s, t.uporabnik)}, ${t.kje}): ${t.opis} → *${t.predlog}*`);
      L.push("");
    }
    if (f.predlogi.length) {
      L.push(`Druge ideje:`, "");
      for (const p of f.predlogi) L.push(`- ${p.predlog} (${imeUporabnika(s, p.uporabnik)})`);
      L.push("");
    }
    if (f.dobro.length) L.push(`Dobro: ${f.dobro.map((d) => d.dobro).join("; ")}`, "");
    if (f.napake.length) {
      L.push(`Napake strani in strežnika:`, "");
      for (const n of f.napake.slice(0, 8)) L.push(`- ${n.vrsta}: ${n.opis} (${n.url}, ${imeUporabnika(s, n.uporabnik)})`);
      L.push("");
    }
  }
  L.push(`## Dostopnost in videz (samodejno)`, "");
  if (!s.dostopnost.length) L.push("Brez najdb.", "");
  else {
    L.push(`| Resnost | Najdba | WCAG | Pojavitev | Funkcije | Perspektive | Primeri |`, `|---|---|---|---|---|---|---|`);
    for (const d of s.dostopnost) L.push(`| ${d.resnost} | ${celica(d.opis)} (${d.id}) | ${d.wcag} | ${d.pojavitev} | ${d.funkcije.length} | ${d.uporabniki.map((u) => imeUporabnika(s, u)).join(", ")} | ${celica(d.primeri.slice(0, 3).join("; "))} |`);
    L.push("");
  }
  L.push(`## Perspektive`, "");
  L.push(`| Uporabnik | Vloga | Perspektiva | Funkcij | Doseženo | Ocena | Obupal pri |`, `|---|---|---|---|---|---|---|`);
  for (const u of s.uporabniki) L.push(`| ${u.ime} (${u.starost}) | ${u.vloga} | ${u.perspektiva} | ${u.funkcij} | ${u.dosezeno} | ${zvezdice(u.povprecnaOcena)} | ${u.obupal.join(", ")} |`);
  L.push("");
  if (s.nepreizkuseno.length) L.push(`**Ne preizkušene v tem obhodu:** ${s.nepreizkuseno.join(", ")}`, "");
  if (s.nedoseženo.length) L.push(`**Nobenemu uporabniku ni uspelo odpreti:** ${s.nedoseženo.join(", ")}`, "");
  return L.join("\n");
}

const esc = (x) => String(x ?? "").replace(/[&<>"]/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" })[c]);

export function htmlObhod(s, cmp, rezultati) {
  const md = markdownObhod(s, cmp);
  // Preprost prikaz Markdowna (tabele, naslovi, seznami) brez knjižnic, plus galerija posnetkov po funkcijah.
  const vrstice = md.split("\n");
  const out = [];
  let tabela = null;
  let seznam = false;
  const inline = (t) => esc(t).replace(/\*\*(.+?)\*\*/g, "<b>$1</b>").replace(/\*(.+?)\*/g, "<i>$1</i>");
  const zapriSeznam = () => seznam && (out.push("</ul>"), (seznam = false));
  for (const l of vrstice) {
    if (l.startsWith("|")) {
      const cells = l.slice(1, -1).split(/(?<!\\)\|/).map((c) => c.trim().replace(/\\([\\|])/g, "$1"));
      if (cells.every((c) => /^-+$/.test(c))) continue;
      if (!tabela) zapriSeznam(), out.push("<table>"), (tabela = "th");
      out.push(`<tr>${cells.map((c) => `<${tabela}>${inline(c)}</${tabela}>`).join("")}</tr>`);
      tabela = "td";
      continue;
    }
    if (tabela) out.push("</table>"), (tabela = null);
    if (l.startsWith("- ")) {
      if (!seznam) out.push("<ul>"), (seznam = true);
      out.push(`<li>${inline(l.slice(2))}</li>`);
      continue;
    }
    zapriSeznam();
    const h = /^(#{1,3}) (.*)/.exec(l);
    if (h) out.push(`<h${h[1].length}>${inline(h[2])}</h${h[1].length}>`);
    else if (l.startsWith("> ")) out.push(`<blockquote>${inline(l.slice(2))}</blockquote>`);
    else if (l.trim() && l !== ">") out.push(`<p>${inline(l)}</p>`);
  }
  if (tabela) out.push("</table>");
  zapriSeznam();
  const galerija = rezultati
    .filter((r) => r.slike?.length)
    .map((r) => `<figure><figcaption>${esc(r.funkcija)} · ${esc(imeUporabnika(s, r.uporabnik))}</figcaption>${r.slike.map((f) => `<a href="${esc(f)}"><img loading="lazy" src="${esc(f)}" alt="${esc(`${r.funkcija}, ${r.uporabnik}`)}"></a>`).join("")}</figure>`)
    .join("");
  return `<!doctype html><html lang="sl"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Obhod digitalnega razreda</title>
<style>body{font:15px/1.5 system-ui,sans-serif;max-width:1200px;margin:2rem auto;padding:0 1rem;color:#1a1a1a}table{border-collapse:collapse;width:100%;margin:.5rem 0 1.5rem;font-size:13px}th,td{border:1px solid #ccc;padding:4px 6px;text-align:left;vertical-align:top}th{background:#f2f2f2}blockquote{margin:.3rem 0;padding:.3rem .8rem;border-left:3px solid #4a6;background:#f6fbf6}h3{margin-top:2rem;border-top:1px solid #ddd;padding-top:1rem}figure{display:inline-block;margin:.5rem;vertical-align:top}figure img{max-height:220px;border:1px solid #ccc;margin-right:4px}figcaption{font-size:12px;color:#555}</style>
${out.join("\n")}
<h2>Posnetki zaslona</h2>${galerija || "<p>Brez posnetkov.</p>"}
</html>`;
}

/** Dnevnik enega uporabnika (vsi koraki, misli, opažanja, ocene). */
export function dnevnikMarkdown(u, rezultati) {
  const L = [`# ${u.ime}, ${u.starost} let (${u.vloga})`, "", u.opis, ""];
  for (const r of rezultati) {
    const f = FUNKCIJE.find((x) => x.id === r.funkcija);
    L.push(`## ${f?.ime || r.funkcija}`, "", `Konec: ${r.konec} · cilj viden: ${r.dosezeno ? "da" : "ne"}${r.ocena ? ` · ocena ${r.ocena.ocena}/5 (${r.ocena.uspelo})` : ""}`, "");
    for (const k of r.koraki) {
      L.push(`${k.i}. *${k.misel}* → **${k.dejanje}**${k.element ? ` ${k.element}` : ""}${k.besedilo ? ` »${k.besedilo}«` : ""}${k.ok ? "" : ` ✗ ${k.sporocilo}`}`);
      for (const o of k.opazke || []) L.push(`   - [${o.vrsta}] ${o.opis}`);
    }
    if (r.ocena) {
      L.push("", `> ${r.ocena.vtis}`, "");
      for (const t of r.ocena.tezave) L.push(`- **${t.resnost}** ${t.opis} → ${t.predlog}`);
    }
    if (r.najdbe.length) L.push("", `Samodejne najdbe: ${r.najdbe.map((n) => `${n.id} (${n.resnost})`).join(", ")}`);
    L.push("");
  }
  return L.join("\n");
}

/** Sprotno poročilo ene funkcije (takoj po pregledu, še pred koncem obhoda): sproti/<funkcija>.md. */
export function sprotiMarkdown(u, rez) {
  const f = FUNKCIJE.find((x) => x.id === rez.funkcija);
  const L = [`## ${f?.ime || rez.funkcija} · ${u.ime} (${u.starost}, ${u.vloga})`, ""];
  L.push(`Konec: ${rez.konec} · cilj viden: ${rez.dosezeno ? "da" : "ne"}${rez.ocena ? ` · ocena ${rez.ocena.ocena}/5 (uspelo: ${rez.ocena.uspelo})` : ""}`, "");
  if (rez.ocena) {
    L.push(`> ${rez.ocena.vtis}`, "");
    for (const t of rez.ocena.tezave) L.push(`- **${t.resnost}** (${t.vrsta}, ${t.kje}): ${t.opis} → *${t.predlog}*`);
    for (const p of rez.ocena.predlogi) L.push(`- predlog: ${p}`);
    if (rez.ocena.dobro.length) L.push(`- dobro: ${rez.ocena.dobro.join("; ")}`);
  }
  for (const n of rez.najdbe) L.push(`- samodejno [${n.resnost}] ${n.opis}${n.stevilo > 1 ? ` (${n.stevilo}×)` : ""}${n.primeri?.length ? `: ${n.primeri.slice(0, 3).join("; ")}` : ""}`);
  for (const d of rez.dogodki.slice(0, 5)) L.push(`- ${d.vrsta}: ${d.opis} (${d.url})`);
  L.push("");
  return L.join("\n");
}
