// Interaktivna skica lekcije o celoštevilskem programiranju: vejitev in omejevanje na mizarstvu
// (max 3x + 2y; 5x + 3y ≤ 21, 3x + 5y ≤ 27). Učenec izbira podproblem in spremenljivko, sprostitve rešimo po ogliščih.
const LIK = [[0, 0], [4.2, 0], [1.5, 4.5], [0, 5.4]];
const OSI = ["x", "y"];
const { floor, round, abs, max, min } = Math;
const EPS = 1e-9;

const cel = (v) => abs(v - round(v)) < EPS;
const r1 = (v) => +v.toFixed(1);
const st = (v) => v.toLocaleString("sl-SI", { maximumFractionDigits: 2 });
const tocka = ([x, y]) => (cel(x) && cel(y) ? `(${round(x)}, ${round(y)})` : `(${st(x)}; ${st(y)})`);
const P = (i) => `P${[...String(i)].map((c) => "₀₁₂₃₄₅₆₇₈₉"[c]).join("")}`;
const vrednost = ([x, y]) => 3 * x + 2 * y;

/** Del mnogokotnika, kjer je koordinata os največ (s = 1) oziroma najmanj (s = −1) enaka v. */
const odrezi = (lik, os, s, v) =>
  lik.flatMap((a, i) => {
    const b = lik[(i + 1) % lik.length];
    const [da, db] = [s * (v - a[os]), s * (v - b[os])];
    const presek = da * db < -EPS * EPS ? [a.map((q, j) => (j === os ? v : q + ((b[j] - q) * da) / (da - db)))] : [];
    return da >= -EPS ? [a, ...presek] : presek;
  });
const optimum = (lik) => lik.reduce((n, t) => (!n || vrednost(t) > vrednost(n) + EPS ? t : n), null);

export const SKICE = {};

