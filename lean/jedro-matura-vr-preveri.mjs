// Namenski offline pregled osnutka; ne produkcijski preverjevalnik in ne Lean elaborator.
import { readFileSync } from 'node:fs';
import { createHash } from 'node:crypto';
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
   if(s.odobreno!==false||s.status!=="osnutek_neizveden"||s.matematicni_ast!==null)fail("neodobrena runtime specifikacija "+p.id);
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
console.log(JSON.stringify({...result,sha256_lean:createHash('sha256').update(source).digest('hex'),sha256_json:createHash('sha256').update(json).digest('hex'),samopreizkus:tests},null,2));
if(result.errors.length||tests.some(t=>!t.uspeh))process.exitCode=1;
