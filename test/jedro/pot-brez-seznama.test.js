// AUDIT-319: seznam učnih poti (/api/paths) pride prijavljenemu učencu v začetnih podatkih strani, zato ga po osvežitvi
// brez povezave ni; Učna pot se vseeno izriše (prej je ostala prazna).
import test from "node:test";
import assert from "node:assert/strict";
import { chromium, opts, streznik, racunZame, stran, MATURANT } from "../pomocniki/maturant-splet-pomoc.js";

test.after(() => chromium?.close());

const FAKS = { educational_track: "UNIVERZA", study_program: "UL-FMF-MAT", curriculum_level: "1. letnik", subject: "MAT", tour_version: 99, first_task: 1 };
for (const [kdo, nastavitve] of [["srednješolec", MATURANT], ["študent", FAKS]])
  test(`AUDIT-319: Učna pot se izriše tudi, ko seznama poti in programov ni mogoče naložiti (${kdo})`, opts, async () => {
    const prej = process.env.EVKLID_ZACETNI_PODATKI;
    process.env.EVKLID_ZACETNI_PODATKI = "0";
    const srv = streznik();
    const { ctx, p } = await stran(srv.base, await racunZame(srv, "pot@test.si", nastavitve));
    let klicev = 0;
    try {
      await p.route(/\/api\/(paths\?|programs$)/, (r) => (klicev++, r.fulfill({ status: 500, json: { error: "Napaka na strežniku." } })));
      await p.goto(srv.base + "/");
      await p.waitForSelector("#path-content .node", { state: "attached", timeout: 30000 });
      assert.ok(klicev > 0);
      assert.match(await p.textContent("body"), /Napaka na strežniku\./, "napaka strežnika ni skrita");
      if (kdo === "študent") assert.notEqual((await p.textContent("#path-select")).trim(), "", "trenutni predmet ostane v izbirniku");
      else assert.notEqual((await p.textContent("#path-level")).trim(), "", "ime poti ostane");
    } finally {
      if (prej === undefined) delete process.env.EVKLID_ZACETNI_PODATKI;
      else process.env.EVKLID_ZACETNI_PODATKI = prej;
      await ctx.close();
      srv.close();
    }
  });
