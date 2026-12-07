// Namenski offline pregled osnutka; ne produkcijski preverjevalnik in ne Lean elaborator.
import { readFileSync } from 'node:fs';
import { createHash } from 'node:crypto';
function astNapake(p){
 const ast=p.predlog_runtime?.matematicni_ast;
 if(ast===null||ast===undefined)return [];
 const napake=[],vars=p.predlog_runtime.domene,arith=["add","sub","mul","div"];
 function tip(t,depth=0){
  if(!t||typeof t!=="object"||depth>32)return "bad";
  if(t.op==="var")return Object.hasOwn(vars,t.ime)&&vars[t.ime]==="R"?"rat":"bad";
  if(t.op==="rat")return typeof t.vrednost==="string"&&/^-?\d+(?:\/[1-9]\d*)?$/.test(t.vrednost)&&t.vrednost.length<=80?"rat":"bad";
  if(!Array.isArray(t.args)||t.args.length!==2)return "bad";
  const [a,b]=t.args.map(x=>tip(x,depth+1));
  if(arith.includes(t.op)&&a==="rat"&&b==="rat")return "rat";
  if(["eq","ne"].includes(t.op)&&a==="rat"&&b==="rat")return "bool";
  if(t.op==="iff"&&a==="bool"&&b==="bool")return "bool";
  return "bad";
 }
 if(!/^NUM-01[3-8]$/.test(p.id)||ast.razlicica!==1||ast.odobreno!==false||ast.lean_izrek!==p.lean_izrek)napake.push("neveljaven AST ali odobritev "+p.id);
 if(!Array.isArray(ast.pogoji)||ast.pogoji.some(t=>tip(t)!=="bool")||tip(ast.trditev)!=="bool")napake.push("neveljaven tip AST "+p.id);
 const expected=(p.predlog_runtime.glavna_veja.predpostavke||[]).map(g=>({op:g.op,args:[{op:"var",ime:g.levo},{op:"rat",vrednost:g.desno?.vrednost}]}));
 if(JSON.stringify(ast.pogoji)!==JSON.stringify(expected))napake.push("neskladni pogoji AST "+p.id);
 return napake;
}
function racunAST(p,values){
 // Closed arithmetic only, exact rationals with BigInt. No parser or evaluation of user strings.
 function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b!==0n){const t=a%b;a=b;b=t;}return a;}
 function rat(n,d){if(d===0n)throw Error("domena");if(d<0n){n=-n;d=-d;}const g=gcd(n,d);return [n/g,d/g];}
 function read(x){if(typeof x!=="string"||x.length>80||! /^-?\d+(?:\/[1-9]\d*)?$/.test(x))throw Error("neznano");const [n,d="1"]=x.split("/");return rat(BigInt(n),BigInt(d));}
 function ev(t){if(t.op==="var"){if(!Object.hasOwn(values,t.ime))throw Error("neznano");return read(values[t.ime]);}if(t.op==="rat")return read(t.vrednost);
  const a=ev(t.args[0]),b=ev(t.args[1]);
  if(t.op==="iff")return a===b;
  const [n,d]=a,[m,e]=b;
  switch(t.op){case "add":return rat(n*e+m*d,d*e);case "sub":return rat(n*e-m*d,d*e);case "mul":return rat(n*m,d*e);case "div":return rat(n*e,d*m);case "eq":return n===m&&d===e;case "ne":return n!==m||d!==e;default:throw Error("neznano");}}
 try{if(astNapake(p).length)return "brez_sodbe";const ast=p.predlog_runtime.matematicni_ast;if(!ast)return "brez_sodbe";if(!Object.keys(p.predlog_runtime.domene).every(k=>Object.hasOwn(values,k)))return "brez_sodbe";for(const v of Object.keys(p.predlog_runtime.domene))read(values[v]);if(!ast.pogoji.every(t=>ev(t)===true))return "neveljavna_domena";return ev(ast.trditev)===true?"drzi":"ne_drzi";}
 catch(e){return e.message==="domena"?"neveljavna_domena":"brez_sodbe";}
}
function testUlomki(d){
 const out={primeri:0,veljavni:0,neveljavna_domena:0,napake:[],po_pravilih:{},dodatni:0};
 const vals=["-2","-1","0","1","2"], fractions=["-3/2","-1/3","0","2/3","5/2"];
 for(const p of d.pravila.filter(p=>p.predlog_runtime?.matematicni_ast)){
  const keys=Object.keys(p.predlog_runtime.domene),row={primeri:0,veljavni:0,neveljavna_domena:0};
  function check(v){
   const zero=k=>v[k]==="0";
   const invalid=zero("b")||(p.id!=="NUM-017"&&zero("d"))||(["NUM-016","NUM-017"].includes(p.id)&&zero("c"));
   const expected=invalid?"neveljavna_domena":"drzi";
   const got=racunAST(p,v);out.primeri++;row.primeri++;
   if(got!==expected)out.napake.push({id:p.id,v,expected,got});
   if(got==="drzi"){out.veljavni++;row.veljavni++;}else if(got==="neveljavna_domena"){out.neveljavna_domena++;row.neveljavna_domena++;}
  }
  function grid(set,idx=0,v={}){if(idx===keys.length){check(v);return;}for(const value of set)grid(set,idx+1,{...v,[keys[idx]]:value});}
  grid(vals);grid(fractions);out.po_pravilih[p.id]=row;
  const known=Object.fromEntries(keys.map(k=>[k,"1"]));
  for(const [label,mut,expected] of [
   ["manjka vrednost",(q,v)=>delete v.b,"brez_sodbe"],
   ["neveljaven zapis",(q,v)=>v.b="1/0","brez_sodbe"],
   ["manjka pogoj",(q,v)=>q.predlog_runtime.matematicni_ast.pogoji.pop(),"brez_sodbe"],
   ["neveljaven operator",(q,v)=>q.predlog_runtime.matematicni_ast.trditev.op="eval","brez_sodbe"],
   ["lažna trditev",(q,v)=>{q.predlog_runtime.matematicni_ast.trditev={op:"eq",args:[{op:"rat",vrednost:"1"},{op:"rat",vrednost:"2"}]};},"ne_drzi"]
  ]){const q=JSON.parse(JSON.stringify(p)),v={...known};mut(q,v);const got=racunAST(q,v);out.dodatni++;if(got!==expected)out.napake.push({id:p.id,label,expected,got});}
 }
 return out;
}
function preglej(d,src,preveriKandidata=null){
 const errors=[],prefix="Evklid.Jedro.MaturaVR.",registry=new Map(),ids=new Set(),candidates=new Set();
 const declarations=[...src.matchAll(/^theorem\s+([A-Za-z0-9_']+)\s/gm)].map(x=>prefix+x[1]);
 const fail=x=>errors.push(x);
 if(!Array.isArray(d.pravila))return {errors:["pravila niso seznam"]};
 if(new Set(declarations).size!==declarations.length)fail("podvojena deklaracija v viru");
 for(const p of d.pravila){
  if(typeof p.id!=="string"||!/^[A-Z]+-\d{3}$/.test(p.id)||ids.has(p.id))fail("neveljaven/podvojen ID "+p.id);ids.add(p.id);
  if(p.predpregled?.pregledani_podpis!==p.formalni_tip)fail("zastarel predpregled "+p.id);
  if(p.vsebinsko_ujemanje!=="ni_potrjeno")fail("neupravičen status vsebine "+p.id);
  if(p.predpregled?.neodvisni_pregled!=="ni_izveden")fail("neupravičen neodvisni pregled "+p.id);
  const extra=p.dodatni_podpisi||[];
  if(JSON.stringify((p.dodatni_izreki||[]).slice().sort())!==JSON.stringify(extra.map(x=>x.lean_izrek).sort()))fail("dodatni podpisi "+p.id);
  for(const entry of [p,...extra,...(p.dopolnitve_osnutka||[])]){
   const name=entry.lean_izrek;
   if(typeof name!=="string"||!name.startsWith(prefix)||!/^[A-Za-z0-9_']+$/.test(name.slice(prefix.length))){fail("neveljavno ime "+p.id);continue;}
   if(registry.has(name))fail("podvojena referenca "+name);registry.set(name,p.id);
   if(entry.odobreno_za_runtime!==false||entry.vsebinsko_ujemanje!=="ni_potrjeno")fail("neodobren osnutek "+name);
   if(typeof entry.formalni_tip!=="string"||!entry.formalni_tip.trim()||!src.includes("theorem "+name.slice(prefix.length)+" "+entry.formalni_tip+" := "))fail("manjka/zastarel podpis "+name);
  }
  for(const name of p.kandidati_izrekov||[]){if(typeof name!=="string"||!/^Evklid\.Lekcije\.[\w']+\.[\w']+\.[\w']+$/.test(name))fail("neveljaven kandidat "+p.id+": "+name);else candidates.add(name);}
  const s=p.predlog_runtime;
  if(s){
   if(s.odobreno!==false||s.status!=="osnutek_neizveden")fail("neodobrena runtime specifikacija "+p.id);
   errors.push(...astNapake(p));
   if(!s.domene||!s.glavna_veja||!Array.isArray(s.glavna_veja.predpostavke))fail("nepopoln predlog "+p.id);
   for(const g of s.glavna_veja?.predpostavke||[])if(!["eq","ne","lt","le","gt","ge","has_deriv_at"].includes(g.op))fail("neznan operator predpostavke "+p.id);
   if(!Array.isArray(s.primeri)||s.primeri.length!==3||!["pozitivni","negativni","robni"].every(k=>s.primeri.some(x=>x.vrsta===k&&x.status==="opis_neizvedeno")))fail("nepopolni testni opisi "+p.id);
   for(const e of s.prica_lean||[])if(typeof e!=="string"||!e.startsWith("example")||!src.includes(e))fail("manjka navedena priča "+p.id);
  }
 }
 for(const name of declarations)if(!registry.has(name))fail("neevidentirana deklaracija "+name);
 for(const name of registry.keys())if(!declarations.includes(name))fail("neobstoječa deklaracija "+name);
 if(d.meta.stevilo!==ids.size)fail("napačno število družin");
 if(d.meta.stats.razlicni_kandidati!==candidates.size)fail("napačno število kandidatov");
 if(d.meta.predpregled.predlogi_runtime!==d.pravila.filter(p=>p.predlog_runtime).length)fail("napačno število predlogov");
 if(preveriKandidata)for(const name of candidates)if(!preveriKandidata(name))fail("kandidat ni najden v viru "+name);
 return {errors,druzine:ids.size,deklaracije:declarations.length,kandidati:candidates.size,predlogi:d.pravila.filter(p=>p.predlog_runtime).length,preverjeni_kandidati:preveriKandidata?candidates.size:0};
}
function samopreizkus(d,src){
 const cases=[
 ["podvojen ID",x=>{x.pravila[1].id=x.pravila[0].id;}],
 ["manjkajoča deklaracija",x=>{x.pravila.shift();}],
 ["zastarel podpis",x=>{x.pravila[0].formalni_tip+=" ";}],
 ["neodobreno pravilo",x=>{x.pravila[0].odobreno_za_runtime=true;}],
 ["lažna recenzija",x=>{x.pravila[0].vsebinsko_ujemanje="potrjeno";}],
 ["neobstoječa referenca",x=>{x.pravila[0].lean_izrek="Evklid.Jedro.MaturaVR.ne_obstaja";}],
 ["manjkajoči dodatni podpis",x=>{delete x.pravila.find(p=>p.dodatni_podpisi).dodatni_podpisi;}],
 ["aktiviran runtime",x=>{x.pravila.find(p=>p.predlog_runtime).predlog_runtime.odobreno=true;}],
 ["manjkajoča priča",x=>{x.pravila.find(p=>p.predlog_runtime).predlog_runtime.prica_lean.push("example := ne_obstaja");}],
 ["manjkajoči robni primer",x=>{x.pravila.find(p=>p.predlog_runtime).predlog_runtime.primeri.pop();}],
 ["zastarel predpregled",x=>{x.pravila[0].predpregled.pregledani_podpis="spremenjen";}],
 ["neznan pogoj",x=>{x.pravila.find(p=>p.predlog_runtime).predlog_runtime.glavna_veja.predpostavke.push({op:"unknown"});}]
 ];
 return cases.map(([name,mutate])=>{const copy=JSON.parse(JSON.stringify(d));mutate(copy);return {name,uspeh:preglej(copy,src).errors.length>0};});
}
const root=new URL('./',import.meta.url);
const source=readFileSync(new URL('Evklid/Jedro/MaturaVR.lean',root),'utf8');
const json=readFileSync(new URL('jedro-matura-vr.json',root),'utf8');
const data=JSON.parse(json);
const cache=new Map();
function kandidat(name){
 const parts=name.split('.'), decl=parts.pop(), path=parts.join('/')+'.lean';
 if(!cache.has(path)){try{cache.set(path,readFileSync(new URL(path,root),'utf8'));}catch{cache.set(path,'');}}
 return cache.get(path).split(/\r?\n/).some(line=>new RegExp('^\\s*(?:(?:private|protected|noncomputable)\\s+)*(?:theorem|lemma)\\s+'+decl.replace(/[$]/g,'\\$')+'(?:\\s|:|$)').test(line));
}
const result=preglej(data,source,process.argv.includes('--kandidati')?kandidat:null);
const tests=samopreizkus(data,source);
const ulomki=testUlomki(data);
console.log(JSON.stringify({...result,sha256_lean:createHash('sha256').update(source).digest('hex'),sha256_json:createHash('sha256').update(json).digest('hex'),samopreizkus:tests,ulomki},null,2));
if(result.errors.length||tests.some(t=>!t.uspeh)||ulomki.napake.length)process.exitCode=1;
