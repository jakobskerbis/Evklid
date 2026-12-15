// Vrata z geslom, 404 in odjava od poročil se izrišejo brez skript in brez
// dostopa do datotek aplikacije. Vdelamo le krajevni risbi, enkrat ob zagonu.
import { readFileSync } from "node:fs";

const svg = (file) => "data:image/svg+xml;base64," + readFileSync(new URL("../../public/folio/" + file, import.meta.url)).toString("base64");
export const folioGlava = `<div class="folio" aria-hidden="true">Folio</div>
<img class="alpe" src="${svg("alps.svg")}" width="490" height="131" alt="">`;

export const folioSlog = `
:root {
  color-scheme: light;
  --bg: #f6ecd7; --surface: #fff8e9; --text: #28211d; --muted: #594a3e;
  --accent: #92372c; --accent-text: #fff; --line: #887356; --grid: #79614517;
}
@media (prefers-color-scheme: dark) {
  :root {
    color-scheme: dark;
    --bg: #25211f; --surface: #302925; --text: #f6ecd8; --muted: #d4c2aa;
    --accent: #f4a27e; --accent-text: #25211f; --line: #b7a187; --grid: #f2dcbd0e;
  }
}
* { box-sizing: border-box }
body {
  margin: 0; min-height: 100vh; min-height: 100svh; padding: 18px 16px;
  display: grid; place-items: center; grid-template-columns: minmax(0, 1fr);
  color: var(--text); font: 1rem/1.45 system-ui, sans-serif;
  background-color: var(--bg);
  background-image: url("${svg("paper.svg")}"), linear-gradient(var(--grid) 1px, transparent 1px),
    linear-gradient(90deg, var(--grid) 1px, transparent 1px);
  background-size: auto, 26px 26px, 26px 26px;
}
main { width: min(100%, 32rem) }
form { margin: 0 }
section, .card {
  width: 100%; padding: 22px clamp(20px, 6vw, 36px) 28px;
  text-align: center; overflow-wrap: anywhere;
  background: var(--surface); border: 2px solid var(--text);
  border-radius: 6px 3px 8px 4px / 4px 8px 5px 7px;
  outline: 1px solid var(--line); outline-offset: -8px;
  box-shadow: 4px 5px 0 var(--line), 6px 7px 0 var(--text);
}
.card { max-width: 27rem }
.folio {
  display: flex; gap: 14px; align-items: center; color: var(--accent);
  text-transform: uppercase; letter-spacing: .24em; font: bold .83rem/1.5 "Courier New", monospace;
}
.folio::before, .folio::after { content: ""; flex: 1; border-top: 3px double var(--line) }
.alpe { display: block; width: 100%; height: auto; margin: 12px auto 0; border-bottom: 2px solid var(--text) }
h1 { font: bold italic clamp(2rem, 11vw, 3.25rem)/1.08 Georgia, "DejaVu Serif", serif; letter-spacing: -.04em; margin: 14px 0 8px }
section h1 { font-size: 2rem }
p { margin: 0 0 12px }
.card p { font-family: Georgia, "DejaVu Serif", serif; font-size: 1.08rem }
.card .err { color: var(--accent); font-weight: bold }
.muted, .card .tip { color: var(--muted); font: .9rem/1.45 system-ui, sans-serif }
.card .tip { margin: 22px 0 0; padding-top: 13px; border-top: 1px dashed var(--line) }
input[type=password], button, .btn {
  min-height: 48px; border: 2px solid var(--text);
  border-radius: 4px 8px 5px 6px / 8px 4px 7px 3px;
  font: bold 1.08rem/1.3 "Courier New", monospace; padding: 10px 16px;
}
.card input, .card button { width: 100% }
input[type=password] { background: var(--bg); color: var(--text); margin-top: 6px }
input::placeholder { opacity: 1; color: var(--muted) }
button, .btn {
  display: inline-block; cursor: pointer; margin-top: 14px; text-decoration: none;
  background: var(--accent); color: var(--accent-text); box-shadow: 2px 3px 0 var(--text);
}
button:active, .btn:active { transform: translate(1px, 2px); box-shadow: none }
.link { display: inline-flex; align-items: center; min-height: 44px; margin-top: 4px; color: var(--accent); font-weight: 600 }
:focus-visible { outline: 3px solid var(--accent); outline-offset: 3px }
@media (max-height: 480px) { .alpe { display: none } .card { padding-block: 16px } }
@media (forced-colors: active) { .alpe { display: none } body { background-image: none } }
`;
