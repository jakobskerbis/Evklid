// Izolirana racionalna in logaritemska analiza na izrecnem odprtem intervalu.
// Vrednosti racionalnih izrazov so pari polinomov; izvirne domenske pogoje
// preverimo PRED krajsanjem. Logaritem obravnavamo le pod operatorjem odvoda.
// Ni PV motor, parser ali formalni certifikat.
import { omejenaRacionalnaOrodja } from './jedro-matura-vr-omejena-racionalna.mjs';
import { trim,plus,times,derivative } from './jedro-matura-vr-polinomska-analiza.mjs';
import { predznakNaOdprtemIntervalu } from './jedro-matura-vr-kvadratne-neenacbe.mjs';
const R=omejenaRacionalnaOrodja(),Z=[0n,1n],I=[1n,1n],one=[I];
const str=r=>r[0].toString()+(r[1]===1n?"":"/"+r[1].toString());
const C=(op,...args)=>R.ev({op,args:args.map(r=>({op:"rat",vrednost:str(r)}))});
const mul=(a,b)=>C("mul",a,b),div=(a,b)=>C("div",a,b),sub=(a,b)=>C("sub",a,b),zero=r=>r[0]===0n;
const keys=(o,...k)=>o!==null&&typeof o==="object"&&!Array.isArray(o)&&Object.keys(o).length===k.length&&k.every(x=>Object.hasOwn(o,x));
const literal=/^-?\d{1,18}(?:\/[1-9]\d{0,17})?$/;
function read(s){if(typeof s!=="string"||!literal.test(s))throw Error("literal");return R.read(s);}
const con=r=>({n:[r],d:one});
const pn=p=>p.every(zero);
const enc=p=>({a:str(p[2]??Z),b:str(p[1]??Z),c:str(p[0]??Z)});
function sign(p,s){
 if(p.length>3)throw Error("nepodprta domena");
 return predznakNaOdprtemIntervalu(enc(p),s.lo,s.hi);
}
function nz(p,s){if(!sign(p,s))throw Error("domena");}
function product(a,b){return {n:times(a.n,b.n),d:times(a.d,b.d)};}
function sum(a,b,minus=false){return {n:plus(times(a.n,b.d),times(b.n,a.d),minus?sub:undefined),d:times(a.d,b.d)};}
function inverse(a,s){nz(a.n,s);return {n:a.d,d:a.n};}
function deriv(a){return {n:plus(times(derivative(a.n),a.d),times(a.n,derivative(a.d)),sub),d:times(a.d,a.d)};}
function isConst(a){
 if(pn(a.n))return Z;
 if(a.n.length!==a.d.length)throw Error("ni konstanta");
 const c=div(a.n.at(-1),a.d.at(-1));
 if(!pn(plus(a.n,a.d.map(v=>mul(v,c)),sub)))throw Error("ni konstanta");
 return c;
}
function visit(t,s,d){
 if(d>10||--s.nodes<0||!t||typeof t.op!=="string")throw Error("AST");
}
function isop(t,op,n){return keys(t,"op","args")&&t.op===op&&Array.isArray(t.args)&&t.args.length===n;}
function rational(t,s,d=0){
 visit(t,s,d);
 if(t.op==="rat"&&keys(t,"op","vrednost"))return con(read(t.vrednost));
 if(t.op==="var"&&keys(t,"op","ime")&&t.ime===s.x)return {n:[Z,I],d:one};
 if(isop(t,"neg",1)){const a=rational(t.args[0],s,d+1);return {n:a.n.map(v=>sub(Z,v)),d:a.d};}
 if(!keys(t,"op","args")||!Array.isArray(t.args)||t.args.length!==2||!["add","sub","mul","div","pow"].includes(t.op))throw Error("operacija");
 const a=rational(t.args[0],s,d+1);
 if(t.op==="pow"){
  const e=t.args[1];
  if(!keys(e,"op","vrednost")||e.op!=="rat"||!["-4","-3","-2","-1","0","1","2","3","4"].includes(e.vrednost))throw Error("eksponent");
  let n=Number(e.vrednost),base=a;
  if(n===0){nz(a.n,s);return con(I);}
  if(n<0){base=inverse(a,s);n=-n;}
  let p=con(I);for(let i=0;i<n;i++)p=product(p,base);return p;
 }
 const b=rational(t.args[1],s,d+1);
 if(t.op==="add"||t.op==="sub")return sum(a,b,t.op==="sub");
 if(t.op==="mul")return product(a,b);
 return product(a,inverse(b,s));
}
// Odvod vsote racionalnih izrazov in konstantnih mnogokratnikov ln(u) ali
// ln(abs(u)). Pri produktu logaritma in nekonstantne funkcije varno odpovemo.
function differentiate(t,s,d=0){
 visit(t,s,d);
 if(isop(t,"ln",1)){
  let u=t.args[0],abs=isop(u,"abs",1);if(abs)u=u.args[0];
  const a=rational(u,s,d+1);
  if(abs)nz(a.n,s);else if(sign(a.n,s)*sign(a.d,s)!==1)throw Error("log domena");
  return product(deriv(a),inverse(a,s));
 }
 if(isop(t,"add",2)||isop(t,"sub",2))return sum(differentiate(t.args[0],s,d+1),differentiate(t.args[1],s,d+1),t.op==="sub");
 if(isop(t,"neg",1))return product(con([-1n,1n]),differentiate(t.args[0],s,d+1));
 // Najprej poskusi popolnoma racionalno vejo z lastnim proračunom.
 try{const local={...s},r=deriv(rational(t,local,d));s.nodes=local.nodes;return r;}catch{}
 if(isop(t,"mul",2)){
  for(const [a,b] of [t.args,[t.args[1],t.args[0]]]){
   const local={...s};
   try{const k=isConst(rational(a,local,d+1)),v=differentiate(b,local,d+1);s.nodes=local.nodes;return product(con(k),v);}catch{}
  }
 }
 if(isop(t,"div",2)){
  const k=isConst(rational(t.args[1],s,d+1));if(zero(k))throw Error("domena");
  return product(con(div(I,k)),differentiate(t.args[0],s,d+1));
 }
 throw Error("nepodprt odvod");
}
const unknown=()=>({diagnostika:"brez_sodbe",razlog:"nepodprt_ali_nedefiniran_na_obmocju",dokazi:[]});
/** Vhod {vrsta,izraz,odgovor,neznanka,obmocje:{levo,desno}}.
 *  Meji sta racionalna literala ali null za neskoncnost; interval je odprt
 *  in neprazen. Primerjamo funkciji le na navedenem intervalu, ne globalno.
 *  Odvodni odgovor in integrand morata biti racionalna; primitive lahko
 *  vsebujejo ln in ln|u| v opisani omejeni obliki.
 */
