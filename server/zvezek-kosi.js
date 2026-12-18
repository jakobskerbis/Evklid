// Tabla iz kosov (korak 9 neskončne table, j 18. 12. 2026; načrt tabla-iz-kosov-nacrt.md, PR 1: strežnik). Polna
// neskončna tabla se shrani v stalnih kosih KOS × KOS točk strani (public/zvezek/poteza.js KOS, kljucKosa), tako da
// tabla nima praktične meje velikosti; meja 512 KB (meje().stranB) velja za vsak kos posebej.
//
//   GET /api/students/:id/zvezek/:zid/strani/:sid/kosi?k=kx,ky;kx,ky…  (do MAX_KOSOV_BRANJE)
//       → { razlicica, kosi: [{ kx, ky, razlicica, vsebina | null, neberljiv? }] } (kos, ki ga ni: razlicica 0, vsebina null)
//   PUT /api/students/:id/zvezek/:zid/strani/:sid/kosi
//       { pf: 4, glava?: { ob?, jz? }, kosi: [{ kx, ky, razlicica, vsebina | null }], pretvori?: razlicica strani }
//       → { razlicica, kosi: [{ kx, ky, razlicica }] } ali 409 { code: "zvezek_razlicica", razlicica, kosi: [zastareli ali
//       drugi kosi z id-jem predmeta iz zapisa] }
//       ali 423 { code: "zvezek_kos_neberljiv", kosi: [neberljivi] }
//
// Stran (zvezek_strani) table iz kosov ima kosi = 1, njena vsebina je glava { v: 1, ob, poteze: [], predmeti: [], jz?,
// kosi: 1 } (prazni seznami: starejši odjemalec tablo odpre prazno in je ne more prepisati, glej zvezek_posodobi v
// server/zvezek.js), velikost = glava + živi kosi (kvota, koš in kopiraj ostanejo kot pri drugih straneh). Odprtje
// zvezka vrne glavo in kazalo kosov [kx, ky, razlicica, velikost, bx0, by0, bx1, by1, n] (okvir črnila v točkah
// strani, n = število potez).
// Kos (zvezek_kosi): vsebina { v: 1, poteze, predmeti } šifrirana (seal, SEALED v server/varnost/crypto-polje.js),
// preverjena kot stran neskončne table (cistaVsebina z obsegom glave); prva točka vsake poteze in lega vsakega predmeta
// morata biti v kosu. Različica kosa je različica table ob zapisu (tabla dobi +1 na zapis), zato kos, ki je bil izbrisan
// in znova narejen, nikoli ne dobi stare različice. Kos, ki ga ni, ima različico 0. Prazen kos se izbriše.
// Neberljiv kos (manjka ključ, pokvarjen zapis): GET ga vrne praznega z neberljiv: 1, PUT ga ne prepiše in ne izbriše
// (423 zvezek_kos_neberljiv s seznamom kosov), da se vsebina ne izgubi, ko se ključ vrne.
// Telo PUT omejuje express.json na 2 MB (server/app.js VELIKA_TELESA): večje telo dobi 413 brez code (»Zahteva je
// prevelika.«), kar ni zvezek_kos_velik ne zvezek_poln; odjemalec zato pošilja kose v paketih pod 2 MB (premik med
// dvema polnima kosoma gre v en paket).
// Zapis je ena transakcija: zastarel kos → 409 s seznamom zastarelih kosov, nič se ne zapiše. Obseg ob je unija (se ne
// krči). pretvori: tabla v enem zapisu (stran neskončne table) se razdeli na kose brez izgube; prej se stara vsebina
// shrani kot različica (kot pred vrnitvijo). Pred zapisom se po pravilih različic (15 min, pred brisanjem) trenutno
// stanje shrani kot različica table iz kosov; vrstica kosa, na katero kaže različica, se ne prepiše (zive = 0, glej
// server/zvezek-kosi-razlicice.js: različice, predogled in vrnitev).
// Id živega predmeta je edinstven na tabli (med živimi kosi): zapis, po katerem bi bil isti id v dveh kosih (predmet, ki
// sta ga dve napravi premaknili v različna kosa), dobi 409 zvezek_razlicica z drugimi kosi s tem id-jem (odjemalec jih
// naloži in združi; shramba-kosi.js odstrani dvojnik). Da zapisu ni treba odpirati vseh kosov table, ima vrstica kosa
// stolpec pid: »<id ključa>:<oznake>«, oznaka je zgoščen id predmeta (sha256 slepega indeksa, HMAC s ključem podatkov;
// id ni v bazi kot besedilo). NULL ali oznaka drugega ključa (menjava ključa): kos se ob prvem preverjanju odpre in pid
// izračuna znova.
import crypto from "node:crypto";
import { seal, unseal, blindIndex, currentKeyId } from "./varnost/crypto-polje.js";
import { KOS, OB_MAX, PF_KOSI, ZACETNI_OB, kljucKosa } from "../public/zvezek/poteza.js";
import { razliciceKosov } from "./zvezek-kosi-razlicice.js";

