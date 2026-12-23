/-
vir: content/lessons/UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost.md
sha256: f60f14d051803ac7a87bc263e921c7457347673b84828e4aebcd7eecfb7a5f96
Model: prostor s skalarnim produktom je `InnerProductSpace ℝ V`, ⟨u, v⟩ je `⟪u, v⟫_ℝ`, norma je `‖v‖`; lastnosti
poljubnega predpisa zbere `JeSkalarni`. ℝⁿ je `EuclideanSpace ℝ (Fin n)`, vektorji s številkami so `v2`, `v3`, `v4`. Projekcija na
vektor je `proj u v`, projekcija na podprostor z ortogonalno bazo u je vsota `projW u v`, ogrinjača `Submodule.span`, W^⊥ je `Wᗮ`,
Gram-Schmidtov postopek je `InnerProductSpace.gramSchmidt`, kot je `InnerProductGeometry.angle`. Polinomi so `Polynomial ℝ`, `P a b c` je
a + bx + cx², `ip p q` je ∫₀¹ p q dx, dolžina polinoma je √(ip p p). Enote (stopinje) so izpuščene.
Ni v Leanu: zgodba o Cereri in meritve temperature kot opis, slika projekcije, simulacija, približek kota 42,8° (dokazani so normi, kosinus in da
je kot oster), kompleksni skalarni produkt (konjugirana simetričnost), razcep A = QR, lastni vrednosti projekcije, seznam, kaj znati za izpit,
trditev, da vsota senc na neortogonalni bazi ni projekcija (splošno), ustavitev postopka pri odvisnih vektorjih v splošnem (dokazan je primer v₂ = 2v₁).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFMF_ALGEBRA1.SkalarniProduktInOrtogonalnost

open InnerProductSpace

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Predpis s je skalarni produkt: simetričen, linearen v prvem faktorju, pozitivno definiten. -/
def JeSkalarni {U : Type*} [AddCommGroup U] [Module ℝ U] (s : U → U → ℝ) : Prop :=
  (∀ u v, s u v = s v u) ∧ (∀ (a : ℝ) u w v, s (a • u + w) v = a * s u v + s w v) ∧ ∀ v, 0 ≤ s v v ∧ (s v v = 0 ↔ v = 0)

/-- Projekcija vektorja v na vektor u. -/
noncomputable def proj (u v : V) : V := (⟪v, u⟫_ℝ / ⟪u, u⟫_ℝ) • u

/-- Vsota projekcij na vektorje u₁, …, u_k. -/
noncomputable def projW {k : ℕ} (u : Fin k → V) (v : V) : V := ∑ j, proj (u j) v

/-- Vektor iz ℝ². -/
noncomputable def v2 (a b : ℝ) : EuclideanSpace ℝ (Fin 2) := !₂[a, b]
/-- Vektor iz ℝ³. -/
noncomputable def v3 (a b c : ℝ) : EuclideanSpace ℝ (Fin 3) := !₂[a, b, c]
/-- Vektor iz ℝ⁴. -/
noncomputable def v4 (a b c d : ℝ) : EuclideanSpace ℝ (Fin 4) := !₂[a, b, c, d]

/-! ## Pomožni izreki -/

/-- Pomožno.
pomozno -/
theorem ip2 (a b d e : ℝ) : ⟪v2 a b, v2 d e⟫_ℝ = a * d + b * e := by
  simp [v2, PiLp.inner_apply, Fin.sum_univ_succ]; ring
/-- Pomožno.
pomozno -/
theorem ip3 (a b c d e f : ℝ) : ⟪v3 a b c, v3 d e f⟫_ℝ = a * d + b * e + c * f := by
  simp [v3, PiLp.inner_apply, Fin.sum_univ_succ]; ring
/-- Pomožno.
pomozno -/
theorem ip4 (a b c d e f g h : ℝ) : ⟪v4 a b c d, v4 e f g h⟫_ℝ = a * e + b * f + c * g + d * h := by
  simp [v4, PiLp.inner_apply, Fin.sum_univ_succ]; ring
/-- Pomožno.
pomozno -/
theorem al2 (a b d e t : ℝ) : v2 a b + v2 d e = v2 (a + d) (b + e) ∧ v2 a b - v2 d e = v2 (a - d) (b - e) ∧
    t • v2 a b = v2 (t * a) (t * b) := by
  refine ⟨?_, ?_, ?_⟩ <;> ext i <;> fin_cases i <;> simp [v2]
/-- Pomožno.
pomozno -/
theorem al3 (a b c d e f t : ℝ) : v3 a b c + v3 d e f = v3 (a + d) (b + e) (c + f) ∧
    v3 a b c - v3 d e f = v3 (a - d) (b - e) (c - f) ∧ t • v3 a b c = v3 (t * a) (t * b) (t * c) := by
  refine ⟨?_, ?_, ?_⟩ <;> ext i <;> fin_cases i <;> simp [v3]
/-- Pomožno.
pomozno -/
theorem al4 (a b c d e f g h t : ℝ) : v4 a b c d + v4 e f g h = v4 (a + e) (b + f) (c + g) (d + h) ∧
    v4 a b c d - v4 e f g h = v4 (a - e) (b - f) (c - g) (d - h) ∧ t • v4 a b c d = v4 (t * a) (t * b) (t * c) (t * d) := by
  refine ⟨?_, ?_, ?_⟩ <;> ext i <;> fin_cases i <;> simp [v4]
/-- Pomožno.
pomozno -/
theorem ad3 (a b c d e f : ℝ) : v3 a b c + v3 d e f = v3 (a + d) (b + e) (c + f) := (al3 a b c d e f 0).1
/-- Pomožno.
pomozno -/
theorem sb3 (a b c d e f : ℝ) : v3 a b c - v3 d e f = v3 (a - d) (b - e) (c - f) := (al3 a b c d e f 0).2.1
/-- Pomožno.
pomozno -/
theorem sm3 (a b c t : ℝ) : t • v3 a b c = v3 (t * a) (t * b) (t * c) := (al3 a b c 0 0 0 t).2.2
/-- Pomožno.
pomozno -/
theorem ad4 (a b c d e f g h : ℝ) : v4 a b c d + v4 e f g h = v4 (a + e) (b + f) (c + g) (d + h) := (al4 a b c d e f g h 0).1
/-- Pomožno.
pomozno -/
theorem sb4 (a b c d e f g h : ℝ) : v4 a b c d - v4 e f g h = v4 (a - e) (b - f) (c - g) (d - h) := (al4 a b c d e f g h 0).2.1
/-- Pomožno.
pomozno -/
theorem sm4 (a b c d t : ℝ) : t • v4 a b c d = v4 (t * a) (t * b) (t * c) (t * d) := (al4 a b c d 0 0 0 0 t).2.2
/-- Pomožno.
pomozno -/
theorem en4 (a b c d e f g h : ℝ) : v4 a b c d = v4 e f g h ↔ (a = e ∧ b = f ∧ c = g ∧ d = h) := by
  constructor
  · intro hh
    exact ⟨by simpa [v4] using congrFun (congrArg WithLp.ofLp hh) 0, by simpa [v4] using congrFun (congrArg WithLp.ofLp hh) 1,
      by simpa [v4] using congrFun (congrArg WithLp.ofLp hh) 2, by simpa [v4] using congrFun (congrArg WithLp.ofLp hh) 3⟩
  · rintro ⟨rfl, rfl, rfl, rfl⟩; rfl
/-- Pomožno.
pomozno -/
theorem vek4 (x : EuclideanSpace ℝ (Fin 4)) : x = v4 (x 0) (x 1) (x 2) (x 3) := by
  ext i; fin_cases i <;> simp [v4]
/-- Pomožno: norma je koren skalarnega produkta.
pomozno -/
theorem nr (v : V) : ‖v‖ = √⟪v, v⟫_ℝ := norm_eq_sqrt_real_inner v
/-- Pomožno: vrednost norme.
pomozno -/
theorem nrv {v : V} {r : ℝ} (h0 : 0 ≤ r) (h : ⟪v, v⟫_ℝ = r * r) : ‖v‖ = r := by
  rw [nr, h, Real.sqrt_mul_self h0]
/-- Pomožno.
pomozno -/
theorem vsota {k : ℕ} (u : Fin k → V) (h : ∀ i j, i ≠ j → ⟪u i, u j⟫_ℝ = 0) (c : Fin k → ℝ) (j : Fin k) :
    ⟪∑ i, c i • u i, u j⟫_ℝ = c j * ⟪u j, u j⟫_ℝ := by
  rw [sum_inner, Finset.sum_eq_single j]
  · rw [real_inner_smul_left]
  · intro i _ hij; rw [real_inner_smul_left, h i j hij, mul_zero]
  · intro hj; exact absurd (Finset.mem_univ j) hj
/-- Pomožno: vsota projekcij leži v ogrinjači, ostanek je pravokoten nanjo.
pomozno -/
theorem projW_lastnost {k : ℕ} (u : Fin k → V) (h : ∀ i j, i ≠ j → ⟪u i, u j⟫_ℝ = 0) (v : V) :
    projW u v ∈ Submodule.span ℝ (Set.range u) ∧ ∀ w ∈ Submodule.span ℝ (Set.range u), ⟪v - projW u v, w⟫_ℝ = 0 := by
  constructor
  · exact Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨j, rfl⟩)
  · intro w hw
    induction hw using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨j, rfl⟩ := hx
      unfold projW proj
      rw [inner_sub_left, vsota u h]
      by_cases h0 : ⟪u j, u j⟫_ℝ = 0
      · rw [inner_self_eq_zero.1 h0]; simp
      · field_simp; ring
    | zero => simp
    | add x y _ _ hx hy => rw [inner_add_right, hx, hy, add_zero]
    | smul a x _ hx => rw [real_inner_smul_right, hx, mul_zero]
/-- Pomožno: Pitagora za projekcijo.
pomozno -/
theorem pit {W : Submodule ℝ V} {v p w : V} (hp : p ∈ W) (h : ∀ w ∈ W, ⟪v - p, w⟫_ℝ = 0) (hw : w ∈ W) :
    ‖v - w‖ ^ 2 = ‖v - p‖ ^ 2 + ‖p - w‖ ^ 2 := by
  have h1 : v - w = (v - p) + (p - w) := by abel
  rw [h1, norm_add_sq_real, h _ (W.sub_mem hp hw)]; ring
/-- Pomožno: najbližja točka.
pomozno -/
theorem najb {W : Submodule ℝ V} {v p w : V} (hp : p ∈ W) (h : ∀ w ∈ W, ⟪v - p, w⟫_ℝ = 0) (hw : w ∈ W) :
    ‖v - p‖ ≤ ‖v - w‖ ∧ (‖v - p‖ = ‖v - w‖ ↔ w = p) := by
  have h1 := pit hp h hw
  constructor
  · exact (sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).1 (by nlinarith [sq_nonneg ‖p - w‖])
  · constructor
    · intro h2; rw [h2] at h1
      have : ‖p - w‖ = 0 := by nlinarith [sq_nonneg ‖p - w‖]
      exact (sub_eq_zero.1 (norm_eq_zero.1 this)).symm
    · rintro rfl; rfl
/-- Pomožno: Cauchy-Schwarz.
pomozno -/
theorem cs (u v : V) : |⟪u, v⟫_ℝ| ≤ ‖u‖ * ‖v‖ := abs_real_inner_le_norm u v
/-- Pomožno: enakost v Cauchy-Schwarzevi neenakosti.
pomozno -/
theorem cs_enakost (u v : V) : |⟪u, v⟫_ℝ| = ‖u‖ * ‖v‖ ↔ ¬ LinearIndependent ℝ ![u, v] := by
  by_cases hu : u = 0
  · subst hu
    simp only [inner_zero_left, abs_zero, norm_zero, zero_mul, true_iff]
    exact fun h => h.ne_zero 0 rfl
  · rw [LinearIndependent.pair_iff' hu]
    push Not
    have hn : 0 < ‖u‖ := norm_pos_iff.2 hu
    constructor
    · intro h
      refine ⟨⟪u, v⟫_ℝ / ‖u‖ ^ 2, ?_⟩
      have h1 : ‖v - (⟪u, v⟫_ℝ / ‖u‖ ^ 2) • u‖ ^ 2 = 0 := by
        rw [norm_sub_sq_real, real_inner_smul_right, norm_smul, real_inner_comm, mul_pow, Real.norm_eq_abs, sq_abs]
        have h2 : ⟪u, v⟫_ℝ ^ 2 = ‖u‖ ^ 2 * ‖v‖ ^ 2 := by rw [← sq_abs, h]; ring
        rw [real_inner_comm] at h2
        field_simp; rw [h2]; ring
      exact (sub_eq_zero.1 (norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 h1))).symm
    · rintro ⟨a, rfl⟩
      rw [real_inner_smul_right, real_inner_self_eq_norm_sq, norm_smul, abs_mul, Real.norm_eq_abs, abs_of_nonneg (sq_nonneg ‖u‖)]
      ring
/-- Pomožno: diskriminanta.
pomozno -/
theorem disk (u v : V) : 4 * ⟪u, v⟫_ℝ ^ 2 - 4 * ‖u‖ ^ 2 * ‖v‖ ^ 2 ≤ 0 ∧ ⟪u, v⟫_ℝ ^ 2 ≤ ‖u‖ ^ 2 * ‖v‖ ^ 2 := by
  have h1 : ⟪u, v⟫_ℝ ^ 2 ≤ ‖u‖ ^ 2 * ‖v‖ ^ 2 := by
    rw [← sq_abs, ← mul_pow]; exact pow_le_pow_left₀ (abs_nonneg _) (cs u v) 2
  exact ⟨by linarith, h1⟩
/-- Pomožno: razvoj kvadrata.
pomozno -/
theorem razvoj (u v : V) (t : ℝ) : 0 ≤ ‖u - t • v‖ ^ 2 ∧ ‖u - t • v‖ ^ 2 = ‖u‖ ^ 2 - 2 * t * ⟪u, v⟫_ℝ + t ^ 2 * ‖v‖ ^ 2 := by
  refine ⟨sq_nonneg _, ?_⟩
  rw [norm_sub_sq_real, real_inner_smul_right, norm_smul, mul_pow, Real.norm_eq_abs, sq_abs]; ring
/-- Pomožno: kvadratni polinom ‖u − tv‖² nima dveh različnih realnih ničel.
pomozno -/
theorem ena_nicla (u v : V) (hv : v ≠ 0) (s t : ℝ) (hs : ‖u‖ ^ 2 - 2 * s * ⟪u, v⟫_ℝ + s ^ 2 * ‖v‖ ^ 2 = 0)
    (ht : ‖u‖ ^ 2 - 2 * t * ⟪u, v⟫_ℝ + t ^ 2 * ‖v‖ ^ 2 = 0) : s = t := by
  rw [← (razvoj u v s).2, sq_eq_zero_iff, norm_eq_zero, sub_eq_zero] at hs
  rw [← (razvoj u v t).2, sq_eq_zero_iff, norm_eq_zero, sub_eq_zero] at ht
  exact smul_left_injective ℝ hv (hs.symm.trans ht)
/-- Pomožno: trikotniška neenakost s kvadrati.
pomozno -/
theorem trik (u v : V) : ‖u + v‖ ^ 2 = ‖u‖ ^ 2 + 2 * ⟪u, v⟫_ℝ + ‖v‖ ^ 2 ∧
    ‖u‖ ^ 2 + 2 * ⟪u, v⟫_ℝ + ‖v‖ ^ 2 ≤ ‖u‖ ^ 2 + 2 * ‖u‖ * ‖v‖ + ‖v‖ ^ 2 ∧
    ‖u‖ ^ 2 + 2 * ‖u‖ * ‖v‖ + ‖v‖ ^ 2 = (‖u‖ + ‖v‖) ^ 2 :=
  ⟨norm_add_sq_real u v, by linarith [le_abs_self ⟪u, v⟫_ℝ, cs u v], by ring⟩
/-- Pomožno: norma ‖−2v‖.
pomozno -/
theorem minus2 (v : V) : ‖(-2 : ℝ) • v‖ = 2 * ‖v‖ ∧ (v ≠ 0 → ‖(-2 : ℝ) • v‖ ≠ -2 * ‖v‖) := by
  have h : ‖(-2 : ℝ) • v‖ = 2 * ‖v‖ := by rw [norm_smul]; norm_num
  refine ⟨h, fun h0 => ?_⟩
  have := norm_pos_iff.2 h0
  rw [h]; intro h1; linarith
