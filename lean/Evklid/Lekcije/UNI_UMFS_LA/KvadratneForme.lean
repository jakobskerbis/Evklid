/-
vir: content/lessons/UNI-UMFS-LA/kvadratne-forme.md
sha256: c955bc9830ea794dd90adadda367f99e4a9a82dc922cbb1b41575649dd84cac4
Model: matrika je `Matrix (Fin n) (Fin n) ℝ`, `forma A x` = xᵀAx, `LV A l`: l je lastna vrednost, `PD A` in `ND A`: forma je pozitivno oziroma
negativno definitna, `Nedef A`: zavzame pozitivne in negativne vrednosti, ortogonalnost je QᵀQ = 1, D je `diagonal d`, stolpec i matrike Q je `Q.col i`, dolžina `dol`. Konjugirani vektor je `star z`,
realna matrika na kompleksnih vektorjih `A.map Complex.ofReal`. Enote (m²/s²) so izpuščene; varianca vetra v smeri e je vrednost forme.
Ni v Leanu: zgodovinski uvod, risbe krivulj in ploskev (elipsa, hiperbola in elipsoid so enačbe), Sylvestrov kriterij za splošen n (dokazan je za
n = 2, za matriki 3 × 3 iz primera 3 in naloge 1 pa definitnost neposredno), približek kota 26,6°, opis smeri vetra, definicije pojmov definitnosti
kot take, razdelki o pokrajini in uporabi v stroki, našteto znanje za izpit.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_UMFS_LA.KvadratneForme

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

