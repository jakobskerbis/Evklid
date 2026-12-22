/-
vir: content/lessons/MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem.md
sha256: 746e2b3bc1aa3c4e45c8b502de91f47294f714811d95fa05ef004127cb03b74a
Model: mreža je ℝ × ℝ (kvadratek je 1 × 1), lik je `lik` = konveksna ogrinjača svojih oglišč, ploščina `pl` je Lebesgueova
mera. Ploščina trikotnika (`pl_trik`) in paralelograma (`pl_par`) z danimi oglišči je dokazana iz mere, ne definirana.
Trapez z osnovnicama a in c, višino v in zamikom s je množica `trapez a c v s` (pri c = a paralelogram, pri c = 0
trikotnik). »Se ne prekrivata« pomeni, da ima presek ploščino 0 (skupni rob ne moti). Kvadratna gaza je [0, 10] × [0, 10],
višini sta razdalji točke P = (x, y) do premic y = 0 in y = 10. Mrežne točke trikotnika v Primeru 2 so prešteta cela
števila; notranjost je strogo levo od vseh treh usmerjenih stranic, rob pa preostanek trikotnika. Enote so izpuščene,
decimalna števila so točna.
Razrez in premik: končno mnogo delov, vsak se premakne za svoj vektor (zasuk dela ni zajet). Pri rani B in odrgnini je dokazano, da
dela pred premikom in po njem natanko zapolnita lika (`razrez_paralelograma`).
Ni v Leanu: splošna Pickova formula (tudi v Povzetku; v Mathlibu je ni, dokazana je le na trikotniku iz Primera 2);
štetje 22 dotaknjenih kvadratkov; skladnost trikotnikov ob diagonali (dokazani sta enaki ploščini); zgodbe, risbe in
simulacija; nasveti; da v Primerih 2 in 4 kotni trikotniki z likom pokrijejo okvir (dokazano je splošno pravilo
`dopolnjevanje`, v primerih pa ploščine vseh delov in ujemanje vsote); vprašanja in ponujeni odgovori kviza.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_OS.PloscineZRazrezomInDopolnjevanjem

open MeasureTheory Set
open scoped Pointwise

/-! ## Ploščina večkotnikov -/

/-- Ploščina lika v ravnini ℝ × ℝ (Lebesgueova mera). -/
noncomputable def pl (S : Set (ℝ × ℝ)) : ℝ := (volume S).toReal

/-- Večkotnik z danimi oglišči in notranjostjo (konveksna ogrinjača). -/
def lik (O : Set (ℝ × ℝ)) : Set (ℝ × ℝ) := convexHull ℝ O

/-- Ploščina slike lika pri preslikavi (s, t) ↦ A + s·u + t·v: množi se z |det(u, v)|.
pomozno -/
theorem pl_slika (S : Set (ℝ × ℝ)) (A u v : ℝ × ℝ) :
    pl (lik ((fun p : ℝ × ℝ => A + (p.1 • u + p.2 • v)) '' S)) = |u.1 * v.2 - v.1 * u.2| * pl (lik S) := by
  let L : ℝ × ℝ →ₗ[ℝ] ℝ × ℝ := Matrix.toLin (Module.Basis.finTwoProd ℝ) (Module.Basis.finTwoProd ℝ) !![u.1, v.1; u.2, v.2]
  have hL : ∀ p, L p = p.1 • u + p.2 • v := by
    intro p
    simp only [L, Matrix.toLin_finTwoProd_apply]
    ext <;> simp <;> ring
  have hd : LinearMap.det L = u.1 * v.2 - v.1 * u.2 := by
    simp only [L, LinearMap.det_toLin, Matrix.det_fin_two_of]
  have h1 : (fun p : ℝ × ℝ => A + (p.1 • u + p.2 • v)) '' S = A +ᵥ (L '' S) := by
    rw [show A +ᵥ (L '' S) = (fun x => A + x) '' (L '' S) from rfl, image_image]
    simp only [hL]
  rw [pl, pl, lik, lik, h1, convexHull_vadd, ← LinearMap.image_convexHull, measure_vadd,
    Measure.addHaar_image_linearMap, ENNReal.toReal_mul, hd, ENNReal.toReal_ofReal (abs_nonneg _)]

