// Uči se (j, 4. 11. 2026): en gumb v zgornji in spodnji vrstici, v njem Učbenik | Laboratorij | 3D svet. Odpre se zadnji
// uporabljeni zavihek (localStorage evklid.uciZavihek), med zamrznitvijo Laboratorija in 3D sveta (j, 1. 12. 2026) pa
// vedno Učbenik (UCI_ODPRI_UCBENIK); stare poti (pogled textbook/lab, ?pogled=, ukaz inštruktorju)
// izberejo pravi zavihek; iz lekcije en dotik odpre poskus ali 3D pogled iste teme (samo iz kataloga).
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import SL from "../../public/i18n/sl.js";
import { SIM_TOPICS, simsForTopic, labExperiments } from "../../public/sim/katalog.js";
import { lessonLinks, lessonView } from "../../server/vsebina/textbook.js";
import { openWindowIntent, WINDOW_VIEWS } from "../../server/instruktor/chat-settings.js";
import { appIzvor, appDel, appFunkcija } from "../pomocniki/app-izvor.js"; // public/app.js z deli v public/aplikacija/

const read = (p) => fs.readFileSync(new URL(`../../${p}`, import.meta.url), "utf8");
const html = read("public/index.html");

// Najmanjši DOM za public/ucenje/uci-se.js: gumbi preklopnika in trije zavihki.
const mem = new Map();
globalThis.localStorage = {
  getItem: (k) => (mem.has(k) ? mem.get(k) : null),
  setItem: (k, v) => mem.set(k, String(v)),
  removeItem: (k) => mem.delete(k),
};
const el = (data = {}) => {
  const cls = new Set();
  const attrs = {};
  return {
    dataset: data,
    hidden: false,
    tabIndex: 0,
    classList: { toggle: (c, on) => (on ? cls.add(c) : cls.delete(c)), contains: (c) => cls.has(c) },
    setAttribute: (k, v) => (attrs[k] = v),
    getAttribute: (k) => attrs[k],
  };
};
const buttons = ["textbook", "lab", "3d"].map((v) => el({ uciTab: v }));
const panes = { textbook: el(), lab: el(), "3d": el() };
globalThis.document = {
  documentElement: { lang: "sl" },
  querySelector: () => null,
  querySelectorAll: (sel) => (sel === "[data-uci-tab]" ? buttons : []),
  getElementById: (id) => panes[id.replace(/^view-/, "")] || null,
};
const load = (v) => import(`../../public/ucenje/uci-se.js?v=${v}`);

test("Uči se replaces the Učbenik and Laboratorij buttons on top and in the phone bar", () => {
  const top = html.match(/<nav class="tabs"[\s\S]*?<\/nav>/)[0];
  const bar = html.match(/<nav id="tabbar"[\s\S]*?<\/nav>/)[0];
  for (const nav of [top, bar]) {
    assert.match(nav, /data-view="uci"><i data-icon="graduation-cap"><\/i><span data-i18n="nav.learn">Uči se<\/span>/);
    assert.doesNotMatch(nav, /data-view="(textbook|lab)"/);
  }
  // Spodnja vrstica: Učna pot, Uči se, Inštruktor, četrto mesto (Tekmovanja ali NPZ/Matura), Jaz.
  assert.deepEqual([...bar.matchAll(/data-view="([\w-]+)"/g)].map((m) => m[1]), ["path", "uci", "chat", "competition", "me"]);
  assert.match(bar, /id="competition-tab-m"/);
  assert.doesNotMatch(html, /data-go="lab"/, "Laboratorij ni več vrstica pod Jaz");
  // Pogled »Uči se«: preklopnik z vlogo tablist in trije zavihki (obstoječi pogledi, ne kopije).
  const uci = html.match(/<main id="view-uci"[\s\S]*?<\/main>/)[0];
  assert.match(uci, /class="seg uci-tabs" role="tablist"/);
  assert.deepEqual([...uci.matchAll(/data-uci-tab="([\w-]+)" aria-controls="view-\1"/g)].map((m) => m[1]), ["textbook", "lab", "3d"]);
  for (const v of ["textbook", "lab", "3d"]) assert.match(uci, new RegExp(`<section id="view-${v}" class="uci-pane[^"]*" role="tabpanel"`));
  assert.equal((html.match(/id="view-textbook"/g) || []).length, 1);
  assert.equal((html.match(/id="lab-content"/g) || []).length, 1);
  assert.match(html, /<link rel="stylesheet" href="uci.css">/);
});

