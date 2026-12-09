// Delovni tok »Nočna matrika« (.github/workflows/matrika-nocna.yml), posel »zadeva«: ob padcu kateregakoli nočnega
// preizkusa (matrika, klik skozi aplikacijo, lekcije) odpre zadevo, ob ponovnem padcu jo osveži, ob uspehu zapre.
// Brez GitHuba: korak je izluščen iz datoteke in zagnan z bash, ukaz gh nadomesti skripta, ki beleži klice.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { spawnSync } from "node:child_process";

const y = fs.readFileSync(new URL("../../.github/workflows/matrika-nocna.yml", import.meta.url), "utf8");
const posel = y.slice(y.indexOf("\n  zadeva:\n"), y.indexOf("\n  nocni-preveri:\n"));
const MATRIKA = "Nočna matrika urejevalnika ne gre skozi";
const PREVERI = "Nočni preizkus aplikacije ne gre skozi";
const LEKCIJE = "Nočni pregled lekcij ne gre skozi";

test("matrika-nocna.yml: posel zadeva čaka na vse tri nočne preizkuse, teče vedno (samo na main), piše samo zadeve", () => {
  assert.match(posel, /^    needs: \[matrika, nocni-preveri, lekcije\]$/m);
  // Vedno (tudi ob padcu ali preklicu preizkusov), a samo na main: ročni zagon z druge veje zadev main ne spreminja.
  assert.match(posel, /^    if: always\(\) && github\.ref == 'refs\/heads\/main'$/m);
  assert.match(posel, /^    permissions:\n      actions: read\n      issues: write\n    env:/m);
  for (const [ime, vir] of [["IZID_MATRIKA", "matrika"], ["IZID_PREVERI", "nocni-preveri"], ["IZID_LEKCIJE", "lekcije"]])
    assert.ok(posel.includes(`${ime}: \${{ needs.${vir}.result }}`), ime);
  // Vsi trije posli obstajajo pod temi imeni (sicer bi needs kazal v prazno) in nihče drug ne piše zadev.
  for (const ime of ["matrika", "nocni-preveri", "lekcije"]) assert.match(y, new RegExp(`^  ${ime}:$`, "m"));
  assert.equal((y.match(/issues: write/g) || []).length, 1);
  assert.match(y, /^permissions:\n  contents: read\n/m);
  // Vsebina bloka run nima izrazov ${{ }} (vrednosti pridejo skozi env), akcije so pripete na SHA.
  for (const m of y.matchAll(/^(\s+)run: \|\n((?:\1  .*\n|\s*\n)+)/gm)) assert.doesNotMatch(m[2], /\$\{\{/);
  for (const a of y.match(/uses: \S+/g)) assert.match(a, /@[0-9a-f]{40}$/, `${a} ni pripet na SHA`);
});

const skripta = (() => {
  const m = posel.match(/- name: Odpri, osveži ali zapri zadeve\n {8}run: \|\n((?: {10}.*\n|\s*\n)+)/);
  assert.ok(m, "korak Odpri, osveži ali zapri zadeve");
  return m[1].replace(/^ {10}/gm, "");
})();

// Nadomestni gh: vsak klic zapiše v dnevnik (argumenti ločeni z |). »api« vrne imena padlih poslov (GH_PADLI) ali pade
// (GH_API_PADE); »issue list« vrne številko odprte zadeve z naslovom iz okolja NASLOV (GH_ODPRTE: »naslov=št;…«) ali
// pade (GH_LIST_PADE); »issue close/edit/create« pade z GH_PISANJE_PADE.
const GH = `#!/bin/bash
printf '%s|' "$@" >> "$GH_DNEVNIK"; echo >> "$GH_DNEVNIK"
case "$1 $2" in
  "api "*) [ -n "$GH_API_PADE" ] && exit 1; printf '%s' "$GH_PADLI" ;;
  "issue close"|"issue edit"|"issue create") [ -n "$GH_PISANJE_PADE" ] && exit 1 ;;
  "issue list") [ -n "$GH_LIST_PADE" ] && exit 1
    IFS=';' read -ra odprte <<<"$GH_ODPRTE"
    for o in "\${odprte[@]}"; do [ "\${o%%=*}" = "$NASLOV" ] && echo "\${o##*=}"; done ;;
esac
exit 0
`;
function zagon({ matrika = "success", preveri = "success", lekcije = "success", padli = "", odprte = "", apiPade = false, listPade = false, pisanjePade = false } = {}) {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "nocna-yml-"));
  fs.writeFileSync(path.join(dir, "gh"), GH, { mode: 0o755 });
  const dnevnik = path.join(dir, "klici");
  fs.writeFileSync(dnevnik, "");
  const env = {
    PATH: `${dir}:${process.env.PATH}`,
    GH_DNEVNIK: dnevnik,
    GH_PADLI: padli,
    GH_ODPRTE: odprte,
    GH_API_PADE: apiPade ? "1" : "",
    GH_LIST_PADE: listPade ? "1" : "",
    GH_PISANJE_PADE: pisanjePade ? "1" : "",
    GH_REPO: "x/y",
    GITHUB_RUN_ID: "42",
    ZAGON: "https://github.com/x/y/actions/runs/42",
    IZID_MATRIKA: matrika,
    IZID_PREVERI: preveri,
    IZID_LEKCIJE: lekcije,
  };
  // Kot GitHub Actions za »shell: bash«: bash --noprofile --norc -eo pipefail.
  const r = spawnSync("bash", ["--noprofile", "--norc", "-eo", "pipefail", "-c", skripta], { env, encoding: "utf8" });
  const klici = fs.readFileSync(dnevnik, "utf8").trim().split("\n").filter(Boolean).map((v) => v.split("|").slice(0, -1));
  fs.rmSync(dir, { recursive: true, force: true });
  return { status: r.status, stderr: r.stderr, klici, pisanja: klici.filter((k) => k[0] === "issue" && k[1] !== "list") };
}

