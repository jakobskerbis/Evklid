// Graf v rešitvi skenirane naloge (public/scan/scan.js drawGraph). Ločeno, da ga test nariše v pravem brskalniku.
import { GraphView } from "../graph/plot.js";
import { buildModel, emptyState } from "../graph/model.js";

// Neenačba z eno neznanko x (x² − 4 < 0; j 3. 12. 2026): rešitev je obarvan del grafa na intervalih, kot v grafičnem
// kalkulatorju (#1327), ne navpičen pas čez ves graf. True, ko ima rešitev intervale na osi x in je besedilo naloge
// neenačba, ki jo kalkulator nariše tako (strani so funkcije x). Drugače (1 < x < 4, y, sistem) ostane pas.
export function neenacbaNaGrafu(text, oznaka) {
  if (!oznaka?.intervals?.length || !/[<>≤≥]/.test(String(text || "")))
    return false;
  try {
    const st = emptyState();
    st.items = [{ id: "n", type: "expr", text: String(text).trim(), color: 0 }];
    const o = buildModel(st).items.find((i) => i.id === "n");
    return !!(o && !o.error && o.xOnly);
  } catch {
    return false;
  }
}

// Izrazi za »Odpri v kalkulatorju«: krivulja in pri neenačbi še neenačba sama (kalkulator obarva del grafa).
export const izraziZaKalkulator = (exprs, text, oznaka) =>
  neenacbaNaGrafu(text, oznaka) ? [...exprs, String(text).trim()] : exprs;

/** Nariše graf v host; vrne GraphView. hooks: label, fmt, axisFmt (kot v kalkulatorju), aria. */
export function narisiGraf(host, g, oznaka, text, hooks = {}) {
  const state = emptyState();
  const delGrafa = neenacbaNaGrafu(text, oznaka);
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
  // Majhen graf v rešitvi: dotik med pomikanjem strani ne pusti označene točke na krivulji (»(2,116; 0,477)« čez
  // krožec rešitve; j 3. 12. 2026). Točka sledenja se kaže, dokler se prsta ne dvigne; označene posebne točke ostanejo.
  const pocisti = () =>
    queueMicrotask(() => {
      const prej = view.shown.length;
      view.shown = view.shown.filter((p) => p.type);
      if (view.trace || view.shown.length !== prej) {
        view.trace = null;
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
      { id: "n", type: "expr", text: String(text).trim(), color: 0 },
    ];
    model = buildModel(state);
    view.hooks.oznaka = null;
  }
  view.draw();
  return view;
}
