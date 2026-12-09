#!/usr/bin/env node
// Lažni »python« za test/preverjanje/racun-log.test.js (AUDIT-118): namesto SymPy vrne, kaj je prejel. Vsaka zahteva dobi
// ok false in »why« z ukazom, argumenti in izpisom, kot ga piše SymPy (log je tam naravni), da test brez Pythona vidi,
// kaj je šlo v worker in kaj je server/racun.js naredil z odgovorom.
import { createInterface } from "node:readline";

process.stdout.write(JSON.stringify({ ready: true }) + "\n");
for await (const vrstica of createInterface({ input: process.stdin })) {
  let req;
  try {
    req = JSON.parse(vrstica);
  } catch {
    continue;
  }
  const why = `${req.op}: ${req.args.join(" | ")} ; sympy: pravilno je log(2)/log(10)`;
  process.stdout.write(JSON.stringify({ id: req.id, ok: false, why }) + "\n");
}
