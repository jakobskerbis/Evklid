/-
vir: content/lessons/UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov.md
sha256: e121fe6973624a6d24ac446059ef7b251ddbd481ef73b06a0bb3c43b17e201a2
Model: matrike so `Matrix (Fin n) (Fin n) ℝ`, indeksi v Leanu se začnejo z 0. `JeLU A L U` je definicija LU razcepa, `Dm A k` je Dₖ. Norma vektorja je
največja absolutna vrednost komponente, norma matrike največja vsota absolutnih vrednosti v vrstici (dokazano v `norma_vektorja`, `norma_matrike`). `jac A b` in
`gs A b` sta koraka Jacobijeve in Gauss-Seidlove metode, `F^[k] x₀` je približek po k korakih, `qD A` je q iz izreka. ρ(G) je spektralni radij matrike nad ℂ (v razširjenih
nenegativnih številih). Število operacij je vsota po korakih postopka, kot jo opiše docstring, ne model programa. Zaokroževanje na tri mesta je `Z3`. Enote so izpuščene.
Ni v Leanu: zgodbe in ali podane enačbe opisujejo resnični pojav (razen povprečja sosed v Primeru 2), dejavnik 3 pri ceni inverza in da prinese več napak, natančnost
računalniškega računa na splošno, redke matrike, zapolnjevanje ničel in poraba pomnilnika, trditve o uporabi v stroki, geometrijski opis premic (dokazani so premiki presečišča),
da en Gauss-Seidlov korak zaleže za približno dva Jacobijeva (dokazano je ρ_GS = ρ_J²), risbi in skica kot sliki, nasveti v kvizu (izbira metode).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_NUMVAR.NumericnoResevanjeSistemov

open Matrix Finset Filter Topology

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

/-- Spodnje trikotna matrika z enicami na diagonali. -/
def Sp {n : ℕ} (L : Matrix (Fin n) (Fin n) ℝ) : Prop := (∀ i j, i < j → L i j = 0) ∧ ∀ i, L i i = 1

/-- Zgornje trikotna matrika. -/
def Zg {n : ℕ} (U : Matrix (Fin n) (Fin n) ℝ) : Prop := ∀ i j, j < i → U i j = 0

/-- LU razcep matrike A. -/
def JeLU {n : ℕ} (A L U : Matrix (Fin n) (Fin n) ℝ) : Prop := Sp L ∧ Zg U ∧ A = L * U

