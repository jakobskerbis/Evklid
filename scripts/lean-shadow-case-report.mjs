// Synthetic offline reports only; never log live pupil claims or free text.
import assert from "node:assert/strict";
const verdicts=["drzi","ne_drzi"],modes=["symbolic","numeric","sampled","unknown","other"],topics=["enacbe","neenacbe","odvodi","primitive","domena","trigonometrija"];
const bucket=()=>({total:0,shadowCorrect:0,shadowIncorrect:0,shadowAbstained:0,casCorrect:0,casIncorrect:0,casUndecided:0});
function raw(v,t){return v===null?"undecided":v===t?"correct":"incorrect";}
export function makeCase(row,result){
 const casRaw=raw(row.casVerdict,row.truth);
 const shadow=raw(result.diagnostika==="brez_sodbe"?null:result.diagnostika,row.truth);
 return {id:row.claim.id,topic:row.topic,truth:row.truth,casMode:row.casMode,casVerdict:row.casVerdict,casReason:row.casReason,casOp:row.casOp,casInputNormalized:row.casInputNormalized,casRaw,casExact:row.casMode==="symbolic"?casRaw:"excluded",shadowVerdict:result.diagnostika,shadowReason:typeof result.razlog==="string"?result.razlog.slice(0,80):"",shadow,comparison:result.primerjava};
}
export function validateCases(cases,byTopic,byMode,metrics){
 assert.ok(Array.isArray(cases)&&cases.length===84);
 const t=Object.create(null),m=Object.create(null),comparison={agreement:0,disagreement:0,incomparable:0};
 for(const [i,c] of cases.entries()){
  assert.equal(c.id,"advanced-"+(i+1));assert.ok(topics.includes(c.topic)&&modes.includes(c.casMode)&&verdicts.includes(c.truth));
  assert.ok([null,...verdicts].includes(c.casVerdict)&&["brez_sodbe",...verdicts].includes(c.shadowVerdict));
  assert.ok(c.casMode==="unknown"?c.casVerdict===null:c.casVerdict!==null);
  assert.ok(["solve","ineq","diff","int"].includes(c.casOp)&&typeof c.casInputNormalized==="boolean");
  assert.ok(!c.casInputNormalized||c.casOp==="ineq");
  assert.ok(typeof c.casReason==="string"&&c.casReason.length<=200&&typeof c.shadowReason==="string"&&c.shadowReason.length<=80);
  assert.equal(c.casRaw,raw(c.casVerdict,c.truth));assert.equal(c.casExact,c.casMode==="symbolic"?c.casRaw:"excluded");
  assert.equal(c.shadow,raw(c.shadowVerdict==="brez_sodbe"?null:c.shadowVerdict,c.truth));
  const k={ujemanje:"agreement",neskladje:"disagreement",ni_primerljivo:"incomparable"}[c.comparison];
  assert.ok(k&&Object.hasOwn(comparison,k));comparison[k]++;
  for(const b of [t[c.topic]??=bucket(),m[c.casMode]??=bucket()]){
   b.total++;b[c.shadow==="correct"?"shadowCorrect":c.shadow==="incorrect"?"shadowIncorrect":"shadowAbstained"]++;
   b[c.casRaw==="correct"?"casCorrect":c.casRaw==="incorrect"?"casIncorrect":"casUndecided"]++;
  }
 }
 assert.deepEqual({...t},byTopic);assert.deepEqual({...m},byMode);
 for(const k of Object.keys(comparison))assert.equal(comparison[k],metrics[k]);
}
