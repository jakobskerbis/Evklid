// Opravila strežnika, ki morajo končati pred zaustavitvijo (REV-SRV-001; server/jedro/zaustavitev.js).
// Povezava HTTP in opravilo nimata istega življenjskega cikla: ko odjemalec prekine povezavo (telefon izgubi signal,
// Stripe po svojem roku), se odgovor »zapre«, obdelava pa teče naprej (klic Stripa, nato zapis v bazo). Zaustavitev,
// ki šteje samo odprte odgovore, bi bazo zaprla sredi takega opravila. Zato podatkovno in finančno pomembna opravila
// štejemo posebej:
//   - zacni(ime) / sledi(ime, fn): opravilo, ki se začne (pot plačila, izbris računa, webhook, opravilo v ozadju).
//     Med zaustavitvijo se novo opravilo NE začne: zacni vrže ZaustavitevVTeku (pot odgovori 503, opravilo v ozadju
//     se preskoči in teče ob naslednjem zagonu).
//   - nadaljuj(ime) / sledi(ime, fn, { nadaljevanje: true }): klic zunanje storitve znotraj že začetega dela (Stripe,
//     e-pošta, shramba zunaj strežnika). Dovoljen tudi med zaustavitvijo: zahtevek, sprejet pred SIGTERM, mora končati.
// signal: se sproži, ko zaustavitev doseže rok (prekini()). Klici zunanjih storitev ga dodajo svojemu roku, da ne visijo
// do SIGKILL; njihova obdelava napake (npr. oznaka napake dogodka Stripe, ki ga Stripe nato ponovi) se še izvede.
// Zavrnitev obljube ali prekinitev ne prekliče dela, ki ga je zunanja storitev že opravila: zato klici z učinkom
// uporabljajo ključ idempotentnosti (Stripe) ali se ob ponovitvi preverijo (dogodki Stripe, server/accounts/poti-placila.js).

export class ZaustavitevVTeku extends Error {
  constructor(ime) {
    super(`Strežnik se zaustavlja: opravilo »${ime}« se ne začne.`);
    this.name = "ZaustavitevVTeku";
    this.code = "EVKLID_ZAUSTAVITEV";
    this.status = 503;
  }
}

/** Register opravil enega procesa. ura: za teste. */
export function ustvariOpravila({ ura = Date.now } = {}) {
  const vTeku = new Map(); // št. → { ime, od }
  let st = 0;
  let zaprto = false;
  let prekinitev = new AbortController();

  function vpisi(ime) {
    const id = ++st;
    vTeku.set(id, { ime: String(ime), od: ura() });
    let konec = false;
    return () => {
      if (konec) return; // idempotentno: dvojni konec ne pobriše drugega opravila
      konec = true;
      vTeku.delete(id);
    };
  }
  const zacni = (ime) => {
    if (zaprto) throw new ZaustavitevVTeku(ime);
    return vpisi(ime);
  };
  const nadaljuj = (ime) => vpisi(ime);

  async function sledi(ime, fn, { nadaljevanje = false } = {}) {
    const koncaj = nadaljevanje ? nadaljuj(ime) : zacni(ime);
    try {
      return await fn();
    } finally {
      koncaj();
    }
  }

  return {
    zacni,
    nadaljuj,
    sledi,
    /** Od zdaj se nova opravila ne začnejo (zaustavitev). */
    zapri() {
      zaprto = true;
    },
    /** Rok zaustavitve: klici, ki poslušajo signal, se prekinejo. */
    prekini() {
      // Razlog brez »status«: klicatelji napake ne smejo brati kot odgovora 503 zunanje storitve.
      prekinitev.abort(Object.assign(new Error("rok zaustavitve strežnika"), { name: "AbortError", code: "EVKLID_ROK_ZAUSTAVITVE" }));
    },
    get zaprto() {
      return zaprto;
    },
    get signal() {
      return prekinitev.signal;
    },
    stevilo: () => vTeku.size,
    /** Imena in starost opravil v teku (dnevnik ob roku zaustavitve; brez podatkov uporabnika). */
    seznam: () => [...vTeku.values()].map((o) => `${o.ime} (${Math.round((ura() - o.od) / 1000)} s)`),
    /** Samo za teste: nov register v istem procesu. */
    ponastavi() {
      vTeku.clear();
      zaprto = false;
      prekinitev = new AbortController();
    },
  };
}

/** Register procesa (server/index.js ga preda zaustavitvi; poti in opravila v ozadju ga uvozijo). */
export const opravila = ustvariOpravila();

/** Rok klica zunanje storitve skupaj z rokom zaustavitve. */
export const rokKlica = (ms, reg = opravila) => AbortSignal.any([AbortSignal.timeout(ms), reg.signal]);

/**
 * Pot Express kot opravilo: med zaustavitvijo odgovori 503 (Retry-After) in obdelave ne začne; sicer šteje do konca
 * obdelave, tudi če odjemalec povezavo prej prekine. Express 5 zavrnjeno obljubo preda naprej (next(err)).
 */
export function kotOpravilo(ime, handler, reg = opravila) {
  return (req, res, next) => {
    if (reg.zaprto) {
      res.shouldKeepAlive = false;
      // Brez JSON, kot 503 gostitelja med objavo: odjemalec (public/restart-retry.js, mobile/src/lib/api.ts) pokaže
      // »… se posodablja« in zahtevo tiho ponovi; ponovitev je varna, ker se obdelava ni začela. Stripe in Google Play
      // dogodek ob 503 dostavita znova.
      res.writeHead(503, { "Content-Type": "text/plain; charset=utf-8", "Retry-After": "60" });
      return res.end("Strežnik se posodablja. Poskusi znova čez minuto.");
    }
    const koncaj = reg.zacni(ime);
    let r;
    try {
      r = handler(req, res, next);
    } catch (e) {
      koncaj();
      throw e;
    }
    return Promise.resolve(r).finally(koncaj);
  };
}
