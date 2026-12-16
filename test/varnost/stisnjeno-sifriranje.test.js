// I-02 (načrt 9,5): stisnjeno šifriranje (sealStisnjeno) za velike zapise, npr. poteze zvezka. Šifrirano se ne da
// stisniti, zato stisnemo pred šifriranjem. server/varnost/crypto-polje.js, menjava ključa v server/varnost/zasebnost.js.
import { test } from "node:test";
import assert from "node:assert/strict";
import crypto from "node:crypto";
import zlib from "node:zlib";
import { seal, sealStisnjeno, jeStisnjeno, unseal, isEncrypted, newKey, NAJVEC_RAZSIRJENO, UNREADABLE, PREFIX } from "../../server/varnost/crypto-polje.js";
import { migrateEncryption, encryptionSteps, encryptionStats } from "../../server/varnost/zasebnost.js";
import { openDb } from "../../server/db.js";

function zKljucem(kljuc, fn, stari = "") {
  const prej = [process.env.EVKLID_DATA_KEY, process.env.EVKLID_DATA_KEYS_OLD];
  process.env.EVKLID_DATA_KEY = kljuc;
  process.env.EVKLID_DATA_KEYS_OLD = stari;
  try {
    return fn();
  } finally {
    if (prej[0] === undefined) delete process.env.EVKLID_DATA_KEY;
    else process.env.EVKLID_DATA_KEY = prej[0];
    if (prej[1] === undefined) delete process.env.EVKLID_DATA_KEYS_OLD;
    else process.env.EVKLID_DATA_KEYS_OLD = prej[1];
  }
}

// Sintetična stran zvezka (oblika iz server/zvezek.js: t = [x0, y0, p0, dx, dy, dp, …]), brez podatkov uporabnikov.
function stran(potez, seme = 1) {
  let x = seme;
  const nak = () => ((x = (x * 1103515245 + 12345) % 2 ** 31) / 2 ** 31);
  const poteze = Array.from({ length: potez }, () => {
    const t = [Math.round(nak() * 3200), Math.round(nak() * 4480), 50];
    for (let i = 0, n = 20 + Math.round(nak() * 20); i < n; i++) t.push(Math.round(nak() * 8 - 4), Math.round(nak() * 8 - 4), Math.round(nak() * 4 - 2));
    return { o: "pero", b: "crna", d: 0, t };
  });
  return JSON.stringify({ v: 1, poteze, predmeti: [] });
}

test("I-02: stisnjen zapis se prebere nazaj enako, je šifriran in vsaj 2-krat manjši od navadnega pri potezah", () => {
  zKljucem(newKey(), () => {
    for (const potez of [150, 400, 800]) {
      const json = stran(potez);
      const z = sealStisnjeno(json);
      const n = seal(json);
      assert.ok(isEncrypted(z) && jeStisnjeno(z) && !jeStisnjeno(n));
      assert.equal(unseal(z), json);
      assert.ok(!z.includes('"poteze"'), "brez odprtega besedila");
      assert.ok(n.length / z.length >= 2, `${potez} potez: navaden ${n.length} B, stisnjen ${z.length} B (${(n.length / z.length).toFixed(1)}×)`);
    }
    assert.equal(sealStisnjeno(null), null);
    assert.equal(unseal(sealStisnjeno("")), "");
    assert.equal(unseal(sealStisnjeno("čšž ∑ 😀")), "čšž ∑ 😀");
    const z = sealStisnjeno("x");
    assert.equal(sealStisnjeno(z), z, "že šifrirano ostane, kot je (kot seal)");
  });
});

test("I-02: brez ključa ostane besedilo nespremenjeno (kot seal); stari zapisi seal() se berejo naprej", () => {
  const prej = process.env.EVKLID_DATA_KEY;
  delete process.env.EVKLID_DATA_KEY;
  try {
    assert.equal(sealStisnjeno("abc"), "abc");
  } finally {
    if (prej !== undefined) process.env.EVKLID_DATA_KEY = prej;
  }
  zKljucem(newKey(), () => {
    const star = seal('{"v":1}');
    assert.equal(unseal(star), '{"v":1}');
    assert.equal(jeStisnjeno(star), false);
  });
});

