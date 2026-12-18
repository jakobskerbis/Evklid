// Zvezek, del risalnega pogona (iz stran.js ustvariPogon): konec lasa in vleka, zamenjava, dodajanje in čiščenje izbora
// (funkcija 1). Stanje pogona pride prek ur (getterji in setterji v stran.js).
import { okvir, obseg, jeNeskoncna } from "./poteza.js";
import { DOTIK, zEksponenti, izbrane, okvirIzbora, premakni } from "./laso.js";
import { vIzboru, premakniOznako } from "./oznake.js";
import { crtaDelitve } from "./oblike.js";
import { zravnajRokopis } from "./zravnaj.js";

export function ustvariIzborPogona(ur) {
  // Laso: kratka sled je dotik (predmet pod njo se odpre za urejanje), daljša izbere poteze peresa v njej.
  function koncajLaso(a, preklici) {
    if (preklici) return ur.risiSvezo();
    const ob = okvir(a.pts);
    if (Math.max(ob.w, ob.h) * ur.kam.s < DOTIK) {
      ur.risiSvezo();
      const p = ur.predmetPri(a.i, a.pts[0][0], a.pts[0][1]);
      if (p) ur.obPredmet(a.i, p);
      else ur.obPrazenDotik(a.i, a.pts[0][0], a.pts[0][1]); // prazno mesto: »Prilepi«, ko je kaj v odložišču
      return;
    }
    const st = ur.strani[a.i];
    const kateri = zEksponenti(st.poteze, izbrane(st.poteze, a.pts)).filter((k) => !ur.skrita(st.poteze[k]));
    if (!kateri.length) {
      const p = ur.predmetPri(a.i, (ob.x0 + ob.x1) / 2, (ob.y0 + ob.y1) / 2);
      ur.risiSvezo();
      if (p) ur.obPredmet(a.i, p);
      return;
    }
    const poteze = kateri.map((k) => st.poteze[k]);
    ur.izbor = { i: a.i, poteze, okvir: okvirIzbora(poteze) };
    ur.risiSvezo();
    ur.obIzbor(ur.izbor);
  }
  // Konec vleka izbora: poteze se zamenjajo s premaknjenimi (en korak zgodovine), izbor ostane na njih.
  function koncajVlek(a, preklici) {
    const st = ur.strani[a.i];
    for (const s of a.vlek.poteze) delete s._vlek;
    const v = a.vlek.v;
    const nic = Math.abs(v.dx) * ur.kam.s < 2 && Math.abs(v.dy) * ur.kam.s < 2 && Math.abs(v.f - 1) < 0.01;
    if (preklici || nic || !ur.izbor || !st) {
      ur.narisi();
      if (ur.izbor) ur.obIzbor(ur.izbor);
      return;
    }
    zamenjajIzbor(st, premakni(ur.izbor.poteze, v), { oznake: true });
  }
  // Poteze izbora zamenja z novimi (premik, barva): en korak zgodovine, izbor gre na nove.
  // oznake: oznake zapisov v izboru (funkcija 23) gredo s premikom in povečavo v istem koraku zgodovine
  function zamenjajIzbor(st, nove, { oznake = false } = {}) {
    const zamenjane = [];
    ur.izbor.poteze.forEach((s, k) => {
      const j = st.poteze.indexOf(s);
      if (j < 0) return;
      st.poteze[j] = nove[k];
      zamenjane.push([s, nove[k]]);
    });
    if (!zamenjane.length) return;
    const poteze = zamenjane.map(([, n]) => n);
    const pOdstranjeni = [], pDodani = [];
    if (oznake) {
      const nov = okvirIzbora(poteze);
      (st.predmeti || []).forEach((p, k) => {
        if (!vIzboru(p, ur.izbor.okvir)) return;
        const q = premakniOznako(p, ur.izbor.okvir, nov);
        st.predmeti[k] = q;
        pOdstranjeni.push([k, p]);
        pDodani.push(q);
      });
    }
    ur.zapisi({ stran: st, dodane: [], odstranjene: [], zamenjane, ...(pDodani.length ? { pOdstranjeni, pDodani } : {}) });
    ur.izbor = { i: ur.izbor.i, poteze, okvir: okvirIzbora(poteze) };
    ur.zrasti(ur.izbor.i, ur.izbor.okvir); // premik ali povečava do roba neskončne table
    ur.narisi();
    ur.obSpremembi(st);
    ur.obIzbor(ur.izbor);
  }
  // Doda poteze na stran i (prilepi): en korak zgodovine, nove so izbrane.
  function dodajIzbor(i, nove) {
    const st = ur.strani[i];
    if (!st || !nove.length) return false;
    st.poteze.push(...nove);
    ur.pokaziSvincnik(nove);
    ur.zapisi({ stran: st, dodane: nove, odstranjene: [] });
    ur.izbor = { i, poteze: nove, okvir: okvirIzbora(nove) };
    ur.zrasti(i, ur.izbor.okvir); // prilepljeno ali vstavljeno ob robu neskončne table
    ur.narisi();
    ur.obSpremembi(st);
    ur.obIzbor(ur.izbor);
    return true;
  }
  // Vlek izbora se prekliče, ko izbor izgine (razveljavi, brisanje, menjava orodja, menjava ali brisanje strani).
  function prekliciVlek() {
    if (!ur.aktivna?.vlek) return;
    const a = ur.aktivna;
    ur.aktivna = null;
    for (const s of a.vlek.poteze) delete s._vlek;
    ur.narisi();
  }
  function pocistiIzbor() {
    prekliciVlek();
    if (!ur.izbor) return;
    ur.izbor = null;
    ur.risiSvezo();
    ur.obIzbor(null);
  }
  // Zravnaj rokopis (ideja 47): vrstice izbora vodoravno in na črto papirja; en korak zgodovine. Vrne število
  // spremenjenih potez (0: izbor je že raven).
  function izborZravnaj() {
    const st = ur.izbor && ur.strani[ur.izbor.i];
    if (!st) return 0;
    // črte čez ves obseg (neskončna tabla: od zgornjega do spodnjega roba obsega, brez glave; stran: [0, 0, W, H])
    const [W] = ur.mere(ur.izbor.i), [, Y0, , Y1] = obseg(st);
    const ostale = st.poteze.filter((s) => !ur.izbor.poteze.includes(s));
    const { nove, spremenjenih } = zravnajRokopis(ur.izbor.poteze, { predloga: st.predloga, H: Y1, Y0: jeNeskoncna(st) ? Y0 : null, delitev: crtaDelitve(st.predloga, W), ostale });
    if (!spremenjenih) return 0;
    const zamenjane = [];
    ur.izbor.poteze.forEach((s, k) => {
      const j = st.poteze.indexOf(s);
      if (j >= 0 && nove[k] !== s) (st.poteze[j] = nove[k]), zamenjane.push([s, nove[k]]);
    });
    if (!zamenjane.length) return 0;
    ur.zapisi({ stran: st, dodane: [], odstranjene: [], zamenjane });
    const poteze = nove.filter((s) => st.poteze.includes(s));
    ur.izbor = poteze.length ? { i: ur.izbor.i, poteze, okvir: okvirIzbora(poteze) } : null;
    ur.narisi();
    ur.obSpremembi(st);
    ur.obIzbor(ur.izbor);
    return zamenjane.length;
  }
  return { koncajLaso, koncajVlek, zamenjajIzbor, dodajIzbor, prekliciVlek, pocistiIzbor, izborZravnaj };
}
