// Kratke slovenske besede in okrajšave v formulah (»T_{\text{voda}}«, »5\,\mathrm{dni}«, »v_{vrh}«), ki jih lekcije.mjs
// prevajalcu ne pokaže (do štiri črke brez šumnikov so videti kot enota). Zamenjava je enaka v formuli, v razlagi oznak
// (:::simboli) in v napisu risbe, zato klik na simbol še najde pomen. Popravi že sestavljene prevode:
//   node scripts/prevodi/besede-formul.mjs
// Drugi zagon ne sme spremeniti ničesar: angleška beseda, ki je hkrati slovenski ključ (soda, not), potrebuje svoj izid
// (test/vsebina/besede-formul.test.js).
const par = (s) => new Map(s.trim().split(/\s*;\s*/).filter(Boolean).map((x) => x.split("=").map((y) => y.trim())));
// Cela skupina \text{…}, \mathrm{…} (tudi v indeksu).
const FRAZE = par(`vsaj dva isti dan = at least two on the same day; vsaj en = at least one; vsaj = at least; suhi zrak = dry air; red vezi = bond order;
  samo za = only for; delo v kWh = energy in kWh; cena 1 kosa = price of 1 piece; vseh sil = all forces; mio. let = million years; os = axis;
  let = years; led = ice; ne = not; ali = or; deli = divides; sod = even; lih = odd; sodo = even; liho = odd; soda = even; liha = odd; ITM = BMI; z DDV = incl. VAT; ZF = SPF; meti = shots; N,iz\\ tal = N,from\\ soil; KM = hp; kot = angle; a.e. = au; a.\\,e. = au; pl = LSA; kat. = cat.`);
// Beseda kjer koli v skupini.
const BESEDE = par(`voda=water; vode=water; vodo=water; dan=day; dni=days; leto=year; leta=years; teden=week; zrak=air; zraka=air; plin=gas; ledu=ice; les=wood; telo=body;
  soli=salt; baza=base; baze=base; masa=mass; cena=price; vlak=train; roka=arm; sova=owl; konj=horse; osel=donkey; mula=mule; kisa=vinegar; sode=baking soda;
  jod=iodine; nova=new; prva=first; zdaj=now; prej=before; snov=substance; snovi=substance; vzorca=sample; vsi=all; vse=all; meja=limit; gozd=forest;
  trak=strip; prah=powder; luna=Moon; olje=oil; moka=flour; pica=pizza; pita=pie; igra=game; kruh=bread; sir=cheese; zmes=mixture; faza=phase;
  vir=source; vira=source; viri=sources; brat=brother; bajt=byte; amid=amide; eter=ether; akva=aqua; amin=amine; poti=paths; grb=heads;
  enot=units; goli=goals; neto=net; oddana=lost; prejeta=gained; hitrost=speed; sila=force; stran=side; oks=ox`);
// Samo cel indeks: _{…}, _\mathrm{…}, _\text{…}.
const INDEKSI = par(`ne=no; tr=fr; ef=eff; teor=theor; dej=act; izp=vap; vz=samp; izg=loss; zun=ext; dov=in; odv=out; vst=in; izst=out; not=int; notr=int; pred=before;
  po=after; tal=fus; kor=useful; vl=in; vr=string; kis=acid; suho=dry; lok=loc; izr=calc; izm=meas; mer=meas; tek=run; kal=cal; odp=res; odp.=res;
  dod=add; izs=sec; povp=avg; eksp=exp; krit=crit; nas=sat; ravn=eq; ravn.=eq; potr=req; zg=up; vrt=rot; nad=gauge; pod=sur; hidr=hyd; izol=iso;
  kons=cons; izh=out; vh=in; op=obs; sr=avg; oks=ox; bakt=bact; evk=euk; cit=cyt; vod=aq; rob=edge; mezo=meso; mir=rest; vez=bound; sk=tot; skup=tot; cel=tot;
  cev=tube; bel=white; bel.=white; rum=yellow; vrh=top; tla=bottom; vzb=exc; spredaj=front; valj=cyl; stožec=cone; les=wood; led=ice; glc=glc; vezi=bond; sol=salt; ob=obj;
  dop=allow; kr=cr; kol=col; ms=cm; mr=latt; tv=f; sis=sys; iz=ins; kat=cat; hl=fridge; ok=surr; oh=carb; zun=ext; OS=OM; PK=FC; TV=WP`);