test("I-02: pokvarjen ali »bomba« zapis ne razširi čez mejo in ne sesuje strežnika (nadomestno besedilo)", () => {
  zKljucem(newKey(), () => {
    // »Bomba«: veljavno šifriran in overjen zapis (s ključem), ki bi se razširil čez mejo.
    const key = Buffer.from(process.env.EVKLID_DATA_KEY, "base64");
    const kid = crypto.createHash("sha256").update(key).digest("hex").slice(0, 8);
    const iv0 = crypto.randomBytes(12);
    const c0 = crypto.createCipheriv("aes-256-gcm", key, iv0);
    c0.setAAD(Buffer.from("enc1!deflate-raw"));
    const b0 = Buffer.concat([c0.update(zlib.deflateRawSync(Buffer.alloc(NAJVEC_RAZSIRJENO + 1, 97))), c0.final()]);
    const z = `${PREFIX}${kid}:!${Buffer.concat([iv0, c0.getAuthTag(), b0]).toString("base64")}`;
    assert.ok(z.length < 20_000, "stisnjeno je majhno");
    assert.equal(unseal(z), UNREADABLE);
    assert.equal(unseal(z, null), null);
    const tocno = "b".repeat(NAJVEC_RAZSIRJENO);
    assert.equal(unseal(sealStisnjeno(tocno)), tocno, "tik pod mejo se prebere");
    // Spremenjen šifrirani del: preverjanje avtentičnosti (GCM) zavrne.
    const ok = sealStisnjeno("zvezek");
    const pokvarjen = ok.slice(0, -4) + (ok.at(-4) === "A" ? "B" : "A") + ok.slice(-3);
    assert.equal(unseal(pokvarjen, null), null);
    // Overjeno šifrirano z oznako »!«, a vsebina ni deflate: razširitev pade, ne sesuje.
    const iv = crypto.randomBytes(12);
    const c = crypto.createCipheriv("aes-256-gcm", key, iv);
    c.setAAD(Buffer.from("enc1!deflate-raw"));
    const body = Buffer.concat([c.update(Buffer.from("ni deflate")), c.final()]);
    assert.equal(unseal(`${PREFIX}${kid}:!${Buffer.concat([iv, c.getAuthTag(), body]).toString("base64")}`, null), null);
    assert.ok(zlib.deflateRawSync(Buffer.from("x")).length > 0);
  });
});

test("I-02: menjava ključa ohrani stisnjen zapis stisnjen in berljiv brez starega ključa", () => {
  const store = openDb(":memory:");
  const db = store.db;
  db.exec("CREATE TABLE IF NOT EXISTS zvezek_elementi (id INTEGER PRIMARY KEY, student_id INTEGER, ime TEXT NOT NULL, vsebina TEXT NOT NULL, velikost INTEGER NOT NULL DEFAULT 0)");
  const k1 = newKey();
  const k2 = newKey();
  const json = stran(300, 7);
  zKljucem(k1, () => db.prepare("INSERT INTO zvezek_elementi (student_id, ime, vsebina, velikost) VALUES (1, ?, ?, ?)").run(seal("Ime"), sealStisnjeno(json), json.length));
  zKljucem(k2, () => migrateEncryption(db), `k1:${k1}`);
  zKljucem(k2, () => {
    const r = db.prepare("SELECT ime, vsebina FROM zvezek_elementi").get();
    assert.equal(unseal(r.vsebina, null), json);
    assert.equal(unseal(r.ime, null), "Ime");
    assert.ok(jeStisnjeno(r.vsebina), "ostane stisnjen");
    assert.ok(!jeStisnjeno(r.ime), "navaden ostane navaden");
    const st = encryptionStats(db).find((x) => x.table === "zvezek_elementi");
    assert.equal(st.oldKey + st.unreadable + st.plain, 0, JSON.stringify(st));
  });
});