test("last tab: textbook by default, every choice is saved on the device; frozen Lab and 3D: Uči se opens on Učbenik", async () => {
  mem.clear();
  const a = await load(1);
  assert.equal(a.uciTab(), "textbook");
  a.setUciTab("lab");
  assert.equal(a.uciTab(), "lab");
  assert.equal(mem.get("evklid.uciZavihek"), "lab");
  assert.deepEqual(buttons.map((b) => b.classList.contains("active")), [false, true, false]);
  assert.deepEqual(buttons.map((b) => b.getAttribute("aria-selected")), ["false", "true", "false"]);
  assert.deepEqual(Object.values(panes).map((p) => p.hidden), [true, false, true]);
  a.setUciTab("nekaj"); // neznan zavihek se prezre
  assert.equal(a.uciTab(), "lab");
  a.setUciTab("3d");
  assert.equal(mem.get("evklid.uciZavihek"), "3d");
  // Nova seja (osvežena stran): »Uči se« odpre zadnji zavihek; dokler sta Laboratorij in 3D svet zamrznjena, Učbenik.
  const b = await load(2);
  assert.equal(b.UCI_ODPRI_UCBENIK, true, "j, 1. 12. 2026: Laboratorij in 3D svet sta zamrznjena");
  assert.equal(b.uciTab(), b.UCI_ODPRI_UCBENIK ? "textbook" : "3d");
  // Gumb »Uči se« iz drugega pogleda (odpriUci): Učbenik, tudi če je bil izbran Laboratorij.
  b.setUciTab("lab");
  b.odpriUci();
  assert.equal(b.uciTab(), "textbook");
  assert.deepEqual(Object.values(panes).map((p) => p.hidden), [false, true, true]);
  // Pokvarjena vrednost ali shramba, ki ne dela (zasebno okno): Učbenik.
  mem.set("evklid.uciZavihek", "<script>");
  assert.equal((await load(3)).uciTab(), "textbook");
  const keep = globalThis.localStorage;
  globalThis.localStorage = {
    getItem() {
      throw new Error("blokirano");
    },
    setItem() {
      throw new Error("blokirano");
    },
  };
  try {
    const c = await load(4);
    assert.equal(c.uciTab(), "textbook");
    c.setUciTab("lab");
    assert.equal(c.uciTab(), "lab");
  } finally {
    globalThis.localStorage = keep;
  }
});

