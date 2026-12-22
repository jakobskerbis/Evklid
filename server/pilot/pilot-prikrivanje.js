// Prikaz poteka preizkusa znanja v poročilu pilota brez posredno izračunljivih majhnih skupin (AUDIT-247,
// docs/pilot-prikrivanje.md). Skrbnik pozna udeležence, zato skupina z 1 do minGroup − 1 člani ne sme biti natančno
// izračunljiva iz vsega, kar poročilo pokaže: začeli, končali prvega, končali oba, odpadli, čakajo, okno skrajšano,
// velikosti zaprtih paketov po obliki (byForm, byOrder, shownPre, shownPaired) in število povabljenih. Pravila korakov
// tega ne zagotovijo sama (zgornje meje iz paketov in povabljenih se lahko ujamejo s spodnjimi), zato flowPublic
// preizkusi stopnje prikaza od najbolj podrobne naprej in vzame prvo, pri kateri nobena majhna skupina ni natančno
// določena (preverba prek vseh svetov, skladnih s prikazom: največ minGroup⁴ kombinacij oblik in parov).

// Število v korakih po minGroup (»10+«); pod pragom »< prag«, 0 ostane 0.
export const stepN = (n, minGroup) => (n === 0 ? 0 : n < minGroup ? `< ${minGroup}` : `${Math.floor(n / minGroup) * minGroup}+`);

export const HIDDEN = "–";
const cell = (shown, lo, hi) => ({ shown, lo, hi });
const stepCell = (n, m) => (n === 0 ? cell(0, 0, 0) : n < m ? cell(`< ${m}`, 1, m - 1) : cell(`${Math.floor(n / m) * m}+`, Math.floor(n / m) * m, Math.floor(n / m) * m + m - 1));
// »< prag« vključno z 0 (prazna skupina se ne loči od majhne) ali »≥ prag«.
const foldCell = (n, m) => (m <= 1 ? stepCell(n, m) : n >= m ? cell(`≥ ${m}`, m, Infinity) : cell(`< ${m}`, 0, m - 1));
const hidden = () => cell(HIDDEN, 0, Infinity);
const TRIO = ["dropped", "waiting", "cutByEnd"];

// Skupina osipa: od praga v korakih, pod njim »< prag« vključno z 0. Brez izjem, ki bi bile odvisne od vrednosti: če bi
// se 0 pokazala le, kadar ni majhne skupine, bi »< prag« izdal, da je vsaj ena skupina neprazna (učinek izbire).
const trioCell = (n, m) => (n >= m || m <= 1 ? stepCell(n, m) : cell(`< ${m}`, 0, m - 1));

// Stopnje prikaza od najbolj podrobne: 0 vse v korakih (pod pragom končanih prvega, kar je javno, so tudi pari »< prag«
// vključno z 0), 1 brez delitve osipa, 2 še brez parov, 3 nič.
function levels(t, m) {
  const small = t.pre > 0 && t.pre < m;
  const trio = Object.fromEntries(TRIO.map((k) => [k, trioCell(t[k], m)]));
  const base = { started: stepCell(t.started, m), nPre: stepCell(t.pre, m) };
  const paired = small ? foldCell(t.paired, m) : stepCell(t.paired, m);
  const none = Object.fromEntries(TRIO.map((k) => [k, hidden()]));
  return [
    { ...base, nPaired: paired, ...trio },
    { ...base, nPaired: paired, ...none },
    { ...base, nPaired: hidden(), ...none },
    { started: hidden(), nPre: hidden(), nPaired: hidden(), ...none },
  ];
}

