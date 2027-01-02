// Pomočnika za scripts/preveri-aplikacijo.cjs (AUDIT-431): ena neuspela priprava naj bo v dnevniku ena napaka z
// razlogom, ne še 25 napak korakov, ki brez profila sploh ne morejo uspeti.

// Ali je v preizkusni bazi vsaj en profil. Sodi baza in ne izid koraka uvoda: uvod lahko pade tudi po tem, ko je
// profil že narejen (npr. vodič pred prvo nalogo), in takrat naj se vse drugo še vedno preveri.
function profilObstaja(sqlite, dbPath) {
  const db = new sqlite.DatabaseSync(dbPath, { readOnly: true });
  try {
    return !!db.prepare("SELECT 1 FROM students LIMIT 1").get();
  } finally {
    db.close();
  }
}

// Brez prvega profila izpiše »NEIZVEDENO« in vrne false, klicatelj pa odvisnih korakov ne zažene. Izid ostane rdeč:
// če priprava sama ni javila napake, jo dodamo tu, da izpuščeni koraki nikoli niso videti kot uspeh.
function profilAliNeizvedeno(sqlite, dbPath, del, problems) {
  if (profilObstaja(sqlite, dbPath)) return true;
  console.log(`NEIZVEDENO ${del}: prvi profil ni nastal, zato ostali koraki niso bili preverjeni.`);
  if (!problems.length) problems.push({ where: del, what: "prvi profil ni nastal" });
  return false;
}

// Napaka Playwrighta v eni vrstici. Prva vrstica sporočila pove samo »Timeout 5000ms exceeded«; kateri element je
// korak čakal in kaj ga je zadrževalo, piše šele v njegovem dnevniku klicev (Call log).
const ODVEC = /^(waiting |retrying|attempting|scrolling|done scrolling|locator resolved to (?!hidden )|element is visible, enabled and stable)/;
function opisNapake(e, najvec = 400) {
  const [prva, ...vrstice] = String(e?.message ?? e)
    .replace(/\u001b\[[\d;]*m/g, "")
    .split("\n")
    .map((v) => v.trim().replace(/^- /, "").replace(/^\d+ × /, ""));
  const cakal = vrstice.find((v) => /^waiting for (locator|getBy)/.test(v));
  if (!cakal) return prva.slice(0, 200);
  const ovira = vrstice.filter((v) => v && v !== "Call log:" && !ODVEC.test(v)).at(-1);
  return [prva.slice(0, 200).replace(/\.$/, ""), cakal, ovira].filter(Boolean).join("; ").slice(0, najvec);
}

module.exports = { profilAliNeizvedeno, opisNapake };
