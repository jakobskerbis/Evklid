/-
vir: content/lessons/UNI-ULFS-ANDE/sistemi-diferencialnih-enacb.md
sha256: a3b98ce49b4744efb92e1f319ed075a122e8425c926bc417c795c33031af7274
Model: rešitev sistema x' = A(t)x + f(t) na odprtem intervalu I je `Res I A f x`, pri konstantni matriki na vsej osi `ResK A f x`, sistem dveh enačb po komponentah
`S2 a b c d f g x y`. Obstoj in enoličnost, prevedba in stabilnost enačbe reda n so iz datoteke UNI_ULFE_MAT3/LinearneDiferencialneEnacbeVisjegaReda (uvoz).
Kompleksne lastne vrednosti so v ℂ. Enote (kg, N/m, m³, g/m³, dan, K, min) so izpuščene, zaokrožena števila so dokazana kot meje.
Ni v Leanu: zgodbe, uporaba v stroki, risbe in skica dve-smeri; tabela faznih portretov (vozel, sedlo, spirala, središče) kot razvrstitev risb – dokazani so predznaki,
kriterij stabilnosti in periodičnost pri ±iβ; neodvisnost rešitev x₁, x₂ pri kompleksnem paru in pri dvojni lastni vrednosti v splošni obliki (dokazano je, da sta rešitvi);
zaprti ali polodprti intervali I; konvergenca vrste za e^(At) kot ločena trditev ter to, da pravilo e^(A+B) = e^A e^B brez komutiranja praviloma ne velja.
-/
module

public import Mathlib
public import Evklid.Lekcije.UNI_ULFE_MAT3.LinearneDiferencialneEnacbeVisjegaReda

@[expose] public section

namespace Evklid.Lekcije.UNI_ULFS_ANDE.SistemiDiferencialnihEnacb

open Real Set Filter Topology Matrix
open Evklid.Lekcije.UNI_ULFE_MAT3.LinearneDiferencialneEnacbeVisjegaReda (Enacba Sis enol_lin obstoj_lin mat_zvezna primitivna sis_of of_sis hexp hexpn hcos hsin
  meja stabilnost hurwitz2 matE matE_mulVec t_na_j)

/-- x je na I rešitev linearnega sistema x' = A(t)x + f(t). -/
def Res {n : ℕ} (I : Set ℝ) (A : ℝ → Matrix (Fin n) (Fin n) ℝ) (f x : ℝ → Fin n → ℝ) : Prop := ∀ t ∈ I, HasDerivAt x (A t *ᵥ x t + f t) t