/-- Trikotnik (0, 0), (1, 0), (0, 1) je množica x ≥ 0, y ≥ 0, x + y ≤ 1.
pomozno -/
theorem lik_T0 : lik {((0 : ℝ), (0 : ℝ)), (1, 0), (0, 1)} = {p | 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.1 + p.2 ≤ 1} := by
  apply Subset.antisymm
  · refine convexHull_min ?_ ?_
    · rintro p (rfl | rfl | rfl) <;> norm_num
    · rintro p ⟨h1, h2, h3⟩ q ⟨h4, h5, h6⟩ a b ha hb hab
      simp only [mem_ofPred_eq, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
      refine ⟨by positivity, by positivity, by nlinarith⟩
  · rintro ⟨x, y⟩ ⟨h1, h2, h3⟩
    simp only at h1 h2 h3
    have h := (convex_convexHull ℝ {((0 : ℝ), (0 : ℝ)), (1, 0), (0, 1)}).sum_mem
      (t := (Finset.univ : Finset (Fin 3))) (w := ![1 - x - y, x, y]) (z := ![(0, 0), (1, 0), (0, 1)])
      (by intro i _; fin_cases i <;> simp <;> linarith)
      (by simp [Fin.sum_univ_three]; ring)
      (by intro i _; apply subset_convexHull; fin_cases i <;> simp)
    simpa [Fin.sum_univ_three, lik] using h

/-- Ploščina trikotnika (0, 0), (1, 0), (0, 1) je 1/2.
pomozno -/
theorem pl_T0 : pl (lik {((0 : ℝ), (0 : ℝ)), (1, 0), (0, 1)}) = 1 / 2 := by
  have h : volume {p : ℝ × ℝ | 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.1 + p.2 ≤ 1} = ENNReal.ofReal (1 / 2) := by
    have hm : MeasurableSet {p : ℝ × ℝ | 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.1 + p.2 ≤ 1} := by
      apply IsClosed.measurableSet
      exact (isClosed_le continuous_const continuous_fst).inter
        ((isClosed_le continuous_const continuous_snd).inter
          (isClosed_le (continuous_fst.add continuous_snd) continuous_const))
    rw [Measure.volume_eq_prod, Measure.prod_apply hm]
    have e : ∀ x : ℝ, volume (Prod.mk x ⁻¹' {p : ℝ × ℝ | 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.1 + p.2 ≤ 1}) =
        (Icc (0 : ℝ) 1).indicator (fun x => ENNReal.ofReal (1 - x)) x := by
      intro x
      by_cases hx : x ∈ Icc (0 : ℝ) 1
      · rw [indicator_of_mem hx]
        have : Prod.mk x ⁻¹' {p : ℝ × ℝ | 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.1 + p.2 ≤ 1} = Icc 0 (1 - x) := by
          ext y
          simp only [mem_preimage, mem_ofPred_eq, mem_Icc]
          constructor
          · rintro ⟨-, h2, h3⟩; exact ⟨h2, by linarith⟩
          · rintro ⟨h2, h3⟩; exact ⟨hx.1, h2, by linarith⟩
        rw [this, Real.volume_Icc, sub_zero]
      · rw [indicator_of_notMem hx]
        have : Prod.mk x ⁻¹' {p : ℝ × ℝ | 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.1 + p.2 ≤ 1} = ∅ := by
          ext y
          simp only [mem_preimage, mem_ofPred_eq, mem_empty_iff_false, iff_false]
          rintro ⟨h1, h2, h3⟩; exact hx ⟨h1, by linarith⟩
        rw [this, measure_empty]
    simp_rw [e]
    rw [lintegral_indicator measurableSet_Icc, ← ofReal_integral_eq_lintegral_ofReal]
    · congr 1
      rw [integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le zero_le_one]
      rw [intervalIntegral.integral_sub (f := fun _ : ℝ => (1 : ℝ)) (g := fun x : ℝ => x) intervalIntegrable_const
        (continuous_id.intervalIntegrable 0 1)]
      norm_num
    · exact (by fun_prop : Continuous fun x : ℝ => 1 - x).integrableOn_Icc
    · filter_upwards [ae_restrict_mem measurableSet_Icc] with x hx
      simp only [Pi.zero_apply]; linarith [hx.2]
  rw [pl, lik_T0, h, ENNReal.toReal_ofReal (by norm_num)]

/-- Ploščina trikotnika z danimi oglišči.
pomozno -/
theorem pl_trik (A B C : ℝ × ℝ) :
    pl (lik {A, B, C}) = |(B.1 - A.1) * (C.2 - A.2) - (C.1 - A.1) * (B.2 - A.2)| / 2 := by
  have h : ({A, B, C} : Set (ℝ × ℝ)) =
      (fun p : ℝ × ℝ => A + (p.1 • (B - A) + p.2 • (C - A))) '' {((0 : ℝ), (0 : ℝ)), (1, 0), (0, 1)} := by
    simp [image_insert_eq]
  rw [h, pl_slika, pl_T0]
  simp only [Prod.fst_sub, Prod.snd_sub]
  ring

/-- Ploščina paralelograma ABCD (A + C = B + D) z danimi oglišči.
pomozno -/
theorem pl_par (A B C D : ℝ × ℝ) (h : A + C = B + D) :
    pl (lik {A, B, C, D}) = |(B.1 - A.1) * (D.2 - A.2) - (D.1 - A.1) * (B.2 - A.2)| := by
  have hC : C = B + D - A := by rw [← h]; abel
  have h1 : ({A, B, C, D} : Set (ℝ × ℝ)) =
      (fun p : ℝ × ℝ => A + (p.1 • (B - A) + p.2 • (D - A))) '' ({(0 : ℝ), 1} ×ˢ {(0 : ℝ), 1}) := by
    rw [hC]
    ext q
    simp only [insert_prod, singleton_prod, image_union, image_insert_eq, image_singleton, mem_union, mem_insert_iff,
      mem_singleton_iff, zero_smul, one_smul, zero_add, add_zero]
    have e1 : A + (B - A) = B := by abel
    have e2 : A + (D - A) = D := by abel
    have e3 : A + (B - A + (D - A)) = B + D - A := by abel
    rw [e1, e2, e3]
    tauto
  have h2 : pl (lik ({(0 : ℝ), 1} ×ˢ {(0 : ℝ), 1})) = 1 := by
    rw [pl, lik, convexHull_prod, convexHull_pair, segment_eq_Icc zero_le_one, Measure.volume_eq_prod,
      Measure.prod_prod, Real.volume_Icc]
    norm_num
  rw [h1, pl_slika, h2]
  simp only [Prod.fst_sub, Prod.snd_sub, mul_one]

/-- Pravokotnik [0, a] × [0, b] z oglišči (0, 0), (a, 0), (a, b), (0, b). -/
def okvir (a b : ℝ) : Set (ℝ × ℝ) := lik {(0, 0), (a, 0), (a, b), (0, b)}

/-- Trapez z osnovnicama a (na višini 0, od x = 0) in c (na višini v, od x = s): točke med levo stranico x = s·y/v in
desno stranico x = a + (s + c − a)·y/v. Pri c = a je paralelogram, pri c = 0 trikotnik. -/
def trapez (a c v s : ℝ) : Set (ℝ × ℝ) :=
  {p | 0 ≤ p.2 ∧ p.2 ≤ v ∧ s * (p.2 / v) ≤ p.1 ∧ p.1 ≤ a + (s + c - a) * (p.2 / v)}

/-! ## Orodja -/

/-- Ploščina pravokotnika a × b.
pomozno -/
theorem pl_okvir (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) : pl (okvir a b) = a * b := by
  rw [okvir, pl_par _ _ _ _ (by ext <;> simp), ← abs_of_nonneg (mul_nonneg ha hb)]
  congr 1; ring

/-- Ploščina trapeza je (a + c)·v/2.
pomozno -/
theorem pl_trapez (a c v s : ℝ) (ha : 0 ≤ a) (hc : 0 ≤ c) (hv : 0 < v) :
    pl (trapez a c v s) = (a + c) * v / 2 := by
  have hm : MeasurableSet (trapez a c v s) := by
    apply IsClosed.measurableSet
    exact (isClosed_le continuous_const continuous_snd).inter ((isClosed_le continuous_snd continuous_const).inter
      ((isClosed_le (by fun_prop) continuous_fst).inter (isClosed_le continuous_fst (by fun_prop))))
  have h : volume (trapez a c v s) = ENNReal.ofReal ((a + c) * v / 2) := by
    rw [Measure.volume_eq_prod, Measure.prod_apply_symm hm]
    have e : ∀ y : ℝ, volume ((fun x => (x, y)) ⁻¹' trapez a c v s) =
        (Icc (0 : ℝ) v).indicator (fun y => ENNReal.ofReal (a + (c - a) / v * y)) y := by
      intro y
      by_cases hy : y ∈ Icc (0 : ℝ) v
      · rw [indicator_of_mem hy]
        have : (fun x => (x, y)) ⁻¹' trapez a c v s = Icc (s * (y / v)) (a + (s + c - a) * (y / v)) := by
          ext x
          simp only [trapez, mem_preimage, mem_ofPred_eq, mem_Icc]
          exact ⟨fun h => h.2.2, fun h => ⟨hy.1, hy.2, h⟩⟩
        rw [this, Real.volume_Icc]
        congr 1; ring
      · rw [indicator_of_notMem hy]
        have : (fun x => (x, y)) ⁻¹' trapez a c v s = ∅ := by
          ext x
          simp only [trapez, mem_preimage, mem_ofPred_eq, mem_empty_iff_false, iff_false]
          exact fun h => hy ⟨h.1, h.2.1⟩
        rw [this, measure_empty]
    simp_rw [e]
    rw [lintegral_indicator measurableSet_Icc, ← ofReal_integral_eq_lintegral_ofReal]
    · congr 1
      rw [integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le hv.le,
        intervalIntegral.integral_add (f := fun _ : ℝ => a) (g := fun x : ℝ => (c - a) / v * x)
          intervalIntegrable_const ((continuous_const.mul continuous_id).intervalIntegrable 0 v),
        intervalIntegral.integral_const, intervalIntegral.integral_const_mul, integral_id, smul_eq_mul]
      field_simp
      ring
    · exact (by fun_prop : Continuous fun y : ℝ => a + (c - a) / v * y).integrableOn_Icc
    · filter_upwards [ae_restrict_mem measurableSet_Icc] with y hy
      have h1 : y / v ≤ 1 := (div_le_one hv).mpr hy.2
      have h0 : 0 ≤ y / v := div_nonneg hy.1 hv.le
      have e2 : a + (c - a) / v * y = a * (1 - y / v) + c * (y / v) := by ring
      simp only [Pi.zero_apply]
      rw [e2]
      have := mul_nonneg ha (sub_nonneg.mpr h1)
      have := mul_nonneg hc h0
      linarith
  rw [pl, h, ENNReal.toReal_ofReal (by positivity)]

/-- Vsota ploščin dveh likov, ki se ne prekrivata (presek ima ploščino 0).
pomozno -/
theorem pl_unija (S T : Set (ℝ × ℝ)) (hT : MeasurableSet T) (hS : volume S ≠ ⊤) (hT' : volume T ≠ ⊤)
    (h : AEDisjoint volume S T) : pl (S ∪ T) = pl S + pl T := by
  rw [pl, pl, pl, measure_union₀ hT.nullMeasurableSet h, ENNReal.toReal_add hS hT']

/-! ## Razlaga: razrez in premik -/

/-- Pomožno: kvadratka [0, 1) × [0, 1) in [1, 2) × [0, 1) se ne prekrivata (zgled).
pomozno -/
theorem zgled_deli : Pairwise fun i j : Fin 2 => AEDisjoint (volume : Measure (ℝ × ℝ))
    (Ico (i : ℝ) (i + 1) ×ˢ Ico (0 : ℝ) 1) (Ico (j : ℝ) (j + 1) ×ˢ Ico (0 : ℝ) 1) := by
  intro i j hij
  refine Disjoint.aedisjoint (Set.disjoint_left.mpr ?_)
  rintro ⟨x, y⟩ ⟨h1, -⟩ ⟨h2, -⟩
  fin_cases i <;> fin_cases j <;> simp at hij h1 h2 <;> linarith [h1.1, h1.2, h2.1, h2.2]

/-- Razrez in premik: dela S in T se ne prekrivata; ko T premaknemo za v in se dela spet ne prekrivata, je ploščina
zloženega lika enaka ploščini prvotnega (in vsoti ploščin delov).
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#razrez-in-premik
besedilo: »Razrez in premik ohranita ploščino, če se deli ne prekrivajo in ni lukenj« -/
theorem razrez_in_premik (S T : Set (ℝ × ℝ)) (v : ℝ × ℝ) (hT : MeasurableSet T) (hS : volume S ≠ ⊤)
    (hT' : volume T ≠ ⊤) (h : AEDisjoint volume S T) (h' : AEDisjoint volume S (v +ᵥ T)) :
    pl (S ∪ (v +ᵥ T)) = pl (S ∪ T) ∧ pl (S ∪ T) = pl S + pl T := by
  have e : volume (v +ᵥ T) = volume T := measure_vadd _ _ _
  have e2 : pl (v +ᵥ T) = pl T := by rw [pl, e, pl]
  refine ⟨?_, pl_unija S T hT hS hT' h⟩
  rw [pl_unija S T hT hS hT' h, pl_unija S (v +ᵥ T) (hT.const_vadd v) hS (by rw [e]; exact hT') h', e2]

example := razrez_in_premik (Ico 0 1 ×ˢ Ico 0 1) (Ico 1 2 ×ˢ Ico 0 1) (-2, 0) (measurableSet_Ico.prod measurableSet_Ico)
  (by rw [Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Ico]; finiteness)
  (by rw [Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Ico, Real.volume_Ico]; finiteness)
  (Disjoint.aedisjoint (Set.disjoint_left.mpr (by rintro ⟨x, y⟩ ⟨h1, -⟩ ⟨h2, -⟩; linarith [h1.2, h2.1])))
  (Disjoint.aedisjoint (Set.disjoint_left.mpr (by
    rintro _ ⟨h1, -⟩ ⟨⟨x, y⟩, ⟨h2, -⟩, rfl⟩
    have h3 : (0 : ℝ) ≤ -2 + x := h1.1
    linarith [h2.2])))

/-- Razrez in premik za poljubno končno mnogo delov: če se deli pred premikom in po njem ne prekrivajo, je ploščina sestavljenega
lika (unije premaknjenih delov, torej brez lukenj) enaka ploščini prvotnega.
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#razrez-vec-delov
besedilo: »Veljata le dva pogoja: deli se **ne prekrivajo** in med njimi **ni lukenj**.« -/
theorem razrez_vec {ι : Type} [Finite ι] (T : ι → Set (ℝ × ℝ)) (v : ι → ℝ × ℝ) (hT : ∀ i, MeasurableSet (T i))
    (h : Pairwise fun i j => AEDisjoint volume (T i) (T j))
    (h' : Pairwise fun i j => AEDisjoint volume (v i +ᵥ T i) (v j +ᵥ T j)) :
    pl (⋃ i, v i +ᵥ T i) = pl (⋃ i, T i) := by
  rw [pl, pl, measure_iUnion₀ h' fun i => ((hT i).const_vadd (v i)).nullMeasurableSet,
    measure_iUnion₀ h fun i => (hT i).nullMeasurableSet]
  simp only [measure_vadd]

example := razrez_vec (fun i : Fin 2 => Ico (i : ℝ) (i + 1) ×ˢ Ico (0 : ℝ) 1) 0
  (fun _ => measurableSet_Ico.prod measurableSet_Ico) zgled_deli (by simpa only [Pi.zero_apply, zero_vadd] using zgled_deli)

/-- Pomožno: paralelogram z oglišči (0, 0), (a, 0), (a + s, v), (s, v) je množica točk med poševnima stranicama.
pomozno -/
theorem lik_stirje (a v s : ℝ) (ha : 0 < a) (hv : 0 < v) : lik {(0, 0), (a, 0), (a + s, v), (s, v)} =
    {p | 0 ≤ p.2 ∧ p.2 ≤ v ∧ s * (p.2 / v) ≤ p.1 ∧ p.1 ≤ a + s * (p.2 / v)} := by
  have hv' := hv.ne'
  apply Subset.antisymm
  · refine convexHull_min ?_ ?_
    · rintro p (rfl | rfl | rfl | rfl) <;> simp [hv', hv.le, ha.le]
    · rintro p ⟨h1, h2, h3, h4⟩ q ⟨h5, h6, h7, h8⟩ x y hx hy hxy
      simp only [mem_ofPred_eq, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
      have e : s * ((x * p.2 + y * q.2) / v) = x * (s * (p.2 / v)) + y * (s * (q.2 / v)) := by ring
      rw [e]
      have a1 := mul_le_mul_of_nonneg_left h2 hx
      have a2 := mul_le_mul_of_nonneg_left h6 hy
      have a3 := mul_le_mul_of_nonneg_left h3 hx
      have a4 := mul_le_mul_of_nonneg_left h7 hy
      have a5 := mul_le_mul_of_nonneg_left h4 hx
      have a6 := mul_le_mul_of_nonneg_left h8 hy
      have e1 : x * v + y * v = v := by rw [← add_mul, hxy, one_mul]
      have e2 : x * a + y * a = a := by rw [← add_mul, hxy, one_mul]
      exact ⟨by positivity, by linarith, by linarith, by linarith⟩
  · rintro ⟨x, y⟩ ⟨h1, h2, h3, h4⟩
    simp only at h1 h2 h3 h4
    obtain ⟨t, rfl⟩ : ∃ t, y = t * v := ⟨y / v, by field_simp⟩
    rw [mul_div_cancel_right₀ _ hv'] at h3 h4
    obtain ⟨u, rfl⟩ : ∃ u, x = u * a + s * t := ⟨(x - s * t) / a, by field_simp; ring⟩
    have t0 : 0 ≤ t := nonneg_of_mul_nonneg_left h1 hv
    have t1 : 0 ≤ 1 - t := by nlinarith
    have u0 : 0 ≤ u := by
      have : 0 ≤ u * a := by linarith
      exact nonneg_of_mul_nonneg_left this ha
    have u1 : 0 ≤ 1 - u := by nlinarith
    have h := (convex_convexHull ℝ {((0 : ℝ), (0 : ℝ)), (a, 0), (a + s, v), (s, v)}).sum_mem
      (t := (Finset.univ : Finset (Fin 4))) (w := ![(1 - u) * (1 - t), u * (1 - t), u * t, (1 - u) * t])
      (z := ![(0, 0), (a, 0), (a + s, v), (s, v)])
      (by intro i _; fin_cases i <;> simp <;> positivity)
      (by simp [Fin.sum_univ_four]; ring)
      (by intro i _; apply subset_convexHull; fin_cases i <;> simp)
    rw [lik]
    convert h using 1
    ext <;> simp [Fin.sum_univ_four] <;> ring

/-- Pomožno: levi trikotnik (0, 0), (s, 0), (s, v) je množica točk med poševnico in navpičnico x = s.
pomozno -/
theorem lik_levi (v s : ℝ) (hs : 0 < s) (hv : 0 < v) : lik {(0, 0), (s, 0), (s, v)} =
    {p | 0 ≤ p.2 ∧ p.2 ≤ v ∧ s * (p.2 / v) ≤ p.1 ∧ p.1 ≤ s} := by
  have hv' := hv.ne'
  apply Subset.antisymm
  · refine convexHull_min ?_ ?_
    · rintro p (rfl | rfl | rfl) <;> simp [hv', hv.le, hs.le]
    · rintro p ⟨h1, h2, h3, h4⟩ q ⟨h5, h6, h7, h8⟩ x y hx hy hxy
      simp only [mem_ofPred_eq, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
      have e : s * ((x * p.2 + y * q.2) / v) = x * (s * (p.2 / v)) + y * (s * (q.2 / v)) := by ring
      rw [e]
      have a1 := mul_le_mul_of_nonneg_left h2 hx
      have a2 := mul_le_mul_of_nonneg_left h6 hy
      have a3 := mul_le_mul_of_nonneg_left h3 hx
      have a4 := mul_le_mul_of_nonneg_left h7 hy
      have a5 := mul_le_mul_of_nonneg_left h4 hx
      have a6 := mul_le_mul_of_nonneg_left h8 hy
      have e1 : x * v + y * v = v := by rw [← add_mul, hxy, one_mul]
      have e2 : x * s + y * s = s := by rw [← add_mul, hxy, one_mul]
      exact ⟨by positivity, by linarith, by linarith, by linarith⟩
  · rintro ⟨x, y⟩ ⟨h1, h2, h3, h4⟩
    simp only at h1 h2 h3 h4
    obtain ⟨t, rfl⟩ : ∃ t, y = t * v := ⟨y / v, by field_simp⟩
    rw [mul_div_cancel_right₀ _ hv'] at h3
    obtain ⟨u, rfl⟩ : ∃ u, x = s * u := ⟨x / s, by field_simp⟩
    have t0 : 0 ≤ t := nonneg_of_mul_nonneg_left h1 hv
    have u0 : 0 ≤ u - t := by nlinarith
    have u1 : 0 ≤ 1 - u := by nlinarith
    have h := (convex_convexHull ℝ {((0 : ℝ), (0 : ℝ)), (s, 0), (s, v)}).sum_mem
      (t := (Finset.univ : Finset (Fin 3))) (w := ![1 - u, u - t, t]) (z := ![(0, 0), (s, 0), (s, v)])
      (by intro i _; fin_cases i <;> simp <;> linarith)
      (by simp [Fin.sum_univ_three])
      (by intro i _; apply subset_convexHull; fin_cases i <;> simp)
    rw [lik]
    convert h using 1
    ext <;> simp [Fin.sum_univ_three]; ring

/-- Pomožno: razrez paralelograma P (osnovnica a, višina v, zamik s, 0 < s ≤ a) vzdolž navpične črte x = s: desni del D in levi
trikotnik K skupaj dasta ves P, D in za a premaknjeni K pa ves pravokotnik [s, a + s] × [0, v]; dela se obakrat stikata le na črti.
pomozno -/
theorem razrez_paralelograma (a v s : ℝ) (hs : 0 < s) (ha : s ≤ a) (hv : 0 < v) :
    let P := lik {(0, 0), (a, 0), (a + s, v), (s, v)}
    let K := lik {(0, 0), (s, 0), (s, v)}
    let D := P ∩ {p | s ≤ p.1}
    D ∪ K = P ∧ D ∪ (((a, 0) : ℝ × ℝ) +ᵥ K) = lik {(s, 0), (a + s, 0), (a + s, v), (s, v)} ∧
      (∀ p ∈ D ∩ K, p.1 = s) ∧ ∀ p ∈ D ∩ (((a, 0) : ℝ × ℝ) +ᵥ K), p.1 = a + s * (p.2 / v) := by
  intro P K D
  have ha0 : 0 < a := hs.trans_le ha
  have hP : P = {p | 0 ≤ p.2 ∧ p.2 ≤ v ∧ s * (p.2 / v) ≤ p.1 ∧ p.1 ≤ a + s * (p.2 / v)} := lik_stirje a v s ha0 hv
  have hK : K = {p | 0 ≤ p.2 ∧ p.2 ≤ v ∧ s * (p.2 / v) ≤ p.1 ∧ p.1 ≤ s} := lik_levi v s hs hv
  have hR : lik {(s, 0), (a + s, 0), (a + s, v), (s, v)} = {p | 0 ≤ p.2 ∧ p.2 ≤ v ∧ s ≤ p.1 ∧ p.1 ≤ a + s} := by
    have h0 := lik_stirje a v 0 ha0 hv
    have e : lik {(s, 0), (a + s, 0), (a + s, v), (s, v)} =
        ((s, 0) : ℝ × ℝ) +ᵥ lik {(0, 0), (a, 0), (a + 0, v), (0, v)} := by
      rw [lik, lik, ← convexHull_vadd]
      congr 1
      simp only [vadd_set_insert, vadd_set_singleton, vadd_eq_add, Prod.mk_add_mk, add_zero, zero_add, add_comm s a]
    rw [e, h0]
    ext ⟨x, y⟩
    rw [mem_vadd_set_iff_neg_vadd_mem]
    simp only [mem_ofPred_eq, vadd_eq_add, Prod.neg_mk, Prod.mk_add_mk, neg_zero, zero_add, zero_mul, add_zero]
    constructor <;> rintro ⟨h1, h2, h3, h4⟩ <;> refine ⟨h1, h2, ?_, ?_⟩ <;> linarith
  have q : ∀ y, 0 ≤ y → y ≤ v → 0 ≤ s * (y / v) ∧ s * (y / v) ≤ s := fun y h0 h1 =>
    ⟨mul_nonneg hs.le (div_nonneg h0 hv.le), mul_le_of_le_one_right hs.le ((div_le_one hv).mpr h1)⟩
  have hD : D = {p | 0 ≤ p.2 ∧ p.2 ≤ v ∧ s ≤ p.1 ∧ p.1 ≤ a + s * (p.2 / v)} := by
    change P ∩ _ = _
    rw [hP]
    ext ⟨x, y⟩
    simp only [mem_inter_iff, mem_ofPred_eq]
    constructor
    · rintro ⟨⟨h1, h2, h3, h4⟩, h5⟩; exact ⟨h1, h2, h5, h4⟩
    · rintro ⟨h1, h2, h3, h4⟩; exact ⟨⟨h1, h2, (q y h1 h2).2.trans h3, h4⟩, h3⟩
  rw [hD, hK, hP, hR]
  refine ⟨?_, ?_, ?_, ?_⟩
  · ext ⟨x, y⟩
    simp only [mem_union, mem_ofPred_eq]
    constructor
    · rintro (⟨h1, h2, h3, h4⟩ | ⟨h1, h2, h3, h4⟩) <;> have := q y h1 h2 <;> refine ⟨h1, h2, ?_, ?_⟩ <;> linarith
    · rintro ⟨h1, h2, h3, h4⟩
      rcases le_total s x with h | h
      · exact Or.inl ⟨h1, h2, h, h4⟩
      · exact Or.inr ⟨h1, h2, h3, h⟩
  · ext ⟨x, y⟩
    rw [mem_union, mem_vadd_set_iff_neg_vadd_mem]
    simp only [mem_ofPred_eq, vadd_eq_add, Prod.neg_mk, Prod.mk_add_mk, neg_zero, zero_add]
    constructor
    · rintro (⟨h1, h2, h3, h4⟩ | ⟨h1, h2, h3, h4⟩) <;> have := q y h1 h2 <;> refine ⟨h1, h2, ?_, ?_⟩ <;> linarith
    · rintro ⟨h3, h4, h1, h2⟩
      rcases le_total x (a + s * (y / v)) with h | h
      · exact Or.inl ⟨h3, h4, h1, h⟩
      · exact Or.inr ⟨h3, h4, by linarith, by linarith⟩
  · rintro ⟨x, y⟩ ⟨h, h'⟩
    exact le_antisymm h'.2.2.2 h.2.2.1
  · rintro ⟨x, y⟩ ⟨h, h'⟩
    rw [mem_vadd_set_iff_neg_vadd_mem] at h'
    simp only [mem_ofPred_eq, vadd_eq_add, Prod.neg_mk, Prod.mk_add_mk, neg_zero, zero_add] at h h' ⊢
    linarith [h.2.2.2, h'.2.2.1]

example := razrez_paralelograma 5 3 3 (by norm_num) (by norm_num) (by norm_num)

/-- Rana B: trikotnik (0, 0), (6, 0), (6, 2), premaknjen za 8 v desno, je trikotnik (8, 0), (14, 0), (14, 2); pravokotnik
nad [6, 14] meri 8 · 2 = 16, enako kot rana B in kot rana A (4 × 4). Preostanek rane desno od črte x = 6 in trikotnik natanko
sestavita rano, po premiku pa natanko pravokotnik.
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#rana-b
besedilo: »Dobimo pravokotnik z osnovnico $8\,\text{cm}$ in višino $2\,\text{cm}$, torej $16\,\text{cm}^2$, kot rana A.« -/
theorem rana_B :
    ((8, 0) : ℝ × ℝ) +ᵥ lik {(0, 0), (6, 0), (6, 2)} = lik {(8, 0), (14, 0), (14, 2)} ∧
      pl (lik {(6, 0), (14, 0), (14, 2), (6, 2)}) = 8 * 2 ∧ (8 : ℝ) * 2 = 16 ∧
      pl (lik {(0, 0), (8, 0), (14, 2), (6, 2)}) = 16 ∧ pl (okvir 4 4) = 16 ∧
      (lik {(0, 0), (8, 0), (14, 2), (6, 2)} ∩ {p | 6 ≤ p.1}) ∪ lik {(0, 0), (6, 0), (6, 2)} =
        lik {(0, 0), (8, 0), (14, 2), (6, 2)} ∧
      (lik {(0, 0), (8, 0), (14, 2), (6, 2)} ∩ {p | 6 ≤ p.1}) ∪ (((8, 0) : ℝ × ℝ) +ᵥ lik {(0, 0), (6, 0), (6, 2)}) =
        lik {(6, 0), (14, 0), (14, 2), (6, 2)} := by
  have hr := razrez_paralelograma 8 2 6 (by norm_num) (by norm_num) (by norm_num)
  norm_num only at hr
  refine ⟨?_, ?_, by norm_num, ?_, ?_, hr.1, hr.2.1⟩
  · rw [lik, ← convexHull_vadd, lik]
    congr 1
    simp only [vadd_set_insert, vadd_set_singleton, vadd_eq_add, Prod.mk_add_mk]
    norm_num
  · rw [pl_par _ _ _ _ (by norm_num)]; norm_num
  · rw [pl_par _ _ _ _ (by norm_num)]; norm_num
  · rw [pl_okvir _ _ (by norm_num) (by norm_num)]; norm_num

/-- Premik zgornje stranice v desno (zamik s < s'): obseg 2·(8 + √(s² + 2²)) se poveča, ploščina ostane 16.
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#zamik
besedilo: »Obseg se poveča, ker sta poševni stranici daljši. Ploščina ostane $16\,\text{cm}^2$: osnovnica in višina sta enaki.« -/
theorem zamik (s s' : ℝ) (h0 : 0 ≤ s) (h : s < s') :
    √(s ^ 2 + 2 ^ 2) < √(s' ^ 2 + 2 ^ 2) ∧ 2 * (8 + √(s ^ 2 + 2 ^ 2)) < 2 * (8 + √(s' ^ 2 + 2 ^ 2)) ∧
      pl (lik {(0, 0), (8, 0), (8 + s, 2), (s, 2)}) = 16 ∧ pl (lik {(0, 0), (8, 0), (8 + s', 2), (s', 2)}) = 16 := by
  have h1 : √(s ^ 2 + 2 ^ 2) < √(s' ^ 2 + 2 ^ 2) := Real.sqrt_lt_sqrt (by positivity) (by nlinarith)
  refine ⟨h1, by linarith, ?_, ?_⟩ <;>
  · rw [pl_par _ _ _ _ (by ext <;> simp)]; norm_num

example := zamik 6 7 (by norm_num) (by norm_num)

/-! ## Razlaga: polovice -/

/-- Trikotnik s stranico a na vodoravni ali navpični mrežni črti in tretjim ogliščem na (usmerjeni) razdalji v ≠ 0 od nje je
polovica pravokotnika a × |v|; kateti 3 in 2 dasta 3.
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#polovice
besedilo: »katetama $3$ in $2$ pripada ploščina $\dfrac{3 \cdot 2}{2} = 3$. Isto velja za vsak trikotnik, ki ima stranico na mrežni črti: je polovica pravokotnika z isto osnovnico in višino.« -/
theorem polovice (x y a s v : ℝ) (ha : 0 < a) (hv : v ≠ 0) :
    pl (lik {(x, y), (x + a, y), (x + s, y + v)}) = a * |v| / 2 ∧
      pl (lik {(x, y), (x, y + a), (x + v, y + s)}) = a * |v| / 2 ∧ 0 < |v| ∧
      pl (okvir a |v|) / 2 = a * |v| / 2 ∧
      pl (lik {(0, 0), (3, 0), (0, 2)}) = 3 * 2 / 2 ∧ (3 : ℝ) * 2 / 2 = 3 := by
  have e : a * |v| = |a * v| := by rw [abs_mul, abs_of_pos ha]
  refine ⟨?_, ?_, abs_pos.mpr hv, by rw [pl_okvir a |v| ha.le (abs_nonneg v)], by rw [pl_trik]; norm_num, by norm_num⟩
  · rw [pl_trik, e]; congr 2; ring
  · rw [pl_trik, e, ← abs_neg]; congr 2; ring

example := polovice 0 0 3 0 2 (by norm_num) (by norm_num)

/-- Povzetek: pravokotni trikotnik s katetama m in n vzdolž mrežnih črt je polovica pravokotnika.
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#kotni-trikotnik
besedilo: »Pravokotni trikotnik s katetama po mrežnih črtah je polovica pravokotnika: $\dfrac{m \cdot n}{2}$.« -/
theorem kotni_trikotnik (m n : ℝ) (hm : 0 ≤ m) (hn : 0 ≤ n) :
    pl (lik {(0, 0), (m, 0), (0, n)}) = m * n / 2 ∧ pl (lik {(m, n), (m, 0), (0, n)}) = m * n / 2 ∧
      pl (lik {(0, 0), (m, 0), (0, n)}) = pl (okvir m n) / 2 := by
  have h : pl (lik {(0, 0), (m, 0), (0, n)}) = m * n / 2 := by
    rw [pl_trik, ← abs_of_nonneg (mul_nonneg hm hn)]; congr 2; ring
  refine ⟨h, ?_, by rw [h, pl_okvir m n hm hn]⟩
  rw [pl_trik, ← abs_of_nonneg (mul_nonneg hm hn), ← abs_neg]; congr 2; ring

example := kotni_trikotnik 5 1 (by norm_num) (by norm_num)

/-- Kvadrat, vpisan v okvir 4 × 4 (oglišča na stranicah okvira, korak (a, b), a + b = 4, a, b > 0): okvir minus štirje
kotni trikotniki, vsak s pozitivno ploščino, torej manj kot 16.
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#nagnjen-manj
besedilo: »Lik leži v celoti v okviru, zato je njegova ploščina okvir minus kotni trikotniki, torej manj kot $16$. Kotni trikotniki imajo vedno pozitivno ploščino.« -/
theorem nagnjen_manj (a b : ℝ) (ha : 0 < a) (hb : 0 < b) (h : a + b = 4) :
    lik {(a, 0), (4, a), (b, 4), (0, b)} ⊆ Icc 0 4 ×ˢ Icc 0 4 ∧ 0 < a * b / 2 ∧
      pl (lik {(0, 0), (a, 0), (0, b)}) = a * b / 2 ∧ pl (lik {(4, 0), (4, a), (a, 0)}) = a * b / 2 ∧
      pl (lik {(4, 4), (b, 4), (4, a)}) = a * b / 2 ∧ pl (lik {(0, 4), (0, b), (b, 4)}) = a * b / 2 ∧
      pl (lik {(a, 0), (4, a), (b, 4), (0, b)}) = 16 - 4 * (a * b / 2) ∧
      pl (lik {(a, 0), (4, a), (b, 4), (0, b)}) < 16 := by
  have hab : 0 < a * b := mul_pos ha hb
  have hb' : b = 4 - a := by linarith
  have h1 : pl (lik {(a, 0), (4, a), (b, 4), (0, b)}) = 16 - 4 * (a * b / 2) := by
    rw [pl_par _ _ _ _ (by ext <;> simp <;> linarith)]
    have e : ((4, a) : ℝ × ℝ).1 - a = b := by simp only; linarith
    simp only
    rw [abs_of_nonneg] <;> subst hb' <;> nlinarith [sq_nonneg a, sq_nonneg (4 - a)]
  refine ⟨?_, by positivity, ?_, ?_, ?_, ?_, h1, by rw [h1]; linarith⟩
  · refine convexHull_min ?_ ((convex_Icc 0 4).prod (convex_Icc 0 4))
    rintro p (rfl | rfl | rfl | rfl) <;> refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp only <;> linarith
  all_goals
    rw [pl_trik, ← abs_of_pos hab]
    congr 2
    subst hb'
    ring

example := nagnjen_manj 1 3 (by norm_num) (by norm_num) (by norm_num)

/-! ## Primer 1 -/

/-- Paralelogram z osnovnico a, višino v in zamikom s: odrezani trikotnik se s premikom za a prilega na drugo stran,
ploščina je enaka ploščini pravokotnika a × v, to je a · v.
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#paralelogram
besedilo: »Razrez in premik: paralelogram $\to$ pravokotnik z isto osnovnico in višino, $p = a \cdot v$« -/
theorem paralelogram (a v s : ℝ) (ha : 0 ≤ a) (hv : 0 ≤ v) :
    ((a, 0) : ℝ × ℝ) +ᵥ lik {(0, 0), (s, 0), (s, v)} = lik {(a, 0), (a + s, 0), (a + s, v)} ∧
      pl (lik {(0, 0), (a, 0), (a + s, v), (s, v)}) = pl (lik {(s, 0), (a + s, 0), (a + s, v), (s, v)}) ∧
      pl (lik {(0, 0), (a, 0), (a + s, v), (s, v)}) = pl (okvir a v) ∧
      pl (lik {(0, 0), (a, 0), (a + s, v), (s, v)}) = a * v := by
  have h1 : pl (lik {(0, 0), (a, 0), (a + s, v), (s, v)}) = a * v := by
    rw [pl_par _ _ _ _ (by ext <;> simp), ← abs_of_nonneg (mul_nonneg ha hv)]; congr 1; ring
  refine ⟨?_, ?_, by rw [h1, pl_okvir a v ha hv], h1⟩
  · rw [lik, ← convexHull_vadd, lik]
    congr 1
    simp only [vadd_set_insert, vadd_set_singleton, vadd_eq_add, Prod.mk_add_mk, add_zero, zero_add]
  · rw [h1, pl_par _ _ _ _ (by ext <;> simp [add_comm]), ← abs_of_nonneg (mul_nonneg ha hv)]; congr 1; ring

example := paralelogram 5 3 3 (by norm_num) (by norm_num)

/-- Primer 1: odrgnina (0, 0), (5, 0), (8, 3), (3, 3) ima ploščino pravokotnika 5 × 3, to je 15; del desno od x = 3 in odrezani
trikotnik, premaknjen za 5, natanko sestavita pravokotnik [3, 8] × [0, 3].
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#odrgnina
besedilo: »Dobimo pravokotnik $5\,\text{cm} \times 3\,\text{cm}$, zato $p = 5 \cdot 3 = 15$.« -/
theorem odrgnina : pl (lik {(0, 0), (5, 0), (8, 3), (3, 3)}) = pl (okvir 5 3) ∧ pl (okvir 5 3) = 5 * 3 ∧
    (5 : ℝ) * 3 = 15 ∧
    (lik {(0, 0), (5, 0), (8, 3), (3, 3)} ∩ {p | 3 ≤ p.1}) ∪ lik {(0, 0), (3, 0), (3, 3)} =
      lik {(0, 0), (5, 0), (8, 3), (3, 3)} ∧
    (lik {(0, 0), (5, 0), (8, 3), (3, 3)} ∩ {p | 3 ≤ p.1}) ∪ (((5, 0) : ℝ × ℝ) +ᵥ lik {(0, 0), (3, 0), (3, 3)}) =
      lik {(3, 0), (8, 0), (8, 3), (3, 3)} := by
  have hr := razrez_paralelograma 5 3 3 (by norm_num) (by norm_num) (by norm_num)
  norm_num only at hr
  refine ⟨?_, ?_, by norm_num, hr.1, hr.2.1⟩
  · rw [pl_okvir _ _ (by norm_num) (by norm_num), pl_par _ _ _ _ (by norm_num)]; norm_num
  · rw [pl_okvir _ _ (by norm_num) (by norm_num)]

/-! ## Primer 2: trikotnik A(0, 1), B(5, 0), C(3, 4) -/

/-- Dopolnjevanje: če lik S in kotni trikotniki T₁, T₂, T₃ natanko zapolnijo okvir O in se ne prekrivajo, je ploščina lika
okvir minus vsota; kotni trikotnik s katetama m, n ima m·n/2.
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#dopolnjevanje
besedilo: »Dopolnjevanje: $p = p_{\text{okvir}} - (p_1 + p_2 + p_3)$, kotni trikotnik s katetama $m$ in $n$ ima $\dfrac{m \cdot n}{2}$« -/
theorem dopolnjevanje (O S T₁ T₂ T₃ : Set (ℝ × ℝ)) (hO : S ∪ T₁ ∪ T₂ ∪ T₃ = O) (hf : volume O ≠ ⊤)
    (m₁ : MeasurableSet T₁) (m₂ : MeasurableSet T₂) (m₃ : MeasurableSet T₃) (h₁ : AEDisjoint volume S T₁)
    (h₂ : AEDisjoint volume (S ∪ T₁) T₂) (h₃ : AEDisjoint volume (S ∪ T₁ ∪ T₂) T₃) :
    pl S = pl O - (pl T₁ + pl T₂ + pl T₃) ∧
      ∀ m n : ℝ, 0 ≤ m → 0 ≤ n → pl (lik {(0, 0), (m, 0), (0, n)}) = m * n / 2 := by
  refine ⟨?_, fun m n hm hn => (kotni_trikotnik m n hm hn).1⟩
  have f : ∀ X, X ⊆ O → volume X ≠ ⊤ := fun X hX => measure_ne_top_of_subset hX hf
  have s3 : T₃ ⊆ O := by rw [← hO]; exact subset_union_right
  have s012 : S ∪ T₁ ∪ T₂ ⊆ O := by rw [← hO]; exact subset_union_left
  have s2 : T₂ ⊆ O := subset_union_right.trans s012
  have s01 : S ∪ T₁ ⊆ O := subset_union_left.trans s012
  have e3 := pl_unija _ T₃ m₃ (f _ s012) (f _ s3) h₃
  have e2 := pl_unija _ T₂ m₂ (f _ s01) (f _ s2) h₂
  have e1 := pl_unija S T₁ m₁ (f _ (subset_union_left.trans s01)) (f _ (subset_union_right.trans s01)) h₁
  rw [hO] at e3
  linarith

example := (dopolnjevanje (Ico 0 4 ×ˢ Ico 0 1) (Ico 0 1 ×ˢ Ico 0 1) (Ico 1 2 ×ˢ Ico 0 1) (Ico 2 3 ×ˢ Ico 0 1)
  (Ico 3 4 ×ˢ Ico 0 1)
  (by
    rw [← union_prod, ← union_prod, ← union_prod, Ico_union_Ico_eq_Ico (by norm_num) (by norm_num),
      Ico_union_Ico_eq_Ico (by norm_num) (by norm_num), Ico_union_Ico_eq_Ico (by norm_num) (by norm_num)])
  (by rw [Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Ico, Real.volume_Ico]; finiteness)
  (measurableSet_Ico.prod measurableSet_Ico) (measurableSet_Ico.prod measurableSet_Ico)
  (measurableSet_Ico.prod measurableSet_Ico)
  (Disjoint.aedisjoint (Set.disjoint_left.mpr (by rintro ⟨x, y⟩ ⟨h1, -⟩ ⟨h2, -⟩; linarith [h1.2, h2.1])))
  (Disjoint.aedisjoint (Set.disjoint_left.mpr (by
    rintro ⟨x, y⟩ (⟨h1, -⟩ | ⟨h1, -⟩) ⟨h2, -⟩ <;> linarith [h1.2, h2.1])))
  (Disjoint.aedisjoint (Set.disjoint_left.mpr (by
    rintro ⟨x, y⟩ ((⟨h1, -⟩ | ⟨h1, -⟩) | ⟨h1, -⟩) ⟨h2, -⟩ <;> linarith [h1.2, h2.1])))).2 5 1
  (by norm_num) (by norm_num)

/-- Primer 2, korak 1: oglišča imajo x od 0 do 5, y od 0 do 4; okvir 5 × 4 meri 20.
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#opeklina-okvir
besedilo: »Okvir: $x$ gre od $0$ do $5$, $y$ od $0$ do $4$. Ploščina okvira je $5 \cdot 4 = 20$.« -/
theorem opeklina_okvir :
    (IsLeast {0, 5, 3} (0 : ℝ) ∧ IsGreatest {0, 5, 3} (5 : ℝ)) ∧
      (IsLeast {1, 0, 4} (0 : ℝ) ∧ IsGreatest {1, 0, 4} (4 : ℝ)) ∧
      pl (okvir 5 4) = 5 * 4 ∧ (5 : ℝ) * 4 = 20 := by
  refine ⟨⟨⟨by simp, ?_⟩, ⟨by simp, ?_⟩⟩, ⟨⟨by simp, ?_⟩, ⟨by simp, ?_⟩⟩, pl_okvir _ _ (by norm_num) (by norm_num),
    by norm_num⟩ <;>
  · rintro x (rfl | rfl | rfl) <;> norm_num

/-- Primer 2, korak 2: kotni trikotnik ob AB (vogal (0, 0)).
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#opeklina-ab
besedilo: »Kotni trikotnik ob $AB$: kateti $5$ in $1$, ploščina $\dfrac{5 \cdot 1}{2} = 2{,}5$.« -/
theorem opeklina_AB : pl (lik {(0, 0), (5, 0), (0, 1)}) = 5 * 1 / 2 ∧ (5 : ℝ) * 1 / 2 = 2.5 := by
  rw [pl_trik]; norm_num

/-- Primer 2, korak 3: kotni trikotnik ob BC (vogal (5, 4)).
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#opeklina-bc
besedilo: »Kotni trikotnik ob $BC$: kateti $2$ in $4$, ploščina $\dfrac{2 \cdot 4}{2} = 4$.« -/
theorem opeklina_BC : pl (lik {(5, 4), (3, 4), (5, 0)}) = 2 * 4 / 2 ∧ (2 : ℝ) * 4 / 2 = 4 := by
  rw [pl_trik]; norm_num

/-- Primer 2, korak 4: kotni trikotnik ob CA (vogal (0, 4)).
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#opeklina-ca
besedilo: »Kotni trikotnik ob $CA$: kateti $3$ in $3$, ploščina $\dfrac{3 \cdot 3}{2} = 4{,}5$.« -/
theorem opeklina_CA : pl (lik {(0, 4), (3, 4), (0, 1)}) = 3 * 3 / 2 ∧ (3 : ℝ) * 3 / 2 = 4.5 := by
  rw [pl_trik]; norm_num

/-- Primer 2, korak 5: ploščina trikotnika ABC je okvir minus kotni trikotniki, 20 − (2,5 + 4 + 4,5) = 9.
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#opeklina-ploscina
besedilo: »Odštejemo, ker smo te trikotnike dodali sami: $20 - (2{,}5 + 4 + 4{,}5) = 9$.« -/
theorem opeklina_ploscina :
    pl (lik {(0, 1), (5, 0), (3, 4)}) = pl (okvir 5 4) - (pl (lik {(0, 0), (5, 0), (0, 1)}) +
        pl (lik {(5, 4), (3, 4), (5, 0)}) + pl (lik {(0, 4), (3, 4), (0, 1)})) ∧
      pl (lik {(0, 1), (5, 0), (3, 4)}) = 20 - (2.5 + 4 + 4.5) ∧ (20 : ℝ) - (2.5 + 4 + 4.5) = 9 := by
  rw [pl_okvir _ _ (by norm_num) (by norm_num), opeklina_AB.1, opeklina_BC.1, opeklina_CA.1, pl_trik]; norm_num

/-- Lega točke X glede na usmerjeno daljico PQ: > 0 levo, = 0 na premici, < 0 desno.
pomozno -/
def lega (P Q X : ℤ × ℤ) : ℤ := (Q.1 - P.1) * (X.2 - P.2) - (Q.2 - P.2) * (X.1 - P.1)

/-- Mrežne točke okvira 5 × 4 (0 ≤ x ≤ 5, 0 ≤ y ≤ 4).
pomozno -/
def mreza54 : Finset (ℤ × ℤ) := Finset.Icc 0 5 ×ˢ Finset.Icc 0 4

/-- Mrežne točke v notranjosti trikotnika ABC: strogo levo od AB, BC in CA. -/
def notranje : Finset (ℤ × ℤ) :=
  mreza54.filter fun X => 0 < lega (0, 1) (5, 0) X ∧ 0 < lega (5, 0) (3, 4) X ∧ 0 < lega (3, 4) (0, 1) X

/-- Mrežne točke na robu trikotnika ABC: v trikotniku (levo ali na premici), a ne v notranjosti. -/
def robne : Finset (ℤ × ℤ) :=
  mreza54.filter fun X => (0 ≤ lega (0, 1) (5, 0) X ∧ 0 ≤ lega (5, 0) (3, 4) X ∧ 0 ≤ lega (3, 4) (0, 1) X) ∧
    ¬ (0 < lega (0, 1) (5, 0) X ∧ 0 < lega (5, 0) (3, 4) X ∧ 0 < lega (3, 4) (0, 1) X)

/-- Primer 2, korak 6: preštetih je R = 6 robnih in N = 7 notranjih mrežnih točk; N + R/2 − 1 = 7 + 3 − 1 = 9 je res
ploščina trikotnika.
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#opeklina-pick
besedilo: »Preizkus s Pickovo formulo: na robu je $R = 6$ mrežnih točk, v notranjosti $N = 7$, torej $7 + 3 - 1 = 9$.« -/
theorem opeklina_pick : robne.card = 6 ∧ notranje.card = 7 ∧
    (notranje.card : ℝ) + robne.card / 2 - 1 = 7 + 3 - 1 ∧ (7 : ℝ) + 3 - 1 = 9 ∧
    pl (lik {(0, 1), (5, 0), (3, 4)}) = (notranje.card : ℝ) + robne.card / 2 - 1 := by
  have h1 : robne.card = 6 := by decide
  have h2 : notranje.card = 7 := by decide
  rw [h1, h2, pl_trik]; norm_num

/-! ## Primer 3: kvadrat [0, a] × [0, a], A = (0, 0), B = (a, 0), C = (a, a), D = (0, a), P = (x, y) -/

/-- Trikotnika ob nasprotnih stranicah: v₁ = y in v₂ = a − y sta razdalji P do AB in CD.
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#gaze-polovice
besedilo: »Polovice: $p_{ABP} + p_{CDP} = \dfrac{a \cdot v_1}{2} + \dfrac{a \cdot v_2}{2} = \dfrac{a \cdot a}{2}$, ker je $v_1 + v_2 = a$« -/
theorem gaze_polovice (a x y v₁ v₂ : ℝ) (hy : 0 < y) (hy' : y < a) (h₁ : v₁ = |y - 0|) (h₂ : v₂ = |a - y|) :
    v₁ + v₂ = a ∧ pl (lik {(0, 0), (a, 0), (x, y)}) = a * v₁ / 2 ∧ pl (lik {(a, a), (0, a), (x, y)}) = a * v₂ / 2 ∧
      pl (lik {(0, 0), (a, 0), (x, y)}) + pl (lik {(a, a), (0, a), (x, y)}) = a * v₁ / 2 + a * v₂ / 2 ∧
      a * v₁ / 2 + a * v₂ / 2 = a * a / 2 := by
  have ha : 0 < a := hy.trans hy'
  rw [sub_zero, abs_of_pos hy] at h₁
  rw [abs_of_pos (sub_pos.mpr hy')] at h₂
  have hs : v₁ + v₂ = a := by rw [h₁, h₂]; ring
  have e1 : pl (lik {(0, 0), (a, 0), (x, y)}) = a * v₁ / 2 := by
    rw [pl_trik, h₁, ← abs_of_pos (mul_pos ha hy)]; congr 2; ring
  have e2 : pl (lik {(a, a), (0, a), (x, y)}) = a * v₂ / 2 := by
    rw [pl_trik, h₂, ← abs_of_pos (mul_pos ha (sub_pos.mpr hy'))]; congr 2; ring
  refine ⟨hs, e1, e2, by rw [e1, e2], ?_⟩
  rw [← add_div, ← mul_add, hs]

example := gaze_polovice 10 4 3.6 3.6 6.4 (by norm_num) (by norm_num) (by norm_num) (by norm_num [abs_of_pos])

/-- Razdalja točke (x, y) do vodoravne premice na višini c je |y − c| (v ℝ × ℝ je razdalja max(|Δx|, |Δy|); do vodoravne
premice je enaka evklidski, ker je najbližja točka navpično nad ali pod (x, y)).
pomozno -/
theorem razdalja_do_premice (x y c : ℝ) : Metric.infDist (x, y) {p : ℝ × ℝ | p.2 = c} = |y - c| := by
  have hne : {p : ℝ × ℝ | p.2 = c}.Nonempty := ⟨(0, c), rfl⟩
  apply le_antisymm
  · have := Metric.infDist_le_dist_of_mem (x := (x, y)) (s := {p : ℝ × ℝ | p.2 = c}) (y := (x, c)) rfl
    rwa [Prod.dist_eq, dist_self, Real.dist_eq, max_eq_right (abs_nonneg _)] at this
  · rw [Metric.le_infDist hne]
    rintro ⟨u, w⟩ hw
    have hw' : w = c := hw
    rw [Prod.dist_eq, hw']
    exact le_trans (by rw [Real.dist_eq]) (le_max_right _ _)

/-- Primer 3, korak 2: razdalji v₁, v₂ točke P do nasprotnih stranic y = 0 in y = 10 imata vsoto 10 pri vsaki legi P v
kvadratu.
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#gaze-visini
besedilo: »Ker sta $AB$ in $CD$ nasprotni stranici, je $v_1 + v_2 = 10\,\text{cm}$, kjerkoli je $P$.« -/
theorem gaze_visini (x y : ℝ) (h : (x, y) ∈ Ioo (0 : ℝ) 10 ×ˢ Ioo (0 : ℝ) 10) :
    Metric.infDist (x, y) {p : ℝ × ℝ | p.2 = 0} + Metric.infDist (x, y) {p : ℝ × ℝ | p.2 = 10} = 10 := by
  obtain ⟨-, h1, h2⟩ := h
  simp only at h1 h2
  rw [razdalja_do_premice, razdalja_do_premice, sub_zero, abs_of_pos h1, abs_of_neg (by linarith)]; ring

example := gaze_visini 4 3.6 (by constructor <;> norm_num)

/-- Primer 3, korak 3: ploščini skupaj merita 10 · 10 / 2 = 50, polovico kvadrata.
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#gaze-skupaj
besedilo: »Zato skupaj merita polovico kvadrata: $\dfrac{10 \cdot 10}{2} = 50$.« -/
theorem gaze_skupaj (x y : ℝ) (hy : 0 < y) (hy' : y < 10) :
    pl (lik {(0, 0), (10, 0), (x, y)}) + pl (lik {(10, 10), (0, 10), (x, y)}) = pl (okvir 10 10) / 2 ∧
      pl (okvir 10 10) / 2 = 10 * 10 / 2 ∧ (10 : ℝ) * 10 / 2 = 50 := by
  obtain ⟨-, -, -, h, h'⟩ := gaze_polovice 10 x y _ _ hy hy' rfl rfl
  rw [h, h', pl_okvir _ _ (by norm_num) (by norm_num)]
  exact ⟨rfl, rfl, by norm_num⟩

example := gaze_skupaj 4 3.6 (by norm_num) (by norm_num)

/-- Primer 3, korak 4: iz p(ABP) = 18 sledi p(CDP) = 50 − 18 = 32 pri vsaki legi P.
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#gaze-odgovor
besedilo: »Odštejemo znani del: $50 - 18 = 32$.« -/
theorem gaze_odgovor (x y : ℝ) (hy : 0 < y) (hy' : y < 10) (h : pl (lik {(0, 0), (10, 0), (x, y)}) = 18) :
    pl (lik {(10, 10), (0, 10), (x, y)}) = 50 - 18 ∧ (50 : ℝ) - 18 = 32 := by
  obtain ⟨h1, h2, h3⟩ := gaze_skupaj x y hy hy'
  exact ⟨by linarith, by norm_num⟩

example := gaze_odgovor 4 3.6 (by norm_num) (by norm_num) (by rw [pl_trik]; norm_num [abs_of_pos])

/-- Povzetek (splošno za pravokotnik a × b): trikotnika ob nasprotnih stranicah imata skupaj polovico ploščine.
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#tocka-v-pravokotniku
besedilo: »Točka $P$ v pravokotniku: trikotnika ob nasprotnih stranicah imata skupaj polovico ploščine pravokotnika.« -/
theorem tocka_v_pravokotniku (a b x y : ℝ) (hx : 0 < x) (hx' : x < a) (hy : 0 < y) (hy' : y < b) :
    pl (lik {(0, 0), (a, 0), (x, y)}) + pl (lik {(a, b), (0, b), (x, y)}) = pl (okvir a b) / 2 ∧
      pl (lik {(a, 0), (a, b), (x, y)}) + pl (lik {(0, b), (0, 0), (x, y)}) = pl (okvir a b) / 2 := by
  have ha := hx.trans hx'
  have hb := hy.trans hy'
  rw [pl_okvir a b ha.le hb.le, pl_trik, pl_trik, pl_trik, pl_trik]
  simp only
  have e1 := mul_pos ha hy
  have e2 := mul_pos ha (sub_pos.mpr hy')
  have e3 := mul_pos hb hx
  have e4 := mul_pos hb (sub_pos.mpr hx')
  constructor
  · rw [abs_of_pos (by linarith), abs_of_pos (by linarith)]; ring
  · rw [abs_of_pos (by linarith), abs_of_pos (by linarith)]; ring

example := tocka_v_pravokotniku 8 6 3 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Primer 4: obliž (1, 0), (4, 1), (3, 4), (0, 3) -/

/-- Primer 4, korak 1.
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#obliz-okvir
besedilo: »Okvir: $x$ in $y$ gresta od $0$ do $4$, torej $4 \cdot 4 = 16$.« -/
theorem obliz_okvir :
    (IsLeast {1, 4, 3, 0} (0 : ℝ) ∧ IsGreatest {1, 4, 3, 0} (4 : ℝ)) ∧
      (IsLeast {0, 1, 4, 3} (0 : ℝ) ∧ IsGreatest {0, 1, 4, 3} (4 : ℝ)) ∧
      pl (okvir 4 4) = 4 * 4 ∧ (4 : ℝ) * 4 = 16 := by
  refine ⟨⟨⟨by simp, ?_⟩, ⟨by simp, ?_⟩⟩, ⟨⟨by simp, ?_⟩, ⟨by simp, ?_⟩⟩, pl_okvir _ _ (by norm_num) (by norm_num),
    by norm_num⟩ <;>
  · rintro x (rfl | rfl | rfl | rfl) <;> norm_num

/-- Primer 4, korak 2: štirje kotni trikotniki ob vogalih (0, 0), (4, 0), (4, 4), (0, 4).
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#obliz-koti
besedilo: »Vsi štirje kotni trikotniki imajo kateti $3$ in $1$, vsak ima ploščino $\dfrac{3 \cdot 1}{2} = 1{,}5$.« -/
theorem obliz_koti :
    pl (lik {(0, 0), (1, 0), (0, 3)}) = 3 * 1 / 2 ∧ pl (lik {(4, 0), (4, 1), (1, 0)}) = 3 * 1 / 2 ∧
      pl (lik {(4, 4), (3, 4), (4, 1)}) = 3 * 1 / 2 ∧ pl (lik {(0, 4), (0, 3), (3, 4)}) = 3 * 1 / 2 ∧
      (3 : ℝ) * 1 / 2 = 1.5 := by
  simp only [pl_trik]; norm_num

/-- Primer 4, odgovor: 16 − 4 · 1,5 = 16 − 6 = 10; 10 ni kvadrat celega števila, stranica √10 ni celo število.
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#obliz-odgovor
besedilo: »$16 - 4 \cdot 1{,}5 = 16 - 6 = 10$, torej $10\,\text{cm}^2$. Ploščina ni kvadrat celega števila, zato stranica obliža ni celo število centimetrov.« -/
theorem obliz_odgovor :
    pl (lik {(1, 0), (4, 1), (3, 4), (0, 3)}) = 16 - 4 * 1.5 ∧ (16 : ℝ) - 4 * 1.5 = 16 - 6 ∧ (16 : ℝ) - 6 = 10 ∧
      (¬ ∃ k : ℤ, k ^ 2 = 10) ∧ √((4 - 1 : ℝ) ^ 2 + (1 - 0) ^ 2) ^ 2 = 10 ∧
      ¬ ∃ k : ℤ, √((4 - 1 : ℝ) ^ 2 + (1 - 0) ^ 2) = k := by
  have h : ¬ ∃ k : ℤ, k ^ 2 = 10 := by
    rintro ⟨k, hk⟩
    have h1 : k ≤ 3 := by nlinarith
    have h2 : -3 ≤ k := by nlinarith
    interval_cases k <;> omega
  have h10 : √((4 - 1 : ℝ) ^ 2 + (1 - 0) ^ 2) ^ 2 = 10 := by rw [Real.sq_sqrt (by positivity)]; norm_num
  refine ⟨?_, by norm_num, by norm_num, h, h10, ?_⟩
  · rw [pl_par _ _ _ _ (by norm_num)]; norm_num
  · rintro ⟨k, hk⟩
    rw [hk] at h10
    exact h ⟨k, by exact_mod_cast h10⟩

/-! ## Pogoste napake -/

/-- Obseg rane B (2·(8 + √(6² + 2²))) je večji od obsega rane A (4 · 4), ploščini sta enaki.
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#napaka-obseg
besedilo: »Poševna ureznina B ima večji obseg kot kvadratna rana A, a enako ploščino.« -/
theorem napaka_obseg : (4 : ℝ) * 4 < 2 * (8 + √(6 ^ 2 + 2 ^ 2)) ∧
    pl (lik {(0, 0), (8, 0), (14, 2), (6, 2)}) = pl (okvir 4 4) := by
  refine ⟨?_, by rw [rana_B.2.2.2.1, rana_B.2.2.2.2.1]⟩
  have : 0 < √((6 : ℝ) ^ 2 + 2 ^ 2) := Real.sqrt_pos.mpr (by norm_num)
  linarith

/-- Brez polovic dobimo 20 − (5 + 8 + 9) = −2, premalo (prava ploščina je 9); že samo ena pozabljena polovica zmanjša rezultat.
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#napaka-polovica
besedilo: »Kotni trikotnik s katetama $5$ in $1$ vzameš kot $5$ namesto $2{,}5$. Potem odšteješ preveč in dobiš premajhno (lahko celo negativno) ploščino.« -/
theorem napaka_polovica :
    pl (lik {(0, 0), (5, 0), (0, 1)}) = 2.5 ∧ (20 : ℝ) - (5 + 4 + 4.5) < pl (lik {(0, 1), (5, 0), (3, 4)}) ∧
      (20 : ℝ) - (5 * 1 + 2 * 4 + 3 * 3) < 0 := by
  simp only [pl_trik]; norm_num

/-! ## Trapez in povzetek -/

/-- Dva enaka trapeza (drugi zasukan za 180°, p ↦ (a + s + c, v) − p) sestavita paralelogram z osnovnico a + c; trapez je
njegova polovica.
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#trapez-polovica
besedilo: »dva enaka trapeza sestavita paralelogram, zato je trapez **polovica** tega paralelograma.« -/
theorem trapez_polovica (a c v s : ℝ) (ha : 0 ≤ a) (hc : 0 ≤ c) (hv : 0 < v) :
    trapez a c v s ∪ (fun p => ((a + s + c, v) : ℝ × ℝ) - p) '' trapez a c v s = trapez (a + c) (a + c) v s ∧
      pl (trapez a c v s) = pl (trapez (a + c) (a + c) v s) / 2 := by
  constructor
  · ext ⟨x, y⟩
    have key : ∀ q : ℝ × ℝ, q ∈ (fun p => ((a + s + c, v) : ℝ × ℝ) - p) '' trapez a c v s ↔
        ((a + s + c, v) : ℝ × ℝ) - q ∈ trapez a c v s := by
      intro q
      constructor
      · rintro ⟨p, hp, rfl⟩; simpa using hp
      · intro h; exact ⟨_, h, by simp⟩
    rw [mem_union, key]
    simp only [trapez, mem_ofPred_eq, Prod.mk_sub_mk]
    have e : (v - y) / v = 1 - y / v := by field_simp
    rw [e]
    constructor
    · rintro (⟨h1, h2, h3, h4⟩ | ⟨h1, h2, h3, h4⟩)
      · have h5 : y / v ≤ 1 := (div_le_one hv).mpr h2
        have h6 : 0 ≤ y / v := div_nonneg h1 hv.le
        exact ⟨h1, h2, h3, by nlinarith [mul_nonneg ha h6, mul_nonneg hc (sub_nonneg.mpr h5)]⟩
      · have h1' : 0 ≤ y := by linarith
        have h2' : y ≤ v := by linarith
        have h5 : y / v ≤ 1 := (div_le_one hv).mpr h2'
        have h6 : 0 ≤ y / v := div_nonneg h1' hv.le
        exact ⟨h1', h2', by nlinarith [mul_nonneg hc h6, mul_nonneg ha (sub_nonneg.mpr h5)], by linarith⟩
    · rintro ⟨h1, h2, h3, h4⟩
      by_cases h : x ≤ a + (s + c - a) * (y / v)
      · exact Or.inl ⟨h1, h2, h3, h⟩
      · exact Or.inr ⟨by linarith, by linarith, by linarith, by linarith⟩
  · rw [pl_trapez a c v s ha hc hv, pl_trapez (a + c) (a + c) v s (by positivity) (by positivity) hv]; ring

example := trapez_polovica 6 2 3 1 (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: paralelogram (osnovnica a, višina v, zamik s) ima ploščino pravokotnika a · v; trikotnik (krajša osnovnica 0)
in trapez sta polovici paralelograma z osnovnico a oziroma a + c.
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#povzetek-liki
besedilo: »Paralelogram z razrezom postane pravokotnik: $p = a \cdot v$. Trikotnik in trapez sta polovici paralelograma.« -/
theorem povzetek_liki (a c v s : ℝ) (ha : 0 ≤ a) (hc : 0 ≤ c) (hv : 0 < v) :
    pl (trapez a a v s) = pl (okvir a v) ∧ pl (trapez a a v s) = a * v ∧
      pl (trapez a 0 v s) = pl (trapez a a v s) / 2 ∧
      pl (trapez a c v s) = pl (trapez (a + c) (a + c) v s) / 2 := by
  have h1 : pl (trapez a a v s) = a * v := by rw [pl_trapez a a v s ha ha hv]; ring
  refine ⟨by rw [h1, pl_okvir a v ha hv.le], h1, ?_, (trapez_polovica a c v s ha hc hv).2⟩
  rw [h1, pl_trapez a 0 v s ha le_rfl hv, add_zero]

example := povzetek_liki 6 2 3 1 (by norm_num) (by norm_num) (by norm_num)

/-! ## Drugače: Kot zgodba -/

/-- Zgodba: trije kotni trikotniki so polovice pravokotnikov (2,5; 4; 4,5), skupaj 11; 20 − 11 = 9 je ploščina opekline.
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#zgodba
besedilo: »Za vsakega ve, da je pol pravokotnika: $2{,}5$; $4$ in $4{,}5$ kvadratka. Skupaj $11$. Ostane $20 - 11 = 9$. V kartoteko zapiše $9\,\text{cm}^2$« -/
theorem zgodba :
    pl (lik {(0, 0), (5, 0), (0, 1)}) = pl (okvir 5 1) / 2 ∧ pl (lik {(5, 4), (3, 4), (5, 0)}) = pl (okvir 2 4) / 2 ∧
      pl (lik {(0, 4), (3, 4), (0, 1)}) = pl (okvir 3 3) / 2 ∧ pl (okvir 5 1) / 2 = 2.5 ∧ pl (okvir 2 4) / 2 = 4 ∧
      pl (okvir 3 3) / 2 = 4.5 ∧ (2.5 : ℝ) + 4 + 4.5 = 11 ∧ pl (okvir 5 4) = 20 ∧ (20 : ℝ) - 11 = 9 ∧
      pl (lik {(0, 1), (5, 0), (3, 4)}) = 9 := by
  rw [pl_okvir _ _ (by norm_num) (by norm_num), pl_okvir _ _ (by norm_num) (by norm_num),
    pl_okvir _ _ (by norm_num) (by norm_num), pl_okvir _ _ (by norm_num) (by norm_num)]
  simp only [pl_trik]; norm_num

/-! ## Drugače: Korak za korakom, trikotnik (0, 0), (6, 2), (2, 5) -/

/-- Korak 3: okvir.
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#koraki-okvir
besedilo: »3. Okvir: $6 \cdot 5 = 30$.« -/
theorem koraki_okvir : pl (okvir 6 5) = 6 * 5 ∧ (6 : ℝ) * 5 = 30 :=
  ⟨pl_okvir _ _ (by norm_num) (by norm_num), by norm_num⟩

/-- Korak 4: kotni trikotnik ob vogalu (6, 0).
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#koraki-1
besedilo: »Stranica od $(0, 0)$ do $(6, 2)$: razlika $6$ in $2$, kotni trikotnik $\dfrac{6 \cdot 2}{2} = 6$.« -/
theorem koraki_1 : (6 : ℝ) - 0 = 6 ∧ (2 : ℝ) - 0 = 2 ∧ pl (lik {(6, 0), (0, 0), (6, 2)}) = 6 * 2 / 2 ∧
    (6 : ℝ) * 2 / 2 = 6 := by
  rw [pl_trik]; norm_num

/-- Korak 5: kotni trikotnik ob vogalu (6, 5).
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#koraki-2
besedilo: »Stranica od $(6, 2)$ do $(2, 5)$: razlika $4$ in $3$, kotni trikotnik $\dfrac{4 \cdot 3}{2} = 6$.« -/
theorem koraki_2 : (6 : ℝ) - 2 = 4 ∧ (5 : ℝ) - 2 = 3 ∧ pl (lik {(6, 5), (6, 2), (2, 5)}) = 4 * 3 / 2 ∧
    (4 : ℝ) * 3 / 2 = 6 := by
  rw [pl_trik]; norm_num

/-- Korak 6: kotni trikotnik ob vogalu (0, 5).
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#koraki-3
besedilo: »Stranica od $(2, 5)$ do $(0, 0)$: razlika $2$ in $5$, kotni trikotnik $\dfrac{2 \cdot 5}{2} = 5$.« -/
theorem koraki_3 : (2 : ℝ) - 0 = 2 ∧ (5 : ℝ) - 0 = 5 ∧ pl (lik {(0, 5), (2, 5), (0, 0)}) = 2 * 5 / 2 ∧
    (2 : ℝ) * 5 / 2 = 5 := by
  rw [pl_trik]; norm_num

/-- Korak 7: vsota kotnih trikotnikov.
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#koraki-vsota
besedilo: »Vsota kotnih trikotnikov: $6 + 6 + 5 = 17$.« -/
theorem koraki_vsota :
    pl (lik {(6, 0), (0, 0), (6, 2)}) + pl (lik {(6, 5), (6, 2), (2, 5)}) + pl (lik {(0, 5), (2, 5), (0, 0)}) =
      6 + 6 + 5 ∧ (6 : ℝ) + 6 + 5 = 17 := by
  simp only [pl_trik]; norm_num

/-- Korak 8: ploščina trikotnika.
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#koraki-ploscina
besedilo: »8. Ploščina: $30 - 17 = 13$.« -/
theorem koraki_ploscina : pl (lik {(0, 0), (6, 2), (2, 5)}) = 30 - 17 ∧ (30 : ℝ) - 17 = 13 := by
  rw [pl_trik]; norm_num

/-! ## Preveri se (povratne informacije in razlage) -/

/-- B: 4 · 5 = 20 je pravokotnik; trikotnik z osnovnico 4 in višino 5 (vrh kjerkoli) je polovica.
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#kviz-2-b
besedilo: »Pri B si pozabil deliti z $2$ ($4 \cdot 5 = 20$). Trikotnik je polovica pravokotnika.« -/
theorem kviz2_B (s : ℝ) : (4 : ℝ) * 5 = 20 ∧ pl (lik {(0, 0), (4, 0), (s, 5)}) = 4 * 5 / 2 ∧
    pl (lik {(0, 0), (4, 0), (s, 5)}) = pl (okvir 4 5) / 2 := by
  rw [pl_okvir _ _ (by norm_num) (by norm_num), pl_trik]; norm_num

/-- C: odrezan cel kvadrat 3 × 3 bi pustil 7, trikotnik pa meri 3 · 3 / 2 = 4,5.
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#kviz-2-c
besedilo: »Pri C si odrezal cel kvadrat $3 \times 3$ ($16 - 9 = 7$) namesto polovice. Kotni trikotnik ima $\dfrac{3 \cdot 3}{2} = 4{,}5$.« -/
theorem kviz2_C : pl (okvir 3 3) = 9 ∧ (16 : ℝ) - 9 = 7 ∧ pl (lik {(0, 0), (3, 0), (0, 3)}) = 3 * 3 / 2 ∧
    (3 : ℝ) * 3 / 2 = 4.5 := by
  rw [pl_okvir _ _ (by norm_num) (by norm_num), pl_trik]; norm_num

/-- Ploščina lika, ki ostane po odrezu dela T iz S.
pomozno -/
theorem pl_razlika (S T : Set (ℝ × ℝ)) (h : T ⊆ S) (hT : MeasurableSet T) (hS : volume S ≠ ⊤) :
    pl (S \ T) = pl S - pl T := by
  rw [pl, pl, pl, measure_sdiff h hT.nullMeasurableSet (measure_ne_top_of_subset h hS),
    ENNReal.toReal_sub_of_le (measure_mono h) hS]

/-- Lik C: kvadrat [0, 4] × [0, 4] brez kotnega trikotnika (0, 0), (3, 0), (0, 3); A paralelogram, B trikotnik (zamika s, t
sta poljubna); vrstni red B < C < A.
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#kviz-2
besedilo: »B: $\dfrac{4 \cdot 5}{2} = 10$; C: $16 - 4{,}5 = 11{,}5$; A: $4 \cdot 3 = 12$.« -/
theorem kviz2 (s t : ℝ) :
    pl (lik {(0, 0), (4, 0), (s, 5)}) = 4 * 5 / 2 ∧ (4 : ℝ) * 5 / 2 = 10 ∧
      pl ((Icc 0 4 ×ˢ Icc 0 4) \ lik {(0, 0), (3, 0), (0, 3)}) = 16 - 4.5 ∧ (16 : ℝ) - 4.5 = 11.5 ∧
      pl (lik {(0, 0), (4, 0), (4 + t, 3), (t, 3)}) = 4 * 3 ∧ (4 : ℝ) * 3 = 12 ∧ (10 : ℝ) < 11.5 ∧ (11.5 : ℝ) < 12 := by
  have hv : volume ((Icc 0 4 ×ˢ Icc 0 4 : Set (ℝ × ℝ))) = ENNReal.ofReal 16 := by
    rw [Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Icc, ← ENNReal.ofReal_mul (by norm_num)]; norm_num
  refine ⟨(kviz2_B s).2.1, by norm_num, ?_, by norm_num, (paralelogram 4 3 t (by norm_num) (by norm_num)).2.2.2,
    by norm_num, by norm_num, by norm_num⟩
  rw [pl_razlika _ _ ?_ ?_ (by rw [hv]; finiteness), pl_trik, pl, hv, ENNReal.toReal_ofReal (by norm_num)]
  · norm_num
  · refine convexHull_min ?_ ((convex_Icc 0 4).prod (convex_Icc 0 4))
    rintro p (rfl | rfl | rfl) <;> norm_num
  · exact (Set.Finite.isClosed_convexHull _ (Set.toFinite _)).measurableSet

/-- Paralelogram z osnovnico 6 + 2 = 8 in višino 3 meri 24; trapez z osnovnicama 6 in 2 je njegova polovica.
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#kviz-3-paralelogram
besedilo: »To je ploščina paralelograma z osnovnico $6 + 2 = 8$ in višino $3$. Trapez je njegova polovica.« -/
theorem kviz3_paralelogram (s : ℝ) : (6 : ℝ) + 2 = 8 ∧ pl (trapez (6 + 2) (6 + 2) 3 s) = 24 ∧
    pl (trapez 6 2 3 s) = pl (trapez (6 + 2) (6 + 2) 3 s) / 2 := by
  refine ⟨by norm_num, ?_, (trapez_polovica 6 2 3 s (by norm_num) (by norm_num) (by norm_num)).2⟩
  rw [pl_trapez _ _ _ _ (by norm_num) (by norm_num) (by norm_num)]; norm_num

/-- Ploščina enega trapeza je 12 (pri vsakem zamiku s).
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#kviz-3
besedilo: »Paralelogram meri $(6 + 2) \cdot 3 = 24$, trapez je njegova polovica: $12$.« -/
theorem kviz3 (s : ℝ) : pl (trapez (6 + 2) (6 + 2) 3 s) = (6 + 2) * 3 ∧ ((6 : ℝ) + 2) * 3 = 24 ∧
    pl (trapez 6 2 3 s) = pl (trapez (6 + 2) (6 + 2) 3 s) / 2 ∧ pl (trapez 6 2 3 s) = 12 := by
  obtain ⟨-, h1, h2⟩ := kviz3_paralelogram s
  rw [h2, h1]; norm_num

/-- Trikotnik (0, 0), (4, 1), (1, 3): okvir 4 × 3, kotni trikotniki ob vogalih (4, 0), (4, 3), (0, 3).
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#kviz-4
besedilo: »Okvir $4 \cdot 3 = 12$, kotni trikotniki $2 + 3 + 1{,}5 = 6{,}5$, ploščina $12 - 6{,}5 = 5{,}5$.« -/
theorem kviz4 : pl (okvir 4 3) = 4 * 3 ∧ (4 : ℝ) * 3 = 12 ∧ pl (lik {(4, 0), (0, 0), (4, 1)}) = 2 ∧
    pl (lik {(4, 3), (4, 1), (1, 3)}) = 3 ∧ pl (lik {(0, 3), (1, 3), (0, 0)}) = 1.5 ∧ (2 : ℝ) + 3 + 1.5 = 6.5 ∧
    pl (lik {(0, 0), (4, 1), (1, 3)}) = 12 - 6.5 ∧ (12 : ℝ) - 6.5 = 5.5 := by
  rw [pl_okvir _ _ (by norm_num) (by norm_num)]
  simp only [pl_trik]; norm_num

/-- Pravokotnik 8 × 6, P = (x, 6) kjerkoli na stranici CD: ploščina trikotnika ABP je 24.
trditev: MAT-TEK-OS/ploscine-z-razrezom-in-dopolnjevanjem#kviz-5
besedilo: »$p = \dfrac{8 \cdot 6}{2} = 24\,\text{cm}^2$, ne glede na lego $P$ na $CD$.« -/
theorem kviz5 (x : ℝ) : pl (lik {(0, 0), (8, 0), (x, 6)}) = 8 * 6 / 2 ∧ (8 : ℝ) * 6 / 2 = 24 := by
  rw [pl_trik]; norm_num

end Evklid.Lekcije.MAT_TEK_OS.PloscineZRazrezomInDopolnjevanjem