/-- Forma matrike A je negativno definitna. -/
def ND {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : Prop := ∀ x : Fin n → ℝ, x ≠ 0 → forma A x < 0
/-- Forma zavzame pozitivne in negativne vrednosti. -/
def Nedef {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : Prop := (∃ x, 0 < forma A x) ∧ ∃ x, forma A x < 0

/-- Pomožno: negativna definitnost za n = 2.
pomozno -/
theorem nd2 (a b c : ℝ) : ND !![a, b; b, c] ↔ a < 0 ∧ 0 < a * c - b ^ 2 := by
  have h := syl2 (-a) (-b) (-c)
  have e : ND !![a, b; b, c] ↔ PD !![-a, -b; -b, -c] := by
    constructor <;> intro hh x hx <;> have := hh x hx <;> rw [vek2 x, f2] at * <;> linarith
  rw [e, h, neg_pos, neg_mul_neg, neg_sq]
/-- Pomožno: lastni vrednosti matrike 2 × 2.
pomozno -/
theorem lv2 (a b c d p q : ℝ) (h1 : p + q = a + d) (h2 : p * q = a * d - b * c) (l : ℝ) :
    LV !![a, b; c, d] l ↔ l = p ∨ l = q := by
  rw [lv_det, dt2, show (a - l) * (d - l) - b * c = (l - p) * (l - q) by linear_combination l * h1 - h2, mul_eq_zero,
    sub_eq_zero, sub_eq_zero]
/-- Pomožno: elipsoid v n razsežnostih.
pomozno -/
theorem elipsoid {n : ℕ} (l u : Fin n → ℝ) (c : ℝ) (hc : 0 < c) (hl : ∀ i, 0 < l i) :
    ∑ i, l i * u i ^ 2 = c ↔ ∑ i, (u i / √(c / l i)) ^ 2 = 1 := by
  have h : ∑ i, (u i / √(c / l i)) ^ 2 = (∑ i, l i * u i ^ 2) / c := by
    rw [Finset.sum_div]
    exact Finset.sum_congr rfl fun i _ => by
      have := hl i
      rw [div_pow, Real.sq_sqrt (by positivity)]; field_simp
  rw [h, div_eq_one_iff_eq hc.ne']
/-- Pomožno: ekstremi na enotski sferi.
pomozno -/
theorem ekstrem {n : ℕ} {Q A : Matrix (Fin n) (Fin n) ℝ} {d : Fin n → ℝ} (hQ : Qᵀ * Q = 1) (hA : A = Q * diagonal d * Qᵀ)
    (m M : Fin n) (hm : ∀ i, d m ≤ d i) (hM : ∀ i, d i ≤ d M) (e : Fin n → ℝ) (he : e ⬝ᵥ e = 1) :
    ∑ i, (Qᵀ *ᵥ e) i ^ 2 = 1 ∧ d m ≤ forma A e ∧ forma A e ≤ d M := by
  have h1 : ∑ i, (Qᵀ *ᵥ e) i ^ 2 = 1 := by
    rw [← he, ← ohr' hQ e, dotProduct]; exact Finset.sum_congr rfl fun i _ => by rw [sq]
  refine ⟨h1, ?_, ?_⟩ <;> rw [glavne hA]
  · calc d m = ∑ i, d m * (Qᵀ *ᵥ e) i ^ 2 := by rw [← Finset.mul_sum, h1, mul_one]
      _ ≤ _ := Finset.sum_le_sum fun i _ => mul_le_mul_of_nonneg_right (hm i) (sq_nonneg _)
  · calc _ ≤ ∑ i, d M * (Qᵀ *ᵥ e) i ^ 2 := Finset.sum_le_sum fun i _ => mul_le_mul_of_nonneg_right (hM i) (sq_nonneg _)
      _ = d M := by rw [← Finset.mul_sum, h1, mul_one]
/-- Pomožno: vrednost forme na stolpcu.
pomozno -/
theorem na_stolpcu {n : ℕ} {Q A : Matrix (Fin n) (Fin n) ℝ} {d : Fin n → ℝ} (hQ : Qᵀ * Q = 1) (hA : A = Q * diagonal d * Qᵀ) (i : Fin n) :
    Q.col i ⬝ᵥ Q.col i = 1 ∧ forma A (Q.col i) = d i := by
  have h : Q.col i ⬝ᵥ Q.col i = 1 := by rw [st_enota hQ, ite_eq_left rfl]
  exact ⟨h, by rw [forma, stolpci hQ hA, dotProduct_smul, h, smul_eq_mul, mul_one]⟩
/-- Pomožno: glavne osi forme 5x² + 4xy + 2y².
pomozno -/
theorem osi5 (x y : ℝ) : forma !![5, 2; 2, 2] ![x, y] = 6 * ((2 * x + y) / √5) ^ 2 + ((x - 2 * y) / √5) ^ 2 := by
  rw [f2, div_pow, div_pow, Real.sq_sqrt (by norm_num)]; ring
/-- Pomožno: lastni vrednosti matrike (5, 2; 2, 2).
pomozno -/
theorem lv5 (l : ℝ) : LV !![5, 2; 2, 2] l ↔ l = 6 ∨ l = 1 := lv2 5 2 2 2 6 1 (by norm_num) (by norm_num) l

/-! ## Razlaga -/

/-- Forma kot dvojna vsota.
trditev: UNI-UMFS-LA/kvadratne-forme#vsota
besedilo: »$q(x) = x^T A x = \sum_{i,j} a_{ij} x_i x_j$« -/
theorem vsota {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (x : Fin n → ℝ) : forma A x = ∑ i, ∑ j, A i j * x i * x j := by
  simp only [forma, dotProduct, Matrix.mulVec, Finset.mul_sum]
  exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring

/-- Koeficient mešanega člena razpolovimo; za 5x² + 4xy + 2y² je b = 2.
trditev: UNI-UMFS-LA/kvadratne-forme#razpolovitev
besedilo: »Iz izraza dobimo matriko tako, da na diagonalo napišemo koeficiente pri kvadratih, koeficient mešanega člena pa **razpolovimo** med obe simetrični mesti« -/
theorem razpolovitev (a m c p b d : ℝ) :
    (∀ x y : ℝ, a * x ^ 2 + m * x * y + c * y ^ 2 = forma !![p, b; b, d] ![x, y]) ↔ p = a ∧ b = m / 2 ∧ d = c := by
  constructor
  · intro h
    have h1 := h 1 0
    have h2 := h 0 1
    have h3 := h 1 1
    rw [f2] at h1 h2 h3
    refine ⟨by linarith, by linarith, by linarith⟩
  · rintro ⟨rfl, rfl, rfl⟩ x y; rw [f2]; ring

/-- Matrika forme 5x² + 4xy + 2y².
trditev: UNI-UMFS-LA/kvadratne-forme#matrika-5
besedilo: »$$A = \begin{bmatrix} 5 & 2 \\ 2 & 2 \end{bmatrix}.$$« -/
theorem matrika_5 (x y : ℝ) : 5 * x ^ 2 + 4 * x * y + 2 * y ^ 2 = forma !![5, 2; 2, 2] ![x, y] := by rw [f2]; ring

/-- Zakaj razpolovimo; simetrična matrika forme je enolična.
trditev: UNI-UMFS-LA/kvadratne-forme#zakaj
besedilo: »Produkt $x^T A x$ vsebuje $a_{12}xy + a_{21}yx = 2a_{12}xy$, zato mora biti $2a_{12} = 4$. Simetrično matriko izberemo zato, ker je enolična« -/
theorem zakaj (a11 a12 a21 a22 x y : ℝ) (h : a21 = a12) :
    forma !![a11, a12; a21, a22] ![x, y] = a11 * x ^ 2 + (a12 * x * y + a21 * y * x) + a22 * y ^ 2 ∧
    a12 * x * y + a21 * y * x = 2 * a12 * x * y ∧ (2 * a12 = 4 ↔ a12 = 2) ∧
    ∀ (n : ℕ) (A B : Matrix (Fin n) (Fin n) ℝ), Aᵀ = A → Bᵀ = B → (∀ z, forma A z = forma B z) → A = B := by
  refine ⟨by rw [f2]; ring, by rw [h]; ring, ⟨fun h => by linarith, fun h => by linarith⟩, fun n A B hA hB hz => eno fun u v => ?_⟩
  have pol : ∀ C : Matrix (Fin n) (Fin n) ℝ, Cᵀ = C → forma C (u + v) = forma C u + forma C v + 2 * (u ⬝ᵥ (C *ᵥ v)) := fun C hC => by
    have : v ⬝ᵥ (C *ᵥ u) = u ⬝ᵥ (C *ᵥ v) := by rw [dotProduct_comm, prest, hC]
    simp only [forma, Matrix.mulVec_add, dotProduct_add, add_dotProduct]
    rw [this]; ring
  have h1 := pol A hA
  have h2 := pol B hB
  rw [hz, hz, hz] at h1
  linarith

example := (zakaj 5 2 2 2 1 1 rfl).2.2.2 2 1 1 (by simp) (by simp) (fun _ => rfl)

/-- Spektralni izrek, točka 3.
trditev: UNI-UMFS-LA/kvadratne-forme#spektralni-3
besedilo: »obstaja ortonormirana baza iz lastnih vektorjev, torej ortogonalna matrika $Q$ ($Q^T Q = I$), da je $Q^T A Q = D$ diagonalna z lastnimi vrednostmi na diagonali.« -/
theorem spektralni_3 {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : Aᵀ = A) :
    ∃ (Q : Matrix (Fin n) (Fin n) ℝ) (d : Fin n → ℝ), Qᵀ * Q = 1 ∧ (∀ i, A *ᵥ Q.col i = d i • Q.col i) ∧ Qᵀ * A * Q = diagonal d ∧
      ∀ i, LV A (d i) := by
  obtain ⟨Q, d, hQ, hA⟩ := spekter A h
  exact ⟨Q, d, hQ, stolpci hQ hA, (diag hQ).1 hA, lv_diag hQ hA⟩

example := spektralni_3 (1 : Matrix (Fin 2) (Fin 2) ℝ) (by simp)

/-- Spektralni izrek, točka 2 z dokazom.
trditev: UNI-UMFS-LA/kvadratne-forme#spektralni-2
besedilo: »Naj bo $Av = \lambda v$ in $Aw = \mu w$, $\lambda \ne \mu$. Potem je $\lambda\, v^T w = (Av)^T w = v^T A^T w = v^T A w = \mu\, v^T w$. Torej $(\lambda - \mu) v^T w = 0$ in zato $v^T w = 0$.« -/
theorem spektralni_2 {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : Aᵀ = A) (l m : ℝ) (v w : Fin n → ℝ) (hv : A *ᵥ v = l • v)
    (hw : A *ᵥ w = m • w) (hlm : l ≠ m) : l * (v ⬝ᵥ w) = (A *ᵥ v) ⬝ᵥ w ∧ (A *ᵥ v) ⬝ᵥ w = v ⬝ᵥ (Aᵀ *ᵥ w) ∧
    v ⬝ᵥ (Aᵀ *ᵥ w) = v ⬝ᵥ (A *ᵥ w) ∧ v ⬝ᵥ (A *ᵥ w) = m * (v ⬝ᵥ w) ∧ (l - m) * (v ⬝ᵥ w) = 0 ∧ v ⬝ᵥ w = 0 :=
  have p := prav A h l m v w hv hw
  ⟨p.1, prest A v w, by rw [h], p.2.2.1, p.2.2.2.1, p.2.2.2.2 hlm⟩

/-- pomozno -/
theorem spz : (!![5, 2; 2, 2] : Matrix (Fin 2) (Fin 2) ℝ)ᵀ = !![5, 2; 2, 2] ∧
    (!![5, 2; 2, 2] : Matrix (Fin 2) (Fin 2) ℝ) *ᵥ ![2, 1] = (6 : ℝ) • ![2, 1] ∧
    (!![5, 2; 2, 2] : Matrix (Fin 2) (Fin 2) ℝ) *ᵥ ![1, -2] = (1 : ℝ) • ![1, -2] := by
  refine ⟨by ext i j; fin_cases i <;> fin_cases j <;> rfl, ?_, ?_⟩ <;> rw [mv2, sm2, en2] <;> norm_num

example := spektralni_2 _ spz.1 6 1 _ _ spz.2.1 spz.2.2 (by norm_num)

/-- Spektralni izrek, točka 1 z dokazom.
trditev: UNI-UMFS-LA/kvadratne-forme#spektralni-1
besedilo: »Naj bo $Av = \lambda v$ z morda kompleksnim $\lambda$ in $v \ne 0$; $\bar v$ je konjugirani vektor. Ker je $A$ realna in simetrična, je $\bar v^T A v$ realno število (enako svojemu konjugiranemu). Hkrati je $\bar v^T A v = \lambda\, \bar v^T v$, kjer je $\bar v^T v = \sum |v_i|^2 > 0$ realno. Zato je tudi $\lambda$ realna.« -/
theorem spektralni_1 {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : Aᵀ = A) (l : ℂ) (v : Fin n → ℂ) (hv : v ≠ 0)
    (h1 : A.map Complex.ofReal *ᵥ v = l • v) :
    star (star v ⬝ᵥ (A.map Complex.ofReal *ᵥ v)) = star v ⬝ᵥ (A.map Complex.ofReal *ᵥ v) ∧
    star v ⬝ᵥ (A.map Complex.ofReal *ᵥ v) = l * (star v ⬝ᵥ v) ∧ star v ⬝ᵥ v = ((∑ i, ‖v i‖ ^ 2 : ℝ) : ℂ) ∧ 0 < ∑ i, ‖v i‖ ^ 2 ∧
    l.im = 0 :=
  have k := kompl A h l v hv h1
  ⟨k.1, k.2.2.1, k.2.2.2.2.1, k.2.2.2.2.2.1, k.2.2.2.2.2.2.2⟩

example := spektralni_1 (0 : Matrix (Fin 1) (Fin 1) ℝ) (by simp) 0 1 one_ne_zero (by ext i; simp [Matrix.mulVec, dotProduct])

/-- Zasuk za 90° nima realnih lastnih vrednosti in ni simetričen.
trditev: UNI-UMFS-LA/kvadratne-forme#zasuk
besedilo: »karakteristični polinom $\lambda^2 + 1$ nima realnih ničel. Matrika ni simetrična.« -/
theorem zasuk (l : ℝ) : (!![0, -1; 1, 0] - l • (1 : Matrix (Fin 2) (Fin 2) ℝ)).det = l ^ 2 + 1 ∧ l ^ 2 + 1 ≠ 0 ∧ ¬ LV !![0, -1; 1, 0] l ∧
    (!![0, -1; 1, 0] : Matrix (Fin 2) (Fin 2) ℝ)ᵀ ≠ !![0, -1; 1, 0] := by
  have h : (!![0, -1; 1, 0] - l • (1 : Matrix (Fin 2) (Fin 2) ℝ)).det = l ^ 2 + 1 := by rw [dt2]; ring
  have h2 : l ^ 2 + 1 ≠ 0 := by positivity
  refine ⟨h, h2, by rw [lv_det, h]; exact h2, fun hh => ?_⟩
  have := congrFun (congrFun hh 0) 1
  norm_num at this

/-- Izrek o glavnih oseh.
trditev: UNI-UMFS-LA/kvadratne-forme#glavne-osi
besedilo: »$$q = \lambda_1 u_1^2 + \lambda_2 u_2^2 + \dots + \lambda_n u_n^2,$$« -/
theorem glavne_osi {n : ℕ} (Q A : Matrix (Fin n) (Fin n) ℝ) (d : Fin n → ℝ) (hQ : Qᵀ * Q = 1) (hD : Qᵀ * A * Q = diagonal d)
    (x u : Fin n → ℝ) (hx : x = Q *ᵥ u) : forma A x = ∑ i, d i * u i ^ 2 := by
  rw [glavne ((diag hQ).2 hD), hx, Matrix.mulVec_mulVec, hQ, Matrix.one_mulVec]

example := glavne_osi (1 : Matrix (Fin 2) (Fin 2) ℝ) 1 1 (by simp) (by simp) 0 0 (by simp)

/-- Izpeljava izreka o glavnih oseh.
trditev: UNI-UMFS-LA/kvadratne-forme#izpeljava
besedilo: »*Izpeljava:* $q = (Qu)^T A (Qu) = u^T (Q^T A Q) u = u^T D u$.« -/
theorem izpeljava {n : ℕ} (Q A : Matrix (Fin n) (Fin n) ℝ) (d u : Fin n → ℝ) (hD : Qᵀ * A * Q = diagonal d) :
    forma A (Q *ᵥ u) = (Q *ᵥ u) ⬝ᵥ (A *ᵥ (Q *ᵥ u)) ∧ (Q *ᵥ u) ⬝ᵥ (A *ᵥ (Q *ᵥ u)) = u ⬝ᵥ ((Qᵀ * A * Q) *ᵥ u) ∧
    u ⬝ᵥ ((Qᵀ * A * Q) *ᵥ u) = u ⬝ᵥ (diagonal d *ᵥ u) :=
  ⟨rfl, by rw [prest, Matrix.mulVec_mulVec, Matrix.mulVec_mulVec, Matrix.mul_assoc], by rw [hD]⟩

example := izpeljava (1 : Matrix (Fin 2) (Fin 2) ℝ) 1 1 0 (by simp)

/-- Forma 5x² + 4xy + 2y² v glavnih oseh.
trditev: UNI-UMFS-LA/kvadratne-forme#zgled-osi
besedilo: »Za $5x^2 + 4xy + 2y^2$ ima $A$ lastni vrednosti $6$ in $1$ z lastnima vektorjema $(2, 1)/\sqrt{5}$ in $(1, -2)/\sqrt{5}$. Torej $q = 6u_1^2 + u_2^2$ v novih koordinatah. Nivojnica $q = 1$ je elipsa s polosjo $1/\sqrt{6}$ v smeri $(2, 1)$ in polosjo $1$ v smeri $(1, -2)$. Večja lastna vrednost pomeni hitrejšo rast forme in **krajšo** polos.« -/
theorem zgled_osi (x y u v : ℝ) (hu : u = (2 * x + y) / √5) (hv : v = (x - 2 * y) / √5) :
    (∀ l, LV !![5, 2; 2, 2] l ↔ l = 6 ∨ l = 1) ∧ !![5, 2; 2, 2] *ᵥ ((1 / √5) • ![(2 : ℝ), 1]) = (6 : ℝ) • ((1 / √5) • ![(2 : ℝ), 1]) ∧
    !![5, 2; 2, 2] *ᵥ ((1 / √5) • ![(1 : ℝ), -2]) = (1 : ℝ) • ((1 / √5) • ![(1 : ℝ), -2]) ∧
    5 * x ^ 2 + 4 * x * y + 2 * y ^ 2 = 6 * u ^ 2 + v ^ 2 ∧
    (5 * x ^ 2 + 4 * x * y + 2 * y ^ 2 = 1 ↔ (u / (1 / √6)) ^ 2 + (v / 1) ^ 2 = 1) ∧
    ∀ l1 l2 c : ℝ, 0 < c → 0 < l1 → l1 < l2 → √(c / l2) < √(c / l1) := by
  have e : 5 * x ^ 2 + 4 * x * y + 2 * y ^ 2 = 6 * u ^ 2 + v ^ 2 := by rw [hu, hv, matrika_5, osi5]
  refine ⟨lv5, ?_, ?_, e, ?_, fun l1 l2 c hc h1 h => ?_⟩
  · rw [sm2, mv2, sm2, en2]; constructor <;> ring
  · rw [sm2, mv2, sm2, en2]; constructor <;> ring
  · rw [e, div_pow, kor 6 (by norm_num)]; constructor <;> intro h <;> linarith
  · exact Real.sqrt_lt_sqrt (by have := h1.trans h; positivity) (div_lt_div_of_pos_left hc h1 h)

example := (zgled_osi 0 0 0 0 (by norm_num) (by norm_num)).2.2.2.2.2 1 2 1 one_pos one_pos (by norm_num)

/-- Ekstremi na enotski krožnici oziroma sferi (m in M sta mesti najmanjše in največje lastne vrednosti).
trditev: UNI-UMFS-LA/kvadratne-forme#ekstremi
besedilo: »Za enotski vektor $e$ ($e^T e = 1$) je $\lambda_{min} \le q(e) \le \lambda_{max}$. Največjo vrednost doseže v smeri lastnega vektorja za $\lambda_{max}$, najmanjšo v smeri lastnega vektorja za $\lambda_{min}$. *Dokaz:* v glavnih oseh je $q = \sum \lambda_i u_i^2$ z $\sum u_i^2 = 1$ (zasuk ohrani dolžino), torej je $q$ tehtano povprečje lastnih vrednosti.« -/
theorem ekstremi {n : ℕ} (Q A : Matrix (Fin n) (Fin n) ℝ) (d : Fin n → ℝ) (hQ : Qᵀ * Q = 1) (hA : A = Q * diagonal d * Qᵀ)
    (m M : Fin n) (hm : ∀ i, d m ≤ d i) (hM : ∀ i, d i ≤ d M) (e : Fin n → ℝ) (he : e ⬝ᵥ e = 1) :
    d m ≤ forma A e ∧ forma A e ≤ d M ∧ (A *ᵥ Q.col M = d M • Q.col M ∧ forma A (Q.col M) = d M) ∧
    (A *ᵥ Q.col m = d m • Q.col m ∧ forma A (Q.col m) = d m) ∧ forma A e = ∑ i, d i * (Qᵀ *ᵥ e) i ^ 2 ∧
    ∑ i, (Qᵀ *ᵥ e) i ^ 2 = 1 :=
  have k := ekstrem hQ hA m M hm hM e he
  ⟨k.2.1, k.2.2, ⟨stolpci hQ hA M, (na_stolpcu hQ hA M).2⟩, ⟨stolpci hQ hA m, (na_stolpcu hQ hA m).2⟩, glavne hA e, k.1⟩

example := ekstremi (1 : Matrix (Fin 1) (Fin 1) ℝ) 1 1 (by simp) (by simp) 0 0 (by simp) (by simp) 1 (by simp)

/-- Forma zavzame pozitivno vrednost natanko tedaj, ko ima A pozitivno lastno vrednost.
pomozno -/
theorem ima_poz {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : Aᵀ = A) : (∃ x, 0 < forma A x) ↔ ∃ l, 0 < l ∧ LV A l := by
  constructor
  · rintro ⟨x, hx⟩
    obtain ⟨Q, d, hQ, hA⟩ := spekter A h
    by_contra! k
    rw [glavne hA] at hx
    exact absurd hx (not_lt.2 (Finset.sum_nonpos fun i _ => mul_nonpos_of_nonpos_of_nonneg (not_lt.1 fun q => k _ q (lv_diag hQ hA i)) (sq_nonneg _)))
  · rintro ⟨l, hl, v, hv, e⟩
    refine ⟨v, ?_⟩
    rw [forma, e, dotProduct_smul, smul_eq_mul]
    exact mul_pos hl (lt_of_le_of_ne (Finset.sum_nonneg fun i _ => mul_self_nonneg _) fun q => hv (dotProduct_self_eq_zero.1 q.symm))

/-- Forma zavzame negativno vrednost natanko tedaj, ko ima A negativno lastno vrednost.
pomozno -/
theorem ima_neg {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : Aᵀ = A) : (∃ x, forma A x < 0) ↔ ∃ l, l < 0 ∧ LV A l := by
  have k := ima_poz (-A) (by rw [transpose_neg, h])
  have e : ∀ x, forma (-A) x = -forma A x := fun x => by simp [forma, neg_mulVec]
  have e2 : ∀ l, LV (-A) l ↔ LV A (-l) := fun l => exists_congr fun v => and_congr_right fun _ => by rw [neg_mulVec, neg_smul, neg_eq_iff_eq_neg]
  simp only [e, neg_pos, e2] at k
  rw [k]
  exact ⟨fun ⟨l, a, b⟩ => ⟨-l, by linarith, b⟩, fun ⟨l, a, b⟩ => ⟨-l, by linarith, by rwa [neg_neg]⟩⟩

/-- Nedefinitnost in obe semidefinitnosti iz predznakov lastnih vrednosti.
pomozno -/
theorem nedef_lv {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : Aᵀ = A) :
    (Nedef A ↔ (∃ l, 0 < l ∧ LV A l) ∧ ∃ l, l < 0 ∧ LV A l) ∧ ((∀ x, 0 ≤ forma A x) ↔ ∀ l, LV A l → 0 ≤ l) ∧ ((∀ x, forma A x ≤ 0) ↔ ∀ l, LV A l → l ≤ 0) := by
  refine ⟨and_congr (ima_poz A h) (ima_neg A h), ?_, ?_⟩
  · have := not_congr (ima_neg A h); push Not at this
    exact this.trans (forall_congr' fun l => ⟨fun k hl => not_lt.1 fun q => k q hl, fun k q hl => absurd (k hl) (not_le.2 q)⟩)
  · have := not_congr (ima_poz A h); push Not at this
    exact this.trans (forall_congr' fun l => ⟨fun k hl => not_lt.1 fun q => k q hl, fun k q hl => absurd (k hl) (not_le.2 q)⟩)

/-- Negativna definitnost iz predznakov lastnih vrednosti.
pomozno -/
theorem nd_lv {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : Aᵀ = A) : ND A ↔ ∀ l, LV A l → l < 0 := by
  have k := pd_lv (-A) (by rw [transpose_neg, h])
  have e : ∀ x, forma (-A) x = -forma A x := fun x => by simp [forma, neg_mulVec]
  have e2 : ∀ l, LV (-A) l ↔ LV A (-l) := fun l => exists_congr fun v => and_congr_right fun _ => by rw [neg_mulVec, neg_smul, neg_eq_iff_eq_neg]
  simp only [PD, e, neg_pos, e2] at k
  exact k.trans ⟨fun q l hl => by have := q (-l) (by rwa [neg_neg]); linarith, fun q l hl => by have := q _ hl; linarith⟩

/-- Pozitivna definitnost in nedefinitnost iz predznakov lastnih vrednosti.
trditev: UNI-UMFS-LA/kvadratne-forme#definitnost
besedilo: »$q$ je pozitivno definitna natanko tedaj, ko so **vse lastne vrednosti pozitivne**; nedefinitna, ko so med njimi pozitivne in negativne.« -/
theorem definitnost {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : Aᵀ = A) : (PD A ↔ ∀ l, LV A l → 0 < l) ∧
    (Nedef A ↔ (∃ l, 0 < l ∧ LV A l) ∧ ∃ l, l < 0 ∧ LV A l) := ⟨pd_lv A h, (nedef_lv A h).1⟩

example := definitnost (!![1, 2; 2, 1]) (by ext i j; fin_cases i <;> fin_cases j <;> rfl)

/-- Dokaz Sylvestrovega kriterija za n = 2.
trditev: UNI-UMFS-LA/kvadratne-forme#sylvester-2
besedilo: »Naj bo $q = ax^2 + 2bxy + cy^2$. Za $a \ne 0$ dopolnimo do popolnega kvadrata: $q = a\left(x + \tfrac{b}{a}y\right)^2 + \tfrac{ac - b^2}{a}y^2$. (⇐) Naj bosta $a > 0$ in $ac - b^2 > 0$. Oba člena sta nenegativna, vsota je nič le pri $y = 0$ in $x + \tfrac{b}{a}y = 0$, torej pri $x = y = 0$; forma je pozitivno definitna. (⇒) Če je $a \le 0$, je $q(1, 0) = a \le 0$. Če je $a > 0$ in $ac - b^2 \le 0$, vstavimo neničelni vektor $(-b, a)$: $q(-b, a) = ab^2 - 2ab^2 + ca^2 = a(ac - b^2) \le 0$. V obeh primerih forma ni pozitivno definitna, zato pozitivna definitnost zahteva $\Delta_1 = a > 0$ in $\Delta_2 = ac - b^2 > 0$.« -/
theorem sylvester_2 (a b c : ℝ) :
    (a ≠ 0 → ∀ x y : ℝ, a * x ^ 2 + 2 * b * x * y + c * y ^ 2 = a * (x + b / a * y) ^ 2 + (a * c - b ^ 2) / a * y ^ 2) ∧
    (0 < a → 0 < a * c - b ^ 2 → ∀ x y : ℝ, 0 ≤ a * (x + b / a * y) ^ 2 ∧ 0 ≤ (a * c - b ^ 2) / a * y ^ 2 ∧
      (a * (x + b / a * y) ^ 2 + (a * c - b ^ 2) / a * y ^ 2 = 0 ↔ x = 0 ∧ y = 0)) ∧
    a * 1 ^ 2 + 2 * b * 1 * 0 + c * 0 ^ 2 = a ∧
    (a * (-b) ^ 2 + 2 * b * (-b) * a + c * a ^ 2 = a * b ^ 2 - 2 * a * b ^ 2 + c * a ^ 2 ∧
      a * b ^ 2 - 2 * a * b ^ 2 + c * a ^ 2 = a * (a * c - b ^ 2) ∧ (0 < a → a * c - b ^ 2 ≤ 0 → a * (a * c - b ^ 2) ≤ 0)) ∧
    (PD !![a, b; b, c] ↔ 0 < a ∧ 0 < a * c - b ^ 2) := by
  refine ⟨fun ha x y => by field_simp; ring, fun ha hd x y => ?_, by ring, ⟨by ring, by ring, fun ha hd => ?_⟩, syl2 a b c⟩
  · have h1 : 0 ≤ a * (x + b / a * y) ^ 2 := by positivity
    have h2 : 0 ≤ (a * c - b ^ 2) / a * y ^ 2 := by positivity
    refine ⟨h1, h2, fun h => ?_, ?_⟩
    · have k1 : a * (x + b / a * y) ^ 2 = 0 := by linarith
      have k2 : (a * c - b ^ 2) / a * y ^ 2 = 0 := by linarith
      have hy : y = 0 := pow_eq_zero_iff two_ne_zero |>.1 ((mul_eq_zero.1 k2).resolve_left (by positivity))
      have hx := pow_eq_zero_iff two_ne_zero |>.1 ((mul_eq_zero.1 k1).resolve_left ha.ne')
      rw [hy, mul_zero, add_zero] at hx
      exact ⟨hx, hy⟩
    · rintro ⟨rfl, rfl⟩; ring
  · exact mul_nonpos_of_nonneg_of_nonpos ha.le hd

example := (sylvester_2 1 0 1).2.1 one_pos (by norm_num) 0 0

/-- Matrika z Δ₁ = 2 in Δ₂ = −3 je nedefinitna; p in q sta lastni vrednosti.
trditev: UNI-UMFS-LA/kvadratne-forme#nedefinitna
besedilo: »Nedefinitna. $\Delta_2 = \det A = \lambda_1\lambda_2 < 0$, zato sta lastni vrednosti nasprotnih predznakov« -/
theorem nedefinitna (b c p q : ℝ) (hd : (!![2, b; b, c]).det = -3)
    (h : ∀ l : ℝ, (!![2, b; b, c] - l • (1 : Matrix (Fin 2) (Fin 2) ℝ)).det = (p - l) * (q - l)) :
    Nedef !![2, b; b, c] ∧ (!![2, b; b, c]).det = p * q ∧ p * q < 0 ∧ (p < 0 ∧ 0 < q ∨ 0 < p ∧ q < 0) := by
  have h0 := h 0
  rw [zero_smul, sub_zero, sub_zero, sub_zero] at h0
  have hn : p * q < 0 := by rw [← h0, hd]; norm_num
  rw [Matrix.det_fin_two_of] at hd
  refine ⟨⟨⟨![1, 0], by rw [f2]; norm_num⟩, ![-b, 2], ?_⟩, h0, hn, ?_⟩
  · rw [f2]; nlinarith
  · rcases mul_neg_iff.1 hn with k | k
    · exact Or.inr k
    · exact Or.inl k

example := nedefinitna 1 (-1) ((1 + √13) / 2) ((1 - √13) / 2) (by rw [Matrix.det_fin_two_of]; norm_num) (by
  intro l; rw [dt2]
  have h : √(13 : ℝ) ^ 2 = 13 := Real.sq_sqrt (by norm_num)
  linear_combination (1 / 4 : ℝ) * h)

/-! ## Primer 1 -/

/-- Primer 1, korak 1.
trditev: UNI-UMFS-LA/kvadratne-forme#p1-1
besedilo: »Mešani koeficient $-2$ razpolovimo: $A = \begin{bmatrix} 3 & -1 \\ -1 & 3 \end{bmatrix}$.« -/
theorem p1_1 (x y : ℝ) : 3 * x ^ 2 - 2 * x * y + 3 * y ^ 2 = forma !![3, -1; -1, 3] ![x, y] ∧ (-2 : ℝ) / 2 = -1 := by
  rw [f2]; constructor
  · ring
  · norm_num

/-- Primer 1, korak 2.
trditev: UNI-UMFS-LA/kvadratne-forme#p1-2
besedilo: »Sylvester: $\Delta_1 = 3 > 0$; $\Delta_2 = 3 \cdot 3 - (-1) \cdot (-1) = 8 > 0$. Forma je pozitivno definitna.« -/
theorem p1_2 : (3 : ℝ) > 0 ∧ (!![3, -1; -1, 3] : Matrix (Fin 2) (Fin 2) ℝ).det = 3 * 3 - (-1) * (-1) ∧ (3 : ℝ) * 3 - (-1) * (-1) = 8 ∧
    (8 : ℝ) > 0 ∧ PD !![3, -1; -1, 3] := by
  refine ⟨by norm_num, by rw [Matrix.det_fin_two_of], by norm_num, by norm_num, by rw [syl2]; norm_num⟩

/-- Primer 1, korak 3.
trditev: UNI-UMFS-LA/kvadratne-forme#p1-3
besedilo: »Preizkus z lastnimi vrednostmi: $(3 - \lambda)^2 - 1 = 0$ (enačba), torej $\lambda_1 = 2$, $\lambda_2 = 4$; obe pozitivni.« -/
theorem p1_3 (l : ℝ) : (LV !![3, -1; -1, 3] l ↔ (3 - l) ^ 2 - 1 = 0) ∧ ((3 - l) ^ 2 - 1 = 0 ↔ l = 2 ∨ l = 4) ∧ (2 : ℝ) > 0 ∧ (4 : ℝ) > 0 := by
  have h : (LV !![3, -1; -1, 3] l ↔ (3 - l) ^ 2 - 1 = 0) := by
    rw [lv_det, dt2, show (3 - l) * (3 - l) - -1 * -1 = (3 - l) ^ 2 - 1 by ring]
  exact ⟨h, by rw [← h]; exact lv2 _ _ _ _ _ _ (by norm_num) (by norm_num) l, by norm_num, by norm_num⟩

/-- Primer 1, odgovor: nivojnice so elipse.
trditev: UNI-UMFS-LA/kvadratne-forme#p1-4
besedilo: »Odgovor: $A = \begin{bmatrix} 3 & -1 \\ -1 & 3 \end{bmatrix}$, forma je pozitivno definitna; nivojnice so elipse.« -/
theorem p1_4 (x y c : ℝ) (hc : 0 < c) : 3 * x ^ 2 - 2 * x * y + 3 * y ^ 2 = forma !![3, -1; -1, 3] ![x, y] ∧ PD !![3, -1; -1, 3] ∧
    (forma !![3, -1; -1, 3] ![x, y] = c ↔ ((x + y) / √2 / √(c / 2)) ^ 2 + ((x - y) / √2 / √(c / 4)) ^ 2 = 1) := by
  refine ⟨(p1_1 x y).1, p1_2.2.2.2.2, ?_⟩
  rw [← elipsa 2 4 c _ _ (by norm_num) (by norm_num) hc, f2, div_pow, div_pow, Real.sq_sqrt (by norm_num)]
  constructor <;> intro h <;> linarith

example := p1_4 0 0 1 one_pos

/-! ## Primer 2: veter -/

/-- Primer 2, korak 1.
trditev: UNI-UMFS-LA/kvadratne-forme#p2-1
besedilo: »Karakteristični polinom: $\lambda^2 - 12\lambda + 11 = 0$ (enačba), ker je sled $12$ in determinanta $27 - 16 = 11$.« -/
theorem p2_1 (l : ℝ) : (LV !![9, 4; 4, 3] l ↔ l ^ 2 - 12 * l + 11 = 0) ∧ (!![9, 4; 4, 3] : Matrix (Fin 2) (Fin 2) ℝ).trace = 12 ∧
    (!![9, 4; 4, 3] : Matrix (Fin 2) (Fin 2) ℝ).det = 27 - 16 ∧ (27 : ℝ) - 16 = 11 := by
  refine ⟨by rw [lv_det, dt2, show (9 - l) * (3 - l) - 4 * 4 = l ^ 2 - 12 * l + 11 by ring], by rw [Matrix.trace_fin_two_of]; norm_num,
    by rw [Matrix.det_fin_two_of]; norm_num, by norm_num⟩

/-- Primer 2, korak 2.
trditev: UNI-UMFS-LA/kvadratne-forme#p2-2
besedilo: »Lastni vrednosti: $\lambda_{1,2} = 6 \pm 5$, torej $\lambda_1 = 11\,\mathrm{m^2/s^2}$ in $\lambda_2 = 1\,\mathrm{m^2/s^2}$.« -/
theorem p2_2 (l : ℝ) : (LV !![9, 4; 4, 3] l ↔ l = 6 + 5 ∨ l = 6 - 5) ∧ (6 : ℝ) + 5 = 11 ∧ (6 : ℝ) - 5 = 1 :=
  ⟨lv2 _ _ _ _ _ _ (by norm_num) (by norm_num) l, by norm_num, by norm_num⟩

/-- Primer 2, korak 3.
trditev: UNI-UMFS-LA/kvadratne-forme#p2-3
besedilo: »Lastni vektor za $11$: iz $(9 - 11)u + 4v = 0$ sledi $v = u/2$, smer $(2, 1)/\sqrt{5}$.« -/
theorem p2_3 (u v : ℝ) : (!![9, 4; 4, 3] *ᵥ ![u, v] = (11 : ℝ) • ![u, v] ↔ (9 - 11) * u + 4 * v = 0) ∧
    ((9 - 11) * u + 4 * v = 0 ↔ v = u / 2) ∧ (v = u / 2 ↔ ![u, v] = (√5 * v) • ((1 / √5) • ![2, 1])) := by
  have h5 : √(5 : ℝ) ≠ 0 := by positivity
  rw [mv2, sm2, sm2, sm2, en2, en2]
  refine ⟨⟨fun ⟨h, _⟩ => by linarith, fun h => ⟨by linarith, by linarith⟩⟩, ⟨fun h => by linarith, fun h => by linarith⟩, ?_⟩
  rw [show √5 * v * (1 / √5 * 2) = 2 * v by field_simp, show √5 * v * (1 / √5 * 1) = v by field_simp]
  exact ⟨fun h => ⟨by linarith, rfl⟩, fun ⟨h, _⟩ => by linarith⟩

/-- Pomožno: √11.
pomozno -/
theorem kor11 : |√(11 : ℝ) - 3.3| < 0.05 := by
  have h1 : (3.31 : ℝ) < √11 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √(11 : ℝ) < 3.32 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  rw [abs_lt]; constructor <;> linarith

/-- Primer 2, korak 5: največja varianca je 11, v pravokotni smeri 1.
trditev: UNI-UMFS-LA/kvadratne-forme#p2-5
besedilo: »Po izreku o ekstremih je največja varianca $11\,\mathrm{m^2/s^2}$, standardna deviacija $\sqrt{11} \approx 3{,}3\,\mathrm{m/s}$; v pravokotni smeri $1{,}0\,\mathrm{m/s}$.« -/
theorem p2_5 : (∀ u v : ℝ, u ^ 2 + v ^ 2 = 1 → forma !![9, 4; 4, 3] ![u, v] ≤ 11) ∧
    forma !![9, 4; 4, 3] ((1 / √5) • ![2, 1]) = 11 ∧ |√(11 : ℝ) - 3.3| < 0.05 ∧ ![(2 : ℝ), 1] ⬝ᵥ ![1, -2] = 0 ∧
    √(forma !![9, 4; 4, 3] ((1 / √5) • ![1, -2])) = 1 := by
  have h := kor 5 (by norm_num)
  refine ⟨fun u v h => ?_, ?_, kor11, by rw [dp2]; norm_num, ?_⟩
  · rw [f2]; nlinarith [sq_nonneg (u - 2 * v)]
  · rw [sm2, f2]; linear_combination 55 * h
  · rw [sm2, f2, show 9 * (1 / √5 * 1) ^ 2 + (4 + 4) * (1 / √5 * 1) * (1 / √5 * -2) + 3 * (1 / √5 * -2) ^ 2 = 5 * (1 / √5) ^ 2 by ring, h]
    norm_num

example := p2_5.1 1 0 (by norm_num)

/-! ## Primer 3: forma v treh spremenljivkah -/

/-- Matrika primera 3. -/
def A3 : Matrix (Fin 3) (Fin 3) ℝ := !![2, 1, 1; 1, 2, 1; 1, 1, 2]
/-- Pomožno: forma v glavnih oseh.
pomozno -/
theorem osi3 (x y z : ℝ) : forma A3 ![x, y, z] = 2 * x ^ 2 + 2 * y ^ 2 + 2 * z ^ 2 + 2 * x * y + 2 * y * z + 2 * x * z ∧
    forma A3 ![x, y, z] = 4 * ((x + y + z) / √3) ^ 2 + ((x - y) / √2) ^ 2 + ((x + y - 2 * z) / √6) ^ 2 := by
  rw [A3, f3, div_pow, div_pow, div_pow, Real.sq_sqrt (by norm_num), Real.sq_sqrt (by norm_num), Real.sq_sqrt (by norm_num)]
  constructor <;> ring
/-- Pomožno: definitnost.
pomozno -/
theorem pd3 : PD A3 := by
  intro x hx
  rw [vek3 x] at hx ⊢
  rw [nn3] at hx
  rw [(osi3 _ _ _).1]
  generalize x 0 = p at *
  generalize x 1 = q at *
  generalize x 2 = r at *
  by_contra hn
  push Not at hn
  have a1 : p ^ 2 = 0 := by linarith [sq_nonneg (p + q + r), sq_nonneg p, sq_nonneg q, sq_nonneg r]
  have a2 : q ^ 2 = 0 := by linarith [sq_nonneg (p + q + r), sq_nonneg p, sq_nonneg q, sq_nonneg r]
  have a3 : r ^ 2 = 0 := by linarith [sq_nonneg (p + q + r), sq_nonneg p, sq_nonneg q, sq_nonneg r]
  exact hx ⟨pow_eq_zero_iff two_ne_zero |>.1 a1, pow_eq_zero_iff two_ne_zero |>.1 a2, pow_eq_zero_iff two_ne_zero |>.1 a3⟩

/-- Primer 3, korak 1.
trditev: UNI-UMFS-LA/kvadratne-forme#p3-1
besedilo: »Matrika: $A = \begin{bmatrix} 2 & 1 & 1 \\ 1 & 2 & 1 \\ 1 & 1 & 2 \end{bmatrix}$ (mešani koeficienti $2$ razpolovljeni).« -/
theorem p3_1 (x y z : ℝ) : 2 * x ^ 2 + 2 * y ^ 2 + 2 * z ^ 2 + 2 * x * y + 2 * y * z + 2 * x * z =
    forma !![2, 1, 1; 1, 2, 1; 1, 1, 2] ![x, y, z] := (osi3 x y z).1.symm

/-- Primer 3, korak 2.
trditev: UNI-UMFS-LA/kvadratne-forme#p3-2
besedilo: »a) Sylvester: $\Delta_1 = 2$, $\Delta_2 = 4 - 1 = 3$, $\Delta_3 = \det A = 2(4 - 1) - 1(2 - 1) + 1(1 - 2) = 4$; vse pozitivne, forma je pozitivno definitna.« -/
theorem p3_2 : A3 0 0 = 2 ∧ (!![2, 1; 1, 2] : Matrix (Fin 2) (Fin 2) ℝ).det = 4 - 1 ∧ (4 : ℝ) - 1 = 3 ∧
    A3.det = 2 * (4 - 1) - 1 * (2 - 1) + 1 * (1 - 2) ∧ (2 : ℝ) * (4 - 1) - 1 * (2 - 1) + 1 * (1 - 2) = 4 ∧ PD A3 := by
  refine ⟨rfl, by rw [Matrix.det_fin_two_of]; norm_num, by norm_num, ?_, by norm_num, pd3⟩
  simp [A3, Matrix.det_fin_three]; norm_num

/-- Primer 3, korak 3.
trditev: UNI-UMFS-LA/kvadratne-forme#p3-3
besedilo: »b) $A = I + J$, kjer ima $J$ same enice. Vektor $(1, 1, 1)$ da $A(1, 1, 1)^T = (4, 4, 4)^T$, torej $\lambda_1 = 4$.« -/
theorem p3_3 : A3 = 1 + !![1, 1, 1; 1, 1, 1; 1, 1, 1] ∧ A3 *ᵥ ![1, 1, 1] = ![4, 4, 4] ∧ LV A3 4 := by
  have h : A3 *ᵥ ![1, 1, 1] = ![4, 4, 4] := by rw [A3, mv3, en3]; norm_num
  refine ⟨?_, h, ![1, 1, 1], by rw [nn3]; norm_num, by rw [h, sm3, en3]; norm_num⟩
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [A3]

/-- Primer 3, korak 4: karakteristični polinom ima 1 za dvojno ničlo.
trditev: UNI-UMFS-LA/kvadratne-forme#p3-4
besedilo: »Vsak vektor z vsoto komponent $0$ da $J v = 0$, zato $Av = v$: $\lambda_2 = \lambda_3 = 1$. Preizkus: $4 \cdot 1 \cdot 1 = 4 = \det A$.« -/
theorem p3_4 : (∀ x y z : ℝ, x + y + z = 0 → !![1, 1, 1; 1, 1, 1; 1, 1, 1] *ᵥ ![x, y, z] = ![0, 0, 0] ∧ A3 *ᵥ ![x, y, z] = ![x, y, z]) ∧
    (∀ l : ℝ, (A3 - l • (1 : Matrix (Fin 3) (Fin 3) ℝ)).det = (4 - l) * (1 - l) * (1 - l)) ∧ (4 : ℝ) * 1 * 1 = 4 ∧ A3.det = 4 := by
  refine ⟨fun x y z h => ?_, fun l => by rw [A3, dt3]; ring, by norm_num, p3_2.2.2.2.1.trans p3_2.2.2.2.2.1⟩
  rw [A3, mv3, mv3, en3, en3]
  exact ⟨⟨by linarith, by linarith, by linarith⟩, by linarith, by linarith, by linarith⟩

example := p3_4.1 1 (-1) 0 (by norm_num)

/-- Primer 3, korak 5.
trditev: UNI-UMFS-LA/kvadratne-forme#p3-5
besedilo: »Lastni prostor za $1$ je ravnina $x + y + z = 0$; v njej izberemo pravokotna vektorja $(1, -1, 0)$ in $(1, 1, -2)$ (skalarni produkt $1 - 1 + 0 = 0$).« -/
theorem p3_5 : (∀ x y z : ℝ, A3 *ᵥ ![x, y, z] = (1 : ℝ) • ![x, y, z] ↔ x + y + z = 0) ∧ (1 : ℝ) + -1 + 0 = 0 ∧ (1 : ℝ) + 1 + -2 = 0 ∧
    ![(1 : ℝ), -1, 0] ⬝ᵥ ![1, 1, -2] = 1 - 1 + 0 ∧ (1 : ℝ) - 1 + 0 = 0 := by
  refine ⟨fun x y z => ?_, by norm_num, by norm_num, by rw [dp3]; norm_num, by norm_num⟩
  rw [A3, mv3, sm3, en3]
  exact ⟨fun h => by linarith [h.1], fun h => ⟨by linarith, by linarith, by linarith⟩⟩

/-- Primer 3, korak 6.
trditev: UNI-UMFS-LA/kvadratne-forme#p3-6
besedilo: »Normiramo: $Q = \begin{bmatrix} 1/\sqrt{3} & 1/\sqrt{2} & 1/\sqrt{6} \\ 1/\sqrt{3} & -1/\sqrt{2} & 1/\sqrt{6} \\ 1/\sqrt{3} & 0 & -2/\sqrt{6} \end{bmatrix}$; v novih koordinatah $q = 4u_1^2 + u_2^2 + u_3^2$.« -/
theorem p3_6 (x y z u1 u2 u3 : ℝ) (h1 : u1 = (x + y + z) / √3) (h2 : u2 = (x - y) / √2) (h3 : u3 = (x + y - 2 * z) / √6) :
    !![1 / √3, 1 / √2, 1 / √6; 1 / √3, -(1 / √2), 1 / √6; 1 / √3, 0, -2 * (1 / √6)]ᵀ *
      !![1 / √3, 1 / √2, 1 / √6; 1 / √3, -(1 / √2), 1 / √6; 1 / √3, 0, -2 * (1 / √6)] = 1 ∧
    !![1 / √3, 1 / √2, 1 / √6; 1 / √3, -(1 / √2), 1 / √6; 1 / √3, 0, -2 * (1 / √6)]ᵀ *ᵥ ![x, y, z] = ![u1, u2, u3] ∧
    forma A3 ![x, y, z] = 4 * u1 ^ 2 + u2 ^ 2 + u3 ^ 2 := by
  refine ⟨qrst _ _ _ (kor 3 (by norm_num)) (kor 2 (by norm_num)) (kor 6 (by norm_num)), ?_, by rw [h1, h2, h3]; exact (osi3 x y z).2⟩
  rw [h1, h2, h3]
  ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_succ] <;> ring

example := p3_6 0 0 0 0 0 0 (by norm_num) (by norm_num) (by norm_num)

/-- Polosi ploskve q = 4: v ravnini x + y + z = 0 je v vsaki smeri točka ploskve pri razdalji 2, vzdolž (1, 1, 1) pri razdalji 1.
pomozno -/
theorem polosi3 {x y z : ℝ} (h : x + y + z = 0) (h1 : x ^ 2 + y ^ 2 + z ^ 2 = 1) (t : ℝ) :
    (forma A3 ![t * x, t * y, t * z] = 4 ↔ |t| = 2) ∧ (forma A3 ![t / √3, t / √3, t / √3] = 4 ↔ |t| = 1) := by
  have s : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have e1 : forma A3 ![t * x, t * y, t * z] = t ^ 2 := by
    rw [(osi3 _ _ _).1]
    linear_combination t ^ 2 * h1 + t ^ 2 * (x + y + z) * h
  have e2 : forma A3 ![t / √3, t / √3, t / √3] = 4 * t ^ 2 := by
    rw [(osi3 _ _ _).1]; field_simp; rw [s]; ring
  rw [e1, e2]
  constructor
  · rw [← sq_abs, show (4 : ℝ) = 2 ^ 2 by norm_num, sq_eq_sq₀ (abs_nonneg _) (by norm_num)]
  · rw [← sq_abs, show 4 * |t| ^ 2 = 4 ↔ |t| ^ 2 = 1 ^ 2 by constructor <;> intro <;> linarith, sq_eq_sq₀ (abs_nonneg _) (by norm_num)]

/-- Primer 3, korak 7: enačba elipsoida ter polosi v smeri (1, 1, 1) in v ravnini x + y + z = 0 (t je predznačena razdalja od izhodišča).
trditev: UNI-UMFS-LA/kvadratne-forme#p3-7
besedilo: »c) $q = 4$: $u_1^2 + u_2^2/4 + u_3^2/4 = 1$, elipsoid s polosjo $\sqrt{4/4} = 1$ v smeri $(1, 1, 1)$ in polosema $\sqrt{4/1} = 2$ v ravnini $x + y + z = 0$.« -/
theorem p3_7 (u1 u2 u3 : ℝ) : (4 * u1 ^ 2 + u2 ^ 2 + u3 ^ 2 = 4 ↔ u1 ^ 2 + u2 ^ 2 / 4 + u3 ^ 2 / 4 = 1) ∧
    (u1 ^ 2 + u2 ^ 2 / 4 + u3 ^ 2 / 4 = 1 ↔ (u1 / √(4 / 4)) ^ 2 + (u2 / √(4 / 1)) ^ 2 + (u3 / √(4 / 1)) ^ 2 = 1) ∧
    √(4 / 4 : ℝ) = 1 ∧ √(4 / 1 : ℝ) = 2 ∧ (∀ t : ℝ, forma A3 ![t / √3, t / √3, t / √3] = 4 ↔ |t| = 1) ∧
    ∀ x y z : ℝ, x + y + z = 0 → x ^ 2 + y ^ 2 + z ^ 2 = 1 → ∀ t : ℝ, forma A3 ![t * x, t * y, t * z] = 4 ↔ |t| = 2 := by
  have h1 : √(4 / 4 : ℝ) = 1 := by norm_num
  have h2 : √(4 / 1 : ℝ) = 2 := by rw [show (4 : ℝ) / 1 = 2 * 2 by norm_num, Real.sqrt_mul_self (by norm_num)]
  rw [h1, h2]
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ?_, rfl, rfl, fun t => ?_, fun x y z h k t => (polosi3 h k t).1⟩
  · constructor <;> intro h <;> linarith
  · exact (polosi3 (x := 1 / √2) (y := -(1 / √2)) (z := 0) (by ring) (by rw [neg_sq, kor 2 (by norm_num)]; norm_num) t).2

example := (p3_7 1 0 0).2.2.2.2.2 (1 / √2) (-(1 / √2)) 0 (by ring) (by rw [neg_sq, kor 2 (by norm_num)]; norm_num) 2

/-- Primer 3, odgovor: definitnost, glavne osi, polosi (1 vzdolž (1, 1, 1), 2 pravokotno na to os) in prosto vrtenje okoli osi.
trditev: UNI-UMFS-LA/kvadratne-forme#p3-8
besedilo: »Odgovor: forma je pozitivno definitna; v glavnih oseh $q = 4u_1^2 + u_2^2 + u_3^2$. Ploskev $q = 4$ je **rotacijski** elipsoid z osjo $(1, 1, 1)$, polosjo $1$ vzdolž osi in polosema $2$ pravokotno nanjo. Ker je $\lambda = 1$ dvojna, lahko $u_2$ in $u_3$ zavrtimo okoli osi poljubno.« -/
theorem p3_8 : PD A3 ∧ (∀ x y z : ℝ, forma A3 ![x, y, z] = 4 * ((x + y + z) / √3) ^ 2 + ((x - y) / √2) ^ 2 + ((x + y - 2 * z) / √6) ^ 2) ∧
    (∀ u1 u2 u3 : ℝ, 4 * u1 ^ 2 + u2 ^ 2 + u3 ^ 2 = 4 ↔ (u1 / 1) ^ 2 + (u2 / 2) ^ 2 + (u3 / 2) ^ 2 = 1) ∧
    (∀ φ u1 u2 u3 : ℝ, 4 * u1 ^ 2 + (Real.cos φ * u2 - Real.sin φ * u3) ^ 2 + (Real.sin φ * u2 + Real.cos φ * u3) ^ 2 =
      4 * u1 ^ 2 + u2 ^ 2 + u3 ^ 2) ∧
    (∀ t : ℝ, forma A3 ![t / √3, t / √3, t / √3] = 4 ↔ |t| = 1) ∧
    ∀ x y z : ℝ, x + y + z = 0 → x ^ 2 + y ^ 2 + z ^ 2 = 1 → ∀ t : ℝ, forma A3 ![t * x, t * y, t * z] = 4 ↔ |t| = 2 := by
  refine ⟨pd3, fun x y z => (osi3 x y z).2, fun u1 u2 u3 => ?_, fun φ u1 u2 u3 => ?_, (p3_7 0 0 0).2.2.2.2⟩
  · constructor <;> intro h <;> linarith
  · linear_combination (u2 ^ 2 + u3 ^ 2) * Real.sin_sq_add_cos_sq φ

example := p3_8.2.2.2.2.2 (1 / √2) (-(1 / √2)) 0 (by ring) (by rw [neg_sq, kor 2 (by norm_num)]; norm_num) 2

/-! ## Primer 4 -/

/-- Primer 4, formula.
trditev: UNI-UMFS-LA/kvadratne-forme#p4-formula
besedilo: »$q = \lambda_1 u_1^2 + \lambda_2 u_2^2$ v glavnih oseh; polos $\sqrt{c/\lambda_i}$« -/
theorem p4_formula {n : ℕ} (l u : Fin n → ℝ) (c : ℝ) (hc : 0 < c) (hl : ∀ i, 0 < l i) (u1 u2 l1 l2 : ℝ) (h1 : 0 < l1) (h2 : 0 < l2) :
    (∑ i, l i * u i ^ 2 = c ↔ ∑ i, (u i / √(c / l i)) ^ 2 = 1) ∧
    (l1 * u1 ^ 2 + l2 * u2 ^ 2 = c ↔ (u1 / √(c / l1)) ^ 2 + (u2 / √(c / l2)) ^ 2 = 1) :=
  ⟨elipsoid l u c hc hl, elipsa l1 l2 c u1 u2 h1 h2 hc⟩

example := p4_formula (1 : Fin 2 → ℝ) 0 1 one_pos (by simp) 0 0 1 1 one_pos one_pos

/-- Primer 4, korak 1.
trditev: UNI-UMFS-LA/kvadratne-forme#p4-1
besedilo: »$A = \begin{bmatrix} 5 & 2 \\ 2 & 2 \end{bmatrix}$, sled $7$, determinanta $6$: $\lambda^2 - 7\lambda + 6 = 0$ (enačba), $\lambda_1 = 6$, $\lambda_2 = 1$.« -/
theorem p4_1 (l : ℝ) : (!![5, 2; 2, 2] : Matrix (Fin 2) (Fin 2) ℝ).trace = 7 ∧ (!![5, 2; 2, 2] : Matrix (Fin 2) (Fin 2) ℝ).det = 6 ∧
    (LV !![5, 2; 2, 2] l ↔ l ^ 2 - 7 * l + 6 = 0) ∧ (l ^ 2 - 7 * l + 6 = 0 ↔ l = 6 ∨ l = 1) := by
  have h : LV !![5, 2; 2, 2] l ↔ l ^ 2 - 7 * l + 6 = 0 := by
    rw [lv_det, dt2, show (5 - l) * (2 - l) - 2 * 2 = l ^ 2 - 7 * l + 6 by ring]
  refine ⟨by rw [Matrix.trace_fin_two_of]; norm_num, by rw [Matrix.det_fin_two_of]; norm_num, h, by rw [← h]; exact lv5 l⟩

/-- Primer 4, rešitev.
trditev: UNI-UMFS-LA/kvadratne-forme#p4-3
besedilo: »$6u_1^2 + u_2^2 = 6$, torej $u_1^2 + u_2^2/6 = 1$: elipsa s polosjo $1$ v smeri $(2, 1)$ in polosjo $\sqrt{6} \approx 2{,}45$ v smeri $(1, -2)$. Daljša polos je v smeri manjše lastne vrednosti.« -/
theorem p4_3 (x y u v : ℝ) (hu : u = (2 * x + y) / √5) (hv : v = (x - 2 * y) / √5) :
    (5 * x ^ 2 + 4 * x * y + 2 * y ^ 2 = 6 ↔ 6 * u ^ 2 + v ^ 2 = 6) ∧ (6 * u ^ 2 + v ^ 2 = 6 ↔ u ^ 2 + v ^ 2 / 6 = 1) ∧
    (u ^ 2 + v ^ 2 / 6 = 1 ↔ (u / 1) ^ 2 + (v / √6) ^ 2 = 1) ∧ |√(6 : ℝ) - 2.45| < 0.005 ∧
    !![5, 2; 2, 2] *ᵥ ![(2 : ℝ), 1] = (6 : ℝ) • ![2, 1] ∧ !![5, 2; 2, 2] *ᵥ ![(1 : ℝ), -2] = (1 : ℝ) • ![1, -2] ∧ (1 : ℝ) < √6 := by
  have h1 : (2.449 : ℝ) < √6 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √(6 : ℝ) < 2.4496 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨by rw [matrika_5, osi5, hu, hv], ⟨fun h => by linarith, fun h => by linarith⟩, ?_, by rw [abs_lt]; constructor <;> linarith,
    by rw [mv2, sm2, en2]; norm_num, by rw [mv2, sm2, en2]; norm_num, by linarith⟩
  rw [div_one, div_pow v, Real.sq_sqrt (by norm_num)]

example := p4_3 0 0 0 0 (by norm_num) (by norm_num)

/-! ## Pogoste napake in povzetek -/

/-- Mešani koeficient ni razpolovljen.
trditev: UNI-UMFS-LA/kvadratne-forme#napaka-mesani
besedilo: »Za $4xy$ napišejo $4$ na obe mesti in dobijo $8xy$.« -/
theorem napaka_mesani (a c x y : ℝ) : forma !![a, 4; 4, c] ![x, y] = a * x ^ 2 + 8 * x * y + c * y ^ 2 := by rw [f2]; ring

/-- Pozitivna diagonala ne zadošča.
trditev: UNI-UMFS-LA/kvadratne-forme#napaka-diagonala
besedilo: »Pri $x^2 + 4xy + y^2$ sta oba diagonalna elementa $1$, a $q(1, -1) = -2$.« -/
theorem napaka_diagonala : (∀ x y : ℝ, x ^ 2 + 4 * x * y + y ^ 2 = forma !![1, 2; 2, 1] ![x, y]) ∧ forma !![1, 2; 2, 1] ![1, -1] = -2 ∧
    ¬ PD !![1, 2; 2, 1] := by
  refine ⟨fun x y => by rw [f2]; ring, by rw [f2]; norm_num, by rw [syl2]; norm_num⟩

/-- Determinanta matrike −A.
trditev: UNI-UMFS-LA/kvadratne-forme#napaka-negativna
besedilo: »Determinanta $2 \times 2$ matrike $-A$ je enaka determinanti $A$.« -/
theorem napaka_negativna (A : Matrix (Fin 2) (Fin 2) ℝ) : (-A).det = A.det := by
  rw [Matrix.det_neg]; norm_num

/-- Večja lastna vrednost da krajšo polos.
trditev: UNI-UMFS-LA/kvadratne-forme#napaka-polos
besedilo: »Pri $\lambda u^2 = c$ je $u = \sqrt{c/\lambda}$; večji $\lambda$ da krajšo polos.« -/
theorem napaka_polos (l c u : ℝ) (hl : 0 < l) (hc : 0 < c) (hu : 0 ≤ u) : (l * u ^ 2 = c ↔ u = √(c / l)) ∧
    ∀ m : ℝ, l < m → √(c / m) < √(c / l) := by
  constructor
  · rw [eq_comm (a := u), Real.sqrt_eq_iff_eq_sq (by positivity) hu, div_eq_iff hl.ne', eq_comm, mul_comm]
  · intro m hm
    exact Real.sqrt_lt_sqrt (by have := hl.trans hm; positivity) (div_lt_div_of_pos_left hc hl hm)

example := (napaka_polos 1 1 1 one_pos one_pos zero_le_one).2 2 (by norm_num)

/-- Povzetek: matrika forme.
trditev: UNI-UMFS-LA/kvadratne-forme#povzetek-1
besedilo: »Kvadratna forma $q = x^T A x$ s simetrično $A$; mešani koeficient razpolovimo.« -/
theorem povzetek_1 (a m c : ℝ) : ∀ x y : ℝ, a * x ^ 2 + m * x * y + c * y ^ 2 = ![x, y] ⬝ᵥ (!![a, m / 2; m / 2, c] *ᵥ ![x, y]) :=
  (razpolovitev a m c a (m / 2) c).2 ⟨rfl, rfl, rfl⟩

/-- Povzetek: spektralni izrek.
trditev: UNI-UMFS-LA/kvadratne-forme#povzetek-2
besedilo: »Spektralni izrek: simetrična realna matrika ima realne lastne vrednosti in ortonormirano bazo lastnih vektorjev, $Q^T A Q = D$.« -/
theorem povzetek_2 {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : Aᵀ = A) :
    (∀ (l : ℂ) (v : Fin n → ℂ), v ≠ 0 → A.map Complex.ofReal *ᵥ v = l • v → l.im = 0) ∧
    ∃ (Q : Matrix (Fin n) (Fin n) ℝ) (d : Fin n → ℝ), Qᵀ * Q = 1 ∧ (∀ i, A *ᵥ Q.col i = d i • Q.col i) ∧ Qᵀ * A * Q = diagonal d := by
  obtain ⟨Q, d, h1, h2, h3, -⟩ := spektralni_3 A h
  exact ⟨fun l v hv h1 => (kompl A h l v hv h1).2.2.2.2.2.2.2, Q, d, h1, h2, h3⟩

example := (povzetek_2 (0 : Matrix (Fin 1) (Fin 1) ℝ) (by simp)).1 0 1 one_ne_zero (by ext i; simp [Matrix.mulVec, dotProduct])

/-- Povzetek: glavne osi in polosi.
trditev: UNI-UMFS-LA/kvadratne-forme#povzetek-3
besedilo: »Glavne osi: z $x = Qu$ je $q = \sum \lambda_i u_i^2$; polosi ploskve $q = c$ so $\sqrt{c/\lambda_i}$.« -/
theorem povzetek_3 {n : ℕ} (Q A : Matrix (Fin n) (Fin n) ℝ) (d u : Fin n → ℝ) (c : ℝ) (hQ : Qᵀ * Q = 1) (hD : Qᵀ * A * Q = diagonal d)
    (hd : ∀ i, 0 < d i) (hc : 0 < c) : forma A (Q *ᵥ u) = ∑ i, d i * u i ^ 2 ∧
    (forma A (Q *ᵥ u) = c ↔ ∑ i, (u i / √(c / d i)) ^ 2 = 1) := by
  have h := glavne_osi Q A d hQ hD _ u rfl
  exact ⟨h, by rw [h]; exact elipsoid d u c hc hd⟩

example := povzetek_3 (1 : Matrix (Fin 2) (Fin 2) ℝ) 1 1 0 1 (by simp) (by simp) (by simp) one_pos

/-- Povzetek: ekstrema na enotski sferi.
trditev: UNI-UMFS-LA/kvadratne-forme#povzetek-4
besedilo: »Na enotski sferi je $\lambda_{min} \le q \le \lambda_{max}$, ekstrema v lastnih smereh.« -/
theorem povzetek_4 {n : ℕ} (Q A : Matrix (Fin n) (Fin n) ℝ) (d : Fin n → ℝ) (hQ : Qᵀ * Q = 1) (hA : A = Q * diagonal d * Qᵀ)
    (m M : Fin n) (hm : ∀ i, d m ≤ d i) (hM : ∀ i, d i ≤ d M) : (∀ e : Fin n → ℝ, e ⬝ᵥ e = 1 → d m ≤ forma A e ∧ forma A e ≤ d M) ∧
    (Q.col M ⬝ᵥ Q.col M = 1 ∧ forma A (Q.col M) = d M) ∧ Q.col m ⬝ᵥ Q.col m = 1 ∧ forma A (Q.col m) = d m :=
  ⟨fun e he => (ekstrem hQ hA m M hm hM e he).2, na_stolpcu hQ hA M, na_stolpcu hQ hA m⟩

example := (povzetek_4 (1 : Matrix (Fin 1) (Fin 1) ℝ) 1 1 (by simp) (by simp) 0 0 (by simp) (by simp)).1 1 (by simp)

/-- Vse vrste definitnosti in predznaki lastnih vrednosti.
trditev: UNI-UMFS-LA/kvadratne-forme#izpit-predznaki
besedilo: »zvezo s predznaki lastnih vrednosti« -/
theorem izpit_predznaki {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : Aᵀ = A) : (PD A ↔ ∀ l, LV A l → 0 < l) ∧ ((∀ x, 0 ≤ forma A x) ↔ ∀ l, LV A l → 0 ≤ l) ∧
    (ND A ↔ ∀ l, LV A l → l < 0) ∧ ((∀ x, forma A x ≤ 0) ↔ ∀ l, LV A l → l ≤ 0) ∧ (Nedef A ↔ (∃ l, 0 < l ∧ LV A l) ∧ ∃ l, l < 0 ∧ LV A l) :=
  ⟨pd_lv A h, (nedef_lv A h).2.1, nd_lv A h, (nedef_lv A h).2.2, (nedef_lv A h).1⟩

example := izpit_predznaki (!![-2, 1; 1, -3]) (by ext i j; fin_cases i <;> fin_cases j <;> rfl)

/-! ## Izpitna naloga 1 -/

/-- Matrika forme iz naloge 1. -/
def Aa (a : ℝ) : Matrix (Fin 3) (Fin 3) ℝ := !![1, 1, 0; 1, 2, 1; 0, 1, a]
/-- Pomožno: dopolnitev do kvadratov.
pomozno -/
theorem qa (a x y z : ℝ) : forma (Aa a) ![x, y, z] = x ^ 2 + 2 * y ^ 2 + a * z ^ 2 + 2 * x * y + 2 * y * z ∧
    forma (Aa a) ![x, y, z] = (x + y) ^ 2 + (y + z) ^ 2 + (a - 1) * z ^ 2 := by
  rw [Aa, f3]; constructor <;> ring
/-- Pomožno: definitnost.
pomozno -/
theorem qa_pd (a : ℝ) : PD (Aa a) ↔ 1 < a := by
  constructor
  · intro h
    have := h ![1, -1, 1] (by rw [nn3]; norm_num)
    rw [(qa _ _ _ _).2] at this; linarith
  · intro ha x hx
    rw [vek3 x] at hx ⊢
    rw [nn3] at hx
    rw [(qa _ _ _ _).2]
    generalize x 0 = p at *
    generalize x 1 = q at *
    generalize x 2 = r at *
    have k : 0 < a - 1 := by linarith
    have b := mul_nonneg k.le (sq_nonneg r)
    by_contra hn
    push Not at hn
    have a1 : (p + q) ^ 2 = 0 := by linarith [sq_nonneg (p + q), sq_nonneg (q + r)]
    have a2 : (q + r) ^ 2 = 0 := by linarith [sq_nonneg (p + q), sq_nonneg (q + r)]
    have a3 : (a - 1) * r ^ 2 = 0 := by linarith [sq_nonneg (p + q), sq_nonneg (q + r)]
    have c1 := pow_eq_zero_iff two_ne_zero |>.1 a1
    have c2 := pow_eq_zero_iff two_ne_zero |>.1 a2
    have c3 := pow_eq_zero_iff two_ne_zero |>.1 ((mul_eq_zero.1 a3).resolve_left k.ne')
    exact hx ⟨by linarith, by linarith, c3⟩
/-- Pomožno: mejna vrednost a = 1.
pomozno -/
theorem qa_1 (x y z : ℝ) : forma (Aa 1) ![x, y, z] = (x + y) ^ 2 + (y + z) ^ 2 ∧ 0 ≤ (x + y) ^ 2 + (y + z) ^ 2 ∧
    ((x + y) ^ 2 + (y + z) ^ 2 = 0 ↔ x = -y ∧ -y = z) := by
  refine ⟨by rw [(qa _ _ _ _).2]; ring, by positivity, fun h => ?_, ?_⟩
  · have c1 := pow_eq_zero_iff two_ne_zero |>.1 (show (x + y) ^ 2 = 0 by linarith [sq_nonneg (x + y), sq_nonneg (y + z)])
    have c2 := pow_eq_zero_iff two_ne_zero |>.1 (show (y + z) ^ 2 = 0 by linarith [sq_nonneg (x + y), sq_nonneg (y + z)])
    constructor <;> linarith
  · rintro ⟨h1, h2⟩; rw [h1, ← h2]; ring

/-- Naloga 1, korak 1.
trditev: UNI-UMFS-LA/kvadratne-forme#n1-1
besedilo: »$A = \begin{bmatrix} 1 & 1 & 0 \\ 1 & 2 & 1 \\ 0 & 1 & a \end{bmatrix}$.« -/
theorem n1_1 (a x y z : ℝ) : x ^ 2 + 2 * y ^ 2 + a * z ^ 2 + 2 * x * y + 2 * y * z = forma !![1, 1, 0; 1, 2, 1; 0, 1, a] ![x, y, z] :=
  (qa a x y z).1.symm

/-- Naloga 1, korak 2.
trditev: UNI-UMFS-LA/kvadratne-forme#n1-2
besedilo: »$\Delta_1 = 1$; $\Delta_2 = 2 - 1 = 1$; $\Delta_3 = 1(2a - 1) - 1(a - 0) = a - 1$.« -/
theorem n1_2 (a : ℝ) : Aa a 0 0 = 1 ∧ (!![1, 1; 1, 2] : Matrix (Fin 2) (Fin 2) ℝ).det = 2 - 1 ∧ (2 : ℝ) - 1 = 1 ∧
    (Aa a).det = 1 * (2 * a - 1) - 1 * (a - 0) ∧ 1 * (2 * a - 1) - 1 * (a - 0) = a - 1 := by
  refine ⟨rfl, by rw [Matrix.det_fin_two_of]; norm_num, by norm_num, ?_, by ring⟩
  simp [Aa, Matrix.det_fin_three]

/-- Naloga 1, korak 3.
trditev: UNI-UMFS-LA/kvadratne-forme#n1-3
besedilo: »a) Po Sylvestru je forma pozitivno definitna natanko za $a > 1$.« -/
theorem n1_3 (a : ℝ) : PD (Aa a) ↔ a > 1 := qa_pd a

/-- Naloga 1, korak 4.
trditev: UNI-UMFS-LA/kvadratne-forme#n1-4
besedilo: »b) Pri $a = 1$ je $\det A = 0$, zato je $0$ lastna vrednost. Rešimo $Av = 0$: $x + y = 0$, $y + z = 0$ da $v = (1, -1, 1)$; preizkus druge vrstice $1 - 2 + 1 = 0$.« -/
theorem n1_4 (x y z : ℝ) : (Aa 1).det = 0 ∧ LV (Aa 1) 0 ∧ (Aa 1 *ᵥ ![x, y, z] = ![0, 0, 0] ↔ x + y = 0 ∧ y + z = 0) ∧
    (x + y = 0 ∧ y + z = 0 ↔ ![x, y, z] = x • ![1, -1, 1]) ∧ (1 : ℝ) - 2 + 1 = 0 := by
  have hd : (Aa 1).det = 0 := by rw [(n1_2 1).2.2.2.1]; norm_num
  refine ⟨hd, by rw [lv_det, zero_smul, sub_zero]; exact hd, ?_, ?_, by norm_num⟩
  · rw [Aa, mv3, en3]
    exact ⟨fun ⟨h1, h2, h3⟩ => ⟨by linarith, by linarith⟩, fun ⟨h1, h2⟩ => ⟨by linarith, by linarith, by linarith⟩⟩
  · rw [sm3, en3]
    exact ⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith, by linarith⟩, fun ⟨h1, h2, h3⟩ => ⟨by linarith, by linarith⟩⟩

/-- Naloga 1, korak 5.
trditev: UNI-UMFS-LA/kvadratne-forme#n1-5
besedilo: »Dopolnimo do kvadratov pri $a = 1$: $q = (x + y)^2 + (y + z)^2 \ge 0$, enako nič natanko za $x = -y = z$. Forma je pozitivno semidefinitna, ne definitna.« -/
theorem n1_5 : (∀ x y z : ℝ, forma (Aa 1) ![x, y, z] = (x + y) ^ 2 + (y + z) ^ 2 ∧ 0 ≤ (x + y) ^ 2 + (y + z) ^ 2 ∧
    ((x + y) ^ 2 + (y + z) ^ 2 = 0 ↔ x = -y ∧ -y = z)) ∧ ¬ PD (Aa 1) := ⟨qa_1, by rw [qa_pd]; norm_num⟩

/-- Naloga 1, korak 6.
trditev: UNI-UMFS-LA/kvadratne-forme#n1-6
besedilo: »c) Pri $a = 0$: $q = (x + y)^2 + (y + z)^2 - z^2$; za $v = (1, -1, 1)$ je $q(v) = -1 < 0$, za $(1, 0, 0)$ pa $q = 1 > 0$. Forma je nedefinitna (tudi $\det A = -1 < 0$ ob $\Delta_1, \Delta_2 > 0$).« -/
theorem n1_6 : (∀ x y z : ℝ, forma (Aa 0) ![x, y, z] = (x + y) ^ 2 + (y + z) ^ 2 - z ^ 2) ∧ forma (Aa 0) ![1, -1, 1] = -1 ∧ (-1 : ℝ) < 0 ∧
    forma (Aa 0) ![1, 0, 0] = 1 ∧ (1 : ℝ) > 0 ∧ Nedef (Aa 0) ∧ (Aa 0).det = -1 ∧ (!![1, 1; 1, 2] : Matrix (Fin 2) (Fin 2) ℝ).det > 0 := by
  have h1 : forma (Aa 0) ![1, -1, 1] = -1 := by rw [(qa _ _ _ _).2]; norm_num
  have h2 : forma (Aa 0) ![1, 0, 0] = 1 := by rw [(qa _ _ _ _).2]; norm_num
  exact ⟨fun x y z => by rw [(qa _ _ _ _).2]; ring, h1, by norm_num, h2, by norm_num, ⟨⟨_, by rw [h2]; norm_num⟩, _, by rw [h1]; norm_num⟩,
    by rw [(n1_2 0).2.2.2.1]; norm_num, by rw [Matrix.det_fin_two_of]; norm_num⟩

/-- Naloga 1, odgovor.
trditev: UNI-UMFS-LA/kvadratne-forme#n1-7
besedilo: »Odgovor: a) $a > 1$; b) $v = (1, -1, 1)$, $q = (x + y)^2 + (y + z)^2$; c) nedefinitna.« -/
theorem n1_7 (a : ℝ) : (PD (Aa a) ↔ a > 1) ∧ forma (Aa 1) ![1, -1, 1] = 0 ∧
    (∀ x y z : ℝ, forma (Aa 1) ![x, y, z] = (x + y) ^ 2 + (y + z) ^ 2) ∧ Nedef (Aa 0) :=
  ⟨qa_pd a, by rw [(qa_1 _ _ _).1]; norm_num, fun x y z => (qa_1 x y z).1, n1_6.2.2.2.2.2.1⟩

