// node lean/jedro-matura-vr-pv-senca.test.mjs
import { readFileSync } from 'node:fs';
import { novaTrditev, izidTrditve } from '../public/preverjanje/trditev.js';
import { ustvariPVSenčniMost } from './jedro-matura-vr-pv-senca.mjs';
function testPV(registry,source){
 const most=ustvariPVSenčniMost(registry,source);
 const out={total:0,drzi:0,ne_drzi:0,brez_sodbe:0,ujemanje:0,neskladje:0,ni_primerljivo:0,errors:[],sklopi:{}};
 const evidence=(holds,how="exact")=>({motor:"aritmetika",holds,how,complete:"na"});
 const base={id:"t1",vrsta:"racun",besedilo:"1/2+1/3=5/6",zapis:"vrednost: 1/2+1/3 | 5/6"};
 function freeze(t){if(t&&typeof t==="object"){for(const v of Object.values(t))freeze(v);Object.freeze(t);}return t;}
 function test(name,p,expected,comparison,raw=false,reason=null){
  const t=freeze(raw?p:novaTrditev({...base,...p})),before=JSON.stringify(t);
  const old=raw?null:izidTrditve(t);
  out.total++;out.sklopi[name]=(out.sklopi[name]||0)+1;
  let got;try{got=most.preveri(t);}catch(e){out.errors.push({name,error:String(e)});return;}
  if(Object.hasOwn(out,got.diagnostika))out[got.diagnostika]++;
  if(Object.hasOwn(out,got.primerjava))out[got.primerjava]++;
  if(got.diagnostika!==expected||got.primerjava!==comparison||!Array.isArray(got.dokazi)||got.dokazi.length||["holds","how","complete","izid","dokaz"].some(k=>Object.hasOwn(got,k))||
    before!==JSON.stringify(t)||(!raw&&got.obstojeciStatus!==old)||reason&&got.razlog!==reason)out.errors.push({name,t,expected,comparison,got});
 }
 for(const a of [-2,0,1,3])for(const b of [1,2,3])for(const c of [-1,0,2])for(const d of [1,2,3]){
  const lhs=a+"/"+b+"+"+c+"/"+d,n=a*d+b*c,k=b*d;
  for(const [num,truth] of [[n,true],[n+k,false]]){
   const rhs=num+"/"+k,besedilo=lhs+"="+rhs,zapis="vrednost: "+lhs+" | "+rhs;
   test("pravilnost brez dokaza",{besedilo,zapis},truth?"drzi":"ne_drzi","ni_primerljivo");
   test("obstojeca skladna sodba",{besedilo,zapis,dokazi:[evidence(truth)]},truth?"drzi":"ne_drzi","ujemanje");
   test("obstojeca neskladna sodba",{besedilo,zapis,dokazi:[evidence(!truth)]},truth?"drzi":"ne_drzi","neskladje");
  }
 }
 test("zapisi",{besedilo:"1/2 + 1/3 = 5/6",zapis:"enako: 1/2+1/3 | 5/6"},"drzi","ni_primerljivo");
 test("zapisi",{zapis:"1/2+1/3=5/6"},"drzi","ni_primerljivo");
 test("zapisi",{zapis:"value: 1/2+1/3 | 5/6",vrsta:"vrednost"},"drzi","ni_primerljivo");
 test("zapisi",{zapis:"equal: 1/2+1/3 | 5/6"},"drzi","ni_primerljivo");
 test("zapisi",{besedilo:"1/2+1/3=2/5",zapis:"vrednost: 1/2+1/3 | 2/5",dokazi:[evidence(true)]},"ne_drzi","neskladje");
 test("neprimerljiv status",{dokazi:[{motor:"stevila",holds:true,how:"numeric",complete:"na"}]},"drzi","ni_primerljivo");
 test("neprimerljiv status",{dokazi:[{motor:"aritmetika",holds:true,how:"exact",complete:"unknown"}]},"drzi","ni_primerljivo");
 test("formalni status ostane",{dokaz:{izrek:"primer",sha256:"test"},dokazi:[{motor:"lean",holds:true,how:"formal",complete:"na"}]},"drzi","ujemanje");
 for(const [name,p,reason] of [
  ["razlicen prikaz",{besedilo:"1/2+1/3=2/5"},"razlicen_prikaz_in_zapis"],
  ["razlicen izraz",{besedilo:"1/3+1/2=5/6"},"razlicen_prikaz_in_zapis"],
  ["spremenjen operator",{zapis:"enako: 1/2-1/3 | 5/6"},"razlicen_prikaz_in_zapis"],
  ["domena",{obmocje:"x>0"},"nepodprta_vrsta_ali_pogoji"],
  ["pogoji",{predpostavke:["x>0"]},"nepodprta_vrsta_ali_pogoji"],
  ["enote",{enote:"m"},"nepodprta_vrsta_ali_pogoji"],
  ["prejsnji korak",{prejsnji:"t0"},"nepodprta_vrsta_ali_pogoji"],
  ["tip",{vrsta:"enacba"},"nepodprta_vrsta_ali_pogoji"],
  ["priblizek",{besedilo:"1/2+1/3≈5/6"},"nepodprt_prikaz_ali_strojni_zapis"],
  ["latex",{besedilo:"$1/2+1/3=5/6$"},"nepodprt_prikaz_ali_strojni_zapis"],
  ["proza",{besedilo:"Ni res: 1/2+1/3=5/6"},"nepodprt_prikaz_ali_strojni_zapis"],
  ["vec trditev",{besedilo:"1/2+1/3=5/6\n2+2=5"},"nepodprt_prikaz_ali_strojni_zapis"],
  ["decimalka",{besedilo:"0.5+0.25=0.75",zapis:"vrednost: 0.5+0.25 | 0.75"},"nepodprt_prikaz_ali_strojni_zapis"],
  ["decimalna vejica",{besedilo:"0,5+0,25=0,75",zapis:"vrednost: 0,5+0,25 | 0,75"},"nepodprt_prikaz_ali_strojni_zapis"],
  ["log vrstni red",{besedilo:"log(2,8)=3",zapis:"vrednost: log(2,8) | 3"},"nepodprt_prikaz_ali_strojni_zapis"],
  ["veriga",{besedilo:"1/2+1/3=5/6=5/6"},"nepodprt_prikaz_ali_strojni_zapis"],
  ["dodatni argument",{zapis:"vrednost: 1/2+1/3 | 5/6 | 0"},"nepodprt_prikaz_ali_strojni_zapis"],
  ["zdruzeni tokeni",{besedilo:"1 2/3=4",zapis:"vrednost: 1 2/3 | 4"},"nepodprt_prikaz_ali_strojni_zapis"],
  ["deljenje z nic",{besedilo:"1/0+1/3=0",zapis:"vrednost: 1/0+1/3 | 0"},"jedro_brez_sodbe"]
 ])test(name,p,"brez_sodbe","ni_primerljivo",false,reason);
 test("neveljaven",null,"brez_sodbe","ni_primerljivo",true,"neveljaven_pv_zapis");
 test("neveljaven",{...novaTrditev(base),izid:"dokazano"},"brez_sodbe","ni_primerljivo",true,"neveljaven_pv_zapis");
 return out;
}
const registry=readFileSync(new URL("./jedro-matura-vr.json",import.meta.url),"utf8");
const source=readFileSync(new URL("./Evklid/Jedro/MaturaVR.lean",import.meta.url),"utf8");
const result=testPV(registry,source);
console.log(JSON.stringify(result,null,2));
if(result.errors.length)process.exitCode=1;
