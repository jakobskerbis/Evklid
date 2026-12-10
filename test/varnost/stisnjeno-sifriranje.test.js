// I-02 (načrt 9,5): stisnjeno šifriranje (sealStisnjeno) za velike zapise, npr. poteze zvezka. Šifrirano se ne da
// stisniti, zato stisnemo pred šifriranjem. server/varnost/crypto-polje.js, menjava ključa v server/varnost/zasebnost.js.
import { test } from "node:test";
import assert from "node:assert/strict";
import crypto from "node:crypto";
import zlib from "node:zlib";
import { seal, sealStisnjeno, jeStisnjeno, unseal, isEncrypted, newKey, NAJVEC_RAZSIRJENO, UNREADABLE, PREFIX } from "../../server/varnost/crypto-polje.js";
import { migrateEncryption, encryptionStats } from "../../server/varnost/zasebnost.js";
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
    const velik = "a".repeat(NAJVEC_RAZSIRJENO + 1);
    const z = sealStisnjeno(velik);
    assert.ok(z.length < 20_000, "stisnjeno je majhno");
    assert.equal(unseal(z), UNREADABLE);
    assert.equal(unseal(z, null), null);
    const tocno = "b".repeat(NAJVEC_RAZSIRJENO);
    assert.equal(unseal(sealStisnjeno(tocno)), tocno, "tik pod mejo se prebere");
    // Spremenjen šifrirani del: preverjanje avtentičnosti (GCM) zavrne.
    const ok = sealStisnjeno("zvezek");
    const pokvarjen = ok.slice(0, -4) + (ok.at(-4) === "A" ? "B" : "A") + ok.slice(-3);
    assert.equal(unseal(pokvarjen, null), null);
    // Šifrirano, a ne stisnjeno, z oznako »!«: razširitev pade, ne sesuje.
    const k = process.env.EVKLID_DATA_KEY;
    const key = Buffer.from(k, "base64");
    const id = crypto.createHash("sha256").update(key).digest("hex").slice(0, 8);
    const iv = crypto.randomBytes(12);
    const c = crypto.createCipheriv("aes-256-gcm", key, iv);
    const body = Buffer.concat([c.update(Buffer.from("ni deflate")), c.final()]);
    assert.equal(unseal(`${PREFIX}${id}:!${Buffer.concat([iv, c.getAuthTag(), body]).toString("base64")}`, null), null);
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
