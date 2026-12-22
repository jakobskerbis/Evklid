// Globok del v atlasu (j 22. 12. 2026, P2-4): zakrivajo() najde dele med kamero in izbranim delom.
import { test } from "node:test";
import assert from "node:assert/strict";
import * as THREE from "three";
import { kameraDrugje, zakrivajo } from "../../public/3d/atlas-globoko.js";

const del = (id, geo, x, y, z) => ({ row: { id }, geo, m: new THREE.Matrix4().makeTranslation(x, y, z) });
const kost = del("kost", new THREE.CylinderGeometry(0.02, 0.02, 0.4, 16, 40), 0, 0, 0);
const misica = del("misica", new THREE.BoxGeometry(0.2, 0.5, 0.02), 0, 0, 0.1); // pred kostjo
const zadaj = del("zadaj", new THREE.BoxGeometry(0.2, 0.5, 0.02), 0, 0, -0.1);
const ob = del("ob", new THREE.BoxGeometry(0.05, 0.5, 0.05), 0.3, 0, 0.1);
const zila = del("zila", new THREE.BoxGeometry(0.2, 0.06, 0.02), 0, 0.05, 0.1); // prekrije le majhen pas
const VSI = [misica, zadaj, ob, zila];
const idji = (s) => [...s].sort();

test("parts between the camera and the selected part are found, others are not", () => {
  assert.deepEqual(idji(zakrivajo(THREE, [kost], VSI, new THREE.Vector3(0, 0, 2))), ["misica", "zila"]);
  assert.deepEqual(idji(zakrivajo(THREE, [kost], VSI, new THREE.Vector3(0, 0, -2))), ["zadaj"], "from behind other parts are in front");
});

test("a part that is mostly visible changes nothing", () => {
  assert.deepEqual(idji(zakrivajo(THREE, [kost], [zadaj, ob, zila], new THREE.Vector3(0, 0, 2))), []);
  assert.deepEqual(idji(zakrivajo(THREE, [misica], [kost, zadaj, ob], new THREE.Vector3(0, 0, 2))), []);
});

test("a muscle in the cut-away half does not cover the bone", () => {
  const tockaVidna = (p) => p.z < 0.05;
  assert.deepEqual(idji(zakrivajo(THREE, [kost], VSI, new THREE.Vector3(0, 0, 2), { tockaVidna })), []);
});

test("an organ of many parts: covered as a whole", () => {
  const deli = Array.from({ length: 40 }, (_, i) => del(`d${i}`, new THREE.SphereGeometry(0.01, 8, 6), ((i % 8) - 4) * 0.02, (Math.floor(i / 8) - 2) * 0.05, 0));
  assert.deepEqual(idji(zakrivajo(THREE, deli, [misica, ob], new THREE.Vector3(0, 0, 2))), ["misica"]);
});

test("a geometry view with a draw range (BatchedMesh) uses only its own triangles", () => {
  const g = new THREE.BoxGeometry(0.2, 0.5, 0.02);
  g.setDrawRange(0, 0);
  assert.deepEqual(idji(zakrivajo(THREE, [kost], [del("prazen", g, 0, 0, 0.1)], new THREE.Vector3(0, 0, 2))), []);
});

test("recomputed after turning or a big zoom, not after a small move", () => {
  const k = (x, y, z) => ({ poz: new THREE.Vector3(x, y, z), c: new THREE.Vector3() });
  assert.equal(kameraDrugje(null, k(0, 0, 1)), true);
  assert.equal(kameraDrugje(k(0, 0, 1), k(0.05, 0, 1)), false);
  assert.equal(kameraDrugje(k(0, 0, 1), k(1, 0, 1)), true);
  assert.equal(kameraDrugje(k(0, 0, 1), k(0, 0, 2)), true);
});
