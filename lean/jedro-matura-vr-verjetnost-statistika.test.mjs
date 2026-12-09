import assert from 'node:assert/strict';
import {preveriVerjetnostStatistiko as check} from './jedro-matura-vr-verjetnost-statistika.mjs';
let n=0;const counts={drzi:0,ne_drzi:0,brez_sodbe:0};
function expect(id,args,c,w){assert.equal(check(id,args,c).sodba,w,JSON.stringify([id,args,c]));n++;counts[w]++;}
function pair(id,args,x,y=1){expect(id,args,y===1?String(x):x+'/'+y,'drzi');expect(id,args,y===1?String(x+1):(x+y)+'/'+y,'ne_drzi');}
// Exhaustive finite equally likely event sets: independent bit membership counts.
function card(x){return x.toString(2).replaceAll('0','').length;}
for(let N=1;N<=5;N++)for(let A=0;A<2**N;A++){
  const a=card(A);pair('PRO-002',[N,a],a,N);pair('PRO-003',[a+'/'+N],N-a,N);
  for(let B=0;B<2**N;B++){
    const b=card(B),z=card(A&B);const args=[N,a,b,z];
    pair('PRO-004',args,card(A|B),N);
    if(b){pair('PRO-005',args,z,b);pair('PRO-006',args,z,N);}
    else {expect('PRO-005',args,'0','brez_sodbe');expect('PRO-006',args,'0','brez_sodbe');}
  }
}
// Exhaustive weighted Bernoulli words with integer weights, independent of binomial formula.
for(let N=0;N<=7;N++)for(let p=0;p<=3;p++){
  const weights=Array(N+1).fill(0);
  for(let m=0;m<2**N;m++){let k=card(m);weights[k]+=p**k*(3-p)**(N-k);}
  for(let k=0;k<=N;k++)pair('PRO-008',[N,k,p+'/3'],weights[k],3**N);
  pair('PRO-009',[N,p+'/3'],weights.slice(1).reduce((a,b)=>a+b,0),3**N);
}
for(let a=-3;a<=3;a++)for(let b=-3;b<=3;b++){
  const x=[String(a),String(b)];
  pair('STA-002',[x],a+b,2);pair('STA-004',[x],a+b,2);
  pair('STA-006',[x],Math.abs(a-b));pair('STA-007',[x],(a-b)**2,4);
  pair('STA-003',[x,['1','2']],a+2*b,3);
  for(let c=-2;c<=2;c++)pair('STA-004',[[String(c),...x]],[a,b,c].sort((a,b)=>a-b)[1]);
}
for(let a=0;a<=5;a++)for(let b=0;b<=5;b++)if(a+b)pair('STA-001',[[String(a),String(b)],0],a,a+b);
pair('STA-002',[['1/2','1/3']],5,12);pair('STA-007',[['1/2','3/2']],1,4);
pair('STA-009',['-1/2','3/2','supplied_quartiles'],2);pair('STA-011',['3/2','1/4'],6);
for(const [id,args] of [
 ['PRO-002',[0,0]],['PRO-002',[3,4]],['PRO-003',['2']],['PRO-004',[3,2,2,0]],
 ['PRO-005',[3,0,0,0]],['PRO-008',[2,3,'1/2']],['PRO-009',[2,'-1/2']],
 ['STA-001',[['0','0'],0]],['STA-002',[[]]],['STA-002',[[,]]],
 ['STA-003',[['1'],['0']]],['STA-003',[['1'],['-1']]],['STA-004',[[]]],
 ['STA-006',[[]]],['STA-007',[[]]],['STA-009',['2','1','supplied_quartiles']],
 ['STA-009',['1','2','unknown']],['STA-011',['1','0']],['STA-005',[['1']]],
 ['PRO-010',[]],['STA-008',['2']],['STA-010',[]]])expect(id,args,'0','brez_sodbe');
