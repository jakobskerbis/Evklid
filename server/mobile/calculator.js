// Stran /kalkulator: kalkulator spletne aplikacije (znanstveni, grafični, orodja, PSE) brez prijave,
// za WebView v mobilni aplikaciji (mobile/src/app/calculator.tsx). ?mode=sci|graph|tools|pse, ?lang=xx,
// ?theme=dark|light, ?subject=KEM. Skripte so lastne datoteke (public/kalkulator*.js), zato velja ista CSP
// kot za ostale strani (script-src 'self'). Shranjeni grafi potrebujejo prijavo, zato jih stran ne kaže.
// Kratka pot gre naprej kot /kalkulator.html (s poizvedbo): ista pot skozi strežnik kot dolga, zato ima tudi glavo
// X-Evklid-App, po kateri service worker ve, katero različico je dobil (AUDIT-235; mountMobile je pred tem vmesnikom).
export function mountCalculator(app) {
  app.get("/kalkulator", (req, res, next) => {
    const q = req.url.indexOf("?");
    // /kalkulator/ (ročno vpisan ali tuj naslov): relativne poti skript bi kazale v /kalkulator/…, zato preusmeritev (AUDIT-301)
    if (req.path.endsWith("/")) return res.redirect(301, `/kalkulator${q < 0 ? "" : req.url.slice(q)}`);
    req.url = `/kalkulator.html${q < 0 ? "" : req.url.slice(q)}`;
    next();
  });
}
