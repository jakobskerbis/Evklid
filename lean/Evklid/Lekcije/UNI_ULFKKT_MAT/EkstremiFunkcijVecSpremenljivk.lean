/-
vir: content/lessons/UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk.md
sha256: 1b40def1e3ea21d43b36d7d8db0c166a889b3d300ee79feb5c74950b2e66dac4
Model: funkcija dveh spremenljivk je f : ℝ × ℝ → ℝ; parcialni odvod f_x v (x, y) je odvod funkcije x ↦ f (x, y) (`HasDerivAt`), drugi
odvodi so odvodi prvih. Lokalni ekstrem je `IsLocalMin`/`IsLocalMax`, sedlo `Sedlo f p`: v vsaki okolici p f zavzame manjšo in večjo
vrednost od f p. »Zvezni drugi parcialni odvodi v okolici T₀« pomeni `ContDiffAt ℝ 2 f T₀`; »strogi« ekstrem velja za vse točke ≠ T₀ iz neke
okolice (`𝓝[≠]`). Gradient v Lagrangeovem izreku je `fderiv` (linearna preslikava ∇f · h). Enote (dm, dB) so izpuščene; zaokrožena
števila so dokazana kot meje.
Ni v Leanu: zgodbe (Ceres, škatla, izenačevalnik), risbe pokrajine in nivojnic, uporaba v stroki, navodila; test drugih odvodov v ℝⁿ (pozitivno in negativno
definitna Hessejeva matrika), Taylorjeva formula z ostankom R kot samostojna trditev, Sylvestrov kriterij in obrobljena Hessejeva matrika (v tej obliki
jih v Mathlibu ni, dokaz bi bil dolg). Test drugih odvodov za dve spremenljivki je dokazan (`test_drugih_odvodov`), v primerih in nalogah pa je narava točke
dokazana neposredno iz definicije. Weierstrassov izrek je v Mathlibu, v nalogi 1 sta največja in najmanjša vrednost dokazani neposredno.
Prav tako nista v Leanu Lagrangeov izrek z več pogoji in korak 8 primera 3 (utemeljitev, da je kandidat res minimum); da je škatla z x = y = 2z najmanjša, je namesto
tega dokazano neposredno z neenakostjo med aritmetično in geometrično sredino (`skatla`).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_MAT.EkstremiFunkcijVecSpremenljivk

open Real Set Filter Topology

/-- Sedlo: f v vsaki okolici točke p zavzame manjšo in večjo vrednost od f p. -/
def Sedlo (f : ℝ × ℝ → ℝ) (p : ℝ × ℝ) : Prop := (∃ᶠ q in 𝓝 p, f q < f p) ∧ ∃ᶠ q in 𝓝 p, f p < f q

/-! ## Orodja -/

