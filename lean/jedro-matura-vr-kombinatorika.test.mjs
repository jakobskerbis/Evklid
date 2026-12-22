import assert from 'node:assert/strict';
import {preveriKombinatoriko as check} from './jedro-matura-vr-kombinatorika.mjs';
let tests=0, counts={drzi:0,ne_drzi:0,brez_sodbe:0};
function expect(id,args,candidate,want) {
  const got=check(id,args,candidate); assert.equal(got.sodba,want,JSON.stringify([id,args,candidate]));
  tests++; counts[want]++;
}
function pair(id,args,n) { expect(id,args,String(n),'drzi'); expect(id,args,String(BigInt(n)+1n),'ne_drzi'); }
// Independent enumeration: count actual words/injections/subsets, not formulas.
function words(n,k,repeat,used=new Set()) {
  if(k===0) return 1;
  let c=0; for(let i=0;i<n;i++) if(repeat||!used.has(i)) { const next=new Set(used); next.add(i); c+=words(n,k-1,repeat,next); } return c;
}
function subsets(n,k) { let c=0; for(let m=0;m<2**n;m++) if(m.toString(2).replaceAll('0','').length===k) c++; return c; }
function multis(a) { if(a.every(x=>x===0)) return 1; let c=0; for(let i=0;i<a.length;i++) if(a[i]) {const b=[...a]; b[i]--; c+=multis(b);} return c; }
for(let n=0;n<=7;n++) {
  pair('COM-001',[n],words(n,n,false)); pair('COM-004',[n],words(n,n,false));
  for(let k=0;k<=n;k++) {
    pair('COM-006',[n,k],words(n,k,false)); pair('COM-008',[n,k],subsets(n,k));
    pair('COM-009',[n,k],subsets(n,k));
    if(k<n) pair('COM-010',[n,k],subsets(n+1,k+1));
    else { expect('COM-010',[n,k],'1','brez_sodbe'); expect('COM-010',[n,k],'2','brez_sodbe'); }
  }
  for(let k=0;k<=5;k++) {
    if(n>0) pair('COM-007',[n,k],words(n,k,true));
    else { expect('COM-007',[n,k],'0','brez_sodbe'); expect('COM-007',[n,k],'1','brez_sodbe'); }
  }
}
for(let a=0;a<=3;a++) for(let b=0;b<=3;b++) for(let c=0;c<=3;c++) pair('COM-005',[a,b,c],multis([a,b,c]));
pair('COM-005',[],1); pair('COM-001',[30],'265252859812191058636308480000000');
pair('COM-008',[100,50],'100891344545564193334812497256'); pair('COM-007',[2,100],2n**100n);
for(const id of ['COM-001','COM-004','COM-005','COM-006','COM-007','COM-008','COM-009','COM-010']) {
  for(const args of [[-1],[0.5],[257],['2'],[NaN],[Infinity],[,]]) expect(id,args,'1','brez_sodbe');
  for(const c of ['01','-1','1.0','1e2',1,'',' 1','1\n','1'.repeat(1001)]) expect(id,[1,1],c,'brez_sodbe');
}
for(const id of ['COM-006','COM-008','COM-009','COM-010']) expect(id,[2,3],'0','brez_sodbe');
expect('COM-005',[200,100],'1','brez_sodbe'); expect('COM-010',[256,0],'257','brez_sodbe');
expect('COM-001',[],'1','brez_sodbe'); expect('COM-004',[1,1],'1','brez_sodbe'); expect('COM-007',[2],'1','brez_sodbe'); expect('COM-011',[1,1],'1','brez_sodbe');
expect('COM-007',[0,256],'0','brez_sodbe');
expect('COM-010',[255,255],'1','brez_sodbe');
pair('COM-010',[255,0],256); pair('COM-007',[256,0],1);
console.log(JSON.stringify({tests,counts}));