SKICE.vejitev = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const drevo = el.querySelector(".drevo");
  const gumbi = [...el.querySelectorAll("[data-os]")];
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let vozlisca, izbran, rekord, sporocilo;

  const dodaj = (lik, pogoj, globina) => {
    const t = optimum(lik);
    const v = { i: vozlisca.length, lik, t, z: t && vrednost(t), pogoj, globina, otroka: null };
    vozlisca.push(v);
    if (t && t.every(cel) && (!rekord || v.z > rekord.z + EPS)) rekord = v;
    return v;
  };
  const vrsta = (v) => (v.otroka ? "razvejan" : v === rekord ? "rekord" : !v.t || v.t.every(cel) || (rekord && v.z <= rekord.z + EPS) ? "zaprt" : "odprt");
  const razlog = (v) =>
    ({ razvejan: "razvejan", rekord: "rekord", odprt: "odprt" })[vrsta(v)] || (!v.t ? "nedopusten" : v.t.every(cel) ? "celoštevilski" : `${st(v.z)} ≤ ${st(rekord.z)}`);
  const odprti = () => vozlisca.filter((v) => vrsta(v) === "odprt");

  const opis = (v) => {
    const ime = P(v.i);
    if (!v.t) return `${ime} je nedopusten: noben načrt ne ustreza vsem omejitvam. Zaprt.`;
    const kje = `${ime}: optimum sprostitve je ${tocka(v.t)}, ${v.t.every(cel) ? "vrednost" : "meja"} ${st(v.z)}.`;
    if (v.otroka) return `${kje} Že razvejan na ${P(v.otroka[0].i)} in ${P(v.otroka[1].i)}.`;
    if (v === rekord) return `${kje} To je trenutni rekord.`;
    if (v.t.every(cel)) return `${kje} Celoštevilski, a ni boljši od rekorda. Zaprt.`;
    if (vrsta(v) === "zaprt") return `${kje} Ni boljša od rekorda ${st(rekord.z)}, zato ga ne vejimo.`;
    const lomljeni = OSI.filter((_, j) => !cel(v.t[j]));
    return `${kje} ${lomljeni.length > 1 ? "x in y nista cela: izberi, po čem vejiš." : `${lomljeni[0]} ni cel: veji po ${lomljeni[0]}.`}`;
  };
  const konec = () => {
    const n = vozlisca.length;
    const kako = n === 7 ? "Z manj ne gre." : "Gre že s 7: začni z x in vedno veji podproblem z najvišjo mejo.";
    return `Odprtih podproblemov ni več: ${tocka(rekord.t)} z vrednostjo ${st(rekord.z)} je optimum. Rešenih podproblemov: ${n}. ${kako}`;
  };

  const graf = () => {
    const W = svg.clientWidth;
    if (!W) return;
    const u = min((W - 50) / 5.5, 48);
    const x0 = r1((W - 5.5 * u) / 2 + 8);
    const y0 = r1(14 + 6 * u);
    const H = r1(y0 + 42);
    const X = (v) => r1(x0 + v * u);
    const Y = (v) => r1(y0 - v * u);
    const mn = (lik) => `M${lik.map(([x, y]) => `${X(x)} ${Y(y)}`).join("L")}Z`;
    let a = "";
    for (let v = 1; v <= 5; v++) a += `<path class="mr" d="M${X(v)} ${y0}V${Y(5.9)}"/>`;
    for (let v = 1; v <= 5; v++) a += `<path class="mr" d="M${x0} ${Y(v)}H${X(5.4)}"/>`;
    a += `<path class="celo" d="${mn(LIK)}"/>`;
    const deli = izbran.otroka || [izbran];
    if (izbran.otroka) a += `<path class="pas" d="${mn(izbran.pas)}"/>`;
    for (const d of deli) if (d.t) a += `<path class="obm" d="${mn(d.lik)}"/>`;
    a += `<path class="os" d="M${x0} ${Y(5.9)}V${y0}H${X(5.4)}"/>`;
    for (let v = 0; v <= 5; v++) a += `<text x="${X(v)}" y="${y0 + 17}" class="sr mu">${v}</text>` + (v ? `<text x="${x0 - 8}" y="${Y(v) + 5}" class="de mu">${v}</text>` : "");
    a += `<text x="${X(5.4)}" y="${y0 + 35}" class="de mu">x (omare)</text><text x="${x0 + 7}" y="${Y(5.9) + 6}" class="mu">y (mize)</text>`;
    if (rekord) {
      const y = min(5.5, rekord.z / 2);
      a += `<path class="nivo" d="M${X((rekord.z - 2 * y) / 3)} ${Y(y)}L${X(rekord.z / 3)} ${y0}"/><text x="${X((rekord.z - 2.4) / 3) + 9}" y="${Y(1.2) + 5}" class="warm ob">z = ${st(rekord.z)}</text>`;
    }
    for (let x = 0; x <= 5; x++)
      for (let y = 0; y <= 5; y++) {
        if (5 * x + 3 * y > 21 || 3 * x + 5 * y > 27) continue;
        const noter = deli.some((d) => d.t && d.mejeOk(x, y));
        a += `<circle class="${noter ? "cela" : "zunaj"}" cx="${X(x)}" cy="${Y(y)}" r="${noter ? 3.8 : 3.2}"/>`;
      }
    if (rekord) a += `<circle class="rek" cx="${X(rekord.t[0])}" cy="${Y(rekord.t[1])}" r="9"/>`;
    for (const d of deli) {
      if (!d.t) continue;
      const [x, y] = d.t;
      const napis = izbran.otroka ? `${P(d.i)}: ${st(d.z)}` : tocka(d.t);
      a += `<circle class="opt" cx="${X(x)}" cy="${Y(y)}" r="6.5"/><text x="${X(x) + 12}" y="${Y(y) - (d.t[0] < 0.5 && y > 5 ? -4 : 8)}" class="k ob">${napis}</text>`;
    }
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    svg.setAttribute("aria-label", `Območje podproblema ${P(izbran.i)}. ${opis(izbran)}`);
    svg.innerHTML = a;
  };

  const slika = () => {
    const o = odprti();
    m("n", vozlisca.length);
    m("rekord", rekord ? st(rekord.z) : "–");
    m("meja", o.length ? st(max(...o.map((v) => v.z))) : "ni odprtih");
    el.querySelector(".stanje").textContent = sporocilo;
    gumbi.forEach((g, os) => g.setAttribute("aria-disabled", String(vrsta(izbran) !== "odprt" || cel(izbran.t[os]))));
    // Drevo v vrstnem redu obhoda; fokus tipkovnice ostane na istem podproblemu.
    const fokus = root.activeElement?.dataset?.i;
    const obhod = (v) => [v, ...(v.otroka || []).flatMap(obhod)];
    drevo.innerHTML = obhod(vozlisca[0])
      .map((v) => `<li style="--g:${v.globina}"><button type="button" class="${vrsta(v)}" data-i="${v.i}" aria-pressed="${v === izbran}"><b>${P(v.i)}</b><span>${v.pogoj || "začetni"}${v.t ? `<br>${v.t.every(cel) ? "vrednost" : "meja"} ${st(v.z)}` : ""}</span><span class="st">${razlog(v)}</span></button></li>`)
      .join("");
    if (fokus !== undefined) drevo.querySelector(`[data-i="${fokus}"]`)?.focus({ preventScroll: true });
    graf();
  };

  const veji = (os) => {
    if (vrsta(izbran) !== "odprt") {
      sporocilo = odprti().length ? `${opis(izbran)} Izberi odprt podproblem v drevesu.` : konec();
      return slika();
    }
    const v = izbran.t[os];
    if (cel(v)) {
      sporocilo = `${OSI[os]} = ${st(v)} je že cel. Veji po ${OSI[1 - os]}.`;
      return slika();
    }
    const [n, stars] = [floor(v), izbran];
    const otrok = (s, meja) => {
      const d = dodaj(odrezi(stars.lik, os, s, meja), `${OSI[os]} ${s > 0 ? "≤" : "≥"} ${meja}`, stars.globina + 1);
      d.mejeOk = (...q) => stars.mejeOk(...q) && s * (meja - q[os]) >= 0;
      return d;
    };
    stars.pas = odrezi(odrezi(stars.lik, os, -1, n), os, 1, n + 1);
    stars.otroka = [otrok(1, n), otrok(-1, n + 1)];
    const kratko = (d) => `${P(d.i)}: ${!d.t ? "nedopusten" : `${d.t.every(cel) ? "cela točka z vrednostjo" : "meja"} ${st(d.z)}`}`;
    sporocilo = odprti().length
      ? `Pas ${n} < ${OSI[os]} < ${n + 1} nima celih točk, zato izpade. ${stars.otroka.map(kratko).join("; ")}. Izberi naslednji odprti podproblem.`
      : konec();
    slika();
  };
  const znova = () => {
    vozlisca = [];
    rekord = null;
    izbran = dodaj(LIK, "", 0);
    izbran.mejeOk = () => true;
    sporocilo = opis(izbran);
    slika();
  };

  gumbi.forEach((g, os) => g.addEventListener("click", () => veji(os)));
  el.querySelector('[data-g="znova"]').addEventListener("click", znova);
  drevo.addEventListener("click", (e) => {
    const g = e.target.closest("button");
    if (!g) return;
    izbran = vozlisca[g.dataset.i];
    sporocilo = opis(izbran);
    slika();
  });

  znova();
  let sir = 0;
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (w && w !== sir) {
      sir = w;
      graf();
    }
  }).observe(el.querySelector(".oder"));
};