/-- x je na vsej osi rešitev sistema x' = Ax + f(t) s konstantno matriko. -/
def ResK {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (f x : ℝ → Fin n → ℝ) : Prop := ∀ t, HasDerivAt x (A *ᵥ x t + f t) t

/-- Sistem dveh enačb x' = ax + by + f, y' = cx + dy + g. -/
def S2 (a b c d : ℝ) (f g x y : ℝ → ℝ) : Prop := ∀ t, HasDerivAt x (a * x t + b * y t + f t) t ∧ HasDerivAt y (c * x t + d * y t + g t) t

/-! ## Orodja -/

/-- ResK je Res na vsej osi.
pomozno -/
theorem resK {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} {f x : ℝ → Fin n → ℝ} : ResK A f x ↔ Res univ (fun _ => A) f x :=
  ⟨fun h t _ => h t, fun h t => h t (mem_univ t)⟩

/-- Enoličnost rešitve.
pomozno -/
theorem enol {n : ℕ} {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {A : ℝ → Matrix (Fin n) (Fin n) ℝ} {f x y : ℝ → Fin n → ℝ}
    (hA : ∀ i j, ContinuousOn (fun t => A t i j) I) (hx : Res I A f x) (hy : Res I A f y) {t₀ : ℝ} (h0 : t₀ ∈ I) (h : x t₀ = y t₀) : ∀ t ∈ I, x t = y t :=
  enol_lin hI hc (mat_zvezna hA) (b := f) hx hy h0 h

/-- Enoličnost pri konstantni matriki.
pomozno -/
theorem enolK {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} {f x y : ℝ → Fin n → ℝ} (hx : ResK A f x) (hy : ResK A f y) {t₀ : ℝ} (h : x t₀ = y t₀) : x = y :=
  funext fun t => enol isOpen_univ isPreconnected_univ (A := fun _ => A) (f := f) (fun _ _ => continuousOn_const) (resK.1 hx) (resK.1 hy) (mem_univ t₀) h t (mem_univ t)

/-- Vsota Σ Cⱼxⱼ rešitev homogenega sistema.
pomozno -/
theorem vsota {n m : ℕ} {I : Set ℝ} {A : ℝ → Matrix (Fin n) (Fin n) ℝ} {x : Fin m → ℝ → Fin n → ℝ} (h : ∀ j, Res I A (fun _ => 0) (x j)) (C : Fin m → ℝ) :
    Res I A (fun _ => 0) (fun t => ∑ j, C j • x j t) := fun t ht => by
  refine (HasDerivAt.fun_sum fun j _ => (h j t ht).const_smul (C j)).congr_deriv ?_
  simp only [add_zero, Matrix.mulVec_sum, Matrix.mulVec_smul]

/-- Ničelna rešitev.
pomozno -/
theorem nic {n : ℕ} (I : Set ℝ) (A : ℝ → Matrix (Fin n) (Fin n) ℝ) : Res I A (fun _ => 0) (fun _ => 0) := fun t _ => by
  simpa using hasDerivAt_const t (0 : Fin n → ℝ)

/-- Sistem 2 × 2 po komponentah.
pomozno -/
theorem s2 {a b c d : ℝ} {f g x y : ℝ → ℝ} : S2 a b c d f g x y ↔ ResK !![a, b; c, d] (fun t => ![f t, g t]) (fun t => ![x t, y t]) := by
  refine forall_congr' fun t => ?_
  rw [hasDerivAt_pi, Fin.forall_fin_two]
  simp [mul_comm]

/-- Začetni problem 2 × 2 z znano rešitvijo (X, Y).
pomozno -/
theorem zac2 {a b c d p q : ℝ} {f g X Y : ℝ → ℝ} (h : S2 a b c d f g X Y) (hX : X 0 = p) (hY : Y 0 = q) (x y : ℝ → ℝ) :
    (S2 a b c d f g x y ∧ x 0 = p ∧ y 0 = q) ↔ x = X ∧ y = Y := by
  constructor
  · rintro ⟨h1, h2, h3⟩
    have := enolK (s2.1 h1) (s2.1 h) (t₀ := 0) (by simp [h2, h3, hX, hY])
    exact ⟨funext fun t => by simpa using congrFun (congrFun this t) 0, funext fun t => by simpa using congrFun (congrFun this t) 1⟩
  · rintro ⟨rfl, rfl⟩; exact ⟨h, hX, hY⟩

/-- Splošna rešitev 2 × 2 iz dveh homogenih in ene partikularne rešitve.
pomozno -/
theorem spl2 {a b c d : ℝ} {f g P Q x₁ y₁ x₂ y₂ : ℝ → ℝ} (h1 : S2 a b c d (fun _ => 0) (fun _ => 0) x₁ y₁) (h2 : S2 a b c d (fun _ => 0) (fun _ => 0) x₂ y₂)
    (hp : S2 a b c d f g P Q) (hW : x₁ 0 * y₂ 0 - x₂ 0 * y₁ 0 ≠ 0) (x y : ℝ → ℝ) :
    S2 a b c d f g x y ↔ ∃ C₁ C₂ : ℝ, ∀ t, x t = C₁ * x₁ t + C₂ * x₂ t + P t ∧ y t = C₁ * y₁ t + C₂ * y₂ t + Q t := by
  have k : ∀ A B : ℝ, S2 a b c d f g (fun t => A * x₁ t + B * x₂ t + P t) (fun t => A * y₁ t + B * y₂ t + Q t) := fun A B t =>
    ⟨((((h1 t).1.const_mul A).add ((h2 t).1.const_mul B)).add (hp t).1).congr_deriv (by ring), ((((h1 t).2.const_mul A).add ((h2 t).2.const_mul B)).add (hp t).2).congr_deriv (by ring)⟩
  constructor
  · intro h
    let A := ((x 0 - P 0) * y₂ 0 - x₂ 0 * (y 0 - Q 0)) / (x₁ 0 * y₂ 0 - x₂ 0 * y₁ 0)
    let B := (x₁ 0 * (y 0 - Q 0) - (x 0 - P 0) * y₁ 0) / (x₁ 0 * y₂ 0 - x₂ 0 * y₁ 0)
    refine ⟨A, B, ?_⟩
    have hA : A * (x₁ 0 * y₂ 0 - x₂ 0 * y₁ 0) = (x 0 - P 0) * y₂ 0 - x₂ 0 * (y 0 - Q 0) := div_mul_cancel₀ _ hW
    have hB : B * (x₁ 0 * y₂ 0 - x₂ 0 * y₁ 0) = x₁ 0 * (y 0 - Q 0) - (x 0 - P 0) * y₁ 0 := div_mul_cancel₀ _ hW
    have := (zac2 (k A B) (p := x 0) (q := y 0) (mul_right_cancel₀ hW (by linear_combination x₁ 0 * hA + x₂ 0 * hB))
      (mul_right_cancel₀ hW (by linear_combination y₁ 0 * hA + y₂ 0 * hB)) x y).1 ⟨h, rfl, rfl⟩
    exact fun t => ⟨congrFun this.1 t, congrFun this.2 t⟩
  · rintro ⟨A, B, h⟩
    obtain rfl : x = _ := funext fun t => (h t).1
    obtain rfl : y = _ := funext fun t => (h t).2
    exact k A B

/-- (A e^(kt), B e^(kt)) reši homogeni sistem, če je (A, B) lastni vektor za k.
pomozno -/
theorem last2 {a b c d k A B : ℝ} (h1 : a * A + b * B = k * A) (h2 : c * A + d * B = k * B) :
    S2 a b c d (fun _ => 0) (fun _ => 0) (fun t => A * exp (k * t)) (fun t => B * exp (k * t)) := fun t =>
  ⟨((hexp k t).const_mul A).congr_deriv (by linear_combination (-exp (k * t)) * h1), ((hexp k t).const_mul B).congr_deriv (by linear_combination (-exp (k * t)) * h2)⟩

/-- Ničelna partikularna rešitev.
pomozno -/
theorem nic2 (a b c d : ℝ) : S2 a b c d (fun _ => 0) (fun _ => 0) (fun _ => 0) (fun _ => 0) := fun t =>
  ⟨(hasDerivAt_const t _).congr_deriv (by ring), (hasDerivAt_const t _).congr_deriv (by ring)⟩

/-- e^(kt) → 0 pri k < 0.
pomozno -/
theorem lim0 {k : ℝ} (hk : k < 0) : Tendsto (fun t => exp (k * t)) atTop (𝓝 0) := by simpa using (t_na_j 0 k).2 hk

/-- e^(kt) → ∞ pri k > 0.
pomozno -/
theorem limi {k : ℝ} (hk : 0 < k) : Tendsto (fun t => exp (k * t)) atTop atTop := tendsto_exp_atTop.comp (tendsto_id.const_mul_atTop hk)

/-- Meje za potence e.
pomozno -/
theorem emeje : (1.64872 < exp 0.5 ∧ exp 0.5 < 1.64873) ∧ (0.2231 < exp (-1.5) ∧ exp (-1.5) < 0.2232) ∧ (0.04978 < exp (-3) ∧ exp (-3) < 0.0498) ∧
    (7.38905 < exp 2 ∧ exp 2 < 7.38906) ∧ (0.00247 < exp (-6) ∧ exp (-6) < 0.00249) := by
  have a := exp_one_gt_d9
  have b := exp_one_lt_d9
  have a' := exp_neg_one_gt_d9
  have b' := exp_neg_one_lt_d9
  have e2 : exp 2 = exp 1 ^ 2 := by rw [← exp_nat_mul]; norm_num
  have e3 : exp (-3) = exp (-1) ^ 3 := by rw [← exp_nat_mul]; norm_num
  have e6 : exp (-6) = exp (-1) ^ 6 := by rw [← exp_nat_mul]; norm_num
  have e5 : exp 0.5 ^ 2 = exp 1 := by rw [← exp_nat_mul]; norm_num
  have e15 : exp (-1.5) ^ 2 = exp (-1) ^ 3 := by rw [← exp_nat_mul, ← exp_nat_mul]; norm_num
  have h2 : (2.7182818 : ℝ) ^ 2 < exp 1 ^ 2 := by gcongr; linarith
  have h2' : exp 1 ^ 2 < (2.7182819 : ℝ) ^ 2 := by gcongr; linarith
  have h3 : (0.3678794 : ℝ) ^ 3 < exp (-1) ^ 3 := by gcongr; linarith
  have h3' : exp (-1) ^ 3 < (0.3678795 : ℝ) ^ 3 := by gcongr; linarith
  have h6 : (0.3678794 : ℝ) ^ 6 < exp (-1) ^ 6 := by gcongr; linarith
  have h6' : exp (-1) ^ 6 < (0.3678795 : ℝ) ^ 6 := by gcongr; linarith
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_, ?_⟩
  · exact lt_of_pow_lt_pow_left₀ 2 (exp_pos _).le (by rw [e5]; norm_num at *; linarith)
  · exact lt_of_pow_lt_pow_left₀ 2 (by norm_num) (by rw [e5]; norm_num at *; linarith)
  · exact lt_of_pow_lt_pow_left₀ 2 (exp_pos _).le (by rw [e15]; norm_num at *; linarith)
  · exact lt_of_pow_lt_pow_left₀ 2 (by norm_num) (by rw [e15]; norm_num at *; linarith)
  all_goals first | rw [e3] | rw [e2] | rw [e6]
  all_goals norm_num at *; linarith

/-! ## Uvod in poskusi -/

/-- Rešitev uvodnega sistema z začetkom (3, 1).
pomozno -/
theorem uvod : S2 (-1) 2 2 (-1) (fun _ => 0) (fun _ => 0) (fun t => 2 * exp t + exp (-3 * t)) (fun t => 2 * exp t - exp (-3 * t)) := fun t =>
  ⟨(((hasDerivAt_exp t).const_mul 2).add (hexp (-3) t)).congr_deriv (by ring), (((hasDerivAt_exp t).const_mul 2).sub (hexp (-3) t)).congr_deriv (by ring)⟩

/-- Poskusa 1 in 2: na premicah y = x in y = −x rešitev ostane, raste z eᵗ oziroma pada z e^(−3t).
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#poskusa
besedilo: »Odstopanji ostaneta enaki in rasteta kot $e^t$.« -/
theorem poskusa (x y : ℝ → ℝ) : ((S2 (-1) 2 2 (-1) (fun _ => 0) (fun _ => 0) x y ∧ x 0 = 1 ∧ y 0 = 1) ↔ x = exp ∧ y = exp) ∧
    ((S2 (-1) 2 2 (-1) (fun _ => 0) (fun _ => 0) x y ∧ x 0 = 1 ∧ y 0 = -1) ↔ (x = fun t => exp (-3 * t)) ∧ y = fun t => -exp (-3 * t)) :=
  ⟨zac2 (fun t => ⟨(hasDerivAt_exp t).congr_deriv (by ring), (hasDerivAt_exp t).congr_deriv (by ring)⟩) (by simp) (by simp) x y,
    zac2 (X := fun t => exp (-3 * t)) (Y := fun t => -exp (-3 * t)) (fun t => ⟨(hexp (-3) t).congr_deriv (by ring), (hexp (-3) t).neg.congr_deriv (by ring)⟩) (by simp) (by simp) x y⟩

/-- Poskus 3: začetek (3, 1) = 2(1, 1) + (1, −1) in rešitev.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#poskus3
besedilo: »$$x = 2e^t + e^{-3t}$$ $$y = 2e^t - e^{-3t}$$« -/
theorem poskus3 (x y : ℝ → ℝ) : ((3, 1) : ℝ × ℝ) = (2 : ℝ) • (1, 1) + (1 : ℝ) • (1, -1) ∧ ((S2 (-1) 2 2 (-1) (fun _ => 0) (fun _ => 0) x y ∧ x 0 = 3 ∧ y 0 = 1) ↔
    (x = fun t => 2 * exp t + exp (-3 * t)) ∧ y = fun t => 2 * exp t - exp (-3 * t)) :=
  ⟨by norm_num, zac2 uvod (by norm_num) (by norm_num) x y⟩

/-- Preizkus odvoda.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#poskus3-odvod
besedilo: »Odvod prve je $2e^t - 3e^{-3t}$, izraz $-x + 2y$ pa da isto. Tudi druga enačba se izide.« -/
theorem poskus3_odvod (t : ℝ) : HasDerivAt (fun t => 2 * exp t + exp (-3 * t)) (2 * exp t - 3 * exp (-3 * t)) t ∧
    -(2 * exp t + exp (-3 * t)) + 2 * (2 * exp t - exp (-3 * t)) = 2 * exp t - 3 * exp (-3 * t) ∧
    HasDerivAt (fun t => 2 * exp t - exp (-3 * t)) (2 * (2 * exp t + exp (-3 * t)) - (2 * exp t - exp (-3 * t))) t :=
  ⟨(uvod t).1.congr_deriv (by ring), by ring, (uvod t).2.congr_deriv (by ring)⟩

/-- Vrednosti po pol leta, enem in dveh letih.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#tabela
besedilo: »po enem letu sta vrednosti $5{,}49$ in $5{,}39$, po dveh letih se ujemata že na dve decimalki.« -/
theorem tabela : (|2 * exp 0.5 + exp (-3 * 0.5) - 3.52| < 0.005 ∧ |2 * exp 0.5 - exp (-3 * 0.5) - 3.07| < 0.005) ∧
    (|2 * exp 1 + exp (-3 * 1) - 5.49| < 0.005 ∧ |2 * exp 1 - exp (-3 * 1) - 5.39| < 0.005) ∧
    |2 * exp 2 + exp (-3 * 2) - 14.78| < 0.005 ∧ |2 * exp 2 - exp (-3 * 2) - 14.78| < 0.005 := by
  obtain ⟨⟨a1, a2⟩, ⟨b1, b2⟩, ⟨c1, c2⟩, ⟨d1, d2⟩, f1, f2⟩ := emeje
  have g1 := exp_one_gt_d9
  have g2 := exp_one_lt_d9
  rw [show (-3 : ℝ) * 0.5 = -1.5 by norm_num, show (-3 : ℝ) * 1 = -3 by norm_num, show (-3 : ℝ) * 2 = -6 by norm_num]
  norm_num at *
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_, ?_⟩ <;> exact meja (by linarith) (by linarith)

/-- Obe odstopanji naraščata prek vseh mej, razlika (prednost A) pa gre proti 0.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#uvod-rast
besedilo: »Odstopanji **naraščata**, prednost podjetja A pa skoraj izgine« -/
theorem uvod_rast : Tendsto (fun t => 2 * exp t + exp (-3 * t)) atTop atTop ∧ Tendsto (fun t => 2 * exp t - exp (-3 * t)) atTop atTop ∧
    Tendsto (fun t => (2 * exp t + exp (-3 * t)) - (2 * exp t - exp (-3 * t))) atTop (𝓝 0) := by
  have h1 : Tendsto (fun t => 2 * exp t) atTop atTop := tendsto_exp_atTop.const_mul_atTop two_pos
  have h2 := lim0 (show (-3 : ℝ) < 0 by norm_num)
  refine ⟨h1.atTop_add h2, by simpa [sub_eq_add_neg] using h1.atTop_add h2.neg, ?_⟩
  have := h2.const_mul 2
  rw [mul_zero] at this
  exact this.congr fun t => by ring

/-- Začetek (−2, 1): a = −1/2, b = −3/2, obe odstopanji gresta v −∞; odloča predznak vsote x + y na začetku (pri pozitivni gresta v +∞).
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#premisli-zacetek
besedilo: »Iz $a(1, 1) + b(1, -1) = (-2, 1)$ dobimo $a = -\frac12$, $b = -\frac32$. Del z $e^{-3t}$ izgine, ostane $-\frac12e^t$. Obe odstopanji sta na koncu negativni, čeprav je B začel nad načrtom.« -/
theorem premisli_zacetek : (∀ a b : ℝ, (a + b = -2 ∧ a - b = 1) ↔ a = -1 / 2 ∧ b = -3 / 2) ∧
    ∀ x y, S2 (-1) 2 2 (-1) (fun _ => 0) (fun _ => 0) x y → (x 0 + y 0 < 0 → Tendsto x atTop atBot ∧ Tendsto y atTop atBot) ∧
      (0 < x 0 + y 0 → Tendsto x atTop atTop ∧ Tendsto y atTop atTop) := by
  refine ⟨fun a b => ⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, by rintro ⟨rfl, rfl⟩; norm_num⟩, fun x y h => ?_⟩
  have e := (zac2 (X := fun t => (x 0 + y 0) / 2 * exp t + (x 0 - y 0) / 2 * exp (-3 * t)) (Y := fun t => (x 0 + y 0) / 2 * exp t - (x 0 - y 0) / 2 * exp (-3 * t))
    (fun t => ⟨(((hasDerivAt_exp t).const_mul _).add ((hexp (-3) t).const_mul _)).congr_deriv (by ring), (((hasDerivAt_exp t).const_mul _).sub ((hexp (-3) t).const_mul _)).congr_deriv (by ring)⟩)
    (by norm_num; ring) (by norm_num; ring) x y).1 ⟨h, rfl, rfl⟩
  have h2 := (lim0 (show (-3 : ℝ) < 0 by norm_num)).const_mul ((x 0 - y 0) / 2)
  constructor <;> intro h0
  · have h1 : Tendsto (fun t => (x 0 + y 0) / 2 * exp t) atTop atBot := tendsto_exp_atTop.const_mul_atTop_of_neg (by linarith)
    exact ⟨(h1.atBot_add h2).congr fun t => (congrFun e.1 t).symm, (h1.atBot_add h2.neg).congr fun t => by rw [congrFun e.2 t]; ring⟩
  · have h1 : Tendsto (fun t => (x 0 + y 0) / 2 * exp t) atTop atTop := tendsto_exp_atTop.const_mul_atTop (by linarith)
    exact ⟨(h1.atTop_add h2).congr fun t => (congrFun e.1 t).symm, (h1.atTop_add h2.neg).congr fun t => by rw [congrFun e.2 t]; ring⟩

example := (premisli_zacetek.2 _ _ (last2 (k := 1) (A := -1) (B := -1) (by norm_num) (by norm_num))).1 (by norm_num)
example := (premisli_zacetek.2 _ _ (last2 (k := 1) (A := 1) (B := 1) (by norm_num) (by norm_num))).2 (by norm_num)

/-! ## Razlaga 2 in 3: sistem, obstoj, zgradba rešitev -/

/-- Matrični zapis uvodnega sistema.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#matricni-zapis
besedilo: »$$\begin{pmatrix} x' \\ y' \end{pmatrix} = \begin{pmatrix} -1 & 2 \\ 2 & -1 \end{pmatrix}\begin{pmatrix} x \\ y \end{pmatrix}.$$« -/
theorem matricni_zapis (x y : ℝ → ℝ) : (∀ t, HasDerivAt x (-x t + 2 * y t) t ∧ HasDerivAt y (2 * x t - y t) t) ↔
    ∀ t, HasDerivAt (fun t => ![x t, y t]) (!![-1, 2; 2, -1] *ᵥ ![x t, y t]) t := by
  refine forall_congr' fun t => ?_
  rw [hasDerivAt_pi, Fin.forall_fin_two]
  simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two, sub_eq_add_neg]

/-- Izrek o obstoju in enoličnosti na celem odprtem intervalu I.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#obstoj-enolicnost
besedilo: »Če so vsi elementi $A(t)$ in $\vec f(t)$ zvezni na intervalu $I$ in je $t_0 \in I$, ima začetni problem za vsak $\vec x_0$ natanko eno rešitev, definirano na celem $I$.« -/
theorem obstoj_enolicnost {n : ℕ} {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {A : ℝ → Matrix (Fin n) (Fin n) ℝ} {f : ℝ → Fin n → ℝ}
    (hA : ∀ i j, ContinuousOn (fun t => A t i j) I) (hf : ∀ i, ContinuousOn (fun t => f t i) I) {t₀ : ℝ} (h0 : t₀ ∈ I) (x₀ : Fin n → ℝ) :
    ∃ x, (Res I A f x ∧ x t₀ = x₀) ∧ ∀ y, Res I A f y ∧ y t₀ = x₀ → ∀ t ∈ I, y t = x t := by
  obtain ⟨x, h1, h2⟩ := obstoj_lin hI hc (mat_zvezna hA) (continuousOn_pi.2 hf) h0 x₀
  exact ⟨x, ⟨h1, h2⟩, fun y hy => enol hI hc hA hy.1 h1 h0 (hy.2.trans h2.symm)⟩

example := obstoj_enolicnost (n := 1) isOpen_univ isPreconnected_univ (A := fun _ => 0) (f := fun _ => 0) (fun _ _ => continuousOn_const) (fun _ => continuousOn_const) (mem_univ 0) 0

/-- Pri konstantni matriki in desni strani se različni trajektoriji ne sekata: skupna točka pomeni isto trajektorijo z zamikom časa.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#ne-sekajo
besedilo: »Pri konstantni matriki in konstantni desni strani iz enoličnosti sledi še, da se različne trajektorije v fazni ravnini ne sekajo.« -/
theorem ne_sekajo {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} {b : Fin n → ℝ} {x y : ℝ → Fin n → ℝ} (hx : ResK A (fun _ => b) x) (hy : ResK A (fun _ => b) y) {s t : ℝ}
    (h : x s = y t) : (∀ r, x (s + r) = y (t + r)) ∧ range x = range y := by
  have k : ∀ (z : ℝ → Fin n → ℝ) (u : ℝ), ResK A (fun _ => b) z → ResK A (fun _ => b) (fun r => z (u + r)) := fun z u hz r => HasDerivAt.comp_const_add u r (hz (u + r))
  have e : ∀ r, x (s + r) = y (t + r) := fun r => congrFun (enolK (k x s hx) (k y t hy) (t₀ := 0) (by simpa using h)) r
  refine ⟨e, Set.ext fun p => ⟨?_, ?_⟩⟩
  · rintro ⟨r, rfl⟩; exact ⟨t + (r - s), by rw [← e]; congr 1; ring⟩
  · rintro ⟨r, rfl⟩; exact ⟨s + (r - t), by rw [e]; congr 1; ring⟩

example := ne_sekajo (n := 1) (resK.2 (nic univ fun _ => 0)) (resK.2 (nic univ fun _ => 0)) (s := 0) (t := 0) rfl

/-- Vsota in večkratnik rešitev homogenega sistema sta rešitvi.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#superpozicija
besedilo: »Vsota rešitev homogenega sistema in njihov večkratnik sta spet rešitvi, ker sta odvajanje in množenje z matriko linearni.« -/
theorem superpozicija {n : ℕ} {I : Set ℝ} {A : ℝ → Matrix (Fin n) (Fin n) ℝ} {x y : ℝ → Fin n → ℝ} (hx : Res I A (fun _ => 0) x) (hy : Res I A (fun _ => 0) y) (c : ℝ) :
    Res I A (fun _ => 0) (fun t => x t + y t) ∧ Res I A (fun _ => 0) (fun t => c • x t) :=
  ⟨fun t ht => ((hx t ht).add (hy t ht)).congr_deriv (by simp [Matrix.mulVec_add]), fun t ht => ((hx t ht).const_smul c).congr_deriv (by simp [Matrix.mulVec_smul])⟩

example := superpozicija (n := 1) (nic univ fun _ => 0) (nic univ fun _ => 0) 1

/-- Izrek o zgradbi rešitev: neodvisnost v eni točki je neodvisnost povsod, splošna rešitev je Σ Cᵢxᵢ.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#zgradba
besedilo: »Če so vektorji $\vec x_1(t_0), \ldots, \vec x_n(t_0)$ linearno neodvisni v eni točki $t_0$, so neodvisni v vsaki točki, splošna rešitev pa je $\vec x = C_1\vec x_1 + \cdots + C_n\vec x_n$.« -/
theorem zgradba {n : ℕ} {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {A : ℝ → Matrix (Fin n) (Fin n) ℝ} (hA : ∀ i j, ContinuousOn (fun t => A t i j) I)
    {x : Fin n → ℝ → Fin n → ℝ} (h : ∀ j, Res I A (fun _ => 0) (x j)) {t₀ : ℝ} (h0 : t₀ ∈ I) (hL : LinearIndependent ℝ fun j => x j t₀) :
    (∀ t ∈ I, LinearIndependent ℝ fun j => x j t) ∧ (∀ C : Fin n → ℝ, Res I A (fun _ => 0) (fun t => ∑ j, C j • x j t)) ∧
      ∀ y, Res I A (fun _ => 0) y → ∃ C : Fin n → ℝ, ∀ t ∈ I, y t = ∑ j, C j • x j t := by
  refine ⟨fun t₁ h1 => ?_, vsota h, fun y hy => ?_⟩
  · rw [Fintype.linearIndependent_iff] at hL ⊢
    intro C hC
    exact hL C (enol hI hc hA (vsota h C) (nic I A) h1 hC t₀ h0)
  · let b := basisOfLinearIndependentOfCardEqFinrank' _ hL (by simp)
    refine ⟨b.equivFun (y t₀), enol hI hc hA hy (vsota h _) h0 ?_⟩
    have := b.sum_equivFun (y t₀)
    simpa [b] using this.symm

/-- Splošna rešitev s fundamentalno matriko Φ (stolpci so rešitve): Φ' = AΦ in x = ΦC.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#fundamentalna
besedilo: »Matrika $\Phi(t)$, ki ima te rešitve za stolpce, je **fundamentalna matrika**. Splošna rešitev je potem $\Phi(t)\vec C$.« -/
theorem fundamentalna {n : ℕ} {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {A : ℝ → Matrix (Fin n) (Fin n) ℝ} (hA : ∀ i j, ContinuousOn (fun t => A t i j) I)
    {x : Fin n → ℝ → Fin n → ℝ} (h : ∀ j, Res I A (fun _ => 0) (x j)) {t₀ : ℝ} (h0 : t₀ ∈ I) (hL : LinearIndependent ℝ fun j => x j t₀) :
    (∀ t ∈ I, ∀ i j, HasDerivAt (fun t => Matrix.of (fun i j => x j t i) i j) ((A t * Matrix.of fun i j => x j t i) i j) t) ∧
      ∀ y, Res I A (fun _ => 0) y → ∃ C : Fin n → ℝ, ∀ t ∈ I, y t = (Matrix.of fun i j => x j t i) *ᵥ C := by
  refine ⟨fun t ht i j => ?_, fun y hy => ?_⟩
  · have := hasDerivAt_pi.1 (h j t ht) i
    simpa [Matrix.mul_apply, Matrix.mulVec, dotProduct] using this
  · obtain ⟨C, hC⟩ := (zgradba hI hc hA h h0 hL).2.2 y hy
    refine ⟨C, fun t ht => ?_⟩
    rw [hC t ht]; ext i
    simp [Matrix.mulVec, dotProduct, Finset.sum_apply, mul_comm]

/-- Konstanta 1 reši x' = 0 in je neodvisna.
pomozno -/
theorem prim1 : (∀ _ : Fin 1, Res univ (fun _ => (0 : Matrix (Fin 1) (Fin 1) ℝ)) (fun _ => 0) (fun _ => (1 : Fin 1 → ℝ))) ∧ LinearIndependent ℝ fun _ : Fin 1 => (1 : Fin 1 → ℝ) :=
  ⟨fun _ t _ => by simpa using hasDerivAt_const t (1 : Fin 1 → ℝ), LinearIndependent.of_subsingleton 0 one_ne_zero⟩

example := zgradba isOpen_univ isPreconnected_univ (fun _ _ => continuousOn_const) (x := fun _ _ => 1) prim1.1 (mem_univ 0) prim1.2
example := fundamentalna isOpen_univ isPreconnected_univ (fun _ _ => continuousOn_const) (x := fun _ _ => 1) prim1.1 (mem_univ 0) prim1.2

/-! ## Razlaga 4–6: lastne vrednosti -/

/-- v e^(λt) je rešitev natanko tedaj, ko je Av = λv.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#nastavek
besedilo: »Vstavimo in krajšamo $e^{\lambda t}$: $$A\vec v = \lambda\vec v.$$« -/
theorem nastavek {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (v : Fin n → ℝ) (l : ℝ) : ResK A (fun _ => 0) (fun t => exp (l * t) • v) ↔ A *ᵥ v = l • v := by
  constructor
  · intro h
    have := (h 0).unique ((hexp l 0).smul_const v)
    simpa using this
  · intro h t
    exact ((hexp l t).smul_const v).congr_deriv (by rw [Matrix.mulVec_smul, h, smul_smul, mul_comm, add_zero])

/-- Neničelni lastni vektor obstaja natanko pri det(A − λI) = 0; za 2 × 2 je to λ² − (a+d)λ + (ad − bc) = 0.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#karakteristicna
besedilo: »Enačba $(A - \lambda I)\vec v = \vec 0$ ima neničelno rešitev natanko tedaj, ko je $\det(A - \lambda I) = 0$. Za matriko $2 \times 2$ z elementi $a, b$ v prvi in $c, d$ v drugi vrstici je to $$\lambda^2 - (a+d)\lambda + (ad - bc) = 0.$$« -/
theorem karakteristicna : (∀ (n : ℕ) (A : Matrix (Fin n) (Fin n) ℝ) (l : ℝ), (∃ v ≠ 0, (A - l • (1 : Matrix (Fin n) (Fin n) ℝ)) *ᵥ v = 0) ↔ (A - l • (1 : Matrix (Fin n) (Fin n) ℝ)).det = 0) ∧
    ∀ a b c d l : ℝ, (!![a, b; c, d] - l • (1 : Matrix (Fin 2) (Fin 2) ℝ)).det = l ^ 2 - (a + d) * l + (a * d - b * c) := by
  refine ⟨fun n A l => Matrix.exists_mulVec_eq_zero_iff, fun a b c d l => ?_⟩
  simp [Matrix.det_fin_two]; ring

/-- Podjetji: sled −2, determinanta −3, lastni vrednosti 1 in −3.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#uvod-lastni
besedilo: »Pri podjetjih je sled $-2$ in determinanta $-3$, zato $\lambda^2 + 2\lambda - 3 = (\lambda-1)(\lambda+3)$. Dobimo ravno $1$ in $-3$ iz poskusov.« -/
theorem uvod_lastni : (!![-1, 2; 2, -1] : Matrix (Fin 2) (Fin 2) ℝ).trace = -2 ∧ (!![-1, 2; 2, -1] : Matrix (Fin 2) (Fin 2) ℝ).det = -3 ∧
    ∀ l : ℝ, l ^ 2 + 2 * l - 3 = (l - 1) * (l + 3) ∧ (l ^ 2 + 2 * l - 3 = 0 ↔ l = 1 ∨ l = -3) := by
  refine ⟨by rw [Matrix.trace_fin_two_of]; norm_num, by rw [Matrix.det_fin_two_of]; norm_num, fun l => ?_⟩
  have e : l ^ 2 + 2 * l - 3 = (l - 1) * (l + 3) := by ring
  exact ⟨e, by rw [e, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]⟩

/-- Splošna rešitev z n neodvisnimi lastnimi vektorji.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#splosna
besedilo: »$$\vec x = C_1\vec v_1e^{\lambda_1t} + \cdots + C_n\vec v_ne^{\lambda_nt}.$$« -/
theorem splosna {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} {v : Fin n → Fin n → ℝ} {l : Fin n → ℝ} (hv : LinearIndependent ℝ v) (h : ∀ i, A *ᵥ v i = l i • v i) (x : ℝ → Fin n → ℝ) :
    ResK A (fun _ => 0) x ↔ ∃ C : Fin n → ℝ, ∀ t, x t = ∑ i, C i • exp (l i * t) • v i := by
  have k := zgradba isOpen_univ isPreconnected_univ (A := fun _ => A) (fun _ _ => continuousOn_const) (x := fun i t => exp (l i * t) • v i)
    (fun i => resK.1 ((nastavek A (v i) (l i)).2 (h i))) (mem_univ 0) (by simpa using hv)
  constructor
  · intro hx
    obtain ⟨C, hC⟩ := k.2.2 x (resK.1 hx)
    exact ⟨C, fun t => hC t (mem_univ t)⟩
  · rintro ⟨C, hC⟩
    rw [show x = _ from funext hC]; exact resK.2 (k.2.1 C)

example := splosna (A := (1 : Matrix (Fin 1) (Fin 1) ℝ)) (v := fun _ => 1) (l := fun _ => 1) prim1.2 (by simp) (fun _ => 0)

/-- Lastni vektorji za različne lastne vrednosti so neodvisni.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#razlicne
besedilo: »Pogoj je gotovo izpolnjen, če so vse lastne vrednosti različne.« -/
theorem razlicne {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} {v : Fin n → Fin n → ℝ} {l : Fin n → ℝ} (hl : Function.Injective l) (h0 : ∀ i, v i ≠ 0) (h : ∀ i, A *ᵥ v i = l i • v i) :
    LinearIndependent ℝ v :=
  Module.End.eigenvectors_linearIndependent' (Matrix.toLin' A) l hl v fun i => ⟨Module.End.mem_eigenspace_iff.2 (by simpa using h i), h0 i⟩

example := razlicne (A := (1 : Matrix (Fin 1) (Fin 1) ℝ)) (v := fun _ => 1) (l := fun _ => 1) (fun _ _ _ => Subsingleton.elim _ _) (fun _ => one_ne_zero) (by simp)

/-- Lastni vektor p + iq za α + iβ: Ap = αp − βq, Aq = βp + αq.
pomozno -/
theorem kompl {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} {p q : Fin n → ℝ} {α β : ℝ}
    (h : A.map (algebraMap ℝ ℂ) *ᵥ (fun i => (p i : ℂ) + Complex.I * q i) = ((α : ℂ) + Complex.I * β) • fun i => (p i : ℂ) + Complex.I * q i) :
    A *ᵥ p = α • p - β • q ∧ A *ᵥ q = β • p + α • q := by
  have h1 : ∀ i, (A.map (algebraMap ℝ ℂ) *ᵥ (fun i => (p i : ℂ) + Complex.I * q i)) i = ((A *ᵥ p) i : ℂ) + Complex.I * ((A *ᵥ q) i : ℂ) := fun i => by
    simp only [Matrix.mulVec, dotProduct, Matrix.map_apply, Complex.coe_algebraMap, Complex.ofReal_sum, Complex.ofReal_mul, Finset.mul_sum, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun j _ => by ring
  constructor <;> ext i
  · have := congrArg Complex.re ((h1 i).symm.trans (congrFun h i))
    simpa using this
  · have := congrArg Complex.im ((h1 i).symm.trans (congrFun h i))
    simp at this
    simp [this]; ring

/-- Realni rešitvi pri kompleksnem paru α ± iβ.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#kompleksni-par
besedilo: »$$\vec x_1 = e^{\alpha t}(\vec p\cos\beta t - \vec q\sin\beta t)$$ $$\vec x_2 = e^{\alpha t}(\vec p\sin\beta t + \vec q\cos\beta t)$$« -/
theorem kompleksni_par {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} {p q : Fin n → ℝ} {α β : ℝ}
    (h : A.map (algebraMap ℝ ℂ) *ᵥ (fun i => (p i : ℂ) + Complex.I * q i) = ((α : ℂ) + Complex.I * β) • fun i => (p i : ℂ) + Complex.I * q i) :
    ResK A (fun _ => 0) (fun t => exp (α * t) • (cos (β * t) • p - sin (β * t) • q)) ∧ ResK A (fun _ => 0) (fun t => exp (α * t) • (sin (β * t) • p + cos (β * t) • q)) := by
  obtain ⟨h1, h2⟩ := kompl h
  constructor <;> intro t
  · refine ((hexp α t).smul (((hcos β t).smul_const p).sub ((hsin β t).smul_const q))).congr_deriv ?_
    rw [Matrix.mulVec_smul, Matrix.mulVec_sub, Matrix.mulVec_smul, Matrix.mulVec_smul, h1, h2]
    ext i; simp; ring
  · refine ((hexp α t).smul (((hsin β t).smul_const p).add ((hcos β t).smul_const q))).congr_deriv ?_
    rw [Matrix.mulVec_smul, Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul, h1, h2]
    ext i; simp; ring

/-- Dvojna lastna vrednost: e^(λt)(tv + w) z (A − λI)w = v je rešitev, natanko pri Aw = λw + v.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#dvojna
besedilo: »$$\vec x_2 = e^{\lambda t}(t\vec v + \vec w)$$ $$(A - \lambda I)\vec w = \vec v$$« -/
theorem dvojna {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} {v w : Fin n → ℝ} {l : ℝ} (hv : A *ᵥ v = l • v) :
    (ResK A (fun _ => 0) (fun t => exp (l * t) • (t • v + w)) ↔ A *ᵥ w = l • w + v) ∧ (A *ᵥ w = l • w + v ↔ (A - l • (1 : Matrix (Fin n) (Fin n) ℝ)) *ᵥ w = v) := by
  have hd : ∀ t, HasDerivAt (fun t => exp (l * t) • (t • v + w)) (exp (l * t) • ((l * t) • v + l • w + v)) t := fun t =>
    ((hexp l t).smul (((hasDerivAt_id' t).smul_const v).add_const w)).congr_deriv (by ext i; simp; ring)
  have he : ∀ t, A *ᵥ (exp (l * t) • (t • v + w)) + 0 = exp (l * t) • ((l * t) • v + A *ᵥ w) := fun t => by
    rw [Matrix.mulVec_smul, Matrix.mulVec_add, Matrix.mulVec_smul, hv, add_zero, smul_smul, mul_comm t]
  refine ⟨⟨fun h => ?_, fun h t => (hd t).congr_deriv ?_⟩, ?_⟩
  · have := (h 0).unique (hd 0)
    simpa [Matrix.mulVec_add] using this
  · rw [he, h, add_assoc]
  · rw [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, sub_eq_iff_eq_add']

example := dvojna (A := (1 : Matrix (Fin 1) (Fin 1) ℝ)) (v := 1) (w := 0) (l := 1) (by simp)

/-! ## Razlaga 7: prevedba -/

/-- Izrek o prevedbi: y reši enačbo reda n ⇔ (y, y', …, y⁽ⁿ⁻¹⁾) reši sistem Y₀' = Y₁, …, Y_{n−1}' = −Σ aⱼYⱼ + f; komponente vsake rešitve sistema so odvodi prve.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#prevedba
besedilo: »$$\begin{aligned} x_n' = {} & -a_0x_1 - a_1x_2 - \cdots \\ & - a_{n-1}x_n + f(t). \end{aligned}$$« -/
theorem prevedba {n : ℕ} (hn : 0 < n) {I : Set ℝ} (hI : IsOpen I) (a : Fin n → ℝ → ℝ) (f : ℝ → ℝ) :
    (∀ y : ℝ → ℝ, Enacba I a f y ↔ ∀ t ∈ I, HasDerivAt (fun t => fun i : Fin n => iteratedDeriv i y t)
      (fun i => if _h : i.1 + 1 < n then iteratedDeriv (i.1 + 1) y t else -(∑ j, a j t * iteratedDeriv j y t) + f t) t) ∧
    ∀ Y : ℝ → Fin n → ℝ, (∀ t ∈ I, HasDerivAt Y (fun i => if h : i.1 + 1 < n then Y t ⟨i.1 + 1, h⟩ else -(∑ j, a j t * Y t j) + f t) t) →
      (∀ i : Fin n, ∀ t ∈ I, iteratedDeriv i (fun t => Y t ⟨0, hn⟩) t = Y t i) ∧ Enacba I a f (fun t => Y t ⟨0, hn⟩) := by
  have e : ∀ Y : ℝ → Fin n → ℝ, Sis I a f Y ↔ ∀ t ∈ I, HasDerivAt Y (fun i => if h : i.1 + 1 < n then Y t ⟨i.1 + 1, h⟩ else -(∑ j, a j t * Y t j) + f t) t := fun Y => by
    refine forall₂_congr fun t _ => ?_
    simp only [neg_add_eq_sub]
  refine ⟨fun y => ⟨fun h => (e _).1 (sis_of h), fun h => ?_⟩, fun Y h => of_sis hn hI ((e Y).2 h)⟩
  simpa using (of_sis hn hI ((e _).2 h)).2

example := (prevedba one_pos isOpen_univ (fun _ _ => 0) (fun _ => 0)).2 (fun _ => 0) (fun t _ => (hasDerivAt_const t (0 : Fin 1 → ℝ)).congr_deriv (by ext i; simp))

/-- Matrika prevedenega sistema nad poljubnim obsegom. -/
def prev {K : Type*} [Field K] {n : ℕ} (a : Fin n → K) : Matrix (Fin n) (Fin n) K :=
  Matrix.of fun i j => if i.1 + 1 < n then (if j.1 = i.1 + 1 then 1 else 0) else -a j

/-- Vrstice matrike prev.
pomozno -/
theorem prev_mulVec {K : Type*} [Field K] {n : ℕ} (a v : Fin n → K) (i : Fin n) : (prev a *ᵥ v) i = if h : i.1 + 1 < n then v ⟨i.1 + 1, h⟩ else -∑ j, a j * v j := by
  simp only [prev, Matrix.mulVec, dotProduct, Matrix.of_apply]
  split_ifs with h
  · rw [Finset.sum_eq_single ⟨i.1 + 1, h⟩]
    · simp
    · intro j _ hj; rw [ite_eq_right (fun e => hj (Fin.ext e)), zero_mul]
    · simp
  · simp [Finset.sum_neg_distrib]

/-- Naloga 3 (b): λ je lastna vrednost matrike prevedbe natanko tedaj, ko je λⁿ + a_{n−1}λⁿ⁻¹ + ⋯ + a₀ = 0; lastni vektor je (1, λ, …, λⁿ⁻¹).
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#n3-b
besedilo: »Obratno: če $\lambda$ reši to enačbo, vektor $(1, \lambda, \ldots, \lambda^{n-1})$ izpolni vse vrstice in je lastni vektor.« -/
theorem n3_b {K : Type*} [Field K] {n : ℕ} (hn : 0 < n) (a : Fin n → K) (l : K) :
    ((∃ v ≠ 0, prev a *ᵥ v = l • v) ↔ l ^ n + ∑ i, a i * l ^ (i : ℕ) = 0) ∧
      (l ^ n + ∑ i, a i * l ^ (i : ℕ) = 0 → prev a *ᵥ (fun i : Fin n => l ^ (i : ℕ)) = l • fun i : Fin n => l ^ (i : ℕ)) ∧
      ∀ v, prev a *ᵥ v = l • v → ∀ i : Fin n, v i = l ^ (i : ℕ) * v ⟨0, hn⟩ := by
  have h1 : l ^ n + ∑ i, a i * l ^ (i : ℕ) = 0 → prev a *ᵥ (fun i : Fin n => l ^ (i : ℕ)) = l • fun i : Fin n => l ^ (i : ℕ) := fun h => by
    ext i
    rw [prev_mulVec, Pi.smul_apply, smul_eq_mul, ← pow_succ']
    split_ifs with c
    · rfl
    · have : i.1 + 1 = n := by have := i.2; omega
      rw [this]; exact neg_eq_of_add_eq_zero_left h
  have h2 : ∀ v, prev a *ᵥ v = l • v → ∀ i : Fin n, v i = l ^ (i : ℕ) * v ⟨0, hn⟩ := fun v h => by
    have : ∀ k (hk : k < n), v ⟨k, hk⟩ = l ^ k * v ⟨0, hn⟩ := fun k => by
      induction k with
      | zero => intro _; simp
      | succ k ih =>
        intro hk
        have := congrFun h ⟨k, by omega⟩
        rw [prev_mulVec, dite_eq_left hk, Pi.smul_apply, smul_eq_mul, ih] at this
        rw [this, pow_succ']; ring
    exact fun i => this i i.2
  refine ⟨⟨?_, fun h => ⟨_, fun h0 => ?_, h1 h⟩⟩, h1, h2⟩
  · rintro ⟨v, hv, h⟩
    have k := h2 v h
    have hv0 : v ⟨0, hn⟩ ≠ 0 := fun e => hv (funext fun i => by rw [k i, e, mul_zero]; rfl)
    have := congrFun h ⟨n - 1, by omega⟩
    rw [prev_mulVec, dite_eq_right (by simp only; omega), Pi.smul_apply, smul_eq_mul, k ⟨n - 1, _⟩, ← mul_assoc, ← pow_succ', Nat.sub_add_cancel hn] at this
    have e : ∑ j, a j * v j = (∑ j, a j * l ^ (j : ℕ)) * v ⟨0, hn⟩ := by
      rw [Finset.sum_mul]; exact Finset.sum_congr rfl fun j _ => by rw [k j]; ring
    rw [e] at this
    exact (mul_eq_zero.1 (by linear_combination -this : (l ^ n + ∑ i, a i * l ^ (i : ℕ)) * v ⟨0, hn⟩ = 0)).resolve_right hv0
  · have := congrFun h0 ⟨0, hn⟩; simp at this

example := (n3_b one_pos (fun _ => (0 : ℝ)) 0).2.1 (by simp)

/-- n = 2: vrstici (0, 1), (−q, −p), sled −p, determinanta q, lastne vrednosti rešijo λ² + pλ + q = 0, lastni vektor (1, λ).
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#prevedba-2
besedilo: »Pri $n = 2$ ima matrika vrstici $(0, 1)$ in $(-q, -p)$, sled $-p$ in determinanto $q$. Lastne vrednosti rešijo $\lambda^2 + p\lambda + q = 0$« -/
theorem prevedba_2 (p q l : ℝ) : prev ![q, p] = !![0, 1; -q, -p] ∧ (!![0, 1; -q, -p] : Matrix (Fin 2) (Fin 2) ℝ).trace = -p ∧ (!![0, 1; -q, -p] : Matrix (Fin 2) (Fin 2) ℝ).det = q ∧
    (!![0, 1; -q, -p] - l • (1 : Matrix (Fin 2) (Fin 2) ℝ)).det = l ^ 2 + p * l + q ∧ (l ^ 2 + p * l + q = 0 → !![0, 1; -q, -p] *ᵥ ![1, l] = l • ![1, l]) := by
  refine ⟨by ext i j; fin_cases i <;> fin_cases j <;> simp [prev], by rw [Matrix.trace_fin_two_of]; ring, by rw [Matrix.det_fin_two_of]; ring, by simp [Matrix.det_fin_two]; ring, fun h => ?_⟩
  ext i; fin_cases i
  · simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]
  · simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]; linarith

example := (prevedba_2 0 (-1) 1).2.2.2.2 (by norm_num)

/-- Prevedba nelinearne enačbe y'' = F(y).
pomozno -/
theorem nelin (F : ℝ → ℝ) (y : ℝ → ℝ) : (Differentiable ℝ y ∧ ∀ t, HasDerivAt (deriv y) (F (y t)) t) ↔ ∃ v : ℝ → ℝ, ∀ t, HasDerivAt y (v t) t ∧ HasDerivAt v (F (y t)) t := by
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨deriv y, fun t => ⟨(h1 t).hasDerivAt, h2 t⟩⟩
  · rintro ⟨v, h⟩
    obtain rfl : deriv y = v := funext fun t => (h t).1.deriv
    exact ⟨fun t => (h t).1.differentiableAt, fun t => (h t).2⟩

/-- Nihalo kot sistem.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#nihalo
besedilo: »Nihalo $\varphi'' = -\frac{g}{l}\sin\varphi$ postane $x_1' = x_2$, $x_2' = -\frac{g}{l}\sin x_1$.« -/
theorem nihalo (g l : ℝ) (φ : ℝ → ℝ) : (Differentiable ℝ φ ∧ ∀ t, HasDerivAt (deriv φ) (-(g / l) * sin (φ t)) t) ↔
    ∃ x₂ : ℝ → ℝ, ∀ t, HasDerivAt φ (x₂ t) t ∧ HasDerivAt x₂ (-(g / l) * sin (φ t)) t := nelin (fun x => -(g / l) * sin x) φ

/-- Eliminacija: pri b ≠ 0 je y = (x' − ax)/b in x'' − (a+d)x' + (ad − bc)x = 0.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#eliminacija
besedilo: »iz prve enačbe sistema $2 \times 2$ izrazimo $y$ (če je $b \neq 0$), ga vstavimo v drugo in dobimo enačbo drugega reda za $x$.« -/
theorem eliminacija {a b c d : ℝ} (hb : b ≠ 0) {x y : ℝ → ℝ} (h : S2 a b c d (fun _ => 0) (fun _ => 0) x y) :
    (∀ t, y t = (deriv x t - a * x t) / b) ∧ ∀ t, HasDerivAt (deriv x) ((a + d) * deriv x t - (a * d - b * c) * x t) t := by
  have e : deriv x = fun t => a * x t + b * y t + 0 := funext fun t => (h t).1.deriv
  refine ⟨fun t => by rw [e]; field_simp; ring, fun t => ?_⟩
  rw [e]
  exact ((((h t).1.const_mul a).add ((h t).2.const_mul b)).add_const 0).congr_deriv (by ring)

example := eliminacija one_ne_zero (nic2 0 1 0 0)

/-! ## Razlaga 8: nehomogeni sistem -/

/-- x = x_h + x_p.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#nehomogena
besedilo: »Tako kot pri eni enačbi je $\vec x = \vec x_h + \vec x_p$.« -/
theorem nehomogena {n : ℕ} {I : Set ℝ} {A : ℝ → Matrix (Fin n) (Fin n) ℝ} {f p : ℝ → Fin n → ℝ} (hp : Res I A f p) (x : ℝ → Fin n → ℝ) :
    Res I A f x ↔ ∃ h, Res I A (fun _ => 0) h ∧ x = fun t => h t + p t := by
  constructor
  · intro hx
    refine ⟨fun t => x t - p t, fun t ht => ((hx t ht).sub (hp t ht)).congr_deriv ?_, by simp⟩
    rw [Matrix.mulVec_sub]; module
  · rintro ⟨h, hh, rfl⟩ t ht
    exact ((hh t ht).add (hp t ht)).congr_deriv (by simp [Matrix.mulVec_add, add_assoc])

example := nehomogena (n := 1) (nic univ fun _ => 0) (fun _ => 0)

/-- Ravnovesje: pri det A ≠ 0 obstaja natanko en x* z Ax* + b = 0 in je konstantna rešitev.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#ravnovesje
besedilo: »Če je $\vec f = \vec b$ konstanta in $\det A \neq 0$, je partikularna rešitev **ravnovesje** $\vec x^*$, kjer je $A\vec x^* + \vec b = \vec 0$.« -/
theorem ravnovesje {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} (hA : A.det ≠ 0) (b : Fin n → ℝ) :
    (∃! x, A *ᵥ x + b = 0) ∧ ∀ x, A *ᵥ x + b = 0 → ResK A (fun _ => b) (fun _ => x) := by
  have hu : IsUnit A.det := isUnit_iff_ne_zero.2 hA
  refine ⟨⟨A⁻¹ *ᵥ (-b), ?_, fun y hy => ?_⟩, fun x hx t => (hasDerivAt_const t x).congr_deriv hx.symm⟩
  · simp only [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ hu, Matrix.one_mulVec, neg_add_cancel]
  · rw [← eq_neg_of_add_eq_zero_left hy, Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul _ hu, Matrix.one_mulVec]

example := (ravnovesje (A := (1 : Matrix (Fin 1) (Fin 1) ℝ)) (by simp) 0).2 0 (by simp)

/-- Desna stran g e^(μt): x_p = w e^(μt) reši sistem natanko pri (A − μI)w = −g; če μ ni lastna vrednost, tak w obstaja natanko en.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#eksponentna-desna
besedilo: »Če je $\vec f = \vec g\,e^{\mu t}$ in $\mu$ **ni** lastna vrednost, vzamemo $\vec x_p = \vec w\,e^{\mu t}$ in dobimo $(A - \mu I)\vec w = -\vec g$.« -/
theorem eksponentna_desna {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (g : Fin n → ℝ) (μ : ℝ) :
    (∀ w, ResK A (fun t => exp (μ * t) • g) (fun t => exp (μ * t) • w) ↔ (A - μ • (1 : Matrix (Fin n) (Fin n) ℝ)) *ᵥ w = -g) ∧
      ((A - μ • (1 : Matrix (Fin n) (Fin n) ℝ)).det ≠ 0 → ∃! w, (A - μ • (1 : Matrix (Fin n) (Fin n) ℝ)) *ᵥ w = -g) := by
  constructor
  · intro w
    have e : (A - μ • (1 : Matrix (Fin n) (Fin n) ℝ)) *ᵥ w = -g ↔ μ • w = A *ᵥ w + g := by
      rw [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, eq_neg_iff_add_eq_zero, ← sub_eq_zero (a := μ • w)]
      constructor <;> intro h
      · rw [← neg_eq_zero, ← h]; module
      · rw [← neg_eq_zero, ← h]; module
    rw [e]
    constructor
    · intro h
      have := ((hexp μ 0).smul_const w).unique (h 0)
      simpa using this
    · intro h t
      exact ((hexp μ t).smul_const w).congr_deriv (by rw [Matrix.mulVec_smul, ← smul_add, ← h, smul_smul, mul_comm])
  · intro hd
    obtain ⟨w, hw, hu⟩ := (ravnovesje hd g).1
    exact ⟨w, eq_neg_of_add_eq_zero_left hw, fun y hy => hu y (by simp only; rw [hy]; simp)⟩

example := (eksponentna_desna (1 : Matrix (Fin 1) (Fin 1) ℝ) 0 0).2 (by simp)

/-- Variacija konstant: iz Φ' = AΦ in ΦC' = f sledi, da ΦC reši nehomogeni sistem (in obratno).
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#variacija
besedilo: »Nastavek $\Phi(t)\vec C(t)$ da $\Phi'\vec C + \Phi\vec C\,' = A\Phi\vec C + \vec f$. Ker je $\Phi' = A\Phi$, ostane $\Phi\vec C\,' = \vec f$« -/
theorem variacija {n : ℕ} {I : Set ℝ} {A Φ : ℝ → Matrix (Fin n) (Fin n) ℝ} {f C C' : ℝ → Fin n → ℝ} (hΦ : ∀ t ∈ I, ∀ i j, HasDerivAt (fun t => Φ t i j) ((A t * Φ t) i j) t)
    (hC : ∀ t ∈ I, HasDerivAt C (C' t) t) :
    (∀ t ∈ I, HasDerivAt (fun t => Φ t *ᵥ C t) ((A t * Φ t) *ᵥ C t + Φ t *ᵥ C' t) t) ∧ (Res I A f (fun t => Φ t *ᵥ C t) ↔ ∀ t ∈ I, Φ t *ᵥ C' t = f t) := by
  have h : ∀ t ∈ I, HasDerivAt (fun t => Φ t *ᵥ C t) ((A t * Φ t) *ᵥ C t + Φ t *ᵥ C' t) t := fun t ht => by
    rw [hasDerivAt_pi]; intro i
    simp only [Matrix.mulVec, dotProduct, Pi.add_apply, ← Finset.sum_add_distrib]
    exact HasDerivAt.fun_sum fun j _ => (hΦ t ht i j).mul (hasDerivAt_pi.1 (hC t ht) j)
  refine ⟨h, forall₂_congr fun t ht => ⟨fun k => ?_, fun k => (h t ht).congr_deriv (by rw [k, Matrix.mulVec_mulVec])⟩⟩
  have := (h t ht).unique k
  rw [Matrix.mulVec_mulVec] at this
  exact add_left_cancel this

example := variacija (n := 1) (I := univ) (A := fun _ => 0) (Φ := fun _ => 0) (f := fun _ => 0) (C := fun _ => 0) (C' := fun _ => 0) (fun t _ _ _ => by simpa using hasDerivAt_const t (0 : ℝ))
  (fun t _ => hasDerivAt_const t _)

/-- Formula x_p = Φ ∫ Φ⁻¹ f da rešitev, ki je v t₀ enaka 0.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#variacija-formula
besedilo: »$$\vec x_p = \Phi(t)\int \Phi^{-1}(t)\vec f(t)\,dt.$$« -/
theorem variacija_formula {n : ℕ} {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {A Φ : ℝ → Matrix (Fin n) (Fin n) ℝ} {f : ℝ → Fin n → ℝ}
    (hΦ : ∀ t ∈ I, ∀ i j, HasDerivAt (fun t => Φ t i j) ((A t * Φ t) i j) t) (hd : ∀ t ∈ I, (Φ t).det ≠ 0) (hf : ∀ i, ContinuousOn (fun t => f t i) I) {t₀ : ℝ} (h0 : t₀ ∈ I) :
    Res I A f (fun t => Φ t *ᵥ ∫ s in t₀..t, (Φ s)⁻¹ *ᵥ f s) := by
  have c1 : ContinuousOn Φ I := continuousOn_pi.2 fun i => continuousOn_pi.2 fun j => fun t ht => (hΦ t ht i j).continuousAt.continuousWithinAt
  have c2 : ContinuousOn (fun s => (Φ s)⁻¹ *ᵥ f s) I := by
    have c3 : ContinuousOn (fun s => (Φ s)⁻¹) I := fun t ht => by
      simp only [Matrix.inv_def, Ring.inverse_eq_inv']
      exact ((continuous_id.matrix_det.comp_continuousOn c1 t ht).inv₀ (hd t ht)).smul (continuous_id.matrix_adjugate.comp_continuousOn c1 t ht)
    refine continuousOn_pi.2 fun i => ?_
    simp only [Matrix.mulVec, dotProduct]
    exact continuousOn_finsetSum _ fun j _ => (continuousOn_pi.1 (continuousOn_pi.1 c3 i) j).mul (hf j)
  refine (variacija hΦ (C' := fun s => (Φ s)⁻¹ *ᵥ f s) (primitivna hI hc c2 h0)).2.2 fun t ht => ?_
  rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.2 (hd t ht)), Matrix.one_mulVec]

example := variacija_formula (n := 1) isOpen_univ isPreconnected_univ (A := fun _ => 0) (Φ := fun _ => 1) (f := fun _ => 0) (fun t _ i j => by simpa using hasDerivAt_const t ((1 : Matrix (Fin 1) (Fin 1) ℝ) i j))
  (by simp) (fun _ => continuousOn_const) (mem_univ 0)

/-! ## Razlaga 9: stabilnost -/

/-- Odvodi komponente rešitve x' = Ax so (Aᵏx)ᵢ.
pomozno -/
theorem odvodi {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} {x : ℝ → Fin n → ℝ} (h : ResK A (fun _ => 0) x) (i : Fin n) (k : ℕ) :
    iteratedDeriv k (fun t => x t i) = fun t => (A ^ k *ᵥ x t) i := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [iteratedDeriv_succ, ih]
    ext t
    have : HasDerivAt (fun t => (A ^ k *ᵥ x t) i) ((A ^ k *ᵥ (A *ᵥ x t)) i) t := by
      show HasDerivAt (fun t => ∑ j, (A ^ k) i j * x t j) (∑ j, (A ^ k) i j * (A *ᵥ x t) j) t
      exact HasDerivAt.fun_sum fun j _ => ((hasDerivAt_pi.1 (h t) j).const_mul _).congr_deriv (by simp)
    rw [this.deriv, Matrix.mulVec_mulVec, ← pow_succ]

/-- Asimptotska stabilnost: vse rešitve x' = Ax gredo proti 0 natanko tedaj, ko imajo vse (kompleksne) lastne vrednosti negativen realni del.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#stabilnost
besedilo: »Ravnovesje $\vec 0$ homogenega sistema s konstantno matriko je **asimptotsko stabilno**, če gredo vse rešitve proti njemu. To velja natanko tedaj, ko imajo vse lastne vrednosti negativen realni del.« -/
theorem stabilnost_sistema {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : (∀ x, ResK A (fun _ => 0) x → Tendsto x atTop (𝓝 0)) ↔
    ∀ z : ℂ, (∃ v : Fin n → ℂ, v ≠ 0 ∧ A.map (algebraMap ℝ ℂ) *ᵥ v = z • v) → z.re < 0 := by
  constructor
  · rintro h z ⟨v, hv, e⟩
    by_contra hz
    push Not at hz
    obtain ⟨i, hi⟩ : ∃ i, v i ≠ 0 := by by_contra k; push Not at k; exact hv (funext k)
    have hE : ∀ t : ℝ, HasDerivAt (fun t : ℝ => Complex.exp (z * t)) (z * Complex.exp (z * t)) t := fun t => by
      have h1 : HasDerivAt (fun t : ℝ => (t : ℂ)) 1 t := by simpa using (hasDerivAt_id' t).ofReal_comp
      exact ((h1.const_mul z).cexp).congr_deriv (by ring)
    have key : ∀ T : ℂ →L[ℝ] ℝ, ResK A (fun _ => 0) (fun t j => T (v j * Complex.exp (z * t))) := fun T t => by
      rw [hasDerivAt_pi]; intro j
      refine (T.hasFDerivAt.comp_hasDerivAt t ((hE t).const_mul (v j))).congr_deriv ?_
      have e2 : v j * (z * Complex.exp (z * t)) = ∑ k, A j k • (v k * Complex.exp (z * t)) := by
        have := congrFun e j
        simp only [Matrix.mulVec, dotProduct, Matrix.map_apply, Complex.coe_algebraMap, Pi.smul_apply, smul_eq_mul] at this
        rw [show v j * (z * Complex.exp (z * t)) = (z * v j) * Complex.exp (z * t) by ring, ← this, Finset.sum_mul]
        exact Finset.sum_congr rfl fun k _ => by rw [Complex.real_smul]; ring
      rw [e2, map_sum]
      simp only [map_smul, smul_eq_mul, Matrix.mulVec, dotProduct, Pi.add_apply, Pi.zero_apply, add_zero]
    have k1 := (tendsto_pi_nhds.1 (h _ (key Complex.reCLM)) i).pow 2
    have k2 := (tendsto_pi_nhds.1 (h _ (key Complex.imCLM)) i).pow 2
    have k3 := k1.add k2
    have k4 : ∀ᶠ t : ℝ in atTop, ‖v i‖ ^ 2 ≤ Complex.reCLM (v i * Complex.exp (z * t)) ^ 2 + Complex.imCLM (v i * Complex.exp (z * t)) ^ 2 := by
      filter_upwards [eventually_ge_atTop 0] with t ht
      have e3 : Complex.reCLM (v i * Complex.exp (z * t)) ^ 2 + Complex.imCLM (v i * Complex.exp (z * t)) ^ 2 = ‖v i * Complex.exp (z * t)‖ ^ 2 := by
        rw [Complex.sq_norm, Complex.normSq_apply, Complex.reCLM_apply, Complex.imCLM_apply]; ring
      rw [e3, norm_mul, mul_pow, Complex.norm_exp]
      have : 1 ≤ exp (z * t).re := one_le_exp (by simpa using mul_nonneg hz ht)
      exact le_mul_of_one_le_right (by positivity) (one_le_pow₀ this)
    have := ge_of_tendsto k3 k4
    have hp : 0 < ‖v i‖ ^ 2 := by positivity
    simp at this
    exact hi this
  · intro h x hx
    rw [tendsto_pi_nhds]; intro i
    have hn : 0 < n := i.pos
    set P := A.charpoly
    have hP : P.natDegree = n := A.charpoly_natDegree_eq_dim.trans (Fintype.card_fin n)
    have hm : P.Monic := A.charpoly_monic
    have hl : P.coeff n = 1 := by have := hm.coeff_natDegree; rwa [hP] at this
    have hE : Enacba univ (fun (j : Fin n) _ => P.coeff j) (fun _ => 0) (fun t => x t i) := by
      refine ⟨fun k _ t _ => ?_, fun t _ => ?_⟩
      · have e := odvodi hx i k
        have hd : DifferentiableAt ℝ x t := (hx t).differentiableAt
        rw [e]
        simp only [Matrix.mulVec, dotProduct]
        exact DifferentiableAt.fun_sum fun j _ => ((differentiableAt_pi.1 hd) j).const_mul _
      · have hc : Polynomial.aeval A P = 0 := Matrix.aeval_self_charpoly A
        rw [Polynomial.aeval_eq_sum_range, hP, Finset.sum_range_succ] at hc
        rw [hl, one_smul] at hc
        have := congrFun (congrArg (· *ᵥ x t) hc) i
        simp only [Matrix.add_mulVec, Matrix.sum_mulVec, Matrix.smul_mulVec, Matrix.zero_mulVec, Pi.add_apply, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply] at this
        simp only [odvodi hx i]
        rw [Finset.sum_range] at this
        linarith
    refine (stabilnost hn fun j : Fin n => P.coeff j).2 (fun z hz => h z ?_) _ hE
    have e : (A.map (algebraMap ℝ ℂ)).charpoly.eval z = z ^ n + ∑ j : Fin n, ((P.coeff j : ℝ) : ℂ) * z ^ (j : ℕ) := by
      rw [Matrix.charpoly_map, Polynomial.eval_map, Polynomial.eval₂_eq_sum_range, hP, Finset.sum_range_succ, show A.charpoly.coeff n = 1 from hl, Finset.sum_range, map_one, one_mul, add_comm]
      rfl
    rw [← e, Matrix.eval_charpoly] at hz
    obtain ⟨v, hv, h2⟩ := Matrix.exists_mulVec_eq_zero_iff.2 hz
    refine ⟨v, hv, ?_⟩
    rw [Matrix.sub_mulVec, sub_eq_zero] at h2
    rw [← h2]; ext j; simp [Matrix.mulVec_diagonal]

example := (stabilnost_sistema (-1 : Matrix (Fin 1) (Fin 1) ℝ)).2 (fun z ⟨v, hv, h⟩ => by
  have h0 : v 0 ≠ 0 := fun e => hv (funext fun i => by rw [Subsingleton.elim i 0, e]; rfl)
  have h1 := congrFun h 0
  simp [Matrix.mulVec, dotProduct] at h1
  have : z = -1 := mul_right_cancel₀ h0 (by rw [← h1]; ring)
  rw [this]; simp) (fun _ => 0) (resK.2 (nic _ _))

/-- Lastne vrednosti 2 × 2 v ℂ.
pomozno -/
theorem last2C (a b c d : ℝ) (z : ℂ) : (∃ v : Fin 2 → ℂ, v ≠ 0 ∧ (!![a, b; c, d] : Matrix (Fin 2) (Fin 2) ℝ).map (algebraMap ℝ ℂ) *ᵥ v = z • v) ↔
    z ^ 2 + ((-(a + d) : ℝ) : ℂ) * z + ((a * d - b * c : ℝ) : ℂ) = 0 := by
  have e : ∀ v : Fin 2 → ℂ, (!![a, b; c, d] : Matrix (Fin 2) (Fin 2) ℝ).map (algebraMap ℝ ℂ) *ᵥ v = z • v ↔
      ((!![a, b; c, d] : Matrix (Fin 2) (Fin 2) ℝ).map (algebraMap ℝ ℂ) - z • (1 : Matrix (Fin 2) (Fin 2) ℂ)) *ᵥ v = 0 := fun v => by
    rw [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, sub_eq_zero]
  simp only [e]
  rw [Matrix.exists_mulVec_eq_zero_iff]
  have : ((!![a, b; c, d] : Matrix (Fin 2) (Fin 2) ℝ).map (algebraMap ℝ ℂ) - z • (1 : Matrix (Fin 2) (Fin 2) ℂ)).det = z ^ 2 + ((-(a + d) : ℝ) : ℂ) * z + ((a * d - b * c : ℝ) : ℂ) := by
    simp [Matrix.det_fin_two]; ring
  rw [this]

/-- Stabilnost 2 × 2: sled < 0 in determinanta > 0.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#stabilnost-2
besedilo: »Za $2 \times 2$ je pogoj preprost: sled $< 0$ in determinanta $> 0$.« -/
theorem stabilnost_2 (a b c d : ℝ) : (∀ x, ResK !![a, b; c, d] (fun _ => 0) x → Tendsto x atTop (𝓝 0)) ↔
    (!![a, b; c, d] : Matrix (Fin 2) (Fin 2) ℝ).trace < 0 ∧ 0 < (!![a, b; c, d] : Matrix (Fin 2) (Fin 2) ℝ).det := by
  rw [stabilnost_sistema, Matrix.trace_fin_two_of, Matrix.det_fin_two_of]
  simp only [last2C]
  rw [hurwitz2]
  constructor <;> rintro ⟨h1, h2⟩ <;> exact ⟨by linarith, h2⟩

example := (stabilnost_2 (-1) 0 0 (-1)).2 (by rw [Matrix.trace_fin_two_of, Matrix.det_fin_two_of]; norm_num) (fun _ => 0) (resK.2 (nic _ _))

/-- Stabilnost 2 × 2 po komponentah.
pomozno -/
theorem stab2 {a b c d : ℝ} (h1 : a + d < 0) (h2 : 0 < a * d - b * c) {x y : ℝ → ℝ} (h : S2 a b c d (fun _ => 0) (fun _ => 0) x y) :
    Tendsto x atTop (𝓝 0) ∧ Tendsto y atTop (𝓝 0) := by
  have k := (stabilnost_2 a b c d).2 (by rw [Matrix.trace_fin_two_of, Matrix.det_fin_two_of]; exact ⟨h1, h2⟩) (fun t => ![x t, y t]) (by
    exact fun t => (s2.1 h t).congr_deriv (by ext i; fin_cases i <;> simp))
  have k := tendsto_pi_nhds.1 k
  exact ⟨by simpa using k 0, by simpa using k 1⟩

/-- Podjetji: determinanta −3 je negativna, zato kljub negativni sledi ni stabilnosti; na diagonali sta −1, lastna vrednost pa 1.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#uvod-sedlo
besedilo: »Ker je determinanta $-3$ negativna, negativna sled ne pomaga.« -/
theorem uvod_sedlo : ¬(∀ x, ResK !![-1, 2; 2, -1] (fun _ => 0) x → Tendsto x atTop (𝓝 0)) ∧ !![-1, 2; 2, -1] *ᵥ ![(1 : ℝ), 1] = (1 : ℝ) • ![(1 : ℝ), 1] := by
  constructor
  · rw [stabilnost_2, Matrix.trace_fin_two_of, Matrix.det_fin_two_of]; norm_num
  · ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> norm_num

/-- Matrika 2 × 2 s sledjo 0 in determinanto β² > 0 ima lastni vrednosti ±iβ, vsaka rešitev sistema pa periodo 2π/β (sklenjena krivulja).
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#sredisce
besedilo: »Pri središču so trajektorije sklenjene krivulje.« -/
theorem sredisce {a b c d β : ℝ} (hβ : 0 < β) (hs : a + d = 0) (hd : a * d - b * c = β ^ 2) :
    (∀ z : ℂ, (∃ v : Fin 2 → ℂ, v ≠ 0 ∧ (!![a, b; c, d] : Matrix (Fin 2) (Fin 2) ℝ).map (algebraMap ℝ ℂ) *ᵥ v = z • v) ↔ z = Complex.I * β ∨ z = -(Complex.I * β)) ∧
    ∀ x y, S2 a b c d (fun _ => 0) (fun _ => 0) x y → ∀ t, x (t + 2 * π / β) = x t ∧ y (t + 2 * π / β) = y t := by
  refine ⟨fun z => ?_, fun x y h t => ?_⟩
  · rw [last2C, hs, hd, ← sub_eq_zero (a := z) (b := Complex.I * β), ← add_eq_zero_iff_eq_neg, ← mul_eq_zero]
    refine Eq.congr_left ?_
    push_cast
    linear_combination (β : ℂ) ^ 2 * Complex.I_sq
  · have ed : d = -a := by linarith
    subst ed
    have e := (zac2 (X := fun t => x 0 * cos (β * t) + (a * x 0 + b * y 0) / β * sin (β * t)) (Y := fun t => y 0 * cos (β * t) + (c * x 0 + -a * y 0) / β * sin (β * t)) (fun t =>
      ⟨(((hcos β t).const_mul _).add ((hsin β t).const_mul _)).congr_deriv (by field_simp; linear_combination (x 0 * sin (β * t)) * hd),
        (((hcos β t).const_mul _).add ((hsin β t).const_mul _)).congr_deriv (by field_simp; linear_combination (y 0 * sin (β * t)) * hd)⟩)
      (by simp) (by simp) x y).1 ⟨h, rfl, rfl⟩
    have k : β * (t + 2 * π / β) = β * t + 2 * π := by field_simp
    constructor
    · rw [congrFun e.1 (t + 2 * π / β), congrFun e.1 t]; simp only [k, cos_add_two_pi, sin_add_two_pi]
    · rw [congrFun e.2 (t + 2 * π / β), congrFun e.2 t]; simp only [k, cos_add_two_pi, sin_add_two_pi]

example := (sredisce (a := 0) (b := 1) (c := -1) (d := 0) one_pos (by norm_num) (by norm_num)).2 (fun t => cos (1 * t)) (fun t => -1 * sin (1 * t))
  (fun t => ⟨(hcos 1 t).congr_deriv (by ring), ((hsin 1 t).const_mul (-1)).congr_deriv (by ring)⟩) 0

/-- Periodična funkcija, ki gre proti 0, je povsod 0.
pomozno -/
theorem per_nic {f : ℝ → ℝ} {T : ℝ} (hT : 0 < T) (h : ∀ t, f (t + T) = f t) (hl : Tendsto f atTop (𝓝 0)) (t : ℝ) : f t = 0 := by
  have k : ∀ n : ℕ, f (t + n * T) = f t := fun n => by
    induction n with
    | zero => simp
    | succ n ih => rw [← ih, ← h (t + n * T)]; congr 1; push_cast; ring
  have ht : Tendsto (fun n : ℕ => t + n * T) atTop atTop := tendsto_atTop_add_const_left _ _ (tendsto_natCast_atTop_atTop.atTop_mul_const hT)
  exact tendsto_nhds_unique (tendsto_const_nhds.congr fun n => (k n).symm) (hl.comp ht)

/-- Zakaj sled in determinanta: vsota in produkt lastnih vrednosti.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#sled-determinanta
besedilo: »Pri $2 \times 2$ je sled vsota, determinanta pa produkt lastnih vrednosti.« -/
theorem sled_determinanta : (∀ a b c d l m : ℝ, (∀ x : ℝ, x ^ 2 - (a + d) * x + (a * d - b * c) = (x - l) * (x - m)) → a + d = l + m ∧ a * d - b * c = l * m) ∧
    (∀ l m : ℝ, (l < 0 ∧ m < 0) ↔ l + m < 0 ∧ 0 < l * m) ∧ ∀ α β : ℝ, ((α : ℂ) + Complex.I * β) * (α - Complex.I * β) = ((α ^ 2 + β ^ 2 : ℝ) : ℂ) ∧
      ((α : ℂ) + Complex.I * β) + (α - Complex.I * β) = ((2 * α : ℝ) : ℂ) ∧ (β ≠ 0 → 0 < α ^ 2 + β ^ 2) := by
  refine ⟨fun a b c d l m h => ?_, fun l m => ⟨fun ⟨h1, h2⟩ => ⟨by linarith, mul_pos_of_neg_of_neg h1 h2⟩, fun ⟨h1, h2⟩ => ?_⟩, fun α β => ⟨?_, by push_cast; ring, fun h => by positivity⟩⟩
  · have h0 := h 0
    have h1 := h 1
    constructor <;> linarith
  · rcases mul_pos_iff.1 h2 with ⟨h3, h4⟩ | h3
    · linarith
    · exact h3
  · push_cast; linear_combination (-(β : ℂ) ^ 2) * Complex.I_sq

example := sled_determinanta.1 1 0 0 1 1 1 (fun x => by ring)

/-! ## Primer 1 -/

/-- Koraka 1 in 2: deljenje z maso in prevedba.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#p1-prevedba
besedilo: »Dobimo $x_1' = x_2$ in $x_2' = -300x_1 - 40x_2 + 15$.« -/
theorem p1_prevedba (y : ℝ → ℝ) : (Differentiable ℝ y ∧ Differentiable ℝ (deriv y) ∧ ∀ t, 2 * deriv (deriv y) t + 80 * deriv y t + 600 * y t = 30) ↔
    ∃ v : ℝ → ℝ, ∀ t, HasDerivAt y (v t) t ∧ HasDerivAt v (-300 * y t - 40 * v t + 15) t := by
  constructor
  · rintro ⟨h1, h2, h3⟩
    exact ⟨deriv y, fun t => ⟨(h1 t).hasDerivAt, (h2 t).hasDerivAt.congr_deriv (by linarith [h3 t])⟩⟩
  · rintro ⟨v, h⟩
    obtain rfl : deriv y = v := funext fun t => (h t).1.deriv
    exact ⟨fun t => (h t).1.differentiableAt, fun t => (h t).2.differentiableAt, fun t => by rw [(h t).2.deriv]; ring⟩

/-- Korak 4: lastni vrednosti −10 in −30.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#p1-lastne
besedilo: »$$\begin{aligned} & \lambda^2 + 40\lambda + 300 \\ & = (\lambda+10)(\lambda+30). \end{aligned}$$ Lastni vrednosti sta $-10\,\mathrm{s^{-1}}$ in $-30\,\mathrm{s^{-1}}$.« -/
theorem p1_lastne (l : ℝ) : (!![0, 1; -300, -40] - l • (1 : Matrix (Fin 2) (Fin 2) ℝ)).det = l ^ 2 + 40 * l + 300 ∧ l ^ 2 + 40 * l + 300 = (l + 10) * (l + 30) ∧
    (l ^ 2 + 40 * l + 300 = 0 ↔ l = -10 ∨ l = -30) := by
  have e : l ^ 2 + 40 * l + 300 = (l + 10) * (l + 30) := by ring
  exact ⟨by rw [karakteristicna.2]; ring, e, by rw [e, mul_eq_zero, add_eq_zero_iff_eq_neg, add_eq_zero_iff_eq_neg]⟩

/-- Korak 5: ravnovesje.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#p1-ravnovesje
besedilo: »V ravnovesju sta oba odvoda nič: $x_2 = 0$ in $x_1 = \frac{15}{300} = 0{,}05\,\mathrm{m}$.« -/
theorem p1_ravnovesje (x₁ x₂ : ℝ) : (x₂ = 0 ∧ -300 * x₁ - 40 * x₂ + 15 = 0 ↔ x₂ = 0 ∧ x₁ = 15 / 300) ∧ (15 : ℝ) / 300 = 0.05 := by
  refine ⟨⟨fun ⟨h1, h2⟩ => ⟨h1, by rw [h1] at h2; linarith⟩, fun ⟨h1, h2⟩ => ⟨h1, by rw [h1, h2]; norm_num⟩⟩, by norm_num⟩

/-- Koraka 3 in 6: z začetkom (0,02; 0) se masa ves čas veča proti 0,05 m, brez nihanja.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#p1-odgovor
besedilo: »masa se brez nihanja (realni negativni lastni vrednosti, stabilen vozel) približa legi $5\,\mathrm{cm}$.« -/
theorem p1_odgovor (y v : ℝ → ℝ) (h : ∀ t, HasDerivAt y (v t) t ∧ HasDerivAt v (-300 * y t - 40 * v t + 15) t) (h0 : y 0 = 0.02) (h1 : v 0 = 0) :
    (∀ t, y t = 0.05 - 0.045 * exp (-10 * t) + 0.015 * exp (-30 * t)) ∧ Tendsto y atTop (𝓝 0.05) ∧ ∀ t, 0 < t → 0 < v t := by
  have k : S2 0 1 (-300) (-40) (fun _ => 0) (fun _ => 15) (fun t => 0.05 - 0.045 * exp (-10 * t) + 0.015 * exp (-30 * t)) (fun t => 0.45 * exp (-10 * t) - 0.45 * exp (-30 * t)) := fun t =>
    ⟨((((hexp (-10) t).const_mul 0.045).const_sub 0.05).add ((hexp (-30) t).const_mul 0.015)).congr_deriv (by ring),
      (((hexp (-10) t).const_mul 0.45).sub ((hexp (-30) t).const_mul 0.45)).congr_deriv (by ring)⟩
  have e := (zac2 k (p := 0.02) (q := 0) (by norm_num) (by norm_num) y v).1 ⟨fun t => ⟨(h t).1.congr_deriv (by ring), (h t).2.congr_deriv (by ring)⟩, h0, h1⟩
  refine ⟨fun t => congrFun e.1 t, ?_, fun t ht => ?_⟩
  · have := (((lim0 (show (-10 : ℝ) < 0 by norm_num)).const_mul 0.045).const_sub 0.05).add ((lim0 (show (-30 : ℝ) < 0 by norm_num)).const_mul 0.015)
    rw [e.1]; simpa using this
  · rw [congrFun e.2 t]
    have : exp (-30 * t) < exp (-10 * t) := exp_lt_exp.2 (by linarith)
    linarith

example := p1_odgovor (fun t => 0.05 - 0.045 * exp (-10 * t) + 0.015 * exp (-30 * t)) (fun t => 0.45 * exp (-10 * t) - 0.45 * exp (-30 * t))
  (fun t => ⟨((((hexp (-10) t).const_mul 0.045).const_sub 0.05).add ((hexp (-30) t).const_mul 0.015)).congr_deriv (by ring),
    (((hexp (-10) t).const_mul 0.45).sub ((hexp (-30) t).const_mul 0.45)).congr_deriv (by ring)⟩) (by norm_num) (by norm_num)

/-! ## Primer 2 -/

/-- Koraka 1 in 2: masni bilanci.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#p2-bilanca
besedilo: »$$\begin{aligned} 1000c_1' = {} & 2000 \cdot 5 \\ & + 1000c_2 \\ & - 3000c_1, \end{aligned}$$ torej $c_1' = -3c_1 + c_2 + 10$.« -/
theorem p2_bilanca (c₁ c₂ d₁ d₂ : ℝ) : (1000 * d₁ = 2000 * 5 + 1000 * c₂ - 3000 * c₁ ↔ d₁ = -3 * c₁ + c₂ + 10) ∧
    (1500 * d₂ = 3000 * c₁ - 3000 * c₂ + 6000 ↔ d₂ = 2 * c₁ - 2 * c₂ + 4) := by
  constructor <;> constructor <;> intro h <;> linarith

/-- Korak 3: ravnovesje (6, 8).
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#p2-ravnovesje
besedilo: »iz druge enačbe je $c_2 = c_1 + 2$, iz prve $2c_1 = 12$. Dobimo $c_1^* = 6$ in $c_2^* = 8$.« -/
theorem p2_ravnovesje (x y : ℝ) : (2 * x - 2 * y + 4 = 0 ↔ y = x + 2) ∧ (-3 * x + (x + 2) + 10 = 0 ↔ 2 * x = 12) ∧ (-3 * x + y + 10 = 0 ∧ 2 * x - 2 * y + 4 = 0 ↔ x = 6 ∧ y = 8) := by
  refine ⟨?_, ?_, fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, by rintro ⟨rfl, rfl⟩; norm_num⟩ <;> constructor <;> intro h <;> linarith

/-- Korak 4: lastni vrednosti −1 in −4.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#p2-lastne
besedilo: »$$\begin{aligned} & \lambda^2 + 5\lambda + 4 \\ & = (\lambda+1)(\lambda+4). \end{aligned}$$« -/
theorem p2_lastne (l : ℝ) : (!![-3, 1; 2, -2] - l • (1 : Matrix (Fin 2) (Fin 2) ℝ)).det = l ^ 2 + 5 * l + 4 ∧ l ^ 2 + 5 * l + 4 = (l + 1) * (l + 4) ∧ (l ^ 2 + 5 * l + 4 = 0 ↔ l = -1 ∨ l = -4) := by
  have e : l ^ 2 + 5 * l + 4 = (l + 1) * (l + 4) := by ring
  exact ⟨by rw [karakteristicna.2]; ring, e, by rw [e, mul_eq_zero, add_eq_zero_iff_eq_neg, add_eq_zero_iff_eq_neg]⟩

/-- Korak 5: lastna vektorja (1, 2) in (1, −1).
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#p2-vektorja
besedilo: »Za $\lambda = -1$: $-2v_1 + v_2 = 0$, vektor $(1, 2)$. Za $\lambda = -4$: $v_1 + v_2 = 0$, vektor $(1, -1)$.« -/
theorem p2_vektorja (v₁ v₂ : ℝ) : (!![-3, 1; 2, -2] *ᵥ ![v₁, v₂] = (-1 : ℝ) • ![v₁, v₂] ↔ -2 * v₁ + v₂ = 0) ∧ (!![-3, 1; 2, -2] *ᵥ ![v₁, v₂] = (-4 : ℝ) • ![v₁, v₂] ↔ v₁ + v₂ = 0) ∧
    -2 * (1 : ℝ) + 2 = 0 ∧ (1 : ℝ) + -1 = 0 := by
  refine ⟨?_, ?_, by norm_num, by norm_num⟩ <;> rw [funext_iff, Fin.forall_fin_two] <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]
  · exact ⟨fun h => by linarith [h.1], fun h => ⟨by linarith, by linarith⟩⟩
  · exact ⟨fun h => by linarith [h.1], fun h => ⟨by linarith, by linarith⟩⟩

/-- Korak 6: razstavitev odmika in edina rešitev.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#p2-resitev
besedilo: »Zato je $c_1 = 6 + e^{-t} + 2e^{-4t}$ in $c_2 = 8 + 2e^{-t} - 2e^{-4t}$.« -/
theorem p2_resitev (x y : ℝ → ℝ) : ((3, 0) : ℝ × ℝ) = (1 : ℝ) • (1, 2) + (2 : ℝ) • (1, -1) ∧ ((S2 (-3) 1 2 (-2) (fun _ => 10) (fun _ => 4) x y ∧ x 0 = 9 ∧ y 0 = 8) ↔
    (x = fun t => 6 + exp (-t) + 2 * exp (-4 * t)) ∧ y = fun t => 8 + 2 * exp (-t) - 2 * exp (-4 * t)) :=
  ⟨by norm_num, zac2 (X := fun t => 6 + exp (-t) + 2 * exp (-4 * t)) (Y := fun t => 8 + 2 * exp (-t) - 2 * exp (-4 * t)) (fun t => ⟨(((hexpn t).const_add 6).add ((hexp (-4) t).const_mul 2)).congr_deriv (by ring),
    ((((hexpn t).const_mul 2).const_add 8).sub ((hexp (-4) t).const_mul 2)).congr_deriv (by ring)⟩) (by norm_num) (by norm_num) x y⟩

/-- Korak 7: vrh c₂ pri t = ln 4/3 ≈ 0,462 dneva (okoli 11 ur) z vrednostjo ≈ 8,94.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#p2-vrh
besedilo: »$c_2' = -2e^{-t} + 8e^{-4t} = 0$ da $e^{3t} = 4$, torej $t = \frac{\ln 4}{3} \approx 0{,}462$ dneva, približno $11$ ur. Takrat je $c_2 \approx 8{,}94\,\mathrm{g/m^3}$.« -/
theorem p2_vrh : (∀ t, HasDerivAt (fun t => 8 + 2 * exp (-t) - 2 * exp (-4 * t)) (-2 * exp (-t) + 8 * exp (-4 * t)) t) ∧ (∀ t, -2 * exp (-t) + 8 * exp (-4 * t) = 0 ↔ exp (3 * t) = 4) ∧
    (∀ t, exp (3 * t) = 4 ↔ t = log 4 / 3) ∧ |log 4 / 3 - 0.462| < 0.0005 ∧ |24 * (log 4 / 3) - 11| < 0.5 ∧
    |8 + 2 * exp (-(log 4 / 3)) - 2 * exp (-4 * (log 4 / 3)) - 8.94| < 0.005 ∧
    ∀ t, 8 + 2 * exp (-t) - 2 * exp (-4 * t) ≤ 8 + 2 * exp (-(log 4 / 3)) - 2 * exp (-4 * (log 4 / 3)) := by
  have l4 : log 4 = 2 * log 2 := by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, log_pow]; norm_num
  have a := log_two_gt_d9
  have b := log_two_lt_d9
  have p4 : ∀ t : ℝ, exp (-4 * t) = exp (-t) ^ 4 := fun t => by rw [← exp_nat_mul]; congr 1; push_cast; ring
  set r := exp (-(log 4 / 3)) with hr
  have hr0 : 0 < r := exp_pos _
  have hr3 : r ^ 3 = 1 / 4 := by rw [hr, ← exp_nat_mul, show ((3 : ℕ) : ℝ) * -(log 4 / 3) = -log 4 by push_cast; ring, Real.exp_neg, exp_log (by norm_num)]; norm_num
  have r1 : 0.6299 < r := lt_of_pow_lt_pow_left₀ 3 hr0.le (by rw [hr3]; norm_num)
  have r2 : r < 0.63 := lt_of_pow_lt_pow_left₀ 3 (by norm_num) (by rw [hr3]; norm_num)
  have r4 : r ^ 4 = r / 4 := by rw [show r ^ 4 = r * r ^ 3 by ring, hr3]; ring
  refine ⟨fun t => ((((hexpn t).const_mul 2).const_add 8).sub ((hexp (-4) t).const_mul 2)).congr_deriv (by ring), fun t => ?_, fun t => ?_, ?_, ?_, ?_, fun t => ?_⟩
  · have e : -2 * exp (-t) + 8 * exp (-4 * t) = 2 * exp (-4 * t) * (4 - exp (3 * t)) := by
      rw [mul_sub, mul_assoc 2 (exp (-4 * t)) (exp (3 * t)), ← exp_add, show -4 * t + 3 * t = -t by ring]; ring
    rw [e, mul_eq_zero, or_iff_right (by positivity), sub_eq_zero, eq_comm]
  · rw [← exp_log (show (0 : ℝ) < 4 by norm_num), exp_eq_exp, exp_log (by norm_num)]
    constructor <;> intro h <;> linarith
  · rw [l4]; exact meja (by norm_num at *; linarith) (by norm_num at *; linarith)
  · rw [l4]; exact meja (by norm_num at *; linarith) (by norm_num at *; linarith)
  · rw [p4, ← hr, r4]; norm_num at *; exact meja (by linarith) (by linarith)
  · rw [p4, p4, ← hr, r4]
    set q := exp (-t)
    have hq : 0 < q := exp_pos _
    have e : 8 + 2 * r - 2 * (r / 4) - (8 + 2 * q - 2 * q ^ 4) = 2 * ((q - r) ^ 2 * (q ^ 2 + 2 * q * r + 3 * r ^ 2)) := by
      have : r ^ 4 = r / 4 := r4
      linear_combination 8 * q * hr3 - 6 * this
    have : 0 ≤ (q - r) ^ 2 * (q ^ 2 + 2 * q * r + 3 * r ^ 2) := by positivity
    linarith

/-- Korak 8: koncentraciji gresta proti 6 in 8.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#p2-odgovor
besedilo: »Odgovor: koncentraciji se vrneta na $6$ in $8\,\mathrm{g/m^3}$.« -/
theorem p2_odgovor : Tendsto (fun t => 6 + exp (-t) + 2 * exp (-4 * t)) atTop (𝓝 6) ∧ Tendsto (fun t => 8 + 2 * exp (-t) - 2 * exp (-4 * t)) atTop (𝓝 8) := by
  have h1 : Tendsto (fun t : ℝ => exp (-t)) atTop (𝓝 0) := tendsto_exp_neg_atTop_nhds_zero
  have h2 := lim0 (show (-4 : ℝ) < 0 by norm_num)
  exact ⟨by simpa using (h1.const_add 6).add (h2.const_mul 2), by simpa using ((h1.const_mul 2).const_add 8).sub (h2.const_mul 2)⟩

/-! ## Primer 3 -/

/-- Korak 1: sled −4, determinanta 5, lastni vrednosti −2 ± i; s hlajenjem stabilno, brez ventila temperatura pobegne.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#p3-lastne
besedilo: »Iz $\lambda^2 + 4\lambda + 5 = 0$ sledi $\lambda = -2 \pm i$. Realni del je negativen, zato je sistem s hlajenjem stabilen.« -/
theorem p3_lastne : ((1 : ℝ) - 5 = -4 ∧ (1 : ℝ) * -5 - -2 * 5 = 5) ∧ (∀ z : ℂ, z ^ 2 + 4 * z + 5 = 0 ↔ z = -2 + Complex.I ∨ z = -2 - Complex.I) ∧
    (∀ x, ResK !![1, -2; 5, -5] (fun _ => 0) x → Tendsto x atTop (𝓝 0)) ∧
    ∀ x : ℝ → ℝ, (∀ t, HasDerivAt x (x t + exp (-2 * t)) t) → x 0 = 3 → Tendsto x atTop atTop := by
  refine ⟨by norm_num, fun z => ?_, ?_, fun x h h0 => ?_⟩
  · have e : z ^ 2 + 4 * z + 5 = (z - (-2 + Complex.I)) * (z - (-2 - Complex.I)) := by linear_combination Complex.I_sq
    rw [e, mul_eq_zero, sub_eq_zero, sub_eq_zero]
  · rw [stabilnost_2, Matrix.trace_fin_two_of, Matrix.det_fin_two_of]; norm_num
  · have hz : ∀ t, HasDerivAt (fun t => (x t + 1 / 3 * exp (-2 * t)) * exp (-t)) 0 t := fun t =>
      (((h t).add ((hexp (-2) t).const_mul (1 / 3))).mul (hexpn t)).congr_deriv (by simp only [Pi.add_apply]; ring)
    have e : ∀ t, x t = 10 / 3 * exp t - 1 / 3 * exp (-2 * t) := fun t => by
      have := is_const_of_deriv_eq_zero (fun t => (hz t).differentiableAt) (fun t => (hz t).deriv) t 0
      simp only [h0, mul_zero, neg_zero, exp_zero] at this
      rw [Real.exp_neg] at this
      field_simp at this ⊢; linarith
    rw [show x = _ from funext e]
    have := (tendsto_exp_atTop.const_mul_atTop (show (0 : ℝ) < 10 / 3 by norm_num)).atTop_add ((lim0 (show (-2 : ℝ) < 0 by norm_num)).const_mul (1 / 3)).neg
    simpa [sub_eq_add_neg] using this

example := p3_lastne.2.2.2 (fun t => 10 / 3 * exp t - 1 / 3 * exp (-2 * t)) (fun t => (((hasDerivAt_exp t).const_mul (10 / 3)).sub ((hexp (-2) t).const_mul (1 / 3))).congr_deriv (by ring)) (by norm_num)

/-- Korak 2: lastni vektor (2, 3 − i).
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#p3-vektor
besedilo: »Lastni vektor za $-2 + i$: iz $(3 - i)v_1 - 2v_2 = 0$ vzamemo $\vec v = (2, 3 - i)$. Torej $\vec p = (2, 3)$ in $\vec q = (0, -1)$.« -/
theorem p3_vektor : (3 - Complex.I) * 2 - 2 * (3 - Complex.I) = 0 ∧ (!![1, -2; 5, -5] : Matrix (Fin 2) (Fin 2) ℝ).map (algebraMap ℝ ℂ) *ᵥ (fun i => ((![2, 3] i : ℝ) : ℂ) + Complex.I * ((![0, -1] i : ℝ) : ℂ)) =
      (((-2 : ℝ) : ℂ) + Complex.I * ((1 : ℝ) : ℂ)) • fun i => ((![2, 3] i : ℝ) : ℂ) + Complex.I * ((![0, -1] i : ℝ) : ℂ) := by
  refine ⟨by ring, ?_⟩
  ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two, Complex.ext_iff] <;> norm_num

example := kompleksni_par p3_vektor.2

/-- Korak 3: realni rešitvi.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#p3-realni
besedilo: »$$\begin{aligned} \vec x_1 = e^{-2t}(& 2\cos t,  \\ & 3\cos t + \sin t) \end{aligned}$$ $$\begin{aligned} \vec x_2 = e^{-2t}(& 2\sin t,  \\ & 3\sin t - \cos t) \end{aligned}$$« -/
theorem p3_realni : S2 1 (-2) 5 (-5) (fun _ => 0) (fun _ => 0) (fun t => exp (-2 * t) * (2 * cos t)) (fun t => exp (-2 * t) * (3 * cos t + sin t)) ∧
    S2 1 (-2) 5 (-5) (fun _ => 0) (fun _ => 0) (fun t => exp (-2 * t) * (2 * sin t)) (fun t => exp (-2 * t) * (3 * sin t - cos t)) :=
  ⟨fun t => ⟨((hexp (-2) t).mul ((hasDerivAt_cos t).const_mul 2)).congr_deriv (by ring), ((hexp (-2) t).mul (((hasDerivAt_cos t).const_mul 3).add (hasDerivAt_sin t))).congr_deriv (by simp only [Pi.add_apply]; ring)⟩,
    fun t => ⟨((hexp (-2) t).mul ((hasDerivAt_sin t).const_mul 2)).congr_deriv (by ring), ((hexp (-2) t).mul (((hasDerivAt_sin t).const_mul 3).sub (hasDerivAt_cos t))).congr_deriv (by simp only [Pi.sub_apply]; ring)⟩⟩

/-- Koraka 4 in 5: w = (3, 5).
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#p3-nastavek
besedilo: »Vstavimo: $3w_1 - 2w_2 = -1$ in $5w_1 - 3w_2 = 0$.« -/
theorem p3_nastavek (w₁ w₂ : ℝ) : (S2 1 (-2) 5 (-5) (fun t => exp (-2 * t)) (fun _ => 0) (fun t => w₁ * exp (-2 * t)) (fun t => w₂ * exp (-2 * t)) ↔ 3 * w₁ - 2 * w₂ = -1 ∧ 5 * w₁ - 3 * w₂ = 0) ∧
    (3 * w₁ - 2 * w₂ = -1 ∧ 5 * w₁ - 3 * w₂ = 0 ↔ w₁ = 3 ∧ w₂ = 5) := by
  refine ⟨⟨fun h => ?_, fun ⟨h1, h2⟩ t => ⟨((hexp (-2) t).const_mul w₁).congr_deriv (by linear_combination (-exp (-2 * t)) * h1),
    ((hexp (-2) t).const_mul w₂).congr_deriv (by linear_combination (-exp (-2 * t)) * h2)⟩⟩, fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, by rintro ⟨rfl, rfl⟩; norm_num⟩
  have h1 := (h 0).1.unique ((hexp (-2) 0).const_mul w₁)
  have h2 := (h 0).2.unique ((hexp (-2) 0).const_mul w₂)
  norm_num at h1 h2
  exact ⟨by linarith, by linarith⟩

/-- Korak 6: konstanti.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#p3-konstanti
besedilo: »$2C_1 + 3 = 3$ da $C_1 = 0$. Iz $3C_1 - C_2 + 5 = 0$ sledi $C_2 = 5$.« -/
theorem p3_konstanti (A B : ℝ) : (2 * A + 3 = 3 ∧ 3 * A - B + 5 = 0) ↔ A = 0 ∧ B = 5 :=
  ⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, by rintro ⟨rfl, rfl⟩; norm_num⟩

/-- Funkciji (3 + 10 sin t)e^(−2t) in (5 + 15 sin t − 5 cos t)e^(−2t) rešita sistem hlajenja.
pomozno -/
theorem p3 : S2 1 (-2) 5 (-5) (fun t => exp (-2 * t)) (fun _ => 0) (fun t => (3 + 10 * sin t) * exp (-2 * t)) (fun t => (5 + 15 * sin t - 5 * cos t) * exp (-2 * t)) := fun t =>
  ⟨((((hasDerivAt_sin t).const_mul 10).const_add 3).mul (hexp (-2) t)).congr_deriv (by ring),
    ((((hasDerivAt_sin t).const_mul 15).const_add 5 |>.sub ((hasDerivAt_cos t).const_mul 5)).mul (hexp (-2) t)).congr_deriv (by simp only [Pi.sub_apply]; ring)⟩

/-- Korak 7: edina rešitev začetnega problema.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#p3-resitev
besedilo: »$$x = (3 + 10\sin t)e^{-2t}$$ $$\begin{aligned} y = (& 5 + 15\sin t \\ & - 5\cos t)e^{-2t} \end{aligned}$$« -/
theorem p3_resitev (x y : ℝ → ℝ) : (S2 1 (-2) 5 (-5) (fun t => exp (-2 * t)) (fun _ => 0) x y ∧ x 0 = 3 ∧ y 0 = 0) ↔
    (x = fun t => (3 + 10 * sin t) * exp (-2 * t)) ∧ y = fun t => (5 + 15 * sin t - 5 * cos t) * exp (-2 * t) := zac2 p3 (by simp) (by simp) x y

/-- Korak 8: preizkus x'(0) = 4.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#p3-preizkus
besedilo: »iz enačbe je $x'(0) = 3 - 0 + 1 = 4$, iz rešitve $10 - 6 = 4$.« -/
theorem p3_preizkus : (3 : ℝ) - 2 * 0 + exp (-2 * 0) = 4 ∧ HasDerivAt (fun t => (3 + 10 * sin t) * exp (-2 * t)) (10 - 6) 0 ∧ (10 : ℝ) - 6 = 4 :=
  ⟨by norm_num, (((hasDerivAt_sin 0).const_mul 10).const_add 3 |>.mul (hexp (-2) 0)).congr_deriv (by norm_num), by norm_num⟩

/-- V ničli s ∈ [0, 1] odvoda je x največji za vse t ≥ 0.
pomozno -/
theorem p3_vrh {s : ℝ} (hs0 : 0 ≤ s) (hs1 : s ≤ 1) (hs : 10 * cos s - 20 * sin s - 6 = 0) (hv : 3 ≤ (3 + 10 * sin s) * exp (-2 * s)) :
    ∀ t, 0 ≤ t → (3 + 10 * sin t) * exp (-2 * t) ≤ (3 + 10 * sin s) * exp (-2 * s) := by
  have hd : ∀ t, HasDerivAt (fun t => (3 + 10 * sin t) * exp (-2 * t)) ((10 * cos t - 20 * sin t - 6) * exp (-2 * t)) t := fun t =>
    ((((hasDerivAt_sin t).const_mul 10).const_add 3).mul (hexp (-2) t)).congr_deriv (by ring)
  have dc : Continuous fun t => (3 + 10 * sin t) * exp (-2 * t) := by fun_prop
  have h12 : (1 : ℝ) ≤ π / 2 := by have := pi_gt_three; linarith
  intro t h0
  rcases le_total t s with c | c
  · refine monotoneOn_of_deriv_nonneg (f := fun t => (3 + 10 * sin t) * exp (-2 * t)) (convex_Icc 0 s) dc.continuousOn
      (fun t _ => (hd t).differentiableAt.differentiableWithinAt) (fun t ht => ?_) ⟨h0, c⟩ ⟨hs0, le_rfl⟩ c
    rw [interior_Icc] at ht
    rw [(hd t).deriv]
    refine mul_nonneg ?_ (exp_pos _).le
    have t1 := sin_lt_sin_of_lt_of_le_pi_div_two (by linarith [pi_pos, ht.1]) (hs1.trans h12) ht.2
    have t2 := cos_lt_cos_of_nonneg_of_le_pi_div_two ht.1.le (hs1.trans h12) ht.2
    linarith
  rcases le_total t 1 with c1 | c1
  · refine antitoneOn_of_deriv_nonpos (f := fun t => (3 + 10 * sin t) * exp (-2 * t)) (convex_Icc s 1) dc.continuousOn
      (fun t _ => (hd t).differentiableAt.differentiableWithinAt) (fun t ht => ?_) ⟨le_rfl, hs1⟩ ⟨c, c1⟩ c
    rw [interior_Icc] at ht
    rw [(hd t).deriv]
    refine mul_nonpos_of_nonpos_of_nonneg ?_ (exp_pos _).le
    have t1 := sin_lt_sin_of_lt_of_le_pi_div_two (by linarith [pi_pos]) (ht.2.le.trans h12) ht.1
    have t2 := cos_lt_cos_of_nonneg_of_le_pi_div_two hs0 (ht.2.le.trans h12) ht.1
    linarith
  · have k1 : exp (-2 * t) ≤ exp (-2) := exp_le_exp.2 (by linarith)
    have k2 : exp (-2) * exp 2 = 1 := by rw [← exp_add, neg_add_cancel, exp_zero]
    have k3 := emeje.2.2.2.1.1
    have k4 : (3 + 10 * sin t) * exp (-2 * t) ≤ 13 * exp (-2 * t) := mul_le_mul_of_nonneg_right (by linarith [sin_le_one t]) (exp_pos _).le
    have k6 : exp (-2) * 7 ≤ 1 := k2 ▸ mul_le_mul_of_nonneg_left (by linarith) (exp_pos _).le
    linarith

/-- Korak 9: x do t ≈ 0,19 narašča, tam doseže največjo vrednost za t ≥ 0 (okoli 3,34), nato gresta x in y proti 0.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#p3-odgovor
besedilo: »temperatura najprej še naraste (na okoli $3{,}34\,\mathrm{K}$ po $0{,}19$ minute, ker ventil zamuja), nato gresta obe količini proti nič.« -/
theorem p3_odgovor : (∃ s : ℝ, |s - 0.19| < 0.005 ∧ HasDerivAt (fun t => (3 + 10 * sin t) * exp (-2 * t)) 0 s ∧ |(3 + 10 * sin s) * exp (-2 * s) - 3.34| < 0.005 ∧
      (∀ t, 0 ≤ t → t < s → 0 < deriv (fun t => (3 + 10 * sin t) * exp (-2 * t)) t) ∧ ∀ t, 0 ≤ t → (3 + 10 * sin t) * exp (-2 * t) ≤ (3 + 10 * sin s) * exp (-2 * s)) ∧
    Tendsto (fun t => (3 + 10 * sin t) * exp (-2 * t)) atTop (𝓝 0) ∧ Tendsto (fun t => (5 + 15 * sin t - 5 * cos t) * exp (-2 * t)) atTop (𝓝 0) := by
  have hd : ∀ t, HasDerivAt (fun t => (3 + 10 * sin t) * exp (-2 * t)) ((10 * cos t - 20 * sin t - 6) * exp (-2 * t)) t := fun t =>
    ((((hasDerivAt_sin t).const_mul 10).const_add 3).mul (hexp (-2) t)).congr_deriv (by ring)
  have l0 := lim0 (show (-2 : ℝ) < 0 by norm_num)
  refine ⟨?_, ?_, ?_⟩
  · have cb : ∀ t : ℝ, 0 ≤ t → t ≤ 1 → |cos t - (1 - t ^ 2 / 2)| ≤ t ^ 4 * (5 / 96) ∧ |sin t - (t - t ^ 3 / 6)| ≤ t ^ 5 / 100 := fun t h0 h1 => by
      have h : |t| ≤ 1 := by rw [abs_of_nonneg h0]; exact h1
      have a := cos_bound h
      have b := sin_bound h
      rw [abs_of_nonneg h0] at a b
      exact ⟨a, b⟩
    have a1 := cb 0.1919 (by norm_num) (by norm_num)
    have a2 := cb 0.1921 (by norm_num) (by norm_num)
    have a3 := abs_le.1 a1.1
    have a4 := abs_le.1 a1.2
    have a5 := abs_le.1 a2.1
    have a6 := abs_le.1 a2.2
    obtain ⟨s, ⟨s1, s2⟩, hs⟩ := intermediate_value_Icc' (f := fun t : ℝ => 10 * cos t - 20 * sin t - 6) (show (0.1919 : ℝ) ≤ 0.1921 by norm_num) (by fun_prop)
      (show (0 : ℝ) ∈ Icc _ _ from ⟨by norm_num at *; linarith, by norm_num at *; linarith⟩)
    simp only at hs
    have hp : s ≤ π / 2 := by have := pi_gt_three; norm_num at *; linarith
    have hs0 : 0 ≤ s := by norm_num at *; linarith
    have hs1 : s ≤ 1 := by norm_num at *; linarith
    have hm : ∀ t, 0 ≤ t → t < s → 0 < deriv (fun t => (3 + 10 * sin t) * exp (-2 * t)) t := fun t h0 ht => by
      rw [(hd t).deriv]
      refine mul_pos ?_ (exp_pos _)
      have t1 : sin t < sin s := sin_lt_sin_of_lt_of_le_pi_div_two (by linarith [pi_pos]) hp ht
      have t2 : cos s < cos t := cos_lt_cos_of_nonneg_of_le_pi_div_two h0 hp ht
      linarith
    have hv : |(3 + 10 * sin s) * exp (-2 * s) - 3.34| < 0.005 := by
      have t1 : sin 0.1919 ≤ sin s := sin_le_sin_of_le_of_le_pi_div_two (by have := pi_gt_three; norm_num at *; linarith) hp s1
      have t2 : sin s ≤ sin 0.1921 := sin_le_sin_of_le_of_le_pi_div_two (by linarith [pi_pos]) (by have := pi_gt_three; norm_num at *; linarith) s2
      have eb : ∀ x : ℝ, 0 ≤ x → x ≤ 1 → 1 + x + x ^ 2 / 2 + x ^ 3 / 6 + x ^ 4 / 24 ≤ exp x ∧ exp x ≤ 1 + x + x ^ 2 / 2 + x ^ 3 / 6 + x ^ 4 / 24 + x ^ 5 / 100 := fun x h0 h1 => by
        have u := exp_bound' h0 h1 (n := 5) (by norm_num)
        have l := sum_le_exp_of_nonneg h0 5
        simp [Finset.sum_range_succ, Nat.factorial] at u l
        constructor <;> norm_num at * <;> linarith
      have e1 := (eb 0.3838 (by norm_num) (by norm_num)).1
      have e2 := (eb 0.3842 (by norm_num) (by norm_num)).2
      have e3 := e1.trans (exp_le_exp.2 (show 0.3838 ≤ 2 * s by norm_num at *; linarith))
      have e4 := (exp_le_exp.2 (show 2 * s ≤ 0.3842 by norm_num at *; linarith)).trans e2
      have e5 : exp (-2 * s) = (exp (2 * s))⁻¹ := by rw [← Real.exp_neg]; congr 1; ring
      have e6 : 0 < exp (2 * s) := exp_pos _
      rw [e5, ← div_eq_mul_inv]
      refine meja ?_ ?_
      · rw [lt_div_iff₀ e6]; norm_num at *; linarith
      · rw [div_lt_iff₀ e6]; norm_num at *; linarith
    refine ⟨s, meja (by norm_num at *; linarith) (by norm_num at *; linarith), (hd s).congr_deriv (by rw [hs, zero_mul]), hv, hm, fun t h0 => ?_⟩
    exact p3_vrh hs0 hs1 hs (by linarith [(abs_lt.1 hv).1]) t h0
  · refine squeeze_zero_norm (a := fun t => 13 * exp (-2 * t)) (fun t => ?_) (by simpa using l0.const_mul 13)
    rw [norm_mul, Real.norm_of_nonneg (exp_pos _).le]
    gcongr
    exact abs_le.2 ⟨by linarith [neg_one_le_sin t], by linarith [sin_le_one t]⟩
  · refine squeeze_zero_norm (a := fun t => 25 * exp (-2 * t)) (fun t => ?_) (by simpa using l0.const_mul 25)
    rw [norm_mul, Real.norm_of_nonneg (exp_pos _).le]
    gcongr
    exact abs_le.2 ⟨by linarith [neg_one_le_sin t, cos_le_one t], by linarith [sin_le_one t, neg_one_le_cos t]⟩

/-! ## Primer 4 -/

/-- Parcialna odvoda E = x² + xy + y².
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#p4-sistem
besedilo: »$x' = -2x - y$, $y' = -x - 2y$;« -/
theorem p4_sistem (x y : ℝ) : HasDerivAt (fun x => x ^ 2 + x * y + y ^ 2) (2 * x + y) x ∧ HasDerivAt (fun y => x ^ 2 + x * y + y ^ 2) (x + 2 * y) y ∧ -(2 * x + y) = -2 * x - y ∧ -(x + 2 * y) = -x - 2 * y :=
  ⟨(((hasDerivAt_pow 2 x).add ((hasDerivAt_id' x).mul_const y)).add_const (y ^ 2)).congr_deriv (by push_cast; ring),
    ((((hasDerivAt_id' y).const_mul x).const_add (x ^ 2)).add (hasDerivAt_pow 2 y)).congr_deriv (by push_cast; ring), by ring, by ring⟩

/-- Koraka 1 in 2: lastni vrednosti −1, −3 z vektorjema (1, −1), (1, 1).
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#p4-lastne
besedilo: »Za $\lambda = -1$ je $\vec v_1 = (1, -1)$, za $\lambda = -3$ je $\vec v_2 = (1, 1)$.« -/
theorem p4_lastne : (∀ l : ℝ, (!![-2, -1; -1, -2] - l • (1 : Matrix (Fin 2) (Fin 2) ℝ)).det = l ^ 2 + 4 * l + 3 ∧ l ^ 2 + 4 * l + 3 = (l + 1) * (l + 3) ∧ (l ^ 2 + 4 * l + 3 = 0 ↔ l = -1 ∨ l = -3)) ∧
    !![-2, -1; -1, -2] *ᵥ ![(1 : ℝ), -1] = (-1 : ℝ) • ![(1 : ℝ), -1] ∧ !![-2, -1; -1, -2] *ᵥ ![(1 : ℝ), 1] = (-3 : ℝ) • ![(1 : ℝ), 1] := by
  refine ⟨fun l => ?_, ?_, ?_⟩
  · have e : l ^ 2 + 4 * l + 3 = (l + 1) * (l + 3) := by ring
    exact ⟨by rw [karakteristicna.2]; ring, e, by rw [e, mul_eq_zero, add_eq_zero_iff_eq_neg, add_eq_zero_iff_eq_neg]⟩
  · ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> norm_num
  · ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> norm_num

/-- Rešitev in smer (1, −1): y/x → −1.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#p4-resitev
besedilo: »Rešitev je $x = 2e^{-t} + 2e^{-3t}$, $y = -2e^{-t} + 2e^{-3t}$. Člen z $e^{-3t}$ izgine prej, zato se točka minimumu približa vzdolž $(1, -1)$.« -/
theorem p4_resitev (x y : ℝ → ℝ) : (∀ A B : ℝ, (A + B = 4 ∧ -A + B = 0) ↔ A = 2 ∧ B = 2) ∧ ((S2 (-2) (-1) (-1) (-2) (fun _ => 0) (fun _ => 0) x y ∧ x 0 = 4 ∧ y 0 = 0) ↔
    (x = fun t => 2 * exp (-t) + 2 * exp (-3 * t)) ∧ y = fun t => -2 * exp (-t) + 2 * exp (-3 * t)) ∧
    Tendsto (fun t => (-2 * exp (-t) + 2 * exp (-3 * t)) / (2 * exp (-t) + 2 * exp (-3 * t))) atTop (𝓝 (-1)) := by
  refine ⟨fun A B => ⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, by rintro ⟨rfl, rfl⟩; norm_num⟩, zac2 (X := fun t => 2 * exp (-t) + 2 * exp (-3 * t)) (Y := fun t => -2 * exp (-t) + 2 * exp (-3 * t)) (fun t => ⟨(((hexpn t).const_mul 2).add ((hexp (-3) t).const_mul 2)).congr_deriv (by ring),
    (((hexpn t).const_mul (-2)).add ((hexp (-3) t).const_mul 2)).congr_deriv (by ring)⟩) (by norm_num) (by norm_num) x y, ?_⟩
  have l := lim0 (show (-2 : ℝ) < 0 by norm_num)
  have := ((l.const_mul 1).const_add (-1)).div ((l.const_mul 1).const_add 1) (by norm_num)
  norm_num at this
  refine this.congr fun t => ?_
  have e : exp (-3 * t) = exp (-2 * t) * exp (-t) := by rw [← exp_add]; congr 1; ring
  have h1 := exp_pos (-t)
  have h2 := exp_pos (-2 * t)
  simp only [Pi.div_apply]
  rw [e, div_eq_div_iff (by norm_num at *; positivity) (by positivity)]
  norm_num; ring

/-! ## Naloga 1 -/

/-- Matrika sistema dveh vozičkov. -/
def voz : Matrix (Fin 4) (Fin 4) ℝ := !![0, 1, 0, 0; -500, 0, 200, 0; 0, 0, 0, 1; 200, 0, -200, 0]

/-- (a) Sili in prevedba na štiri enačbe prvega reda.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#n1-a
besedilo: »Z $x_1 = x$, $x_2 = x'$, $x_3 = y$, $x_4 = y'$ dobimo $x_1' = x_2$, $x_2' = -500x_1 + 200x_3$, $x_3' = x_4$, $x_4' = 200x_1 - 200x_3$.« -/
theorem n1_a : (∀ x y : ℝ, -300 * x + 200 * (y - x) = -500 * x + 200 * y ∧ -200 * (y - x) = 200 * x - 200 * y) ∧ ∀ X : ℝ → Fin 4 → ℝ, ResK voz (fun _ => 0) X ↔
    ∀ t, HasDerivAt (fun t => X t 0) (X t 1) t ∧ HasDerivAt (fun t => X t 1) (-500 * X t 0 + 200 * X t 2) t ∧ HasDerivAt (fun t => X t 2) (X t 3) t ∧
      HasDerivAt (fun t => X t 3) (200 * X t 0 - 200 * X t 2) t := by
  refine ⟨fun x y => ⟨by ring, by ring⟩, fun X => forall_congr' fun t => ?_⟩
  rw [hasDerivAt_pi]
  simp [Fin.forall_fin_succ, voz, dotProduct, Fin.sum_univ_four, sub_eq_add_neg]

/-- (b) v cos ωt reši x'' = Mx natanko pri Mv = −ω²v.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#n1-nihanje
besedilo: »Vstavimo: $-\omega^2\vec v = M\vec v$« -/
theorem n1_nihanje (M : Matrix (Fin 2) (Fin 2) ℝ) (v : Fin 2 → ℝ) (w : ℝ) :
    (∀ t, HasDerivAt (fun t => cos (w * t) • v) ((-w * sin (w * t)) • v) t ∧ HasDerivAt (fun t => (-w * sin (w * t)) • v) (cos (w * t) • ((-w ^ 2) • v)) t) ∧
      ((∀ t, cos (w * t) • ((-w ^ 2) • v) = M *ᵥ (cos (w * t) • v)) ↔ (-w ^ 2) • v = M *ᵥ v) := by
  refine ⟨fun t => ⟨(hcos w t).smul_const v, (((hsin w t).const_mul (-w)).smul_const v).congr_deriv (by rw [smul_smul]; congr 1; ring)⟩, fun h => ?_, fun h t => ?_⟩
  · simpa using h 0
  · rw [h, Matrix.mulVec_smul]

/-- (b) lastni vrednosti −100, −600 in krožni frekvenci 10, √600 ≈ 24,5.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#n1-frekvenci
besedilo: »$$\begin{aligned} & \mu^2 + 700\mu + 60000 \\ & = (\mu+100)(\mu+600). \end{aligned}$$ Dobimo $\omega_1 = 10\,\mathrm{s^{-1}}$ in $\omega_2 = \sqrt{600} \approx 24{,}5\,\mathrm{s^{-1}}$.« -/
theorem n1_frekvenci : (∀ m : ℝ, (!![-500, 200; 200, -200] - m • (1 : Matrix (Fin 2) (Fin 2) ℝ)).det = m ^ 2 + 700 * m + 60000 ∧ m ^ 2 + 700 * m + 60000 = (m + 100) * (m + 600) ∧
      (m ^ 2 + 700 * m + 60000 = 0 ↔ m = -100 ∨ m = -600)) ∧ -(10 : ℝ) ^ 2 = -100 ∧ -√600 ^ 2 = -600 ∧ |√600 - 24.5| < 0.05 := by
  refine ⟨fun m => ?_, by norm_num, by rw [sq_sqrt (by norm_num)], meja (lt_sqrt_of_sq_lt (by norm_num)) ?_⟩
  · have e : m ^ 2 + 700 * m + 60000 = (m + 100) * (m + 600) := by ring
    exact ⟨by rw [karakteristicna.2]; ring, e, by rw [e, mul_eq_zero, add_eq_zero_iff_eq_neg, add_eq_zero_iff_eq_neg]⟩
  · rw [sqrt_lt' (by norm_num)]; norm_num

/-- Lastna vektorja in razstavitev začetka.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#n1-vektorja
besedilo: »Za $\mu = -100$: $-400v_1 + 200v_2 = 0$, vektor $(1, 2)$. Za $\mu = -600$: $100v_1 + 200v_2 = 0$, vektor $(2, -1)$.« -/
theorem n1_vektorja : !![-500, 200; 200, -200] *ᵥ ![(1 : ℝ), 2] = (-100 : ℝ) • ![(1 : ℝ), 2] ∧ !![-500, 200; 200, -200] *ᵥ ![(2 : ℝ), -1] = (-600 : ℝ) • ![(2 : ℝ), -1] ∧
    (-400 * (1 : ℝ) + 200 * 2 = 0 ∧ 100 * (2 : ℝ) + 200 * -1 = 0) ∧ ∀ a b : ℝ, (a + 2 * b = 5 ∧ 2 * a - b = 0) ↔ a = 1 ∧ b = 2 := by
  refine ⟨?_, ?_, by norm_num, fun a b => ⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, by rintro ⟨rfl, rfl⟩; norm_num⟩⟩
  · ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> norm_num
  · ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> norm_num

/-- Rešitev sistema vozičkov.
pomozno -/
theorem n1_res : ResK voz (fun _ => 0) (fun t => ![cos (10 * t) + 4 * cos (√600 * t), -10 * sin (10 * t) - 4 * √600 * sin (√600 * t),
    2 * cos (10 * t) - 2 * cos (√600 * t), -20 * sin (10 * t) + 2 * √600 * sin (√600 * t)]) := by
  have h : √600 ^ 2 = 600 := sq_sqrt (by norm_num)
  refine (n1_a.2 _).2 fun t => ⟨?_, ?_, ?_, ?_⟩
  · exact ((hcos 10 t).add ((hcos √600 t).const_mul 4)).congr_deriv (by simp; ring)
  · exact (((hsin 10 t).const_mul (-10)).sub ((hsin √600 t).const_mul (4 * √600))).congr_deriv (by simp; linear_combination (-4 * cos (√600 * t)) * h)
  · exact (((hcos 10 t).const_mul 2).sub ((hcos √600 t).const_mul 2)).congr_deriv (by simp; ring)
  · exact (((hsin 10 t).const_mul (-20)).add ((hsin √600 t).const_mul (2 * √600))).congr_deriv (by simp; linear_combination (2 * cos (√600 * t)) * h)

/-- (c) Edina rešitev z začetkom (5, 0, 0, 0); 24,5 v lekciji je približek √600.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#n1-odgovor
besedilo: »Odgovor (v cm): $x = \cos 10t + 4\cos(24{,}5t)$ in $y = 2\cos 10t - 2\cos(24{,}5t)$.« -/
theorem n1_odgovor (X : ℝ → Fin 4 → ℝ) (h : ResK voz (fun _ => 0) X) (h0 : X 0 = ![5, 0, 0, 0]) :
    ∀ t, X t 0 = cos (10 * t) + 4 * cos (√600 * t) ∧ X t 2 = 2 * cos (10 * t) - 2 * cos (√600 * t) := by
  have := enolK h n1_res (t₀ := 0) (by rw [h0]; norm_num)
  intro t
  rw [this]; exact ⟨rfl, rfl⟩

example := n1_odgovor _ n1_res (by norm_num)

/-- Lastne vrednosti sistema štirih enačb so ±10i in ±i√600.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#n1-lastne-4
besedilo: »Sistem štirih enačb ima lastne vrednosti $\pm 10i$ in $\pm i\sqrt{600}$.« -/
theorem n1_lastne_4 (z : ℂ) : (voz.map (algebraMap ℝ ℂ) - z • (1 : Matrix (Fin 4) (Fin 4) ℂ)).det = (z ^ 2 + 100) * (z ^ 2 + 600) ∧
    ((voz.map (algebraMap ℝ ℂ) - z • (1 : Matrix (Fin 4) (Fin 4) ℂ)).det = 0 ↔ (z = 10 * Complex.I ∨ z = -(10 * Complex.I)) ∨ z = Complex.I * (√600 : ℝ) ∨ z = -(Complex.I * (√600 : ℝ))) := by
  have h : ((√600 : ℝ) : ℂ) ^ 2 = 600 := by exact_mod_cast sq_sqrt (show (0 : ℝ) ≤ 600 by norm_num)
  have m : voz.map (algebraMap ℝ ℂ) - z • (1 : Matrix (Fin 4) (Fin 4) ℂ) = !![-z, 1, 0, 0; -500, -z, 200, 0; 0, 0, -z, 1; 200, 0, -200, -z] := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [voz]
  have e : (voz.map (algebraMap ℝ ℂ) - z • (1 : Matrix (Fin 4) (Fin 4) ℂ)).det = (z ^ 2 + 100) * (z ^ 2 + 600) := by
    rw [m]; simp [Matrix.det_succ_row_zero, Fin.sum_univ_succ, Fin.succAbove]; ring
  refine ⟨e, ?_⟩
  have e1 : z ^ 2 + 100 = (z - 10 * Complex.I) * (z + 10 * Complex.I) := by linear_combination 100 * Complex.I_sq
  have e2 : z ^ 2 + 600 = (z - Complex.I * (√600 : ℝ)) * (z + Complex.I * (√600 : ℝ)) := by linear_combination ((√600 : ℝ) : ℂ) ^ 2 * Complex.I_sq - h
  rw [e, e1, e2, mul_eq_zero, mul_eq_zero, mul_eq_zero, sub_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg, add_eq_zero_iff_eq_neg]

/-! ## Naloga 2 -/

/-- (a) Enačba drugega reda za zalogo.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#n2-a
besedilo: »Ker je $p = s'$, je $s'' = -4s - as'$, torej $s'' + as' + 4s = 0$.« -/
theorem n2_a {a : ℝ} {s p : ℝ → ℝ} (h : ∀ t, HasDerivAt s (p t) t ∧ HasDerivAt p (-4 * s t - a * p t) t) (t : ℝ) :
    HasDerivAt (deriv s) (-4 * s t - a * deriv s t) t ∧ deriv (deriv s) t + a * deriv s t + 4 * s t = 0 := by
  have e : deriv s = p := funext fun t => (h t).1.deriv
  rw [e]; exact ⟨(h t).2, by rw [(h t).2.deriv]; ring⟩

example := n2_a (a := 1) (s := fun _ => 0) (p := fun _ => 0) (fun t => ⟨hasDerivAt_const t _, (hasDerivAt_const t _).congr_deriv (by ring)⟩) 0

/-- (b) a = 0: λ = ±2i, vsaka rešitev ima periodo π.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#n2-sredisce
besedilo: »Pri $a = 0$ je $\lambda = \pm 2i$: središče, zaloga in cena nihata brez konca s periodo $\pi$ tednov.« -/
theorem n2_sredisce : (∀ z : ℂ, z ^ 2 + 4 = 0 ↔ z = 2 * Complex.I ∨ z = -(2 * Complex.I)) ∧
    ∀ s p : ℝ → ℝ, S2 0 1 (-4) 0 (fun _ => 0) (fun _ => 0) s p → ∀ t, s (t + π) = s t ∧ p (t + π) = p t := by
  constructor
  · intro z
    rw [show z ^ 2 + 4 = (z - 2 * Complex.I) * (z + 2 * Complex.I) by linear_combination 4 * Complex.I_sq, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]
  · intro s p h t
    have e := (zac2 (X := fun t => s 0 * cos (2 * t) + p 0 / 2 * sin (2 * t)) (Y := fun t => p 0 * cos (2 * t) - 2 * s 0 * sin (2 * t)) (fun t =>
      ⟨(((hcos 2 t).const_mul _).add ((hsin 2 t).const_mul _)).congr_deriv (by ring), (((hcos 2 t).const_mul _).sub ((hsin 2 t).const_mul _)).congr_deriv (by ring)⟩)
      (by simp) (by simp) s p).1 ⟨h, rfl, rfl⟩
    have c : cos (2 * (t + π)) = cos (2 * t) := by rw [mul_add, cos_add_two_pi]
    have d : sin (2 * (t + π)) = sin (2 * t) := by rw [mul_add, sin_add_two_pi]
    exact ⟨by rw [congrFun e.1 (t + π), congrFun e.1 t, c, d], by rw [congrFun e.2 (t + π), congrFun e.2 t, c, d]⟩

example := n2_sredisce.2 _ _ (nic2 0 1 (-4) 0) 0

/-- (b) a > 0: 0 < a < 4 kompleksni par z realnim delom −a/2, a = 4 dvojna −2, a > 4 dve različni negativni realni; vedno stabilno.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#n2-primeri
besedilo: »Pri $0 < a < 4$ je realni del $-\frac{a}{2}$ negativen: stabilna spirala, dušeno nihanje. Pri $a = 4$ je $\lambda = -2$ dvojna: vozel je stabilen, nihanja ni več. Pri $a > 4$ sta lastni vrednosti realni, različni in negativni: stabilen vozel brez nihanja.« -/
theorem n2_primeri : (∀ a : ℝ, 0 < a → a < 4 → ∀ z : ℂ, z ^ 2 + a * z + 4 = 0 → z.re = -a / 2 ∧ z.im ≠ 0) ∧ (∀ z : ℂ, z ^ 2 + 4 * z + 4 = (z + 2) ^ 2 ∧ (z ^ 2 + 4 * z + 4 = 0 ↔ z = -2)) ∧
    (∀ a : ℝ, 4 < a → ∃ l m : ℝ, l < m ∧ m < 0 ∧ l = (-a - √(a ^ 2 - 16)) / 2 ∧ m = (-a + √(a ^ 2 - 16)) / 2 ∧ ∀ x : ℝ, x ^ 2 + a * x + 4 = (x - l) * (x - m)) ∧
    ∀ a : ℝ, 0 < a → ∀ s p, S2 0 1 (-4) (-a) (fun _ => 0) (fun _ => 0) s p → Tendsto s atTop (𝓝 0) ∧ Tendsto p atTop (𝓝 0) := by
  refine ⟨fun a h1 h2 z hz => ?_, fun z => ⟨by ring, ?_⟩, fun a ha => ?_, fun a ha s p h => stab2 (by linarith) (by norm_num) h⟩
  · have hr := congrArg Complex.re hz
    have hi := congrArg Complex.im hz
    simp [pow_two] at hr hi
    have h0 : z.im ≠ 0 := fun h => by rw [h] at hr; nlinarith [sq_nonneg (z.re + a / 2)]
    have : z.im * (2 * z.re + a) = 0 := by linarith
    exact ⟨by linarith [(mul_eq_zero.1 this).resolve_left h0], h0⟩
  · rw [show z ^ 2 + 4 * z + 4 = (z + 2) ^ 2 by ring, pow_eq_zero_iff two_ne_zero, add_eq_zero_iff_eq_neg]
  · have h0 : 0 < a ^ 2 - 16 := by nlinarith
    have hs := sq_sqrt h0.le
    have hp := sqrt_pos.2 h0
    have hl : √(a ^ 2 - 16) < a := by rw [sqrt_lt' (by linarith)]; linarith
    exact ⟨_, _, by linarith, by linarith, rfl, rfl, fun x => by linear_combination hs / 4⟩

example := n2_primeri.1 2 two_pos (by norm_num) (-1 + Complex.I * (√3 : ℝ)) (by
  have : ((√3 : ℝ) : ℂ) ^ 2 = 3 := by exact_mod_cast sq_sqrt (show (0 : ℝ) ≤ 3 by norm_num)
  push_cast; linear_combination ((√3 : ℝ) : ℂ) ^ 2 * Complex.I_sq - this)

/-- (c) Edina smer (1, −2) in posplošeni vektor (0, 1).
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#n2-vektorja
besedilo: »Iščemo $\vec w$ z $(A + 2I)\vec w = \vec v$: $2w_1 + w_2 = 1$ in $-4w_1 - 2w_2 = -2$. Vzamemo $\vec w = (0, 1)$.« -/
theorem n2_vektorja : !![0, 1; -4, -4] + (2 : ℝ) • (1 : Matrix (Fin 2) (Fin 2) ℝ) = !![2, 1; -4, -2] ∧ (∀ v₁ v₂ : ℝ, !![2, 1; -4, -2] *ᵥ ![v₁, v₂] = 0 ↔ ![v₁, v₂] = v₁ • ![1, -2]) ∧
    (∀ w₁ w₂ : ℝ, !![2, 1; -4, -2] *ᵥ ![w₁, w₂] = ![1, -2] ↔ 2 * w₁ + w₂ = 1 ∧ -4 * w₁ - 2 * w₂ = -2) ∧ 2 * (0 : ℝ) + 1 = 1 ∧ -4 * (0 : ℝ) - 2 * 1 = -2 := by
  refine ⟨?_, fun v₁ v₂ => ?_, fun w₁ w₂ => ?_, by norm_num, by norm_num⟩
  · ext i j; fin_cases i <;> fin_cases j <;> simp; norm_num
  · rw [funext_iff, funext_iff, Fin.forall_fin_two, Fin.forall_fin_two]
    simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]
    exact ⟨fun h => by linarith [h.1], fun h => ⟨by linarith, by linarith⟩⟩
  · rw [funext_iff, Fin.forall_fin_two]; simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two, sub_eq_add_neg]

/-- Splošna rešitev pri a = 4.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#n2-splosna
besedilo: »Splošna rešitev je $e^{-2t}\left[C_1\vec v + C_2(t\vec v + \vec w)\right]$. Pri $t = 0$ je $C_1 = 1$ in $-2C_1 + C_2 = 0$, torej $C_2 = 2$.« -/
theorem n2_splosna (s p : ℝ → ℝ) : (S2 0 1 (-4) (-4) (fun _ => 0) (fun _ => 0) s p ↔ ∃ C₁ C₂ : ℝ, ∀ t, s t = exp (-2 * t) * (C₁ * 1 + C₂ * (t * 1 + 0)) ∧ p t = exp (-2 * t) * (C₁ * -2 + C₂ * (t * -2 + 1))) ∧
    ∀ A B : ℝ, (A = 1 ∧ -2 * A + B = 0) ↔ A = 1 ∧ B = 2 := by
  constructor
  · rw [spl2 (x₁ := fun t => 1 * exp (-2 * t)) (y₁ := fun t => -2 * exp (-2 * t)) (x₂ := fun t => t * exp (-2 * t)) (y₂ := fun t => (1 - 2 * t) * exp (-2 * t)) (last2 (by norm_num) (by norm_num))
      (fun t => ⟨((hasDerivAt_id' t).mul (hexp (-2) t)).congr_deriv (by ring), ((((hasDerivAt_id' t).const_mul 2).const_sub 1).mul (hexp (-2) t)).congr_deriv (by ring)⟩) (nic2 _ _ _ _) (by norm_num) s p]
    refine exists_congr fun A => exists_congr fun B => forall_congr' fun t => ?_
    rw [show A * (1 * exp (-2 * t)) + B * (t * exp (-2 * t)) + 0 = exp (-2 * t) * (A * 1 + B * (t * 1 + 0)) by ring,
      show A * (-2 * exp (-2 * t)) + B * ((1 - 2 * t) * exp (-2 * t)) + 0 = exp (-2 * t) * (A * -2 + B * (t * -2 + 1)) by ring]
  · exact fun A B => ⟨fun ⟨h1, h2⟩ => ⟨h1, by linarith⟩, by rintro ⟨rfl, rfl⟩; norm_num⟩

/-- (c) Edina rešitev z s(0) = 1, p(0) = 0.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#n2-odgovor
besedilo: »Odgovor: $s = (1 + 2t)e^{-2t}$ in $p = -4te^{-2t}$.« -/
theorem n2_odgovor (s p : ℝ → ℝ) : (S2 0 1 (-4) (-4) (fun _ => 0) (fun _ => 0) s p ∧ s 0 = 1 ∧ p 0 = 0) ↔ (s = fun t => (1 + 2 * t) * exp (-2 * t)) ∧ p = fun t => -4 * t * exp (-2 * t) :=
  zac2 (X := fun t => (1 + 2 * t) * exp (-2 * t)) (Y := fun t => -4 * t * exp (-2 * t)) (fun t => ⟨((((hasDerivAt_id' t).const_mul 2).const_add 1).mul (hexp (-2) t)).congr_deriv (by ring),
    (((hasDerivAt_id' t).const_mul (-4)).mul (hexp (-2) t)).congr_deriv (by ring)⟩) (by norm_num) (by norm_num) s p

/-- Preizkus s' = p.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#n2-preizkus
besedilo: »$$\begin{aligned} s' &= 2e^{-2t} - 2(1+2t)e^{-2t} \\ &= -4te^{-2t} = p. \end{aligned}$$« -/
theorem n2_preizkus (t : ℝ) : HasDerivAt (fun t => (1 + 2 * t) * exp (-2 * t)) (2 * exp (-2 * t) - 2 * (1 + 2 * t) * exp (-2 * t)) t ∧ 2 * exp (-2 * t) - 2 * (1 + 2 * t) * exp (-2 * t) = -4 * t * exp (-2 * t) :=
  ⟨((((hasDerivAt_id' t).const_mul 2).const_add 1).mul (hexp (-2) t)).congr_deriv (by ring), by ring⟩

/-! ## Naloga 3 (c) -/

/-- Oddaljevanje sonde: sistem prvega reda, desna stran −k/x₁² pri k ≠ 0 ni linearna (niti afina) funkcija x₁.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#n3-c
besedilo: »(c) Z $x_1 = r$, $x_2 = r'$ dobimo $x_1' = x_2$ in $x_2' = -\frac{k}{x_1^2}$.« -/
theorem n3_c (k : ℝ) : (∀ r : ℝ → ℝ, (Differentiable ℝ r ∧ ∀ t, HasDerivAt (deriv r) (-(k / r t ^ 2)) t) ↔ ∃ v : ℝ → ℝ, ∀ t, HasDerivAt r (v t) t ∧ HasDerivAt v (-(k / r t ^ 2)) t) ∧
    (k ≠ 0 → ¬∃ c d : ℝ, ∀ r : ℝ, 0 < r → -(k / r ^ 2) = c * r + d) := by
  refine ⟨nelin fun x => -(k / x ^ 2), fun hk ⟨c, d, h⟩ => hk ?_⟩
  have h1 := h 1 one_pos
  have h2 := h 2 two_pos
  have h3 := h 3 three_pos
  norm_num at h1 h2 h3
  linarith

example := (n3_c 1).2 one_ne_zero

/-! ## Korak za korakom: Eulerjeva metoda -/

/-- Eulerjeva metoda s korakom h za s' = p, p' = −5s − 2p, (s, p) = (1, 0). -/
def eul (h : ℚ) : ℕ → ℚ × ℚ
  | 0 => (1, 0)
  | k + 1 => ((eul h k).1 + h * (eul h k).2, (eul h k).2 + h * (-5 * (eul h k).1 - 2 * (eul h k).2))

/-- Prva dva koraka: (1; −0,5) in (0,95; −0,9).
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#euler-koraka
besedilo: »$$s = 1 + 0{,}1 \cdot (-0{,}5) = 0{,}95$$ $$\begin{aligned} p &= -0{,}5 + 0{,}1 \cdot (-4) \\ &= -0{,}9 \end{aligned}$$« -/
theorem euler_koraka : eul 0.1 1 = (1, -0.5) ∧ (-5 : ℚ) * 1 - 2 * -0.5 = -4 ∧ eul 0.1 2 = (0.95, -0.9) := by norm_num [eul]

/-- Meje produkta pozitivnih števil.
pomozno -/
theorem prod {a b c d x y : ℝ} (ha : 0 ≤ a) (hc : 0 ≤ c) (h1 : a < x) (h2 : x < b) (h3 : c < y) (h4 : y < d) : a * c < x * y ∧ x * y < b * d :=
  ⟨mul_lt_mul'' h1 h3 ha hc, mul_lt_mul'' h2 h4 (ha.trans h1.le) (hc.trans h3.le)⟩

/-- Meje za cos in sin pri 0,2, 0,4, 0,6 in 0,8 s podvojitvijo kota.
pomozno -/
theorem trig : (0.9800665 < cos 0.2 ∧ cos 0.2 < 0.9800667 ∧ 0.198669 < sin 0.2 ∧ sin 0.2 < 0.1986696) ∧
    (0.9210607 < cos 0.4 ∧ cos 0.4 < 0.9210613 ∧ 0.3894176 < sin 0.4 ∧ sin 0.4 < 0.389419) ∧ (0.825334 < cos 0.6 ∧ cos 0.6 < 0.825337 ∧ 0.56464 < sin 0.6 ∧ sin 0.6 < 0.564645) ∧
    0.6967056 < cos 0.8 ∧ cos 0.8 < 0.6967079 ∧ 0.7173544 < sin 0.8 ∧ sin 0.8 < 0.7173576 := by
  have b := abs_le.1 (sin_bound (x := 0.05) (by rw [abs_of_pos] <;> norm_num))
  rw [abs_of_pos (by norm_num)] at b
  have s1 : 0.04997916 < sin 0.05 := by norm_num at *; linarith
  have s2 : sin 0.05 < 0.04997917 := by norm_num at *; linarith
  have q : cos 0.05 ^ 2 = 1 - sin 0.05 * sin 0.05 := by rw [cos_sq']; ring
  have qq := prod (by norm_num) (by norm_num) s1 s2 s1 s2
  have c0 : 0 ≤ cos 0.05 := cos_nonneg_of_mem_Icc ⟨by linarith [pi_pos], by have := pi_gt_three; norm_num at *; linarith⟩
  have c1 : 0.9987502 < cos 0.05 := lt_of_pow_lt_pow_left₀ 2 c0 (by rw [q]; norm_num at *; linarith)
  have c2 : cos 0.05 < 0.9987503 := lt_of_pow_lt_pow_left₀ 2 (by norm_num) (by rw [q]; norm_num at *; linarith)
  have dc : ∀ x : ℝ, cos (2 * x) = 1 - 2 * (sin x * sin x) := fun x => by rw [cos_two_mul]; linarith [sin_sq_add_cos_sq x]
  have ds : ∀ x : ℝ, sin (2 * x) = 2 * (sin x * cos x) := fun x => by rw [sin_two_mul]; ring
  have p1 := prod (by norm_num) (by norm_num) s1 s2 c1 c2
  have C1 : 0.9950041 < cos 0.1 ∧ cos 0.1 < 0.9950042 := by rw [show (0.1 : ℝ) = 2 * 0.05 by norm_num, dc]; norm_num at *; constructor <;> linarith
  have S1 : 0.0998333 < sin 0.1 ∧ sin 0.1 < 0.0998335 := by rw [show (0.1 : ℝ) = 2 * 0.05 by norm_num, ds]; norm_num at *; constructor <;> linarith
  have q1 := prod (by norm_num) (by norm_num) S1.1 S1.2 S1.1 S1.2
  have p2 := prod (by norm_num) (by norm_num) S1.1 S1.2 C1.1 C1.2
  have C2 : 0.9800665 < cos 0.2 ∧ cos 0.2 < 0.9800667 := by rw [show (0.2 : ℝ) = 2 * 0.1 by norm_num, dc]; norm_num at *; constructor <;> linarith
  have S2 : 0.198669 < sin 0.2 ∧ sin 0.2 < 0.1986696 := by rw [show (0.2 : ℝ) = 2 * 0.1 by norm_num, ds]; norm_num at *; constructor <;> linarith
  have q2 := prod (by norm_num) (by norm_num) S2.1 S2.2 S2.1 S2.2
  have p3 := prod (by norm_num) (by norm_num) S2.1 S2.2 C2.1 C2.2
  have C4 : 0.9210607 < cos 0.4 ∧ cos 0.4 < 0.9210613 := by rw [show (0.4 : ℝ) = 2 * 0.2 by norm_num, dc]; norm_num at *; constructor <;> linarith
  have S4 : 0.3894176 < sin 0.4 ∧ sin 0.4 < 0.389419 := by rw [show (0.4 : ℝ) = 2 * 0.2 by norm_num, ds]; norm_num at *; constructor <;> linarith
  have q4 := prod (by norm_num) (by norm_num) S4.1 S4.2 S4.1 S4.2
  have p4 := prod (by norm_num) (by norm_num) S4.1 S4.2 C4.1 C4.2
  have C8 : 0.6967056 < cos 0.8 ∧ cos 0.8 < 0.6967079 := by rw [show (0.8 : ℝ) = 2 * 0.4 by norm_num, dc]; norm_num at *; constructor <;> linarith
  have S8 : 0.7173544 < sin 0.8 ∧ sin 0.8 < 0.7173576 := by rw [show (0.8 : ℝ) = 2 * 0.4 by norm_num, ds]; norm_num at *; constructor <;> linarith
  have r1 := prod (by norm_num) (by norm_num) C4.1 C4.2 C2.1 C2.2
  have r2 := prod (by norm_num) (by norm_num) S4.1 S4.2 S2.1 S2.2
  have r3 := prod (by norm_num) (by norm_num) S4.1 S4.2 C2.1 C2.2
  have r4 := prod (by norm_num) (by norm_num) C4.1 C4.2 S2.1 S2.2
  have C6 : 0.825334 < cos 0.6 ∧ cos 0.6 < 0.825337 := by rw [show (0.6 : ℝ) = 0.4 + 0.2 by norm_num, cos_add]; norm_num at *; constructor <;> linarith
  have S6 : 0.56464 < sin 0.6 ∧ sin 0.6 < 0.564645 := by rw [show (0.6 : ℝ) = 0.4 + 0.2 by norm_num, sin_add]; norm_num at *; constructor <;> linarith
  exact ⟨⟨C2.1, C2.2, S2.1, S2.2⟩, ⟨C4.1, C4.2, S4.1, S4.2⟩, ⟨C6.1, C6.2, S6.1, S6.2⟩, C8.1, C8.2, S8.1, S8.2⟩

/-- Točna rešitev s'' + 2s' + 5s = 0, s(0) = 1, s'(0) = 0.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#euler-tocna
besedilo: »Točna rešitev je $s = e^{-t}\left(\cos 2t + \frac12\sin 2t\right)$.« -/
theorem euler_tocna (s p : ℝ → ℝ) (h : S2 0 1 (-5) (-2) (fun _ => 0) (fun _ => 0) s p) (h0 : s 0 = 1) (h1 : p 0 = 0) : ∀ t, s t = exp (-t) * (cos (2 * t) + 1 / 2 * sin (2 * t)) := fun t =>
  congrFun ((zac2 (X := fun t => exp (-t) * (cos (2 * t) + 1 / 2 * sin (2 * t))) (Y := fun t => exp (-t) * (-5 / 2 * sin (2 * t))) (fun t =>
    ⟨((hexpn t).mul ((hcos 2 t).add ((hsin 2 t).const_mul (1 / 2)))).congr_deriv (by simp only [Pi.add_apply]; ring), ((hexpn t).mul ((hsin 2 t).const_mul (-5 / 2))).congr_deriv (by ring)⟩)
    (by norm_num) (by norm_num) s p).1 ⟨h, h0, h1⟩).1 t

example := euler_tocna (fun t => exp (-t) * (cos (2 * t) + 1 / 2 * sin (2 * t))) (fun t => exp (-t) * (-5 / 2 * sin (2 * t))) (fun t =>
    ⟨((hexpn t).mul ((hcos 2 t).add ((hsin 2 t).const_mul (1 / 2)))).congr_deriv (by simp only [Pi.add_apply]; ring), ((hexpn t).mul ((hsin 2 t).const_mul (-5 / 2))).congr_deriv (by ring)⟩)
    (by norm_num) (by norm_num)

/-- Tabela: Euler 1, 0,95, 0,86, 0,741 in točne vrednosti 0,977, 0,914, 0,821, 0,707.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#euler-tabela
besedilo: »| $0{,}4$ | $0{,}741$ | $0{,}707$ |« -/
theorem euler_tabela : ((eul 0.1 1).1 = 1 ∧ (eul 0.1 2).1 = 0.95 ∧ (eul 0.1 3).1 = 0.86 ∧ |(eul 0.1 4).1 - 0.741| ≤ 0.0005) ∧
    |exp (-0.1) * (cos 0.2 + 1 / 2 * sin 0.2) - 0.977| < 0.0005 ∧ |exp (-0.2) * (cos 0.4 + 1 / 2 * sin 0.4) - 0.914| < 0.0005 ∧
    |exp (-0.3) * (cos 0.6 + 1 / 2 * sin 0.6) - 0.821| < 0.0005 ∧ |exp (-0.4) * (cos 0.8 + 1 / 2 * sin 0.8) - 0.707| < 0.0005 := by
  obtain ⟨⟨a1, a2, a3, a4⟩, ⟨b1, b2, b3, b4⟩, ⟨c1, c2, c3, c4⟩, d1, d2, d3, d4⟩ := trig
  have g1 := exp_neg_one_gt_d9
  have g2 := exp_neg_one_lt_d9
  have e10 : exp (-0.1) ^ 10 = exp (-1) := by rw [← exp_nat_mul]; norm_num
  have l1 : 0.904837 < exp (-0.1) := lt_of_pow_lt_pow_left₀ 10 (exp_pos _).le (by rw [e10]; norm_num at *; linarith)
  have u1 : exp (-0.1) < 0.904838 := lt_of_pow_lt_pow_left₀ 10 (by norm_num) (by rw [e10]; norm_num at *; linarith)
  have e2 : exp (-0.2) = exp (-0.1) * exp (-0.1) := by rw [← exp_add]; norm_num
  have e3 : exp (-0.3) = exp (-0.2) * exp (-0.1) := by rw [← exp_add]; norm_num
  have e4 : exp (-0.4) = exp (-0.2) * exp (-0.2) := by rw [← exp_add]; norm_num
  have p2 := prod (by norm_num) (by norm_num) l1 u1 l1 u1
  rw [← e2] at p2
  have p3 := prod (by norm_num) (by norm_num) p2.1 p2.2 l1 u1
  have p4 := prod (by norm_num) (by norm_num) p2.1 p2.2 p2.1 p2.2
  rw [← e3] at p3
  rw [← e4] at p4
  have k1 := prod (a := 0.904837) (b := 0.904838) (c := 1.079401) (d := 1.0794015) (y := cos 0.2 + 1 / 2 * sin 0.2) (by norm_num) (by norm_num) l1 u1 (by norm_num at *; linarith) (by norm_num at *; linarith)
  have k2 := prod (c := 1.1157695) (d := 1.1157708) (y := cos 0.4 + 1 / 2 * sin 0.4) (by norm_num) (by norm_num) p2.1 p2.2 (by norm_num at *; linarith) (by norm_num at *; linarith)
  have k3 := prod (c := 1.107654) (d := 1.10766) (y := cos 0.6 + 1 / 2 * sin 0.6) (by norm_num) (by norm_num) p3.1 p3.2 (by norm_num at *; linarith) (by norm_num at *; linarith)
  have k4 := prod (c := 1.0553828) (d := 1.0553867) (y := cos 0.8 + 1 / 2 * sin 0.8) (by norm_num) (by norm_num) p4.1 p4.2 (by norm_num at *; linarith) (by norm_num at *; linarith)
  refine ⟨by norm_num [eul, abs_le], ?_, ?_, ?_, ?_⟩
  · exact meja (lt_trans (by norm_num) k1.1) (lt_trans k1.2 (by norm_num))
  · exact meja (lt_trans (by norm_num) k2.1) (lt_trans k2.2 (by norm_num))
  · exact meja (lt_trans (by norm_num) k3.1) (lt_trans k3.2 (by norm_num))
  · exact meja (lt_trans (by norm_num) k4.1) (lt_trans k4.2 (by norm_num))

/-- S korakom 0,01 je približek v t = 0,4 (40 korakov) 0,710.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#euler-fini
besedilo: »Pri desetkrat manjšem koraku dobimo v $t = 0{,}4$ že $0{,}710$.« -/
theorem euler_fini : |(eul (1 / 100) 40).1 - 0.710| < 0.0005 := by
  norm_num [eul, abs_lt]

/-! ## Bolj natančno -/

/-- Matrična eksponentna funkcija: x = e^(tA)x₀ je edina rešitev x' = Ax, x(0) = x₀.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#matricna-eksponentna
besedilo: »Členoma odvajamo in dobimo $(e^{At})' = Ae^{At}$, zato je $\vec x = e^{At}\vec x_0$ rešitev začetnega problema.« -/
theorem matricna_eksponentna {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : (∀ t i j, HasDerivAt (fun t : ℝ => NormedSpace.exp (t • A) i j) ((A * NormedSpace.exp (t • A)) i j) t) ∧
    NormedSpace.exp ((0 : ℝ) • A) = 1 ∧ ∀ (x₀ : Fin n → ℝ) (x : ℝ → Fin n → ℝ), (ResK A (fun _ => 0) x ∧ x 0 = x₀) ↔ x = fun t => NormedSpace.exp (t • A) *ᵥ x₀ := by
  have h : ∀ t i j, HasDerivAt (fun t : ℝ => NormedSpace.exp (t • A) i j) ((A * NormedSpace.exp (t • A)) i j) t := by
    let _ : NormedRing (Matrix (Fin n) (Fin n) ℝ) := Matrix.linftyOpNormedRing
    let _ : NormedAlgebra ℝ (Matrix (Fin n) (Fin n) ℝ) := Matrix.linftyOpNormedAlgebra
    intro t i j
    have h1 := hasDerivAt_exp_smul_const' (𝕂 := ℝ) A t
    let T : Matrix (Fin n) (Fin n) ℝ →L[ℝ] ℝ := LinearMap.toContinuousLinearMap (Matrix.entryLinearMap ℝ ℝ i j)
    exact T.hasFDerivAt.comp_hasDerivAt t h1
  have h0 : NormedSpace.exp ((0 : ℝ) • A) = 1 := by rw [zero_smul, NormedSpace.exp_zero]
  have hr : ∀ x₀ : Fin n → ℝ, ResK A (fun _ => 0) (fun t => NormedSpace.exp (t • A) *ᵥ x₀) := fun x₀ t => by
    refine ((variacija (I := univ) (A := fun _ => A) (Φ := fun t => NormedSpace.exp (t • A)) (f := fun _ => 0) (C := fun _ => x₀) (C' := fun _ => 0) (fun t _ => h t)
      (fun t _ => hasDerivAt_const t x₀)).1 t (mem_univ t)).congr_deriv ?_
    rw [Matrix.mulVec_zero, Matrix.mulVec_mulVec]
  refine ⟨h, h0, fun x₀ x => ⟨fun ⟨h1, h2⟩ => enolK h1 (hr x₀) (t₀ := 0) (by rw [h2, h0, Matrix.one_mulVec]), ?_⟩⟩
  rintro rfl
  exact ⟨hr x₀, by simp only [h0, Matrix.one_mulVec]⟩

/-- e^(A+B) = e^A e^B za matriki, ki komutirata.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#exp-vsota
besedilo: »Pravilo $e^{A+B} = e^Ae^B$ zanesljivo velja, kadar matriki komutirata, $AB = BA$« -/
theorem exp_vsota {n : ℕ} {A B : Matrix (Fin n) (Fin n) ℝ} (h : A * B = B * A) : NormedSpace.exp (A + B) = NormedSpace.exp A * NormedSpace.exp B := Matrix.exp_add_of_commute A B h

example := exp_vsota (A := (1 : Matrix (Fin 1) (Fin 1) ℝ)) (B := 1) rfl

/-- Variacija konstant z matrično eksponentno funkcijo: edina rešitev x' = Ax + f, x(0) = x₀, za zvezen f.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#variacija-eksponentna
besedilo: »$$\vec x(t) = e^{At}\vec x_0 + \int_0^t e^{A(t-\tau)}\vec f(\tau)\,d\tau.$$« -/
theorem variacija_eksponentna {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) {f : ℝ → Fin n → ℝ} (hf : ∀ i, Continuous fun t => f t i) (x₀ : Fin n → ℝ) (x : ℝ → Fin n → ℝ) :
    (ResK A f x ∧ x 0 = x₀) ↔ x = fun t => NormedSpace.exp (t • A) *ᵥ x₀ + ∫ s in (0 : ℝ)..t, NormedSpace.exp ((t - s) • A) *ᵥ f s := by
  obtain ⟨h1, h2, h3⟩ := matricna_eksponentna A
  have hs : ∀ t s : ℝ, NormedSpace.exp ((t - s) • A) = NormedSpace.exp (t • A) * NormedSpace.exp ((-s) • A) := fun t s => by
    rw [← exp_vsota (by rw [smul_mul_smul_comm, smul_mul_smul_comm, mul_comm]), ← add_smul, sub_eq_add_neg]
  have hi : ∀ s : ℝ, (NormedSpace.exp (s • A))⁻¹ = NormedSpace.exp ((-s) • A) := fun s => Matrix.inv_eq_right_inv (by rw [← hs, sub_self, h2])
  have hd : ∀ t ∈ (univ : Set ℝ), (NormedSpace.exp (t • A)).det ≠ 0 := fun t _ h => by
    have := congrArg Matrix.det (hs t t)
    rw [sub_self, h2, Matrix.det_mul, h, zero_mul, Matrix.det_one] at this
    exact one_ne_zero this
  have hg : Continuous fun s => NormedSpace.exp ((-s) • A) *ᵥ f s := by
    refine continuous_pi fun i => ?_
    simp only [Matrix.mulVec, dotProduct]
    refine continuous_finsetSum _ fun j _ => Continuous.mul ?_ (hf j)
    exact (continuous_iff_continuousAt.2 fun t => (h1 t i j).continuousAt).comp continuous_neg
  have hp : ResK A f (fun t => NormedSpace.exp (t • A) *ᵥ x₀ + ∫ s in (0 : ℝ)..t, NormedSpace.exp ((t - s) • A) *ᵥ f s) := by
    have k1 := variacija_formula isOpen_univ isPreconnected_univ (A := fun _ => A) (Φ := fun t => NormedSpace.exp (t • A)) (f := f) (fun t _ => h1 t) hd
      (fun i => (hf i).continuousOn) (mem_univ 0)
    refine resK.2 ((nehomogena k1 _).2 ⟨_, resK.1 ((h3 x₀ _).2 rfl).1, funext fun t => congrArg _ ?_⟩)
    have := ContinuousLinearMap.intervalIntegral_comp_comm (LinearMap.toContinuousLinearMap (Matrix.toLin' (NormedSpace.exp (t • A)))) (hg.intervalIntegrable (μ := MeasureTheory.volume) 0 t)
    simp only [LinearMap.coe_toContinuousLinearMap', Matrix.toLin'_apply] at this
    simp only [hi, hs t, ← Matrix.mulVec_mulVec]
    exact this
  have h0 : (fun t => NormedSpace.exp (t • A) *ᵥ x₀ + ∫ s in (0 : ℝ)..t, NormedSpace.exp ((t - s) • A) *ᵥ f s) 0 = x₀ := by
    simp only [intervalIntegral.integral_same, h2, Matrix.one_mulVec, add_zero]
  exact ⟨fun ⟨a, b⟩ => enolK a hp (t₀ := 0) (b.trans h0.symm), by rintro rfl; exact ⟨hp, h0⟩⟩

example := (variacija_eksponentna (0 : Matrix (Fin 1) (Fin 1) ℝ) (f := fun _ => 1) (fun _ => continuous_const) 0 _).2 rfl

/-! ## Pogoste napake in Preveri se -/

/-- Prevedba 2y'' + 8y' + 6y = 10: najprej delimo z 2.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#napaka-deljenje
besedilo: »Pri $2y'' + 8y' + 6y = 10$ moraš najprej deliti z $2$.« -/
theorem napaka_deljenje (y v w : ℝ) : 2 * w + 8 * v + 6 * y = 10 ↔ w = -3 * y - 4 * v + 5 := by constructor <;> intro h <;> linarith

/-- Rešitev sistema za y⁗ + 3y'' + y = sin t obstaja.
pomozno -/
theorem prim4 : ∃ Y : ℝ → Fin 4 → ℝ, ∀ t, HasDerivAt Y ![Y t 1, Y t 2, Y t 3, -Y t 0 - 3 * Y t 2 + sin t] t := by
  obtain ⟨Y, hY, -⟩ := obstoj_enolicnost (n := 4) isOpen_univ isPreconnected_univ (A := fun _ => prev ![1, 0, 3, 0]) (f := fun t => ![0, 0, 0, sin t]) (fun _ _ => continuousOn_const)
    (fun i => by fin_cases i <;> simp <;> fun_prop) (mem_univ 0) 0
  refine ⟨Y, fun t => (hY.1 t (mem_univ t)).congr_deriv ?_⟩
  ext i; fin_cases i <;> simp [prev_mulVec, Fin.sum_univ_four]; ring

/-- y⁗ + 3y'' + y = sin t kot sistem štirih enačb.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#kviz-prevedba
besedilo: »Neznanke so $x_1 = y$, $x_2 = y'$, $x_3 = y''$, $x_4 = y'''$, zadnja enačba je $x_4' = -x_1 - 3x_3 + \sin t$.« -/
theorem kviz_prevedba (Y : ℝ → Fin 4 → ℝ) (h : ∀ t, HasDerivAt Y ![Y t 1, Y t 2, Y t 3, -Y t 0 - 3 * Y t 2 + sin t] t) :
    (∀ (i : Fin 4) t, iteratedDeriv i (fun t => Y t 0) t = Y t i) ∧ ∀ t, iteratedDeriv 4 (fun t => Y t 0) t + 3 * iteratedDeriv 2 (fun t => Y t 0) t + Y t 0 = sin t := by
  have k := of_sis (n := 4) four_pos isOpen_univ (a := fun i _ => (![1, 0, 3, 0] : Fin 4 → ℝ) i) (f := sin) (Y := Y) fun t _ => (h t).congr_deriv (by
    ext i; fin_cases i <;> simp [Fin.sum_univ_four]; ring)
  refine ⟨fun i t => k.1 i t (mem_univ t), fun t => ?_⟩
  have := k.2.2 t (mem_univ t)
  simp [Fin.sum_univ_four] at this
  linarith

example := kviz_prevedba prim4.choose prim4.choose_spec

/-- Razmerje y/x → 3/2.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#kviz-razmerje
besedilo: »$\lambda^2 - 3\lambda - 4 = (\lambda-4)(\lambda+1)$. Za $\lambda = 4$ je $-3x + 2y = 0$, torej $\frac{y}{x} = \frac32$. Člen z $e^{4t}$ prevlada.« -/
theorem kviz_razmerje : (∀ l : ℝ, (!![1, 2; 3, 2] - l • (1 : Matrix (Fin 2) (Fin 2) ℝ)).det = l ^ 2 - 3 * l - 4 ∧ l ^ 2 - 3 * l - 4 = (l - 4) * (l + 1)) ∧ (3 : ℝ) / 2 = 1.5 ∧
    ∀ x y : ℝ → ℝ, S2 1 2 3 2 (fun _ => 0) (fun _ => 0) x y → 0 < x 0 → 0 < y 0 → Tendsto (fun t => y t / x t) atTop (𝓝 (3 / 2)) := by
  refine ⟨fun l => ⟨by rw [karakteristicna.2]; ring, by ring⟩, by norm_num, fun x y h h1 h2 => ?_⟩
  obtain ⟨A, hA⟩ : ∃ A, A = (x 0 + y 0) / 5 := ⟨_, rfl⟩
  obtain ⟨B, hB⟩ : ∃ B, B = (3 * x 0 - 2 * y 0) / 5 := ⟨_, rfl⟩
  have hA0 : 0 < A := by rw [hA]; positivity
  have e := (zac2 (X := fun t => 2 * A * exp (4 * t) + B * exp (-1 * t)) (Y := fun t => 3 * A * exp (4 * t) - B * exp (-1 * t)) (fun t =>
    ⟨(((hexp 4 t).const_mul (2 * A)).add ((hexp (-1) t).const_mul B)).congr_deriv (by ring), (((hexp 4 t).const_mul (3 * A)).sub ((hexp (-1) t).const_mul B)).congr_deriv (by ring)⟩)
    (p := x 0) (q := y 0) (by rw [hA, hB]; norm_num; ring) (by rw [hA, hB]; norm_num; ring) x y).1 ⟨h, rfl, rfl⟩
  have l := (lim0 (show (-5 : ℝ) < 0 by norm_num)).const_mul B
  have k := (l.const_sub (3 * A)).div (l.const_add (2 * A)) (by simp; exact hA0.ne')
  rw [mul_zero, sub_zero, add_zero, show 3 * A / (2 * A) = 3 / 2 by field_simp] at k
  refine k.congr fun t => ?_
  have m : exp (-1 * t) = exp (-5 * t) * exp (4 * t) := by rw [← exp_add]; congr 1; ring
  simp only [Pi.div_apply]
  rw [congrFun e.1 t, congrFun e.2 t, m, show 3 * A * exp (4 * t) - B * (exp (-5 * t) * exp (4 * t)) = (3 * A - B * exp (-5 * t)) * exp (4 * t) by ring,
    show 2 * A * exp (4 * t) + B * (exp (-5 * t) * exp (4 * t)) = (2 * A + B * exp (-5 * t)) * exp (4 * t) by ring, mul_div_mul_right _ _ (exp_pos _).ne']

example := kviz_razmerje.2.2 _ _ (last2 (k := 4) (A := 2) (B := 3) (by norm_num) (by norm_num)) (by norm_num) (by norm_num)

/-- 2y'' + 6y' + 4y = 8 po deljenju z 2.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#kviz-deljenje
besedilo: »Najprej $y'' + 3y' + 2y = 4$, nato $x_2' = -2x_1 - 3x_2 + 4$.« -/
theorem kviz_deljenje (y v w : ℝ) : (2 * w + 6 * v + 4 * y = 8 ↔ w + 3 * v + 2 * y = 4) ∧ (w + 3 * v + 2 * y = 4 ↔ w = -2 * y - 3 * v + 4) := by
  constructor <;> constructor <;> intro h <;> linarith

/-- Odziv na hitrost: sled −2, determinanta 4, λ = −1 ± i√3 in nihanje zamre.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#kviz-trgovec
besedilo: »Člen $-2p$ da sled $-2$ in determinanto $4$, zato $\lambda = -1 \pm i\sqrt3$ in nihanje zamre.« -/
theorem kviz_trgovec : ((!![0, 1; -4, -2] : Matrix (Fin 2) (Fin 2) ℝ).trace = -2 ∧ (!![0, 1; -4, -2] : Matrix (Fin 2) (Fin 2) ℝ).det = 4) ∧
    (∀ z : ℂ, z ^ 2 + 2 * z + 4 = 0 ↔ z = -1 + Complex.I * (√3 : ℝ) ∨ z = -1 - Complex.I * (√3 : ℝ)) ∧
    ∀ s p, S2 0 1 (-4) (-2) (fun _ => 0) (fun _ => 0) s p → Tendsto s atTop (𝓝 0) ∧ Tendsto p atTop (𝓝 0) := by
  have h : ((√3 : ℝ) : ℂ) ^ 2 = 3 := by exact_mod_cast sq_sqrt (show (0 : ℝ) ≤ 3 by norm_num)
  refine ⟨⟨by rw [Matrix.trace_fin_two_of]; norm_num, by rw [Matrix.det_fin_two_of]; norm_num⟩, fun z => ?_, fun s p h => stab2 (by norm_num) (by norm_num) h⟩
  rw [show z ^ 2 + 2 * z + 4 = (z - (-1 + Complex.I * (√3 : ℝ))) * (z - (-1 - Complex.I * (√3 : ℝ))) by linear_combination ((√3 : ℝ) : ℂ) ^ 2 * Complex.I_sq - h, mul_eq_zero, sub_eq_zero, sub_eq_zero]

example := kviz_trgovec.2.2 _ _ (nic2 0 1 (-4) (-2))

/-- Odziv samo na zalogo, p' = −ks: pri k = 9 sta lastni vrednosti ±3i, pri k = 1 pa ±i; pri vsakem k > 0 ima vsaka rešitev periodo 2π/√k (pri 9 krajšo,
pri 1 daljšo kot pri sedanjem k = 4), proti 0 gre le ničelna zaloga.
trditev: UNI-ULFS-ANDE/sistemi-diferencialnih-enacb#kviz-trgovec-odziv
besedilo: »Lastni vrednosti sta potem $\pm3i$: nihanje je le hitrejše, zamira pa še vedno ne.« -/
theorem kviz_trgovec_odziv : (∀ z : ℂ, z ^ 2 + 9 = 0 ↔ z = 3 * Complex.I ∨ z = -(3 * Complex.I)) ∧ (∀ z : ℂ, z ^ 2 + 1 = 0 ↔ z = Complex.I ∨ z = -Complex.I) ∧
    (∀ k l : ℝ, (!![0, 1; -k, 0] - l • (1 : Matrix (Fin 2) (Fin 2) ℝ)).det = l ^ 2 + k) ∧ (2 * π / √9 < 2 * π / √4 ∧ 2 * π / √4 < 2 * π / √1) ∧
    ∀ k : ℝ, 0 < k → ∀ s p, S2 0 1 (-k) 0 (fun _ => 0) (fun _ => 0) s p → (∀ t, s (t + 2 * π / √k) = s t ∧ p (t + 2 * π / √k) = p t) ∧ (Tendsto s atTop (𝓝 0) → ∀ t, s t = 0) := by
  refine ⟨fun z => ?_, fun z => ?_, fun k l => ?_, ?_, fun k hk s p h => ?_⟩
  · rw [show z ^ 2 + 9 = (z - 3 * Complex.I) * (z + 3 * Complex.I) by linear_combination 9 * Complex.I_sq, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]
  · rw [show z ^ 2 + 1 = (z - Complex.I) * (z + Complex.I) by linear_combination Complex.I_sq, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]
  · rw [karakteristicna.2]; ring
  · exact ⟨div_lt_div_of_pos_left two_pi_pos (by norm_num) (sqrt_lt_sqrt (by norm_num) (by norm_num)),
      div_lt_div_of_pos_left two_pi_pos (by norm_num) (sqrt_lt_sqrt zero_le_one (by norm_num))⟩
  · have hw : 0 < √k := sqrt_pos.2 hk
    have q := (sredisce hw (add_zero 0) (by rw [sq_sqrt hk.le]; ring)).2 s p h
    exact ⟨q, per_nic (by positivity) fun t => (q t).1⟩

example := (kviz_trgovec_odziv.2.2.2.2 9 (by norm_num) (fun t => cos (3 * t)) (fun t => -3 * sin (3 * t))
  fun t => ⟨(hcos 3 t).congr_deriv (by ring), ((hsin 3 t).const_mul (-3)).congr_deriv (by ring)⟩).1 0
example := (kviz_trgovec_odziv.2.2.2.2 9 (by norm_num) _ _ (nic2 0 1 (-9) 0)).2 tendsto_const_nhds 0

end Evklid.Lekcije.UNI_ULFS_ANDE.SistemiDiferencialnihEnacb