/-- Pomožno: ortogonalni neničelni vektorji so neodvisni.
pomozno -/
theorem neodv {k : ℕ} (u : Fin k → V) (h0 : ∀ j, u j ≠ 0) (h : ∀ i j, i ≠ j → ⟪u i, u j⟫_ℝ = 0) : LinearIndependent ℝ u :=
  linearIndependent_of_ne_zero_of_inner_eq_zero h0 fun i j hij => h i j hij
/-- Pomožno: `proj` je Mathlibova projekcija na premico.
pomozno -/
theorem proj_star (u v : V) : proj u v = (Submodule.span ℝ {u}).starProjection v := by
  rw [Submodule.starProjection_singleton, proj, real_inner_self_eq_norm_sq, real_inner_comm]; rfl

/-- Polinom a + bx + cx². -/
noncomputable def P (a b c : ℝ) : Polynomial ℝ :=
  Polynomial.C a + Polynomial.C b * Polynomial.X + Polynomial.C c * Polynomial.X ^ 2
/-- Skalarni produkt ∫₀¹ p(x) q(x) dx. -/
noncomputable def ip (p q : Polynomial ℝ) : ℝ := ∫ x in (0 : ℝ)..1, p.eval x * q.eval x
/-- Pomožno: integral polinoma četrte stopnje.
pomozno -/
theorem int4 (a b c d e : ℝ) : ∫ x in (0 : ℝ)..1, (a + b * x + c * x ^ 2 + d * x ^ 3 + e * x ^ 4) =
    a + b / 2 + c / 3 + d / 4 + e / 5 := by
  have h : ∀ x ∈ Set.uIcc (0 : ℝ) 1, HasDerivAt (fun x : ℝ => a * x + b / 2 * x ^ 2 + c / 3 * x ^ 3 + d / 4 * x ^ 4 + e / 5 * x ^ 5)
      (a + b * x + c * x ^ 2 + d * x ^ 3 + e * x ^ 4) x := fun x _ => by
    have h1 := ((((hasDerivAt_id x).const_mul a).add ((hasDerivAt_pow 2 x).const_mul (b / 2))).add
      ((hasDerivAt_pow 3 x).const_mul (c / 3))).add ((hasDerivAt_pow 4 x).const_mul (d / 4)) |>.add
      ((hasDerivAt_pow 5 x).const_mul (e / 5))
    convert h1 using 1
    · ext y; simp
    · norm_num; ring
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt h (Continuous.intervalIntegrable (by fun_prop) _ _)]
  ring
/-- Pomožno: skalarni produkt polinomov stopnje ≤ 2.
pomozno -/
theorem ipP (a b c d e f : ℝ) : ip (P a b c) (P d e f) =
    a * d + (a * e + b * d) / 2 + (a * f + b * e + c * d) / 3 + (b * f + c * e) / 4 + c * f / 5 := by
  rw [← int4]; unfold ip P
  congr 1; ext x; simp; ring
/-- Pomožno: razlika in večkratnik.
pomozno -/
theorem alP (a b c d e f t : ℝ) : P a b c - P d e f = P (a - d) (b - e) (c - f) ∧ t • P a b c = P (t * a) (t * b) (t * c) := by
  constructor
  · simp only [P, map_sub]; ring
  · simp only [P, map_mul, Polynomial.smul_eq_C_mul]; ring
/-- Pomožno: 1, x in x².
pomozno -/
theorem osn : (1 : Polynomial ℝ) = P 1 0 0 ∧ Polynomial.X = P 0 1 0 ∧ (Polynomial.X : Polynomial ℝ) ^ 2 = P 0 0 1 := by
  simp [P]