export const MAX_KOSOV_BRANJE = 32;
export const MAX_KOSOV_ZAPIS = 64;
// |kx|, |ky|: obseg je največ ±OB_MAX (16000), vsebina sega do 100 točk čez rob (z OB_MAX 16000 in KOS 1200: 14)
export const KOS_MAX = Math.max(-Math.floor(-(OB_MAX + 100) / KOS), Math.floor((OB_MAX + 100) / KOS));

const celo = (v, min, max) => Number.isInteger(v) && v >= min && v <= max;
const kljuc = (kx, ky) => `${kx},${ky}`;
// unija obsegov [x0, y0, x1, y1]
const unija = (a, b) => (b ? [Math.min(a[0], b[0]), Math.min(a[1], b[1]), Math.max(a[2], b[2]), Math.max(a[3], b[3])] : a.slice());

// Kos (x, y) ene poteze (t: prva točka v četrtinah točke) ali predmeta (x, y).
const kosPoteze = (p) => kljucKosa(p.t[0] / 4, p.t[1] / 4);
const kosPredmeta = (p) => kljucKosa(p.x, p.y);

// Okvir črnila kosa (cela števila, točke strani): vse točke potez in lege predmetov (z w, h); brez vsega null.
export function okvirKosa({ poteze = [], predmeti = [] }) {
  let x0 = Infinity, y0 = Infinity, x1 = -Infinity, y1 = -Infinity;
  const dodaj = (x, y) => {
    x0 = Math.min(x0, x);
    y0 = Math.min(y0, y);
    x1 = Math.max(x1, x);
    y1 = Math.max(y1, y);
  };
  for (const p of poteze) {
    let x = 0, y = 0;
    for (let i = 0; i < p.t.length; i += 3) {
      x += p.t[i];
      y += p.t[i + 1];
      dodaj(x / 4, y / 4);
    }
  }
  for (const p of predmeti) {
    dodaj(p.x, p.y);
    if (typeof p.w === "number" && typeof p.h === "number") dodaj(p.x + p.w, p.y + p.h);
  }
  return x0 === Infinity ? null : [Math.floor(x0), Math.floor(y0), Math.ceil(x1), Math.ceil(y1)];
}

// Razdeli vsebino table v enem zapisu ({ poteze, predmeti }) na kose: Map ključ → { kx, ky, poteze, predmeti };
// vrstni red potez in predmetov v kosu ostane.
export function razdeliNaKose({ poteze = [], predmeti = [] }) {
  const kosi = new Map();
  const kos = ([kx, ky]) => {
    const k = kljuc(kx, ky);
    if (!kosi.has(k)) kosi.set(k, { kx, ky, poteze: [], predmeti: [] });
    return kosi.get(k);
  };
  for (const p of poteze) kos(kosPoteze(p)).poteze.push(p);
  for (const p of predmeti) kos(kosPredmeta(p)).predmeti.push(p);
  return kosi;
}

// pid kosa (glej zgoraj): oznake id-jev predmetov z oznako trenutnega ključa ("" brez predmetov)
const oznakaKljuca = () => `${currentKeyId() ?? "-"}:`;
export const oznakaPredmeta = (id) => crypto.createHash("sha256").update(blindIndex(`evklid-zvezek-predmet|${id}`)).digest("base64url").slice(0, 16);
export const pidKosa = (predmeti = []) => oznakaKljuca() + predmeti.filter((p) => typeof p?.id === "string").map((p) => oznakaPredmeta(p.id)).join(",");