export function preveriRacionalnoLogAnalizo(json){
 if(typeof json!=="string"||json.length>8192)return unknown();
 try{
  const x=JSON.parse(json),o=x?.obmocje;
  if(!keys(x,"vrsta","izraz","odgovor","neznanka","obmocje")||!["odvod","primitivna"].includes(x.vrsta)||!keys(o,"levo","desno")||typeof x.neznanka!=="string"||!/^[a-z][a-z0-9_]{0,15}$/.test(x.neznanka))return unknown();
  const lo=o.levo===null?null:read(o.levo),hi=o.desno===null?null:read(o.desno);
  if(lo&&hi&&C("ge",lo,hi))return unknown();
  const s={nodes:128,x:x.neznanka,lo:o.levo,hi:o.desno};
  const f=x.vrsta==="odvod"?differentiate(x.izraz,s):rational(x.izraz,s);
  const g=x.vrsta==="odvod"?rational(x.odgovor,s):differentiate(x.odgovor,s);
  const delta=sum(f,g,true);
  return {diagnostika:pn(delta.n)?"drzi":"ne_drzi",obseg:x.vrsta==="odvod"?"enakost_odvoda_na_odprtem_intervalu":"posamezna_primitivna_na_odprtem_intervalu",obmocje:o,...(x.vrsta==="primitivna"?{popolnostDruzine:"ni_presojana"}:{}),razlikaStevca:delta.n.map(str),dokazi:[]};
 }catch{return unknown();}
}
