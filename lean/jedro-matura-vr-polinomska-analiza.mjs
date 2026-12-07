// Izolirani preverjevalnik odvodov in integralov racionalnih polinomov.
// Natančna primerjava koeficientov, ne numerično vzorčenje. Celotna realna domena.
// Ni formalni certifikat JS implementacije, parser ali produkcijski PV motor.
import { racionalniOrodja } from './jedro-matura-vr-preveri.mjs';
const R=racionalniOrodja(Object.create(null)),Z=[0n,1n],I=[1n,1n],MAX=16;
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

// Interna ponovno uporabna polinomska aritmetika senčnih analiz.
export { trim, plus, times, derivative, evaluate };
