// Development-only validation, never a blinded holdout or runtime gate.
import assert from "node:assert/strict";
import {readFileSync,openSync,closeSync,fstatSync,readSync} from "node:fs";
import {resolve,join} from "node:path";
import {pathToFileURL} from "node:url";
const [rootArg,...fixtures]=process.argv.slice(2);
assert.ok(rootArg&&fixtures.length===2);
function bounded(path,max){
 const fd=openSync(path,"r");
 try{
 const st=fstatSync(fd);assert.ok(st.isFile()&&st.size<=max);
 const b=Buffer.alloc(st.size+1);
 let n=0;while(n<b.length){const got=readSync(fd,b,n,b.length-n,null);if(!got)break;n+=got;}
 assert.equal(n,st.size);return b.subarray(0,n).toString("utf8");
 }finally{closeSync(fd);}
}
const root=resolve(rootArg);
const {ustvariPVSenčniMost}=await import(pathToFileURL(join(root,"lean/jedro-matura-vr-pv-senca.mjs")).href);
const bridge=ustvariPVSenčniMost(bounded(join(root,"lean/jedro-matura-vr.json"),16*1024*1024),bounded(join(root,"lean/Evklid/Jedro/MaturaVR.lean"),16*1024*1024));
const rows=fixtures.flatMap(f=>JSON.parse(bounded(f,4*1024*1024)));
assert.equal(rows.length,300);
assert.equal(new Set(rows.map(r=>r.claim.id)).size,300);
const topics=Object.create(null),cases=[];
for(const r of rows){
 assert.match(r.claim.id,/^dev-[1-9][0-9]*$/);
 const labelled=["drzi","ne_drzi"].includes(r.truth)&&r.expected===undefined;
 const mustAbstain=r.truth===undefined&&r.expected==="brez_sodbe";
 assert.ok(labelled||mustAbstain);
 const result=bridge.preveri(r.claim);
 assert.ok(["drzi","ne_drzi","brez_sodbe"].includes(result.diagnostika));
 assert.deepEqual(result.dokazi,[]);
 assert.ok(!["holds","how","complete","izid","dokaz"].some(k=>Object.hasOwn(result,k)));
 const verdict=result.diagnostika;
 const outcome=mustAbstain?(verdict==="brez_sodbe"?"safeAbstention":"unsafeDecision"):(verdict==="brez_sodbe"?"abstained":verdict===r.truth?"correct":"incorrect");
 const b=topics[r.topic]??={correct:0,incorrect:0,abstained:0,safeAbstention:0,unsafeDecision:0};
 b[outcome]++;
 cases.push({id:r.claim.id,topic:r.topic,truth:r.truth??null,expected:r.expected??null,verdict,outcome,reason:result.razlog??null});
}
assert.equal(cases.filter(c=>c.expected==="brez_sodbe").length,30);
console.log(JSON.stringify({kind:"development-not-holdout",topics,cases}));
if(cases.some(c=>["incorrect","unsafeDecision"].includes(c.outcome)))process.exitCode=1;
