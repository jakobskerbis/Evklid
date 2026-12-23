/-
vir: content/lessons/UNI-ULFKKT-MAT/sistemi-linearnih-enacb.md
sha256: 7ccde93a8d0b9c21b7798514b0dd943091586b0ae1fdff0e5884268bdf34d0c3
Model: matrika sistema je `Matrix (Fin m) (Fin n) ℝ`, sistem je `A *ᵥ x = b`, razširjena matrika `raz A b` ima za
zadnji stolpec b. Rang je Mathlibov `Matrix.rank` (razsežnost prostora stolpcev, enaka razsežnosti prostora vrstic).
»n − r prostih parametrov« pomeni: rešitve so natanko x_p + t₁v₁ + … z n − r linearno neodvisnimi vektorji vᵢ.
»Prosti parametri« so zato razsežnost jedra; katere neznanke so proste in katere vezane, izrek ne pove. Vrstične operacije so množenje
z leve z obrnljivo matriko E (det E ≠ 0), pivoti pa vodilni (prvi neničelni) elementi vrstic stopničaste oblike E · [A | b].
Enote (g, deleži v %) so izpuščene.
Ni v Leanu: Gaussova eliminacija kot algoritem in obstoj stopničaste oblike za poljubno matriko (dokazana je za primera 2 in 3 ter izpitno
nalogo 1), da je rang enak številu neničelnih vrstic (pivotov) poljubne stopničaste oblike (za primere je rang izračunan posebej), pravilo »vezane neznanke = stolpci s pivoti«, PA = LU; sovpadajoči premici (oba ranga 1, en prost parameter); da se pri
a = 2, b ≠ 3 vsak par ravnin iz Primera 3 seka v premici (dokazano je le, da skupne točke ni); opisi operacij, numerični nasveti (pivotiranje, slaba pogojenost), spektrofotometrija kot opis, risbe premic in ravnin,
vrstice, ki naštevajo, kaj znati za izpit.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_MAT.SistemiLinearnihEnacb

open Matrix

/-- Razširjena matrika [A | b]: matriki A dodamo zadnji stolpec b. -/
def raz {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) : Matrix (Fin m) (Fin (n + 1)) ℝ :=
  Matrix.of fun i => Fin.snoc (α := fun _ => ℝ) (A i) (b i)

/-! ## Splošna teorija -/

/-- Pomožno: rešljivost pomeni, da je b v linearni ogrinjači stolpcev.
pomozno -/
theorem resljiv_span {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) :
    (∃ x, A *ᵥ x = b) ↔ b ∈ Submodule.span ℝ (Set.range A.col) := by
  rw [← Matrix.range_mulVecLin]; rfl

/-- Pomožno: stolpci razširjene matrike so stolpci A in b.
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

/-- Pomožno: rang razširjene matrike je rang A, če je sistem rešljiv, sicer rang A + 1.
pomozno -/
theorem rang_raz {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) :
    ((∃ x, A *ᵥ x = b) → (raz A b).rank = A.rank) ∧ ((¬ ∃ x, A *ᵥ x = b) → (raz A b).rank = A.rank + 1) := by
  rw [resljiv_span, Matrix.rank_eq_finrank_span_cols, Matrix.rank_eq_finrank_span_cols, raz_col]
  constructor
  · intro h
    rw [Submodule.span_insert_eq_span h]
  · intro h
    apply le_antisymm
    · rw [Submodule.span_insert, add_comm]
      refine (Submodule.finrank_add_le_finrank_add_finrank _ _).trans (Nat.add_le_add_right ?_ _)
      simpa using finrank_span_le_card (R := ℝ) ({b} : Set (Fin m → ℝ))
    · refine Submodule.finrank_lt_finrank_of_lt (lt_of_le_of_ne (Submodule.span_mono (Set.subset_insert _ _)) ?_)
      intro e
      exact h (e ▸ Submodule.subset_span (Set.mem_insert _ _))

/-- Pomožno: jedro ima razsežnost n − rang A.
pomozno -/
theorem dim_jedra {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) :
    A.rank + Module.finrank ℝ (LinearMap.ker A.mulVecLin) = n := by
  have := LinearMap.finrank_range_add_finrank_ker A.mulVecLin
  rwa [Module.finrank_fin_fun] at this

/-- Zapis sistema in homogeni sistem.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#zapis
besedilo: »Sistem je **homogen**, če je $\vec{b} = \vec{0}$; tak sistem ima vedno vsaj trivialno rešitev $\vec{x} = \vec{0}$.« -/
theorem zapis {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) :
    (∀ (x : Fin n → ℝ) (b : Fin m → ℝ), A *ᵥ x = b ↔ ∀ i, ∑ j, A i j * x j = b i) ∧ A *ᵥ (0 : Fin n → ℝ) = 0 :=
  ⟨fun _ _ => funext_iff, Matrix.mulVec_zero A⟩

/-- Elementarne vrstične operacije ohranijo množico rešitev.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#vrsticne-operacije
besedilo: »Elementarne vrstične operacije (zamenjava, množenje z $\lambda \neq 0$, prištevanje večkratnika) ne spremenijo rešitev.« -/
theorem vrsticne_operacije {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) (x : Fin n → ℝ) :
    (∀ i j, A.submatrix (Equiv.swap i j) id *ᵥ x = b ∘ Equiv.swap i j ↔ A *ᵥ x = b) ∧
    (∀ i (l : ℝ), l ≠ 0 → (A.updateRow i (l • A i) *ᵥ x = Function.update b i (l * b i) ↔ A *ᵥ x = b)) ∧
    (∀ i j (u : ℝ), i ≠ j →
      (A.updateRow i (A i + u • A j) *ᵥ x = Function.update b i (b i + u * b j) ↔ A *ᵥ x = b)) := by
  have key : ∀ (i : Fin m) (v : Fin n → ℝ) (c : ℝ), A.updateRow i v *ᵥ x = Function.update b i c ↔
      v ⬝ᵥ x = c ∧ ∀ k, k ≠ i → A k ⬝ᵥ x = b k := by
    intro i v c
    rw [funext_iff]
    constructor
    · intro h
      refine ⟨by simpa [Matrix.mulVec] using h i, fun k hk => ?_⟩
      have := h k
      simpa [Matrix.mulVec, Matrix.updateRow_ne hk, Function.update_of_ne hk] using this
    · rintro ⟨h1, h2⟩ k
      rcases eq_or_ne k i with rfl | hk
      · simpa [Matrix.mulVec] using h1
      · simpa [Matrix.mulVec, Matrix.updateRow_ne hk, Function.update_of_ne hk] using h2 k hk
  have base : A *ᵥ x = b ↔ ∀ k, A k ⬝ᵥ x = b k := funext_iff
  refine ⟨fun i j => ?_, fun i l hl => ?_, fun i j u hij => ?_⟩
  · rw [base]
    constructor
    · intro h k
      have h1 : A (Equiv.swap i j (Equiv.swap i j k)) ⬝ᵥ x = b (Equiv.swap i j (Equiv.swap i j k)) :=
        congrFun h (Equiv.swap i j k)
      rwa [Equiv.swap_apply_self] at h1
    · intro h; funext k; exact h (Equiv.swap i j k)
  · rw [key, base]
    constructor
    · rintro ⟨h1, h2⟩ k
      rcases eq_or_ne k i with rfl | hk
      · rw [smul_dotProduct, smul_eq_mul] at h1; exact mul_left_cancel₀ hl h1
      · exact h2 k hk
    · intro h
      exact ⟨by rw [smul_dotProduct, h i, smul_eq_mul], fun k _ => h k⟩
  · rw [key, base]
    constructor
    · rintro ⟨h1, h2⟩ k
      rcases eq_or_ne k i with rfl | hk
      · rw [add_dotProduct, smul_dotProduct, h2 j hij.symm, smul_eq_mul] at h1; linarith
      · exact h2 k hk
    · intro h
      exact ⟨by rw [add_dotProduct, smul_dotProduct, h i, h j, smul_eq_mul], fun k _ => h k⟩

example := (vrsticne_operacije (1 : Matrix (Fin 2) (Fin 2) ℝ) 0 0).2.1 0 2 (by norm_num)
example := (vrsticne_operacije (1 : Matrix (Fin 2) (Fin 2) ℝ) 0 0).2.2 0 1 5 (by decide)

/-- Dokaz izreka o vrstičnih operacijah: nova vrstica velja, z obratno operacijo pa velja tudi obratno.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#pristevanje-dokaz
besedilo: »Pri operaciji $V_i + \mu V_j$ velja $(\vec{a}_i + \mu \vec{a}_j)\cdot\vec{x} = b_i + \mu b_j$, ker je $\vec{a}_i\cdot\vec{x} = b_i$ in $\vec{a}_j\cdot\vec{x} = b_j$« -/
theorem pristevanje_dokaz {n : ℕ} (ai aj x : Fin n → ℝ) (bi bj u : ℝ) (hi : ai ⬝ᵥ x = bi) (hj : aj ⬝ᵥ x = bj) :
    (ai + u • aj) ⬝ᵥ x = bi + u * bj := by
  rw [add_dotProduct, smul_dotProduct, hi, hj, smul_eq_mul]

example := pristevanje_dokaz (fun _ : Fin 2 => 0) (fun _ => 0) (fun _ => 0) 0 0 1 (by simp) (by simp)

/-- Pomožno: rang je največja moč linearno neodvisne podmnožice stolpcev.
pomozno -/
theorem rang_stolpci {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) :
    IsGreatest {k | ∃ s : Finset (Fin n), s.card = k ∧ LinearIndependent ℝ fun j : s => A.col j} A.rank := by
  constructor
  · obtain ⟨κ, a, ha, hs, hl⟩ := exists_linearIndependent' ℝ A.col
    have : Fintype κ := Fintype.ofInjective a ha
    refine ⟨Finset.univ.map ⟨a, ha⟩, ?_, ?_⟩
    · rw [Finset.card_map, Finset.card_univ, rank_eq_finrank_span_cols, ← hs, finrank_span_eq_card hl]
    · have e : ∀ j : (Finset.univ.map ⟨a, ha⟩ : Finset (Fin n)), ∃ k, a k = j := fun ⟨j, hj⟩ => by simpa using hj
      choose g hg using e
      have hi : Function.Injective g := fun i j h => Subtype.ext (by rw [← hg i, ← hg j, h])
      have := hl.comp g hi
      simpa [Function.comp_def, hg] using this
  · rintro k ⟨s, rfl, hl⟩
    rw [rank_eq_finrank_span_cols, ← Fintype.card_coe, ← finrank_span_eq_card hl]
    exact Submodule.finrank_mono (Submodule.span_mono (Set.range_comp_subset_range _ _))

/-- Rang je največje število linearno neodvisnih vrstic in hkrati stolpcev; množenje z obrnljivo matriko z leve (vrstične operacije) ga ne spremeni.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#rang-vrsticne
besedilo: »**Rang** matrike $A$, $\operatorname{rang} A$, je največje število linearno neodvisnih vrstic matrike $A$; enako je največjemu številu linearno neodvisnih stolpcev. Vrstične operacije ranga ne spremenijo« -/
theorem rang_vrsticne {m n : ℕ} (E : Matrix (Fin m) (Fin m) ℝ) (A : Matrix (Fin m) (Fin n) ℝ) :
    (E.det ≠ 0 → (E * A).rank = A.rank) ∧ A.rank = Module.finrank ℝ (Submodule.span ℝ (Set.range A.row)) ∧
    A.rank = Module.finrank ℝ (Submodule.span ℝ (Set.range A.col)) ∧
    IsGreatest {k | ∃ s : Finset (Fin m), s.card = k ∧ LinearIndependent ℝ fun i : s => A.row i} A.rank ∧
    IsGreatest {k | ∃ s : Finset (Fin n), s.card = k ∧ LinearIndependent ℝ fun j : s => A.col j} A.rank :=
  ⟨fun h => rank_mul_eq_right_of_isUnit_det E A (isUnit_iff_ne_zero.2 h), rank_eq_finrank_span_row A, rank_eq_finrank_span_cols A,
    by have := rang_stolpci Aᵀ; rwa [rank_transpose] at this, rang_stolpci A⟩

