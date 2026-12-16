// Zgornja ocena vhodnih žetonov za rezervo stroška AI (server/poraba/meje-ai.js). Ločen modul brez uvoza claude.js:
// claude.js oceno potrebuje, meje-ai.js pa uvaža cene iz claude.js; prej sta se uvažala krožno (ARCH-002).
// Vsebina nespremenjena iz meje-ai.js.
import { SPLIT_MARKER } from "../instruktor/prompt.js";

// Modeli Claude 4.7 in novejši sprejmejo slike do 2576 px in največ 4784 žetonov (platform.claude.com, vision).
export const IMAGE_TOKENS = 4800;
export const MSG_OVERHEAD = 20; // oznake vlog in blokov
export const bytes = (s) => Buffer.byteLength(String(s ?? ""), "utf8");

// Zgornja meja vhodnih žetonov sporočil (bajti, slike po IMAGE_TOKENS).
export function messageTokens(messages) {
  let t = 0;
  for (const m of [].concat(messages || [])) {
    t += MSG_OVERHEAD;
    const content = typeof m?.content === "string" ? [{ type: "text", text: m.content }] : Array.isArray(m?.content) ? m.content : [];
    for (const b of content) {
      t += MSG_OVERHEAD;
      if (b?.type === "image" || b?.type === "document") t += IMAGE_TOKENS;
      else if (b?.type === "text") t += bytes(b.text);
      else t += bytes(JSON.stringify(b ?? ""));
    }
  }
  return t;
}
// Zgornja meja žetonov sistemskega prompta: stalni del (naša navodila) bajti / 2, del za učenca (ime, nastavitve) bajti.
export function systemTokens(system) {
  if (Array.isArray(system)) return system.reduce((t, b) => t + MSG_OVERHEAD + bytes(b?.text), 0);
  const s = String(system ?? "");
  const at = s.indexOf(SPLIT_MARKER);
  if (at === -1) return Math.ceil(bytes(s) / 2) + MSG_OVERHEAD;
  return Math.ceil(bytes(s.slice(0, at)) / 2) + bytes(s.slice(at)) + MSG_OVERHEAD;
}