/-! ## Izpitna naloga 2 -/

/-- Naloga 2, spektralni izrek.
trditev: UNI-UMFS-LA/kvadratne-forme#n2-1
besedilo: »Izrek: realna simetrična matrika reda $n$ ima realne lastne vrednosti, in obstaja ortogonalna $Q$, da je $Q^T A Q$ diagonalna; stolpci $Q$ so ortonormirani lastni vektorji.« -/
theorem n2_1 {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : Aᵀ = A) :
    (∀ (l : ℂ) (v : Fin n → ℂ), v ≠ 0 → A.map Complex.ofReal *ᵥ v = l • v → l.im = 0) ∧
    (∀ (l m : ℝ) (v w : Fin n → ℝ), A *ᵥ v = l • v → A *ᵥ w = m • w → l ≠ m → v ⬝ᵥ w = 0) ∧
    ∃ (Q : Matrix (Fin n) (Fin n) ℝ) (d : Fin n → ℝ), Qᵀ * Q = 1 ∧ (∀ i, A *ᵥ Q.col i = d i • Q.col i) ∧ Qᵀ * A * Q = diagonal d :=
  ⟨(povzetek_2 A h).1, fun l m v w hv hw hh => (prav A h l m v w hv hw).2.2.2.2 hh, (povzetek_2 A h).2⟩