example := (rang_vrsticne (!![1, 0; -2, 1]) (!![1, 2; 2, 4])).1 (by simp)

/-- Pomožno: homogeni sistem ima netrivialno rešitev natanko tedaj, ko je rang manjši od n.
pomozno -/
theorem netrivialna {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) : (∃ x, x ≠ 0 ∧ A *ᵥ x = 0) ↔ A.rank < n := by
  have hd := dim_jedra A
  have h : LinearMap.ker A.mulVecLin ≠ ⊥ ↔ 0 < Module.finrank ℝ (LinearMap.ker A.mulVecLin) := by
    rw [Nat.pos_iff_ne_zero, ne_eq, ne_eq, Submodule.finrank_eq_zero]
  have h2 : (∃ x, x ≠ 0 ∧ A *ᵥ x = 0) ↔ LinearMap.ker A.mulVecLin ≠ ⊥ := by
    rw [Submodule.ne_bot_iff]
    exact ⟨fun ⟨x, h0, h1⟩ => ⟨x, h1, h0⟩, fun ⟨x, h1, h0⟩ => ⟨x, h0, h1⟩⟩
  rw [h2, h]; omega

/-- Rang: omejitev z velikostjo, polni rang kvadratne matrike.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#rang
besedilo: »Velja $\operatorname{rang} A \le \min(m, n)$. Za kvadratno matriko reda $n$ je $\operatorname{rang} A = n$ natanko tedaj, ko je $\det A \neq 0$.« -/
theorem rang {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (B : Matrix (Fin n) (Fin n) ℝ) :
    A.rank ≤ min m n ∧ (B.rank = n ↔ B.det ≠ 0) := by
  refine ⟨le_min A.rank_le_height A.rank_le_width, ?_⟩
  have h1 := netrivialna B
  have h2 := Matrix.exists_mulVec_eq_zero_iff (M := B)
  have h3 := B.rank_le_width
  rw [ne_eq, ← h2, h1]; omega

/-- Pomožno: struktura množice rešitev z n − r prostimi parametri.
pomozno -/
theorem parametri {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) (h : ∃ x, A *ᵥ x = b) :
    ∃ (p : Fin n → ℝ) (v : Fin (n - A.rank) → Fin n → ℝ), LinearIndependent ℝ v ∧
      ∀ x, A *ᵥ x = b ↔ ∃ t : Fin (n - A.rank) → ℝ, x = p + ∑ i, t i • v i := by
  obtain ⟨p, hp⟩ := h
  have hd := dim_jedra A
  have hf : Module.finrank ℝ (LinearMap.ker A.mulVecLin) = n - A.rank := by omega
  let B := Module.finBasisOfFinrankEq ℝ (LinearMap.ker A.mulVecLin) hf
  refine ⟨p, fun i => (B i : Fin n → ℝ), ?_, fun x => ⟨fun hx => ?_, ?_⟩⟩
  · exact B.linearIndependent.map' (Submodule.subtype _) (Submodule.ker_subtype _)
  · have hk : x - p ∈ LinearMap.ker A.mulVecLin := by
      rw [LinearMap.mem_ker, Matrix.mulVecLin_apply, Matrix.mulVec_sub, hx, hp, sub_self]
    refine ⟨fun i => B.repr ⟨x - p, hk⟩ i, ?_⟩
    have := congrArg (Submodule.subtype _) (B.sum_repr ⟨x - p, hk⟩)
    simp only [map_sum, map_smul, Submodule.subtype_apply] at this
    rw [this]; abel
  · rintro ⟨t, rfl⟩
    have hk : ∑ i, t i • (B i : Fin n → ℝ) ∈ LinearMap.ker A.mulVecLin :=
      Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (B i).2
    rw [LinearMap.mem_ker, Matrix.mulVecLin_apply] at hk
    rw [Matrix.mulVec_add, hp, hk, add_zero]

/-- Kronecker-Capellijev izrek z vsemi primeri.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#kronecker-capelli
besedilo: »Naj bo $A$ matrika velikosti $m \times n$, $\vec{b} \in \mathbb{R}^m$ in $r = \operatorname{rang} A$. Sistem $A\vec{x} = \vec{b}$ je rešljiv natanko tedaj, ko je $\operatorname{rang}[A \mid \vec{b}] = \operatorname{rang} A$. Če je rešljiv, ima pri $r = n$ natanko eno rešitev, pri $r < n$ pa neskončno rešitev z $n - r$ prostimi parametri.« -/
theorem kronecker_capelli {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) :
    ((∃ x, A *ᵥ x = b) ↔ (raz A b).rank = A.rank) ∧
    ((raz A b).rank = A.rank → A.rank = n → ∃! x, A *ᵥ x = b) ∧
    ((raz A b).rank = A.rank → A.rank < n → {x | A *ᵥ x = b}.Infinite ∧
      ∃ (p : Fin n → ℝ) (v : Fin (n - A.rank) → Fin n → ℝ), LinearIndependent ℝ v ∧
        ∀ x, A *ᵥ x = b ↔ ∃ t : Fin (n - A.rank) → ℝ, x = p + ∑ i, t i • v i) := by
  have h0 : (∃ x, A *ᵥ x = b) ↔ (raz A b).rank = A.rank := by
    refine ⟨(rang_raz A b).1, fun h => ?_⟩
    by_contra hn
    have := (rang_raz A b).2 hn
    omega
  refine ⟨h0, fun h hr => ?_, fun h hr => ⟨?_, parametri A b (h0.mpr h)⟩⟩
  · obtain ⟨p, hp⟩ := h0.mpr h
    refine ⟨p, hp, fun y hy => ?_⟩
    by_contra hne
    have := (netrivialna A).mp ⟨y - p, sub_ne_zero.mpr hne, by
      rw [Matrix.mulVec_sub, show A *ᵥ y = b from hy, show A *ᵥ p = b from hp, sub_self]⟩
    omega
  · obtain ⟨p, hp⟩ := h0.mpr h
    obtain ⟨z, hz, hAz⟩ := (netrivialna A).mpr hr
    refine Set.infinite_of_injective_forall_mem (f := fun t : ℝ => p + t • z) ?_ fun t => ?_
    · intro s t hst
      have : s • z = t • z := add_left_cancel hst
      exact smul_left_injective ℝ hz this
    · change A *ᵥ (p + t • z) = b
      rw [Matrix.mulVec_add, Matrix.mulVec_smul, hAz, smul_zero, add_zero, hp]

/-- Pomožno: priča za sistema z rangom n in rangom < n.
pomozno -/
theorem raz_nicla {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) : (raz A 0).rank = A.rank :=
  (rang_raz A 0).1 ⟨0, Matrix.mulVec_zero A⟩

/-- Pomožno: rang enotske matrike.
pomozno -/
theorem rang_enotske : (1 : Matrix (Fin 2) (Fin 2) ℝ).rank = 2 := by simp

example := (kronecker_capelli (1 : Matrix (Fin 2) (Fin 2) ℝ) 0).2.1 (raz_nicla 1) rang_enotske
example := (kronecker_capelli (0 : Matrix (Fin 2) (Fin 2) ℝ) 0).2.2 (raz_nicla 0) (by simp)

/-- Dokaz: Ax je linearna kombinacija stolpcev; dodani stolpec ne poveča ranga natanko tedaj, ko je b kombinacija.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#dokaz-kc
besedilo: »Ker je $A\vec{x} = x_1\vec{s}_1 + \dots + x_n\vec{s}_n$, je sistem rešljiv natanko tedaj, ko je $\vec{b}$ linearna kombinacija stolpcev $A$. To pa velja natanko tedaj, ko dodani stolpec $\vec{b}$ ne poveča največjega števila linearno neodvisnih stolpcev, torej ko je $\operatorname{rang}[A \mid \vec{b}] = \operatorname{rang} A$.« -/
theorem dokaz_kc {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) :
    (∀ x, A *ᵥ x = ∑ j, x j • A.col j) ∧
      ((∃ x, A *ᵥ x = b) ↔ b ∈ Submodule.span ℝ (Set.range A.col)) ∧
      (b ∈ Submodule.span ℝ (Set.range A.col) ↔ (raz A b).rank = A.rank) := by
  refine ⟨fun x => ?_, resljiv_span A b, (resljiv_span A b).symm.trans (kronecker_capelli A b).1⟩
  ext i
  simp [Matrix.mulVec, dotProduct, Matrix.col, Finset.sum_apply, mul_comm]

/-- Protisloven sistem: če je rang razširjene matrike večji, sistem ni rešljiv (kombinacija vrstic z 0 = c ≠ 0 je v `kviz_protislovje`).
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#protisloven
besedilo: »Če je $\operatorname{rang}[A \mid \vec{b}] > \operatorname{rang} A$, sistem **ni rešljiv** (protisloven).« -/
theorem protisloven {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) (h : (raz A b).rank > A.rank) :
    ¬ ∃ x, A *ᵥ x = b := fun hx => by
  have := (kronecker_capelli A b).1.mp hx
  omega

/-- Pomožno: 0 · x = 1 nima rešitve.
pomozno -/
theorem prica_protisloven : (raz (0 : Matrix (Fin 1) (Fin 1) ℝ) 1).rank > (0 : Matrix (Fin 1) (Fin 1) ℝ).rank := by
  rw [(rang_raz (0 : Matrix (Fin 1) (Fin 1) ℝ) 1).2 (by
    rintro ⟨x, hx⟩; have := congrFun hx 0; simp at this)]
  omega

example := protisloven (0 : Matrix (Fin 1) (Fin 1) ℝ) 1 prica_protisloven

/-- Natanko ena rešitev.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#ena-resitev
besedilo: »Če je $\operatorname{rang}[A \mid \vec{b}] = \operatorname{rang} A = n$, ima sistem **natanko eno rešitev**.« -/
theorem ena_resitev {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) :
    ((raz A b).rank = A.rank ∧ A.rank = n) ↔ ∃! x, A *ᵥ x = b := by
  refine ⟨fun h => (kronecker_capelli A b).2.1 h.1 h.2, fun h => ?_⟩
  have h1 := (kronecker_capelli A b).1.mp h.exists
  refine ⟨h1, ?_⟩
  by_contra hne
  have hlt : A.rank < n := lt_of_le_of_ne A.rank_le_width hne
  refine ((kronecker_capelli A b).2.2 h1 hlt).1 ?_
  obtain ⟨p, -, hp⟩ := h
  exact (Set.finite_singleton p).subset fun y hy => hp y hy

/-- Neskončno rešitev z n − r parametri.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#neskoncno-resitev
besedilo: »Če je $\operatorname{rang}[A \mid \vec{b}] = \operatorname{rang} A = r < n$, ima sistem **neskončno rešitev**, ki so odvisne od $n - r$ prostih parametrov.« -/
theorem neskoncno_resitev {m n r : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ)
    (h : (raz A b).rank = A.rank) (hr : A.rank = r) (hn : r < n) : {x | A *ᵥ x = b}.Infinite ∧
      ∃ (p : Fin n → ℝ) (v : Fin (n - r) → Fin n → ℝ), LinearIndependent ℝ v ∧
        ∀ x, A *ᵥ x = b ↔ ∃ t : Fin (n - r) → ℝ, x = p + ∑ i, t i • v i := by
  subst hr; exact (kronecker_capelli A b).2.2 h hn

example := neskoncno_resitev (0 : Matrix (Fin 2) (Fin 2) ℝ) 0 (raz_nicla 0) Matrix.rank_zero (by norm_num)

/-- Zgradba množice rešitev in netrivialne rešitve homogenega sistema.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#zgradba
besedilo: »Potem je $\vec{x}$ rešitev natanko tedaj, ko je $\vec{x} = \vec{x}_p + \vec{x}_h$, kjer je $\vec{x}_h$ rešitev homogenega sistema $A\vec{x} = \vec{0}$. *Dokaz:* $A(\vec{x} - \vec{x}_p) = \vec{b} - \vec{b} = \vec{0}$ in obratno $A(\vec{x}_p + \vec{x}_h) = \vec{b} + \vec{0} = \vec{b}$. $\square$ Homogen sistem ima netrivialne rešitve natanko tedaj, ko je $\operatorname{rang} A < n$; to velja vedno, kadar je enačb manj kot neznank ($r \le m < n$).« -/
theorem zgradba {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) (p : Fin n → ℝ) (hp : A *ᵥ p = b) :
    (∀ x, A *ᵥ x = b ↔ ∃ z, A *ᵥ z = 0 ∧ x = p + z) ∧ (∀ x, A *ᵥ x = b → A *ᵥ (x - p) = 0) ∧
      (∀ z, A *ᵥ z = 0 → A *ᵥ (p + z) = b) ∧ ((∃ x, x ≠ 0 ∧ A *ᵥ x = 0) ↔ A.rank < n) ∧
      (m < n → ∃ x, x ≠ 0 ∧ A *ᵥ x = 0) := by
  have h1 : ∀ x, A *ᵥ x = b → A *ᵥ (x - p) = 0 := fun x hx => by rw [Matrix.mulVec_sub, hx, hp, sub_self]
  have h2 : ∀ z, A *ᵥ z = 0 → A *ᵥ (p + z) = b := fun z hz => by rw [Matrix.mulVec_add, hp, hz, add_zero]
  refine ⟨fun x => ⟨fun hx => ⟨x - p, h1 x hx, by abel⟩, ?_⟩, h1, h2, netrivialna A, fun h => ?_⟩
  · rintro ⟨z, hz, rfl⟩; exact h2 z hz
  · exact (netrivialna A).mpr (lt_of_le_of_lt A.rank_le_height h)

example := (zgradba (0 : Matrix (Fin 1) (Fin 2) ℝ) 0 0 (by simp)).2.2.2.2 (by norm_num)

/-- Kvadratni sistem: natanko ena rešitev in Cramerjevo pravilo.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#kvadratni
besedilo: »Če je $m = n$ in $\det A \neq 0$, ima sistem natanko eno rešitev $\vec{x} = A^{-1}\vec{b}$: matrika $A$ je obrnljiva, zato iz $A\vec{x} = \vec{b}$ z množenjem z $A^{-1}$ z leve sledi $\vec{x} = A^{-1}\vec{b}$, in to je res rešitev. Komponente da **Cramerjevo pravilo** $x_i = \frac{\det A_i}{\det A}$, kjer $A_i$ dobimo iz $A$ tako, da $i$-ti stolpec zamenjamo z $\vec{b}$. Če je $\det A = 0$, sistem nima rešitve ali pa jih ima neskončno« -/
theorem kvadratni {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (b x : Fin n → ℝ) :
    (A.det ≠ 0 → (A *ᵥ x = b ↔ x = A⁻¹ *ᵥ b) ∧ (A *ᵥ x = b ↔ ∀ i, x i = (A.updateCol i b).det / A.det)) ∧
      (A.det = 0 → (¬ ∃ x, A *ᵥ x = b) ∨ {x | A *ᵥ x = b}.Infinite) := by
  refine ⟨fun h => ?_, fun h => ?_⟩
  · have hu : IsUnit A.det := isUnit_iff_ne_zero.mpr h
    have e1 : A *ᵥ x = b ↔ x = A⁻¹ *ᵥ b :=
      ⟨fun e => by rw [← e, Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul A hu, Matrix.one_mulVec],
        fun e => by rw [e, Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv A hu, Matrix.one_mulVec]⟩
    refine ⟨e1, e1.trans ?_⟩
    have e2 : ∀ j, (A⁻¹ *ᵥ b) j = (A.updateCol j b).det / A.det := by
      intro j
      rw [Matrix.inv_def, Matrix.smul_mulVec, ← Matrix.cramer_eq_adjugate_mulVec, Ring.inverse_eq_inv',
        Pi.smul_apply, Matrix.cramer_apply, smul_eq_mul, div_eq_inv_mul]
    rw [funext_iff]; simp only [e2]
  · by_cases hx : ∃ x, A *ᵥ x = b
    · right
      have hr : A.rank < n := lt_of_le_of_ne A.rank_le_width fun e => (rang A A).2.mp e h
      exact ((kronecker_capelli A b).2.2 ((kronecker_capelli A b).1.mp hx) hr).1
    · exact Or.inl hx

example := (kvadratni (1 : Matrix (Fin 2) (Fin 2) ℝ) 0 0).1 (by simp)
example := (kvadratni (0 : Matrix (Fin 2) (Fin 2) ℝ) 0 0).2 (by simp)

/-- Povzetek: kvadratni sistem z neničelno determinanto.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#povzetek-kvadratni
besedilo: »Kvadratni sistem z $\det A \neq 0$ ima natanko eno rešitev.« -/
theorem povzetek_kvadratni {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (b : Fin n → ℝ) (h : A.det ≠ 0) :
    ∃! x, A *ᵥ x = b :=
  ⟨A⁻¹ *ᵥ b, ((kvadratni A b _).1 h).1.mpr rfl, fun y hy => ((kvadratni A b y).1 h).1.mp hy⟩

example := povzetek_kvadratni (1 : Matrix (Fin 2) (Fin 2) ℝ) 0 (by simp)

/-- Povzetek: Kronecker-Capelli.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#povzetek-kc
besedilo: »- Kronecker-Capelli: rešljiv $\iff \operatorname{rang} A = \operatorname{rang}[A \mid \vec{b}] = r$; pri $r = n$ ena rešitev, pri $r < n$ neskončno rešitev z $n - r$ parametri.« -/
theorem povzetek_kc {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) :
    ((∃ x, A *ᵥ x = b) ↔ A.rank = (raz A b).rank) ∧
    (A.rank = (raz A b).rank → A.rank = n → ∃! x, A *ᵥ x = b) ∧
    (A.rank = (raz A b).rank → A.rank < n → {x | A *ᵥ x = b}.Infinite ∧
      ∃ (p : Fin n → ℝ) (v : Fin (n - A.rank) → Fin n → ℝ), LinearIndependent ℝ v ∧
        ∀ x, A *ᵥ x = b ↔ ∃ t : Fin (n - A.rank) → ℝ, x = p + ∑ i, t i • v i) := by
  obtain ⟨h1, h2, h3⟩ := kronecker_capelli A b
  exact ⟨h1.trans eq_comm, fun h => h2 h.symm, fun h => h3 h.symm⟩

example := (povzetek_kc (1 : Matrix (Fin 2) (Fin 2) ℝ) 0).2.1 (raz_nicla 1).symm rang_enotske
example := (povzetek_kc (0 : Matrix (Fin 2) (Fin 2) ℝ) 0).2.2 (raz_nicla 0).symm (by simp)

/-- Pogosta napaka: vrstica samih ničel je odvečna enačba, protislovje je le [0 0 0 | c] s c ≠ 0.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#nicelna-vrstica
besedilo: »to je le odvečna enačba ($0 = 0$). Protislovje pomeni samo vrstica $[0 \; 0 \; 0 \mid c]$ s $c \neq 0$.« -/
theorem nicelna_vrstica (c : ℝ) : (∀ x y z : ℝ, 0 * x + 0 * y + 0 * z = 0) ∧
    ((¬ ∃ x y z : ℝ, 0 * x + 0 * y + 0 * z = c) ↔ c ≠ 0) := by
  refine ⟨fun x y z => by ring, ?_⟩
  simp [eq_comm]

/-! ## Rang konkretne matrike: razcep A = BC z levim in desnim inverzom -/

/-- Pomožno: če je LB = I in CR = I (reda k), ima BC rang k.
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

/-! ## Primer 1 -/

/-- Primer 1, sistem.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#primer-1-sistem
besedilo: »Masa soli v zmesi: $0{,}20 \cdot 600\,\mathrm{g} = 120\,\mathrm{g}$. Sistem: $x + y = 600$; $0{,}1x + 0{,}4y = 120$.« -/
theorem primer1_sistem (x y : ℝ) : (0.20 * 600 : ℝ) = 120 ∧
    ((x + y = 600 ∧ 0.10 * x + 0.40 * y = 0.20 * 600) ↔ (x + y = 600 ∧ 0.1 * x + 0.4 * y = 120)) := by
  refine ⟨by norm_num, ⟨fun ⟨h, k⟩ => ⟨h, by linarith⟩, fun ⟨h, k⟩ => ⟨h, by linarith⟩⟩⟩

/-- Primer 1, eliminacija.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#primer-1-eliminacija
besedilo: »Od druge vrstice odštejemo prvo: $\left[\begin{array}{cc|c} 1 & 1 & 600 \\ 0 & 3 & 600 \end{array}\right]$, torej $3y = 600$ in $y = 200$.« -/
theorem primer1_eliminacija (x y : ℝ) :
    ((x + y = 600 ∧ x + 4 * y = 1200) ↔ (x + y = 600 ∧ 3 * y = 600)) ∧ (3 * y = 600 ↔ y = 200) ∧
      (!![1, 1, 600; 1 - 1, 4 - 1, 1200 - 600] : Matrix (Fin 2) (Fin 3) ℝ) = !![1, 1, 600; 0, 3, 600] := by
  refine ⟨⟨fun ⟨h, k⟩ => ⟨h, by linarith⟩, fun ⟨h, k⟩ => ⟨h, by linarith⟩⟩,
    ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Primer 1, obratno vstavljanje.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#primer-1-vstavljanje
besedilo: »5. Obratno vstavljanje: $x = 600 - 200 = 400$.« -/
theorem primer1_vstavljanje (x : ℝ) : (x + 200 = 600 ↔ x = 600 - 200) ∧ (600 - 200 : ℝ) = 400 :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Primer 1, preizkus.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#primer-1-preizkus
besedilo: »6. Preizkus: $0{,}1 \cdot 400 + 0{,}4 \cdot 200 = 40 + 80 = 120$.« -/
theorem primer1_preizkus : (0.1 * 400 + 0.4 * 200 : ℝ) = 40 + 80 ∧ (40 + 80 : ℝ) = 120 := by norm_num

/-- Primer 1, odgovor.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#primer-1-odgovor
besedilo: »Odgovor: zmešati mora $400\,\mathrm{g}$ raztopine z $10\,\%$ in $200\,\mathrm{g}$ raztopine s $40\,\%$ soli.« -/
theorem primer1_odgovor (x y : ℝ) :
    (x + y = 600 ∧ 0.10 * x + 0.40 * y = 0.20 * 600) ↔ (x = 400 ∧ y = 200) := by
  constructor
  · rintro ⟨h, k⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-! ## Primer 2 -/

/-- Matrika sistema iz Primera 2. -/
def P2 : Matrix (Fin 3) (Fin 3) ℝ := !![1, 1, 1; 2, -1, 1; 1, 2, -1]

/-- Pomožno: sistem z matriko P2 po enačbah.
pomozno -/
theorem P2_sistem (x y z : ℝ) : P2 *ᵥ ![x, y, z] = ![6, 3, 2] ↔
    (x + y + z = 6 ∧ 2 * x - y + z = 3 ∧ x + 2 * y - z = 2) := by
  simp only [P2, funext_iff, Fin.forall_fin_succ, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
  simp [sub_eq_add_neg]

/-- Pomožno: E · [P2 | b] je stopničasta, det E ≠ 0.
pomozno -/
theorem p2_stop : ∃ E : Matrix (Fin 3) (Fin 3) ℝ, E.det ≠ 0 ∧
    E * raz P2 ![6, 3, 2] = !![1, 1, 1, 6; 0, 1, -2, -4; 0, 0, -7, -21] := by
  have h : raz P2 ![6, 3, 2] = !![1, 1, 1, 6; 2, -1, 1, 3; 1, 2, -1, 2] := by
    ext i j; fin_cases i <;> fin_cases j <;> rfl
  refine ⟨!![1, 0, 0; -1, 0, 1; -5, 1, 3], by norm_num [det_fin_three], ?_⟩
  rw [h, ← Matrix.ext_iff]; simp only [Matrix.mul_apply, Fin.sum_univ_three, Fin.forall_fin_succ]
  simp; norm_num

/-- Primer 2: stopničasta oblika s pivoti 1, 1, −7, rang 3.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#primer-2-rang
besedilo: »Trije pivoti, zato $\operatorname{rang} A = \operatorname{rang}[A \mid \vec{b}] = 3 = n$.« -/
theorem primer2_rang : (∃ E : Matrix (Fin 3) (Fin 3) ℝ, E.det ≠ 0 ∧
      E * raz P2 ![6, 3, 2] = !![1, 1, 1, 6; 0, 1, -2, -4; 0, 0, -7, -21]) ∧
    P2.rank = 3 ∧ (raz P2 ![6, 3, 2]).rank = 3 := by
  refine ⟨p2_stop, ?_⟩
  have h : P2.rank = 3 := (rang P2 P2).2.mpr (by simp [P2, Matrix.det_fin_three]; norm_num)
  exact ⟨h, by rw [(rang_raz _ _).1 ⟨![1, 2, 3], (P2_sistem 1 2 3).mpr (by norm_num)⟩, h]⟩

/-- Primer 2, obratno vstavljanje.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#primer-2-vstavljanje
besedilo: »5. Obratno vstavljanje: $-7z = -21$, $z = 3$; $y - 2 \cdot 3 = -4$, $y = 2$; $x + 2 + 3 = 6$, $x = 1$.« -/
theorem primer2_vstavljanje (x y z : ℝ) :
    ((x + y + z = 6 ∧ 2 * x - y + z = 3 ∧ x + 2 * y - z = 2) ↔
      (x + y + z = 6 ∧ y - 2 * z = -4 ∧ -7 * z = -21)) ∧
    (-7 * z = -21 ↔ z = 3) ∧ (y - 2 * 3 = -4 ↔ y = 2) ∧ (x + 2 + 3 = 6 ↔ x = 1) := by
  refine ⟨⟨fun ⟨h, k, l⟩ => ⟨h, by linarith, by linarith⟩, fun ⟨h, k, l⟩ => ⟨h, by linarith, by linarith⟩⟩, ?_, ?_, ?_⟩ <;>
    constructor <;> intro h <;> linarith

/-- Primer 2, preizkus.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#primer-2-preizkus
besedilo: »6. Preizkus: $2 \cdot 1 - 2 + 3 = 3$ in $1 + 4 - 3 = 2$.« -/
theorem primer2_preizkus : (2 * 1 - 2 + 3 : ℝ) = 3 ∧ (1 + 4 - 3 : ℝ) = 2 := by norm_num

/-- Primer 2, odgovor.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#primer-2-odgovor
besedilo: »7. Odgovor: rang matrike sistema je $3$, sistem ima natanko eno rešitev $x = 1$, $y = 2$, $z = 3$.« -/
theorem primer2_odgovor (x y z : ℝ) : P2.rank = 3 ∧
    ((x + y + z = 6 ∧ 2 * x - y + z = 3 ∧ x + 2 * y - z = 2) ↔ (x = 1 ∧ y = 2 ∧ z = 3)) := by
  refine ⟨primer2_rang.2.1, ⟨fun ⟨h, k, l⟩ => ⟨by linarith, by linarith, by linarith⟩, ?_⟩⟩
  rintro ⟨rfl, rfl, rfl⟩; norm_num

/-! ## Primer 3 -/

/-- Matrika sistema iz Primera 3. -/
def P3 (a : ℝ) : Matrix (Fin 3) (Fin 3) ℝ := !![1, 2, -1; 2, 5, 1; 1, 3, a]

/-- Pomožno: sistem z matriko P3 po enačbah.
pomozno -/
theorem P3_sistem (a b x y z : ℝ) : P3 a *ᵥ ![x, y, z] = ![1, 4, b] ↔
    (x + 2 * y - z = 1 ∧ 2 * x + 5 * y + z = 4 ∧ x + 3 * y + a * z = b) := by
  simp only [P3, funext_iff, Fin.forall_fin_succ, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
  simp [sub_eq_add_neg]

/-- Pomožno: vsak vektor je oblike ![x, y, z].
pomozno -/
theorem vek3 (v : Fin 3 → ℝ) : v = ![v 0, v 1, v 2] := by ext i; fin_cases i <;> rfl

/-- Pomožno: rang pri a = 2.
pomozno -/
theorem P3_rang_2 : (P3 2).rank = 2 := by
  have h : P3 2 = (!![1, 0; 2, 1; 1, 1] : Matrix (Fin 3) (Fin 2) ℝ) * !![1, 2, -1; 0, 1, (3 : ℝ)] := by
    ext i j; fin_cases i <;> fin_cases j <;> norm_num [P3, Matrix.mul_apply, Fin.sum_univ_two]
  rw [h]
  refine rang_razcep _ _ !![1, 0, 0; -2, 1, 0] !![1, -2; 0, 1; 0, 0] ?_ ?_ <;>
    ext i j <;> fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_three]

/-- Primer 3, determinanta; prištevanje c-kratnika j-te vrstice i-ti determinante ne spremeni.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#primer-3-det
besedilo: »Uporabili smo le prištevanje večkratnikov vrstic, ki determinante ne spremeni, zato je $\det A = 1 \cdot 1 \cdot (a - 2) = a - 2$.« -/
theorem primer3_det (a : ℝ) : (P3 a).det = det !![1, 2, -1; 0, 1, 3; 0, 0, a - 2] ∧
    det !![1, 2, -1; 0, 1, 3; 0, 0, a - 2] = 1 * 1 * (a - 2) ∧ 1 * 1 * (a - 2) = a - 2 ∧
    ∀ (M : Matrix (Fin 3) (Fin 3) ℝ) (i j : Fin 3) (c : ℝ), i ≠ j → (M.updateRow i (M i + c • M j)).det = M.det := by
  refine ⟨?_, ?_, by ring, fun M i j c h => Matrix.det_updateRow_add_smul_self M h c⟩ <;> simp [P3, Matrix.det_fin_three]
  ring

example := (primer3_det 1).2.2.2 1 0 1 2 (by decide)

/-- Pomožno: E · [P3 a | b] je stopničasta, det E ≠ 0.
pomozno -/
theorem p3_stop (a b : ℝ) : ∃ E : Matrix (Fin 3) (Fin 3) ℝ, E.det ≠ 0 ∧
    E * raz (P3 a) ![1, 4, b] = !![1, 2, -1, 1; 0, 1, 3, 2; 0, 0, a - 2, b - 3] := by
  have h : raz (P3 a) ![1, 4, b] = !![1, 2, -1, 1; 2, 5, 1, 4; 1, 3, a, b] := by
    ext i j; fin_cases i <;> fin_cases j <;> rfl
  refine ⟨!![1, 0, 0; -2, 1, 0; 1, -1, 1], by norm_num [det_fin_three], ?_⟩
  rw [h]; ext i j; rw [Matrix.mul_apply, Fin.sum_univ_three]
  fin_cases i <;> fin_cases j <;> norm_num [Matrix.of_apply] <;> ring

/-- Primer 3, a ≠ 2: stopničasta oblika s pivoti 1, 1, a − 2 ≠ 0.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#primer-3-splosni
besedilo: »trije pivoti, $\operatorname{rang} A = \operatorname{rang}[A \mid \vec{b}] = 3 = n$, natanko ena rešitev za vsak $b$. Obratno vstavljanje: $z = \frac{b - 3}{a - 2}$, $y = 2 - 3z$, $x = 1 - 2y + z = 1 - 4 + 6z + z = -3 + 7z$.« -/
theorem primer3_splosni (a b : ℝ) (ha : a ≠ 2) :
    ((∃ E : Matrix (Fin 3) (Fin 3) ℝ, E.det ≠ 0 ∧
      E * raz (P3 a) ![1, 4, b] = !![1, 2, -1, 1; 0, 1, 3, 2; 0, 0, a - 2, b - 3]) ∧ a - 2 ≠ 0) ∧
    (P3 a).rank = 3 ∧ (raz (P3 a) ![1, 4, b]).rank = 3 ∧ (∃! v, P3 a *ᵥ v = ![1, 4, b]) ∧
      (∀ x y z : ℝ, (x + 2 * y - z = 1 ∧ 2 * x + 5 * y + z = 4 ∧ x + 3 * y + a * z = b) ↔
        (z = (b - 3) / (a - 2) ∧ y = 2 - 3 * z ∧ x = -3 + 7 * z)) ∧
      ∀ y z : ℝ, y = 2 - 3 * z → 1 - 2 * y + z = 1 - 4 + 6 * z + z ∧ 1 - 4 + 6 * z + z = -3 + 7 * z := by
  have h0 : a - 2 ≠ 0 := sub_ne_zero.mpr ha
  have hd : (P3 a).det ≠ 0 := by
    rw [(primer3_det a).1, (primer3_det a).2.1, (primer3_det a).2.2.1]; exact h0
  have hr := (rang (P3 a) (P3 a)).2.mpr hd
  have hu := povzetek_kvadratni (P3 a) ![1, 4, b] hd
  refine ⟨⟨p3_stop a b, h0⟩, hr, by rw [(rang_raz _ _).1 hu.exists, hr], hu, fun x y z => ?_, fun y z h => ?_⟩
  · rw [eq_div_iff h0]
    constructor
    · rintro ⟨h, k, l⟩
      have hy : y = 2 - 3 * z := by linarith
      subst hy
      refine ⟨by linarith, rfl, by linarith⟩
    · rintro ⟨h, rfl, rfl⟩
      exact ⟨by ring, by ring, by linarith⟩
  · subst h; constructor <;> ring

example := primer3_splosni 3 4 (by norm_num)
example := (primer3_splosni 3 4 (by norm_num)).2.2.2.2.2 (-1) 1 (by norm_num)

/-- Primer 3, preizkus pri a = 3, b = 4.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#primer-3-preizkus
besedilo: »5. Preizkus pri $a = 3$, $b = 4$: $z = 1$, $y = -1$, $x = 4$; $4 - 2 - 1 = 1$, $8 - 5 + 1 = 4$, $4 - 3 + 3 = 4$.« -/
theorem primer3_preizkus : ((4 - 3) / (3 - 2) : ℝ) = 1 ∧ (2 - 3 * 1 : ℝ) = -1 ∧ (-3 + 7 * 1 : ℝ) = 4 ∧
    (4 - 2 - 1 : ℝ) = 1 ∧ (8 - 5 + 1 : ℝ) = 4 ∧ (4 - 3 + 3 : ℝ) = 4 := by norm_num

/-- Primer 3, a = 2, b ≠ 3.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#primer-3-protislovje
besedilo: »zadnja vrstica pomeni $0 = b - 3 \neq 0$; $\operatorname{rang} A = 2 < 3 = \operatorname{rang}[A \mid \vec{b}]$, sistem ni rešljiv.« -/
theorem primer3_protislovje (b : ℝ) (hb : b ≠ 3) :
    (∀ x y z : ℝ, x + 2 * y - z = 1 → 2 * x + 5 * y + z = 4 → x + 3 * y + 2 * z = b → 0 = b - 3) ∧ b - 3 ≠ 0 ∧
      (P3 2).rank = 2 ∧ (raz (P3 2) ![1, 4, b]).rank = 3 ∧ ¬ ∃ v, P3 2 *ᵥ v = ![1, 4, b] := by
  have h1 : ∀ x y z : ℝ, x + 2 * y - z = 1 → 2 * x + 5 * y + z = 4 → x + 3 * y + 2 * z = b → 0 = b - 3 :=
    fun x y z h k l => by linarith
  have h2 : b - 3 ≠ 0 := sub_ne_zero.mpr hb
  have h3 : ¬ ∃ v, P3 2 *ᵥ v = ![1, 4, b] := by
    rintro ⟨v, hv⟩
    rw [vek3 v, P3_sistem] at hv
    exact h2 (h1 _ _ _ hv.1 hv.2.1 hv.2.2).symm
  exact ⟨h1, h2, P3_rang_2, by rw [(rang_raz _ _).2 h3, P3_rang_2], h3⟩

example := (primer3_protislovje 4 (by norm_num)).2.1
example := primer3_protislovje 4 (by norm_num)

/-- Primer 3, a = 2, b = 3.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#primer-3-parameter
besedilo: »ranga sta enaka $2 < 3$, en prost parameter. Vzamemo $z = t$. Iz druge vrstice $y = 2 - 3t$, iz prve $x = 1 - 2y + z = 1 - 4 + 6t + t = -3 + 7t$.« -/
theorem primer3_parameter : (P3 2).rank = 2 ∧ (raz (P3 2) ![1, 4, 3]).rank = 2 ∧
    (∀ x y z : ℝ, (x + 2 * y - z = 1 ∧ 2 * x + 5 * y + z = 4 ∧ x + 3 * y + 2 * z = 3) ↔
      ∃ t : ℝ, x = -3 + 7 * t ∧ y = 2 - 3 * t ∧ z = t) ∧
    ∀ t : ℝ, 1 - 2 * (2 - 3 * t) + t = 1 - 4 + 6 * t + t ∧ 1 - 4 + 6 * t + t = -3 + 7 * t := by
  refine ⟨P3_rang_2, ?_, fun x y z => ⟨fun ⟨h, k, l⟩ => ⟨z, by linarith, by linarith, rfl⟩, ?_⟩,
    fun t => ⟨by ring, by ring⟩⟩
  · rw [(rang_raz _ _).1 ⟨![-3, 2, 0], (P3_sistem _ _ _ _ _).mpr (by norm_num)⟩, P3_rang_2]
  · rintro ⟨t, rfl, rfl, rfl⟩; refine ⟨by ring, by ring, by ring⟩

/-- Primer 3, preizkus v tretji enačbi.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#primer-3-preizkus-t
besedilo: »$(-3 + 7t) + 3(2 - 3t) + 2t = -3 + 6 + 7t - 9t + 2t = 3$, za vsak $t$.« -/
theorem primer3_preizkus_t (t : ℝ) : (-3 + 7 * t) + 3 * (2 - 3 * t) + 2 * t = -3 + 6 + 7 * t - 9 * t + 2 * t ∧
    -3 + 6 + 7 * t - 9 * t + 2 * t = 3 := ⟨by ring, by ring⟩

/-- Primer 3, odgovor.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#primer-3-odgovor
besedilo: »Odgovor: za $a \neq 2$ ima sistem natanko eno rešitev $\left(-3 + 7z,\ 2 - 3z,\ z\right)$ z $z = \frac{b - 3}{a - 2}$; za $a = 2$, $b \neq 3$ ni rešljiv; za $a = 2$, $b = 3$ ima neskončno rešitev $(x, y, z) = (-3 + 7t,\ 2 - 3t,\ t)$, $t \in \mathbb{R}$, in tri ravnine se sekajo v premici.« -/
theorem primer3_odgovor (a b x y z : ℝ) :
    (x + 2 * y - z = 1 ∧ 2 * x + 5 * y + z = 4 ∧ x + 3 * y + a * z = b) ↔
      (a ≠ 2 ∧ z = (b - 3) / (a - 2) ∧ y = 2 - 3 * z ∧ x = -3 + 7 * z) ∨
      (a = 2 ∧ b = 3 ∧ ∃ t : ℝ, x = -3 + 7 * t ∧ y = 2 - 3 * t ∧ z = t) := by
  by_cases ha : a = 2
  · subst ha
    by_cases hb : b = 3
    · subst hb; simpa using primer3_parameter.2.2.1 x y z
    · constructor
      · rintro ⟨h, k, l⟩; exact absurd (by linarith) hb
      · rintro (⟨h, -⟩ | ⟨-, h, -⟩)
        · exact absurd rfl h
        · exact absurd h hb
  · rw [(primer3_splosni a b ha).2.2.2.2.1]; simp [ha]

/-! ## Izpitna naloga 1 -/

/-- Matrika sistema iz izpitne naloge 1. -/
def I1 (l : ℝ) : Matrix (Fin 3) (Fin 4) ℝ := !![1, 1, 1, 1; 1, 2, 3, 4; 2, 3, 4, l]

/-- Pomožno: sistem po enačbah.
pomozno -/
theorem I1_sistem (l u x1 x2 x3 x4 : ℝ) : I1 l *ᵥ ![x1, x2, x3, x4] = ![2, 5, u] ↔
    (x1 + x2 + x3 + x4 = 2 ∧ x1 + 2 * x2 + 3 * x3 + 4 * x4 = 5 ∧ 2 * x1 + 3 * x2 + 4 * x3 + l * x4 = u) := by
  simp only [I1, funext_iff, Fin.forall_fin_succ, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  simp

/-- Pomožno: vsak vektor je oblike ![x, y, z, w].
pomozno -/
theorem vek4 (v : Fin 4 → ℝ) : v = ![v 0, v 1, v 2, v 3] := by ext i; fin_cases i <;> rfl

/-- Pomožno: rang pri λ = 5.
pomozno -/
theorem I1_rang_5 : (I1 5).rank = 2 := by
  have h : I1 5 = (!![1, 0; 1, 1; 2, 1] : Matrix (Fin 3) (Fin 2) ℝ) * !![1, 1, 1, 1; 0, 1, 2, (3 : ℝ)] := by
    ext i j; fin_cases i <;> fin_cases j <;> norm_num [I1, Matrix.mul_apply, Fin.sum_univ_two]
  rw [h]
  refine rang_razcep _ _ !![1, 0, 0; -1, 1, 0] !![1, -1; 0, 1; 0, 0; 0, 0] ?_ ?_ <;>
    ext i j <;> fin_cases i <;> fin_cases j <;>
    norm_num [Matrix.mul_apply, Fin.sum_univ_three, Fin.sum_univ_four]

/-- Pomožno: rang pri λ ≠ 5.
pomozno -/
theorem I1_rang (l : ℝ) (hl : l ≠ 5) : (I1 l).rank = 3 := by
  have h0 : l - 5 ≠ 0 := sub_ne_zero.mpr hl
  have h : I1 l = (!![1, 0, 0; 1, 1, 0; 2, 1, 1] : Matrix (Fin 3) (Fin 3) ℝ) *
      !![1, 1, 1, 1; 0, 1, 2, 3; 0, 0, 0, l - 5] := by
    ext i j; fin_cases i <;> fin_cases j <;> norm_num [I1, Matrix.mul_apply, Fin.sum_univ_three]
  rw [h]
  refine rang_razcep _ _ !![1, 0, 0; -1, 1, 0; -1, -1, 1]
    !![1, -1, 2 / (l - 5); 0, 1, -3 / (l - 5); 0, 0, 0; 0, 0, 1 / (l - 5)] ?_ ?_ <;>
    ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_three, Fin.sum_univ_four] <;> field_simp <;> norm_num

/-- Pomožno: E · [I1 l | b] je stopničasta, det E ≠ 0.
pomozno -/
theorem i1_stop (l u : ℝ) : ∃ E : Matrix (Fin 3) (Fin 3) ℝ, E.det ≠ 0 ∧
    E * raz (I1 l) ![2, 5, u] = !![1, 1, 1, 1, 2; 0, 1, 2, 3, 3; 0, 0, 0, l - 5, u - 7] := by
  have h : raz (I1 l) ![2, 5, u] = !![1, 1, 1, 1, 2; 1, 2, 3, 4, 5; 2, 3, 4, l, u] := by
    ext i j; fin_cases i <;> fin_cases j <;> rfl
  refine ⟨!![1, 0, 0; -1, 1, 0; -1, -1, 1], by norm_num [det_fin_three], ?_⟩
  rw [h]; ext i j; rw [Matrix.mul_apply, Fin.sum_univ_three]
  fin_cases i <;> fin_cases j <;> simp [Matrix.of_apply] <;> ring_nf

/-- Izpit 1, λ ≠ 5: stopničasta oblika s pivoti 1, 1, λ − 5 ≠ 0 v stolpcih 1, 2 in 4.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#izpit-1-splosni
besedilo: »pivoti so v stolpcih $1$, $2$ in $4$, $\operatorname{rang} A = \operatorname{rang}[A \mid \vec{b}] = 3$ za vsak $\mu$, prost je $4 - 3 = 1$ parameter. Iz zadnje vrstice $x_4 = q$, kjer je $q = \frac{\mu - 7}{\lambda - 5}$; $x_3 = t$; $x_2 = 3 - 2t - 3q$; $x_1 = 2 - (3 - 2t - 3q) - t - q = -1 + t + 2q$.« -/
theorem izpit1_splosni (l u : ℝ) (hl : l ≠ 5) :
    ((∃ E : Matrix (Fin 3) (Fin 3) ℝ, E.det ≠ 0 ∧
      E * raz (I1 l) ![2, 5, u] = !![1, 1, 1, 1, 2; 0, 1, 2, 3, 3; 0, 0, 0, l - 5, u - 7]) ∧ l - 5 ≠ 0) ∧
    (I1 l).rank = 3 ∧ (raz (I1 l) ![2, 5, u]).rank = 3 ∧
      (∀ x1 x2 x3 x4 q : ℝ, q = (u - 7) / (l - 5) →
        ((x1 + x2 + x3 + x4 = 2 ∧ x1 + 2 * x2 + 3 * x3 + 4 * x4 = 5 ∧ 2 * x1 + 3 * x2 + 4 * x3 + l * x4 = u) ↔
          ∃ t : ℝ, x1 = -1 + t + 2 * q ∧ x2 = 3 - 2 * t - 3 * q ∧ x3 = t ∧ x4 = q)) ∧
      ∀ t q : ℝ, 2 - (3 - 2 * t - 3 * q) - t - q = -1 + t + 2 * q := by
  have h0 : l - 5 ≠ 0 := sub_ne_zero.mpr hl
  have hs : ∀ x1 x2 x3 x4 q : ℝ, q = (u - 7) / (l - 5) →
        ((x1 + x2 + x3 + x4 = 2 ∧ x1 + 2 * x2 + 3 * x3 + 4 * x4 = 5 ∧ 2 * x1 + 3 * x2 + 4 * x3 + l * x4 = u) ↔
          ∃ t : ℝ, x1 = -1 + t + 2 * q ∧ x2 = 3 - 2 * t - 3 * q ∧ x3 = t ∧ x4 = q) := by
    intro x1 x2 x3 x4 q hq
    rw [eq_div_iff h0] at hq
    constructor
    · rintro ⟨h, k, m⟩
      have e : x4 = q := by
        apply mul_right_cancel₀ h0
        rw [hq]; linarith
      subst e
      exact ⟨x3, by linarith, by linarith, rfl, rfl⟩
    · rintro ⟨t, rfl, rfl, rfl, rfl⟩
      exact ⟨by ring, by ring, by linarith⟩
  have hr := I1_rang l hl
  refine ⟨⟨i1_stop l u, h0⟩, hr, ?_, hs, fun t q => by ring⟩
  rw [(rang_raz _ _).1 ⟨![-1 + 0 + 2 * ((u - 7) / (l - 5)), 3 - 2 * 0 - 3 * ((u - 7) / (l - 5)), 0,
    (u - 7) / (l - 5)], (I1_sistem _ _ _ _ _ _).mpr ((hs _ _ _ _ _ rfl).mpr ⟨0, rfl, rfl, rfl, rfl⟩)⟩, hr]

example := izpit1_splosni 6 8 (by norm_num)
example := (izpit1_splosni 6 8 (by norm_num)).2.2.2.1 1 0 0 1 1 (by norm_num)

/-- Izpit 1, preizkus v tretji enačbi.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#izpit-1-preizkus
besedilo: »$2(-1 + t + 2q) + 3(3 - 2t - 3q) + 4t + \lambda q = 7 + (\lambda - 5)q = 7 + \mu - 7 = \mu$.« -/
theorem izpit1_preizkus (l u t q : ℝ) (hl : l ≠ 5) (hq : q = (u - 7) / (l - 5)) :
    2 * (-1 + t + 2 * q) + 3 * (3 - 2 * t - 3 * q) + 4 * t + l * q = 7 + (l - 5) * q ∧
      7 + (l - 5) * q = 7 + u - 7 ∧ 7 + u - 7 = u := by
  have h0 : l - 5 ≠ 0 := sub_ne_zero.mpr hl
  refine ⟨by ring, ?_, by ring⟩
  rw [hq, mul_div_cancel₀ _ h0]; ring

example := izpit1_preizkus 6 8 0 1 (by norm_num) (by norm_num)

/-- Izpit 1, λ = 5, μ ≠ 7.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#izpit-1-protislovje
besedilo: »zadnja vrstica pomeni $0 = \mu - 7 \neq 0$; $\operatorname{rang} A = 2 < 3 = \operatorname{rang}[A \mid \vec{b}]$, sistem ni rešljiv.« -/
theorem izpit1_protislovje (u : ℝ) (hu : u ≠ 7) :
    (∀ x : Fin 4 → ℝ, I1 5 *ᵥ x = ![2, 5, u] → 0 = u - 7) ∧ u - 7 ≠ 0 ∧ (I1 5).rank = 2 ∧
      (raz (I1 5) ![2, 5, u]).rank = 3 ∧ ¬ ∃ x, I1 5 *ᵥ x = ![2, 5, u] := by
  have h1 : ∀ x : Fin 4 → ℝ, I1 5 *ᵥ x = ![2, 5, u] → 0 = u - 7 := by
    intro x hx
    rw [vek4 x, I1_sistem] at hx
    obtain ⟨h, k, m⟩ := hx
    linarith
  have h2 : u - 7 ≠ 0 := sub_ne_zero.mpr hu
  have h3 : ¬ ∃ x, I1 5 *ᵥ x = ![2, 5, u] := fun ⟨x, hx⟩ => h2 (h1 x hx).symm
  exact ⟨h1, h2, I1_rang_5, by rw [(rang_raz _ _).2 h3, I1_rang_5], h3⟩

example := izpit1_protislovje 8 (by norm_num)

/-- Izpit 1, λ = 5, μ = 7.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#izpit-1-dva-parametra
besedilo: »zadnja vrstica je ničelna, $\operatorname{rang} A = \operatorname{rang}[A \mid \vec{b}] = 2$, prosta sta $4 - 2 = 2$ parametra: $x_3 = t$, $x_4 = s$, $x_2 = 3 - 2t - 3s$, $x_1 = 2 - (3 - 2t - 3s) - t - s = -1 + t + 2s$.« -/
theorem izpit1_dva_parametra : (I1 5).rank = 2 ∧ (raz (I1 5) ![2, 5, 7]).rank = 2 ∧
    (∀ x1 x2 x3 x4 : ℝ,
      (x1 + x2 + x3 + x4 = 2 ∧ x1 + 2 * x2 + 3 * x3 + 4 * x4 = 5 ∧ 2 * x1 + 3 * x2 + 4 * x3 + 5 * x4 = 7) ↔
        ∃ t s : ℝ, x1 = -1 + t + 2 * s ∧ x2 = 3 - 2 * t - 3 * s ∧ x3 = t ∧ x4 = s) ∧
    ∀ t s : ℝ, 2 - (3 - 2 * t - 3 * s) - t - s = -1 + t + 2 * s := by
  refine ⟨I1_rang_5, ?_, fun x1 x2 x3 x4 => ⟨fun ⟨h, k, m⟩ => ⟨x3, x4, by linarith, by linarith, rfl, rfl⟩, ?_⟩,
    fun t s => by ring⟩
  · rw [(rang_raz _ _).1 ⟨![0, 0, 3, -1], (I1_sistem _ _ _ _ _ _).mpr (by norm_num)⟩, I1_rang_5]
  · rintro ⟨t, s, rfl, rfl, rfl, rfl⟩; exact ⟨by ring, by ring, by ring⟩

/-- Izpit 1 b).
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#izpit-1-b
besedilo: »b) Zahtevamo $-1 + t + 2s = 0$ in $3 - 2t - 3s = 0$. Iz prve $t = 1 - 2s$, vstavimo v drugo: $3 - 2 + 4s - 3s = 0$, torej $s = -1$ in $t = 3$.« -/
theorem izpit1_b (t s : ℝ) : (-1 + t + 2 * s = 0 ↔ t = 1 - 2 * s) ∧
    3 - 2 * (1 - 2 * s) - 3 * s = 3 - 2 + 4 * s - 3 * s ∧
    ((-1 + t + 2 * s = 0 ∧ 3 - 2 * t - 3 * s = 0) ↔ (s = -1 ∧ t = 3)) := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, by ring,
    ⟨fun ⟨h, k⟩ => ⟨by linarith, by linarith⟩, ?_⟩⟩
  rintro ⟨rfl, rfl⟩; norm_num

/-- Izpit 1 b), preizkus.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#izpit-1-b-preizkus
besedilo: »8. Preizkus rešitve $(0, 0, 3, -1)$: $3 - 1 = 2$, $9 - 4 = 5$, $12 - 5 = 7$.« -/
theorem izpit1_b_preizkus : I1 5 *ᵥ ![0, 0, 3, -1] = ![2, 5, 7] ∧ (3 - 1 : ℝ) = 2 ∧ (9 - 4 : ℝ) = 5 ∧
    (12 - 5 : ℝ) = 7 := by
  rw [I1_sistem]; norm_num

/-- Izpit 1, odgovor.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#izpit-1-odgovor
besedilo: »Odgovor: za $\lambda \neq 5$ je $\operatorname{rang} A = \operatorname{rang}[A \mid \vec{b}] = 3$ in rešitve so $(-1 + t + 2q,\ 3 - 2t - 3q,\ t,\ q)$ s $q = \frac{\mu - 7}{\lambda - 5}$, $t \in \mathbb{R}$; za $\lambda = 5$, $\mu \neq 7$ sistem ni rešljiv; za $\lambda = 5$, $\mu = 7$ sta ranga $2$ in rešitve so $(-1 + t + 2s,\ 3 - 2t - 3s,\ t,\ s)$, $t, s \in \mathbb{R}$. Iskana rešitev v b) je $(0, 0, 3, -1)$.« -/
theorem izpit1_odgovor (l u x1 x2 x3 x4 : ℝ) :
    (l ≠ 5 → (I1 l).rank = 3 ∧ (raz (I1 l) ![2, 5, u]).rank = 3 ∧
      (I1 l *ᵥ ![x1, x2, x3, x4] = ![2, 5, u] ↔ ∃ t : ℝ, x1 = -1 + t + 2 * ((u - 7) / (l - 5)) ∧
        x2 = 3 - 2 * t - 3 * ((u - 7) / (l - 5)) ∧ x3 = t ∧ x4 = (u - 7) / (l - 5))) ∧
    (u ≠ 7 → ¬ ∃ x, I1 5 *ᵥ x = ![2, 5, u]) ∧ (I1 5).rank = 2 ∧ (raz (I1 5) ![2, 5, 7]).rank = 2 ∧
    (I1 5 *ᵥ ![x1, x2, x3, x4] = ![2, 5, 7] ↔
      ∃ t s : ℝ, x1 = -1 + t + 2 * s ∧ x2 = 3 - 2 * t - 3 * s ∧ x3 = t ∧ x4 = s) ∧
    ((I1 5 *ᵥ ![x1, x2, x3, x4] = ![2, 5, 7] ∧ x1 = 0 ∧ x2 = 0) ↔ (x1 = 0 ∧ x2 = 0 ∧ x3 = 3 ∧ x4 = -1)) := by
  refine ⟨fun hl => ?_, fun hu => (izpit1_protislovje u hu).2.2.2.2, izpit1_dva_parametra.1,
    izpit1_dva_parametra.2.1, ?_, ?_⟩
  · obtain ⟨-, h1, h2, h3, -⟩ := izpit1_splosni l u hl
    exact ⟨h1, h2, by rw [I1_sistem]; exact h3 _ _ _ _ _ rfl⟩
  · rw [I1_sistem]; exact izpit1_dva_parametra.2.2.1 _ _ _ _
  · rw [I1_sistem]
    constructor
    · rintro ⟨⟨h, k, m⟩, rfl, rfl⟩; exact ⟨rfl, rfl, by linarith, by linarith⟩
    · rintro ⟨rfl, rfl, rfl, rfl⟩; norm_num