// Isti indeks ob drugi oznaki pomeni drugo: F_vz je vzgon, A_vz vzorec; \\rho_tek tekočina, t_tek tek; V_izp izpodrinjena prostornina, H_izp izparilna;
// Q_pl je delo plina, S_pl plašč; W_pr prožnostna, j_pr prosti tok, σ_pr primerjalna napetost; K_sp ostane topnostni produkt, V_sp je spodnja stran.
// m_soda je masa sode (snov), sicer je »soda« sodo število.
const PO_OZNAKI = par(`F vz=b; j č=b; \\rho tek=liq; V izp=disp; n izp=purge; y izp=purge; I kor=corr; E kor=corr; m tal=soil; m sode=soda; m soda=soda; \\beta tek=liq; V izt=out; F vzg=b; V nad=above; V pot=sub; h pot=sub; P ok=eye; P ob=obj; f ok=eye;
  S pl=lat; P pl=lat; A pl=gas; m pl=pl; W pr=el; j pr=free; \\varrho pr=free; \\sigma pr=eq; V sp=low; g sp=low; p sp=low; v sp=low; T ln=lm; I ob=enc; I obj=enc; m OH=carb;
  V mp=dead; V pre=in; V dr=other; h č=p; w č=p; G č=p; t č=w; n roka=hand; E sp=low; t let=flight; \\Delta tr=trs; z tr=tr; z nih=vib; \\nu kr=rev; \\mu pl=gas;
  d greben-greben=crest-crest; d greben-dolina=crest-trough`);