/-- Pomožno: ip je skalarni produkt.
pomozno -/
theorem ip_poz (p : Polynomial ℝ) (hp : p ≠ 0) : 0 < ip p p := by
  unfold ip
  have hc : ∃ c ∈ Set.Icc (0 : ℝ) 1, 0 < p.eval c * p.eval c := by
    by_contra hh
    push Not at hh
    apply hp
    refine Polynomial.eq_zero_of_infinite_isRoot p ((Set.Icc_infinite (zero_lt_one' ℝ)).mono fun x hx => ?_)
    exact mul_self_eq_zero.1 (le_antisymm (hh x hx) (mul_self_nonneg _))
  exact intervalIntegral.integral_pos zero_lt_one (by fun_prop) (fun x _ => mul_self_nonneg _) hc
/-- Pomožno: ip je skalarni produkt.
pomozno -/
theorem ip_sk : JeSkalarni ip := by
  refine ⟨fun p q => ?_, fun a p r q => ?_, fun p => ⟨?_, ?_⟩⟩
  · unfold ip; congr 1; ext x; ring
  · unfold ip
    rw [← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_add]
    · congr 1; ext x; simp; ring
    · exact Continuous.intervalIntegrable (by fun_prop) _ _
    · exact Continuous.intervalIntegrable (by fun_prop) _ _
  · by_cases h : p = 0
    · subst h; simp [ip]
    · exact (ip_poz p h).le
  · constructor
    · intro h; by_contra h0; exact (ip_poz p h0).ne' h
    · rintro rfl; simp [ip]

/-! ## Razlaga -/

/-- Standardni skalarni produkt.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#standardni
besedilo: »$$\langle x, y \rangle = x_1 y_1 + x_2 y_2 + \dots + x_n y_n .$$« -/
theorem standardni (n : ℕ) (x y : EuclideanSpace ℝ (Fin n)) : ⟪x, y⟫_ℝ = ∑ i, x i * y i := by
  simp [PiLp.inner_apply, mul_comm]

/-- Zgled v ℝ².
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#zgled-r2
besedilo: »Za $x = (1, 2)$ in $y = (3, -1)$ je $\langle x, y \rangle = 3 - 2 = 1$.« -/
theorem zgled_r2 : ⟪v2 1 2, v2 3 (-1)⟫_ℝ = 3 - 2 ∧ (3 : ℝ) - 2 = 1 := by rw [ip2]; norm_num

/-- Simetričnost.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#simetricnost
besedilo: »simetričnost: $\langle u, v \rangle = \langle v, u \rangle$,« -/
theorem simetricnost (u v : V) : ⟪u, v⟫_ℝ = ⟪v, u⟫_ℝ := real_inner_comm v u

/-- Linearnost v prvem faktorju.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#linearnost
besedilo: »linearnost v prvem faktorju: $\langle \alpha u + w, v \rangle = \alpha \langle u, v \rangle + \langle w, v \rangle$,« -/
theorem linearnost (a : ℝ) (u w v : V) : ⟪a • u + w, v⟫_ℝ = a * ⟪u, v⟫_ℝ + ⟪w, v⟫_ℝ := by
  rw [inner_add_left, real_inner_smul_left]

/-- Pozitivna definitnost.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#definitnost
besedilo: »pozitivna definitnost: $\langle v, v \rangle \ge 0$, enakost velja le za $v = 0$.« -/
theorem definitnost (v : V) : 0 ≤ ⟪v, v⟫_ℝ ∧ (⟪v, v⟫_ℝ = 0 ↔ v = 0) := ⟨real_inner_self_nonneg, inner_self_eq_zero⟩

/-- Skalarni produkt polinomov z integralom ustreza definiciji.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#integral
besedilo: »$$\langle p, q \rangle = \int_0^1 p(x)\, q(x)\, dx$$« -/
theorem integral (p q : Polynomial ℝ) : ip p q = ∫ x in (0 : ℝ)..1, p.eval x * q.eval x ∧ JeSkalarni ip := ⟨rfl, ip_sk⟩

/-- Integral kvadrata neničelnega polinoma je pozitiven.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#integral-pozitiven
besedilo: »Pozitivna definitnost velja, ker je $\int_0^1 p^2\,dx > 0$ za vsak neničelni polinom.« -/
theorem integral_pozitiven (p : Polynomial ℝ) (hp : p ≠ 0) : 0 < ∫ x in (0 : ℝ)..1, p.eval x ^ 2 := by
  have := ip_poz p hp; unfold ip at this; simpa [sq] using this

example := integral_pozitiven 1 one_ne_zero

/-- Norma je koren skalarnega produkta.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#norma
besedilo: »$$\|v\| = \sqrt{\langle v, v \rangle}.$$« -/
theorem norma (v : V) : ‖v‖ = √⟪v, v⟫_ℝ := nr v

/-- Norma v ℝ² in dve pasti.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#norma-r2
besedilo: »V $\mathbb{R}^2$ je to Pitagorov izrek: $\|(3, 4)\| = \sqrt{9 + 16} = 5$. Hitro se zdi, da se norma obnaša kot linearna preslikava. Ne: $\|{-2}v\| = 2\|v\|$, ne $-2\|v\|$, dolžina vsote pa je lahko krajša od vsote dolžin.« -/
theorem norma_r2 : ‖v2 3 4‖ = √(9 + 16) ∧ √(9 + 16) = (5 : ℝ) ∧ (∀ v : V, ‖(-2 : ℝ) • v‖ = 2 * ‖v‖) ∧
    (∀ v : V, v ≠ 0 → ‖(-2 : ℝ) • v‖ ≠ -2 * ‖v‖) ∧ ∃ u v : EuclideanSpace ℝ (Fin 2), ‖u + v‖ < ‖u‖ + ‖v‖ := by
  refine ⟨by rw [nr, ip2]; norm_num, ?_, fun v => (minus2 v).1, fun v => (minus2 v).2, v2 1 0, v2 (-1) 0, ?_⟩
  · rw [show (9 : ℝ) + 16 = 5 * 5 by norm_num, Real.sqrt_mul_self (by norm_num)]
  · rw [(al2 _ _ _ _ 0).1, nrv (v := v2 1 0) (r := 1) (by norm_num) (by rw [ip2]; norm_num),
      nrv (v := v2 (-1) 0) (r := 1) (by norm_num) (by rw [ip2]; norm_num), nrv (r := 0) le_rfl (by rw [ip2]; norm_num)]
    norm_num

example := (norma_r2 (V := ℝ)).2.2.2.1 1 one_ne_zero

/-- Nenegativnost norme.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#norma-nic
besedilo: »$\|v\| \ge 0$ in $\|v\| = 0$ le za $v = 0$,« -/
theorem norma_nic {V : Type*} [NormedAddCommGroup V] (v : V) : 0 ≤ ‖v‖ ∧ (‖v‖ = 0 ↔ v = 0) := ⟨norm_nonneg v, norm_eq_zero⟩

/-- Homogenost norme.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#norma-faktor
besedilo: »$\|\alpha v\| = |\alpha| \, \|v\|$ (absolutna vrednost!),« -/
theorem norma_faktor (a : ℝ) (v : V) : ‖a • v‖ = |a| * ‖v‖ := by rw [norm_smul, Real.norm_eq_abs]

/-- Trikotniška neenakost.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#trikotniska
besedilo: »trikotniška neenakost $\|u + v\| \le \|u\| + \|v\|$.« -/
theorem trikotniska {V : Type*} [NormedAddCommGroup V] (u v : V) : ‖u + v‖ ≤ ‖u‖ + ‖v‖ := norm_add_le u v

/-- Normiranje.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#normiranje
besedilo: »Vektor z normo $1$ je **enotski**. Iz vsakega $v \ne 0$ ga dobimo z **normiranjem**: $\dfrac{v}{\|v\|}$.« -/
theorem normiranje (v : V) (h : v ≠ 0) : ‖(1 / ‖v‖) • v‖ = 1 := by
  rw [norm_smul, norm_div, norm_one, norm_norm, one_div, inv_mul_cancel₀ (norm_ne_zero_iff.2 h)]

example := normiranje (1 : ℝ) one_ne_zero

/-- Cauchy-Schwarzeva neenakost.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#cauchy-schwarz
besedilo: »$$|\langle u, v \rangle| \le \|u\| \, \|v\| .$$« -/
theorem cauchy_schwarz (u v : V) : |⟪u, v⟫_ℝ| ≤ ‖u‖ * ‖v‖ := cs u v

/-- Kosinus kota.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#kot
besedilo: »$$\cos \varphi = \frac{\langle u, v \rangle}{\|u\| \, \|v\|} .$$« -/
theorem kot (u v : V) : Real.cos (InnerProductGeometry.angle u v) = ⟪u, v⟫_ℝ / (‖u‖ * ‖v‖) :=
  InnerProductGeometry.cos_angle u v

/-- Količnik je med −1 in 1, zato obstaja natanko en kot φ ∈ [0, π] s tem kosinusom.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#kolicnik
besedilo: »Zato je za neničelna $u, v$ količnik $\dfrac{\langle u, v \rangle}{\|u\|\,\|v\|}$ med $-1$ in $1$, in **kot** $\varphi \in [0, \pi]$« -/
theorem kolicnik (u v : V) (hu : u ≠ 0) (hv : v ≠ 0) : -1 ≤ ⟪u, v⟫_ℝ / (‖u‖ * ‖v‖) ∧ ⟪u, v⟫_ℝ / (‖u‖ * ‖v‖) ≤ 1 ∧
    ∃! φ, φ ∈ Set.Icc 0 Real.pi ∧ Real.cos φ = ⟪u, v⟫_ℝ / (‖u‖ * ‖v‖) := by
  have hp : 0 < ‖u‖ * ‖v‖ := mul_pos (norm_pos_iff.2 hu) (norm_pos_iff.2 hv)
  have h := abs_le.1 (cs u v)
  refine ⟨by rw [le_div_iff₀ hp]; linarith [h.1], by rw [div_le_iff₀ hp]; linarith [h.2], InnerProductGeometry.angle u v,
    ⟨⟨InnerProductGeometry.angle_nonneg u v, InnerProductGeometry.angle_le_pi u v⟩, kot u v⟩, ?_⟩
  rintro φ ⟨h1, h2⟩
  exact Real.injOn_cos h1 ⟨InnerProductGeometry.angle_nonneg u v, InnerProductGeometry.angle_le_pi u v⟩ (h2.trans (kot u v).symm)

/-- Pomožno: vektorja (1, 0) in (1, 1) nista ničelna.
pomozno -/
theorem v2_nenic : v2 1 0 ≠ 0 ∧ v2 1 1 ≠ 0 := by
  constructor <;> intro h <;> simpa [v2] using congrArg (fun x : EuclideanSpace ℝ (Fin 2) => x 0) h

example := kolicnik (v2 1 0) (v2 1 1) v2_nenic.1 v2_nenic.2

/-- Pravokotnost: kot π/2 natanko pri ⟨u, v⟩ = 0.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#pravokotna
besedilo: »Vektorja sta **ortogonalna** (pravokotna), $u \perp v$, če je $\langle u, v \rangle = 0$.« -/
theorem pravokotna (u v : V) : InnerProductGeometry.angle u v = Real.pi / 2 ↔ ⟪u, v⟫_ℝ = 0 :=
  (InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two u v).symm

/-- Pitagorov izrek.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#pitagora
besedilo: »$$\|u + v\|^2 = \|u\|^2 + \|v\|^2 .$$« -/
theorem pitagora (u v : V) : ‖u + v‖ ^ 2 = ‖u‖ ^ 2 + ‖v‖ ^ 2 ↔ ⟪u, v⟫_ℝ = 0 := by
  rw [norm_add_sq_real]; constructor <;> intro h <;> linarith

/-- Razvoj po ortonormirani bazi.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#razvoj-po-bazi
besedilo: »Za ortonormirano bazo $e_1, \dots, e_n$ so koeficienti razvoja kar skalarni produkti: $v = \langle v, e_1 \rangle e_1 + \dots + \langle v, e_n \rangle e_n$.« -/
theorem razvoj_po_bazi {n : ℕ} (e : OrthonormalBasis (Fin n) ℝ V) (v : V) : v = ∑ i, ⟪v, e i⟫_ℝ • e i := by
  conv_lhs => rw [← e.sum_repr v]
  exact Finset.sum_congr rfl fun i _ => by rw [e.repr_apply_apply, real_inner_comm]

/-- Ortogonalna množica neničelnih vektorjev je linearno neodvisna, obratno ne velja.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#neodvisnost
besedilo: »Da. Po množenju z $u_j$ vsi členi razen enega izginejo: $\alpha_j \langle u_j, u_j \rangle = 0$. Ker je $u_j \ne 0$, je $\langle u_j, u_j \rangle > 0$, torej $\alpha_j = 0$. To velja za vsak $j$. Obratno ne velja: neodvisna vektorja nista nujno pravokotna.« -/
theorem neodvisnost {k : ℕ} (u : Fin k → V) (h0 : ∀ j, u j ≠ 0) (h : ∀ i j, i ≠ j → ⟪u i, u j⟫_ℝ = 0) :
    LinearIndependent ℝ u ∧ (∀ a : Fin k → ℝ, ∑ i, a i • u i = 0 → ∀ j, a j * ⟪u j, u j⟫_ℝ = 0 ∧ 0 < ⟪u j, u j⟫_ℝ ∧ a j = 0) ∧
    ∃ x y : EuclideanSpace ℝ (Fin 2), LinearIndependent ℝ ![x, y] ∧ ⟪x, y⟫_ℝ ≠ 0 := by
  refine ⟨neodv u h0 h, fun a ha j => ?_, v2 1 0, v2 1 1, ?_, ?_⟩
  · have h1 := vsota u h a j
    rw [ha, inner_zero_left] at h1
    have h2 : 0 < ⟪u j, u j⟫_ℝ := real_inner_self_pos.2 (h0 j)
    exact ⟨h1.symm, h2, (mul_eq_zero.1 h1.symm).resolve_right h2.ne'⟩
  · by_contra hh
    have h1 := (cs_enakost _ _).2 hh
    have h2 : (‖v2 1 0‖ * ‖v2 1 1‖) ^ 2 = 2 := by
      rw [mul_pow, ← real_inner_self_eq_norm_sq, ← real_inner_self_eq_norm_sq, ip2, ip2]; norm_num
    rw [← h1, ip2] at h2; norm_num at h2
  · rw [ip2]; norm_num

example := (neodvisnost (![(1 : ℝ)]) (by simp) (by decide)).2.1 0 (by simp)

/-- Koeficient projekcije iz pogoja pravokotnosti.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#koeficient
besedilo: »Iz pogoja $\langle v - \lambda u, u \rangle = 0$ dobimo $\lambda = \dfrac{\langle v, u \rangle}{\langle u, u \rangle}$« -/
theorem koeficient (u v : V) (hu : u ≠ 0) (l : ℝ) : ⟪v - l • u, u⟫_ℝ = 0 ↔ l = ⟪v, u⟫_ℝ / ⟪u, u⟫_ℝ := by
  have h : ⟪u, u⟫_ℝ ≠ 0 := (real_inner_self_pos.2 hu).ne'
  rw [inner_sub_left, real_inner_smul_left, eq_div_iff h]; constructor <;> intro h1 <;> linarith

example := koeficient (1 : ℝ) 1 one_ne_zero 1

/-- Formula za projekcijo: leži na premici, ostanek je pravokoten na u.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#projekcija
besedilo: »$$\operatorname{proj}_u v = \frac{\langle v, u \rangle}{\langle u, u \rangle}\, u .$$« -/
theorem projekcija (u v : V) : (Submodule.span ℝ {u}).starProjection v = (⟪v, u⟫_ℝ / ⟪u, u⟫_ℝ) • u ∧
    ⟪v - (⟪v, u⟫_ℝ / ⟪u, u⟫_ℝ) • u, u⟫_ℝ = 0 := by
  refine ⟨(proj_star u v).symm, ?_⟩
  by_cases h : u = 0
  · subst h; simp
  · exact (koeficient u v h _).2 rfl

/-- Projekcija na enotski vektor.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#projekcija-enotski
besedilo: »Za enotski $u$ se formula skrajša v $\langle v, u \rangle u$.« -/
theorem projekcija_enotski (u v : V) (h : ‖u‖ = 1) : ⟪u, u⟫_ℝ = ‖u‖ ^ 2 ∧ proj u v = ⟪v, u⟫_ℝ • u := by
  refine ⟨real_inner_self_eq_norm_sq u, ?_⟩
  rw [proj, real_inner_self_eq_norm_sq, h]; norm_num

example := projekcija_enotski (1 : ℝ) 1 (by simp)

/-- Projekcija na podprostor z ortogonalno bazo: vsota leži v W, ostanek je pravokoten na W, taka točka je ena sama.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#projekcija-podprostor
besedilo: »$$\operatorname{proj}_W v = \sum_{j=1}^{k} \frac{\langle v, u_j \rangle}{\langle u_j, u_j \rangle}\, u_j .$$« -/
theorem projekcija_podprostor {k : ℕ} (u : Fin k → V) (h : ∀ i j, i ≠ j → ⟪u i, u j⟫_ℝ = 0) (v p : V) :
    (p ∈ Submodule.span ℝ (Set.range u) ∧ ∀ w ∈ Submodule.span ℝ (Set.range u), ⟪v - p, w⟫_ℝ = 0) ↔
    p = ∑ j, (⟪v, u j⟫_ℝ / ⟪u j, u j⟫_ℝ) • u j := by
  obtain ⟨h1, h2⟩ := projW_lastnost u h v
  constructor
  · rintro ⟨h3, h4⟩
    have a := najb h1 h2 h3
    have b := najb h3 h4 h1
    exact (a.2.1 (le_antisymm a.1 b.1))
  · rintro rfl; exact ⟨h1, h2⟩

example := projekcija_podprostor (![(1 : ℝ)]) (by decide) 1 1

/-- Ostanek je pravokoten na W, projekcija je najbližja točka W.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#najblizja-tocka
besedilo: »Ostanek $v - \operatorname{proj}_W v$ je pravokoten na vsak vektor iz $W$. Projekcija je tudi **najbližja točka** podprostora: za vsak $w \in W$ velja $\|v - w\| \ge \|v - \operatorname{proj}_W v\|$.« -/
theorem najblizja_tocka {k : ℕ} (u : Fin k → V) (h : ∀ i j, i ≠ j → ⟪u i, u j⟫_ℝ = 0) (v w : V)
    (hw : w ∈ Submodule.span ℝ (Set.range u)) : ⟪v - projW u v, w⟫_ℝ = 0 ∧ ‖v - w‖ ≥ ‖v - projW u v‖ := by
  obtain ⟨h1, h2⟩ := projW_lastnost u h v
  exact ⟨h2 w hw, (najb h1 h2 hw).1⟩

example := najblizja_tocka (![(1 : ℝ)]) (by decide) 1 0 (Submodule.zero_mem _)

/-- Drugi korak Gram-Schmidtovega postopka.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#gs-2
besedilo: »$u_2 = v_2 - \operatorname{proj}_{u_1} v_2$,« -/
theorem gs_2 (v : Fin 3 → V) : gramSchmidt ℝ v 0 = v 0 ∧
    gramSchmidt ℝ v 1 = v 1 - proj (gramSchmidt ℝ v 0) (v 1) := by
  constructor
  · rw [gramSchmidt_def, show Finset.Iio (0 : Fin 3) = ∅ by decide]; simp
  · rw [gramSchmidt_def, show Finset.Iio (1 : Fin 3) = {0} by decide, Finset.sum_singleton, proj_star]

/-- Tretji korak Gram-Schmidtovega postopka.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#gs-3
besedilo: »$u_3 = v_3 - \operatorname{proj}_{u_1} v_3 - \operatorname{proj}_{u_2} v_3$,« -/
theorem gs_3 (v : Fin 3 → V) : gramSchmidt ℝ v 2 = v 2 - proj (gramSchmidt ℝ v 0) (v 2) - proj (gramSchmidt ℝ v 1) (v 2) := by
  rw [gramSchmidt_def, show Finset.Iio (2 : Fin 3) = {0, 1} by decide, Finset.sum_pair (by decide), proj_star, proj_star, sub_sub]

/-- Splošni korak: od v_m odštejemo projekcije na vse že dobljene vektorje.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#gs-splosno
besedilo: »in tako naprej: od $v_m$ odštejemo projekcije na **že dobljene** $u_1, \dots, u_{m-1}$.« -/
theorem gs_splosno {k : ℕ} (v : Fin k → V) (m : Fin k) :
    gramSchmidt ℝ v m = v m - ∑ j ∈ Finset.Iio m, proj (gramSchmidt ℝ v j) (v m) := by
  conv_lhs => rw [gramSchmidt_def]
  congr 1
  exact Finset.sum_congr rfl fun j _ => (proj_star _ _).symm

/-- Novi vektorji so pravokotni na prejšnje in razpenjajo iste ogrinjače.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#gs-lastnosti
besedilo: »Vsak $u_m$ je pravokoten na vse prejšnje, ker smo mu odvzeli vse dele v njihovih smereh. Za vsak $m$ velja $\operatorname{Lin}\{u_1, \dots, u_m\} = \operatorname{Lin}\{v_1, \dots, v_m\}$.« -/
theorem gs_lastnosti {k : ℕ} (v : Fin k → V) (m : Fin k) : (∀ j < m, ⟪gramSchmidt ℝ v m, gramSchmidt ℝ v j⟫_ℝ = 0) ∧
    Submodule.span ℝ (gramSchmidt ℝ v '' Set.Iic m) = Submodule.span ℝ (v '' Set.Iic m) :=
  ⟨fun _ hj => gramSchmidt_orthogonal ℝ v hj.ne', span_gramSchmidt_Iic ℝ v m⟩

example := (gs_lastnosti (V := ℝ) ![1, 2] 1).1 0 (by decide)

/-- Normiranje da ortonormirano bazo ogrinjače baze v₁, …, v_k.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#gs-normiranje
besedilo: »Na koncu lahko vsak $u_m$ normiramo, $e_m = u_m / \|u_m\|$, in dobimo ortonormirano bazo.« -/
theorem gs_normiranje {k : ℕ} (v : Fin k → V) (hv : LinearIndependent ℝ v) :
    (∀ m, gramSchmidt ℝ v m ≠ 0) ∧ Orthonormal ℝ (fun m => ‖gramSchmidt ℝ v m‖⁻¹ • gramSchmidt ℝ v m) ∧
    Submodule.span ℝ (Set.range fun m => ‖gramSchmidt ℝ v m‖⁻¹ • gramSchmidt ℝ v m) = Submodule.span ℝ (Set.range v) :=
  ⟨fun m => gramSchmidt_ne_zero m hv, gramSchmidtNormed_orthonormal hv, (span_gramSchmidtNormed_range v).trans (span_gramSchmidt ℝ v)⟩

example := gs_normiranje (![v2 1 1, v2 1 0]) (by
  rw [LinearIndependent.pair_iff]; intro s t h
  have h0 := congrArg (fun x : EuclideanSpace ℝ (Fin 2) => x 0) h
  have h1 := congrArg (fun x : EuclideanSpace ℝ (Fin 2) => x 1) h
  simp [v2] at h0 h1; exact ⟨h1, by linarith⟩)

/-- Odvisna vektorja dasta u₂ = 0.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#gs-odvisna
besedilo: »Dobimo $u_2 = 2v_1 - \dfrac{\langle 2v_1, v_1 \rangle}{\langle v_1, v_1 \rangle} v_1 = 0$.« -/
theorem gs_odvisna (v : V) (h : v ≠ 0) : (2 : ℝ) • v - (⟪(2 : ℝ) • v, v⟫_ℝ / ⟪v, v⟫_ℝ) • v = 0 := by
  rw [real_inner_smul_left, mul_div_assoc, div_self (real_inner_self_pos.2 h).ne', mul_one, sub_self]

example := gs_odvisna (1 : ℝ) one_ne_zero

/-! ## Primeri -/

/-- Formula primera 1.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#p1-formula
besedilo: »$\|v\| = \sqrt{\langle v, v \rangle}$, $\quad \cos \varphi = \dfrac{\langle u, v \rangle}{\|u\|\,\|v\|}$« -/
theorem p1_formula (u v : V) : ‖v‖ = √⟪v, v⟫_ℝ ∧ Real.cos (InnerProductGeometry.angle u v) = ⟪u, v⟫_ℝ / (‖u‖ * ‖v‖) :=
  ⟨nr v, kot u v⟩

/-- Primer 1, korak 1.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#p1-1
besedilo: »Skalarni produkt: $\langle u, v \rangle = 1 \cdot 3 + 2 \cdot 0 + 2 \cdot 4 = 11$.« -/
theorem p1_1 : ⟪v3 1 2 2, v3 3 0 4⟫_ℝ = 1 * 3 + 2 * 0 + 2 * 4 ∧ (1 : ℝ) * 3 + 2 * 0 + 2 * 4 = 11 := by
  rw [ip3]; norm_num

/-- Primer 1, korak 2.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#p1-2
besedilo: »Normi: $\|u\| = \sqrt{1 + 4 + 4} = 3$ in $\|v\| = \sqrt{9 + 0 + 16} = 5$.« -/
theorem p1_2 : ‖v3 1 2 2‖ = √(1 + 4 + 4) ∧ ‖v3 1 2 2‖ = 3 ∧ ‖v3 3 0 4‖ = √(9 + 0 + 16) ∧ ‖v3 3 0 4‖ = 5 := by
  refine ⟨by rw [nr, ip3]; norm_num, nrv (by norm_num) (by rw [ip3]; norm_num), by rw [nr, ip3]; norm_num,
    nrv (by norm_num) (by rw [ip3]; norm_num)⟩

/-- Primer 1, korak 3: kosinus in oster kot.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#p1-3
besedilo: »Kosinus kota: $\cos \varphi = \dfrac{11}{3 \cdot 5} \approx 0{,}733$. Pozitiven je, zato je kot oster.« -/
theorem p1_3 : Real.cos (InnerProductGeometry.angle (v3 1 2 2) (v3 3 0 4)) = 11 / (3 * 5) ∧
    |(11 : ℝ) / (3 * 5) - 0.733| < 0.0005 ∧ InnerProductGeometry.angle (v3 1 2 2) (v3 3 0 4) < Real.pi / 2 := by
  refine ⟨by rw [kot, p1_1.1, p1_1.2, p1_2.2.1, p1_2.2.2.2], by rw [abs_lt]; norm_num, ?_⟩
  by_contra h
  have h1 := Real.cos_nonpos_of_pi_div_two_le_of_le (not_lt.1 h) (by linarith [InnerProductGeometry.angle_le_pi (v3 1 2 2) (v3 3 0 4), Real.pi_pos])
  rw [kot, p1_1.1, p1_1.2, p1_2.2.1, p1_2.2.2.2] at h1; norm_num at h1

/-- Primer 1, odgovor (normi).
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#p1-5
besedilo: »$\|u\| = 3$, $\|v\| = 5$« -/
theorem p1_5 : ‖v3 1 2 2‖ = 3 ∧ ‖v3 3 0 4‖ = 5 := ⟨p1_2.2.1, p1_2.2.2.2⟩

/-- Formula primera 2.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#p2-formula
besedilo: »$\operatorname{proj}_u v = \dfrac{\langle v, u \rangle}{\langle u, u \rangle}\, u$« -/
theorem p2_formula (u v : V) : (Submodule.span ℝ {u}).starProjection v = (⟪v, u⟫_ℝ / ⟪u, u⟫_ℝ) • u := (projekcija u v).1

/-- Primer 2, korak 1.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#p2-1
besedilo: »$\langle v, u \rangle = 3 + 1 + 2 = 6$ in $\langle u, u \rangle = 3$.« -/
theorem p2_1 : ⟪v3 3 1 2, v3 1 1 1⟫_ℝ = 3 + 1 + 2 ∧ (3 : ℝ) + 1 + 2 = 6 ∧ ⟪v3 1 1 1, v3 1 1 1⟫_ℝ = 3 := by
  rw [ip3, ip3]; norm_num

/-- Primer 2, korak 2.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#p2-2
besedilo: »$p = \dfrac{6}{3}(1, 1, 1) = (2, 2, 2)$.« -/
theorem p2_2 : proj (v3 1 1 1) (v3 3 1 2) = (6 / 3 : ℝ) • v3 1 1 1 ∧ (6 / 3 : ℝ) • v3 1 1 1 = v3 2 2 2 := by
  rw [proj, p2_1.1, p2_1.2.1, p2_1.2.2, sm3]; norm_num

/-- Primer 2, korak 3.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#p2-3
besedilo: »Ostanek: $v - p = (1, -1, 0)$.« -/
theorem p2_3 : v3 3 1 2 - proj (v3 1 1 1) (v3 3 1 2) = v3 1 (-1) 0 := by
  rw [p2_2.1, p2_2.2, sb3]; norm_num

/-- Primer 2, korak 4.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#p2-4
besedilo: »Preizkus pravokotnosti: $\langle v - p, u \rangle = 1 - 1 + 0 = 0$. Ostanek je res pravokoten na premico.« -/
theorem p2_4 : ⟪v3 3 1 2 - proj (v3 1 1 1) (v3 3 1 2), v3 1 1 1⟫_ℝ = 1 - 1 + 0 ∧ (1 : ℝ) - 1 + 0 = 0 := by
  rw [p2_3, ip3]; norm_num

/-- Primer 2, korak 5.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#p2-5
besedilo: »Razdalja: $\|v - p\| = \sqrt{1 + 1 + 0} = \sqrt{2} \approx 1{,}41$.« -/
theorem p2_5 : ‖v3 3 1 2 - proj (v3 1 1 1) (v3 3 1 2)‖ = √(1 + 1 + 0) ∧ √(1 + 1 + 0) = √(2 : ℝ) ∧ |√(2 : ℝ) - 1.41| < 0.005 := by
  refine ⟨by rw [p2_3, nr, ip3]; norm_num, by norm_num, ?_⟩
  rw [abs_lt]
  constructor
  · linarith [show (1.41 : ℝ) < √2 from Real.lt_sqrt_of_sq_lt (by norm_num)]
  · linarith [show √(2 : ℝ) < 1.415 from (Real.sqrt_lt' (by norm_num)).2 (by norm_num)]

/-- Primer 2, odgovor; projekcija na (1, 1, 1) zapiše povprečje.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#p2-6
besedilo: »Odgovor: projekcija je $(2, 2, 2)$, razdalja točke do premice je $\sqrt{2}$. Projekcija na $(1, 1, 1)$ v vsako komponento zapiše povprečje meritev: $\tfrac{3 + 1 + 2}{3} = 2$ desetinki.« -/
theorem p2_6 : proj (v3 1 1 1) (v3 3 1 2) = v3 2 2 2 ∧ ‖v3 3 1 2 - proj (v3 1 1 1) (v3 3 1 2)‖ = √2 ∧
    (∀ a b c : ℝ, proj (v3 1 1 1) (v3 a b c) = v3 ((a + b + c) / 3) ((a + b + c) / 3) ((a + b + c) / 3)) ∧
    ((3 : ℝ) + 1 + 2) / 3 = 2 := by
  refine ⟨p2_2.1.trans p2_2.2, p2_5.1.trans p2_5.2.1, fun a b c => ?_, by norm_num⟩
  rw [proj, ip3, ip3, sm3]; norm_num

/-- Formula primera 3 (Gram-Schmidt).
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#p3-formula-1
besedilo: »Najprej Gram-Schmidt: $u_1 = v_1$, $u_2 = v_2 - \dfrac{\langle v_2, u_1 \rangle}{\langle u_1, u_1 \rangle} u_1$.« -/
theorem p3_formula_1 (v : Fin 2 → V) : gramSchmidt ℝ v 0 = v 0 ∧
    gramSchmidt ℝ v 1 = v 1 - (⟪v 1, gramSchmidt ℝ v 0⟫_ℝ / ⟪gramSchmidt ℝ v 0, gramSchmidt ℝ v 0⟫_ℝ) • gramSchmidt ℝ v 0 := by
  constructor
  · rw [gramSchmidt_def, show Finset.Iio (0 : Fin 2) = ∅ by decide]; simp
  · rw [gramSchmidt_def, show Finset.Iio (1 : Fin 2) = {0} by decide, Finset.sum_singleton, ← proj_star]; rfl

/-- Formula primera 3 (projekcija na ravnino z ortogonalno bazo).
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#p3-formula-2
besedilo: »Nato $p = \dfrac{\langle b, u_1 \rangle}{\langle u_1, u_1 \rangle} u_1 + \dfrac{\langle b, u_2 \rangle}{\langle u_2, u_2 \rangle} u_2$.« -/
theorem p3_formula_2 (u1 u2 b : V) (h : ⟪u1, u2⟫_ℝ = 0) : ∀ p : V,
    (p ∈ Submodule.span ℝ {u1, u2} ∧ ∀ w ∈ Submodule.span ℝ {u1, u2}, ⟪b - p, w⟫_ℝ = 0) ↔
    p = (⟪b, u1⟫_ℝ / ⟪u1, u1⟫_ℝ) • u1 + (⟪b, u2⟫_ℝ / ⟪u2, u2⟫_ℝ) • u2 := by
  intro p
  have h2 := projekcija_podprostor ![u1, u2] (fun i j hij => by
    fin_cases i <;> fin_cases j <;> simp_all [real_inner_comm]) b p
  have h3 : Set.range ![u1, u2] = {u1, u2} := by simp [Matrix.range_cons, Matrix.range_empty, Set.pair_comm]
  rw [h3, Fin.sum_univ_two] at h2
  exact h2

example := p3_formula_2 (v2 1 0) (v2 0 1) (v2 1 1) (by rw [ip2]; norm_num)

/-- Primer 3, korak 1.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#p3-1
besedilo: »$v_1$ in $v_2$ nista pravokotna, ker je $\langle v_1, v_2 \rangle = 1$.« -/
theorem p3_1 : ⟪v3 1 1 0, v3 1 0 1⟫_ℝ = 1 ∧ ⟪v3 1 1 0, v3 1 0 1⟫_ℝ ≠ 0 := by rw [ip3]; norm_num

/-- Primer 3, korak 2.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#p3-2
besedilo: »Gram-Schmidt: $u_1 = (1, 1, 0)$, $\langle u_1, u_1 \rangle = 2$, torej $u_2 = (1, 0, 1) - \tfrac{1}{2}(1, 1, 0) = \left(\tfrac12, -\tfrac12, 1\right)$.« -/
theorem p3_2 : ⟪v3 1 1 0, v3 1 1 0⟫_ℝ = 2 ∧ v3 1 0 1 - proj (v3 1 1 0) (v3 1 0 1) = v3 1 0 1 - (1 / 2 : ℝ) • v3 1 1 0 ∧
    v3 1 0 1 - (1 / 2 : ℝ) • v3 1 1 0 = v3 (1 / 2) (-1 / 2) 1 := by
  simp only [proj, ip3, sm3, sb3]; norm_num

/-- Primer 3, korak 3.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#p3-3
besedilo: »Ulomkov se znebimo: vzamemo $u_2 = (1, -1, 2)$. Preizkus: $\langle u_1, u_2 \rangle = 1 - 1 + 0 = 0$.« -/
theorem p3_3 : (2 : ℝ) • v3 (1 / 2) (-1 / 2) 1 = v3 1 (-1) 2 ∧ ⟪v3 1 1 0, v3 1 (-1) 2⟫_ℝ = 1 - 1 + 0 ∧ (1 : ℝ) - 1 + 0 = 0 := by
  rw [sm3, ip3]; norm_num

/-- Primer 3, korak 4.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#p3-4
besedilo: »Koeficienta: $\langle b, u_1 \rangle = 3$, $\langle b, u_2 \rangle = 1 - 2 + 6 = 5$, $\langle u_2, u_2 \rangle = 6$.« -/
theorem p3_4 : ⟪v3 1 2 3, v3 1 1 0⟫_ℝ = 3 ∧ ⟪v3 1 2 3, v3 1 (-1) 2⟫_ℝ = 1 - 2 + 6 ∧ (1 : ℝ) - 2 + 6 = 5 ∧
    ⟪v3 1 (-1) 2, v3 1 (-1) 2⟫_ℝ = 6 := by
  simp only [ip3]; norm_num

/-- Primer 3, korak 5.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#p3-5
besedilo: »$p = \tfrac{3}{2}(1, 1, 0) + \tfrac{5}{6}(1, -1, 2) = \left(\tfrac{7}{3}, \tfrac{2}{3}, \tfrac{5}{3}\right)$.« -/
theorem p3_5 : proj (v3 1 1 0) (v3 1 2 3) + proj (v3 1 (-1) 2) (v3 1 2 3) = (3 / 2 : ℝ) • v3 1 1 0 + (5 / 6 : ℝ) • v3 1 (-1) 2 ∧
    (3 / 2 : ℝ) • v3 1 1 0 + (5 / 6 : ℝ) • v3 1 (-1) 2 = v3 (7 / 3) (2 / 3) (5 / 3) := by
  simp only [proj, ip3, sm3, ad3]; norm_num

/-- Primer 3, korak 6.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#p3-6
besedilo: »Ostanek: $b - p = \left(-\tfrac43, \tfrac43, \tfrac43\right) = \tfrac43(-1, 1, 1)$. Pravokoten je na $u_1$ in $u_2$, kar je preizkus.« -/
theorem p3_6 : v3 1 2 3 - v3 (7 / 3) (2 / 3) (5 / 3) = v3 (-4 / 3) (4 / 3) (4 / 3) ∧
    v3 (-4 / 3) (4 / 3) (4 / 3) = (4 / 3 : ℝ) • v3 (-1) 1 1 ∧
    ⟪v3 (-4 / 3) (4 / 3) (4 / 3), v3 1 1 0⟫_ℝ = 0 ∧ ⟪v3 (-4 / 3) (4 / 3) (4 / 3), v3 1 (-1) 2⟫_ℝ = 0 := by
  simp only [ip3, sm3, sb3]; norm_num

/-- Primer 3, korak 7.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#p3-7
besedilo: »Razdalja: $\|b - p\| = \tfrac{4}{3}\sqrt{3} \approx 2{,}31$.« -/
theorem p3_7 : ‖v3 1 2 3 - v3 (7 / 3) (2 / 3) (5 / 3)‖ = 4 / 3 * √3 ∧ |4 / 3 * √(3 : ℝ) - 2.31| < 0.005 := by
  have h : √(3 : ℝ) * √3 = 3 := Real.mul_self_sqrt (by norm_num)
  constructor
  · refine nrv (by positivity) ?_
    rw [p3_6.1, ip3]; linear_combination (-16 / 9 : ℝ) * h
  · have h1 : (1.73 : ℝ) < √3 := Real.lt_sqrt_of_sq_lt (by norm_num)
    have h2 : √(3 : ℝ) < 1.733 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
    rw [abs_lt]; constructor <;> linarith

/-- Formula primera 4: Gram-Schmidtov korak; u₂ je pravokoten na u₁ za ∫₀¹ p q.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#p4-formula
besedilo: »$u_2 = v_2 - \dfrac{\langle v_2, u_1 \rangle}{\langle u_1, u_1 \rangle} u_1$« -/
theorem p4_formula (p q : Polynomial ℝ) (hp : p ≠ 0) : ip (q - (ip q p / ip p p) • p) p = 0 := by
  have h1 := ip_sk.2.1 (-(ip q p / ip p p)) p q p
  rw [show q - (ip q p / ip p p) • p = (-(ip q p / ip p p)) • p + q by rw [neg_smul]; abel, h1]
  have := (ip_poz p hp).ne'
  field_simp; ring

example := p4_formula 1 1 one_ne_zero

/-- Primer 4, korak 1.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#p4-1
besedilo: »$u_1 = 1$ in $\langle 1, 1 \rangle = \int_0^1 1\, dx = 1$, zato je $e_1 = 1$ že enotski.« -/
theorem p4_1 : ip 1 1 = ∫ _x in (0 : ℝ)..1, (1 : ℝ) ∧ ip 1 1 = 1 := by
  constructor
  · simp [ip]
  · rw [osn.1, ipP]; norm_num

/-- Primer 4, korak 2.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#p4-2
besedilo: »$\langle x, 1 \rangle = \int_0^1 x\, dx = \tfrac12$, torej $u_2 = x - \tfrac12$.« -/
theorem p4_2 : ip Polynomial.X 1 = ∫ x in (0 : ℝ)..1, x ∧ ip Polynomial.X 1 = 1 / 2 ∧
    Polynomial.X - (ip Polynomial.X 1 / ip 1 1) • (1 : Polynomial ℝ) = Polynomial.X - Polynomial.C (1 / 2) := by
  have h : ip Polynomial.X 1 = 1 / 2 := by rw [osn.1, osn.2.1, ipP]; norm_num
  refine ⟨by simp [ip], h, ?_⟩
  rw [h, p4_1.2, div_one, Polynomial.smul_eq_C_mul, mul_one]

/-- Primer 4, korak 3: normiranje.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#p4-3
besedilo: »$\|u_2\|^2 = \int_0^1 \left(x - \tfrac12\right)^2 dx = \tfrac{1}{12}$, torej $\|u_2\| = \tfrac{1}{2\sqrt3}$. Zato je $e_2 = 2\sqrt3\left(x - \tfrac12\right) = \sqrt3\,(2x - 1)$. Preizkus: $\int_0^1 3(2x-1)^2\,dx = 3 \cdot \tfrac13 = 1$.« -/
theorem p4_3 : (∫ x in (0 : ℝ)..1, (x - 1 / 2) ^ 2) = 1 / 12 ∧ ip (P (-1 / 2) 1 0) (P (-1 / 2) 1 0) = 1 / 12 ∧
    √(1 / 12) = 1 / (2 * √3) ∧ (∀ x : ℝ, (1 / (1 / (2 * √3))) * (x - 1 / 2) = 2 * √3 * (x - 1 / 2) ∧
      2 * √3 * (x - 1 / 2) = √3 * (2 * x - 1)) ∧
    (∫ x in (0 : ℝ)..1, 3 * (2 * x - 1) ^ 2) = 3 * (1 / 3) ∧ (3 : ℝ) * (1 / 3) = 1 := by
  refine ⟨?_, by rw [ipP]; norm_num, ?_, fun x => ⟨by rw [one_div_one_div], by ring⟩, ?_, by norm_num⟩
  · have := int4 (1 / 4) (-1) 1 0 0
    convert this using 2
    · ext x; ring
    · norm_num
  · rw [show (1 : ℝ) / 12 = (1 / (2 * √3)) * (1 / (2 * √3)) by
      rw [div_mul_div_comm, show 2 * √(3 : ℝ) * (2 * √3) = 4 * (√3 * √3) by ring, Real.mul_self_sqrt (by norm_num)]; norm_num]
    exact Real.sqrt_mul_self (by positivity)
  · have := int4 3 (-12) 12 0 0
    convert this using 2
    · ext x; ring
    · norm_num

/-! ## Pogoste napake in povzetek -/

/-- Deljenje z ‖u‖ namesto z ‖u‖² da ‖u‖-krat predolg vektor.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#napaka-deljenje
besedilo: »Napačno: $\operatorname{proj}_u v = \dfrac{\langle v, u \rangle}{\|u\|} u$. Tako dobljen vektor je $\|u\|$-krat predolg, razen če je $u$ enotski.« -/
theorem napaka_deljenje (u v : V) (hu : u ≠ 0) : (⟪v, u⟫_ℝ / ‖u‖) • u = ‖u‖ • proj u v ∧
    (proj u v ≠ 0 → ((⟪v, u⟫_ℝ / ‖u‖) • u = proj u v ↔ ‖u‖ = 1)) := by
  have hn : ‖u‖ ≠ 0 := norm_ne_zero_iff.2 hu
  have h : (⟪v, u⟫_ℝ / ‖u‖) • u = ‖u‖ • proj u v := by
    rw [proj, smul_smul, real_inner_self_eq_norm_sq]; congr 1; field_simp
  refine ⟨h, fun h0 => ?_⟩
  rw [h]
  constructor
  · intro h1
    have h2 : (‖u‖ - 1) • proj u v = 0 := by rw [sub_smul, one_smul, h1, sub_self]
    linarith [(smul_eq_zero.1 h2).resolve_right h0]
  · intro h1; rw [h1, one_smul]

example := (napaka_deljenje (1 : ℝ) 1 one_ne_zero).2 (by simp [proj])

/-- Norma vsote in večkratnika.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#napaka-linearna
besedilo: »$\|u + v\| = \|u\| + \|v\|$ velja le, če kažeta vektorja v isto smer, in $\|{-2}v\| = 2\|v\|$, ne $-2\|v\|$.« -/
theorem napaka_linearna (u v : V) : (‖u + v‖ = ‖u‖ + ‖v‖ ↔ SameRay ℝ u v) ∧ ‖(-2 : ℝ) • v‖ = 2 * ‖v‖ ∧
    (v ≠ 0 → ‖(-2 : ℝ) • v‖ ≠ -2 * ‖v‖) := ⟨sameRay_iff_norm_add.symm, minus2 v⟩

example := (napaka_linearna (1 : ℝ) 1).2.2 one_ne_zero

/-- Povzetek: vsota zmnožkov je skalarni produkt.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#povzetek-1
besedilo: »Skalarni produkt je simetričen, linearen v prvem faktorju in pozitivno definiten. Standardni v $\mathbb{R}^n$: $\langle x, y \rangle = \sum x_i y_i$.« -/
theorem povzetek_1 (n : ℕ) : JeSkalarni (fun x y : EuclideanSpace ℝ (Fin n) => ∑ i, x i * y i) := by
  simp only [← standardni]
  exact ⟨simetricnost, linearnost, definitnost⟩

/-- Povzetek: norma, Cauchy-Schwarz, kot.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#povzetek-2
besedilo: »Norma $\|v\| = \sqrt{\langle v, v \rangle}$; Cauchy-Schwarz $|\langle u, v \rangle| \le \|u\|\,\|v\|$; kot $\cos\varphi = \dfrac{\langle u, v \rangle}{\|u\|\,\|v\|}$.« -/
theorem povzetek_2 (u v : V) : ‖v‖ = √⟪v, v⟫_ℝ ∧ |⟪u, v⟫_ℝ| ≤ ‖u‖ * ‖v‖ ∧
    Real.cos (InnerProductGeometry.angle u v) = ⟪u, v⟫_ℝ / (‖u‖ * ‖v‖) := ⟨nr v, cs u v, kot u v⟩

/-- Povzetek: pravokotnost in neodvisnost.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#povzetek-3
besedilo: »$u \perp v \iff \langle u, v \rangle = 0$. Ortogonalni neničelni vektorji so linearno neodvisni.« -/
theorem povzetek_3 {k : ℕ} (u : Fin k → V) (h0 : ∀ j, u j ≠ 0) (h : ∀ i j, i ≠ j → ⟪u i, u j⟫_ℝ = 0) :
    (∀ x y : V, InnerProductGeometry.angle x y = Real.pi / 2 ↔ ⟪x, y⟫_ℝ = 0) ∧ LinearIndependent ℝ u :=
  ⟨pravokotna, neodv u h0 h⟩

example := povzetek_3 (![(1 : ℝ)]) (by simp) (by decide)

/-- Povzetek: projekcija na vektor in na podprostor.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#povzetek-4
besedilo: »$\operatorname{proj}_u v = \dfrac{\langle v, u \rangle}{\langle u, u \rangle} u$; projekcija na $W$ je vsota takih členov po **ortogonalni** bazi in je najbližja točka $W$.« -/
theorem povzetek_4 {k : ℕ} (u : Fin k → V) (h : ∀ i j, i ≠ j → ⟪u i, u j⟫_ℝ = 0) (v : V) :
    (∀ x : V, (Submodule.span ℝ {x}).starProjection v = (⟪v, x⟫_ℝ / ⟪x, x⟫_ℝ) • x) ∧
    ∑ j, (⟪v, u j⟫_ℝ / ⟪u j, u j⟫_ℝ) • u j ∈ Submodule.span ℝ (Set.range u) ∧
    ∀ w ∈ Submodule.span ℝ (Set.range u), w ≠ ∑ j, (⟪v, u j⟫_ℝ / ⟪u j, u j⟫_ℝ) • u j →
      ‖v - ∑ j, (⟪v, u j⟫_ℝ / ⟪u j, u j⟫_ℝ) • u j‖ < ‖v - w‖ := by
  obtain ⟨h1, h2⟩ := projW_lastnost u h v
  exact ⟨fun x => (projekcija x v).1, h1, fun w hw hne =>
    lt_of_le_of_ne (najb h1 h2 hw).1 fun h3 => hne ((najb h1 h2 hw).2.1 h3)⟩

example := (povzetek_4 (![(1 : ℝ)]) (by decide) 1).2.2 0 (Submodule.zero_mem _) (by simp)

/-! ## Izpitna naloga 1 -/

/-- Naloga 1, korak 1.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#n1-1
besedilo: »$u_1 = v_1 = (1, 1, 1, 1)$, $\langle u_1, u_1 \rangle = 4$.« -/
theorem n1_1 : ⟪v4 1 1 1 1, v4 1 1 1 1⟫_ℝ = 4 := by rw [ip4]; norm_num

/-- Naloga 1, korak 2.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#n1-2
besedilo: »$\langle v_2, u_1 \rangle = 2$, zato $u_2 = (1, 1, 0, 0) - \tfrac{2}{4}(1, 1, 1, 1) = \left(\tfrac12, \tfrac12, -\tfrac12, -\tfrac12\right)$. Ulomkov se znebimo: $u_2 = (1, 1, -1, -1)$, $\langle u_2, u_2 \rangle = 4$.« -/
theorem n1_2 : ⟪v4 1 1 0 0, v4 1 1 1 1⟫_ℝ = 2 ∧
    v4 1 1 0 0 - proj (v4 1 1 1 1) (v4 1 1 0 0) = v4 1 1 0 0 - (2 / 4 : ℝ) • v4 1 1 1 1 ∧
    v4 1 1 0 0 - (2 / 4 : ℝ) • v4 1 1 1 1 = v4 (1 / 2) (1 / 2) (-1 / 2) (-1 / 2) ∧
    (2 : ℝ) • v4 (1 / 2) (1 / 2) (-1 / 2) (-1 / 2) = v4 1 1 (-1) (-1) ∧ ⟪v4 1 1 (-1) (-1), v4 1 1 (-1) (-1)⟫_ℝ = 4 := by
  simp only [proj, ip4, sm4, sb4]; norm_num

/-- Naloga 1, korak 3.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#n1-3
besedilo: »$\langle v_3, u_1 \rangle = 2$ in $\langle v_3, u_2 \rangle = 1 + 0 - 1 + 0 = 0$, zato $u_3 = (1, 0, 1, 0) - \tfrac{2}{4}(1, 1, 1, 1) - 0 = \left(\tfrac12, -\tfrac12, \tfrac12, -\tfrac12\right)$. Vzamemo $u_3 = (1, -1, 1, -1)$, $\langle u_3, u_3 \rangle = 4$.« -/
theorem n1_3 : ⟪v4 1 0 1 0, v4 1 1 1 1⟫_ℝ = 2 ∧ ⟪v4 1 0 1 0, v4 1 1 (-1) (-1)⟫_ℝ = 1 + 0 - 1 + 0 ∧ (1 : ℝ) + 0 - 1 + 0 = 0 ∧
    v4 1 0 1 0 - proj (v4 1 1 1 1) (v4 1 0 1 0) - proj (v4 1 1 (-1) (-1)) (v4 1 0 1 0) =
      v4 1 0 1 0 - (2 / 4 : ℝ) • v4 1 1 1 1 - 0 ∧
    v4 1 0 1 0 - (2 / 4 : ℝ) • v4 1 1 1 1 - 0 = v4 (1 / 2) (-1 / 2) (1 / 2) (-1 / 2) ∧
    (2 : ℝ) • v4 (1 / 2) (-1 / 2) (1 / 2) (-1 / 2) = v4 1 (-1) 1 (-1) ∧ ⟪v4 1 (-1) 1 (-1), v4 1 (-1) 1 (-1)⟫_ℝ = 4 := by
  simp only [proj, ip4, sm4, sb4, sub_zero]; norm_num

/-- Naloga 1, korak 4.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#n1-4
besedilo: »Preizkus: $\langle u_1, u_2 \rangle = 1 + 1 - 1 - 1 = 0$, $\langle u_1, u_3 \rangle = 1 - 1 + 1 - 1 = 0$, $\langle u_2, u_3 \rangle = 1 - 1 - 1 + 1 = 0$.« -/
theorem n1_4 : ⟪v4 1 1 1 1, v4 1 1 (-1) (-1)⟫_ℝ = 1 + 1 - 1 - 1 ∧ ⟪v4 1 1 1 1, v4 1 1 (-1) (-1)⟫_ℝ = 0 ∧
    ⟪v4 1 1 1 1, v4 1 (-1) 1 (-1)⟫_ℝ = 1 - 1 + 1 - 1 ∧ ⟪v4 1 1 1 1, v4 1 (-1) 1 (-1)⟫_ℝ = 0 ∧
    ⟪v4 1 1 (-1) (-1), v4 1 (-1) 1 (-1)⟫_ℝ = 1 - 1 - 1 + 1 ∧ ⟪v4 1 1 (-1) (-1), v4 1 (-1) 1 (-1)⟫_ℝ = 0 := by
  simp only [ip4]; norm_num

/-- Podprostor W iz naloge 1. -/
noncomputable def W1 : Submodule ℝ (EuclideanSpace ℝ (Fin 4)) := Submodule.span ℝ {v4 1 1 1 1, v4 1 1 0 0, v4 1 0 1 0}

/-- Pomožno: ortonormirana baza podprostora W.
pomozno -/
theorem baza1 : Orthonormal ℝ ![(1 / 2 : ℝ) • v4 1 1 1 1, (1 / 2 : ℝ) • v4 1 1 (-1) (-1), (1 / 2 : ℝ) • v4 1 (-1) 1 (-1)] ∧
    Submodule.span ℝ {(1 / 2 : ℝ) • v4 1 1 1 1, (1 / 2 : ℝ) • v4 1 1 (-1) (-1), (1 / 2 : ℝ) • v4 1 (-1) 1 (-1)} = W1 := by
  constructor
  · rw [orthonormal_iff_ite]
    intro i j
    fin_cases i <;> fin_cases j <;> simp only [Matrix.cons_val, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, sm4, ip4] <;> norm_num
  · apply le_antisymm
    · rw [Submodule.span_le]
      rintro x (rfl | rfl | rfl) <;> simp only [W1, SetLike.mem_coe, Submodule.mem_span_triple]
      · exact ⟨1 / 2, 0, 0, by simp only [sm4, ad4]; norm_num⟩
      · exact ⟨-1 / 2, 1, 0, by simp only [sm4, ad4]; norm_num⟩
      · exact ⟨-1 / 2, 0, 1, by simp only [sm4, ad4]; norm_num⟩
    · rw [W1, Submodule.span_le]
      rintro x (rfl | rfl | rfl) <;> simp only [SetLike.mem_coe, Submodule.mem_span_triple]
      · exact ⟨2, 0, 0, by simp only [sm4, ad4]; norm_num⟩
      · exact ⟨1, 1, 0, by simp only [sm4, ad4]; norm_num⟩
      · exact ⟨1, 0, 1, by simp only [sm4, ad4]; norm_num⟩

/-- Naloga 1, korak 5.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#n1-5
besedilo: »(a) Vse tri norme so $\sqrt4 = 2$, zato je ortonormirana baza $e_1 = \tfrac12(1, 1, 1, 1)$, $e_2 = \tfrac12(1, 1, -1, -1)$, $e_3 = \tfrac12(1, -1, 1, -1)$.« -/
theorem n1_5 : ‖v4 1 1 1 1‖ = √4 ∧ ‖v4 1 1 (-1) (-1)‖ = √4 ∧ ‖v4 1 (-1) 1 (-1)‖ = √4 ∧ √4 = (2 : ℝ) ∧
    Orthonormal ℝ ![(1 / 2 : ℝ) • v4 1 1 1 1, (1 / 2 : ℝ) • v4 1 1 (-1) (-1), (1 / 2 : ℝ) • v4 1 (-1) 1 (-1)] ∧
    Submodule.span ℝ {(1 / 2 : ℝ) • v4 1 1 1 1, (1 / 2 : ℝ) • v4 1 1 (-1) (-1), (1 / 2 : ℝ) • v4 1 (-1) 1 (-1)} = W1 := by
  refine ⟨by rw [nr, ip4]; norm_num, by rw [nr, ip4]; norm_num, by rw [nr, ip4]; norm_num, ?_, baza1⟩
  rw [show (4 : ℝ) = 2 * 2 by norm_num, Real.sqrt_mul_self (by norm_num)]

/-- Naloga 1, korak 6.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#n1-6
besedilo: »(b) $\langle b, u_1 \rangle = 1 + 3 = 4$, $\langle b, u_2 \rangle = 1 - 3 = -2$, $\langle b, u_3 \rangle = 1 - 3 = -2$.« -/
theorem n1_6 : ⟪v4 1 0 0 3, v4 1 1 1 1⟫_ℝ = 1 + 3 ∧ (1 : ℝ) + 3 = 4 ∧ ⟪v4 1 0 0 3, v4 1 1 (-1) (-1)⟫_ℝ = 1 - 3 ∧
    ⟪v4 1 0 0 3, v4 1 (-1) 1 (-1)⟫_ℝ = 1 - 3 ∧ (1 : ℝ) - 3 = -2 := by
  simp only [ip4]; norm_num

/-- Naloga 1, korak 7.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#n1-7
besedilo: »$p = \tfrac{4}{4}u_1 - \tfrac{2}{4}u_2 - \tfrac{2}{4}u_3 = (1, 1, 1, 1) - \tfrac12(1, 1, -1, -1) - \tfrac12(1, -1, 1, -1) = (0, 1, 1, 2)$.« -/
theorem n1_7 : proj (v4 1 1 1 1) (v4 1 0 0 3) + proj (v4 1 1 (-1) (-1)) (v4 1 0 0 3) + proj (v4 1 (-1) 1 (-1)) (v4 1 0 0 3) =
      (4 / 4 : ℝ) • v4 1 1 1 1 - (2 / 4 : ℝ) • v4 1 1 (-1) (-1) - (2 / 4 : ℝ) • v4 1 (-1) 1 (-1) ∧
    (4 / 4 : ℝ) • v4 1 1 1 1 - (2 / 4 : ℝ) • v4 1 1 (-1) (-1) - (2 / 4 : ℝ) • v4 1 (-1) 1 (-1) =
      v4 1 1 1 1 - (1 / 2 : ℝ) • v4 1 1 (-1) (-1) - (1 / 2 : ℝ) • v4 1 (-1) 1 (-1) ∧
    v4 1 1 1 1 - (1 / 2 : ℝ) • v4 1 1 (-1) (-1) - (1 / 2 : ℝ) • v4 1 (-1) 1 (-1) = v4 0 1 1 2 := by
  simp only [proj, ip4, sm4, sb4, ad4]; norm_num

/-- Naloga 1, korak 8.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#n1-8
besedilo: »Ostanek: $b - p = (1, -1, -1, 1)$. Preizkus: $\langle b - p, v_1 \rangle = 1 - 1 - 1 + 1 = 0$, $\langle b - p, v_2 \rangle = 1 - 1 = 0$, $\langle b - p, v_3 \rangle = 1 - 1 = 0$.« -/
theorem n1_8 : v4 1 0 0 3 - v4 0 1 1 2 = v4 1 (-1) (-1) 1 ∧ ⟪v4 1 (-1) (-1) 1, v4 1 1 1 1⟫_ℝ = 1 - 1 - 1 + 1 ∧
    ⟪v4 1 (-1) (-1) 1, v4 1 1 1 1⟫_ℝ = 0 ∧ ⟪v4 1 (-1) (-1) 1, v4 1 1 0 0⟫_ℝ = 1 - 1 ∧ ⟪v4 1 (-1) (-1) 1, v4 1 0 1 0⟫_ℝ = 1 - 1 ∧
    (1 : ℝ) - 1 = 0 := by
  simp only [sb4, ip4]; norm_num

/-- Naloga 1, korak 9.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#n1-9
besedilo: »Razdalja: $\|b - p\| = \sqrt{1 + 1 + 1 + 1} = 2$.« -/
theorem n1_9 : ‖v4 1 0 0 3 - v4 0 1 1 2‖ = √(1 + 1 + 1 + 1) ∧ ‖v4 1 0 0 3 - v4 0 1 1 2‖ = 2 := by
  rw [n1_8.1]
  exact ⟨by rw [nr, ip4]; norm_num, nrv (by norm_num) (by rw [ip4]; norm_num)⟩

/-- Naloga 1, korak 10.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#n1-10
besedilo: »(c) Iščemo $p = \alpha v_1 + \beta v_2 + \gamma v_3 = (\alpha + \beta + \gamma,\ \alpha + \beta,\ \alpha + \gamma,\ \alpha)$. Iz četrte komponente $\alpha = 2$, iz druge $\beta = 1 - 2 = -1$, iz tretje $\gamma = 1 - 2 = -1$; prva komponenta: $2 - 1 - 1 = 0$, se ujema. Torej $p = 2v_1 - v_2 - v_3$.« -/
theorem n1_10 (a b c : ℝ) : a • v4 1 1 1 1 + b • v4 1 1 0 0 + c • v4 1 0 1 0 = v4 (a + b + c) (a + b) (a + c) a ∧
    (v4 0 1 1 2 = a • v4 1 1 1 1 + b • v4 1 1 0 0 + c • v4 1 0 1 0 ↔ a = 2 ∧ b = 1 - 2 ∧ c = 1 - 2) ∧ (1 : ℝ) - 2 = -1 ∧
    (2 : ℝ) - 1 - 1 = 0 ∧ v4 0 1 1 2 = (2 : ℝ) • v4 1 1 1 1 - v4 1 1 0 0 - v4 1 0 1 0 := by
  have h : a • v4 1 1 1 1 + b • v4 1 1 0 0 + c • v4 1 0 1 0 = v4 (a + b + c) (a + b) (a + c) a := by
    simp only [sm4, ad4]; congr 1 <;> ring
  refine ⟨h, ?_, by norm_num, by norm_num, by simp only [sm4, sb4]; norm_num⟩
  rw [h, en4]
  constructor
  · rintro ⟨h1, h2, h3, h4⟩; exact ⟨h4.symm, by linarith, by linarith⟩
  · rintro ⟨rfl, rfl, rfl⟩; norm_num

/-- Pomožno: ortogonalni komplement podprostora W.
pomozno -/
theorem kompl1 : W1ᗮ = Submodule.span ℝ {v4 1 (-1) (-1) 1} := by
  ext x
  rw [Submodule.mem_span_singleton, Submodule.mem_orthogonal]
  constructor
  · intro h
    have h1 := h (v4 1 1 1 1) (Submodule.subset_span (by simp))
    have h2 := h (v4 1 1 0 0) (Submodule.subset_span (by simp))
    have h3 := h (v4 1 0 1 0) (Submodule.subset_span (by simp))
    rw [vek4 x, ip4] at h1 h2 h3
    refine ⟨x 0, ?_⟩
    conv_rhs => rw [vek4 x]
    rw [sm4, en4]
    refine ⟨by ring, by linarith, by linarith, by linarith⟩
  · rintro ⟨a, rfl⟩ u hu
    obtain ⟨p, q, r, rfl⟩ := Submodule.mem_span_triple.1 hu
    simp only [sm4, ad4, ip4]; ring

/-- Naloga 1, korak 11.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#n1-11
besedilo: »$W^\perp$: ker je $\dim W = 3$ in $\mathbb{R}^4 = W \oplus W^\perp$, je $\dim W^\perp = 4 - 3 = 1$. Ostanek $b - p$ je neničeln in pravokoten na $W$, zato $W^\perp = \operatorname{Lin}\{(1, -1, -1, 1)\}$.« -/
theorem n1_11 : Module.finrank ℝ W1 = 3 ∧ IsCompl W1 W1ᗮ ∧ Module.finrank ℝ W1ᗮ = 4 - 3 ∧ 4 - 3 = 1 ∧ v4 1 (-1) (-1) 1 ≠ 0 ∧
    v4 1 (-1) (-1) 1 ∈ W1ᗮ ∧ W1ᗮ = Submodule.span ℝ {v4 1 (-1) (-1) 1} := by
  have h0 : v4 1 (-1) (-1) 1 ≠ 0 := by
    intro h
    have := n1_8.2.1
    have h4 : ⟪v4 1 (-1) (-1) 1, v4 1 (-1) (-1) 1⟫_ℝ = 4 := by rw [ip4]; norm_num
    rw [h, inner_zero_left] at h4; norm_num at h4
  have h1 : Module.finrank ℝ W1ᗮ = 1 := by rw [kompl1]; exact finrank_span_singleton h0
  have h2 := W1.finrank_add_finrank_orthogonal
  rw [h1, finrank_euclideanSpace_fin] at h2
  exact ⟨by omega, Submodule.isCompl_orthogonal _, h1, rfl, h0,
    by rw [kompl1]; exact Submodule.mem_span_singleton_self _, kompl1⟩

/-- Naloga 1, odgovor: (0, 1, 1, 2) je projekcija b na W.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#n1-12
besedilo: »Odgovor: ortonormirana baza je $e_1, e_2, e_3$ iz 5. koraka; $\operatorname{proj}_W b = (0, 1, 1, 2) = 2v_1 - v_2 - v_3$; razdalja je $2$; $W^\perp = \operatorname{Lin}\{(1, -1, -1, 1)\}$.« -/
theorem n1_12 : Orthonormal ℝ ![(1 / 2 : ℝ) • v4 1 1 1 1, (1 / 2 : ℝ) • v4 1 1 (-1) (-1), (1 / 2 : ℝ) • v4 1 (-1) 1 (-1)] ∧
    Submodule.span ℝ {(1 / 2 : ℝ) • v4 1 1 1 1, (1 / 2 : ℝ) • v4 1 1 (-1) (-1), (1 / 2 : ℝ) • v4 1 (-1) 1 (-1)} = W1 ∧
    W1.starProjection (v4 1 0 0 3) = v4 0 1 1 2 ∧ v4 0 1 1 2 = (2 : ℝ) • v4 1 1 1 1 - v4 1 1 0 0 - v4 1 0 1 0 ∧
    ‖v4 1 0 0 3 - v4 0 1 1 2‖ = 2 ∧ W1ᗮ = Submodule.span ℝ {v4 1 (-1) (-1) 1} := by
  have h := (n1_10 0 0 0).2.2.2.2
  refine ⟨baza1.1, baza1.2, ?_, h, n1_9.2, kompl1⟩
  apply Submodule.eq_starProjection_of_mem_orthogonal
  · rw [W1, Submodule.mem_span_triple]
    exact ⟨2, -1, -1, by simp only [sm4, ad4]; norm_num⟩
  · rw [n1_8.1]; exact n1_11.2.2.2.2.2.1

/-! ## Izpitna naloga 2 -/

/-- Naloga 2, korak 1.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#n2-1
besedilo: »Baza $1, x$ ni ortogonalna, ker je $\langle 1, x \rangle = \tfrac12$« -/
theorem n2_1 : ip 1 Polynomial.X = 1 / 2 ∧ ip 1 Polynomial.X ≠ 0 := by
  rw [osn.1, osn.2.1, ipP]; norm_num

/-- Naloga 2, korak 2.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#n2-2
besedilo: »$u_1 = 1$, $\langle u_1, u_1 \rangle = 1$. $u_2 = x - \dfrac{\langle x, 1 \rangle}{\langle 1, 1 \rangle} \cdot 1 = x - \tfrac12$, $\langle u_2, u_2 \rangle = \int_0^1 \left(x - \tfrac12\right)^2 dx = \tfrac{1}{12}$.« -/
theorem n2_2 : ip 1 1 = 1 ∧ Polynomial.X - (ip Polynomial.X 1 / ip 1 1) • (1 : Polynomial ℝ) = Polynomial.X - Polynomial.C (1 / 2) ∧
    ip (Polynomial.X - Polynomial.C (1 / 2)) (Polynomial.X - Polynomial.C (1 / 2)) = ∫ x in (0 : ℝ)..1, (x - 1 / 2) ^ 2 ∧
    (∫ x in (0 : ℝ)..1, (x - 1 / 2) ^ 2) = 1 / 12 := by
  refine ⟨p4_1.2, p4_2.2.2, ?_, p4_3.1⟩
  unfold ip; congr 1; ext x; simp; ring

/-- Naloga 2, korak 3.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#n2-3
besedilo: »$\langle f, u_1 \rangle = \int_0^1 x^2\,dx = \tfrac13$.« -/
theorem n2_3 : ip (Polynomial.X ^ 2) 1 = ∫ x in (0 : ℝ)..1, x ^ 2 ∧ ip (Polynomial.X ^ 2) 1 = 1 / 3 := by
  constructor
  · simp [ip]
  · rw [osn.1, osn.2.2, ipP]; norm_num

/-- Naloga 2, korak 4.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#n2-4
besedilo: »$\langle f, u_2 \rangle = \int_0^1 x^2\left(x - \tfrac12\right) dx = \tfrac14 - \tfrac16 = \tfrac{1}{12}$.« -/
theorem n2_4 : ip (Polynomial.X ^ 2) (Polynomial.X - Polynomial.C (1 / 2)) = ∫ x in (0 : ℝ)..1, x ^ 2 * (x - 1 / 2) ∧
    (∫ x in (0 : ℝ)..1, x ^ 2 * (x - 1 / 2)) = 1 / 4 - 1 / 6 ∧ (1 : ℝ) / 4 - 1 / 6 = 1 / 12 := by
  refine ⟨by simp [ip], ?_, by norm_num⟩
  have := int4 0 0 (-1 / 2) 1 0
  convert this using 2
  · ext x; ring
  · norm_num

/-- Naloga 2, korak 5.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#n2-5
besedilo: »$r = \dfrac{1/3}{1} \cdot 1 + \dfrac{1/12}{1/12}\left(x - \tfrac12\right) = \tfrac13 + x - \tfrac12 = x - \tfrac16$.« -/
theorem n2_5 (x : ℝ) : (1 / 3 : ℝ) / 1 * 1 + (1 / 12) / (1 / 12) * (x - 1 / 2) = 1 / 3 + x - 1 / 2 ∧
    1 / 3 + x - 1 / 2 = x - 1 / 6 := by constructor <;> ring

/-- Naloga 2, korak 6.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#n2-6
besedilo: »Ostanek: $f - r = x^2 - x + \tfrac16$. Preizkus pravokotnosti: $\int_0^1 \left(x^2 - x + \tfrac16\right) dx = \tfrac13 - \tfrac12 + \tfrac16 = 0$ in $\int_0^1 \left(x^3 - x^2 + \tfrac16 x\right) dx = \tfrac14 - \tfrac13 + \tfrac{1}{12} = 0$.« -/
theorem n2_6 : (∀ x : ℝ, x ^ 2 - (x - 1 / 6) = x ^ 2 - x + 1 / 6) ∧
    (∫ x in (0 : ℝ)..1, (x ^ 2 - x + 1 / 6)) = 1 / 3 - 1 / 2 + 1 / 6 ∧ (1 : ℝ) / 3 - 1 / 2 + 1 / 6 = 0 ∧
    (∫ x in (0 : ℝ)..1, (x ^ 3 - x ^ 2 + 1 / 6 * x)) = 1 / 4 - 1 / 3 + 1 / 12 ∧ (1 : ℝ) / 4 - 1 / 3 + 1 / 12 = 0 := by
  refine ⟨fun x => by ring, ?_, by norm_num, ?_, by norm_num⟩
  · have := int4 (1 / 6) (-1) 1 0 0
    rw [show (fun x : ℝ => x ^ 2 - x + 1 / 6) = fun x => 1 / 6 + -1 * x + 1 * x ^ 2 + 0 * x ^ 3 + 0 * x ^ 4 by ext x; ring, this]
    norm_num
  · have := int4 0 (1 / 6) (-1) 1 0
    rw [show (fun x : ℝ => x ^ 3 - x ^ 2 + 1 / 6 * x) = fun x => 0 + 1 / 6 * x + -1 * x ^ 2 + 1 * x ^ 3 + 0 * x ^ 4 by ext x; ring, this]
    norm_num

/-- Naloga 2, korak 7 (f = x², r = x − 1/6).
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#n2-7
besedilo: »Razdalja po Pitagori: $\|f - r\|^2 = \|f\|^2 - \|r\|^2$. Tu je $\|f\|^2 = \int_0^1 x^4\,dx = \tfrac15$ in $\|r\|^2 = \left(\tfrac13\right)^2 \cdot 1 + 1^2 \cdot \tfrac{1}{12} = \tfrac19 + \tfrac{1}{12} = \tfrac{7}{36}$.« -/
theorem n2_7 : ip (P 0 0 1 - P (-1 / 6) 1 0) (P 0 0 1 - P (-1 / 6) 1 0) = ip (P 0 0 1) (P 0 0 1) - ip (P (-1 / 6) 1 0) (P (-1 / 6) 1 0) ∧
    (∫ x in (0 : ℝ)..1, x ^ 4) = 1 / 5 ∧ ip (P 0 0 1) (P 0 0 1) = 1 / 5 ∧
    ip (P (-1 / 6) 1 0) (P (-1 / 6) 1 0) = (1 / 3) ^ 2 * 1 + 1 ^ 2 * (1 / 12) ∧
    (1 / 3 : ℝ) ^ 2 * 1 + 1 ^ 2 * (1 / 12) = 1 / 9 + 1 / 12 ∧ (1 : ℝ) / 9 + 1 / 12 = 7 / 36 := by
  refine ⟨?_, ?_, ?_, ?_, by norm_num, by norm_num⟩
  · rw [(alP _ _ _ _ _ _ 0).1]; simp only [ipP]; norm_num
  · have := int4 0 0 0 0 1
    convert this using 2
    · ext x; ring
    · norm_num
  · rw [ipP]; norm_num
  · rw [ipP]; norm_num

/-- Pomožno: razdalja 1/√180.
pomozno -/
theorem raz2 : √(1 / 180) = 1 / √180 ∧ 1 / √(180 : ℝ) = 1 / (6 * √5) ∧ |1 / (6 * √(5 : ℝ)) - 0.075| < 0.0005 := by
  refine ⟨by rw [Real.sqrt_div zero_le_one, Real.sqrt_one], ?_, ?_⟩
  · rw [show (180 : ℝ) = 6 ^ 2 * 5 by norm_num, Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
  · have h1 : (2.236 : ℝ) < √5 := Real.lt_sqrt_of_sq_lt (by norm_num)
    have h2 : √(5 : ℝ) < 2.237 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
    rw [abs_lt]
    constructor
    · have : (0.0745 : ℝ) < 1 / (6 * √5) := by rw [lt_div_iff₀ (by positivity)]; linarith
      linarith
    · have : 1 / (6 * √5) < (0.0755 : ℝ) := by rw [div_lt_iff₀ (by positivity)]; linarith
      linarith

/-- Naloga 2, korak 8.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#n2-8
besedilo: »$\|f - r\|^2 = \tfrac15 - \tfrac{7}{36} = \tfrac{36 - 35}{180} = \tfrac{1}{180}$, torej $\|f - r\| = \tfrac{1}{\sqrt{180}} = \tfrac{1}{6\sqrt5} \approx 0{,}075$.« -/
theorem n2_8 : ip (P 0 0 1 - P (-1 / 6) 1 0) (P 0 0 1 - P (-1 / 6) 1 0) = 1 / 5 - 7 / 36 ∧ (1 : ℝ) / 5 - 7 / 36 = (36 - 35) / 180 ∧
    ((36 : ℝ) - 35) / 180 = 1 / 180 ∧ √(ip (P 0 0 1 - P (-1 / 6) 1 0) (P 0 0 1 - P (-1 / 6) 1 0)) = 1 / √180 ∧
    1 / √(180 : ℝ) = 1 / (6 * √5) ∧ |1 / (6 * √(5 : ℝ)) - 0.075| < 0.0005 := by
  have h : ip (P 0 0 1 - P (-1 / 6) 1 0) (P 0 0 1 - P (-1 / 6) 1 0) = 1 / 180 := by
    rw [(alP _ _ _ _ _ _ 0).1, ipP]; norm_num
  exact ⟨by rw [h]; norm_num, by norm_num, by norm_num, by rw [h]; exact raz2.1, raz2.2⟩

/-- Naloga 2, odgovor: za vsak polinom a + bx je integral vsaj 1/180, enakost je le pri x − 1/6.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#n2-9
besedilo: »Odgovor: najbližji polinom je $r(x) = x - \tfrac16$, razdalja je $\tfrac{1}{6\sqrt5} \approx 0{,}075$. Noben drug polinom stopnje največ $1$ nima manjšega $\int_0^1 \big(x^2 - r(x)\big)^2 dx$.« -/
theorem n2_9 : (∀ a b : ℝ, 1 / 180 ≤ (∫ x in (0 : ℝ)..1, (x ^ 2 - (a + b * x)) ^ 2) ∧
      ((∫ x in (0 : ℝ)..1, (x ^ 2 - (a + b * x)) ^ 2) = 1 / 180 ↔ a = -1 / 6 ∧ b = 1)) ∧
    √(1 / 180) = 1 / (6 * √5) ∧ |1 / (6 * √(5 : ℝ)) - 0.075| < 0.0005 := by
  refine ⟨fun a b => ?_, raz2.1.trans raz2.2.1, raz2.2.2⟩
  have h : (∫ x in (0 : ℝ)..1, (x ^ 2 - (a + b * x)) ^ 2) = 1 / 180 + (a + b / 2 - 1 / 3) ^ 2 + (b - 1) ^ 2 / 12 := by
    have := int4 (a ^ 2) (2 * a * b) (b ^ 2 - 2 * a) (-2 * b) 1
    rw [show (fun x : ℝ => (x ^ 2 - (a + b * x)) ^ 2) =
      fun x => a ^ 2 + 2 * a * b * x + (b ^ 2 - 2 * a) * x ^ 2 + -2 * b * x ^ 3 + 1 * x ^ 4 by ext x; ring, this]
    ring
  rw [h]
  refine ⟨by nlinarith [sq_nonneg (a + b / 2 - 1 / 3), sq_nonneg (b - 1)], ?_, ?_⟩
  · intro h1
    have h2 : (b - 1) ^ 2 = 0 := by nlinarith [sq_nonneg (a + b / 2 - 1 / 3), sq_nonneg (b - 1)]
    have h3 : (a + b / 2 - 1 / 3) ^ 2 = 0 := by nlinarith [sq_nonneg (a + b / 2 - 1 / 3), sq_nonneg (b - 1)]
    have h4 := pow_eq_zero_iff two_ne_zero |>.1 h2
    have h5 := pow_eq_zero_iff two_ne_zero |>.1 h3
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-! ## Izpitna naloga 3 -/

/-- Naloga 3, definicija: skalarni produkt prostora ustreza vsem trem zahtevam.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#n3-1
besedilo: »Definicija: skalarni produkt je preslikava $\langle \cdot, \cdot \rangle\colon V \times V \to \mathbb{R}$, ki je za vse $u, v, w \in V$ in $\alpha \in \mathbb{R}$ simetrična, $\langle u, v \rangle = \langle v, u \rangle$, linearna v prvem faktorju, $\langle \alpha u + w, v \rangle = \alpha \langle u, v \rangle + \langle w, v \rangle$, in pozitivno definitna, $\langle v, v \rangle \ge 0$ z enakostjo le za $v = 0$.« -/
theorem n3_1 : JeSkalarni (fun u v : V => ⟪u, v⟫_ℝ) := ⟨simetricnost, linearnost, definitnost⟩

/-- Prvi predpis iz naloge 3. -/
def s1 (x y : Fin 2 → ℝ) : ℝ := x 0 * y 0 - x 0 * y 1 - x 1 * y 0 + 3 * x 1 * y 1
/-- Drugi predpis iz naloge 3. -/
def s2 (x y : Fin 2 → ℝ) : ℝ := x 0 * y 0 - 2 * x 0 * y 1 - 2 * x 1 * y 0 + 3 * x 1 * y 1

/-- Naloga 3: oba predpisa sta simetrična in linearna v prvem faktorju.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#n3-2
besedilo: »Oba predpisa sta simetrična (zamenjava $x$ in $y$ ju ne spremeni) in linearna v $x$ (vsak člen vsebuje natanko eno komponento $x$ na prvo potenco).« -/
theorem n3_2 : (∀ x y, s1 x y = s1 y x) ∧ (∀ (a b : ℝ) x y z, s1 (a • x + b • y) z = a * s1 x z + b * s1 y z) ∧
    (∀ x y, s2 x y = s2 y x) ∧ ∀ (a b : ℝ) x y z, s2 (a • x + b • y) z = a * s2 x z + b * s2 y z := by
  refine ⟨fun x y => ?_, fun a b x y z => ?_, fun x y => ?_, fun a b x y z => ?_⟩ <;>
    simp only [s1, s2, Pi.add_apply, Pi.smul_apply, smul_eq_mul] <;> ring

/-- Naloga 3: prvi predpis je skalarni produkt.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#n3-3
besedilo: »Prvi: $\langle x, x \rangle_1 = x_1^2 - 2x_1 x_2 + 3x_2^2 = (x_1 - x_2)^2 + 2x_2^2 \ge 0$. Enakost zahteva $x_2 = 0$ in $x_1 = x_2$, torej $x = 0$. Predpis **je** skalarni produkt.« -/
theorem n3_3 : (∀ x1 x2 : ℝ, s1 ![x1, x2] ![x1, x2] = x1 ^ 2 - 2 * x1 * x2 + 3 * x2 ^ 2 ∧
      x1 ^ 2 - 2 * x1 * x2 + 3 * x2 ^ 2 = (x1 - x2) ^ 2 + 2 * x2 ^ 2 ∧ 0 ≤ (x1 - x2) ^ 2 + 2 * x2 ^ 2 ∧
      ((x1 - x2) ^ 2 + 2 * x2 ^ 2 = 0 ↔ x2 = 0 ∧ x1 = x2)) ∧
    JeSkalarni s1 := by
  have hh : ∀ x1 x2 : ℝ, (x1 - x2) ^ 2 + 2 * x2 ^ 2 = 0 ↔ x2 = 0 ∧ x1 = x2 := fun x1 x2 => by
    constructor
    · intro h
      have h2 : x2 ^ 2 = 0 := by nlinarith [sq_nonneg (x1 - x2), sq_nonneg x2]
      have h3 : (x1 - x2) ^ 2 = 0 := by nlinarith [sq_nonneg (x1 - x2), sq_nonneg x2]
      exact ⟨pow_eq_zero_iff two_ne_zero |>.1 h2, sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 h3)⟩
    · rintro ⟨rfl, rfl⟩; norm_num
  refine ⟨fun x1 x2 => ⟨by simp [s1]; ring, by ring, by positivity, hh x1 x2⟩, fun x y => by unfold s1; ring, fun a u w v => ?_, fun x => ?_⟩
  · simp only [s1, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
  · have e : s1 x x = (x 0 - x 1) ^ 2 + 2 * x 1 ^ 2 := by unfold s1; ring
    simp only [e, hh]
    refine ⟨by positivity, ?_, ?_⟩
    · rintro ⟨h1, h2⟩; ext i; fin_cases i <;> simp [h1, h2]
    · rintro rfl; simp

/-- Naloga 3: drugi predpis ni skalarni produkt.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#n3-4
besedilo: »Drugi: $\langle x, x \rangle_2 = x_1^2 - 4x_1 x_2 + 3x_2^2 = (x_1 - 2x_2)^2 - x_2^2$. Za $x = (2, 1)$ dobimo $4 - 8 + 3 = -1 < 0$. Predpis **ni** skalarni produkt.« -/
theorem n3_4 : (∀ x1 x2 : ℝ, s2 ![x1, x2] ![x1, x2] = x1 ^ 2 - 4 * x1 * x2 + 3 * x2 ^ 2 ∧
      x1 ^ 2 - 4 * x1 * x2 + 3 * x2 ^ 2 = (x1 - 2 * x2) ^ 2 - x2 ^ 2) ∧
    (2 : ℝ) ^ 2 - 4 * 2 * 1 + 3 * 1 ^ 2 = 4 - 8 + 3 ∧ (4 : ℝ) - 8 + 3 = -1 ∧ (-1 : ℝ) < 0 ∧
    s2 ![2, 1] ![2, 1] = -1 ∧ ¬ JeSkalarni s2 := by
  refine ⟨fun x1 x2 => ⟨by simp [s2]; ring, by ring⟩, by norm_num, by norm_num, by norm_num, by simp [s2]; norm_num, fun h => ?_⟩
  have := (h.2.2 ![2, 1]).1
  norm_num [s2] at this

/-- Naloga 3: Cauchy-Schwarz z enakostjo.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#n3-5
besedilo: »Cauchy-Schwarz: v vektorskem prostoru s skalarnim produktom za vse $u, v$ velja $|\langle u, v \rangle| \le \|u\|\,\|v\|$; enakost velja natanko tedaj, ko sta $u$ in $v$ linearno odvisna.« -/
theorem n3_5 (u v : V) : |⟪u, v⟫_ℝ| ≤ ‖u‖ * ‖v‖ ∧ (|⟪u, v⟫_ℝ| = ‖u‖ * ‖v‖ ↔ ¬ LinearIndependent ℝ ![u, v]) :=
  ⟨cs u v, cs_enakost u v⟩

/-- Naloga 3: razvoj kvadrata norme.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#n3-6
besedilo: »Dokaz: za $v = 0$ sta obe strani $0$. Naj bo $v \ne 0$. Za vsak $t \in \mathbb{R}$ je zaradi pozitivne definitnosti $0 \le \|u - tv\|^2 = \|u\|^2 - 2t\langle u, v \rangle + t^2\|v\|^2$.« -/
theorem n3_6 (u v : V) (t : ℝ) : |⟪u, (0 : V)⟫_ℝ| = 0 ∧ ‖u‖ * ‖(0 : V)‖ = 0 ∧ 0 ≤ ‖u - t • v‖ ^ 2 ∧
    ‖u - t • v‖ ^ 2 = ‖u‖ ^ 2 - 2 * t * ⟪u, v⟫_ℝ + t ^ 2 * ‖v‖ ^ 2 := ⟨by simp, by simp, razvoj u v t⟩

/-- Pomožno: nenegativen kvadratni polinom ima nepozitivno diskriminanto.
pomozno -/
theorem disk_pol (A B C : ℝ) (h : ∀ t : ℝ, 0 ≤ A - 2 * t * B + t ^ 2 * C) : 4 * B ^ 2 - 4 * A * C ≤ 0 := by
  have := discrim_le_zero (a := C) (b := -2 * B) (c := A) fun t => by have := h t; nlinarith
  unfold discrim at this; linarith

/-- Naloga 3: diskriminanta.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#n3-7
besedilo: »Na desni je kvadratni polinom v $t$ z vodilnim koeficientom $\|v\|^2 > 0$, ki ni nikjer negativen. Zato nima dveh različnih realnih ničel in njegova diskriminanta je $4\langle u, v \rangle^2 - 4\|u\|^2\|v\|^2 \le 0$. Od tod $\langle u, v \rangle^2 \le \|u\|^2\|v\|^2$ in po korenjenju trditev.« -/
theorem n3_7 (u v : V) (hv : v ≠ 0) : 0 < ‖v‖ ^ 2 ∧ (∀ t : ℝ, 0 ≤ ‖u‖ ^ 2 - 2 * t * ⟪u, v⟫_ℝ + t ^ 2 * ‖v‖ ^ 2) ∧
    (∀ s t : ℝ, ‖u‖ ^ 2 - 2 * s * ⟪u, v⟫_ℝ + s ^ 2 * ‖v‖ ^ 2 = 0 → ‖u‖ ^ 2 - 2 * t * ⟪u, v⟫_ℝ + t ^ 2 * ‖v‖ ^ 2 = 0 → s = t) ∧ 4 * ⟪u, v⟫_ℝ ^ 2 - 4 * ‖u‖ ^ 2 * ‖v‖ ^ 2 ≤ 0 ∧
    ⟪u, v⟫_ℝ ^ 2 ≤ ‖u‖ ^ 2 * ‖v‖ ^ 2 ∧ |⟪u, v⟫_ℝ| ≤ ‖u‖ * ‖v‖ :=
  have h := disk_pol _ _ _ fun t => (razvoj u v t).2 ▸ (razvoj u v t).1
  ⟨by have := norm_pos_iff.2 hv; positivity, fun t => (razvoj u v t).2 ▸ (razvoj u v t).1, ena_nicla u v hv, h, by linarith, cs u v⟩

example := (n3_7 (1 : ℝ) 1 one_ne_zero).2.2.1 1 1 (by simp; norm_num) (by simp; norm_num)

/-- Pomožno: diskriminanta je 0 natanko pri u = t₀v.
pomozno -/
theorem disk_nic (u v : V) (hv : v ≠ 0) : (4 * ⟪u, v⟫_ℝ ^ 2 - 4 * ‖u‖ ^ 2 * ‖v‖ ^ 2 = 0 ↔ ∃ t : ℝ, ‖u - t • v‖ = 0) ∧
    ∀ t : ℝ, ‖u - t • v‖ = 0 ↔ u = t • v := by
  have h2 : ∀ t : ℝ, ‖u - t • v‖ = 0 ↔ u = t • v := fun t => by rw [norm_eq_zero, sub_eq_zero]
  refine ⟨⟨fun h => ?_, ?_⟩, h2⟩
  · have hn : 0 < ‖v‖ := norm_pos_iff.2 hv
    refine ⟨⟪u, v⟫_ℝ / ‖v‖ ^ 2, pow_eq_zero_iff two_ne_zero |>.1 ?_⟩
    rw [(razvoj u v _).2]; field_simp; nlinarith
  · rintro ⟨t, ht⟩
    rw [h2] at ht; subst ht
    rw [real_inner_smul_left, real_inner_self_eq_norm_sq, norm_smul, Real.norm_eq_abs, mul_pow |t|, sq_abs]; ring

/-- Naloga 3: enakost.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#n3-8
besedilo: »Enakost: diskriminanta je $0$ natanko tedaj, ko ima polinom ničlo $t_0$, torej $\|u - t_0 v\| = 0$ in $u = t_0 v$.« -/
theorem n3_8 (u v : V) (hv : v ≠ 0) : (4 * ⟪u, v⟫_ℝ ^ 2 - 4 * ‖u‖ ^ 2 * ‖v‖ ^ 2 = 0 ↔ ∃ t : ℝ, ‖u - t • v‖ = 0) ∧
    ∀ t : ℝ, ‖u - t • v‖ = 0 ↔ u = t • v := disk_nic u v hv

example := n3_8 (1 : ℝ) 1 one_ne_zero

/-- Naloga 3: trikotniška neenakost.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#n3-9
besedilo: »Trikotniška neenakost: $\|u + v\|^2 = \|u\|^2 + 2\langle u, v \rangle + \|v\|^2 \le \|u\|^2 + 2\|u\|\,\|v\| + \|v\|^2 = (\|u\| + \|v\|)^2$. Obe strani sta nenegativni, zato po korenjenju $\|u + v\| \le \|u\| + \|v\|$.« -/
theorem n3_9 (u v : V) : ‖u + v‖ ^ 2 = ‖u‖ ^ 2 + 2 * ⟪u, v⟫_ℝ + ‖v‖ ^ 2 ∧
    ‖u‖ ^ 2 + 2 * ⟪u, v⟫_ℝ + ‖v‖ ^ 2 ≤ ‖u‖ ^ 2 + 2 * ‖u‖ * ‖v‖ + ‖v‖ ^ 2 ∧
    ‖u‖ ^ 2 + 2 * ‖u‖ * ‖v‖ + ‖v‖ ^ 2 = (‖u‖ + ‖v‖) ^ 2 ∧ 0 ≤ ‖u + v‖ ∧ 0 ≤ ‖u‖ + ‖v‖ ∧ ‖u + v‖ ≤ ‖u‖ + ‖v‖ :=
  ⟨(trik u v).1, (trik u v).2.1, (trik u v).2.2, norm_nonneg _, by positivity, norm_add_le u v⟩

/-! ## Drugače -/

/-- Pitagora za projekcijo na premico in najbližja točka.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#na-sliki
besedilo: »Zato velja $\|v\|^2 = \|p\|^2 + \|v - p\|^2$, in noben drug vektor na premici ni bliže konici $v$« -/
theorem na_sliki (u v : V) : ‖v‖ ^ 2 = ‖proj u v‖ ^ 2 + ‖v - proj u v‖ ^ 2 ∧
    ∀ w ∈ Submodule.span ℝ {u}, w ≠ proj u v → ‖v - proj u v‖ < ‖v - w‖ := by
  have h1 : proj u v ∈ Submodule.span ℝ {u} := Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self u)
  have h2 : ∀ w ∈ Submodule.span ℝ {u}, ⟪v - proj u v, w⟫_ℝ = 0 := fun w hw => by
    obtain ⟨a, rfl⟩ := Submodule.mem_span_singleton.1 hw
    rw [real_inner_smul_right, proj, (projekcija u v).2, mul_zero]
  refine ⟨?_, fun w hw hne => lt_of_le_of_ne (najb h1 h2 hw).1 fun h3 => hne ((najb h1 h2 hw).2.1 h3)⟩
  have := pit h1 h2 (Submodule.zero_mem _)
  rw [sub_zero, sub_zero] at this; linarith

example := (na_sliki (1 : ℝ) 1).2 0 (Submodule.zero_mem _) (by simp [proj])

/-- Koeficienta za u₃ in tretji vektor tabele.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#tabela-3
besedilo: »Koeficienta za $u_3$: $\dfrac{\langle v_3, u_1 \rangle}{\langle u_1, u_1 \rangle} = \dfrac{1}{2}$ in $\dfrac{\langle v_3, u_2 \rangle}{\langle u_2, u_2 \rangle} = \dfrac{1/2}{3/2} = \dfrac13$.« -/
theorem tabela_3 : ⟪v3 0 1 1, v3 1 1 0⟫_ℝ / ⟪v3 1 1 0, v3 1 1 0⟫_ℝ = 1 / 2 ∧
    ⟪v3 0 1 1, v3 (1 / 2) (-1 / 2) 1⟫_ℝ / ⟪v3 (1 / 2) (-1 / 2) 1, v3 (1 / 2) (-1 / 2) 1⟫_ℝ = (1 / 2) / (3 / 2) ∧
    (1 / 2 : ℝ) / (3 / 2) = 1 / 3 ∧
    v3 0 1 1 - (1 / 2 : ℝ) • v3 1 1 0 - (1 / 3 : ℝ) • v3 (1 / 2) (-1 / 2) 1 = v3 (-2 / 3) (2 / 3) (2 / 3) := by
  simp only [ip3, sm3, sb3]; norm_num

/-- Bolj natančno: nenegativen kvadratni polinom.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#bolj-1
besedilo: »$$0 \le \|u - t v\|^2 = \|u\|^2 - 2t\langle u, v\rangle + t^2 \|v\|^2 .$$« -/
theorem bolj_1 (u v : V) (t : ℝ) : 0 ≤ ‖u - t • v‖ ^ 2 ∧ ‖u - t • v‖ ^ 2 = ‖u‖ ^ 2 - 2 * t * ⟪u, v⟫_ℝ + t ^ 2 * ‖v‖ ^ 2 :=
  razvoj u v t

/-- Bolj natančno: diskriminanta in enakost.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#bolj-2
besedilo: »Kvadratni polinom v $t$ je nenegativen, zato nima dveh različnih realnih ničel, zato je diskriminanta $4\langle u, v \rangle^2 - 4\|u\|^2\|v\|^2 \le 0$. Enakost velja natanko tedaj, ko sta $u$ in $v$ linearno odvisna.« -/
theorem bolj_2 (u v : V) : (∀ t : ℝ, 0 ≤ ‖u‖ ^ 2 - 2 * t * ⟪u, v⟫_ℝ + t ^ 2 * ‖v‖ ^ 2) ∧
    (v ≠ 0 → ∀ s t : ℝ, ‖u‖ ^ 2 - 2 * s * ⟪u, v⟫_ℝ + s ^ 2 * ‖v‖ ^ 2 = 0 → ‖u‖ ^ 2 - 2 * t * ⟪u, v⟫_ℝ + t ^ 2 * ‖v‖ ^ 2 = 0 → s = t) ∧
    4 * ⟪u, v⟫_ℝ ^ 2 - 4 * ‖u‖ ^ 2 * ‖v‖ ^ 2 ≤ 0 ∧ (|⟪u, v⟫_ℝ| = ‖u‖ * ‖v‖ ↔ ¬ LinearIndependent ℝ ![u, v]) :=
  ⟨fun t => (razvoj u v t).2 ▸ (razvoj u v t).1, ena_nicla u v, (disk u v).1, cs_enakost u v⟩

example := (bolj_2 (1 : ℝ) 1).2.1 one_ne_zero 1 1 (by simp; norm_num) (by simp; norm_num)

/-- Bolj natančno: trikotniška neenakost.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#bolj-3
besedilo: »**Trikotniška neenakost.** $\|u + v\|^2 = \|u\|^2 + 2\langle u, v\rangle + \|v\|^2 \le \|u\|^2 + 2\|u\|\|v\| + \|v\|^2 = (\|u\| + \|v\|)^2$.« -/
theorem bolj_3 (u v : V) : ‖u + v‖ ^ 2 = ‖u‖ ^ 2 + 2 * ⟪u, v⟫_ℝ + ‖v‖ ^ 2 ∧
    ‖u‖ ^ 2 + 2 * ⟪u, v⟫_ℝ + ‖v‖ ^ 2 ≤ ‖u‖ ^ 2 + 2 * ‖u‖ * ‖v‖ + ‖v‖ ^ 2 ∧
    ‖u‖ ^ 2 + 2 * ‖u‖ * ‖v‖ + ‖v‖ ^ 2 = (‖u‖ + ‖v‖) ^ 2 := trik u v

/-- Bolj natančno: Pitagora za projekcijo na W (p je vsota projekcij na ortogonalno bazo).
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#bolj-4
besedilo: »$$\|v - w\|^2 = \|v - p\|^2 + \|p - w\|^2 \ge \|v - p\|^2,$$« -/
theorem bolj_4 {k : ℕ} (u : Fin k → V) (h : ∀ i j, i ≠ j → ⟪u i, u j⟫_ℝ = 0) (v w : V)
    (hw : w ∈ Submodule.span ℝ (Set.range u)) : ‖v - w‖ ^ 2 = ‖v - projW u v‖ ^ 2 + ‖projW u v - w‖ ^ 2 ∧
    ‖v - projW u v‖ ^ 2 + ‖projW u v - w‖ ^ 2 ≥ ‖v - projW u v‖ ^ 2 := by
  obtain ⟨h1, h2⟩ := projW_lastnost u h v
  exact ⟨pit h1 h2 hw, le_add_of_nonneg_right (sq_nonneg _)⟩

example := bolj_4 (![(1 : ℝ)]) (by decide) 1 0 (Submodule.zero_mem _)

/-- Bolj natančno: enakost le za w = p, projekcija ni odvisna od izbire ortogonalne baze.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#bolj-5
besedilo: »z enakostjo le za $w = p$. Projekcija je torej enolična in ni odvisna od izbire ortogonalne baze $W$.« -/
theorem bolj_5 {k l : ℕ} (u : Fin k → V) (u' : Fin l → V) (h : ∀ i j, i ≠ j → ⟪u i, u j⟫_ℝ = 0)
    (h' : ∀ i j, i ≠ j → ⟪u' i, u' j⟫_ℝ = 0) (hW : Submodule.span ℝ (Set.range u) = Submodule.span ℝ (Set.range u')) (v w : V)
    (hw : w ∈ Submodule.span ℝ (Set.range u)) : (‖v - w‖ ^ 2 = ‖v - projW u v‖ ^ 2 ↔ w = projW u v) ∧ projW u v = projW u' v := by
  obtain ⟨h1, h2⟩ := projW_lastnost u h v
  constructor
  · rw [sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _), eq_comm]; exact (najb h1 h2 hw).2
  · have h3 := projW_lastnost u' h' v
    rw [← hW] at h3
    exact (projekcija_podprostor u' h' v (projW u v)).1 (hW ▸ ⟨h1, h2⟩)

example := bolj_5 (![(1 : ℝ)]) (![(1 : ℝ)]) (by decide) (by decide) rfl 1 0 (Submodule.zero_mem _)

/-- Bolj natančno: ortogonalni komplement in projektor.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#bolj-6
besedilo: »**Ortogonalni komplement.** $W^\perp = \{v : \langle v, w \rangle = 0 \text{ za vse } w \in W\}$ je podprostor. V končnorazsežnem prostoru je $V = W \oplus W^\perp$, saj je $v = \operatorname{proj}_W v + (v - \operatorname{proj}_W v)$. Preslikava $P\colon v \mapsto \operatorname{proj}_W v$ je linearna, velja $P^2 = P$« -/
theorem bolj_6 [FiniteDimensional ℝ V] (W : Submodule ℝ V) : (∀ v : V, v ∈ Wᗮ ↔ ∀ w : W, ⟪v, (w : V)⟫_ℝ = 0) ∧ IsCompl W Wᗮ ∧
    (∀ v : V, W.starProjection v ∈ W ∧ v - W.starProjection v ∈ Wᗮ ∧ v = W.starProjection v + (v - W.starProjection v)) ∧
    (∀ (a : ℝ) (v w : V), W.starProjection (a • v + w) = a • W.starProjection v + W.starProjection w) ∧
    ∀ v : V, W.starProjection (W.starProjection v) = W.starProjection v := by
  refine ⟨fun v => by rw [Submodule.mem_orthogonal']; simp, Submodule.isCompl_orthogonal _, fun v =>
    ⟨Submodule.starProjection_apply_mem W v, Submodule.sub_starProjection_mem_orthogonal v, by abel⟩, fun a v w => by rw [map_add, map_smul], fun v =>
    Submodule.starProjection_eq_self_iff.2 (Submodule.starProjection_apply_mem W v)⟩

/-- Bolj natančno: matrika projekcije QQᵀ, stolpci Q so ortonormirani.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#bolj-7
besedilo: »Če so stolpci matrike $Q$ ortonormirana baza $W \subseteq \mathbb{R}^n$, je matrika projekcije $Q Q^{\mathsf T}$.« -/
theorem bolj_7 {n k : ℕ} (Q : Matrix (Fin n) (Fin k) ℝ) (hQ : Q.transpose * Q = 1) (v : Fin n → ℝ) :
    (∃ c, (Q * Q.transpose).mulVec v = Q.mulVec c) ∧ ∀ c, dotProduct (v - (Q * Q.transpose).mulVec v) (Q.mulVec c) = 0 := by
  refine ⟨⟨Q.transpose.mulVec v, by rw [Matrix.mulVec_mulVec]⟩, fun c => ?_⟩
  rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, Matrix.mulVec_sub, Matrix.mulVec_mulVec, ← Matrix.mul_assoc, hQ,
    Matrix.one_mul, sub_self, zero_dotProduct]

example := bolj_7 (1 : Matrix (Fin 2) (Fin 2) ℝ) (by simp) 0

/-! ## Preveri se -/

/-- Brez korena dobimo 25 namesto 5.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#kviz-1
besedilo: »Za $v = (3, 4)$ bi dobil $25$ namesto dolžine $5$.« -/
theorem kviz_1 : ⟪v2 3 4, v2 3 4⟫_ℝ = 25 ∧ ‖v2 3 4‖ = 5 := by
  constructor
  · rw [ip2]; norm_num
  · exact nrv (by norm_num) (by rw [ip2]; norm_num)

/-- Projekcija (4, 2) na (1, 1): napačen odgovor.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#kviz-2a
besedilo: »To je $\langle v, u \rangle u$ brez deljenja; $u$ ni enotski, zato je treba deliti z $\langle u, u \rangle = 2$.« -/
theorem kviz_2a : ⟪v2 4 2, v2 1 1⟫_ℝ • v2 1 1 = v2 6 6 ∧ ‖v2 1 1‖ ≠ 1 ∧ ⟪v2 1 1, v2 1 1⟫_ℝ = 2 := by
  have h : ⟪v2 1 1, v2 1 1⟫_ℝ = 2 := by rw [ip2]; norm_num
  refine ⟨by rw [ip2, (al2 1 1 0 0 _).2.2]; norm_num, fun h1 => ?_, h⟩
  rw [real_inner_self_eq_norm_sq, h1] at h; norm_num at h

/-- Projekcija (4, 2) na (1, 1).
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#kviz-2
besedilo: »$\langle v, u \rangle = 6$, $\langle u, u \rangle = 2$, torej $\operatorname{proj}_u v = 3(1, 1) = (3, 3)$. Preizkus: $v - p = (1, -1) \perp (1, 1)$.« -/
theorem kviz_2 : ⟪v2 4 2, v2 1 1⟫_ℝ = 6 ∧ ⟪v2 1 1, v2 1 1⟫_ℝ = 2 ∧ proj (v2 1 1) (v2 4 2) = (3 : ℝ) • v2 1 1 ∧
    (3 : ℝ) • v2 1 1 = v2 3 3 ∧ v2 4 2 - v2 3 3 = v2 1 (-1) ∧ ⟪v2 1 (-1), v2 1 1⟫_ℝ = 0 := by
  rw [(al2 4 2 3 3 0).2.1, proj, (al2 1 1 0 0 3).2.2, (al2 1 1 0 0 _).2.2]; simp only [ip2]; norm_num

/-- Gram-Schmidt: brez deljenja ostanek ni pravokoten.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#kviz-4a
besedilo: »Odšteto je $\langle v_2, v_1 \rangle v_1 = 2v_1$ brez deljenja z $\langle v_1, v_1 \rangle = 2$. Preizkus: $\langle (0,1,-2), v_1 \rangle = -2 \ne 0$.« -/
theorem kviz_4a : ⟪v3 2 1 0, v3 1 0 1⟫_ℝ • v3 1 0 1 = (2 : ℝ) • v3 1 0 1 ∧ ⟪v3 1 0 1, v3 1 0 1⟫_ℝ = 2 ∧
    v3 2 1 0 - (2 : ℝ) • v3 1 0 1 = v3 0 1 (-2) ∧ ⟪v3 0 1 (-2), v3 1 0 1⟫_ℝ = -2 ∧ (-2 : ℝ) ≠ 0 := by
  simp only [ip3, sm3, sb3]; norm_num

/-- Gram-Schmidt: v₂ ostane nespremenjen le, če je pravokoten na v₁.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#kviz-4b
besedilo: »$v_2$ bi ostal nespremenjen le, če bi bil že pravokoten na $v_1$, a $\langle v_2, v_1 \rangle = 2$.« -/
theorem kviz_4b : (∀ v w : V, v ≠ 0 → (w - proj v w = w ↔ ⟪w, v⟫_ℝ = 0)) ∧ ⟪v3 2 1 0, v3 1 0 1⟫_ℝ = 2 := by
  refine ⟨fun v w hv => ?_, by rw [ip3]; norm_num⟩
  rw [sub_eq_self, proj, smul_eq_zero, or_iff_left hv, div_eq_zero_iff, or_iff_left (real_inner_self_pos.2 hv).ne']

example := (kviz_4b (V := ℝ)).1 1 1 one_ne_zero

/-- Gram-Schmidt: pravilni odgovor.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#kviz-4
besedilo: »$\langle v_2, v_1 \rangle = 2$, $\langle v_1, v_1 \rangle = 2$, zato $u_2 = (2, 1, 0) - (1, 0, 1) = (1, 1, -1)$; res je $\langle u_2, v_1 \rangle = 0$.« -/
theorem kviz_4 : ⟪v3 2 1 0, v3 1 0 1⟫_ℝ = 2 ∧ ⟪v3 1 0 1, v3 1 0 1⟫_ℝ = 2 ∧
    v3 2 1 0 - proj (v3 1 0 1) (v3 2 1 0) = v3 2 1 0 - v3 1 0 1 ∧ v3 2 1 0 - v3 1 0 1 = v3 1 1 (-1) ∧
    ⟪v3 1 1 (-1), v3 1 0 1⟫_ℝ = 0 := by
  simp only [proj, ip3, sm3, sb3]; norm_num

/-- Dolžina projekcije na W.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#kviz-5a
besedilo: »Projekcija je v splošnem krajša od $v$: $\|p\|^2 = \|v\|^2 - \|v - p\|^2$.« -/
theorem kviz_5a {k : ℕ} (u : Fin k → V) (h : ∀ i j, i ≠ j → ⟪u i, u j⟫_ℝ = 0) (v : V) :
    ‖projW u v‖ ^ 2 = ‖v‖ ^ 2 - ‖v - projW u v‖ ^ 2 ∧ ‖projW u v‖ ≤ ‖v‖ := by
  obtain ⟨h1, h2⟩ := projW_lastnost u h v
  have h3 := pit h1 h2 (Submodule.zero_mem _)
  rw [sub_zero, sub_zero] at h3
  exact ⟨by linarith, (sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).1 (by nlinarith [sq_nonneg ‖v - projW u v‖])⟩

example := kviz_5a (![(1 : ℝ)]) (by decide) 1

/-- Projekcija je edina najbližja točka.
trditev: UNI-ULFMF-ALGEBRA1/skalarni-produkt-in-ortogonalnost#kviz-5
besedilo: »Drugi člen je nenegativen in enak $0$ le za $w = p$, zato je $p$ edina najbližja točka.« -/
theorem kviz_5 {k : ℕ} (u : Fin k → V) (h : ∀ i j, i ≠ j → ⟪u i, u j⟫_ℝ = 0) (v w : V)
    (hw : w ∈ Submodule.span ℝ (Set.range u)) : 0 ≤ ‖projW u v - w‖ ^ 2 ∧ (‖projW u v - w‖ ^ 2 = 0 ↔ w = projW u v) ∧
    ‖v - projW u v‖ ≤ ‖v - w‖ ∧ (‖v - projW u v‖ = ‖v - w‖ ↔ w = projW u v) := by
  obtain ⟨h1, h2⟩ := projW_lastnost u h v
  exact ⟨sq_nonneg _, by rw [pow_eq_zero_iff two_ne_zero, norm_eq_zero, sub_eq_zero, eq_comm], najb h1 h2 hw⟩

example := kviz_5 (![(1 : ℝ)]) (by decide) 1 0 (Submodule.zero_mem _)

end Evklid.Lekcije.UNI_ULFMF_ALGEBRA1.SkalarniProduktInOrtogonalnost