example := (izpit1_odgovor 6 8 0 0 0 0).1 (by norm_num)
example := (izpit1_odgovor 6 8 0 0 0 0).2.1 (by norm_num)

/-! ## Izpitna naloga 2 -/

/-- Izpit 2, izrek.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#izpit-2-izrek
besedilo: »Sistem je rešljiv natanko tedaj, ko je $\operatorname{rang}[A \mid \vec{b}] = \operatorname{rang} A = r$; tedaj ima pri $r = n$ natanko eno rešitev, pri $r < n$ pa neskončno rešitev z $n - r$ parametri.« -/
theorem izpit2_izrek {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) :
    ((∃ x, A *ᵥ x = b) ↔ (raz A b).rank = A.rank) ∧
    ((∃ x, A *ᵥ x = b) → (A.rank = n → ∃! x, A *ᵥ x = b) ∧
      (A.rank < n → {x | A *ᵥ x = b}.Infinite ∧
        ∃ (p : Fin n → ℝ) (v : Fin (n - A.rank) → Fin n → ℝ), LinearIndependent ℝ v ∧
          ∀ x, A *ᵥ x = b ↔ ∃ t : Fin (n - A.rank) → ℝ, x = p + ∑ i, t i • v i)) := by
  obtain ⟨h1, h2, h3⟩ := kronecker_capelli A b
  exact ⟨h1, fun h => ⟨h2 (h1.mp h), h3 (h1.mp h)⟩⟩