test("old routes land on the right tab: showView, ?pogled=, the tutor's open_window and the guide", () => {
  const app = appIzvor();
  // showView("textbook" | "lab" | "3d") izbere zavihek in pokaže »Uči se«.
  assert.match(app, /if \(UCI_TABS\.includes\(name\)\) \{\s*setUciTab\(name\);\s*name = "uci";/);
  // »Uči se« kot celota iz drugega pogleda (gumb zgoraj ali spodaj, vrstica v Vodiču po aplikaciji, zavihek, povlečen
  // v novo okno): najprej odpriUci (Učbenik med zamrznitvijo), nato showView ali okno.
  assert.match(app, /function uciKotCelota\(view\) \{\s*if \(view === "uci" && currentView !== "uci" && !isFloating\("uci"\)\) odpriUci\(\);/);
  assert.match(app, /uciKotCelota\(t\.dataset\.view\);\s*showView\(t\.dataset\.view\);/);
  assert.match(app, /uciKotCelota\(row\.dataset\.guideView\);\s*showView\(row\.dataset\.guideView\);/);
  assert.match(app, /fromTab: uciKotCelota,/);
  assert.match(read("public/okna.js"), /ctx\.fromTab\?\.\(name\);[^\n]*\n\s*openWindow\(name, dropAt/);
  // Posnetek zadnjega zaslona ne pokaže zavihka, ki se ob odprtju ne bo odprl (osvežitev na Laboratoriju).
  assert.match(app, /const shotWrongTab = \(\) => UCI_ODPRI_UCBENIK && currentView === "uci" && uciTab\(\) !== "textbook";/);
  assert.match(app, /if \(shotWrongTab\(\)\) return localStorageRemove\(ZACETEK\.POSNETEK\);/);
  assert.match(app, /const START_VIEW = \["chat", "graph", "uci", \.\.\.UCI_TABS\]/);
  assert.match(app, /async function openFromTutor[\s\S]{0,200}if \(UCI_TABS\.includes\(view\)\)/);
  assert.match(app, /currentView === "uci" && uciBack\(/);
  assert.doesNotMatch(app, /currentView === "(textbook|lab)"/);
  for (const v of ["uci", "textbook", "lab", "3d"]) assert.ok(WINDOW_VIEWS.includes(v), v);
  assert.equal(openWindowIntent("odpri učbenik").view, "textbook");
  assert.equal(openWindowIntent("odpri laboratorij").view, "lab");
  assert.equal(openWindowIntent("odpri 3d svet").view, "3d");
  assert.equal(openWindowIntent("pokaži atlas"), null, "»atlas« sam je lahko tudi zemljepisni");
  // Lekcija (openLesson) in Laboratorij (»Odpri temo v učbeniku«) še vedno kličeta showView("textbook").
  assert.match(read("public/ucenje/textbook.js"), /ctx\.showView\("textbook"\)/);
  // Uvodni ogled in vodič kažeta »Uči se«.
  assert.match(read("public/uvodni-ogled.js"), /sel: '\.tab\[data-view="uci"\]', title: "nav.learn", text: "tour.learnText"/);
  assert.match(read("public/vodic.js"), /view: "uci"/);
});

test("lesson links: only lab experiments and 3D views that the catalogue has for that topic", () => {
  const labKeys = new Set(labExperiments().map((x) => x.key));
  let n = 0;
  for (const topicId of Object.keys(SIM_TOPICS)) {
    const demos = simsForTopic(topicId);
    for (const k of lessonLinks(demos)) {
      n++;
      if (k.kind === "lab") assert.ok(labKeys.has(k.key), `${topicId}: ${k.key} ni v laboratoriju`);
      else assert.ok(demos.some((d) => d.id === `3d-${k.id}`), `${topicId}: 3D ${k.id} ni v katalogu`);
      assert.ok(k.title, `${topicId}: povezava brez naslova`);
    }
  }
  assert.ok(n >= 10, `le ${n} povezav`);
  assert.deepEqual(lessonView("FIZ-OS-9/upor-in-ohmov-zakon").links, [{ kind: "lab", key: "lab-ohm", title: "Ohmov zakon: tok in napetost" }]);
  // Brez poskusa v katalogu ni povezave (nič izmišljenega).
  assert.deepEqual(lessonLinks([{ id: "graf", title: "Graf", opts: {} }]), []);
  // 3D model iz kataloga (3d-<id>) in isti poskus z enakimi možnostmi le enkrat.
  assert.deepEqual(
    lessonLinks([
      { id: "3d-celica-zivalska", title: "Živalska celica", opts: {} },
      { id: "lab-ohm", title: "A", opts: {} },
      { id: "lab-ohm", title: "B", opts: {} },
    ]),
    [
      { kind: "3d", id: "celica-zivalska", title: "Živalska celica" },
      { kind: "lab", key: "lab-ohm", title: "Ohmov zakon: tok in napetost" },
    ],
  );
  // Faks lekcija: začetne vrednosti iz kataloga gredo z gumbom »Poglej v 3D« (odpre se s podrobnostmi za faks).
  const faks = lessonView("UNI-ULFKKT-NMOVZ/zgradba-celice").links.find((k) => k.id === "celica-zivalska");
  assert.deepEqual(faks?.zacetek, { faks: "1" });
  assert.equal(lessonLinks([{ id: "3d-celica-zivalska", title: "Ž", opts: { zacetek: { faks: false } } }])[0].zacetek, undefined);
  assert.equal(lessonLinks(simsForTopic("BIO-OS-8/celica-pod-mikroskopom")).find((k) => k.id === "celica-zivalska")?.zacetek, undefined);
  // Odjemalec: gumb nese data-zacetek in ga poda open3d (ta ga doda v /3d#<id>?faks=1).
  const tb = read("public/ucenje/textbook.js");
  assert.match(tb, /data-zacetek=/);
  assert.match(tb, /ctx\.open3d\?\.\([^;]*b\.dataset\.zacetek/);
});

test("3D world: the /3d page in a frame closes itself and asks the tutor through the app", () => {
  const stran = read("public/3d/stran.js");
  assert.match(stran, /else if \(vgrajeno\) starsu\(\{ tip: "zapri3d" \}\)/);
  // »Vprašaj inštruktorja« iz atlasa in iz okna dela v modelu gre skozi isto pot (vgrajeno.js) z naslovom za vrnitev.
  assert.match(read("public/3d/vgrajeno.js"), /if \(vgrajeno\) \{\s*starsu\(\{ tip: "vprasaj", besedilo, vrni, oznaka, kontekst \}\)/);
  assert.match(read("public/3d/atlas.js"), /vprasajInstruktorja\(t\("a3\.askText"[^;]*vrni: `atlas\?izberi=\$\{encodeURIComponent\(r\.id\)\}`/);
  assert.match(stran, /vprasajInstruktorja\(t\("a3\.askPartText"[\s\S]*?vrni: `\$\{id\}\?del=\$\{encodeURIComponent\(d\.id\)\}`/);
  assert.match(stran, /odpriModel\(mount, mod, \{[^}]*vprasaj \}\)/);
  assert.match(read("public/3d/pregledovalnik.js"), /typeof opts\.vprasaj === "function"/);
  const uci = read("public/ucenje/uci-se.js");
  assert.match(uci, /e\.origin !== location\.origin \|\| e\.source !== full\.frame\.contentWindow/);
  assert.match(uci, /frame\.src = `\/3d\?vgrajeno=1&raven=\$\{ravenProfila\(\)\}\$\{sid \? `&ucenec=\$\{sid\}` : ""\}#/);
  assert.match(read("public/3d/vgrajeno.js"), /window\.parent\.location\.origin === location\.origin/);
});

test("Uči se texts exist in Slovenian, without banned words", () => {
  for (const k of ["nav.learn", "tour.learnText", "tb.inLab", "tb.in3d", "tb.openLab", "tb.open3d", "uci.labOffline", "nav.textbook", "nav.lab", "a3.hubTitle"]) assert.ok(SL[k], k);
  for (const k of ["tour.learnText", "tb.in3d", "tb.open3d"]) assert.doesNotMatch(SL[k], /model/i, k);
  assert.match(SL["tb.openLab"], /\{title\}/);
});

test("stored tab orders and window layouts from before Uči se move to it (Učbenik's place, size and open window)", async () => {
  const { fromOld, uciLayout } = await import("../../public/vrstice.js");
  assert.deepEqual(fromOld(["path", "chat", "scan", "graph", "lab", "competition", "textbook"]), ["path", "chat", "scan", "graph", "competition", "uci"]);
  assert.deepEqual(fromOld(["path", "chat", "textbook", "competition", "me"]), ["path", "chat", "uci", "competition", "me"]);
  assert.deepEqual(fromOld(["path", "uci", "chat"]), ["path", "uci", "chat"]); // že novi red ostane
  const geo = { x: 700, y: 80, w: 500, h: 600, snap: null };
  assert.deepEqual(uciLayout({ geo: { textbook: geo, lab: { x: 1 }, graph: { x: 2 } }, open: ["graph", "lab", "textbook"] }), { geo: { uci: geo, graph: { x: 2 } }, open: ["graph", "uci"] });
  assert.deepEqual(uciLayout({ geo: { uci: { x: 3 }, textbook: geo }, open: ["uci"] }), { geo: { uci: { x: 3 } }, open: ["uci"] });
});

test("lesson → 3D link reads its id (data-tb-3d is not dataset.tb3d), Back closes 3D before anything else, Back from a lesson's experiment returns to the lesson", () => {
  const tb = read("public/ucenje/textbook.js");
  assert.doesNotMatch(tb, /dataset\.tb3d/);
  assert.match(tb, /getAttribute\("data-tb-3d"\)/);
  const app = appIzvor();
  const pop = appFunkcija("function backStep(");
  assert.ok(pop.indexOf("if (isOpen3d())") > 0 && pop.indexOf("if (isOpen3d())") < pop.indexOf('if (wasOverlay && currentView === "path") return true;'), "3D se mora zapreti, preden se Nazaj na Učni poti ustavi");
  assert.match(app, /openLabExperiment\(key\);\s*showView\("lab"\);\s*labFromLesson\(\);/);
});

test("Back: experiment opened from a lesson returns to the lesson, otherwise to the experiment list", async () => {
  mem.clear();
  const u = await load(5);
  const calls = [];
  u.initUci({ showTextbook: () => calls.push("textbook"), showLab: () => calls.push("lab"), stopReading() {} });
  let labOpen = true;
  const backs = { textbookBack: () => false, labBack: () => ((labOpen = false), true) };
  u.setUciTab("lab");
  u.labFromLesson();
  assert.equal(u.uciBack(backs), true);
  assert.equal(u.uciTab(), "textbook");
  assert.deepEqual(calls, ["textbook"]);
  // Poskus, odprt na seznamu: Nazaj na seznam, zavihek ostane Laboratorij; nato ni več česa zapreti.
  u.setUciTab("lab");
  labOpen = true;
  const once = { textbookBack: () => false, labBack: () => (labOpen ? ((labOpen = false), true) : false) };
  assert.equal(u.uciBack(once), true);
  assert.equal(u.uciTab(), "lab");
  assert.equal(u.uciBack(once), false);
  // Odhod iz »Uči se« ali drug zavihek pozabi, da je poskus prišel iz lekcije.
  u.labFromLesson();
  u.leaveUci();
  assert.equal(u.uciBack(once), false);
  u.labFromLesson();
  u.setUciTab("3d");
  u.setUciTab("lab");
  assert.equal(u.uciBack(once), false);
  assert.equal(u.uciTab(), "lab");
});

test("Back: a lesson opened from an experiment's topic returns to the experiment, not to the textbook index", async () => {
  mem.clear();
  const u = await load(6);
  const calls = [];
  u.initUci({ showTextbook: () => calls.push("textbook"), showLab: () => calls.push("lab"), stopReading() {} });
  u.setUciTab("lab");
  u.lessonFromLab();
  u.setUciTab("textbook"); // openLesson izbere Učbenik: oznaka ostane
  assert.equal(u.uciBack({ textbookBack: () => true, labBack: () => false }), true);
  assert.equal(u.uciTab(), "lab");
  assert.deepEqual(calls, ["lab"]);
  // Drugič Nazaj v lekciji (ki ni prišla iz poskusa): samo zapre lekcijo.
  u.setUciTab("textbook");
  assert.equal(u.uciBack({ textbookBack: () => true, labBack: () => false }), true);
  assert.equal(u.uciTab(), "textbook");
  // Odhod iz »Uči se« ali drug zavihek pozabi oznako.
  u.lessonFromLab();
  u.leaveUci();
  u.setUciTab("textbook");
  assert.equal(u.uciBack({ textbookBack: () => false, labBack: () => false }), false);
  u.lessonFromLab();
  u.setUciTab("3d");
  u.setUciTab("textbook");
  assert.equal(u.uciBack({ textbookBack: () => false, labBack: () => false }), false);
  // Z id-jem lekcije (app.js): Nazaj vrne v poskus le iz iste lekcije, ne iz druge, odprte prek kazala.
  u.setUciTab("lab");
  u.lessonFromLab("FIZ-OS-9/upor-in-ohmov-zakon");
  u.setUciTab("textbook");
  assert.equal(u.uciBack({ textbookBack: () => true, labBack: () => false, lessonId: "MAT-OS-9/linearna-funkcija" }), true);
  assert.equal(u.uciTab(), "textbook", "druga lekcija: samo zapre");
  assert.equal(u.uciBack({ textbookBack: () => false, labBack: () => false, lessonId: null }), false, "oznaka je porabljena");
  u.setUciTab("lab");
  u.lessonFromLab("FIZ-OS-9/upor-in-ohmov-zakon");
  u.setUciTab("textbook");
  assert.equal(u.uciBack({ textbookBack: () => true, labBack: () => false, lessonId: "FIZ-OS-9/upor-in-ohmov-zakon" }), true);
  assert.equal(u.uciTab(), "lab");
  // Poskus iz lekcije: app.js prebere oznako, preden gre v klepet, in jo po vrnitvi postavi nazaj.
  u.setUciTab("lab");
  u.labFromLesson();
  assert.equal(u.labIsFromLesson(), true);
  u.leaveUci();
  assert.equal(u.labIsFromLesson(), false);
});

test("Ask the tutor from an experiment or a 3D model: the chat opens with the question typed in and leads back to the same place", () => {
  const app = appIzvor();
  // En pomočnik za vse: vrnitev (← , tipka Nazaj, gumb »Nazaj na: …«) prek state.chatReturn, vprašanje samo vpisano.
  const del = appDel("function askTutorFrom(");
  const fn = del.slice(del.indexOf("function askTutorFrom("), del.indexOf("function askTutorFrom(") + 1100);
  assert.match(fn, /state\.chatReturn = /);
  assert.match(fn, /showView\("chat"\);\s*ucniKontekstConv = [^;]*;\s*state\.ucniKontekst = [^;]*;\s*if \(!\$\("#input"\)\.value\.includes\(text\)\) fillInput\(text\);/);
  assert.match(app, /Object\.defineProperty\(state, "chatReturn"/);
  assert.match(app, /\$\("#chat-return"\)\.addEventListener\("click", \(\) => chatReturnBack\(\{ okno: true \}\)\)/);
  // Inštruktor v premičnem oknu: gumb »Nazaj na: …« vrne tudi takrat (glavni pogled ni klepet).
  assert.match(app, /currentView !== "chat" && !\(okno && isFloating\("chat"\)\)/);
  assert.match(html, /<button type="button" id="chat-return" class="secondary small chat-return" hidden><\/button>/);
  assert.match(app, /askTutorFrom\(text, \{ view: "lab", oznaka, kontekst, open: \(\) => izLekcije && labFromLesson\(\) \}\)/);
  assert.match(app, /askTutor: \(text, vrni = null\) => \{\s*askTutorFrom\(text, vrni \? \{ \.\.\.vrni, view: currentView === "chat" \? null : "uci" \} : null\);/);
  // Vrnitev velja le v pogovoru vprašanja; drug profil je ne podeduje (pregled 2, #963).
  assert.match(app, /conv: state\.conversationId \?\? "nov"/);
  assert.match(app, /if \(state\.chatReturn\?\.conv === "nov"\) state\.chatReturn\.conv = conv\.id;/);
  assert.match(app, /state\.paperCtx = null; \/\/ skrit kontekst pole ne gre v pogovor drugega profila\s*state\.ucniKontekst = null;\s*state\.chatReturn = null;/);
  // Poskus: gumb le pri odklenjenem poskusu, oznaka je ime poskusa.
  const lab = read("public/ucenje/laboratorij.js");
  assert.match(lab, /x\.locked \|\| !D\.askTutor \? "" : `<button type="button" class="secondary lab-ask" data-lab-ask>/);
  assert.match(lab, /if \(!x \|\| x\.locked\) return;/);
  // Med maturitetnim poskusom (lab-matura.js → mount.dataset.matura) inštruktor ne pomaga: gumb skrit, klik ne odpre klepeta.
  assert.match(lab, /if \(mount\?\.dataset\.matura === "tece"\) return;/);
  assert.match(read("public/lab.css"), /\.lab-stage:has\(\.lab-mount\[data-matura="tece"\]\) \.lab-ask \{ display: none; \}/);
  assert.match(lab, /D\.askTutor\?\.\(t\("lab\.askText", \{ title: x\.title \}\), x\.title, kontekst\)/);
  // Sporočilo iz okvirja /3d: naslov za vrnitev gre v askTutor.
  const uci = read("public/ucenje/uci-se.js");
  assert.match(uci, /const vrni = vrnitev3d\(msg\.vrni, msg\.oznaka\);[\s\S]{0,400}close3d\(\);\s*D\.askTutor\(msg\.besedilo\.slice\(0, 2000\), vrni && kontekst \? \{ \.\.\.vrni, kontekst \} : vrni\);/);
  for (const k of ["chat.returnTo", "lab.askText", "a3.askPartText"]) assert.ok(SL[k], k);
  assert.match(SL["chat.returnTo"], /\{ime\}/);
  assert.match(SL["lab.askText"], /\{title\}/);
  assert.match(SL["a3.askPartText"], /\{naslov\}[\s\S]*\{ime\}/);
  // Enotno ime gumba (j, 24. 11. 2026): nikjer več »Vprašaj Evklida«.
  assert.equal(SL["scan.askStep"], "Vprašaj inštruktorja");
  assert.doesNotMatch(SL["scan.askAll"], /Evklid/);
});

test("3D return address from the frame is checked: only a model id and short simple parameters", async () => {
  const u = await load(7);
  const ok = u.vrnitev3d("celica-zivalska?del=jedro", "Živalska celica: jedro");
  assert.equal(ok.oznaka, "Živalska celica: jedro");
  assert.equal(typeof ok.open, "function");
  assert.equal(u.vrnitev3d("atlas?izberi=Femur.r", "  Stegnenica ").oznaka, "Stegnenica");
  for (const bad of ["../x", "Celica", "a b", "", 5, null, "x".repeat(400)]) assert.equal(u.vrnitev3d(bad, "x"), null, String(bad));
});

// 3D čez cel zaslon: okvir, ki se ne oglasi, ne sme ujeti učenca (iPad: črn zaslon brez gumba). Po 8 s gumb »Zapri«.
test("3D v okvirju: brez »pripravljen« v 8 s se pokaže »Zapri«, ki zapre okvir; »pripravljen« ga skrije", async (t) => {
  const { cuvaj3d } = await import("../../public/3d/vgrajeno.js");
  t.mock.timers.enable({ apis: ["setTimeout"] });
  const prejDoc = globalThis.document;
  const el = (tag) => {
    const x = {
      tag,
      className: "",
      textContent: "",
      otroci: [],
      isConnected: true,
      poslusalci: {},
      setAttribute() {},
      append(...o) {
        for (const c of o) (c.stars = x), x.otroci.push(c);
      },
      remove() {
        if (x.stars) x.stars.otroci = x.stars.otroci.filter((c) => c !== x);
      },
      addEventListener(d, f) {
        x.poslusalci[d] = f;
      },
    };
    return x;
  };
  globalThis.document = { createElement: el };
  try {
    const tr = (k) => k;
    // okvir, ki nikoli ne odgovori
    const okvir = el("div");
    let zaprto = 0;
    const c = cuvaj3d(okvir, { zapri: () => zaprto++, t: tr });
    t.mock.timers.tick(7999);
    assert.equal(okvir.otroci.length, 0, "pred 8 s ni gumba");
    t.mock.timers.tick(1);
    const plast = okvir.otroci[0];
    assert.equal(plast?.className, "uci-3d-zastoj");
    assert.deepEqual(plast.otroci.map((o) => o.textContent), ["a3.slow", "a3.close"]);
    plast.otroci[1].poslusalci.click();
    assert.equal(zaprto, 1, "»Zapri« zapre okvir");
    // pozni »pripravljen« skrije sporočilo
    c.pripravljen();
    assert.equal(okvir.otroci.length, 0);
    // okvir, ki odgovori pravočasno: gumba ni
    const hiter = el("div");
    cuvaj3d(hiter, { zapri() {}, t: tr }).pripravljen();
    t.mock.timers.tick(20000);
    assert.equal(hiter.otroci.length, 0);
    // napaka v okvirju: takoj samo gumb »Zapri«
    const napaka = el("div");
    cuvaj3d(napaka, { zapri() {}, t: tr }).napaka();
    assert.deepEqual(napaka.otroci[0].otroci.map((o) => o.textContent), ["a3.close"]);
    // zaprt okvir (ustavi): nič več
    const zaprt = el("div");
    cuvaj3d(zaprt, { zapri() {}, t: tr }).ustavi();
    t.mock.timers.tick(20000);
    assert.equal(zaprt.otroci.length, 0);
  } finally {
    globalThis.document = prejDoc;
  }
});

test("3D v okvirju: stran /3d javi »pripravljen« in »napaka«, open3d ima čuvaja, zapiranje ga ustavi", () => {
  const uci = read("public/ucenje/uci-se.js");
  assert.match(uci, /const cuvaj = cuvaj3d\(el, \{ zapri: close3d, t \}\);/);
  assert.match(uci, /msg\.tip === "pripravljen"\) full\.cuvaj\.pripravljen\(\)/);
  assert.match(uci, /msg\.tip === "napaka"\) full\.cuvaj\.napaka\(\)/);
  assert.match(uci, /cuvaj\.ustavi\(\);/);
  const stran = read("public/3d/stran.js");
  assert.match(stran, /javiStarsu\(glavni\.querySelector\(":scope > \.k3-napaka"\) \? "napaka" : "pripravljen"\)/);
  assert.match(stran, /javiStarsu\("napaka"\)/);
  assert.match(read("public/uci.css"), /\.uci-3d-zastoj \{/);
  for (const k of ["a3.slow", "a3.close", "a3.contextLost", "a3.reload"]) assert.ok(SL[k], k);
});

test("Lekcija iz 3D modela: odpre lekcijo, Nazaj iz iste lekcije spet odpre model (#A4)", async () => {
  mem.clear();
  const u = await load(31);
  const odprte = [];
  u.initUci({ showTextbook() {}, showLab() {}, stopReading() {}, openLesson: (id) => odprte.push(id) });
  let model = 0;
  assert.equal(u.lekcijaIz3d("../x", () => model++), false, "le pravi id lekcije");
  assert.equal(u.lekcijaIz3d("BIO-OS-8/celicni-organeli", () => model++), true);
  assert.deepEqual(odprte, ["BIO-OS-8/celicni-organeli"]);
  // Teme fakultet in tekmovanj (teme3d jih vrne) se tudi odprejo.
  for (const id of ["UNI-ULBF-ABIOCEL/celicni-organeli", "FIZ-TEK-SS/elektrostatika"]) assert.equal(u.lekcijaIz3d(id), true, id);
  odprte.length = 0;
  u.lekcijaIz3d("BIO-OS-8/celicni-organeli", () => model++);
  u.setUciTab("textbook");
  assert.equal(u.uciBack({ textbookBack: () => true, labBack: () => false, lessonId: "BIO-OS-8/celicni-organeli" }), true);
  assert.equal(model, 1, "model se odpre znova");
  assert.equal(u.uciBack({ textbookBack: () => false, labBack: () => false, lessonId: null }), false, "oznaka je porabljena");
  // Druga lekcija (prek kazala) samo zapre; odhod iz Uči se pozabi oznako.
  u.lekcijaIz3d("BIO-OS-8/celicni-organeli", () => model++);
  u.setUciTab("textbook");
  assert.equal(u.uciBack({ textbookBack: () => true, labBack: () => false, lessonId: "MAT-OS-9/linearna-funkcija" }), true);
  assert.equal(model, 1);
  u.lekcijaIz3d("BIO-OS-8/celicni-organeli", () => model++);
  u.leaveUci();
  u.setUciTab("textbook");
  assert.equal(u.uciBack({ textbookBack: () => false, labBack: () => false }), false);
  // Stran /3d: gumb le v okvirju aplikacije z učencem, sporočilo »lekcija« z id-jem teme.
  const stran = read("public/3d/stran.js");
  assert.match(stran, /if \(vgrajeno && UCENEC\) desno\.append\(gumbLekcije\(id, mod\.info\.naslov\)\)/);
  assert.match(stran, /starsu\(\{ tip: "lekcija", id: tema\.id, vrni: id, oznaka: naslov \}\)/);
  assert.match(read("public/ucenje/uci-se.js"), /&ucenec=\$\{sid\}/);
  assert.ok(SL["a3.lesson"]);
});

test("teme3d: teme, ki uporabljajo 3D model, najprej učenčeva pot; vsak 3D model iz kataloga ima vsaj eno temo", async () => {
  const { teme3d } = await import("../../server/orodja/laboratorij.js");
  const t = teme3d("celica-zivalska", "BIO-OS-8");
  assert.ok(t.length >= 2 && t.length <= 8);
  assert.ok(t[0].id.startsWith("BIO-OS-8/"));
  assert.ok(t.every((x) => x.id && x.name && !("rank" in x)));
  assert.deepEqual(teme3d("../etc"), []);
  assert.deepEqual(teme3d("ni-takega-modela"), []);
  // Vsaka vrnjena tema mora skozi preverjanje id-ja v public/ucenje/uci-se.js (sicer vrstica v seznamu ne naredi nič).
  const u = await load(32);
  for (const x of Object.keys(SIM_TOPICS)) assert.ok(u.lekcijaIz3d(x), x);
  const modeli = new Set(Object.keys(SIM_TOPICS).flatMap((id) => simsForTopic(id).map((d) => d.id)).filter((x) => x.startsWith("3d-")));
  for (const m of modeli) assert.ok(teme3d(m.slice(3)).length >= 1, m);
});

test("3D svet: »Poskusi znova« brez napake.js po neuspelem uvozu modula osveži stran, sicer naloži znova", async () => {
  const { poskusiZnova3d } = await load(41);
  const klici = [];
  const znova = () => klici.push("znova");
  const osvezi = () => klici.push("osvezi");
  for (const m of [
    "Failed to fetch dynamically imported module: http://x/3d/modeli.js", // Chrome
    "Importing a module script failed.", // Safari
    "error loading dynamically imported module: http://x/3d/drevo.js", // Firefox
  ]) poskusiZnova3d(new TypeError(m), znova, osvezi)();
  poskusiZnova3d(new TypeError("Failed to fetch"), znova, osvezi)();
  poskusiZnova3d(null, znova, osvezi)();
  assert.deepEqual(klici, ["osvezi", "osvezi", "osvezi", "znova", "znova"]);
  assert.match(read("public/ucenje/uci-se.js"), /addEventListener\("click", poskusiZnova3d\(err, \(\) => show3d\(\)\), \{ once: true \}\)/);
});
