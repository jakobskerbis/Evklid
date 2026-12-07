// Offline only: replace simulated evidence with actual pinned CAS worker results.
import assert from "node:assert/strict";
import { readFileSync, writeFileSync } from "node:fs";
import { spawnSync } from "node:child_process";
import { resolve, join } from "node:path";
const [root, fixture, output] = process.argv.slice(2);
assert.equal(process.argv.length,5);
const rows=JSON.parse(readFileSync(fixture,"utf8"));
assert.equal(rows.length,80);
const requests=rows.map(({claim,truth},i)=>{
  assert.ok(["drzi","ne_drzi"].includes(truth));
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
const measured=rows.map(({claim,truth},i)=>{
  const reply=replies[i];
  assert.equal(reply.id,requests[i].id);
  const exact=reply.how==="symbolic" && typeof reply.ok==="boolean";
  if(!exact)abstained++;
  else if(reply.ok===(truth==="drzi"))correct++;
  else incorrect++;
  const {izid,dokaz,dokazi,...rest}=claim;
  return {claim:{...rest,dokaz:null,dokazi:exact?[{motor:"sympy",holds:reply.ok,how:"exact",complete:"na"}]:[]},truth};
});
console.log(JSON.stringify({cas:{total:rows.length,correct,incorrect,abstained,version:handshake.sympy}}));
writeFileSync(output,JSON.stringify(measured),{flag:"wx"});
if(incorrect||abstained)process.exitCode=1;
