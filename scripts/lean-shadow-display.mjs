// Offline provenance prototype. The trusted renderer adapter must supply
// the whole, final displayed response and independently classified complete blocks.
// Never construct this snapshot from model-generated claim metadata.
import {createHash} from "node:crypto";
const sha=s=>createHash("sha256").update(s,"utf8").digest("hex");
const unknown=razlog=>({diagnostika:"brez_sodbe",razlog,primerjava:"ni_primerljivo",obstojeciStatus:null,dokazi:[]});
export function createDisplayGate(snapshot,bridge){
 if(!snapshot||typeof snapshot.text!=="string"||snapshot.text.length>65536||!Array.isArray(snapshot.blocks)||snapshot.blocks.length>128||typeof bridge?.preveri!=="function")throw Error("invalid snapshot");
 const text=snapshot.text, revision=sha(text);
 const blocks=new Map();let previous=0;
 for(const b of snapshot.blocks){
  if(!b||typeof b.id!=="string"||!b.id||blocks.has(b.id)||!Number.isSafeInteger(b.start)||!Number.isSafeInteger(b.end)||b.start<previous||b.end<=b.start||b.end>text.length||typeof b.standalone!=="boolean")throw Error("invalid block");
  blocks.set(b.id,Object.freeze({start:b.start,end:b.end,standalone:b.standalone}));previous=b.end;
 }
 return Object.freeze({revision,preveri(t,ref){
  try{
   if(!ref||ref.revision!==revision||typeof ref.id!=="string"||t?.id!==ref.id)return unknown("neujemanje_izvora");
   const b=blocks.get(ref.id);
   if(!b||!b.standalone||ref.start!==b.start||ref.end!==b.end)return unknown("nepopoln_kontekst");
   const displayed=text.slice(b.start,b.end);
   if(displayed!==t.besedilo||displayed.length>1024||sha(displayed)!==ref.textSha)return unknown("neujemanje_prikaza");
   if(!Array.isArray(t.predpostavke)||t.predpostavke.length||t.obmocje!==""||t.enote!==""||t.prejsnji!==null||t.pravilo!=="")return unknown("nepodprti_pogoji");
   const r=bridge.preveri({...t,besedilo:displayed});
   if(!r||!["drzi","ne_drzi","brez_sodbe"].includes(r.diagnostika)||!["ujemanje","neskladje","ni_primerljivo"].includes(r.primerjava)||!Array.isArray(r.dokazi)||r.dokazi.length||["holds","how","complete","izid","dokaz"].some(k=>Object.hasOwn(r,k)))return unknown("neveljaven_izhod");
   return {diagnostika:r.diagnostika,primerjava:r.primerjava,obstojeciStatus:r.obstojeciStatus??null,dokazi:[],...(typeof r.razlog==="string"?{razlog:r.razlog}:{})};
  }catch{return unknown("neveljaven_vhod");}
 }});
}
export const displayTextSha=sha;
