// Senčni prototip: natančna primerjava množic realnih rešitev dveh afinih relacij.
// Izključno strukturiran AST, ena neznanka, celotna R. Ni PV dokaz ali formalno preverjena implementacija.
// Brez poenostavitve, ki bi odstranila nedovoljeno domeno.
import { racionalniOrodja } from './jedro-matura-vr-preveri.mjs';
const R=racionalniOrodja(Object.create(null));
const rat=v=>({op:"rat",vrednost:v});
const str=r=>r[0].toString()+(r[1]===1n?"":"/"+r[1].toString());
const zero=[0n,1n],one=[1n,1n],is0=r=>r[0]===0n;
const same=(a,b)=>a[0]===b[0]&&a[1]===b[1];
const calc=(op,...args)=>R.ev({op,args:args.map(r=>rat(str(r)))});
const neg=a=>calc("neg",a);
const rels=new Set(["eq","ne","lt","le","gt","ge"]);
const flip={eq:"eq",ne:"ne",lt:"gt",le:"ge",gt:"lt",ge:"le"};
const keys=(o,...k)=>o!==null&&typeof o==="object"&&!Array.isArray(o)&&Object.keys(o).length===k.length&&k.every(x=>Object.hasOwn(o,x));
const literal=/^-?\d{1,18}(?:\/[1-9]\d{0,17})?$/;
function affine(t,x,depth,budget){
 if(depth>10||--budget.n<0||!t||typeof t.op!=="string")throw Error("nepodprta oblika");
 if(t.op==="rat"&&keys(t,"op","vrednost")&&typeof t.vrednost==="string"&&literal.test(t.vrednost))return [zero,R.read(t.vrednost)];
 if(t.op==="var"&&keys(t,"op","ime")&&t.ime===x)return [one,zero];
 if(!keys(t,"op","args")||!Array.isArray(t.args))throw Error("nepodprta oblika");
 if(t.op==="neg"&&t.args.length===1)return affine(t.args[0],x,depth+1,budget).map(neg);
 if(!["add","sub","mul","div"].includes(t.op)||t.args.length!==2)throw Error("nepodprta operacija");
 const [a,b]=affine(t.args[0],x,depth+1,budget),[c,d]=affine(t.args[1],x,depth+1,budget);
 switch(t.op){
  case "add":case "sub":return [calc(t.op,a,c),calc(t.op,b,d)];
  case "mul":
   if(!is0(a)&&!is0(c))throw Error("nelinearno");
   return [calc("add",calc("mul",a,d),calc("mul",b,c)),calc("mul",b,d)];
  case "div":
   if(!is0(c)||is0(d))throw Error("domena");
   return [calc("div",a,d),calc("div",b,d)];
 }
}
function solution(t,x){
 if(!keys(t,"op","args")||!rels.has(t.op)||!Array.isArray(t.args)||t.args.length!==2)throw Error("relacija");
 const budget={n:64},[a,b]=affine(t.args[0],x,1,budget),[c,d]=affine(t.args[1],x,1,budget);
 const A=calc("sub",a,c),B=calc("sub",b,d);
 if(is0(A))return {tip:calc(t.op,B,zero)===true?"vse":"prazna"};
 const root=calc("div",neg(B),A);
 return {tip:A[0]<0n?flip[t.op]:t.op,meja:str(root)};
}
// Celotna realna os se razdeli po največ dveh mejah. Članstvo je konstantno
// v vsakem odprtem delu; meji preverimo posebej. To ni naključno vzorčenje.
function razlika(prej,potem){
 const limits=[prej,potem].filter(s=>s.meja!==undefined).map(s=>R.read(s.meja));
 limits.sort((a,b)=>calc("lt",a,b)?-1:calc("gt",a,b)?1:0);
 const unique=limits.filter((v,i)=>i===0||!same(v,limits[i-1]));
 const reps=unique.length?[calc("sub",unique[0],one),unique[0]]:[zero];
 for(let i=1;i<unique.length;i++){
  reps.push(calc("div",calc("add",unique[i-1],unique[i]),[2n,1n]),unique[i]);
 }
 if(unique.length)reps.push(calc("add",unique[unique.length-1],one));
 function contains(s,x){
  if(s.tip==="vse")return true;
  if(s.tip==="prazna")return false;
  return calc(s.tip,x,R.read(s.meja))===true;
 }
 let izgubljena=null,dodatna=null;
 for(const x of reps){
  const a=contains(prej,x),b=contains(potem,x);
  if(a&&!b&&izgubljena===null)izgubljena=str(x);
  if(!a&&b&&dodatna===null)dodatna=str(x);
 }
 return {razmerje:izgubljena!==null?(dodatna!==null?"neprimerljivi":"zozitev"):(dodatna!==null?"razsiritev":"enaki"),izgubljena,dodatna};
}
function unknown(razlog){return {diagnostika:"brez_sodbe",razlog,dokazi:[]};}
/** Pogodba: JSON {prej, potem, neznanka, obmocje:""}.
 *  Polje obmocje mora biti eksplicitno prazno. Omejena območja še niso podprta.
 *  Ne drži pomeni različni množici, ne nujno pedagoško neveljaven enosmerni korak.
 */
export function preveriAfiniKorak(json){
 if(typeof json!=="string"||json.length>8192)return unknown("neveljaven_vhod");
 try{
  const p=JSON.parse(json);
  if(!keys(p,"prej","potem","neznanka","obmocje")||typeof p.neznanka!=="string"||!/^[a-z][a-z0-9_]{0,15}$/.test(p.neznanka)||p.obmocje!=="")return unknown("nepodprto_obmocje_ali_zapis");
  const prej=solution(p.prej,p.neznanka),potem=solution(p.potem,p.neznanka);
  const equal=prej.tip===potem.tip&&prej.meja===potem.meja;
  const raz=equal?{razmerje:"enaki",izgubljena:null,dodatna:null}:razlika(prej,potem);
  if(equal!==(raz.razmerje==="enaki"))return unknown("neskladje");
  return {diagnostika:equal?"drzi":"ne_drzi",obseg:"enakost_mnozic_resitev_R",prej,potem,...raz,dokazi:[]};
 }catch{return unknown("nepodprta_ali_nedefinirana_relacija");}
}
