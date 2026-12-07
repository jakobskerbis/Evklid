// Standalone diagnostic benchmark. Not a production worker or hard RSS limit.
// Run: node lean/jedro-matura-vr-zmogljivost.mjs
import {spawnSync} from 'node:child_process';
import {fileURLToPath} from 'node:url';
import {performance} from 'node:perf_hooks';
import {preveriVerjetnostStatistiko as check} from './jedro-matura-vr-verjetnost-statistika.mjs';
const d=BigInt('9'.repeat(125));
const long=Array.from({length:64},(_,i)=>'1/'+(d-BigInt(i)));
const cases=[
 {name:'typical_variance',id:'STA-007',args:[['1','2','3','4','5']],claim:'2',expected:'drzi'},
 {name:'typical_binomial',id:'PRO-008',args:[10,5,'1/2'],claim:'63/256',expected:'drzi'},
 {name:'typical_sd',id:'STA-010',args:[['1','2','3'],'-3','7','population_sd'],claim:'sqrt(6)',expected:'drzi'},
 {name:'operand_list_over_budget',id:'STA-007',args:[long],claim:'0',expected:'brez_sodbe'},
 {name:'large_variance',id:'STA-007',args:[long.slice(0,16)],claim:'0',expected:'ne_drzi'},
 {name:'large_bernoulli',id:'PRO-009',args:[64,'1/'+d],claim:'0',expected:'ne_drzi'},
 {name:'large_equivalent_fraction',id:'PRO-002',args:[1,1],claim:'9'.repeat(15000)+'/'+ '9'.repeat(15000),expected:'drzi'},
 {name:'large_root',id:'STA-008',args:['1','variance'],claim:'sqrt('+ '9'.repeat(32762)+')',expected:'ne_drzi'},
 {name:'candidate_over_budget',id:'PRO-002',args:[1,1],claim:'1'.repeat(32769),expected:'brez_sodbe'}
];
const samples=5;
const p95=a=>[...a].sort((x,y)=>x-y)[Math.ceil(a.length*.95)-1];
if(process.argv[2]==='--sample'){
  const i=Number(process.argv[3]),c=cases[i];
  if(!c)throw Error('unknown sample');
  const times=[];
  for(let j=0;j<samples;j++){
    const t=performance.now(),r=check(c.id,c.args,c.claim);
    times.push(performance.now()-t);
    if(r.sodba!==c.expected)throw Error('unexpected verdict '+c.name);
  }
  console.log(JSON.stringify({name:c.name,verdict:c.expected,samples,
    p50_ms:[...times].sort((a,b)=>a-b)[Math.floor(times.length/2)],
    p95_ms:p95(times),max_rss_kib:process.resourceUsage().maxRSS,
    heap_used_bytes:process.memoryUsage().heapUsed}));
}else{
  const path=fileURLToPath(import.meta.url),results=[];
  for(let i=0;i<cases.length;i++){
    // The heap flag constrains V8 old space, NOT total process RSS.
    const r=spawnSync(process.execPath,['--max-old-space-size=64',path,'--sample',String(i)],{
      encoding:'utf8',timeout:15000,maxBuffer:16384
    });
    if(r.error||r.signal||r.status!==0){
      results.push({name:cases[i].name,failed:true,reason:r.error?.code||r.signal||String(r.status)});
      continue;
    }
    try{results.push(JSON.parse(r.stdout));}
    catch{results.push({name:cases[i].name,failed:true,reason:'invalid worker output'});}
  }
  console.log(JSON.stringify({node:process.version,platform:process.platform,arch:process.arch,
    old_space_mib:64,timeout_per_case_ms:15000,results},null,2));
  if(results.some(r=>r.failed))process.exitCode=1;
}