test("zadeva: vse zeleno in nič odprtega ne piše ničesar; bere imena poslov tega zagona in tri naslove", () => {
  const r = zagon();
  assert.equal(r.status, 0, r.stderr);
  assert.deepEqual(r.pisanja, []);
  assert.equal(r.klici[0][1], "repos/x/y/actions/runs/42/jobs?per_page=100");
  assert.deepEqual(r.klici.filter((k) => k[1] === "list").map((k) => k[5]), [MATRIKA, PREVERI, LEKCIJE].map((n) => `"${n}" in:title`));
});

test("zadeva: padec nočnega klika skozi aplikacijo odpre svojo zadevo z imenom padlega dela (prej samo matrika)", () => {
  const r = zagon({ preveri: "failure", padli: "nocni-preveri (telefon-webkit)\n" });
  assert.equal(r.status, 1);
  assert.deepEqual(r.pisanja, [
    ["issue", "create", "--title", PREVERI, "--body", "Nočni klik skozi aplikacijo (scripts/preveri-aplikacijo.cjs: telefon v WebKitu, angleščina) ni uspel: failure (nocni-preveri (telefon-webkit)). Zadnji zagon in dnevniki (Artifacts): https://github.com/x/y/actions/runs/42"],
  ]);
});

test("zadeva: ponoven padec osveži besedilo odprte zadeve (brez komentarja), uspeh jo zapre", () => {
  const pade = zagon({ preveri: "failure", padli: "nocni-preveri (telefon-webkit)\nnocni-preveri (jezik-en)\n", odprte: `${PREVERI}=77` });
  assert.equal(pade.status, 1);
  assert.equal(pade.pisanja.length, 1);
  assert.deepEqual(pade.pisanja[0].slice(0, 4), ["issue", "edit", "77", "--body"]);
  assert.match(pade.pisanja[0][4], /ni uspel: failure \(nocni-preveri \(telefon-webkit\), nocni-preveri \(jezik-en\)\)\. Zadnji zagon/);
  const zeleno = zagon({ odprte: `${PREVERI}=77;${MATRIKA}=12` });
  assert.equal(zeleno.status, 0, zeleno.stderr);
  assert.deepEqual(zeleno.pisanja, [
    ["issue", "close", "12", "--comment", "Spet zeleno: https://github.com/x/y/actions/runs/42"],
    ["issue", "close", "77", "--comment", "Spet zeleno: https://github.com/x/y/actions/runs/42"],
  ]);
});

