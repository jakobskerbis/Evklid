// Zvezek, del urejevalnika (iz zvezek.js odpriZvezek): dejanja na izboru z lasom (preberi, izračunaj, graf, tabela,
// preveri korak, namig, skica, vprašaj) in urejanje živega predmeta. Stanje urejevalnika pride prek ur (getterji v zvezek.js).
import { currentLang } from "../i18n.js";
import { uiChain, LIVE_UI_LANGUAGES } from "../i18n/languages.js";
import { zmoreIzbor, MAX_PREDMETOV, preberi, slikaIzbora, spremenljivkeNa, visinaPisave, noviId, celiceIzTex, imaUlomek, najdaljsiDel, mereCelic, sirinaCelic, pravaBarvaTiska, tabelaVrednosti, mereTabeleNaStrani, MAX_VRSTIC_IZPELJAVE, zahtevajNamig, lastnostiGrafa, zahtevajSkico, zahtevajCrkovanje, MAX_BESED_CRKOVANJA } from "./evklid.js";
import { besedeRokopisa } from "./zravnaj.js";
import { grafNaKaro, mestoGrafa, visinaVrstice, rezultatNaCrto, mestoRezultata, okvirIzbora, vrsticeIzbora } from "./laso.js";
import { vrstaPapirja, KARO, CRTE } from "./oblike.js";

