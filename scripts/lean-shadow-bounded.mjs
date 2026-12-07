// Offline launcher for a trusted, clean, explicitly pinned core checkout.
// Node heap limit is NOT an OS-level RSS limit.
import { spawnSync } from "node:child_process";
import { resolve } from "node:path";
import { fileURLToPath } from "node:url";
const [rootArg, sha, fixture] = process.argv.slice(2);
if (process.argv.length !== 5 || !rootArg || !/^[a-f0-9]{40}$/.test(sha) || !fixture) throw Error("checkout, full SHA and fixture required");
const root = resolve(rootArg);
function git(args) {
  const r = spawnSync("git", ["-C",root,...args], {encoding:"utf8",timeout:5000,maxBuffer:1024*1024});
  if (r.error || r.status !== 0) throw Error("checkout verification failed");
  return r.stdout.trim();
}
if (git(["rev-parse","HEAD"]) !== sha || git(["status","--porcelain","--untracked-files=all"]) !== "") throw Error("checkout must match SHA and be clean");
const runner = fileURLToPath(new URL("./lean-shadow-offline.mjs",import.meta.url));
const result = spawnSync(process.execPath, ["--max-old-space-size=256",runner,root,resolve(fixture)], {
  encoding:"utf8",timeout:30000,killSignal:"SIGKILL",maxBuffer:65536,
  env:{PATH:process.env.PATH ?? "",LANG:"C"}
});
if (result.error || result.signal || ![0,1].includes(result.status)) throw Error("offline worker failed or exceeded budget");
let metrics;
try { metrics=JSON.parse(result.stdout); } catch { throw Error("invalid worker output"); }
const keys=["total","decided","abstained","agreement","disagreement","incomparable","invalid","correct","incorrect","unlabelled","labelledAbstained"];
if (!metrics || Object.keys(metrics).length !== keys.length || keys.some(k=>!Number.isSafeInteger(metrics[k])||metrics[k]<0||metrics[k]>10000)) throw Error("invalid metrics");
let reasons, advancedDiagnostics;
try { ({abstentionReasons:reasons,advancedDiagnostics}=JSON.parse(result.stderr)); } catch { throw Error("invalid worker diagnostics"); }
if (!reasons || typeof reasons !== "object" || Array.isArray(reasons) || Object.entries(reasons).some(([k,v])=>!/^[a-z_]{1,80}$/.test(k)||!Number.isSafeInteger(v)||v<0||v>10000) || Object.values(reasons).reduce((a,b)=>a+b,0)!==metrics.abstained) throw Error("invalid abstention counters");
if(advancedDiagnostics!==undefined){
  const fields=["total","shadowCorrect","shadowIncorrect","shadowAbstained","casCorrect","casIncorrect","casUndecided"];
  function validateBuckets(buckets,allowed){
    if(!buckets||typeof buckets!=="object"||Array.isArray(buckets))throw Error("invalid diagnostic buckets");
    const sums=Object.fromEntries(fields.map(k=>[k,0]));
    for(const [key,b] of Object.entries(buckets)){
      if(!allowed.includes(key)||!b||Object.keys(b).length!==fields.length||fields.some(k=>!Number.isSafeInteger(b[k])||b[k]<0||b[k]>84)||b.total!==b.shadowCorrect+b.shadowIncorrect+b.shadowAbstained||b.total!==b.casCorrect+b.casIncorrect+b.casUndecided)throw Error("invalid diagnostic bucket");
      for(const k of fields)sums[k]+=b[k];
    }
    if(sums.total!==84||sums.shadowCorrect!==metrics.correct||sums.shadowIncorrect!==metrics.incorrect||sums.shadowAbstained!==metrics.abstained)throw Error("diagnostic totals disagree");
    return sums;
  }
  if(metrics.total!==84||!advancedDiagnostics||Object.keys(advancedDiagnostics).length!==3)throw Error("invalid advanced diagnostics");
  const a=validateBuckets(advancedDiagnostics.byTopic,["enacbe","neenacbe","odvodi","primitive","domena","trigonometrija"]);
  const b=validateBuckets(advancedDiagnostics.byCasMode,["symbolic","numeric","sampled","unknown","other"]);
  if(fields.some(k=>a[k]!==b[k]))throw Error("inconsistent diagnostic totals");
  const ids=advancedDiagnostics.abstainedCaseIds;
  if(!Array.isArray(ids)||ids.length!==metrics.abstained||new Set(ids).size!==ids.length||ids.some(x=>typeof x!=="string"||!/^advanced-(?:[1-9]|[1-7][0-9]|8[0-4])$/.test(x)))throw Error("invalid synthetic case ids");
}
console.log(JSON.stringify({coreSha:sha,metrics,abstentionReasons:reasons,...(advancedDiagnostics===undefined?{}:{advancedDiagnostics})},null,2));
process.exitCode=result.status;