example := (n2_1 _ spz.1).2.1 6 1 _ _ spz.2.1 spz.2.2 (by norm_num)

/-- Naloga 2, realnost.
trditev: UNI-UMFS-LA/kvadratne-forme#n2-2
besedilo: »Iz $\bar v^T A v = \lambda\, \bar v^T v$ in $\bar v^T v > 0$ sledi $\lambda \in \mathbb{R}$.« -/
theorem n2_2 {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : Aᵀ = A) (l : ℂ) (v : Fin n → ℂ) (hv : v ≠ 0)
    (h1 : A.map Complex.ofReal *ᵥ v = l • v) :
    star (star v ⬝ᵥ (A.map Complex.ofReal *ᵥ v)) = star v ⬝ᵥ (A.map Complex.ofReal *ᵥ v) ∧
    star v ⬝ᵥ (A.map Complex.ofReal *ᵥ v) = l * (star v ⬝ᵥ v) ∧ star v ⬝ᵥ v = ((∑ i, ‖v i‖ ^ 2 : ℝ) : ℂ) ∧ 0 < ∑ i, ‖v i‖ ^ 2 ∧
    ∃ r : ℝ, l = r :=
  have k := kompl A h l v hv h1
  ⟨k.1, k.2.2.1, k.2.2.2.2.1, k.2.2.2.2.2.1, l.re, Complex.ext rfl (by simpa using k.2.2.2.2.2.2.2)⟩

