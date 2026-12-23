/-
vir: content/lessons/UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika.md
sha256: 3f513695350ae63c31dcd575727b579f03386a2a8126f042e66866a01e679016
Model: matrike so nad ℝ. Elementarne transformacije vrstic T1, T2, T3 so relacija `Elem A B` (B dobimo iz A z eno
transformacijo), ekvivalentnost A ~ B je `Ekv` (končno zaporedje takih transformacij), elementarna matrika je E z
`Elem 1 E`. Shema [A | B] je `Matrix.fromCols A B`, v številskih korakih je vrstica sheme vektor s šestimi komponentami.
Rang je Mathlibov `Matrix.rank` (razsežnost prostora stolpcev); da je to največje število neodvisnih vrstic, dokaže
izrek `definicija_ranga`. Stopničasta oblika je Mathlibova `IsRowEchelon`. Enote (Ω, S, A, V) so izpuščene; »plavajoče«
omrežje pomeni, da napetosti niso enolično določene.
Ni v Leanu: Gaussova eliminacija kot postopek (vsaka matrika ima stopničasto obliko), cena računanja v množenjih,
Kirchhoffova zakona in fizikalna razlaga vezja (zapisan je le račun upora), rang n − 1 povezanega omrežja brez mase,
vodljivost sistemov, numerika, risbe, vrstice, ki naštevajo, kaj znati za izpit.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_UPFAMNIT_ALG1.RangInInverznaMatrika

open Matrix

/-! ## Elementarne transformacije -/

/-- Ena elementarna transformacija vrstic: T1 zamenjava, T2 množenje z neničelnim številom, T3 prištevanje. -/
inductive Elem {m : ℕ} {N : Type} : Matrix (Fin m) N ℝ → Matrix (Fin m) N ℝ → Prop
  | zamenjava (A : Matrix (Fin m) N ℝ) (i j : Fin m) : Elem A (A.submatrix (Equiv.swap i j) id)
  | mnozenje (A : Matrix (Fin m) N ℝ) (i : Fin m) (c : ℝ) (hc : c ≠ 0) : Elem A (A.updateRow i (c • A i))
  | pristevanje (A : Matrix (Fin m) N ℝ) (i j : Fin m) (c : ℝ) (h : i ≠ j) : Elem A (A.updateRow i (A i + c • A j))

/-- Ekvivalentni matriki: povezuje ju zaporedje elementarnih transformacij. -/
def Ekv {m : ℕ} {N : Type} : Matrix (Fin m) N ℝ → Matrix (Fin m) N ℝ → Prop := Relation.ReflTransGen Elem

/-- Pomožno: vrstica enotske matrike krat A je vrstica A.
pomozno -/
theorem enotska_vrstica {m : ℕ} {N : Type} (A : Matrix (Fin m) N ℝ) (i : Fin m) :
    (1 : Matrix (Fin m) (Fin m) ℝ) i ᵥ* A = A i := by
  ext k; simp [Matrix.vecMul, dotProduct, Matrix.one_apply]

/-- Pomožno: vsaka transformacija je množenje z leve z elementarno matriko.
pomozno -/
theorem elem_mul {m : ℕ} {N : Type} (A : Matrix (Fin m) N ℝ) :
    (∀ i j, (1 : Matrix (Fin m) (Fin m) ℝ).submatrix (Equiv.swap i j) id * A = A.submatrix (Equiv.swap i j) id) ∧
    (∀ i (c : ℝ), (1 : Matrix (Fin m) (Fin m) ℝ).updateRow i (c • (1 : Matrix (Fin m) (Fin m) ℝ) i) * A =
      A.updateRow i (c • A i)) ∧
    (∀ i j (c : ℝ), (1 : Matrix (Fin m) (Fin m) ℝ).updateRow i
      ((1 : Matrix (Fin m) (Fin m) ℝ) i + c • (1 : Matrix (Fin m) (Fin m) ℝ) j) * A = A.updateRow i (A i + c • A j)) := by
  refine ⟨fun i j => ?_, fun i c => ?_, fun i j c => ?_⟩
  · ext r s; simp [Matrix.mul_apply, Matrix.one_apply]
  · rw [Matrix.updateRow_mul, Matrix.one_mul, Matrix.smul_vecMul, enotska_vrstica]
  · rw [Matrix.updateRow_mul, Matrix.one_mul, Matrix.add_vecMul, Matrix.smul_vecMul, enotska_vrstica, enotska_vrstica]

/-- Pomožno: transformacija = množenje z elementarno matriko.
pomozno -/
theorem elem_iff {m : ℕ} {N : Type} (A B : Matrix (Fin m) N ℝ) :
    Elem A B ↔ ∃ E : Matrix (Fin m) (Fin m) ℝ, Elem 1 E ∧ B = E * A := by
  obtain ⟨h1, h2, h3⟩ := elem_mul A
  constructor
  · intro h
    cases h with
    | zamenjava i j => exact ⟨_, .zamenjava 1 i j, (h1 i j).symm⟩
    | mnozenje i c hc => exact ⟨_, .mnozenje 1 i c hc, (h2 i c).symm⟩
    | pristevanje i j c h => exact ⟨_, .pristevanje 1 i j c h, (h3 i j c).symm⟩
  · rintro ⟨E, hE, rfl⟩
    cases hE with
    | zamenjava i j => rw [h1]; exact .zamenjava A i j
    | mnozenje i c hc => rw [h2]; exact .mnozenje A i c hc
    | pristevanje i j c h => rw [h3]; exact .pristevanje A i j c h

/-- Pomožno: obratne transformacije.
pomozno -/
theorem obratne {m : ℕ} {N : Type} (A : Matrix (Fin m) N ℝ) :
    (∀ i j, (A.submatrix (Equiv.swap i j) id).submatrix (Equiv.swap i j) id = A) ∧
    (∀ i (c : ℝ), c ≠ 0 → (A.updateRow i (c • A i)).updateRow i (c⁻¹ • (A.updateRow i (c • A i)) i) = A) ∧
    (∀ i j (c : ℝ), i ≠ j → (A.updateRow i (A i + c • A j)).updateRow i
      ((A.updateRow i (A i + c • A j)) i + (-c) • (A.updateRow i (A i + c • A j)) j) = A) := by
  refine ⟨fun i j => by ext r s; simp, fun i c hc => ?_, fun i j c h => ?_⟩
  · ext r s; by_cases hr : r = i
    · subst hr; simp [hc]
    · simp [Matrix.updateRow_ne hr]
  · ext r s; by_cases hr : r = i
    · subst hr; simp [Matrix.updateRow_ne h.symm]
    · simp [Matrix.updateRow_ne hr]

/-- Pomožno: vsaka transformacija je obrnljiva.
pomozno -/
theorem elem_simetricna {m : ℕ} {N : Type} {A B : Matrix (Fin m) N ℝ} (h : Elem A B) : Elem B A := by
  obtain ⟨h1, h2, h3⟩ := obratne A
  cases h with
  | zamenjava i j =>
    have := Elem.zamenjava (A.submatrix (Equiv.swap i j) id) i j
    rwa [h1] at this
  | mnozenje i c hc =>
    have := Elem.mnozenje (A.updateRow i (c • A i)) i c⁻¹ (inv_ne_zero hc)
    rwa [h2 i c hc] at this
  | pristevanje i j c h =>
    have := Elem.pristevanje (A.updateRow i (A i + c • A j)) i j (-c) h
    rwa [h3 i j c h] at this

/-- Pomožno: ekvivalentnost je simetrična.
pomozno -/
theorem ekv_simetricna {m : ℕ} {N : Type} {A B : Matrix (Fin m) N ℝ} (h : Ekv A B) : Ekv B A := by
  induction h with
  | refl => exact .refl
  | tail _ h2 ih => exact .head (elem_simetricna h2) ih

/-- Pomožno: ekvivalentnost je množenje s produktom elementarnih matrik.
pomozno -/
theorem ekv_iff {m : ℕ} {N : Type} (A B : Matrix (Fin m) N ℝ) :
    Ekv A B ↔ ∃ L : List (Matrix (Fin m) (Fin m) ℝ), (∀ E ∈ L, Elem 1 E) ∧ B = L.prod * A := by
  constructor
  · intro h
    induction h with
    | refl => exact ⟨[], by simp, by simp⟩
    | tail _ h2 ih =>
      obtain ⟨L, hL, rfl⟩ := ih
      obtain ⟨E, hE, rfl⟩ := (elem_iff _ _).mp h2
      exact ⟨E :: L, by simpa using ⟨hE, hL⟩, by rw [List.prod_cons, Matrix.mul_assoc]⟩
  · rintro ⟨L, hL, rfl⟩
    induction L with
    | nil => rw [List.prod_nil, Matrix.one_mul]; exact .refl
    | cons E L ih =>
      rw [List.prod_cons, Matrix.mul_assoc]
      exact .tail (ih fun F hF => hL F (List.mem_cons_of_mem _ hF)) ((elem_iff _ _).mpr ⟨E, hL E List.mem_cons_self, rfl⟩)

/-- Pomožno: elementarna matrika je obrnljiva, inverz je elementarna matrika obratne transformacije.
pomozno -/
theorem elem_enota {m : ℕ} {E : Matrix (Fin m) (Fin m) ℝ} (h : Elem 1 E) :
    ∃ F, Elem 1 F ∧ F * E = 1 ∧ E * F = 1 := by
  obtain ⟨F, hF, h1⟩ := (elem_iff _ _).mp (elem_simetricna h)
  exact ⟨F, hF, h1.symm, mul_eq_one_comm.mp h1.symm⟩

/-- Pomožno: produkt elementarnih matrik je obrnljiv.
pomozno -/
theorem produkt_enota {m : ℕ} (L : List (Matrix (Fin m) (Fin m) ℝ)) (hL : ∀ E ∈ L, Elem 1 E) : IsUnit L.prod := by
  induction L with
  | nil => simp
  | cons E L ih =>
    rw [List.prod_cons]
    obtain ⟨F, -, h1, h2⟩ := elem_enota (hL E List.mem_cons_self)
    exact (IsUnit.of_mul_eq_one F h2).mul (ih fun G hG => hL G (List.mem_cons_of_mem _ hG))

/-! ## Rang -/

/-- Pomožno: vrstični prostor produkta.
pomozno -/
theorem vrsticni_prostor_produkta {m k n : ℕ} (E : Matrix (Fin k) (Fin m) ℝ) (A : Matrix (Fin m) (Fin n) ℝ) :
    Submodule.span ℝ (Set.range (E * A).row) ≤ Submodule.span ℝ (Set.range A.row) := by
  rw [Submodule.span_le]
  rintro _ ⟨i, rfl⟩
  have : (E * A).row i = ∑ j, E i j • A.row j := by
    ext s; simp [Matrix.row, Matrix.mul_apply, Finset.sum_apply]
  rw [this]
  exact Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨j, rfl⟩)

/-- Pomožno: transformacije ohranijo vrstični prostor.
pomozno -/
theorem vrsticni_prostor {m n : ℕ} {A B : Matrix (Fin m) (Fin n) ℝ} (h : Elem A B) :
    Submodule.span ℝ (Set.range B.row) = Submodule.span ℝ (Set.range A.row) := by
  obtain ⟨E, -, h1⟩ := (elem_iff _ _).mp h
  obtain ⟨F, -, h2⟩ := (elem_iff _ _).mp (elem_simetricna h)
  apply le_antisymm
  · rw [h1]; exact vrsticni_prostor_produkta E A
  · conv_lhs => rw [h2]
    exact vrsticni_prostor_produkta F B

/-- Pomožno: transformacije ohranijo rang.
pomozno -/
theorem rang_ekv {m n : ℕ} {A B : Matrix (Fin m) (Fin n) ℝ} (h : Ekv A B) : B.rank = A.rank := by
  induction h with
  | refl => rfl
  | tail _ h2 ih => rw [← ih, Matrix.rank_eq_finrank_span_row, Matrix.rank_eq_finrank_span_row, vrsticni_prostor h2]

/-- Definicija ranga: največje število linearno neodvisnih vrstic (vrstice izbere f).
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#definicija-ranga
besedilo: »Rang matrike $A$, $\operatorname{rang} A$, je največje število linearno neodvisnih vrstic matrike $A$.« -/
theorem definicija_ranga {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) :
    IsGreatest {k : ℕ | ∃ f : Fin k → Fin m, LinearIndependent ℝ fun j => A.row (f j)} A.rank := by
  constructor
  · obtain ⟨b, hb, hs, hi⟩ := exists_linearIndependent ℝ (Set.range A.row)
    have hfin : b.Finite := (Set.finite_range A.row).subset hb
    have : Fintype b := hfin.fintype
    have hc : Fintype.card b = A.rank := by
      rw [Matrix.rank_eq_finrank_span_row, ← hs]
      have := finrank_span_eq_card hi
      rwa [Subtype.range_coe, eq_comm] at this
    let e : Fin A.rank ≃ b := (Fintype.equivFinOfCardEq hc).symm
    choose g hg using fun x : b => hb x.2
    refine ⟨fun j => g (e j), ?_⟩
    have h2 : (fun j => A.row (g (e j))) = (fun x : b => (x : Fin n → ℝ)) ∘ e := by funext j; exact hg (e j)
    rw [h2]; exact hi.comp e e.injective
  · rintro k ⟨f, hf⟩
    have h1 := finrank_span_eq_card hf
    rw [Fintype.card_fin] at h1
    rw [← h1, Matrix.rank_eq_finrank_span_row]
    exact Submodule.finrank_mono (Submodule.span_mono (by rintro _ ⟨j, rfl⟩; exact ⟨f j, rfl⟩))

