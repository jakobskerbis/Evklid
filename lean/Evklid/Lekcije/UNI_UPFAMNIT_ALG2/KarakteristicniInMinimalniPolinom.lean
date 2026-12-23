/-
vir: content/lessons/UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom.md
sha256: 3c8955fd27028389c17f0d860d94cdef948356a60d47a300bc5e36332aa0b5c8
Model: matrika n × n je `Matrix (Fin n) (Fin n) ℝ`, karakteristični polinom p_A je Mathlibov `A.charpoly` (vrednost v λ je det(λI − A)), minimalni polinom
m_A je `minpoly ℝ A`, p(A) je `aeval A p`, spremenljivka λ v polinomu je `X`, številski koeficient c je `C c`, I je `1` in μI je `μ • 1`. `LV A l`: l je
lastna vrednost, `Dia A`: A = PDP⁻¹ z det P ≠ 0 nad ℝ. »Razpade na različne linearne faktorje« je m_A = ∏ (X − μ) po končni množici S. Model zdravila je
matrika `Az`; enote (mg, ure) so izpuščene.
Ni v Leanu: opis poti zdravila in farmakologije, analogija s filtri kot zgodba, recept po korakih, teleskopski dokaz Cayley-Hamiltonovega
izreka s koeficienti B_k (izrek sam je dokazan), razcep prostora na vsoto jeder kot zapis (dokazan je kriterij, ki iz njega sledi), naslovi seznamov kandidatov
za minimalni polinom (dokazani so minimalni polinomi), našteto znanje za izpit.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_UPFAMNIT_ALG2.KarakteristicniInMinimalniPolinom

open Matrix Polynomial

