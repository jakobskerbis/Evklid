import test from "node:test";
import assert from "node:assert/strict";
import {createHash} from "node:crypto";
import {validateHoldout,summarize} from "./lean-shadow-holdout.mjs";
// Synthetic harness tests only. These rows are NOT an independent holdout.
const topics=["enacbe","neenacbe","odvodi","primitive","trigonometrija","domena","ekvivalence","dvoumnost","nepodprto"];
const rows=Array.from({length:126},(_,i)=>({topic:topics[i%9],claim:{id:"holdout-"+(i+1),vrsta:"racun",besedilo:i+"=0",zapis:i+"=0",dokazi:[],dokaz:null,izid:"nepreverjeno"},justification:"Synthetic test of harness only",...(i%3===0?{truth:"drzi"}:i%3===1?{truth:"ne_drzi"}:{expected:"brez_sodbe"})}));
const raw=r=>JSON.stringify(r),hash=s=>createHash("sha256").update(s).digest("hex");
const validate=(r,d=[])=>validateHoldout(raw(r),hash(raw(r)),d);
test("validate quotas and commitment",()=>assert.equal(validate(rows).length,126));
test("reject altered commitment",()=>assert.throws(()=>validateHoldout(raw(rows),"0".repeat(64),[])));
test("reject development duplicate even with different id",()=>assert.throws(()=>validate(rows,[{claim:{...rows[0].claim,id:"dev-1"}}])));
test("reject duplicate in holdout",()=>assert.throws(()=>validate([...rows,{...rows[0],claim:{...rows[0].claim,id:"holdout-999"}}])));
test("reject missing topics",()=>assert.throws(()=>validate(rows.map(r=>({...r,topic:"enacbe"})))));
test("reject label ambiguity",()=>assert.throws(()=>validate(rows.map((r,i)=>i===0?{...r,expected:"brez_sodbe"}:r))));
test("reject existing evidence",()=>assert.throws(()=>validate(rows.map((r,i)=>i===0?{...r,claim:{...r.claim,dokazi:[{}]}}:r))));
test("distinguish safe abstention from coverage",()=>{const r=summarize(rows,()=>({diagnostika:"brez_sodbe",dokazi:[]}));assert.equal(r.total.safeAbstention,42);assert.equal(r.total.abstained,84);assert.equal(r.coverage,0);assert.equal(r.accuracy,null)});
test("count unsafe decisions and errors",()=>{const r=summarize(rows,()=>({diagnostika:"drzi",dokazi:[]}));assert.equal(r.total.unsafeDecision,42);assert.equal(r.total.incorrect,42);assert.equal(r.accuracy,.5)});

test("byte commitment and strict UTF-8",()=>{const good=Buffer.from(raw(rows));assert.equal(validateHoldout(good,hash(good),[]).length,126);const bad=Buffer.concat([good.subarray(0,good.length-1),Buffer.from([255]),good.subarray(good.length-1)]);assert.throws(()=>validateHoldout(bad,hash(bad),[]));});
