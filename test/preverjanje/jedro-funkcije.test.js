// Del jedra »funkcije« (server/preverjanje/jedro/funkcije.js): ničle, definicijsko območje, naraščanje, inverzna
// funkcija, kompozitum, pol in vodoravna asimptota, premica. Zaprti svet: vse zunaj predlog ostane brez sodbe.
import test from "node:test";
import assert from "node:assert/strict";
import { sodbaBesedila } from "../../server/preverjanje/jedro/razvrsti.js";
import { funkcija } from "../../server/preverjanje/jedro/funkcije.js";

const izid = (n, o) => sodbaBesedila(n, o)?.izid ?? null;
const preveri = (primeri) => {
  for (const [n, o, e] of primeri) assert.equal(izid(n, o), e, `${n} | ${o}`);
};

test("ničle polinoma: cela množica, manjkajoča ali odvečna ničla", () => {
  const N = "Poišči ničle polinoma p(x) = x^3 - 4x";
  preveri([
    [N, "x = 0, x = 2 in x = -2", "enako"],
    [N, "0, 2, -2", "enako"],
    [N, "x1 = 0, x2 = 2, x3 = -2", "enako"],
    [N, "x = 0 in x = 2", "manjka"],
    [N, "x = 0, x = 2, x = -2 in x = 4", "odvec"],
    // razcep in besedilo v istem odgovoru: brez sodbe
    [N, "x(x^2 - 4), ničli sta x = 0 in x = 2", null],
  ]);
});

test("definicijsko območje korena in logaritma", () => {
  const K = "Določi definicijsko območje funkcije f(x) = sqrt(6 - 2x)";
  const L = "Določi definicijsko območje funkcije f(x) = ln(x - 1)";
  preveri([
    [K, "x ≤ 3", "enako"],
    [K, "D = (-∞, 3]", "enako"],
    [K, "x < 3", "manjka"],
    [K, "(-∞, 3)", "manjka"],
    [L, "x > 1", "enako"],
    [L, "x ≥ 1", "odvec"],
    // neskončnost z zaprtim oklepajem ni interval
    [K, "(-∞, 3]]", null],
    [K, "[-∞, 3]", null],
  ]);
});

test("naraščanje in padanje polinoma (robna točka sme biti vključena)", () => {
  const N = "Na katerem intervalu narašča f(x) = x^2 - 4x?";
  preveri([
    [N, "x > 2", "enako"],
    [N, "(2, ∞)", "enako"],
    [N, "[2, ∞)", "enako"],
    [N, "x < 2", "oboje"],
    ["Na katerem intervalu pada f(x) = x^3 - 3x?", "-1 < x < 1", "enako"],
    ["Na katerem intervalu pada f(x) = x^3 - 3x?", "x < 1", "odvec"],
  ]);
});

test("inverzna funkcija: f(f⁻¹(x)) = x", () => {
  const N = "Poišči inverzno funkcijo k f(x) = 3x - 6";
  preveri([
    [N, "f^{-1}(x) = (x + 6)/3", "enako"],
    [N, "y = x/3 + 2", "enako"],
    [N, "(x + 6)/3", "enako"],
    [N, "y = (x - 6)/3", "napaka"],
    // rešeno na y, ne zapisano kot funkcija x: brez sodbe
    [N, "x = (y + 6)/3", null],
    ["Poišči inverzno funkcijo k f(x) = (2x + 1)/(x - 3)", "y = (3x + 1)/(x - 2)", "enako"],
  ]);
  // konstantna funkcija nima inverzne
  assert.equal(funkcija("Poišči inverzno funkcijo k f(x) = (2x + 4)/(x + 2)"), null);
});

test("kompozitum v točki", () => {
  const N = "f(x) = x^2 + 1, g(x) = 2x - 3. Izračunaj (f ∘ g)(2).";
  preveri([
    [N, "2", "enako"],
    [N, "(f ∘ g)(2) = 2", "enako"],
    [N, "5", "napaka"],
    [N, "g(2) = 1, f(1) = 2", null],
    [N, "P = 2", null],
  ]);
});

test("pol in vodoravna asimptota racionalne funkcije", () => {
  const N = "Določi pol in vodoravno asimptoto funkcije f(x) = (2x + 1)/(x - 3)";
  preveri([
    [N, "x = 3, y = 2", "enako"],
    [N, "pol je pri x = 3, vodoravna asimptota je y = 1", "napaka"],
    [N, "x = -3, y = 2", "napaka"],
    // samo en del odgovora: brez sodbe
    [N, "x = 3", null],
    ["Določi vodoravno asimptoto funkcije f(x) = (2x + 1)/(x^2 - 3)", "y = 0", "enako"],
  ]);
  // skupna ničla števca in imenovalca (odpravljiva točka): brez sodbe
  assert.equal(funkcija("Določi pol funkcije f(x) = (x - 1)/(x^2 - 1)"), null);
});

