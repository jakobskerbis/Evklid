/-
Obrazci generatorjev nalog, drugi sveženj (server/practice/generators/*.js, polje `formula`, ki ga učenec vidi pod
»Pokaži formulo«). j, 10. 12. 2026: »Naj pokriva vse matematične trditve mogoče in smiselno«; prvi sveženj in
dogovori zapisa so v Obrazci.lean. Tu: še nedokazane trditve MAT, ki jih uporablja največ generatorjev (algebra,
potence in logaritmi, kompleksna števila, enačbe, kotne funkcije, limite, zaporedja); deljivost, kombinatorika,
statistika, premica, odvod, integral, geometrija, merjenje in verjetnost so v Obrazci3.lean.

Zapis v docstringu (bere ga scripts/lean-popis.mjs): `obrazec: »<dobesedni niz iz polja formula>«`.
Model: realna števila (ℝ); Vietove formule in identitete za vsote potenc rešitev veljajo v poljubnem polju oziroma
komutativnem kolobarju (tudi za kompleksne rešitve). Kot v stopinjah je zapisan v radianih (180° = π, 360° = 2π, 90° = π/2).
Šolski pomen pojmov: vsota »1 + 2 + … + n« je vsota po i = 1 … n; zaporedje je podano z rekurzijo (a_{n+1} = a_n + d,
a_{n+1} = q·a_n); n-ti koren nenegativnega števila je a^(1/n); »\log« brez osnove je desetiški logaritem.
Šolski pogoji so izpuščeni tam, kjer izrek velja tudi brez njih (izrek je le močnejši).
Ni v Leanu: definicije (tan = sin/cos, pretvorba stopinj v radiane) in obrazci s posebnimi števili.
-/
module

public import Mathlib

public section

namespace Evklid.Generatorji.Obrazci2

open Real EuclideanGeometry InnerProductGeometry Filter Topology MeasureTheory

/-! ## Algebrski izrazi -/

/-- obrazec: »(a + b)(c + d) = ac + ad + bc + bd« -/
theorem produkt_dvoclenikov (a b c d : ℝ) : (a + b) * (c + d) = a * c + a * d + b * c + b * d := by ring

/-- obrazec: »(a + b)^3 = a^3 + 3a^2b + 3ab^2 + b^3« -/
theorem kub_vsote (a b : ℝ) : (a + b) ^ 3 = a ^ 3 + 3 * a ^ 2 * b + 3 * a * b ^ 2 + b ^ 3 := by ring

/-- obrazec: »(n+1)^3 = n^3 + 3n^2 + 3n + 1« -/
theorem kub_naslednika (n : ℝ) : (n + 1) ^ 3 = n ^ 3 + 3 * n ^ 2 + 3 * n + 1 := by ring

/-- obrazec: »a^2 + b^2 = (a + b)^2 - 2ab«
obrazec: »\alpha^2 + \beta^2 = (\alpha + \beta)^2 - 2\alpha\beta«
obrazec: »x_1^2 + x_2^2 = (x_1 + x_2)^2 - 2x_1x_2« -/
theorem vsota_kvadratov {R : Type*} [CommRing R] (a b : R) : a ^ 2 + b ^ 2 = (a + b) ^ 2 - 2 * a * b := by ring

/-- obrazec: »a^2 + b^2 = (a - b)^2 + 2ab« -/
theorem vsota_kvadratov' (a b : ℝ) : a ^ 2 + b ^ 2 = (a - b) ^ 2 + 2 * a * b := by ring

/-- obrazec: »x_1^3 + x_2^3 = (x_1 + x_2)^3 - 3x_1x_2(x_1 + x_2)« -/
theorem vsota_kubov_vieta {R : Type*} [CommRing R] (x₁ x₂ : R) : x₁ ^ 3 + x₂ ^ 3 = (x₁ + x₂) ^ 3 - 3 * x₁ * x₂ * (x₁ + x₂) := by ring

/-- obrazec: »x_1^2 + x_2^2 + x_3^2 = (x_1 + x_2 + x_3)^2 - 2(x_1x_2 + x_2x_3 + x_3x_1)« -/
theorem vsota_treh_kvadratov {R : Type*} [CommRing R] (x₁ x₂ x₃ : R) :
    x₁ ^ 2 + x₂ ^ 2 + x₃ ^ 2 = (x₁ + x₂ + x₃) ^ 2 - 2 * (x₁ * x₂ + x₂ * x₃ + x₃ * x₁) := by ring

/-- obrazec: »a^2 - 1 = (a - 1)(a + 1)« -/
theorem kvadrat_minus_ena (a : ℝ) : a ^ 2 - 1 = (a - 1) * (a + 1) := by ring

/-- obrazec: »a^3 - 1 = (a - 1)(a^2 + a + 1)« -/
theorem kub_minus_ena (a : ℝ) : a ^ 3 - 1 = (a - 1) * (a ^ 2 + a + 1) := by ring

/-- obrazec: »(a + b)(a - b) = a^2 - b^2« -/
theorem vsota_krat_razlika (a b : ℝ) : (a + b) * (a - b) = a ^ 2 - b ^ 2 := by ring

/-- obrazec: »(x - a)(x + a) = x^2 - a^2« -/
theorem razlika_krat_vsota (x a : ℝ) : (x - a) * (x + a) = x ^ 2 - a ^ 2 := by ring

/-- obrazec: »x^2 - y^2 = (x - y)(x + y)« -/
theorem razlika_kvadratov_xy (x y : ℝ) : x ^ 2 - y ^ 2 = (x - y) * (x + y) := by ring

/-- obrazec: »(x + a)(x + b) = x^2 + (a + b)x + ab« -/
theorem vietov_produkt (x a b : ℝ) : (x + a) * (x + b) = x ^ 2 + (a + b) * x + a * b := by ring

/-- obrazec: »x^2 - (a + b)x + ab = (x - a)(x - b)« -/
theorem vietov_razcep_minus (x a b : ℝ) : x ^ 2 - (a + b) * x + a * b = (x - a) * (x - b) := by ring

/-- obrazec: »(x - x_1)(x - x_2) = x^2 - (x_1 + x_2)x + x_1 x_2« -/
theorem produkt_korenskih_faktorjev (x x₁ x₂ : ℝ) : (x - x₁) * (x - x₂) = x ^ 2 - (x₁ + x₂) * x + x₁ * x₂ := by
  ring

/-- obrazec: »x^2 - (x_1 + x_2)x + x_1 x_2 = (x - x_1)(x - x_2)« -/
theorem razcep_s_korenoma (x x₁ x₂ : ℝ) : x ^ 2 - (x₁ + x₂) * x + x₁ * x₂ = (x - x₁) * (x - x₂) := by ring

/-- obrazec: »(x + a)^2 = x^2 + 2ax + a^2« -/
theorem kvadrat_x_plus_a (x a : ℝ) : (x + a) ^ 2 = x ^ 2 + 2 * a * x + a ^ 2 := by ring

/-- obrazec: »(x + b)^2 = x^2 + 2bx + b^2« -/
theorem kvadrat_x_plus_b (x b : ℝ) : (x + b) ^ 2 = x ^ 2 + 2 * b * x + b ^ 2 := by ring

/-- obrazec: »(x - b)^2 = x^2 - 2bx + b^2« -/
theorem kvadrat_x_minus_b (x b : ℝ) : (x - b) ^ 2 = x ^ 2 - 2 * b * x + b ^ 2 := by ring

/-- obrazec: »a^2 + 2ab + b^2 = (a + b)^2« -/
theorem popolni_kvadrat_vsote (a b : ℝ) : a ^ 2 + 2 * a * b + b ^ 2 = (a + b) ^ 2 := by ring

/-- obrazec: »a^2 - 2ab + b^2 = (a - b)^2« -/
theorem popolni_kvadrat_razlike (a b : ℝ) : a ^ 2 - 2 * a * b + b ^ 2 = (a - b) ^ 2 := by ring

/-- obrazec: »(a + k)^2 - a^2 = 2ak + k^2« -/
theorem razlika_kvadratov_premik (a k : ℝ) : (a + k) ^ 2 - a ^ 2 = 2 * a * k + k ^ 2 := by ring

/-- obrazec: »xy - ax - by + ab = (x - b)(y - a)« -/
theorem razcep_xy (x y a b : ℝ) : x * y - a * x - b * y + a * b = (x - b) * (y - a) := by ring

/-- obrazec: »ab + a + b + 1 = (a+1)(b+1)«
obrazec: »a + b + ab + 1 = (1 + a)(1 + b)« -/
theorem razcep_ab_plus (a b : ℝ) : a * b + a + b + 1 = (a + 1) * (b + 1) := by ring

/-- Distributivnost (aksiom realnih števil, tu kot identiteta).
obrazec: »a \cdot (b + c) = a \cdot b + a \cdot c«
obrazec: »a \cdot b + a \cdot c = a \cdot (b + c)« -/
theorem distributivnost (a b c : ℝ) : a * (b + c) = a * b + a * c := by ring

/-- obrazec: »a(b - c) = ab - ac«
obrazec: »a \cdot (b - c) = a \cdot b - a \cdot c«
obrazec: »a \cdot b - a \cdot c = a \cdot (b - c)« -/
theorem distributivnost_razlike (a b c : ℝ) : a * (b - c) = a * b - a * c := by ring

/-- obrazec: »a - (b - c) = a - b + c« -/
theorem odstej_razliko (a b c : ℝ) : a - (b - c) = a - b + c := by ring

/-- obrazec: »-(a + bi) = -a - bi« -/
theorem nasprotno_kompleksno (a b : ℝ) : -((a : ℂ) + b * Complex.I) = -a - b * Complex.I := by ring

/-- obrazec: »(a - d) + a + (a + d) = 3a« -/
theorem tri_clene_vsota (a d : ℝ) : (a - d) + a + (a + d) = 3 * a := by ring

/-- obrazec: »(a - d)\,a\,(a + d) = a(a^2 - d^2)« -/
theorem tri_clene_produkt (a d : ℝ) : (a - d) * a * (a + d) = a * (a ^ 2 - d ^ 2) := by ring

/-- obrazec: »m\sqrt{b} + n\sqrt{b} = (m + n)\sqrt{b}« -/
theorem istoimenski_koreni (m n b : ℝ) : m * √b + n * √b = (m + n) * √b := by ring

/-- Razlika n-tih potenc (vsota v oklepaju je a^{n-1} + a^{n-2}b + … + b^{n-1}).
obrazec: »a^n - b^n = (a - b)(a^{n-1} + a^{n-2}b + \ldots + b^{n-1})« -/
theorem razlika_potenc (a b : ℝ) (n : ℕ) :
    a ^ n - b ^ n = (a - b) * ∑ i ∈ Finset.range n, a ^ i * b ^ (n - 1 - i) := by
  rw [← geom_sum₂_mul, mul_comm]

/-- obrazec: »\dfrac{b^m - 1}{b - 1} = 1 + b + \ldots + b^{m-1}« -/
theorem geometrijska_vsota_kolicnik (b : ℝ) (hb : b ≠ 1) (m : ℕ) :
    (b ^ m - 1) / (b - 1) = ∑ i ∈ Finset.range m, b ^ i := (geom_sum_eq hb m).symm

/-! ## Vsote 1 + 2 + … + n (indukcija) -/

/-- obrazec: »1 + 2 + \ldots + n = \dfrac{n(n+1)}{2}«
obrazec: »1 + 2 + 3 + \ldots + n = \dfrac{n(n+1)}{2}«
obrazec: »S(n) = \dfrac{n(n+1)}{2}« -/
theorem vsota_prvih_n (n : ℕ) : ∑ i ∈ Finset.Icc 1 n, (i : ℝ) = n * (n + 1) / 2 := by
  induction n with
  | zero => simp
  | succ n ih => rw [Finset.sum_Icc_succ_top (by omega), ih]; push_cast; ring

/-- obrazec: »1 + 3 + 5 + \ldots + (2n - 1) = n^2«
obrazec: »S(n) = n^2« -/
theorem vsota_lihih (n : ℕ) : ∑ i ∈ Finset.Icc 1 n, (2 * (i : ℝ) - 1) = n ^ 2 := by
  induction n with
  | zero => simp
  | succ n ih => rw [Finset.sum_Icc_succ_top (by omega), ih]; push_cast; ring

/-- obrazec: »1^2 + 2^2 + \ldots + n^2 = \dfrac{n(n+1)(2n+1)}{6}«
obrazec: »S(n) = \dfrac{n(n+1)(2n+1)}{6}« -/
theorem vsota_kvadratov_n (n : ℕ) : ∑ i ∈ Finset.Icc 1 n, (i : ℝ) ^ 2 = n * (n + 1) * (2 * n + 1) / 6 := by
  induction n with
  | zero => simp
  | succ n ih => rw [Finset.sum_Icc_succ_top (by omega), ih]; push_cast; ring

/-- obrazec: »1 \cdot 2 + 2 \cdot 3 + \ldots + n(n+1) = \dfrac{n(n+1)(n+2)}{3}«
obrazec: »S(n) = \dfrac{n(n+1)(n+2)}{3}« -/
theorem vsota_zaporednih_produktov (n : ℕ) :
    ∑ i ∈ Finset.Icc 1 n, (i : ℝ) * (i + 1) = n * (n + 1) * (n + 2) / 3 := by
  induction n with
  | zero => simp
  | succ n ih => rw [Finset.sum_Icc_succ_top (by omega), ih]; push_cast; ring

/-- obrazec: »1 + 2 + 4 + \ldots + 2^{n-1} = 2^n - 1«
obrazec: »S(n) = 2^n - 1« -/
theorem vsota_potenc_dve (n : ℕ) : ∑ i ∈ Finset.Icc 1 n, (2 : ℝ) ^ (i - 1) = 2 ^ n - 1 := by
  induction n with
  | zero => simp
  | succ n ih => rw [Finset.sum_Icc_succ_top (by omega), ih, Nat.add_sub_cancel]; ring

/-! ## Ulomki -/

/-- obrazec: »\frac{a}{n} + \frac{b}{n} = \frac{a + b}{n}« -/
theorem vsota_istoimenskih (a b n : ℝ) : a / n + b / n = (a + b) / n := (add_div a b n).symm

/-- obrazec: »\frac{a}{n} - \frac{b}{n} = \frac{a - b}{n}« -/
theorem razlika_istoimenskih (a b n : ℝ) : a / n - b / n = (a - b) / n := (sub_div a b n).symm

/-- obrazec: »\dfrac{a}{b} - \dfrac{c}{d} = \dfrac{ad - bc}{bd}« -/
theorem razlika_ulomkov (a b c d : ℝ) (hb : b ≠ 0) (hd : d ≠ 0) : a / b - c / d = (a * d - b * c) / (b * d) :=
  div_sub_div _ _ hb hd

/-- obrazec: »\dfrac{a}{b} \pm \dfrac{c}{d} = \dfrac{ad \pm bc}{bd}« -/
theorem vsota_razlika_ulomkov (a b c d : ℝ) (hb : b ≠ 0) (hd : d ≠ 0) :
    a / b + c / d = (a * d + b * c) / (b * d) ∧ a / b - c / d = (a * d - b * c) / (b * d) :=
  ⟨div_add_div _ _ hb hd, div_sub_div _ _ hb hd⟩

/-- Razširjanje in krajšanje ulomka (k ≠ 0).
obrazec: »\dfrac{a}{b} = \dfrac{a \cdot k}{b \cdot k}«
obrazec: »\dfrac{a \cdot c}{b \cdot c} = \dfrac{a}{b}« -/
theorem razsirjanje (a b k : ℝ) (hk : k ≠ 0) : a / b = a * k / (b * k) := (mul_div_mul_right a b hk).symm

/-- obrazec: »a : \dfrac{n}{d} = a \cdot \dfrac{d}{n}« -/
theorem deljenje_z_ulomkom (a n d : ℝ) : a / (n / d) = a * (d / n) := by rw [div_div_eq_mul_div, mul_div_assoc]

/-- obrazec: »\dfrac{a}{d} < \dfrac{b}{d} \iff a < b«
pogoj: »d > 0« -/
theorem primerjava_istoimenskih (a b d : ℝ) (hd : 0 < d) : a / d < b / d ↔ a < b := div_lt_div_iff_of_pos_right hd

/-- obrazec: »\dfrac{a}{b} > \dfrac{a}{c} \iff b < c«
pogoj: »a, b, c > 0« -/
theorem primerjava_istostevnih (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) : a / b > a / c ↔ b < c :=
  div_lt_div_iff_of_pos_left ha hc hb

/-- obrazec: »\dfrac{a}{b} < \dfrac{c}{d} \iff ad < bc \quad (b, d > 0)« -/
theorem primerjava_ulomkov (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d) : a / b < c / d ↔ a * d < b * c := by
  rw [div_lt_div_iff₀ hb hd, mul_comm c b]

/-- obrazec: »\dfrac{a}{b} = \dfrac{c}{d} \;\Rightarrow\; ad = bc« -/
theorem sorazmerje (a b c d : ℝ) (hb : b ≠ 0) (hd : d ≠ 0) : a / b = c / d ↔ a * d = b * c := by
  rw [div_eq_div_iff hb hd, mul_comm c b]

/-- obrazec: »\dfrac{a}{b} = c \;\Rightarrow\; a = c \cdot b« -/
theorem kolicnik_v_produkt (a b c : ℝ) (hb : b ≠ 0) : a / b = c ↔ a = c * b := div_eq_iff hb

/-- obrazec: »\dfrac{A}{B} = c \Rightarrow B = \dfrac{A}{c}« -/
theorem imenovalec_iz_kolicnika (A B c : ℝ) (hc : c ≠ 0) (h : A / B = c) : B = A / c := by
  rw [← h, div_div_cancel₀]
  rintro rfl
  simp at h
  exact hc h.symm

/-- obrazec: »\dfrac{1}{\alpha} + \dfrac{1}{\beta} = \dfrac{\alpha + \beta}{\alpha\beta}« -/
theorem vsota_reciprocnih (α β : ℝ) (hα : α ≠ 0) (hβ : β ≠ 0) : 1 / α + 1 / β = (α + β) / (α * β) := by
  field_simp
  ring

/-- obrazec: »\dfrac{\alpha}{\beta} + \dfrac{\beta}{\alpha} = \dfrac{(\alpha + \beta)^2 - 2\alpha\beta}{\alpha\beta}« -/
theorem vsota_obratnih_kolicnikov (α β : ℝ) (hα : α ≠ 0) (hβ : β ≠ 0) :
    α / β + β / α = ((α + β) ^ 2 - 2 * α * β) / (α * β) := by
  field_simp
  ring

/-- obrazec: »\dfrac{1}{x_1^2} + \dfrac{1}{x_2^2} = \dfrac{(x_1 + x_2)^2 - 2x_1x_2}{(x_1x_2)^2}« -/
theorem vsota_reciprocnih_kvadratov {K : Type*} [Field K] (x₁ x₂ : K) (h₁ : x₁ ≠ 0) (h₂ : x₂ ≠ 0) :
    1 / x₁ ^ 2 + 1 / x₂ ^ 2 = ((x₁ + x₂) ^ 2 - 2 * x₁ * x₂) / (x₁ * x₂) ^ 2 := by
  field_simp
  ring

/-- obrazec: »\sum \dfrac{1}{x_i} = \dfrac{x_1x_2 + x_2x_3 + x_3x_1}{x_1x_2x_3}« -/
theorem vsota_reciprocnih_treh {K : Type*} [Field K] (x₁ x₂ x₃ : K) (h₁ : x₁ ≠ 0) (h₂ : x₂ ≠ 0) (h₃ : x₃ ≠ 0) :
    1 / x₁ + 1 / x₂ + 1 / x₃ = (x₁ * x₂ + x₂ * x₃ + x₃ * x₁) / (x₁ * x₂ * x₃) := by
  field_simp
  ring

/-- Vzporedna vezava: 1/(ab/(a+b)) = 1/a + 1/b (a, b ≠ 0).
obrazec: »\dfrac{1}{\frac{ab}{a+b}} = \dfrac{1}{a} + \dfrac{1}{b}« -/
theorem vzporedna_vezava (a b : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) : 1 / (a * b / (a + b)) = 1 / a + 1 / b := by
  rw [one_div_div, div_add_div _ _ ha hb]
  ring

/-! ## Potence, koreni, logaritmi -/

/-- Cela eksponenta, a ≠ 0.
obrazec: »a^m : a^n = a^{m - n}«
obrazec: »a^{m} : a^{n} = a^{m - n}« -/
theorem kolicnik_potenc (a : ℝ) (ha : a ≠ 0) (m n : ℤ) : a ^ m / a ^ n = a ^ (m - n) := (zpow_sub₀ ha m n).symm

/-- Cela eksponenta, a ≠ 0.
obrazec: »a^{m} \cdot a^{n} = a^{m + n}« -/
theorem produkt_potenc (a : ℝ) (ha : a ≠ 0) (m n : ℤ) : a ^ m * a ^ n = a ^ (m + n) := (zpow_add₀ ha m n).symm

/-- obrazec: »a^m \times a^n = a^{m+n},\ a^m \div a^n = a^{m-n}« -/
theorem produkt_in_kolicnik_potenc (a : ℝ) (ha : a ≠ 0) (m n : ℤ) :
    a ^ m * a ^ n = a ^ (m + n) ∧ a ^ m / a ^ n = a ^ (m - n) :=
  ⟨(zpow_add₀ ha m n).symm, (zpow_sub₀ ha m n).symm⟩

/-- Cela eksponenta.
obrazec: »\left(a^{m}\right)^{n} = a^{m \cdot n}« -/
theorem potenca_potence (a : ℝ) (m n : ℤ) : (a ^ m) ^ n = a ^ (m * n) := (zpow_mul a m n).symm

/-- Realna (tudi ulomljena) eksponenta, x > 0: generatorji jih kažejo pri racionalnih eksponentih in
eksponentnih enačbah (x^{3/2}, 4^{x+2}).
obrazec: »\dfrac{x^m}{x^n} = x^{m - n}«
obrazec: »x^m \cdot x^n = x^{m + n}« -/
theorem produkt_in_kolicnik_realnih_potenc (x : ℝ) (hx : 0 < x) (m n : ℝ) :
    x ^ m * x ^ n = x ^ (m + n) ∧ x ^ m / x ^ n = x ^ (m - n) :=
  ⟨(rpow_add hx m n).symm, (rpow_sub hx m n).symm⟩

/-- Realna eksponenta, x ≥ 0 (pri racionalnih eksponentih in eksponentnih enačbah).
obrazec: »(a^m)^n = a^{mn}«
obrazec: »(x^{m})^{n} = x^{mn}« -/
theorem potenca_realne_potence (x : ℝ) (hx : 0 ≤ x) (m n : ℝ) : (x ^ m) ^ n = x ^ (m * n) :=
  (rpow_mul hx m n).symm

/-- obrazec: »(a \cdot b)^{n} = a^{n} \cdot b^{n}« -/
theorem potenca_produkta (a b : ℝ) (n : ℤ) : (a * b) ^ n = a ^ n * b ^ n := mul_zpow a b n

/-- obrazec: »\dfrac{1}{a^n} = a^{-n}« -/
theorem reciprocna_potenca (a : ℝ) (n : ℤ) : 1 / a ^ n = a ^ (-n) := by rw [zpow_neg, one_div]

/-- obrazec: »\left(\dfrac{p}{q}\right)^{-n} = \left(\dfrac{q}{p}\right)^{n}« -/
theorem negativna_potenca_ulomka (p q : ℝ) (n : ℤ) : (p / q) ^ (-n) = (q / p) ^ n := by
  rw [zpow_neg, ← inv_zpow, inv_div]

/-- obrazec: »a^{n+1} = a \cdot a^n« -/
theorem potenca_naslednika (a : ℝ) (n : ℕ) : a ^ (n + 1) = a * a ^ n := pow_succ' a n

/-- Realna eksponenta, a > 0.
obrazec: »a^{x + n} = a^x \cdot a^n« -/
theorem potenca_vsote (a : ℝ) (ha : 0 < a) (x n : ℝ) : a ^ (x + n) = a ^ x * a ^ n := rpow_add ha x n

/-- Realna eksponenta, a > 0.
obrazec: »a^{x + k} = a^k \cdot a^x« -/
theorem potenca_vsote' (a : ℝ) (ha : 0 < a) (x k : ℝ) : a ^ (x + k) = a ^ k * a ^ x := by
  rw [rpow_add ha, mul_comm]

/-- Realna eksponenta, b > 0.
obrazec: »b^{k - x} = \dfrac{b^k}{b^x}« -/
theorem potenca_razlike (b : ℝ) (hb : 0 < b) (k x : ℝ) : b ^ (k - x) = b ^ k / b ^ x := rpow_sub hb k x

/-- a, b ≥ 0, realni eksponent.
obrazec: »a^x \cdot b^x = (a \cdot b)^x« -/
theorem produkt_istih_eksponentov (a b x : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) : a ^ x * b ^ x = (a * b) ^ x :=
  (mul_rpow ha hb).symm

/-- obrazec: »4^x = \left(2^x\right)^2« -/
theorem stiri_na_x (x : ℝ) : (4 : ℝ) ^ x = ((2 : ℝ) ^ x) ^ 2 := by
  rw [sq, ← mul_rpow (by norm_num) (by norm_num)]
  norm_num

/-- obrazec: »9^x = \left(3^x\right)^2« -/
theorem devet_na_x (x : ℝ) : (9 : ℝ) ^ x = ((3 : ℝ) ^ x) ^ 2 := by
  rw [sq, ← mul_rpow (by norm_num) (by norm_num)]
  norm_num

/-- n-ti koren a > 0 je a^(1/n); m, n naravni, n ≠ 0.
obrazec: »a^{-\frac{m}{n}} = \frac{1}{\left(\sqrt[n]{a}\right)^m}« -/
theorem negativni_ulomljeni_eksponent (a : ℝ) (ha : 0 < a) (m n : ℕ) :
    a ^ (-((m : ℝ) / n)) = 1 / (a ^ (1 / (n : ℝ))) ^ m := by
  rw [rpow_neg ha.le, inv_eq_one_div]
  congr 1
  rw [← rpow_natCast, ← rpow_mul ha.le]
  congr 1
  ring

/-- obrazec: »\sqrt{a \cdot b} = \sqrt{a} \cdot \sqrt{b}«
obrazec: »\sqrt{ab} = \sqrt{a}\,\sqrt{b}« -/
theorem koren_produkta (a b : ℝ) (ha : 0 ≤ a) : √(a * b) = √a * √b := sqrt_mul ha b

/-- Za a ≥ 0 (v nalogah a ∈ ℕ); v splošnem √(a²) = |a| (`koren_kvadrata_abs`).
obrazec: »\sqrt{a^2} = a \quad (a \ge 0)« -/
theorem koren_kvadrata (a : ℝ) (ha : 0 ≤ a) : √(a ^ 2) = a := sqrt_sq ha

/-- Splošno (katalog RIC §4.5): √(a²) = |a| in √(a²b) = |a|√b za vsak realni a (b ≥ 0 v šoli; v Leanu velja za vsak b). -/
theorem koren_kvadrata_abs (a b : ℝ) : √(a ^ 2) = |a| ∧ √(a ^ 2 * b) = |a| * √b :=
  ⟨sqrt_sq_eq_abs a, by rw [sqrt_mul (sq_nonneg a), sqrt_sq_eq_abs]⟩

/-- Delno korenjenje, a ≥ 0 (v nalogah a ∈ ℕ); v splošnem √(a²b) = |a|√b (`koren_kvadrata_abs`).
obrazec: »\sqrt{a^2 b} = a\sqrt{b} \quad (a \ge 0)«
obrazec: »\sqrt{k^2 m} = k\sqrt{m} \quad (k \ge 0)« -/
theorem delno_korenjenje (a b : ℝ) (ha : 0 ≤ a) : √(a ^ 2 * b) = a * √b := by
  rw [sqrt_mul (sq_nonneg a), sqrt_sq ha]

/-- Racionalizacija imenovalca (b > 0).
obrazec: »\dfrac{a}{\sqrt{b}} = \dfrac{a\sqrt{b}}{b}« -/
theorem racionalizacija (a b : ℝ) (hb : 0 < b) : a / √b = a * √b / b := by
  have hs : √b ≠ 0 := (sqrt_pos.2 hb).ne'
  rw [div_eq_div_iff hs hb.ne', mul_assoc, mul_self_sqrt hb.le]

/-- A ≥ 0.
obrazec: »(\sqrt{A} - B)(\sqrt{A} + B) = A - B^2«
obrazec: »(\sqrt{a} - b)(\sqrt{a} + b) = a - b^2«
obrazec: »(\sqrt{p} - q)(\sqrt{p} + q) = p - q^2« -/
theorem koren_razlika_kvadratov (A B : ℝ) (hA : 0 ≤ A) : (√A - B) * (√A + B) = A - B ^ 2 := by
  linear_combination sq_sqrt hA

/-- obrazec: »(\sqrt{a} - \sqrt{b})(\sqrt{a} + \sqrt{b}) = a - b« -/
theorem razlika_korenov_krat_vsota (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) : (√a - √b) * (√a + √b) = a - b := by
  linear_combination sq_sqrt ha - sq_sqrt hb

/-- obrazec: »(\sqrt{a} + \sqrt{b})^2 = a + b + 2\sqrt{ab}« -/
theorem kvadrat_vsote_korenov (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) : (√a + √b) ^ 2 = a + b + 2 * √(a * b) := by
  rw [sqrt_mul ha]
  linear_combination sq_sqrt ha + sq_sqrt hb

/-- n-ti koren nenegativnega števila je a^(1/n).
obrazec: »\sqrt[n]{a} \cdot \sqrt[n]{b} = \sqrt[n]{a \cdot b}«
pogoj: »a, b \ge 0« -/
theorem produkt_n_korenov (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (n : ℕ) :
    a ^ (1 / (n : ℝ)) * b ^ (1 / (n : ℝ)) = (a * b) ^ (1 / (n : ℝ)) := (mul_rpow ha hb).symm

/-- obrazec: »\sqrt[n]{\dfrac{a}{b}} = \dfrac{\sqrt[n]{a}}{\sqrt[n]{b}}«
obrazec: »\dfrac{\sqrt[n]{a}}{\sqrt[n]{b}} = \sqrt[n]{\dfrac{a}{b}}«
pogoj: »a, b \ge 0« -/
theorem koren_kolicnika (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (n : ℕ) :
    (a / b) ^ (1 / (n : ℝ)) = a ^ (1 / (n : ℝ)) / b ^ (1 / (n : ℝ)) := div_rpow ha hb _

/-- a, b ≥ 0 (v nalogah naravna števila); pri sodem n in a < 0 je ⁿ√(aⁿb) = |a| ⁿ√b.
obrazec: »\sqrt[n]{a^n b} = a\sqrt[n]{b} \quad (a, b \ge 0)« -/
theorem delno_n_korenjenje (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (n : ℕ) (hn : n ≠ 0) :
    (a ^ n * b) ^ (1 / (n : ℝ)) = a * b ^ (1 / (n : ℝ)) := by
  rw [mul_rpow (pow_nonneg ha n) hb, one_div, pow_rpow_inv_natCast ha hn]

/-- b > 0, b ≠ 1, realni k.
obrazec: »\log_b b^k = k«
obrazec: »\log_a a^n = n«
obrazec: »\log_c c^n = n« -/
theorem log_potence_osnove (b k : ℝ) (hb : 0 < b) (hb1 : b ≠ 1) : logb b (b ^ k) = k := logb_rpow hb hb1

/-- obrazec: »\log_b \dfrac{1}{x} = -\log_b x« -/
theorem log_reciprocne (b x : ℝ) : logb b (1 / x) = -logb b x := by rw [one_div, logb_inv]

/-- Prehod k osnovi c (c > 0, c ≠ 1).
obrazec: »\log_a b = \dfrac{\log_c b}{\log_c a}«
obrazec: »\log_a x = \dfrac{\log_b x}{\log_b a}« -/
theorem prehod_na_osnovo (a b c : ℝ) (hc : 0 < c) (hc1 : c ≠ 1) : logb a b = logb c b / logb c a := by
  simp only [logb]
  rw [div_div_div_cancel_right₀ (log_ne_zero_of_pos_of_ne_one hc hc1)]

/-- obrazec: »\log_a u + \log_a v = \log_a (u v)«
obrazec: »\log_b u + \log_b v = \log_b(uv)« -/
theorem log_produkta (a u v : ℝ) (hu : 0 < u) (hv : 0 < v) : logb a u + logb a v = logb a (u * v) :=
  (logb_mul hu.ne' hv.ne').symm

/-- obrazec: »\log_a u - \log_a v = \log_a \dfrac{u}{v}«
obrazec: »\log_b x - \log_b y = \log_b \dfrac{x}{y}« -/
theorem log_kolicnika (a u v : ℝ) (hu : 0 < u) (hv : 0 < v) : logb a u - logb a v = logb a (u / v) :=
  (logb_div hu.ne' hv.ne').symm

/-- Desetiški logaritem, a > 0, realni n.
obrazec: »\log a^n = n \log a« -/
theorem log10_potence (a n : ℝ) (ha : 0 < a) : logb 10 (a ^ n) = n * logb 10 a :=
  logb_rpow_eq_mul_logb_of_pos ha

/-- obrazec: »\log(ab) = \log a + \log b« -/
theorem log10_produkta (a b : ℝ) (ha : 0 < a) (hb : 0 < b) : logb 10 (a * b) = logb 10 a + logb 10 b :=
  logb_mul ha.ne' hb.ne'

/-- obrazec: »\log a - \log b = \log \dfrac{a}{b}« -/
theorem log10_kolicnika (a b : ℝ) (ha : 0 < a) (hb : 0 < b) : logb 10 a - logb 10 b = logb 10 (a / b) :=
  (logb_div ha.ne' hb.ne').symm

/-- Osnova b^j (b > 0).
obrazec: »\log_{b^j} x = \dfrac{1}{j}\log_b x« -/
theorem log_osnove_potence (b j x : ℝ) (hb : 0 < b) : logb (b ^ j) x = 1 / j * logb b x := by
  simp only [logb]
  rw [log_rpow hb]
  ring

/-- obrazec: »\log_x b = \dfrac{1}{\log_b x}« -/
theorem log_zamenjava (x b : ℝ) : logb x b = 1 / logb b x := by
  simp only [logb]
  rw [one_div_div]

/-- Eksponentna enačba a^x = c (a > 0, a ≠ 1).
obrazec: »a^x = c \Rightarrow x = \log_a c = \dfrac{\log c}{\log a}« -/
theorem eksponentna_enacba (a c x : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (h : a ^ x = c) :
    x = logb a c ∧ logb a c = logb 10 c / logb 10 a := by
  refine ⟨by rw [← h, logb_rpow ha ha1], ?_⟩
  simp only [logb]
  rw [div_div_div_cancel_right₀ (log_ne_zero_of_pos_of_ne_one (by norm_num) (by norm_num))]

/-- obrazec: »\ln 1 = 0,\ \ln e = 1« -/
theorem ln_ena_in_e : Real.log 1 = 0 ∧ Real.log (exp 1) = 1 := ⟨Real.log_one, Real.log_exp 1⟩

/-! ## Kompleksna števila -/

/-- obrazec: »i^4 = 1« -/
theorem i_na_cetrto : Complex.I ^ 4 = 1 := Complex.I_pow_four

/-- obrazec: »i^{4k + r} = i^r« -/
theorem i_potenca (k r : ℕ) : Complex.I ^ (4 * k + r) = Complex.I ^ r := by
  rw [pow_add, pow_mul, Complex.I_pow_four, one_pow, one_mul]

/-- z = a + bi, z̄ = a − bi.
obrazec: »z \cdot \bar{z} = (a + bi)(a - bi) = a^2 + b^2«
obrazec: »z \cdot \bar{z} = a^2 + b^2« -/
theorem z_krat_konjugirano (a b : ℝ) :
    ((a : ℂ) + b * Complex.I) * (starRingEnd ℂ) ((a : ℂ) + b * Complex.I) =
      ((a : ℂ) + b * Complex.I) * ((a : ℂ) - b * Complex.I) ∧
    ((a : ℂ) + b * Complex.I) * ((a : ℂ) - b * Complex.I) = (a : ℂ) ^ 2 + (b : ℂ) ^ 2 := by
  constructor
  · rw [map_add, map_mul, Complex.conj_ofReal, Complex.conj_ofReal, Complex.conj_I]
    ring
  · linear_combination (-(b : ℂ) ^ 2) * Complex.I_sq

/-- obrazec: »|z_1 z_2| = |z_1| \cdot |z_2|« -/
theorem absolutna_produkta (z₁ z₂ : ℂ) : ‖z₁ * z₂‖ = ‖z₁‖ * ‖z₂‖ := norm_mul z₁ z₂

/-- obrazec: »\left|\dfrac{z_1}{z_2}\right| = \dfrac{|z_1|}{|z_2|}« -/
theorem absolutna_kolicnika (z₁ z₂ : ℂ) : ‖z₁ / z₂‖ = ‖z₁‖ / ‖z₂‖ := norm_div z₁ z₂

/-- obrazec: »|iz| = |z|« -/
theorem absolutna_iz (z : ℂ) : ‖Complex.I * z‖ = ‖z‖ := by simp

/-- obrazec: »|z|^2 = |z^2|« -/
theorem absolutna_kvadrata (z : ℂ) : ‖z‖ ^ 2 = ‖z ^ 2‖ := (norm_pow z 2).symm

/-- obrazec: »(x + yi)^2 = x^2 - y^2 + 2xyi« -/
theorem kvadrat_kompleksnega (x y : ℝ) :
    ((x : ℂ) + y * Complex.I) ^ 2 = x ^ 2 - y ^ 2 + 2 * x * y * Complex.I := by
  linear_combination (y : ℂ) ^ 2 * Complex.I_sq

/-- obrazec: »(a + bi)^2 = a^2 + 2abi + b^2 i^2« -/
theorem kvadrat_kompleksnega' (a b : ℝ) :
    ((a : ℂ) + b * Complex.I) ^ 2 = a ^ 2 + 2 * a * b * Complex.I + b ^ 2 * Complex.I ^ 2 := by ring

/-- obrazec: »i(a + bi) = -b + ai« -/
theorem i_krat_kompleksno (a b : ℝ) : Complex.I * ((a : ℂ) + b * Complex.I) = -b + a * Complex.I := by
  linear_combination (b : ℂ) * Complex.I_sq

/-- obrazec: »\dfrac{z_1}{z_2} = \dfrac{z_1 \cdot \bar{z}_2}{z_2 \cdot \bar{z}_2}« -/
theorem deljenje_kompleksnih (z₁ z₂ : ℂ) (h : z₂ ≠ 0) :
    z₁ / z₂ = z₁ * (starRingEnd ℂ) z₂ / (z₂ * (starRingEnd ℂ) z₂) :=
  (mul_div_mul_right z₁ z₂ ((map_ne_zero _).2 h)).symm

/-- obrazec: »a + bi = c + di \iff a = c \land b = d« -/
theorem enakost_kompleksnih (a b c d : ℝ) :
    (a : ℂ) + b * Complex.I = c + d * Complex.I ↔ a = c ∧ b = d := by
  simp [Complex.ext_iff]

/-! ## Enačbe in neenačbe -/

/-- obrazec: »ax = b,\ a \ne 0: x = \frac{b}{a}«
obrazec: »ax = b,\ a \ne 0 \;\Rightarrow\; x = \dfrac{b}{a}« -/
theorem linearna_enacba (a b x : ℝ) (ha : a ≠ 0) : a * x = b ↔ x = b / a := by
  rw [eq_div_iff ha, mul_comm]

/-- obrazec: »a \cdot x < b \;\Rightarrow\; x < \dfrac{b}{a} \quad (a > 0)«
obrazec: »ax < b,\ a > 0 \;\Rightarrow\; x < \dfrac{b}{a}« -/
theorem linearna_neenacba_poz (a b x : ℝ) (ha : 0 < a) : a * x < b ↔ x < b / a := by
  rw [lt_div_iff₀ ha, mul_comm]

/-- obrazec: »ax > b,\ a > 0: x > \frac{b}{a}« -/
theorem linearna_neenacba_poz' (a b x : ℝ) (ha : 0 < a) : a * x > b ↔ x > b / a := by
  rw [gt_iff_lt, gt_iff_lt, div_lt_iff₀ ha, mul_comm]

/-- Deljenje z negativnim številom obrne neenačaj.
obrazec: »a \cdot x < b \;\Rightarrow\; x > \dfrac{b}{a} \quad (a < 0)«
obrazec: »ax < b,\ a < 0 \Rightarrow x > \frac{b}{a}«
obrazec: »ax < b,\ a < 0 \;\Rightarrow\; x > \dfrac{b}{a}« -/
theorem linearna_neenacba_neg (a b x : ℝ) (ha : a < 0) : a * x < b ↔ x > b / a := by
  rw [gt_iff_lt, div_lt_iff_of_neg ha, mul_comm]

/-- obrazec: »ax > b,\ a < 0: x < \frac{b}{a}« -/
theorem linearna_neenacba_neg' (a b x : ℝ) (ha : a < 0) : a * x > b ↔ x < b / a := by
  rw [gt_iff_lt, lt_div_iff_of_neg ha, mul_comm]

/-- obrazec: »0 \cdot x = b,\ b \ne 0: \text{ ni rešitve}«
obrazec: »a = 0,\ b \ne 0: \text{ni rešitve}«
obrazec: »ax = b:\ a = 0,\ b \ne 0 \Rightarrow \text{ni rešitve}« -/
theorem enacba_brez_resitve (b : ℝ) (hb : b ≠ 0) : {x : ℝ | 0 * x = b} = ∅ := by
  ext x
  simp only [zero_mul, Set.mem_ofPred_eq, Set.mem_empty_iff_false, iff_false]
  exact fun h => hb h.symm

/-- obrazec: »0 \cdot x = 0: x \in \mathbb{R}«
obrazec: »a = 0,\ b = 0: x \in \mathbb{R}« -/
theorem enacba_vsa_stevila : {x : ℝ | 0 * x = 0} = Set.univ := by
  ext x
  simp

/-- obrazec: »0 \cdot x < b,\ b > 0: x \in \mathbb{R}« -/
theorem neenacba_vsa_stevila (b : ℝ) (hb : 0 < b) : {x : ℝ | 0 * x < b} = Set.univ := by
  ext x
  simp [hb]

/-- obrazec: »0 \cdot x < b,\ b \le 0: x \in \emptyset« -/
theorem neenacba_brez_resitve (b : ℝ) (hb : b ≤ 0) : {x : ℝ | 0 * x < b} = ∅ := by
  ext x
  simp only [zero_mul, Set.mem_ofPred_eq, Set.mem_empty_iff_false, iff_false, not_lt]
  exact hb

/-- obrazec: »ax + b = cx + d \Rightarrow (a - c)x = d - b« -/
theorem prenos_clenov (a b c d x : ℝ) : a * x + b = c * x + d ↔ (a - c) * x = d - b := by
  constructor <;> intro h <;> linarith

/-- obrazec: »x^2 = k \Rightarrow x = \pm\sqrt{k}« -/
theorem cista_kvadratna (x k : ℝ) (hk : 0 ≤ k) : x ^ 2 = k ↔ x = √k ∨ x = -√k := by
  conv_lhs => rw [← sq_sqrt hk]
  exact sq_eq_sq_iff_eq_or_eq_neg

/-- obrazec: »A \cdot B = 0 \iff A = 0 \lor B = 0« -/
theorem produkt_nic (A B : ℝ) : A * B = 0 ↔ A = 0 ∨ B = 0 := mul_eq_zero

/-- obrazec: »x(ax + b) = 0 \Rightarrow x_1 = 0, \ x_2 = -\dfrac{b}{a}« -/
theorem izpostavljena_kvadratna (a b x : ℝ) (ha : a ≠ 0) : x * (a * x + b) = 0 ↔ x = 0 ∨ x = -b / a := by
  rw [mul_eq_zero, eq_div_iff ha]
  exact or_congr_right ⟨fun h => by linarith, fun h => by linarith⟩

/-- obrazec: »a(x - p)^2 + q = 0 \;\Rightarrow\; x = p \pm \sqrt{-\dfrac{q}{a}}« -/
theorem temenska_enacba (a p q x : ℝ) (ha : a ≠ 0) (hq : 0 ≤ -q / a) :
    a * (x - p) ^ 2 + q = 0 ↔ x = p + √(-q / a) ∨ x = p - √(-q / a) := by
  have e : a * (x - p) ^ 2 + q = 0 ↔ (x - p) ^ 2 = -q / a := by
    rw [eq_div_iff ha]
    constructor <;> intro h <;> linarith
  rw [e, cista_kvadratna _ _ hq]
  exact or_congr ⟨fun h => by linarith, fun h => by linarith⟩ ⟨fun h => by linarith, fun h => by linarith⟩

/-- obrazec: »|u| < b \iff -b < u < b« -/
theorem absolutna_manj (u b : ℝ) : |u| < b ↔ -b < u ∧ u < b := abs_lt

/-- obrazec: »|u| \le b \iff -b \le u \le b« -/
theorem absolutna_najvec (u b : ℝ) : |u| ≤ b ↔ -b ≤ u ∧ u ≤ b := abs_le

/-- obrazec: »|u| \ge b \iff u \le -b \lor u \ge b« -/
theorem absolutna_vsaj (u b : ℝ) : |u| ≥ b ↔ u ≤ -b ∨ u ≥ b := by
  rw [ge_iff_le, le_abs', ge_iff_le]

/-- obrazec: »|x - c| \le \Delta \iff c - \Delta \le x \le c + \Delta« -/
theorem okolica (x c Δ : ℝ) : |x - c| ≤ Δ ↔ c - Δ ≤ x ∧ x ≤ c + Δ := by
  rw [abs_sub_le_iff]
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- obrazec: »|A| = d,\ d \ge 0 \Leftrightarrow A = d \text{ ali } A = -d« -/
theorem absolutna_enacba (A d : ℝ) (hd : 0 ≤ d) : |A| = d ↔ A = d ∨ A = -d := abs_eq hd

/-- obrazec: »|A| = d,\ d < 0: \text{ ni rešitev}« -/
theorem absolutna_enacba_neg (A d : ℝ) (hd : d < 0) : |A| ≠ d := fun h => by linarith [abs_nonneg A]

/-- obrazec: »a \le x \le b:\ |x - a| + |x - b| = b - a« -/
theorem vsota_razdalj (a b x : ℝ) (h1 : a ≤ x) (h2 : x ≤ b) : |x - a| + |x - b| = b - a := by
  rw [abs_of_nonneg (by linarith), abs_of_nonpos (by linarith)]
  ring

/-- obrazec: »|x - p| \ge 0« -/
theorem absolutna_nenegativna (x p : ℝ) : |x - p| ≥ 0 := abs_nonneg _

/-- Korenska enačba (A ≥ 0).
obrazec: »\sqrt{A} = B \Leftrightarrow A = B^2 \text{ in } B \ge 0«
obrazec: »\sqrt{A} = B \Rightarrow A = B^2«
obrazec: »\sqrt{u} = q \Rightarrow u = q^2«
obrazec: »\sqrt{A} = c,\ c \ge 0 \Rightarrow A = c^2« -/
theorem korenska_enacba (A B : ℝ) (hA : 0 ≤ A) : √A = B ↔ A = B ^ 2 ∧ 0 ≤ B := by
  constructor
  · rintro rfl
    exact ⟨(sq_sqrt hA).symm, sqrt_nonneg A⟩
  · rintro ⟨rfl, hB⟩
    exact sqrt_sq hB

/-- obrazec: »\lfloor u \rfloor = k \Leftrightarrow k \le u < k + 1« -/
theorem celi_del (u : ℝ) (k : ℤ) : ⌊u⌋ = k ↔ (k : ℝ) ≤ u ∧ u < k + 1 := Int.floor_eq_iff

/-! ## Kvadratna in kubična enačba -/

/-- Vieta: x₁ ≠ x₂ sta rešitvi ax² + bx + c = 0 (a ≠ 0) v poljubnem polju (realni ali kompleksni rešitvi);
pri dvojni rešitvi `vieta_dvojna`.
obrazec: »x_1 x_2 = \dfrac{c}{a}«
obrazec: »x_1 + x_2 = -\tfrac{b}{a}, \; x_1 x_2 = \tfrac{c}{a}«
obrazec: »x_1 + x_2 = -\dfrac{b}{a}, \quad x_1 x_2 = \dfrac{c}{a}«
obrazec: »\alpha + \beta = -\dfrac{b}{a},\quad \alpha\beta = \dfrac{c}{a}«
obrazec: »\alpha + \beta = -\dfrac{b}{a}«
obrazec: »\alpha\beta = \dfrac{c}{a}« -/
theorem vieta {K : Type*} [Field K] (a b c x₁ x₂ : K) (ha : a ≠ 0) (hne : x₁ ≠ x₂)
    (h₁ : a * x₁ ^ 2 + b * x₁ + c = 0) (h₂ : a * x₂ ^ 2 + b * x₂ + c = 0) :
    x₁ + x₂ = -b / a ∧ x₁ * x₂ = c / a := by
  have h : (x₁ - x₂) * (a * (x₁ + x₂) + b) = 0 := by linear_combination h₁ - h₂
  have hs : a * (x₁ + x₂) + b = 0 := (mul_eq_zero.1 h).resolve_left (sub_ne_zero.2 hne)
  constructor
  · rw [eq_div_iff ha]
    linear_combination hs
  · rw [eq_div_iff ha]
    linear_combination -h₁ + x₁ * hs

/-- Vieta pri dvojni rešitvi (D = 0): x₁ = x₂ = x₀. -/
theorem vieta_dvojna (a b c x₀ : ℝ) (ha : a ≠ 0) (hD : b ^ 2 - 4 * a * c = 0)
    (h : a * x₀ ^ 2 + b * x₀ + c = 0) : x₀ + x₀ = -b / a ∧ x₀ * x₀ = c / a := by
  have h2 : (2 * a * x₀ + b) ^ 2 = 0 := by linear_combination 4 * a * h + hD
  have h3 : 2 * a * x₀ + b = 0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 h2
  constructor
  · rw [eq_div_iff ha]
    linear_combination h3
  · rw [eq_div_iff ha]
    linear_combination -h + x₀ * h3

/-- Normirana enačba x² + px + q = 0 z rešitvama x₁ ≠ x₂ (poljubno polje, tudi kompleksni rešitvi).
obrazec: »x_1 + x_2 = -p«
obrazec: »x_1 \cdot x_2 = q«
obrazec: »x_1 + x_2 = -b«
obrazec: »x_1 \cdot x_2 = c« -/
theorem vieta_normirana {K : Type*} [Field K] (p q x₁ x₂ : K) (hne : x₁ ≠ x₂)
    (h₁ : x₁ ^ 2 + p * x₁ + q = 0) (h₂ : x₂ ^ 2 + p * x₂ + q = 0) : x₁ + x₂ = -p ∧ x₁ * x₂ = q := by
  have := vieta 1 p q x₁ x₂ one_ne_zero hne (by linear_combination h₁) (by linear_combination h₂)
  simpa using this

/-- Normirana enačba x² + px + q = 0 z dvojno rešitvijo x₁ = x₂ = x₀ (D = p² − 4q = 0).
obrazec: »x_1 + x_2 = -p«
obrazec: »x_1 \cdot x_2 = q«
obrazec: »x_1 + x_2 = -b«
obrazec: »x_1 \cdot x_2 = c« -/
theorem vieta_normirana_dvojna (p q x₀ : ℝ) (hD : p ^ 2 - 4 * q = 0) (h : x₀ ^ 2 + p * x₀ + q = 0) :
    x₀ + x₀ = -p ∧ x₀ * x₀ = q := by
  have := vieta_dvojna 1 p q x₀ one_ne_zero (by linear_combination hD) (by linear_combination h)
  simpa using this

/-- Razcep kvadratne funkcije z ničlama x₁ ≠ x₂.
obrazec: »f(x) = a(x - x_1)(x - x_2)«
pogoj: »x_1 \ne x_2« -/
theorem razcep_kvadratne (a b c x₁ x₂ : ℝ) (hne : x₁ ≠ x₂)
    (h₁ : a * x₁ ^ 2 + b * x₁ + c = 0) (h₂ : a * x₂ ^ 2 + b * x₂ + c = 0) (x : ℝ) :
    a * x ^ 2 + b * x + c = a * (x - x₁) * (x - x₂) := by
  have h : (x₁ - x₂) * (a * (x₁ + x₂) + b) = 0 := by linear_combination h₁ - h₂
  have hs : a * (x₁ + x₂) + b = 0 := (mul_eq_zero.1 h).resolve_left (sub_ne_zero.2 hne)
  have hc : a * x₁ * x₂ - c = 0 := by linear_combination -h₁ + x₁ * hs
  linear_combination x * hs - hc

/-- obrazec: »x^2 + bx + c = (x - x_1)(x - x_2)«
pogoj: »x_1 \ne x_2« -/
theorem razcep_normirane (b c x₁ x₂ : ℝ) (hne : x₁ ≠ x₂)
    (h₁ : x₁ ^ 2 + b * x₁ + c = 0) (h₂ : x₂ ^ 2 + b * x₂ + c = 0) (x : ℝ) :
    x ^ 2 + b * x + c = (x - x₁) * (x - x₂) := by
  have := razcep_kvadratne 1 b c x₁ x₂ hne (by linarith) (by linarith) x
  simpa using this

/-- Temenska oblika: p = −b/(2a), q = −D/(4a), D = b² − 4ac (a ≠ 0); da je T(p, q) teme, pove `teme_parabole`.
obrazec: »f(x) = a(x - p)^2 + q«
obrazec: »y = a(x - p)^2 + q« -/
theorem temenska_oblika (a b c x : ℝ) (ha : a ≠ 0) :
    a * x ^ 2 + b * x + c = a * (x - -b / (2 * a)) ^ 2 + -(b ^ 2 - 4 * a * c) / (4 * a) := by
  field_simp
  ring

/-- Temenska oblika s temenom T(p, q): f(p) = q; pri a > 0 je q najmanjša vrednost f, pri a < 0 največja.
obrazec: »f(x) = a(x - p)^2 + q, \ T(p, q)« -/
theorem teme_parabole (a b c p q : ℝ) (ha : a ≠ 0) (hp : p = -b / (2 * a)) (hq : q = -(b ^ 2 - 4 * a * c) / (4 * a)) :
    (∀ x, a * x ^ 2 + b * x + c = a * (x - p) ^ 2 + q) ∧ a * p ^ 2 + b * p + c = q ∧
      (0 < a → ∀ x, q ≤ a * x ^ 2 + b * x + c) ∧ (a < 0 → ∀ x, a * x ^ 2 + b * x + c ≤ q) := by
  subst hp hq
  have hf := fun x => temenska_oblika a b c x ha
  refine ⟨hf, by rw [hf]; ring, fun h x => ?_, fun h x => ?_⟩ <;> rw [hf]
  · nlinarith [mul_nonneg h.le (sq_nonneg (x - -b / (2 * a)))]
  · nlinarith [mul_nonneg (neg_nonneg.2 h.le) (sq_nonneg (x - -b / (2 * a)))]

/-- obrazec: »q = f(p) = -\dfrac{D}{4a}« -/
theorem teme_vrednost (a b c : ℝ) (ha : a ≠ 0) :
    a * (-b / (2 * a)) ^ 2 + b * (-b / (2 * a)) + c = -(b ^ 2 - 4 * a * c) / (4 * a) := by
  field_simp
  ring

/-- Abscisa temena je razpolovišče ničel x₁ ≠ x₂.
obrazec: »p = \dfrac{x_1 + x_2}{2}«
pogoj: »x_1 \ne x_2« -/
theorem teme_med_niclama (a b c x₁ x₂ : ℝ) (ha : a ≠ 0) (hne : x₁ ≠ x₂)
    (h₁ : a * x₁ ^ 2 + b * x₁ + c = 0) (h₂ : a * x₂ ^ 2 + b * x₂ + c = 0) : -b / (2 * a) = (x₁ + x₂) / 2 := by
  rw [(vieta a b c x₁ x₂ ha hne h₁ h₂).1]
  field_simp

/-- obrazec: »a > 0,\ D < 0 \;\Rightarrow\; f(x) > 0 \text{ za vse } x« -/
theorem pozitivna_kvadratna (a b c : ℝ) (ha : 0 < a) (hD : b ^ 2 - 4 * a * c < 0) (x : ℝ) :
    0 < a * x ^ 2 + b * x + c := by
  nlinarith [sq_nonneg (2 * a * x + b)]

/-- Kvadratna neenačba pri a > 0 in ničlah x₁ < x₂.
obrazec: »a > 0: \ f(x) \le 0 \iff x_1 \le x \le x_2«
obrazec: »a > 0:\ ax^2 + bx + c < 0 \text{ med ničlama}«
pogoj: »x_1 < x_2« -/
theorem kvadratna_neenacba (a b c x₁ x₂ : ℝ) (ha : 0 < a) (h12 : x₁ < x₂)
    (h₁ : a * x₁ ^ 2 + b * x₁ + c = 0) (h₂ : a * x₂ ^ 2 + b * x₂ + c = 0) (x : ℝ) :
    (a * x ^ 2 + b * x + c ≤ 0 ↔ x₁ ≤ x ∧ x ≤ x₂) ∧ (a * x ^ 2 + b * x + c < 0 ↔ x₁ < x ∧ x < x₂) := by
  rw [razcep_kvadratne a b c x₁ x₂ h12.ne h₁ h₂ x]
  constructor
  · constructor
    · intro h
      by_contra hc
      rcases not_and_or.1 hc with hc | hc <;> push Not at hc
      · nlinarith [mul_pos (mul_pos ha (sub_pos.2 hc)) (sub_pos.2 (hc.trans h12))]
      · nlinarith [mul_pos (mul_pos ha (sub_pos.2 hc)) (sub_pos.2 (h12.trans hc))]
    · rintro ⟨h1, h2⟩
      nlinarith [mul_nonneg (mul_nonneg ha.le (sub_nonneg.2 h1)) (sub_nonneg.2 h2)]
  · constructor
    · intro h
      by_contra hc
      rcases not_and_or.1 hc with hc | hc <;> push Not at hc
      · nlinarith [mul_nonneg (mul_nonneg ha.le (sub_nonneg.2 hc)) (sub_nonneg.2 (hc.trans h12.le))]
      · nlinarith [mul_nonneg (mul_nonneg ha.le (sub_nonneg.2 hc)) (sub_nonneg.2 (h12.le.trans hc))]
    · rintro ⟨h1, h2⟩
      nlinarith [mul_pos (mul_pos ha (sub_pos.2 h1)) (sub_pos.2 h2)]

/-- Vieta za kubično enačbo ax³ + bx² + cx + d = 0 z rešitvami α, β, γ (štete z večkratnostjo:
ax³ + bx² + cx + d = a(x − α)(x − β)(x − γ)).
obrazec: »\alpha + \beta + \gamma = -\dfrac{b}{a}«
obrazec: »\alpha + \beta + \gamma = -\dfrac{b}{a},\quad \alpha\beta\gamma = -\dfrac{d}{a}« -/
theorem vieta_kubicna (a b c d α β γ : ℝ) (ha : a ≠ 0)
    (h : ∀ x, a * x ^ 3 + b * x ^ 2 + c * x + d = a * (x - α) * (x - β) * (x - γ)) :
    α + β + γ = -b / a ∧ α * β * γ = -d / a := by
  constructor
  · rw [eq_div_iff ha]
    linear_combination (h 1 + h (-1)) / 2 - h 0
  · rw [eq_div_iff ha]
    linear_combination h 0

/-! ## Kotne funkcije (stopinje v radianih: 180° = π) -/

/-- obrazec: »\sin(\alpha + \beta) = \sin\alpha\cos\beta + \cos\alpha\sin\beta«
obrazec: »\sin(A+B) = \sin A\cos B + \cos A \sin B«
obrazec: »\sin(x + y) = \sin x\cos y + \cos x\sin y« -/
theorem sinus_vsote (α β : ℝ) : sin (α + β) = sin α * cos β + cos α * sin β := sin_add α β

/-- obrazec: »\sin(\alpha - \beta) = \sin\alpha\cos\beta - \cos\alpha\sin\beta« -/
theorem sinus_razlike (α β : ℝ) : sin (α - β) = sin α * cos β - cos α * sin β := sin_sub α β

/-- obrazec: »\sin(x \pm y) = \sin x\cos y \pm \cos x\sin y« -/
theorem sinus_vsote_razlike (x y : ℝ) :
    sin (x + y) = sin x * cos y + cos x * sin y ∧ sin (x - y) = sin x * cos y - cos x * sin y :=
  ⟨sin_add x y, sin_sub x y⟩

/-- obrazec: »\cos(\alpha + \beta) = \cos\alpha\cos\beta - \sin\alpha\sin\beta«
obrazec: »\cos(A + B) = \cos A\cos B - \sin A\sin B« -/
theorem kosinus_vsote (α β : ℝ) : cos (α + β) = cos α * cos β - sin α * sin β := cos_add α β

/-- obrazec: »\cos(\alpha - \beta) = \cos\alpha\cos\beta + \sin\alpha\sin\beta«
obrazec: »\cos(x - y) = \cos x\cos y + \sin x\sin y« -/
theorem kosinus_razlike (α β : ℝ) : cos (α - β) = cos α * cos β + sin α * sin β := cos_sub α β

/-- cos α ≠ 0, cos β ≠ 0 (tan α, tan β obstajata).
obrazec: »\tan(\alpha + \beta) = \dfrac{\tan\alpha + \tan\beta}{1 - \tan\alpha\tan\beta}« -/
theorem tangens_vsote (α β : ℝ) (hα : cos α ≠ 0) (hβ : cos β ≠ 0) :
    tan (α + β) = (tan α + tan β) / (1 - tan α * tan β) := by
  have e1 : tan α + tan β = (sin α * cos β + cos α * sin β) / (cos α * cos β) := by
    rw [tan_eq_sin_div_cos, tan_eq_sin_div_cos, div_add_div _ _ hα hβ]
  have e2 : 1 - tan α * tan β = (cos α * cos β - sin α * sin β) / (cos α * cos β) := by
    rw [tan_eq_sin_div_cos, tan_eq_sin_div_cos, div_mul_div_comm, one_sub_div (mul_ne_zero hα hβ)]
  rw [e1, e2, div_div_div_cancel_right₀ (mul_ne_zero hα hβ), tan_eq_sin_div_cos, sin_add, cos_add]

/-- cos α ≠ 0, cos β ≠ 0.
obrazec: »\tan(\alpha - \beta) = \dfrac{\tan\alpha - \tan\beta}{1 + \tan\alpha\tan\beta}« -/
theorem tangens_razlike (α β : ℝ) (hα : cos α ≠ 0) (hβ : cos β ≠ 0) :
    tan (α - β) = (tan α - tan β) / (1 + tan α * tan β) := by
  have e1 : tan α - tan β = (sin α * cos β - cos α * sin β) / (cos α * cos β) := by
    rw [tan_eq_sin_div_cos, tan_eq_sin_div_cos, div_sub_div _ _ hα hβ]
  have e2 : 1 + tan α * tan β = (cos α * cos β + sin α * sin β) / (cos α * cos β) := by
    rw [tan_eq_sin_div_cos, tan_eq_sin_div_cos, div_mul_div_comm, one_add_div (mul_ne_zero hα hβ)]
  rw [e1, e2, div_div_div_cancel_right₀ (mul_ne_zero hα hβ), tan_eq_sin_div_cos, sin_sub, cos_sub]

/-- obrazec: »\sin 2\alpha = 2\sin\alpha\cos\alpha«
obrazec: »\sin 2\theta = 2\sin\theta\cos\theta« -/
theorem sinus_dvojnega (α : ℝ) : sin (2 * α) = 2 * sin α * cos α := sin_two_mul α

/-- obrazec: »\cos 2\alpha = \cos^2\alpha - \sin^2\alpha«
obrazec: »\cos 2x = \cos^2 x - \sin^2 x« -/
theorem kosinus_dvojnega (x : ℝ) : cos (2 * x) = cos x ^ 2 - sin x ^ 2 := by
  rw [cos_two_mul]
  linarith [sin_sq_add_cos_sq x]

/-- obrazec: »\cos 2x = 1 - 2\sin^2 x«
obrazec: »\cos 2\theta = 1 - 2\sin^2\theta« -/
theorem kosinus_dvojnega_sinus (x : ℝ) : cos (2 * x) = 1 - 2 * sin x ^ 2 := by
  rw [cos_two_mul]
  linarith [sin_sq_add_cos_sq x]

/-- obrazec: »\cos 2x = 2\cos^2 x - 1 = 1 - 2\sin^2 x« -/
theorem kosinus_dvojnega_oba (x : ℝ) : cos (2 * x) = 2 * cos x ^ 2 - 1 ∧ 2 * cos x ^ 2 - 1 = 1 - 2 * sin x ^ 2 :=
  ⟨cos_two_mul x, by linarith [sin_sq_add_cos_sq x]⟩

/-- obrazec: »1 - \cos\theta = 2\sin^2\dfrac{\theta}{2}« -/
theorem ena_minus_kosinus (θ : ℝ) : 1 - cos θ = 2 * sin (θ / 2) ^ 2 := by
  have h := cos_two_mul (θ / 2)
  rw [show 2 * (θ / 2) = θ by ring] at h
  rw [h]
  linarith [sin_sq_add_cos_sq (θ / 2)]

/-- cos α ≠ 0.
obrazec: »\tan 2\alpha = \dfrac{2\tan\alpha}{1 - \tan^2\alpha}«
obrazec: »\tan 2x = \dfrac{2\tan x}{1 - \tan^2 x}«
obrazec: »\tan 2\theta = \dfrac{2\tan\theta}{1 - \tan^2\theta}« -/
theorem tangens_dvojnega (α : ℝ) (h : cos α ≠ 0) : tan (2 * α) = 2 * tan α / (1 - tan α ^ 2) := by
  rw [two_mul, tangens_vsote α α h h, sq]
  ring

/-- obrazec: »\tan 2\alpha = \dfrac{\sin 2\alpha}{\cos 2\alpha} = \dfrac{2\sin\alpha\cos\alpha}{\cos^2\alpha - \sin^2\alpha}« -/
theorem tangens_dvojnega' (α : ℝ) :
    tan (2 * α) = sin (2 * α) / cos (2 * α) ∧
      sin (2 * α) / cos (2 * α) = 2 * sin α * cos α / (cos α ^ 2 - sin α ^ 2) :=
  ⟨tan_eq_sin_div_cos _, by rw [sin_two_mul, kosinus_dvojnega]⟩

/-- cos x ≠ 0.
obrazec: »\cos 2x = \dfrac{1 - \tan^2 x}{1 + \tan^2 x}« -/
theorem kosinus_dvojnega_tangens (x : ℝ) (h : cos x ≠ 0) : cos (2 * x) = (1 - tan x ^ 2) / (1 + tan x ^ 2) := by
  have hc2 : cos x ^ 2 ≠ 0 := pow_ne_zero 2 h
  rw [tan_eq_sin_div_cos, div_pow, one_sub_div hc2, one_add_div hc2, div_div_div_cancel_right₀ hc2,
    add_comm (cos x ^ 2), sin_sq_add_cos_sq, div_one, kosinus_dvojnega]

/-- cos x ≠ 0.
obrazec: »\sin 2x = \dfrac{2\tan x}{1 + \tan^2 x}« -/
theorem sinus_dvojnega_tangens (x : ℝ) (h : cos x ≠ 0) : sin (2 * x) = 2 * tan x / (1 + tan x ^ 2) := by
  have hc2 : cos x ^ 2 ≠ 0 := pow_ne_zero 2 h
  have ht : 1 + tan x ^ 2 = 1 / cos x ^ 2 := by
    rw [tan_eq_sin_div_cos, div_pow, one_add_div hc2, add_comm (cos x ^ 2), sin_sq_add_cos_sq]
  rw [ht, sin_two_mul, tan_eq_sin_div_cos]
  field_simp

/-- 180° = π.
obrazec: »\sin(180^\circ - \varphi) = \sin\varphi« -/
theorem sin_180_minus (φ : ℝ) : sin (π - φ) = sin φ := sin_pi_sub φ

/-- obrazec: »\cos(180^\circ - \varphi) = -\cos\varphi«
obrazec: »\cos(180^\circ - \alpha) = -\cos\alpha« -/
theorem cos_180_minus (φ : ℝ) : cos (π - φ) = -cos φ := cos_pi_sub φ

/-- obrazec: »\sin(180^\circ - \alpha) = \sin\alpha,\ \cos(180^\circ - \alpha) = -\cos\alpha« -/
theorem sin_cos_180_minus (α : ℝ) : sin (π - α) = sin α ∧ cos (π - α) = -cos α := ⟨sin_pi_sub α, cos_pi_sub α⟩

/-- obrazec: »\sin(180^\circ + \varphi) = -\sin\varphi« -/
theorem sin_180_plus (φ : ℝ) : sin (π + φ) = -sin φ := by rw [add_comm, sin_add_pi]

/-- obrazec: »\cos(180^\circ + \varphi) = -\cos\varphi« -/
theorem cos_180_plus (φ : ℝ) : cos (π + φ) = -cos φ := by rw [add_comm, cos_add_pi]

/-- obrazec: »\tan(180^\circ + \varphi) = \tan\varphi« -/
theorem tan_180_plus (φ : ℝ) : tan (π + φ) = tan φ := by rw [add_comm, tan_periodic φ]

/-- obrazec: »\tan(180^\circ - \varphi) = -\tan\varphi« -/
theorem tan_180_minus (φ : ℝ) : tan (π - φ) = -tan φ := by
  rw [tan_eq_sin_div_cos, tan_eq_sin_div_cos, sin_pi_sub, cos_pi_sub, div_neg]

/-- 360° = 2π.
obrazec: »\sin(360^\circ - \varphi) = -\sin\varphi« -/
theorem sin_360_minus (φ : ℝ) : sin (2 * π - φ) = -sin φ := sin_two_pi_sub φ

/-- obrazec: »\cos(360^\circ - \varphi) = \cos\varphi« -/
theorem cos_360_minus (φ : ℝ) : cos (2 * π - φ) = cos φ := cos_two_pi_sub φ

/-- obrazec: »\tan(360^\circ - \varphi) = -\tan\varphi« -/
theorem tan_360_minus (φ : ℝ) : tan (2 * π - φ) = -tan φ := by
  rw [tan_eq_sin_div_cos, tan_eq_sin_div_cos, sin_two_pi_sub, cos_two_pi_sub, neg_div]

/-- obrazec: »-1 \le \sin x \le 1« -/
theorem sinus_omejen (x : ℝ) : -1 ≤ sin x ∧ sin x ≤ 1 := ⟨neg_one_le_sin x, sin_le_one x⟩

/-- obrazec: »-1 \le \cos x \le 1« -/
theorem kosinus_omejen (x : ℝ) : -1 ≤ cos x ∧ cos x ≤ 1 := ⟨neg_one_le_cos x, cos_le_one x⟩

/-- Vse rešitve enačbe cos x = cos x₀ (k ∈ ℤ); v [0, 2π) sta x₁ = x₀ in x₂ = 2π − x₀ (360° = 2π).
obrazec: »x = \pm x_0 + 2k\pi«
obrazec: »x_2 = 360^\circ - x_1«
obrazec: »t_2 = 360^\circ - t_1,\ \text{perioda } 360^\circ« -/
theorem kosinusna_enacba (x x₀ : ℝ) : cos x = cos x₀ ↔ ∃ k : ℤ, x = x₀ + 2 * k * π ∨ x = -x₀ + 2 * k * π := by
  rw [eq_comm, cos_eq_cos_iff]
  exact exists_congr fun k => or_congr ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩
    ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩

/-- Vse rešitve enačbe sin x = sin x₀ (k ∈ ℤ); 180° = π.
obrazec: »x_1 = x_0 + 2k\pi,\ x_2 = \pi - x_0 + 2k\pi«
obrazec: »x_2 = 180^\circ - x_1«
obrazec: »t_2 = 180^\circ - t_1,\ \text{perioda } 360^\circ«
obrazec: »\beta_2 = 180^\circ - \beta_1« -/
theorem sinusna_enacba (x x₀ : ℝ) :
    sin x = sin x₀ ↔ ∃ k : ℤ, x = x₀ + 2 * k * π ∨ x = π - x₀ + 2 * k * π := by
  rw [eq_comm, sin_eq_sin_iff]
  exact exists_congr fun k => or_congr ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩
    ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩

/-- Rešitve cos y = c (|c| ≤ 1) z y₁ = arccos c, y₂ = 2π − y₁.
obrazec: »\cos y = c:\ y_1 = \arccos c,\ y_2 = 2\pi - y_1« -/
theorem kosinusna_enacba_arccos (y c : ℝ) (h1 : -1 ≤ c) (h2 : c ≤ 1) :
    cos y = c ↔ ∃ k : ℤ, y = arccos c + 2 * k * π ∨ y = 2 * π - arccos c + 2 * k * π := by
  conv_lhs => rw [← cos_arccos h1 h2]
  rw [kosinusna_enacba]
  constructor
  · rintro ⟨k, h | h⟩
    · exact ⟨k, Or.inl h⟩
    · exact ⟨k - 1, Or.inr (by push_cast; linear_combination h)⟩
  · rintro ⟨k, h | h⟩
    · exact ⟨k, Or.inl h⟩
    · exact ⟨k + 1, Or.inr (by push_cast; linear_combination h)⟩

/-- Rešitve sin y = c (|c| ≤ 1) z y₁ = arcsin c, y₂ = π − y₁.
obrazec: »\sin y = c:\ y_1 = \arcsin c,\ y_2 = \pi - y_1« -/
theorem sinusna_enacba_arcsin (y c : ℝ) (h1 : -1 ≤ c) (h2 : c ≤ 1) :
    sin y = c ↔ ∃ k : ℤ, y = arcsin c + 2 * k * π ∨ y = π - arcsin c + 2 * k * π := by
  conv_lhs => rw [← sin_arcsin h1 h2]
  exact sinusna_enacba y (arcsin c)

/-- Vse rešitve tan x = tan x₀ (cos x, cos x₀ ≠ 0, k ∈ ℤ); 180° = π.
obrazec: »x = x_0 + k\pi«
obrazec: »t = t_0 + k \cdot 180^\circ«
obrazec: »x_2 = x_1 + 180^\circ« -/
theorem tangensna_enacba (x x₀ : ℝ) (h : cos x ≠ 0) (h₀ : cos x₀ ≠ 0) :
    tan x = tan x₀ ↔ ∃ k : ℤ, x = x₀ + k * π := by
  rw [tan_eq_sin_div_cos, tan_eq_sin_div_cos, div_eq_div_iff h h₀]
  have e : sin x * cos x₀ = sin x₀ * cos x ↔ sin (x - x₀) = 0 := by
    rw [sin_sub]
    constructor <;> intro h <;> linarith
  rw [e, sin_eq_zero_iff]
  exact exists_congr fun k => ⟨fun h => by linarith, fun h => by linarith⟩

/-- arcsin(sin x) = x natanko za x ∈ [−π/2, π/2] (= [−90°, 90°]).
obrazec: »\arcsin(\sin x) = x \text{ le za } x \in \left[-\frac{\pi}{2}, \frac{\pi}{2}\right]«
obrazec: »\arcsin(\sin x) = x \text{ le za } x \in [-90^\circ, 90^\circ]«
obrazec: »\sin^{-1}(\sin\,\theta) = \theta \iff \theta \in \left[-\frac{\pi}{2}, \frac{\pi}{2}\right]« -/
theorem arcsin_sin_iff (x : ℝ) : arcsin (sin x) = x ↔ x ∈ Set.Icc (-(π / 2)) (π / 2) := by
  constructor
  · intro h
    rw [← h]
    exact ⟨neg_pi_div_two_le_arcsin _, arcsin_le_pi_div_two _⟩
  · rintro ⟨h1, h2⟩
    exact arcsin_sin h1 h2

/-- arccos(cos x) = x natanko za x ∈ [0, π] (= [0°, 180°]).
obrazec: »\arccos(\cos x) = x \text{ le za } x \in [0, \pi]«
obrazec: »\arccos(\cos x) = x \text{ le za } x \in [0^\circ, 180^\circ]«
obrazec: »\cos^{-1}(\cos\,\theta) = \theta \iff \theta \in [0, \pi]« -/
theorem arccos_cos_iff (x : ℝ) : arccos (cos x) = x ↔ x ∈ Set.Icc 0 π := by
  constructor
  · intro h
    rw [← h]
    exact ⟨arccos_nonneg _, arccos_le_pi _⟩
  · rintro ⟨h1, h2⟩
    exact arccos_cos h1 h2

/-- arctan(tan x) = x natanko za x ∈ (−π/2, π/2) (= (−90°, 90°)).
obrazec: »\arctan(\tan x) = x \text{ le za } x \in \left(-\frac{\pi}{2}, \frac{\pi}{2}\right)«
obrazec: »\arctan(\tan x) = x \text{ le za } x \in (-90^\circ, 90^\circ)«
obrazec: »\tan^{-1}(\tan\,\theta) = \theta \iff \theta \in \left(-\frac{\pi}{2}, \frac{\pi}{2}\right)« -/
theorem arctan_tan_iff (x : ℝ) : arctan (tan x) = x ↔ x ∈ Set.Ioo (-(π / 2)) (π / 2) := by
  constructor
  · intro h
    rw [← h]
    exact ⟨neg_pi_div_two_lt_arctan _, arctan_lt_pi_div_two _⟩
  · rintro ⟨h1, h2⟩
    exact arctan_tan h1 h2

/-- obrazec: »\sin^{-1}x + \cos^{-1}x = \dfrac{\pi}{2}« -/
theorem arcsin_plus_arccos (x : ℝ) : arcsin x + arccos x = π / 2 := by
  rw [arccos_eq_pi_div_two_sub_arcsin]
  ring

/-- 180° = π.
obrazec: »\cos^{-1}(-x) = 180^\circ - \cos^{-1}x,\quad \sin^{-1}(-x) = -\sin^{-1}x« -/
theorem arccos_arcsin_neg (x : ℝ) : arccos (-x) = π - arccos x ∧ arcsin (-x) = -arcsin x :=
  ⟨arccos_neg x, arcsin_neg x⟩

/-! ## Limite -/

/-- obrazec: »\lim_{x \to 0} \dfrac{\sin x}{x} = 1« -/
theorem limita_sin_x : Tendsto (fun x : ℝ => sin x / x) (𝓝[≠] 0) (𝓝 1) :=
  tendsto_sin_div_nhdsNE_zero

/-- obrazec: »\lim_{x \to 0} \dfrac{\sin x}{x} = \lim_{x \to 0} \dfrac{\tan x}{x} = 1« -/
theorem limita_sin_tan :
    Tendsto (fun x : ℝ => sin x / x) (𝓝[≠] 0) (𝓝 1) ∧ Tendsto (fun x : ℝ => tan x / x) (𝓝[≠] 0) (𝓝 1) := by
  refine ⟨tendsto_sin_div_nhdsNE_zero, ?_⟩
  have hc : Tendsto (fun x : ℝ => (cos x)⁻¹) (𝓝[≠] 0) (𝓝 1) := by
    have h := (continuous_cos.tendsto (0 : ℝ)).inv₀ (by simp)
    rw [cos_zero, inv_one] at h
    exact h.mono_left nhdsWithin_le_nhds
  have := tendsto_sin_div_nhdsNE_zero.mul hc
  rw [one_mul] at this
  refine this.congr fun x => ?_
  rw [tan_eq_sin_div_cos]
  ring

/-- obrazec: »\lim_{n \to \infty} \dfrac{1}{n} = 0« -/
theorem limita_1_n : Tendsto (fun n : ℕ => 1 / (n : ℝ)) atTop (𝓝 0) :=
  tendsto_one_div_atTop_nhds_zero_nat

/-- Realni k > 0.
obrazec: »\lim_{x \to \infty} \dfrac{1}{x^k} = 0\quad (k > 0)« -/
theorem limita_1_xk (k : ℝ) (hk : 0 < k) : Tendsto (fun x : ℝ => 1 / x ^ k) atTop (𝓝 0) :=
  (tendsto_rpow_neg_atTop hk).congr' ((eventually_gt_atTop 0).mono fun x hx => by
    show x ^ (-k) = 1 / x ^ k
    rw [rpow_neg hx.le, one_div])

/-- Isto brez pogoja v obrazcu (pri k ≤ 0 limita ni 0).
obrazec: »\lim_{x \to \infty} \dfrac{1}{x^k} = 0«
pogoj: »k > 0« -/
theorem limita_1_xk_pogoj (k : ℝ) (hk : 0 < k) : Tendsto (fun x : ℝ => 1 / x ^ k) atTop (𝓝 0) := limita_1_xk k hk

/-- obrazec: »\lim_{t \to 0} \dfrac{e^t - 1}{t} = 1« -/
theorem limita_eksponentna : Tendsto (fun t : ℝ => (exp t - 1) / t) (𝓝[≠] 0) (𝓝 1) := by
  have h := hasDerivAt_iff_tendsto_slope.1 (hasDerivAt_exp 0)
  rw [exp_zero] at h
  exact h.congr fun t => by rw [slope_def_field, exp_zero, sub_zero]

/-- obrazec: »\lim_{x \to a} \dfrac{x^n - a^n}{x - a} = n a^{n-1}« -/
theorem limita_potenc (n : ℕ) (a : ℝ) :
    Tendsto (fun x : ℝ => (x ^ n - a ^ n) / (x - a)) (𝓝[≠] a) (𝓝 (n * a ^ (n - 1))) :=
  (hasDerivAt_iff_tendsto_slope.1 (hasDerivAt_pow n a)).congr fun x => by rw [slope_def_field]

/-! ## Zaporedja in vrste -/

/-- Geometrijsko zaporedje: a_{n+1} = q·a_n, indeksi od 1.
obrazec: »a_n = a_1 q^{n-1}«
obrazec: »a_n = a_1 q^{\,n-1}« -/
theorem geometrijsko_zaporedje (a : ℕ → ℝ) (q : ℝ) (h : ∀ n, 1 ≤ n → a (n + 1) = q * a n) (n : ℕ)
    (hn : 1 ≤ n) : a n = a 1 * q ^ (n - 1) := by
  induction n, hn using Nat.le_induction with
  | base => simp
  | succ n hn ih =>
    rw [h n hn, ih, show n + 1 - 1 = (n - 1) + 1 by omega, pow_succ]
    ring

/-- Rast za stalni faktor q na obdobje: A_{n+1} = q·A_n, indeksi od 0.
obrazec: »A_n = A_0 q^n«
obrazec: »G = G_0 \cdot q^n«
obrazec: »N_t = N_0 \cdot q^t« -/
theorem rast_s_faktorjem (A : ℕ → ℝ) (q : ℝ) (h : ∀ n, A (n + 1) = q * A n) (n : ℕ) : A n = A 0 * q ^ n := by
  induction n with
  | zero => simp
  | succ n ih => rw [h n, ih, pow_succ]; ring

/-- Obrestno obrestovanje: K_{n+1} = K_n (1 + p).
obrazec: »K_n = K_0 (1 + p)^n« -/
theorem obrestno_obrestovanje (K : ℕ → ℝ) (p : ℝ) (h : ∀ n, K (n + 1) = K n * (1 + p)) (n : ℕ) :
    K n = K 0 * (1 + p) ^ n :=
  rast_s_faktorjem K (1 + p) (fun n => by rw [h n, mul_comm]) n

/-- Faktor rasti iz G = G₀ qⁿ (q ≥ 0, G₀ > 0, n ≥ 1).
obrazec: »q = \sqrt[n]{\dfrac{G}{G_0}}«
obrazec: »r = \sqrt[n]{\dfrac{G_n}{G_0}}« -/
theorem faktor_rasti (G G₀ q : ℝ) (n : ℕ) (hq : 0 ≤ q) (hG₀ : 0 < G₀) (hn : n ≠ 0) (h : G = G₀ * q ^ n) :
    q = (G / G₀) ^ ((n : ℝ)⁻¹) := by
  rw [h, mul_div_cancel_left₀ _ hG₀.ne', pow_rpow_inv_natCast hq hn]

/-- Aritmetično zaporedje a_{n+1} = a_n + d, vsota prvih n členov.
obrazec: »s_n = \dfrac{n}{2}(a_1 + a_n)«
obrazec: »s_n = \dfrac{n}{2}\big(2a_1 + (n - 1)d\big)«
obrazec: »S_n = \dfrac{n}{2}\left(2a_1 + (n-1)d\right)« -/
theorem aritmeticna_vsota (a : ℕ → ℝ) (d : ℝ) (h : ∀ n, 1 ≤ n → a (n + 1) = a n + d) (n : ℕ) :
    ∑ i ∈ Finset.Icc 1 n, a i = n / 2 * (2 * a 1 + (n - 1) * d) ∧
      ∑ i ∈ Finset.Icc 1 n, a i = n / 2 * (a 1 + a n) := by
  have hc : ∀ m, 1 ≤ m → a m = a 1 + (m - 1) * d := by
    intro m hm
    induction m, hm using Nat.le_induction with
    | base => simp
    | succ m hm ih => rw [h m hm, ih]; push_cast; ring
  have h1 : ∑ i ∈ Finset.Icc 1 n, a i = n / 2 * (2 * a 1 + (n - 1) * d) := by
    induction n with
    | zero => simp
    | succ n ih => rw [Finset.sum_Icc_succ_top (by omega), ih, hc (n + 1) (by omega)]; push_cast; ring
  refine ⟨h1, ?_⟩
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp
  · rw [h1, hc n hn]
    ring

/-- Geometrijsko zaporedje a_{n+1} = q·a_n (q ≠ 1), vsota prvih n členov.
obrazec: »s_n = a_1\dfrac{q^n - 1}{q - 1}«
obrazec: »S_n = a_1 \dfrac{q^n - 1}{q - 1}«
obrazec: »s_n = b_1\dfrac{q^n - 1}{q - 1}« -/
theorem geometrijska_vsota (a : ℕ → ℝ) (q : ℝ) (hq : q ≠ 1) (h : ∀ n, 1 ≤ n → a (n + 1) = q * a n) (n : ℕ) :
    ∑ i ∈ Finset.Icc 1 n, a i = a 1 * (q ^ n - 1) / (q - 1) := by
  have hq' : q - 1 ≠ 0 := sub_ne_zero.2 hq
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_Icc_succ_top (by omega), ih, geometrijsko_zaporedje a q h (n + 1) (by omega),
      Nat.add_sub_cancel]
    field_simp
    ring

/-- Geometrijska vrsta a₁ + a₁q + a₁q² + … pri |q| < 1.
obrazec: »s = \dfrac{a_1}{1 - q},\ |q| < 1« -/
theorem geometrijska_vrsta (a₁ q : ℝ) (hq : |q| < 1) : HasSum (fun n : ℕ => a₁ * q ^ n) (a₁ / (1 - q)) := by
  rw [div_eq_mul_inv]
  exact (hasSum_geometric_of_abs_lt_one hq).mul_left a₁

/-- Trije zaporedni členi aritmetičnega zaporedja.
obrazec: »a_2 = \dfrac{a_1 + a_3}{2}« -/
theorem aritmeticna_sredina_clenov (a₁ a₂ a₃ d : ℝ) (h₂ : a₂ = a₁ + d) (h₃ : a₃ = a₂ + d) : a₂ = (a₁ + a₃) / 2 := by
  linarith

/-- Trije zaporedni členi geometrijskega zaporedja.
obrazec: »a_2^2 = a_1 a_3«
obrazec: »a_3 = a_1 q^2« -/
theorem geometrijska_sredina_clenov (a₁ a₂ a₃ q : ℝ) (h₂ : a₂ = a₁ * q) (h₃ : a₃ = a₂ * q) :
    a₂ ^ 2 = a₁ * a₃ ∧ a₃ = a₁ * q ^ 2 := by
  subst h₂ h₃
  constructor <;> ring

/-- obrazec: »q = \dfrac{a_3}{a_2}« -/
theorem kvocient_clenov (a₂ a₃ q : ℝ) (h₂ : a₂ ≠ 0) (h₃ : a₃ = a₂ * q) : q = a₃ / a₂ := by
  rw [h₃, mul_div_cancel_left₀ q h₂]

/-- Razpolavljanje intervala: d₀ = b − a, d_{n+1} = d_n/2.
obrazec: »d_n = \dfrac{b - a}{2^n}« -/
theorem bisekcija (d : ℕ → ℝ) (a b : ℝ) (h0 : d 0 = b - a) (h : ∀ n, d (n + 1) = d n / 2) (n : ℕ) :
    d n = (b - a) / 2 ^ n := by
  induction n with
  | zero => simp [h0]
  | succ n ih => rw [h n, ih, pow_succ]; field_simp

/-- obrazec: »a_{n+1} - a_n > 0 \Rightarrow \text{naraščajoče}« -/
theorem narascajoce (a : ℕ → ℝ) (h : ∀ n, a (n + 1) - a n > 0) : StrictMono a :=
  strictMono_nat_of_lt_succ fun n => by linarith [h n]

/-- Bernoullijeva neenakost (velja že za x ≥ −2).
obrazec: »(1 + x)^n \ge 1 + nx«
pogoj: »x \ge -2« -/
theorem bernoulli (x : ℝ) (hx : -2 ≤ x) (n : ℕ) : (1 + x) ^ n ≥ 1 + n * x := one_add_mul_le_pow hx n

/-- Velja za n ≥ 3 (n₀ = 3).
obrazec: »2^n > 2n + 1«
pogoj: »n \ge 3« -/
theorem neenakost_2n (n : ℕ) (hn : 3 ≤ n) : 2 ^ n > 2 * n + 1 := by
  induction n, hn using Nat.le_induction with
  | base => norm_num
  | succ n hn ih => rw [pow_succ]; omega

/-- Velja za n ≥ 5 (n₀ = 5).
obrazec: »2^n > n^2«
pogoj: »n \ge 5« -/
theorem neenakost_2n_n2 (n : ℕ) (hn : 5 ≤ n) : 2 ^ n > n ^ 2 := by
  induction n, hn using Nat.le_induction with
  | base => norm_num
  | succ n hn ih =>
    rw [pow_succ]
    nlinarith [Nat.mul_le_mul_right n hn]

/-- Velja za n ≥ 10 (n₀ = 10).
obrazec: »2^n > n^3«
pogoj: »n \ge 10« -/
theorem neenakost_2n_n3 (n : ℕ) (hn : 10 ≤ n) : 2 ^ n > n ^ 3 := by
  induction n, hn using Nat.le_induction with
  | base => norm_num
  | succ n hn ih =>
    rw [pow_succ]
    nlinarith [Nat.mul_le_mul_right (n ^ 2) hn, Nat.mul_le_mul_right n hn]

/-- Velja za n ≥ 4 (n₀ = 4).
obrazec: »3^n > n^3«
pogoj: »n \ge 4« -/
theorem neenakost_3n_n3 (n : ℕ) (hn : 4 ≤ n) : 3 ^ n > n ^ 3 := by
  induction n, hn using Nat.le_induction with
  | base => norm_num
  | succ n hn ih =>
    rw [pow_succ]
    nlinarith [Nat.mul_le_mul_right (n ^ 2) hn, Nat.mul_le_mul_right n hn]

/-- Velja za n ≥ 2 (n₀ = 2).
obrazec: »3^n > 2^n + n^2«
pogoj: »n \ge 2« -/
theorem neenakost_3n_2n (n : ℕ) (hn : 2 ≤ n) : 3 ^ n > 2 ^ n + n ^ 2 := by
  induction n, hn using Nat.le_induction with
  | base => norm_num
  | succ n hn ih =>
    rw [pow_succ, pow_succ]
    nlinarith [Nat.one_le_two_pow (n := n), Nat.mul_le_mul_right n hn]

/-- Velja za n ≥ 4 (n₀ = 4).
obrazec: »n! > 2^n«
pogoj: »n \ge 4« -/
theorem neenakost_fakulteta_2n (n : ℕ) (hn : 4 ≤ n) : n.factorial > 2 ^ n := by
  induction n, hn using Nat.le_induction with
  | base => decide
  | succ n hn ih =>
    rw [Nat.factorial_succ, pow_succ]
    nlinarith

/-- Velja za n ≥ 7 (n₀ = 7).
obrazec: »n! > 3^n«
pogoj: »n \ge 7« -/
theorem neenakost_fakulteta_3n (n : ℕ) (hn : 7 ≤ n) : n.factorial > 3 ^ n := by
  induction n, hn using Nat.le_induction with
  | base => decide
  | succ n hn ih =>
    rw [Nat.factorial_succ, pow_succ]
    nlinarith

/-! ## Primeri: predpostavke izrekov so izpolnljive -/

example := geometrijska_vsota_kolicnik 2 (by norm_num) 3
example := razlika_ulomkov 1 2 1 3 (by norm_num) (by norm_num)
example := vsota_razlika_ulomkov 1 2 1 3 (by norm_num) (by norm_num)
example := razsirjanje 1 2 3 (by norm_num)
example := primerjava_istoimenskih 1 2 3 (by norm_num)
example := primerjava_istostevnih 1 2 3 (by norm_num) (by norm_num) (by norm_num)
example := primerjava_ulomkov 1 2 1 3 (by norm_num) (by norm_num)
example := sorazmerje 1 2 2 4 (by norm_num) (by norm_num)
example := kolicnik_v_produkt 6 2 3 (by norm_num)
example := imenovalec_iz_kolicnika 6 2 3 (by norm_num) (by norm_num)
example := vsota_reciprocnih 2 3 (by norm_num) (by norm_num)
example := vsota_obratnih_kolicnikov 2 3 (by norm_num) (by norm_num)
example := vsota_reciprocnih_kvadratov (2 : ℝ) 3 (by norm_num) (by norm_num)
example := vsota_reciprocnih_kvadratov Complex.I (-Complex.I) Complex.I_ne_zero (neg_ne_zero.2 Complex.I_ne_zero)
example := vsota_reciprocnih_treh (1 : ℝ) 2 3 (by norm_num) (by norm_num) (by norm_num)
example := vzporedna_vezava 2 3 (by norm_num) (by norm_num)
example := kolicnik_potenc 2 (by norm_num) 3 1
example := produkt_potenc 2 (by norm_num) 3 1
example := produkt_in_kolicnik_potenc 2 (by norm_num) 3 1
example := produkt_in_kolicnik_realnih_potenc 2 (by norm_num) (3 / 2) (1 / 4)
example := potenca_realne_potence 125 (by norm_num) (3 / 2) (2 / 3)
example := potenca_vsote 2 (by norm_num) 1 1
example := potenca_vsote' 2 (by norm_num) 1 1
example := potenca_razlike 2 (by norm_num) 3 1
example := produkt_istih_eksponentov 2 3 (1 / 2) (by norm_num) (by norm_num)
example := negativni_ulomljeni_eksponent 4 (by norm_num) 3 2
example := koren_produkta 4 9 (by norm_num)
example := koren_kvadrata 3 (by norm_num)
example := delno_korenjenje 2 3 (by norm_num)
example := racionalizacija 1 2 (by norm_num)
example := koren_razlika_kvadratov 5 1 (by norm_num)
example := razlika_korenov_krat_vsota 5 3 (by norm_num) (by norm_num)
example := kvadrat_vsote_korenov 2 3 (by norm_num) (by norm_num)
example := produkt_n_korenov 2 4 (by norm_num) (by norm_num) 3
example := koren_kolicnika 8 2 (by norm_num) (by norm_num) 3
example := delno_n_korenjenje 2 3 (by norm_num) (by norm_num) 3 (by norm_num)
example := log_potence_osnove 2 5 (by norm_num) (by norm_num)
example := prehod_na_osnovo 8 2 10 (by norm_num) (by norm_num)
example := log_produkta 2 4 8 (by norm_num) (by norm_num)
example := log_kolicnika 2 8 4 (by norm_num) (by norm_num)
example := log10_potence 10 3 (by norm_num)
example := log10_produkta 2 5 (by norm_num) (by norm_num)
example := log10_kolicnika 20 2 (by norm_num) (by norm_num)
example := log_osnove_potence 2 3 8 (by norm_num)
example := eksponentna_enacba 2 2 1 (by norm_num) (by norm_num) (by norm_num)
example := deljenje_kompleksnih 1 Complex.I Complex.I_ne_zero
example := linearna_enacba 2 4 2 (by norm_num)
example := linearna_neenacba_poz 2 4 1 (by norm_num)
example := linearna_neenacba_poz' 2 4 1 (by norm_num)
example := linearna_neenacba_neg (-2) 4 1 (by norm_num)
example := linearna_neenacba_neg' (-2) 4 1 (by norm_num)
example := enacba_brez_resitve 1 (by norm_num)
example := neenacba_vsa_stevila 1 (by norm_num)
example := neenacba_brez_resitve 0 le_rfl
example := cista_kvadratna 2 4 (by norm_num)
example := izpostavljena_kvadratna 2 4 0 (by norm_num)
example := temenska_enacba 1 1 (-4) 3 (by norm_num) (by norm_num)
example := absolutna_enacba (-3) 3 (by norm_num)
example := absolutna_enacba_neg 1 (-1) (by norm_num)
example := vsota_razdalj 1 5 2 (by norm_num) (by norm_num)
example := korenska_enacba 4 2 (by norm_num)
example := vieta (1 : ℝ) (-3) 2 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
example := vieta (1 : ℂ) 0 1 Complex.I (-Complex.I) one_ne_zero (by norm_num [Complex.ext_iff])
  (by simp) (by simp)
example := vieta_dvojna 1 (-2) 1 1 (by norm_num) (by norm_num) (by norm_num)
example := vieta_normirana_dvojna (-2) 1 1 (by norm_num) (by norm_num)
example := vieta_normirana (-3 : ℝ) 2 1 2 (by norm_num) (by norm_num) (by norm_num)
example := vieta_normirana (0 : ℂ) 1 Complex.I (-Complex.I) (by norm_num [Complex.ext_iff]) (by simp) (by simp)
example := razcep_kvadratne 1 (-3) 2 1 2 (by norm_num) (by norm_num) (by norm_num) 0
example := razcep_normirane (-3) 2 1 2 (by norm_num) (by norm_num) (by norm_num) 0
example := temenska_oblika 1 (-3) 2 0 (by norm_num)
example := teme_parabole 1 (-2) 1 1 0 (by norm_num) (by norm_num) (by norm_num)
example := (teme_parabole (-1) 2 0 1 1 (by norm_num) (by norm_num) (by norm_num)).2.2.2 (by norm_num)
example := teme_vrednost 1 (-3) 2 (by norm_num)
example := teme_med_niclama 1 (-3) 2 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
example := pozitivna_kvadratna 1 0 1 (by norm_num) (by norm_num) 0
example := kvadratna_neenacba 1 (-3) 2 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) 0
example := vieta_kubicna 1 (-6) 11 (-6) 1 2 3 (by norm_num) (fun x => by ring)
example := tangens_vsote 0 0 (by simp) (by simp)
example := tangens_razlike 0 0 (by simp) (by simp)
example := tangens_dvojnega 0 (by simp)
example := kosinus_dvojnega_tangens 0 (by simp)
example := sinus_dvojnega_tangens 0 (by simp)
example := kosinusna_enacba_arccos 0 1 (by norm_num) le_rfl
example := sinusna_enacba_arcsin 0 0 (by norm_num) (by norm_num)
example := tangensna_enacba 0 π (by simp) (by simp)
example := limita_1_xk 2 (by norm_num)
example := limita_1_xk_pogoj 2 (by norm_num)
example := geometrijsko_zaporedje (fun n => (2 : ℝ) ^ n) 2 (fun n _ => by ring) 3 (by norm_num)
example := rast_s_faktorjem (fun n => (2 : ℝ) ^ n) 2 (fun n => by ring) 3
example := obrestno_obrestovanje (fun n => (2 : ℝ) ^ n) 1 (fun n => by ring) 3
example := faktor_rasti 8 1 2 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
example := aritmeticna_vsota (fun n => (n : ℝ)) 1 (fun n _ => by simp) 3
example := geometrijska_vsota (fun n => (2 : ℝ) ^ n) 2 (by norm_num) (fun n _ => by ring) 3
example := geometrijska_vrsta 1 (1 / 2) (by norm_num [abs_of_pos])
example := aritmeticna_sredina_clenov 1 2 3 1 (by norm_num) (by norm_num)
example := geometrijska_sredina_clenov 1 2 4 2 (by norm_num) (by norm_num)
example := kvocient_clenov 2 4 2 (by norm_num) (by norm_num)
example := bisekcija (fun n => 1 / 2 ^ n) 0 1 (by norm_num) (fun n => by ring) 3
example := narascajoce (fun n => (n : ℝ)) (fun n => by norm_num)
example := bernoulli 1 (by norm_num) 3
example := neenakost_2n 3 le_rfl
example := neenakost_2n_n2 5 le_rfl
example := neenakost_2n_n3 10 le_rfl
example := neenakost_3n_n3 4 le_rfl
example := neenakost_3n_2n 2 le_rfl
example := neenakost_fakulteta_2n 4 le_rfl
example := neenakost_fakulteta_3n 7 le_rfl

end Evklid.Generatorji.Obrazci2
