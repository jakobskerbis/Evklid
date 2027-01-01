// Offline exact chain-rule comparison for total real analytic expressions.
// Equality: rational polynomial identities in interned analytic atoms.
// Inequality: only a rigorously enclosed counterexample (never a failed rewrite).
// No formal Lean certificate and no production PV evidence.
import { omejenaRacionalnaOrodja } from './jedro-matura-vr-omejena-racionalna.mjs';
import { neodvisnaVeriznaNicla } from './jedro-matura-vr-verizni-certifikat.mjs';
const R=omejenaRacionalnaOrodja(),Z=[0n,1n],I=[1n,1n];
const str=r=>r[0].toString()+(r[1]===1n?"":"/"+r[1].toString());
const C=(op,a,b)=>R.ev({op,args:[a,b].map(v=>({op:"rat",vrednost:str(v)}))});
const add=(a,b)=>C("add",a,b),mul=(a,b)=>C("mul",a,b),div=(a,b)=>C("div",a,b),neg=a=>[-a[0],a[1]];
const keys=(o,...k)=>o!==null&&typeof o==="object"&&!Array.isArray(o)&&Object.keys(o).length===k.length&&k.every(x=>Object.hasOwn(o,x));
const constant=r=>r[0]===0n?new Map():new Map([["",r]]);
const one=()=>constant(I);
function normalizer(x){
 let work=20000,nodes=128;
 const atoms=[null],intern=new Map();
 function put(p,k,c){
  if(--work<0)throw Error("budget");
  const v=add(p.get(k)??Z,c);
  if(v[0]===0n)p.delete(k);else p.set(k,v);
  if(p.size>128||str(v).length>80)throw Error("size");
 }
 function plus(a,b,minus=false){const p=new Map(a);for(const [k,v] of b)put(p,k,minus?neg(v):v);return p;}
 function times(a,b){
  const p=new Map();
  for(const [k,v] of a)for(const [l,w] of b){
   const factors=[...k.split(",").filter(Boolean),...l.split(",").filter(Boolean)].sort();
   if(factors.length>16)throw Error("degree");
   put(p,factors.join(","),mul(v,w));
  }
  return p;
 }
 function scale(a,c){return times(a,constant(c));}
 function value(p){if(!p.size)return Z;if(p.size!==1||!p.has(""))throw Error("not constant");return p.get("");}
 function power(a,n){let p=one();for(let i=0;i<n;i++)p=times(p,a);return p;}
 function atom(op,p){
  if(!p.size)return op==="sin"?new Map():one();
  const key=op+JSON.stringify([...p].sort(([a],[b])=>a<b?-1:a>b?1:0).map(([k,v])=>[k,str(v)]));
  let id=intern.get(key);
  if(id===undefined){if(atoms.length>=64||key.length>8192)throw Error("atoms");id=atoms.length;intern.set(key,id);atoms.push({op,p});}
  return new Map([[String(id),I]]);
 }
 function compile(t,depth=0){
  if(depth>10||--nodes<0||!t||typeof t.op!=="string")throw Error("AST");
  if(t.op==="rat"&&keys(t,"op","vrednost")&&typeof t.vrednost==="string"&&/^-?\d{1,18}(?:\/[1-9]\d{0,17})?$/.test(t.vrednost))return [constant(R.read(t.vrednost)),new Map()];
  if(t.op==="var"&&keys(t,"op","ime")&&t.ime===x)return [new Map([["0",I]]),one()];
  if(!keys(t,"op","args")||!Array.isArray(t.args))throw Error("AST");
  if(["neg","sin","cos","exp"].includes(t.op)&&t.args.length===1){
   const [u,du]=compile(t.args[0],depth+1);
   if(t.op==="neg")return [scale(u,neg(I)),scale(du,neg(I))];
   const f=atom(t.op,u),outer=t.op==="sin"?atom("cos",u):t.op==="cos"?scale(atom("sin",u),neg(I)):f;
   return [f,times(outer,du)];
  }
  if(!["add","sub","mul","div","pow"].includes(t.op)||t.args.length!==2)throw Error("operation");
  const [u,du]=compile(t.args[0],depth+1);
  if(t.op==="pow"){
   const e=t.args[1];
   if(!keys(e,"op","vrednost")||e.op!=="rat"||typeof e.vrednost!=="string"||! /^(?:[0-9]|1[0-6])$/.test(e.vrednost))throw Error("exponent");
   const n=Number(e.vrednost);
   if(!n){if(!value(u)[0])throw Error("domain");return [one(),new Map()];}
   return [power(u,n),scale(times(power(u,n-1),du),[BigInt(n),1n])];
  }
  const [v,dv]=compile(t.args[1],depth+1);
  if(t.op==="add"||t.op==="sub")return [plus(u,v,t.op==="sub"),plus(du,dv,t.op==="sub")];
  if(t.op==="mul")return [times(u,v),plus(times(du,v),times(u,dv))];
  const q=value(v);if(!q[0])throw Error("domain");
  return [scale(u,div(I,q)),scale(du,div(I,q))];
 }
 return {compile,plus,atoms};
}
// Fixed-point integer interval arithmetic with outward rounding. Exact rational
// endpoints in units 10^-18. For |z|<=4, degree-32 Taylor remainder is bounded
// by 100*4^33/33! < 10^-12 for exp, sin, cos (e^4<3^4<100).
const S=10n**18n,ERR=10n**6n,LIMIT=10n**50n;
const floor=(n,d)=>n<0n?(n-d+1n)/d:n/d;
const ceil=(n,d)=>-floor(-n,d);
function bounded(a){if(a[0]>a[1]||a[0]<-LIMIT||a[1]>LIMIT)throw Error("interval size");return a;}
const ia=(a,b)=>bounded([a[0]+b[0],a[1]+b[1]]);
function im(a,b){
 const vals=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]];
 const lo=vals.reduce((x,y)=>x<y?x:y),hi=vals.reduce((x,y)=>x>y?x:y);
 return bounded([floor(lo,S),ceil(hi,S)]);
}
const iq=([n,d])=>bounded([floor(n*S,d),ceil(n*S,d)]);
const fact=[1n];for(let i=1;i<=32;i++)fact.push(fact[i-1]*BigInt(i));
function transcendental(op,z){
 if(z[0]<-4n*S||z[1]>4n*S)throw Error("Taylor range");
 let a=[0n,0n];
 for(let k=32;k>=0;k--){
  const n=op==="exp"?1n:op==="sin"?k%2===0?0n:k%4===1?1n:-1n:k%2===1?0n:k%4===0?1n:-1n;
  a=ia(im(a,z),iq([n,fact[k]]));
 }
 return bounded([a[0]-ERR,a[1]+ERR]);
}
function enclosure(p,atoms,x){
 const cache=new Map([[0,iq(x)]]);
 let work=20000;
 function evalP(q){
  let sum=[0n,0n];
  for(const [k,c] of q){
   let term=iq(c);
   for(const id of k.split(",").filter(Boolean)){
    if(--work<0)throw Error("interval work");
    term=im(term,evalAtom(Number(id)));
   }
   sum=ia(sum,term);
  }
  return sum;
 }
 function evalAtom(id){
  if(!cache.has(id)){
   const a=atoms[id];if(!a)throw Error("atom");
   cache.set(id,transcendental(a.op,evalP(a.p)));
  }
  return cache.get(id);
 }
 return evalP(p);
}
const unknown=()=>({diagnostika:"brez_sodbe",razlog:"nepodprta_verizna_analiza",dokazi:[]});
export function preveriVeriznoAnalizo(json){
 if(typeof json!=="string"||json.length>8192)return unknown();
 try{
  const x=JSON.parse(json);
  if(!keys(x,"vrsta","izraz","odgovor","neznanka","obmocje")||!["odvod","primitivna"].includes(x.vrsta)||x.obmocje!=="R"||typeof x.neznanka!=="string"||!/^[a-z][a-z0-9_]{0,15}$/.test(x.neznanka))return unknown();
  const m=normalizer(x.neznanka),[f,df]=m.compile(x.izraz),[g,dg]=m.compile(x.odgovor);
  const delta=x.vrsta==="odvod"?m.plus(df,g,true):m.plus(f,dg,true);
  if(!delta.size)return {diagnostika:"drzi",metoda:"eksaktna_verizna_normalizacija",dokazi:[]};
  for(const q of ["0","1","-1","1/2","-1/2","2","-2"]){
   try{
    const a=enclosure(delta,m.atoms,R.read(q));
    if(a[0]>0n||a[1]<0n)return {diagnostika:"ne_drzi",metoda:"strog_intervalni_protiprimer",tocka:q,meji:a.map(String),merilo:String(S),dokazi:[]};
   }catch{/* No decision outside the certified evaluation budget. */}
  }
  return unknown();
 }catch{return unknown();}
}

