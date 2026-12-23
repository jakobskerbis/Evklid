/-
vir: content/lessons/UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost.md
sha256: c4954276168bb81bbcfe03c1cc18634c9a44c62e5328d45e72f4b3e2fc64f2c6
Model: vektorji so `Fin n → ℝ`, norme ‖·‖₁, ‖·‖₂, ‖·‖_∞ so `n1` (vsota |xᵢ|), `n2` (√ vsote xᵢ²), `ni` (največji |xᵢ|); `Norma N` so trije aksiomi
norme (z N x ≥ 0). `Konv K` je definicija konveksnosti iz lekcije. `Ind N A c` pomeni, da je c največja vrednost razmerij N(Ax)/N(x), x ≠ 0 (inducirana
norma ‖A‖ = c). `LV A l`: l je lastna vrednost, `frob` je Frobeniusova norma, `Ro φ` zasuk za φ v ravnini, `R3 φ` okrog tretje osi. Kot zasuka φ je v
radianih, enote (km, m, kotne sekunde) so izpuščene.
Zasuk prostora okrog osi v je `P * R3 φ * Pᵀ`, kjer je P ortogonalna, njen tretji stolpec pa ima smer v; »krog« pri uniji je krog s polno notranjostjo.
Ni v Leanu: zgodbe (taksi, sonda, teleskop, satelit), slike in opisi oblik v prostoru (oktaeder, kocka), približek 135,6° (dokazan je cos φ = −5/7),
da rotacija ohrani in zrcaljenje obrne smer obhoda, besedila nalog.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_UPFAMNIT_ALG2.NormiraniProstoriInKonveksnost

open Matrix