for(const c of ['01','1/0','1.0','1e0','-0',' 1',1,'1\n','1'.repeat(32769)])expect('PRO-002',[1,1],c,'brez_sodbe');
// Independent count oracle, including all-distinct ties and rational aliases.
for(let len=1;len<=5;len++)for(let code=0;code<3**len;code++){
  let t=code;const x=[];for(let i=0;i<len;i++){x.push(String(t%3-1));t=Math.floor(t/3);}
  const counts=[-1,0,1].map(v=>x.filter(s=>s===String(v)).length);
  const modes=[-1,0,1].filter((v,i)=>counts[i]===Math.max(...counts)).map(String);
  expect('STA-005',[x,'all_maxima'],[...modes].reverse(),'drzi');
  expect('STA-005',[x,'all_maxima'],modes.slice(1),'ne_drzi');
}
expect('STA-005',[['1/2','2/4','1'],'all_maxima'],['3/6'],'drzi');
expect('STA-005',[['1','2'],'all_maxima'],['1','1'],'brez_sodbe');
expect('STA-005',[['1','2'],'no_mode_if_distinct'],[],'brez_sodbe');
expect('STA-005',[['1','2'],'all_maxima'],[,'2'],'brez_sodbe');
for(let x=0;x<=16;x++)for(let y=1;y<=8;y++){
  expect('STA-008',[x+'/'+y,'variance'],'sqrt('+x+'/'+y+')','drzi');
  expect('STA-008',[x+'/'+y,'variance'],'sqrt('+(x+y)+'/'+y+')','ne_drzi');
  expect('STA-008',[x+'/'+y,'variance'],'-sqrt('+x+'/'+y+')',x===0?'drzi':'ne_drzi');
}
expect('STA-008',['12','variance'],'2*sqrt(3)','drzi');
expect('STA-008',['1/4','variance'],'1/2','drzi');
expect('STA-008',['1/4','variance'],'-1/2','ne_drzi');
expect('STA-008',['0','variance'],'-2*sqrt(0)','drzi');
expect('STA-008',['-1','variance'],'1','brez_sodbe');
expect('STA-008',['1','variance'],'sqrt(-1)','brez_sodbe');
expect('STA-008',['2','variance'],'1.414','brez_sodbe');
expect('STA-008',['2','sample_variance'],'sqrt(2)','brez_sodbe');
// Two-point population SD = half the distance. Transform the original data directly.
for(let x=-3;x<=3;x++)for(let y=-3;y<=3;y++)for(let a=-2;a<=2;a++)for(let b=-1;b<=1;b++){
  const args=[[String(x),String(y)],String(a),String(b)];
  const u=a*x+b,v=a*y+b;
  pair('STA-010',[...args,'mean'],u+v,2);
  pair('STA-010',[...args,'population_sd'],Math.abs(u-v),2);
}
expect('STA-010',[['-1','0','1'],'3','100','population_sd'],'sqrt(6)','drzi');
expect('STA-010',[['-1','0','1'],'-3','100','population_sd'],'-sqrt(6)','ne_drzi');
expect('STA-010',[['1/2','3/2'],'-2','1/3','mean'],'-5/3','drzi');
expect('STA-010',[['1'],'1','0','sample_sd'],'0','brez_sodbe');
// Finite event axioms and independence using explicit enumeration of ordered pairs.
for(let N=1;N<=5;N++)for(let A=0;A<2**N;A++){
  const a=card(A);
  if(a===0)pair('PRO-001',[N,a,'empty'],0);
  else for(const c of ['0','1'])expect('PRO-001',[N,a,'empty'],c,'brez_sodbe');
  if(a===N)pair('PRO-001',[N,a,'universe'],1);
  else for(const c of ['0','1'])expect('PRO-001',[N,a,'universe'],c,'brez_sodbe');
  pair('PRO-001',[N,a,'event'],a,N);
  for(let B=0;B<2**N;B++){
    const b=card(B),z=card(A&B);
    let product=0,intersectionTimesSpace=0;
    for(let i=0;i<N;i++)for(let j=0;j<N;j++){
      if((A&(1<<i))&&(B&(1<<j)))product++;
      if((A&(1<<i))&&(B&(1<<i)))intersectionTimesSpace++;
    }
    const expected=product===intersectionTimesSpace;
    expect('PRO-007',[N,a,b,z],expected,'drzi');
    expect('PRO-007',[N,a,b,z],!expected,'ne_drzi');
  }
}
for(let mu=-3;mu<=3;mu++)for(let sd=1;sd<=5;sd++)for(let z=-4;z<=4;z++)
  pair('PRO-010',[String(mu+sd*z),String(mu),String(sd),'z_score'],z);