export function ustvariIzbor(ur) {
  // Laso → »Izračunaj« ali »Nariši graf«: slika izbora gre na branje, plošča pokaže popravljiv prepis; potrjen prepis
  // postane živ predmet ob zapisu (rezultat desno ali pod njim, graf pod njim).
  async function izberi(namen) {
    const iz = ur.pogon.izbor;
    ur.pogon.pocistiIzbor();
    if (!namen || !iz || !ur.plosca) return;
    const stran = ur.strani[iz.i]; // med branjem se lahko strani premaknejo (nova stran, spor): predmet gre na to stran
    if (!zmoreIzbor(iz.poteze).length) return;
    if ((namen === "vprasaj" || namen === "namig" || namen === "latex" || namen === "crkovanje") && ur.polaTece()) return ur.D.toast(ur.t("zv.exam.noHelp")); // kot na izpitu
    if (namen === "vprasaj") return vprasaj(iz, stran); // na stran ne doda ničesar: meja predmetov ne velja
    if (namen === "crkovanje") return preveriCrkovanje(iz, stran); // oznake niso predmeti strani
    if (namen !== "latex" && stran.predmeti.length >= MAX_PREDMETOV) return ur.D.toast(ur.t("zv.err.predmeti")); // kopiranje ne doda predmeta
    const sid = ur.D.getStudent()?.id;
    if (!sid) return;
    const beri = (image) =>
      preberi(sid, image, { comma: ur.comma }).then(
        (r) => (currentLang() === "sl" || r.text ? r : { ...r, message: ur.t("zv.readFail") }),
        (e) => {
          throw new Error(e?.mreza ? ur.t("off.noConnection") : currentLang() === "sl" && e?.message ? e.message : ur.t("zv.readFail"));
        },
      );
    if (namen === "korak") return preveriKorak(iz, stran, beri);
    if (namen === "namig") return dajNamig(iz, stran, sid);
    const image = slikaIzbora(iz.poteze);
    if (!image) return;
    const berem = beri(image);
    // spremenljivke na mestu, kamor pride zapis (desno od izbora, v njegovi vrstici)
    const vars = await spremenljivkeNa(stran.predmeti, { x: iz.okvir.x1 + 12, y: (iz.okvir.y0 + iz.okvir.y1) / 2, v: visinaPisave(iz.okvir.h) }).catch(() => ({}));
    // pretvori v tiskano (funkcija 31) le, ko je na strani še prostor za predmet
    const { dejanje, vnos, rad, izracun } = await ur.plosca.odpri({ namen, berem, vars, rezultat: ur.nacinRezultata, tisk: stran.predmeti.length < MAX_PREDMETOV });
    const i = ur.strani.indexOf(stran);
    if (!dejanje || !vnos || i < 0) return;
    // med branjem se je stran lahko napolnila (Kopiraj zapis pa predmeta nikoli ne doda)
    if (stran.predmeti.length >= MAX_PREDMETOV) return ur.D.toast(ur.t("zv.err.predmeti"));
    const ok = iz.okvir;
    const st = ur.stolpecStrani(ok, stran); // del strani (naloge | stranski računi), v katerem ostane Evklidov zapis
    const osnova = { id: noviId(), vnos, c: ur.comma ? 1 : 0, ...(rad ? { k: 1 } : {}) };
    if (dejanje === "tisk") return natisniZapis(iz, i, osnova);
    if (dejanje === "racun" && ur.nacinRezultata === "izklop") return;
    if (dejanje === "skica") return preveriSkico(iz, stran, sid, { vnos, rad, vars });
    if (dejanje === "tabela") {
      const tab = await novaTabela(ok, stran, st, { vnos, rad, vars });
      if (tab) ur.pogon.dodajPredmet(i, { vrsta: "tabela", ...osnova, ...tab });
      else ur.D.toast(ur.t("zv.table.none"));
    } else if (dejanje === "graf") {
      // graf ostane v delu strani, kjer je zapis; v ožjem stolpcu (stranski računi) je manjši, na celih kvadratkih
      const { w, h } = ur.velikostGrafa(st);
      const m = grafNaKaro(mestoGrafa(ok, { w, h, W: st.x1, H: st.H, x0: st.x0, Y0: st.y0 }), stran.predloga, { W: st.x1, H: st.H, x0: st.x0, Y0: st.y0 });
      // parametri grafa (y = a·x²): drsnik na grafu, začetna vrednost iz predogleda
      ur.pogon.dodajPredmet(i, { vrsta: "graf", ...osnova, ...m, ...(izracun?.parametri ? { par: izracun.parametri } : {}) });
    } else {
      // velikost po višini ene vrstice učenčevega zapisa (sistem v dveh vrsticah ne da dvojne velikosti)
      const hv = visinaVrstice(iz.poteze) || ok.h;
      const v0 = visinaPisave(hv);
      let v = v0;
      const prostor = st.x1 - st.x0 - 24;
      // karo: vsak znak v svoj kvadratek (evklid.js celiceIzTex), širina je natančna. Visok n kvadratkov kot
      // učenčeva vrstica: znaki enako visoki kot učenčevi (vrstica do 1,25 kvadratka en, do 2,1 dva, sicer trije;
      // števke so pri n = 1, 2, 3 visoke ≈ 0,85, 1,3, 2,2 kvadratka). Dolg rezultat se prelomi v vrstice stolpca
      // (izrisiRacun); manjši je le, ko že en del (x₁ = …) ne gre v stolpec.
      const celice = vrstaPapirja(stran.predloga) === "karo" && izracun?.rez ? celiceIzTex(izracun.rez) : null;
      let sirina = 0;
      if (celice) {
        let n = hv < 1.25 * KARO ? 1 : hv < 2.1 * KARO ? 2 : 3;
        // ulomek pri treh kvadratkih bi bil čez šest; pri dveh je v eni vrstici (mereCelic pol), kot pišemo
        if (n === 3 && imaUlomek(celice)) n = 2;
        const del = (n) => najdaljsiDel(celice, mereCelic(n).ozko) * mereCelic(n).cw;
        while (n > 1 && del(n) > prostor) n--;
        if (del(n) <= prostor) {
          v = n * 0.8 * KARO;
          const cela = sirinaCelic(celice, mereCelic(n).ozko) * mereCelic(n).cw;
          // desno od zapisa, ko gre tja vsaj najdaljši del (preostanek se prelomi v vrstice pod njim)
          // na celih kvadratkih in en kvadratek manj, da rezultatNaCrto ne zamakne rezultata v zapis
          const desno = Math.floor((st.x1 - 24 - ok.x1) / KARO) * KARO - KARO;
          sirina = cela <= desno ? cela : del(n) <= desno ? desno : Math.min(prostor, cela);
        }
      }
      if (!sirina) {
        // v vrstici predloge kot učenčev zapis (karo: cele kvadratke, črte: na črti); velikost pisave določi predloga
        const fs = rezultatNaCrto({ x: 0, y: 0, v }, stran.predloga).v;
        // širina rezultata pred izrisom ni znana: ocena iz zapisa rezultata (pozneje se ne premakne, da ne skače);
        // pisava roke je 1,32-krat večja (zvezek.css): ≈ 0,66 velikosti na znak
        const znakov = String(izracun?.rez || vnos).replace(/\\[a-z]+|[{}^_]/gi, "").length;
        sirina = Math.min(prostor, fs * 0.66 * Math.max(3, znakov));
      }
      const m = mestoRezultata(ok, sirina, { W: st.x1, H: st.H, x0: st.x0, Y0: st.y0, vrstica: hv });
      // črta kara iz učenčevega zapisa (v0); nižji kvadratki za dolg rezultat spremenijo le velikost
      const r = rezultatNaCrto({ x: m.x, y: m.y, v: v0 }, stran.predloga, { sirina, W: st.x1, H: st.H, x0: st.x0, Y0: st.y0 });
      const fs = rezultatNaCrto({ x: 0, y: 0, v }, stran.predloga).v;
      if (fs !== r.v) Object.assign(r, { y: r.y + 0.32 * (r.v - fs), v: fs });
      ur.pogon.dodajPredmet(i, { vrsta: "racun", ...osnova, ...r, ...(ur.nacinRezultata === "predlagaj" ? { sk: 1 } : {}) });
    }
    ur.orodja.nastaviOrodje("pero");
  }
  // Pretvori (funkcija 31): rokopis (poteze peresa izbora) zamenja natisnjen zapis na istem mestu, v barvi črnila, ki
  // ga ima največ potez, velik kot vrstica rokopisa. Več vrstic (prepis »a; b«, toliko delov kot vrstic rokopisa) ostane
  // v več vrsticah, vsaka na svojem mestu (ne kot sistem v zavitem oklepaju). Razveljavi vrne rokopis.
  // Poteze, ki jih med branjem ni več ali so spremenjene (premik, barva, radirka, druga naprava), ostanejo: če ni
  // nobene, se ne zgodi nič (zapis bi bil čez spremenjen rokopis).
  let tiskPovedano = false;
  function natisniZapis(iz, i, osnova) {
    const st = ur.strani[i];
    const peresa = iz.poteze.filter((s) => s.o === "pero" && st?.poteze.includes(s));
    if (!peresa.length) return void ur.D.toast(ur.t("zv.typeset.changed"));
    if (st.predmeti.length >= MAX_PREDMETOV) return void ur.D.toast(ur.t("zv.err.predmeti"));
    const stetje = new Map();
    for (const s of peresa) stetje.set(s.b, (stetje.get(s.b) || 0) + 1);
    const b = [...stetje].sort((a, c) => c[1] - a[1]).map(([b]) => b).find(pravaBarvaTiska) || "modra";
    const z1 = (v) => Math.round(v * 10) / 10;
    // velikost: ena vrstica rokopisa (visinaVrstice); ulomek z razmikom okoli črte vsaj pol višine vrstice
    const zapis = (poteze, vnos, id) => {
      const ok = okvirIzbora(poteze);
      const v = Math.round(Math.max(14, Math.min(120, Math.max((visinaVrstice(poteze) || ok.h) * 0.9, ok.h / 2))));
      return { vrsta: "tisk", ...osnova, id, vnos, x: z1(ok.x0), y: z1((ok.y0 + ok.y1) / 2), v, b };
    };
    const deli = osnova.vnos.split(";").map((d) => d.trim()).filter(Boolean);
    const vrstice = deli.length > 1 ? vrsticeIzbora(peresa) : [];
    const ps = deli.length > 1 && vrstice.length === deli.length && st.predmeti.length + deli.length <= MAX_PREDMETOV ? deli.map((d, k) => zapis(vrstice[k], d, k ? noviId() : osnova.id)) : [zapis(peresa, osnova.vnos, osnova.id)];
    ur.pogon.zamenjajPotezeSPredmetom(i, peresa, ps);
    ur.steviloPotez();
    ur.orodja.nastaviOrodje("pero");
    // fokus na pero (plošča in okence izbora sta zaprta, pero je spet izbrano); sporočilo enkrat (prvič obvestilo, sicer le bralnik zaslona)
    ur.koren.querySelector('[data-orodje="pero"]')?.focus({ preventScroll: true });
    if (!tiskPovedano) (tiskPovedano = true), ur.D.toast(ur.t("zv.typeset.done"));
    else if (ur.zivoEl) ur.zivoEl.textContent = ur.t("zv.typeset.done");
  }
  // Tabela vrednosti (ideja 8, j 3. 12. 2026): pod zapisom, na kvadratkih, v delu strani zapisa; x iz okna, ki bi ga
  // izbral graf (lepi koraki okoli ničel in temena), y izračuna kalkulator. Vrne { x, y, w, h, xs, s0 } ali null.
  async function novaTabela(ok, stran, st, { vnos, rad, vars, c = ur.comma ? 1 : 0 }) {
    const vr = await tabelaVrednosti(vnos, { comma: c !== 0, rad, vars }).catch(() => null);
    if (!vr) return null;
    const m = await mereTabeleNaStrani(vr, { predloga: stran.predloga, sirina: st.x1 - st.x0 - 24, c });
    const mesto = grafNaKaro(mestoGrafa(ok, { w: m.w, h: m.h, W: st.x1, H: st.H, x0: st.x0, Y0: st.y0 }), stran.predloga, { W: st.x1, H: st.H, x0: st.x0, Y0: st.y0 });
    return { ...mesto, xs: m.xs, s0: m.s0 };
  }
  // »Preveri korak« (ideja 1) in »Preveri izpeljavo« (ideja 2): izbor sta dve ali več vrstic; vse se preberejo, učenec
  // jih lahko popravi, Evklid zapiše kljukico ali križec desno od vsake vrstice, ki je zanesljivo presojen korak iz
  // prejšnje (evklid.js presodiKorak; brez sodbe ostane vrstica brez oznake).
  async function preveriKorak(iz, stran, beri) {
    const vrstice = vrsticeIzbora(iz.poteze.filter((s) => s.o === "pero"));
    if (vrstice.length < 2) return ur.D.toast(ur.t("zv.step.twoLines"));
    if (vrstice.length > MAX_VRSTIC_IZPELJAVE) return ur.D.toast(ur.t("zv.step.tooMany"));
    const slike = vrstice.map((v) => slikaIzbora(v));
    if (slike.some((s) => !s)) return;
    const { dejanje, vrstice: besedila, rad, sodbe } = await ur.plosca.odpriKorak({ berem: slike.map(beri) });
    const i = ur.strani.indexOf(stran);
    if (dejanje !== "korak" || i < 0) return;
    const novi = [];
    let izpuscene = 0;
    let poln = false;
    const zOceno = []; // vrstice, ki so dobile oceno (le iz teh nastanejo kartice)
    for (let k = 1; k < vrstice.length; k++) {
      const sodba = sodbe?.[k - 1];
      if (!sodba || !besedila[k - 1] || !besedila[k]) continue;
      if (stran.predmeti.length + novi.length >= MAX_PREDMETOV) {
        poln = true;
        continue;
      }
      const m = mestoOcene(okvirIzbora(vrstice[k]), stran, sodba, { zadnja: k === vrstice.length - 1 });
      if (!m) {
        izpuscene++;
        continue;
      }
      zOceno.push(k);
      novi.push({ vrsta: "korak", id: noviId(), vnos: besedila[k], pred: besedila[k - 1], c: ur.comma ? 1 : 0, ...(rad ? { k: 1 } : {}), ...m });
    }
    ur.pogon.dodajPredmete(i, novi);
    if (poln) ur.D.toast(ur.t("zv.err.predmeti"));
    else if (izpuscene) ur.D.toast(ur.t("zv.step.noRoom"));
    ur.orodja.nastaviOrodje("pero");
    ur.karticeIzNapak(besedila, sodbe, zOceno, { tiho: poln || izpuscene > 0 });
  }
  // »Vprašaj inštruktorja« (funkcija 10): izrez obkroženega zapisa gre kot slika v klepet z vpisanim začetkom
  // vprašanja; pošlje ga učenec sam (šteje v običajno mejo Inštruktorja, nič dodatnega). Namig da le kratko smer na
  // strani, tu je pravi pogovor. »Nazaj na: …« v klepetu vrne na isto stran zvezka.
  function vprasaj(iz, stran) {
    if (!ur.D.askTutor) return;
    const image = slikaIzbora(iz.poteze.filter((s) => s.o === "pero"), { mreza: vrstaPapirja(stran.predloga) === "karo" ? KARO : 0 });
    if (!image) return;
    const cilj = { ucenec: ur.D.getStudent()?.id, zid: ur.zid, sid: stran.id };
    ur.pogon.pocistiIzbor?.();
    ur.D.askTutor({ text: ur.t("zv.ask.text"), image, oznaka: ur.data.zvezek.naslov, vrni: () => (ur.vrniNa = cilj) });
  }
  // »Namig v robu« (ideja 3, kartica j »Haiku, vsem v limitu«): slika obkroženega zapisa → en kratek namig (strežnik,
  // Haiku), Evklid ga z zeleno pripiše desno od zapisa (rob) ali pod njim. Ni rešitev, le smer naslednjega koraka.
  async function dajNamig(iz, stran, sid) {
    const image = slikaIzbora(iz.poteze.filter((s) => s.o === "pero"));
    if (!image) return;
    ur.D.toast(ur.t("zv.hint.wait"));
    let r;
    try {
      // jezik, v katerem vmesnik res teče (sr → hr, fr → en), kot nizi Zvezka
      r = await zahtevajNamig(sid, image, { jezik: uiChain(currentLang()).find((c) => LIVE_UI_LANGUAGES.includes(c)) || "sl" });
    } catch (e) {
      return ur.D.toast(e?.mreza ? ur.t("off.noConnection") : e?.code === "prevec" ? ur.t("zv.hint.tooMany") : currentLang() === "sl" && e?.message ? e.message : ur.t("zv.hint.off"));
    }
    if (!r.namig) return ur.D.toast(ur.t(r.code === "mock" ? "zv.hint.off" : "zv.hint.none"));
    const i = ur.strani.indexOf(stran);
    if (i < 0 || stran.predmeti.length >= MAX_PREDMETOV) return;
    ur.pogon.dodajPredmet(i, { vrsta: "namig", id: noviId(), vnos: r.namig, c: ur.comma ? 1 : 0, ...mestoNamiga(iz.okvir, stran, r.namig) });
  }
  // Preveri črkovanje (ideja 48, j 4. 12. 2026, kartica »Na zahtevo z lasom (AI)«): besede izbora se oštevilčijo na
  // sliki (zravnaj.js besedeRokopisa), en klic Haiku vrne napačne besede s popravkom; Evklid jih rdeče podčrta in
  // popravek zapiše pod njih (le na zaslonu, stran-crkovanje.js). Šteje v mejo porabe AI učenca. Oznake in obvestilo
  // spremeni le zadnje poslano preverjanje (crkovanjeRod): odgovor ali napaka starejšega se prezre.
  let crkovanjeRod = 0;
  async function preveriCrkovanje(iz, stran) {
    const sid = ur.D.getStudent()?.id;
    if (!sid) return;
    const besede = besedeRokopisa(iz.poteze.filter((s) => !ur.pogon.skrita?.(s)));
    if (!besede.length) return ur.D.toast(ur.t("zv.spell.none"));
    if (besede.length > MAX_BESED_CRKOVANJA) return ur.D.toast(ur.t("zv.spell.tooLong"));
    const image = slikaIzbora(besede.flatMap((b) => b.poteze), { besede });
    if (!image) return;
    ur.D.toast(ur.t("zv.spell.wait"));
    const rod = ++crkovanjeRod;
    const iPrej = ur.strani.indexOf(stran);
    const stevila = iPrej < 0 ? [] : ur.pogon.stejVBesedah(iPrej, besede.map((b) => b.poteze)); // za besede, popravljene med čakanjem
    let r;
    try {
      r = await zahtevajCrkovanje(sid, image, { besed: besede.length });
    } catch (e) {
      if (!ur.koren.isConnected || rod !== crkovanjeRod) return;
      return ur.D.toast(e?.mreza ? ur.t("off.noConnection") : e?.code === "prevec" ? ur.t("zv.spell.tooMany") : currentLang() === "sl" && e?.message ? e.message : ur.t("zv.spell.off"));
    }
    if (!ur.koren.isConnected || ur.polaTece() || rod !== crkovanjeRod) return; // zvezek zaprt, pola ali novejše preverjanje
    if (!r.popravki) return ur.D.toast(ur.t(r.code === "mock" ? "zv.spell.off" : "zv.spell.unreadable"));
    const i = ur.strani.indexOf(stran);
    if (i < 0) return;
    // obvestilo našteje le označene besede: beseda, popravljena med čakanjem, ni ne označena ne naštevana (AUDIT-305)
    const oznaceni = ur.pogon.oznaciCrkovanje(i, r.popravki.map((p) => ({ poteze: besede[p.n - 1].poteze, popravek: p.popravek, n: stevila[p.n - 1] }))) || [];
    // »brez napak« le ob popolnem odgovoru; nepopoln (zavržen ali prekinjen) pove, da vse besede niso preverjene
    const seznam = oznaceni.join(", ");
    if (oznaceni.length) ur.D.toast(ur.t("zv.spell.found", { seznam }) + (r.popolno ? "" : ` ${ur.t("zv.spell.partial")}`));
    else ur.D.toast(ur.t(r.popolno ? "zv.spell.ok" : "zv.spell.unchecked"));
  }
  // Preveri mojo skico (ideja 9, j 3. 12. 2026): učenec obkroži skico grafa z zapisom funkcije; Evklid prebere funkcijo
  // (učenec jo potrdi), kalkulator izračuna lastnosti pravega grafa (ničle, teme …), model presodi, ali se skica ujema.
  // Ocena gre v rob kot namig (✓ ali ✗ in en stavek).
  // Slika ima svetle kvadratke zvezka (merilo skice brez številk na oseh); prepis bere sliko brez njih.
  async function preveriSkico(iz, stran, sid, { vnos, rad, vars }) {
    const lastnosti = await lastnostiGrafa(vnos, { rad, vars }).catch(() => null);
    if (!lastnosti) return ur.D.toast(ur.t("zv.sketch.none"));
    const slika = slikaIzbora(iz.poteze, { mreza: vrstaPapirja(stran.predloga) === "karo" ? KARO : 0 });
    if (!slika) return;
    ur.D.toast(ur.t("zv.sketch.wait"));
    let r;
    try {
      r = await zahtevajSkico(sid, slika, { jezik: uiChain(currentLang()).find((c) => LIVE_UI_LANGUAGES.includes(c)) || "sl", vnos, lastnosti });
    } catch (e) {
      return ur.D.toast(e?.mreza ? ur.t("off.noConnection") : e?.code === "prevec" ? ur.t("zv.sketch.tooMany") : ur.t("zv.sketch.off"));
    }
    if (!r.ocena) return ur.D.toast(ur.t(r.code === "mock" ? "zv.sketch.off" : "zv.sketch.none"));
    const i = ur.strani.indexOf(stran);
    if (i < 0 || stran.predmeti.length >= MAX_PREDMETOV) return;
    const besedilo = `${r.ocena === "prav" ? "✓" : "✗"} ${r.opis}`;
    ur.pogon.dodajPredmet(i, { vrsta: "namig", id: noviId(), vnos: besedilo, c: ur.comma ? 1 : 0, ...mestoNamiga(iz.okvir, stran, besedilo) });
    ur.orodja.nastaviOrodje("pero");
  }
  // Kam gre namig: desno od zapisa, ko je tam vsaj 160 točk prostora (učiteljev rob), sicer pod zapisom (ali nad njim);
  // v vrsticah predloge, v delu strani, kjer je zapis.
  function mestoNamiga(ok, stran, besedilo) {
    const st = ur.stolpecStrani(ok, stran);
    const korak = vrstaPapirja(stran.predloga) === "karo" ? KARO : vrstaPapirja(stran.predloga) === "crte" ? CRTE : 0;
    const v = vrstaPapirja(stran.predloga) === "karo" ? Math.round(KARO * 0.9) : vrstaPapirja(stran.predloga) === "crte" ? Math.round(0.7 * CRTE) : 18;
    const lh = korak || Math.round(v * 1.25);
    const naMrezo = (x) => (vrstaPapirja(stran.predloga) === "karo" ? Math.ceil(x / KARO) * KARO : x);
    const xd = naMrezo(ok.x1 + 12);
    const desno = st.x1 - 12 - xd;
    // pisava roke ≈ 0,5 velikosti na znak
    const visina = (w) => Math.ceil((besedilo.length * 0.5 * v) / Math.max(40, w - v)) * lh + 4;
    let x, y, w;
    if (desno >= 160) {
      w = Math.min(desno, 300);
      x = xd;
      y = ok.y0;
    } else {
      w = Math.min(st.x1 - st.x0 - 24, 340);
      ({ x, y } = mestoGrafa(ok, { w, h: visina(w), W: st.x1, H: st.H, x0: st.x0, Y0: st.y0 }));
      x = Math.max(naMrezo(x), naMrezo(st.x0 + 12));
    }
    // vrh na črti predloge, ves namig na strani
    if (korak) y = Math.round(y / korak) * korak;
    // ves namig na strani; ob dnu strani vrh na zadnji črti predloge, ki še gre
    const dno = st.H - visina(w);
    if (y > dno) y = korak ? Math.floor(dno / korak) * korak : dno;
    y = Math.max(0, y);
    return { x, y, v, w };
  }
  // Kam gre ocena koraka: desno od vrstice (ok) v njenem delu strani, kot rezultat računa; pod vrstico samo pri zadnji
  // vrstici (pod vmesno je naslednja vrstica izpeljave). Vmesna vrstica brez prostora desno: null (ocena se ne zapiše,
  // da ne pokrije zapisa).
  function mestoOcene(ok, stran, sodba, { zadnja = true } = {}) {
    const st = ur.stolpecStrani(ok, stran);
    // širina: znak (1,4 em) in morebitna opomba (0,85 em), pisava roke ≈ 0,66 velikosti na znak (zvezek.css);
    // znak ne zavija, zato manjša pisava, ko ne gre v prostor
    const opomba = sodba === "dodatne" || sodba === "izgubljene" ? ur.t(`zv.step.mark.${sodba}`) : "";
    const sirinaPri = (fs) => fs * (1.4 * 0.7 + (opomba ? 0.85 * 0.66 * (opomba.length + 1) : 0));
    // vmesna vrstica: le prostor desno od nje (od prve navpične črte kara za njo)
    const xDesno = vrstaPapirja(stran.predloga) === "karo" ? Math.ceil((ok.x1 + 12) / KARO) * KARO : ok.x1 + 12;
    const prostor = zadnja ? st.x1 - st.x0 - 24 : st.x1 - 12 - xDesno;
    let v = visinaPisave(ok.h);
    let fs = rezultatNaCrto({ x: 0, y: 0, v }, stran.predloga).v;
    while (sirinaPri(fs) > prostor && v > 14) {
      v = Math.max(14, Math.min(v - 0.8 * KARO, (v * prostor) / Math.max(1, sirinaPri(fs))));
      fs = rezultatNaCrto({ x: 0, y: 0, v }, stran.predloga).v;
    }
    // črte imajo eno velikost pisave: če ocena še vedno ne gre v prostor, manjša pisava na isti osnovnici
    const fs2 = sirinaPri(fs) > prostor ? Math.floor((fs * prostor) / sirinaPri(fs)) : fs;
    if (fs2 < 12) return null;
    const sirina = sirinaPri(fs2);
    let mesto;
    if (zadnja) {
      const opt = { W: st.x1, H: st.H, x0: st.x0, Y0: st.y0, vrstica: ok.h };
      mesto = mestoRezultata(ok, sirina, opt);
      // desno od vrstice samo, ko gre tja tudi poravnano na kvadratek (sicer bi se zamaknil v zapis): drugače pod njo
      if (mesto.x > ok.x1 && xDesno + sirina > st.x1 - 12) mesto = mestoRezultata({ ...ok, x1: st.x1 }, sirina, opt);
    } else mesto = { x: xDesno, y: (ok.y0 + ok.y1) / 2 };
    const m = rezultatNaCrto({ x: mesto.x, y: mesto.y, v }, stran.predloga, { sirina, W: st.x1, H: st.H, x0: st.x0, Y0: st.y0 });
    if (fs2 !== m.v && fs2 < m.v) Object.assign(m, { y: m.y + 0.32 * (m.v - fs2), v: fs2 });
    return m;
  }
  // Dotik predmeta z lasom: prepis se odpre za urejanje (zamenjaj, spremeni v graf ali račun, odstrani).
  async function urediPredmet(p) {
    // skrit rezultat (funkcija 5): dotik ga pokaže (Razveljavi ga spet skrije)
    // V branju (brez pisanja) se pokaže le na tej napravi, do zaprtja zvezka (nič se ne shrani).
    if (p.vrsta === "racun" && p.sk === 1 && ur.samoBranje) {
      if (ur.odkritiVBranju.has(p.id)) return;
      ur.odkritiVBranju.add(p.id);
      return ur.pogon.osveziPredmete(ur.strani.findIndex((st) => st.predmeti?.includes(p)));
    }
    if (p.vrsta === "racun" && p.sk === 1) {
      const { sk, ...pokazan } = p;
      if (ur.zivoEl) ur.zivoEl.textContent = ur.t("zv.result.shown");
      return ur.pogon.zamenjajPredmet(p, pokazan);
    }
    if (p.vrsta === "oznaka") return ur.D.toast(ur.t("zv.tag.remove")); // oznaka zapisa (funkcija 23): zbriše jo radirka
    if (p.vrsta === "povezava") return; // povezava (funkcija 24): dotik gumba ji sledi, zbriše jo radirka
    if (!ur.plosca || p.vrsta === "namig" || p.vrsta === "naloga" || p.vrsta === "foto" || p.vrsta === "vaja") return; // namig se zbriše z radirko (Razveljavi ga vrne)
    if (p.vrsta === "korak") {
      const { dejanje, vrstice: [prej, potem] = [], rad } = await ur.plosca.odpriKorak({ vrstice: [p.pred, p.vnos], obstojec: p, comma: p.c !== 0, rad: p.k === 1 });
      if (dejanje === "odstrani") return ur.pogon.odstraniPredmet(p);
      if (dejanje !== "korak" || (prej === p.pred && potem === p.vnos && rad === (p.k === 1))) return;
      const { k, ...brez } = p;
      return ur.pogon.zamenjajPredmet(p, { ...brez, ...(rad ? { k: 1 } : {}), id: noviId(), pred: prej, vnos: potem });
    }
    // natisnjen zapis (funkcija 31): popravi zapis ali ga odstrani (Razveljavi vrne tudi rokopis)
    if (p.vrsta === "tisk") {
      const { dejanje, vnos, rad } = await ur.plosca.odpri({ namen: "tisk", vnos: p.vnos, obstojec: p, comma: p.c !== 0, rad: p.k === 1 });
      if (dejanje === "odstrani") return ur.pogon.odstraniPredmet(p);
      if (dejanje !== "tisk" || !vnos || (vnos === p.vnos && rad === (p.k === 1))) return;
      const { k, ...brez } = p;
      return ur.pogon.zamenjajPredmet(p, { ...brez, ...(rad ? { k: 1 } : {}), id: noviId(), vnos });
    }
    // Zapis predmeta se bere v svojem decimalnem ločilu (c) in kotih (k), ne v trenutnih nastavitvah naprave.
    const vars = await spremenljivkeNa(ur.strani.find((st) => st.predmeti?.includes(p))?.predmeti, p).catch(() => ({}));
    const { dejanje, vnos, rad, izracun } = await ur.plosca.odpri({ namen: p.vrsta, vnos: p.vnos, obstojec: p, comma: p.c !== 0, rad: p.k === 1, vars, rezultat: ur.nacinRezultata });
    // parametri grafa: nov zapis ima svoje (ista črka obdrži vrednost drsnika)
    const parZa = (stari) => {
      const nov = (dejanje === "graf" || dejanje === "tabela") && izracun?.parametri ? Object.fromEntries(Object.entries(izracun.parametri).map(([l, v]) => [l, Number.isFinite(stari?.[l]) ? stari[l] : v])) : null;
      return nov ? { par: nov } : {};
    };
    if (!dejanje) return;
    if (dejanje === "odstrani") return ur.pogon.odstraniPredmet(p);
    if (!vnos) return;
    // nastavitev zvezka velja tudi ob urejanju (funkcija 5): brez novega rezultata ali skrit
    if (dejanje === "racun" && ur.nacinRezultata === "izklop") return;
    const skrij = dejanje === "racun" && ur.nacinRezultata === "predlagaj" ? { sk: 1 } : {};
    const kot = rad ? { k: 1 } : {};
    // Račun ↔ graf ↔ tabela na istem mestu zapisa.
    const ok = p.vrsta === "graf" || p.vrsta === "tabela" ? { x0: p.x, x1: p.x + 40, y0: p.y - 30, y1: p.y - 12, w: 40, h: 18 } : { x0: p.x, x1: p.x, y0: p.y - p.v / 2, y1: p.y + p.v / 2, w: 0, h: p.v };
    const stran = ur.strani.find((st) => st.predmeti?.includes(p));
    if (dejanje === "tabela") {
      if (p.vrsta === "tabela" && vnos === p.vnos && rad === (p.k === 1)) return;
      // nov zapis: nove vrednosti x in mere (ista črka obdrži vrednost drsnika)
      const tab = stran && (await novaTabela(ok, stran, ur.stolpecStrani(ok, stran), { vnos, rad, vars, c: p.c }));
      if (tab) ur.pogon.zamenjajPredmet(p, { vrsta: "tabela", id: noviId(), vnos, c: p.c, ...kot, ...tab });
      else ur.D.toast(ur.t("zv.table.none"));
      return;
    }
    if (dejanje === p.vrsta) {
      if (vnos !== p.vnos || rad !== (p.k === 1)) {
        // označene točke (oz) veljajo za staro krivuljo: nov zapis jih nima
        const { k, par, oz, ...brez } = p;
        ur.pogon.zamenjajPredmet(p, { ...brez, ...kot, ...skrij, id: noviId(), vnos, ...parZa(par) });
      }
      return;
    }
    const osnova = { id: noviId(), vnos, c: p.c, ...kot };
    const predloga = stran?.predloga;
    // ostane v svojem delu strani (delitev strani), kot ob novem zapisu (izberi)
    const st = ur.stolpecStrani(ok, stran);
    if (dejanje === "graf") {
      const { w, h } = ur.velikostGrafa(st);
      ur.pogon.zamenjajPredmet(p, { vrsta: "graf", ...osnova, ...grafNaKaro(mestoGrafa(ok, { w, h, W: st.x1, H: st.H, x0: st.x0, Y0: st.y0 }), predloga, { W: st.x1, H: st.H, x0: st.x0, Y0: st.y0 }), ...parZa(null) });
    } else ur.pogon.zamenjajPredmet(p, { vrsta: "racun", ...osnova, ...skrij, ...rezultatNaCrto({ x: p.x, y: p.y, v: visinaPisave(40) }, predloga, { W: st.x1, H: st.H, x0: st.x0, Y0: st.y0 }) });
  }
  return { izberi, urediPredmet };
}
