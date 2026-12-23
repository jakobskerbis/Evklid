/-
vir: content/lessons/UNI-UPFAMNIT-ALG1/cramerjevo-pravilo.md
sha256: 2903eccc2d7a83322214ca50cae2d4bd8467013be29ec8aae3981827b6e7539c
Model: sistem je `A *ᵥ x = b` nad ℝ, matrika `A_i` je `A.updateCol i b`, stolpec je `A.col j`, `adj A` je `A.adjugate`.
»Natanko ena rešitev« je `∃!`, »neskončno rešitev« je neskončna množica rešitev. Ploščina paralelograma je predznačena
ploščina, tj. determinanta stolpcev. Enote (€, kg, ure, ločne minute) so izpuščene.
Ni v Leanu: Gaussova eliminacija kot postopek (tudi vrstica tabele »ko je det A = 0« in nasvet, da eliminacija odloči; odločanje
pri det A = 0 z rangi A in [A | b] je dokazano v `Evklid.Lekcije.UNI_UPFAMNIT_ALG1.RangInInverznaMatrika.kronecker_capelli`),
cena računanja in primerjava metod, zgodbe (planetarij, sateliti, asteroid kot opis), grafika in Wronskega determinanta
kot opis uporabe, risbe, vrstice, ki naštevajo, kaj znati za izpit.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_UPFAMNIT_ALG1.CramerjevoPravilo

open Matrix

/-! ## Splošna teorija -/