// Recompute the claimed certificate from the original bounded request, not
// from the engine's returned status. Replays the original interval witness and uses
// an independently implemented normalization with shared bounded arithmetic.
// This is an offline certificate check, not a Lean proof.
export function preveriVerizniCertifikat(json,g){
 if(typeof json!=="string"||json.length>8192)return false;
 try{
  const x=JSON.parse(json);
  if(!keys(x,"vrsta","izraz","odgovor","neznanka","obmocje")||!["odvod","primitivna"].includes(x.vrsta)||x.obmocje!=="R"||typeof x.neznanka!=="string"||!/^[a-z][a-z0-9_]{0,15}$/.test(x.neznanka))return false;
  const m=normalizer(x.neznanka),[f,df]=m.compile(x.izraz),[h,dh]=m.compile(x.odgovor);
  const delta=x.vrsta==="odvod"?m.plus(df,h,true):m.plus(f,dh,true);
  const independent=neodvisnaVeriznaNicla(x);
  if(g.diagnostika==="drzi")return delta.size===0&&independent===true;
  if(independent!==false)return false;
  if(g.diagnostika!=="ne_drzi"||!["0","1","-1","1/2","-1/2","2","-2"].includes(g.tocka)||g.merilo!==String(S)||!Array.isArray(g.meji)||g.meji.length!==2)return false;
  const [lo,hi]=enclosure(delta,m.atoms,R.read(g.tocka));
  return (lo>0n||hi<0n)&&g.meji[0]===String(lo)&&g.meji[1]===String(hi);
 }catch{return false;}
}