pair('PRO-010',['1/2','1/3','1/6','z_score'],1);
pair('PRO-010',['1/3','1/2','1/4','z_score'],-2,3);
for(const [id,args,c] of [
 ['PRO-001',[0,0,'empty'],'0'],['PRO-001',[2,3,'universe'],'1'],
 ['PRO-001',[2,1,'other'],'1'],['PRO-007',[0,0,0,0],true],
 ['PRO-007',[3,2,2,0],false],['PRO-007',[3,1,1,0],'false'],
 ['PRO-010',['1','0','0','z_score'],'0'],['PRO-010',['1','0','-1','z_score'],'-1'],
 ['PRO-010',['1','0','1','cdf'],'1'],['PRO-010',['1','0','1','z_score'],'0.5']
])expect(id,args,c,'brez_sodbe');
// JEDRO-REV-001: inconsistent cardinality is never a mathematical verdict.
for(const N of [1,6,64]){
  pair('PRO-001',[N,0,'empty'],0);
  pair('PRO-001',[N,N,'universe'],1);
  pair('PRO-001',[N,0,'event'],0);
  pair('PRO-001',[N,N,'event'],1);
  for(const a of [1,N])for(const c of ['0','1'])expect('PRO-001',[N,a,'empty'],c,'brez_sodbe');
  for(const a of [0,N-1])for(const c of ['0','1'])expect('PRO-001',[N,a,'universe'],c,'brez_sodbe');
}
expect('PRO-001',[6,3,'empty'],'0','brez_sodbe');
expect('PRO-001',[6,0,'universe'],'1','brez_sodbe');
// Round-trip exact outputs, including results larger than the operand budget.
function roundtrip(id,args,expected){
  const r=check(id,args,'0');
  if(expected!==undefined)assert.equal(r.vrednost,expected,id);
  assert.equal(typeof r.vrednost,'string',id);
  expect(id,args,r.vrednost,'drzi');
}
roundtrip('PRO-008',[64,64,'1/97'],'1/'+(97n**64n));
roundtrip('PRO-009',[64,'1/97'],(97n**64n-96n**64n)+'/'+(97n**64n));
const d=BigInt('9'.repeat(125));
roundtrip('PRO-008',[64,64,'1/'+d],'1/'+(d**64n));
roundtrip('PRO-009',[64,'1/'+d],(d**64n-(d-1n)**64n)+'/'+(d**64n));
roundtrip('STA-010',[[String(d),'-'+d],'2','0','population_sd'],'sqrt('+(4n*d*d)+')');
expect('PRO-003',['1/'+ '9'.repeat(127)],'0','brez_sodbe');
expect('STA-008',['1','variance'],'sqrt('+ '1'.repeat(32769)+')','brez_sodbe');
expect('PRO-002',[1,1],'1'.repeat(129),'ne_drzi');
// Input budgets remain conservative even when candidate answers are large.
const longList=Array.from({length:64},(_,i)=>'1/'+(d-BigInt(i)));
expect('STA-007',[longList],'0','brez_sodbe');
expect('STA-010',[longList,'2','0','population_sd'],'0','brez_sodbe');
expect('STA-002',[Array(64).fill('1')],'1','drzi');
expect('STA-008',['1','variance'],'sqrt('+ '9'.repeat(32762)+')','ne_drzi');
expect('STA-008',['1','variance'],'sqrt('+ '9'.repeat(10000)+'/'+ '9'.repeat(10000)+')','drzi');
expect('PRO-002',[1,1],'9'.repeat(15000)+'/'+ '9'.repeat(15000),'drzi');
console.log(JSON.stringify({n,counts}));
