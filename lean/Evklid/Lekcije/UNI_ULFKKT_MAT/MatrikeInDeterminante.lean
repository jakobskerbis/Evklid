/-
vir: content/lessons/UNI-ULFKKT-MAT/matrike-in-determinante.md
sha256: 8da34f12161d3568f4967f4a94e4370acff7030a13e3feac7bd0ab8f85d8fe2e
Model: matrike so `Matrix (Fin m) (Fin n) ℝ` (indeksi tečejo od 0, v lekciji od 1; predznak (-1)^(i+j) je zato
isti). `Obrnljiva A` je definicija iz lekcije (obstaja X z AX = XA = I), `Kof A i j` = (-1)^(i+j) krat determinanta
matrike brez i-te vrstice in j-tega stolpca, prirejenka je transponirana matrika kofaktorjev (enaka Mathlibovi
`adjugate`), A⁻¹ je Mathlibova inverzna matrika. Enote (L/mol/cm, mol/L) so izpuščene.
Lean: `A⁻¹` je za neobrnljivo matriko ničelna matrika; trditve o inverzu imajo zato pogoj det A ≠ 0.
Ni v Leanu: uvod in opisi (kaj je matrika, oznake velikosti), Sarrusovo pravilo in nasveti za ročno računanje,
Gauss-Jordanov postopek kot algoritem, število operacij, orientacija in risba paralelograma, zgodbe o snovnih
bilancah in stehiometriji, slaba pogojenost, vrstice, ki le naštevajo, kaj znati za izpit.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_MAT.MatrikeInDeterminante

open Matrix

