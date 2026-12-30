/-
vir: content/lessons/UNI-UMFS-MEH1/tezisce.md
sha256: 562944cabbc31eb458de7b55ef02dffad65f168cbf897901a04c9bd061bad5ef
Model: lik je omejena merljiva množica S ⊂ ℝ × ℝ s ploščino > 0 (`Lik`), `mom i j S` = ∫ xⁱ yʲ dA (Lebesgueova mera), težišče je (`xT`, `yT`) = statični moment / ploščina.
Sestavljeni liki so unije delov, ki se prekrivajo kvečjemu v množici mere 0, luknja je razlika množic. Trikotnik je množica med stranicama (`trik`, dokazano enaka konveksni
ovojnici oglišč), krog `krogS`, polkrog `polk`. Vrtenina `Vrt S` je množica točk ((u, v), z), za katere je (√(u² + v²), z) ∈ S; drugo Pappus-Guldinovo pravilo je dokazano za njeno
prostornino (3-razsežna mera). Pri prvem pravilu je krivulja parametrizirana (x(t), y(t)), odsekoma gladka in prehojena enkrat (le tedaj je `dol` njena dolžina); površina vrtenine je integral dolžine vektorskega produkta tangentnih vektorjev. Točkaste
mase (noga): težišče je točka, glede na katero je vsota momentov 0. Simetrijska os je v izbranem koordinatnem sistemu navpična (x = a) ali vodoravna. Enote so mm (cm, m) in g iz
nalog. »≈« so meje na zapisana mesta; 188,5 · 50,27 = 9475,9 je le do 1 mm³ enako 9475 (točna vrednost 960π² = 9474,8).
Ni v Leanu: stabilnost in podporna ploskev, kapsula zdravila, skakalec v višino, bergla in lakirnica, obrazložitve brez trditve, risba, besedila nalog, enakost integrala vektorskega
produkta z geometrijsko površino ploskve (definicija), stopnja obrata, manjša od polnega obrata.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option linter.unnecessarySeqFocus false

namespace Evklid.Lekcije.UNI_UMFS_MEH1.Tezisce

open Real

/-! ## Orodje: liki v ravnini in njihovi momenti -/
/-- Pravokotnik [a, b] × [c, d] v ravnini (y, z). -/ def prav (a b c d : ℝ) : Set (ℝ × ℝ) := Set.Icc a b ×ˢ Set.Icc c d
/-- Moment lika ∫ yⁱ zʲ dA; i = j = 0 je ploščina. -/ noncomputable def mom (i j : ℕ) (S : Set (ℝ × ℝ)) : ℝ := ∫ p in S, p.1 ^ i * p.2 ^ j
/-- pomozno -/ theorem mom_ploscina (S : Set (ℝ × ℝ)) : mom 0 0 S = MeasureTheory.volume.real S := by
  simp [mom, MeasureTheory.Measure.real]
/-- pomozno -/ theorem mom_prav (i j : ℕ) {a b c d : ℝ} (h1 : a ≤ b) (h2 : c ≤ d) :
    mom i j (prav a b c d) = (b ^ (i + 1) - a ^ (i + 1)) / (i + 1) * ((d ^ (j + 1) - c ^ (j + 1)) / (j + 1)) := by
  rw [mom, prav, MeasureTheory.Measure.volume_eq_prod, MeasureTheory.setIntegral_prod_mul (fun x : ℝ => x ^ i) (fun y : ℝ => y ^ j),
    MeasureTheory.integral_Icc_eq_integral_Ioc, MeasureTheory.integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le h1,
    ← intervalIntegral.integral_of_le h2, integral_pow, integral_pow]
/-- pomozno -/ theorem zv_int {S : Set (ℝ × ℝ)} (hS : Bornology.IsBounded S) {f : ℝ × ℝ → ℝ} (hf : Continuous f) :
    MeasureTheory.IntegrableOn f S := by
  obtain ⟨r, hr⟩ := hS.subset_closedBall 0
  exact (hf.continuousOn.integrableOn_compact (isCompact_closedBall 0 r)).mono_set hr
/-- pomozno -/ theorem prav_omejen (a b c d : ℝ) : Bornology.IsBounded (prav a b c d) := (Metric.isBounded_Icc a b).prod (Metric.isBounded_Icc c d)
/-- pomozno -/ theorem prav_merljiv (a b c d : ℝ) : MeasurableSet (prav a b c d) := measurableSet_Icc.prod measurableSet_Icc
/-- Pravokotnika, ki se stikata kvečjemu na robu, se prekrivata v množici mere 0.
pomozno -/
theorem prav_loceno {a b c d a' b' c' d' : ℝ} (h : b ≤ a' ∨ b' ≤ a ∨ d ≤ c' ∨ d' ≤ c) :
    MeasureTheory.AEDisjoint MeasureTheory.volume (prav a b c d) (prav a' b' c' d') := by
  rw [MeasureTheory.AEDisjoint, prav, prav, Set.prod_inter_prod, MeasureTheory.Measure.volume_eq_prod, MeasureTheory.Measure.prod_prod,
    Set.Icc_inter_Icc, Set.Icc_inter_Icc, Real.volume_Icc, Real.volume_Icc, mul_eq_zero, ENNReal.ofReal_eq_zero, ENNReal.ofReal_eq_zero]
  rcases h with h | h | h | h
  · left; linarith [min_le_left b b', le_max_right a a']
  · left; linarith [min_le_right b b', le_max_left a a']
  · right; linarith [min_le_left d d', le_max_right c c']
  · right; linarith [min_le_right d d', le_max_left c c']
/-- pomozno -/ theorem mom_unija (i j : ℕ) {S U : Set (ℝ × ℝ)} (h : MeasureTheory.AEDisjoint MeasureTheory.volume S U) (hU : MeasurableSet U)
    (bS : Bornology.IsBounded S) (bU : Bornology.IsBounded U) : mom i j (S ∪ U) = mom i j S + mom i j U :=
  MeasureTheory.setIntegral_union₀ h hU.nullMeasurableSet (zv_int bS (by fun_prop)) (zv_int bU (by fun_prop))
/-- Kolobar z notranjim polmerom r in zunanjim R (za r = 0 krog). -/ def kolobar (r R : ℝ) : Set (ℝ × ℝ) := {p | r ^ 2 ≤ p.1 ^ 2 + p.2 ^ 2 ∧ p.1 ^ 2 + p.2 ^ 2 ≤ R ^ 2}
/-- pomozno -/ theorem mom_polarno (i j : ℕ) {S : Set (ℝ × ℝ)} {Θ : Set ℝ} {r R : ℝ} (hS : MeasurableSet S) (hΘ : MeasurableSet Θ) (h0 : 0 ≤ r) (h1 : r ≤ R)
    (h : ∀ ρ > 0, ∀ θ ∈ Set.Ioo (-π) π, (ρ * cos θ, ρ * sin θ) ∈ S ↔ ρ ∈ Set.Icc r R ∧ θ ∈ Θ) :
    mom i j S = (R ^ (i + j + 2) - r ^ (i + j + 2)) / (i + j + 2) * ∫ θ in Set.Ioo (-π) π ∩ Θ, cos θ ^ i * sin θ ^ j := by
  have e1 : ∫ ρ in Set.Ioi 0 ∩ Set.Icc r R, ρ ^ (i + j + 1) = (R ^ (i + j + 2) - r ^ (i + j + 2)) / (i + j + 2) := by
    have : ∫ ρ in Set.Ioi 0 ∩ Set.Icc r R, ρ ^ (i + j + 1) = ∫ ρ in Set.Ioc r R, ρ ^ (i + j + 1) := by
      rcases h0.eq_or_lt with rfl | h0
      · congr 2; ext x; simp only [Set.mem_inter_iff, Set.mem_Ioi, Set.mem_Icc, Set.mem_Ioc]
        exact ⟨fun h => ⟨h.1, h.2.2⟩, fun h => ⟨h.1, h.1.le, h.2⟩⟩
      · rw [Set.inter_eq_right.2 (fun x (hx : x ∈ Set.Icc r R) => Set.mem_Ioi.2 (h0.trans_le hx.1)), MeasureTheory.integral_Icc_eq_integral_Ioc]
    rw [this, ← intervalIntegral.integral_of_le h1, integral_pow]
    push_cast; ring_nf
  rw [← e1, mom, ← MeasureTheory.integral_indicator hS, ← integral_comp_polarCoord_symm,
    ← MeasureTheory.setIntegral_prod_mul (fun ρ : ℝ => ρ ^ (i + j + 1)) (fun θ => cos θ ^ i * sin θ ^ j), ← Set.prod_inter_prod,
    ← MeasureTheory.setIntegral_indicator (measurableSet_Icc.prod hΘ)]
  refine MeasureTheory.setIntegral_congr_fun (measurableSet_Ioi.prod measurableSet_Ioo) fun p hp => ?_
  have := h p.1 hp.1 p.2 hp.2
  by_cases hq : p ∈ Set.Icc r R ×ˢ Θ
  · have h2 : polarCoord.symm p ∈ S := this.2 hq
    simp only [Set.indicator_of_mem h2, Set.indicator_of_mem hq]
    simp only [polarCoord_symm_apply, smul_eq_mul]; ring
  · have h2 : polarCoord.symm p ∉ S := fun k => hq (this.1 k)
    simp only [Set.indicator_of_notMem h2, Set.indicator_of_notMem hq, smul_zero]
/-- pomozno -/ theorem polarno_kv (ρ θ : ℝ) : (ρ * cos θ) ^ 2 + (ρ * sin θ) ^ 2 = ρ ^ 2 := by
  linear_combination ρ ^ 2 * sin_sq_add_cos_sq θ
/-- pomozno -/ theorem kolobar_merljiv (r R : ℝ) : MeasurableSet (kolobar r R) := by
  have h : Measurable fun p : ℝ × ℝ => p.1 ^ 2 + p.2 ^ 2 := by fun_prop
  exact h measurableSet_Icc
/-- pomozno -/ theorem kolobar_omejen (r R : ℝ) : Bornology.IsBounded (kolobar r R) := by
  refine (Metric.isBounded_closedBall (x := (0 : ℝ × ℝ)) (r := |R|)).subset fun p hp => ?_
  have h := hp.2
  rw [mem_closedBall_zero_iff, Prod.norm_def, max_le_iff, Real.norm_eq_abs, Real.norm_eq_abs]
  exact ⟨sq_le_sq.1 (by linarith [sq_nonneg p.2]), sq_le_sq.1 (by linarith [sq_nonneg p.1])⟩
/-- pomozno -/ theorem mom_kolobar (i j : ℕ) {r R : ℝ} (h0 : 0 ≤ r) (h1 : r ≤ R) :
    mom i j (kolobar r R) = (R ^ (i + j + 2) - r ^ (i + j + 2)) / (i + j + 2) * ∫ θ in -π..π, cos θ ^ i * sin θ ^ j := by
  rw [mom_polarno (Θ := Set.univ) i j (kolobar_merljiv r R) MeasurableSet.univ h0 h1, Set.inter_univ,
    ← MeasureTheory.integral_Ioc_eq_integral_Ioo, intervalIntegral.integral_of_le (by linarith [pi_pos])]
  intro ρ hρ θ _
  simp only [kolobar, Set.mem_ofPred_eq, polarno_kv, Set.mem_univ, and_true, Set.mem_Icc]
  rw [pow_le_pow_iff_left₀ h0 hρ.le two_ne_zero, pow_le_pow_iff_left₀ hρ.le (h0.trans h1) two_ne_zero]

/-! ## Težišče, sestavljeni liki, luknje -/
/-- Lik: omejena merljiva množica s pozitivno ploščino. -/
structure Lik (S : Set (ℝ × ℝ)) : Prop where
  merljiv : MeasurableSet S
  omejen : Bornology.IsBounded S
  ploscina : 0 < mom 0 0 S
