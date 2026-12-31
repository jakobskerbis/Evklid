// Stran za starše (starsi.html); ločena datoteka zaradi politike CSP (brez vrinjenih skript).
// Ime otroka iz povezave (?ime=Miha) in cene v lokalni valuti s strežnika.
// Prihranek letnega paketa glede na 12 mesečnih plačil, za pare [mesečno, letno] v najmanjši enoti valute.
// Razpon od najmanjšega do največjega, oba navzdol na cel odstotek (nikoli preveč); brez prihranka prazen niz.
// Zunaj samodejne funkcije, da ga test/placila/starsi-prihranek.test.js lahko preizkusi.
// Angleška stran (server/jedro/strani-en.js) ima <html lang="en">.
var EN = typeof document !== "undefined" && document.documentElement.lang === "en";
function prihranekStarsi(pairs) {
  var lo = Infinity, hi = 0;
  pairs.forEach(function (mp) {
    var m = mp[0], y = mp[1];
    if (m > 0 && y > 0) { var p = Math.floor((1 - y / (12 * m)) * 100); lo = Math.min(lo, p); hi = Math.max(hi, p); }
  });
  if (EN) return lo > 0 && isFinite(lo) ? " (save " + (hi > lo ? lo + "–" + hi : lo) + "%)" : "";
  return lo > 0 && isFinite(lo) ? " (prihranite " + (hi > lo ? "od " + lo + " do " + hi : lo) + "\u00a0%)" : "";
}

(function () {
  var q = new URLSearchParams(location.search);
  var ime = (q.get("ime") || "").trim().slice(0, 40);
  var href = "/?starsi=1" + (ime ? "&ime=" + encodeURIComponent(ime) : "");
  document.getElementById("cta").href = href;
  document.getElementById("cta2").href = href;
  // Obvestilo »Vaš otrok bi rad uporabljal Evklid« samo, če je starš prišel po povezavi, ki mu jo je poslal otrok
  // (account.js, e-pošta: ?prosnja=1), ne s klikom na »Za starše« (j 2026-11-15).
  if (q.has("prosnja") || ime) document.getElementById("ask").hidden = false;
  if (ime) {
    document.getElementById("ask").textContent = EN
      ? ime + " would like to use Evklid. In Slovenia, children under 15 cannot consent to the processing of personal data themselves, so your consent is needed. This page has everything you need to decide."
      : ime + " bi rad(a) uporabljal(a) Evklid. Otroci, mlajši od 15 let, v Sloveniji ne morejo sami privoliti v obdelavo osebnih podatkov, zato je potrebno vaše soglasje. Na tej strani je vse, kar potrebujete za odločitev.";
  }
  // Aplikacija iz trgovine: strežnik razdelka s cenami ne pošlje (server/mobile/trgovina.js storeAppPages).
  if (!document.getElementById("prices")) return;
  var region = ((navigator.language || "").split("-")[1] || "").toUpperCase();
  fetch("/api/account/prices" + (region ? "?country=" + region : ""))
    .then(function (r) { return import("/odgovor.js").then(function (m) { return m.jsonAliNic(r); }); })
    .then(function (d) {
      if (!d) return;
      var zero = ["VND", "XOF", "XAF", "UGX", "RWF", "JPY", "KRW", "GNF", "MGA"].indexOf(d.currency) >= 0;
      var fmt = function (minor) {
        var v = zero ? minor : minor / 100;
        var whole = Number.isInteger(v);
        return v.toLocaleString(d.currency === "EUR" ? (EN ? "en-GB" : "sl-SI") : undefined, { style: "currency", currency: d.currency, minimumFractionDigits: whole ? 0 : 2, maximumFractionDigits: whole ? 0 : 2 });
      };
      var p = function (seats, interval) {
        var x = d.plans.find(function (pl) { return pl.seats === seats && pl.interval === interval; });
        return x ? fmt(x.amount) : "";
      };
      document.getElementById("trial").textContent = d.trial_days + (EN ? " days" : " dni");
      document.getElementById("free").textContent = d.free_daily_questions;
      // Cene po stopnjah (j 2026-11-01): v evrih ima vsak paket stopnjo, regijske cene so ene za vse stopnje.
      var lv = function (level, family, interval) {
        var x = d.plans.find(function (pl) { return pl.level === level && !!pl.family === family && pl.interval === interval; });
        return x ? fmt(x.amount) : "";
      };
      if (d.plans.some(function (pl) { return pl.level; })) {
        document.getElementById("plan-month").innerHTML = EN
          ? "Monthly subscription: <b>" + lv("OS", false, "month") + "</b> in primary school, <b>" + lv("SS", false, "month") + "</b> in secondary school, <b>" + lv("FAKS", false, "month") + "</b> at university. Family (2–4 profiles): <b>" + lv("SS", true, "month") + "</b>, with a student <b>" + lv("FAKS", true, "month") + "</b>."
          : "Naročnina na mesec: <b>" + lv("OS", false, "month") + "</b> v osnovni šoli, <b>" + lv("SS", false, "month") + "</b> v srednji šoli, <b>" + lv("FAKS", false, "month") + "</b> na fakulteti. Družina (2–4 profili): <b>" + lv("SS", true, "month") + "</b>, s študentom <b>" + lv("FAKS", true, "month") + "</b>.";
        // Letni paket prvi (j 2026-11-04), s prihrankom glede na 12 mesečnih plačil. Prihranek se med paketi razlikuje
        // (OŠ 17,4 %, Družina s študentom 19,9 %, SŠ od 25. 11. 23,2 %), zato razpon od najmanjšega do največjega,
        // oba navzdol na cel odstotek (nikoli preveč), kot pay.save v account.js.
        var amt = function (level, family, interval) { var x = d.plans.find(function (pl) { return pl.level === level && !!pl.family === family && pl.interval === interval; }); return x ? x.amount : 0; };
        var save = prihranekStarsi([["OS", false], ["SS", false], ["FAKS", false], ["SS", true], ["FAKS", true]].map(function (k) {
          return [amt(k[0], k[1], "month"), amt(k[0], k[1], "year")];
        }));
        document.getElementById("plan-year").innerHTML = EN
          ? "For a whole year" + save + ": <b>" + lv("OS", false, "year") + "</b> (primary school), <b>" + lv("SS", false, "year") + "</b> (secondary school), <b>" + lv("FAKS", false, "year") + "</b> (university). Family <b>" + lv("SS", true, "year") + "</b>, with a student <b>" + lv("FAKS", true, "year") + "</b>."
          : "Za celo leto" + save + ": <b>" + lv("OS", false, "year") + "</b> (osnovna šola), <b>" + lv("SS", false, "year") + "</b> (srednja šola), <b>" + lv("FAKS", false, "year") + "</b> (fakulteta). Družina <b>" + lv("SS", true, "year") + "</b>, s študentom <b>" + lv("FAKS", true, "year") + "</b>.";
        return;
      }
      document.getElementById("plan-month").innerHTML = EN ? "Subscription: <b>" + p(1, "month") + "</b> a month for one child or <b>" + p(2, "month") + "</b> for two." : "Naročnina: <b>" + p(1, "month") + "</b> na mesec za enega otroka ali <b>" + p(2, "month") + "</b> za dva.";
      document.getElementById("plan-year").innerHTML = EN ? "For a whole school year: <b>" + p(1, "year") + "</b> for one child or <b>" + p(2, "year") + "</b> for two." : "Za celo šolsko leto: <b>" + p(1, "year") + "</b> za enega otroka ali <b>" + p(2, "year") + "</b> za dva.";
    })
    .catch(function () {});
})();