example := ((izpit2_izrek (1 : Matrix (Fin 2) (Fin 2) ℝ) 0).2 ⟨0, by simp⟩).1 rang_enotske
example := ((izpit2_izrek (0 : Matrix (Fin 2) (Fin 2) ℝ) 0).2 ⟨0, by simp⟩).2 (by simp)

/-- Izpit 2, Ax je linearna kombinacija stolpcev.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#izpit-2-stolpci
besedilo: »$A\vec{x} = x_1\vec{s}_1 + \dots + x_n\vec{s}_n$, kjer so $\vec{s}_j$ stolpci matrike $A$. Rešitev obstaja natanko tedaj, ko je $\vec{b}$ linearna kombinacija stolpcev.« -/
theorem izpit2_stolpci {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) :
    (∀ x, A *ᵥ x = ∑ j, x j • A.col j) ∧ ((∃ x, A *ᵥ x = b) ↔ ∃ x : Fin n → ℝ, b = ∑ j, x j • A.col j) := by
  refine ⟨(dokaz_kc A b).1, exists_congr fun x => ?_⟩
  rw [(dokaz_kc A b).1 x, eq_comm]

/-- Izpit 2, rang dodanega stolpca.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#izpit-2-dodani-stolpec
besedilo: »Če je $\vec{b}$ linearna kombinacija stolpcev, dodani stolpec ni linearno neodvisen od njih in rang se ne poveča. Če ni, je največja neodvisna množica stolpcev $A$, dopolnjena z $\vec{b}$, še vedno neodvisna, zato je $\operatorname{rang}[A \mid \vec{b}] = \operatorname{rang} A + 1$.« -/
theorem izpit2_dodani_stolpec {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) :
    (b ∈ Submodule.span ℝ (Set.range A.col) → (raz A b).rank = A.rank) ∧
    (b ∉ Submodule.span ℝ (Set.range A.col) →
      (∀ s : Set (Fin m → ℝ), s ⊆ Set.range A.col → LinearIndepOn ℝ id s → LinearIndepOn ℝ id (insert b s)) ∧
        (raz A b).rank = A.rank + 1) := by
  rw [← resljiv_span]
  refine ⟨(rang_raz A b).1, fun h => ⟨fun s hs hi => ?_, (rang_raz A b).2 h⟩⟩
  rw [resljiv_span] at h
  exact hi.id_insert fun hb => h (Submodule.span_mono hs hb)