/-- Odvod polinoma do stopnje 4.
pomozno -/
theorem pol {f : ℝ → ℝ} (a b c d e : ℝ) (h : ∀ x, f x = a * x ^ 4 + b * x ^ 3 + c * x ^ 2 + d * x + e) {x f' : ℝ}
    (h' : f' = 4 * a * x ^ 3 + 3 * b * x ^ 2 + 2 * c * x + d) : HasDerivAt f f' x := by
  rw [show f = _ from funext h, h']
  exact ((((((hasDerivAt_pow 4 x).const_mul a).add ((hasDerivAt_pow 3 x).const_mul b)).add ((hasDerivAt_pow 2 x).const_mul c)).add
    ((hasDerivAt_id' x).const_mul d)).add_const e).congr_deriv (by norm_num; ring)

/-- Pogosta lastnost vzdolž poti skozi p.
pomozno -/
theorem pot {p : ℝ × ℝ} {P : ℝ × ℝ → Prop} (c : ℝ → ℝ × ℝ) (hc : ContinuousAt c 0) (h0 : c 0 = p) (h : ∀ t, 0 < t → t < 1 → P (c t)) :
    ∃ᶠ q in 𝓝 p, P q := by
  have h1 : Tendsto c (𝓝[>] 0) (𝓝 p) := h0 ▸ hc.tendsto.mono_left nhdsWithin_le_nhds
  refine h1.frequently (Eventually.frequently ?_)
  filter_upwards [Ioo_mem_nhdsGT (zero_lt_one' ℝ)] with t ht using h t ht.1 ht.2

/-- Sedlo ni ekstrem.
pomozno -/
theorem sedlo_ni {f : ℝ × ℝ → ℝ} {p : ℝ × ℝ} (h : Sedlo f p) : ¬ IsLocalExtr f p := by
  rintro (h1 | h1)
  · exact h.1 (h1.mono fun q hq => not_lt.2 hq)
  · exact h.2 (h1.mono fun q hq => not_lt.2 hq)

/-- |a − b| < c iz mej.
pomozno -/
theorem meja {a b c : ℝ} (h₁ : b - c < a) (h₂ : a < b + c) : |a - b| < c := abs_lt.2 ⟨by linarith, by linarith⟩

/-- Potrebni pogoj.
pomozno -/
theorem potreben {f : ℝ × ℝ → ℝ} {x₀ y₀ a b : ℝ} (h : IsLocalExtr f (x₀, y₀)) (hx : HasDerivAt (fun x => f (x, y₀)) a x₀)
    (hy : HasDerivAt (fun y => f (x₀, y)) b y₀) : a = 0 ∧ b = 0 := by
  have c1 : Tendsto (fun x => (x, y₀)) (𝓝 x₀) (𝓝 (x₀, y₀)) := (Continuous.prodMk_left y₀).tendsto x₀
  have c2 : Tendsto (fun y => (x₀, y)) (𝓝 y₀) (𝓝 (x₀, y₀)) := (Continuous.prodMk_right x₀).tendsto y₀
  constructor
  · refine IsLocalExtr.hasDerivAt_eq_zero ?_ hx
    exact h.imp (fun h => c1.eventually (p := fun q => f (x₀, y₀) ≤ f q) h) fun h => c1.eventually (p := fun q => f q ≤ f (x₀, y₀)) h
  · refine IsLocalExtr.hasDerivAt_eq_zero ?_ hy
    exact h.imp (fun h => c2.eventually (p := fun q => f (x₀, y₀) ≤ f q) h) fun h => c2.eventually (p := fun q => f q ≤ f (x₀, y₀)) h

/-! ## Razlaga -/

/-- Potrebni pogoj: v lokalnem ekstremu sta oba parcialna odvoda nič.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#potrebni-pogoj
besedilo: »$$\nabla f(x_0, y_0) = \big(f_x(x_0, y_0),\ f_y(x_0, y_0)\big) = (0, 0).$$« -/
theorem potrebni_pogoj {f : ℝ × ℝ → ℝ} {x₀ y₀ fx fy : ℝ} (h : IsLocalExtr f (x₀, y₀)) (hx : HasDerivAt (fun x => f (x, y₀)) fx x₀)
    (hy : HasDerivAt (fun y => f (x₀, y)) fy y₀) : (fx, fy) = ((0, 0) : ℝ × ℝ) := by
  rw [(potreben h hx hy).1, (potreben h hx hy).2]

example := potrebni_pogoj (f := fun _ => 0) (x₀ := 0) (y₀ := 0) (Or.inl (Eventually.of_forall fun _ => le_rfl)) (hasDerivAt_const _ _)
  (hasDerivAt_const _ _)

/-- Razlog: zamrznjena funkcija x ↦ f(x, y₀) ima ekstrem v x₀, zato je f_x = 0; enako za y.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#potrebni-razlog
besedilo: »če $y$ zamrznemo na $y_0$, ima funkcija ene spremenljivke $x \mapsto f(x, y_0)$ ekstrem v $x_0$, zato je njen odvod $f_x(x_0, y_0) = 0$. Enako velja za $y$.« -/
theorem potrebni_razlog {f : ℝ × ℝ → ℝ} {x₀ y₀ : ℝ} (h : IsLocalExtr f (x₀, y₀)) :
    IsLocalExtr (fun x => f (x, y₀)) x₀ ∧ IsLocalExtr (fun y => f (x₀, y)) y₀ ∧
      (∀ a, HasDerivAt (fun x => f (x, y₀)) a x₀ → a = 0) ∧ ∀ b, HasDerivAt (fun y => f (x₀, y)) b y₀ → b = 0 := by
  have c1 : Tendsto (fun x => (x, y₀)) (𝓝 x₀) (𝓝 (x₀, y₀)) := (Continuous.prodMk_left y₀).tendsto x₀
  have c2 : Tendsto (fun y => (x₀, y)) (𝓝 y₀) (𝓝 (x₀, y₀)) := (Continuous.prodMk_right x₀).tendsto y₀
  have h1 : IsLocalExtr (fun x => f (x, y₀)) x₀ := h.imp (fun h => c1.eventually (p := fun q => f (x₀, y₀) ≤ f q) h) fun h => c1.eventually (p := fun q => f q ≤ f (x₀, y₀)) h
  have h2 : IsLocalExtr (fun y => f (x₀, y)) y₀ := h.imp (fun h => c2.eventually (p := fun q => f (x₀, y₀) ≤ f q) h) fun h => c2.eventually (p := fun q => f q ≤ f (x₀, y₀)) h
  exact ⟨h1, h2, fun a ha => h1.hasDerivAt_eq_zero ha, fun b hb => h2.hasDerivAt_eq_zero hb⟩

example := (potrebni_razlog (f := fun _ => 0) (x₀ := 0) (y₀ := 0) (Or.inl (Eventually.of_forall fun _ => le_rfl))).2.2.1 0 (hasDerivAt_const _ _)

/-- x² − y² v (0, 0): stacionarna točka, po osi x raste, po osi y pada, sedlo.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#sedlo-primer
besedilo: »Primer sedla je $f(x, y) = x^2 - y^2$ v $(0, 0)$: v smeri osi $x$ funkcija narašča, v smeri osi $y$ pada« -/
theorem sedlo_primer : Sedlo (fun p => p.1 ^ 2 - p.2 ^ 2) (0, 0) ∧ (∀ x : ℝ, x ≠ 0 → (0 : ℝ) < x ^ 2 - 0 ^ 2) ∧
    (∀ y : ℝ, y ≠ 0 → (0 : ℝ) ^ 2 - y ^ 2 < 0) ∧ HasDerivAt (fun x : ℝ => x ^ 2 - 0 ^ 2) 0 0 ∧ HasDerivAt (fun y : ℝ => 0 ^ 2 - y ^ 2) 0 0 := by
  refine ⟨⟨pot (fun t => (0, t)) (by fun_prop) rfl ?_, pot (fun t => (t, 0)) (by fun_prop) rfl ?_⟩, ?_, ?_, ?_, ?_⟩
  · intro t h _; have := pow_pos h 2; simp only; linarith
  · intro t h _; have := pow_pos h 2; simp only; linarith
  · intro x hx; have := pow_pos (abs_pos.2 hx) 2; rw [sq_abs] at this; linarith
  · intro x hx; have := pow_pos (abs_pos.2 hx) 2; rw [sq_abs] at this; linarith
  · exact pol 0 0 1 0 0 (fun x => by ring) (by ring)
  · exact pol 0 0 (-1) 0 0 (fun x => by ring) (by ring)

example := sedlo_primer.2.1 1 one_ne_zero
example := sedlo_primer.2.2.1 1 one_ne_zero

/-- f = xy: izhodišče je sedlo.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#sedlo-xy
besedilo: »Nima, izhodišče je sedlo. Gradient $(y, x)$ je tam res nič, a na premici $y = x$ je $f = x^2 \ge 0$, na premici $y = -x$ pa $f = -x^2 \le 0$, zato $f$ blizu izhodišča zavzame oba predznaka.« -/
theorem sedlo_xy : ¬ IsLocalExtr (fun p : ℝ × ℝ => p.1 * p.2) (0, 0) ∧ Sedlo (fun p => p.1 * p.2) (0, 0) ∧
    (∀ x y : ℝ, HasDerivAt (fun x => x * y) y x ∧ HasDerivAt (fun y => x * y) x y) ∧
    ∀ x : ℝ, x * x = x ^ 2 ∧ 0 ≤ x ^ 2 ∧ x * -x = -x ^ 2 ∧ -x ^ 2 ≤ 0 := by
  have hs : Sedlo (fun p => p.1 * p.2) (0, 0) := by
    refine ⟨pot (fun t => (t, -t)) (by fun_prop) (by simp) ?_, pot (fun t => (t, t)) (by fun_prop) rfl ?_⟩
    · intro t h _; simp only; nlinarith
    · intro t h _; simp only; nlinarith
  refine ⟨sedlo_ni hs, hs, fun x y => ⟨?_, ?_⟩, fun x => ⟨by ring, sq_nonneg x, by ring, by linarith [sq_nonneg x]⟩⟩
  · exact pol 0 0 0 y 0 (fun x => by ring) (by ring)
  · exact pol 0 0 0 x 0 (fun x => by ring) (by ring)

/-- Determinanta simetrične Hessejeve matrike.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#hesse-determinanta
besedilo: »Njena determinanta je $\det H = f_{xx} f_{yy} - f_{xy}^2$.« -/
theorem hesse_determinanta (fxx fxy fyy : ℝ) : (!![fxx, fxy; fxy, fyy] : Matrix (Fin 2) (Fin 2) ℝ).det = fxx * fyy - fxy ^ 2 := by
  simp [Matrix.det_fin_two]; ring

/-- Pri D > 0 sta A in C istega predznaka.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#isti-predznak
besedilo: »Pri $D > 0$ sta $A$ in $C$ istega predznaka, zato lahko namesto $A$ pogledamo tudi $C$« -/
theorem isti_predznak {A B C : ℝ} (h : 0 < A * C - B ^ 2) : (0 < A ↔ 0 < C) ∧ (A < 0 ↔ C < 0) := by
  have h1 : 0 < A * C := by nlinarith [sq_nonneg B]
  rcases pos_and_pos_or_neg_and_neg_of_mul_pos h1 with ⟨a, c⟩ | ⟨a, c⟩
  · exact ⟨by simp [a, c], by constructor <;> intro <;> linarith⟩
  · exact ⟨by constructor <;> intro <;> linarith, by simp [a, c]⟩

example := isti_predznak (A := 1) (B := 0) (C := 1) (by norm_num)

/-- Dopolnitev kvadratne forme do kvadrata.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#dopolnitev
besedilo: »$$Ah^2 + 2Bhk + Ck^2 = A\left(h + \tfrac{B}{A}k\right)^2 + \tfrac{AC - B^2}{A}\,k^2.$$« -/
theorem dopolnitev {A : ℝ} (hA : A ≠ 0) (B C h k : ℝ) :
    A * h ^ 2 + 2 * B * h * k + C * k ^ 2 = A * (h + B / A * k) ^ 2 + (A * C - B ^ 2) / A * k ^ 2 := by
  field_simp; ring

example := dopolnitev one_ne_zero 1 1 1 1

/-- Predznak forme: pri D > 0 je definitna s predznakom A, pri D < 0 zavzame oba predznaka.
pomozno -/
theorem forma (A B C : ℝ) :
    (0 < A * C - B ^ 2 → 0 < A → ∀ h k : ℝ, (h, k) ≠ (0, 0) → 0 < A * h ^ 2 + 2 * B * h * k + C * k ^ 2) ∧
    (0 < A * C - B ^ 2 → A < 0 → ∀ h k : ℝ, (h, k) ≠ (0, 0) → A * h ^ 2 + 2 * B * h * k + C * k ^ 2 < 0) ∧
    (A * C - B ^ 2 < 0 → (∃ h k : ℝ, 0 < A * h ^ 2 + 2 * B * h * k + C * k ^ 2) ∧ ∃ h k : ℝ, A * h ^ 2 + 2 * B * h * k + C * k ^ 2 < 0) := by
  have key : ∀ A B C : ℝ, 0 < A * C - B ^ 2 → 0 < A → ∀ h k : ℝ, (h, k) ≠ (0, 0) → 0 < A * h ^ 2 + 2 * B * h * k + C * k ^ 2 := by
    intro A B C hD hA h k hk
    rw [dopolnitev hA.ne']
    rcases eq_or_ne k 0 with rfl | h0
    · have : h ≠ 0 := fun h0 => hk (by rw [h0])
      simp only [mul_zero, add_zero]
      positivity
    · positivity
  refine ⟨key A B C, fun hD hA h k hk => ?_, fun hD => ?_⟩
  · have := key (-A) (-B) (-C) (by linarith) (by linarith) h k hk
    linarith
  · rcases lt_trichotomy A 0 with hA | hA | hA
    · refine ⟨⟨-B, A, ?_⟩, 1, 0, by linarith⟩
      nlinarith [mul_pos_of_neg_of_neg hA hD]
    · subst hA
      have hB : B ≠ 0 := by rintro rfl; norm_num at hD
      refine ⟨⟨(1 - C) / (2 * B), 1, ?_⟩, (-1 - C) / (2 * B), 1, ?_⟩
      · rw [show 0 * ((1 - C) / (2 * B)) ^ 2 + 2 * B * ((1 - C) / (2 * B)) * 1 + C * 1 ^ 2 = 1 by field_simp; ring]; norm_num
      · rw [show 0 * ((-1 - C) / (2 * B)) ^ 2 + 2 * B * ((-1 - C) / (2 * B)) * 1 + C * 1 ^ 2 = -1 by field_simp; ring]; norm_num
    · refine ⟨⟨1, 0, by linarith⟩, -B, A, ?_⟩
      nlinarith [mul_neg_of_pos_of_neg hA hD]

/-- Predznaki kvadratne forme.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#predznaki-forme
besedilo: »Pri $D > 0$ imata oba člena predznak števila $A$ in nista hkrati nič, zato je forma pri $A > 0$ pozitivna, pri $A < 0$ negativna. Pri $D < 0$ da $k = 0$, $h \neq 0$ predznak $A$, izbira $h = -\frac{B}{A}k$, $k \neq 0$ pa nasprotni predznak« -/
theorem predznaki_forme {A B C : ℝ} (hA : A ≠ 0) :
    (0 < A * C - B ^ 2 → (0 < A → ∀ h k : ℝ, (h, k) ≠ (0, 0) → 0 < A * h ^ 2 + 2 * B * h * k + C * k ^ 2) ∧
      (A < 0 → ∀ h k : ℝ, (h, k) ≠ (0, 0) → A * h ^ 2 + 2 * B * h * k + C * k ^ 2 < 0)) ∧
    (A * C - B ^ 2 < 0 → (∀ h : ℝ, h ≠ 0 → 0 < A * (A * h ^ 2 + 2 * B * h * 0 + C * 0 ^ 2)) ∧
      ∀ k : ℝ, k ≠ 0 → A * (A * (-B / A * k) ^ 2 + 2 * B * (-B / A * k) * k + C * k ^ 2) < 0) := by
  refine ⟨fun h => ⟨(forma A B C).1 h, (forma A B C).2.1 h⟩, fun h => ⟨fun x hx => ?_, fun k hk => ?_⟩⟩
  · have : A * (A * x ^ 2 + 2 * B * x * 0 + C * 0 ^ 2) = (A * x) ^ 2 := by ring
    rw [this]; positivity
  · have : A * (A * (-B / A * k) ^ 2 + 2 * B * (-B / A * k) * k + C * k ^ 2) = (A * C - B ^ 2) * k ^ 2 := by field_simp; ring
    rw [this]; exact mul_neg_of_neg_of_pos h (by positivity)

example := (predznaki_forme (A := 1) (B := 0) (C := 1) one_ne_zero).1 (by norm_num)
example := (predznaki_forme (A := 1) (B := 0) (C := -1) one_ne_zero).2 (by norm_num)

/-- Stacionarne točke Lagrangeove funkcije L = f − λg: f_x = λg_x, f_y = λg_y, g = 0.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#lagrange-sistem
besedilo: »$$f_x = \lambda g_x, \qquad f_y = \lambda g_y, \qquad g(x, y) = 0.$$« -/
theorem lagrange_sistem {f g : ℝ × ℝ → ℝ} {x y l fx fy gx gy : ℝ} (h1 : HasDerivAt (fun x => f (x, y)) fx x)
    (h2 : HasDerivAt (fun y => f (x, y)) fy y) (h3 : HasDerivAt (fun x => g (x, y)) gx x) (h4 : HasDerivAt (fun y => g (x, y)) gy y) :
    (HasDerivAt (fun x => f (x, y) - l * g (x, y)) 0 x ∧ HasDerivAt (fun y => f (x, y) - l * g (x, y)) 0 y ∧
      HasDerivAt (fun l => f (x, y) - l * g (x, y)) 0 l) ↔ fx = l * gx ∧ fy = l * gy ∧ g (x, y) = 0 := by
  have a := h1.sub (h3.const_mul l)
  have b := h2.sub (h4.const_mul l)
  have c : HasDerivAt (fun l => f (x, y) - l * g (x, y)) (-g (x, y)) l :=
    (((hasDerivAt_id' l).mul_const (g (x, y))).const_sub (f (x, y))).congr_deriv (by ring)
  constructor
  · rintro ⟨p, q, r⟩
    exact ⟨sub_eq_zero.1 (a.unique p), sub_eq_zero.1 (b.unique q), neg_eq_zero.1 (c.unique r)⟩
  · rintro ⟨p, q, r⟩
    exact ⟨a.congr_deriv (sub_eq_zero.2 p), b.congr_deriv (sub_eq_zero.2 q), c.congr_deriv (neg_eq_zero.2 r)⟩

example := lagrange_sistem (f := fun _ => 0) (g := fun _ => 0) (x := 0) (y := 0) (l := 0) (hasDerivAt_const _ _) (hasDerivAt_const _ _)
  (hasDerivAt_const _ _) (hasDerivAt_const _ _)

/-- x + y ≤ 2 na krožnici x² + y² = 2, enakost natanko v (1, 1).
pomozno -/
theorem kroznica (x y : ℝ) (h : x ^ 2 + y ^ 2 = 2) : x + y ≤ 2 ∧ (x + y = 2 ↔ x = 1 ∧ y = 1) ∧ -2 ≤ x + y ∧ (x + y = -2 ↔ x = -1 ∧ y = -1) := by
  refine ⟨by nlinarith [sq_nonneg (x - 1), sq_nonneg (y - 1)], ⟨fun e => ?_, by rintro ⟨rfl, rfl⟩; norm_num⟩,
    by nlinarith [sq_nonneg (x + 1), sq_nonneg (y + 1)], ⟨fun e => ?_, by rintro ⟨rfl, rfl⟩; norm_num⟩⟩
  · constructor <;> nlinarith [sq_nonneg (x - 1), sq_nonneg (y - 1)]
  · constructor <;> nlinarith [sq_nonneg (x + 1), sq_nonneg (y + 1)]

/-- f = x + y ima povsod gradient (1, 1) ≠ 0, na krožnici pa doseže največjo vrednost.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#gradient-ni-nic
besedilo: »Funkcija $f = x + y$ ima povsod $\nabla f = (1, 1) \neq 0$, na krožnici pa vseeno doseže največjo vrednost.« -/
theorem gradient_ni_nic : (∀ x y : ℝ, HasDerivAt (fun x => x + y) 1 x ∧ HasDerivAt (fun y => x + y) 1 y) ∧ ((1, 1) : ℝ × ℝ) ≠ 0 ∧
    ∃ p : ℝ × ℝ, p.1 ^ 2 + p.2 ^ 2 = 2 ∧ ∀ q : ℝ × ℝ, q.1 ^ 2 + q.2 ^ 2 = 2 → q.1 + q.2 ≤ p.1 + p.2 := by
  refine ⟨fun x y => ⟨(hasDerivAt_id' x).add_const y, (hasDerivAt_id' y).const_add x⟩, by simp, (1, 1), by norm_num, fun q hq => ?_⟩
  have := (kroznica q.1 q.2 hq).1
  norm_num; linarith

example := gradient_ni_nic.2.2.choose_spec.2 (1, 1) (by norm_num)

/-- Lagrangeov izrek: v lokalnem ekstremu na množici {g = 0} z ∇g ≠ 0 je ∇f = λ∇g.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#lagrange
besedilo: »Naj bosta $f$ in $g$ zvezno odvedljivi v okolici točke $T_0$, $g(T_0) = 0$ in $\nabla g(T_0) \neq 0$. Če ima $f$ v $T_0$ lokalni ekstrem na množici $\{g = 0\}$, obstaja $\lambda \in \mathbb{R}$, da je $\nabla f(T_0) = \lambda \nabla g(T_0)$.« -/
theorem lagrange {f g : ℝ × ℝ → ℝ} {T : ℝ × ℝ} (hf : ContDiffAt ℝ 1 f T) (hg : ContDiffAt ℝ 1 g T) (h0 : g T = 0)
    (hn : fderiv ℝ g T ≠ 0) (h : IsLocalExtrOn f {p | g p = 0} T) : ∃ l : ℝ, fderiv ℝ f T = l • fderiv ℝ g T := by
  rw [← h0] at h
  have hf1 := (hf.differentiableAt one_ne_zero).hasFDerivAt
  have hg1 := (hg.differentiableAt one_ne_zero).hasFDerivAt
  obtain ⟨a, b, hab, e⟩ := h.exists_multipliers_of_hasStrictFDerivAt_1d (hg.hasStrictFDerivAt hg1 one_ne_zero) (hf.hasStrictFDerivAt hf1 one_ne_zero)
  have hb : b ≠ 0 := by
    rintro rfl
    rw [zero_smul, add_zero] at e
    rcases smul_eq_zero.1 e with rfl | e
    · exact hab rfl
    · exact hn e
  refine ⟨-(a / b), ContinuousLinearMap.ext fun p => ?_⟩
  have h1 : a * fderiv ℝ g T p + b * fderiv ℝ f T p = 0 := DFunLike.congr_fun e p
  change fderiv ℝ f T p = -(a / b) * fderiv ℝ g T p
  rw [← neg_div, div_mul_eq_mul_div, eq_div_iff hb]
  linear_combination h1

example := lagrange (f := fun _ => 0) (g := Prod.fst) (T := 0) contDiffAt_const contDiffAt_fst rfl
  (by rw [fderiv_fst]; intro h; simpa using DFunLike.congr_fun h (1, 0)) (Or.inl (Eventually.of_forall fun _ => le_rfl))

/-- Dokaz: verižno pravilo vzdolž poti r da ∇f · r'(0) = 0 in ∇g · r'(0) = 0; vektorja, pravokotna na isti neničelni vektor, sta vzporedna.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#lagrange-dokaz
besedilo: »Funkcija $\varphi(t) = f(r(t))$ ima ekstrem pri $t = 0$, zato je $\varphi'(0) = \nabla f(T_0) \cdot r'(0) = 0$. Iz $g(r(t)) = 0$ z odvajanjem dobimo še $\nabla g(T_0) \cdot r'(0) = 0$. V ravnini sta oba gradienta pravokotna na isti neničelni vektor $r'(0)$, zato sta vzporedna, in ker je $\nabla g(T_0) \neq 0$, je $\nabla f(T_0) = \lambda \nabla g(T_0)$.« -/
theorem lagrange_dokaz {f g : ℝ × ℝ → ℝ} {r : ℝ → ℝ × ℝ} {r' T : ℝ × ℝ} {f' g' : ℝ × ℝ →L[ℝ] ℝ} (hr0 : r 0 = T) (hr : HasDerivAt r r' 0)
    (hr' : r' ≠ 0) (hf : HasFDerivAt f f' T) (hg : HasFDerivAt g g' T) (hn : g' ≠ 0) (hz : ∀ᶠ t in 𝓝 0, g (r t) = 0)
    (he : IsLocalExtr (fun t => f (r t)) 0) : f' r' = 0 ∧ g' r' = 0 ∧ ∃ l : ℝ, f' = l • g' := by
  subst hr0
  have a : f' r' = 0 := he.hasDerivAt_eq_zero (hf.comp_hasDerivAt 0 hr)
  have b : g' r' = 0 := by
    have h1 : HasDerivAt (fun t => g (r t)) (g' r') 0 := hg.comp_hasDerivAt 0 hr
    have h2 : HasDerivAt (fun t => g (r t)) 0 0 := (hasDerivAt_const (0 : ℝ) (0 : ℝ)).congr_of_eventuallyEq hz
    exact h1.unique h2
  refine ⟨a, b, ?_⟩
  have ex : ∀ (L : ℝ × ℝ →L[ℝ] ℝ) (p : ℝ × ℝ), L p = p.1 * L (1, 0) + p.2 * L (0, 1) := fun L p => by
    conv_lhs => rw [show p = p.1 • ((1 : ℝ), (0 : ℝ)) + p.2 • ((0 : ℝ), (1 : ℝ)) by ext <;> simp]
    rw [map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]
  rw [ex] at a b
  have hd : f' (1, 0) * g' (0, 1) = f' (0, 1) * g' (1, 0) := by
    by_contra hne
    have h0 : f' (1, 0) * g' (0, 1) - f' (0, 1) * g' (1, 0) ≠ 0 := sub_ne_zero.2 hne
    have h1 : r'.1 * (f' (1, 0) * g' (0, 1) - f' (0, 1) * g' (1, 0)) = 0 := by linear_combination g' (0, 1) * a - f' (0, 1) * b
    have h2 : r'.2 * (f' (1, 0) * g' (0, 1) - f' (0, 1) * g' (1, 0)) = 0 := by linear_combination f' (1, 0) * b - g' (1, 0) * a
    exact hr' (Prod.ext ((mul_eq_zero.1 h1).resolve_right h0) ((mul_eq_zero.1 h2).resolve_right h0))
  by_cases h1 : g' (1, 0) = 0
  · have h2 : g' (0, 1) ≠ 0 := fun h2 => hn (ContinuousLinearMap.ext fun p => by rw [ex g' p, h1, h2]; simp)
    have h3 : f' (1, 0) = 0 := by rw [h1, mul_zero] at hd; exact (mul_eq_zero.1 hd).resolve_right h2
    refine ⟨f' (0, 1) / g' (0, 1), ContinuousLinearMap.ext fun p => ?_⟩
    change f' p = f' (0, 1) / g' (0, 1) * g' p
    rw [ex f' p, ex g' p, h1, h3, div_mul_eq_mul_div, eq_div_iff h2]; ring
  · refine ⟨f' (1, 0) / g' (1, 0), ContinuousLinearMap.ext fun p => ?_⟩
    change f' p = f' (1, 0) / g' (1, 0) * g' p
    rw [ex f' p, ex g' p, div_mul_eq_mul_div, eq_div_iff h1]; linear_combination (-p.2) * hd

example := lagrange_dokaz (f := fun _ => 0) (g := Prod.fst) (r := fun t => (0, t)) (r' := (0, 1)) (T := (0, 0)) rfl
  ((hasDerivAt_const _ _).prodMk (hasDerivAt_id' _)) (by simp) (hasFDerivAt_const _ _) hasFDerivAt_fst
  (by intro h; simpa using DFunLike.congr_fun h (1, 0)) (Eventually.of_forall fun _ => rfl) (Or.inl (Eventually.of_forall fun _ => le_rfl))

/-! ## Primer 1 -/

/-- Korak 1.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#p1-korak1
besedilo: »Parcialna odvoda: $f_x = 2x - 4$, $f_y = 2y + 6$.« -/
theorem p1_korak1 (x y : ℝ) : HasDerivAt (fun x => x ^ 2 + y ^ 2 - 4 * x + 6 * y + 1) (2 * x - 4) x ∧
    HasDerivAt (fun y => x ^ 2 + y ^ 2 - 4 * x + 6 * y + 1) (2 * y + 6) y :=
  ⟨pol 0 0 1 (-4) (y ^ 2 + 6 * y + 1) (fun x => by ring) (by ring), pol 0 0 1 6 (x ^ 2 - 4 * x + 1) (fun x => by ring) (by ring)⟩

/-- Korak 2: edina stacionarna točka (2, −3).
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#p1-korak2
besedilo: »Sistem $2x - 4 = 0$, $2y + 6 = 0$ ima rešitev $x = 2$, $y = -3$. Edina stacionarna točka je $T(2, -3)$.« -/
theorem p1_korak2 (x y : ℝ) : (2 * x - 4 = 0 ∧ 2 * y + 6 = 0) ↔ x = 2 ∧ y = -3 := by
  constructor <;> rintro ⟨h, h'⟩ <;> constructor <;> linarith

/-- Korak 3: drugi odvodi, D = 4 > 0, lokalni minimum.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#p1-korak3
besedilo: »Drugi odvodi: $f_{xx} = 2$, $f_{yy} = 2$, $f_{xy} = 0$, torej $D = 2 \cdot 2 - 0^2 = 4 > 0$ in $f_{xx} > 0$, zato je v $T$ lokalni minimum.« -/
theorem p1_korak3 : (∀ x y : ℝ, HasDerivAt (fun x => 2 * x - 4) 2 x ∧ HasDerivAt (fun y => 2 * y + 6) 2 y ∧ HasDerivAt (fun _ : ℝ => 2 * x - 4) 0 y) ∧
    (2 : ℝ) * 2 - 0 ^ 2 = 4 ∧ IsLocalMin (fun p : ℝ × ℝ => p.1 ^ 2 + p.2 ^ 2 - 4 * p.1 + 6 * p.2 + 1) (2, -3) := by
  refine ⟨fun x y => ⟨pol 0 0 0 2 (-4) (fun x => by ring) (by ring), pol 0 0 0 2 6 (fun x => by ring) (by ring), hasDerivAt_const _ _⟩,
    by norm_num, Eventually.of_forall fun p => ?_⟩
  norm_num; nlinarith [sq_nonneg (p.1 - 2), sq_nonneg (p.2 + 3)]

/-- Korak 4: vrednost −12.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#p1-korak4
besedilo: »Vrednost: $f(2, -3) = 4 + 9 - 8 - 18 + 1 = -12$.« -/
theorem p1_korak4 : (2 : ℝ) ^ 2 + (-3) ^ 2 - 4 * 2 + 6 * (-3) + 1 = 4 + 9 - 8 - 18 + 1 ∧ (4 : ℝ) + 9 - 8 - 18 + 1 = -12 := by norm_num

/-- Korak 5: dopolnitev do kvadrata, globalni minimum.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#p1-korak5
besedilo: »Preizkus z dopolnitvijo do kvadrata: $f = (x - 2)^2 + (y + 3)^2 - 12 \ge -12$. Minimum je celo globalni.« -/
theorem p1_korak5 (x y : ℝ) : x ^ 2 + y ^ 2 - 4 * x + 6 * y + 1 = (x - 2) ^ 2 + (y + 3) ^ 2 - 12 ∧ (x - 2) ^ 2 + (y + 3) ^ 2 - 12 ≥ -12 :=
  ⟨by ring, by nlinarith [sq_nonneg (x - 2), sq_nonneg (y + 3)]⟩

/-! ## Primer 2 -/

/-- Lokalni minimum f = x³ + y³ − 3xy v (1, 1).
pomozno -/
theorem p2_min : IsLocalMin (fun p : ℝ × ℝ => p.1 ^ 3 + p.2 ^ 3 - 3 * p.1 * p.2) (1, 1) := by
  have h : ∀ᶠ p : ℝ × ℝ in 𝓝 (1, 1), 0 < p.1 + p.2 + 1 :=
    (isOpen_lt continuous_const ((continuous_fst.add continuous_snd).add continuous_const)).mem_nhds (by norm_num)
  filter_upwards [h] with p hp
  have e : p.1 ^ 3 + p.2 ^ 3 - 3 * p.1 * p.2 - (1 ^ 3 + 1 ^ 3 - 3 * 1 * 1) =
      (p.1 + p.2 + 1) * (((p.1 - p.2) ^ 2 + (p.1 - 1) ^ 2 + (p.2 - 1) ^ 2) / 2) := by ring
  have : 0 ≤ (p.1 + p.2 + 1) * (((p.1 - p.2) ^ 2 + (p.1 - 1) ^ 2 + (p.2 - 1) ^ 2) / 2) := by positivity
  linarith

/-- Izhodišče je sedlo f = x³ + y³ − 3xy.
pomozno -/
theorem p2_sedlo : Sedlo (fun p : ℝ × ℝ => p.1 ^ 3 + p.2 ^ 3 - 3 * p.1 * p.2) (0, 0) := by
  refine ⟨pot (fun t => (t, t)) (by fun_prop) rfl ?_, pot (fun t => (t, 0)) (by fun_prop) rfl ?_⟩
  · intro t h h1
    have : t ^ 3 + t ^ 3 - 3 * t * t = t ^ 2 * (2 * t - 3) := by ring
    have h2 := mul_neg_of_pos_of_neg (pow_pos h 2) (show 2 * t - 3 < 0 by linarith)
    norm_num; linarith
  · intro t h _; have := pow_pos h 3; norm_num; linarith

/-- Korak 1.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#p2-korak1
besedilo: »Parcialna odvoda: $f_x = 3x^2 - 3y$, $f_y = 3y^2 - 3x$.« -/
theorem p2_korak1 (x y : ℝ) : HasDerivAt (fun x => x ^ 3 + y ^ 3 - 3 * x * y) (3 * x ^ 2 - 3 * y) x ∧
    HasDerivAt (fun y => x ^ 3 + y ^ 3 - 3 * x * y) (3 * y ^ 2 - 3 * x) y :=
  ⟨pol 0 1 0 (-3 * y) (y ^ 3) (fun x => by ring) (by ring), pol 0 1 0 (-3 * x) (x ^ 3) (fun x => by ring) (by ring)⟩

/-- x(x³ − 1) = 0 ⇔ x = 0 ali x = 1.
pomozno -/
theorem kub_nicle (x : ℝ) : x * (x ^ 3 - 1) = 0 ↔ x = 0 ∨ x = 1 := by
  have e : x ^ 3 - 1 = (x - 1) * (x ^ 2 + x + 1) := by ring
  have h : x ^ 2 + x + 1 ≠ 0 := by nlinarith [sq_nonneg (x + 1 / 2)]
  rw [mul_eq_zero, e, mul_eq_zero, sub_eq_zero]; simp [h]

/-- Korak 2: rešitev sistema.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#p2-korak2
besedilo: »Iz $f_x = 0$ sledi $y = x^2$. Vstavimo v $f_y = 0$: $x^4 - x = 0$, torej $x(x^3 - 1) = 0$, od koder $x = 0$ ali $x = 1$ (realne rešitve).« -/
theorem p2_korak2 (x y : ℝ) : (3 * x ^ 2 - 3 * y = 0 ↔ y = x ^ 2) ∧ (3 * (x ^ 2) ^ 2 - 3 * x = 0 ↔ x ^ 4 - x = 0) ∧
    x ^ 4 - x = x * (x ^ 3 - 1) ∧ (x * (x ^ 3 - 1) = 0 ↔ x = 0 ∨ x = 1) ∧
    (3 * x ^ 2 - 3 * y = 0 ∧ 3 * y ^ 2 - 3 * x = 0 ↔ (x, y) = (0, 0) ∨ (x, y) = (1, 1)) := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linear_combination h / 3, fun h => by linear_combination 3 * h⟩, by ring,
    kub_nicle x, ⟨?_, ?_⟩⟩
  · rintro ⟨h1, h2⟩
    have hy : y = x ^ 2 := by linarith
    have : x * (x ^ 3 - 1) = 0 := by rw [hy] at h2; linear_combination h2 / 3
    rcases (kub_nicle x).1 this with rfl | rfl
    · left; rw [hy]; norm_num
    · right; rw [hy]; norm_num
  · rintro (h | h) <;> obtain ⟨rfl, rfl⟩ := Prod.mk.inj h <;> norm_num

/-- Korak 4: drugi odvodi in D = 36xy − 9.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#p2-korak4
besedilo: »Drugi odvodi: $f_{xx} = 6x$, $f_{yy} = 6y$, $f_{xy} = -3$, zato je $D = 36xy - 9$.« -/
theorem p2_korak4 (x y : ℝ) : HasDerivAt (fun x => 3 * x ^ 2 - 3 * y) (6 * x) x ∧ HasDerivAt (fun y => 3 * y ^ 2 - 3 * x) (6 * y) y ∧
    HasDerivAt (fun y => 3 * x ^ 2 - 3 * y) (-3) y ∧ 6 * x * (6 * y) - (-3) ^ 2 = 36 * x * y - 9 :=
  ⟨pol 0 0 3 0 (-3 * y) (fun x => by ring) (by ring), pol 0 0 3 0 (-3 * x) (fun x => by ring) (by ring),
    pol 0 0 0 (-3) (3 * x ^ 2) (fun x => by ring) (by ring), by ring⟩

/-- Korak 5: (0, 0) je sedlo.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#p2-korak5
besedilo: »V $T_1$: $D = -9 < 0$, torej je $T_1$ sedlo.« -/
theorem p2_korak5 : (36 : ℝ) * 0 * 0 - 9 = -9 ∧ (-9 : ℝ) < 0 ∧ Sedlo (fun p : ℝ × ℝ => p.1 ^ 3 + p.2 ^ 3 - 3 * p.1 * p.2) (0, 0) :=
  ⟨by norm_num, by norm_num, p2_sedlo⟩

/-- Korak 6: v (1, 1) je lokalni minimum −1.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#p2-korak6
besedilo: »V $T_2$: $D = 36 - 9 = 27 > 0$ in $f_{xx} = 6 > 0$, torej je v $T_2$ lokalni minimum z vrednostjo $f(1, 1) = 1 + 1 - 3 = -1$.« -/
theorem p2_korak6 : (36 : ℝ) * 1 * 1 - 9 = 27 ∧ (0 : ℝ) < 27 ∧ (6 : ℝ) * 1 = 6 ∧ (0 : ℝ) < 6 ∧
    IsLocalMin (fun p : ℝ × ℝ => p.1 ^ 3 + p.2 ^ 3 - 3 * p.1 * p.2) (1, 1) ∧ (1 : ℝ) ^ 3 + 1 ^ 3 - 3 * 1 * 1 = -1 :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num, p2_min, by norm_num⟩

/-- Korak 7: f(x, 0) = x³ → −∞.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#p2-korak7
besedilo: »Minimum ni globalen: $f(x, 0) = x^3$ gre za $x \to -\infty$ proti $-\infty$.« -/
theorem p2_korak7 : (∀ x : ℝ, x ^ 3 + 0 ^ 3 - 3 * x * 0 = x ^ 3) ∧ Tendsto (fun x : ℝ => x ^ 3) atBot atBot ∧
    ¬ ∀ p : ℝ × ℝ, (-1 : ℝ) ≤ p.1 ^ 3 + p.2 ^ 3 - 3 * p.1 * p.2 := by
  refine ⟨fun x => by ring, (Odd.strictMono_pow (by decide : Odd 3)).monotone.tendsto_atBot_atBot fun b => ?_, fun h => ?_⟩
  · refine ⟨min b (-1), ?_⟩
    have h1 : min b (-1) ≤ -1 := min_le_right _ _
    have h2 : min b (-1) ≤ b := min_le_left _ _
    nlinarith [sq_nonneg (min b (-1) + 1), mul_nonneg (show 0 ≤ -(min b (-1)) by linarith) (show 0 ≤ (min b (-1)) ^ 2 - 1 by nlinarith)]
  · have := h (-2, 0); norm_num at this

/-! ## Primer 3: škatla -/

/-- Korak 2: gradienta.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#p3-korak2
besedilo: »Gradienta: $\nabla S = (y + 2z,\ x + 2z,\ 2x + 2y)$, $\nabla g = (yz,\ xz,\ xy)$.« -/
theorem p3_korak2 (x y z V : ℝ) : (HasDerivAt (fun x => x * y + 2 * x * z + 2 * y * z) (y + 2 * z) x ∧
    HasDerivAt (fun y => x * y + 2 * x * z + 2 * y * z) (x + 2 * z) y ∧ HasDerivAt (fun z => x * y + 2 * x * z + 2 * y * z) (2 * x + 2 * y) z) ∧
    HasDerivAt (fun x => x * y * z - V) (y * z) x ∧ HasDerivAt (fun y => x * y * z - V) (x * z) y ∧ HasDerivAt (fun z => x * y * z - V) (x * y) z :=
  ⟨⟨pol 0 0 0 (y + 2 * z) (2 * y * z) (fun x => by ring) (by ring), pol 0 0 0 (x + 2 * z) (2 * x * z) (fun x => by ring) (by ring),
    pol 0 0 0 (2 * x + 2 * y) (x * y) (fun x => by ring) (by ring)⟩, pol 0 0 0 (y * z) (-V) (fun x => by ring) (by ring),
    pol 0 0 0 (x * z) (-V) (fun x => by ring) (by ring), pol 0 0 0 (x * y) (-V) (fun x => by ring) (by ring)⟩

/-- Korak 4: x = y.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#p3-korak4
besedilo: »Prvo enačbo pomnožimo z $x$, drugo z $y$: $xy + 2xz = \lambda xyz = xy + 2yz$, zato $2xz = 2yz$ in $x = y$.« -/
theorem p3_korak4 {x y z l : ℝ} (hz : 0 < z) (h1 : y + 2 * z = l * y * z) (h2 : x + 2 * z = l * x * z) :
    x * y + 2 * x * z = l * x * y * z ∧ l * x * y * z = x * y + 2 * y * z ∧ 2 * x * z = 2 * y * z ∧ x = y := by
  have a : x * y + 2 * x * z = l * x * y * z := by linear_combination x * h1
  have b : l * x * y * z = x * y + 2 * y * z := by linear_combination -y * h2
  have c : 2 * x * z = 2 * y * z := by linarith
  refine ⟨a, b, c, ?_⟩
  have := mul_right_cancel₀ hz.ne' c
  linarith

example := p3_korak4 (x := 4) (y := 4) (z := 2) (l := 1) two_pos (by norm_num) (by norm_num)

/-- Korak 5: y = 2z, torej x = y = 2z.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#p3-korak5
besedilo: »Drugo enačbo pomnožimo z $y$, tretjo z $z$: $xy + 2yz = \lambda xyz = 2xz + 2yz$, zato $xy = 2xz$ in $y = 2z$. Torej $x = y = 2z$.« -/
theorem p3_korak5 {x y z l : ℝ} (hx : 0 < x) (hz : 0 < z) (h1 : y + 2 * z = l * y * z) (h2 : x + 2 * z = l * x * z)
    (h3 : 2 * x + 2 * y = l * x * y) : x * y + 2 * y * z = l * x * y * z ∧ l * x * y * z = 2 * x * z + 2 * y * z ∧ x * y = 2 * x * z ∧
      x = y ∧ y = 2 * z := by
  have a : x * y + 2 * y * z = l * x * y * z := by linear_combination y * h2
  have b : l * x * y * z = 2 * x * z + 2 * y * z := by linear_combination -z * h3
  have c : x * y = 2 * x * z := by linarith
  refine ⟨a, b, c, (p3_korak4 hz h1 h2).2.2.2, mul_left_cancel₀ hx.ne' (by linarith)⟩

example := p3_korak5 (x := 4) (y := 4) (z := 2) (l := 1) four_pos two_pos (by norm_num) (by norm_num) (by norm_num)

/-- Korak 6: z = 2, x = y = 4.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#p3-korak6
besedilo: »Vstavimo v pogoj: $2z \cdot 2z \cdot z = 4z^3 = 32$, $z^3 = 8$, $z = 2\,\mathrm{dm}$, $x = y = 4\,\mathrm{dm}$.« -/
theorem p3_korak6 (z : ℝ) : 2 * z * (2 * z) * z = 4 * z ^ 3 ∧ (4 * z ^ 3 = 32 ↔ z ^ 3 = 8) ∧ (z ^ 3 = 8 ↔ z = 2) ∧ (2 : ℝ) * 2 = 4 := by
  refine ⟨by ring, ⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => ?_, by rintro rfl; norm_num⟩, by norm_num⟩
  exact (Odd.strictMono_pow (by decide : Odd 3)).injective (by rw [h]; norm_num)

/-- Korak 7: površina 48.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#p3-korak7
besedilo: »Površina: $S = 4 \cdot 4 + 2 \cdot 4 \cdot 2 + 2 \cdot 4 \cdot 2 = 16 + 16 + 16 = 48\,\mathrm{dm^2}$.« -/
theorem p3_korak7 : (4 : ℝ) * 4 + 2 * 4 * 2 + 2 * 4 * 2 = 16 + 16 + 16 ∧ (16 : ℝ) + 16 + 16 = 48 := by norm_num

/-- Vsota treh pozitivnih števil s produktom 16³ je vsaj 48.
pomozno -/
theorem agm {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (h : a * b * c = 16 ^ 3) : 48 ≤ a + b + c := by
  have h1 : 27 * (a * b * c) ≤ (a + b + c) ^ 3 := by
    nlinarith [mul_nonneg ha.le (sq_nonneg (b - c)), mul_nonneg hb.le (sq_nonneg (a - c)), mul_nonneg hc.le (sq_nonneg (a - b)),
      mul_nonneg (add_pos (add_pos ha hb) hc).le (add_nonneg (add_nonneg (sq_nonneg (a - b)) (sq_nonneg (b - c))) (sq_nonneg (a - c)))]
  refine le_of_pow_le_pow_left₀ three_ne_zero (by positivity) ?_
  rw [h] at h1; linarith

/-- Korak 9: multiplikator λ = 1.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#p3-korak9
besedilo: »Multiplikator iz prve enačbe: $4 + 2 \cdot 2 = \lambda \cdot 4 \cdot 2$, torej $\lambda = 1\,\mathrm{dm^{-1}}$.« -/
theorem p3_korak9 (l : ℝ) : 4 + 2 * 2 = l * 4 * 2 ↔ l = 1 := by constructor <;> intro h <;> linarith

/-- Korak 12 (odgovor): mere 4 × 4 × 2, najmanjša površina 48, λ = 1.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#p3-odgovor
besedilo: »Odgovor: škatla naj ima dno $4\,\mathrm{dm} \times 4\,\mathrm{dm}$ in višino $2\,\mathrm{dm}$; porabimo $48\,\mathrm{dm^2}$ materiala. Multiplikator je $\lambda = 1\,\mathrm{dm^{-1}}$« -/
theorem p3_odgovor : (4 : ℝ) * 4 * 2 = 32 ∧ (4 : ℝ) * 4 + 2 * 4 * 2 + 2 * 4 * 2 = 48 ∧
    (∀ x y z : ℝ, 0 < x → 0 < y → 0 < z → x * y * z = 32 → 48 ≤ x * y + 2 * x * z + 2 * y * z) ∧
    ∀ x y z l : ℝ, 0 < x → 0 < y → 0 < z → (y + 2 * z = l * y * z ∧ x + 2 * z = l * x * z ∧ 2 * x + 2 * y = l * x * y ∧ x * y * z = 32 ↔
      x = 4 ∧ y = 4 ∧ z = 2 ∧ l = 1) := by
  refine ⟨by norm_num, by norm_num, fun x y z hx hy hz h => ?_, fun x y z l hx hy hz => ⟨?_, ?_⟩⟩
  · refine agm (a := x * y) (b := 2 * x * z) (c := 2 * y * z) (by positivity) (by positivity) (by positivity) ?_
    calc x * y * (2 * x * z) * (2 * y * z) = 4 * (x * y * z) ^ 2 := by ring
      _ = 16 ^ 3 := by rw [h]; norm_num
  · rintro ⟨h1, h2, h3, h4⟩
    obtain ⟨-, -, -, e1, e2⟩ := p3_korak5 hx hz h1 h2 h3
    have hz2 : z = 2 := by
      refine (p3_korak6 z).2.2.1.1 ?_
      rw [e1, e2] at h4; linear_combination h4 / 4
    subst hz2
    have hy4 : y = 4 := by linarith
    subst hy4
    exact ⟨e1, rfl, rfl, by linarith⟩
  · rintro ⟨rfl, rfl, rfl, rfl⟩; norm_num

example := p3_odgovor.2.2.1 4 4 2 four_pos four_pos two_pos (by norm_num)
example := p3_odgovor.2.2.2 4 4 2 1 four_pos four_pos two_pos

/-- Pomožno: najmanjša površina odprte škatle s prostornino 4z³ je 12z².
pomozno -/
theorem skatla {a b c z : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hz : 0 < z) (h : a * b * c = 4 * z ^ 3) :
    12 * z ^ 2 ≤ a * b + 2 * a * c + 2 * b * c := by
  have h1 : (a * b) * (2 * a * c) * (2 * b * c) = (4 * z ^ 2) ^ 3 := by
    have : (a * b) * (2 * a * c) * (2 * b * c) = 4 * (a * b * c) ^ 2 := by ring
    rw [this, h]; ring
  have key : ∀ p q r s : ℝ, 0 < p → 0 < q → 0 < r → 0 < s → p * q * r = s ^ 3 → 3 * s ≤ p + q + r := by
    intro p q r s hp hq hr hs e
    have : (3 * s) ^ 3 ≤ (p + q + r) ^ 3 := by
      nlinarith [mul_nonneg hp.le (sq_nonneg (q - r)), mul_nonneg hq.le (sq_nonneg (p - r)), mul_nonneg hr.le (sq_nonneg (p - q)),
        mul_nonneg hp.le (sq_nonneg (p - q)), mul_nonneg hp.le (sq_nonneg (p - r)), mul_nonneg hq.le (sq_nonneg (p - q)),
        mul_nonneg hq.le (sq_nonneg (q - r)), mul_nonneg hr.le (sq_nonneg (p - r)), mul_nonneg hr.le (sq_nonneg (q - r))]
    exact le_of_pow_le_pow_left₀ (by norm_num) (by positivity) this
  have := key _ _ _ (4 * z ^ 2) (mul_pos ha hb) (by positivity) (by positivity) (by positivity) h1
  linarith

/-- Korak 10: S_min(V) = 12(V/4)^(2/3), dS_min/dV = 2/z pri V = 4z³, pri z = 2 je to 1; 12z² je res najmanjša površina pri prostornini 4z³.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#p3-korak10
besedilo: »Preverimo pomen: za poljuben $V$ je $x = y = 2z$ in $4z^3 = V$, torej $S_{\min} = 12z^2 = 12\left(\frac{V}{4}\right)^{2/3}$ in $\frac{dS_{\min}}{dV} = \frac{2}{z}$, kar je pri $z = 2\,\mathrm{dm}$ ravno $1\,\mathrm{dm^{-1}} = \lambda$.« -/
theorem p3_korak10 {z : ℝ} (hz : 0 < z) : 2 * z * (2 * z) + 2 * (2 * z) * z + 2 * (2 * z) * z = 12 * z ^ 2 ∧
    12 * z ^ 2 = 12 * (4 * z ^ 3 / 4) ^ (2 / 3 : ℝ) ∧
    HasDerivAt (fun V : ℝ => 12 * (V / 4) ^ (2 / 3 : ℝ)) (2 / z) (4 * z ^ 3) ∧ (2 : ℝ) / 2 = 1 ∧
    ∀ a b c : ℝ, 0 < a → 0 < b → 0 < c → a * b * c = 4 * z ^ 3 → 12 * z ^ 2 ≤ a * b + 2 * a * c + 2 * b * c := by
  have e0 : 4 * z ^ 3 / 4 = z ^ 3 := by ring
  have e1 : (z ^ 3 : ℝ) ^ (2 / 3 : ℝ) = z ^ 2 := by
    rw [← rpow_natCast, ← rpow_mul hz.le, ← rpow_natCast]; norm_num
  have e2 : (z ^ 3 : ℝ) ^ (2 / 3 - 1 : ℝ) = z⁻¹ := by
    rw [← rpow_natCast, ← rpow_mul hz.le, ← rpow_neg_one]; norm_num
  refine ⟨by ring, by rw [e0, e1], ?_, by norm_num, fun a b c ha hb hc h => skatla ha hb hc hz h⟩
  have h := (((hasDerivAt_id' (4 * z ^ 3)).div_const 4).rpow_const (p := 2 / 3) (Or.inl (by positivity))).const_mul 12
  refine h.congr_deriv ?_
  rw [e0, e2]; field_simp; norm_num

example := p3_korak10 two_pos
example := (p3_korak10 two_pos).2.2.2.2 4 4 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Korak 11: 12·8,25^(2/3) ≈ 48,995.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#p3-korak11
besedilo: »Ocena: $\Delta S \approx \lambda\, \Delta V = 1\,\mathrm{dm^{-1}} \cdot 1\,\mathrm{dm^3} = 1\,\mathrm{dm^2}$. Natančno: $12 \cdot 8{,}25^{2/3} \approx 48{,}995\,\mathrm{dm^2}$, torej $\Delta S = 0{,}995\,\mathrm{dm^2}$.« -/
theorem p3_korak11 : (1 : ℝ) * 1 = 1 ∧ (33 : ℝ) / 4 = 8.25 ∧ |12 * (8.25 : ℝ) ^ (2 / 3 : ℝ) - 48.995| < 0.0005 ∧
    |12 * (8.25 : ℝ) ^ (2 / 3 : ℝ) - 48 - 0.995| < 0.0005 := by
  have h0 : 0 < (8.25 : ℝ) ^ (2 / 3 : ℝ) := by positivity
  have e : ((8.25 : ℝ) ^ (2 / 3 : ℝ)) ^ 3 = 8.25 ^ 2 := by
    rw [← rpow_natCast, ← rpow_mul (by norm_num), ← rpow_natCast]; norm_num
  have l : 48.9945 / 12 < (8.25 : ℝ) ^ (2 / 3 : ℝ) := lt_of_pow_lt_pow_left₀ 3 h0.le (by rw [e]; norm_num)
  have u : (8.25 : ℝ) ^ (2 / 3 : ℝ) < 48.9955 / 12 := lt_of_pow_lt_pow_left₀ 3 (by norm_num) (by rw [e]; norm_num)
  exact ⟨by norm_num, by norm_num, meja (by linarith) (by linarith), meja (by linarith) (by linarith)⟩

/-! ## Primer 4: izenačevalnik -/

/-- Korak 1.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#p4-korak1
besedilo: »Parcialna odvoda: $N_x = 4x + 2y - 4$, $N_y = 2x + 2y - 6$.« -/
theorem p4_korak1 (x y : ℝ) : HasDerivAt (fun x => 2 * x ^ 2 + 2 * x * y + y ^ 2 - 4 * x - 6 * y + 20) (4 * x + 2 * y - 4) x ∧
    HasDerivAt (fun y => 2 * x ^ 2 + 2 * x * y + y ^ 2 - 4 * x - 6 * y + 20) (2 * x + 2 * y - 6) y :=
  ⟨pol 0 0 2 (2 * y - 4) (y ^ 2 - 6 * y + 20) (fun x => by ring) (by ring), pol 0 0 1 (2 * x - 6) (2 * x ^ 2 - 4 * x + 20) (fun x => by ring) (by ring)⟩

/-- Korak 2: x = −1, y = 4.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#p4-korak2
besedilo: »Enačbi $N_x = 0$ in $N_y = 0$ odštejemo, da se $y$ izloči: $2x + 2 = 0$, torej $x = -1$ in iz $N_y = 0$ še $y = 4$.« -/
theorem p4_korak2 (x y : ℝ) : (4 * x + 2 * y - 4) - (2 * x + 2 * y - 6) = 2 * x + 2 ∧
    (4 * x + 2 * y - 4 = 0 ∧ 2 * x + 2 * y - 6 = 0 ↔ x = -1 ∧ y = 4) :=
  ⟨by ring, by constructor <;> rintro ⟨h, h'⟩ <;> constructor <;> linarith⟩

/-- Korak 3: drugi odvodi.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#p4-korak3
besedilo: »Drugi odvodi: $N_{xx} = 4$, $N_{yy} = 2$, $N_{xy} = 2$.« -/
theorem p4_korak3 (x y : ℝ) : HasDerivAt (fun x => 4 * x + 2 * y - 4) 4 x ∧ HasDerivAt (fun y => 2 * x + 2 * y - 6) 2 y ∧
    HasDerivAt (fun y => 4 * x + 2 * y - 4) 2 y :=
  ⟨pol 0 0 0 4 (2 * y - 4) (fun x => by ring) (by ring), pol 0 0 0 2 (2 * x - 6) (fun x => by ring) (by ring),
    pol 0 0 0 2 (4 * x - 4) (fun x => by ring) (by ring)⟩

/-- Pomožno: N = (x + 1)² + (x + y − 3)² + 10.
pomozno -/
theorem izenacevalnik (x y : ℝ) : 10 ≤ 2 * x ^ 2 + 2 * x * y + y ^ 2 - 4 * x - 6 * y + 20 ∧
    (2 * x ^ 2 + 2 * x * y + y ^ 2 - 4 * x - 6 * y + 20 = 10 ↔ x = -1 ∧ y = 4) := by
  have e : 2 * x ^ 2 + 2 * x * y + y ^ 2 - 4 * x - 6 * y + 20 = (x + 1) ^ 2 + (x + y - 3) ^ 2 + 10 := by ring
  rw [e]
  refine ⟨by nlinarith [sq_nonneg (x + 1), sq_nonneg (x + y - 3)], fun h => ?_, by rintro ⟨rfl, rfl⟩; norm_num⟩
  have h1 : x + 1 = 0 := by nlinarith [sq_nonneg (x + 1), sq_nonneg (x + y - 3)]
  have h2 : x + y - 3 = 0 := by nlinarith [sq_nonneg (x + 1), sq_nonneg (x + y - 3)]
  constructor <;> linarith

/-- Korak 4: D = 4, minimum 10 v (−1, 4), ki je edini globalni minimum.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#p4-korak4
besedilo: »$D = 4 \cdot 2 - 2^2 = 4 > 0$ in $N_{xx} = 4 > 0$, zato je v $(-1, 4)$ minimum. Vrednost je $N(-1, 4) = 2 - 8 + 16 + 4 - 24 + 20 = 10$« -/
theorem p4_korak4 : (4 : ℝ) * 2 - 2 ^ 2 = 4 ∧ (0 : ℝ) < 4 ∧
    IsLocalMin (fun p : ℝ × ℝ => 2 * p.1 ^ 2 + 2 * p.1 * p.2 + p.2 ^ 2 - 4 * p.1 - 6 * p.2 + 20) (-1, 4) ∧
    (2 : ℝ) * (-1) ^ 2 + 2 * (-1) * 4 + 4 ^ 2 - 4 * (-1) - 6 * 4 + 20 = 2 - 8 + 16 + 4 - 24 + 20 ∧ (2 : ℝ) - 8 + 16 + 4 - 24 + 20 = 10 ∧
    ∀ x y : ℝ, 10 ≤ 2 * x ^ 2 + 2 * x * y + y ^ 2 - 4 * x - 6 * y + 20 ∧
      (2 * x ^ 2 + 2 * x * y + y ^ 2 - 4 * x - 6 * y + 20 = 10 ↔ x = -1 ∧ y = 4) := by
  refine ⟨by norm_num, by norm_num, Eventually.of_forall fun p => ?_, by norm_num, by norm_num, izenacevalnik⟩
  norm_num; nlinarith [sq_nonneg (p.1 + 1), sq_nonneg (p.1 + p.2 - 3)]

/-! ## Pogoste napake in povzetek -/

/-- x² − y² ima v (0, 0) ničelni gradient, a je sedlo.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#napaka-stacionarna
besedilo: »Pri $f = x^2 - y^2$ je $(0, 0)$ stacionarna, a je sedlo« -/
theorem napaka_stacionarna : HasDerivAt (fun x : ℝ => x ^ 2 - 0 ^ 2) 0 0 ∧ HasDerivAt (fun y : ℝ => 0 ^ 2 - y ^ 2) 0 0 ∧
    Sedlo (fun p => p.1 ^ 2 - p.2 ^ 2) (0, 0) := ⟨sedlo_primer.2.2.2.1, sedlo_primer.2.2.2.2, sedlo_primer.1⟩

/-- D = f_xx f_yy − f_xy².
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#napaka-determinanta
besedilo: »Pravilno je $D = f_{xx} f_{yy} - f_{xy}^2$« -/
theorem napaka_determinanta (a b c : ℝ) : (!![a, b; b, c] : Matrix (Fin 2) (Fin 2) ℝ).det = a * c - b ^ 2 := by
  simp [Matrix.det_fin_two]; ring

/-- x⁴ + y⁴ ima v izhodišču minimum, x⁴ − y⁴ sedlo, −x⁴ − y⁴ maksimum.
pomozno -/
theorem cetrte : IsLocalMin (fun p : ℝ × ℝ => p.1 ^ 4 + p.2 ^ 4) (0, 0) ∧ Sedlo (fun p : ℝ × ℝ => p.1 ^ 4 - p.2 ^ 4) (0, 0) ∧
    IsLocalMax (fun p : ℝ × ℝ => -p.1 ^ 4 - p.2 ^ 4) (0, 0) := by
  refine ⟨Eventually.of_forall fun p => ?_, ⟨pot (fun t => (0, t)) (by fun_prop) rfl ?_, pot (fun t => (t, 0)) (by fun_prop) rfl ?_⟩,
    Eventually.of_forall fun p => ?_⟩
  · have : 0 ≤ p.1 ^ 4 + p.2 ^ 4 := by positivity
    norm_num; linarith
  · intro t h _; have := pow_pos h 4; norm_num; linarith
  · intro t h _; have := pow_pos h 4; norm_num; linarith
  · have : 0 ≤ p.1 ^ 4 + p.2 ^ 4 := by positivity
    norm_num; linarith

/-- Drugi odvodi x⁴ ± y⁴ v izhodišču so 0, zato je D = 0.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#napaka-nic
besedilo: »Test tedaj ne odloči: $f = x^4 + y^4$ ima v izhodišču minimum, $f = x^4 - y^4$ sedlo, obe pa imata $D = 0$.« -/
theorem napaka_nic : IsLocalMin (fun p : ℝ × ℝ => p.1 ^ 4 + p.2 ^ 4) (0, 0) ∧ Sedlo (fun p : ℝ × ℝ => p.1 ^ 4 - p.2 ^ 4) (0, 0) ∧
    (∀ x y : ℝ, HasDerivAt (fun x => x ^ 4 + y ^ 4) (4 * x ^ 3) x ∧ HasDerivAt (fun x => 4 * x ^ 3) (12 * x ^ 2) x ∧
      HasDerivAt (fun y => x ^ 4 - y ^ 4) (-4 * y ^ 3) y ∧ HasDerivAt (fun y => -4 * y ^ 3) (-12 * y ^ 2) y ∧
      HasDerivAt (fun _ : ℝ => 4 * x ^ 3) 0 y) ∧
    (12 : ℝ) * 0 ^ 2 * (12 * 0 ^ 2) - 0 ^ 2 = 0 ∧ (12 : ℝ) * 0 ^ 2 * (-12 * 0 ^ 2) - 0 ^ 2 = 0 :=
  ⟨cetrte.1, cetrte.2.1, fun x y => ⟨pol 1 0 0 0 (y ^ 4) (fun x => by ring) (by ring), pol 0 4 0 0 0 (fun x => by ring) (by ring),
    pol (-1) 0 0 0 (x ^ 4) (fun x => by ring) (by ring), pol 0 (-4) 0 0 0 (fun x => by ring) (by ring), hasDerivAt_const _ _⟩, by norm_num, by norm_num⟩

/-- x(x³ − 1) = 0 ima tudi rešitev x = 0.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#napaka-deljenje
besedilo: »Pri $x(x^3 - 1) = 0$ študent deli z $x$ in izgubi $x = 0$« -/
theorem napaka_deljenje (x : ℝ) : (x * (x ^ 3 - 1) = 0 ↔ x = 0 ∨ x = 1) ∧ (0 : ℝ) ^ 3 - 1 ≠ 0 := ⟨kub_nicle x, by norm_num⟩

/-- Pomožno: funkcija x³ + y³ − 3xy navzgor ni omejena.
pomozno -/
theorem brez_maksimuma : ∀ M : ℝ, ∃ p : ℝ × ℝ, M < p.1 ^ 3 + p.2 ^ 3 - 3 * p.1 * p.2 := fun M =>
  ⟨(|M| + 1, 0), by nlinarith [le_abs_self M, abs_nonneg M, sq_nonneg |M|, pow_nonneg (abs_nonneg M) 3]⟩

/-- V primeru 2 f zavzame poljubno majhne (in poljubno velike) vrednosti.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#napaka-globalni
besedilo: »V Primeru 2 je lokalni minimum $-1$, funkcija pa zavzame poljubno majhne vrednosti« -/
theorem napaka_globalni : IsLocalMin (fun p : ℝ × ℝ => p.1 ^ 3 + p.2 ^ 3 - 3 * p.1 * p.2) (1, 1) ∧ (1 : ℝ) ^ 3 + 1 ^ 3 - 3 * 1 * 1 = -1 ∧
    (∀ M : ℝ, ∃ p : ℝ × ℝ, p.1 ^ 3 + p.2 ^ 3 - 3 * p.1 * p.2 < M) ∧
    ∀ M : ℝ, ∃ p : ℝ × ℝ, M < p.1 ^ 3 + p.2 ^ 3 - 3 * p.1 * p.2 := by
  refine ⟨p2_min, by norm_num, fun M => ?_, brez_maksimuma⟩
  obtain ⟨x, hx⟩ := (p2_korak7.2.1.eventually (eventually_lt_atBot M)).exists
  exact ⟨(x, 0), by simpa using hx⟩

/-- Ekstrem je v stacionarni točki, obratno ne velja.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#povzetek-stacionarna
besedilo: »Stacionarna točka: $\nabla f = 0$. Če v notranji točki z ekstremom obstajata oba parcialna odvoda, je ta točka stacionarna; obratno ne velja (sedlo).« -/
theorem povzetek_stacionarna : (∀ (f : ℝ × ℝ → ℝ) (x₀ y₀ a b : ℝ), IsLocalExtr f (x₀, y₀) → HasDerivAt (fun x => f (x, y₀)) a x₀ →
      HasDerivAt (fun y => f (x₀, y)) b y₀ → a = 0 ∧ b = 0) ∧
    ∃ f : ℝ × ℝ → ℝ, HasDerivAt (fun x => f (x, 0)) 0 0 ∧ HasDerivAt (fun y => f (0, y)) 0 0 ∧ Sedlo f (0, 0) ∧ ¬ IsLocalExtr f (0, 0) :=
  ⟨fun _ _ _ _ _ => potreben, fun p => p.1 ^ 2 - p.2 ^ 2, sedlo_primer.2.2.2.1, sedlo_primer.2.2.2.2, sedlo_primer.1, sedlo_ni sedlo_primer.1⟩

example := povzetek_stacionarna.1 (fun _ => 0) 0 0 0 0 (Or.inl (Eventually.of_forall fun _ => le_rfl)) (hasDerivAt_const _ _) (hasDerivAt_const _ _)

/-! ## Naloga 1 -/

/-- Korak 2: notranjost.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#n1-korak2
besedilo: »Notranjost: $f_x = 2x - 1 = 0$, $f_y = 4y = 0$ da $T_1\left(\frac{1}{2}, 0\right)$, ki leži v $D$; $f(T_1) = \frac{1}{4} - \frac{1}{2} = -\frac{1}{4}$.« -/
theorem n1_korak2 (x y : ℝ) : HasDerivAt (fun x => x ^ 2 + 2 * y ^ 2 - x) (2 * x - 1) x ∧ HasDerivAt (fun y => x ^ 2 + 2 * y ^ 2 - x) (4 * y) y ∧
    (2 * x - 1 = 0 ∧ 4 * y = 0 ↔ x = 1 / 2 ∧ y = 0) ∧ (1 / 2 : ℝ) ^ 2 + 0 ^ 2 ≤ 4 ∧ (1 / 2 : ℝ) ^ 2 + 2 * 0 ^ 2 - 1 / 2 = 1 / 4 - 1 / 2 ∧
    (1 / 4 : ℝ) - 1 / 2 = -(1 / 4) := by
  refine ⟨pol 0 0 1 (-1) (2 * y ^ 2) (fun x => by ring) (by ring), pol 0 0 2 0 (x ^ 2 - x) (fun x => by ring) (by ring), ?_, by norm_num, by norm_num, by norm_num⟩
  constructor <;> rintro ⟨h, h'⟩ <;> constructor <;> linarith

/-- Korak 3: Lagrangeove enačbe na robu.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#n1-korak3
besedilo: »Rob $g = x^2 + y^2 - 4 = 0$, kjer je $\nabla g = (2x, 2y) \neq 0$: Lagrangeove enačbe $2x - 1 = 2\lambda x$, $4y = 2\lambda y$, $x^2 + y^2 = 4$.« -/
theorem n1_korak3 (x y l : ℝ) : HasDerivAt (fun x => x ^ 2 + y ^ 2 - 4) (2 * x) x ∧ HasDerivAt (fun y => x ^ 2 + y ^ 2 - 4) (2 * y) y ∧
    (x ^ 2 + y ^ 2 = 4 → (2 * x, 2 * y) ≠ ((0, 0) : ℝ × ℝ)) ∧
    (2 * x - 1 = l * (2 * x) ∧ 4 * y = l * (2 * y) ∧ x ^ 2 + y ^ 2 - 4 = 0 ↔ 2 * x - 1 = 2 * l * x ∧ 4 * y = 2 * l * y ∧ x ^ 2 + y ^ 2 = 4) := by
  refine ⟨pol 0 0 1 0 (y ^ 2 - 4) (fun x => by ring) (by ring), pol 0 0 1 0 (x ^ 2 - 4) (fun x => by ring) (by ring), fun h h2 => ?_, ?_⟩
  · obtain ⟨a, b⟩ := Prod.mk.inj h2
    have a' : x = 0 := by linarith
    have b' : y = 0 := by linarith
    rw [a', b'] at h; norm_num at h
  · constructor <;> rintro ⟨a, b, c⟩ <;> refine ⟨by linarith, by linarith, by linarith⟩

example := (n1_korak3 2 0 0).2.2.1 (by norm_num)

/-- Korak 4.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#n1-korak4
besedilo: »Iz druge enačbe $y(4 - 2\lambda) = 0$, torej $y = 0$ ali $\lambda = 2$.« -/
theorem n1_korak4 (y l : ℝ) : (4 * y = 2 * l * y ↔ y * (4 - 2 * l) = 0) ∧ (y * (4 - 2 * l) = 0 ↔ y = 0 ∨ l = 2) := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ?_⟩
  rw [mul_eq_zero]
  exact or_congr Iff.rfl ⟨fun h => by linarith, fun h => by linarith⟩

/-- Korak 5: y = 0.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#n1-korak5
besedilo: »Pri $y = 0$ je $x = \pm 2$: $f(2, 0) = 4 - 2 = 2$ in $f(-2, 0) = 4 + 2 = 6$.« -/
theorem n1_korak5 (x : ℝ) : (x ^ 2 + 0 ^ 2 = 4 ↔ x = 2 ∨ x = -2) ∧ (2 : ℝ) ^ 2 + 2 * 0 ^ 2 - 2 = 4 - 2 ∧ (4 : ℝ) - 2 = 2 ∧
    (-2 : ℝ) ^ 2 + 2 * 0 ^ 2 - (-2) = 4 + 2 ∧ (4 : ℝ) + 2 = 6 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num, by norm_num⟩
  rw [show x ^ 2 + 0 ^ 2 = 4 ↔ x ^ 2 = 2 ^ 2 by constructor <;> intro h <;> linarith, sq_eq_sq_iff_eq_or_eq_neg]

/-- Korak 6: λ = 2.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#n1-korak6
besedilo: »Pri $\lambda = 2$: $2x - 1 = 4x$, $x = -\frac{1}{2}$, $y^2 = 4 - \frac{1}{4} = \frac{15}{4}$, $y = \pm\frac{\sqrt{15}}{2}$; $f = \frac{1}{4} + 2 \cdot \frac{15}{4} + \frac{1}{2} = \frac{33}{4}$.« -/
theorem n1_korak6 (x y : ℝ) : (2 * x - 1 = 4 * x ↔ x = -(1 / 2)) ∧ ((-(1 / 2) : ℝ) ^ 2 + y ^ 2 = 4 ↔ y ^ 2 = 4 - 1 / 4) ∧ (4 : ℝ) - 1 / 4 = 15 / 4 ∧
    (y ^ 2 = 15 / 4 ↔ y = √15 / 2 ∨ y = -(√15 / 2)) ∧ (1 / 4 : ℝ) + 2 * (15 / 4) + 1 / 2 = 33 / 4 ∧
    (y ^ 2 = 15 / 4 → (-(1 / 2) : ℝ) ^ 2 + 2 * y ^ 2 - -(1 / 2) = 1 / 4 + 2 * (15 / 4) + 1 / 2) := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, ?_, by norm_num, fun h => by rw [h]; norm_num⟩
  have : (15 / 4 : ℝ) = (√15 / 2) ^ 2 := by rw [div_pow, sq_sqrt (by norm_num)]; norm_num
  rw [this, sq_eq_sq_iff_eq_or_eq_neg]

example := (n1_korak6 0 (√15 / 2)).2.2.2.2.2 (by rw [div_pow, sq_sqrt (by norm_num)]; norm_num)

/-- Odgovor: najmanjša vrednost −1/4 in največja 33/4 na krogu, z vsemi točkami, kjer sta doseženi.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#n1-odgovor
besedilo: »Odgovor: najmanjša vrednost je $-\frac{1}{4}$ v $\left(\frac{1}{2}, 0\right)$, največja $\frac{33}{4} = 8{,}25$ v točkah $\left(-\frac{1}{2}, \pm\frac{\sqrt{15}}{2}\right)$.« -/
theorem n1_odgovor (x y : ℝ) (h : x ^ 2 + y ^ 2 ≤ 4) : -(1 / 4) ≤ x ^ 2 + 2 * y ^ 2 - x ∧ (x ^ 2 + 2 * y ^ 2 - x = -(1 / 4) ↔ x = 1 / 2 ∧ y = 0) ∧
    x ^ 2 + 2 * y ^ 2 - x ≤ 33 / 4 ∧ (x ^ 2 + 2 * y ^ 2 - x = 33 / 4 ↔ x = -(1 / 2) ∧ (y = √15 / 2 ∨ y = -(√15 / 2))) ∧ (33 / 4 : ℝ) = 8.25 := by
  refine ⟨by nlinarith [sq_nonneg (x - 1 / 2), sq_nonneg y], ⟨fun e => ?_, by rintro ⟨rfl, rfl⟩; norm_num⟩,
    by nlinarith [sq_nonneg (x + 1 / 2)], ⟨fun e => ?_, ?_⟩, by norm_num⟩
  · have h1 : (x - 1 / 2) ^ 2 = 0 := by nlinarith [sq_nonneg (x - 1 / 2), sq_nonneg y]
    have h2 : y ^ 2 = 0 := by nlinarith [sq_nonneg (x - 1 / 2), sq_nonneg y]
    exact ⟨by linarith [pow_eq_zero_iff two_ne_zero |>.1 h1], pow_eq_zero_iff two_ne_zero |>.1 h2⟩
  · have h1 : (x + 1 / 2) ^ 2 = 0 := by nlinarith [sq_nonneg (x + 1 / 2)]
    have hx : x = -(1 / 2) := by linarith [pow_eq_zero_iff two_ne_zero |>.1 h1]
    refine ⟨hx, (n1_korak6 x y).2.2.2.1.1 ?_⟩
    rw [hx] at e; linarith
  · rintro ⟨rfl, hy⟩
    have := (n1_korak6 0 y).2.2.2.1.2 hy
    rw [this]; norm_num

example := n1_odgovor 0 0 (by norm_num)

/-! ## Naloga 2 -/

/-- Korak 3: stacionarne točke x ∈ {0, 1, −1}.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#n2-korak3
besedilo: »Odvoda: $f_x = 4x^3 - 4y$, $f_y = 4y^3 - 4x$. Iz $f_x = 0$ je $y = x^3$, vstavimo: $x^9 - x = x(x^8 - 1) = 0$, torej $x \in \{0, 1, -1\}$.« -/
theorem n2_korak3 (x y : ℝ) : HasDerivAt (fun x => x ^ 4 + y ^ 4 - 4 * x * y) (4 * x ^ 3 - 4 * y) x ∧
    HasDerivAt (fun y => x ^ 4 + y ^ 4 - 4 * x * y) (4 * y ^ 3 - 4 * x) y ∧ (4 * x ^ 3 - 4 * y = 0 ↔ y = x ^ 3) ∧
    (4 * (x ^ 3) ^ 3 - 4 * x = 0 ↔ x ^ 9 - x = 0) ∧ x ^ 9 - x = x * (x ^ 8 - 1) ∧ (x * (x ^ 8 - 1) = 0 ↔ x ∈ ({0, 1, -1} : Set ℝ)) := by
  refine ⟨pol 1 0 0 (-4 * y) (y ^ 4) (fun x => by ring) (by ring), pol 1 0 0 (-4 * x) (x ^ 4) (fun x => by ring) (by ring),
    ⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linear_combination h / 4, fun h => by linear_combination 4 * h⟩, by ring, ?_⟩
  have e : x ^ 8 - 1 = (x - 1) * (x + 1) * ((x ^ 2 + 1) * (x ^ 4 + 1)) := by ring
  have h : (x ^ 2 + 1) * (x ^ 4 + 1) ≠ 0 := by positivity
  rw [e, mul_eq_zero, mul_eq_zero, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]
  simp [h]

/-- Korak 5: drugi odvodi.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#n2-korak5
besedilo: »$f_{xx} = 12x^2$, $f_{yy} = 12y^2$, $f_{xy} = -4$, $D = 144x^2y^2 - 16$.« -/
theorem n2_korak5 (x y : ℝ) : HasDerivAt (fun x => 4 * x ^ 3 - 4 * y) (12 * x ^ 2) x ∧ HasDerivAt (fun y => 4 * y ^ 3 - 4 * x) (12 * y ^ 2) y ∧
    HasDerivAt (fun y => 4 * x ^ 3 - 4 * y) (-4) y ∧ 12 * x ^ 2 * (12 * y ^ 2) - (-4) ^ 2 = 144 * x ^ 2 * y ^ 2 - 16 :=
  ⟨pol 0 4 0 0 (-4 * y) (fun x => by ring) (by ring), pol 0 4 0 0 (-4 * x) (fun x => by ring) (by ring),
    pol 0 0 0 (-4) (4 * x ^ 3) (fun x => by ring) (by ring), by ring⟩

/-- Korak 7: globalna spodnja meja −2.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#n2-korak7
besedilo: »Globalnost: ker je $4xy \le 2(x^2 + y^2)$, je $f \ge x^4 - 2x^2 + y^4 - 2y^2 = (x^2 - 1)^2 + (y^2 - 1)^2 - 2 \ge -2$.« -/
theorem n2_korak7 (x y : ℝ) : 4 * x * y ≤ 2 * (x ^ 2 + y ^ 2) ∧ x ^ 4 + y ^ 4 - 4 * x * y ≥ x ^ 4 - 2 * x ^ 2 + y ^ 4 - 2 * y ^ 2 ∧
    x ^ 4 - 2 * x ^ 2 + y ^ 4 - 2 * y ^ 2 = (x ^ 2 - 1) ^ 2 + (y ^ 2 - 1) ^ 2 - 2 ∧ (x ^ 2 - 1) ^ 2 + (y ^ 2 - 1) ^ 2 - 2 ≥ -2 := by
  refine ⟨by nlinarith [sq_nonneg (x - y)], by nlinarith [sq_nonneg (x - y)], by ring, ?_⟩
  linarith [sq_nonneg (x ^ 2 - 1), sq_nonneg (y ^ 2 - 1)]

/-- Globalna minimuma in sedlo f = x⁴ + y⁴ − 4xy.
pomozno -/
theorem n2_narava : Sedlo (fun p : ℝ × ℝ => p.1 ^ 4 + p.2 ^ 4 - 4 * p.1 * p.2) (0, 0) ∧
    (∀ p : ℝ × ℝ, -2 ≤ p.1 ^ 4 + p.2 ^ 4 - 4 * p.1 * p.2) ∧ (1 : ℝ) ^ 4 + 1 ^ 4 - 4 * 1 * 1 = -2 ∧ (-1 : ℝ) ^ 4 + (-1) ^ 4 - 4 * (-1) * (-1) = -2 := by
  refine ⟨⟨pot (fun t => (t, t)) (by fun_prop) rfl ?_, pot (fun t => (t, -t)) (by fun_prop) (by simp) ?_⟩, fun p => ?_, by norm_num, by norm_num⟩
  · intro t h h1
    have h2 : t ^ 4 + t ^ 4 - 4 * t * t = t ^ 2 * (2 * t ^ 2 - 4) := by ring
    have h3 := mul_neg_of_pos_of_neg (pow_pos h 2) (show 2 * t ^ 2 - 4 < 0 by nlinarith)
    norm_num; linarith
  · intro t h _
    have h2 : t ^ 4 + (-t) ^ 4 - 4 * t * -t = 2 * t ^ 4 + 4 * t ^ 2 := by ring
    have h3 : 0 < 2 * t ^ 4 + 4 * t ^ 2 := by positivity
    have : t ^ 4 + (-t) ^ 4 - 4 * t * -t > 0 := by linarith
    simpa using this
  · obtain ⟨-, a, b, c⟩ := n2_korak7 p.1 p.2; linarith

/-- Korak 6: narava treh točk.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#n2-korak6
besedilo: »V $(0, 0)$: $D = -16 < 0$, sedlo. V $(1, 1)$ in $(-1, -1)$: $D = 128 > 0$, $f_{xx} = 12 > 0$, lokalni minimum z vrednostjo $1 + 1 - 4 = -2$.« -/
theorem n2_korak6 : (144 : ℝ) * 0 ^ 2 * 0 ^ 2 - 16 = -16 ∧ Sedlo (fun p : ℝ × ℝ => p.1 ^ 4 + p.2 ^ 4 - 4 * p.1 * p.2) (0, 0) ∧
    (144 : ℝ) * 1 ^ 2 * 1 ^ 2 - 16 = 128 ∧ (144 : ℝ) * (-1) ^ 2 * (-1) ^ 2 - 16 = 128 ∧ (12 : ℝ) * 1 ^ 2 = 12 ∧ (12 : ℝ) * (-1) ^ 2 = 12 ∧
    IsLocalMin (fun p : ℝ × ℝ => p.1 ^ 4 + p.2 ^ 4 - 4 * p.1 * p.2) (1, 1) ∧
    IsLocalMin (fun p : ℝ × ℝ => p.1 ^ 4 + p.2 ^ 4 - 4 * p.1 * p.2) (-1, -1) ∧ (1 : ℝ) + 1 - 4 = -2 := by
  obtain ⟨a, b, c, d⟩ := n2_narava
  refine ⟨by norm_num, a, by norm_num, by norm_num, by norm_num, by norm_num, Eventually.of_forall fun p => ?_, Eventually.of_forall fun p => ?_, by norm_num⟩
  · have := b p; simp only [c]; exact this
  · have := b p; simp only [d]; exact this

/-! ## Uporaba in korak za korakom -/

/-- Pomožno: prvi in drugi odvodi vsote kvadratov odstopanj po k in n.
pomozno -/
theorem umeritvena_odvodi {m : ℕ} (x y : Fin m → ℝ) (k n : ℝ) :
    HasDerivAt (fun k => ∑ i, (y i - k * x i - n) ^ 2) (∑ i, -2 * x i * (y i - k * x i - n)) k ∧
    HasDerivAt (fun n => ∑ i, (y i - k * x i - n) ^ 2) (∑ i, -2 * (y i - k * x i - n)) n ∧
    HasDerivAt (fun k => ∑ i, -2 * x i * (y i - k * x i - n)) (2 * ∑ i, x i ^ 2) k ∧
    HasDerivAt (fun n => ∑ i, -2 * x i * (y i - k * x i - n)) (2 * ∑ i, x i) n ∧
    HasDerivAt (fun n => ∑ i, -2 * (y i - k * x i - n)) (2 * m) n := by
  have hk : ∀ i, HasDerivAt (fun k => y i - k * x i - n) (-x i) k := fun i => by
    simpa using (((hasDerivAt_id k).mul_const (x i)).const_sub (y i)).sub_const n
  have hn : ∀ i, HasDerivAt (fun n => y i - k * x i - n) (-1) n := fun i => by
    simpa using (hasDerivAt_id n).const_sub (y i - k * x i)
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · exact HasDerivAt.fun_sum fun i _ => ((hk i).fun_pow 2).congr_deriv (by norm_num; ring)
  · exact HasDerivAt.fun_sum fun i _ => ((hn i).fun_pow 2).congr_deriv (by norm_num)
  · rw [Finset.mul_sum]; exact HasDerivAt.fun_sum fun i _ => ((hk i).const_mul (-2 * x i)).congr_deriv (by ring)
  · rw [Finset.mul_sum]; exact HasDerivAt.fun_sum fun i _ => ((hn i).const_mul (-2 * x i)).congr_deriv (by ring)
  · have : (2 * m : ℝ) = ∑ _i : Fin m, (2 : ℝ) := by simp [mul_comm]
    rw [this]; exact HasDerivAt.fun_sum fun i _ => ((hn i).const_mul (-2)).congr_deriv (by norm_num)

/-- Umeritvena premica: Hessejeva matrika vsote kvadratov Σ(yᵢ − kxᵢ − n)² (drugi odvodi po k in n) je pozitivno definitna, če niso vsi xᵢ enaki.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#umeritvena-premica
besedilo: »Hessejeva matrika $2\begin{bmatrix} \sum x_i^2 & \sum x_i \\ \sum x_i & m \end{bmatrix}$ ($m$ meritev) je pozitivno definitna, če niso vsi $x_i$ enaki« -/
theorem umeritvena_premica {m : ℕ} (x : Fin m → ℝ) (hx : ∃ i j, x i ≠ x j) (h k : ℝ) (hk : (h, k) ≠ (0, 0)) :
    0 < 2 * ((∑ i, x i ^ 2) * h ^ 2 + 2 * (∑ i, x i) * h * k + m * k ^ 2) ∧
    ∀ (y : Fin m → ℝ) (k n : ℝ),
      HasDerivAt (fun k => ∑ i, (y i - k * x i - n) ^ 2) (∑ i, -2 * x i * (y i - k * x i - n)) k ∧
      HasDerivAt (fun n => ∑ i, (y i - k * x i - n) ^ 2) (∑ i, -2 * (y i - k * x i - n)) n ∧
      HasDerivAt (fun k => ∑ i, -2 * x i * (y i - k * x i - n)) (2 * ∑ i, x i ^ 2) k ∧
      HasDerivAt (fun n => ∑ i, -2 * x i * (y i - k * x i - n)) (2 * ∑ i, x i) n ∧
      HasDerivAt (fun n => ∑ i, -2 * (y i - k * x i - n)) (2 * m) n := by
  refine ⟨?_, umeritvena_odvodi x⟩
  have e : (∑ i, x i ^ 2) * h ^ 2 + 2 * (∑ i, x i) * h * k + m * k ^ 2 = ∑ i, (x i * h + k) ^ 2 := by
    have : ∀ i, (x i * h + k) ^ 2 = x i ^ 2 * h ^ 2 + 2 * (x i * (h * k)) + k ^ 2 := fun i => by ring
    simp only [this, Finset.sum_add_distrib, ← Finset.sum_mul, ← Finset.mul_sum, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    ring
  rw [e]
  have h0 : 0 ≤ ∑ i, (x i * h + k) ^ 2 := Finset.sum_nonneg fun i _ => sq_nonneg _
  refine mul_pos two_pos (lt_of_le_of_ne h0 fun h1 => ?_)
  have h2 := (Finset.sum_eq_zero_iff_of_nonneg fun i _ => sq_nonneg (x i * h + k)).1 h1.symm
  have h3 : ∀ i, x i * h + k = 0 := fun i => pow_eq_zero_iff two_ne_zero |>.1 (h2 i (Finset.mem_univ i))
  obtain ⟨i, j, hij⟩ := hx
  have h4 : (x i - x j) * h = 0 := by linear_combination h3 i - h3 j
  have h5 : h = 0 := (mul_eq_zero.1 h4).resolve_left (sub_ne_zero.2 hij)
  have h6 := h3 i
  rw [h5, mul_zero, zero_add] at h6
  exact hk (by rw [h5, h6])

example := umeritvena_premica (m := 2) (![0, 1]) ⟨0, 1, by norm_num⟩ 1 0 (by simp)


/-- Korak 1.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#kk-korak1
besedilo: »**Prvi odvodi:** $f_x = 4x - 2y - 4$, $f_y = 2y - 2x$.« -/
theorem kk_korak1 (x y : ℝ) : HasDerivAt (fun x => 2 * x ^ 2 + y ^ 2 - 2 * x * y - 4 * x + 1) (4 * x - 2 * y - 4) x ∧
    HasDerivAt (fun y => 2 * x ^ 2 + y ^ 2 - 2 * x * y - 4 * x + 1) (2 * y - 2 * x) y :=
  ⟨pol 0 0 2 (-2 * y - 4) (y ^ 2 + 1) (fun x => by ring) (by ring), pol 0 0 1 (-2 * x) (2 * x ^ 2 - 4 * x + 1) (fun x => by ring) (by ring)⟩

/-- Korak 2: x = y = 2.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#kk-korak2
besedilo: »**Sistem:** iz $f_y = 0$ sledi $y = x$; vstavimo v $f_x = 0$: $4x - 2x - 4 = 0$, $x = 2$, torej $y = 2$.« -/
theorem kk_korak2 (x y : ℝ) : (2 * y - 2 * x = 0 ↔ y = x) ∧ (4 * x - 2 * x - 4 = 0 ↔ x = 2) ∧
    (4 * x - 2 * y - 4 = 0 ∧ 2 * y - 2 * x = 0 ↔ x = 2 ∧ y = 2) :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩,
    by constructor <;> rintro ⟨h, h'⟩ <;> constructor <;> linarith⟩

/-- Korak 4: drugi odvodi.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#kk-korak4
besedilo: »**Drugi odvodi:** $f_{xx} = 4$, $f_{yy} = 2$, $f_{xy} = -2$.« -/
theorem kk_korak4 (x y : ℝ) : HasDerivAt (fun x => 4 * x - 2 * y - 4) 4 x ∧ HasDerivAt (fun y => 2 * y - 2 * x) 2 y ∧
    HasDerivAt (fun y => 4 * x - 2 * y - 4) (-2) y :=
  ⟨pol 0 0 0 4 (-2 * y - 4) (fun x => by ring) (by ring), pol 0 0 0 2 (-2 * x) (fun x => by ring) (by ring),
    pol 0 0 0 (-2) (4 * x - 4) (fun x => by ring) (by ring)⟩

/-- Korak 5: D = 4 > 0, minimum.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#kk-korak5
besedilo: »**Determinanta:** $D = 4 \cdot 2 - (-2)^2 = 8 - 4 = 4 > 0$, $f_{xx} = 4 > 0$, torej minimum.« -/
theorem kk_korak5 : (4 : ℝ) * 2 - (-2) ^ 2 = 8 - 4 ∧ (8 : ℝ) - 4 = 4 ∧ (0 : ℝ) < 4 ∧
    IsLocalMin (fun p : ℝ × ℝ => 2 * p.1 ^ 2 + p.2 ^ 2 - 2 * p.1 * p.2 - 4 * p.1 + 1) (2, 2) := by
  refine ⟨by norm_num, by norm_num, by norm_num, Eventually.of_forall fun p => ?_⟩
  norm_num; nlinarith [sq_nonneg (p.1 - 2), sq_nonneg (p.1 - p.2)]

/-- Korak 6: vrednost −3.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#kk-korak6
besedilo: »**Vrednost:** $f(2, 2) = 8 + 4 - 8 - 8 + 1 = -3$.« -/
theorem kk_korak6 : (2 : ℝ) * 2 ^ 2 + 2 ^ 2 - 2 * 2 * 2 - 4 * 2 + 1 = 8 + 4 - 8 - 8 + 1 ∧ (8 : ℝ) + 4 - 8 - 8 + 1 = -3 := by norm_num

/-- Korak 7: preizkus s sosednjima točkama.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#kk-korak7
besedilo: »**Preizkus:** $f(3, 2) = 18 + 4 - 12 - 12 + 1 = -1$ in $f(2, 3) = 8 + 9 - 12 - 8 + 1 = -2$ sta večji od $-3$.« -/
theorem kk_korak7 : (2 : ℝ) * 3 ^ 2 + 2 ^ 2 - 2 * 3 * 2 - 4 * 3 + 1 = 18 + 4 - 12 - 12 + 1 ∧ (18 : ℝ) + 4 - 12 - 12 + 1 = -1 ∧
    (2 : ℝ) * 2 ^ 2 + 3 ^ 2 - 2 * 2 * 3 - 4 * 2 + 1 = 8 + 9 - 12 - 8 + 1 ∧ (8 : ℝ) + 9 - 12 - 8 + 1 = -2 ∧ (-1 : ℝ) > -3 ∧ (-2 : ℝ) > -3 := by norm_num

/-! ## Bolj natančno -/

/-- Potrebni pogoj v ℝⁿ: φ(t) = f(a + th) ima v 0 lokalni ekstrem, zato je ∇f(a)·h = 0 za vse h in ∇f(a) = 0.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#potrebni-splosno
besedilo: »Naj ima $f$ v notranji točki $a \in D \subseteq \mathbb{R}^n$ lokalni ekstrem in naj bo odvedljiva v $a$. Za vsak vektor $h$ ima funkcija $\varphi(t) = f(a + th)$ lokalni ekstrem v $t = 0$, zato je $\varphi'(0) = \nabla f(a) \cdot h = 0$. Ker to velja za vse $h$, je $\nabla f(a) = 0$.« -/
theorem potrebni_splosno {n : ℕ} {f : EuclideanSpace ℝ (Fin n) → ℝ} {a : EuclideanSpace ℝ (Fin n)} (h : IsLocalExtr f a) (hd : DifferentiableAt ℝ f a) :
    (∀ v, IsLocalExtr (fun t : ℝ => f (a + t • v)) 0 ∧ HasDerivAt (fun t : ℝ => f (a + t • v)) (inner ℝ (gradient f a) v) 0 ∧
      inner ℝ (gradient f a) v = 0) ∧ gradient f a = 0 := by
  have g0 : gradient f a = 0 := by rw [gradient, h.fderiv_eq_zero, map_zero]
  refine ⟨fun v => ?_, g0⟩
  have hc : ContinuousAt (fun t : ℝ => a + t • v) 0 := by fun_prop
  have hc' : Tendsto (fun t : ℝ => a + t • v) (𝓝 0) (𝓝 a) := by have := hc.tendsto; simpa using this
  have hl : HasDerivAt (fun t : ℝ => a + t • v) v 0 := by simpa using ((hasDerivAt_id' (0 : ℝ)).smul_const v).const_add a
  refine ⟨?_, ?_, by rw [g0, inner_zero_left]⟩
  · refine h.imp (fun h => ?_) fun h => ?_
    · have := hc'.eventually h; simpa [IsLocalMin, IsMinFilter] using this
    · have := hc'.eventually h; simpa [IsLocalMax, IsMaxFilter] using this
  · have h1 : HasFDerivAt f (fderiv ℝ f a) (a + (0 : ℝ) • v) := by simpa using hd.hasFDerivAt
    refine (h1.comp_hasDerivAt 0 hl).congr_deriv ?_
    rw [g0, inner_zero_left, h.fderiv_eq_zero]; rfl

example := potrebni_splosno (n := 1) (f := fun _ => 0) (a := 0) (Or.inl (Eventually.of_forall fun _ => le_rfl)) (differentiableAt_const _)

/-- Ko je ∇g = 0: f = x na krivulji y² = x³ ima minimum v (0, 0), Lagrangeov sistem pa ga ne najde.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#nicelni-gradient
besedilo: »pri $f = x$ in $g = y^2 - x^3$ je minimum v $(0, 0)$, kjer je $\nabla g = 0$; Lagrangeov sistem ga ne najde.« -/
theorem nicelni_gradient : (∀ x y : ℝ, y ^ 2 - x ^ 3 = 0 → 0 ≤ x) ∧ (0 : ℝ) ^ 2 - 0 ^ 3 = 0 ∧
    HasDerivAt (fun x : ℝ => 0 ^ 2 - x ^ 3) 0 0 ∧ HasDerivAt (fun y : ℝ => y ^ 2 - 0 ^ 3) 0 0 ∧ HasDerivAt (fun x : ℝ => x) 1 0 ∧
    ¬ ∃ l : ℝ, (1 : ℝ) = l * 0 := by
  refine ⟨fun x y h => ?_, by norm_num, pol 0 (-1) 0 0 0 (fun x => by ring) (by ring), pol 0 0 1 0 0 (fun x => by ring) (by ring), hasDerivAt_id' _, by simp⟩
  by_contra hx
  have : x ^ 3 < 0 := Odd.pow_neg (by decide) (not_le.1 hx)
  nlinarith [sq_nonneg y]

example := nicelni_gradient.1 0 0 (by norm_num)

/-! ## Preveri se -/

/-- (1, 1) zadošča le f_x = 0.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#kviz1-prva
besedilo: »Ta točka zadošča le enačbi $f_x = 0$; preveri še $f_y = x + 2y$, ki tu ni nič.« -/
theorem kviz1_prva : (2 : ℝ) * 1 + 1 - 3 = 0 ∧ (1 : ℝ) + 2 * 1 ≠ 0 ∧ ∀ x y : ℝ, HasDerivAt (fun y => x ^ 2 + x * y + y ^ 2 - 3 * x) (x + 2 * y) y :=
  ⟨by norm_num, by norm_num, fun x y => pol 0 0 1 x (x ^ 2 - 3 * x) (fun x => by ring) (by ring)⟩

/-- V (−2, 1) je f_x = −6.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#kviz1-druga
besedilo: »vstavi v $f_x = 2x + y - 3$ in dobiš $-6$, ne $0$.« -/
theorem kviz1_druga : (2 : ℝ) * (-2) + 1 - 3 = -6 ∧ (-6 : ℝ) ≠ 0 := by norm_num

/-- Odvoda člena xy.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#kviz1-tretja
besedilo: »njegova odvoda po $x$ in po $y$ sta $y$ in $x$, ne $0$.« -/
theorem kviz1_tretja (x y : ℝ) : HasDerivAt (fun x => x * y) y x ∧ HasDerivAt (fun y => x * y) x y := sedlo_xy.2.2.1 x y

/-- Stacionarna točka x² + xy + y² − 3x je (2, −1).
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#kviz1
besedilo: »$f_x = 2x + y - 3 = 0$ in $f_y = x + 2y = 0$. Iz druge $x = -2y$, vstavimo: $-4y + y = 3$, $y = -1$, $x = 2$.« -/
theorem kviz1 (x y : ℝ) : HasDerivAt (fun x => x ^ 2 + x * y + y ^ 2 - 3 * x) (2 * x + y - 3) x ∧
    HasDerivAt (fun y => x ^ 2 + x * y + y ^ 2 - 3 * x) (x + 2 * y) y ∧ (x + 2 * y = 0 ↔ x = -2 * y) ∧ (2 * (-2 * y) + y - 3 = 0 ↔ -4 * y + y = 3) ∧
    (2 * x + y - 3 = 0 ∧ x + 2 * y = 0 ↔ x = 2 ∧ y = -1) :=
  ⟨pol 0 0 1 (y - 3) (y ^ 2) (fun x => by ring) (by ring), kviz1_prva.2.2 x y, ⟨fun h => by linarith, fun h => by linarith⟩,
    ⟨fun h => by linarith, fun h => by linarith⟩, by constructor <;> rintro ⟨h, h'⟩ <;> constructor <;> linarith⟩

/-- Različna predznaka f_xx in f_yy dasta D < 0.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#kviz2-predznaka
besedilo: »ko sta $f_{xx}$ in $f_{yy}$ različnih predznakov, je $D$ negativen.« -/
theorem kviz2_predznaka {A C : ℝ} (B : ℝ) (h : A * C < 0) : A * C - B ^ 2 < 0 := by linarith [sq_nonneg B]

example := kviz2_predznaka (A := 2) (C := -8) 1 (by norm_num)

/-- D = −17 < 0: kvadratna forma zavzame oba predznaka.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#kviz2
besedilo: »$D = 2 \cdot (-8) - 1^2 = -17 < 0$« -/
theorem kviz2 : (2 : ℝ) * (-8) - 1 ^ 2 = -17 ∧ (-17 : ℝ) < 0 ∧
    (∃ h k : ℝ, 0 < 2 * h ^ 2 + 2 * 1 * h * k + -8 * k ^ 2) ∧ ∃ h k : ℝ, 2 * h ^ 2 + 2 * 1 * h * k + -8 * k ^ 2 < 0 :=
  ⟨by norm_num, by norm_num, ⟨1, 0, by norm_num⟩, 0, 1, by norm_num⟩

/-- x⁴ + y⁴ ima v izhodišču minimum in D = 0.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#kviz3-minimum
besedilo: »Pri $D = 0$ ekstrem lahko obstaja: $x^4 + y^4$ ima v izhodišču minimum.« -/
theorem kviz3_minimum : IsLocalMin (fun p : ℝ × ℝ => p.1 ^ 4 + p.2 ^ 4) (0, 0) ∧ (12 : ℝ) * 0 ^ 2 * (12 * 0 ^ 2) - 0 ^ 2 = 0 := ⟨cetrte.1, by norm_num⟩

/-- x² + y³ ima v izhodišču D = 0 in f_xx = 2, minimuma pa ni.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#kviz3-protiprimer
besedilo: »$x^2 + y^3$ ima v izhodišču $D = 0$ in $f_{xx} = 2$, minimuma pa ni.« -/
theorem kviz3_protiprimer : (∀ x y : ℝ, HasDerivAt (fun x => x ^ 2 + y ^ 3) (2 * x) x ∧ HasDerivAt (fun x => 2 * x) 2 x ∧
      HasDerivAt (fun y => x ^ 2 + y ^ 3) (3 * y ^ 2) y ∧ HasDerivAt (fun y => 3 * y ^ 2) (6 * y) y ∧ HasDerivAt (fun _ : ℝ => 2 * x) 0 y) ∧
    (2 : ℝ) * (6 * 0) - 0 ^ 2 = 0 ∧ ¬ IsLocalMin (fun p : ℝ × ℝ => p.1 ^ 2 + p.2 ^ 3) (0, 0) := by
  refine ⟨fun x y => ⟨pol 0 0 1 0 (y ^ 3) (fun x => by ring) (by ring), pol 0 0 0 2 0 (fun x => by ring) (by ring),
    pol 0 1 0 0 (x ^ 2) (fun x => by ring) (by ring), pol 0 0 3 0 0 (fun x => by ring) (by ring), hasDerivAt_const _ _⟩, by norm_num, fun h => ?_⟩
  have h1 : ∃ᶠ q : ℝ × ℝ in 𝓝 (0, 0), q.1 ^ 2 + q.2 ^ 3 < 0 := pot (fun t => (0, -t)) (by fun_prop) (by simp) fun t ht _ => by
    have : (-t) ^ 3 = -t ^ 3 := by ring
    have h3 := pow_pos ht 3
    simp only [this]; norm_num; exact h3
  exact h1 (h.mono fun q hq => by norm_num at hq ⊢; exact hq)

/-- D = 0: minimum, maksimum ali sedlo.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#kviz3
besedilo: »Pri $D = 0$ je lahko v točki minimum ($x^4 + y^4$), maksimum ($-x^4 - y^4$) ali sedlo ($x^4 - y^4$).« -/
theorem kviz3 : IsLocalMin (fun p : ℝ × ℝ => p.1 ^ 4 + p.2 ^ 4) (0, 0) ∧ IsLocalMax (fun p : ℝ × ℝ => -p.1 ^ 4 - p.2 ^ 4) (0, 0) ∧
    Sedlo (fun p : ℝ × ℝ => p.1 ^ 4 - p.2 ^ 4) (0, 0) := ⟨cetrte.1, cetrte.2.2, cetrte.2.1⟩

/-- Ekstrema x + y na krožnici x² + y² = 2.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#kviz4
besedilo: »Lagrange: $1 = 2\lambda x$, $1 = 2\lambda y$, torej $x = y$; iz $2x^2 = 2$ sledi $x = \pm 1$. V $(1, 1)$ je največja vrednost $2$, v $(-1, -1)$ najmanjša $-2$.« -/
theorem kviz4 (x y : ℝ) : (∀ l : ℝ, 1 = 2 * l * x → 1 = 2 * l * y → x = y) ∧ (2 * x ^ 2 = 2 ↔ x = 1 ∨ x = -1) ∧
    (x ^ 2 + y ^ 2 = 2 → x + y ≤ 2 ∧ (x + y = 2 ↔ x = 1 ∧ y = 1) ∧ -2 ≤ x + y ∧ (x + y = -2 ↔ x = -1 ∧ y = -1)) := by
  refine ⟨fun l h1 h2 => ?_, ?_, kroznica x y⟩
  · have hl : l ≠ 0 := by rintro rfl; norm_num at h1
    exact mul_left_cancel₀ (mul_ne_zero two_ne_zero hl) (h1.symm.trans h2)
  · rw [show 2 * x ^ 2 = 2 ↔ x ^ 2 = 1 ^ 2 by constructor <;> intro h <;> linarith, sq_eq_sq_iff_eq_or_eq_neg]

example := (kviz4 1 1).1 (1 / 2) (by norm_num) (by norm_num)
example := (kviz4 1 1).2.2 (by norm_num)

/-- Pri vezanem ekstremu je ∇f navadno različen od nič: f = x + y.
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#kviz5-gradient
besedilo: »npr. $(1, 1)$ pri $f = x + y$.« -/
theorem kviz5_gradient : (∀ x y : ℝ, HasDerivAt (fun x => x + y) 1 x ∧ HasDerivAt (fun y => x + y) 1 y) ∧ ((1, 1) : ℝ × ℝ) ≠ 0 :=
  ⟨gradient_ni_nic.1, gradient_ni_nic.2.1⟩

/-! ## Test drugih odvodov -/

/-- Prirastek v stacionarni točki: f(T + v) − f(T) = s(Q(v) + ostanek), 0 < s < 1, |ostanek| ≤ ε‖v‖².
pomozno -/
theorem prirastek {f : ℝ × ℝ → ℝ} {T : ℝ × ℝ} (hf : ContDiffAt ℝ 2 f T) (h0 : fderiv ℝ f T = 0) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ v : ℝ × ℝ, ‖v‖ < δ → ∃ s : ℝ, 0 < s ∧ |f (T + v) - f T - s * fderiv ℝ (fderiv ℝ f) T v v| ≤ s * (ε * ‖v‖ ^ 2) := by
  have hL : HasFDerivAt (fderiv ℝ f) (fderiv ℝ (fderiv ℝ f) T) T :=
    ((hf.fderiv_right (m := 1) (by norm_num)).differentiableAt (by norm_num)).hasFDerivAt
  have h1 := hL.isLittleO.def hε
  have h2 : ∀ᶠ p in 𝓝 T, DifferentiableAt ℝ f p :=
    (hf.eventually (by simp)).mono fun p hp => hp.differentiableAt (by norm_num)
  obtain ⟨δ, hδ, h⟩ := Metric.eventually_nhds_iff.1 (h1.and h2)
  refine ⟨δ, hδ, fun v hv => ?_⟩
  have hd : ∀ t : ℝ, 0 ≤ t → t ≤ 1 → dist (T + t • v) T < δ := fun t t0 t1 => by
    rw [dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_of_nonneg t0]
    exact (mul_le_of_le_one_left (norm_nonneg v) t1).trans_lt hv
  have hφ : ∀ t : ℝ, 0 ≤ t → t ≤ 1 → HasDerivAt (fun t : ℝ => f (T + t • v)) (fderiv ℝ f (T + t • v) v) t := fun t t0 t1 => by
    have hc : HasDerivAt (fun t : ℝ => T + t • v) v t := by simpa using ((hasDerivAt_id' t).smul_const v).const_add T
    exact (h (hd t t0 t1)).2.hasFDerivAt.comp_hasDerivAt t hc
  obtain ⟨s, ⟨s0, s1⟩, hs⟩ := exists_hasDerivAt_eq_slope (fun t : ℝ => f (T + t • v)) (fun t => fderiv ℝ f (T + t • v) v) zero_lt_one
    (fun t ht => (hφ t ht.1 ht.2).continuousAt.continuousWithinAt) (fun t ht => hφ t ht.1.le ht.2.le)
  refine ⟨s, s0, ?_⟩
  have e := (h (hd s s0.le s1.le)).1
  rw [h0, sub_zero, add_sub_cancel_left, norm_smul, Real.norm_of_nonneg s0.le] at e
  have e2 := (fderiv ℝ f (T + s • v) - fderiv ℝ (fderiv ℝ f) T (s • v)).le_of_opNorm_le e v
  simp only [one_smul, zero_smul, add_zero, sub_zero, div_one] at hs
  simp only [sub_apply, map_smul, smul_apply, smul_eq_mul, Real.norm_eq_abs] at e2
  rw [← hs]
  exact e2.trans (le_of_eq (by ring))

/-- Druga odvoda Q(v) = A h² + 2B hk + C k², izražena s parcialnimi odvodi.
pomozno -/
theorem hesse_forma {f fx fy : ℝ × ℝ → ℝ} {x₀ y₀ A B C : ℝ} (hf : ContDiffAt ℝ 2 f (x₀, y₀))
    (hx : ∀ᶠ p in 𝓝 (x₀, y₀), HasDerivAt (fun x => f (x, p.2)) (fx p) p.1) (hy : ∀ᶠ p in 𝓝 (x₀, y₀), HasDerivAt (fun y => f (p.1, y)) (fy p) p.2)
    (hA : HasDerivAt (fun x => fx (x, y₀)) A x₀) (hB : HasDerivAt (fun y => fx (x₀, y)) B y₀) (hC : HasDerivAt (fun y => fy (x₀, y)) C y₀) (v : ℝ × ℝ) :
    fderiv ℝ (fderiv ℝ f) (x₀, y₀) v v = A * v.1 ^ 2 + 2 * B * v.1 * v.2 + C * v.2 ^ 2 := by
  set L := fderiv ℝ (fderiv ℝ f) (x₀, y₀)
  have hL : HasFDerivAt (fderiv ℝ f) L (x₀, y₀) := ((hf.fderiv_right (m := 1) (by norm_num)).differentiableAt (by norm_num)).hasFDerivAt
  have hd : ∀ᶠ p in 𝓝 (x₀, y₀), DifferentiableAt ℝ f p := (hf.eventually (by simp)).mono fun p hp => hp.differentiableAt (by norm_num)
  have cx : ∀ a b : ℝ, HasDerivAt (fun x : ℝ => (x, b)) ((1, 0) : ℝ × ℝ) a := fun a b => (hasDerivAt_id' a).prodMk (hasDerivAt_const a b)
  have cy : ∀ a b : ℝ, HasDerivAt (fun y : ℝ => (a, y)) ((0, 1) : ℝ × ℝ) b := fun a b => (hasDerivAt_const b a).prodMk (hasDerivAt_id' b)
  have ex : fx =ᶠ[𝓝 (x₀, y₀)] fun p => fderiv ℝ f p (1, 0) := by
    filter_upwards [hx, hd] with p h1 h2 using h1.unique (h2.hasFDerivAt.comp_hasDerivAt p.1 (cx p.1 p.2))
  have ey : fy =ᶠ[𝓝 (x₀, y₀)] fun p => fderiv ℝ f p (0, 1) := by
    filter_upwards [hy, hd] with p h1 h2 using h1.unique (h2.hasFDerivAt.comp_hasDerivAt p.2 (cy p.1 p.2))
  have g : ∀ w : ℝ × ℝ, HasFDerivAt (fun p => fderiv ℝ f p w) (L.flip w) (x₀, y₀) := fun w => by
    simpa using hL.clm_apply (hasFDerivAt_const w (x₀, y₀))
  have a1 : L (1, 0) (1, 0) = A := show L.flip (1, 0) (1, 0) = A from (((g (1, 0)).congr_of_eventuallyEq ex).comp_hasDerivAt x₀ (cx x₀ y₀)).unique hA
  have a2 : L (0, 1) (1, 0) = B := show L.flip (1, 0) (0, 1) = B from (((g (1, 0)).congr_of_eventuallyEq ex).comp_hasDerivAt y₀ (cy x₀ y₀)).unique hB
  have a3 : L (0, 1) (0, 1) = C := show L.flip (0, 1) (0, 1) = C from (((g (0, 1)).congr_of_eventuallyEq ey).comp_hasDerivAt y₀ (cy x₀ y₀)).unique hC
  have a4 : L (1, 0) (0, 1) = B := ((hf.isSymmSndFDerivAt (by simp)) (1, 0) (0, 1)).trans a2
  have e : v = v.1 • ((1, 0) : ℝ × ℝ) + v.2 • ((0, 1) : ℝ × ℝ) := by ext <;> simp
  have : L v v = L (v.1 • ((1, 0) : ℝ × ℝ) + v.2 • ((0, 1) : ℝ × ℝ)) (v.1 • ((1, 0) : ℝ × ℝ) + v.2 • ((0, 1) : ℝ × ℝ)) := by rw [← e]
  rw [this]
  simp only [map_add, map_smul, add_apply, smul_apply, smul_eq_mul, a1, a2, a3, a4]
  ring

/-- Stacionarna točka: totalni odvod je nič.
pomozno -/
theorem stac {f : ℝ × ℝ → ℝ} {x₀ y₀ : ℝ} (hf : ContDiffAt ℝ 2 f (x₀, y₀)) (h1 : HasDerivAt (fun x => f (x, y₀)) 0 x₀)
    (h2 : HasDerivAt (fun y => f (x₀, y)) 0 y₀) : fderiv ℝ f (x₀, y₀) = 0 := by
  have hd := (hf.differentiableAt (by norm_num)).hasFDerivAt
  have a := (hd.comp_hasDerivAt x₀ ((hasDerivAt_id' x₀).prodMk (hasDerivAt_const x₀ y₀))).unique h1
  have b := (hd.comp_hasDerivAt y₀ ((hasDerivAt_const y₀ x₀).prodMk (hasDerivAt_id' y₀))).unique h2
  ext <;> simpa

/-- Strogi minimum pri D > 0, A > 0.
pomozno -/
theorem test_min {f fx fy : ℝ × ℝ → ℝ} {x₀ y₀ A B C : ℝ} (hf : ContDiffAt ℝ 2 f (x₀, y₀))
    (hx : ∀ᶠ p in 𝓝 (x₀, y₀), HasDerivAt (fun x => f (x, p.2)) (fx p) p.1) (hy : ∀ᶠ p in 𝓝 (x₀, y₀), HasDerivAt (fun y => f (p.1, y)) (fy p) p.2)
    (h1 : fx (x₀, y₀) = 0) (h2 : fy (x₀, y₀) = 0)
    (hA : HasDerivAt (fun x => fx (x, y₀)) A x₀) (hB : HasDerivAt (fun y => fx (x₀, y)) B y₀) (hC : HasDerivAt (fun y => fy (x₀, y)) C y₀)
    (hD : 0 < A * C - B ^ 2) (h : 0 < A) : ∀ᶠ q in 𝓝[≠] (x₀, y₀), f (x₀, y₀) < f q := by
  have hC0 : 0 < C := (isti_predznak hD).1.1 h
  have hm : 0 < (A * C - B ^ 2) / (A + C) := by positivity
  obtain ⟨δ, hδ, H⟩ := prirastek hf (stac hf (h1 ▸ hx.self_of_nhds) (h2 ▸ hy.self_of_nhds)) (half_pos hm)
  rw [eventually_nhdsWithin_iff]
  refine Metric.eventually_nhds_iff.2 ⟨δ, hδ, fun q hq hne => ?_⟩
  obtain ⟨s, s0, hs⟩ := H (q - (x₀, y₀)) (by rwa [← dist_eq_norm])
  have hv : 0 < ‖q - (x₀, y₀)‖ := norm_pos_iff.2 (sub_ne_zero.2 hne)
  rw [hesse_forma hf hx hy hA hB hC, add_sub_cancel] at hs
  generalize q - (x₀, y₀) = v at hs hv
  have hn : ‖v‖ ^ 2 ≤ v.1 ^ 2 + v.2 ^ 2 := by
    rw [Prod.norm_def]
    rcases max_choice ‖v.1‖ ‖v.2‖ with e | e <;> rw [e, Real.norm_eq_abs, sq_abs] <;> nlinarith [sq_nonneg v.1, sq_nonneg v.2]
  have hQ : (A * C - B ^ 2) / (A + C) * (v.1 ^ 2 + v.2 ^ 2) ≤ A * v.1 ^ 2 + 2 * B * v.1 * v.2 + C * v.2 ^ 2 := by
    rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity)]
    nlinarith [sq_nonneg (A * v.1 + B * v.2), sq_nonneg (B * v.1 + C * v.2)]
  have := mul_le_mul_of_nonneg_left hn hm.le
  have hp : 0 < (A * C - B ^ 2) / (A + C) * ‖v‖ ^ 2 := by positivity
  have := mul_pos s0 (show 0 < A * v.1 ^ 2 + 2 * B * v.1 * v.2 + C * v.2 ^ 2 - (A * C - B ^ 2) / (A + C) / 2 * ‖v‖ ^ 2 by linarith)
  linarith [(abs_le.1 hs).1]

/-- Kjer je forma pozitivna, f blizu točke zavzame večjo vrednost.
pomozno -/
theorem test_vec {f fx fy : ℝ × ℝ → ℝ} {x₀ y₀ A B C : ℝ} (hf : ContDiffAt ℝ 2 f (x₀, y₀))
    (hx : ∀ᶠ p in 𝓝 (x₀, y₀), HasDerivAt (fun x => f (x, p.2)) (fx p) p.1) (hy : ∀ᶠ p in 𝓝 (x₀, y₀), HasDerivAt (fun y => f (p.1, y)) (fy p) p.2)
    (h1 : fx (x₀, y₀) = 0) (h2 : fy (x₀, y₀) = 0)
    (hA : HasDerivAt (fun x => fx (x, y₀)) A x₀) (hB : HasDerivAt (fun y => fx (x₀, y)) B y₀) (hC : HasDerivAt (fun y => fy (x₀, y)) C y₀)
    (h : ∃ h k : ℝ, 0 < A * h ^ 2 + 2 * B * h * k + C * k ^ 2) : ∃ᶠ q in 𝓝 (x₀, y₀), f (x₀, y₀) < f q := by
  obtain ⟨a, b, hQ⟩ := h
  set Q := A * a ^ 2 + 2 * B * a * b + C * b ^ 2 with hQd
  set N := ‖((a, b) : ℝ × ℝ)‖ with hN
  have hN0 : 0 ≤ N := norm_nonneg _
  have hε : 0 < Q / (2 * (N ^ 2 + 1)) := by positivity
  obtain ⟨δ, hδ, H⟩ := prirastek hf (stac hf (h1 ▸ hx.self_of_nhds) (h2 ▸ hy.self_of_nhds)) hε
  have hr : 0 < δ / (N + 1) := by positivity
  refine pot (fun t => (x₀, y₀) + (t * (δ / (N + 1))) • ((a, b) : ℝ × ℝ)) (by fun_prop) (by simp) fun t t0 t1 => ?_
  have hu0 : 0 < t * (δ / (N + 1)) := by positivity
  have hu1 : t * (δ / (N + 1)) < δ / (N + 1) := mul_lt_of_lt_one_left hr t1
  generalize t * (δ / (N + 1)) = u at hu0 hu1
  have hnv : ‖u • ((a, b) : ℝ × ℝ)‖ = u * N := by rw [norm_smul, Real.norm_of_nonneg hu0.le]
  obtain ⟨s, s0, hs⟩ := H (u • ((a, b) : ℝ × ℝ)) (by
    rw [hnv]; rw [lt_div_iff₀ (by positivity)] at hu1; nlinarith)
  rw [hesse_forma hf hx hy hA hB hC, hnv] at hs
  simp only [Prod.smul_mk, smul_eq_mul] at hs ⊢
  have e : A * (u * a) ^ 2 + 2 * B * (u * a) * (u * b) + C * (u * b) ^ 2 = u ^ 2 * Q := by rw [hQd]; ring
  rw [e] at hs
  have k : Q / (2 * (N ^ 2 + 1)) * (u * N) ^ 2 < u ^ 2 * Q := by
    rw [div_mul_eq_mul_div, div_lt_iff₀ (by positivity)]
    have : 0 < u ^ 2 * Q := by positivity
    nlinarith [mul_nonneg this.le (sq_nonneg N)]
  have := mul_pos s0 (sub_pos.2 k)
  linarith [(abs_le.1 hs).1]

/-- Test drugih odvodov: zadostni pogoj za strogi lokalni minimum in maksimum ter za sedlo; pri D = 0 sta možna minimum (x⁴ + y⁴) in sedlo (x⁴ − y⁴).
trditev: UNI-ULFKKT-MAT/ekstremi-funkcij-vec-spremenljivk#test-drugih-odvodov
besedilo: »Izrek: naj ima $f$ zvezne druge parcialne odvode v okolici stacionarne točke $T_0$, $A = f_{xx}(T_0)$, $B = f_{xy}(T_0)$, $C = f_{yy}(T_0)$, $D = AC - B^2$. Pri $D > 0$, $A > 0$ je v $T_0$ strogi lokalni minimum, pri $D > 0$, $A < 0$ strogi lokalni maksimum, pri $D < 0$ sedlo; pri $D = 0$ test ne odloči.« -/
theorem test_drugih_odvodov {f fx fy : ℝ × ℝ → ℝ} {x₀ y₀ A B C : ℝ} (hf : ContDiffAt ℝ 2 f (x₀, y₀))
    (hx : ∀ᶠ p in 𝓝 (x₀, y₀), HasDerivAt (fun x => f (x, p.2)) (fx p) p.1) (hy : ∀ᶠ p in 𝓝 (x₀, y₀), HasDerivAt (fun y => f (p.1, y)) (fy p) p.2)
    (h1 : fx (x₀, y₀) = 0) (h2 : fy (x₀, y₀) = 0)
    (hA : HasDerivAt (fun x => fx (x, y₀)) A x₀) (hB : HasDerivAt (fun y => fx (x₀, y)) B y₀) (hC : HasDerivAt (fun y => fy (x₀, y)) C y₀) :
    (0 < A * C - B ^ 2 → 0 < A → ∀ᶠ q in 𝓝[≠] (x₀, y₀), f (x₀, y₀) < f q) ∧
    (0 < A * C - B ^ 2 → A < 0 → ∀ᶠ q in 𝓝[≠] (x₀, y₀), f q < f (x₀, y₀)) ∧
    (A * C - B ^ 2 < 0 → Sedlo f (x₀, y₀)) ∧
    ((∀ s ∈ ({1, -1} : Set ℝ), ∀ x y : ℝ, HasDerivAt (fun x => x ^ 4 + s * y ^ 4) (4 * x ^ 3) x ∧ HasDerivAt (fun y => x ^ 4 + s * y ^ 4) (4 * s * y ^ 3) y ∧
        HasDerivAt (fun x => 4 * x ^ 3) (12 * x ^ 2) x ∧ HasDerivAt (fun _ : ℝ => 4 * x ^ 3) 0 y ∧ HasDerivAt (fun y => 4 * s * y ^ 3) (12 * s * y ^ 2) y ∧
        12 * (0 : ℝ) ^ 2 * (12 * s * 0 ^ 2) - 0 ^ 2 = 0) ∧
      IsLocalMin (fun p : ℝ × ℝ => p.1 ^ 4 + 1 * p.2 ^ 4) (0, 0) ∧ Sedlo (fun p : ℝ × ℝ => p.1 ^ 4 + -1 * p.2 ^ 4) (0, 0)) := by
  have nx := hx.mono fun p hp => hp.neg
  have ny := hy.mono fun p hp => hp.neg
  refine ⟨test_min hf hx hy h1 h2 hA hB hC, fun hD h => ?_, fun hD => ⟨?_, ?_⟩, fun s _ x y => ⟨?_, ?_, ?_, hasDerivAt_const _ _, ?_, by norm_num⟩, ?_, ?_⟩
  · exact (test_min (f := fun p => -f p) (fx := fun p => -fx p) (fy := fun p => -fy p) hf.neg nx ny (by simp [h1]) (by simp [h2])
      hA.neg hB.neg hC.neg (by linarith) (by linarith)).mono fun q hq => neg_lt_neg_iff.1 hq
  · obtain ⟨a, b, h⟩ := ((forma A B C).2.2 hD).2
    exact (test_vec (f := fun p => -f p) (fx := fun p => -fx p) (fy := fun p => -fy p) hf.neg nx ny (by simp [h1]) (by simp [h2])
      hA.neg hB.neg hC.neg ⟨a, b, by linarith⟩).mono fun q hq => neg_lt_neg_iff.1 hq
  · exact test_vec hf hx hy h1 h2 hA hB hC ((forma A B C).2.2 hD).1
  · exact pol 1 0 0 0 (s * y ^ 4) (fun x => by ring) (by ring)
  · exact pol s 0 0 0 (x ^ 4) (fun x => by ring) (by ring)
  · exact pol 0 4 0 0 0 (fun x => by ring) (by ring)
  · exact pol 0 (4 * s) 0 0 0 (fun x => by ring) (by ring)
  · simpa using cetrte.1
  · simpa [sub_eq_add_neg] using cetrte.2.1

example := (test_drugih_odvodov (f := fun p => p.1 ^ 3 + p.2 ^ 3 - 3 * p.1 * p.2) (fx := fun p => 3 * p.1 ^ 2 - 3 * p.2) (fy := fun p => 3 * p.2 ^ 2 - 3 * p.1)
  (x₀ := 1) (y₀ := 1) (by fun_prop) (Eventually.of_forall fun p => (p2_korak1 p.1 p.2).1) (Eventually.of_forall fun p => (p2_korak1 p.1 p.2).2)
  (by norm_num) (by norm_num) ((p2_korak4 1 1).1) ((p2_korak4 1 1).2.2.1) ((p2_korak4 1 1).2.1)).1 (by norm_num) (by norm_num)
example := (test_drugih_odvodov (f := fun p => p.1 ^ 3 + p.2 ^ 3 - 3 * p.1 * p.2) (fx := fun p => 3 * p.1 ^ 2 - 3 * p.2) (fy := fun p => 3 * p.2 ^ 2 - 3 * p.1)
  (x₀ := 0) (y₀ := 0) (by fun_prop) (Eventually.of_forall fun p => (p2_korak1 p.1 p.2).1) (Eventually.of_forall fun p => (p2_korak1 p.1 p.2).2)
  (by norm_num) (by norm_num) ((p2_korak4 0 0).1) ((p2_korak4 0 0).2.2.1) ((p2_korak4 0 0).2.1)).2.2.1 (by norm_num)

/-- Brez odvedljivosti povzetek ne velja: |x| + |y| ima v (0, 0) minimum, parcialnega odvoda po x pa tam ni.
pomozno -/
theorem ekstrem_brez_odvoda : IsLocalMin (fun p : ℝ × ℝ => |p.1| + |p.2|) (0, 0) ∧ ¬ DifferentiableAt ℝ (fun x : ℝ => |x| + |(0 : ℝ)|) 0 := by
  refine ⟨Eventually.of_forall fun p => by simpa using add_nonneg (abs_nonneg p.1) (abs_nonneg p.2), ?_⟩
  simpa using not_differentiableAt_abs_zero

end Evklid.Lekcije.UNI_ULFKKT_MAT.EkstremiFunkcijVecSpremenljivk
