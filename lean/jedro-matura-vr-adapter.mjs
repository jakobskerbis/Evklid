// Izolirani senčni adapter; NI produkcijski motor in ne izdaja dokazov PV.
// Vhod je JSON zaprtega AST, ne besedilo, LaTeX ali RACUN. Izvor prikaza še ni vezan.
import { racunAST, racionalniOrodja, preglej, preveriMost, preveriPrice } from './jedro-matura-vr-preveri.mjs';

const arity=Object.freeze({add:2,sub:2,mul:2,div:2,pow:2,log:2,neg:1,abs:1,sqrt:1,eq:2});
const own=(o,k)=>Object.hasOwn(o,k);
const plain=(o)=>o!==null&&typeof o==="object"&&!Array.isArray(o);
const keys=(o,...k)=>Object.keys(o).length===k.length&&k.every(x=>own(o,x));
const literal=/^-?\d{1,18}(?:\/[1-9]\d{0,17})?$/;
const rational=racionalniOrodja(Object.create(null));
const same=(a,b)=>a[0]===b[0]&&a[1]===b[1];
function value(t){return rational.read(t.vrednost);}
function validate(t,depth=0,budget={n:64}){
 if(!plain(t)||typeof t.op!=="string"||depth>10||--budget.n<0)return false;
 if(t.op==="rat")return keys(t,"op","vrednost")&&typeof t.vrednost==="string"&&literal.test(t.vrednost);
 if(!own(arity,t.op)||!keys(t,"op","args")||!Array.isArray(t.args)||t.args.length!==arity[t.op]||t.op==="eq"&&depth!==0)return false;
 return t.args.every(a=>validate(a,depth+1,budget));
}
function match(pattern,node,bindings,kvadrat=false){
 if(pattern.op==="var"){
  if(node.op!=="rat")return false;
  const v=value(node),canon=v[0].toString()+(v[1]===1n?"":"/"+v[1].toString());
  if(own(bindings,pattern.ime))return same(rational.read(bindings[pattern.ime]),v);
  bindings[pattern.ime]=canon;return true;
 }
 // Samo pri pravilih za koren kvadrata: x*x in x^2 imata isto vrednost
 // na šolski realni domeni. Izvirni AST se vseeno ponovno ovrednoti.
 if(kvadrat&&pattern.op==="mul"&&node.op==="pow"&&node.args[1].op==="rat"&&same(value(node.args[1]),[2n,1n])){
  return match(pattern.args[0],node.args[0],bindings,kvadrat)&&match(pattern.args[1],node.args[0],bindings,kvadrat);
 }
 if(pattern.op!==node.op)return false;
 if(pattern.op==="rat")return same(value(pattern),value(node));
 return Array.isArray(pattern.args)&&Array.isArray(node.args)&&pattern.args.length===node.args.length&&pattern.args.every((p,i)=>match(p,node.args[i],bindings,kvadrat));
}
function unknown(razlog){return {diagnostika:"brez_sodbe",razlog,dokazi:[]};}
/** Pripravi izoliran adapter na zaupanja vredni lokalni kopiji osnutka.
 *  Tudi usklajen register in formalni most NISTA potrditev produkcijske uporabe.
 *  Izid ne vsebuje PV holds/how/complete, Lean reference ali učenčevega statusa.
 */
export function ustvariSencniAdapter(registryJson,leanSource){
 const d=JSON.parse(registryJson);
 const check=preglej(d,leanSource);
 if(check.errors.length||preveriMost(d,leanSource).length||preveriPrice(d,leanSource).errors.length)throw Error("neusklajeno jedro");
 const rules=[];
 for(const p of d.pravila){
  const a=p.predlog_runtime?.matematicni_ast;
  if(!a)continue;
  const bs=a.razlicica===1?[{...a,id:"glavna"}]:a.veje;
  for(const b of bs){
   if(b.trditev.op!=="eq"||b.motor==="simbolni")continue;
   const variables=new Set();
   function vars(t){if(t.op==="var")variables.add(t.ime);for(const arg of t.args||[])vars(arg);}
   vars(b.trditev.args[0]);
   // Nobene manjkajoče spremenljivke ne izpolni s privzeto vrednostjo.
   if(Object.keys(p.predlog_runtime.domene).some(k=>!variables.has(k)))continue;
   rules.push({p,b});
  }
 }
 function preveri(json){
  if(typeof json!=="string"||json.length>4096)return unknown("neveljaven_vhod");
  let t;try{t=JSON.parse(json);}catch{return unknown("neveljaven_json");}
  if(!validate(t)||t.op!=="eq")return unknown("nepodprta_trditev");
  const outcomes=[];
  let matched=false,guardFailed=false;
  for(const {p,b} of rules){
   const bindings=Object.create(null);
   const kvadrat=["POW-006","POW-007"].includes(p.id);
   if(!match(b.trditev.args[0],t.args[0],bindings,kvadrat))continue;
   matched=true;
   // Desna stran sme biti racionalni rezultat ali natančen instanciran izraz pravila.
   // Ujemanje desne strani NE SME uvesti novih ali spremeniti starih prireditev.
   if(t.args[1].op!=="rat"&&!match(b.trditev.args[1],t.args[1],{...bindings},kvadrat))continue;
   const ruleResult=racunAST(p,bindings,b.id);
   if(["pogoj_ne_drzi","neveljavna_domena"].includes(ruleResult)){guardFailed=true;continue;}
   if(ruleResult!=="drzi")continue;
   try{
    // Ne sklepaj iz samega ujemanja: ponovno točno ovrednoti oba konkretna operanda.
    const left=rational.ev(t.args[0]),right=rational.ev(t.args[1]);
    outcomes.push({diagnostika:same(left,right)?"drzi":"ne_drzi",pravilo:p.id,veja:b.id,dokazi:[]});
   }catch{/* Nepodprte ali nedefinirane vrednosti ostanejo brez sodbe. */}
  }
  if(outcomes.length){
   if(outcomes.some(o=>o.diagnostika!==outcomes[0].diagnostika))return unknown("neskladje");
   return outcomes[0];
  }
  return unknown(guardFailed?"pogoj_ali_domena":matched?"neodlocljivo":"ni_ujemanja");
 }
 return Object.freeze({preveri,steviloVej:rules.length,steviloDruzin:new Set(rules.map(x=>x.p.id)).size});
}
