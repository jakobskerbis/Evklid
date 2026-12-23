// Koliko mest vmesnih vrednosti pokaže rešitev (AUDIT-312): zadnji račun iz IZPISANIH števil mora dati isti zaokroženi
// rezultat kot točna vrednost, sicer učenec, ki ga vtipka v kalkulator, dobi »napačno«.
import { roundHalfUp } from "./check.js";

// Najmanj dodatnih decimalk e (0, 1, 2 …) nad običajnimi. racun(e) sestavi zadnji račun iz vmesnih vrednosti z e
// dodatnimi mesti: dodatnaMesta((e) => v * roundHalfUp(t, 3 + e), v * t, 2). tocno in d: točen odgovor in njegove decimalke.
// racun lahko vrne tudi seznam: učenec lahko nadaljuje z izpisano vrednostjo ali z lastno iz prejšnjega koraka.
export function dodatnaMesta(racun, tocno, d) {
  const cilj = roundHalfUp(tocno, d);
  for (let e = 0; e < 7; e++) if ([].concat(racun(e)).every((x) => Math.abs(roundHalfUp(x, d) - cilj) < 1e-9)) return e;
  return 0; // več mest ne pomaga (izid je točno na meji zaokroževanja): rešitev mora računati z nezaokroženim izrazom
}
// Ena sama vmesna vrednost x: koliko decimalk (vsaj od) potrebuje, da f(izpisani x) da pravi rezultat na d decimalk.
export const mestaZa = (x, od, f, d) => od + dodatnaMesta((e) => f(roundHalfUp(x, od + e)), f(x), d);
// Veriga x → q·x → izid f(q·x), obe vrednosti izpisani na istih mestih (množina snovi: n(A), n(B) = 2·n(A), m = n(B)·M).
export const mestaVerige = (x, q, od, f, d) => od + dodatnaMesta((e) => [roundHalfUp(q * x, od + e), q * roundHalfUp(x, od + e)].map(f), f(q * x), d);
// Isto za število v znanstvenem zapisu (a · 10^n): decimalke števila a.
export function zaokPot(x, d) {
  const n = 10 ** Math.floor(Math.log10(Math.abs(x)));
  return roundHalfUp(x / n, d) * n;
}
export const mestaPot = (x, od, f, d) => od + dodatnaMesta((e) => f(zaokPot(x, od + e)), f(x), d);
