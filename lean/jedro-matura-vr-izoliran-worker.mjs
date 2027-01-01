// Trusted single-request offline worker. Invoke via the Linux resource supervisor.
import {readFileSync} from 'node:fs';
import {createHash} from 'node:crypto';
const rawBytes=readFileSync(0);
const mode=process.argv[2];
const digest=createHash('sha256').update(rawBytes).digest('hex');
import {ustvariMatematicnoJedro} from './jedro-matura-vr-enotno-jedro.mjs';
import {ustvariPVSenčniMost,pripraviPVVhod} from './jedro-matura-vr-pv-senca.mjs';
const unknown=razlog=>({diagnostika:"brez_sodbe",razlog,dokazi:[]});
function run(){
 const raw=rawBytes.toString('utf8');
 if(raw.length>8192)return unknown("neveljaven_vhod");
 if(mode==="pv-vhod")return pripraviPVVhod(JSON.parse(raw));
 const registry=readFileSync(new URL('./jedro-matura-vr.json',import.meta.url),'utf8');
 const source=readFileSync(new URL('./Evklid/Jedro/MaturaVR.lean',import.meta.url),'utf8');
 if(mode==="jedro")return ustvariMatematicnoJedro(registry,source).preveri(raw);
 if(mode==="pv"){
  const p=ustvariPVSenčniMost(registry,source).preveriPodrobno(JSON.parse(raw));
  return p.zahteva?{...p.izhod,zahteva:p.zahteva,jedro:p.jedro}:p.izhod;
 }
 return unknown("nepodprt_nacin");
}
let result;
try{result=run();}catch{result=unknown("izoliran_izvajalec_napaka");}
const wire=izhod=>({nacin:mode,vhod_sha256:digest,izhod});
let out=JSON.stringify(wire(result));
if(typeof out!=="string"||Buffer.byteLength(out)>32768)out=JSON.stringify(wire(unknown("prevelik_izid")));
process.stdout.write(out);
