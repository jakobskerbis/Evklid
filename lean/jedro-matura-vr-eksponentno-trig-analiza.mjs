// Senčna eksaktna analiza realnih eksponentno-trigonometričnih polinomov.
// Normalna oblika v kompleksni bazi x^n exp((a+i*b)*x); konjugirani pari
// predstavljajo realne sin/cos. Vsi koeficienti in frekvence so racionalni.
// Različni eksponenti z polinomskimi koeficienti so linearno neodvisni na R.
// Ni formalni certifikat implementacije ali produkcijski PV motor.
import { omejenaRacionalnaOrodja } from './jedro-matura-vr-omejena-racionalna.mjs';
const R=omejenaRacionalnaOrodja(),Z=[0n,1n],I=[1n,1n],H=[1n,2n];
const str=r=>r[0].toString()+(r[1]===1n?"":"/"+r[1].toString());
const C=(op,...args)=>R.ev({op,args:args.map(r=>({op:"rat",vrednost:str(r)}))});
const add=(a,b)=>C("add",a,b),sub=(a,b)=>C("sub",a,b),mul=(a,b)=>C("mul",a,b),div=(a,b)=>C("div",a,b),neg=a=>sub(Z,a),zero=a=>a[0]===0n;
const keys=(o,...k)=>o!==null&&typeof o==="object"&&!Array.isArray(o)&&Object.keys(o).length===k.length&&k.every(x=>Object.hasOwn(o,x));
const literal=/^-?\d{1,18}(?:\/[1-9]\d{0,17})?$/;
function read(s){if(typeof s!=="string"||!literal.test(s))throw Error("literal");return R.read(s);}
const term=(a=Z,b=Z,n=0,u=I,v=Z)=>({a,b,n,u,v});
function accumulate(map,t,state){
 if(--state.work<0||t.n>16)throw Error("obseg");
 const key=str(t.a)+":"+str(t.b)+":"+t.n;
 const old=map.get(key);
 if(old)t={...t,u:add(old.u,t.u),v:add(old.v,t.v)};
 if(zero(t.u)&&zero(t.v))map.delete(key);else map.set(key,t);
 if(map.size>128)throw Error("obseg");
}
const single=(t,s)=>{const m=new Map();accumulate(m,t,s);return m;};
function sum(a,b,s,minus=false){
 const m=new Map(a);for(const t of b.values())accumulate(m,minus?{...t,u:neg(t.u),v:neg(t.v)}:t,s);return m;
}
function product(a,b,s){
 const m=new Map();
 for(const x of a.values())for(const y of b.values()){
  accumulate(m,term(add(x.a,y.a),add(x.b,y.b),x.n+y.n,sub(mul(x.u,y.u),mul(x.v,y.v)),add(mul(x.u,y.v),mul(x.v,y.u))),s);
 }return m;
}
function constant(m){
 if(!m.size)return Z;
 if(m.size!==1)throw Error("ni konstanta");
 const t=m.values().next().value;
 if(t.n||!zero(t.a)||!zero(t.b)||!zero(t.v))throw Error("ni konstanta");return t.u;
}
function linear(m){
 let slope=Z;
 for(const t of m.values()){
  // Brez konstante faze, razen 0: sin/cos racionalnega zamika in exp zamika
  // bi zahtevala drugo eksaktno predstavitev koeficientov.
  if(t.n!==1||!zero(t.a)||!zero(t.b)||!zero(t.v))throw Error("faza");slope=t.u;
 }return slope;
}
function normalize(t,x,s,d=0){
 if(d>10||--s.nodes<0||!t||typeof t.op!=="string")throw Error("AST");
 if(t.op==="rat"&&keys(t,"op","vrednost"))return single(term(Z,Z,0,read(t.vrednost)),s);
 if(t.op==="var"&&keys(t,"op","ime")&&t.ime===x)return single(term(Z,Z,1),s);
 if(!keys(t,"op","args")||!Array.isArray(t.args))throw Error("AST");
 if(["neg","exp","sin","cos"].includes(t.op)&&t.args.length===1){
  const m=normalize(t.args[0],x,s,d+1);
  if(t.op==="neg")return sum(new Map(),m,s,true);
  const a=linear(m);
  if(t.op==="exp")return single(term(a),s);
  if(t.op==="cos")return sum(single(term(Z,a,0,H),s),single(term(Z,neg(a),0,H),s),s);
  return sum(single(term(Z,a,0,Z,neg(H)),s),single(term(Z,neg(a),0,Z,H),s),s);
 }
 if(!["add","sub","mul","div","pow"].includes(t.op)||t.args.length!==2)throw Error("operacija");
 // |u|^2 = u^2 for real, total u; normalize u first to preserve domain failures.
 if(t.op==="pow"&&keys(t.args[0],"op","args")&&t.args[0].op==="abs"&&Array.isArray(t.args[0].args)&&t.args[0].args.length===1&&keys(t.args[1],"op","vrednost")&&t.args[1].op==="rat"&&t.args[1].vrednost==="2"){
  const u=normalize(t.args[0].args[0],x,s,d+2);return product(u,u,s);
 }
 const a=normalize(t.args[0],x,s,d+1);
 if(t.op==="pow"){
  const e=t.args[1];
  if(!keys(e,"op","vrednost")||e.op!=="rat"||typeof e.vrednost!=="string"||! /^(?:[0-9]|1[0-6])$/.test(e.vrednost))throw Error("eksponent");
  const n=Number(e.vrednost);
  if(n===0&&zero(constant(a)))throw Error("domena");
  let p=single(term(),s);for(let i=0;i<n;i++)p=product(p,a,s);return p;
 }
 const b=normalize(t.args[1],x,s,d+1);
 if(t.op==="add"||t.op==="sub")return sum(a,b,s,t.op==="sub");
 if(t.op==="mul")return product(a,b,s);
 const c=constant(b);if(zero(c))throw Error("domena");
 const m=new Map();for(const t of a.values())accumulate(m,{...t,u:div(t.u,c),v:div(t.v,c)},s);return m;
}
function derivative(a,s){
 const out=new Map();
 for(const t of a.values()){
  if(t.n){const n=[BigInt(t.n),1n];accumulate(out,{...t,n:t.n-1,u:mul(n,t.u),v:mul(n,t.v)},s);}
  accumulate(out,{...t,u:sub(mul(t.a,t.u),mul(t.b,t.v)),v:add(mul(t.b,t.u),mul(t.a,t.v))},s);
 }return out;
}
const unknown=()=>({diagnostika:"brez_sodbe",razlog:"nepodprt_ali_nedefiniran_izraz",dokazi:[]});
/** AST za exp/sin/cos z racionalno linearno fazo k*x (radiani),
 *  polinomski produkti/vsote/potence, deljenje z neničelno konstanto.
 *  Primitivna presoja samo posamezno funkcijo na R.
 */