// Možni razponi vseh skupin pri prikazu `d`, prek vseh svetov, skladnih z njim. ctx: minGroup, invited (število ali null),
// blocks { preA, preB, pairA, pairB } (velikosti zaprtih paketov, večkratniki minGroup), cutZero / waitZero (skrbnik ve,
// da je skupina prazna: brez šolskih licenc pred koncem pilota ni skrajšanih oken, po njem nihče ne čaka).
function ranges(d, ctx) {
  const m = ctx.minGroup;
  const inv = ctx.invited ?? Infinity;
  const b = ctx.blocks;
  const lo = Object.fromEntries(TRIO.map((k) => [k, d[k].lo]));
  const hi = Object.fromEntries(TRIO.map((k) => [k, d[k].hi]));
  if (ctx.cutZero) hi.cutByEnd = lo.cutByEnd = 0;
  if (ctx.waitZero) hi.waiting = lo.waiting = 0;
  const loSum = lo.dropped + lo.waiting + lo.cutByEnd;
  const hiSum = hi.dropped + hi.waiting + hi.cutByEnd;
  const R = {};
  const see = (q, a, z) => {
    const r = (R[q] ??= [Infinity, -Infinity]);
    if (a < r[0]) r[0] = a;
    if (z > r[1]) r[1] = z;
  };
  for (let preA = b.preA; preA < b.preA + m; preA++)
    for (let preB = b.preB; preB < b.preB + m; preB++) {
      const pre = preA + preB;
      if (pre < d.nPre.lo || pre > d.nPre.hi) continue;
      const sLo = Math.max(d.started.lo, pre);
      const sHi = Math.min(d.started.hi, inv);
      if (sLo > sHi) continue;
      for (let pairA = b.pairA; pairA < b.pairA + m && pairA <= preA; pairA++)
        for (let pairB = b.pairB; pairB < b.pairB + m && pairB <= preB; pairB++) {
          const paired = pairA + pairB;
          if (paired < d.nPaired.lo || paired > d.nPaired.hi) continue;
          const sum = pre - paired;
          if (sum < loSum || sum > hiSum) continue;
          see("pre", pre, pre);
          see("paired", paired, paired);
          see("sum", sum, sum);
          see("started", sLo, sHi);
          see("unfinished", sLo - pre, sHi - pre); // začeli, prvega niso končali
          if (ctx.invited != null) see("notStarted", inv - sHi, inv - sLo);
          for (const k of TRIO) {
            const a = Math.max(lo[k], sum - (hiSum - hi[k]));
            const z = Math.min(hi[k], sum - (loSum - lo[k]));
            if (a <= z) see(k, a, z);
          }
        }
    }
  return R;
}

// Majhna skupina (1 do minGroup − 1) je določena, če ima pri prikazu samo eno možno vrednost. Cela skupina povabljenih
// ali začetih (nihče ni začel, nihče ni končal prvega) ni izjema od pravila 0: pove le, da so vsi v istem stanju, kar
// pokaže že 0 v drugi vrstici.
const pinnedSmall = (R, m, invited) =>
  Object.entries(R).some(([q, [a, z]]) => a === z && a > 0 && a < m && !(q === "notStarted" && a === invited) && !(q === "unfinished" && R.started?.[0] === R.started?.[1] && R.started[0] === a));

// Izbira stopnje ne sme povedati ničesar o skritih številih (sicer bi npr. »–« pomenil »podrobnejša stopnja je pri tem
// svetu odpovedala«). Zato je vsaka odločitev odvisna samo od tega, kar pokaže tudi manj podrobna stopnja:
// - stopnja 3 (nič) samo od ctx: če bi stopnja 2 v katerem koli svetu s tem ctx določila majhno skupino;
// - stopnja 2 ali podrobneje samo od prikaza stopnje 2 (začeli, končali prvega): podrobneje, če je stopnja 1 varna v
//   VSEH svetovih s tem prikazom;
// - stopnja 0 ali 1 samo od prikaza stopnje 1 (še končali oba): 0, če je stopnja 0 varna v vseh svetovih s tem prikazom.
// Varno pomeni: pri prikazu te stopnje (prek vseh svetov, skladnih z njim) ni določena nobena majhna skupina.
const memo = new Map();
const remember = (key, fn) => {
  if (!memo.has(key)) {
    if (memo.size > 5000) memo.clear();
    memo.set(key, fn());
  }
  return memo.get(key);
};