/-- Pomožno: rang stopničaste matrike je število neničelnih vrstic.
pomozno -/
theorem rang_stopnicaste {m n : ℕ} (B : Matrix (Fin m) (Fin n) ℝ) (h : B.IsRowEchelon) :
    B.rank = Nat.card {i // B i ≠ 0} := by
  classical
  have hl : ∀ i, ∃ c : WithTop (Fin n), (∀ j : Fin n, (j : WithTop (Fin n)) < c → B i j = 0) ∧ ∀ d : Fin n, c = d → B i d ≠ 0 := by
    intro i
    by_cases h0 : B i = 0
    · exact ⟨⊤, fun j _ => by rw [h0]; rfl, fun d hd => absurd hd (WithTop.top_ne_coe)⟩
    · obtain ⟨c, hc1, hc2⟩ := Matrix.row_ne_zero_iff_exists_isLeadingEntry.mp h0
      exact ⟨c, fun j hj => hc1 j (WithTop.coe_lt_coe.mp hj), fun d hd => by rw [← WithTop.coe_injective hd]; exact hc2⟩
  choose l hl using hl
  have hp : B.IsPivotedBy l := ⟨h, hl⟩
  rw [hp.rank_eq, Nat.card_eq_fintype_card, Fintype.card_subtype]
  congr 1
  ext i; simp only [Finset.mem_filter, ne_eq, hp.eq_top_iff]

/-- Pomožno: rang iz razcepa A = BC z levim in desnim inverzom.
pomozno -/
theorem rang_razcep {m n k : ℕ} (B : Matrix (Fin m) (Fin k) ℝ) (C : Matrix (Fin k) (Fin n) ℝ)
    (L : Matrix (Fin k) (Fin m) ℝ) (R : Matrix (Fin n) (Fin k) ℝ) (hL : L * B = 1) (hR : C * R = 1) :
    (B * C).rank = k := by
  apply le_antisymm
  · exact (Matrix.rank_mul_le_left B C).trans B.rank_le_width
  · have h : L * (B * C) * R = 1 := by
      rw [← Matrix.mul_assoc L, hL, Matrix.one_mul, hR]
    have h1 : (L * (B * C) * R).rank = k := by rw [h, Matrix.rank_one, Fintype.card_fin]
    calc k = (L * (B * C) * R).rank := h1.symm
      _ ≤ (L * (B * C)).rank := Matrix.rank_mul_le_left _ _
      _ ≤ (B * C).rank := Matrix.rank_mul_le_right _ _

/-- Pomožno: poln rang, determinanta, obrnljivost.
pomozno -/
theorem poln_rang {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) :
    (A.rank = n ↔ A.det ≠ 0) ∧ (IsUnit A ↔ A.det ≠ 0) := by
  have h2 : IsUnit A ↔ A.det ≠ 0 := by rw [Matrix.isUnit_iff_isUnit_det, isUnit_iff_ne_zero]
  refine ⟨?_, h2⟩
  rw [← h2, ← Matrix.linearIndependent_col_iff_isUnit, Matrix.rank_eq_finrank_span_cols,
    linearIndependent_iff_card_eq_finrank_span, Fintype.card_fin, Set.finrank, eq_comm]

/-! ## Obrnljiva matrika je produkt elementarnih -/

/-- Pomožno: diagonalna matrika z neničelno diagonalo je ekvivalentna enotski.
pomozno -/
theorem diagonalna {n : ℕ} (D : Fin n → ℝ) (hD : ∀ i, D i ≠ 0) : Ekv 1 (Matrix.diagonal D) := by
  have key : ∀ s : Finset (Fin n), Ekv 1 (Matrix.diagonal fun i => if i ∈ s then D i else 1) := by
    intro s
    induction s using Finset.induction_on with
    | empty => simp only [Finset.notMem_empty, ite_false]; rw [Matrix.diagonal_one]; exact .refl
    | insert a s ha ih =>
      refine .tail ih ?_
      have h := Elem.mnozenje (Matrix.diagonal fun i => if i ∈ s then D i else 1) a (D a) (hD a)
      convert h using 1
      ext r c
      by_cases hr : r = a
      · subst hr
        by_cases hc : r = c
        · subst hc; simp [ha]
        · simp [Matrix.diagonal_apply_ne _ hc]
      · rw [Matrix.updateRow_ne hr]
        by_cases hc : r = c
        · subst hc; simp [hr]
        · simp [Matrix.diagonal_apply_ne _ hc]
  simpa using key Finset.univ

/-- Pomožno: obrnljiva matrika je produkt elementarnih matrik.
pomozno -/
theorem obrnljiva_ekv {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : A.det ≠ 0) : Ekv 1 A := by
  obtain ⟨L, L', D, hA⟩ := Matrix.Pivot.exists_list_transvec_mul_diagonal_mul_list_transvec A
  have hd : ∀ i, D i ≠ 0 := by
    have h1 : (Matrix.diagonal D).det ≠ 0 := by
      intro h0
      apply h
      rw [hA, Matrix.det_mul, Matrix.det_mul, h0, mul_zero, zero_mul]
    rw [Matrix.det_diagonal, Finset.prod_ne_zero_iff] at h1
    exact fun i => h1 i (Finset.mem_univ i)
  have ht : ∀ T : Matrix.TransvectionStruct (Fin n) ℝ, Elem 1 T.toMatrix := by
    intro T
    have := Elem.pristevanje (1 : Matrix (Fin n) (Fin n) ℝ) T.i T.j T.c T.hij
    rwa [Matrix.updateRow_eq_transvection] at this
  obtain ⟨M, hM, hM2⟩ := (ekv_iff _ _).mp (diagonalna D hd)
  rw [Matrix.mul_one] at hM2
  refine (ekv_iff _ _).mpr ⟨L.map Matrix.TransvectionStruct.toMatrix ++ M ++ L'.map Matrix.TransvectionStruct.toMatrix, ?_, ?_⟩
  · intro E hE
    simp only [List.mem_append, List.mem_map] at hE
    rcases hE with (⟨T, -, rfl⟩ | hE) | ⟨T, -, rfl⟩
    · exact ht T
    · exact hM E hE
    · exact ht T
  · rw [List.prod_append, List.prod_append, ← hM2, Matrix.mul_one]; exact hA

/-- Pomožno: množenje sheme.
pomozno -/
theorem mul_shema {m k n p : ℕ} (E : Matrix (Fin k) (Fin m) ℝ) (A : Matrix (Fin m) (Fin n) ℝ) (B : Matrix (Fin m) (Fin p) ℝ) :
    E * Matrix.fromCols A B = Matrix.fromCols (E * A) (E * B) := by
  ext i (j | j) <;> simp [Matrix.mul_apply]

/-! ## Razlaga -/

/-- Uvod: tretja vrstica je vsota prvih dveh, rang je 2; matrika sošolca. -/
def S : Matrix (Fin 3) (Fin 4) ℝ := !![1, 2, -1, 3; 2, 4, 1, 0; 3, 6, 0, 3]

/-- Pomožno: rang matrike S.
pomozno -/
theorem rang_S : S.rank = 2 := by
  have h : S = (!![1, 0; 2, 1; 3, 1] : Matrix (Fin 3) (Fin 2) ℝ) * !![1, 2, -1, 3; 0, 0, 3, (-6 : ℝ)] := by
    ext i j; fin_cases i <;> fin_cases j <;> norm_num [S, Matrix.mul_apply, Fin.sum_univ_two]
  rw [h]
  refine rang_razcep _ _ !![1, 0, 0; -2, 1, 0] !![1, 1 / 3; 0, 0; 0, 1 / 3; 0, 0] ?_ ?_ <;>
    ext i j <;> fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_succ]

/-- Uvod: rang je 2.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#uvod-rang
besedilo: »tretja vrstica je vsota prvih dveh. Ena od treh vrstic ne prinese nič novega in rang je $2$.« -/
theorem uvod_rang : S 2 = S 0 + S 1 ∧ S.rank = 2 := by
  refine ⟨?_, rang_S⟩
  ext j; fin_cases j <;> norm_num [S]

/-- Napetosti vozlišč.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#napetosti
besedilo: »Napetosti vozlišč dobimo kot $\vec{U} = G^{-1}\vec{J}$, a samo, če inverz obstaja. Če ima $G$ rang manjši od $n$, je omrežje »plavajoče« in napetosti niso določene.« -/
theorem napetosti {n : ℕ} (G : Matrix (Fin n) (Fin n) ℝ) (U J : Fin n → ℝ) :
    (IsUnit G → (G *ᵥ U = J ↔ U = G⁻¹ *ᵥ J)) ∧ (G.rank < n → ¬ IsUnit G ∧ ¬ ∃! V, G *ᵥ V = J) := by
  constructor
  · intro h
    have hu := (Matrix.isUnit_iff_isUnit_det G).mp h
    exact ⟨fun e => by rw [← e, Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul G hu, Matrix.one_mulVec],
      fun e => by rw [e, Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv G hu, Matrix.one_mulVec]⟩
  · intro h
    have h0 : G.det = 0 := by
      by_contra h1; have := (poln_rang G).1.mpr h1; omega
    refine ⟨fun hu => (poln_rang G).2.mp hu h0, ?_⟩
    rintro ⟨V, hV, huniq⟩
    obtain ⟨z, hz, hGz⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h0
    have := huniq (V + z) (by change G *ᵥ (V + z) = J; rw [Matrix.mulVec_add, hGz, add_zero]; exact hV)
    exact hz (by simpa using this)

example := (napetosti (1 : Matrix (Fin 2) (Fin 2) ℝ) 0 0).1 isUnit_one
example := (napetosti (0 : Matrix (Fin 2) (Fin 2) ℝ) 0 0).2 (by simp)