/-- Število l je lastna vrednost matrike A. -/
def LV {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (l : ℝ) : Prop := ∃ v : Fin n → ℝ, v ≠ 0 ∧ A *ᵥ v = l • v
/-- A je diagonalizabilna: A = PDP⁻¹ z obrnljivo P in diagonalno D. -/
def Dia {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : Prop :=
  ∃ (P : Matrix (Fin n) (Fin n) ℝ) (d : Fin n → ℝ), P.det ≠ 0 ∧ A = P * diagonal d * P⁻¹

/-! ## Pomožni izreki -/

/-- Pomožno: lastna vrednost je ničla determinante.
pomozno -/
theorem lv_det {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (l : ℝ) : LV A l ↔ (l • (1 : Matrix (Fin n) (Fin n) ℝ) - A).det = 0 := by
  rw [← Matrix.exists_mulVec_eq_zero_iff]
  simp only [LV, Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, sub_eq_zero, eq_comm]
/-- Pomožno: vrednost karakterističnega polinoma.
pomozno -/
theorem cp_eval {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (l : ℝ) : A.charpoly.eval l = (l • (1 : Matrix (Fin n) (Fin n) ℝ) - A).det := by
  rw [Matrix.eval_charpoly, Matrix.smul_one_eq_diagonal, Matrix.scalar_apply]
/-- Pomožno: ničle karakterističnega polinoma.
pomozno -/
theorem lv_cp {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (l : ℝ) : LV A l ↔ A.charpoly.eval l = 0 := by rw [cp_eval, lv_det]
/-- Pomožno: polinom matrike na lastnem vektorju.
pomozno -/
theorem pol_v {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (m : ℝ) (v : Fin n → ℝ) (h : A *ᵥ v = m • v) :
    (∀ k : ℕ, (A ^ k) *ᵥ v = m ^ k • v) ∧ ∀ q : ℝ[X], (aeval A q) *ᵥ v = q.eval m • v := by
  have hk : ∀ k : ℕ, (A ^ k) *ᵥ v = m ^ k • v := fun k => by
    induction k with
    | zero => simp
    | succ k ih => rw [pow_succ, ← Matrix.mulVec_mulVec, h, Matrix.mulVec_smul, ih, smul_smul, pow_succ]; congr 1; ring
  refine ⟨hk, fun q => ?_⟩
  induction q using Polynomial.induction_on' with
  | add p q hp hq => rw [map_add, Matrix.add_mulVec, hp, hq, eval_add, add_smul]
  | monomial k a => rw [aeval_monomial, ← Algebra.smul_def, Matrix.smul_mulVec, hk, eval_monomial, smul_smul]
/-- Pomožno: lastna vrednost je ničla vsakega polinoma, ki uniči A.
pomozno -/
theorem lv_koren {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} {m : ℝ} (h : LV A m) {q : ℝ[X]} (hq : aeval A q = 0) : q.eval m = 0 := by
  obtain ⟨v, hv, h1⟩ := h
  have := (pol_v A m v h1).2 q
  rw [hq, Matrix.zero_mulVec] at this
  exact (smul_eq_zero.1 this.symm).resolve_right hv
/-- Pomožno: ničle minimalnega polinoma so natanko lastne vrednosti.
pomozno -/
theorem min_lv {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (m : ℝ) : (minpoly ℝ A).eval m = 0 ↔ LV A m := by
  constructor
  · intro h
    rw [lv_cp]
    obtain ⟨q, hq⟩ := Matrix.minpoly_dvd_charpoly A
    rw [hq, eval_mul, h, zero_mul]
  · intro h; exact lv_koren h (minpoly.aeval ℝ A)
/-- Pomožno: obrnljivost.
pomozno -/
theorem obr {n : ℕ} {P : Matrix (Fin n) (Fin n) ℝ} (h : P.det ≠ 0) : P * P⁻¹ = 1 ∧ P⁻¹ * P = 1 :=
  ⟨Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.2 h), Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.2 h)⟩
/-- Pomožno: polinom matrike PDP⁻¹.
pomozno -/
theorem pol_dia {n : ℕ} {P : Matrix (Fin n) (Fin n) ℝ} (h : P.det ≠ 0) (d : Fin n → ℝ) (q : ℝ[X]) :
    aeval (P * diagonal d * P⁻¹) q = P * diagonal (fun i => q.eval (d i)) * P⁻¹ := by
  obtain ⟨h1, h2⟩ := obr h
  induction q using Polynomial.induction_on' with
  | add p q hp hq =>
    rw [map_add, hp, hq, ← Matrix.add_mul, ← Matrix.mul_add, Matrix.diagonal_add]; simp only [eval_add]
  | monomial k a =>
    have hk : (P * diagonal d * P⁻¹) ^ k = P * diagonal (fun i => d i ^ k) * P⁻¹ := by
      induction k with
      | zero => simp [h1]
      | succ k ih =>
        rw [pow_succ, ih]
        calc P * diagonal (fun i => d i ^ k) * P⁻¹ * (P * diagonal d * P⁻¹)
            = P * diagonal (fun i => d i ^ k) * (P⁻¹ * P) * diagonal d * P⁻¹ := by simp only [Matrix.mul_assoc]
          _ = _ := by rw [h2, Matrix.mul_one, Matrix.mul_assoc P, Matrix.diagonal_mul_diagonal]; simp only [pow_succ]
    rw [aeval_monomial, ← Algebra.smul_def, hk, ← Matrix.smul_mul, ← Matrix.mul_smul, ← Matrix.diagonal_smul]
    simp only [eval_monomial]; rfl
/-- Pomožno: diagonalni elementi so lastne vrednosti.
pomozno -/
theorem dia_lv {n : ℕ} {P : Matrix (Fin n) (Fin n) ℝ} (h : P.det ≠ 0) (d : Fin n → ℝ) (i : Fin n) : LV (P * diagonal d * P⁻¹) (d i) := by
  obtain ⟨h1, h2⟩ := obr h
  refine ⟨P *ᵥ Pi.single i 1, fun h0 => ?_, ?_⟩
  · have : (Pi.single i 1 : Fin n → ℝ) = 0 := by
      rw [← Matrix.one_mulVec (Pi.single i 1), ← h2, ← Matrix.mulVec_mulVec, h0, Matrix.mulVec_zero]
    have := congrFun this i
    simp at this
  · rw [Matrix.mulVec_mulVec, Matrix.mul_assoc, h2, Matrix.mul_one, ← Matrix.mulVec_mulVec, Matrix.diagonal_mulVec_single, ← Matrix.mulVec_smul]
    congr 1; ext j; by_cases hj : j = i
    · subst hj; simp
    · simp [hj]
/-- Pomožno: če A uniči produkt različnih linearnih faktorjev, je diagonalizabilna.
pomozno -/
theorem dia_iz {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (S : Finset ℝ) (h : aeval A (∏ m ∈ S, (X - C m)) = 0) : Dia A := by
  classical
  have hsp : ⊤ ≤ Submodule.span ℝ {v : Fin n → ℝ | ∃ m : ℝ, A *ᵥ v = m • v} := by
    intro v _
    rcases S.eq_empty_or_nonempty with rfl | hS
    · rw [Finset.prod_empty, map_one] at h
      have : v = 0 := by rw [← Matrix.one_mulVec v, h, Matrix.zero_mulVec]
      rw [this]; exact Submodule.zero_mem _
    have h1 : ∑ m ∈ S, Lagrange.basis S id m = 1 := Lagrange.sum_basis (Function.injective_id.injOn) hS
    have h2 : v = ∑ m ∈ S, (aeval A (Lagrange.basis S id m)) *ᵥ v := by
      rw [← Matrix.sum_mulVec, ← map_sum, h1, map_one, Matrix.one_mulVec]
    rw [h2]
    refine Submodule.sum_mem _ fun m hm => Submodule.subset_span ⟨m, ?_⟩
    have h3 : (X - C m) * Lagrange.basis S id m = C (∏ j ∈ S.erase m, (m - j)⁻¹) * ∏ j ∈ S, (X - C j) := by
      rw [← Finset.mul_prod_erase S _ hm, Lagrange.basis]
      simp only [Lagrange.basisDivisor, id, Finset.prod_mul_distrib, ← map_prod]
      ring
    have h4 : (A - m • (1 : Matrix (Fin n) (Fin n) ℝ)) * aeval A (Lagrange.basis S id m) = 0 := by
      have := congrArg (aeval A) h3
      rw [map_mul, map_mul, h, mul_zero, map_sub, aeval_X, aeval_C, Algebra.algebraMap_eq_smul_one] at this
      exact this
    have h5 := congrArg (· *ᵥ v) h4
    simp only [← Matrix.mulVec_mulVec, Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, Matrix.zero_mulVec] at h5
    exact sub_eq_zero.1 h5
  let b0 := Module.Basis.ofSpan hsp
  have hc := Module.finrank_eq_nat_card_basis b0
  rw [Module.finrank_fin_fun] at hc
  have : Finite (↑((linearIndepOn_empty ℝ id).extend (Set.empty_subset {v : Fin n → ℝ | ∃ m : ℝ, A *ᵥ v = m • v}))) :=
    Module.Finite.finite_basis b0
  let b := b0.reindex (Finite.equivFinOfCardEq hc.symm)
  have hb : ∀ i, ∃ m : ℝ, A *ᵥ b i = m • b i := fun i => by
    have := Module.Basis.ofSpan_subset hsp (Set.mem_range_self ((Finite.equivFinOfCardEq hc.symm).symm i))
    simpa [b, b0] using this
  choose d hd using hb
  let P : Matrix (Fin n) (Fin n) ℝ := (Pi.basisFun ℝ (Fin n)).toMatrix b
  have hP : P.det ≠ 0 := by
    have h1 := Module.Basis.toMatrix_mul_toMatrix_flip (Pi.basisFun ℝ (Fin n)) b
    intro h0
    have h2 := congrArg Matrix.det h1
    rw [Matrix.det_mul, Matrix.det_one] at h2
    rw [show ((Pi.basisFun ℝ (Fin n)).toMatrix b).det = 0 from h0, zero_mul] at h2
    exact zero_ne_one h2
  have hAP : A * P = P * diagonal d := by
    ext i j
    rw [Matrix.mul_diagonal, Matrix.mul_apply]
    have := congrFun (hd j) i
    simp only [Matrix.mulVec, dotProduct, Pi.smul_apply, smul_eq_mul] at this
    simp only [P, Module.Basis.toMatrix_apply, Pi.basisFun_repr]
    rw [this]; ring
  refine ⟨P, d, hP, ?_⟩
  rw [← hAP, Matrix.mul_assoc, (obr hP).1, Matrix.mul_one]
/-- Pomožno: diagonalizabilno matriko uniči produkt različnih linearnih faktorjev.
pomozno -/
theorem dia_v {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} (h : Dia A) : ∃ S : Finset ℝ, (∀ m ∈ S, LV A m) ∧ aeval A (∏ m ∈ S, (X - C m)) = 0 := by
  classical
  obtain ⟨P, d, hP, rfl⟩ := h
  refine ⟨Finset.univ.image d, fun m hm => ?_, ?_⟩
  · obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hm; exact dia_lv hP d i
  · rw [pol_dia hP]
    have : (fun i => (∏ m ∈ Finset.univ.image d, (X - C m)).eval (d i)) = 0 := by
      ext i
      rw [eval_prod]
      exact Finset.prod_eq_zero (Finset.mem_image_of_mem d (Finset.mem_univ i)) (by simp)
    rw [this, show diagonal (0 : Fin n → ℝ) = 0 from Matrix.diagonal_zero, Matrix.mul_zero, Matrix.zero_mul]
/-- Pomožno: enakost minimalnega polinoma iz obojestranske deljivosti.
pomozno -/
theorem mineq {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} {p : ℝ[X]} (hp : p.Monic) (h1 : minpoly ℝ A ∣ p) (h2 : p ∣ minpoly ℝ A) :
    minpoly ℝ A = p :=
  eq_of_monic_of_associated (minpoly.monic (Matrix.isIntegral A)) hp (associated_of_dvd_dvd h1 h2)
/-- Pomožno: kriterij z minimalnim polinomom.
pomozno -/
theorem dia_min {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : Dia A ↔ ∃ S : Finset ℝ, minpoly ℝ A = ∏ m ∈ S, (X - C m) := by
  constructor
  · intro h
    obtain ⟨S, hS, h0⟩ := dia_v h
    refine ⟨S, mineq (monic_prod_of_monic _ _ fun m _ => monic_X_sub_C m) (minpoly.dvd ℝ A h0) ?_⟩
    exact Finset.prod_dvd_of_coprime (fun a _ b _ hab => isCoprime_X_sub_C_of_isUnit_sub (sub_ne_zero.2 hab).isUnit)
      fun m hm => dvd_iff_isRoot.2 ((min_lv A m).2 (hS m hm))
  · rintro ⟨S, hS⟩
    exact dia_iz A S (by rw [← hS]; exact minpoly.aeval ℝ A)
/-- Pomožno: večkratna ničla minimalnega polinoma prepreči diagonalizabilnost.
pomozno -/
theorem ni_dia {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} (m : ℝ) (h : (X - C m) ^ 2 ∣ minpoly ℝ A) : ¬ Dia A := by
  rw [dia_min]
  rintro ⟨S, hS⟩
  have h1 : Squarefree (∏ m ∈ S, (X - C m)) := (separable_prod_X_sub_C_iff'.2 fun a _ b _ hab => hab).squarefree
  rw [← hS] at h1
  have := h1 (X - C m) (by rw [← sq]; exact h)
  exact not_isUnit_X_sub_C m this
/-- Pomožno: vrednost linearnih faktorjev.
pomozno -/
theorem fak {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (a : ℝ) : aeval A (X - C a) = A - a • (1 : Matrix (Fin n) (Fin n) ℝ) := by
  rw [map_sub, aeval_X, aeval_C, Algebra.algebraMap_eq_smul_one]
/-- Pomožno: minimalni polinom z dvema različnima ničlama.
pomozno -/
theorem min2 {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} {a b : ℝ} (hab : a ≠ b) (ha : LV A a) (hb : LV A b)
    (h : (A - a • (1 : Matrix (Fin n) (Fin n) ℝ)) * (A - b • (1 : Matrix (Fin n) (Fin n) ℝ)) = 0) :
    minpoly ℝ A = (X - C a) * (X - C b) ∧ Dia A := by
  have h0 : aeval A ((X - C a) * (X - C b)) = 0 := by rw [map_mul, fak, fak, h]
  constructor
  · refine mineq ((monic_X_sub_C a).mul (monic_X_sub_C b)) (minpoly.dvd ℝ A h0) ?_
    exact (isCoprime_X_sub_C_of_isUnit_sub (sub_ne_zero.2 hab).isUnit).mul_dvd (dvd_iff_isRoot.2 ((min_lv A a).2 ha))
      (dvd_iff_isRoot.2 ((min_lv A b).2 hb))
  · exact dia_iz A {a, b} (by rw [Finset.prod_pair hab]; exact h0)
/-- Pomožno: minimalni polinom z dvojno ničlo.
pomozno -/
theorem mink {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} {a : ℝ} (h1 : A - a • (1 : Matrix (Fin n) (Fin n) ℝ) ≠ 0)
    (h : (A - a • (1 : Matrix (Fin n) (Fin n) ℝ)) ^ 2 = 0) : minpoly ℝ A = (X - C a) ^ 2 ∧ ¬ Dia A := by
  have h0 : aeval A ((X - C a) ^ 2) = 0 := by rw [map_pow, fak, h]
  have hm : minpoly ℝ A = (X - C a) ^ 2 := by
    obtain ⟨i, hi, hs⟩ := (dvd_prime_pow (prime_X_sub_C a) 2).1 (minpoly.dvd ℝ A h0)
    have e := eq_of_monic_of_associated (minpoly.monic (Matrix.isIntegral A)) ((monic_X_sub_C a).pow i) hs
    have h2 := minpoly.aeval ℝ A
    rw [e, map_pow, fak] at h2
    interval_cases i
    · rw [pow_zero] at h2; exact absurd (by rw [← mul_one (A - _), h2, mul_zero]) h1
    · rw [pow_one] at h2; exact absurd h2 h1
    · exact e
  exact ⟨hm, ni_dia a (by rw [hm])⟩
/-- Pomožno: minimalni polinom (λ − a)²(λ − b).
pomozno -/
theorem min21 {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} {a b : ℝ} (hb : LV A b)
    (h1 : (A - a • (1 : Matrix (Fin n) (Fin n) ℝ)) * (A - b • (1 : Matrix (Fin n) (Fin n) ℝ)) ≠ 0)
    (h : (A - a • (1 : Matrix (Fin n) (Fin n) ℝ)) ^ 2 * (A - b • (1 : Matrix (Fin n) (Fin n) ℝ)) = 0) :
    minpoly ℝ A = (X - C a) ^ 2 * (X - C b) ∧ ¬ Dia A := by
  have h0 : aeval A ((X - C a) ^ 2 * (X - C b)) = 0 := by rw [map_mul, map_pow, fak, fak, h]
  obtain ⟨q, hq⟩ : (X - C b) ∣ minpoly ℝ A := dvd_iff_isRoot.2 ((min_lv A b).2 hb)
  have hd := minpoly.dvd ℝ A h0
  rw [hq, mul_comm (X - C b)] at hd
  have hd' := (mul_dvd_mul_iff_right (X_sub_C_ne_zero b)).1 hd
  obtain ⟨i, hi, hs⟩ := (dvd_prime_pow (prime_X_sub_C a) 2).1 hd'
  have hqm : q.Monic := (monic_X_sub_C b).of_mul_monic_left (by rw [← hq]; exact minpoly.monic (Matrix.isIntegral A))
  have e := eq_of_monic_of_associated hqm ((monic_X_sub_C a).pow i) hs
  have h2 := minpoly.aeval ℝ A
  rw [hq, mul_comm, e, map_mul, map_pow, fak, fak] at h2
  have hm : minpoly ℝ A = (X - C a) ^ 2 * (X - C b) := by
    interval_cases i
    · rw [pow_zero, one_mul] at h2; exact absurd (by rw [h2, mul_zero]) h1
    · rw [pow_one] at h2; exact absurd h2 h1
    · rw [hq, e, mul_comm]
  exact ⟨hm, ni_dia a (by rw [hm]; exact dvd_mul_right _ _)⟩
/-- Pomožno: karakteristični polinom matrike 2 × 2.
pomozno -/
theorem cp2 (a b c d : ℝ) : (!![a, b; c, d]).charpoly = X ^ 2 - C (a + d) * X + C (a * d - b * c) := by
  rw [Matrix.charpoly_fin_two, Matrix.trace_fin_two_of, Matrix.det_fin_two_of]
/-- Pomožno: karakteristični polinom matrike 3 × 3.
pomozno -/
theorem cp3 (a b c d e f g h k l : ℝ) : (!![a, b, c; d, e, f; g, h, k]).charpoly.eval l =
    (l - a) * ((l - e) * (l - k) - f * h) - b * (d * (l - k) + f * g) - c * (d * h + (l - e) * g) := by
  rw [cp_eval]; simp [Matrix.det_fin_three]; ring
/-- Pomožno.
pomozno -/
theorem mv2 (a b c d x y : ℝ) : !![a, b; c, d] *ᵥ ![x, y] = ![a * x + b * y, c * x + d * y] := by
  ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_succ]
/-- Pomožno.
pomozno -/
theorem mm2 (a b c d e f g h : ℝ) : !![a, b; c, d] * !![e, f; g, h] = !![a * e + b * g, a * f + b * h; c * e + d * g, c * f + d * h] :=
  Matrix.mul_fin_two ..
/-- Pomožno.
pomozno -/
theorem mm3 (a b c d e f g h k a' b' c' d' e' f' g' h' k' : ℝ) : !![a, b, c; d, e, f; g, h, k] * !![a', b', c'; d', e', f'; g', h', k'] =
    !![a * a' + b * d' + c * g', a * b' + b * e' + c * h', a * c' + b * f' + c * k';
       d * a' + e * d' + f * g', d * b' + e * e' + f * h', d * c' + e * f' + f * k';
       g * a' + h * d' + k * g', g * b' + h * e' + k * h', g * c' + h * f' + k * k'] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_succ] <;> ring
/-- Pomožno.
pomozno -/
theorem sc2 (a b c d l : ℝ) : !![a, b; c, d] - l • (1 : Matrix (Fin 2) (Fin 2) ℝ) = !![a - l, b; c, d - l] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp
/-- Pomožno.
pomozno -/
theorem sc3 (a b c d e f g h k l : ℝ) : !![a, b, c; d, e, f; g, h, k] - l • (1 : Matrix (Fin 3) (Fin 3) ℝ) =
    !![a - l, b, c; d, e - l, f; g, h, k - l] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp

/-- Matrika modela zdravila, (0,5 0,1; 0,2 0,6). -/
noncomputable def Az : Matrix (Fin 2) (Fin 2) ℝ := !![0.5, 0.1; 0.2, 0.6]
/-- Pomožno: karakteristični polinom modela.
pomozno -/
theorem az_cp : Az.charpoly = X ^ 2 - C 1.1 * X + C 0.28 := by rw [Az, cp2]; norm_num
/-- Pomožno: Cayley-Hamilton za 2 × 2 v obliki A² = sA − dI.
pomozno -/
theorem kvadrat (A : Matrix (Fin 2) (Fin 2) ℝ) (s d : ℝ) (h : A.charpoly = X ^ 2 - C s * X + C d) :
    A ^ 2 = s • A - d • (1 : Matrix (Fin 2) (Fin 2) ℝ) := by
  have := Matrix.aeval_self_charpoly A
  rw [h, map_add, map_sub, map_mul, map_pow, aeval_X, aeval_C, aeval_C, ← Algebra.smul_def, Algebra.algebraMap_eq_smul_one] at this
  rw [← sub_eq_zero, ← this]; abel
/-- Pomožno: A² v modelu.
pomozno -/
theorem az_kv : Az ^ 2 = (1.1 : ℝ) • Az - (0.28 : ℝ) • (1 : Matrix (Fin 2) (Fin 2) ℝ) := kvadrat Az _ _ az_cp
/-- Pomožno: lastna vektorja modela.
pomozno -/
theorem az_lv : LV Az 0.7 ∧ LV Az 0.4 := by
  constructor <;> rw [lv_cp, az_cp] <;> simp <;> norm_num
/-- Pomožno: minimalni polinom modela.
pomozno -/
theorem az_min : minpoly ℝ Az = (X - C 0.7) * (X - C 0.4) ∧ Dia Az := by
  refine min2 (by norm_num) az_lv.1 az_lv.2 ?_
  rw [Az, sc2, sc2, mm2]
  ext i j; fin_cases i <;> fin_cases j <;> norm_num
/-- Pomožno: razcep x² − (a + b)x + ab.
pomozno -/
theorem raz (a b s d : ℝ) (hs : s = a + b) (hd : d = a * b) : (X ^ 2 - C s * X + C d : ℝ[X]) = (X - C a) * (X - C b) := by
  rw [hs, hd, C_add, C_mul]; ring

/-! ## Razlaga -/

/-- Cayley-Hamiltonov izrek: polinom det(λI − A), izračunan v A, je ničelna matrika.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#uvod
besedilo: »Iz nje izračunaj polinom $p_A(\lambda) = \det(\lambda I - A)$. Nato v ta polinom namesto števila $\lambda$ vstavi kar matriko $A$. Dobiš **ničelno matriko**« -/
theorem uvod {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : (∀ l : ℝ, A.charpoly.eval l = (l • (1 : Matrix (Fin n) (Fin n) ℝ) - A).det) ∧
    aeval A A.charpoly = 0 := ⟨cp_eval A, Matrix.aeval_self_charpoly A⟩

/-- Model: količina zdravila čez eno uro.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#model
besedilo: »V eni uri ostane v krvi polovica zdravila iz krvi, petina preide v tkivo, ostalo se izloči. Iz tkiva se desetina vrne v kri, $60\,\%$ ostane v tkivu, ostalo telo razgradi. Če je $x = (k, t)$ količina v krvi in tkivu, je količina čez eno uro $Ax$« -/
theorem model (k t : ℝ) : Az *ᵥ ![k, t] = ![1 / 2 * k + 1 / 10 * t, 1 / 5 * k + 60 / 100 * t] := by
  rw [Az, mv2]; norm_num

/-- Lastne vrednosti so rešitve enačbe det(λI − A) = 0.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#lastne
besedilo: »Lastne vrednosti že znaš iskati: rešiš $\det(\lambda I - A) = 0$.« -/
theorem lastne {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (l : ℝ) :
    (∃ v : Fin n → ℝ, v ≠ 0 ∧ A *ᵥ v = l • v) ↔ (l • (1 : Matrix (Fin n) (Fin n) ℝ) - A).det = 0 := lv_det A l

/-- Karakteristični polinom modela.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#model-polinom
besedilo: »$$\det\begin{pmatrix} \lambda - 0{,}5 & -0{,}1 \\ -0{,}2 & \lambda - 0{,}6 \end{pmatrix} = \lambda^2 - 1{,}1\lambda + 0{,}28.$$« -/
theorem model_polinom (l : ℝ) : (!![l - 0.5, -0.1; -0.2, l - 0.6]).det = l ^ 2 - 1.1 * l + 0.28 ∧
    l • (1 : Matrix (Fin 2) (Fin 2) ℝ) - Az = !![l - 0.5, -0.1; -0.2, l - 0.6] := by
  constructor
  · rw [Matrix.det_fin_two_of]; ring
  · ext i j; fin_cases i <;> fin_cases j <;> simp [Az]

/-- Sled, determinanta in ničli modela.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#model-nicli
besedilo: »Koeficient pri $\lambda$ je minus sled ($0{,}5 + 0{,}6 = 1{,}1$), prosti člen je determinanta ($0{,}30 - 0{,}02 = 0{,}28$). Ničli sta $0{,}7$ in $0{,}4$.« -/
theorem model_nicli (l : ℝ) : Az.trace = 0.5 + 0.6 ∧ (0.5 : ℝ) + 0.6 = 1.1 ∧ Az.det = 0.30 - 0.02 ∧ (0.30 : ℝ) - 0.02 = 0.28 ∧
    Az.charpoly = X ^ 2 - C Az.trace * X + C Az.det ∧ (l ^ 2 - 1.1 * l + 0.28 = 0 ↔ l = 0.7 ∨ l = 0.4) := by
  refine ⟨by rw [Az, Matrix.trace_fin_two_of], by norm_num, by rw [Az, Matrix.det_fin_two_of]; norm_num, by norm_num,
    Matrix.charpoly_fin_two Az, ?_⟩
  rw [show l ^ 2 - 1.1 * l + 0.28 = (l - 0.7) * (l - 0.4) by ring, mul_eq_zero, sub_eq_zero, sub_eq_zero]

/-- Karakteristični polinom.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#karakteristicni
besedilo: »$$p_A(\lambda) = \det(\lambda I - A).$$« -/
theorem karakteristicni {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (l : ℝ) :
    A.charpoly.eval l = (l • (1 : Matrix (Fin n) (Fin n) ℝ) - A).det := cp_eval A l

/-- Karakteristični polinom je moničen stopnje n, ničle so lastne vrednosti.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#monicen
besedilo: »To je **moničen** polinom stopnje $n$: vodilni koeficient je $1$. Njegove ničle so natanko lastne vrednosti« -/
theorem monicen {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : A.charpoly.Monic ∧ A.charpoly.natDegree = n ∧
    ∀ l, A.charpoly.eval l = 0 ↔ LV A l :=
  ⟨Matrix.charpoly_monic A, by rw [Matrix.charpoly_natDegree_eq_dim, Fintype.card_fin], fun l => (lv_cp A l).symm⟩

/-- Drugi zapis karakterističnega polinoma se razlikuje za faktor (−1)ⁿ in ima iste ničle.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#drugi-zapis
besedilo: »Nekateri učbeniki pišejo $\det(A - \lambda I)$; ta se razlikuje za faktor $(-1)^n$, ničle pa so iste.« -/
theorem drugi_zapis {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (l : ℝ) : (A - l • (1 : Matrix (Fin n) (Fin n) ℝ)).det = (-1) ^ n * A.charpoly.eval l ∧
    ((A - l • (1 : Matrix (Fin n) (Fin n) ℝ)).det = 0 ↔ A.charpoly.eval l = 0) := by
  have h : (A - l • (1 : Matrix (Fin n) (Fin n) ℝ)).det = (-1) ^ n * A.charpoly.eval l := by
    rw [cp_eval, ← neg_sub, Matrix.det_neg, Fintype.card_fin]
  refine ⟨h, ?_⟩
  rw [h, mul_eq_zero]
  exact ⟨fun h => h.resolve_left (pow_ne_zero _ (by norm_num)), Or.inr⟩

/-- Stolpca tabele: A² in 1,1A − 0,28I.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#tabela
besedilo: »Stolpca tabele se ujemata, zato $p_A(A) = 0$« -/
theorem tabela : Az ^ 2 = !![0.27, 0.11; 0.22, 0.38] ∧ (1.1 : ℝ) • Az - (0.28 : ℝ) • (1 : Matrix (Fin 2) (Fin 2) ℝ) = !![0.27, 0.11; 0.22, 0.38] ∧
    aeval Az Az.charpoly = 0 := by
  have h : Az ^ 2 = !![0.27, 0.11; 0.22, 0.38] := by
    rw [sq, Az, mm2]; ext i j; fin_cases i <;> fin_cases j <;> norm_num
  exact ⟨h, by rw [← az_kv, h], Matrix.aeval_self_charpoly Az⟩

/-- Cayley-Hamiltonov izrek.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#cayley-hamilton
besedilo: »**Cayley-Hamiltonov izrek.** Za vsako kvadratno matriko $A$ velja $p_A(A) = 0$.« -/
theorem cayley_hamilton {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : aeval A A.charpoly = 0 := Matrix.aeval_self_charpoly A

/-- Vsaka potenca matrike 2 × 2 je kombinacija A in I.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#potence
besedilo: »Posledica za model: $A^2 = 1{,}1A - 0{,}28I$. Vsako višjo potenco lahko tako znižaš, dokler ne ostane le kombinacija $A$ in $I$. Pri matriki $2 \times 2$ je tako vsaka potenca $A^k$ določena z le dvema številoma: koeficientoma pri $A$ in $I$.« -/
theorem potence : Az ^ 2 = (1.1 : ℝ) • Az - (0.28 : ℝ) • (1 : Matrix (Fin 2) (Fin 2) ℝ) ∧
    ∀ (A : Matrix (Fin 2) (Fin 2) ℝ) (k : ℕ), ∃ a b : ℝ, A ^ k = a • A + b • (1 : Matrix (Fin 2) (Fin 2) ℝ) := by
  refine ⟨az_kv, fun A k => ?_⟩
  have h := kvadrat A _ _ (Matrix.charpoly_fin_two A)
  induction k with
  | zero => exact ⟨0, 1, by simp⟩
  | succ k ih =>
    obtain ⟨a, b, hk⟩ := ih
    refine ⟨a * A.trace + b, -(a * A.det), ?_⟩
    rw [pow_succ, hk, add_mul, smul_mul_assoc, ← sq, h, smul_mul_assoc, one_mul, smul_sub, smul_smul, smul_smul, add_smul, neg_smul]; abel

/-- Minimalni polinom je moničen polinom najmanjše stopnje, ki uniči A.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#minimalni
besedilo: »**Minimalni polinom** $m_A$ je moničen polinom najmanjše stopnje, za katerega je $m_A(A) = 0$« -/
theorem minimalni {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : (minpoly ℝ A).Monic ∧ aeval A (minpoly ℝ A) = 0 ∧
    ∀ q : ℝ[X], q.Monic → aeval A q = 0 → (minpoly ℝ A).degree ≤ q.degree :=
  ⟨minpoly.monic (Matrix.isIntegral A), minpoly.aeval ℝ A, fun _ hq h => minpoly.min ℝ A hq h⟩

example := (minimalni (1 : Matrix (Fin 2) (Fin 2) ℝ)).2.2 (X - C 1) (monic_X_sub_C 1) (by simp)

/-- Minimalni polinom deli vsak polinom, ki uniči A.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#deli
besedilo: »$m_A$ deli vsak polinom $q$ s $q(A) = 0$, torej tudi $p_A$;« -/
theorem deli {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : (∀ q : ℝ[X], aeval A q = 0 → minpoly ℝ A ∣ q) ∧ minpoly ℝ A ∣ A.charpoly :=
  ⟨fun _ h => minpoly.dvd ℝ A h, Matrix.minpoly_dvd_charpoly A⟩

example := (deli (1 : Matrix (Fin 2) (Fin 2) ℝ)).1 (X - C 1) (by simp)

/-- Minimalni in karakteristični polinom imata iste ničle; večkratnosti v prvem niso večje, lahko pa so manjše (identiteta 2 × 2).
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#iste-nicle
besedilo: »$m_A$ in $p_A$ imata **iste ničle**, le večkratnosti v $m_A$ so lahko manjše.« -/
theorem iste_nicle {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (m : ℝ) : ((minpoly ℝ A).eval m = 0 ↔ A.charpoly.eval m = 0) ∧
    (minpoly ℝ A).rootMultiplicity m ≤ A.charpoly.rootMultiplicity m ∧
    ∃ M : Matrix (Fin 2) (Fin 2) ℝ, (minpoly ℝ M).rootMultiplicity 1 = 1 ∧ M.charpoly.rootMultiplicity 1 = 2 := by
  refine ⟨by rw [min_lv, lv_cp], ?_, 1, ?_, ?_⟩
  · obtain ⟨q, hq⟩ := Matrix.minpoly_dvd_charpoly A
    have h0 : minpoly ℝ A * q ≠ 0 := by rw [← hq]; exact (Matrix.charpoly_monic A).ne_zero
    rw [hq, rootMultiplicity_mul h0]; exact Nat.le_add_right _ _
  · rw [minpoly.one, ← C_1, rootMultiplicity_X_sub_C_self]
  · rw [Matrix.charpoly_one, ← C_1, rootMultiplicity_X_sub_C_pow, Fintype.card_fin]

/-- Zakaj je lastna vrednost ničla minimalnega polinoma.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#zakaj-nicla
besedilo: »Druga točka velja, ker iz $Av = \mu v$ sledi $m_A(A)v = m_A(\mu)v$; leva stran je $0$, $v \ne 0$, zato $m_A(\mu) = 0$.« -/
theorem zakaj_nicla {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (m : ℝ) (v : Fin n → ℝ) (hv : v ≠ 0) (h : A *ᵥ v = m • v) :
    (aeval A (minpoly ℝ A)) *ᵥ v = (minpoly ℝ A).eval m • v ∧ (aeval A (minpoly ℝ A)) *ᵥ v = 0 ∧ (minpoly ℝ A).eval m = 0 :=
  ⟨(pol_v A m v h).2 _, by rw [minpoly.aeval, Matrix.zero_mulVec], (min_lv A m).2 ⟨v, hv, h⟩⟩

example := zakaj_nicla (1 : Matrix (Fin 1) (Fin 1) ℝ) 1 1 one_ne_zero (by simp)

/-- Minimalni polinom modela zdravila.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#model-minimalni
besedilo: »Pri modelu zdravila je $p_A = (\lambda - 0{,}7)(\lambda - 0{,}4)$. Kandidati za $m_A$ so delitelji $p_A$ z obema ničlama; tak je le $p_A$ sam. Zato $m_A = p_A$.« -/
theorem model_minimalni : Az.charpoly = (X - C 0.7) * (X - C 0.4) ∧ minpoly ℝ Az = Az.charpoly := by
  have h : Az.charpoly = (X - C 0.7) * (X - C 0.4) := by rw [az_cp]; exact raz _ _ _ _ (by norm_num) (by norm_num)
  exact ⟨h, by rw [h]; exact az_min.1⟩

/-- Kriterij diagonalizabilnosti.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#kriterij
besedilo: »$A$ je diagonalizabilna natanko tedaj, ko $m_A$ razpade na **različne** linearne faktorje« -/
theorem kriterij {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : (∃ (P : Matrix (Fin n) (Fin n) ℝ) (d : Fin n → ℝ), P.det ≠ 0 ∧ A = P * diagonal d * P⁻¹) ↔
    ∃ S : Finset ℝ, minpoly ℝ A = ∏ m ∈ S, (X - C m) := dia_min A

/-- Model zdravila je diagonalizabilen; na lastnih vektorjih se količina množi z 0,7 oziroma 0,4.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#model-diagonalizabilen
besedilo: »Model zdravila je diagonalizabilen. V bazi lastnih vektorjev razpade na dva neodvisna načina: eden upada s faktorjem $0{,}7$ na uro, drugi s faktorjem $0{,}4$.« -/
theorem model_diagonalizabilen : Dia Az ∧ Az *ᵥ ![1, 2] = (0.7 : ℝ) • ![1, 2] ∧ Az *ᵥ ![1, -1] = (0.4 : ℝ) • ![1, -1] ∧
    (∀ k t : ℝ, ![k, t] = ((k + t) / 3) • ![1, 2] + ((2 * k - t) / 3) • ![1, -1]) := by
  refine ⟨az_min.2, ?_, ?_, fun k t => ?_⟩
  · rw [Az, mv2]; ext i; fin_cases i <;> norm_num
  · rw [Az, mv2]; ext i; fin_cases i <;> norm_num
  · ext i; fin_cases i <;> simp <;> ring

/-- Dolgoročno prevlada 0,7^k: količina, deljena z 0,7^k, gre proti večkratniku lastnega vektorja (1, 2), ki ni 0, ko v telesu je kaj zdravila.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#prevlada
besedilo: »Dolgoročno prevlada počasnejši, $0{,}7^k$.« -/
theorem prevlada (k t : ℝ) : Filter.Tendsto (fun m : ℕ => ((0.7 : ℝ) ^ m)⁻¹ • ((Az ^ m) *ᵥ ![k, t])) Filter.atTop
    (nhds (((k + t) / 3) • ![1, 2])) ∧ (0 < k + t → ((k + t) / 3) • ![(1 : ℝ), 2] ≠ 0) := by
  refine ⟨?_, fun h h0 => ?_⟩
  swap
  · have := congrFun h0 0; simp at this; linarith
  obtain ⟨-, h1, h2, h3⟩ := model_diagonalizabilen
  have e : ∀ m : ℕ, ((0.7 : ℝ) ^ m)⁻¹ • ((Az ^ m) *ᵥ ![k, t]) =
      ((k + t) / 3) • ![1, 2] + ((4 / 7 : ℝ) ^ m) • (((2 * k - t) / 3) • ![1, -1]) := by
    intro m
    have q : (4 / 7 : ℝ) ^ m = ((0.7 : ℝ) ^ m)⁻¹ * 0.4 ^ m := by rw [← inv_pow, ← mul_pow]; norm_num
    have p : (0.7 : ℝ) ^ m ≠ 0 := by positivity
    rw [h3 k t, Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul, (pol_v Az _ _ h1).1, (pol_v Az _ _ h2).1, q, smul_add]
    congr 1
    · rw [smul_comm, smul_smul ((0.7 : ℝ) ^ m)⁻¹, inv_mul_cancel₀ p, one_smul]
    · simp only [smul_smul]; congr 1; ring
  simp only [e]
  have := (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (4 / 7 : ℝ)) (by norm_num) (by norm_num)).smul_const (((2 * k - t) / 3) • ![(1 : ℝ), -1])
  simpa using this.const_add (((k + t) / 3) • ![(1 : ℝ), 2])

example := (prevlada 100 0).2 (by norm_num)

/-- Trije različni ničli karakterističnega polinoma že dajo diagonalizabilnost.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#tri-nicle
besedilo: »Ničle $p_A$ so že različne, $m_A$ pa ima iste ničle in deli $p_A$, zato $m_A = p_A$ z enostavnimi ničlami. Matrika je diagonalizabilna« -/
theorem tri_nicle (A : Matrix (Fin 3) (Fin 3) ℝ) (h : A.charpoly = (X - C 1) * (X - C 2) * (X - C 5)) :
    minpoly ℝ A = A.charpoly ∧ Dia A := by
  have hd : Dia A := dia_iz A {1, 2, 5} (by
    rw [Finset.prod_insert (by norm_num), Finset.prod_pair (by norm_num), ← mul_assoc, ← h]; exact Matrix.aeval_self_charpoly A)
  refine ⟨mineq (Matrix.charpoly_monic A) (Matrix.minpoly_dvd_charpoly A) ?_, hd⟩
  have r : ∀ m : ℝ, A.charpoly.eval m = 0 → X - C m ∣ minpoly ℝ A := fun m hm => dvd_iff_isRoot.2 ((min_lv A m).2 ((lv_cp A m).2 hm))
  have k : ∀ a b : ℝ, a ≠ b → IsCoprime (X - C a) (X - C b) := fun a b hab => isCoprime_X_sub_C_of_isUnit_sub (sub_ne_zero.2 hab).isUnit
  have r1 := r 1 (by rw [h]; simp)
  have r2 := r 2 (by rw [h]; simp)
  have r5 := r 5 (by rw [h]; simp)
  rw [h]
  exact ((k 1 5 (by norm_num)).mul_left (k 2 5 (by norm_num))).mul_dvd ((k 1 2 (by norm_num)).mul_dvd r1 r2) r5

example := tri_nicle (diagonal ![1, 2, 5]) (by rw [Matrix.charpoly_diagonal, Fin.prod_univ_three]; simp)

/-! ## Primer 1 -/

/-- Matrika M. -/
def M1 : Matrix (Fin 2) (Fin 2) ℝ := !![4, 1; 2, 3]

/-- Karakteristični polinom matrike 2 × 2 in Cayley-Hamilton.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#p1-formula
besedilo: »Za $2 \times 2$: $p_M(\lambda) = \lambda^2 - (\operatorname{sl} M)\lambda + \det M$; Cayley-Hamilton: $p_M(M) = 0$« -/
theorem p1_formula (M : Matrix (Fin 2) (Fin 2) ℝ) : (∀ l : ℝ, M.charpoly.eval l = l ^ 2 - M.trace * l + M.det) ∧ aeval M M.charpoly = 0 :=
  ⟨fun l => by rw [Matrix.charpoly_fin_two]; simp, Matrix.aeval_self_charpoly M⟩

/-- Primer 1, korak 1.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#p1-1
besedilo: »Sled: $4 + 3 = 7$. Determinanta: $4 \cdot 3 - 1 \cdot 2 = 10$.« -/
theorem p1_1 : M1.trace = 4 + 3 ∧ (4 : ℝ) + 3 = 7 ∧ M1.det = 4 * 3 - 1 * 2 ∧ (4 : ℝ) * 3 - 1 * 2 = 10 := by
  rw [M1, Matrix.trace_fin_two_of, Matrix.det_fin_two_of]; norm_num

/-- Primer 1, korak 2.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#p1-2
besedilo: »Zato $p_M(\lambda) = \lambda^2 - 7\lambda + 10 = (\lambda - 2)(\lambda - 5)$.« -/
theorem p1_2 : M1.charpoly = X ^ 2 - C 7 * X + C 10 ∧ (X ^ 2 - C 7 * X + C 10 : ℝ[X]) = (X - C 2) * (X - C 5) :=
  ⟨by rw [M1, cp2]; norm_num, raz _ _ _ _ (by norm_num) (by norm_num)⟩

/-- Primer 1, korak 3.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#p1-3
besedilo: »$M^2 = \begin{pmatrix} 18 & 7 \\ 14 & 11 \end{pmatrix}$ in $7M - 10I = \begin{pmatrix} 18 & 7 \\ 14 & 11 \end{pmatrix}$, torej $M^2 - 7M + 10I = 0$.« -/
theorem p1_3 : M1 ^ 2 = !![18, 7; 14, 11] ∧ (7 : ℝ) • M1 - (10 : ℝ) • (1 : Matrix (Fin 2) (Fin 2) ℝ) = !![18, 7; 14, 11] ∧
    M1 ^ 2 - (7 : ℝ) • M1 + (10 : ℝ) • (1 : Matrix (Fin 2) (Fin 2) ℝ) = 0 := by
  have h : M1 ^ 2 = !![18, 7; 14, 11] := by rw [sq, M1, mm2]; norm_num
  have h2 := kvadrat M1 _ _ p1_2.1
  exact ⟨h, by rw [← h2, h], by rw [h2]; abel⟩

/-- Primer 1, korak 4.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#p1-4
besedilo: »Preuredimo: $M(7I - M) = 10I$, ker je $M^2 - 7M = -10I$.« -/
theorem p1_4 : M1 * ((7 : ℝ) • (1 : Matrix (Fin 2) (Fin 2) ℝ) - M1) = (10 : ℝ) • 1 ∧
    M1 ^ 2 - (7 : ℝ) • M1 = -((10 : ℝ) • (1 : Matrix (Fin 2) (Fin 2) ℝ)) := by
  have h2 := kvadrat M1 _ _ p1_2.1
  constructor
  · rw [mul_sub, mul_smul_comm, mul_one, ← sq, h2]; abel
  · rw [h2]; abel

/-- Primer 1, korak 5.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#p1-5
besedilo: »Zato $M^{-1} = \dfrac{1}{10}(7I - M) = \dfrac{1}{10}\begin{pmatrix} 3 & -1 \\ -2 & 4 \end{pmatrix}$.« -/
theorem p1_5 : M1⁻¹ = (1 / 10 : ℝ) • ((7 : ℝ) • (1 : Matrix (Fin 2) (Fin 2) ℝ) - M1) ∧
    (1 / 10 : ℝ) • ((7 : ℝ) • (1 : Matrix (Fin 2) (Fin 2) ℝ) - M1) = (1 / 10 : ℝ) • !![3, -1; -2, 4] := by
  refine ⟨Matrix.inv_eq_right_inv (by rw [mul_smul_comm, p1_4.1, smul_smul]; norm_num), ?_⟩
  congr 1; ext i j; fin_cases i <;> fin_cases j <;> simp [M1] <;> norm_num

/-- Primer 1, odgovor.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#p1-6
besedilo: »Odgovor: $p_M = (\lambda - 2)(\lambda - 5)$, izrek velja, $M^{-1} = \frac{1}{10}\begin{pmatrix} 3 & -1 \\ -2 & 4 \end{pmatrix}$.« -/
theorem p1_6 : M1.charpoly = (X - C 2) * (X - C 5) ∧ aeval M1 M1.charpoly = 0 ∧ M1⁻¹ = (1 / 10 : ℝ) • !![3, -1; -2, 4] :=
  ⟨p1_2.1.trans p1_2.2, Matrix.aeval_self_charpoly M1, p1_5.1.trans p1_5.2⟩

/-! ## Primer 2 -/

/-- Matrika B. -/
def B2 : Matrix (Fin 3) (Fin 3) ℝ := !![2, 1, 0; 0, 2, 0; 0, 0, 3]
/-- Matrika C. -/
def C2 : Matrix (Fin 3) (Fin 3) ℝ := !![2, 0, 0; 0, 2, 0; 0, 0, 3]
/-- Pomožno: karakteristični polinom matrik B in C.
pomozno -/
theorem bc_cp : B2.charpoly = (X - C 2) ^ 2 * (X - C 3) ∧ C2.charpoly = (X - C 2) ^ 2 * (X - C 3) := by
  constructor <;> refine Polynomial.funext fun l => ?_
  · rw [B2, cp3]; simp; ring
  · rw [C2, cp3]; simp; ring
/-- Pomožno: lastni vrednosti.
pomozno -/
theorem bc_lv : LV B2 2 ∧ LV B2 3 ∧ LV C2 2 ∧ LV C2 3 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [lv_cp] <;> first | rw [bc_cp.1] | rw [bc_cp.2]
  all_goals simp
/-- Pomožno: produkt pri C.
pomozno -/
theorem c_prod : (C2 - (2 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ)) = !![0, 0, 0; 0, 0, 0; 0, 0, 1] ∧
    (C2 - (3 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ)) = !![-1, 0, 0; 0, -1, 0; 0, 0, 0] ∧
    (C2 - (2 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ)) * (C2 - (3 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ)) = 0 := by
  rw [C2, sc3, sc3, mm3]
  refine ⟨by norm_num, by norm_num, ?_⟩
  ext i j; fin_cases i <;> fin_cases j <;> norm_num
/-- Pomožno: produkt pri B.
pomozno -/
theorem b_prod : B2 - (2 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ) = !![0, 1, 0; 0, 0, 0; 0, 0, 1] ∧
    B2 - (3 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ) = !![-1, 1, 0; 0, -1, 0; 0, 0, 0] ∧
    (B2 - (2 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ)) * (B2 - (3 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ)) = !![0, -1, 0; 0, 0, 0; 0, 0, 0] ∧
    (B2 - (2 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ)) * (B2 - (3 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ)) ≠ 0 ∧
    (B2 - (2 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ)) ^ 2 = !![0, 0, 0; 0, 0, 0; 0, 0, 1] ∧
    (B2 - (2 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ)) ^ 2 * (B2 - (3 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ)) = 0 := by
  have h1 : B2 - (2 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ) = !![0, 1, 0; 0, 0, 0; 0, 0, 1] := by rw [B2, sc3]; norm_num
  have h2 : B2 - (3 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ) = !![-1, 1, 0; 0, -1, 0; 0, 0, 0] := by rw [B2, sc3]; norm_num
  have h3 : !![0, 1, 0; 0, 0, 0; 0, 0, 1] * !![-1, 1, 0; 0, -1, 0; 0, 0, 0] = (!![0, -1, 0; 0, 0, 0; 0, 0, 0] : Matrix (Fin 3) (Fin 3) ℝ) := by
    rw [mm3]; norm_num
  have h4 : (!![0, 1, 0; 0, 0, 0; 0, 0, 1] : Matrix (Fin 3) (Fin 3) ℝ) ^ 2 = !![0, 0, 0; 0, 0, 0; 0, 0, 1] := by rw [sq, mm3]; norm_num
  rw [h1, h2, h3, h4]
  refine ⟨rfl, rfl, rfl, fun h => ?_, rfl, ?_⟩
  · have := congrFun (congrFun h 0) 1; norm_num at this
  · rw [mm3]; ext i j; fin_cases i <;> fin_cases j <;> norm_num
/-- Pomožno: minimalna polinoma.
pomozno -/
theorem bc_min : (minpoly ℝ C2 = (X - C 2) * (X - C 3) ∧ Dia C2) ∧ minpoly ℝ B2 = (X - C 2) ^ 2 * (X - C 3) ∧ ¬ Dia B2 :=
  ⟨min2 (by norm_num) bc_lv.2.2.1 bc_lv.2.2.2 c_prod.2.2, min21 bc_lv.2.1 b_prod.2.2.2.1 b_prod.2.2.2.2.2⟩

/-- Primer 2, formula.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#p2-formula
besedilo: »$m$ deli $p$ in ima iste ničle; diagonalizabilna $\iff$ $m$ ima same enostavne ničle« -/
theorem p2_formula {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : minpoly ℝ A ∣ A.charpoly ∧
    (∀ m : ℝ, (minpoly ℝ A).eval m = 0 ↔ A.charpoly.eval m = 0) ∧ (Dia A ↔ ∃ S : Finset ℝ, minpoly ℝ A = ∏ m ∈ S, (X - C m)) :=
  ⟨Matrix.minpoly_dvd_charpoly A, fun m => (iste_nicle A m).1, dia_min A⟩

/-- Primer 2, korak 1.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#p2-1
besedilo: »Obe sta zgornje trikotni, zato $p_B = p_C = (\lambda - 2)^2(\lambda - 3)$.« -/
theorem p2_1 : B2.charpoly = C2.charpoly ∧ C2.charpoly = (X - C 2) ^ 2 * (X - C 3) := ⟨bc_cp.1.trans bc_cp.2.symm, bc_cp.2⟩

/-- Primer 2, korak 3.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#p2-3
besedilo: »Pri $C$: $(C - 2I)(C - 3I) = \operatorname{diag}(0,0,1)\cdot\operatorname{diag}(-1,-1,0) = 0$. Zato $m_C = (\lambda - 2)(\lambda - 3)$.« -/
theorem p2_3 : (C2 - (2 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ)) * (C2 - (3 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ)) =
      !![0, 0, 0; 0, 0, 0; 0, 0, 1] * !![-1, 0, 0; 0, -1, 0; 0, 0, 0] ∧
    (!![0, 0, 0; 0, 0, 0; 0, 0, 1] * !![-1, 0, 0; 0, -1, 0; 0, 0, 0] : Matrix (Fin 3) (Fin 3) ℝ) = 0 ∧
    minpoly ℝ C2 = (X - C 2) * (X - C 3) := by
  have h := c_prod.2.2
  rw [c_prod.1, c_prod.2.1] at *
  exact ⟨rfl, h, bc_min.1.1⟩

/-- Primer 2, korak 4.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#p2-4
besedilo: »Pri $B$: prva vrstica $B - 2I$ je $(0, 1, 0)$, zato je prva vrstica produkta kar druga vrstica $B - 3I$, to je $(0, -1, 0)$. Element $(1,2)$ produkta je $-1 \ne 0$.« -/
theorem p2_4 : (B2 - (2 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ)) 0 = ![0, 1, 0] ∧
    ((B2 - (2 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ)) * (B2 - (3 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ))) 0 = ![0, -1, 0] ∧
    (B2 - (3 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ)) 1 = ![0, -1, 0] ∧
    ((B2 - (2 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ)) * (B2 - (3 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ))) 0 1 = -1 ∧ (-1 : ℝ) ≠ 0 := by
  rw [b_prod.2.2.1, b_prod.1, b_prod.2.1]
  exact ⟨rfl, rfl, rfl, rfl, by norm_num⟩

/-- Primer 2, korak 5.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#p2-5
besedilo: »Nižji kandidat odpade, zato $m_B = (\lambda - 2)^2(\lambda - 3)$.« -/
theorem p2_5 : minpoly ℝ B2 ≠ (X - C 2) * (X - C 3) ∧ minpoly ℝ B2 = (X - C 2) ^ 2 * (X - C 3) := by
  refine ⟨fun h => b_prod.2.2.2.1 ?_, bc_min.2.1⟩
  have := minpoly.aeval ℝ B2
  rwa [h, map_mul, fak, fak] at this

/-- Primer 2, odgovor.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#p2-6
besedilo: »$C$ je diagonalizabilna (že je diagonalna), $B$ ni, ker ima $m_B$ dvojno ničlo« -/
theorem p2_6 : Dia C2 ∧ ¬ Dia B2 ∧ (minpoly ℝ B2).rootMultiplicity 2 = 2 := by
  refine ⟨bc_min.1.2, bc_min.2.2, ?_⟩
  rw [bc_min.2.1, rootMultiplicity_mul (mul_ne_zero (pow_ne_zero 2 (X_sub_C_ne_zero 2)) (X_sub_C_ne_zero 3)), rootMultiplicity_X_sub_C_pow,
    rootMultiplicity_eq_zero (by simp [IsRoot]; norm_num)]

/-! ## Primer 3 -/

/-- Pomožno: A³ v modelu.
pomozno -/
theorem az_kub : Az ^ 3 = Az * Az ^ 2 ∧ Az ^ 3 = (1.1 : ℝ) • Az ^ 2 - (0.28 : ℝ) • Az ∧
    Az ^ 3 = (0.93 : ℝ) • Az - (0.308 : ℝ) • (1 : Matrix (Fin 2) (Fin 2) ℝ) := by
  have h1 : Az ^ 3 = Az * Az ^ 2 := by rw [pow_succ']
  have h2 : Az ^ 3 = (1.1 : ℝ) • Az ^ 2 - (0.28 : ℝ) • Az := by
    rw [h1]; nth_rw 1 [az_kv]; rw [mul_sub, mul_smul_comm, mul_smul_comm, mul_one, ← sq]
  refine ⟨h1, h2, ?_⟩
  rw [h2, az_kv]; module

/-- Primer 3, formula.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#p3-formula
besedilo: »Cayley-Hamilton: $A^2 = 1{,}1A - 0{,}28I$, zato $A^3 = A \cdot A^2$« -/
theorem p3_formula : Az ^ 2 = (1.1 : ℝ) • Az - (0.28 : ℝ) • (1 : Matrix (Fin 2) (Fin 2) ℝ) ∧ Az ^ 3 = Az * Az ^ 2 := ⟨az_kv, az_kub.1⟩

/-- Primer 3, korak 1.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#p3-1
besedilo: »$A^3 = 1{,}1A^2 - 0{,}28A$; vstavimo $A^2$: $A^3 = 1{,}1(1{,}1A - 0{,}28I) - 0{,}28A$.« -/
theorem p3_1 : Az ^ 3 = (1.1 : ℝ) • Az ^ 2 - (0.28 : ℝ) • Az ∧
    Az ^ 3 = (1.1 : ℝ) • ((1.1 : ℝ) • Az - (0.28 : ℝ) • (1 : Matrix (Fin 2) (Fin 2) ℝ)) - (0.28 : ℝ) • Az :=
  ⟨az_kub.2.1, by rw [← az_kv]; exact az_kub.2.1⟩

/-- Primer 3, korak 2.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#p3-2
besedilo: »Uredimo: $1{,}21 - 0{,}28 = 0{,}93$ in $1{,}1 \cdot 0{,}28 = 0{,}308$, torej $A^3 = 0{,}93A - 0{,}308I$.« -/
theorem p3_2 : (1.21 : ℝ) - 0.28 = 0.93 ∧ (1.1 : ℝ) * 0.28 = 0.308 ∧
    Az ^ 3 = (0.93 : ℝ) • Az - (0.308 : ℝ) • (1 : Matrix (Fin 2) (Fin 2) ℝ) := ⟨by norm_num, by norm_num, az_kub.2.2⟩

/-- Primer 3, korak 3.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#p3-3
besedilo: »$Ax_0 = (50, 20)$, ker je to $100$-kratnik prvega stolpca $A$.« -/
theorem p3_3 : Az *ᵥ ![100, 0] = ![50, 20] ∧ Az *ᵥ ![100, 0] = (100 : ℝ) • ![Az 0 0, Az 1 0] := by
  constructor
  · rw [Az, mv2]; norm_num
  · rw [Az, mv2]; norm_num

/-- Primer 3, korak 4.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#p3-4
besedilo: »$x_3 = 0{,}93 \cdot (50, 20) - 0{,}308 \cdot (100, 0) = (46{,}5 - 30{,}8;\ 18{,}6)$.« -/
theorem p3_4 : (Az ^ 3) *ᵥ ![100, 0] = (0.93 : ℝ) • ![50, 20] - (0.308 : ℝ) • ![100, 0] ∧
    (0.93 : ℝ) • ![(50 : ℝ), 20] - (0.308 : ℝ) • ![100, 0] = ![46.5 - 30.8, 18.6] := by
  constructor
  · rw [az_kub.2.2, Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, p3_3.1]
  · ext i; fin_cases i <;> norm_num

/-- Primer 3, korak 5: rezultat x₃ = (15,7; 18,6).
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#p3-5
besedilo: »$46{,}5 - 30{,}8 = 15{,}7$.« -/
theorem p3_5 : (46.5 : ℝ) - 30.8 = 15.7 ∧ (Az ^ 3) *ᵥ ![100, 0] = ![15.7, 18.6] := by
  have h : (46.5 : ℝ) - 30.8 = 15.7 := by norm_num
  exact ⟨h, by rw [p3_4.1, p3_4.2, h]⟩

/-! ## Primer 4 -/

/-- Matrika D. -/
def D4 : Matrix (Fin 2) (Fin 2) ℝ := !![1, 1; -1, 3]
/-- Pomožno: matrika D − 2I in minimalni polinom.
pomozno -/
theorem d_min : D4 - (2 : ℝ) • (1 : Matrix (Fin 2) (Fin 2) ℝ) = !![-1, 1; -1, 1] ∧ D4 - (2 : ℝ) • (1 : Matrix (Fin 2) (Fin 2) ℝ) ≠ 0 ∧
    minpoly ℝ D4 = (X - C 2) ^ 2 ∧ ¬ Dia D4 := by
  have h1 : D4 - (2 : ℝ) • (1 : Matrix (Fin 2) (Fin 2) ℝ) = !![-1, 1; -1, 1] := by rw [D4, sc2]; norm_num
  have h2 : D4 - (2 : ℝ) • (1 : Matrix (Fin 2) (Fin 2) ℝ) ≠ 0 := by
    rw [h1]; intro h; have := congrFun (congrFun h 0) 1; norm_num at this
  refine ⟨h1, h2, mink h2 ?_⟩
  rw [h1, sq, mm2]; ext i j; fin_cases i <;> fin_cases j <;> norm_num

/-- Primer 4, formula.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#p4-formula
besedilo: »$p_D(\lambda) = \lambda^2 - (\operatorname{sl} D)\lambda + \det D$« -/
theorem p4_formula (D : Matrix (Fin 2) (Fin 2) ℝ) (l : ℝ) : D.charpoly.eval l = l ^ 2 - D.trace * l + D.det := (p1_formula D).1 l

/-- Primer 4, korak 1.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#p4-1
besedilo: »$\operatorname{sl} D = 4$, $\det D = 3 + 1 = 4$, zato $p_D = \lambda^2 - 4\lambda + 4 = (\lambda - 2)^2$.« -/
theorem p4_1 : D4.trace = 4 ∧ D4.det = 3 + 1 ∧ (3 : ℝ) + 1 = 4 ∧ D4.charpoly = X ^ 2 - C 4 * X + C 4 ∧
    (X ^ 2 - C 4 * X + C 4 : ℝ[X]) = (X - C 2) ^ 2 := by
  refine ⟨by rw [D4, Matrix.trace_fin_two_of]; norm_num, by rw [D4, Matrix.det_fin_two_of]; norm_num, by norm_num, by rw [D4, cp2]; norm_num, ?_⟩
  rw [sq (X - C 2)]; exact raz _ _ _ _ (by norm_num) (by norm_num)

/-- Primer 4, rešitev.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#p4-3
besedilo: »$D - 2I = \begin{pmatrix} -1 & 1 \\ -1 & 1 \end{pmatrix} \ne 0$, zato $m_D = (\lambda - 2)^2$. Ničla je dvojna, $D$ ni diagonalizabilna. (Edina diagonalizabilna matrika z edino lastno vrednostjo $2$ je $2I$.)« -/
theorem p4_3 : D4 - (2 : ℝ) • (1 : Matrix (Fin 2) (Fin 2) ℝ) = !![-1, 1; -1, 1] ∧ D4 - (2 : ℝ) • (1 : Matrix (Fin 2) (Fin 2) ℝ) ≠ 0 ∧
    minpoly ℝ D4 = (X - C 2) ^ 2 ∧ ¬ Dia D4 ∧
    ∀ A : Matrix (Fin 2) (Fin 2) ℝ, Dia A → (∀ l, LV A l → l = 2) → A = (2 : ℝ) • 1 := by
  refine ⟨d_min.1, d_min.2.1, d_min.2.2.1, d_min.2.2.2, ?_⟩
  rintro A ⟨P, d, hP, rfl⟩ h
  have hd : d = fun _ => 2 := funext fun i => h _ (dia_lv hP d i)
  rw [hd, ← Matrix.smul_one_eq_diagonal, mul_smul_comm, mul_one, smul_mul_assoc, (obr hP).1]

example := p4_3.2.2.2.2 ((2 : ℝ) • 1) ⟨1, fun _ => 2, by simp, by simp [Matrix.smul_one_eq_diagonal]⟩ (fun l hl => by
  obtain ⟨v, hv, h⟩ := hl
  rw [Matrix.smul_mulVec, Matrix.one_mulVec] at h
  exact (smul_left_injective ℝ hv h).symm)

/-! ## Pogoste napake in povzetek -/

/-- Isti karakteristični polinom ne pomeni istega obnašanja.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#napaka-isti
besedilo: »$B$ in $C$ delita $p$, a je le $C$ diagonalizabilna.« -/
theorem napaka_isti : B2.charpoly = C2.charpoly ∧ Dia C2 ∧ ¬ Dia B2 := ⟨p2_1.1, bc_min.1.2, bc_min.2.2⟩

/-- Identiteta ima n-kratno ničlo in je diagonalna.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#napaka-identiteta
besedilo: »Identiteta ima $p = (\lambda - 1)^n$ in je diagonalna« -/
theorem napaka_identiteta (n : ℕ) : (1 : Matrix (Fin n) (Fin n) ℝ).charpoly = (X - C 1) ^ n ∧
    (1 : Matrix (Fin n) (Fin n) ℝ) = diagonal (fun _ => 1) ∧ Dia (1 : Matrix (Fin n) (Fin n) ℝ) := by
  refine ⟨?_, Matrix.diagonal_one.symm, 1, fun _ => 1, by simp, by simp⟩
  rw [← Matrix.diagonal_one, Matrix.charpoly_diagonal]; simp

/-- Minimalni polinom ima vse ničle karakterističnega.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#napaka-brez-nicle
besedilo: »Vendar ima $m_A$ vedno vse ničle $p_A$; $(B - 2I)^2 \ne 0$, saj je element $(3,3)$ enak $1$.« -/
theorem napaka_brez_nicle : (∀ (n : ℕ) (A : Matrix (Fin n) (Fin n) ℝ) (m : ℝ), A.charpoly.eval m = 0 → (minpoly ℝ A).eval m = 0) ∧
    (B2 - (2 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ)) ^ 2 ≠ 0 ∧ ((B2 - (2 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ)) ^ 2) 2 2 = 1 := by
  have h : ((B2 - (2 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ)) ^ 2) 2 2 = 1 := by rw [b_prod.2.2.2.2.1]; rfl
  refine ⟨fun n A m hm => (iste_nicle A m).1.2 hm, fun h0 => ?_, h⟩
  rw [h0] at h; exact zero_ne_one h

example := napaka_brez_nicle.1 3 B2 3 (by rw [bc_cp.1]; simp)

/-- Predznaka pri matriki 2 × 2; z zamenjanim predznakom sledi (≠ 0) nobena neničelna lastna vrednost ni več ničla.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#napaka-predznak
besedilo: »Prosti člen je $+\det A$, linearni člen je $-\operatorname{sl} A$. Kdor zamenja predznak, dobi napačne lastne vrednosti.« -/
theorem napaka_predznak (A : Matrix (Fin 2) (Fin 2) ℝ) : A.charpoly.coeff 0 = A.det ∧ A.charpoly.coeff 1 = -A.trace ∧
    (A.trace ≠ 0 → ∀ l, l ≠ 0 → LV A l → l ^ 2 + A.trace * l + A.det ≠ 0) := by
  refine ⟨by rw [Matrix.charpoly_fin_two]; simp [coeff_C], by rw [Matrix.charpoly_fin_two]; simp [coeff_C], fun hs l hl h h' => ?_⟩
  have := (lv_cp A l).1 h
  rw [(p1_formula A).1 l] at this
  have : A.trace * l = 0 := by linarith
  rcases mul_eq_zero.1 this with h | h
  · exact hs h
  · exact hl h

example := (napaka_predznak Az).2.2 (by simp [Az, Matrix.trace_fin_two]; norm_num) 0.7 (by norm_num)
  ⟨![1, 2], fun h => by have := congrFun h 0; norm_num at this, model_diagonalizabilen.2.1⟩

/-- Povzetek: karakteristični polinom.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#povzetek-1
besedilo: »$p_A(\lambda) = \det(\lambda I - A)$ je moničen, stopnje $n$; ničle so lastne vrednosti. Za $2 \times 2$: $\lambda^2 - (\operatorname{sl} A)\lambda + \det A$.« -/
theorem povzetek_1 {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (M : Matrix (Fin 2) (Fin 2) ℝ) (l : ℝ) :
    A.charpoly.eval l = (l • (1 : Matrix (Fin n) (Fin n) ℝ) - A).det ∧ A.charpoly.Monic ∧ A.charpoly.natDegree = n ∧
    (A.charpoly.eval l = 0 ↔ LV A l) ∧ M.charpoly.eval l = l ^ 2 - M.trace * l + M.det :=
  ⟨cp_eval A l, (monicen A).1, (monicen A).2.1, (monicen A).2.2 l, (p1_formula M).1 l⟩

/-- Povzetek: potence in inverz s Cayley-Hamiltonovim izrekom.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#povzetek-2
besedilo: »Cayley-Hamilton: $p_A(A) = 0$. Z njim znižaš potence ($A^k$ kot kombinacija $I, A, \ldots, A^{n-1}$) in izraziš $A^{-1}$, če $\det A \ne 0$.« -/
theorem povzetek_2 {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : aeval A A.charpoly = 0 ∧
    (∀ k : ℕ, ∃ r : ℝ[X], r.degree < n ∧ A ^ k = aeval A r) ∧ (A.det ≠ 0 → ∃ r : ℝ[X], A⁻¹ = aeval A r) := by
  have hc := Matrix.aeval_self_charpoly A
  refine ⟨hc, fun k => ⟨X ^ k %ₘ A.charpoly, ?_, ?_⟩, fun hd => ?_⟩
  · have := degree_modByMonic_lt (X ^ k) (Matrix.charpoly_monic A)
    rwa [Matrix.charpoly_degree_eq_dim, Fintype.card_fin] at this
  · have := congrArg (aeval A) (modByMonic_add_div (X ^ k) A.charpoly)
    rw [map_add, map_mul, hc, zero_mul, add_zero, map_pow, aeval_X] at this
    exact this.symm
  · have h0 : A.charpoly.coeff 0 ≠ 0 := fun h => hd (by rw [Matrix.det_eq_sign_charpoly_coeff, h, mul_zero])
    refine ⟨C (-(A.charpoly.coeff 0)⁻¹) * A.charpoly.divX, Matrix.inv_eq_right_inv ?_⟩
    have h1 := congrArg (aeval A) (X_mul_divX_add A.charpoly)
    rw [map_add, map_mul, aeval_X, hc, aeval_C, Algebra.algebraMap_eq_smul_one] at h1
    rw [map_mul, aeval_C, ← Algebra.smul_def, mul_smul_comm, eq_neg_of_add_eq_zero_left h1, smul_neg, smul_smul, neg_mul, inv_mul_cancel₀ h0,
      neg_smul, neg_neg, one_smul]

example := (povzetek_2 (1 : Matrix (Fin 2) (Fin 2) ℝ)).2.2 (by simp)

/-- Povzetek: minimalni polinom.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#povzetek-3
besedilo: »Minimalni polinom $m_A$: moničen, najmanjše stopnje, $m_A(A) = 0$. Deli $p_A$ in ima iste ničle.« -/
theorem povzetek_3 {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : (minpoly ℝ A).Monic ∧
    (∀ q : ℝ[X], q.Monic → aeval A q = 0 → (minpoly ℝ A).degree ≤ q.degree) ∧ aeval A (minpoly ℝ A) = 0 ∧ minpoly ℝ A ∣ A.charpoly ∧
    ∀ m : ℝ, (minpoly ℝ A).eval m = 0 ↔ A.charpoly.eval m = 0 :=
  ⟨(minimalni A).1, (minimalni A).2.2, (minimalni A).2.1, (deli A).2, fun m => (iste_nicle A m).1⟩

example := (povzetek_3 (1 : Matrix (Fin 2) (Fin 2) ℝ)).2.1 (X - C 1) (monic_X_sub_C 1) (by simp)

/-- Povzetek: kriterij.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#povzetek-4
besedilo: »$A$ je diagonalizabilna natanko tedaj, ko ima $m_A$ same enostavne ničle (in razpade na linearne faktorje).« -/
theorem povzetek_4 {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : Dia A ↔ ∃ S : Finset ℝ, minpoly ℝ A = ∏ m ∈ S, (X - C m) := dia_min A

/-- Povzetek: isti karakteristični polinom.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#povzetek-5
besedilo: »Isti $p_A$ ne zagotavlja iste diagonalizabilnosti.« -/
theorem povzetek_5 : ∃ A B : Matrix (Fin 3) (Fin 3) ℝ, A.charpoly = B.charpoly ∧ ¬ Dia A ∧ Dia B := ⟨B2, C2, p2_1.1, bc_min.2.2, bc_min.1.2⟩

/-! ## Izpitna naloga 1 -/

/-- Matrika iz naloge 1. -/
def A1 : Matrix (Fin 3) (Fin 3) ℝ := !![2, 1, -1; 1, 2, -1; 1, 1, 0]
/-- Pomožno: karakteristični polinom v vsaki točki.
pomozno -/
theorem a1_ev (l : ℝ) : A1.charpoly.eval l = l ^ 3 - 4 * l ^ 2 + 5 * l - 2 := by rw [A1, cp3]; ring
/-- Pomožno: karakteristični polinom in razcep.
pomozno -/
theorem a1_cp : A1.charpoly = X ^ 3 - C 4 * X ^ 2 + C 5 * X - C 2 ∧ A1.charpoly = (X - C 1) ^ 2 * (X - C 2) := by
  have h1 : A1.charpoly = X ^ 3 - C 4 * X ^ 2 + C 5 * X - C 2 := Polynomial.funext fun l => by rw [a1_ev]; simp
  exact ⟨h1, Polynomial.funext fun l => by rw [a1_ev]; simp; ring⟩
/-- Pomožno: produkt (A − I)(A − 2I).
pomozno -/
theorem a1_prod : A1 - (1 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ) = !![1, 1, -1; 1, 1, -1; 1, 1, -1] ∧
    A1 - (2 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ) = !![0, 1, -1; 1, 0, -1; 1, 1, -2] ∧
    (A1 - (1 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ)) * (A1 - (2 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ)) = 0 := by
  have h1 : A1 - (1 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ) = !![1, 1, -1; 1, 1, -1; 1, 1, -1] := by rw [A1, sc3]; norm_num
  have h2 : A1 - (2 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ) = !![0, 1, -1; 1, 0, -1; 1, 1, -2] := by rw [A1, sc3]; norm_num
  refine ⟨h1, h2, ?_⟩
  rw [h1, h2, mm3]; ext i j; fin_cases i <;> fin_cases j <;> norm_num
/-- Pomožno: minimalni polinom.
pomozno -/
theorem a1_min : minpoly ℝ A1 = (X - C 1) * (X - C 2) ∧ Dia A1 := by
  refine min2 (by norm_num) ?_ ?_ a1_prod.2.2 <;> rw [lv_cp, a1_ev] <;> norm_num
/-- Pomožno: potence.
pomozno -/
theorem a1_pot : A1 ^ 2 = (3 : ℝ) • A1 - (2 : ℝ) • 1 ∧ A1 ^ 3 = (3 : ℝ) • A1 ^ 2 - (2 : ℝ) • A1 ∧ A1 ^ 3 = (7 : ℝ) • A1 - (6 : ℝ) • 1 ∧
    A1 ^ 4 = (7 : ℝ) • A1 ^ 2 - (6 : ℝ) • A1 ∧ A1 ^ 4 = (15 : ℝ) • A1 - (14 : ℝ) • 1 ∧
    A1 ^ 5 = (15 : ℝ) • A1 ^ 2 - (14 : ℝ) • A1 ∧ A1 ^ 5 = (31 : ℝ) • A1 - (30 : ℝ) • 1 := by
  have k2 : A1 ^ 2 = (3 : ℝ) • A1 - (2 : ℝ) • 1 := by
    have h := a1_prod.2.2
    rw [sub_mul, mul_sub, mul_smul_comm, mul_one, ← sq, one_smul, one_mul] at h
    have h' : A1 ^ 2 - ((3 : ℝ) • A1 - (2 : ℝ) • 1) = A1 ^ 2 - (2 : ℝ) • A1 - (A1 - (2 : ℝ) • 1) := by module
    rw [← sub_eq_zero, h', h]
  have st : ∀ (k : ℕ) (a b : ℝ), A1 ^ k = a • A1 - b • 1 → A1 ^ (k + 1) = a • A1 ^ 2 - b • A1 := fun k a b h => by
    rw [pow_succ, h, sub_mul, smul_mul_assoc, smul_mul_assoc, one_mul, ← sq]
  have k3 := st 2 3 2 k2
  have k3' : A1 ^ 3 = (7 : ℝ) • A1 - (6 : ℝ) • 1 := by rw [k3, k2]; module
  have k4 := st 3 7 6 k3'
  have k4' : A1 ^ 4 = (15 : ℝ) • A1 - (14 : ℝ) • 1 := by rw [k4, k2]; module
  have k5 := st 4 15 14 k4'
  exact ⟨k2, k3, k3', k4, k4', k5, by rw [k5, k2]; module⟩

/-- Naloga 1, korak 1.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#n1-1
besedilo: »Razvoj $\det(\lambda I - A)$ da $p_A(\lambda) = \lambda^3 - 4\lambda^2 + 5\lambda - 2$. Preverba: koeficient pri $\lambda^2$ je $-\operatorname{sl} A = -(2 + 2 + 0) = -4$, prosti člen je $-\det A = -2$.« -/
theorem n1_1 : A1.charpoly = X ^ 3 - C 4 * X ^ 2 + C 5 * X - C 2 ∧ -A1.trace = -(2 + 2 + 0) ∧ -((2 : ℝ) + 2 + 0) = -4 ∧ -A1.det = -2 := by
  refine ⟨a1_cp.1, ?_, by norm_num, ?_⟩
  · simp [A1, Matrix.trace, Fin.sum_univ_succ]
  · simp [A1, Matrix.det_fin_three]; norm_num

/-- Naloga 1, korak 2.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#n1-2
besedilo: »Ničla $\lambda = 1$: $1 - 4 + 5 - 2 = 0$. Deljenje z $\lambda - 1$ da $\lambda^2 - 3\lambda + 2 = (\lambda - 1)(\lambda - 2)$, zato $p_A = (\lambda - 1)^2(\lambda - 2)$.« -/
theorem n1_2 (l : ℝ) : (1 : ℝ) - 4 + 5 - 2 = 0 ∧ l ^ 3 - 4 * l ^ 2 + 5 * l - 2 = (l - 1) * (l ^ 2 - 3 * l + 2) ∧
    l ^ 2 - 3 * l + 2 = (l - 1) * (l - 2) ∧ A1.charpoly = (X - C 1) ^ 2 * (X - C 2) := ⟨by norm_num, by ring, by ring, a1_cp.2⟩

/-- Naloga 1, korak 4.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#n1-4
besedilo: »$A - I = \begin{pmatrix} 1 & 1 & -1 \\ 1 & 1 & -1 \\ 1 & 1 & -1 \end{pmatrix}$ in $A - 2I = \begin{pmatrix} 0 & 1 & -1 \\ 1 & 0 & -1 \\ 1 & 1 & -2 \end{pmatrix}$. Vsaka vrstica produkta je vsota prve in druge vrstice $A - 2I$, zmanjšana za tretjo: $(0 + 1 - 1,\ 1 + 0 - 1,\ -1 - 1 + 2) = (0, 0, 0)$.« -/
theorem n1_4 : A1 - (1 : Matrix (Fin 3) (Fin 3) ℝ) = !![1, 1, -1; 1, 1, -1; 1, 1, -1] ∧
    A1 - (2 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ) = !![0, 1, -1; 1, 0, -1; 1, 1, -2] ∧
    (∀ i, (!![1, 1, -1; 1, 1, -1; 1, 1, -1] * !![0, 1, -1; 1, 0, -1; 1, 1, -2] : Matrix (Fin 3) (Fin 3) ℝ) i =
      ![0 + 1 - 1, 1 + 0 - 1, -1 - 1 + 2]) ∧ ![(0 : ℝ) + 1 - 1, 1 + 0 - 1, -1 - 1 + 2] = ![0, 0, 0] := by
  refine ⟨by rw [← a1_prod.1, one_smul], a1_prod.2.1, fun i => ?_, by norm_num⟩
  rw [mm3]; ext j; fin_cases i <;> fin_cases j <;> norm_num

/-- Naloga 1, korak 5.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#n1-5
besedilo: »Torej $(A - I)(A - 2I) = 0$ in $m_A = (\lambda - 1)(\lambda - 2)$. Ničli sta enostavni, zato je $A$ diagonalizabilna, čeprav ima $p_A$ dvojno ničlo.« -/
theorem n1_5 : (A1 - (1 : Matrix (Fin 3) (Fin 3) ℝ)) * (A1 - (2 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ)) = 0 ∧
    minpoly ℝ A1 = (X - C 1) * (X - C 2) ∧ Dia A1 ∧ A1.charpoly = (X - C 1) ^ 2 * (X - C 2) := by
  have := a1_prod.2.2
  rw [one_smul] at this
  exact ⟨this, a1_min.1, a1_min.2, a1_cp.2⟩

/-- Naloga 1, korak 6.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#n1-6
besedilo: »Iz $m_A(A) = 0$ sledi $A^2 = 3A - 2I$. Preuredimo: $A(3I - A) = 2I$, zato $A^{-1} = \dfrac{1}{2}(3I - A) = \dfrac{1}{2}\begin{pmatrix} 1 & -1 & 1 \\ -1 & 1 & 1 \\ -1 & -1 & 3 \end{pmatrix}$.« -/
theorem n1_6 : A1 ^ 2 = (3 : ℝ) • A1 - (2 : ℝ) • 1 ∧ A1 * ((3 : ℝ) • 1 - A1) = (2 : ℝ) • 1 ∧ A1⁻¹ = (1 / 2 : ℝ) • ((3 : ℝ) • 1 - A1) ∧
    (1 / 2 : ℝ) • ((3 : ℝ) • 1 - A1) = (1 / 2 : ℝ) • !![1, -1, 1; -1, 1, 1; -1, -1, 3] := by
  have h : A1 * ((3 : ℝ) • 1 - A1) = (2 : ℝ) • 1 := by rw [mul_sub, mul_smul_comm, mul_one, ← sq, a1_pot.1]; module
  refine ⟨a1_pot.1, h, Matrix.inv_eq_right_inv (by rw [mul_smul_comm, h, smul_smul]; norm_num), ?_⟩
  congr 1; ext i j; fin_cases i <;> fin_cases j <;> simp [A1] <;> norm_num

/-- Naloga 1, korak 7.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#n1-7
besedilo: »Znižujemo potence: $A^3 = 3A^2 - 2A = 3(3A - 2I) - 2A = 7A - 6I$.« -/
theorem n1_7 : A1 ^ 3 = (3 : ℝ) • A1 ^ 2 - (2 : ℝ) • A1 ∧ A1 ^ 3 = (3 : ℝ) • ((3 : ℝ) • A1 - (2 : ℝ) • 1) - (2 : ℝ) • A1 ∧
    A1 ^ 3 = (7 : ℝ) • A1 - (6 : ℝ) • 1 := ⟨a1_pot.2.1, by rw [← a1_pot.1]; exact a1_pot.2.1, a1_pot.2.2.1⟩

/-- Naloga 1, korak 8.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#n1-8
besedilo: »$A^4 = 7A^2 - 6A = 7(3A - 2I) - 6A = 15A - 14I$.« -/
theorem n1_8 : A1 ^ 4 = (7 : ℝ) • A1 ^ 2 - (6 : ℝ) • A1 ∧ A1 ^ 4 = (7 : ℝ) • ((3 : ℝ) • A1 - (2 : ℝ) • 1) - (6 : ℝ) • A1 ∧
    A1 ^ 4 = (15 : ℝ) • A1 - (14 : ℝ) • 1 := ⟨a1_pot.2.2.2.1, by rw [← a1_pot.1]; exact a1_pot.2.2.2.1, a1_pot.2.2.2.2.1⟩

/-- Naloga 1, korak 9.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#n1-9
besedilo: »$A^5 = 15A^2 - 14A = 15(3A - 2I) - 14A = 31A - 30I$.« -/
theorem n1_9 : A1 ^ 5 = (15 : ℝ) • A1 ^ 2 - (14 : ℝ) • A1 ∧ A1 ^ 5 = (15 : ℝ) • ((3 : ℝ) • A1 - (2 : ℝ) • 1) - (14 : ℝ) • A1 ∧
    A1 ^ 5 = (31 : ℝ) • A1 - (30 : ℝ) • 1 := ⟨a1_pot.2.2.2.2.2.1, by rw [← a1_pot.1]; exact a1_pot.2.2.2.2.2.1, a1_pot.2.2.2.2.2.2⟩

/-- Naloga 1, odgovor.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#n1-10
besedilo: »Odgovor: $p_A = (\lambda - 1)^2(\lambda - 2)$, $m_A = (\lambda - 1)(\lambda - 2)$, $A$ je diagonalizabilna, $A^{-1} = \frac{1}{2}(3I - A)$ in $A^5 = 31A - 30I = \begin{pmatrix} 32 & 31 & -31 \\ 31 & 32 & -31 \\ 31 & 31 & -30 \end{pmatrix}$.« -/
theorem n1_10 : A1.charpoly = (X - C 1) ^ 2 * (X - C 2) ∧ minpoly ℝ A1 = (X - C 1) * (X - C 2) ∧ Dia A1 ∧
    A1⁻¹ = (1 / 2 : ℝ) • ((3 : ℝ) • 1 - A1) ∧ A1 ^ 5 = (31 : ℝ) • A1 - (30 : ℝ) • 1 ∧ A1 ^ 5 = !![32, 31, -31; 31, 32, -31; 31, 31, -30] := by
  refine ⟨a1_cp.2, a1_min.1, a1_min.2, n1_6.2.2.1, n1_9.2.2, ?_⟩
  rw [n1_9.2.2]; ext i j; fin_cases i <;> fin_cases j <;> simp [A1] <;> norm_num

/-! ## Izpitna naloga 2 -/

/-- Naloga 2, definicija in obstoj.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#n2-1
besedilo: »Definicija: $m_A$ je moničen polinom najmanjše stopnje, za katerega je $m_A(A) = 0$. Obstaja, ker je po Cayley-Hamiltonovem izreku $p_A(A) = 0$.« -/
theorem n2_1 {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : ((minpoly ℝ A).Monic ∧ aeval A (minpoly ℝ A) = 0 ∧
    ∀ q : ℝ[X], q.Monic → aeval A q = 0 → (minpoly ℝ A).degree ≤ q.degree) ∧ A.charpoly.Monic ∧ aeval A A.charpoly = 0 :=
  ⟨minimalni A, Matrix.charpoly_monic A, Matrix.aeval_self_charpoly A⟩

example := (n2_1 (1 : Matrix (Fin 2) (Fin 2) ℝ)).1.2.2 (X - C 1) (monic_X_sub_C 1) (by simp)

/-- Naloga 2, deljenje z ostankom.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#n2-2
besedilo: »Delimo z ostankom: $q = s\,m_A + r$, kjer je $r = 0$ ali $\deg r < \deg m_A$.« -/
theorem n2_2 {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (q : ℝ[X]) : ∃ s r : ℝ[X], q = s * minpoly ℝ A + r ∧ (r = 0 ∨ r.degree < (minpoly ℝ A).degree) :=
  have hm := minpoly.monic (Matrix.isIntegral A)
  ⟨q /ₘ minpoly ℝ A, q %ₘ minpoly ℝ A, by rw [mul_comm, add_comm]; exact (modByMonic_add_div q _).symm, Or.inr (degree_modByMonic_lt q hm)⟩

/-- Naloga 2, ostanek je 0.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#n2-3
besedilo: »Vstavimo $A$: $r(A) = q(A) - s(A)\,m_A(A) = 0$. Če bi bil $r \ne 0$, bi ga delili z vodilnim koeficientom in dobili moničen polinom nižje stopnje od $m_A$, ki uniči $A$. To nasprotuje minimalnosti, zato $r = 0$ in $m_A$ deli $q$.« -/
theorem n2_3 {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (q s r : ℝ[X]) (hq : aeval A q = 0) (h : q = s * minpoly ℝ A + r)
    (hr : r = 0 ∨ r.degree < (minpoly ℝ A).degree) : aeval A r = aeval A q - aeval A s * aeval A (minpoly ℝ A) ∧ aeval A r = 0 ∧
    (r ≠ 0 → (C r.leadingCoeff⁻¹ * r).Monic ∧ aeval A (C r.leadingCoeff⁻¹ * r) = 0) ∧ r = 0 ∧ minpoly ℝ A ∣ q := by
  have h1 : aeval A r = aeval A q - aeval A s * aeval A (minpoly ℝ A) := by rw [h, map_add, map_mul]; abel
  have h2 : aeval A r = 0 := by rw [h1, hq, minpoly.aeval, mul_zero, sub_zero]
  have h3 : r = 0 := hr.elim id fun h4 => by
    by_contra h0
    exact absurd (minpoly.degree_le_of_ne_zero ℝ A h0 h2) (not_le.2 h4)
  refine ⟨h1, h2, fun h0 => absurd h3 h0, h3, minpoly.dvd ℝ A hq⟩

example := n2_3 (1 : Matrix (Fin 2) (Fin 2) ℝ) 0 0 0 (by simp) (by simp) (Or.inl rfl)

/-- Naloga 2, potence na lastnem vektorju.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#n2-4
besedilo: »Ničle: naj bo $Av = \mu v$, $v \ne 0$. Potem $A^k v = \mu^k v$ za vsak $k$, zato $m_A(A)v = m_A(\mu)v$.« -/
theorem n2_4 {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (m : ℝ) (v : Fin n → ℝ) (h : A *ᵥ v = m • v) :
    (∀ k : ℕ, (A ^ k) *ᵥ v = m ^ k • v) ∧ (aeval A (minpoly ℝ A)) *ᵥ v = (minpoly ℝ A).eval m • v :=
  ⟨(pol_v A m v h).1, (pol_v A m v h).2 _⟩

example := n2_4 (1 : Matrix (Fin 1) (Fin 1) ℝ) 1 1 (by simp)

/-- Naloga 2, lastna vrednost je ničla.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#n2-5
besedilo: »Leva stran je $0$, ker je $m_A(A) = 0$. Ker $v \ne 0$, je $m_A(\mu) = 0$.« -/
theorem n2_5 {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (m : ℝ) (v : Fin n → ℝ) (hv : v ≠ 0) (h : A *ᵥ v = m • v) :
    aeval A (minpoly ℝ A) = 0 ∧ (minpoly ℝ A).eval m = 0 := ⟨minpoly.aeval ℝ A, (min_lv A m).2 ⟨v, hv, h⟩⟩

example := n2_5 (1 : Matrix (Fin 1) (Fin 1) ℝ) 1 1 one_ne_zero (by simp)

/-- Naloga 2, uporaba pri A³ = A.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#n2-6
besedilo: »Uporaba: iz $A^3 = A$ sledi $q(A) = 0$ za $q(\lambda) = \lambda^3 - \lambda = \lambda(\lambda - 1)(\lambda + 1)$.« -/
theorem n2_6 {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : A ^ 3 = A) : aeval A (X ^ 3 - X : ℝ[X]) = 0 ∧
    ∀ l : ℝ, (X ^ 3 - X : ℝ[X]).eval l = l ^ 3 - l ∧ l ^ 3 - l = l * (l - 1) * (l + 1) :=
  ⟨by rw [map_sub, map_pow, aeval_X, h, sub_self], fun l => ⟨by simp, by ring⟩⟩

example := n2_6 (1 : Matrix (Fin 2) (Fin 2) ℝ) (by simp)

/-- Naloga 2, odgovor: vsaka matrika z A³ = A je diagonalizabilna, lastne vrednosti so med 0, 1 in −1.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#n2-8
besedilo: »Odgovor: taka matrika ne obstaja. Minimalni polinom $m_A$ razpade na različne linearne faktorje, zato je po kriteriju vsaka matrika z $A^3 = A$ diagonalizabilna; njene lastne vrednosti so med števili $0$, $1$ in $-1$.« -/
theorem n2_8 {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : A ^ 3 = A) : (∃ S : Finset ℝ, minpoly ℝ A = ∏ m ∈ S, (X - C m)) ∧ Dia A ∧
    ∀ l, LV A l → l = 0 ∨ l = 1 ∨ l = -1 := by
  have h0 := (n2_6 A h).1
  have hd : Dia A := by
    refine dia_iz A {0, 1, -1} ?_
    rw [Finset.prod_insert (by norm_num), Finset.prod_pair (by norm_num), ← h0]
    congr 1; rw [C_0, C_1, C_neg, C_1]; ring
  refine ⟨(dia_min A).1 hd, hd, fun l hl => ?_⟩
  have := lv_koren hl h0
  rw [((n2_6 A h).2 l).1, ((n2_6 A h).2 l).2, mul_eq_zero, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg, or_assoc] at this
  exact this

example := n2_8 (1 : Matrix (Fin 2) (Fin 2) ℝ) (by simp)

/-! ## Izpitna naloga 3 -/

/-- Matrika A_b. -/
def Ab (b : ℝ) : Matrix (Fin 3) (Fin 3) ℝ := !![1, 0, 1; 0, 1, 2; 0, 0, b]
/-- Pomožno: karakteristični polinom.
pomozno -/
theorem ab_cp (b : ℝ) : (Ab b).charpoly = (X - C 1) ^ 2 * (X - C b) := by
  refine Polynomial.funext fun l => ?_
  rw [Ab, cp3]; simp; ring
/-- Pomožno: razliki in produkt.
pomozno -/
theorem ab_prod (b : ℝ) : Ab b - (1 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ) = !![0, 0, 1; 0, 0, 2; 0, 0, b - 1] ∧
    Ab b - b • (1 : Matrix (Fin 3) (Fin 3) ℝ) = !![1 - b, 0, 1; 0, 1 - b, 2; 0, 0, 0] ∧
    (Ab b - (1 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ)) * (Ab b - b • (1 : Matrix (Fin 3) (Fin 3) ℝ)) = 0 := by
  have h1 : Ab b - (1 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ) = !![0, 0, 1; 0, 0, 2; 0, 0, b - 1] := by rw [Ab, sc3]; norm_num
  have h2 : Ab b - b • (1 : Matrix (Fin 3) (Fin 3) ℝ) = !![1 - b, 0, 1; 0, 1 - b, 2; 0, 0, 0] := by rw [Ab, sc3]; norm_num
  refine ⟨h1, h2, ?_⟩
  rw [h1, h2, mm3]; ext i j; fin_cases i <;> fin_cases j <;> norm_num
/-- Pomožno: minimalni polinom pri b ≠ 1.
pomozno -/
theorem ab_min (b : ℝ) (hb : b ≠ 1) : minpoly ℝ (Ab b) = (X - C 1) * (X - C b) ∧ Dia (Ab b) := by
  refine min2 hb.symm ?_ ?_ (ab_prod b).2.2 <;> rw [lv_cp, ab_cp] <;> simp
/-- Pomožno: minimalni polinom pri b = 1.
pomozno -/
theorem ab_min1 : Ab 1 - (1 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ) ≠ 0 ∧ minpoly ℝ (Ab 1) = (X - C 1) ^ 2 ∧ ¬ Dia (Ab 1) := by
  have h : Ab 1 - (1 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ) ≠ 0 := by
    rw [(ab_prod 1).1]; intro h; have := congrFun (congrFun h 0) 2; norm_num at this
  exact ⟨h, mink h (by rw [sq]; exact (ab_prod 1).2.2)⟩

/-- Naloga 3, korak 1.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#n3-1
besedilo: »Matrika je zgornje trikotna, zato $p_{A_b} = (\lambda - 1)^2(\lambda - b)$.« -/
theorem n3_1 (b : ℝ) : (Ab b).charpoly = (X - C 1) ^ 2 * (X - C b) := ab_cp b

/-- Naloga 3, korak 3.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#n3-3
besedilo: »$A_b - I = \begin{pmatrix} 0 & 0 & 1 \\ 0 & 0 & 2 \\ 0 & 0 & b - 1 \end{pmatrix}$ ima od nič različen le tretji stolpec, $A_b - bI = \begin{pmatrix} 1 - b & 0 & 1 \\ 0 & 1 - b & 2 \\ 0 & 0 & 0 \end{pmatrix}$ pa ima ničelno tretjo vrstico.« -/
theorem n3_3 (b : ℝ) : Ab b - (1 : Matrix (Fin 3) (Fin 3) ℝ) = !![0, 0, 1; 0, 0, 2; 0, 0, b - 1] ∧
    Ab b - b • (1 : Matrix (Fin 3) (Fin 3) ℝ) = !![1 - b, 0, 1; 0, 1 - b, 2; 0, 0, 0] :=
  ⟨by rw [← (ab_prod b).1, one_smul], (ab_prod b).2.1⟩

/-- Naloga 3, korak 4.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#n3-4
besedilo: »Vsaka vrstica produkta $(A_b - I)(A_b - bI)$ je večkratnik tretje vrstice $A_b - bI$, torej ničelna. Zato $m_{A_b} = (\lambda - 1)(\lambda - b)$ in $A_b$ je diagonalizabilna.« -/
theorem n3_4 (b : ℝ) (hb : b ≠ 1) :
    (∀ i, ((Ab b - (1 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ)) * (Ab b - b • (1 : Matrix (Fin 3) (Fin 3) ℝ))) i =
      ((Ab b - (1 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ)) i 2) • (Ab b - b • (1 : Matrix (Fin 3) (Fin 3) ℝ)) 2) ∧
    (Ab b - b • (1 : Matrix (Fin 3) (Fin 3) ℝ)) 2 = 0 ∧
    (Ab b - (1 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ)) * (Ab b - b • (1 : Matrix (Fin 3) (Fin 3) ℝ)) = 0 ∧
    minpoly ℝ (Ab b) = (X - C 1) * (X - C b) ∧ Dia (Ab b) := by
  have h : (Ab b - b • (1 : Matrix (Fin 3) (Fin 3) ℝ)) 2 = 0 := by
    rw [(ab_prod b).2.1]; ext j; fin_cases j <;> rfl
  refine ⟨fun i => ?_, h, (ab_prod b).2.2, ab_min b hb⟩
  rw [(ab_prod b).2.2, h, smul_zero]; rfl

example := n3_4 2 (by norm_num)

/-- Naloga 3, korak 5.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#n3-5
besedilo: »Primer $b = 1$: $p_{A_1} = (\lambda - 1)^3$,« -/
theorem n3_5 : (Ab 1).charpoly = (X - C 1) ^ 3 := by rw [ab_cp]; ring

/-- Naloga 3, korak 6.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#n3-6
besedilo: »$A_1 - I = \begin{pmatrix} 0 & 0 & 1 \\ 0 & 0 & 2 \\ 0 & 0 & 0 \end{pmatrix} \ne 0$, zato $\lambda - 1$ odpade. Po enakem sklepu kot v koraku 4 je $(A_1 - I)^2 = 0$, ker ima $A_1 - I$ ničelno tretjo vrstico.« -/
theorem n3_6 : Ab 1 - (1 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ) = !![0, 0, 1; 0, 0, 2; 0, 0, 0] ∧
    Ab 1 - (1 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ) ≠ 0 ∧ minpoly ℝ (Ab 1) ≠ X - C 1 ∧
    (Ab 1 - (1 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ)) ^ 2 = 0 := by
  refine ⟨by rw [(ab_prod 1).1]; norm_num, ab_min1.1, fun h => ab_min1.1 ?_, by rw [sq]; exact (ab_prod 1).2.2⟩
  have := minpoly.aeval ℝ (Ab 1)
  rwa [h, fak] at this

/-- Naloga 3, korak 7.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#n3-7
besedilo: »Torej $m_{A_1} = (\lambda - 1)^2$; ničla je dvojna in $A_1$ ni diagonalizabilna.« -/
theorem n3_7 : minpoly ℝ (Ab 1) = (X - C 1) ^ 2 ∧ ¬ Dia (Ab 1) := ab_min1.2

/-- Naloga 3, odgovor.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#n3-8
besedilo: »Odgovor: $A_b$ je diagonalizabilna natanko za $b \ne 1$, takrat je $m_{A_b} = (\lambda - 1)(\lambda - b)$; pri $b = 1$ je $m_{A_1} = (\lambda - 1)^2$. Dvojna ničla $1$ v $p_{A_b}$ torej sama ne odloča.« -/
theorem n3_8 (b : ℝ) : (Dia (Ab b) ↔ b ≠ 1) ∧ (b ≠ 1 → minpoly ℝ (Ab b) = (X - C 1) * (X - C b)) ∧ minpoly ℝ (Ab 1) = (X - C 1) ^ 2 ∧
    ∃ c, (X - C 1) ^ 2 ∣ (Ab c).charpoly ∧ Dia (Ab c) :=
  ⟨⟨fun h hb => ab_min1.2.2 (hb ▸ h), fun h => (ab_min b h).2⟩, fun h => (ab_min b h).1, ab_min1.2.1,
    2, by rw [ab_cp]; exact dvd_mul_right _ _, (ab_min 2 (by norm_num)).2⟩

example := (n3_8 2).2.1 (by norm_num)

/-! ## Bolj natančno -/

/-- Pri diagonalizabilni matriki vsi filtri skupaj uničijo vsak vektor, minimalni polinom je njihov produkt.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#filtri
besedilo: »Ko vsak filter uporabiš enkrat, ne ostane nič. Zato $m_A = (\lambda - \mu_1)\cdots(\lambda - \mu_k)$.« -/
theorem filtri {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : Dia A) : ∃ S : Finset ℝ, (∀ v, (aeval A (∏ m ∈ S, (X - C m))) *ᵥ v = 0) ∧
    minpoly ℝ A = ∏ m ∈ S, (X - C m) := by
  obtain ⟨S, hS⟩ := (dia_min A).1 h
  exact ⟨S, fun v => by rw [← hS, minpoly.aeval, Matrix.zero_mulVec], hS⟩

example := filtri (1 : Matrix (Fin 2) (Fin 2) ℝ) (napaka_identiteta 2).2.2

/-- Prirejenka.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#prirejenka
besedilo: »za katero velja $X \operatorname{adj}(X) = \det(X) I$« -/
theorem prirejenka {n : ℕ} (M : Matrix (Fin n) (Fin n) ℝ) : M * M.adjugate = M.det • 1 := Matrix.mul_adjugate M

/-- Enakost (λI − A) adj(λI − A) = p_A(λ) I.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#prirejenka-polinom
besedilo: »$(\lambda I - A)\operatorname{adj}(\lambda I - A) = p_A(\lambda)I$« -/
theorem prirejenka_polinom {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (l : ℝ) :
    (l • (1 : Matrix (Fin n) (Fin n) ℝ) - A) * (l • (1 : Matrix (Fin n) (Fin n) ℝ) - A).adjugate = A.charpoly.eval l • 1 := by
  rw [Matrix.mul_adjugate, cp_eval]

/-- Minimalni polinom deli vsak anihilator.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#anihilator
besedilo: »Naj bo $q(A) = 0$. Delimo: $q = s\,m_A + r$, $\deg r < \deg m_A$. Tedaj $r(A) = q(A) - s(A)m_A(A) = 0$. Ker je $m_A$ najmanjše stopnje, je $r = 0$.« -/
theorem anihilator {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (q s r : ℝ[X]) (hq : aeval A q = 0) (h : q = s * minpoly ℝ A + r)
    (hr : r.degree < (minpoly ℝ A).degree) : aeval A r = aeval A q - aeval A s * aeval A (minpoly ℝ A) ∧ aeval A r = 0 ∧ r = 0 :=
  have k := n2_3 A q s r hq h (Or.inr hr)
  ⟨k.1, k.2.1, k.2.2.2.1⟩

example := anihilator (1 : Matrix (Fin 2) (Fin 2) ℝ) 0 0 0 (by simp) (by simp) (by
  rw [degree_zero]; exact bot_lt_iff_ne_bot.2 (by rw [ne_eq, degree_eq_bot]; exact minpoly.ne_zero (Matrix.isIntegral _)))

/-- Kriterij diagonalizabilnosti, obratna smer.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#kriterij-obrat
besedilo: »Obratno: če je $A = PDP^{-1}$, polinom $\prod(\lambda - \mu_i)$ po različnih diagonalnih elementih uniči $D$, torej tudi $A$; zato ga $m_A$ deli in ima same enostavne ničle.« -/
theorem kriterij_obrat {n : ℕ} (P : Matrix (Fin n) (Fin n) ℝ) (d : Fin n → ℝ) (hP : P.det ≠ 0) :
    aeval (diagonal d) (∏ m ∈ Finset.univ.image d, (X - C m)) = 0 ∧ aeval (P * diagonal d * P⁻¹) (∏ m ∈ Finset.univ.image d, (X - C m)) = 0 ∧
    minpoly ℝ (P * diagonal d * P⁻¹) ∣ ∏ m ∈ Finset.univ.image d, (X - C m) ∧
    ∃ S : Finset ℝ, minpoly ℝ (P * diagonal d * P⁻¹) = ∏ m ∈ S, (X - C m) := by
  have h : ∀ R : Matrix (Fin n) (Fin n) ℝ, R.det ≠ 0 → aeval (R * diagonal d * R⁻¹) (∏ m ∈ Finset.univ.image d, (X - C m)) = 0 := fun R hR => by
    rw [pol_dia hR]
    have : (fun i => (∏ m ∈ Finset.univ.image d, (X - C m)).eval (d i)) = 0 := by
      ext i
      rw [eval_prod]
      exact Finset.prod_eq_zero (Finset.mem_image_of_mem d (Finset.mem_univ i)) (by simp)
    rw [this, show diagonal (0 : Fin n → ℝ) = 0 from Matrix.diagonal_zero, Matrix.mul_zero, Matrix.zero_mul]
  refine ⟨by simpa using h 1 (by simp), h P hP, minpoly.dvd ℝ _ (h P hP), (dia_min _).1 ⟨P, d, hP, rfl⟩⟩

example := kriterij_obrat (1 : Matrix (Fin 2) (Fin 2) ℝ) 0 (by simp)

/-- Zasuk za 90° nad ℝ ni diagonalizabilen, minimalni polinom je λ² + 1; nad ℂ ga diagonalizira P z lastnima vrednostma i in −i.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#zasuk
besedilo: »rotacija za $90^\circ$ ima $m = \lambda^2 + 1$ in nad $\mathbb{R}$ ni diagonalizabilna, nad $\mathbb{C}$ pa je.« -/
theorem zasuk : minpoly ℝ (!![0, -1; 1, 0] : Matrix (Fin 2) (Fin 2) ℝ) = X ^ 2 + 1 ∧ ¬ Dia !![0, -1; 1, 0] ∧
    ∃ P : Matrix (Fin 2) (Fin 2) ℂ, P.det ≠ 0 ∧ !![0, -1; 1, 0] = P * diagonal ![Complex.I, -Complex.I] * P⁻¹ := by
  have hc : (!![0, -1; 1, 0] : Matrix (Fin 2) (Fin 2) ℝ).charpoly = X ^ 2 + 1 := by rw [cp2]; norm_num
  have hn : ∀ l : ℝ, ¬ LV !![0, -1; 1, 0] l := fun l h => by
    rw [lv_cp, hc] at h; simp at h; nlinarith [sq_nonneg l]
  refine ⟨?_, ?_, ?_⟩
  · have hm : (X ^ 2 + 1 : ℝ[X]).Monic := by rw [← hc]; exact Matrix.charpoly_monic _
    have hdeg : (X ^ 2 + 1 : ℝ[X]).natDegree = 2 := by rw [← hc, Matrix.charpoly_natDegree_eq_dim, Fintype.card_fin]
    have hi : Irreducible (X ^ 2 + 1 : ℝ[X]) := by
      rw [hm.irreducible_iff_roots_eq_zero_of_degree_le_three (by rw [hdeg]) (by rw [hdeg]; norm_num)]
      refine Multiset.eq_zero_of_forall_notMem fun l hl => ?_
      have := (mem_roots'.1 hl).2
      simp [IsRoot] at this; nlinarith [sq_nonneg l]
    refine (minpoly.eq_of_irreducible_of_monic hi ?_ hm).symm
    rw [← hc]; exact Matrix.aeval_self_charpoly _
  · rintro ⟨P, d, hP, h⟩
    exact hn (d 0) (by rw [h]; exact dia_lv hP d 0)
  · have h : (!![1, 1; -Complex.I, Complex.I] : Matrix (Fin 2) (Fin 2) ℂ).det ≠ 0 := by
      rw [Matrix.det_fin_two_of]; intro h; have := congrArg Complex.im h; norm_num at this
    refine ⟨!![1, 1; -Complex.I, Complex.I], h, ?_⟩
    rw [← Matrix.mul_nonsing_inv_cancel_right _ (!![0, -1; 1, 0]) (Ne.isUnit h)]
    congr 1
    ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

/-! ## Preveri se -/

/-- Minimalni polinom modela ima enostavne ničle.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#kviz-1
besedilo: »Minimalni polinom je moničen polinom najmanjše stopnje z $m_A(A) = 0$. Ker ima tu enostavne ničle, je model diagonalizabilen.« -/
theorem kviz_1 : (minpoly ℝ Az).Monic ∧ aeval Az (minpoly ℝ Az) = 0 ∧
    (∀ q : ℝ[X], q.Monic → aeval Az q = 0 → (minpoly ℝ Az).degree ≤ q.degree) ∧ minpoly ℝ Az = (X - C 0.7) * (X - C 0.4) ∧
    (minpoly ℝ Az = (X - C 0.7) * (X - C 0.4) → Dia Az) ∧ Dia Az := by
  have h : minpoly ℝ Az = (X - C 0.7) * (X - C 0.4) → Dia Az := fun h =>
    (dia_min Az).2 ⟨{0.7, 0.4}, by rw [h, Finset.prod_pair (by norm_num)]⟩
  exact ⟨(minimalni Az).1, (minimalni Az).2.1, (minimalni Az).2.2, az_min.1, h, h az_min.1⟩

example := kviz_1.2.2.1 Az.charpoly (Matrix.charpoly_monic Az) (Matrix.aeval_self_charpoly Az)
example := kviz_1.2.2.2.2.1 az_min.1

/-- Enakost p_A(A) = 0 velja vedno.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#kviz-2a
besedilo: »$p_A(A) = 0$ velja vedno (Cayley-Hamilton)« -/
theorem kviz_2a {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : aeval A A.charpoly = 0 := Matrix.aeval_self_charpoly A

/-- Dvojna ničla v p_A ne zadošča.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#kviz-2b
besedilo: »Dvojna ničla v $p_A$ ne zadošča: $\operatorname{diag}(2,2,3)$ ima dvojno ničlo in« -/
theorem kviz_2b : C2 = diagonal ![2, 2, 3] ∧ C2.charpoly = (X - C 2) ^ 2 * (X - C 3) ∧ Dia C2 := by
  refine ⟨?_, bc_cp.2, bc_min.1.2⟩
  ext i j; fin_cases i <;> fin_cases j <;> simp [C2]

/-- Enica na mestu (1, 2) spremeni m, ne p.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#kviz-3a
besedilo: »$p$ res ostane isti, $m$ pa ne. Novi element poveže $e_2$ z $e_1$.« -/
theorem kviz_3a : B2.charpoly = C2.charpoly ∧ minpoly ℝ B2 ≠ minpoly ℝ C2 ∧ (B2 - (2 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ)) *ᵥ ![0, 1, 0] = ![1, 0, 0] := by
  refine ⟨p2_1.1, by rw [bc_min.1.1]; exact p2_5.1, ?_⟩
  rw [b_prod.1]; ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_succ]

/-- Matrika B iz primera 2.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#kviz-3
besedilo: »$(B - 2I)(B - 3I) \ne 0$, zato je v $m_B$ ničla $2$ dvojna.« -/
theorem kviz_3 : (B2 - (2 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ)) * (B2 - (3 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ)) ≠ 0 ∧
    (minpoly ℝ B2).rootMultiplicity 2 = 2 := ⟨b_prod.2.2.2.1, p2_6.2.2⟩

/-- Matrika (1, 2; 3, 0): sled in determinanta.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#kviz-4b
besedilo: »Prosti člen je $\det A = 0 - 6 = -6$; produkt izvendiagonalnih elementov se odšteje.« -/
theorem kviz_4b : (!![1, 2; 3, 0] : Matrix (Fin 2) (Fin 2) ℝ).det = 0 - 6 ∧ (0 : ℝ) - 6 = -6 ∧
    (!![1, 2; 3, 0] : Matrix (Fin 2) (Fin 2) ℝ).charpoly.coeff 0 = (!![1, 2; 3, 0] : Matrix (Fin 2) (Fin 2) ℝ).det := by
  refine ⟨by rw [Matrix.det_fin_two_of]; norm_num, by norm_num, (napaka_predznak _).1⟩

/-- Karakteristični polinom matrike (1, 2; 3, 0).
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#kviz-4
besedilo: »Sled $1$, determinanta $1 \cdot 0 - 2 \cdot 3 = -6$, torej $p = \lambda^2 - \lambda - 6 = (\lambda - 3)(\lambda + 2)$.« -/
theorem kviz_4 : (!![1, 2; 3, 0] : Matrix (Fin 2) (Fin 2) ℝ).trace = 1 ∧ (!![1, 2; 3, 0] : Matrix (Fin 2) (Fin 2) ℝ).det = 1 * 0 - 2 * 3 ∧
    (1 : ℝ) * 0 - 2 * 3 = -6 ∧ (!![1, 2; 3, 0] : Matrix (Fin 2) (Fin 2) ℝ).charpoly = X ^ 2 - X - C 6 ∧
    (X ^ 2 - X - C 6 : ℝ[X]) = (X - C 3) * (X + C 2) := by
  have h : (X ^ 2 - X - C 6 : ℝ[X]) = (X - C 3) * (X + C 2) := by
    rw [show (6 : ℝ) = 3 * 2 by norm_num, C_mul, show (3 : ℝ) = 2 + 1 by norm_num, C_add, C_1]; ring
  refine ⟨by rw [Matrix.trace_fin_two_of]; norm_num, by rw [Matrix.det_fin_two_of], by norm_num, ?_, h⟩
  refine Polynomial.funext fun l => ?_
  rw [cp2]; simp; ring

/-- Pomožno: A³ pri p = λ² − 5λ + 6.
pomozno -/
theorem k5 (A : Matrix (Fin 2) (Fin 2) ℝ) (h : A.charpoly = X ^ 2 - C 5 * X + C 6) : A ^ 2 = (5 : ℝ) • A - (6 : ℝ) • 1 ∧
    A ^ 3 = (5 : ℝ) • A ^ 2 - (6 : ℝ) • A ∧ A ^ 3 = (5 : ℝ) • ((5 : ℝ) • A - (6 : ℝ) • 1) - (6 : ℝ) • A ∧
    A ^ 3 = (19 : ℝ) • A - (30 : ℝ) • 1 := by
  have h2 := kvadrat A _ _ h
  have h3 : A ^ 3 = (5 : ℝ) • A ^ 2 - (6 : ℝ) • A := by
    rw [pow_succ]; nth_rw 1 [h2]; rw [sub_mul, smul_mul_assoc, smul_mul_assoc, one_mul, ← sq]
  have h4 : A ^ 3 = (5 : ℝ) • ((5 : ℝ) • A - (6 : ℝ) • 1) - (6 : ℝ) • A := by rw [h3, h2]
  exact ⟨h2, h3, h4, by rw [h4]; module⟩

/-- Potenca A³, člen −6A.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#kviz-5a
besedilo: »Pozabil si člen $-6A$ iz $A^3 = 5A^2 - 6A$.« -/
theorem kviz_5a (A : Matrix (Fin 2) (Fin 2) ℝ) (h : A.charpoly = X ^ 2 - C 5 * X + C 6) : A ^ 3 = (5 : ℝ) • A ^ 2 - (6 : ℝ) • A := (k5 A h).2.1

example := kviz_5a (!![2, 0; 0, 3]) (by rw [cp2]; norm_num)

/-- Zniževanje potenc z A² = 5A − 6I.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#kviz-5b
besedilo: »potenco znižujemo korak za korakom z $A^2 = 5A - 6I$.« -/
theorem kviz_5b (A : Matrix (Fin 2) (Fin 2) ℝ) (h : A.charpoly = X ^ 2 - C 5 * X + C 6) : A ^ 2 = (5 : ℝ) • A - (6 : ℝ) • 1 := (k5 A h).1

example := kviz_5b (!![2, 0; 0, 3]) (by rw [cp2]; norm_num)

/-- Potenca A³ kot kombinacija A in I.
trditev: UNI-UPFAMNIT-ALG2/karakteristicni-in-minimalni-polinom#kviz-5
besedilo: »$A^3 = 5A^2 - 6A = 5(5A - 6I) - 6A = 19A - 30I$.« -/
theorem kviz_5 (A : Matrix (Fin 2) (Fin 2) ℝ) (h : A.charpoly = X ^ 2 - C 5 * X + C 6) : A ^ 3 = (5 : ℝ) • A ^ 2 - (6 : ℝ) • A ∧
    A ^ 3 = (5 : ℝ) • ((5 : ℝ) • A - (6 : ℝ) • 1) - (6 : ℝ) • A ∧ A ^ 3 = (19 : ℝ) • A - (30 : ℝ) • 1 := (k5 A h).2

example := kviz_5 (!![2, 0; 0, 3]) (by rw [cp2]; norm_num)

end Evklid.Lekcije.UNI_UPFAMNIT_ALG2.KarakteristicniInMinimalniPolinom