/-- Pomožno: det A_i = x_i det A za vsako rešitev.
pomozno -/
theorem kljuc {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (b x : Fin n → ℝ) (h : A *ᵥ x = b) (i : Fin n) :
    (A.updateCol i b).det = x i * A.det := by
  rw [← Matrix.cramer_apply, Matrix.cramer_eq_adjugate_mulVec, ← h, Matrix.mulVec_mulVec, Matrix.adjugate_mul,
    Matrix.smul_mulVec, Matrix.one_mulVec, Pi.smul_apply, smul_eq_mul, mul_comm]

/-- Pomožno: rešitev z inverzom.
pomozno -/
theorem inverz_resitev {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : A.det ≠ 0) (b x : Fin n → ℝ) :
    A *ᵥ x = b ↔ x = A⁻¹ *ᵥ b := by
  have hu : IsUnit A.det := isUnit_iff_ne_zero.mpr h
  exact ⟨fun e => by rw [← e, Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul A hu, Matrix.one_mulVec],
    fun e => by rw [e, Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv A hu, Matrix.one_mulVec]⟩

/-- Pomožno: natanko ena rešitev.
pomozno -/
theorem ena {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : A.det ≠ 0) (b : Fin n → ℝ) : ∃! x, A *ᵥ x = b :=
  ⟨A⁻¹ *ᵥ b, (inverz_resitev A h b _).mpr rfl, fun y hy => (inverz_resitev A h b y).mp hy⟩

/-- Pomožno: Cramerjevo pravilo kot ekvivalenca.
pomozno -/
theorem cramer_iff {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : A.det ≠ 0) (b x : Fin n → ℝ) :
    A *ᵥ x = b ↔ ∀ i, x i = (A.updateCol i b).det / A.det := by
  constructor
  · intro e i; rw [eq_div_iff h, kljuc A b x e i]
  · intro e
    obtain ⟨y, hy, -⟩ := ena A h b
    have : x = y := by
      funext i; rw [e i, div_eq_iff h, kljuc A b y hy i]
    rw [this]; exact hy

/-- Pomožno: pri det A = 0 rešitev ni ali jih je neskončno, nikoli natanko ena.
pomozno -/
theorem singularen {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : A.det = 0) (b : Fin n → ℝ) :
    ((¬ ∃ x, A *ᵥ x = b) ∨ {x | A *ᵥ x = b}.Infinite) ∧ ¬ ∃! x, A *ᵥ x = b := by
  obtain ⟨z, hz, hAz⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h
  have key : (¬ ∃ x, A *ᵥ x = b) ∨ {x | A *ᵥ x = b}.Infinite := by
    by_cases hx : ∃ x, A *ᵥ x = b
    · right
      obtain ⟨p, hp⟩ := hx
      refine Set.infinite_of_injective_forall_mem (f := fun t : ℝ => p + t • z) ?_ fun t => ?_
      · intro s t hst
        have : s • z = t • z := add_left_cancel hst
        exact smul_left_injective ℝ hz this
      · change A *ᵥ (p + t • z) = b
        rw [Matrix.mulVec_add, Matrix.mulVec_smul, hAz, smul_zero, add_zero, hp]
    · exact Or.inl hx
  refine ⟨key, fun hu => ?_⟩
  rcases key with k | k
  · exact k hu.exists
  · obtain ⟨p, -, hp⟩ := hu
    exact k ((Set.finite_singleton p).subset fun y hy => hp y hy)

/-- Pomožno: stolpčna oblika produkta.
pomozno -/
theorem stolpci {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (x : Fin n → ℝ) : A *ᵥ x = ∑ j, x j • A.col j := by
  ext i
  simp [Matrix.mulVec, dotProduct, Matrix.col, Finset.sum_apply, mul_comm]

/-- Pomožno: linearnost determinante v i-tem stolpcu.
pomozno -/
theorem linearnost {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (x : Fin n → ℝ) (i : Fin n) :
    (A.updateCol i (∑ j, x j • A.col j)).det = ∑ j, x j * (A.updateCol i (A.col j)).det := by
  simp only [← Matrix.cramer_apply, map_sum, map_smul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul]

/-- Pomožno: dva enaka stolpca.
pomozno -/
theorem enaka_stolpca {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) {i j : Fin n} (h : j ≠ i) :
    (A.updateCol i (A.col j)).det = 0 := by
  refine Matrix.det_zero_of_column_eq h fun k => ?_
  simp [h, Matrix.col]

/-- Pomožno: zamenjava stolpca v matriki 2 × 2.
pomozno -/
theorem zam2 (a b c d p q : ℝ) : (!![a, b; c, d]).updateCol 0 ![p, q] = !![p, b; q, d] ∧
    (!![a, b; c, d]).updateCol 1 ![p, q] = !![a, p; c, q] := by
  constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;> simp

/-- Pomožno: zamenjava stolpca v matriki 3 × 3.
pomozno -/
theorem zam3 (a b c d e f g h k p q r : ℝ) :
    (!![a, b, c; d, e, f; g, h, k]).updateCol 0 ![p, q, r] = !![p, b, c; q, e, f; r, h, k] ∧
    (!![a, b, c; d, e, f; g, h, k]).updateCol 1 ![p, q, r] = !![a, p, c; d, q, f; g, r, k] ∧
    (!![a, b, c; d, e, f; g, h, k]).updateCol 2 ![p, q, r] = !![a, b, p; d, e, q; g, h, r] := by
  refine ⟨?_, ?_, ?_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;> simp

/-- Pomožno: sistem 2 × 2 po enačbah.
pomozno -/
theorem sis2 (a b c d p q x y : ℝ) : !![a, b; c, d] *ᵥ ![x, y] = ![p, q] ↔ (a * x + b * y = p ∧ c * x + d * y = q) := by
  simp only [funext_iff, Fin.forall_fin_two, Matrix.mulVec, dotProduct, Fin.sum_univ_two]
  simp

/-- Pomožno: sistem 3 × 3 po enačbah.
pomozno -/
theorem sis3 (a b c d e f g h k p q r x y z : ℝ) : !![a, b, c; d, e, f; g, h, k] *ᵥ ![x, y, z] = ![p, q, r] ↔
    (a * x + b * y + c * z = p ∧ d * x + e * y + f * z = q ∧ g * x + h * y + k * z = r) := by
  simp only [funext_iff, Fin.forall_fin_succ, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
  simp

/-- Pomožno: vsak vektor iz ℝ³ je oblike ![x, y, z].
pomozno -/
theorem vek3 (v : Fin 3 → ℝ) : v = ![v 0, v 1, v 2] := by ext i; fin_cases i <;> rfl

/-! ## Razlaga -/

/-- Planetarij: cena vstopnic.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#planetarij-ceni
besedilo: »študentska vstopnica stane $\dfrac{40}{10} = 4$ €« -/
theorem planetarij_ceni (x y : ℝ) : ((3 * x + 2 * y = 27 ∧ x + 4 * y = 34) ↔ (x = 40 / 10 ∧ y = 75 / 10)) ∧
    (40 / 10 : ℝ) = 4 ∧ (75 / 10 : ℝ) = 7.5 := by
  refine ⟨⟨fun ⟨h, k⟩ => ⟨by linarith, by linarith⟩, ?_⟩, by norm_num, by norm_num⟩
  rintro ⟨rfl, rfl⟩; norm_num

/-- Matrični zapis sistema.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#zapis
besedilo: »Sistem $n$ enačb z $n$ neznankami zapišemo matrično kot $A\vec{x} = \vec{b}$. Tu je $A$ kvadratna matrika koeficientov, $\vec{x}$ stolpec neznank in $\vec{b}$ stolpec desnih strani.« -/
theorem zapis {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (x b : Fin n → ℝ) :
    A *ᵥ x = b ↔ ∀ i, ∑ j, A i j * x j = b i := funext_iff

/-- Tabela: kaj dasta inverz in Cramer.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#tabela-kaj
besedilo: »$\vec{x} = A^{-1}\vec{b}$ | vsak $x_i$ posebej, s formulo« -/
theorem tabela_kaj {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : A.det ≠ 0) (b x : Fin n → ℝ) :
    (A *ᵥ x = b ↔ x = A⁻¹ *ᵥ b) ∧ (A *ᵥ x = b ↔ ∀ i, x i = (A.updateCol i b).det / A.det) :=
  ⟨inverz_resitev A h b x, cramer_iff A h b x⟩

example := tabela_kaj (1 : Matrix (Fin 2) (Fin 2) ℝ) (by simp) 0 0

/-- Tabela: za katere A delujeta inverz in Cramer.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#tabela-pogoj
besedilo: »kvadratne, $\det A \neq 0$ | kvadratne, $\det A \neq 0$« -/
theorem tabela_pogoj {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : (IsUnit A ↔ A.det ≠ 0) ∧
    ((∀ b, ∃! x, A *ᵥ x = b) ↔ A.det ≠ 0) ∧
    (A.det ≠ 0 → ∀ b x, A *ᵥ x = b ↔ ∀ i, x i = (A.updateCol i b).det / A.det) :=
  ⟨by rw [Matrix.isUnit_iff_isUnit_det, isUnit_iff_ne_zero],
    ⟨fun h h0 => (singularen A h0 0).2 (h 0), fun h => ena A h⟩, cramer_iff A⟩

example := (tabela_pogoj (1 : Matrix (Fin 2) (Fin 2) ℝ)).2.2 (by simp)

/-- Splošni sistem 2 × 2 je sistem z matriko A.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#sistem-2
besedilo: »$$a_{11}x_1 + a_{12}x_2 = b_1, \qquad a_{21}x_1 + a_{22}x_2 = b_2.$$« -/
theorem sistem_2 (a11 a12 a21 a22 b1 b2 x1 x2 : ℝ) :
    (a11 * x1 + a12 * x2 = b1 ∧ a21 * x1 + a22 * x2 = b2) ↔ !![a11, a12; a21, a22] *ᵥ ![x1, x2] = ![b1, b2] :=
  (sis2 _ _ _ _ _ _ _ _).symm

/-- Izločanje x₂.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#izlocanje
besedilo: »$$(a_{11}a_{22} - a_{12}a_{21})\,x_1 = b_1 a_{22} - a_{12} b_2.$$« -/
theorem izlocanje (a11 a12 a21 a22 b1 b2 x1 x2 : ℝ) (h : a11 * x1 + a12 * x2 = b1) (k : a21 * x1 + a22 * x2 = b2) :
    (a11 * a22 - a12 * a21) * x1 = b1 * a22 - a12 * b2 := by
  linear_combination a22 * h - a12 * k

example := izlocanje 1 0 0 1 2 3 2 3 (by norm_num) (by norm_num)

/-- Desna stran je determinanta.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#desna-stran
besedilo: »$$b_1 a_{22} - a_{12} b_2 = \begin{vmatrix} b_1 & a_{12} \\ b_2 & a_{22} \end{vmatrix}.$$« -/
theorem desna_stran (a12 a22 b1 b2 : ℝ) : b1 * a22 - a12 * b2 = det !![b1, a12; b2, a22] := by
  simp [Matrix.det_fin_two]

/-- Pravilo: natanko ena rešitev.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#pravilo-ena
besedilo: »**3. Pravilo.** Z $A_i$ označimo matriko $A$, v kateri $i$-ti stolpec zamenjamo z $\vec{b}$. Če je $A$ kvadratna in $\det A \neq 0$, ima sistem natanko eno rešitev in velja« -/
theorem pravilo_ena {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : A.det ≠ 0) (b : Fin n → ℝ) :
    (∀ i k j, (A.updateCol i b) k j = if j = i then b k else A k j) ∧ (∃! x, A *ᵥ x = b) ∧
      ∀ x, A *ᵥ x = b → ∀ i, x i = (A.updateCol i b).det / A.det :=
  ⟨fun _ _ _ => Matrix.updateCol_apply, ena A h b, fun x => (cramer_iff A h b x).mp⟩

example := pravilo_ena (1 : Matrix (Fin 2) (Fin 2) ℝ) (by simp) 0

/-- Cramerjevo pravilo.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#pravilo
besedilo: »$$x_i = \frac{\det A_i}{\det A}, \qquad i = 1, \ldots, n.$$« -/
theorem pravilo {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : A.det ≠ 0) (b x : Fin n → ℝ) (hx : A *ᵥ x = b) :
    ∀ i, x i = (A.updateCol i b).det / A.det := (cramer_iff A h b x).mp hx

example := pravilo (1 : Matrix (Fin 2) (Fin 2) ℝ) (by simp) 0 0 (by simp)

/-- Planetarij, determinante.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#planetarij-det
besedilo: »Pri planetariju je $\det A = 3 \cdot 4 - 2 \cdot 1 = 10$, $\det A_1 = 27 \cdot 4 - 2 \cdot 34 = 40$ in $\det A_2 = 3 \cdot 34 - 27 \cdot 1 = 75$.« -/
theorem planetarij_det : det !![3, 2; 1, (4 : ℝ)] = 3 * 4 - 2 * 1 ∧ (3 * 4 - 2 * 1 : ℝ) = 10 ∧
    det ((!![3, 2; 1, (4 : ℝ)]).updateCol 0 ![27, 34]) = 27 * 4 - 2 * 34 ∧ (27 * 4 - 2 * 34 : ℝ) = 40 ∧
    det ((!![3, 2; 1, (4 : ℝ)]).updateCol 1 ![27, 34]) = 3 * 34 - 27 * 1 ∧ (3 * 34 - 27 * 1 : ℝ) = 75 := by
  rw [(zam2 _ _ _ _ _ _).1, (zam2 _ _ _ _ _ _).2]
  simp only [Matrix.det_fin_two_of]; norm_num

/-- Homogeni sistem.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#homogeni
besedilo: »Vsaka $A_i$ ima stolpec samih ničel, zato je $\det A_i = 0$. Sledi $x_1 = x_2 = x_3 = 0$: ker je $\det A \neq 0$, ima homogen sistem le trivialno rešitev.« -/
theorem homogeni (A : Matrix (Fin 3) (Fin 3) ℝ) (h : A.det ≠ 0) (x : Fin 3 → ℝ) :
    (∀ i k, (A.updateCol i 0) k i = 0) ∧ (∀ i, (A.updateCol i 0).det = 0) ∧
      (A *ᵥ x = 0 ↔ (x 0 = 0 ∧ x 1 = 0 ∧ x 2 = 0)) := by
  have h2 : ∀ i, (A.updateCol i 0).det = 0 := fun i =>
    Matrix.det_eq_zero_of_column_eq_zero i fun k => by simp
  refine ⟨fun i k => by simp, h2, ?_⟩
  rw [cramer_iff A h 0 x]
  simp [h2, Fin.forall_fin_succ]

example := homogeni (Matrix.diagonal ![5, 1, 1]) (by simp [Matrix.det_diagonal, Fin.prod_univ_three]) 0

/-- Desna stran je kombinacija stolpcev.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#kombinacija
besedilo: »$$\vec{b} = x_1\vec{a}_1 + x_2\vec{a}_2 + \cdots + x_n\vec{a}_n.$$« -/
theorem kombinacija {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (x b : Fin n → ℝ) :
    A *ᵥ x = b ↔ b = ∑ j, x j • A.col j := by rw [stolpci, eq_comm]

/-- Pomožno: neničelna determinanta, neodvisni stolpci, poln rang.
pomozno -/
theorem neodvisni {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) :
    (A.det ≠ 0 ↔ LinearIndependent ℝ A.col) ∧ (A.det ≠ 0 ↔ A.rank = n) := by
  have h1 : A.det ≠ 0 ↔ LinearIndependent ℝ A.col := by
    rw [Matrix.linearIndependent_col_iff_isUnit, Matrix.isUnit_iff_isUnit_det, isUnit_iff_ne_zero]
  refine ⟨h1, h1.trans ?_⟩
  rw [Matrix.rank_eq_finrank_span_cols, linearIndependent_iff_card_eq_finrank_span, Fintype.card_fin, Set.finrank,
    eq_comm]

/-- Neničelna determinanta pomeni neodvisne stolpce in enoličen zapis.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#stolpci-neodvisni
besedilo: »Pogoj $\det A \neq 0$ pomeni, da so stolpci linearno neodvisni (rang $A$ je $n$). Takrat je zapis $\vec{b}$ z njimi en sam.« -/
theorem stolpci_neodvisni {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) :
    (A.det ≠ 0 ↔ LinearIndependent ℝ A.col) ∧ (A.det ≠ 0 ↔ A.rank = n) ∧
      (A.det ≠ 0 → ∀ b : Fin n → ℝ, ∃! x : Fin n → ℝ, b = ∑ j, x j • A.col j) := by
  refine ⟨(neodvisni A).1, (neodvisni A).2, fun h b => ?_⟩
  simp only [← kombinacija]; exact ena A h b

example := (stolpci_neodvisni (1 : Matrix (Fin 2) (Fin 2) ℝ)).2.2 (by simp)

/-- Ko je determinanta nič.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#det-nic
besedilo: »Sistem tedaj bodisi nima rešitve bodisi jih ima neskončno.« -/
theorem det_nic {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : A.det = 0) (b : Fin n → ℝ) :
    (¬ ∃ x, A *ᵥ x = b) ∨ {x | A *ᵥ x = b}.Infinite := (singularen A h b).1

example := det_nic (0 : Matrix (Fin 2) (Fin 2) ℝ) (by simp) 0

/-- Množenje vseh enačb z 2.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#mnozenje-z-2
besedilo: »Obe determinanti se pomnožita z $2^3 = 8$, saj se vsaka od treh vrstic pomnoži z $2$. Količnik ostane enak, zato je rešitev ista. Tako mora biti, saj pomnožene enačbe opisujejo isti sistem.« -/
theorem mnozenje_z_2 (A : Matrix (Fin 3) (Fin 3) ℝ) (b : Fin 3 → ℝ) :
    ((2 : ℝ) • A).det = 2 ^ 3 * A.det ∧ (∀ i, (((2 : ℝ) • A).updateCol i ((2 : ℝ) • b)).det = 2 ^ 3 * (A.updateCol i b).det) ∧
      (2 ^ 3 : ℝ) = 8 ∧
      (∀ i, (((2 : ℝ) • A).updateCol i ((2 : ℝ) • b)).det / ((2 : ℝ) • A).det = (A.updateCol i b).det / A.det) ∧
      ∀ x, ((2 : ℝ) • A) *ᵥ x = (2 : ℝ) • b ↔ A *ᵥ x = b := by
  have h1 : ((2 : ℝ) • A).det = 2 ^ 3 * A.det := by rw [Matrix.det_smul, Fintype.card_fin]
  have h2 : ∀ i, (((2 : ℝ) • A).updateCol i ((2 : ℝ) • b)).det = 2 ^ 3 * (A.updateCol i b).det := by
    intro i
    have : ((2 : ℝ) • A).updateCol i ((2 : ℝ) • b) = (2 : ℝ) • A.updateCol i b := by
      ext k j
      by_cases h : j = i <;> simp [h]
    rw [this, Matrix.det_smul, Fintype.card_fin]
  refine ⟨h1, h2, by norm_num, fun i => ?_, fun x => ?_⟩
  · rw [h1, h2, mul_div_mul_left _ _ (by norm_num)]
  · rw [Matrix.smul_mulVec]
    exact ⟨fun h => smul_right_injective _ (two_ne_zero (α := ℝ)) h, fun h => by rw [h]⟩

/-! ## Primer 1 -/

/-- Pravilo za dve enačbi.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#formula-2
besedilo: »$x = \dfrac{\det A_1}{\det A}$, $y = \dfrac{\det A_2}{\det A}$« -/
theorem formula_2 (A : Matrix (Fin 2) (Fin 2) ℝ) (h : A.det ≠ 0) (b : Fin 2 → ℝ) (x y : ℝ) :
    A *ᵥ ![x, y] = b ↔ (x = (A.updateCol 0 b).det / A.det ∧ y = (A.updateCol 1 b).det / A.det) := by
  rw [cramer_iff A h]; simp [Fin.forall_fin_succ]

example := formula_2 (1 : Matrix (Fin 2) (Fin 2) ℝ) (by simp) 0 0 0

/-- Matrika iz Primera 1. -/
def P1 : Matrix (Fin 2) (Fin 2) ℝ := !![3, -2; 1, 4]

/-- Primer 1, det A.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#primer-1-det
besedilo: »$\det A = 3 \cdot 4 - (-2) \cdot 1 = 14$. Ni nič, zato pravilo smemo uporabiti.« -/
theorem primer1_det : P1.det = 3 * 4 - (-2) * 1 ∧ (3 * 4 - (-2) * 1 : ℝ) = 14 ∧ P1.det ≠ 0 := by
  rw [P1, Matrix.det_fin_two_of]; norm_num

/-- Primer 1, det A₁.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#primer-1-det-1
besedilo: »Prvi stolpec zamenjamo z $\vec{b}$: $\det A_1 = 4 \cdot 4 - (-2) \cdot 13 = 42$.« -/
theorem primer1_det1 : P1.updateCol 0 ![4, 13] = !![4, -2; 13, 4] ∧
    (P1.updateCol 0 ![4, 13]).det = 4 * 4 - (-2) * 13 ∧ (4 * 4 - (-2) * 13 : ℝ) = 42 := by
  rw [P1, (zam2 _ _ _ _ _ _).1, Matrix.det_fin_two_of]; norm_num

/-- Primer 1, det A₂.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#primer-1-det-2
besedilo: »Drugi stolpec zamenjamo z $\vec{b}$: $\det A_2 = 3 \cdot 13 - 4 \cdot 1 = 35$.« -/
theorem primer1_det2 : P1.updateCol 1 ![4, 13] = !![3, 4; 1, 13] ∧
    (P1.updateCol 1 ![4, 13]).det = 3 * 13 - 4 * 1 ∧ (3 * 13 - 4 * 1 : ℝ) = 35 := by
  rw [P1, (zam2 _ _ _ _ _ _).2, Matrix.det_fin_two_of]; norm_num

/-- Primer 1, količnika.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#primer-1-kolicnika
besedilo: »$x = \dfrac{42}{14} = 3$ in $y = \dfrac{35}{14} = 2{,}5$.« -/
theorem primer1_kolicnika : (P1.updateCol 0 ![4, 13]).det / P1.det = 42 / 14 ∧ (42 / 14 : ℝ) = 3 ∧
    (P1.updateCol 1 ![4, 13]).det / P1.det = 35 / 14 ∧ (35 / 14 : ℝ) = 2.5 := by
  rw [primer1_det1.2.1, primer1_det2.2.1, primer1_det.1]; norm_num

/-- Primer 1, preizkus.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#primer-1-preizkus
besedilo: »$3 + 4 \cdot 2{,}5 = 13$« -/
theorem primer1_preizkus : (3 + 4 * 2.5 : ℝ) = 13 := by norm_num

/-- Primer 1, odgovor.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#primer-1-odgovor
besedilo: »Odgovor: rešitev je $x = 3$, $y = 2{,}5$.« -/
theorem primer1_odgovor (x y : ℝ) : (3 * x - 2 * y = 4 ∧ x + 4 * y = 13) ↔ (x = 3 ∧ y = 2.5) := by
  constructor
  · rintro ⟨h, k⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-! ## Primer 2 -/

/-- Pravilo za tri enačbe in razvoj po prvi vrstici.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#formula-3
besedilo: »$x = \dfrac{\det A_1}{\det A}$, $y = \dfrac{\det A_2}{\det A}$, $z = \dfrac{\det A_3}{\det A}$, determinante $3 \times 3$ razvijemo po prvi vrstici« -/
theorem formula_3 (A : Matrix (Fin 3) (Fin 3) ℝ) (h : A.det ≠ 0) (b : Fin 3 → ℝ) (x y z : ℝ) :
    (A *ᵥ ![x, y, z] = b ↔ (x = (A.updateCol 0 b).det / A.det ∧ y = (A.updateCol 1 b).det / A.det ∧
      z = (A.updateCol 2 b).det / A.det)) ∧
    ∀ M : Matrix (Fin 3) (Fin 3) ℝ, M.det = M 0 0 * (M 1 1 * M 2 2 - M 1 2 * M 2 1) -
      M 0 1 * (M 1 0 * M 2 2 - M 1 2 * M 2 0) + M 0 2 * (M 1 0 * M 2 1 - M 1 1 * M 2 0) := by
  refine ⟨?_, fun M => by rw [Matrix.det_fin_three]; ring⟩
  rw [cramer_iff A h]; simp [Fin.forall_fin_succ]

example := formula_3 (1 : Matrix (Fin 3) (Fin 3) ℝ) (by simp) 0 0 0 0

/-- Matrika iz Primera 2. -/
def P2 : Matrix (Fin 3) (Fin 3) ℝ := !![2, 1, 1; 1, 3, 2; 3, 1, 2]

/-- Primer 2, det A.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#primer-2-det
besedilo: »$\det A = \begin{vmatrix} 2 & 1 & 1 \\ 1 & 3 & 2 \\ 3 & 1 & 2 \end{vmatrix} = 2 \cdot 4 - 1 \cdot (-4) + 1 \cdot (-8) = 4$. Je različna od nič, zato je rešitev ena sama.« -/
theorem primer2_det : P2.det = 2 * 4 - 1 * (-4) + 1 * (-8) ∧ (2 * 4 - 1 * (-4) + 1 * (-8) : ℝ) = 4 ∧ P2.det ≠ 0 ∧
    ∀ b, ∃! x, P2 *ᵥ x = b := by
  have h : P2.det = 4 := by rw [P2]; simp [Matrix.det_fin_three]; norm_num
  refine ⟨by rw [h]; norm_num, by norm_num, by rw [h]; norm_num, ena P2 (by rw [h]; norm_num)⟩

/-- Primer 2, det A₁.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#primer-2-det-1
besedilo: »$\det A_1 = \begin{vmatrix} 8 & 1 & 1 \\ 15 & 3 & 2 \\ 13 & 1 & 2 \end{vmatrix} = 8 \cdot 4 - 1 \cdot 4 + 1 \cdot (-24) = 4$.« -/
theorem primer2_det1 : P2.updateCol 0 ![8, 15, 13] = !![8, 1, 1; 15, 3, 2; 13, 1, 2] ∧
    det !![8, 1, 1; 15, 3, 2; 13, 1, (2 : ℝ)] = 8 * 4 - 1 * 4 + 1 * (-24) ∧ (8 * 4 - 1 * 4 + 1 * (-24) : ℝ) = 4 := by
  refine ⟨by rw [P2, (zam3 _ _ _ _ _ _ _ _ _ _ _ _).1], ?_, by norm_num⟩
  simp [Matrix.det_fin_three]; norm_num

/-- Primer 2, det A₂.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#primer-2-det-2
besedilo: »$\det A_2 = \begin{vmatrix} 2 & 8 & 1 \\ 1 & 15 & 2 \\ 3 & 13 & 2 \end{vmatrix} = 2 \cdot 4 - 8 \cdot (-4) + 1 \cdot (-32) = 8$.« -/
theorem primer2_det2 : P2.updateCol 1 ![8, 15, 13] = !![2, 8, 1; 1, 15, 2; 3, 13, 2] ∧
    det !![2, 8, 1; 1, 15, 2; 3, 13, (2 : ℝ)] = 2 * 4 - 8 * (-4) + 1 * (-32) ∧
    (2 * 4 - 8 * (-4) + 1 * (-32) : ℝ) = 8 := by
  refine ⟨by rw [P2, (zam3 _ _ _ _ _ _ _ _ _ _ _ _).2.1], ?_, by norm_num⟩
  simp [Matrix.det_fin_three]; norm_num

/-- Primer 2, det A₃.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#primer-2-det-3
besedilo: »$\det A_3 = \begin{vmatrix} 2 & 1 & 8 \\ 1 & 3 & 15 \\ 3 & 1 & 13 \end{vmatrix} = 2 \cdot 24 - 1 \cdot (-32) + 8 \cdot (-8) = 16$.« -/
theorem primer2_det3 : P2.updateCol 2 ![8, 15, 13] = !![2, 1, 8; 1, 3, 15; 3, 1, 13] ∧
    det !![2, 1, 8; 1, 3, 15; 3, 1, (13 : ℝ)] = 2 * 24 - 1 * (-32) + 8 * (-8) ∧
    (2 * 24 - 1 * (-32) + 8 * (-8) : ℝ) = 16 := by
  refine ⟨by rw [P2, (zam3 _ _ _ _ _ _ _ _ _ _ _ _).2.2], ?_, by norm_num⟩
  simp [Matrix.det_fin_three]; norm_num

/-- Primer 2, količniki.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#primer-2-kolicniki
besedilo: »$x = \dfrac{4}{4} = 1$, $y = \dfrac{8}{4} = 2$, $z = \dfrac{16}{4} = 4$.« -/
theorem primer2_kolicniki : (P2.updateCol 0 ![8, 15, 13]).det / P2.det = 4 / 4 ∧ (4 / 4 : ℝ) = 1 ∧
    (P2.updateCol 1 ![8, 15, 13]).det / P2.det = 8 / 4 ∧ (8 / 4 : ℝ) = 2 ∧
    (P2.updateCol 2 ![8, 15, 13]).det / P2.det = 16 / 4 ∧ (16 / 4 : ℝ) = 4 := by
  rw [primer2_det1.1, primer2_det1.2.1, primer2_det2.1, primer2_det2.2.1, primer2_det3.1, primer2_det3.2.1,
    primer2_det.1]
  norm_num

/-- Primer 2, preizkus.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#primer-2-preizkus
besedilo: »$3 \cdot 1 + 2 + 2 \cdot 4 = 13$« -/
theorem primer2_preizkus : (3 * 1 + 2 + 2 * 4 : ℝ) = 13 := by norm_num

/-- Primer 2, odgovor.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#primer-2-odgovor
besedilo: »Odgovor: majhen satelit ima maso $1\,\mathrm{kg}$, srednji $2\,\mathrm{kg}$, velik $4\,\mathrm{kg}$.« -/
theorem primer2_odgovor (x y z : ℝ) : (2 * x + y + z = 8 ∧ x + 3 * y + 2 * z = 15 ∧ 3 * x + y + 2 * z = 13) ↔
    (x = 1 ∧ y = 2 ∧ z = 4) := by
  constructor
  · rintro ⟨h, k, l⟩; refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨rfl, rfl, rfl⟩; norm_num

/-! ## Primer 3 -/

/-- Pogoj za natanko eno rešitev in pravilo.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#formula-pogoj
besedilo: »Natanko ena rešitev $\iff \det A \neq 0$; tedaj $x = \dfrac{\det A_1}{\det A}$, $y = \dfrac{\det A_2}{\det A}$« -/
theorem formula_pogoj (A : Matrix (Fin 2) (Fin 2) ℝ) (b : Fin 2 → ℝ) :
    ((∃! v, A *ᵥ v = b) ↔ A.det ≠ 0) ∧ (A.det ≠ 0 → ∀ x y : ℝ, A *ᵥ ![x, y] = b →
      x = (A.updateCol 0 b).det / A.det ∧ y = (A.updateCol 1 b).det / A.det) :=
  ⟨⟨fun h h0 => (singularen A h0 b).2 h, fun h => ena A h b⟩, fun h x y => (formula_2 A h b x y).mp⟩

example := (formula_pogoj (1 : Matrix (Fin 2) (Fin 2) ℝ) 0).2 (by simp) 0 0 (by simp)

/-- Matrika iz Primera 3. -/
def P3 (a : ℝ) : Matrix (Fin 2) (Fin 2) ℝ := !![a, 1; 1, a]

/-- Primer 3, det A.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#primer-3-det
besedilo: »$\det A = a^2 - 1$. Ta je nič pri $a = 1$ in $a = -1$, zato zahtevamo $a \neq \pm 1$.« -/
theorem primer3_det (a : ℝ) : (P3 a).det = a ^ 2 - 1 ∧ (a ^ 2 - 1 = 0 ↔ (a = 1 ∨ a = -1)) ∧
    ((P3 a).det ≠ 0 ↔ (a ≠ 1 ∧ a ≠ -1)) := by
  have h : (P3 a).det = a ^ 2 - 1 := by rw [P3, Matrix.det_fin_two_of]; ring
  have h2 : a ^ 2 - 1 = 0 ↔ (a = 1 ∨ a = -1) := by
    rw [show a ^ 2 - 1 = (a - 1) * (a + 1) by ring, mul_eq_zero, sub_eq_zero, eq_neg_iff_add_eq_zero]
  refine ⟨h, h2, ?_⟩
  rw [h, ne_eq, h2, not_or]

/-- Primer 3, det A₁ in det A₂.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#primer-3-det-12
besedilo: »$\det A_1 = \begin{vmatrix} 1 & 1 \\ 2 & a \end{vmatrix} = a - 2$ in $\det A_2 = \begin{vmatrix} a & 1 \\ 1 & 2 \end{vmatrix} = 2a - 1$.« -/
theorem primer3_det12 (a : ℝ) : (P3 a).updateCol 0 ![1, 2] = !![1, 1; 2, a] ∧ det !![1, 1; 2, a] = a - 2 ∧
    (P3 a).updateCol 1 ![1, 2] = !![a, 1; 1, 2] ∧ det !![a, 1; 1, 2] = 2 * a - 1 := by
  rw [P3, (zam2 _ _ _ _ _ _).1, (zam2 _ _ _ _ _ _).2, Matrix.det_fin_two_of, Matrix.det_fin_two_of]
  refine ⟨rfl, by ring, rfl, by ring⟩

/-- Primer 3, rešitev s parametrom.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#primer-3-resitev
besedilo: »Za $a \neq \pm 1$: $x = \dfrac{a - 2}{a^2 - 1}$, $y = \dfrac{2a - 1}{a^2 - 1}$.« -/
theorem primer3_resitev (a x y : ℝ) (h1 : a ≠ 1) (h2 : a ≠ -1) : (a * x + y = 1 ∧ x + a * y = 2) ↔
    (x = (a - 2) / (a ^ 2 - 1) ∧ y = (2 * a - 1) / (a ^ 2 - 1)) := by
  have h0 : a ^ 2 - 1 ≠ 0 := by
    have := ((primer3_det a).2.2).mpr ⟨h1, h2⟩
    rwa [(primer3_det a).1] at this
  rw [eq_div_iff h0, eq_div_iff h0]
  constructor
  · rintro ⟨h, k⟩
    exact ⟨by linear_combination a * h - k, by linear_combination a * k - h⟩
  · rintro ⟨h, k⟩
    exact ⟨mul_left_cancel₀ h0 (by linear_combination a * h + k), mul_left_cancel₀ h0 (by linear_combination h + a * k)⟩

example := primer3_resitev 3 0 0 (by norm_num) (by norm_num)

/-- Primer 3, vrednosti pri a = 3.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#primer-3-a3
besedilo: »Pri $a = 3$: $\det A = 8$, $x = \dfrac{1}{8} = 0{,}125$, $y = \dfrac{5}{8} = 0{,}625$.« -/
theorem primer3_a3 : (P3 3).det = 8 ∧ ((3 - 2) / (3 ^ 2 - 1) : ℝ) = 1 / 8 ∧ (1 / 8 : ℝ) = 0.125 ∧
    ((2 * 3 - 1) / (3 ^ 2 - 1) : ℝ) = 5 / 8 ∧ (5 / 8 : ℝ) = 0.625 := by
  rw [(primer3_det 3).1]; norm_num

/-- Primer 3, a = 1 in a = −1.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#primer-3-posebna
besedilo: »Pri $a = 1$ dobimo $x + y = 1$ in $x + y = 2$, kar je protislovje. Pri $a = -1$ dobimo $-x + y = 1$ in $x - y = 2$, spet protislovje.« -/
theorem primer3_posebna (x y : ℝ) : ((1 * x + y = 1 ∧ x + 1 * y = 2) ↔ (x + y = 1 ∧ x + y = 2)) ∧
    ¬ (x + y = 1 ∧ x + y = 2) ∧ (((-1) * x + y = 1 ∧ x + (-1) * y = 2) ↔ (-x + y = 1 ∧ x - y = 2)) ∧
    ¬ (-x + y = 1 ∧ x - y = 2) := by
  refine ⟨by simp, fun ⟨h, k⟩ => by linarith, by simp [sub_eq_add_neg], fun ⟨h, k⟩ => by linarith⟩

/-- Primer 3, odgovor.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#primer-3-odgovor
besedilo: »Odgovor: rešitev je ena sama natanko za $a \neq \pm 1$; pri $a = 3$ je $x = 0{,}125$, $y = 0{,}625$. Pri $a = \pm 1$ rešitve ni.« -/
theorem primer3_odgovor (a : ℝ) : ((∃! p : ℝ × ℝ, a * p.1 + p.2 = 1 ∧ p.1 + a * p.2 = 2) ↔ (a ≠ 1 ∧ a ≠ -1)) ∧
    (∀ x y : ℝ, (3 * x + y = 1 ∧ x + 3 * y = 2) ↔ (x = 0.125 ∧ y = 0.625)) ∧
    (a = 1 ∨ a = -1 → ¬ ∃ p : ℝ × ℝ, a * p.1 + p.2 = 1 ∧ p.1 + a * p.2 = 2) := by
  have hn : a = 1 ∨ a = -1 → ¬ ∃ p : ℝ × ℝ, a * p.1 + p.2 = 1 ∧ p.1 + a * p.2 = 2 := by
    rintro (rfl | rfl) ⟨p, h, k⟩ <;> linarith
  refine ⟨⟨fun h => ?_, fun h => ?_⟩, fun x y => ⟨fun ⟨h, k⟩ => ⟨by linarith, by linarith⟩, ?_⟩, hn⟩
  · rw [← not_or]; exact fun h' => hn h' h.exists
  · refine ⟨((a - 2) / (a ^ 2 - 1), (2 * a - 1) / (a ^ 2 - 1)), (primer3_resitev a _ _ h.1 h.2).mpr ⟨rfl, rfl⟩, ?_⟩
    rintro ⟨x, y⟩ hp
    obtain ⟨h1, h2⟩ := (primer3_resitev a x y h.1 h.2).mp hp
    rw [h1, h2]
  · rintro ⟨rfl, rfl⟩; norm_num

example := (primer3_odgovor 1).2.2 (Or.inl rfl)

/-! ## Primer 4 -/

/-- Matrika iz Primera 4. -/
def P4 : Matrix (Fin 3) (Fin 3) ℝ := !![1, -1, 1; 1, 1, 1; 4, 2, 1]

/-- Primer 4, sistem za parabolo skozi tri točke.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#primer-4-sistem
besedilo: »Vsaka točka da eno enačbo, zato je $A = \begin{pmatrix} 1 & -1 & 1 \\ 1 & 1 & 1 \\ 4 & 2 & 1 \end{pmatrix}$ in $\vec{b} = \begin{pmatrix} 4 \\ 2 \\ 7 \end{pmatrix}$.« -/
theorem primer4_sistem (p q r : ℝ) : ((4 = p * (-1) ^ 2 + q * (-1) + r) ∧ (2 = p * 1 ^ 2 + q * 1 + r) ∧
    (7 = p * 2 ^ 2 + q * 2 + r)) ↔ P4 *ᵥ ![p, q, r] = ![4, 2, 7] := by
  rw [P4, sis3]
  constructor <;> rintro ⟨h, k, l⟩ <;> refine ⟨?_, ?_, ?_⟩ <;> linarith

/-- Primer 4, det A.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#primer-4-det
besedilo: »$\det A = 1 \cdot (-1) - (-1) \cdot (-3) + 1 \cdot (-2) = -6$. Ni nič, parabola je ena sama.« -/
theorem primer4_det : P4.det = 1 * (-1) - (-1) * (-3) + 1 * (-2) ∧ (1 * (-1) - (-1) * (-3) + 1 * (-2) : ℝ) = -6 ∧
    P4.det ≠ 0 ∧ ∃! v, P4 *ᵥ v = ![4, 2, 7] := by
  have h : P4.det = -6 := by rw [P4]; simp [Matrix.det_fin_three]; norm_num
  exact ⟨by rw [h]; norm_num, by norm_num, by rw [h]; norm_num, ena P4 (by rw [h]; norm_num) _⟩

/-- Primer 4, det A₁ in p.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#primer-4-p
besedilo: »$\det A_1 = \begin{vmatrix} 4 & -1 & 1 \\ 2 & 1 & 1 \\ 7 & 2 & 1 \end{vmatrix} = 4 \cdot (-1) + 1 \cdot (-5) + 1 \cdot (-3) = -12$, zato je $p = \dfrac{-12}{-6} = 2$.« -/
theorem primer4_p : P4.updateCol 0 ![4, 2, 7] = !![4, -1, 1; 2, 1, 1; 7, 2, 1] ∧
    det !![4, -1, 1; 2, 1, 1; 7, 2, (1 : ℝ)] = 4 * (-1) + 1 * (-5) + 1 * (-3) ∧
    (4 * (-1) + 1 * (-5) + 1 * (-3) : ℝ) = -12 ∧ (-12 / (-6) : ℝ) = 2 ∧
    ∀ p q r : ℝ, P4 *ᵥ ![p, q, r] = ![4, 2, 7] → p = -12 / (-6) := by
  refine ⟨by rw [P4, (zam3 _ _ _ _ _ _ _ _ _ _ _ _).1], ?_, by norm_num, by norm_num, fun p q r h => ?_⟩
  · simp [Matrix.det_fin_three]; norm_num
  · rw [P4, sis3] at h
    obtain ⟨h, k, l⟩ := h
    linarith

example := primer4_p.2.2.2.2 2 (-1) 1 ((primer4_sistem _ _ _).mp (by norm_num))

/-- Primer 4, formula za eno neznanko.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#primer-4-formula
besedilo: »$p = \dfrac{\det A_1}{\det A}$« -/
theorem primer4_formula (p q r : ℝ) (h : P4 *ᵥ ![p, q, r] = ![4, 2, 7]) :
    p = (P4.updateCol 0 ![4, 2, 7]).det / P4.det := pravilo P4 primer4_det.2.2.1 _ _ h 0

example := primer4_formula 2 (-1) 1 ((primer4_sistem _ _ _).mp (by norm_num))

/-! ## Pogoste napake in povzetek -/

/-- Obrnjen ulomek je napačen (protiprimer je Primer 1).
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#obrnjen-ulomek
besedilo: »Zapis $x_i = \dfrac{\det A}{\det A_i}$ je napačen.« -/
theorem obrnjen_ulomek : ¬ ∀ (A : Matrix (Fin 2) (Fin 2) ℝ) (b x : Fin 2 → ℝ), A.det ≠ 0 → A *ᵥ x = b →
    ∀ i, x i = A.det / (A.updateCol i b).det := by
  intro h
  have := h P1 ![4, 13] ![3, 2.5] primer1_det.2.2 (by rw [P1, sis2]; norm_num) 0
  rw [primer1_det1.2.1, primer1_det.1] at this
  norm_num at this

/-- Pomožno: sistem x + y = 1, 2x + 2y = 2 ima neskončno rešitev, vse determinante so nič.
pomozno -/
theorem neskoncen : (!![1, 1; 2, 2] : Matrix (Fin 2) (Fin 2) ℝ).det = 0 ∧
    (∀ i, ((!![1, 1; 2, (2 : ℝ)]).updateCol i ![1, 2]).det = 0) ∧
    {v | !![1, 1; 2, (2 : ℝ)] *ᵥ v = ![1, 2]}.Infinite := by
  have h : (!![1, 1; 2, 2] : Matrix (Fin 2) (Fin 2) ℝ).det = 0 := by rw [Matrix.det_fin_two_of]; norm_num
  refine ⟨h, fun i => ?_, (singularen _ h _).1.resolve_left fun hn => hn ⟨![1, 0], by rw [sis2]; norm_num⟩⟩
  fin_cases i
  · change ((!![1, 1; 2, (2 : ℝ)]).updateCol 0 ![1, 2]).det = 0
    rw [(zam2 _ _ _ _ _ _).1, Matrix.det_fin_two_of]; norm_num
  · change ((!![1, 1; 2, (2 : ℝ)]).updateCol 1 ![1, 2]).det = 0
    rw [(zam2 _ _ _ _ _ _).2, Matrix.det_fin_two_of]; norm_num

/-- Matrika samih enic. -/
def Ena : Matrix (Fin 3) (Fin 3) ℝ := !![1, 1, 1; 1, 1, 1; 1, 1, 1]

/-- Pomožno: sistem x + y + z = 1, 2, 3 nima rešitve, vse determinante so nič.
pomozno -/
theorem protisloven : Ena.det = 0 ∧ (∀ i, (Ena.updateCol i ![1, 2, 3]).det = 0) ∧ ¬ ∃ v, Ena *ᵥ v = ![1, 2, 3] := by
  refine ⟨by rw [Ena]; simp [Matrix.det_fin_three], fun i => ?_, ?_⟩
  · fin_cases i
    · change (Ena.updateCol 0 ![1, 2, 3]).det = 0
      rw [Ena, (zam3 _ _ _ _ _ _ _ _ _ _ _ _).1]; simp [Matrix.det_fin_three]
    · change (Ena.updateCol 1 ![1, 2, 3]).det = 0
      rw [Ena, (zam3 _ _ _ _ _ _ _ _ _ _ _ _).2.1]; simp [Matrix.det_fin_three]
    · change (Ena.updateCol 2 ![1, 2, 3]).det = 0
      rw [Ena, (zam3 _ _ _ _ _ _ _ _ _ _ _ _).2.2]; simp [Matrix.det_fin_three]
  · rintro ⟨v, hv⟩
    rw [vek3 v, Ena, sis3] at hv
    obtain ⟨h, k, -⟩ := hv
    linarith

/-- Ničelna determinanta: rešitev ni ena sama, oba primera sta možna.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#napaka-det-nic
besedilo: »Ničelna determinanta pove le, da rešitev ni ena sama. Lahko je ni, lahko jih je neskončno.« -/
theorem napaka_det_nic : (∀ {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (b : Fin n → ℝ), A.det = 0 → ¬ ∃! x, A *ᵥ x = b) ∧
    (∃ (A : Matrix (Fin 3) (Fin 3) ℝ) (b : Fin 3 → ℝ), A.det = 0 ∧ ¬ ∃ x, A *ᵥ x = b) ∧
    (∃ (A : Matrix (Fin 2) (Fin 2) ℝ) (b : Fin 2 → ℝ), A.det = 0 ∧ {x | A *ᵥ x = b}.Infinite) :=
  ⟨fun A b h => (singularen A h b).2, ⟨Ena, _, protisloven.1, protisloven.2.2⟩, ⟨_, _, neskoncen.1, neskoncen.2.2⟩⟩

example := napaka_det_nic.1 (0 : Matrix (Fin 2) (Fin 2) ℝ) 0 (by simp)

/-- Vse determinante nič, rešitve pa ni.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#napaka-vse-nic
besedilo: »sistem $x + y + z = 1$, $x + y + z = 2$, $x + y + z = 3$ ima $\det A = 0$ in vse $\det A_i = 0$, rešitve pa nima.« -/
theorem napaka_vse_nic : (∀ x y z : ℝ, Ena *ᵥ ![x, y, z] = ![1, 2, 3] ↔
    (x + y + z = 1 ∧ x + y + z = 2 ∧ x + y + z = 3)) ∧ Ena.det = 0 ∧ (∀ i, (Ena.updateCol i ![1, 2, 3]).det = 0) ∧
    ¬ ∃ x y z : ℝ, x + y + z = 1 ∧ x + y + z = 2 ∧ x + y + z = 3 := by
  refine ⟨fun x y z => by rw [Ena, sis3]; simp only [one_mul], protisloven.1, protisloven.2.1, ?_⟩
  rintro ⟨x, y, z, h, k, -⟩; linarith

/-- Povzetek: kombinacija stolpcev z utežmi xᵢ.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#povzetek-stolpci
besedilo: »Sistem zapišemo kot $A\vec{x} = \vec{b}$; to pomeni, da je $\vec{b}$ linearna kombinacija stolpcev $A$ z utežmi $x_i$.« -/
theorem povzetek_stolpci {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (x b : Fin n → ℝ) :
    A *ᵥ x = b ↔ ∑ j, x j • A.col j = b := by rw [stolpci]

/-- Povzetek: Cramerjevo pravilo.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#povzetek-pravilo
besedilo: »Cramerjevo pravilo: če je $A$ kvadratna in $\det A \neq 0$, je rešitev ena sama in $x_i = \dfrac{\det A_i}{\det A}$.« -/
theorem povzetek_pravilo {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : A.det ≠ 0) (b : Fin n → ℝ) :
    ∃! x, A *ᵥ x = b ∧ ∀ i, x i = (A.updateCol i b).det / A.det := by
  obtain ⟨x, hx, hu⟩ := ena A h b
  exact ⟨x, ⟨hx, (cramer_iff A h b x).mp hx⟩, fun y hy => hu y hy.1⟩

example := povzetek_pravilo (1 : Matrix (Fin 2) (Fin 2) ℝ) (by simp) 0

/-- Povzetek: pri det A = 0 determinante ne ločijo primerov (oba sta možna tudi, ko so vse nič).
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#povzetek-det-nic
besedilo: »Pri $\det A = 0$ pravilo ne pove ničesar; rešitve ni ali jih je neskončno.« -/
theorem povzetek_det_nic : (∀ {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (b : Fin n → ℝ), A.det = 0 →
      (¬ ∃ x, A *ᵥ x = b) ∨ {x | A *ᵥ x = b}.Infinite) ∧
    (∃ (n : ℕ) (A : Matrix (Fin n) (Fin n) ℝ) (b : Fin n → ℝ), A.det = 0 ∧ (∀ i, (A.updateCol i b).det = 0) ∧
      ¬ ∃ x, A *ᵥ x = b) ∧
    (∃ (n : ℕ) (A : Matrix (Fin n) (Fin n) ℝ) (b : Fin n → ℝ), A.det = 0 ∧ (∀ i, (A.updateCol i b).det = 0) ∧
      {x | A *ᵥ x = b}.Infinite) :=
  ⟨fun A b h => (singularen A h b).1, ⟨3, Ena, _, protisloven⟩, ⟨2, _, _, neskoncen⟩⟩

example := povzetek_det_nic.1 (0 : Matrix (Fin 2) (Fin 2) ℝ) 0 (by simp)

/-- Pomožno: komponente A⁻¹ b.
pomozno -/
theorem komponente {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (b : Fin n → ℝ) :
    A⁻¹ = (1 / A.det) • A.adjugate ∧ ∀ i, (A⁻¹ *ᵥ b) i = (A.updateCol i b).det / A.det := by
  refine ⟨by rw [Matrix.inv_def, Ring.inverse_eq_inv', one_div], fun i => ?_⟩
  rw [Matrix.inv_def, Matrix.smul_mulVec, ← Matrix.cramer_eq_adjugate_mulVec, Ring.inverse_eq_inv',
    Pi.smul_apply, Matrix.cramer_apply, smul_eq_mul, div_eq_inv_mul]

/-- Zveza z inverzom.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#zveza-inverz
besedilo: »$A^{-1} = \dfrac{1}{\det A}\operatorname{adj} A$ in zakaj je Cramerjevo pravilo zapis $\vec{x} = A^{-1}\vec{b}$ po komponentah« -/
theorem zveza_inverz {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : A.det ≠ 0) (b x : Fin n → ℝ) (hx : A *ᵥ x = b) :
    A⁻¹ = (1 / A.det) • A.adjugate ∧ x = A⁻¹ *ᵥ b ∧ ∀ i, (A⁻¹ *ᵥ b) i = (A.updateCol i b).det / A.det :=
  ⟨(komponente A b).1, (inverz_resitev A h b x).mp hx, (komponente A b).2⟩

example := zveza_inverz (1 : Matrix (Fin 2) (Fin 2) ℝ) (by simp) 0 0 (by simp)

/-! ## Naloga 1 -/

/-- Matrika iz Naloge 1. -/
def N1 (a : ℝ) : Matrix (Fin 3) (Fin 3) ℝ := !![a, 1, 1; 1, a, 1; 1, 1, a]

/-- Naloga 1, sistem.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#naloga-1-sistem
besedilo: »$$ax + y + z = 1, \qquad x + ay + z = -2, \qquad x + y + az = a.$$« -/
theorem naloga1_sistem (a x y z : ℝ) : (a * x + y + z = 1 ∧ x + a * y + z = -2 ∧ x + y + a * z = a) ↔
    N1 a *ᵥ ![x, y, z] = ![1, -2, a] := by rw [N1, sis3]; simp only [one_mul]

/-- Naloga 1, det A.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#naloga-1-det
besedilo: »$A = \begin{pmatrix} a & 1 & 1 \\ 1 & a & 1 \\ 1 & 1 & a \end{pmatrix}$. Razvoj po prvi vrstici: $\det A = a(a^2 - 1) - (a - 1) + (1 - a) = a^3 - 3a + 2$.« -/
theorem naloga1_det (a : ℝ) : (N1 a).det = a * (a ^ 2 - 1) - (a - 1) + (1 - a) ∧
    a * (a ^ 2 - 1) - (a - 1) + (1 - a) = a ^ 3 - 3 * a + 2 := by
  refine ⟨?_, by ring⟩
  rw [N1]; simp [Matrix.det_fin_three]; ring

/-- Naloga 1, razcep in pogoj.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#naloga-1-razcep
besedilo: »Ničla je $a = 1$; deljenje z $a - 1$ da $a^2 + a - 2 = (a - 1)(a + 2)$. Torej $\det A = (a - 1)^2(a + 2)$ in rešitev je ena sama natanko za $a \neq 1$ in $a \neq -2$.« -/
theorem naloga1_razcep (a : ℝ) : (1 : ℝ) ^ 3 - 3 * 1 + 2 = 0 ∧ a ^ 3 - 3 * a + 2 = (a - 1) * (a ^ 2 + a - 2) ∧
    a ^ 2 + a - 2 = (a - 1) * (a + 2) ∧ (N1 a).det = (a - 1) ^ 2 * (a + 2) ∧
    ∀ b, (∃! v, N1 a *ᵥ v = b) ↔ (a ≠ 1 ∧ a ≠ -2) := by
  have h : (N1 a).det = (a - 1) ^ 2 * (a + 2) := by rw [(naloga1_det a).1]; ring
  have h2 : (N1 a).det ≠ 0 ↔ (a ≠ 1 ∧ a ≠ -2) := by
    rw [h, mul_ne_zero_iff, pow_ne_zero_iff two_ne_zero, sub_ne_zero, ne_eq (a + 2), ← eq_neg_iff_add_eq_zero]
  refine ⟨by norm_num, by ring, by ring, h, fun b => ⟨fun hu => ?_, fun hu => ena _ (h2.mpr hu) b⟩⟩
  exact h2.mp fun h0 => (singularen _ h0 b).2 hu

example := (naloga1_razcep 2).2.2.2.2 0

/-- Naloga 1, det A₁.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#naloga-1-det-1
besedilo: »$\det A_1 = \begin{vmatrix} 1 & 1 & 1 \\ -2 & a & 1 \\ a & 1 & a \end{vmatrix} = (a^2 - 1) - (-2a - a) + (-2 - a^2) = 3a - 3 = 3(a - 1)$.« -/
theorem naloga1_det1 (a : ℝ) : (N1 a).updateCol 0 ![1, -2, a] = !![1, 1, 1; -2, a, 1; a, 1, a] ∧
    det !![1, 1, 1; -2, a, 1; a, 1, a] = (a ^ 2 - 1) - (-2 * a - a) + (-2 - a ^ 2) ∧
    (a ^ 2 - 1) - (-2 * a - a) + (-2 - a ^ 2) = 3 * a - 3 ∧ 3 * a - 3 = 3 * (a - 1) := by
  refine ⟨by rw [N1, (zam3 _ _ _ _ _ _ _ _ _ _ _ _).1], ?_, by ring, by ring⟩
  simp [Matrix.det_fin_three]; ring

/-- Naloga 1, det A₂.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#naloga-1-det-2
besedilo: »$\det A_2 = \begin{vmatrix} a & 1 & 1 \\ 1 & -2 & 1 \\ 1 & a & a \end{vmatrix} = a(-2a - a) - (a - 1) + (a + 2) = 3 - 3a^2 = -3(a - 1)(a + 1)$.« -/
theorem naloga1_det2 (a : ℝ) : (N1 a).updateCol 1 ![1, -2, a] = !![a, 1, 1; 1, -2, 1; 1, a, a] ∧
    det !![a, 1, 1; 1, -2, 1; 1, a, a] = a * (-2 * a - a) - (a - 1) + (a + 2) ∧
    a * (-2 * a - a) - (a - 1) + (a + 2) = 3 - 3 * a ^ 2 ∧ 3 - 3 * a ^ 2 = -3 * (a - 1) * (a + 1) := by
  refine ⟨by rw [N1, (zam3 _ _ _ _ _ _ _ _ _ _ _ _).2.1], ?_, by ring, by ring⟩
  simp [Matrix.det_fin_three]; ring

/-- Naloga 1, det A₃.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#naloga-1-det-3
besedilo: »$\det A_3 = \begin{vmatrix} a & 1 & 1 \\ 1 & a & -2 \\ 1 & 1 & a \end{vmatrix} = a(a^2 + 2) - (a + 2) + (1 - a) = a^3 - 1 = (a - 1)(a^2 + a + 1)$.« -/
theorem naloga1_det3 (a : ℝ) : (N1 a).updateCol 2 ![1, -2, a] = !![a, 1, 1; 1, a, -2; 1, 1, a] ∧
    det !![a, 1, 1; 1, a, -2; 1, 1, a] = a * (a ^ 2 + 2) - (a + 2) + (1 - a) ∧
    a * (a ^ 2 + 2) - (a + 2) + (1 - a) = a ^ 3 - 1 ∧ a ^ 3 - 1 = (a - 1) * (a ^ 2 + a + 1) := by
  refine ⟨by rw [N1, (zam3 _ _ _ _ _ _ _ _ _ _ _ _).2.2], ?_, by ring, by ring⟩
  simp [Matrix.det_fin_three]; ring

/-- Naloga 1, okrajšana rešitev.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#naloga-1-resitev
besedilo: »Za $a \notin \{1, -2\}$ okrajšamo faktor $a - 1$: $x = \dfrac{3}{(a - 1)(a + 2)}$, $y = \dfrac{-3(a + 1)}{(a - 1)(a + 2)}$, $z = \dfrac{a^2 + a + 1}{(a - 1)(a + 2)}$.« -/
theorem naloga1_resitev (a x y z : ℝ) (h1 : a ≠ 1) (h2 : a ≠ -2) :
    (a * x + y + z = 1 ∧ x + a * y + z = -2 ∧ x + y + a * z = a) ↔
    (x = 3 / ((a - 1) * (a + 2)) ∧ y = -3 * (a + 1) / ((a - 1) * (a + 2)) ∧
      z = (a ^ 2 + a + 1) / ((a - 1) * (a + 2))) := by
  have h0 : (a - 1) * (a + 2) ≠ 0 :=
    mul_ne_zero (sub_ne_zero.mpr h1) fun h => h2 (eq_neg_of_add_eq_zero_left h)
  rw [eq_div_iff h0, eq_div_iff h0, eq_div_iff h0]
  constructor
  · rintro ⟨h, k, l⟩
    exact ⟨by linear_combination (a + 1) * h - k - l, by linear_combination -h + (a + 1) * k - l,
      by linear_combination -h - k + (a + 1) * l⟩
  · rintro ⟨h, k, l⟩
    exact ⟨mul_left_cancel₀ h0 (by linear_combination a * h + k + l),
      mul_left_cancel₀ h0 (by linear_combination h + a * k + l),
      mul_left_cancel₀ h0 (by linear_combination h + k + a * l)⟩

example := naloga1_resitev 2 0 0 0 (by norm_num) (by norm_num)

/-- Naloga 1, a = 1.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#naloga-1-a1
besedilo: »(b) Pri $a = 1$ se prvi dve enačbi glasita $x + y + z = 1$ in $x + y + z = -2$. To je protislovje, rešitve ni. Pri tem so $\det A = \det A_1 = \det A_2 = \det A_3 = 0$; same ničle torej ne pomenijo neskončno rešitev.« -/
theorem naloga1_a1 : (∀ x y z : ℝ, (1 * x + y + z = 1 ∧ x + 1 * y + z = -2) ↔ (x + y + z = 1 ∧ x + y + z = -2)) ∧
    (¬ ∃ x y z : ℝ, x + y + z = 1 ∧ x + y + z = -2) ∧ (N1 1).det = 0 ∧ ((N1 1).updateCol 0 ![1, -2, 1]).det = 0 ∧
    ((N1 1).updateCol 1 ![1, -2, 1]).det = 0 ∧ ((N1 1).updateCol 2 ![1, -2, 1]).det = 0 := by
  refine ⟨fun x y z => by simp only [one_mul], ?_, by rw [(naloga1_det 1).1]; norm_num,
    by rw [(naloga1_det1 1).1, (naloga1_det1 1).2.1]; norm_num,
    by rw [(naloga1_det2 1).1, (naloga1_det2 1).2.1]; norm_num,
    by rw [(naloga1_det3 1).1, (naloga1_det3 1).2.1]; norm_num⟩
  rintro ⟨x, y, z, h, k⟩; linarith

/-- Naloga 1, a = −2.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#naloga-1-a-2
besedilo: »Pri $a = -2$ seštejemo vse tri enačbe: na levi dobimo $0$, na desni $1 - 2 - 2 = -3$. Protislovje, rešitve ni.« -/
theorem naloga1_a2 : (∀ x y z : ℝ, (-2 * x + y + z) + (x + -2 * y + z) + (x + y + -2 * z) = 0) ∧
    (1 - 2 - 2 : ℝ) = -3 ∧ ¬ ∃ x y z : ℝ, -2 * x + y + z = 1 ∧ x + -2 * y + z = -2 ∧ x + y + -2 * z = -2 := by
  refine ⟨fun x y z => by ring, by norm_num, ?_⟩
  rintro ⟨x, y, z, h, k, l⟩; linarith

/-- Naloga 1, a = 2.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#naloga-1-a2
besedilo: »(c) Pri $a = 2$: $(a - 1)(a + 2) = 4$, zato $x = \dfrac{3}{4}$, $y = \dfrac{-9}{4}$, $z = \dfrac{7}{4}$.« -/
theorem naloga1_c : ((2 - 1) * (2 + 2) : ℝ) = 4 ∧ ∀ x y z : ℝ,
    (2 * x + y + z = 1 ∧ x + 2 * y + z = -2 ∧ x + y + 2 * z = 2) ↔ (x = 3 / 4 ∧ y = -9 / 4 ∧ z = 7 / 4) := by
  refine ⟨by norm_num, fun x y z => ⟨fun ⟨h, k, l⟩ => ⟨by linarith, by linarith, by linarith⟩, ?_⟩⟩
  rintro ⟨rfl, rfl, rfl⟩; norm_num

/-- Naloga 1, preizkus.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#naloga-1-preizkus
besedilo: »$2 \cdot \dfrac{3}{4} - \dfrac{9}{4} + \dfrac{7}{4} = \dfrac{4}{4} = 1$« -/
theorem naloga1_preizkus : (2 * (3 / 4) - 9 / 4 + 7 / 4 : ℝ) = 4 / 4 ∧ (4 / 4 : ℝ) = 1 := by norm_num

/-- Naloga 1, odgovor.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#naloga-1-odgovor
besedilo: »Odgovor: natanko ena rešitev za $a \notin \{1, -2\}$ (formule v koraku 6); pri $a = 1$ in $a = -2$ rešitve ni; pri $a = 2$ je $(x, y, z) = \left(\frac{3}{4}, -\frac{9}{4}, \frac{7}{4}\right)$.« -/
theorem naloga1_odgovor (a : ℝ) : ((∃! v, N1 a *ᵥ v = ![1, -2, a]) ↔ (a ≠ 1 ∧ a ≠ -2)) ∧
    (a ≠ 1 ∧ a ≠ -2 → ∀ x y z, N1 a *ᵥ ![x, y, z] = ![1, -2, a] ↔ (x = 3 / ((a - 1) * (a + 2)) ∧
      y = -3 * (a + 1) / ((a - 1) * (a + 2)) ∧ z = (a ^ 2 + a + 1) / ((a - 1) * (a + 2)))) ∧
    (a = 1 ∨ a = -2 → ¬ ∃ v, N1 a *ᵥ v = ![1, -2, a]) ∧
    ∀ x y z, N1 2 *ᵥ ![x, y, z] = ![1, -2, 2] ↔ (x, y, z) = ((3 / 4, -(9 / 4), 7 / 4) : ℝ × ℝ × ℝ) := by
  refine ⟨(naloga1_razcep a).2.2.2.2 _, fun h x y z => ?_, ?_, fun x y z => ?_⟩
  · rw [← naloga1_sistem]; exact naloga1_resitev a x y z h.1 h.2
  · rintro (rfl | rfl) ⟨v, hv⟩ <;> rw [vek3 v, ← naloga1_sistem] at hv <;> obtain ⟨h, k, l⟩ := hv <;> linarith
  · rw [← naloga1_sistem, naloga1_c.2, Prod.mk.injEq, Prod.mk.injEq, neg_div]

example := (naloga1_odgovor 2).2.1 (by norm_num)
example := (naloga1_odgovor 1).2.2.1 (Or.inl rfl)

/-! ## Naloga 2 in razdelek Bolj natančno -/

/-- Naloga 2, izrek.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#naloga-2-izrek
besedilo: »Izrek: naj bo $A \in \mathbb{R}^{n \times n}$, $\det A \neq 0$, $\vec{b} \in \mathbb{R}^n$ in $A_i$ matrika $A$ z $i$-tim stolpcem, zamenjanim z $\vec{b}$. Potem ima $A\vec{x} = \vec{b}$ natanko eno rešitev in $x_i = \dfrac{\det A_i}{\det A}$ za $i = 1, \ldots, n$.« -/
theorem naloga2_izrek {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : A.det ≠ 0) (b : Fin n → ℝ) :
    (∃! x, A *ᵥ x = b) ∧ ∀ x, A *ᵥ x = b → ∀ i, x i = (A.updateCol i b).det / A.det :=
  ⟨ena A h b, fun x => (cramer_iff A h b x).mp⟩

example := naloga2_izrek (1 : Matrix (Fin 2) (Fin 2) ℝ) (by simp) 0

/-- Naloga 2, obstoj in enoličnost.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#naloga-2-obstoj
besedilo: »Obstoj in enoličnost: ker je $\det A \neq 0$, je $A$ obrnljiva. Iz $A\vec{x} = \vec{b}$ sledi $\vec{x} = A^{-1}\vec{b}$, ta vektor pa sistem res reši.« -/
theorem naloga2_obstoj {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : A.det ≠ 0) (b : Fin n → ℝ) :
    IsUnit A ∧ (∀ x, A *ᵥ x = b → x = A⁻¹ *ᵥ b) ∧ A *ᵥ (A⁻¹ *ᵥ b) = b :=
  ⟨(Matrix.isUnit_iff_isUnit_det A).mpr (isUnit_iff_ne_zero.mpr h), fun x => (inverz_resitev A h b x).mp,
    (inverz_resitev A h b _).mpr rfl⟩

example := naloga2_obstoj (1 : Matrix (Fin 2) (Fin 2) ℝ) (by simp) 0

/-- Naloga 2, ključna enakost.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#naloga-2-kljuc
besedilo: »Ključna enakost: naj bo $\vec{x}$ katerakoli rešitev, torej $\vec{b} = \sum_j x_j\vec{a}_j$. To vstavimo v $i$-ti stolpec $A_i$ in uporabimo linearnost determinante v tem stolpcu: $\det A_i = \sum_j x_j \det(\vec{a}_1, \ldots, \vec{a}_j, \ldots, \vec{a}_n)$, kjer $\vec{a}_j$ stoji na $i$-tem mestu.« -/
theorem naloga2_kljuc {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (b x : Fin n → ℝ) (h : A *ᵥ x = b) (i : Fin n) :
    b = ∑ j, x j • A.col j ∧ (A.updateCol i b).det = ∑ j, x j * (A.updateCol i (A.col j)).det := by
  have hb := (kombinacija A x b).mp h
  exact ⟨hb, by rw [← linearnost, ← hb]⟩

example := naloga2_kljuc (1 : Matrix (Fin 2) (Fin 2) ℝ) 0 0 (by simp) 0

/-- Naloga 2, ostane en člen.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#naloga-2-clen
besedilo: »Za $j \neq i$ ima matrika dva enaka stolpca, zato je njena determinanta $0$. Ostane člen $j = i$: $\det A_i = x_i \det A$. Delimo z $\det A \neq 0$ in dobimo pravilo.« -/
theorem naloga2_clen {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (b x : Fin n → ℝ) (h : A *ᵥ x = b) (i : Fin n) :
    (∀ j, j ≠ i → (∀ k, (A.updateCol i (A.col j)) k i = (A.updateCol i (A.col j)) k j) ∧
      (A.updateCol i (A.col j)).det = 0) ∧ (A.updateCol i b).det = x i * A.det ∧
      (A.det ≠ 0 → x i = (A.updateCol i b).det / A.det) :=
  ⟨fun j hj => ⟨fun k => by simp [hj, Matrix.col], enaka_stolpca A hj⟩, kljuc A b x h i,
    fun h0 => pravilo A h0 b x h i⟩

example := (naloga2_clen (1 : Matrix (Fin 2) (Fin 2) ℝ) 0 0 (by simp) 0).1 1 (by simp)
example := (naloga2_clen (1 : Matrix (Fin 2) (Fin 2) ℝ) 0 0 (by simp) 0).2.2 (by simp)

/-- Naloga 2, enakost brez obrnljivosti.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#naloga-2-splosno
besedilo: »Enakost $\det A_i = x_i \det A$ velja za vsako rešitev vsakega kvadratnega sistema.« -/
theorem naloga2_splosno {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (b x : Fin n → ℝ) (h : A *ᵥ x = b) :
    ∀ i, (A.updateCol i b).det = x i * A.det := kljuc A b x h

example := naloga2_splosno (1 : Matrix (Fin 2) (Fin 2) ℝ) 0 0 (by simp)

/-- Naloga 2, drugi del.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#naloga-2-drugi
besedilo: »Če je $\det A = 0$ in bi rešitev obstajala, bi bilo $\det A_i = x_i \cdot 0 = 0$ za vse $i$. Če je torej neka $\det A_i \neq 0$, rešitve ni.« -/
theorem naloga2_drugi {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (b : Fin n → ℝ) (h : A.det = 0) :
    (∀ x, A *ᵥ x = b → ∀ i, (A.updateCol i b).det = x i * 0 ∧ x i * 0 = 0) ∧
      ((∃ i, (A.updateCol i b).det ≠ 0) → ¬ ∃ x, A *ᵥ x = b) := by
  refine ⟨fun x hx i => ⟨by rw [kljuc A b x hx i, h], mul_zero _⟩, ?_⟩
  rintro ⟨i, hi⟩ ⟨x, hx⟩
  exact hi (by rw [kljuc A b x hx i, h, mul_zero])

example := (naloga2_drugi (!![1, 1; 1, (1 : ℝ)]) ![1, 2] (by simp)).2
  ⟨0, by rw [(zam2 _ _ _ _ _ _).1, Matrix.det_fin_two_of]; norm_num⟩
example := (naloga2_drugi (0 : Matrix (Fin 2) (Fin 2) ℝ) 0 (by simp)).1 0 (by simp)

/-- Naloga 2, obrat ne velja.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#naloga-2-obrat
besedilo: »Obrat ne velja: sistem $x + y + z = 1$, $x + y + z = 2$, $x + y + z = 3$ nima rešitve, čeprav so $\det A$ in vse $\det A_i$ enake $0$ (vsaka ima dva enaka stolpca).« -/
theorem naloga2_obrat : (¬ ∃ x y z : ℝ, x + y + z = 1 ∧ x + y + z = 2 ∧ x + y + z = 3) ∧ Ena.det = 0 ∧
    (∀ i, (Ena.updateCol i ![1, 2, 3]).det = 0) ∧ (∀ k, Ena k 0 = Ena k 1) ∧
    ∀ i, ∃ j l, j ≠ l ∧ ∀ k, (Ena.updateCol i ![1, 2, 3]) k j = (Ena.updateCol i ![1, 2, 3]) k l := by
  have hE : ∀ k j, Ena k j = 1 := by intro k j; fin_cases k <;> fin_cases j <;> simp [Ena]
  refine ⟨napaka_vse_nic.2.2.2, protisloven.1, protisloven.2.1, fun k => by rw [hE, hE], fun i => ?_⟩
  refine ⟨i + 1, i + 2, by revert i; decide, fun k => ?_⟩
  have h1 : i + 1 ≠ i := by revert i; decide
  have h2 : i + 2 ≠ i := by revert i; decide
  simp only [Matrix.updateCol_apply, h1, h2, hE]

/-- Izrek v razdelku Bolj natančno.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#izrek
besedilo: »**Izrek.** Naj bo $A \in \mathbb{R}^{n \times n}$, $\det A \neq 0$ in $\vec{b} \in \mathbb{R}^n$. Potem ima $A\vec{x} = \vec{b}$ enolično rešitev in $x_i = \dfrac{\det A_i}{\det A}$.« -/
theorem izrek {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : A.det ≠ 0) (b : Fin n → ℝ) :
    (∃! x, A *ᵥ x = b) ∧ ∀ x, A *ᵥ x = b → ∀ i, x i = (A.updateCol i b).det / A.det := naloga2_izrek A h b

example := izrek (1 : Matrix (Fin 2) (Fin 2) ℝ) (by simp) 0

/-- Dokaz: obrnljivost, edina rešitev in kombinacija stolpcev.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#dokaz
besedilo: »Ker je $\det A \neq 0$, je $A$ obrnljiva in $\vec{x} = A^{-1}\vec{b}$ je edina rešitev. Velja $\vec{b} = \sum_j x_j \vec{a}_j$. Determinanta je linearna v vsakem stolpcu« -/
theorem dokaz {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : A.det ≠ 0) (b : Fin n → ℝ) :
    IsUnit A ∧ (∀ x, A *ᵥ x = b ↔ x = A⁻¹ *ᵥ b) ∧ (∀ x, A *ᵥ x = b → b = ∑ j, x j • A.col j) ∧
      ∀ i (u v : Fin n → ℝ) (s t : ℝ), (A.updateCol i (s • u + t • v)).det =
        s * (A.updateCol i u).det + t * (A.updateCol i v).det := by
  refine ⟨(naloga2_obstoj A h b).1, inverz_resitev A h b, fun x => (kombinacija A x b).mp, fun i u v s t => ?_⟩
  simp only [← Matrix.cramer_apply, map_add, map_smul, Pi.add_apply, Pi.smul_apply, smul_eq_mul]

example := dokaz (1 : Matrix (Fin 2) (Fin 2) ℝ) (by simp) 0

/-- Dokaz: v i-ti stolpec vstavimo kombinacijo.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#dokaz-vstavimo
besedilo: »$$\det A_i = \det(\vec{a}_1, \ldots, \textstyle\sum_j x_j\vec{a}_j, \ldots, \vec{a}_n)$$« -/
theorem dokaz_vstavimo {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (b x : Fin n → ℝ) (h : A *ᵥ x = b) (i : Fin n) :
    (A.updateCol i b).det = (A.updateCol i (∑ j, x j • A.col j)).det := by
  rw [← (kombinacija A x b).mp h]

example := dokaz_vstavimo (1 : Matrix (Fin 2) (Fin 2) ℝ) 0 0 (by simp) 0

/-- Dokaz: linearnost.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#dokaz-linearnost
besedilo: »$$= \sum_j x_j \det(\vec{a}_1, \ldots, \vec{a}_j, \ldots, \vec{a}_n),$$« -/
theorem dokaz_linearnost {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (x : Fin n → ℝ) (i : Fin n) :
    (A.updateCol i (∑ j, x j • A.col j)).det = ∑ j, x j * (A.updateCol i (A.col j)).det := linearnost A x i

/-- Dokaz: ostane člen j = i.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#dokaz-sklep
besedilo: »Za $j \neq i$ ima matrika dva enaka stolpca in determinanto $0$. Ostane člen $j = i$, torej $\det A_i = x_i \det A$« -/
theorem dokaz_sklep {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (b x : Fin n → ℝ) (h : A *ᵥ x = b) (i : Fin n) :
    (∀ j, j ≠ i → (A.updateCol i (A.col j)).det = 0) ∧ A.updateCol i (A.col i) = A ∧
      (A.updateCol i b).det = x i * A.det :=
  ⟨fun _ hj => enaka_stolpca A hj, by ext k j; by_cases hj : j = i <;> simp [hj, Matrix.col],
    kljuc A b x h i⟩

example := (dokaz_sklep (1 : Matrix (Fin 2) (Fin 2) ℝ) 0 0 (by simp) 0).1 1 (by simp)

/-- Kofaktor C_{ji}. -/
noncomputable def Kof {n : ℕ} (A : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ) (j i : Fin (n + 1)) : ℝ :=
  (-1) ^ (j + i : ℕ) * (A.submatrix j.succAbove i.succAbove).det

/-- Povezava z inverzom.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#povezava-inverz
besedilo: »**Povezava z inverzom.** Velja $A^{-1} = \dfrac{1}{\det A}\operatorname{adj} A$, kjer je $\operatorname{adj} A$ prirejenka (transponirana matrika kofaktorjev $C_{ji}$). Razvoj $\det A_i$ po $i$-tem stolpcu da $\det A_i = \sum_j b_j C_{ji}$, kar je ravno $i$-ta komponenta $\operatorname{adj}A \, \vec{b}$. Cramerjevo pravilo je torej formula $\vec{x} = A^{-1}\vec{b}$, zapisana po komponentah.« -/
theorem povezava_inverz {n : ℕ} (A : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ) (b : Fin (n + 1) → ℝ) (h : A.det ≠ 0) :
    A⁻¹ = (1 / A.det) • A.adjugate ∧ A.adjugate = (Matrix.of (Kof A))ᵀ ∧
      (∀ i, (A.updateCol i b).det = ∑ j, b j * Kof A j i) ∧ (∀ i, (A.updateCol i b).det = (A.adjugate *ᵥ b) i) ∧
      ∀ x, A *ᵥ x = b → x = A⁻¹ *ᵥ b ∧ ∀ i, (A⁻¹ *ᵥ b) i = (A.updateCol i b).det / A.det := by
  have hadj : A.adjugate = (Matrix.of (Kof A))ᵀ := by
    ext i j; rw [Matrix.adjugate_fin_succ_eq_det_submatrix]; rfl
  have h4 : ∀ i, (A.updateCol i b).det = (A.adjugate *ᵥ b) i := fun i => by
    rw [← Matrix.cramer_eq_adjugate_mulVec, Matrix.cramer_apply]
  refine ⟨(komponente A b).1, hadj, fun i => ?_, h4, fun x hx => ⟨(inverz_resitev A h b x).mp hx, (komponente A b).2⟩⟩
  rw [h4, hadj]
  simp [Matrix.mulVec, dotProduct, mul_comm]

example := (povezava_inverz (1 : Matrix (Fin 2) (Fin 2) ℝ) 0 (by simp)).2.2.2.2 0 (by simp)

/-! ## Naloga 3 -/

/-- Matrika iz Naloge 3. -/
def N3 : Matrix (Fin 3) (Fin 3) ℝ := !![2, 1, 1; 1, 1, 2; 3, 2, 2]

/-- Naloga 3, det A.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#naloga-3-det
besedilo: »Razvoj po prvi vrstici: $\det A = 2 \cdot (2 - 4) - 1 \cdot (2 - 6) + 1 \cdot (2 - 3) = -4 + 4 - 1 = -1$. Matrika je obrnljiva.« -/
theorem naloga3_det : N3.det = 2 * (2 - 4) - 1 * (2 - 6) + 1 * (2 - 3) ∧
    (2 * (2 - 4) - 1 * (2 - 6) + 1 * (2 - 3) : ℝ) = -4 + 4 - 1 ∧ (-4 + 4 - 1 : ℝ) = -1 ∧ IsUnit N3 := by
  have h : N3.det = -1 := by rw [N3]; simp [Matrix.det_fin_three]; norm_num
  refine ⟨by rw [h]; norm_num, by norm_num, by norm_num, ?_⟩
  rw [Matrix.isUnit_iff_isUnit_det, h, isUnit_iff_ne_zero]; norm_num

/-- Pomožno: det N3 = −1.
pomozno -/
theorem det_N3 : N3.det = -1 := by rw [naloga3_det.1]; norm_num

/-- Naloga 3, tretji stolpec inverza.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#naloga-3-stolpec
besedilo: »Iz $AA^{-1} = I$ sledi, da je tretji stolpec $A^{-1}$ rešitev sistema $A\vec{x} = \vec{e}_3$, kjer je $\vec{e}_3 = (0, 0, 1)^T$.« -/
theorem naloga3_stolpec : N3 * N3⁻¹ = 1 ∧ N3 *ᵥ (N3⁻¹.col 2) = ![0, 0, 1] := by
  have h : N3 * N3⁻¹ = 1 := Matrix.mul_nonsing_inv N3 (by rw [det_N3]; norm_num)
  refine ⟨h, ?_⟩
  have h2 : N3 *ᵥ (N3⁻¹.col 2) = (N3 * N3⁻¹).col 2 := by ext i; rfl
  rw [h2, h]; ext i; fin_cases i <;> simp [Matrix.col]

/-- Naloga 3, det A₁.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#naloga-3-det-1
besedilo: »$\det A_1 = \begin{vmatrix} 0 & 1 & 1 \\ 0 & 1 & 2 \\ 1 & 2 & 2 \end{vmatrix}$. Razvoj po prvem stolpcu: $1 \cdot (1 \cdot 2 - 1 \cdot 1) = 1$.« -/
theorem naloga3_det1 : N3.updateCol 0 ![0, 0, 1] = !![0, 1, 1; 0, 1, 2; 1, 2, 2] ∧
    det !![0, 1, 1; 0, 1, 2; 1, 2, (2 : ℝ)] = 1 * (1 * 2 - 1 * 1) ∧ (1 * (1 * 2 - 1 * 1) : ℝ) = 1 := by
  refine ⟨by rw [N3, (zam3 _ _ _ _ _ _ _ _ _ _ _ _).1], ?_, by norm_num⟩
  simp [Matrix.det_fin_three]

/-- Naloga 3, det A₂.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#naloga-3-det-2
besedilo: »$\det A_2 = \begin{vmatrix} 2 & 0 & 1 \\ 1 & 0 & 2 \\ 3 & 1 & 2 \end{vmatrix}$. Razvoj po drugem stolpcu, edini neničelni element je na mestu $(3, 2)$ s predznakom $-$: $-(2 \cdot 2 - 1 \cdot 1) = -3$.« -/
theorem naloga3_det2 : N3.updateCol 1 ![0, 0, 1] = !![2, 0, 1; 1, 0, 2; 3, 1, 2] ∧
    det !![2, 0, 1; 1, 0, 2; 3, 1, (2 : ℝ)] = -(2 * 2 - 1 * 1) ∧ (-(2 * 2 - 1 * 1) : ℝ) = -3 := by
  refine ⟨by rw [N3, (zam3 _ _ _ _ _ _ _ _ _ _ _ _).2.1], ?_, by norm_num⟩
  simp [Matrix.det_fin_three]; norm_num

/-- Naloga 3, det A₃.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#naloga-3-det-3
besedilo: »$\det A_3 = \begin{vmatrix} 2 & 1 & 0 \\ 1 & 1 & 0 \\ 3 & 2 & 1 \end{vmatrix}$. Razvoj po tretjem stolpcu: $1 \cdot (2 \cdot 1 - 1 \cdot 1) = 1$.« -/
theorem naloga3_det3 : N3.updateCol 2 ![0, 0, 1] = !![2, 1, 0; 1, 1, 0; 3, 2, 1] ∧
    det !![2, 1, 0; 1, 1, 0; 3, 2, (1 : ℝ)] = 1 * (2 * 1 - 1 * 1) ∧ (1 * (2 * 1 - 1 * 1) : ℝ) = 1 := by
  refine ⟨by rw [N3, (zam3 _ _ _ _ _ _ _ _ _ _ _ _).2.2], ?_, by norm_num⟩
  simp [Matrix.det_fin_three]

/-- Pomožno: tretji stolpec inverza.
pomozno -/
theorem N3_stolpec : N3⁻¹.col 2 = ![-1, 3, -1] := by
  have h := naloga3_stolpec.2
  generalize N3⁻¹.col 2 = v at h ⊢
  rw [vek3 v, N3, sis3] at h
  obtain ⟨h, k, l⟩ := h
  have h0 : v 0 = -1 := by linarith
  have h1 : v 1 = 3 := by linarith
  have h2 : v 2 = -1 := by linarith
  rw [vek3 v, h0, h1, h2]

/-- Naloga 3, količniki.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#naloga-3-kolicniki
besedilo: »$x_1 = \dfrac{1}{-1} = -1$, $x_2 = \dfrac{-3}{-1} = 3$, $x_3 = \dfrac{1}{-1} = -1$. Tretji stolpec $A^{-1}$ je $(-1, 3, -1)^T$.« -/
theorem naloga3_kolicniki : (N3.updateCol 0 ![0, 0, 1]).det / N3.det = 1 / (-1) ∧ (1 / (-1) : ℝ) = -1 ∧
    (N3.updateCol 1 ![0, 0, 1]).det / N3.det = -3 / (-1) ∧ (-3 / (-1) : ℝ) = 3 ∧
    (N3.updateCol 2 ![0, 0, 1]).det / N3.det = 1 / (-1) ∧ N3⁻¹.col 2 = ![-1, 3, -1] := by
  rw [naloga3_det1.1, naloga3_det1.2.1, naloga3_det2.1, naloga3_det2.2.1, naloga3_det3.1, naloga3_det3.2.1, det_N3]
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, N3_stolpec⟩

/-- Naloga 3, preizkus.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#naloga-3-preizkus
besedilo: »Preizkus s tretjo vrstico $A$: $3 \cdot (-1) + 2 \cdot 3 + 2 \cdot (-1) = 1$. Drži. S prvo vrstico: $2 \cdot (-1) + 3 - 1 = 0$. Drži.« -/
theorem naloga3_preizkus : (3 * (-1) + 2 * 3 + 2 * (-1) : ℝ) = 1 ∧ (2 * (-1) + 3 - 1 : ℝ) = 0 := by norm_num

/-- Pomožno: celoštevilska matrika z determinanto −1 ima za celoštevilsko desno stran celoštevilsko rešitev.
pomozno -/
theorem celostevilska (M : Matrix (Fin 3) (Fin 3) ℤ) (hM : M.det = -1) (b : Fin 3 → ℤ) (x : Fin 3 → ℝ)
    (h : M.map (Int.cast : ℤ → ℝ) *ᵥ x = fun i => (b i : ℝ)) (i : Fin 3) : x i = ((-(M.updateCol i b).det : ℤ) : ℝ) := by
  have h1 := kljuc _ _ _ h i
  have h2 : (M.map (Int.cast : ℤ → ℝ)).updateCol i (fun i => (b i : ℝ)) = (M.updateCol i b).map (Int.cast : ℤ → ℝ) := by
    ext r c; by_cases hc : c = i <;> simp [hc]
  rw [h2, ← Int.cast_det, ← Int.cast_det, hM] at h1
  push_cast at h1 ⊢
  linarith

/-- Pomožno: N3 je slika celoštevilske matrike.
pomozno -/
theorem N3_cela : (!![2, 1, 1; 1, 1, 2; 3, 2, (2 : ℤ)]).map (Int.cast : ℤ → ℝ) = N3 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [N3]

/-- Naloga 3, celoštevilska rešitev.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#naloga-3-celo
besedilo: »(b) Da. Elementi $A$ in $\vec{b}$ so cela števila, determinanta pa je vsota produktov elementov, zato je vsaka $\det A_i$ celo število. Ker je $\det A = -1$, je $x_i = \dfrac{\det A_i}{-1} = -\det A_i$ celo število.« -/
theorem naloga3_celo (b : Fin 3 → ℤ) (x : Fin 3 → ℝ) (h : N3 *ᵥ x = fun i => (b i : ℝ)) (i : Fin 3) :
    N3.det = -1 ∧ (∃ d : ℤ, (N3.updateCol i fun i => (b i : ℝ)).det = d) ∧
      x i = (N3.updateCol i fun i => (b i : ℝ)).det / (-1) ∧
      (N3.updateCol i fun i => (b i : ℝ)).det / (-1) = -(N3.updateCol i fun i => (b i : ℝ)).det ∧ ∃ k : ℤ, x i = k := by
  have h1 := kljuc _ _ _ h i
  have h2 : ∃ k : ℤ, x i = k :=
    ⟨_, celostevilska !![2, 1, 1; 1, 1, 2; 3, 2, 2] (by decide) b x (by rw [N3_cela]; exact h) i⟩
  rw [det_N3] at h1
  refine ⟨det_N3, ?_, by rw [h1]; ring, by ring, h2⟩
  obtain ⟨k, hk⟩ := h2
  exact ⟨-k, by rw [h1, hk]; push_cast; ring⟩

example := naloga3_celo 0 0 (by ext i; simp) 0

/-- Naloga 3, odgovor.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#naloga-3-odgovor
besedilo: »Odgovor: tretji stolpec $A^{-1}$ je $(-1, 3, -1)^T$; rešitev je celoštevilska za vsak celoštevilski $\vec{b}$, ker je $\det A = -1$.« -/
theorem naloga3_odgovor : N3⁻¹.col 2 = ![-1, 3, -1] ∧ N3.det = -1 ∧
    ∀ b : Fin 3 → ℤ, ∃ k : Fin 3 → ℤ, ∀ x : Fin 3 → ℝ, (N3 *ᵥ x = fun i => (b i : ℝ)) ↔ x = fun i => (k i : ℝ) := by
  refine ⟨N3_stolpec, det_N3, fun b => ?_⟩
  obtain ⟨y, hy, hu⟩ := ena N3 (by rw [det_N3]; norm_num) fun i => (b i : ℝ)
  choose k hk using fun i => (naloga3_celo b y hy i).2.2.2.2
  have hk' : y = fun i => (k i : ℝ) := funext hk
  exact ⟨k, fun x => ⟨fun hx => (hu x hx).trans hk', fun hx => by rw [hx, ← hk']; exact hy⟩⟩

/-! ## Na sliki in v stroki -/

/-- Matrika s stolpcema u in v; njena determinanta je predznačena ploščina paralelograma. -/
def par (u v : ℝ × ℝ) : Matrix (Fin 2) (Fin 2) ℝ := !![u.1, v.1; u.2, v.2]

/-- Strižni premik in razteg.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#striznost
besedilo: »Tak strižni premik ohrani osnovnico in višino, zato ploščine ne spremeni. Ostane le del $x_1\vec{a}_1$, ki višino raztegne za faktor $x_1$.« -/
theorem striznost (a1 a2 : ℝ × ℝ) (x1 x2 : ℝ) : (par (x1 • a1 + x2 • a2) a2).det = (par (x1 • a1) a2).det ∧
    (par (x1 • a1) a2).det = x1 * (par a1 a2).det := by
  simp only [par, Matrix.det_fin_two_of, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  constructor <;> ring

/-- Razmerje ploščin in vzporedna stolpca.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#razmerje-ploscin
besedilo: »Zato je ploščina novega paralelograma $x_1$-krat ploščina starega: $\det A_1 = x_1 \det A$. Če sta $\vec{a}_1$ in $\vec{a}_2$ vzporedna, je stari paralelogram sploščen v daljico s ploščino $0$.« -/
theorem razmerje_ploscin (a1 a2 : ℝ × ℝ) : (∀ x1 x2 : ℝ, (par (x1 • a1 + x2 • a2) a2).det = x1 * (par a1 a2).det) ∧
    ((∃ c : ℝ, a1 = c • a2 ∨ a2 = c • a1) → (par a1 a2).det = 0) := by
  refine ⟨fun x1 x2 => (striznost a1 a2 x1 x2).1.trans (striznost a1 a2 x1 x2).2, ?_⟩
  rintro ⟨c, h | h⟩ <;> rw [h] <;>
    simp only [par, Matrix.det_fin_two_of, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] <;> ring

example := (razmerje_ploscin (1, 2) (2, 4)).2 ⟨2, Or.inr (by simp; norm_num)⟩

/-- Točka v trikotniku.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#tocka-v-trikotniku
besedilo: »trikotnik ima oglišče v izhodišču, stranici iz njega sta $\vec{a}_1 = (4, 1)$ in $\vec{a}_2 = (1, 3)$, točka je pri $\vec{b} = (2, 2)$. Potem je $\det A = 11$, $\det A_1 = 4$ in $\det A_2 = 6$, torej sta uteži $\frac{4}{11}$ in $\frac{6}{11}$. Obe sta pozitivni in njuna vsota $\frac{10}{11}$ je manjša od $1$, zato točka leži v trikotniku.« -/
theorem tocka_v_trikotniku : (par (4, 1) (1, 3)).det = 11 ∧ (par (2, 2) (1, 3)).det = 4 ∧ (par (4, 1) (2, 2)).det = 6 ∧
    (∀ s t : ℝ, s • ((4, 1) : ℝ × ℝ) + t • ((1, 3) : ℝ × ℝ) = (2, 2) ↔ (s = 4 / 11 ∧ t = 6 / 11)) ∧
    (0 : ℝ) < 4 / 11 ∧ (0 : ℝ) < 6 / 11 ∧ (4 / 11 + 6 / 11 : ℝ) = 10 / 11 ∧ (10 / 11 : ℝ) < 1 ∧
    ((2, 2) : ℝ × ℝ) ∈ convexHull ℝ {(0, 0), (4, 1), (1, 3)} := by
  refine ⟨by simp [par]; norm_num, by simp [par]; norm_num, by simp [par]; norm_num, fun s t => ?_, by norm_num,
    by norm_num, by norm_num, by norm_num, ?_⟩
  · simp only [Prod.smul_mk, Prod.mk_add_mk, Prod.mk.injEq, smul_eq_mul]
    constructor
    · rintro ⟨h, k⟩; constructor <;> linarith
    · rintro ⟨rfl, rfl⟩; norm_num
  · have h := (convex_convexHull ℝ ({(0, 0), (4, 1), (1, 3)} : Set (ℝ × ℝ))).sum_mem (t := Finset.univ)
      (w := ![1 / 11, 4 / 11, 6 / 11]) (z := ![(0, 0), (4, 1), (1, 3)])
      (by intro i _; fin_cases i <;> norm_num) (by simp [Fin.sum_univ_three]; norm_num)
      (by intro i _; apply subset_convexHull; fin_cases i <;> simp)
    convert h using 1
    simp [Fin.sum_univ_three]; norm_num

/-- Rešitev je zvezna in odvedljiva funkcija podatkov.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#odvedljivost
besedilo: »Ker je rešitev količnik dveh determinant, takoj vidiš, kako je odvisna od podatkov: je zvezna in odvedljiva funkcija koeficientov povsod, kjer je $\det A \neq 0$.« -/
theorem odvedljivost {n : ℕ} (i : Fin n) (p : (Fin n → Fin n → ℝ) × (Fin n → ℝ)) (h : (Matrix.of p.1).det ≠ 0) :
    ContinuousAt (fun q : (Fin n → Fin n → ℝ) × (Fin n → ℝ) =>
      ((Matrix.of q.1).updateCol i q.2).det / (Matrix.of q.1).det) p ∧
    DifferentiableAt ℝ (fun q : (Fin n → Fin n → ℝ) × (Fin n → ℝ) =>
      ((Matrix.of q.1).updateCol i q.2).det / (Matrix.of q.1).det) p := by
  have hd : ∀ F : (Fin n → Fin n → ℝ) × (Fin n → ℝ) → Fin n → Fin n → ℝ, (∀ k j, DifferentiableAt ℝ (fun q => F q k j) p) →
      DifferentiableAt ℝ (fun q => (Matrix.of (F q)).det) p := by
    intro F hF
    simp only [Matrix.det_apply', Matrix.of_apply]
    fun_prop
  have h1 := hd (fun q => q.1) (fun k j => by fun_prop)
  have h2 := hd (fun q => (Matrix.of q.1).updateCol i q.2) (fun k j => by
    by_cases hj : j = i <;> simp only [Matrix.updateCol_apply, hj, Matrix.of_apply, ite_true, ite_false] <;> fun_prop)
  have h3 : DifferentiableAt ℝ (fun q : (Fin n → Fin n → ℝ) × (Fin n → ℝ) =>
      ((Matrix.of q.1).updateCol i q.2).det / (Matrix.of q.1).det) p := by
    simp only [div_eq_mul_inv]
    exact h2.fun_mul (h1.fun_inv h)
  exact ⟨h3.continuousAt, h3⟩

example := odvedljivost (n := 2) 0 (fun i j => (1 : Matrix (Fin 2) (Fin 2) ℝ) i j, 0) (by
  change (1 : Matrix (Fin 2) (Fin 2) ℝ).det ≠ 0; simp)

/-! ## Preveri se -/

/-- Kviz 1: matrika A₂.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#kviz-a2
besedilo: »Prvi stolpec ostane $(2, 1)$, drugi stolpec $(-1, 3)$ nadomesti $\vec{b} = (5, 4)$.« -/
theorem kviz_a2 : (!![2, -1; 1, (3 : ℝ)]).updateCol 1 ![5, 4] = !![2, 5; 1, 4] ∧
    (∀ k, (!![2, 5; 1, (4 : ℝ)]) k 0 = ![2, 1] k) ∧ ∀ k, (!![2, 5; 1, (4 : ℝ)]) k 1 = ![5, 4] k := by
  refine ⟨(zam2 _ _ _ _ _ _).2, fun k => ?_, fun k => ?_⟩ <;> fin_cases k <;> simp

/-- Kviz 2: količnik približno 3.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#kviz-kolicnik
besedilo: »$x_2 = \dfrac{20{,}9}{7} \approx 2{,}99$, torej približno $3$.« -/
theorem kviz_kolicnik (x2 : ℝ) (h : x2 = 20.9 / 7) : |x2 - 2.99| < 0.005 ∧ |x2 - 3| < 0.05 := by
  subst h; constructor <;> rw [abs_lt] <;> norm_num

example := kviz_kolicnik (20.9 / 7) rfl

/-- Kviz 3: neskončno rešitev.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#kviz-neskoncno
besedilo: »Sistem ima lahko tudi neskončno rešitev, na primer $x + y = 1$, $2x + 2y = 2$.« -/
theorem kviz_neskoncno : (!![1, 1; 2, (2 : ℝ)]).det = 0 ∧ {p : ℝ × ℝ | p.1 + p.2 = 1 ∧ 2 * p.1 + 2 * p.2 = 2}.Infinite := by
  refine ⟨neskoncen.1, Set.infinite_of_injective_forall_mem (f := fun t : ℝ => (t, 1 - t)) ?_ fun t => ?_⟩
  · intro s t h; exact congrArg Prod.fst h
  · exact ⟨by ring, by ring⟩

/-- Kviz 3: det A = 0, det A₁ pa ne.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#kviz-ne-nujno
besedilo: »Ne nujno: pri $x + y = 1$, $x + y = 2$ je $\det A = 0$, $\det A_1 = 1 \cdot 1 - 1 \cdot 2 = -1$.« -/
theorem kviz_ne_nujno : (!![1, 1; 1, (1 : ℝ)]).det = 0 ∧ ((!![1, 1; 1, (1 : ℝ)]).updateCol 0 ![1, 2]).det = 1 * 1 - 1 * 2 ∧
    (1 * 1 - 1 * 2 : ℝ) = -1 := by
  rw [(zam2 _ _ _ _ _ _).1, Matrix.det_fin_two_of, Matrix.det_fin_two_of]; norm_num

/-- Kviz 3: iz det Aᵢ = xᵢ det A pri det A = 0 ne dobimo xᵢ.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#kviz-razlaga
besedilo: »Iz $\det A_i = x_i \det A$ pri $\det A = 0$ dobimo le $\det A_i = 0$ ali protislovje, vrednosti $x_i$ pa ne.« -/
theorem kviz_razlaga (d D x : ℝ) (hD : D = 0) : (d = x * D ↔ d = 0) ∧ (d ≠ 0 → ¬ ∃ y, d = y * D) ∧
    (d = 0 → ∀ y, d = y * D) := by
  subst hD; simp

example := (kviz_razlaga 1 0 2 rfl).2.1 one_ne_zero
example := (kviz_razlaga 0 0 2 rfl).2.2 rfl

/-- Kviz 4: iz količnika produkt.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#kviz-produkt
besedilo: »Iz $x = \dfrac{\det A_1}{\det A}$ sledi $\det A_1 = x \det A$.« -/
theorem kviz_produkt (x d1 d : ℝ) (hd : d ≠ 0) : x = d1 / d ↔ d1 = x * d := by
  rw [eq_div_iff hd, eq_comm]

example := kviz_produkt 3 12 4 (by norm_num)

/-- Kviz 4: zveza je množenje.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#kviz-zveza
besedilo: »Zveza je množenje: $\det A_i = x_i \det A$.« -/
theorem kviz_zveza (A : Matrix (Fin 2) (Fin 2) ℝ) (b x : Fin 2 → ℝ) (h : A *ᵥ x = b) (i : Fin 2) :
    (A.updateCol i b).det = x i * A.det := kljuc A b x h i

example := kviz_zveza (1 : Matrix (Fin 2) (Fin 2) ℝ) 0 0 (by simp) 0

/-- Kviz 4: vrednosti.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#kviz-vrednosti
besedilo: »$\det A_1 = 3 \cdot 4 = 12$ in $\det A_2 = (-1) \cdot 4 = -4$.« -/
theorem kviz_vrednosti (A : Matrix (Fin 2) (Fin 2) ℝ) (b : Fin 2 → ℝ) (hA : A.det = 4) (h : A *ᵥ ![3, -1] = b) :
    (A.updateCol 0 b).det = 3 * 4 ∧ (3 * 4 : ℝ) = 12 ∧ (A.updateCol 1 b).det = (-1) * 4 ∧ ((-1) * 4 : ℝ) = -4 := by
  rw [kljuc A b _ h 0, kljuc A b _ h 1, hA]; norm_num

example := kviz_vrednosti (A := !![4, 0; 0, 1]) (b := ![12, -1]) (hA := by simp) (h := by rw [sis2]; norm_num)

/-- Pomožno: determinanta sistema s parametrom k.
pomozno -/
theorem det_k (k : ℝ) : (!![k, 2; 2, k]).det = k ^ 2 - 4 := by rw [Matrix.det_fin_two_of]; ring

/-- Kviz 5: dve rešitvi.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#kviz-k-dve
besedilo: »Enačba $k^2 - 4 = 0$ ima dve rešitvi. Pozabil si na $k = -2$.« -/
theorem kviz_k_dve (k : ℝ) : (k ^ 2 - 4 = 0 ↔ (k = 2 ∨ k = -2)) ∧ (2 : ℝ) ≠ -2 := by
  refine ⟨?_, by norm_num⟩
  rw [show k ^ 2 - 4 = (k - 2) * (k + 2) by ring, mul_eq_zero, sub_eq_zero, eq_neg_iff_add_eq_zero]

/-- Kviz 5: k = 0.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#kviz-k-nic
besedilo: »Pri $k = 0$ je $\det A = 0 - 4 = -4 \neq 0$, zato je rešitev ena sama.« -/
theorem kviz_k_nic : (!![0, 2; 2, (0 : ℝ)]).det = 0 - 4 ∧ (0 - 4 : ℝ) = -4 ∧ (-4 : ℝ) ≠ 0 ∧
    ∃! v, !![0, 2; 2, (0 : ℝ)] *ᵥ v = ![1, 3] := by
  have h := det_k 0
  exact ⟨by rw [h]; norm_num, by norm_num, by norm_num, ena _ (by rw [h]; norm_num) _⟩

/-- Kviz 5: k = 4.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#kviz-k-stiri
besedilo: »To je število $4$ iz $\det A = k^2 - 4$, ne njegova ničla. Pri $k = 4$ je $\det A = 12$.« -/
theorem kviz_k_stiri : (∀ k : ℝ, (!![k, 2; 2, k]).det = k ^ 2 - 4) ∧ (4 ^ 2 - 4 : ℝ) ≠ 0 ∧
    (!![4, 2; 2, (4 : ℝ)]).det = 12 := by
  refine ⟨det_k, by norm_num, by rw [det_k]; norm_num⟩

/-- Kviz 5: razlaga.
trditev: UNI-UPFAMNIT-ALG1/cramerjevo-pravilo#kviz-k-razlaga
besedilo: »$\det A = k^2 - 4 = 0$ pri $k = \pm 2$. Za vse druge $k$ Cramer da eno samo rešitev.« -/
theorem kviz_k_razlaga (k : ℝ) : (!![k, 2; 2, k]).det = k ^ 2 - 4 ∧ (k ^ 2 - 4 = 0 ↔ (k = 2 ∨ k = -2)) ∧
    (¬ (k = 2 ∨ k = -2) → ∃! v, !![k, 2; 2, k] *ᵥ v = ![1, 3]) :=
  ⟨det_k k, (kviz_k_dve k).1, fun h => ena _ (by rw [det_k]; exact fun h' => h ((kviz_k_dve k).1.mp h')) _⟩

example := (kviz_k_razlaga 0).2.2 (by norm_num)

end Evklid.Lekcije.UNI_UPFAMNIT_ALG1.CramerjevoPravilo