/-- Kvadratna forma x ↦ xᵀAx. -/
def forma {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (x : Fin n → ℝ) : ℝ := x ⬝ᵥ (A *ᵥ x)
/-- Število l je lastna vrednost matrike A. -/
def LV {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (l : ℝ) : Prop := ∃ v : Fin n → ℝ, v ≠ 0 ∧ A *ᵥ v = l • v

/-! ## Pomožni izreki -/

/-- Pomožno: prestavitev matrike na drugo stran.
pomozno -/
theorem prest {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (x y : Fin n → ℝ) : (A *ᵥ x) ⬝ᵥ y = x ⬝ᵥ (Aᵀ *ᵥ y) := by
  rw [Matrix.dotProduct_mulVec, Matrix.vecMul_transpose]
/-- Pomožno: bilinearna forma določa matriko.
pomozno -/
theorem eno {n : ℕ} {B C : Matrix (Fin n) (Fin n) ℝ} (h : ∀ x y : Fin n → ℝ, x ⬝ᵥ (B *ᵥ y) = x ⬝ᵥ (C *ᵥ y)) : B = C := by
  ext i j
  have := h (Pi.single i 1) (Pi.single j 1)
  simpa using this
/-- Pomožno.
pomozno -/
theorem dpos {n : ℕ} {x : Fin n → ℝ} (h : x ≠ 0) : 0 < x ⬝ᵥ x := by
  have h0 : 0 ≤ x ⬝ᵥ x := Finset.sum_nonneg fun i _ => mul_self_nonneg _
  exact lt_of_le_of_ne h0 fun h1 => h (dotProduct_self_eq_zero.1 h1.symm)
/-- Pomožno: ortogonalna matrika ohranja skalarni produkt.
pomozno -/
theorem ohr {n : ℕ} {Q : Matrix (Fin n) (Fin n) ℝ} (h : Qᵀ * Q = 1) (x y : Fin n → ℝ) : (Q *ᵥ x) ⬝ᵥ (Q *ᵥ y) = x ⬝ᵥ y := by
  rw [prest, Matrix.mulVec_mulVec, h, Matrix.one_mulVec]
/-- Pomožno: spektralni izrek v matrični obliki.
pomozno -/
theorem spekter {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : Aᵀ = A) :
    ∃ (Q : Matrix (Fin n) (Fin n) ℝ) (d : Fin n → ℝ), Qᵀ * Q = 1 ∧ A = Q * diagonal d * Qᵀ := by
  have hA : A.IsHermitian := by rw [Matrix.IsHermitian, conjTranspose_eq_transpose_of_trivial]; exact h
  refine ⟨hA.eigenvectorUnitary, hA.eigenvalues, ?_, ?_⟩
  · have := Unitary.coe_star_mul_self hA.eigenvectorUnitary
    rwa [star_eq_conjTranspose, conjTranspose_eq_transpose_of_trivial] at this
  · have := hA.spectral_theorem
    rw [Unitary.conjStarAlgAut_apply, star_eq_conjTranspose, conjTranspose_eq_transpose_of_trivial] at this
    exact this
/-- Pomožno: stolpci matrike Q so lastni vektorji.
pomozno -/
theorem stolpci {n : ℕ} {Q A : Matrix (Fin n) (Fin n) ℝ} {d : Fin n → ℝ} (h : Qᵀ * Q = 1) (hA : A = Q * diagonal d * Qᵀ) (i : Fin n) :
    A *ᵥ Q.col i = d i • Q.col i := by
  have h1 : A * Q = Q * diagonal d := by rw [hA, Matrix.mul_assoc, h, Matrix.mul_one]
  ext k
  have := congrFun (congrFun h1 k) i
  rw [Matrix.mul_diagonal, Matrix.mul_apply] at this
  simp only [Matrix.mulVec, dotProduct, Matrix.col_apply, Pi.smul_apply, smul_eq_mul]
  rw [this]; ring
/-- Pomožno: stolpec ortogonalne matrike je enotski.
pomozno -/
theorem st_enota {n : ℕ} {Q : Matrix (Fin n) (Fin n) ℝ} (h : Qᵀ * Q = 1) (i j : Fin n) :
    Q.col i ⬝ᵥ Q.col j = if i = j then 1 else 0 := by
  have := congrFun (congrFun h i) j
  rwa [Matrix.mul_apply, Matrix.one_apply] at this
/-- Pomožno: diagonalni elementi so lastne vrednosti.
pomozno -/
theorem lv_diag {n : ℕ} {Q A : Matrix (Fin n) (Fin n) ℝ} {d : Fin n → ℝ} (h : Qᵀ * Q = 1) (hA : A = Q * diagonal d * Qᵀ) (i : Fin n) :
    LV A (d i) := by
  refine ⟨Q.col i, fun h0 => ?_, stolpci h hA i⟩
  have := st_enota h i i
  rw [h0] at this; simp at this
/-- Pomožno: forma v glavnih oseh.
pomozno -/
theorem glavne {n : ℕ} {Q A : Matrix (Fin n) (Fin n) ℝ} {d : Fin n → ℝ} (hA : A = Q * diagonal d * Qᵀ) (x : Fin n → ℝ) :
    forma A x = ∑ i, d i * (Qᵀ *ᵥ x) i ^ 2 := by
  have h1 : forma A x = (Qᵀ *ᵥ x) ⬝ᵥ (diagonal d *ᵥ (Qᵀ *ᵥ x)) := by
    rw [forma, hA, prest, Matrix.transpose_transpose, Matrix.mulVec_mulVec, Matrix.mulVec_mulVec]
  rw [h1, dotProduct]
  exact Finset.sum_congr rfl fun i _ => by rw [Matrix.mulVec_diagonal]; ring
/-- Pomožno: nove koordinate ohranijo dolžino.
pomozno -/
theorem ohr' {n : ℕ} {Q : Matrix (Fin n) (Fin n) ℝ} (h : Qᵀ * Q = 1) (x : Fin n → ℝ) : (Qᵀ *ᵥ x) ⬝ᵥ (Qᵀ *ᵥ x) = x ⬝ᵥ x := by
  have h' : Qᵀᵀ * Qᵀ = 1 := by rw [Matrix.transpose_transpose]; exact mul_eq_one_comm.1 h
  exact ohr h' x x
/-- Pomožno: lastna vrednost je ničla determinante.
pomozno -/
theorem lv_det {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (l : ℝ) : LV A l ↔ (A - l • (1 : Matrix (Fin n) (Fin n) ℝ)).det = 0 := by
  rw [← Matrix.exists_mulVec_eq_zero_iff]
  simp only [LV, Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, sub_eq_zero]
/-- Pomožno.
pomozno -/
theorem dt2 (a b c d l : ℝ) : (!![a, b; c, d] - l • (1 : Matrix (Fin 2) (Fin 2) ℝ)).det = (a - l) * (d - l) - b * c := by
  simp [Matrix.det_fin_two]
/-- Pomožno.
pomozno -/
theorem mv2 (a b c d x y : ℝ) : !![a, b; c, d] *ᵥ ![x, y] = ![a * x + b * y, c * x + d * y] := by
  ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_succ]
/-- Pomožno.
pomozno -/
theorem mv3 (a b c d e f g h k x y z : ℝ) : !![a, b, c; d, e, f; g, h, k] *ᵥ ![x, y, z] =
    ![a * x + b * y + c * z, d * x + e * y + f * z, g * x + h * y + k * z] := by
  ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_succ] <;> ring
/-- Pomožno.
pomozno -/
theorem dp2 (a b c d : ℝ) : ![a, b] ⬝ᵥ ![c, d] = a * c + b * d := by simp [dotProduct, Fin.sum_univ_succ]
/-- Pomožno.
pomozno -/
theorem dp3 (a b c d e f : ℝ) : ![a, b, c] ⬝ᵥ ![d, e, f] = a * d + b * e + c * f := by
  simp [dotProduct, Fin.sum_univ_succ]; ring
/-- Pomožno.
pomozno -/
theorem f2 (a b c d x y : ℝ) : forma !![a, b; c, d] ![x, y] = a * x ^ 2 + (b + c) * x * y + d * y ^ 2 := by
  rw [forma, mv2, dp2]; ring
/-- Pomožno.
pomozno -/
theorem sm3 (a b c t : ℝ) : t • ![a, b, c] = ![t * a, t * b, t * c] := by simp
/-- Pomožno.
pomozno -/
theorem en2 (a b c d : ℝ) : ![a, b] = ![c, d] ↔ (a = c ∧ b = d) := by simp
/-- Pomožno.
pomozno -/
theorem en3 (a b c d e f : ℝ) : ![a, b, c] = ![d, e, f] ↔ (a = d ∧ b = e ∧ c = f) := by simp
/-- Pomožno.
pomozno -/
theorem vek2 (x : Fin 2 → ℝ) : x = ![x 0, x 1] := by ext i; fin_cases i <;> rfl
/-- Pomožno.
pomozno -/
theorem vek3 (x : Fin 3 → ℝ) : x = ![x 0, x 1, x 2] := by ext i; fin_cases i <;> rfl
/-- Pomožno.
pomozno -/
theorem nn3 (x y z : ℝ) : ![x, y, z] ≠ 0 ↔ ¬ (x = 0 ∧ y = 0 ∧ z = 0) := by
  rw [show (0 : Fin 3 → ℝ) = ![0, 0, 0] by ext i; fin_cases i <;> rfl, ne_eq, en3]


/-- Pomožno: lastni vrednosti matrike 2 × 2 iz vsote in produkta.
pomozno -/
theorem lv2 (a b c d p q : ℝ) (h1 : p + q = a + d) (h2 : p * q = a * d - b * c) (l : ℝ) :
    LV !![a, b; c, d] l ↔ l = p ∨ l = q := by
  rw [lv_det, dt2, show (a - l) * (d - l) - b * c = (l - p) * (l - q) by linear_combination l * h1 - h2, mul_eq_zero, sub_eq_zero, sub_eq_zero]

/-- Norma ‖x‖₁. -/
def n1 {n : ℕ} (x : Fin n → ℝ) : ℝ := ∑ i, |x i|
/-- Norma ‖x‖₂. -/
noncomputable def n2 {n : ℕ} (x : Fin n → ℝ) : ℝ := √(∑ i, x i ^ 2)
/-- Norma ‖x‖_∞. -/
noncomputable def ni {n : ℕ} (x : Fin n → ℝ) : ℝ := ⨆ i, |x i|
/-- Aksiomi norme. -/
structure Norma {V : Type*} [AddCommGroup V] [Module ℝ V] (N : V → ℝ) : Prop where
  /-- Vrednosti so nenegativne. -/
  poz : ∀ x, 0 ≤ N x
  /-- Pozitivnost. -/
  nic : ∀ x, N x = 0 ↔ x = 0
  /-- Homogenost. -/
  hom : ∀ (a : ℝ) (x : V), N (a • x) = |a| * N x
  /-- Trikotniška neenakost. -/
  tri : ∀ x y, N (x + y) ≤ N x + N y
/-- Konveksna množica. -/
def Konv {V : Type*} [AddCommGroup V] [Module ℝ V] (K : Set V) : Prop :=
  ∀ x ∈ K, ∀ y ∈ K, ∀ t : ℝ, 0 ≤ t → t ≤ 1 → t • x + (1 - t) • y ∈ K
/-- Inducirana norma matrike je c. -/
def Ind {n : ℕ} (N : (Fin n → ℝ) → ℝ) (A : Matrix (Fin n) (Fin n) ℝ) (c : ℝ) : Prop :=
  IsGreatest {r | ∃ x : Fin n → ℝ, x ≠ 0 ∧ r = N (A *ᵥ x) / N x} c
/-- Frobeniusova norma. -/
noncomputable def frob {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : ℝ := √(∑ i, ∑ j, A i j ^ 2)
/-- Izometrija za ‖·‖₂. -/
def Izo {n : ℕ} (f : (Fin n → ℝ) → (Fin n → ℝ)) : Prop := ∀ x y, n2 (f x - f y) = n2 (x - y)
/-- Zasuk ravnine. -/
noncomputable def Ro (φ : ℝ) : Matrix (Fin 2) (Fin 2) ℝ := !![Real.cos φ, -Real.sin φ; Real.sin φ, Real.cos φ]
/-- Zasuk prostora okrog tretje osi. -/
noncomputable def R3 (φ : ℝ) : Matrix (Fin 3) (Fin 3) ℝ := !![Real.cos φ, -Real.sin φ, 0; Real.sin φ, Real.cos φ, 0; 0, 0, 1]

/-- Pomožno: vrednosti norm.
pomozno -/
theorem v1 (a b : ℝ) : n1 ![a, b] = |a| + |b| := by simp [n1, Fin.sum_univ_succ]
/-- Pomožno.
pomozno -/
theorem v1' (a b c : ℝ) : n1 ![a, b, c] = |a| + |b| + |c| := by simp [n1, Fin.sum_univ_succ, add_assoc]
/-- Pomožno.
pomozno -/
theorem v2 (a b : ℝ) : n2 ![a, b] = √(a ^ 2 + b ^ 2) := by simp [n2, Fin.sum_univ_succ]
/-- Pomožno.
pomozno -/
theorem v2' (a b c : ℝ) : n2 ![a, b, c] = √(a ^ 2 + b ^ 2 + c ^ 2) := by simp [n2, Fin.sum_univ_succ, add_assoc]
/-- Pomožno: koordinata je pod maksimumom.
pomozno -/
theorem ni_ge {n : ℕ} (x : Fin n → ℝ) (i : Fin n) : |x i| ≤ ni x := le_ciSup (f := fun i => |x i|) (Set.finite_range _).bddAbove i
/-- Pomožno.
pomozno -/
theorem ni_le {n : ℕ} (x : Fin n → ℝ) (a : ℝ) (ha : 0 ≤ a) (h : ∀ i, |x i| ≤ a) : ni x ≤ a := Real.iSup_le h ha
/-- Pomožno.
pomozno -/
theorem ni_poz {n : ℕ} (x : Fin n → ℝ) : 0 ≤ ni x := Real.iSup_nonneg fun _ => abs_nonneg _
/-- Pomožno.
pomozno -/
theorem vi (a b : ℝ) : ni ![a, b] = max |a| |b| := by
  refine le_antisymm (ni_le _ _ (le_max_of_le_left (abs_nonneg a)) fun i => ?_) (max_le (ni_ge ![a, b] 0) (ni_ge ![a, b] 1))
  fin_cases i
  · exact le_max_left _ _
  · exact le_max_right _ _
/-- Pomožno: ‖x‖₂ iz skalarnega produkta.
pomozno -/
theorem n2_dp {n : ℕ} (x : Fin n → ℝ) : n2 x = √(x ⬝ᵥ x) := by
  rw [n2, dotProduct]; congr 1; exact Finset.sum_congr rfl fun i _ => sq _
/-- Pomožno.
pomozno -/
theorem dp_poz {n : ℕ} (x : Fin n → ℝ) : 0 ≤ x ⬝ᵥ x := Finset.sum_nonneg fun _ _ => mul_self_nonneg _
/-- Pomožno.
pomozno -/
theorem n2_sq {n : ℕ} (x : Fin n → ℝ) : n2 x ^ 2 = x ⬝ᵥ x := by rw [n2_dp, Real.sq_sqrt (dp_poz x)]
/-- Pomožno: enakost norm je enakost skalarnih kvadratov.
pomozno -/
theorem n2_eq {n : ℕ} (x y : Fin n → ℝ) : n2 x = n2 y ↔ x ⬝ᵥ x = y ⬝ᵥ y := by
  rw [n2_dp, n2_dp, Real.sqrt_inj (dp_poz x) (dp_poz y)]
/-- Pomožno: evklidska norma v Mathlibu.
pomozno -/
theorem n2_ev {n : ℕ} (x : Fin n → ℝ) : n2 x = ‖WithLp.toLp 2 x‖ := by
  rw [EuclideanSpace.norm_eq, n2]; congr 1; exact Finset.sum_congr rfl fun i _ => by rw [Real.norm_eq_abs, sq_abs]
/-- Pomožno: ‖·‖₂ je norma.
pomozno -/
theorem nor2 (n : ℕ) : Norma (n2 (n := n)) where
  poz x := Real.sqrt_nonneg _
  nic x := by rw [n2_dp, Real.sqrt_eq_zero (dp_poz x), dotProduct_self_eq_zero]
  hom a x := by rw [n2_ev, n2_ev, WithLp.toLp_smul, norm_smul, Real.norm_eq_abs]
  tri x y := by rw [n2_ev, n2_ev, n2_ev, WithLp.toLp_add]; exact norm_add_le _ _
/-- Pomožno: ‖·‖₁ je norma.
pomozno -/
theorem nor1 (n : ℕ) : Norma (n1 (n := n)) where
  poz x := Finset.sum_nonneg fun _ _ => abs_nonneg _
  nic x := by
    rw [n1, Finset.sum_eq_zero_iff_of_nonneg fun _ _ => abs_nonneg _]
    exact ⟨fun h => funext fun i => abs_eq_zero.1 (h i (Finset.mem_univ i)), fun h i _ => by rw [h]; exact abs_zero⟩
  hom a x := by rw [n1, n1, Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => abs_mul _ _
  tri x y := by rw [n1, n1, n1, ← Finset.sum_add_distrib]; exact Finset.sum_le_sum fun i _ => abs_add_le _ _
/-- Pomožno: ‖·‖_∞ je norma.
pomozno -/
theorem nori (n : ℕ) : Norma (ni (n := n)) where
  poz := ni_poz
  nic x := by
    refine ⟨fun h => funext fun i => abs_eq_zero.1 (le_antisymm (h ▸ ni_ge x i) (abs_nonneg _)), fun h => ?_⟩
    exact le_antisymm (ni_le _ _ le_rfl fun _ => by rw [h]; exact abs_zero.le) (ni_poz x)
  hom a x := by rw [ni, ni, Real.mul_iSup_of_nonneg (abs_nonneg a)]; exact iSup_congr fun i => abs_mul _ _
  tri x y := ni_le _ _ (add_nonneg (ni_poz x) (ni_poz y)) fun i => (abs_add_le _ _).trans (add_le_add (ni_ge x i) (ni_ge y i))
/-- Pomožno.
pomozno -/
theorem npoz {V : Type*} [AddCommGroup V] [Module ℝ V] {N : V → ℝ} (hN : Norma N) {x : V} (h : x ≠ 0) : 0 < N x :=
  lt_of_le_of_ne (hN.poz x) fun h0 => h ((hN.nic x).1 h0.symm)
/-- Pomožno: verižna neenakost.
pomozno -/
theorem veriga {n : ℕ} (x : Fin n → ℝ) : ni x ≤ n2 x ∧ n2 x ≤ n1 x ∧ n1 x ≤ √n * n2 x := by
  have h2 := (nor2 n).poz x
  refine ⟨ni_le _ _ h2 fun i => Real.abs_le_sqrt ?_, ?_, ?_⟩
  · exact Finset.single_le_sum (f := fun i => x i ^ 2) (fun _ _ => sq_nonneg _) (Finset.mem_univ i)
  · refine Real.sqrt_le_iff.2 ⟨(nor1 n).poz x, ?_⟩
    calc ∑ i, x i ^ 2 = ∑ i, |x i| ^ 2 := Finset.sum_congr rfl fun i _ => (sq_abs _).symm
      _ ≤ (∑ i, |x i|) ^ 2 := Finset.sum_sq_le_sq_sum_of_nonneg fun _ _ => abs_nonneg _
  · rw [n2, ← Real.sqrt_mul (Nat.cast_nonneg n)]
    refine Real.le_sqrt_of_sq_le ?_
    have := sq_sum_le_card_mul_sum_sq (s := Finset.univ) (f := fun i => |x i|)
    simpa [sq_abs, n1] using this
/-- Pomožno: konveksnost norme.
pomozno -/
theorem konv_n {V : Type*} [AddCommGroup V] [Module ℝ V] {N : V → ℝ} (hN : Norma N) (x y : V) (t : ℝ) (h0 : 0 ≤ t) (h1 : t ≤ 1) :
    N (t • x + (1 - t) • y) ≤ t * N x + (1 - t) * N y := by
  have := hN.tri (t • x) ((1 - t) • y)
  rwa [hN.hom, hN.hom, abs_of_nonneg h0, abs_of_nonneg (sub_nonneg.2 h1)] at this
/-- Pomožno: krogla je konveksna.
pomozno -/
theorem krogla {V : Type*} [AddCommGroup V] [Module ℝ V] {N : V → ℝ} (hN : Norma N) : Konv {x | N x ≤ 1} := fun x hx y hy t h0 h1 => by
  have h := konv_n hN x y t h0 h1
  have hx' : N x ≤ 1 := hx
  have hy' : N y ≤ 1 := hy
  have h2 : t * N x ≤ t := mul_le_of_le_one_right h0 hx'
  have h3 : (1 - t) * N y ≤ 1 - t := mul_le_of_le_one_right (sub_nonneg.2 h1) hy'
  show N _ ≤ 1
  linarith
/-- Pomožno: inducirana norma iz ocene in dosežene enakosti.
pomozno -/
theorem ind_iz {n : ℕ} {N : (Fin n → ℝ) → ℝ} (hN : Norma N) {A : Matrix (Fin n) (Fin n) ℝ} {c : ℝ} (h : ∀ x, N (A *ᵥ x) ≤ c * N x)
    (x : Fin n → ℝ) (hx : x ≠ 0) (he : N (A *ᵥ x) = c * N x) : Ind N A c := by
  refine ⟨⟨x, hx, by rw [he, mul_div_cancel_right₀ _ (npoz hN hx).ne']⟩, ?_⟩
  rintro r ⟨y, hy, rfl⟩
  exact (div_le_iff₀ (npoz hN hy)).2 (h y)
/-- Pomožno: osnovna ocena.
pomozno -/
theorem ind_oc {n : ℕ} {N : (Fin n → ℝ) → ℝ} (hN : Norma N) {A : Matrix (Fin n) (Fin n) ℝ} {c : ℝ} (h : Ind N A c) (x : Fin n → ℝ) :
    N (A *ᵥ x) ≤ c * N x := by
  by_cases hx : x = 0
  · rw [hx, Matrix.mulVec_zero, (hN.nic 0).2 rfl, mul_zero]
  · exact (div_le_iff₀ (npoz hN hx)).1 (h.2 ⟨x, hx, rfl⟩)
/-- Pomožno: ‖A‖₁ je največja vsota stolpca.
pomozno -/
theorem ind1 {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} {c : ℝ} (h : IsGreatest (Set.range fun j => ∑ i, |A i j|) c) : Ind n1 A c := by
  obtain ⟨⟨j, hj⟩, hc⟩ := h
  have hs : n1 (Pi.single j (1 : ℝ)) = 1 := by
    rw [n1, Finset.sum_eq_single j (fun k _ hk => by rw [Pi.single_eq_of_ne hk, abs_zero]) (fun h => absurd (Finset.mem_univ j) h),
      Pi.single_eq_same, abs_one]
  refine ind_iz (nor1 n) (fun x => ?_) (Pi.single j 1) (fun h => by rw [h, ((nor1 n).nic 0).2 rfl] at hs; exact zero_ne_one hs) ?_
  · calc n1 (A *ᵥ x) ≤ ∑ i, ∑ k, |A i k| * |x k| := Finset.sum_le_sum fun i _ => by
          show |∑ k, A i k * x k| ≤ _
          exact (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun k _ => (abs_mul _ _).le)
      _ = ∑ k, (∑ i, |A i k|) * |x k| := by rw [Finset.sum_comm]; exact Finset.sum_congr rfl fun k _ => (Finset.sum_mul _ _ _).symm
      _ ≤ ∑ k, c * |x k| := Finset.sum_le_sum fun k _ => mul_le_mul_of_nonneg_right (hc ⟨k, rfl⟩) (abs_nonneg _)
      _ = c * n1 x := by rw [n1, Finset.mul_sum]
  · rw [hs, mul_one, Matrix.mulVec_single_one, ← hj]; rfl
/-- Pomožno: ‖A‖_∞ je največja vsota vrstice.
pomozno -/
theorem indi {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} {c : ℝ} (h : IsGreatest (Set.range fun i => ∑ j, |A i j|) c) : Ind ni A c := by
  obtain ⟨⟨i, hi⟩, hc⟩ := h
  have hi' : ∑ j, |A i j| = c := hi
  have c0 : 0 ≤ c := by rw [← hi']; exact Finset.sum_nonneg fun _ _ => abs_nonneg _
  have oc : ∀ x, ni (A *ᵥ x) ≤ c * ni x := fun x => ni_le _ _ (mul_nonneg c0 (ni_poz x)) fun k => by
    show |∑ j, A k j * x j| ≤ _
    calc |∑ j, A k j * x j| ≤ ∑ j, |A k j * x j| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ j, |A k j| * ni x := Finset.sum_le_sum fun j _ => by rw [abs_mul]; exact mul_le_mul_of_nonneg_left (ni_ge x j) (abs_nonneg _)
      _ = (∑ j, |A k j|) * ni x := (Finset.sum_mul _ _ _).symm
      _ ≤ c * ni x := mul_le_mul_of_nonneg_right (hc ⟨k, rfl⟩) (ni_poz x)
  let s : Fin n → ℝ := fun j => if 0 ≤ A i j then 1 else -1
  have hs1 : ∀ j, |s j| = 1 := fun j => by by_cases h : 0 ≤ A i j <;> simp [s, h]
  have hs : ni s = 1 := le_antisymm (ni_le _ _ zero_le_one fun j => (hs1 j).le) ((hs1 i).symm.le.trans (ni_ge s i))
  have ha : (A *ᵥ s) i = c := by
    rw [← hi']
    show ∑ j, A i j * s j = _
    refine Finset.sum_congr rfl fun j _ => ?_
    by_cases h : 0 ≤ A i j
    · simp [s, h, abs_of_nonneg h]
    · simp [s, h, abs_of_neg (not_le.1 h)]
  refine ind_iz (nori n) oc s (fun h => by rw [h, ((nori n).nic 0).2 rfl] at hs; exact zero_ne_one hs) (le_antisymm (oc s) ?_)
  rw [hs, mul_one]
  exact ((le_abs_self c).trans (by rw [ha])).trans (ni_ge (A *ᵥ s) i)
/-- Pomožno: ‖Ax‖₂² je forma matrike AᵀA.
pomozno -/
theorem ax2 {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (x : Fin n → ℝ) : (A *ᵥ x) ⬝ᵥ (A *ᵥ x) = x ⬝ᵥ ((Aᵀ * A) *ᵥ x) := by
  rw [prest, Matrix.mulVec_mulVec]
/-- Pomožno: lastne vrednosti AᵀA so nenegativne.
pomozno -/
theorem ata {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (l : ℝ) (h : LV (Aᵀ * A) l) : 0 ≤ l := by
  obtain ⟨v, hv, h⟩ := h
  have := dp_poz (A *ᵥ v)
  rw [ax2, h, dotProduct_smul, smul_eq_mul] at this
  exact nonneg_of_mul_nonneg_left this (dpos hv)
/-- Pomožno: ‖A‖₂ iz največje lastne vrednosti AᵀA.
pomozno -/
theorem ind2 {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} {m : ℝ} (h : IsGreatest {l | LV (Aᵀ * A) l} m) : Ind n2 A √m := by
  obtain ⟨hm, hc⟩ := h
  have m0 := ata A m hm
  obtain ⟨v, hv, h⟩ := hm
  refine ind_iz (nor2 n) (fun x => ?_) v hv ?_
  · rw [n2_dp, n2_dp, ← Real.sqrt_mul m0, ax2]
    refine Real.sqrt_le_sqrt ?_
    obtain ⟨Q, d, hQ, hA⟩ := spekter (Aᵀ * A) (by rw [Matrix.transpose_mul, Matrix.transpose_transpose])
    have h1 := glavne hA x
    rw [forma] at h1
    rw [h1, ← ohr' hQ x, dotProduct, Finset.mul_sum]
    exact Finset.sum_le_sum fun i _ => by rw [← sq]; exact mul_le_mul_of_nonneg_right (hc (lv_diag hQ hA i)) (sq_nonneg _)
  · rw [n2_dp, n2_dp, ← Real.sqrt_mul m0, ax2, h, dotProduct_smul, smul_eq_mul]
/-- Pomožno: izometrija je Qx + b.
pomozno -/
theorem izo {n : ℕ} (f : (Fin n → ℝ) → (Fin n → ℝ)) : Izo f ↔ ∃ (Q : Matrix (Fin n) (Fin n) ℝ) (b : Fin n → ℝ), Qᵀ * Q = 1 ∧ f = fun x => Q *ᵥ x + b := by
  constructor
  · intro h
    let g : (Fin n → ℝ) → (Fin n → ℝ) := fun x => f x - f 0
    have h1 : ∀ x, g x ⬝ᵥ g x = x ⬝ᵥ x := fun x => by have := (n2_eq _ _).1 (h x 0); rwa [sub_zero] at this
    have h2 : ∀ x y, g x ⬝ᵥ g y = x ⬝ᵥ y := fun x y => by
      have h3 := (n2_eq _ _).1 (h x y)
      rw [show f x - f y = g x - g y by simp [g]] at h3
      simp only [sub_dotProduct, dotProduct_sub] at h3
      rw [h1, h1, dotProduct_comm (g y) (g x), dotProduct_comm y x] at h3
      linarith
    let Q : Matrix (Fin n) (Fin n) ℝ := fun i j => g (Pi.single j 1) i
    have hq : ∀ x, Qᵀ *ᵥ g x = x := fun x => funext fun j => by
      have := h2 (Pi.single j 1) x
      rw [single_one_dotProduct] at this
      exact this
    have hQ : Qᵀ * Q = 1 := by
      ext i j
      have := congrFun (hq (Pi.single j 1)) i
      rw [Matrix.one_apply]
      rw [Pi.single_apply] at this
      exact this
    refine ⟨Q, f 0, hQ, funext fun x => ?_⟩
    have h4 : Q *ᵥ x = g x := by
      conv_lhs => rw [← hq x]
      rw [Matrix.mulVec_mulVec, mul_eq_one_comm.1 hQ, Matrix.one_mulVec]
    rw [h4]; simp [g]
  · rintro ⟨Q, b, hQ, rfl⟩ x y
    rw [n2_eq, add_sub_add_right_eq_sub, ← Matrix.mulVec_sub, ohr hQ]
/-- Pomožno: linearna izometrija.
pomozno -/
theorem izo_lin {n : ℕ} (Q : Matrix (Fin n) (Fin n) ℝ) : Izo (fun x => Q *ᵥ x) ↔ Qᵀ * Q = 1 := by
  refine ⟨fun h => ?_, fun h => (izo _).2 ⟨Q, 0, h, by simp⟩⟩
  obtain ⟨R, b, hR, he⟩ := (izo _).1 h
  have hb : b = 0 := by have := congrFun he 0; simpa using this.symm
  have : Q = R := eno fun x y => by have := congrFun he y; simp only [hb, add_zero] at this; rw [this]
  rw [this, hR]
/-- Pomožno: determinanta ortogonalne matrike.
pomozno -/
theorem det_ort {n : ℕ} {Q : Matrix (Fin n) (Fin n) ℝ} (h : Qᵀ * Q = 1) : Q.det = 1 ∨ Q.det = -1 := by
  have := congrArg Matrix.det h
  rw [Matrix.det_mul, Matrix.det_transpose, Matrix.det_one] at this
  exact mul_self_eq_one_iff.1 this
/-- Pomožno: točka na krožnici ima kot.
pomozno -/
theorem kot {c s : ℝ} (h : c ^ 2 + s ^ 2 = 1) : ∃ φ, c = Real.cos φ ∧ s = Real.sin φ := by
  have hn : ‖(⟨c, s⟩ : ℂ)‖ = 1 := by
    rw [← sq_eq_sq₀ (norm_nonneg _) zero_le_one, Complex.sq_norm, Complex.normSq_mk]; linarith
  have h1 := Complex.norm_mul_cos_arg ⟨c, s⟩
  have h2 := Complex.norm_mul_sin_arg ⟨c, s⟩
  rw [hn, one_mul] at h1 h2
  exact ⟨_, h1.symm, h2.symm⟩
/-- Pomožno: ortogonalne matrike 2 × 2.
pomozno -/
theorem ort2 {Q : Matrix (Fin 2) (Fin 2) ℝ} (h : Qᵀ * Q = 1) : (Q.det = 1 → ∃ φ, Q = Ro φ) ∧
    (Q.det = -1 → ∃ φ, Q = !![Real.cos φ, Real.sin φ; Real.sin φ, -Real.cos φ]) := by
  have e := fun i j => congrFun (congrFun h i) j
  have e0 := e 0 0
  have e1 := e 0 1
  have e2 := e 1 1
  simp [Matrix.mul_apply, Fin.sum_univ_succ] at e0 e1 e2
  obtain ⟨φ, h1, h2⟩ := kot (c := Q 0 0) (s := Q 1 0) (by linarith)
  rw [Matrix.det_fin_two]
  constructor <;> intro hd <;> refine ⟨φ, ?_⟩
  · have h3 : Q 0 1 = -Q 1 0 := by linear_combination (-Q 1 0) * hd + (Q 0 0) * e1 - (Q 0 1) * e0
    have h4 : Q 1 1 = Q 0 0 := by linear_combination (Q 0 0) * hd + (Q 1 0) * e1 - (Q 1 1) * e0
    ext i j; fin_cases i <;> fin_cases j <;> simp [Ro, ← h1, ← h2, h3, h4]
  · have h3 : Q 0 1 = Q 1 0 := by linear_combination (-Q 1 0) * hd + (Q 0 0) * e1 - (Q 0 1) * e0
    have h4 : Q 1 1 = -Q 0 0 := by linear_combination (Q 0 0) * hd + (Q 1 0) * e1 - (Q 1 1) * e0
    ext i j; fin_cases i <;> fin_cases j <;> simp [← h1, ← h2, h3, h4]
/-- Pomožno: rotacija prostora ima os.
pomozno -/
theorem os3 {Q : Matrix (Fin 3) (Fin 3) ℝ} (h : Qᵀ * Q = 1) (hd : Q.det = 1) : LV Q 1 := by
  rw [lv_det, one_smul]
  have h1 : Q - 1 = Q * (-(Q - 1)ᵀ) := by
    rw [Matrix.transpose_sub, Matrix.transpose_one, neg_sub, mul_sub, mul_one, mul_eq_one_comm.1 h]
  have h2 := congrArg Matrix.det h1
  rw [Matrix.det_mul, hd, one_mul, Matrix.det_neg, Matrix.det_transpose, Fintype.card_fin] at h2
  linarith

/-! ## Razlaga -/

/-- Definicija norme.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#norma
besedilo: »**1. Kaj je norma.** Norma na realnem vektorskem prostoru $V$ je preslikava $x \mapsto \|x\|$ v $[0, \infty)$, ki za vse $x, y \in V$ in $\alpha \in \mathbb{R}$ zadošča:« -/
theorem norma {V : Type*} [AddCommGroup V] [Module ℝ V] (N : V → ℝ) : Norma N ↔ (∀ x, 0 ≤ N x) ∧ (∀ x, N x = 0 ↔ x = 0) ∧
    (∀ (a : ℝ) (x : V), N (a • x) = |a| * N x) ∧ ∀ x y, N (x + y) ≤ N x + N y :=
  ⟨fun h => ⟨h.poz, h.nic, h.hom, h.tri⟩, fun h => ⟨h.1, h.2.1, h.2.2.1, h.2.2.2⟩⟩

/-- Izraz x₁² + x₂² ni norma.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#kvadrat-ni
besedilo: »*Preverba:* je $\|x\| = x_1^2 + x_2^2$ norma na $\mathbb{R}^2$? (Ne: $\|2x\| = 4\|x\|$, homogenost odpove.)« -/
theorem kvadrat_ni : (∀ x : Fin 2 → ℝ, ((2 : ℝ) • x) 0 ^ 2 + ((2 : ℝ) • x) 1 ^ 2 = 4 * (x 0 ^ 2 + x 1 ^ 2)) ∧
    ¬ Norma (fun x : Fin 2 → ℝ => x 0 ^ 2 + x 1 ^ 2) := by
  refine ⟨fun x => by simp; ring, fun h => ?_⟩
  have := h.hom 2 ![1, 0]
  norm_num at this

/-- Norme na ℝⁿ so norme in zanje velja verižna neenakost.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#norme
besedilo: »Norma $\|\cdot\|_2$ izvira iz skalarnega produkta, $\|x\|_2 = \sqrt{\langle x, x\rangle}$. Za vsak $x$ velja $\|x\|_\infty \le \|x\|_2 \le \|x\|_1$« -/
theorem norme {n : ℕ} (x : Fin n → ℝ) : n2 x = √(x ⬝ᵥ x) ∧ ni x ≤ n2 x ∧ n2 x ≤ n1 x ∧ Norma (n1 (n := n)) ∧ Norma (n2 (n := n)) ∧
    Norma (ni (n := n)) := ⟨n2_dp x, (veriga x).1, (veriga x).2.1, nor1 n, nor2 n, nori n⟩

/-- Definicije norm; ‖x‖_∞ je dosežena največja absolutna vrednost.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#definicije
besedilo: »$$\|x\|_1 = \sum |x_i|, \qquad \|x\|_2 = \sqrt{\textstyle\sum x_i^2}, \qquad \|x\|_\infty = \max |x_i|.$$« -/
theorem definicije {n : ℕ} (x : Fin (n + 1) → ℝ) : n1 x = ∑ i, |x i| ∧ n2 x = √(∑ i, x i ^ 2) ∧ IsGreatest (Set.range fun i => |x i|) (ni x) := by
  refine ⟨rfl, rfl, exists_eq_ciSup_of_finite (f := fun i => |x i|), ?_⟩
  rintro _ ⟨i, rfl⟩; exact ni_ge x i

/-- Norme vektorja (1, −2).
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#norme-primer
besedilo: »*Preverba:* norme vektorja $(1, -2)$? ($3$, $\sqrt{5}$, $2$.)« -/
theorem norme_primer : n1 ![1, -2] = 3 ∧ n2 ![1, -2] = √5 ∧ ni ![1, -2] = 2 := by
  rw [v1, v2, vi]; norm_num

/-- Vsebovanost enotskih krogel.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#vcrtan
besedilo: »Romb je včrtan krogu, krog je včrtan kvadratu. To je slika neenakosti iz koraka 2« -/
theorem vcrtan : {x : Fin 2 → ℝ | n1 x ≤ 1} ⊆ {x | n2 x ≤ 1} ∧ {x : Fin 2 → ℝ | n2 x ≤ 1} ⊆ {x | ni x ≤ 1} :=
  ⟨fun x hx => (veriga x).2.1.trans hx, fun x hx => (veriga x).1.trans hx⟩

/-- Točka (0,6; 0,6) ni v enotski krogli ‖·‖₁.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#tocka
besedilo: »*Preverba:* ali točka $(0{,}6;\ 0{,}6)$ leži v enotski krogli norme $\|\cdot\|_1$? (Ne, $0{,}6 + 0{,}6 = 1{,}2 > 1$.)« -/
theorem tocka : n1 ![0.6, 0.6] = 0.6 + 0.6 ∧ (0.6 : ℝ) + 0.6 = 1.2 ∧ ¬ n1 ![0.6, 0.6] ≤ 1 := by
  rw [v1, abs_of_pos (by norm_num)]; norm_num

/-- Definicija konveksne množice se ujema z Mathlibovo.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#konveksna
besedilo: »**4. Konveksne množice.** Množica $K \subseteq V$ je **konveksna**, če za vsaka $x, y \in K$ cela daljica med njima leži v $K$:« -/
theorem konveksna {V : Type*} [AddCommGroup V] [Module ℝ V] (K : Set V) : (Konv K ↔ ∀ x ∈ K, ∀ y ∈ K, segment ℝ x y ⊆ K) ∧ (Konv K ↔ Convex ℝ K) := by
  have h : Konv K ↔ Convex ℝ K := by
    refine ⟨fun h x hx y hy a b ha hb hab => ?_, fun h x hx y hy t h0 h1 => h hx hy h0 (sub_nonneg.2 h1) (by ring)⟩
    have := h x hx y hy a ha (by linarith)
    rwa [show 1 - a = b by linarith] at this
  exact ⟨h.trans convex_iff_segment_subset, h⟩

example := (konveksna {x : ℝ | x = 0}).2

/-- Enotska krogla je konveksna.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#krogla-konveksna
besedilo: »Enotska krogla vsake norme je konveksna. Če $\|x\|, \|y\| \le 1$, potem« -/
theorem krogla_konveksna {V : Type*} [AddCommGroup V] [Module ℝ V] (N : V → ℝ) (hN : Norma N) : Konv {x | N x ≤ 1} := krogla hN

example := krogla_konveksna (n1 (n := 2)) (nor1 2)

/-- Ocena za točko na daljici.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#krogla-ocena
besedilo: »$$\|tx + (1-t)y\| \le t\|x\| + (1-t)\|y\| \le 1.$$« -/
theorem krogla_ocena {V : Type*} [AddCommGroup V] [Module ℝ V] (N : V → ℝ) (hN : Norma N) (x y : V) (t : ℝ) (h0 : 0 ≤ t) (h1 : t ≤ 1)
    (hx : N x ≤ 1) (hy : N y ≤ 1) : N (t • x + (1 - t) • y) ≤ t * N x + (1 - t) * N y ∧ t * N x + (1 - t) * N y ≤ 1 := by
  have h2 : t * N x ≤ t := mul_le_of_le_one_right h0 hx
  have h3 : (1 - t) * N y ≤ 1 - t := mul_le_of_le_one_right (sub_nonneg.2 h1) hy
  exact ⟨konv_n hN x y t h0 h1, by linarith⟩

example := krogla_ocena (n1 (n := 2)) (nor1 2) 0 0 0 le_rfl zero_le_one (by rw [((nor1 2).nic 0).2 rfl]; exact zero_le_one)
  (by rw [((nor1 2).nic 0).2 rfl]; exact zero_le_one)

/-- Presek poljubne družine konveksnih množic je konveksen; unija v splošnem ni.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#presek
besedilo: »Presek konveksnih množic je spet konveksen; unija pa v splošnem ni.« -/
theorem presek {V : Type*} [AddCommGroup V] [Module ℝ V] {ι : Type*} (K : ι → Set V) (h : ∀ i, Konv (K i)) : Konv (⋂ i, K i) ∧
    ∃ A B : Set ℝ, Konv A ∧ Konv B ∧ ¬ Konv (A ∪ B) := by
  refine ⟨fun x hx y hy t h0 h1 => Set.mem_iInter.2 fun i => h i x (Set.mem_iInter.1 hx i) y (Set.mem_iInter.1 hy i) t h0 h1, {0}, {1}, ?_, ?_, fun h => ?_⟩
  · rintro x rfl y rfl t - -; simp
  · rintro x rfl y rfl t - -; simp
  · have := h 0 (by simp) 1 (by simp) (1 / 2) (by norm_num) (by norm_num)
    norm_num at this

example := presek (fun i : Fin 2 => if i = 0 then {x : Fin 2 → ℝ | n1 x ≤ 1} else {x | ni x ≤ 1}) (fun i => by
  fin_cases i <;> simp [krogla (nor1 2), krogla (nori 2)])

/-- Pomožno: vsaka norma na ℝⁿ je zvezna.
pomozno -/
theorem zvezna {n : ℕ} {N : (Fin n → ℝ) → ℝ} (hN : Norma N) : Continuous N := by
  have h : ConvexOn ℝ Set.univ N := ⟨convex_univ, fun x _ y _ a b ha hb hab => by
    have := hN.tri (a • x) (b • y)
    rwa [hN.hom, hN.hom, abs_of_nonneg ha, abs_of_nonneg hb] at this⟩
  exact continuousOn_univ.1 (h.continuousOn isOpen_univ)

/-- Kroga s središčema a, b in polmeroma r, s sta konveksna; če sta disjunktna, njuna unija ni konveksna.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#unija
besedilo: »*Preverba:* je konveksna unija dveh disjunktnih krogov? (Ne, daljica med njima gre ven.)« -/
theorem unija (a b : Fin 2 → ℝ) (r s : ℝ) (hr : 0 ≤ r) (hs : 0 ≤ s)
    (h : Disjoint {x : Fin 2 → ℝ | n2 (x - a) ≤ r} {x : Fin 2 → ℝ | n2 (x - b) ≤ s}) :
    Konv {x : Fin 2 → ℝ | n2 (x - a) ≤ r} ∧ Konv {x : Fin 2 → ℝ | n2 (x - b) ≤ s} ∧
    ¬ Konv ({x : Fin 2 → ℝ | n2 (x - a) ≤ r} ∪ {x : Fin 2 → ℝ | n2 (x - b) ≤ s}) := by
  have k : ∀ (c : Fin 2 → ℝ) (q : ℝ), Konv {x : Fin 2 → ℝ | n2 (x - c) ≤ q} := by
    intro c q x hx y hy t h0 h1
    simp only [Set.mem_ofPred_eq] at hx hy ⊢
    have e : t • x + (1 - t) • y - c = t • (x - c) + (1 - t) • (y - c) := by module
    have := konv_n (nor2 2) (x - c) (y - c) t h0 h1
    rw [e]
    nlinarith [mul_le_mul_of_nonneg_left hx h0, mul_le_mul_of_nonneg_left hy (sub_nonneg.2 h1)]
  have z : ∀ (c : Fin 2 → ℝ) (q : ℝ), IsClosed {x : Fin 2 → ℝ | n2 (x - c) ≤ q} := fun c q =>
    isClosed_le ((zvezna (nor2 2)).comp (continuous_id.sub continuous_const)) continuous_const
  have o : ∀ (c : Fin 2 → ℝ) (q : ℝ), 0 ≤ q → c ∈ {x : Fin 2 → ℝ | n2 (x - c) ≤ q} := fun c q hq => by
    rw [Set.mem_ofPred_eq, sub_self, ((nor2 2).nic 0).2 rfl]; exact hq
  refine ⟨k a r, k b s, fun hU => ?_⟩
  have p := isPreconnected_closed_iff.1 ((konveksna _).2.1 hU).isPreconnected _ _ (z a r) (z b s) subset_rfl
    ⟨a, Or.inl (o a r hr), o a r hr⟩ ⟨b, Or.inr (o b s hs), o b s hs⟩
  obtain ⟨x, -, hx⟩ := p
  exact Set.disjoint_left.1 h hx.1 hx.2

/-- Pomožno: kroga s polmerom 1 okrog (2, 0) in (−2, 0) sta disjunktna.
pomozno -/
theorem kroga : Disjoint {x : Fin 2 → ℝ | n2 (x - ![2, 0]) ≤ 1} {x : Fin 2 → ℝ | n2 (x - ![-2, 0]) ≤ 1} := by
  rw [Set.disjoint_left]
  intro x hx hy
  have a := (ni_ge _ 0).trans ((veriga _).1.trans hx)
  have b := (ni_ge _ 0).trans ((veriga _).1.trans hy)
  simp [abs_le] at a b
  linarith [a.1, b.2]

example := unija (![2, 0]) (![-2, 0]) 1 1 zero_le_one zero_le_one kroga

/-- Pomožno: približek in trikotniška neenakost za izraz zvezde.
pomozno -/
theorem zvezda_p : |2 * √0.5 - 1.41| < 0.005 ∧
    ¬ ∀ x y : Fin 2 → ℝ, (√|(x + y) 0| + √|(x + y) 1|) ^ 2 ≤ (√|x 0| + √|x 1|) ^ 2 + (√|y 0| + √|y 1|) ^ 2 := by
  constructor
  · have h1 : (0.7071 : ℝ) < √0.5 := Real.lt_sqrt_of_sq_lt (by norm_num)
    have h2 : √0.5 < (0.7072 : ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
    rw [abs_lt]; constructor <;> linarith
  · intro h; have := h ![1, 0] ![0, 1]; norm_num at this

/-- Zvezda ni konveksna, zato izraz ni norma.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#zvezda
besedilo: »Ne. Točki $(1, 0)$ in $(0, 1)$ ležita v množici, razpolovišče $(0{,}5;\ 0{,}5)$ pa ne: $2\sqrt{0{,}5} \approx 1{,}41 > 1$. Množica ni konveksna, enotska krogla norme pa vedno je. Izraz krši trikotniško neenakost.« -/
theorem zvezda : ¬ Konv {x : Fin 2 → ℝ | √|x 0| + √|x 1| ≤ 1} ∧ (√0.5 + √0.5 = 2 * √0.5 ∧ (1 : ℝ) < 2 * √0.5 ∧ |2 * √0.5 - 1.41| < 0.005) ∧
    ¬ Norma (fun x : Fin 2 → ℝ => (√|x 0| + √|x 1|) ^ 2) ∧
    ¬ ∀ x y : Fin 2 → ℝ, (√|(x + y) 0| + √|(x + y) 1|) ^ 2 ≤ (√|x 0| + √|x 1|) ^ 2 + (√|y 0| + √|y 1|) ^ 2 := by
  have h5 : (1 : ℝ) < 2 * √0.5 := by
    have : (1 / 2 : ℝ) < √0.5 := Real.lt_sqrt_of_sq_lt (by norm_num)
    linarith
  refine ⟨fun h => ?_, ⟨by ring, h5, zvezda_p.1⟩, fun h => ?_, zvezda_p.2⟩
  · have := h ![1, 0] (by simp) ![0, 1] (by simp) 0.5 (by norm_num) (by norm_num)
    have h2 : √|(0.5 : ℝ)| + √|(0.5 : ℝ)| ≤ 1 := by
      have e : (0.5 : ℝ) • (![1, 0] : Fin 2 → ℝ) + (1 - 0.5 : ℝ) • ![0, 1] = ![0.5, 0.5] := by ext i; fin_cases i <;> norm_num
      rw [e] at this; exact this
    rw [abs_of_pos (by norm_num)] at h2; linarith
  · have := h.tri ![1, 0] ![0, 1]
    norm_num at this

/-- Pomožno: maksimum v definiciji inducirane norme je dosežen; poljubni normi na ℝⁿ⁺¹ sta primerljivi.
pomozno -/
theorem obstoj {n : ℕ} (N K : (Fin (n + 1) → ℝ) → ℝ) (hN : Norma N) (hK : Norma K) (A : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ) :
    (∃ c, Ind N A c) ∧ ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ x, c * N x ≤ K x ∧ K x ≤ C * N x := by
  have ne : ∀ x ∈ Metric.sphere (0 : Fin (n + 1) → ℝ) 1, x ≠ 0 := fun x hx => ne_zero_of_mem_unit_sphere ⟨x, hx⟩
  have hS : (Metric.sphere (0 : Fin (n + 1) → ℝ) 1).Nonempty := NormedSpace.sphere_nonempty.2 zero_le_one
  have kc : ∀ {f : (Fin (n + 1) → ℝ) → ℝ}, Continuous f → ContinuousOn (fun x => f x / N x) (Metric.sphere 0 1) := fun hf =>
    hf.continuousOn.div (zvezna hN).continuousOn fun x hx => (npoz hN (ne x hx)).ne'
  have raz : ∀ x : Fin (n + 1) → ℝ, x ≠ 0 → (‖x‖⁻¹ • x) ∈ Metric.sphere (0 : Fin (n + 1) → ℝ) 1 := fun x hx => by
    simp [norm_smul, inv_mul_cancel₀ (norm_ne_zero_iff.2 hx)]
  have hh : ∀ (L : (Fin (n + 1) → ℝ) → ℝ), Norma L → ∀ (B : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ) x, x ≠ 0 →
      L (B *ᵥ (‖x‖⁻¹ • x)) / N (‖x‖⁻¹ • x) = L (B *ᵥ x) / N x := fun L hL B x hx => by
    have : |‖x‖⁻¹| ≠ 0 := abs_ne_zero.2 (inv_ne_zero (norm_ne_zero_iff.2 hx))
    rw [Matrix.mulVec_smul, hL.hom, hN.hom, mul_div_mul_left _ _ this]
  constructor
  · obtain ⟨u, hu, m⟩ := (isCompact_sphere _ _).exists_isMaxOn hS (kc ((zvezna hN).comp (continuous_const.matrix_mulVec continuous_id : Continuous fun x => A *ᵥ x)))
    refine ⟨N (A *ᵥ u) / N u, ⟨u, ne u hu, rfl⟩, ?_⟩
    rintro r ⟨x, hx, rfl⟩
    rw [← hh N hN A x hx]; exact m (raz x hx)
  · obtain ⟨u, hu, m⟩ := (isCompact_sphere _ _).exists_isMaxOn hS (kc (zvezna hK))
    obtain ⟨v, hv, m'⟩ := (isCompact_sphere _ _).exists_isMinOn hS (kc (zvezna hK))
    refine ⟨K v / N v, K u / N u, div_pos (npoz hK (ne v hv)) (npoz hN (ne v hv)), div_pos (npoz hK (ne u hu)) (npoz hN (ne u hu)), fun x => ?_⟩
    rcases eq_or_ne x 0 with rfl | hx
    · rw [(hN.nic 0).2 rfl, (hK.nic 0).2 rfl]; simp
    · have e := hh K hK 1 x hx
      simp only [Matrix.one_mulVec] at e
      have a : K (‖x‖⁻¹ • x) / N (‖x‖⁻¹ • x) ≤ K u / N u := m (raz x hx)
      have b : K v / N v ≤ K (‖x‖⁻¹ • x) / N (‖x‖⁻¹ • x) := m' (raz x hx)
      rw [e] at a b
      exact ⟨(le_div_iff₀ (npoz hN hx)).1 b, (div_le_iff₀ (npoz hN hx)).1 a⟩

/-- Največje razmerje ‖Ax‖/‖x‖ obstaja za vsako normo na ℝⁿ, n ≥ 1, in eno samo število c je inducirana norma.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#inducirana-obstoj
besedilo: »$$\|A\| = \max_{x \ne 0} \frac{\|Ax\|}{\|x\|}.$$« -/
theorem inducirana_obstoj {n : ℕ} (N : (Fin (n + 1) → ℝ) → ℝ) (hN : Norma N) (A : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ) :
    ∃! c, IsGreatest {r | ∃ x : Fin (n + 1) → ℝ, x ≠ 0 ∧ r = N (A *ᵥ x) / N x} c := by
  obtain ⟨c, hc⟩ := (obstoj N N hN hN A).1
  exact ⟨c, hc, fun d hd => IsGreatest.unique hd hc⟩

example := inducirana_obstoj (n1 (n := 2)) (nor1 2) (!![3, 0; 4, 5])

/-- Inducirana norma in osnovna ocena.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#inducirana
besedilo: »Zato vedno $\|Ax\| \le \|A\|\,\|x\|$« -/
theorem inducirana {n : ℕ} (N : (Fin n → ℝ) → ℝ) (hN : Norma N) (A : Matrix (Fin n) (Fin n) ℝ) (c : ℝ) (h : Ind N A c) (x : Fin n → ℝ) :
    N (A *ᵥ x) ≤ c * N x := ind_oc hN h x

/-- Pomožno: identiteta ima normo 1.
pomozno -/
theorem ind_id {n : ℕ} (N : (Fin (n + 1) → ℝ) → ℝ) (hN : Norma N) : Ind N 1 1 :=
  ind_iz hN (fun x => by rw [Matrix.one_mulVec, one_mul]) (Pi.single 0 1) (by simp) (by rw [Matrix.one_mulVec, one_mul])

example := inducirana (n1 (n := 1)) (nor1 1) 1 1 (ind_id _ (nor1 1)) 0

/-- Norma ‖A‖₁ po stolpcih.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#stolpci-norma
besedilo: »$\|A\|_1$ = največja vsota absolutnih vrednosti v **stolpcu**,« -/
theorem stolpci_norma {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (c : ℝ) (h : IsGreatest (Set.range fun j => ∑ i, |A i j|) c) : Ind n1 A c := ind1 h

/-- Norma ‖A‖_∞ po vrsticah.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#vrstice-norma
besedilo: »$\|A\|_\infty$ = največja vsota absolutnih vrednosti v **vrstici**,« -/
theorem vrstice_norma {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (c : ℝ) (h : IsGreatest (Set.range fun i => ∑ j, |A i j|) c) : Ind ni A c := indi h

/-- Pomožno: največja izmed dveh vrednosti.
pomozno -/
theorem gr2 (f : Fin 2 → ℝ) (c : ℝ) (h : max (f 0) (f 1) = c) : IsGreatest (Set.range f) c := by
  subst h
  constructor
  · rcases max_choice (f 0) (f 1) with h | h <;> rw [h]
    · exact ⟨0, rfl⟩
    · exact ⟨1, rfl⟩
  · rintro _ ⟨i, rfl⟩
    fin_cases i
    · exact le_max_left _ _
    · exact le_max_right _ _

example := stolpci_norma (!![3, 0; 4, 5]) 7 (gr2 _ _ (by simp [Fin.sum_univ_succ]; norm_num))
example := vrstice_norma (!![3, 0; 4, 5]) 9 (gr2 _ _ (by simp [Fin.sum_univ_succ]; norm_num))

/-- Norma ‖A‖₂ iz lastne vrednosti.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#spektralna-norma
besedilo: »$\|A\|_2 = \sqrt{\lambda_{\max}(A^{\mathsf T}A)}$.« -/
theorem spektralna_norma {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (m : ℝ) (h : IsGreatest {l | LV (Aᵀ * A) l} m) : Ind n2 A √m := ind2 h

/-- Pomožno: identiteta ima največjo lastno vrednost 1.
pomozno -/
theorem gr_id : IsGreatest {l | LV ((1 : Matrix (Fin 1) (Fin 1) ℝ)ᵀ * 1) l} 1 := by
  refine ⟨⟨1, one_ne_zero, by simp⟩, ?_⟩
  rintro l ⟨v, hv, h⟩
  rw [Matrix.transpose_one, mul_one, Matrix.one_mulVec] at h
  exact (smul_left_injective ℝ hv (show l • v = (1 : ℝ) • v by rw [← h, one_smul])).le

example := spektralna_norma 1 1 gr_id

/-- AᵀA je simetrična in pozitivno semidefinitna.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#ata-semidefinitna
besedilo: »Pri $\|A\|_2$ pomaga spektralni izrek: $A^{\mathsf T}A$ je simetrična in pozitivno semidefinitna, zato ima nenegativne lastne vrednosti« -/
theorem ata_semidefinitna {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : (Aᵀ * A)ᵀ = Aᵀ * A ∧ (∀ x : Fin n → ℝ, 0 ≤ x ⬝ᵥ ((Aᵀ * A) *ᵥ x)) ∧
    ∀ l, LV (Aᵀ * A) l → 0 ≤ l :=
  ⟨by rw [Matrix.transpose_mul, Matrix.transpose_transpose], fun x => by rw [← ax2]; exact dp_poz _, ata A⟩

example := (ata_semidefinitna (1 : Matrix (Fin 1) (Fin 1) ℝ)).2.2 1 gr_id.1

/-- Norma identitete.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#identiteta
besedilo: »*Preverba:* $\|I\|$ za katerokoli inducirano normo? ($1$, saj $\|Ix\| = \|x\|$.)« -/
theorem identiteta {n : ℕ} (N : (Fin (n + 1) → ℝ) → ℝ) (hN : Norma N) : Ind N 1 1 ∧ ∀ x, N ((1 : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ) *ᵥ x) = N x :=
  ⟨ind_id N hN, fun x => by rw [Matrix.one_mulVec]⟩

example := identiteta (n1 (n := 2)) (nor1 2)

/-- Linearne in splošne izometrije.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#izometrije
besedilo: »Linearna preslikava $x \mapsto Qx$ je izometrija natanko tedaj, ko je $Q$ ortogonalna, $Q^{\mathsf T}Q = I$. Potem $\det Q = \pm 1$. Vsaka izometrija prostora $\mathbb{R}^n$ je oblike $f(x) = Qx + b$: ortogonalni del in premik.« -/
theorem izometrije {n : ℕ} (Q : Matrix (Fin n) (Fin n) ℝ) (f : (Fin n → ℝ) → (Fin n → ℝ)) : (Izo (fun x => Q *ᵥ x) ↔ Qᵀ * Q = 1) ∧
    (Qᵀ * Q = 1 → Q.det = 1 ∨ Q.det = -1) ∧
    (Izo f ↔ ∃ (R : Matrix (Fin n) (Fin n) ℝ) (b : Fin n → ℝ), Rᵀ * R = 1 ∧ f = fun x => R *ᵥ x + b) := ⟨izo_lin Q, det_ort, izo f⟩

example := (izometrije (1 : Matrix (Fin 2) (Fin 2) ℝ) id).2.1 (by simp)

/-- Izometrije ravnine: rotacija ali zrcaljenje čez premico s kotom φ/2.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#ravnina
besedilo: »V $\mathbb{R}^2$: $\det Q = 1$ je **rotacija** za kot $\varphi$, $\det Q = -1$ je **zrcaljenje** čez premico skozi izhodišče.« -/
theorem ravnina (Q : Matrix (Fin 2) (Fin 2) ℝ) (h : Qᵀ * Q = 1) : (Q.det = 1 → ∃ φ, Q = Ro φ) ∧
    (Q.det = -1 → ∃ a, Q *ᵥ ![Real.cos a, Real.sin a] = ![Real.cos a, Real.sin a] ∧
      Q *ᵥ ![-Real.sin a, Real.cos a] = -![-Real.sin a, Real.cos a]) := by
  refine ⟨(ort2 h).1, fun hd => ?_⟩
  obtain ⟨φ, rfl⟩ := (ort2 h).2 hd
  refine ⟨φ / 2, ?_⟩
  have h1 : Real.cos φ = 2 * Real.cos (φ / 2) ^ 2 - 1 := by rw [← Real.cos_two_mul]; congr 1; ring
  have h2 : Real.sin φ = 2 * Real.sin (φ / 2) * Real.cos (φ / 2) := by rw [← Real.sin_two_mul]; congr 1; ring
  have h3 := Real.sin_sq_add_cos_sq (φ / 2)
  rw [mv2, mv2, h1, h2]
  constructor
  · rw [en2]; constructor
    · linear_combination (2 * Real.cos (φ / 2)) * h3
    · ring
  · rw [show -![-Real.sin (φ / 2), Real.cos (φ / 2)] = ![Real.sin (φ / 2), -Real.cos (φ / 2)] by simp, en2]; constructor
    · ring
    · linear_combination (-2 * Real.cos (φ / 2)) * h3

example := ravnina (1 : Matrix (Fin 2) (Fin 2) ℝ) (by simp)



/-- Pomožno: sled in os matrike P · R3 φ · Pᵀ.
pomozno -/
theorem sled_p (Q P : Matrix (Fin 3) (Fin 3) ℝ) (φ : ℝ) (hP : Pᵀ * P = 1) (hQ : Q = P * R3 φ * Pᵀ) : Q.trace = 1 + 2 * Real.cos φ ∧
    Q *ᵥ P.col 2 = P.col 2 := by
  constructor
  · rw [hQ, Matrix.trace_mul_comm, ← Matrix.mul_assoc, hP, Matrix.one_mul, R3]; simp [Matrix.trace, Fin.sum_univ_succ]; ring
  · have h : P.col 2 = P *ᵥ Pi.single 2 1 := (Matrix.mulVec_single_one P 2).symm
    rw [hQ, h, Matrix.mulVec_mulVec, Matrix.mul_assoc, hP, Matrix.mul_one, ← Matrix.mulVec_mulVec]
    congr 1
    ext i; fin_cases i <;> simp [R3]

/-- Pomožno: rotacija v bazi, katere tretji vektor je os.
pomozno -/
theorem rot {Q : Matrix (Fin 3) (Fin 3) ℝ} (h : Qᵀ * Q = 1) (hd : Q.det = 1) (v : Fin 3 → ℝ) (hv : v ≠ 0) (e : Q *ᵥ v = v) :
    ∃ (P : Matrix (Fin 3) (Fin 3) ℝ) (φ : ℝ), Pᵀ * P = 1 ∧ P.col 2 = (1 / n2 v) • v ∧ Q = P * R3 φ * Pᵀ := by
  have hp : 0 < n2 v := npoz (nor2 3) hv
  set w : Fin 3 → ℝ := (1 / n2 v) • v with hw
  have hn : ‖WithLp.toLp 2 w‖ = 1 := by
    rw [← n2_ev, hw, (nor2 3).hom, abs_of_pos (by positivity)]; field_simp
  have ho : Orthonormal ℝ (({2} : Set (Fin 3)).domRestrict (fun _ : Fin 3 => WithLp.toLp 2 w)) := by
    constructor
    · intro i; exact hn
    · intro i j hij; exact absurd (Subsingleton.elim i j) hij
  obtain ⟨b, hb⟩ := ho.exists_orthonormalBasis_extension_of_card_eq (by simp)
  let P : Matrix (Fin 3) (Fin 3) ℝ := Matrix.of fun i j => b j i
  have hP : Pᵀ * P = 1 := by
    ext i j
    have := orthonormal_iff_ite.1 b.orthonormal i j
    rw [Matrix.one_apply, ← this, Matrix.mul_apply, PiLp.inner_apply]
    exact Finset.sum_congr rfl fun k _ => by simp [P, mul_comm]
  have hP' : P * Pᵀ = 1 := mul_eq_one_comm.1 hP
  have hc : P.col 2 = w := by
    funext i; simp only [P, Matrix.col_apply, Matrix.of_apply, hb 2 rfl]
  have hw1 : Q *ᵥ w = w := by rw [hw, Matrix.mulVec_smul, e]
  let N := Pᵀ * Q * P
  have hN : Nᵀ * N = 1 := by
    simp only [N, Matrix.transpose_mul, Matrix.transpose_transpose]
    calc Pᵀ * (Qᵀ * P) * (Pᵀ * Q * P) = Pᵀ * (Qᵀ * (P * Pᵀ) * Q) * P := by simp only [Matrix.mul_assoc]
      _ = 1 := by rw [hP', Matrix.mul_one, h, Matrix.mul_one, hP]
  have hN' : N * Nᵀ = 1 := mul_eq_one_comm.1 hN
  have hNd : N.det = 1 := by
    have := congrArg Matrix.det hP
    rw [Matrix.det_mul, Matrix.det_one] at this
    simp only [N, Matrix.det_mul, hd, mul_one, this]
  have h2 : ∀ i, N i 2 = (1 : Matrix (Fin 3) (Fin 3) ℝ) i 2 := by
    intro i
    have a : N *ᵥ Pi.single 2 1 = Pi.single 2 1 := by
      have b1 : P *ᵥ Pi.single 2 1 = w := by rw [Matrix.mulVec_single_one]; exact hc
      simp only [N, ← Matrix.mulVec_mulVec]
      rw [b1, hw1, ← b1, Matrix.mulVec_mulVec, hP, Matrix.one_mulVec]
    have := congrFun a i
    rw [Matrix.mulVec_single_one] at this
    simpa [Matrix.one_apply, Pi.single_apply] using this
  have x0 := h2 0; have x1 := h2 1; have x2 := h2 2
  simp at x0 x1 x2
  have y := congrFun (congrFun hN' 2) 2
  simp [Matrix.mul_apply, Fin.sum_univ_three, x2] at y
  have y0 : N 2 0 = 0 := by nlinarith [sq_nonneg (N 2 0), sq_nonneg (N 2 1)]
  have y1 : N 2 1 = 0 := by nlinarith [sq_nonneg (N 2 0), sq_nonneg (N 2 1)]
  have z0 := congrFun (congrFun hN 0) 0
  have z1 := congrFun (congrFun hN 1) 1
  simp [Matrix.mul_apply, Fin.sum_univ_three, y0, y1] at z0 z1
  rw [Matrix.det_fin_three, x0, x1, x2, y0, y1] at hNd
  have q : (N 0 0 - N 1 1) ^ 2 + (N 0 1 + N 1 0) ^ 2 = 0 := by nlinarith
  have q1 : N 1 1 = N 0 0 := by nlinarith [sq_nonneg (N 0 0 - N 1 1), sq_nonneg (N 0 1 + N 1 0)]
  have q2 : N 0 1 = -N 1 0 := by nlinarith [sq_nonneg (N 0 0 - N 1 1), sq_nonneg (N 0 1 + N 1 0)]
  obtain ⟨φ, f1, f2⟩ := kot (c := N 0 0) (s := N 1 0) (by nlinarith)
  refine ⟨P, φ, hP, hc, ?_⟩
  have hR : N = R3 φ := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [R3, x0, x1, x2, y0, y1, q1, q2, f1, f2]
  rw [← hR]
  calc Q = (P * Pᵀ) * Q * (P * Pᵀ) := by rw [hP', Matrix.one_mul, Matrix.mul_one]
    _ = _ := by simp only [N, Matrix.mul_assoc]

/-- Izometrije prostora: zasuk okrog osi P.col 2, pri det = −1 sestavljen z zrcaljenjem čez ravnino, pravokotno na os.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#prostor
besedilo: »V $\mathbb{R}^3$: $\det Q = 1$ je **rotacija okrog osi**, $\det Q = -1$ je rotacija, sestavljena z zrcaljenjem čez ravnino, pravokotno na os.« -/
theorem prostor (Q : Matrix (Fin 3) (Fin 3) ℝ) (h : Qᵀ * Q = 1) :
    (Q.det = 1 → ∃ (P : Matrix (Fin 3) (Fin 3) ℝ) (φ : ℝ), Pᵀ * P = 1 ∧ Q = P * R3 φ * Pᵀ ∧ Q *ᵥ P.col 2 = P.col 2 ∧
      Q.trace = 1 + 2 * Real.cos φ) ∧
    (Q.det = -1 → ∃ (P : Matrix (Fin 3) (Fin 3) ℝ) (φ : ℝ), Pᵀ * P = 1 ∧ Q = P * (R3 φ * diagonal ![1, 1, -1]) * Pᵀ) := by
  constructor
  · intro hd
    obtain ⟨v, hv, e⟩ := os3 h hd
    rw [one_smul] at e
    obtain ⟨P, φ, hP, -, hQ⟩ := rot h hd v hv e
    exact ⟨P, φ, hP, hQ, (sled_p Q P φ hP hQ).2, (sled_p Q P φ hP hQ).1⟩
  · intro hd
    have h' : (-Q)ᵀ * (-Q) = 1 := by rw [Matrix.transpose_neg, neg_mul_neg, h]
    have hd' : (-Q).det = 1 := by rw [Matrix.det_neg, hd]; norm_num
    obtain ⟨v, hv, e⟩ := os3 h' hd'
    rw [one_smul] at e
    obtain ⟨P, φ, hP, -, hQ⟩ := rot h' hd' v hv e
    refine ⟨P, φ + Real.pi, hP, ?_⟩
    have : R3 (φ + Real.pi) * diagonal ![1, 1, -1] = -R3 φ := by
      ext i j; fin_cases i <;> fin_cases j <;> simp [R3, Matrix.mul_apply, Fin.sum_univ_three, Real.cos_add_pi, Real.sin_add_pi]
    rw [this, Matrix.mul_neg, Matrix.neg_mul, ← hQ, neg_neg]

example := (prostor (diagonal ![1, 1, -1]) (by rw [Matrix.diagonal_transpose, Matrix.diagonal_mul_diagonal, ← Matrix.diagonal_one]; congr 1; ext i; fin_cases i <;> simp)).2
  (by simp [Matrix.det_diagonal, Fin.prod_univ_succ])

/-- Os in kot vsake rotacije prostora; formula s sledjo velja za vsak zapis z osjo.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#sled
besedilo: »Os rotacije je premica v smeri lastnega vektorja za lastno vrednost $1$. Kot $\varphi$ dobiš iz sledi: $\operatorname{sl} Q = 1 + 2\cos\varphi$.« -/
theorem sled (Q : Matrix (Fin 3) (Fin 3) ℝ) (h : Qᵀ * Q = 1) (hd : Q.det = 1) : (∃ v, v ≠ 0 ∧ Q *ᵥ v = v) ∧
    (∀ v, v ≠ 0 → Q *ᵥ v = v → ∃ (P : Matrix (Fin 3) (Fin 3) ℝ) (φ : ℝ), Pᵀ * P = 1 ∧ P.col 2 = (1 / n2 v) • v ∧ Q = P * R3 φ * Pᵀ) ∧
    ∀ (P : Matrix (Fin 3) (Fin 3) ℝ) (φ : ℝ), Pᵀ * P = 1 → Q = P * R3 φ * Pᵀ → Q.trace = 1 + 2 * Real.cos φ ∧ Q *ᵥ P.col 2 = P.col 2 := by
  refine ⟨?_, rot h hd, sled_p Q⟩
  obtain ⟨v, hv, e⟩ := os3 h hd
  exact ⟨v, hv, by rw [e, one_smul]⟩

open scoped ComplexOrder in
/-- Pomožno: kompleksne lastne vrednosti ortogonalne matrike.
pomozno -/
theorem os_kompl {n : ℕ} (Q : Matrix (Fin n) (Fin n) ℝ) (h : Qᵀ * Q = 1) (z : ℂ) (w : Fin n → ℂ) (hw : w ≠ 0)
    (e : Q.map Complex.ofReal *ᵥ w = z • w) : ‖z‖ = 1 ∧ Q.map Complex.ofReal *ᵥ star w = star z • star w := by
  have h1 : (Q.map Complex.ofReal)ᴴ = (Q.map Complex.ofReal)ᵀ := by ext i j; simp
  have h2 : (Q.map Complex.ofReal)ᴴ * Q.map Complex.ofReal = 1 := by
    rw [h1, ← Matrix.map_one Complex.ofReal (by simp) (by simp), ← h]
    ext i j; simp [Matrix.mul_apply]
  constructor
  · have a : star (Q.map Complex.ofReal *ᵥ w) ⬝ᵥ (Q.map Complex.ofReal *ᵥ w) = star w ⬝ᵥ w := by
      rw [Matrix.star_mulVec, ← Matrix.dotProduct_mulVec, Matrix.mulVec_mulVec, h2, Matrix.one_mulVec]
    rw [e, star_smul, smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul, ← mul_assoc] at a
    have hn : star w ⬝ᵥ w ≠ 0 := by rwa [Ne, dotProduct_star_self_eq_zero]
    have b : star z * z = 1 := mul_right_cancel₀ hn (by rw [a, one_mul])
    have c := congrArg norm b
    rw [norm_mul, norm_star, norm_one] at c
    nlinarith [norm_nonneg z]
  · have := congrArg star e
    rw [star_smul] at this
    rw [← this]
    funext i; simp [Matrix.mulVec, dotProduct]

/-- Vsaka rotacija prostora ima os.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#os
besedilo: »Karakteristični polinom ima stopnjo $3$, zato ima realno ničlo. Lastne vrednosti ortogonalne matrike imajo absolutno vrednost $1$; nerealne nastopajo v konjugiranem paru s produktom $1$. Produkt vseh je $\det Q = 1$, zato je realna lastna vrednost $1$ (ali pa so vse tri realne in je vsaj ena enaka $1$). Njen lastni vektor je os.« -/
theorem os (Q : Matrix (Fin 3) (Fin 3) ℝ) (h : Qᵀ * Q = 1) (hd : Q.det = 1) : Q.charpoly.natDegree = 3 ∧ (∀ l, LV Q l → |l| = 1) ∧
    (∀ (z : ℂ) (w : Fin 3 → ℂ), w ≠ 0 → Q.map Complex.ofReal *ᵥ w = z • w →
      ‖z‖ = 1 ∧ Q.map Complex.ofReal *ᵥ star w = star z • star w ∧ z * star z = 1) ∧
    (Q.map Complex.ofReal).charpoly.roots.prod = 1 ∧ ∃ v : Fin 3 → ℝ, v ≠ 0 ∧ Q *ᵥ v = v := by
  refine ⟨by rw [Matrix.charpoly_natDegree_eq_dim, Fintype.card_fin], ?_, fun z w hw e => ?_, ?_, ?_⟩
  · rintro l ⟨v, hv, hl⟩
    have := ohr h v v
    rw [hl, dotProduct_smul, smul_dotProduct, smul_eq_mul, smul_eq_mul, ← mul_assoc] at this
    have h2 := mul_right_cancel₀ (dpos hv).ne' (this.trans (one_mul _).symm)
    rcases mul_self_eq_one_iff.1 h2 with h3 | h3 <;> rw [h3] <;> simp
  · have k := os_kompl Q h z w hw e
    refine ⟨k.1, k.2, ?_⟩
    rw [Complex.star_def, Complex.mul_conj, Complex.normSq_eq_norm_sq, k.1]; norm_num
  · rw [← Matrix.det_eq_prod_roots_charpoly]
    have := (Complex.ofRealHom.map_det Q).symm
    rw [hd, map_one] at this
    exact this
  · obtain ⟨v, hv, h1⟩ := os3 h hd
    exact ⟨v, hv, by rw [h1, one_smul]⟩


/-- Premik je izometrija, linearna preslikava pa ne.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#premik
besedilo: »*Preverba:* ali je premik $x \mapsto x + b$, $b \ne 0$, linearna izometrija? (Izometrija da, linearna ne: izhodišča ne ohrani.)« -/
theorem premik {n : ℕ} (b : Fin n → ℝ) (hb : b ≠ 0) : Izo (fun x => x + b) ∧ (fun x : Fin n → ℝ => x + b) 0 ≠ 0 ∧
    ¬ IsLinearMap ℝ (fun x : Fin n → ℝ => x + b) := by
  refine ⟨(izo _).2 ⟨1, b, by simp, by simp⟩, by simpa using hb, fun h => hb ?_⟩
  have := h.map_zero
  simpa using this

example := premik (![(1 : ℝ)]) (by simp)

/-! ## Primeri -/

/-- Pomožno: norme vektorja d.
pomozno -/
theorem d_n : n1 ![3, -4, 12] = 19 ∧ n2 ![3, -4, 12] = 13 ∧ ni ![3, -4, 12] = 12 := by
  refine ⟨by rw [v1']; norm_num, ?_, le_antisymm (ni_le _ _ (by norm_num) fun i => ?_) ?_⟩
  · rw [v2', show (3 : ℝ) ^ 2 + (-4) ^ 2 + 12 ^ 2 = 13 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · fin_cases i <;> simp <;> norm_num
  · have := ni_ge ![3, -4, 12] 2
    simpa using this

/-- Primer 1, formule.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#p1-formule
besedilo: »$\|d\|_1 = \sum |d_i|$, $\quad \|d\|_2 = \sqrt{\sum d_i^2}$, $\quad \|d\|_\infty = \max |d_i|$« -/
theorem p1_formule {n : ℕ} (d : Fin (n + 1) → ℝ) : n1 d = ∑ i, |d i| ∧ n2 d = √(∑ i, d i ^ 2) ∧ IsGreatest (Set.range fun i => |d i|) (ni d) := by
  refine ⟨rfl, rfl, exists_eq_ciSup_of_finite (f := fun i => |d i|), ?_⟩
  rintro _ ⟨i, rfl⟩; exact ni_ge d i

/-- Primer 1, korak 1.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#p1-1
besedilo: »$\|d\|_1 = 3 + 4 + 12 = 19\,\mathrm{km}$: toliko bi sonda preletela s popravki po eni osi naenkrat.« -/
theorem p1_1 : n1 ![3, -4, 12] = 3 + 4 + 12 ∧ (3 : ℝ) + 4 + 12 = 19 := ⟨by rw [d_n.1]; norm_num, by norm_num⟩

/-- Primer 1, korak 2.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#p1-2
besedilo: »$\|d\|_2 = \sqrt{9 + 16 + 144} = \sqrt{169} = 13\,\mathrm{km}$: dolžina ravne poti.« -/
theorem p1_2 : n2 ![3, -4, 12] = √(9 + 16 + 144) ∧ (9 : ℝ) + 16 + 144 = 169 ∧ √169 = 13 := by
  have h : √(169 : ℝ) = 13 := by rw [show (169 : ℝ) = 13 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  exact ⟨by rw [v2']; norm_num, by norm_num, h⟩

/-- Primer 1, korak 3.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#p1-3
besedilo: »$\|d\|_\infty = 12\,\mathrm{km}$: največji odmik v eni sami smeri.« -/
theorem p1_3 : ni ![3, -4, 12] = 12 := d_n.2.2

/-- Primer 1, korak 4.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#p1-4
besedilo: »Preverba: $12 \le 13 \le 19$, kot zahteva neenakost med normami.« -/
theorem p1_4 : ni ![3, -4, 12] ≤ n2 ![3, -4, 12] ∧ n2 ![3, -4, 12] ≤ n1 ![3, -4, 12] ∧ (12 : ℝ) ≤ 13 ∧ (13 : ℝ) ≤ 19 :=
  ⟨(veriga _).1, (veriga _).2.1, by norm_num, by norm_num⟩

/-- Primer 1, odgovor.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#p1-5
besedilo: »Odgovor: norme so $19\,\mathrm{km}$, $13\,\mathrm{km}$ in $12\,\mathrm{km}$.« -/
theorem p1_5 : n1 ![3, -4, 12] = 19 ∧ n2 ![3, -4, 12] = 13 ∧ ni ![3, -4, 12] = 12 := d_n

/-- Pomožno: norme matrike (3, 0; 4, 5).
pomozno -/
theorem a_n : Ind n1 !![3, 0; 4, 5] 7 ∧ Ind ni !![3, 0; 4, 5] 9 ∧
    (!![3, 0; 4, 5]ᵀ * !![3, 0; 4, 5] : Matrix (Fin 2) (Fin 2) ℝ) = !![25, 20; 20, 25] ∧
    (∀ l, LV !![25, 20; 20, 25] l ↔ l = 45 ∨ l = 5) ∧ Ind n2 !![3, 0; 4, 5] √45 := by
  have h : (!![3, 0; 4, 5]ᵀ * !![3, 0; 4, 5] : Matrix (Fin 2) (Fin 2) ℝ) = !![25, 20; 20, 25] := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_succ] <;> norm_num
  have h2 := lv2 25 20 20 25 45 5 (by norm_num) (by norm_num)
  refine ⟨ind1 (gr2 _ _ (by simp [Fin.sum_univ_succ]; norm_num)), indi (gr2 _ _ (by simp [Fin.sum_univ_succ]; norm_num)), h, h2, ind2 ?_⟩
  rw [h]
  refine ⟨(h2 45).2 (Or.inl rfl), fun l hl => ?_⟩
  rcases (h2 l).1 hl with rfl | rfl <;> norm_num

/-- Primer 2, formuli.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#p2-formula
besedilo: »$\|A\|_2 = \sqrt{\lambda_{\max}(A^{\mathsf T}A)}$, $\quad \|Ae\|_2 \le \|A\|_2\,\|e\|_2$« -/
theorem p2_formula {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (m : ℝ) (h : IsGreatest {l | LV (Aᵀ * A) l} m) (e : Fin n → ℝ) :
    Ind n2 A √m ∧ n2 (A *ᵥ e) ≤ √m * n2 e := ⟨ind2 h, ind_oc (nor2 n) (ind2 h) e⟩

example := p2_formula 1 1 gr_id 0

/-- Primer 2, korak 1.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#p2-1
besedilo: »Vsote po stolpcih: $3 + 4 = 7$ in $0 + 5 = 5$, zato $\|A\|_1 = 7$.« -/
theorem p2_1 : (3 : ℝ) + 4 = 7 ∧ (0 : ℝ) + 5 = 5 ∧ Ind n1 !![3, 0; 4, 5] 7 := ⟨by norm_num, by norm_num, a_n.1⟩

/-- Primer 2, korak 2.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#p2-2
besedilo: »Vsote po vrsticah: $3$ in $4 + 5 = 9$, zato $\|A\|_\infty = 9$.« -/
theorem p2_2 : (4 : ℝ) + 5 = 9 ∧ Ind ni !![3, 0; 4, 5] 9 := ⟨by norm_num, a_n.2.1⟩

/-- Primer 2, korak 3.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#p2-3
besedilo: »$A^{\mathsf T}A = \begin{pmatrix} 25 & 20 \\ 20 & 25 \end{pmatrix}$; lastni vrednosti sta $25 \pm 20$, torej $45$ in $5$.« -/
theorem p2_3 : (!![3, 0; 4, 5]ᵀ * !![3, 0; 4, 5] : Matrix (Fin 2) (Fin 2) ℝ) = !![25, 20; 20, 25] ∧
    (∀ l, LV !![25, 20; 20, 25] l ↔ l = 45 ∨ l = 5) ∧ (25 : ℝ) + 20 = 45 ∧ (25 : ℝ) - 20 = 5 := ⟨a_n.2.2.1, a_n.2.2.2.1, by norm_num, by norm_num⟩

/-- Pomožno: približek √45.
pomozno -/
theorem k45 : 6.705 < √45 ∧ √45 < 6.715 :=
  ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩

/-- Primer 2, korak 4.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#p2-4
besedilo: »$\|A\|_2 = \sqrt{45} \approx 6{,}71$. Doseže se pri $x = (1, 1)$: $Ax = (3, 9)$, $\dfrac{\|Ax\|_2}{\|x\|_2} = \dfrac{\sqrt{90}}{\sqrt{2}} = \sqrt{45}$.« -/
theorem p2_4 : Ind n2 !![3, 0; 4, 5] √45 ∧ (6.705 < √45 ∧ √45 < 6.715) ∧ !![3, 0; 4, 5] *ᵥ ![1, 1] = ![(3 : ℝ), 9] ∧
    n2 ![3, 9] / n2 ![1, 1] = √90 / √2 ∧ √90 / √2 = √45 := by
  refine ⟨a_n.2.2.2.2, k45, by rw [mv2]; norm_num, by rw [v2, v2]; norm_num, ?_⟩
  rw [← Real.sqrt_div (by norm_num)]; norm_num

/-- Primer 2, korak 5.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#p2-5
besedilo: »Meja: $\|Ae\|_2 \le 6{,}71 \cdot 0{,}1 \approx 0{,}67$ kotne sekunde.« -/
theorem p2_5 (e : Fin 2 → ℝ) (he : n2 e ≤ 0.1) : n2 (!![3, 0; 4, 5] *ᵥ e) ≤ 6.71 * 0.1 ∧ |(6.71 : ℝ) * 0.1 - 0.67| < 0.005 := by
  refine ⟨(ind_oc (nor2 2) a_n.2.2.2.2 e).trans (mul_le_mul ((Real.sqrt_le_left (by norm_num)).2 (by norm_num)) he ((nor2 2).poz e) (by norm_num)), by norm_num [abs_lt]⟩

example := p2_5 (![0.06, 0.08]) (by rw [v2, show (0.06 : ℝ) ^ 2 + 0.08 ^ 2 = 0.1 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)])

/-- Pomožno: meja √45 · 0,1 je največja vrednost ‖Ae‖₂ pri ‖e‖₂ ≤ 0,1.
pomozno -/
theorem meja_e : IsGreatest {r | ∃ e : Fin 2 → ℝ, n2 e ≤ 0.1 ∧ r = n2 (!![3, 0; 4, 5] *ᵥ e)} (√45 * 0.1) ∧
    ∀ e : Fin 2 → ℝ, n2 e ≤ 0.1 → n2 (!![3, 0; 4, 5] *ᵥ e) ≤ 6.71 * 0.1 := by
  have h : ∀ e : Fin 2 → ℝ, n2 e ≤ 0.1 → n2 (!![3, 0; 4, 5] *ᵥ e) ≤ √45 * 0.1 := fun e he =>
    (ind_oc (nor2 2) a_n.2.2.2.2 e).trans (mul_le_mul_of_nonneg_left he (Real.sqrt_nonneg _))
  have s : (√2 : ℝ) ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  refine ⟨⟨⟨![√2 / 20, √2 / 20], ?_, ?_⟩, ?_⟩, fun e he => (h e he).trans ?_⟩
  · rw [v2, show (√2 / 20) ^ 2 + (√2 / 20) ^ 2 = (0.1 : ℝ) ^ 2 by nlinarith, Real.sqrt_sq (by norm_num)]
  · rw [mv2, v2, show (3 * (√2 / 20) + 0 * (√2 / 20)) ^ 2 + (4 * (√2 / 20) + 5 * (√2 / 20)) ^ 2 = 45 * (0.1 : ℝ) ^ 2 by nlinarith,
      Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
  · rintro r ⟨e, he, rfl⟩; exact h e he
  · refine mul_le_mul_of_nonneg_right ?_ (by norm_num)
    rw [Real.sqrt_le_left (by norm_num)]; norm_num

/-- Primer 2, odgovor: meja √45 · 0,1 je dosežena.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#p2-6
besedilo: »Odgovor: $\|A\|_1 = 7$, $\|A\|_\infty = 9$, $\|A\|_2 \approx 6{,}71$; popravek lahko napako poveča do približno $0{,}67''$.« -/
theorem p2_6 : Ind n1 !![3, 0; 4, 5] 7 ∧ Ind ni !![3, 0; 4, 5] 9 ∧ Ind n2 !![3, 0; 4, 5] √45 ∧ (6.705 < √45 ∧ √45 < 6.715) ∧
    IsGreatest {r | ∃ e : Fin 2 → ℝ, n2 e ≤ 0.1 ∧ r = n2 (!![3, 0; 4, 5] *ᵥ e)} (√45 * 0.1) ∧ |√45 * 0.1 - 0.67| < 0.005 := by
  refine ⟨a_n.1, a_n.2.1, a_n.2.2.2.2, k45, meja_e.1, abs_lt.2 ⟨?_, ?_⟩⟩ <;> linarith [k45.1, k45.2]

/-- Matrika zasuka satelita. -/
noncomputable def Q3 : Matrix (Fin 3) (Fin 3) ℝ := !![2 / 3, -1 / 3, 2 / 3; 2 / 3, 2 / 3, -1 / 3; -1 / 3, 2 / 3, 2 / 3]
/-- Pomožno: lastnosti matrike Q.
pomozno -/
theorem q3 : Q3ᵀ * Q3 = 1 ∧ Q3.det = 1 ∧ Q3 *ᵥ ![1, 1, 1] = ![1, 1, 1] ∧ Q3.trace = 2 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · ext i j; fin_cases i <;> fin_cases j <;> simp [Q3, Matrix.mul_apply, Fin.sum_univ_succ] <;> norm_num
  · rw [Q3, Matrix.det_fin_three]; norm_num
  · rw [Q3, mv3]; norm_num
  · simp [Q3, Matrix.trace, Fin.sum_univ_succ]; norm_num
/-- Pomožno: arccos.
pomozno -/
theorem ark : Real.arccos (1 / 2) = Real.pi / 3 := by
  rw [← Real.cos_pi_div_three, Real.arccos_cos (by positivity) (by linarith [Real.pi_pos])]

example := sled Q3 q3.1 q3.2.1
example := os Q3 q3.1 q3.2.1

/-- Primer 3, korak 1.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#p3-1
besedilo: »Stolpci $\tfrac13(2, 2, -1)$, $\tfrac13(-1, 2, 2)$, $\tfrac13(2, -1, 2)$ imajo dolžino $\tfrac13\sqrt{9} = 1$.« -/
theorem p3_1 : n2 (Q3.col 0) = 1 ∧ n2 (Q3.col 1) = 1 ∧ n2 (Q3.col 2) = 1 ∧ 1 / 3 * √9 = 1 := by
  have h : ∀ i, n2 (Q3.col i) = 1 := fun i => by
    have := congrFun (congrFun q3.1 i) i
    rw [Matrix.one_apply_eq] at this
    rw [n2_dp, show Q3.col i ⬝ᵥ Q3.col i = 1 from this, Real.sqrt_one]
  refine ⟨h 0, h 1, h 2, ?_⟩
  rw [show (9 : ℝ) = 3 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]; norm_num

/-- Primer 3, korak 2.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#p3-2
besedilo: »Paroma so pravokotni, npr. $(2, 2, -1) \cdot (-1, 2, 2) = -2 + 4 - 2 = 0$. Torej $Q^{\mathsf T}Q = I$.« -/
theorem p3_2 : ![(2 : ℝ), 2, -1] ⬝ᵥ ![-1, 2, 2] = -2 + 4 - 2 ∧ (-2 : ℝ) + 4 - 2 = 0 ∧ ![(2 : ℝ), 2, -1] ⬝ᵥ ![2, -1, 2] = 0 ∧
    ![(-1 : ℝ), 2, 2] ⬝ᵥ ![2, -1, 2] = 0 ∧ Q3ᵀ * Q3 = 1 := by
  rw [dp3, dp3, dp3]; exact ⟨by norm_num, by norm_num, by norm_num, by norm_num, q3.1⟩

/-- Primer 3, korak 3.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#p3-3
besedilo: »$\det Q = \tfrac{1}{27} \cdot 27 = 1$, zato je to rotacija, ne zrcaljenje.« -/
theorem p3_3 : (!![2, -1, 2; 2, 2, -1; -1, 2, 2] : Matrix (Fin 3) (Fin 3) ℝ).det = 27 ∧ Q3.det = 1 / 27 * 27 ∧ Q3.det = 1 :=
  ⟨by rw [Matrix.det_fin_three]; norm_num, by rw [q3.2.1]; norm_num, q3.2.1⟩

/-- Pomožno: Q je zasuk okrog (1, 1, 1) s cos φ = 1/2; negibni vektorji so natanko premica v smeri (1, 1, 1).
pomozno -/
theorem q3_os : (∃ (P : Matrix (Fin 3) (Fin 3) ℝ) (φ : ℝ), Pᵀ * P = 1 ∧ P.col 2 = (1 / n2 ![1, 1, 1]) • ![1, 1, 1] ∧ Q3 = P * R3 φ * Pᵀ ∧
      Real.cos φ = 1 / 2) ∧ ∀ v, Q3 *ᵥ v = v ↔ ∃ t : ℝ, v = t • ![1, 1, 1] := by
  obtain ⟨a, b, c, d⟩ := q3
  constructor
  · obtain ⟨P, φ, hP, hc, hQ⟩ := rot a b ![1, 1, 1] (by rw [nn3]; norm_num) c
    refine ⟨P, φ, hP, hc, hQ, ?_⟩
    have := (sled_p Q3 P φ hP hQ).1
    rw [d] at this; linarith
  · intro v
    constructor
    · intro h
      rw [vek3 v, Q3, mv3, en3] at h
      refine ⟨v 0, ?_⟩
      rw [vek3 v, sm3, en3]
      refine ⟨by simp, ?_, ?_⟩ <;> simp <;> linarith [h.1, h.2.1, h.2.2]
    · rintro ⟨t, rfl⟩; rw [Matrix.mulVec_smul, c]

/-- Pomožno: kot lahko izberemo 60° (pri obratni orientaciji zamenjamo drugi bazni vektor).
pomozno -/
theorem q3_kot : ∃ P : Matrix (Fin 3) (Fin 3) ℝ, Pᵀ * P = 1 ∧ P.col 2 = (1 / n2 ![1, 1, 1]) • ![1, 1, 1] ∧ Q3 = P * R3 (Real.pi / 3) * Pᵀ := by
  obtain ⟨⟨P, φ, hP, hc, hQ, hk⟩, -⟩ := q3_os
  have s := Real.sin_sq_add_cos_sq φ
  have s3 : (√3 : ℝ) ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have hs : (Real.sin φ - √3 / 2) * (Real.sin φ + √3 / 2) = 0 := by rw [hk] at s; linear_combination s - s3 / 4
  rcases mul_eq_zero.1 hs with h | h
  · refine ⟨P, hP, hc, ?_⟩
    rw [hQ]; congr 2
    rw [R3, R3, hk, Real.cos_pi_div_three, Real.sin_pi_div_three, sub_eq_zero.1 h]
  · have hD : (diagonal ![1, -1, 1] : Matrix (Fin 3) (Fin 3) ℝ) * R3 (Real.pi / 3) * diagonal ![1, -1, 1] = R3 φ := by
      ext i j
      fin_cases i <;> fin_cases j <;> simp [R3, Matrix.mul_apply, Fin.sum_univ_three, hk] <;> linarith
    have hE : (diagonal ![1, -1, 1] : Matrix (Fin 3) (Fin 3) ℝ) * diagonal ![1, -1, 1] = 1 := by
      ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_three]
    refine ⟨P * diagonal ![1, -1, 1], ?_, ?_, ?_⟩
    · rw [Matrix.transpose_mul, Matrix.diagonal_transpose, Matrix.mul_assoc, ← Matrix.mul_assoc Pᵀ, hP, Matrix.one_mul, hE]
    · rw [← hc]; ext i; simp [Matrix.mul_apply, Matrix.diagonal_apply]
    · rw [Matrix.transpose_mul, Matrix.diagonal_transpose, hQ, ← hD]; simp only [Matrix.mul_assoc]

/-- Primer 3, korak 4.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#p3-4
besedilo: »Os: vsota vsake vrstice je $\tfrac13 \cdot 3 = 1$, zato $Q(1, 1, 1) = (1, 1, 1)$. Os je premica v smeri $(1, 1, 1)$.« -/
theorem p3_4 : (∀ i, ∑ j, Q3 i j = 1 / 3 * 3) ∧ Q3 *ᵥ ![1, 1, 1] = ![1, 1, 1] ∧ ∀ v, Q3 *ᵥ v = v ↔ ∃ t : ℝ, v = t • ![1, 1, 1] := by
  refine ⟨fun i => ?_, q3.2.2.1, q3_os.2⟩
  fin_cases i <;> simp [Q3, Fin.sum_univ_succ] <;> norm_num

/-- Primer 3, korak 5.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#p3-5
besedilo: »Kot: $\operatorname{sl} Q = \tfrac{6}{3} = 2$, zato $1 + 2\cos\varphi = 2$ in $\cos\varphi = \tfrac12$, $\varphi = 60^\circ$.« -/
theorem p3_5 : Q3.trace = 6 / 3 ∧ (6 / 3 : ℝ) = 2 ∧ (∀ φ : ℝ, 1 + 2 * Real.cos φ = 2 ↔ Real.cos φ = 1 / 2) ∧ Real.arccos (1 / 2) = Real.pi / 3 := by
  refine ⟨by rw [q3.2.2.2]; norm_num, by norm_num, fun φ => ?_, ark⟩
  constructor <;> intro h <;> linarith

/-- Primer 3, odgovor: Q je v ortonormirani bazi s tretjim vektorjem v smeri (1, 1, 1) zasuk za π/3.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#p3-6
besedilo: »Odgovor: satelit se je zasukal za $60^\circ$ okrog osi v smeri $(1, 1, 1)$; razdalje med deli konstrukcije so ostale enake.« -/
theorem p3_6 : (∃ P : Matrix (Fin 3) (Fin 3) ℝ, Pᵀ * P = 1 ∧ P.col 2 = (1 / n2 ![1, 1, 1]) • ![1, 1, 1] ∧ Q3 = P * R3 (Real.pi / 3) * Pᵀ) ∧
    (∀ v, Q3 *ᵥ v = v ↔ ∃ t : ℝ, v = t • ![1, 1, 1]) ∧ Q3.trace = 1 + 2 * Real.cos (Real.pi / 3) ∧ ∀ x y, n2 (Q3 *ᵥ x - Q3 *ᵥ y) = n2 (x - y) :=
  ⟨q3_kot, q3_os.2, by rw [q3.2.2.2, Real.cos_pi_div_three]; norm_num, (izo_lin Q3).2 q3.1⟩

/-- Kolobar okrog planeta. -/
def P4 : Set (Fin 2 → ℝ) := {x | 1 ≤ x 0 ^ 2 + x 1 ^ 2 ∧ x 0 ^ 2 + x 1 ^ 2 ≤ 4}

/-- Primer 4, korak 1.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#p4-1
besedilo: »Za protiprimer zadošča en par točk in en $t$. Vzemi točki $(2, 0)$ in $(-2, 0)$; obe ležita v $P$, ker je pri obeh $x^2 + y^2 = 4$.« -/
theorem p4_1 : ![2, 0] ∈ P4 ∧ ![-2, 0] ∈ P4 ∧ (2 : ℝ) ^ 2 + 0 ^ 2 = 4 ∧ (-2 : ℝ) ^ 2 + 0 ^ 2 = 4 := by
  refine ⟨?_, ?_, by norm_num, by norm_num⟩ <;> (simp [P4]; norm_num)

/-- Primer 4, rešitev.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#p4-2
besedilo: »Razpolovišče je $(0, 0)$, kjer je $x^2 + y^2 = 0 < 1$, torej $(0, 0) \notin P$. Množica $P$ ni konveksna: daljica med nasprotnima točkama gre skozi planet.« -/
theorem p4_2 : (1 / 2 : ℝ) • ![(2 : ℝ), 0] + (1 - 1 / 2 : ℝ) • ![-2, 0] = ![0, 0] ∧ (0 : ℝ) ^ 2 + 0 ^ 2 < 1 ∧ ![0, 0] ∉ P4 ∧ ¬ Konv P4 := by
  have h1 : (1 / 2 : ℝ) • ![(2 : ℝ), 0] + (1 - 1 / 2 : ℝ) • ![-2, 0] = ![0, 0] := by ext i; fin_cases i <;> norm_num
  have h2 : ![0, 0] ∉ P4 := by simp [P4]
  refine ⟨h1, by norm_num, h2, fun h => h2 ?_⟩
  rw [← h1]; exact h _ p4_1.1 _ p4_1.2.1 (1 / 2) (by norm_num) (by norm_num)

/-! ## Pogoste napake in povzetek -/

/-- Pomožno: ‖A‖₂ za (1, 1; 0, 1).
pomozno -/
theorem strig : Ind n2 !![1, 1; 0, 1] ((1 + √5) / 2) ∧ (∀ l, LV !![1, 1; 0, 1] l ↔ l = 1) ∧ |(1 + √5) / 2 - 1.618| < 0.0005 := by
  have s5 : √(5 : ℝ) ^ 2 = 5 := Real.sq_sqrt (by norm_num)
  have s0 := Real.sqrt_nonneg (5 : ℝ)
  have h : (!![1, 1; 0, 1]ᵀ * !![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) ℝ) = !![1, 1; 1, 2] := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_succ]; norm_num
  have h2 := lv2 1 1 1 2 ((3 + √5) / 2) ((3 - √5) / 2) (by ring) (by linear_combination (-1 / 4) * s5)
  refine ⟨?_, fun l => ?_, ?_⟩
  · have h3 : √((3 + √5) / 2) = (1 + √5) / 2 := by
      rw [show (3 + √5) / 2 = ((1 + √5) / 2) ^ 2 by linear_combination (-1 / 4) * s5, Real.sqrt_sq (by positivity)]
    rw [← h3]
    refine ind2 ?_
    rw [h]
    refine ⟨(h2 _).2 (Or.inl rfl), fun l hl => ?_⟩
    rcases (h2 l).1 hl with rfl | rfl <;> linarith
  · rw [lv2 1 1 0 1 1 1 (by norm_num) (by norm_num), or_self]
  · have a : 2.2355 < √(5 : ℝ) := Real.lt_sqrt_of_sq_lt (by norm_num)
    have b : √(5 : ℝ) < 2.2365 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
    rw [abs_lt]; constructor <;> linarith

/-- Napaka: ‖A‖₂ ni največja lastna vrednost.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#napaka-lastna
besedilo: »Za $A = \begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix}$ sta obe lastni vrednosti $1$, a $\|A\|_2 = \tfrac{1 + \sqrt5}{2} \approx 1{,}618$. Prava pot je prek $A^{\mathsf T}A$.« -/
theorem napaka_lastna : (∀ l, LV !![1, 1; 0, 1] l ↔ l = 1) ∧ Ind n2 !![1, 1; 0, 1] ((1 + √5) / 2) ∧ |(1 + √5) / 2 - 1.618| < 0.0005 :=
  ⟨strig.2.1, strig.1, strig.2.2⟩

/-- Pri simetrični matriki je ‖A‖₂ največja absolutna vrednost lastne vrednosti.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#simetricna
besedilo: »Za simetrične matrike je $\|A\|_2$ res največja absolutna vrednost lastne vrednosti« -/
theorem simetricna {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (hA : Aᵀ = A) (c : ℝ) (h : IsGreatest {r | ∃ l, LV A l ∧ r = |l|} c) : Ind n2 A c := by
  obtain ⟨⟨l, ⟨v, hv, e⟩, hc⟩, hm⟩ := h
  have c0 : 0 ≤ c := hc ▸ abs_nonneg l
  refine ind_iz (nor2 n) (fun x => ?_) v hv (by rw [e, (nor2 n).hom, hc])
  obtain ⟨Q, d, hQ, hD⟩ := spekter A hA
  have h2 : Aᵀ * A = Q * diagonal (fun i => d i ^ 2) * Qᵀ := by
    rw [hA]
    calc A * A = Q * diagonal d * Qᵀ * (Q * diagonal d * Qᵀ) := by rw [← hD]
      _ = Q * (diagonal d * (Qᵀ * Q) * diagonal d) * Qᵀ := by simp only [Matrix.mul_assoc]
      _ = _ := by rw [hQ, Matrix.mul_one, Matrix.diagonal_mul_diagonal]; simp only [sq]
  refine le_of_sq_le_sq ?_ (mul_nonneg c0 ((nor2 n).poz x))
  rw [n2_sq, ax2, mul_pow, n2_sq, ← ohr' hQ x]
  have g := glavne h2 x
  rw [forma] at g
  rw [g, dotProduct, Finset.mul_sum]
  refine Finset.sum_le_sum fun i _ => ?_
  have : |d i| ≤ c := hm ⟨d i, lv_diag hQ hD i, rfl⟩
  have : d i ^ 2 ≤ c ^ 2 := by rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) this 2
  nlinarith [sq_nonneg ((Qᵀ *ᵥ x) i)]

example := simetricna (!![1, 2; 2, 1]) (by ext i j; fin_cases i <;> fin_cases j <;> rfl) 3 (by
  have h := lv2 1 2 2 1 3 (-1) (by norm_num) (by norm_num)
  refine ⟨⟨3, (h 3).2 (Or.inl rfl), by norm_num⟩, ?_⟩
  rintro r ⟨l, hl, rfl⟩
  rcases (h l).1 hl with rfl | rfl <;> norm_num)

/-- Napaka: stolpci in vrstice.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#napaka-stolpci
besedilo: »$\|A\|_1$ je največja vsota po stolpcih, $\|A\|_\infty$ po vrsticah« -/
theorem napaka_stolpci : Ind n1 !![3, 0; 4, 5] (max (|3| + |4|) (|0| + |5|)) ∧ Ind ni !![3, 0; 4, 5] (max (|3| + |0|) (|4| + |5|)) :=
  ⟨ind1 (gr2 _ _ (by simp [Fin.sum_univ_succ])), indi (gr2 _ _ (by simp [Fin.sum_univ_succ]))⟩

/-- Napaka: determinanta 1 ne zadošča.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#napaka-determinanta
besedilo: »Matrika $\operatorname{diag}(2, \tfrac12)$ ima determinanto $1$, a vektor $(1, 0)$ podaljša na dolžino $2$. Odloča pogoj $Q^{\mathsf T}Q = I$.« -/
theorem napaka_determinanta : (diagonal ![2, 1 / 2] : Matrix (Fin 2) (Fin 2) ℝ).det = 1 ∧
    n2 ((diagonal ![2, 1 / 2] : Matrix (Fin 2) (Fin 2) ℝ) *ᵥ ![1, 0]) = 2 ∧ n2 ![1, 0] = 1 ∧ ¬ Izo (fun x => (diagonal ![2, 1 / 2] : Matrix (Fin 2) (Fin 2) ℝ) *ᵥ x) ∧
    ∀ Q : Matrix (Fin 2) (Fin 2) ℝ, Izo (fun x => Q *ᵥ x) ↔ Qᵀ * Q = 1 := by
  refine ⟨by simp [Matrix.det_diagonal, Fin.prod_univ_two], ?_, by rw [v2]; norm_num, fun h => ?_, izo_lin⟩
  · rw [show (diagonal ![2, 1 / 2] : Matrix (Fin 2) (Fin 2) ℝ) *ᵥ ![1, 0] = ![2, 0] by ext i; fin_cases i <;> simp [Matrix.mulVec_diagonal], v2]; norm_num
  · have := congrFun (congrFun ((izo_lin _).1 h) 0) 0
    simp [Matrix.mul_apply, Fin.sum_univ_two] at this
    norm_num at this

/-- Napaka: premik ni linearen.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#napaka-premik
besedilo: »Premik $x \mapsto x + b$ ohranja razdalje, izhodišča pa ne. Splošna izometrija je $Qx + b$.« -/
theorem napaka_premik {n : ℕ} (b : Fin n → ℝ) (f : (Fin n → ℝ) → (Fin n → ℝ)) : Izo (fun x => x + b) ∧ (fun x : Fin n → ℝ => x + b) 0 = b ∧
    (Izo f ↔ ∃ (Q : Matrix (Fin n) (Fin n) ℝ) (c : Fin n → ℝ), Qᵀ * Q = 1 ∧ f = fun x => Q *ᵥ x + c) :=
  ⟨(izo _).2 ⟨1, b, by simp, by simp⟩, by simp, izo f⟩

/-- Povzetek: norme.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#povzetek-1
besedilo: »Norma: pozitivnost, homogenost, trikotniška neenakost. Na $\mathbb{R}^n$: $\|x\|_1 = \sum|x_i|$, $\|x\|_2 = \sqrt{\sum x_i^2}$, $\|x\|_\infty = \max|x_i|$; velja $\|x\|_\infty \le \|x\|_2 \le \|x\|_1$.« -/
theorem povzetek_1 {n : ℕ} (x : Fin n → ℝ) : Norma (n1 (n := n)) ∧ Norma (n2 (n := n)) ∧ Norma (ni (n := n)) ∧ n1 x = ∑ i, |x i| ∧
    n2 x = √(∑ i, x i ^ 2) ∧ ni x = ⨆ i, |x i| ∧ ni x ≤ n2 x ∧ n2 x ≤ n1 x :=
  ⟨nor1 n, nor2 n, nori n, rfl, rfl, rfl, (veriga x).1, (veriga x).2.1⟩

/-- Povzetek: krogla je konveksna.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#povzetek-2
besedilo: »Vsaka enotska krogla je konveksna.« -/
theorem povzetek_2 {V : Type*} [AddCommGroup V] [Module ℝ V] (N : V → ℝ) (hN : Norma N) : Konv {x | N x ≤ 1} := krogla hN

example := povzetek_2 (n2 (n := 2)) (nor2 2)

/-- Povzetek: inducirane norme.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#povzetek-3
besedilo: »Inducirana norma matrike: $\|A\| = \max \|Ax\|/\|x\|$; $\|A\|_1$ po stolpcih, $\|A\|_\infty$ po vrsticah, $\|A\|_2 = \sqrt{\lambda_{\max}(A^{\mathsf T}A)}$.« -/
theorem povzetek_3 {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (c r m : ℝ) (hc : IsGreatest (Set.range fun j => ∑ i, |A i j|) c)
    (hr : IsGreatest (Set.range fun i => ∑ j, |A i j|) r) (hm : IsGreatest {l | LV (Aᵀ * A) l} m) :
    Ind n1 A c ∧ Ind ni A r ∧ Ind n2 A √m := ⟨ind1 hc, indi hr, ind2 hm⟩

/-- Pomožno: vsote identitete 1 × 1.
pomozno -/
theorem gr_1 : IsGreatest (Set.range fun j => ∑ i, |(1 : Matrix (Fin 1) (Fin 1) ℝ) i j|) 1 ∧
    IsGreatest (Set.range fun i => ∑ j, |(1 : Matrix (Fin 1) (Fin 1) ℝ) i j|) 1 := by
  constructor <;> refine ⟨⟨0, by simp⟩, ?_⟩ <;> rintro _ ⟨i, rfl⟩ <;> rw [Subsingleton.elim i 0] <;> simp

example := povzetek_3 1 1 1 1 gr_1.1 gr_1.2 gr_id

/-- Povzetek: izometrije.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#povzetek-4
besedilo: »Izometrije $\mathbb{R}^n$: $x \mapsto Qx + b$, $Q^{\mathsf T}Q = I$« -/
theorem povzetek_4 {n : ℕ} (f : (Fin n → ℝ) → (Fin n → ℝ)) :
    Izo f ↔ ∃ (Q : Matrix (Fin n) (Fin n) ℝ) (b : Fin n → ℝ), Qᵀ * Q = 1 ∧ f = fun x => Q *ᵥ x + b := izo f

/-! ## Izpitna naloga 1 -/

/-- Matrika M = 7Q. -/
def M7 : Matrix (Fin 3) (Fin 3) ℝ := !![3, 2, 6; 6, -3, -2; 2, 6, -3]
/-- Matrika Q. -/
noncomputable def Q7 : Matrix (Fin 3) (Fin 3) ℝ := (1 / 7 : ℝ) • M7
/-- Pomožno: MᵀM = 49 I, det M.
pomozno -/
theorem m7 : M7ᵀ * M7 = (49 : ℝ) • 1 ∧ M7.det = 343 ∧ Q7ᵀ * Q7 = 1 ∧ Q7.det = 1 := by
  have h : M7ᵀ * M7 = (49 : ℝ) • 1 := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [M7, Matrix.mul_apply, Fin.sum_univ_succ] <;> norm_num
  have h2 : M7.det = 343 := by rw [M7, Matrix.det_fin_three]; norm_num
  refine ⟨h, h2, ?_, ?_⟩
  · rw [Q7, Matrix.transpose_smul, smul_mul_assoc, mul_smul_comm, h, smul_smul, smul_smul]; norm_num
  · rw [Q7, Matrix.det_smul, h2, Fintype.card_fin]; norm_num
/-- Pomožno: norme matrike Q.
pomozno -/
theorem q7n : Ind n1 Q7 (11 / 7) ∧ Ind ni Q7 (11 / 7) ∧ Ind n2 Q7 1 := by
  refine ⟨ind1 ⟨⟨0, ?_⟩, ?_⟩, indi ⟨⟨0, ?_⟩, ?_⟩, ind_iz (nor2 3) (fun x => ?_) (Pi.single 0 1) (by simp) ?_⟩
  · simp [Q7, M7, Fin.sum_univ_succ, abs_mul]; norm_num
  · rintro _ ⟨i, rfl⟩; fin_cases i <;> simp [Q7, M7, Fin.sum_univ_succ, abs_mul] <;> norm_num
  · simp [Q7, M7, Fin.sum_univ_succ, abs_mul]; norm_num
  · rintro _ ⟨i, rfl⟩; fin_cases i <;> simp [Q7, M7, Fin.sum_univ_succ, abs_mul] <;> norm_num
  · rw [one_mul, (n2_eq _ _).2 (ohr m7.2.2.1 x x)]
  · rw [one_mul, (n2_eq _ _).2 (ohr m7.2.2.1 _ _)]

/-- Naloga 1, korak 1.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#n1-1
besedilo: »Naj bo $M = 7Q$. Kvadrati dolžin stolpcev $M$: $9 + 36 + 4 = 49$, $4 + 9 + 36 = 49$, $36 + 4 + 9 = 49$. Stolpci $Q$ imajo torej dolžino $\tfrac17\sqrt{49} = 1$.« -/
theorem n1_1 : (9 : ℝ) + 36 + 4 = 49 ∧ (4 : ℝ) + 9 + 36 = 49 ∧ (36 : ℝ) + 4 + 9 = 49 ∧ (∀ i, M7.col i ⬝ᵥ M7.col i = 49) ∧
    ∀ i, n2 (Q7.col i) = 1 := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun i => ?_, fun i => ?_⟩
  · have := congrFun (congrFun m7.1 i) i
    rw [Matrix.smul_apply, Matrix.one_apply_eq, smul_eq_mul, mul_one] at this
    exact this
  · have := congrFun (congrFun m7.2.2.1 i) i
    rw [Matrix.one_apply_eq] at this
    rw [n2_dp, show Q7.col i ⬝ᵥ Q7.col i = 1 from this, Real.sqrt_one]

/-- Naloga 1, korak 2.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#n1-2
besedilo: »Skalarni produkti stolpcev $M$: $6 - 18 + 12 = 0$, $18 - 12 - 6 = 0$, $12 + 6 - 18 = 0$. Zato $Q^{\mathsf T}Q = I$.« -/
theorem n1_2 : ![(3 : ℝ), 6, 2] ⬝ᵥ ![2, -3, 6] = 6 - 18 + 12 ∧ ![(3 : ℝ), 6, 2] ⬝ᵥ ![6, -2, -3] = 18 - 12 - 6 ∧
    ![(2 : ℝ), -3, 6] ⬝ᵥ ![6, -2, -3] = 12 + 6 - 18 ∧ (6 : ℝ) - 18 + 12 = 0 ∧ (18 : ℝ) - 12 - 6 = 0 ∧ (12 : ℝ) + 6 - 18 = 0 ∧ Q7ᵀ * Q7 = 1 := by
  rw [dp3, dp3, dp3]; exact ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, m7.2.2.1⟩

/-- Naloga 1, korak 3.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#n1-3
besedilo: »$\det M = 3(9 + 12) - 2(-18 + 4) + 6(36 + 6) = 63 + 28 + 252 = 343$, zato $\det Q = \tfrac{343}{7^3} = 1$. $Q$ je rotacija.« -/
theorem n1_3 : M7.det = 3 * (9 + 12) - 2 * (-18 + 4) + 6 * (36 + 6) ∧ (3 : ℝ) * (9 + 12) - 2 * (-18 + 4) + 6 * (36 + 6) = 63 + 28 + 252 ∧
    (63 : ℝ) + 28 + 252 = 343 ∧ Q7.det = 343 / 7 ^ 3 ∧ Q7.det = 1 :=
  ⟨by rw [m7.2.1]; norm_num, by norm_num, by norm_num, by rw [m7.2.2.2]; norm_num, m7.2.2.2⟩

/-- Naloga 1, korak 4.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#n1-4
besedilo: »Os: rešimo $(M - 7I)v = 0$, to je $-4v_1 + 2v_2 + 6v_3 = 0$, $6v_1 - 10v_2 - 2v_3 = 0$, $2v_1 + 6v_2 - 10v_3 = 0$. Eliminacija da $v_1 = 2v_3$ in $v_2 = v_3$, torej $v = (2, 1, 1)$.« -/
theorem n1_4 (a b c : ℝ) : (M7 - (7 : ℝ) • 1) *ᵥ ![a, b, c] = ![-4 * a + 2 * b + 6 * c, 6 * a - 10 * b - 2 * c, 2 * a + 6 * b - 10 * c] ∧
    ((-4 * a + 2 * b + 6 * c = 0 ∧ 6 * a - 10 * b - 2 * c = 0 ∧ 2 * a + 6 * b - 10 * c = 0) ↔ a = 2 * c ∧ b = c) ∧
    Q7 *ᵥ ![2, 1, 1] = ![2, 1, 1] := by
  refine ⟨?_, ⟨fun ⟨h1, h2, h3⟩ => ⟨by linarith, by linarith⟩, fun ⟨h1, h2⟩ => ⟨by linarith, by linarith, by linarith⟩⟩, ?_⟩
  · rw [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, M7, mv3]; ext i; fin_cases i <;> simp <;> ring
  · rw [Q7, Matrix.smul_mulVec, M7, mv3]; ext i; fin_cases i <;> norm_num

/-- Naloga 1, korak 5 (brez približka kota).
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#n1-5
besedilo: »Kot: $\operatorname{sl} Q = \tfrac{3 - 3 - 3}{7} = -\tfrac37$, zato $1 + 2\cos\varphi = -\tfrac37$ in $\cos\varphi = -\tfrac57$« -/
theorem n1_5 : Q7.trace = (3 - 3 - 3) / 7 ∧ (3 - 3 - 3) / 7 = (-3 / 7 : ℝ) ∧ ∀ φ : ℝ, 1 + 2 * Real.cos φ = -3 / 7 ↔ Real.cos φ = -5 / 7 := by
  refine ⟨by simp [Q7, M7, Matrix.trace, Fin.sum_univ_succ]; norm_num, by norm_num, fun φ => ?_⟩
  constructor <;> intro h <;> linarith

/-- Naloga 1, korak 6.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#n1-6
besedilo: »Vsota absolutnih vrednosti v vsakem stolpcu in v vsaki vrstici $M$ je $11$ (npr. $3 + 6 + 2$ in $3 + 2 + 6$), zato $\|Q\|_1 = \|Q\|_\infty = \tfrac{11}{7} \approx 1{,}57$.« -/
theorem n1_6 : (∀ j, ∑ i, |M7 i j| = 11) ∧ (∀ i, ∑ j, |M7 i j| = 11) ∧ Ind n1 Q7 (11 / 7) ∧ Ind ni Q7 (11 / 7) ∧ |(11 / 7 : ℝ) - 1.57| < 0.005 := by
  refine ⟨fun j => ?_, fun j => ?_, q7n.1, q7n.2.1, by norm_num [abs_lt]⟩ <;> fin_cases j <;> simp [M7, Fin.sum_univ_succ] <;> norm_num

/-- Naloga 1, korak 7.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#n1-7
besedilo: »$Q^{\mathsf T}Q = I$ ima edino lastno vrednost $1$, zato $\|Q\|_2 = \sqrt{1} = 1$.« -/
theorem n1_7 : Q7ᵀ * Q7 = 1 ∧ (∀ l, LV (1 : Matrix (Fin 3) (Fin 3) ℝ) l ↔ l = 1) ∧ Ind n2 Q7 √1 ∧ √(1 : ℝ) = 1 := by
  refine ⟨m7.2.2.1, fun l => ⟨?_, ?_⟩, by rw [Real.sqrt_one]; exact q7n.2.2, Real.sqrt_one⟩
  · rintro ⟨v, hv, h⟩
    rw [Matrix.one_mulVec] at h
    exact smul_left_injective ℝ hv (show l • v = (1 : ℝ) • v by rw [← h, one_smul])
  · rintro rfl
    exact ⟨![1, 0, 0], by simp, by rw [Matrix.one_mulVec, one_smul]⟩

/-- Naloga 1, korak 8.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#n1-8
besedilo: »$Qx$ je $7$-kratnik prvega stolpca $Q$: $Qx = (3, 6, 2)\,\mathrm{m}$.« -/
theorem n1_8 : Q7 *ᵥ ![7, 0, 0] = (7 : ℝ) • Q7.col 0 ∧ Q7 *ᵥ ![7, 0, 0] = ![3, 6, 2] := by
  constructor
  · ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_succ, Matrix.col, mul_comm]
  · rw [Q7, Matrix.smul_mulVec, M7, mv3]; ext i; fin_cases i <;> norm_num

/-- Naloga 1, korak 9.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#n1-9
besedilo: »$\|x\|_2 = 7\,\mathrm{m}$ in $\|Qx\|_2 = \sqrt{9 + 36 + 4} = 7\,\mathrm{m}$; $\|x\|_1 = 7\,\mathrm{m}$, $\|Qx\|_1 = 3 + 6 + 2 = 11\,\mathrm{m}$.« -/
theorem n1_9 : n2 ![7, 0, 0] = 7 ∧ n2 (Q7 *ᵥ ![7, 0, 0]) = √(9 + 36 + 4) ∧ √(9 + 36 + 4 : ℝ) = 7 ∧ n1 ![7, 0, 0] = 7 ∧
    n1 (Q7 *ᵥ ![7, 0, 0]) = 3 + 6 + 2 ∧ (3 : ℝ) + 6 + 2 = 11 := by
  have h7 : √(9 + 36 + 4 : ℝ) = 7 := by rw [show (9 + 36 + 4 : ℝ) = 7 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  rw [n1_8.2, v2', v2', v1', v1']
  exact ⟨by norm_num, by norm_num, h7, by norm_num, by norm_num, by norm_num⟩

/-- Naloga 1, odgovor (brez približka kota).
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#n1-10
besedilo: »Rotacija ohranja normo $\|\cdot\|_2$, norme $\|\cdot\|_1$ pa ne: pri $x = (7, 0, 0)$ jo poveča s $7$ na $11\,\mathrm{m}$, kar je natanko meja $\|Q\|_1\|x\|_1 = \tfrac{11}{7} \cdot 7$. Ali je preslikava izometrija, je torej odvisno od izbrane norme.« -/
theorem n1_10 : (∀ x, n2 (Q7 *ᵥ x) = n2 x) ∧ n1 ![7, 0, 0] = 7 ∧ n1 (Q7 *ᵥ ![7, 0, 0]) = 11 ∧ (11 : ℝ) = 11 / 7 * 7 ∧ Ind n1 Q7 (11 / 7) :=
  ⟨fun x => (n2_eq _ _).2 (ohr m7.2.2.1 x x), n1_9.2.2.2.1, n1_9.2.2.2.2.1.trans n1_9.2.2.2.2.2, by norm_num, q7n.1⟩

/-! ## Izpitna naloga 2 -/

/-- Naloga 2, korak 1.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#n2-1
besedilo: »Definicija: za normo $\|\cdot\|$ na $\mathbb{R}^n$ je $\|A\| = \max\limits_{x \ne 0} \dfrac{\|Ax\|}{\|x\|}$. Od tod $\|Ax\| \le \|A\|\,\|x\|$ za vsak $x$ (pri $x = 0$ velja enakost).« -/
theorem n2_1 {n : ℕ} (N : (Fin n → ℝ) → ℝ) (hN : Norma N) (A : Matrix (Fin n) (Fin n) ℝ) (c : ℝ) (h : Ind N A c) :
    IsGreatest {r | ∃ x : Fin n → ℝ, x ≠ 0 ∧ r = N (A *ᵥ x) / N x} c ∧ (∀ x, N (A *ᵥ x) ≤ c * N x) ∧ N (A *ᵥ 0) = c * N 0 :=
  ⟨h, ind_oc hN h, by rw [Matrix.mulVec_zero, (hN.nic 0).2 rfl, mul_zero]⟩

example := n2_1 (n1 (n := 1)) (nor1 1) 1 1 (ind_id _ (nor1 1))

/-- Pomožno: inducirana norma je nenegativna.
pomozno -/
theorem ind_poz {n : ℕ} {N : (Fin n → ℝ) → ℝ} (hN : Norma N) {A : Matrix (Fin n) (Fin n) ℝ} {c : ℝ} (h : Ind N A c) : 0 ≤ c := by
  obtain ⟨x, _, rfl⟩ := h.1
  exact div_nonneg (hN.poz _) (hN.poz _)

/-- Naloga 2, korak 2.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#n2-2
besedilo: »Produkt: za vsak $x$ dvakrat uporabimo to neenakost: $\|ABx\| = \|A(Bx)\| \le \|A\|\,\|Bx\| \le \|A\|\,\|B\|\,\|x\|$.« -/
theorem n2_2 {n : ℕ} (N : (Fin n → ℝ) → ℝ) (hN : Norma N) (A B : Matrix (Fin n) (Fin n) ℝ) (a b : ℝ) (ha : Ind N A a) (hb : Ind N B b)
    (x : Fin n → ℝ) : N ((A * B) *ᵥ x) = N (A *ᵥ (B *ᵥ x)) ∧ N (A *ᵥ (B *ᵥ x)) ≤ a * N (B *ᵥ x) ∧ a * N (B *ᵥ x) ≤ a * (b * N x) :=
  ⟨by rw [Matrix.mulVec_mulVec], ind_oc hN ha _, mul_le_mul_of_nonneg_left (ind_oc hN hb x) (ind_poz hN ha)⟩

example := n2_2 (n1 (n := 1)) (nor1 1) 1 1 1 1 (ind_id _ (nor1 1)) (ind_id _ (nor1 1)) 0

/-- Naloga 2, korak 3.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#n2-3
besedilo: »Za $x \ne 0$ delimo z $\|x\|$: $\dfrac{\|ABx\|}{\|x\|} \le \|A\|\,\|B\|$. Meja velja za vse $x \ne 0$, torej tudi za maksimum: $\|AB\| \le \|A\|\,\|B\|$.« -/
theorem n2_3 {n : ℕ} (N : (Fin n → ℝ) → ℝ) (hN : Norma N) (A B : Matrix (Fin n) (Fin n) ℝ) (a b c : ℝ) (ha : Ind N A a) (hb : Ind N B b)
    (hc : Ind N (A * B) c) : (∀ x, x ≠ 0 → N ((A * B) *ᵥ x) / N x ≤ a * b) ∧ c ≤ a * b := by
  have h : ∀ x, x ≠ 0 → N ((A * B) *ᵥ x) / N x ≤ a * b := fun x hx => by
    have k := n2_2 N hN A B a b ha hb x
    rw [div_le_iff₀ (npoz hN hx), mul_assoc, k.1]; exact k.2.1.trans k.2.2
  refine ⟨h, ?_⟩
  obtain ⟨x, hx, rfl⟩ := hc.1
  exact h x hx

example := n2_3 (n1 (n := 1)) (nor1 1) 1 1 1 1 1 (ind_id _ (nor1 1)) (ind_id _ (nor1 1)) (by rw [mul_one]; exact ind_id _ (nor1 1))

/-- Naloga 2, korak 4.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#n2-4
besedilo: »Lastna vrednost: naj bo $Av = \lambda v$, $v \ne 0$. Po homogenosti je $\|Av\| = \|\lambda v\| = |\lambda|\,\|v\|$.« -/
theorem n2_4 {n : ℕ} (N : (Fin n → ℝ) → ℝ) (hN : Norma N) (A : Matrix (Fin n) (Fin n) ℝ) (l : ℝ) (v : Fin n → ℝ) (h : A *ᵥ v = l • v) :
    N (A *ᵥ v) = N (l • v) ∧ N (l • v) = |l| * N v := ⟨by rw [h], hN.hom l v⟩

example := n2_4 (n1 (n := 1)) (nor1 1) 1 1 1 (by simp)

/-- Naloga 2, korak 5.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#n2-5
besedilo: »Zato $\dfrac{\|Av\|}{\|v\|} = |\lambda|$. Maksimum po vseh $x \ne 0$ je vsaj tolikšen, torej $\|A\| \ge |\lambda|$.« -/
theorem n2_5 {n : ℕ} (N : (Fin n → ℝ) → ℝ) (hN : Norma N) (A : Matrix (Fin n) (Fin n) ℝ) (c l : ℝ) (v : Fin n → ℝ) (hv : v ≠ 0)
    (h : A *ᵥ v = l • v) (hc : Ind N A c) : N (A *ᵥ v) / N v = |l| ∧ |l| ≤ c := by
  have e : N (A *ᵥ v) / N v = |l| := by rw [h, hN.hom, mul_div_cancel_right₀ _ (npoz hN hv).ne']
  exact ⟨e, hc.2 ⟨v, hv, e.symm⟩⟩

example := n2_5 (n1 (n := 1)) (nor1 1) 1 1 1 1 one_ne_zero (by simp) (ind_id _ (nor1 1))

/-- Naloga 2, korak 6.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#n2-6
besedilo: »Enakost ne velja vedno: $A = \begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix}$ ima edino lastno vrednost $1$, a $\|A\|_2 = \tfrac{1 + \sqrt5}{2} \approx 1{,}618$.« -/
theorem n2_6 : (∀ l, LV !![1, 1; 0, 1] l ↔ l = 1) ∧ Ind n2 !![1, 1; 0, 1] ((1 + √5) / 2) ∧ |(1 + √5) / 2 - 1.618| < 0.0005 := napaka_lastna

/-- Pomožno: Frobeniusova norma identitete.
pomozno -/
theorem frob_id (n : ℕ) : frob (1 : Matrix (Fin n) (Fin n) ℝ) = √n := by
  rw [frob]; congr 1; simp [Matrix.one_apply]

/-- Naloga 2, korak 7.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#n2-7
besedilo: »Frobeniusova norma: za vsako inducirano normo je $\|I\| = \max \tfrac{\|x\|}{\|x\|} = 1$. Toda $\|I\|_F = \sqrt{n}$, ker ima $I$ natanko $n$ enic.« -/
theorem n2_7 {n : ℕ} (N : (Fin (n + 1) → ℝ) → ℝ) (hN : Norma N) : Ind N 1 1 ∧ frob (1 : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ) = √(n + 1 : ℕ) :=
  ⟨ind_id N hN, frob_id _⟩

example := n2_7 (n1 (n := 2)) (nor1 2)

/-- Naloga 2, odgovor: Frobeniusova norma ni inducirana.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#n2-8
besedilo: »Za $n \ge 2$ je $\|I\|_F = \sqrt{n} > 1$, zato Frobeniusova norma ni inducirana z nobeno vektorsko normo.« -/
theorem n2_8 (n : ℕ) : frob (1 : Matrix (Fin (n + 2)) (Fin (n + 2)) ℝ) = √(n + 2 : ℕ) ∧ 1 < √((n + 2 : ℕ) : ℝ) ∧
    ¬ ∃ N : (Fin (n + 2) → ℝ) → ℝ, Norma N ∧ ∀ A, Ind N A (frob A) := by
  have h : 1 < √((n + 2 : ℕ) : ℝ) := Real.lt_sqrt_of_sq_lt (by push_cast; nlinarith [Nat.cast_nonneg (α := ℝ) n])
  refine ⟨frob_id _, h, ?_⟩
  rintro ⟨N, hN, hA⟩
  have := (hA 1).unique (ind_id N hN)
  rw [frob_id] at this
  exact h.ne' this

/-! ## Izpitna naloga 3 -/

/-- Norma N(x) = 2|x₁| + 3|x₂|. -/
def N3 (x : Fin 2 → ℝ) : ℝ := 2 * |x 0| + 3 * |x 1|
/-- Pomožno: N je norma.
pomozno -/
theorem n3 : Norma N3 where
  poz x := by unfold N3; positivity
  nic x := by
    unfold N3
    refine ⟨fun h => ?_, fun h => by simp [h]⟩
    have h0 := abs_nonneg (x 0)
    have h1 := abs_nonneg (x 1)
    have k0 : x 0 = 0 := abs_eq_zero.1 (by linarith)
    have k1 : x 1 = 0 := abs_eq_zero.1 (by linarith)
    rw [vek2 x, k0, k1]; ext i; fin_cases i <;> rfl
  hom a x := by simp only [N3, Pi.smul_apply, smul_eq_mul, abs_mul]; ring
  tri x y := by simp only [N3, Pi.add_apply]; linarith [abs_add_le (x 0) (y 0), abs_add_le (x 1) (y 1)]

/-- Naloga 3, korak 1.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#n3-1
besedilo: »Pozitivnost: $N(x) \ge 0$ in $N(x) = 0$ natanko tedaj, ko $|x_1| = |x_2| = 0$, torej $x = 0$.« -/
theorem n3_1 (x : Fin 2 → ℝ) : 0 ≤ N3 x ∧ (N3 x = 0 ↔ |x 0| = 0 ∧ |x 1| = 0) ∧ (N3 x = 0 ↔ x = 0) := by
  refine ⟨n3.poz x, ?_, n3.nic x⟩
  rw [n3.nic, abs_eq_zero, abs_eq_zero]
  exact ⟨fun h => by simp [h], fun h => by ext i; fin_cases i <;> simp [h.1, h.2]⟩

/-- Naloga 3, korak 2.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#n3-2
besedilo: »Homogenost: $N(\alpha x) = 2|\alpha x_1| + 3|\alpha x_2| = |\alpha|\,N(x)$.« -/
theorem n3_2 (a : ℝ) (x : Fin 2 → ℝ) : N3 (a • x) = 2 * |a * x 0| + 3 * |a * x 1| ∧ N3 (a • x) = |a| * N3 x := ⟨rfl, n3.hom a x⟩

/-- Naloga 3, korak 3.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#n3-3
besedilo: »Trikotniška neenakost: iz $|x_i + y_i| \le |x_i| + |y_i|$ sledi $N(x + y) \le 2|x_1| + 2|y_1| + 3|x_2| + 3|y_2| = N(x) + N(y)$. $N$ je norma.« -/
theorem n3_3 (x y : Fin 2 → ℝ) : (∀ i, |x i + y i| ≤ |x i| + |y i|) ∧ N3 (x + y) ≤ 2 * |x 0| + 2 * |y 0| + 3 * |x 1| + 3 * |y 1| ∧
    2 * |x 0| + 2 * |y 0| + 3 * |x 1| + 3 * |y 1| = N3 x + N3 y ∧ Norma N3 := by
  have h : 2 * |x 0| + 2 * |y 0| + 3 * |x 1| + 3 * |y 1| = N3 x + N3 y := by unfold N3; ring
  exact ⟨fun i => abs_add_le _ _, by rw [h]; exact n3.tri x y, h, n3⟩

/-- Pomožno: ostri konstanti.
pomozno -/
theorem n3_meji : IsLeast {C : ℝ | ∀ x, N3 x ≤ C * n2 x} √13 ∧ IsGreatest {c : ℝ | ∀ x, c * n2 x ≤ N3 x} 2 ∧ (∀ x, 2 * n1 x ≤ N3 x) := by
  have s13 : √(13 : ℝ) * √13 = 13 := Real.mul_self_sqrt (by norm_num)
  have p13 : 0 < √(13 : ℝ) := Real.sqrt_pos.2 (by norm_num)
  have l1 : ∀ x, 2 * n1 x ≤ N3 x := fun x => by
    rw [n1, Fin.sum_univ_two, N3]; linarith [abs_nonneg (x 1)]
  refine ⟨⟨fun x => ?_, fun C hC => ?_⟩, ⟨fun x => ?_, fun c hc => ?_⟩, l1⟩
  · rw [n2, ← Real.sqrt_mul (by norm_num), Fin.sum_univ_two]
    refine Real.le_sqrt_of_sq_le ?_
    rw [N3]; nlinarith [sq_nonneg (3 * |x 0| - 2 * |x 1|), sq_abs (x 0), sq_abs (x 1)]
  · have := hC ![2, 3]
    rw [v2, N3, show (2 : ℝ) ^ 2 + 3 ^ 2 = 13 by norm_num] at this
    norm_num at this
    exact le_of_mul_le_mul_right (by linarith) p13
  · linarith [l1 x, (veriga x).2.1]
  · have := hc ![1, 0]
    rw [v2, N3] at this
    norm_num at this
    exact this

/-- Pomožno: krogla je natanko konveksna ogrinjača oglišč.
pomozno -/
theorem romb_ogr : {x | N3 x ≤ 1} = convexHull ℝ {![1 / 2, 0], ![-1 / 2, 0], ![0, 1 / 3], ![0, -1 / 3]} := by
  apply Set.Subset.antisymm
  · intro x hx
    simp only [Set.mem_ofPred_eq, N3] at hx
    let S : Set (Fin 2 → ℝ) := {![1 / 2, 0], ![-1 / 2, 0], ![0, 1 / 3], ![0, -1 / 3]}
    let w : Fin 4 → ℝ := ![|x 0| + x 0 + (1 - 2 * |x 0| - 3 * |x 1|) / 4, |x 0| - x 0 + (1 - 2 * |x 0| - 3 * |x 1|) / 4,
      3 / 2 * (|x 1| + x 1) + (1 - 2 * |x 0| - 3 * |x 1|) / 4, 3 / 2 * (|x 1| - x 1) + (1 - 2 * |x 0| - 3 * |x 1|) / 4]
    let z : Fin 4 → (Fin 2 → ℝ) := ![![1 / 2, 0], ![-1 / 2, 0], ![0, 1 / 3], ![0, -1 / 3]]
    have a1 := le_abs_self (x 0); have a2 := neg_abs_le (x 0)
    have b1 := le_abs_self (x 1); have b2 := neg_abs_le (x 1)
    have key := (convex_convexHull ℝ S).sum_mem (t := Finset.univ) (w := w) (z := z)
      (by intro i _; fin_cases i <;> simp [w] <;> linarith) (by simp [w, Fin.sum_univ_four]; ring)
      (by intro i _; apply subset_convexHull; fin_cases i <;> simp [z, S])
    convert key using 1
    ext i; fin_cases i <;> simp [w, z, Fin.sum_univ_four] <;> ring
  · refine convexHull_min ?_ ((konveksna _).2.1 (krogla n3))
    rintro x (rfl | rfl | rfl | rfl) <;> norm_num [N3, abs_of_pos, abs_of_neg]

/-- Naloga 3, korak 4.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#n3-4
besedilo: »Enotska krogla $2|x_1| + 3|x_2| \le 1$ je romb z oglišči $(\pm\tfrac12, 0)$ in $(0, \pm\tfrac13)$; kot krogla norme je konveksna.« -/
theorem n3_4 : Konv {x | N3 x ≤ 1} ∧ {x | N3 x ≤ 1} = {x : Fin 2 → ℝ | 2 * |x 0| + 3 * |x 1| ≤ 1} ∧
    {x | N3 x ≤ 1} = convexHull ℝ {![1 / 2, 0], ![-1 / 2, 0], ![0, 1 / 3], ![0, -1 / 3]} ∧
    N3 ![1 / 2, 0] = 1 ∧ N3 ![-1 / 2, 0] = 1 ∧ N3 ![0, 1 / 3] = 1 ∧ N3 ![0, -1 / 3] = 1 := by
  refine ⟨krogla n3, rfl, romb_ogr, ?_, ?_, ?_, ?_⟩ <;> simp [N3, abs_div]

/-- Naloga 3, korak 5.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#n3-5
besedilo: »Zgornja meja: po Cauchy-Schwarzovi neenakosti za vektorja $(2, 3)$ in $(|x_1|, |x_2|)$ je $N(x) \le \sqrt{4 + 9}\,\|x\|_2 = \sqrt{13}\,\|x\|_2$. Enakost pri $x = (2, 3)$: $N(x) = 4 + 9 = 13 = \sqrt{13} \cdot \sqrt{13}$. Zato $C = \sqrt{13} \approx 3{,}61$.« -/
theorem n3_5 : (∀ x, N3 x ≤ √(4 + 9) * n2 x) ∧ N3 ![2, 3] = 4 + 9 ∧ (4 : ℝ) + 9 = 13 ∧ (13 : ℝ) = √13 * √13 ∧ n2 ![2, 3] = √13 ∧
    IsLeast {C : ℝ | ∀ x, N3 x ≤ C * n2 x} √13 ∧ |√13 - 3.61| < 0.005 := by
  have h : (4 : ℝ) + 9 = 13 := by norm_num
  refine ⟨by rw [h]; exact n3_meji.1.1, by simp [N3]; norm_num, h, (Real.mul_self_sqrt (by norm_num)).symm, by rw [v2]; norm_num, n3_meji.1, ?_⟩
  have a : 3.605 < √(13 : ℝ) := Real.lt_sqrt_of_sq_lt (by norm_num)
  have b : √(13 : ℝ) < 3.615 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  rw [abs_lt]; constructor <;> linarith

/-- Naloga 3, korak 6.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#n3-6
besedilo: »Spodnja meja: $N(x) \ge 2|x_1| + 2|x_2| = 2\|x\|_1 \ge 2\|x\|_2$. Enakost pri $x = (1, 0)$: $N(x) = 2 = 2\|x\|_2$. Zato $c = 2$.« -/
theorem n3_6 : (∀ x, 2 * n1 x ≤ N3 x ∧ 2 * n2 x ≤ 2 * n1 x) ∧ N3 ![1, 0] = 2 ∧ 2 * n2 ![1, 0] = 2 ∧ IsGreatest {c : ℝ | ∀ x, c * n2 x ≤ N3 x} 2 :=
  ⟨fun x => ⟨n3_meji.2.2 x, by linarith [(veriga x).2.1]⟩, by simp [N3], by rw [v2]; norm_num, n3_meji.2.1⟩

/-- Naloga 3, korak 7.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#n3-7
besedilo: »Paralelogramsko pravilo za $x = (1, 0)$, $y = (0, 1)$: $N(x + y) = N(x - y) = 5$, leva stran je $25 + 25 = 50$; desna je $2 \cdot 2^2 + 2 \cdot 3^2 = 26$.« -/
theorem n3_7 : N3 (![1, 0] + ![0, 1]) = 5 ∧ N3 (![1, 0] - ![0, 1]) = 5 ∧ (5 : ℝ) ^ 2 + 5 ^ 2 = 25 + 25 ∧ (25 : ℝ) + 25 = 50 ∧
    2 * N3 ![1, 0] ^ 2 + 2 * N3 ![0, 1] ^ 2 = 2 * 2 ^ 2 + 2 * 3 ^ 2 ∧ (2 : ℝ) * 2 ^ 2 + 2 * 3 ^ 2 = 26 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num [N3]

/-- Naloga 3, odgovor: N ne izvira iz skalarnega produkta (simetrične bilinearne forme).
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#n3-8
besedilo: »Odgovor: $N$ je norma z enotsko kroglo v obliki romba z oglišči $(\pm\tfrac12, 0)$, $(0, \pm\tfrac13)$; velja $2\|x\|_2 \le N(x) \le \sqrt{13}\,\|x\|_2$ in mej ni mogoče izboljšati. Ker $50 \ne 26$, $N$ ne izvira iz skalarnega produkta.« -/
theorem n3_8 : Norma N3 ∧ {x | N3 x ≤ 1} = convexHull ℝ {![1 / 2, 0], ![-1 / 2, 0], ![0, 1 / 3], ![0, -1 / 3]} ∧
    (∀ x, 2 * n2 x ≤ N3 x ∧ N3 x ≤ √13 * n2 x) ∧ IsGreatest {c : ℝ | ∀ x, c * n2 x ≤ N3 x} 2 ∧
    IsLeast {C : ℝ | ∀ x, N3 x ≤ C * n2 x} √13 ∧ (50 : ℝ) ≠ 26 ∧
    ¬ ∃ B : (Fin 2 → ℝ) →ₗ[ℝ] (Fin 2 → ℝ) →ₗ[ℝ] ℝ, ∀ x, N3 x ^ 2 = B x x := by
  refine ⟨n3, romb_ogr, fun x => ⟨n3_meji.2.1.1 x, n3_meji.1.1 x⟩, n3_meji.2.1, n3_meji.1, by norm_num, ?_⟩
  rintro ⟨B, hB⟩
  have h1 := hB (![1, 0] + ![0, 1])
  have h2 := hB (![1, 0] - ![0, 1])
  have h3 := hB ![1, 0]
  have h4 := hB ![0, 1]
  rw [n3_7.1] at h1
  rw [n3_7.2.1] at h2
  simp only [map_add, map_sub, LinearMap.add_apply, LinearMap.sub_apply] at h1 h2
  have h5 := n3_7.2.2.2.2.1
  rw [h3, h4] at h5
  linarith

/-! ## Slika in bolj natančno -/

/-- Enotska krogla ‖·‖_∞.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#slika-kvadrat
besedilo: »Zunanji kvadrat z oglišči v $(\pm 1, \pm 1)$ je krogla $\|x\|_\infty \le 1$.« -/
theorem slika_kvadrat (x y : ℝ) : ni ![x, y] ≤ 1 ↔ (-1 ≤ x ∧ x ≤ 1) ∧ (-1 ≤ y ∧ y ≤ 1) := by rw [vi, max_le_iff, abs_le, abs_le]

/-- Romb: krogla ‖·‖₁ je presek štirih polravnin, oglišča imajo normo 1.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#slika-romb
besedilo: »Črtkani romb z oglišči v $(\pm 1, 0)$ in $(0, \pm 1)$ je krogla $\|x\|_1 \le 1$.« -/
theorem slika_romb (x y : ℝ) : (n1 ![x, y] ≤ 1 ↔ (x + y ≤ 1 ∧ x - y ≤ 1) ∧ (-x + y ≤ 1 ∧ -x - y ≤ 1)) ∧
    n1 ![1, 0] = 1 ∧ n1 ![-1, 0] = 1 ∧ n1 ![0, 1] = 1 ∧ n1 ![0, -1] = 1 := by
  refine ⟨?_, by rw [v1]; norm_num, by rw [v1]; norm_num, by rw [v1]; norm_num, by rw [v1]; norm_num⟩
  rw [v1]
  constructor
  · intro h
    have a := le_abs_self x
    have b := neg_abs_le x
    have c := le_abs_self y
    have d := neg_abs_le y
    exact ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩
  · rintro ⟨⟨h1, h2⟩, h3, h4⟩
    rcases abs_cases x with ⟨h, _⟩ | ⟨h, _⟩ <;> rcases abs_cases y with ⟨k, _⟩ | ⟨k, _⟩ <;> rw [h, k] <;> linarith

/-- Krog poteka skozi oglišča romba in leži med rombom in kvadratom.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#slika-krog
besedilo: »Krog $\|x\|_2 \le 1$ poteka skozi štiri oglišča romba in leži med rombom in kvadratom.« -/
theorem slika_krog : (n2 ![1, 0] = 1 ∧ n2 ![-1, 0] = 1 ∧ n2 ![0, 1] = 1 ∧ n2 ![0, -1] = 1) ∧
    {x : Fin 2 → ℝ | n1 x ≤ 1} ⊆ {x | n2 x ≤ 1} ∧ {x : Fin 2 → ℝ | n2 x ≤ 1} ⊆ {x | ni x ≤ 1} := by
  refine ⟨?_, vcrtan⟩
  rw [v2, v2, v2, v2]; norm_num

/-- Slika enotskega kroga je elipsa z glavnima smerema (1, 3)/√10, (3, −1)/√10 in polosema √45, √5; izometrija preslika krog v krog z istim polmerom.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#slika-elipsa
besedilo: »$A$ preslika enotski krog v elipso. Pri $A = \begin{pmatrix} 3 & 0 \\ 4 & 5 \end{pmatrix}$ ima elipsa polosi $\sqrt{45}$ in $\sqrt5$, ker sta to korena lastnih vrednosti $A^{\mathsf T}A$. Daljša polos je $\|A\|_2$. Izometrija pa krog preslika spet v krog z istim polmerom« -/
theorem slika_elipsa : (fun v : Fin 2 → ℝ => !![3, 0; 4, 5] *ᵥ v) '' {v | n2 v = 1} =
      {w | ((w 0 + 3 * w 1) / √10 / √45) ^ 2 + ((3 * w 0 - w 1) / √10 / √5) ^ 2 = 1} ∧
    (∀ l, LV (!![3, 0; 4, 5]ᵀ * !![3, 0; 4, 5]) l ↔ l = 45 ∨ l = 5) ∧ √5 < √45 ∧ Ind n2 !![3, 0; 4, 5] √45 ∧
    ∀ f : (Fin 2 → ℝ) → (Fin 2 → ℝ), Izo f → ∀ c r, f '' {x | n2 (x - c) = r} = {y | n2 (y - f c) = r} := by
  refine ⟨?_, ?_, Real.sqrt_lt_sqrt (by norm_num) (by norm_num), a_n.2.2.2.2, fun f hf c r => ?_⟩
  · have s1 : (√10 : ℝ) ^ 2 = 10 := Real.sq_sqrt (by norm_num)
    have s2 : (√45 : ℝ) ^ 2 = 45 := Real.sq_sqrt (by norm_num)
    have s3 : (√5 : ℝ) ^ 2 = 5 := Real.sq_sqrt (by norm_num)
    have e : ∀ a b : ℝ, (a / √10 / √45) ^ 2 + (b / √10 / √5) ^ 2 = a ^ 2 / 450 + b ^ 2 / 50 := fun a b => by
      rw [div_pow, div_pow, div_pow, div_pow, s1, s2, s3]; ring
    have k : ∀ v : Fin 2 → ℝ, n2 v = 1 ↔ v 0 ^ 2 + v 1 ^ 2 = 1 := fun v => by rw [n2, Real.sqrt_eq_one, Fin.sum_univ_two]
    ext w
    simp only [Set.mem_image, Set.mem_ofPred_eq, e, k]
    constructor
    · rintro ⟨v, hv, rfl⟩
      simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]; linear_combination hv
    · intro h
      refine ⟨![w 0 / 3, (w 1 - 4 * w 0 / 3) / 5], by simp; linear_combination h, ?_⟩
      ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> ring
  · intro l; rw [p2_3.1]; exact lv2 _ _ _ _ _ _ (by norm_num) (by norm_num) l
  · obtain ⟨Q, b, hQ, rfl⟩ := (izo f).1 hf
    have hQ' : Q * Qᵀ = 1 := mul_eq_one_comm.1 hQ
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩; exact (hf x c).trans hx
    · intro hy
      have q : Q *ᵥ (Qᵀ *ᵥ (y - b)) + b = y := by rw [Matrix.mulVec_mulVec, hQ', Matrix.one_mulVec, sub_add_cancel]
      refine ⟨Qᵀ *ᵥ (y - b), ?_, q⟩
      have := hf (Qᵀ *ᵥ (y - b)) c
      simp only [q] at this
      exact this.symm.trans hy

example := slika_elipsa.2.2.2.2 (fun x => Ro 1 *ᵥ x) ((izo_lin _).2 (by
  have := Real.sin_sq_add_cos_sq 1
  ext i j; fin_cases i <;> fin_cases j <;> simp [Ro, Matrix.mul_apply, Fin.sum_univ_two] <;> linarith)) (![1, 2]) 3

/-- Trikotniška neenakost za ‖·‖₂.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#trikotniska
besedilo: »**Trikotniška neenakost za $\|\cdot\|_2$.** Iz Cauchy-Schwarzove neenakosti $|\langle x, y\rangle| \le \|x\|\,\|y\|$:« -/
theorem trikotniska {n : ℕ} (x y : Fin n → ℝ) : |x ⬝ᵥ y| ≤ n2 x * n2 y ∧ n2 (x + y) ^ 2 = n2 x ^ 2 + 2 * (x ⬝ᵥ y) + n2 y ^ 2 ∧
    n2 (x + y) ^ 2 ≤ (n2 x + n2 y) ^ 2 := by
  refine ⟨?_, ?_, pow_le_pow_left₀ ((nor2 n).poz _) ((nor2 n).tri x y) 2⟩
  · refine abs_le_of_sq_le_sq ?_ (mul_nonneg ((nor2 n).poz _) ((nor2 n).poz _))
    rw [mul_pow, n2_sq, n2_sq]
    have := Finset.sum_mul_sq_le_sq_mul_sq Finset.univ x y
    simpa [dotProduct, sq] using this
  · rw [n2_sq, n2_sq, n2_sq, add_dotProduct, dotProduct_add, dotProduct_add, dotProduct_comm y x]; ring

/-- Kvadrat vsote v ‖·‖₂.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#trikotniska-kvadrat
besedilo: »$$\|x + y\|^2 = \|x\|^2 + 2\langle x, y\rangle + \|y\|^2 \le (\|x\| + \|y\|)^2.$$« -/
theorem trikotniska_kvadrat {n : ℕ} (x y : Fin n → ℝ) : n2 (x + y) ^ 2 = n2 x ^ 2 + 2 * (x ⬝ᵥ y) + n2 y ^ 2 ∧
    n2 x ^ 2 + 2 * (x ⬝ᵥ y) + n2 y ^ 2 ≤ (n2 x + n2 y) ^ 2 := by
  have h := trikotniska x y
  exact ⟨h.2.1, by rw [← h.2.1]; exact h.2.2⟩

/-- Norma ‖·‖₁ krši paralelogramsko pravilo.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#paralelogram
besedilo: »Za $\|\cdot\|_1$ in $x = (1, 0)$, $y = (0, 1)$ je leva stran $8$, desna $4$; zato $\|\cdot\|_1$ ni porojena s skalarnim produktom.« -/
theorem paralelogram : n1 (![1, 0] + ![0, 1] : Fin 2 → ℝ) ^ 2 + n1 (![1, 0] - ![0, 1] : Fin 2 → ℝ) ^ 2 = 8 ∧
    2 * n1 ![1, 0] ^ 2 + 2 * n1 ![0, 1] ^ 2 = 4 ∧ ¬ ∃ B : (Fin 2 → ℝ) →ₗ[ℝ] (Fin 2 → ℝ) →ₗ[ℝ] ℝ, ∀ x, n1 x ^ 2 = B x x := by
  have h8 : n1 (![1, 0] + ![0, 1] : Fin 2 → ℝ) ^ 2 + n1 (![1, 0] - ![0, 1] : Fin 2 → ℝ) ^ 2 = 8 := by
    rw [n1, n1, Fin.sum_univ_two, Fin.sum_univ_two]; norm_num
  have h4 : 2 * n1 ![1, 0] ^ 2 + 2 * n1 ![0, 1] ^ 2 = 4 := by rw [v1, v1]; norm_num
  refine ⟨h8, h4, ?_⟩
  rintro ⟨B, hB⟩
  rw [hB, hB] at h8 h4
  simp only [map_add, map_sub, LinearMap.add_apply, LinearMap.sub_apply] at h8
  linarith

/-- Jordan-von Neumannov izrek: norma izvira iz (simetrične, pozitivno definitne) bilinearne forme natanko tedaj, ko velja paralelogramsko pravilo.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#paralelogramsko-pravilo
besedilo: »**Katere norme izvirajo iz skalarnega produkta.** Natanko tiste, ki zadoščajo paralelogramskemu pravilu $\|x + y\|^2 + \|x - y\|^2 = 2\|x\|^2 + 2\|y\|^2$.« -/
theorem paralelogramsko_pravilo {V : Type*} [AddCommGroup V] [Module ℝ V] (N : V → ℝ) (hN : Norma N) :
    (∃ B : V →ₗ[ℝ] V →ₗ[ℝ] ℝ, (∀ x y, B x y = B y x) ∧ (∀ x, x ≠ 0 → 0 < B x x) ∧ ∀ x, N x = √(B x x)) ↔
      ∀ x y, N (x + y) ^ 2 + N (x - y) ^ 2 = 2 * N x ^ 2 + 2 * N y ^ 2 := by
  constructor
  · rintro ⟨B, -, hp, hB⟩ x y
    have h : ∀ x, N x ^ 2 = B x x := fun x => by
      rw [hB, Real.sq_sqrt]
      rcases eq_or_ne x 0 with rfl | hx
      · simp
      · exact (hp x hx).le
    simp only [h, map_add, map_sub, LinearMap.add_apply, LinearMap.sub_apply]; ring
  · intro h
    let : Norm V := ⟨N⟩
    have core : NormedSpace.Core ℝ V :=
      { norm_nonneg := hN.poz, norm_smul := fun a x => hN.hom a x, norm_triangle := hN.tri, norm_eq_zero_iff := hN.nic }
    let : NormedAddCommGroup V := NormedAddCommGroup.ofCore core
    let : NormedSpace ℝ V := NormedSpace.ofCore core
    let : InnerProductSpace ℝ V := InnerProductSpace.ofNorm ℝ (fun x y => by
      have := h x y
      change N (x + y) * N (x + y) + N (x - y) * N (x - y) = 2 * (N x * N x + N y * N y)
      linarith)
    refine ⟨innerₗ V, fun x y => real_inner_comm y x, fun x hx => real_inner_self_pos.2 hx, fun x => ?_⟩
    exact norm_eq_sqrt_real_inner x

example := paralelogramsko_pravilo (n2 (n := 2)) (nor2 2)

/-- Poljubni normi na končnorazsežnem prostoru sta ekvivalentni in imata ista konvergentna zaporedja.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#ekvivalentnost-splosno
besedilo: »**Ekvivalentnost norm.** V končnorazsežnem prostoru za poljubni normi obstajata $c, C > 0$, da $c\|x\| \le \|x\|' \le C\|x\|$.« -/
theorem ekvivalentnost_splosno {V : Type*} [AddCommGroup V] [Module ℝ V] [FiniteDimensional ℝ V] (N K : V → ℝ) (hN : Norma N) (hK : Norma K) :
    (∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ x, c * N x ≤ K x ∧ K x ≤ C * N x) ∧
    ∀ (u : ℕ → V) (a : V), Filter.Tendsto (fun k => N (u k - a)) Filter.atTop (nhds 0) ↔ Filter.Tendsto (fun k => K (u k - a)) Filter.atTop (nhds 0) := by
  have key : ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ x, c * N x ≤ K x ∧ K x ≤ C * N x := by
    have b := Module.finBasis ℝ V
    generalize Module.finrank ℝ V = m at b
    have e := b.equivFun.symm
    have p : ∀ {L : V → ℝ}, Norma L → Norma (fun x => L (e x)) := fun hL =>
      ⟨fun x => hL.poz _, fun x => by rw [hL.nic, e.map_eq_zero_iff], fun a x => by rw [e.map_smul, hL.hom], fun x y => by rw [e.map_add]; exact hL.tri _ _⟩
    cases m with
    | zero =>
      refine ⟨1, 1, one_pos, one_pos, fun x => ?_⟩
      have : x = 0 := by rw [← e.apply_symm_apply x, Subsingleton.elim (e.symm x) 0, map_zero]
      rw [this, (hN.nic 0).2 rfl, (hK.nic 0).2 rfl]; simp
    | succ m =>
      obtain ⟨c, C, hc, hC, h⟩ := (obstoj _ _ (p hN) (p hK) 1).2
      exact ⟨c, C, hc, hC, fun x => by simpa using h (e.symm x)⟩
  refine ⟨key, fun u a => ?_⟩
  obtain ⟨c, C, hc, hC, h⟩ := key
  constructor <;> intro t
  · exact squeeze_zero (fun k => hK.poz _) (fun k => (h _).2) (by simpa using t.const_mul C)
  · refine squeeze_zero (fun k => hN.poz _) (fun k => (?_ : _ ≤ c⁻¹ * K (u k - a))) (by simpa using t.const_mul c⁻¹)
    rw [inv_mul_eq_div, le_div_iff₀' hc]; exact (h _).1

example := ekvivalentnost_splosno (n1 (n := 3)) ni (nor1 3) (nori 3)

/-- Ekvivalentnost norm ‖·‖₁ in ‖·‖₂.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#ekvivalentnost
besedilo: »Na $\mathbb{R}^n$ na primer $\|x\|_2 \le \|x\|_1 \le \sqrt{n}\,\|x\|_2$« -/
theorem ekvivalentnost {n : ℕ} (x : Fin n → ℝ) : n2 x ≤ n1 x ∧ n1 x ≤ √n * n2 x := (veriga x).2

/-- Formula za ‖A‖₂.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#formula-2
besedilo: »**Formula za $\|A\|_2$.** $\|Ax\|_2^2 = \langle A^{\mathsf T}Ax, x\rangle$. Po spektralnem izreku ima $A^{\mathsf T}A$ ortonormirano bazo lastnih vektorjev z lastnimi vrednostmi $\mu_i \ge 0$. Za $x = \sum c_i u_i$ je $\langle A^{\mathsf T}Ax, x\rangle = \sum \mu_i c_i^2 \le \mu_{\max}\|x\|^2$, enakost pri lastnem vektorju za $\mu_{\max}$.« -/
theorem formula_2 {n : ℕ} (A : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ) : (∀ x, n2 (A *ᵥ x) ^ 2 = ((Aᵀ * A) *ᵥ x) ⬝ᵥ x) ∧
    ∃ (U : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ) (m : Fin (n + 1) → ℝ), Uᵀ * U = 1 ∧ (∀ i, 0 ≤ m i) ∧ (∀ i, (Aᵀ * A) *ᵥ U.col i = m i • U.col i) ∧
      (∀ x, ((Aᵀ * A) *ᵥ x) ⬝ᵥ x = ∑ i, m i * (Uᵀ *ᵥ x) i ^ 2) ∧
      ∃ k, (∀ i, m i ≤ m k) ∧ (∀ x, ((Aᵀ * A) *ᵥ x) ⬝ᵥ x ≤ m k * n2 x ^ 2) ∧
        ((Aᵀ * A) *ᵥ U.col k) ⬝ᵥ U.col k = m k * n2 (U.col k) ^ 2 := by
  refine ⟨fun x => by rw [n2_sq, ax2, dotProduct_comm], ?_⟩
  obtain ⟨Q, d, hQ, hA⟩ := spekter (Aᵀ * A) (by rw [Matrix.transpose_mul, Matrix.transpose_transpose])
  have hg : ∀ x, ((Aᵀ * A) *ᵥ x) ⬝ᵥ x = ∑ i, d i * (Qᵀ *ᵥ x) i ^ 2 := fun x => by rw [dotProduct_comm]; exact glavne hA x
  refine ⟨Q, d, hQ, fun i => ata A _ (lv_diag hQ hA i), stolpci hQ hA, hg, ?_⟩
  obtain ⟨k, hk⟩ := Finite.exists_max d
  refine ⟨k, hk, fun x => ?_, ?_⟩
  · rw [hg, n2_sq, ← ohr' hQ x, dotProduct, Finset.mul_sum]
    refine Finset.sum_le_sum fun i _ => ?_
    rw [← sq]
    exact mul_le_mul_of_nonneg_right (hk i) (sq_nonneg _)
  · rw [stolpci hQ hA, smul_dotProduct, smul_eq_mul, n2_sq]

/-- Izometrija z f(0) = 0 ohranja skalarni produkt in je linearna z ortogonalno matriko.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#izometrije-dokaz
besedilo: »**Izometrije.** Naj bo $f$ izometrija z $f(0) = 0$. Iz $\|f(x)\| = \|x\|$ in $\|f(x) - f(y)\| = \|x - y\|$ s polarizacijo sledi $\langle f(x), f(y)\rangle = \langle x, y\rangle$. Slike ortonormirane baze so ortonormirane; razvoj $f(x)$ po njih pokaže, da je $f$ linearna z ortogonalno matriko. Za splošno $f$ vzamemo $b = f(0)$ in obravnavamo $x \mapsto f(x) - b$.« -/
theorem izometrije_dokaz {n : ℕ} (f : (Fin n → ℝ) → (Fin n → ℝ)) (h : Izo f) : (f 0 = 0 → (∀ x, n2 (f x) = n2 x) ∧ (∀ x y, f x ⬝ᵥ f y = x ⬝ᵥ y) ∧
    ∃ Q : Matrix (Fin n) (Fin n) ℝ, Qᵀ * Q = 1 ∧ ∀ x, f x = Q *ᵥ x) ∧ ∃ Q : Matrix (Fin n) (Fin n) ℝ, Qᵀ * Q = 1 ∧ ∀ x, f x - f 0 = Q *ᵥ x := by
  obtain ⟨Q, b, hQ, rfl⟩ := (izo f).1 h
  refine ⟨fun h0 => ?_, Q, hQ, fun x => by simp⟩
  have hb : b = 0 := by simpa using h0
  subst hb
  simp only [add_zero]
  exact ⟨fun x => (n2_eq _ _).2 (ohr hQ x x), ohr hQ, Q, hQ, fun x => rfl⟩

example := izometrije_dokaz (n := 2) id (fun _ _ => rfl)

/-! ## Preveri se -/

/-- Krog je enotska krogla ‖·‖₂, ne ‖·‖_∞.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#kviz-1a
besedilo: »Krog je enotska krogla norme $\|\cdot\|_2$, ne $\|\cdot\|_\infty$.« -/
theorem kviz_1a (x y : ℝ) : (n2 ![x, y] ≤ 1 ↔ x ^ 2 + y ^ 2 ≤ 1) ∧ ni ![1, 1] ≤ 1 ∧ ¬ n2 ![1, 1] ≤ 1 := by
  have h : ∀ x y : ℝ, n2 ![x, y] ≤ 1 ↔ x ^ 2 + y ^ 2 ≤ 1 := fun x y => by rw [v2, Real.sqrt_le_iff]; simp
  refine ⟨h x y, by rw [vi]; norm_num, by rw [h]; norm_num⟩

/-- Romb.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#kviz-1b
besedilo: »To je romb norme $\|\cdot\|_1$: tam je vsota absolutnih vrednosti največ $1$.« -/
theorem kviz_1b (x y : ℝ) : n1 ![x, y] ≤ 1 ↔ |x| + |y| ≤ 1 := by rw [v1]

/-- Kvadrat.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#kviz-1
besedilo: »$\max(|x_1|, |x_2|) \le 1$ pomeni $-1 \le x_1 \le 1$ in $-1 \le x_2 \le 1$: kvadrat s stranicami, vzporednimi osema.« -/
theorem kviz_1 (x y : ℝ) : max |x| |y| ≤ 1 ↔ (-1 ≤ x ∧ x ≤ 1) ∧ (-1 ≤ y ∧ y ≤ 1) := by rw [max_le_iff, abs_le, abs_le]

/-- Ocena norme (10; 0,1; 0,2).
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#kviz-2
besedilo: »$\sqrt{100 + 0{,}01 + 0{,}04} = \sqrt{100{,}05} \approx 10{,}0025$. Majhne koordinate dolžino komaj spremenijo.« -/
theorem kviz_2 : n2 ![10, 0.1, 0.2] = √(100 + 0.01 + 0.04) ∧ (100 : ℝ) + 0.01 + 0.04 = 100.05 ∧ |√100.05 - 10.0025| < 0.00005 := by
  refine ⟨by rw [v2']; norm_num, by norm_num, ?_⟩
  have a : 10.00245 < √(100.05 : ℝ) := Real.lt_sqrt_of_sq_lt (by norm_num)
  have b : √(100.05 : ℝ) < 10.00255 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  rw [abs_lt]; constructor <;> linarith

/-- Omejenost ne zadošča za konveksnost.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#kviz-3b
besedilo: »Omejenost ne zadošča: kolobar $1 \le \|x\|_2 \le 2$ je omejen, a ni konveksen.« -/
theorem kviz_3b : Bornology.IsBounded {x : Fin 2 → ℝ | 1 ≤ n2 x ∧ n2 x ≤ 2} ∧ ¬ Konv {x : Fin 2 → ℝ | 1 ≤ n2 x ∧ n2 x ≤ 2} := by
  refine ⟨isBounded_iff_forall_norm_le.2 ⟨2, fun x hx => (pi_norm_le_iff_of_nonneg zero_le_two).2 fun i => ?_⟩, ?_⟩
  · exact (ni_ge x i).trans ((veriga x).1.trans hx.2)
  intro h
  have e : √((2 : ℝ) ^ 2) = 2 := Real.sqrt_sq (by norm_num)
  have h1 : n2 ![2, 0] = 2 := by rw [v2, ← e]; norm_num
  have h2 : n2 ![-2, 0] = 2 := by rw [v2, ← e]; norm_num
  have := (h ![2, 0] ⟨by rw [h1]; norm_num, h1.le⟩ ![-2, 0] ⟨by rw [h2]; norm_num, h2.le⟩ (1 / 2) (by norm_num) (by norm_num)).1
  rw [p4_2.1, v2] at this
  norm_num at this

/-- Vsota po vrsticah je ‖A‖_∞.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#kviz-4a
besedilo: »To je $\|A\|_\infty$: seštel si po vrsticah ($1 + 5 = 6$). Pri $\|A\|_1$ seštevaš po stolpcih.« -/
theorem kviz_4a : Ind ni !![1, -5; 3, 2] 6 ∧ (1 : ℝ) + 5 = 6 := ⟨indi (gr2 _ _ (by simp [Fin.sum_univ_succ]; norm_num)), by norm_num⟩

/-- Absolutne vrednosti.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#kviz-4b
besedilo: »Pozabil si absolutne vrednosti: drugi stolpec da $|-5| + |2| = 7$, ne $-3$.« -/
theorem kviz_4b : |(-5 : ℝ)| + |2| = 7 ∧ (-5 : ℝ) + 2 = -3 := by norm_num

/-- Norma ‖A‖₁.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#kviz-4
besedilo: »Vsoti absolutnih vrednosti po stolpcih sta $1 + 3 = 4$ in $5 + 2 = 7$, zato $\|A\|_1 = 7$.« -/
theorem kviz_4 : (1 : ℝ) + 3 = 4 ∧ (5 : ℝ) + 2 = 7 ∧ Ind n1 !![1, -5; 3, 2] 7 :=
  ⟨by norm_num, by norm_num, ind1 (gr2 _ _ (by simp [Fin.sum_univ_succ]; norm_num))⟩

/-- Pomožno: zrcaljenje.
pomozno -/
theorem zr : (!![0.6, 0.8; 0.8, -0.6]ᵀ * !![0.6, 0.8; 0.8, -0.6] : Matrix (Fin 2) (Fin 2) ℝ) = 1 ∧ (!![0.6, 0.8; 0.8, -0.6] : Matrix (Fin 2) (Fin 2) ℝ).det = -1 := by
  constructor
  · ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_succ] <;> norm_num
  · rw [Matrix.det_fin_two_of]; norm_num

/-- Stolpca sta ortonormirana, determinanta je −1.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#kviz-5a
besedilo: »Stolpca sta res ortonormirana, a $\det = -0{,}36 - 0{,}64 = -1$. Rotacija ima determinanto $1$.« -/
theorem kviz_5a : (!![0.6, 0.8; 0.8, -0.6]ᵀ * !![0.6, 0.8; 0.8, -0.6] : Matrix (Fin 2) (Fin 2) ℝ) = 1 ∧
    (!![0.6, 0.8; 0.8, -0.6] : Matrix (Fin 2) (Fin 2) ℝ).det = -0.36 - 0.64 ∧ (-0.36 : ℝ) - 0.64 = -1 ∧ ∀ φ, (Ro φ).det = 1 := by
  refine ⟨zr.1, by rw [zr.2]; norm_num, by norm_num, fun φ => ?_⟩
  rw [Ro, Matrix.det_fin_two_of]; linarith [Real.sin_sq_add_cos_sq φ]

/-- Ohranitev dolžin je odvisna od QᵀQ = I.
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#kviz-5b
besedilo: »Ohranitev dolžin ni odvisna od posameznih elementov, temveč od $Q^{\mathsf T}Q = I$, kar tu velja.« -/
theorem kviz_5b : (∀ Q : Matrix (Fin 2) (Fin 2) ℝ, Izo (fun x => Q *ᵥ x) ↔ Qᵀ * Q = 1) ∧
    (!![0.6, 0.8; 0.8, -0.6]ᵀ * !![0.6, 0.8; 0.8, -0.6] : Matrix (Fin 2) (Fin 2) ℝ) = 1 := ⟨izo_lin, zr.1⟩

/-- Zrcaljenje čez premico v smeri (2, 1).
trditev: UNI-UPFAMNIT-ALG2/normirani-prostori-in-konveksnost#kviz-5
besedilo: »$Q^{\mathsf T}Q = I$, torej izometrija, in $\det Q = -1$, torej zrcaljenje. Premica zrcaljenja ima smer lastnega vektorja $(2, 1)$ za lastno vrednost $1$.« -/
theorem kviz_5 : (!![0.6, 0.8; 0.8, -0.6]ᵀ * !![0.6, 0.8; 0.8, -0.6] : Matrix (Fin 2) (Fin 2) ℝ) = 1 ∧ Izo (fun x => !![0.6, 0.8; 0.8, -0.6] *ᵥ x) ∧
    (!![0.6, 0.8; 0.8, -0.6] : Matrix (Fin 2) (Fin 2) ℝ).det = -1 ∧ !![0.6, 0.8; 0.8, -0.6] *ᵥ ![2, 1] = ![(2 : ℝ), 1] ∧
    !![0.6, 0.8; 0.8, -0.6] *ᵥ ![-1, 2] = -![(-1 : ℝ), 2] := by
  refine ⟨zr.1, (izo_lin _).2 zr.1, zr.2, by rw [mv2]; norm_num, by rw [mv2]; norm_num⟩

end Evklid.Lekcije.UNI_UPFAMNIT_ALG2.NormiraniProstoriInKonveksnost
