// Popravi kratke slovenske besede v formulah že sestavljenih prevodov (server/vsebina/besede-formul.js):
//   node scripts/prevodi/besede-formul.mjs
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { besedeVPrevodu } from "../../server/vsebina/besede-formul.js";

const mapa = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..", "content", "prevodi", "en");
let n = 0;
for (const f of fs.readdirSync(mapa, { recursive: true })) {
  if (!f.endsWith(".md")) continue;
  const p = path.join(mapa, f);
  const s = fs.readFileSync(p, "utf8");
  const v = besedeVPrevodu(s);
  if (v !== s) (fs.writeFileSync(p, v), n++);
}
console.log(`popravljenih datotek: ${n}`);
