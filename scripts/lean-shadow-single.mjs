// Offline trusted single-claim subprocess; no network, no runtime hooks.
import {readBounded} from "./lean-shadow-input.mjs";
import {resolve,join} from "node:path";
import {pathToFileURL} from "node:url";
const root=resolve(process.argv[2]);
const chunks=[];let n=0;
for await(const chunk of process.stdin){n+=chunk.length;if(n>16384)throw Error("input limit");chunks.push(chunk);}
const claim=JSON.parse(Buffer.concat(chunks).toString("utf8"));
const {ustvariPVSenčniMost}=await import(pathToFileURL(join(root,"lean/jedro-matura-vr-pv-senca.mjs")).href);
const bridge=ustvariPVSenčniMost(readBounded(join(root,"lean/jedro-matura-vr.json"),16*1024*1024),readBounded(join(root,"lean/Evklid/Jedro/MaturaVR.lean"),16*1024*1024));
const r=bridge.preveri(claim);
if(!["drzi","ne_drzi","brez_sodbe"].includes(r?.diagnostika)||!Array.isArray(r.dokazi)||r.dokazi.length||["holds","how","complete","izid","dokaz"].some(k=>Object.hasOwn(r,k)))throw Error("unsafe result");
console.log(JSON.stringify({verdict:r.diagnostika,peakRssKiB:process.resourceUsage().maxRSS}));