/-- Koordinati težišča. -/ noncomputable def xT (S : Set (ℝ × ℝ)) : ℝ := mom 1 0 S / mom 0 0 S
@[inherit_doc xT] noncomputable def yT (S : Set (ℝ × ℝ)) : ℝ := mom 0 1 S / mom 0 0 S
/-- pomozno -/ theorem mx {S : Set (ℝ × ℝ)} (h : Lik S) : mom 1 0 S = mom 0 0 S * xT S := (mul_div_cancel₀ _ h.ploscina.ne').symm
/-- pomozno -/ theorem my {S : Set (ℝ × ℝ)} (h : Lik S) : mom 0 1 S = mom 0 0 S * yT S := (mul_div_cancel₀ _ h.ploscina.ne').symm
/-- pomozno -/ theorem prav_lik {a b c d : ℝ} (h1 : a < b) (h2 : c < d) : Lik (prav a b c d) := by
  refine ⟨prav_merljiv _ _ _ _, prav_omejen _ _ _ _, ?_⟩
  rw [mom_prav 0 0 h1.le h2.le]
  have := sub_pos.2 h1
  have := sub_pos.2 h2
  norm_num; positivity
/-- pomozno -/ theorem prav_T {a b c d : ℝ} (h1 : a < b) (h2 : c < d) :
    mom 0 0 (prav a b c d) = (b - a) * (d - c) ∧ xT (prav a b c d) = (a + b) / 2 ∧ yT (prav a b c d) = (c + d) / 2 := by
  have h3 := sub_pos.2 h1
  have h4 := sub_pos.2 h2
  have e : ∀ i j : ℕ, mom i j (prav a b c d) = _ := fun i j => mom_prav i j h1.le h2.le
  simp only [xT, yT, e]
  norm_num
  constructor <;> field_simp <;> ring
/-- pomozno -/ theorem unija_lik {S U : Set (ℝ × ℝ)} (hS : Lik S) (hU : Lik U) (h : MeasureTheory.AEDisjoint MeasureTheory.volume S U) : Lik (S ∪ U) :=
  ⟨hS.merljiv.union hU.merljiv, hS.omejen.union hU.omejen, by
    rw [mom_unija 0 0 h hU.merljiv hS.omejen hU.omejen]; exact add_pos hS.ploscina hU.ploscina⟩
/-- pomozno -/ theorem unija_T {S U : Set (ℝ × ℝ)} (hS : Lik S) (hU : Lik U) (h : MeasureTheory.AEDisjoint MeasureTheory.volume S U) :
    mom 0 0 (S ∪ U) = mom 0 0 S + mom 0 0 U ∧ xT (S ∪ U) = (mom 0 0 S * xT S + mom 0 0 U * xT U) / (mom 0 0 S + mom 0 0 U) ∧
      yT (S ∪ U) = (mom 0 0 S * yT S + mom 0 0 U * yT U) / (mom 0 0 S + mom 0 0 U) := by
  have e := fun i j => mom_unija i j h hU.merljiv hS.omejen hU.omejen
  rw [xT, yT, e, e, e, ← mx hS, ← mx hU, ← my hS, ← my hU]; exact ⟨rfl, rfl, rfl⟩
/-- pomozno -/ theorem mom_luknja (i j : ℕ) {S U : Set (ℝ × ℝ)} (hS : Lik S) (hU : Lik U) (h : U ⊆ S) : mom i j (S \ U) = mom i j S - mom i j U :=
  MeasureTheory.setIntegral_sdiff hU.merljiv (zv_int hS.omejen (by fun_prop)) h
/-- pomozno -/ theorem luknja_lik {S U : Set (ℝ × ℝ)} (hS : Lik S) (hU : Lik U) (h : U ⊆ S) (hA : mom 0 0 U < mom 0 0 S) : Lik (S \ U) :=
  ⟨hS.merljiv.diff hU.merljiv, hS.omejen.subset Set.sdiff_subset, by rw [mom_luknja 0 0 hS hU h]; linarith⟩
/-- pomozno -/ theorem luknja_T {S U : Set (ℝ × ℝ)} (hS : Lik S) (hU : Lik U) (h : U ⊆ S) :
    mom 0 0 (S \ U) = mom 0 0 S - mom 0 0 U ∧ xT (S \ U) = (mom 0 0 S * xT S - mom 0 0 U * xT U) / (mom 0 0 S - mom 0 0 U) ∧
      yT (S \ U) = (mom 0 0 S * yT S - mom 0 0 U * yT U) / (mom 0 0 S - mom 0 0 U) := by
  have e := fun i j => mom_luknja i j hS hU h
  rw [xT, yT, e, e, e, ← mx hS, ← mx hU, ← my hS, ← my hU]; exact ⟨rfl, rfl, rfl⟩
/-- pomozno -/ theorem sestav {ι : Type} [Fintype ι] {S : ι → Set (ℝ × ℝ)} (h : ∀ i, Lik (S i))
    (hd : Pairwise fun i j => MeasureTheory.AEDisjoint MeasureTheory.volume (S i) (S j)) (i j : ℕ) : mom i j (⋃ k, S k) = ∑ k, mom i j (S k) := by
  rw [mom, MeasureTheory.integral_iUnion_ae (fun i => (h i).merljiv.nullMeasurableSet) hd
    (zv_int ((Bornology.isBounded_iUnion).2 fun i => (h i).omejen) (by fun_prop)), tsum_fintype]; rfl

/-! ## Krog, polkrog, trikotnik -/
/-- Krog s središčem (a, c) in polmerom r. -/ def krogS (a c r : ℝ) : Set (ℝ × ℝ) := {p | (p.1 - a) ^ 2 + (p.2 - c) ^ 2 ≤ r ^ 2}
/-- Polkrog s premerom na osi x = 0 (desna polovica kroga). -/ def polk (r : ℝ) : Set (ℝ × ℝ) := {p | 0 ≤ p.1 ∧ p.1 ^ 2 + p.2 ^ 2 ≤ r ^ 2}
/-- Četrtina kroga. -/ def cetrt (r : ℝ) : Set (ℝ × ℝ) := {p | (0 ≤ p.1 ∧ 0 ≤ p.2) ∧ p.1 ^ 2 + p.2 ^ 2 ≤ r ^ 2}
/-- Trikotnik z osnovnico [a, a + b] na osi x, višino h in vrhom, zamaknjenim za t. -/ def trik (a b h t : ℝ) : Set (ℝ × ℝ) := {p | p.2 ∈ Set.Icc 0 h ∧ p.1 ∈ Set.Icc (a + t * (p.2 / h)) (a + t * (p.2 / h) + b * (1 - p.2 / h))}
/-- pomozno -/ theorem krog0 (r : ℝ) : krogS 0 0 r = kolobar 0 r := by
  ext p; simp only [krogS, kolobar, Set.mem_ofPred_eq, sub_zero]
  exact ⟨fun h => ⟨by nlinarith [sq_nonneg p.1, sq_nonneg p.2], h⟩, fun h => h.2⟩
/-- pomozno -/ theorem krog_mom (a c : ℝ) {r : ℝ} (hr : 0 ≤ r) : mom 0 0 (krogS a c r) = π * r ^ 2 ∧ mom 1 0 (krogS a c r) = π * r ^ 2 * a ∧
    mom 0 1 (krogS a c r) = π * r ^ 2 * c := by
  have m := MeasureTheory.measurePreserving_add_right (MeasureTheory.volume : MeasureTheory.Measure (ℝ × ℝ)) (a, c)
  have t : ∀ f : ℝ × ℝ → ℝ, ∫ p in krogS a c r, f p = ∫ p in kolobar 0 r, f (p.1 + a, p.2 + c) := fun f => by
    have := m.setIntegral_preimage_emb (MeasurableEquiv.addRight ((a, c) : ℝ × ℝ)).measurableEmbedding f (krogS a c r)
    rw [← this, ← krog0]
    congr 2
    ext p; simp [krogS]
  have k0 : mom 0 0 (kolobar 0 r) = π * r ^ 2 := by rw [mom_kolobar 0 0 le_rfl hr]; simp; ring
  have k1 : mom 1 0 (kolobar 0 r) = 0 := by rw [mom_kolobar 1 0 le_rfl hr]; simp
  have k2 : mom 0 1 (kolobar 0 r) = 0 := by rw [mom_kolobar 0 1 le_rfl hr]; simp
  have o := kolobar_omejen 0 r
  have e : ∀ s : ℝ, mom 0 0 (kolobar 0 r) * s = ∫ p in kolobar 0 r, s * (p.1 ^ 0 * p.2 ^ 0) := fun s => by
    rw [MeasureTheory.integral_const_mul, mul_comm]; rfl
  refine ⟨?_, ?_, ?_⟩
  · rw [mom, t, ← k0, mom]; simp
  · have h : ∫ p in kolobar 0 r, (p.1 + a) ^ 1 * (p.2 + c) ^ 0 = mom 1 0 (kolobar 0 r) + mom 0 0 (kolobar 0 r) * a := by
      rw [e, mom, ← MeasureTheory.integral_add (zv_int o (by fun_prop)) (zv_int o (by fun_prop))]; congr 1; funext p; ring
    rw [mom, t, ← k0]; exact h.trans (by rw [k1, zero_add])
  · have h : ∫ p in kolobar 0 r, (p.1 + a) ^ 0 * (p.2 + c) ^ 1 = mom 0 1 (kolobar 0 r) + mom 0 0 (kolobar 0 r) * c := by
      rw [e, mom, ← MeasureTheory.integral_add (zv_int o (by fun_prop)) (zv_int o (by fun_prop))]; congr 1; funext p; ring
    rw [mom, t, ← k0]; exact h.trans (by rw [k2, zero_add])
/-- pomozno -/ theorem krog_lik (a c : ℝ) {r : ℝ} (hr : 0 < r) : Lik (krogS a c r) := by
  refine ⟨?_, ?_, by rw [(krog_mom a c hr.le).1]; have := pi_pos; positivity⟩
  · have h : Measurable fun p : ℝ × ℝ => (p.1 - a) ^ 2 + (p.2 - c) ^ 2 := by fun_prop
    exact h measurableSet_Iic
  · refine (Metric.isBounded_closedBall (x := ((a, c) : ℝ × ℝ)) (r := r)).subset fun p hp => ?_
    have h : (p.1 - a) ^ 2 + (p.2 - c) ^ 2 ≤ r ^ 2 := hp
    rw [mem_closedBall_iff_norm, Prod.norm_def, max_le_iff, Real.norm_eq_abs, Real.norm_eq_abs]
    exact ⟨abs_le_of_sq_le_sq (by simp only [Prod.fst_sub]; linarith [sq_nonneg (p.2 - c)]) hr.le,
      abs_le_of_sq_le_sq (by simp only [Prod.snd_sub]; linarith [sq_nonneg (p.1 - a)]) hr.le⟩
/-- pomozno -/ theorem krog_T (a c : ℝ) {r : ℝ} (hr : 0 < r) : mom 0 0 (krogS a c r) = π * r ^ 2 ∧ xT (krogS a c r) = a ∧ yT (krogS a c r) = c := by
  have h := (krog_lik a c hr).ploscina.ne'
  obtain ⟨h0, h1, h2⟩ := krog_mom a c hr.le
  refine ⟨h0, ?_, ?_⟩
  · rw [xT, div_eq_iff h, h1, h0]; ring
  · rw [yT, div_eq_iff h, h2, h0]; ring
/-- pomozno -/ theorem polk_omejen (r : ℝ) : Bornology.IsBounded (polk r) :=
  (kolobar_omejen 0 r).subset fun p hp => ⟨by nlinarith [sq_nonneg p.1, sq_nonneg p.2], hp.2⟩
/-- pomozno -/ theorem polk_merljiv (r : ℝ) : MeasurableSet (polk r) := by
  have h : Measurable fun p : ℝ × ℝ => p.1 ^ 2 + p.2 ^ 2 := by fun_prop
  exact (measurable_fst measurableSet_Ici).inter (h measurableSet_Iic)
/-- pomozno -/ theorem cetrt_omejen (r : ℝ) : Bornology.IsBounded (cetrt r) := (polk_omejen r).subset fun _ hp => ⟨hp.1.1, hp.2⟩
/-- pomozno -/ theorem cetrt_merljiv (r : ℝ) : MeasurableSet (cetrt r) := by
  have h : Measurable fun p : ℝ × ℝ => p.1 ^ 2 + p.2 ^ 2 := by fun_prop
  exact ((measurable_fst measurableSet_Ici).inter (measurable_snd measurableSet_Ici)).inter (h measurableSet_Iic)
/-- pomozno -/ theorem lok {a b : ℝ} (h1 : -π < a) (h2 : b < π) (h : a ≤ b) (f : ℝ → ℝ) : ∫ θ in Set.Ioo (-π) π ∩ Set.Icc a b, f θ = ∫ θ in a..b, f θ := by
  rw [Set.inter_eq_right.2 (fun x (hx : x ∈ Set.Icc a b) => Set.mem_Ioo.2 ⟨h1.trans_le hx.1, hx.2.trans_lt h2⟩),
    MeasureTheory.integral_Icc_eq_integral_Ioc, intervalIntegral.integral_of_le h]
/-- pomozno -/ theorem mom_polk (i j : ℕ) {r : ℝ} (hr : 0 ≤ r) :
    mom i j (polk r) = r ^ (i + j + 2) / (i + j + 2) * ∫ θ in -(π / 2)..π / 2, cos θ ^ i * sin θ ^ j := by
  have hp := pi_pos
  rw [mom_polarno (Θ := Set.Icc (-(π / 2)) (π / 2)) i j (polk_merljiv r) measurableSet_Icc le_rfl hr,
    lok (by linarith) (by linarith) (by linarith)]
  · simp
  · intro ρ hρ θ hθ
    simp only [polk, Set.mem_ofPred_eq, polarno_kv, Set.mem_Icc]
    rw [pow_le_pow_iff_left₀ hρ.le hr two_ne_zero, mul_nonneg_iff_of_pos_left hρ]
    constructor
    · rintro ⟨h1, h2⟩
      refine ⟨⟨hρ.le, h2⟩, ?_, ?_⟩
      · by_contra k
        have := cos_neg_of_pi_div_two_lt_of_lt (x := -θ) (by linarith) (by linarith [hθ.1])
        rw [cos_neg] at this; linarith
      · by_contra k
        have := cos_neg_of_pi_div_two_lt_of_lt (x := θ) (by linarith) (by linarith [hθ.2])
        linarith
    · rintro ⟨h1, h2⟩; exact ⟨cos_nonneg_of_mem_Icc h2, h1.2⟩
/-- pomozno -/ theorem mom_cetrt (i j : ℕ) {r : ℝ} (hr : 0 ≤ r) : mom i j (cetrt r) = r ^ (i + j + 2) / (i + j + 2) * ∫ θ in 0..π / 2, cos θ ^ i * sin θ ^ j := by
  have hp := pi_pos
  rw [mom_polarno (Θ := Set.Icc 0 (π / 2)) i j (cetrt_merljiv r) measurableSet_Icc le_rfl hr, lok (by linarith) (by linarith) (by linarith)]
  · simp
  · intro ρ hρ θ hθ
    simp only [cetrt, Set.mem_ofPred_eq, polarno_kv, Set.mem_Icc]
    rw [pow_le_pow_iff_left₀ hρ.le hr two_ne_zero, mul_nonneg_iff_of_pos_left hρ, mul_nonneg_iff_of_pos_left hρ]
    constructor
    · rintro ⟨⟨h1, h2⟩, h3⟩
      refine ⟨⟨hρ.le, h3⟩, ?_, ?_⟩
      · by_contra k
        linarith [sin_neg_of_neg_of_neg_pi_lt (x := θ) (by linarith) hθ.1]
      · by_contra k
        linarith [cos_neg_of_pi_div_two_lt_of_lt (x := θ) (by linarith) (by linarith [hθ.2])]
    · rintro ⟨h1, h2⟩
      exact ⟨⟨cos_nonneg_of_mem_Icc ⟨by linarith [h2.1], h2.2⟩, sin_nonneg_of_nonneg_of_le_pi h2.1 (by linarith [h2.2])⟩, h1.2⟩
/-- pomozno -/ theorem polk_T {r : ℝ} (hr : 0 < r) : Lik (polk r) ∧ mom 0 0 (polk r) = π * r ^ 2 / 2 ∧ mom 1 0 (polk r) = 2 * r ^ 3 / 3 ∧
    xT (polk r) = 4 * r / (3 * π) := by
  have hp := pi_pos
  have h0 : mom 0 0 (polk r) = π * r ^ 2 / 2 := by rw [mom_polk 0 0 hr.le]; simp; ring
  have h1 : mom 1 0 (polk r) = 2 * r ^ 3 / 3 := by rw [mom_polk 1 0 hr.le]; simp; ring
  refine ⟨⟨polk_merljiv r, polk_omejen r, by rw [h0]; positivity⟩, h0, h1, ?_⟩
  rw [xT, h0, h1]; field_simp; ring
/-- pomozno -/ theorem polk12 : Lik (polk 12) ∧ ∀ p ∈ polk 12, 0 ≤ p.1 := ⟨(polk_T (by norm_num)).1, fun _ hp => hp.1⟩
/-- pomozno -/ theorem cetrt_I {r : ℝ} (hr : 0 < r) : mom 1 0 (cetrt r) = r ^ 3 / 3 ∧ mom 1 1 (cetrt r) = r ^ 4 / 8 := by
  constructor
  · rw [mom_cetrt 1 0 hr.le]; simp; ring
  · rw [mom_cetrt 1 1 hr.le]
    have : ∫ θ in (0 : ℝ)..π / 2, cos θ ^ 1 * sin θ ^ 1 = 1 / 2 := by
      simp only [pow_one, mul_comm (cos _)]
      rw [integral_sin_mul_cos₁]; simp
    rw [this]; norm_num; ring
/-- pomozno -/ theorem trik_merljiv (a b h t : ℝ) : MeasurableSet (trik a b h t) := by
  have h1 : Measurable fun p : ℝ × ℝ => p.1 - (a + t * (p.2 / h)) := by fun_prop
  have h2 : Measurable fun p : ℝ × ℝ => p.1 - (a + t * (p.2 / h) + b * (1 - p.2 / h)) := by fun_prop
  have : trik a b h t = Prod.snd ⁻¹' Set.Icc 0 h ∩ ((fun p : ℝ × ℝ => p.1 - (a + t * (p.2 / h))) ⁻¹' Set.Ici 0 ∩
      (fun p : ℝ × ℝ => p.1 - (a + t * (p.2 / h) + b * (1 - p.2 / h))) ⁻¹' Set.Iic 0) := by
    ext p; simp [trik]
  rw [this]
  exact (measurable_snd measurableSet_Icc).inter ((h1 measurableSet_Ici).inter (h2 measurableSet_Iic))
/-- Oglišča ovojnice so (a, 0), (a + b, 0), (a + t, h).
pomozno -/
theorem trik_ovojnica (a : ℝ) {b h : ℝ} (t : ℝ) (hb : 0 < b) (hh : 0 < h) :
    convexHull ℝ {((a, 0) : ℝ × ℝ), (a + b, 0), (a + t, h)} = trik a b h t := by
  apply Set.Subset.antisymm
  · refine convexHull_min ?_ ?_
    · rintro p (rfl | rfl | rfl)
      · exact ⟨⟨le_rfl, hh.le⟩, by simp; exact hb.le⟩
      · exact ⟨⟨le_rfl, hh.le⟩, by simp; exact hb.le⟩
      · exact ⟨⟨hh.le, le_rfl⟩, by simp [hh.ne']⟩
    · intro p hp q hq u v hu hv huv
      obtain ⟨⟨h1, h2⟩, h3, h4⟩ := hp
      obtain ⟨⟨k1, k2⟩, k3, k4⟩ := hq
      have e : ∀ x y : ℝ, (u * x + v * y) / h = u * (x / h) + v * (y / h) := fun x y => by ring
      have ea : u * a + v * a = a := by rw [← add_mul, huv, one_mul]
      have eb : u * b + v * b = b := by rw [← add_mul, huv, one_mul]
      refine ⟨⟨by simp only [Prod.snd_add, Prod.smul_snd, smul_eq_mul]; positivity, ?_⟩, ?_, ?_⟩ <;>
        simp only [Prod.snd_add, Prod.smul_snd, Prod.fst_add, Prod.smul_fst, smul_eq_mul, e]
      · nlinarith
      · linarith [mul_le_mul_of_nonneg_left h3 hu, mul_le_mul_of_nonneg_left k3 hv]
      · linarith [mul_le_mul_of_nonneg_left h4 hu, mul_le_mul_of_nonneg_left k4 hv]
  · rintro ⟨x, y⟩ ⟨⟨h1, h2⟩, h3, h4⟩
    simp only [] at h1 h2 h3 h4
    have c := convex_convexHull ℝ {((a, 0) : ℝ × ℝ), (a + b, 0), (a + t, h)}
    have m : ∀ i : Fin 3, (![((a, 0) : ℝ × ℝ), (a + b, 0), (a + t, h)] i) ∈ convexHull ℝ {((a, 0) : ℝ × ℝ), (a + b, 0), (a + t, h)} := by
      intro i; apply subset_convexHull; fin_cases i <;> simp
    have hb1 : 0 ≤ (x - a - t * (y / h)) / b := div_nonneg (by linarith) hb.le
    have hb2 : (x - a - t * (y / h)) / b ≤ 1 - y / h := by rw [div_le_iff₀ hb]; linarith
    have hy : 0 ≤ y / h := div_nonneg h1 hh.le
    have := c.sum_mem (t := Finset.univ) (w := ![1 - y / h - (x - a - t * (y / h)) / b, (x - a - t * (y / h)) / b, y / h])
      (z := ![((a, 0) : ℝ × ℝ), (a + b, 0), (a + t, h)]) (by intro i _; fin_cases i <;> simp <;> linarith)
      (by simp [Fin.sum_univ_three]) (fun i _ => m i)
    convert this using 1
    simp only [Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Matrix.cons_val,
      Prod.smul_mk, Prod.mk_add_mk, smul_eq_mul, Prod.mk.injEq]
    constructor
    · field_simp; ring
    · field_simp; ring
/-- pomozno -/ theorem trik_omejen (a : ℝ) {b h : ℝ} (t : ℝ) (hb : 0 < b) (hh : 0 < h) : Bornology.IsBounded (trik a b h t) := by
  rw [← trik_ovojnica a t hb hh, isBounded_convexHull]
  exact ((Set.finite_singleton _).insert _ |>.insert _).isBounded
/-- pomozno -/ theorem mom_trik (i j : ℕ) (a : ℝ) {b h : ℝ} (t : ℝ) (hb : 0 < b) (hh : 0 < h) : mom i j (trik a b h t) =
    ∫ y in 0..h, (∫ x in (a + t * (y / h))..(a + t * (y / h) + b * (1 - y / h)), x ^ i) * y ^ j := by
  have hi : MeasureTheory.Integrable ((trik a b h t).indicator fun p : ℝ × ℝ => p.1 ^ i * p.2 ^ j) :=
    (zv_int (trik_omejen a t hb hh) (by fun_prop)).integrable_indicator (trik_merljiv a b h t)
  rw [mom, ← MeasureTheory.integral_indicator (trik_merljiv a b h t)]
  rw [MeasureTheory.Measure.volume_eq_prod] at hi ⊢
  rw [MeasureTheory.integral_prod_symm _ hi, intervalIntegral.integral_of_le hh.le, ← MeasureTheory.integral_Icc_eq_integral_Ioc,
    ← MeasureTheory.integral_indicator measurableSet_Icc]
  congr 1; funext y
  by_cases hy : y ∈ Set.Icc 0 h
  · have h1 : 0 ≤ 1 - y / h := sub_nonneg.2 ((div_le_one hh).2 hy.2)
    rw [Set.indicator_of_mem hy, intervalIntegral.integral_of_le (by nlinarith), ← MeasureTheory.integral_Icc_eq_integral_Ioc,
      ← MeasureTheory.integral_mul_const, ← MeasureTheory.integral_indicator measurableSet_Icc]
    congr 1; funext x
    by_cases hx : x ∈ Set.Icc (a + t * (y / h)) (a + t * (y / h) + b * (1 - y / h))
    · rw [Set.indicator_of_mem hx, Set.indicator_of_mem (show (x, y) ∈ trik a b h t from ⟨hy, hx⟩)]
    · rw [Set.indicator_of_notMem hx, Set.indicator_of_notMem (show (x, y) ∉ trik a b h t from fun k => hx k.2)]
  · rw [Set.indicator_of_notMem hy]
    have : (fun x => (trik a b h t).indicator (fun p : ℝ × ℝ => p.1 ^ i * p.2 ^ j) (x, y)) = 0 := by
      funext x; exact Set.indicator_of_notMem (show (x, y) ∉ trik a b h t from fun k => hy k.1) _
    rw [this]; simp
/-- pomozno -/ theorem poly3 (A B C D h : ℝ) : ∫ y in 0..h, (A + B * y + C * y ^ 2 + D * y ^ 3) = A * h + B * h ^ 2 / 2 + C * h ^ 3 / 3 + D * h ^ 4 / 4 := by
  rw [intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _) (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _) (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _) (Continuous.intervalIntegrable (by fun_prop) _ _)]
  have e : ∫ y in 0..h, B * y = B * h ^ 2 / 2 := by rw [intervalIntegral.integral_const_mul, integral_id]; ring
  simp only [e, intervalIntegral.integral_const_mul, integral_pow, intervalIntegral.integral_const, smul_eq_mul]
  norm_num; ring
/-- pomozno -/ theorem trik_T (a : ℝ) {b h : ℝ} (t : ℝ) (hb : 0 < b) (hh : 0 < h) : Lik (trik a b h t) ∧ mom 0 0 (trik a b h t) = b * h / 2 ∧
    mom 0 1 (trik a b h t) = b * h ^ 2 / 6 ∧ xT (trik a b h t) = a + (b + t) / 3 ∧ yT (trik a b h t) = h / 3 := by
  have h0 : mom 0 0 (trik a b h t) = b * h / 2 := by
    rw [mom_trik 0 0 a t hb hh]
    simp only [pow_zero, intervalIntegral.integral_const, smul_eq_mul, mul_one]
    have := poly3 b (-(b / h)) 0 0 h
    rw [show b * h / 2 = b * h + -(b / h) * h ^ 2 / 2 + 0 * h ^ 3 / 3 + 0 * h ^ 4 / 4 by field_simp; ring, ← this]
    congr 1; funext y; ring
  have h1 : mom 0 1 (trik a b h t) = b * h ^ 2 / 6 := by
    rw [mom_trik 0 1 a t hb hh]
    simp only [pow_zero, pow_one, intervalIntegral.integral_const, smul_eq_mul, mul_one]
    have := poly3 0 b (-(b / h)) 0 h
    rw [show b * h ^ 2 / 6 = 0 * h + b * h ^ 2 / 2 + -(b / h) * h ^ 3 / 3 + 0 * h ^ 4 / 4 by field_simp; ring, ← this]
    congr 1; funext y; ring
  have h2 : mom 1 0 (trik a b h t) = b * h / 2 * (a + (b + t) / 3) := by
    rw [mom_trik 1 0 a t hb hh]
    simp only [pow_zero, pow_one, integral_id, smul_eq_mul, mul_one]
    have := poly3 (b * a + b ^ 2 / 2) ((t * b - a * b - b ^ 2) / h) ((b ^ 2 / 2 - t * b) / h ^ 2) 0 h
    rw [show b * h / 2 * (a + (b + t) / 3) = (b * a + b ^ 2 / 2) * h + ((t * b - a * b - b ^ 2) / h) * h ^ 2 / 2 +
      ((b ^ 2 / 2 - t * b) / h ^ 2) * h ^ 3 / 3 + 0 * h ^ 4 / 4 by field_simp; ring, ← this]
    congr 1; funext y; ring
  have l : Lik (trik a b h t) := ⟨trik_merljiv a b h t, trik_omejen a t hb hh, by rw [h0]; positivity⟩
  refine ⟨l, h0, h1, ?_, ?_⟩
  · rw [xT, h0, h2]; field_simp
  · rw [yT, h0, h1]; field_simp; norm_num

/-! ## Vrtenine -/
/-- Telo, ki nastane, ko lik S v polravnini (razdalja od osi, lega vzdolž osi) zavrtimo za poln obrat. -/ def Vrt (S : Set (ℝ × ℝ)) : Set ((ℝ × ℝ) × ℝ) := {q | (√(q.1.1 ^ 2 + q.1.2 ^ 2), q.2) ∈ S}
/-- Prostornina telesa in višina njegovega težišča vzdolž osi. -/ noncomputable def pros (B : Set ((ℝ × ℝ) × ℝ)) : ℝ := MeasureTheory.volume.real B
@[inherit_doc pros] noncomputable def zTt (B : Set ((ℝ × ℝ) × ℝ)) : ℝ := (∫ q in B, q.2) / pros B
/-- pomozno -/ theorem vrt_merljiv {S : Set (ℝ × ℝ)} (h : MeasurableSet S) : MeasurableSet (Vrt S) := by
  have k : Measurable fun q : (ℝ × ℝ) × ℝ => (√(q.1.1 ^ 2 + q.1.2 ^ 2), q.2) := by fun_prop
  exact k h
/-- pomozno -/ theorem vrt_omejen {S : Set (ℝ × ℝ)} (h : Bornology.IsBounded S) : ∃ r, Vrt S ⊆ Metric.closedBall 0 r := by
  obtain ⟨r, hr⟩ := h.subset_closedBall 0
  refine ⟨r, fun q hq => ?_⟩
  have := hr hq
  rw [mem_closedBall_zero_iff, Prod.norm_def, max_le_iff, Real.norm_eq_abs, Real.norm_eq_abs, abs_of_nonneg (Real.sqrt_nonneg _)] at this
  rw [mem_closedBall_zero_iff, Prod.norm_def, Prod.norm_def, max_le_iff, max_le_iff, Real.norm_eq_abs, Real.norm_eq_abs, Real.norm_eq_abs]
  exact ⟨⟨(Real.abs_le_sqrt (by linarith [sq_nonneg q.1.2])).trans this.1, (Real.abs_le_sqrt (by linarith [sq_nonneg q.1.1])).trans this.1⟩, this.2⟩
/-- pomozno -/ theorem vrt {S : Set (ℝ × ℝ)} (hm : MeasurableSet S) (hb : Bornology.IsBounded S) (h0 : ∀ p ∈ S, 0 ≤ p.1) (k : ℕ) :
    ∫ q in Vrt S, q.2 ^ k = 2 * π * mom 1 k S := by
  have hi : MeasureTheory.Integrable ((Vrt S).indicator fun q : (ℝ × ℝ) × ℝ => q.2 ^ k) := by
    obtain ⟨r, hr⟩ := vrt_omejen hb
    have c : Continuous fun q : (ℝ × ℝ) × ℝ => q.2 ^ k := by fun_prop
    exact ((c.continuousOn.integrableOn_compact (isCompact_closedBall 0 r)).mono_set hr).integrable_indicator (vrt_merljiv hm)
  have hi2 : MeasureTheory.Integrable (S.indicator fun p : ℝ × ℝ => p.1 ^ 1 * p.2 ^ k) := (zv_int hb (by fun_prop)).integrable_indicator hm
  rw [mom, ← MeasureTheory.integral_indicator (vrt_merljiv hm), ← MeasureTheory.integral_indicator hm]
  rw [MeasureTheory.Measure.volume_eq_prod] at hi hi2 ⊢
  rw [MeasureTheory.integral_prod_symm _ hi, MeasureTheory.Measure.volume_eq_prod ℝ ℝ, MeasureTheory.integral_prod_symm _ hi2,
    ← MeasureTheory.integral_const_mul]
  congr 1; funext z
  rw [← MeasureTheory.Measure.volume_eq_prod, ← integral_comp_polarCoord_symm]
  have e1 : ∀ p ∈ polarCoord.target, p.1 • (Vrt S).indicator (fun q : (ℝ × ℝ) × ℝ => q.2 ^ k) (polarCoord.symm p, z) =
      S.indicator (fun p : ℝ × ℝ => p.1 ^ 1 * p.2 ^ k) (p.1, z) * 1 := by
    intro p hp
    have hp1 : 0 < p.1 := hp.1
    have s : √((polarCoord.symm p).1 ^ 2 + (polarCoord.symm p).2 ^ 2) = p.1 := by
      simp only [polarCoord_symm_apply]; rw [polarno_kv, Real.sqrt_sq hp1.le]
    by_cases hz : (p.1, z) ∈ S
    · rw [Set.indicator_of_mem hz, Set.indicator_of_mem (show (polarCoord.symm p, z) ∈ Vrt S by simp only [Vrt, Set.mem_ofPred_eq, s]; exact hz)]
      simp
    · rw [Set.indicator_of_notMem hz, Set.indicator_of_notMem (show (polarCoord.symm p, z) ∉ Vrt S by simp only [Vrt, Set.mem_ofPred_eq, s]; exact hz)]
      simp
  rw [MeasureTheory.setIntegral_congr_fun polarCoord.open_target.measurableSet e1, polarCoord_target, MeasureTheory.Measure.volume_eq_prod,
    MeasureTheory.setIntegral_prod_mul (fun ρ : ℝ => S.indicator (fun p : ℝ × ℝ => p.1 ^ 1 * p.2 ^ k) (ρ, z)) (fun _ => (1 : ℝ)),
    MeasureTheory.setIntegral_eq_integral_of_forall_compl_eq_zero, mul_comm]
  · congr 1
    rw [← MeasureTheory.integral_Ioc_eq_integral_Ioo, ← intervalIntegral.integral_of_le (by linarith [pi_pos])]
    simp; ring
  · intro ρ hρ
    have hρ' : ρ ≤ 0 := not_lt.1 hρ
    by_cases hz : (ρ, z) ∈ S
    · have : ρ = 0 := le_antisymm hρ' (h0 _ hz)
      rw [Set.indicator_of_mem hz, this]; simp
    · exact Set.indicator_of_notMem hz _
/-- pomozno -/ theorem guldin {S : Set (ℝ × ℝ)} (h : Lik S) (h0 : ∀ p ∈ S, 0 ≤ p.1) : pros (Vrt S) = 2 * π * xT S * mom 0 0 S := by
  have := vrt h.merljiv h.omejen h0 0
  rw [mul_assoc, mul_comm (xT S), ← mx h, ← this, pros]; simp [MeasureTheory.Measure.real]
/-- pomozno -/ theorem vrt_z {S : Set (ℝ × ℝ)} (hm : MeasurableSet S) (hb : Bornology.IsBounded S) (h0 : ∀ p ∈ S, 0 ≤ p.1) : zTt (Vrt S) = mom 1 1 S / mom 1 0 S := by
  have h1 := vrt hm hb h0 1
  have h2 := vrt hm hb h0 0
  simp only [pow_one] at h1
  rw [zTt, h1, pros, show MeasureTheory.volume.real (Vrt S) = 2 * π * mom 1 0 S by rw [← h2]; simp [MeasureTheory.Measure.real],
    mul_div_mul_left _ _ (by have := pi_pos; positivity)]
/-- Dolžina krivulje (x(t), y(t)), a ≤ t ≤ b, in razdalja njenega težišča od osi x = 0. -/ noncomputable def dol (x y : ℝ → ℝ) (a b : ℝ) : ℝ := ∫ t in a..b, √(deriv x t ^ 2 + deriv y t ^ 2)
@[inherit_doc dol] noncomputable def kT (x y : ℝ → ℝ) (a b : ℝ) : ℝ := (∫ t in a..b, x t * √(deriv x t ^ 2 + deriv y t ^ 2)) / dol x y a b
/-- Površina vrtenine Φ(t, φ) = (x cos φ, x sin φ, y): integral dolžine vektorskega produkta Φ_t × Φ_φ. -/ noncomputable def pov (x y : ℝ → ℝ) (a b : ℝ) : ℝ := ∫ t in a..b, ∫ φ in 0..2 * π,
  √(crossProduct ![deriv x t * cos φ, deriv x t * sin φ, deriv y t] ![-x t * sin φ, x t * cos φ, 0] ⬝ᵥ
    crossProduct ![deriv x t * cos φ, deriv x t * sin φ, deriv y t] ![-x t * sin φ, x t * cos φ, 0])
/-- pomozno -/ theorem pov_trakovi (x y : ℝ → ℝ) {a b : ℝ} (hab : a ≤ b) (h0 : ∀ t ∈ Set.Icc a b, 0 ≤ x t) :
    pov x y a b = ∫ t in a..b, 2 * π * (x t * √(deriv x t ^ 2 + deriv y t ^ 2)) := by
  refine intervalIntegral.integral_congr fun t ht => ?_
  rw [Set.uIcc_of_le hab] at ht
  have : ∀ φ, √(crossProduct ![deriv x t * cos φ, deriv x t * sin φ, deriv y t] ![-x t * sin φ, x t * cos φ, 0] ⬝ᵥ
    crossProduct ![deriv x t * cos φ, deriv x t * sin φ, deriv y t] ![-x t * sin φ, x t * cos φ, 0]) = x t * √(deriv x t ^ 2 + deriv y t ^ 2) := by
    intro φ
    rw [← Real.sqrt_sq (h0 t ht), ← Real.sqrt_mul (sq_nonneg _), Real.sqrt_sq (h0 t ht)]
    congr 1
    simp only [cross_apply, dotProduct, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val,
      Matrix.head_cons, Matrix.tail_cons]
    have k := sin_sq_add_cos_sq φ
    linear_combination (x t ^ 2 * deriv y t ^ 2 + x t ^ 2 * deriv x t ^ 2 * (sin φ ^ 2 + cos φ ^ 2 + 1)) * k
  simp only [this, intervalIntegral.integral_const, smul_eq_mul, sub_zero]
/-- pomozno -/ theorem guldin1 (x y : ℝ → ℝ) {a b : ℝ} (hab : a ≤ b) (h0 : ∀ t ∈ Set.Icc a b, 0 ≤ x t) (hs : dol x y a b ≠ 0) :
    pov x y a b = 2 * π * kT x y a b * dol x y a b := by
  rw [pov_trakovi x y hab h0, intervalIntegral.integral_const_mul, kT, mul_assoc (2 * π), div_mul_cancel₀ _ hs]
/-- pomozno -/ theorem kroznica (R : ℝ) {r : ℝ} (hr : 0 < r) : dol (fun t => R + r * cos t) (fun t => r * sin t) 0 (2 * π) = 2 * π * r ∧
    kT (fun t => R + r * cos t) (fun t => r * sin t) 0 (2 * π) = R := by
  have e : ∀ t, √(deriv (fun t => R + r * cos t) t ^ 2 + deriv (fun t => r * sin t) t ^ 2) = r := fun t => by
    rw [(((hasDerivAt_cos t).const_mul r).const_add R).deriv, ((hasDerivAt_sin t).const_mul r).deriv,
      show (r * -sin t) ^ 2 + (r * cos t) ^ 2 = r ^ 2 by linear_combination r ^ 2 * sin_sq_add_cos_sq t, Real.sqrt_sq hr.le]
  have d : dol (fun t => R + r * cos t) (fun t => r * sin t) 0 (2 * π) = 2 * π * r := by simp only [dol, e]; simp
  have hp := pi_pos
  refine ⟨d, ?_⟩
  rw [kT, d]; simp only [e]
  rw [intervalIntegral.integral_mul_const, intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
    (Continuous.intervalIntegrable (by fun_prop) _ _), intervalIntegral.integral_const_mul, integral_cos]
  simp; field_simp
/-- Točkaste mase na premici: x je težišče, če je vsota momentov okoli njega 0. -/ def TezM {n : ℕ} (m x : Fin n → ℝ) (c : ℝ) : Prop := ∑ i, m i * (x i - c) = 0
/-- pomozno -/ theorem tezM {n : ℕ} (m x : Fin n → ℝ) (c : ℝ) (hm : ∑ i, m i ≠ 0) : TezM m x c ↔ c = (∑ i, m i * x i) / ∑ i, m i := by
  rw [TezM, eq_div_iff hm]
  simp only [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul]
  constructor <;> intro h <;> linarith
/-- pomozno -/ theorem pi_meji : 3.141592 < π ∧ π < 3.141593 := ⟨pi_gt_d6, pi_lt_d6⟩
/-- pomozno -/ theorem pi2 : 9.8696 < π ^ 2 ∧ π ^ 2 < 9.86961 := by constructor <;> nlinarith [pi_meji.1, pi_meji.2]

/-! ## Razlaga -/
/-- Spodnji in navpični krak L-lika ter L-lik. -/ def kr1 : Set (ℝ × ℝ) := prav 0 60 0 10
@[inherit_doc kr1] def kr2 : Set (ℝ × ℝ) := prav 0 10 10 50
@[inherit_doc kr1] def El : Set (ℝ × ℝ) := kr1 ∪ kr2
/-- pomozno -/ theorem el : Lik kr1 ∧ Lik kr2 ∧ MeasureTheory.AEDisjoint MeasureTheory.volume kr1 kr2 :=
  ⟨prav_lik (by norm_num) (by norm_num), prav_lik (by norm_num) (by norm_num), prav_loceno (by norm_num)⟩
/-- pomozno -/ theorem kr_T : (mom 0 0 kr1 = 600 ∧ xT kr1 = 30 ∧ yT kr1 = 5) ∧ mom 0 0 kr2 = 400 ∧ xT kr2 = 5 ∧ yT kr2 = 30 := by
  have a := prav_T (a := 0) (b := 60) (c := 0) (d := 10) (by norm_num) (by norm_num)
  have b := prav_T (a := 0) (b := 10) (c := 10) (d := 50) (by norm_num) (by norm_num)
  rw [kr1, kr2, a.1, a.2.1, a.2.2, b.1, b.2.1, b.2.2]; norm_num
/-- pomozno -/ theorem el_T : mom 0 0 El = 1000 ∧ xT El = 20 ∧ yT El = 15 := by
  have := unija_T el.1 el.2.1 el.2.2
  obtain ⟨⟨a, b, c⟩, a', b', c'⟩ := kr_T
  rw [a, b, c, a', b', c'] at this
  rw [El, this.1, this.2.1, this.2.2]; norm_num
/-- Sredina obrisa (30, 25) ne leži v L-liku; do krakov (desni rob x = 10, zgornji rob y = 10) je 20 in 15.
trditev: UNI-UMFS-MEH1/tezisce#praznina
besedilo: »Ta točka leži globoko v praznem kotu, $20\,\text{mm}$ desno od navpičnega in $15\,\text{mm}$ nad vodoravnim krakom.« -/
theorem praznina : ((30, 25) : ℝ × ℝ) ∉ El ∧ (30 - 10 : ℝ) = 20 ∧ (∀ p ∈ kr2, p.1 ≤ 10) ∧ (25 - 10 : ℝ) = 15 ∧ ∀ p ∈ kr1, p.2 ≤ 10 := by
  refine ⟨?_, by norm_num, fun p hp => hp.1.2, by norm_num, fun p hp => hp.2.2⟩
  rintro (h | h)
  · exact absurd h.2.2 (by norm_num)
  · exact absurd h.1.2 (by norm_num)
example := praznina.2.2.1 (5, 20) ⟨⟨by norm_num, by norm_num⟩, ⟨by norm_num, by norm_num⟩⟩
example := praznina.2.2.2.2 (5, 5) ⟨⟨by norm_num, by norm_num⟩, ⟨by norm_num, by norm_num⟩⟩
/-- Težišče je nižje (proti vodoravnemu kraku) in bolj levo (proti vogalu) od sredine obrisa.
trditev: UNI-UMFS-MEH1/tezisce#proti-kraku
besedilo: »Proti vodoravnemu kraku in proti vogalu, kjer se kraka stikata.« -/
theorem proti_kraku : yT El < 25 ∧ xT El < 30 := by rw [el_T.2.1, el_T.2.2]; norm_num
/-- Preglednica, spodnji krak.
trditev: UNI-UMFS-MEH1/tezisce#tabela-spodnji
besedilo: »| spodnji krak $60 \times 10$ | 600 | 30 | 5 |« -/
theorem tabela_spodnji : mom 0 0 kr1 = 600 ∧ xT kr1 = 30 ∧ yT kr1 = 5 := kr_T.1
/-- Preglednica, navpični krak.
trditev: UNI-UMFS-MEH1/tezisce#tabela-navpicni
besedilo: »| navpični krak $10 \times 40$ | 400 | 5 | 30 |« -/
theorem tabela_navpicni : mom 0 0 kr2 = 400 ∧ xT kr2 = 5 ∧ yT kr2 = 30 := kr_T.2
/-- Težišče pravokotnika [a, b] × [c, d].
trditev: UNI-UMFS-MEH1/tezisce#pravokotnik
besedilo: »Težišče vsakega pravokotnika je v njegovem središču.« -/
theorem pravokotnik {a b c d : ℝ} (h1 : a < b) (h2 : c < d) : (xT (prav a b c d), yT (prav a b c d)) = ((a + b) / 2, (c + d) / 2) := by
  rw [(prav_T h1 h2).2.1, (prav_T h1 h2).2.2]
example := pravokotnik (a := 0) (b := 60) (c := 0) (d := 10) (by norm_num) (by norm_num)
/-- pomozno -/ theorem sestavljen {ι : Type} [Fintype ι] {S : ι → Set (ℝ × ℝ)} (h : ∀ i, Lik (S i))
    (hd : Pairwise fun i j => MeasureTheory.AEDisjoint MeasureTheory.volume (S i) (S j)) :
    xT (⋃ i, S i) = (∑ i, mom 0 0 (S i) * xT (S i)) / ∑ i, mom 0 0 (S i) ∧ yT (⋃ i, S i) = (∑ i, mom 0 0 (S i) * yT (S i)) / ∑ i, mom 0 0 (S i) := by
  rw [xT, yT, sestav h hd, sestav h hd, sestav h hd]
  exact ⟨by rw [Finset.sum_congr rfl fun i _ => mx (h i)], by rw [Finset.sum_congr rfl fun i _ => my (h i)]⟩
/-- pomozno -/ theorem zgled : (∀ i : Fin 2, Lik (![kr1, kr2] i)) ∧
    Pairwise fun i j : Fin 2 => MeasureTheory.AEDisjoint MeasureTheory.volume (![kr1, kr2] i) (![kr1, kr2] j) := by
  constructor
  · intro i; fin_cases i; exacts [el.1, el.2.1]
  · intro i j hij; fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | exact el.2.2 | exact el.2.2.symm
/-- Težišče sestavljenega lika (deli se kvečjemu dotikajo): x.
trditev: UNI-UMFS-MEH1/tezisce#x-sestavljen
besedilo: »$$x_T = \frac{\sum A_i x_i}{\sum A_i}$$« -/
theorem x_sestavljen {ι : Type} [Fintype ι] {S : ι → Set (ℝ × ℝ)} (h : ∀ i, Lik (S i))
    (hd : Pairwise fun i j => MeasureTheory.AEDisjoint MeasureTheory.volume (S i) (S j)) :
    xT (⋃ i, S i) = (∑ i, mom 0 0 (S i) * xT (S i)) / ∑ i, mom 0 0 (S i) := (sestavljen h hd).1
example := x_sestavljen (S := ![kr1, kr2]) zgled.1 zgled.2
/-- Težišče sestavljenega lika: y.
trditev: UNI-UMFS-MEH1/tezisce#y-sestavljen
besedilo: »$$y_T = \frac{\sum A_i y_i}{\sum A_i}$$« -/
theorem y_sestavljen {ι : Type} [Fintype ι] {S : ι → Set (ℝ × ℝ)} (h : ∀ i, Lik (S i))
    (hd : Pairwise fun i j => MeasureTheory.AEDisjoint MeasureTheory.volume (S i) (S j)) :
    yT (⋃ i, S i) = (∑ i, mom 0 0 (S i) * yT (S i)) / ∑ i, mom 0 0 (S i) := (sestavljen h hd).2
example := y_sestavljen (S := ![kr1, kr2]) zgled.1 zgled.2
/-- x L-lika.
trditev: UNI-UMFS-MEH1/tezisce#x-l
besedilo: »$$x_T = \frac{600 \cdot 30 + 400 \cdot 5}{1000} = 20\,\text{mm}$$« -/
theorem x_l : xT El = (600 * 30 + 400 * 5) / 1000 ∧ xT El = 20 := by rw [el_T.2.1]; norm_num
/-- y L-lika.
trditev: UNI-UMFS-MEH1/tezisce#y-l
besedilo: »$$y_T = \frac{600 \cdot 5 + 400 \cdot 30}{1000} = 15\,\text{mm}$$« -/
theorem y_l : yT El = (600 * 5 + 400 * 30) / 1000 ∧ yT El = 15 := by rw [el_T.2.2]; norm_num
/-- Težišče (20, 15) je bliže vogalu (0, 0) kot sredina obrisa, ni v snovi, točka snovi pod njim je oddaljena 5.
trditev: UNI-UMFS-MEH1/tezisce#vogal
besedilo: »Težišče je pri $(20, 15)\,\text{mm}$: bliže vogalu, kot je kazala bližnjica, in tik nad snovjo.« -/
theorem vogal : (xT El, yT El) = ((20, 15) : ℝ × ℝ) ∧ xT El ^ 2 + yT El ^ 2 < 30 ^ 2 + 25 ^ 2 ∧ (xT El, yT El) ∉ El ∧ (xT El, yT El - 5) ∈ El := by
  rw [el_T.2.1, el_T.2.2]
  refine ⟨rfl, by norm_num, ?_, Or.inl ⟨⟨by norm_num, by norm_num⟩, ⟨by norm_num, by norm_num⟩⟩⟩
  rintro (h | h)
  · exact absurd h.2.2 (by norm_num)
  · exact absurd h.1.2 (by norm_num)
/-- Enaka gostota ρ v vsem telesu: središče mase ∫ ρ z dV / ∫ ρ dV je geometrijsko težišče (za vsako koordinato f).
trditev: UNI-UMFS-MEH1/tezisce#ena-snov
besedilo: »Pri telesu iz ene snovi geometrijsko težišče (težišče prostornine) sovpada s središčem mase.« -/
theorem ena_snov (B : Set ((ℝ × ℝ) × ℝ)) (f : (ℝ × ℝ) × ℝ → ℝ) {ρ : ℝ} (hρ : 0 < ρ) :
    (∫ q in B, ρ * f q) / ∫ _q in B, ρ = (∫ q in B, f q) / pros B := by
  rw [MeasureTheory.integral_const_mul, show ∫ _q in B, ρ = ρ * pros B by simp [pros, MeasureTheory.Measure.real, mul_comm], mul_div_mul_left _ _ hρ.ne']
example := ena_snov (Vrt (prav 0 1 0 1)) (fun q => q.2) (ρ := 2) (by norm_num)
/-- pomozno -/ theorem valj_T {r h : ℝ} (hr : 0 < r) (hh : 0 < h) : zTt (Vrt (prav 0 r 0 h)) = h / 2 := by
  rw [vrt_z (prav_merljiv _ _ _ _) (prav_omejen _ _ _ _) (fun p hp => hp.1.1), mom_prav 1 1 hr.le hh.le, mom_prav 1 0 hr.le hh.le]
  norm_num; field_simp
/-- pomozno -/ theorem polkrogla_T {r : ℝ} (hr : 0 < r) : zTt (Vrt (cetrt r)) = 3 * r / 8 := by
  rw [vrt_z (cetrt_merljiv r) (cetrt_omejen r) (fun p hp => hp.1.1), (cetrt_I hr).1, (cetrt_I hr).2]; field_simp
/-- pomozno -/ theorem trik_poz {r h : ℝ} : ∀ p ∈ trik 0 r h 0, 0 ≤ p.1 := fun p hp => by have := hp.2.1; simpa using this
/-- pomozno -/ theorem stozec_T {r h : ℝ} (hr : 0 < r) (hh : 0 < h) : zTt (Vrt (trik 0 r h 0)) = h / 4 := by
  have l := trik_T 0 0 hr hh
  have h1 : mom 1 1 (trik 0 r h 0) = r ^ 2 * h ^ 2 / 24 := by
    rw [mom_trik 1 1 0 0 hr hh]
    simp only [pow_one, integral_id]
    have := poly3 0 (r ^ 2 / 2) (-(r ^ 2 / h)) (r ^ 2 / h ^ 2 / 2) h
    rw [show r ^ 2 * h ^ 2 / 24 = 0 * h + r ^ 2 / 2 * h ^ 2 / 2 + -(r ^ 2 / h) * h ^ 3 / 3 + r ^ 2 / h ^ 2 / 2 * h ^ 4 / 4 by field_simp; ring, ← this]
    congr 1; funext y; ring
  rw [vrt_z l.1.merljiv l.1.omejen trik_poz, mx l.1, h1, l.2.1, l.2.2.2.1]; field_simp; ring
/-- Pravokotnik in valj (zavrten pravokotnik).
trditev: UNI-UMFS-MEH1/tezisce#tab-pravokotnik
besedilo: »| pravokotnik, valj | $h/2$ |« -/
theorem tab_pravokotnik {b r h : ℝ} (hb : 0 < b) (hr : 0 < r) (hh : 0 < h) : yT (prav 0 b 0 h) = h / 2 ∧ zTt (Vrt (prav 0 r 0 h)) = h / 2 :=
  ⟨by rw [(prav_T hb hh).2.2, zero_add], valj_T hr hh⟩
example := tab_pravokotnik (b := 1) (r := 1) (h := 2) (by norm_num) (by norm_num) (by norm_num)
/-- Trikotnik z oglišči (0, 0), (b, 0), (t, h).
trditev: UNI-UMFS-MEH1/tezisce#tab-trikotnik
besedilo: »| trikotnik | $h/3$ |« -/
theorem tab_trikotnik {b h : ℝ} (t : ℝ) (hb : 0 < b) (hh : 0 < h) : yT (convexHull ℝ {((0, 0) : ℝ × ℝ), (0 + b, 0), (0 + t, h)}) = h / 3 := by
  rw [trik_ovojnica 0 t hb hh]; exact (trik_T 0 t hb hh).2.2.2.2
example := tab_trikotnik (b := 1) (h := 2) 5 (by norm_num) (by norm_num)
/-- Polkrog, razdalja od premera.
trditev: UNI-UMFS-MEH1/tezisce#tab-polkrog
besedilo: »| polkrog (polmer $r$) | $\dfrac{4r}{3\pi}$ |« -/
theorem tab_polkrog {r : ℝ} (hr : 0 < r) : xT (polk r) = 4 * r / (3 * π) := (polk_T hr).2.2.2
example := tab_polkrog (r := 1) (by norm_num)
/-- Polkrogla (zavrtena četrtina kroga), od ravne ploskve; telo je res {z ≥ 0, u² + v² + z² ≤ r²}.
trditev: UNI-UMFS-MEH1/tezisce#tab-polkrogla
besedilo: »| polkrogla | $\dfrac{3r}{8}$ |« -/
theorem tab_polkrogla {r : ℝ} (hr : 0 < r) :
    zTt (Vrt (cetrt r)) = 3 * r / 8 ∧ Vrt (cetrt r) = {q | 0 ≤ q.2 ∧ q.1.1 ^ 2 + q.1.2 ^ 2 + q.2 ^ 2 ≤ r ^ 2} := by
  refine ⟨polkrogla_T hr, ?_⟩
  ext q
  simp only [Vrt, cetrt, Set.mem_ofPred_eq]
  rw [Real.sq_sqrt (by positivity)]
  exact ⟨fun h => ⟨h.1.2, h.2⟩, fun h => ⟨⟨Real.sqrt_nonneg _, h.1⟩, h.2⟩⟩
example := tab_polkrogla (r := 1) (by norm_num)
/-- Stožec (zavrten pravokotni trikotnik) s polmerom r in višino h.
besedilo-kratko: vrstica preglednice
trditev: UNI-UMFS-MEH1/tezisce#tab-stozec
besedilo: »| stožec | $h/4$ |« -/
theorem tab_stozec {r h : ℝ} (hr : 0 < r) (hh : 0 < h) : zTt (Vrt (trik 0 r h 0)) = h / 4 := stozec_T hr hh
example := tab_stozec (r := 1) (h := 2) (by norm_num) (by norm_num)
/-- Lik, simetričen glede na navpično os x = a ali vodoravno os y = a. -/ def SimN (S : Set (ℝ × ℝ)) (a : ℝ) : Prop := ∀ x y, (2 * a - x, y) ∈ S ↔ (x, y) ∈ S
@[inherit_doc SimN] def SimV (S : Set (ℝ × ℝ)) (a : ℝ) : Prop := ∀ x y, (x, 2 * a - y) ∈ S ↔ (x, y) ∈ S
/-- pomozno -/ theorem premik1 {S : Set (ℝ × ℝ)} (h : Lik S) (a : ℝ) : ∫ p in S, (p.1 - a) = mom 1 0 S - a * mom 0 0 S ∧ ∫ p in S, (p.2 - a) = mom 0 1 S - a * mom 0 0 S := by
  simp only [mom, ← MeasureTheory.integral_const_mul]
  rw [← MeasureTheory.integral_sub (zv_int h.omejen (by fun_prop)) (zv_int h.omejen (by fun_prop)),
    ← MeasureTheory.integral_sub (zv_int h.omejen (by fun_prop)) (zv_int h.omejen (by fun_prop))]
  constructor <;> congr 1 <;> funext p <;> ring
/-- pomozno -/ theorem simetrija {S : Set (ℝ × ℝ)} (h : Lik S) (a : ℝ) : (SimN S a → xT S = a) ∧ (SimV S a → yT S = a) := by
  have m1 := (MeasureTheory.Measure.measurePreserving_sub_left (MeasureTheory.volume : MeasureTheory.Measure ℝ) (2 * a)).prod
    (MeasureTheory.MeasurePreserving.id (MeasureTheory.volume : MeasureTheory.Measure ℝ))
  have m2 := (MeasureTheory.MeasurePreserving.id (MeasureTheory.volume : MeasureTheory.Measure ℝ)).prod
    (MeasureTheory.Measure.measurePreserving_sub_left (MeasureTheory.volume : MeasureTheory.Measure ℝ) (2 * a))
  constructor <;> intro hs
  · have := m1.setIntegral_preimage_emb ((MeasurableEquiv.subLeft (2 * a)).prodCongr (MeasurableEquiv.refl ℝ)).measurableEmbedding (fun p => p.1 - a) S
    rw [show (Prod.map (fun x => 2 * a - x) id ⁻¹' S) = S from Set.ext fun p => hs p.1 p.2] at this
    simp only [Prod.map_fst] at this
    rw [show (fun p : ℝ × ℝ => 2 * a - p.1 - a) = fun p => -(p.1 - a) by funext p; ring, MeasureTheory.integral_neg, ← MeasureTheory.Measure.volume_eq_prod, (premik1 h a).1] at this
    rw [xT, div_eq_iff h.ploscina.ne']; linarith
  · have := m2.setIntegral_preimage_emb ((MeasurableEquiv.refl ℝ).prodCongr (MeasurableEquiv.subLeft (2 * a))).measurableEmbedding (fun p => p.2 - a) S
    rw [show (Prod.map id (fun x => 2 * a - x) ⁻¹' S) = S from Set.ext fun p => hs p.1 p.2] at this
    simp only [Prod.map_snd] at this
    rw [show (fun p : ℝ × ℝ => 2 * a - p.2 - a) = fun p => -(p.2 - a) by funext p; ring, MeasureTheory.integral_neg, ← MeasureTheory.Measure.volume_eq_prod, (premik1 h a).2] at this
    rw [yT, div_eq_iff h.ploscina.ne']; linarith
/-- pomozno -/ theorem prav_sim (b d : ℝ) : SimN (prav 0 b 0 d) (b / 2) ∧ SimV (prav 0 b 0 d) (d / 2) := by
  constructor <;> intro x y <;> simp only [prav, Set.mem_prod, Set.mem_Icc]
  · constructor <;> rintro ⟨⟨h1, h2⟩, h3⟩ <;> exact ⟨⟨by linarith, by linarith⟩, h3⟩
  · constructor <;> rintro ⟨h3, h1, h2⟩ <;> exact ⟨h3, by linarith, by linarith⟩
/-- Težišče leži na simetrijski osi (navpični ali vodoravni v izbranem koordinatnem sistemu).
trditev: UNI-UMFS-MEH1/tezisce#simetrijska-os
besedilo: »Kadar ima lik **simetrijsko os**, težišče leži na njej.« -/
theorem simetrijska_os {S : Set (ℝ × ℝ)} (h : Lik S) (a : ℝ) : (SimN S a → xT S = a) ∧ (SimV S a → yT S = a) := simetrija h a
example := (simetrijska_os (S := (prav 0 80 0 40)) (prav_lik (by norm_num) (by norm_num)) (80 / 2)).1 (prav_sim 80 40).1
example := (simetrijska_os (S := (prav 0 80 0 40)) (prav_lik (by norm_num) (by norm_num)) (40 / 2)).2 (prav_sim 80 40).2
/-- Luknja U ⊂ S vstopi z negativno ploščino; težišče se premakne za A_U/(A_S − A_U)·(x_S − x_U), torej v nasprotno stran od luknje.
trditev: UNI-UMFS-MEH1/tezisce#luknja
besedilo: »Ploščina luknje vstopi v vsoto z negativnim predznakom. Luknja potisne težišče stran od sebe.« -/
theorem luknja {S U : Set (ℝ × ℝ)} (hS : Lik S) (hU : Lik U) (h : U ⊆ S) (hA : mom 0 0 U < mom 0 0 S) :
    xT (S \ U) = (mom 0 0 S * xT S + -mom 0 0 U * xT U) / (mom 0 0 S + -mom 0 0 U) ∧
    xT (S \ U) - xT S = mom 0 0 U / (mom 0 0 S - mom 0 0 U) * (xT S - xT U) ∧ (xT S < xT U → xT (S \ U) < xT S) ∧ (xT U < xT S → xT S < xT (S \ U)) := by
  have d : 0 < mom 0 0 S - mom 0 0 U := by linarith
  have e : xT (S \ U) - xT S = mom 0 0 U / (mom 0 0 S - mom 0 0 U) * (xT S - xT U) := by
    rw [(luknja_T hS hU h).2.1]; field_simp; ring
  have k : 0 < mom 0 0 U / (mom 0 0 S - mom 0 0 U) := div_pos hU.ploscina d
  exact ⟨by rw [(luknja_T hS hU h).2.1]; congr 1 <;> ring, e, fun h => by nlinarith, fun h => by nlinarith⟩
/-- Ploščica 80 × 40 in luknja. -/ def plo : Set (ℝ × ℝ) := prav 0 80 0 40
@[inherit_doc plo] def luk : Set (ℝ × ℝ) := krogS 60 20 10
/-- pomozno -/ theorem krog_v_prav {a c r x X y Y : ℝ} (hr : 0 ≤ r) (h1 : x ≤ a - r) (h2 : a + r ≤ X) (h3 : y ≤ c - r) (h4 : c + r ≤ Y) : krogS a c r ⊆ prav x X y Y := by
  intro p hp
  have h : (p.1 - a) ^ 2 + (p.2 - c) ^ 2 ≤ r ^ 2 := hp
  have k1 := abs_le.1 (abs_le_of_sq_le_sq (by linarith [sq_nonneg (p.2 - c)] : (p.1 - a) ^ 2 ≤ r ^ 2) hr)
  have k2 := abs_le.1 (abs_le_of_sq_le_sq (by linarith [sq_nonneg (p.1 - a)] : (p.2 - c) ^ 2 ≤ r ^ 2) hr)
  exact ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩
/-- pomozno -/ theorem plo_T : Lik plo ∧ Lik luk ∧ luk ⊆ plo ∧ mom 0 0 plo = 3200 ∧ mom 0 0 luk = 100 * π ∧ xT plo = 40 ∧ yT plo = 20 ∧ xT luk = 60 ∧ yT luk = 20 := by
  have a := prav_T (a := 0) (b := 80) (c := 0) (d := 40) (by norm_num) (by norm_num)
  have b := krog_T 60 20 (r := 10) (by norm_num)
  refine ⟨prav_lik (by norm_num) (by norm_num), krog_lik 60 20 (by norm_num),
    krog_v_prav (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num), ?_, ?_, ?_, ?_, b.2.1, b.2.2⟩
  · rw [plo, a.1]; norm_num
  · rw [luk, b.1]; ring
  · rw [plo, a.2.1]; norm_num
  · rw [plo, a.2.2]; norm_num
example := luknja plo_T.1 plo_T.2.1 plo_T.2.2.1 (by rw [plo_T.2.2.2.1, plo_T.2.2.2.2.1]; linarith [pi_meji.2])
example := (luknja plo_T.1 plo_T.2.1 plo_T.2.2.1 (by rw [plo_T.2.2.2.1, plo_T.2.2.2.2.1]; linarith [pi_meji.2])).2.2.1
  (by rw [plo_T.2.2.2.2.2.1, plo_T.2.2.2.2.2.2.2.1]; norm_num)
/-- Prvo Pappus-Guldinovo pravilo: krivulja (x(t), y(t)) na eni strani osi x = 0.
trditev: UNI-UMFS-MEH1/tezisce#prvo-pravilo
besedilo: »**Prvo pravilo (površina).** Krivulja dolžine $s$, katere težišče je na razdalji $r_T$ od osi, opiše ploskev s površino $A = 2\pi r_T \, s$.« -/
theorem prvo_pravilo (x y : ℝ → ℝ) {a b : ℝ} (hab : a ≤ b) (h0 : ∀ t ∈ Set.Icc a b, 0 ≤ x t) (hs : dol x y a b ≠ 0) :
    pov x y a b = 2 * π * kT x y a b * dol x y a b := guldin1 x y hab h0 hs
/-- pomozno -/ theorem kr_poz (t : ℝ) (_ : t ∈ Set.Icc 0 (2 * π)) : 0 ≤ (fun t => 30 + 4 * cos t) t := by
  have := neg_one_le_cos t
  simp only []; linarith
/-- pomozno -/ theorem kr_dol : dol (fun t => 30 + 4 * cos t) (fun t => 4 * sin t) 0 (2 * π) ≠ 0 := by
  rw [(kroznica 30 (by norm_num)).1]; have := pi_pos; positivity
example := prvo_pravilo (fun t => 30 + 4 * cos t) (fun t => 4 * sin t) (a := 0) (b := 2 * π) (by positivity) kr_poz kr_dol
/-- Drugo Pappus-Guldinovo pravilo: lik na eni strani osi, prostornina množice `Vrt S` v prostoru.
trditev: UNI-UMFS-MEH1/tezisce#drugo-pravilo
besedilo: »**Drugo pravilo (prostornina).** Lik s ploščino $A$, katerega težišče je na razdalji $r_T$ od osi, opiše telo s prostornino $V = 2\pi r_T \, A$.« -/
theorem drugo_pravilo {S : Set (ℝ × ℝ)} (h : Lik S) (h0 : ∀ p ∈ S, 0 ≤ p.1) : pros (Vrt S) = 2 * π * xT S * mom 0 0 S := guldin h h0
example := drugo_pravilo (S := (polk 12)) polk12.1 polk12.2
/-- Lik, premaknjen na dvojno razdaljo težišča od osi, opiše dvojno prostornino.
trditev: UNI-UMFS-MEH1/tezisce#podvoji
besedilo: »Podvoji se. Ploščina lika je ista, težišče pa pri enem obratu prepotuje dvakrat daljšo krožnico, $V = 2\pi r_T A$.« -/
theorem podvoji {S U : Set (ℝ × ℝ)} (hS : Lik S) (hU : Lik U) (h0 : ∀ p ∈ S, 0 ≤ p.1) (h1 : ∀ p ∈ U, 0 ≤ p.1) (hA : mom 0 0 U = mom 0 0 S)
    (hx : xT U = 2 * xT S) : pros (Vrt U) = 2 * pros (Vrt S) ∧ 2 * π * xT U = 2 * (2 * π * xT S) := by
  rw [guldin hS h0, guldin hU h1, hA, hx]; constructor <;> ring
example := podvoji (S := (prav 1 3 0 5)) (U := (prav 3 5 0 5)) (prav_lik (by norm_num) (by norm_num)) (prav_lik (by norm_num) (by norm_num))
  (fun p hp => by linarith [hp.1.1]) (fun p hp => by linarith [hp.1.1])
  (by rw [(prav_T (by norm_num) (by norm_num)).1, (prav_T (by norm_num) (by norm_num)).1]; norm_num)
  (by rw [(prav_T (by norm_num) (by norm_num)).2.1, (prav_T (by norm_num) (by norm_num)).2.1]; norm_num)

/-! ## Primer 1: noga -/
/-- Težišče treh točkastih mas.
trditev: UNI-UMFS-MEH1/tezisce#p1-formula
besedilo: »$x_T = \dfrac{m_1 x_1 + m_2 x_2 + m_3 x_3}{m_1 + m_2 + m_3}$« -/
theorem p1_formula (m₁ m₂ m₃ x₁ x₂ x₃ c : ℝ) (h : m₁ + m₂ + m₃ ≠ 0) :
    TezM ![m₁, m₂, m₃] ![x₁, x₂, x₃] c ↔ c = (m₁ * x₁ + m₂ * x₂ + m₃ * x₃) / (m₁ + m₂ + m₃) := by
  rw [tezM _ _ _ (by simpa [Fin.sum_univ_three] using h)]; simp [Fin.sum_univ_three]
example := p1_formula 7 3.2 1 0.19 0.62 0.9 0 (by norm_num)
/-- pomozno -/ theorem noga (c : ℝ) : TezM ![7, 3.2, 1] ![0.19, 0.62, 0.9] c ↔ c = 4.214 / 11.2 := by rw [p1_formula _ _ _ _ _ _ _ (by norm_num)]; norm_num
/-- Skupna masa.
trditev: UNI-UMFS-MEH1/tezisce#p1-1
besedilo: »Skupna masa: $7{,}0 + 3{,}2 + 1{,}0 = 11{,}2\,\text{kg}$.« -/
theorem p1_1 : ∑ i, (![7, 3.2, 1] : Fin 3 → ℝ) i = 11.2 := by simp [Fin.sum_univ_three]; norm_num
/-- Statični momenti.
trditev: UNI-UMFS-MEH1/tezisce#p1-2
besedilo: »Statični momenti: $7{,}0 \cdot 0{,}19 = 1{,}33$; $3{,}2 \cdot 0{,}62 = 1{,}984$ in $1{,}0 \cdot 0{,}90 = 0{,}9$ (v kg·m).« -/
theorem p1_2 : (fun i => (![7, 3.2, 1] : Fin 3 → ℝ) i * ![0.19, 0.62, 0.9] i) = ![1.33, 1.984, 0.9] := by
  funext i; fin_cases i <;> simp <;> norm_num
/-- Vsota statičnih momentov.
trditev: UNI-UMFS-MEH1/tezisce#p1-3
besedilo: »Vsota: $1{,}33 + 1{,}984 + 0{,}9 = 4{,}214\,\text{kg·m}$.« -/
theorem p1_3 : ∑ i, (![7, 3.2, 1] : Fin 3 → ℝ) i * ![0.19, 0.62, 0.9] i = 4.214 := by simp [Fin.sum_univ_three]; norm_num
/-- Lega težišča noge.
trditev: UNI-UMFS-MEH1/tezisce#p1-4
besedilo: »$x_T = 4{,}214 / 11{,}2 \approx 0{,}376\,\text{m}$.« -/
theorem p1_4 (c : ℝ) (h : TezM ![7, 3.2, 1] ![0.19, 0.62, 0.9] c) : c = 4.214 / 11.2 ∧ |c - 0.376| < 0.0005 := by
  have := (noga c).1 h
  exact ⟨this, by rw [this]; norm_num [abs_lt]⟩
example := p1_4 (4.214 / 11.2) ((noga _).2 rfl)
/-- Odgovor.
trditev: UNI-UMFS-MEH1/tezisce#p1-odgovor
besedilo: »Odgovor: težišče noge je približno $0{,}38\,\text{m}$ pod kolkom« -/
theorem p1_odgovor (c : ℝ) (h : TezM ![7, 3.2, 1] ![0.19, 0.62, 0.9] c) : |c - 0.38| < 0.005 := by rw [(noga c).1 h]; norm_num [abs_lt]
example := p1_odgovor (4.214 / 11.2) ((noga _).2 rfl)

/-! ## Primer 2: ploščica z luknjo -/
/-- Težišče lika z luknjo.
trditev: UNI-UMFS-MEH1/tezisce#p2-formula
besedilo: »$x_T = \dfrac{A_1 x_1 - A_2 x_2}{A_1 - A_2}$, kjer je $A_1$ poln pravokotnik in $A_2$ luknja« -/
theorem p2_formula {S U : Set (ℝ × ℝ)} (hS : Lik S) (hU : Lik U) (h : U ⊆ S) :
    xT (S \ U) = (mom 0 0 S * xT S - mom 0 0 U * xT U) / (mom 0 0 S - mom 0 0 U) := (luknja_T hS hU h).2.1
example := p2_formula plo_T.1 plo_T.2.1 plo_T.2.2.1
/-- pomozno -/ theorem p2_T : xT (plo \ luk) = (128000 - 6000 * π) / (3200 - 100 * π) ∧ yT (plo \ luk) = 20 := by
  obtain ⟨h1, h2, h3, a, b, c, d, e, f⟩ := plo_T
  have := luknja_T h1 h2 h3
  rw [a, b, c, d, e, f] at this
  have hp := pi_meji.2
  refine ⟨by rw [this.2.1]; ring, ?_⟩
  rw [this.2.2, div_eq_iff (by linarith)]; ring
/-- Vodoravna simetrijska os.
trditev: UNI-UMFS-MEH1/tezisce#p2-1
besedilo: »Luknja leži na vodoravni simetrijski osi pravokotnika, zato je $y_T = 20\,\text{mm}$.« -/
theorem p2_1 : SimV (plo \ luk) 20 ∧ yT (plo \ luk) = 20 := by
  refine ⟨fun x y => ?_, p2_T.2⟩
  simp only [plo, luk, prav, krogS, Set.mem_sdiff, Set.mem_prod, Set.mem_Icc, Set.mem_ofPred_eq]
  rw [show (2 * 20 - y - 20) ^ 2 = (y - 20) ^ 2 by ring]
  constructor <;> rintro ⟨⟨h1, h2, h3⟩, h4⟩ <;> exact ⟨⟨h1, by linarith, by linarith⟩, h4⟩
/-- Ploščini.
trditev: UNI-UMFS-MEH1/tezisce#p2-2
besedilo: »Ploščini: $A_1 = 80 \cdot 40 = 3200\,\text{mm}^2$, $A_2 = \pi \cdot 10^2 \approx 314{,}16\,\text{mm}^2$.« -/
theorem p2_2 : mom 0 0 plo = 80 * 40 ∧ mom 0 0 plo = 3200 ∧ mom 0 0 luk = π * 10 ^ 2 ∧ |mom 0 0 luk - 314.16| < 0.005 := by
  rw [plo_T.2.2.2.1, plo_T.2.2.2.2.1]
  refine ⟨by norm_num, rfl, by ring, by rw [abs_lt]; constructor <;> linarith [pi_meji.1, pi_meji.2]⟩
/-- Statična momenta.
trditev: UNI-UMFS-MEH1/tezisce#p2-3
besedilo: »Statična momenta: $A_1 x_1 = 3200 \cdot 40 = 128000\,\text{mm}^3$, $A_2 x_2 \approx 314{,}16 \cdot 60 \approx 18850\,\text{mm}^3$.« -/
theorem p2_3 : mom 0 0 plo * xT plo = 3200 * 40 ∧ mom 0 0 plo * xT plo = 128000 ∧ |mom 0 0 luk * xT luk - 18850| < 0.5 ∧ |(314.16 * 60 : ℝ) - 18850| < 0.5 := by
  obtain ⟨-, -, -, a, b, c, d, e, f⟩ := plo_T
  rw [a, b, c, e]
  refine ⟨rfl, by norm_num, by rw [abs_lt]; constructor <;> linarith [pi_meji.1, pi_meji.2], by norm_num [abs_lt]⟩
/-- Razlika.
trditev: UNI-UMFS-MEH1/tezisce#p2-4
besedilo: »Luknjo odštejemo: $x_T \approx \dfrac{128000 - 18850}{3200 - 314{,}16} \approx \dfrac{109150}{2885{,}8} \approx 37{,}8\,\text{mm}$.« -/
theorem p2_4 : |xT (plo \ luk) - 37.8| < 0.05 ∧ |((128000 - 18850) / (3200 - 314.16) : ℝ) - 37.8| < 0.05 ∧ (128000 - 18850 : ℝ) = 109150 ∧
    |(3200 - 314.16 : ℝ) - 2885.8| < 0.05 := by
  have h := pi_meji
  refine ⟨?_, by norm_num [abs_lt], by norm_num, by norm_num [abs_lt]⟩
  rw [p2_T.1, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (by linarith), div_lt_iff₀ (by linarith)]; constructor <;> linarith
/-- Odgovor: levo od sredine 40, luknja je desno (60).
trditev: UNI-UMFS-MEH1/tezisce#p2-odgovor
besedilo: »Odgovor: težišče je pri $(37{,}8;\ 20)\,\text{mm}$, za $2{,}2\,\text{mm}$ levo od sredine pravokotnika, torej stran od luknje.« -/
theorem p2_odgovor : |xT (plo \ luk) - 37.8| < 0.05 ∧ yT (plo \ luk) = 20 ∧ |xT plo - xT (plo \ luk) - 2.2| < 0.05 ∧ xT (plo \ luk) < xT plo ∧ xT plo < xT luk := by
  have h := abs_lt.1 p2_4.1
  rw [plo_T.2.2.2.2.2.1, plo_T.2.2.2.2.2.2.2.1]
  exact ⟨p2_4.1, p2_T.2, by rw [abs_lt]; constructor <;> linarith, by linarith, by norm_num⟩

/-! ## Primer 3: obroček -/
/-- pomozno -/ theorem svitek_poz {R r : ℝ} (hr : 0 ≤ r) (h : r ≤ R) : ∀ p ∈ krogS R 0 r, 0 ≤ p.1 := fun p hp => by
  have := (krog_v_prav hr (x := 0) (X := R + r) (y := -r) (Y := r) (by linarith) le_rfl (by linarith) (by linarith) hp).1.1
  exact this
/-- Površina in prostornina svitka (krog s polmerom r in središčem na razdalji R ≥ r od osi).
trditev: UNI-UMFS-MEH1/tezisce#p3-formula
besedilo: »$A = 2\pi R \cdot 2\pi r$, $\quad V = 2\pi R \cdot \pi r^2$« -/
theorem p3_formula {R r : ℝ} (hr : 0 < r) (h : r ≤ R) : pov (fun t => R + r * cos t) (fun t => r * sin t) 0 (2 * π) = 2 * π * R * (2 * π * r) ∧
    pros (Vrt (krogS R 0 r)) = 2 * π * R * (π * r ^ 2) := by
  have hp := pi_pos
  constructor
  · rw [guldin1 _ _ (by positivity) (fun t _ => ?_) (by rw [(kroznica R hr).1]; positivity), (kroznica R hr).1, (kroznica R hr).2]
    have := neg_one_le_cos t
    show 0 ≤ R + r * cos t; nlinarith
  · rw [guldin (krog_lik R 0 hr) (svitek_poz hr.le h), (krog_T R 0 hr).1, (krog_T R 0 hr).2.1]
example := p3_formula (R := 30) (r := 4) (by norm_num) (by norm_num)
/-- pomozno -/ theorem svitek : pov (fun t => 30 + 4 * cos t) (fun t => 4 * sin t) 0 (2 * π) = 480 * π ^ 2 ∧ pros (Vrt (krogS 30 0 4)) = 960 * π ^ 2 := by
  rw [(p3_formula (by norm_num) (by norm_num)).1, (p3_formula (by norm_num) (by norm_num)).2]; constructor <;> ring
/-- Težišči krožnice in kroga sta v središču.
trditev: UNI-UMFS-MEH1/tezisce#p3-1
besedilo: »Težišče krožnice in kroga je v središču, zato je pri obeh pravilih $r_T = R = 30\,\text{mm}$.« -/
theorem p3_1 : kT (fun t => 30 + 4 * cos t) (fun t => 4 * sin t) 0 (2 * π) = 30 ∧ xT (krogS 30 0 4) = 30 :=
  ⟨(kroznica 30 (by norm_num)).2, (krog_T 30 0 (by norm_num)).2.1⟩
/-- Pot težišča.
trditev: UNI-UMFS-MEH1/tezisce#p3-2
besedilo: »Pot težišča pri enem obratu: $2\pi \cdot 30 \approx 188{,}5\,\text{mm}$.« -/
theorem p3_2 : |2 * π * xT (krogS 30 0 4) - 188.5| < 0.05 := by
  rw [p3_1.2, abs_lt]; constructor <;> linarith [pi_meji.1, pi_meji.2]
/-- Površina obročka.
trditev: UNI-UMFS-MEH1/tezisce#p3-3
besedilo: »Prvo pravilo: obseg prereza je $2\pi \cdot 4 \approx 25{,}13\,\text{mm}$, zato $A \approx 188{,}5 \cdot 25{,}13 \approx 4737\,\text{mm}^2$.« -/
theorem p3_3 : dol (fun t => 30 + 4 * cos t) (fun t => 4 * sin t) 0 (2 * π) = 2 * π * 4 ∧ |2 * π * 4 - 25.13| < 0.005 ∧
    |pov (fun t => 30 + 4 * cos t) (fun t => 4 * sin t) 0 (2 * π) - 4737| < 0.5 ∧ |(188.5 * 25.13 : ℝ) - 4737| < 0.5 := by
  refine ⟨(kroznica 30 (by norm_num)).1, ?_, ?_, by norm_num [abs_lt]⟩
  · rw [abs_lt]; constructor <;> linarith [pi_meji.1, pi_meji.2]
  · rw [svitek.1, abs_lt]; constructor <;> linarith [pi2.1, pi2.2]
/-- Prostornina obročka.
trditev: UNI-UMFS-MEH1/tezisce#p3-4
besedilo: »Drugo pravilo: ploščina prereza je $\pi \cdot 4^2 \approx 50{,}27\,\text{mm}^2$, zato $V \approx 188{,}5 \cdot 50{,}27 \approx 9475\,\text{mm}^3 = 9{,}475\,\text{cm}^3$.« -/
theorem p3_4 : mom 0 0 (krogS 30 0 4) = π * 4 ^ 2 ∧ |π * 4 ^ 2 - 50.27| < 0.005 ∧ |pros (Vrt (krogS 30 0 4)) - 9475| < 0.5 ∧
    |(188.5 * 50.27 : ℝ) - 9475| < 1 ∧ (9475 / 1000 : ℝ) = 9.475 := by
  refine ⟨(krog_T 30 0 (by norm_num)).1, ?_, ?_, by norm_num [abs_lt], by norm_num⟩
  · rw [abs_lt]; constructor <;> linarith [pi_meji.1, pi_meji.2]
  · rw [svitek.2, abs_lt]; constructor <;> linarith [pi2.1, pi2.2]
/-- Masa obročka (mm³ → cm³: deljenje s 1000).
trditev: UNI-UMFS-MEH1/tezisce#p3-5
besedilo: »Masa: $m = 1{,}1 \cdot 9{,}475 \approx 10{,}4\,\text{g}$.« -/
theorem p3_5 : |1.1 * (pros (Vrt (krogS 30 0 4)) / 1000) - 10.4| < 0.05 ∧ |(1.1 * 9.475 : ℝ) - 10.4| < 0.05 := by
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [svitek.2, abs_lt]; constructor <;> linarith [pi2.1, pi2.2]
/-- Odgovor (mm² → cm²: deljenje s 100).
trditev: UNI-UMFS-MEH1/tezisce#p3-odgovor
besedilo: »Odgovor: obroček ima površino približno $47{,}4\,\text{cm}^2$ in maso približno $10{,}4\,\text{g}$.« -/
theorem p3_odgovor : |pov (fun t => 30 + 4 * cos t) (fun t => 4 * sin t) 0 (2 * π) / 100 - 47.4| < 0.05 ∧
    |1.1 * (pros (Vrt (krogS 30 0 4)) / 1000) - 10.4| < 0.05 := by
  refine ⟨?_, p3_5.1⟩
  rw [svitek.1, abs_lt]; constructor <;> linarith [pi2.1, pi2.2]

/-! ## Primer 4: polkrog iz krogle -/
/-- Krogla kot vrtenina polkroga.
pomozno -/
theorem krogla (r : ℝ) : Vrt (polk r) = {q | q.1.1 ^ 2 + q.1.2 ^ 2 + q.2 ^ 2 ≤ r ^ 2} ∧ Vrt (krogS 0 0 r) = {q | q.1.1 ^ 2 + q.1.2 ^ 2 + q.2 ^ 2 ≤ r ^ 2} := by
  constructor <;> ext q <;> simp only [Vrt, polk, krogS, Set.mem_ofPred_eq, sub_zero] <;> rw [Real.sq_sqrt (by positivity)]
  exact ⟨fun h => h.2, fun h => ⟨Real.sqrt_nonneg _, h⟩⟩
/-- pomozno -/ theorem krogla_V {r : ℝ} (hr : 0 < r) : pros {q : (ℝ × ℝ) × ℝ | q.1.1 ^ 2 + q.1.2 ^ 2 + q.2 ^ 2 ≤ r ^ 2} = 4 / 3 * π * r ^ 3 := by
  rw [← (krogla r).1, guldin (polk_T hr).1 fun _ hp => hp.1, mul_assoc, mul_comm (xT _), ← mx (polk_T hr).1, (polk_T hr).2.2.1]; ring
/-- Obrat drugega pravila.
trditev: UNI-UMFS-MEH1/tezisce#p4-formula
besedilo: »$V = 2\pi r_T A \;\Rightarrow\; r_T = \dfrac{V}{2\pi A}$« -/
theorem p4_formula {S : Set (ℝ × ℝ)} (h : Lik S) (h0 : ∀ p ∈ S, 0 ≤ p.1) :
    pros (Vrt S) = 2 * π * xT S * mom 0 0 S ∧ xT S = pros (Vrt S) / (2 * π * mom 0 0 S) := by
  have := h.ploscina
  have hp := pi_pos
  refine ⟨guldin h h0, ?_⟩
  rw [guldin h h0]; field_simp
example := p4_formula (S := (polk 12)) polk12.1 polk12.2
/-- Prostornina zrkla.
trditev: UNI-UMFS-MEH1/tezisce#p4-1
besedilo: »Prostornina krogle: $V = \dfrac{4}{3}\pi \cdot 12^3 \approx 7238\,\text{mm}^3$.« -/
theorem p4_1 : pros {q : (ℝ × ℝ) × ℝ | q.1.1 ^ 2 + q.1.2 ^ 2 + q.2 ^ 2 ≤ 12 ^ 2} = 4 / 3 * π * 12 ^ 3 ∧ |4 / 3 * π * 12 ^ 3 - 7238| < 0.5 :=
  ⟨krogla_V (by norm_num), by rw [abs_lt]; constructor <;> linarith [pi_meji.1, pi_meji.2]⟩
/-- Ploščina polkroga.
trditev: UNI-UMFS-MEH1/tezisce#p4-2
besedilo: »Ploščina polkroga: $A = \dfrac{\pi \cdot 12^2}{2} \approx 226{,}2\,\text{mm}^2$.« -/
theorem p4_2 : mom 0 0 (polk 12) = π * 12 ^ 2 / 2 ∧ |π * 12 ^ 2 / 2 - 226.2| < 0.05 :=
  ⟨(polk_T (by norm_num)).2.1, by rw [abs_lt]; constructor <;> linarith [pi_meji.1, pi_meji.2]⟩
/-- pomozno -/ theorem p4_num : |4 * 12 / (3 * π) - 5.09| < 0.005 := by
  have h := pi_meji
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (by linarith), div_lt_iff₀ (by linarith)]; constructor <;> linarith
/-- Razdalja težišča polkroga.
trditev: UNI-UMFS-MEH1/tezisce#p4-3
besedilo: »$r_T = \dfrac{7238}{2\pi \cdot 226{,}2} \approx 5{,}09\,\text{mm}$. Splošno $r_T = \dfrac{4r}{3\pi} = \dfrac{4 \cdot 12}{3\pi} \approx 5{,}09\,\text{mm}$, kar se ujema s tabelo.« -/
theorem p4_3 : |7238 / (2 * π * 226.2) - 5.09| < 0.005 ∧ (∀ r : ℝ, 0 < r → xT (polk r) = 4 * r / (3 * π)) ∧ xT (polk 12) = 4 * 12 / (3 * π) ∧
    |4 * 12 / (3 * π) - 5.09| < 0.005 := by
  have h := pi_meji
  refine ⟨?_, fun r hr => (polk_T hr).2.2.2, (polk_T (by norm_num)).2.2.2, p4_num⟩
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (by linarith), div_lt_iff₀ (by linarith)]; constructor <;> linarith
example := p4_3.2.1 12 (by norm_num)

/-! ## Pogoste napake, povzetek, za izpit -/
/-- Sredina obrisa L-lika je zgrešena za 10 v obeh smereh; pri simetričnem liku je prava.
trditev: UNI-UMFS-MEH1/tezisce#n-sredina
besedilo: »Pri L-liku je zgrešena za $10\,\text{mm}$ v obeh smereh.« -/
theorem n_sredina : 30 - xT El = 10 ∧ 25 - yT El = 10 := by rw [el_T.2.1, el_T.2.2]; norm_num
/-- Navadno povprečje središč je pravilno natanko tedaj, ko sta dela enako velika (ali imata isto lego).
trditev: UNI-UMFS-MEH1/tezisce#n-povprecje
besedilo: »Kdor povpreči le središča delov, $\frac{x_1 + x_2}{2}$, predpostavi, da sta dela enako velika.« -/
theorem n_povprecje {S U : Set (ℝ × ℝ)} (hS : Lik S) (hU : Lik U) (h : MeasureTheory.AEDisjoint MeasureTheory.volume S U) (hx : xT S ≠ xT U) :
    xT (S ∪ U) = (xT S + xT U) / 2 ↔ mom 0 0 S = mom 0 0 U := by
  have h1 := hS.ploscina
  have h2 := hU.ploscina
  rw [(unija_T hS hU h).2.1, div_eq_div_iff (by positivity) two_ne_zero]
  constructor
  · intro e
    have : (mom 0 0 S - mom 0 0 U) * (xT S - xT U) = 0 := by linear_combination e
    linarith [(mul_eq_zero.1 this).resolve_right (sub_ne_zero.2 hx)]
  · intro e; rw [e]; ring
example := n_povprecje el.1 el.2.1 el.2.2 (by rw [kr_T.1.2.1, kr_T.2.2.1]; norm_num)
/-- Če ploščino luknje prišteješ, dobiš točko, premaknjeno proti luknji namesto stran od nje.
trditev: UNI-UMFS-MEH1/tezisce#n-pristeta
besedilo: »**Luknja prišteta.** Ploščina luknje gre v števec *in* imenovalec z minusom. Če jo prišteješ, se težišče premakne proti luknji namesto stran od nje.« -/
theorem n_pristeta {S U : Set (ℝ × ℝ)} (hS : Lik S) (hU : Lik U) (h : U ⊆ S) (hA : mom 0 0 U < mom 0 0 S) (hx : xT S < xT U) :
    xT (S \ U) = (mom 0 0 S * xT S - mom 0 0 U * xT U) / (mom 0 0 S - mom 0 0 U) ∧ xT (S \ U) < xT S ∧
    xT S < (mom 0 0 S * xT S + mom 0 0 U * xT U) / (mom 0 0 S + mom 0 0 U) := by
  have h1 := hS.ploscina
  have h2 := hU.ploscina
  refine ⟨(luknja_T hS hU h).2.1, (luknja hS hU h hA).2.2.1 hx, ?_⟩
  rw [lt_div_iff₀ (by positivity)]; nlinarith
example := n_pristeta plo_T.1 plo_T.2.1 plo_T.2.2.1 (by rw [plo_T.2.2.2.1, plo_T.2.2.2.2.1]; linarith [pi_meji.2])
  (by rw [plo_T.2.2.2.2.2.1, plo_T.2.2.2.2.2.2.2.1]; norm_num)
/-- Kolobar z notranjim polmerom r > 0: težišče (0, 0) ne leži v njem.
trditev: UNI-UMFS-MEH1/tezisce#n-obroc
besedilo: »Pri obroču je v praznem središču« -/
theorem n_obroc {r R : ℝ} (hr : 0 < r) (h : r < R) : (xT (kolobar r R), yT (kolobar r R)) = ((0, 0) : ℝ × ℝ) ∧ (xT (kolobar r R), yT (kolobar r R)) ∉ kolobar r R := by
  have e : (xT (kolobar r R), yT (kolobar r R)) = ((0, 0) : ℝ × ℝ) := by rw [xT, yT, mom_kolobar 1 0 hr.le h.le, mom_kolobar 0 1 hr.le h.le]; simp
  refine ⟨e, ?_⟩
  rw [e]; intro k
  have : r ^ 2 ≤ 0 ^ 2 + 0 ^ 2 := k.1
  nlinarith
example := n_obroc (r := 1) (R := 2) (by norm_num) (by norm_num)
/-- Trikotnik: h/3 od osnovnice, 2h/3 od vrha, ne h/2.
trditev: UNI-UMFS-MEH1/tezisce#n-trikotnik
besedilo: »Težišče trikotnika je na $h/3$ od osnovnice (ali $2h/3$ od vrha)« -/
theorem n_trikotnik {b h : ℝ} (t : ℝ) (hb : 0 < b) (hh : 0 < h) : yT (trik 0 b h t) = h / 3 ∧ h - yT (trik 0 b h t) = 2 * h / 3 ∧ yT (trik 0 b h t) ≠ h / 2 := by
  rw [(trik_T 0 t hb hh).2.2.2.2]; exact ⟨rfl, by ring, fun e => by linarith⟩
example := n_trikotnik (b := 1) (h := 2) 0 (by norm_num) (by norm_num)
/-- Povzetek: sestavljen lik (poljubno delov) in luknja.
trditev: UNI-UMFS-MEH1/tezisce#pov-sestavljen
besedilo: »Sestavljen lik: $x_T = \dfrac{\sum A_i x_i}{\sum A_i}$ (pri telesih $V_i$ ali $m_i$); luknje imajo negativno ploščino.« -/
theorem pov_sestavljen {ι : Type} [Fintype ι] {S : ι → Set (ℝ × ℝ)} (h : ∀ i, Lik (S i))
    (hd : Pairwise fun i j => MeasureTheory.AEDisjoint MeasureTheory.volume (S i) (S j)) :
    xT (⋃ i, S i) = (∑ i, mom 0 0 (S i) * xT (S i)) / ∑ i, mom 0 0 (S i) ∧
    ∀ A B, Lik A → Lik B → B ⊆ A → xT (A \ B) = (mom 0 0 A * xT A + -mom 0 0 B * xT B) / (mom 0 0 A + -mom 0 0 B) :=
  ⟨(sestavljen h hd).1, fun A B hA hB k => by rw [(luknja_T hA hB k).2.1]; congr 1 <;> ring⟩
example := (pov_sestavljen (S := ![kr1, kr2]) zgled.1 zgled.2).2 plo luk plo_T.1 plo_T.2.1 plo_T.2.2.1
/-- pomozno -/ theorem znana {b r h : ℝ} (t : ℝ) (hb : 0 < b) (hr : 0 < r) (hh : 0 < h) : yT (trik 0 b h t) = h / 3 ∧ xT (polk r) = 4 * r / (3 * π) ∧
    zTt (Vrt (cetrt r)) = 3 * r / 8 ∧ zTt (Vrt (trik 0 r h 0)) = h / 4 :=
  ⟨(trik_T 0 t hb hh).2.2.2.2, (polk_T hr).2.2.2, polkrogla_T hr, stozec_T hr hh⟩
/-- Povzetek: znana težišča.
trditev: UNI-UMFS-MEH1/tezisce#pov-znana
besedilo: »Simetrijska os vsebuje težišče. Znana težišča: trikotnik $h/3$, polkrog $4r/(3\pi)$, polkrogla $3r/8$, stožec $h/4$.« -/
theorem pov_znana {b r h : ℝ} (t : ℝ) (hb : 0 < b) (hr : 0 < r) (hh : 0 < h) : (∀ S a, Lik S → SimN S a → xT S = a) ∧ yT (trik 0 b h t) = h / 3 ∧
    xT (polk r) = 4 * r / (3 * π) ∧ zTt (Vrt (cetrt r)) = 3 * r / 8 ∧ zTt (Vrt (trik 0 r h 0)) = h / 4 := ⟨fun _ a h => (simetrija h a).1, znana t hb hr hh⟩
example := (pov_znana (b := 1) (r := 1) (h := 2) 0 (by norm_num) (by norm_num) (by norm_num)).1 (prav 0 80 0 40) (80 / 2)
  (prav_lik (by norm_num) (by norm_num)) (prav_sim 80 40).1
/-- Povzetek: sredina obrisa (30, 25) in povprečje središč (17,5; 17,5) nista težišče L-lika.
trditev: UNI-UMFS-MEH1/tezisce#pov-bliznjici
besedilo: »Sredina obrisa in navadno povprečje središč delov sta napačni bližnjici.« -/
theorem pov_bliznjici : (xT El, yT El) ≠ ((30, 25) : ℝ × ℝ) ∧ (xT kr1 + xT kr2) / 2 ≠ xT El ∧ (yT kr1 + yT kr2) / 2 ≠ yT El := by
  obtain ⟨⟨a, b, c⟩, a', b', c'⟩ := kr_T
  rw [b, c, b', c', el_T.2.1, el_T.2.2]; norm_num
/-- Povzetek: obe pravili.
trditev: UNI-UMFS-MEH1/tezisce#pov-guldin
besedilo: »Pappus-Guldin: površina vrtenine $A = 2\pi r_T s$, prostornina $V = 2\pi r_T A$; $r_T$ je razdalja težišča krivulje oz. lika od osi.« -/
theorem pov_guldin : (∀ (x y : ℝ → ℝ) (a b : ℝ), a ≤ b → (∀ t ∈ Set.Icc a b, 0 ≤ x t) → dol x y a b ≠ 0 → pov x y a b = 2 * π * kT x y a b * dol x y a b) ∧
    ∀ S, Lik S → (∀ p ∈ S, 0 ≤ p.1) → pros (Vrt S) = 2 * π * xT S * mom 0 0 S := ⟨fun x y _ _ h h0 hs => guldin1 x y h h0 hs, fun _ h h0 => guldin h h0⟩
example := pov_guldin.1 (fun t => 30 + 4 * cos t) (fun t => 4 * sin t) 0 (2 * π) (by positivity) kr_poz kr_dol
example := pov_guldin.2 (polk 12) polk12.1 polk12.2
/-- Za izpit: obrazca za sestavljen lik.
trditev: UNI-UMFS-MEH1/tezisce#izp-obrazca
besedilo: »obrazca $x_T = \dfrac{\sum A_i x_i}{\sum A_i}$, $y_T = \dfrac{\sum A_i y_i}{\sum A_i}$ (pri« -/
theorem izp_obrazca {ι : Type} [Fintype ι] {S : ι → Set (ℝ × ℝ)} (h : ∀ i, Lik (S i))
    (hd : Pairwise fun i j => MeasureTheory.AEDisjoint MeasureTheory.volume (S i) (S j)) :
    xT (⋃ i, S i) = (∑ i, mom 0 0 (S i) * xT (S i)) / ∑ i, mom 0 0 (S i) ∧ yT (⋃ i, S i) = (∑ i, mom 0 0 (S i) * yT (S i)) / ∑ i, mom 0 0 (S i) := sestavljen h hd
example := izp_obrazca (S := ![kr1, kr2]) zgled.1 zgled.2
/-- Za izpit: integralska oblika; pri stalni gostoti ρ je središče mase enako težišču lika.
trditev: UNI-UMFS-MEH1/tezisce#izp-integral
besedilo: »integralsko obliko $x_T = \dfrac{1}{A}\int_A x\,\mathrm{d}A$ in kdaj geometrijsko težišče sovpada s središčem mase;« -/
theorem izp_integral (S : Set (ℝ × ℝ)) {ρ : ℝ} (hρ : 0 < ρ) :
    xT S = 1 / MeasureTheory.volume.real S * ∫ p in S, p.1 ∧ (∫ p in S, ρ * p.1) / ∫ _p in S, ρ = xT S := by
  have e : xT S = 1 / MeasureTheory.volume.real S * ∫ p in S, p.1 := by rw [xT, mom_ploscina, mom]; simp; ring
  refine ⟨e, ?_⟩
  rw [e, MeasureTheory.integral_const_mul, show ∫ _q in S, ρ = ρ * MeasureTheory.volume.real S by simp [MeasureTheory.Measure.real, mul_comm],
    mul_div_mul_left _ _ hρ.ne']; ring
example := izp_integral (prav 0 1 0 1) (ρ := 2) (by norm_num)
/-- Za izpit: simetrijska os in luknja.
trditev: UNI-UMFS-MEH1/tezisce#izp-luknja
besedilo: »da težišče leži na simetrijski osi in da luknja vstopi z negativno ploščino v števec in imenovalec;« -/
theorem izp_luknja {S U : Set (ℝ × ℝ)} (hS : Lik S) (hU : Lik U) (h : U ⊆ S) :
    (∀ a, SimN S a → xT S = a) ∧ xT (S \ U) = (mom 0 0 S * xT S + -mom 0 0 U * xT U) / (mom 0 0 S + -mom 0 0 U) :=
  ⟨fun a => (simetrija hS a).1, by rw [(luknja_T hS hU h).2.1]; congr 1 <;> ring⟩
example := (izp_luknja plo_T.1 plo_T.2.1 plo_T.2.2.1).1 (80 / 2) (prav_sim 80 40).1
/-- Za izpit: težišča osnovnih oblik.
trditev: UNI-UMFS-MEH1/tezisce#izp-znana
besedilo: »težišča osnovnih oblik: trikotnik $h/3$, polkrog $\dfrac{4r}{3\pi}$, polkrogla $\dfrac{3r}{8}$, stožec $h/4$;« -/
theorem izp_znana {b r h : ℝ} (t : ℝ) (hb : 0 < b) (hr : 0 < r) (hh : 0 < h) : yT (trik 0 b h t) = h / 3 ∧ xT (polk r) = 4 * r / (3 * π) ∧
    zTt (Vrt (cetrt r)) = 3 * r / 8 ∧ zTt (Vrt (trik 0 r h 0)) = h / 4 := znana t hb hr hh
example := izp_znana (b := 1) (r := 1) (h := 2) 0 (by norm_num) (by norm_num) (by norm_num)

/-! ## Naloga 1: jeklena plošča -/
/-- Pravokotnik, luknja, trikotnik in plošča. -/ def np : Set (ℝ × ℝ) := prav 0 120 0 80
@[inherit_doc np] def nl : Set (ℝ × ℝ) := krogS 40 40 20
@[inherit_doc np] def nt : Set (ℝ × ℝ) := convexHull ℝ {((120, 0) : ℝ × ℝ), (120 + 60, 0), (120 + 0, 80)}
@[inherit_doc np] def nS : Set (ℝ × ℝ) := np \ nl ∪ nt
/-- pomozno -/ theorem np_T : Lik np ∧ Lik nl ∧ nl ⊆ np ∧ mom 0 0 np = 9600 ∧ mom 0 0 nl = 400 * π ∧ xT np = 60 ∧ yT np = 40 ∧ xT nl = 40 ∧ yT nl = 40 := by
  have a := prav_T (a := 0) (b := 120) (c := 0) (d := 80) (by norm_num) (by norm_num)
  have b := krog_T 40 40 (r := 20) (by norm_num)
  refine ⟨prav_lik (by norm_num) (by norm_num), krog_lik 40 40 (by norm_num),
    krog_v_prav (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num), ?_, ?_, ?_, ?_, b.2.1, b.2.2⟩
  · rw [np, a.1]; norm_num
  · rw [nl, b.1]; ring
  · rw [np, a.2.1]; norm_num
  · rw [np, a.2.2]; norm_num
/-- pomozno -/ theorem nt_T : nt = trik 120 60 80 0 ∧ Lik nt ∧ mom 0 0 nt = 2400 ∧ xT nt = 140 ∧ yT nt = 80 / 3 := by
  have e : nt = trik 120 60 80 0 := trik_ovojnica 120 0 (by norm_num) (by norm_num)
  have a := trik_T 120 (b := 60) (h := 80) 0 (by norm_num) (by norm_num)
  refine ⟨e, ?_⟩
  rw [e, a.2.1, a.2.2.2.1, a.2.2.2.2]; exact ⟨a.1, by norm_num, by norm_num, rfl⟩
/-- pomozno -/ theorem nl_lik : Lik (np \ nl) := luknja_lik np_T.1 np_T.2.1 np_T.2.2.1 (by rw [np_T.2.2.2.1, np_T.2.2.2.2.1]; linarith [pi_meji.2])
/-- pomozno -/ theorem nt_poz : ∀ p ∈ nt, 120 ≤ p.1 := fun p hp => by rw [nt_T.1] at hp; have := hp.2.1; simpa using this
/-- pomozno -/ theorem n_loc : MeasureTheory.AEDisjoint MeasureTheory.volume (np \ nl) nt := by
  have h : (np \ nl) ∩ nt ⊆ prav 0 120 0 80 ∩ prav 120 180 0 80 := by
    rintro p ⟨h1, h2⟩
    have h3 := h1.1
    have h4 := nt_poz p h2
    exact ⟨h3, ⟨h4, by linarith [h3.1.2]⟩, h3.2⟩
  exact MeasureTheory.measure_mono_null h (prav_loceno (by norm_num))
/-- pomozno -/ theorem n_T : Lik nS ∧ mom 0 0 nS = 12000 - 400 * π ∧ mom 1 0 nS = 912000 - 16000 * π ∧ mom 0 1 nS = 448000 - 16000 * π := by
  obtain ⟨h1, h2, h3, a, b, c, d, e, f⟩ := np_T
  obtain ⟨-, l, a', b', c'⟩ := nt_T
  have m := fun i j => mom_unija i j n_loc l.merljiv nl_lik.omejen l.omejen
  refine ⟨unija_lik nl_lik l n_loc, ?_, ?_, ?_⟩
  · rw [nS, m, mom_luknja 0 0 h1 h2 h3, a, b, a']; ring
  · rw [nS, m, mom_luknja 1 0 h1 h2 h3, mx h1, mx h2, mx l, a, b, a', c, e, b']; ring
  · rw [nS, m, mom_luknja 0 1 h1 h2 h3, my h1, my h2, my l, a, b, a', d, f, c']; ring
/-- Ploščine delov.
trditev: UNI-UMFS-MEH1/tezisce#n1-1
besedilo: »Ploščine: pravokotnik $A_1 = 120 \cdot 80 = 9600\,\text{mm}^2$, trikotnik $A_2 = \dfrac{60 \cdot 80}{2} = 2400\,\text{mm}^2$, luknja $A_3 = \pi \cdot 20^2 \approx 1256{,}6\,\text{mm}^2$.« -/
theorem n1_1 : mom 0 0 np = 120 * 80 ∧ mom 0 0 np = 9600 ∧ mom 0 0 nt = 60 * 80 / 2 ∧ mom 0 0 nt = 2400 ∧ mom 0 0 nl = π * 20 ^ 2 ∧
    |mom 0 0 nl - 1256.6| < 0.05 := by
  rw [np_T.2.2.2.1, np_T.2.2.2.2.1, nt_T.2.2.1]
  refine ⟨by norm_num, rfl, by norm_num, rfl, by ring, by rw [abs_lt]; constructor <;> linarith [pi_meji.1, pi_meji.2]⟩
/-- Težišča delov.
trditev: UNI-UMFS-MEH1/tezisce#n1-2
besedilo: »Težišča delov: pravokotnik $(60, 40)$, luknja $(40, 40)$. Težišče trikotnika je tretjino katete od pravega kota: $x_2 = 120 + \dfrac{60}{3} = 140\,\text{mm}$, $y_2 = \dfrac{80}{3} \approx 26{,}67\,\text{mm}$.« -/
theorem n1_2 : (xT np, yT np) = ((60, 40) : ℝ × ℝ) ∧ (xT nl, yT nl) = ((40, 40) : ℝ × ℝ) ∧ xT nt = 120 + 60 / 3 ∧ xT nt = 140 ∧ yT nt = 80 / 3 ∧ |yT nt - 26.67| < 0.005 := by
  obtain ⟨-, -, -, -, -, c, d, e, f⟩ := np_T
  rw [c, d, e, f, nt_T.2.2.2.1, nt_T.2.2.2.2]; norm_num [abs_lt]
/-- Skupna ploščina.
trditev: UNI-UMFS-MEH1/tezisce#n1-3
besedilo: »Skupna ploščina (luknjo odštejemo): $A \approx 9600 + 2400 - 1256{,}6 = 10743{,}4\,\text{mm}^2$.« -/
theorem n1_3 : mom 0 0 nS = mom 0 0 np + mom 0 0 nt - mom 0 0 nl ∧ |mom 0 0 nS - 10743.4| < 0.05 ∧ (9600 + 2400 - 1256.6 : ℝ) = 10743.4 := by
  rw [n_T.2.1, np_T.2.2.2.1, np_T.2.2.2.2.1, nt_T.2.2.1]
  exact ⟨by ring, by rw [abs_lt]; constructor <;> linarith [pi_meji.1, pi_meji.2], by norm_num⟩
/-- Statični moment glede na os y.
trditev: UNI-UMFS-MEH1/tezisce#n1-4
besedilo: »Statični moment glede na os $y$: $9600 \cdot 60 + 2400 \cdot 140 - 1256{,}6 \cdot 40 \approx 576000 + 336000 - 50265 = 861735\,\text{mm}^3$.« -/
theorem n1_4 : mom 1 0 nS = 9600 * 60 + 2400 * 140 - mom 0 0 nl * 40 ∧ |mom 1 0 nS - 861735| < 0.5 ∧ (576000 + 336000 - 50265 : ℝ) = 861735 ∧
    |mom 0 0 nl * 40 - 50265| < 0.5 := by
  rw [n_T.2.2.1, np_T.2.2.2.2.1]
  refine ⟨by ring, ?_, by norm_num, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [pi_meji.1, pi_meji.2]
/-- Statični moment glede na os x.
trditev: UNI-UMFS-MEH1/tezisce#n1-5
besedilo: »Statični moment glede na os $x$: $9600 \cdot 40 + 2400 \cdot \dfrac{80}{3} - 1256{,}6 \cdot 40 \approx 384000 + 64000 - 50265 = 397735\,\text{mm}^3$.« -/
theorem n1_5 : mom 0 1 nS = 9600 * 40 + 2400 * (80 / 3) - mom 0 0 nl * 40 ∧ |mom 0 1 nS - 397735| < 0.5 ∧ (384000 + 64000 - 50265 : ℝ) = 397735 := by
  rw [n_T.2.2.2, np_T.2.2.2.2.1]
  exact ⟨by ring, by rw [abs_lt]; constructor <;> linarith [pi_meji.1, pi_meji.2], by norm_num⟩
/-- Težišče plošče.
trditev: UNI-UMFS-MEH1/tezisce#n1-6
besedilo: »$x_T \approx \dfrac{861735}{10743{,}4} \approx 80{,}2\,\text{mm}$ in $y_T \approx \dfrac{397735}{10743{,}4} \approx 37{,}0\,\text{mm}$.« -/
theorem n1_6 : |xT nS - 80.2| < 0.05 ∧ |yT nS - 37.0| < 0.05 ∧ |(861735 / 10743.4 : ℝ) - 80.2| < 0.05 ∧ |(397735 / 10743.4 : ℝ) - 37.0| < 0.05 := by
  have h := pi_meji
  refine ⟨?_, ?_, by norm_num [abs_lt], by norm_num [abs_lt]⟩
  · rw [xT, n_T.2.1, n_T.2.2.1, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (by linarith), div_lt_iff₀ (by linarith)]
    constructor <;> linarith
  · rw [yT, n_T.2.1, n_T.2.2.2, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (by linarith), div_lt_iff₀ (by linarith)]
    constructor <;> linarith
/-- Brez luknje bi bilo 76; luknja (x = 40) je levo in potisne težišče v desno.
trditev: UNI-UMFS-MEH1/tezisce#n1-7
besedilo: »Smiselnost: brez luknje bi bilo $x_T = \dfrac{912000}{12000} = 76\,\text{mm}$; luknja na levi potisne težišče v desno, stran od sebe.« -/
theorem n1_7 : xT (np ∪ nt) = 912000 / 12000 ∧ xT (np ∪ nt) = 76 ∧ xT nl < xT (np ∪ nt) ∧ xT (np ∪ nt) < xT nS := by
  have hl : MeasureTheory.AEDisjoint MeasureTheory.volume np nt := by
    have h : np ∩ nt ⊆ prav 0 120 0 80 ∩ prav 120 180 0 80 := by
      rintro p ⟨h3, h2⟩
      exact ⟨h3, ⟨nt_poz p h2, by linarith [h3.1.2]⟩, h3.2⟩
    exact MeasureTheory.measure_mono_null h (prav_loceno (by norm_num))
  have e : xT (np ∪ nt) = 76 := by
    rw [(unija_T np_T.1 nt_T.2.1 hl).2.1, np_T.2.2.2.1, nt_T.2.2.1, np_T.2.2.2.2.2.1, nt_T.2.2.2.1]; norm_num
  rw [e, np_T.2.2.2.2.2.2.2.1]
  exact ⟨by norm_num, rfl, by norm_num, by linarith [(abs_lt.1 n1_6.1).1]⟩
/-- pomozno -/ theorem n_poz : ∀ p ∈ nS, 0 ≤ p.1 := by
  rintro p (h | h)
  · exact h.1.1.1
  · linarith [nt_poz p h]
/-- pomozno -/ theorem n_V : pros (Vrt nS) = 2 * π * (912000 - 16000 * π) := by rw [guldin n_T.1 n_poz, mul_assoc, mul_comm (xT _), ← mx n_T.1, n_T.2.2.1]
/-- Prostornina vrtenine.
trditev: UNI-UMFS-MEH1/tezisce#n1-8
besedilo: »Os $y$ leži v ravnini lika in ga ne seka (le dotika se roba), zato velja drugo pravilo z $r_T = x_T$: $V = 2\pi x_T A = 2\pi \cdot 861735 \approx 5{,}414 \cdot 10^6\,\text{mm}^3$.« -/
theorem n1_8 : (∀ p ∈ nS, 0 ≤ p.1) ∧ pros (Vrt nS) = 2 * π * xT nS * mom 0 0 nS ∧ |pros (Vrt nS) - 5.414 * 10 ^ 6| < 0.0005 * 10 ^ 6 ∧
    |2 * π * 861735 - 5.414 * 10 ^ 6| < 0.0005 * 10 ^ 6 := by
  refine ⟨n_poz, guldin n_T.1 n_poz, ?_, ?_⟩
  · rw [n_V, abs_lt]; constructor <;> nlinarith [pi_meji.1, pi_meji.2, pi2.1, pi2.2]
  · rw [abs_lt]; constructor <;> linarith [pi_meji.1, pi_meji.2]
example := n1_8.1 (120, 0) (Or.inr (subset_convexHull ℝ _ (by simp)))
/-- Odgovor; x_T · A je statični moment.
trditev: UNI-UMFS-MEH1/tezisce#n1-odgovor
besedilo: »Odgovor: težišče je pri približno $(80{,}2;\ 37{,}0)\,\text{mm}$; vrtenina ima prostornino približno $5414\,\text{cm}^3$. Produkt $x_T A$ je kar statični moment iz 4. koraka, zato težišča za prostornino ni treba posebej računati.« -/
theorem n1_odgovor : (|xT nS - 80.2| < 0.05 ∧ |yT nS - 37.0| < 0.05) ∧ |pros (Vrt nS) / 1000 - 5414| < 0.5 ∧ xT nS * mom 0 0 nS = mom 1 0 nS := by
  refine ⟨⟨n1_6.1, n1_6.2.1⟩, ?_, by rw [mx n_T.1, mul_comm]⟩
  rw [n_V, abs_lt]; constructor <;> nlinarith [pi_meji.1, pi_meji.2, pi2.1, pi2.2]

/-! ## Naloga 2: dokaz drugega pravila -/
/-- Prvo pravilo s pogojem, da krivulja ne seka osi.
trditev: UNI-UMFS-MEH1/tezisce#n2-1
besedilo: »Prvo pravilo: ravninska krivulja dolžine $s$, ki jo zavrtimo za poln obrat okoli osi v isti ravnini, opiše ploskev s površino $A = 2\pi r_T\, s$; $r_T$ je razdalja težišča *krivulje* od osi.« -/
theorem n2_1 (x y : ℝ → ℝ) {a b : ℝ} (hab : a ≤ b) (h0 : ∀ t ∈ Set.Icc a b, 0 ≤ x t) (hs : dol x y a b ≠ 0) :
    pov x y a b = 2 * π * kT x y a b * dol x y a b := guldin1 x y hab h0 hs
example := n2_1 (fun t => 30 + 4 * cos t) (fun t => 4 * sin t) (a := 0) (b := 2 * π) (by positivity) kr_poz kr_dol
/-- Drugo pravilo s pogojem, da os ne seka lika.
trditev: UNI-UMFS-MEH1/tezisce#n2-2
besedilo: »Drugo pravilo: ravninski lik s ploščino $A$, ki ga zavrtimo za poln obrat okoli osi v isti ravnini, opiše telo s prostornino $V = 2\pi r_T\, A$; $r_T$ je razdalja težišča *lika* od osi.« -/
theorem n2_2 {S : Set (ℝ × ℝ)} (h : Lik S) (h0 : ∀ p ∈ S, 0 ≤ p.1) : pros (Vrt S) = 2 * π * xT S * mom 0 0 S := guldin h h0
example := n2_2 (S := (polk 12)) polk12.1 polk12.2
/-- Seštevek obročev je 2π krat statični moment (razdalja od osi je tu prva koordinata), ta pa je razdalja težišča krat ploščina.
trditev: UNI-UMFS-MEH1/tezisce#n2-5
besedilo: »Seštejemo po liku: $V = 2\pi \int_A y\,\mathrm{d}A$. Po definiciji težišča je $\int_A y\,\mathrm{d}A = y_T A$, zato $V = 2\pi y_T A$.« -/
theorem n2_5 {S : Set (ℝ × ℝ)} (h : Lik S) (h0 : ∀ p ∈ S, 0 ≤ p.1) :
    pros (Vrt S) = 2 * π * ∫ p in S, p.1 ∧ ∫ p in S, p.1 = xT S * mom 0 0 S ∧ pros (Vrt S) = 2 * π * xT S * mom 0 0 S := by
  have e : ∫ p in S, p.1 = xT S * mom 0 0 S := by rw [mul_comm, ← mx h, mom]; simp
  exact ⟨by rw [e, guldin h h0]; ring, e, guldin h h0⟩
example := n2_5 (S := (polk 12)) polk12.1 polk12.2
/-- Krog okoli lastnega premera: pravilo bi dalo 0, nastane pa krogla.
trditev: UNI-UMFS-MEH1/tezisce#n2-6
besedilo: »Krog s polmerom $r$ okoli premera: težišče kroga leži na osi, $r_T = 0$, in pravilo bi dalo $V = 0$. V resnici nastane krogla s prostornino $\dfrac{4}{3}\pi r^3$.« -/
theorem n2_6 {r : ℝ} (hr : 0 < r) : xT (krogS 0 0 r) = 0 ∧ 2 * π * xT (krogS 0 0 r) * mom 0 0 (krogS 0 0 r) = 0 ∧
    Vrt (krogS 0 0 r) = {q | q.1.1 ^ 2 + q.1.2 ^ 2 + q.2 ^ 2 ≤ r ^ 2} ∧ pros (Vrt (krogS 0 0 r)) = 4 / 3 * π * r ^ 3 := by
  rw [(krog_T 0 0 hr).2.1]
  exact ⟨rfl, by ring, (krogla r).2, by rw [(krogla r).2, krogla_V hr]⟩
example := n2_6 (r := 1) (by norm_num)
/-- Pravilna uporaba s polkrogom.
trditev: UNI-UMFS-MEH1/tezisce#n2-8
besedilo: »Pravilna uporaba: vrtimo le polkrog na eni strani osi, $r_T = \dfrac{4r}{3\pi}$, $A = \dfrac{\pi r^2}{2}$: $V = 2\pi \cdot \dfrac{4r}{3\pi} \cdot \dfrac{\pi r^2}{2} = \dfrac{4}{3}\pi r^3$.« -/
theorem n2_8 {r : ℝ} (hr : 0 < r) : xT (polk r) = 4 * r / (3 * π) ∧ mom 0 0 (polk r) = π * r ^ 2 / 2 ∧
    pros (Vrt (polk r)) = 2 * π * (4 * r / (3 * π)) * (π * r ^ 2 / 2) ∧ 2 * π * (4 * r / (3 * π)) * (π * r ^ 2 / 2) = 4 / 3 * π * r ^ 3 := by
  have p := polk_T hr
  have := pi_pos
  exact ⟨p.2.2.2, p.2.1, by rw [guldin p.1 fun _ hp => hp.1, p.2.2.2, p.2.1], by field_simp⟩
example := n2_8 (r := 1) (by norm_num)

/-! ## Naloga 3: trikotnik in stožec -/
/-- Širina trikotnika (dolžina vodoravnega prereza) na višini y in ploščina kot integral trakov.
trditev: UNI-UMFS-MEH1/tezisce#n3-1
besedilo: »Os $y$ merimo od osnovnice proti vrhu. Na višini $y$ je širina trikotnika zaradi podobnosti $b\left(1 - \dfrac{y}{h}\right)$, vodoravni trak ima ploščino $\mathrm{d}A = b\left(1 - \dfrac{y}{h}\right)\mathrm{d}y$.« -/
theorem n3_1 {b h : ℝ} (t : ℝ) (hb : 0 < b) (hh : 0 < h) :
    (∀ y ∈ Set.Icc 0 h, MeasureTheory.volume.real {x | (x, y) ∈ trik 0 b h t} = b * (1 - y / h)) ∧ mom 0 0 (trik 0 b h t) = ∫ y in 0..h, b * (1 - y / h) := by
  constructor
  · intro y hy
    have h1 : 0 ≤ b * (1 - y / h) := mul_nonneg hb.le (sub_nonneg.2 ((div_le_one hh).2 hy.2))
    rw [show {x | (x, y) ∈ trik 0 b h t} = Set.Icc (0 + t * (y / h)) (0 + t * (y / h) + b * (1 - y / h)) from Set.ext fun x => ⟨fun k => k.2, fun k => ⟨hy, k⟩⟩,
      Real.volume_real_Icc_of_le (by linarith)]; ring
  · rw [mom_trik 0 0 0 t hb hh]; simp
example := (n3_1 (b := 1) (h := 2) 5 (by norm_num) (by norm_num)).1 1 ⟨by norm_num, by norm_num⟩
/-- pomozno -/ theorem n3_int {b h : ℝ} (hh : 0 < h) : ∫ y in 0..h, b * (1 - y / h) = b * h / 2 ∧ ∫ y in 0..h, y * (b * (1 - y / h)) = b * h ^ 2 / 6 := by
  constructor
  · have := poly3 b (-(b / h)) 0 0 h
    rw [show b * h / 2 = b * h + -(b / h) * h ^ 2 / 2 + 0 * h ^ 3 / 3 + 0 * h ^ 4 / 4 by field_simp; ring, ← this]; congr 1; funext y; ring
  · have := poly3 0 b (-(b / h)) 0 h
    rw [show b * h ^ 2 / 6 = 0 * h + b * h ^ 2 / 2 + -(b / h) * h ^ 3 / 3 + 0 * h ^ 4 / 4 by field_simp; ring, ← this]; congr 1; funext y; ring
/-- Ploščina trikotnika.
trditev: UNI-UMFS-MEH1/tezisce#n3-2
besedilo: »Ploščina: $A = \int_0^h b\left(1 - \dfrac{y}{h}\right)\mathrm{d}y = bh - \dfrac{bh}{2} = \dfrac{bh}{2}$.« -/
theorem n3_2 {b h : ℝ} (t : ℝ) (hb : 0 < b) (hh : 0 < h) : mom 0 0 (trik 0 b h t) = ∫ y in 0..h, b * (1 - y / h) ∧
    ∫ y in 0..h, b * (1 - y / h) = b * h - b * h / 2 ∧ b * h - b * h / 2 = b * h / 2 := ⟨(n3_1 t hb hh).2, by rw [(n3_int hh).1]; ring, by ring⟩
example := n3_2 (b := 1) (h := 2) 5 (by norm_num) (by norm_num)
/-- Statični moment trikotnika.
trditev: UNI-UMFS-MEH1/tezisce#n3-3
besedilo: »Statični moment: $\int_0^h y\, b\left(1 - \dfrac{y}{h}\right)\mathrm{d}y = \dfrac{bh^2}{2} - \dfrac{bh^2}{3} = \dfrac{bh^2}{6}$.« -/
theorem n3_3 {b h : ℝ} (t : ℝ) (hb : 0 < b) (hh : 0 < h) : mom 0 1 (trik 0 b h t) = ∫ y in 0..h, y * (b * (1 - y / h)) ∧
    ∫ y in 0..h, y * (b * (1 - y / h)) = b * h ^ 2 / 2 - b * h ^ 2 / 3 ∧ b * h ^ 2 / 2 - b * h ^ 2 / 3 = b * h ^ 2 / 6 :=
  ⟨by rw [(trik_T 0 t hb hh).2.2.1, (n3_int hh).2], by rw [(n3_int hh).2]; ring, by ring⟩
example := n3_3 (b := 1) (h := 2) 5 (by norm_num) (by norm_num)
/-- Težišče trikotnika, neodvisno od zamika vrha t.
trditev: UNI-UMFS-MEH1/tezisce#n3-4
besedilo: »$y_T = \dfrac{bh^2/6}{bh/2} = \dfrac{h}{3}$. Rezultat ni odvisen od tega, kako je vrh zamaknjen vzdolž osnovnice, ker je širina traku odvisna le od $y$.« -/
theorem n3_4 {b h : ℝ} (hb : 0 < b) (hh : 0 < h) : (b * h ^ 2 / 6) / (b * h / 2) = h / 3 ∧ (∀ t, yT (trik 0 b h t) = h / 3) ∧
    ∀ t t', yT (trik 0 b h t) = yT (trik 0 b h t') :=
  ⟨by field_simp; norm_num, fun t => (trik_T 0 t hb hh).2.2.2.2, fun t t' => by rw [(trik_T 0 t hb hh).2.2.2.2, (trik_T 0 t' hb hh).2.2.2.2]⟩
example := n3_4 (b := 1) (h := 2) (by norm_num) (by norm_num)
/-- Stožec je vrtenina pravokotnega trikotnika s katetama r (pravokotno na os) in h (na osi); težišče je r/3 od osi.
trditev: UNI-UMFS-MEH1/tezisce#n3-5
besedilo: »Stožec nastane, ko pravokotni trikotnik s katetama $r$ in $h$ zavrtimo okoli katete $h$. Glede na to kateto je »osnovnica« $h$ in »višina« $r$, zato je težišče od osi oddaljeno $r_T = \dfrac{r}{3}$.« -/
theorem n3_5 {r h : ℝ} (hr : 0 < r) (hh : 0 < h) :
    Vrt (convexHull ℝ {((0, 0) : ℝ × ℝ), (0 + r, 0), (0 + 0, h)}) = {q | q.2 ∈ Set.Icc 0 h ∧ √(q.1.1 ^ 2 + q.1.2 ^ 2) ≤ r * (1 - q.2 / h)} ∧
    xT (convexHull ℝ {((0, 0) : ℝ × ℝ), (0 + r, 0), (0 + 0, h)}) = r / 3 := by
  rw [trik_ovojnica 0 0 hr hh, (trik_T 0 0 hr hh).2.2.2.1]
  refine ⟨?_, by ring⟩
  ext q
  simp only [Vrt, trik, Set.mem_ofPred_eq, zero_mul, add_zero, zero_add]
  exact ⟨fun h => ⟨h.1, h.2.2⟩, fun h => ⟨h.1, Real.sqrt_nonneg _, h.2⟩⟩
example := n3_5 (r := 1) (h := 2) (by norm_num) (by norm_num)
/-- pomozno -/ theorem stozec_V {r h : ℝ} (hr : 0 < r) (hh : 0 < h) : pros (Vrt (trik 0 r h 0)) = 2 * π * (r / 3) * (r * h / 2) := by
  have l := trik_T 0 0 hr hh
  rw [guldin l.1 trik_poz, l.2.1, l.2.2.2.1]; ring
/-- Prostornina stožca.
trditev: UNI-UMFS-MEH1/tezisce#n3-6
besedilo: »Os je stranica lika in ga ne seka: $V = 2\pi \cdot \dfrac{r}{3} \cdot \dfrac{rh}{2} = \dfrac{\pi r^2 h}{3}$.« -/
theorem n3_6 {r h : ℝ} (hr : 0 < r) (hh : 0 < h) : (∀ p ∈ trik 0 r h 0, 0 ≤ p.1) ∧ pros (Vrt (trik 0 r h 0)) = 2 * π * (r / 3) * (r * h / 2) ∧
    2 * π * (r / 3) * (r * h / 2) = π * r ^ 2 * h / 3 := ⟨trik_poz, stozec_V hr hh, by ring⟩
example := (n3_6 (r := 1) (h := 2) (by norm_num) (by norm_num)).1 (0, 0) ⟨⟨by norm_num, by norm_num⟩, by norm_num, by norm_num⟩
/-- pomozno -/ theorem n3_V : pros (Vrt (trik 0 30 80 0)) = 24000 * π := by rw [stozec_V (by norm_num) (by norm_num)]; ring
/-- Prostornina jeklenega stožca.
trditev: UNI-UMFS-MEH1/tezisce#n3-7
besedilo: »Številsko: $V = \dfrac{\pi \cdot 30^2 \cdot 80}{3} \approx 75398\,\text{mm}^3 \approx 75{,}4\,\text{cm}^3$.« -/
theorem n3_7 : pros (Vrt (trik 0 30 80 0)) = π * 30 ^ 2 * 80 / 3 ∧ |pros (Vrt (trik 0 30 80 0)) - 75398| < 0.5 ∧ |pros (Vrt (trik 0 30 80 0)) / 1000 - 75.4| < 0.05 := by
  rw [n3_V]
  refine ⟨by ring, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [pi_meji.1, pi_meji.2]
/-- Masa jeklenega stožca.
trditev: UNI-UMFS-MEH1/tezisce#n3-8
besedilo: »Masa: $m = 7{,}85 \cdot 75{,}4 \approx 592\,\text{g}$.« -/
theorem n3_8 : |7.85 * (pros (Vrt (trik 0 30 80 0)) / 1000) - 592| < 0.5 ∧ |(7.85 * 75.4 : ℝ) - 592| < 0.5 := by
  rw [n3_V]
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [abs_lt]; constructor <;> linarith [pi_meji.1, pi_meji.2]
/-- Odgovor (masa v kg: deljenje s 1000).
trditev: UNI-UMFS-MEH1/tezisce#n3-odgovor
besedilo: »Odgovor: težišče trikotnika je na $\dfrac{h}{3}$ od osnovnice; stožec ima prostornino $\dfrac{\pi r^2 h}{3}$, jekleni stožec z danimi merami približno $75{,}4\,\text{cm}^3$ in maso približno $0{,}59\,\text{kg}$.« -/
theorem n3_odgovor : (∀ b h t : ℝ, 0 < b → 0 < h → yT (trik 0 b h t) = h / 3) ∧ (∀ r h : ℝ, 0 < r → 0 < h → pros (Vrt (trik 0 r h 0)) = π * r ^ 2 * h / 3) ∧
    |pros (Vrt (trik 0 30 80 0)) / 1000 - 75.4| < 0.05 ∧ |7.85 * (pros (Vrt (trik 0 30 80 0)) / 1000) / 1000 - 0.59| < 0.005 := by
  refine ⟨fun b h t hb hh => (trik_T 0 t hb hh).2.2.2.2, fun r h hr hh => by rw [stozec_V hr hh]; ring, n3_7.2.2, ?_⟩
  rw [n3_V, abs_lt]; constructor <;> linarith [pi_meji.1, pi_meji.2]
example := n3_odgovor.1 1 2 5 (by norm_num) (by norm_num)
example := n3_odgovor.2.1 1 2 (by norm_num) (by norm_num)

/-! ## Korak za korakom: T-profil -/
/-- Pasnica 60 × 10 na stojini 10 × 40, os y je simetrijska. -/ noncomputable def tp : Set (ℝ × ℝ) := prav (-30) 30 40 50
@[inherit_doc tp] noncomputable def ts : Set (ℝ × ℝ) := prav (-5) 5 0 40
/-- pomozno -/ theorem t_T : (Lik tp ∧ mom 0 0 tp = 600 ∧ xT tp = 0 ∧ yT tp = 45) ∧ (Lik ts ∧ mom 0 0 ts = 400 ∧ xT ts = 0 ∧ yT ts = 20) ∧
    MeasureTheory.AEDisjoint MeasureTheory.volume tp ts := by
  have a := prav_T (a := -30) (b := 30) (c := 40) (d := 50) (by norm_num) (by norm_num)
  have b := prav_T (a := -5) (b := 5) (c := 0) (d := 40) (by norm_num) (by norm_num)
  refine ⟨⟨prav_lik (by norm_num) (by norm_num), ?_⟩, ⟨prav_lik (by norm_num) (by norm_num), ?_⟩, prav_loceno (by norm_num)⟩
  · rw [tp, a.1, a.2.1, a.2.2]; norm_num
  · rw [ts, b.1, b.2.1, b.2.2]; norm_num
/-- pomozno -/ theorem t_X : xT (tp ∪ ts) = 0 ∧ yT (tp ∪ ts) = 35 ∧ mom 0 0 (tp ∪ ts) = 1000 := by
  obtain ⟨⟨l, a, b, c⟩, ⟨l', a', b', c'⟩, d⟩ := t_T
  have := unija_T l l' d
  rw [a, b, c, a', b', c'] at this
  rw [this.1, this.2.1, this.2.2]; norm_num
/-- Simetrijska os x = 0.
trditev: UNI-UMFS-MEH1/tezisce#k-1
besedilo: »Zaradi simetrije je $x_T = 0$.« -/
theorem k_1 : SimN (tp ∪ ts) 0 ∧ xT (tp ∪ ts) = 0 := by
  refine ⟨fun x y => ?_, t_X.1⟩
  simp only [tp, ts, prav, Set.mem_union, Set.mem_prod, Set.mem_Icc]
  constructor <;> rintro (⟨⟨h1, h2⟩, h3⟩ | ⟨⟨h1, h2⟩, h3⟩)
  · exact Or.inl ⟨⟨by linarith, by linarith⟩, h3⟩
  · exact Or.inr ⟨⟨by linarith, by linarith⟩, h3⟩
  · exact Or.inl ⟨⟨by linarith, by linarith⟩, h3⟩
  · exact Or.inr ⟨⟨by linarith, by linarith⟩, h3⟩
/-- Ploščini.
trditev: UNI-UMFS-MEH1/tezisce#k-2
besedilo: »pasnica $600\,\text{mm}^2$, stojina $400\,\text{mm}^2$.« -/
theorem k_2 : mom 0 0 tp = 600 ∧ mom 0 0 ts = 400 := ⟨t_T.1.2.1, t_T.2.1.2.1⟩
/-- Težišči delov.
trditev: UNI-UMFS-MEH1/tezisce#k-3
besedilo: »pasnica $y_1 = 45\,\text{mm}$, stojina $y_2 = 20\,\text{mm}$.« -/
theorem k_3 : yT tp = 45 ∧ yT ts = 20 := ⟨t_T.1.2.2.2, t_T.2.1.2.2.2⟩
/-- Statična momenta.
trditev: UNI-UMFS-MEH1/tezisce#k-4
besedilo: »Statična momenta: $600 \cdot 45 = 27000$ in $400 \cdot 20 = 8000$ (v mm³).« -/
theorem k_4 : mom 0 1 tp = 600 * 45 ∧ mom 0 1 tp = 27000 ∧ mom 0 1 ts = 400 * 20 ∧ mom 0 1 ts = 8000 := by
  rw [my t_T.1.1, my t_T.2.1.1, k_2.1, k_2.2, k_3.1, k_3.2]; norm_num
/-- Težišče.
trditev: UNI-UMFS-MEH1/tezisce#k-5
besedilo: »Deli s skupno ploščino: $y_T = 35000 / 1000 = 35\,\text{mm}$.« -/
theorem k_5 : yT (tp ∪ ts) = 35000 / 1000 ∧ yT (tp ∪ ts) = 35 := by rw [t_X.2.1]; norm_num
/-- Splošno: težišče unije je strogo med težiščema delov in je bliže prvemu delu natanko tedaj, ko ima ta večjo ploščino.
pomozno -/
theorem k_6_spl {S U : Set (ℝ × ℝ)} (hS : Lik S) (hU : Lik U) (h : MeasureTheory.AEDisjoint MeasureTheory.volume S U) (hy : yT U < yT S) :
    (yT U < yT (S ∪ U) ∧ yT (S ∪ U) < yT S) ∧ (|yT (S ∪ U) - yT S| < |yT (S ∪ U) - yT U| ↔ mom 0 0 U < mom 0 0 S) := by
  have a := hS.ploscina
  have b := hU.ploscina
  have c := add_pos a b
  have d := sub_pos.2 hy
  have e1 : yT S - yT (S ∪ U) = mom 0 0 U * (yT S - yT U) / (mom 0 0 S + mom 0 0 U) := by rw [(unija_T hS hU h).2.2]; field_simp; ring
  have e2 : yT (S ∪ U) - yT U = mom 0 0 S * (yT S - yT U) / (mom 0 0 S + mom 0 0 U) := by rw [(unija_T hS hU h).2.2]; field_simp; ring
  have p1 : 0 < yT S - yT (S ∪ U) := by rw [e1]; positivity
  have p2 : 0 < yT (S ∪ U) - yT U := by rw [e2]; positivity
  refine ⟨⟨by linarith, by linarith⟩, ?_⟩
  rw [abs_sub_comm, abs_of_pos p1, abs_of_pos p2, e1, e2, div_lt_div_iff_of_pos_right c, mul_lt_mul_iff_left₀ d]
/-- Smiselnost za T-profil (iz splošnega `k_6_spl`): težišče unije je med težiščema delov in bliže delu z večjo ploščino.
trditev: UNI-UMFS-MEH1/tezisce#k-6
besedilo: »Preveri smiselnost: rezultat mora biti med $y_2$ in $y_1$ in bliže večjemu delu. Res, $35$ je bliže $45$ kot $20$.« -/
theorem k_6 : (yT ts < yT (tp ∪ ts) ∧ yT (tp ∪ ts) < yT tp) ∧ |yT (tp ∪ ts) - yT tp| < |yT (tp ∪ ts) - yT ts| ∧ mom 0 0 ts < mom 0 0 tp := by
  have g : mom 0 0 ts < mom 0 0 tp := by rw [k_2.1, k_2.2]; norm_num
  have k := k_6_spl t_T.1.1 t_T.2.1.1 t_T.2.2 (by rw [k_3.1, k_3.2]; norm_num)
  exact ⟨k.1, k.2.2 g, g⟩
/-- Integralska oblika za ploskev in telo.
trditev: UNI-UMFS-MEH1/tezisce#integral
besedilo: »Za zvezno ploskev vsota preide v integral: $x_T = \dfrac{1}{A}\int_A x\,\mathrm{d}A$, $y_T = \dfrac{1}{A}\int_A y\,\mathrm{d}A$; za telo $\mathrm{d}A$ zamenjamo z $\mathrm{d}V$ ali $\rho\,\mathrm{d}V$.« -/
theorem integral (S : Set (ℝ × ℝ)) (B : Set ((ℝ × ℝ) × ℝ)) {ρ : ℝ} (hρ : 0 < ρ) :
    (xT S = 1 / MeasureTheory.volume.real S * ∫ p in S, p.1 ∧ yT S = 1 / MeasureTheory.volume.real S * ∫ p in S, p.2) ∧
    zTt B = 1 / MeasureTheory.volume.real B * ∫ q in B, q.2 ∧ (∫ q in B, ρ * q.2) / (∫ _q in B, ρ) = zTt B := by
  refine ⟨⟨(izp_integral S hρ).1, by rw [yT, mom_ploscina, mom]; simp; ring⟩, by rw [zTt, pros]; ring, ena_snov B _ hρ⟩
example := integral (prav 0 1 0 1) (Vrt (prav 0 1 0 1)) (ρ := 2) (by norm_num)
/-- Dokaz obeh pravil prek obročev 2πy dA oziroma trakov 2πy ds (razdalja od osi je prva koordinata).
trditev: UNI-UMFS-MEH1/tezisce#dokaz
besedilo: »Dokaz drugega pravila: majhen košček $\mathrm{d}A$ na razdalji $y$ od osi pri vrtenju opiše obroč s prostornino $2\pi y\,\mathrm{d}A$. Seštejemo: $V = 2\pi \int_A y\,\mathrm{d}A = 2\pi y_T A$. Prvo pravilo dokažemo enako z elementom krivulje $\mathrm{d}s$, ki opiše trak s površino $2\pi y\,\mathrm{d}s$« -/
theorem dokaz {S : Set (ℝ × ℝ)} (h : Lik S) (h0 : ∀ p ∈ S, 0 ≤ p.1) (x y : ℝ → ℝ) {a b : ℝ} (hab : a ≤ b) (hx : ∀ t ∈ Set.Icc a b, 0 ≤ x t) :
    pros (Vrt S) = 2 * π * ∫ p in S, p.1 ∧ 2 * π * ∫ p in S, p.1 = 2 * π * xT S * mom 0 0 S ∧
    pov x y a b = ∫ t in a..b, 2 * π * (x t * √(deriv x t ^ 2 + deriv y t ^ 2)) :=
  ⟨(n2_5 h h0).1, by rw [(n2_5 h h0).2.1]; ring, pov_trakovi x y hab hx⟩
example := dokaz (S := (polk 12)) polk12.1 polk12.2 (fun t => 30 + 4 * cos t) (fun t => 4 * sin t) (a := 0) (b := 2 * π) (by positivity) kr_poz

/-! ## Preveri se -/
/-- Pasnica 90 × 10 na stojini 10 × 30. -/ noncomputable def qp : Set (ℝ × ℝ) := prav (-45) 45 30 40
@[inherit_doc qp] noncomputable def qs : Set (ℝ × ℝ) := prav (-5) 5 0 30
/-- pomozno – ploščini in težišča delov T-profila -/
theorem q_T : (mom 0 0 qp = 900 ∧ yT qp = 35) ∧ (mom 0 0 qs = 300 ∧ yT qs = 15) ∧ yT (qp ∪ qs) = 30 ∧ yT (qp ∪ qs) = (900 * 35 + 300 * 15) / 1200 := by
  have a := prav_T (a := -45) (b := 45) (c := 30) (d := 40) (by norm_num) (by norm_num)
  have b := prav_T (a := -5) (b := 5) (c := 0) (d := 30) (by norm_num) (by norm_num)
  have h1 : mom 0 0 qp = 900 ∧ yT qp = 35 := by rw [qp, a.1, a.2.2]; norm_num
  have h2 : mom 0 0 qs = 300 ∧ yT qs = 15 := by rw [qs, b.1, b.2.2]; norm_num
  have := (unija_T (S := qp) (U := qs) (prav_lik (by norm_num) (by norm_num)) (prav_lik (by norm_num) (by norm_num)) (prav_loceno (by norm_num))).2.2
  rw [h1.1, h1.2, h2.1, h2.2] at this
  refine ⟨h1, h2, ?_, ?_⟩ <;> rw [this] <;> norm_num
/-- Sredina višine 40 ni težišče.
trditev: UNI-UMFS-MEH1/tezisce#kviz-sredina
besedilo: »To je sredina skupne višine $40\,\text{mm}$« -/
theorem kviz_sredina : (30 + 10 : ℝ) = 40 ∧ ((30 + 10) / 2 : ℝ) = 20 ∧ yT (qp ∪ qs) ≠ 20 := by rw [q_T.2.2.1]; norm_num
/-- Navadno povprečje; pasnica ima večjo ploščino.
trditev: UNI-UMFS-MEH1/tezisce#kviz-povprecje
besedilo: »To je navadno povprečje $\frac{35 + 15}{2}$. Pasnica ima večjo ploščino in mora šteti več.« -/
theorem kviz_povprecje : (yT qp + yT qs) / 2 = (35 + 15) / 2 ∧ ((35 + 15) / 2 : ℝ) = 25 ∧ yT (qp ∪ qs) ≠ 25 ∧ mom 0 0 qs < mom 0 0 qp := by
  rw [q_T.1.1, q_T.1.2, q_T.2.1.1, q_T.2.1.2, q_T.2.2.1]; norm_num
/-- Težišče same pasnice je više od skupnega.
trditev: UNI-UMFS-MEH1/tezisce#kviz-pasnica
besedilo: »To je težišče same pasnice. Stojina potegne skupno težišče navzdol.« -/
theorem kviz_pasnica : yT qp = 35 ∧ yT (qp ∪ qs) < yT qp ∧ yT qs < yT (qp ∪ qs) := by rw [q_T.1.2, q_T.2.1.2, q_T.2.2.1]; norm_num
/-- Pravi izid.
trditev: UNI-UMFS-MEH1/tezisce#kviz-t
besedilo: »$y_T = \dfrac{900 \cdot 35 + 300 \cdot 15}{1200} = 30\,\text{mm}$.« -/
theorem kviz_t : yT (qp ∪ qs) = (900 * 35 + 300 * 15) / 1200 ∧ yT (qp ∪ qs) = 30 := ⟨q_T.2.2.2, q_T.2.2.1⟩
/-- Trikotniku pripisano 2h/3 (od vrha) bi dalo vrstni red polkrog, pravokotnik, trikotnik.
trditev: UNI-UMFS-MEH1/tezisce#kviz-vrh
besedilo: »Tako dobiš, če trikotniku pripišeš $2h/3$, merjeno od vrha namesto od osnovnice. Od osnovnice je $h/3$.« -/
theorem kviz_vrh {b h : ℝ} (t : ℝ) (hb : 0 < b) (hh : 0 < h) : (xT (polk h) < yT (prav 0 b 0 h) ∧ yT (prav 0 b 0 h) < 2 * h / 3) ∧
    h - yT (trik 0 b h t) = 2 * h / 3 ∧ yT (trik 0 b h t) = h / 3 := by
  have hp := pi_meji
  rw [(polk_T hh).2.2.2, (prav_T hb hh).2.2, (trik_T 0 t hb hh).2.2.2.2, zero_add]
  refine ⟨⟨?_, by linarith⟩, by ring, rfl⟩
  rw [div_lt_iff₀ (by linarith)]; nlinarith
example := kviz_vrh (b := 1) (h := 2) 0 (by norm_num) (by norm_num)
/-- Trikotnik in polkrog imata težišče nižje od h/2.
trditev: UNI-UMFS-MEH1/tezisce#kviz-polovica
besedilo: »$h/2$ velja le za pravokotnik. Pri trikotniku in polkrogu je spodaj več ploščine, zato je težišče nižje.« -/
theorem kviz_polovica {b h : ℝ} (t : ℝ) (hb : 0 < b) (hh : 0 < h) : yT (prav 0 b 0 h) = h / 2 ∧ yT (trik 0 b h t) < h / 2 ∧ xT (polk h) < h / 2 := by
  have := (kviz_vrh t hb hh).1.1
  rw [(prav_T hb hh).2.2, zero_add] at this ⊢
  exact ⟨rfl, by rw [(trik_T 0 t hb hh).2.2.2.2]; linarith, this⟩
example := kviz_polovica (b := 1) (h := 2) 0 (by norm_num) (by norm_num)
/-- Vrstni red višin težišč pri enaki višini h.
trditev: UNI-UMFS-MEH1/tezisce#kviz-vrstni-red
besedilo: »Trikotnik $h/3 \approx 0{,}33h$, polkrog $\dfrac{4h}{3\pi} \approx 0{,}42h$, pravokotnik $0{,}5h$.« -/
theorem kviz_vrstni_red {b h : ℝ} (t : ℝ) (hb : 0 < b) (hh : 0 < h) :
    (yT (trik 0 b h t) = h / 3 ∧ |yT (trik 0 b h t) / h - 0.33| < 0.005) ∧ (xT (polk h) = 4 * h / (3 * π) ∧ |xT (polk h) / h - 0.42| < 0.005) ∧
    yT (prav 0 b 0 h) = 0.5 * h ∧ yT (trik 0 b h t) < xT (polk h) ∧ xT (polk h) < yT (prav 0 b 0 h) := by
  have hp := pi_meji
  have e : 4 * h / (3 * π) / h = 4 / (3 * π) := by field_simp
  have k := (kviz_vrh t hb hh).1.1
  refine ⟨⟨(trik_T 0 t hb hh).2.2.2.2, ?_⟩, ⟨(polk_T hh).2.2.2, ?_⟩, by rw [(prav_T hb hh).2.2]; ring, ?_, k⟩
  · rw [(trik_T 0 t hb hh).2.2.2.2, show h / 3 / h = 1 / 3 by field_simp]; norm_num [abs_lt]
  · rw [(polk_T hh).2.2.2, e, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (by linarith), div_lt_iff₀ (by linarith)]
    constructor <;> linarith
  · rw [(trik_T 0 t hb hh).2.2.2.2, (polk_T hh).2.2.2, div_lt_div_iff₀ (by norm_num) (by linarith)]; nlinarith
example := kviz_vrstni_red (b := 1) (h := 2) 0 (by norm_num) (by norm_num)
/-- Prišteta luknja bi premaknila točko desno, proti luknji.
trditev: UNI-UMFS-MEH1/tezisce#kviz-pristeta
besedilo: »Tako dobiš, če ploščino luknje prišteješ. Luknja je odvzeta snov, zato ima negativno ploščino.« -/
theorem kviz_pristeta {S U : Set (ℝ × ℝ)} (hS : Lik S) (hU : Lik U) (hx : xT S < xT U) :
    xT S < (mom 0 0 S * xT S + mom 0 0 U * xT U) / (mom 0 0 S + mom 0 0 U) := by
  have h1 := hS.ploscina
  have h2 := hU.ploscina
  rw [lt_div_iff₀ (by positivity)]; nlinarith
example := kviz_pristeta plo_T.1 plo_T.2.1 (by rw [plo_T.2.2.2.2.2.1, plo_T.2.2.2.2.2.2.2.1]; norm_num)
/-- Luknja desno od središča: težišče se pomakne levo.
trditev: UNI-UMFS-MEH1/tezisce#kviz-levo
besedilo: »Težišče se pomakne stran od luknje.« -/
theorem kviz_levo {S U : Set (ℝ × ℝ)} (hS : Lik S) (hU : Lik U) (h : U ⊆ S) (hA : mom 0 0 U < mom 0 0 S) (hx : xT S < xT U) : xT (S \ U) < xT S :=
  (luknja hS hU h hA).2.2.1 hx
example := kviz_levo plo_T.1 plo_T.2.1 plo_T.2.2.1 (by rw [plo_T.2.2.2.1, plo_T.2.2.2.2.1]; linarith [pi_meji.2])
  (by rw [plo_T.2.2.2.2.2.1, plo_T.2.2.2.2.2.2.2.1]; norm_num)
/-- pomozno – cev iz pravokotnika [3, 5] × [0, 10] -/
theorem cev : mom 0 0 (prav 3 5 0 10) = 20 ∧ xT (prav 3 5 0 10) = 4 ∧ pros (Vrt (prav 3 5 0 10)) = 2 * π * 4 * 20 := by
  have a := prav_T (a := 3) (b := 5) (c := 0) (d := 10) (by norm_num) (by norm_num)
  have h1 : mom 0 0 (prav 3 5 0 10) = 20 := by rw [a.1]; norm_num
  have h2 : xT (prav 3 5 0 10) = 4 := by rw [a.2.1]; norm_num
  exact ⟨h1, h2, by rw [guldin (prav_lik (by norm_num) (by norm_num)) (fun p hp => by linarith [hp.1.1]), h1, h2]⟩
/-- Razdalja bližjega roba da 377, kar ni prostornina.
trditev: UNI-UMFS-MEH1/tezisce#kviz-rob
besedilo: »Vzel si razdaljo bližjega roba ($3\,\text{cm}$), v pravilo pa spada razdalja težišča lika.« -/
theorem kviz_rob : |2 * π * 3 * mom 0 0 (prav 3 5 0 10) - 377| < 0.5 ∧ 2 * π * 3 * mom 0 0 (prav 3 5 0 10) ≠ pros (Vrt (prav 3 5 0 10)) ∧ xT (prav 3 5 0 10) ≠ 3 := by
  have hp := pi_meji
  rw [cev.1, cev.2.1, cev.2.2]
  exact ⟨by rw [abs_lt]; constructor <;> linarith, fun e => by linarith, by norm_num⟩
/-- Pozabljen faktor 2 da 251.
trditev: UNI-UMFS-MEH1/tezisce#kviz-faktor
besedilo: »Pozabil si faktor $2$: pot težišča je cela krožnica $2\pi r_T$, ne $\pi r_T$.« -/
theorem kviz_faktor : |π * xT (prav 3 5 0 10) * mom 0 0 (prav 3 5 0 10) - 251| < 0.5 ∧
    π * xT (prav 3 5 0 10) * mom 0 0 (prav 3 5 0 10) = pros (Vrt (prav 3 5 0 10)) / 2 := by
  have hp := pi_meji
  rw [cev.1, cev.2.1, cev.2.2]
  exact ⟨by rw [abs_lt]; constructor <;> linarith, by ring⟩
/-- Razdalja oddaljenega roba da 628; težišče je pri 4.
trditev: UNI-UMFS-MEH1/tezisce#kviz-oddaljeni
besedilo: »Vzel si razdaljo bolj oddaljenega roba ($5\,\text{cm}$). Težišče lika je na sredini, pri $4\,\text{cm}$.« -/
theorem kviz_oddaljeni : |2 * π * 5 * mom 0 0 (prav 3 5 0 10) - 628| < 0.5 ∧ 2 * π * 5 * mom 0 0 (prav 3 5 0 10) ≠ pros (Vrt (prav 3 5 0 10)) ∧
    xT (prav 3 5 0 10) = 4 := by
  have hp := pi_meji
  rw [cev.1, cev.2.1, cev.2.2]
  exact ⟨by rw [abs_lt]; constructor <;> linarith, fun e => by linarith, rfl⟩
/-- Pravi izid in preveritev z razliko valjev.
trditev: UNI-UMFS-MEH1/tezisce#kviz-cev
besedilo: »$r_T = 4\,\text{cm}$, $A = 20\,\text{cm}^2$, $V = 2\pi \cdot 4 \cdot 20 = 160\pi \approx 503\,\text{cm}^3$. Preveritev: $\pi(5^2 - 3^2)\cdot 10 = 160\pi$.« -/
theorem kviz_cev : xT (prav 3 5 0 10) = 4 ∧ mom 0 0 (prav 3 5 0 10) = 20 ∧ pros (Vrt (prav 3 5 0 10)) = 2 * π * 4 * 20 ∧ 2 * π * 4 * 20 = 160 * π ∧
    |160 * π - 503| < 0.5 ∧ pros (Vrt (prav 0 5 0 10)) - pros (Vrt (prav 0 3 0 10)) = π * (5 ^ 2 - 3 ^ 2) * 10 ∧ π * (5 ^ 2 - 3 ^ 2) * 10 = 160 * π := by
  have hp := pi_meji
  refine ⟨cev.2.1, cev.1, cev.2.2, by ring, by rw [abs_lt]; constructor <;> linarith, ?_, by ring⟩
  rw [guldin (prav_lik (by norm_num) (by norm_num)) (fun p hp => hp.1.1), guldin (prav_lik (by norm_num) (by norm_num)) (fun p hp => hp.1.1),
    (prav_T (by norm_num) (by norm_num)).1, (prav_T (by norm_num) (by norm_num)).2.1, (prav_T (by norm_num) (by norm_num)).1,
    (prav_T (by norm_num) (by norm_num)).2.1]; ring

end Evklid.Lekcije.UNI_UMFS_MEH1.Tezisce
