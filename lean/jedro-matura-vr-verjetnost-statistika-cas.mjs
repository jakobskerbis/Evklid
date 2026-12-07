// Standalone differential checks, no production route or formal proof.
// Run: node lean/jedro-matura-vr-verjetnost-statistika-cas.mjs
import assert from 'node:assert/strict';
import {spawnSync} from 'node:child_process';
import {fileURLToPath} from 'node:url';
import {preveriVerjetnostStatistiko as check} from './jedro-matura-vr-verjetnost-statistika.mjs';
const requests=[];
function request(rule,left,right,expected){
  assert.ok(left.length<=600&&right.length<=600,rule);
  requests.push({id:requests.length+1,op:'equal',args:[left,right],expected,rule});
}
function pair(rule,args,expr,right,wrong){
  assert.equal(check(rule,args,right).sodba,'drzi',JSON.stringify({rule,args,right}));
  assert.equal(check(rule,args,wrong).sodba,'ne_drzi',JSON.stringify({rule,args,wrong}));
  request(rule,expr,right,true);request(rule,expr,wrong,false);
}
function exact(rule,args,expr){
  const result=check(rule,args,'0');
  assert.ok(['drzi','ne_drzi'].includes(result.sodba),rule);
  // A deliberately different rational or root expression; no floating approximation.
  const right=result.vrednost;
  const wrong=right==='0'||right==='sqrt(0)'?'1':'0';
  pair(rule,args,expr,right,wrong);
}
for(let n=1;n<=6;n++)for(let a=0;a<=n;a++){
  if(a===0)exact('PRO-001',[n,a,'empty'],'0');
  else for(const c of ['0','1'])assert.equal(check('PRO-001',[n,a,'empty'],c).sodba,'brez_sodbe');
  if(a===n)exact('PRO-001',[n,a,'universe'],'1');
  else for(const c of ['0','1'])assert.equal(check('PRO-001',[n,a,'universe'],c).sodba,'brez_sodbe');
  exact('PRO-001',[n,a,'event'],a+'/'+n);
  exact('PRO-002',[n,a],a+'/'+n);
  exact('PRO-003',[a+'/'+n],'(('+n+'-'+a+')/'+n+')');
  for(let b=0;b<=n;b++)for(let z=Math.max(0,a+b-n);z<=Math.min(a,b);z++){
    const args=[n,a,b,z];
    exact('PRO-004',args,'('+a+'+'+b+'-'+z+')/'+n);
    if(b){
      exact('PRO-005',args,z+'/'+b);
      exact('PRO-006',args,'('+b+'/'+n+')*('+z+'/'+b+')');
    }
    const result=check('PRO-007',args,true);
    assert.ok(typeof result.vrednost==='boolean');
    assert.equal(check('PRO-007',args,!result.vrednost).sodba,'ne_drzi');
    request('PRO-007',z+'/'+n,'('+a+'/'+n+')*('+b+'/'+n+')',result.vrednost);
  }
}
for(let n=0;n<=7;n++)for(let p=0;p<=3;p++){
  for(let k=0;k<=n;k++){
    // Explicit endpoints avoid ambiguity of 0^0 in school notation.
    const expr=p===0?(k===0?'1':'0'):p===3?(k===n?'1':'0'):
      'binomial('+n+','+k+')*('+p+'/3)^'+k+'*(('+3+'-'+p+')/3)^'+(n-k);
    exact('PRO-008',[n,k,p+'/3'],expr);
  }
  exact('PRO-009',[n,p+'/3'],n===0?'0':'1-(('+3+'-'+p+')/3)^'+n);
}
for(let mu=-2;mu<=2;mu++)for(let sd=1;sd<=3;sd++)for(let z=-2;z<=2;z++)
  exact('PRO-010',[String(mu+sd*z),String(mu),String(sd),'z_score'],
    '('+(mu+sd*z)+'-('+mu+'))/'+sd);
for(let a=-3;a<=3;a++)for(let b=-3;b<=3;b++){
  const x=[String(a),String(b)];
  const m='(('+a+')+('+b+'))/2';
  // Independent variance identity E[X^2] - E[X]^2.
  const v='((('+a+')^2+('+b+')^2)/2)-('+m+')^2';
  exact('STA-002',[x],m);
  exact('STA-003',[x,['1','2']], '(('+a+')+2*('+b+'))/3');
  exact('STA-004',[x],m);
  exact('STA-006',[x],'abs(('+a+')-('+b+'))');
  exact('STA-007',[x],v);
  for(let c=-2;c<=2;c++){
    const u=c*a+1,w=c*b+1,args=[x,String(c),'1'];
    exact('STA-010',[...args,'mean'],'(('+u+')+('+w+'))/2');
    exact('STA-010',[...args,'population_sd'],'abs(('+u+')-('+w+'))/2');
  }
}
for(let a=0;a<=5;a++)for(let b=0;b<=5;b++)if(a+b)
  exact('STA-001',[[String(a),String(b)],0],a+'/('+a+'+'+b+')');
for(let a=0;a<=8;a++)for(let b=1;b<=4;b++){
  exact('STA-008',[a+'/'+b,'variance'],'sqrt('+a+'/'+b+')');
  exact('STA-011',[a+'/2',b+'/3'],'('+a+'/2)/('+b+'/3)');
}
for(let a=-3;a<=3;a++)for(let b=a;b<=3;b++)
  exact('STA-009',[String(a),String(b),'supplied_quartiles'],'('+b+')-('+a+')');
// STA-005 is a set-valued mode claim, not supported by this scalar CAS route.
const skippedRules=['STA-005'];
const worker=fileURLToPath(new URL('../server/cas/worker.py',import.meta.url));
const input=requests.map(({id,op,args})=>JSON.stringify({id,op,args})).join('\n')+'\n';
const run=spawnSync(process.env.PYTHON||'python3',[worker],{
  input,encoding:'utf8',timeout:240000,maxBuffer:16*1024*1024
});
if(run.error)throw run.error;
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
console.log(JSON.stringify({tested:requests.length,skippedRules,worker:'actual',mode:'symbolic-only'}));
