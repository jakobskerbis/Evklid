// Senčni prototip: popolnost periodičnih rešitev sin/cos/tan pri posebnih vrednostih.
// Enačba f(a*x+b)=vrednost, a!=0; x,b in predlagane veje v enoti pi ali stopinje.
// Enota pi pomeni koeficient pri π (npr. 1/6 pomeni π/6). Vrednosti so eksaktni simbolni tokeni.
// Vse veje {zacetek,perioda} pomenijo zacetek+k*perioda za vsak k v Z.
// Brez numeričnih približkov, splošnega parserja, formalnega certifikata ali PV dokazov.
import { racionalniOrodja } from './jedro-matura-vr-preveri.mjs';
const R=racionalniOrodja(Object.create(null));
const str=r=>r[0].toString()+(r[1]===1n?"":"/"+r[1].toString());
const C=(op,...args)=>R.ev({op,args:args.map(r=>({op:"rat",vrednost:str(r)}))});
const read=s=>{if(typeof s!=="string"||! /^-?\d{1,12}(?:\/[1-9]\d{0,11})?$/.test(s))throw Error("literal");return R.read(s);};
const keys=(o,...k)=>o!==null&&typeof o==="object"&&!Array.isArray(o)&&Object.keys(o).length===k.length&&k.every(x=>Object.hasOwn(o,x));
const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b];}return a;};
const lcm=(a,b)=>a/gcd(a,b)*b;
const mod=(a,b)=>(a%b+b)%b;
const sin=Object.freeze({"0":["0","1"],"1":["1/2"],"-1":["3/2"],"1/2":["1/6","5/6"],"-1/2":["7/6","11/6"],"sqrt2/2":["1/4","3/4"],"-sqrt2/2":["5/4","7/4"],"sqrt3/2":["1/3","2/3"],"-sqrt3/2":["4/3","5/3"]});
const cos=Object.freeze({"0":["1/2","3/2"],"1":["0"],"-1":["1"],"1/2":["1/3","5/3"],"-1/2":["2/3","4/3"],"sqrt2/2":["1/4","7/4"],"-sqrt2/2":["3/4","5/4"],"sqrt3/2":["1/6","11/6"],"-sqrt3/2":["5/6","7/6"]});
const tan=Object.freeze({"0":["0"],"1":["1/4"],"-1":["3/4"],"sqrt3":["1/3"],"-sqrt3":["2/3"],"sqrt3/3":["1/6"],"-sqrt3/3":["5/6"]});
const tables={sin,cos,tan};
const unknown=razlog=>({diagnostika:"brez_sodbe",razlog,dokazi:[]});
function phases(f,v){
 if(typeof v!=="string")throw Error("vrednost");
 if(Object.hasOwn(tables[f],v))return tables[f][v];
 const r=read(v),canonical=str(r);
 if(Object.hasOwn(tables[f],canonical))return tables[f][canonical];
 if(f!=="tan"&&(r[0]>r[1]||r[0]<-r[1]))return [];
 throw Error("nepodprta posebna vrednost");
}
export function preveriPeriodicneResitve(json){
 if(typeof json!=="string"||json.length>8192)return unknown("neveljaven_vhod");
 try{
  const x=JSON.parse(json);
  if(!keys(x,"funkcija","a","b","vrednost","enota","obmocje","veje")||typeof x.funkcija!=="string"||!Object.hasOwn(tables,x.funkcija)||!["pi","stopinje"].includes(x.enota)||x.obmocje!=="R"||!Array.isArray(x.veje)||x.veje.length>16)return unknown("nepodprt_zapis");
  const unit=x.enota==="pi"?[1n,1n]:[180n,1n],a=read(x.a),b=C("div",read(x.b),unit);
  if(a[0]===0n)return unknown("konstantna_faza");
  const expected=phases(x.funkcija,x.vrednost).map(v=>({s:C("div",C("sub",R.read(v),b),a),p:C("div",[x.funkcija==="tan"?1n:2n,1n],C("abs",a))}));
  const proposed=x.veje.map(v=>{
   if(!keys(v,"zacetek","perioda"))throw Error("veja");
   const s=C("div",read(v.zacetek),unit),p=C("div",read(v.perioda),unit);
   if(p[0]<=0n)throw Error("perioda");
   return {s,p};
  });
  const all=[...expected,...proposed];
  if(!all.length)return {diagnostika:"drzi",manjka:null,dodatna:null,ostanki:0,dokazi:[]};
  // Skupna racionalna mreža: vse točke vseh vej so na njej, tudi negativne.
  // Vsaka veja je kongruenčni razred. Primerjamo uniji v eni skupni periodi.
  let scale=1n;
  for(const {s,p} of all){scale=lcm(scale,s[1]);scale=lcm(scale,p[1]);if(scale>1000000000000n)return unknown("prevelika_mreza");}
  const index=r=>r[0]*(scale/r[1]);
  const int=all.map(v=>({s:index(v.s),p:index(v.p)}));
  let period=1n;
  for(const v of int){period=lcm(period,v.p);if(period>1000000000000000n)return unknown("prevelika_perioda");}
  const total=int.reduce((n,v)=>n+period/v.p,0n);
  if(total>8192n)return unknown("prevec_ostankov");
  function union(branches){
   const set=new Set();
   for(const {s,p} of branches)for(let k=mod(s,p);k<period;k+=p)set.add(k);
   return set;
  }
  const want=union(int.slice(0,expected.length)),got=union(int.slice(expected.length));
  const missing=[...want].find(k=>!got.has(k)),extra=[...got].find(k=>!want.has(k));
  const witness=k=>k===undefined?null:str(C("mul",R.read(k.toString()+"/"+scale.toString()),unit));
  return {diagnostika:missing===undefined&&extra===undefined?"drzi":"ne_drzi",manjka:witness(missing),dodatna:witness(extra),enota:x.enota,ostanki:Number(total),dokazi:[]};
 }catch{return unknown("nepodprt_ali_neveljaven_vhod");}
}

