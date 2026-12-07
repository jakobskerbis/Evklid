// node lean/jedro-matura-vr-adapter.test.mjs
import { readFileSync } from 'node:fs';
import { ustvariSencniAdapter } from './jedro-matura-vr-adapter.mjs';
function testAdapter(registry,source){
 const ad=ustvariSencniAdapter(registry,source);
 const N=v=>({op:"rat",vrednost:String(v)}),O=(op,...args)=>({op,args}),eq=(a,b)=>O("eq",a,b);
 const frac=(a,b)=>O("div",N(a),N(b));
 const result={total:0,drzi:0,ne_drzi:0,brez_sodbe:0,families:[],errors:[]};
 const seen=new Set();
 function check(name,t,expected,raw=false){
  result.total++;
  let out;try{out=ad.preveri(raw?t:JSON.stringify(t));}catch(e){result.errors.push({name,error:String(e)});return;}
  if(out.diagnostika!==expected||!Array.isArray(out.dokazi)||out.dokazi.length||["holds","how","complete","izid","dokaz"].some(k=>Object.hasOwn(out,k)))result.errors.push({name,expected,out});
  if(Object.hasOwn(result,out.diagnostika))result[out.diagnostika]++;
  if(out.pravilo)seen.add(out.pravilo);
 }
 const vals=[-3,-1,0,1,2],ds=[-3,-1,1,2,3],answer=(n,d)=>N(d<0?(-n)+"/"+(-d):n+"/"+d);
 for(const a of vals)for(const b of ds)for(const c of vals)for(const d of ds){
  for(const [name,l,n,k] of [
   ["vsota",O("add",frac(a,b),frac(c,d)),a*d+b*c,b*d],
   ["razlika",O("sub",frac(a,b),frac(c,d)),a*d-b*c,b*d],
   ["produkt",O("mul",frac(a,b),frac(c,d)),a*c,b*d],
   ["kolicnik",O("div",frac(a,b),frac(c,d)),a*d,b*c]
  ]){
   if(k===0){check(name+" nic",eq(l,N(0)),"brez_sodbe");continue;}
   check(name,eq(l,answer(n,k)),"drzi");
   check(name+" napacen",eq(l,answer(n+k,k)),"ne_drzi");
  }
 }
 for(const a of vals)for(const b of ds)for(const c of vals){
  const lhs=O("div",O("mul",N(a),N(c)),O("mul",N(b),N(c)));
  check("krajsanje",eq(lhs,answer(a,b)),c===0?"brez_sodbe":"drzi");
  if(c!==0)check("krajsanje napacno",eq(lhs,answer(a+b,b)),"ne_drzi");
 }
 const hand=[
  ["negativna potenca",O("pow",N(-2),O("neg",N(3))),N("-1/8"),"drzi"],
  ["kvadrat korena",O("pow",O("sqrt",N(9)),N(2)),N(9),"drzi"],
  ["koren kvadrata",O("sqrt",O("pow",N(-3),N(2))),N(3),"drzi"],
  ["napačen koren kvadrata",O("sqrt",O("pow",N(-3),N(2))),N(-3),"ne_drzi"],
  ["koren produkta",O("sqrt",O("mul",N(4),N(9))),N(6),"drzi"],
  ["koren količnika",O("sqrt",O("div",N(4),N(9))),N("2/3"),"drzi"],
  ["log produkt",O("log",N(2),O("mul",N(8),N(2))),N(4),"drzi"],
  ["log količnik",O("log",N(2),O("div",N(8),N(2))),N(2),"drzi"],
  ["log potenca",O("log",N(2),O("pow",N(4),N(-1))),N(-2),"drzi"],
  ["log baza 1",O("log",N(1),O("mul",N(8),N(2))),N(4),"brez_sodbe"],
  ["nedovoljeni koreni",O("sqrt",O("mul",N(-4),N(-9))),N(6),"brez_sodbe"],
  ["iracionalni koren",O("sqrt",O("mul",N(2),N(8))),N(4),"brez_sodbe"],
  ["deljenje z nic",O("add",frac(1,0),frac(1,2)),N("1/2"),"brez_sodbe"],
  ["nicelna negativna potenca",O("pow",N(0),O("neg",N(2))),N(0),"brez_sodbe"],
  ["nepodprta potenca",O("pow",N(2),N(0)),N(1),"brez_sodbe"],
  ["povratna smer",N("5/6"),O("add",frac(1,2),frac(1,3)),"brez_sodbe"],
  ["neujemanje desne",O("add",frac(1,2),frac(1,3)),O("add",N(0),N("5/6")),"brez_sodbe"],
  ["obrazec",O("add",frac(1,2),frac(1,3)),O("div",O("add",O("mul",N(1),N(3)),O("mul",N(2),N(1))),O("mul",N(2),N(3))),"drzi"],
  ["spremenjen operand obrazca",O("add",frac(1,2),frac(1,3)),O("div",O("add",O("mul",N(1),N(2)),O("mul",N(2),N(1))),O("mul",N(2),N(3))),"brez_sodbe"],
  ["normalizirano ujemanje",O("sqrt",O("pow",N("-6/2"),N("4/2"))),O("abs",N("-3")),"drzi"],
  ["napačna naravna domena",O("pow",N(2),O("neg",N(-1))),N(2),"brez_sodbe"],
  ["prevelik eksponent",O("pow",N(2),O("neg",N(65))),N(0),"brez_sodbe"]
 ];
 for(const [name,l,r,e] of hand)check(name,eq(l,r),e);
 const invalid=[null,[],{},{"op":"__proto__","args":[]},{"op":{"toString":0},"args":[]},{op:"eq",args:[{op:"var",ime:"x"},N(1)]},{op:"eq",args:[N("1/0"),N(0)]},{op:"eq",args:[N("1234567890123456789"),N(0)]},{op:"eq",args:[N(1),N(1)],holds:true},{op:"eq",args:[O("eq",N(1),N(1)),N(1)]},O("iff",eq(N(1),N(1)),eq(N(2),N(2)))];
 invalid.forEach((v,i)=>check("neveljaven "+i,v,"brez_sodbe"));
 check("neveljaven JSON","{","brez_sodbe",true);
 check("predolg JSON"," ".repeat(4097),"brez_sodbe",true);
 check("ni niz",true,"brez_sodbe",true);
 let deep=N(1);for(let i=0;i<12;i++)deep=O("neg",deep);
 check("pregloboko",eq(deep,N(1)),"brez_sodbe");
 const mutated=JSON.parse(registry);mutated.pravila.find(p=>p.id==="NUM-013").predlog_runtime.matematicni_ast.pogoji.pop();
 result.total++;
 try{ustvariSencniAdapter(JSON.stringify(mutated),source);result.errors.push({name:"poškodovan register"});}catch{result.brez_sodbe++;}
 result.families=[...seen].sort();result.eligibleBranches=ad.steviloVej;result.eligibleFamilies=ad.steviloDruzin;
 if(seen.size!==ad.steviloDruzin)result.errors.push({name:"nepopolna pokritost",seen:seen.size,eligible:ad.steviloDruzin});
 return result;
}
const registry=readFileSync(new URL('jedro-matura-vr.json',import.meta.url),'utf8');
const source=readFileSync(new URL('Evklid/Jedro/MaturaVR.lean',import.meta.url),'utf8');
const result=testAdapter(registry,source);
console.log(JSON.stringify(result,null,2));
if(result.errors.length)process.exitCode=1;
