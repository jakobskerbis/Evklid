// SRV-002 (utrditev strežnika 9,5): skupna meja pošiljanja e-pošte za ves strežnik.
// Resend (brezplačni paket) dovoli 100 sporočil na dan (koledarski dan UTC) in 3.000 na mesec; nad tem vrne 429
// daily_quota_exceeded ali monthly_quota_exceeded in sporočila ne pošlje. Brez skupne meje lahko nenujna pošta
// (tedenska poročila, opomniki, ročno poročilo) porabi dnevno kvoto in potem ne gredo ven potrditve e-naslova,
// novo geslo, potrdila o nakupu in alarmi skrbniku.
//
// Pravila (dovoli):
// - uspešno poslana sporočila štejejo v kvoto; neuspeli poskusi štejejo posebej (Resend jih ne zaračuna);
// - nenujna pošta se ustavi pri (meja - rezerva): 20 % dnevne in 10 % mesečne kvote ostane nujni pošti;
// - nujna pošta se ustavi šele pri meji ali ko Resend sam javi, da je kvota porabljena (do konca dneva oz. meseca UTC);
// - nevihta ponovitev: največ 3 × dnevna meja poskusov na dan (tudi nujnih); po 3 zaporednih napakah nenujna pošta
//   počaka (30 s, nato dvakrat dlje, največ 10 min), nujna se ustavi samo pri dnevni meji poskusov;
// - števci so v bazi (tabela posta_kvota, en zapis na dan UTC, brez naslovov), zato jih ponovni zagon ne ponastavi.
// Meje: EVKLID_POSTA_DNEVNO (privzeto 100) in EVKLID_POSTA_MESECNO (privzeto 3000), npr. po prehodu na plačljiv paket.

const DAN_MS = 86400000;
const PREMOR_MIN_MS = 30000;
const PREMOR_MAX_MS = 10 * 60000;
const NAPAK_DO_PREMORA = 3;

const celo = (v, privzeto) => {
  const n = Number.parseInt(v, 10);
  return Number.isFinite(n) && n > 0 ? n : privzeto;
};

export function migratePostaKvota(db) {
  db.exec(`CREATE TABLE IF NOT EXISTS posta_kvota (
    dan TEXT PRIMARY KEY,
    poslanih INTEGER NOT NULL DEFAULT 0,
    poskusov INTEGER NOT NULL DEFAULT 0,
    napak INTEGER NOT NULL DEFAULT 0,
    izcrpano TEXT
  ) WITHOUT ROWID`);
}

/**
 * db: node:sqlite baza (števci preživijo ponovni zagon). env: EVKLID_POSTA_DNEVNO / _MESECNO.
 * Vrne { dovoli(nujno) → { ok, razlog? }, poskus(), uspeh(), napaka(status, ime), stanje() }.
 */
