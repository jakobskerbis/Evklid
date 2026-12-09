// Koraki dimnega testa (del scripts/preveri-aplikacijo.cjs): posamezni zasloni in dejanja (vodič, uvod, naloga, učbenik,
// klepet, kalkulator, okna, izpiti, igre, laboratorij, nastavitve, urnik, skener, meni profila, lestvica, kartice, mnenje).
// Koda je premaknjena brez sprememb; skupne pomožne funkcije in nastavitve dobi od glavne skripte.
const fs = require("node:fs");
const { tinyPdf, SAMPLE } = require("../../test/fixtures/tiny-pdf.cjs");

module.exports = function aplikacijaKoraki({
  expectVisible, screen, click, settle, currentView, tab, closeLevelUp, shownTaskId, taskAnswer, answersFor, notes, currentMain, step, visible,
}) {
// ---------- koraki ----------

// Vodič ob prvi uporabi: vsak profil ga dobi enkrat (settings.tour_version na strežniku).
// how: "vse" (vsi koraki z Naprej, enkrat Nazaj), "esc" ali "preskoci". Po zaprtju mora biti v profilu shranjen.
async function closeTour(p, how, timeout = 5000) {
  await expectVisible(p, "#tour", "vodič ob prvi uporabi", timeout);
  if (how === "vse") {
    for (let i = 0; i < 40 && (await p.locator("#tour").isVisible()); i++) {
      if (i === 0) await screen(p, "uvodni-ogled");
      if (i === 2) {
        const at = await p.locator("#tour .tour-step").innerText();
        await click(p, '#tour [data-tour="back"]');
        if ((await p.locator("#tour .tour-step").innerText()) === at) throw new Error("»Nazaj« v vodiču ne gre korak nazaj");
      }
      await click(p, '#tour [data-tour="next"]');
    }
  } else if (how === "esc") await p.keyboard.press("Escape");
  else await click(p, '#tour [data-tour="skip"]');
  await p.locator("#tour").waitFor({ state: "hidden", timeout: 3000 }).catch(() => {
    throw new Error(`vodič se ni zaprl (${how})`);
  });
  await settle(p, 200);
  const tv = await p.evaluate(async () => {
    const r = await fetch(`/api/students/${localStorage.getItem("studentId")}`);
    return r.ok ? (await r.json()).settings?.tour_version || 0 : -1;
  });
  if (!(tv >= 1)) throw new Error(`vodič ni shranjen v profilu (tour_version ${tv})`);
}

// Nov profil (j, 15. 11. 2026): po uvodu takoj Učna pot z »Začni trening«, brez vprašalnika zanimanj,
// vodiča in kartice mnenja (ta pride od drugega dne). Vprašalnik in vodič pridejo po prvi rešeni nalogi (intro).
async function onboard(p, name, levelSteps) {
  await expectVisible(p, "#onboard-form", "obrazec za nov profil", 10000);
  await p.fill('#onboard-form input[name="name"]', name);
  for (const val of levelSteps) await click(p, `#onboard-form .lp-opt[data-val="${val}"]`);
  await screen(p, `uvod-${name}`);
  await click(p, '#onboard-form button[type="submit"]', { wait: 300 });
  await expectVisible(p, "#view-path #xp-card .hero", "učna pot", 8000);
  await settle(p, 1200);
  if (await p.locator(".iq-wrap").count()) throw new Error("vprašalnik zanimanj pred prvo nalogo");
  if (await p.locator("#tour").isVisible()) throw new Error("vodič pred prvo nalogo");
  if (await p.locator("#feedback-card").isVisible()) throw new Error("kartica mnenja že prvi dan");
  await screen(p, `pot-${name}`);
}

// Po prvi rešeni nalogi, ob prihodu na Učno pot: vprašalnik zanimanj, nato kratek vodič.
// tour: kako zapreti vodič; away: takoj po vprašalniku odpre Učbenik, vodič pa mora počakati na
// vrnitev na Učno pot (ne sme se odpreti čez drug pogled).
async function intro(p, name, { interests = false, tour = "preskoci", away = false } = {}) {
  await expectVisible(p, ".iq-wrap .iq", "vprašalnik zanimanj po prvi nalogi", 8000);
  // Gumba vprašalnika sta vidna brez drsenja (noga prilepljena na dno okna).
  const off = await p.evaluate(() => [...document.querySelectorAll(".iq-wrap .iq-actions button")].some((b) => { const r = b.getBoundingClientRect(); return r.bottom > innerHeight + 1 || r.top < 0; }));
  if (off) throw new Error("gumba vprašalnika zanimanj nista vidna v oknu");
  await screen(p, `zanimanja-${name}`);
  if (interests) {
    await click(p, '.iq-wrap [data-int="space"]');
    await click(p, '.iq-wrap [data-int="math"]');
    await click(p, ".iq-wrap [data-iq=next]");
    await click(p, ".iq-wrap [data-level]");
    await click(p, ".iq-wrap [data-iq=next]");
    await p.fill(".iq-wrap .iq-custom input", "šah");
  }
  const zapri = interests ? ".iq-wrap [data-iq=save]" : ".iq-wrap [data-iq=skip]";
  if (away)
    await p.evaluate((sel) => {
      document.querySelector(sel).click();
      document.querySelector('.topbar .tab[data-view="uci"]').click();
      document.querySelector('#view-uci [data-uci-tab="textbook"]').click();
    }, zapri);
  else await click(p, zapri, { wait: 300 });
  await p.locator(".iq-wrap").waitFor({ state: "detached", timeout: 5000 }).catch(() => {
    throw new Error("vprašalnik zanimanj se ni zaprl");
  });
  if (away) {
    await p.waitForTimeout(1200);
    if ((await currentView(p)) !== "view-textbook") throw new Error(`po vprašalniku je odprt ${await currentView(p)} namesto Učbenika`);
    if (await p.locator("#tour").isVisible()) throw new Error("vodič se je odprl čez drug pogled");
    await tab(p, "path");
  }
  await expectVisible(p, "#tour", "vodič po prvi nalogi", 5000);
  const steps = (await p.locator("#tour .tour-step").innerText()).trim();
  if (!/^1 \/ 3$/.test(steps)) throw new Error(`prvi vodič nima 3 korakov (${steps})`);
  await closeTour(p, tour);
  await expectVisible(p, "#view-path #xp-card .hero", "učna pot");
}

// Odgovor na nalogo prek vmesnika: izbira ali vpis.
async function answerTask(p, db, value) {
  // Čestitka za novo raven po prejšnjem odgovoru (xp-fx.js, z zamikom zvezdic) lahko pride šele zdaj: v Safariju
  // (WebKit) pozneje kot v Chromu. Učenec jo zapre z »Naprej«; brez tega klik na izbiro čaka 30 s (K-12, Mac 1440).
  const odgovori = async () => {
    const choice = p.locator("#practice .task .choices .choice");
    if (await choice.count()) await choice.nth(Number(value)).click({ timeout: 5000 });
    else {
      await p.fill("#answer", value, { timeout: 5000 });
      await p.locator("#practice .answer-row button.primary").click({ timeout: 5000 });
    }
  };
  await closeLevelUp(p);
  try {
    await odgovori();
  } catch (e) {
    // Čestitka se je odprla med odgovarjanjem (kot v click()): zapri in odgovori znova.
    if (!(await closeLevelUp(p))) throw e;
    await odgovori();
  }
  await p.locator("#feedback .fb:not(.info), #feedback .fb.info:not(:has-text('Preverjam'))").first().waitFor({ timeout: 5000 });
  await settle(p);
}
// Gumb, ki je med zahtevo onemogočen in jo po koncu odstrani ali znova omogoči (#hint-btn, #p-skip): počakaj na konec
// zahteve. Brez tega je na počasnem strežniku (CI) gumb še viden, a onemogočen, naslednji klik pa čaka na element,
// ki ga aplikacija medtem odstrani (locator.click: Timeout).
async function clickUntilIdle(p, sel, opts = {}) {
  await click(p, sel, opts);
  await p.waitForFunction((s) => { const b = document.querySelector(s); return !b || !b.disabled || !b.isConnected; }, sel, { timeout: 10000 });
}
async function practiceTopic(p, db) {
  // Naslednja tema na učni poti → stran teme (pri novi temi test predznanja).
  await click(p, "#xp-card .next-row[data-open]", { wait: 300 });
  await expectVisible(p, "#view-topic .topic-head, #view-topic #practice .task", "stran teme");
  await screen(p, "tema");
  // Test predznanja: »Ne vem« do konca, nato vaja.
  for (let i = 0; i < 5 && (await p.locator("#p-skip").isVisible()); i++) await clickUntilIdle(p, "#p-skip", { wait: 250 });
  if (await p.locator(".pretest-result").isVisible()) {
    await screen(p, "test-predznanja");
    await click(p, "#pt-practice", { wait: 300 });
  } else await click(p, "#t-practice", { wait: 300 });
  // Rešen zgled, nato prva naloga. Oba prideta z zahtevo practice/next: počakaj, da je eden izrisan. Sicer je na počasnem
  // strežniku (CI) zgled še na poti, ko preverimo #ex-next, njegova kartica (.task .task-text) pa potem velja za nalogo.
  await p.waitForFunction(() => document.querySelector("#ex-next, #practice .card.task[data-task-id]"), null, { timeout: 10000 }).catch(() => {});
  if (await p.locator("#ex-next").isVisible()) {
    await screen(p, "zgled");
    await click(p, "#ex-next", { wait: 300 });
  }
  await expectVisible(p, "#practice .task .task-text", "naloga");
  const taskId = await shownTaskId(p);
  // Lestev namigov do konca.
  let hints = 0;
  for (; hints < 5 && (await p.locator("#hint-btn").isVisible()); hints++) {
    await clickUntilIdle(p, "#hint-btn", { wait: 200 });
  }
  const steps = await p.locator("#hint-box .fb.hint").count();
  if (await p.locator("#hint-box").count()) {
    if (!steps) throw new Error("lestev namigov ni pokazala nobenega koraka");
    if (steps !== hints) throw new Error(`lestev namigov: ${hints} klikov, ${steps} korakov`);
  }
  await screen(p, "naloga-namigi");
  const ans = taskAnswer(db, taskId);
  const { right, wrong } = answersFor(ans);
  if (!right || !wrong) throw new Error(`ne znam sestaviti odgovora (${ans?.type})`);
  await answerTask(p, db, wrong);
  if (!(await p.locator("#feedback .fb.bad").isVisible())) throw new Error("napačen odgovor ni označen kot napačen");
  await screen(p, "naloga-narobe");
  if (await p.locator("#fb-retry").isVisible()) {
    await click(p, "#fb-retry");
    await answerTask(p, db, right);
    if (!(await p.locator("#feedback .fb.ok").isVisible())) throw new Error("pravilen odgovor ni označen kot pravilen");
    await screen(p, "naloga-prav");
  } else notes.push("naloga je po prvem napačnem odgovoru pokazala rešitev (izbirna)");
  // Naslednja naloga se odpre.
  await click(p, "#fb-next", { wait: 300 });
  await expectVisible(p, "#practice .task", "naslednja naloga");
  // Kalkulator iz naloge (okno čez zaslon) in nazaj.
  await click(p, "#practice .task-calc", { wait: 300 });
  await expectVisible(p, "#graph-overlay", "kalkulator iz naloge");
  await screen(p, "naloga-kalkulator");
  await click(p, "#graph-close");
  if (await p.locator("#graph-overlay").isVisible()) throw new Error("kalkulator se ni zaprl");
  // Nazaj na učno pot.
  await click(p, "#back-to-path");
  if ((await currentView(p)) !== "view-path") throw new Error("»Učna pot« z naloge ne vodi na učno pot");
}

async function textbook(p, label) {
  await tab(p, "textbook");
  await expectVisible(p, "#view-textbook .tb-head", "učbenik");
  await screen(p, `ucbenik-${label}`);
  // Lekcija s poskusom (simulacijo), sicer katera koli napisana lekcija.
  let lesson = p.locator("#tb-body .tb-topic:has(.tb-badge.demo):has(.tb-badge:text('lekcija'))").first();
  if (!(await lesson.count())) lesson = p.locator("#tb-body .tb-topic:not(.pending)").first();
  if (!(await lesson.count())) throw new Error("v učbeniku ni nobene lekcije");
  await lesson.scrollIntoViewIfNeeded();
  await lesson.click();
  await settle(p, 400);
  await expectVisible(p, "#view-textbook .tb-title", "lekcija");
  await screen(p, `lekcija-${label}`);
  // Glava lekcije (#10): gradiva pod enim gumbom »Gradiva ▾« (Esc ga zapre), orodja v eni vrstici, na telefonu noben
  // gumb ob odprtju lekcije ni pod krogi Nazaj · 1/12 · Naprej.
  if (await p.locator("#tb-gradiva-btn").count()) {
    await click(p, "#tb-gradiva-btn", { wait: 50 });
    await expectVisible(p, "#tb-gradiva-list .tb-pdf", "seznam »Gradiva« v lekciji");
    await screen(p, `lekcija-gradiva-${label}`);
    await p.keyboard.press("Escape");
    if ((await p.locator("#tb-gradiva-list").isVisible()) || (await p.locator("#tb-gradiva-btn").getAttribute("aria-expanded")) !== "false") throw new Error("Esc ne zapre seznama »Gradiva«");
    // Nazaj (tipka telefona) z odprtim seznamom zapre seznam, lekcija ostane odprta.
    await click(p, "#tb-gradiva-btn", { wait: 50 });
    await p.goBack();
    await p.waitForTimeout(150);
    if (!(await p.locator("#view-textbook .tb-title").isVisible())) throw new Error("Nazaj z odprtim »Gradiva« je zaprl lekcijo");
    if (await p.locator("#tb-gradiva-list").isVisible()) throw new Error("Nazaj ne zapre seznama »Gradiva«");
  }
  if (p.viewportSize().width <= 400) {
    const g = await p.evaluate(() => {
      const box = document.querySelector("#view-textbook");
      const bar = box.querySelector(":scope > .tb-stepper")?.getBoundingClientRect();
      const tools = box.querySelector(".tb-tools").getBoundingClientRect();
      const pod = [];
      if (bar)
        for (const b of box.querySelectorAll(".tb-main :is(button, a[href], summary)")) {
          const r = b.getBoundingClientRect();
          if (r.width && r.height && b.checkVisibility() && r.bottom > bar.top && r.top < bar.bottom && r.right > bar.left && r.left < bar.right)
            pod.push(b.id || b.textContent.trim().slice(0, 30));
        }
      return { pod, tools: Math.round(tools.height) };
    });
    if (g.pod.length) throw new Error(`gumb v lekciji je pod krogi Nazaj · Naprej: ${g.pod.join(", ")}`);
    if (g.tools > 48) throw new Error(`orodja lekcije (Gradiva, Prijavi napako) niso v eni vrstici: ${g.tools} px`);
  }
  // »Prijavi napako« v lekciji (public/pilot/prijave.js): brez razloga opozori, z razlogom pošlje.
  await click(p, "#tb-report", { wait: 150 });
  await expectVisible(p, "#view-textbook .tb-tools + .report-box", "okvir za prijavo napake v lekciji");
  await screen(p, `lekcija-prijava-${label}`);
  await click(p, "#view-textbook .report-box .rep-send", { wait: 100 });
  await expectVisible(p, "#view-textbook .report-box .rep-err", "opozorilo, da je treba izbrati razlog");
  await click(p, "#view-textbook .report-box .rep-reasons button >> nth=1", { wait: 50 });
  await click(p, "#view-textbook .report-box .rep-send", { wait: 100 });
  // Okvir izgine šele, ko strežnik prijavo sprejme (prijave.js onSend): čakamo na to, ne na stalnih 400 ms (CI #1243:
  // na počasnem stroju je bil okvir po 400 ms še odprt, prijava pa je uspela).
  await p.locator("#view-textbook .report-box").waitFor({ state: "detached", timeout: 5000 }).catch(() => {});
  if (await p.locator("#view-textbook .report-box").count()) throw new Error("prijava napake v lekciji se ni poslala");
  if (!(await p.locator("#tb-report").isDisabled())) throw new Error("gumb »Prijavi napako« po prijavi ni označen kot prijavljeno");
  // Lekcija po korakih (privzeto): Naprej do konca, enkrat Nazaj; »Preveri se« in »Razloži drugače«
  // preveri v koraku, kjer sta (skriti koraki so hidden).
  const shown = (sel) => p.locator(sel).filter({ visible: true }).first();
  const steps = await p.locator("#tb-step-next").count();
  let checked = false;
  let alt = false;
  let sim = false;
  for (let i = 0; i < 60; i++) {
    // Simulacija: na računalniku ob strani, na telefonu v enem od korakov.
    if (!sim && (await shown(".tb-demo").count())) {
      const demo = shown(".tb-demo");
      await demo.scrollIntoViewIfNeeded();
      await p.waitForTimeout(300);
      if (!(await demo.locator(".tb-demo-mount").first().evaluate((m) => m.children.length))) throw new Error("simulacija se ni naložila");
      // Prvi viden drsnik ali gumb simulacije (nastavitev z malo vrednostmi ima skrit drsnik in gumbe).
      const ctl = demo.locator("input[type=range]:visible, button:visible").first();
      if (await ctl.count()) {
        if ((await ctl.getAttribute("type")) === "range") await ctl.fill(String(await ctl.evaluate((x) => x.max)));
        else await ctl.click();
      }
      await screen(p, `simulacija-${label}`);
      sim = true;
    }
    if (!checked && (await shown(".tb-check .tb-opt").count())) {
      const opt = shown(".tb-check .tb-opt");
      await opt.scrollIntoViewIfNeeded();
      await opt.click();
      if (!(await shown(".tb-check .tb-why").count())) throw new Error("»Preveri se« ne pokaže odziva");
      checked = true;
    }
    if (!alt && (await shown("#tb-alt-btn").count())) {
      await shown("#tb-alt-btn").scrollIntoViewIfNeeded();
      await click(p, "#tb-alt-btn");
      if (!(await p.locator("#tb-alt-body .explanation").isVisible())) throw new Error("»Razloži drugače« ne pokaže razlage");
      alt = true;
    }
    if (!steps || !(await p.locator("#tb-step-next").isEnabled())) break;
    if (i === 1) {
      await click(p, "#tb-step-prev", { wait: 50 });
      if (parseInt((await p.locator(".tb-step-count").innerText()).trim(), 10) !== 1) throw new Error("»Nazaj« v lekciji po korakih ne gre na 1. korak");
      await click(p, "#tb-step-next", { wait: 50 });
    }
    await click(p, "#tb-step-next", { wait: 50 });
    if (i === 0) await screen(p, `lekcija-korak-${label}`);
  }
  if (steps && (await p.locator("#tb-step-next").isEnabled())) throw new Error("lekcija po korakih ne pride do konca");
  if ((await p.locator(".tb-demo").count()) && !sim) throw new Error("simulacija lekcije ni bila vidna v nobenem koraku");
  // Nazaj na seznam in iskanje.
  await p.locator("#tb-back").scrollIntoViewIfNeeded();
  await click(p, "#tb-back");
  // Obvestilo »Hvala« po prijavi napake (3,5 s, app.js toast) je lahko na hitrem stroju še vidno: posnetek iskanja
  // naj ga ne zajame (CI #1243, racunalnik-1). Tapi gredo skozenj (pointer-events: none).
  await p.waitForFunction(() => { const t = document.querySelector("#toast"); return !t || t.hidden || !t.getClientRects().length; }, null, { timeout: 6000 }).catch(() => {});
  await p.fill("#tb-q", "ulom");
  await settle(p, 500);
  await screen(p, `ucbenik-iskanje-${label}`);
  await p.fill("#tb-q", "");
  await settle(p, 300);
}

async function chat(p, label) {
  await tab(p, "chat");
  await expectVisible(p, "#view-chat #composer", "inštruktor");
  if (await p.locator("#new-chat").isVisible()) await click(p, "#new-chat");
  await p.fill("#input", "Koliko je 3/4 + 1/8?");
  await click(p, "#send", { wait: 300 });
  await p.locator("#messages .msg.assistant, #messages [class*=assistant]").last().waitFor({ timeout: 8000 }).catch(() => {
    throw new Error("ni odgovora inštruktorja");
  });
  await p.waitForFunction(() => !document.querySelector("#send")?.disabled, null, { timeout: 8000 }).catch(() => {});
  await settle(p, 300);
  await screen(p, `klepet-${label}`);
  // Ulomki, vsote in integrali s tipk (j, 4. 11.; 14. 11.: izris kar v polju, brez surovega zapisa).
  await p.fill("#input", "Koliko je (3)/(4) + ∑_(n=1)^(5) n in ∫_(0)^(1) (x^(2)) dx?");
  await expectVisible(p, "#composer .vnos-izris .katex .mfrac", "ulomek izrisan v polju");
  if (!(await p.locator("#composer .vnos-izris .katex .mop").count())) throw new Error("vsota ali integral nista izrisana v polju");
  if (!(await p.evaluate(() => document.querySelector("#input").classList.contains("vnos-izrisan")))) throw new Error("surov zapis je viden v polju");
  await screen(p, `klepet-formule-${label}`);
  await p.fill("#input", "");
  await p.waitForFunction(() => document.querySelector("#composer .vnos-izris")?.hidden, null, { timeout: 3000 }).catch(() => {
    throw new Error("izris ostane po praznjenju polja");
  });
  // Način v glavi se zamenja kar tam (j, 4. 11.): »Celotna rešitev«, nato nazaj na »Vodenje«.
  for (const want of ["Celotna rešitev", "Vodenje"]) {
    await click(p, '#chat-state .chip-pick:has(select[data-pick="mode"]) .dd-btn', { wait: 200 });
    if (want !== "Vodenje") await screen(p, `klepet-glava-izbira-${label}`);
    await click(p, `.dd-list .dd-opt:has-text("${want}")`, { wait: 400 });
    const shown = await p.locator('#chat-state .chip-pick:has(select[data-pick="mode"]) .dd-label').textContent();
    if (shown.trim() !== want) throw new Error(`način v glavi ni »${want}«, ampak »${shown}«`);
  }
  const n = await p.locator("#conversation-list li").count();
  if (!n) throw new Error("pogovor ni na seznamu");
  // Gumbi z izbirami (<<IZBIRE [...]>>): pod zadnjim odgovorom, tap pošlje odgovor, gumbi izginejo.
  await p.fill("#input", "kaj je rešitev enačbe");
  await click(p, "#send", { wait: 300 });
  // Dolg odgovor se izpisuje z berljivim tempom; dotik pokaže vse naenkrat (gumbi pridejo na koncu izpisa).
  await p.waitForFunction(() => !document.querySelector("#send")?.disabled, null, { timeout: 8000 }).catch(() => {});
  if (await p.locator("#messages .msg.assistant.typing").count()) await click(p, "#messages .msg.assistant.typing", { wait: 300 });
  await expectVisible(p, "#messages .msg.assistant:last-child .choice-row .choice-btn", "gumbi z izbirami pod odgovorom", 8000);
  if (await p.locator("#messages .msg.assistant").last().evaluate((m) => m.textContent.includes("IZBIRE"))) throw new Error("blok IZBIRE je viden učencu");
  await screen(p, `klepet-izbire-${label}`);
  const before = await p.locator("#messages .msg.user").count();
  await click(p, "#messages .choice-row .choice-btn >> nth=0", { wait: 300 });
  await p.waitForFunction(() => !document.querySelector("#send")?.disabled, null, { timeout: 8000 }).catch(() => {});
  if ((await p.locator("#messages .msg.user").count()) !== before + 1) throw new Error("tap na izbiro ne pošlje odgovora");
  if ((await p.locator("#messages .msg.user").last().textContent()).trim() !== "Preverim z vstavljanjem") throw new Error("poslano ni besedilo izbire");
  await settle(p, 300);
  // Orodja aplikacije pod odgovorom (<<ODPRI …>>, <<GRAF …>>, <<SKICA …>>; public/klepet/odpri.js): poskus z nastavljeno
  // višino v oknu nad pogovorom (Esc ga zapre), 3D, premičen graf z drsnikom in skica.
  await p.fill("#input", "pokaži poskus");
  await click(p, "#send", { wait: 300 });
  await p.waitForFunction(() => !document.querySelector("#send")?.disabled, null, { timeout: 8000 }).catch(() => {});
  if (await p.locator("#messages .msg.assistant.typing").count()) await click(p, "#messages .msg.assistant.typing", { wait: 300 });
  const last = "#messages .msg.assistant:last-child";
  await expectVisible(p, `${last} .open-tools .open-btn`, "gumbi orodij pod odgovorom", 8000);
  if (await p.locator(last).evaluate((m) => /ODPRI|GRAF \[|SKICA/.test(m.textContent))) throw new Error("blok orodij je viden učencu");
  if ((await p.locator(`${last} .open-btn`).count()) < 2) throw new Error("manjka gumb za poskus ali 3D");
  await expectVisible(p, `${last} .open-graph canvas`, "graf v sporočilu");
  await expectVisible(p, `${last} .open-graph-slider input`, "drsnik grafa");
  await expectVisible(p, `${last} .open-sketch svg line`, "skica v sporočilu");
  await screen(p, `klepet-orodja-${label}`);
  await click(p, `${last} .open-btn >> nth=0`, { wait: 600 });
  await expectVisible(p, ".open-sim .open-sim-body.demo", "poskus v oknu nad pogovorom", 8000);
  const h = await p.evaluate(() => [...document.querySelectorAll(".open-sim input[type=range]")].find((i) => /^višina/i.test(i.getAttribute("aria-label") || ""))?.value);
  if (h != null && Number(h) !== 20) throw new Error(`nastavljena višina v poskusu je ${h}, ne 20`);
  await screen(p, `klepet-poskus-${label}`);
  await p.keyboard.press("Escape");
  await settle(p, 300);
  if (await p.locator(".open-sim").count()) throw new Error("Esc ne zapre okna s poskusom");
  // Brisanje pogovora z enim klikom, brez potrditve (j, 4. 11.): na koncu prejšnji pogovor odpremo znova.
  if (p.viewportSize().width > 760 && (await p.locator("#conversation-list").isVisible())) {
    const keep = await p.evaluate(() => document.querySelector("#conversation-list li.active span")?.textContent);
    await click(p, "#new-chat", { wait: 200 });
    await p.fill("#input", "Živjo");
    await click(p, "#send", { wait: 300 });
    await p.waitForFunction(() => !document.querySelector("#send")?.disabled, null, { timeout: 8000 }).catch(() => {});
    await settle(p, 300);
    const count = await p.locator("#conversation-list li").count();
    let asked = false;
    const onDialog = () => (asked = true);
    p.on("dialog", onDialog);
    await click(p, "#conversation-list li.active button", { wait: 500 });
    p.off("dialog", onDialog);
    if (asked) throw new Error("brisanje pogovora še vedno sprašuje za potrditev");
    if ((await p.locator("#conversation-list li").count()) !== count - 1) throw new Error("pogovor se z enim klikom ni izbrisal");
    if (keep) await p.evaluate((k) => [...document.querySelectorAll("#conversation-list li span")].find((x) => x.textContent === k)?.click(), keep);
    await settle(p, 400);
  }
}

// Mehurček inštruktorja: imena delov kalkulatorja, ki jih prekrije (prazno, če je skrit ali nič ne prekrije).
const covers = () => {
  const b = document.getElementById("chat-bubble");
  if (!b || b.hidden) return "";
  const r = b.getBoundingClientRect();
  return [...document.querySelectorAll("#view-graph :is(.calc-modes, .sc-keys, .sc-entry, .gc-panel, .gc-zoom)")]
    .filter((el) => el.offsetParent)
    .filter((el) => { const q = el.getBoundingClientRect(); return r.left < q.right && r.right > q.left && r.top < q.bottom && r.bottom > q.top; })
    .map((el) => el.className.split(" ")[0])
    .join(", ");
};
async function calculator(p, label) {
  await tab(p, "graph");
  await expectVisible(p, "#view-graph #graph-slot > *", "kalkulator");
  for (const mode of ["sci", "graph", "tools", "pse", "formulas"]) {
    await click(p, `#view-graph [data-calc-mode="${mode}"]`, { wait: 400 });
    const empty = await p.locator("#graph-slot").evaluate((s) => !s.innerText.trim() && !s.querySelector("canvas,svg"));
    if (empty) throw new Error(`kalkulator »${mode}« je prazen`);
    // Mehurček inštruktorja (po pogovoru) ne prekrije tipk, vnosa ali seznama grafa (okna.js KEEP_CLEAR, pilot 14. 11. 2026).
    const covered = await p.evaluate(covers);
    if (covered) throw new Error(`mehurček inštruktorja prekrije ${covered} v kalkulatorju »${mode}«`);
    await screen(p, `kalkulator-${mode}-${label}`);
    // Telefon ležeče: tipke so čez ves zaslon, zato se mehurček skrije namesto da bi pokril tipko (j 14. 11. 2026).
    if (mode === "sci" && p.viewportSize().width < 760) {
      const size = p.viewportSize();
      await p.setViewportSize({ width: size.height, height: size.width });
      let lez;
      try {
        await settle(p, 300);
        lez = await p.evaluate(covers);
      } finally {
        await p.setViewportSize(size);
        await settle(p, 300);
      }
      if (lez) throw new Error(`mehurček inštruktorja ležeče prekrije ${lez} v kalkulatorju`);
    }
  }
  // Znanstveni: izračun.
  await click(p, '#view-graph [data-calc-mode="sci"]', { wait: 300 });
  // Tipka Nazaj ob odprti plošči funkcij (⋯) in ob povečanem grafu (telefon) zapre samo to plast, kalkulator ostane
  // (j, 14. 11. 2026). Klik prek DOM, kot drugje v tem pregledu.
  const layers = [
    ["sci", '#view-graph .sc-key[data-ins="#more"]', "#view-graph .sc.sc-panel-open", "plošča funkcij"],
    ["graph", '#view-graph [data-act="expand"]', "#view-graph .gc.gc-full", "povečan graf"],
  ];
  for (const [mode, btn, open, what] of layers) {
    await click(p, `#view-graph [data-calc-mode="${mode}"]`, { wait: 400 });
    if (!(await p.locator(btn).isVisible())) continue; // gumb za povečan graf je samo na ozkem zaslonu
    await p.locator(btn).evaluate((b) => b.click());
    await settle(p, 200);
    if (!(await p.locator(open).count())) throw new Error(`ni se odprla plast »${what}«`);
    await p.goBack();
    await settle(p, 300);
    if ((await currentView(p)) !== "view-graph") throw new Error(`tipka Nazaj ob odprti plasti »${what}« zapre kalkulator (${await currentView(p)})`);
    if (await p.locator(open).count()) throw new Error(`tipka Nazaj ne zapre plasti »${what}«`);
  }
  // Nazaj se vrne na prejšnji zavihek kalkulatorja z nedotaknjenim stanjem (j, 24. 11. 2026: povezani zavihki)
  await click(p, '#view-graph [data-calc-mode="sci"]', { wait: 300 });
  await p.locator("#view-graph .sc-input").fill("12 + 30");
  await click(p, '#view-graph [data-calc-mode="tools"]', { wait: 400 });
  await p.goBack();
  await settle(p, 400);
  const active = await p.locator("#view-graph .calc-modes [data-calc-mode].active").getAttribute("data-calc-mode");
  if ((await currentView(p)) !== "view-graph" || active !== "sci") throw new Error(`Nazaj iz Orodij ni vrnil na Znanstveni (${await currentView(p)}, ${active})`);
  if ((await p.locator("#view-graph .sc-input").inputValue()) !== "12 + 30") throw new Error("Nazaj na Znanstveni: vnos se je izgubil");
  await p.locator("#view-graph .sc-input").fill("");
}

// Premična okna (public/okna.js): ukaz inštruktorju odpre kalkulator v oknu (telefon: spodnji list),
// zunaj klepeta ostane mehurček, ki odpre klepet v oknu; zavihek iz zgornje vrstice potegnemo na stran.
// Vsak zavihek zgoraj (tudi tedenske novosti) se odpre kot premično okno brez napak, vodoravnega
// drsenja in s pogledom na svojem mestu po zaprtju. Na računalniku vsak glavni pogled z dvema
// visokima stolpcema drug ob drugem dobi ročaj za širino (public/razdelilnik.js), docs/oblikovanje.md.
async function oknaVsi(p) {
  await tab(p, "path");
  // Okna iz prejšnjih korakov zapremo in jih na koncu vrnemo (sicer bi zavihek odprl okno namesto glavnega pogleda).
  const before = await p.$$eval(".okno[data-view]", (ws) => ws.map((w) => w.dataset.view));
  for (const v of before) await p.evaluate((v) => window.evklid.closeWindow(v), v);
  // Vidni zavihki brez »Jaz« (seznam, ne okno) in brez tistih pod »Jaz« (data-pod-jaz, odprejo se s seznama).
  const views = await p.$$eval(".topbar .tabs .tab[data-view]", (ts) =>
    ts.filter((t) => !t.hidden && t.getClientRects().length && t.dataset.view !== "me").map((t) => t.dataset.view),
  );
  for (const v of views) {
    if (v === "path") continue; // Učna pot je glavni pogled tega koraka
    const ok = await p.evaluate((v) => window.evklid.openWindow(v), v);
    if (!ok) throw new Error(`zavihek »${v}« se ne odpre kot okno`);
    await settle(p, 400);
    const bad = await p.evaluate((v) => {
      const w = document.querySelector(`.okno[data-view="${v}"]`);
      if (!w) return "ni okna";
      const body = w.querySelector(".okno-body") || w;
      if (body.scrollWidth > body.clientWidth + 2) return `vodoravno drsenje v oknu (${body.scrollWidth} > ${body.clientWidth})`;
      if (!w.querySelector(`#view-${v}`)) return "pogled ni v oknu";
      return "";
    }, v);
    if (bad) throw new Error(`okno »${v}«: ${bad}`);
    await p.evaluate((v) => window.evklid.closeWindow(v), v);
    await settle(p, 200);
    if (!(await p.locator(`#view-${v}`).evaluate((el) => el.parentElement === document.body || !el.closest(".okno")))) throw new Error(`pogled »${v}« se po zaprtju okna ni vrnil`);
  }
  // Dvostolpčne postavitve brez ročaja (nov pogled tedna brez makeSplitter): mreža z dvema stolpcema ali
  // vrstica flex z dvema deloma drug ob drugem. Dve visoki kartici, ki nista dvodelni pogled: data-brez-locnice.
  for (const v of views) {
    await tab(p, v);
    await settle(p, 300);
    const miss = await p.evaluate(() => {
      const main = document.querySelector("main.view:not([hidden]):not(.in-okno)");
      if (!main) return [];
      const out = [];
      for (const el of [main, ...main.querySelectorAll("*")]) {
        if (!el.offsetParent && el !== main) continue;
        const cs = getComputedStyle(el);
        if (cs.display === "grid") {
          const cols = cs.gridTemplateColumns.split(" ").filter((c) => parseFloat(c) > 0);
          if (cols.length !== 2 || cols.some((c) => parseFloat(c) < 240)) continue;
        } else if (!(cs.display.endsWith("flex") && cs.flexDirection.startsWith("row"))) continue;
        if (el.closest("[data-brez-locnice]")) continue;
        const kids = [...el.children].filter((c) => c.offsetParent && !c.classList.contains("split-handle") && !/absolute|fixed/.test(getComputedStyle(c).position));
        if (kids.length !== 2) continue;
        const [a, b] = kids.map((k) => k.getBoundingClientRect());
        if (Math.min(a.width, b.width) < 240 || Math.min(a.height, b.height) < innerHeight * 0.5) continue;
        if (!(a.right <= b.left + 2 || b.right <= a.left + 2)) continue; // eden pod drugim
        if (el.querySelector(":scope > .split-handle") || el.closest(".split-host")?.querySelector(":scope > .split-handle")) continue;
        out.push(el.id ? `#${el.id}` : `${el.tagName.toLowerCase()}.${[...el.classList].join(".")}`);
      }
      return out;
    });
    if (miss.length) throw new Error(`pogled »${v}«: dva stolpca brez ročaja za širino (${miss.join(", ")}); uporabi makeSplitter`);
  }
  await tab(p, "path");
  for (const v of before) await p.evaluate((v) => window.evklid.openWindow(v), v);
}

async function okna(p, label) {
  // Spodnji list je pravilo naprave, ne oznake toka: okna.js sheetMode (ozko ali dotik). iPad Pro ležeče (1366 × 1024,
  // dotik) gre po toku »racunalnik« (posnetki-naprave.cjs tokZa), aplikacija pa tam pravilno odpre list (7. 12. 2026:
  // pričakovano »okno« je padlo, odprt list je zaprl pot vsem nadaljnjim korakom, 42 težav).
  const sheet = await p.evaluate(() => matchMedia("(max-width: 760px), (hover: none) and (pointer: coarse)").matches);
  await tab(p, "chat");
  // Skrbnik (računalnik s strežnikom): »Prijavi napako« v glavi klepeta; brez opisa opozori, z opisom pošlje.
  await click(p, "#chat-bug", { wait: 150 });
  await expectVisible(p, "#view-chat .bug-box textarea", "okvir za skrbnikovo prijavo napake");
  await click(p, "#view-chat .bug-box .rep-send", { wait: 100 });
  await expectVisible(p, "#view-chat .bug-box .rep-err", "opozorilo, da je treba opisati napako");
  await p.fill("#view-chat .bug-box textarea", "Preizkus: prijava iz klepeta");
  await screen(p, `klepet-prijava-${label}`);
  await click(p, "#view-chat .bug-box .rep-send", { wait: 400 });
  if (await p.locator("#view-chat .bug-box").count()) throw new Error("skrbnikova prijava napake se ni poslala");
  // Skrbnik: »Predlagaj novo funkcijo« (žarnica) zamenja odprt obrazec za napako in pošlje zahtevo (kind = feature).
  await click(p, "#chat-bug", { wait: 150 });
  await click(p, "#chat-idea", { wait: 150 });
  if ((await p.locator("#view-chat .bug-box").count()) !== 1 || !(await p.locator('#view-chat .bug-box[data-kind="idea"]').count())) throw new Error("žarnica ni zamenjala obrazca za napako z obrazcem za novo funkcijo");
  await click(p, "#view-chat .bug-box .rep-send", { wait: 100 });
  await expectVisible(p, "#view-chat .bug-box .rep-err", "opozorilo, da je treba opisati novo funkcijo");
  await p.fill("#view-chat .bug-box textarea", "Preizkus: zahteva za novo funkcijo");
  await screen(p, `klepet-funkcija-${label}`);
  await click(p, "#view-chat .bug-box .rep-send", { wait: 400 });
  if (await p.locator("#view-chat .bug-box").count()) throw new Error("skrbnikova zahteva za novo funkcijo se ni poslala");
  await p.fill("#input", "Pokaži periodni sistem");
  await click(p, "#send", { wait: 300 });
  await expectVisible(p, '.okno[data-view="graph"] #graph-slot .pse, .okno[data-view="graph"] #graph-slot > *', "kalkulator v oknu po ukazu inštruktorju", 8000);
  if (sheet !== (await p.locator(".okno-sheet").count()) > 0) throw new Error(sheet ? "na telefonu okno ni spodnji list" : "na računalniku je okno spodnji list");
  if ((await currentView(p)) !== "view-chat") throw new Error("ukaz za okno je zamenjal glavni pogled");
  await screen(p, `okno-kalkulator-${label}`);
  await click(p, '.okno[data-view="graph"] .okno-x');
  if (await p.locator(".okno").count()) throw new Error("okno se ni zaprlo");
  // Prijava odgovora: skrbnik vidi odgovor tako, kot ga je videl učenec (izrisan HTML in naprava).
  // Odgovor pripnemo na besedilo: »Odprl sem …« pride za oknom, zato bi se »zadnji odgovor« med kliki spremenil
  // (okvir prijave je ostal v prejšnjem odgovoru in .rep-send v novem ni obstajal: locator.click 5000 ms, [view-chat]).
  const ans = '#view-chat .msg.assistant:has(.msg-report):has-text("Odprl sem")';
  {
    await p.locator(ans).first().waitFor({ timeout: 8000 }).catch(() => {});
    if (!(await p.locator(ans).count())) throw new Error("v klepetu ni odgovora s »Prijavi napako«");
    await click(p, `${ans} >> .msg-report`, { wait: 150 });
    await click(p, `${ans} >> .report-box .rep-reasons button >> nth=0`, { wait: 50 });
    await click(p, `${ans} >> .report-box .rep-send`, { wait: 400 });
    const seen = await p.evaluate(async () => {
      const { renderAdminReports } = await import("/pilot/prijave.js");
      const box = document.createElement("div");
      document.body.append(box);
      const api = async (u) => {
        const r = await fetch(u, { credentials: "same-origin" });
        if (!r.ok) throw new Error(`${u}: ${r.status}`);
        return r.json();
      };
      await renderAdminReports(box, { api });
      const li = box.querySelector('.adm-rep[data-kind="message"]');
      const { t } = await import("/i18n.js");
      const label = li?.querySelector(".adm-rep-shown > small")?.textContent;
      const out = { shown: label === t("adm.rep.shown") ? li.querySelector(".adm-rep-shown .msg").textContent.trim().length : 0, device: li?.querySelector("small")?.textContent || "" };
      box.remove();
      return out;
    });
    if (!seen.shown) throw new Error("prijava odgovora skrbniku ne pokaže odgovora, kot ga je videl učenec");
    if (!/web-(phone|tablet|desktop) \d+x\d+/.test(seen.device)) throw new Error(`prijava odgovora brez naprave (${seen.device})`);
  }
  if (!(await p.locator("#view-graph").evaluate((v) => v.hidden && v.parentElement === document.body))) throw new Error("kalkulator se po zaprtju okna ni vrnil na svoje mesto");
  await tab(p, "path");
  await expectVisible(p, "#chat-bubble .cb-main", "mehurček inštruktorja zunaj klepeta");
  await screen(p, `mehurcek-${label}`);
  await click(p, "#chat-bubble .cb-main", { wait: 300 });
  await expectVisible(p, '.okno[data-view="chat"] #composer', "klepet v oknu iz mehurčka");
  if (await p.locator("#chat-bubble").isVisible()) throw new Error("mehurček ostane, ko je klepet odprt");
  await click(p, '.okno[data-view="chat"] .okno-x');
  if (!sheet) {
    // Poteg zavihka Uči se na desni rob: okno, pripeto na desno polovico.
    const b = await p.locator('.topbar .tab[data-view="uci"]').boundingBox();
    const vw = p.viewportSize().width;
    await p.mouse.move(b.x + b.width / 2, b.y + b.height / 2);
    await p.mouse.down();
    for (let i = 1; i <= 10; i++) await p.mouse.move(b.x + b.width / 2 + (vw - 4 - b.x - b.width / 2) * (i / 10), b.y + 30 + 300 * (i / 10));
    await p.mouse.up();
    await settle(p, 300);
    const w = await p.locator('.okno[data-view="uci"]').boundingBox();
    if (!w || Math.abs(w.x + w.width - vw) > 2 || Math.abs(w.width - vw / 2) > 2) throw new Error("zavihek, spuščen ob desnem robu, ni okno na desni polovici");
    await screen(p, `okno-ucbenik-desno-${label}`);
    // Zavihek v oknu se zamenja kot v glavnem pogledu.
    await click(p, '.okno[data-view="uci"] [data-uci-tab="lab"]', { wait: 300 });
    await expectVisible(p, '.okno[data-view="uci"] #view-lab .lab-card', "laboratorij v oknu Uči se");
    await click(p, '.okno[data-view="uci"] .okno-max');
    if ((await currentMain(p)) !== "view-uci" || (await p.locator(".okno").count())) throw new Error("»Odpri čez cel zaslon« ne vrne Uči se v glavni pogled");
    await tab(p, "path");
  }
  // Mehurček, povlečen na X, izgine (prej se je X skril, preden je bil spust preverjen); X ga privlači.
  await tab(p, "path");
  if (await p.locator("#chat-bubble").isVisible()) {
    const b = await p.locator("#chat-bubble .cb-main").boundingBox();
    const vw = p.viewportSize().width;
    const vh = p.viewportSize().height;
    // Prime sredino: na nizkem zaslonu je mehurček jeziček, širok 24 px (UX PR 1).
    const cx = b.x + b.width / 2;
    const cy = b.y + b.height / 2;
    await p.mouse.move(cx, cy);
    await p.mouse.down();
    for (let i = 1; i <= 12; i++) await p.mouse.move(cx + (vw / 2 - 40 - cx) * (i / 12), cy + (vh - 100 - cy) * (i / 12));
    await settle(p, 150);
    if (!(await p.locator("#chat-bubble.magnet").count())) throw new Error("X ne privlači mehurčka");
    await screen(p, `mehurcek-x-${label}`);
    await p.mouse.up();
    await settle(p, 400);
    if (await p.locator("#chat-bubble").isVisible()) throw new Error("mehurček, spuščen na X, se ni zaprl");
  }
}

// Ločnice med deli strani (public/razdelilnik.js): poteg ločnice ob seznamu pogovorov razširi seznam,
// širina ostane po ponovnem nalaganju, puščica jo spremeni za 16 px, dvoklik vrne privzeto.
async function razdelilnik(p, label) {
  const handle = async () => {
    await tab(p, "chat");
    const h = p.locator("#view-chat > .split-handle");
    await h.waitFor({ state: "visible", timeout: 5000 }).catch(() => {
      throw new Error("ni ločnice ob seznamu pogovorov");
    });
    return h;
  };
  const width = () => p.locator("#view-chat > .sidebar").evaluate((el) => Math.round(el.getBoundingClientRect().width));
  let h = await handle();
  const w0 = await width();
  const b = await h.boundingBox();
  const y = b.y + Math.min(b.height / 2, 300);
  await p.mouse.move(b.x + b.width / 2, y);
  await p.mouse.down();
  for (let i = 1; i <= 5; i++) await p.mouse.move(b.x + b.width / 2 + 16 * i, y);
  await p.mouse.up();
  await settle(p, 200);
  const w1 = await width();
  if (Math.abs(w1 - w0 - 80) > 3) throw new Error(`poteg ločnice ni razširil seznama pogovorov (${w0} → ${w1} px)`);
  await screen(p, `razdelilnik-klepet-${label}`);
  await p.reload();
  await settle(p, 500);
  h = await handle();
  const w2 = await width();
  if (Math.abs(w2 - w1) > 2) throw new Error(`širina seznama se po ponovnem nalaganju ni ohranila (${w1} → ${w2} px)`);
  await h.focus();
  await p.keyboard.press("ArrowLeft");
  await settle(p, 150);
  if (Math.abs((await width()) - (w2 - 16)) > 2) throw new Error("puščica levo na ločnici ne zoži seznama za 16 px");
  await h.dblclick();
  await settle(p, 200);
  if (Math.abs((await width()) - w0) > 2) throw new Error("dvoklik na ločnico ne vrne privzete širine");
  await tab(p, "path");
}

async function competition(p, label, view = "competition") {
  await tab(p, view);
  await expectVisible(p, `#${view}-content [data-comp-train]`, "tekmovanja ali izpiti");
  if (view === "competition" && (await p.locator("#competition-content [data-prep]").count())) throw new Error("v Tekmovanjih je še preklop na NPZ in maturo");
  await screen(p, `${view === "exams" ? "npz-matura" : "tekmovanja"}-${label}`);
  await click(p, `#${view}-content [data-comp-train]`, { wait: 400 });
  await expectVisible(p, "#practice .task", "naloga tekmovalnega treninga");
  // Trening do konca: »Ne vem« ni, zato odgovorimo pravilno ali narobe, dokler ni konec.
  let id = null;
  for (let i = 0; i < 12; i++) {
    if (await p.locator("#practice .result").isVisible()) break;
    id = await shownTaskId(p, id);
    if (!id) break;
    const { right, wrong } = answersFor(taskAnswer(p.db, id));
    await answerTask(p, p.db, i % 2 ? wrong || right : right || wrong);
    if (await p.locator("#fb-retry").isVisible()) {
      await click(p, "#fb-retry");
      await answerTask(p, p.db, right);
    }
    if (await p.locator("#practice .result").isVisible()) break;
    await click(p, "#fb-next", { wait: 250 });
  }
  if (!(await p.locator("#practice .result").isVisible())) throw new Error("trening se ni končal");
  await screen(p, `trening-konec-${label}`);
  await click(p, "#fb-back");
  if ((await currentView(p)) !== `view-${view}`) throw new Error(`gumb na koncu treninga ne vodi na ${view}`);
}

async function contest(p, label, view = "competition") {
  // Poskusno tekmovanje: začni, preskoči eno nalogo, končaj, poglej rezultat.
  await click(p, `#${view}-content [data-comp-contest]`, { wait: 400 });
  await expectVisible(p, "#practice .task", "naloga poskusnega tekmovanja");
  await screen(p, `poskusni-${label}`);
  await click(p, "#c-skip", { wait: 300 });
  await click(p, "#c-finish", { wait: 400 });
  await expectVisible(p, "#practice .result", "rezultat poskusnega tekmovanja");
  await screen(p, `poskusni-rezultat-${label}`);
  await click(p, "#fb-back");
  if ((await currentView(p)) !== `view-${view}`) throw new Error(`rezultat poskusnega izpita ne vodi na ${view}`);
}

// NPZ in matura (slovenska OŠ in SŠ): pripravljenost, »Vadi« pri šibki temi, pretekle pole (samo povezave na ric.si).
async function examsView(p, label) {
  await tab(p, "exams");
  await expectVisible(p, "#exams-content .exam-ready", "NPZ in matura: pripravljenost");
  await expectVisible(p, '#exam-papers .pp-row a[href^="https://www.ric.si/mma/"]', "pretekle pole");
  await screen(p, `npz-matura-pole-${label}`);
  // Poskusni izpit na naši poli (public/pole/our-paper.js openExamSim): uvod → pisanje z uro → ocena po točkovniku →
  // rezultat po temah; po zaprtju je rezultat na strani (Tvoje poskusne pole).
  await click(p, "#exam-papers .pp-sim", { wait: 500 });
  await expectVisible(p, ".pv.op-sim [data-sim-start]", "poskusni izpit: uvod", 8000);
  await screen(p, `poskusni-izpit-uvod-${label}`);
  await click(p, ".pv.op-sim [data-sim-start]", { wait: 300 });
  await expectVisible(p, ".pv.op-sim .op-timer", "poskusni izpit: ura");
  if (await p.locator(".pv.op-sim .op-sol, .pv.op-sim [data-op-show]").count()) throw new Error("poskusni izpit: rešitve so vidne med pisanjem");
  await screen(p, `poskusni-izpit-pisanje-${label}`);
  await click(p, ".pv.op-sim [data-sim-finish]", { wait: 300 });
  await expectVisible(p, ".pv.op-sim .op-pick [data-sim-pt]", "poskusni izpit: ocena po točkovniku");
  await click(p, ".pv.op-sim .op-pick [data-sim-pt]:last-child", { wait: 100 });
  await screen(p, `poskusni-izpit-ocena-${label}`);
  await click(p, ".pv.op-sim [data-sim-save]", { wait: 800 });
  await expectVisible(p, ".pv.op-sim .op-sim-result", "poskusni izpit: rezultat", 8000);
  await screen(p, `poskusni-izpit-rezultat-${label}`);
  await p.keyboard.press("Escape");
  await p.waitForTimeout(300);
  if (await p.locator(".pv").count()) throw new Error("Esc ne zapre poskusnega izpita");
  await expectVisible(p, "#exams-content .exam-sims .sim-list li", "Tvoje poskusne pole", 8000);
  // Naša pola (public/pole/our-paper.js openOurPaper): izbirni odgovor z dotikom, rešitve samo na koncu (»Preveri rešitve«).
  await click(p, "#exam-papers .pp-ours", { wait: 500 });
  await expectVisible(p, ".pv.op [data-op-finish]", "naša pola: Preveri rešitve", 8000);
  if (await p.locator(".pv.op .op-sol, .pv.op [data-op-show]").count()) throw new Error("naša pola: rešitve so vidne pred koncem");
  if (await p.locator(".pv.op [data-op-ch]").count()) {
    await click(p, ".pv.op [data-op-ch]", { wait: 100 });
    if ((await p.locator(".pv.op [data-op-ch]").first().getAttribute("aria-pressed")) !== "true") throw new Error("naša pola: dotik ne izbere odgovora");
  }
  await screen(p, `nasa-pola-izbira-${label}`);
  await click(p, ".pv.op [data-op-finish]", { wait: 300 });
  await expectVisible(p, ".pv.op .op-sol", "naša pola: rešitve na koncu");
  await screen(p, `nasa-pola-resitve-${label}`);
  await p.keyboard.press("Escape");
  await p.waitForTimeout(300);
  if (await p.locator(".pv").count()) throw new Error("Esc ne zapre naše pole");
  await click(p, "#exams-content [data-er-practice]", { wait: 500 });
  await expectVisible(p, "#view-topic #practice .task", "vaja šibke teme");
  await click(p, "#back-to-path", { wait: 300 });
  if ((await currentView(p)) !== "view-exams") throw new Error("»Nazaj« z vaje šibke teme ne vodi v NPZ in maturo");
  // »Rešuj z inštruktorjem« pri poli: nov pogovor z vnaprej napisanim sporočilom (ne pošlje ga samo).
  await click(p, "#exam-papers .pp-tutor", { wait: 500 });
  if ((await currentView(p)) !== "view-chat") throw new Error("»Rešuj z inštruktorjem« ne odpre inštruktorja");
  if (!(await p.inputValue("#input")).trim()) throw new Error("»Rešuj z inštruktorjem«: sporočilo ni pripravljeno");
  await p.fill("#input", "");
  await tab(p, "exams");
  await expectVisible(p, '#exam-papers .pp-row', "pretekle pole po vrnitvi");
  // »Odpri preneseno polo«: majhen PDF (ne prava pola RIC) se odpre v napravi, naloga dobi »Pomoč pri tej nalogi«.
  // EVKLID_PREVERI_POLA=<pot do prenesene pole>: ročni preizkus s pravo polo (samo lokalno, nikoli v repozitorij).
  const real = process.env.EVKLID_PREVERI_POLA;
  const pdf = real ? { name: "pola.pdf", mimeType: "application/pdf", buffer: fs.readFileSync(real) } : { name: "pola.pdf", mimeType: "application/pdf", buffer: tinyPdf(SAMPLE) };
  await p.locator("#exam-papers [data-pp-local]").first().setInputFiles(pdf);
  await expectVisible(p, ".pv .pv-task .pv-help", "naloga v preneseni poli", 15000);
  const found = await p.locator(".pv .pv-task").count();
  if (real ? !found : found !== 2) throw new Error(`prenesena pola: najdenih nalog ${found}, pričakovani 2`);
  if (real) console.log(`prenesena pola (${label}): ${await p.locator(".pv .pv-help").count()} gumbov za ${found} območij`);
  await expectVisible(p, ".pv .pv-page canvas[width]:not([width='0'])", "izris strani prenesene pole", 15000);
  await screen(p, `prenesena-pola-${label}`);
  await click(p, ".pv [data-pv-close]", { wait: 200 });
  if (await p.locator(".pv").count()) throw new Error("prenesene pole ni mogoče zapreti");
  // »Pomoč pri tej nalogi«: nov pogovor, v enem sporočilu izrez naloge (slika) in besedilo.
  await p.locator("#exam-papers [data-pp-local]").first().setInputFiles(pdf);
  await expectVisible(p, ".pv .pv-task .pv-help", "naloga v preneseni poli", 15000);
  await click(p, ".pv .pv-task .pv-help", { wait: 800 });
  if ((await currentView(p)) !== "view-chat") throw new Error("»Pomoč pri tej nalogi« ne odpre inštruktorja");
  await expectVisible(p, "#messages .msg.user", "sporočilo z nalogo iz pole", 10000);
  const sent = await p.locator("#messages .msg.user").last().innerText();
  if (!/1/.test(sent) || !(await p.locator("#messages .msg.user").last().locator("img, .photo-note").count())) throw new Error("»Pomoč pri tej nalogi«: v sporočilu ni naloge s sliko");
  await screen(p, `prenesena-pola-pomoc-${label}`);
  await tab(p, "exams");
  await expectVisible(p, '#exam-papers .pp-row', "pretekle pole po pomoči pri nalogi");
  // Pola ostane v pomnilniku: »Odpri preneseno polo« jo po pomoči odpre znova brez izbire datoteke; Esc jo pozabi.
  await p.locator("#exam-papers .pp-local").first().click();
  await expectVisible(p, ".pv .pv-task .pv-help", "ponovno odprta pola po pomoči", 15000);
  await p.keyboard.press("Escape");
  await p.waitForTimeout(200);
  if (await p.locator(".pv").count()) throw new Error("Esc ne zapre ponovno odprte pole");
  // Ista pola na telefonski širini (360 px): brez vodoravnega drsenja, gumb za pomoč viden.
  const size = p.viewportSize();
  await p.setViewportSize({ width: 360, height: 740 });
  await p.locator("#exam-papers [data-pp-local]").first().setInputFiles(pdf);
  await expectVisible(p, ".pv .pv-task .pv-help", "naloga v preneseni poli na telefonu", 15000);
  await expectVisible(p, ".pv .pv-page canvas[width]:not([width='0'])", "izris strani na telefonu", 15000);
  await screen(p, `prenesena-pola-360-${label}`);
  await p.keyboard.press("Escape");
  await p.waitForTimeout(200);
  if (await p.locator(".pv").count()) throw new Error("Esc ne zapre prenesene pole");
  await p.setViewportSize(size);
  // Naloga pole, omenjena v klepetu (public/naloga-pole/naloga-pole.js): manjkajoča pola → gumbi; nato naša naloga z opombo,
  // »Odpri v Evklidovi poli« in izvirnik (napačna pola RIC se ne odpre, prava se odpre).
  await tab(p, "chat");
  await p.fill("#input", "matura mat OR 2024 naloga B4");
  await click(p, "#send", { wait: 500 });
  await expectVisible(p, ".paper-note [data-np-add]", "vprašanje po izpitni poli v klepetu");
  await screen(p, `naloga-pole-vprasanje-${label}`);
  await click(p, ".paper-note [data-np-add]:nth-child(2)", { wait: 800 }); // 2. izpitna pola
  await expectVisible(p, ".paper-note [data-np-ours]", "Evklidova naloga v klepetu", 8000);
  const asked = await p.locator("#messages .msg.user").last().innerText();
  if (!/B4\. naloga/.test(asked) || /pola 2/.test(asked)) throw new Error(`naloga pole v klepetu: nepričakovano sporočilo »${asked.slice(0, 120)}«`);
  await p.waitForFunction(() => !document.querySelector("#send")?.disabled, null, { timeout: 8000 }).catch(() => {});
  await screen(p, `naloga-pole-klepet-${label}`);
  await p.locator(".paper-note [data-np-file]").last().setInputFiles({ ...pdf, name: "M241-401-1-1.pdf" });
  await p.waitForTimeout(300);
  if (await p.locator(".pv").count()) throw new Error("izvirnik: odprla se je napačna pola (1 namesto 2)");
  await p.locator(".paper-note [data-np-file]").last().setInputFiles({ ...pdf, name: "M241-401-1-2.pdf" });
  await expectVisible(p, ".pv .pv-page", "izvirnik iz klepeta", 15000);
  await p.keyboard.press("Escape");
  await p.waitForTimeout(200);
  await click(p, ".paper-note [data-np-ours]", { wait: 800 });
  await expectVisible(p, ".pv.op .op-task", "Evklidova pola iz klepeta", 8000);
  await p.keyboard.press("Escape");
  await p.waitForTimeout(200);
  if (await p.locator(".pv").count()) throw new Error("Esc ne zapre Evklidove pole, odprte iz klepeta");
  await tab(p, "exams");
  // Pole sledijo čipom na vrhu; »Druge pretekle pole« odpre izbiro po korakih (drobtine vrnejo korak, izbira ga zapre).
  if (await p.locator("#exam-papers .lp-opt").count()) throw new Error("pri polah je še drug izbirnik šole/izpita");
  await click(p, "#exam-papers [data-pp-other]", { wait: 200 });
  await click(p, "#exam-papers .lp-crumb[data-pp-step=\"exam\"]", { wait: 200 });
  await expectVisible(p, "#exam-papers .lp-opt", "izbira izpita pri polah");
  await click(p, "#exam-papers .lp-opt", { wait: 200 });
}

async function games(p, label) {
  await tab(p, "games");
  await expectVisible(p, "#games-content .gm-portal", "igre");
  await screen(p, `igre-${label}`);
  // strani mreže (60 iger na stran): druga stran ima igre, nato nazaj na prvo
  if (await p.locator("#games-content .gm-pager").count()) {
    await click(p, '#games-content .gm-pager [data-page="1"]', { wait: 300 });
    const cur = await p.locator("#games-content .gm-pager [aria-current]").textContent();
    if (cur.trim() !== "2") throw new Error(`strani iger: po kliku na 2 je izbrana stran ${cur}`);
    if (!(await p.locator("#games-content .gm-sec .gm-tile").count())) throw new Error("strani iger: druga stran je prazna");
    await click(p, '#games-content .gm-pager [data-page="0"]', { wait: 300 });
  }
  const tile = p.locator("#games-content .gm-tile:not(.gm-locked)").first();
  if (!(await tile.count())) throw new Error("ni odklenjene igre");
  await tile.click();
  await expectVisible(p, ".gm-play [data-act=play]", "začetek igre");
  await screen(p, `igra-${label}`);
  await p.evaluate(() => (window.__fastGames = true));
  await click(p, ".gm-play [data-act=play]", { wait: 200 });
  // Do konca igre: brez odgovorov se čas za nalogo izteče in igra porabi vsa življenja.
  const over = () => p.locator(".gm-end").isVisible();
  for (let i = 0; i < 240 && !(await over()); i++) await p.waitForTimeout(250); // do 60 s (počasen stroj, igra brez časovne meje)
  await p.evaluate(() => (window.__fastGames = false));
  if (!(await over())) throw new Error("igra se ni končala (brez odgovorov bi morala izgubiti vsa življenja)");
  await settle(p, 400);
  await screen(p, `igra-konec-${label}`);
  await click(p, ".gm-end [data-act=exit]");
  await expectVisible(p, "#games-content .gm-portal", "igre po koncu igre");
}

// Laboratorij (public/ucenje/laboratorij.js): seznam poskusov, odprt poskus s simulacijo; Nazaj in Esc vrneta na seznam,
// »Odpri temo v učbeniku« odpre lekcijo.
async function lab(p, label) {
  await tab(p, "lab");
  await expectVisible(p, "#view-lab .lab-card", "poskusi v laboratoriju");
  await screen(p, `laboratorij-${label}`);
  const opened = "#view-lab .lab-mount .demo-reset, #view-lab .lab-locked";
  await click(p, "#view-lab .lab-card [data-lab-open]", { wait: 300 });
  await expectVisible(p, opened, "odprt poskus");
  await screen(p, `poskus-${label}`);
  // »Vprašaj inštruktorja« v poskusu (odklenjenem): klepet z vpisanim vprašanjem, gumb »Nazaj na: …« vrne v isti poskus.
  const ask = p.locator("#view-lab [data-lab-ask]");
  if (await ask.count()) {
    const naslov = ((await p.locator("#view-lab .lab-title span").textContent()) || "").trim();
    await ask.click();
    await settle(p, 300);
    if ((await currentView(p)) !== "view-chat") throw new Error("»Vprašaj inštruktorja« v poskusu ne odpre klepeta");
    if (!(await p.locator("#input").inputValue()).includes(naslov)) throw new Error("v klepetu ni vpisano ime poskusa");
    await expectVisible(p, "#chat-return", "gumb »Nazaj na: …« v klepetu");
    if (!((await p.locator("#chat-return").textContent()) || "").includes(naslov)) throw new Error("gumb »Nazaj na: …« nima imena poskusa");
    // Faza B: vrstica »Inštruktor bo videl …« in posnetek stanja (server/instruktor/ucni-kontekst.js) z naslednjim sporočilom.
    await expectVisible(p, "#chat-kontekst", "vrstica »Inštruktor bo videl …«");
    await screen(p, `poskus-vprasaj-${label}`);
    await p.locator("#input").fill(`${await p.locator("#input").inputValue()}zakaj?`);
    const [req] = await Promise.all([
      p.waitForRequest((r) => r.method() === "POST" && /\/api\/conversations\/\d+\/messages$/.test(r.url()), { timeout: 10000 }),
      p.locator("#send").click(),
    ]);
    const k = JSON.parse(req.postData() || "{}").kontekst;
    if (k?.sourceType !== "lab" || !k.sourceId) throw new Error(`sporočilo iz poskusa nima posnetka stanja (${JSON.stringify(k)})`);
    if (!k.parameters?.length) throw new Error("posnetek poskusa nima nobene nastavitve");
    await (await req.response())?.finished(); // odgovor (SSE) do konca, preden zapustimo klepet
    await settle(p, 500);
    if (await p.locator("#chat-kontekst").isVisible()) throw new Error("vrstica »Inštruktor bo videl …« ostane po poslanem sporočilu");
    await click(p, "#chat-return", { wait: 300 });
    if ((await currentView(p)) !== "view-lab") throw new Error("»Nazaj na: …« ne vrne v laboratorij");
    await expectVisible(p, "#view-lab .lab-mount .demo-reset", "isti poskus po vrnitvi iz klepeta");
    if (((await p.locator("#view-lab .lab-title span").textContent()) || "").trim() !== naslov) throw new Error("po vrnitvi iz klepeta je odprt drug poskus");
    // Tipka Nazaj v klepetu vodi prav tako nazaj v poskus.
    await ask.click();
    await settle(p, 300);
    await p.locator("#input").fill("");
    await p.goBack();
    await settle(p, 300);
    if ((await currentView(p)) !== "view-lab" || !(await p.locator("#view-lab .lab-mount .demo-reset").count())) throw new Error("tipka Nazaj iz klepeta ne vrne v poskus");
  }
  // »Povečaj risbo« (ozek zaslon): tipka Nazaj zapre le povečavo, poskus ostane odprt; ozadje ni več neodzivno (inert).
  const zoom = p.locator("#view-lab .lab-mount .lab-zoom");
  if ((await zoom.count()) && (await zoom.isVisible())) {
    await zoom.click();
    await expectVisible(p, "#view-lab .demo-stage.lab-povecano", "povečana risba");
    await screen(p, `poskus-povecan-${label}`);
    await p.goBack();
    await settle(p, 300);
    if (await p.locator(".lab-povecano").count()) throw new Error("Nazaj ne zapre povečave risbe");
    if (!(await p.locator(opened).first().isVisible())) throw new Error("Nazaj je s povečavo zaprl tudi poskus");
    if (await p.locator("[inert]").count()) throw new Error("po zaprti povečavi je del strani ostal neodziven (inert)");
    // poskus se zapre med odprto povečavo (drug pogled): inert mora izginiti
    await zoom.click();
    await expectVisible(p, "#view-lab .demo-stage.lab-povecano", "povečana risba");
    await p.evaluate(() => document.querySelector("#view-lab .lab-mount").replaceChildren());
    await p.waitForFunction(() => !document.querySelector("[inert]"), null, { timeout: 3000 }).catch(() => { throw new Error("odstranjen poskus med povečavo: stran je ostala neodzivna (inert)"); });
    await p.goBack();
    await settle(p, 300);
    await click(p, "#view-lab .lab-card [data-lab-open]", { wait: 300 });
    await expectVisible(p, opened, "odprt poskus");
  }
  await p.goBack();
  await settle(p, 300);
  if ((await currentView(p)) !== "view-lab") throw new Error("Nazaj v poskusu ne vodi na seznam laboratorija");
  await expectVisible(p, "#view-lab .lab-card", "seznam po tipki Nazaj");
  await click(p, "#view-lab .lab-card [data-lab-open]", { wait: 300 });
  await expectVisible(p, opened, "odprt poskus");
  await p.keyboard.press("Escape");
  await expectVisible(p, "#view-lab .lab-card", "seznam po Esc");
  await click(p, "#view-lab .lab-card [data-lab-topic]", { wait: 300 });
  await expectVisible(p, "#view-textbook .tb-title", "tema učbenika iz laboratorija");
  // Tipka Nazaj iz te lekcije vrne v Laboratorij (ne na kazalo učbenika); nato znova v isto temo.
  await p.goBack();
  await settle(p, 300);
  if ((await currentView(p)) !== "view-lab") throw new Error("Nazaj iz lekcije, odprte v laboratoriju, ne vrne v laboratorij");
  await click(p, "#view-lab .lab-card [data-lab-topic]", { wait: 300 });
  await expectVisible(p, "#view-textbook .tb-title", "tema učbenika iz laboratorija");
  // Iz lekcije en dotik nazaj v isti poskus (»Uči se«: povezava iz kataloga, textbook.js .tb-links).
  await expectVisible(p, "#view-textbook .tb-link[data-tb-lab]", "povezava »Poskus v laboratoriju« v lekciji");
  await screen(p, `lekcija-povezave-${label}`);
  await click(p, "#view-textbook .tb-link[data-tb-lab]", { wait: 400 });
  await expectVisible(p, "#view-lab .lab-stage", "poskus iz lekcije");
  if ((await currentView(p)) !== "view-lab") throw new Error("povezava iz lekcije ne odpre zavihka Laboratorij");
  await click(p, "#view-lab [data-lab-back]", { wait: 300 });
}

async function views(p, label) {
  for (const v of ["corner", "progress", "settings", "league", "schedule"]) {
    await step(p, `${v}-${label}`, async () => {
      await tab(p, v);
      await settle(p, 300);
      if ((await currentView(p)) !== `view-${v}`) throw new Error(`zavihek ${v} se ni odprl`);
      await screen(p, `${v}-${label}`);
    });
  }
}

// Nastavitve so v skupinah (<details>, index.html): pred dotikom polja v zaprti skupini jo odpremo.
const odpriSkupino = (p, sel) =>
  p.evaluate((sel) => {
    for (let d = document.querySelector(sel)?.closest("details"); d; d = d.parentElement?.closest("details")) d.open = true;
  }, sel);
async function settingsChange(p) {
  await tab(p, "settings");
  await odpriSkupino(p, '#settings-form select[name="data_mode"]');
  const sel = p.locator('#settings-form select[name="data_mode"]');
  await sel.selectOption("lite");
  await click(p, '#settings-form button[type="submit"]', { wait: 300 });
  await expectVisible(p, "#settings-saved", "»Shranjeno«");
  const saved = await p.evaluate(async () => {
    const id = localStorage.getItem("studentId");
    return (await (await fetch(`/api/students/${id}`)).json()).settings.data_mode;
  });
  if (saved !== "lite") throw new Error(`nastavitev ni shranjena (${saved})`);
  await sel.selectOption("auto");
  await click(p, '#settings-form button[type="submit"]', { wait: 300 });
}

// Nastavitve na telefonu (j 25. 11. 2026: bile so 8,9 zaslona): skupine, privzeto odprta le Učenje, so skupaj največ
// NASTAVITVE_ZASLONOV zaslonov; kartica Varnost (stiska, starši) je vidna brez dotika (ni v zaprti skupini).
const NASTAVITVE_ZASLONOV = 3.5;
async function nastavitveTelefon(p) {
  await tab(p, "settings");
  await p.evaluate(() => document.querySelectorAll("#view-settings details[data-skupina]").forEach((d) => (d.open = d.dataset.skupina === "ucenje")));
  await settle(p, 300);
  const r = await p.evaluate(() => {
    const v = document.querySelector("#view-settings");
    const s = document.querySelector("#safety-card");
    const glave = [...v.querySelectorAll(".set-grp > summary")].filter((x) => x.getClientRects().length);
    return {
      // Merilo je zaslon pokončno (j 25. 11.: 8,9 → 3,1 zaslona na telefonu pokončno). Ležeče je zaslon 390 px nizek,
      // zato se šteje v višinah pokončnega zaslona (daljša stranica), sicer bi isto besedilo štelo dvakrat več zaslonov.
      zasloni: v.scrollHeight / Math.max(innerHeight, innerWidth),
      varnost: !!s && s.getClientRects().length > 0 && !s.closest("details") && !!s.textContent.trim(),
      glave: glave.length,
      nizke: glave.filter((x) => x.getBoundingClientRect().height < 44).length,
    };
  });
  if (r.zasloni > NASTAVITVE_ZASLONOV) throw new Error(`Nastavitve so dolge ${r.zasloni.toFixed(1)} zaslona (največ ${NASTAVITVE_ZASLONOV})`);
  if (!r.varnost) throw new Error("kartica Varnost ni vidna brez dotika");
  if (r.glave < 4 || r.nizke) throw new Error(`glave skupin: ${r.glave}, nižjih od 44 px: ${r.nizke}`);
  await screen(p, "nastavitve-skupine");
  // Dotik glave odpre skupino in pokaže njeno vsebino, drugi dotik jo zapre.
  await click(p, '#view-settings [data-skupina="videz"] > summary', { wait: 200 });
  await expectVisible(p, "#appearance", "Videz po dotiku glave skupine");
  await click(p, '#view-settings [data-skupina="videz"] > summary', { wait: 200 });
  if (await p.locator("#appearance").isVisible()) throw new Error("drugi dotik ne zapre skupine Videz");
}

async function schedule(p) {
  await tab(p, "schedule");
  await click(p, '#view-schedule [data-act="lesson"]');
  await p.fill('#sch-lesson-form input[name="name"]', "Matematika");
  await p.selectOption('#sch-lesson-form select[name="period"]', "2");
  await click(p, '#sch-lesson-form button.primary', { wait: 300 });
  await expectVisible(p, "#view-schedule .sch-lesson", "ura v urniku");
  await click(p, '#view-schedule [data-act="event"]');
  const d = new Date(Date.now() + 10 * 864e5).toISOString().slice(0, 10);
  await p.fill('#sch-event-form input[name="subject"]', "Matematika");
  await p.fill('#sch-event-form input[name="date"]', d);
  await click(p, '#sch-event-form button.primary', { wait: 400 });
  // Nov test s predmetom aplikacije odpre izbiro sklopov: izberemo prvega in shranimo.
  if (await p.locator('#sch-event-form input[name="unit"]').count()) {
    await p.locator('#sch-event-form input[name="unit"]').first().check();
    await click(p, '#sch-event-form button.primary', { wait: 400 });
  }
  await expectVisible(p, '#view-schedule [data-event]', "test v urniku");
  await screen(p, "urnik-izpolnjen");
}

// Skeniraj nalogo: vpis (fotografija v preizkusnem načinu ne bere), rešitev po korakih, metode, graf, premica.
async function scan(p, label) {
  await tab(p, "scan");
  await expectVisible(p, '#view-scan [data-act="type"]', "skeniranje");
  await screen(p, `skeniraj-${label}`);
  await click(p, '#view-scan [data-act="type"]');
  await p.fill("#scan-input", "(x+1)/2 - (x-1)/3 = 1");
  await expectVisible(p, "#view-scan .scan-preview .katex", "predogled naloge");
  await click(p, '#view-scan [data-act="solve"]', { wait: 300 });
  await expectVisible(p, "#view-scan .scan-answer .scan-badge.ok", "preverjena rešitev");
  await click(p, '#view-scan [data-act="next"]');
  await click(p, '#view-scan [data-why="1"]');
  await expectVisible(p, "#view-scan .scan-why", "razlaga koraka");
  await click(p, '#view-scan [data-act="all"]');
  await screen(p, `skeniraj-linearna-${label}`);
  await click(p, '#view-scan [data-act="edit"]');
  await p.fill("#scan-input", "2x^2+3x-2=0");
  await click(p, '#view-scan [data-act="solve"]', { wait: 300 });
  await click(p, '#view-scan [data-method="1"]', { wait: 200 });
  await click(p, '#view-scan [data-act="all"]');
  await expectVisible(p, "#view-scan .scan-graph-host canvas", "graf");
  await screen(p, `skeniraj-kvadratna-${label}`);
  await click(p, '#view-scan [data-act="edit"]');
  await p.fill("#scan-input", "2x - 3 < 5x + 6");
  await click(p, '#view-scan [data-act="solve"]', { wait: 300 });
  await expectVisible(p, "#view-scan .scan-nl-svg", "številska premica");
  await click(p, '#view-scan [data-act="edit"]');
  await p.fill("#scan-input", "sqrt(x+3) = x - 3");
  await click(p, '#view-scan [data-act="solve"]', { wait: 600 });
  await expectVisible(p, "#view-scan .scan-ai-state", "naloga za AI (preizkusni način)");
  await click(p, '#view-scan [data-act="new"]', { wait: 200 });
  await expectVisible(p, "#view-scan .scan-hist .list-row", "zadnje naloge");
  await screen(p, `skeniraj-zgodovina-${label}`);
}

// Predmet v menijih zgoraj (public/profil/subject-switch.js): menjava pod klobukom (meni ostane odprt)
// in v meniju profila (meni se zapre); na koncu spet prvotni predmet.
async function subjectSwitch(p, lbl) {
  await tab(p, "path");
  const label = (pop) => p.locator(`${pop} .subj-sw-btn b`).innerText().then((x) => x.trim());
  await click(p, ".topbar .brand", { wait: 300 });
  await expectVisible(p, "#quick-pop .subj-sw-btn", "predmet pod klobukom");
  const first = await label("#quick-pop");
  await click(p, "#quick-pop .subj-sw-btn", { wait: 200 });
  await expectVisible(p, "#quick-pop .subj-sw-opt[aria-checked=false]", "seznam predmetov pod klobukom");
  await screen(p, `predmet-klobuk-${lbl}`);
  const other = p.locator("#quick-pop .subj-sw-opt[aria-checked=false]").first();
  const want = (await other.innerText()).trim();
  await other.click();
  await settle(p, 700);
  if (!(await p.locator("#quick-pop").isVisible())) throw new Error("po menjavi predmeta se meni pod klobukom zapre");
  if ((await label("#quick-pop")) !== want) throw new Error(`predmet pod klobukom: pričakoval »${want}«, vidim »${await label("#quick-pop")}«`);
  await expectVisible(p, "#quick-pop .qs-row", "naslednji korak v novem predmetu");
  await p.keyboard.press("Escape");
  await click(p, "#profile-btn", { wait: 300 });
  if ((await label("#profile-pop")) !== want) throw new Error("meni profila ne kaže novega predmeta");
  await click(p, "#profile-pop .subj-sw-btn", { wait: 200 });
  await screen(p, `predmet-profil-${lbl}`);
  await p.locator("#profile-pop .subj-sw-opt").filter({ has: p.getByText(first, { exact: true }) }).first().click();
  await settle(p, 700);
  if (await p.locator("#profile-pop").isVisible()) throw new Error("po menjavi predmeta se meni profila ne zapre");
  await click(p, "#profile-btn", { wait: 300 });
  if ((await label("#profile-pop")) !== first) throw new Error("predmet se ni vrnil na prvotnega");
  await p.keyboard.press("Escape");
}

async function profileMenu(p) {
  await click(p, "#profile-btn");
  await expectVisible(p, "#profile-pop .pm-item", "meni profila");
  await screen(p, "meni-profila");
  const others = p.locator("#profile-pop .pm-student[aria-checked=false]");
  if (await others.count()) {
    const name = (await others.first().locator("span[dir=auto]").innerText()).trim();
    await others.first().click();
    await settle(p, 500);
    const now = (await p.locator("#profile-btn .pm-name").innerText()).trim();
    if (now !== name) throw new Error(`menjava profila: pričakoval »${name}«, vidim »${now}«`);
  } else await p.keyboard.press("Escape");
}

async function league(p) {
  await tab(p, "league");
  await expectVisible(p, "#nick-change", "liga");
  // Vzdevek: izbira iz predlogov.
  await click(p, "#nick-change", { wait: 300 });
  const nick = (await visible(p, "#nick-picker [data-nick]").innerText()).trim();
  await click(p, "#nick-picker [data-nick]", { wait: 400 });
  const now = (await p.locator("#league-content .nick b").innerText()).trim();
  if (now !== nick) throw new Error(`vzdevek se ni zamenjal (${now} namesto ${nick})`);
  // Skupina prijateljev: nastane, se pokaže s kodo, zapustimo jo.
  await p.fill("#friends-name", "Šahisti");
  await click(p, '#friends-form button[type="submit"]', { wait: 400 });
  await expectVisible(p, "#league-content .code-chip", "skupina prijateljev");
  await screen(p, "liga-skupina");
  await click(p, "#league-content [data-leave]", { wait: 400 });
  if (await p.locator("#league-content .code-chip").count()) throw new Error("skupine ni bilo mogoče zapustiti");
}

async function flashcards(p) {
  await tab(p, "path");
  await click(p, '#modebar [data-mode="cards"]', { wait: 400 });
  await expectVisible(p, "#fc-add", "kartice");
  await p.fill('#fc-add textarea[name="front"]', "Koliko je 7 · 8?");
  await p.fill('#fc-add textarea[name="back"]', "56");
  await click(p, "#fc-add button.primary", { wait: 400 });
  await expectVisible(p, ".fc-list li", "nova kartica na seznamu");
  if (await p.locator(".fc-list .fc-a").first().isVisible()) throw new Error("odgovor na seznamu kartic je viden pred tapom");
  await screen(p, "kartice");
  // vaja: kartica se obrne, ocena šele po obratu, med vajo ni seznama
  await click(p, "#view-cards [data-start]", { wait: 300 });
  await expectVisible(p, "#view-cards .fc-flip", "kartica za vajo");
  if (await p.locator("#view-cards .fc-list").count()) throw new Error("med vajo je viden seznam kartic");
  if (await p.locator("#view-cards .fc-face-back").isVisible()) throw new Error("odgovor viden pred obratom");
  await click(p, "#view-cards .fc-flip", { wait: 700 });
  await expectVisible(p, "#view-cards .fc-face-back", "hrbet kartice po obratu");
  await screen(p, "kartice-obrnjena");
  // na vrsti je lahko več kartic (tudi vzorčne): oceni vse do konca vaje
  for (let i = 0; i < 20 && !(await p.locator("#view-cards .fc-done").count()); i++) {
    if (!(await p.locator("#view-cards .fc-flip.flipped").count())) await click(p, "#view-cards .fc-flip", { wait: 650 });
    await click(p, '#view-cards .fc-grade [data-act="know"]', { wait: 400 });
  }
  await expectVisible(p, "#view-cards .fc-done", "konec vaje");
  await click(p, "#view-cards [data-back]", { wait: 400 });
  await click(p, ".fc-back");
}

async function feedback(p, label) {
  // Zavihek je na računalniku pod »Jaz«: šteje atribut hidden, ne vidnost.
  const on = await p.locator("#feedback-tab").evaluate((t) => !t.hidden);
  const meTop = await p.locator('.topbar .tab[data-view="me"]').isVisible();
  if (!(on && meTop) && !(await p.locator("#tabbar").evaluate((b) => getComputedStyle(b).display !== "none"))) return;
  await tab(p, "feedback");
  await settle(p, 300);
  if ((await currentView(p)) !== "view-feedback") throw new Error("Mnenje se ni odprlo");
  await screen(p, `mnenje-${label}`);
}

return {
  closeTour, onboard, intro, practiceTopic, textbook, chat, calculator, oknaVsi, okna, razdelilnik, competition, contest, examsView, games, lab,
  views, odpriSkupino, settingsChange, nastavitveTelefon, schedule, scan, subjectSwitch, profileMenu, league, flashcards, feedback,
};
};
