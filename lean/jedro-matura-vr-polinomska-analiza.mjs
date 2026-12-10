// Izolirani preverjevalnik odvodov in integralov racionalnih polinomov.
// Natančna primerjava koeficientov, ne numerično vzorčenje. Celotna realna domena.
// Ni formalni certifikat JS implementacije, parser ali produkcijski PV motor.
import { omejenaRacionalnaOrodja } from './jedro-matura-vr-omejena-racionalna.mjs';
const R=omejenaRacionalnaOrodja(),Z=[0n,1n],I=[1n,1n],MAX=16;
const str=r=>r[0].toString()+(r[1]===1n?"":"/"+r[1].toString());
const C=(op,...args)=>R.ev({op,args:args.map(r=>({op:"rat",vrednost:str(r)}))});
const add=(a,b)=>C("add",a,b),sub=(a,b)=>C("sub",a,b),mul=(a,b)=>C("mul",a,b),div=(a,b)=>C("div",a,b);
const zero=r=>r[0]===0n;
const keys=(o,...k)=>o!==null&&typeof o==="object"&&!Array.isArray(o)&&Object.keys(o).length===k.length&&k.every(x=>Object.hasOwn(o,x));
const literal=/^-?\d{1,18}(?:\/[1-9]\d{0,17})?$/;
function read(s){if(typeof s!=="string"||!literal.test(s))throw Error("literal");return R.read(s);}
function trim(p){while(p.length>1&&zero(p.at(-1)))p.pop();return p;}
function plus(a,b,op=add){return trim(Array.from({length:Math.max(a.length,b.length)},(_,i)=>op(a[i]??Z,b[i]??Z)));}
function times(a,b){
 if(a.length+b.length-2>MAX)throw Error("stopnja");
 const out=Array(a.length+b.length-1).fill(Z);
 for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)out[i+j]=add(out[i+j],mul(a[i],b[j]));
 return trim(out);
}
function polynomial(t,x,state,depth=0){
 if(depth>10||--state.budget<0||!t||typeof t.op!=="string")throw Error("AST");
 if(t.op==="rat"&&keys(t,"op","vrednost"))return [read(t.vrednost)];
 if(t.op==="var"&&keys(t,"op","ime")&&t.ime===x)return [Z,I];
 if(!keys(t,"op","args")||!Array.isArray(t.args))throw Error("AST");
 if(t.op==="neg"&&t.args.length===1)return polynomial(t.args[0],x,state,depth+1).map(a=>sub(Z,a));
 if(!["add","sub","mul","div","pow"].includes(t.op)||t.args.length!==2)throw Error("operacija");
 const a=polynomial(t.args[0],x,state,depth+1);
 if(t.op==="pow"){
  const e=t.args[1];
  if(!keys(e,"op","vrednost")||e.op!=="rat"||typeof e.vrednost!=="string"||! /^(?:[0-9]|1[0-6])$/.test(e.vrednost))throw Error("eksponent");
  const n=Number(e.vrednost);
  // Ne totaliziraj 0^0 ali x^0 brez dokazljive neničelnosti osnove na R.
  if(n===0&&(a.length!==1||zero(a[0])))throw Error("domena");
  let p=[I];for(let j=0;j<n;j++)p=times(p,a);return p;
 }
 const b=polynomial(t.args[1],x,state,depth+1);
 if(t.op==="add"||t.op==="sub")return plus(a,b,t.op==="add"?add:sub);
 if(t.op==="mul")return times(a,b);
 if(b.length!==1||zero(b[0]))throw Error("domena");
 return a.map(v=>div(v,b[0]));
}
const derivative=p=>p.length===1?[Z]:trim(p.slice(1).map((v,i)=>mul(v,[BigInt(i+1),1n])));
const primitive=p=>[Z,...p.map((v,i)=>div(v,[BigInt(i+1),1n]))];
function evaluate(p,x){let s=Z;for(let i=p.length-1;i>=0;i--)s=add(mul(s,x),p[i]);return s;}
function diff(a,b){return plus(a,b,sub);}
function result(d,obseg,extra={}){
 return {diagnostika:d.every(zero)?"drzi":"ne_drzi",obseg,razlikaKoeficientov:d.map(str),...extra,dokazi:[]};
}
const unknown=()=>({diagnostika:"brez_sodbe",razlog:"nepodprt_ali_nedefiniran_izraz",dokazi:[]});
/** Vhod {vrsta,izraz,odgovor,neznanka,obmocje:"R"}, pri doloceni pa tudi meji.
 *  primitivna pomeni posamezno primitivno funkcijo, ne dokaz popolnosti zapisa +C.
 *  doloceni pomeni usmerjeni integral, ne ploščine. Meji sta racionalna literala.
 *  Vhodni polinomi stopnje <=16; vmesne stopnje nad mejo varno odpovejo.
 */