// ctx: pomočniki iz server/zvezek.js (brez krožnega uvoza): db, transakcija, svojaStran, poraba, meje, cistaVsebina,
// cistOb, cistJezicek, shraniRazlicico, urediRazlicice, dotakni.
export function mountKosi(r, ctx) {
  const { db, transakcija, svojaStran, poraba, meje, cistaVsebina, cistOb, cistJezicek, shraniRazlicico, urediRazlicice, dotakni } = ctx;
  if (!db.prepare("PRAGMA table_info(zvezek_strani)").all().some((c) => c.name === "kosi")) db.exec("ALTER TABLE zvezek_strani ADD COLUMN kosi INTEGER NOT NULL DEFAULT 0");
  db.exec(`
    -- Tabla iz kosov (server/zvezek-kosi.js): vsebina kosa šifrirana (seal); izbris strani, zvezka ali profila pobriše
    -- kose (CASCADE). zive = 1: živ kos (en na stran in mesto); zive = 0: arhiviran, nanj kaže različica
    -- (server/zvezek-kosi-razlicice.js).
    CREATE TABLE IF NOT EXISTS zvezek_kosi (
      id INTEGER PRIMARY KEY,
      stran_id INTEGER NOT NULL REFERENCES zvezek_strani(id) ON DELETE CASCADE,
      student_id INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
      kx INTEGER NOT NULL,
      ky INTEGER NOT NULL,
      razlicica INTEGER NOT NULL DEFAULT 1,
      vsebina TEXT NOT NULL,
      velikost INTEGER NOT NULL DEFAULT 0,
      bx0 INTEGER,
      by0 INTEGER,
      bx1 INTEGER,
      by1 INTEGER,
      n INTEGER NOT NULL DEFAULT 0,
      zive INTEGER NOT NULL DEFAULT 1,
      created_at TEXT NOT NULL DEFAULT (datetime('now')),
      pid TEXT
    );
    CREATE UNIQUE INDEX IF NOT EXISTS idx_zvezek_kosi_zivi ON zvezek_kosi(stran_id, kx, ky) WHERE zive = 1;
    CREATE INDEX IF NOT EXISTS idx_zvezek_kosi_student ON zvezek_kosi(student_id);
    -- delni indeks zgoraj (WHERE zive = 1) ne služi CASCADE ob izbrisu strani (ta išče vse kose strani)
    CREATE INDEX IF NOT EXISTS idx_zvezek_kosi_stran ON zvezek_kosi(stran_id);
  `);
  // pid (oznake id-jev predmetov) je prišel pozneje: stari kosi imajo NULL (izračuna se ob prvem preverjanju)
  if (!db.prepare("PRAGMA table_info(zvezek_kosi)").all().some((c) => c.name === "pid")) db.exec("ALTER TABLE zvezek_kosi ADD COLUMN pid TEXT");

  const zivi = (stranId) => db.prepare("SELECT kx, ky, razlicica, velikost, bx0, by0, bx1, by1, n FROM zvezek_kosi WHERE stran_id = ? AND zive = 1 ORDER BY ky, kx").all(stranId);
  const glavaStrani = (st) => {
    try {
      const g = JSON.parse(unseal(st.vsebina, null) || "null");
      return g && typeof g === "object" ? g : null;
    } catch {
      return null;
    }
  };
  // vsebina kosa ali null (neberljiv: manjka ključ ali pokvarjen zapis)
  const odpriKos = (sealed) => {
    try {
      const v = JSON.parse(unseal(sealed, null) || "null");
      return v && typeof v === "object" ? v : null;
    } catch {
      return null;
    }
  };
  const zapisGlave = (ob, jz) => JSON.stringify({ v: 1, ob, poteze: [], predmeti: [], ...(jz ? { jz } : {}), kosi: 1 });
  const vsotaKosov = (stranId) => db.prepare("SELECT COALESCE(SUM(velikost), 0) AS b FROM zvezek_kosi WHERE stran_id = ? AND zive = 1").get(stranId).b;
  // zadnji parameter: pid (pidKosa)
  const vstaviKos = db.prepare("INSERT INTO zvezek_kosi (stran_id, student_id, kx, ky, razlicica, vsebina, velikost, bx0, by0, bx1, by1, n, pid) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)");
  const posodobi = (res, napaka) => res.status(400).json({ error: napaka || "Za to stran posodobi aplikacijo (osveži stran).", code: "zvezek_posodobi" });
  const slabo = (res, code) => res.status(400).json({ error: "Stran ni v pravilni obliki.", ...(code ? { code } : {}) });
  // različice table iz kosov (posnetek, arhiv, predogled, vrnitev)
  const rk = razliciceKosov({ db, transakcija, poraba, meje, cistOb, seal, unseal, shraniRazlicico, urediRazlicice, zapisGlave, vstaviKos, odpriKos, vsotaKosov, razdeliNaKose, okvirKosa, pidKosa });

  // Živi kosi strani s predmetom z eno od oznak (Set oznakePredmeta), razen kosov v izpusti (Set ključev): Map oznaka →
  // ključi kosov. Bere le stolpec pid; kos brez pid ali s pid drugega ključa se odpre (in pid zapiše), neberljiv preskoči.
  const kosiZOznakami = (stranId, oznake, izpusti) => {
    const out = new Map();
    if (!oznake.size) return out;
    const zKljucem = oznakaKljuca();
    const vrstice = db.prepare("SELECT id, kx, ky, pid FROM zvezek_kosi WHERE stran_id = ? AND zive = 1 AND (pid IS NULL OR pid <> ?)").all(stranId, zKljucem);
    for (const v of vrstice) {
      const k = kljuc(v.kx, v.ky);
      if (izpusti.has(k)) continue;
      let pid = v.pid;
      if (!pid || !pid.startsWith(zKljucem)) {
        const vs = odpriKos(db.prepare("SELECT vsebina FROM zvezek_kosi WHERE id = ?").get(v.id).vsebina);
        if (!vs) continue;
        pid = pidKosa(vs.predmeti);
        db.prepare("UPDATE zvezek_kosi SET pid = ? WHERE id = ?").run(pid, v.id);
      }
      for (const o of pid.slice(zKljucem.length).split(",")) if (oznake.has(o)) out.has(o) ? out.get(o).push(k) : out.set(o, [k]);
    }
    return out;
  };

  // Kazalo kosov strani za odprtje zvezka (server/zvezek.js stranJson): { kosi: [[kx, ky, razlicica, velikost, bx0, by0, bx1, by1, n]] }
  const kazalo = (st) => ({ kosi: zivi(st.id).map((k) => [k.kx, k.ky, k.razlicica, k.velikost, k.bx0, k.by0, k.bx1, k.by1, k.n]) });

  // Podvoji ali kopiraj stran table iz kosov (server/zvezek.js kopiraj): živi kosi (šifrirani, kot so) z različico 1
  // (nova stran ima različico 1); velikost = glava nove strani + kosi.
  const kopiraj = (stariId, noviId) => {
    db.prepare(
      `INSERT INTO zvezek_kosi (stran_id, student_id, kx, ky, razlicica, vsebina, velikost, bx0, by0, bx1, by1, n, pid)
       SELECT ?, student_id, kx, ky, 1, vsebina, velikost, bx0, by0, bx1, by1, n, pid FROM zvezek_kosi WHERE stran_id = ? AND zive = 1`,
    ).run(noviId, stariId);
    const nova = db.prepare("SELECT vsebina FROM zvezek_strani WHERE id = ?").get(noviId);
    const glava = unseal(nova.vsebina, "") || "";
    db.prepare("UPDATE zvezek_strani SET kosi = 1, velikost = ? WHERE id = ?").run(glava.length + vsotaKosov(noviId), noviId);
  };

  r.get("/:zid/strani/:sid/kosi", (req, res) => {
    const o = svojaStran(req, res);
    if (!o) return;
    if (!o.st.kosi) return res.status(400).json({ error: "Stran ni tabla iz kosov.", code: "zvezek_ni_kosi" });
    const deli = typeof req.query.k === "string" && req.query.k ? req.query.k.split(";") : [];
    const zahteva = deli.map((d) => (/^-?\d{1,2},-?\d{1,2}$/.test(d) ? d.split(",").map(Number) : null));
    if (!zahteva.length || zahteva.length > MAX_KOSOV_BRANJE || zahteva.some((k) => !k || !celo(k[0], -KOS_MAX, KOS_MAX) || !celo(k[1], -KOS_MAX, KOS_MAX)))
      return res.status(400).json({ error: `Zahtevaj od 1 do ${MAX_KOSOV_BRANJE} kosov.` });
    const vrstica = db.prepare("SELECT razlicica, vsebina FROM zvezek_kosi WHERE stran_id = ? AND kx = ? AND ky = ? AND zive = 1");
    const videni = new Set();
    const kosi = [];
    for (const [kx, ky] of zahteva) {
      if (videni.has(kljuc(kx, ky))) continue;
      videni.add(kljuc(kx, ky));
      const v = vrstica.get(o.st.id, kx, ky);
      const vsebina = v ? odpriKos(v.vsebina) : null;
      // neberljiv kos (manjka ključ): prazen kot neberljiva stran, a označen (PUT ga ne prepiše)
      if (v && !vsebina) kosi.push({ kx: kx || 0, ky: ky || 0, razlicica: v.razlicica, vsebina: { v: 1, poteze: [], predmeti: [] }, neberljiv: 1 });
      else kosi.push({ kx: kx || 0, ky: ky || 0, razlicica: v ? v.razlicica : 0, vsebina });
    }
    res.json({ razlicica: o.st.razlicica, kosi });
  });

  r.put("/:zid/strani/:sid/kosi", (req, res) => {
    const o = svojaStran(req, res);
    if (!o) return;
    const b = req.body || {};
    if (o.st.format !== "neskoncna") return slabo(res);
    if (!(Number.isInteger(b.pf) && b.pf >= PF_KOSI)) return posodobi(res);
    const pretvori = b.pretvori;
    if (pretvori !== undefined && !(Number.isInteger(pretvori) && pretvori > 0)) return slabo(res);
    if (!o.st.kosi && pretvori === undefined) return res.status(400).json({ error: "Tabla še ni v kosih.", code: "zvezek_ni_kosi" });
    if (!Array.isArray(b.kosi) || b.kosi.length > MAX_KOSOV_ZAPIS) return slabo(res);
    if (b.glava !== undefined && (!b.glava || typeof b.glava !== "object" || Array.isArray(b.glava))) return slabo(res);

    // stara vsebina: glava table iz kosov ali (pretvori) cela tabla v enem zapisu. Neberljiva tabla v enem zapisu (manjka
    // ključ, pokvarjen zapis) se pretvori kot prazna, kot jo je odjemalec dobil (server/zvezek.js stranJson) in kot jo je
    // prej prepisal zapis cele strani; njen šifrirani zapis ostane nespremenjen kot različica (pretvorba jo shrani vedno,
    // nujno), da se vrne s ključem. Brez tega bi tabla dobivala 400 in je ne bi bilo mogoče nikoli shraniti.
    const enZapis = pretvori !== undefined && !o.st.kosi;
    const prej = glavaStrani(o.st) || (enZapis ? {} : null);
    let ob = prej && (cistOb(prej.ob) || (enZapis ? ZACETNI_OB.slice() : null));
    if (!ob) return res.status(400).json({ error: "Strani ni mogoče prebrati.", code: "zvezek_neberljiva" });
    if (b.glava?.ob !== undefined) {
      const novi = cistOb(b.glava.ob);
      if (!novi) return slabo(res);
      ob = unija(ob, novi);
    }
    let jz = prej.jz;
    if (b.glava?.jz !== undefined) {
      jz = b.glava.jz === null ? undefined : cistJezicek(b.glava.jz);
      if (jz === null) return slabo(res);
    }

    // preveri vsak kos: oblika kot stran neskončne table (v obsegu ob), prva točka poteze in lega predmeta v kosu
    const stranB = meje().stranB;
    const zapisi = [];
    const videni = new Set();
    for (const k of b.kosi) {
      if (!k || typeof k !== "object" || !celo(k.kx, -KOS_MAX, KOS_MAX) || !celo(k.ky, -KOS_MAX, KOS_MAX) || !celo(k.razlicica, 0, Number.MAX_SAFE_INTEGER)) return slabo(res);
      if (videni.has(kljuc(k.kx, k.ky))) return slabo(res);
      videni.add(kljuc(k.kx, k.ky));
      if (k.vsebina === null) {
        zapisi.push({ kx: k.kx, ky: k.ky, pricakovana: k.razlicica, json: null });
        continue;
      }
      const v = k.vsebina;
      if (!v || typeof v !== "object" || Array.isArray(v) || v.ob !== undefined || v.jz !== undefined) return slabo(res);
      const c = cistaVsebina({ v: v.v, poteze: v.poteze, predmeti: v.predmeti, ob }, { format: "neskoncna", stranB: Infinity });
      if (c.napaka) return res.status(400).json({ error: c.napaka });
      const { poteze, predmeti } = JSON.parse(c.json);
      const zunaj = (kx, ky) => kx !== k.kx || ky !== k.ky;
      if (poteze.some((p) => zunaj(...kosPoteze(p))) || predmeti.some((p) => zunaj(...kosPredmeta(p))))
        return res.status(400).json({ error: "Poteza ali predmet ni v svojem kosu.", code: "zvezek_kos_kljuc" });
      const json = poteze.length || predmeti.length ? JSON.stringify({ v: 1, poteze, predmeti }) : null;
      if (json && json.length > stranB) return res.status(413).json({ error: "Ta del table je poln. Piši zraven, kjer je še prostor.", code: "zvezek_kos_velik", kx: k.kx, ky: k.ky });
      zapisi.push({ kx: k.kx, ky: k.ky, pricakovana: k.razlicica, json, okvir: json && okvirKosa({ poteze, predmeti }), n: poteze.length, predmeti });
    }

    let rezultat;
    try {
      rezultat = transakcija(() => {
        const st = db.prepare("SELECT * FROM zvezek_strani WHERE id = ?").get(o.st.id);
        // pretvorba le iz istega stanja table, ki ga ima naprava (in le enkrat)
        const pretvorba = pretvori !== undefined;
        const narobeTabla = pretvorba && (st.kosi || st.razlicica !== pretvori);
        // trenutne različice kosov (tabla v enem zapisu nima kosov: vsi 0)
        const zdaj = new Map((st.kosi ? zivi(st.id) : []).map((x) => [kljuc(x.kx, x.ky), x]));
        const zastareli = zapisi.filter((z) => (zdaj.get(kljuc(z.kx, z.ky))?.razlicica || 0) !== z.pricakovana).map((z) => ({ kx: z.kx, ky: z.ky, razlicica: zdaj.get(kljuc(z.kx, z.ky))?.razlicica || 0 }));
        if (narobeTabla || zastareli.length) return { status: 409, body: { error: "Tabla je bila medtem spremenjena drugje.", code: "zvezek_razlicica", razlicica: st.razlicica, kosi: zastareli } };
        // neberljivega kosa ni mogoče prepisati ne izbrisati (vsebina se vrne s ključem)
        const vsebinaKosa = db.prepare("SELECT vsebina FROM zvezek_kosi WHERE stran_id = ? AND kx = ? AND ky = ? AND zive = 1");
        const neberljivi = zapisi.filter((z) => zdaj.has(kljuc(z.kx, z.ky)) && !odpriKos(vsebinaKosa.get(st.id, z.kx, z.ky).vsebina)).map((z) => ({ kx: z.kx, ky: z.ky }));
        if (neberljivi.length) return { status: 423, body: { error: "Dela table zdaj ni mogoče prebrati, zato ga ni mogoče spremeniti.", code: "zvezek_kos_neberljiv", kosi: neberljivi } };

        const razlicica = st.razlicica + 1;
        // pretvorba: kosi iz cele table (brez izgube), nato zapisani kosi čeznje
        const novi = new Map();
        if (pretvorba) {
          const cela = glavaStrani(st) || {}; // neberljiva: prazna (zapis ostane kot različica)
          for (const [kk, x] of razdeliNaKose(cela)) novi.set(kk, { kx: x.kx, ky: x.ky, json: JSON.stringify({ v: 1, poteze: x.poteze, predmeti: x.predmeti }), okvir: okvirKosa(x), n: x.poteze.length, predmeti: x.predmeti });
        }
        for (const z of zapisi) novi.set(kljuc(z.kx, z.ky), z);

        // id predmeta v zapisanem kosu ne sme ostati v drugem kosu table (živem zunaj zapisa ali zapisanem z njim):
        // 409 z drugimi kosi (odjemalec jih naloži in odstrani dvojnik), nič se ne zapiše
        const kjeId = new Map(); // id → ključi kosov po zapisu (novi)
        for (const [kk, x] of novi) for (const p of x.predmeti || []) kjeId.has(p.id) ? kjeId.get(p.id).push(kk) : kjeId.set(p.id, [kk]);
        const oznake = new Map(zapisi.flatMap((z) => (z.predmeti || []).map((p) => [p.id, oznakaPredmeta(p.id)])));
        const zunaj = kosiZOznakami(st.id, new Set(oznake.values()), new Set(novi.keys()));
        const drugi = new Set();
        for (const z of zapisi) {
          const kk = kljuc(z.kx, z.ky);
          for (const p of z.predmeti || []) for (const d of [...kjeId.get(p.id), ...(zunaj.get(oznake.get(p.id)) || [])]) if (d !== kk) drugi.add(d);
        }
        if (drugi.size) {
          const kosi = [...drugi].map((kk) => {
            const [kx, ky] = kk.split(",").map(Number);
            return { kx, ky, razlicica: zdaj.get(kk)?.razlicica || 0 };
          });
          return { status: 409, body: { error: "Tabla je bila medtem spremenjena drugje.", code: "zvezek_razlicica", razlicica: st.razlicica, kosi } };
        }

        // velikost table: glava + živi kosi (nespremenjeni + novi)
        const glava = zapisGlave(ob, jz);
        let velikost = glava.length;
        for (const [kk, x] of zdaj) if (!novi.has(kk)) velikost += x.velikost;
        for (const x of novi.values()) if (x.json) velikost += x.json.length;
        if (velikost > st.velikost && poraba(o.s.id).bajti - st.velikost + velikost > meje().skupajB)
          return { status: 413, body: { error: "Zvezki so polni. Izbriši kakšno staro stran.", code: "zvezek_poln" } };

        // pred pretvorbo stara vsebina kot različica (kot pred vrnitvijo); sicer trenutno stanje table iz kosov po pravilih
        // različic (15 min, pred brisanjem), preden se kosi zamenjajo
        // redčenje (in meja ⅓) enkrat, na koncu, ko so stari kosi v arhivu
        const posneto = shraniRazlicico(st, pretvorba ? { nujno: true, redci: false } : { nova: velikost, redci: false });
        const n = db.prepare("UPDATE zvezek_strani SET vsebina = ?, velikost = ?, razlicica = ?, kosi = 1, updated_at = datetime('now') WHERE id = ? AND razlicica = ?").run(seal(glava), velikost, razlicica, st.id, st.razlicica).changes;
        if (!n) throw new Error("različica table");
        const odgovor = [];
        let arhiv = false;
        for (const x of novi.values()) {
          // stari živi kos: v arhiv, če nanj kaže različica, sicer izbrisan
          if (rk.umakniZiv(st.id, x.kx, x.ky)) arhiv = true;
          if (x.json) vstaviKos.run(st.id, o.s.id, x.kx, x.ky, razlicica, seal(x.json), x.json.length, ...(x.okvir || [null, null, null, null]), x.n, pidKosa(x.predmeti));
          if (zapisi.some((z) => z.kx === x.kx && z.ky === x.ky) || pretvorba) odgovor.push({ kx: x.kx, ky: x.ky, razlicica: x.json ? razlicica : 0 });
        }
        // arhiv šteje v prostor različic (⅓): meja šele zdaj, ko so stari kosi v arhivu
        if (arhiv || posneto) urediRazlicice(st);
        return { status: 200, body: { razlicica, kosi: odgovor } };
      })();
    } catch (e) {
      console.error("[evklid] zvezek kosi:", e?.message || e);
      return res.status(500).json({ error: "Table ni bilo mogoče shraniti." });
    }
    if (rezultat.status === 200) dotakni(o.z.id);
    res.status(rezultat.status).json(rezultat.body);
  });

  return { kazalo, kopiraj, imaKose: rk.imaKose, posnemi: rk.posnemi, pocistiArhiv: rk.pocistiArhiv, prostorRazlicic: rk.prostor, kosiRazlicice: rk.kosiRazlicice, obnovi: rk.obnovi };
}
