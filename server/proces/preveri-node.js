// Uvozi ga server/index.js PRVEGA (ESM izvede uvoze po vrsti): ob prenizki različici Node se strežnik ustavi z jasnim
// sporočilom, preden se naloži karkoli drugega (REV-SRV-004).
import { preveriNode } from "./razlicica-node.js";

const napaka = preveriNode();
if (napaka) {
  console.error(napaka);
  process.exit(1);
}
