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
  let = years; led = ice; ne = not; ali = or; deli = divides; sod = even; lih = odd; sodo = even; liho = odd; soda = even; liha = odd; ITM = BMI; z DDV = incl. VAT; ZF = SPF; meti = shots; N,iz\\ tal = N,from\\ soil; KM = hp; kot = angle; a.e. = au`);
// Beseda kjer koli v skupini.
const BESEDE = par(`voda=water; vode=water; vodo=water; dan=day; dni=days; leto=year; leta=years; teden=week; zrak=air; zraka=air; plin=gas; ledu=ice; les=wood; telo=body;
  soli=salt; baza=base; baze=base; masa=mass; cena=price; vlak=train; roka=arm; sova=owl; konj=horse; osel=donkey; mula=mule; kisa=vinegar; sode=baking soda;
  jod=iodine; nova=new; prva=first; zdaj=now; prej=before; snov=substance; snovi=substance; vzorca=sample; vsi=all; vse=all; meja=limit; gozd=forest;
  trak=strip; prah=powder; luna=Moon; olje=oil; moka=flour; pica=pizza; pita=pie; igra=game; kruh=bread; sir=cheese; zmes=mixture; faza=phase;
  vir=source; vira=source; viri=sources; brat=brother; bajt=byte; amid=amide; eter=ether; akva=aqua; amin=amine; poti=paths; grb=heads;
  enot=units; neto=net; oddana=lost; prejeta=gained; hitrost=speed; sila=force; stran=side`);
// Samo cel indeks: _{…}, _\mathrm{…}, _\text{…}.
const INDEKSI = par(`ne=no; tr=fr; ef=eff; teor=theor; dej=act; izp=vap; vz=samp; izg=loss; zun=ext; dov=in; odv=out; vst=in; izst=out; not=int; notr=int; pred=before;
  po=after; tal=fus; kor=useful; vl=in; vr=string; kis=acid; suho=dry; lok=loc; izr=calc; izm=meas; mer=meas; tek=run; kal=cal; odp=res; odp.=res;
  dod=add; izs=sec; povp=avg; eksp=exp; krit=crit; nas=sat; ravn=eq; ravn.=eq; potr=req; zg=up; vrt=rot; nad=gauge; pod=sur; hidr=hyd; izol=iso;
  kons=cons; izh=out; vh=in; op=obs; sr=avg; oks=ox; bakt=bact; evk=euk; cit=cyt; vod=aq; rob=edge; mezo=meso; mir=rest; vez=bound; sk=tot; skup=tot; cel=tot;
  cev=tube; bel=white; bel.=white; rum=yellow; vrh=top; tla=bottom; spredaj=front; valj=cyl; stožec=cone; les=wood; led=ice; glc=glc; vezi=bond; sol=salt; ob=ob`);
// Isti indeks ob drugi oznaki pomeni drugo: F_vz je vzgon, A_vz vzorec; \\rho_tek tekočina, t_tek tek; V_izp izpodrinjena prostornina, H_izp izparilna;
// m_soda je masa sode (snov), sicer je »soda« sodo število.
const PO_OZNAKI = par(`F vz=b; j č=b; \\rho tek=liq; V izp=disp; n izp=purge; y izp=purge; I kor=corr; E kor=corr; m tal=soil; m sode=soda; m soda=soda; \\beta tek=liq; V izt=out; F vzg=b; V nad=above; V pot=sub; h pot=sub; P ok=eye; P ob=obj;
  d greben-greben=crest-crest; d greben-dolina=crest-trough`);
const OPERATORJI = [[/\\text\{sin\}/g, "\\text{son}"], [/\\operatorname\{sl\}|\\mathrm\{sl\}(?=\s*[A-Z(])/g, "\\operatorname{tr}"], [/\\operatorname\{sh\}/g, "\\sinh"], [/\\operatorname\{ch\}/g, "\\cosh"], [/\\operatorname\{arsh\}/g, "\\operatorname{arsinh}"], [/\\operatorname\{arch\}/g, "\\operatorname{arcosh}"]];

const SKUPINA = /(_\s*\{?\s*)?\\(text|mathrm|textbf|textit|mathit|mathbf|mbox)\s*\{([^{}]*)\}|(_)\{(\s*[a-zčšž.]{2,}(?:-[a-zčšž]{2,})?\s*)\}/g;
/** Formula, vrstica :::simboli ali napis risbe s prevedenimi kratkimi besedami. */
export function besedeFormule(s) {
  for (const [re, v] of OPERATORJI) s = s.replace(re, v);
  return s.replace(SKUPINA, (m, indeks, _u, vsebina, goli, golo, mesto, celo) => {
    const b = (vsebina ?? golo).trim();
    if (!b) return m;
    let en = indeks || goli ? (PO_OZNAKI.get(`${/(\\?[A-Za-z]+)\}*\s*$/.exec(celo.slice(Math.max(0, mesto - 20), mesto))?.[1]} ${b}`) ?? INDEKSI.get(b)) : undefined;
    en ??= FRAZE.get(b) ?? (/^let\b/.test(b) ? undefined : b.replace(/(?<![\p{L}\\])\p{Ll}+(?!\p{L})/gu, (w) => BESEDE.get(w) ?? w));
    return en === undefined || en === b ? m : m.replace(b, () => en);
  });
}
// Stolpec enot v :::simboli (»oznaka | pomen | formula | enota | opomba«); prevajalec ga ne vidi.
const ENOTE = par(`dan=day; dni=days; leto=year; let=years; leta=years; teden=week; tedni=weeks; mesec=month; meseci=months; ura=hour; ure=hours; mio.=million; ali=or; uši=aphids; besed=words; bajt=byte;
  nukleotidov=nucleotides; delcev=particles; kosov=pieces; oseb=people; bakterij=bacteria`);
const enote = (blok) =>
  blok
    .split("\n")
    .map((v) => {
      const d = v.split(/(?<!\\)\|/);
      if (d.length > 3) d[3] = d[3].replace(/\p{Ll}+\.?/gu, (w) => ENOTE.get(w) ?? w);
      return d.join("|");
    })
    .join("\n");
/** Celo besedilo prevoda: brez glave, bloka <<RACUN …>> in programske kode. */
export const besedeVPrevodu = (md) =>
  md
    .split(/(^---\n[\s\S]*?\n---\n|<<\s*RA[CČ]UN\b[\s\S]*?>>|```[\s\S]*?```)/)
    .map((k, i) => (i % 2 ? k : besedeFormule(k.replace(/^:::[ \t]*simboli[ \t]*\n[\s\S]*?^:::[ \t]*$/gm, enote)).replace(/(?<![\p{L}.])a\.e\.(?!\p{L})/gu, "au")))
    .join("");
