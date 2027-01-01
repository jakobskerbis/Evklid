// Izolirani prototip: popolnost realnih intervalnih rešitev kvadratnih relacij.
 // Ni parser, formalni certifikat implementacije ali produkcijski PV motor.
import { racionalniOrodja } from './jedro-matura-vr-preveri.mjs';
const R=racionalniOrodja(Object.create(null));
const str=r=>r[0].toString()+(r[1]===1n?"":"/"+r[1].toString());
const C=(op,...args)=>R.ev({op,args:args.map(r=>({op:"rat",vrednost:str(r)}))});
const Z=[0n,1n],I=[1n,1n],T=[2n,1n],F=[4n,1n];
const sign=r=>r[0]<0n?-1:r[0]>0n?1:0;
const add=(a,b)=>C("add",a,b),sub=(a,b)=>C("sub",a,b),mul=(a,b)=>C("mul",a,b),div=(a,b)=>C("div",a,b),sq=a=>mul(a,a),neg=a=>C("neg",a);
const keys=(o,...k)=>o!==null&&typeof o==="object"&&!Array.isArray(o)&&Object.keys(o).length===k.length&&k.every(x=>Object.hasOwn(o,x));
const literal=/^-?\d{1,18}(?:\/[1-9]\d{0,17})?$/;
function read(v){if(typeof v!=="string"||!literal.test(v))throw Error("literal");return R.read(v);}
const real=(p,q=Z,d=Z)=>({p,q,d});
function endpoint(t){
 if(t===null)return null;
 if(!keys(t,"p","q","d"))throw Error("meja");
 const p=read(t.p),q=read(t.q),d=read(t.d);
 if(sign(d)<0)throw Error("domena");
 return real(p,q,d);
}
// Eksaktni predznak u+v√d. Kvadriranje le pri nasprotnih predznakih.
function sgn(u,v,d){
 const a=sign(u),b=sign(v)*sign(d);
 if(!b)return a;if(!a||a===b)return b;
 return a*sign(sub(sq(u),mul(sq(v),d)));
}
// Primerjava tudi med različnima kvadratnima razširitvama.
// A=(p-r)+q√d, B=-s√e. Če sta nasprotnega predznaka,
// predznak A²-B² odloči, kateri absolutni člen prevlada.
function compare(x,y){
 const u=sub(x.p,y.p),v=x.q,d=x.d,w=neg(y.q),e=y.d;
 const a=sgn(u,v,d),b=sign(w)*sign(e);
 if(!a)return b;if(!b||a===b)return a;
 const diff=sgn(sub(add(sq(u),mul(sq(v),d)),mul(sq(w),e)),mul(T,mul(u,v)),d);
 return a*diff;
}
const encode=r=>r===null?null:{p:str(r.p),q:str(r.q),d:str(r.d)};
// Shared exact comparison for derived exclusion points and interval bounds.
// Use the same literal/domain contract as the interval engine.
export function enakiRealniMeji(a,b){
 const x=endpoint(a),y=endpoint(b);
 if(x===null||y===null)throw Error("izlocitev");
 return compare(x,y)===0;
}
const rels=new Set(["eq","ne","lt","le","gt","ge"]);
const holds=(op,s)=>({eq:s===0,ne:s!==0,lt:s<0,le:s<=0,gt:s>0,ge:s>=0})[op];
function polinom(a,b,c){
 const as=sign(a),bs=sign(b),cs=sign(c),roots=[];
 if(as===0){if(bs!==0)roots.push(real(div(neg(c),b)));}
 else{
  const D=sub(sq(b),mul(F,mul(a,c))),ds=sign(D);
  if(ds===0)roots.push(real(div(neg(b),mul(T,a))));
  if(ds>0){
   const p=div(neg(b),mul(T,a)),q=div(I,mul(T,as>0?a:neg(a)));
   roots.push(real(p,neg(q),D),real(p,q,D));
  }
 }
 return {as,bs,cs,roots};
}
function predznak(p,ri,i){
 if(p.as===0)return p.bs===0?p.cs:i===ri[0]?0:i<ri[0]?-p.bs:p.bs;
 if(ri.includes(i))return 0;
 return ri.length===2&&ri[0]<i&&i<ri[1]?-p.as:p.as;
}
function unknown(){return {diagnostika:"brez_sodbe",razlog:"nepodprt_ali_neveljaven_vhod",dokazi:[]};}
/** JSON {a,b,c,relacija,obmocje:"R",intervali:[{levo,desno,zaprtoLevo,zaprtoDesno}]}.
 *  Meje p+q√d ali null za ustrezno neskončnost. Prazna unija je [].
 *  Singleton je interval z enakima zaprtima mejama. Obrnjeni/prazni intervali niso veljaven vhod.
 *  Vsi koeficienti in meje se preverijo pred sodbo; unija lahko vsebuje prekrivanja.
 */