example := (izpit2_dodani_stolpec (0 : Matrix (Fin 1) (Fin 1) ℝ) 0).1 (Submodule.zero_mem _)
example := (izpit2_dodani_stolpec (0 : Matrix (Fin 1) (Fin 1) ℝ) 1).2 (by
  rw [← resljiv_span]; rintro ⟨x, hx⟩; have := congrFun hx 0; simp at this)

/-- Izpit 2, tri enačbe s petimi neznankami.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#izpit-2-tri-pet
besedilo: »4. Sistem treh enačb s petimi neznankami: $r \le \min(3, 5) = 3 < 5$. Če je rešljiv, ima vsaj $5 - 3 = 2$ prosta parametra, torej neskončno rešitev; natanko ene rešitve ne more imeti (lahko pa je protisloven).« -/
theorem izpit2_tri_pet (A : Matrix (Fin 3) (Fin 5) ℝ) (b : Fin 3 → ℝ) : A.rank ≤ min 3 5 ∧ min 3 5 = 3 ∧
    ((∃ x, A *ᵥ x = b) → 2 ≤ 5 - A.rank ∧ {x | A *ᵥ x = b}.Infinite) ∧ (¬ ∃! x, A *ᵥ x = b) ∧
    ∃ (C : Matrix (Fin 3) (Fin 5) ℝ) (d : Fin 3 → ℝ), ¬ ∃ x, C *ᵥ x = d := by
  have hr : A.rank ≤ 3 := A.rank_le_height
  refine ⟨(rang A 1).1, by norm_num, fun h => ⟨by omega, ?_⟩, fun h => ?_, 0, 1, ?_⟩
  · exact ((kronecker_capelli A b).2.2 ((kronecker_capelli A b).1.mp h) (by omega)).1
  · have := ((ena_resitev A b).mpr h).2; omega
  · rintro ⟨x, hx⟩; have := congrFun hx 0; simp at this

