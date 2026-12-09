// Scenariji dimnega testa (del scripts/preveri-aplikacijo.cjs): računalnik, telefon, računi, dostopnost in tuj jezik.
// Koda je premaknjena brez sprememb; pomožne funkcije, nastavitve in korake dobi od glavne skripte.

module.exports = function aplikacijaScenariji({
  newPage, step, onboard, practiceTopic, intro, click, expectVisible, screen, quickStart, subjectSwitch, currentView, tab, textbook, chat,
  calculator, lab, okna, razdelilnik, oknaVsi, competition, contest, examsView, games, views, feedback, settingsChange, league, flashcards, schedule,
  scan, settle, odpriSkupino, closeTour, profileMenu, problem, UCI_TABS, barTab, nastavitveTelefon, currentMain, revealBar, notes, JEZIK_STROGO,
  opozorila, JEZIK,
}) {
// ---------- scenariji ----------

// Računalnik: »racunalnik« = vse (lokalno, matrika naprav, posnetki); CI teče hkrati »racunalnik-1« (profil Ana, OŠ)
// in »racunalnik-2« (Ana samo z uvodom, nato profila SŠ in fakulteta, meni profila, izpiti), vsak s svojim strežnikom.
async function desktop(browser, app, del = 0) {
  const p = await newPage(browser, false, "pc", app.base);
  p.db = app.db;
  await p.goto(app.base + "/");
  await step(p, "uvod-OS", () => onboard(p, "Ana", ["OSNOVNA_SOLA", "8. razred"]));
  if (del !== 2) await desktopOS(p, app);
  if (del !== 1) await desktopProfili(p);
  await p.context().close();
}

async function desktopOS(p, app) {
  await step(p, "naloga", () => practiceTopic(p, app.db));
  // away: vodič počaka na vrnitev na Učno pot (SŠ uvoda nima več, zato to preveri osnovnošolka).
  await step(p, "zanimanja-vodic", () => intro(p, "Ana", { interests: true, tour: "vse", away: true }));
  await step(p, "dnevni-trening", async () => {
    await click(p, "#xp-card [data-daily]", { wait: 400 });
    await expectVisible(p, "#practice .task, #practice .result, #practice p", "dnevni trening");
    await screen(p, "dnevni-trening");
    await click(p, "#back-to-path");
  });
  await step(p, "nadaljuj", () => quickStart(p));
  await step(p, "predmet-meni", () => subjectSwitch(p, "OS"));
  // Zbirke so na računalniku v meniju profila (na telefonu pod »Jaz«).
  await step(p, "profil-zbirke", async () => {
    await click(p, "#profile-btn");
    await click(p, '#profile-pop [data-act="zbirke"]', { wait: 400 });
    if ((await currentView(p)) !== "view-zbirke") throw new Error("Zbirke se iz menija profila niso odprle");
    await tab(p, "path");
  });
  for (const m of ["review", "test", "cards"]) {
    await step(p, `nacin-${m}`, async () => {
      await tab(p, "path");
      await click(p, `#modebar [data-mode="${m}"]`, { wait: 400 });
      await screen(p, `nacin-${m}`);
      await tab(p, "path");
    });
  }
  await step(p, "ucbenik", () => textbook(p, "OS"));
  await step(p, "klepet", () => chat(p, "OS"));
  await step(p, "kalkulator", () => calculator(p, "OS"));
  await step(p, "laboratorij", () => lab(p, "OS"));
  await step(p, "okna", () => okna(p, "OS"));
  await step(p, "razdelilnik", () => razdelilnik(p, "OS"));
  await step(p, "okna-vsi", () => oknaVsi(p));
  await step(p, "tekmovanja", () => competition(p, "OS"));
  await step(p, "poskusno-tekmovanje", () => contest(p, "OS"));
  await step(p, "npz-matura", () => examsView(p, "OS"));
  await step(p, "npz-trening", () => competition(p, "OS-npz", "exams"));
  await step(p, "npz-poskusni", () => contest(p, "OS-npz", "exams"));
  await step(p, "igre", () => games(p, "OS"));
  await views(p, "OS");
  await step(p, "mnenje", () => feedback(p, "OS"));
  await step(p, "nastavitve", () => settingsChange(p));
  await step(p, "lige", () => league(p));
  await step(p, "kartice", () => flashcards(p));
  await step(p, "urnik", () => schedule(p));
  await step(p, "skeniraj", () => scan(p, "OS"));
  // »Dodaj profil« se da preklicati: Nastavitve in zavihki se vrnejo.
  await step(p, "nov-profil-preklic", async () => {
    await click(p, "#profile-btn");
    await click(p, '#profile-pop [data-act="add"]', { wait: 300 });
    await p.fill('#new-student-form input[name="name"]', "Preklic");
    await click(p, '#new-student-form button[type="submit"]', { wait: 400 });
    await expectVisible(p, "#onboard-form [data-onb-cancel]", "»Prekliči« na uvodu profila");
    await click(p, "#onboard-form [data-onb-cancel]", { wait: 300 });
    if ((await currentView(p)) !== "view-settings") throw new Error("»Prekliči« ne vodi nazaj v Nastavitve");
    if (!(await p.locator(".topbar .tabs").isVisible())) throw new Error("po preklicu so zavihki še skriti");
  });
}

async function desktopProfili(p) {
  // Drugi in tretji profil: »Dodaj profil« iz menija profila.
  for (const [name, levels, lbl, opts] of [
    // SŠ (j, 20. 11. 2026): brez vprašalnika zanimanj in vodiča tudi po prvi nalogi; vodič iz Nastavitev se zapre z Esc.
    ["Bor", ["SREDNJA_SOLA", "2. letnik", "VR"], "SS", { intro: true, noIntro: true }],
    ["Cene", ["UNIVERZA", "UL", "UL-FMF", "UL-FMF-MAT", "1. letnik"], "UNI", {}],
  ]) {
    await step(p, `nov-profil-${lbl}`, async () => {
      await click(p, "#profile-btn");
      await click(p, '#profile-pop [data-act="add"]', { wait: 300 });
      await p.fill('#new-student-form input[name="name"]', name);
      await click(p, '#new-student-form button[type="submit"]', { wait: 400 });
      await onboard(p, name, levels);
      // Prva rešena naloga brez klikanja skozi temo: oznaka v profilu (kot jo shrani odgovor), nato osvežitev.
      if (opts.intro) {
        await p.evaluate(async () => {
          await fetch(`/api/students/${localStorage.getItem("studentId")}`, { method: "PUT", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ settings: { first_task: 1 } }) });
        });
        await p.reload();
        if (opts.noIntro) {
          await expectVisible(p, "#view-path #xp-card .hero", "učna pot", 8000);
          await settle(p, 2500);
          if (await p.locator(".iq-wrap").count()) throw new Error("vprašalnik zanimanj v srednji šoli");
          if (await p.locator("#tour").isVisible()) throw new Error("vodič v srednji šoli");
          await tab(p, "settings");
          await odpriSkupino(p, "#tour-again");
          await click(p, "#tour-again", { wait: 200 });
          await closeTour(p, "esc");
        } else await intro(p, name, opts);
      }
    });
    await step(p, `pot-${lbl}`, async () => {
      await click(p, "#xp-card .next-row[data-open]", { wait: 300 });
      await expectVisible(p, "#view-topic .topic-head, #view-topic #practice .task", "stran teme");
      await screen(p, `tema-${lbl}`);
      await click(p, "#back-to-path");
    });
    await step(p, `ucbenik-${lbl}`, () => textbook(p, lbl));
    if (lbl === "UNI") await step(p, "predmet-meni-UNI", () => subjectSwitch(p, lbl));
    await step(p, `klepet-${lbl}`, () => chat(p, lbl));
    if (lbl === "SS") await step(p, `tekmovanja-${lbl}`, () => competition(p, lbl));
    if (lbl === "SS") await step(p, `npz-matura-${lbl}`, () => examsView(p, lbl));
    if (lbl === "UNI")
      await step(p, "faks-brez-npz", async () => {
        if (await p.locator("#exams-tab").evaluate((t) => !t.hidden)) throw new Error("fakulteta ima zavihek NPZ in matura");
      });
    if (lbl === "UNI")
      await step(p, "faks-brez-tekmovanj", async () => {
        if (await p.locator("#competition-tab").evaluate((t) => !t.hidden)) throw new Error("fakulteta ima zavihek Tekmovanja");
      });
    await views(p, lbl);
  }
  await step(p, "meni-profila", () => profileMenu(p));
  // Izpiti: profil v tujem šolskem sistemu (zavihek »Izpiti«). Osvežitev na podstrani (Urnik)
  // preveri tudi, da zgodovina ne odpelje iz aplikacije.
  await step(p, "izpiti", async () => {
    const id = await p.evaluate(() => localStorage.getItem("studentId"));
    // Tuji sistem velja samo za ta korak: telefonski del nadaljuje z istim profilom (prej so bili telefonski
    // posnetki zato v indijskem učnem načrtu, zunanji pregled 25. 11. 2026). Prejšnje nastavitve vrnemo v finally.
    // Cele nastavitve: preklop na IN-CBSE počisti tudi study_program, study_course in subject (server/accounts/settings.js).
    p.prejsnjiId = id;
    p.prejsnjiSistem = await p.evaluate(async (id) => (await (await fetch(`/api/students/${id}`)).json()).settings || null, id);
    await p.evaluate(async (id) => {
      await fetch(`/api/students/${id}`, { method: "PUT", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ settings: { school_system: "IN-CBSE", educational_track: "SREDNJA_SOLA", curriculum_level: "Class 11", language: "sl" } }) });
    }, id);
    await tab(p, "path"); // po osvežitvi se odpre zadnji zaslon
    await p.reload();
    await settle(p, 500);
    await expectVisible(p, "#view-path #xp-card .hero", `učna pot po osvežitvi (${p.url()})`, 8000);
    await tab(p, "competition");
    await expectVisible(p, "#competition-content [data-comp-train]", "izpiti");
    if (await p.locator("#exams-tab").evaluate((t) => !t.hidden)) throw new Error("regijski sistem ima zavihek NPZ in matura");
    await screen(p, "izpiti");
    await click(p, "#competition-content [data-comp-train]", { wait: 400 });
    await expectVisible(p, "#practice .task", "naloga izpitnega treninga");
    await screen(p, "izpit-trening");
    // Razlaga ob seriji nalog: »Celotna lekcija« odpre lekcijo te teme v učbeniku.
    await expectVisible(p, "#session-side #side-lesson", "razlaga ob nalogi");
    const topic = (await p.locator("#session-side h2").innerText()).trim();
    await click(p, "#side-lesson", { wait: 500 });
    await expectVisible(p, "#view-textbook .tb-title", "lekcija iz razlage ob nalogi");
    const title = (await p.locator("#view-textbook .tb-title").innerText()).trim();
    if (title !== topic) throw new Error(`»Celotna lekcija« odpre »${title}« namesto »${topic}«`);
  });
  if (p.prejsnjiSistem)
    await p
      .evaluate(async ([id, settings]) => {
        await fetch(`/api/students/${id}`, { method: "PUT", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ settings }) });
      }, [p.prejsnjiId, p.prejsnjiSistem])
      .catch((e) => problem("pc izpiti", `nastavitev šolskega sistema ni vrnjena: ${e.message.slice(0, 100)}`));
}

