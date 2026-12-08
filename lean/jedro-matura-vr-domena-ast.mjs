// Izvirni racionalni AST -> eksaktna relacija z ohranjenimi domenskimi luknjami.
// Izoliran senčni adapter; NI produkcijski parser ali formalni certifikat.
import { preveriPolinomskeResitve } from './jedro-matura-vr-polinomska-analiza.mjs';
import { omejenaRacionalnaOrodja } from './jedro-matura-vr-omejena-racionalna.mjs';
import { izlocitvePolinoma, enakiRealniMeji, preveriRacionalneIntervale, preveriKorenskeIntervale, preveriEksponentneIntervale, preveriLogaritemskeIntervale } from './jedro-matura-vr-kvadratne-neenacbe.mjs';
const R=omejenaRacionalnaOrodja(),Z=[0n,1n],I=[1n,1n];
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
  // Exact equality across quadratic extensions, before the distinct-hole cap.
  // Never discard a different root merely because it is numerically close.
  if(!state.holes.some(h=>enakiRealniMeji(h,root)))state.holes.push(root);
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
  const state={budget:64,holes:[]};
  const a=expr(t.args[0],x.neznanka,state),b=expr(t.args[1],x.neznanka,state);
  const n=psub(pmul(a.n,b.d),pmul(b.n,a.d)),d=pmul(a.d,b.d);
  if(pzero(d))return unknown();
  const normalized={...enc(n),imenovalec:enc(d),izlocitve:state.holes,relacija:t.op,obmocje:"R",intervali:x.intervali};
  const result=preveriRacionalneIntervale(JSON.stringify(normalized));
  return result.diagnostika==="brez_sodbe"?result:{...result,izpeljaneIzlocitve:state.holes};
 }catch{return unknown();}
}

