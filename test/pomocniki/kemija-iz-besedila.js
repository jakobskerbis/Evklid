// Neodvisno reševanje kemijskih nalog iz BESEDILA (ne iz kode ali tabel generatorjev): razčlenjevalnik formul in enačb,
// elektronski pari po oktetu, elektroni iz oksidacijskih števil. Uporablja test/practice/oblike-kem.test.js.

export const SIMBOL = { vodika: "H", vodikovih: "H", helija: "He", litija: "Li", berilija: "Be", bora: "B", ogljika: "C", ogljikovih: "C", dušika: "N", kisika: "O", kisikovih: "O", fluora: "F", neona: "Ne", natrija: "Na", magnezija: "Mg", aluminija: "Al", silicija: "Si", fosforja: "P", žvepla: "S", klora: "Cl", argona: "Ar", kalija: "K", kalcija: "Ca", železa: "Fe" };
const VRSTNO = Object.fromEntries("H He Li Be B C N O F Ne Na Mg Al Si P S Cl Ar K Ca".split(" ").map((e, i) => [e, i + 1]));
const MOLEKULE = { vodika: "H2", kisika: "O2", dušika: "N2", klora: "Cl2", vode: "H2O", amonijaka: "NH3", "ogljikovega dioksida": "CO2", "ogljikovega oksida": "CO", metana: "CH4", etana: "C2H6", propana: "C3H8", butana: "C4H10", "vodikovega klorida": "HCl", "žveplovega dioksida": "SO2", "žveplovega trioksida": "SO3", "dušikovega oksida": "NO", "dušikovega dioksida": "NO2", "vodikovega peroksida": "H2O2", etanola: "C2H5OH" };
const VODIKOVI_IONI = { HCl: 1, HNO3: 1, H2SO4: 2, H3PO4: 3, CH3COOH: 1 };

// zaokrožene relativne atomske mase iz šolskega periodnega sistema
const MASA = { H: 1, C: 12, N: 14, O: 16, Na: 23, Mg: 24, S: 32, Cl: 35.5, K: 39, Ca: 40 };
const molska = (atomi) => Object.entries(atomi).reduce((v, [e, k]) => v + k * MASA[e], 0);

const goli = (tex) => tex.replace(/\\mathrm|\\,|\\|[{}\s_]/g, "");
/** Atomi in naboj delca v zapisu LaTeX: \mathrm{Cr_2O_7^{2-}} → { atomi: { Cr: 2, O: 7 }, naboj: -2 }. */
export function delec(tex) {
  let naboj = 0;
  const s = goli(tex.replace(/\^\{?(\d*)([+-])\}?/g, (_, n, z) => ((naboj += (z === "+" ? 1 : -1) * Number(n || 1)), "")).replace(/\{[-=]\}/g, ""));
  const sklad = [{}];
  for (const m of s.matchAll(/([A-Z][a-z]?)(\d*)|(\()|\)(\d*)/g)) {
    if (m[3]) sklad.push({});
    else {
      const del = m[1] ? { [m[1]]: 1 } : sklad.pop();
      const k = Number((m[1] ? m[2] : m[4]) || 1);
      for (const [e, n] of Object.entries(del)) sklad.at(-1)[e] = (sklad.at(-1)[e] || 0) + n * k;
    }
  }
  if (sklad.length !== 1) throw new Error(`oklepaji: ${tex}`);
  return { atomi: sklad[0], naboj };
}