export function preveriPolinomskoAnalizo(json){
 if(typeof json!=="string"||json.length>8192)return unknown();
 try{
  const x=JSON.parse(json),kind=x?.vrsta;
  if(!["odvod","primitivna","doloceni"].includes(kind)||!(kind==="doloceni"?keys(x,"vrsta","izraz","odgovor","neznanka","obmocje","meji"):keys(x,"vrsta","izraz","odgovor","neznanka","obmocje"))||x.obmocje!=="R"||typeof x.neznanka!=="string"||!/^[a-z][a-z0-9_]{0,15}$/.test(x.neznanka))return unknown();
  const state={budget:128},f=polynomial(x.izraz,x.neznanka,state),g=polynomial(x.odgovor,x.neznanka,state);
  if(kind==="odvod")return result(diff(derivative(f),g),"enakost_odvoda_R");
  if(kind==="primitivna")return result(diff(f,derivative(g)),"posamezna_primitivna_R",{popolnostDruzine:"ni_presojana"});
  if(!keys(x.meji,"spodnja","zgornja")||g.length!==1)return unknown();
  const lo=read(x.meji.spodnja),hi=read(x.meji.zgornja),F=primitive(f),value=sub(evaluate(F,hi),evaluate(F,lo));
  return result([sub(value,g[0])],"usmerjeni_doloceni_integral_R",{vrednost:str(value)});
 }catch{return unknown();}
}

// Bounded replay of the constant proposed answer (including cancellations).
export function konstantniPolinom(t,x){
 const p=polynomial(t,x,{budget:128});
 if(p.length!==1)throw Error("odgovor ni konstanta");
 return str(p[0]);
}
// Interna ponovno uporabna polinomska aritmetika senčnih analiz.
export { trim, plus, times, derivative, evaluate };

// Sturm sequence: exact count of DISTINCT real roots, including repeated roots.
// Only total rational polynomials of degree 3..16 and rational point candidates.
// A valid list with too few roots is false, even if the missing roots are irrational.
function remainder(a,b){
 let r=a.slice(),steps=0;
 if(b.every(zero))throw Error("deljenje");
 while(!r.every(zero)&&r.length>=b.length){
  if(++steps>MAX+1)throw Error("sturm budget");
  const shift=r.length-b.length,c=div(r.at(-1),b.at(-1));
  for(let i=0;i<b.length;i++)r[i+shift]=sub(r[i+shift],mul(c,b[i]));
  const before=r.length;trim(r);if(!r.every(zero)&&r.length>=before)throw Error("sturm stopnja");
 }
 return r;
}
function variations(seq,negativeInfinity){
 let prev=0,count=0;
 for(const p of seq){
  const n=p.at(-1)[0];if(n===0n)throw Error("sturm nic");
  const sign=(n<0n?-1:1)*(negativeInfinity&&(p.length-1)%2?-1:1);
  if(prev&&prev!==sign)count++;
  prev=sign;
 }
 return count;
}
export function preveriPolinomskeResitve(json){
 if(typeof json!=="string"||json.length>8192)return unknown();
 try{
  const x=JSON.parse(json),t=x?.trditev;
  if(!keys(x,"trditev","neznanka","obmocje","intervali")||x.obmocje!=="R"||typeof x.neznanka!=="string"||!/^[a-z][a-z0-9_]{0,15}$/.test(x.neznanka)||!keys(t,"op","args")||t.op!=="eq"||!Array.isArray(t.args)||t.args.length!==2||!Array.isArray(x.intervali)||x.intervali.length>16)return unknown();
  const state={budget:128},f=diff(polynomial(t.args[0],x.neznanka,state),polynomial(t.args[1],x.neznanka,state));
  if(f.length<4||f.length>MAX+1)return unknown();
  const rationalPoint=p=>{
   if(!keys(p,"p","q","d"))throw Error("meja");
   const q=read(p.q),d=read(p.d);if(!zero(q)||!zero(d))throw Error("iracionalna meja");
   return read(p.p);
  };
  const points=new Map();
  for(const i of x.intervali){
   if(!keys(i,"levo","desno","zaprtoLevo","zaprtoDesno")||i.zaprtoLevo!==true||i.zaprtoDesno!==true)return unknown();
   const lo=rationalPoint(i.levo),hi=rationalPoint(i.desno);
   if(!zero(sub(lo,hi)))return unknown();
   points.set(str(lo),lo);
  }
  const seq=[f,derivative(f)];
  for(let j=0;j<=MAX;j++){
   const r=remainder(seq.at(-2),seq.at(-1)).map(c=>sub(Z,c));
   if(r.every(zero))break;
   if(r.length>=seq.at(-1).length||j===MAX)throw Error("sturm");
   seq.push(r);
  }
  const distinct=variations(seq,true)-variations(seq,false);
  if(distinct<0||distinct>f.length-1)throw Error("sturm count");
  const extra=[...points].filter(([,v])=>!zero(evaluate(f,v))).map(([k])=>k);
  return {diagnostika:extra.length===0&&points.size===distinct?"drzi":"ne_drzi",obseg:"polinomske_resitve_R",steviloRazlicnihRealnihNicel:distinct,steviloPredlaganih:points.size,dodatne:extra,dokazi:[]};
 }catch{return unknown();}
}
