// Graf v rešitvi skenirane naloge (public/scan/scan.js drawGraph). Ločeno, da ga test nariše v pravem brskalniku.
import { GraphView } from "../graph/plot.js";
import { buildModel, emptyState } from "../graph/model.js";

// Neenačba z eno neznanko x (x² − 4 < 0; j 3. 12. 2026): rešitev je obarvan del grafa na intervalih, kot v grafičnem
// kalkulatorju (#1327), ne navpičen pas čez ves graf. Neenačbo sestavimo iz narisane krivulje y = f(x) (rešilnik jo
// prenese na obliko f(x) ⋚ 0, npr. x² < 4 → y = x² − 4), da je obarvan del res na narisani krivulji. Vrne »f ⋚ 0« ali
// null, ko ostane prejšnja oznaka (pas in krožci na osi): več krivulj, osamljena točka ali luknja (x ≠ −1), krajišče, ki
// ni ničla f (pol, meja območja), mešani krajišči (≤ in <) ali predznak f, ki se z rešitvijo ne ujema.
export function neenacbaNaGrafu(g, oznaka) {
  const ivs = oznaka?.intervals;
  const m = /^\s*y\s*=\s*(.+)$/.exec(g?.exprs?.length === 1 ? g.exprs[0] : "");
  if (!m || !ivs?.length || ivs.some((iv) => iv.point != null)) return null;
  const konci = ivs.flatMap((iv) =>
    [
      iv.lo != null && [iv.lo, iv.loClosed],
      iv.hi != null && [iv.hi, iv.hiClosed],
    ].filter(Boolean),
  );
  const xs = konci.map(([x]) => x);
  if (
    new Set(xs).size !== xs.length ||
    new Set(konci.map(([, c]) => !!c)).size > 1
  )
    return null;
  const zaprto = !!konci[0]?.[1];
  try {
    const f = vrstica(`${m[1]} < 0`)?.sides?.[0];
    if (
      !f ||
      !xs.every(
        (x) =>
          Number.isFinite(x) &&
          Math.abs(f(x)) <= 1e-9 * Math.max(1, Math.abs(x)),
      )
    )
      return null;
    const sred = (lo, hi) =>
      lo == null && hi == null
        ? 0
        : lo == null
          ? hi - 1
          : hi == null
            ? lo + 1
            : (lo + hi) / 2;
    const urejeni = [...ivs].sort(
      (a, b) => (a.lo ?? -Infinity) - (b.lo ?? -Infinity),
    );
    const znak = Math.sign(f(sred(urejeni[0].lo, urejeni[0].hi)));
    if (!znak) return null;
    // predznak f na gosti mreži okoli koncev se ujema z rešitvijo: v intervalih znak, zunaj njih nasprotni
    const v = (x) =>
      urejeni.some(
        (iv) => (iv.lo == null || x > iv.lo) && (iv.hi == null || x < iv.hi),
      );
    const [a0, b0] = xs.length ? [Math.min(...xs), Math.max(...xs)] : [0, 0];
    const rob = Math.max(10, b0 - a0);
    for (let i = 0; i <= 600; i++) {
      const x = a0 - rob + ((b0 - a0 + 2 * rob) * i) / 600;
      if (xs.some((k) => Math.abs(x - k) < 1e-6 * Math.max(1, Math.abs(k))))
        continue;
      const y = f(x);
      if (!Number.isFinite(y) || Math.sign(y) !== (v(x) ? znak : -znak))
        return null;
    }
    const text = `${m[1]} ${znak < 0 ? (zaprto ? "<=" : "<") : zaprto ? ">=" : ">"} 0`;
    return vrstica(text)?.xOnly ? text : null;
  } catch {
    return null;
  }
}
function vrstica(text) {
  const st = emptyState();
  st.items = [{ id: "n", type: "expr", text, color: 0 }];
  const o = buildModel(st).items.find((i) => i.id === "n");
  return o && !o.error ? o : null;
}

// Izrazi za »Odpri v kalkulatorju«: krivulja in pri neenačbi še neenačba (kalkulator obarva del grafa).
export function izraziZaKalkulator(g, oznaka) {
  const n = neenacbaNaGrafu(g, oznaka);
  return n ? [...g.exprs, n] : g.exprs;
}

/** Nariše graf v host; vrne GraphView. hooks: label, fmt, axisFmt (kot v kalkulatorju), aria. */
export function narisiGraf(host, g, oznaka, hooks = {}) {
  const state = emptyState();
  const delGrafa = neenacbaNaGrafu(g, oznaka);
  state.items = g.exprs.map((t, i) => ({
    id: `s${i}`,
    type: "expr",
    text: t,
    color: i,
  }));
  let model = buildModel(state);
  const view = new GraphView(host, {
    getState: () => state,
    getModel: () => model,
    ...hooks,
    oznaka,
  });
  // Majhen graf v rešitvi: dotik s prstom (pogosto med pomikanjem strani) ne pusti na grafu ničesar: ne točke s
  // koordinatami (»(2,116; 0,477)« čez krožec pri 2; j 3. 12. 2026) ne izbrane krivulje s posebnimi točkami (siva pika
  // v praznem krožcu bi bila videti kot poln krožec). Med dotikom se kažejo kot prej; za raziskovanje »Odpri v kalkulatorju«.
  // Z miško (računalnik) ostane kot v kalkulatorju: klik na krivuljo pusti napis s koordinatami.
  const pocisti = (e) =>
    e.pointerType !== "mouse" &&
    queueMicrotask(() => {
      if (view.pointers.size) return;
      if (view.trace || view.shown.length || view.selected) {
        view.trace = null;
        view.shown = [];
        view.selected = null;
        view.draw();
      }
    });
  view.canvas.addEventListener("pointerup", pocisti);
  view.canvas.addEventListener("pointercancel", pocisti);
  // pogled kot prej (krivulja in konci intervalov), nato rešitev kot odebeljen del krivulje v isti barvi namesto pasu
  const v = view.fitBounds?.();
  if (v) state.view = v;
  if (delGrafa) {
    state.items = [
      ...state.items,
      { id: "n", type: "expr", text: delGrafa, color: 0 },
    ];
    model = buildModel(state);
    view.hooks.oznaka = null;
  }
  view.draw();
  return view;
}
