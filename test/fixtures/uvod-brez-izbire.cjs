// node --require: v vsaki strani Playwrighta skrije izbire šole v uvodu, zato profil ne more nastati (AUDIT-431,
// test/skripte/audit-431-predpogoj-profila.test.js). Slog prek adoptedStyleSheets, ker ga CSP strani ne ustavi.
const { chromium } = require("playwright");
const launch = chromium.launch.bind(chromium);
chromium.launch = async (...a) => {
  const b = await launch(...a);
  const newContext = b.newContext.bind(b);
  b.newContext = async (...c) => {
    const ctx = await newContext(...c);
    await ctx.addInitScript(() => {
      const s = new CSSStyleSheet();
      s.replaceSync("#onboard-form .lp-opt { visibility: hidden !important; }");
      document.adoptedStyleSheets = [...document.adoptedStyleSheets, s];
    });
    return ctx;
  };
  return b;
};
