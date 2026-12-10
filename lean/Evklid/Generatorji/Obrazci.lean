/-
Obrazci generatorjev nalog (server/practice/generators/*.js, polje `formula`, ki ga učenec vidi pod »Pokaži
formulo«). j, 10. 12. 2026: »Naj pokriva vse matematične trditve mogoče in smiselno«; načrt
https://claude.ai/artifact/Cqk1yXE6TwTBy7abpYaKuf. Prvi sveženj: obrazci, ki jih uporablja največ generatorjev.

Zapis v docstringu (bere ga scripts/lean-popis.mjs):
  * obrazec: »<dobesedni niz iz polja formula>«   trditev, ki jo izrek dokaže
  * iz: »<definicija ali naravni zakon>«          izhodišče, ki ni matematična trditev (definicija količine ali
                                                  zakon narave); izrek dokaže le, da obrazec iz njega sledi
Model: realna števila (ℝ); količine iz fizike in kemije so pozitivna realna števila, enote niso del izreka.
Dvoumni zapisi so prebrani šolsko: »\int f\,dx = F + C« pomeni F' = f (na področju, kjer je F odvedljiva),
»(x^n)' = nx^{n-1}« velja za naravni n, »\log_a« zahteva a > 0, a ≠ 1 in pozitivne argumente.
Ni v Leanu: definicije (D = b² − 4ac, ρ = m/V …) in naravni zakoni (pV = nRT, U = RI …) kot taki.
-/
module

public import Mathlib

public section

namespace Evklid.Generatorji.Obrazci

open Real

/-! ## Algebrski izrazi -/

/-- obrazec: »ab + ac = a(b + c)« -/
theorem izpostavljanje (a b c : ℝ) : a * b + a * c = a * (b + c) := by ring

/-- obrazec: »a^2 - b^2 = (a - b)(a + b)« -/
theorem razlika_kvadratov (a b : ℝ) : a ^ 2 - b ^ 2 = (a - b) * (a + b) := by ring

/-- obrazec: »x^2 + (a + b)x + ab = (x + a)(x + b)« -/
theorem vietov_razcep (x a b : ℝ) : x ^ 2 + (a + b) * x + a * b = (x + a) * (x + b) := by ring

/-- obrazec: »(a + b)^2 = a^2 + 2ab + b^2« -/
theorem kvadrat_vsote (a b : ℝ) : (a + b) ^ 2 = a ^ 2 + 2 * a * b + b ^ 2 := by ring

/-- obrazec: »(a - b)^2 = a^2 - 2ab + b^2« -/
theorem kvadrat_razlike (a b : ℝ) : (a - b) ^ 2 = a ^ 2 - 2 * a * b + b ^ 2 := by ring

/-- obrazec: »a^3 - b^3 = (a - b)(a^2 + ab + b^2)« -/
theorem razlika_kubov (a b : ℝ) : a ^ 3 - b ^ 3 = (a - b) * (a ^ 2 + a * b + b ^ 2) := by ring

/-- obrazec: »a^3 + b^3 = (a + b)(a^2 - ab + b^2)« -/
theorem vsota_kubov (a b : ℝ) : a ^ 3 + b ^ 3 = (a + b) * (a ^ 2 - a * b + b ^ 2) := by ring

/-! ## Ulomki in koreni -/

/-- obrazec: »\dfrac{a}{b} : \dfrac{c}{d} = \dfrac{a}{b} \cdot \dfrac{d}{c}« -/
theorem deljenje_ulomkov (a b c d : ℝ) : (a / b) / (c / d) = (a / b) * (d / c) := by
  rw [div_div_eq_mul_div, div_mul_div_comm, mul_div_assoc]
  ring

/-- obrazec: »\dfrac{a}{b} + \dfrac{c}{d} = \dfrac{ad + bc}{bd}« -/
theorem vsota_ulomkov (a b c d : ℝ) (hb : b ≠ 0) (hd : d ≠ 0) :
    a / b + c / d = (a * d + b * c) / (b * d) := by
  rw [div_add_div _ _ hb hd]

/-- obrazec: »\dfrac{a}{b} \cdot \dfrac{c}{d} = \dfrac{ac}{bd}« -/
theorem produkt_ulomkov (a b c d : ℝ) : a / b * (c / d) = a * c / (b * d) := div_mul_div_comm a b c d

/-- obrazec: »\sqrt{a} \cdot \sqrt{b} = \sqrt{a \cdot b}« -/
theorem produkt_korenov (a b : ℝ) (ha : 0 ≤ a) : √a * √b = √(a * b) := (Real.sqrt_mul ha b).symm

/-! ## Potence in logaritmi -/

/-- obrazec: »a^m \cdot a^n = a^{m + n}« -/
theorem produkt_potenc (a : ℝ) (m n : ℕ) : a ^ m * a ^ n = a ^ (m + n) := (pow_add a m n).symm

/-- obrazec: »(a^m)^n = a^{m \cdot n}« -/
theorem potenca_potence (a : ℝ) (m n : ℕ) : (a ^ m) ^ n = a ^ (m * n) := (pow_mul a m n).symm

/-- obrazec: »a^0 = 1« -/
theorem potenca_nic (a : ℝ) : a ^ (0 : ℤ) = 1 := zpow_zero a

/-- obrazec: »a^{-n} = \dfrac{1}{a^n}« -/
theorem negativni_eksponent (a : ℝ) (n : ℤ) : a ^ (-n) = 1 / a ^ n := by
  rw [zpow_neg, one_div]

/-- obrazec: »\log_a x + \log_a y = \log_a (x y)« -/
theorem log_vsota (a x y : ℝ) (hx : 0 < x) (hy : 0 < y) :
    logb a x + logb a y = logb a (x * y) := (Real.logb_mul hx.ne' hy.ne').symm

/-- obrazec: »\log_a x - \log_a y = \log_a \dfrac{x}{y}« -/
theorem log_razlika (a x y : ℝ) (hx : 0 < x) (hy : 0 < y) :
    logb a x - logb a y = logb a (x / y) := (Real.logb_div hx.ne' hy.ne').symm

/-- obrazec: »n \log_a x = \log_a x^n« -/
theorem log_potenca (a x : ℝ) (n : ℕ) : n * logb a x = logb a (x ^ n) := by
  rw [Real.logb_pow]

/-- obrazec: »\log_a b = \dfrac{\log b}{\log a}« (prehod na desetiški logaritem) -/
theorem prehod_osnove (a b : ℝ) : logb a b = logb 10 b / logb 10 a := by
  simp only [Real.logb]
  by_cases h : Real.log 10 = 0
  · norm_num at h
  · field_simp

/-! ## Kompleksna števila -/

/-- obrazec: »i^2 = -1« -/
theorem i_kvadrat : Complex.I ^ 2 = -1 := Complex.I_sq

/-- obrazec: »(a + bi)(c + di) = (ac - bd) + (ad + bc)i« -/
theorem produkt_kompleksnih (a b c d : ℝ) :
    ((a : ℂ) + b * Complex.I) * (c + d * Complex.I) = (a * c - b * d : ℝ) + (a * d + b * c : ℝ) * Complex.I := by
  push_cast
  ring_nf
  rw [Complex.I_sq]
  ring

/-- obrazec: »|a + bi| = \sqrt{a^2 + b^2}« -/
theorem absolutna_kompleksnega (a b : ℝ) : ‖(a : ℂ) + b * Complex.I‖ = √(a ^ 2 + b ^ 2) := by
  rw [Complex.norm_eq_sqrt_sq_add_sq]
  simp

/-! ## Kvadratna funkcija in enačba, premica -/

/-- Teme parabole: f(x) = ax² + bx + c = a(x − p)² + q s p = −b/(2a), q = f(p).
obrazec: »p = -\dfrac{b}{2a}« -/
theorem teme_parabole (a b c x : ℝ) (ha : a ≠ 0) :
    let p := -b / (2 * a)
    a * x ^ 2 + b * x + c = a * (x - p) ^ 2 + (a * p ^ 2 + b * p + c) := by
  intro p
  simp only [p]
  field_simp
  ring

/-- Vietova formula: ničli x₁, x₂ polinoma ax² + bx + c (a ≠ 0), zapisanega kot a(x − x₁)(x − x₂).
obrazec: »x_1 + x_2 = -\dfrac{b}{a}« -/
theorem vieta_vsota (a b c x₁ x₂ : ℝ) (ha : a ≠ 0)
    (h : ∀ x, a * x ^ 2 + b * x + c = a * (x - x₁) * (x - x₂)) : x₁ + x₂ = -b / a := by
  have h0 := h 0
  have h1 := h 1
  have hm := h (-1)
  field_simp
  nlinarith [h0, h1, hm]

/-- Smerni koeficient premice y = kx + n skozi točki (x₁, y₁) in (x₂, y₂), x₁ ≠ x₂.
obrazec: »k = \dfrac{y_2 - y_1}{x_2 - x_1}« -/
theorem smerni_koeficient (k n x₁ y₁ x₂ y₂ : ℝ) (hx : x₁ ≠ x₂) (h₁ : y₁ = k * x₁ + n)
    (h₂ : y₂ = k * x₂ + n) : k = (y₂ - y₁) / (x₂ - x₁) := by
  have : x₂ - x₁ ≠ 0 := sub_ne_zero.mpr (Ne.symm hx)
  rw [eq_div_iff this, h₁, h₂]
  ring

/-- Aritmetično zaporedje: a₁, a₂, … z razliko d (a_{n+1} = a_n + d), indeksi od 1.
obrazec: »a_n = a_1 + (n - 1)d« -/
theorem aritmeticno_zaporedje (a : ℕ → ℝ) (d : ℝ) (h : ∀ n, a (n + 1) = a n + d) (n : ℕ) (hn : 1 ≤ n) :
    a n = a 1 + (n - 1) * d := by
  induction n, hn using Nat.le_induction with
  | base => simp
  | succ n hn ih =>
    rw [h, ih]
    push_cast
    ring

/-! ## Kotne funkcije -/

/-- obrazec: »\sin^2\alpha + \cos^2\alpha = 1«
obrazec: »\sin^2 x + \cos^2 x = 1« -/
theorem osnovna_zveza (x : ℝ) : sin x ^ 2 + cos x ^ 2 = 1 := sin_sq_add_cos_sq x

/-- obrazec: »\sin 2x = 2\sin x\cos x« -/
theorem sinus_dvojnega (x : ℝ) : sin (2 * x) = 2 * sin x * cos x := sin_two_mul x

/-! ## Odvod in integral -/

/-- obrazec: »(x^n)' = nx^{n-1}« -/
theorem odvod_potence (n : ℕ) (x : ℝ) : deriv (fun x : ℝ => x ^ n) x = n * x ^ (n - 1) := by
  simp

/-- obrazec: »(c)' = 0« -/
theorem odvod_konstante (c x : ℝ) : deriv (fun _ : ℝ => c) x = 0 := deriv_const x c

/-- Nedoločeni integral kot nasprotje odvoda: (x^{n+1}/(n+1) + C)' = xⁿ.
obrazec: »\int x^n\,dx = \dfrac{x^{n+1}}{n + 1} + C« -/
theorem integral_potence (n : ℕ) (C x : ℝ) :
    HasDerivAt (fun x : ℝ => x ^ (n + 1) / (n + 1) + C) (x ^ n) x := by
  have h := ((hasDerivAt_pow (n + 1) x).div_const ((n : ℝ) + 1)).add_const C
  convert h using 1
  push_cast
  field_simp

/-- obrazec: »\int \sin x\,dx = -\cos x + C« -/
theorem integral_sinusa (C x : ℝ) : HasDerivAt (fun x => -cos x + C) (sin x) x := by
  simpa using ((hasDerivAt_cos x).neg).add_const C

/-- obrazec: »\int \cos x\,dx = \sin x + C« -/
theorem integral_kosinusa (C x : ℝ) : HasDerivAt (fun x => sin x + C) (cos x) x :=
  (hasDerivAt_sin x).add_const C

/-- Lean: `Real.log x` je log |x|, zato je izrek zapisan z |x| kot v obrazcu.
obrazec: »\int \dfrac{1}{x}\,dx = \ln|x| + C« -/
theorem integral_1_x (C x : ℝ) (hx : x ≠ 0) : HasDerivAt (fun x => Real.log |x| + C) (1 / x) x := by
  have h := (Real.hasDerivAt_log hx).add_const C
  simp only [Real.log_abs]
  simpa [one_div] using h

/-- Newton-Leibniz: F' = f na [a, b] in f zvezna (integrabilna) ⇒ ∫_a^b f = F(b) − F(a).
obrazec: »\int_a^b f(x)\,dx = F(b) - F(a)« -/
theorem newton_leibniz (f F : ℝ → ℝ) (a b : ℝ) (hF : ∀ x ∈ Set.uIcc a b, HasDerivAt F (f x) x)
    (hf : IntervalIntegrable f MeasureTheory.volume a b) : ∫ x in a..b, f x = F b - F a :=
  intervalIntegral.integral_eq_sub_of_hasDerivAt hF hf

/-! ## Kombinatorika -/

/-- Število permutacij n elementov.
obrazec: »P_n = n!« -/
theorem permutacije (n : ℕ) : Fintype.card (Equiv.Perm (Fin n)) = n.factorial := by
  simp [Fintype.card_perm]

/-- obrazec: »\dbinom{n}{k} = \dbinom{n}{n - k}« -/
theorem simetrija_binoma (n k : ℕ) (hk : k ≤ n) : n.choose k = n.choose (n - k) :=
  (Nat.choose_symm hk).symm

/-! ## Obrazci fizike in kemije, izpeljani iz definicije ali zakona -/

/-- obrazec: »m = n \cdot M«
iz: »n = \dfrac{m}{M}« -/
theorem masa_iz_mnozine (n m M : ℝ) (hM : M ≠ 0) (h : n = m / M) : m = n * M := by
  rw [h, div_mul_cancel₀ m hM]

/-- obrazec: »M = \dfrac{m}{n}«
iz: »n = \dfrac{m}{M}« -/
theorem molska_masa (n m M : ℝ) (hn : n ≠ 0) (h : n = m / M) : M = m / n := by
  rw [h, div_div_cancel₀]
  rintro rfl
  simp at h
  exact hn h

/-- obrazec: »n = \dfrac{V}{V_m}«
iz: »V = n \cdot V_m« -/
theorem mnozina_iz_prostornine (n V Vm : ℝ) (hVm : Vm ≠ 0) (h : V = n * Vm) : n = V / Vm := by
  rw [h, mul_div_cancel_right₀ n hVm]

/-- obrazec: »n = c \cdot V«
iz: »c = \dfrac{n}{V}« -/
theorem mnozina_iz_koncentracije (n c V : ℝ) (hV : V ≠ 0) (h : c = n / V) : n = c * V := by
  rw [h, div_mul_cancel₀ n hV]

/-- Redčenje: množina topljenca se ne spremeni (n = c₁V₁ = c₂V₂).
obrazec: »c_1 V_1 = c_2 V_2«
iz: »c = \dfrac{n}{V}« -/
theorem redcenje (n c₁ V₁ c₂ V₂ : ℝ) (h₁ : V₁ ≠ 0) (h₂ : V₂ ≠ 0) (hc₁ : c₁ = n / V₁) (hc₂ : c₂ = n / V₂) :
    c₁ * V₁ = c₂ * V₂ := by
  rw [hc₁, hc₂, div_mul_cancel₀ n h₁, div_mul_cancel₀ n h₂]

/-- Boyle-Mariotte: pri isti množini in temperaturi je pV = nRT za oba stanja.
obrazec: »p_1 V_1 = p_2 V_2«
iz: »pV = nRT« -/
theorem boyle (p₁ V₁ p₂ V₂ n R T : ℝ) (h₁ : p₁ * V₁ = n * R * T) (h₂ : p₂ * V₂ = n * R * T) :
    p₁ * V₁ = p₂ * V₂ := by rw [h₁, h₂]

/-- obrazec: »v = \dfrac{s}{t}«
iz: »s = v \cdot t« -/
theorem hitrost (s v t : ℝ) (ht : t ≠ 0) (h : s = v * t) : v = s / t := by
  rw [h, mul_div_cancel_right₀ v ht]

/-- obrazec: »t = \dfrac{Q}{P}«
iz: »Q = P \cdot t« -/
theorem cas_iz_moci (Q P t : ℝ) (hP : P ≠ 0) (h : Q = P * t) : t = Q / P := by
  rw [h, mul_div_cancel_left₀ t hP]

/-- obrazec: »\lambda = \dfrac{c}{\nu}«
iz: »c = \lambda \nu« -/
theorem valovna_dolzina (c l ν : ℝ) (hν : ν ≠ 0) (h : c = l * ν) : l = c / ν := by
  rw [h, mul_div_cancel_right₀ l hν]

/-- obrazec: »I = \dfrac{U}{R}«
iz: »U = R \cdot I« -/
theorem ohm (U R I : ℝ) (hR : R ≠ 0) (h : U = R * I) : I = U / R := by
  rw [h, mul_div_cancel_left₀ I hR]

/-- Prosti pad iz mirovanja: h = g t²/2, t ≥ 0, g > 0.
obrazec: »t = \sqrt{\dfrac{2h}{g}}«
iz: »h = \dfrac{g t^2}{2}« -/
theorem prosti_pad (h g t : ℝ) (hg : 0 < g) (ht : 0 ≤ t) (hh : h = g * t ^ 2 / 2) : t = √(2 * h / g) := by
  rw [hh]
  have : 2 * (g * t ^ 2 / 2) / g = t ^ 2 := by field_simp
  rw [this, Real.sqrt_sq ht]

/-! ## Predpostavke so izpolnljive (docs/lean.md: vsak izrek s predpostavkami ima primer) -/

example : (1 : ℝ) / 2 + 1 / 3 = (1 * 3 + 2 * 1) / (2 * 3) := vsota_ulomkov 1 2 1 3 (by norm_num) (by norm_num)
example : √4 * √9 = √(4 * 9) := produkt_korenov 4 9 (by norm_num)
example : logb 2 4 + logb 2 8 = logb 2 (4 * 8) := log_vsota 2 4 8 (by norm_num) (by norm_num)
example : logb 2 8 - logb 2 4 = logb 2 (8 / 4) := log_razlika 2 8 4 (by norm_num) (by norm_num)
example : (1 : ℝ) * 3 ^ 2 + (-4) * 3 + 1 =
    1 * (3 - -(-4) / (2 * 1)) ^ 2 + (1 * (-(-4) / (2 * 1)) ^ 2 + (-4) * (-(-4) / (2 * 1)) + 1) :=
  teme_parabole 1 (-4) 1 3 (by norm_num)
example : (1 : ℝ) + 2 = -(-3) / 1 := vieta_vsota 1 (-3) 2 1 2 (by norm_num) (fun x => by ring)
example : (2 : ℝ) = (7 - 3) / (3 - 1) := smerni_koeficient 2 1 1 3 3 7 (by norm_num) (by norm_num) (by norm_num)
example : (fun n : ℕ => (n : ℝ)) 5 = (fun n : ℕ => (n : ℝ)) 1 + ((5 : ℕ) - 1) * 1 :=
  aritmeticno_zaporedje (fun n => (n : ℝ)) 1 (fun n => by push_cast; ring) 5 (by norm_num)
example : HasDerivAt (fun x => Real.log |x| + 0) (1 / 2) 2 := integral_1_x 0 2 (by norm_num)
example : ∫ x in (0 : ℝ)..1, 2 * x = (fun x : ℝ => x ^ 2) 1 - (fun x : ℝ => x ^ 2) 0 :=
  newton_leibniz (fun x => 2 * x) (fun x => x ^ 2) 0 1
    (fun x _ => by simpa using hasDerivAt_pow 2 x)
    ((by fun_prop : Continuous fun x : ℝ => 2 * x).intervalIntegrable 0 1)
example : Nat.choose 5 2 = Nat.choose 5 (5 - 2) := simetrija_binoma 5 2 (by norm_num)
example : (6 : ℝ) = 2 * 3 := masa_iz_mnozine 2 6 3 (by norm_num) (by norm_num)
example : (3 : ℝ) = 6 / 2 := molska_masa 2 6 3 (by norm_num) (by norm_num)
example : (2 : ℝ) = 44.8 / 22.4 := mnozina_iz_prostornine 2 44.8 22.4 (by norm_num) (by norm_num)
example : (1 : ℝ) = 2 * 0.5 := mnozina_iz_koncentracije 1 2 0.5 (by norm_num) (by norm_num)
example : (2 : ℝ) * 0.5 = 0.25 * 4 := redcenje 1 2 0.5 0.25 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
example : (2 : ℝ) * 3 = 1 * 6 := boyle 2 3 1 6 1 2 3 (by norm_num) (by norm_num)
example : (5 : ℝ) = 10 / 2 := hitrost 10 5 2 (by norm_num) (by norm_num)
example : (2 : ℝ) = 10 / 5 := cas_iz_moci 10 5 2 (by norm_num) (by norm_num)
example : (2 : ℝ) = 6 / 3 := valovna_dolzina 6 2 3 (by norm_num) (by norm_num)
example : (2 : ℝ) = 6 / 3 := ohm 6 3 2 (by norm_num) (by norm_num)
example : (2 : ℝ) = √(2 * 20 / 10) := prosti_pad 20 10 2 (by norm_num) (by norm_num) (by norm_num)

end Evklid.Generatorji.Obrazci
