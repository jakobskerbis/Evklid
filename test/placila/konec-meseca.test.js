// Računanje po mesecih na koncu meseca (nočni preizkus z navideznimi datumi #1576): AUDIT-256 (mesec nazaj/naprej brez
// prelivanja dneva pri odstopu in podaljšanju).
import test from "node:test";
import assert from "node:assert/strict";
import { firstRenewalAfter } from "../../server/accounts/billing.js";
import { dodajMeseceUtc } from "../../server/accounts/meseci.js";

test("AUDIT-256: podaljšanje po mesecih brez prelivanja dneva (31. 1. → 28. 2. → 31. 3.; 29. 2. → 28. 2. naslednje leto)", () => {
  const iso = (t) => new Date(t).toISOString();
  assert.equal(iso(dodajMeseceUtc(Date.parse("2027-01-31T10:00:00Z"), 1)), "2027-02-28T10:00:00.000Z");
  assert.equal(iso(dodajMeseceUtc(Date.parse("2027-03-31T10:00:00Z"), -1)), "2027-02-28T10:00:00.000Z");
  assert.equal(iso(dodajMeseceUtc(Date.parse("2028-02-29T10:00:00Z"), 12)), "2029-02-28T10:00:00.000Z");
  assert.ok(Number.isNaN(dodajMeseceUtc("ni datum", 1)));
  const jan31 = "2027-01-31T10:00:00.000Z";
  assert.equal(firstRenewalAfter(jan31, "month", Date.parse("2027-02-01T00:00:00Z")), "2027-02-28T10:00:00.000Z", "na b9d38d1f: 3. 3.");
  assert.equal(firstRenewalAfter(jan31, "month", Date.parse("2027-03-01T00:00:00Z")), "2027-03-31T10:00:00.000Z", "sidro 31. ostane");
  assert.equal(firstRenewalAfter("2028-02-29T00:00:00.000Z", "year", Date.parse("2028-03-01T00:00:00Z")), "2029-02-28T00:00:00.000Z");
});