function preveriIntervale(json,racionalna,korenska=false,monotona=null){
 if(typeof json!=="string"||json.length>8192)return unknown();
 try{
  const x=JSON.parse(json);
  if(!(monotona?keys(x,"a","b","c","desna","osnova","relacija","obmocje","intervali"):korenska?keys(x,"a","b","c","desna","relacija","obmocje","intervali"):racionalna?keys(x,"a","b","c","imenovalec","izlocitve","relacija","obmocje","intervali"):keys(x,"a","b","c","relacija","obmocje","intervali"))||x.obmocje!=="R"||!rels.has(x.relacija)||!Array.isArray(x.intervali)||x.intervali.length>16)return unknown();
  const a=read(x.a),b=read(x.b),c=read(x.c);
  const num=polinom(a,b,c);
  let den=polinom(Z,Z,I),excluded=[],difference=null,smer=1;
  if(monotona){
   if(!keys(x.desna,"a","b","c"))return unknown();
   const base=read(x.osnova);
   smer=sign(sub(base,I));
   if(sign(base)<=0||monotona==="log"&&smer===0)return unknown();
   const u=read(x.desna.a),v=read(x.desna.b),w=read(x.desna.c);
   den=polinom(u,v,w);
   difference=polinom(sub(a,u),sub(b,v),sub(c,w));
  }
  if(korenska){
   if(!keys(x.desna,"b","c"))return unknown();
   const v=read(x.desna.b),w=read(x.desna.c);
   den=polinom(Z,v,w);
   difference=polinom(sub(a,sq(v)),sub(b,mul(T,mul(v,w))),sub(c,sq(w)));
  }
  if(racionalna){
   const d=x.imenovalec;
   if(!keys(d,"a","b","c")||!Array.isArray(x.izlocitve)||x.izlocitve.length>64)return unknown();
   den=polinom(read(d.a),read(d.b),read(d.c));
   if(den.as===0&&den.bs===0&&den.cs===0)return unknown();
   excluded=[];
   for(const t of x.izlocitve){
    const v=endpoint(t);if(v===null)throw Error("izlocitev");
    if(!excluded.some(u=>compare(u,v)===0))excluded.push(v);
    // Raw syntax is still bounded (64 entries and 8192 chars); the mathematical
    // cap is 16 distinct exclusions, after exact algebraic deduplication.
    if(excluded.length>16)return unknown();
   }
  }
  const intervals=x.intervali.map(t=>{
   if(!keys(t,"levo","desno","zaprtoLevo","zaprtoDesno")||typeof t.zaprtoLevo!=="boolean"||typeof t.zaprtoDesno!=="boolean")throw Error("interval");
   const l=endpoint(t.levo),r=endpoint(t.desno),lc=t.zaprtoLevo,rc=t.zaprtoDesno;
   if(l===null&&lc||r===null&&rc)throw Error("neskoncnost");
   if(l!==null&&r!==null){const cmp=compare(l,r);if(cmp>0||cmp===0&&!(lc&&rc))throw Error("prazen ali obrnjen");}
   return {l,r,lc,rc};
  });
  const ends=[...num.roots,...den.roots,...(difference?.roots??[]),...excluded,...intervals.flatMap(t=>[t.l,t.r]).filter(t=>t!==null)].sort(compare);
  const unique=ends.filter((v,i)=>i===0||compare(v,ends[i-1])!==0);
  const idx=v=>{const i=unique.findIndex(u=>compare(u,v)===0);if(i<0)throw Error("meja");return 2*i+1;};
  const nr=num.roots.map(idx),dr=den.roots.map(idx),kr=difference?.roots.map(idx)??[],ex=excluded.map(idx),ii=intervals.map(t=>({...t,L:t.l===null?-1:idx(t.l),U:t.r===null?2*unique.length+1:idx(t.r)}));
  // 2n+1 celic: odprti deli in enotočkovne meje. Predznak polinoma
  // in članstvo v uniji sta na vsaki celici konstantna. Brez numeričnega vzorčenja.
  const manjka=[],dodatne=[],nedovoljene=[];
  function cell(i){
   if(i%2===1){const v=encode(unique[(i-1)/2]);return {levo:v,desno:v,zaprtoLevo:true,zaprtoDesno:true};}
   return {levo:encode(unique[i/2-1]??null),desno:encode(unique[i/2]??null),zaprtoLevo:false,zaprtoDesno:false};
  }
  for(let i=0;i<=2*unique.length;i++){
   const ns=predznak(num,nr,i),ds=predznak(den,dr,i);
   const domain=monotona?(monotona==="log"?ns>0&&ds>0:true):korenska?ns>=0:ds!==0&&!ex.includes(i);
   // sqrt(U) - V is positive for V<0 whenever U>=0.
   // Otherwise the sign of U-V² is exactly its sign (including both zero).
   const s=monotona?smer*predznak(difference,kr,i):korenska?(ds<0?1:predznak(difference,kr,i)):ns*ds;
   const expected=domain&&holds(x.relacija,s),actual=ii.some(t=>(i>t.L||i===t.L&&t.lc)&&(i<t.U||i===t.U&&t.rc));
   if(!domain&&actual)nedovoljene.push(cell(i));
   if(expected&&!actual)manjka.push(cell(i));
   if(!expected&&actual)dodatne.push(cell(i));
  }
  return {diagnostika:manjka.length||dodatne.length?"ne_drzi":"drzi",obseg:monotona==="log"?"popolnost_logaritemskih_intervalov_R":monotona==="exp"?"popolnost_eksponentnih_intervalov_R":korenska?"popolnost_korenskih_intervalov_R":racionalna?"popolnost_racionalnih_intervalov_R":"popolnost_intervalov_R",manjka,dodatne,...(racionalna||korenska||monotona?{nedovoljene}:{}),celic:2*unique.length+1,dokazi:[]};
 }catch{return unknown();}
}

