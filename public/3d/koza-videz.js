// Videz plasti kože v atlasu telesa. Koža je prosojna lupina, skozi katero se vidi notranjost. Področja kože se ob
// robovih prekrivajo, zato se najprej vpiše samo globina in nato barva najbližje ploskve: brez svetlih črt na stikih.
// Oči spadajo k živčevju (svoj prenos), zato dobita koža in plast mišic preprosti zrkli, da očesni votlini nista prazni.
// Pravi očesi ju nadomestita, ko je prikazano živčevje.
import { THREE } from "./scena.js";

const OKO_KOZE = "Orbital region", OKO_MISIC = "Orbital part of orbicularis oculi"; // del, s katerim je zrklo vidno
const R_ZRKLA = 0.0119; // m; beločnica modela ima polmer okrog 12 mm

// Lasje in oči se rišejo za kožo: kar je za obrazom (zatilje, zrklo pod veko), skrije globina kože.
export function urediKozo(bm, vrstice, material) {
  if (bm.material.userData.razred === "lasje") bm.renderOrder = 6;
  if (vrstice && Object.values(bm.userData).some((d) => d?.row?.id === `${OKO_MISIC}.r`)) dodajOci(bm, vrstice, material("zrklo"), OKO_MISIC); // neprosojno: prosojne se rišejo ločeno, ko so mišice skrite (scena.js)
  if (bm.material.userData.razred !== "koza") return;
  if (vrstice) dodajOci(bm, vrstice, material("oko"), OKO_KOZE);
  bm.renderOrder = 5; // za drugimi prosojnimi tkivi, ki jih sicer globina kože skrije
  const globina = new THREE.MeshBasicMaterial({ colorWrite: false, polygonOffset: true, polygonOffsetFactor: 1, polygonOffsetUnits: 1 });
  const pred = bm.onBeforeRender; // BatchedMesh tu pripravi seznam vidnih delov
  bm.onBeforeRender = function (renderer, prizor, kamera, geometrija, material, skupina) {
    pred.call(this, renderer, prizor, kamera, geometrija, material, skupina);
    if (material !== this.material || !material.transparent || !material.depthWrite) return;
    globina.clippingPlanes = material.clippingPlanes;
    globina.side = material.side;
    this.modelViewMatrix.multiplyMatrices(kamera.matrixWorldInverse, this.matrixWorld);
    renderer.renderBufferDirect(kamera, prizor, geometrija, globina, this, skupina);
  };
}

// Zrkli kot otroka skupine kože ali mišic; vidni sta z očesnim področjem (krožno mišico) svoje strani in se z njim razmikata (osveziOci). Smer oglišča gre v barvo oglišč za vzorec šarenice.
function dodajOci(bm, vrstice, material, podrocje) {
  const g = new THREE.SphereGeometry(R_ZRKLA, 40, 28);
  const N = g.attributes.normal;
  const c = new Float32Array(N.count * 4).fill(1);
  for (let i = 0; i < N.count; i++) for (let k = 0; k < 3; k++) c[i * 4 + 1 + k] = N.array[i * 3 + k] * 0.5 + 0.5;
  g.setAttribute("color", new THREE.BufferAttribute(c, 4));
  for (const stran of ["r", "l"]) {
    const r = vrstice.get(`Sclera.${stran}`);
    if (!r) continue;
    const oko = new THREE.Mesh(g, material);
    oko.userData.podrocje = `${podrocje}.${stran}`;
    oko.userData.c = new THREE.Vector3(r.c[0], r.c[1], r.c[2] - 0.0009);
    oko.position.copy(oko.userData.c);
    oko.renderOrder = 6;
    // zrklo ni struktura te plasti: v koži gre klik na veko ali mimo, v mišicah (neprosojno) pa na krožno mišico okoli njega
    if (podrocje === OKO_KOZE) oko.raycast = () => {};
    else (oko.userData.zid = oko.userData.podrocje), (oko.raycast = (zarek, zadetki) => { if (oko.visible) THREE.Mesh.prototype.raycast.call(oko, zarek, zadetki); });
    bm.add(oko);
  }
}

// Nadomestno zrklo je neprosojno, zato se umakne pravemu očesu (živčevje) in vsemu, kar je izbrano za kožo: takrat je
// očesno področje steklo (atlas-globoko.js). Izbrana skupina »Predeli obraza« ni steklo in oči ostanejo.
const DELI_OCESA = ["Sclera", "Cornea", "Iris", "Lens", "Vitreous body", "Retina"];
export function osveziOci(deli, viden, globoko) {
  const steklo = new Set(globoko.stekleni);
  const zrkla = [OKO_KOZE, OKO_MISIC].flatMap((ime) => (deli.get(`${ime}.r`)?.batch.children || []).filter((o) => o.userData.podrocje));
  const vidna = new Set(); // eno zrklo na stran: kožno ima prednost pred mišičnim
  for (const o of zrkla) {
    const d = deli.get(o.userData.podrocje);
    if (!d) continue;
    const pravo = DELI_OCESA.some((ime) => {
      const p = deli.get(`${ime}.${d.row.stran}`);
      return p && viden(p);
    });
    o.visible = viden(d) && !pravo && !steklo.has(d.row.id) && !vidna.has(d.row.stran);
    if (o.visible) vidna.add(d.row.stran);
    o.position.setFromMatrixPosition(d.m).sub(new THREE.Vector3().setFromMatrixPosition(d.m0)).add(o.userData.c);
  }
}
