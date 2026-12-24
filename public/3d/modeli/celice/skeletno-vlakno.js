// zasnova
import { videzCelic, BARVE as B } from "../../celice-videz.js";
import { orodja, BARVE_M as C, L0, L1 } from "../../celice-skeletno/orodja.js";
import { prikazVlakno } from "../../celice-skeletno/vlakno.js";
export const info = {
  id: "celica-skeletno-misicno-vlakno", naslov: "Skeletno mišično vlakno", podrocje: "celice", predmet: "BIO", opis: "x", poskusi: "y",
  merilo: { m: 100e-6, oznaka: "100 µm" },
};
export function zgradi(THREE, ctx = {}) {
  const hi = ctx.kakovost !== "nizka", group = new THREE.Group(), odpad = [];
  const V = videzCelic(THREE, { hi, odpad }), T = orodja(THREE, { hi, odpad });
  const krc = { L: L0, s: 1, B: Object.fromEntries([["z", C.Z], ["m", C.M], ["h", C.H], ["a", C.A], ["i", C.I]].map(([k, b]) => [k, T.hex(b)])) };
  const P = prikazVlakno(THREE, V, T, { hi, B, krc });
  const U = 1 / 50; const kos = new THREE.Group(); kos.scale.setScalar(U); kos.position.set(-0.015, 0.1, 0.14); kos.rotation.z=0.1; kos.add(P.G); group.add(kos);
  group.updateMatrixWorld(true);
  const deli = Object.entries(P.deli).map(([id, [meshes, t]]) => ({ id, ime: id, opis: "opis opis opis opis", barva: "#ffaa88", meshes, tocka: P.G.localToWorld((typeof t === "function" ? t() : t).clone()).toArray() }));
  V.poliraj(group, deli, { jedra: { tex: "zrna", rf: 3, k: 1 }, mitohondriji: { tex: "gube", rf: 6 }, sarkoplazma: { tex: "fino", rf: 2 }, miofibrile: { tex: "vlakna", rf: 4, k: 0.5, ton: 0.3 }, "bazalna-lamina": { tex: "vlakna", rf: 2, k: 0.8 }, "sosednje-vlakno": { tex: "vlakna", rf: 2, k: 0.4 }, "sarkoplazemski-retikulum": { tex: "fino", rf: 6 } });
  return { group, deli, nadzor: [V.barveUcbenika(deli, {}), { tip: "drsnik", id: "krcenje", oznaka: "Krčenje", min: 0, max: 1, korak: 0.01, vrednost: 0, ob: (v) => { krc.L = L0 + (L1 - L0) * v; krc.s = krc.L / L0; P.krci.forEach((f) => f(krc.s)); P.G.scale.set(krc.s, 1 / Math.sqrt(krc.s), 1 / Math.sqrt(krc.s)); } }], oder: "celica", pogled: [0.42, 0.34, 0.84], dispose() {} };
}