export function preveriEksponentnoTrigAnalizo(json){
 if(typeof json!=="string"||json.length>8192)return unknown();
 try{
  const x=JSON.parse(json);
  if(!keys(x,"vrsta","izraz","odgovor","neznanka","obmocje")||!["odvod","primitivna","identiteta"].includes(x.vrsta)||x.obmocje!=="R"||typeof x.neznanka!=="string"||!/^[a-z][a-z0-9_]{0,15}$/.test(x.neznanka))return unknown();
  const s={nodes:128,work:20000},f=normalize(x.izraz,x.neznanka,s),g=normalize(x.odgovor,x.neznanka,s);
  const d=x.vrsta==="identiteta"?sum(f,g,s,true):x.vrsta==="odvod"?sum(derivative(f,s),g,s,true):sum(f,derivative(g,s),s,true);
  return {diagnostika:d.size?"ne_drzi":"drzi",obseg:x.vrsta==="identiteta"?"univerzalna_enakost_R":x.vrsta==="odvod"?"enakost_odvoda_R":"posamezna_primitivna_R",...(x.vrsta==="primitivna"?{popolnostDruzine:"ni_presojana"}:{}),razlikaClenov:[...d.values()].map(t=>({a:str(t.a),b:str(t.b),n:t.n,u:str(t.u),v:str(t.v)})),dokazi:[]};
 }catch{return unknown();}
}
