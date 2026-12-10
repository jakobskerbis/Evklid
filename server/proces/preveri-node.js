// Uvozi ga server/index.js PRVEGA (ESM izvede uvoze po vrsti): ob prenizki različici Node se strežnik ustavi z jasnim
// sporočilom, preden se izvede katerikoli drug modul (REV-SRV-004). Velja za Node od 22.13: ESM najprej poveže ves graf
// modulov, zato starejši Node (brez node:sqlite) pade že ob povezovanju z ERR_UNKNOWN_BUILTIN_MODULE, brez tega sporočila
// (strežnik se ne zažene niti takrat).
import { preveriNode } from "./razlicica-node.js";

const napaka = preveriNode();
if (napaka) {
  console.error(napaka);
  process.exit(1);
}
