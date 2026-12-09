// Offline only: replace simulated evidence with actual pinned CAS worker results.
import assert from "node:assert/strict";
import { normalizeIntervalUnion } from "./lean-shadow-interval.mjs";
import { readBounded } from "./lean-shadow-input.mjs";
import { writeFileSync } from "node:fs";
import { spawnSync } from "node:child_process";
import { resolve, join } from "node:path";
const [root, fixture, output, modeArg] = process.argv.slice(2);
assert.ok(process.argv.length===5||process.argv.length===6&&modeArg==="--normalize-intervals");
const normalized=modeArg==="--normalize-intervals";
const rows=JSON.parse(readBounded(fixture,4*1024*1024));
const advanced=rows.length===84 && rows.every(r=>r.cas && typeof r.topic==="string");
assert.ok(advanced || rows.length===80);
const requests=rows.map(({claim,truth,cas},i)=>{
  assert.ok(["drzi","ne_drzi"].includes(truth));
  if(advanced){
    const ops={enacba:["resi","solve"],neenacba:["neenacba","ineq"],odvod:["odvod","diff"],integral:["integral","int"]};
    assert.ok(Object.hasOwn(ops,claim.vrsta));
    const [prefix,op]=ops[claim.vrsta];
    assert.ok(claim.zapis.startsWith(prefix+": "));
    const args=claim.zapis.slice(prefix.length+2).split(" | ");
    assert.equal(args.length,3);
    assert.ok(args.every(a=>a.length<=100 && /^[0-9a-z+*/^=<>(),\[\] .-]+$/i.test(a)));
    assert.deepEqual(cas,{op,args});
    return {id:i+1,op,args:normalized&&op==="ineq"?[args[0],args[1],normalizeIntervalUnion(args[2])]:args};
  }
  assert.equal(claim.vrsta,"racun");
  const parts=claim.besedilo.split("=");
  assert.equal(parts.length,2);
  assert.ok(parts.every(s=>s.length<=100 && /^[0-9+*/()-]+$/.test(s)));
  return {id:i+1,op:"equal",args:parts};
});
const run=spawnSync("python3",[join(resolve(root),"server/cas/worker.py")],{
  input:requests.map(r=>JSON.stringify(r)).join("\n")+"\n",
  encoding:"utf8",timeout:30000,maxBuffer:1024*1024,killSignal:"SIGKILL"
});
if(run.error)throw run.error;
assert.equal(run.status,0);
const replies=run.stdout.trim().split(/\r?\n/).map(s=>JSON.parse(s));
const handshake=replies.shift();
assert.equal(handshake?.ready,true);
assert.equal(handshake.sympy,"1.14.0");
assert.equal(replies.length,requests.length);
let correct=0,incorrect=0,abstained=0;
const byTopic=Object.create(null);
const byMode=Object.create(null);
const syntheticExceptions=[];
const measured=rows.map(({claim,truth,topic},i)=>{
  const reply=replies[i];
  assert.equal(reply.id,requests[i].id);
  const mode=typeof reply.ok!=="boolean"?"unknown":["symbolic","numeric","sampled"].includes(reply.how)?reply.how:"other";
  const exact=mode==="symbolic";
  const rawTruth=typeof reply.ok==="boolean"?(reply.ok?"drzi":"ne_drzi"):null;
  const modeStats=byMode[mode]??={total:0,correct:0,incorrect:0,undecided:0};
  modeStats.total++;
  if(rawTruth===null)modeStats.undecided++;
  else if(rawTruth===truth)modeStats.correct++;
  else modeStats.incorrect++;
  const bucket=byTopic[topic??"arithmetic"]??={total:0,correct:0,incorrect:0,abstained:0};
  bucket.total++;
  if(!exact){abstained++;bucket.abstained++;}
  else if(reply.ok===(truth==="drzi")){correct++;bucket.correct++;}
  else {incorrect++;bucket.incorrect++;}
  if(advanced&&(rawTruth===null||rawTruth!==truth)){
    assert.match(claim.id,/^advanced-(?:[1-9]|[1-7][0-9]|8[0-4])$/);
    syntheticExceptions.push({id:claim.id,topic,mode,verdict:rawTruth,expected:truth,reason:typeof reply.why==="string"?reply.why.slice(0,200):""});
  }
  const {izid,dokaz,dokazi,...rest}=claim;
  return {claim:{...rest,dokaz:null,dokazi:exact?[{motor:"sympy",holds:reply.ok,how:"exact",complete:["enacba","neenacba"].includes(claim.vrsta)?"exact":"na"}]:[]},truth, ...(advanced?{topic,casMode:mode,casVerdict:rawTruth,casReason:typeof reply.why==="string"?reply.why.slice(0,200):"",casOp:requests[i].op,casInputNormalized:normalized&&requests[i].op==="ineq"&&requests[i].args[2]!==rows[i].cas.args[2]}:{})};
});
console.log(JSON.stringify({cas:{total:rows.length,correct,incorrect,abstained,version:handshake.sympy,normalized,byTopic,byMode,...(advanced?{syntheticExceptions}:{})}}));
writeFileSync(output,JSON.stringify(measured),{flag:"wx"});
if(!advanced&&(incorrect||abstained))process.exitCode=1;
