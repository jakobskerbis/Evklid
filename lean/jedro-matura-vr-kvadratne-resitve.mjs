// Izolirani prototip FUN-017: popolnost realnih rešitev ax²+bx+c=0.
// Vhod: racionalni koeficienti in kandidati p+q*sqrt(d), d>=0.
// Ni parser, Lean certifikat implementacije ali produkcijski PV motor.
import { racionalniOrodja } from './jedro-matura-vr-preveri.mjs';
const R=racionalniOrodja(Object.create(null));
const str=r=>r[0].toString()+(r[1]===1n?"":"/"+r[1].toString());
const N=r=>({op:"rat",vrednost:str(r)});
const C=(op,...args)=>R.ev({op,args:args.map(N)});
const zero=[0n,1n],two=[2n,1n],four=[4n,1n];
const sign=r=>r[0]<0n?-1:r[0]>0n?1:0;
const add=(a,b)=>C("add",a,b),sub=(a,b)=>C("sub",a,b),mul=(a,b)=>C("mul",a,b),div=(a,b)=>C("div",a,b),sq=a=>mul(a,a);
const neg=a=>C("neg",a);
const keys=(o,...k)=>o!==null&&typeof o==="object"&&!Array.isArray(o)&&Object.keys(o).length===k.length&&k.every(x=>Object.hasOwn(o,x));
const literal=/^-?\d{1,18}(?:\/[1-9]\d{0,17})?$/;
function read(v){if(typeof v!=="string"||!literal.test(v))throw Error("literal");return R.read(v);}
function root(t){
 if(!keys(t,"p","q","d"))throw Error("kandidat");
 let p=read(t.p),q=read(t.q),d=read(t.d);
 if(sign(d)<0)throw Error("domena");
 if(!sign(q)||!sign(d))return {p,q:zero,d:zero};
 try{const s=C("sqrt",d);return {p:add(p,mul(q,s)),q:zero,d:zero};}
 catch(e){if(e.message!=="neznano")throw e;return {p,q,d};}
}
// Predznak p+q*sqrt(d) z eksaktnim primerjanjem kvadratov pri nasprotnih predznakih.
function sgn(p,q,d){
 const u=sign(p),v=sign(q);
 if(v===0||sign(d)===0)return u;
 if(u===0||u===v)return v;
 return u*sign(sub(sq(p),mul(sq(q),d)));
}
function evalZero(a,b,c,{p,q,d}){
 // x²=(p²+q²d)+2pq sqrt(d).
 const U=add(add(mul(a,add(sq(p),mul(sq(q),d))),mul(b,p)),c);
 const V=mul(q,add(mul(two,mul(a,p)),b));
 return sgn(U,V,d)===0;
}
function unknown(){return {diagnostika:"brez_sodbe",razlog:"nepodprt_ali_neveljaven_vhod",dokazi:[]};}
/** Vsi koeficienti in vsi kandidati so preverjeni pred sodbo.
 *  Ponovljena predstavitev iste rešitve ne šteje kot nova rešitev.
 *  Leva/desna veja sta določeni glede na teme, ne predznak a ali q.
 */
export function preveriKvadratneResitve(json){
 if(typeof json!=="string"||json.length>8192)return unknown();
 try{
  const x=JSON.parse(json);
  if(!keys(x,"a","b","c","obmocje","resitve")||x.obmocje!=="R")return unknown();
  const a=read(x.a),b=read(x.b),c=read(x.c),r=x.resitve;
  if(!keys(r,"tip","kandidati")||!["vse","koncna"].includes(r.tip)||!Array.isArray(r.kandidati)||r.kandidati.length>16||r.tip==="vse"&&r.kandidati.length)return unknown();
  const candidates=r.kandidati.map(root);
  let expected,vertex=null;
  if(sign(a)===0)expected=sign(b)===0?(sign(c)===0?"vse":"prazna"):"ena";
  else{
   const D=sub(sq(b),mul(four,mul(a,c)));
   expected=sign(D)<0?"prazna":sign(D)===0?"ena":"dve";
   if(expected==="dve")vertex=div(neg(b),mul(two,a));
  }
  if(r.tip==="vse")return {diagnostika:expected==="vse"?"drzi":"ne_drzi",pricakovano:expected,manjka:[],dodatne:[],podvojene:[],trditev_vse_napacna:expected!=="vse",dokazi:[]};
  const seen=new Set(),dodatne=[],podvojene=[];
  for(let i=0;i<candidates.length;i++){
   const t=candidates[i];
   if(!evalZero(a,b,c,t)){dodatne.push(i);continue;}
   if(expected==="vse")continue;
   if(expected==="prazna")return unknown(); // notranje neskladje: varna odpoved
   const side=expected==="ena"?1:sgn(sub(t.p,vertex),t.q,t.d);
   if(side===0)return unknown();
   if(seen.has(side))podvojene.push(i);
   seen.add(side);
  }
  const manjka=expected==="vse"?["vse_realne"]:expected==="dve"?[-1,1].filter(k=>!seen.has(k)).map(k=>k<0?"levo_od_temena":"desno_od_temena"):expected==="ena"&&!seen.has(1)?["edina"]: [];
  return {diagnostika:manjka.length||dodatne.length?"ne_drzi":"drzi",pricakovano:expected,manjka,dodatne,podvojene,trditev_vse_napacna:false,dokazi:[]};
 }catch{return unknown();}
}