/-- Vodilna glavna poddeterminanta velikosti k. -/
noncomputable def Dm {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (k : ℕ) (h : k ≤ n) : ℝ := (A.submatrix (Fin.castLE h) (Fin.castLE h)).det

/-- Število občutljivosti (norma matrike je največja vsota absolutnih vrednosti v vrstici). -/
noncomputable def kap {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : ℝ := ‖A‖ * ‖A⁻¹‖

/-- Korak Jacobijeve metode. -/
noncomputable def jac {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (b x : Fin n → ℝ) (i : Fin n) : ℝ :=
  1 / A i i * (b i - ∑ j ∈ univ.erase i, A i j * x j)

/-- Korak Gauss-Seidlove metode: za j < i je že vstavljena nova vrednost. -/
noncomputable def gs {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (b x : Fin n → ℝ) (i : Fin n) : ℝ :=
  1 / A i i * (b i - ∑ j : Fin n, if _h : j < i then A i j * gs A b x j else if i < j then A i j * x j else 0)
termination_by i

/-- Stroga diagonalna dominantnost. -/
def SDD {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : Prop := ∀ i, ∑ j ∈ univ.erase i, |A i j| < |A i i|

/-- Največje razmerje q. -/
noncomputable def qD {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : ℝ := ⨆ i, 1 / |A i i| * ∑ j ∈ univ.erase i, |A i j|

/-- Spektralni radij realne matrike (največja absolutna vrednost kompleksnih lastnih vrednosti). -/
noncomputable def rho {n : ℕ} (G : Matrix (Fin n) (Fin n) ℝ) : ENNReal := spectralRadius ℂ (G.map ((↑) : ℝ → ℂ))

/-- Spodnji trikotnik z diagonalo. -/
def spod {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : Matrix (Fin n) (Fin n) ℝ := Matrix.of fun i j => if j ≤ i then A i j else 0

/-- Pretoki med halami. -/
noncomputable def Ha : Matrix (Fin 3) (Fin 3) ℝ := !![4, -1, 0; -2, 4.5, -1; 0, -2, 4.5]

/-- Viri v halah. -/
noncomputable def bH : Fin 3 → ℝ := ![160, 50, 55]

/-- Matrika lakirnice. -/
noncomputable def La : Matrix (Fin 2) (Fin 2) ℝ := !![1, 1; 1, 1.01]

/-! ## Trikotni sistemi in LU razcep -/

/-- pomozno -/
theorem vs_zg {n : ℕ} {U : Matrix (Fin n) (Fin n) ℝ} (hU : Zg U) (x : Fin n → ℝ) (i : Fin n) :
    (U *ᵥ x) i = U i i * x i + ∑ j ∈ Ioi i, U i j * x j := by
  have : (U *ᵥ x) i = ∑ j ∈ insert i (Ioi i), U i j * x j := by
    refine (Finset.sum_subset (f := fun j => U i j * x j) (subset_univ _) fun j _ hj => ?_).symm
    simp only [mem_insert, mem_Ioi, not_or, not_lt] at hj
    rw [hU i j (lt_of_le_of_ne hj.2 hj.1), zero_mul]
  rw [this, Finset.sum_insert (by simp)]

/-- pomozno -/
theorem vs_sp {n : ℕ} {L : Matrix (Fin n) (Fin n) ℝ} (hL : Sp L) (x : Fin n → ℝ) (i : Fin n) :
    (L *ᵥ x) i = x i + ∑ j ∈ Iio i, L i j * x j := by
  have : (L *ᵥ x) i = ∑ j ∈ insert i (Iio i), L i j * x j := by
    refine (Finset.sum_subset (f := fun j => L i j * x j) (subset_univ _) fun j _ hj => ?_).symm
    simp only [mem_insert, mem_Iio, not_or, not_lt] at hj
    rw [hL.1 i j (lt_of_le_of_ne hj.2 (Ne.symm hj.1)), zero_mul]
  rw [this, Finset.sum_insert (by simp), hL.2 i, one_mul]

/-- Razlaga 2, obratno vstavljanje: pri zgornje trikotni matriki z neničelno diagonalo je xᵢ določen z neznankami pod njim.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#obratno-vstavljanje
besedilo: »Izračunaš jo in vstavljaš proti vrhu. To je **obratno vstavljanje**.« -/
theorem obratno_vstavljanje {n : ℕ} {U : Matrix (Fin n) (Fin n) ℝ} (hU : Zg U) (hd : ∀ i, U i i ≠ 0) (x y : Fin n → ℝ) :
    U *ᵥ x = y ↔ ∀ i, x i = (y i - ∑ j ∈ Ioi i, U i j * x j) / U i i := by
  rw [funext_iff]
  refine forall_congr' fun i => ?_
  rw [vs_zg hU, eq_div_iff (hd i)]
  constructor <;> intro h <;> linarith

/-- pomozno -/
theorem zg1 : Zg (1 : Matrix (Fin 2) (Fin 2) ℝ) := fun _ _ h => Matrix.one_apply_ne h.ne'

/-- pomozno -/
theorem sp1 : Sp (1 : Matrix (Fin 2) (Fin 2) ℝ) := ⟨fun _ _ h => Matrix.one_apply_ne h.ne, fun _ => Matrix.one_apply_eq _⟩

example := obratno_vstavljanje (U := (1 : Matrix (Fin 2) (Fin 2) ℝ)) zg1 (fun i => by simp) ![1, 2] ![1, 2]

/-- Razlaga 2, direktno vstavljanje pri spodnje trikotni matriki z enicami na diagonali.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#direktno-vstavljanje
besedilo: »Pri spodnje trikotni matriki začneš zgoraj (**direktno vstavljanje**).« -/
theorem direktno_vstavljanje {n : ℕ} {L : Matrix (Fin n) (Fin n) ℝ} (hL : Sp L) (y b : Fin n → ℝ) :
    L *ᵥ y = b ↔ ∀ i, y i = b i - ∑ j ∈ Iio i, L i j * y j := by
  rw [funext_iff]
  refine forall_congr' fun i => ?_
  rw [vs_sp hL]
  constructor <;> intro h <;> linarith

example := direktno_vstavljanje sp1 ![1, 2] ![1, 2]

/-- Razlaga 2: v vrstici z i že znanimi neznankami je i množenj, i odštevanj in eno deljenje, skupaj n² operacij.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#operacije-trikotni
besedilo: »Za $n$ neznank potrebuješ približno $n^2$ računskih operacij.« -/
theorem operacije_trikotni (n : ℕ) : ∑ i ∈ range n, (i + i + 1) = n ^ 2 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Finset.sum_range_succ, ih]; ring

/-- pomozno -/
theorem op_razcep (n : ℕ) : (∑ m ∈ range n, ((m : ℝ) + 2 * (m : ℝ) ^ 2)) = (4 * (n : ℝ) ^ 3 - 3 * (n : ℝ) ^ 2 - n) / 6 := by
  induction n with
  | zero => simp
  | succ n ih => rw [Finset.sum_range_succ, ih]; push_cast; ring

/-- Razlaga 4: na koraku, ko je pod pivotom še m vrstic, je m deljenj, m² množenj in m² odštevanj; vsota deljena z n³ gre proti 2/3.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#operacije-razcep
besedilo: »Razcep stane približno $\frac{2}{3}n^3$ operacij« -/
theorem operacije_razcep : Tendsto (fun n : ℕ => (∑ m ∈ range n, ((m : ℝ) + 2 * (m : ℝ) ^ 2)) / (n : ℝ) ^ 3) atTop (𝓝 (2 / 3)) := by
  have h1 : Tendsto (fun n : ℕ => (1 : ℝ) / n) atTop (𝓝 0) := tendsto_one_div_atTop_nhds_zero_nat
  have h : Tendsto (fun n : ℕ => (2 / 3 : ℝ) - 1 / 2 * (1 / (n : ℝ)) - 1 / 6 * (1 / (n : ℝ)) ^ 2) atTop (𝓝 (2 / 3 - 1 / 2 * 0 - 1 / 6 * 0 ^ 2)) :=
    ((tendsto_const_nhds).sub (h1.const_mul _)).sub ((h1.pow 2).const_mul _)
  norm_num at h
  refine h.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with n hn
  have : (n : ℝ) ≠ 0 := by positivity
  rw [op_razcep]; field_simp; ring

/-- Razlaga 4: direktno vstavljanje (brez deljenj, diagonala L so enice) in obratno skupaj stane 2n² − n.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#operacije-desna-stran
besedilo: »vsaka desna stran potem le še približno $2n^2$.« -/
theorem operacije_desna_stran (n : ℕ) : ((∑ i ∈ range n, (i + i) + ∑ i ∈ range n, (i + i + 1) : ℕ) : ℤ) = 2 * (n : ℤ) ^ 2 - n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Finset.sum_range_succ, Finset.sum_range_succ]; push_cast at ih ⊢; linarith

/-- Razlaga 4: 2/3 · 1000³ je okoli 670 milijonov, 2 · 1000² pa 2 milijona.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#operacije-tisoc
besedilo: »Pri tisoč neznankah je to okoli $670$ milijonov proti $2$ milijonoma.« -/
theorem operacije_tisoc : |(2 / 3 * 1000 ^ 3 : ℝ) - 670 * 10 ^ 6| < 5 * 10 ^ 6 ∧ (2 * 1000 ^ 2 : ℝ) = 2 * 10 ^ 6 := by
  constructor
  · rw [abs_lt]; constructor <;> norm_num
  · norm_num

/-- Razlaga 4: pri A = LU je sistem Ax = b enakovreden paru Ly = b, Ux = y.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#dva-koraka
besedilo: »Sistem $Ax = b$ postane $L(Ux) = b$. Rešimo ga v dveh lahkih korakih:« -/
theorem dva_koraka {n : ℕ} {A L U : Matrix (Fin n) (Fin n) ℝ} (h : A = L * U) (x b : Fin n → ℝ) :
    A *ᵥ x = b ↔ ∃ y, L *ᵥ y = b ∧ U *ᵥ x = y := by
  rw [h, ← Matrix.mulVec_mulVec]; simp

example := dva_koraka (A := (1 : Matrix (Fin 2) (Fin 2) ℝ)) (L := 1) (U := 1) (by simp) ![1, 2] ![1, 2]

/-- pomozno -/
theorem dsp {n : ℕ} {L : Matrix (Fin n) (Fin n) ℝ} (hL : Sp L) : L.det = 1 := by
  rw [Matrix.det_of_isLowerTriangular L fun i j h => hL.1 i j h]
  exact Finset.prod_eq_one fun i _ => hL.2 i

/-- pomozno -/
theorem dzg {n : ℕ} {U : Matrix (Fin n) (Fin n) ℝ} (hU : Zg U) : U.det = ∏ i, U i i :=
  Matrix.det_of_isUpperTriangular fun i j h => hU i j h

/-- Izrek o LU, potrebnost in Naloga 2, korak 2: pri A = LU je razcep tudi zgornji levi blok in Dₖ = u₁₁⋯uₖₖ.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#bloki
besedilo: »Determinanta trikotne matrike je zmnožek diagonale, zato je $D_k = u_{11}u_{22}\cdots u_{kk}$.« -/
theorem bloki {n : ℕ} {A L U : Matrix (Fin n) (Fin n) ℝ} (h : JeLU A L U) (k : ℕ) (hk : k ≤ n) :
    JeLU (A.submatrix (Fin.castLE hk) (Fin.castLE hk)) (L.submatrix (Fin.castLE hk) (Fin.castLE hk))
      (U.submatrix (Fin.castLE hk) (Fin.castLE hk)) ∧ Dm A k hk = ∏ i : Fin k, U (Fin.castLE hk i) (Fin.castLE hk i) := by
  obtain ⟨hL, hU, rfl⟩ := h
  have h1 : Sp (L.submatrix (Fin.castLE hk) (Fin.castLE hk)) := ⟨fun i j hij => hL.1 _ _ (by simpa using hij), fun i => hL.2 _⟩
  have h2 : Zg (U.submatrix (Fin.castLE hk) (Fin.castLE hk)) := fun i j hij => hU _ _ (by simpa using hij)
  have h3 : (L * U).submatrix (Fin.castLE hk) (Fin.castLE hk) =
      L.submatrix (Fin.castLE hk) (Fin.castLE hk) * U.submatrix (Fin.castLE hk) (Fin.castLE hk) := by
    ext i j
    simp only [Matrix.submatrix_apply, Matrix.mul_apply]
    refine (Fintype.sum_of_injective (Fin.castLE hk) (Fin.castLE_injective hk) _ _ (fun m hm => ?_) fun m => rfl).symm
    rw [hL.1 _ m ?_, zero_mul]
    by_contra hc
    refine hm ⟨⟨m, lt_of_le_of_lt (Fin.le_def.mp (not_lt.mp hc)) i.2⟩, rfl⟩
  refine ⟨⟨h1, h2, h3⟩, ?_⟩
  unfold Dm
  rw [h3, Matrix.det_mul, dsp h1, dzg h2, one_mul]; rfl

/-- pomozno -/
theorem lu1 : JeLU (1 : Matrix (Fin 2) (Fin 2) ℝ) 1 1 := ⟨sp1, zg1, by simp⟩

example := bloki lu1 1 (by norm_num)

/-- pomozno -/
theorem dmn {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : Dm A n le_rfl = A.det := by
  unfold Dm; congr 1

/-- Izrek o LU, potrebnost: obrnljiva matrika z LU razcepom ima vse Dₖ ≠ 0.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#potreben
besedilo: »Ker je $A$ obrnljiva, noben $u_{ii}$ ni $0$ in tudi $D_k \ne 0$.« -/
theorem potreben {n : ℕ} {A L U : Matrix (Fin n) (Fin n) ℝ} (h : JeLU A L U) (hA : A.det ≠ 0) :
    (∀ i, U i i ≠ 0) ∧ ∀ (k : ℕ) (hk : k ≤ n), Dm A k hk ≠ 0 := by
  have h1 : ∀ i, U i i ≠ 0 := by
    have : A.det = ∏ i, U i i := by rw [h.2.2, Matrix.det_mul, dsp h.1, dzg h.2.1, one_mul]
    rw [this] at hA
    exact fun i => Finset.prod_ne_zero_iff.mp hA i (mem_univ i)
  exact ⟨h1, fun k hk => by rw [(bloki h k hk).2]; exact Finset.prod_ne_zero_iff.mpr fun i _ => h1 _⟩

example := potreben lu1 (by simp)

/-- Izrek o LU: (k+1)-ti pivot je kvocient zaporednih vodilnih poddeterminant (v Leanu se indeksi začnejo z 0).
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#pivot-kvocient
besedilo: »u_{kk} = \frac{D_k}{D_{k-1}}« -/
theorem pivot_kvocient {n : ℕ} {A L U : Matrix (Fin n) (Fin n) ℝ} (h : JeLU A L U) (k : ℕ) (hk : k < n) (h0 : Dm A k hk.le ≠ 0) :
    U ⟨k, hk⟩ ⟨k, hk⟩ = Dm A (k + 1) hk / Dm A k hk.le := by
  rw [eq_div_iff h0, (bloki h (k + 1) hk).2, (bloki h k hk.le).2, Fin.prod_univ_castSucc, mul_comm]
  rfl

example := pivot_kvocient lu1 1 (by norm_num) ((potreben lu1 (by simp)).2 1 (by norm_num))

/-- Izrek o LU, zadostnost: prištevanje večkratnika višje vrstice i nižji vrstici j ne spremeni nobene Dₖ.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#eliminacija-ne-spremeni
besedilo: »Koraki eliminacije $D_k$ ne spremenijo« -/
theorem eliminacija_ne_spremeni {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) {i j : Fin n} (hij : i < j) (c : ℝ) (k : ℕ) (hk : k ≤ n) :
    Dm (A.updateRow j (A j + c • A i)) k hk = Dm A k hk := by
  unfold Dm
  by_cases hj : (j : ℕ) < k
  · have hi : (i : ℕ) < k := lt_trans hij hj
    rw [← Matrix.det_updateRow_add_smul_self (A.submatrix (Fin.castLE hk) (Fin.castLE hk))
      (show (⟨j, hj⟩ : Fin k) ≠ ⟨i, hi⟩ from fun h => hij.ne' (Fin.ext (by simpa using h))) c]
    congr 1
    ext a b
    by_cases ha : a = ⟨j, hj⟩
    · subst ha
      have : Fin.castLE hk ⟨j, hj⟩ = j := rfl
      rw [Matrix.submatrix_apply, this, Matrix.updateRow_self, Matrix.updateRow_self]; rfl
    · rw [Matrix.submatrix_apply, Matrix.updateRow_ne ha, Matrix.updateRow_ne fun h => ha (Fin.ext (by simpa using congrArg Fin.val h))]; rfl
  · congr 1
    ext a b
    rw [Matrix.submatrix_apply, Matrix.updateRow_ne fun h => hj (by rw [← h]; exact a.2)]; rfl

example := eliminacija_ne_spremeni (1 : Matrix (Fin 2) (Fin 2) ℝ) (i := 0) (j := 1) (by decide) 3 1 (by norm_num)

/-- Izrek o LU, zadostnost (indukcija po velikosti): če so vse Dₖ ≠ 0, razcep obstaja.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#zadosten
besedilo: »To ni nič in eliminacija se nadaljuje do konca. Množitelji sestavijo $L$.« -/
theorem zadosten : ∀ (n : ℕ) (A : Matrix (Fin n) (Fin n) ℝ), (∀ (k : ℕ) (hk : k ≤ n), 1 ≤ k → Dm A k hk ≠ 0) → ∃ L U, JeLU A L U
  | 0, A, _ => ⟨1, 1, ⟨fun i => i.elim0, fun i => i.elim0⟩, fun i => i.elim0, by ext i; exact i.elim0⟩
  | n + 1, A, h => by
    obtain ⟨L, U, hL, hU, hA⟩ := zadosten n (A.submatrix Fin.castSucc Fin.castSucc) fun k hk h1 => h k (hk.trans n.le_succ) h1
    have hd : (A.submatrix Fin.castSucc Fin.castSucc).det ≠ 0 := by
      rcases Nat.eq_zero_or_pos n with rfl | hn
      · simp
      · exact h n n.le_succ hn
    have hUd : IsUnit U.det := by
      rw [hA, Matrix.det_mul] at hd; exact isUnit_iff_ne_zero.mpr (right_ne_zero_of_mul hd)
    have hLd : IsUnit L.det := by rw [dsp hL]; exact isUnit_one
    set c : Fin n → ℝ := fun i => A i.castSucc (Fin.last n)
    set r : Fin n → ℝ := fun j => A (Fin.last n) j.castSucc
    set u := L⁻¹ *ᵥ c with hu
    set l := r ᵥ* U⁻¹ with hl
    have e1 : L *ᵥ u = c := by rw [hu, Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ hLd, Matrix.one_mulVec]
    have e2 : l ᵥ* U = r := by rw [hl, Matrix.vecMul_vecMul, Matrix.nonsing_inv_mul _ hUd, Matrix.vecMul_one]
    refine ⟨Matrix.of (Fin.lastCases (Fin.snoc l 1 : Fin (n + 1) → ℝ) fun i => (Fin.snoc (L i) 0 : Fin (n + 1) → ℝ)),
      Matrix.of (Fin.lastCases (Fin.snoc (0 : Fin n → ℝ) (A (Fin.last n) (Fin.last n) - ∑ j, l j * u j) : Fin (n + 1) → ℝ)
        fun i => (Fin.snoc (U i) (u i) : Fin (n + 1) → ℝ)), ⟨?_, ?_⟩, ?_, ?_⟩
    · intro i j
      refine Fin.lastCases ?_ (fun i => ?_) i <;> refine Fin.lastCases ?_ (fun j => ?_) j <;> intro hij
      · exact absurd hij (lt_irrefl _)
      · exact absurd hij (not_lt.mpr (Fin.le_last _))
      · simp
      · simpa using hL.1 i j (by simpa using hij)
    · intro i
      refine Fin.lastCases ?_ (fun i => ?_) i
      · simp
      · simpa using hL.2 i
    · intro i j
      refine Fin.lastCases ?_ (fun i => ?_) i <;> refine Fin.lastCases ?_ (fun j => ?_) j <;> intro hij
      · exact absurd hij (lt_irrefl _)
      · simp
      · exact absurd hij (not_lt.mpr (Fin.le_last _))
      · simpa using hU i j (by simpa using hij)
    · ext i j
      refine Fin.lastCases ?_ (fun i => ?_) i <;> refine Fin.lastCases ?_ (fun j => ?_) j
      · simp [Matrix.mul_apply, Fin.sum_univ_castSucc]
      · have := congrFun e2 j
        simp only [Matrix.vecMul, dotProduct] at this
        simp [Matrix.mul_apply, Fin.sum_univ_castSucc, this, r]
      · have := congrFun e1 i
        simp only [Matrix.mulVec, dotProduct] at this
        simp [Matrix.mul_apply, Fin.sum_univ_castSucc, this, c]
      · have := congrFun (congrFun hA i) j
        simp only [Matrix.mul_apply, Matrix.submatrix_apply] at this
        simp [Matrix.mul_apply, Fin.sum_univ_castSucc, this]

example := zadosten 2 1 fun k hk _ => (potreben lu1 (by simp)).2 k hk

/-- pomozno -/
theorem trik_id {n : ℕ} {L K U V : Matrix (Fin n) (Fin n) ℝ} (hL : Sp L) (hK : Sp K) (hU : Zg U) (hV : Zg V) (hd : U.det ≠ 0)
    (h : L * U = K * V) : K⁻¹ * L = V * U⁻¹ ∧ K⁻¹ * L = 1 := by
  have uK : IsUnit K.det := by rw [dsp hK]; exact isUnit_one
  have uU : IsUnit U.det := isUnit_iff_ne_zero.mpr hd
  have e : K⁻¹ * L = V * U⁻¹ := by
    calc K⁻¹ * L = K⁻¹ * (L * U) * U⁻¹ := by rw [Matrix.mul_assoc, Matrix.mul_assoc, Matrix.mul_nonsing_inv _ uU, Matrix.mul_one]
      _ = K⁻¹ * (K * V) * U⁻¹ := by rw [h]
      _ = V * U⁻¹ := by rw [← Matrix.mul_assoc K⁻¹, Matrix.nonsing_inv_mul _ uK, Matrix.one_mul]
  refine ⟨e, ?_⟩
  let _ := Matrix.invertibleOfIsUnitDet K uK
  let _ := Matrix.invertibleOfIsUnitDet U uU
  have bK : (K⁻¹).BlockTriangular OrderDual.toDual := Matrix.blockTriangular_inv_of_blockTriangular (M := K) fun i j hij => hK.1 i j hij
  have bU : (U⁻¹).BlockTriangular id := Matrix.blockTriangular_inv_of_blockTriangular (M := U) fun i j hij => hU i j hij
  have b1 : (K⁻¹ * L).BlockTriangular OrderDual.toDual := bK.mul fun i j hij => hL.1 i j hij
  have b2 : (K⁻¹ * L).BlockTriangular id := by rw [e]; exact Matrix.BlockTriangular.mul (fun i j hij => hV i j hij) bU
  have off : ∀ i j, i ≠ j → (K⁻¹ * L) i j = 0 := fun i j hij => (lt_or_gt_of_ne hij).elim (fun h => b1 h) fun h => b2 h
  have hm : K * (K⁻¹ * L) = L := by rw [← Matrix.mul_assoc, Matrix.mul_nonsing_inv _ uK, Matrix.one_mul]
  ext i j
  by_cases hij : i = j
  · subst hij
    have := congrFun (congrFun hm i) i
    rw [Matrix.mul_apply, Finset.sum_eq_single i (fun m _ hmi => by rw [off m i hmi, mul_zero]) (by simp), hK.2, hL.2, one_mul] at this
    rw [this, Matrix.one_apply_eq]
  · rw [off i j hij, Matrix.one_apply_ne hij]

/-- Izrek o LU, enoličnost, in Naloga 2, korak 4: iz L₁U₁ = L₂U₂ sledi L₂⁻¹L₁ = U₂U₁⁻¹ = I in razcepa se ujemata.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#enolicnost
besedilo: »Iz $L_1U_1 = L_2U_2$ sledi $L_2^{-1}L_1 = U_2U_1^{-1}$.« -/
theorem enolicnost {n : ℕ} {A L K U V : Matrix (Fin n) (Fin n) ℝ} (hA : A.det ≠ 0) (h1 : JeLU A L U) (h2 : JeLU A K V) :
    K⁻¹ * L = V * U⁻¹ ∧ K⁻¹ * L = 1 ∧ L = K ∧ U = V := by
  have hd : U.det ≠ 0 := by rw [h1.2.2, Matrix.det_mul] at hA; exact right_ne_zero_of_mul hA
  have h := trik_id h1.1 h2.1 h1.2.1 h2.2.1 hd (h1.2.2.symm.trans h2.2.2)
  have uK : IsUnit K.det := by rw [dsp h2.1]; exact isUnit_one
  have e : L = K := by
    have := congrArg (K * ·) h.2
    simpa [← Matrix.mul_assoc, Matrix.mul_nonsing_inv _ uK] using this
  refine ⟨h.1, h.2, e, ?_⟩
  have := h1.2.2.symm.trans h2.2.2
  rw [e] at this
  simpa [← Matrix.mul_assoc, Matrix.nonsing_inv_mul _ uK] using congrArg (K⁻¹ * ·) this

example := enolicnost (by simp) lu1 lu1

/-- Izrek o obstoju in enoličnosti LU razcepa.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#izrek-lu
besedilo: »LU razcep z enicami na diagonali $L$ obstaja natanko tedaj, ko je $D_k \ne 0$ za vse $k = 1, \dots, n$. Tedaj je en sam.« -/
theorem izrek_lu {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (hA : A.det ≠ 0) :
    ((∃ L U, JeLU A L U) ↔ ∀ (k : ℕ) (hk : k ≤ n), 1 ≤ k → Dm A k hk ≠ 0) ∧
    ((∀ (k : ℕ) (hk : k ≤ n), 1 ≤ k → Dm A k hk ≠ 0) → ∃! LU : Matrix (Fin n) (Fin n) ℝ × Matrix (Fin n) (Fin n) ℝ, JeLU A LU.1 LU.2) := by
  refine ⟨⟨fun ⟨L, U, h⟩ k hk _ => (potreben h hA).2 k hk, zadosten n A⟩, fun h => ?_⟩
  obtain ⟨L, U, hLU⟩ := zadosten n A h
  exact ⟨(L, U), hLU, fun KV h2 => Prod.ext (enolicnost hA h2 hLU).2.2.1 (enolicnost hA h2 hLU).2.2.2⟩

example := izrek_lu (1 : Matrix (Fin 2) (Fin 2) ℝ) (by simp)

/-- pomozno -/
theorem piv {n : ℕ} : ∀ A : Matrix (Fin n) (Fin n) ℝ, (∀ v, A *ᵥ v = 0 → v = 0) →
    ∃ σ : Equiv.Perm (Fin n), ∃ L U, JeLU (A.submatrix σ id) L U ∧ ∀ i j, |L i j| ≤ 1 := by
  induction n with
  | zero => exact fun A _ => ⟨1, 1, 1, ⟨⟨fun i => i.elim0, fun i => i.elim0⟩, fun i => i.elim0, by ext i; exact i.elim0⟩, fun i => i.elim0⟩
  | succ n ih =>
    intro A hA
    obtain ⟨p, hp⟩ := Finite.exists_max fun i => |A i 0|
    have ha : A p 0 ≠ 0 := by
      intro h0
      have hz : ∀ i, A i 0 = 0 := fun i => abs_nonpos_iff.mp (by simpa [h0] using hp i)
      have := hA (Pi.single 0 1) (by ext i; simp [hz i])
      simpa using congrFun this 0
    set B : Fin (n + 1) → Fin (n + 1) → ℝ := fun i => A (Equiv.swap 0 p i) with hB
    have hB0 : ∀ j, B 0 j = A p j := fun j => by simp [hB]
    set S : Matrix (Fin n) (Fin n) ℝ := Matrix.of fun i j => B i.succ j.succ - B i.succ 0 / A p 0 * A p j.succ with hS
    obtain ⟨τ, L, U, ⟨hL, hU, hLU⟩, hb⟩ := ih S (by
      intro v hv
      set w : Fin (n + 1) → ℝ := Fin.cons (-(∑ j, A p j.succ * v j) / A p 0) v with hw
      have h1 : ∀ i, ∑ j, B i j * w j = 0 := by
        intro i
        refine Fin.cases ?_ (fun i => ?_) i
        · rw [Fin.sum_univ_succ]; simp only [hw, Fin.cons_zero, Fin.cons_succ, hB0]; field_simp; ring
        · have := congrFun hv i
          simp only [Matrix.mulVec, dotProduct, hS, Matrix.of_apply, Pi.zero_apply, sub_mul, Finset.sum_sub_distrib, mul_assoc,
            ← Finset.mul_sum] at this
          rw [Fin.sum_univ_succ]; simp only [hw, Fin.cons_zero, Fin.cons_succ]
          rw [← this]; field_simp; ring
      have h2 : w = 0 := hA w (by
        ext i
        have := h1 (Equiv.swap 0 p i)
        simpa [hB, Matrix.mulVec, dotProduct] using this)
      ext j
      simpa [hw] using congrFun h2 j.succ)
    refine ⟨Equiv.Perm.decomposeFin.symm (p, τ),
      Matrix.of (Fin.cases (Fin.cons 1 0 : Fin (n + 1) → ℝ) fun i => (Fin.cons (B (τ i).succ 0 / A p 0) (L i) : Fin (n + 1) → ℝ)),
      Matrix.of (Fin.cases (fun j => A p j) fun i => (Fin.cons 0 (U i) : Fin (n + 1) → ℝ)), ⟨⟨?_, ?_⟩, ?_, ?_⟩, ?_⟩
    · intro i j
      refine Fin.cases ?_ (fun i => ?_) i <;> refine Fin.cases ?_ (fun j => ?_) j <;> intro hij
      · exact absurd hij (lt_irrefl _)
      · simp
      · exact absurd hij (not_lt.mpr (Fin.zero_le _))
      · simpa using hL.1 i j (by simpa using hij)
    · intro i
      refine Fin.cases ?_ (fun i => ?_) i
      · simp
      · simpa using hL.2 i
    · intro i j
      refine Fin.cases ?_ (fun i => ?_) i <;> refine Fin.cases ?_ (fun j => ?_) j <;> intro hij
      · exact absurd hij (lt_irrefl _)
      · exact absurd hij (not_lt.mpr (Fin.zero_le _))
      · simp
      · simpa using hU i j (by simpa using hij)
    · ext i j
      refine Fin.cases ?_ (fun i => ?_) i
      · simp [Matrix.mul_apply, Fin.sum_univ_succ, Equiv.Perm.decomposeFin_symm_apply_zero]
      · have e : A (Equiv.swap 0 p (τ i).succ) = B (τ i).succ := rfl
        refine Fin.cases ?_ (fun j => ?_) j
        · simp [Matrix.mul_apply, Fin.sum_univ_succ, Equiv.Perm.decomposeFin_symm_apply_succ, e, ha]
        · have := congrFun (congrFun hLU i) j
          simp only [hS, Matrix.submatrix_apply, Matrix.of_apply, Matrix.mul_apply, id] at this
          simp only [Matrix.mul_apply, Fin.sum_univ_succ, Equiv.Perm.decomposeFin_symm_apply_succ, e, Matrix.submatrix_apply, id,
            Matrix.of_apply, Fin.cases_zero, Fin.cases_succ, Fin.cons_zero, Fin.cons_succ]
          rw [← this]; ring
    · intro i j
      refine Fin.cases ?_ (fun i => ?_) i <;> refine Fin.cases ?_ (fun j => ?_) j
      · simp
      · simp
      · simp only [Matrix.of_apply, Fin.cases_succ, Fin.cons_zero]
        rw [abs_div, div_le_one (abs_pos.mpr ha)]; exact hp _
      · simpa using hb i j

/-- Izrek o pivotiranju: za obrnljivo A obstaja permutacijska matrika P (σ.permMatrix), da ima PA razcep LU; ob izbiri največjega elementa so množitelji največ 1.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#izrek-pivotiranje
besedilo: »Za vsako obrnljivo matriko $A$ obstaja permutacijska matrika $P$, da ima $PA$ LU razcep.« -/
theorem izrek_pivotiranje {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (hA : A.det ≠ 0) :
    ∃ σ : Equiv.Perm (Fin n), ∃ L U, JeLU (σ.permMatrix ℝ * A) L U ∧ ∀ i j, |L i j| ≤ 1 := by
  obtain ⟨σ, L, U, h⟩ := piv A fun v hv => Matrix.eq_zero_of_mulVec_eq_zero hA hv
  refine ⟨σ, L, U, ?_⟩
  have e : σ.permMatrix ℝ * A = A.submatrix σ id := by
    unfold Equiv.Perm.permMatrix; exact PEquiv.toMatrix_toPEquiv_mul σ A
  rwa [e]

example := izrek_pivotiranje (1 : Matrix (Fin 2) (Fin 2) ℝ) (by simp)

/-- Izrek o pivotiranju, razlog: če je po korakih eliminacije (zgornje trikotno do stolpca k) od pivotnega mesta navzdol v stolpcu k sama ničla, je determinanta 0.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#nicelni-stolpec
besedilo: »če bi bili na nekem koraku v stolpcu od pivotnega mesta navzdol same ničle, bi bila determinanta $0$« -/
theorem nicelni_stolpec {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (k : Fin n) (h1 : ∀ i j, j < k → j < i → A i j = 0) (h2 : ∀ i, k ≤ i → A i k = 0) :
    A.det = 0 := by
  rw [Matrix.det_apply]
  refine Finset.sum_eq_zero fun σ _ => ?_
  suffices ∃ i, A (σ i) i = 0 by
    obtain ⟨i, hi⟩ := this
    exact (congrArg _ (Finset.prod_eq_zero (f := fun i => A (σ i) i) (mem_univ i) hi)).trans (smul_zero _)
  by_contra hc
  push Not at hc
  have h3 : σ k < k := by by_contra h; exact hc k (h2 _ (not_lt.mp h))
  have h4 : ∀ m : ℕ, ∀ i : Fin n, (i : ℕ) = m → i < k → σ i = i := by
    intro m
    induction m using Nat.strong_induction_on with
    | _ m ih =>
      intro i him hik
      have : σ i ≤ i := by by_contra h; exact hc i (h1 _ i hik (not_le.mp h))
      rcases this.lt_or_eq with h | h
      · exact absurd (σ.injective (ih _ (him ▸ h) (σ i) rfl (h.trans hik))) h.ne
      · exact h
  exact h3.ne (σ.injective (h4 _ (σ k) rfl h3))

example := nicelni_stolpec (0 : Matrix (Fin 2) (Fin 2) ℝ) 0 (fun _ _ _ _ => rfl) (fun _ _ => rfl)

/-! ## Norme in občutljivost -/

/-- Razlaga 7: norma vektorja je največja absolutna vrednost komponente.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#norma-vektorja
besedilo: »Velikost vektorja merimo z največjo absolutno vrednostjo komponente, $\lVert x\rVert = \max_i |x_i|$.« -/
theorem norma_vektorja {n : ℕ} (x : Fin n → ℝ) : ‖x‖ = ⨆ i, |x i| := by
  rw [Pi.norm_def, Finset.sup_univ_eq_ciSup, NNReal.coe_iSup]; simp

/-- Razlaga 7: uporabljena norma matrike je največja vsota absolutnih vrednosti v vrstici.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#norma-matrike
besedilo: »\lVert A\rVert = \max_i \sum_{j=1}^{n} |a_{ij}|« -/
theorem norma_matrike {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : ‖A‖ = ⨆ i, ∑ j, |A i j| := by
  rw [Matrix.linfty_opNorm_def, Finset.sup_univ_eq_ciSup, NNReal.coe_iSup]; simp

/-- Razlaga 7: ‖Ax‖ ≤ ‖A‖‖x‖.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#norma-zmnozka
besedilo: »Zanju velja $\lVert Ax\rVert \le \lVert A\rVert\,\lVert x\rVert$.« -/
theorem norma_zmnozka {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (x : Fin n → ℝ) : ‖A *ᵥ x‖ ≤ ‖A‖ * ‖x‖ := Matrix.linfty_opNorm_mulVec A x

/-- pomozno -/
theorem nm2 (a b c d : ℝ) : ‖!![a, b; c, d]‖ = max (|a| + |b|) (|c| + |d|) := by
  rw [norma_matrike]
  refine le_antisymm (ciSup_le fun i => ?_) (max_le ?_ ?_)
  · fin_cases i <;> simp [Fin.sum_univ_two]
  · exact le_trans (by simp [Fin.sum_univ_two]) (le_ciSup (f := fun i : Fin 2 => ∑ j, |!![a, b; c, d] i j|) (Set.finite_range _).bddAbove 0)
  · exact le_trans (by simp [Fin.sum_univ_two]) (le_ciSup (f := fun i : Fin 2 => ∑ j, |!![a, b; c, d] i j|) (Set.finite_range _).bddAbove 1)

/-- pomozno -/
theorem nv2 (a b : ℝ) : ‖![a, b]‖ = max |a| |b| := by
  refine le_antisymm ((pi_norm_le_iff_of_nonneg (by positivity)).mpr fun i => ?_) (max_le ?_ ?_)
  · fin_cases i <;> simp
  · simpa using norm_le_pi_norm ![a, b] 0
  · simpa using norm_le_pi_norm ![a, b] 1

/-- pomozno -/
theorem inv2 {a b c d a' b' c' d' : ℝ} (h1 : a * a' + b * c' = 1) (h2 : a * b' + b * d' = 0) (h3 : c * a' + d * c' = 0) (h4 : c * b' + d * d' = 1) :
    (!![a, b; c, d])⁻¹ = !![a', b'; c', d'] := by
  refine Matrix.inv_eq_right_inv ?_
  rw [Matrix.mul_fin_two, h1, h2, h3, h4, Matrix.one_fin_two]

/-- Izrek o občutljivosti (tudi Naloga 3 a), z vmesnima neenakostma iz dokaza.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#ocena-obcutljivosti
besedilo: »\frac{\lVert\delta x\rVert}{\lVert x\rVert} \le \kappa(A)\,\frac{\lVert\delta b\rVert}{\lVert b\rVert}« -/
theorem ocena_obcutljivosti {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} (hA : A.det ≠ 0) {x dx b db : Fin n → ℝ} (h1 : A *ᵥ x = b) (hb : b ≠ 0)
    (h2 : A *ᵥ (x + dx) = b + db) :
    dx = A⁻¹ *ᵥ db ∧ ‖dx‖ ≤ ‖A⁻¹‖ * ‖db‖ ∧ 1 / ‖x‖ ≤ ‖A‖ / ‖b‖ ∧ ‖dx‖ / ‖x‖ ≤ kap A * (‖db‖ / ‖b‖) := by
  have hu : IsUnit A.det := isUnit_iff_ne_zero.mpr hA
  have e : A *ᵥ dx = db := by rw [Matrix.mulVec_add, h1] at h2; exact add_left_cancel h2
  have e1 : dx = A⁻¹ *ᵥ db := by rw [← e, Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul _ hu, Matrix.one_mulVec]
  have h3 : ‖dx‖ ≤ ‖A⁻¹‖ * ‖db‖ := by rw [e1]; exact norma_zmnozka _ _
  have hb' : 0 < ‖b‖ := norm_pos_iff.mpr hb
  have hx : 0 < ‖x‖ := norm_pos_iff.mpr fun h => hb (by rw [← h1, h, Matrix.mulVec_zero])
  have h4 : 1 / ‖x‖ ≤ ‖A‖ / ‖b‖ := by
    rw [div_le_div_iff₀ hx hb', one_mul, ← h1]; exact norma_zmnozka _ _
  refine ⟨e1, h3, h4, ?_⟩
  calc ‖dx‖ / ‖x‖ = ‖dx‖ * (1 / ‖x‖) := by ring
    _ ≤ (‖A⁻¹‖ * ‖db‖) * (‖A‖ / ‖b‖) := mul_le_mul h3 h4 (by positivity) (by positivity)
    _ = kap A * (‖db‖ / ‖b‖) := by unfold kap; ring

/-- pomozno -/
theorem dLa : La.det ≠ 0 := by unfold La; rw [Matrix.det_fin_two_of]; norm_num

/-- pomozno -/
theorem iLa : La⁻¹ = !![101, -100; -100, 100] := inv2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

example := ocena_obcutljivosti dLa (x := ![1, 1]) (dx := ![-1, 1]) (b := ![2, 2.01]) (db := ![0, 0.01])
  (by unfold La; ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> norm_num)
  (fun h => by simpa using congrFun h 0)
  (by unfold La; ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> norm_num)

/-- Naloga 3, korak 5: κ(B) ≥ 1 za vsako obrnljivo matriko (velikosti vsaj 1).
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#kapa-vsaj-ena
besedilo: »Manjši ne more biti, saj je $1 = \lVert BB^{-1}\rVert \le \kappa(B)$.« -/
theorem kapa_vsaj_ena {n : ℕ} (B : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ) (hB : B.det ≠ 0) : 1 = ‖B * B⁻¹‖ ∧ ‖B * B⁻¹‖ ≤ kap B := by
  refine ⟨?_, norm_mul_le _ _⟩
  rw [Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hB), norm_one]

example := kapa_vsaj_ena (1 : Matrix (Fin 2) (Fin 2) ℝ) (by simp)

/-- Preveri se, 3. vprašanje: zamenjava vrstic ne spremeni κ.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#kviz-menjava-vrstic
besedilo: »Zamenjava vrstic občutljivosti sistema ne spremeni.« -/
theorem kviz_menjava_vrstic {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (σ : Equiv.Perm (Fin n)) : kap (A.submatrix σ id) = kap A := by
  have h1 : ‖A.submatrix σ id‖ = ‖A‖ := by
    rw [norma_matrike, norma_matrike]
    exact Equiv.iSup_comp (g := fun i => ∑ j, |A i j|) σ
  have h2 : (A.submatrix σ id)⁻¹ = A⁻¹.submatrix id σ := Matrix.inv_submatrix_equiv A σ (Equiv.refl _)
  have h3 : ‖A⁻¹.submatrix id σ‖ = ‖A⁻¹‖ := by
    rw [norma_matrike, norma_matrike]
    exact congrArg _ (funext fun i => Equiv.sum_comp σ fun j => |A⁻¹ i j|)
  unfold kap; rw [h1, h2, h3]

/-- Pogoste napake: formula x = A⁻¹b je pravilna.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#inverz-formula
besedilo: »Formula $x = A^{-1}b$ je pravilna« -/
theorem inverz_formula {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} (hA : A.det ≠ 0) (x b : Fin n → ℝ) : A *ᵥ x = b ↔ x = A⁻¹ *ᵥ b := by
  have hu : IsUnit A.det := isUnit_iff_ne_zero.mpr hA
  constructor
  · rintro rfl; rw [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul _ hu, Matrix.one_mulVec]
  · rintro rfl; rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ hu, Matrix.one_mulVec]

example := inverz_formula dLa ![1, 1] ![2, 2.01]

/-! ## Iterativne metode -/

/-- pomozno -/
theorem qi {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} (h : SDD A) (i : Fin n) : ∑ j ∈ univ.erase i, |A i j| ≤ qD A * |A i i| := by
  have hp : 0 < |A i i| := lt_of_le_of_lt (Finset.sum_nonneg fun _ _ => abs_nonneg _) (h i)
  have := le_ciSup (f := fun i => 1 / |A i i| * ∑ j ∈ univ.erase i, |A i j|) (Set.finite_range _).bddAbove i
  calc ∑ j ∈ univ.erase i, |A i j| = 1 / |A i i| * ∑ j ∈ univ.erase i, |A i j| * |A i i| := by rw [← Finset.sum_mul]; field_simp
    _ ≤ qD A * |A i i| := by rw [← Finset.sum_mul, ← mul_assoc]; exact mul_le_mul_of_nonneg_right this hp.le

/-- pomozno -/
theorem q0 {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : 0 ≤ qD A :=
  Real.iSup_nonneg fun _ => mul_nonneg (by positivity) (Finset.sum_nonneg fun _ _ => abs_nonneg _)

/-- Izrek o konvergenci: pri strogi diagonalni dominantnosti je 0 ≤ q < 1.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#q-pod-ena
besedilo: »Pri strogo diagonalno dominantni matriki obe konvergirata iz vsakega začetka; napaka se vsak korak pomnoži z največ $q < 1$.« -/
theorem q_pod_ena {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} (h : SDD A) : 0 ≤ qD A ∧ qD A < 1 := by
  refine ⟨q0 A, ?_⟩
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · unfold qD; rw [Real.iSup_of_isEmpty]; norm_num
  · have : Nonempty (Fin n) := ⟨⟨0, hn⟩⟩
    obtain ⟨i, hi⟩ := exists_eq_ciSup_of_finite (f := fun i => 1 / |A i i| * ∑ j ∈ univ.erase i, |A i j|)
    unfold qD; rw [← hi]
    have hp : 0 < |A i i| := lt_of_le_of_lt (Finset.sum_nonneg fun _ _ => abs_nonneg _) (h i)
    rw [one_div, inv_mul_lt_iff₀ hp, mul_one]; exact h i

/-- pomozno -/
theorem sdd1 : SDD (!![4, -1; -1, 4] : Matrix (Fin 2) (Fin 2) ℝ) := by
  intro i
  fin_cases i
  · rw [show univ.erase (⟨0, by norm_num⟩ : Fin 2) = {1} by decide]; norm_num
  · rw [show univ.erase (⟨1, by norm_num⟩ : Fin 2) = {0} by decide]; norm_num

example := q_pod_ena sdd1

/-- pomozno -/
theorem dnz {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} (h : SDD A) (i : Fin n) : A i i ≠ 0 :=
  abs_pos.mp (lt_of_le_of_lt (Finset.sum_nonneg fun _ _ => abs_nonneg _) (h i))

/-- pomozno -/
theorem razc {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (x : Fin n → ℝ) (i : Fin n) :
    (A *ᵥ x) i = A i i * x i + ∑ j ∈ univ.erase i, A i j * x j := by
  simp only [Matrix.mulVec, dotProduct]
  exact (Finset.add_sum_erase _ (fun j => A i j * x j) (mem_univ i)).symm

/-- pomozno -/
theorem gsv {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (b x : Fin n → ℝ) (i : Fin n) :
    gs A b x i = 1 / A i i * (b i - ∑ j ∈ univ.erase i, A i j * (if j < i then gs A b x j else x j)) := by
  rw [gs]
  congr 2
  refine (Finset.sum_erase (s := univ) (a := i) (f := fun j => if _h : j < i then A i j * gs A b x j else if i < j then A i j * x j else 0) (by simp)).symm.trans ?_
  refine Finset.sum_congr rfl fun j hj => ?_
  have hne := Finset.ne_of_mem_erase hj
  by_cases h1 : j < i
  · simp [h1]
  · simp [h1, lt_of_le_of_ne (not_lt.mp h1) hne.symm]

/-- pomozno -/
theorem jfix {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} (h : ∀ i, A i i ≠ 0) (b x : Fin n → ℝ) : A *ᵥ x = b ↔ jac A b x = x := by
  rw [funext_iff, funext_iff]
  refine forall_congr' fun i => ?_
  rw [razc, jac, one_div, inv_mul_eq_iff_eq_mul₀ (h i)]
  constructor <;> intro h <;> linarith

/-- pomozno -/
theorem gfix {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} (h : ∀ i, A i i ≠ 0) (b x : Fin n → ℝ) (hx : A *ᵥ x = b) : gs A b x = x := by
  have : ∀ m : ℕ, ∀ i : Fin n, (i : ℕ) = m → gs A b x i = x i := by
    intro m
    induction m using Nat.strong_induction_on with
    | _ m ih =>
      intro i hi
      have h2 := congrFun ((jfix h b x).mp hx) i
      rw [← h2, gsv, jac]
      congr 2
      refine Finset.sum_congr rfl fun j _ => ?_
      split_ifs with hj
      · rw [ih j (hi ▸ hj) j rfl]
      · rfl
  exact funext fun i => this i i rfl

/-- pomozno -/
theorem vsm {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} (h : SDD A) (i : Fin n) (b : ℝ) (u v : Fin n → ℝ) {e : ℝ} (hu : ∀ j ≠ i, |u j - v j| ≤ e) :
    |1 / A i i * (b - ∑ j ∈ univ.erase i, A i j * u j) - 1 / A i i * (b - ∑ j ∈ univ.erase i, A i j * v j)| ≤ qD A * e := by
  have hp : 0 < |A i i| := abs_pos.mpr (dnz h i)
  have e1 : 1 / A i i * (b - ∑ j ∈ univ.erase i, A i j * u j) - 1 / A i i * (b - ∑ j ∈ univ.erase i, A i j * v j) =
      -(1 / A i i * ∑ j ∈ univ.erase i, A i j * (u j - v j)) := by
    simp only [mul_sub, Finset.sum_sub_distrib]; ring
  rw [e1, abs_neg, abs_mul, abs_div, abs_one, one_div, inv_mul_le_iff₀ hp]
  rcases lt_or_ge e 0 with he | he
  · have : univ.erase i = ∅ := by
      rw [Finset.eq_empty_iff_forall_notMem]
      exact fun j hj => absurd ((abs_nonneg _).trans (hu j (Finset.ne_of_mem_erase hj))) (not_le.mpr he)
    have hq : qD A = 0 := by
      have hs : ∀ m : Fin n, m = i := fun m => by
        by_contra hm; exact absurd (Finset.mem_erase.mpr ⟨hm, mem_univ m⟩) (by rw [this]; simp)
      refine le_antisymm (Real.iSup_le (fun m => ?_) le_rfl) (q0 A)
      rw [hs m, this]; simp
    rw [this, hq]; simp
  · calc |∑ j ∈ univ.erase i, A i j * (u j - v j)| ≤ ∑ j ∈ univ.erase i, |A i j * (u j - v j)| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ j ∈ univ.erase i, |A i j| * e := Finset.sum_le_sum fun j hj => by
          rw [abs_mul]; exact mul_le_mul_of_nonneg_left (hu j (Finset.ne_of_mem_erase hj)) (abs_nonneg _)
      _ = (∑ j ∈ univ.erase i, |A i j|) * e := by rw [Finset.sum_mul]
      _ ≤ qD A * |A i i| * e := mul_le_mul_of_nonneg_right (qi h i) he
      _ = |A i i| * (qD A * e) := by ring

/-- Izrek o konvergenci, dokaz: razlika Jacobijevih predpisov za približek in rešitev.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#jacobi-razlika
besedilo: »x_i^{(k+1)} - x_i = -\frac{1}{a_{ii}}\sum_{j \ne i}a_{ij}\bigl(x_j^{(k)} - x_j\bigr)« -/
theorem jacobi_razlika {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} {b s : Fin n → ℝ} (h : ∀ i, A i i ≠ 0) (hs : A *ᵥ s = b) (x : Fin n → ℝ) (i : Fin n) :
    jac A b x i - s i = -(1 / A i i) * ∑ j ∈ univ.erase i, A i j * (x j - s j) := by
  conv_lhs => rw [← congrFun ((jfix h b s).mp hs) i]
  unfold jac; simp only [mul_sub, Finset.sum_sub_distrib]; ring

/-- pomozno -/
theorem s60 : (!![4, -1; -1, 4] : Matrix (Fin 2) (Fin 2) ℝ) *ᵥ ![60, 40] = ![200, 100] := by
  ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> norm_num

example := jacobi_razlika (dnz sdd1) s60 0 0

/-- pomozno -/
theorem jkr {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} (h : SDD A) {b s : Fin n → ℝ} (hs : A *ᵥ s = b) (x : Fin n → ℝ) :
    ‖jac A b x - s‖ ≤ qD A * ‖x - s‖ := by
  refine (pi_norm_le_iff_of_nonneg (mul_nonneg (q0 A) (norm_nonneg _))).mpr fun i => ?_
  rw [Real.norm_eq_abs, Pi.sub_apply, ← congrFun ((jfix (dnz h) b s).mp hs) i]
  exact vsm h i (b i) x s fun j _ => by simpa using norm_le_pi_norm (x - s) j

/-- pomozno -/
theorem gkr {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} (h : SDD A) {b s : Fin n → ℝ} (hs : A *ᵥ s = b) (x : Fin n → ℝ) :
    ‖gs A b x - s‖ ≤ qD A * ‖x - s‖ := by
  have : ∀ m : ℕ, ∀ i : Fin n, (i : ℕ) = m → |gs A b x i - s i| ≤ qD A * ‖x - s‖ := by
    intro m
    induction m using Nat.strong_induction_on with
    | _ m ih =>
      intro i hi
      rw [← congrFun ((jfix (dnz h) b s).mp hs) i, gsv]
      refine vsm h i (b i) _ s fun j _ => ?_
      split_ifs with hj
      · exact (ih j (hi ▸ hj) j rfl).trans (mul_le_of_le_one_left (norm_nonneg _) (q_pod_ena h).2.le)
      · simpa using norm_le_pi_norm (x - s) j
  exact (pi_norm_le_iff_of_nonneg (mul_nonneg (q0 A) (norm_nonneg _))).mpr fun i => by simpa using this i i rfl

/-- pomozno -/
theorem itq {n : ℕ} {F : (Fin n → ℝ) → Fin n → ℝ} {s : Fin n → ℝ} {q : ℝ} (hq : 0 ≤ q) (hF : ∀ x, ‖F x - s‖ ≤ q * ‖x - s‖) (x0 : Fin n → ℝ) (k : ℕ) :
    ‖F^[k] x0 - s‖ ≤ q ^ k * ‖x0 - s‖ := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply', pow_succ']
    calc _ ≤ q * ‖F^[k] x0 - s‖ := hF _
      _ ≤ q * (q ^ k * ‖x0 - s‖) := mul_le_mul_of_nonneg_left ih hq
      _ = _ := by ring

/-- Izrek o konvergenci: ena sama rešitev s, Jacobijeva in Gauss-Seidlova metoda pa konvergirata k njej iz vsakega začetka z eₖ₊₁ ≤ q eₖ in eₖ ≤ qᵏe₀.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#izrek-konvergenca
besedilo: »Če je $A$ strogo diagonalno dominantna, ima sistem $Ax = b$ natanko eno rešitev, Jacobijeva in Gauss-Seidlova metoda pa konvergirata k njej iz vsakega začetnega približka.« -/
theorem izrek_konvergenca {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} (h : SDD A) (b : Fin n → ℝ) :
    ∃ s, A *ᵥ s = b ∧ (∀ x, A *ᵥ x = b → x = s) ∧ ∀ F ∈ ({jac A b, gs A b} : Set ((Fin n → ℝ) → Fin n → ℝ)), ∀ x0,
      Tendsto (fun k => F^[k] x0) atTop (𝓝 s) ∧ ∀ k, ‖F^[k + 1] x0 - s‖ ≤ qD A * ‖F^[k] x0 - s‖ ∧ ‖F^[k] x0 - s‖ ≤ qD A ^ k * ‖x0 - s‖ := by
  have hd : A.det ≠ 0 := det_ne_zero_of_sum_row_lt_diag fun i => by simpa using h i
  refine ⟨A⁻¹ *ᵥ b, (inverz_formula hd _ _).mpr rfl, fun x hx => (inverz_formula hd _ _).mp hx, ?_⟩
  have hs : A *ᵥ (A⁻¹ *ᵥ b) = b := (inverz_formula hd _ _).mpr rfl
  intro F hF x0
  have hk : ∀ x, ‖F x - A⁻¹ *ᵥ b‖ ≤ qD A * ‖x - A⁻¹ *ᵥ b‖ := by
    rcases hF with rfl | rfl
    · exact jkr h hs
    · exact gkr h hs
  refine ⟨?_, fun k => ⟨by rw [Function.iterate_succ_apply']; exact hk _, itq (q0 A) hk x0 k⟩⟩
  rw [tendsto_iff_norm_sub_tendsto_zero]
  refine squeeze_zero (fun _ => norm_nonneg _) (itq (q0 A) hk x0) ?_
  simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (q0 A) (q_pod_ena h).2).mul_const ‖x0 - A⁻¹ *ᵥ b‖

example := izrek_konvergenca sdd1 ![200, 100]

/-- Izrek o konvergenci, dokaz: iz Az = 0 za največjo komponento sledi |zᵢ| ≤ q|zᵢ|, zato z = 0.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#trivialno-jedro
besedilo: »Če je $Az = 0$ in je $|z_i|$ največja komponenta, iz $i$-te enačbe sledi $|z_i| \le q\,|z_i|$, torej $z = 0$.« -/
theorem trivialno_jedro {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} (h : SDD A) {z : Fin n → ℝ} (hz : A *ᵥ z = 0) :
    (∀ i, (∀ j, |z j| ≤ |z i|) → |z i| ≤ qD A * |z i|) ∧ z = 0 := by
  have h1 : ∀ i, (∀ j, |z j| ≤ |z i|) → |z i| ≤ qD A * |z i| := by
    intro i hi
    have h2 := vsm h i 0 z 0 (e := |z i|) fun j _ => by simpa using hi j
    have h3 := congrFun ((jfix (dnz h) 0 z).mp hz) i
    simp only [jac, Pi.zero_apply] at h3
    rw [h3] at h2; simpa using h2
  refine ⟨h1, ?_⟩
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · ext i; exact i.elim0
  · have : Nonempty (Fin n) := ⟨⟨0, hn⟩⟩
    obtain ⟨i, hi⟩ := Finite.exists_max fun i => |z i|
    have : |z i| = 0 := by nlinarith [h1 i hi, (q_pod_ena h).2, abs_nonneg (z i)]
    ext j; exact abs_nonpos_iff.mp (this ▸ hi j)

example := trivialno_jedro sdd1 (z := 0) (by simp)

/-- Razlaga 9: iz eₖ ≤ eₖ₊₁ + d in eₖ₊₁ ≤ q eₖ sledi eₖ₊₁ ≤ q/(1−q)·d; za obe metodi.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#ocena-koraka
besedilo: »e_{k+1} \le \frac{q}{1-q}\,d« -/
theorem ocena_koraka {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} (h : SDD A) {b s : Fin n → ℝ} (hs : A *ᵥ s = b) :
    ∀ F ∈ ({jac A b, gs A b} : Set ((Fin n → ℝ) → Fin n → ℝ)), ∀ x0 k,
      ‖F^[k] x0 - s‖ ≤ ‖F^[k + 1] x0 - s‖ + ‖F^[k + 1] x0 - F^[k] x0‖ ∧
      ‖F^[k + 1] x0 - s‖ ≤ qD A / (1 - qD A) * ‖F^[k + 1] x0 - F^[k] x0‖ := by
  intro F hF x0 k
  have hk : ∀ x, ‖F x - s‖ ≤ qD A * ‖x - s‖ := by
    rcases hF with rfl | rfl
    · exact jkr h hs
    · exact gkr h hs
  have h1 : ‖F^[k] x0 - s‖ ≤ ‖F^[k + 1] x0 - s‖ + ‖F^[k + 1] x0 - F^[k] x0‖ := by
    calc _ = ‖(F^[k + 1] x0 - s) - (F^[k + 1] x0 - F^[k] x0)‖ := by congr 1; abel
      _ ≤ _ := norm_sub_le _ _
  refine ⟨h1, ?_⟩
  have h2 : ‖F^[k + 1] x0 - s‖ ≤ qD A * ‖F^[k] x0 - s‖ := by rw [Function.iterate_succ_apply']; exact hk _
  have hq := q_pod_ena h
  rw [div_mul_eq_mul_div, le_div_iff₀ (by linarith [hq.2])]
  nlinarith [mul_le_mul_of_nonneg_left h1 hq.1]

example := ocena_koraka sdd1 s60 (jac _ _) (Or.inl rfl) 0 2

/-- Naloga 1 c, izpeljava: e₀ ≤ ‖x⁽¹⁾ − x⁽⁰⁾‖/(1−q) in eₖ ≤ qᵏ/(1−q)·‖x⁽¹⁾ − x⁽⁰⁾‖ (za Jacobijevo metodo).
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#naloga1-izpeljava
besedilo: »Ker je $e_1 \le q\,e_0$, sledi $e_0 \le \frac{1}{1-q}\lVert x^{(1)} - x^{(0)}\rVert$.« -/
theorem naloga1_izpeljava {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} (h : SDD A) {b s : Fin n → ℝ} (hs : A *ᵥ s = b) (x0 : Fin n → ℝ) (k : ℕ) :
    ‖x0 - s‖ ≤ 1 / (1 - qD A) * ‖jac A b x0 - x0‖ ∧ ‖(jac A b)^[k] x0 - s‖ ≤ qD A ^ k / (1 - qD A) * ‖jac A b x0 - x0‖ := by
  have hq := q_pod_ena h
  have h1 : ‖x0 - s‖ ≤ 1 / (1 - qD A) * ‖jac A b x0 - x0‖ := by
    have h2 := (ocena_koraka h hs (jac A b) (Or.inl rfl) x0 0).1
    simp only [zero_add, Function.iterate_one, Function.iterate_zero, id] at h2
    rw [div_mul_eq_mul_div, one_mul, le_div_iff₀ (by linarith [hq.2])]
    nlinarith [jkr h hs x0]
  refine ⟨h1, (itq hq.1 (jkr h hs) x0 k).trans ?_⟩
  calc _ ≤ qD A ^ k * (1 / (1 - qD A) * ‖jac A b x0 - x0‖) := mul_le_mul_of_nonneg_left h1 (pow_nonneg hq.1 k)
    _ = _ := by ring

example := naloga1_izpeljava sdd1 s60 0 3

/-! ## Spektralni radij -/

/-- pomozno -/
theorem nmC {n : ℕ} (G : Matrix (Fin n) (Fin n) ℝ) : ‖G.map ((↑) : ℝ → ℂ)‖ = ‖G‖ := by
  rw [Matrix.linfty_opNorm_def, Matrix.linfty_opNorm_def]; simp

/-- pomozno -/
theorem mpC {n : ℕ} (G : Matrix (Fin n) (Fin n) ℝ) (k : ℕ) : (G ^ k).map ((↑) : ℝ → ℂ) = G.map ((↑) : ℝ → ℂ) ^ k :=
  map_pow (Complex.ofRealHom.mapMatrix : Matrix (Fin n) (Fin n) ℝ →+* Matrix (Fin n) (Fin n) ℂ) G k

/-- pomozno -/
theorem spC {n : ℕ} (G : Matrix (Fin n) (Fin n) ℂ) (μ : ℂ) : μ ∈ spectrum ℂ G ↔ (μ • (1 : Matrix (Fin n) (Fin n) ℂ) - G).det = 0 := by
  rw [spectrum.mem_iff, Algebra.algebraMap_eq_smul_one, Matrix.isUnit_iff_isUnit_det, isUnit_iff_ne_zero, not_not]

/-- pomozno -/
theorem rhoE {n : ℕ} (G : Matrix (Fin n) (Fin n) ℝ) : rho G = ⨆ k ∈ spectrum ℂ (G.map ((↑) : ℝ → ℂ)), (‖k‖₊ : ENNReal) := by
  unfold rho; exact spectralRadius_eq_of_unital _

/-- Bolj natančno: norma je vedno vsaj ρ(G).
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#norma-nad-ro
besedilo: »Norma je vedno vsaj $\rho(G)$, zato je pogoj $q < 1$ iz našega izreka (pri Jacobiju je $q = \lVert G\rVert$) samo zadosten.« -/
theorem norma_nad_ro {n : ℕ} (G : Matrix (Fin n) (Fin n) ℝ) : rho G ≤ ENNReal.ofReal ‖G‖ := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · rw [rhoE]
    refine iSup₂_le fun k hk => ?_
    rw [spC] at hk; simp at hk
  · have : Nonempty (Fin n) := ⟨⟨0, hn⟩⟩
    refine (spectralRadius_le_nnNorm (𝕜 := ℂ) (G.map ((↑) : ℝ → ℂ))).trans ?_
    rw [← nmC G, ofReal_norm]; exact le_rfl

/-- pomozno -/
theorem pot0 {n : ℕ} {G : Matrix (Fin n) (Fin n) ℝ} (h : rho G < 1) : Tendsto (fun k => ‖G ^ k‖) atTop (𝓝 0) := by
  obtain ⟨r, h1, h2⟩ := ENNReal.lt_iff_exists_nnreal_btwn.mp h
  have h3 := (spectrum.gelfand_formula (G.map ((↑) : ℝ → ℂ))).eventually (gt_mem_nhds h1)
  have hr : (r : ℝ) < 1 := by exact_mod_cast h2
  refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ?_ (tendsto_pow_atTop_nhds_zero_of_lt_one r.2 hr)
  filter_upwards [h3, eventually_gt_atTop 0] with k hk h0
  have h4 : (‖G.map ((↑) : ℝ → ℂ) ^ k‖₊ : ENNReal) ≤ (r : ENNReal) ^ k := by
    have h5 := ENNReal.rpow_le_rpow hk.le (show (0 : ℝ) ≤ k by positivity)
    rwa [← ENNReal.rpow_mul, one_div, inv_mul_cancel₀ (by positivity), ENNReal.rpow_one, ENNReal.rpow_natCast] at h5
  rw [← nmC, mpC]
  exact_mod_cast h4

/-- pomozno -/
theorem kompl {n : ℕ} (G : Matrix (Fin n) (Fin n) ℝ) (v : Fin n → ℂ) (i : Fin n) :
    (G.map ((↑) : ℝ → ℂ) *ᵥ v) i = ((G *ᵥ fun j => (v j).re) i : ℂ) + ((G *ᵥ fun j => (v j).im) i : ℂ) * Complex.I := by
  simp only [Matrix.mulVec, dotProduct, Matrix.map_apply]
  push_cast
  rw [Finset.sum_mul, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun j _ => ?_
  conv_lhs => rw [← Complex.re_add_im (v j)]
  ring

/-- pomozno -/
theorem pot1 {n : ℕ} (G : Matrix (Fin n) (Fin n) ℝ) : (∀ v, Tendsto (fun k => (G ^ k) *ᵥ v) atTop (𝓝 0)) ↔ rho G < 1 := by
  constructor
  · intro h
    by_contra hc
    have hne : (spectrum ℂ (G.map ((↑) : ℝ → ℂ))).Nonempty := by
      by_contra he
      rw [Set.not_nonempty_iff_eq_empty] at he
      apply hc; rw [rhoE, he]; simp
    obtain ⟨μ, hμ, hm⟩ := spectrum.exists_nnNorm_eq_spectralRadius_of_nonempty hne
    have hm1 : 1 ≤ ‖μ‖ := by
      have : (1 : ENNReal) ≤ ‖μ‖₊ := by rw [hm]; exact not_lt.mp hc
      exact_mod_cast this
    obtain ⟨v, hv0, hv⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr ((spC _ _).mp hμ)
    have he : G.map ((↑) : ℝ → ℂ) *ᵥ v = μ • v := by
      rw [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, sub_eq_zero] at hv; exact hv.symm
    have hp : ∀ k, (G.map ((↑) : ℝ → ℂ) ^ k) *ᵥ v = μ ^ k • v := by
      intro k
      induction k with
      | zero => simp
      | succ k ih => rw [pow_succ, ← Matrix.mulVec_mulVec, he, Matrix.mulVec_smul, ih, smul_smul, pow_succ']
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hv0
    have ht : Tendsto (fun k => (μ ^ k • v) i) atTop (𝓝 0) := by
      have h1 := (tendsto_pi_nhds.mp (h fun j => (v j).re)) i
      have h2 := (tendsto_pi_nhds.mp (h fun j => (v j).im)) i
      have h3 := ((Complex.continuous_ofReal.tendsto _).comp h1).add (((Complex.continuous_ofReal.tendsto _).comp h2).mul_const Complex.I)
      simp only [Pi.zero_apply, Complex.ofReal_zero, zero_mul, add_zero] at h3
      refine h3.congr fun k => ?_
      rw [← hp k, ← mpC, kompl]; rfl
    have ht2 := ht.norm
    rw [norm_zero] at ht2
    have := ge_of_tendsto' ht2 (b := ‖v i‖) fun k => by
      rw [Pi.smul_apply, smul_eq_mul, norm_mul, norm_pow]
      exact le_mul_of_one_le_left (norm_nonneg _) (one_le_pow₀ hm1)
    exact hi (norm_le_zero_iff.mp this)
  · intro h v
    rw [tendsto_zero_iff_norm_tendsto_zero]
    refine squeeze_zero (fun _ => norm_nonneg _) (fun k => norma_zmnozka (G ^ k) v) ?_
    simpa using (pot0 h).mul_const ‖v‖

/-- Bolj natančno: pri A = M − N in Mx⁽ᵏ⁺¹⁾ = Nx⁽ᵏ⁾ + b se napaka množi z G = M⁻¹N.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#napaka-iteracije
besedilo: »Matriko razstavimo na $A = M - N$, kjer je $M$ obrnljiva in je sisteme z njo preprosto rešiti.« -/
theorem napaka_iteracije {n : ℕ} {M N : Matrix (Fin n) (Fin n) ℝ} (hM : M.det ≠ 0) {b s x y : Fin n → ℝ} (hs : (M - N) *ᵥ s = b) (hy : M *ᵥ y = N *ᵥ x + b) :
    y - s = (M⁻¹ * N) *ᵥ (x - s) := by
  have h : M *ᵥ (y - s) = N *ᵥ (x - s) := by
    rw [Matrix.sub_mulVec] at hs
    rw [Matrix.mulVec_sub, Matrix.mulVec_sub, hy, ← hs]; abel
  rw [← Matrix.mulVec_mulVec]; exact (inverz_formula hM _ _).mp h

example := napaka_iteracije (M := (1 : Matrix (Fin 2) (Fin 2) ℝ)) (N := 0) (by simp) (b := ![1, 2]) (s := ![1, 2]) (x := 0) (y := ![1, 2]) (by simp) (by simp)

/-- Bolj natančno: iteracija konvergira k rešitvi iz vsakega začetka natanko tedaj, ko je ρ(G) < 1.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#kriterij-ro
besedilo: »Metoda konvergira iz vsakega začetka **natanko tedaj**, ko je spektralni radij $\rho(G)$, to je največja absolutna vrednost lastnih vrednosti, manjši od $1$.« -/
theorem kriterij_ro {n : ℕ} {M N : Matrix (Fin n) (Fin n) ℝ} (hM : M.det ≠ 0) {b s : Fin n → ℝ} (hs : (M - N) *ᵥ s = b) :
    (∀ x0, Tendsto (fun k => (fun x => M⁻¹ *ᵥ (N *ᵥ x + b))^[k] x0) atTop (𝓝 s)) ↔ rho (M⁻¹ * N) < 1 := by
  have h : ∀ x0 k, (fun x => M⁻¹ *ᵥ (N *ᵥ x + b))^[k] x0 - s = ((M⁻¹ * N) ^ k) *ᵥ (x0 - s) := by
    intro x0 k
    induction k with
    | zero => simp
    | succ k ih =>
      rw [Function.iterate_succ_apply', napaka_iteracije hM hs ((inverz_formula hM _ _).mpr rfl), ih, Matrix.mulVec_mulVec, pow_succ']
  rw [← pot1]
  constructor
  · intro H v
    have h1 := (H (v + s)).sub_const s
    rw [sub_self] at h1
    refine h1.congr fun k => ?_
    rw [h, add_sub_cancel_right]
  · intro H x0
    have h1 := (H (x0 - s)).add_const s
    rw [zero_add] at h1
    refine h1.congr fun k => ?_
    rw [← h, sub_add_cancel]

example := kriterij_ro (M := (1 : Matrix (Fin 2) (Fin 2) ℝ)) (N := 0) (by simp) (b := ![1, 2]) (s := ![1, 2]) (by simp)

/-- Bolj natančno: Jacobijeva metoda je iteracija z M = diagonala A in N = M − A; tu je q = ‖M⁻¹N‖.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#jacobi-razcep
besedilo: »Pri Jacobijevi metodi je $M$ diagonala matrike $A$« -/
theorem jacobi_razcep {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} (h : ∀ i, A i i ≠ 0) (b x : Fin n → ℝ) :
    Matrix.diagonal A.diag *ᵥ jac A b x = (Matrix.diagonal A.diag - A) *ᵥ x + b ∧ ‖(Matrix.diagonal A.diag)⁻¹ * (Matrix.diagonal A.diag - A)‖ = qD A := by
  constructor
  · ext i
    rw [Matrix.mulVec_diagonal, Pi.add_apply, Matrix.sub_mulVec, Pi.sub_apply, Matrix.mulVec_diagonal, razc]
    simp only [Matrix.diag_apply, jac]; field_simp [h i]; ring
  · have hi : (Matrix.diagonal A.diag)⁻¹ = Matrix.diagonal fun i => (A i i)⁻¹ := by
      refine Matrix.inv_eq_right_inv ?_
      rw [Matrix.diagonal_mul_diagonal, ← Matrix.diagonal_one]
      exact congrArg _ (funext fun i => mul_inv_cancel₀ (h i))
    rw [hi, norma_matrike]
    unfold qD
    refine congrArg _ (funext fun i => ?_)
    rw [← Finset.add_sum_erase _ _ (mem_univ i), Finset.mul_sum]
    rw [show |((Matrix.diagonal fun i => (A i i)⁻¹) * (Matrix.diagonal A.diag - A)) i i| = 0 by simp [Matrix.diagonal_mul], zero_add]
    refine Finset.sum_congr rfl fun j hj => ?_
    rw [Matrix.diagonal_mul, Matrix.sub_apply, Matrix.diagonal_apply_ne _ (Finset.ne_of_mem_erase hj).symm, zero_sub, abs_mul, abs_neg, abs_inv, one_div]

example := jacobi_razcep (dnz sdd1) ![200, 100] 0

/-- Bolj natančno: Gauss-Seidlova metoda je iteracija z M = spodnji trikotnik z diagonalo in N = M − A.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#gauss-seidel-razcep
besedilo: »pri Gauss-Seidlovi njen spodnji trikotnik skupaj z diagonalo.« -/
theorem gauss_seidel_razcep {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} (h : ∀ i, A i i ≠ 0) (b x : Fin n → ℝ) :
    spod A *ᵥ gs A b x = (spod A - A) *ᵥ x + b := by
  ext i
  rw [Pi.add_apply, razc, razc]
  have h1 := gsv A b x i
  rw [one_div, eq_inv_mul_iff_mul_eq₀ (h i)] at h1
  have e1 : spod A i i = A i i := by simp [spod]
  rw [e1, h1, Matrix.sub_apply, e1, sub_self, zero_mul, zero_add]
  have : ∑ j ∈ univ.erase i, A i j * (if j < i then gs A b x j else x j) =
      ∑ j ∈ univ.erase i, spod A i j * gs A b x j - ∑ j ∈ univ.erase i, (spod A - A) i j * x j := by
    rw [← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun j hj => ?_
    have hne := Finset.ne_of_mem_erase hj
    rw [Matrix.sub_apply]
    by_cases hij : j < i
    · simp [spod, hij, hij.le]
    · simp [spod, hij, not_le.mpr (lt_of_le_of_ne (not_lt.mp hij) hne.symm)]
  rw [this]; ring

example := gauss_seidel_razcep (dnz sdd1) ![200, 100] 0

/-- pomozno -/
theorem dspod {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} (h : ∀ i, A i i ≠ 0) : (spod A).det ≠ 0 := by
  rw [Matrix.det_of_isLowerTriangular (spod A) fun i j hij => by
    have : ¬ j ≤ i := not_le.mpr hij
    simp [spod, this]]
  exact Finset.prod_ne_zero_iff.mpr fun i _ => by simpa [spod] using h i

/-- pomozno -/
theorem lvC {n : ℕ} {M N : Matrix (Fin n) (Fin n) ℝ} (hM : M.det ≠ 0) (μ : ℂ) :
    μ ∈ spectrum ℂ ((M⁻¹ * N).map ((↑) : ℝ → ℂ)) ↔ (μ • M.map ((↑) : ℝ → ℂ) - N.map ((↑) : ℝ → ℂ)).det = 0 := by
  rw [spC]
  have hm : (M.map ((↑) : ℝ → ℂ)).det = (M.det : ℂ) := (RingHom.map_det Complex.ofRealHom M).symm
  have hm0 : (M.map ((↑) : ℝ → ℂ)).det ≠ 0 := by rw [hm]; exact_mod_cast hM
  have e : M.map ((↑) : ℝ → ℂ) * (μ • 1 - (M⁻¹ * N).map ((↑) : ℝ → ℂ)) = μ • M.map ((↑) : ℝ → ℂ) - N.map ((↑) : ℝ → ℂ) := by
    have h2 : M.map ((↑) : ℝ → ℂ) * (M⁻¹ * N).map ((↑) : ℝ → ℂ) = (M * (M⁻¹ * N)).map ((↑) : ℝ → ℂ) :=
      (Matrix.map_mul (f := Complex.ofRealHom)).symm
    rw [mul_sub, h2, ← Matrix.mul_assoc, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hM), Matrix.one_mul, Matrix.mul_smul, Matrix.mul_one]
  rw [← e, Matrix.det_mul, mul_eq_zero, or_iff_right hm0]

/-- pomozno -/
theorem tri {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} (h : ∀ i, A i i ≠ 0) (ht : ∀ i j : Fin n, (i : ℕ) + 1 < j ∨ (j : ℕ) + 1 < i → A i j = 0) {μ : ℂ} (hμ : μ ≠ 0) :
    μ ^ 2 ∈ spectrum ℂ (((spod A)⁻¹ * (spod A - A)).map ((↑) : ℝ → ℂ)) ↔
      μ ∈ spectrum ℂ (((Matrix.diagonal A.diag)⁻¹ * (Matrix.diagonal A.diag - A)).map ((↑) : ℝ → ℂ)) := by
  have hd : (Matrix.diagonal A.diag).det ≠ 0 := by
    rw [Matrix.det_diagonal]; exact Finset.prod_ne_zero_iff.mpr fun i _ => h i
  rw [lvC (dspod h), lvC hd]
  set D : Matrix (Fin n) (Fin n) ℂ := Matrix.diagonal fun i => μ ^ (i : ℕ)
  have hD : D.det ≠ 0 := by rw [Matrix.det_diagonal]; exact Finset.prod_ne_zero_iff.mpr fun i _ => pow_ne_zero _ hμ
  have e : (μ ^ 2 • (spod A).map ((↑) : ℝ → ℂ) - (spod A - A).map ((↑) : ℝ → ℂ)) * D =
      D * (μ • (μ • (Matrix.diagonal A.diag).map ((↑) : ℝ → ℂ) - (Matrix.diagonal A.diag - A).map ((↑) : ℝ → ℂ))) := by
    ext i j
    rw [Matrix.mul_diagonal, Matrix.diagonal_mul]
    simp only [Matrix.sub_apply, Matrix.smul_apply, Matrix.map_apply, smul_eq_mul, spod, Matrix.of_apply, Matrix.diagonal_apply, Matrix.diag_apply]
    rcases lt_trichotomy i j with hij | rfl | hij
    · rw [ite_eq_right (not_le.mpr hij), ite_eq_right hij.ne]
      by_cases h1 : (i : ℕ) + 1 = j
      · rw [← h1]; push_cast; ring
      · rw [ht i j (Or.inl (lt_of_le_of_ne hij h1))]; simp
    · simp; ring
    · rw [ite_eq_left hij.le, ite_eq_right hij.ne']
      by_cases h1 : (j : ℕ) + 1 = i
      · rw [← h1]; push_cast; ring
      · rw [ht i j (Or.inr (lt_of_le_of_ne hij h1))]; simp
  have e2 := congrArg Matrix.det e
  rw [Matrix.det_mul, Matrix.det_mul, Matrix.det_smul] at e2
  constructor
  · intro h0
    rw [h0, zero_mul] at e2
    rcases mul_eq_zero.mp e2.symm with h1 | h1
    · exact absurd h1 hD
    · exact (mul_eq_zero.mp h1).resolve_left (pow_ne_zero _ hμ)
  · intro h0
    rw [h0, mul_zero, mul_zero] at e2
    exact (mul_eq_zero.mp e2).resolve_right hD

/-- Bolj natančno: pri tridiagonalni matriki z neničelno diagonalo je ρ Gauss-Seidlove iteracije kvadrat Jacobijevega.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#tridiagonalne
besedilo: »Pri tridiagonalnih matrikah je Gauss-Seidlov spektralni radij kvadrat Jacobijevega« -/
theorem tridiagonalne {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ} (h : ∀ i, A i i ≠ 0) (ht : ∀ i j : Fin n, (i : ℕ) + 1 < j ∨ (j : ℕ) + 1 < i → A i j = 0) :
    rho ((spod A)⁻¹ * (spod A - A)) = rho ((Matrix.diagonal A.diag)⁻¹ * (Matrix.diagonal A.diag - A)) ^ 2 := by
  refine le_antisymm ?_ ?_
  · rw [rhoE]
    refine iSup₂_le fun l hl => ?_
    obtain ⟨μ, hμ'⟩ := IsAlgClosed.exists_pow_nat_eq l (n := 2) (by norm_num)
    have hμ := hμ'.symm
    by_cases h0 : μ = 0
    · subst hμ; subst h0; simp
    · subst hμ
      have h1 := (tri h ht h0).mp hl
      rw [rhoE]
      calc (‖μ ^ 2‖₊ : ENNReal) = (‖μ‖₊ : ENNReal) ^ 2 := by rw [nnNorm_pow]; push_cast; rfl
        _ ≤ _ := pow_le_pow_left₀ bot_le (le_iSup₂ (f := fun k (_ : k ∈ _) => (‖k‖₊ : ENNReal)) μ h1) 2
  · by_cases hne : (spectrum ℂ (((Matrix.diagonal A.diag)⁻¹ * (Matrix.diagonal A.diag - A)).map ((↑) : ℝ → ℂ))).Nonempty
    · obtain ⟨μ, hμ, hm⟩ := spectrum.exists_nnNorm_eq_spectralRadius_of_nonempty hne
      have hm' : rho ((Matrix.diagonal A.diag)⁻¹ * (Matrix.diagonal A.diag - A)) = ‖μ‖₊ := hm.symm
      rw [hm']
      by_cases h0 : μ = 0
      · subst h0; simp
      · rw [rhoE]
        calc (‖μ‖₊ : ENNReal) ^ 2 = (‖μ ^ 2‖₊ : ENNReal) := by rw [nnNorm_pow]; push_cast; rfl
          _ ≤ _ := le_iSup₂ (f := fun k (_ : k ∈ _) => (‖k‖₊ : ENNReal)) (μ ^ 2) ((tri h ht h0).mpr hμ)
    · rw [Set.not_nonempty_iff_eq_empty] at hne
      rw [rhoE ((Matrix.diagonal A.diag)⁻¹ * _), hne]; simp

example := tridiagonalne (dnz sdd1) fun i j h => by have := i.2; have := j.2; omega

/-! ## Uvod: lakirnica -/

/-- Uvod: pri signalih 2,00 in 2,01 je edina rešitev x = 1, y = 1.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#uvod-ponedeljek
besedilo: »V ponedeljek so odčitali $s_1 = 2{,}00$ in $s_2 = 2{,}01$, torej $x = 1$ in $y = 1$.« -/
theorem uvod_ponedeljek (x y : ℝ) : (x + y = 2 ∧ x + 1.01 * y = 2.01) ↔ (x = 1 ∧ y = 1) := by
  constructor
  · rintro ⟨h1, h2⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Uvod: pri drugem signalu 2,02 je edina rešitev x = 0, y = 2.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#uvod-uro-pozneje
besedilo: »Izračun zdaj pravi $x = 0$ in $y = 2$: acetona ni več, toluena je dvakrat toliko.« -/
theorem uvod_uro_pozneje (x y : ℝ) : (x + y = 2 ∧ x + 1.01 * y = 2.02) ↔ (x = 0 ∧ y = 2) := by
  constructor
  · rintro ⟨h1, h2⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Uvod: relativni premik signala je približno 0,5 %.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#uvod-pol-odstotka
besedilo: »Signal se je premaknil le za pol odstotka.« -/
theorem uvod_pol_odstotka : |((2.02 - 2.01) / 2.01 : ℝ) - 0.005| < 0.0001 := by rw [abs_lt]; constructor <;> norm_num

/-! ## Hale -/

/-- pomozno -/
theorem mv2 (a b c d x y : ℝ) : !![a, b; c, d] *ᵥ ![x, y] = ![a * x + b * y, c * x + d * y] := by
  ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]

/-- pomozno -/
theorem mv3 (a b c d e f g h i x y z : ℝ) : !![a, b, c; d, e, f; g, h, i] *ᵥ ![x, y, z] =
    ![a * x + b * y + c * z, d * x + e * y + f * z, g * x + h * y + i * z] := by
  ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_three]

/-- pomozno -/
theorem v3 {a b c d e f : ℝ} : ![a, b, c] = ![d, e, f] ↔ a = d ∧ b = e ∧ c = f := by
  constructor
  · intro h; exact ⟨by simpa using congrFun h 0, by simpa using congrFun h 1, by simpa using congrFun h 2⟩
  · rintro ⟨rfl, rfl, rfl⟩; rfl

/-- pomozno -/
theorem v2 {a b d e : ℝ} : ![a, b] = ![d, e] ↔ a = d ∧ b = e := by
  constructor
  · intro h; exact ⟨by simpa using congrFun h 0, by simpa using congrFun h 1⟩
  · rintro ⟨rfl, rfl⟩; rfl

/-- pomozno -/
theorem sp3 (a b c : ℝ) : Sp !![1, 0, 0; a, 1, 0; b, c, 1] := by
  constructor
  · intro i j h; fin_cases i <;> fin_cases j <;> first | rfl | exact absurd h (by decide)
  · intro i; fin_cases i <;> rfl

/-- pomozno -/
theorem zg3 (a b c d e f : ℝ) : Zg !![a, b, c; 0, d, e; 0, 0, f] := by
  intro i j h; fin_cases i <;> fin_cases j <;> first | rfl | exact absurd h (by decide)

/-- pomozno -/
theorem sp2 (a : ℝ) : Sp !![1, 0; a, 1] := by
  constructor
  · intro i j h; fin_cases i <;> fin_cases j <;> first | rfl | exact absurd h (by decide)
  · intro i; fin_cases i <;> rfl

/-- pomozno -/
theorem zg2 (a b c : ℝ) : Zg !![a, b; 0, c] := by
  intro i j h; fin_cases i <;> fin_cases j <;> first | rfl | exact absurd h (by decide)

/-- Razlaga 1: bilance treh hal so sistem Ax = b, v katerem je a₁₃ = 0.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#hale-matricno
besedilo: »Koeficiente zložimo v matriko $A$, vire v desno stran $b$ in sistem zapišemo kot $Ax = b$.« -/
theorem hale_matricno (x y z : ℝ) : (Ha *ᵥ ![x, y, z] = bH ↔ 4 * x - y = 160 ∧ -2 * x + 4.5 * y - z = 50 ∧ -2 * y + 4.5 * z = 55) ∧ Ha 0 2 = 0 := by
  constructor
  · unfold Ha bH; rw [mv3, v3]
    constructor <;> rintro ⟨h1, h2, h3⟩ <;> refine ⟨?_, ?_, ?_⟩ <;> linarith
  · simp [Ha]

/-- Razlaga 3: množitelja sta −2/4 = −0,5, nova druga vrstica (0; 4; −1), nova tretja (0; 0; 4).
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#hale-eliminacija
besedilo: »Nato od tretje odštejemo $\ell_{32} = \frac{-2}{4} = -0{,}5$-kratnik nove druge in dobimo $(0;\ 0;\ 4)$.« -/
theorem hale_eliminacija : (-2 / 4 : ℝ) = -0.5 ∧ (![-2, 4.5, -1] : Fin 3 → ℝ) - (-0.5 : ℝ) • ![4, -1, 0] = ![0, 4, -1] ∧
    (![0, -2, 4.5] : Fin 3 → ℝ) - (-0.5 : ℝ) • ![0, 4, -1] = ![0, 0, 4] := by
  refine ⟨by norm_num, ?_, ?_⟩ <;> ext i <;> fin_cases i <;> norm_num

/-- Razlaga 3: L in U iz lekcije sta LU razcep matrike hal; a₂₂ = −0,5·(−1) + 1·4 = 4,5.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#hale-razcep
besedilo: »Zmnoži $L$ in $U$: dobiš natanko prvotno matriko $A$.« -/
theorem hale_razcep : JeLU Ha !![1, 0, 0; -0.5, 1, 0; 0, -0.5, 1] !![4, -1, 0; 0, 4, -1; 0, 0, 4] ∧ (-0.5 * (-1) + 1 * 4 : ℝ) = 4.5 := by
  refine ⟨⟨sp3 _ _ _, zg3 _ _ _ _ _ _, ?_⟩, by norm_num⟩
  unfold Ha; ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_three]

/-- Razlaga 4: y = (160; 130; 120) in c = (50; 40; 30), z vmesnimi računi; sistem ima samo to rešitev.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#hale-resitev
besedilo: »$c_3 = \frac{120}{4} = 30$, $c_2 = \frac{130 + 30}{4} = 40$ in $c_1 = \frac{160 + 40}{4} = 50$ miligramov na kubični meter.« -/
theorem hale_resitev : (50 + 0.5 * 160 : ℝ) = 130 ∧ (55 + 0.5 * 130 : ℝ) = 120 ∧ (120 / 4 : ℝ) = 30 ∧ ((130 + 30) / 4 : ℝ) = 40 ∧ ((160 + 40) / 4 : ℝ) = 50 ∧
    !![1, 0, 0; -0.5, 1, 0; 0, -0.5, 1] *ᵥ ![160, 130, 120] = bH ∧ !![4, -1, 0; 0, 4, -1; 0, 0, 4] *ᵥ ![50, 40, 30] = (![160, 130, 120] : Fin 3 → ℝ) ∧
    ∀ x y z : ℝ, Ha *ᵥ ![x, y, z] = bH ↔ x = 50 ∧ y = 40 ∧ z = 30 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_, ?_, fun x y z => ?_⟩
  · unfold bH; rw [mv3, v3]; norm_num
  · rw [mv3, v3]; norm_num
  · rw [(hale_matricno x y z).1]
    constructor
    · rintro ⟨h1, h2, h3⟩; refine ⟨?_, ?_, ?_⟩ <;> linarith
    · rintro ⟨rfl, rfl, rfl⟩; norm_num

/-- Razlaga 5, preizkus, in Naloga 2 b: matrika (0 1; 1 1) je obrnljiva (det = −1), D₁ = 0 in razcepa ni.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#brez-razcepa
besedilo: »Ne, ker je $D_1 = 0$, čeprav je matrika obrnljiva.« -/
theorem brez_razcepa : (!![0, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℝ).det = 0 * 1 - 1 * 1 ∧ (0 * 1 - 1 * 1 : ℝ) = -1 ∧
    Dm (!![0, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℝ) 1 (by norm_num) = 0 ∧ ¬ ∃ L U, JeLU (!![0, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℝ) L U := by
  have h1 : (!![0, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℝ).det = 0 * 1 - 1 * 1 := by exact Matrix.det_fin_two_of _ _ _ _
  have h2 : Dm (!![0, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℝ) 1 (by norm_num) = 0 := by unfold Dm; rw [Matrix.det_fin_one]; rfl
  refine ⟨h1, by norm_num, h2, fun ⟨L, U, h⟩ => ?_⟩
  exact (potreben h (by rw [h1]; norm_num)).2 1 (by norm_num) h2

/-- Naloga 2 b, korak 6: zamenjava vrstic da (1 1; 0 1), kar je zgornje trikotno, L je identiteta.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#naloga2-zamenjava
besedilo: »kar je že zgornje trikotno; $L$ je identiteta.« -/
theorem naloga2_zamenjava : !![0, 1; 1, 0] * !![0, 1; 1, 1] = (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) ℝ) ∧
    JeLU (!![0, 1; 1, 0] * !![0, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℝ) 1 !![1, 1; 0, 1] := by
  have h : !![0, 1; 1, 0] * !![0, 1; 1, 1] = (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) ℝ) := by rw [Matrix.mul_fin_two]; norm_num
  exact ⟨h, sp1, zg2 _ _ _, by rw [h, Matrix.one_mul]⟩

/-! ## Pivotiranje v zaokroženi aritmetiki -/

/-- y je x, zaokrožen na tri veljavna mesta. -/
def Z3 (x y : ℝ) : Prop := ∃ e : ℤ, (10 : ℝ) ^ (e + 2) ≤ |x| ∧ |x| < 10 ^ (e + 3) ∧ y = round (x / 10 ^ e) * 10 ^ e

/-- pomozno -/
theorem z3 {x y : ℝ} (e m : ℤ) (h1 : (10 : ℝ) ^ (e + 2) ≤ |x|) (h2 : |x| < 10 ^ (e + 3)) (h3 : (m : ℝ) - 1 / 2 ≤ x / 10 ^ e) (h4 : x / 10 ^ e < m + 1 / 2)
    (hy : y = m * 10 ^ e) : Z3 x y := by
  refine ⟨e, h1, h2, ?_⟩
  have : round (x / 10 ^ e) = m := by rw [round_eq, Int.floor_eq_iff]; constructor <;> linarith
  rw [this, hy]

/-- Razlaga 6: množitelj je 10 000; −9999 in −9998 se zaokrožita na −10 000, zato izračunamo y = 1 in iz prve vrstice x = 0.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#majhen-pivot
besedilo: »V drugi vrstici ostane $-9999y = -9998$, zaokroženo $-10\,000y = -10\,000$, zato $y = 1$.« -/
theorem majhen_pivot : (1 / 0.0001 : ℝ) = 10000 ∧ (1 - 10000 * 1 : ℝ) = -9999 ∧ (2 - 10000 * 1 : ℝ) = -9998 ∧ Z3 (-9999) (-10000) ∧ Z3 (-9998) (-10000) ∧
    (∀ y : ℝ, -10000 * y = -10000 ↔ y = 1) ∧ ∀ x : ℝ, 0.0001 * x + 1 = 1 ↔ x = 0 := by
  refine ⟨by norm_num, by norm_num, by norm_num, z3 1 (-1000) ?_ ?_ ?_ ?_ ?_, z3 1 (-1000) ?_ ?_ ?_ ?_ ?_, fun y => ?_, fun x => ?_⟩
  all_goals first | (constructor <;> intro h <;> linarith) | norm_num [abs_of_neg]

/-- Razlaga 6: prava rešitev je x = 10000/9999, y = 9998/9999, obe komponenti sta od 1 oddaljeni manj kot 0,0002.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#majhen-pivot-prava
besedilo: »Prava rešitev pa je blizu $(1;\ 1)$!« -/
theorem majhen_pivot_prava (x y : ℝ) (h1 : 0.0001 * x + y = 1) (h2 : x + y = 2) : x = 10000 / 9999 ∧ y = 9998 / 9999 ∧ |x - 1| < 0.0002 ∧ |y - 1| < 0.0002 := by
  have hx : x = 10000 / 9999 := by linarith
  have hy : y = 9998 / 9999 := by linarith
  subst hx hy
  refine ⟨rfl, rfl, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num

example := majhen_pivot_prava (10000 / 9999) (9998 / 9999) (by norm_num) (by norm_num)

/-- Razlaga 6, premisli: po zamenjavi je množitelj 0,0001; 0,9999 in 0,9998 se zaokrožita na 1, zato y = 1 in x = 1.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#po-zamenjavi
besedilo: »Od druge vrstice odštejemo zelo majhen večkratnik prve: $0{,}9999y = 0{,}9998$, zaokroženo $y = 1$, nato $x = 2 - 1 = 1$.« -/
theorem po_zamenjavi : (0.0001 / 1 : ℝ) = 0.0001 ∧ (1 - 0.0001 * 1 : ℝ) = 0.9999 ∧ (1 - 0.0001 * 2 : ℝ) = 0.9998 ∧ Z3 0.9999 1 ∧ Z3 0.9998 1 ∧ (2 - 1 : ℝ) = 1 := by
  refine ⟨by norm_num, by norm_num, by norm_num, z3 (-3) 1000 ?_ ?_ ?_ ?_ ?_, z3 (-3) 1000 ?_ ?_ ?_ ?_ ?_, by norm_num⟩
  all_goals norm_num [abs_of_pos]

/-! ## Občutljivost v zgledih -/

/-- Razlaga 7: inverz matrike lakirnice.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#lakirnica-inverz
besedilo: »A^{-1} = \begin{pmatrix} 101 & -100 \\ -100 & 100 \end{pmatrix}« -/
theorem lakirnica_inverz : La * !![101, -100; -100, 100] = 1 ∧ La⁻¹ = !![101, -100; -100, 100] := by
  refine ⟨?_, iLa⟩
  rw [← iLa]; exact Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr dLa)

/-- pomozno -/
theorem nLa : ‖La‖ = 2.01 ∧ ‖La⁻¹‖ = 201 := by
  rw [iLa]; unfold La; rw [nm2, nm2]; norm_num [abs_of_pos]

/-- Razlaga 7 in Naloga 3 b: κ(A) = 2,01 · 201 = 404,01.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#lakirnica-kapa
besedilo: »zato je $\kappa(A) = 2{,}01 \cdot 201 = 404{,}01$.« -/
theorem lakirnica_kapa : kap La = 2.01 * 201 ∧ (2.01 * 201 : ℝ) = 404.01 := by
  unfold kap; rw [nLa.1, nLa.2]; norm_num

/-- Razlaga 7 in Naloga 3, korak 4: meja 404,01 · 0,01/2,01 = 2,01 je približno 200 %, dejanska relativna sprememba pa 1.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#lakirnica-meja
besedilo: »zato ocena dovoljuje relativno napako do $404{,}01 \cdot \frac{0{,}01}{2{,}01} = 2{,}01$.« -/
theorem lakirnica_meja : (404.01 * (0.01 / 2.01) : ℝ) = 2.01 ∧ |(0.01 / 2.01 : ℝ) - 0.005| < 0.0001 ∧ ‖(![0, 0.01] : Fin 2 → ℝ)‖ / ‖(![2, 2.01] : Fin 2 → ℝ)‖ = 0.01 / 2.01 ∧
    ‖(![0, 2] - ![1, 1] : Fin 2 → ℝ)‖ / ‖(![1, 1] : Fin 2 → ℝ)‖ = 1 := by
  have h : (![0, 2] - ![1, 1] : Fin 2 → ℝ) = ![-1, 1] := by ext i; fin_cases i <;> norm_num
  rw [h, nv2, nv2, nv2, nv2]
  refine ⟨by norm_num, ?_, ?_, ?_⟩
  · rw [abs_lt]; constructor <;> norm_num
  · norm_num [abs_of_pos]
  · norm_num

/-- Razlaga 7, skica: pri a = 2 je κ = 9; premik drugega signala za tisočinko premakne rešitev za tisočinko, pri a = 1,01 pa za desetino.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#skica-a-dva
besedilo: »Pri $a = 2$ je $\kappa(A)$ le še $9$ in ista tisočinka premakne rezultat za tisočinko.« -/
theorem skica_a_dva : kap !![1, 1; 1, 2] = 9 ∧ (∀ x y s : ℝ, x + y = 2 → x + 2 * y = s → ∀ x' y', x' + y' = 2 → x' + 2 * y' = s + 0.001 → x' - x = -0.001 ∧ y' - y = 0.001) ∧
    ∀ x y s : ℝ, x + y = 2 → x + 1.01 * y = s → ∀ x' y', x' + y' = 2 → x' + 1.01 * y' = s + 0.001 → x' - x = -0.1 ∧ y' - y = 0.1 := by
  refine ⟨?_, fun x y s h1 h2 x' y' h3 h4 => ⟨by linarith, by linarith⟩, fun x y s h1 h2 x' y' h3 h4 => ⟨by linarith, by linarith⟩⟩
  unfold kap
  rw [inv2 (a' := 2) (b' := -1) (c' := -1) (d' := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num), nm2, nm2]; norm_num

example := skica_a_dva.2.1 1 1 3 (by norm_num) (by norm_num) 0.999 1.001 (by norm_num) (by norm_num)

/-- Pogoste napake in Naloga 3 b: ostanek približka (0; 2) je (0; −0,01), relativna napaka pa 1.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#ostanek-lakirnice
besedilo: »Približek $(0;\ 2)$ v ponedeljkovem sistemu lakirnice zgreši desno stran le za $0{,}01$, prava rešitev pa je $(1;\ 1)$.« -/
theorem ostanek_lakirnice : ![2, 2.01] - La *ᵥ ![0, 2] = ![0, -0.01] ∧ ‖![2, 2.01] - La *ᵥ ![0, 2]‖ = 0.01 ∧ La *ᵥ ![1, 1] = ![2, 2.01] := by
  have h : ![2, 2.01] - La *ᵥ ![0, 2] = ![0, -0.01] := by unfold La; rw [mv2]; ext i; fin_cases i <;> norm_num
  refine ⟨h, by rw [h, nv2]; norm_num [abs_of_pos], ?_⟩
  unfold La; rw [mv2, v2]; norm_num

/-- Naloga 3 c: ‖B‖ = 0,01, ‖B⁻¹‖ = 100, κ(B) = 1, determinanta pa 0,0001.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#naloga3-senzorja
besedilo: »$\lVert B\rVert = 0{,}01$ in $\lVert B^{-1}\rVert = 100$, zato je $\kappa(B) = 0{,}01 \cdot 100 = 1$.« -/
theorem naloga3_senzorja : ‖(!![0.01, 0; 0, 0.01] : Matrix (Fin 2) (Fin 2) ℝ)‖ = 0.01 ∧ ‖(!![0.01, 0; 0, 0.01] : Matrix (Fin 2) (Fin 2) ℝ)⁻¹‖ = 100 ∧
    kap !![0.01, 0; 0, 0.01] = 1 ∧ (!![0.01, 0; 0, 0.01] : Matrix (Fin 2) (Fin 2) ℝ).det = 0.0001 := by
  have h1 : ‖(!![0.01, 0; 0, 0.01] : Matrix (Fin 2) (Fin 2) ℝ)‖ = 0.01 := by rw [nm2]; norm_num [abs_of_pos]
  have h2 : ‖(!![0.01, 0; 0, 0.01] : Matrix (Fin 2) (Fin 2) ℝ)⁻¹‖ = 100 := by
    rw [inv2 (a' := 100) (b' := 0) (c' := 0) (d' := 100) (by norm_num) (by norm_num) (by norm_num) (by norm_num), nm2]; norm_num [abs_of_pos]
  refine ⟨h1, h2, by unfold kap; rw [h1, h2]; norm_num, by rw [Matrix.det_fin_two_of]; norm_num⟩

/-! ## Iteracije v zgledih -/

/-- pomozno -/
theorem jac3 (A : Matrix (Fin 3) (Fin 3) ℝ) (b x : Fin 3 → ℝ) : jac A b x =
    ![(b 0 - (A 0 1 * x 1 + A 0 2 * x 2)) / A 0 0, (b 1 - (A 1 0 * x 0 + A 1 2 * x 2)) / A 1 1, (b 2 - (A 2 0 * x 0 + A 2 1 * x 1)) / A 2 2] := by
  ext i
  fin_cases i
  · change jac A b x 0 = _; rw [jac, show univ.erase (0 : Fin 3) = {1, 2} by decide, Finset.sum_pair (by decide)]; simp; ring
  · change jac A b x 1 = _; rw [jac, show univ.erase (1 : Fin 3) = {0, 2} by decide, Finset.sum_pair (by decide)]; simp; ring
  · change jac A b x 2 = _; rw [jac, show univ.erase (2 : Fin 3) = {0, 1} by decide, Finset.sum_pair (by decide)]; simp; ring

/-- pomozno -/
theorem gs3 (A : Matrix (Fin 3) (Fin 3) ℝ) (b x : Fin 3 → ℝ) {u v w : ℝ} (h0 : (b 0 - (A 0 1 * x 1 + A 0 2 * x 2)) / A 0 0 = u)
    (h1 : (b 1 - (A 1 0 * u + A 1 2 * x 2)) / A 1 1 = v) (h2 : (b 2 - (A 2 0 * u + A 2 1 * v)) / A 2 2 = w) : gs A b x = ![u, v, w] := by
  have e0 : gs A b x 0 = u := by
    rw [gsv, show univ.erase (0 : Fin 3) = {1, 2} by decide, Finset.sum_pair (by decide), ← h0]; simp; ring
  have e1 : gs A b x 1 = v := by
    rw [gsv, show univ.erase (1 : Fin 3) = {0, 2} by decide, Finset.sum_pair (by decide), e0, ← h1]; simp; ring
  have e2 : gs A b x 2 = w := by
    rw [gsv, show univ.erase (2 : Fin 3) = {0, 1} by decide, Finset.sum_pair (by decide), e0, e1, ← h2]; simp; ring
  ext i; fin_cases i
  · exact e0
  · exact e1
  · exact e2

/-- pomozno -/
theorem jac2 (A : Matrix (Fin 2) (Fin 2) ℝ) (b x : Fin 2 → ℝ) : jac A b x = ![(b 0 - A 0 1 * x 1) / A 0 0, (b 1 - A 1 0 * x 0) / A 1 1] := by
  ext i
  fin_cases i
  · change jac A b x 0 = _; rw [jac, show univ.erase (0 : Fin 2) = {1} by decide, Finset.sum_singleton]; simp; ring
  · change jac A b x 1 = _; rw [jac, show univ.erase (1 : Fin 2) = {0} by decide, Finset.sum_singleton]; simp; ring

/-- pomozno -/
theorem gs2 (A : Matrix (Fin 2) (Fin 2) ℝ) (b x : Fin 2 → ℝ) {u v : ℝ} (h0 : (b 0 - A 0 1 * x 1) / A 0 0 = u) (h1 : (b 1 - A 1 0 * u) / A 1 1 = v) :
    gs A b x = ![u, v] := by
  have e0 : gs A b x 0 = u := by rw [gsv, show univ.erase (0 : Fin 2) = {1} by decide, Finset.sum_singleton, ← h0]; simp; ring
  have e1 : gs A b x 1 = v := by rw [gsv, show univ.erase (1 : Fin 2) = {0} by decide, Finset.sum_singleton, e0, ← h1]; simp; ring
  ext i; fin_cases i
  · exact e0
  · exact e1

/-- Vsaka komponenta u se od zapisane v razlikuje za največ 0,05 (zapis na eno decimalko). -/
def Dec1 (u v : Fin 3 → ℝ) : Prop := ∀ i, |u i - v i| ≤ 0.05

/-- pomozno -/
theorem dec1 {a b c d e f : ℝ} (h1 : |a - d| ≤ 0.05) (h2 : |b - e| ≤ 0.05) (h3 : |c - f| ≤ 0.05) : Dec1 ![a, b, c] ![d, e, f] := by
  intro i; fin_cases i
  · simpa using h1
  · simpa using h2
  · simpa using h3

/-- pomozno -/
theorem hj1 : jac Ha bH (0 : Fin 3 → ℝ) = ![40, 100 / 9, 110 / 9] := by rw [jac3, v3]; norm_num [Ha, bH]

/-- pomozno -/
theorem hj2 : jac Ha bH ![40, 100 / 9, 110 / 9] = ![385 / 9, 2560 / 81, 1390 / 81] := by rw [jac3, v3]; norm_num [Ha, bH]

/-- pomozno -/
theorem hj3 : jac Ha bH ![385 / 9, 2560 / 81, 1390 / 81] = ![3880 / 81, 24740 / 729, 19150 / 729] := by rw [jac3, v3]; norm_num [Ha, bH]

/-- pomozno -/
theorem hj4 : jac Ha bH ![3880 / 81, 24740 / 729, 19150 / 729] = ![35345 / 729, 250880 / 6561, 179150 / 6561] := by rw [jac3, v3]; norm_num [Ha, bH]

/-- pomozno -/
theorem hj5 : jac Ha bH ![35345 / 729, 250880 / 6561, 179150 / 6561] = ![325160 / 6561, 2286820 / 59049, 1725230 / 59049] := by rw [jac3, v3]; norm_num [Ha, bH]

/-- pomozno -/
theorem hj6 : jac Ha bH ![325160 / 6561, 2286820 / 59049, 1725230 / 59049] = ![2933665 / 59049, 21061120 / 531441, 15642670 / 531441] := by rw [jac3, v3]; norm_num [Ha, bH]

/-- pomozno -/
theorem hg1 : gs Ha bH (0 : Fin 3 → ℝ) = ![40, 260 / 9, 2030 / 81] := gs3 _ _ _ (by norm_num [Ha, bH]) (by norm_num [Ha, bH]) (by norm_num [Ha, bH])

/-- pomozno -/
theorem hg2 : gs Ha bH ![40, 260 / 9, 2030 / 81] = ![425 / 9, 27460 / 729, 190030 / 6561] := gs3 _ _ _ (by norm_num [Ha, bH]) (by norm_num [Ha, bH]) (by norm_num [Ha, bH])

/-- pomozno -/
theorem hg3 : gs Ha bH ![425 / 9, 27460 / 729, 190030 / 6561] = ![36025 / 729, 2333060 / 59049, 15827630 / 531441] := gs3 _ _ _ (by norm_num [Ha, bH]) (by norm_num [Ha, bH]) (by norm_num [Ha, bH])

/-- pomozno -/
theorem hg4 : gs Ha bH ![36025 / 729, 2333060 / 59049, 15827630 / 531441] = ![2945225 / 59049, 190827460 / 4782969, 1289436430 / 43046721] := gs3 _ _ _ (by norm_num [Ha, bH]) (by norm_num [Ha, bH]) (by norm_num [Ha, bH])

/-- pomozno -/
theorem hg5 : gs Ha bH ![2945225 / 59049, 190827460 / 4782969, 1289436430 / 43046721] = ![239025625 / 4782969, 15488467460 / 387420489, 104570123630 / 3486784401] := gs3 _ _ _ (by norm_num [Ha, bH]) (by norm_num [Ha, bH]) (by norm_num [Ha, bH])

/-- pomozno -/
theorem hg6 : gs Ha bH ![239025625 / 4782969, 15488467460 / 387420489, 104570123630 / 3486784401] = ![19368936425 / 387420489, 1255100398660 / 31381059609, 8472318151630 / 282429536481] := gs3 _ _ _ (by norm_num [Ha, bH]) (by norm_num [Ha, bH]) (by norm_num [Ha, bH])

/-- Razlaga 8, tabela: 1., 3. in 6. Jacobijev približek na eno decimalko.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#tabela-jacobi
besedilo: »| J 6 | $49{,}7$ | $39{,}6$ | $29{,}4$ |« -/
theorem tabela_jacobi : Dec1 ((jac Ha bH)^[1] 0) ![40.0, 11.1, 12.2] ∧ Dec1 ((jac Ha bH)^[3] 0) ![47.9, 33.9, 26.3] ∧ Dec1 ((jac Ha bH)^[6] 0) ![49.7, 39.6, 29.4] := by
  simp only [Function.iterate_succ_apply, Function.iterate_zero, id, hj1, hj2, hj3, hj4, hj5, hj6]
  refine ⟨dec1 ?_ ?_ ?_, dec1 ?_ ?_ ?_, dec1 ?_ ?_ ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num

/-- Razlaga 8, tabela: 1., 3. in 6. Gauss-Seidlov približek na eno decimalko.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#tabela-gauss-seidel
besedilo: »| GS 6 | $50{,}0$ | $40{,}0$ | $30{,}0$ |« -/
theorem tabela_gauss_seidel : Dec1 ((gs Ha bH)^[1] 0) ![40.0, 28.9, 25.1] ∧ Dec1 ((gs Ha bH)^[3] 0) ![49.4, 39.5, 29.8] ∧ Dec1 ((gs Ha bH)^[6] 0) ![50.0, 40.0, 30.0] := by
  simp only [Function.iterate_succ_apply, Function.iterate_zero, id, hg1, hg2, hg3, hg4, hg5, hg6]
  refine ⟨dec1 ?_ ?_ ?_, dec1 ?_ ?_ ?_, dec1 ?_ ?_ ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num

/-- Razlaga 8, preizkus: c₂ v prvem Gauss-Seidlovem koraku je (50 + 2·40 + 0)/4,5 ≈ 28,9.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#drugi-v-prvem-gs
besedilo: »$\frac{50 + 2 \cdot 40 + 0}{4{,}5} \approx 28{,}9$, ker že upoštevamo $c_1 = 40$.« -/
theorem drugi_v_prvem_gs : gs Ha bH 0 1 = (50 + 2 * 40 + 0) / 4.5 ∧ |((50 + 2 * 40 + 0) / 4.5 : ℝ) - 28.9| < 0.05 := by
  constructor
  · rw [hg1]; norm_num
  · rw [abs_lt]; constructor <;> norm_num

/-- pomozno -/
theorem qmax3 {A : Matrix (Fin 3) (Fin 3) ℝ} {r : Fin 3 → ℝ} {q : ℝ} (h : ∀ i, 1 / |A i i| * ∑ j ∈ univ.erase i, |A i j| = r i) (h1 : ∀ i, r i ≤ q) (i : Fin 3) (h2 : r i = q) :
    qD A = q := by
  refine le_antisymm (ciSup_le fun i => (h i).trans_le (h1 i)) ?_
  rw [← h2, ← h i]
  exact le_ciSup (f := fun i => 1 / |A i i| * ∑ j ∈ univ.erase i, |A i j|) (Set.finite_range _).bddAbove i

/-- pomozno -/
theorem sddH : SDD Ha := by
  intro i; unfold Ha
  fin_cases i
  · rw [show univ.erase (⟨0, by norm_num⟩ : Fin 3) = {1, 2} by decide, Finset.sum_pair (by decide)]; norm_num [abs_of_pos]
  · rw [show univ.erase (⟨1, by norm_num⟩ : Fin 3) = {0, 2} by decide, Finset.sum_pair (by decide)]; norm_num [abs_of_pos]
  · rw [show univ.erase (⟨2, by norm_num⟩ : Fin 3) = {0, 1} by decide, Finset.sum_pair (by decide)]; norm_num [abs_of_pos]

/-- pomozno -/
theorem qHa : qD Ha = 2 / 3 := by
  refine qmax3 (r := ![1 / 4, 3 / 4.5, 2 / 4.5]) (fun i => ?_) (fun i => ?_) 1 (by norm_num)
  · unfold Ha
    fin_cases i
    · rw [show univ.erase (⟨0, by norm_num⟩ : Fin 3) = {1, 2} by decide, Finset.sum_pair (by decide)]; norm_num [abs_of_pos]
    · rw [show univ.erase (⟨1, by norm_num⟩ : Fin 3) = {0, 2} by decide, Finset.sum_pair (by decide)]; norm_num [abs_of_pos]
    · rw [show univ.erase (⟨2, by norm_num⟩ : Fin 3) = {0, 1} by decide, Finset.sum_pair (by decide)]; norm_num [abs_of_pos]
  · fin_cases i <;> norm_num

/-- Razlaga 9, premisli: matrika hal je strogo diagonalno dominantna, q = 3/4,5 = 2/3, ocena pri razliki 0,01 pa 0,02, kar ni pod 0,01.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#hale-q
besedilo: »Ocena da $\frac{q}{1-q} \cdot 0{,}01 = 2 \cdot 0{,}01 = 0{,}02$, zato napaka pod $0{,}01$ ni zagotovljena.« -/
theorem hale_q : SDD Ha ∧ qD Ha = 3 / 4.5 ∧ (3 / 4.5 : ℝ) = 2 / 3 ∧ qD Ha / (1 - qD Ha) * 0.01 = 2 * 0.01 ∧ (2 * 0.01 : ℝ) = 0.02 ∧ ¬ (0.02 : ℝ) < 0.01 := by
  rw [qHa]; exact ⟨sddH, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-! ## Rešeni primeri -/

/-- Primer 1, korak 1: množitelj 2, u₂₂ = 5; L in U sta LU razcep.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#primer1-razcep
besedilo: »Množitelj $\ell_{21} = \frac{4}{2} = 2$, novi element $u_{22} = 11 - 2 \cdot 3 = 5$.« -/
theorem primer1_razcep : (4 / 2 : ℝ) = 2 ∧ (11 - 2 * 3 : ℝ) = 5 ∧ JeLU !![2, 3; 4, 11] !![1, 0; 2, 1] !![2, 3; 0, 5] := by
  refine ⟨by norm_num, by norm_num, sp2 _, zg2 _ _ _, ?_⟩
  rw [Matrix.mul_fin_two]; norm_num

/-- Primer 1, koraka 2 in 4: y = (13; 15), x = (2; 3); edina rešitev; preizkus za baker.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#primer1-prva-sarza
besedilo: »Prva šarža, navzdol: $y_1 = 13$, $y_2 = 41 - 2 \cdot 13 = 15$. Navzgor: $x_2 = \frac{15}{5} = 3$, $x_1 = \frac{13 - 3 \cdot 3}{2} = 2$.« -/
theorem primer1_prva_sarza : (41 - 2 * 13 : ℝ) = 15 ∧ (15 / 5 : ℝ) = 3 ∧ ((13 - 3 * 3) / 2 : ℝ) = 2 ∧ (4 * 2 + 11 * 3 : ℝ) = 41 ∧
    ∀ x y : ℝ, !![2, 3; 4, 11] *ᵥ ![x, y] = ![13, 41] ↔ x = 2 ∧ y = 3 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, fun x y => ?_⟩
  rw [mv2, v2]
  constructor
  · rintro ⟨h1, h2⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Primer 1, korak 3: y = (12; 10), x = (3; 2); edina rešitev.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#primer1-druga-sarza
besedilo: »$y_1 = 12$, $y_2 = 34 - 2 \cdot 12 = 10$, $x_2 = \frac{10}{5} = 2$, $x_1 = \frac{12 - 3 \cdot 2}{2} = 3$.« -/
theorem primer1_druga_sarza : (34 - 2 * 12 : ℝ) = 10 ∧ (10 / 5 : ℝ) = 2 ∧ ((12 - 3 * 2) / 2 : ℝ) = 3 ∧
    ∀ x y : ℝ, !![2, 3; 4, 11] *ᵥ ![x, y] = ![12, 34] ↔ x = 3 ∧ y = 2 := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun x y => ?_⟩
  rw [mv2, v2]
  constructor
  · rintro ⟨h1, h2⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Matrika nosilne plošče. -/
def Pl : Matrix (Fin 2) (Fin 2) ℝ := !![4, -1; -1, 4]

/-- pomozno -/
theorem qPl : qD Pl = 1 / 4 := by
  have h : ∀ i, 1 / |Pl i i| * ∑ j ∈ univ.erase i, |Pl i j| = 1 / 4 := by
    intro i; unfold Pl; fin_cases i
    · rw [show univ.erase (⟨0, by norm_num⟩ : Fin 2) = {1} by decide]; norm_num
    · rw [show univ.erase (⟨1, by norm_num⟩ : Fin 2) = {0} by decide]; norm_num
  unfold qD; rw [funext h, ciSup_const]

/-- pomozno -/
theorem pj1 : jac Pl ![200, 100] 0 = ![50, 25] := by rw [jac2, v2]; norm_num [Pl]

/-- pomozno -/
theorem pj2 : jac Pl ![200, 100] ![50, 25] = ![56.25, 37.5] := by rw [jac2, v2]; norm_num [Pl]

/-- pomozno -/
theorem pj3 : jac Pl ![200, 100] ![56.25, 37.5] = ![59.375, 39.0625] := by rw [jac2, v2]; norm_num [Pl]

/-- pomozno -/
theorem pg1 : gs Pl ![200, 100] 0 = ![50, 37.5] := gs2 _ _ _ (by norm_num [Pl]) (by norm_num [Pl])

/-- pomozno -/
theorem pg2 : gs Pl ![200, 100] ![50, 37.5] = ![59.375, 39.84375] := gs2 _ _ _ (by norm_num [Pl]) (by norm_num [Pl])

/-- Primer 2, podatki: povprečji štirih sosed dasta enačbi 4T₁ − T₂ = 200 in −T₁ + 4T₂ = 100.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#primer2-povprecje
besedilo: »V modelu tanke jeklene plošče je ustaljena temperatura notranje točke mreže povprečje štirih sosednjih.« -/
theorem primer2_povprecje (T₁ T₂ : ℝ) : (T₁ = (100 + 50 + 50 + T₂) / 4 ∧ T₂ = (50 + 50 + 0 + T₁) / 4) ↔ (4 * T₁ - T₂ = 200 ∧ -T₁ + 4 * T₂ = 100) := by
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- Primer 2, korak 1: stroga diagonalna dominantnost in q = 1/4.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#primer2-konvergenca
besedilo: »Konvergenca je zagotovljena, ker je $4 > 1$ v obeh vrsticah; $q = \frac{1}{4}$.« -/
theorem primer2_konvergenca : SDD Pl ∧ (4 : ℝ) > 1 ∧ qD Pl = 1 / 4 := ⟨sdd1, by norm_num, qPl⟩

/-- Primer 2, koraki 2 do 4: trije Jacobijevi koraki iz (0; 0).
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#primer2-jacobi
besedilo: »Tretji korak: $T_1 = \frac{237{,}5}{4} = 59{,}375$, $T_2 = \frac{156{,}25}{4} = 39{,}0625$.« -/
theorem primer2_jacobi : jac Pl ![200, 100] 0 = ![200 / 4, 100 / 4] ∧ (jac Pl ![200, 100])^[2] 0 = ![225 / 4, 150 / 4] ∧
    (jac Pl ![200, 100])^[3] 0 = ![237.5 / 4, 156.25 / 4] ∧ (![200 / 4, 100 / 4] : Fin 2 → ℝ) = ![50, 25] ∧ (![225 / 4, 150 / 4] : Fin 2 → ℝ) = ![56.25, 37.5] ∧
    (![237.5 / 4, 156.25 / 4] : Fin 2 → ℝ) = ![59.375, 39.0625] := by
  simp only [Function.iterate_succ_apply, Function.iterate_zero, id, pj1, pj2, pj3, v2]
  norm_num

/-- Primer 2, korak 5: d = 3,125, q/(1−q) = 1/3 in ocena 3,125/3 ≈ 1,04 za napako e₃.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#primer2-ocena
besedilo: »Zadnja sprememba je $d = 3{,}125$. Ker je $\frac{q}{1-q} = \frac{1}{3}$, je $e_3 \le \frac{3{,}125}{3} \approx 1{,}04$.« -/
theorem primer2_ocena : ‖(jac Pl ![200, 100])^[3] 0 - (jac Pl ![200, 100])^[2] 0‖ = 3.125 ∧ qD Pl / (1 - qD Pl) = 1 / 3 ∧
    ‖(jac Pl ![200, 100])^[3] 0 - ![60, 40]‖ ≤ 3.125 / 3 ∧ |(3.125 / 3 : ℝ) - 1.04| < 0.005 := by
  have h1 : ‖(jac Pl ![200, 100])^[3] 0 - (jac Pl ![200, 100])^[2] 0‖ = 3.125 := by
    simp only [Function.iterate_succ_apply, Function.iterate_zero, id, pj1, pj2, pj3]
    rw [show (![59.375, 39.0625] - ![56.25, 37.5] : Fin 2 → ℝ) = ![3.125, 1.5625] by ext i; fin_cases i <;> norm_num, nv2]; norm_num [abs_of_pos]
  have h2 := (ocena_koraka (A := Pl) sdd1 s60 (jac _ _) (Or.inl rfl) 0 2).2
  refine ⟨h1, by rw [qPl]; norm_num, ?_, by rw [abs_lt]; constructor <;> norm_num⟩
  rw [h1, qPl] at h2
  exact h2.trans (by norm_num)

/-- Primer 2, korak 6: dva Gauss-Seidlova koraka.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#primer2-gauss-seidel
besedilo: »$T_1 = 50$, $T_2 = \frac{100 + 50}{4} = 37{,}5$, nato $T_1 = \frac{237{,}5}{4} = 59{,}375$, $T_2 = \frac{159{,}375}{4} \approx 39{,}84$.« -/
theorem primer2_gauss_seidel : gs Pl ![200, 100] 0 = ![50, (100 + 50) / 4] ∧ ((100 + 50) / 4 : ℝ) = 37.5 ∧ (gs Pl ![200, 100])^[2] 0 = ![237.5 / 4, 159.375 / 4] ∧
    (237.5 / 4 : ℝ) = 59.375 ∧ |(159.375 / 4 : ℝ) - 39.84| < 0.005 := by
  simp only [Function.iterate_succ_apply, Function.iterate_zero, id, pg1, pg2, v2]
  norm_num [abs_lt]

/-- Primer 2, korak 7: edina rešitev je (60; 40), napaka tretjega Jacobijevega približka pa 0,9375.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#primer2-prava
besedilo: »Prava rešitev je $T_1 = 60$, $T_2 = 40$. Napaka Jacobijevega približka je $40 - 39{,}0625 = 0{,}9375$, kar je res pod oceno.« -/
theorem primer2_prava : (∀ x y : ℝ, 4 * x - y = 200 ∧ -x + 4 * y = 100 ↔ x = 60 ∧ y = 40) ∧ (40 - 39.0625 : ℝ) = 0.9375 ∧
    ‖(jac Pl ![200, 100])^[3] 0 - ![60, 40]‖ = 0.9375 ∧ (0.9375 : ℝ) < 3.125 / 3 := by
  refine ⟨fun x y => ⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, by rintro ⟨rfl, rfl⟩; norm_num⟩, by norm_num, ?_, by norm_num⟩
  simp only [Function.iterate_succ_apply, Function.iterate_zero, id, pj1, pj2, pj3]
  rw [show (![59.375, 39.0625] - ![60, 40] : Fin 2 → ℝ) = ![-0.625, -0.9375] by ext i; fin_cases i <;> norm_num, nv2]; norm_num [abs_of_pos]

/-- Matrika vezja. -/
def Ve : Matrix (Fin 3) (Fin 3) ℝ := !![1, -1, -1; 4, 2, 0; 0, -2, 4]

/-- Permutacijska matrika, ki vrstice postavi v red 2, 3, 1. -/
def Pv : Matrix (Fin 3) (Fin 3) ℝ := !![0, 1, 0; 0, 0, 1; 1, 0, 0]

/-- Primer 3, koraka 1 in 2: množitelja 1/4 in 0,75, ostanek (0; −1,5; −1), zadnji pivot −4.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#primer3-eliminacija
besedilo: »Novi množitelj je $\frac{-1{,}5}{-2} = 0{,}75$, zadnji pivot pa $-1 - 0{,}75 \cdot 4 = -4$.« -/
theorem primer3_eliminacija : (![1, -1, -1] : Fin 3 → ℝ) - (1 / 4 : ℝ) • ![4, 2, 0] = ![0, -1.5, -1] ∧ |(-1.5 : ℝ)| < |(-2 : ℝ)| ∧ (-1.5 / (-2) : ℝ) = 0.75 ∧ (-1 - 0.75 * 4 : ℝ) = -4 := by
  refine ⟨?_, by norm_num [abs_of_pos], by norm_num, by norm_num⟩
  ext i; fin_cases i <;> norm_num

/-- Primer 3, korak 3: PA = LU z zapisanima L in U; P postavi vrstice v red 2, 3, 1.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#primer3-razcep
besedilo: »L = \begin{pmatrix} 1 & 0 & 0 \\ 0 & 1 & 0 \\ 0{,}25 & 0{,}75 & 1 \end{pmatrix}« -/
theorem primer3_razcep : Pv * Ve = !![4, 2, 0; 0, -2, 4; 1, -1, -1] ∧ JeLU (Pv * Ve) !![1, 0, 0; 0, 1, 0; 0.25, 0.75, 1] !![4, 2, 0; 0, -2, 4; 0, 0, -4] := by
  have h : Pv * Ve = !![4, 2, 0; 0, -2, 4; 1, -1, -1] := by
    unfold Pv Ve; ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_three]
  refine ⟨h, sp3 _ _ _, zg3 _ _ _ _ _ _, ?_⟩
  rw [h]; ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_three]

/-- Primer 3, korak 4: Pb = (24; 8; 0) in y = (24; 8; −12).
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#primer3-navzdol
besedilo: »$y_1 = 24$, $y_2 = 8$, $y_3 = -0{,}25 \cdot 24 - 0{,}75 \cdot 8$, torej $y_3 = -12$.« -/
theorem primer3_navzdol : Pv *ᵥ ![0, 24, 8] = ![24, 8, 0] ∧ (-0.25 * 24 - 0.75 * 8 : ℝ) = -12 ∧ !![1, 0, 0; 0, 1, 0; 0.25, 0.75, 1] *ᵥ ![24, 8, -12] = (![24, 8, 0] : Fin 3 → ℝ) := by
  unfold Pv; rw [mv3, mv3, v3, v3]; norm_num

/-- Primer 3, korak 5: I₃ = 3, I₂ = 2, I₁ = 5; edina rešitev sistema; preizkus v vozlišču.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#primer3-tokovi
besedilo: »$I_3 = \frac{-12}{-4} = 3$, $I_2 = \frac{8 - 4 \cdot 3}{-2} = 2$, $I_1 = \frac{24 - 2 \cdot 2}{4} = 5$.« -/
theorem primer3_tokovi : (-12 / (-4) : ℝ) = 3 ∧ ((8 - 4 * 3) / (-2) : ℝ) = 2 ∧ ((24 - 2 * 2) / 4 : ℝ) = 5 ∧ (5 - 2 - 3 : ℝ) = 0 ∧
    ∀ a b c : ℝ, (a - b - c = 0 ∧ 4 * a + 2 * b = 24 ∧ -2 * b + 4 * c = 8) ↔ (a = 5 ∧ b = 2 ∧ c = 3) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, fun a b c => ⟨fun ⟨h1, h2, h3⟩ => ⟨by linarith, by linarith, by linarith⟩, ?_⟩⟩
  rintro ⟨rfl, rfl, rfl⟩; norm_num

/-- Primer 3, korak 6: brez drugega vira so tokovi 4,5; 3 in 1,5.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#primer3-brez-vira
besedilo: »$I_3 = \frac{-6}{-4} = 1{,}5$, $I_2 = \frac{0 - 4 \cdot 1{,}5}{-2} = 3$, $I_1 = \frac{24 - 2 \cdot 3}{4} = 4{,}5$.« -/
theorem primer3_brez_vira : Pv *ᵥ ![0, 24, 0] = ![24, 0, 0] ∧ (-0.25 * 24 : ℝ) = -6 ∧ (-6 / (-4) : ℝ) = 1.5 ∧ ((0 - 4 * 1.5) / (-2) : ℝ) = 3 ∧ ((24 - 2 * 3) / 4 : ℝ) = 4.5 ∧
    ∀ a b c : ℝ, (a - b - c = 0 ∧ 4 * a + 2 * b = 24 ∧ -2 * b + 4 * c = 0) ↔ (a = 4.5 ∧ b = 3 ∧ c = 1.5) := by
  refine ⟨by unfold Pv; rw [mv3, v3]; norm_num, by norm_num, by norm_num, by norm_num, by norm_num, fun a b c => ⟨fun ⟨h1, h2, h3⟩ => ⟨by linarith, by linarith, by linarith⟩, ?_⟩⟩
  rintro ⟨rfl, rfl, rfl⟩; norm_num

/-- Primer 3, korak 7: det A = 4·(−2)·(−4) = 32, D₁ = 1, D₂ = 6, D₃ = 32, zato razcep obstaja tudi brez zamenjav.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#primer3-determinanta
besedilo: »Vodilne poddeterminante prvotne matrike so $D_1 = 1$, $D_2 = 1 \cdot 2 - (-1) \cdot 4 = 6$ in $D_3 = 32$.« -/
theorem primer3_determinanta : Ve.det = 4 * (-2) * (-4) ∧ (4 * (-2) * (-4) : ℝ) = 32 ∧ Dm Ve 1 (by norm_num) = 1 ∧ Dm Ve 2 (by norm_num) = 1 * 2 - (-1) * 4 ∧ (1 * 2 - (-1) * 4 : ℝ) = 6 ∧
    Dm Ve 3 le_rfl = 32 ∧ ∃ L U, JeLU Ve L U := by
  have h0 : Ve.det = 4 * (-2) * (-4) := by unfold Ve; rw [Matrix.det_fin_three]; norm_num [Matrix.cons_val_two]
  have h1 : Dm Ve 1 (by norm_num) = 1 := by unfold Dm; rw [Matrix.det_fin_one]; rfl
  have h2 : Dm Ve 2 (by norm_num) = 1 * 2 - (-1) * 4 := by unfold Dm; rw [Matrix.det_fin_two]; rfl
  have h3 : Dm Ve 3 le_rfl = 32 := by rw [dmn, h0]; norm_num
  refine ⟨h0, by norm_num, h1, h2, by norm_num, h3, zadosten 3 Ve fun k hk hk1 => ?_⟩
  interval_cases k
  · rw [h1]; norm_num
  · rw [h2]; norm_num
  · rw [h3]; norm_num

/-- Primer 3, formula: iz PA = LU, kjer je P permutacijska matrika sestava s zamenjav po dveh vrstic (seznam l dolžine s), sledi det A = (−1)ˢ·u₁₁⋯uₙₙ.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#determinanta-zamenjave
besedilo: »$\det A = (-1)^s\,u_{11}u_{22}u_{33}$, kjer je $s$ število zamenjav« -/
theorem determinanta_zamenjave {n s : ℕ} {A L U : Matrix (Fin n) (Fin n) ℝ} {l : List (Equiv.Perm (Fin n))} (hl : ∀ σ ∈ l, σ.IsSwap) (hs : l.length = s)
    (h : JeLU (l.prod.permMatrix ℝ * A) L U) : A.det = (-1) ^ s * ∏ i, U i i := by
  have hP : (l.prod.permMatrix ℝ).det = (-1) ^ s := by rw [Matrix.det_permutation, Equiv.Perm.sign_prod_list_swap hl, hs]; push_cast; rfl
  have h1 : (l.prod.permMatrix ℝ * A).det = ∏ i, U i i := by rw [h.2.2, Matrix.det_mul, dsp h.1, dzg h.2.1, one_mul]
  rw [Matrix.det_mul, hP] at h1
  rw [← h1, ← mul_assoc, ← mul_pow]; norm_num

/-- Permutacijska matrika sestava zamenjav vrstic 1, 2 in 2, 3.
pomozno -/
theorem pvz : ([Equiv.swap 0 1, Equiv.swap 1 2] : List (Equiv.Perm (Fin 3))).prod.permMatrix ℝ = Pv := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [Pv, Equiv.Perm.permMatrix, PEquiv.toMatrix_apply, Equiv.swap_apply_def]

example := determinanta_zamenjave (s := 2) (l := [Equiv.swap 0 1, Equiv.swap 1 2]) (A := Ve)
  (by simp only [List.mem_cons, List.not_mem_nil, or_false]; rintro σ (rfl | rfl)
      · exact ⟨0, 1, by decide, rfl⟩
      · exact ⟨1, 2, by decide, rfl⟩) rfl (pvz ▸ primer3_razcep.2)

/-- Primer 4, korak 1: det A = 0,2 in zapisani inverz.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#primer4-inverz
besedilo: »$\det A = 2 \cdot 1{,}1 - 1 \cdot 2 = 0{,}2$« -/
theorem primer4_inverz : (!![2, 1; 2, 1.1] : Matrix (Fin 2) (Fin 2) ℝ).det = 2 * 1.1 - 1 * 2 ∧ (2 * 1.1 - 1 * 2 : ℝ) = 0.2 ∧
    (!![2, 1; 2, 1.1] : Matrix (Fin 2) (Fin 2) ℝ)⁻¹ = !![5.5, -5; -10, 10] :=
  ⟨Matrix.det_fin_two_of _ _ _ _, by norm_num, inv2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩

/-- Primer 4: normi 3,1 in 20, κ(A) = 62, napaka je največ 62 · 0,1 % = 6,2 %.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#primer4-obcutljivost
besedilo: »zato je $\kappa(A) = 3{,}1 \cdot 20 = 62$.« -/
theorem primer4_obcutljivost : (|2| + |1| : ℝ) = 3 ∧ (|2| + |1.1| : ℝ) = 3.1 ∧ ‖(!![2, 1; 2, 1.1] : Matrix (Fin 2) (Fin 2) ℝ)‖ = 3.1 ∧
    ‖(!![2, 1; 2, 1.1] : Matrix (Fin 2) (Fin 2) ℝ)⁻¹‖ = 20 ∧ kap !![2, 1; 2, 1.1] = 62 ∧ (62 * 0.1 : ℝ) = 6.2 := by
  have h1 : ‖(!![2, 1; 2, 1.1] : Matrix (Fin 2) (Fin 2) ℝ)‖ = 3.1 := by rw [nm2]; norm_num [abs_of_pos]
  have h2 : ‖(!![2, 1; 2, 1.1] : Matrix (Fin 2) (Fin 2) ℝ)⁻¹‖ = 20 := by rw [primer4_inverz.2.2, nm2]; norm_num [abs_of_pos]
  have h3 : kap !![2, 1; 2, 1.1] = 62 := by unfold kap; rw [h1, h2]; norm_num
  exact ⟨by norm_num, by norm_num [abs_of_pos], h1, h2, h3, by norm_num⟩

/-- Primer 4, odgovor: pri relativni napaki izplačil do 0,001 je relativna napaka količin največ 0,062.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#primer4-meja
besedilo: »Napaka je največ $62 \cdot 0{,}1\,\% = 6{,}2\,\%$.« -/
theorem primer4_meja (x dx b db : Fin 2 → ℝ) (e1 : !![2, 1; 2, 1.1] *ᵥ x = b) (e2 : b ≠ 0) (e3 : !![2, 1; 2, 1.1] *ᵥ (x + dx) = b + db)
    (e4 : ‖db‖ / ‖b‖ ≤ 0.001) : ‖dx‖ / ‖x‖ ≤ 0.062 := by
  have := (ocena_obcutljivosti (by rw [primer4_inverz.1]; norm_num) e1 e2 e3).2.2.2
  rw [primer4_obcutljivost.2.2.2.2.1] at this
  linarith

example := primer4_meja (x := ![1, 0]) (dx := 0) (b := ![2, 2]) (db := 0) (e1 := by rw [mv2, v2]; norm_num) (e2 := fun h => by simpa using congrFun h 0)
  (e3 := by rw [add_zero, add_zero, mv2, v2]; norm_num) (e4 := by rw [norm_zero, zero_div]; norm_num)

/-- Pogoste napake: matrika (1 2; 0 1) ni strogo diagonalno dominantna, Jacobijeva metoda pa po dveh korakih zadene rešitev iz vsakega začetka.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#ni-potreben
besedilo: »Pogoj je zadosten, ne potreben; metoda lahko vseeno konvergira.« -/
theorem ni_potreben : ¬ SDD (!![1, 2; 0, 1] : Matrix (Fin 2) (Fin 2) ℝ) ∧ ∀ a b : ℝ, ∀ x0 : Fin 2 → ℝ, ∀ k ≥ 2, (jac !![1, 2; 0, 1] ![a, b])^[k] x0 = ![a - 2 * b, b] ∧
    !![1, 2; 0, 1] *ᵥ ![a - 2 * b, b] = ![a, b] := by
  constructor
  · intro h
    have := h 0
    rw [show univ.erase (0 : Fin 2) = {1} by decide] at this; norm_num at this
  · intro a b x0 k hk
    refine ⟨?_, by rw [mv2, v2]; constructor <;> ring⟩
    obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hk
    induction m with
    | zero => simp only [add_zero, Function.iterate_succ_apply, Function.iterate_zero, id, jac2]; rw [v2]; norm_num
    | succ m ih => rw [← add_assoc, Function.iterate_succ_apply', ih (by omega), jac2, v2]; norm_num

example := ni_potreben.2 1 2 0 2 le_rfl

/-! ## Naloge -/

/-- Matrika togosti iz naloge 1. -/
def To : Matrix (Fin 3) (Fin 3) ℝ := !![4, -1, 0; -1, 4, -1; 0, -1, 4]

/-- Naloga 1 a: elementi razcepa −1/4, 15/4, −4/15, 56/15.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#naloga1-razcep
besedilo: »Nato $\ell_{32} = \frac{-1}{15/4} = -\frac{4}{15}$ in $u_{33} = 4 - \frac{4}{15} = \frac{56}{15}$.« -/
theorem naloga1_razcep : (4 - 1 / 4 : ℝ) = 15 / 4 ∧ (-1 / (15 / 4) : ℝ) = -(4 / 15) ∧ (4 - 4 / 15 : ℝ) = 56 / 15 ∧
    JeLU To !![1, 0, 0; -(1 / 4), 1, 0; 0, -(4 / 15), 1] !![4, -1, 0; 0, 15 / 4, -1; 0, 0, 56 / 15] := by
  refine ⟨by norm_num, by norm_num, by norm_num, sp3 _ _ _, zg3 _ _ _ _ _ _, ?_⟩
  unfold To; ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_three]

/-- Naloga 1 a: y = (2; 4,5; 11,2) in odmiki (1; 2; 3); edina rešitev.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#naloga1-odmiki
besedilo: »$x_3 = 11{,}2 \cdot \frac{15}{56} = 3$, $x_2 = (4{,}5 + 3) \cdot \frac{4}{15} = 2$, $x_1 = \frac{2 + 2}{4} = 1$.« -/
theorem naloga1_odmiki : (4 + 1 / 4 * 2 : ℝ) = 4.5 ∧ (10 + 4 / 15 * 4.5 : ℝ) = 11.2 ∧ (11.2 * (15 / 56) : ℝ) = 3 ∧ ((4.5 + 3) * (4 / 15) : ℝ) = 2 ∧ ((2 + 2) / 4 : ℝ) = 1 ∧
    ∀ x y z : ℝ, To *ᵥ ![x, y, z] = ![2, 4, 10] ↔ x = 1 ∧ y = 2 ∧ z = 3 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, fun x y z => ?_⟩
  unfold To; rw [mv3, v3]
  constructor
  · rintro ⟨h1, h2, h3⟩; refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨rfl, rfl, rfl⟩; norm_num

/-- pomozno -/
theorem tg1 : gs To ![2, 4, 10] 0 = ![0.5, 1.125, 2.78125] := gs3 _ _ _ (by norm_num [To]) (by norm_num [To]) (by norm_num [To])

/-- pomozno -/
theorem tg2 : gs To ![2, 4, 10] ![0.5, 1.125, 2.78125] = ![0.78125, 1.890625, 11.890625 / 4] := gs3 _ _ _ (by norm_num [To]) (by norm_num [To]) (by norm_num [To])

/-- Naloga 1 b, prvi Gauss-Seidlov korak.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#naloga1-gs-prvi
besedilo: »$x_1 = \frac{2}{4} = 0{,}5$, $x_2 = \frac{4 + 0{,}5 + 0}{4} = 1{,}125$, $x_3 = \frac{10 + 1{,}125}{4} = 2{,}78125$.« -/
theorem naloga1_gs_prvi : gs To ![2, 4, 10] 0 = ![2 / 4, (4 + 0.5 + 0) / 4, (10 + 1.125) / 4] ∧ gs To ![2, 4, 10] 0 = ![0.5, 1.125, 2.78125] := by
  refine ⟨?_, tg1⟩; rw [tg1, v3]; norm_num

/-- Naloga 1 b, drugi Gauss-Seidlov korak in napaka 0,21875 ≈ 0,22.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#naloga1-gs-drugi
besedilo: »torej $x_2 = 1{,}890625$, $x_3 = \frac{10 + 1{,}890625}{4} \approx 2{,}9727$.« -/
theorem naloga1_gs_drugi : (gs To ![2, 4, 10])^[2] 0 = ![(2 + 1.125) / 4, (4 + 0.78125 + 2.78125) / 4, (10 + 1.890625) / 4] ∧ ((2 + 1.125) / 4 : ℝ) = 0.78125 ∧
    ((4 + 0.78125 + 2.78125) / 4 : ℝ) = 1.890625 ∧ |((10 + 1.890625) / 4 : ℝ) - 2.9727| < 0.00005 ∧
    ‖(gs To ![2, 4, 10])^[2] 0 - ![1, 2, 3]‖ = 0.21875 ∧ |(0.21875 : ℝ) - 0.22| < 0.005 := by
  simp only [Function.iterate_succ_apply, Function.iterate_zero, id, tg1, tg2, v3]
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num [abs_lt], ?_, by norm_num [abs_lt]⟩
  refine le_antisymm ((pi_norm_le_iff_of_nonneg (by norm_num)).mpr fun i => ?_) ?_
  · fin_cases i <;> norm_num [abs_le]
  · refine le_trans ?_ (norm_le_pi_norm (![0.78125, 1.890625, 11.890625 / 4] - ![1, 2, 3] : Fin 3 → ℝ) 0)
    norm_num [abs_of_pos]

/-- pomozno -/
theorem sddT : SDD To := by
  intro i; unfold To
  fin_cases i
  · rw [show univ.erase (⟨0, by norm_num⟩ : Fin 3) = {1, 2} by decide, Finset.sum_pair (by decide)]; norm_num
  · rw [show univ.erase (⟨1, by norm_num⟩ : Fin 3) = {0, 2} by decide, Finset.sum_pair (by decide)]; norm_num
  · rw [show univ.erase (⟨2, by norm_num⟩ : Fin 3) = {0, 1} by decide, Finset.sum_pair (by decide)]; norm_num

/-- pomozno -/
theorem qTo : qD To = 1 / 2 := by
  refine qmax3 (r := ![1 / 4, 1 / 2, 1 / 4]) (fun i => ?_) (fun i => ?_) 1 (by norm_num)
  · unfold To
    fin_cases i
    · rw [show univ.erase (⟨0, by norm_num⟩ : Fin 3) = {1, 2} by decide, Finset.sum_pair (by decide)]; norm_num
    · rw [show univ.erase (⟨1, by norm_num⟩ : Fin 3) = {0, 2} by decide, Finset.sum_pair (by decide)]; norm_num
    · rw [show univ.erase (⟨2, by norm_num⟩ : Fin 3) = {0, 1} by decide, Finset.sum_pair (by decide)]; norm_num
  · fin_cases i <;> norm_num

/-- Naloga 1 c: matrika je strogo diagonalno dominantna in q = 2/4 = 0,5.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#naloga1-dominantnost
besedilo: »Ker je $4 > 1$, $4 > 2$ in $4 > 1$, je matrika strogo diagonalno dominantna in metoda konvergira; $q = \frac{2}{4} = 0{,}5$.« -/
theorem naloga1_dominantnost : SDD To ∧ qD To = 2 / 4 ∧ (2 / 4 : ℝ) = 0.5 := ⟨sddT, by rw [qTo]; norm_num, by norm_num⟩

/-- Naloga 1 c: prvi Jacobijev približek (0,5; 1; 2,5) ima normo 2,5; ocena 5·0,5ᵏ je pod 10⁻³ natanko za k ≥ 13 in takrat je napaka res pod 10⁻³.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#naloga1-koraki
besedilo: »Zahtevamo $5 \cdot 0{,}5^k < 10^{-3}$, torej $2^k > 5000$. Ker je $2^{12} = 4096$ in $2^{13} = 8192$, zadošča $k = 13$.« -/
theorem naloga1_koraki : jac To ![2, 4, 10] 0 = ![0.5, 1, 2.5] ∧ ‖jac To ![2, 4, 10] 0 - 0‖ = 2.5 ∧ (2 : ℕ) ^ 12 = 4096 ∧ (2 : ℕ) ^ 13 = 8192 ∧
    (∀ k : ℕ, (5 * 0.5 ^ k < (10 : ℝ) ^ (-3 : ℤ) ↔ (2 : ℝ) ^ k > 5000) ∧ (5 * 0.5 ^ k < (10 : ℝ) ^ (-3 : ℤ) ↔ 13 ≤ k)) ∧
    ∀ k ≥ 13, ‖(jac To ![2, 4, 10])^[k] 0 - ![1, 2, 3]‖ < (10 : ℝ) ^ (-3 : ℤ) := by
  have h1 : jac To ![2, 4, 10] 0 = ![0.5, 1, 2.5] := by rw [jac3, v3]; norm_num [To]
  have h2 : ‖jac To ![2, 4, 10] 0 - 0‖ = 2.5 := by
    rw [h1, sub_zero]
    refine le_antisymm ((pi_norm_le_iff_of_nonneg (by norm_num)).mpr fun i => ?_) (le_trans ?_ (norm_le_pi_norm _ 2))
    · fin_cases i <;> norm_num [abs_le]
    · norm_num [abs_of_pos]
  have h3 : ∀ k : ℕ, 5 * 0.5 ^ k < (10 : ℝ) ^ (-3 : ℤ) ↔ (2 : ℝ) ^ k > 5000 := by
    intro k
    have hp : (0 : ℝ) < 2 ^ k := by positivity
    rw [show (0.5 : ℝ) ^ k = 1 / 2 ^ k by rw [show (0.5 : ℝ) = 1 / 2 by norm_num, div_pow, one_pow], show (10 : ℝ) ^ (-3 : ℤ) = 1 / 1000 by norm_num, mul_one_div,
      div_lt_div_iff₀ hp (by norm_num)]
    constructor <;> intro h <;> linarith
  have h4 : ∀ k : ℕ, 5 * 0.5 ^ k < (10 : ℝ) ^ (-3 : ℤ) ↔ 13 ≤ k := by
    intro k
    rw [h3]
    constructor
    · intro h
      by_contra hk
      have : (2 : ℝ) ^ k ≤ 2 ^ 12 := pow_le_pow_right₀ (by norm_num) (by omega)
      norm_num at this; linarith
    · intro h
      have : (2 : ℝ) ^ 13 ≤ 2 ^ k := pow_le_pow_right₀ (by norm_num) h
      norm_num at this; linarith
  refine ⟨h1, h2, by norm_num, by norm_num, fun k => ⟨h3 k, h4 k⟩, fun k hk => ?_⟩
  have h5 := (naloga1_izpeljava sddT (naloga1_odmiki.2.2.2.2.2 1 2 3 |>.mpr ⟨rfl, rfl, rfl⟩) 0 k).2
  rw [h2, qTo] at h5
  refine (h5.trans (le_of_eq ?_)).trans_lt ((h4 k).mpr hk)
  rw [show (0.5 : ℝ) = 1 / 2 by norm_num]; ring

example := naloga1_koraki.2.2.2.2.2 13 le_rfl

/-! ## Na sliki in bolj natančno -/

/-- Na sliki: če iz položne premice −T₁ + 4T₂ = 100 računaš T₁, iz strme 4T₁ − T₂ = 200 pa T₂ (zamenjani vrstici), se odmik T₂ od 40 vsak korak pomnoži s 16 in približki pobegnejo.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#slika-obratni-vrstni-red
besedilo: »Če iz položne premice računaš $T_1$, iz strme pa $T_2$, gredo stopnice navzven in približki pobegnejo.« -/
theorem slika_obratni_vrstni_red (x0 : Fin 2 → ℝ) (h : x0 1 ≠ 40) :
    (∀ k, (gs !![-1, 4; 4, -1] ![100, 200])^[k] x0 1 - 40 = 16 ^ k * (x0 1 - 40)) ∧
    Tendsto (fun k => |(gs !![-1, 4; 4, -1] ![100, 200])^[k] x0 1 - 40|) atTop atTop := by
  have h1 : ∀ k, (gs !![-1, 4; 4, -1] ![100, 200])^[k] x0 1 - 40 = 16 ^ k * (x0 1 - 40) := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      rw [Function.iterate_succ_apply', gs2 _ _ _ rfl rfl, pow_succ, mul_assoc, mul_left_comm, ← ih]
      norm_num; ring
  refine ⟨h1, ?_⟩
  simp only [h1, abs_mul, abs_pow]
  exact (tendsto_pow_atTop_atTop_of_one_lt (by norm_num)).atTop_mul_const (abs_pos.mpr (sub_ne_zero.mpr h))

example := slika_obratni_vrstni_red 0 (by norm_num)

/-- Na sliki: stopnice iz (0; 0) gredo v (50; 0), (50; 37,5), (59,375; 37,5) in (59,375; 39,84); odmik T₂ od 40 se vsak korak zmanjša na šestnajstino.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#slika-stopnice
besedilo: »Stopnice so vse krajše, ker je prva premica strma, druga pa položna: to je diagonalna dominantnost na sliki.« -/
theorem slika_stopnice (x0 : Fin 2 → ℝ) : gs Pl ![200, 100] 0 = ![50, 37.5] ∧ gs Pl ![200, 100] ![50, 37.5] = ![59.375, 39.84375] ∧
    ∀ k, (gs Pl ![200, 100])^[k + 1] x0 1 - 40 = 1 / 16 * ((gs Pl ![200, 100])^[k] x0 1 - 40) := by
  refine ⟨pg1, pg2, fun k => ?_⟩
  rw [Function.iterate_succ_apply', gs2 _ _ _ rfl rfl]; norm_num [Pl]; ring

/-- pomozno -/
theorem rJa : rho ((Matrix.diagonal Ha.diag)⁻¹ * (Matrix.diagonal Ha.diag - Ha)) = ENNReal.ofReal (√17 / 9) := by
  have hd : (Matrix.diagonal Ha.diag).det ≠ 0 := by rw [Matrix.det_diagonal]; exact Finset.prod_ne_zero_iff.mpr fun i _ => dnz sddH i
  have hs : ∀ μ : ℂ, μ ∈ spectrum ℂ (((Matrix.diagonal Ha.diag)⁻¹ * (Matrix.diagonal Ha.diag - Ha)).map ((↑) : ℝ → ℂ)) ↔ μ * (μ ^ 2 - 17 / 81) = 0 := by
    intro μ
    rw [lvC hd, Matrix.det_fin_three]
    simp only [Ha, Matrix.sub_apply, Matrix.smul_apply, Matrix.map_apply, Matrix.diagonal_apply, Matrix.diag_apply]
    norm_num [Matrix.cons_val_two, -mul_eq_zero]
    constructor <;> intro h
    · linear_combination h / 81
    · linear_combination 81 * h
  have h17 : (0 : ℝ) ≤ √17 / 9 := by positivity
  have hq : (√17 / 9) ^ 2 = 17 / 81 := by rw [div_pow, Real.sq_sqrt (by norm_num)]; norm_num
  rw [rhoE]
  refine le_antisymm (iSup₂_le fun μ hμ => ?_) ?_
  · have h1 : ‖μ‖ ≤ √17 / 9 := by
      rcases mul_eq_zero.mp ((hs μ).mp hμ) with h | h
      · rw [h, norm_zero]; exact h17
      · refine le_of_sq_le_sq ?_ h17
        rw [hq, ← norm_pow, sub_eq_zero.mp h]; norm_num
    rw [show (‖μ‖₊ : ENNReal) = ENNReal.ofReal ‖μ‖ from (ofReal_norm μ).symm]; exact ENNReal.ofReal_le_ofReal h1
  · have h1 : ((√17 / 9 : ℝ) : ℂ) ∈ spectrum ℂ (((Matrix.diagonal Ha.diag)⁻¹ * (Matrix.diagonal Ha.diag - Ha)).map ((↑) : ℝ → ℂ)) := by
      rw [hs, ← Complex.ofReal_pow, hq]; push_cast; ring
    refine le_trans (le_of_eq ?_) (le_iSup₂ (f := fun k (_ : k ∈ _) => (‖k‖₊ : ENNReal)) _ h1)
    exact (show ENNReal.ofReal (√17 / 9) = ENNReal.ofReal ‖((√17 / 9 : ℝ) : ℂ)‖ by rw [Complex.norm_real, Real.norm_of_nonneg h17]).trans (ofReal_norm _)

/-- Bolj natančno: za hale je Jacobijev ρ = √17/9 ≈ 0,458 < 2/3, Gauss-Seidlov pa njegov kvadrat 17/81 ≈ 0,21.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#hale-ro
besedilo: »Za hale je Jacobijev $\rho \approx 0{,}458$, precej manj od $q = \frac{2}{3}$.« -/
theorem hale_ro : rho ((Matrix.diagonal Ha.diag)⁻¹ * (Matrix.diagonal Ha.diag - Ha)) = ENNReal.ofReal (√17 / 9) ∧ |√17 / 9 - 0.458| < 0.0005 ∧ √17 / 9 < 2 / 3 ∧
    rho ((spod Ha)⁻¹ * (spod Ha - Ha)) = ENNReal.ofReal (17 / 81) ∧ |(17 / 81 : ℝ) - 0.21| < 0.005 ∧ |(0.458 ^ 2 : ℝ) - 0.21| < 0.005 := by
  have h1 : 4.123 < √17 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √17 < 4.124 := (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
  refine ⟨rJa, by rw [abs_lt]; constructor <;> linarith, by linarith, ?_, by norm_num [abs_lt], by norm_num [abs_lt]⟩
  rw [tridiagonalne (dnz sddH) (fun i j h => by fin_cases i <;> fin_cases j <;> first | (exfalso; revert h; decide) | (simp [Ha])), rJa, ← ENNReal.ofReal_pow (by positivity),
    div_pow, Real.sq_sqrt (by norm_num)]
  norm_num

/-! ## Preveri se -/

/-- Preveri se, 1. vprašanje: premica skozi (0; 0) in (4; −1) doseže −6 natanko pri 24 korakih.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#kviz-koraki
besedilo: »Za šest takih zmanjšanj potrebuje $6 \cdot 4 = 24$ korakov.« -/
theorem kviz_koraki (k : ℝ) : (-1 / 4 * k = -6 ↔ k = 24) ∧ (6 * 4 : ℕ) = 24 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Preveri se, 2. vprašanje: 250 · 0,002 = 0,5, torej 50 %.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#kviz-geodet
besedilo: »250 \cdot 0{,}002 = 0{,}5$, torej do $50\,\%$.« -/
theorem kviz_geodet : (250 * 0.002 : ℝ) = 0.5 ∧ (0.5 * 100 : ℝ) = 50 := by norm_num

/-- Preveri se, 4. vprašanje: Ux = (4; 8), b = L(Ux) = (4; 20), kar je tudi (LU)x.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#kviz-desna-stran
besedilo: »$Ux = (2 + 2;\ 8) = (4;\ 8)$, nato $b = L(Ux) = (4;\ 3 \cdot 4 + 8) = (4;\ 20)$.« -/
theorem kviz_desna_stran : !![2, 1; 0, 4] *ᵥ ![1, 2] = (![4, 8] : Fin 2 → ℝ) ∧ !![1, 0; 3, 1] *ᵥ ![4, 8] = (![4, 20] : Fin 2 → ℝ) ∧
    (!![1, 0; 3, 1] * !![2, 1; 0, 4]) *ᵥ ![1, 2] = (![4, 20] : Fin 2 → ℝ) := by
  have h1 : !![2, 1; 0, 4] *ᵥ ![1, 2] = (![4, 8] : Fin 2 → ℝ) := by rw [mv2, v2]; norm_num
  have h2 : !![1, 0; 3, 1] *ᵥ ![4, 8] = (![4, 20] : Fin 2 → ℝ) := by rw [mv2, v2]; norm_num
  exact ⟨h1, h2, by rw [← Matrix.mulVec_mulVec, h1, h2]⟩

/-- Preveri se, 5. vprašanje: inverz milijon × milijon ima bilijon elementov (8 terabajtov), poln razcep pa okoli 7 · 10¹⁷ operacij.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#kviz-velikost
besedilo: »imel bi bilijon elementov, kar je pri 8 bajtih na število 8 terabajtov.« -/
theorem kviz_velikost : ((10 ^ 6) ^ 2 : ℕ) = 10 ^ 12 ∧ (8 * (10 ^ 6) ^ 2 : ℕ) = 8 * 10 ^ 12 ∧ |(2 / 3 * (10 ^ 6) ^ 3 : ℝ) - 7 * 10 ^ 17| < 0.5 * 10 ^ 17 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  rw [abs_lt]; constructor <;> norm_num

/-- Preveri se, 5. vprašanje: pri sedmih neničelnih koeficientih je v vrstici 6 množenj, 6 odštevanj in 1 deljenje, za milijon vrstic 13 milijonov operacij.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-sistemov#kviz-korak-stane
besedilo: »En korak stane le okoli $13$ milijonov operacij, konvergenca pa je zagotovljena.« -/
theorem kviz_korak_stane : (10 ^ 6 * (6 + 6 + 1) : ℕ) = 13 * 10 ^ 6 := by norm_num

end Evklid.Lekcije.UNI_ULFKKT_NUMVAR.NumericnoResevanjeSistemov