example := (izpit2_tri_pet 0 0).2.2.1 ⟨0, by simp⟩

/-- Izpit 2, homogeni sistem treh enačb s petimi neznankami.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#izpit-2-homogen
besedilo: »5. Homogen sistem je vedno rešljiv ($\vec{x} = \vec{0}$), in ker je $r \le 3 < 5$, ima še netrivialne rešitve.« -/
theorem izpit2_homogen (A : Matrix (Fin 3) (Fin 5) ℝ) : A *ᵥ (0 : Fin 5 → ℝ) = 0 ∧ A.rank ≤ 3 ∧
    ∃ x, x ≠ 0 ∧ A *ᵥ x = 0 :=
  ⟨Matrix.mulVec_zero A, A.rank_le_height, (netrivialna A).mpr (lt_of_le_of_lt A.rank_le_height (by norm_num))⟩

/-! ## Na sliki: premici v ravnini -/

/-- Pomožno: meje rangov za dve premici (prva normala je neničelna).
pomozno -/
theorem premici_rang (A : Matrix (Fin 2) (Fin 2) ℝ) (b : Fin 2 → ℝ) (h : A 0 ≠ 0) :
    1 ≤ A.rank ∧ A.rank ≤ 2 ∧ (raz A b).rank ≤ 2 := by
  refine ⟨?_, A.rank_le_width, (raz A b).rank_le_height⟩
  rw [Nat.one_le_iff_ne_zero]
  intro h0
  apply h
  have hk := dim_jedra A
  rw [h0, zero_add] at hk
  have htop : LinearMap.ker A.mulVecLin = ⊤ := Submodule.eq_top_of_finrank_eq (by rw [hk, Module.finrank_fin_fun])
  ext j
  have hm : (Pi.single j 1 : Fin 2 → ℝ) ∈ LinearMap.ker A.mulVecLin := htop ▸ Submodule.mem_top
  have := congrFun (LinearMap.mem_ker.mp hm) 0
  simpa using this

