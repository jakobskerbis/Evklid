// Lažna ura za podproces (node --import test/pomocniki/lazna-ura-pomoc.mjs): Date se začne ob EVKLID_LAZNA_URA (ISO) in teče naprej,
// da test ne pade samo ob določeni uri dneva (AUDIT-152). Brez spremenljivke ne naredi nič.
const zacetek = Date.parse(process.env.EVKLID_LAZNA_URA || "");
if (Number.isFinite(zacetek)) {
  const Prava = Date;
  const odmik = zacetek - Prava.now();
  globalThis.Date = class extends Prava {
    constructor(...a) {
      if (a.length) super(...a);
      else super(Prava.now() + odmik);
    }
    static now() {
      return Prava.now() + odmik;
    }
  };
}