test("premica skozi dve točki ali skozi točko vzporedno / pravokotno", () => {
  const V = "Zapiši enačbo premice, ki gre skozi T(2, 1) in je vzporedna premici y = 3x - 4.";
  const D = "Zapiši enačbo premice skozi točki A(1, 2) in B(3, 8).";
  preveri([
    [V, "y = 3x - 5", "enako"],
    [V, "3x - y - 5 = 0", "enako"],
    [V, "y = 3x - 4", "napaka"],
    ["Zapiši enačbo premice, ki gre skozi T(2, 1) in je pravokotna na premico y = 3x - 4.", "y = -x/3 + 5/3", "enako"],
    [D, "y = 3x - 1", "enako"],
    [D, "y - 2 = 3(x - 1)", "enako"],
    [D, "y = x/3 + 5/3", "napaka"],
    ["Zapiši enačbo premice skozi točki A(1, 2) in B(1, 8).", "x = 1", "enako"],
    // kvadratni člen ni premica
    [D, "y = x^2 + 1", null],
  ]);
});

test("»narašča« ni parameter a (\\b ne pozna č, š, ž)", () => {
  assert.equal(sodbaBesedila("Na katerem intervalu narašča f(x) = x^2 - 4x?", "x > 2")?.del, "funkcije");
});

test("1. pregled: ponovljen pol, drug glagol, robovi in osamljene ničle odvoda, nerealne ničle, osnova logaritma", () => {
  preveri([
    ["Določi pole funkcije f(x) = 1/(x^2 - 9).", "x = 3, x = 3", null],
    ["Določi pole funkcije f(x) = 1/(x^2 - 9).", "x = 3, x = -3", "enako"],
    ["Na katerem intervalu narašča f(x) = x^2 - 4x?", "f pada na (2, ∞)", null],
    ["Na katerem intervalu pada f(x) = x^2 - 4x?", "narašča na (-∞, 2)", null],
    ["Na katerem intervalu narašča f(x) = x^3?", "x < 0 ali x > 0", null],
    ["Na katerem intervalu narašča f(x) = x^3 - 3x?", "x < -1 ali x ≥ 1", "enako"],
    ["Na katerem intervalu pada f(x) = 3x^4 - 4x^3?", "x < 1", "enako"],
    ["Na katerem intervalu narašča f(x) = 3x^4 - 4x^3?", "[1, ∞)", "enako"],
    ["Na katerem intervalu narašča f(x) = 3x^4 - 4x^3?", "x > 2", "manjka"],
    ["Na katerem intervalu narašča f(x) = 3x^4 - 4x^3?", "x > 0", "odvec"],
    ["Poišči ničle polinoma p(x) = x^3 - x^2 + x - 1.", "x = 1", null],
    ["Poišči realne ničle polinoma p(x) = x^3 - x^2 + x - 1.", "x = 1", "enako"],
    ["Določi definicijsko območje funkcije f(x) = log_1(x)", "x > 0", null],
  ]);
});

test("2. pregled: vrsta sodbe iz razlik na intervalih, skrito definicijsko območje, konstanta z luknjo", () => {
  preveri([
    ["Na katerem intervalu narašča f(x) = x^3?", "x ≥ 0", "manjka"],
    ["Na katerem intervalu narašča f(x) = x^3 - 3x?", "x ≤ -1 ali x > 2", "manjka"],
    ["Na katerem intervalu narašča f(x) = 3x^4 - 8x^3 + 6x^2?", "-1 < x < 1/2 ali x > 1/2", "odvec"],
    // vRf krajša »x/(1/x)« in »x^0«: zapis bi skril, da 0 ni v definicijskem območju
    ["Na katerem intervalu narašča f(x) = x/(1/x)?", "[0, ∞)", null],
    ["Na katerem intervalu narašča f(x) = x^2·x^0?", "[0, ∞)", null],
    ["f(x) = 1/(1/x), g(x) = x - 2. Izračunaj (f ∘ g)(2).", "0", null],
    ["Poišči inverzno funkcijo k f(x) = 3x - 6", "f^{-1}(x) = (x^2 + 6x)/(3x)", null],
    ["Poišči inverzno funkcijo k f(x) = (2x + 1)/(x - 3)", "y = ((3x + 1)(x + 1))/((x - 2)(x + 1))", null],
    ["Določi vodoravno asimptoto funkcije f(x) = (-2x + 4)/(-x + 2).", "y = 2", null],
    ["Določi vodoravno asimptoto funkcije f(x) = (x^2 - 4)/(x^2 + 4).", "y = 1", "enako"],
  ]);
});
