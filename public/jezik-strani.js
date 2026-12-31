// Javne strani (Za starše, Za šole, Garancija, Pogoji, Zasebnost) v jeziku, izbranem v aplikaciji:
// strežnik jih pošlje po jeziku brskalnika ali ?l= (server/jedro/strani-en.js), tu odloči shranjena izbira (public/i18n.js).
// Izbira na strani (?l=sl, ?l=en) velja, zato zanke ni.
(function () {
  try {
    if (/[?&](?:l|lang)=/.test(location.search)) return;
    var izbran = localStorage.getItem("evklid.lang");
    if (!izbran || !/^(?:sl|en)(?:-|$)/i.test(izbran)) return;
    var jezik = /^en/i.test(izbran) ? "en" : "sl";
    if (jezik === document.documentElement.lang.slice(0, 2)) return;
    var poizvedba = new URLSearchParams(location.search);
    poizvedba.set("l", jezik);
    location.replace("?" + poizvedba + location.hash); // samo poizvedba: vedno ista stran
  } catch {}
})();