/-- Premici se sekata v eni točki natanko tedaj, ko sta ranga 2.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#premici-se-sekata
besedilo: »Premici se sekata: $\operatorname{rang} A = \operatorname{rang}[A \mid \vec{b}] = 2$.« -/
theorem premici_se_sekata (A : Matrix (Fin 2) (Fin 2) ℝ) (b : Fin 2 → ℝ) :
    (∃! x, A *ᵥ x = b) ↔ A.rank = 2 ∧ (raz A b).rank = 2 := by
  rw [← ena_resitev]; omega

/-- Vzporedni različni premici (brez skupne točke).
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#premici-vzporedni
besedilo: »Premici sta vzporedni in različni: $\operatorname{rang} A = 1$, $\operatorname{rang}[A \mid \vec{b}] = 2$.« -/
theorem premici_vzporedni (A : Matrix (Fin 2) (Fin 2) ℝ) (b : Fin 2 → ℝ) (h : A 0 ≠ 0) :
    (¬ ∃ x, A *ᵥ x = b) ↔ A.rank = 1 ∧ (raz A b).rank = 2 := by
  obtain ⟨h1, h2, h3⟩ := premici_rang A b h
  constructor
  · intro hn
    have := (rang_raz A b).2 hn
    omega
  · rintro ⟨ha, hb⟩ hx
    have := (rang_raz A b).1 hx
    omega

example := premici_vzporedni (1 : Matrix (Fin 2) (Fin 2) ℝ) 0 (fun h => by simpa using congrFun h 0)

/-- Tri ravnine iz Primera 3.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#tri-ravnine
besedilo: »V Primeru 3 je pri $a \neq 2$ presečišče treh ravnin ena točka. Pri $a = 2$ je $\operatorname{rang} A = 2$: tri ravnine pri $b = 3$ gredo skozi isto premico« -/
theorem tri_ravnine (a b : ℝ) : (a ≠ 2 → ∃! v, P3 a *ᵥ v = ![1, 4, b]) ∧ (P3 2).rank = 2 ∧
    ∀ v, P3 2 *ᵥ v = ![1, 4, 3] ↔ ∃ t : ℝ, v = ![-3, 2, 0] + t • ![7, -3, 1] := by
  refine ⟨fun h => (primer3_splosni a b h).2.2.2.1, P3_rang_2, fun v => ?_⟩
  rw [vek3 v, P3_sistem, primer3_parameter.2.2.1]
  refine exists_congr fun t => ?_
  constructor
  · rintro ⟨h1, h2, h3⟩
    rw [h1, h2, h3]; ext i; fin_cases i <;> simp <;> ring
  · intro h
    have h1 := congrFun h 0; have h2 := congrFun h 1; have h3 := congrFun h 2
    simp at h1 h2 h3
    exact ⟨by linarith, by linarith, h3⟩

example := (tri_ravnine 3 4).1 (by norm_num)

/-! ## Uporaba -/

/-- Matrika sistema za gorenje propana (neznanke a, b, c, d). -/
def Pr : Matrix (Fin 3) (Fin 4) ℝ := !![3, 0, -1, 0; 8, 0, 0, -2; 0, 2, -2, -1]

