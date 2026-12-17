/-
Obrazci generatorjev nalog (server/practice/generators/*.js, polje `formula`, ki ga učenec vidi pod »Pokaži
formulo«). j, 10. 12. 2026: »Naj pokriva vse matematične trditve mogoče in smiselno«; načrt
https://claude.ai/artifact/Cqk1yXE6TwTBy7abpYaKuf. Prvi sveženj: obrazci, ki jih uporablja največ generatorjev.

Zapis v docstringu (bere ga scripts/lean-popis.mjs):
  * obrazec: »<dobesedni niz iz polja formula>«   trditev, ki jo izrek dokaže
  * iz: »<definicija ali naravni zakon>«          izhodišče, ki ni matematična trditev (definicija količine ali
                                                  zakon narave); izrek dokaže le, da obrazec iz njega sledi
  * pogoj: »<pogoj>«                              izrek je dokazan le pod pogojem, ki ga prikazani obrazec ne pove
                                                  in pri katerem je obrazec brez njega napačen ali ni zajet (npr.
                                                  √(a²) = a le za a ≥ 0); pogoj da okvir naloge (a ∈ ℕ …); popis te
                                                  obrazce šteje ločeno (scripts/lean-popis.mjs)
Model: realna števila (ℝ); količine iz fizike in kemije so pozitivna realna števila, enote niso del izreka.
Dvoumni zapisi so prebrani šolsko: »\int f\,dx = F + C« pomeni F' = f (na področju, kjer je F odvedljiva),
»\log_a« zahteva a > 0, a ≠ 1 in pozitivne argumente.
Ni v Leanu: definicije (D = b² − 4ac, ρ = m/V …) in naravni zakoni (pV = nRT, U = RI …) kot taki.
Šolski pogoji (imenovalec ≠ 0, a ≠ 0 pri a⁰ in a⁻ⁿ, osnova logaritma a > 0, a ≠ 1) so izpuščeni tam, kjer enakost v
Leanu velja tudi brez njih (deljenje z 0 je v Leanu 0): izrek je tako le močnejši, pri šolskih pogojih pove isto.
Enako za druge razširitve Mathliba zunaj šolskega definicijskega območja: √x = 0 za x < 0, log x = log |x| in log 0 = 0,
arcsin in arccos zunaj [−1, 1], tan pri cos = 0 je 0, kot z ničelnim vektorjem je π/2. Izrek, ki ne zahteva šolskega
pogoja (u > 0 pri (√u)', x > 0 pri (ln x)', |x| ≤ 1, cos ≠ 0), velja tudi tam, kjer je šolska stran nedefinirana; v
šolskem območju nikjer ne da druge vrednosti. Izrojeni liki (paralelogram z A, B, D na premici, »krožnica« z r = 0,
»parabola« s p = 0) so zajeti, kjer izrek drži tudi zanje.
Potenčna pravila so dokazana za cele eksponente (a ≠ 0) in za realne (a > 0), odvod potence za realni eksponent
(x > 0) in cel eksponent (x ≠ 0); nedoločeni integral pove obe smeri: dana funkcija je primitivna in vsaka
primitivna funkcija je te oblike (na intervalu, kjer obrazec velja). Ožje od šole: Vieta za realni rešitvi,
Newton–Leibniz za a ≤ b (za a > b sledi iz ∫_a^b = −∫_b^a), ∫xⁿ za realni n le na x > 0 (za celi n tudi na x < 0).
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

/-- Cela eksponenta (tudi negativna), a ≠ 0.
obrazec: »a^m \cdot a^n = a^{m + n}« -/
theorem produkt_potenc (a : ℝ) (ha : a ≠ 0) (m n : ℤ) : a ^ m * a ^ n = a ^ (m + n) := (zpow_add₀ ha m n).symm

/-- Realna eksponenta, a > 0. -/
theorem produkt_potenc_realno (a : ℝ) (ha : 0 < a) (x y : ℝ) : a ^ x * a ^ y = a ^ (x + y) :=
  (Real.rpow_add ha x y).symm

/-- Cela eksponenta (tudi negativna).
obrazec: »(a^m)^n = a^{m \cdot n}« -/
theorem potenca_potence (a : ℝ) (m n : ℤ) : (a ^ m) ^ n = a ^ (m * n) := (zpow_mul a m n).symm

/-- Realna eksponenta, a ≥ 0 (npr. 125^{x−1} = 5^{3(x−1)}). -/
theorem potenca_potence_realno (a : ℝ) (ha : 0 ≤ a) (x y : ℝ) : (a ^ x) ^ y = a ^ (x * y) :=
  (Real.rpow_mul ha x y).symm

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

/-- Realni eksponent, x > 0.
obrazec: »n \log_a x = \log_a x^n« -/
theorem log_potenca (a x n : ℝ) (hx : 0 < x) : n * logb a x = logb a (x ^ n) :=
  (Real.logb_rpow_eq_mul_logb_of_pos hx).symm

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

/-- Pri a > 0 ima kvadratna funkcija v temenu x = p = −b/(2a) najmanjšo vrednost. -/
theorem teme_minimum (a b c x : ℝ) (ha : 0 < a) :
    a * (-b / (2 * a)) ^ 2 + b * (-b / (2 * a)) + c ≤ a * x ^ 2 + b * x + c := by
  rw [teme_parabole a b c x ha.ne']
  have : 0 ≤ a * (x - -b / (2 * a)) ^ 2 := mul_nonneg ha.le (sq_nonneg _)
  linarith

/-- Vietova formula: x₁ ≠ x₂ sta rešitvi enačbe ax² + bx + c = 0 (a ≠ 0). Dvojna rešitev: `vieta_vsota_dvojna`.
obrazec: »x_1 + x_2 = -\dfrac{b}{a}« -/
theorem vieta_vsota (a b c x₁ x₂ : ℝ) (ha : a ≠ 0) (hne : x₁ ≠ x₂)
    (h₁ : a * x₁ ^ 2 + b * x₁ + c = 0) (h₂ : a * x₂ ^ 2 + b * x₂ + c = 0) : x₁ + x₂ = -b / a := by
  have h : (x₁ - x₂) * (a * (x₁ + x₂) + b) = 0 := by linear_combination h₁ - h₂
  rcases mul_eq_zero.1 h with h | h
  · exact absurd (sub_eq_zero.1 h) hne
  · field_simp
    linarith

/-- Vietova formula pri dvojni rešitvi (D = b² − 4ac = 0): x₁ = x₂ = x₀ in x₁ + x₂ = −b/a. -/
theorem vieta_vsota_dvojna (a b c x₀ : ℝ) (ha : a ≠ 0) (hD : b ^ 2 - 4 * a * c = 0)
    (h : a * x₀ ^ 2 + b * x₀ + c = 0) : x₀ + x₀ = -b / a := by
  have h2 : (2 * a * x₀ + b) ^ 2 = 0 := by linear_combination 4 * a * h + hD
  have h3 : 2 * a * x₀ + b = 0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 h2
  field_simp
  linarith

/-- Smerni koeficient premice y = kx + n skozi točki (x₁, y₁) in (x₂, y₂), x₁ ≠ x₂.
obrazec: »k = \dfrac{y_2 - y_1}{x_2 - x_1}« -/
theorem smerni_koeficient (k n x₁ y₁ x₂ y₂ : ℝ) (hx : x₁ ≠ x₂) (h₁ : y₁ = k * x₁ + n)
    (h₂ : y₂ = k * x₂ + n) : k = (y₂ - y₁) / (x₂ - x₁) := by
  have : x₂ - x₁ ≠ 0 := sub_ne_zero.mpr (Ne.symm hx)
  rw [eq_div_iff this, h₁, h₂]
  ring

/-- Aritmetično zaporedje: a₁, a₂, … z razliko d (a_{n+1} = a_n + d), indeksi od 1.
obrazec: »a_n = a_1 + (n - 1)d« -/
theorem aritmeticno_zaporedje (a : ℕ → ℝ) (d : ℝ) (h : ∀ n, 1 ≤ n → a (n + 1) = a n + d) (n : ℕ)
    (hn : 1 ≤ n) : a n = a 1 + (n - 1) * d := by
  induction n, hn using Nat.le_induction with
  | base => simp
  | succ n hn ih =>
    rw [h n hn, ih]
    push_cast
    ring

/-! ## Kotne funkcije -/

/-- obrazec: »\sin^2\alpha + \cos^2\alpha = 1«
obrazec: »\sin^2 x + \cos^2 x = 1« -/
theorem osnovna_zveza (x : ℝ) : sin x ^ 2 + cos x ^ 2 = 1 := sin_sq_add_cos_sq x

/-- obrazec: »\sin 2x = 2\sin x\cos x« -/
theorem sinus_dvojnega (x : ℝ) : sin (2 * x) = 2 * sin x * cos x := sin_two_mul x

/-! ## Odvod in integral -/

/-- Enoličnost primitivne funkcije na odprtem povezanem območju s (ℝ ali x > 0): če imata F in G na s isti
odvod f, je G = F + C. Na tem stoji »+ C« v vsakem nedoločenem integralu spodaj. -/
theorem primitivna_do_konstante (s : Set ℝ) (hs : IsOpen s) (hs' : IsPreconnected s) (F G f : ℝ → ℝ)
    (hF : ∀ x ∈ s, HasDerivAt F (f x) x) (hG : ∀ x ∈ s, HasDerivAt G (f x) x) :
    ∃ C, ∀ x ∈ s, G x = F x + C := by
  obtain ⟨C, hC⟩ := hs.exists_eq_add_of_deriv_eq hs' (fun x hx => (hG x hx).differentiableAt.differentiableWithinAt)
    (fun x hx => (hF x hx).differentiableAt.differentiableWithinAt)
    (fun x hx => by simp only [(hG x hx).deriv, (hF x hx).deriv])
  exact ⟨C, fun x hx => hC hx⟩

/-- Realni eksponent, x > 0 (npr. √x = x^{1/2}); cel eksponent pri x ≠ 0: `odvod_potence_cela`.
obrazec: »(x^n)' = nx^{n-1}« -/
theorem odvod_potence (n x : ℝ) (hx : 0 < x) : HasDerivAt (fun x => x ^ n) (n * x ^ (n - 1)) x :=
  Real.hasDerivAt_rpow_const (Or.inl hx.ne')

/-- Naraven eksponent, vsak x (tudi x = 0). -/
theorem odvod_potence_naravna (n : ℕ) (x : ℝ) : HasDerivAt (fun x => x ^ n) (n * x ^ (n - 1)) x := by
  simpa using hasDerivAt_pow n x

/-- Cel eksponent (tudi negativen, npr. 4/x = 4x⁻¹), x ≠ 0. -/
theorem odvod_potence_cela (n : ℤ) (x : ℝ) (hx : x ≠ 0) :
    HasDerivAt (fun x => x ^ n) (n * x ^ (n - 1)) x := by
  simpa using hasDerivAt_zpow n x (Or.inl hx)

/-- obrazec: »(c)' = 0« -/
theorem odvod_konstante (c x : ℝ) : HasDerivAt (fun _ : ℝ => c) 0 x := hasDerivAt_const x c

/-- Nedoločeni integral za naravni n: (x^{n+1}/(n+1) + C)' = xⁿ, in vsaka primitivna funkcija xⁿ je te oblike.
Realni n ≠ −1 pri x > 0: `integral_potence_realno`.
obrazec: »\int x^n\,dx = \dfrac{x^{n+1}}{n + 1} + C« -/
theorem integral_potence (n : ℕ) :
    (∀ C x : ℝ, HasDerivAt (fun x : ℝ => x ^ (n + 1) / (n + 1) + C) (x ^ n) x) ∧
    ∀ G : ℝ → ℝ, (∀ x, HasDerivAt G (x ^ n) x) → ∃ C, ∀ x, G x = x ^ (n + 1) / (n + 1) + C := by
  have hF : ∀ C x : ℝ, HasDerivAt (fun x : ℝ => x ^ (n + 1) / (n + 1) + C) (x ^ n) x := by
    intro C x
    have h := ((hasDerivAt_pow (n + 1) x).div_const ((n : ℝ) + 1)).add_const C
    convert h using 1
    push_cast
    field_simp
  refine ⟨hF, fun G hG => ?_⟩
  obtain ⟨C, hC⟩ := primitivna_do_konstante Set.univ isOpen_univ isPreconnected_univ
    (fun x : ℝ => x ^ (n + 1) / (n + 1) + 0) G (fun x => x ^ n) (fun x _ => hF 0 x) (fun x _ => hG x)
  exact ⟨C, fun x => by simpa using hC x (Set.mem_univ x)⟩

/-- Realni eksponent n ≠ −1 na x > 0 (npr. ∫ √x dx, ∫ x⁻² dx za x > 0): obe smeri. -/
theorem integral_potence_realno (n : ℝ) (hn : n ≠ -1) :
    (∀ C x : ℝ, 0 < x → HasDerivAt (fun x : ℝ => x ^ (n + 1) / (n + 1) + C) (x ^ n) x) ∧
    ∀ G : ℝ → ℝ, (∀ x, 0 < x → HasDerivAt G (x ^ n) x) →
      ∃ C, ∀ x, 0 < x → G x = x ^ (n + 1) / (n + 1) + C := by
  have hn1 : n + 1 ≠ 0 := fun h => hn (by linarith)
  have hF : ∀ C x : ℝ, 0 < x → HasDerivAt (fun x : ℝ => x ^ (n + 1) / (n + 1) + C) (x ^ n) x := by
    intro C x hx
    have h := ((Real.hasDerivAt_rpow_const (p := n + 1) (Or.inl hx.ne')).div_const (n + 1)).add_const C
    convert h using 1
    rw [add_sub_cancel_right]
    field_simp
  refine ⟨hF, fun G hG => ?_⟩
  obtain ⟨C, hC⟩ := primitivna_do_konstante (Set.Ioi 0) isOpen_Ioi isPreconnected_Ioi
    (fun x : ℝ => x ^ (n + 1) / (n + 1) + 0) G (fun x => x ^ n) (fun x hx => hF 0 x hx) hG
  exact ⟨C, fun x hx => by simpa using hC x hx⟩

/-- Obe smeri: −cos x + C je primitivna sin x in vsaka primitivna je te oblike.
obrazec: »\int \sin x\,dx = -\cos x + C« -/
theorem integral_sinusa :
    (∀ C x : ℝ, HasDerivAt (fun x => -cos x + C) (sin x) x) ∧
    ∀ G : ℝ → ℝ, (∀ x, HasDerivAt G (sin x) x) → ∃ C, ∀ x, G x = -cos x + C := by
  have hF : ∀ C x : ℝ, HasDerivAt (fun x => -cos x + C) (sin x) x := fun C x => by
    simpa using ((hasDerivAt_cos x).neg).add_const C
  refine ⟨hF, fun G hG => ?_⟩
  obtain ⟨C, hC⟩ := primitivna_do_konstante Set.univ isOpen_univ isPreconnected_univ
    (fun x => -cos x + 0) G sin (fun x _ => hF 0 x) (fun x _ => hG x)
  exact ⟨C, fun x => by simpa using hC x (Set.mem_univ x)⟩

/-- Obe smeri: sin x + C je primitivna cos x in vsaka primitivna je te oblike.
obrazec: »\int \cos x\,dx = \sin x + C« -/
theorem integral_kosinusa :
    (∀ C x : ℝ, HasDerivAt (fun x => sin x + C) (cos x) x) ∧
    ∀ G : ℝ → ℝ, (∀ x, HasDerivAt G (cos x) x) → ∃ C, ∀ x, G x = sin x + C := by
  have hF : ∀ C x : ℝ, HasDerivAt (fun x => sin x + C) (cos x) x := fun C x => (hasDerivAt_sin x).add_const C
  refine ⟨hF, fun G hG => ?_⟩
  obtain ⟨C, hC⟩ := primitivna_do_konstante Set.univ isOpen_univ isPreconnected_univ
    (fun x => sin x + 0) G cos (fun x _ => hF 0 x) (fun x _ => hG x)
  exact ⟨C, fun x => by simpa using hC x (Set.mem_univ x)⟩

/-- ln|x| + C je primitivna 1/x pri vsakem x ≠ 0; na x > 0 in na x < 0 je vsaka primitivna te oblike (na ℝ \ {0} je
konstanta lahko na vsakem delu drugačna, zato obrat velja po intervalih).
obrazec: »\int \dfrac{1}{x}\,dx = \ln|x| + C« -/
theorem integral_1_x :
    (∀ C x : ℝ, x ≠ 0 → HasDerivAt (fun x => Real.log |x| + C) (1 / x) x) ∧
    (∀ G : ℝ → ℝ, (∀ x, 0 < x → HasDerivAt G (1 / x) x) → ∃ C, ∀ x, 0 < x → G x = Real.log |x| + C) ∧
    ∀ G : ℝ → ℝ, (∀ x, x < 0 → HasDerivAt G (1 / x) x) → ∃ C, ∀ x, x < 0 → G x = Real.log |x| + C := by
  have hF : ∀ C x : ℝ, x ≠ 0 → HasDerivAt (fun x => Real.log |x| + C) (1 / x) x := by
    intro C x hx
    have h := (Real.hasDerivAt_log hx).add_const C
    simp only [Real.log_abs]
    simpa [one_div] using h
  refine ⟨hF, fun G hG => ?_, fun G hG => ?_⟩
  · obtain ⟨C, hC⟩ := primitivna_do_konstante (Set.Ioi 0) isOpen_Ioi isPreconnected_Ioi
      (fun x => Real.log |x| + 0) G (fun x => 1 / x) (fun x hx => hF 0 x (ne_of_gt hx)) hG
    exact ⟨C, fun x hx => by simpa using hC x hx⟩
  · obtain ⟨C, hC⟩ := primitivna_do_konstante (Set.Iio 0) isOpen_Iio isPreconnected_Iio
      (fun x => Real.log |x| + 0) G (fun x => 1 / x) (fun x hx => hF 0 x (ne_of_lt hx)) hG
    exact ⟨C, fun x hx => by simpa using hC x hx⟩

/-- Newton-Leibniz: a ≤ b, F zvezna na [a, b], F' = f na (a, b), f integrabilna ⇒ ∫_a^b f = F(b) − F(a).
obrazec: »\int_a^b f(x)\,dx = F(b) - F(a)« -/
theorem newton_leibniz (f F : ℝ → ℝ) (a b : ℝ) (hab : a ≤ b) (hc : ContinuousOn F (Set.Icc a b))
    (hF : ∀ x ∈ Set.Ioo a b, HasDerivAt F (f x) x)
    (hf : IntervalIntegrable f MeasureTheory.volume a b) : ∫ x in a..b, f x = F b - F a :=
  intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le hab hc hF hf

/-! ## Kombinatorika -/

/-- Število permutacij n elementov.
obrazec: »P_n = n!« -/
theorem permutacije (n : ℕ) : Fintype.card (Equiv.Perm (Fin n)) = n.factorial := by
  simp [Fintype.card_perm]

/-- obrazec: »\dbinom{n}{k} = \dbinom{n}{n - k}« -/
theorem simetrija_binoma (n k : ℕ) (hk : k ≤ n) : n.choose k = n.choose (n - k) :=
  (Nat.choose_symm hk).symm

/-! ## Obrazci fizike in kemije, izpeljani iz definicije ali zakona -/

/-- Molska masa je definirana kot M = m/n (n > 0).
obrazec: »m = n \cdot M«
iz: »M = \dfrac{m}{n}« -/
theorem masa_iz_mnozine (n m M : ℝ) (hn : n ≠ 0) (h : M = m / n) : m = n * M := by
  rw [h, mul_div_cancel₀ m hn]

/-- obrazec: »n = \dfrac{m}{M}«
iz: »M = \dfrac{m}{n}« -/
theorem mnozina_iz_mase (n m M : ℝ) (hM : M ≠ 0) (h : M = m / n) : n = m / M := by
  rw [h, div_div_cancel₀]
  rintro rfl
  simp at h
  exact hM h

/-- obrazec: »n = \dfrac{V}{V_m}«
iz: »V = n \cdot V_m« -/
theorem mnozina_iz_prostornine (n V Vm : ℝ) (hVm : Vm ≠ 0) (h : V = n * Vm) : n = V / Vm := by
  rw [h, mul_div_cancel_right₀ n hVm]

/-- obrazec: »n = c \cdot V«
iz: »c = \dfrac{n}{V}« -/
theorem mnozina_iz_koncentracije (n c V : ℝ) (hV : V ≠ 0) (h : c = n / V) : n = c * V := by
  rw [h, div_mul_cancel₀ n hV]

/-- Redčenje (množina topljenca se ne spremeni) in titracija v razmerju 1 : 1 (enaki množini): n = c₁V₁ = c₂V₂.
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

/-- Hitrost je definirana kot v = s/t (t > 0).
obrazec: »s = v \cdot t«
iz: »v = \dfrac{s}{t}« -/
theorem pot (s v t : ℝ) (ht : t ≠ 0) (h : v = s / t) : s = v * t := by
  rw [h, div_mul_cancel₀ s ht]

/-- Moč je definirana kot P = Q/t (t > 0).
obrazec: »Q = P \cdot t«
iz: »P = \dfrac{Q}{t}« -/
theorem toplota_iz_moci (Q P t : ℝ) (ht : t ≠ 0) (h : P = Q / t) : Q = P * t := by
  rw [h, div_mul_cancel₀ Q ht]

/-- obrazec: »t = \dfrac{Q}{P}«
iz: »P = \dfrac{Q}{t}« -/
theorem cas_iz_moci (Q P t : ℝ) (hP : P ≠ 0) (h : P = Q / t) : t = Q / P := by
  rw [h, div_div_cancel₀]
  rintro rfl
  simp at h
  exact hP h

/-- obrazec: »\lambda = \dfrac{c}{\nu}«
iz: »c = \lambda \nu« -/
theorem valovna_dolzina (c l ν : ℝ) (hν : ν ≠ 0) (h : c = l * ν) : l = c / ν := by
  rw [h, mul_div_cancel_right₀ l hν]

/-- obrazec: »I = \dfrac{U}{R}«
iz: »U = R \cdot I« -/
theorem ohm (U R I : ℝ) (hR : R ≠ 0) (h : U = R * I) : I = U / R := by
  rw [h, mul_div_cancel_left₀ I hR]

/-- Prosti pad iz mirovanja s stalnim pospeškom g (v' = g, h' = v, v(0) = h(0) = 0): h(t) = g t²/2.
Izhodišče (stalni pospešek g) je naravni zakon, ni obrazec generatorja; h = g t²/2 je izpeljan.
obrazec: »h = \dfrac{g t^2}{2}« -/
theorem prosti_pad_pot (g : ℝ) (h v : ℝ → ℝ) (hv : ∀ t, HasDerivAt v g t) (hh : ∀ t, HasDerivAt h (v t) t)
    (hv0 : v 0 = 0) (hh0 : h 0 = 0) (t : ℝ) : h t = g * t ^ 2 / 2 := by
  obtain ⟨C, hC⟩ := primitivna_do_konstante Set.univ isOpen_univ isPreconnected_univ
    (fun t => g * t) v (fun _ => g) (fun t _ => by simpa using (hasDerivAt_id t).const_mul g) (fun t _ => hv t)
  have hC0 : C = 0 := by simpa [hv0] using (hC 0 (Set.mem_univ 0)).symm
  have hvt : ∀ t, v t = g * t := fun t => by simpa [hC0] using hC t (Set.mem_univ t)
  obtain ⟨D, hD⟩ := primitivna_do_konstante Set.univ isOpen_univ isPreconnected_univ
    (fun t => g * t ^ 2 / 2) h (fun t => g * t)
    (fun t _ => by
      have := ((hasDerivAt_pow 2 t).const_mul g).div_const 2
      convert this using 1
      push_cast
      ring)
    (fun t _ => by simpa [hvt t] using hh t)
  have hD0 : D = 0 := by simpa [hh0] using (hD 0 (Set.mem_univ 0)).symm
  simpa [hD0] using hD t (Set.mem_univ t)

/-- Čas prostega pada z višine h (t ≥ 0, g > 0), iz h = g t²/2 (`prosti_pad_pot`).
obrazec: »t = \sqrt{\dfrac{2h}{g}}« -/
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
example : (1 : ℝ) + 2 = -(-3) / 1 := vieta_vsota 1 (-3) 2 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
example : (-1 : ℝ) + -1 = -2 / 1 := vieta_vsota_dvojna 1 2 1 (-1) (by norm_num) (by norm_num) (by norm_num)
example : (2 : ℝ) ^ (3 : ℤ) * 2 ^ (-1 : ℤ) = 2 ^ ((3 : ℤ) + -1) := produkt_potenc 2 (by norm_num) 3 (-1)
example : (4 : ℝ) ^ (0.5 : ℝ) * 4 ^ (0.5 : ℝ) = 4 ^ ((0.5 : ℝ) + 0.5) := produkt_potenc_realno 4 (by norm_num) 0.5 0.5
example : ((5 : ℝ) ^ (3 : ℝ)) ^ (2 : ℝ) = 5 ^ ((3 : ℝ) * 2) := potenca_potence_realno 5 (by norm_num) 3 2
example : (2 : ℝ) * logb 10 3 = logb 10 (3 ^ (2 : ℝ)) := log_potenca 10 3 2 (by norm_num)
example : HasDerivAt (fun x : ℝ => x ^ (0.5 : ℝ)) (0.5 * 4 ^ ((0.5 : ℝ) - 1)) 4 := odvod_potence 0.5 4 (by norm_num)
example : HasDerivAt (fun x : ℝ => x ^ (-1 : ℤ)) ((-1 : ℤ) * 2 ^ ((-1 : ℤ) - 1)) 2 :=
  odvod_potence_cela (-1) 2 (by norm_num)
example : (1 : ℝ) * (-(-4) / (2 * 1)) ^ 2 + (-4) * (-(-4) / (2 * 1)) + 1 ≤ 1 * 7 ^ 2 + (-4) * 7 + 1 :=
  teme_minimum 1 (-4) 1 7 (by norm_num)
example : ∃ C, ∀ x ∈ Set.univ, (fun x : ℝ => x ^ 2 + 5) x = (fun x : ℝ => x ^ 2) x + C :=
  primitivna_do_konstante Set.univ isOpen_univ isPreconnected_univ (fun x => x ^ 2) (fun x => x ^ 2 + 5)
    (fun x => 2 * x) (fun x _ => by simpa using hasDerivAt_pow 2 x)
    (fun x _ => by simpa using (hasDerivAt_pow 2 x).add_const 5)
example := (integral_potence_realno 0.5 (by norm_num)).1 0 4 (by norm_num)
example := (integral_potence_realno 0.5 (by norm_num)).2 (fun x : ℝ => x ^ ((0.5 : ℝ) + 1) / ((0.5 : ℝ) + 1) + 5)
  ((integral_potence_realno 0.5 (by norm_num)).1 5)
example := (integral_potence 2).2 (fun x : ℝ => x ^ (2 + 1) / ((2 : ℕ) + 1 : ℝ) + 5) ((integral_potence 2).1 5)
example := integral_sinusa.2 (fun x => -cos x + 5) (integral_sinusa.1 5)
example := integral_kosinusa.2 (fun x => sin x + 5) (integral_kosinusa.1 5)
example := integral_1_x.2.1 (fun x => Real.log |x| + 5) (fun x hx => integral_1_x.1 5 x (ne_of_gt hx))
example := integral_1_x.2.2 (fun x => Real.log |x| + 5) (fun x hx => integral_1_x.1 5 x (ne_of_lt hx))
example : (fun t : ℝ => 10 * t ^ 2 / 2) 3 = 10 * 3 ^ 2 / 2 :=
  prosti_pad_pot 10 (fun t => 10 * t ^ 2 / 2) (fun t => 10 * t)
    (fun t => by simpa using (hasDerivAt_id t).const_mul (10 : ℝ))
    (fun t => by
      have := ((hasDerivAt_pow 2 t).const_mul (10 : ℝ)).div_const 2
      convert this using 1
      push_cast
      ring)
    (by norm_num) (by norm_num) 3
example : (2 : ℝ) = (7 - 3) / (3 - 1) := smerni_koeficient 2 1 1 3 3 7 (by norm_num) (by norm_num) (by norm_num)
example : (fun n : ℕ => (n : ℝ)) 5 = (fun n : ℕ => (n : ℝ)) 1 + ((5 : ℕ) - 1) * 1 :=
  aritmeticno_zaporedje (fun n => (n : ℝ)) 1 (fun n _ => by push_cast; ring) 5 (by norm_num)
example : HasDerivAt (fun x => Real.log |x| + 0) (1 / 2) 2 := integral_1_x.1 0 2 (by norm_num)
example : ∫ x in (0 : ℝ)..1, 2 * x = (fun x : ℝ => x ^ 2) 1 - (fun x : ℝ => x ^ 2) 0 :=
  newton_leibniz (fun x => 2 * x) (fun x => x ^ 2) 0 1 (by norm_num) (by fun_prop)
    (fun x _ => by simpa using hasDerivAt_pow 2 x)
    ((by fun_prop : Continuous fun x : ℝ => 2 * x).intervalIntegrable 0 1)
example : Nat.choose 5 2 = Nat.choose 5 (5 - 2) := simetrija_binoma 5 2 (by norm_num)
example : (6 : ℝ) = 2 * 3 := masa_iz_mnozine 2 6 3 (by norm_num) (by norm_num)
example : (2 : ℝ) = 6 / 3 := mnozina_iz_mase 2 6 3 (by norm_num) (by norm_num)
example : (2 : ℝ) = 44.8 / 22.4 := mnozina_iz_prostornine 2 44.8 22.4 (by norm_num) (by norm_num)
example : (1 : ℝ) = 2 * 0.5 := mnozina_iz_koncentracije 1 2 0.5 (by norm_num) (by norm_num)
example : (2 : ℝ) * 0.5 = 0.25 * 4 := redcenje 1 2 0.5 0.25 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
example : (2 : ℝ) * 3 = 1 * 6 := boyle 2 3 1 6 1 2 3 (by norm_num) (by norm_num)
example : (10 : ℝ) = 5 * 2 := pot 10 5 2 (by norm_num) (by norm_num)
example : (10 : ℝ) = 5 * 2 := toplota_iz_moci 10 5 2 (by norm_num) (by norm_num)
example : (2 : ℝ) = 10 / 5 := cas_iz_moci 10 5 2 (by norm_num) (by norm_num)
example : (2 : ℝ) = 6 / 3 := valovna_dolzina 6 2 3 (by norm_num) (by norm_num)
example : (2 : ℝ) = 6 / 3 := ohm 6 3 2 (by norm_num) (by norm_num)
example : (2 : ℝ) = √(2 * 20 / 10) := prosti_pad 20 10 2 (by norm_num) (by norm_num) (by norm_num)

end Evklid.Generatorji.Obrazci