// Končni interval v isti enoti kot faza in kandidati. Natančno celoštevilsko
// zaokroževanje indeksa veje, tudi za negativne ulomke. Nikoli Math.floor(Number).
function floorRat([n,d]){return n>=0n?n/d:(n-d+1n)/d;}
function ceilRat([n,d]){return -floorRat([-n,d]);}
function cmp(a,b){const d=a[0]*b[1]-b[0]*a[1];return d<0n?-1:d>0n?1:0;}
/** Vhod kot periodična enačba, toda obmocje={levo,desno,zaprtoLevo,zaprtoDesno}
 *  in resitve:[racionalni literali v isti enoti], ne veje. Obe meji končni.
 *  Podvojeni kandidati se ne štejejo kot dodatne rešitve.
 */
export function preveriTrigInterval(json){
 if(typeof json!=="string"||json.length>8192)return unknown("neveljaven_vhod");
 try{
  const x=JSON.parse(json),o=x?.obmocje;
  if(!keys(x,"funkcija","a","b","vrednost","enota","obmocje","resitve")||typeof x.funkcija!=="string"||!Object.hasOwn(tables,x.funkcija)||!["pi","stopinje"].includes(x.enota)||!keys(o,"levo","desno","zaprtoLevo","zaprtoDesno")||typeof o.zaprtoLevo!=="boolean"||typeof o.zaprtoDesno!=="boolean"||!Array.isArray(x.resitve)||x.resitve.length>256)return unknown("nepodprt_zapis");
  const unit=x.enota==="pi"?[1n,1n]:[180n,1n],a=read(x.a),b=read(x.b),lo=read(o.levo),hi=read(o.desno);
  if(!a[0])return unknown("konstantna_faza");
  const order=cmp(lo,hi);if(order>0)return unknown("obrnjeno_obmocje");
  const proposed=new Set(x.resitve.map(v=>str(read(v))));
  const period=C("div",C("mul",[x.funkcija==="tan"?1n:2n,1n],unit),C("abs",a));
  const bases=phases(x.funkcija,x.vrednost).map(v=>C("div",C("sub",C("mul",R.read(v),unit),b),a));
  const expected=new Set();
  for(const s of bases){
   const l=C("div",C("sub",lo,s),period),h=C("div",C("sub",hi,s),period);
   const from=o.zaprtoLevo?ceilRat(l):floorRat(l)+1n;
   const to=o.zaprtoDesno?floorRat(h):ceilRat(h)-1n;
   if(to-from+1n>4096n)return unknown("prevec_resitev");
   for(let j=from;j<=to;j++){
    expected.add(str(C("add",s,C("mul",[j,1n],period))));
    if(expected.size>4096)return unknown("prevec_resitev");
   }
  }
  const manjka=[...expected].filter(v=>!proposed.has(v)).sort((a,b)=>cmp(R.read(a),R.read(b)));
  const dodatne=[...proposed].filter(v=>!expected.has(v)).sort((a,b)=>cmp(R.read(a),R.read(b)));
  const zunajObmocja=dodatne.filter(v=>{const a=cmp(R.read(v),lo),b=cmp(R.read(v),hi);return a<0||b>0||a===0&&!o.zaprtoLevo||b===0&&!o.zaprtoDesno;});
  return {diagnostika:manjka.length||dodatne.length?"ne_drzi":"drzi",obseg:"koncni_trig_interval",manjka,dodatne,zunajObmocja,steviloResitev:expected.size,enota:x.enota,dokazi:[]};
 }catch{return unknown("nepodprt_ali_neveljaven_vhod");}
}