export function createPostaKvota(db, { env = process.env, now = Date.now, dnevno, mesecno, log = console } = {}) {
  migratePostaKvota(db);
  const meja = {
    dnevno: dnevno ?? celo(env.EVKLID_POSTA_DNEVNO, 100),
    mesecno: mesecno ?? celo(env.EVKLID_POSTA_MESECNO, 3000),
  };
  const rezerva = { dnevno: Math.ceil(meja.dnevno * 0.2), mesecno: Math.ceil(meja.mesecno * 0.1) };
  const q = {
    dan: db.prepare("SELECT poslanih, poskusov, napak, izcrpano FROM posta_kvota WHERE dan = ?"),
    mesec: db.prepare("SELECT COALESCE(SUM(poslanih), 0) AS n, MAX(izcrpano = 'mesec') AS izcrpan FROM posta_kvota WHERE dan >= ? AND dan < ?"),
    dodaj: db.prepare(`INSERT INTO posta_kvota (dan, poslanih, poskusov, napak) VALUES (?, ?, ?, ?)
      ON CONFLICT(dan) DO UPDATE SET poslanih = poslanih + excluded.poslanih, poskusov = poskusov + excluded.poskusov, napak = napak + excluded.napak`),
    izcrpaj: db.prepare(`INSERT INTO posta_kvota (dan, izcrpano) VALUES (?, ?)
      ON CONFLICT(dan) DO UPDATE SET izcrpano = CASE WHEN izcrpano = 'mesec' THEN 'mesec' ELSE excluded.izcrpano END`),
    pometi: db.prepare("DELETE FROM posta_kvota WHERE dan < ?"),
  };
  // Napaka baze (zaprta ob zaustavitvi, poln disk) ne sme ustaviti pošte ali /healthz/stanje: kvota takrat
  // ne omejuje (premor in Resend 429 še veljata), v dnevnik največ enkrat na 10 minut.
  let zadnjiDnevnik = 0;
  const varno = (fn, nadomestek) => {
    try {
      return fn();
    } catch (err) {
      if (now() - zadnjiDnevnik > 10 * 60000) {
        zadnjiDnevnik = now();
        log.error?.("[evklid] števci kvote e-pošte niso dosegljivi:", err.message);
      }
      return nadomestek;
    }
  };
  let zapored = 0; // zaporedne napake (v pomnilniku: premor je kratek)
  let premorDo = 0;
  let pometeno = "";

  const danUtc = (t = now()) => new Date(t).toISOString().slice(0, 10);
  const mesecUtc = (t = now()) => {
    const d = new Date(t);
    const od = `${danUtc(Date.UTC(d.getUTCFullYear(), d.getUTCMonth(), 1))}`;
    const do_ = `${danUtc(Date.UTC(d.getUTCFullYear(), d.getUTCMonth() + 1, 1))}`;
    return [od, do_];
  };
  const preberi = () => {
    const dan = danUtc();
    if (pometeno !== dan) {
      // Hramba: samo števci zadnjih ~2 mesecev (za mesečno vsoto zadošča tekoči mesec).
      q.pometi.run(danUtc(now() - 62 * DAN_MS));
      pometeno = dan;
    }
    const d = q.dan.get(dan) ?? { poslanih: 0, poskusov: 0, napak: 0, izcrpano: null };
    const m = q.mesec.get(...mesecUtc());
    return { dan, d, mesec: Number(m.n) || 0, mesecIzcrpan: !!m.izcrpan };
  };

  function dovoli(nujno = true) {
    const st = varno(preberi, null);
    if (!st) return !nujno && now() < premorDo ? { ok: false, razlog: "pošiljanje nenujne e-pošte po zaporednih napakah počaka" } : { ok: true };
    const { d, mesec, mesecIzcrpan } = st;
    if (mesecIzcrpan) return { ok: false, razlog: "mesečna kvota e-pošte je porabljena (Resend)" };
    if (d.izcrpano) return { ok: false, razlog: "dnevna kvota e-pošte je porabljena (Resend)" };
    if (d.poskusov >= meja.dnevno * 3) return { ok: false, razlog: "preveč poskusov pošiljanja danes" };
    const dnevnaMeja = nujno ? meja.dnevno : meja.dnevno - rezerva.dnevno;
    const mesecnaMeja = nujno ? meja.mesecno : meja.mesecno - rezerva.mesecno;
    if (d.poslanih >= dnevnaMeja) return { ok: false, razlog: nujno ? "dnevna meja e-pošte je dosežena" : "dnevna meja nenujne e-pošte je dosežena" };
    if (mesec >= mesecnaMeja) return { ok: false, razlog: nujno ? "mesečna meja e-pošte je dosežena" : "mesečna meja nenujne e-pošte je dosežena" };
    if (!nujno && now() < premorDo) return { ok: false, razlog: "pošiljanje nenujne e-pošte po zaporednih napakah počaka" };
    return { ok: true };
  }
  function poskus() {
    varno(() => q.dodaj.run(danUtc(), 0, 1, 0));
  }
  function uspeh() {
    varno(() => q.dodaj.run(danUtc(), 1, 0, 0));
    zapored = 0;
    premorDo = 0;
  }
  // status: HTTP status Resend (ali null ob napaki omrežja); ime: body.name iz odgovora Resend.
  function napaka(status = null, ime = "") {
    const dan = danUtc();
    varno(() => {
      q.dodaj.run(dan, 0, 0, 1);
      if (status === 429 && /monthly_quota/i.test(ime)) q.izcrpaj.run(dan, "mesec");
      else if (status === 429 && /daily_quota/i.test(ime)) q.izcrpaj.run(dan, "dan");
    });
    // Napačen naslov (422) ni okvara pošiljanja: ne sproži premora.
    if (status === null || status === 429 || status >= 500 || status === 401 || status === 403) {
      zapored++;
      if (zapored >= NAPAK_DO_PREMORA) premorDo = now() + Math.min(PREMOR_MAX_MS, PREMOR_MIN_MS * 2 ** (zapored - NAPAK_DO_PREMORA));
    }
  }
  // Za /healthz/stanje in Stražo: samo števila, brez naslovov in vsebine.
  function stanje() {
    const st = varno(preberi, null);
    if (!st) return { napaka: true, meja: { ...meja }, rezerva: { ...rezerva }, izcrpana: null, premor: now() < premorDo };
    const { d, mesec, mesecIzcrpan } = st;
    const izcrpana = mesecIzcrpan ? "mesec" : d.izcrpano || (d.poslanih >= meja.dnevno ? "dan" : mesec >= meja.mesecno ? "mesec" : null);
    return { danes: { poslanih: d.poslanih, poskusov: d.poskusov, napak: d.napak }, mesec, meja: { ...meja }, rezerva: { ...rezerva }, izcrpana, premor: now() < premorDo };
  }
  return { dovoli, poskus, uspeh, napaka, stanje, meja };
}
