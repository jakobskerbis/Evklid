// Ročno zasnovani učni benchmark; ni slepi nabor RIC ali meritev inštruktorja.
// node lean/jedro-matura-vr-ucni-benchmark.test.mjs
import { preveriIzvirneIntervale } from './jedro-matura-vr-domena-ast.mjs';
import { ucniPrimeri } from './jedro-matura-vr-ucni-primeri.mjs';
function benchmark(){
 const rows=ucniPrimeri();
 const out={naloge:new Set(rows.map(r=>r.id.replace(/-n\d+$/,""))).size,odgovori:rows.length,poPodrocjih:{},errors:[],brezSodbe:[],latencyMs:[]};
 for(const r of rows){
  const start=performance.now();
  const got=preveriIzvirneIntervale(JSON.stringify({trditev:r.t,neznanka:"x",obmocje:"R",intervali:r.answer}));
  out.latencyMs.push(performance.now()-start);
  const p=out.poPodrocjih[r.topic]??={skupaj:0,pravilni:0,napacni:0,potrjeniPravilni:0,zavrnjeniNapacni:0,napacnePotrditve:0,lazneZavrnitve:0,brezSodbe:0};
  p.skupaj++;p[r.truth?"pravilni":"napacni"]++;
  if(got.diagnostika==="brez_sodbe"){p.brezSodbe++;out.brezSodbe.push(r.id);}
  else if(got.diagnostika==="drzi")p[r.truth?"potrjeniPravilni":"napacnePotrditve"]++;
  else if(got.diagnostika==="ne_drzi")p[r.truth?"lazneZavrnitve":"zavrnjeniNapacni"]++;
  else out.errors.push({id:r.id,got});
  if(!Array.isArray(got.dokazi)||got.dokazi.length||["holds","how","complete","izid","dokaz"].some(k=>Object.hasOwn(got,k)))out.errors.push({id:r.id,problem:"neupravicen dokaz",got});
  if(got.diagnostika!=="brez_sodbe"&&got.diagnostika!==(r.truth?"drzi":"ne_drzi"))out.errors.push({id:r.id,text:r.text,truth:r.truth,got});
  if(r.supported&&got.diagnostika==="brez_sodbe")out.errors.push({id:r.id,problem:"regresija pricakovane pokritosti"});
 }
 const times=out.latencyMs.sort((a,b)=>a-b);
 delete out.latencyMs;
 out.latencaMs={p50:times[Math.floor(times.length*.5)],p95:times[Math.floor(times.length*.95)],max:times.at(-1),opomba:"samo izolirani JS, brez modela, omrezja ali UI"};
 return out;
}
const result=benchmark();
console.log(JSON.stringify(result,null,2));
if(result.errors.length)process.exitCode=1;
