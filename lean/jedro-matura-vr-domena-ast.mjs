// Izvirni racionalni AST -> eksaktna relacija z ohranjenimi domenskimi luknjami.
// Izoliran senčni adapter; NI produkcijski parser ali formalni certifikat.
import { racionalniOrodja } from './jedro-matura-vr-preveri.mjs';
import { izlocitvePolinoma, preveriRacionalneIntervale } from './jedro-matura-vr-kvadratne-neenacbe.mjs';
const R=racionalniOrodja(Object.create(null)),Z=[0n,1n],I=[1n,1n];
const str=r=>r[0].toString()+(r[1]===1n?"":"/"+r[1].toString());
const C=(op,...args)=>R.ev({op,args:args.map(r=>({op:"rat",vrednost:str(r)}))});
const add=(a,b)=>C("add",a,b),sub=(a,b)=>C("sub",a,b),mul=(a,b)=>C("mul",a,b),neg=a=>C("neg",a);
const zero=r=>r[0]===0n;
const keys=(o,...k)=>o!==null&&typeof o==="object"&&!Array.isArray(o)&&Object.keys(o).length===k.length&&k.every(x=>Object.hasOwn(o,x));
const literal=/^-?\d{1,18}(?:\/[1-9]\d{0,17})?$/;
const constant=r=>[r,Z,Z],one=constant(I);
const pzero=p=>p.every(zero);
const enc=p=>({a:str(p[2]),b:str(p[1]),c:str(p[0])});
const padd=(a,b)=>a.map((v,i)=>add(v,b[i])),psub=(a,b)=>a.map((v,i)=>sub(v,b[i]));
function pmul(a,b){
 const c=Array(5).fill(Z);
 for(let i=0;i<3;i++)for(let j=0;j<3;j++)c[i+j]=add(c[i+j],mul(a[i],b[j]));
 if(!zero(c[3])||!zero(c[4]))throw Error("stopnja");
 return c.slice(0,3);
}
// Omejitve nastanejo iz IZVIRNEGA drevesa. Deljenje u/v zahteva v.n != 0
// poleg vseh že zbranih omejitev u in v. Nikoli jih ne odstrani izničenje.
function requireNonzero(p,state){
 if(pzero(p))throw Error("prazna domena");
 const roots=izlocitvePolinoma(enc(p));
 for(const root of roots){
  const key=JSON.stringify(root);
  if(!state.seen.has(key)){state.seen.add(key);state.holes.push(root);}
  if(state.holes.length>16)throw Error("prevec izlocitev");
 }
}
function expr(t,x,state,depth=0){
 if(depth>10||--state.budget<0||!t||typeof t.op!=="string")throw Error("AST");
 if(t.op==="rat"&&keys(t,"op","vrednost")&&typeof t.vrednost==="string"&&literal.test(t.vrednost))return {n:constant(R.read(t.vrednost)),d:one};
 if(t.op==="var"&&keys(t,"op","ime")&&t.ime===x)return {n:[Z,I,Z],d:one};
 if(!keys(t,"op","args")||!Array.isArray(t.args))throw Error("AST");
 if(t.op==="neg"&&t.args.length===1){const a=expr(t.args[0],x,state,depth+1);return {n:a.n.map(neg),d:a.d};}
 if(t.op==="pow"&&t.args.length===2){
  const a=expr(t.args[0],x,state,depth+1),e=t.args[1];
  if(!keys(e,"op","vrednost")||e.op!=="rat"||!["-2","-1","0","1","2"].includes(e.vrednost))throw Error("eksponent");
  if(e.vrednost==="0"){requireNonzero(a.n,state);return {n:one,d:one};}
  if(e.vrednost.startsWith("-"))requireNonzero(a.n,state);
  const inverse=e.vrednost.startsWith("-"),n=inverse?a.d:a.n,d=inverse?a.n:a.d;
  return e.vrednost.endsWith("2")?{n:pmul(n,n),d:pmul(d,d)}:{n,d};
 }
 if(!["add","sub","mul","div"].includes(t.op)||t.args.length!==2)throw Error("operacija");
 const a=expr(t.args[0],x,state,depth+1),b=expr(t.args[1],x,state,depth+1);
 if(t.op==="div"){requireNonzero(b.n,state);return {n:pmul(a.n,b.d),d:pmul(a.d,b.n)};}
 if(t.op==="mul")return {n:pmul(a.n,b.n),d:pmul(a.d,b.d)};
 return {n:(t.op==="add"?padd:psub)(pmul(a.n,b.d),pmul(b.n,a.d)),d:pmul(a.d,b.d)};
}
const unknown=()=>({diagnostika:"brez_sodbe",razlog:"nepodprt_ali_nedefiniran_izvirnik",dokazi:[]});
/** Vhod {trditev: relacijski AST, neznanka, obmocje:"R", intervali}.
 *  Izločitev in koeficientov od klicatelja ne sprejema. Izpelje jih sam iz AST.
 *  Ohranjen je vrstni red izvirnih operacij; tudi 0*(1/x) ni definiran pri 0.
 *  Stopnja vsakega vmesnega polinoma <=2. Popolnoma prazna domena -> brez sodbe.
 */
export function preveriIzvirneRacionalneIntervale(json){
 if(typeof json!=="string"||json.length>8192)return unknown();
 try{
  const x=JSON.parse(json),t=x?.trditev;
  if(!keys(x,"trditev","neznanka","obmocje","intervali")||x.obmocje!=="R"||typeof x.neznanka!=="string"||!/^[a-z][a-z0-9_]{0,15}$/.test(x.neznanka)||!keys(t,"op","args")||!["eq","ne","lt","le","gt","ge"].includes(t.op)||!Array.isArray(t.args)||t.args.length!==2)return unknown();
  const state={budget:64,holes:[],seen:new Set()};
  const a=expr(t.args[0],x.neznanka,state),b=expr(t.args[1],x.neznanka,state);
  const n=psub(pmul(a.n,b.d),pmul(b.n,a.d)),d=pmul(a.d,b.d);
  if(pzero(d))return unknown();
  const normalized={...enc(n),imenovalec:enc(d),izlocitve:state.holes,relacija:t.op,obmocje:"R",intervali:x.intervali};
  const result=preveriRacionalneIntervale(JSON.stringify(normalized));
  return result.diagnostika==="brez_sodbe"?result:{...result,izpeljaneIzlocitve:state.holes};
 }catch{return unknown();}
}
