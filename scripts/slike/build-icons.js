// Iz paketa lucide-static zgradi public/icons.js z ikonami, ki jih uporablja vmesnik.
//   node scripts/slike/build-icons.js
import fs from "node:fs";
import path from "node:path";

const NAMES = [
  "map", "compass", "repeat", "clipboard-check", "zap", "message-circle", "chart-column", "settings", "user",
  "star", "flame", "check", "x", "lock", "pencil", "keyboard", "eraser", "undo-2", "trash-2", "plus", "eye",
  "camera", "send", "arrow-left", "arrow-right", "lightbulb", "trophy", "target", "puzzle", "book-open",
  "sparkles", "circle-help", "menu", "chevron-right", "graduation-cap", "play", "rotate-ccw", "gift", "award",
  "calendar", "info", "search", "users", "circle-check", "circle-x", "bot", "trending-up", "download", "flask-conical", "monitor-play", "refresh-cw", "medal", "timer", "skip-forward", "flag",
  "sigma", "speech", "sun", "moon", "sun-moon", "palette", "dices", "paintbrush", "mic", "square", "circle-arrow-up", "party-popper", "globe", "wifi-off", "cloud-upload", "feather", "message-square-heart",
  "library", "file-text", "list-checks", "external-link", "notebook-pen", "bell",
  // znanstveni kalkulator in enote
  "calculator", "atom", "ruler", "arrow-left-right",
  // grafični kalkulator
  "chart-spline", "square-function", "zoom-in", "zoom-out", "house", "maximize", "maximize-2", "minimize-2", "image-down", "save",
  "folder-open", "ellipsis-vertical", "pause", "table", "sliders-horizontal", "copy", "chevron-down", "delete", "corner-down-left",
  "wrench", "text", "redo-2", "activity", "chart-area", "flower", "infinity", "spline", "circle",
  // namestitev aplikacije
  "share", "square-plus", "smartphone",
  // kartice za ponavljanje
  "layers",
  // igre
  "gamepad-2", "volume-2", "volume-x", "heart",
  // števec porabe AI (samo skrbnik)
  "wallet",
  // meni profila (ime zgoraj desno)
  "user-plus", "log-out",
  // urnik
  "bell", "calendar-days", "calendar-clock", "link",
  // kotiček zanimanj
  "newspaper", "pin", "pin-off",
  // igre: zaklenjene igre in gradnja
  "unlock", "castle",
  // igre v slogu mobilnih iger (public/games/fun.js)
  "chef-hat", "car", "paw-print", "shopping-basket", "grid-2x2", "cherry", "droplet", "bomb", "blocks", "gem", "spade", "joystick", "venetian-mask",
  // igre, v katerih odgovor narediš sam (public/games/produce.js, produce2.js)
  "ruler-dimension-line", "train-front", "key-round", "arrow-up-narrow-wide",
  // skeniranje nalog (public/scan/)
  "scan-line", "scan-text", "badge-check", "image",
  // kovanci (igre, zbirke)
  "coins",
  // 3D atlas in modeli (public/3d/)
  "ellipsis", "eye-off", "scissors", "box", "bone", "rotate-3d", "focus",
  // varnostni odgovor (public/nujno.js): gumbi za klic
  "phone",
];
const dir = path.join("node_modules", "lucide-static", "icons");
const out = {};
for (const n of NAMES) {
  const svg = fs.readFileSync(path.join(dir, `${n}.svg`), "utf8");
  out[n] = svg.slice(svg.indexOf(">", svg.indexOf("<svg")) + 1, svg.lastIndexOf("</svg>")).replace(/\s*\n\s*/g, "").trim();
}
// Lastne ikone (ista mreža 24 × 24, currentColor).
// »kristal«: logotip v aplikaciji, kristal kuhinjske soli (kocka v poševni projekciji, izmenično veliki in mali ioni,
// skriti robovi črtkano; j 2026-11-04). Polna različica istega znaka je ikona za namestitev in favicon (scripts/slike/logotip.cjs).
const CUSTOM = {
  kristal:
    '<path d="M8.5 15.5V3.5M8.5 15.5h12M8.5 15.5l-5 5" stroke-width="1" stroke-dasharray="1.2 1.2" opacity=".55" /><path d="M3.5 8.5h12v12h-12zM8.5 3.5h12v12M3.5 8.5l5-5M15.5 8.5l5-5M15.5 20.5l5-5" stroke-width="1.5" /><circle cx="8.5" cy="15.5" r="2.2" fill="currentColor" stroke="none" opacity=".35" /><circle cx="3.5" cy="8.5" r="2.5" fill="currentColor" stroke="none" /><circle cx="15.5" cy="20.5" r="2.5" fill="currentColor" stroke="none" /><circle cx="20.5" cy="3.5" r="2.5" fill="currentColor" stroke="none" /><circle cx="15.5" cy="8.5" r="1.65" fill="currentColor" stroke="none" /><circle cx="3.5" cy="20.5" r="1.65" fill="currentColor" stroke="none" /><circle cx="8.5" cy="3.5" r="1.65" fill="currentColor" stroke="none" /><circle cx="20.5" cy="15.5" r="1.65" fill="currentColor" stroke="none" />',
};
Object.assign(out, CUSTOM);
const js = `// Ikone Lucide (ISC licenca, https://lucide.dev) in lastne (CUSTOM). Ustvarjeno s scripts/slike/build-icons.js.
const P = ${JSON.stringify(out, null, 0).replace(/","/g, '",\n  "')};

// Zgodovinski slogi (public/theme.js → ERAS[slog].icons) imajo svoje ikone obdobja v public/eras/<slog>/ikone.json
// (scripts/slike/ikone-obdobij.js): { map: { ime: ikona obdobja }, svg: { ikona obdobja: vsebina } }. theme.js jih začne
// nalagati že v <head>; ko pridejo ali ko se slog zamenja (dogodek evklid:era), se že izrisane ikone zamenjajo same.
let ERA = null;
const body = (name) => (ERA && ERA.svg[ERA.map[name]]) || (P[name] ? ploskev(name) + P[name] : "");

// Dvobarvne ikone (slog Čist, public/videz.css → »Ikone«): pod črto leži ploskev, malo zamaknjena kot barvni odtis v
// Byrnovih Elementih. Številka pove, kateri del risbe je ploskev; »c« je krog, »r« pravokotnik (kjer risba ni sklenjena).
// Privzeto je nevidna (fill="none"); barvo --ik2 ji da videz.css samo tam, kjer je ikona nosilec pomena.
const PLOSKVE = {
  map: 0, compass: 1, "clipboard-check": "r5 5 14 16", zap: 0, "message-circle": "c12 12 9", settings: 1, user: 1, users: 3, star: 0, flame: 0,
  lock: 0, pencil: 0, camera: 0, lightbulb: "c12 8 6", trophy: 4, target: 1, puzzle: 0, "book-open": 1, sparkles: 0, "graduation-cap": 0,
  play: 0, gift: 3, award: 1, calendar: "r3 9 18 12", "calendar-days": "r3 9 18 12", "calendar-clock": 5, bot: 1, "flask-conical": "p6.4 15h11.2l2.4 5-1.5 2H5.5L4 20z",
  medal: 4, timer: 2, flag: 0, layers: 0, "gamepad-2": 4, gem: 1, calculator: "r8 5 8 3", atom: 0, ruler: 0, palette: 4, library: "r4 4 4 16",
  "file-text": 0, "list-checks": "r3 4 6 6", newspaper: 3, wallet: "r3 7 18 13", "scan-line": "r3 12 18 9", "scan-text": "r6 6 12 12", "chart-spline": "c17 7 3",
  "chart-column": "r11 5 4 12", table: "r3 3 18 6", box: "p3.3 7 12 12v10l-8-4.6-.7-1.4z", "monitor-play": 3, globe: 0, keyboard: 8, "circle-help": 0, "message-square-heart": 0,
  repeat: "c12 12 5", heart: 0, image: 1, castle: 6, "square-function": 0, sigma: "p6 4h12v4L12 12z", "notebook-pen": "r5 4 14 16", bell: 1, "trending-up": "p2 17l6.500-6.500 5 5L22 7v12H2z", search: 1,
};
function ploskev(name) {
  const k = PLOSKVE[name];
  if (k === undefined) return "";
  let del = "";
  if (typeof k === "number") del = (P[name].match(/<(?:path|rect|circle|polygon)[^>]*>/g) || [])[k] || "";
  else {
    const v = k.slice(1).split(" ");
    if (k[0] === "c") del = \`<circle cx="\${v[0]}" cy="\${v[1]}" r="\${v[2]}" />\`;
    else if (k[0] === "r") del = \`<rect x="\${v[0]}" y="\${v[1]}" width="\${v[2]}" height="\${v[3]}" />\`;
    else del = \`<path d="M\${k.slice(1)}" />\`;
  }
  return del && del.replace(/^<(\\w+)/, '<$1 class="i2" stroke="none" fill="none"');
}

export function icon(name, cls = "") {
  return \`<svg class="i \${cls}" data-i="\${name}" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">\${body(name)}</svg>\`;
}

// Zamenja <i data-icon="ime"></i> v HTML z ikonami.
export function hydrateIcons(root = document) {
  root.querySelectorAll("i[data-icon]").forEach((el) => {
    el.outerHTML = icon(el.dataset.icon, el.className);
  });
}

// Ikona inštruktorja v mehurčkih (style.css → .msg.assistant::after) je maska iz ikone »sparkles« obdobja.
function tutorMark() {
  const root = document.documentElement;
  const svg = ERA && ERA.svg[ERA.map.sparkles];
  if (!svg) return root.removeAttribute("data-tutor-ic"), root.style.removeProperty("--tutor-ic");
  const file = \`<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="#000" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">\${svg}</svg>\`;
  root.style.setProperty("--tutor-ic", \`url("data:image/svg+xml,\${encodeURIComponent(file)}")\`);
  root.setAttribute("data-tutor-ic", "");
}

async function useEra(id) {
  const set = (id && (await window.STEMTheme?.iconSet?.(id))) || null;
  if ((document.documentElement.dataset.era || "") !== (id || "") || set === ERA) return;
  const names = new Set([...Object.keys(ERA?.map || {}), ...Object.keys(set?.map || {})]);
  ERA = set;
  document.querySelectorAll("svg.i[data-i]").forEach((el) => {
    if (names.has(el.dataset.i)) el.innerHTML = body(el.dataset.i);
  });
  tutorMark();
}
if (typeof document !== "undefined" && typeof window !== "undefined") {
  // Ikone, ki jih je strežnik poslal že izrisane (data-zg, server/jedro/vstopna-stran.js), ob zgodovinskem slogu ostanejo
  // skrite, dokler ni znan nabor ikon obdobja (style.css), da privzeta ikona ne utripne pred ikono obdobja.
  const ikone = () => document.documentElement.setAttribute("data-ikone", "");
  useEra(document.documentElement.dataset.era || "").finally(ikone);
  setTimeout(ikone, 1500); // počasno omrežje: ikone obdobja zamenjajo privzete, ko pridejo
  window.addEventListener("evklid:era", (e) => useEra(e.detail || ""));
}
`;
fs.writeFileSync(path.join("public", "icons.js"), js);
console.log(`icons.js: ${Object.keys(out).length} ikon`);