/-- Obrnljiva matrika po definiciji iz lekcije: obstaja X, da je AX = XA = I. -/
def Obrnljiva {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : Prop :=
  ∃ X : Matrix (Fin n) (Fin n) ℝ, A * X = 1 ∧ X * A = 1

/-- Kofaktor: (-1)^(i+j) krat determinanta matrike brez i-te vrstice in j-tega stolpca. -/
noncomputable def Kof {n : ℕ} (A : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ) (i j : Fin (n + 1)) : ℝ :=
  (-1) ^ (i + j : ℕ) * (A.submatrix i.succAbove j.succAbove).det

/-! ## Razlaga 1–3: operacije -/

/-- Transponirana matrika.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#transponirana
besedilo: »**Transponirana** matrika $A^T$ nastane, ko vrstice zapišemo kot stolpce: $(A^T)_{ij} = a_{ji}$.« -/
theorem transponirana {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (i : Fin n) (j : Fin m) : Aᵀ i j = A j i := rfl

/-- Seštevanje in množenje s skalarjem po elementih, z računskimi zakoni.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#sestevanje
besedilo: »Seštevamo samo matriki enake velikosti, in to po elementih: $(A + B)_{ij} = a_{ij} + b_{ij}$. Pri množenju s številom $\lambda$ pomnožimo vsak element: $(\lambda A)_{ij} = \lambda a_{ij}$. Ti operaciji se obnašata kot pri številih (komutativnost, asociativnost, distributivnost).« -/
theorem sestevanje {m n : ℕ} (A B C : Matrix (Fin m) (Fin n) ℝ) (l k : ℝ) :
    (∀ i j, (A + B) i j = A i j + B i j) ∧ (∀ i j, (l • A) i j = l * A i j) ∧ A + B = B + A ∧
      (A + B) + C = A + (B + C) ∧ l • (A + B) = l • A + l • B ∧ (l + k) • A = l • A + k • A ∧
      l • (k • A) = (l * k) • A :=
  ⟨fun _ _ => rfl, fun _ _ => rfl, add_comm _ _, add_assoc _ _ _, smul_add _ _ _, add_smul _ _ _,
    smul_smul _ _ _⟩

/-- Produkt matrik: vrstica krat stolpec.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#produkt
besedilo: »$$(AB)_{ij} = \sum_{k=1}^{n} a_{ik} b_{kj} = a_{i1}b_{1j} + a_{i2}b_{2j} + \dots + a_{in}b_{nj}.$$« -/
theorem produkt {m n p : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (B : Matrix (Fin n) (Fin p) ℝ) (i : Fin m)
    (j : Fin p) : (A * B) i j = ∑ k, A i k * B k j := rfl

/-- Množenje ni komutativno (protiprimer).
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#ni-komutativno
besedilo: »Množenje **ni komutativno**: v splošnem je $AB \neq BA$« -/
theorem ni_komutativno : ¬ ∀ A B : Matrix (Fin 2) (Fin 2) ℝ, A * B = B * A := by
  intro h
  have := congrFun (congrFun (h !![2, 1; 3, -1] !![1, 4; 0, 2]) 0) 0
  norm_num [Matrix.mul_fin_two] at this

/-- Asociativnost in distributivnost produkta.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#asociativnost
besedilo: »Velja asociativnost $(AB)C = A(BC)$ in distributivnost $A(B + C) = AB + AC$.« -/
theorem asociativnost {m n p q : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (B D : Matrix (Fin n) (Fin p) ℝ)
    (C : Matrix (Fin p) (Fin q) ℝ) : (A * B) * C = A * (B * C) ∧ A * (B + D) = A * B + A * D :=
  ⟨Matrix.mul_assoc _ _ _, Matrix.mul_add _ _ _⟩

/-- Enotska matrika je enota za množenje.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#enotska
besedilo: »$AI = IA = A$, enotska matrika je »enica«« -/
theorem enotska {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : A * 1 = A ∧ 1 * A = A := ⟨mul_one _, one_mul _⟩

/-- Iz AB = 0 ne sledi A = 0 ali B = 0 (protiprimer).
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#delitelji-nica
besedilo: »Iz $AB = 0$ **ne** sledi $A = 0$ ali $B = 0$.« -/
theorem delitelji_nica : ¬ ∀ A B : Matrix (Fin 2) (Fin 2) ℝ, A * B = 0 → A = 0 ∨ B = 0 := by
  intro h
  rcases h !![1, 0; 0, 0] !![0, 0; 0, 1] (by ext i j; fin_cases i <;> fin_cases j <;> simp) with h | h
  · simpa using congrFun (congrFun h 0) 0
  · simpa using congrFun (congrFun h 1) 1

/-- Transponiranje produkta obrne vrstni red (z dokazom po elementih).
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#transponiran-produkt
besedilo: »$(AB)^T = B^T A^T$ (vrstni red se obrne). *Dokaz:* $\big((AB)^T\big)_{ij} = (AB)_{ji} = \sum_k a_{jk}b_{ki} = \sum_k (B^T)_{ik}(A^T)_{kj} = (B^TA^T)_{ij}$.« -/
theorem transponiran_produkt {m n p : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (B : Matrix (Fin n) (Fin p) ℝ) :
    (A * B)ᵀ = Bᵀ * Aᵀ ∧ ∀ i j, (A * B)ᵀ i j = (A * B) j i ∧ (A * B) j i = ∑ k, A j k * B k i ∧
      ∑ k, A j k * B k i = ∑ k, Bᵀ i k * Aᵀ k j ∧ ∑ k, Bᵀ i k * Aᵀ k j = (Bᵀ * Aᵀ) i j :=
  ⟨Matrix.transpose_mul _ _, fun _ _ => ⟨rfl, rfl, Finset.sum_congr rfl fun _ _ => mul_comm _ _, rfl⟩⟩

/-- Kvadrat vsote matrik.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#kvadrat-vsote
besedilo: »Z distributivnostjo je $(A + B)^2 = A^2 + AB + BA + B^2$, kar je enako $A^2 + 2AB + B^2$ le, če je $AB = BA$.« -/
theorem kvadrat_vsote {n : ℕ} (A B : Matrix (Fin n) (Fin n) ℝ) :
    (A + B) ^ 2 = A ^ 2 + A * B + B * A + B ^ 2 ∧
      ((A + B) ^ 2 = A ^ 2 + 2 * (A * B) + B ^ 2 ↔ A * B = B * A) := by
  have h : (A + B) ^ 2 = A ^ 2 + A * B + B * A + B ^ 2 := by noncomm_ring
  refine ⟨h, ?_⟩
  rw [h, two_mul, ← add_assoc, add_left_inj, add_right_inj]
  exact eq_comm

/-! ## Razlaga 4–5: determinanta -/

/-- Determinanta reda 2.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#det-2
besedilo: »$$\det A = \begin{vmatrix} a & b \\ c & d \end{vmatrix} = ad - bc.$$« -/
theorem det_2 (a b c d : ℝ) : det !![a, b; c, d] = a * d - b * c := Matrix.det_fin_two_of _ _ _ _

/-- Determinanta reda 3: razvoj po prvi vrstici.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#det-3
besedilo: »$$\det A = a_{11} \begin{vmatrix} a_{22} & a_{23} \\ a_{32} & a_{33} \end{vmatrix} - a_{12} \begin{vmatrix} a_{21} & a_{23} \\ a_{31} & a_{33} \end{vmatrix} + a_{13} \begin{vmatrix} a_{21} & a_{22} \\ a_{31} & a_{32} \end{vmatrix}.$$« -/
theorem det_3 (A : Matrix (Fin 3) (Fin 3) ℝ) :
    A.det = A 0 0 * det !![A 1 1, A 1 2; A 2 1, A 2 2] - A 0 1 * det !![A 1 0, A 1 2; A 2 0, A 2 2] +
      A 0 2 * det !![A 1 0, A 1 1; A 2 0, A 2 1] := by
  simp only [Matrix.det_fin_two_of, Matrix.det_fin_three]; ring

/-- Prirejenka je transponirana matrika kofaktorjev.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#prirejenka
besedilo: »**prirejenka** $\operatorname{adj} A = [C_{ij}]^T$ transponirana matrika kofaktorjev« -/
theorem prirejenka {n : ℕ} (A : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ) :
    A.adjugate = (Matrix.of (Kof A))ᵀ ∧ (A.det ≠ 0 → A⁻¹ = (1 / A.det) • (Matrix.of (Kof A))ᵀ) := by
  have h : A.adjugate = (Matrix.of (Kof A))ᵀ := by
    ext i j
    rw [Matrix.adjugate_fin_succ_eq_det_submatrix]; rfl
  refine ⟨h, fun _ => ?_⟩
  rw [← h, Matrix.inv_def, Ring.inverse_eq_inv', one_div]

example := (prirejenka (1 : Matrix (Fin 2) (Fin 2) ℝ)).2 (by simp)

/-- Laplaceov razvoj po vrstici in stolpcu ter razvoj s tujimi kofaktorji.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#laplace
besedilo: »Naj bo $A$ kvadratna matrika reda $n \ge 2$. Potem za vsako vrstico $i$ velja $\det A = \sum_{j=1}^n a_{ij} C_{ij}$ in za vsak stolpec $j$ velja $\det A = \sum_{i=1}^n a_{ij} C_{ij}$. Če pa vrstico $i$ pomnožimo s kofaktorji **druge** vrstice $k \neq i$, je $\sum_j a_{ij}C_{kj} = 0$« -/
theorem laplace {n : ℕ} (A : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ) :
    (∀ i, A.det = ∑ j, A i j * Kof A i j) ∧ (∀ j, A.det = ∑ i, A i j * Kof A i j) ∧
      ∀ i k, k ≠ i → ∑ j, A i j * Kof A k j = 0 := by
  refine ⟨fun i => ?_, fun j => ?_, fun i k h => ?_⟩
  · rw [Matrix.det_succ_row A i]; exact Finset.sum_congr rfl fun j _ => by rw [Kof]; ring
  · rw [Matrix.det_succ_column A j]; exact Finset.sum_congr rfl fun i _ => by rw [Kof]; ring
  · have := congrFun (congrFun (Matrix.mul_adjugate A) i) k
    rw [(prirejenka A).1] at this
    simpa [Matrix.mul_apply, Matrix.one_apply, h.symm] using this

example := (laplace (!![1, 2; 3, (4 : ℝ)])).2.2 0 1 (by decide)

/-- Transponiranje ne spremeni determinante.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#det-transponirane
besedilo: »- $\det A^T = \det A$, zato vse, kar velja za vrstice, velja tudi za stolpce.« -/
theorem det_transponirane {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : Aᵀ.det = A.det := Matrix.det_transpose _

/-- Zamenjava dveh vrstic spremeni predznak (tudi v povzetku).
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#lastnosti-povzetek
besedilo: »- Lastnosti: $\det A^T = \det A$, zamenjava vrstic spremeni predznak, prištevanje večkratnika vrstice ne spremeni determinante, $\det(AB) = \det A \det B$, $\det(\lambda A) = \lambda^n \det A$.« -/
theorem lastnosti_povzetek {n : ℕ} (A B : Matrix (Fin n) (Fin n) ℝ) (l : ℝ) :
    Aᵀ.det = A.det ∧ (∀ i j, i ≠ j → (A.submatrix (Equiv.swap i j) id).det = -A.det) ∧
      (∀ i j, i ≠ j → (A.updateRow i (A i + l • A j)).det = A.det) ∧ (A * B).det = A.det * B.det ∧
      (l • A).det = l ^ n * A.det := by
  refine ⟨Matrix.det_transpose _, fun i j h => ?_, fun i j h => Matrix.det_updateRow_add_smul_self _ h _,
    Matrix.det_mul _ _, by rw [Matrix.det_smul, Fintype.card_fin]⟩
  rw [Matrix.det_permute, Equiv.Perm.sign_swap h]; simp

example := (lastnosti_povzetek (!![1, 2; 3, (4 : ℝ)]) 1 5).2.1 0 1 (by decide)
example := (lastnosti_povzetek (!![1, 2; 3, (4 : ℝ)]) 1 5).2.2.1 0 1 (by decide)

/-- Množenje ene vrstice in cele matrike s številom.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#det-skalar
besedilo: »Če eno vrstico pomnožimo z $\lambda$, se determinanta pomnoži z $\lambda$. Zato je $\det(\lambda A) = \lambda^n \det A$.« -/
theorem det_skalar {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (l : ℝ) :
    (∀ i, (A.updateRow i (l • A i)).det = l * A.det) ∧ (l • A).det = l ^ n * A.det := by
  refine ⟨fun i => ?_, by rw [Matrix.det_smul, Fintype.card_fin]⟩
  rw [Matrix.det_updateRow_smul, Matrix.updateRow_eq_self]

/-- Prištevanje večkratnika druge vrstice: razcep po linearnosti, drugi člen ima dve enaki vrstici.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#pristevanje-vrstice
besedilo: »Če neki vrstici prištejemo večkratnik druge vrstice, se determinanta **ne** spremeni. *Utemeljitev:* determinanta je linearna v vsaki vrstici (to se vidi iz Laplaceovega razvoja po tej vrstici), zato se razcepi na $\det A + \lambda \det A'$, kjer ima $A'$ dve enaki vrstici in je $\det A' = 0$.« -/
theorem pristevanje_vrstice {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (l : ℝ) (i j : Fin n) (h : i ≠ j) :
    (∀ (u v : Fin n → ℝ) (s t : ℝ), (A.updateRow i (s • u + t • v)).det =
      s * (A.updateRow i u).det + t * (A.updateRow i v).det) ∧
    (A.updateRow i (A i + l • A j)).det = A.det + l * (A.updateRow i (A j)).det ∧
      (A.updateRow i (A j)).det = 0 ∧ (A.updateRow i (A i + l • A j)).det = A.det := by
  have h0 : (A.updateRow i (A j)).det = 0 := Matrix.det_updateRow_eq_zero h.symm
  have h1 := Matrix.det_updateRow_add_smul_self A h l
  refine ⟨fun u v s t => ?_, by rw [h1, h0]; ring, h0, h1⟩
  rw [Matrix.det_updateRow_add, Matrix.det_updateRow_smul, Matrix.det_updateRow_smul]

example := pristevanje_vrstice (!![1, 2; 3, (4 : ℝ)]) 5 0 1 (by decide)

/-- Ničelna vrstica, sorazmerni vrstici, enaki vrstici.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#nicelna-vrstica
besedilo: »Če ima matrika ničelno vrstico ali dve enaki (sorazmerni) vrstici, je $\det A = 0$.« -/
theorem nicelna_vrstica {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) :
    (∀ i, A i = 0 → A.det = 0) ∧ (∀ i j, i ≠ j → A i = A j → A.det = 0) ∧
      ∀ i j, i ≠ j → ∀ c : ℝ, A i = c • A j → A.det = 0 := by
  refine ⟨fun i h => Matrix.det_eq_zero_of_row_eq_zero i (fun j => congrFun h j),
    fun i j h e => Matrix.det_zero_of_row_eq h e, fun i j h c e => ?_⟩
  have h0 : (A.updateRow i (A j)).det = 0 := Matrix.det_updateRow_eq_zero h.symm
  have h1 : A.updateRow i (c • A j) = A := by rw [← e, Matrix.updateRow_eq_self]
  rw [← h1, Matrix.det_updateRow_smul, h0, mul_zero]

example := (nicelna_vrstica (!![0, 0; 3, (4 : ℝ)])).1 0 (by ext j; fin_cases j <;> rfl)
example := (nicelna_vrstica (!![3, 4; 3, (4 : ℝ)])).2.1 0 1 (by decide) (by ext j; fin_cases j <;> rfl)
example := (nicelna_vrstica (!![6, 8; 3, (4 : ℝ)])).2.2 0 1 (by decide) 2
  (by ext j; fin_cases j <;> norm_num [Matrix.of_apply])

/-- Determinanta trikotne matrike (zgornje ali spodnje) je produkt diagonale.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#det-trikotne
besedilo: »Determinanta trikotne matrike je produkt diagonalnih elementov.« -/
theorem det_trikotne {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) :
    ((∀ i j, j < i → A i j = 0) → A.det = ∏ i, A i i) ∧ ((∀ i j, i < j → A i j = 0) → A.det = ∏ i, A i i) :=
  ⟨fun h => Matrix.det_of_isUpperTriangular fun i j hij => h i j hij, fun h => Matrix.det_of_isLowerTriangular A fun i j hij => h i j hij⟩

example := (det_trikotne (1 : Matrix (Fin 2) (Fin 2) ℝ)).1 (fun _ _ h => Matrix.one_apply_ne h.ne')
example := (det_trikotne (1 : Matrix (Fin 2) (Fin 2) ℝ)).2 (fun _ _ h => Matrix.one_apply_ne h.ne)

/-- Determinanta produkta; vsota determinant ni determinanta vsote.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#det-produkta
besedilo: »$\det(AB) = \det A \cdot \det B$ (a v splošnem $\det(A + B) \neq \det A + \det B$).« -/
theorem det_produkta : (∀ (n : ℕ) (A B : Matrix (Fin n) (Fin n) ℝ), (A * B).det = A.det * B.det) ∧
    ¬ ∀ A B : Matrix (Fin 2) (Fin 2) ℝ, (A + B).det = A.det + B.det := by
  refine ⟨fun _ _ _ => Matrix.det_mul _ _, fun h => ?_⟩
  have := h !![1, 0; 0, 1] !![1, 0; 0, 1]
  norm_num [Matrix.det_fin_two] at this

/-- Primer prevedbe na trikotno obliko.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#trikotna-oblika
besedilo: »v matriki $\begin{bmatrix} 1 & 2 & 1 \\ 2 & 5 & 3 \\ 1 & 4 & 6 \end{bmatrix}$ od druge vrstice odštejemo dvakratnik prve, od tretje pa prvo vrstico, in dobimo $\begin{bmatrix} 1 & 2 & 1 \\ 0 & 1 & 1 \\ 0 & 2 & 5 \end{bmatrix}$. Nato od tretje vrstice odštejemo dvakratnik druge: $\begin{bmatrix} 1 & 2 & 1 \\ 0 & 1 & 1 \\ 0 & 0 & 3 \end{bmatrix}$. Nobena od teh operacij ne spremeni determinante, zato je $\det = 1 \cdot 1 \cdot 3 = 3$.« -/
theorem trikotna_oblika :
    (!![1, 2, 1; 2 - 2 * 1, 5 - 2 * 2, 3 - 2 * 1; 1 - 1, 4 - 2, 6 - 1] : Matrix (Fin 3) (Fin 3) ℝ) =
      !![1, 2, 1; 0, 1, 1; 0, 2, 5] ∧
    (!![1, 2, 1; 0, 1, 1; 0 - 2 * 0, 2 - 2 * 1, 5 - 2 * 1] : Matrix (Fin 3) (Fin 3) ℝ) =
      !![1, 2, 1; 0, 1, 1; 0, 0, 3] ∧
    det !![1, 2, 1; 2, 5, 3; 1, 4, (6 : ℝ)] = det !![1, 2, 1; 0, 1, 1; 0, 2, (5 : ℝ)] ∧
    det !![1, 2, 1; 0, 1, 1; 0, 2, (5 : ℝ)] = det !![1, 2, 1; 0, 1, 1; 0, 0, (3 : ℝ)] ∧
    det !![1, 2, 1; 0, 1, 1; 0, 0, (3 : ℝ)] = 1 * 1 * 3 ∧ det !![1, 2, 1; 2, 5, 3; 1, 4, (6 : ℝ)] = 3 := by
  refine ⟨by norm_num, by norm_num, ?_, ?_, ?_, ?_⟩ <;> norm_num [Matrix.det_fin_three]

/-! ## Razlaga 6: inverzna matrika -/

/-- Enoličnost inverza.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#enolicnost-inverza
besedilo: »Takšna $X$ je ena sama: če sta $X$ in $Y$ inverza, je $X = XI = X(AY) = (XA)Y = Y$.« -/
theorem enolicnost_inverza {n : ℕ} (A X Y : Matrix (Fin n) (Fin n) ℝ) (hX : A * X = 1 ∧ X * A = 1)
    (hY : A * Y = 1 ∧ Y * A = 1) : X = Y := by
  calc X = X * 1 := (mul_one X).symm
    _ = X * (A * Y) := by rw [hY.1]
    _ = (X * A) * Y := (Matrix.mul_assoc _ _ _).symm
    _ = Y := by rw [hX.2, one_mul]

example := enolicnost_inverza (1 : Matrix (Fin 2) (Fin 2) ℝ) 1 1 (by simp) (by simp)

/-- Obrnljivost je natanko neničelna determinanta.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#obrnljiva-det
besedilo: »$$A \text{ obrnljiva} \iff \det A \neq 0,$$« -/
theorem obrnljiva_det {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : Obrnljiva A ↔ A.det ≠ 0 := by
  constructor
  · rintro ⟨X, h, -⟩ h0
    have := congrArg Matrix.det h
    rw [Matrix.det_mul, h0, zero_mul, Matrix.det_one] at this
    exact zero_ne_one this
  · intro h
    have hu : IsUnit A.det := isUnit_iff_ne_zero.mpr h
    exact ⟨A⁻¹, Matrix.mul_nonsing_inv A hu, Matrix.nonsing_inv_mul A hu⟩

/-- Pomožno: A⁻¹ je inverz, njegova determinanta je 1/det A.
pomozno -/
theorem inverz {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : A.det ≠ 0) :
    A * A⁻¹ = 1 ∧ A⁻¹ * A = 1 ∧ A⁻¹.det = 1 / A.det := by
  have hu : IsUnit A.det := isUnit_iff_ne_zero.mpr h
  refine ⟨Matrix.mul_nonsing_inv A hu, Matrix.nonsing_inv_mul A hu, ?_⟩
  rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv', one_div]

/-- Dokaz izreka o obrnljivosti po korakih.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#dokaz-obrnljivosti
besedilo: »($\Rightarrow$) $1 = \det I = \det(AA^{-1}) = \det A \cdot \det A^{-1}$, zato $\det A \neq 0$ in $\det A^{-1} = 1/\det A$. ($\Leftarrow$) Po Laplaceovem izreku je $(A\operatorname{adj} A)_{ik} = \sum_j a_{ij}C_{kj}$ enako $\det A$ za $i = k$ in $0$ za $i \neq k$, torej $A\operatorname{adj} A = (\det A)I$; enako $\operatorname{adj} A \cdot A = (\det A)I$.« -/
theorem dokaz_obrnljivosti {n : ℕ} (A : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ) :
    (∀ X, A * X = 1 → 1 = (A * X).det ∧ (A * X).det = A.det * X.det ∧ A.det ≠ 0 ∧ X.det = 1 / A.det) ∧
      (∀ i k, (A * A.adjugate) i k = ∑ j, A i j * Kof A k j ∧
        ∑ j, A i j * Kof A k j = if i = k then A.det else 0) ∧
      A * A.adjugate = A.det • 1 ∧ A.adjugate * A = A.det • 1 := by
  refine ⟨fun X h => ?_, fun i k => ?_, Matrix.mul_adjugate A, Matrix.adjugate_mul A⟩
  · have h1 : A.det * X.det = 1 := by rw [← Matrix.det_mul, h, Matrix.det_one]
    have h0 : A.det ≠ 0 := left_ne_zero_of_mul_eq_one h1
    refine ⟨by rw [h, Matrix.det_one], Matrix.det_mul _ _, h0, ?_⟩
    rw [eq_div_iff h0, mul_comm, h1]
  · have e : (A * A.adjugate) i k = ∑ j, A i j * Kof A k j := by
      rw [(prirejenka A).1]; rfl
    refine ⟨e, ?_⟩
    rw [← e, Matrix.mul_adjugate]
    simp [Matrix.one_apply]

example := (dokaz_obrnljivosti (1 : Matrix (Fin 2) (Fin 2) ℝ)).1 1 (by simp)

/-- Inverz matrike reda 2.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#inverz-2
besedilo: »Za $2 \times 2$: $\begin{bmatrix} a & b \\ c & d \end{bmatrix}^{-1} = \dfrac{1}{ad - bc} \begin{bmatrix} d & -b \\ -c & a \end{bmatrix}$« -/
theorem inverz_2 (a b c d : ℝ) (_h : a * d - b * c ≠ 0) :
    (!![a, b; c, d])⁻¹ = (1 / (a * d - b * c)) • !![d, -b; -c, a] := by
  rw [Matrix.inv_def, Matrix.adjugate_fin_two_of, Matrix.det_fin_two_of, Ring.inverse_eq_inv', one_div]

example := inverz_2 4 7 2 6 (by norm_num)

/-- Ista formula pri Primeru 2, skupaj z rešitvijo sistema x = A⁻¹b.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#inverz-2-formula
besedilo: »$\begin{bmatrix} a & b \\ c & d \end{bmatrix}^{-1} = \dfrac{1}{ad - bc} \begin{bmatrix} d & -b \\ -c & a \end{bmatrix}$, $\vec{x} = A^{-1}\vec{b}$« -/
theorem inverz_2_formula (a b c d : ℝ) (h : a * d - b * c ≠ 0) (x v : Fin 2 → ℝ) :
    (!![a, b; c, d])⁻¹ = (1 / (a * d - b * c)) • !![d, -b; -c, a] ∧
      (!![a, b; c, d] *ᵥ x = v ↔ x = (!![a, b; c, d])⁻¹ *ᵥ v) := by
  have h' : det !![a, b; c, d] ≠ 0 := by rwa [Matrix.det_fin_two_of]
  refine ⟨inverz_2 a b c d h, fun e => ?_, fun e => ?_⟩
  · rw [← e, Matrix.mulVec_mulVec, (inverz _ h').2.1, Matrix.one_mulVec]
  · rw [e, Matrix.mulVec_mulVec, (inverz _ h').1, Matrix.one_mulVec]

example := inverz_2_formula 4 7 2 6 (by norm_num) ![1, 2] ![3, 4]

/-- Pravila za inverz.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#pravila-inverz
besedilo: »Pravila za obrnljivi $A$, $B$ istega reda: $(AB)^{-1} = B^{-1}A^{-1}$ (*dokaz:* $(AB)(B^{-1}A^{-1}) = AIA^{-1} = I$ in enako z druge strani), $(A^T)^{-1} = (A^{-1})^T$, $\det A^{-1} = 1/\det A$.« -/
theorem pravila_inverz {n : ℕ} (A B : Matrix (Fin n) (Fin n) ℝ) (hA : Obrnljiva A) (hB : Obrnljiva B) :
    (A * B)⁻¹ = B⁻¹ * A⁻¹ ∧ (A * B) * (B⁻¹ * A⁻¹) = A * 1 * A⁻¹ ∧ A * 1 * A⁻¹ = 1 ∧
      (B⁻¹ * A⁻¹) * (A * B) = 1 ∧ (Aᵀ)⁻¹ = (A⁻¹)ᵀ ∧ A⁻¹.det = 1 / A.det := by
  obtain ⟨a1, a2, a3⟩ := inverz A ((obrnljiva_det A).mp hA)
  obtain ⟨b1, b2, -⟩ := inverz B ((obrnljiva_det B).mp hB)
  refine ⟨Matrix.mul_inv_rev _ _, ?_, by rw [mul_one, a1], ?_, (Matrix.transpose_nonsing_inv A).symm, a3⟩
  · rw [← b1]; simp only [Matrix.mul_assoc]
  · calc B⁻¹ * A⁻¹ * (A * B) = B⁻¹ * (A⁻¹ * A) * B := by simp only [Matrix.mul_assoc]
      _ = 1 := by rw [a2, mul_one, b2]

example := pravila_inverz (1 : Matrix (Fin 2) (Fin 2) ℝ) 1 ⟨1, by simp⟩ ⟨1, by simp⟩

/-- Bolj natančno: zakaj je (AB)⁻¹ = B⁻¹A⁻¹.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#inverz-produkta
besedilo: »Izračunamo $(AB)(B^{-1}A^{-1}) = A(BB^{-1})A^{-1} = AIA^{-1} = AA^{-1} = I$ in podobno $(B^{-1}A^{-1})(AB) = I$.« -/
theorem inverz_produkta {n : ℕ} (A B : Matrix (Fin n) (Fin n) ℝ) (hA : Obrnljiva A) (hB : Obrnljiva B) :
    (A * B) * (B⁻¹ * A⁻¹) = A * (B * B⁻¹) * A⁻¹ ∧ A * (B * B⁻¹) * A⁻¹ = A * 1 * A⁻¹ ∧ A * 1 * A⁻¹ = A * A⁻¹ ∧
      A * A⁻¹ = 1 ∧ (B⁻¹ * A⁻¹) * (A * B) = 1 := by
  have a1 := (inverz A ((obrnljiva_det A).mp hA)).1
  have b1 := (inverz B ((obrnljiva_det B).mp hB)).1
  exact ⟨by simp only [Matrix.mul_assoc], by rw [b1], by rw [mul_one], a1,
    (pravila_inverz A B hA hB).2.2.2.1⟩

example := inverz_produkta (1 : Matrix (Fin 2) (Fin 2) ℝ) 1 ⟨1, by simp⟩ ⟨1, by simp⟩

/-- Rešljivost kvadratnega sistema, Cramerjevo pravilo, homogeni sistem.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#sistemi
besedilo: »Naj bo $A$ kvadratna. Če je $\det A \neq 0$, ima sistem $A\vec{x} = \vec{b}$ za vsak $\vec{b}$ natanko eno rešitev $\vec{x} = A^{-1}\vec{b}$; po **Cramerjevem pravilu** je $x_j = \det A_j/\det A$, kjer $A_j$ dobimo, ko $j$-ti stolpec zamenjamo z $\vec{b}$. Homogeni sistem $A\vec{x} = \vec{0}$ ima netrivialno rešitev natanko tedaj, ko je $\det A = 0$.« -/
theorem sistemi {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) :
    (A.det ≠ 0 → ∀ b x : Fin n → ℝ, (A *ᵥ x = b ↔ x = A⁻¹ *ᵥ b) ∧
      (A *ᵥ x = b ↔ ∀ j, x j = (A.updateCol j b).det / A.det)) ∧
      ((∃ x : Fin n → ℝ, x ≠ 0 ∧ A *ᵥ x = 0) ↔ A.det = 0) := by
  refine ⟨fun h b x => ?_, Matrix.exists_mulVec_eq_zero_iff⟩
  obtain ⟨a1, a2, -⟩ := inverz A h
  have e1 : A *ᵥ x = b ↔ x = A⁻¹ *ᵥ b :=
    ⟨fun e => by rw [← e, Matrix.mulVec_mulVec, a2, Matrix.one_mulVec],
      fun e => by rw [e, Matrix.mulVec_mulVec, a1, Matrix.one_mulVec]⟩
  refine ⟨e1, e1.trans ?_⟩
  have e2 : ∀ j, (A⁻¹ *ᵥ b) j = (A.updateCol j b).det / A.det := by
    intro j
    rw [Matrix.inv_def, Matrix.smul_mulVec, ← Matrix.cramer_eq_adjugate_mulVec, Ring.inverse_eq_inv',
      Pi.smul_apply, Matrix.cramer_apply, smul_eq_mul, div_eq_inv_mul]
  rw [funext_iff]
  simp only [e2]

example := (sistemi (1 : Matrix (Fin 2) (Fin 2) ℝ)).1 (by simp) ![1, 2] ![1, 2]

/-- Bolj natančno: Cramerjevo pravilo.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#cramer
besedilo: »Če je $\det A \neq 0$, je rešitev sistema $A\vec{x} = \vec{b}$ enaka $x_j = \det A_j / \det A$, kjer $A_j$ dobimo, ko $j$-ti stolpec matrike $A$ zamenjamo z $\vec{b}$.« -/
theorem cramer {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : A.det ≠ 0) (b x : Fin n → ℝ) :
    A *ᵥ x = b ↔ ∀ j, x j = (A.updateCol j b).det / A.det := ((sistemi A).1 h b x).2

example := cramer (1 : Matrix (Fin 2) (Fin 2) ℝ) (by simp) ![1, 2] ![1, 2]

/-! ## Primer 1 -/

/-- Primer 1, vsota.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#primer-1-vsota
besedilo: »1. $A + B = \begin{bmatrix} 2 + 1 & 1 + 4 \\ 3 + 0 & -1 + 2 \end{bmatrix} = \begin{bmatrix} 3 & 5 \\ 3 & 1 \end{bmatrix}$.« -/
theorem primer1_vsota : (!![2, 1; 3, -1] : Matrix (Fin 2) (Fin 2) ℝ) + !![1, 4; 0, 2] =
      !![2 + 1, 1 + 4; 3 + 0, -1 + 2] ∧
    (!![2 + 1, 1 + 4; 3 + 0, -1 + 2] : Matrix (Fin 2) (Fin 2) ℝ) = !![3, 5; 3, 1] := by norm_num

/-- Primer 1, večkratnik.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#primer-1-veckratnik
besedilo: »2. $3A = \begin{bmatrix} 6 & 3 \\ 9 & -3 \end{bmatrix}$.« -/
theorem primer1_veckratnik :
    (3 : ℝ) • (!![2, 1; 3, -1] : Matrix (Fin 2) (Fin 2) ℝ) = !![6, 3; 9, -3] := by norm_num

/-- Primer 1, AB.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#primer-1-ab
besedilo: »$AB$: prva vrstica $A$ krat prvi stolpec $B$: $2 \cdot 1 + 1 \cdot 0 = 2$; krat drugi stolpec: $2 \cdot 4 + 1 \cdot 2 = 10$. Druga vrstica: $3 \cdot 1 + (-1) \cdot 0 = 3$ in $3 \cdot 4 + (-1) \cdot 2 = 10$. Torej $AB = \begin{bmatrix} 2 & 10 \\ 3 & 10 \end{bmatrix}$.« -/
theorem primer1_ab : (!![2, 1; 3, -1] : Matrix (Fin 2) (Fin 2) ℝ) * !![1, 4; 0, 2] =
      !![2 * 1 + 1 * 0, 2 * 4 + 1 * 2; 3 * 1 + (-1) * 0, 3 * 4 + (-1) * 2] ∧
    (!![2, 1; 3, -1] : Matrix (Fin 2) (Fin 2) ℝ) * !![1, 4; 0, 2] = !![2, 10; 3, 10] := by
  rw [Matrix.mul_fin_two]; norm_num

/-- Primer 1, BA.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#primer-1-ba
besedilo: »$BA$: $1 \cdot 2 + 4 \cdot 3 = 14$, $1 \cdot 1 + 4 \cdot (-1) = -3$, $0 \cdot 2 + 2 \cdot 3 = 6$, $0 \cdot 1 + 2 \cdot (-1) = -2$. Torej $BA = \begin{bmatrix} 14 & -3 \\ 6 & -2 \end{bmatrix}$.« -/
theorem primer1_ba : (!![1, 4; 0, 2] : Matrix (Fin 2) (Fin 2) ℝ) * !![2, 1; 3, -1] =
      !![1 * 2 + 4 * 3, 1 * 1 + 4 * (-1); 0 * 2 + 2 * 3, 0 * 1 + 2 * (-1)] ∧
    (!![1, 4; 0, 2] : Matrix (Fin 2) (Fin 2) ℝ) * !![2, 1; 3, -1] = !![14, -3; 6, -2] := by
  rw [Matrix.mul_fin_two]; norm_num

/-- Primer 1, preizkus z determinanto.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#primer-1-det
besedilo: »$\det A = -2 - 3 = -5$, $\det B = 2$, $\det(AB) = 20 - 30 = -10 = (-5) \cdot 2$. Tudi $\det(BA) = -28 + 18 = -10$.« -/
theorem primer1_det : det !![2, 1; 3, (-1 : ℝ)] = -2 - 3 ∧ (-2 - 3 : ℝ) = -5 ∧ det !![1, 4; 0, (2 : ℝ)] = 2 ∧
    det (!![2, 1; 3, (-1 : ℝ)] * !![1, 4; 0, 2]) = 20 - 30 ∧ (20 - 30 : ℝ) = -10 ∧ (-10 : ℝ) = (-5) * 2 ∧
    det (!![1, 4; 0, (2 : ℝ)] * !![2, 1; 3, -1]) = -28 + 18 ∧ (-28 + 18 : ℝ) = -10 := by
  rw [primer1_ab.2, primer1_ba.2]; norm_num [Matrix.det_fin_two_of]

/-- Primer 1, odgovor.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#primer-1-odgovor
besedilo: »Odgovor: $A + B = \begin{bmatrix} 3 & 5 \\ 3 & 1 \end{bmatrix}$, $3A = \begin{bmatrix} 6 & 3 \\ 9 & -3 \end{bmatrix}$, $AB = \begin{bmatrix} 2 & 10 \\ 3 & 10 \end{bmatrix}$, $BA = \begin{bmatrix} 14 & -3 \\ 6 & -2 \end{bmatrix}$; ker se produkta razlikujeta, je $AB \neq BA$.« -/
theorem primer1_odgovor (A B : Matrix (Fin 2) (Fin 2) ℝ) (hA : A = !![2, 1; 3, -1]) (hB : B = !![1, 4; 0, 2]) :
    A + B = !![3, 5; 3, 1] ∧ (3 : ℝ) • A = !![6, 3; 9, -3] ∧ A * B = !![2, 10; 3, 10] ∧
      B * A = !![14, -3; 6, -2] ∧ A * B ≠ B * A := by
  subst hA hB
  refine ⟨primer1_vsota.1.trans primer1_vsota.2, primer1_veckratnik, primer1_ab.2, primer1_ba.2, ?_⟩
  rw [primer1_ab.2, primer1_ba.2]
  intro h
  have := congrFun (congrFun h 0) 0
  norm_num at this

example := primer1_odgovor _ _ rfl rfl

/-! ## Primer 2 -/

/-- Primer 2, determinanta.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#primer-2-det
besedilo: »$\det A = 4 \cdot 6 - 7 \cdot 2 = 24 - 14 = 10 \neq 0$, zato je $A$ obrnljiva.« -/
theorem primer2_det : det !![4, 7; 2, (6 : ℝ)] = 4 * 6 - 7 * 2 ∧ (4 * 6 - 7 * 2 : ℝ) = 24 - 14 ∧
    (24 - 14 : ℝ) = 10 ∧ (10 : ℝ) ≠ 0 ∧ Obrnljiva !![4, 7; 2, 6] := by
  rw [obrnljiva_det, Matrix.det_fin_two_of]; norm_num

/-- Primer 2, inverz.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#primer-2-inverz
besedilo: »$A^{-1} = \dfrac{1}{10} \begin{bmatrix} 6 & -7 \\ -2 & 4 \end{bmatrix} = \begin{bmatrix} 0{,}6 & -0{,}7 \\ -0{,}2 & 0{,}4 \end{bmatrix}$.« -/
theorem primer2_inverz : (!![4, 7; 2, (6 : ℝ)])⁻¹ = (1 / 10 : ℝ) • !![6, -7; -2, 4] ∧
    (1 / 10 : ℝ) • !![6, -7; -2, (4 : ℝ)] = !![0.6, -0.7; -0.2, 0.4] := by
  refine ⟨by rw [inverz_2 4 7 2 6 (by norm_num)]; norm_num, by norm_num⟩

/-- Primer 2, preizkus inverza.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#primer-2-preizkus
besedilo: »$AA^{-1}$ ima elemente $4 \cdot 0{,}6 + 7 \cdot (-0{,}2) = 1$, $4 \cdot (-0{,}7) + 7 \cdot 0{,}4 = 0$, $2 \cdot 0{,}6 + 6 \cdot (-0{,}2) = 0$, $2 \cdot (-0{,}7) + 6 \cdot 0{,}4 = 1$, torej $AA^{-1} = I$.« -/
theorem primer2_preizkus : (4 * 0.6 + 7 * (-0.2) : ℝ) = 1 ∧ (4 * (-0.7) + 7 * 0.4 : ℝ) = 0 ∧
    (2 * 0.6 + 6 * (-0.2) : ℝ) = 0 ∧ (2 * (-0.7) + 6 * 0.4 : ℝ) = 1 ∧
    !![4, 7; 2, (6 : ℝ)] * (!![4, 7; 2, 6])⁻¹ = 1 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, (inverz _ ?_).1⟩
  norm_num [Matrix.det_fin_two_of]

/-- Primer 2, rešitev sistema.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#primer-2-resitev
besedilo: »$\vec{x} = A^{-1}\vec{b}$: $x = 0{,}6 \cdot 1 - 0{,}7 \cdot 2 = -0{,}8$, $y = -0{,}2 \cdot 1 + 0{,}4 \cdot 2 = 0{,}6$.« -/
theorem primer2_resitev : (!![4, 7; 2, (6 : ℝ)])⁻¹ *ᵥ ![1, 2] = ![-0.8, 0.6] ∧
    (0.6 * 1 - 0.7 * 2 : ℝ) = -0.8 ∧ (-0.2 * 1 + 0.4 * 2 : ℝ) = 0.6 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [primer2_inverz.1, primer2_inverz.2]
  ext i; fin_cases i <;> norm_num [Matrix.mulVec, dotProduct, Fin.sum_univ_two]

/-- Primer 2, preizkus v enačbah.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#primer-2-preizkus-enacb
besedilo: »$4 \cdot (-0{,}8) + 7 \cdot 0{,}6 = -3{,}2 + 4{,}2 = 1$ in $2 \cdot (-0{,}8) + 6 \cdot 0{,}6 = -1{,}6 + 3{,}6 = 2$.« -/
theorem primer2_preizkus_enacb : (4 * (-0.8) + 7 * 0.6 : ℝ) = -3.2 + 4.2 ∧ (-3.2 + 4.2 : ℝ) = 1 ∧
    (2 * (-0.8) + 6 * 0.6 : ℝ) = -1.6 + 3.6 ∧ (-1.6 + 3.6 : ℝ) = 2 := by norm_num

/-- Primer 2, odgovor (cela množica rešitev).
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#primer-2-odgovor
besedilo: »Odgovor: $A^{-1} = \begin{bmatrix} 0{,}6 & -0{,}7 \\ -0{,}2 & 0{,}4 \end{bmatrix}$, rešitev sistema je $x = -0{,}8$, $y = 0{,}6$.« -/
theorem primer2_odgovor (x y : ℝ) : (!![4, 7; 2, (6 : ℝ)])⁻¹ = !![0.6, -0.7; -0.2, 0.4] ∧
    ((4 * x + 7 * y = 1 ∧ 2 * x + 6 * y = 2) ↔ (x = -0.8 ∧ y = 0.6)) := by
  refine ⟨primer2_inverz.1.trans primer2_inverz.2, fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, ?_⟩
  rintro ⟨rfl, rfl⟩; norm_num

/-! ## Primer 3 -/

/-- Matrika iz Primera 3. -/
def M3 (a : ℝ) : Matrix (Fin 3) (Fin 3) ℝ := !![1, 2, 3; 0, 1, 4; 5, 6, a]

/-- Primer 3, determinanta.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#primer-3-det
besedilo: »$\det A = 1 \cdot (1 \cdot a - 4 \cdot 6) - 2 \cdot (0 \cdot a - 4 \cdot 5) + 3 \cdot (0 \cdot 6 - 1 \cdot 5) = a - 24 + 40 - 15 = a + 1$.« -/
theorem primer3_det (a : ℝ) :
    (M3 a).det = 1 * (1 * a - 4 * 6) - 2 * (0 * a - 4 * 5) + 3 * (0 * 6 - 1 * 5) ∧
      1 * (1 * a - 4 * 6) - 2 * (0 * a - 4 * 5) + 3 * (0 * 6 - 1 * 5) = a - 24 + 40 - 15 ∧
      a - 24 + 40 - 15 = a + 1 := by
  refine ⟨?_, by ring, by ring⟩
  simp [M3, Matrix.det_fin_three]; ring

/-- Pomožno: det = a + 1.
pomozno -/
theorem det_M3 (a : ℝ) : (M3 a).det = a + 1 :=
  (primer3_det a).1.trans ((primer3_det a).2.1.trans (primer3_det a).2.2)

/-- Primer 3, obrnljivost.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#primer-3-obrnljivost
besedilo: »Po izreku o obrnljivosti je $A$ obrnljiva natanko tedaj, ko $a + 1 \neq 0$, torej za $a \neq -1$. Pri $a = 0$ je $\det A = 1$.« -/
theorem primer3_obrnljivost (a : ℝ) : (Obrnljiva (M3 a) ↔ a + 1 ≠ 0) ∧ (a + 1 ≠ 0 ↔ a ≠ -1) ∧
    (M3 0).det = 1 := by
  refine ⟨by rw [obrnljiva_det, det_M3], ?_, by rw [det_M3]; norm_num⟩
  exact not_congr ⟨fun h => by linarith, fun h => by linarith⟩

/-- Primer 3, kofaktorji prve vrstice.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#primer-3-kofaktorji-1
besedilo: »$C_{11} = -24$, $C_{12} = -(0 - 20) = 20$, $C_{13} = 0 - 5 = -5$.« -/
theorem primer3_kofaktorji_1 : Kof (M3 0) 0 0 = -24 ∧ Kof (M3 0) 0 1 = 20 ∧ Kof (M3 0) 0 2 = -5 ∧
    (-(0 - 20) : ℝ) = 20 ∧ (0 - 5 : ℝ) = -5 := by
  norm_num [Kof, M3, Matrix.det_fin_two, Fin.succAbove, Fin.lt_def]

/-- Primer 3, kofaktorji druge vrstice.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#primer-3-kofaktorji-2
besedilo: »$C_{21} = -(2 \cdot 0 - 3 \cdot 6) = 18$, $C_{22} = 1 \cdot 0 - 3 \cdot 5 = -15$, $C_{23} = -(1 \cdot 6 - 2 \cdot 5) = 4$.« -/
theorem primer3_kofaktorji_2 : Kof (M3 0) 1 0 = 18 ∧ Kof (M3 0) 1 1 = -15 ∧ Kof (M3 0) 1 2 = 4 ∧
    (-(2 * 0 - 3 * 6) : ℝ) = 18 ∧ (1 * 0 - 3 * 5 : ℝ) = -15 ∧ (-(1 * 6 - 2 * 5) : ℝ) = 4 := by
  norm_num [Kof, M3, Matrix.det_fin_two, Fin.succAbove, Fin.lt_def]

/-- Primer 3, kofaktorji tretje vrstice.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#primer-3-kofaktorji-3
besedilo: »$C_{31} = 2 \cdot 4 - 3 \cdot 1 = 5$, $C_{32} = -(1 \cdot 4 - 3 \cdot 0) = -4$, $C_{33} = 1 \cdot 1 - 2 \cdot 0 = 1$.« -/
theorem primer3_kofaktorji_3 : Kof (M3 0) 2 0 = 5 ∧ Kof (M3 0) 2 1 = -4 ∧ Kof (M3 0) 2 2 = 1 ∧
    (2 * 4 - 3 * 1 : ℝ) = 5 ∧ (-(1 * 4 - 3 * 0) : ℝ) = -4 ∧ (1 * 1 - 2 * 0 : ℝ) = 1 := by
  norm_num [Kof, M3, Matrix.det_fin_two, Fin.succAbove, Fin.lt_def]

/-- Primer 3, inverz.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#primer-3-inverz
besedilo: »Prirejenka je transponirana matrika kofaktorjev; ker je $\det A = 1$: $A^{-1} = \begin{bmatrix} -24 & 18 & 5 \\ 20 & -15 & -4 \\ -5 & 4 & 1 \end{bmatrix}$.« -/
theorem primer3_inverz : (M3 0).adjugate = (Matrix.of (Kof (M3 0)))ᵀ ∧ (M3 0).det = 1 ∧
    (M3 0)⁻¹ = !![-24, 18, 5; 20, -15, -4; -5, 4, 1] := by
  refine ⟨(prirejenka _).1, by rw [det_M3]; norm_num, Matrix.inv_eq_right_inv ?_⟩
  rw [M3, Matrix.mul_fin_three, Matrix.one_fin_three]; norm_num

/-- Primer 3, preizkus.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#primer-3-preizkus
besedilo: »$-24 + 40 - 15 = 1$, $18 - 30 + 12 = 0$, $5 - 8 + 3 = 0$. Enako za ostali vrstici, zato $AA^{-1} = I$.« -/
theorem primer3_preizkus : (-24 + 40 - 15 : ℝ) = 1 ∧ (18 - 30 + 12 : ℝ) = 0 ∧ (5 - 8 + 3 : ℝ) = 0 ∧
    M3 0 * !![-24, 18, 5; 20, -15, -4; -5, 4, 1] = 1 ∧ M3 0 * (M3 0)⁻¹ = 1 := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_, (inverz _ (by rw [det_M3]; norm_num)).1⟩
  rw [M3, Matrix.mul_fin_three, Matrix.one_fin_three]; norm_num

/-- Primer 3, det(2A) in det A⁻¹.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#primer-3-det-2a
besedilo: »$\det(2A) = 2^3 \cdot 1 = 8$, ker se z $2$ pomnoži vsaka od treh vrstic; $\det A^{-1} = 1/1 = 1$.« -/
theorem primer3_det_2a : ((2 : ℝ) • M3 0).det = 2 ^ 3 * 1 ∧ (2 ^ 3 * 1 : ℝ) = 8 ∧ (M3 0)⁻¹.det = 1 / 1 ∧
    (1 / 1 : ℝ) = 1 := by
  refine ⟨?_, by norm_num, ?_, by norm_num⟩
  · rw [(det_skalar _ _).2, det_M3]; norm_num
  · rw [(inverz _ (by rw [det_M3]; norm_num)).2.2, det_M3]; norm_num

/-- Primer 3, det(2AᵀA⁻¹) = 8.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#primer-3-det-produkta
besedilo: »Za vsak $a \neq -1$: $\det(2A^TA^{-1}) = 2^3 \det A^T \det A^{-1} = 8 \cdot (a + 1) \cdot \frac{1}{a + 1} = 8$« -/
theorem primer3_det_produkta (a : ℝ) (h : a ≠ -1) :
    ((2 : ℝ) • ((M3 a)ᵀ * (M3 a)⁻¹)).det = 2 ^ 3 * (M3 a)ᵀ.det * (M3 a)⁻¹.det ∧
      2 ^ 3 * (M3 a)ᵀ.det * (M3 a)⁻¹.det = 8 * (a + 1) * (1 / (a + 1)) ∧
      8 * (a + 1) * (1 / (a + 1)) = 8 := by
  have h1 : a + 1 ≠ 0 := fun e => h (by linarith)
  refine ⟨by rw [(det_skalar _ _).2, Matrix.det_mul]; ring, ?_, by field_simp⟩
  rw [Matrix.det_transpose, (inverz _ (by rwa [det_M3])).2.2, det_M3]; norm_num

example := primer3_det_produkta 0 (by norm_num)

/-- Primer 3, odgovor.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#primer-3-odgovor
besedilo: »Odgovor: $A$ je obrnljiva za $a \neq -1$; pri $a = 0$ je $A^{-1} = \begin{bmatrix} -24 & 18 & 5 \\ 20 & -15 & -4 \\ -5 & 4 & 1 \end{bmatrix}$, $\det(2A) = 8$ in $\det A^{-1} = 1$; $\det(2A^TA^{-1}) = 8$ ne glede na $a$.« -/
theorem primer3_odgovor (a : ℝ) : (Obrnljiva (M3 a) ↔ a ≠ -1) ∧
    (M3 0)⁻¹ = !![-24, 18, 5; 20, -15, -4; -5, 4, 1] ∧ ((2 : ℝ) • M3 0).det = 8 ∧ (M3 0)⁻¹.det = 1 ∧
    (a ≠ -1 → ((2 : ℝ) • ((M3 a)ᵀ * (M3 a)⁻¹)).det = 8) := by
  obtain ⟨h1, h2, h3, h4⟩ := primer3_det_2a
  exact ⟨(primer3_obrnljivost a).1.trans (primer3_obrnljivost a).2.1, primer3_inverz.2.2, h1.trans h2,
    h3.trans h4, fun h => let p := primer3_det_produkta a h; p.1.trans (p.2.1.trans p.2.2)⟩

example := (primer3_odgovor 0).2.2.2.2 (by norm_num)

/-! ## Pogoste napake in povzetek -/

/-- Matrična enačba AX = B ima rešitev X = A⁻¹B.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#vrstni-red
besedilo: »Ker množenje ni komutativno, je pravilno $X = A^{-1}B$ (z leve pomnožimo z $A^{-1}$).« -/
theorem vrstni_red {n p : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : A.det ≠ 0) (X B : Matrix (Fin n) (Fin p) ℝ) :
    A * X = B ↔ X = A⁻¹ * B := by
  obtain ⟨a1, a2, -⟩ := inverz A h
  exact ⟨fun e => by rw [← e, ← Matrix.mul_assoc, a2, Matrix.one_mul],
    fun e => by rw [e, ← Matrix.mul_assoc, a1, Matrix.one_mul]⟩

example := vrstni_red (1 : Matrix (Fin 2) (Fin 2) ℝ) (by simp) (1 : Matrix (Fin 2) (Fin 2) ℝ) 1

/-- Pogosta napaka: det(λA).
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#napaka-skalar
besedilo: »Pravilno je $\lambda^n \det A$, ker se z $\lambda$ pomnoži vsaka od $n$ vrstic.« -/
theorem napaka_skalar {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (l : ℝ) :
    (l • A).det = l ^ n * A.det ∧ ∀ i, (l • A) i = l • A i := ⟨(det_skalar A l).2, fun _ => rfl⟩

/-- Povzetek: determinanta reda 2 in razvoj s kofaktorji.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#povzetek-det
besedilo: »$\det \begin{bmatrix} a & b \\ c & d \end{bmatrix} = ad - bc$; večje determinante razvijemo po vrstici ali stolpcu s kofaktorji $C_{ij} = (-1)^{i+j}M_{ij}$.« -/
theorem povzetek_det (a b c d : ℝ) {n : ℕ} (A : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ) :
    det !![a, b; c, d] = a * d - b * c ∧ (∀ i, A.det = ∑ j, A i j * Kof A i j) ∧
      (∀ j, A.det = ∑ i, A i j * Kof A i j) ∧
      ∀ i j, Kof A i j = (-1) ^ (i + j : ℕ) * (A.submatrix i.succAbove j.succAbove).det :=
  ⟨det_2 a b c d, (laplace A).1, (laplace A).2.1, fun _ _ => rfl⟩

/-- Povzetek: obrnljivost in prirejenka.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#povzetek-obrnljivost
besedilo: »- $A$ je obrnljiva natanko tedaj, ko je $\det A \neq 0$; $A^{-1} = \frac{1}{\det A}\operatorname{adj} A$« -/
theorem povzetek_obrnljivost {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) :
    (Obrnljiva A ↔ A.det ≠ 0) ∧ (A.det ≠ 0 → A⁻¹ = (1 / A.det) • A.adjugate) :=
  ⟨obrnljiva_det A, fun _ => by rw [Matrix.inv_def, Ring.inverse_eq_inv', one_div]⟩

example := (povzetek_obrnljivost (1 : Matrix (Fin 2) (Fin 2) ℝ)).2 (by simp)

/-- Povzetek: inverz produkta, determinanta inverza, rešitev sistema.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#povzetek-inverz
besedilo: »$(AB)^{-1} = B^{-1}A^{-1}$, $\det A^{-1} = 1/\det A$, rešitev $A\vec{x} = \vec{b}$ je $\vec{x} = A^{-1}\vec{b}$.« -/
theorem povzetek_inverz {n : ℕ} (A B : Matrix (Fin n) (Fin n) ℝ) (hA : A.det ≠ 0) (_hB : B.det ≠ 0)
    (x b : Fin n → ℝ) : (A * B)⁻¹ = B⁻¹ * A⁻¹ ∧ A⁻¹.det = 1 / A.det ∧ (A *ᵥ x = b ↔ x = A⁻¹ *ᵥ b) :=
  ⟨Matrix.mul_inv_rev _ _, (inverz A hA).2.2, ((sistemi A).1 hA b x).1⟩

example := povzetek_inverz (1 : Matrix (Fin 2) (Fin 2) ℝ) 1 (by simp) (by simp) ![1, 2] ![1, 2]

/-! ## Izpitna naloga 1: AX = 2X + B -/

/-- Matrika A − 2I iz izpitne naloge 1. -/
def N1 : Matrix (Fin 3) (Fin 3) ℝ := !![1, 1, 0; 1, 0, 1; 0, 1, 1]

/-- Izpit 1, preoblikovanje.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#izpit-1-preoblikovanje
besedilo: »1. Preoblikujemo: $AX - 2X = B$, $(A - 2I)X = B$.« -/
theorem izpit1_preoblikovanje {n p : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (X B : Matrix (Fin n) (Fin p) ℝ) :
    (A * X = (2 : ℝ) • X + B ↔ A * X - (2 : ℝ) • X = B) ∧
      (A * X - (2 : ℝ) • X = B ↔ (A - (2 : ℝ) • 1) * X = B) := by
  refine ⟨by rw [sub_eq_iff_eq_add, add_comm], ?_⟩
  rw [Matrix.sub_mul, Matrix.smul_mul, Matrix.one_mul]

/-- Izpit 1, determinanta A − 2I.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#izpit-1-det
besedilo: »$A - 2I = \begin{bmatrix} 1 & 1 & 0 \\ 1 & 0 & 1 \\ 0 & 1 & 1 \end{bmatrix}$, razvoj po prvi vrstici: $\det = 1 \cdot (0 - 1) - 1 \cdot (1 - 0) + 0 = -2 \neq 0$, zato je obrnljiva.« -/
theorem izpit1_det : !![3, 1, 0; 1, 2, 1; 0, 1, (3 : ℝ)] - (2 : ℝ) • 1 = N1 ∧
    N1.det = 1 * (0 - 1) - 1 * (1 - 0) + 0 ∧ (1 * (0 - 1) - 1 * (1 - 0) + 0 : ℝ) = -2 ∧ Obrnljiva N1 := by
  have h : N1.det = 1 * (0 - 1) - 1 * (1 - 0) + 0 := by norm_num [N1, Matrix.det_fin_three]
  refine ⟨?_, h, by norm_num, ?_⟩
  · ext i j; fin_cases i <;> fin_cases j <;> norm_num [N1, Matrix.one_apply, Matrix.sub_apply]
  · rw [obrnljiva_det, h]; norm_num

/-- Izpit 1, kofaktorji.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#izpit-1-kofaktorji
besedilo: »$C_{11} = -1$, $C_{12} = -1$, $C_{13} = 1$, $C_{21} = -1$, $C_{22} = 1$, $C_{23} = -1$, $C_{31} = 1$, $C_{32} = -1$, $C_{33} = -1$.« -/
theorem izpit1_kofaktorji : Kof N1 0 0 = -1 ∧ Kof N1 0 1 = -1 ∧ Kof N1 0 2 = 1 ∧ Kof N1 1 0 = -1 ∧
    Kof N1 1 1 = 1 ∧ Kof N1 1 2 = -1 ∧ Kof N1 2 0 = 1 ∧ Kof N1 2 1 = -1 ∧ Kof N1 2 2 = -1 := by
  norm_num [Kof, N1, Matrix.det_fin_two, Fin.succAbove, Fin.lt_def]

/-- Izpit 1, inverz.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#izpit-1-inverz
besedilo: »$(A - 2I)^{-1} = \dfrac{1}{-2}\begin{bmatrix} -1 & -1 & 1 \\ -1 & 1 & -1 \\ 1 & -1 & -1 \end{bmatrix} = \dfrac12\begin{bmatrix} 1 & 1 & -1 \\ 1 & -1 & 1 \\ -1 & 1 & 1 \end{bmatrix}$.« -/
theorem izpit1_inverz : N1⁻¹ = (1 / (-2) : ℝ) • !![-1, -1, 1; -1, 1, -1; 1, -1, -1] ∧
    (1 / (-2) : ℝ) • !![-1, -1, 1; -1, 1, -1; 1, -1, (-1 : ℝ)] =
      (1 / 2 : ℝ) • !![1, 1, -1; 1, -1, 1; -1, 1, 1] := by
  refine ⟨Matrix.inv_eq_right_inv ?_, by norm_num⟩
  rw [N1, Matrix.mul_smul, Matrix.mul_fin_three, Matrix.one_fin_three]; norm_num

/-- Izpit 1, rešitev X = (A − 2I)⁻¹B.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#izpit-1-resitev
besedilo: »$X = (A - 2I)^{-1}B = \dfrac12\begin{bmatrix} 2 + 1 - 3 & 0 + 1 + 1 \\ 2 - 1 + 3 & 0 - 1 - 1 \\ -2 + 1 + 3 & 0 + 1 - 1 \end{bmatrix} = \begin{bmatrix} 0 & 1 \\ 2 & -1 \\ 1 & 0 \end{bmatrix}$.« -/
theorem izpit1_resitev : N1⁻¹ * !![2, 0; 1, 1; 3, (-1 : ℝ)] =
      (1 / 2 : ℝ) • !![2 + 1 - 3, 0 + 1 + 1; 2 - 1 + 3, 0 - 1 - 1; -2 + 1 + 3, 0 + 1 - 1] ∧
    (1 / 2 : ℝ) • !![2 + 1 - 3, 0 + 1 + 1; 2 - 1 + 3, 0 - 1 - 1; -2 + 1 + 3, (0 + 1 - 1 : ℝ)] =
      !![0, 1; 2, -1; 1, 0] := by
  refine ⟨?_, by norm_num⟩
  rw [izpit1_inverz.1, izpit1_inverz.2]
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_three]

/-- Izpit 1, odgovor (enačba ima natanko to rešitev).
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#izpit-1-odgovor
besedilo: »Odgovor: $X = \begin{bmatrix} 0 & 1 \\ 2 & -1 \\ 1 & 0 \end{bmatrix}$.« -/
theorem izpit1_odgovor (X : Matrix (Fin 3) (Fin 2) ℝ) :
    !![3, 1, 0; 1, 2, 1; 0, 1, (3 : ℝ)] * X = (2 : ℝ) • X + !![2, 0; 1, 1; 3, -1] ↔
      X = !![0, 1; 2, -1; 1, 0] := by
  rw [(izpit1_preoblikovanje _ _ _).1, (izpit1_preoblikovanje _ _ _).2, izpit1_det.1,
    vrstni_red N1 ((obrnljiva_det _).mp izpit1_det.2.2.2), izpit1_resitev.1, izpit1_resitev.2]

/-! ## Izpitna naloga 2: homogeni sistem reda 4 -/

/-- Matrika z a na diagonali in enicami drugod. -/
def N2 (a : ℝ) : Matrix (Fin 4) (Fin 4) ℝ := !![a, 1, 1, 1; 1, a, 1, 1; 1, 1, a, 1; 1, 1, 1, a]

/-- Determinanta matrike s poljubno prvo vrstico, drugod x na diagonali in enice.
pomozno -/
theorem det_4 (p q r s x : ℝ) : det !![p, q, r, s; 1, x, 1, 1; 1, 1, x, 1; 1, 1, 1, x] =
    (x - 1) ^ 2 * (p * (x + 2) - (q + r + s)) := by
  simp [Matrix.det_succ_row_zero, Fin.sum_univ_succ, Fin.succAbove]; ring

/-- Izpit 2, determinanta.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#izpit-2-det
besedilo: »dobimo zgornjo trikotno matriko z diagonalo $1, a - 1, a - 1, a - 1$, torej $\det A = (a + 3)(a - 1)^3$.« -/
theorem izpit2_det (a : ℝ) :
    det !![1, 1, 1, 1; 1 - 1, a - 1, 1 - 1, 1 - 1; 1 - 1, 1 - 1, a - 1, 1 - 1; 1 - 1, 1 - 1, 1 - 1, a - 1] =
      1 * (a - 1) * (a - 1) * (a - 1) ∧ (N2 a).det = (a + 3) * (a - 1) ^ 3 := by
  constructor
  · rw [sub_self]; simp [Matrix.det_succ_row_zero, Fin.sum_univ_succ, Fin.succAbove]; ring
  · rw [N2, det_4]; ring

/-- Izpit 2, izpostavljanje faktorja a + 3.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#izpit-2-faktor
besedilo: »Iz nje izpostavimo $a + 3$: $\det A = (a + 3)\det\begin{bmatrix} 1 & 1 & 1 & 1 \\ 1 & a & 1 & 1 \\ 1 & 1 & a & 1 \\ 1 & 1 & 1 & a \end{bmatrix}$.« -/
theorem izpit2_faktor (a : ℝ) :
    (N2 a).det = (a + 3) * det !![1, 1, 1, 1; 1, a, 1, 1; 1, 1, a, 1; 1, 1, 1, a] := by
  have h : det !![1, 1, 1, 1; 1, a, 1, 1; 1, 1, a, 1; 1, 1, 1, a] = (a - 1) ^ 3 := by
    rw [det_4]; ring
  rw [(izpit2_det a).2, h]

/-- Izpit 2, kdaj obstaja netrivialna rešitev.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#izpit-2-netrivialna
besedilo: »Netrivialna rešitev obstaja natanko tedaj, ko je $\det A = 0$, torej za $a = -3$ ali $a = 1$.« -/
theorem izpit2_netrivialna (a : ℝ) : ((∃ x : Fin 4 → ℝ, x ≠ 0 ∧ N2 a *ᵥ x = 0) ↔ (N2 a).det = 0) ∧
    ((N2 a).det = 0 ↔ a = -3 ∨ a = 1) := by
  refine ⟨(sistemi _).2, ?_⟩
  rw [(izpit2_det a).2, mul_eq_zero, pow_eq_zero_iff (by norm_num)]
  exact or_congr ⟨fun h => by linarith, fun h => by linarith⟩ ⟨fun h => by linarith, fun h => by linarith⟩

/-- Izpit 2, sistem po komponentah pri a = −3.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#izpit-2-komponente
besedilo: »Pri $a = -3$ naj bo $s = x_1 + x_2 + x_3 + x_4$. Enačba $i$ se glasi $(a - 1)x_i + s = 0$, torej $-4x_i + s = 0$ in $x_i = \frac s4$ za vse $i$.« -/
theorem izpit2_komponente (x : Fin 4 → ℝ) (s : ℝ) (hs : s = x 0 + x 1 + x 2 + x 3) :
    (∀ a, N2 a *ᵥ x = 0 ↔ ∀ i, (a - 1) * x i + s = 0) ∧ (N2 (-3) *ᵥ x = 0 ↔ ∀ i, -4 * x i + s = 0) ∧
      ∀ i, -4 * x i + s = 0 ↔ x i = s / 4 := by
  have h : ∀ a, N2 a *ᵥ x = 0 ↔ ∀ i, (a - 1) * x i + s = 0 := by
    intro a
    have e : ∀ i, (N2 a *ᵥ x) i = (a - 1) * x i + s := by
      intro i
      subst hs
      fin_cases i <;> simp [N2, Matrix.mulVec, dotProduct, Fin.sum_univ_four] <;> ring
    rw [funext_iff]; simp only [e, Pi.zero_apply]
  refine ⟨h, by rw [h]; norm_num, fun i => ⟨fun e => by linarith, fun e => by linarith⟩⟩

example := izpit2_komponente (![1, 1, 1, 1]) 4 (by norm_num [Matrix.cons_val_two, Matrix.cons_val_three])

/-- Izpit 2, odgovor.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#izpit-2-odgovor
besedilo: »Odgovor: $a \in \{-3, 1\}$; pri $a = -3$ so rešitve $\vec{x} = t(1, 1, 1, 1)$, $t \in \mathbb R$ (pri $a = 1$ vsi $\vec{x}$ z $x_1 + x_2 + x_3 + x_4 = 0$).« -/
theorem izpit2_odgovor (a : ℝ) (x : Fin 4 → ℝ) :
    ((∃ x : Fin 4 → ℝ, x ≠ 0 ∧ N2 a *ᵥ x = 0) ↔ a ∈ ({-3, 1} : Set ℝ)) ∧
      (N2 (-3) *ᵥ x = 0 ↔ ∃ t : ℝ, x = t • ![1, 1, 1, 1]) ∧
      (N2 1 *ᵥ x = 0 ↔ x 0 + x 1 + x 2 + x 3 = 0) := by
  obtain ⟨h1, h2, h3⟩ := izpit2_komponente x _ rfl
  refine ⟨(izpit2_netrivialna a).1.trans (izpit2_netrivialna a).2, ?_, ?_⟩
  · rw [h2]
    constructor
    · intro h
      refine ⟨(x 0 + x 1 + x 2 + x 3) / 4, ?_⟩
      ext i
      rw [(h3 i).mp (h i)]
      fin_cases i <;> simp
    · rintro ⟨t, rfl⟩ i
      fin_cases i <;> simp <;> ring
  · rw [h1]; simp

/-- Izpit 2, preizkus.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#izpit-2-preizkus
besedilo: »Vse komponente so enake, $x_1 = x_2 = x_3 = x_4 = t$; preizkus: $-3t + t + t + t = 0$.« -/
theorem izpit2_preizkus (x : Fin 4 → ℝ) (t : ℝ) :
    (N2 (-3) *ᵥ x = 0 → x 0 = x 1 ∧ x 1 = x 2 ∧ x 2 = x 3) ∧ -3 * t + t + t + t = 0 := by
  refine ⟨fun h => ?_, by ring⟩
  obtain ⟨s, rfl⟩ := (izpit2_odgovor 0 x).2.1.mp h
  simp

example := (izpit2_preizkus (fun _ => 1) 1).1 ((izpit2_odgovor 0 _).2.1.mpr ⟨1, by ext i; fin_cases i <;> simp⟩)

/-! ## Izpitna naloga 3 -/

/-- Izpit 3, izrek.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#izpit-3-izrek
besedilo: »1. Izrek: $A$ je obrnljiva natanko tedaj, ko je $\det A \neq 0$; tedaj je $A^{-1} = \frac{1}{\det A}\operatorname{adj} A$.« -/
theorem izpit3_izrek {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : (Obrnljiva A ↔ A.det ≠ 0) ∧
    (A.det ≠ 0 → A * ((1 / A.det) • A.adjugate) = 1 ∧ ((1 / A.det) • A.adjugate) * A = 1) := by
  refine ⟨obrnljiva_det A, fun h => ?_⟩
  rw [← (povzetek_obrnljivost A).2 h]
  exact ⟨(inverz A h).1, (inverz A h).2.1⟩

example := (izpit3_izrek (1 : Matrix (Fin 2) (Fin 2) ℝ)).2 (by simp)

/-- Izpit 3, smer ⇒.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#izpit-3-desno
besedilo: »($\Rightarrow$) Iz $AA^{-1} = I$ in multiplikativnosti: $\det A \cdot \det A^{-1} = 1$, zato $\det A \neq 0$.« -/
theorem izpit3_desno {n : ℕ} (A X : Matrix (Fin n) (Fin n) ℝ) (h : A * X = 1) :
    A.det * X.det = 1 ∧ A.det ≠ 0 := by
  have h1 : A.det * X.det = 1 := by rw [← Matrix.det_mul, h, Matrix.det_one]
  exact ⟨h1, left_ne_zero_of_mul_eq_one h1⟩

example := izpit3_desno (1 : Matrix (Fin 2) (Fin 2) ℝ) 1 (by simp)

/-- Izpit 3, smer ⇐.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#izpit-3-levo
besedilo: »($\Leftarrow$) Laplaceov razvoj da $A\operatorname{adj} A = \operatorname{adj} A \cdot A = (\det A)I$« -/
theorem izpit3_levo {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) :
    A * A.adjugate = A.adjugate * A ∧ A.adjugate * A = A.det • 1 :=
  ⟨by rw [Matrix.mul_adjugate, Matrix.adjugate_mul], Matrix.adjugate_mul A⟩

/-- Izpit 3, determinanta pri A² = −I.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#izpit-3-kvadrat
besedilo: »Recimo, da je $A^2 = -I$ za realno $A$ reda $3$. Potem $(\det A)^2 = \det(A^2) = \det(-I) = (-1)^3 = -1$.«
izpolnljivo: ročno – predpostavka A² = −I je del dokaza s protislovjem; izpit3_odgovor pokaže, da take matrike ni -/
theorem izpit3_kvadrat (A : Matrix (Fin 3) (Fin 3) ℝ) : A.det ^ 2 = (A ^ 2).det ∧
    (-1 : Matrix (Fin 3) (Fin 3) ℝ).det = (-1) ^ 3 ∧ ((-1) ^ 3 : ℝ) = -1 ∧ (A ^ 2 = -1 → A.det ^ 2 = -1) := by
  have h : (-1 : Matrix (Fin 3) (Fin 3) ℝ).det = (-1) ^ 3 := by simp [Matrix.det_neg]
  refine ⟨(Matrix.det_pow _ _).symm, h, by norm_num, fun e => ?_⟩
  rw [← Matrix.det_pow, e, h]; norm_num

/-- Izpit 3, odgovor.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#izpit-3-odgovor
besedilo: »Odgovor: takšna matrika ne obstaja. Pri redu $2$ pa obstaja, na primer $\begin{bmatrix} 0 & -1 \\ 1 & 0 \end{bmatrix}$ (vrtenje za $90°$), saj je $\det(-I) = (-1)^2 = 1$.« -/
theorem izpit3_odgovor : (¬ ∃ A : Matrix (Fin 3) (Fin 3) ℝ, A ^ 2 = -1) ∧
    (!![0, -1; 1, 0] : Matrix (Fin 2) (Fin 2) ℝ) ^ 2 = -1 ∧
    (!![0, -1; 1, 0] : Matrix (Fin 2) (Fin 2) ℝ) =
      !![Real.cos (Real.pi / 2), -Real.sin (Real.pi / 2); Real.sin (Real.pi / 2), Real.cos (Real.pi / 2)] ∧
    (-1 : Matrix (Fin 2) (Fin 2) ℝ).det = (-1) ^ 2 ∧ ((-1) ^ 2 : ℝ) = 1 := by
  refine ⟨?_, ?_, by simp, by simp [Matrix.det_neg], by norm_num⟩
  · rintro ⟨A, h⟩
    have := (izpit3_kvadrat A).2.2.2 h
    nlinarith [sq_nonneg A.det]
  · rw [sq, Matrix.mul_fin_two, Matrix.one_fin_two]; norm_num

/-! ## Na sliki, uporaba, korak za korakom -/

/-- Stolpca matrike sta sliki enotskih vektorjev.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#stolpca
besedilo: »Stolpca matrike $A = \begin{bmatrix} 3 & 1 \\ 0 & 2 \end{bmatrix}$ sta vektorja $(3, 0)$ in $(1, 2)$.« -/
theorem stolpca : (!![3, 1; 0, (2 : ℝ)]).col 0 = ![3, 0] ∧ (!![3, 1; 0, (2 : ℝ)]).col 1 = ![1, 2] ∧
    !![3, 1; 0, (2 : ℝ)] *ᵥ ![1, 0] = ![3, 0] ∧ !![3, 1; 0, (2 : ℝ)] *ᵥ ![0, 1] = ![1, 2] := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext i <;> fin_cases i <;>
    simp [Matrix.col, Matrix.mulVec, dotProduct, Fin.sum_univ_two]

/-- Preslikava x ↦ Ax pomnoži prostornino vsake množice z |det A| (Lebesguova mera na ℝⁿ).
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#ploscina
besedilo: »Absolutna vrednost determinante torej pove, **kolikokrat preslikava poveča ploščino** (v prostoru prostornino).« -/
theorem ploscina {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (S : Set (Fin n → ℝ)) :
    MeasureTheory.volume ((fun x => A *ᵥ x) '' S) = ENNReal.ofReal |A.det| * MeasureTheory.volume S := by
  have := MeasureTheory.Measure.addHaar_image_linearMap MeasureTheory.volume (Matrix.toLin' A) S
  rwa [LinearMap.det_toLin'] at this

/-- Spektrofotometrija: sistem 2 × 2 in Cramerjevo pravilo.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#spektrofotometrija
besedilo: »$\det \varepsilon = 2{,}85 \cdot 10^6$ in po Cramerjevem pravilu $c_1 = \frac{0{,}30 \cdot 1500 - 500 \cdot 0{,}33}{2{,}85 \cdot 10^6} = 1{,}0 \cdot 10^{-4}\,\mathrm{mol/L}$, $c_2 = \frac{2000 \cdot 0{,}33 - 300 \cdot 0{,}30}{2{,}85 \cdot 10^6} = 2{,}0 \cdot 10^{-4}\,\mathrm{mol/L}$.« -/
theorem spektrofotometrija (c1 c2 : ℝ) : det !![2000, 500; 300, (1500 : ℝ)] = 2.85 * 10 ^ 6 ∧
    ((2000 * c1 + 500 * c2 = 0.30 ∧ 300 * c1 + 1500 * c2 = 0.33) ↔
      (c1 = (0.30 * 1500 - 500 * 0.33) / (2.85 * 10 ^ 6) ∧
        c2 = (2000 * 0.33 - 300 * 0.30) / (2.85 * 10 ^ 6))) ∧
    ((0.30 * 1500 - 500 * 0.33) / (2.85 * 10 ^ 6) : ℝ) = 1.0 * 10 ^ (-4 : ℤ) ∧
    ((2000 * 0.33 - 300 * 0.30) / (2.85 * 10 ^ 6) : ℝ) = 2.0 * 10 ^ (-4 : ℤ) := by
  refine ⟨by norm_num [Matrix.det_fin_two_of], ⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, ?_⟩,
    by norm_num, by norm_num⟩
  rintro ⟨rfl, rfl⟩; norm_num

/-- Lesliejev model: po t letih je x_t = Lᵗ x₀, čez deset let L¹⁰ x_t.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#leslie
besedilo: »je populacija po starostnih razredih čez eno leto $\vec{x}_{t+1} = L\vec{x}_t$, čez deset let $L^{10}\vec{x}_t$.« -/
theorem leslie {n : ℕ} (L : Matrix (Fin n) (Fin n) ℝ) (x : ℕ → Fin n → ℝ) (h : ∀ t, x (t + 1) = L *ᵥ x t)
    (t : ℕ) : x (t + 10) = L ^ 10 *ᵥ x t := by
  have : ∀ k, x (t + k) = L ^ k *ᵥ x t := by
    intro k
    induction k with
    | zero => simp
    | succ k ih => rw [← add_assoc, h, ih, Matrix.mulVec_mulVec, pow_succ']
  exact this 10

example := leslie (1 : Matrix (Fin 2) (Fin 2) ℝ) (fun _ => ![1, 2]) (by simp) 0

/-- Matriki iz razdelka Korak za korakom. -/
def CC : Matrix (Fin 2) (Fin 3) ℝ := !![1, 0, 2; -1, 3, 1]

/-- Druga matrika iz razdelka Korak za korakom. -/
def DD : Matrix (Fin 3) (Fin 2) ℝ := !![3, 1; 2, 1; 1, 0]

/-- Korak: element (1,1).
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#korak-11
besedilo: »prva vrstica $C$ $(1, 0, 2)$ in prvi stolpec $D$ $(3, 2, 1)$: $1 \cdot 3 + 0 \cdot 2 + 2 \cdot 1 = 5$.« -/
theorem korak_11 : (CC * DD) 0 0 = 1 * 3 + 0 * 2 + 2 * 1 ∧ (1 * 3 + 0 * 2 + 2 * 1 : ℝ) = 5 := by
  norm_num [CC, DD, Matrix.mul_apply, Fin.sum_univ_three]

/-- Korak: element (1,2).
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#korak-12
besedilo: »3. **Element $(1,2)$:** $(1, 0, 2)$ in $(1, 1, 0)$: $1 + 0 + 0 = 1$.« -/
theorem korak_12 : (CC * DD) 0 1 = 1 + 0 + 0 ∧ (1 + 0 + 0 : ℝ) = 1 := by
  norm_num [CC, DD, Matrix.mul_apply, Fin.sum_univ_three]

/-- Korak: element (2,1).
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#korak-21
besedilo: »4. **Element $(2,1)$:** $(-1, 3, 1)$ in $(3, 2, 1)$: $-3 + 6 + 1 = 4$.« -/
theorem korak_21 : (CC * DD) 1 0 = -3 + 6 + 1 ∧ (-3 + 6 + 1 : ℝ) = 4 := by
  norm_num [CC, DD, Matrix.mul_apply, Fin.sum_univ_three]

/-- Korak: element (2,2).
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#korak-22
besedilo: »5. **Element $(2,2)$:** $(-1, 3, 1)$ in $(1, 1, 0)$: $-1 + 3 + 0 = 2$.« -/
theorem korak_22 : (CC * DD) 1 1 = -1 + 3 + 0 ∧ (-1 + 3 + 0 : ℝ) = 2 := by
  norm_num [CC, DD, Matrix.mul_apply, Fin.sum_univ_three]

/-- Korak: rezultat.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#korak-rezultat
besedilo: »6. **Rezultat:** $CD = \begin{bmatrix} 5 & 1 \\ 4 & 2 \end{bmatrix}$.« -/
theorem korak_rezultat : CC * DD = !![5, 1; 4, 2] := by
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [CC, DD, Matrix.mul_apply, Fin.sum_univ_three]

/-- Korak: determinanta in inverz.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#korak-det
besedilo: »$\det(CD) = 5 \cdot 2 - 1 \cdot 4 = 6$. Ker je različna od $0$, je $CD$ obrnljiva: $(CD)^{-1} = \frac{1}{6}\begin{bmatrix} 2 & -1 \\ -4 & 5 \end{bmatrix}$.« -/
theorem korak_det : (CC * DD).det = 5 * 2 - 1 * 4 ∧ (5 * 2 - 1 * 4 : ℝ) = 6 ∧ Obrnljiva (CC * DD) ∧
    (CC * DD)⁻¹ = (1 / 6 : ℝ) • !![2, -1; -4, 5] := by
  rw [obrnljiva_det, korak_rezultat, Matrix.det_fin_two_of, inverz_2 5 1 4 2 (by norm_num)]
  norm_num

/-! ## Bolj natančno -/

/-- Leibnizeva formula.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#leibniz
besedilo: »$$\det A = \sum_{\sigma \in S_n} \operatorname{sgn}(\sigma)\, a_{1\sigma(1)} a_{2\sigma(2)} \cdots a_{n\sigma(n)},$$« -/
theorem leibniz {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) :
    A.det = ∑ s : Equiv.Perm (Fin n), ((Equiv.Perm.sign s : ℤ) : ℝ) * ∏ i, A i (s i) := by
  rw [← Matrix.det_transpose, Matrix.det_apply']; rfl

/-- Determinanta je edina funkcija, linearna v vsaki vrstici, alternirajoča in z det I = 1.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#karakterizacija
besedilo: »Determinanta je edina funkcija, ki je linearna v vsaki vrstici, alternirajoča (zamenjava dveh vrstic spremeni predznak) in ima $\det I = 1$.« -/
theorem karakterizacija {n : ℕ} (g : Matrix (Fin n) (Fin n) ℝ → ℝ) :
    ((∀ (A : Matrix (Fin n) (Fin n) ℝ) i (u v : Fin n → ℝ) (s t : ℝ), g (A.updateRow i (s • u + t • v)) =
        s * g (A.updateRow i u) + t * g (A.updateRow i v)) ∧
      (∀ (A : Matrix (Fin n) (Fin n) ℝ) i j, i ≠ j → g (A.submatrix (Equiv.swap i j) id) = -g A) ∧ g 1 = 1) ↔ ∀ A, g A = A.det := by
  constructor
  · rintro ⟨hl, hs, h1⟩ A
    let f : (Fin n → ℝ) [⋀^Fin n]→ₗ[ℝ] ℝ :=
      { toFun := fun v => g (Matrix.of v)
        map_update_add' := by
          intro inst v i x y
          obtain rfl : inst = instDecidableEqFin n := Subsingleton.elim _ _
          have h := hl (Matrix.of v) i x y 1 1
          rw [one_smul, one_smul, one_mul, one_mul] at h
          exact h
        map_update_smul' := by
          intro inst v i c x
          obtain rfl : inst = instDecidableEqFin n := Subsingleton.elim _ _
          have h := hl (Matrix.of v) i x 0 c 0
          rw [zero_smul, add_zero, zero_mul, add_zero] at h
          exact h
        map_eq_zero_of_eq' := by
          intro v i j hv hij
          have h := hs (Matrix.of v) i j hij
          have e : (Matrix.of v).submatrix (Equiv.swap i j) id = Matrix.of v := by
            ext k l
            rcases eq_or_ne k i with rfl | hk
            · simp [hv]
            · rcases eq_or_ne k j with rfl | hk'
              · simp [hv]
              · simp [Equiv.swap_apply_of_ne_of_ne hk hk']
          rw [e] at h
          change g (Matrix.of v) = 0
          linarith }
    have hf := AlternatingMap.eq_smul_basis_det (Pi.basisFun ℝ (Fin n)) f
    have hf1 : f (Pi.basisFun ℝ (Fin n)) = 1 := by
      rw [← h1]
      change g _ = g _
      congr 1
      ext i j
      simp [Matrix.one_apply, Pi.single_apply, eq_comm]
    rw [hf1, one_smul, Pi.basisFun_det] at hf
    exact congrArg (fun F : (Fin n → ℝ) [⋀^Fin n]→ₗ[ℝ] ℝ => F A) hf
  · intro h
    refine ⟨fun A i u v s t => ?_, fun A i j hij => ?_, by rw [h, Matrix.det_one]⟩
    · rw [h, h, h, Matrix.det_updateRow_add, Matrix.det_updateRow_smul, Matrix.det_updateRow_smul]
    · rw [h, h]; exact (lastnosti_povzetek A A 0).2.1 i j hij

example := (karakterizacija (fun A : Matrix (Fin 2) (Fin 2) ℝ => A.det)).mpr (fun _ => rfl)

/-- Bolj natančno: zakaj obrnljivost pomeni neničelno determinanto.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#zakaj-obrnljivost
besedilo: »Če $A^{-1}$ obstaja, je $1 = \det I = \det(AA^{-1}) = \det A \cdot \det A^{-1}$, zato $\det A \neq 0$. Obratno: iz Laplaceovega razvoja sledi $A \operatorname{adj} A = (\det A) I$, ker je vsota $\sum_j a_{ij}C_{kj}$ za $i \ne k$ determinanta matrike z dvema enakima vrsticama in je enaka $0$. Če je $\det A \neq 0$, delimo in dobimo $A^{-1} = \frac{1}{\det A}\operatorname{adj} A$.« -/
theorem zakaj_obrnljivost {n : ℕ} (A : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ) :
    (∀ X, A * X = 1 → 1 = A.det * X.det ∧ A.det ≠ 0) ∧ A * A.adjugate = A.det • 1 ∧
      (∀ i k, i ≠ k → ∑ j, A i j * Kof A k j = (A.updateRow k (A i)).det ∧ (A.updateRow k (A i)).det = 0) ∧
      (A.det ≠ 0 → A⁻¹ = (1 / A.det) • A.adjugate) := by
  refine ⟨fun X h => ⟨(izpit3_desno A X h).1.symm, (izpit3_desno A X h).2⟩, Matrix.mul_adjugate A,
    fun i k h => ?_, (povzetek_obrnljivost A).2⟩
  have h0 : (A.updateRow k (A i)).det = 0 := Matrix.det_updateRow_eq_zero h
  exact ⟨by rw [h0, (laplace A).2.2 i k h.symm], h0⟩

example := (zakaj_obrnljivost (1 : Matrix (Fin 2) (Fin 2) ℝ)).1 1 (by simp)
example := (zakaj_obrnljivost (1 : Matrix (Fin 2) (Fin 2) ℝ)).2.2.1 0 1 (by decide)
example := (zakaj_obrnljivost (1 : Matrix (Fin 2) (Fin 2) ℝ)).2.2.2 (by simp)

/-- Kviz: det(2A) pri redu 3 in det A = 5.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#kviz-2a
besedilo: »Vsako od treh vrstic pomnožimo z $2$, zato $\det(2A) = 2^3 \cdot 5 = 40$.« -/
theorem kviz_2a (A : Matrix (Fin 3) (Fin 3) ℝ) (h : A.det = 5) :
    ((2 : ℝ) • A).det = 2 ^ 3 * 5 ∧ (2 ^ 3 * 5 : ℝ) = 40 := by
  rw [(det_skalar A 2).2, h]; norm_num

example := kviz_2a (Matrix.diagonal ![5, 1, 1]) (by simp [Fin.prod_univ_three])

/-- Kviz: determinanta reda 2 in tipična napaka 14.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#kviz-det
besedilo: »$3 \cdot 4 - 2 \cdot 1 = 12 - 2 = 10$. Odgovor $14$ dobiš, če produkta sešteješ namesto odšteješ.« -/
theorem kviz_det : det !![3, 2; 1, (4 : ℝ)] = 3 * 4 - 2 * 1 ∧ (3 * 4 - 2 * 1 : ℝ) = 12 - 2 ∧
    (12 - 2 : ℝ) = 10 ∧ (3 * 4 + 2 * 1 : ℝ) = 14 := by
  norm_num [Matrix.det_fin_two_of]

/-- Kviz: katera matrika ni obrnljiva.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#kviz-neobrnljiva
besedilo: »Determinanta je $2 \cdot 2 - 4 \cdot 1 = 0$; vrstici sta sorazmerni. Ostali imata determinanti $3$ in $-1$.« -/
theorem kviz_neobrnljiva : det !![2, 4; 1, (2 : ℝ)] = 2 * 2 - 4 * 1 ∧ (2 * 2 - 4 * 1 : ℝ) = 0 ∧
    (![2, 4] : Fin 2 → ℝ) = (2 : ℝ) • ![1, 2] ∧ ¬ Obrnljiva !![2, 4; 1, 2] ∧ det !![2, 1; 1, (2 : ℝ)] = 3 ∧
    det !![0, 1; 1, (0 : ℝ)] = -1 := by
  rw [obrnljiva_det]; norm_num [Matrix.det_fin_two_of]

/-- Formule pri Primeru 1.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#formule-1
besedilo: »$(A + B)_{ij} = a_{ij} + b_{ij}$, $(\lambda A)_{ij} = \lambda a_{ij}$, $(AB)_{ij} = \sum_k a_{ik} b_{kj}$ (vrstica krat stolpec)« -/
theorem formule_1 {n : ℕ} (A B : Matrix (Fin n) (Fin n) ℝ) (l : ℝ) (i j : Fin n) :
    (A + B) i j = A i j + B i j ∧ (l • A) i j = l * A i j ∧ (A * B) i j = ∑ k, A i k * B k j := ⟨rfl, rfl, rfl⟩

/-- Povzetek: operacije.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#povzetek-operacije
besedilo: »$(AB)_{ij} = \sum_k a_{ik}b_{kj}$ obstaja, ko je $(m \times n)(n \times p)$; $AB \neq BA$ v splošnem.« -/
theorem povzetek_operacije : (∀ (m n p : ℕ) (A : Matrix (Fin m) (Fin n) ℝ) (B : Matrix (Fin n) (Fin p) ℝ) i j,
    (A * B) i j = ∑ k, A i k * B k j) ∧ ¬ ∀ A B : Matrix (Fin 2) (Fin 2) ℝ, A * B = B * A :=
  ⟨fun _ _ _ _ _ _ _ => rfl, ni_komutativno⟩

/-- Formule pri Primeru 3.
trditev: UNI-ULFKKT-MAT/matrike-in-determinante#formule-3
besedilo: »$\det A = \sum_j a_{1j} C_{1j}$, $C_{ij} = (-1)^{i+j} M_{ij}$, $A^{-1} = \dfrac{1}{\det A}[C_{ij}]^T$, $\det(\lambda A) = \lambda^n \det A$, $\det A^{-1} = \dfrac{1}{\det A}$« -/
theorem formule_3 {n : ℕ} (A : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ) (h : A.det ≠ 0) (l : ℝ) :
    A.det = ∑ j, A 0 j * Kof A 0 j ∧
      (∀ i j, Kof A i j = (-1) ^ (i + j : ℕ) * (A.submatrix i.succAbove j.succAbove).det) ∧
      A⁻¹ = (1 / A.det) • (Matrix.of (Kof A))ᵀ ∧ (l • A).det = l ^ (n + 1) * A.det ∧ A⁻¹.det = 1 / A.det :=
  ⟨(laplace A).1 0, fun _ _ => rfl, (prirejenka A).2 h, (det_skalar A l).2, (inverz A h).2.2⟩

example := formule_3 (1 : Matrix (Fin 2) (Fin 2) ℝ) (by simp) 2

end Evklid.Lekcije.UNI_ULFKKT_MAT.MatrikeInDeterminante
