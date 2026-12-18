// Offline-only aggregation of existing PV shadow bridge outputs.
// No runtime import, status mutation, claim text logging or proof promotion.
export function summarizeShadow(rows) {
  if (!Array.isArray(rows) || rows.length > 10000) throw new Error("invalid batch");
  const out = { total: 0, decided: 0, abstained: 0, agreement: 0,
    disagreement: 0, incomparable: 0, invalid: 0, correct: 0,
    incorrect: 0, unlabelled: 0, labelledAbstained: 0, labelledTotal: 0, unlabelledTotal: 0, unlabelledAbstained: 0 };
  for (const row of rows) {
    out.total++;
    const r = row?.result;
    const truth = row?.truth;
    if (!r || !["drzi","ne_drzi","brez_sodbe"].includes(r.diagnostika)
      || !["ujemanje","neskladje","ni_primerljivo"].includes(r.primerjava)
      || !Array.isArray(r.dokazi) || r.dokazi.length !== 0
      || ["holds","how","complete","izid","dokaz"].some(k => Object.hasOwn(r,k))
      || (r.diagnostika === "brez_sodbe" && r.primerjava !== "ni_primerljivo")
      || (truth !== undefined && !["drzi","ne_drzi"].includes(truth))) {
      out.invalid++; continue;
    }
    if (truth === undefined) out.unlabelledTotal++;
    else out.labelledTotal++;
    if (r.diagnostika === "brez_sodbe") {
      out.abstained++;
      if (truth !== undefined) out.labelledAbstained++;
      else out.unlabelledAbstained++;
    } else {
      out.decided++;
      if (truth === undefined) out.unlabelled++;
      else if (truth === r.diagnostika) out.correct++;
      else out.incorrect++;
    }
    if (r.primerjava === "ujemanje") out.agreement++;
    else if (r.primerjava === "neskladje") out.disagreement++;
    else out.incomparable++;
  }
  validateMetrics(out);
  return Object.freeze(out);
}

export function validateMetrics(m) {
  const keys=["total","decided","abstained","agreement","disagreement","incomparable","invalid","correct","incorrect","unlabelled","labelledAbstained","labelledTotal","unlabelledTotal","unlabelledAbstained"];
  if(!m || Object.keys(m).length!==keys.length || keys.some(k=>!Number.isSafeInteger(m[k])||m[k]<0||m[k]>10000))throw Error("invalid metrics shape");
  const valid=m.total-m.invalid;
  if(valid!==m.decided+m.abstained || valid!==m.agreement+m.disagreement+m.incomparable ||
     valid!==m.labelledTotal+m.unlabelledTotal || m.decided!==m.correct+m.incorrect+m.unlabelled ||
     m.abstained!==m.labelledAbstained+m.unlabelledAbstained ||
     m.labelledTotal!==m.correct+m.incorrect+m.labelledAbstained ||
     m.unlabelledTotal!==m.unlabelled+m.unlabelledAbstained ||
     m.agreement+m.disagreement>m.decided || m.incomparable<m.abstained)throw Error("inconsistent metrics");
  return true;
}