/-- Urejanje enačbe gorenja propana.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#propan
besedilo: »Ohranitev atomov da homogen sistem: ogljik $3a = c$, vodik $8a = 2d$, kisik $2b = 2c + d$. Neznanke so štiri, rang matrike sistema je $3$, zato je en prost parameter: rešitve so večkratniki ene same. Izberemo $a = 1$: $c = 3$, $d = 4$, $2b = 6 + 4 = 10$, $b = 5$.« -/
theorem propan (a b c d : ℝ) :
    (Pr *ᵥ ![a, b, c, d] = 0 ↔ (3 * a = c ∧ 8 * a = 2 * d ∧ 2 * b = 2 * c + d)) ∧ Pr.rank = 3 ∧
      ((3 * a = c ∧ 8 * a = 2 * d ∧ 2 * b = 2 * c + d) ↔ ∃ t : ℝ, a = t * 1 ∧ b = t * 5 ∧ c = t * 3 ∧ d = t * 4) ∧
      ((a = 1 ∧ 3 * a = c ∧ 8 * a = 2 * d ∧ 2 * b = 2 * c + d) ↔ (a = 1 ∧ c = 3 ∧ d = 4 ∧ b = 5)) ∧
      (2 * 3 + 4 : ℝ) = 6 + 4 ∧ (6 + 4 : ℝ) = 10 := by
  refine ⟨?_, ?_, ⟨fun ⟨h, k, l⟩ => ⟨a, by linarith, by linarith, by linarith, by linarith⟩, ?_⟩, ⟨?_, ?_⟩,
    by norm_num, by norm_num⟩
  · simp only [Pr, funext_iff, Fin.forall_fin_succ, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
    simp
    constructor
    · rintro ⟨h, k, l⟩; exact ⟨by linarith, by linarith, by linarith⟩
    · rintro ⟨h, k, l⟩; exact ⟨by linarith, by linarith, by linarith⟩
  · have h := rang_razcep (1 : Matrix (Fin 3) (Fin 3) ℝ) Pr 1
      !![0, 0, 0; -1, -1 / 4, 1 / 2; -1, 0, 0; 0, -1 / 2, 0] (by simp) (by
        ext i j; fin_cases i <;> fin_cases j <;> norm_num [Pr, Matrix.mul_apply, Fin.sum_univ_four])
    rwa [Matrix.one_mul] at h
  · rintro ⟨t, rfl, rfl, rfl, rfl⟩; exact ⟨by ring, by ring, by ring⟩
  · rintro ⟨rfl, h, k, l⟩; exact ⟨rfl, by linarith, by linarith, by linarith⟩
  · rintro ⟨rfl, rfl, rfl, rfl⟩; norm_num

/-! ## Korak za korakom -/

/-- Korak 3 Gauss-Jordanove metode.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#korak-3
besedilo: »$V_2 - 3V_1$: $3 - 3 = 0$, $2 - 3 \cdot (-1) = 5$, $7 - 3 \cdot (-1) = 10$.« -/
theorem korak_3 (x y : ℝ) : (3 - 3 : ℝ) = 0 ∧ (2 - 3 * (-1) : ℝ) = 5 ∧ (7 - 3 * (-1) : ℝ) = 10 ∧
    ((x - y = -1 ∧ 3 * x + 2 * y = 7) ↔ (x - y = -1 ∧ 0 * x + 5 * y = 10)) := by
  refine ⟨by norm_num, by norm_num, by norm_num, ⟨fun ⟨h, k⟩ => ⟨h, by linarith⟩, fun ⟨h, k⟩ => ⟨h, by linarith⟩⟩⟩

/-- Korak 6 in 7: rešitev, preizkus, rang.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#korak-7
besedilo: »7. Preizkus: $3 \cdot 1 + 2 \cdot 2 = 7$ in $1 - 2 = -1$. Rang je $2 = n$, rešitev je ena sama.« -/
theorem korak_7 (x y : ℝ) : (3 * 1 + 2 * 2 : ℝ) = 7 ∧ (1 - 2 : ℝ) = -1 ∧ (!![3, 2; 1, (-1 : ℝ)]).rank = 2 ∧
    ((3 * x + 2 * y = 7 ∧ x - y = -1) ↔ (x = 1 ∧ y = 2)) := by
  refine ⟨by norm_num, by norm_num, (rang (1 : Matrix (Fin 2) (Fin 2) ℝ) _).2.mpr ?_,
    ⟨fun ⟨h, k⟩ => ⟨by linarith, by linarith⟩, ?_⟩⟩
  · norm_num [Matrix.det_fin_two_of]
  · rintro ⟨rfl, rfl⟩; norm_num

/-! ## Bolj natančno -/

/-- Množenje z obrnljivo matriko ohrani rešitve.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#elementarna-matrika
besedilo: »Iz $A\vec{x} = \vec{b}$ sledi $EA\vec{x} = E\vec{b}$, iz tega pa z množenjem z $E^{-1}$ spet $A\vec{x} = \vec{b}$. Sistema sta torej ekvivalentna.« -/
theorem elementarna_matrika {m n : ℕ} (E : Matrix (Fin m) (Fin m) ℝ) (hE : E.det ≠ 0)
    (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) (x : Fin n → ℝ) :
    A *ᵥ x = b ↔ (E * A) *ᵥ x = E *ᵥ b := by
  constructor
  · intro h; rw [← Matrix.mulVec_mulVec, h]
  · intro h
    have := congrArg (E⁻¹ *ᵥ ·) h
    simpa [Matrix.mulVec_mulVec, ← Matrix.mul_assoc, Matrix.nonsing_inv_mul E (isUnit_iff_ne_zero.mpr hE)] using this

example := elementarna_matrika (1 : Matrix (Fin 2) (Fin 2) ℝ) (by simp) (1 : Matrix (Fin 2) (Fin 2) ℝ) 0 0

/-- Struktura množice rešitev, razsežnost jedra in jedro iz Primera 3.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#struktura
besedilo: »Rešitve homogenega sistema tvorijo vektorski podprostor (jedro, $\ker A$) dimenzije $n - \operatorname{rang} A$ (izrek o rangu in ničnosti). V Primeru 3 ($a = 2$, $b = 3$) je $\vec{x}_p = (-3, 2, 0)$, jedro pa je premica, ki jo razpenja $(7, -3, 1)$.« -/
theorem struktura {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) :
    (∀ x, x ∈ LinearMap.ker A.mulVecLin ↔ A *ᵥ x = 0) ∧
      Module.finrank ℝ (LinearMap.ker A.mulVecLin) = n - A.rank ∧
      P3 2 *ᵥ ![-3, 2, 0] = ![1, 4, 3] ∧ LinearMap.ker (P3 2).mulVecLin = Submodule.span ℝ {![7, -3, 1]} := by
  refine ⟨fun x => Iff.rfl, by have := dim_jedra A; omega, (P3_sistem _ _ _ _ _).mpr (by norm_num), ?_⟩
  have hp : P3 2 *ᵥ ![-3, 2, 0] = ![1, 4, 3] := (P3_sistem _ _ _ _ _).mpr (by norm_num)
  ext v
  rw [Submodule.mem_span_singleton, LinearMap.mem_ker, Matrix.mulVecLin_apply]
  have h1 := (tri_ravnine 0 0).2.2 (![-3, 2, 0] + v)
  rw [Matrix.mulVec_add, hp, add_eq_left] at h1
  rw [h1]
  exact exists_congr fun t => by rw [add_right_inj, eq_comm]

/-- Bolj natančno: Kronecker-Capelli.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#kc-bolj-natancno
besedilo: »$A\vec{x} = \vec{b}$ je rešljiv natanko tedaj, ko je $\vec{b}$ linearna kombinacija stolpcev matrike $A$, saj je $A\vec{x} = x_1\vec{s}_1 + \dots + x_n\vec{s}_n$ ($\vec{s}_j$ so stolpci). To pomeni, da dodajanje stolpca $\vec{b}$ ne poveča dimenzije prostora stolpcev, torej $\operatorname{rang}[A \mid \vec{b}] = \operatorname{rang} A$.« -/
theorem kc_bolj_natancno {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) :
    (∀ x, A *ᵥ x = ∑ j, x j • A.col j) ∧
      ((∃ x, A *ᵥ x = b) ↔ b ∈ Submodule.span ℝ (Set.range A.col)) ∧
      ((∃ x, A *ᵥ x = b) ↔ Submodule.span ℝ (Set.range (raz A b).col) = Submodule.span ℝ (Set.range A.col)) ∧
      ((∃ x, A *ᵥ x = b) ↔ (raz A b).rank = A.rank) := by
  refine ⟨(dokaz_kc A b).1, resljiv_span A b, ?_, (kronecker_capelli A b).1⟩
  rw [resljiv_span, raz_col]
  exact ⟨fun h => Submodule.span_insert_eq_span h, fun h => h ▸ Submodule.subset_span (Set.mem_insert _ _)⟩

/-- Majhna determinanta dobro pogojene matrike.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#majhna-determinanta
besedilo: »matrika $0{,}1\,I$ reda $10$ ima $\det = 10^{-10}$« -/
theorem majhna_determinanta : ((0.1 : ℝ) • (1 : Matrix (Fin 10) (Fin 10) ℝ)).det = 10 ^ (-10 : ℤ) := by
  rw [Matrix.det_smul, Matrix.det_one, Fintype.card_fin]; norm_num

/-! ## Preveri se -/

/-- Kviz 1: večji rang razširjene matrike pomeni, da neka kombinacija enačb da 0 = c s c ≠ 0.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#kviz-protislovje
besedilo: »Rang razširjene matrike je večji, kar pomeni vrstico oblike $0 = c$ s $c \neq 0$, torej protislovje.« -/
theorem kviz_protislovje {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) (h : A.rank < (raz A b).rank) :
    (∃ (y : Fin m → ℝ) (c : ℝ), y ᵥ* A = 0 ∧ y ⬝ᵥ b = c ∧ c ≠ 0) ∧ ¬ ∃ x, A *ᵥ x = b := by
  have hn := protisloven A b h
  refine ⟨?_, hn⟩
  rw [resljiv_span] at hn
  obtain ⟨f, hf, hle⟩ := Submodule.exists_le_ker_of_notMem hn
  have hfv : ∀ v : Fin m → ℝ, (fun i => f (Pi.single i 1)) ⬝ᵥ v = f v := by
    intro v
    conv_rhs => rw [← Finset.univ_sum_single v]
    rw [map_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    have : (Pi.single i (v i) : Fin m → ℝ) = v i • Pi.single i 1 := by
      rw [← Pi.single_smul]; simp
    rw [this, map_smul, smul_eq_mul, mul_comm]
  refine ⟨fun i => f (Pi.single i 1), f b, ?_, hfv b, hf⟩
  ext j
  exact (hfv (A.col j)).trans (hle (Submodule.subset_span ⟨j, rfl⟩))

example := kviz_protislovje (0 : Matrix (Fin 1) (Fin 1) ℝ) 1 prica_protisloven

/-- Kviz 2: število prostih parametrov.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#kviz-parametri
besedilo: »Število prostih parametrov je $n - r = 4 - 2 = 2$.« -/
theorem kviz_parametri {m : ℕ} (A : Matrix (Fin m) (Fin 4) ℝ) (h : A.rank = 2) :
    Module.finrank ℝ (LinearMap.ker A.mulVecLin) = 4 - 2 ∧ 4 - 2 = 2 := by
  have := dim_jedra A; omega

example := kviz_parametri (I1 5) I1_rang_5

/-- Kviz 3.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#kviz-sistem
besedilo: »Seštejemo enačbi: $2x = 6$, $x = 3$, nato $y = 5 - 3 = 2$. Preizkus: $3 - 2 = 1$.« -/
theorem kviz_sistem (x y : ℝ) : ((x + y = 5 ∧ x - y = 1) ↔ (2 * x = 6 ∧ y = 5 - x)) ∧ (2 * x = 6 ↔ x = 3) ∧
    ((x + y = 5 ∧ x - y = 1) ↔ (x = 3 ∧ y = 2)) ∧ (5 - 3 : ℝ) = 2 ∧ (3 - 2 : ℝ) = 1 := by
  refine ⟨⟨fun ⟨h, k⟩ => ⟨by linarith, by linarith⟩, fun ⟨h, k⟩ => ⟨by linarith, by linarith⟩⟩,
    ⟨fun h => by linarith, fun h => by linarith⟩,
    ⟨fun ⟨h, k⟩ => ⟨by linarith, by linarith⟩, ?_⟩, by norm_num, by norm_num⟩
  rintro ⟨rfl, rfl⟩; norm_num

/-- Orodje pri Primeru 2: polna ranga dasta natanko eno rešitev.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#formula-2
besedilo: »Ena rešitev, če $\operatorname{rang} A = \operatorname{rang}[A \mid \vec{b}] = n$.« -/
theorem formula_2 {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ)
    (h : A.rank = (raz A b).rank ∧ (raz A b).rank = n) : ∃! x, A *ᵥ x = b :=
  (ena_resitev A b).mp ⟨h.1.symm, h.1.trans h.2⟩

example := formula_2 (1 : Matrix (Fin 2) (Fin 2) ℝ) 0 ⟨(raz_nicla 1).symm, (raz_nicla 1).trans rang_enotske⟩

/-- Orodje pri Primeru 3: rešljivost in število prostih parametrov.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-enacb#formula-3
besedilo: »Kronecker-Capelli: rešljiv $\iff \operatorname{rang} A = \operatorname{rang}[A \mid \vec{b}]$; število prostih parametrov je $n - r$.« -/
theorem formula_3 {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) :
    ((∃ x, A *ᵥ x = b) ↔ A.rank = (raz A b).rank) ∧
      Module.finrank ℝ (LinearMap.ker A.mulVecLin) = n - A.rank :=
  ⟨(povzetek_kc A b).1, (struktura A).2.1⟩

end Evklid.Lekcije.UNI_ULFKKT_MAT.SistemiLinearnihEnacb