test("I-02: oblika je overjena: dešifriranje brez oznake (starejši strežnik, odstranjen »!«) vrne nadomestno besedilo, ne stisnjenih bajtov", () => {
  zKljucem(newKey(), () => {
    const json = stran(200, 3);
    const z = sealStisnjeno(json);
    // Odstranjen »!«: unseal ga obravnava kot navaden zapis.
    const brez = z.slice(0, PREFIX.length + 9) + z.slice(PREFIX.length + 10);
    assert.equal(unseal(brez, null), null);
    // Starejši unseal (brez AAD in brez razširitve), kot na origin/main: base64 preskoči »!«, GCM mora pasti.
    const key = Buffer.from(process.env.EVKLID_DATA_KEY, "base64");
    const raw = Buffer.from(z.slice(PREFIX.length + 9), "base64");
    const d = crypto.createDecipheriv("aes-256-gcm", key, raw.subarray(0, 12));
    d.setAuthTag(raw.subarray(12, 28));
    assert.throws(() => Buffer.concat([d.update(raw.subarray(28)), d.final()]), /authenticate/);
  });
});

test("I-02: besedilo nad mejo razširitve se zapiše navadno (seal), da ga je vedno mogoče prebrati", () => {
  zKljucem(newKey(), () => {
    const velik = "c".repeat(NAJVEC_RAZSIRJENO + 10);
    const z = sealStisnjeno(velik);
    assert.equal(jeStisnjeno(z), false);
    assert.equal(unseal(z), velik);
    const vecbajtni = "č".repeat(NAJVEC_RAZSIRJENO / 2 + 1); // pod mejo v znakih, nad mejo v bajtih UTF-8
    assert.equal(jeStisnjeno(sealStisnjeno(vecbajtni)), false);
    assert.equal(unseal(sealStisnjeno(vecbajtni)), vecbajtni);
  });
});

test("I-02: menjava ključa šteje razširjeno dolžino stisnjenih zapisov k meji paketa (~8 MB), da ne zadrži strežnika", () => {
  const db = openDb(":memory:").db;
  db.exec("CREATE TABLE IF NOT EXISTS zvezek_elementi (id INTEGER PRIMARY KEY, student_id INTEGER, ime TEXT NOT NULL, vsebina TEXT NOT NULL, velikost INTEGER NOT NULL DEFAULT 0)");
  const k1 = newKey();
  const k2 = newKey();
  // 12 strani po ~1,5 MB besedila; stisnjene so vsaka majhna, skupaj ~18 MB besedila → vsaj 2 paketa.
  const json = JSON.stringify({ v: 1, poteze: Array.from({ length: 12000 }, (_, i) => ({ o: "pero", t: [i % 97, 3, 50, 1, 1, 0] })), predmeti: [] }).padEnd(1_500_000, " ");
  zKljucem(k1, () => {
    const ins = db.prepare("INSERT INTO zvezek_elementi (student_id, ime, vsebina, velikost) VALUES (1, ?, ?, ?)");
    for (let i = 0; i < 12; i++) ins.run(seal("Ime"), sealStisnjeno(json), json.length);
    assert.ok(db.prepare("SELECT SUM(length(vsebina)) AS n FROM zvezek_elementi").get().n < 8 * 1024 * 1024, "shranjeno je pod mejo paketa");
  });
  const paketi = zKljucem(k2, () => [...encryptionSteps(db)].filter((s) => s.table === "zvezek_elementi"), `k1:${k1}`);
  assert.ok(paketi.length >= 2, `paketov: ${paketi.length}`);
  assert.equal(paketi.at(-1).changed, 12);
  zKljucem(k2, () => assert.equal(unseal(db.prepare("SELECT vsebina FROM zvezek_elementi").get().vsebina, null), json));
});
