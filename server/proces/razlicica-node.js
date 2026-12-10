// Najnižja podprta različica Node (REV-SRV-004). En vir resnice: package.json »engines.node« (»>=X.Y.Z«).
// Strežnik uporablja API-je, ki jih starejši Node nima: DatabaseSync.isTransaction (22.16, server/jedro/transakcija.js),
// DatabaseSync.isOpen (22.15), node:sqlite brez zastavice (22.13). Brez preverjanja bi se strežnik na starejšem Node
// zagnal in padel šele ob prvem sporočilu; zato server/index.js ta modul uvozi prvega in se ob prenizki različici ustavi
// (z jasnim sporočilom od 22.13; starejši Node pade že ob povezovanju modulov na node:sqlite, preveri-node.js).
import fs from "node:fs";

const PKG = new URL("../../package.json", import.meta.url);

/** »>=22.16.0« ali »>=22.16« → [22, 16, 0]; drugačen zapis ni podprt (vrže). */
export function najnizjaIzEngines(engines) {
  const m = /^>=\s*(\d+)(?:\.(\d+))?(?:\.(\d+))?$/.exec(String(engines || "").trim());
  if (!m) throw new Error(`package.json engines.node mora biti oblike ">=X.Y.Z" (je ${JSON.stringify(engines)})`);
  return [Number(m[1]), Number(m[2] || 0), Number(m[3] || 0)];
}

/** true, če je različica (npr. »22.16.0« ali »v22.16.0«) vsaj najnižja. */
export function zadosca(razlicica, najnizja) {
  const r = String(razlicica).replace(/^v/, "").split(".").map((x) => Number.parseInt(x, 10) || 0);
  for (let i = 0; i < 3; i++) if ((r[i] || 0) !== najnizja[i]) return (r[i] || 0) > najnizja[i];
  return true;
}

/** Napaka za izpis ali null. */
export function preveriNode({ razlicica = process.versions.node, engines = JSON.parse(fs.readFileSync(PKG, "utf8")).engines?.node } = {}) {
  const najnizja = najnizjaIzEngines(engines);
  if (zadosca(razlicica, najnizja)) return null;
  return `[evklid] Node.js ${razlicica} je prestar: potreben je ${najnizja.join(".")} ali novejši (package.json engines). Namesti trenutno različico LTS s https://nodejs.org in znova zaženi.`;
}
