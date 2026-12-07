// Offline only: replace simulated evidence with actual pinned CAS worker results.
import assert from "node:assert/strict";
import { readFileSync, writeFileSync } from "node:fs";
import { spawnSync } from "node:child_process";
import { resolve, join } from "node:path";
const [root, fixture, output] = process.argv.slice(2);
assert.equal(process.argv.length,5);
const rows=JSON.parse(readFileSync(fixture,"utf8"));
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
    return {id:i+1,op,args};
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
const measured=rows.map(({claim,truth,topic},i)=>{
  const reply=replies[i];
  assert.equal(reply.id,requests[i].id);
  const exact=reply.how==="symbolic" && typeof reply.ok==="boolean";
  const bucket=byTopic[topic??"arithmetic"]??={total:0,correct:0,incorrect:0,abstained:0};
  bucket.total++;
  if(!exact){abstained++;bucket.abstained++;}
  else if(reply.ok===(truth==="drzi")){correct++;bucket.correct++;}
  else {incorrect++;bucket.incorrect++;}
  const {izid,dokaz,dokazi,...rest}=claim;
  return {claim:{...rest,dokaz:null,dokazi:exact?[{motor:"sympy",holds:reply.ok,how:"exact",complete:["enacba","neenacba"].includes(claim.vrsta)?"exact":"na"}]:[]},truth, ...(advanced?{topic}:{})};
});
console.log(JSON.stringify({cas:{total:rows.length,correct,incorrect,abstained,version:handshake.sympy,byTopic}}));
writeFileSync(output,JSON.stringify(measured),{flag:"wx"});
if(!advanced&&(incorrect||abstained))process.exitCode=1;