/-- Obrnljivost in determinanta.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#obrnljivost-det
besedilo: »da je kvadratna matrika obrnljiva natanko tedaj, ko je $\det A \neq 0$.« -/
theorem obrnljivost_det {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : IsUnit A ↔ A.det ≠ 0 := (poln_rang A).2

/-- Rang je celo število med 0 in min(m, n).
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#rang-meje
besedilo: »**Rang:** za vsako matriko $m \times n$; celo število med $0$ in $\min(m, n)$« -/
theorem rang_meje {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) : 0 ≤ A.rank ∧ A.rank ≤ min m n :=
  ⟨Nat.zero_le _, le_min A.rank_le_height A.rank_le_width⟩

/-- Inverz s prirejenko: n² poddeterminant, za n = 4 jih je 16 reda 3.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#prirejenka
besedilo: »**Inverz s prirejenko:** formula $A^{-1} = \frac{1}{\det A}\operatorname{adj} A$ zahteva $n^2$ poddeterminant; za $n = 4$ je to že $16$ determinant reda $3$.« -/
theorem prirejenka {n : ℕ} (A : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ) :
    A⁻¹ = (1 / A.det) • A.adjugate ∧
    (∀ i j, A.adjugate i j = (-1) ^ (j + i : ℕ) * (A.submatrix j.succAbove i.succAbove).det) ∧
    Fintype.card (Fin (n + 1) × Fin (n + 1)) = (n + 1) ^ 2 ∧ Fintype.card (Fin 4 × Fin 4) = 16 ∧ 4 - 1 = 3 := by
  refine ⟨by rw [Matrix.inv_def, Ring.inverse_eq_inv', one_div], fun i j => ?_, by simp [sq], by simp, rfl⟩
  exact Matrix.adjugate_fin_succ_eq_det_submatrix A i j

/-- T2: množenje vrstice z neničelnim številom.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#t2
besedilo: »(T2) množenje vrstice z neničelnim številom, $V_i \leftarrow c\,V_i$, $c \neq 0$;« -/
theorem t2 {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (i : Fin m) (c : ℝ) (hc : c ≠ 0) :
    Elem A (A.updateRow i (c • A i)) ∧ (A.updateRow i (c • A i)) i = c • A i ∧
      ∀ k, k ≠ i → (A.updateRow i (c • A i)) k = A k :=
  ⟨.mnozenje A i c hc, Matrix.updateRow_self, fun _ hk => Matrix.updateRow_ne hk⟩

example := t2 (1 : Matrix (Fin 2) (Fin 2) ℝ) 0 2 two_ne_zero

/-- T3: prištevanje večkratnika druge vrstice.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#t3
besedilo: »(T3) prištevanje večkratnika druge vrstice, $V_i \leftarrow V_i + c\,V_j$, $i \neq j$.« -/
theorem t3 {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (i j : Fin m) (c : ℝ) (h : i ≠ j) :
    Elem A (A.updateRow i (A i + c • A j)) ∧ (A.updateRow i (A i + c • A j)) i = A i + c • A j ∧
      ∀ k, k ≠ i → (A.updateRow i (A i + c • A j)) k = A k :=
  ⟨.pristevanje A i j c h, Matrix.updateRow_self, fun _ hk => Matrix.updateRow_ne hk⟩

example := t3 (1 : Matrix (Fin 2) (Fin 2) ℝ) 0 1 2 (by decide)

/-- Vsaka transformacija je obrnljiva.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#obrnljivost-transformacij
besedilo: »Vsaka transformacija je obrnljiva: zamenjavo ponovimo, $c$ zamenjamo z $\frac{1}{c}$, $c$ zamenjamo z $-c$.« -/
theorem obrnljivost_transformacij {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) :
    (∀ i j, (A.submatrix (Equiv.swap i j) id).submatrix (Equiv.swap i j) id = A) ∧
    (∀ i (c : ℝ), c ≠ 0 → (A.updateRow i (c • A i)).updateRow i ((1 / c) • (A.updateRow i (c • A i)) i) = A) ∧
    (∀ i j (c : ℝ), i ≠ j → (A.updateRow i (A i + c • A j)).updateRow i
      ((A.updateRow i (A i + c • A j)) i + (-c) • (A.updateRow i (A i + c • A j)) j) = A) ∧
    ∀ B, Elem A B → Elem B A := by
  simp only [one_div]
  exact ⟨(obratne A).1, (obratne A).2.1, (obratne A).2.2, fun _ => elem_simetricna⟩

example := (obrnljivost_transformacij (1 : Matrix (Fin 2) (Fin 2) ℝ)).2.1 0 2 two_ne_zero
example := (obrnljivost_transformacij (1 : Matrix (Fin 2) (Fin 2) ℝ)).2.2.1 0 1 2 (by decide)
example := (obrnljivost_transformacij (1 : Matrix (Fin 2) (Fin 2) ℝ)).2.2.2 _ (.zamenjava 1 0 1)

/-- Elementarna matrika za V₂ ← V₂ − 2V₁.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#elementarna-matrika
besedilo: »$$E = \begin{pmatrix} 1 & 0 & 0 \\ -2 & 1 & 0 \\ 0 & 0 & 1 \end{pmatrix}.$$« -/
theorem elementarna_matrika : Elem 1 (!![1, 0, 0; -2, 1, 0; 0, 0, 1] : Matrix (Fin 3) (Fin 3) ℝ) ∧
    ∀ {n : ℕ} (A : Matrix (Fin 3) (Fin n) ℝ),
      !![1, 0, 0; -2, 1, 0; 0, 0, (1 : ℝ)] * A = A.updateRow 1 (A 1 + (-2 : ℝ) • A 0) := by
  have h : (!![1, 0, 0; -2, 1, 0; 0, 0, 1] : Matrix (Fin 3) (Fin 3) ℝ) = (1 : Matrix (Fin 3) (Fin 3) ℝ).updateRow 1
      ((1 : Matrix (Fin 3) (Fin 3) ℝ) 1 + (-2 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℝ) 0) := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.updateRow_apply]
  refine ⟨by rw [h]; exact .pristevanje 1 1 0 (-2) (by decide), fun A => ?_⟩
  rw [h]; exact (elem_mul A).2.2 1 0 (-2)

/-- Transformacije ne spremenijo ranga; rang je število neničelnih vrstic v stopničasti obliki.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#rang-invarianten
besedilo: »**Izrek.** Elementarne transformacije vrstic ne spremenijo ranga. Zato je rang enak številu neničelnih vrstic v (poljubni) stopničasti obliki matrike.« -/
theorem rang_invarianten {m n : ℕ} (A B : Matrix (Fin m) (Fin n) ℝ) (h : Ekv A B) :
    B.rank = A.rank ∧ (B.IsRowEchelon → A.rank = Nat.card {i // B i ≠ 0}) :=
  ⟨rang_ekv h, fun hB => by rw [← rang_ekv h, rang_stopnicaste B hB]⟩

example := (rang_invarianten (0 : Matrix (Fin 2) (Fin 2) ℝ) 0 Relation.ReflTransGen.refl).2 (by intro i j _ k _; rfl)

/-- Dokaz: vrstični prostor se ne spremeni, neničelne vrstice stopničaste oblike so neodvisne.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#rang-dokaz
besedilo: »Pri T1 in T2 je jasno, da se množica vseh linearnih kombinacij vrstic (vrstični prostor) ne spremeni. Pri T3 je nova vrstica $V_i + cV_j$ kombinacija starih, stara $V_i = (V_i + cV_j) - cV_j$ pa kombinacija novih. Prostor je enak, zato je enako tudi največje število neodvisnih vrstic. V stopničasti obliki so neničelne vrstice neodvisne« -/
theorem rang_dokaz {m n : ℕ} (A B : Matrix (Fin m) (Fin n) ℝ) :
    (Elem A B → Submodule.span ℝ (Set.range B.row) = Submodule.span ℝ (Set.range A.row) ∧ B.rank = A.rank) ∧
    (∀ (u v : Fin n → ℝ) (c : ℝ), u = (u + c • v) - c • v) ∧
    (B.IsRowEchelon → LinearIndependent ℝ fun i : {i // B i ≠ 0} => B.row i) := by
  refine ⟨fun h => ⟨vrsticni_prostor h, rang_ekv (.single h)⟩, fun u v c => by abel, fun h => ?_⟩
  classical
  rw [linearIndependent_iff_card_eq_finrank_span, ← Nat.card_eq_fintype_card, ← rang_stopnicaste B h,
    Matrix.rank_eq_finrank_span_row, Set.finrank]
  have hs : Submodule.span ℝ (Set.range B.row) = Submodule.span ℝ (Set.range fun i : {i // B i ≠ 0} => B.row i) := by
    apply le_antisymm
    · rw [Submodule.span_le]
      rintro _ ⟨i, rfl⟩
      by_cases h0 : B i = 0
      · have : B.row i = 0 := h0
        rw [this]; exact Submodule.zero_mem _
      · exact Submodule.subset_span ⟨⟨i, h0⟩, rfl⟩
    · exact Submodule.span_mono (by rintro _ ⟨i, rfl⟩; exact ⟨i, rfl⟩)
  rw [hs]

example := (rang_dokaz (1 : Matrix (Fin 2) (Fin 2) ℝ) _).1 (.zamenjava 1 0 1)
example := (rang_dokaz (0 : Matrix (Fin 2) (Fin 2) ℝ) 0).2.2 (by intro i j _ k _; rfl)

/-- Vrstični rang je enak stolpčnemu.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#rang-transponirane
besedilo: »vrstični rang enak stolpčnemu (dokaz v razdelku »Bolj natančno«), zato je $\operatorname{rang} A = \operatorname{rang} A^T$.« -/
theorem rang_transponirane {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) :
    Module.finrank ℝ (Submodule.span ℝ (Set.range A.row)) = Module.finrank ℝ (Submodule.span ℝ (Set.range A.col)) ∧
      A.rank = Aᵀ.rank :=
  ⟨by rw [← Matrix.rank_eq_finrank_span_row, ← Matrix.rank_eq_finrank_span_cols], A.rank_transpose.symm⟩

/-- Rang matrike 3 × 5 ni 4.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#rang-3-5
besedilo: »Ne. Rang je število neodvisnih vrstic, vrstic pa so samo $3$. V splošnem je $\operatorname{rang} A \le \min(m, n)$.« -/
theorem rang_3_5 : (∀ A : Matrix (Fin 3) (Fin 5) ℝ, A.rank ≤ 3 ∧ A.rank ≠ 4) ∧
    ∀ {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ), A.rank ≤ min m n :=
  ⟨fun A => by have := A.rank_le_height; omega, fun A => (rang_meje A).2⟩

/-- Pomožno: enakovredni pogoji.
pomozno -/
theorem pogoji {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) :
    (IsUnit A ↔ A.rank = n) ∧ (A.rank = n ↔ A.det ≠ 0) ∧ (A.det ≠ 0 ↔ Ekv A 1) := by
  obtain ⟨h1, h2⟩ := poln_rang A
  refine ⟨h2.trans h1.symm, h1, fun h => ekv_simetricna (obrnljiva_ekv A h), fun h => ?_⟩
  rw [← h1, ← rang_ekv h, Matrix.rank_one, Fintype.card_fin]

/-- Enakovredni pogoji za obrnljivost.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#enakovredni-pogoji
besedilo: »**Izrek.** Za kvadratno matriko $A$ reda $n$ so enakovredne trditve: (a) $A$ je obrnljiva; (b) $\operatorname{rang} A = n$; (c) $\det A \neq 0$; (d) $A \sim I$.« -/
theorem enakovredni_pogoji {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) :
    List.TFAE [IsUnit A, A.rank = n, A.det ≠ 0, Ekv A 1] := by
  obtain ⟨h1, h2, h3⟩ := pogoji A
  tfae_have 1 ↔ 2 := h1
  tfae_have 2 ↔ 3 := h2
  tfae_have 3 ↔ 4 := h3
  tfae_finish

/-- Zamisel Gauss-Jordanove metode.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#zamisel
besedilo: »Če zaporedje transformacij $E_k \cdots E_2 E_1$ spremeni $A$ v $I$, je $E_k \cdots E_1 A = I$, torej je $E_k \cdots E_1 = A^{-1}$. Iste transformacije na $I$ dajo ravno ta produkt.« -/
theorem zamisel {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (L : List (Matrix (Fin n) (Fin n) ℝ)) (h : L.prod * A = 1) :
    L.prod = A⁻¹ ∧ L.prod * 1 = L.prod :=
  ⟨(Matrix.inv_eq_left_inv h).symm, Matrix.mul_one _⟩

example := zamisel (1 : Matrix (Fin 2) (Fin 2) ℝ) [] (by simp)

/-- Gauss-Jordan: [A | I] ~ [I | A⁻¹].
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#gauss-jordan
besedilo: »$$[\,A \mid I\,] \sim \cdots \sim [\,I \mid A^{-1}\,].$$« -/
theorem gauss_jordan {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : IsUnit A) :
    Ekv (Matrix.fromCols A (1 : Matrix (Fin n) (Fin n) ℝ)) (Matrix.fromCols 1 A⁻¹) := by
  obtain ⟨L, hL, hA⟩ := (ekv_iff _ _).mp ((pogoji A).2.2.mp ((poln_rang A).2.mp h))
  refine (ekv_iff _ _).mpr ⟨L, hL, ?_⟩
  rw [mul_shema, ← hA, Matrix.mul_one, (zamisel A L hA.symm).1]

example := gauss_jordan (1 : Matrix (Fin 2) (Fin 2) ℝ) isUnit_one

/-- Pomožno: ničelna vrstica na levi.
pomozno -/
theorem nicelna {n : ℕ} (A B : Matrix (Fin n) (Fin n) ℝ) (h : Ekv A B) (i : Fin n) (hi : B i = 0) :
    A.rank < n ∧ ¬ IsUnit A := by
  have h0 : B.det = 0 := Matrix.det_eq_zero_of_row_eq_zero i fun j => congrFun hi j
  have h1 : A.rank ≠ n := by
    rw [← rang_ekv h]; exact fun h2 => (poln_rang B).1.mp h2 h0
  exact ⟨lt_of_le_of_ne A.rank_le_width h1, fun hu => h1 ((pogoji A).1.mp hu)⟩

/-- Ničelna vrstica: inverza ni.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#nicelna-vrstica
besedilo: »Če se na levi pojavi ničelna vrstica, je $\operatorname{rang} A < n$ in inverz ne obstaja.« -/
theorem nicelna_vrstica {n : ℕ} (A B : Matrix (Fin n) (Fin n) ℝ) (h : Ekv A B) (hB : ∃ i, B i = 0) :
    A.rank < n ∧ ¬ ∃ C, A * C = 1 ∧ C * A = 1 := by
  obtain ⟨i, hi⟩ := hB
  obtain ⟨h1, h2⟩ := nicelna A B h i hi
  exact ⟨h1, fun ⟨C, hC, _⟩ => h2 (IsUnit.of_mul_eq_one C hC)⟩

example := nicelna_vrstica (0 : Matrix (Fin 2) (Fin 2) ℝ) 0 Relation.ReflTransGen.refl ⟨0, rfl⟩

/-- Preizkus produkta ujame vsako napako.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#preizkus-produkta
besedilo: »Če je napaka, $AB \neq I$.« -/
theorem preizkus_produkta {n : ℕ} (A B : Matrix (Fin n) (Fin n) ℝ) (h : B ≠ A⁻¹) : A * B ≠ 1 :=
  fun h1 => h (Matrix.inv_eq_right_inv h1).symm

example := preizkus_produkta (1 : Matrix (Fin 2) (Fin 2) ℝ) 0 (by simp)

/-- Koliko dela pri n = 10.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#koliko-dela
besedilo: »Za $n = 10$ je to približno $1000$, s prirejenko pa bi računali $100$ determinant reda $9$.« -/
theorem koliko_dela : 10 ^ 3 = 1000 ∧ Fintype.card (Fin 10 × Fin 10) = 100 ∧ 10 - 1 = 9 := by
  refine ⟨by norm_num, by simp, rfl⟩

/-! ## Primer 1 -/

/-- Primer 1, druga vrstica.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#primer-1-korak-1
besedilo: »$V_2 \leftarrow V_2 - 2V_1$ da $(0, 0, 3, -6)$, ker je $4 - 2 \cdot 2 = 0$ in $1 - 2 \cdot (-1) = 3$.« -/
theorem primer1_korak1 : S 1 - (2 : ℝ) • S 0 = ![0, 0, 3, -6] ∧ (4 - 2 * 2 : ℝ) = 0 ∧ (1 - 2 * (-1) : ℝ) = 3 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  ext j; fin_cases j <;> norm_num [S]

/-- Primer 1, tretja vrstica.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#primer-1-korak-2
besedilo: »$V_3 \leftarrow V_3 - 3V_1$ da $(0, 0, 3, -6)$, ker je $0 - 3 \cdot (-1) = 3$ in $3 - 3 \cdot 3 = -6$.« -/
theorem primer1_korak2 : S 2 - (3 : ℝ) • S 0 = ![0, 0, 3, -6] ∧ (0 - 3 * (-1) : ℝ) = 3 ∧ (3 - 3 * 3 : ℝ) = -6 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  ext j; fin_cases j <;> norm_num [S]

/-- Primer 1, ničelna vrstica.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#primer-1-korak-3
besedilo: »$V_3 \leftarrow V_3 - V_2$ da ničelno vrstico.« -/
theorem primer1_korak3 : (S 2 - (3 : ℝ) • S 0) - (S 1 - (2 : ℝ) • S 0) = 0 := by
  rw [primer1_korak1.1, primer1_korak2.1, sub_self]

/-- Primer 1, odgovor.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#primer-1-odgovor
besedilo: »Odgovor: $\operatorname{rang} A = 2$. Sošolčev sklep »ni enakih vrstic, torej rang $3$« je napačen, ker vrstica lahko leži v ravnini drugih dveh, ne da bi bila kateri od njiju sorazmerna.« -/
theorem primer1_odgovor : S.rank = 2 ∧ (∀ i j, i ≠ j → S i ≠ S j) ∧ S 2 = S 0 + S 1 ∧
    ∀ c : ℝ, S 2 ≠ c • S 0 ∧ S 2 ≠ c • S 1 := by
  refine ⟨rang_S, fun i j h he => ?_, uvod_rang.1, fun c => ⟨fun h => ?_, fun h => ?_⟩⟩
  · have := congrFun he 0
    fin_cases i <;> fin_cases j <;> first | exact absurd rfl h | norm_num [S] at this
  · have h1 := congrFun h 0
    have h2 := congrFun h 2
    norm_num [S] at h1 h2; linarith
  · have h1 := congrFun h 2
    have h2 := congrFun h 0
    norm_num [S] at h1 h2; linarith

example := primer1_odgovor.2.1 0 1 (by decide)

/-! ## Primer 2 -/

/-- Matrika prevodnosti. -/
def G : Matrix (Fin 3) (Fin 3) ℝ := !![2, -1, 0; -1, 2, -1; 0, -1, 2]

/-- Inverz iz Primera 2 (upornosti). -/
noncomputable def R : Matrix (Fin 3) (Fin 3) ℝ := !![3 / 4, 1 / 2, 1 / 4; 1 / 2, 1, 1 / 2; 1 / 4, 1 / 2, 3 / 4]

/-- Pomožno: G R = 1.
pomozno -/
theorem GR : G * R = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [G, R, Matrix.mul_apply, Fin.sum_univ_three]

/-- Primer 2, drugi korak.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#primer-2-korak-2
besedilo: »$V_2 \leftarrow 2V_2 + V_1$ odstrani $-1$ pod prvim pivotom: druga vrstica postane $(0, 3, -2 \mid 1, 2, 0)$.« -/
theorem primer2_korak2 : (2 : ℝ) • ![-1, 2, -1, 0, 1, 0] + ![2, -1, 0, 1, 0, 0] = ![0, 3, -2, 1, 2, (0 : ℝ)] := by
  norm_num

/-- Primer 2, tretji korak: rang 3, inverz obstaja.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#primer-2-korak-3
besedilo: »$V_3 \leftarrow 3V_3 + V_2$: tretja vrstica postane $(0, 0, 4 \mid 1, 2, 3)$, ker je $3 \cdot 2 - 2 = 4$. Leva stran je zgornjetrikotna z neničelnimi pivoti, zato je rang $3$ in inverz obstaja.« -/
theorem primer2_korak3 : (3 : ℝ) • ![0, -1, 2, 0, 0, 1] + ![0, 3, -2, 1, 2, 0] = ![0, 0, 4, 1, 2, (3 : ℝ)] ∧
    (3 * 2 - 2 : ℝ) = 4 ∧ G.rank = 3 ∧ IsUnit G := by
  have h : IsUnit G := IsUnit.of_mul_eq_one R GR
  exact ⟨by norm_num, by norm_num, (pogoji G).1.mp h, h⟩

/-- Primer 2, četrti korak.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#primer-2-korak-4
besedilo: »$V_3 \leftarrow \frac{1}{4}V_3$: $(0, 0, 1 \mid \frac{1}{4}, \frac{1}{2}, \frac{3}{4})$.« -/
theorem primer2_korak4 : (1 / 4 : ℝ) • ![0, 0, 4, 1, 2, 3] = ![0, 0, 1, 1 / 4, 1 / 2, (3 / 4 : ℝ)] := by norm_num

/-- Primer 2, peti korak.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#primer-2-korak-5
besedilo: »$V_2 \leftarrow \frac{1}{3}(V_2 + 2V_3)$: desno je $\frac{1}{3}(1 + \frac{1}{2},\ 2 + 1,\ \frac{3}{2}) = (\frac{1}{2}, 1, \frac{1}{2})$, levo $(0, 1, 0)$.« -/
theorem primer2_korak5 : (1 / 3 : ℝ) • (![0, 3, -2, 1, 2, 0] + (2 : ℝ) • ![0, 0, 1, 1 / 4, 1 / 2, 3 / 4]) =
      ![0, 1, 0, 1 / 2, 1, (1 / 2 : ℝ)] ∧
    (1 / 3 : ℝ) • ![1 + 1 / 2, 2 + 1, 3 / 2] = ![1 / 2, 1, (1 / 2 : ℝ)] := by
  constructor <;> ext j <;> fin_cases j <;> norm_num

/-- Primer 2, šesti korak.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#primer-2-korak-6
besedilo: »$V_1 \leftarrow \frac{1}{2}(V_1 + V_2)$: desno $\frac{1}{2}(1 + \frac{1}{2},\ 1,\ \frac{1}{2}) = (\frac{3}{4}, \frac{1}{2}, \frac{1}{4})$, levo $(1, 0, 0)$.« -/
theorem primer2_korak6 : (1 / 2 : ℝ) • (![2, -1, 0, 1, 0, 0] + ![0, 1, 0, 1 / 2, 1, 1 / 2]) =
      ![1, 0, 0, 3 / 4, 1 / 2, (1 / 4 : ℝ)] ∧
    (1 / 2 : ℝ) • ![1 + 1 / 2, 1, 1 / 2] = ![3 / 4, 1 / 2, (1 / 4 : ℝ)] := by
  constructor <;> ext j <;> fin_cases j <;> norm_num

/-- Primer 2, preizkus.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#primer-2-preizkus
besedilo: »Preizkus prve vrstice produkta: $2 \cdot \frac{3}{4} - 1 \cdot \frac{1}{2} = 1$ in $2 \cdot \frac{1}{2} - 1 \cdot 1 = 0$. Drži.« -/
theorem primer2_preizkus : (2 * (3 / 4) - 1 * (1 / 2) : ℝ) = 1 ∧ (2 * (1 / 2) - 1 * 1 : ℝ) = 0 ∧
    (G * R) 0 0 = 1 ∧ (G * R) 0 1 = 0 := by
  refine ⟨by norm_num, by norm_num, by rw [GR]; simp, by rw [GR]; simp⟩

/-- Pomožno: inverz G.
pomozno -/
theorem G_inverz : G⁻¹ = (1 / 4 : ℝ) • !![3, 2, 1; 2, 4, 2; 1, 2, 3] := by
  rw [Matrix.inv_eq_right_inv GR]
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [R]

/-- Primer 2, odgovor.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#primer-2-odgovor
besedilo: »Odgovor: $G^{-1} = \dfrac{1}{4}\begin{pmatrix} 3 & 2 & 1 \\ 2 & 4 & 2 \\ 1 & 2 & 3 \end{pmatrix}\,\Omega$. Inverz je spet simetričen, kot $G$.« -/
theorem primer2_odgovor : G⁻¹ = (1 / 4 : ℝ) • !![3, 2, 1; 2, 4, 2; 1, 2, 3] ∧ (G⁻¹)ᵀ = G⁻¹ ∧ Gᵀ = G := by
  have h : Gᵀ = G := by ext i j; fin_cases i <;> fin_cases j <;> simp [G]
  exact ⟨G_inverz, by rw [Matrix.transpose_nonsing_inv, h], h⟩

/-! ## Primer 3 -/

/-- Matrika iz Primera 3. -/
def M (a : ℝ) : Matrix (Fin 3) (Fin 3) ℝ := !![1, 1, a; 1, a, 1; a, 1, 1]

/-- Pomožno: determinanta M.
pomozno -/
theorem det_M (a : ℝ) : (M a).det = -((a - 1) ^ 2 * (a + 2)) ∧ ((M a).det ≠ 0 ↔ (a ≠ 1 ∧ a ≠ -2)) := by
  have h : (M a).det = -((a - 1) ^ 2 * (a + 2)) := by rw [M]; simp [Matrix.det_fin_three]; ring
  refine ⟨h, ?_⟩
  rw [h, neg_ne_zero, mul_ne_zero_iff, pow_ne_zero_iff two_ne_zero, sub_ne_zero, ne_eq (a + 2), ← eq_neg_iff_add_eq_zero]

/-- Pomožno: rang M pri a = 1 in a = −2.
pomozno -/
theorem rang_M : (M 1).rank = 1 ∧ (M (-2)).rank = 2 := by
  constructor
  · have h : M 1 = (!![1; 1; 1] : Matrix (Fin 3) (Fin 1) ℝ) * !![1, 1, (1 : ℝ)] := by
      ext i j; fin_cases i <;> fin_cases j <;> norm_num [M, Matrix.mul_apply]
    rw [h]
    refine rang_razcep _ _ !![1, 0, 0] !![1; 0; 0] ?_ ?_ <;>
      ext i j <;> fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_three]
  · have h : M (-2) = (!![1, 0; 1, 1; -2, -1] : Matrix (Fin 3) (Fin 2) ℝ) * !![1, 1, -2; 0, -3, (3 : ℝ)] := by
      ext i j; fin_cases i <;> fin_cases j <;> norm_num [M, Matrix.mul_apply, Fin.sum_univ_two]
    rw [h]
    refine rang_razcep _ _ !![1, 0, 0; -1, 1, 0] !![1, 2 / 3; 0, 0; 0, 1 / 3] ?_ ?_ <;>
      ext i j <;> fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_three]

/-- Pravila iz Primera 3.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#primer-3-formula
besedilo: »$\operatorname{rang} A$ = število neničelnih vrstic v stopničasti obliki; $A$ obrnljiva $\iff \operatorname{rang} A = 3$; $[\,A \mid I\,] \sim [\,I \mid A^{-1}\,]$« -/
theorem primer3_formula (A : Matrix (Fin 3) (Fin 3) ℝ) :
    (∀ B, Ekv A B → B.IsRowEchelon → A.rank = Nat.card {i // B i ≠ 0}) ∧ (IsUnit A ↔ A.rank = 3) ∧
      (IsUnit A → Ekv (Matrix.fromCols A (1 : Matrix (Fin 3) (Fin 3) ℝ)) (Matrix.fromCols 1 A⁻¹)) :=
  ⟨fun B h => (rang_invarianten A B h).2, (pogoji A).1, gauss_jordan A⟩

example := (primer3_formula 0).1 0 Relation.ReflTransGen.refl (by intro i j _ k _; rfl)
example := (primer3_formula 1).2.2 isUnit_one

/-- Primer 3, drugi korak.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#primer-3-korak-2
besedilo: »$V_2 \leftarrow V_2 - V_1$: $(0,\ a - 1,\ 1 - a)$. $V_3 \leftarrow V_3 - aV_1$: $(0,\ 1 - a,\ 1 - a^2)$.« -/
theorem primer3_korak2 (a : ℝ) : M a 1 - M a 0 = ![0, a - 1, 1 - a] ∧ M a 2 - a • M a 0 = ![0, 1 - a, 1 - a ^ 2] := by
  constructor <;> ext j <;> fin_cases j <;> simp [M]
  ring

/-- Primer 3, tretji korak.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#primer-3-korak-3
besedilo: »$V_3 \leftarrow V_3 + V_2$: $(0,\ 0,\ (1 - a) + (1 - a^2))$, in $2 - a - a^2 = (1 - a)(a + 2)$.« -/
theorem primer3_korak3 (a : ℝ) : ![0, 1 - a, 1 - a ^ 2] + ![0, a - 1, 1 - a] = ![0, 0, (1 - a) + (1 - a ^ 2)] ∧
    (1 - a) + (1 - a ^ 2) = 2 - a - a ^ 2 ∧ 2 - a - a ^ 2 = (1 - a) * (a + 2) := by
  refine ⟨?_, by ring, by ring⟩
  ext j; fin_cases j <;> simp [add_comm]

/-- Primer 3, a = 1.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#primer-3-a1
besedilo: »Primer $a = 1$: druga in tretja vrstica sta ničelni, zato je rang $1$ (vse vrstice so enake $(1, 1, 1)$).« -/
theorem primer3_a1 : ![0, 1 - 1, 1 - 1] = (0 : Fin 3 → ℝ) ∧ ![0, 0, (1 - 1) + (1 - 1 ^ 2)] = (0 : Fin 3 → ℝ) ∧
    (M 1).rank = 1 ∧ ∀ i, M 1 i = ![1, 1, 1] := by
  refine ⟨by simp, by simp, rang_M.1, fun i => ?_⟩
  ext j; fin_cases i <;> fin_cases j <;> simp [M]

/-- Primer 3, a = −2.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#primer-3-a-2
besedilo: »Primer $a = -2$: druga vrstica je $(0, -3, 3)$, tretja ničelna, zato je rang $2$.« -/
theorem primer3_a2 : ![0, -2 - 1, 1 - (-2)] = ![0, -3, (3 : ℝ)] ∧
    ![0, 0, (1 - (-2)) + (1 - (-2) ^ 2)] = (0 : Fin 3 → ℝ) ∧ (M (-2)).rank = 2 := by
  refine ⟨by norm_num, ?_, rang_M.2⟩
  ext j; fin_cases j <;> norm_num

/-- Primer 3, splošni a.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#primer-3-splosni
besedilo: »Sicer sta $a - 1 \neq 0$ in $(1 - a)(a + 2) \neq 0$, pivoti so trije in rang je $3$. Matrika je obrnljiva natanko za $a \neq 1$ in $a \neq -2$. (Za preizkus: $\det A = -(a - 1)^2(a + 2)$.)« -/
theorem primer3_splosni (a : ℝ) : (a ≠ 1 ∧ a ≠ -2 → a - 1 ≠ 0 ∧ (1 - a) * (a + 2) ≠ 0 ∧ (M a).rank = 3) ∧
    (IsUnit (M a) ↔ (a ≠ 1 ∧ a ≠ -2)) ∧ (M a).det = -(a - 1) ^ 2 * (a + 2) := by
  refine ⟨fun h => ⟨sub_ne_zero.mpr h.1, mul_ne_zero (sub_ne_zero.mpr h.1.symm) fun h0 =>
    h.2 (eq_neg_of_add_eq_zero_left h0), (poln_rang _).1.mpr ((det_M a).2.mpr h)⟩, (poln_rang _).2.trans (det_M a).2, ?_⟩
  rw [(det_M a).1]; ring

example := (primer3_splosni 0).1 (by norm_num)

/-- Primer 3, osmi korak.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#primer-3-korak-8
besedilo: »$V_2 \leftarrow V_2 - V_1$: $(0, -1, 1 \mid -1, 1, 0)$. $V_3 \leftarrow V_3 + V_2$: $(0, 0, 2 \mid -1, 1, 1)$, nato $V_3 \leftarrow \frac{1}{2}V_3$: $(0, 0, 1 \mid -\frac{1}{2}, \frac{1}{2}, \frac{1}{2})$.« -/
theorem primer3_korak8 : ![1, 0, 1, 0, 1, 0] - ![1, 1, 0, 1, 0, 0] = ![0, -1, 1, -1, 1, (0 : ℝ)] ∧
    ![0, 1, 1, 0, 0, 1] + ![0, -1, 1, -1, 1, 0] = ![0, 0, 2, -1, 1, (1 : ℝ)] ∧
    (1 / 2 : ℝ) • ![0, 0, 2, -1, 1, 1] = ![0, 0, 1, -(1 / 2), 1 / 2, (1 / 2 : ℝ)] := by
  refine ⟨?_, ?_, ?_⟩ <;> ext j <;> fin_cases j <;> norm_num

/-- Primer 3, deveti korak.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#primer-3-korak-9
besedilo: »$V_2 \leftarrow -(V_2 - V_3)$: $(0, 1, 0 \mid \frac{1}{2}, -\frac{1}{2}, \frac{1}{2})$. Nato $V_1 \leftarrow V_1 - V_2$: $(1, 0, 0 \mid \frac{1}{2}, \frac{1}{2}, -\frac{1}{2})$.« -/
theorem primer3_korak9 : -(![0, -1, 1, -1, 1, 0] - ![0, 0, 1, -(1 / 2), 1 / 2, 1 / 2]) =
      ![0, 1, 0, 1 / 2, -(1 / 2), (1 / 2 : ℝ)] ∧
    ![1, 1, 0, 1, 0, 0] - ![0, 1, 0, 1 / 2, -(1 / 2), 1 / 2] = ![1, 0, 0, 1 / 2, 1 / 2, (-(1 / 2) : ℝ)] := by
  refine ⟨?_, ?_⟩ <;> ext j <;> fin_cases j <;> norm_num

/-- Pomožno: inverz pri a = 0.
pomozno -/
theorem M0 : M 0 * ((1 / 2 : ℝ) • !![1, 1, -1; 1, -1, 1; -1, 1, 1]) = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [M, Matrix.mul_apply, Fin.sum_univ_three]

/-- Pomožno: inverz pri a = 0.
pomozno -/
theorem M0_inverz : (M 0)⁻¹ = (1 / 2 : ℝ) • !![1, 1, -1; 1, -1, 1; -1, 1, 1] := Matrix.inv_eq_right_inv M0

/-- Primer 3, preizkus.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#primer-3-preizkus
besedilo: »Preizkus prve vrstice produkta $AA^{-1}$: $(1, 1, 0)$ krat prvi stolpec $(\frac{1}{2}, \frac{1}{2}, -\frac{1}{2})$ da $\frac{1}{2} + \frac{1}{2} = 1$, krat drugi stolpec $(\frac{1}{2}, -\frac{1}{2}, \frac{1}{2})$ pa $\frac{1}{2} - \frac{1}{2} = 0$. Enako izračunamo ostale elemente in dobimo $AA^{-1} = I$. Drži.« -/
theorem primer3_preizkus : ![1, 1, 0] ⬝ᵥ ![1 / 2, 1 / 2, -(1 / 2)] = (1 / 2 + 1 / 2 : ℝ) ∧ (1 / 2 + 1 / 2 : ℝ) = 1 ∧
    ![1, 1, 0] ⬝ᵥ ![1 / 2, -(1 / 2), 1 / 2] = (1 / 2 - 1 / 2 : ℝ) ∧ (1 / 2 - 1 / 2 : ℝ) = 0 ∧ M 0 * (M 0)⁻¹ = 1 := by
  refine ⟨?_, by norm_num, ?_, by norm_num, by rw [M0_inverz, M0]⟩ <;>
    norm_num [dotProduct, Fin.sum_univ_three]

/-- Primer 3, odgovor.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#primer-3-odgovor
besedilo: »Odgovor: $\operatorname{rang} A = 1$ pri $a = 1$, $2$ pri $a = -2$ in $3$ sicer; obrnljiva je za $a \notin \{1, -2\}$. Pri $a = 0$ je $A^{-1} = \dfrac{1}{2}\begin{pmatrix} 1 & 1 & -1 \\ 1 & -1 & 1 \\ -1 & 1 & 1 \end{pmatrix}$.« -/
theorem primer3_odgovor : (M 1).rank = 1 ∧ (M (-2)).rank = 2 ∧ (∀ a, a ≠ 1 ∧ a ≠ -2 → (M a).rank = 3) ∧
    (∀ a, IsUnit (M a) ↔ a ∉ ({1, -2} : Set ℝ)) ∧ (M 0)⁻¹ = (1 / 2 : ℝ) • !![1, 1, -1; 1, -1, 1; -1, 1, 1] := by
  refine ⟨rang_M.1, rang_M.2, fun a h => ((primer3_splosni a).1 h).2.2, fun a => ?_, M0_inverz⟩
  rw [(primer3_splosni a).2.1]; simp

example := primer3_odgovor.2.2.1 0 (by norm_num)

/-! ## Primer 4 -/

/-- Napetosti iz tokov.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#primer-4-formula
besedilo: »$\vec{U} = G^{-1}\vec{J}$« -/
theorem primer4_formula (U J : Fin 3 → ℝ) : G *ᵥ U = J ↔ U = G⁻¹ *ᵥ J :=
  (napetosti G U J).1 primer2_korak3.2.2.2

/-- Primer 4, tok v vozlišče 1.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#primer-4-ua
besedilo: »Pri $\vec{J}_a$ je od produkta ostal le prvi stolpec $G^{-1}$, pomnožen s $4$: $\vec{U}_a = (3, 2, 1)\,\mathrm{V}$.« -/
theorem primer4_ua : G⁻¹ *ᵥ ![4, 0, 0] = (4 : ℝ) • G⁻¹.col 0 ∧ G⁻¹ *ᵥ ![4, 0, 0] = ![3, 2, 1] := by
  rw [G_inverz]
  constructor <;> ext i <;> fin_cases i <;> norm_num [Matrix.mulVec, dotProduct, Fin.sum_univ_three, Matrix.col]

/-- Primer 4, vzporedna upora.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#primer-4-upora
besedilo: »Fizikalni preizkus: iz vozlišča $1$ tok teče k masi prek $1\,\Omega$ in prek treh uporov ($3\,\Omega$). Vzporedno je to $0{,}75\,\Omega$, in $4 \cdot 0{,}75 = 3$. Drži.« -/
theorem primer4_upora : (1 / (1 / 1 + 1 / 3) : ℝ) = 0.75 ∧ (4 * 0.75 : ℝ) = 3 := by norm_num

/-- Primer 4, tok v vozlišče 2.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#primer-4-ub
besedilo: »$\vec{U}_b$ je drugi stolpec $G^{-1}$ krat $4$: $\vec{U}_b = (2, 4, 2)\,\mathrm{V}$. Vozlišče $2$ vidi proti masi dve veji po $2\,\Omega$, vzporedno $1\,\Omega$, zato je $U_2 = 4 \cdot 1 = 4\,\mathrm{V}$.« -/
theorem primer4_ub : G⁻¹ *ᵥ ![0, 4, 0] = (4 : ℝ) • G⁻¹.col 1 ∧ G⁻¹ *ᵥ ![0, 4, 0] = ![2, 4, 2] ∧
    (1 / (1 / 2 + 1 / 2) : ℝ) = 1 ∧ (4 * 1 : ℝ) = 4 := by
  rw [G_inverz]
  refine ⟨?_, ?_, by norm_num, by norm_num⟩ <;> ext i <;> fin_cases i <;>
    norm_num [Matrix.mulVec, dotProduct, Fin.sum_univ_three, Matrix.col]

/-! ## Pogoste napake in povzetek -/

/-- Za rang smemo uporabiti vrstične in stolpčne transformacije.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#vrsticne-in-stolpcne
besedilo: »Za rang smeš uporabiti oboje, ker je vrstični rang enak stolpčnemu.« -/
theorem vrsticne_in_stolpcne {m n : ℕ} (A B : Matrix (Fin m) (Fin n) ℝ) : (Ekv A B → B.rank = A.rank) ∧
    (Ekv Aᵀ Bᵀ → B.rank = A.rank) ∧ Aᵀ.rank = A.rank :=
  ⟨rang_ekv, fun h => by rw [← B.rank_transpose, rang_ekv h, A.rank_transpose], A.rank_transpose⟩

example := (vrsticne_in_stolpcne (1 : Matrix (Fin 2) (Fin 2) ℝ) 1).1 Relation.ReflTransGen.refl
example := (vrsticne_in_stolpcne (1 : Matrix (Fin 2) (Fin 2) ℝ) 1).2.1 Relation.ReflTransGen.refl

/-- Množenje vrstice s c je obrnljivo natanko za c ≠ 0.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#mnozenje-z-nic
besedilo: »$V_i \leftarrow 0 \cdot V_i$ ni elementarna transformacija, saj ni obrnljiva. Tudi $V_i \leftarrow (a - 1)V_i$ je dovoljena le za $a \neq 1$« -/
theorem mnozenje_z_nic {m n : ℕ} (i : Fin m) :
    (∀ c : ℝ, Function.Injective (fun A : Matrix (Fin m) (Fin (n + 1)) ℝ => A.updateRow i (c • A i)) ↔ c ≠ 0) ∧
    ¬ Function.Injective (fun A : Matrix (Fin m) (Fin (n + 1)) ℝ => A.updateRow i ((0 : ℝ) • A i)) ∧
    ∀ a : ℝ, Function.Injective (fun A : Matrix (Fin m) (Fin (n + 1)) ℝ => A.updateRow i ((a - 1) • A i)) ↔ a ≠ 1 := by
  have key : ∀ c : ℝ, Function.Injective (fun A : Matrix (Fin m) (Fin (n + 1)) ℝ => A.updateRow i (c • A i)) ↔ c ≠ 0 := by
    intro c
    constructor
    · rintro h rfl
      have h1 : (0 : Matrix (Fin m) (Fin (n + 1)) ℝ) = (0 : Matrix (Fin m) (Fin (n + 1)) ℝ).updateRow i 1 := h (by simp)
      have := congrFun (congrFun h1 i) 0
      simp at this
    · intro hc A B h
      have h' : A.updateRow i (c • A i) = B.updateRow i (c • B i) := h
      rw [← (obratne A).2.1 i c hc, ← (obratne B).2.1 i c hc, h']
  exact ⟨key, fun h => (key 0).mp h rfl, fun a => (key _).trans sub_ne_zero⟩

/-- Pomožno: matriki za protiprimer.
pomozno -/
theorem ne_komutira : ¬ ∀ A B : Matrix (Fin 2) (Fin 2) ℝ, IsUnit A → IsUnit B → (A * B)⁻¹ = A⁻¹ * B⁻¹ := by
  intro h
  have hA : (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) ℝ) * !![1, -1; 0, 1] = 1 := by
    ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_two]
  have hB : (!![1, 0; 1, 1] : Matrix (Fin 2) (Fin 2) ℝ) * !![1, 0; -1, 1] = 1 := by
    ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_two]
  have h1 := h _ _ (IsUnit.of_mul_eq_one _ hA) (IsUnit.of_mul_eq_one _ hB)
  rw [Matrix.mul_inv_rev, Matrix.inv_eq_right_inv hA, Matrix.inv_eq_right_inv hB] at h1
  have h2 := congrFun (congrFun h1 0) 0
  norm_num [Matrix.mul_apply, Fin.sum_univ_two] at h2

/-- Inverz produkta.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#inverz-produkta
besedilo: »$(AB)^{-1} = B^{-1}A^{-1}$, ne $A^{-1}B^{-1}$, saj se mora $A$ v produktu $AB\,B^{-1}A^{-1}$ srečati s svojim inverzom.« -/
theorem inverz_produkta : (∀ {n : ℕ} (A B : Matrix (Fin n) (Fin n) ℝ), (A * B)⁻¹ = B⁻¹ * A⁻¹ ∧
      (IsUnit A → IsUnit B → A * B * (B⁻¹ * A⁻¹) = 1)) ∧
    ¬ ∀ A B : Matrix (Fin 2) (Fin 2) ℝ, IsUnit A → IsUnit B → (A * B)⁻¹ = A⁻¹ * B⁻¹ := by
  refine ⟨fun A B => ⟨Matrix.mul_inv_rev A B, fun hA hB => ?_⟩, ne_komutira⟩
  rw [← Matrix.mul_inv_rev]
  exact Matrix.mul_nonsing_inv _ ((Matrix.isUnit_iff_isUnit_det _).mp (hA.mul hB))

example := (inverz_produkta.1 (1 : Matrix (Fin 2) (Fin 2) ℝ) 1).2 isUnit_one isUnit_one

/-- Povzetek: transformacija je množenje z elementarno matriko z leve.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#povzetek-transformacije
besedilo: »Elementarne transformacije vrstic: zamenjava, množenje s $c \neq 0$, prištevanje večkratnika druge vrstice; vsaka je množenje z elementarno matriko z leve.« -/
theorem povzetek_transformacije {m n : ℕ} (A B : Matrix (Fin m) (Fin n) ℝ) :
    (Elem A B ↔ (∃ i j, B = A.submatrix (Equiv.swap i j) id) ∨ (∃ i, ∃ c : ℝ, c ≠ 0 ∧ B = A.updateRow i (c • A i)) ∨
      ∃ i j, ∃ c : ℝ, i ≠ j ∧ B = A.updateRow i (A i + c • A j)) ∧
    (Elem A B ↔ ∃ E : Matrix (Fin m) (Fin m) ℝ, Elem 1 E ∧ B = E * A) := by
  refine ⟨⟨fun h => ?_, ?_⟩, elem_iff A B⟩
  · cases h with
    | zamenjava i j => exact Or.inl ⟨i, j, rfl⟩
    | mnozenje i c hc => exact Or.inr (Or.inl ⟨i, c, hc, rfl⟩)
    | pristevanje i j c h => exact Or.inr (Or.inr ⟨i, j, c, h, rfl⟩)
  · rintro (⟨i, j, rfl⟩ | ⟨i, c, hc, rfl⟩ | ⟨i, j, c, h, rfl⟩)
    · exact .zamenjava A i j
    · exact .mnozenje A i c hc
    · exact .pristevanje A i j c h

/-- Povzetek: rang.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#povzetek-rang
besedilo: »Rang je največje število neodvisnih vrstic (enako stolpcev); transformacije ga ne spremenijo, zato ga preberemo iz stopničaste oblike. Velja $\operatorname{rang} A \le \min(m, n)$.« -/
theorem povzetek_rang {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) :
    IsGreatest {k : ℕ | ∃ f : Fin k → Fin m, LinearIndependent ℝ fun j => A.row (f j)} A.rank ∧
    IsGreatest {k : ℕ | ∃ f : Fin k → Fin n, LinearIndependent ℝ fun j => A.col (f j)} A.rank ∧
    (∀ B, Ekv A B → B.rank = A.rank ∧ (B.IsRowEchelon → A.rank = Nat.card {i // B i ≠ 0})) ∧ A.rank ≤ min m n := by
  refine ⟨definicija_ranga A, ?_, fun B h => rang_invarianten A B h, (rang_meje A).2⟩
  have := definicija_ranga Aᵀ
  rwa [A.rank_transpose] at this

example := (povzetek_rang (0 : Matrix (Fin 2) (Fin 2) ℝ)).2.2.1 0 Relation.ReflTransGen.refl

/-- Povzetek: enakovredni pogoji.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#povzetek-pogoji
besedilo: »Kvadratna $A$ reda $n$ je obrnljiva $\iff \operatorname{rang} A = n \iff \det A \neq 0 \iff A \sim I$.« -/
theorem povzetek_pogoji {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) :
    (IsUnit A ↔ A.rank = n) ∧ (A.rank = n ↔ A.det ≠ 0) ∧ (A.det ≠ 0 ↔ Ekv A 1) := pogoji A

/-- Povzetek: Gauss-Jordan.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#povzetek-gauss-jordan
besedilo: »Gauss-Jordan: $[A \mid I] \sim [I \mid A^{-1}]$; ničelna vrstica na levi pomeni, da inverza ni.« -/
theorem povzetek_gauss_jordan {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) :
    (IsUnit A → Ekv (Matrix.fromCols A (1 : Matrix (Fin n) (Fin n) ℝ)) (Matrix.fromCols 1 A⁻¹)) ∧
      ((∃ B, Ekv A B ∧ ∃ i, B i = 0) → ¬ IsUnit A) :=
  ⟨gauss_jordan A, fun ⟨B, h, i, hi⟩ => (nicelna A B h i hi).2⟩

example := (povzetek_gauss_jordan (1 : Matrix (Fin 2) (Fin 2) ℝ)).1 isUnit_one
example := (povzetek_gauss_jordan (0 : Matrix (Fin 2) (Fin 2) ℝ)).2 ⟨0, Relation.ReflTransGen.refl, 0, rfl⟩

/-- Povzetek: preizkus inverza.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#povzetek-preizkus
besedilo: »Preizkus inverza: $AA^{-1} = I$.« -/
theorem povzetek_preizkus {n : ℕ} (A B : Matrix (Fin n) (Fin n) ℝ) : A * B = 1 ↔ (IsUnit A ∧ B = A⁻¹) := by
  refine ⟨fun h => ⟨IsUnit.of_mul_eq_one B h, (Matrix.inv_eq_right_inv h).symm⟩, ?_⟩
  rintro ⟨h, rfl⟩
  exact Matrix.mul_nonsing_inv A ((Matrix.isUnit_iff_isUnit_det A).mp h)

/-- Za izpit: inverz produkta in meja ranga.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#izpit-pravilo
besedilo: »$(AB)^{-1} = B^{-1}A^{-1}$ in $\operatorname{rang} A \le \min(m, n)$« -/
theorem izpit_pravilo {m n : ℕ} (A B : Matrix (Fin n) (Fin n) ℝ) (C : Matrix (Fin m) (Fin n) ℝ) :
    (A * B)⁻¹ = B⁻¹ * A⁻¹ ∧ C.rank ≤ min m n := ⟨Matrix.mul_inv_rev A B, (rang_meje C).2⟩

/-! ## Naloga 1 -/

/-- Matrika iz Naloge 1. -/
def N (a : ℝ) : Matrix (Fin 4) (Fin 4) ℝ := !![1, 2, 1, 0; 2, 5, 3, 1; 1, 3, a, 1; 0, 1, 1, a]

/-- Pomožno: sistem z matriko N po enačbah.
pomozno -/
theorem N_sistem (a p q r s : ℝ) (x : Fin 4 → ℝ) : N a *ᵥ x = ![p, q, r, s] ↔
    (x 0 + 2 * x 1 + x 2 = p ∧ 2 * x 0 + 5 * x 1 + 3 * x 2 + x 3 = q ∧ x 0 + 3 * x 1 + a * x 2 + x 3 = r ∧
      x 1 + x 2 + a * x 3 = s) := by
  rw [funext_iff]
  simp only [N, Fin.forall_fin_succ, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  simp

/-- Pomožno: rang N je 4 natanko za a ≠ 1, 2.
pomozno -/
theorem rang_N (a : ℝ) (h1 : a ≠ 1) (h2 : a ≠ 2) : (N a).rank = 4 ∧ (N a).det ≠ 0 := by
  have h : (N a).det ≠ 0 := by
    intro h0
    obtain ⟨z, hz, hN⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h0
    have h00 : (0 : Fin 4 → ℝ) = ![0, 0, 0, 0] := by ext i; fin_cases i <;> rfl
    rw [h00, N_sistem] at hN
    obtain ⟨e1, e2, e3, e4⟩ := hN
    have z3 : z 3 = 0 := by
      have : (a - 1) * z 3 = 0 := by linear_combination e4 - e2 + 2 * e1
      exact (mul_eq_zero.mp this).resolve_left (sub_ne_zero.mpr h1)
    have z2 : z 2 = 0 := by
      have : (a - 2) * z 2 = 0 := by linear_combination e3 - e2 + e1
      exact (mul_eq_zero.mp this).resolve_left (sub_ne_zero.mpr h2)
    have z1 : z 1 = 0 := by rw [z3, z2] at e4; linarith
    have z0 : z 0 = 0 := by rw [z2, z1] at e1; linarith
    exact hz (by ext i; fin_cases i <;> assumption)
  exact ⟨(poln_rang _).1.mpr h, h⟩

/-- Pomožno: rang N pri a = 2 in a = 1.
pomozno -/
theorem rang_N_posebna : (N 2).rank = 3 ∧ (N 1).rank = 3 := by
  constructor
  · have h : N 2 = (!![1, 0, 0; 2, 1, 0; 1, 1, 0; 0, 1, 1] : Matrix (Fin 4) (Fin 3) ℝ) *
        !![1, 2, 1, 0; 0, 1, 1, 1; 0, 0, 0, (1 : ℝ)] := by
      ext i j; fin_cases i <;> fin_cases j <;> norm_num [N, Matrix.mul_apply, Fin.sum_univ_three]
    rw [h]
    refine rang_razcep _ _ !![1, 0, 0, 0; -2, 1, 0, 0; 2, -1, 0, 1] !![1, -1, 1; 0, 0, 0; 0, 1, -1; 0, 0, 1] ?_ ?_ <;>
      ext i j <;> fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_four]
  · have h : N 1 = (!![1, 0, 0; 2, 1, 0; 1, 1, 1; 0, 1, 0] : Matrix (Fin 4) (Fin 3) ℝ) *
        !![1, 2, 1, 0; 0, 1, 1, 1; 0, 0, -1, (0 : ℝ)] := by
      ext i j; fin_cases i <;> fin_cases j <;> norm_num [N, Matrix.mul_apply, Fin.sum_univ_three]
    rw [h]
    refine rang_razcep _ _ !![1, 0, 0, 0; -2, 1, 0, 0; 1, -1, 1, 0] !![1, 0, 1; 0, 0, 0; 0, 0, -1; 0, 1, 1] ?_ ?_ <;>
      ext i j <;> fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_four]

/-- Naloga 1, prvi korak.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#naloga-1-korak-1
besedilo: »$V_2 \leftarrow V_2 - 2V_1$: $(0, 1, 1, 1)$. $V_3 \leftarrow V_3 - V_1$: $(0, 1, a - 1, 1)$. Četrta ostane $(0, 1, 1, a)$.« -/
theorem naloga1_korak1 (a : ℝ) : N a 1 - (2 : ℝ) • N a 0 = ![0, 1, 1, 1] ∧ N a 2 - N a 0 = ![0, 1, a - 1, 1] ∧
    N a 3 = ![0, 1, 1, a] := by
  refine ⟨?_, ?_, ?_⟩ <;> ext j <;> fin_cases j <;> norm_num [N]

/-- Naloga 1, drugi korak.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#naloga-1-korak-2
besedilo: »$V_3 \leftarrow V_3 - V_2$: $(0, 0, a - 2, 0)$. $V_4 \leftarrow V_4 - V_2$: $(0, 0, 0, a - 1)$.« -/
theorem naloga1_korak2 (a : ℝ) : ![0, 1, a - 1, 1] - ![0, 1, 1, 1] = ![0, 0, a - 2, 0] ∧
    ![0, 1, 1, a] - ![0, 1, 1, 1] = ![0, 0, 0, a - 1] := by
  refine ⟨?_, ?_⟩ <;> ext j <;> fin_cases j <;> simp
  ring

/-- Naloga 1, splošni a.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#naloga-1-splosni
besedilo: »Za $a \neq 1$ in $a \neq 2$ so štirje pivoti, rang je $4$.« -/
theorem naloga1_splosni (a : ℝ) (h1 : a ≠ 1) (h2 : a ≠ 2) : a - 2 ≠ 0 ∧ a - 1 ≠ 0 ∧ (N a).rank = 4 :=
  ⟨sub_ne_zero.mpr h2, sub_ne_zero.mpr h1, (rang_N a h1 h2).1⟩

example := naloga1_splosni 3 (by norm_num) (by norm_num)

/-- Naloga 1, a = 2.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#naloga-1-a2
besedilo: »Pri $a = 2$ je tretja vrstica ničelna, četrta $(0, 0, 0, 1)$; po zamenjavi sta dve vrstici nad njo in rang je $3$.« -/
theorem naloga1_a2 : ![0, 0, 2 - 2, 0] = (0 : Fin 4 → ℝ) ∧ ![0, 0, 0, 2 - 1] = ![0, 0, 0, (1 : ℝ)] ∧ (N 2).rank = 3 := by
  refine ⟨by simp, by norm_num, rang_N_posebna.1⟩

/-- Naloga 1, a = 1.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#naloga-1-a1
besedilo: »Pri $a = 1$ je četrta vrstica ničelna, tretja $(0, 0, -1, 0)$; rang je $3$.« -/
theorem naloga1_a1 : ![0, 0, 0, 1 - 1] = (0 : Fin 4 → ℝ) ∧ ![0, 0, 1 - 2, 0] = ![0, 0, -1, (0 : ℝ)] ∧ (N 1).rank = 3 := by
  refine ⟨by simp, by norm_num, rang_N_posebna.2⟩

/-- Naloga 1, zadnji stolpec inverza.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#naloga-1-stolpec
besedilo: »(b) Zadnji stolpec $\vec{x}$ matrike $A^{-1}$ reši $A\vec{x} = \vec{e}_4 = (0, 0, 0, 1)$, ker je $AA^{-1} = I$ po stolpcih.« -/
theorem naloga1_stolpec : N 3 * (N 3)⁻¹ = 1 ∧ N 3 *ᵥ ((N 3)⁻¹.col 3) = ![0, 0, 0, 1] := by
  have h : N 3 * (N 3)⁻¹ = 1 :=
    Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr (rang_N 3 (by norm_num) (by norm_num)).2)
  refine ⟨h, ?_⟩
  have h2 : N 3 *ᵥ ((N 3)⁻¹.col 3) = (N 3 * (N 3)⁻¹).col 3 := by ext i; rfl
  rw [h2, h]; ext i; fin_cases i <;> simp [Matrix.col]

/-- Naloga 1, x₄.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#naloga-1-x4
besedilo: »zadnja vrstica da $2x_4 = 1$ (pri $a = 3$ je $a - 1 = 2$), torej $x_4 = \frac{1}{2}$« -/
theorem naloga1_x4 (x : Fin 4 → ℝ) (h : N 3 *ᵥ x = ![0, 0, 0, 1]) : (3 - 1 : ℝ) = 2 ∧ 2 * x 3 = 1 ∧ x 3 = 1 / 2 := by
  rw [N_sistem] at h
  obtain ⟨e1, e2, e3, e4⟩ := h
  refine ⟨by norm_num, by linarith, by linarith⟩

example := naloga1_x4 _ naloga1_stolpec.2

/-- Naloga 1, preostale neznanke.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#naloga-1-ostale
besedilo: »Tretja vrstica: $(a - 2)x_3 = 0$, torej $x_3 = 0$. Druga: $x_2 + x_3 + x_4 = 0$, torej $x_2 = -\frac{1}{2}$. Prva: $x_1 + 2x_2 + x_3 = 0$, torej $x_1 = 1$.« -/
theorem naloga1_ostale (x : Fin 4 → ℝ) (h : N 3 *ᵥ x = ![0, 0, 0, 1]) : (3 - 2) * x 2 = 0 ∧ x 2 = 0 ∧
    x 1 + x 2 + x 3 = 0 ∧ x 1 = -(1 / 2) ∧ x 0 + 2 * x 1 + x 2 = 0 ∧ x 0 = 1 := by
  rw [N_sistem] at h
  obtain ⟨e1, e2, e3, e4⟩ := h
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

example := naloga1_ostale _ naloga1_stolpec.2

/-- Naloga 1, preizkus.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#naloga-1-preizkus
besedilo: »Preizkus z drugo vrstico $A$: $2 \cdot 1 + 5 \cdot (-\frac{1}{2}) + 3 \cdot 0 + 1 \cdot \frac{1}{2} = 0$. Drži.« -/
theorem naloga1_preizkus : (2 * 1 + 5 * (-(1 / 2)) + 3 * 0 + 1 * (1 / 2) : ℝ) = 0 := by norm_num

/-- Naloga 1, odgovor.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#naloga-1-odgovor
besedilo: »Odgovor: rang je $4$ za $a \notin \{1, 2\}$ in $3$ za $a = 1$ ali $a = 2$; pri $a = 3$ je zadnji stolpec $A^{-1}$ enak $(1, -\frac{1}{2}, 0, \frac{1}{2})^T$.« -/
theorem naloga1_odgovor : (∀ a, a ∉ ({1, 2} : Set ℝ) → (N a).rank = 4) ∧ (∀ a, a = 1 ∨ a = 2 → (N a).rank = 3) ∧
    (N 3)⁻¹.col 3 = ![1, -(1 / 2), 0, 1 / 2] := by
  refine ⟨fun a h => ?_, ?_, ?_⟩
  · simp only [Set.mem_insert_iff, Set.mem_singleton_iff, not_or] at h
    exact (rang_N a h.1 h.2).1
  · rintro a (rfl | rfl)
    · exact rang_N_posebna.2
    · exact rang_N_posebna.1
  · have h := naloga1_ostale _ naloga1_stolpec.2
    have h4 := naloga1_x4 _ naloga1_stolpec.2
    ext i; fin_cases i
    · exact h.2.2.2.2.2
    · exact h.2.2.2.1
    · exact h.2.1
    · exact h4.2.2

example := naloga1_odgovor.1 3 (by norm_num)
example := naloga1_odgovor.2.1 1 (Or.inl rfl)

/-! ## Naloga 2 -/

/-- Naloga 2, prvi korak.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#naloga-2-korak-1
besedilo: »Vsaka transformacija je množenje z leve z elementarno matriko, zato je $E_k \cdots E_1 [A \mid I] = [E_k \cdots E_1 A \mid E_k \cdots E_1]$.« -/
theorem naloga2_korak1 {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) :
    (∀ X Y : Matrix (Fin n) (Fin n ⊕ Fin n) ℝ, Elem X Y ↔ ∃ E : Matrix (Fin n) (Fin n) ℝ, Elem 1 E ∧ Y = E * X) ∧
    ∀ L : List (Matrix (Fin n) (Fin n) ℝ),
      L.prod * Matrix.fromCols A (1 : Matrix (Fin n) (Fin n) ℝ) = Matrix.fromCols (L.prod * A) L.prod :=
  ⟨elem_iff, fun L => by rw [mul_shema, Matrix.mul_one]⟩

/-- Pomožno: iz [A | I] ~ [I | B] dobimo B kot produkt elementarnih matrik.
pomozno -/
theorem shema_produkt {n : ℕ} (A B : Matrix (Fin n) (Fin n) ℝ)
    (h : Ekv (Matrix.fromCols A (1 : Matrix (Fin n) (Fin n) ℝ)) (Matrix.fromCols 1 B)) :
    ∃ L : List (Matrix (Fin n) (Fin n) ℝ), (∀ E ∈ L, Elem 1 E) ∧ L.prod * A = 1 ∧ B = L.prod ∧ B * A = 1 := by
  obtain ⟨L, hL, h1⟩ := (ekv_iff _ _).mp h
  rw [mul_shema, Matrix.mul_one] at h1
  have h2 : (1 : Matrix (Fin n) (Fin n) ℝ) = L.prod * A := by
    ext i j; exact congrFun (congrFun h1 i) (Sum.inl j)
  have h3 : B = L.prod := by
    ext i j; exact congrFun (congrFun h1 i) (Sum.inr j)
  exact ⟨L, hL, h2.symm, h3, by rw [h3, ← h2]⟩

/-- Naloga 2, drugi korak.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#naloga-2-korak-2
besedilo: »Iz $[I \mid B]$ preberemo $E_k \cdots E_1 A = I$ in $B = E_k \cdots E_1$. Torej $BA = I$.« -/
theorem naloga2_korak2 {n : ℕ} (A B : Matrix (Fin n) (Fin n) ℝ)
    (h : Ekv (Matrix.fromCols A (1 : Matrix (Fin n) (Fin n) ℝ)) (Matrix.fromCols 1 B)) :
    ∃ L : List (Matrix (Fin n) (Fin n) ℝ), (∀ E ∈ L, Elem 1 E) ∧ L.prod * A = 1 ∧ B = L.prod ∧ B * A = 1 :=
  shema_produkt A B h

example := naloga2_korak2 (1 : Matrix (Fin 2) (Fin 2) ℝ) 1 Relation.ReflTransGen.refl

/-- Naloga 2, tretji korak: obrnljivost in inverz produkta v obratnem vrstnem redu.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#naloga-2-korak-3
besedilo: »Vsaka $E_j$ je obrnljiva (njen inverz je elementarna matrika obratne transformacije), zato je obrnljiv tudi produkt $B$, z $B^{-1} = E_1^{-1} \cdots E_k^{-1}$.« -/
theorem naloga2_korak3 {n : ℕ} (L : List (Matrix (Fin n) (Fin n) ℝ)) (hL : ∀ E ∈ L, Elem 1 E) :
    (∀ E ∈ L, IsUnit E ∧ Elem 1 E⁻¹) ∧ IsUnit L.prod ∧ (L.prod)⁻¹ = (L.reverse.map fun E => E⁻¹).prod := by
  refine ⟨fun E hE => ?_, produkt_enota L hL, ?_⟩
  · obtain ⟨F, hF, h1, h2⟩ := elem_enota (hL E hE)
    exact ⟨IsUnit.of_mul_eq_one F h2, by rw [Matrix.inv_eq_right_inv h2]; exact hF⟩
  · clear hL
    induction L with
    | nil => simp
    | cons E L ih => rw [List.prod_cons, Matrix.mul_inv_rev, ih, List.reverse_cons, List.map_append, List.prod_append]; simp

example := naloga2_korak3 ([1] : List (Matrix (Fin 2) (Fin 2) ℝ)) (by
  intro E hE
  rw [List.mem_singleton] at hE
  subst hE
  have := Elem.mnozenje (1 : Matrix (Fin 2) (Fin 2) ℝ) 0 1 one_ne_zero
  rwa [one_smul, Matrix.updateRow_eq_self] at this)

/-- Naloga 2, četrti korak.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#naloga-2-korak-4
besedilo: »Iz $BA = I$ z leve pomnožimo z $B^{-1}$: $A = B^{-1}$. Torej je $AB = B^{-1}B = I$.« -/
theorem naloga2_korak4 {n : ℕ} (A B : Matrix (Fin n) (Fin n) ℝ) (hB : IsUnit B) (h : B * A = 1) :
    A = B⁻¹ ∧ A * B = B⁻¹ * B ∧ B⁻¹ * B = 1 := by
  have h1 : A = B⁻¹ := (Matrix.inv_eq_right_inv h).symm
  exact ⟨h1, by rw [← h1], Matrix.nonsing_inv_mul B ((Matrix.isUnit_iff_isUnit_det B).mp hB)⟩

example := naloga2_korak4 (1 : Matrix (Fin 2) (Fin 2) ℝ) 1 isUnit_one (by simp)

/-- Naloga 2, sklep.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#naloga-2-sklep
besedilo: »$B$ je obojestranski inverz, $B = A^{-1}$. Zato pri Gauss-Jordanu ni treba posebej preverjati, da je $AB = I$« -/
theorem naloga2_sklep {n : ℕ} (A B : Matrix (Fin n) (Fin n) ℝ)
    (h : Ekv (Matrix.fromCols A (1 : Matrix (Fin n) (Fin n) ℝ)) (Matrix.fromCols 1 B)) :
    A * B = 1 ∧ B * A = 1 ∧ B = A⁻¹ := by
  obtain ⟨L, -, -, -, h1⟩ := shema_produkt A B h
  exact ⟨mul_eq_one_comm.mp h1, h1, (Matrix.inv_eq_left_inv h1).symm⟩

example := naloga2_sklep (1 : Matrix (Fin 2) (Fin 2) ℝ) 1 Relation.ReflTransGen.refl

/-! ## Na sliki in bolj natančno -/

/-- Rang 3: vrstice napenjajo ves prostor.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#slika-rang-3
besedilo: »Rang $3$: puščice napenjajo ves prostor« -/
theorem slika_rang_3 (A : Matrix (Fin 3) (Fin 3) ℝ) : A.rank = 3 ↔ Submodule.span ℝ (Set.range A.row) = ⊤ := by
  rw [Matrix.rank_eq_finrank_span_row]
  constructor
  · intro h; exact Submodule.eq_top_of_finrank_eq (by rw [h, Module.finrank_fin_fun])
  · intro h; rw [h, finrank_top, Module.finrank_fin_fun]

/-- Rang 1: vse vrstice so na isti premici.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#slika-rang-1
besedilo: »Rang $1$: vse leže na isti premici, kot pri $a = 1$ v Primeru 3.« -/
theorem slika_rang_1 : (∀ A : Matrix (Fin 3) (Fin 3) ℝ, A.rank = 1 → ∃ w : Fin 3 → ℝ, w ≠ 0 ∧ ∀ i, ∃ c : ℝ, A i = c • w) ∧
    (M 1).rank = 1 ∧ ∀ i, M 1 i = ![1, 1, 1] := by
  refine ⟨fun A h => ?_, rang_M.1, primer3_a1.2.2.2⟩
  rw [Matrix.rank_eq_finrank_span_row] at h
  obtain ⟨⟨w, hw⟩, h0, h1⟩ := finrank_eq_one_iff'.mp h
  refine ⟨w, fun h2 => h0 (Subtype.ext h2), fun i => ?_⟩
  obtain ⟨c, hc⟩ := h1 ⟨A.row i, Submodule.subset_span ⟨i, rfl⟩⟩
  exact ⟨c, (congrArg Subtype.val hc).symm⟩

example := slika_rang_1.1 (M 1) rang_M.1

/-- Vrstični rang je enak stolpčnemu.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#vrsticni-stolpcni
besedilo: »Vrstični rang matrike je enak stolpčnemu.« -/
theorem vrsticni_stolpcni {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) :
    Module.finrank ℝ (Submodule.span ℝ (Set.range A.row)) = Module.finrank ℝ (Submodule.span ℝ (Set.range A.col)) :=
  (rang_transponirane A).1

/-- Dokaz: razcep A = CW.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#vrsticni-stolpcni-dokaz
besedilo: »Naj bo vrstični rang $r$ in naj vrstice $\vec{w}_1, \ldots, \vec{w}_r$ tvorijo bazo vrstičnega prostora. Vsaka vrstica $A$ je njihova kombinacija, zato je $A = CW$, kjer ima $C$ dimenzije $m \times r$ in $W$ (vrstice $\vec{w}_i$) dimenzije $r \times n$. Vsak stolpec $A$ je torej kombinacija $r$ stolpcev matrike $C$. Stolpčni rang je zato največ $r$. Isti sklep za $A^T$ da obratno neenakost.« -/
theorem vrsticni_stolpcni_dokaz {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (r : ℕ)
    (hr : r = Module.finrank ℝ (Submodule.span ℝ (Set.range A.row))) :
    (∃ (C : Matrix (Fin m) (Fin r) ℝ) (W : Matrix (Fin r) (Fin n) ℝ), A = C * W ∧ LinearIndependent ℝ W.row ∧
      Submodule.span ℝ (Set.range W.row) = Submodule.span ℝ (Set.range A.row) ∧
      ∀ j, A.col j = ∑ i, W i j • C.col i) ∧
    Module.finrank ℝ (Submodule.span ℝ (Set.range A.col)) ≤ r ∧
    r ≤ Module.finrank ℝ (Submodule.span ℝ (Set.range A.col)) := by
  refine ⟨?_, (hr.trans (rang_transponirane A).1).ge, (hr.trans (rang_transponirane A).1).le⟩
  let b := Module.finBasisOfFinrankEq ℝ (Submodule.span ℝ (Set.range A.row)) hr.symm
  let W : Matrix (Fin r) (Fin n) ℝ := Matrix.of fun i => (b i : Fin n → ℝ)
  let C : Matrix (Fin m) (Fin r) ℝ := Matrix.of fun i k => b.repr ⟨A.row i, Submodule.subset_span ⟨i, rfl⟩⟩ k
  have hA : A = C * W := by
    ext i j
    have h1 := congrArg Subtype.val (b.sum_repr ⟨A.row i, Submodule.subset_span ⟨i, rfl⟩⟩)
    have h2 := congrFun h1 j
    simp only [AddSubmonoidClass.coe_finsetSum, Submodule.coe_smul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul] at h2
    rw [Matrix.mul_apply]
    exact h2.symm
  have hW : W.row = fun i => (b i : Fin n → ℝ) := rfl
  refine ⟨C, W, hA, ?_, ?_, fun j => ?_⟩
  · rw [hW]; exact b.linearIndependent.map' (Submodule.subtype _) (Submodule.ker_subtype _)
  · have h3 : Set.range W.row = (Submodule.subtype _) '' Set.range b := by
      rw [hW, ← Set.range_comp]; rfl
    rw [h3, Submodule.span_image, b.span_eq, Submodule.map_top, Submodule.range_subtype]
  · ext i
    have h4 := congrFun (congrFun hA i) j
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Matrix.col]
    rw [Matrix.transpose_apply, h4, Matrix.mul_apply]
    exact Finset.sum_congr rfl fun k _ => mul_comm _ _

example := vrsticni_stolpcni_dokaz (1 : Matrix (Fin 2) (Fin 2) ℝ) _ rfl

/-- Razširjena matrika [A | b]. -/
def raz {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) : Matrix (Fin m) (Fin (n + 1)) ℝ :=
  Matrix.of fun i => Fin.snoc (α := fun _ => ℝ) (A i) (b i)

/-- Pomožno: stolpci razširjene matrike.
pomozno -/
theorem raz_col {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) :
    Set.range (raz A b).col = insert b (Set.range A.col) := by
  ext v
  simp only [Set.mem_range, Set.mem_insert_iff, Fin.exists_fin_succ']
  have h1 : ∀ j : Fin n, (raz A b).col j.castSucc = A.col j := by
    intro j; ext i; simp [raz, Matrix.col]
  have h2 : (raz A b).col (Fin.last n) = b := by ext i; simp [raz, Matrix.col]
  simp only [h1, h2]
  rw [or_comm, eq_comm (a := b)]

/-- Kronecker-Capelli in število prostih neznank (razsežnost prostora rešitev homogenega sistema).
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#kronecker-capelli
besedilo: »sistem $A\vec{x} = \vec{b}$ je rešljiv natanko tedaj, ko je $\operatorname{rang} A = \operatorname{rang}[A \mid \vec{b}]$. Število prostih neznank je $n - \operatorname{rang} A$.« -/
theorem kronecker_capelli {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) :
    ((∃ x, A *ᵥ x = b) ↔ A.rank = (raz A b).rank) ∧
      Module.finrank ℝ (LinearMap.ker A.mulVecLin) = n - A.rank := by
  constructor
  · have h0 : (∃ x, A *ᵥ x = b) ↔ b ∈ Submodule.span ℝ (Set.range A.col) := by
      rw [← Matrix.range_mulVecLin]; rfl
    rw [h0, Matrix.rank_eq_finrank_span_cols, Matrix.rank_eq_finrank_span_cols, raz_col]
    constructor
    · intro h; rw [Submodule.span_insert_eq_span h]
    · intro h
      have := Submodule.eq_of_le_of_finrank_eq (Submodule.span_mono (Set.subset_insert b (Set.range A.col))) h
      rw [this]; exact Submodule.subset_span (Set.mem_insert _ _)
  · have := LinearMap.finrank_range_add_finrank_ker A.mulVecLin
    rw [Module.finrank_fin_fun] at this
    have h2 : A.rank = Module.finrank ℝ (LinearMap.range A.mulVecLin) := rfl
    omega

/-! ## Preveri se -/

/-- Kviz 1: rang matrike 4 × 6.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#kviz-4-6
besedilo: »$\operatorname{rang} A \le \min(4, 6) = 4$.« -/
theorem kviz_4_6 (A : Matrix (Fin 4) (Fin 6) ℝ) : A.rank ≤ min 4 6 ∧ min 4 6 = 4 := ⟨(rang_meje A).2, rfl⟩

/-- Kviz 1: ničelna matrika.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#kviz-nicelna
besedilo: »ničelna matrika $4 \times 6$ ima rang $0$« -/
theorem kviz_nicelna : (0 : Matrix (Fin 4) (Fin 6) ℝ).rank = 0 := Matrix.rank_zero

/-- Matrika iz kviza 2. -/
def K : Matrix (Fin 3) (Fin 2) ℝ := !![1, 2; 2, 4; 3, 6]

/-- Kviz 2: vrstice so večkratniki prve.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#kviz-veckratniki
besedilo: »Ni enakih vrstic, a vse so večkratniki prve: $V_2 = 2V_1$, $V_3 = 3V_1$.« -/
theorem kviz_veckratniki : (∀ i j, i ≠ j → K i ≠ K j) ∧ K 1 = (2 : ℝ) • K 0 ∧ K 2 = (3 : ℝ) • K 0 := by
  refine ⟨fun i j h he => ?_, ?_, ?_⟩
  · have := congrFun he 0
    fin_cases i <;> fin_cases j <;> first | exact absurd rfl h | norm_num [K] at this
  · ext j; fin_cases j <;> norm_num [K]
  · ext j; fin_cases j <;> norm_num [K]

example := kviz_veckratniki.1 0 1 (by decide)

/-- Kviz 2: po dveh transformacijah ostane ena neničelna vrstica, rang je 1.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#kviz-rang-1
besedilo: »Po $V_2 \leftarrow V_2 - 2V_1$ in $V_3 \leftarrow V_3 - 3V_1$ ostane ena neničelna vrstica.« -/
theorem kviz_rang_1 : K 1 - (2 : ℝ) • K 0 = 0 ∧ K 2 - (3 : ℝ) • K 0 = 0 ∧ K 0 ≠ 0 ∧ K.rank = 1 := by
  refine ⟨by rw [kviz_veckratniki.2.1, sub_self], by rw [kviz_veckratniki.2.2, sub_self], fun h => ?_, ?_⟩
  · have := congrFun h 0; norm_num [K] at this
  · have h : K = (!![1; 2; 3] : Matrix (Fin 3) (Fin 1) ℝ) * !![1, (2 : ℝ)] := by
      ext i j; fin_cases i <;> fin_cases j <;> norm_num [K, Matrix.mul_apply]
    rw [h]
    refine rang_razcep _ _ !![1, 0, 0] !![1; 0] ?_ ?_ <;>
      ext i j <;> fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_succ]

/-- Kviz 2: rang 0 ima le ničelna matrika.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#kviz-rang-0
besedilo: »Rang $0$ ima le ničelna matrika.« -/
theorem kviz_rang_0 {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) : A.rank = 0 ↔ A = 0 := by
  constructor
  · intro h
    rw [Matrix.rank_eq_finrank_span_row, Submodule.finrank_eq_zero, Submodule.span_eq_bot] at h
    ext i j; exact congrFun (h _ ⟨i, rfl⟩) j
  · rintro rfl; exact Matrix.rank_zero

/-- Kviz 3: leva stran.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#kviz-leva
besedilo: »$7 - 3 \cdot 2 = 1$, leva stran je prav.« -/
theorem kviz_leva : (7 - 3 * 2 : ℝ) = 1 := by norm_num

/-- Kviz 3: pravilna vrstica in inverz.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#kviz-inverz
besedilo: »Transformacija velja za celo vrstico; pravilno je $(0, 1 \mid -3, 1)$, na koncu pa $A^{-1} = \begin{pmatrix} 7 & -2 \\ -3 & 1 \end{pmatrix}$.« -/
theorem kviz_inverz : ![3, 7, 0, 1] - (3 : ℝ) • ![1, 2, 1, 0] = ![0, 1, -3, (1 : ℝ)] ∧
    (!![1, 2; 3, 7] : Matrix (Fin 2) (Fin 2) ℝ)⁻¹ = !![7, -2; -3, 1] := by
  refine ⟨?_, Matrix.inv_eq_right_inv ?_⟩
  · ext j; fin_cases j <;> norm_num
  · ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_two]

/-- Kviz 4: 25 determinant reda 4.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#kviz-25
besedilo: »$25$ determinant reda $4$ in še $\det A$« -/
theorem kviz_25 : Fintype.card (Fin 5 × Fin 5) = 25 ∧ 5 - 1 = 4 := ⟨by simp, rfl⟩

/-- Kviz 4: število množenj in determinant.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#kviz-stevila
besedilo: »Pri $n = 5$ je eliminacija okoli $125$ množenj, prirejenka pa zahteva $26$ determinant.« -/
theorem kviz_stevila : 5 ^ 3 = 125 ∧ Fintype.card (Fin 5 × Fin 5) + 1 = 26 := ⟨by norm_num, by simp⟩

/-- Pomožno: komponenta vsote stolpcev.
pomozno -/
theorem vsota_i {n : ℕ} (G : Matrix (Fin n) (Fin n) ℝ) (i : Fin n) : (∑ j, G.col j) i = ∑ j, G i j := by
  rw [Finset.sum_apply]; rfl

/-- Pomožno: vsota stolpcev je G·(1, …, 1).
pomozno -/
theorem vsota_stolpcev {n : ℕ} (G : Matrix (Fin n) (Fin n) ℝ) (h : ∑ j, G.col j = 0) : G *ᵥ 1 = 0 := by
  rw [← h]; ext i; rw [vsota_i]; simp [Matrix.mulVec, dotProduct]

/-- Kviz 5: ničelna vsota stolpcev pomeni odvisne stolpce.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#kviz-odvisni
besedilo: »vsota stolpcev je ničeln vektor, stolpci so odvisni.« -/
theorem kviz_odvisni {n : ℕ} (hn : 0 < n) (G : Matrix (Fin n) (Fin n) ℝ) (h : ∀ i, ∑ j, G i j = 0) :
    ∑ j, G.col j = 0 ∧ ¬ LinearIndependent ℝ G.col := by
  have h1 : ∑ j, G.col j = 0 := by ext i; rw [vsota_i]; exact h i
  refine ⟨h1, fun hl => ?_⟩
  have := Fintype.linearIndependent_iff.mp hl (fun _ => 1) (by simpa using h1) ⟨0, hn⟩
  exact one_ne_zero this

example := kviz_odvisni (n := 2) (hn := two_pos) (G := !![1, -1; -1, 1]) (h := by intro i; fin_cases i <;> simp)

/-- Kviz 5: rang je manjši od n.
trditev: UNI-UPFAMNIT-ALG1/rang-in-inverzna-matrika#kviz-rang-n
besedilo: »Ker je vsota stolpcev ničelna, je $\operatorname{rang} G < n$.« -/
theorem kviz_rang_n {n : ℕ} (hn : 0 < n) (G : Matrix (Fin n) (Fin n) ℝ) (h : ∑ j, G.col j = 0) : G.rank < n := by
  refine lt_of_le_of_ne G.rank_le_width fun h1 => (poln_rang G).1.mp h1 ?_
  refine Matrix.exists_mulVec_eq_zero_iff.mp ⟨1, fun h0 => ?_, vsota_stolpcev G h⟩
  exact one_ne_zero (congrFun h0 ⟨0, hn⟩)

example := kviz_rang_n (n := 2) (hn := two_pos) (G := !![1, -1; -1, 1]) (h := by ext i; rw [vsota_i]; fin_cases i <;> simp)

end Evklid.Lekcije.UNI_UPFAMNIT_ALG1.RangInInverznaMatrika
