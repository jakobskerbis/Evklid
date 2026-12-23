// Delovni tok »lean« (.github/workflows/lean.yml): vzporedni posli »deli« samo prihranijo čas, sodbo pa da posel »lean«,
// ki preveri celoto z vsemi varovali (docs/lean.md). Če kdo iz njega odstrani varovalo ali datoteke razdeli narobe, ta test pade.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import { execFileSync } from "node:child_process";

const KOREN = new URL("../../", import.meta.url);
const y = fs.readFileSync(new URL(".github/workflows/lean.yml", KOREN), "utf8");
const deli = y.slice(y.indexOf("\n  deli:\n"), y.indexOf("\n  lean:\n"));
const lean = y.slice(y.indexOf("\n  lean:\n"));

test("lean.yml: posel »lean« preveri celoto in ohrani vsa varovala, tudi če kak del pade", () => {
  assert.ok(deli.length > 100 && lean.length > 100, "posla »deli« in »lean« obstajata, »deli« je prvi");
  assert.match(lean, /^\s+needs: deli$/m);
  assert.match(lean, /^\s+if: \$\{\{ !cancelled\(\) \}\}$/m, "ob padlem delu teče vseeno in celoto preveri sam");
  assert.match(lean, /^\s+run: lake build --wfail$/m, "brez seznama modulov = celota");
  assert.match(lean, /^\s+run: node \.\.\/scripts\/lean-aksiomi\.mjs$/m);
  assert.match(lean, /grep -rnE "\\b\(axiom\|native_decide\|sorry\|admit\|skipKernelTC\|ofReduceBool\|implemented_by\|extern\)\\b"/);
  assert.match(lean, /ni uvožen v lean\/Evklid\.lean/);
  assert.doesNotMatch(y, /continue-on-error/);
  assert.equal((lean.match(/^\s+(- )?if:/gm) || []).length, 1, "noben korak posla »lean« ni pogojen");
  assert.equal((lean.match(/::error::[^\n]*; exit 1; /g) || []).length, 3, "prepovedana beseda, neberljiva mapa in neuvožena datoteka ustavijo posel");
  assert.ok(lean.indexOf("Razpakiraj prevedene dele") < lean.indexOf("lake build --wfail"), "deli se razpakirajo pred preverjanjem");
});

test("lean.yml: deli skupaj zajamejo vsako datoteko natanko enkrat (razen Evklid/Jedro)", () => {
  const n = JSON.parse(deli.match(/^\s+del: (\[[\d, ]+\])$/m)[1]);
  assert.deepEqual(n, n.map((_, i) => i + 1));
  const ukaz = deli.match(/moduli=\$\((.+)\)$/m)[1];
  assert.match(ukaz, new RegExp(`NR % ${n.length} == d % ${n.length}'`), "delitelj je enak številu delov");
  const cwd = new URL("lean/", KOREN);
  const vsi = n.flatMap((d) => execFileSync("bash", ["-c", ukaz], { cwd, encoding: "utf8", env: { ...process.env, DEL: String(d) } }).split("\n").filter(Boolean));
  const datoteke = fs.readdirSync(new URL("Evklid/", cwd), { recursive: true })
    .filter((f) => f.endsWith(".lean") && !f.startsWith("Jedro/")).map((f) => `Evklid.${f.slice(0, -5).replaceAll("/", ".")}`);
  assert.ok(datoteke.length > 100);
  assert.deepEqual(vsi.sort(), datoteke.sort());
});