/** Enačba → leva in desna stran s koeficienti: [{ k, tex }]. */
export function razcleni(enacba) {
  const stran = (s) => s.split(/ \+ /).map((clen) => {
    const m = clen.trim().replace(/^\\mathrm\{(?=\d)/, "").match(/^(\d*)(?:\\,)?(.*)$/);
    return { k: Number(m[1] || 1), tex: m[2] };
  });
  const [l, d] = enacba.split("\\rightarrow");
  return { l: stran(l), d: stran(d) };
}
const vsota = (stran) => {
  const v = { naboj: 0 };
  for (const { k, tex } of stran) {
    const { atomi, naboj } = delec(tex);
    v.naboj += k * naboj;
    for (const [e, n] of Object.entries(atomi)) v[e] = (v[e] || 0) + k * n;
  }
  return JSON.stringify(Object.entries(v).sort());
};
/** Ali je enačba urejena (atomi vsakega elementa in skupni naboj)? */
export const urejena = (enacba) => {
  const { l, d } = razcleni(enacba);
  return vsota(l) === vsota(d);
};

const lupine = (Z) => {
  const v = [];
  for (const n of [2, 8, 8, 2]) if (Z > 0) (v.push(Math.min(n, Z)), (Z -= n));
  return v;
};
const zunanji = (e) => lupine(VRSTNO[e]).at(-1);
/** Vezni in nevezni pari molekule: manjkajoči elektroni do okteta (pri vodiku do dveh) so v veznih parih. */
function pari(atomi) {
  let ima = 0, hoce = 0;
  for (const [e, n] of Object.entries(atomi)) (ima += n * zunanji(e)), (hoce += n * (e === "H" ? 2 : 8));
  const vezni = (hoce - ima) / 2;
  return { ima, vezni, nevezni: ima / 2 - vezni };
}
const STALNA = { O: -2, H: 1, Na: 1, Mg: 2, Cl: -1 };
function oksidacijska(tex) {
  const { atomi, naboj } = delec(tex);
  const el = Object.keys(atomi);
  if (el.length === 1) return { [el[0]]: naboj / atomi[el[0]] };
  const v = Object.fromEntries(el.filter((e) => e in STALNA).map((e) => [e, STALNA[e]]));
  const ostane = naboj - Object.entries(v).reduce((s, [e, x]) => s + x * atomi[e], 0);
  for (const e of el) v[e] ??= ostane / atomi[e];
  return v;
}
/** Število elektronov, ki po enačbi preidejo z reducenta na oksidant. */
function preneseni({ l, d }) {
  const sprem = {};
  for (const [stran, z] of [[l, -1], [d, 1]])
    for (const { k, tex } of stran) for (const [e, x] of Object.entries(oksidacijska(tex))) sprem[e] = (sprem[e] || 0) + z * k * x * delec(tex).atomi[e];
  const plus = Object.values(sprem).reduce((s, x) => s + Math.max(0, x), 0);
  const minus = Object.values(sprem).reduce((s, x) => s - Math.min(0, x), 0);
  if (Math.abs(plus - minus) > 1e-9) throw new Error(`elektroni ${JSON.stringify(sprem)}`);
  return plus;
}

const stevilo = (s) => Number(s.replace(/\{,\}/g, ".").replace(/\\ /g, ""));
/** Podatki naloge: formule in števila med $…$ po vrsti; g(enota) vrne vsa števila s to enoto. */
function beri(besedilo) {
  const M = [...besedilo.matchAll(/\$+([^$]+)\$+/g)].map((m) => m[1]);
  const n = M.map((x) => x.match(/^-?\d+(?:\\ \d{3})*(?:\{,\}\d+)?(?=$|\\ |\\,|\s|[^\d{])/)?.[0]).filter(Boolean).map(stevilo);
  const enota = (u) => [...besedilo.matchAll(/\$([\d\\ {},]+)\\ \\mathrm\{([^$]*)\}\$/g)].filter((m) => m[2] === u).map((m) => stevilo(m[1]));
  return { M, n, enota, formule: M.filter((x) => /^\\mathrm\{[A-Z(]/.test(x) && !x.includes("rightarrow")), enacba: M.find((x) => x.includes("rightarrow")) };
}
const skupina = (s) => (s > 2 ? s - 10 : s); // zunanji elektroni
const ioniKislineBaze = (tex) => VODIKOVI_IONI[goli(tex)] ?? delec(tex).atomi.O;
const koef = (stran, tex) => {
  const x = stran.find((c) => goli(c.tex) === goli(tex));
  if (!x) throw new Error(`${tex} ni na pričakovani strani enačbe`);
  return x.k;
};

/** Pari [vzorec besedila, rešitev iz podatkov]; prvi, ki se ujema, velja. */
const OBLIKE = [
  [/šestim raztopinam/, ({ n }, x) => n.filter((v) => (/kislih/.test(x) ? v < 7 : v > 7)).length],
  [/Za koliko enot se pH/, ({ n }) => Math.abs(7 - n[0])],
  [/^Raztopina A ima pH|Kolikokrat manj oksonijevih/, ({ n }) => 10 ** (n[1] - n[0])],
  [/Kolikšen je takrat pH/, ({ n }, x) => n[0] - (/-krat več/.test(x) ? 1 : -1) * Math.log10(stevilo(x.match(/\$([\d\\ ]+)\$-krat/)[1]))],
  [/popolnoma razpade na ione/, ({ n, formule }) => n[0] * delec(formule[0]).atomi.O],
  [/^V vodi raztopimo/, ({ n, formule: [a, b] }) => (n[0] * ioniKislineBaze(a)) / ioniKislineBaze(b)],
  [/popolnoma nevtralizira/, ({ n, formule: [a, b] }) => (n[0] * ioniKislineBaze(b)) / ioniKislineBaze(a)],
  [/^Koliko atomov \S+ je v zapisu/, ({ M }, x) => {
    const m = M[0].match(/^(\d*)(?:\\,)?(.*)$/);
    return Number(m[1] || 1) * delec(m[2]).atomi[SIMBOL[x.split(" ")[2]]];
  }],
  [/kvadratek/, ({ enacba }) => {
    const v = Array.from({ length: 40 }, (_, i) => i + 1).filter((k) => urejena(enacba.replace(/\\square(\\,)?/, `${k}\\,`)));
    if (v.length !== 1) throw new Error(`koeficient ni enoličen: ${v}`);
    return v[0];
  }],
  [/^Reakcija poteka po enačbi/, ({ enacba }, x) => {
    const [, isk, nastane, N, dan] = x.match(/Koliko molekul (.+?) (nastane|potrebujemo).*?\$([\d\\ ]+)\$ molekul (.+?)\?/);
    const { l, d } = razcleni(enacba);
    return (stevilo(N) * koef(nastane === "nastane" ? d : l, MOLEKULE[isk])) / koef(l, MOLEKULE[dan]);
  }],
  [/masnem razmerju približno/, ({ M, enota }, x) => {
    const [a, b] = M.find((s) => /^\d+ : \d+$/.test(s)).split(" : ").map(Number);
    const [m1, m2] = enota("g");
    return /ostane\?/.test(x) ? m2 - (m1 * b) / a : (m1 * (a + b)) / a;
  }],
  [/^\$.* popolnoma zreagira .* nastane\?$/, ({ enota }) => enota("g")[0] + enota("g")[1]],
  [/se je porabilo\?/, ({ enota }) => enota("g")[1] - enota("g")[0]],
  [/ušlo v zrak/, ({ enota }) => enota("g")[0] - enota("g")[1]],
  [/Kolikšno je masno število tega atoma/, ({ n }) => n[0] + n[1]],
  [/Koliko protonov, nevtronov in elektronov skupaj/, ({ M }) => {
    const [, A, Z, s, k, z] = M[0].match(/\^\{(\d+)\}_\{(\d+)\}([A-Z][a-z]?)\^\{(\d*)([+-])\}/);
    if (VRSTNO[s] !== Number(Z)) throw new Error(`vrstno število ${s}`);
    return Number(A) + Number(Z) - (z === "+" ? 1 : -1) * Number(k || 1);
  }],
  [/^Dana sta izotopa|^Koliko nevtronov ima izotop/, ({ M }, x) => M.reduce((v, q) => {
    const [, A, Z, s] = q.match(/\^\{(\d+)\}_\{(\d+)\}([A-Z][a-z]?)/);
    if (VRSTNO[s] !== Number(Z) || SIMBOL[x.match(/izotopa? (\S+)/)[1]] !== s) throw new Error(`izotop ${q}`);
    return v + Number(A) - Number(Z);
  }, 0)],
  [/nevtron\S* več kot protonov/, ({ n }) => (n[0] - n[1]) / 2],
  [/^Naravna zmes/, (_, x) => {
    const w = [...x.matchAll(/\$([\d{},]+)\\ \\%\$ izotopa \$\\mathrm\{\^\{(\d+)\}/g)].map((m) => [stevilo(m[1]), Number(m[2])]);
    if (Math.abs(w[0][0] + w[1][0] - 100) > 1e-9) throw new Error("deleža nista skupaj 100 %");
    return (w[0][0] * w[0][1] + w[1][0] * w[1][1]) / 100;
  }],
  [/^Atom elementa ima elektrone v lupinah.*vrstno število/, ({ n }) => n.reduce((a, b) => a + b)],
  [/^Atom elementa ima elektrone v lupinah.*V kateri skupini/, ({ n }) => (n.at(-1) <= 2 ? n.at(-1) : n.at(-1) + 10)],
  [/^Atom elementa ima elektrone v lupinah.*V kateri periodi/, ({ n }) => n.length],
  [/^Element glavne skupine/, ({ n: [p, s] }) => [2, 8, 8].slice(0, p - 1).reduce((a, b) => a + b, 0) + skupina(s)],
  [/^Košček/, ({ n }) => n[0] * n[1]],
  [/izpodrine/, ({ n }) => n[0] / n[1]],
  [/^Pri reakciji \$\d+\$ atomov .* odda vsak/, ({ n }, x) => n[0] * skupina(Number(x.match(/\((\d+)\. skupina/)[1]))],
  [/^Vsak od .* sprejme/, ({ n }, x) => n[0] * (18 - Number(x.match(/\((\d+)\. skupina/)[1]))],
  [/Koliko litrov \S+ je v tem zraku/, ({ n }) => (n[0] * n[1]) / 100],
  [/^Učilnica/, ({ n }) => (n[0] * n[1] * n[2] * n[3]) / 100],
  [/dvoatomnih molekul/, ({ n, formule }) => {
    const [k, h] = Object.values(delec(formule[0]).atomi);
    return ((n[0] / k) * h) / 2;
  }],
  [/^Za nevtralizacijo/, ({ n }) => (n[1] * n[2]) / n[0]],
  [/^Pri nevtralizaciji po enačbi/, ({ enota, enacba }) => {
    const [m1, m2, m] = enota("g");
    const [kislina, baza] = razcleni(enacba).l.map(({ k, tex }) => k * molska(delec(tex).atomi));
    if (m1 !== kislina || m2 !== baza) throw new Error(`masi po enačbi: ${kislina} in ${baza}, v besedilu ${m1} in ${m2}`);
    return (m * m2) / m1;
  }],
  [/Koliko gramov soli/, ({ enota }) => enota("g")[0] + enota("g")[1] - enota("g")[2]],
  [/^V drobnem kristalu/, ({ n, formule: [sp, dan, isk] }) => {
    const at = delec(sp).atomi;
    const e = (t) => Object.keys(delec(t).atomi)[0];
    return (n[0] * at[e(isk)]) / at[e(dan)];
  }],
  [/odda vsak atom kovine/, ({ formule }) => {
    const [k, a] = Object.values(delec(formule[1]).atomi);
    return (-delec(formule[2]).naboj * a) / k;
  }],
  [/preide z atomov/, ({ n, formule }, x) => {
    const at = delec(formule[0]).atomi;
    const k = SIMBOL[x.match(/z atomov (\S+)/)[1]];
    return n[0] * at[k] * zunanji(k);
  }],
  [/veznih \(skupnih\)/, ({ n, formule }) => n[0] * pari(delec(formule[0]).atomi).vezni],
  [/neveznih \(prostih\)/, ({ n, formule }) => n[0] * pari(delec(formule[0]).atomi).nevezni],
  [/\(valenčnih\)/, ({ n, formule }) => n[0] * pari(delec(formule[0]).atomi).ima],
  [/^Atom \S+ je v \d+\. skupini/, ({ n }, x) => n[0] * (18 - Number(x.match(/je v (\d+)/)[1]))],
  [/^Izračunaj molsko maso|^Kolikšen je masni delež/, ({ formule }, x) => {
    const at = delec(formule[0]).atomi;
    const Ar = Object.fromEntries([...x.matchAll(/A_r\(\\mathrm\{(\w+)\}\) = (\d+)/g)].map((m) => [m[1], Number(m[2])]));
    for (const [e, v] of Object.entries(Ar)) if (v !== MASA[e]) throw new Error(`A_r(${e}) = ${v}`);
    const M = molska(at);
    const e = SIMBOL[x.match(/masni delež (\S+) v/)?.[1]];
    return e ? (100 * at[e] * Ar[e]) / M : M;
  }],
  [/^Tripeptid nastane iz molekul/, ({ formule }, x) => {
    const e = /vodikovih/.test(x) ? "H" : "O";
    return formule.reduce((v, t) => v + delec(t).atomi[e], 0) - (e === "H" ? 4 : 2);
  }],
  [/peptid nastane iz aminokislin/, ({ enota }) => {
    const m = enota("g/mol").slice(0, -1);
    return m.reduce((a, b) => a + b) - 18 * (m.length - 1);
  }],
  [/^Gospodinjstvo/, ({ n }) => n[0] * n[2]],
  [/^Pri popolnem gorenju iz/, ({ enota, formule }) => {
    const [m1, co2, m] = enota("g");
    const { C, H } = delec(formule[0]).atomi;
    if (m1 !== 12 * C + H || co2 !== 44 * C) throw new Error("masi v besedilu nista stehiometrični");
    return (m * co2) / m1;
  }],
  [/^Pri popolnem gorenju \$1/, ({ enota }) => (enota("kg").at(-1) * enota("MJ")[0]) / enota("MJ")[1]],
  [/^Koliko mililitrov etanola/, ({ n }) => (n[0] * n[1] + n[2] * n[3]) / 100],
  [/^Popolnoma zgor/, ({ n, formule }, x) => n[0] * (/dioksida/.test(x) ? delec(formule[0]).atomi.C : delec(formule[0]).atomi.H / 2)],
  [/^V lekarni/, ({ n }) => (n[0] * n[1]) / n[2]],
  [/hidrolizi se molekula/, ({ n }) => n[0] - 1],
  [/v nerazvejano verigo/, ({ n, formule }, x) => {
    const e = SIMBOL[x.match(/Koliko (\S+) atomov/)[1]];
    return n[0] * delec(formule[0]).atomi[e] - { H: 2, O: 1, C: 0 }[e] * (n[0] - 1);
  }],
  [/^V \$100/, ({ n }) => (n[1] * n[3] * n[4]) / 100],
  [/^Molekula polisaharida/, ({ n }) => n[0] * n[1] - (n[0] - 1) * n[2]],
  [/peptidnih vezi je v vseh/, ({ n }) => n[0] * (n[1] - 1)],
  [/^Porcija/, ({ n }) => ((n[0] * n[1]) / 100) * n[3]],
  [/^Beljakovine vsebujejo/, ({ n }) => (n[1] / n[0]) * 100],
  [/^Beljakovina ima molsko/, ({ n }) => n[0] / n[1]],
  [/^Beljakovina ima \$/, ({ n }) => n[0] * n[1]],
  [/molov elektronov/, ({ enacba, enota, formule }) => (enota("mol")[0] * preneseni(razcleni(enacba))) / koef(razcleni(enacba).l, formule[0])],
  [/^Po enačbi/, ({ enacba, enota, formule: [dan, isk] }) => (enota("mol")[0] * koef(razcleni(enacba).l, isk)) / koef(razcleni(enacba).l, dan)],
  [/^Pri titraciji|^Vzorec vsebuje/, ({ enacba, n, formule }, x) => {
    const { l } = razcleni(enacba);
    const kO = koef(l, formule.find((t) => /MnO|Cr_/.test(t)));
    const kR = koef(l, /železovih/.test(x) ? "Fe^2+" : /oksalat/.test(x) ? "C_2O_4^2-" : "H_2O_2");
    return /^Pri/.test(x) ? ((n[1] * n[2]) / n[0]) * (kR / kO) : (n[0] * kO) / kR / n[1];
  }],
];

/** Rezultat številske naloge iz besedila; undefined, če oblike ne poznamo. */
export function resiIzBesedila(besedilo) {
  const oblika = OBLIKE.find(([vzorec]) => vzorec.test(besedilo));
  return oblika?.[1](beri(besedilo), besedilo);
}
export const STEVILO_OBLIK = OBLIKE.length;
/** Katera oblika (indeks) reši besedilo; za preverjanje, da test res pokrije vse oblike. */
export const indeksOblike = (besedilo) => OBLIKE.findIndex(([vzorec]) => vzorec.test(besedilo));
