// Standalone differential test, not a production route or formal proof.
// Run: node lean/jedro-matura-vr-kombinatorika-cas.mjs
// Requires Python with the project's SymPy dependency. No AI or network calls.
import assert from 'node:assert/strict';
import {spawnSync} from 'node:child_process';
import {fileURLToPath} from 'node:url';
import {preveriKombinatoriko as check} from './jedro-matura-vr-kombinatorika.mjs';

const requests=[];
const skipped=[];
function pair(id,args,expr) {
  const result=check(id,args,'0');
  assert.ok(result.sodba==='drzi'||result.sodba==='ne_drzi',id);
  const exact=result.vrednost;
  const wrong=(BigInt(exact)+1n).toString();
  // worker.py parse() rejects source strings longer than 600 characters.
  if ([expr,exact,wrong].some(s=>s.length>600)) {
    skipped.push({id,args,reason:'worker_input_limit'}); return;
  }
  for(const [candidate,expected] of [[exact,true],[wrong,false]]) {
    assert.equal(check(id,args,candidate).sodba,expected?'drzi':'ne_drzi');
    requests.push({id:requests.length+1,op:'equal',args:[expr,candidate],expected,rule:id});
  }
}
function cases(n,k) {
  pair('COM-006',[n,k],`factorial(${n})/factorial(${n-k})`);
  pair('COM-008',[n,k],`binomial(${n},${k})`);
  pair('COM-009',[n,k],`binomial(${n},${k})`); // independent side of symmetry
  if(k<n && n<256) pair('COM-010',[n,k],`binomial(${n+1},${k+1})`); // independent side of Pascal
}
for(let n=0;n<=12;n++){
  pair('COM-001',[n],`factorial(${n})`);
  pair('COM-004',[n],`factorial(${n})`);
  for(let k=0;k<=n;k++) cases(n,k);
  if(n>0) for(let k=0;k<=5;k++) pair('COM-007',[n,k],`${n}^${k}`);
}
for(let a=0;a<=3;a++) for(let b=0;b<=3;b++) for(let c=0;c<=3;c++)
  pair('COM-005',[a,b,c],`factorial(${a+b+c})/(factorial(${a})*factorial(${b})*factorial(${c}))`);
pair('COM-005',[],'factorial(0)');
pair('COM-001',[256],'factorial(256)');
cases(100,50); cases(255,0); cases(255,127); cases(256,128);
pair('COM-007',[2,256],'2^256');
pair('COM-007',[256,256],'256^256'); // oversized expected: explicit skip
assert.equal(skipped.length,1);
assert.equal(skipped[0].id,'COM-007');
for(const [id,args] of [['COM-007',[0,0]],['COM-007',[0,2]],['COM-010',[2,2]],['COM-008',[2,3]],['COM-001',[257]]])
  assert.equal(check(id,args,'1').sodba,'brez_sodbe');

// No tolerant "value" operation: only closed exact equality with symbolic evidence.
const worker=fileURLToPath(new URL('../server/cas/worker.py',import.meta.url));
const input=requests.map(({id,op,args})=>JSON.stringify({id,op,args})).join('\n')+'\n';
const run=spawnSync(process.env.PYTHON||'python3',[worker],{
  input,encoding:'utf8',timeout:180000,maxBuffer:8*1024*1024
});
if(run.error) throw run.error;
assert.equal(run.status,0,run.stderr);
const lines=run.stdout.trim().split(/\r?\n/).map(s=>JSON.parse(s));
assert.equal(lines.shift()?.ready,true,'CAS handshake');
assert.equal(lines.length,requests.length,'CAS reply count');
for(let i=0;i<requests.length;i++){
  const req=requests[i],res=lines[i];
  assert.equal(res.id,req.id,'CAS reply id');
  assert.equal(res.ok,req.expected,JSON.stringify({req,res}));
  assert.equal(res.how,'symbolic',JSON.stringify({req,res}));
}
console.log(JSON.stringify({tested:requests.length,skipped,worker:'actual',mode:'symbolic-only'}));
