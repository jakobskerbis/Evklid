// Izoliran senčni most do obstoječe PV pogodbe. NI priključen na runtime.
// Zaupanja vreden vir mora posredovati dejansko prikazano celotno trditev.
// Niti ujemanje besedila in zapisa v tem poskusu še ni dokaz vezi s celotnim UI.
import { napakeZapisa, izidTrditve } from '../public/preverjanje/trditev.js';
import { jePotrjeno } from '../public/preverjanje/statusi.js';
import { razcleniObicajniZapis } from './jedro-matura-vr-obicajni-zapis.mjs';
import { relacija, zahtevaRelacije, zahtevaKoraka } from './jedro-matura-vr-pv-relacije.mjs';
import { zahtevaAnalize, zahtevaTrig } from './jedro-matura-vr-pv-analiza.mjs';
import { ustvariMatematicnoJedro } from './jedro-matura-vr-enotno-jedro.mjs';

const unknown=(razlog,obstojeciStatus=null)=>({diagnostika:"brez_sodbe",razlog,obstojeciStatus,primerjava:"ni_primerljivo",dokazi:[]});
// Prvi presek obeh jezikov je namenoma ozek: cela števila, operatorji in
// oklepaji. Brez decimalne/tisočiške dvoumnosti, log(a,b) (različen vrstni
// red argumentov), LaTeX, implicitnega množenja, približkov ali besedila.
const ascii=/^[0-9()+*/^=\- \t]+$/;
function parseEquation(s){
 if(typeof s!=="string"||s.length>1024||!ascii.test(s)||s.split("=").length!==2)return null;
 return razcleniObicajniZapis(s);
}
function machineEquation(s){
 if(typeof s!=="string"||s.length>1024)return null;
 if(ascii.test(s))return parseEquation(s);
 const m=/^(?:vrednost|value|racun|enako|equal):[ \t]*([^|]+)\|([^|]+)$/.exec(s);
 if(!m||!ascii.test(m[1])||!ascii.test(m[2])||m[1].includes("=")||m[2].includes("="))return null;
 return parseEquation(m[1]+"="+m[2]);
}
// Identity is an explicit universal assertion on R, not an ordinary equation.
function identityRequest(t){
 if(typeof t.besedilo!=="string"||typeof t.zapis!=="string"||t.besedilo.length>2048||t.zapis.length>2048||/[\r\n]/.test(t.besedilo+t.zapis))return null;
 const v=/^([^;]+);[ \t]*([a-z]) in R$/.exec(t.besedilo);
 const m=/^identiteta:[ \t]*([^|]+)\|[ \t]*([a-z])[ \t]*\|[ \t]*R[ \t]*$/.exec(t.zapis);
 if(!v||!m||v[2]!==m[2])return null;
 const a=relacija(v[1],v[2],true),b=relacija(m[1],m[2],true);
 if(a?.op!=="eq"||JSON.stringify(a)!==JSON.stringify(b))return null;
 return {verzija:1,vrsta:"identiteta",vhod:{izraz:a.args[0],odgovor:a.args[1],neznanka:v[2],obmocje:"R"}};
}
// Validate the full offline PV record before using its historical status.
// Status is derived by the existing trusted status implementation; the caller
// must supply an authentic historical record. This does not authenticate proofs.
const exactKeys=(o,required,optional=[])=>o!==null&&typeof o==="object"&&!Array.isArray(o)&&required.every(k=>Object.hasOwn(o,k))&&Object.keys(o).every(k=>required.includes(k)||optional.includes(k));
export function pripraviPVVhod(t){
 let current=null;
 try{
  if(!exactKeys(t,["id","besedilo","zapis","vrsta","predpostavke","obmocje","enote","prejsnji","pravilo","dokazi","dokaz"],["izid"])||
   !["id","besedilo","zapis","vrsta","obmocje","enote","pravilo"].every(k=>typeof t[k]==="string")||
   !Array.isArray(t.predpostavke)||!t.predpostavke.every(x=>typeof x==="string")||
   !(t.prejsnji===null||typeof t.prejsnji==="string")||!Array.isArray(t.dokazi)||t.dokazi.length>64||
   !t.dokazi.every(d=>exactKeys(d,["motor","holds","how","complete"],["ms","razlicica","opomba"])&&typeof d.motor==="string"&&[true,false,null].includes(d.holds)&&["formal","exact","numeric"].includes(d.how)&&["formal","exact","numeric","na","unknown",false].includes(d.complete)&&(!Object.hasOwn(d,"ms")||typeof d.ms==="number"&&Number.isFinite(d.ms)&&d.ms>=0)&&["razlicica","opomba"].every(k=>!Object.hasOwn(d,k)||typeof d[k]==="string"))||
   !(t.dokaz===null||exactKeys(t.dokaz,["izrek","sha256"])&&typeof t.dokaz.izrek==="string"&&typeof t.dokaz.sha256==="string")||
   napakeZapisa(t).length)return {napaka:unknown("neveljaven_pv_zapis")};
  current=izidTrditve(t);
   if(!Array.isArray(t.predpostavke)||t.predpostavke.length||t.obmocje!==""||t.enote!==""||t.prejsnji!==null)return {napaka:unknown("nepodprta_vrsta_ali_pogoji",current)};
   let request;
   if(["racun","vrednost"].includes(t.vrsta)){
    const visible=parseEquation(t.besedilo),machine=machineEquation(t.zapis);
    if(!visible||!machine)return {napaka:unknown("nepodprt_prikaz_ali_strojni_zapis",current)};
    if(JSON.stringify(visible)!==JSON.stringify(machine))return {napaka:unknown("razlicen_prikaz_in_zapis",current)};
    request={verzija:1,vrsta:"racun",vhod:visible};
   }else if(t.vrsta==="identiteta"){
    request=identityRequest(t);if(!request)return {napaka:unknown("neujemanje_ali_nepodprta_identiteta",current)};
   }else if(["enacba","neenacba","korak"].includes(t.vrsta)&&t.besedilo.includes(";")){
    request=t.vrsta==="korak"?zahtevaKoraka(t):zahtevaRelacije(t)??zahtevaTrig(t);
    if(!request)return {napaka:unknown("neujemanje_ali_nepodprta_relacija",current)};
   }else if(["odvod","integral"].includes(t.vrsta)){
    request=zahtevaAnalize(t);
    if(!request)return {napaka:unknown("neujemanje_ali_nepodprta_analiza",current)};
   }else return {napaka:unknown("nepodprta_vrsta_ali_pogoji",current)};

   return {obstojeciStatus:current,zahteva:request};
 }catch{return {napaka:unknown("neveljaven_ali_nepodprt_vhod",current)};}
}
export function ustvariPVSenčniMost(registryJson,leanSource){
 const jedro=ustvariMatematicnoJedro(registryJson,leanSource);
 function preveriPodrobno(t){
  const prepared=pripraviPVVhod(t);
  if(prepared.napaka)return {izhod:prepared.napaka};
  const {obstojeciStatus:current,zahteva:request}=prepared;
  const result=jedro.preveri(JSON.stringify(request));
  if(result.diagnostika==="brez_sodbe")return {izhod:unknown("jedro_brez_sodbe",current)};
  const old=t.vrsta==="korak"||request.vrsta==="analiza"&&request.vhod.vrsta==="druzina"?null:jePotrjeno(current)?"drzi":current==="napaka"?"ne_drzi":null;
  return {izhod:{diagnostika:result.diagnostika,obstojeciStatus:current,primerjava:old===null?"ni_primerljivo":old===result.diagnostika?"ujemanje":"neskladje",dokazi:[]},zahteva:request,jedro:result};
 }
 return Object.freeze({preveri:t=>preveriPodrobno(t).izhod,preveriPodrobno});
}
