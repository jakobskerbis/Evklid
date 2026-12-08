// Trusted single-request offline worker. Invoke via the Linux resource supervisor.
import {readFileSync} from 'node:fs';
import {ustvariMatematicnoJedro} from './jedro-matura-vr-enotno-jedro.mjs';
import {ustvariPVSenčniMost} from './jedro-matura-vr-pv-senca.mjs';
const unknown=razlog=>({diagnostika:"brez_sodbe",razlog,dokazi:[]});
function run(){
 const raw=readFileSync(0,'utf8');
 if(raw.length>8192)return unknown("neveljaven_vhod");
 const mode=process.argv[2];
 const registry=readFileSync(new URL('./jedro-matura-vr.json',import.meta.url),'utf8');
 const source=readFileSync(new URL('./Evklid/Jedro/MaturaVR.lean',import.meta.url),'utf8');
 if(mode==="jedro")return ustvariMatematicnoJedro(registry,source).preveri(raw);
 if(mode==="pv")return ustvariPVSenčniMost(registry,source).preveri(JSON.parse(raw));
 return unknown("nepodprt_nacin");
}
let result;
try{result=run();}catch{result=unknown("izoliran_izvajalec_napaka");}
let out=JSON.stringify(result);
if(typeof out!=="string"||Buffer.byteLength(out)>32768)out=JSON.stringify(unknown("prevelik_izid"));
process.stdout.write(out);
