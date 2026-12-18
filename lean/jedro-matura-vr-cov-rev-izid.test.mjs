import assert from 'node:assert/strict';
import {veljavenAnaliticniIzid as valid} from './jedro-matura-vr-analiza-izid.mjs';
import {preveriVeriznoAnalizo} from './jedro-matura-vr-verizna-analiza.mjs';
import {preveriAnalizo,preveriAnalizoTest} from './jedro-matura-vr-analiza-adapter.mjs';
const qN=v=>({op:"rat",vrednost:String(v)}),qX={op:"var",ime:"x"},qO=(op,...args)=>({op,args});
const chainTrue=JSON.stringify({vrsta:"odvod",izraz:qX,odgovor:qN(1),neznanka:"x",obmocje:"R"});
const chainFalse=JSON.stringify({vrsta:"primitivna",izraz:qN(1),odgovor:qN(0),neznanka:"x",obmocje:"R"});
const positives=[
 ["polinomski","odvod",{diagnostika:"drzi",obseg:"enakost_odvoda_R",razlikaKoeficientov:["0"],dokazi:[]}],
 ["polinomski","doloceni",{diagnostika:"ne_drzi",obseg:"usmerjeni_doloceni_integral_R",razlikaKoeficientov:["1"],vrednost:"2",dokazi:[]}],
 ["eksponentno_trig","odvod",{diagnostika:"ne_drzi",obseg:"enakost_odvoda_R",razlikaClenov:[{a:"0",b:"0",n:0,u:"1",v:"0"}],dokazi:[]}],
 ["racionalno_log","primitivna",{diagnostika:"drzi",obseg:"posamezna_primitivna_na_odprtem_intervalu",obmocje:{levo:"0",desno:null},popolnostDruzine:"ni_presojana",razlikaStevca:["0"],dokazi:[]}],
 ["verizni","odvod",{diagnostika:"drzi",metoda:"eksaktna_verizna_normalizacija",dokazi:[]}],
 ["verizni","primitivna",preveriVeriznoAnalizo(chainFalse)]
];
const integralControl=JSON.stringify({vrsta:"doloceni",izraz:qN(1),odgovor:qN(1),neznanka:"x",obmocje:"R",meji:{spodnja:"0",zgornja:"2"}});
const inputFor=(name,kind,g)=>kind==="doloceni"?integralControl:name==="verizni"?(kind==="odvod"?chainTrue:chainFalse):name==="racionalno_log"?JSON.stringify({obmocje:{levo:"0",desno:null}}):undefined;
const check=(name,kind,g)=>valid(name,kind,g,inputFor(name,kind,g));
let mutations=0;
for(const [name,kind,g] of positives){
 assert.ok(check(name,kind,g),name);
 for(const [k,v] of Object.entries({holds:true,how:"Lean",complete:true,izid:"formalno",dokaz:"fake",lean_izrek:"fake",statusTrditve:"potrjeno",odobreno_za_runtime:true,unknown:1,diagnostika:"potrjeno",dokazi:[{}]})){
  assert.equal(check(name,kind,{...g,[k]:v}),false,k);mutations++;
 }
 for(const k of Object.keys(g)){const m={...g};delete m[k];assert.equal(check(name,kind,m),false,k);mutations++;}
 for(const malformed of [null,[],true,"drzi",{}, {diagnostika:"drzi",dokazi:{}}]){assert.equal(check(name,kind,malformed),false);mutations++;}
}
const [name,kind,g]=positives.at(-1);
for(const patch of [{meji:["-1","1"]},{meji:["2","1"]},{meji:[1,2]},{merilo:"0"},{tocka:"unknown"},{metoda:"Lean"}]){
 assert.equal(check(name,kind,{...g,...patch}),false);mutations++;
}
const N=v=>({op:"rat",vrednost:String(v)}),X={op:"var",ime:"x"},O=(op,...args)=>({op,args});
let development=0;
for(let a=-12;a<=12;a++)for(let b=-3;b<=3;b++)for(const op of ["sin","cos","exp"]){
 if(!a)continue;
 const u=O("add",O("mul",N(a),O("pow",X,N(2))),N(b)),f=O(op,u);
 const d=O("mul",O("mul",N(2*a),X),op==="sin"?O("cos",u):op==="cos"?O("neg",O("sin",u)):f);
 for(const [answer,expected] of [[d,"drzi"],[O("add",d,N(1)),"ne_drzi"]]){
  const input={vrsta:"odvod",izraz:f,odgovor:answer,neznanka:"x",obmocje:"R"};
  const result=preveriAnalizo(JSON.stringify(input));
  assert.equal(result.diagnostika,expected,JSON.stringify({input,result}));
  assert.deepEqual(result.dokazi,[]);development++;
 }
}
console.log(JSON.stringify({kind:"COV-REV-003-development-not-holdout",mutations,development}));