// Polinomski argument MORA imeti celotno realno domeno: brez lukenj in
// brez spremenljivega imenovalca. Zgolj algebrajska okrajšava ni dovolj.
function totalniPolinom(t,x,state){
 const a=expr(t,x,state);
 if(state.holes.length||!zero(a.d[1])||!zero(a.d[2])||zero(a.d[0]))throw Error("domena");
 return a.n.map(r=>C("div",r,a.d[0]));
}
function konstanta(t,x,state){
 const p=totalniPolinom(t,x,state);
 if(!zero(p[1])||!zero(p[2]))throw Error("ni konstanta");
 return p[0];
}
const flip={eq:"eq",ne:"ne",lt:"gt",le:"ge",gt:"lt",ge:"le"};
const isop=(t,op,n)=>keys(t,"op","args")&&t.op===op&&Array.isArray(t.args)&&t.args.length===n;
const same=(a,b)=>a[0]===b[0]&&a[1]===b[1];
function pozitivnaOsnova(t,x,state,log){
 const a=konstanta(t,x,state);
 if(a[0]<=0n||log&&same(a,I))throw Error("osnova");
 return a;
}
// Exact rational odd root, bounded independently of input value magnitude.
// Odd powers are strictly increasing on all real numbers.
function oddRoot(r,n){
 const root=a=>{
  if(a<0n)throw Error("root sign");
  if(a.toString().length>80)throw Error("root budget");
  let lo=0n,hi=a+1n;
  for(let i=0;hi-lo>1n;i++){
   if(i>=270)throw Error("root budget");
   const m=(lo+hi)/2n;
   if(m**n<=a)lo=m;else hi=m;
  }
  if(lo**n!==a)throw Error("irrational odd root");
  return lo;
 };
 return [r[0]<0n?-root(-r[0]):root(r[0]),root(r[1])];
}
function oddExponent(t){
 if(!isop(t,"pow",2))return null;
 const e=t.args[1];
 return keys(e,"op","vrednost")&&e.op==="rat"&&typeof e.vrednost==="string"&&/^(3|5|7|9|11|13|15)$/.test(e.vrednost)?BigInt(e.vrednost):null;
}
function pripraviPosebno(x,state){
 const t=x.trditev,rel=t.op,variable=x.neznanka;
 let [l,r]=t.args,relacija=rel;
 const request=(p,more)=>JSON.stringify({...enc(p),relacija,obmocje:"R",intervali:x.intervali,...more});
 // Restricted equalities involving inverse functions. Check totality
 // of the original polynomial arguments before reducing the expression.
 const rational=(p,relation)=>preveriRacionalneIntervale(request(p,{relacija:relation,imenovalec:enc(one),izlocitve:[]}));
 if(rel==="eq"){
  const inverse=(a,b)=>isop(l,a,1)&&isop(l.args[0],b,1);
  if(!inverse("ln","exp")&&!inverse("exp","ln")&&((isop(r,"ln",1)&&isop(r.args[0],"exp",1))||(isop(r,"exp",1)&&isop(r.args[0],"ln",1))))[l,r]=[r,l];
  if(inverse("ln","exp")||inverse("exp","ln")){
   const u=totalniPolinom(l.args[0].args[0],variable,state),v=totalniPolinom(r,variable,state),d=psub(u,v);
   if(l.op==="ln")return rational(d,"eq");
   // exp(ln(u))=u holds only for u>0. Other RHS not handled here.
   if(pzero(d))return rational(u,"gt");
   return unknown();
  }
  if(isop(l,"abs",1)&&isop(r,"sqrt",1))[l,r]=[r,l];
  if(isop(l,"sqrt",1)&&isop(r,"abs",1)&&isop(l.args[0],"pow",2)){
   const power=l.args[0],e=power.args[1];
   if(keys(e,"op","vrednost")&&e.op==="rat"&&e.vrednost==="2"){
    const u=totalniPolinom(power.args[0],variable,state),v=totalniPolinom(r.args[0],variable,state);
    if(pzero(psub(u,v))||pzero(padd(u,v)))return rational(constant(Z),"eq");
   }
   return unknown();
  }
  if(isop(l,"sqrt",1)&&isop(r,"sqrt",1)){
   const u=totalniPolinom(l.args[0],variable,state),v=totalniPolinom(r.args[0],variable,state),d=psub(u,v);
   if(pzero(d))return rational(u,"ge");
   if(zero(d[1])&&zero(d[2]))return rational(constant(I),"eq");
   return unknown();
  }
 }
 // |a*x+b| compared with a real rational constant. Establish totality
 // on R BEFORE squaring or replacing a negative-bound relation.
 if(isop(l,"abs",1)||isop(r,"abs",1)){
  if(!isop(l,"abs",1)){[l,r]=[r,l];relacija=flip[relacija];}
  const u=totalniPolinom(l.args[0],variable,state),v=konstanta(r,variable,state);
  if(!zero(u[2]))throw Error("neafini argument abs");
  const p=v[0]<0n?constant(I):psub(pmul(u,u),constant(mul(v,v)));
  return preveriRacionalneIntervale(request(p,{imenovalec:enc(one),izlocitve:[]}));
 }
 // Korenski izraz na katerikoli strani. Obrnemo relacijo, ne predznaka radikanda.
 if(isop(l,"sqrt",1)||isop(r,"sqrt",1)){
  if(!isop(l,"sqrt",1)){[l,r]=[r,l];relacija=flip[relacija];}
  const u=totalniPolinom(l.args[0],variable,state),v=totalniPolinom(r,variable,state);
  if(!zero(v[2]))throw Error("neafina desna");
  return preveriKorenskeIntervale(request(u,{desna:{b:str(v[1]),c:str(v[0])}}));
 }
 // Natural logarithm: for real positive arguments, comparison of ln
 // is identical to comparison of log_2. Only ln(u) vs ln(v) or 0
 // is reduced; a nonzero constant would require transcendental values.
 if(isop(l,"ln",1)||isop(r,"ln",1)){
  if(!isop(l,"ln",1)){[l,r]=[r,l];relacija=flip[relacija];}
  const u=totalniPolinom(l.args[0],variable,state);
  let v;
  if(isop(r,"ln",1))v=totalniPolinom(r.args[0],variable,state);
  else {if(!zero(konstanta(r,variable,state)))throw Error("nepodprta konstanta ln");v=constant(I);}
  return preveriLogaritemskeIntervale(request(u,{osnova:"2",desna:enc(v)}));
 }
 // exp is positive and strictly increasing on R. For exp(u) vs 1
 // compare u vs 0; for nonpositive constants the sign is fixed. Other
 // constants require an exact representation of ln(c), not guessing.
 if(isop(l,"exp",1)||isop(r,"exp",1)){
  if(!isop(l,"exp",1)){[l,r]=[r,l];relacija=flip[relacija];}
  const u=totalniPolinom(l.args[0],variable,state);
  let p;
  if(isop(r,"exp",1))p=psub(u,totalniPolinom(r.args[0],variable,state));
  else {const k=konstanta(r,variable,state);if(k[0]<=0n)p=constant(I);else if(same(k,I))p=u;else throw Error("nepodprta konstanta exp");}
  return preveriRacionalneIntervale(request(p,{imenovalec:enc(one),izlocitve:[]}));
 }
 // Ista osnova logaritmov ali logaritem proti racionalni konstanti, ki je
 // celo število v [-12,12]. Pretvorba k = log_a(a^k) je natančna.
 if(isop(l,"log",2)||isop(r,"log",2)){
  if(!isop(l,"log",2)){[l,r]=[r,l];relacija=flip[relacija];}
  const base=pozitivnaOsnova(l.args[0],variable,state,true),u=totalniPolinom(l.args[1],variable,state);
  let v;
  if(isop(r,"log",2)){
   const b=pozitivnaOsnova(r.args[0],variable,state,true);
   if(!same(base,b))throw Error("razlicni osnovi");
   v=totalniPolinom(r.args[1],variable,state);
  }else{
   const k=konstanta(r,variable,state);
   if(k[1]!==1n||k[0]< -12n||k[0]>12n)throw Error("eksponent");
   v=constant(C("pow",base,k));
  }
  return preveriLogaritemskeIntervale(request(u,{osnova:str(base),desna:enc(v)}));
 }
 // Strict monotonicity of the SAME positive odd integer power.
 // Only inequalities here; higher-degree equations retain the Sturm path.
 // Both original arguments must be total real polynomials of degree <=2.
 if(rel!=="eq"&&rel!=="ne"&&(oddExponent(l)!==null||oddExponent(r)!==null)){
  if(oddExponent(l)===null){[l,r]=[r,l];relacija=flip[relacija];}
  const n=oddExponent(l),u=totalniPolinom(l.args[0],variable,state);
  let v;
  if(oddExponent(r)===n)v=totalniPolinom(r.args[0],variable,state);
  else v=constant(oddRoot(konstanta(r,variable,state),n));
  return preveriRacionalneIntervale(request(psub(u,v),{imenovalec:enc(one),izlocitve:[]}));
 }
 // Eksponentna relacija s pozitivno konstantno osnovo, oba eksponenta
 // polinoma ali ena stran racionalna konstanta. Brez numeričnega logaritma.
 if(isop(l,"pow",2)||isop(r,"pow",2)){
  if(!isop(l,"pow",2)){[l,r]=[r,l];relacija=flip[relacija];}
  const base=pozitivnaOsnova(l.args[0],variable,state,false),u=totalniPolinom(l.args[1],variable,state);
  let v;
  if(isop(r,"pow",2)){
   const b=pozitivnaOsnova(r.args[0],variable,state,false);
   if(!same(base,b))throw Error("razlicni osnovi");
   v=totalniPolinom(r.args[1],variable,state);
  }else{
   const k=konstanta(r,variable,state);
   // Pozitivnost eksponentne funkcije oziroma konstantna osnova 1.
   if(k[0]<=0n||same(base,I)){
    const diff=same(base,I)?sub(I,k):I;
    return preveriRacionalneIntervale(request(constant(diff),{imenovalec:enc(one),izlocitve:[]}));
   }
   // R.ev("log") vrne le eksaktne cele eksponente v [-12,12], sicer odpove.
   v=constant(C("log",base,k));
  }
  return preveriEksponentneIntervale(request(u,{osnova:str(base),desna:enc(v)}));
 }
 return unknown();
}
/** Enotna vstopna točka za izvirne strukturirane relacije. Brez ročno
 *  podanih koeficientov ali izločitev. Vse izpeljane sodbe so senčne.
 *  Racionalna veja ostane nespremenjena; posebne veje zavrnejo netotalne
 *  argumente. Ne podpira več neznank ali splošnega LaTeX/besedilnega parserja.
 */
export function preveriIzvirneIntervale(json){
 if(typeof json!=="string"||json.length>8192)return unknown();
 try{
  const x=JSON.parse(json),t=x?.trditev;
  if(!keys(x,"trditev","neznanka","obmocje","intervali")||x.obmocje!=="R"||typeof x.neznanka!=="string"||!/^[a-z][a-z0-9_]{0,15}$/.test(x.neznanka)||!keys(t,"op","args")||!Object.hasOwn(flip,t.op)||!Array.isArray(t.args)||t.args.length!==2)return unknown();
  const rational=preveriIzvirneRacionalneIntervale(json);
  if(rational.diagnostika!=="brez_sodbe")return rational;
  const polynomial=preveriPolinomskeResitve(json);
  if(polynomial.diagnostika!=="brez_sodbe")return polynomial;
  return pripraviPosebno(x,{budget:64,holes:[]});
 }catch{return unknown();}
}
