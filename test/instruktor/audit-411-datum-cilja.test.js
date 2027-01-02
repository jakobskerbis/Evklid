// AUDIT-411: dnevi do cilja v pozivu inštruktorja štejejo po slovenskem dnevu (kot urnik), tudi kadar strežnik teče v UTC.
import test from "node:test";
import assert from "node:assert/strict";
import { buildSystemPrompt } from "../../server/instruktor/prompt.js";
import { normalizeSettings } from "../../server/accounts/settings.js";

const TZ = process.env.TZ;
test.after(() => (TZ === undefined ? delete process.env.TZ : (process.env.TZ = TZ)));

for (const tz of ["UTC", "Europe/Ljubljana", "America/New_York"])
  test(`AUDIT-411: cilj v pozivu ob slovenski polnoči, strežnik v ${tz}`, (t) => {
    process.env.TZ = tz;
    const cilj = (trenutek, datum) => {
      t.mock.timers.enable({ apis: ["Date"], now: Date.parse(trenutek) });
      const p = buildSystemPrompt({ settings: normalizeSettings({ educational_track: "SREDNJA_SOLA", curriculum_level: "1. letnik", goal: "test", goal_date: datum }) });
      t.mock.timers.reset();
      return /cilj učenca: test v šoli \(([^)]*)\)/.exec(p)?.[1];
    };
    assert.equal(cilj("2026-12-31T22:59:59Z", "2027-01-01"), "1. 1. 2027, še 1 dni");
    assert.equal(cilj("2026-12-31T23:00:00Z", "2027-01-01"), "1. 1. 2027, še 0 dni");
    assert.equal(cilj("2027-01-01T22:59:59Z", "2027-01-01"), "1. 1. 2027, še 0 dni");
    assert.equal(cilj("2027-01-01T23:00:00Z", "2027-01-01"), "1. 1. 2027, že mimo");
    // Poleti je razlika dve uri.
    assert.equal(cilj("2026-07-01T21:59:59Z", "2026-07-02"), "2. 7. 2026, še 1 dni");
    assert.equal(cilj("2026-07-01T22:00:00Z", "2026-07-02"), "2. 7. 2026, še 0 dni");
  });