// Contradictory status/evidence, invalid intervals and forged chain witnesses.
let semantic=0;
for(let i=1;i<=80;i++){
 for(const [name,field,extra] of [["polinomski","razlikaKoeficientov",{obseg:"enakost_odvoda_R"}],["racionalno_log","razlikaStevca",{obseg:"enakost_odvoda_na_odprtem_intervalu",obmocje:{levo:"0",desno:null}}],["eksponentno_trig","razlikaClenov",{obseg:"enakost_odvoda_R"}]]){
  const nonzero=name==="eksponentno_trig"?[{a:"0",b:"0",n:0,u:String(i),v:"0"}]:[String(i)+"/3"];
  const zero=name==="eksponentno_trig"?[]:["-0/3","0"];
  for(const [diagnostika,value] of [["drzi",nonzero],["ne_drzi",zero]]){
   assert.equal(check(name,"odvod",{diagnostika,dokazi:[],...extra,[field]:value}),false);semantic++;
  }
 }
 const g={diagnostika:"drzi",dokazi:[],obseg:"enakost_odvoda_na_odprtem_intervalu",obmocje:{levo:String(i),desno:String(i-1)},razlikaStevca:["0"]};
 assert.equal(check("racionalno_log","odvod",g),false);semantic++;
 assert.equal(check("racionalno_log","odvod",{...g,obmocje:{levo:String(i),desno:null}}),false);semantic++;
 assert.equal(valid("verizni","odvod",{diagnostika:"drzi",dokazi:[],metoda:"eksaktna_verizna_normalizacija"},JSON.stringify({vrsta:"odvod",izraz:qX,odgovor:qN(i+1),neznanka:"x",obmocje:"R"})),false);semantic++;
}
const abstain={polinomski:"nepodprt_ali_nedefiniran_izraz",eksponentno_trig:"nepodprt_ali_nedefiniran_izraz",racionalno_log:"nepodprt_ali_nedefiniran_na_obmocju",verizni:"nepodprta_verizna_analiza"};
const faults=[
 ["polinomski",{diagnostika:"drzi",dokazi:[],obseg:"enakost_odvoda_R",razlikaKoeficientov:["1"]}],
 ["eksponentno_trig",{diagnostika:"drzi",dokazi:[],obseg:"enakost_odvoda_R",razlikaClenov:[{a:"0",b:"0",n:0,u:"1",v:"0"}]}],
 ["racionalno_log",{diagnostika:"drzi",dokazi:[],obseg:"enakost_odvoda_na_odprtem_intervalu",obmocje:{levo:null,desno:null},razlikaStevca:["1"]}],
 ["verizni",{diagnostika:"drzi",dokazi:[],metoda:"eksaktna_verizna_normalizacija"}]
];
for(const [name,fault] of faults){
 const engines=Object.fromEntries(Object.entries(abstain).map(([k,razlog])=>[k,()=>({diagnostika:"brez_sodbe",razlog,dokazi:[]})]));
 engines[name]=()=>fault;
 const got=preveriAnalizoTest(JSON.stringify({vrsta:"odvod",izraz:qX,odgovor:qN(0),neznanka:"x",obmocje:"R"}),engines);
 assert.equal(got.diagnostika,"brez_sodbe",name);assert.equal(got.razlog,"neveljaven_izid_motorja",name);semantic++;
}
console.log(JSON.stringify({kind:"COV-REV-003-semantic-regressions",semantic}));

