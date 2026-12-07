// Izoliran senčni most do obstoječe PV pogodbe. NI priključen na runtime.
// Zaupanja vreden vir mora posredovati dejansko prikazano celotno trditev.
// Niti ujemanje besedila in zapisa v tem poskusu še ni dokaz vezi s celotnim UI.
import { napakeZapisa, izidTrditve } from '../public/preverjanje/trditev.js';
import { jePotrjeno } from '../public/preverjanje/statusi.js';
import { razcleniObicajniZapis } from './jedro-matura-vr-obicajni-zapis.mjs';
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
export function ustvariPVSenčniMost(registryJson,leanSource){
 const jedro=ustvariMatematicnoJedro(registryJson,leanSource);
 // Sprejme obstoječi PV zapis trditve (ne novo trditev ali dokaz).
 // Brez mutacije, ne kliče CAS/AI, ne piše dnevnika in ne vrača predloga statusa.
 function preveri(t){
  let current=null;
  try{
   if(napakeZapisa(t).length)return unknown("neveljaven_pv_zapis");
   current=izidTrditve(t);
   if(!["racun","vrednost"].includes(t.vrsta)||!Array.isArray(t.predpostavke)||t.predpostavke.length||t.obmocje!==""||t.enote!==""||t.prejsnji!==null)return unknown("nepodprta_vrsta_ali_pogoji",current);
   const visible=parseEquation(t.besedilo),machine=machineEquation(t.zapis);
   if(!visible||!machine)return unknown("nepodprt_prikaz_ali_strojni_zapis",current);
   if(JSON.stringify(visible)!==JSON.stringify(machine))return unknown("razlicen_prikaz_in_zapis",current);
   const result=jedro.preveri(JSON.stringify({verzija:1,vrsta:"racun",vhod:visible}));
   if(result.diagnostika==="brez_sodbe")return unknown("jedro_brez_sodbe",current);
   // Primerjava z obstoječim statusom je le meritev, nikoli nov dokaz.
   // Numericno/delno/nepreverjeno ni enakovredno točni potrditvi/zavrnitvi.
   const old=jePotrjeno(current)?"drzi":current==="napaka"?"ne_drzi":null;
   return {diagnostika:result.diagnostika,obstojeciStatus:current,primerjava:old===null?"ni_primerljivo":old===result.diagnostika?"ujemanje":"neskladje",dokazi:[]};
  }catch{return unknown("neveljaven_ali_nepodprt_vhod",current);}
 }
 return Object.freeze({preveri});
}