example := n2_2 (0 : Matrix (Fin 1) (Fin 1) ℝ) (by simp) 0 1 one_ne_zero (by ext i; simp [Matrix.mulVec, dotProduct])

/-- Naloga 2, pravokotnost.
trditev: UNI-UMFS-LA/kvadratne-forme#n2-3
besedilo: »Pravokotnost: $\lambda\, v^T w = (Av)^T w = v^T A w = \mu\, v^T w$, zato $(\lambda - \mu) v^T w = 0$; pri $\lambda \ne \mu$ je $v^T w = 0$.« -/
theorem n2_3 {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : Aᵀ = A) (l m : ℝ) (v w : Fin n → ℝ) (hv : A *ᵥ v = l • v)
    (hw : A *ᵥ w = m • w) : l * (v ⬝ᵥ w) = (A *ᵥ v) ⬝ᵥ w ∧ (A *ᵥ v) ⬝ᵥ w = v ⬝ᵥ (A *ᵥ w) ∧ v ⬝ᵥ (A *ᵥ w) = m * (v ⬝ᵥ w) ∧
    (l - m) * (v ⬝ᵥ w) = 0 ∧ (l ≠ m → v ⬝ᵥ w = 0) := prav A h l m v w hv hw

example := (n2_3 _ spz.1 6 1 _ _ spz.2.1 spz.2.2).2.2.2.2 (by norm_num)