// Correct/false chain claims with genuine and corrupted witnesses, on
// nonlinear nested atoms; independent verifier must bind to actual input.
let chainWitness=0;
for(let a=1;a<=20;a++)for(const op of ["sin","cos","exp"]){
 const u=qO("add",qO("mul",qN(a),qO("pow",qX,qN(2))),qN(1));
 const f=qO(op,u),d=qO("mul",qO("mul",qN(2*a),qX),op==="sin"?qO("cos",u):op==="cos"?qO("neg",qO("sin",u)):f);
 const input=JSON.stringify({vrsta:"odvod",izraz:f,odgovor:qO("add",d,qN(1)),neznanka:"x",obmocje:"R"});
 const g=preveriVeriznoAnalizo(input);
 assert.equal(g.diagnostika,"ne_drzi");assert.equal(valid("verizni","odvod",g,input),true);
 assert.equal(valid("verizni","odvod",{...g,meji:g.meji.map(x=>String(BigInt(x)+1n))},input),false);
 const correct=JSON.stringify({...JSON.parse(input),odgovor:d});
 assert.equal(valid("verizni","odvod",g,correct),false);
 chainWitness+=4;
}
console.log(JSON.stringify({kind:"COV-REV-003-chain-witness-regressions",chainWitness}));

// Complex basis entries must be canonical, unique and conjugate-paired.
let complex=0;
for(let i=1;i<=40;i++){
 const a={a:"0",b:String(i),n:0,u:"1/2",v:"1/3"},b={...a,b:String(-i),v:"-1/3"};
 const g={diagnostika:"ne_drzi",dokazi:[],obseg:"enakost_odvoda_R",razlikaClenov:[a,b]};
 assert.equal(valid("eksponentno_trig","odvod",g),true);complex++;
 for(const terms of [[a],[a,{...b,v:"1/3"}],[a,b,{...a,u:"-1/2",v:"-1/3"}],[{...a,b:"0",u:"0"}],[{...a,a:"0/2"},b]]){
  assert.equal(valid("eksponentno_trig","odvod",{...g,razlikaClenov:terms}),false);complex++;
 }
}
console.log(JSON.stringify({kind:"COV-REV-003-complex-normal-form",complex}));

// Definite integrals: independent elementary oracle for affine integrands.
// Signed limits, equal limits, negative and rational values; corrupt either
// component of the result without changing the original expected verdict.
import {preveriPolinomskoAnalizo} from './jedro-matura-vr-polinomska-analiza.mjs';
let integralRegressions=0;
for(let a=-4;a<=4;a++)for(const [lo,hi] of [[-3,2],[2,-3],[0,0],[-2,-1],[0,1],[1,0]]){
 const numerator=a*(hi*hi-lo*lo)+2*(hi-lo);
 const f=qO("add",qO("mul",qN(a),qX),qN(1));
 for(const offset of [0,2,-3]){
  const ans=qO("div",qN(numerator+offset),qN(2));
  const input=JSON.stringify({vrsta:"doloceni",izraz:f,odgovor:ans,neznanka:"x",obmocje:"R",meji:{spodnja:String(lo),zgornja:String(hi)}});
  const g=preveriPolinomskoAnalizo(input);
  assert.equal(g.diagnostika,offset===0?"drzi":"ne_drzi");integralRegressions++;
  assert.equal(valid("polinomski","doloceni",g,input),true);integralRegressions++;
  const [n,d="1"]=g.vrednost.split("/");
  const corrupt={...g,vrednost:String(BigInt(n)+BigInt(d))+"/"+d};
  assert.equal(valid("polinomski","doloceni",corrupt,input),false);integralRegressions++;
  assert.equal(preveriAnalizoTest(input,{polinomski:()=>corrupt}).diagnostika,"brez_sodbe");integralRegressions++;
  const genuine=preveriAnalizo(input);assert.equal(genuine.diagnostika,g.diagnostika);assert.deepEqual(genuine.razlikaKoeficientov,g.razlikaKoeficientov);integralRegressions++;
 }
}
console.log(JSON.stringify({kind:"COV-REV-004-integral",integralRegressions}));
