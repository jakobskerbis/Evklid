/-
vir: content/lessons/UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave.md
sha256: 0ded50ff9dd6c26a074e13433d2d089205fbe17199969ff2a5e9748bfc85468b
Model: preslikava ℝⁿ → ℝⁿ v ortonormirani bazi je matrika `Matrix (Fin n) (Fin n) ℝ`, ⟨x, y⟩ je `x ⬝ᵥ y`, dolžina je `dol x` = √(x · x),
transponiranka `Aᵀ`; na splošnem prostoru V je adjungiranka `LinearMap.adjoint`, sebiadjungirana preslikava `LinearMap.IsSymmetric`.
`JeSeb A` in `JeOrt Q` sta definiciji iz lekcije, `LV A l`: l je lastna vrednost, `forma A x` = xᵀAx, `PD A`: forma je pozitivno
definitna, D je `diagonal d`, vsota projekcij qqᵀ je `vecMulVec`. Vrtenje za kot φ je `rot φ`. Enote (cm, dm) so izpuščene.
Ni v Leanu: poskus s testom in opis sprememb oblike, animacija, slika s folijo, besedilo o uporabi (vrstni red zavrti – raztegni – zavrti kot opis; slika kroga
je dokazana), krivulje kot risbe (elipsa in hiperbola sta enačbi), kot 53,1° (dokazan je cos φ = 0,6), kompleksna verzija spektralnega izreka (hermitske, normalne in unitarne preslikave), dokaz z
indukcijo kot postopek (izrek je dokazan), Sylvestrov zakon vztrajnosti in splošni Sylvestrov kriterij, našteto znanje za izpit.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFMF_ALGEBRA2.SebiadjungiraneInOrtogonalnePreslikave

open Matrix

