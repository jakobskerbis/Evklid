// Offline-only aggregation of existing PV shadow bridge outputs.
// No runtime import, status mutation, claim text logging or proof promotion.
export function summarizeShadow(rows) {
  if (!Array.isArray(rows) || rows.length > 10000) throw new Error("invalid batch");
  const out = { total: 0, decided: 0, abstained: 0, agreement: 0,
    disagreement: 0, incomparable: 0, invalid: 0, correct: 0,
    incorrect: 0, unlabelled: 0, labelledAbstained: 0 };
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
    if (r.diagnostika === "brez_sodbe") {
      out.abstained++;
      if (truth !== undefined) out.labelledAbstained++;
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
  return Object.freeze(out);
}
