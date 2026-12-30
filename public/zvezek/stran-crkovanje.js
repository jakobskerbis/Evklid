// Zvezek, del risalnega pogona (iz stran.js ustvariPogon): oznake »Preveri črkovanje« (ideja 48) na svežem platnu.
// Stanje pogona pride prek ur (getterji v stran.js).
import { okvir } from "./poteza.js";
import { okvirIzbora } from "./laso.js";
import { jeEpapir, jePapirTemen } from "./stran-risanje.js";

export function ustvariCrkovanje(ur) {
  // Preveri črkovanje (ideja 48): napačne besede so rdeče valovito podčrtane, popravek je pod njimi. Oznaka ni del strani
  // (ne shrani in ne natisne se); izgine, ko učenec besedo popravi (katera njena poteza je izbrisana ali spremenjena ali
  // v okvir besede doda potezo, npr. strešico), ob novem preverjanju ali ko se zvezek zapre.
  let crkovanje = null; // { i, oznake: [{ poteze, popravek, okvir, n }], kljuc }
  let rodPotez = 0; // šteje spremembe potez (zapisi, razveljavi, ponovi): oznake se preverijo le po spremembi
  // po vsaki spremembi potez (tudi radirka, ki svežega platna sama ne nariše) oznake preveri in nariše znova
  const spremembaPotez = () => {
    rodPotez++;
    if (crkovanje) queueMicrotask(() => crkovanje && ur.risiSvezo());
  };
  const sekaOznako = (o, b) => b.x0 < o.x1 && o.x0 < b.x1 && b.y0 < o.y1 && o.y0 < b.y1;
  // okvir besede za nove poteze: nad njo pol višine (strešica, pika), ob straneh in spodaj malo
  const okvirOznake = (poteze) => {
    const b = okvirIzbora(poteze), h = b.y1 - b.y0;
    return { x0: b.x0 - 2, y0: b.y0 - 0.5 * h, x1: b.x1 + 2, y1: b.y1 + 2 };
  };
  const vOznaki = (st, o) => st.poteze.reduce((n, p) => n + (sekaOznako(o.okvir, p.okvir || okvir(p.pts)) ? 1 : 0), 0);
  function risiCrkovanje() {
    if (!crkovanje) return;
    const st = ur.strani[crkovanje.i];
    const kljuc = st && [st.poteze, st.poteze.length, rodPotez];
    if (!st || !crkovanje.kljuc || kljuc.some((v, k) => v !== crkovanje.kljuc[k])) {
      const na = new Set(st?.poteze || []);
      const oznake = crkovanje.oznake.filter((o) => o.poteze.every((p) => na.has(p)) && vOznaki(st, o) <= o.n);
      crkovanje = oznake.length ? { i: crkovanje.i, oznake, kljuc } : null;
      const opis = crkovanje ? crkovanje.oznake.map((o) => o.popravek).join("|") : "";
      if (ur.oder.dataset.crkovanje !== opis) ur.oder.dataset.crkovanje = opis;
    }
    if (!crkovanje) return;
    const cs = ur.cs;
    ur.transformacija(cs, crkovanje.i);
    cs.save();
    const temen = jePapirTemen();
    for (const o of crkovanje.oznake) {
      if (o.poteze.every((p) => ur.skrita(p))) continue;
      const b = okvirIzbora(o.poteze);
      const y = b.y1 + 2.5, a = 1.3, l = 4;
      cs.beginPath();
      cs.moveTo(b.x0, y);
      for (let x = b.x0, n = 0; x < b.x1; x += l / 2, n++) cs.lineTo(Math.min(x + l / 2, b.x1), y + (n % 2 ? a : -a));
      cs.lineWidth = Math.max(1.2, 1.2 / ur.kam.s);
      const barva = jeEpapir() ? "#000" : temen ? "#f87171" : "#dc2626";
      cs.strokeStyle = barva;
      cs.lineJoin = "round";
      cs.stroke();
      const v = Math.max(11, Math.min(18, 0.6 * (b.y1 - b.y0)));
      cs.font = `600 ${v}px sans-serif`; // jasna pisava: č in c, ž in z se ločita
      cs.textBaseline = "top";
      cs.lineWidth = 3;
      cs.strokeStyle = temen ? "rgba(15, 23, 42, 0.9)" : "rgba(255, 255, 255, 0.9)";
      cs.strokeText(o.popravek, b.x0, y + 3);
      cs.fillStyle = barva;
      cs.fillText(o.popravek, b.x0, y + 3);
    }
    cs.restore();
  }
  // število potez v okvirju vsake besede (seznam potez besed) na strani i ob pošiljanju preverjanja (AUDIT-305)
  const stejVBesedah = (i, besede) => besede.map((p) => (ur.strani[i] && p.length ? vOznaki(ur.strani[i], { okvir: okvirOznake(p) }) : 0));
  // oznake [{ poteze, popravek, n? }] na strani i (poteze so potezne te strani); prazen seznam ali null jih pobriše.
  // n = število potez v okvirju ob pošiljanju (stejVBesedah): beseda, popravljena med čakanjem (npr. strešica), ni označena.
  // Vrne popravke označenih besed (obvestilo našteje le te).
  function oznaciCrkovanje(i, oznake) {
    const st = ur.strani[i];
    crkovanje = null;
    let veljavne = [];
    if (oznake?.length && st) {
      const na = new Set(st.poteze);
      veljavne = oznake
        .filter((o) => o.poteze.length && o.poteze.every((p) => na.has(p)))
        .map((o) => ({ ...o, okvir: okvirOznake(o.poteze) }))
        .filter((o) => (o.n0 = vOznaki(st, o)) <= (Number.isInteger(o.n) ? o.n : Infinity))
        .map(({ n0, ...o }) => ({ ...o, n: n0 }));
      if (veljavne.length) crkovanje = { i, oznake: veljavne, kljuc: null };
    }
    ur.oder.dataset.crkovanje = "";
    ur.risiSvezo();
    return veljavne.map((o) => o.popravek);
  }
  return { risiCrkovanje, oznaciCrkovanje, stejVBesedah, spremembaPotez };
}
