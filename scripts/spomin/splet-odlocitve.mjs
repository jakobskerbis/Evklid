// Spletni wiki: stran »Išči odločitve« (iskanje, filtri, kronologija, kaj je novega od zadnjega obiska) in glava posamezne
// odločitve. Vstavi jo scripts/wiki-splet.mjs; odločitve so iz docs/wiki/odlocitve/.
import { lokalne } from "./odlocitve.mjs";
import { razdelki, datumSl, celica, ZAVEZUJE, STANJA, TEME } from "./format.mjs";

const SEZ = (z, k) => z.meta[k] || [];
const pov = (l) => l.map((id) => `[${id}](${id}.md)`).join(", ");
const pr = (l) => l.map((n) => String(n).replace("#", "")).map((n) => (/^\d+$/.test(n) ? `[#${n}](https://github.com/jakobskerbis/Evklid/pull/${n})` : celica(n))).join(", ");

// Glava YAML je v Obsidianu vidna kot lastnosti; na spletu jo pokaže ta tabela.
export function zaSplet(z) {
  const m = z.meta;
  const v = [["Stanje", `**${m.stanje}**${ZAVEZUJE.includes(m.stanje) ? "" : " (ne velja)"}`], ["Zamenjano z", pov(SEZ(z, "nadomescena_z"))], ["Izvedba", m.izvedba], ["Velja od", datumSl(m.velja_od)], ["Potrdil", m.potrdil], ["Dokaz", m.odobritev], ["Vir", m.vir],
    ["Področje", `${m.tema} · ${m.podrocje}`], ["Lastnik", m.lastnik], ["Nadomešča", pov(SEZ(z, "nadomesca"))], ["Izjema od", pov(SEZ(z, "izjema_od"))], ["Povezane", pov(SEZ(z, "povezane"))], ["PR in napake", pr([...SEZ(z, "pr"), ...SEZ(z, "issues")])], ["Datoteke", SEZ(z, "datoteke").map((d) => `\`${celica(d)}\``).join(", ")],
    ["Znova presoditi", m.pregled_ob ? datumSl(m.pregled_ob) : ""], ["Zapis spremenjen", String(m.spremenjeno).replace("T", " ").replace("Z", " UTC")]].filter(([, x]) => x);
  const tabela = `| | |\n|---|---|\n${v.map(([a, b]) => `| ${a} | ${/^\[|`/.test(b) ? b : celica(b)} |`).join("\n")}`;
  const razlaga = m.razlaga ? `\n\n> [!warning] Razlaga koordinatorja, ne beseda j\n> ${celica(m.razlaga)}` : "";
  return z.telo.replace(/^(# .+)\n/, `$1\n\n[Odločitve](../Odlocitve.md)\n\n${tabela}${razlaga}\n`);
}

export function podatki(koren) {
  return {
    teme: TEME, stanja: STANJA, velja: ZAVEZUJE,
    vse: lokalne(koren).map((z) => ({ id: z.id, n: z.meta.naslov, s: z.meta.stanje, i: z.meta.izvedba, t: z.meta.tema, d: z.meta.velja_od, c: z.meta.spremenjeno, p: z.meta.potrdil, l: z.meta.lastnik, z: SEZ(z, "nadomescena_z"), k: z.meta.navodilo || (razdelki(z.telo).get("Odločitev") || "").replace(/\s+/g, " ").slice(0, 260) })),
  };
}

export const SLOG = String.raw`
#filtri{display:grid;grid-template-columns:repeat(auto-fit,minmax(170px,1fr));gap:10px;margin:0 0 14px}
#filtri label{font-size:13px;color:var(--mut)}#filtri .siroko{grid-column:1/-1}
#filtri input,#filtri select{display:block;width:100%;min-height:44px;margin-top:3px;font:16px Inter,system-ui,sans-serif;padding:8px 10px;border:1px solid var(--line);border-radius:10px;background:var(--bg);color:var(--ink)}
#filtri :focus-visible{outline:3px solid var(--acc);outline-offset:2px}
.odl{border-top:1px solid var(--line);padding:12px 0}.odl a{font-weight:600}.odl p{margin:4px 0;font-size:15px}.odl small{color:var(--mut)}
.znak{display:inline-block;font-size:12px;font-weight:600;padding:1px 8px;border-radius:8px;border:1px solid var(--line);margin-right:6px}
.znak.da{background:light-dark(#e3f7ea,#143020);border-color:#16a34a}.znak.ne{background:light-dark(#f3f4f6,#232b3a);text-decoration:line-through}.znak.caka{background:light-dark(#fff3dc,#33260f);border-color:#d97706}`;

// Teče v brskalniku; uporablja esc, vsebina, P in localStorage (če ga ni, »od zadnjega obiska« odpade).
export const KODA = String.raw`
const O = P.odlocitve;
const PRESKOK = { "wiki-pravila": "wiki-navodila", "wiki-stanje": "wiki-spomin-zacni-tukaj" };
let obisk = "";
try { obisk = localStorage.getItem("evklid-wiki-obisk") || ""; localStorage.setItem("evklid-wiki-obisk", new Date().toISOString().slice(0, 16) + "Z"); } catch { /* brez shrambe */ }
const brezS = t => String(t).normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase();
const znak = s => '<span class="znak ' + (O.velja.includes(s) ? "da" : /ČAKA|PREDLAGANO/.test(s) ? "caka" : "ne") + '">' + esc(s) + '</span>';
const slo = d => { const m = /^(\d{4})-(\d{2})-(\d{2})/.exec(d); return m ? +m[3] + ". " + +m[2] + ". " + m[1] : d; };
const izbira = { q: "", s: "velja", t: "", l: "", od: "", r: "novo" };
function pokaziOdlocitve() {
  const mozn = (l, v) => l.map(([a, b]) => '<option value="' + esc(a) + '"' + (a === v ? " selected" : "") + ">" + esc(b) + "</option>").join("");
  const last = [...new Set(O.vse.map(x => x.l))].sort((a, b) => a.localeCompare(b, "sl"));
  const novih = obisk ? O.vse.filter(x => x.c > obisk).length : 0;
  vsebina.innerHTML = '<h1>Išči odločitve</h1><p>Privzeto vidiš samo to, kar <b>velja zdaj</b>. Klik odpre razlog, dokaz odobritve in povezave.' + (obisk ? ' Od tvojega zadnjega obiska je novih ali spremenjenih: <b>' + novih + '</b>.' : '') + '</p>' +
    '<form id="filtri"><label class="siroko">Besede<input id="fq" type="search" autocomplete="off" value="' + esc(izbira.q) + '" placeholder="npr. marža, kartica, zamrznitev"></label>' +
    '<label>Stanje<select id="fs">' + mozn([["velja", "Velja zdaj"], ["", "Vse"], ["ne", "Ne velja več"], ...O.stanja.map(s => [s, s])], izbira.s) + '</select></label>' +
    '<label>Tema<select id="ft">' + mozn([["", "Vse teme"], ...O.teme.map(t => [t, t])], izbira.t) + '</select></label>' +
    '<label>Lastnik<select id="fl">' + mozn([["", "Vsi"], ...last.map(t => [t, t])], izbira.l) + '</select></label>' +
    '<label>Spremenjeno od<input id="fod" type="date" value="' + esc(izbira.od.slice(0, 10)) + '"></label>' +
    '<label>Vrstni red<select id="fr">' + mozn([["novo", "Najnovejše najprej"], ["staro", "Najstarejše najprej"], ["sprem", "Nazadnje spremenjene"]], izbira.r) + '</select></label></form>' +
    '<p id="fn" role="status"></p><div id="fz"></div>';
  $("filtri").onsubmit = e => e.preventDefault();
  $("filtri").oninput = () => { Object.assign(izbira, { q: $("fq").value, s: $("fs").value, t: $("ft").value, l: $("fl").value, od: $("fod").value, r: $("fr").value }); seznamOdlocitev(); };
  seznamOdlocitev();
}
function seznamOdlocitev() {
  const b = brezS(izbira.q).split(/\s+/).filter(Boolean);
  const l = O.vse.filter(x => {
    const v = O.velja.includes(x.s);
    if (izbira.s === "velja" ? !v : izbira.s === "ne" ? !/NADOMEŠČENO|PREKLICANO|ZAVRNJENO/.test(x.s) : izbira.s && x.s !== izbira.s) return false;
    if ((izbira.t && x.t !== izbira.t) || (izbira.l && x.l !== izbira.l) || (izbira.od && x.c < izbira.od)) return false;
    if (!b.length) return true;
    const besedilo = brezS([x.id, x.n, x.k, (poRel.get("wiki/odlocitve/" + x.id + ".md") || {}).md].join(" "));
    return b.every(w => besedilo.includes(w));
  });
  const datum = x => (/^\d/.test(x.d) ? x.d : "0000");
  l.sort((a, c) => izbira.r === "sprem" ? c.c.localeCompare(a.c) || c.id.localeCompare(a.id) : (izbira.r === "staro" ? 1 : -1) * (datum(a).localeCompare(datum(c)) || a.id.localeCompare(c.id)));
  $("fn").textContent = "Zadetkov: " + l.length + " od " + O.vse.length;
  const id = x => "wiki-odlocitve-" + x.toLowerCase();
  $("fz").innerHTML = l.map(x => '<div class="odl">' + znak(x.s) + (obisk && x.c > obisk ? '<span class="znak caka">NOVO</span>' : '') + '<a href="#' + id(x.id) + '">' + esc(x.n) + '</a><p>' + esc(x.k) + '</p><small>' + esc(x.id + " · velja od " + slo(x.d) + " · potrdil " + x.p + " · " + x.i + " · " + x.t) + '</small>' + (x.z.length ? '<p>Zamenjano z: ' + x.z.map(y => '<a href="#' + esc(id(y)) + '">' + esc(y) + '</a>').join(", ") + '</p>' : '') + '</div>').join("");
}`;
