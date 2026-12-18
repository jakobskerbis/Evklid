// Distinct algebraic exclusions, not textual encodings; no numerical tolerance.
import assert from 'node:assert/strict';
import {enakiRealniMeji,preveriRacionalneIntervale} from './jedro-matura-vr-kvadratne-neenacbe.mjs';
import {preveriIzvirneIntervale} from './jedro-matura-vr-domena-ast.mjs';
const N=v=>({op:"rat",vrednost:String(v)}),X={op:"var",ime:"x"},O=(op,...args)=>({op,args});
const K=(p,q=0,d=0)=>({p:String(p),q:String(q),d:String(d)});
const I=(levo,desno)=>({levo,desno,zaprtoLevo:false,zaprtoDesno:false});
const complement=points=>[null,...points].map((x,i)=>I(x,points[i]??null));
const req=(t,holes)=>({trditev:t,neznanka:"x",obmocje:"R",intervali:complement(holes)});
const normalized=(holes,proposed)=>({a:"0",b:"0",c:"0",imenovalec:{a:"0",b:"0",c:"1"},izlocitve:holes,relacija:"eq",obmocje:"R",intervali:proposed});
let checks=0;
function expect(fn,input,truth){const got=fn(JSON.stringify(input));assert.equal(got.diagnostika,truth,JSON.stringify({input,got}));checks++;return got;}
for(const n of [2,3,5,7,9,11,13,17,19,23,29,31]){
 const roots=[K(0,-1,n),K(0,1,n)];
 const poly=O("sub",O("pow",X,N(2)),N(n));
 for(const k of [-7,-2,2,3,5,11]){
  const t=O("eq",O("pow",poly,N(0)),O("pow",O("mul",N(k),poly),N(0)));
  const x=req(t,roots),g=expect(preveriIzvirneIntervale,x,"drzi");
  assert.equal(g.izpeljaneIzlocitve.length,2);
  assert.ok(roots.every(r=>g.izpeljaneIzlocitve.some(v=>enakiRealniMeji(r,v))));
  const bad={...x,intervali:[I(null,null)]};
  const b=expect(preveriIzvirneIntervale,bad,"ne_drzi");
  assert.equal(b.nedovoljene.length,2);
 }
 const encodings=Array.from({length:32},(_,i)=>i+1).flatMap(k=>[K(0,"-1/"+k,n*k*k),K(0,"1/"+k,n*k*k)]);
 // Normalize k=1 denominator spelling: both equivalent encodings are valid.
 expect(preveriRacionalneIntervale,normalized(encodings,complement(roots)),"drzi");
 expect(preveriRacionalneIntervale,normalized(encodings,[I(null,null)]),"ne_drzi");
 expect(preveriRacionalneIntervale,normalized([...encodings,roots[0]],complement(roots)),"brez_sodbe");
}
const distinct=Array.from({length:17},(_,i)=>K(i));
expect(preveriRacionalneIntervale,normalized(distinct,[I(null,null)]),"brez_sodbe");
const almost=[K(0,1,2),K(0,1,"2000000000001/1000000000000")];
assert.equal(enakiRealniMeji(...almost),false);checks++;
expect(preveriRacionalneIntervale,normalized(almost,complement(almost)),"drzi");
console.log(JSON.stringify({kind:"COV-REV-010-JS-exact-regressions",checks,errors:[]}));
