// AUDIT-319: seznam učnih poti (/api/paths) pride prijavljenemu učencu v začetnih podatkih strani, zato ga po osvežitvi
// brez povezave ni; Učna pot se vseeno izriše (prej je ostala prazna).
import test from "node:test";
import assert from "node:assert/strict";
import { chromium, opts, streznik, racunZame, stran } from "../pomocniki/maturant-splet-pomoc.js";

test.after(() => chromium?.close());

test("AUDIT-319: Učna pot se izriše tudi, ko seznama poti ni mogoče naložiti", opts, async () => {
  const prej = process.env.EVKLID_ZACETNI_PODATKI;
  process.env.EVKLID_ZACETNI_PODATKI = "0";
  const srv = streznik();
  const { ctx, p } = await stran(srv.base, await racunZame(srv, "pot@test.si"));
  let klicev = 0;
  try {
    await p.route(/\/api\/paths\?/, (r) => (klicev++, r.fulfill({ status: 503, json: { error: "Ni povezave z internetom." } })));
    await p.goto(srv.base + "/");
    await p.waitForSelector("#xp-card [data-danes-topic]", { state: "attached", timeout: 30000 });
    await p.waitForSelector("#path-content .node", { state: "attached", timeout: 30000 });
    assert.ok(klicev > 0);
    assert.notEqual((await p.textContent("#path-level")).trim(), "", "ime poti ostane");
    assert.deepEqual(p.napake, []);
  } finally {
    if (prej === undefined) delete process.env.EVKLID_ZACETNI_PODATKI;
    else process.env.EVKLID_ZACETNI_PODATKI = prej;
    await ctx.close();
    srv.close();
  }
});