// Uči se na telefonu: trije zavihki, zadnji ostane izbran, 3D svet odpre model čez cel zaslon in Nazaj ga zapre.
async function uciPhone(p) {
  for (const v of UCI_TABS) {
    await click(p, `#view-uci [data-uci-tab="${v}"]`, { wait: 300 });
    if ((await currentView(p)) !== `view-${v}`) throw new Error(`zavihek »${v}« v Uči se se ni odprl`);
    const over = await p.evaluate(() => document.documentElement.scrollWidth - innerWidth);
    if (over > 1) throw new Error(`Uči se → ${v}: vodoravno drsenje (${over} px)`);
  }
  await expectVisible(p, "#view-3d .uci-3d-veja", "veje drevesa 3D sveta", 8000);
  await screen(p, "uci-3d");
  await click(p, '#view-3d .uci-3d-veja[data-pot="matematika"]', { wait: 300 });
  await expectVisible(p, "#view-3d .uci-3d-card", "modeli v veji Matematika", 8000);
  await click(p, "#view-3d .uci-3d-card", { wait: 300 });
  // Okvir je istega izvora in si deli glavno nit: gradnja prizora (swiftshader) lahko za nekaj sekund ustavi strani.
  await p.locator(".uci-3d-full iframe").waitFor({ state: "attached", timeout: 20000 }).catch(async () => {
    throw new Error(`3D se ni odprl čez cel zaslon (${await p.evaluate(() => document.querySelectorAll(".uci-3d-full").length)} okvirjev)`);
  });
  const box = await p.locator(".uci-3d-full").boundingBox();
  if (!box || box.width < p.viewportSize().width - 1 || box.height < p.viewportSize().height - 1) throw new Error(`3D ni čez cel zaslon (${JSON.stringify(box)})`);
  const frame = p.frameLocator(".uci-3d-full iframe");
  await frame.locator("#k3-glavni > *").first().waitFor({ state: "attached", timeout: 20000 }).catch(() => {
    throw new Error("stran /3d se v okvirju ni naložila");
  });
  // »Vprašaj inštruktorja« v oknu izbranega dela: klepet z vpisanim vprašanjem, »Nazaj na: …« odpre isti model z istim delom.
  const delGumb = frame.locator(".k3-deli [data-del]").first();
  await delGumb.waitFor({ state: "attached", timeout: 30000 }).catch(() => {
    throw new Error("model v okvirju nima seznama delov");
  });
  const delId = await delGumb.getAttribute("data-del");
  await delGumb.evaluate((b) => b.click());
  await frame.locator(".k3-info .k3-vprasaj").waitFor({ state: "attached", timeout: 15000 }).catch(() => {
    throw new Error("okno dela nima gumba »Vprašaj inštruktorja«");
  });
  await screen(p, "uci-3d-del");
  await frame.locator(".k3-info .k3-vprasaj").evaluate((b) => b.click());
  await settle(p, 400);
  if (await p.locator(".uci-3d-full").count()) throw new Error("»Vprašaj inštruktorja« v 3D ne zapre okvirja");
  if ((await currentView(p)) !== "view-chat") throw new Error("»Vprašaj inštruktorja« v 3D ne odpre klepeta");
  if (!(await p.locator("#input").inputValue()).trim()) throw new Error("v klepetu ni vpisanega vprašanja iz 3D");
  await expectVisible(p, "#chat-return", "gumb »Nazaj na: …« po vprašanju iz 3D");
  await screen(p, "uci-3d-vprasaj");
  await p.locator("#input").fill("");
  await click(p, "#chat-return", { wait: 400 });
  const nazaj3d = (await p.locator(".uci-3d-full iframe").getAttribute("src").catch(() => "")) || "";
  if (!nazaj3d.includes(`del=${encodeURIComponent(delId)}`)) throw new Error(`»Nazaj na: …« ne odpre istega modela in dela (${nazaj3d || "brez okvirja"})`);
  if ((await currentView(p)) !== "view-3d") throw new Error(`pod 3D po vrnitvi iz klepeta je ${await currentView(p)}`);
  await p.goBack();
  await settle(p, 300);
  if (await p.locator(".uci-3d-full").count()) throw new Error("tipka Nazaj ne zapre 3D čez cel zaslon");
  if ((await currentView(p)) !== "view-3d") throw new Error(`po zaprtju 3D je odprt ${await currentView(p)}`);
  // Laboratorij in 3D svet sta zamrznjena (j, 1. 12. 2026, public/ucenje/uci-se.js UCI_ODPRI_UCBENIK): ob vrnitvi se »Uči se«
  // odpre na Učbeniku, ne na zadnjem zavihku (Laboratorij). Ko j ta dela odmrzne, spet view-lab.
  await click(p, '#view-uci [data-uci-tab="lab"]', { wait: 300 });
  await barTab(p, "path", { wait: 300 });
  await barTab(p, "uci", { wait: 300 });
  if ((await currentView(p)) !== "view-textbook") throw new Error(`»Uči se« se ne odpre na Učbeniku (${await currentView(p)})`);
  // Povezave iz lekcije (katalog): »Poglej v 3D« odpre pravi model čez cel zaslon (Nazaj in Esc sta preverjena zgoraj);
  // »Poskus v laboratoriju« odpre poskus, Nazaj vrne v lekcijo (ne na seznam poskusov). Klik prek DOM in dolgi roki:
  // lekcija s 3D modelom ga gradi na glavni niti in telefon brez grafične kartice med tem skoraj ne riše.
  const uciTb = async (id) => {
    await p.evaluate((id) => window.evklid.openLesson(id), id);
    await expectVisible(p, "#view-textbook .tb-links", `povezave v lekciji ${id}`, 15000);
  };
  const closeLesson = async () => {
    await p.goBack();
    await p.locator("#view-textbook .tb-title").waitFor({ state: "detached", timeout: 15000 }).catch(() => {
      throw new Error("Nazaj ne zapre lekcije");
    });
  };
  await uciTb("BIO-OS-8/dna-in-dedna-informacija");
  // Klik in Esc v enem koraku: okvir se zapre, preden začne graditi prizor.
  const src = await p.evaluate(() => {
    document.querySelector("#view-textbook .tb-link[data-tb-3d]").click();
    const f = document.querySelector(".uci-3d-full iframe")?.getAttribute("src") || "";
    document.dispatchEvent(new KeyboardEvent("keydown", { key: "Escape", bubbles: true, cancelable: true }));
    return f;
  });
  if (!/^\/3d\?vgrajeno=1(&raven=[123])?(&ucenec=\d+)?#[a-z0-9]+(-[a-z0-9]+)*(\?[\w%.-]+=[\w%.-]+(&[\w%.-]+=[\w%.-]+)*)?$/.test(src)) throw new Error(`»Poglej v 3D« v lekciji ne odpre modela (${src || "brez okvirja"})`);
  if (await p.locator(".uci-3d-full").count()) throw new Error("Esc ne zapre 3D modela iz lekcije");
  await closeLesson();
  await uciTb("FIZ-OS-8/gostota");
  await p.evaluate(() => document.querySelector("#view-textbook .tb-link[data-tb-lab]").click());
  await expectVisible(p, "#view-lab .lab-stage", "poskus iz lekcije", 15000);
  await p.goBack();
  await settle(p, 300);
  if ((await currentView(p)) !== "view-textbook") throw new Error(`Nazaj iz poskusa, odprtega v lekciji, odpre ${await currentView(p)} namesto lekcije`);
  await expectVisible(p, "#view-textbook .tb-title", "lekcija po Nazaj iz poskusa");
  await closeLesson();
}

async function phone(browser, app) {
  const p = await newPage(browser, true, "tel", app.base);
  p.db = app.db;
  await p.goto(app.base + "/");
  await settle(p, 500);
  // Profil iz baze se odpre brez uvoda (prvi profil).
  await step(p, "zagon", async () => {
    await expectVisible(p, "#view-path #xp-card .hero", "učna pot na telefonu", 8000);
    if (!(await p.locator("#tabbar").isVisible())) throw new Error("spodnja vrstica ni vidna");
    await screen(p, "pot");
  });
  // Prvi zaslon: vrstica »Skeniraj nalogo« pod današnjim treningom odpre skener (j, 18. 11. 2026).
  await step(p, "tel-pot-skeniraj", async () => {
    await click(p, "#xp-card [data-scan-home]", { wait: 300 });
    if ((await currentView(p)) !== "view-scan") throw new Error("»Skeniraj nalogo« na Učni poti ne odpre skenerja");
    // »←« v skenerju vodi nazaj, od koder je učenec prišel (Učna pot), ne na Jaz.
    await click(p, "#view-scan .me-back", { wait: 300 });
    if ((await currentView(p)) !== "view-path") throw new Error(`»←« iz skenerja, odprtega z Učne poti, odpre ${await currentView(p)}`);
    if (await p.locator('#goal-modes [data-gm="scan"]').count()) throw new Error("»Skeniraj nalogo« je na Učni poti dvakrat (tudi med bližnjicami cilja)");
    await barTab(p, "path", { wait: 300 });
    await expectVisible(p, "#view-path #xp-card .hero", "učna pot po vrnitvi iz skenerja", 8000);
  });
  // Vodič na telefonu: »Ponovi uvodni ogled« v Nastavitvah, vsi koraki (zavihki pod »Jaz« se preskočijo).
  await step(p, "tel-vodic", async () => {
    await barTab(p, "me", { wait: 200 });
    await click(p, '#view-me [data-go="settings"]', { wait: 300 });
    await odpriSkupino(p, "#tour-again");
    await click(p, "#tour-again", { wait: 200 });
    await closeTour(p, "vse");
    if ((await currentView(p)) !== "view-path") throw new Error("po vodiču ni odprta Učna pot");
  });
  await step(p, "tel-nastavitve-skupine", () => nastavitveTelefon(p));
  // Uči se (Učbenik | Laboratorij | 3D svet, j 4. 11.), Inštruktor in četrto mesto: Tekmovanja ali NPZ/Matura.
  const fourth = await p.locator("#competition-tab-m").getAttribute("data-view");
  for (const v of ["uci", "chat", fourth]) {
    await step(p, `zavihek-${v}`, async () => {
      await barTab(p, v, { wait: 300 });
      if ((await currentMain(p)) !== `view-${v}`) throw new Error(`zavihek ${v} se ni odprl`);
      await screen(p, v);
      if (v === "uci") await uciPhone(p);
      if (v === fourth) {
        if (!(await p.locator("#competition-tab-m").evaluate((b) => b.classList.contains("active")))) throw new Error(`${v} v spodnji vrstici ni označen`);
        if (await p.locator(`#view-${v} .me-back`).isVisible()) throw new Error(`${v} v spodnji vrstici ima gumb »← Jaz«`);
      }
    });
  }
  // Klepet: spodnja vrstica umaknjena, vrstica za pisanje na dnu; kolešček gor jo pokaže, Nazaj v glavi vodi nazaj.
  await step(p, "tel-vrstica", async () => {
    await barTab(p, "chat", { wait: 400 });
    if (await p.locator("#tabbar").isVisible()) throw new Error("spodnja vrstica v klepetu ni skrita");
    const gap = await p.evaluate(() => innerHeight - document.querySelector("#composer").getBoundingClientRect().bottom);
    if (Math.abs(gap) > 1) throw new Error(`vrstica za pisanje ni na dnu (${gap} px)`);
    await revealBar(p);
    const over = await p.evaluate(() => document.querySelector("#composer").getBoundingClientRect().bottom - document.querySelector("#tabbar").getBoundingClientRect().top);
    if (over > 1) throw new Error(`pokazana spodnja vrstica prekrije vrstico za pisanje (${over} px)`);
    await click(p, "#chat-back", { wait: 400 });
    if ((await currentMain(p)) !== `view-${fourth}`) throw new Error(`Nazaj v klepetu vodi na ${await currentMain(p)}`);
  });
  await step(p, "jaz", async () => {
    await barTab(p, "me", { wait: 300 });
    await expectVisible(p, "#view-me .me-head", "Jaz");
    await screen(p, "jaz");
  });
  // Vsaka vrstica v »Jaz« in nazaj (gumb in tipka Nazaj).
  const rows = await p.locator("#view-me [data-go]").evaluateAll((bs) => bs.filter((b) => !b.hidden && b.offsetParent).map((b) => b.dataset.go));
  for (const v of rows) {
    await step(p, `jaz-${v}`, async () => {
      await barTab(p, "me", { wait: 200 });
      await click(p, `#view-me [data-go="${v}"]`, { wait: 400 });
      if ((await currentView(p)) !== `view-${v}`) throw new Error(`»${v}« se ni odprl`);
      await screen(p, `jaz-${v}`);
      await p.goBack();
      await settle(p, 300);
      const now = await currentView(p);
      if (now !== "view-me") throw new Error(`tipka Nazaj z »${v}« vodi na ${now} namesto na »Jaz«`);
    });
  }
  await step(p, "tel-naloga", async () => {
    await barTab(p, "path", { wait: 300 });
    await click(p, "#xp-card .next-row[data-open]", { wait: 400 });
    await expectVisible(p, "#view-topic", "tema");
    await screen(p, "tema");
    if (await p.locator("#t-practice").isVisible()) await click(p, "#t-practice", { wait: 400 });
    if (await p.locator("#ex-next").isVisible()) await click(p, "#ex-next", { wait: 400 });
    await screen(p, "naloga");
    // Plasti: odprta plošča za vnos ali tipkovnica se zapre prva (pogled ostane), naslednji Nazaj vodi na Učno pot.
    const layer = () => p.evaluate(() => document.body.classList.contains("tk-open") || document.body.classList.contains("pad-open"));
    if (await layer()) {
      await p.goBack();
      await settle(p, 300);
      if ((await currentView(p)) !== "view-topic") throw new Error("tipka Nazaj ob odprti tipkovnici zapre temo namesto tipkovnice");
      if (await layer()) throw new Error("tipka Nazaj ne zapre tipkovnice ali plošče za vnos");
    }
    await p.goBack();
    await settle(p, 300);
    if ((await currentView(p)) !== "view-path") throw new Error("tipka Nazaj s teme ne vodi na učno pot");
  });
  await step(p, "tel-nadaljuj", () => quickStart(p));
  await step(p, "tel-klepet", () => chat(p, "tel"));
  await step(p, "tel-osvezitev", async () => {
    // Osvežitev na podstrani (potegni za osvežitev): odpre se isti zaslon brez utripa Učne poti (public/zacetek.js);
    // tipka Nazaj nato vodi po plasteh in aplikacija ostane odprta.
    await barTab(p, "me", { wait: 200 });
    await click(p, '#view-me [data-go="settings"]', { wait: 300 });
    await p.reload();
    await settle(p, 600);
    await expectVisible(p, "#view-settings", "Nastavitve po osvežitvi", 8000);
    const flash = await p.evaluate(() => window.__potVidna);
    if (flash) throw new Error(`Učna pot je ob odprtju na zadnjem zaslonu utripnila (${flash}×)`);
    if (await p.evaluate(() => document.documentElement.hasAttribute("data-zacetek"))) throw new Error("oznaka data-zacetek je ostala po zagonu");
    await p.goBack();
    await settle(p, 400);
    if ((await currentView(p)) !== "view-me") throw new Error(`tipka Nazaj po osvežitvi v Nastavitvah vodi na ${await currentView(p)} namesto na »Jaz«`);
    await barTab(p, "chat", { wait: 300 });
    await p.goBack();
    await settle(p, 400);
    if (!p.url().startsWith(p.base)) throw new Error(`tipka Nazaj po osvežitvi zapre aplikacijo (${p.url()})`);
    if ((await currentView(p)) !== "view-path") throw new Error(`tipka Nazaj po osvežitvi vodi na ${await currentView(p)}`);
  });
  await step(p, "tel-odprtje", async () => {
    // Odprta tema se po ponovnem odprtju vrne; po več kot 12 urah (ali zapisu drugega profila) se odpre Učna pot.
    await barTab(p, "path", { wait: 300 });
    await click(p, "#xp-card .next-row[data-open]", { wait: 400 });
    await expectVisible(p, "#view-topic .topic-head, #view-topic #practice .task", "tema");
    const rec = await p.evaluate(() => JSON.parse(localStorage.getItem("evklid.zadnji-zaslon") || "null"));
    if (rec?.v !== "topic" || !rec.s) throw new Error(`zadnji zaslon ni zapisan (${JSON.stringify(rec)})`);
    if (rec.p) {
      await p.reload();
      await settle(p, 600);
      await expectVisible(p, "#view-topic .topic-head", "tema po ponovnem odprtju", 8000);
      if (await p.evaluate(() => window.__potVidna)) throw new Error("Učna pot je utripnila pred temo");
    }
    // Popravek zapisa (starost, profil) se uporabi ob naslednjem nalaganju, pred skripti strani (PAGE_HOOKS).
    const old = (patch) => p.evaluate((patch) => sessionStorage.setItem("__zadnjiZaslon", JSON.stringify(patch)), patch);
    await barTab(p, "chat", { wait: 300 });
    await old({ t: Date.now() - 12 * 3600 * 1000 - 60 * 1000 });
    await p.reload();
    await settle(p, 600);
    await expectVisible(p, "#view-path #xp-card .hero", "Učna pot po več kot 12 urah", 8000);
    await barTab(p, "chat", { wait: 300 });
    await old({ s: -1 });
    await p.reload();
    await settle(p, 600);
    await expectVisible(p, "#view-path #xp-card .hero", "Učna pot ob zapisu drugega profila", 8000);
    await barTab(p, "chat", { wait: 300 });
    await old({ t: Date.now() - 11 * 3600 * 1000 });
    await p.reload();
    await settle(p, 600);
    await expectVisible(p, "#view-chat", "Inštruktor po 11 urah", 8000);
    await barTab(p, "path", { wait: 300 });
  });
  await step(p, "tel-zagon", async () => {
    // Hiter zagon (j 10. 11. 2026: po odprtju je bil zaslon 2–3 s prazen): ob ponovnem odprtju se takoj pokaže posnetek
    // zadnjega zaslona, pravi pogled ga zamenja brez praznega vmesnega izrisa. Meri čas do prve vsebine (mediana treh
    // odprtij). Čas je odvisen od stroja: nad EVKLID_PRAG_ZAGON (privzeto 1500 ms) le opozorilo (CI je lahko počasen),
    // napaka šele nad EVKLID_PRAG_ZAGON_NAPAKA (privzeto 5000 ms, blizu varovala 8 s v zacetek.js) ali če posnetek
    // ni bil prva vsebina (zanesljivo, ne glede na hitrost stroja). Lokalno je ~0,3 s.
    const PRAG = Number(process.env.EVKLID_PRAG_ZAGON) || 1500;
    const NAPAKA = Number(process.env.EVKLID_PRAG_ZAGON_NAPAKA) || 5000;
    await barTab(p, "me", { wait: 200 });
    await click(p, '#view-me [data-go="settings"]', { wait: 600 });
    await settle(p, 2500); // modul posnetka se naloži 1,5 s po zagonu (ob mirovanju); brez tega na počasnem CI ob prvem odprtju posnetka še ni
    const casi = [];
    for (let i = 0; i < 3; i++) {
      await p.reload();
      await settle(p, 1200);
      await expectVisible(p, "#view-settings:not([data-posnetek])", "Nastavitve po ponovnem odprtju", 8000);
      const z = await p.evaluate(() => ({ ...window.__zagon, ostal: !!document.querySelector("main[data-posnetek]") || document.documentElement.hasAttribute("data-zacetek") || document.documentElement.hasAttribute("data-zacetek-pod"), pot: window.__potVidna }));
      if (z.posnetek == null) throw new Error(`ob odprtju ni posnetka zadnjega zaslona (${JSON.stringify(z)})`);
      if (z.vsebina == null) throw new Error("čas do prve vsebine ni izmerjen");
      if (z.ostal) throw new Error("posnetek ali oznaka zagona je ostala po zagonu");
      if (z.pot) throw new Error(`Učna pot je ob odprtju utripnila (${z.pot}×)`);
      if (z.prazno > 3) throw new Error(`med lupino in vsebino je bilo ${z.prazno} praznih izrisov`);
      // Relativno (neodvisno od hitrosti stroja): prva vsebina je posnetek, ne šele pravi pogled.
      if (z.posnetek > z.vsebina + 50) throw new Error(`posnetek se je pokazal šele po pravem pogledu (${Math.round(z.posnetek)} > ${Math.round(z.vsebina)} ms)`);
      casi.push(Math.round(z.vsebina));
    }
    const med = [...casi].sort((a, b) => a - b)[1];
    notes.push(`zagon na telefonu: prva vsebina po ${casi.join(", ")} ms (mediana ${med} ms, opozorilo nad ${PRAG} ms, napaka nad ${NAPAKA} ms)`);
    if (med > NAPAKA) throw new Error(`prva vsebina ob odprtju šele po ${med} ms (meja ${NAPAKA} ms; meritve ${casi.join(", ")})`);
    if (med > PRAG) {
      notes.push(`OPOZORILO tel-zagon: prva vsebina po ${med} ms (nad ${PRAG} ms; počasen stroj ali počasnejši zagon)`);
      if (process.env.GITHUB_ACTIONS) console.log(`::warning title=tel-zagon::prva vsebina ob odprtju po ${med} ms (nad ${PRAG} ms)`);
    }
    // Zasebnost: posnetek drugega profila se ne pokaže (zapis zadnjega zaslona drugega profila → Učna pot kot prej).
    await p.evaluate(() => sessionStorage.setItem("__zadnjiZaslon", JSON.stringify({ s: -1 })));
    await p.reload();
    await settle(p, 800);
    await expectVisible(p, "#view-path #xp-card .hero", "Učna pot ob zapisu drugega profila", 8000);
    if (await p.evaluate(() => window.__zagon.posnetek != null)) throw new Error("pokazal se je posnetek zaslona drugega profila");
    // Brez posnetka (npr. prvič po posodobitvi): okostje namesto praznega zaslona.
    await barTab(p, "me", { wait: 200 });
    await click(p, '#view-me [data-go="settings"]', { wait: 400 });
    await p.evaluate(() => sessionStorage.setItem("__brezPosnetka", "1"));
    await p.reload();
    await settle(p, 800);
    await expectVisible(p, "#view-settings:not([data-posnetek])", "Nastavitve brez posnetka", 8000);
    const o = await p.evaluate(() => window.__zagon);
    if (o.okostje == null || o.posnetek != null) throw new Error(`brez posnetka ni okostja (${JSON.stringify(o)})`);
    await barTab(p, "path", { wait: 300 });
  });
  await step(p, "tel-nazaj", async () => {
    // Plasti: tipkovnica → pogled → »Jaz« → Učna pot; zgodovina se ne nabira.
    const len = () => p.evaluate(() => history.length);
    const back = async (want, what) => {
      await p.goBack();
      await settle(p, 300);
      if (!p.url().startsWith(p.base)) throw new Error(`${what}: Nazaj je zapustil aplikacijo`);
      const now = await currentView(p);
      if (now !== want) throw new Error(`${what}: Nazaj vodi na ${now} namesto na ${want}`);
    };
    await barTab(p, "path", { wait: 300 });
    await barTab(p, "chat", { wait: 300 });
    const n0 = await len();
    for (let i = 0; i < 3; i++) {
      await barTab(p, "me", { wait: 200 });
      await click(p, '#view-me [data-go="progress"]', { wait: 300 });
      await back("view-me", "Napredek");
      await back("view-path", "Jaz");
      await barTab(p, "uci", { wait: 300 });
      await back("view-path", "Uči se");
      await barTab(p, "chat", { wait: 300 });
    }
    if ((await len()) !== n0) throw new Error(`zgodovina se nabira (${n0} → ${await len()} zapisov)`);
    // Evklidova tipkovnica v klepetu: Nazaj jo zapre, pogled ostane.
    await p.evaluate(() => document.querySelector("#sym-btn")?.click());
    await settle(p, 300);
    if (await p.evaluate(() => document.body.classList.contains("tk-open"))) {
      await back("view-chat", "tipkovnica");
      if (await p.evaluate(() => document.body.classList.contains("tk-open"))) throw new Error("Nazaj ne zapre Evklidove tipkovnice");
    } else notes.push("tel-nazaj: tipkovnice ni bilo mogoče odpreti (gumb ni najden)");
    await back("view-path", "Inštruktor");
    // Učna pot: prvi pritisk pokaže obvestilo in aplikacija ostane; brez drugega pritiska se varovalo vrne.
    await p.goBack();
    await settle(p, 300);
    if (!p.url().startsWith(p.base)) throw new Error("prvi pritisk Nazaj na Učni poti je zaprl aplikacijo");
    await expectVisible(p, "#toast", "obvestilo za izhod");
    const txt = (await p.locator("#toast").innerText()).trim();
    if (!/Nazaj/.test(txt) || /nav\./.test(txt)) throw new Error(`napačno obvestilo za izhod: »${txt}«`);
    await screen(p, "nazaj-izhod");
    await p.waitForFunction(() => history.state?.stm === 2, null, { timeout: 6000 }).catch(() => {
      throw new Error("varovalo Učne poti se po obvestilu ni vrnilo");
    });
    if ((await len()) !== n0 - 1 && (await len()) !== n0) throw new Error(`zgodovina po obvestilu: ${await len()} zapisov (prej ${n0})`);
    // Dva pritiska zapored zapustita aplikacijo (v brskalniku prejšnja stran, nameščena aplikacija se zapre).
    p.mayLeave = true;
    await p.goBack();
    await p.waitForTimeout(200);
    await expectVisible(p, "#toast", "obvestilo za izhod (drugič)");
    await p.goBack().catch(() => {});
    await p.waitForTimeout(300);
    const out = p.url();
    await p.goto(p.base + "/");
    await settle(p, 600);
    p.mayLeave = false;
    if (out.startsWith(p.base)) throw new Error("drugi pritisk Nazaj na Učni poti ni zapustil aplikacije");
    await expectVisible(p, "#view-path #xp-card .hero", "Učna pot po vrnitvi", 8000);
  });
  await step(p, "tel-ucbenik", () => textbook(p, "tel"));
  await step(p, "tel-kalkulator", () => calculator(p, "tel"));
  await step(p, "tel-laboratorij", () => lab(p, "tel"));
  await step(p, "tel-okna", () => okna(p, "tel"));
  await step(p, "tel-igre", () => games(p, "tel"));
  await step(p, "tel-skeniraj", () => scan(p, "tel"));
  await step(p, "tel-dostopnost", () => dostopnostTelefon(p));
  await p.context().close();
}

async function accounts(browser, app) {
  const p = await newPage(browser, false, "racun", app.base);
  p.db = app.db;
  await p.goto(app.base + "/");
  await settle(p, 500);
  const email = "stars@primer.si";
  // Nov obiskovalec najprej vidi pristajalno stran (public/pristajalna.js), od tam gre na prijavo.
  await step(p, "pristajalna", async () => {
    await expectVisible(p, "#view-auth .land .land-hero", "pristajalna stran");
    await screen(p, "pristajalna");
    await click(p, '#view-auth .land-hero [data-land="login"]', { wait: 300 });
  });
  await step(p, "prijava-prazna", async () => {
    await expectVisible(p, "#view-auth #auth-form", "prijava");
    await screen(p, "prijava");
    p.allow = [/^401 \/api\/auth\/login$/];
    await p.fill('#auth-form input[name="email"]', email);
    await p.fill('#auth-form input[name="password"]', "napacno-geslo");
    await click(p, '#auth-form button[type="submit"]', { wait: 300 });
    await expectVisible(p, "#auth-form .form-error", "napaka ob napačnem geslu");
    p.allow = [];
  });
  await step(p, "registracija", async () => {
    await click(p, '#view-auth [data-go="register"]');
    await p.fill('#auth-form input[name="name"]', "Mama");
    await p.fill('#auth-form input[name="email"]', email);
    await p.fill('#auth-form input[name="password"]', "geslo1234");
    await p.fill('#auth-form input[name="birth_date"]', "1985-04-02");
    await p.check('#auth-form input[name="accept_privacy"]');
    await p.check('#auth-form input[name="accept_terms"]');
    await screen(p, "registracija");
    await click(p, '#auth-form button[type="submit"]', { wait: 400 });
    // Potrditev e-naslova ni zid pred profilom (#747): najprej obrazec za profil; profil za otroka (soglasje starša)
    // pa šele po potrditvi, zato odda obrazec za otroka zaslon »Potrdi e-naslov«.
    await expectVisible(p, "#child-form", "obrazec za profil pred potrditvijo", 8000);
    await p.check('#child-form input[name="whose"][value="child"]');
    await p.fill('#child-form input[name="name"]', "Miha");
    for (const val of ["OSNOVNA_SOLA", "7. razred"]) await click(p, `#child-form .lp-opt[data-val="${val}"]`);
    await p.selectOption('#child-form select[name="birth_year"]', String(new Date().getFullYear() - 12));
    await p.check('#child-form input[name="consent"]');
    p.allow = [/^403 \/api\/students$/];
    await click(p, '#child-form button[type="submit"]', { wait: 600 });
    await expectVisible(p, "#verify-done", "potrditev e-naslova");
    p.allow = [];
    await screen(p, "potrditev");
    const href = await p.locator('#view-auth a[href*="/api/auth/verify"]').getAttribute("href");
    await p.goto(href);
    await settle(p, 500);
  });
  await step(p, "otrok", async () => {
    await expectVisible(p, "#child-form", "obrazec za otroka", 8000);
    await p.check('#child-form input[name="whose"][value="child"]');
    await p.fill('#child-form input[name="name"]', "Miha");
    for (const val of ["OSNOVNA_SOLA", "7. razred"]) await click(p, `#child-form .lp-opt[data-val="${val}"]`);
    await p.selectOption('#child-form select[name="birth_year"]', String(new Date().getFullYear() - 12));
    // Prvi profil nima gesla profila (j, 2026-10-30): polja ni.
    if (await p.$('#child-form input[name="profile_password"]')) throw new Error("prvi profil sprašuje za geslo profila");
    await p.check('#child-form input[name="consent"]');
    await screen(p, "otrok");
    await click(p, '#child-form button[type="submit"]', { wait: 600 });
    // Pred prvo nalogo ni vprašalnika zanimanj in vodiča (j, 15. 11. 2026).
    await expectVisible(p, "#view-path #xp-card .hero", "učna pot otroka", 8000);
    await settle(p, 1200);
    if (await p.locator(".iq-wrap").count()) throw new Error("vprašalnik zanimanj otroka pred prvo nalogo");
    if (await p.locator("#tour").isVisible()) throw new Error("vodič otroka pred prvo nalogo");
    await screen(p, "pot-otroka");
  });
  await step(p, "racun", async () => {
    await tab(p, "account");
    await settle(p, 500);
    await expectVisible(p, "#view-account #logout-btn", "Račun");
    await screen(p, "racun");
  });
  await step(p, "dodaj-profil", async () => {
    await click(p, "#profile-btn");
    await click(p, '#profile-pop [data-act="add"]', { wait: 400 });
    if ((await currentView(p)) !== "view-account") throw new Error("»Dodaj profil« ne odpre Računa");
  });
  await step(p, "klepet-racun", () => chat(p, "racun"));
  await step(p, "odjava-prijava", async () => {
    await tab(p, "account");
    await settle(p, 400);
    // Delo v prostem času ob odprtem »Jaz« (liga vnaprej) naj steče pred odjavo, kot pri uporabniku, ki ne klikne v 400 ms.
    await p.evaluate(() => new Promise((r) => (window.requestIdleCallback ? requestIdleCallback(() => r(), { timeout: 2500 }) : setTimeout(r, 0))));
    await click(p, "#logout-btn", { wait: 500 });
    await expectVisible(p, "#auth-form", "prijava po odjavi", 8000);
    await p.fill('#auth-form input[name="email"]', email);
    await p.fill('#auth-form input[name="password"]', "geslo1234");
    await click(p, '#auth-form button[type="submit"]', { wait: 600 });
    // Geslo samo enkrat (j, 2026-10-30): po ponovni prijavi z geslom računa profil ne zahteva gesla znova.
    if (await p.$("#lock-overlay")) throw new Error("po ponovni prijavi profil spet zahteva geslo");
    await expectVisible(p, "#view-path #xp-card .hero", "učna pot po prijavi", 8000);
    // Račun z enim profilom: na drugi napravi ni zaslona za geslo profila (j, 2026-10-30), samo prevzem.
    const p2 = await newPage(browser, false, "pc2", app.base);
    try {
      await p2.goto(app.base + "/#prijava");
      await expectVisible(p2, "#auth-form", "prijava na drugi napravi", 8000);
      await p2.fill('#auth-form input[name="email"]', email);
      await p2.fill('#auth-form input[name="password"]', "geslo1234");
      // Profil je odprt na prvi napravi: druga ga prevzame (»Nadaljuj tukaj«).
      p2.allow = [/^409 \/api\/students\/\d+\//];
      await click(p2, '#auth-form button[type="submit"]', { wait: 600 });
      if (await p2.$("#lock-overlay #lock-form")) throw new Error("en profil, pa druga naprava zahteva geslo profila");
      await expectVisible(p2, "#taken-here", "prevzem profila na drugi napravi", 8000);
      await click(p2, "#taken-here", { wait: 800 });
      p2.allow = [];
      await expectVisible(p2, "#view-path #xp-card .hero", "učna pot na drugi napravi", 8000);
    } finally {
      await p2.context().close();
    }
  });
  await step(p, "ucitelj", async () => {
    await p.goto(app.base + "/ucitelj.html");
    await expectVisible(p, "#class-form", "stran za učitelje", 8000);
    if (await p.$("#school-form")) {
      await p.fill('#school-form input[name="name"]', "OŠ Preizkus");
      await click(p, '#school-form button[type="submit"]', { wait: 600 });
      await expectVisible(p, "[data-leave-school]", "šola dodana");
    }
    await p.fill('#class-form input[name="name"]', "7.a");
    await p.selectOption('#class-form select[name="path"]', "MAT-OS-7");
    await click(p, '#class-form button[type="submit"]', { wait: 800 });
    await expectVisible(p, "[data-class] .tc-add", "pregled novega razreda", 8000);
    await p.waitForFunction(() => document.querySelector('.tc-add select[name="topic"]')?.options.length > 2, null, { timeout: 8000 });
    const topic = await p.$eval('.tc-add select[name="topic"] optgroup option', (o) => o.value);
    await p.selectOption('.tc-add select[name="topic"]', topic);
    await click(p, '.tc-add button[type="submit"]', { wait: 800 });
    await expectVisible(p, ".tc-assign li", "naloga razreda dodana", 8000);
    await screen(p, "ucitelj");
  });
  await step(p, "starsi", async () => {
    await p.goto(app.base + "/starsi.html");
    await settle(p, 400);
    await screen(p, "starsi");
  });
  await step(p, "sole", async () => {
    await p.goto(app.base + "/sole");
    await settle(p, 400);
    await screen(p, "sole");
  });
  await p.context().close();
}

// Dostopnost na telefonu (A9): oba menija sta navigacija z aria-current="page" (ne tablist brez zavihkov), napisi
// spodnje vrstice vsaj 12 px, gumbi za dotik na Učni poti, v Napredku in Nastavitvah vsaj 40 px visoki, ločilo »·« in
// datum cilja v vrstici cilja se ne prelomita (nedeljiv presledek, public/datum.js zdruzi).
async function dostopnostTelefon(p) {
  const nastavi = (s) =>
    p.evaluate(async (s) => {
      const id = localStorage.getItem("studentId");
      const r = await fetch(`/api/students/${id}`, { method: "PUT", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ settings: s }) });
      return r.ok;
    }, s);
  const prej = await p.evaluate(async () => (await (await fetch(`/api/students/${localStorage.getItem("studentId")}`)).json()).settings || {});
  if (!(await nastavi({ goal: "test", goal_date: "2027-05-29", goal_reminder: true }))) throw new Error("cilja z datumom ni bilo mogoče nastaviti");
  try {
    await p.goto(p.base + "/");
    await settle(p, 600);
    if (await p.locator('.topbar .tabs[role="tablist"]').count()) throw new Error("zgornji meni ima role=tablist brez zavihkov (role=tab)");
    for (const v of ["path", "progress", "settings"]) {
      await tab(p, v);
      await settle(p, 300);
      if (v === "path") await expectVisible(p, "#view-path .goal-line .gl-edit", "vrstica cilja s »Spremeni«");
      const r = await p.evaluate(() => {
        const vis = (el) => el.getClientRects().length > 0 && getComputedStyle(el).visibility !== "hidden";
        const ime = (el) => `${el.nodeName.toLowerCase()}${el.id ? `#${el.id}` : ""}${[...el.classList].map((c) => `.${c}`).join("")} »${(el.textContent || el.getAttribute("aria-label") || "").trim().slice(0, 24)}«`;
        const tabs = [...document.querySelectorAll("#tabbar .tab")].filter(vis);
        const cur = tabs.filter((t) => t.getAttribute("aria-current") === "page");
        const pogled = [...document.querySelectorAll("main.view:not(.in-okno):not([data-posnetek])")].find((x) => !x.hidden);
        const mali = [...(pogled?.querySelectorAll('button, [role="button"], [role="tab"], [role="switch"], [role="radio"]') || [])]
          .filter((el) => vis(el) && el.getBoundingClientRect().height < 39.5)
          .map((el) => `${ime(el)} ${Math.round(el.getBoundingClientRect().height)} px`);
        const pisava = tabs.map((t) => [t.dataset.view, parseFloat(getComputedStyle(t.querySelector("span") || t).fontSize)]).filter(([, px]) => px < 12);
        const cilj = pogled?.querySelector(".goal-line .gl-text")?.textContent || "";
        return { n: tabs.length, cur: cur.map((t) => t.dataset.view), active: tabs.filter((t) => t.classList.contains("active")).map((t) => t.dataset.view), mali, pisava, cilj };
      });
      if (!r.n) throw new Error(`${v}: spodnja vrstica ni vidna`);
      if (r.cur.length !== 1 || r.cur[0] !== r.active[0]) throw new Error(`${v}: aria-current="page" na [${r.cur}], izbran zavihek [${r.active}]`);
      if (r.pisava.length) throw new Error(`${v}: napis v spodnji vrstici manjši od 12 px: ${r.pisava.map(([k, px]) => `${k} ${px} px`).join(", ")}`);
      if (r.mali.length) throw new Error(`${v}: gumbi nižji od 40 px: ${r.mali.slice(0, 6).join("; ")}`);
      if (r.cilj && (/ ·/.test(r.cilj) || /\d\. \d/.test(r.cilj))) throw new Error(`${v}: ločilo »·« ali datum se lahko prelomi: »${r.cilj}«`);
      if (v === "path" && !r.cilj.includes("2027")) throw new Error(`vrstica cilja brez datuma: »${r.cilj}«`);
    }
    await screen(p, "dostopnost-nastavitve");
  } finally {
    await nastavi({ goal: prej.goal || "sprotno", goal_date: prej.goal_date || "", goal_reminder: prej.goal_reminder !== false });
  }
}

