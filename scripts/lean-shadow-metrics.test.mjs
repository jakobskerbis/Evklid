import assert from "node:assert/strict";
import { test } from "node:test";
import { summarizeShadow, validateMetrics } from "./lean-shadow-metrics.mjs";
const row=(diagnostika,primerjava="ni_primerljivo",truth)=>({result:{diagnostika,primerjava,dokazi:[]},truth});
test("empty batch",()=>assert.equal(summarizeShadow([]).total,0));
test("agreement is not ground truth",()=>assert.equal(summarizeShadow([row("drzi","ujemanje","ne_drzi")]).incorrect,1));
test("abstention is not an error",()=>{const r=summarizeShadow([row("brez_sodbe","ni_primerljivo","drzi")]);assert.equal(r.labelledAbstained,1);assert.equal(r.incorrect,0);assert.equal(r.decided,0);});
test("unlabelled decision is not correct",()=>assert.equal(summarizeShadow([row("drzi")]).correct,0));
test("reject proof promotion",()=>{for(const key of ["holds","how","complete","izid","dokaz"]){const x=row("drzi");x.result[key]=true;assert.equal(summarizeShadow([x]).invalid,1);}});
test("reject nonempty evidence",()=>{const x=row("drzi");x.result.dokazi.push({});assert.equal(summarizeShadow([x]).invalid,1);});
test("reject contradictory abstention",()=>assert.equal(summarizeShadow([row("brez_sodbe","ujemanje")]).invalid,1));
test("reject malformed rows",()=>assert.equal(summarizeShadow([null,{},row("other"),row("drzi","other"),row("drzi","ujemanje",false)]).invalid,5));
test("batch limits",()=>{assert.throws(()=>summarizeShadow(null));assert.throws(()=>summarizeShadow(Array(10001)));});
test("no mutation and aggregate only",()=>{const x=row("drzi","ujemanje","drzi");x.result.besedilo="private";const before=JSON.stringify(x);const r=summarizeShadow([x]);assert.equal(JSON.stringify(x),before);assert.equal(JSON.stringify(r).includes("private"),false);assert.equal(Object.isFrozen(r),true);});

test("labelled and unlabelled partition",()=>{
 const m=summarizeShadow([row("drzi","ujemanje","drzi"),row("ne_drzi","neskladje","drzi"),row("brez_sodbe","ni_primerljivo","drzi"),row("drzi"),row("brez_sodbe"),null]);
 assert.equal(m.labelledTotal,3);assert.equal(m.unlabelledTotal,2);assert.equal(m.unlabelledAbstained,1);assert.equal(m.invalid,1);assert.equal(validateMetrics(m),true);
});
test("reject independent counter corruption",()=>{
 const m=summarizeShadow([row("drzi","ujemanje","drzi"),row("brez_sodbe"),null]);
 for(const k of Object.keys(m))assert.throws(()=>validateMetrics({...m,[k]:m[k]+1}),k);
});
