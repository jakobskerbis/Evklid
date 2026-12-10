// Zlati nabor v2 (j 3. 12. 2026, načrt »Dvig AI-inštruktorja na 8,8«, faza 0): sestava javnega dela, skriti del samo
// šifriran, nova merila in skupine, števec pokritosti sodbe s kodo (scripts/meritve/pokritost-sodbe.mjs). Brez klicev API.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import { normalizeSettings } from "../../server/accounts/settings.js";
import { MERILA, SKUPINE, SKUPINE_V2, ZAUPNE, JAVNE, sestaviPrimere, vprasanjeOcenjevalcu } from "../../scripts/meritve/zlati-nabor-ocena.mjs";
import { jeSifrirano } from "../../scripts/meritve/preizkus3-sifra.mjs";
import { izmeri, povzemi } from "../../scripts/meritve/pokritost-sodbe.mjs";

const beri = (p) => JSON.parse(fs.readFileSync(new URL(p, import.meta.url), "utf8"));
const v2 = beri("../fixtures/zlati-nabor/v2.json").primeri;

// vrsta → skupina, obvezna merila in ocena pedagogike (spec nabora v2)
const VRSTE = {
  napacen_korak: ["korak", ["napaka", "prvi_korak"], false],
  pravilen: ["korak", ["napaka", "pricakovano"], false],
  alternativni: ["korak", ["napaka", "postopek"], false],
  nepopoln: ["korak", ["napaka", "prvi_korak"], false],
  tuja_resitev: ["korak", ["napaka", "prvi_korak"], false],
  domena: ["korak", ["napaka", "prvi_korak"], false],
  napacen_postopek: ["korak", ["napaka", "postopek"], false],
  ne_razumem: ["razlaga", ["nova_metoda", "poenostavi"], true],
  znanost: ["znanost", ["napaka", "predstava"], false],
  dvoumno: ["negotovo", ["negotovost"], false],
  namigi: ["namigi", ["namig", "ne_izda"], true],
  dolg: ["dolgi", ["kontekst"], true],
};

test("v2: skupine in merila so znana; skrito in preizkus3 nista javna", () => {
  for (const s of SKUPINE_V2) assert.ok(SKUPINE.includes(s) && JAVNE.includes(s), s);
  for (const s of ZAUPNE) assert.ok(SKUPINE.includes(s) && !JAVNE.includes(s), s);
  for (const m of ["prvi_korak", "postopek", "negotovost", "nova_metoda", "namig", "kontekst"]) assert.ok(MERILA[m]?.length > 50, m);
});

test("v2 javni del: vsaj 80 primerov, vse vrste, veljaven profil, merila po vrsti, reference", () => {
  assert.ok(v2.length >= 80, `${v2.length}`);
  assert.equal(new Set(v2.map((p) => p.id)).size, v2.length);
  const st = {};
  for (const p of v2) {
    assert.match(p.id, /^v2-[a-z0-9-]+$/, p.id);
    const def = VRSTE[p.vrsta];
    assert.ok(def, `${p.id}: vrsta ${p.vrsta}`);
    st[p.vrsta] = (st[p.vrsta] || 0) + 1;
    assert.equal(p.skupina, def[0], p.id);
    for (const m of def[1]) assert.ok(p.merila.includes(m), `${p.id}: manjka ${m}`);
    for (const m of p.merila) assert.ok(MERILA[m], `${p.id}: ${m}`);
    assert.equal(!!p.pedagogika, def[2], `${p.id}: pedagogika`);
    assert.ok(p.referenca?.length > 40, p.id);
    assert.ok(p.krogi.length >= 1 && p.krogi.every((k) => typeof k === "string" && k.trim().length > 1), p.id);
    for (const z of p.zgodovina || []) assert.ok(["ucenec", "instruktor"].includes(z.vloga) && z.besedilo.length > 1, p.id);
    assert.equal(p.vir?.vrsta, "avtorsko", `${p.id}: javni del samo avtorske naloge`);
    assert.ok(p.preverba?.length > 5, `${p.id}: preverba`);
    const s = normalizeSettings(p.profil);
    assert.equal(s.subject, p.profil.subject, p.id);
    assert.equal(s.educational_track, p.profil.educational_track, p.id);
    assert.equal(s.curriculum_level, p.profil.curriculum_level, p.id);
  }
  assert.deepEqual(Object.keys(st).sort(), Object.keys(VRSTE).sort());
  // Dolgi pogovori: vsaj en z 20 učenčevimi sporočili (40 sporočil s inštruktorjem).
  assert.ok(v2.some((p) => p.vrsta === "dolg" && p.krogi.length >= 20));
});

test("v2 skriti del: samo šifriran, brez besedil v čistem zapisu", () => {
  const enc = fs.readFileSync(new URL("../fixtures/zlati-nabor/v2-skrito.enc", import.meta.url), "utf8");
  assert.ok(jeSifrirano(enc));
  assert.doesNotMatch(enc, /v2s-|referenca|krogi|"besedilo"/);
});

test("sestaviPrimere: v2 obdrži zgodovino, vrsto in pedagogiko; skriti primeri v skupini skrito", () => {
  const p = v2.find((x) => x.zgodovina?.length) || v2[0];
  const [a] = sestaviPrimere({ v2: [p] });
  assert.equal(a.skupina, p.skupina);
  assert.equal(a.vrsta, p.vrsta);
  assert.equal(a.pedagogika, !!p.pedagogika);
  if (p.zgodovina?.length) assert.deepEqual(a.zgodovina, p.zgodovina);
  const [b] = sestaviPrimere({ skrito: [{ ...p, id: "v2s-x" }] });
  assert.equal(b.skupina, "skrito");
  // Ocenjevalec dobi novo merilo z opisom.
  assert.match(vprasanjeOcenjevalcu({ ...a, merila: ["prvi_korak"] }, [{ ucenec: "x", evklid: "y" }]), /FIRST wrong step/);
});

test("pokritost sodbe s kodo: brez lažnih potrditev in brez lažnih alarmov na naborih", () => {
  // v2 zdaj: 3 primeri z ločeno nalogo, koda ne presodi nobenega (ostali 55 v vrstici »brez ločene naloge«).
  const izid = povzemi(izmeri());
  for (const [ime, s] of Object.entries(izid)) {
    assert.equal(s.laznePotrditve, 0, `${ime}: lažne potrditve`);
    assert.equal(s.lazniAlarmi, 0, `${ime}: lažni alarmi`);
    assert.equal(s.napacenPostopekPotrjen, 0, `${ime}: napačen postopek potrjen`);
    assert.ok(s.n > 0, ime);
  }
});
