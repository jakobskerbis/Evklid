import assert from 'node:assert/strict';
import {veljavenAnaliticniIzid as valid} from './jedro-matura-vr-analiza-izid.mjs';
import {preveriAnalizo} from './jedro-matura-vr-analiza-adapter.mjs';
const positives=[
 ["polinomski","odvod",{diagnostika:"drzi",obseg:"enakost_odvoda_R",razlikaKoeficientov:["0"],dokazi:[]}],
 ["polinomski","doloceni",{diagnostika:"ne_drzi",obseg:"usmerjeni_doloceni_integral_R",razlikaKoeficientov:["1"],vrednost:"2",dokazi:[]}],
 ["eksponentno_trig","odvod",{diagnostika:"ne_drzi",obseg:"enakost_odvoda_R",razlikaClenov:[{a:"0",b:"0",n:0,u:"1",v:"0"}],dokazi:[]}],
 ["racionalno_log","primitivna",{diagnostika:"drzi",obseg:"posamezna_primitivna_na_odprtem_intervalu",obmocje:{levo:"0",desno:null},popolnostDruzine:"ni_presojana",razlikaStevca:["0"],dokazi:[]}],
 ["verizni","odvod",{diagnostika:"drzi",metoda:"eksaktna_verizna_normalizacija",dokazi:[]}],
 ["verizni","primitivna",{diagnostika:"ne_drzi",metoda:"strog_intervalni_protiprimer",tocka:"0",meji:["1","2"],merilo:"1000000000000000000",dokazi:[]}]
];
let mutations=0;
for(const [name,kind,g] of positives){
 assert.ok(valid(name,kind,g),name);
 for(const [k,v] of Object.entries({holds:true,how:"Lean",complete:true,izid:"formalno",dokaz:"fake",lean_izrek:"fake",statusTrditve:"potrjeno",odobreno_za_runtime:true,unknown:1,diagnostika:"potrjeno",dokazi:[{}]})){
  assert.equal(valid(name,kind,{...g,[k]:v}),false,k);mutations++;
 }
 for(const k of Object.keys(g)){const m={...g};delete m[k];assert.equal(valid(name,kind,m),false,k);mutations++;}
 for(const malformed of [null,[],true,"drzi",{}, {diagnostika:"drzi",dokazi:{}}]){assert.equal(valid(name,kind,malformed),false);mutations++;}
}
const [name,kind,g]=positives.at(-1);
for(const patch of [{meji:["-1","1"]},{meji:["2","1"]},{meji:[1,2]},{merilo:"0"},{tocka:"unknown"},{metoda:"Lean"}]){
 assert.equal(valid(name,kind,{...g,...patch}),false);mutations++;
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
