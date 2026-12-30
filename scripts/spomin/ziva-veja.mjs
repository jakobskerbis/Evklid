// Zapisi na živo vejo (review/chatgpt-audit) brez preklopa veje in brez worktreeja: vsebina gre v začasni indeks, commit in
// navaden (nikoli prisilen) push. Če je medtem pisala druga nit, se sprememba ponovno izračuna na njenem stanju, zato se
// hkratni zapisi ne prepišejo. Deluje tudi v plitvem klonu.
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { spawnSync } from "node:child_process";

export const VEJA = process.env.SPOMIN_VEJA || "review/chatgpt-audit";
export const GLAVNA = process.env.SPOMIN_GLAVNA || "main";
const ODDALJENO = process.env.SPOMIN_ODDALJENO || "origin";

export function git(koren, args, { vhod, env, dovoli = false } = {}) {
  const r = spawnSync("git", ["-c", "core.quotepath=off", ...args], { cwd: koren, input: vhod, encoding: "utf8", maxBuffer: 1 << 28, env: { ...process.env, GIT_TERMINAL_PROMPT: "0", ...env } });
  if (r.status !== 0 && !dovoli) throw new Error(`git ${args[0]}: ${(r.stderr || r.error?.message || "").trim().slice(0, 400)}`);
  return dovoli ? { ok: r.status === 0, izpis: r.stdout ?? "", napaka: (r.stderr || r.error?.message || "").trim() } : r.stdout;
}

export const ref = (veja) => `refs/remotes/${ODDALJENO}/${veja}`;

export function prevzemi(koren, veja) {
  const plitev = git(koren, ["rev-parse", "--is-shallow-repository"], { dovoli: true }).izpis.trim() === "true";
  const znana = git(koren, ["rev-parse", "-q", "--verify", ref(veja)], { dovoli: true }).ok;
  const r = git(koren, ["fetch", "-q", "--no-tags", ...(plitev && !znana ? ["--depth=20"] : []), ODDALJENO, `+refs/heads/${veja}:${ref(veja)}`], { dovoli: true });
  return { ok: r.ok, napaka: r.napaka };
}

export const obstajaRef = (koren, r) => git(koren, ["rev-parse", "-q", "--verify", `${r}^{commit}`], { dovoli: true }).ok;
export function beri(koren, r, pot) {
  const x = git(koren, ["show", `${r}:${pot}`], { dovoli: true });
  return x.ok ? x.izpis : null;
}
export function seznam(koren, r, mapa) {
  const x = git(koren, ["ls-tree", "-r", "--name-only", r, "--", mapa.replace(/\/?$/, "/")], { dovoli: true });
  return x.ok ? x.izpis.split("\n").filter(Boolean) : [];
}
// Vse datoteke mape naenkrat (en klic git namesto enega na datoteko).
export function beriMapo(koren, r, mapa, ujema = /\.md$/) {
  const out = new Map();
  const x = git(koren, ["ls-tree", "-r", r, "--", mapa.replace(/\/?$/, "/")], { dovoli: true });
  if (!x.ok) return out;
  const poti = x.izpis.split("\n").filter(Boolean).map((v) => { const [glava, pot] = v.split("\t"); return [glava.split(" ")[2], pot]; }).filter(([, p]) => ujema.test(p));
  if (!poti.length) return out;
  const r2 = spawnSync("git", ["cat-file", "--batch"], { cwd: koren, input: poti.map(([h]) => h).join("\n") + "\n", maxBuffer: 1 << 28 });
  let i = 0;
  for (const [, pot] of poti) {
    const nl = r2.stdout.indexOf(10, i);
    const n = Number(r2.stdout.subarray(i, nl).toString().split(" ")[2]);
    out.set(pot, r2.stdout.subarray(nl + 1, nl + 1 + n).toString("utf8"));
    i = nl + 1 + n + 1;
  }
  return out;
}