/-- Naloga 2, definitnost (⇒).
trditev: UNI-UMFS-LA/kvadratne-forme#n2-4
besedilo: »Definitnost (⇒): če je $A$ pozitivno definitna in $Av = \lambda v$, $v \ne 0$, je $0 < v^T A v = \lambda\, v^T v$, zato $\lambda > 0$.« -/
theorem n2_4 {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (hp : PD A) (l : ℝ) (v : Fin n → ℝ) (hv : v ≠ 0) (h1 : A *ᵥ v = l • v) :
    0 < v ⬝ᵥ (A *ᵥ v) ∧ v ⬝ᵥ (A *ᵥ v) = l * (v ⬝ᵥ v) ∧ 0 < l := by
  have h2 := hp v hv
  have h3 : v ⬝ᵥ (A *ᵥ v) = l * (v ⬝ᵥ v) := by rw [h1, dotProduct_smul, smul_eq_mul]
  refine ⟨h2, h3, (mul_pos_iff_of_pos_right (dpos hv)).1 ?_⟩
  rw [← h3]; exact h2

example := n2_4 A3 pd3 4 (![1, 1, 1]) (by rw [nn3]; norm_num) (by rw [p3_3.2.1, sm3, en3]; norm_num)

/-- Naloga 2, definitnost (⇐).
trditev: UNI-UMFS-LA/kvadratne-forme#n2-5
besedilo: »Definitnost (⇐): z $x = Qu$ je $q = \sum \lambda_i u_i^2$. Za $x \ne 0$ je tudi $u = Q^T x \ne 0$, zato je vsaj en $u_i \ne 0$; vsota nenegativnih členov, od katerih je vsaj eden pozitiven, je pozitivna.« -/
theorem n2_5 {n : ℕ} (Q A : Matrix (Fin n) (Fin n) ℝ) (d x u : Fin n → ℝ) (hQ : Qᵀ * Q = 1) (hA : A = Q * diagonal d * Qᵀ)
    (hd : ∀ i, 0 < d i) (hu : x = Q *ᵥ u) (hx : x ≠ 0) :
    forma A x = ∑ i, d i * u i ^ 2 ∧ u = Qᵀ *ᵥ x ∧ u ≠ 0 ∧ (∃ i, u i ≠ 0) ∧ 0 < forma A x := by
  have e : u = Qᵀ *ᵥ x := by rw [hu, Matrix.mulVec_mulVec, hQ, Matrix.one_mulVec]
  have h0 : u ≠ 0 := fun h => hx (by rw [hu, h, Matrix.mulVec_zero])
  have hA' : Aᵀ = A := by
    rw [hA]; simp only [Matrix.transpose_mul, Matrix.transpose_transpose, Matrix.diagonal_transpose, Matrix.mul_assoc]
  have hf : forma A x = ∑ i, d i * u i ^ 2 := by rw [glavne hA, ← e]
  obtain ⟨i, hi⟩ := Function.ne_iff.1 h0
  refine ⟨hf, e, h0, ⟨i, hi⟩, ?_⟩
  rw [hf]
  refine Finset.sum_pos' (fun j _ => mul_nonneg (hd j).le (sq_nonneg _)) ⟨i, Finset.mem_univ i, mul_pos (hd i) ?_⟩
  exact lt_of_le_of_ne (sq_nonneg _) (pow_ne_zero 2 hi).symm

example := n2_5 (1 : Matrix (Fin 2) (Fin 2) ℝ) 1 1 1 1 (by simp) (by simp) (by simp) (by simp) one_ne_zero

/-! ## Preveri se -/

/-- Forma 2x² + 2xy + y² je pozitivno definitna.
trditev: UNI-UMFS-LA/kvadratne-forme#kviz-1a
besedilo: »$\Delta_1 = 2 > 0$ in $\Delta_2 = 2 - 1 = 1 > 0$: pozitivno definitna.« -/
theorem kviz_1a : (∀ x y : ℝ, 2 * x ^ 2 + 2 * x * y + y ^ 2 = forma !![2, 1; 1, 1] ![x, y]) ∧ (2 : ℝ) > 0 ∧
    (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℝ).det = 2 - 1 ∧ (2 : ℝ) - 1 = 1 ∧ (1 : ℝ) > 0 ∧ PD !![2, 1; 1, 1] := by
  refine ⟨fun x y => by rw [f2]; ring, by norm_num, by rw [Matrix.det_fin_two_of]; norm_num, by norm_num, by norm_num, by rw [syl2]; norm_num⟩

/-- Forma x² + 4xy + y² ni pozitivno definitna.
trditev: UNI-UMFS-LA/kvadratne-forme#kviz-1
besedilo: »Za $x^2 + 4xy + y^2$ je $\Delta_2 = 1 - 4 = -3 < 0$, npr. $q(1, -1) = -2$.« -/
theorem kviz_1 : (∀ x y : ℝ, x ^ 2 + 4 * x * y + y ^ 2 = forma !![1, 2; 2, 1] ![x, y]) ∧
    (!![1, 2; 2, 1] : Matrix (Fin 2) (Fin 2) ℝ).det = 1 - 4 ∧ (1 : ℝ) - 4 = -3 ∧ (-3 : ℝ) < 0 ∧ forma !![1, 2; 2, 1] ![1, -1] = -2 := by
  refine ⟨napaka_diagonala.1, by rw [Matrix.det_fin_two_of]; norm_num, by norm_num, by norm_num, napaka_diagonala.2.1⟩

/-- Nerazpolovljen mešani koeficient da 12xy.
trditev: UNI-UMFS-LA/kvadratne-forme#kviz-2a
besedilo: »Mešani koeficient ni razpolovljen: ta matrika da $12xy$.« -/
theorem kviz_2a (x y : ℝ) : forma !![4, 6; 6, -1] ![x, y] = 4 * x ^ 2 + 12 * x * y - y ^ 2 ∧
    4 * x ^ 2 + 6 * x * y - y ^ 2 = forma !![4, 3; 3, -1] ![x, y] := by rw [f2, f2]; constructor <;> ring

/-- Krivulja xᵀAx = 1 pri pozitivnih lastnih vrednostih.
trditev: UNI-UMFS-LA/kvadratne-forme#kviz-3
besedilo: »V glavnih oseh $\lambda_1 u_1^2 + \lambda_2 u_2^2 = 1$ z $\lambda_i > 0$, torej elipsa s polosema $1/\sqrt{\lambda_i}$.« -/
theorem kviz_3 (l1 l2 u v : ℝ) (h1 : 0 < l1) (h2 : 0 < l2) :
    l1 * u ^ 2 + l2 * v ^ 2 = 1 ↔ (u / (1 / √l1)) ^ 2 + (v / (1 / √l2)) ^ 2 = 1 := by
  rw [div_pow, kor l1 h1, div_pow, kor l2 h2]; field_simp

example := kviz_3 1 1 1 0 one_pos one_pos

/-- Prvi element matrike (−2, 1; 1, −3).
trditev: UNI-UMFS-LA/kvadratne-forme#kviz-4a
besedilo: »$\Delta_1 = a_{11} = -2$ je pravilno izračunan.« -/
theorem kviz_4a : (!![-2, 1; 1, -3] : Matrix (Fin 2) (Fin 2) ℝ) 0 0 = -2 ∧
    (!![(!![-2, 1; 1, -3] : Matrix (Fin 2) (Fin 2) ℝ) 0 0] : Matrix (Fin 1) (Fin 1) ℝ).det = -2 := by
  constructor
  · rfl
  · rw [Matrix.det_fin_one]; rfl

/-- Determinanta matrike (−2, 1; 1, −3).
trditev: UNI-UMFS-LA/kvadratne-forme#kviz-4b
besedilo: »$(-2)(-3) - 1 \cdot 1 = 5$ je pravilno.« -/
theorem kviz_4b : (!![-2, 1; 1, -3] : Matrix (Fin 2) (Fin 2) ℝ).det = (-2) * (-3) - 1 * 1 ∧ (-2 : ℝ) * (-3) - 1 * 1 = 5 := by
  rw [Matrix.det_fin_two_of]; norm_num

/-- Matrika (−2, 1; 1, −3) je negativno definitna.
trditev: UNI-UMFS-LA/kvadratne-forme#kviz-4
besedilo: »Pri negativni definitnosti se predznaki izmenjujejo: $\Delta_1 < 0$, $\Delta_2 > 0$. Matrika je negativno definitna (lastni vrednosti sta $\tfrac{-5 \pm \sqrt{5}}{2}$, obe negativni).« -/
theorem kviz_4 : (∀ a b c : ℝ, ND !![a, b; b, c] ↔ a < 0 ∧ 0 < a * c - b ^ 2) ∧ ND !![-2, 1; 1, -3] ∧
    (∀ l, LV !![-2, 1; 1, -3] l ↔ l = (-5 + √5) / 2 ∨ l = (-5 - √5) / 2) ∧ (-5 + √5) / 2 < 0 ∧ (-5 - √5) / 2 < 0 := by
  have h : √(5 : ℝ) ^ 2 = 5 := Real.sq_sqrt (by norm_num)
  have h1 : √(5 : ℝ) < 3 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have h2 := Real.sqrt_nonneg (5 : ℝ)
  refine ⟨nd2, by rw [nd2]; norm_num, fun l => lv2 _ _ _ _ _ _ (by ring) (by linear_combination (-1 / 4 : ℝ) * h) l, ?_, ?_⟩ <;> linarith

/-- Standardna deviacija v smeri največje variabilnosti.
trditev: UNI-UMFS-LA/kvadratne-forme#kviz-5
besedilo: »$\sigma = \sqrt{\lambda_{max}} = \sqrt{11} \approx 3{,}3\,\mathrm{m/s}$.« -/
theorem kviz_5 : (∀ u v : ℝ, u ^ 2 + v ^ 2 = 1 → √(forma !![9, 4; 4, 3] ![u, v]) ≤ √11) ∧
    √(forma !![9, 4; 4, 3] ((1 / √5) • ![2, 1])) = √11 ∧ |√(11 : ℝ) - 3.3| < 0.05 :=
  ⟨fun u v h => Real.sqrt_le_sqrt (p2_5.1 u v h), by rw [p2_5.2.1], kor11⟩

example := kviz_5.1 1 0 (by norm_num)

end Evklid.Lekcije.UNI_UMFS_LA.KvadratneForme
