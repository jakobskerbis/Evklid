// Pomočnik za scripts/preveri-aplikacijo.cjs.
// Obrazec za prijavo (public/prijave.js) izgine šele, ko jo strežnik sprejme: čakamo na to, ne na stalnih 400 ms
// (CI #1243 in #1722: na počasnem stroju je bil po 400 ms še odprt, prijava pa je uspela).
async function poslano(p, okvir, kaj) {
  await p.locator(okvir).waitFor({ state: "detached", timeout: 8000 }).catch(() => {});
  if (await p.locator(okvir).count()) throw new Error(`${kaj} se ni poslala`);
}

module.exports = { poslano };