// ---------- tuj jezik (--jezik en …) ----------

// Besedilo lekcije (naslov, razlage, »Razloži drugače«, »Preveri se«) in polja za vnos: tu č, š, ž niso napaka vmesnika.
// Napisi okoli lekcije (»Cilji:«, poskus ob strani, gumbi) pa so vmesnik in se preverijo.
const VSEBINA = [".tb-title", ".tb-crumb", ".tb-section > h2", ".tb-section .explanation", ".tb-alt-body", ".tb-checks", ".katex", "math", "input", "textarea", "select"].join(", ");
// Lastna imena s č, š, ž, ki so prav v vsakem jeziku (cele besede brez ločil); zaenkrat nobeno.
const LASTNA_IMENA = [];
// Vidno besedilo (in aria-label, title, placeholder) odprtega pogleda, zgornje in spodnje vrstice s č, š ali ž.
async function slovenskeCrke(p, izkljuci) {
  return p.evaluate(
    ({ izkljuci, imena }) => {
      const SL = /[čšžČŠŽ]/;
      const vis = (el) => !!(el.offsetParent || el.getClientRects().length) && getComputedStyle(el).visibility !== "hidden";
      const skip = (el) => !el || !vis(el) || el.closest("[hidden], script, style, noscript, [aria-hidden=true]") || el.closest(izkljuci);
      const kje = (el) => {
        const e = el.closest("[id], [class]") || el;
        const cls = typeof e.className === "string" && e.className.trim() ? "." + e.className.trim().split(/\s+/).slice(0, 2).join(".") : "";
        return `${e.nodeName.toLowerCase()}${e.id ? "#" + e.id : ""}${cls}`;
      };
      const out = new Set();
      const add = (el, txt) => {
        const besede = txt.split(/\s+/).filter((w) => SL.test(w) && !imena.includes(w.replace(/[^\p{L}]/gu, "")));
        if (besede.length) out.add(`${kje(el)} »${txt.trim().replace(/\s+/g, " ").slice(0, 70)}«`);
      };
      const view = [...document.querySelectorAll("main.view:not(.in-okno)")].find((v) => !v.hidden);
      for (const root of [view, document.querySelector(".topbar"), document.querySelector("#tabbar")].filter(Boolean)) {
        const w = document.createTreeWalker(root, NodeFilter.SHOW_TEXT);
        for (let n; (n = w.nextNode()); ) if (SL.test(n.nodeValue) && !skip(n.parentElement)) add(n.parentElement, n.nodeValue);
        for (const el of root.querySelectorAll("[aria-label], [title], [placeholder]"))
          for (const a of ["aria-label", "title", "placeholder"]) if (SL.test(el.getAttribute(a) || "") && !skip(el)) add(el, `[${a}] ${el.getAttribute(a)}`);
      }
      return [...out];
    },
    { izkljuci, imena: LASTNA_IMENA },
  );
}
async function jezikZaslon(p, ime) {
  await screen(p, ime);
  const najdbe = await slovenskeCrke(p, VSEBINA);
  if (!najdbe.length) return;
  const where = `${p.label} ${ime}`;
  const what = `č/š/ž v vmesniku (${najdbe.length}): ${najdbe.slice(0, 15).join(" | ")}${najdbe.length > 15 ? " …" : ""}`;
  if (JEZIK_STROGO) problem(where, what);
  else opozorila.push({ where, what });
}
// Nov profil v tujem jeziku (država naprave določi šolski sistem), nato Učna pot, učbenik in lekcija.
// Telefon dobi svoj, nov kontekst (brez shranjenega profila), zato gre znova skozi uvod; če bi se odprl obstoječi
// profil, korak uvoda preskoči.
async function tujJezik(browser, app, phone) {
  const p = await newPage(browser, phone, `${phone ? "tel" : "pc"}-${JEZIK}`, app.base);
  await p.goto(app.base + "/");
  await settle(p, 500);
  await step(p, "jezik-uvod", async () => {
    await p.locator("#onboard-form, #view-path #xp-card .hero").first().waitFor({ state: "visible", timeout: 10000 });
    if (!(await p.locator("#onboard-form").isVisible())) return;
    await p.fill('#onboard-form input[name="name"]', "Alex");
    // Koraki šolskega sistema države (npr. Key Stage 3 → Year 8): možnost z »8«, sicer prva.
    for (let i = 0; i < 6; i++) {
      const opts = p.locator("#onboard-form .lp-opt").filter({ visible: true });
      if (!(await opts.count())) break;
      const z8 = opts.filter({ hasText: /\b8\b/ });
      await ((await z8.count()) ? z8 : opts).first().click();
      await settle(p, 100);
    }
    await jezikZaslon(p, "uvod");
    await click(p, '#onboard-form button[type="submit"]', { wait: 300 });
  });
  await step(p, "jezik-pot", async () => {
    await expectVisible(p, "#view-path #xp-card .hero", "učna pot", 10000);
    const st = await p.evaluate(async () => {
      const r = await fetch(`/api/students/${localStorage.getItem("studentId")}`);
      return { lang: document.documentElement.lang, s: r.ok ? (await r.json()).settings || {} : {} };
    });
    if (st.lang !== JEZIK) throw new Error(`stran je v jeziku »${st.lang}« namesto »${JEZIK}«`);
    if (st.s.language !== JEZIK) throw new Error(`profil ima jezik »${st.s.language}« namesto »${JEZIK}«`);
    if (!st.s.school_system || st.s.school_system === "SI") throw new Error(`profil iz tuje države ima šolski sistem »${st.s.school_system}«`);
    notes.push(`${p.label}: šolski sistem ${st.s.school_system}, ${st.s.curriculum_level}`);
    await jezikZaslon(p, "pot");
  });
  await step(p, "jezik-ucbenik", async () => {
    await tab(p, "textbook");
    await expectVisible(p, "#view-textbook .tb-head", "učbenik");
    await jezikZaslon(p, "ucbenik");
  });
  await step(p, "jezik-lekcija", async () => {
    let lesson = p.locator("#tb-body .tb-topic:not(.pending)").first();
    if (!(await lesson.count())) lesson = p.locator("#tb-body .tb-topic").first();
    if (!(await lesson.count())) throw new Error("v učbeniku ni nobene teme");
    await lesson.scrollIntoViewIfNeeded();
    await lesson.click();
    await settle(p, 400);
    await expectVisible(p, "#view-textbook .tb-title", "lekcija");
    await jezikZaslon(p, "lekcija");
  });
  await p.context().close();
}

return {
  desktop, phone, accounts, tujJezik,
};
};