/-- Dolžina vektorja, √(x · x). -/
noncomputable def dol {n : ℕ} (x : Fin n → ℝ) : ℝ := √(x ⬝ᵥ x)
/-- Kvadratna forma x ↦ xᵀAx. -/
def forma {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (x : Fin n → ℝ) : ℝ := x ⬝ᵥ (A *ᵥ x)
/-- Število l je lastna vrednost matrike A. -/
def LV {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (l : ℝ) : Prop := ∃ v : Fin n → ℝ, v ≠ 0 ∧ A *ᵥ v = l • v
/-- Forma matrike A je pozitivno definitna. -/
def PD {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : Prop := ∀ x : Fin n → ℝ, x ≠ 0 → 0 < forma A x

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
/-- Pomožno: iz A = QDQᵀ sledi QᵀAQ = D in obratno.
pomozno -/
theorem diag {n : ℕ} {Q A : Matrix (Fin n) (Fin n) ℝ} {d : Fin n → ℝ} (h : Qᵀ * Q = 1) :
    A = Q * diagonal d * Qᵀ ↔ Qᵀ * A * Q = diagonal d := by
  have h' : Q * Qᵀ = 1 := mul_eq_one_comm.1 h
  constructor
  · rintro rfl
    calc Qᵀ * (Q * diagonal d * Qᵀ) * Q = (Qᵀ * Q) * diagonal d * (Qᵀ * Q) := by simp only [Matrix.mul_assoc]
      _ = diagonal d := by rw [h, Matrix.one_mul, Matrix.mul_one]
  · intro h1
    calc A = (Q * Qᵀ) * A * (Q * Qᵀ) := by rw [h', Matrix.one_mul, Matrix.mul_one]
      _ = Q * (Qᵀ * A * Q) * Qᵀ := by simp only [Matrix.mul_assoc]
      _ = Q * diagonal d * Qᵀ := by rw [h1]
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
/-- Pomožno: definitnost in lastne vrednosti.
pomozno -/
theorem pd_lv {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : Aᵀ = A) : PD A ↔ ∀ l, LV A l → 0 < l := by
  constructor
  · rintro hp l ⟨v, hv, h1⟩
    have h2 := hp v hv
    rw [forma, h1, dotProduct_smul, smul_eq_mul] at h2
    exact (mul_pos_iff_of_pos_right (dpos hv)).1 h2
  · intro hl x hx
    obtain ⟨Q, d, hQ, hA⟩ := spekter A h
    rw [glavne hA]
    have hd : ∀ i, 0 < d i := fun i => hl _ (lv_diag hQ hA i)
    have hu : Qᵀ *ᵥ x ≠ 0 := fun h0 => by
      have := ohr' hQ x
      rw [h0, dotProduct_zero] at this; exact (dpos hx).ne this
    obtain ⟨i, hi⟩ := Function.ne_iff.1 hu
    refine Finset.sum_pos' (fun j _ => mul_nonneg (hd j).le (sq_nonneg _)) ⟨i, Finset.mem_univ i, mul_pos (hd i) ?_⟩
    exact lt_of_le_of_ne (sq_nonneg _) (pow_ne_zero 2 hi).symm
/-- Pomožno: kompleksna lastna vrednost realne simetrične matrike (zA pomeni konjugirani vektor).
pomozno -/
theorem kompl {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : Aᵀ = A) (l : ℂ) (z : Fin n → ℂ) (hz : z ≠ 0)
    (h1 : A.map Complex.ofReal *ᵥ z = l • z) :
    star (star z ⬝ᵥ (A.map Complex.ofReal *ᵥ z)) = star z ⬝ᵥ (A.map Complex.ofReal *ᵥ z) ∧
    star z ⬝ᵥ (A.map Complex.ofReal *ᵥ z) = star (A.map Complex.ofReal *ᵥ z) ⬝ᵥ z ∧
    star z ⬝ᵥ (A.map Complex.ofReal *ᵥ z) = l * (star z ⬝ᵥ z) ∧
    star (A.map Complex.ofReal *ᵥ z) ⬝ᵥ z = star l * (star z ⬝ᵥ z) ∧
    star z ⬝ᵥ z = ((∑ i, ‖z i‖ ^ 2 : ℝ) : ℂ) ∧ 0 < ∑ i, ‖z i‖ ^ 2 ∧ star l = l ∧ l.im = 0 := by
  have hH : (A.map Complex.ofReal)ᴴ = A.map Complex.ofReal := by
    ext i j
    simp only [Matrix.conjTranspose_apply, Matrix.map_apply, Complex.star_def, Complex.conj_ofReal]
    rw [← Matrix.transpose_apply A, h]
  have e1 : star z ⬝ᵥ (A.map Complex.ofReal *ᵥ z) = star (A.map Complex.ofReal *ᵥ z) ⬝ᵥ z := by
    rw [Matrix.star_mulVec, hH, Matrix.dotProduct_mulVec]
  have e2 : star z ⬝ᵥ (A.map Complex.ofReal *ᵥ z) = l * (star z ⬝ᵥ z) := by rw [h1, dotProduct_smul, smul_eq_mul]
  have e3 : star (A.map Complex.ofReal *ᵥ z) ⬝ᵥ z = star l * (star z ⬝ᵥ z) := by rw [h1, star_smul, smul_dotProduct, smul_eq_mul]
  have e4 : star z ⬝ᵥ z = ((∑ i, ‖z i‖ ^ 2 : ℝ) : ℂ) := by
    rw [dotProduct]; push_cast
    exact Finset.sum_congr rfl fun i _ => by
      rw [Pi.star_apply, Complex.star_def, mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq]; push_cast; rfl
  have e5 : 0 < ∑ i, ‖z i‖ ^ 2 := by
    obtain ⟨i, hi⟩ := Function.ne_iff.1 hz
    have hi' : 0 < ‖z i‖ := norm_pos_iff.2 hi
    exact Finset.sum_pos' (fun j _ => sq_nonneg _) ⟨i, Finset.mem_univ i, by positivity⟩
  have e6 : star l = l := by
    have h3 : star l * (star z ⬝ᵥ z) = l * (star z ⬝ᵥ z) := by rw [← e3, ← e1, e2]
    refine mul_right_cancel₀ ?_ h3
    rw [e4]; exact_mod_cast e5.ne'
  refine ⟨?_, e1, e2, e3, e4, e5, e6, Complex.conj_eq_iff_im.1 e6⟩
  have e7 : star (star z ⬝ᵥ z) = star z ⬝ᵥ z := by rw [e4, Complex.star_def, Complex.conj_ofReal]
  rw [e2, star_mul', e6, e7]
/-- Pomožno: pravokotnost lastnih vektorjev.
pomozno -/
theorem prav {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : Aᵀ = A) (l m : ℝ) (x y : Fin n → ℝ) (hx : A *ᵥ x = l • x) (hy : A *ᵥ y = m • y) :
    l * (x ⬝ᵥ y) = (A *ᵥ x) ⬝ᵥ y ∧ (A *ᵥ x) ⬝ᵥ y = x ⬝ᵥ (A *ᵥ y) ∧ x ⬝ᵥ (A *ᵥ y) = m * (x ⬝ᵥ y) ∧
    (l - m) * (x ⬝ᵥ y) = 0 ∧ (l ≠ m → x ⬝ᵥ y = 0) := by
  have e1 : l * (x ⬝ᵥ y) = (A *ᵥ x) ⬝ᵥ y := by rw [hx, smul_dotProduct, smul_eq_mul]
  have e2 : (A *ᵥ x) ⬝ᵥ y = x ⬝ᵥ (A *ᵥ y) := by rw [prest, h]
  have e3 : x ⬝ᵥ (A *ᵥ y) = m * (x ⬝ᵥ y) := by rw [hy, dotProduct_smul, smul_eq_mul]
  have e4 : (l - m) * (x ⬝ᵥ y) = 0 := by rw [sub_mul, e1, e2, e3, sub_self]
  exact ⟨e1, e2, e3, e4, fun hh => (mul_eq_zero.1 e4).resolve_left (sub_ne_zero.2 hh)⟩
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
theorem dt3 (a b c d e f g h k l : ℝ) : (!![a, b, c; d, e, f; g, h, k] - l • (1 : Matrix (Fin 3) (Fin 3) ℝ)).det =
    (a - l) * ((e - l) * (k - l) - f * h) - b * (d * (k - l) - f * g) + c * (d * h - (e - l) * g) := by
  simp [Matrix.det_fin_three]; ring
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
theorem f3 (a b c d e f g h k x y z : ℝ) : forma !![a, b, c; d, e, f; g, h, k] ![x, y, z] =
    a * x ^ 2 + e * y ^ 2 + k * z ^ 2 + (b + d) * x * y + (f + h) * y * z + (c + g) * x * z := by
  rw [forma, mv3, dp3]; ring
/-- Pomožno.
pomozno -/
theorem sm2 (a b t : ℝ) : t • ![a, b] = ![t * a, t * b] := by simp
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
theorem nn2 (x y : ℝ) : ![x, y] ≠ 0 ↔ ¬ (x = 0 ∧ y = 0) := by
  rw [show (0 : Fin 2 → ℝ) = ![0, 0] by ext i; fin_cases i <;> rfl, ne_eq, en2]
/-- Pomožno.
pomozno -/
theorem nn3 (x y z : ℝ) : ![x, y, z] ≠ 0 ↔ ¬ (x = 0 ∧ y = 0 ∧ z = 0) := by
  rw [show (0 : Fin 3 → ℝ) = ![0, 0, 0] by ext i; fin_cases i <;> rfl, ne_eq, en3]
/-- Pomožno: Sylvester za n = 2.
pomozno -/
theorem syl2 (a b c : ℝ) : PD !![a, b; b, c] ↔ 0 < a ∧ 0 < a * c - b ^ 2 := by
  constructor
  · intro h
    have h1 := h ![1, 0] (by rw [nn2]; norm_num)
    rw [f2] at h1
    have ha : 0 < a := by linarith
    have h2 := h ![-b, a] (by rw [nn2]; exact fun hh => ha.ne' hh.2)
    rw [f2] at h2
    refine ⟨ha, (mul_pos_iff_of_pos_left ha).1 ?_⟩
    linarith
  · rintro ⟨ha, hd⟩ x hx
    rw [vek2 x] at hx ⊢
    rw [f2]; rw [nn2] at hx
    have h1 : 0 < a * (a * x 0 ^ 2 + (b + b) * x 0 * x 1 + c * x 1 ^ 2) := by
      have e : a * (a * x 0 ^ 2 + (b + b) * x 0 * x 1 + c * x 1 ^ 2) = (a * x 0 + b * x 1) ^ 2 + (a * c - b ^ 2) * x 1 ^ 2 := by ring
      rw [e]
      by_cases hy : x 1 = 0
      · have hx0 : x 0 ≠ 0 := fun h0 => hx ⟨h0, hy⟩
        rw [hy]; have := mul_ne_zero ha.ne' hx0
        have : 0 < (a * x 0) ^ 2 := by positivity
        linarith
      · have : 0 < x 1 ^ 2 := by positivity
        have := mul_pos hd this
        linarith [sq_nonneg (a * x 0 + b * x 1)]
    exact (mul_pos_iff_of_pos_left ha).1 h1
/-- Pomožno: kriterij z determinanto in sledjo.
pomozno -/
theorem pd2 (a b c : ℝ) : PD !![a, b; b, c] ↔ 0 < a * c - b ^ 2 ∧ 0 < a + c := by
  rw [syl2]
  constructor
  · rintro ⟨ha, hd⟩
    have : 0 < a * c := by nlinarith [sq_nonneg b]
    have hc := (mul_pos_iff_of_pos_left ha).1 this
    exact ⟨hd, by linarith⟩
  · rintro ⟨hd, hs⟩
    refine ⟨?_, hd⟩
    by_contra ha
    have h1 : 0 < a * c := by nlinarith [sq_nonneg b]
    nlinarith
/-- Pomožno: polosi elipse.
pomozno -/
theorem elipsa (p q c u v : ℝ) (hp : 0 < p) (hq : 0 < q) (hc : 0 < c) :
    p * u ^ 2 + q * v ^ 2 = c ↔ (u / √(c / p)) ^ 2 + (v / √(c / q)) ^ 2 = 1 := by
  rw [div_pow, div_pow, Real.sq_sqrt (by positivity), Real.sq_sqrt (by positivity)]
  field_simp
/-- Pomožno: normirani stolpci (1, 1, 1), (1, −1, 0), (1, 1, −2).
pomozno -/
theorem qrst (r s t : ℝ) (hr : r ^ 2 = 1 / 3) (hs : s ^ 2 = 1 / 2) (ht : t ^ 2 = 1 / 6) :
    !![r, s, t; r, -s, t; r, 0, -2 * t]ᵀ * !![r, s, t; r, -s, t; r, 0, -2 * t] = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_succ] <;> first | ring1 | linear_combination 3 * hr | linear_combination 2 * hs | linear_combination 6 * ht
/-- Pomožno: 1/√k.
pomozno -/
theorem kor (k : ℝ) (hk : 0 < k) : (1 / √k) ^ 2 = 1 / k := by
  rw [div_pow, one_pow, Real.sq_sqrt hk.le]
/-- Pomožno: a² = 1.
pomozno -/
theorem kv1 {a : ℝ} (h : a ^ 2 = 1) : a = 1 ∨ a = -1 := mul_self_eq_one_iff.1 (by rw [← sq]; exact h)

/-- A je sebiadjungirana: ⟨Ax, y⟩ = ⟨x, Ay⟩. -/
def JeSeb {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : Prop := ∀ x y : Fin n → ℝ, (A *ᵥ x) ⬝ᵥ y = x ⬝ᵥ (A *ᵥ y)
/-- Q je ortogonalna: ⟨Qx, Qy⟩ = ⟨x, y⟩. -/
def JeOrt {n : ℕ} (Q : Matrix (Fin n) (Fin n) ℝ) : Prop := ∀ x y : Fin n → ℝ, (Q *ᵥ x) ⬝ᵥ (Q *ᵥ y) = x ⬝ᵥ y
/-- Vse lastne vrednosti matrike A so pozitivne. -/
def VsePoz {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : Prop := ∀ l, LV A l → 0 < l
/-- Vrtenje ravnine za kot φ. -/
noncomputable def rot (φ : ℝ) : Matrix (Fin 2) (Fin 2) ℝ := !![Real.cos φ, -Real.sin φ; Real.sin φ, Real.cos φ]
/-- Matrika vrtljivega pladnja, (1/5)(3, −4; 4, 3). -/
noncomputable def Q1 : Matrix (Fin 2) (Fin 2) ℝ := !![3 / 5, -4 / 5; 4 / 5, 3 / 5]

/-- Pomožno: sebiadjungirana je natanko simetrična.
pomozno -/
theorem seb_iff {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : JeSeb A ↔ Aᵀ = A := by
  constructor
  · intro h; exact eno fun x y => by rw [← prest, h]
  · intro h x y; rw [prest, h]
/-- Pomožno: ortogonalna natanko pri QᵀQ = I.
pomozno -/
theorem ort_iff {n : ℕ} (Q : Matrix (Fin n) (Fin n) ℝ) : JeOrt Q ↔ Qᵀ * Q = 1 := by
  constructor
  · intro h; exact eno fun x y => by rw [← Matrix.mulVec_mulVec, ← prest, h, Matrix.one_mulVec]
  · intro h; exact ohr h
/-- Pomožno: determinanta ortogonalne matrike.
pomozno -/
theorem det_ort {n : ℕ} {Q : Matrix (Fin n) (Fin n) ℝ} (h : Qᵀ * Q = 1) : (Qᵀ * Q).det = 1 ∧ (Q.det = 1 ∨ Q.det = -1) := by
  have h1 : (Qᵀ * Q).det = 1 := by rw [h, Matrix.det_one]
  refine ⟨h1, ?_⟩
  rw [Matrix.det_mul, Matrix.det_transpose] at h1
  exact mul_self_eq_one_iff.1 h1
/-- Pomožno.
pomozno -/
theorem mm2 (a b c d e f g h : ℝ) : !![a, b; c, d] * !![e, f; g, h] = !![a * e + b * g, a * f + b * h; c * e + d * g, c * f + d * h] :=
  Matrix.mul_fin_two ..
/-- Pomožno.
pomozno -/
theorem tr2 (a b c d : ℝ) : !![a, b; c, d]ᵀ = !![a, c; b, d] := by ext i j; fin_cases i <;> fin_cases j <;> rfl
/-- Pomožno.
pomozno -/
theorem em2 (a b c d e f g h : ℝ) : !![a, b; c, d] = !![e, f; g, h] ↔ (a = e ∧ b = f ∧ c = g ∧ d = h) := by
  constructor
  · intro hh
    exact ⟨congrFun (congrFun hh 0) 0, congrFun (congrFun hh 0) 1, congrFun (congrFun hh 1) 0, congrFun (congrFun hh 1) 1⟩
  · rintro ⟨rfl, rfl, rfl, rfl⟩; rfl
/-- Pomožno.
pomozno -/
theorem jd2 : (1 : Matrix (Fin 2) (Fin 2) ℝ) = !![1, 0; 0, 1] := Matrix.one_fin_two
/-- Pomožno: lastni vrednosti matrike 2 × 2.
pomozno -/
theorem lv2 (a b c d p q : ℝ) (h1 : p + q = a + d) (h2 : p * q = a * d - b * c) (l : ℝ) :
    LV !![a, b; c, d] l ↔ l = p ∨ l = q := by
  rw [lv_det, dt2, show (a - l) * (d - l) - b * c = (l - p) * (l - q) by linear_combination l * h1 - h2, mul_eq_zero,
    sub_eq_zero, sub_eq_zero]

/-! ## Razlaga -/

/-- Adjungiranka: prestavitev na drugo stran skalarnega produkta.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#adjungiranka
besedilo: »$$\langle Ax, y\rangle = \langle x, A^*y\rangle \quad \text{za vse } x, y.$$« -/
theorem adjungiranka {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V] (A : V →ₗ[ℝ] V) (x y : V) :
    inner ℝ (A x) y = inner ℝ x (LinearMap.adjoint A y) := (LinearMap.adjoint_inner_right A x y).symm

/-- Pomožno: matrika adjungiranke v poljubni ortonormirani bazi (nad ℝ ali ℂ).
pomozno -/
theorem adj_baza {𝕜 E : Type*} [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [FiniteDimensional 𝕜 E] {n : ℕ}
    (b : OrthonormalBasis (Fin n) 𝕜 E) (f : E →ₗ[𝕜] E) :
    LinearMap.toMatrix b.toBasis b.toBasis (LinearMap.adjoint f) = (LinearMap.toMatrix b.toBasis b.toBasis f)ᴴ :=
  LinearMap.toMatrix_adjoint b b f

/-- Pomožno: adjungiranka v ℂⁿ je natanko konjugirana transponiranka.
pomozno -/
theorem adj_kompl {n : ℕ} (A B : Matrix (Fin n) (Fin n) ℂ) :
    (∀ z w : Fin n → ℂ, star (A *ᵥ z) ⬝ᵥ w = star z ⬝ᵥ (B *ᵥ w)) ↔ B = Aᴴ := by
  constructor
  · intro h
    ext i j
    have := h (Pi.single i 1) (Pi.single j 1)
    rw [Matrix.star_mulVec, ← Matrix.dotProduct_mulVec] at this
    simpa [Pi.single_star] using this.symm
  · rintro rfl z w
    rw [Matrix.star_mulVec, ← Matrix.dotProduct_mulVec]

/-- Matrika adjungiranke v poljubni ortonormirani bazi je transponiranka, v kompleksnem konjugirana transponiranka; v ℝⁿ in ℂⁿ je to edina matrika s to lastnostjo.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#adjungiranka-matrika
besedilo: »V ortonormirani bazi je matrika adjungiranke kar transponirana matrika: $A^* = A^T$. Na kompleksnem prostoru je to $\overline{A}^{\,T}$ (transponiraj in konjugiraj).« -/
theorem adjungiranka_matrika {n : ℕ} (A B : Matrix (Fin n) (Fin n) ℝ) (C D : Matrix (Fin n) (Fin n) ℂ) {E F : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] [NormedAddCommGroup F] [InnerProductSpace ℂ F] [FiniteDimensional ℂ F]
    (b : OrthonormalBasis (Fin n) ℝ E) (c : OrthonormalBasis (Fin n) ℂ F) (f : E →ₗ[ℝ] E) (g : F →ₗ[ℂ] F) :
    LinearMap.toMatrix b.toBasis b.toBasis (LinearMap.adjoint f) = (LinearMap.toMatrix b.toBasis b.toBasis f)ᵀ ∧
    LinearMap.toMatrix c.toBasis c.toBasis (LinearMap.adjoint g) = ((LinearMap.toMatrix c.toBasis c.toBasis g).map star)ᵀ ∧
    ((∀ x y : Fin n → ℝ, (A *ᵥ x) ⬝ᵥ y = x ⬝ᵥ (B *ᵥ y)) ↔ B = Aᵀ) ∧
    ((∀ z w : Fin n → ℂ, star (C *ᵥ z) ⬝ᵥ w = star z ⬝ᵥ (D *ᵥ w)) ↔ D = (C.map star)ᵀ) := by
  refine ⟨?_, adj_baza c g, ⟨fun h => eno fun x y => by rw [← h, prest], ?_⟩, adj_kompl C D⟩
  · rw [adj_baza, conjTranspose_eq_transpose_of_trivial]
  · rintro rfl; exact prest A

/-- Ortogonalna preslikava ohranja dolžine in kote.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#ortogonalna
besedilo: »**ortogonalna**, če ohranja skalarni produkt: $\langle Qx, Qy\rangle = \langle x, y\rangle$. Ker sta dolžina in kot izražena s skalarnim produktom, $Q$ ohranja dolžine in kote« -/
theorem ortogonalna {n : ℕ} (Q : Matrix (Fin n) (Fin n) ℝ) (h : ∀ x y : Fin n → ℝ, (Q *ᵥ x) ⬝ᵥ (Q *ᵥ y) = x ⬝ᵥ y) (x y : Fin n → ℝ) :
    dol (Q *ᵥ x) = dol x ∧ (Q *ᵥ x) ⬝ᵥ (Q *ᵥ y) / (dol (Q *ᵥ x) * dol (Q *ᵥ y)) = x ⬝ᵥ y / (dol x * dol y) := by
  simp only [dol, h, and_self]

example := ortogonalna (1 : Matrix (Fin 2) (Fin 2) ℝ) (by simp) 0 0

/-- Pogoj v matrični obliki.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#ortogonalna-matrika
besedilo: »$$Q^T Q = I, \quad \text{torej } Q^{-1} = Q^T.$$« -/
theorem ortogonalna_matrika {n : ℕ} (Q : Matrix (Fin n) (Fin n) ℝ) (h : JeOrt Q) : Qᵀ * Q = 1 ∧ Q⁻¹ = Qᵀ :=
  ⟨(ort_iff Q).1 h, Matrix.inv_eq_left_inv ((ort_iff Q).1 h)⟩

example := ortogonalna_matrika (1 : Matrix (Fin 2) (Fin 2) ℝ) ((ort_iff _).2 (by simp))

/-- Stolpci so ortonormirani, determinanta je ±1.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#stolpci-det
besedilo: »To pomeni, da stolpci $Q$ tvorijo **ortonormirano bazo**: vsak ima dolžino $1$, vsaka dva sta pravokotna. Iz $\det(Q^T Q) = 1$ sledi $\det Q = \pm 1$« -/
theorem stolpci_det {n : ℕ} (Q : Matrix (Fin n) (Fin n) ℝ) : (Qᵀ * Q = 1 ↔ ∀ i j, Q.col i ⬝ᵥ Q.col j = if i = j then 1 else 0) ∧
    ((Qᵀ * Q).det = 1 → Q.det = 1 ∨ Q.det = -1) := by
  refine ⟨⟨st_enota, fun h => ?_⟩, fun h => ?_⟩
  · ext i j; rw [Matrix.one_apply, ← h i j]; rfl
  · rw [Matrix.det_mul, Matrix.det_transpose] at h; exact mul_self_eq_one_iff.1 h

example := (stolpci_det (1 : Matrix (Fin 2) (Fin 2) ℝ)).2 (by simp)

/-- Zrcaljenje čez premico y = x.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#zrcaljenje
besedilo: »(Odgovor: da; zrcali čez premico $y = x$, determinanta je $-1$.)« -/
theorem zrcaljenje : !![0, 1; 1, 0]ᵀ * !![0, 1; 1, 0] = (1 : Matrix (Fin 2) (Fin 2) ℝ) ∧
    (∀ x y : ℝ, !![0, 1; 1, 0] *ᵥ ![x, y] = ![y, x]) ∧ (!![0, 1; 1, 0] : Matrix (Fin 2) (Fin 2) ℝ).det = -1 := by
  refine ⟨by rw [tr2, mm2, jd2, em2]; norm_num, fun x y => by rw [mv2, en2]; constructor <;> ring, by rw [Matrix.det_fin_two_of]; norm_num⟩

/-- Pomožno.
pomozno -/
theorem povecava : (∀ x y : ℝ, dol (!![1, -1; 1, 1] *ᵥ ![x, y]) = √2 * dol ![x, y]) ∧ dol ![1, 1] = √2 ∧ dol ![-1, 1] = √2 ∧
    ![(1 : ℝ), 1] ⬝ᵥ ![-1, 1] = 0 := by
  refine ⟨fun x y => ?_, ?_, ?_, ?_⟩
  · rw [dol, dol, mv2, dp2, dp2, ← Real.sqrt_mul (by norm_num)]; congr 1; ring
  · rw [dol, dp2]; norm_num
  · rw [dol, dp2]; norm_num
  · rw [dp2]; norm_num

/-- Matrika (1, −1; 1, 1) ni ortogonalna: vrtenje za 45° in povečava za √2.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#ni-ortogonalna
besedilo: »Ni. Stolpca sta pravokotna, a vsak ima dolžino $\sqrt{2}$. Preslikava krog zavrti za $45^\circ$ in ga poveča za faktor $\sqrt{2}$, zato dolžin ne ohranja. Ortogonalna bi bila šele $\tfrac{1}{\sqrt 2}\begin{pmatrix}1&-1\\1&1\end{pmatrix}$.« -/
theorem ni_ortogonalna : ![(1 : ℝ), 1] ⬝ᵥ ![-1, 1] = 0 ∧ dol ![1, 1] = √2 ∧ dol ![-1, 1] = √2 ∧
    !![1, -1; 1, 1] = √2 • rot (Real.pi / 4) ∧ (∀ x y : ℝ, dol (!![1, -1; 1, 1] *ᵥ ![x, y]) = √2 * dol ![x, y]) ∧
    ¬ JeOrt !![1, -1; 1, 1] ∧ JeOrt ((1 / √2) • !![1, -1; 1, 1]) := by
  have h2 : √(2 : ℝ) * √2 = 2 := Real.mul_self_sqrt (by norm_num)
  refine ⟨povecava.2.2.2, povecava.2.1, povecava.2.2.1, ?_, povecava.1, ?_, ?_⟩
  · rw [rot, Real.cos_pi_div_four, Real.sin_pi_div_four]
    ext i j; fin_cases i <;> fin_cases j <;> simp <;> linarith
  · intro h
    have := h ![1, 0] ![1, 0]
    rw [mv2, dp2, dp2] at this; norm_num at this
  · rw [ort_iff, Matrix.transpose_smul, Matrix.smul_mul, Matrix.mul_smul, smul_smul, tr2, mm2, jd2,
      show 1 / √(2 : ℝ) * (1 / √2) = 1 / 2 by rw [div_mul_div_comm, h2, one_mul]]
    ext i j; fin_cases i <;> fin_cases j <;> norm_num

/-- Sebiadjungirana preslikava ima simetrično matriko.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#sebiadjungirana
besedilo: »Preslikava $A$ je **sebiadjungirana**, če je $A^* = A$, torej $\langle Ax, y\rangle = \langle x, Ay\rangle$. V ortonormirani bazi to pomeni, da je matrika **simetrična**: $A^T = A$.« -/
theorem sebiadjungirana {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) :
    (∀ x y : Fin n → ℝ, (A *ᵥ x) ⬝ᵥ y = x ⬝ᵥ (A *ᵥ y)) ↔ Aᵀ = A := seb_iff A

/-- Pomožno: priča z neničelnima lastnima vektorjema za lastni vrednosti 1 in 2.
pomozno -/
theorem prica12 : (!![1, 0; 0, 2] : Matrix (Fin 2) (Fin 2) ℝ)ᵀ = !![1, 0; 0, 2] ∧ !![1, 0; 0, 2] *ᵥ ![(1 : ℝ), 0] = (1 : ℝ) • ![1, 0] ∧
    !![1, 0; 0, 2] *ᵥ ![(0 : ℝ), 1] = (2 : ℝ) • ![0, 1] :=
  ⟨by ext i j; fin_cases i <;> fin_cases j <;> rfl, by rw [mv2, sm2]; norm_num, by rw [mv2, sm2]; norm_num⟩

/-- Lastne vrednosti so realne, lastna vektorja za različni lastni vrednosti sta pravokotna.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#dve-lastnosti
besedilo: »Prvič: vse lastne vrednosti so **realne**, tudi če dovolimo kompleksne (dokaz je v »Drugače: Bolj natančno«). Drugič: lastna vektorja za **različni** lastni vrednosti sta **pravokotna**« -/
theorem dve_lastnosti {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : JeSeb A) :
    (∀ (l : ℂ) (z : Fin n → ℂ), z ≠ 0 → A.map Complex.ofReal *ᵥ z = l • z → l.im = 0) ∧
    ∀ (l m : ℝ) (x y : Fin n → ℝ), A *ᵥ x = l • x → A *ᵥ y = m • y → l ≠ m → x ⬝ᵥ y = 0 := by
  have h' := (seb_iff A).1 h
  exact ⟨fun l z hz h1 => (kompl A h' l z hz h1).2.2.2.2.2.2.2, fun l m x y hx hy hh => (prav A h' l m x y hx hy).2.2.2.2 hh⟩

example := (dve_lastnosti _ ((seb_iff _).2 prica12.1)).2 1 2 _ _ prica12.2.1 prica12.2.2 (by norm_num)

/-- Veriga enakosti v dokazu pravokotnosti.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#veriga
besedilo: »$$\lambda\langle x, y\rangle = \langle Ax, y\rangle = \langle x, Ay\rangle = \mu\langle x, y\rangle.$$« -/
theorem veriga {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : JeSeb A) (l m : ℝ) (x y : Fin n → ℝ) (hx : A *ᵥ x = l • x)
    (hy : A *ᵥ y = m • y) : l * (x ⬝ᵥ y) = (A *ᵥ x) ⬝ᵥ y ∧ (A *ᵥ x) ⬝ᵥ y = x ⬝ᵥ (A *ᵥ y) ∧ x ⬝ᵥ (A *ᵥ y) = m * (x ⬝ᵥ y) :=
  have p := prav A ((seb_iff A).1 h) l m x y hx hy
  ⟨p.1, p.2.1, p.2.2.1⟩

example := veriga _ ((seb_iff _).2 prica12.1) 1 2 _ _ prica12.2.1 prica12.2.2

/-- Sklep dokaza pravokotnosti.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#sklep
besedilo: »Torej je $(\lambda - \mu)\langle x, y\rangle = 0$ in zato $\langle x, y\rangle = 0$.« -/
theorem sklep {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : JeSeb A) (l m : ℝ) (x y : Fin n → ℝ) (hx : A *ᵥ x = l • x)
    (hy : A *ᵥ y = m • y) (hlm : l ≠ m) : (l - m) * (x ⬝ᵥ y) = 0 ∧ x ⬝ᵥ y = 0 :=
  have p := prav A ((seb_iff A).1 h) l m x y hx hy
  ⟨p.2.2.2.1, p.2.2.2.2 hlm⟩

example := sklep _ ((seb_iff _).2 prica12.1) 1 2 _ _ prica12.2.1 prica12.2.2 (by norm_num)

/-- Spektralni izrek na splošnem prostoru.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#spektralni-izrek
besedilo: »Za vsako sebiadjungirano preslikavo $A$ na končnorazsežnem prostoru s skalarnim produktom obstaja **ortonormirana baza iz lastnih vektorjev**.« -/
theorem spektralni_izrek {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V] (A : V →ₗ[ℝ] V)
    (h : ∀ x y, inner ℝ (A x) y = inner ℝ x (A y)) :
    ∃ (e : OrthonormalBasis (Fin (Module.finrank ℝ V)) ℝ V) (l : Fin (Module.finrank ℝ V) → ℝ), ∀ i, A (e i) = l i • e i := by
  have hA : A.IsSymmetric := h
  exact ⟨hA.eigenvectorBasis rfl, hA.eigenvalues rfl, fun i => by simp⟩

example := spektralni_izrek (LinearMap.id : ℝ →ₗ[ℝ] ℝ) (by simp)

/-- Spektralni izrek v matrični obliki.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#spektralni-razcep
besedilo: »Matrično: obstajata ortogonalna $Q$ in diagonalna $D$, da je  $$A = Q D Q^T.$$« -/
theorem spektralni_razcep {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : Aᵀ = A) :
    ∃ (Q : Matrix (Fin n) (Fin n) ℝ) (d : Fin n → ℝ), Qᵀ * Q = 1 ∧ A = Q * diagonal d * Qᵀ := spekter A h

example := spektralni_razcep (1 : Matrix (Fin 2) (Fin 2) ℝ) (by simp)

/-- Obrat spektralnega izreka.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#obrat
besedilo: »Obrat velja tudi: če je $A = QDQ^T$, je $A^T = QD^TQ^T = A$. Realna matrika je torej ortogonalno diagonalizabilna natanko tedaj, ko je simetrična.« -/
theorem obrat {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) :
    (∀ (Q : Matrix (Fin n) (Fin n) ℝ) (d : Fin n → ℝ), (Q * diagonal d * Qᵀ)ᵀ = Q * (diagonal d)ᵀ * Qᵀ ∧
      Q * (diagonal d)ᵀ * Qᵀ = Q * diagonal d * Qᵀ) ∧
    ((∃ (Q : Matrix (Fin n) (Fin n) ℝ) (d : Fin n → ℝ), Qᵀ * Q = 1 ∧ A = Q * diagonal d * Qᵀ) ↔ Aᵀ = A) := by
  have h : ∀ (Q : Matrix (Fin n) (Fin n) ℝ) (d : Fin n → ℝ), (Q * diagonal d * Qᵀ)ᵀ = Q * (diagonal d)ᵀ * Qᵀ ∧
      Q * (diagonal d)ᵀ * Qᵀ = Q * diagonal d * Qᵀ := fun Q d => by
    simp only [Matrix.transpose_mul, Matrix.transpose_transpose, Matrix.diagonal_transpose, Matrix.mul_assoc, and_self]
  refine ⟨h, ?_, spekter A⟩
  rintro ⟨Q, d, -, rfl⟩; exact (h Q d).1.trans (h Q d).2

/-- Razcep kot vsota projekcij.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#vsota-projekcij
besedilo: »$A = \lambda_1 q_1 q_1^T + \dots + \lambda_n q_n q_n^T$.« -/
theorem vsota_projekcij {n : ℕ} (Q : Matrix (Fin n) (Fin n) ℝ) (d : Fin n → ℝ) :
    Q * diagonal d * Qᵀ = ∑ i, d i • vecMulVec (Q.col i) (Q.col i) := by
  ext i j
  rw [Matrix.sum_apply, Matrix.mul_apply]
  exact Finset.sum_congr rfl fun k _ => by
    rw [Matrix.mul_diagonal, Matrix.smul_apply, vecMulVec_apply, smul_eq_mul]; simp; ring

/-- Vsako kvadratno formo zapišemo s simetrično matriko; mešani koeficient razpolovimo.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#kvadratna-forma
besedilo: »Vsako lahko zapišeš kot $q(x) = x^T A x$ s **simetrično** $A$: na diagonalo daš koeficienta pri $x^2$ in $y^2$, mešani koeficient pa **razpoloviš** med oba izvendiagonalna mesta« -/
theorem kvadratna_forma {n : ℕ} (c : Matrix (Fin n) (Fin n) ℝ) (x : Fin n → ℝ) :
    ∑ i, ∑ j, c i j * x i * x j = forma ((1 / 2 : ℝ) • (c + cᵀ)) x ∧ ((1 / 2 : ℝ) • (c + cᵀ))ᵀ = (1 / 2 : ℝ) • (c + cᵀ) ∧
    (∀ i, ((1 / 2 : ℝ) • (c + cᵀ)) i i = c i i) ∧ ∀ i j, ((1 / 2 : ℝ) • (c + cᵀ)) i j = (c i j + c j i) / 2 := by
  have h1 : forma c x = ∑ i, ∑ j, c i j * x i * x j := by
    simp only [forma, dotProduct, Matrix.mulVec, Finset.mul_sum]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring
  have h2 : forma cᵀ x = forma c x := by rw [forma, ← prest, dotProduct_comm, forma]
  refine ⟨?_, ?_, fun i => ?_, fun i j => ?_⟩
  · have h3 : forma ((1 / 2 : ℝ) • (c + cᵀ)) x = 1 / 2 * (forma c x + forma cᵀ x) := by
      simp only [forma, Matrix.smul_mulVec, Matrix.add_mulVec, dotProduct_smul, dotProduct_add, smul_eq_mul]
    rw [h3, h2, h1]; ring
  · rw [Matrix.transpose_smul, Matrix.transpose_add, Matrix.transpose_transpose, add_comm]
  · simp; ring
  · simp; ring

/-- Zgled zapisa forme z matriko.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#zgled-forme
besedilo: »$$5x^2 + 4xy + 2y^2 = \begin{pmatrix}x & y\end{pmatrix}\begin{pmatrix}5&2\\2&2\end{pmatrix}\begin{pmatrix}x\\y\end{pmatrix}.$$« -/
theorem zgled_forme (x y : ℝ) : 5 * x ^ 2 + 4 * x * y + 2 * y ^ 2 = ![x, y] ⬝ᵥ (!![5, 2; 2, 2] *ᵥ ![x, y]) := by
  have := f2 5 2 2 2 x y
  rw [forma] at this; rw [this]; ring

/-- Prehod na nove koordinate.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#nove-koordinate
besedilo: »Iz $x = Qu$ dobiš $x^TAx = u^TQ^TAQu = u^TDu$, in ker je $D$ diagonalna, mešani členi izginejo« -/
theorem nove_koordinate {n : ℕ} (Q A : Matrix (Fin n) (Fin n) ℝ) (d : Fin n → ℝ) (hQ : Qᵀ * Q = 1) (hA : A = Q * diagonal d * Qᵀ)
    (u : Fin n → ℝ) : forma A (Q *ᵥ u) = u ⬝ᵥ ((Qᵀ * A * Q) *ᵥ u) ∧ forma A (Q *ᵥ u) = forma (diagonal d) u ∧
    forma (diagonal d) u = ∑ i, d i * u i ^ 2 := by
  have h1 : forma A (Q *ᵥ u) = u ⬝ᵥ ((Qᵀ * A * Q) *ᵥ u) := by
    rw [forma, prest, Matrix.mulVec_mulVec, Matrix.mulVec_mulVec, Matrix.mul_assoc]
  refine ⟨h1, by rw [h1, (diag hQ).1 hA, forma], ?_⟩
  rw [forma, dotProduct]
  exact Finset.sum_congr rfl fun i _ => by rw [Matrix.mulVec_diagonal]; ring

example := nove_koordinate (1 : Matrix (Fin 2) (Fin 2) ℝ) 1 1 (by simp) (by simp) 0

/-- Forma v glavnih oseh.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#glavne-osi
besedilo: »$$q = \lambda_1 u_1^2 + \lambda_2 u_2^2 + \dots + \lambda_n u_n^2.$$« -/
theorem glavne_osi {n : ℕ} (Q A : Matrix (Fin n) (Fin n) ℝ) (d : Fin n → ℝ) (hA : A = Q * diagonal d * Qᵀ) (x u : Fin n → ℝ)
    (hu : u = Qᵀ *ᵥ x) : forma A x = ∑ i, d i * u i ^ 2 := by rw [hu]; exact glavne hA x

example := glavne_osi (1 : Matrix (Fin 2) (Fin 2) ℝ) 1 1 (by simp) 0 0 (by simp)

/-- Polosi elipse.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#polosi
besedilo: »Krivulja $q = c$ s $c > 0$ in $\lambda_1, \lambda_2 > 0$ je elipsa s polosema $\sqrt{c/\lambda_1}$ in $\sqrt{c/\lambda_2}$.« -/
theorem polosi (l1 l2 c u v : ℝ) (hc : 0 < c) (h1 : 0 < l1) (h2 : 0 < l2) :
    l1 * u ^ 2 + l2 * v ^ 2 = c ↔ (u / √(c / l1)) ^ 2 + (v / √(c / l2)) ^ 2 = 1 := elipsa l1 l2 c u v h1 h2 hc

example := polosi 1 1 1 1 0 one_pos one_pos one_pos

/-- Manjša lastna vrednost pomeni daljšo polos.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#daljsa-polos
besedilo: »Polos je $\sqrt{c/\lambda}$, zato manjša lastna vrednost pomeni daljšo polos:« -/
theorem daljsa_polos (l1 l2 c : ℝ) (hc : 0 < c) (h1 : 0 < l1) (h : l1 < l2) : √(c / l2) < √(c / l1) ∧ √(6 / 6 : ℝ) < √(6 / 1) := by
  constructor
  · exact Real.sqrt_lt_sqrt (by have := h1.trans h; positivity) (div_lt_div_of_pos_left hc h1 h)
  · exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)

example := daljsa_polos 1 6 6 (by norm_num) one_pos (by norm_num)

/-- Forma je pozitivno definitna natanko tedaj, ko so vse lastne vrednosti pozitivne.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#definitnost
besedilo: »natanko tedaj, ko so **vse lastne vrednosti pozitivne**.« -/
theorem definitnost {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : Aᵀ = A) :
    (∀ x : Fin n → ℝ, x ≠ 0 → 0 < forma A x) ↔ ∀ l, LV A l → 0 < l := pd_lv A h

example := definitnost (1 : Matrix (Fin 2) (Fin 2) ℝ) (by simp)

/-- Matrika 2 × 2: sled in determinanta (p, q sta lastni vrednosti).
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#sled-in-det
besedilo: »Pri $2 \times 2$ si pomagaš s sledjo in determinanto: $\lambda_1 + \lambda_2 = \operatorname{sl} A$ in $\lambda_1 \lambda_2 = \det A$. Pozitivna determinanta pomeni, da imata lastni vrednosti enak predznak, pozitivna sled pa, da sta obe pozitivni. Zato je forma pozitivno definitna natanko pri $\det A > 0$ in $\operatorname{sl} A > 0$.« -/
theorem sled_in_det (a b c p q : ℝ) (h : ∀ l : ℝ, (!![a, b; b, c] - l • (1 : Matrix (Fin 2) (Fin 2) ℝ)).det = (p - l) * (q - l)) :
    p + q = (!![a, b; b, c]).trace ∧ p * q = (!![a, b; b, c]).det ∧ (0 < (!![a, b; b, c]).det → (0 < p ∧ 0 < q ∨ p < 0 ∧ q < 0)) ∧
    (0 < (!![a, b; b, c]).det → 0 < (!![a, b; b, c]).trace → 0 < p ∧ 0 < q) ∧
    (PD !![a, b; b, c] ↔ 0 < (!![a, b; b, c]).det ∧ 0 < (!![a, b; b, c]).trace) := by
  have h0 := h 0
  have h1 := h 1
  rw [dt2] at h0 h1
  have e1 : p + q = a + c := by linarith
  have e2 : p * q = a * c - b * b := by linarith
  rw [Matrix.trace_fin_two_of, Matrix.det_fin_two_of, pd2]
  refine ⟨e1, e2, fun hd => ?_, fun hd hs => ?_, by rw [sq]⟩
  · rw [← e2] at hd; exact mul_pos_iff.1 hd
  · rw [← e2] at hd; rw [← e1] at hs
    rcases mul_pos_iff.1 hd with h3 | h3
    · exact h3
    · linarith [h3.1, h3.2]

example := (sled_in_det 1 0 1 1 1 (by intro l; rw [dt2]; ring)).2.2.1 (by rw [Matrix.det_fin_two_of]; norm_num)

/-! ## Primer 1: vrtljivi pladenj -/

/-- Pomožno.
pomozno -/
theorem Q1_ort : Q1ᵀ * Q1 = 1 := by rw [Q1, tr2, mm2, jd2, em2]; norm_num

/-- Razdalja od izhodišča.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#p1-formula
besedilo: »razdalja $\|x\| = \sqrt{x_1^2 + x_2^2}$« -/
theorem p1_formula (x : EuclideanSpace ℝ (Fin 2)) : ‖x‖ = √(x 0 ^ 2 + x 1 ^ 2) := by
  rw [EuclideanSpace.norm_eq]; simp [Fin.sum_univ_succ]

/-- Primer 1, korak 1.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#p1-1
besedilo: »Prvi stolpec $\tfrac15(3, 4)$ ima dolžino $\tfrac15\sqrt{9 + 16} = 1$, drugi $\tfrac15(-4, 3)$ prav tako. Skalarni produkt stolpcev je $\tfrac{1}{25}(-12 + 12) = 0$. Torej $Q^TQ = I$.« -/
theorem p1_1 : dol ![3 / 5, 4 / 5] = 1 / 5 * √(9 + 16) ∧ 1 / 5 * √(9 + 16) = (1 : ℝ) ∧ dol ![-4 / 5, 3 / 5] = 1 ∧
    ![(3 : ℝ) / 5, 4 / 5] ⬝ᵥ ![-4 / 5, 3 / 5] = 1 / 25 * (-12 + 12) ∧ (1 / 25 : ℝ) * (-12 + 12) = 0 ∧ Q1ᵀ * Q1 = 1 := by
  have h : √(9 + 16) = (5 : ℝ) := by rw [show (9 : ℝ) + 16 = 5 * 5 by norm_num, Real.sqrt_mul_self (by norm_num)]
  refine ⟨?_, by rw [h]; norm_num, ?_, ?_, by norm_num, Q1_ort⟩
  · rw [h, dol, dp2]; norm_num
  · rw [dol, dp2]; norm_num
  · rw [dp2]; norm_num

/-- Primer 1, korak 2.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#p1-2
besedilo: »$\det Q = \tfrac{1}{25}(9 + 16) = 1$, zato gre za vrtenje, ne zrcaljenje.« -/
theorem p1_2 : Q1.det = 1 / 25 * (9 + 16) ∧ (1 / 25 : ℝ) * (9 + 16) = 1 ∧ Q1 = rot (Real.arccos (3 / 5)) := by
  refine ⟨by rw [Q1, Matrix.det_fin_two_of]; norm_num, by norm_num, ?_⟩
  rw [rot, Real.sin_arccos, Real.cos_arccos (by norm_num) (by norm_num),
    show (1 : ℝ) - (3 / 5) ^ 2 = 4 / 5 * (4 / 5) by norm_num, Real.sqrt_mul_self (by norm_num), Q1, em2]
  norm_num

/-- Primer 1, korak 3.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#p1-3
besedilo: »$Qx = \tfrac15(3 \cdot 5,\ 4 \cdot 5) = (3, 4)$.« -/
theorem p1_3 : Q1 *ᵥ ![5, 0] = ![1 / 5 * (3 * 5), 1 / 5 * (4 * 5)] ∧ Q1 *ᵥ ![5, 0] = ![3, 4] := by
  rw [Q1, mv2, en2, en2]; norm_num

/-- Primer 1, korak 4.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#p1-4
besedilo: »Razdalja: $\sqrt{3^2 + 4^2} = 5$, enako kot prej, ker ortogonalna preslikava ohranja dolžine.« -/
theorem p1_4 : √(3 ^ 2 + 4 ^ 2) = (5 : ℝ) ∧ dol ![5, 0] = 5 ∧ ∀ x : Fin 2 → ℝ, dol (Q1 *ᵥ x) = dol x := by
  refine ⟨?_, ?_, fun x => by rw [dol, ohr Q1_ort, dol]⟩
  · rw [show (3 : ℝ) ^ 2 + 4 ^ 2 = 5 * 5 by norm_num, Real.sqrt_mul_self (by norm_num)]
  · rw [dol, dp2, show (5 : ℝ) * 5 + 0 * 0 = 5 * 5 by norm_num, Real.sqrt_mul_self (by norm_num)]

/-- Primer 1, odgovor: vrtenje za kot s cos φ = 0,6.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#p1-5
besedilo: »saj je $\cos\varphi = 0{,}6$); kozarček pride v točko $(3, 4)\,\mathrm{cm}$ in je še vedno $5\,\mathrm{cm}$ od osi.« -/
theorem p1_5 : Real.cos (Real.arccos (3 / 5)) = 0.6 ∧ Q1 = rot (Real.arccos (3 / 5)) ∧ Q1 *ᵥ ![5, 0] = ![3, 4] ∧
    dol (Q1 *ᵥ ![5, 0]) = 5 :=
  ⟨by rw [Real.cos_arccos (by norm_num) (by norm_num)]; norm_num, p1_2.2.2, p1_3.2, by rw [p1_4.2.2, p1_4.2.1]⟩

/-! ## Primer 2: testo -/

/-- Primer 2, korak 1.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#p2-1
besedilo: »Sled je $4$, determinanta $2 \cdot 2 - 1 \cdot 1 = 3$, zato je karakteristični polinom $\lambda^2 - 4\lambda + 3 = (\lambda - 3)(\lambda - 1)$.« -/
theorem p2_1 (l : ℝ) : (!![2, 1; 1, 2] : Matrix (Fin 2) (Fin 2) ℝ).trace = 4 ∧
    (!![2, 1; 1, 2] : Matrix (Fin 2) (Fin 2) ℝ).det = 2 * 2 - 1 * 1 ∧ (2 : ℝ) * 2 - 1 * 1 = 3 ∧
    (!![2, 1; 1, 2] - l • (1 : Matrix (Fin 2) (Fin 2) ℝ)).det = l ^ 2 - 4 * l + 3 ∧ l ^ 2 - 4 * l + 3 = (l - 3) * (l - 1) := by
  refine ⟨by rw [Matrix.trace_fin_two_of]; norm_num, by rw [Matrix.det_fin_two_of], by norm_num, by rw [dt2]; ring, by ring⟩

/-- Primer 2, korak 2.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#p2-2
besedilo: »Lastni vrednosti: $\lambda_1 = 3$, $\lambda_2 = 1$.« -/
theorem p2_2 (l : ℝ) : LV !![2, 1; 1, 2] l ↔ l = 3 ∨ l = 1 := lv2 2 1 1 2 3 1 (by norm_num) (by norm_num) l

/-- Primer 2, korak 3.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#p2-3
besedilo: »Za $\lambda_1 = 3$: $A - 3I = \begin{pmatrix}-1&1\\1&-1\end{pmatrix}$, lastni vektor $(1, 1)$. Za $\lambda_2 = 1$: $A - I = \begin{pmatrix}1&1\\1&1\end{pmatrix}$, lastni vektor $(1, -1)$. Pravokotna sta, kot obljublja izrek.« -/
theorem p2_3 : !![2, 1; 1, 2] - (3 : ℝ) • (1 : Matrix (Fin 2) (Fin 2) ℝ) = !![-1, 1; 1, -1] ∧
    !![2, 1; 1, 2] *ᵥ ![(1 : ℝ), 1] = (3 : ℝ) • ![1, 1] ∧ !![2, 1; 1, 2] - (1 : Matrix (Fin 2) (Fin 2) ℝ) = !![1, 1; 1, 1] ∧
    !![2, 1; 1, 2] *ᵥ ![(1 : ℝ), -1] = (1 : ℝ) • ![1, -1] ∧ ![(1 : ℝ), 1] ⬝ᵥ ![1, -1] = 0 := by
  refine ⟨?_, by rw [mv2, sm2, en2]; norm_num, ?_, by rw [mv2, sm2, en2]; norm_num, by rw [dp2]; norm_num⟩
  · ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.smul_apply]
  · ext i j; fin_cases i <;> fin_cases j <;> norm_num

/-- Pomožno: razcep s poljubnim r, r² = 1/2.
pomozno -/
theorem p2_raz (r : ℝ) (h : r ^ 2 = 1 / 2) : (!![r, r; r, -r])ᵀ * !![r, r; r, -r] = 1 ∧
    !![r, r; r, -r] * !![3, 0; 0, 1] * (!![r, r; r, -r])ᵀ = !![2, 1; 1, 2] := by
  rw [tr2, mm2, mm2, mm2, jd2, em2, em2]
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_, ?_, ?_, ?_⟩
  · linear_combination 2 * h
  · ring
  · ring
  · linear_combination 2 * h
  · linear_combination 4 * h
  · linear_combination 2 * h
  · linear_combination 2 * h
  · linear_combination 4 * h

/-- Primer 2, korak 4: Q je ortogonalna in A = QDQᵀ.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#p2-4
besedilo: »$$Q = \tfrac{1}{\sqrt2}\begin{pmatrix}1&1\\1&-1\end{pmatrix}, \quad D = \begin{pmatrix}3&0\\0&1\end{pmatrix}.$$« -/
theorem p2_4 : (!![1 / √2, 1 / √2; 1 / √2, -(1 / √2)])ᵀ * !![1 / √2, 1 / √2; 1 / √2, -(1 / √2)] = 1 ∧
    !![1 / √2, 1 / √2; 1 / √2, -(1 / √2)] * !![3, 0; 0, 1] * (!![1 / √2, 1 / √2; 1 / √2, -(1 / √2)])ᵀ = !![2, 1; 1, 2] :=
  p2_raz _ (kor 2 (by norm_num))

/-- Primer 2, korak 5.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#p2-5
besedilo: »Preizkus z vsoto projekcij: $3 \cdot \tfrac12\begin{pmatrix}1&1\\1&1\end{pmatrix} + 1 \cdot \tfrac12\begin{pmatrix}1&-1\\-1&1\end{pmatrix} = \begin{pmatrix}2&1\\1&2\end{pmatrix}$.« -/
theorem p2_5 : (3 * (1 / 2) : ℝ) • !![(1 : ℝ), 1; 1, 1] + (1 * (1 / 2) : ℝ) • !![1, -1; -1, 1] = !![2, 1; 1, 2] := by
  ext i j; fin_cases i <;> fin_cases j <;> norm_num

/-- Primer 2, odgovor.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#p2-6
besedilo: »Odgovor: v smeri $(1,1)$ se testo raztegne za faktor $3$, v pravokotni smeri $(1,-1)$ ostane enako dolgo.« -/
theorem p2_6 (t : ℝ) : dol (!![2, 1; 1, 2] *ᵥ ![t, t]) = 3 * dol ![t, t] ∧ dol (!![2, 1; 1, 2] *ᵥ ![t, -t]) = dol ![t, -t] ∧
    ![t, t] ⬝ᵥ ![t, -t] = 0 := by
  refine ⟨?_, ?_, by rw [dp2]; ring⟩
  · rw [dol, dol, mv2, dp2, dp2, show (2 * t + 1 * t) * (2 * t + 1 * t) + (1 * t + 2 * t) * (1 * t + 2 * t) = 3 ^ 2 * (t * t + t * t) by ring,
      Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
  · rw [dol, dol, mv2, dp2, dp2]; ring_nf

/-! ## Primer 3: pekač -/

/-- Pomožno: glavne osi forme 5x² + 4xy + 2y².
pomozno -/
theorem pekac (x y : ℝ) : 5 * x ^ 2 + 4 * x * y + 2 * y ^ 2 = 6 * ((2 * x + y) / √5) ^ 2 + ((x - 2 * y) / √5) ^ 2 ∧
    x ^ 2 + y ^ 2 = ((2 * x + y) / √5) ^ 2 + ((x - 2 * y) / √5) ^ 2 := by
  rw [div_pow, div_pow, Real.sq_sqrt (by norm_num)]; constructor <;> ring
/-- Pomožno: √6.
pomozno -/
theorem kor6 : (2.449 : ℝ) < √6 ∧ √(6 : ℝ) < 2.4496 :=
  ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩

/-- Primer 3, formula.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#p3-formula
besedilo: »$q = x^TAx$, $A = \begin{pmatrix}5&2\\2&2\end{pmatrix}$; v glavnih oseh $\lambda_1u_1^2 + \lambda_2u_2^2 = c$, polos $\sqrt{c/\lambda}$« -/
theorem p3_formula (x y u v l1 l2 c : ℝ) (hc : 0 < c) (h1 : 0 < l1) (h2 : 0 < l2) :
    5 * x ^ 2 + 4 * x * y + 2 * y ^ 2 = forma !![5, 2; 2, 2] ![x, y] ∧
    (l1 * u ^ 2 + l2 * v ^ 2 = c ↔ (u / √(c / l1)) ^ 2 + (v / √(c / l2)) ^ 2 = 1) :=
  ⟨by rw [f2]; ring, elipsa l1 l2 c u v h1 h2 hc⟩

example := p3_formula 0 0 0 0 1 1 1 one_pos one_pos one_pos

/-- Primer 3, korak 1.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#p3-1
besedilo: »Mešani koeficient $4$ razpolovimo: $A = \begin{pmatrix}5&2\\2&2\end{pmatrix}$.« -/
theorem p3_1 (x y b : ℝ) : ((∀ x y : ℝ, 5 * x ^ 2 + 4 * x * y + 2 * y ^ 2 = forma !![5, b; b, 2] ![x, y]) ↔ b = 4 / 2) ∧
    5 * x ^ 2 + 4 * x * y + 2 * y ^ 2 = forma !![5, 2; 2, 2] ![x, y] := by
  refine ⟨⟨fun h => ?_, ?_⟩, by rw [f2]; ring⟩
  · have := h 1 1; rw [f2] at this; linarith
  · rintro rfl x y; rw [f2]; ring

/-- Primer 3, korak 2.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#p3-2
besedilo: »Sled $7$, determinanta $5 \cdot 2 - 2 \cdot 2 = 6$, torej $\lambda^2 - 7\lambda + 6 = 0$ in $\lambda_1 = 6$, $\lambda_2 = 1$.« -/
theorem p3_2 (l : ℝ) : (!![5, 2; 2, 2] : Matrix (Fin 2) (Fin 2) ℝ).trace = 7 ∧
    (!![5, 2; 2, 2] : Matrix (Fin 2) (Fin 2) ℝ).det = 5 * 2 - 2 * 2 ∧ (5 : ℝ) * 2 - 2 * 2 = 6 ∧
    (LV !![5, 2; 2, 2] l ↔ l ^ 2 - 7 * l + 6 = 0) ∧ (l ^ 2 - 7 * l + 6 = 0 ↔ l = 6 ∨ l = 1) := by
  refine ⟨by rw [Matrix.trace_fin_two_of]; norm_num, by rw [Matrix.det_fin_two_of], by norm_num, ?_, ?_⟩
  · rw [lv_det, dt2, show (5 - l) * (2 - l) - 2 * 2 = l ^ 2 - 7 * l + 6 by ring]
  · rw [show l ^ 2 - 7 * l + 6 = (l - 6) * (l - 1) by ring, mul_eq_zero, sub_eq_zero, sub_eq_zero]

/-- Primer 3, korak 3.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#p3-3
besedilo: »Lastna vektorja: $A(2, 1) = (12, 6)$, torej $(2,1)$ za $\lambda = 6$; $A(1, -2) = (1, -2)$, torej $(1,-2)$ za $\lambda = 1$. Pravokotna sta.« -/
theorem p3_3 : !![5, 2; 2, 2] *ᵥ ![(2 : ℝ), 1] = ![12, 6] ∧ ![(12 : ℝ), 6] = (6 : ℝ) • ![2, 1] ∧
    !![5, 2; 2, 2] *ᵥ ![(1 : ℝ), -2] = ![1, -2] ∧ ![(2 : ℝ), 1] ⬝ᵥ ![1, -2] = 0 := by
  rw [mv2, mv2, sm2, dp2, en2, en2, en2]; norm_num

/-- Primer 3, korak 4.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#p3-4
besedilo: »V glavnih oseh je rob $6u_1^2 + u_2^2 = 6$, oziroma $u_1^2 + \tfrac{u_2^2}{6} = 1$: elipsa.« -/
theorem p3_4 (x y u v : ℝ) (hu : u = (2 * x + y) / √5) (hv : v = (x - 2 * y) / √5) :
    (5 * x ^ 2 + 4 * x * y + 2 * y ^ 2 = 6 ↔ 6 * u ^ 2 + v ^ 2 = 6) ∧ (6 * u ^ 2 + v ^ 2 = 6 ↔ u ^ 2 + v ^ 2 / 6 = 1) := by
  refine ⟨by rw [hu, hv, (pekac x y).1], ?_⟩
  constructor <;> intro h <;> linarith

example := p3_4 0 0 0 0 (by norm_num) (by norm_num)

/-- Primer 3, korak 5.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#p3-5
besedilo: »Polosi: $\sqrt{6/6} = 1$ in $\sqrt{6/1} = \sqrt6 \approx 2{,}45$.« -/
theorem p3_5 : √(6 / 6 : ℝ) = 1 ∧ √(6 / 1 : ℝ) = √6 ∧ |√(6 : ℝ) - 2.45| < 0.005 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  have := kor6
  rw [abs_lt]; constructor <;> linarith [this.1, this.2]

/-- Pomožno: točki roba v smereh (2, 1) in (1, −2) obstajata in sta od središča oddaljeni 1 in √6.
pomozno -/
theorem p3_tocki : (∃ t : ℝ, 5 * (2 * t) ^ 2 + 4 * (2 * t) * t + 2 * t ^ 2 = 6 ∧ √((2 * t) ^ 2 + t ^ 2) = 1) ∧
    ∃ t : ℝ, 5 * t ^ 2 + 4 * t * (-2 * t) + 2 * (-2 * t) ^ 2 = 6 ∧ √(t ^ 2 + (-2 * t) ^ 2) = √6 := by
  have a : √(1 / 5 : ℝ) ^ 2 = 1 / 5 := Real.sq_sqrt (by norm_num)
  have b : √(6 / 5 : ℝ) ^ 2 = 6 / 5 := Real.sq_sqrt (by norm_num)
  refine ⟨⟨√(1 / 5), by linear_combination 30 * a, ?_⟩, √(6 / 5), by linear_combination 5 * b, ?_⟩
  · rw [show (2 * √(1 / 5 : ℝ)) ^ 2 + √(1 / 5) ^ 2 = 1 by linear_combination 5 * a, Real.sqrt_one]
  · rw [show √(6 / 5 : ℝ) ^ 2 + (-2 * √(6 / 5)) ^ 2 = 6 by linear_combination 5 * b]

/-- Primer 3, odgovor: oddaljenost točk roba od središča je med 1 in √6, meji sta doseženi v smereh (2, 1) in (1, −2).
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#p3-6
besedilo: »Premer je dvojna polos. Odgovor: najkrajši premer je $2\,\mathrm{dm}$ (v smeri $(2,1)$), najdaljši $2\sqrt6\,\mathrm{dm} \approx 4{,}9\,\mathrm{dm}$ v smeri $(1,-2)$.« -/
theorem p3_6 : (∀ x y : ℝ, 5 * x ^ 2 + 4 * x * y + 2 * y ^ 2 = 6 → 1 ≤ √(x ^ 2 + y ^ 2) ∧ √(x ^ 2 + y ^ 2) ≤ √6) ∧
    (∀ t : ℝ, 5 * (2 * t) ^ 2 + 4 * (2 * t) * t + 2 * t ^ 2 = 6 → 2 * √((2 * t) ^ 2 + t ^ 2) = 2) ∧
    (∀ t : ℝ, 5 * t ^ 2 + 4 * t * (-2 * t) + 2 * (-2 * t) ^ 2 = 6 → 2 * √(t ^ 2 + (-2 * t) ^ 2) = 2 * √6) ∧
    (∃ t : ℝ, 5 * (2 * t) ^ 2 + 4 * (2 * t) * t + 2 * t ^ 2 = 6 ∧ √((2 * t) ^ 2 + t ^ 2) = 1) ∧
    (∃ t : ℝ, 5 * t ^ 2 + 4 * t * (-2 * t) + 2 * (-2 * t) ^ 2 = 6 ∧ √(t ^ 2 + (-2 * t) ^ 2) = √6) ∧
    |2 * √(6 : ℝ) - 4.9| < 0.05 := by
  refine ⟨fun x y h => ?_, fun t h => ?_, fun t h => ?_, p3_tocki.1, p3_tocki.2, ?_⟩
  · obtain ⟨h1, h2⟩ := pekac x y
    rw [h] at h1
    have a := sq_nonneg ((2 * x + y) / √5)
    have b := sq_nonneg ((x - 2 * y) / √5)
    exact ⟨Real.one_le_sqrt.2 (by linarith), Real.sqrt_le_sqrt (by linarith)⟩
  · rw [show (2 * t) ^ 2 + t ^ 2 = 1 by linarith]; norm_num
  · rw [show t ^ 2 + (-2 * t) ^ 2 = 6 by linarith]
  · have := kor6
    rw [abs_lt]; constructor <;> linarith [this.1, this.2]

example := p3_6.1 1 (-1 + √(3 / 2)) (by
  have h : √(3 / 2 : ℝ) ^ 2 = 3 / 2 := Real.sq_sqrt (by norm_num)
  linear_combination 2 * h)

/-! ## Primer 4 -/

/-- Primer 4, formula.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#p4-formula
besedilo: »$\lambda_1 + \lambda_2 = \operatorname{sl}A$, $\lambda_1\lambda_2 = \det A$« -/
theorem p4_formula (a b c p q : ℝ) (h : ∀ l : ℝ, (!![a, b; b, c] - l • (1 : Matrix (Fin 2) (Fin 2) ℝ)).det = (p - l) * (q - l)) :
    p + q = (!![a, b; b, c]).trace ∧ p * q = (!![a, b; b, c]).det := ⟨(sled_in_det a b c p q h).1, (sled_in_det a b c p q h).2.1⟩

example := p4_formula 1 0 1 1 1 (by intro l; rw [dt2]; ring)

/-- Primer 4, korak 1.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#p4-1
besedilo: »Matrika forme: $A = \begin{pmatrix}1&3\\3&1\end{pmatrix}$ (mešani koeficient $6$ razpolovimo).« -/
theorem p4_1 (x y : ℝ) : x ^ 2 + 6 * x * y + y ^ 2 = forma !![1, 3; 3, 1] ![x, y] ∧ (3 : ℝ) = 6 / 2 := by
  constructor
  · rw [f2]; ring
  · norm_num

/-- Primer 4, korak 2.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#p4-2
besedilo: »Sled je $2$, determinanta $1 \cdot 1 - 3 \cdot 3 = -8$.« -/
theorem p4_2 : (!![1, 3; 3, 1] : Matrix (Fin 2) (Fin 2) ℝ).trace = 2 ∧
    (!![1, 3; 3, 1] : Matrix (Fin 2) (Fin 2) ℝ).det = 1 * 1 - 3 * 3 ∧ (1 : ℝ) * 1 - 3 * 3 = -8 := by
  rw [Matrix.trace_fin_two_of, Matrix.det_fin_two_of]; norm_num

/-- Primer 4, rešitev: nedefinitna forma, hiperbola.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#p4-3
besedilo: »$\lambda^2 - 2\lambda - 8 = (\lambda - 4)(\lambda + 2)$, torej $\lambda_1 = 4$, $\lambda_2 = -2$. Ena je pozitivna, druga negativna, zato je forma nedefinitna (na primer $q(1,-1) = -4$). V glavnih oseh je $4u_1^2 - 2u_2^2 = 1$: hiperbola. Že negativna determinanta pove, da sta predznaka različna.« -/
theorem p4_3 : (∀ l : ℝ, l ^ 2 - 2 * l - 8 = (l - 4) * (l + 2) ∧ (LV !![1, 3; 3, 1] l ↔ l = 4 ∨ l = -2)) ∧
    forma !![1, 3; 3, 1] ![1, -1] = -4 ∧ forma !![1, 3; 3, 1] ![1, 0] = 1 ∧
    (∀ x y u v : ℝ, u = (x + y) / √2 → v = (x - y) / √2 → (x ^ 2 + 6 * x * y + y ^ 2 = 1 ↔ 4 * u ^ 2 - 2 * v ^ 2 = 1)) ∧
    ∀ p q : ℝ, p * q < 0 → (p < 0 ∧ 0 < q ∨ 0 < p ∧ q < 0) := by
  refine ⟨fun l => ⟨by ring, lv2 1 3 3 1 4 (-2) (by norm_num) (by norm_num) l⟩, by rw [f2]; norm_num, by rw [f2]; norm_num, ?_, ?_⟩
  · rintro x y u v rfl rfl
    rw [div_pow, div_pow, Real.sq_sqrt (by norm_num)]
    constructor <;> intro h <;> linarith
  · intro p q h; rcases mul_neg_iff.1 h with h | h
    · exact Or.inr h
    · exact Or.inl h

example := p4_3.2.2.2.1 0 0 0 0 (by norm_num) (by norm_num)

/-! ## Pogoste napake in povzetek -/

/-- Pravokotna stolpca še ne pomenita ortogonalne matrike.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#napaka-stolpci
besedilo: »Matrika $\begin{pmatrix}1&-1\\1&1\end{pmatrix}$ ima pravokotna stolpca, a vsako dolžino poveča za $\sqrt2$. Popravek: stolpci morajo biti *ortonormirani*, preveri $Q^TQ = I$.« -/
theorem napaka_stolpci : ![(1 : ℝ), 1] ⬝ᵥ ![-1, 1] = 0 ∧ (∀ x y : ℝ, dol (!![1, -1; 1, 1] *ᵥ ![x, y]) = √2 * dol ![x, y]) ∧
    ∀ (n : ℕ) (Q : Matrix (Fin n) (Fin n) ℝ), Qᵀ * Q = 1 ↔ ∀ i j, Q.col i ⬝ᵥ Q.col j = if i = j then 1 else 0 :=
  ⟨povecava.2.2.2, povecava.1, fun _ Q => (stolpci_det Q).1⟩

/-- Diagonalizabilna matrika z nepravokotnima lastnima vektorjema; ortonormirana lastna baza je natanko pri simetričnih.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#napaka-diagonalizabilna
besedilo: »Matrika $\begin{pmatrix}1&1\\0&2\end{pmatrix}$ je diagonalizabilna, a lastna vektorja $(1,0)$ in $(1,1)$ nista pravokotna. Pravokotnost dokažemo z $\langle Ax, y\rangle = \langle x, Ay\rangle$, kar velja samo za simetrične. Popravek: ortonormirana lastna baza obstaja natanko pri simetričnih matrikah (realno)« -/
theorem napaka_diagonalizabilna : !![1, 1; 0, 2] *ᵥ ![(1 : ℝ), 0] = (1 : ℝ) • ![1, 0] ∧ !![1, 1; 0, 2] *ᵥ ![(1 : ℝ), 1] = (2 : ℝ) • ![1, 1] ∧
    !![1, 1; 0, 2] = !![1, 1; 0, 1] * !![(1 : ℝ), 0; 0, 2] * !![1, 1; 0, 1]⁻¹ ∧ ![(1 : ℝ), 0] ⬝ᵥ ![1, 1] ≠ 0 ∧
    ∀ (n : ℕ) (A : Matrix (Fin n) (Fin n) ℝ), ((∀ x y : Fin n → ℝ, (A *ᵥ x) ⬝ᵥ y = x ⬝ᵥ (A *ᵥ y)) ↔ Aᵀ = A) ∧
      ((∃ (Q : Matrix (Fin n) (Fin n) ℝ) (d : Fin n → ℝ), Qᵀ * Q = 1 ∧ ∀ i, A *ᵥ Q.col i = d i • Q.col i) ↔ Aᵀ = A) := by
  refine ⟨by rw [mv2, sm2, en2]; norm_num, by rw [mv2, sm2, en2]; norm_num, ?_, by rw [dp2]; norm_num, fun n A => ⟨seb_iff A, ?_, ?_⟩⟩
  · rw [Matrix.inv_eq_right_inv (B := !![1, -1; 0, 1]) (by rw [mm2, jd2, em2]; norm_num), mm2, mm2, em2]; norm_num
  · rintro ⟨Q, d, hQ, h⟩
    have h1 : A * Q = Q * diagonal d := by
      ext k i
      have := congrFun (h i) k
      rw [Matrix.mul_diagonal, Matrix.mul_apply]
      simp only [Matrix.mulVec, dotProduct, Matrix.col_apply, Pi.smul_apply, smul_eq_mul] at this
      rw [this]; ring
    have h2 : A = Q * diagonal d * Qᵀ := by rw [← h1, Matrix.mul_assoc, mul_eq_one_comm.1 hQ, Matrix.mul_one]
    exact ((obrat A).2).1 ⟨Q, d, hQ, h2⟩
  · intro h
    obtain ⟨Q, d, hQ, hA⟩ := spekter A h
    exact ⟨Q, d, hQ, stolpci hQ hA⟩

/-- Cel mešani koeficient na obeh mestih.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#napaka-mesani
besedilo: »Za $5x^2 + 4xy + 2y^2$ napišeš $\begin{pmatrix}5&4\\4&2\end{pmatrix}$, kar da $5x^2 + 8xy + 2y^2$. Popravek: koeficient pri $xy$ razdeli na pol, ker se v $x^TAx$ pojavi dvakrat.« -/
theorem napaka_mesani (x y : ℝ) : forma !![5, 4; 4, 2] ![x, y] = 5 * x ^ 2 + 8 * x * y + 2 * y ^ 2 ∧
    forma !![5, 4 / 2; 4 / 2, 2] ![x, y] = 5 * x ^ 2 + 4 * x * y + 2 * y ^ 2 := by
  rw [f2, f2]; constructor <;> ring

/-- Definitnosti ne odločajo predznaki elementov.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#napaka-predznaki
besedilo: »A $q(1,-1) = -4$. Popravek: odločajo lastne vrednosti (pri $2\times2$: $\det > 0$ in sled $> 0$), ne posamezni elementi.« -/
theorem napaka_predznaki (a b c : ℝ) : forma !![1, 3; 3, 1] ![1, -1] = -4 ∧ ¬ PD !![1, 3; 3, 1] ∧
    (PD !![a, b; b, c] ↔ VsePoz !![a, b; b, c]) ∧
    (PD !![a, b; b, c] ↔ 0 < (!![a, b; b, c]).det ∧ 0 < (!![a, b; b, c]).trace) := by
  refine ⟨by rw [f2]; norm_num, by rw [pd2]; norm_num, pd_lv _ (tr2 _ _ _ _), ?_⟩
  rw [Matrix.trace_fin_two_of, Matrix.det_fin_two_of, pd2, sq]

/-- Zrcaljenje je ortogonalno; vrtenja so natanko ortogonalne matrike z determinanto 1.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#napaka-vrtenje
besedilo: »Tudi zrcaljenje ohranja dolžine in kote, njegova determinanta je $-1$. Popravek: ortogonalna je vsaka $Q$ s $Q^TQ = I$; vrtenje so tiste z $\det Q = 1$.« -/
theorem napaka_vrtenje : JeOrt !![0, 1; 1, 0] ∧ (!![0, 1; 1, 0] : Matrix (Fin 2) (Fin 2) ℝ).det = -1 ∧
    (∀ (n : ℕ) (Q : Matrix (Fin n) (Fin n) ℝ), JeOrt Q ↔ Qᵀ * Q = 1) ∧
    ∀ Q : Matrix (Fin 2) (Fin 2) ℝ, (Qᵀ * Q = 1 ∧ Q.det = 1) ↔ ∃ φ, Q = rot φ := by
  refine ⟨(ort_iff _).2 zrcaljenje.1, zrcaljenje.2.2, fun _ Q => ort_iff Q, fun Q => ⟨?_, ?_⟩⟩
  · rintro ⟨h, hd⟩
    obtain ⟨a, b, c, d, rfl⟩ : ∃ a b c d, Q = !![a, b; c, d] := ⟨_, _, _, _, Matrix.eta_fin_two Q⟩
    rw [tr2, mm2, jd2, em2] at h
    rw [Matrix.det_fin_two_of] at hd
    obtain ⟨h1, h2, h3, h4⟩ := h
    have e1 : d = a := by linear_combination (-d) * h1 + c * h2 + a * hd
    have e2 : b = -c := by linear_combination (-b) * h1 + a * h2 - c * hd
    obtain ⟨φ, hc, hs⟩ : ∃ φ : ℝ, a = Real.cos φ ∧ c = Real.sin φ := by
      have h5 : ‖(⟨a, c⟩ : ℂ)‖ = 1 := by
        rw [Complex.norm_eq_sqrt_sq_add_sq, show a ^ 2 + c ^ 2 = 1 by linarith, Real.sqrt_one]
      refine ⟨Complex.arg ⟨a, c⟩, ?_, ?_⟩
      · rw [Complex.cos_arg (by intro h0; rw [h0] at h5; simp at h5), h5]; simp
      · rw [Complex.sin_arg, h5]; simp
    exact ⟨φ, by rw [rot, em2]; exact ⟨hc, by rw [e2, hs], hs, by rw [e1, hc]⟩⟩
  · rintro ⟨φ, rfl⟩
    have h := Real.sin_sq_add_cos_sq φ
    rw [rot, tr2, mm2, jd2, em2, Matrix.det_fin_two_of]
    refine ⟨⟨by linarith, by ring, by ring, by linarith⟩, by linarith⟩

/-- Povzetek: adjungiranka.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#povzetek-1
besedilo: »Adjungiranka: $\langle Ax, y\rangle = \langle x, A^*y\rangle$; v ortonormirani bazi $A^* = A^T$ (kompleksno $\overline{A}^{\,T}$).« -/
theorem povzetek_1 {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (C : Matrix (Fin n) (Fin n) ℂ) (x y : Fin n → ℝ) (z w : Fin n → ℂ) {E F : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] [NormedAddCommGroup F] [InnerProductSpace ℂ F] [FiniteDimensional ℂ F]
    (b : OrthonormalBasis (Fin n) ℝ E) (c : OrthonormalBasis (Fin n) ℂ F) (f : E →ₗ[ℝ] E) (g : F →ₗ[ℂ] F) :
    (∀ u v, inner ℝ (f u) v = inner ℝ u (LinearMap.adjoint f v)) ∧
    LinearMap.toMatrix b.toBasis b.toBasis (LinearMap.adjoint f) = (LinearMap.toMatrix b.toBasis b.toBasis f)ᵀ ∧
    LinearMap.toMatrix c.toBasis c.toBasis (LinearMap.adjoint g) = ((LinearMap.toMatrix c.toBasis c.toBasis g).map star)ᵀ ∧
    (A *ᵥ x) ⬝ᵥ y = x ⬝ᵥ (Aᵀ *ᵥ y) ∧ star (C *ᵥ z) ⬝ᵥ w = star z ⬝ᵥ ((C.map star)ᵀ *ᵥ w) :=
  have h := adjungiranka_matrika A Aᵀ C (C.map star)ᵀ b c f g
  ⟨fun u v => (LinearMap.adjoint_inner_right f u v).symm, h.1, h.2.1, prest A x y, h.2.2.2.2 rfl z w⟩

/-- Povzetek: ortogonalna matrika.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#povzetek-2
besedilo: »Ortogonalna $Q$: $Q^TQ = I$, ohranja dolžine in kote, stolpci so ortonormirani, $\det Q = \pm1$.« -/
theorem povzetek_2 {n : ℕ} (Q : Matrix (Fin n) (Fin n) ℝ) (h : Qᵀ * Q = 1) (x y : Fin n → ℝ) : dol (Q *ᵥ x) = dol x ∧
    (Q *ᵥ x) ⬝ᵥ (Q *ᵥ y) / (dol (Q *ᵥ x) * dol (Q *ᵥ y)) = x ⬝ᵥ y / (dol x * dol y) ∧
    (∀ i j, Q.col i ⬝ᵥ Q.col j = if i = j then 1 else 0) ∧ (Q.det = 1 ∨ Q.det = -1) :=
  have o := ortogonalna Q (ohr h) x y
  ⟨o.1, o.2, st_enota h, (det_ort h).2⟩

example := povzetek_2 (1 : Matrix (Fin 2) (Fin 2) ℝ) (by simp) 0 0

/-- Povzetek: sebiadjungirana (realni del vrstice).
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#povzetek-3
besedilo: »lastne vrednosti so realne, lastni vektorji za različne lastne vrednosti so pravokotni.« -/
theorem povzetek_3 {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : Aᵀ = A) :
    (∀ (l : ℂ) (z : Fin n → ℂ), z ≠ 0 → A.map Complex.ofReal *ᵥ z = l • z → l.im = 0) ∧
    ∀ (l m : ℝ) (x y : Fin n → ℝ), A *ᵥ x = l • x → A *ᵥ y = m • y → l ≠ m → x ⬝ᵥ y = 0 :=
  dve_lastnosti A ((seb_iff A).2 h)

example := (povzetek_3 _ prica12.1).2 1 2 _ _ prica12.2.1 prica12.2.2 (by norm_num)

/-- Povzetek: spektralni izrek.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#povzetek-4
besedilo: »Spektralni izrek: $A = QDQ^T$ z ortogonalno $Q$ iz lastnih vektorjev in realno diagonalno $D$.« -/
theorem povzetek_4 {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : Aᵀ = A) :
    ∃ (Q : Matrix (Fin n) (Fin n) ℝ) (d : Fin n → ℝ), Qᵀ * Q = 1 ∧ (∀ i, A *ᵥ Q.col i = d i • Q.col i) ∧ A = Q * diagonal d * Qᵀ := by
  obtain ⟨Q, d, hQ, hA⟩ := spekter A h
  exact ⟨Q, d, hQ, stolpci hQ hA, hA⟩

example := povzetek_4 (1 : Matrix (Fin 2) (Fin 2) ℝ) (by simp)

/-- Povzetek: glavne osi in polosi.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#povzetek-5
besedilo: »Kvadratna forma $q = x^TAx$ (mešani koeficient razpolovi); v glavnih oseh $q = \sum \lambda_i u_i^2$, polosi elipse $q = c$ sta $\sqrt{c/\lambda_i}$.« -/
theorem povzetek_5 {n : ℕ} (Q A : Matrix (Fin n) (Fin n) ℝ) (d : Fin n → ℝ) (hA : A = Q * diagonal d * Qᵀ) (x : Fin n → ℝ) :
    forma A x = ∑ i, d i * (Qᵀ *ᵥ x) i ^ 2 ∧
    ∀ l1 l2 c u v : ℝ, 0 < l1 → 0 < l2 → 0 < c → (l1 * u ^ 2 + l2 * v ^ 2 = c ↔ (u / √(c / l1)) ^ 2 + (v / √(c / l2)) ^ 2 = 1) :=
  ⟨glavne hA x, elipsa⟩

example := (povzetek_5 (1 : Matrix (Fin 2) (Fin 2) ℝ) 1 1 (by simp) 0).2 1 1 1 0 0 one_pos one_pos one_pos

/-! ## Izpitna naloga 1 -/

/-- Pomožno: glavne osi forme x² + 2y² + 3z² − 4xy − 4yz.
pomozno -/
theorem n1_osi (x y z : ℝ) : forma !![1, -2, 0; -2, 2, -2; 0, -2, 3] ![x, y, z] =
    -((2 * x + 2 * y + z) / 3) ^ 2 + 2 * ((2 * x - y - 2 * z) / 3) ^ 2 + 5 * ((x - 2 * y + 2 * z) / 3) ^ 2 ∧
    ((2 * x + 2 * y + z) / 3) ^ 2 + ((2 * x - y - 2 * z) / 3) ^ 2 + ((x - 2 * y + 2 * z) / 3) ^ 2 = x ^ 2 + y ^ 2 + z ^ 2 := by
  rw [f3]; constructor <;> ring

/-- Naloga 1, korak 1.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#n1-1
besedilo: »Mešana koeficienta razpolovimo: pri $xy$ je $-4$, pri $yz$ je $-4$, pri $xz$ je $0$. Torej $A = \begin{pmatrix}1&-2&0\\-2&2&-2\\0&-2&3\end{pmatrix}$.« -/
theorem n1_1 (x y z : ℝ) : x ^ 2 + 2 * y ^ 2 + 3 * z ^ 2 - 4 * x * y - 4 * y * z = forma !![1, -2, 0; -2, 2, -2; 0, -2, 3] ![x, y, z] ∧
    (!![1, -2, 0; -2, 2, -2; 0, -2, 3] : Matrix (Fin 3) (Fin 3) ℝ)ᵀ = !![1, -2, 0; -2, 2, -2; 0, -2, 3] ∧ (-2 : ℝ) = -4 / 2 := by
  refine ⟨by rw [f3]; ring, by ext i j; fin_cases i <;> fin_cases j <;> rfl, by norm_num⟩

/-- Naloga 1, korak 2.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#n1-2
besedilo: »Karakteristični polinom z razvojem po prvi vrstici: $\det(A - \lambda I) = (1 - \lambda)\bigl[(2 - \lambda)(3 - \lambda) - 4\bigr] + 2\bigl[-2(3 - \lambda)\bigr] = (1 - \lambda)(\lambda^2 - 5\lambda + 2) - 4(3 - \lambda)$.« -/
theorem n1_2 (l : ℝ) : (!![1, -2, 0; -2, 2, -2; 0, -2, 3] - l • (1 : Matrix (Fin 3) (Fin 3) ℝ)).det =
      (1 - l) * ((2 - l) * (3 - l) - 4) + 2 * (-2 * (3 - l)) ∧
    (1 - l) * ((2 - l) * (3 - l) - 4) + 2 * (-2 * (3 - l)) = (1 - l) * (l ^ 2 - 5 * l + 2) - 4 * (3 - l) := by
  rw [dt3]; constructor <;> ring

/-- Naloga 1, korak 3.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#n1-3
besedilo: »Uredimo: $-\lambda^3 + 6\lambda^2 - 3\lambda - 10$. Ničlo $\lambda = -1$ uganemo ($1 + 6 + 3 - 10 = 0$) in delimo: $-(\lambda + 1)(\lambda^2 - 7\lambda + 10) = -(\lambda + 1)(\lambda - 2)(\lambda - 5)$.« -/
theorem n1_3 (l : ℝ) : (1 - l) * (l ^ 2 - 5 * l + 2) - 4 * (3 - l) = -l ^ 3 + 6 * l ^ 2 - 3 * l - 10 ∧ (1 : ℝ) + 6 + 3 - 10 = 0 ∧
    -(-1 : ℝ) ^ 3 + 6 * (-1) ^ 2 - 3 * (-1) - 10 = 0 ∧ -l ^ 3 + 6 * l ^ 2 - 3 * l - 10 = -(l + 1) * (l ^ 2 - 7 * l + 10) ∧
    -(l + 1) * (l ^ 2 - 7 * l + 10) = -(l + 1) * (l - 2) * (l - 5) := by
  refine ⟨by ring, by norm_num, by norm_num, by ring, by ring⟩

/-- Naloga 1, korak 4.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#n1-4
besedilo: »Lastne vrednosti: $\lambda_1 = -1$, $\lambda_2 = 2$, $\lambda_3 = 5$. Preizkus: vsota $6$ je enaka sledi $1 + 2 + 3$.« -/
theorem n1_4 (l : ℝ) : (LV !![1, -2, 0; -2, 2, -2; 0, -2, 3] l ↔ l = -1 ∨ l = 2 ∨ l = 5) ∧ (-1 : ℝ) + 2 + 5 = 6 ∧ (1 : ℝ) + 2 + 3 = 6 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [lv_det, (n1_2 l).1, (n1_2 l).2, (n1_3 l).1, (n1_3 l).2.2.2.1, (n1_3 l).2.2.2.2, mul_eq_zero, mul_eq_zero, neg_eq_zero,
    sub_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg, or_assoc]

/-- Naloga 1, korak 5.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#n1-5
besedilo: »$\lambda_1 = -1$: sistem $(A + I)v = 0$ da $2v_1 - 2v_2 = 0$ in $-2v_2 + 4v_3 = 0$, torej $v = (2, 2, 1)$. Preizkus: $A(2, 2, 1) = (-2, -2, -1)$.« -/
theorem n1_5 (x y z : ℝ) : (!![1, -2, 0; -2, 2, -2; 0, -2, 3] *ᵥ ![x, y, z] = (-1 : ℝ) • ![x, y, z] ↔ 2 * x - 2 * y = 0 ∧ -2 * y + 4 * z = 0) ∧
    (2 * x - 2 * y = 0 ∧ -2 * y + 4 * z = 0 ↔ ![x, y, z] = z • ![2, 2, 1]) ∧
    !![1, -2, 0; -2, 2, -2; 0, -2, 3] *ᵥ ![(2 : ℝ), 2, 1] = ![-2, -2, -1] := by
  rw [mv3, sm3, sm3, mv3, en3, en3, en3]
  refine ⟨⟨fun ⟨h1, h2, h3⟩ => ⟨by linarith, by linarith⟩, fun ⟨h1, h2⟩ => ⟨by linarith, by linarith, by linarith⟩⟩,
    ⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith, by linarith⟩, fun ⟨h1, h2, h3⟩ => ⟨by linarith, by linarith⟩⟩, by norm_num⟩

/-- Naloga 1, korak 6.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#n1-6
besedilo: »$\lambda_2 = 2$: sistem $(A - 2I)v = 0$ da $-v_1 - 2v_2 = 0$ in $-2v_2 + v_3 = 0$, torej $v = (2, -1, -2)$. Preizkus: $A(2, -1, -2) = (4, -2, -4)$.« -/
theorem n1_6 (x y z : ℝ) : (!![1, -2, 0; -2, 2, -2; 0, -2, 3] *ᵥ ![x, y, z] = (2 : ℝ) • ![x, y, z] ↔ -x - 2 * y = 0 ∧ -2 * y + z = 0) ∧
    (-x - 2 * y = 0 ∧ -2 * y + z = 0 ↔ ![x, y, z] = (-y) • ![2, -1, -2]) ∧
    !![1, -2, 0; -2, 2, -2; 0, -2, 3] *ᵥ ![(2 : ℝ), -1, -2] = ![4, -2, -4] := by
  rw [mv3, sm3, sm3, mv3, en3, en3, en3]
  refine ⟨⟨fun ⟨h1, h2, h3⟩ => ⟨by linarith, by linarith⟩, fun ⟨h1, h2⟩ => ⟨by linarith, by linarith, by linarith⟩⟩,
    ⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith, by linarith⟩, fun ⟨h1, h2, h3⟩ => ⟨by linarith, by linarith⟩⟩, by norm_num⟩

/-- Naloga 1, korak 7.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#n1-7
besedilo: »$\lambda_3 = 5$: sistem $(A - 5I)v = 0$ da $-4v_1 - 2v_2 = 0$ in $-2v_2 - 2v_3 = 0$, torej $v = (1, -2, 2)$. Preizkus: $A(1, -2, 2) = (5, -10, 10)$.« -/
theorem n1_7 (x y z : ℝ) : (!![1, -2, 0; -2, 2, -2; 0, -2, 3] *ᵥ ![x, y, z] = (5 : ℝ) • ![x, y, z] ↔ -4 * x - 2 * y = 0 ∧ -2 * y - 2 * z = 0) ∧
    (-4 * x - 2 * y = 0 ∧ -2 * y - 2 * z = 0 ↔ ![x, y, z] = x • ![1, -2, 2]) ∧
    !![1, -2, 0; -2, 2, -2; 0, -2, 3] *ᵥ ![(1 : ℝ), -2, 2] = ![5, -10, 10] := by
  rw [mv3, sm3, sm3, mv3, en3, en3, en3]
  refine ⟨⟨fun ⟨h1, h2, h3⟩ => ⟨by linarith, by linarith⟩, fun ⟨h1, h2⟩ => ⟨by linarith, by linarith, by linarith⟩⟩,
    ⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith, by linarith⟩, fun ⟨h1, h2, h3⟩ => ⟨by linarith, by linarith⟩⟩, by norm_num⟩

/-- Naloga 1, korak 8 (pravokotnost in dolžine).
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#n1-8
besedilo: »Vektorji so paroma pravokotni: $4 - 2 - 2 = 0$, $2 - 4 + 2 = 0$, $2 + 2 - 4 = 0$. Vsak ima dolžino $\sqrt{4 + 4 + 1} = 3$, zato jih delimo s $3$:« -/
theorem n1_8 : ![(2 : ℝ), 2, 1] ⬝ᵥ ![2, -1, -2] = 4 - 2 - 2 ∧ (4 : ℝ) - 2 - 2 = 0 ∧ ![(2 : ℝ), 2, 1] ⬝ᵥ ![1, -2, 2] = 2 - 4 + 2 ∧
    (2 : ℝ) - 4 + 2 = 0 ∧ ![(2 : ℝ), -1, -2] ⬝ᵥ ![1, -2, 2] = 2 + 2 - 4 ∧ (2 : ℝ) + 2 - 4 = 0 ∧ √(4 + 4 + 1) = (3 : ℝ) ∧
    dol ![2, 2, 1] = 3 ∧ dol ![2, -1, -2] = 3 ∧ dol ![1, -2, 2] = 3 := by
  have h : √(9 : ℝ) = 3 := by rw [show (9 : ℝ) = 3 * 3 by norm_num, Real.sqrt_mul_self (by norm_num)]
  simp only [dol, dp3]
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_, ?_, ?_, ?_⟩ <;> norm_num [h]

/-- Ortogonalna matrika iz naloge 1. -/
noncomputable def Qn : Matrix (Fin 3) (Fin 3) ℝ := !![2 / 3, 2 / 3, 1 / 3; 2 / 3, -1 / 3, -2 / 3; 1 / 3, -2 / 3, 2 / 3]

/-- Naloga 1, matriki Q in D.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#n1-8b
besedilo: »$$Q = \tfrac13\begin{pmatrix}2&2&1\\2&-1&-2\\1&-2&2\end{pmatrix}, \quad D = \begin{pmatrix}-1&0&0\\0&2&0\\0&0&5\end{pmatrix}.$$« -/
theorem n1_8b : Qn = (1 / 3 : ℝ) • !![2, 2, 1; 2, -1, -2; 1, -2, 2] ∧ Qnᵀ * Qn = 1 ∧
    Qn * !![-1, 0, 0; 0, 2, 0; 0, 0, 5] * Qnᵀ = !![1, -2, 0; -2, 2, -2; 0, -2, 3] := by
  refine ⟨?_, ?_, ?_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;> simp [Qn, Matrix.mul_apply, Fin.sum_univ_succ] <;> norm_num

/-- Naloga 1, korak 9.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#n1-9
besedilo: »(b) V koordinatah $u = Q^Tx$ je $q = -u_1^2 + 2u_2^2 + 5u_3^2$. Lastne vrednosti imajo različne predznake, zato je forma nedefinitna; na primer $q(2, 2, 1) = 4 + 8 + 3 - 16 - 8 = -9 < 0$ in $q(0, 0, 1) = 3 > 0$.« -/
theorem n1_9 (x : Fin 3 → ℝ) : forma !![1, -2, 0; -2, 2, -2; 0, -2, 3] x = -(Qnᵀ *ᵥ x) 0 ^ 2 + 2 * (Qnᵀ *ᵥ x) 1 ^ 2 + 5 * (Qnᵀ *ᵥ x) 2 ^ 2 ∧
    forma !![1, -2, 0; -2, 2, -2; 0, -2, 3] ![2, 2, 1] = 4 + 8 + 3 - 16 - 8 ∧ (4 : ℝ) + 8 + 3 - 16 - 8 = -9 ∧ (-9 : ℝ) < 0 ∧
    forma !![1, -2, 0; -2, 2, -2; 0, -2, 3] ![0, 0, 1] = 3 ∧ (3 : ℝ) > 0 := by
  refine ⟨?_, by rw [f3]; norm_num, by norm_num, by norm_num, by rw [f3]; norm_num, by norm_num⟩
  rw [vek3 x, (n1_osi _ _ _).1]
  simp [Qn, Matrix.mulVec, dotProduct, Fin.sum_univ_succ]; ring

/-- Pomožno: meji na enotski sferi.
pomozno -/
theorem n1_meji (x y z : ℝ) (h : x ^ 2 + y ^ 2 + z ^ 2 = 1) :
    -1 ≤ forma !![1, -2, 0; -2, 2, -2; 0, -2, 3] ![x, y, z] ∧ forma !![1, -2, 0; -2, 2, -2; 0, -2, 3] ![x, y, z] ≤ 5 ∧
    (forma !![1, -2, 0; -2, 2, -2; 0, -2, 3] ![x, y, z] = 5 ↔ ![x, y, z] = ![1 / 3, -2 / 3, 2 / 3] ∨ ![x, y, z] = ![-1 / 3, 2 / 3, -2 / 3]) ∧
    (forma !![1, -2, 0; -2, 2, -2; 0, -2, 3] ![x, y, z] = -1 ↔ ![x, y, z] = ![2 / 3, 2 / 3, 1 / 3] ∨ ![x, y, z] = ![-2 / 3, -2 / 3, -1 / 3]) := by
  obtain ⟨e1, e2⟩ := n1_osi x y z
  rw [h] at e2
  have a := sq_nonneg ((2 * x + 2 * y + z) / 3)
  have b := sq_nonneg ((2 * x - y - 2 * z) / 3)
  have c := sq_nonneg ((x - 2 * y + 2 * z) / 3)
  rw [e1]
  simp only [en3]
  refine ⟨by linarith, by linarith, ⟨fun h5 => ?_, ?_⟩, ⟨fun h5 => ?_, ?_⟩⟩
  · have a0 : ((2 * x + 2 * y + z) / 3) ^ 2 = 0 := by linarith
    have b0 : ((2 * x - y - 2 * z) / 3) ^ 2 = 0 := by linarith
    have c0 : ((x - 2 * y + 2 * z) / 3) ^ 2 = 1 := by linarith
    have a1 := pow_eq_zero_iff two_ne_zero |>.1 a0
    have b1 := pow_eq_zero_iff two_ne_zero |>.1 b0
    rcases kv1 c0 with c1 | c1
    · left; refine ⟨?_, ?_, ?_⟩ <;> linarith
    · right; refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro (⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩) <;> norm_num
  · have c0 : ((x - 2 * y + 2 * z) / 3) ^ 2 = 0 := by linarith
    have b0 : ((2 * x - y - 2 * z) / 3) ^ 2 = 0 := by linarith
    have a0 : ((2 * x + 2 * y + z) / 3) ^ 2 = 1 := by linarith
    have c1 := pow_eq_zero_iff two_ne_zero |>.1 c0
    have b1 := pow_eq_zero_iff two_ne_zero |>.1 b0
    rcases kv1 a0 with a1 | a1
    · left; refine ⟨?_, ?_, ?_⟩ <;> linarith
    · right; refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro (⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩) <;> norm_num

/-- Naloga 1, korak 10.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#n1-10
besedilo: »(c) Ker je $Q$ ortogonalna, je $u_1^2 + u_2^2 + u_3^2 = x^2 + y^2 + z^2 = 1$. Zato je $q = -u_1^2 + 2u_2^2 + 5u_3^2 \leq 5(u_1^2 + u_2^2 + u_3^2) = 5$, enakost velja pri $u = (0, 0, \pm 1)$. Enako je $q \geq -(u_1^2 + u_2^2 + u_3^2) = -1$, enakost pri $u = (\pm 1, 0, 0)$.« -/
theorem n1_10 (x : Fin 3 → ℝ) (hx : x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2 = 1) (u1 u2 u3 : ℝ) (h1 : u1 = (Qnᵀ *ᵥ x) 0) (h2 : u2 = (Qnᵀ *ᵥ x) 1)
    (h3 : u3 = (Qnᵀ *ᵥ x) 2) : u1 ^ 2 + u2 ^ 2 + u3 ^ 2 = x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2 ∧
    forma !![1, -2, 0; -2, 2, -2; 0, -2, 3] x = -u1 ^ 2 + 2 * u2 ^ 2 + 5 * u3 ^ 2 ∧
    -u1 ^ 2 + 2 * u2 ^ 2 + 5 * u3 ^ 2 ≤ 5 * (u1 ^ 2 + u2 ^ 2 + u3 ^ 2) ∧ 5 * (u1 ^ 2 + u2 ^ 2 + u3 ^ 2) = 5 ∧
    (-u1 ^ 2 + 2 * u2 ^ 2 + 5 * u3 ^ 2 = 5 ↔ u1 = 0 ∧ u2 = 0 ∧ (u3 = 1 ∨ u3 = -1)) ∧
    -(u1 ^ 2 + u2 ^ 2 + u3 ^ 2) ≤ -u1 ^ 2 + 2 * u2 ^ 2 + 5 * u3 ^ 2 ∧ -(u1 ^ 2 + u2 ^ 2 + u3 ^ 2) = -1 ∧
    (-u1 ^ 2 + 2 * u2 ^ 2 + 5 * u3 ^ 2 = -1 ↔ (u1 = 1 ∨ u1 = -1) ∧ u2 = 0 ∧ u3 = 0) := by
  have e : u1 ^ 2 + u2 ^ 2 + u3 ^ 2 = x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2 := by
    have := ohr' n1_8b.2.1 x
    simp only [dotProduct, Fin.sum_univ_three] at this
    rw [h1, h2, h3]; linarith
  have q : forma !![1, -2, 0; -2, 2, -2; 0, -2, 3] x = -u1 ^ 2 + 2 * u2 ^ 2 + 5 * u3 ^ 2 := by rw [h1, h2, h3]; exact (n1_9 x).1
  have s : u1 ^ 2 + u2 ^ 2 + u3 ^ 2 = 1 := e.trans hx
  clear h1 h2 h3
  have a := sq_nonneg u1
  have b := sq_nonneg u2
  have c := sq_nonneg u3
  refine ⟨e, q, by linarith, by linarith, ⟨fun h => ?_, ?_⟩, by linarith, by linarith, ⟨fun h => ?_, ?_⟩⟩
  · exact ⟨pow_eq_zero_iff two_ne_zero |>.1 (by linarith), pow_eq_zero_iff two_ne_zero |>.1 (by linarith),
      kv1 (by linarith)⟩
  · rintro ⟨rfl, rfl, rfl | rfl⟩ <;> norm_num
  · exact ⟨kv1 (by linarith), pow_eq_zero_iff two_ne_zero |>.1 (by linarith),
      pow_eq_zero_iff two_ne_zero |>.1 (by linarith)⟩
  · rintro ⟨rfl | rfl, rfl, rfl⟩ <;> norm_num

example := n1_10 (![1, 0, 0]) (by simp) ((Qnᵀ *ᵥ ![1, 0, 0]) 0) ((Qnᵀ *ᵥ ![1, 0, 0]) 1) ((Qnᵀ *ᵥ ![1, 0, 0]) 2) rfl rfl rfl

/-- Naloga 1, odgovor.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#n1-11
besedilo: »Odgovor: $A = QDQ^T$ s $Q$ in $D$ iz koraka 8; $q = -u_1^2 + 2u_2^2 + 5u_3^2$ je nedefinitna; na enotski sferi je največja vrednost $5$ v točkah $\pm\tfrac13(1, -2, 2)$, najmanjša $-1$ v točkah $\pm\tfrac13(2, 2, 1)$.« -/
theorem n1_11 : Qn * !![-1, 0, 0; 0, 2, 0; 0, 0, 5] * Qnᵀ = !![1, -2, 0; -2, 2, -2; 0, -2, 3] ∧
    (∀ x : Fin 3 → ℝ, forma !![1, -2, 0; -2, 2, -2; 0, -2, 3] x = -(Qnᵀ *ᵥ x) 0 ^ 2 + 2 * (Qnᵀ *ᵥ x) 1 ^ 2 + 5 * (Qnᵀ *ᵥ x) 2 ^ 2) ∧
    ((∃ x, forma !![1, -2, 0; -2, 2, -2; 0, -2, 3] x < 0) ∧ ∃ x, 0 < forma !![1, -2, 0; -2, 2, -2; 0, -2, 3] x) ∧
    ∀ x y z : ℝ, x ^ 2 + y ^ 2 + z ^ 2 = 1 →
      -1 ≤ forma !![1, -2, 0; -2, 2, -2; 0, -2, 3] ![x, y, z] ∧ forma !![1, -2, 0; -2, 2, -2; 0, -2, 3] ![x, y, z] ≤ 5 ∧
      (forma !![1, -2, 0; -2, 2, -2; 0, -2, 3] ![x, y, z] = 5 ↔ ![x, y, z] = ![1 / 3, -2 / 3, 2 / 3] ∨ ![x, y, z] = ![-1 / 3, 2 / 3, -2 / 3]) ∧
      (forma !![1, -2, 0; -2, 2, -2; 0, -2, 3] ![x, y, z] = -1 ↔ ![x, y, z] = ![2 / 3, 2 / 3, 1 / 3] ∨ ![x, y, z] = ![-2 / 3, -2 / 3, -1 / 3]) :=
  ⟨n1_8b.2.2, fun x => (n1_9 x).1, ⟨⟨![2, 2, 1], by rw [f3]; norm_num⟩, ![0, 0, 1], by rw [f3]; norm_num⟩, n1_meji⟩

example := n1_11.2.2.2 1 0 0 (by norm_num)

/-! ## Izpitna naloga 2 -/

/-- Naloga 2, definiciji.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#n2-1
besedilo: »Definiciji: $A$ je sebiadjungirana, če je $\langle Ax, y\rangle = \langle x, Ay\rangle$ za vse $x, y$ (v ortonormirani bazi $A^T = A$). $Q$ je ortogonalna, če je $\langle Qx, Qy\rangle = \langle x, y\rangle$ za vse $x, y$ (matrično $Q^TQ = I$).« -/
theorem n2_1 {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : ((∀ x y : Fin n → ℝ, (A *ᵥ x) ⬝ᵥ y = x ⬝ᵥ (A *ᵥ y)) ↔ Aᵀ = A) ∧
    ((∀ x y : Fin n → ℝ, (A *ᵥ x) ⬝ᵥ (A *ᵥ y) = x ⬝ᵥ y) ↔ Aᵀ * A = 1) := ⟨seb_iff A, ort_iff A⟩

/-- Naloga 2, spektralni izrek.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#n2-2
besedilo: »Spektralni izrek: za vsako sebiadjungirano preslikavo $A$ na končnorazsežnem realnem prostoru s skalarnim produktom obstaja ortonormirana baza iz lastnih vektorjev; matrično $A = QDQ^T$ z ortogonalno $Q$ in realno diagonalno $D$.« -/
theorem n2_2 : (∀ (V : Type) [NormedAddCommGroup V] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V] (A : V →ₗ[ℝ] V),
      (∀ x y, inner ℝ (A x) y = inner ℝ x (A y)) → ∃ (e : OrthonormalBasis (Fin (Module.finrank ℝ V)) ℝ V)
        (l : Fin (Module.finrank ℝ V) → ℝ), ∀ i, A (e i) = l i • e i) ∧
    ∀ (n : ℕ) (A : Matrix (Fin n) (Fin n) ℝ), Aᵀ = A →
      ∃ (Q : Matrix (Fin n) (Fin n) ℝ) (d : Fin n → ℝ), Qᵀ * Q = 1 ∧ A = Q * diagonal d * Qᵀ :=
  ⟨fun _ _ _ _ A h => spektralni_izrek A h, fun _ A h => spekter A h⟩

example := n2_2.2 2 1 (by simp)

/-- Naloga 2 (a), leva in desna stran.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#n2-3
besedilo: »(a) Naj bo $Az = \lambda z$ s kompleksnima $\lambda$ in $z \neq 0$. Ker je $A$ realna in simetrična, je $\overline{z}^{\,T}Az = \overline{(Az)}^{\,T}z$. Leva stran je $\lambda\,\overline{z}^{\,T}z$, desna $\overline{\lambda}\,\overline{z}^{\,T}z$.« -/
theorem n2_3 {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : Aᵀ = A) (l : ℂ) (z : Fin n → ℂ) (hz : z ≠ 0)
    (h1 : A.map Complex.ofReal *ᵥ z = l • z) :
    star z ⬝ᵥ (A.map Complex.ofReal *ᵥ z) = star (A.map Complex.ofReal *ᵥ z) ⬝ᵥ z ∧
    star z ⬝ᵥ (A.map Complex.ofReal *ᵥ z) = l * (star z ⬝ᵥ z) ∧
    star (A.map Complex.ofReal *ᵥ z) ⬝ᵥ z = star l * (star z ⬝ᵥ z) :=
  have k := kompl A h l z hz h1
  ⟨k.2.1, k.2.2.1, k.2.2.2.1⟩

example := n2_3 (0 : Matrix (Fin 1) (Fin 1) ℝ) (by simp) 0 1 one_ne_zero (by ext i; simp [Matrix.mulVec, dotProduct])

/-- Naloga 2 (a), sklep.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#n2-4
besedilo: »Ker je $\overline{z}^{\,T}z = \|z\|^2 > 0$, sledi $\lambda = \overline{\lambda}$, torej $\lambda \in \mathbb{R}$.« -/
theorem n2_4 {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : Aᵀ = A) (l : ℂ) (z : Fin n → ℂ) (hz : z ≠ 0)
    (h1 : A.map Complex.ofReal *ᵥ z = l • z) :
    star z ⬝ᵥ z = ((∑ i, ‖z i‖ ^ 2 : ℝ) : ℂ) ∧ 0 < ∑ i, ‖z i‖ ^ 2 ∧ l = star l ∧ ∃ r : ℝ, l = r :=
  have k := kompl A h l z hz h1
  ⟨k.2.2.2.2.1, k.2.2.2.2.2.1, k.2.2.2.2.2.2.1.symm, l.re, Complex.ext rfl (by simpa using k.2.2.2.2.2.2.2)⟩

example := n2_4 (0 : Matrix (Fin 1) (Fin 1) ℝ) (by simp) 0 1 one_ne_zero (by ext i; simp [Matrix.mulVec, dotProduct])

/-- Naloga 2 (b).
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#n2-5
besedilo: »(b) Naj bo $Ax = \lambda x$, $Ay = \mu y$, $\lambda \neq \mu$. Potem $\lambda\langle x, y\rangle = \langle Ax, y\rangle = \langle x, Ay\rangle = \mu\langle x, y\rangle$, torej $(\lambda - \mu)\langle x, y\rangle = 0$ in $\langle x, y\rangle = 0$.« -/
theorem n2_5 {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : Aᵀ = A) (l m : ℝ) (x y : Fin n → ℝ) (hx : A *ᵥ x = l • x)
    (hy : A *ᵥ y = m • y) (hlm : l ≠ m) : l * (x ⬝ᵥ y) = (A *ᵥ x) ⬝ᵥ y ∧ (A *ᵥ x) ⬝ᵥ y = x ⬝ᵥ (A *ᵥ y) ∧
    x ⬝ᵥ (A *ᵥ y) = m * (x ⬝ᵥ y) ∧ (l - m) * (x ⬝ᵥ y) = 0 ∧ x ⬝ᵥ y = 0 :=
  have p := prav A h l m x y hx hy
  ⟨p.1, p.2.1, p.2.2.1, p.2.2.2.1, p.2.2.2.2 hlm⟩

example := n2_5 _ prica12.1 1 2 _ _ prica12.2.1 prica12.2.2 (by norm_num)

/-- Naloga 2 (c).
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#n2-6
besedilo: »(c) Naj bo $Qx = \lambda x$, $x \neq 0$, $\lambda \in \mathbb{R}$. Ortogonalna preslikava ohranja dolžine: $\|x\|^2 = \langle Qx, Qx\rangle = \lambda^2\|x\|^2$. Ker je $\|x\| \neq 0$, je $\lambda^2 = 1$ in $\lambda = \pm 1$.« -/
theorem n2_6 {n : ℕ} (Q : Matrix (Fin n) (Fin n) ℝ) (h : JeOrt Q) (l : ℝ) (x : Fin n → ℝ) (hx : x ≠ 0) (h1 : Q *ᵥ x = l • x) :
    x ⬝ᵥ x = (Q *ᵥ x) ⬝ᵥ (Q *ᵥ x) ∧ (Q *ᵥ x) ⬝ᵥ (Q *ᵥ x) = l ^ 2 * (x ⬝ᵥ x) ∧ x ⬝ᵥ x ≠ 0 ∧ l ^ 2 = 1 ∧ (l = 1 ∨ l = -1) := by
  have e1 := h x x
  have e2 : (Q *ᵥ x) ⬝ᵥ (Q *ᵥ x) = l ^ 2 * (x ⬝ᵥ x) := by rw [h1, smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul]; ring
  have e3 := (dpos hx).ne'
  have e4 : l ^ 2 = 1 := mul_right_cancel₀ e3 (by rw [← e2, e1, one_mul])
  exact ⟨e1.symm, e2, e3, e4, kv1 e4⟩

example := n2_6 (1 : Matrix (Fin 1) (Fin 1) ℝ) (by intro x y; simp) 1 1 one_ne_zero (by simp)

/-- Pomožno: produkt simetričnih matrik.
pomozno -/
theorem produkt {n : ℕ} (A B : Matrix (Fin n) (Fin n) ℝ) (hA : Aᵀ = A) (hB : Bᵀ = B) :
    (A * B)ᵀ = Bᵀ * Aᵀ ∧ Bᵀ * Aᵀ = B * A ∧ ((A * B)ᵀ = A * B ↔ A * B = B * A) := by
  refine ⟨Matrix.transpose_mul A B, by rw [hA, hB], ?_⟩
  rw [Matrix.transpose_mul, hA, hB, eq_comm]

/-- Naloga 2 (d).
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#n2-7
besedilo: »(d) Ne. Za simetrični $A$ in $B$ je $(AB)^T = B^TA^T = BA$, zato je $AB$ simetrična natanko tedaj, ko $A$ in $B$ komutirata.« -/
theorem n2_7 {n : ℕ} (A B : Matrix (Fin n) (Fin n) ℝ) (hA : Aᵀ = A) (hB : Bᵀ = B) :
    (A * B)ᵀ = Bᵀ * Aᵀ ∧ Bᵀ * Aᵀ = B * A ∧ ((A * B)ᵀ = A * B ↔ A * B = B * A) := produkt A B hA hB

example := n2_7 (1 : Matrix (Fin 2) (Fin 2) ℝ) 1 (by simp) (by simp)

/-- Naloga 2 (d), protiprimer.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#n2-8
besedilo: »Protiprimer: $A = \begin{pmatrix}1&0\\0&2\end{pmatrix}$, $B = \begin{pmatrix}0&1\\1&0\end{pmatrix}$. Tedaj je $AB = \begin{pmatrix}0&1\\2&0\end{pmatrix}$, kar ni simetrična matrika.« -/
theorem n2_8 : !![1, 0; 0, 2] * !![0, 1; 1, 0] = !![(0 : ℝ), 1; 2, 0] ∧ (!![(0 : ℝ), 1; 2, 0])ᵀ ≠ !![0, 1; 2, 0] ∧
    (!![(1 : ℝ), 0; 0, 2])ᵀ = !![1, 0; 0, 2] ∧ (!![(0 : ℝ), 1; 1, 0])ᵀ = !![0, 1; 1, 0] := by
  refine ⟨by rw [mm2, em2]; norm_num, by rw [tr2, ne_eq, em2]; norm_num, tr2 _ _ _ _, tr2 _ _ _ _⟩

/-- Naloga 2, odgovor (del o produktu).
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#n2-9
besedilo: »produkt simetričnih matrik je simetričen natanko tedaj, ko matriki komutirata.« -/
theorem n2_9 {n : ℕ} (A B : Matrix (Fin n) (Fin n) ℝ) (hA : Aᵀ = A) (hB : Bᵀ = B) : (A * B)ᵀ = A * B ↔ A * B = B * A :=
  (produkt A B hA hB).2.2

example := n2_9 (1 : Matrix (Fin 2) (Fin 2) ℝ) 1 (by simp) (by simp)

/-! ## Izpitna naloga 3 -/

/-- Matrika forme q_a. -/
def Aa (a : ℝ) : Matrix (Fin 3) (Fin 3) ℝ := !![1, a, a; a, 1, a; a, a, 1]

/-- Pomožno: forma q_a v glavnih oseh.
pomozno -/
theorem qa (a x y z : ℝ) : forma (Aa a) ![x, y, z] = x ^ 2 + y ^ 2 + z ^ 2 + 2 * a * (x * y + x * z + y * z) ∧
    forma (Aa a) ![x, y, z] = (1 + 2 * a) * ((x + y + z) / √3) ^ 2 + (1 - a) * (((x - y) / √2) ^ 2 + ((x + y - 2 * z) / √6) ^ 2) := by
  rw [Aa, f3, div_pow, div_pow, div_pow, Real.sq_sqrt (by norm_num), Real.sq_sqrt (by norm_num), Real.sq_sqrt (by norm_num)]
  constructor <;> ring

/-- Naloga 3, korak 1.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#n3-1
besedilo: »Matrika forme (mešane koeficiente $2a$ razpolovimo): $A = \begin{pmatrix}1&a&a\\a&1&a\\a&a&1\end{pmatrix}$.« -/
theorem n3_1 (a x y z : ℝ) : x ^ 2 + y ^ 2 + z ^ 2 + 2 * a * (x * y + x * z + y * z) = forma !![1, a, a; a, 1, a; a, a, 1] ![x, y, z] ∧
    2 * a / 2 = a := ⟨(qa a x y z).1.symm, by ring⟩

/-- Naloga 3, korak 2.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#n3-2
besedilo: »Vsota vsake vrstice je $1 + 2a$, zato je $A(1, 1, 1) = (1 + 2a)(1, 1, 1)$: lastna vrednost $\lambda_1 = 1 + 2a$.« -/
theorem n3_2 (a : ℝ) : 1 + a + a = 1 + 2 * a ∧ Aa a *ᵥ ![1, 1, 1] = (1 + 2 * a) • ![1, 1, 1] ∧ LV (Aa a) (1 + 2 * a) := by
  have h : Aa a *ᵥ ![1, 1, 1] = (1 + 2 * a) • ![1, 1, 1] := by rw [Aa, mv3, sm3, en3]; refine ⟨?_, ?_, ?_⟩ <;> ring
  exact ⟨by ring, h, ![1, 1, 1], by rw [nn3]; norm_num, h⟩

/-- Naloga 3, korak 3.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#n3-3
besedilo: »$A(1, -1, 0) = (1 - a,\ a - 1,\ 0) = (1 - a)(1, -1, 0)$: lastna vrednost $\lambda_2 = 1 - a$.« -/
theorem n3_3 (a : ℝ) : Aa a *ᵥ ![1, -1, 0] = ![1 - a, a - 1, 0] ∧ ![1 - a, a - 1, 0] = (1 - a) • ![1, -1, 0] ∧ LV (Aa a) (1 - a) := by
  have h : Aa a *ᵥ ![1, -1, 0] = ![1 - a, a - 1, 0] := by rw [Aa, mv3, en3]; refine ⟨?_, ?_, ?_⟩ <;> ring
  have h2 : ![1 - a, a - 1, 0] = (1 - a) • ![1, -1, 0] := by rw [sm3, en3]; refine ⟨?_, ?_, ?_⟩ <;> ring
  exact ⟨h, h2, ![1, -1, 0], by rw [nn3]; norm_num, h.trans h2⟩

/-- Naloga 3, korak 4.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#n3-4
besedilo: »$A(1, 1, -2) = (1 + a - 2a,\ a + 1 - 2a,\ 2a - 2) = (1 - a)(1, 1, -2)$: spet $1 - a$, torej je ta lastna vrednost dvojna. Preizkus s sledjo: $(1 + 2a) + 2(1 - a) = 3$.« -/
theorem n3_4 (a : ℝ) : Aa a *ᵥ ![1, 1, -2] = ![1 + a - 2 * a, a + 1 - 2 * a, 2 * a - 2] ∧
    ![1 + a - 2 * a, a + 1 - 2 * a, 2 * a - 2] = (1 - a) • ![1, 1, -2] ∧
    (∀ l : ℝ, (Aa a - l • (1 : Matrix (Fin 3) (Fin 3) ℝ)).det = (1 + 2 * a - l) * (1 - a - l) ^ 2) ∧ (1 + 2 * a) + 2 * (1 - a) = 3 ∧
    (Aa a).trace = 3 := by
  refine ⟨?_, ?_, fun l => by rw [Aa, dt3]; ring, by ring, ?_⟩
  · rw [Aa, mv3, en3]; refine ⟨?_, ?_, ?_⟩ <;> ring
  · rw [sm3, en3]; refine ⟨?_, ?_, ?_⟩ <;> ring
  · simp [Aa, Matrix.trace, Fin.sum_univ_succ]; norm_num

/-- Naloga 3, korak 5.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#n3-5
besedilo: »Vektorji $(1, 1, 1)$, $(1, -1, 0)$, $(1, 1, -2)$ so paroma pravokotni: $1 - 1 + 0 = 0$, $1 + 1 - 2 = 0$, $1 - 1 + 0 = 0$. Po normiranju (dolžine $\sqrt3$, $\sqrt2$, $\sqrt6$) so stolpci ortogonalne $Q$. Pri $a = 0$ je $A = I$ in je vsak neničelni vektor lasten.« -/
theorem n3_5 : ![(1 : ℝ), 1, 1] ⬝ᵥ ![1, -1, 0] = 1 - 1 + 0 ∧ (1 : ℝ) - 1 + 0 = 0 ∧ ![(1 : ℝ), 1, 1] ⬝ᵥ ![1, 1, -2] = 1 + 1 - 2 ∧
    (1 : ℝ) + 1 - 2 = 0 ∧ ![(1 : ℝ), -1, 0] ⬝ᵥ ![1, 1, -2] = 1 - 1 + 0 ∧ dol ![1, 1, 1] = √3 ∧ dol ![1, -1, 0] = √2 ∧ dol ![1, 1, -2] = √6 ∧
    !![1 / √3, 1 / √2, 1 / √6; 1 / √3, -(1 / √2), 1 / √6; 1 / √3, 0, -2 * (1 / √6)]ᵀ *
      !![1 / √3, 1 / √2, 1 / √6; 1 / √3, -(1 / √2), 1 / √6; 1 / √3, 0, -2 * (1 / √6)] = 1 ∧
    Aa 0 = 1 ∧ ∀ x : Fin 3 → ℝ, Aa 0 *ᵥ x = (1 : ℝ) • x := by
  have h : Aa 0 = 1 := by unfold Aa; exact Matrix.one_fin_three.symm
  simp only [dol, dp3]
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    qrst _ _ _ (kor 3 (by norm_num)) (kor 2 (by norm_num)) (kor 6 (by norm_num)), h, fun x => by rw [h, Matrix.one_mulVec, one_smul]⟩

/-- Pomožno: definitnost forme q_a.
pomozno -/
theorem qa_pd (a : ℝ) : PD (Aa a) ↔ -1 / 2 < a ∧ a < 1 := by
  constructor
  · intro h
    have h1 := h ![1, 1, 1] (by rw [nn3]; norm_num)
    have h2 := h ![1, -1, 0] (by rw [nn3]; norm_num)
    rw [(qa _ _ _ _).1] at h1 h2
    constructor <;> linarith
  · rintro ⟨h1, h2⟩ x hx
    rw [vek3 x] at hx ⊢
    rw [nn3] at hx
    rw [(qa _ _ _ _).1]
    generalize x 0 = p at *
    generalize x 1 = q at *
    generalize x 2 = r at *
    have e : 3 * (p ^ 2 + q ^ 2 + r ^ 2 + 2 * a * (p * q + p * r + q * r)) =
      (1 + 2 * a) * (p + q + r) ^ 2 + (1 - a) * ((p - q) ^ 2 + (p - r) ^ 2 + (q - r) ^ 2) := by ring
    have k1 : 0 < 1 + 2 * a := by linarith
    have k2 : 0 < 1 - a := by linarith
    have b1 := mul_nonneg k1.le (sq_nonneg (p + q + r))
    have s : 0 ≤ (p - q) ^ 2 + (p - r) ^ 2 + (q - r) ^ 2 := by positivity
    have b2 := mul_nonneg k2.le s
    by_contra hn
    push Not at hn
    have c1 : (p + q + r) ^ 2 = 0 := (mul_eq_zero.1 (le_antisymm (by linarith) b1)).resolve_left k1.ne'
    have c2 : (p - q) ^ 2 + (p - r) ^ 2 + (q - r) ^ 2 = 0 := (mul_eq_zero.1 (le_antisymm (by linarith) b2)).resolve_left k2.ne'
    have d1 := pow_eq_zero_iff two_ne_zero |>.1 c1
    have d2 : (p - q) ^ 2 = 0 := by linarith [sq_nonneg (p - q), sq_nonneg (p - r), sq_nonneg (q - r)]
    have d3 : (p - r) ^ 2 = 0 := by linarith [sq_nonneg (p - q), sq_nonneg (p - r), sq_nonneg (q - r)]
    have d4 := pow_eq_zero_iff two_ne_zero |>.1 d2
    have d5 := pow_eq_zero_iff two_ne_zero |>.1 d3
    exact hx ⟨by linarith, by linarith, by linarith⟩

/-- Naloga 3, korak 6.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#n3-6
besedilo: »(b) V glavnih oseh: $q_a = (1 + 2a)u_1^2 + (1 - a)(u_2^2 + u_3^2)$. Forma je pozitivno definitna natanko tedaj, ko je $1 + 2a > 0$ in $1 - a > 0$, torej za $-\tfrac12 < a < 1$.« -/
theorem n3_6 (a x y z u1 u2 u3 : ℝ) (h1 : u1 = (x + y + z) / √3) (h2 : u2 = (x - y) / √2) (h3 : u3 = (x + y - 2 * z) / √6) :
    forma (Aa a) ![x, y, z] = (1 + 2 * a) * u1 ^ 2 + (1 - a) * (u2 ^ 2 + u3 ^ 2) ∧ (PD (Aa a) ↔ 1 + 2 * a > 0 ∧ 1 - a > 0) ∧
    (1 + 2 * a > 0 ∧ 1 - a > 0 ↔ -1 / 2 < a ∧ a < 1) := by
  have h : 1 + 2 * a > 0 ∧ 1 - a > 0 ↔ -1 / 2 < a ∧ a < 1 :=
    ⟨fun ⟨p, q⟩ => ⟨by linarith, by linarith⟩, fun ⟨p, q⟩ => ⟨by linarith, by linarith⟩⟩
  exact ⟨by rw [h1, h2, h3]; exact (qa a x y z).2, by rw [h, qa_pd], h⟩

example := n3_6 1 0 0 0 0 0 0 (by norm_num) (by norm_num) (by norm_num)

/-- Pomožno: ničle forme pri a = −1/2.
pomozno -/
theorem qa_nic (x y z : ℝ) : forma (Aa (-1 / 2)) ![x, y, z] = 0 ↔ ∃ t : ℝ, ![x, y, z] = t • ![1, 1, 1] := by
  rw [(qa _ _ _ _).1]
  constructor
  · intro h
    have d2 : (x - y) ^ 2 = 0 := by linarith [sq_nonneg (x - y), sq_nonneg (x - z), sq_nonneg (y - z)]
    have d3 : (x - z) ^ 2 = 0 := by linarith [sq_nonneg (x - y), sq_nonneg (x - z), sq_nonneg (y - z)]
    have d4 := pow_eq_zero_iff two_ne_zero |>.1 d2
    have d5 := pow_eq_zero_iff two_ne_zero |>.1 d3
    exact ⟨x, by rw [sm3, en3]; exact ⟨by ring, by linarith, by linarith⟩⟩
  · rintro ⟨t, ht⟩
    rw [sm3, en3] at ht
    obtain ⟨rfl, rfl, rfl⟩ := ht; ring

/-- Naloga 3, korak 7.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#n3-7
besedilo: »(c) Pri $a = -\tfrac12$ je $\lambda_1 = 0$ in $\lambda_2 = \lambda_3 = \tfrac32$, zato $q_a = \tfrac32(u_2^2 + u_3^2)$. To je nič natanko pri $u_2 = u_3 = 0$, torej za vektorje v smeri prve glavne osi.« -/
theorem n3_7 (x y z u2 u3 : ℝ) (h2 : u2 = (x - y) / √2) (h3 : u3 = (x + y - 2 * z) / √6) :
    1 + 2 * (-1 / 2 : ℝ) = 0 ∧ 1 - (-1 / 2 : ℝ) = 3 / 2 ∧ forma (Aa (-1 / 2)) ![x, y, z] = 3 / 2 * (u2 ^ 2 + u3 ^ 2) ∧
    (3 / 2 * (u2 ^ 2 + u3 ^ 2) = 0 ↔ u2 = 0 ∧ u3 = 0) ∧
    (forma (Aa (-1 / 2)) ![x, y, z] = 0 ↔ ∃ t : ℝ, ![x, y, z] = t • ![1, 1, 1]) := by
  refine ⟨by norm_num, by norm_num, ?_, ⟨fun h => ?_, ?_⟩, qa_nic x y z⟩
  · rw [(qa _ _ _ _).2, ← h2, ← h3]; ring
  · exact ⟨pow_eq_zero_iff two_ne_zero |>.1 (by linarith [sq_nonneg u2, sq_nonneg u3]),
      pow_eq_zero_iff two_ne_zero |>.1 (by linarith [sq_nonneg u2, sq_nonneg u3])⟩
  · rintro ⟨h, h'⟩; rw [h, h']; norm_num

example := n3_7 0 0 0 0 0 (by norm_num) (by norm_num)

/-- Naloga 3, odgovor.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#n3-8
besedilo: »Odgovor: lastne vrednosti so $1 + 2a$ (lastni vektor $(1, 1, 1)$) in dvojna $1 - a$ (lastna vektorja $(1, -1, 0)$ in $(1, 1, -2)$); forma je pozitivno definitna za $-\tfrac12 < a < 1$; pri $a = -\tfrac12$ je $q_a = 0$ natanko za vektorje $t(1, 1, 1)$, $t \in \mathbb{R}$.« -/
theorem n3_8 (a : ℝ) : (∀ l : ℝ, LV (Aa a) l ↔ l = 1 + 2 * a ∨ l = 1 - a) ∧ Aa a *ᵥ ![1, 1, 1] = (1 + 2 * a) • ![1, 1, 1] ∧
    Aa a *ᵥ ![1, -1, 0] = (1 - a) • ![1, -1, 0] ∧ Aa a *ᵥ ![1, 1, -2] = (1 - a) • ![1, 1, -2] ∧
    (PD (Aa a) ↔ -1 / 2 < a ∧ a < 1) ∧
    ∀ x y z : ℝ, forma (Aa (-1 / 2)) ![x, y, z] = 0 ↔ ∃ t : ℝ, ![x, y, z] = t • ![1, 1, 1] := by
  refine ⟨fun l => ?_, (n3_2 a).2.1, (n3_3 a).1.trans (n3_3 a).2.1, (n3_4 a).1.trans (n3_4 a).2.1, qa_pd a, qa_nic⟩
  rw [lv_det, (n3_4 a).2.2.1, mul_eq_zero, pow_eq_zero_iff two_ne_zero, sub_eq_zero, sub_eq_zero, eq_comm, @eq_comm _ (1 - a)]

/-! ## Bolj natančno -/

/-- Spektralni izrek, realni.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#bolj-izrek
besedilo: »Naj bo $V$ končnorazsežen realen prostor s skalarnim produktom in $A\colon V \to V$ sebiadjungirana. Potem ima $V$ ortonormirano bazo iz lastnih vektorjev $A$.« -/
theorem bolj_izrek {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V] (A : V →ₗ[ℝ] V)
    (h : A.IsSymmetric) :
    ∃ e : OrthonormalBasis (Fin (Module.finrank ℝ V)) ℝ V, ∀ i, Module.End.HasEigenvector A (h.eigenvalues rfl i) (e i) :=
  ⟨h.eigenvectorBasis rfl, fun i => h.hasEigenvector_eigenvectorBasis rfl i⟩

example := bolj_izrek (LinearMap.id : ℝ →ₗ[ℝ] ℝ) (by intro x y; simp)

/-- Realnost lastne vrednosti in obstoj realnega lastnega vektorja.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#bolj-realnost
besedilo: »Ker je $A$ realna simetrična, je $\lambda\, \overline{z}^{\,T}z = \overline{z}^{\,T}Az = \overline{(Az)}^{\,T}z = \overline{\lambda}\,\overline{z}^{\,T}z$, in ker je $\overline{z}^{\,T}z = \|z\|^2 > 0$, je $\lambda = \overline\lambda \in \mathbb{R}$. Realna matrika $A - \lambda I$ je singularna, zato obstaja realen lastni vektor; normiraj ga v $q_1$.« -/
theorem bolj_realnost {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : Aᵀ = A) (l : ℂ) (z : Fin n → ℂ) (hz : z ≠ 0)
    (h1 : A.map Complex.ofReal *ᵥ z = l • z) :
    l * (star z ⬝ᵥ z) = star z ⬝ᵥ (A.map Complex.ofReal *ᵥ z) ∧
    star z ⬝ᵥ (A.map Complex.ofReal *ᵥ z) = star (A.map Complex.ofReal *ᵥ z) ⬝ᵥ z ∧
    star (A.map Complex.ofReal *ᵥ z) ⬝ᵥ z = star l * (star z ⬝ᵥ z) ∧ star z ⬝ᵥ z = ((∑ i, ‖z i‖ ^ 2 : ℝ) : ℂ) ∧ 0 < ∑ i, ‖z i‖ ^ 2 ∧
    l = star l ∧ (A - l.re • (1 : Matrix (Fin n) (Fin n) ℝ)).det = 0 ∧ ∃ q : Fin n → ℝ, dol q = 1 ∧ A *ᵥ q = l.re • q := by
  obtain ⟨-, k1, k2, k3, k4, k5, k6, k7⟩ := kompl A h l z hz h1
  have hl : l = (l.re : ℂ) := Complex.ext rfl (by simpa using k7)
  have hr : LV A l.re := by
    have e1 : A *ᵥ (fun i => (z i).re) = l.re • fun i => (z i).re := by
      ext i
      have := congrArg Complex.re (congrFun h1 i)
      simpa [Matrix.mulVec, dotProduct, k7] using this
    have e2 : A *ᵥ (fun i => (z i).im) = l.re • fun i => (z i).im := by
      ext i
      have := congrArg Complex.im (congrFun h1 i)
      simpa [Matrix.mulVec, dotProduct, k7] using this
    by_cases h0 : (fun i => (z i).re) = 0
    · refine ⟨_, fun h2 => hz ?_, e2⟩
      ext i; exact Complex.ext (congrFun h0 i) (congrFun h2 i)
    · exact ⟨_, h0, e1⟩
  refine ⟨k2.symm, k1, k3, k4, k5, k6.symm, (lv_det A _).1 hr, ?_⟩
  obtain ⟨v, hv, h2⟩ := hr
  have hp := dpos hv
  refine ⟨(1 / dol v) • v, ?_, by rw [Matrix.mulVec_smul, h2, smul_comm]⟩
  rw [dol, smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul, dol, ← mul_assoc, div_mul_div_comm, Real.mul_self_sqrt hp.le,
    one_mul, one_div, inv_mul_cancel₀ hp.ne', Real.sqrt_one]

example := bolj_realnost (0 : Matrix (Fin 1) (Fin 1) ℝ) (by simp) 0 1 one_ne_zero (by ext i; simp [Matrix.mulVec, dotProduct])

/-- Invariantnost ortogonalnega komplementa.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#bolj-komplement
besedilo: »Naj bo $W = q_1^\perp$. Za $w \in W$ je $\langle Aw, q_1\rangle = \langle w, Aq_1\rangle = \lambda\langle w, q_1\rangle = 0$, torej $Aw \in W$.« -/
theorem bolj_komplement {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (A : V →ₗ[ℝ] V)
    (h : ∀ x y, inner ℝ (A x) y = inner ℝ x (A y)) (l : ℝ) (q w : V) (hq : A q = l • q) (hw : w ∈ (Submodule.span ℝ {q})ᗮ) :
    inner ℝ (A w) q = inner ℝ w (A q) ∧ inner ℝ w (A q) = l * inner ℝ w q ∧ l * inner ℝ w q = 0 ∧ A w ∈ (Submodule.span ℝ {q})ᗮ := by
  have e0 : inner ℝ w q = 0 := Submodule.mem_orthogonal_singleton_iff_inner_left.1 hw
  have e1 : inner ℝ w (A q) = l * inner ℝ w q := by rw [hq, real_inner_smul_right]
  exact ⟨h w q, e1, by rw [e0, mul_zero], Submodule.mem_orthogonal_singleton_iff_inner_left.2 (by rw [h, e1, e0, mul_zero])⟩

example := bolj_komplement (LinearMap.id : ℝ →ₗ[ℝ] ℝ) (by simp) 1 1 0 (by simp) (Submodule.zero_mem _)

/-- Slika enotskega kroga pri D je elipsa s polosema 3 in 1 v smereh osi, pri A pa elipsa z istima polosema v smereh (1, 1)/√2 in (1, −1)/√2.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#slika-kroga
besedilo: »Elipsa zdaj leži poševno, daljša os v smeri $(1,1)$.« -/
theorem slika_kroga : (fun v : Fin 2 → ℝ => !![2, 1; 1, 2] *ᵥ v) '' {v | v 0 ^ 2 + v 1 ^ 2 = 1} =
      {w | ((w 0 + w 1) / √2 / 3) ^ 2 + ((w 0 - w 1) / √2) ^ 2 = 1} ∧
    (fun v : Fin 2 → ℝ => (diagonal ![3, 1] : Matrix (Fin 2) (Fin 2) ℝ) *ᵥ v) '' {v | v 0 ^ 2 + v 1 ^ 2 = 1} = {w | (w 0 / 3) ^ 2 + w 1 ^ 2 = 1} := by
  constructor
  swap
  · ext w
    simp only [Set.mem_image, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨v, hv, rfl⟩
      simp [Matrix.mulVec_diagonal]; exact hv
    · intro h
      refine ⟨![w 0 / 3, w 1], by simpa using h, ?_⟩
      ext i; fin_cases i <;> simp [Matrix.mulVec_diagonal]; ring
  have s : (√2 : ℝ) ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have e : ∀ a b : ℝ, (a / √2 / 3) ^ 2 + (b / √2) ^ 2 = a ^ 2 / 18 + b ^ 2 / 2 := fun a b => by
    rw [div_pow, div_pow, div_pow, s]; ring
  ext w
  simp only [Set.mem_image, Set.mem_ofPred_eq, e]
  constructor
  · rintro ⟨v, hv, rfl⟩
    simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]; linear_combination hv
  · intro h
    refine ⟨![(2 * w 0 - w 1) / 3, (2 * w 1 - w 0) / 3], by simp; linear_combination h, ?_⟩
    ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> ring

/-- Raztezanje z D: krog postane ležeča elipsa.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#slika-raztezanje
besedilo: »Krog postane ležeča elipsa s polosema $3$ in $1$.« -/
theorem slika_raztezanje : (fun v : Fin 2 → ℝ => (diagonal ![3, 1] : Matrix (Fin 2) (Fin 2) ℝ) *ᵥ v) '' {v | v 0 ^ 2 + v 1 ^ 2 = 1} =
    {w | (w 0 / 3) ^ 2 + w 1 ^ 2 = 1} := slika_kroga.2

/-! ## Preveri se -/

/-- Sled 5 je vsota lastnih vrednosti matrike (4, 0,1; 0,1, 1).
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#kviz-2a
besedilo: »$5$ je sled, torej vsota obeh lastnih vrednosti« -/
theorem kviz_2a (p q : ℝ) (h : ∀ l : ℝ, (!![4, 0.1; 0.1, 1] - l • (1 : Matrix (Fin 2) (Fin 2) ℝ)).det = (p - l) * (q - l)) :
    (!![4, 0.1; 0.1, 1] : Matrix (Fin 2) (Fin 2) ℝ).trace = 5 ∧ p + q = 5 := by
  have := (sled_in_det 4 0.1 1 p q h).1
  rw [Matrix.trace_fin_two_of] at *
  exact ⟨by norm_num, by linarith⟩

example := kviz_2a ((5 + √9.04) / 2) ((5 - √9.04) / 2) (by
  intro l; rw [dt2]
  have h : √(9.04 : ℝ) ^ 2 = 9.04 := Real.sq_sqrt (by norm_num)
  linear_combination (1 / 4 : ℝ) * h)

/-- Lastni vrednosti skoraj diagonalne matrike.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#kviz-2
besedilo: »Matrika je skoraj diagonalna, zato sta lastni vrednosti blizu $4$ in $1$. Natančno: $\lambda \approx 4{,}0033$.« -/
theorem kviz_2 : ∃ p q : ℝ, (∀ l : ℝ, LV !![4, 0.1; 0.1, 1] l ↔ l = p ∨ l = q) ∧ |p - 4| < 0.004 ∧ |q - 1| < 0.004 ∧
    |p - 4.0033| < 0.00005 := by
  have h : √(9.04 : ℝ) ^ 2 = 9.04 := Real.sq_sqrt (by norm_num)
  have h1 : (3.00665 : ℝ) < √9.04 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √(9.04 : ℝ) < 3.00667 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨(5 + √9.04) / 2, (5 - √9.04) / 2, fun l => lv2 _ _ _ _ _ _ (by ring) (by linear_combination (-1 / 4 : ℝ) * h) l, ?_, ?_, ?_⟩ <;>
    rw [abs_lt] <;> constructor <;> linarith

/-- Lastna vektorja nesimetrične matrike nista pravokotna.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#kviz-3a
besedilo: »Ne drži: $\begin{pmatrix}1&1\\0&2\end{pmatrix}$ ima lastna vektorja $(1,0)$ in $(1,1)$, ki nista pravokotna.« -/
theorem kviz_3a : !![1, 1; 0, 2] *ᵥ ![(1 : ℝ), 0] = (1 : ℝ) • ![1, 0] ∧ !![1, 1; 0, 2] *ᵥ ![(1 : ℝ), 1] = (2 : ℝ) • ![1, 1] ∧
    ![(1 : ℝ), 0] ⬝ᵥ ![1, 1] ≠ 0 := ⟨napaka_diagonalizabilna.1, napaka_diagonalizabilna.2.1, napaka_diagonalizabilna.2.2.2.1⟩

/-- Determinanta simetrične matrike ni nujno 1.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#kviz-3b
besedilo: »To ni res (npr. $\det\begin{pmatrix}2&1\\1&2\end{pmatrix} = 3$); determinanta $\pm1$ je lastnost ortogonalnih matrik.« -/
theorem kviz_3b : (!![2, 1; 1, 2] : Matrix (Fin 2) (Fin 2) ℝ).det = 3 ∧
    ∀ (n : ℕ) (Q : Matrix (Fin n) (Fin n) ℝ), Qᵀ * Q = 1 → Q.det = 1 ∨ Q.det = -1 :=
  ⟨by rw [Matrix.det_fin_two_of]; norm_num, fun _ _ h => (det_ort h).2⟩

example := kviz_3b.2 2 1 (by simp)

/-- Prestavitev simetrične matrike na drugo stran.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#kviz-3
besedilo: »Ključ je, da simetrično matriko lahko prestaviš na drugo stran skalarnega produkta. Od tod $(\lambda - \mu)\langle x, y\rangle = 0$.« -/
theorem kviz_3 {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : Aᵀ = A) : (∀ x y : Fin n → ℝ, (A *ᵥ x) ⬝ᵥ y = x ⬝ᵥ (A *ᵥ y)) ∧
    ∀ (l m : ℝ) (x y : Fin n → ℝ), A *ᵥ x = l • x → A *ᵥ y = m • y → (l - m) * (x ⬝ᵥ y) = 0 :=
  ⟨(seb_iff A).2 h, fun l m x y hx hy => (prav A h l m x y hx hy).2.2.2.1⟩

example := (kviz_3 _ prica12.1).2 1 2 _ _ prica12.2.1 prica12.2.2

/-- Diagonalna matrika ima lastna vektorja (1, 0) in (0, 1).
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#kviz-4a
besedilo: »Ta matrika ima lastna vektorja $(1,0)$ in $(0,1)$.« -/
theorem kviz_4a : !![2, 0; 0, 0] *ᵥ ![(1 : ℝ), 0] = (2 : ℝ) • ![1, 0] ∧ !![2, 0; 0, 0] *ᵥ ![(0 : ℝ), 1] = (0 : ℝ) • ![0, 1] := by
  rw [mv2, mv2, sm2, sm2, en2, en2]; norm_num

/-- Projekcija na smer (1, 1).
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#kviz-4b
besedilo: »Vektor $(1,1)$ ima dolžino $\sqrt2$, zato je projekcija $\tfrac12\begin{pmatrix}1&1\\1&1\end{pmatrix}$.« -/
theorem kviz_4b : dol ![1, 1] = √2 ∧ vecMulVec ![1 / √2, 1 / √2] ![1 / √2, 1 / √2] = (1 / 2 : ℝ) • !![1, 1; 1, 1] := by
  refine ⟨povecava.2.1, ?_⟩
  have h : 1 / √(2 : ℝ) * (1 / √2) = 1 / 2 := by rw [← sq, kor 2 (by norm_num)]
  ext i j; fin_cases i <;> fin_cases j <;> simp [vecMulVec_apply] at h ⊢ <;> linarith

/-- Zamenjani lastni smeri.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#kviz-4c
besedilo: »Ta matrika vektor $(1,1)$ pošlje v $0$« -/
theorem kviz_4c : !![1, -1; -1, 1] *ᵥ ![(1 : ℝ), 1] = 0 := by
  rw [mv2]; ext i; fin_cases i <;> norm_num

/-- Matrika z lastnima vrednostma 2 in 0.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#kviz-4
besedilo: »$A = 2 \cdot \tfrac12\begin{pmatrix}1&1\\1&1\end{pmatrix} + 0 \cdot \tfrac12\begin{pmatrix}1&-1\\-1&1\end{pmatrix} = \begin{pmatrix}1&1\\1&1\end{pmatrix}$. Preizkus: $A(1,1) = (2,2)$.« -/
theorem kviz_4 : (2 * (1 / 2) : ℝ) • !![(1 : ℝ), 1; 1, 1] + (0 * (1 / 2) : ℝ) • !![1, -1; -1, 1] = !![1, 1; 1, 1] ∧
    !![1, 1; 1, 1] *ᵥ ![(1 : ℝ), 1] = ![2, 2] := by
  constructor
  · ext i j; fin_cases i <;> fin_cases j <;> norm_num
  · rw [mv2, en2]; norm_num

/-- Pri a = 3 forma x² + 2axy + 4y² ni pozitivno definitna.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#kviz-5a
besedilo: »Predznak mešanega koeficienta ne odloča: že pri $a = 3$ je $q(1,-1) = 1 - 6 + 4 = -1$.« -/
theorem kviz_5a : forma !![1, 3; 3, 4] ![1, -1] = 1 - 6 + 4 ∧ (1 : ℝ) - 6 + 4 = -1 ∧ ¬ PD !![1, 3; 3, 4] := by
  refine ⟨by rw [f2]; norm_num, by norm_num, by rw [pd2]; norm_num⟩

/-- Cel koeficient 2a na izvendiagonalnem mestu.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#kviz-5b
besedilo: »Na izvendiagonalno mesto si dal cel koeficient $2a$ namesto polovice $a$, zato si dobil $\det = 4 - 4a^2$.« -/
theorem kviz_5b (a : ℝ) : (!![1, 2 * a; 2 * a, 4]).det = 4 - 4 * a ^ 2 := by rw [Matrix.det_fin_two_of]; ring

/-- Pozitivna definitnost natanko za |a| < 2.
trditev: UNI-ULFMF-ALGEBRA2/sebiadjungirane-in-ortogonalne-preslikave#kviz-5
besedilo: »Matrika je $\begin{pmatrix}1&a\\a&4\end{pmatrix}$, sled $5 > 0$, $\det = 4 - a^2$. Obe lastni vrednosti sta pozitivni natanko pri $4 - a^2 > 0$, torej $|a| < 2$.« -/
theorem kviz_5 (a : ℝ) : (!![1, a; a, 4]).trace = 5 ∧ (!![1, a; a, 4]).det = 4 - a ^ 2 ∧
    (VsePoz !![1, a; a, 4] ↔ 4 - a ^ 2 > 0) ∧ (4 - a ^ 2 > 0 ↔ |a| < 2) := by
  refine ⟨by rw [Matrix.trace_fin_two_of]; norm_num, by rw [Matrix.det_fin_two_of]; ring, ?_, ?_⟩
  · rw [VsePoz, ← pd_lv _ (tr2 _ _ _ _), pd2]; norm_num
  · rw [← abs_of_pos (two_pos : (0 : ℝ) < 2), ← sq_lt_sq]
    constructor <;> intro h <;> linarith

end Evklid.Lekcije.UNI_ULFMF_ALGEBRA2.SebiadjungiraneInOrtogonalnePreslikave
