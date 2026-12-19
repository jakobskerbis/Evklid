// Use the original full 3D-world model in the calculator, without eager Three.js imports.
export const solidTitle = (t, lang = "sl") => /^sl(?:-|$)/i.test(lang) ? "Geometrijska telesa" : t("sc.tg.geo") + " · 3D";

export function createSolids(el, { t, locale }) {
  const title = document.createElement("h2");
  title.className = "folio-solids-title";
  title.textContent = solidTitle(t, locale?.());
  const status = document.createElement("p");
  status.className = "muted";
  status.setAttribute("role", "status");
  const launch = document.createElement("a");
  launch.className = "folio-solids-full";
  launch.textContent = t("a3.fullscreen");
  launch.href = "/3d#telesa?telo=piramida4&folio=1";
  launch.target = "_blank";
  launch.rel = "noopener";
  const head = document.createElement("div");
  head.className = "folio-solids-head";
  head.append(title, launch);
  const host = document.createElement("div");
  host.className = "folio-solids-host";
  el.append(head, status, host);

  const state = { telo: "piramida4", folio: "1" };
  let api = null, loading = false, failed = false, generation = 0;
  const visible = () => el.isConnected && el.getClientRects().length > 0 && el.clientWidth > 0;
  const remember = () => {
    const controls = api?.model?.nadzor || [];
    const control = (id) => controls.find((c) => c.id === id);
    const group = control("skupina")?.vrednost;
    const body = control(group === "platonova" ? "platon" : "telo")?.vrednost;
    if (group) state.skupina = group;
    if (body) state.telo = body;
    for (const c of controls) {
      if (["drsnik", "stikalo"].includes(c.tip) && (typeof c.vrednost === "number" || typeof c.vrednost === "boolean")) state[c.id] = c.vrednost;
    }
  };
  const dispose = () => {
    generation++;
    loading = false;
    if (!api) return;
    remember();
    api.unici();
    api = null;
    host.replaceChildren();
  };
  async function load() {
    if (!visible() || loading || api || failed) return;
    const token = ++generation;
    loading = true;
    status.hidden = false;
    status.textContent = t("a3.loading");
    let mount = null;
    try {
      if (!document.querySelector('link[href="/3d/3d.css"]')) {
        const css = document.createElement("link");
        css.rel = "stylesheet";
        css.href = "/3d/3d.css";
        document.head.append(css);
      }
      const [{ odpriModel }, mod] = await Promise.all([
        import("../3d/pregledovalnik.js"),
        import("../3d/modeli/matematika/telesa.js"),
      ]);
      if (token !== generation || !visible()) return;
      mount = document.createElement("div");
      host.replaceChildren(mount);
      api = odpriModel(mount, mod, { zacetek: { ...state } });
      status.hidden = true;
    } catch (error) {
      if (token !== generation) return;
      mount?.k3Pregled?.unici();
      host.replaceChildren();
      failed = true;
      status.hidden = false;
      status.replaceChildren();
      const p = document.createElement("span");
      p.textContent = t(error?.koda === "webgl" ? "a3.noWebgl" : "a3.loadError");
      const b = document.createElement("button");
      b.type = "button";
      b.className = "secondary small";
      b.textContent = t("a3.retry");
      b.onclick = () => { failed = false; load(); };
      status.append(p, " ", b);
    } finally {
      if (token === generation) loading = false;
    }
  }
  function resize() {
    if (!visible()) {
      if (api || loading) dispose();
      return;
    }
    if (!api && !loading && !failed) load();
    else api?.kit?.posodobiVelikost();
  }
  // Existing calculator roots stay mounted while hidden; other tool views detach.
  const observer = new ResizeObserver(resize);
  observer.observe(el);
  launch.addEventListener("click", () => {
    remember();
    launch.href = "/3d#telesa?" + new URLSearchParams(Object.entries(state).map(([k, v]) => [k, String(v)]));
  });
  return { resize };
}