test("zadeva: vsaka skupina posebej (matrika in lekcije padeta, klik je zelen in svojo zadevo zapre)", () => {
  const r = zagon({ matrika: "failure", lekcije: "failure", padli: "matrika (webkit)\nmatrika (firefox)\nlekcije\n", odprte: `${PREVERI}=77` });
  assert.equal(r.status, 1);
  assert.deepEqual(r.pisanja.map((k) => k.slice(0, 4)), [
    ["issue", "create", "--title", MATRIKA],
    ["issue", "close", "77", "--comment"],
    ["issue", "create", "--title", LEKCIJE],
  ]);
  assert.match(r.pisanja[0][5], /^Nočna matrika urejevalnika \(test\/kalkulator\/urejevalnik-matrika\.test\.js, MATRIKA_VSE=1\) ni uspela: failure \(matrika \(webkit\), matrika \(firefox\)\)\. /);
  assert.match(r.pisanja[2][5], /^Nočni pregled vseh lekcij \(scripts\/vsebina\/check-lesson\.js -q --strogo\) ni uspel: failure \(lekcije\)\. /);
});

test("zadeva: preklican ali preskočen preizkus ni zelen; brez imen poslov zadeva pove samo izid", () => {
  const r = zagon({ matrika: "cancelled", preveri: "skipped", apiPade: true });
  assert.equal(r.status, 1);
  assert.deepEqual(r.pisanja.map((k) => k[3]), [MATRIKA, PREVERI]);
  assert.match(r.pisanja[0][5], /ni uspela: cancelled\. Zadnji zagon/);
  assert.match(r.pisanja[1][5], /ni uspel: skipped\. Zadnji zagon/);
});

test("zadeva: če seznama zadev ni mogoče prebrati, posel pade in ne odpre podvojene zadeve", () => {
  const r = zagon({ preveri: "failure", listPade: true });
  assert.equal(r.status, 1);
  assert.deepEqual(r.pisanja, []);
  // Tudi ob zelenem izidu: neprebran seznam je napaka, ne tih uspeh.
  assert.equal(zagon({ listPade: true }).status, 1);
});

test("zadeva: posel je rdeč, ko pade katerakoli skupina sama, in ko zadeve ni mogoče zapreti ali zapisati", () => {
  // Vsaka skupina zase (tudi zadnja v vrsti): padec ene same naredi posel rdeč in odpre natanko njeno zadevo.
  for (const [vnos, naslov] of [[{ matrika: "failure" }, MATRIKA], [{ preveri: "failure" }, PREVERI], [{ lekcije: "failure" }, LEKCIJE]]) {
    const r = zagon(vnos);
    assert.equal(r.status, 1, naslov);
    assert.deepEqual(r.pisanja.map((k) => k.slice(0, 4)), [["issue", "create", "--title", naslov]]);
  }
  // Vse zeleno, a odprte zadeve ni mogoče zapreti: napaka, ne tih uspeh (zadeva bi ostala odprta brez sledi).
  for (const odprte of [`${MATRIKA}=12`, `${PREVERI}=77`, `${LEKCIJE}=5`]) assert.equal(zagon({ odprte, pisanjePade: true }).status, 1, odprte);
  // Padec in zadeve ni mogoče odpreti ali osvežiti: posel ostane rdeč, druge skupine se vseeno obdelajo.
  const r = zagon({ matrika: "failure", lekcije: "failure", odprte: `${LEKCIJE}=5`, pisanjePade: true });
  assert.equal(r.status, 1);
  assert.deepEqual(r.pisanja.map((k) => k.slice(0, 3)), [["issue", "create", "--title"], ["issue", "edit", "5"]]);
});

test("zadeva: v besedilo gredo samo posli, katerih ime se začne z imenom skupine", () => {
  const r = zagon({ lekcije: "failure", padli: "matrika (webkit)\nnocni-preveri (lekcije-en)\n" });
  assert.equal(r.pisanja.length, 1);
  assert.match(r.pisanja[0][5], /ni uspel: failure\. Zadnji zagon/);
});