const pocakaj = (ms) => Atomics.wait(new Int32Array(new SharedArrayBuffer(4)), 0, 0, ms);

// izracunaj(ref) vrne { spremembe: Map(pot → besedilo | null = izbriši), rezultat } ali { ponovi: razlog }. Kliče se znova ob
// vsakem poskusu. Če je push uspel, odgovor pa se je izgubil, naslednji poskus prepozna svoj commit in ne zapiše še enkrat.
export function zapisiNaVejo(koren, izracunaj, sporocilo, { veja = VEJA, poskusov = Number(process.env.SPOMIN_POSKUSOV) || 8 } = {}) {
  let zadnja = "", poslan = null;
  const jePoslan = () => poslan && git(koren, ["merge-base", "--is-ancestor", poslan.commit, ref(veja)], { dovoli: true }).ok;
  for (let i = 0; i < poskusov; i++) {
    if (i) pocakaj(Math.min(4000, 150 * 2 ** i) * (0.5 + Math.random()));
    const f = prevzemi(koren, veja);
    if (!f.ok) { zadnja = f.napaka; continue; }
    const konica = git(koren, ["rev-parse", ref(veja)]).trim();
    if (jePoslan()) return { ok: true, ...poslan, potrjeno: true };
    const { spremembe, rezultat, ponovi } = izracunaj(konica);
    if (ponovi) { zadnja = ponovi; continue; }
    const indeks = path.join(os.tmpdir(), `spomin-${process.pid}-${Date.now()}-${i}`);
    const env = { GIT_INDEX_FILE: indeks };
    try {
      git(koren, ["read-tree", konica], { env });
      for (const [pot, vsebina] of spremembe) {
        if (vsebina === null) { git(koren, ["update-index", "--force-remove", "--", pot], { env }); continue; }
        const h = git(koren, ["hash-object", "-w", "--stdin"], { vhod: vsebina }).trim();
        git(koren, ["update-index", "--add", "--cacheinfo", `100644,${h},${pot}`], { env });
      }
      const drevo = git(koren, ["write-tree"], { env }).trim();
      if (drevo === git(koren, ["rev-parse", `${konica}^{tree}`]).trim()) return { ok: true, commit: konica, rezultat, brezSprememb: true };
      const oseba = (k, v) => git(koren, ["config", k], { dovoli: true }).izpis.trim() || v;
      const ime = oseba("user.name", "Claude"), posta = oseba("user.email", "noreply@anthropic.com");
      const commit = git(koren, ["commit-tree", drevo, "-p", konica], { vhod: `${sporocilo(rezultat)} [skip ci]\n`, env: { GIT_AUTHOR_NAME: ime, GIT_AUTHOR_EMAIL: posta, GIT_COMMITTER_NAME: ime, GIT_COMMITTER_EMAIL: posta } }).trim();
      const p = git(koren, ["push", "-q", ODDALJENO, `${commit}:refs/heads/${veja}`], { dovoli: true });
      if (!p.ok) { zadnja = p.napaka; poslan = { commit, rezultat }; continue; }
      // Potrdi pri strežniku, ne samo z izhodno kodo push: ali je commit res del veje.
      // (Push se ne ponovi: ponovitev bi odločitvi dala drugo številko.)
      const potrjeno = [0, 500, 1500].some((ms) => { if (ms) pocakaj(ms); return prevzemi(koren, veja).ok && git(koren, ["merge-base", "--is-ancestor", commit, ref(veja)], { dovoli: true }).ok; });
      return { ok: true, commit, rezultat, potrjeno };
    } finally { fs.rmSync(indeks, { force: true }); fs.rmSync(`${indeks}.lock`, { force: true }); }
  }
  if (poslan && prevzemi(koren, veja).ok && jePoslan()) return { ok: true, ...poslan, potrjeno: true };
  return { ok: false, napaka: zadnja || "neznana napaka" };
}
