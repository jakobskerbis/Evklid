// Začasna repozitorija Git (gola »izvor« z vejama main in ziva) za teste projektnega spomina; brez omrežja.
import assert from "node:assert/strict";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { spawn, spawnSync } from "node:child_process";
import { fileURLToPath } from "node:url";
import { razcleni } from "../../scripts/spomin/format.mjs";
import { sestaviAdr } from "../../scripts/spomin/odlocitve.mjs";

export const KOREN = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..");
export const SKRIPT = path.join(KOREN, "scripts/spomin.mjs");
export let tmp, izvor;
export const g = (cwd, ...a) => { const r = spawnSync("git", ["-c", "user.name=T", "-c", "user.email=t@t.invalid", "-c", "commit.gpgsign=false", ...a], { cwd, encoding: "utf8" }); assert.equal(r.status, 0, `git ${a.join(" ")}: ${r.stderr}`); return r.stdout.trim(); };
export const okolje = (koren, dod) => ({ ...process.env, SPOMIN_KOREN: koren, SPOMIN_VEJA: "ziva", SPOMIN_BREZ_OMREZJA: "1", SPOMIN_BREZ_PREGLEDOV: "1", GITHUB_ACTIONS: "", ...dod });
export const sp = (koren, args, dod) => { const r = spawnSync(process.execPath, [SKRIPT, ...args], { encoding: "utf8", env: okolje(koren, dod) }); return { koda: r.status, izpis: r.stdout + r.stderr }; };
export const spHkrati = (koren, args) => new Promise((ok) => { const p = spawn(process.execPath, [SKRIPT, ...args], { env: okolje(koren) }); let i = ""; p.stdout.on("data", (d) => (i += d)); p.stderr.on("data", (d) => (i += d)); p.on("close", (koda) => ok({ koda, izpis: i })); });
export const klon = (ime) => { const d = path.join(tmp, ime); g(tmp, "clone", "-q", "-b", "main", izvor, d); return d; };
export const naZivi = (pot) => { const r = spawnSync("git", ["show", `ziva:${pot}`], { cwd: izvor, encoding: "utf8" }); return r.status === 0 ? r.stdout : null; };
export const ODL = (naslov, dod = []) => ["odlocitev", naslov, "--tema", "Pilot", "--podrocje", "pilot", "--odlocitev", "Tako.", "--razlog", "Zato.", "--vir", "kartica", "--potrdil", "j", "--odobritev", "kartica »Da«", ...dod];
export const NIT = ["--narocilo", "Naredi X", "--zdaj", "Delam", "--naslednji", "Poženi Y"];

export function pripravi() {
  tmp = fs.mkdtempSync(path.join(os.tmpdir(), "spomin-test-"));
  izvor = path.join(tmp, "izvor.git");
  g(tmp, "init", "-q", "--bare", "-b", "main", izvor);
  const s = path.join(tmp, "zacetek");
  fs.mkdirSync(path.join(s, "docs/revizija"), { recursive: true });
  g(s, "init", "-q", "-b", "main");
  fs.writeFileSync(path.join(s, "docs/a.md"), "# A\n");
  g(s, "add", "."); g(s, "commit", "-qm", "main"); g(s, "remote", "add", "origin", izvor); g(s, "push", "-q", "origin", "main");
  g(s, "checkout", "-q", "--orphan", "ziva");
  fs.writeFileSync(path.join(s, "docs/revizija/register.md"), "| AUDIT-001 | P1 | jedro | Napačna sodba | x | V IZVEDBI | a | b | |\n");
  g(s, "add", "."); g(s, "commit", "-qm", "ziva"); g(s, "push", "-q", "origin", "ziva");
}
export const pospravi = () => fs.rmSync(tmp, { recursive: true, force: true });

export const adr = (id, m = {}, r = {}) => { const b = sestaviAdr({ id, naslov: `N ${id}`, vrsta: "kratka", stanje: "VELJAVNO", izvedba: "ZDRUŽENO", tema: "Pilot", podrocje: "p", nastalo: "2026-12-01", velja_od: "2026-12-01", spremenjeno: "2026-12-01T10:00Z", lastnik: "nit", predlagal: "nit", potrdil: "j", odobritev: "kartica", vir: "kartica", ...m }, { "Odločitev": "Tako.", Razlog: "Zato.", ...r }); return { id, pot: `docs/wiki/odlocitve/${id}.md`, besedilo: b, ...razcleni(b) }; };