const OPERATORJI = [[/(?<=\{\s*|_)p\s?0(?:\{,\}|,)2/g, "p0.2"], [/\\text\{sin\}/g, "\\text{son}"], [/\\operatorname\{sl\}|\\mathrm\{sl\}(?=\s*[A-Z(])/g, "\\operatorname{tr}"], [/\\operatorname\{rang\}/g, "\\operatorname{rank}"], [/\\operatorname\{Lin\}/g, "\\operatorname{span}"], [/\\operatorname\{rot\}/g, "\\operatorname{curl}"], [/\\operatorname\{sh\}/g, "\\sinh"], [/\\operatorname\{ch\}/g, "\\cosh"], [/\\operatorname\{arsh\}/g, "\\operatorname{arsinh}"], [/\\operatorname\{arch\}/g, "\\operatorname{arcosh}"]];

// Velike kratice količin: \mathrm{KIK}, \mathrm{KIK_{OS}} (kationska izmenjalna kapaciteta), \text{US} (umiljenje), \mathrm{FN} (formalni naboj) …
const KRATICE = par(`KPC=BCC; KPloC=FCC; KIK=CEC; OST=SOM; RDV=PAW; FN=FC; FZ=APF; US=SV`);
const KRATICA = new RegExp(`(\\\\(?:text|mathrm)\\{)(${[...KRATICE.keys()].join("|")})(?=[}_])`, "g");

const SKUPINA = /([_^]\s*\{?\s*(?:[A-Za-z\d],\s*)?)?\\(text|mathrm|textbf|textit|mathit|mathbf|mbox)\s*\{([^{}]*)\}|(_)\{(\s*(?:(?:[A-Za-z\d],)?[a-zčšž.]{2,}(?:-[a-zčšž]{2,}|,?\d+)?|OS|PK|TV)\s*)\}/g;
// Pomen indeksa ob oznaki pred njim; sestavljen indeks (»nad,1«, »tr1«) po delih.
const indeks = (oznaka, b) => PO_OZNAKI.get(`${oznaka} ${b}`) ?? INDEKSI.get(b);
function pomenIndeksa(oznaka, b) {
  const cel = indeks(oznaka, b);
  if (cel !== undefined || FRAZE.has(b) || !/[\d,]/.test(b)) return cel;
  const deli = b.split(/([\d,\s]+)/).map((d) => indeks(oznaka, d) ?? d).join("");
  return deli === b ? undefined : deli;
}
/** Formula, vrstica :::simboli ali napis risbe s prevedenimi kratkimi besedami. */
export function besedeFormule(s) {
  for (const [re, v] of OPERATORJI) s = s.replace(re, v);
  s = s.replace(KRATICA, (_, zacetek, k) => zacetek + KRATICE.get(k));
  return s.replace(SKUPINA, (m, vIndeksu, _u, vsebina, goli, golo, mesto, celo) => {
    const b = (vsebina ?? golo).trim();
    if (!b) return m;
    let en = vIndeksu || goli ? pomenIndeksa(/(\\?[A-Za-z]+)\}*\s*$/.exec(celo.slice(Math.max(0, mesto - 20), mesto))?.[1], b) : undefined;
    en ??= FRAZE.get(b) ?? (/^let\b/.test(b) ? undefined : b.replace(/(?<![\p{L}\\])\p{Ll}+(?!\p{L})/gu, (w) => BESEDE.get(w) ?? w));
    if (en === undefined || en === b) return m;
    const k = m.lastIndexOf(b); // ne prvi: »\text{te}« ima »te« že v ukazu
    return m.slice(0, k) + en + m.slice(k + b.length);
  });
}
// Stolpec enot v :::simboli (»oznaka | pomen | formula | enota | opomba«); prevajalec ga ne vidi.
const ENOTE = par(`dan=day; dni=days; leto=year; let=years; leta=years; teden=week; tedni=weeks; mesec=month; meseci=months; ura=hour; ure=hours; mio.=million; ali=or; uši=aphids; besed=words; bajt=byte; milijon=million; kos=piece;
  nukleotidov=nucleotides; delcev=particles; kosov=pieces; oseb=people; bakterij=bacteria`);
const ENOTE_FRAZE = [[/enota meritve/g, "unit of measurement"], [/na (\d+ m?g) topila/g, "per $1 of solvent"]];
// Oznaka v opombi brez $…$ (»rezultanta F = F_vz − mg«) dobi isti indeks kot v formuli.
const oznakeOpombe = (d) => d.split(/(\$[^$]*\$)/).map((x, i) => (i % 2 ? x : x.replace(/(?<![\p{L}\\_])(\p{L}{1,3})_(\p{L}{2,})(?![\p{L}_{])/gu, (m, o, b) => (indeks(GRSKE[o] ?? o, b) ? `${o}_${indeks(GRSKE[o] ?? o, b)}` : m)))).join("");
const GRSKE = { ρ: "\\rho", σ: "\\sigma", β: "\\beta" };
const enote = (blok) =>
  blok
    .split("\n")
    .map((v) => {
      const d = v.split(/(?<!\\)\|/);
      if (d.length > 3) d[3] = ENOTE_FRAZE.reduce((e, [re, v]) => e.replace(re, v), d[3]).replace(/\p{Ll}+\.?/gu, (w) => ENOTE.get(w) ?? w);
      for (let i = 4; i < d.length; i++) d[i] = oznakeOpombe(d[i]);
      return d.join("|");
    })
    .join("\n");
/** Celo besedilo prevoda: brez glave, bloka <<RACUN …>> in programske kode. */
export const besedeVPrevodu = (md) =>
  md
    .split(/(^---\n[\s\S]*?\n---\n|<<\s*RA[CČ]UN\b[\s\S]*?>>|```[\s\S]*?```)/)
    .map((k, i) => (i % 2 ? k : besedeFormule(k.replace(/^:::[ \t]*simboli[ \t]*\n[\s\S]*?^:::[ \t]*$/gm, enote)).replace(/(?<![\p{L}.])a\.e\.(?!\p{L})/gu, "au")))
    .join("");
