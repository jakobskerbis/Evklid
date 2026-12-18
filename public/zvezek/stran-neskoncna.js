// Zvezek, del risalnega pogona (iz stran.js ustvariPogon): razpored strani in neskončna tabla (obseg strani v svetu,
// najmanjša povečava, rast ob robu, pogled s tipkovnico). Stanje pogona pride prek ur (getterji v stran.js).
import { mereStrani, obseg, jeNeskoncna, rast, okvir, okvirPredmeta, OB_MAX, FORMATI } from "./poteza.js";

const RAZMIK = 28; // med stranmi (točke)

export function ustvariRazpored(ur) {
  // Razpored strani (funkcija 30: velikost in lega strani): strani so ena pod drugo, vsaka na sredini najširše; mere(i)
  // je [W, H] strani i, oy(i) in ox(i) izhodišče (točka 0, 0) strani v svetu. Točke strani i so (wx − ox(i), wy − oy(i)).
  // Neskončna tabla (načrt neskoncna-tabla-nacrt.md, priloga C): v razporedu zavzame svoj obseg ob(i) = [x0, y0, x1, y1]
  // (lahko negativno izhodišče), zato je njeno izhodišče zamaknjeno za (−x0, −y0) od levega zgornjega kota; druge
  // strani imajo ob(i) = [0, 0, W, H]. Razpored se izračuna enkrat in velja, dokler se strani ne dodajo, odstranijo,
  // premaknejo ali zamenjajo ali obseg ne zraste (pozabiRazpored); oy, ox in stranNaY so tedaj O(1) oziroma O(log n)
  // tudi pri 150 straneh.
  const mere = (i) => mereStrani(ur.strani[i]);
  let raz = null; // { n, y: [vrh strani …, konec], w: [širina …], h: [višina …], ob: [obseg …], nesk: [[i, st.ob] …], W: najširša }
  const razpored = () => {
    if (raz && raz.n === ur.strani.length) return raz;
    const y = [], w = [], h = [], obs = [], nesk = [];
    let vrh = 0, W = 0;
    for (const st of ur.strani) {
      const o = obseg(st);
      if (jeNeskoncna(st)) nesk.push([y.length, st.ob]);
      y.push(vrh);
      w.push(o[2] - o[0]);
      h.push(o[3] - o[1]);
      obs.push(o);
      vrh += o[3] - o[1] + RAZMIK;
      W = Math.max(W, o[2] - o[0]);
    }
    y.push(vrh);
    return (raz = { n: ur.strani.length, y, w, h, ob: obs, nesk, W: W || FORMATI.a4[0] });
  };
  // obseg strani i v točkah strani ([0, 0, W, H], na neskončni tabli ob)
  const ob = (i) => razpored().ob[i] || [0, 0, ...FORMATI.a4];
  // vrh strani i v svetu (zgornji rob obsega); vrh(strani.length) je konec zadnje strani z razmikom
  const vrh = (i) => razpored().y[Math.max(0, Math.min(i, ur.strani.length))];
  const pozabiRazpored = () => (raz = null);
  const sirinaVseh = () => razpored().W;
  // Po dodani, odstranjeni ali zamenjani strani (strani so se že spremenile): ko se spremeni najširša stran, se vse
  // strani premaknejo za pol razlike; pogled in pripomočki (ravnilo, šestilo, kotomer) gredo z njimi, prileganje
  // širini se preračuna, lastna povečava učenca ostane.
  // sidro [t, x, y]: izhodišče strani t (ox, oy) pred spremembo; pogled gre za razliko izhodišča (zamenjana neskončna
  // tabla z drugim obsegom: obnova različice, spor), da ostane na istem mestu strani. Na navadni strani je razlika
  // enaka pol razlike najširše strani.
  function poSpremembiStrani(w0, sidro = null) {
    pozabiRazpored();
    let dx = (sirinaVseh() - w0) / 2, dy = 0;
    if (sidro) [dx, dy] = [ox(sidro[0]) - sidro[1], oy(sidro[0]) - sidro[2]];
    if (!dx && !dy) return false;
    ur.kam.x += dx;
    ur.kam.y += dy;
    for (const o of [ur.ravnilo, ur.sestilo, ur.kotomer]) if (o) (o.x += dx, o.y += dy);
    const s0 = ur.kam.s, prilegan = Math.abs(s0 - ur.prilegaj) <= ur.prilegaj * 0.01;
    const sredina = ur.vSvet(ur.vw / 2, ur.vh / 2);
    ur.velikost();
    if (!prilegan) {
      ur.kam.s = s0;
      ur.kam.x = sredina[0] - ur.vw / 2 / ur.kam.s;
      ur.kam.y = sredina[1] - ur.vh / 2 / ur.kam.s;
      ur.omeji();
      ur.narisi();
    }
    ur.postaviRavnilo();
    return true;
  }
  // širina, ki ji se prilega povečava: najširša stran brez table (ideja 44: tabla v zvezku A4 strani ne pomanjša na
  // četrtino; na tabli se piše s povečavo strani A4); zvezek samih tabel kot A4
  // Neskončna tabla kot tabla (piše se s povečavo strani A4).
  const veliki = (st) => st?.format === "tabla" || jeNeskoncna(st);
  const sirinaPrileganja = () => {
    const r = razpored();
    return Math.max(0, ...r.w.filter((w, i) => !veliki(ur.strani[i]))) || FORMATI.a4[0];
  };
  // najmanjša povečava: pol prileganja, a vsaj toliko, da se vidi vsa najširša stran (cela tabla); na neskončni tabli
  // vsaj 0,1 (cel velik obseg bi bil le še pika; načrt, priloga C). Izjema je pregled »Pokaži celo tablo« (pokaziCelo):
  // tabla, ki pri 0,1 ne gre na zaslon (ozek telefon), se pokaže cela s povečavo pregled; meja je tedaj pregled, dokler
  // se pogled ne poveča čez pregled (naslednja povečava gre v meje urejanja, premik in pisanje pregled ohranita).
  let pregled = 0;
  const najmanjPovecava = () => {
    const m = najmanjZaUrejanje();
    if (pregled && (ur.kam.s > pregled * 1.000001 || pregled >= m)) pregled = 0;
    return pregled || m;
  };
  const najmanjZaUrejanje = () => {
    const r = razpored();
    let m = Math.min(ur.prilegaj * 0.5, (0.95 * ur.vw) / sirinaVseh()), nesk = false;
    for (let i = 0; i < r.n; i++) {
      if (!veliki(ur.strani[i])) continue;
      m = Math.min(m, (0.95 * ur.vh) / r.h[i]);
      nesk ||= jeNeskoncna(ur.strani[i]);
    }
    return nesk ? Math.max(0.1, m) : m;
  };
  const oy = (i) => {
    const r = razpored(), k = Math.max(0, Math.min(i, ur.strani.length));
    return r.y[k] - (k < r.n ? r.ob[k][1] : 0);
  };
  const ox = (i) => {
    const r = razpored();
    return i >= 0 && i < r.n ? (r.W - r.w[i]) / 2 - r.ob[i][0] : 0;
  };
  // stran, v katere pas (z razmikom pod njo) pade višina wy; -1 nad prvo, strani.length pod zadnjo
  const stranNaY = (wy) => {
    if (wy < 0) return -1;
    const y = razpored().y;
    if (wy >= y[y.length - 1]) return ur.strani.length;
    let lo = 0, hi = y.length - 2;
    while (lo < hi) {
      const m = (lo + hi + 1) >> 1;
      if (y[m] <= wy) lo = m;
      else hi = m - 1;
    }
    return lo;
  };
  const stranPri = (wx, wy) => {
    const i = stranNaY(wy);
    if (i < 0 || i >= ur.strani.length) return -1;
    const [X0, , X1, Y1] = ob(i), x = wx - ox(i);
    if (x < X0 - 40 || x > X1 + 40 || wy - oy(i) > Y1 + 10) return -1;
    return i;
  };
  const visina = () => vrh(ur.strani.length) - RAZMIK;
  // Meje premika izbora in lepljenja (laso.js omejiPremik, faktor, mestoLepljenja): stran [0, 0, W, H], neskončna tabla
  // ±OB_MAX (izbor sme čez rob obsega, tabla nato zraste; načrt, priloga E).
  const mejePremika = (i) => {
    if (jeNeskoncna(ur.strani[i])) return { X0: -OB_MAX, Y0: -OB_MAX, W: OB_MAX, H: OB_MAX };
    const [W, H] = mere(i);
    return { W, H };
  };
  // Obseg neskončne table se je spremenil (rast, shramba.js pokrijVsebino): razpored se preračuna, pogled ostane na
  // istem mestu strani i (ob rasti levo ali gor se izhodišče strani v svetu premakne, kamera in pripomočki gredo z njim;
  // zgodovina ostane, ker se točke strani ne spremenijo).
  function poSpremembiObsega(i) {
    const x0 = ox(i), y0 = oy(i);
    pozabiRazpored();
    const dx = ox(i) - x0, dy = oy(i) - y0;
    if (dx || dy) {
      ur.kam.x += dx;
      ur.kam.y += dy;
      for (const o of [ur.ravnilo, ur.sestilo, ur.kotomer]) if (o) (o.x += dx, o.y += dy);
    }
    ur.omeji();
  }
  // Rast neskončne table (načrt, priloga E): okvir (poteza, izbor po vleku, prilepljeno, predmet) bližje robu kot 10
  // kvadratkov razširi obseg za širino A4 (poteza.js rast, do ±OB_MAX). Tabla se nikoli ne skrči: razveljavitev potezo
  // odstrani, obseg ostane (odločitev 7A), zato rast ni poseben korak zgodovine. Vrne, ali je zrasla.
  function zrasti(i, okv) {
    const st = ur.strani[i];
    if (!jeNeskoncna(st) || !okv) return false;
    const prej = obseg(st), nov = rast(prej, okv);
    if (nov === prej) return false;
    st.ob = nov;
    poSpremembiObsega(i);
    return true;
  }
  // okvir več potez (točke, brez debeline: rob rasti je dovolj velik)
  const okvirPotez = (ps) => {
    let b = null;
    for (const s of ps) {
      const o = s.okvir || okvir(s.pts);
      b = b ? { x0: Math.min(b.x0, o.x0), y0: Math.min(b.y0, o.y0), x1: Math.max(b.x1, o.x1), y1: Math.max(b.y1, o.y1) } : o;
    }
    return b;
  };
  const okvirPredmetov = (ps) => okvirPotez(ps.map(okvirPredmeta).filter(Boolean).map((o) => ({ okvir: o })));
  const omejiPovecavo = () => (ur.kam.s = Math.max(najmanjPovecava(), Math.min(6, ur.kam.s)));
  // Pogled s tipkovnico (načrt neskončne table, priloga D): premik za (dx, dy) točk zaslona, povečava f okoli
  // sredine zaslona (v mejah povečave).
  function premakniPogled(dx, dy) {
    const kam = ur.kam;
    kam.x += dx / kam.s;
    kam.y += dy / kam.s;
    ur.omeji();
    ur.narisiKmalu();
  }
  function povecaj(f) {
    const kam = ur.kam, vw = ur.vw, vh = ur.vh;
    const [wx, wy] = ur.vSvet(vw / 2, vh / 2);
    kam.s *= f;
    omejiPovecavo();
    kam.x = wx - vw / 2 / kam.s;
    kam.y = wy - vh / 2 / kam.s;
    ur.omeji();
    ur.narisiKmalu();
  }
  // »Pokaži celo tablo« (možnosti strani): ves obseg strani i na sredini zaslona, tudi pod najmanjšo povečavo urejanja
  // (pregled, najmanjPovecava)
  function pokaziCelo(i) {
    if (!ur.strani[i]) return;
    const kam = ur.kam, vw = ur.vw, vh = ur.vh;
    const [X0, Y0, X1, Y1] = ob(i);
    kam.s = Math.min(6, (0.95 * vw) / (X1 - X0), (0.95 * vh) / (Y1 - Y0));
    pregled = kam.s < najmanjZaUrejanje() ? kam.s : 0;
    omejiPovecavo();
    kam.x = ox(i) + (X0 + X1) / 2 - vw / 2 / kam.s;
    kam.y = oy(i) + (Y0 + Y1) / 2 - vh / 2 / kam.s;
    ur.omeji();
    ur.narisi();
  }
  return { mere, razpored, ob, vrh, pozabiRazpored, sirinaVseh, veliki, sirinaPrileganja, najmanjPovecava, oy, ox, stranNaY, stranPri, visina, mejePremika, poSpremembiObsega, zrasti, okvirPotez, okvirPredmetov, poSpremembiStrani, omejiPovecavo, premakniPogled, povecaj, pokaziCelo };
}
