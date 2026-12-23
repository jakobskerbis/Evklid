/-
vir: content/lessons/UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji.md
sha256: ce5f2046107230e4411177f8347f01133f0b2753a781870449a6e0ddc8fc8c93
Model: matrike so `Matrix (Fin n) (Fin n) ℝ` (kjer lekcija govori o kompleksnih vrednostih, ℂ). `Lastni A l v` pomeni
v ≠ 0 in Av = λv, `LV A l`, da tak v obstaja. p_A(λ) je zapisan kot `det (A - l • 1)`. Algebraična večkratnost je
večkratnost ničle Mathlibovega `charpoly` = det(λI − A), ki ima iste ničle. Diagonalizacija je
`A = P * diagonal d * P⁻¹` z det P ≠ 0. Odstotki so deleži, enote so izpuščene.
Vsota in produkt lastnih vrednosti reda n sta nad ℂ (ničle `charpoly` z večkratnostmi, `Multiset`).
Ni v Leanu: izrek »vsota geometričnih večkratnosti je n ↔ diagonalizabilna« in njegova posledica, da matrika z geometrično večkratnostjo < algebraične ni diagonalizabilna
(dokazano je za matriko (2 1; 0 2) in za nalogo s parametrom a ≠ 1), razpad sistema ẋ = Ax v novih spremenljivkah y = P⁻¹x; opisi uporabe (kinetika, kvantna kemija kot zgodba, programi), rešitve sistemov diferencialnih enačb,
geometrija krožnice in elipse, Gram-Schmidtov postopek, navodila za reševanje, vrstice, ki naštevajo, kaj znati za izpit.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_MAT.LastneVrednostiInLastniVektorji

open Matrix

