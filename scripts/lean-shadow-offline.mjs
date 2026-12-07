// Offline runner. Explicit checkout of reviewed core required.
// Usage: node scripts/lean-shadow-offline.mjs /path/to/core-checkout fixture.json
// Fixture: array of {claim: existing PV claim, truth?: "drzi"|"ne_drzi"}.
import { readFileSync, statSync } from "node:fs";
import { resolve, join } from "node:path";
import { pathToFileURL } from "node:url";
import { summarizeShadow } from "./lean-shadow-metrics.mjs";
const [rootArg, fixture] = process.argv.slice(2);
if (!rootArg || !fixture || process.argv.length !== 4) throw Error("explicit checkout and fixture required");
const root = resolve(rootArg);
function readBounded(path, max) {
  if (!statSync(path).isFile() || statSync(path).size > max) throw Error("invalid file size");
  const data = readFileSync(path);
  if (data.length > max) throw Error("file too large");
  return data.toString("utf8");
}
const rows = JSON.parse(readBounded(fixture, 4 * 1024 * 1024));
if (!Array.isArray(rows) || rows.length > 10000) throw Error("invalid batch");
const { ustvariPVSenčniMost } = await import(pathToFileURL(join(root,"lean/jedro-matura-vr-pv-senca.mjs")).href);
const bridge = ustvariPVSenčniMost(
  readBounded(join(root,"lean/jedro-matura-vr.json"), 16 * 1024 * 1024),
  readBounded(join(root,"lean/Evklid/Jedro/MaturaVR.lean"), 16 * 1024 * 1024)
);
const reasons = new Map();
const metrics = summarizeShadow(rows.map(row => {
  if (!row || typeof row.claim !== "object" || row.claim === null) return null;
  const result = bridge.preveri(row.claim);
  if (result.diagnostika === 'brez_sodbe') {
    const reason = typeof result.razlog === 'string' && /^[a-z_]{1,80}$/.test(result.razlog) ? result.razlog : 'unknown';
    reasons.set(reason, (reasons.get(reason) ?? 0) + 1);
  }
  return {result, truth: row.truth};
}));
console.error(JSON.stringify({abstentionReasons:Object.fromEntries(reasons)}));
console.log(JSON.stringify(metrics,null,2));
if (metrics.invalid || metrics.incorrect || metrics.disagreement) process.exitCode = 1;