// Dve vstopni točki, skupno jedro razdelitve realne osi.
export function preveriKvadratneIntervale(json){return preveriIntervale(json,false);}
// Števec in imenovalec sta polinoma stopnje največ 2. Izlocitve so dodatne
// izvirne domenske luknje, ki jih mora posredovati zanesljiva ekstrakcija.
// To NI dokaz, da je bil poenostavljeni zapis pravilno izpeljan iz izvirnika.
export function preveriRacionalneIntervale(json){return preveriIntervale(json,true);}

// Skupna ekstrakcija ničel polinoma za omejeni AST adapter. Identitetno
// ničelni polinom ni končna množica izločitev in mora povzročiti odpoved.
export function izlocitvePolinoma(p){
 if(!keys(p,"a","b","c"))throw Error("polinom");
 const q=polinom(read(p.a),read(p.b),read(p.c));
 if(q.as===0&&q.bs===0&&q.cs===0)throw Error("prazna domena");
 return q.roots.map(encode);
}

// sqrt(a*x²+b*x+c) relacija (desna.b*x+desna.c), na celotni R.
// Ne predpostavi nenegativnosti desne strani pri kvadriranju.
export function preveriKorenskeIntervale(json){return preveriIntervale(json,false,true);}

// Enaka pozitivna racionalna osnova; U,V polinoma stopnje največ 2.
// Eksponenti so realni; pri osnovi 1 je eksponentna relacija konstantna.
// Logaritemska osnova 1 je nedovoljena, oba argumenta morata biti strogo pozitivna.
export function preveriEksponentneIntervale(json){return preveriIntervale(json,false,false,"exp");}
export function preveriLogaritemskeIntervale(json){return preveriIntervale(json,false,false,"log");}

// Strogi konstantni predznak polinoma stopnje <=2 na nepraznem odprtem intervalu.
// null pomeni ustrezno neskončnost. Če je v notranjosti ničla neničelnega
// polinoma, odpovemo; tudi dvojna ničla krši pogoj stroge pozitivnosti/neničelnosti.
export function predznakNaOdprtemIntervalu(p,lo,hi){
 if(!keys(p,"a","b","c"))throw Error("polinom");
 const q=polinom(read(p.a),read(p.b),read(p.c));
 const l=lo===null?null:real(read(lo)),h=hi===null?null:real(read(hi));
 if(l&&h&&compare(l,h)>=0)throw Error("prazno obmocje");
 let left=0;
 for(const root of q.roots){
  if(l&&compare(root,l)<=0)left++;
  else if(!h||compare(root,h)<0)throw Error("nicla v obmocju");
 }
 if(q.as===0)return q.bs===0?q.cs:left===0?-q.bs:q.bs;
 return q.roots.length===2&&left===1?-q.as:q.as;
}
