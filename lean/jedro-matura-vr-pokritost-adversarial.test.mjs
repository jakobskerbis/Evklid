// Deterministic adversarial DEVELOPMENT tests. Not a blinded holdout.
// Independent analytic labels: products of known real factors and positive
// factors; the chain rule with an explicit additive perturbation of +/- 1.
import assert from 'node:assert/strict';
import {preveriPolinomskeResitve} from './jedro-matura-vr-polinomska-analiza.mjs';
import {preveriVeriznoAnalizo} from './jedro-matura-vr-verizna-analiza.mjs';
const N=v=>({op:"rat",vrednost:String(v)}),X={op:"var",ime:"x"},O=(op,...args)=>({op,args});
const k=p=>({p:String(p),q:"0",d:"0"}),point=p=>({levo:k(p),desno:k(p),zaprtoLevo:true,zaprtoDesno:true});
const mul=(a,b)=>O("mul",a,b),add=(a,b)=>O("add",a,b),pow=(a,b)=>O("pow",a,N(b));
const counts={polynomial:0,chain:0,guards:0};
function check(fn,input,truth,kind){
 const before=JSON.stringify(input),got=fn(before);
 assert.equal(got.diagnostika,truth,JSON.stringify({input,got,truth}));
 assert.deepEqual(got.dokazi,[]);
 assert.ok(!["holds","how","complete","izid","dokaz"].some(k=>Object.hasOwn(got,k)));
 assert.equal(JSON.stringify(input),before);
 counts[kind]++;
 return got;
}
function roots(expr,values,truth,kind="polynomial"){
 return check(preveriPolinomskeResitve,{trditev:O("eq",expr,N(0)),neznanka:"x",obmocje:"R",intervali:values.map(point)},truth,kind);
}
// (x-a)^m (x-b)^n (x^2+1) has exactly the two distinct real
// roots a,b, independent of multiplicities (even and odd).
for(let a=-3;a<=2;a++)for(let b=a+1;b<=3;b++)for(const [m,n] of [[1,1],[2,3],[4,2]]){
 const f=mul(mul(pow(O("sub",X,N(a)),m),pow(O("sub",X,N(b)),n)),add(pow(X,2),N(1)));
 for(const [values,truth] of [[[a,b],"drzi"],[[b,a,a],"drzi"],[[a],"ne_drzi"],[[a,b,b+1],"ne_drzi"],[[],"ne_drzi"]]){
  const r=roots(f,values,truth);
  assert.equal(r.steviloRazlicnihRealnihNicel,2);
 }
}
for(const m of [2,3,4,5,6]){
 const f=pow(add(pow(X,2),N(1)),m);
 assert.equal(roots(f,[],"drzi").steviloRazlicnihRealnihNicel,0);
 roots(f,[0],"ne_drzi");
}
roots(mul(O("sub",pow(X,2),N(2)),O("sub",X,N(1))),[1],"ne_drzi");
for(const f of [pow(X,17),O("div",pow(X,3),X),add(pow(X,3),mul(N(0),O("div",N(1),X))),add(pow(X,3),pow(X,0))])roots(f,[],"brez_sodbe","guards");
// Degree 32 Taylor remainder bound used by the chain checker, in exact
// integer arithmetic: 100*4^33/33! < 10^-12 (and e^4<3^4<100).
let fact=1n;for(let i=1n;i<=33n;i++)fact*=i;
assert.ok(100n*4n**33n*10n**12n<fact);
function analysis(kind,f,g,truth,category="chain"){
 return check(preveriVeriznoAnalizo,{vrsta:kind,izraz:f,odgovor:g,neznanka:"x",obmocje:"R"},truth,category);
}
function minusOne(got){
 assert.equal(got.metoda,"strog_intervalni_protiprimer");
 const [lo,hi]=got.meji.map(BigInt),s=BigInt(got.merilo);
 assert.ok(lo<=-s&&hi>=-s&&hi<0n);
}
function plusOne(got){
 assert.equal(got.metoda,"strog_intervalni_protiprimer");
 const [lo,hi]=got.meji.map(BigInt),s=BigInt(got.merilo);
 assert.ok(lo<=s&&hi>=s&&lo>0n);
}
for(const a of [-2,-1,1,2])for(const b of [-1,0,1])for(const op of ["sin","cos","exp"]){
 const u=add(mul(N(a),pow(X,2)),N(b)),f=O(op,u),du=mul(N(2*a),X);
 const outer=op==="sin"?O("cos",u):op==="cos"?O("neg",O("sin",u)):f;
 const d=mul(du,outer);
 analysis("odvod",f,d,"drzi");
 minusOne(analysis("odvod",f,add(d,N(1)),"ne_drzi"));
 analysis("primitivna",d,f,"drzi");
 plusOne(analysis("primitivna",add(d,N(1)),f,"ne_drzi"));
}
for(const f of [O("sin",O("div",N(1),X)),O("exp",O("ln",X)),O("cos",O("sqrt",X)),O("sin",mul(N(0),O("div",N(1),X))),O("exp",pow(X,0)),O("exp",pow(X,17))])analysis("odvod",f,N(0),"brez_sodbe","guards");
console.log(JSON.stringify({kind:"coverage-adversarial-development",counts,total:Object.values(counts).reduce((a,b)=>a+b,0),errors:[]}));
