// AUDIT-366: na skici prenosnih funkcij odziv nikoli ne prebije ovojnice in se je dotakne (faktor √(1 + (σ/ω)²)).
import test from "node:test";
import assert from "node:assert/strict";
import { delez, ovojnica } from "../../public/skice-lekcij/poli-in-odziv/skica.js";

test("AUDIT-366: odziv je za vse lege polov med ovojnicama in se jih dotika", () => {
  for (let re = -60; re <= 20; re += 2)
    for (let im = 2; im <= 80; im += 2) {
      let naj = 0;
      for (let i = 0; i <= 400; i++) {
        const t = (2 * Math.PI * i) / (400 * im); // cel nihaj
        const o = ovojnica(re, im, t);
        if (o < 1e-6) break; // pri 1 − 10⁻¹⁶ ostane samo zaokrožitev
        naj = Math.max(naj, Math.abs(delez(re, im, t) - 1) / o);
      }
      assert.ok(naj <= 1 + 1e-9, `pola ${re} ± ${im}j: ${naj}`);
      const dotik = Math.atan2(-re, im) / im + (re > 0 ? Math.PI / im : 0);
      if (ovojnica(re, im, dotik) > 1e-6) assert.ok(Math.abs(Math.abs(delez(re, im, dotik) - 1) / ovojnica(re, im, dotik) - 1) < 1e-6, `dotik pri ${re} ± ${im}j`);
    }
  // Primer iz prijave: −20 ± 10j, t = 0,05 s, končna vrednost 5 mm; odziv 1,62 mm, spodnja ovojnica 0,89 mm.
  assert.ok(Math.abs(5 * delez(-20, 10, 0.05) - 1.62) < 0.005);
  assert.ok(Math.abs(5 * (1 - ovojnica(-20, 10, 0.05)) - 0.89) < 0.005);
});
