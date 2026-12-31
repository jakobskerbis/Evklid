// Pomočnik za scripts/preveri-aplikacijo.cjs.
// Obrazec za prijavo (public/prijave.js) izgine šele, ko jo strežnik sprejme: čakamo na to, ne na stalnih 400 ms
// (CI #1243 in #1722: na počasnem stroju je bil po 400 ms še odprt, prijava pa je uspela).
async function poslano(p, okvir, kaj) {
  await p.locator(okvir).waitFor({ state: "detached", timeout: 8000 }).catch(() => {});
  if (await p.locator(okvir).count()) throw new Error(`${kaj} se ni poslala`);
}

// »Hvala« po prijavi (3,5 s, app.js toast) naj ne bo na posnetku naslednjega obrazca: aplikacija ga po premiku vsebine
// prestavi v okoli 200 ms (okna.js placeToast), pregled pa lahko izmeri prekrivanje prej.
const obvestiloIzgine = (p) =>
  p
    .waitForFunction(() => {
      const t = document.querySelector("#toast");
      return !t || t.hidden || !t.getClientRects().length;
    }, null, { timeout: 6000 })
    .catch(() => {});

module.exports = { poslano, obvestiloIzgine };
