// Offline evaluation of a reviewer-supplied, precommitted external holdout.
// A digest proves byte identity, NOT independent authorship or secrecy.
import assert from "node:assert/strict";
import {createHash} from "node:crypto";
import {execFileSync} from "node:child_process";
import {resolve,join,dirname} from "node:path";
import {pathToFileURL,fileURLToPath} from "node:url";
import {readBounded,readBoundedBytes} from "./lean-shadow-input.mjs";
const hash=s=>createHash("sha256").update(s).digest("hex");
const topics=["enacbe","neenacbe","odvodi","primitive","trigonometrija","domena","ekvivalence","dvoumnost","nepodprto"];
const key=c=>JSON.stringify([c.vrsta,c.besedilo,c.zapis,c.predpostavke,c.obmocje,c.enote,c.prejsnji,c.pravilo]);
export function validateHoldout(raw,digest,development){
 assert.match(digest,/^[0-9a-f]{64}$/);assert.equal(hash(raw),digest,"holdout digest mismatch");
 const rows=JSON.parse(typeof raw==="string"?raw:new TextDecoder("utf-8",{fatal:true,ignoreBOM:true}).decode(raw));assert.ok(Array.isArray(rows)&&rows.length>=120&&rows.length<=1000);
 const seen=new Set(development.map(r=>key(r.claim))),ids=new Set(),counts=Object.fromEntries(topics.map(t=>[t,0]));
 let positive=0,negative=0,abstain=0;
 for(const r of rows){
  assert.ok(r&&typeof r==="object"&&Object.hasOwn(counts,r.topic));
  const c=r.claim;assert.ok(c&&typeof c==="object");assert.match(c.id,/^holdout-[1-9][0-9]*$/);assert.ok(!ids.has(c.id));ids.add(c.id);
  assert.ok(typeof c.besedilo==="string"&&c.besedilo.length>0&&c.besedilo.length<=2048&&typeof c.zapis==="string"&&c.zapis.length<=2048);
  assert.ok(typeof r.justification==="string"&&r.justification.trim().length>=10&&r.justification.length<=4096);
  assert.ok(!seen.has(key(c)),"duplicate or development overlap");seen.add(key(c));
  assert.deepEqual(c.dokazi,[]);assert.ok(c.dokaz===null&&c.izid==="nepreverjeno");
  if(r.truth==="drzi"&&r.expected===undefined)positive++;
  else if(r.truth==="ne_drzi"&&r.expected===undefined)negative++;
  else if(r.truth===undefined&&r.expected==="brez_sodbe")abstain++;
  else throw Error("invalid label");
  counts[r.topic]++;
 }
 assert.ok(positive>=30&&negative>=30&&abstain>=20);
 for(const t of topics)assert.ok(counts[t]>=10,"missing topic quota "+t);
 return rows;
}
export function summarize(rows,check){
 const byTopic=Object.fromEntries(topics.map(t=>[t,{correct:0,incorrect:0,abstained:0,safeAbstention:0,unsafeDecision:0}]));
 const cases=[];
 for(const r of rows){
  const res=check(r.claim);assert.ok(["drzi","ne_drzi","brez_sodbe"].includes(res?.diagnostika));assert.deepEqual(res.dokazi,[]);
  assert.ok(!["holds","how","complete","izid","dokaz"].some(k=>Object.hasOwn(res,k)));
  const v=res.diagnostika;
  const outcome=r.expected==="brez_sodbe"?(v==="brez_sodbe"?"safeAbstention":"unsafeDecision"):(v==="brez_sodbe"?"abstained":v===r.truth?"correct":"incorrect");
  byTopic[r.topic][outcome]++;cases.push({id:r.claim.id,topic:r.topic,truth:r.truth??null,expected:r.expected??null,verdict:v,outcome,reason:res.razlog??null});
 }
 const total={correct:0,incorrect:0,abstained:0,safeAbstention:0,unsafeDecision:0};
 for(const t of Object.values(byTopic))for(const k of Object.keys(total))total[k]+=t[k];
 assert.equal(Object.values(total).reduce((a,b)=>a+b,0),rows.length);
 const labelled=total.correct+total.incorrect+total.abstained,decided=total.correct+total.incorrect;
 return {total,byTopic,coverage:labelled?decided/labelled:null,accuracy:decided?total.correct/decided:null,cases};
}
if(process.argv[1]&&pathToFileURL(resolve(process.argv[1])).href===import.meta.url){
 const [rootArg,sha,file,digest,...extra]=process.argv.slice(2);
 assert.ok(rootArg&&file&&digest&&extra.length===0);assert.match(sha,/^[0-9a-f]{40}$/);
 const root=resolve(rootArg);assert.equal(execFileSync("git",["-C",root,"rev-parse","HEAD"],{encoding:"utf8"}).trim(),sha);
 assert.equal(execFileSync("git",["-C",root,"status","--porcelain"],{encoding:"utf8"}).trim(),"","core checkout must be clean");
 const fixtures=join(dirname(fileURLToPath(import.meta.url)),"fixtures");
 const names=["smoke","comparison","conflict","advanced","development","development-extra"];
 const development=names.flatMap(n=>JSON.parse(readBounded(join(fixtures,"lean-shadow-"+n+".json"),4*1024*1024)));
 assert.equal(development.length,516,"baseline fixture count");
 const rows=validateHoldout(readBoundedBytes(file,4*1024*1024),digest,development);
 const {ustvariPVSenčniMost}=await import(pathToFileURL(join(root,"lean/jedro-matura-vr-pv-senca.mjs")).href);
 const bridge=ustvariPVSenčniMost(readBounded(join(root,"lean/jedro-matura-vr.json"),16*1024*1024),readBounded(join(root,"lean/Evklid/Jedro/MaturaVR.lean"),16*1024*1024));
 const result=summarize(rows,c=>bridge.preveri(c));
 console.log(JSON.stringify({kind:"external-holdout-unverified-provenance",coreSha:sha,holdoutSha256:digest,...result}));
 if(result.total.incorrect||result.total.unsafeDecision||result.coverage<0.6)process.exitCode=1;
}