// Predstavniki vseh svetov, skladnih s prikazom `d` (started, nPre in po potrebi nPaired) in ctx: po en svet za vsak
// različen prikaz (začeli po korakih, pari po obliki, skupine osipa po razredih prikaza), visit(t) za vsakega.
function eachWorld(d, ctx, withPaired, visit) {
  const m = ctx.minGroup;
  const inv = ctx.invited ?? Infinity;
  const b = ctx.blocks;
  const pairs = new Set();
  for (let preA = b.preA; preA < b.preA + m; preA++)
    for (let preB = b.preB; preB < b.preB + m; preB++) {
      const pre = preA + preB;
      if (pre < d.nPre.lo || pre > d.nPre.hi || Math.max(d.started.lo, pre) > Math.min(d.started.hi, inv)) continue;
      for (let pairA = b.pairA; pairA < b.pairA + m && pairA <= preA; pairA++)
        for (let pairB = b.pairB; pairB < b.pairB + m && pairB <= preB; pairB++) {
          const paired = pairA + pairB;
          if (!withPaired || (paired >= d.nPaired.lo && paired <= d.nPaired.hi)) pairs.add(`${pre}|${paired}`);
        }
    }
  for (const key of pairs) {
    const [pre, paired] = key.split("|").map(Number);
    const sHi = Math.min(d.started.hi, inv);
    // Začeli: en predstavnik na korak (prikaz je odvisen samo od koraka); brez meje do 3 korake naprej.
    const starts = [];
    for (let st = Math.max(d.started.lo, pre); st <= Math.min(sHi, pre + 3 * m); st = (Math.floor(st / m) + 1) * m) starts.push(st);
    if (Number.isFinite(sHi) && sHi > pre + 3 * m && sHi >= d.started.lo) starts.push(sHi);
    const sum = pre - paired;
    // Razredi prikaza skupine osipa (trioCell): [0, m − 1], nato [k·m, k·m + m − 1]; znana ničla samo [0, 0].
    const classes = (zero) => {
      if (zero) return [[0, 0]];
      const out = [[0, Math.min(m - 1, sum)]];
      for (let k = m; k <= sum; k += m) out.push([k, Math.min(k + m - 1, sum)]);
      return out;
    };
    const D = classes(false);
    const W = classes(ctx.waitZero);
    const C = classes(ctx.cutZero);
    for (const [dl, dh] of D)
      for (const [wl, wh] of W)
        for (const [cl, ch] of C) {
          if (sum < dl + wl + cl || sum > dh + wh + ch) continue;
          const dropped = Math.max(dl, sum - wh - ch);
          const waiting = Math.max(wl, sum - dropped - ch);
          const cutByEnd = sum - dropped - waiting;
          for (const started of starts) visit({ started, pre, paired, dropped, waiting, cutByEnd });
        }
  }
}

// Ali je stopnja L varna v vseh svetovih, skladnih s prikazom d.
function safeEverywhere(d, ctx, withPaired, L) {
  const m = ctx.minGroup;
  const seen = new Set();
  let ok = true;
  eachWorld(d, ctx, withPaired, (t) => {
    if (!ok) return;
    const shown = levels(t, m)[L];
    const k = Object.values(shown).map((c) => c.shown).join("|");
    if (seen.has(k)) return;
    seen.add(k);
    if (pinnedSmall(ranges(shown, ctx), m, ctx.invited)) ok = false;
  });
  return ok;
}

function chooseLevel(t, ctx) {
  const m = ctx.minGroup;
  const all = levels(t, m);
  const c = JSON.stringify(ctx);
  // Stopnja 3: samo od ctx (vse vrednosti začetih in končanih prvega, ki jih ctx dopušča).
  const anyStep = { started: cell(null, 0, Infinity), nPre: cell(null, 0, Infinity) };
  const level3 = remember(`3|${c}`, () => !safeEverywhere(anyStep, ctx, false, 2));
  if (level3) return 3;
  const s2 = [all[2].started.shown, all[2].nPre.shown].join("|");
  if (!remember(`2|${s2}|${c}`, () => safeEverywhere(all[2], ctx, false, 1))) return 2;
  const s1 = `${s2}|${all[1].nPaired.shown}`;
  return remember(`1|${s1}|${c}`, () => safeEverywhere(all[1], ctx, true, 0)) ? 0 : 1;
}

// t: { started, pre, paired, dropped, waiting, cutByEnd } (dropped + waiting + cutByEnd = pre − paired).
export function flowPublic(t, ctx) {
  const i = chooseLevel(t, ctx);
  return { ...Object.fromEntries(Object.entries(levels(t, ctx.minGroup)[i]).map(([k, c]) => [k, c.shown])), flowLevel: i };
}