/-- v je lastni vektor matrike A za lastno vrednost l. -/
def Lastni {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (l : ℝ) (v : Fin n → ℝ) : Prop := v ≠ 0 ∧ A *ᵥ v = l • v

/-- l je lastna vrednost matrike A. -/
def LV {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (l : ℝ) : Prop := ∃ v, Lastni A l v

/-- A je diagonalizabilna. -/
def Diag {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : Prop :=
  ∃ (P : Matrix (Fin n) (Fin n) ℝ) (d : Fin n → ℝ), P.det ≠ 0 ∧ A = P * diagonal d * P⁻¹

/-! ## Orodja za konkretne matrike -/

/-- Enačba Av = λv po komponentah, red 2.
pomozno -/
theorem mv2 (a b c d x y l : ℝ) :
    !![a, b; c, d] *ᵥ ![x, y] = l • ![x, y] ↔ (a * x + b * y = l * x ∧ c * x + d * y = l * y) := by
  simp [funext_iff, Fin.forall_fin_succ]
  constructor <;> (rintro ⟨h, k⟩; constructor <;> linarith)

/-- Produkt matrike in vektorja, red 2.
pomozno -/
theorem mvv2 (a b c d x y : ℝ) : !![a, b; c, d] *ᵥ ![x, y] = ![a * x + b * y, c * x + d * y] := by
  ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]

/-- Enačba Av = λv po komponentah, red 3.
pomozno -/
theorem mv3 (a b c d e f g h k x y z l : ℝ) : !![a, b, c; d, e, f; g, h, k] *ᵥ ![x, y, z] = l • ![x, y, z] ↔
    (a * x + b * y + c * z = l * x ∧ d * x + e * y + f * z = l * y ∧ g * x + h * y + k * z = l * z) := by
  simp [funext_iff, Fin.forall_fin_succ]
  constructor <;> (rintro ⟨h, k, m⟩; refine ⟨?_, ?_, ?_⟩ <;> linarith)

/-- A − λI, red 2.
pomozno -/
theorem sub2 (a b c d l : ℝ) : !![a, b; c, d] - l • 1 = !![a - l, b; c, d - l] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp

/-- A − λI, red 3.
pomozno -/
theorem sub3 (a b c d e f g h k l : ℝ) :
    !![a, b, c; d, e, f; g, h, k] - l • 1 = !![a - l, b, c; d, e - l, f; g, h, k - l] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp

/-- A = PDP⁻¹ je pri obrnljivi P isto kot AP = PD.
pomozno -/
theorem diag_iff {n : ℕ} (A P : Matrix (Fin n) (Fin n) ℝ) (d : Fin n → ℝ) (h : P.det ≠ 0) :
    A = P * diagonal d * P⁻¹ ↔ A * P = P * diagonal d := by
  have hu : IsUnit P.det := isUnit_iff_ne_zero.mpr h
  constructor
  · intro e
    calc A * P = P * diagonal d * P⁻¹ * P := by rw [← e]
      _ = P * diagonal d := by rw [Matrix.mul_assoc, Matrix.nonsing_inv_mul P hu, Matrix.mul_one]
  · intro e
    rw [← e, Matrix.mul_assoc, Matrix.mul_nonsing_inv P hu, Matrix.mul_one]

/-! ## Razlaga 1–2 -/

/-- Enačba Av = λv kot homogeni sistem.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#homogeni-sistem
besedilo: »$$(A - \lambda I)\vec{v} = \vec{0},$$« -/
theorem homogeni_sistem {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (l : ℝ) (v : Fin n → ℝ) :
    A *ᵥ v = l • v ↔ (A - l • 1) *ᵥ v = 0 := by
  rw [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, sub_eq_zero]

/-- Lastne vrednosti so ničle det(A − λI).
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#izrek-det
besedilo: »Naj bo $A$ kvadratna matrika reda $n$. Število $\lambda$ je lastna vrednost matrike $A$ natanko tedaj, ko je $\det(A - \lambda I) = 0$.« -/
theorem izrek_det {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (l : ℝ) : LV A l ↔ (A - l • 1).det = 0 := by
  rw [← Matrix.exists_mulVec_eq_zero_iff]
  exact exists_congr fun v => and_congr_right fun _ => homogeni_sistem A l v

/-- Povzetek: definicija in karakteristični polinom.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#povzetek-definicija
besedilo: »$A\vec{v} = \lambda\vec{v}$, $\vec{v} \ne \vec{0}$; lastne vrednosti so ničle karakterističnega polinoma $p_A(\lambda) = \det(A - \lambda I)$.« -/
theorem povzetek_definicija {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (l : ℝ) :
    (LV A l ↔ ∃ v, v ≠ 0 ∧ A *ᵥ v = l • v) ∧ (LV A l ↔ (A - l • 1).det = 0) := ⟨Iff.rfl, izrek_det A l⟩

/-- Pomožno: det(A − λI) = (−1)ⁿ · charpoly(λ).
pomozno -/
theorem det_charpoly {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (l : ℝ) :
    (A - l • 1).det = (-1) ^ n * A.charpoly.eval l ∧ A.charpoly.eval l = (l • 1 - A).det := by
  have h : A.charpoly.eval l = (l • 1 - A).det := by
    rw [Matrix.eval_charpoly, Matrix.scalar_apply, ← Matrix.smul_one_eq_diagonal]
  refine ⟨?_, h⟩
  rw [h, ← neg_sub (l • (1 : Matrix (Fin n) (Fin n) ℝ)) A, Matrix.det_neg, Fintype.card_fin]

/-- Zapis det(λI − A) in število lastnih vrednosti.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#stevilo-vrednosti
besedilo: »ta se razlikuje le za faktor $(-1)^n$, ničle so iste.) Matrika reda $n$ ima zato največ $n$ različnih lastnih vrednosti; nad kompleksnimi števili ima, šteto z večkratnostmi, točno $n$ lastnih vrednosti.« -/
theorem stevilo_vrednosti {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) :
    (∀ l : ℝ, (A - l • 1).det = (-1) ^ n * (l • 1 - A).det ∧ ((A - l • 1).det = 0 ↔ (l • 1 - A).det = 0)) ∧
      {l | LV A l}.Finite ∧ {l | LV A l}.ncard ≤ n ∧
      ∀ B : Matrix (Fin n) (Fin n) ℂ, Multiset.card B.charpoly.roots = n := by
  have h1 : ∀ l : ℝ, (A - l • 1).det = (-1) ^ n * (l • 1 - A).det := fun l => by
    rw [(det_charpoly A l).1, (det_charpoly A l).2]
  have hs : {l | LV A l} = ↑A.charpoly.roots.toFinset := by
    ext l
    rw [Set.mem_ofPred_eq, izrek_det, (det_charpoly A l).1, Finset.mem_coe, Multiset.mem_toFinset,
      Polynomial.mem_roots A.charpoly_monic.ne_zero, Polynomial.IsRoot.def]
    simp
  refine ⟨fun l => ⟨h1 l, by rw [h1]; simp⟩, by rw [hs]; exact Finset.finite_toSet _, ?_, fun B => ?_⟩
  · rw [hs, Set.ncard_coe_finset]
    calc _ ≤ Multiset.card A.charpoly.roots := Multiset.toFinset_card_le _
      _ ≤ A.charpoly.natDegree := Polynomial.card_roots' _
      _ = n := by rw [Matrix.charpoly_natDegree_eq_dim, Fintype.card_fin]
  · rw [← (IsAlgClosed.splits B.charpoly).natDegree_eq_card_roots, Matrix.charpoly_natDegree_eq_dim,
      Fintype.card_fin]

/-! ## Razlaga 3: red 2 -/

/-- Karakteristični polinom matrike reda 2.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#polinom-2
besedilo: »$$p_A(\lambda) = \begin{vmatrix} a - \lambda & b \\ c & d - \lambda \end{vmatrix} = \lambda^2 - (a + d)\lambda + (ad - bc) = \lambda^2 - \operatorname{sl}(A)\,\lambda + \det A,$$« -/
theorem polinom_2 (a b c d l : ℝ) : (!![a, b; c, d] - l • 1).det = det !![a - l, b; c, d - l] ∧
    det !![a - l, b; c, d - l] = l ^ 2 - (a + d) * l + (a * d - b * c) ∧
    l ^ 2 - (a + d) * l + (a * d - b * c) = l ^ 2 - (!![a, b; c, d]).trace * l + det !![a, b; c, d] := by
  refine ⟨by rw [sub2], by rw [Matrix.det_fin_two_of]; ring, ?_⟩
  rw [Matrix.det_fin_two_of, Matrix.trace_fin_two_of]

/-- Vietovi formuli za matriko reda 2 (nad ℂ).
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#viete
besedilo: »je $p_A(\lambda) = (\lambda - \lambda_1)(\lambda - \lambda_2) = \lambda^2 - (\lambda_1 + \lambda_2)\lambda + \lambda_1\lambda_2$; primerjava koeficientov (Vietovi formuli) da $\lambda_1 + \lambda_2 = \operatorname{sl}(A)$ in $\lambda_1\lambda_2 = \det A$.« -/
theorem viete (A : Matrix (Fin 2) (Fin 2) ℂ) (l1 l2 : ℂ) (h : ∀ l : ℂ, (A - l • 1).det = (l - l1) * (l - l2)) :
    (∀ l : ℂ, (l - l1) * (l - l2) = l ^ 2 - (l1 + l2) * l + l1 * l2) ∧ l1 + l2 = A.trace ∧ l1 * l2 = A.det := by
  have h0 := h 0
  have h1 := h 1
  simp only [Matrix.det_fin_two, Matrix.sub_apply, Matrix.smul_apply, Matrix.one_apply, smul_eq_mul] at h0 h1
  simp at h0 h1
  refine ⟨fun l => by ring, ?_, ?_⟩
  · rw [Matrix.trace_fin_two]; linear_combination h1 - h0
  · rw [Matrix.det_fin_two]; linear_combination -h0

example := viete 0 0 0 (fun l => by simp [Matrix.det_fin_two])

/-- Red n: vsota lastnih vrednosti (nad ℂ, z večkratnostmi) je sled, produkt je determinanta.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#sled-produkt
besedilo: »Splošno velja za matrike reda $n$: vsota lastnih vrednosti (šteto z algebraičnimi večkratnostmi) je enaka sledi, produkt pa determinanti.« -/
theorem sled_produkt {n : ℕ} (A : Matrix (Fin n) (Fin n) ℂ) :
    A.charpoly.roots.sum = A.trace ∧ A.charpoly.roots.prod = A.det ∧ A.charpoly.roots.card = n ∧
      ∀ l : ℂ, l ∈ A.charpoly.roots ↔ (A - l • 1).det = 0 := by
  refine ⟨(trace_eq_sum_roots_charpoly A).symm, (det_eq_prod_roots_charpoly A).symm, ?_, fun l => ?_⟩
  · rw [← (IsAlgClosed.splits A.charpoly).natDegree_eq_card_roots, Matrix.charpoly_natDegree_eq_dim, Fintype.card_fin]
  · rw [Polynomial.mem_roots A.charpoly_monic.ne_zero, Polynomial.IsRoot.def, Matrix.eval_charpoly, ← neg_sub, Matrix.det_neg,
      Matrix.scalar_apply, ← Matrix.smul_one_eq_diagonal]
    simp

/-- Primer brez reševanja karakteristične enačbe.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#sled-pet
besedilo: »Determinanta je $4 - 4 = 0$, zato je ena lastna vrednost $0$. Sled je $5$, zato je druga $5 - 0 = 5$.« -/
theorem sled_pet (l : ℝ) : det !![1, 2; 2, (4 : ℝ)] = 4 - 4 ∧ (4 - 4 : ℝ) = 0 ∧ (!![1, 2; 2, (4 : ℝ)]).trace = 5 ∧
    (5 - 0 : ℝ) = 5 ∧ (LV !![1, 2; 2, 4] l ↔ l = 0 ∨ l = 5) := by
  refine ⟨by norm_num [Matrix.det_fin_two_of], by norm_num, by norm_num [Matrix.trace_fin_two_of], by norm_num, ?_⟩
  rw [izrek_det, (polinom_2 _ _ _ _ _).1, (polinom_2 _ _ _ _ _).2.1,
    show l ^ 2 - (1 + 4) * l + (1 * 4 - 2 * 2) = l * (l - 5) by ring, mul_eq_zero, sub_eq_zero]

/-! ## Razlaga 4–6 -/

/-- Lastni podprostor je jedro A − λI.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#lastni-podprostor
besedilo: »tvorijo **lastni podprostor** $E_\lambda = \ker(A - \lambda I)$, jedro matrike $A - \lambda I$.« -/
theorem lastni_podprostor {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (l : ℝ) (v : Fin n → ℝ) :
    v ∈ LinearMap.ker (A - l • 1).mulVecLin ↔ A *ᵥ v = l • v := by
  rw [LinearMap.mem_ker, Matrix.mulVecLin_apply, homogeni_sistem]

/-- Povzetek: lastni vektorji so neničelne rešitve homogenega sistema.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#povzetek-podprostor
besedilo: »Lastni vektorji za $\lambda$: neničelne rešitve $(A - \lambda I)\vec{v} = \vec{0}$; lastni podprostor $E_\lambda$.« -/
theorem povzetek_podprostor {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (l : ℝ) (v : Fin n → ℝ) :
    (Lastni A l v ↔ v ≠ 0 ∧ (A - l • 1) *ᵥ v = 0) ∧
      (Lastni A l v ↔ v ≠ 0 ∧ v ∈ LinearMap.ker (A - l • 1).mulVecLin) :=
  ⟨and_congr_right fun _ => homogeni_sistem A l v, and_congr_right fun _ => (lastni_podprostor A l v).symm⟩

/-- Ničelni vektor ni lastni vektor.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#nicelni-vektor
besedilo: »Sistem $(A - \lambda I)\vec{v} = \vec{0}$ ima vedno rešitev $\vec{0}$; ta ni lastni vektor.« -/
theorem nicelni_vektor {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (l : ℝ) :
    (A - l • 1) *ᵥ (0 : Fin n → ℝ) = 0 ∧ ¬ Lastni A l 0 := ⟨Matrix.mulVec_zero _, fun h => h.1 rfl⟩

/-- Geometrična in algebraična večkratnost.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#veckratnosti
besedilo: »$$1 \le \text{geometrična večkratnost} \le \text{algebraična večkratnost}.$$« -/
theorem veckratnosti {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (l : ℝ) (h : LV A l) :
    1 ≤ Module.finrank ℝ (LinearMap.ker (A - l • 1).mulVecLin) ∧
      Module.finrank ℝ (LinearMap.ker (A - l • 1).mulVecLin) ≤ A.charpoly.rootMultiplicity l := by
  have e : LinearMap.ker (A - l • 1).mulVecLin = Module.End.eigenspace (Matrix.toLin' A) l := by
    ext v
    rw [lastni_podprostor, Module.End.mem_eigenspace_iff, Matrix.toLin'_apply]
  constructor
  · rw [Nat.one_le_iff_ne_zero, ne_eq, Submodule.finrank_eq_zero]
    obtain ⟨v, hv, hA⟩ := h
    intro hb
    have := (lastni_podprostor A l v).mpr hA
    rw [hb, Submodule.mem_bot] at this
    exact hv this
  · rw [e, ← Matrix.charpoly_toLin' A]
    exact LinearMap.finrank_eigenspace_le _ _

example := veckratnosti (1 : Matrix (Fin 1) (Fin 1) ℝ) 1 ⟨fun _ => 1, fun h => by simpa using congrFun h 0, by simp⟩

/-- Trikotna (in diagonalna) matrika: lastne vrednosti so diagonalni elementi.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#trikotna
besedilo: »Pri **trikotni** (in diagonalni) matriki so lastne vrednosti kar diagonalni elementi, ker je determinanta trikotne matrike produkt diagonale.« -/
theorem trikotna {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : (∀ i j, j < i → A i j = 0) ∨ ∀ i j, i < j → A i j = 0) :
    A.det = ∏ i, A i i ∧ (∀ l : ℝ, (A - l • 1).det = ∏ i, (A i i - l)) ∧ ∀ l : ℝ, LV A l ↔ ∃ i, l = A i i := by
  have hd : ∀ B : Matrix (Fin n) (Fin n) ℝ, ((∀ i j, j < i → B i j = 0) ∨ ∀ i j, i < j → B i j = 0) → B.det = ∏ i, B i i := fun B hB =>
    hB.elim (fun h => det_of_isUpperTriangular fun i j hij => h i j hij) fun h => det_of_isLowerTriangular B fun i j hij => h i j hij
  have hp : ∀ l : ℝ, (A - l • 1).det = ∏ i, (A i i - l) := fun l => by
    rw [hd _ (h.imp (fun h i j hij => ?_) fun h i j hij => ?_)]
    · simp
    · simp [h i j hij, hij.ne']
    · simp [h i j hij, hij.ne]
  refine ⟨hd A h, hp, fun l => ?_⟩
  rw [izrek_det, hp, Finset.prod_eq_zero_iff]
  simp [sub_eq_zero, eq_comm]

example := trikotna (!![1, 1; 0, (2 : ℝ)]) (Or.inl fun i j h => by fin_cases i <;> fin_cases j <;> simp at h ⊢)

/-- A + cI ima lastne vrednosti λ + c; v splošnem lastne vrednosti vsote niso vsote (A = (0 1; 0 0), B = (0 0; 1 0): 1 ≠ 0 + 0).
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#vsota-matrik
besedilo: »Lastne vrednosti $A + B$ v splošnem niso vsote lastnih vrednosti matrik $A$ in $B$; to velja le v posebnih primerih (npr. $A + cI$ ima lastne vrednosti $\lambda + c$).« -/
theorem vsota_matrik : (∀ (n : ℕ) (A : Matrix (Fin n) (Fin n) ℝ) (c m : ℝ), LV (A + c • 1) m ↔ ∃ l, LV A l ∧ m = l + c) ∧
    ∃ A B : Matrix (Fin 2) (Fin 2) ℝ, ∃ m, LV (A + B) m ∧ ¬ ∃ l k, LV A l ∧ LV B k ∧ m = l + k := by
  refine ⟨fun n A c m => ?_, !![0, 1; 0, 0], !![0, 0; 1, 0], 1, ?_, ?_⟩
  · have e : A + c • 1 - m • 1 = A - (m - c) • 1 := by rw [sub_smul]; abel
    rw [izrek_det, e, ← izrek_det]
    exact ⟨fun h => ⟨m - c, h, by ring⟩, fun ⟨l, h, hm⟩ => by rwa [hm, add_sub_cancel_right]⟩
  · rw [izrek_det]; norm_num [det_fin_two]
  · rintro ⟨l, k, hl, hk, h⟩
    rw [izrek_det, sub2, det_fin_two_of] at hl hk
    have h1 : l = 0 := by nlinarith
    have h2 : k = 0 := by nlinarith
    norm_num [h1, h2] at h

/-- Obrnljivost, potence in inverz na lastnem vektorju.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#posebni-primeri
besedilo: »Matrika je **obrnljiva** natanko tedaj, ko $0$ ni njena lastna vrednost, ker je $\det A = p_A(0)$. Če je $A\vec{v} = \lambda\vec{v}$, je $A^k\vec{v} = \lambda^k\vec{v}$ za vsak naravni $k$: res je $A^2\vec{v} = A(\lambda\vec{v}) = \lambda A\vec{v} = \lambda^2\vec{v}$, naprej z indukcijo. Za obrnljivo matriko enakost $A\vec{v} = \lambda\vec{v}$ pomnožimo z $A^{-1}$ in dobimo $\vec{v} = \lambda A^{-1}\vec{v}$, torej $A^{-1}\vec{v} = \lambda^{-1}\vec{v}$ (tu je $\lambda \neq 0$).« -/
theorem posebni_primeri {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) :
    (IsUnit A ↔ ¬ LV A 0) ∧ A.det = (A - (0 : ℝ) • 1).det ∧
      ∀ (l : ℝ) (v : Fin n → ℝ), A *ᵥ v = l • v → (∀ k : ℕ, (A ^ k) *ᵥ v = l ^ k • v) ∧
        (A ^ 2) *ᵥ v = A *ᵥ (l • v) ∧ A *ᵥ (l • v) = l • (A *ᵥ v) ∧ l • (A *ᵥ v) = l ^ 2 • v ∧
        (IsUnit A → v = l • (A⁻¹ *ᵥ v) ∧ (v ≠ 0 → l ≠ 0 ∧ A⁻¹ *ᵥ v = l⁻¹ • v)) := by
  have h0 : A.det = (A - (0 : ℝ) • 1).det := by rw [zero_smul, sub_zero]
  refine ⟨by rw [izrek_det, ← h0, Matrix.isUnit_iff_isUnit_det, isUnit_iff_ne_zero], h0, fun l v h => ?_⟩
  have hk : ∀ k : ℕ, (A ^ k) *ᵥ v = l ^ k • v := by
    intro k
    induction k with
    | zero => simp
    | succ k ih => rw [pow_succ, ← Matrix.mulVec_mulVec, h, Matrix.mulVec_smul, ih, smul_smul, pow_succ, mul_comm]
  refine ⟨hk, by rw [sq, ← Matrix.mulVec_mulVec, h], Matrix.mulVec_smul _ _ _, by rw [h, smul_smul, sq],
    fun hu => ?_⟩
  have hi : v = l • (A⁻¹ *ᵥ v) := by
    rw [← Matrix.mulVec_smul, ← h, Matrix.mulVec_mulVec,
      Matrix.nonsing_inv_mul A ((Matrix.isUnit_iff_isUnit_det A).mp hu), Matrix.one_mulVec]
  refine ⟨hi, fun hv => ?_⟩
  have hl : l ≠ 0 := by
    rintro rfl
    rw [zero_smul] at hi
    exact hv hi
  refine ⟨hl, ?_⟩
  conv_rhs => rw [hi]
  rw [smul_smul, inv_mul_cancel₀ hl, one_smul]

example := (posebni_primeri (1 : Matrix (Fin 2) (Fin 2) ℝ)).2.2 1 ![1, 0] (by simp)
example := ((posebni_primeri (1 : Matrix (Fin 2) (Fin 2) ℝ)).2.2 1 ![1, 0] (by simp)).2.2.2.2 isUnit_one

/-- Matrika zasuka za φ: lastni vrednosti cos φ ± i sin φ; če sin φ ≠ 0, realnega lastnega vektorja ni.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#vrtenje
besedilo: »Realna matrika ima lahko kompleksne lastne vrednosti: matrika zasuka ravnine za kot $\varphi$ (ki ni večkratnik $\pi$) nima realnega lastnega vektorja, njeni lastni vrednosti sta $\cos\varphi \pm i\sin\varphi$.« -/
theorem vrtenje (φ : ℝ) : (∀ l : ℂ, (!![(Real.cos φ : ℂ), -Real.sin φ; (Real.sin φ : ℂ), Real.cos φ] - l • (1 : Matrix (Fin 2) (Fin 2) ℂ)).det = 0 ↔
      l = Real.cos φ + Complex.I * Real.sin φ ∨ l = Real.cos φ - Complex.I * Real.sin φ) ∧
    ((∀ k : ℤ, φ ≠ k * Real.pi) → ∀ l : ℝ, ¬ LV !![Real.cos φ, -Real.sin φ; Real.sin φ, Real.cos φ] l) := by
  refine ⟨fun l => ?_, fun hk l hl => ?_⟩
  · rw [← sub_eq_zero (a := l), ← sub_eq_zero (a := l) (b := _ - _), ← mul_eq_zero, det_fin_two]
    have : ∀ z w : ℂ, z = w → (z = 0 ↔ w = 0) := by rintro z _ rfl; rfl
    apply this
    simp
    linear_combination (Complex.sin φ) ^ 2 * Complex.I_sq
  · rw [izrek_det, sub2, det_fin_two_of] at hl
    have h0 : Real.sin φ ^ 2 = 0 := by nlinarith [sq_nonneg (Real.cos φ - l), sq_nonneg (Real.sin φ)]
    obtain ⟨k, h⟩ := Real.sin_eq_zero_iff.1 (pow_eq_zero_iff two_ne_zero |>.1 h0)
    exact hk k h.symm

example := (vrtenje 1).2 (fun k h => by
  have h3 := Real.pi_gt_three
  rcases lt_or_ge 0 k with hk | hk
  · have : (1 : ℝ) ≤ k := by exact_mod_cast hk
    nlinarith
  · have : (k : ℝ) ≤ 0 := by exact_mod_cast hk
    nlinarith)

/-! ## Razlaga 7: diagonalizacija -/

/-- Diagonalizacija v dveh oblikah.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#diagonalizacija
besedilo: »$$A = PDP^{-1} \quad\text{oziroma}\quad P^{-1}AP = D.$$« -/
theorem diagonalizacija {n : ℕ} (A P : Matrix (Fin n) (Fin n) ℝ) (d : Fin n → ℝ) (h : P.det ≠ 0) :
    A = P * diagonal d * P⁻¹ ↔ P⁻¹ * A * P = diagonal d := by
  have hu : IsUnit P.det := isUnit_iff_ne_zero.mpr h
  rw [diag_iff A P d h]
  constructor
  · intro e; rw [Matrix.mul_assoc, e, ← Matrix.mul_assoc, Matrix.nonsing_inv_mul P hu, Matrix.one_mul]
  · intro e; rw [← e, ← Matrix.mul_assoc, ← Matrix.mul_assoc, Matrix.mul_nonsing_inv P hu, Matrix.one_mul]

example := diagonalizacija (1 : Matrix (Fin 2) (Fin 2) ℝ) 1 1 (by simp)

/-- Dokaz izreka: AP = PD po stolpcih; P je obrnljiva natanko pri neodvisnih stolpcih.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#dokaz-diagonalizacije
besedilo: »Enakost $A = PDP^{-1}$ je enakovredna $AP = PD$. Njen $j$-ti stolpec na levi je $A\vec{v}_j$, na desni pa $\lambda_j\vec{v}_j$, zato $AP = PD$ pomeni natanko $A\vec{v}_j = \lambda_j\vec{v}_j$ za vse $j$. Matrika $P$ je obrnljiva natanko tedaj, ko so njeni stolpci linearno neodvisni.« -/
theorem dokaz_diagonalizacije {n : ℕ} (A P : Matrix (Fin n) (Fin n) ℝ) (d : Fin n → ℝ) :
    (P.det ≠ 0 → (A = P * diagonal d * P⁻¹ ↔ A * P = P * diagonal d)) ∧
      (∀ j, (A * P).col j = A *ᵥ P.col j ∧ (P * diagonal d).col j = d j • P.col j) ∧
      (A * P = P * diagonal d ↔ ∀ j, A *ᵥ P.col j = d j • P.col j) ∧
      (P.det ≠ 0 ↔ LinearIndependent ℝ P.col) := by
  have h1 : ∀ j, (A * P).col j = A *ᵥ P.col j ∧ (P * diagonal d).col j = d j • P.col j := by
    intro j
    refine ⟨rfl, ?_⟩
    ext i; simp [Matrix.col, Matrix.mul_diagonal, mul_comm]
  refine ⟨diag_iff A P d, h1, ⟨fun e j => ?_, fun e => ?_⟩, ?_⟩
  · rw [← (h1 j).1, ← (h1 j).2, e]
  · ext i j
    have := (h1 j).1.trans ((e j).trans (h1 j).2.symm)
    exact congrFun this i
  · rw [Matrix.linearIndependent_col_iff_isUnit, Matrix.isUnit_iff_isUnit_det, isUnit_iff_ne_zero]

example := (dokaz_diagonalizacije (1 : Matrix (Fin 2) (Fin 2) ℝ) 1 1).1 (by simp)

/-- Povzetek: diagonalizabilnost je obstoj n neodvisnih lastnih vektorjev.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#povzetek-diagonalizacija
besedilo: »Diagonalizacija $A = PDP^{-1}$: stolpci $P$ so lastni vektorji, $D$ ima lastne vrednosti na diagonali; mogoča natanko pri $n$ linearno neodvisnih lastnih vektorjih.« -/
theorem povzetek_diagonalizacija {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) :
    (∀ P d, P.det ≠ 0 → A = P * diagonal d * P⁻¹ → ∀ j, Lastni A (d j) (P.col j)) ∧
      (Diag A ↔ ∃ (v : Fin n → Fin n → ℝ) (d : Fin n → ℝ), LinearIndependent ℝ v ∧ ∀ j, Lastni A (d j) (v j)) := by
  have h1 : ∀ P d, P.det ≠ 0 → A = P * diagonal d * P⁻¹ → ∀ j, Lastni A (d j) (P.col j) := by
    intro P d h e j
    obtain ⟨a, -, b, c⟩ := dokaz_diagonalizacije A P d
    exact ⟨(c.mp h).ne_zero j, b.mp ((a h).mp e) j⟩
  refine ⟨h1, ?_, ?_⟩
  · rintro ⟨P, d, h, e⟩
    exact ⟨P.col, d, (dokaz_diagonalizacije A P d).2.2.2.mp h, h1 P d h e⟩
  · rintro ⟨v, d, hv, hl⟩
    obtain ⟨a, -, b, c⟩ := dokaz_diagonalizacije A (Matrix.of v)ᵀ d
    have hd := c.mpr hv
    exact ⟨_, d, hd, (a hd).mpr (b.mpr fun j => (hl j).2)⟩

example := (povzetek_diagonalizacija (1 : Matrix (Fin 2) (Fin 2) ℝ)).1 1 1 (by simp) (by simp)

/-- Spektralni izrek za realno simetrično matriko.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#spektralni-izrek
besedilo: »obstajata ortogonalna matrika $Q$ ($Q^TQ = I$) in diagonalna $D$, da je $A = QDQ^T$ (**spektralni izrek**).« -/
theorem spektralni_izrek {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : Aᵀ = A) :
    ∃ (Q : Matrix (Fin n) (Fin n) ℝ) (d : Fin n → ℝ), Qᵀ * Q = 1 ∧ A = Q * diagonal d * Qᵀ := by
  have hA : A.IsHermitian := by rw [Matrix.IsHermitian, Matrix.conjTranspose_eq_transpose_of_trivial, h]
  refine ⟨(hA.eigenvectorUnitary : Matrix (Fin n) (Fin n) ℝ), hA.eigenvalues, ?_, ?_⟩
  · have := Unitary.coe_star_mul_self hA.eigenvectorUnitary
    rwa [Matrix.star_eq_conjTranspose, Matrix.conjTranspose_eq_transpose_of_trivial] at this
  · have := hA.spectral_theorem
    rw [Unitary.conjStarAlgAut_apply, Matrix.star_eq_conjTranspose,
      Matrix.conjTranspose_eq_transpose_of_trivial] at this
    exact this

example := spektralni_izrek (1 : Matrix (Fin 2) (Fin 2) ℝ) (by simp)

/-- Povzetek: različne lastne vrednosti ali simetrija dasta diagonalizabilnost.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#povzetek-zadosten
besedilo: »Različne lastne vrednosti ali simetrična matrika zagotavljajo diagonalizabilnost; simetrična: $A = QDQ^T$ z ortogonalno $Q$.« -/
theorem povzetek_zadosten {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) :
    ((∃ d : Fin n → ℝ, Function.Injective d ∧ ∀ j, LV A (d j)) → Diag A) ∧
      (Aᵀ = A → Diag A ∧ ∃ (Q : Matrix (Fin n) (Fin n) ℝ) (d : Fin n → ℝ), Qᵀ * Q = 1 ∧
        A = Q * diagonal d * Qᵀ) := by
  constructor
  · rintro ⟨d, hd, hl⟩
    choose v hv using hl
    refine (povzetek_diagonalizacija A).2.mpr ⟨v, d, ?_, hv⟩
    refine Module.End.eigenvectors_linearIndependent' (Matrix.toLin' A) d hd v fun i => ?_
    exact ⟨Module.End.mem_eigenspace_iff.mpr (by rw [Matrix.toLin'_apply]; exact (hv i).2), (hv i).1⟩
  · intro h
    obtain ⟨Q, d, h1, h2⟩ := spektralni_izrek A h
    refine ⟨⟨Q, d, fun h0 => ?_, ?_⟩, Q, d, h1, h2⟩
    · have := congrArg Matrix.det h1
      rw [Matrix.det_mul, h0, mul_zero, Matrix.det_one] at this
      exact zero_ne_one this
    · rwa [Matrix.inv_eq_left_inv h1]

example := (povzetek_zadosten (1 : Matrix (Fin 1) (Fin 1) ℝ)).1
  ⟨1, Function.injective_of_subsingleton _, fun _ => ⟨fun _ => 1, fun h => by simpa using congrFun h 0, by simp⟩⟩
example := (povzetek_zadosten (1 : Matrix (Fin 2) (Fin 2) ℝ)).2 (by simp)

/-- Neodvisnost lastnih vektorjev za različne lastne vrednosti; ključna enakost dokaza.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#neodvisnost
besedilo: »Enakost pomnožimo z $A$ in posebej z $\lambda_k$ ter ju odštejemo: $c_1(\lambda_1 - \lambda_k)\vec{v}_1 + \dots + c_{k-1}(\lambda_{k-1} - \lambda_k)\vec{v}_{k-1} = \vec{0}$.« -/
theorem neodvisnost {n k : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (l : Fin k → ℝ) (v : Fin k → Fin n → ℝ)
    (hl : Function.Injective l) (hv : ∀ i, Lastni A (l i) (v i)) :
    LinearIndependent ℝ v ∧ ∀ (c : Fin k → ℝ) (m : Fin k), ∑ i, c i • v i = 0 →
      ∑ i ∈ Finset.univ.erase m, (c i * (l i - l m)) • v i = 0 := by
  constructor
  · refine Module.End.eigenvectors_linearIndependent' (Matrix.toLin' A) l hl v fun i => ?_
    exact ⟨Module.End.mem_eigenspace_iff.mpr (by rw [Matrix.toLin'_apply]; exact (hv i).2), (hv i).1⟩
  · intro c m h
    have h1 : ∑ i, (c i * l i) • v i = 0 := by
      have := congrArg (A *ᵥ ·) h
      simp only [Matrix.mulVec_sum, Matrix.mulVec_smul, Matrix.mulVec_zero] at this
      rw [← this]
      exact Finset.sum_congr rfl fun i _ => by rw [(hv i).2, smul_smul]
    have h2 : ∑ i, (c i * (l i - l m)) • v i = 0 := by
      have e : ∀ i, (c i * (l i - l m)) • v i = (c i * l i) • v i - l m • (c i • v i) := by
        intro i; rw [mul_sub, sub_smul, smul_smul, mul_comm (l m)]
      simp only [e, Finset.sum_sub_distrib, h1, ← Finset.smul_sum, h, smul_zero, sub_zero]
    rw [← h2, ← Finset.add_sum_erase _ _ (Finset.mem_univ m)]
    simp

example := neodvisnost (1 : Matrix (Fin 1) (Fin 1) ℝ) (k := 1) 1 (fun _ _ => 1) (Function.injective_of_subsingleton _)
  (fun _ => ⟨fun h => by simpa using congrFun h 0, by simp⟩)

/-- Pravokotnost lastnih vektorjev simetrične matrike.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#pravokotnost
besedilo: »Naj bo $A^T = A$, $A\vec{u} = \lambda\vec{u}$, $A\vec{w} = \mu\vec{w}$ in $\lambda \ne \mu$. Ker je $(A\vec{u}) \cdot \vec{w} = (A\vec{u})^T\vec{w} = \vec{u}^TA^T\vec{w} = \vec{u} \cdot (A\vec{w})$, velja $\lambda\,\vec{u} \cdot \vec{w} = \mu\,\vec{u} \cdot \vec{w}$, torej $(\lambda - \mu)\,\vec{u} \cdot \vec{w} = 0$ in $\vec{u} \cdot \vec{w} = 0$.« -/
theorem pravokotnost {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (u w : Fin n → ℝ) (l m : ℝ) (h : Aᵀ = A)
    (hu : A *ᵥ u = l • u) (hw : A *ᵥ w = m • w) (hlm : l ≠ m) :
    (A *ᵥ u) ⬝ᵥ w = u ⬝ᵥ (Aᵀ *ᵥ w) ∧ u ⬝ᵥ (Aᵀ *ᵥ w) = u ⬝ᵥ (A *ᵥ w) ∧ l * (u ⬝ᵥ w) = m * (u ⬝ᵥ w) ∧
      (l - m) * (u ⬝ᵥ w) = 0 ∧ u ⬝ᵥ w = 0 := by
  have h1 : (A *ᵥ u) ⬝ᵥ w = u ⬝ᵥ (Aᵀ *ᵥ w) := by
    rw [Matrix.dotProduct_mulVec, Matrix.vecMul_transpose]
  have h2 : l * (u ⬝ᵥ w) = m * (u ⬝ᵥ w) := by
    rw [h, hu, hw, smul_dotProduct, dotProduct_smul] at h1; exact h1
  have h3 : (l - m) * (u ⬝ᵥ w) = 0 := by rw [sub_mul, h2, sub_self]
  exact ⟨h1, by rw [h], h2, h3, (mul_eq_zero.mp h3).resolve_left (sub_ne_zero.mpr hlm)⟩

example := pravokotnost (Matrix.diagonal (![1, 2])) (![1, 0]) (![0, 1]) 1 2 (by simp)
  (by ext i; fin_cases i <;> simp [Matrix.mulVec_diagonal]) (by ext i; fin_cases i <;> simp [Matrix.mulVec_diagonal])
  (by norm_num)

/-- Matrika (2 1; 0 2): dvojna lastna vrednost 2, E₂ je premica skozi (1, 0), ni diagonalizabilna.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#ni-diagonalizabilna
besedilo: »$\begin{pmatrix} 2 & 1 \\ 0 & 2 \end{pmatrix}$ ima dvojno lastno vrednost $2$, lastni podprostor pa je le premica s smernim vektorjem $(1, 0)$.« -/
theorem ni_diagonalizabilna : (∀ l : ℝ, (!![2, 1; 0, (2 : ℝ)] - l • 1).det = (l - 2) ^ 2) ∧
    (∀ v : Fin 2 → ℝ, !![2, 1; 0, (2 : ℝ)] *ᵥ v = (2 : ℝ) • v ↔ ∃ t : ℝ, v = t • ![1, 0]) ∧ ¬ Diag !![2, 1; 0, (2 : ℝ)] := by
  have hp : ∀ l : ℝ, (!![2, 1; 0, (2 : ℝ)] - l • 1).det = (l - 2) ^ 2 := fun l => by rw [sub2, det_fin_two_of]; ring
  refine ⟨hp, fun v => ?_, ?_⟩
  · rw [show v = ![v 0, v 1] by ext i; fin_cases i <;> rfl, mv2]
    constructor
    · rintro ⟨h, -⟩
      have : v 1 = 0 := by linarith
      exact ⟨v 0, by ext i; fin_cases i <;> simp [this]⟩
    · rintro ⟨t, h⟩
      have : v 1 = 0 := by simpa using congrFun h 1
      rw [this]; constructor <;> ring
  · rintro ⟨P, d, h, e⟩
    have hl : ∀ j, d j = 2 := fun j => by
      have := (izrek_det _ _).1 ⟨_, (povzetek_diagonalizacija _).1 P d h e j⟩
      rw [hp] at this
      linarith [pow_eq_zero_iff two_ne_zero |>.1 this]
    have hD : diagonal d = (2 : ℝ) • (1 : Matrix (Fin 2) (Fin 2) ℝ) := by
      rw [show d = fun _ => 2 from funext hl, Matrix.smul_one_eq_diagonal]
    rw [hD, mul_smul_comm, mul_one, smul_mul_assoc, Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.2 h)] at e
    have := congrFun (congrFun e 0) 1
    simp at this

/-- Matrika 2I: vsak neničelni vektor je lastni, dim E₂ = 2.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#dva-i
besedilo: »Tu je $A - 2I$ ničelna matrika, zato je vsak neničelni vektor lastni in $\dim E_2 = 2$« -/
theorem dva_i : (!![2, 0; 0, (2 : ℝ)]) - (2 : ℝ) • 1 = 0 ∧ (∀ v : Fin 2 → ℝ, v ≠ 0 → Lastni !![2, 0; 0, 2] 2 v) ∧
    Module.finrank ℝ (LinearMap.ker (!![2, 0; 0, (2 : ℝ)] - (2 : ℝ) • 1).mulVecLin) = 2 := by
  have h : (!![2, 0; 0, (2 : ℝ)]) - (2 : ℝ) • 1 = 0 := by
    rw [sub2]; ext i j; fin_cases i <;> fin_cases j <;> simp
  refine ⟨h, fun v hv => ⟨hv, (homogeni_sistem _ _ _).mpr (by rw [h, Matrix.zero_mulVec])⟩, ?_⟩
  rw [h, Matrix.mulVecLin_zero, LinearMap.ker_zero, finrank_top, Module.finrank_fin_fun]

example := dva_i.2.1 (![1, 0]) (fun h => by simpa using congrFun h 0)

/-- Potence diagonalizirane matrike.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#potence
besedilo: »Potence: $A^k = PD^kP^{-1}$, kjer je $D^k$ diagonalna z elementi $\lambda_i^k$.« -/
theorem potence {n : ℕ} (A P : Matrix (Fin n) (Fin n) ℝ) (d : Fin n → ℝ) (h : P.det ≠ 0)
    (hA : A = P * diagonal d * P⁻¹) (k : ℕ) :
    A ^ k = P * diagonal d ^ k * P⁻¹ ∧ diagonal d ^ k = diagonal fun i => d i ^ k := by
  have hu : IsUnit P.det := isUnit_iff_ne_zero.mpr h
  refine ⟨?_, by rw [Matrix.diagonal_pow]; rfl⟩
  induction k with
  | zero => rw [pow_zero, pow_zero, mul_one, Matrix.mul_nonsing_inv P hu]
  | succ k ih =>
    rw [pow_succ, ih, hA, pow_succ]
    calc P * diagonal d ^ k * P⁻¹ * (P * diagonal d * P⁻¹) =
        P * diagonal d ^ k * (P⁻¹ * P) * diagonal d * P⁻¹ := by simp only [Matrix.mul_assoc]
      _ = P * (diagonal d ^ k * diagonal d) * P⁻¹ := by
        rw [Matrix.nonsing_inv_mul P hu, Matrix.mul_one, Matrix.mul_assoc P]

example := potence (1 : Matrix (Fin 2) (Fin 2) ℝ) 1 1 (by simp) (by simp) 3

/-! ## Primer 1 -/

/-- Primer 1, karakteristični polinom.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#primer-1-polinom
besedilo: »$\operatorname{sl}(A) = 4 + 3 = 7$, $\det A = 4 \cdot 3 - 1 \cdot 2 = 10$, zato $p_A(\lambda) = \lambda^2 - 7\lambda + 10 = (\lambda - 5)(\lambda - 2)$.« -/
theorem primer1_polinom (l : ℝ) : (!![4, 1; 2, (3 : ℝ)]).trace = 4 + 3 ∧ (4 + 3 : ℝ) = 7 ∧
    det !![4, 1; 2, (3 : ℝ)] = 4 * 3 - 1 * 2 ∧ (4 * 3 - 1 * 2 : ℝ) = 10 ∧
    (!![4, 1; 2, (3 : ℝ)] - l • 1).det = l ^ 2 - 7 * l + 10 ∧ l ^ 2 - 7 * l + 10 = (l - 5) * (l - 2) := by
  refine ⟨Matrix.trace_fin_two_of _ _ _ _, by norm_num, Matrix.det_fin_two_of _ _ _ _, by norm_num, ?_, by ring⟩
  rw [(polinom_2 _ _ _ _ _).1, (polinom_2 _ _ _ _ _).2.1]; ring

/-- Primer 1, lastni vrednosti.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#primer-1-vrednosti
besedilo: »Lastni vrednosti: $\lambda_1 = 5$, $\lambda_2 = 2$. Preizkus: $5 + 2 = 7 = \operatorname{sl}(A)$, $5 \cdot 2 = 10 = \det A$« -/
theorem primer1_vrednosti (l : ℝ) : (LV !![4, 1; 2, 3] l ↔ l = 5 ∨ l = 2) ∧
    (5 + 2 : ℝ) = 7 ∧ (7 : ℝ) = (!![4, 1; 2, (3 : ℝ)]).trace ∧ (5 * 2 : ℝ) = 10 ∧
    (10 : ℝ) = det !![4, 1; 2, (3 : ℝ)] := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := primer1_polinom l
  refine ⟨?_, by norm_num, by rw [h1, h2], by norm_num, by rw [h3, h4]⟩
  rw [izrek_det, h5, h6, mul_eq_zero, sub_eq_zero, sub_eq_zero]

/-- Primer 1, lastni vektorji za 5.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#primer-1-pet
besedilo: »Za $\lambda_1 = 5$: $A - 5I = \begin{pmatrix} -1 & 1 \\ 2 & -2 \end{pmatrix}$. Enačba $-v_1 + v_2 = 0$ da $v_2 = v_1$, torej $\vec{v}_1 = (1, 1)$.« -/
theorem primer1_pet (x y : ℝ) : !![4, 1; 2, (3 : ℝ)] - (5 : ℝ) • 1 = !![-1, 1; 2, -2] ∧ (-x + y = 0 ↔ y = x) ∧
    (!![4, 1; 2, 3] *ᵥ ![x, y] = (5 : ℝ) • ![x, y] ↔ -x + y = 0) ∧ Lastni !![4, 1; 2, 3] 5 ![1, 1] := by
  refine ⟨by rw [sub2]; norm_num, ⟨fun h => by linarith, fun h => by linarith⟩, ?_, ?_, ?_⟩
  · rw [mv2]; exact ⟨fun h => by linarith [h.1], fun h => ⟨by linarith, by linarith⟩⟩
  · exact fun h => by simpa using congrFun h 0
  · rw [mv2]; norm_num

/-- Primer 1, lastni vektorji za 2.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#primer-1-dva
besedilo: »Za $\lambda_2 = 2$: $A - 2I = \begin{pmatrix} 2 & 1 \\ 2 & 1 \end{pmatrix}$. Enačba $2v_1 + v_2 = 0$ da $v_2 = -2v_1$, torej $\vec{v}_2 = (1, -2)$.« -/
theorem primer1_dva (x y : ℝ) : !![4, 1; 2, (3 : ℝ)] - (2 : ℝ) • 1 = !![2, 1; 2, 1] ∧
    (2 * x + y = 0 ↔ y = -2 * x) ∧
    (!![4, 1; 2, 3] *ᵥ ![x, y] = (2 : ℝ) • ![x, y] ↔ 2 * x + y = 0) ∧ Lastni !![4, 1; 2, 3] 2 ![1, -2] := by
  refine ⟨by rw [sub2]; norm_num, ⟨fun h => by linarith, fun h => by linarith⟩, ?_, ?_, ?_⟩
  · rw [mv2]; exact ⟨fun h => by linarith [h.1], fun h => ⟨by linarith, by linarith⟩⟩
  · exact fun h => by simpa using congrFun h 0
  · rw [mv2]; norm_num

/-- Primer 1, preizkus.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#primer-1-preizkus
besedilo: »$A(1, 1)^T = (5, 5)^T = 5\,(1, 1)^T$ in $A(1, -2)^T = (2, -4)^T = 2\,(1, -2)^T$« -/
theorem primer1_preizkus : !![4, 1; 2, (3 : ℝ)] *ᵥ ![1, 1] = ![5, 5] ∧ ![5, 5] = (5 : ℝ) • ![1, (1 : ℝ)] ∧
    !![4, 1; 2, (3 : ℝ)] *ᵥ ![1, -2] = ![2, -4] ∧ ![2, -4] = (2 : ℝ) • ![1, (-2 : ℝ)] := by
  rw [mvv2, mvv2]; norm_num

/-- Na sliki: v smereh (1, 1) in (1, −2) je preslikava razteg s 5 in 2.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#na-sliki
besedilo: »Premica skozi $(1, 1)$ se preslika sama vase in se raztegne s faktorjem $5$, premica skozi $(1, -2)$ s faktorjem $2$.« -/
theorem na_sliki (t : ℝ) : !![4, 1; 2, (3 : ℝ)] *ᵥ (t • ![1, 1]) = (5 : ℝ) • (t • ![1, 1]) ∧
    !![4, 1; 2, (3 : ℝ)] *ᵥ (t • ![1, -2]) = (2 : ℝ) • (t • ![1, -2]) := by
  rw [Matrix.mulVec_smul, Matrix.mulVec_smul, (primer1_pet 0 0).2.2.2.2, (primer1_dva 0 0).2.2.2.2]
  exact ⟨smul_comm _ _ _, smul_comm _ _ _⟩

/-! ## Primer 2 -/

/-- Prehodna matrika iz Primera 2. -/
def M : Matrix (Fin 2) (Fin 2) ℝ := !![0.9, 0.2; 0.1, 0.8]

/-- Primer 2, karakteristični polinom.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#primer-2-polinom
besedilo: »$\operatorname{sl}(M) = 1{,}7$, $\det M = 0{,}72 - 0{,}02 = 0{,}70$, zato $p_M(\lambda) = \lambda^2 - 1{,}7\lambda + 0{,}7 = (\lambda - 1)(\lambda - 0{,}7)$.« -/
theorem primer2_polinom (l : ℝ) : M.trace = 1.7 ∧ M.det = 0.72 - 0.02 ∧ (0.72 - 0.02 : ℝ) = 0.70 ∧
    (M - l • 1).det = l ^ 2 - 1.7 * l + 0.7 ∧ l ^ 2 - 1.7 * l + 0.7 = (l - 1) * (l - 0.7) := by
  refine ⟨by rw [M, Matrix.trace_fin_two_of]; norm_num, by rw [M, Matrix.det_fin_two_of]; norm_num,
    by norm_num, ?_, by ring⟩
  rw [M, (polinom_2 _ _ _ _ _).1, (polinom_2 _ _ _ _ _).2.1]; ring

/-- Primer 2, lastni vektorji.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#primer-2-vektorji
besedilo: »Za $\lambda_1 = 1$: $M - I = \begin{pmatrix} -0{,}1 & 0{,}2 \\ 0{,}1 & -0{,}2 \end{pmatrix}$, od tod $v_1 = 2v_2$ in $\vec{v}_1 = (2, 1)$. Za $\lambda_2 = 0{,}7$: $M - 0{,}7I = \begin{pmatrix} 0{,}2 & 0{,}2 \\ 0{,}1 & 0{,}1 \end{pmatrix}$, od tod $\vec{v}_2 = (1, -1)$.« -/
theorem primer2_vektorji (x y : ℝ) : M - (1 : ℝ) • 1 = !![-0.1, 0.2; 0.1, -0.2] ∧
    (M *ᵥ ![x, y] = (1 : ℝ) • ![x, y] ↔ x = 2 * y) ∧ Lastni M 1 ![2, 1] ∧
    M - (0.7 : ℝ) • 1 = !![0.2, 0.2; 0.1, 0.1] ∧ (M *ᵥ ![x, y] = (0.7 : ℝ) • ![x, y] ↔ y = -x) ∧
    Lastni M 0.7 ![1, -1] := by
  refine ⟨by rw [M, sub2]; norm_num, ?_, ⟨fun h => by simpa using congrFun h 1, by rw [M, mv2]; norm_num⟩,
    by rw [M, sub2]; norm_num, ?_, ⟨fun h => by simpa using congrFun h 0, by rw [M, mv2]; norm_num⟩⟩
  · rw [M, mv2]; exact ⟨fun h => by linarith [h.1], fun h => ⟨by linarith, by linarith⟩⟩
  · rw [M, mv2]; exact ⟨fun h => by linarith [h.1], fun h => ⟨by linarith, by linarith⟩⟩

/-- Primer 2, začetni vektor v bazi lastnih vektorjev.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#primer-2-baza
besedilo: »$c_1(2, 1) + c_2(1, -1) = (1, 0)$ da $c_1 = c_2 = 1/3$.« -/
theorem primer2_baza (c1 c2 : ℝ) :
    c1 • ![2, 1] + c2 • ![1, -1] = ![1, (0 : ℝ)] ↔ (c1 = 1 / 3 ∧ c2 = 1 / 3) := by
  have e : c1 • ![2, 1] + c2 • ![1, -1] = ![1, (0 : ℝ)] ↔ (c1 * 2 + c2 = 1 ∧ c1 - c2 = 0) := by
    simp [funext_iff, Fin.forall_fin_succ, sub_eq_add_neg]
  rw [e]
  exact ⟨fun ⟨h, k⟩ => ⟨by linarith, by linarith⟩, fun ⟨h, k⟩ => by rw [h, k]; norm_num⟩

/-- Zaprta oblika deležev: x_k = Mᵏx₀ = c₁λ₁ᵏv₁ + c₂λ₂ᵏv₂.
pomozno -/
theorem potence_M (k : ℕ) :
    M ^ k *ᵥ ![1, 0] = ![1 / 3 * 2 + 1 / 3 * 0.7 ^ k, 1 / 3 - 1 / 3 * 0.7 ^ k] := by
  induction k with
  | zero => ext i; fin_cases i <;> norm_num
  | succ k ih =>
    rw [pow_succ', ← Matrix.mulVec_mulVec, ih, M, mvv2, pow_succ]
    congr 1
    · ring
    · congr 1; ring

/-- Primer 2, deleža po 10 korakih.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#primer-2-deset
besedilo: »$\vec{x}_{10} = \tfrac{1}{3}(2, 1) + \tfrac{1}{3}\,0{,}7^{10}\,(1, -1)$. Ker je $0{,}7^{10} \approx 0{,}0282$, je $\vec{x}_{10} \approx (0{,}676;\,0{,}324)$.« -/
theorem primer2_deset : M ^ 10 *ᵥ ![1, 0] = (1 / 3 : ℝ) • ![2, 1] + (1 / 3 * 0.7 ^ 10 : ℝ) • ![1, -1] ∧
    |(0.7 : ℝ) ^ 10 - 0.0282| < 0.00005 ∧ |(M ^ 10 *ᵥ ![1, 0]) 0 - 0.676| < 0.0005 ∧
    |(M ^ 10 *ᵥ ![1, 0]) 1 - 0.324| < 0.0005 := by
  rw [potence_M]
  refine ⟨?_, by rw [abs_lt]; norm_num, ?_, ?_⟩
  · ext i; fin_cases i <;> norm_num
  · rw [abs_lt]; norm_num
  · rw [abs_lt]; norm_num

/-- Primer 2, ravnotežje.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#primer-2-ravnotezje
besedilo: »Ko $k \to \infty$, gre $0{,}7^k \to 0$, zato $\vec{x}_\infty = (2/3, 1/3)$; to je lastni vektor za $\lambda = 1$, normiran tako, da je vsota deležev $1$.« -/
theorem primer2_ravnotezje : Filter.Tendsto (fun k : ℕ => (0.7 : ℝ) ^ k) Filter.atTop (nhds 0) ∧
    Filter.Tendsto (fun k : ℕ => M ^ k *ᵥ ![1, 0]) Filter.atTop (nhds ![2 / 3, 1 / 3]) ∧
    Lastni M 1 ![2 / 3, 1 / 3] ∧ (2 / 3 + 1 / 3 : ℝ) = 1 := by
  have h : Filter.Tendsto (fun k : ℕ => (0.7 : ℝ) ^ k) Filter.atTop (nhds 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  refine ⟨h, ?_, ⟨fun h => by simpa using congrFun h 0, by rw [M, mv2]; norm_num⟩, by norm_num⟩
  rw [tendsto_pi_nhds]
  simp only [potence_M]
  intro i
  fin_cases i
  · have := (h.const_mul (1 / 3)).const_add (1 / 3 * 2)
    norm_num at this ⊢; exact this
  · have := (h.const_mul (1 / 3)).const_sub (1 / 3)
    norm_num at this ⊢; exact this

/-- Primer 2, odgovor.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#primer-2-odgovor
besedilo: »$M = PDP^{-1}$ s $P = \begin{pmatrix} 2 & 1 \\ 1 & -1 \end{pmatrix}$ in $D = \operatorname{diag}(1;\,0{,}7)$; po $10$ korakih je v obliki $\mathrm{A}$ okoli $67{,}6\,\%$, v obliki $\mathrm{B}$ okoli $32{,}4\,\%$ molekul; v ravnotežju sta deleža $2/3$ in $1/3$.« -/
theorem primer2_odgovor : M = !![2, 1; 1, -1] * diagonal ![1, 0.7] * (!![2, 1; 1, (-1 : ℝ)])⁻¹ ∧
    |(M ^ 10 *ᵥ ![1, 0]) 0 - 67.6 / 100| < 0.0005 ∧ |(M ^ 10 *ᵥ ![1, 0]) 1 - 32.4 / 100| < 0.0005 ∧
    Filter.Tendsto (fun k : ℕ => M ^ k *ᵥ ![1, 0]) Filter.atTop (nhds ![2 / 3, 1 / 3]) := by
  refine ⟨?_, ?_, ?_, primer2_ravnotezje.2.1⟩
  · rw [diag_iff _ _ _ (by norm_num [Matrix.det_fin_two_of])]
    ext i j; fin_cases i <;> fin_cases j <;> norm_num [M, Matrix.mul_apply, Fin.sum_univ_two]
  · have := primer2_deset.2.2.1; norm_num at this ⊢; exact this
  · have := primer2_deset.2.2.2; norm_num at this ⊢; exact this

/-! ## Primer 3 -/

/-- Matrika iz Primera 3. -/
def A3 : Matrix (Fin 3) (Fin 3) ℝ := !![3, 1, 1; 1, 3, 1; 1, 1, 3]

/-- Matrika samih enic. -/
def J : Matrix (Fin 3) (Fin 3) ℝ := !![1, 1, 1; 1, 1, 1; 1, 1, 1]

/-- Primer 3, determinanta v μ = 3 − λ.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#primer-3-mu
besedilo: »Označimo $\mu = 3 - \lambda$. Tedaj $\det(A - \lambda I) = \begin{vmatrix} \mu & 1 & 1 \\ 1 & \mu & 1 \\ 1 & 1 & \mu \end{vmatrix} = \mu^3 - 3\mu + 2 = (\mu - 1)^2(\mu + 2)$ (po Sarrusovem pravilu: $\mu^3 + 1 + 1 - \mu - \mu - \mu$).« -/
theorem primer3_mu (l m : ℝ) (h : m = 3 - l) : (A3 - l • 1).det = det !![m, 1, 1; 1, m, 1; 1, 1, m] ∧
    det !![m, 1, 1; 1, m, 1; 1, 1, m] = m ^ 3 + 1 + 1 - m - m - m ∧
    m ^ 3 + 1 + 1 - m - m - m = m ^ 3 - 3 * m + 2 ∧ m ^ 3 - 3 * m + 2 = (m - 1) ^ 2 * (m + 2) := by
  subst h
  refine ⟨by rw [A3, sub3], ?_, by ring, by ring⟩
  simp [Matrix.det_fin_three]; ring

example := primer3_mu 5 (-2) (by norm_num)

/-- Primer 3, polinom v λ.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#primer-3-lambda
besedilo: »Nazaj v $\lambda$: $\mu - 1 = 2 - \lambda$ in $\mu + 2 = 5 - \lambda$, torej $p_A(\lambda) = (2 - \lambda)^2(5 - \lambda) = -\lambda^3 + 9\lambda^2 - 24\lambda + 20$.« -/
theorem primer3_lambda (l : ℝ) : (3 - l) - 1 = 2 - l ∧ (3 - l) + 2 = 5 - l ∧
    (A3 - l • 1).det = (2 - l) ^ 2 * (5 - l) ∧ (2 - l) ^ 2 * (5 - l) = -l ^ 3 + 9 * l ^ 2 - 24 * l + 20 := by
  obtain ⟨h1, h2, h3, h4⟩ := primer3_mu l _ rfl
  refine ⟨by ring, by ring, ?_, by ring⟩
  rw [h1, h2, h3, h4]; ring

/-- Primer 3, lastne vrednosti.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#primer-3-vrednosti
besedilo: »Preizkus: $5 + 2 + 2 = 9 = \operatorname{sl}(A)$, $5 \cdot 2 \cdot 2 = 20 = \det A$« -/
theorem primer3_vrednosti (l : ℝ) : (LV A3 l ↔ l = 5 ∨ l = 2) ∧ (5 + 2 + 2 : ℝ) = 9 ∧ (9 : ℝ) = A3.trace ∧
    (5 * 2 * 2 : ℝ) = 20 ∧ (20 : ℝ) = A3.det := by
  refine ⟨?_, by norm_num, by norm_num [A3, Matrix.trace_fin_three], by norm_num,
    by norm_num [A3, Matrix.det_fin_three]⟩
  rw [izrek_det, (primer3_lambda l).2.2.1, mul_eq_zero, pow_eq_zero_iff (by norm_num), or_comm]
  exact or_congr ⟨fun h => by linarith, fun h => by linarith⟩ ⟨fun h => by linarith, fun h => by linarith⟩

/-- Pomožno: vektor reda 3 po komponentah.
pomozno -/
theorem vek3 (v : Fin 3 → ℝ) : v = ![v 0, v 1, v 2] := by ext i; fin_cases i <;> rfl

/-- Primer 3, E₅.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#primer-3-e5
besedilo: »Za $\lambda = 5$: $A - 5I = \begin{pmatrix} -2 & 1 & 1 \\ 1 & -2 & 1 \\ 1 & 1 & -2 \end{pmatrix}$. Vsota vrstic je nič, z eliminacijo dobimo $x = y = z$, torej $E_5 = \operatorname{Lin}\{(1, 1, 1)\}$.« -/
theorem primer3_e5 : A3 - (5 : ℝ) • 1 = !![-2, 1, 1; 1, -2, 1; 1, 1, -2] ∧
    (![-2, 1, 1] + ![1, -2, 1] + ![1, 1, -2] : Fin 3 → ℝ) = 0 ∧
    (∀ x y z : ℝ, A3 *ᵥ ![x, y, z] = (5 : ℝ) • ![x, y, z] ↔ x = y ∧ y = z) ∧
    LinearMap.ker (A3 - (5 : ℝ) • 1).mulVecLin = Submodule.span ℝ {![1, 1, 1]} := by
  have h : ∀ x y z : ℝ, A3 *ᵥ ![x, y, z] = (5 : ℝ) • ![x, y, z] ↔ x = y ∧ y = z := by
    intro x y z
    rw [A3, mv3]
    exact ⟨fun ⟨a, b, c⟩ => ⟨by linarith, by linarith⟩, fun ⟨a, b⟩ => ⟨by linarith, by linarith, by linarith⟩⟩
  refine ⟨by rw [A3, sub3]; norm_num, by ext i; fin_cases i <;> norm_num, h, ?_⟩
  ext v
  rw [lastni_podprostor, Submodule.mem_span_singleton, vek3 v, h]
  constructor
  · rintro ⟨a, b⟩; exact ⟨v 0, by ext i; fin_cases i <;> simp [a, b]⟩
  · rintro ⟨t, ht⟩
    have h0 := congrFun ht 0; have h1 := congrFun ht 1; have h2 := congrFun ht 2
    simp at h0 h1 h2
    exact ⟨by linarith, by linarith⟩

/-- Primer 3, E₂.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#primer-3-e2
besedilo: »Za $\lambda = 2$: $A - 2I$ ima vse elemente enake $1$, zato je sistem ena sama enačba $x + y + z = 0$.« -/
theorem primer3_e2 : A3 - (2 : ℝ) • 1 = J ∧ (∀ i j, J i j = 1) ∧
    (∀ x y z : ℝ, A3 *ᵥ ![x, y, z] = (2 : ℝ) • ![x, y, z] ↔ x + y + z = 0) ∧
    ∀ x y z : ℝ, x + y + z = 0 ↔ ∃ s t : ℝ, ![x, y, z] = s • ![1, -1, 0] + t • ![1, 0, -1] := by
  refine ⟨by rw [A3, J, sub3]; norm_num, fun i j => by fin_cases i <;> fin_cases j <;> rfl, fun x y z => ?_,
    fun x y z => ⟨fun h => ⟨-y, -z, ?_⟩, ?_⟩⟩
  · rw [A3, mv3]
    exact ⟨fun h => by linarith [h.1], fun h => ⟨by linarith, by linarith, by linarith⟩⟩
  · ext i; fin_cases i <;> simp; linarith
  · rintro ⟨s, t, h⟩
    have h0 := congrFun h 0; have h1 := congrFun h 1; have h2 := congrFun h 2
    simp at h0 h1 h2
    linarith

/-- Pomožno: A = 2I + J, J² = 3J.
pomozno -/
theorem A3_J : A3 = (2 : ℝ) • 1 + J ∧ J * J = (3 : ℝ) • J := by
  refine ⟨by rw [← primer3_e2.1]; abel, ?_⟩
  rw [J, Matrix.mul_fin_three]; norm_num

/-- Primer 3, J na lastnih vektorjih.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#primer-3-j
besedilo: »Za potence zapišemo $A = 2I + J$, kjer ima $J$ vse elemente enake $1$. Velja $J(1, 1, 1)^T = 3\,(1, 1, 1)^T$ in $J\vec{w} = \vec{0}$ za vsak $\vec{w} \in E_2$, ker je vsota komponent takega $\vec{w}$ enaka $0$.« -/
theorem primer3_j : A3 = (2 : ℝ) • 1 + J ∧ (∀ i j, J i j = 1) ∧ J *ᵥ ![1, 1, 1] = (3 : ℝ) • ![1, 1, 1] ∧
    ∀ w ∈ LinearMap.ker (A3 - (2 : ℝ) • 1).mulVecLin, J *ᵥ w = 0 ∧ w 0 + w 1 + w 2 = 0 := by
  refine ⟨A3_J.1, primer3_e2.2.1, by rw [J, mv3]; norm_num, fun w hw => ⟨?_, ?_⟩⟩
  · rw [primer3_e2.1] at hw; exact hw
  · rw [lastni_podprostor, vek3 w] at hw; exact (primer3_e2.2.2.1 _ _ _).mp hw

example := primer3_j.2.2.2 0 (Submodule.zero_mem _)

/-- Pomožno: matriki, ki se ujemata na bazi, sta enaki.
pomozno -/
theorem ujemanje {n : ℕ} (b : Module.Basis (Fin n) ℝ (Fin n → ℝ)) (B C : Matrix (Fin n) (Fin n) ℝ) (h : ∀ i, B *ᵥ b i = C *ᵥ b i) : B = C :=
  Matrix.toLin'.injective (b.ext fun i => by simpa using h i)

/-- Primer 3, potenca Aⁿ.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#primer-3-potenca
besedilo: »Torej $\gamma = \frac{5^n - 2^n}{3}$. Matriki, ki se ujemata na bazi iz lastnih vektorjev, sta enaki, zato $A^n = 2^nI + \frac{5^n - 2^n}{3}J$.« -/
theorem primer3_potenca (n : ℕ) : (∀ g : ℝ, 2 ^ n + 3 * g = 5 ^ n ↔ g = (5 ^ n - 2 ^ n) / 3) ∧
    (∀ (b : Module.Basis (Fin 3) ℝ (Fin 3 → ℝ)) (B C : Matrix (Fin 3) (Fin 3) ℝ), (∀ i, B *ᵥ b i = C *ᵥ b i) → B = C) ∧
    A3 ^ n = (2 ^ n : ℝ) • 1 + ((5 ^ n - 2 ^ n) / 3 : ℝ) • J := by
  refine ⟨fun g => ⟨fun h => by linarith, fun h => by linarith⟩, ujemanje, ?_⟩
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, ih, A3_J.1]
    simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, A3_J.2, smul_smul]
    match_scalars <;> ring

example := (primer3_potenca 2).2.1 (Pi.basisFun ℝ (Fin 3)) 1 1 (fun _ => rfl)

/-- Primer 3, preizkus pri n = 2.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#primer-3-kvadrat
besedilo: »formula da $A^2 = 4I + 7J$, torej diagonalne elemente $11$ in ostale $7$. Neposredno: $3 \cdot 3 + 1 \cdot 1 + 1 \cdot 1 = 11$ in $3 \cdot 1 + 1 \cdot 3 + 1 \cdot 1 = 7$« -/
theorem primer3_kvadrat : A3 ^ 2 = (4 : ℝ) • 1 + (7 : ℝ) • J ∧ A3 ^ 2 = !![11, 7, 7; 7, 11, 7; 7, 7, 11] ∧
    (3 * 3 + 1 * 1 + 1 * 1 : ℝ) = 11 ∧ (3 * 1 + 1 * 3 + 1 * 1 : ℝ) = 7 := by
  refine ⟨by rw [(primer3_potenca 2).2.2]; norm_num, ?_, by norm_num, by norm_num⟩
  rw [sq, A3, Matrix.mul_fin_three]; norm_num

/-- Primer 3, inverz.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#primer-3-inverz
besedilo: »$A^{-1} = \frac{1}{2}I + \frac{1}{3}\left(\frac{1}{5} - \frac{1}{2}\right)J = \frac{1}{2}I - \frac{1}{10}J$. Preizkus z $J^2 = 3J$: $(2I + J)\left(\frac{1}{2}I - \frac{1}{10}J\right) = I - \frac{1}{5}J + \frac{1}{2}J - \frac{3}{10}J = I$« -/
theorem primer3_inverz : A3⁻¹ = (1 / 2 : ℝ) • 1 + (1 / 3 * (1 / 5 - 1 / 2) : ℝ) • J ∧
    (1 / 2 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ) + (1 / 3 * (1 / 5 - 1 / 2) : ℝ) • J =
      (1 / 2 : ℝ) • 1 - (1 / 10 : ℝ) • J ∧ J ^ 2 = (3 : ℝ) • J ∧
    ((2 : ℝ) • 1 + J) * ((1 / 2 : ℝ) • 1 - (1 / 10 : ℝ) • J) =
      1 - (1 / 5 : ℝ) • J + (1 / 2 : ℝ) • J - (3 / 10 : ℝ) • J ∧
    (1 : Matrix (Fin 3) (Fin 3) ℝ) - (1 / 5 : ℝ) • J + (1 / 2 : ℝ) • J - (3 / 10 : ℝ) • J = 1 := by
  have h2 : (1 / 2 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ) + (1 / 3 * (1 / 5 - 1 / 2) : ℝ) • J =
      (1 / 2 : ℝ) • 1 - (1 / 10 : ℝ) • J := by match_scalars <;> norm_num
  have h4 : ((2 : ℝ) • 1 + J) * ((1 / 2 : ℝ) • 1 - (1 / 10 : ℝ) • J) =
      1 - (1 / 5 : ℝ) • J + (1 / 2 : ℝ) • J - (3 / 10 : ℝ) • J := by
    simp only [add_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, A3_J.2]
    match_scalars <;> norm_num
  have h5 : (1 : Matrix (Fin 3) (Fin 3) ℝ) - (1 / 5 : ℝ) • J + (1 / 2 : ℝ) • J - (3 / 10 : ℝ) • J = 1 := by
    match_scalars <;> norm_num
  exact ⟨Matrix.inv_eq_right_inv (by rw [h2, A3_J.1, h4, h5]), h2, by rw [sq, A3_J.2], h4, h5⟩

/-- Primer 3, odgovor.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#primer-3-odgovor
besedilo: »$p_A(\lambda) = -(\lambda - 5)(\lambda - 2)^2$, $A = PDP^{-1}$ s $P = \begin{pmatrix} 1 & 1 & 1 \\ 1 & -1 & 0 \\ 1 & 0 & -1 \end{pmatrix}$ in $D = \operatorname{diag}(5, 2, 2)$. Lastna vektorja za $2$ sta pravokotna na $(1, 1, 1)$, kot zagotavlja spektralni izrek. Velja $A^n = 2^nI + \frac{5^n - 2^n}{3}J$ in $A^{-1} = \frac{1}{2}I - \frac{1}{10}J$: diagonalni elementi inverza so $\frac{2}{5}$, ostali $-\frac{1}{10}$.« -/
theorem primer3_odgovor : (∀ l : ℝ, (A3 - l • 1).det = -(l - 5) * (l - 2) ^ 2) ∧
    A3 = !![1, 1, 1; 1, -1, 0; 1, 0, -1] * diagonal ![5, 2, 2] * (!![1, 1, 1; 1, -1, 0; 1, 0, (-1 : ℝ)])⁻¹ ∧
    ![1, -1, 0] ⬝ᵥ ![1, 1, (1 : ℝ)] = 0 ∧ ![1, 0, -1] ⬝ᵥ ![1, 1, (1 : ℝ)] = 0 ∧
    (∀ n : ℕ, A3 ^ n = (2 ^ n : ℝ) • 1 + ((5 ^ n - 2 ^ n) / 3 : ℝ) • J) ∧
    A3⁻¹ = (1 / 2 : ℝ) • 1 - (1 / 10 : ℝ) • J ∧ ∀ i j, A3⁻¹ i j = if i = j then 2 / 5 else -(1 / 10) := by
  have hi : A3⁻¹ = (1 / 2 : ℝ) • 1 - (1 / 10 : ℝ) • J := primer3_inverz.1.trans primer3_inverz.2.1
  refine ⟨fun l => by rw [(primer3_lambda l).2.2.1]; ring, ?_, ?_, ?_, fun n => (primer3_potenca n).2.2, hi, ?_⟩
  · rw [diag_iff _ _ _ (by norm_num [Matrix.det_fin_three])]
    ext i j; fin_cases i <;> fin_cases j <;> norm_num [A3, Matrix.mul_apply, Fin.sum_univ_three, Matrix.diagonal]
  · norm_num [dotProduct, Fin.sum_univ_three]
  · norm_num [dotProduct, Fin.sum_univ_three]
  · intro i j
    rw [hi, Matrix.sub_apply, Matrix.smul_apply, Matrix.smul_apply, primer3_e2.2.1, Matrix.one_apply]
    split_ifs <;> norm_num

/-! ## Izpitna naloga 1 -/

/-- Matrika s parametrom iz izpitne naloge 1. -/
def B1 (a : ℝ) : Matrix (Fin 3) (Fin 3) ℝ := !![1, a, 1; 0, 2, 1; 0, 0, 1]

/-- Izpit 1, karakteristični polinom.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#izpit-1-polinom
besedilo: »Matrika je zgornje trikotna, zato je $p_A(\lambda) = (1 - \lambda)^2(2 - \lambda)$: lastna vrednost $1$ je dvojna, $2$ enojna (za vsak $a$).« -/
theorem izpit1_polinom (a l : ℝ) : (B1 a - l • 1).det = (1 - l) ^ 2 * (2 - l) ∧
    (LV (B1 a) l ↔ l = 1 ∨ l = 2) := by
  have h : (B1 a - l • 1).det = (1 - l) ^ 2 * (2 - l) := by
    rw [B1, sub3]; simp [Matrix.det_fin_three]; ring
  refine ⟨h, ?_⟩
  rw [izrek_det, h, mul_eq_zero, pow_eq_zero_iff (by norm_num)]
  exact or_congr ⟨fun h => by linarith, fun h => by linarith⟩ ⟨fun h => by linarith, fun h => by linarith⟩

/-- Izpit 1, kdaj sta vrstici A − I odvisni.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#izpit-1-vrstici
besedilo: »$A - I = \begin{pmatrix} 0 & a & 1 \\ 0 & 1 & 1 \\ 0 & 0 & 0 \end{pmatrix}$. Vrstici $(0, a, 1)$ in $(0, 1, 1)$ sta linearno odvisni natanko tedaj, ko je $a = 1$.« -/
theorem izpit1_vrstici (a : ℝ) : B1 a - (1 : ℝ) • 1 = !![0, a, 1; 0, 1, 1; 0, 0, 0] ∧
    (¬ LinearIndependent ℝ ![![0, a, 1], ![0, 1, (1 : ℝ)]] ↔ a = 1) := by
  refine ⟨by rw [B1, sub3]; norm_num, ?_⟩
  rw [LinearIndependent.pair_iff]
  constructor
  · intro h
    by_contra ha
    apply h
    intro s t e
    have h1 := congrFun e 1; have h2 := congrFun e 2
    simp at h1 h2
    have hs : s * (a - 1) = 0 := by linarith
    have hs0 := (mul_eq_zero.mp hs).resolve_right (sub_ne_zero.mpr ha)
    exact ⟨hs0, by linarith⟩
  · rintro rfl h
    have := (h 1 (-1) (by ext i; fin_cases i <;> simp)).1
    norm_num at this

/-- Izpit 1, E₁ za a ≠ 1.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#izpit-1-ni
besedilo: »torej $\dim E_1 = 3 - 2 = 1 < 2$: matrika ni diagonalizabilna.« -/
theorem izpit1_ni (a : ℝ) (ha : a ≠ 1) :
    LinearMap.ker (B1 a - (1 : ℝ) • 1).mulVecLin = Submodule.span ℝ {![1, 0, 0]} ∧
      Module.finrank ℝ (LinearMap.ker (B1 a - (1 : ℝ) • 1).mulVecLin) = 1 ∧ (3 - 2 = 1 ∧ 1 < 2) ∧ ¬ Diag (B1 a) := by
  have ha' : a - 1 ≠ 0 := sub_ne_zero.mpr ha
  have hk : LinearMap.ker (B1 a - (1 : ℝ) • 1).mulVecLin = Submodule.span ℝ {![1, 0, 0]} := by
    ext v
    rw [lastni_podprostor, Submodule.mem_span_singleton, vek3 v, B1, mv3]
    constructor
    · rintro ⟨h1, h2, h3⟩
      have hz : (a - 1) * v 1 = 0 := by linarith
      have hy := (mul_eq_zero.mp hz).resolve_left ha'
      have hz2 : v 2 = 0 := by rw [hy] at h2; linarith
      exact ⟨v 0, by ext i; fin_cases i <;> simp [hy, hz2]⟩
    · rintro ⟨t, ht⟩
      have h1 := congrFun ht 1; have h2 := congrFun ht 2
      simp at h1 h2
      rw [← h1, ← h2]
      exact ⟨by ring, by ring, by ring⟩
  refine ⟨hk, ?_, by norm_num, ?_⟩
  · rw [hk]; exact finrank_span_singleton (fun h => by simpa using congrFun h 0)
  · rintro ⟨P, d, h, e⟩
    apply h
    refine Matrix.det_eq_zero_of_row_eq_zero 2 fun j => ?_
    have hj := ((povzetek_diagonalizacija _).1 P d h e j).2
    rw [vek3 (P.col j), B1, mv3] at hj
    obtain ⟨h1, h2, h3⟩ := hj
    change (P.col j) 2 = 0
    by_contra hz
    have hd : d j = 1 := by
      have : (d j - 1) * P.col j 2 = 0 := by linarith
      linarith [(mul_eq_zero.mp this).resolve_right hz]
    rw [hd] at h1 h2
    have hy : P.col j 1 = -P.col j 2 := by linarith
    rw [hy] at h1
    have : (a - 1) * P.col j 2 = 0 := by linarith
    exact hz ((mul_eq_zero.mp this).resolve_left ha')

example := izpit1_ni 0 (by norm_num)

/-- Izpit 1, E₁ za a = 1.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#izpit-1-e1
besedilo: »sistem je ena enačba $y + z = 0$, $x$ je prost: $E_1 = \operatorname{Lin}\{(1, 0, 0), (0, 1, -1)\}$« -/
theorem izpit1_e1 (x y z : ℝ) : (B1 1 *ᵥ ![x, y, z] = (1 : ℝ) • ![x, y, z] ↔ y + z = 0) ∧
    (y + z = 0 ↔ ∃ s t : ℝ, ![x, y, z] = s • ![1, 0, 0] + t • ![0, 1, -1]) := by
  constructor
  · rw [B1, mv3]
    exact ⟨fun h => by linarith [h.2.1], fun h => ⟨by linarith, by linarith, by linarith⟩⟩
  · constructor
    · intro h; exact ⟨x, y, by ext i; fin_cases i <;> simp; linarith⟩
    · rintro ⟨s, t, h⟩
      have h1 := congrFun h 1; have h2 := congrFun h 2
      simp at h1 h2
      linarith

/-- Izpit 1, E₂ za a = 1.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#izpit-1-e2
besedilo: »$A - 2I = \begin{pmatrix} -1 & 1 & 1 \\ 0 & 0 & 1 \\ 0 & 0 & -1 \end{pmatrix}$ da $z = 0$ in $y = x$, torej $E_2 = \operatorname{Lin}\{(1, 1, 0)\}$.« -/
theorem izpit1_e2 (x y z : ℝ) : B1 1 - (2 : ℝ) • 1 = !![-1, 1, 1; 0, 0, 1; 0, 0, -1] ∧
    (B1 1 *ᵥ ![x, y, z] = (2 : ℝ) • ![x, y, z] ↔ z = 0 ∧ y = x) ∧
    (z = 0 ∧ y = x ↔ ∃ t : ℝ, ![x, y, z] = t • ![1, 1, 0]) := by
  refine ⟨by rw [B1, sub3]; norm_num, ?_, ?_⟩
  · rw [B1, mv3]
    exact ⟨fun ⟨h1, h2, h3⟩ => ⟨by linarith, by linarith⟩, fun ⟨h1, h2⟩ => ⟨by linarith, by linarith, by linarith⟩⟩
  · constructor
    · rintro ⟨rfl, rfl⟩; exact ⟨y, by ext i; fin_cases i <;> simp⟩
    · rintro ⟨t, h⟩
      have h0 := congrFun h 0; have h1 := congrFun h 1; have h2 := congrFun h 2
      simp at h0 h1 h2
      exact ⟨h2, by linarith⟩

/-- Izpit 1, P in D za a = 1.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#izpit-1-pd
besedilo: »$P = \begin{pmatrix} 1 & 0 & 1 \\ 0 & 1 & 1 \\ 0 & -1 & 0 \end{pmatrix}$, $D = \operatorname{diag}(1, 1, 2)$. Preizkus: $\det P = 1 \neq 0$, $A(0, 1, -1)^T = (0, 1, -1)^T$ in $A(1, 1, 0)^T = (2, 2, 0)^T$« -/
theorem izpit1_pd : det !![1, 0, 1; 0, 1, 1; 0, -1, (0 : ℝ)] = 1 ∧
    B1 1 = !![1, 0, 1; 0, 1, 1; 0, -1, 0] * diagonal ![1, 1, 2] * (!![1, 0, 1; 0, 1, 1; 0, -1, (0 : ℝ)])⁻¹ ∧
    B1 1 *ᵥ ![0, 1, -1] = ![0, 1, -1] ∧ B1 1 *ᵥ ![1, 1, 0] = ![2, 2, 0] := by
  have hd : det !![1, 0, 1; 0, 1, 1; 0, -1, (0 : ℝ)] = 1 := by norm_num [Matrix.det_fin_three]
  refine ⟨hd, ?_, ?_, ?_⟩
  · rw [diag_iff _ _ _ (by rw [hd]; norm_num)]
    ext i j; fin_cases i <;> fin_cases j <;> norm_num [B1, Matrix.mul_apply, Fin.sum_univ_three, Matrix.diagonal]
  · ext i; fin_cases i <;> norm_num [B1, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
  · ext i; fin_cases i <;> norm_num [B1, Matrix.mulVec, dotProduct, Fin.sum_univ_three]

/-- Izpit 1, potenca pri a = 1.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#izpit-1-potenca
besedilo: »je $A^n = I + (2^n - 1)B = \begin{pmatrix} 1 & 2^n - 1 & 2^n - 1 \\ 0 & 2^n & 2^n - 1 \\ 0 & 0 & 1 \end{pmatrix}$.« -/
theorem izpit1_potenca (n : ℕ) : B1 1 ^ n = 1 + (2 ^ n - 1 : ℝ) • (B1 1 - 1) ∧
    1 + (2 ^ n - 1 : ℝ) • (B1 1 - 1) = !![1, 2 ^ n - 1, 2 ^ n - 1; 0, 2 ^ n, 2 ^ n - 1; 0, 0, 1] := by
  have h2 : ∀ n : ℕ, 1 + (2 ^ n - 1 : ℝ) • (B1 1 - 1) =
      !![1, 2 ^ n - 1, 2 ^ n - 1; 0, 2 ^ n, 2 ^ n - 1; 0, 0, 1] := by
    intro n
    ext i j; fin_cases i <;> fin_cases j <;> simp [B1]; norm_num
  refine ⟨?_, h2 n⟩
  rw [h2]
  induction n with
  | zero => rw [pow_zero, Matrix.one_fin_three]; norm_num
  | succ n ih =>
    rw [pow_succ, ih, B1, Matrix.mul_fin_three]
    ext i j; fin_cases i <;> fin_cases j <;> simp [pow_succ] <;> ring

/-- Izpit 1, preizkus pri n = 2.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#izpit-1-kvadrat
besedilo: »$A^2 = \begin{pmatrix} 1 & 3 & 3 \\ 0 & 4 & 3 \\ 0 & 0 & 1 \end{pmatrix}$, neposredno na primer element $(1, 2)$: $1 \cdot 1 + 1 \cdot 2 + 1 \cdot 0 = 3$« -/
theorem izpit1_kvadrat : B1 1 ^ 2 = !![1, 3, 3; 0, 4, 3; 0, 0, 1] ∧ (1 * 1 + 1 * 2 + 1 * 0 : ℝ) = 3 := by
  rw [(izpit1_potenca 2).1, (izpit1_potenca 2).2]; norm_num

/-- Izpit 1, odgovor.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#izpit-1-odgovor
besedilo: »Odgovor: matrika je diagonalizabilna natanko za $a = 1$; tedaj je $A = PDP^{-1}$ z zgornjima $P$ in $D$ ter $A^n = I + (2^n - 1)(A - I)$.« -/
theorem izpit1_odgovor (a : ℝ) : (Diag (B1 a) ↔ a = 1) ∧
    B1 1 = !![1, 0, 1; 0, 1, 1; 0, -1, 0] * diagonal ![1, 1, 2] * (!![1, 0, 1; 0, 1, 1; 0, -1, (0 : ℝ)])⁻¹ ∧
    ∀ n : ℕ, B1 1 ^ n = 1 + (2 ^ n - 1 : ℝ) • (B1 1 - 1) := by
  refine ⟨⟨fun h => ?_, ?_⟩, izpit1_pd.2.1, fun n => (izpit1_potenca n).1⟩
  · by_contra ha; exact (izpit1_ni a ha).2.2.2 h
  · rintro rfl; exact ⟨_, _, by rw [izpit1_pd.1]; norm_num, izpit1_pd.2.1⟩

/-! ## Izpitna naloga 2 -/

/-- Izpit 2, Aᵀ ima isti karakteristični polinom.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#izpit-2-transponirana
besedilo: »Ker je $\det M^T = \det M$ in $(A - \lambda I)^T = A^T - \lambda I$, je $p_{A^T}(\lambda) = \det\big((A - \lambda I)^T\big) = \det(A - \lambda I) = p_A(\lambda)$. Lastne vrednosti z algebraičnimi večkratnostmi so torej enake.« -/
theorem izpit2_transponirana {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (l : ℝ) : Aᵀ.det = A.det ∧
    (A - l • 1)ᵀ = Aᵀ - l • 1 ∧ (Aᵀ - l • 1).det = ((A - l • 1)ᵀ).det ∧ ((A - l • 1)ᵀ).det = (A - l • 1).det ∧
    (LV Aᵀ l ↔ LV A l) ∧ Aᵀ.charpoly.rootMultiplicity l = A.charpoly.rootMultiplicity l := by
  have h : (A - l • 1)ᵀ = Aᵀ - l • 1 := by simp
  have h2 : (Aᵀ - l • 1).det = ((A - l • 1)ᵀ).det := by rw [h]
  exact ⟨Matrix.det_transpose _, h, h2, Matrix.det_transpose _,
    by rw [izrek_det, izrek_det, h2, Matrix.det_transpose], by rw [Matrix.charpoly_transpose]⟩

/-- Izpit 2, lastni vektorji A in Aᵀ so lahko različni.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#izpit-2-vektorji
besedilo: »da $A^T - I$ enačbo $x + y = 0$, lastni vektor je $(1, -1)$; $(1, 0)$ to ni, saj je $A^T(1, 0)^T = (1, 1)^T$.« -/
theorem izpit2_vektorji (x y : ℝ) : (!![1, 1; 0, (2 : ℝ)])ᵀ = !![1, 0; 1, 2] ∧
    (!![1, 1; 0, 2] *ᵥ ![x, y] = (1 : ℝ) • ![x, y] ↔ y = 0) ∧ Lastni !![1, 1; 0, 2] 1 ![1, 0] ∧
    (!![1, 0; 1, 2] *ᵥ ![x, y] = (1 : ℝ) • ![x, y] ↔ x + y = 0) ∧ Lastni !![1, 0; 1, 2] 1 ![1, -1] ∧
    ¬ Lastni !![1, 0; 1, 2] 1 ![1, 0] ∧ !![1, 0; 1, (2 : ℝ)] *ᵥ ![1, 0] = ![1, 1] := by
  refine ⟨by ext i j; fin_cases i <;> fin_cases j <;> rfl, ?_,
    ⟨fun h => by simpa using congrFun h 0, by rw [mv2]; norm_num⟩, ?_,
    ⟨fun h => by simpa using congrFun h 0, by rw [mv2]; norm_num⟩, ?_, by rw [mvv2]; norm_num⟩
  · rw [mv2]; exact ⟨fun h => by linarith [h.1], fun h => ⟨by linarith, by linarith⟩⟩
  · rw [mv2]; exact ⟨fun h => by linarith [h.2], fun h => ⟨by linarith, by linarith⟩⟩
  · rintro ⟨-, h⟩; rw [mv2] at h; norm_num at h

/-- Izpit 2, obrnljiva matrika nima lastne vrednosti 0.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#izpit-2-neniclena
besedilo: »Ker je $p_A(0) = \det A \neq 0$, nobena lastna vrednost ni $0$, zato $\frac{1}{\lambda}$ obstaja.« -/
theorem izpit2_neniclena {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : IsUnit A) :
    (A - (0 : ℝ) • 1).det = A.det ∧ A.det ≠ 0 ∧ ∀ l, LV A l → l ≠ 0 := by
  obtain ⟨h1, h2, -⟩ := posebni_primeri A
  refine ⟨h2.symm, isUnit_iff_ne_zero.mp ((Matrix.isUnit_iff_isUnit_det A).mp h), ?_⟩
  rintro l hl rfl
  exact h1.mp h hl

example := izpit2_neniclena (1 : Matrix (Fin 1) (Fin 1) ℝ) isUnit_one
example := (izpit2_neniclena (1 : Matrix (Fin 1) (Fin 1) ℝ) isUnit_one).2.2 1
  ⟨fun _ => 1, fun h => by simpa using congrFun h 0, by simp⟩

/-- Izpit 2, lastni vektor inverza.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#izpit-2-inverz
besedilo: »Iz $A\vec{v} = \lambda\vec{v}$ z množenjem z $A^{-1}$ sledi $\vec{v} = \lambda A^{-1}\vec{v}$, torej $A^{-1}\vec{v} = \frac{1}{\lambda}\vec{v}$, $\vec{v} \neq \vec{0}$.« -/
theorem izpit2_inverz {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : IsUnit A) (l : ℝ) (v : Fin n → ℝ)
    (hv : Lastni A l v) : v = l • (A⁻¹ *ᵥ v) ∧ Lastni A⁻¹ (1 / l) v := by
  obtain ⟨h1, h2⟩ := ((posebni_primeri A).2.2 l v hv.2).2.2.2.2 h
  exact ⟨h1, hv.1, by rw [one_div]; exact (h2 hv.1).2⟩

example := izpit2_inverz (1 : Matrix (Fin 1) (Fin 1) ℝ) isUnit_one 1 (fun _ => 1)
  ⟨fun h => by simpa using congrFun h 0, by simp⟩

/-- Izpit 2, obratna smer.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#izpit-2-obratno
besedilo: »Obratno uporabimo isti sklep za $A^{-1}$, katere inverz je $A$, in lastno vrednost $\frac{1}{\lambda}$: dobimo $A\vec{v} = \lambda\vec{v}$.« -/
theorem izpit2_obratno {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : IsUnit A) (l : ℝ) (v : Fin n → ℝ) :
    (A⁻¹)⁻¹ = A ∧ (Lastni A⁻¹ (1 / l) v → A *ᵥ v = l • v) := by
  have hi : (A⁻¹)⁻¹ = A := Matrix.nonsing_inv_nonsing_inv A ((Matrix.isUnit_iff_isUnit_det A).mp h)
  refine ⟨hi, fun hv => ?_⟩
  have hu : IsUnit A⁻¹ := (Matrix.isUnit_nonsing_inv_iff).mpr h
  have := (izpit2_inverz A⁻¹ hu (1 / l) v hv).2.2
  rwa [hi, one_div_one_div] at this

example := (izpit2_obratno (1 : Matrix (Fin 1) (Fin 1) ℝ) isUnit_one 1 (fun _ => 1)).2
  ⟨fun h => by simpa using congrFun h 0, by simp⟩

/-! ## Uporaba -/

/-- Hücklova metoda za eten.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#huckel
besedilo: »Karakteristična enačba $(\alpha - E)^2 - \beta^2 = 0$ da $E = \alpha \pm \beta$: lastni vektor $(1, 1)$ je vezna orbitala z nižjo energijo $\alpha + \beta$, $(1, -1)$ pa protivezna.« -/
theorem huckel (a b E : ℝ) (hb : b < 0) : (!![a, b; b, a] - E • 1).det = (a - E) ^ 2 - b ^ 2 ∧
    ((a - E) ^ 2 - b ^ 2 = 0 ↔ E = a + b ∨ E = a - b) ∧ Lastni !![a, b; b, a] (a + b) ![1, 1] ∧
    Lastni !![a, b; b, a] (a - b) ![1, -1] ∧ a + b < a - b := by
  refine ⟨by rw [sub2, Matrix.det_fin_two_of]; ring, ?_,
    ⟨fun h => by simpa using congrFun h 0, by rw [mv2]; constructor <;> ring⟩,
    ⟨fun h => by simpa using congrFun h 0, by rw [mv2]; constructor <;> ring⟩, by linarith⟩
  rw [show (a - E) ^ 2 - b ^ 2 = (a + b - E) * (a - b - E) by ring, mul_eq_zero, sub_eq_zero, sub_eq_zero,
    eq_comm, @eq_comm _ (a - b)]

example := huckel 0 (-1) 1 (by norm_num)

/-- Relaksacijska kinetika.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#relaksacija
besedilo: »Sled je $-(k_1 + k_2)$, determinanta $0$, zato sta lastni vrednosti $0$ in $-(k_1 + k_2)$. Lastni vektor za $0$, $(k_2, k_1)$, je ravnotežna sestava« -/
theorem relaksacija (k1 k2 l : ℝ) (h1 : 0 < k1) : (!![-k1, k2; k1, -k2]).trace = -(k1 + k2) ∧
    det !![-k1, k2; k1, -k2] = 0 ∧ (LV !![-k1, k2; k1, -k2] l ↔ l = 0 ∨ l = -(k1 + k2)) ∧
    Lastni !![-k1, k2; k1, -k2] 0 ![k2, k1] := by
  refine ⟨by rw [Matrix.trace_fin_two_of]; ring, by rw [Matrix.det_fin_two_of]; ring, ?_,
    ⟨fun h => h1.ne' (by simpa using congrFun h 1), by rw [mv2]; constructor <;> ring⟩⟩
  rw [izrek_det, sub2, Matrix.det_fin_two_of,
    show (-k1 - l) * (-k2 - l) - k2 * k1 = l * (l + (k1 + k2)) by ring, mul_eq_zero, add_eq_zero_iff_eq_neg]

example := relaksacija 1 2 0 (by norm_num)

/-! ## Korak za korakom: A⁵ -/

/-- Korak 1: diagonalizacija iz Primera 1.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#korak-1
besedilo: »$P = \begin{pmatrix} 1 & 1 \\ 1 & -2 \end{pmatrix}$, $D = \begin{pmatrix} 5 & 0 \\ 0 & 2 \end{pmatrix}$.« -/
theorem korak_1 : !![4, 1; 2, (3 : ℝ)] = !![1, 1; 1, -2] * diagonal ![5, 2] * (!![1, 1; 1, (-2 : ℝ)])⁻¹ ∧
    diagonal ![5, 2] = !![5, 0; 0, (2 : ℝ)] := by
  constructor
  · rw [diag_iff _ _ _ (by norm_num [Matrix.det_fin_two_of])]
    ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_two]
  · ext i j; fin_cases i <;> fin_cases j <;> simp

/-- Korak 2: inverz P.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#korak-2
besedilo: »$\det P = -2 - 1 = -3$, $P^{-1} = \dfrac{1}{-3}\begin{pmatrix} -2 & -1 \\ -1 & 1 \end{pmatrix} = \dfrac{1}{3}\begin{pmatrix} 2 & 1 \\ 1 & -1 \end{pmatrix}$.« -/
theorem korak_2 : det !![1, 1; 1, (-2 : ℝ)] = -2 - 1 ∧ (-2 - 1 : ℝ) = -3 ∧
    (!![1, 1; 1, (-2 : ℝ)])⁻¹ = (1 / (-3) : ℝ) • !![-2, -1; -1, 1] ∧
    (1 / (-3) : ℝ) • !![-2, -1; -1, (1 : ℝ)] = (1 / 3 : ℝ) • !![2, 1; 1, -1] := by
  refine ⟨by norm_num [Matrix.det_fin_two_of], by norm_num, Matrix.inv_eq_right_inv ?_, by norm_num⟩
  rw [Matrix.mul_smul, Matrix.mul_fin_two, Matrix.one_fin_two]; norm_num

/-- Korak 3: potenca diagonalne matrike.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#korak-3
besedilo: »$D^5 = \begin{pmatrix} 5^5 & 0 \\ 0 & 2^5 \end{pmatrix} = \begin{pmatrix} 3125 & 0 \\ 0 & 32 \end{pmatrix}$.« -/
theorem korak_3 : (!![5, 0; 0, (2 : ℝ)]) ^ 5 = !![5 ^ 5, 0; 0, 2 ^ 5] ∧
    !![5 ^ 5, 0; 0, (2 ^ 5 : ℝ)] = !![3125, 0; 0, 32] := by
  refine ⟨?_, by norm_num⟩
  rw [← korak_1.2, Matrix.diagonal_pow]
  ext i j; fin_cases i <;> fin_cases j <;> simp

/-- Korak 5: A⁵.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#korak-5
besedilo: »$A^5 = \dfrac{1}{3}\begin{pmatrix} 3125 & 32 \\ 3125 & -64 \end{pmatrix}\begin{pmatrix} 2 & 1 \\ 1 & -1 \end{pmatrix} = \dfrac{1}{3}\begin{pmatrix} 6282 & 3093 \\ 6186 & 3189 \end{pmatrix} = \begin{pmatrix} 2094 & 1031 \\ 2062 & 1063 \end{pmatrix}$.« -/
theorem korak_5 : (!![4, 1; 2, (3 : ℝ)]) ^ 5 = (1 / 3 : ℝ) • (!![3125, 32; 3125, -64] * !![2, 1; 1, -1]) ∧
    (1 / 3 : ℝ) • (!![3125, 32; 3125, (-64 : ℝ)] * !![2, 1; 1, -1]) = (1 / 3 : ℝ) • !![6282, 3093; 6186, 3189] ∧
    (1 / 3 : ℝ) • !![6282, 3093; 6186, (3189 : ℝ)] = !![2094, 1031; 2062, 1063] := by
  refine ⟨?_, by rw [Matrix.mul_fin_two]; norm_num, by norm_num⟩
  simp only [pow_succ, pow_zero, one_mul, Matrix.mul_fin_two]; norm_num

/-- Korak 6: preizkus.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#korak-6
besedilo: »sled $A^5$ je $2094 + 1063 = 3157 = 5^5 + 2^5$ ✓, determinanta je $2094 \cdot 1063 - 1031 \cdot 2062 = 10^5 = (\det A)^5$« -/
theorem korak_6 : ((!![4, 1; 2, (3 : ℝ)]) ^ 5).trace = 2094 + 1063 ∧ (2094 + 1063 : ℝ) = 3157 ∧
    (3157 : ℝ) = 5 ^ 5 + 2 ^ 5 ∧ ((!![4, 1; 2, (3 : ℝ)]) ^ 5).det = 2094 * 1063 - 1031 * 2062 ∧
    (2094 * 1063 - 1031 * 2062 : ℝ) = 10 ^ 5 ∧ (10 ^ 5 : ℝ) = (det !![4, 1; 2, (3 : ℝ)]) ^ 5 := by
  rw [korak_5.1, korak_5.2.1, korak_5.2.2, Matrix.trace_fin_two_of, Matrix.det_fin_two_of, Matrix.det_fin_two_of]
  norm_num

/-! ## Bolj natančno in kviz -/

/-- Podobne matrike.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#podobne
besedilo: »Matriki $A$ in $B = S^{-1}AS$ imata isti karakteristični polinom: $\det(S^{-1}AS - \lambda I) = \det(S^{-1}(A - \lambda I)S) = \det(A - \lambda I)$. Zato sta sled in determinanta neodvisni od izbire baze.« -/
theorem podobne {n : ℕ} (A S : Matrix (Fin n) (Fin n) ℝ) (h : S.det ≠ 0) (l : ℝ) :
    (S⁻¹ * A * S - l • 1).det = (S⁻¹ * (A - l • 1) * S).det ∧
      (S⁻¹ * (A - l • 1) * S).det = (A - l • 1).det ∧ (S⁻¹ * A * S).trace = A.trace ∧
      (S⁻¹ * A * S).det = A.det := by
  have hu : IsUnit S.det := isUnit_iff_ne_zero.mpr h
  have hd : ∀ X : Matrix (Fin n) (Fin n) ℝ, (S⁻¹ * X * S).det = X.det := by
    intro X
    rw [Matrix.det_mul_right_comm, Matrix.nonsing_inv_mul S hu, Matrix.one_mul]
  refine ⟨?_, hd _, ?_, hd _⟩
  · rw [Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_smul, Matrix.mul_one, Matrix.smul_mul,
      Matrix.nonsing_inv_mul S hu]
  · rw [Matrix.trace_mul_comm, ← Matrix.mul_assoc, Matrix.mul_nonsing_inv S hu, Matrix.one_mul]

example := podobne (1 : Matrix (Fin 2) (Fin 2) ℝ) 1 (by simp) 3

/-- Lastne vrednosti realne simetrične matrike so realne.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#realne-vrednosti
besedilo: »Tedaj je $\bar{\vec{v}}^TA\vec{v} = \lambda\,\bar{\vec{v}}^T\vec{v}$, levo stran pa lahko zapišemo tudi kot $\overline{(A\vec{v})}^T\vec{v} = \bar{\lambda}\,\bar{\vec{v}}^T\vec{v}$. Ker je $\bar{\vec{v}}^T\vec{v} = \sum|v_i|^2 > 0$, je $\lambda = \bar{\lambda}$, torej realna.« -/
theorem realne_vrednosti {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : Aᵀ = A) (l : ℂ) (v : Fin n → ℂ) (hv : v ≠ 0)
    (e : A.map ((↑) : ℝ → ℂ) *ᵥ v = l • v) :
    star v ⬝ᵥ (A.map ((↑) : ℝ → ℂ) *ᵥ v) = l * (star v ⬝ᵥ v) ∧
      star v ⬝ᵥ (A.map ((↑) : ℝ → ℂ) *ᵥ v) = star (A.map ((↑) : ℝ → ℂ) *ᵥ v) ⬝ᵥ v ∧
      star (A.map ((↑) : ℝ → ℂ) *ᵥ v) ⬝ᵥ v = star l * (star v ⬝ᵥ v) ∧
      star v ⬝ᵥ v = ((∑ i, ‖v i‖ ^ 2 : ℝ) : ℂ) ∧ 0 < ∑ i, ‖v i‖ ^ 2 ∧ l = star l ∧ l.im = 0 := by
  have hA : (A.map ((↑) : ℝ → ℂ))ᴴ = A.map ((↑) : ℝ → ℂ) := by
    ext i j
    have := congrFun (congrFun h i) j
    simp only [Matrix.transpose_apply] at this
    simp [Matrix.conjTranspose_apply, this]
  have h1 : star v ⬝ᵥ (A.map ((↑) : ℝ → ℂ) *ᵥ v) = l * (star v ⬝ᵥ v) := by
    rw [e, dotProduct_smul, smul_eq_mul]
  have h2 : star v ⬝ᵥ (A.map ((↑) : ℝ → ℂ) *ᵥ v) = star (A.map ((↑) : ℝ → ℂ) *ᵥ v) ⬝ᵥ v := by
    rw [Matrix.star_mulVec, hA, Matrix.dotProduct_mulVec]
  have h3 : star (A.map ((↑) : ℝ → ℂ) *ᵥ v) ⬝ᵥ v = star l * (star v ⬝ᵥ v) := by
    rw [e, star_smul, smul_dotProduct, smul_eq_mul]
  have h4 : star v ⬝ᵥ v = ((∑ i, ‖v i‖ ^ 2 : ℝ) : ℂ) := by
    simp only [dotProduct, Pi.star_apply, RCLike.star_def, Complex.conj_mul']
    push_cast; rfl
  have h5 : 0 < ∑ i, ‖v i‖ ^ 2 := by
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hv
    exact Finset.sum_pos' (fun _ _ => by positivity) ⟨i, Finset.mem_univ i, by
      have : 0 < ‖v i‖ := norm_pos_iff.mpr hi
      positivity⟩
  have h6 : l = star l := by
    have hS : star v ⬝ᵥ v ≠ 0 := by rw [h4]; exact_mod_cast h5.ne'
    exact mul_right_cancel₀ hS (h1.symm.trans (h2.trans h3))
  exact ⟨h1, h2, h3, h4, h5, h6, Complex.conj_eq_iff_im.mp h6.symm⟩

example := realne_vrednosti (0 : Matrix (Fin 1) (Fin 1) ℝ) (by simp) 0 (fun _ => 1)
  (fun h => by simpa using congrFun h 0) (by ext i; simp [Matrix.mulVec, dotProduct])

/-- Kviz: sled 6, determinanta 8.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#kviz-sled
besedilo: »$\lambda^2 - 6\lambda + 8 = (\lambda - 2)(\lambda - 4)$. Preizkus: $2 + 4 = 6$, $2 \cdot 4 = 8$.« -/
theorem kviz_sled (l : ℝ) : l ^ 2 - 6 * l + 8 = (l - 2) * (l - 4) ∧ (l ^ 2 - 6 * l + 8 = 0 ↔ l = 2 ∨ l = 4) ∧
    (2 + 4 : ℝ) = 6 ∧ (2 * 4 : ℝ) = 8 := by
  have h : l ^ 2 - 6 * l + 8 = (l - 2) * (l - 4) := by ring
  exact ⟨h, by rw [h, mul_eq_zero, sub_eq_zero, sub_eq_zero], by norm_num, by norm_num⟩

/-- Kviz: A²v pri Av = 3v.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#kviz-kvadrat
besedilo: »$A^2\vec{v} = A(3\vec{v}) = 3A\vec{v} = 9\vec{v}$.« -/
theorem kviz_kvadrat {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (v : Fin n → ℝ) (h : A *ᵥ v = (3 : ℝ) • v) :
    A ^ 2 *ᵥ v = A *ᵥ ((3 : ℝ) • v) ∧ A *ᵥ ((3 : ℝ) • v) = (3 : ℝ) • (A *ᵥ v) ∧
      (3 : ℝ) • (A *ᵥ v) = (9 : ℝ) • v := by
  refine ⟨by rw [sq, ← Matrix.mulVec_mulVec, h], Matrix.mulVec_smul _ _ _, ?_⟩
  rw [h, smul_smul]; norm_num

example := kviz_kvadrat ((3 : ℝ) • (1 : Matrix (Fin 2) (Fin 2) ℝ)) (![1, 0]) (by simp [Matrix.smul_mulVec])

/-- Orodje pri Primeru 2: potenca prek diagonalizacije in v bazi lastnih vektorjev.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#formula-potenca
besedilo: »$\vec{x}_k = M^k\vec{x}_0 = PD^kP^{-1}\vec{x}_0 = c_1\lambda_1^k\vec{v}_1 + c_2\lambda_2^k\vec{v}_2$« -/
theorem formula_potenca (A P : Matrix (Fin 2) (Fin 2) ℝ) (d : Fin 2 → ℝ) (h : P.det ≠ 0)
    (hA : A = P * diagonal d * P⁻¹) (x : ℕ → Fin 2 → ℝ) (hx : ∀ k, x (k + 1) = A *ᵥ x k) (c : Fin 2 → ℝ)
    (hc : x 0 = c 0 • P.col 0 + c 1 • P.col 1) (k : ℕ) :
    x k = A ^ k *ᵥ x 0 ∧ A ^ k *ᵥ x 0 = (P * diagonal d ^ k * P⁻¹) *ᵥ x 0 ∧
      A ^ k *ᵥ x 0 = (c 0 * d 0 ^ k) • P.col 0 + (c 1 * d 1 ^ k) • P.col 1 := by
  have hl := (povzetek_diagonalizacija A).1 P d h hA
  refine ⟨?_, by rw [(potence A P d h hA k).1], ?_⟩
  · induction k with
    | zero => simp
    | succ k ih => rw [hx, ih, Matrix.mulVec_mulVec, pow_succ']
  · rw [hc, Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul,
      ((posebni_primeri A).2.2 _ _ (hl 0).2).1, ((posebni_primeri A).2.2 _ _ (hl 1).2).1, smul_smul, smul_smul]

example := formula_potenca (1 : Matrix (Fin 2) (Fin 2) ℝ) 1 1 (by simp) (by simp) (fun _ => 0) (by simp) 0
  (by simp) 3

/-- Primer 2, matriki P in D.
trditev: UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji#primer-2-pd
besedilo: »3. $P = \begin{pmatrix} 2 & 1 \\ 1 & -1 \end{pmatrix}$, $D = \begin{pmatrix} 1 & 0 \\ 0 & 0{,}7 \end{pmatrix}$.« -/
theorem primer2_pd : det !![2, 1; 1, (-1 : ℝ)] ≠ 0 ∧
    M * !![2, 1; 1, -1] = !![2, 1; 1, -1] * !![1, 0; 0, 0.7] := by
  refine ⟨by norm_num [Matrix.det_fin_two_of], ?_⟩
  rw [M, Matrix.mul_fin_two, Matrix.mul_fin_two]; norm_num

end Evklid.Lekcije.UNI_ULFKKT_MAT.LastneVrednostiInLastniVektorji
