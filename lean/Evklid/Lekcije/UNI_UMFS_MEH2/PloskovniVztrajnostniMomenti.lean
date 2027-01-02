/-
vir: content/lessons/UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti.md
sha256: dd8ee4b881167e5bb67070cd98dfafa63e2110ca2745306b3716f166072546ae
Model: prerez je omejena merljiva množica v ravnini (y, z) ⊂ ℝ × ℝ s ploščino > 0 (`Lik`), vse količine so integrali po njej (Lebesgueova mera):
`Iy S c` = ∫ (z − c)² dA glede na os z = c, `Iz S c` = ∫ (y − c)² dA glede na os y = c, `Iyz`, `Sy`, težišče (`yT`, `zT`). Osi, zasukani za φ od y proti z okrog
točke O, dajo `Iz1` = ∫ z′² dA in `D1` = ∫ y′z′ dA. Simetrijska os je navpična (`SimN`) ali poljubno zasukana (`SimO`). Sestavljeni prerezi so unije pravokotnikov, ki se stikajo na robu. Skrajna razdalja `Skrajna` je največja
vrednost razdalje na prerezu, `Wo` = I/e, napetost v vlaknu je M·z/I (iz lekcije o upogibu, predpostavka). Dolžine so v enoti primera (mm ali cm), moment v N mm,
napetost v MPa. Zapisi z »=« pri zaokroženih vrednostih so dokazani kot »≈« z mejo na zapisana mesta; W₁ = 44,66 je količnik zaokroženih 282,63 / 6,328.
Ni v Leanu: enote (mm⁴, cm⁴), gole definicije (S_y, I_y, I_yz, I_s, R, W), risba trakov, zapognjena pločevina, rebra, valovita lepenka, zakaj material daleč od osi
nosi več (zgodba), elastični modul, ujemanje polarnega momenta s torzijo, besedila nalog in navodila za izpit.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option linter.unnecessarySeqFocus false

namespace Evklid.Lekcije.UNI_UMFS_MEH2.PloskovniVztrajnostniMomenti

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


/-! ## Količine prereza -/
/-- Prerez: omejena merljiva množica s pozitivno ploščino. -/
structure Lik (S : Set (ℝ × ℝ)) : Prop where
  merljiv : MeasurableSet S
  omejen : Bornology.IsBounded S
  ploscina : 0 < mom 0 0 S
/-- Statični moment glede na vodoravno os z = c. -/ noncomputable def Sy (S : Set (ℝ × ℝ)) (c : ℝ) : ℝ := ∫ p in S, (p.2 - c)
/-- Vztrajnostni moment glede na vodoravno os z = c. -/ noncomputable def Iy (S : Set (ℝ × ℝ)) (c : ℝ) : ℝ := ∫ p in S, (p.2 - c) ^ 2
/-- Vztrajnostni moment glede na navpično os y = c. -/ noncomputable def Iz (S : Set (ℝ × ℝ)) (c : ℝ) : ℝ := ∫ p in S, (p.1 - c) ^ 2
/-- Deviacijski moment glede na osi y = a, z = c. -/ noncomputable def Iyz (S : Set (ℝ × ℝ)) (a c : ℝ) : ℝ := ∫ p in S, (p.1 - a) * (p.2 - c)
/-- Koordinati težišča. -/ noncomputable def yT (S : Set (ℝ × ℝ)) : ℝ := mom 1 0 S / mom 0 0 S
@[inherit_doc yT] noncomputable def zT (S : Set (ℝ × ℝ)) : ℝ := mom 0 1 S / mom 0 0 S
/-- Vztrajnostni moment glede na os y′ skozi (a, c), zasukano za φ: ∫ z′² dA. -/ noncomputable def Iz1 (S : Set (ℝ × ℝ)) (a c φ : ℝ) : ℝ := ∫ p in S, (-(p.1 - a) * sin φ + (p.2 - c) * cos φ) ^ 2
/-- Deviacijski moment glede na zasukani osi: ∫ y′ z′ dA. -/ noncomputable def D1 (S : Set (ℝ × ℝ)) (a c φ : ℝ) : ℝ :=
  ∫ p in S, ((p.1 - a) * cos φ + (p.2 - c) * sin φ) * (-(p.1 - a) * sin φ + (p.2 - c) * cos φ)
/-- Srednja vrednost I_s in polmer R. -/ noncomputable def Is (S : Set (ℝ × ℝ)) (a c : ℝ) : ℝ := (Iy S c + Iz S a) / 2
@[inherit_doc Is] noncomputable def Rk (S : Set (ℝ × ℝ)) (a c : ℝ) : ℝ := √(((Iy S c - Iz S a) / 2) ^ 2 + Iyz S a c ^ 2)
/-- e je največja razdalja |f p| točk prereza od nevtralne osi. -/ def Skrajna (S : Set (ℝ × ℝ)) (f : ℝ × ℝ → ℝ) (e : ℝ) : Prop := IsGreatest ((fun p => |f p|) '' S) e
/-- pomozno -/ theorem Iy_mom {S : Set (ℝ × ℝ)} (h : Bornology.IsBounded S) (c : ℝ) : Iy S c = mom 0 2 S - 2 * c * mom 0 1 S + c ^ 2 * mom 0 0 S := by
  simp only [Iy, mom, ← MeasureTheory.integral_const_mul]
  rw [← MeasureTheory.integral_sub (zv_int h (by fun_prop)) (zv_int h (by fun_prop)),
    ← MeasureTheory.integral_add (zv_int h (by fun_prop)) (zv_int h (by fun_prop))]
  congr 1; funext p; ring
/-- pomozno -/ theorem Iz_mom {S : Set (ℝ × ℝ)} (h : Bornology.IsBounded S) (c : ℝ) : Iz S c = mom 2 0 S - 2 * c * mom 1 0 S + c ^ 2 * mom 0 0 S := by
  simp only [Iz, mom, ← MeasureTheory.integral_const_mul]
  rw [← MeasureTheory.integral_sub (zv_int h (by fun_prop)) (zv_int h (by fun_prop)),
    ← MeasureTheory.integral_add (zv_int h (by fun_prop)) (zv_int h (by fun_prop))]
  congr 1; funext p; ring
/-- pomozno -/ theorem Iyz_mom {S : Set (ℝ × ℝ)} (h : Bornology.IsBounded S) (a c : ℝ) :
    Iyz S a c = mom 1 1 S - c * mom 1 0 S - a * mom 0 1 S + a * c * mom 0 0 S := by
  simp only [Iyz, mom, ← MeasureTheory.integral_const_mul]
  rw [← MeasureTheory.integral_sub (zv_int h (by fun_prop)) (zv_int h (by fun_prop)),
    ← MeasureTheory.integral_sub (zv_int h (by fun_prop)) (zv_int h (by fun_prop)),
    ← MeasureTheory.integral_add (zv_int h (by fun_prop)) (zv_int h (by fun_prop))]
  congr 1; funext p; ring
/-- pomozno -/ theorem Sy_mom {S : Set (ℝ × ℝ)} (h : Bornology.IsBounded S) (c : ℝ) : Sy S c = mom 0 1 S - c * mom 0 0 S := by
  simp only [Sy, mom, ← MeasureTheory.integral_const_mul]
  rw [← MeasureTheory.integral_sub (zv_int h (by fun_prop)) (zv_int h (by fun_prop))]
  congr 1; funext p; ring
/-- pomozno -/ theorem zasuk {S : Set (ℝ × ℝ)} (h : Bornology.IsBounded S) (a c φ : ℝ) :
    Iz1 S a c φ = Iy S c * cos φ ^ 2 + Iz S a * sin φ ^ 2 - 2 * Iyz S a c * sin φ * cos φ ∧
      D1 S a c φ = (Iy S c - Iz S a) * sin φ * cos φ + Iyz S a c * (cos φ ^ 2 - sin φ ^ 2) := by
  constructor
  · rw [show Iy S c * cos φ ^ 2 + Iz S a * sin φ ^ 2 - 2 * Iyz S a c * sin φ * cos φ =
      cos φ ^ 2 * Iy S c + sin φ ^ 2 * Iz S a - 2 * sin φ * cos φ * Iyz S a c by ring]
    simp only [Iz1, Iy, Iz, Iyz, ← MeasureTheory.integral_const_mul]
    rw [← MeasureTheory.integral_add (zv_int h (by fun_prop)) (zv_int h (by fun_prop)),
      ← MeasureTheory.integral_sub (zv_int h (by fun_prop)) (zv_int h (by fun_prop))]
    congr 1; funext p; ring
  · rw [show (Iy S c - Iz S a) * sin φ * cos φ + Iyz S a c * (cos φ ^ 2 - sin φ ^ 2) =
      sin φ * cos φ * Iy S c - sin φ * cos φ * Iz S a + (cos φ ^ 2 - sin φ ^ 2) * Iyz S a c by ring]
    simp only [D1, Iy, Iz, Iyz, ← MeasureTheory.integral_const_mul]
    rw [← MeasureTheory.integral_sub (zv_int h (by fun_prop)) (zv_int h (by fun_prop)),
      ← MeasureTheory.integral_add (zv_int h (by fun_prop)) (zv_int h (by fun_prop))]
    congr 1; funext p; ring
/-- pomozno -/ theorem zasuk2 {S : Set (ℝ × ℝ)} (h : Bornology.IsBounded S) (a c φ : ℝ) :
    Iz1 S a c φ = Is S a c + (Iy S c - Iz S a) / 2 * cos (2 * φ) - Iyz S a c * sin (2 * φ) ∧
      D1 S a c φ = (Iy S c - Iz S a) / 2 * sin (2 * φ) + Iyz S a c * cos (2 * φ) := by
  have k := sin_sq_add_cos_sq φ
  rw [(zasuk h a c φ).1, (zasuk h a c φ).2, Is, cos_two_mul, sin_two_mul]
  exact ⟨by linear_combination Iz S a * k, by linear_combination -Iyz S a c * k⟩
/-- pomozno -/ theorem steiner {S : Set (ℝ × ℝ)} (h : Lik S) (c : ℝ) : Iy S c = Iy S (zT S) + (zT S - c) ^ 2 * mom 0 0 S := by
  have e : mom 0 1 S = zT S * mom 0 0 S := (div_mul_cancel₀ _ h.ploscina.ne').symm
  rw [Iy_mom h.omejen, Iy_mom h.omejen, e]; ring
/-- pomozno -/ theorem steinerYZ {S : Set (ℝ × ℝ)} (h : Lik S) (a c : ℝ) :
    Iyz S a c = Iyz S (yT S) (zT S) + (yT S - a) * (zT S - c) * mom 0 0 S := by
  have e : mom 0 1 S = zT S * mom 0 0 S := (div_mul_cancel₀ _ h.ploscina.ne').symm
  have e' : mom 1 0 S = yT S * mom 0 0 S := (div_mul_cancel₀ _ h.ploscina.ne').symm
  rw [Iyz_mom h.omejen, Iyz_mom h.omejen, e, e']; ring
/-- pomozno -/ theorem staticni {S : Set (ℝ × ℝ)} (h : Lik S) (c : ℝ) : Sy S c = (zT S - c) * mom 0 0 S := by
  have e : mom 0 1 S = zT S * mom 0 0 S := (div_mul_cancel₀ _ h.ploscina.ne').symm
  rw [Sy_mom h.omejen, e]; ring
/-- pomozno -/ theorem Iy_poz {S : Set (ℝ × ℝ)} (h : Lik S) (c : ℝ) : 0 < Iy S c := by
  have h0 : 0 ≤ Iy S c := MeasureTheory.integral_nonneg fun p => sq_nonneg _
  refine h0.lt_of_ne fun e => ?_
  have h1 := (MeasureTheory.setIntegral_eq_zero_iff_of_nonneg_ae (Filter.Eventually.of_forall fun p => sq_nonneg _)
    (zv_int h.omejen (by fun_prop))).1 e.symm
  have h2 : MeasureTheory.volume (Set.univ ×ˢ {c} : Set (ℝ × ℝ)) = 0 := by
    rw [MeasureTheory.Measure.volume_eq_prod, MeasureTheory.Measure.prod_prod]; simp
  have h3 : MeasureTheory.volume S = 0 := by
    have h4 : ∀ᵐ p : ℝ × ℝ, p ∈ S → p ∈ (Set.univ ×ˢ {c} : Set (ℝ × ℝ)) := by
      filter_upwards [(MeasureTheory.ae_restrict_iff' h.merljiv).1 h1] with p hp hs
      have := pow_eq_zero_iff two_ne_zero |>.1 (hp hs)
      exact ⟨trivial, by simpa using sub_eq_zero.1 this⟩
    exact MeasureTheory.measure_mono_null_ae h4 h2
  have := h.ploscina
  rw [mom_ploscina, MeasureTheory.Measure.real, h3] at this
  simp at this
/-- pomozno -/ theorem prav_lik {a b c d : ℝ} (h1 : a < b) (h2 : c < d) : Lik (prav a b c d) := by
  refine ⟨prav_merljiv _ _ _ _, prav_omejen _ _ _ _, ?_⟩
  rw [mom_prav 0 0 h1.le h2.le]
  have := sub_pos.2 h1
  have := sub_pos.2 h2
  norm_num; positivity
/-- Unija dveh pravokotnikov, ki se stikata kvečjemu na robu.
pomozno -/
theorem unija_lik {S U : Set (ℝ × ℝ)} (hS : Lik S) (hU : Lik U) (h : MeasureTheory.AEDisjoint MeasureTheory.volume S U) : Lik (S ∪ U) :=
  ⟨hS.merljiv.union hU.merljiv, hS.omejen.union hU.omejen, by
    rw [mom_unija 0 0 h hU.merljiv hS.omejen hU.omejen]; exact add_pos hS.ploscina hU.ploscina⟩
/-- Pravokotnik širine b in višine h s težiščem v izhodišču. -/ noncomputable def Pr (b h : ℝ) : Set (ℝ × ℝ) := prav (-(b / 2)) (b / 2) (-(h / 2)) (h / 2)
/-- pomozno -/ theorem pr_lik {b h : ℝ} (hb : 0 < b) (hh : 0 < h) : Lik (Pr b h) := prav_lik (by linarith) (by linarith)
/-- pomozno -/ theorem pr_I {b h : ℝ} (hb : 0 < b) (hh : 0 < h) : mom 0 0 (Pr b h) = b * h ∧ yT (Pr b h) = 0 ∧ zT (Pr b h) = 0 ∧ Iy (Pr b h) 0 = b * h ^ 3 / 12 ∧
    Iz (Pr b h) 0 = h * b ^ 3 / 12 ∧ Iyz (Pr b h) 0 0 = 0 := by
  have e : ∀ i j : ℕ, mom i j (Pr b h) = _ := fun i j => mom_prav i j (by linarith) (by linarith)
  have o := (pr_lik hb hh).omejen
  rw [yT, zT, Iy_mom o, Iz_mom o, Iyz_mom o]
  simp only [e]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num <;> ring_nf <;> simp
/-- Največja upogibna napetost |M z / I| na prerezu, ki se upogiba okrog osi z = c. -/ def Najv (S : Set (ℝ × ℝ)) (c m s : ℝ) : Prop := IsGreatest ((fun p : ℝ × ℝ => |m * (p.2 - c) / Iy S c|) '' S) s
/-- Odpornostni moment I/e. -/ noncomputable def Wo (S : Set (ℝ × ℝ)) (c e : ℝ) : ℝ := Iy S c / e
/-- pomozno -/ theorem najv {S : Set (ℝ × ℝ)} (h : Lik S) {c e m s : ℝ} (hm : 0 ≤ m) (he : Skrajna S (fun p => p.2 - c) e) :
    Najv S c m s ↔ s = m / Wo S c e := by
  have hI := Iy_poz h c
  have k : Najv S c m (m / Wo S c e) := by
    have r : ∀ p : ℝ × ℝ, |m * (p.2 - c) / Iy S c| = m * |p.2 - c| / Iy S c := fun p => by
      rw [abs_div, abs_mul, abs_of_nonneg hm, abs_of_pos hI]
    obtain ⟨⟨p, hp, hq⟩, h2⟩ := he
    have w : m / Wo S c e = m * e / Iy S c := by rw [Wo]; field_simp
    refine ⟨⟨p, hp, ?_⟩, ?_⟩
    · simp only [] at hq ⊢; rw [r, hq, w]
    · rintro _ ⟨q, hq, rfl⟩
      simp only []; rw [r, w]
      have := h2 ⟨q, hq, rfl⟩
      simp only [] at this
      gcongr
  exact ⟨fun h => h.unique k, fun h => h ▸ k⟩
/-- pomozno -/ theorem pr_e {b h : ℝ} (hb : 0 < b) (hh : 0 < h) : Skrajna (Pr b h) (fun p => p.2 - 0) (h / 2) := by
  constructor
  · exact ⟨(0, h / 2), ⟨⟨by simp; linarith, by simp; linarith⟩, ⟨by simp; linarith, by simp⟩⟩, by simp; linarith⟩
  · rintro _ ⟨p, hp, rfl⟩
    have := hp.2
    simp only [sub_zero]; exact abs_le.2 ⟨this.1, this.2⟩
/-- pomozno -/ theorem pr_W {b h : ℝ} (hb : 0 < b) (hh : 0 < h) : Wo (Pr b h) 0 (h / 2) = b * h ^ 2 / 6 := by
  rw [Wo, (pr_I hb hh).2.2.2.1]; field_simp; ring
/-- pomozno -/ theorem pr_najv {b h m s : ℝ} (hb : 0 < b) (hh : 0 < h) (hm : 0 ≤ m) : Najv (Pr b h) 0 m s ↔ s = m / (b * h ^ 2 / 6) := by
  rw [najv (pr_lik hb hh) hm (pr_e hb hh), pr_W hb hh]
/-- Prerez, zrcalno simetričen glede na navpično os y = a. -/ def SimN (S : Set (ℝ × ℝ)) (a : ℝ) : Prop := ∀ y z, (2 * a - y, z) ∈ S ↔ (y, z) ∈ S
/-- pomozno -/ theorem simN {S : Set (ℝ × ℝ)} {a : ℝ} (h : SimN S a) (f : ℝ × ℝ → ℝ) : ∫ p in S, f (2 * a - p.1, p.2) = ∫ p in S, f p := by
  have m := (MeasureTheory.Measure.measurePreserving_sub_left (MeasureTheory.volume : MeasureTheory.Measure ℝ) (2 * a)).prod
    (MeasureTheory.MeasurePreserving.id (MeasureTheory.volume : MeasureTheory.Measure ℝ))
  have := m.setIntegral_preimage_emb
    ((MeasurableEquiv.subLeft (2 * a)).prodCongr (MeasurableEquiv.refl ℝ)).measurableEmbedding f S
  rw [show (Prod.map (fun x => 2 * a - x) id ⁻¹' S) = S from Set.ext fun p => h p.1 p.2] at this
  exact this
/-- pomozno -/ theorem sim_nic {S : Set (ℝ × ℝ)} {a : ℝ} (h : SimN S a) (hS : Lik S) (c : ℝ) : Iyz S a c = 0 ∧ yT S = a := by
  constructor
  · have := simN h fun p => (p.1 - a) * (p.2 - c)
    simp only [] at this
    rw [show (fun p : ℝ × ℝ => (2 * a - p.1 - a) * (p.2 - c)) = fun p => -((p.1 - a) * (p.2 - c)) by funext p; ring,
      MeasureTheory.integral_neg] at this
    rw [Iyz]; linarith
  · have := simN h fun p => p.1 - a
    simp only [] at this
    rw [show (fun p : ℝ × ℝ => 2 * a - p.1 - a) = fun p => -(p.1 - a) by funext p; ring, MeasureTheory.integral_neg] at this
    have e : ∫ p in S, (p.1 - a) = mom 1 0 S - a * mom 0 0 S := by
      simp only [mom, ← MeasureTheory.integral_const_mul]
      rw [← MeasureTheory.integral_sub (zv_int hS.omejen (by fun_prop)) (zv_int hS.omejen (by fun_prop))]
      congr 1; funext p; ring
    rw [yT, div_eq_iff hS.ploscina.ne']; linarith
/-- Zrcaljenje čez os y′, ki gre skozi (a, c) in je od osi y zasukana za φ. -/
noncomputable def zrc (a c φ : ℝ) (p : ℝ × ℝ) : ℝ × ℝ := (a + (p.1 - a) * cos (2 * φ) + (p.2 - c) * sin (2 * φ), c + (p.1 - a) * sin (2 * φ) - (p.2 - c) * cos (2 * φ))
/-- Prerez, zrcalno simetričen glede na os skozi (a, c) pod kotom φ (φ = 0 vodoravna, φ = π/2 navpična). -/
def SimO (S : Set (ℝ × ℝ)) (a c φ : ℝ) : Prop := ∀ y z, zrc a c φ (y, z) ∈ S ↔ (y, z) ∈ S
/-- pomozno -/ theorem zrc_zrc (a c φ : ℝ) : Function.Involutive (zrc a c φ) := fun p => by
  have k := sin_sq_add_cos_sq (2 * φ)
  exact Prod.ext (by simp only [zrc]; linear_combination (p.1 - a) * k) (by simp only [zrc]; linear_combination (p.2 - c) * k)
/-- pomozno – zrcaljenje ohranja ploščino -/
theorem zrc_mera (a c φ : ℝ) : MeasureTheory.MeasurePreserving (zrc a c φ) MeasureTheory.volume MeasureTheory.volume := by
  let A : (ℝ × ℝ) →ₗ[ℝ] ℝ × ℝ := Matrix.toLin (Module.Basis.finTwoProd ℝ) (Module.Basis.finTwoProd ℝ) !![cos (2 * φ), sin (2 * φ); sin (2 * φ), -cos (2 * φ)]
  have d : LinearMap.det A = -1 := by
    rw [LinearMap.det_toLin, Matrix.det_fin_two_of]; linear_combination -sin_sq_add_cos_sq (2 * φ)
  have hA : MeasureTheory.MeasurePreserving A MeasureTheory.volume MeasureTheory.volume := by
    refine ⟨(LinearMap.continuous_of_finiteDimensional A).measurable, ?_⟩
    rw [MeasureTheory.Measure.map_linearMap_addHaar_eq_smul_addHaar _ (by rw [d]; norm_num), d]; norm_num
  have e : zrc a c φ = fun p => A p + (zrc a c φ 0) := by
    funext p
    rw [show A p = _ from Matrix.toLin_finTwoProd_apply _ _ _ _ p]
    refine Prod.ext ?_ ?_ <;> simp only [zrc, Prod.fst_add, Prod.snd_add, Prod.fst_zero, Prod.snd_zero] <;> ring
  rw [e]
  exact (MeasureTheory.measurePreserving_add_right MeasureTheory.volume _).comp hA
/-- pomozno -/ theorem simO {S : Set (ℝ × ℝ)} {a c φ : ℝ} (h : SimO S a c φ) (f : ℝ × ℝ → ℝ) : ∫ p in S, f (zrc a c φ p) = ∫ p in S, f p := by
  have := (zrc_mera a c φ).setIntegral_preimage_emb (MeasurableEquiv.ofInvolutive _ (zrc_zrc a c φ) (zrc_mera a c φ).measurable).measurableEmbedding f S
  rwa [show zrc a c φ ⁻¹' S = S from Set.ext fun p => h p.1 p.2] at this
/-- pomozno – koordinati y′, z′ zrcalne točke: y′ ostane, z′ spremeni predznak -/
theorem zrc_os (a c φ : ℝ) (p : ℝ × ℝ) : ((zrc a c φ p).1 - a) * cos φ + ((zrc a c φ p).2 - c) * sin φ = (p.1 - a) * cos φ + (p.2 - c) * sin φ ∧
    -((zrc a c φ p).1 - a) * sin φ + ((zrc a c φ p).2 - c) * cos φ = -(-(p.1 - a) * sin φ + (p.2 - c) * cos φ) := by
  have k := sin_sq_add_cos_sq φ
  simp only [zrc]; rw [cos_two_mul, sin_two_mul]
  exact ⟨by linear_combination 2 * (p.1 - a) * cos φ * k, by linear_combination -2 * (p.2 - c) * cos φ * k⟩
/-- pomozno – vsaka simetrijska os (tudi poševna) je glavna os skozi vsako svojo točko in gre skozi težišče -/
theorem os_nic {S : Set (ℝ × ℝ)} {a c φ : ℝ} (h : SimO S a c φ) : D1 S a c φ = 0 ∧ (Lik S → -(yT S - a) * sin φ + (zT S - c) * cos φ = 0 ∧ D1 S (yT S) (zT S) φ = 0) := by
  have n : ∀ {a c : ℝ}, SimO S a c φ → D1 S a c φ = 0 := fun {a c} h => by
    have := simO h fun p => ((p.1 - a) * cos φ + (p.2 - c) * sin φ) * (-(p.1 - a) * sin φ + (p.2 - c) * cos φ)
    simp only [(zrc_os a c φ _).1, (zrc_os a c φ _).2, mul_neg] at this
    rw [MeasureTheory.integral_neg] at this
    rw [D1]; linarith
  refine ⟨n h, fun hS => ?_⟩
  have t : -(yT S - a) * sin φ + (zT S - c) * cos φ = 0 := by
    have := simO h fun p => -(p.1 - a) * sin φ + (p.2 - c) * cos φ
    simp only [(zrc_os a c φ _).2] at this
    rw [MeasureTheory.integral_neg] at this
    have e : ∫ p in S, (-(p.1 - a) * sin φ + (p.2 - c) * cos φ) = -sin φ * mom 1 0 S + cos φ * mom 0 1 S + (a * sin φ - c * cos φ) * mom 0 0 S := by
      simp only [mom, ← MeasureTheory.integral_const_mul]
      rw [← MeasureTheory.integral_add (zv_int hS.omejen (by fun_prop)) (zv_int hS.omejen (by fun_prop)),
        ← MeasureTheory.integral_add (zv_int hS.omejen (by fun_prop)) (zv_int hS.omejen (by fun_prop))]
      congr 1; funext p; ring
    have m := hS.ploscina.ne'
    rw [yT, zT]; field_simp; linarith
  refine ⟨t, n fun y z => ?_⟩
  rw [← h y z, show zrc (yT S) (zT S) φ (y, z) = zrc a c φ (y, z) from ?_]
  have k := sin_sq_add_cos_sq φ
  refine Prod.ext ?_ ?_ <;> simp only [zrc] <;> rw [cos_two_mul, sin_two_mul]
  · linear_combination -2 * sin φ * t - 2 * (yT S - a) * k
  · linear_combination 2 * cos φ * t
/-- pomozno -/ theorem kv : Lik (Pr 6 6) ∧ Iy (Pr 6 6) 0 = 108 ∧ Iz (Pr 6 6) 0 = 108 ∧ Iyz (Pr 6 6) 0 0 = 0 := by
  have := pr_I (b := 6) (h := 6) (by norm_num) (by norm_num)
  refine ⟨pr_lik (by norm_num) (by norm_num), ?_, ?_, this.2.2.2.2.2⟩
  · rw [this.2.2.2.1]; norm_num
  · rw [this.2.2.2.2.1]; norm_num
/-- pomozno -/ theorem kv_os : SimO (Pr 6 6) 0 0 (π / 4) := fun y z => by
  simp only [zrc, show 2 * (π / 4) = π / 2 by ring, cos_pi_div_two, sin_pi_div_two, Pr, prav, Set.mem_prod, Set.mem_Icc]; ring_nf
  exact and_comm
/-- pomozno – največja napetost |M z′ / I′| pri upogibu okrog zasukane osi -/
theorem najv_os {S : Set (ℝ × ℝ)} {f : ℝ × ℝ → ℝ} {e m I : ℝ} (hI : 0 < I) (hm : 0 ≤ m) (he : Skrajna S f e) : IsGreatest ((fun p => |m * f p / I|) '' S) (m / (I / e)) := by
  have r : ∀ p, |m * f p / I| = m * |f p| / I := fun p => by rw [abs_div, abs_mul, abs_of_nonneg hm, abs_of_pos hI]
  obtain ⟨⟨p, hp, hq⟩, h2⟩ := he
  rw [div_div_eq_mul_div]
  refine ⟨⟨p, hp, ?_⟩, ?_⟩
  · simp only [] at hq ⊢; rw [r, hq]
  · rintro _ ⟨q, hq, rfl⟩
    have := h2 ⟨q, hq, rfl⟩
    simp only [] at this ⊢; rw [r]; gcongr
/-- pomozno -/ theorem krog (A B p q : ℝ) (h : p ^ 2 + q ^ 2 = 1) : |A * p - B * q| ≤ √(A ^ 2 + B ^ 2) := by
  refine Real.abs_le_sqrt ?_
  have : (A * p - B * q) ^ 2 + (A * q + B * p) ^ 2 = A ^ 2 + B ^ 2 := by linear_combination (A ^ 2 + B ^ 2) * h
  linarith [sq_nonneg (A * q + B * p)]
/-- Za vsak (A, B) obstaja kot, pri katerem je A cos 2φ − B sin 2φ = √(A² + B²) in A sin 2φ + B cos 2φ = 0.
pomozno -/
theorem kot (A B : ℝ) : ∃ φ : ℝ, A * cos (2 * φ) - B * sin (2 * φ) = √(A ^ 2 + B ^ 2) ∧ A * sin (2 * φ) + B * cos (2 * φ) = 0 := by
  refine ⟨-Complex.arg ⟨A, B⟩ / 2, ?_⟩
  have n : ‖(⟨A, B⟩ : ℂ)‖ = √(A ^ 2 + B ^ 2) := by rw [Complex.norm_def, Complex.normSq_mk]; congr 1; ring
  have c := Complex.norm_mul_cos_arg ⟨A, B⟩
  have s := Complex.norm_mul_sin_arg ⟨A, B⟩
  have k := sin_sq_add_cos_sq (Complex.arg ⟨A, B⟩)
  rw [n] at c s
  rw [mul_div_cancel₀ _ two_ne_zero, cos_neg, sin_neg]
  simp only [] at c s
  constructor
  · linear_combination (-cos (Complex.arg ⟨A, B⟩)) * c - sin (Complex.arg ⟨A, B⟩) * s + √(A ^ 2 + B ^ 2) * k
  · linear_combination (sin (Complex.arg ⟨A, B⟩)) * c - cos (Complex.arg ⟨A, B⟩) * s
/-- pomozno -/ theorem glavna {S : Set (ℝ × ℝ)} (h : Bornology.IsBounded S) (a c : ℝ) :
    IsGreatest (Set.range (Iz1 S a c)) (Is S a c + Rk S a c) ∧ IsLeast (Set.range (Iz1 S a c)) (Is S a c - Rk S a c) := by
  obtain ⟨φ, h1, h2⟩ := kot ((Iy S c - Iz S a) / 2) (Iyz S a c)
  have b : ∀ ψ, |Iz1 S a c ψ - Is S a c| ≤ Rk S a c := fun ψ => by
    rw [(zasuk2 h a c ψ).1]
    have := krog ((Iy S c - Iz S a) / 2) (Iyz S a c) _ _ (cos_sq_add_sin_sq (2 * ψ))
    rw [Rk]; convert this using 2; ring
  refine ⟨⟨⟨φ, ?_⟩, ?_⟩, ⟨⟨φ + π / 2, ?_⟩, ?_⟩⟩
  · rw [(zasuk2 h a c φ).1, Rk, ← h1]; ring
  · rintro _ ⟨ψ, rfl⟩; linarith [abs_le.1 (b ψ)]
  · rw [(zasuk2 h a c _).1, Rk, ← h1, mul_add, mul_div_cancel₀ _ two_ne_zero, cos_add_pi, sin_add_pi]; ring
  · rintro _ ⟨ψ, rfl⟩; linarith [abs_le.1 (b ψ)]
/-- pomozno -/ theorem krog2 {S : Set (ℝ × ℝ)} (h : Bornology.IsBounded S) (a c φ : ℝ) : (Iz1 S a c φ - Is S a c) ^ 2 + D1 S a c φ ^ 2 = Rk S a c ^ 2 := by
  rw [(zasuk2 h a c φ).1, (zasuk2 h a c φ).2, Rk, Real.sq_sqrt (by positivity)]
  linear_combination (((Iy S c - Iz S a) / 2) ^ 2 + Iyz S a c ^ 2) * sin_sq_add_cos_sq (2 * φ)
/-- pomozno -/ theorem tan_pogoj {S : Set (ℝ × ℝ)} (h : Bornology.IsBounded S) (a c φ : ℝ) (hI : Iz S a - Iy S c ≠ 0) :
    D1 S a c φ = 0 ↔ cos (2 * φ) ≠ 0 ∧ tan (2 * φ) = 2 * Iyz S a c / (Iz S a - Iy S c) := by
  rw [(zasuk2 h a c φ).2]
  constructor
  · intro e
    have hc : cos (2 * φ) ≠ 0 := fun hc => by
      have hs : sin (2 * φ) ≠ 0 := fun hs => by have := sin_sq_add_cos_sq (2 * φ); rw [hs, hc] at this; norm_num at this
      rw [hc, mul_zero, add_zero] at e
      exact (mul_ne_zero (fun k => hI (by linarith)) hs) e
    exact ⟨hc, by rw [tan_eq_sin_div_cos, div_eq_div_iff hc hI]; linarith⟩
  · rintro ⟨hc, e⟩
    rw [tan_eq_sin_div_cos, div_eq_div_iff hc hI] at e; linarith
/-- pomozno -/ theorem kor (x a e : ℝ) (h1 : 0 ≤ a - e) (h2 : (a - e) ^ 2 < x) (h3 : x < (a + e) ^ 2) (h0 : 0 < e) : |√x - a| < e := by
  rw [abs_lt]
  constructor
  · linarith [Real.lt_sqrt_of_sq_lt h2]
  · linarith [(Real.sqrt_lt' (by linarith : 0 < a + e)).2 h3]
/-- pomozno -/ theorem pr_sim (b h : ℝ) : SimN (Pr b h) 0 := by
  intro y z; simp only [Pr, prav, Set.mem_prod, Set.mem_Icc]
  constructor <;> rintro ⟨⟨h1, h2⟩, h3⟩ <;> exact ⟨⟨by linarith, by linarith⟩, h3⟩

/-! ## Razlaga -/
/-- Statični moment glede na težiščno os je 0, in to je edina taka vodoravna os.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#staticni-tezisce
besedilo: »Glede na težiščno os se izničijo, zato je tam $S_y = 0$.« -/
theorem staticni_tezisce {S : Set (ℝ × ℝ)} (h : Lik S) (c : ℝ) : Sy S (zT S) = 0 ∧ (Sy S c = 0 ↔ c = zT S) := by
  rw [staticni h, staticni h, sub_self, zero_mul, mul_eq_zero_iff_right h.ploscina.ne', sub_eq_zero]
  exact ⟨rfl, eq_comm⟩
example := staticni_tezisce (S := (Pr 30 3)) (pr_lik (by norm_num) (by norm_num)) 1
/-- Del pod osjo z = c prispeva nenegativno, celoten vztrajnostni moment pa je pri vsaki osi strogo pozitiven.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#vedno-pozitiven
besedilo: »Delčki pod osjo zato ne odštevajo, ampak prištevajo, in $I_y$ ni nikoli nič.« -/
theorem vedno_pozitiven {S : Set (ℝ × ℝ)} (h : Lik S) (c : ℝ) :
    0 ≤ Iy (S ∩ {p | p.2 < c}) c ∧ (∀ p ∈ S ∩ {p | p.2 < c}, 0 < (p.2 - c) ^ 2) ∧ Iy S c ≠ 0 :=
  ⟨MeasureTheory.integral_nonneg fun _ => sq_nonneg _, fun p hp => by have : p.2 < c := hp.2; exact sq_pos_of_neg (by linarith),
    (Iy_poz h c).ne'⟩
example := (vedno_pozitiven (S := (Pr 30 3)) (pr_lik (by norm_num) (by norm_num)) 0).2.1 ((0 : ℝ), (-1 : ℝ))
  (by simp only [Pr, prav, Set.mem_inter_iff, Set.mem_prod, Set.mem_Icc, Set.mem_ofPred_eq]; norm_num)
/-- Pravokotnik b × h glede na vodoravno težiščno os.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#pravokotnik
besedilo: »$$I_y = \frac{b h^3}{12}$$« -/
theorem pravokotnik {b h : ℝ} (hb : 0 < b) (hh : 0 < h) : zT (Pr b h) = 0 ∧ Iy (Pr b h) 0 = b * h ^ 3 / 12 :=
  ⟨(pr_I hb hh).2.2.1, (pr_I hb hh).2.2.2.1⟩
example := pravokotnik (b := 30) (h := 3) (by norm_num) (by norm_num)
/-- k-krat večja višina da k³-krat večji I, k-krat večja širina le k-krat večjega.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#potenci
besedilo: »Višina nastopa s tretjo potenco, širina le s prvo.« -/
theorem potenci {b h k : ℝ} (hb : 0 < b) (hh : 0 < h) (hk : 0 < k) :
    Iy (Pr b (k * h)) 0 = k ^ 3 * Iy (Pr b h) 0 ∧ Iy (Pr (k * b) h) 0 = k * Iy (Pr b h) 0 := by
  rw [(pravokotnik hb hh).2, (pravokotnik hb (mul_pos hk hh)).2, (pravokotnik (mul_pos hk hb) hh).2]
  constructor <;> ring
example := potenci (b := 30) (h := 3) (k := 2) (by norm_num) (by norm_num) (by norm_num)
/-- Ravnilo 30 × 3 leže in pokonci.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#ravnilo
besedilo: »$100$-krat. Ležeče: $b = 30$, $h = 3$, pokonci: $b = 3$, $h = 30$. Razmerje je $\dfrac{3 \cdot 30^3}{30 \cdot 3^3} = \left(\dfrac{30}{3}\right)^2 = 100$. Ploščina je obakrat $90\,\mathrm{mm^2}$.« -/
theorem ravnilo : Iy (Pr 3 30) 0 / Iy (Pr 30 3) 0 = 100 ∧ (3 * 30 ^ 3 / (30 * 3 ^ 3) : ℝ) = (30 / 3) ^ 2 ∧ ((30 / 3) ^ 2 : ℝ) = 100 ∧
    mom 0 0 (Pr 3 30) = 90 ∧ mom 0 0 (Pr 30 3) = 90 := by
  rw [(pr_I (by norm_num) (by norm_num)).1, (pr_I (by norm_num) (by norm_num)).1, (pravokotnik (by norm_num) (by norm_num)).2,
    (pravokotnik (by norm_num) (by norm_num)).2]; norm_num
/-- Statični moment je lahko pozitiven, negativen ali nič, vztrajnostni je vedno pozitiven.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#tabela-predznak
besedilo: »| predznak | $+$, $-$ ali $0$ | vedno $> 0$ |« -/
theorem tabela_predznak : (0 < Sy (Pr 1 1) (-1) ∧ Sy (Pr 1 1) 1 < 0 ∧ Sy (Pr 1 1) 0 = 0) ∧ ∀ S c, Lik S → 0 < Iy S c := by
  refine ⟨?_, fun S c h => Iy_poz h c⟩
  have h := pr_lik (b := 1) (h := 1) (by norm_num) (by norm_num)
  have e := pr_I (b := 1) (h := 1) (by norm_num) (by norm_num)
  rw [staticni h, staticni h, staticni h, e.1, e.2.2.1]; norm_num
example := tabela_predznak.2 (Pr 1 1) 0 (pr_lik (by norm_num) (by norm_num))
/-- Težiščna os: S_y = 0, I_y najmanjši.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#tabela-tezisce
besedilo: »| težiščna os | $S_y = 0$ | $I_y$ najmanjši« -/
theorem tabela_tezisce {S : Set (ℝ × ℝ)} (h : Lik S) : Sy S (zT S) = 0 ∧ IsLeast (Set.range (Iy S)) (Iy S (zT S)) := by
  refine ⟨(staticni_tezisce h 0).1, ⟨_, rfl⟩, ?_⟩
  rintro _ ⟨c, rfl⟩
  have := h.ploscina
  rw [steiner h c]; nlinarith [mul_nonneg (sq_nonneg (zT S - c)) this.le]
example := tabela_tezisce (S := (Pr 30 3)) (pr_lik (by norm_num) (by norm_num))
/-- Premik osi za a od težišča: statični moment dobi člen a·A, vztrajnostni a²·A.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#premik-osi
besedilo: »Pri statičnem momentu premik osi za $a$ prinese člen $a \cdot A$. Pri vztrajnostnem momentu se razdalja kvadrira, zato premik prinese $a^2 A$« -/
theorem premik_osi {S : Set (ℝ × ℝ)} (h : Lik S) (a : ℝ) :
    Sy S (zT S - a) = Sy S (zT S) + a * mom 0 0 S ∧ Iy S (zT S - a) = Iy S (zT S) + a ^ 2 * mom 0 0 S := by
  rw [staticni h, staticni h, steiner h (zT S - a)]; constructor <;> ring
example := premik_osi (S := (Pr 30 3)) (pr_lik (by norm_num) (by norm_num)) 2
/-- Steinerjev izrek: os z = c je od vzporedne težiščne osi oddaljena a = |z_T − c|.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#steinerjev-izrek
besedilo: »$$I_y = I_{y_T} + a^2 A$$« -/
theorem steinerjev_izrek {S : Set (ℝ × ℝ)} (h : Lik S) {a c : ℝ} (ha : a = |zT S - c|) : Iy S c = Iy S (zT S) + a ^ 2 * mom 0 0 S := by
  rw [ha, sq_abs]; exact steiner h c
example := steinerjev_izrek (S := (Pr 30 3)) (pr_lik (by norm_num) (by norm_num)) (c := 2) rfl
/-- Pri vsaki drugi vzporedni osi je I strogo večji kot pri težiščni.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#najmanjsi
besedilo: »Člen $a^2 A$ je vedno pozitiven, zato je med vsemi vzporednimi osmi težiščna os tista, glede na katero je $I$ najmanjši.« -/
theorem najmanjsi {S : Set (ℝ × ℝ)} (h : Lik S) {c : ℝ} (hc : c ≠ zT S) :
    0 < (zT S - c) ^ 2 * mom 0 0 S ∧ Iy S (zT S) < Iy S c := by
  have : 0 < (zT S - c) ^ 2 * mom 0 0 S := mul_pos (sq_pos_of_ne_zero (sub_ne_zero.2 hc.symm)) h.ploscina
  exact ⟨this, by rw [steiner h c]; linarith⟩
example := najmanjsi (S := (Pr 30 3)) (pr_lik (by norm_num) (by norm_num)) (c := 2)
  (by rw [(pr_I (by norm_num) (by norm_num)).2.2.1]; norm_num)
/-- pomozno -/ theorem sestav {ι : Type} [Fintype ι] {S : ι → Set (ℝ × ℝ)} (h : ∀ i, Lik (S i))
    (hd : Pairwise fun i j => MeasureTheory.AEDisjoint MeasureTheory.volume (S i) (S j)) {f : ℝ × ℝ → ℝ} (hf : Continuous f) :
    ∫ p in ⋃ i, S i, f p = ∑ i, ∫ p in S i, f p := by
  rw [MeasureTheory.integral_iUnion_ae (fun i => (h i).merljiv.nullMeasurableSet) hd
    (zv_int ((Bornology.isBounded_iUnion).2 fun i => (h i).omejen) hf), tsum_fintype]
/-- Sestavljen prerez iz delov, ki se ne prekrivajo: vsak del prenesemo na skupno težiščno os in seštejemo.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#sestavljen
besedilo: »Pri sestavljenem prerezu (T, I, L, U) izrek uporabimo za vsak del posebej.« -/
theorem sestavljen {ι : Type} [Fintype ι] {S : ι → Set (ℝ × ℝ)} (h : ∀ i, Lik (S i))
    (hd : Pairwise fun i j => MeasureTheory.AEDisjoint MeasureTheory.volume (S i) (S j)) (c : ℝ) :
    Iy (⋃ i, S i) c = ∑ i, (Iy (S i) (zT (S i)) + (zT (S i) - c) ^ 2 * mom 0 0 (S i)) := by
  rw [Iy, sestav h hd (by fun_prop)]
  exact Finset.sum_congr rfl fun i _ => steiner (h i) c
/-- pomozno -/ theorem zgled_delov : (∀ i : Fin 2, Lik (![prav 0 1 0 6, prav 1 5 0 1] i)) ∧
    Pairwise fun i j : Fin 2 => MeasureTheory.AEDisjoint MeasureTheory.volume (![prav 0 1 0 6, prav 1 5 0 1] i) (![prav 0 1 0 6, prav 1 5 0 1] j) := by
  constructor
  · intro i; fin_cases i <;> exact prav_lik (by norm_num) (by norm_num)
  · intro i j hij
    fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | exact prav_loceno (by norm_num)
example := sestavljen (S := ![prav 0 1 0 6, prav 1 5 0 1]) zgled_delov.1 zgled_delov.2 2
/-- Pasnica b × h na razdalji a ≥ h od osi: Steinerjev člen je 12(a/h)²-krat, torej vsaj dvanajstkrat večji od lastnega; pri k-krat večji razdalji je k²-krat
večji.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#pasnica
besedilo: »Njen prispevek $a^2 A$ raste s kvadratom razdalje in daleč presega lastni člen.« -/
theorem pasnica {b h a : ℝ} (hb : 0 < b) (hh : 0 < h) (ha : h ≤ a) (k : ℝ) :
    a ^ 2 * mom 0 0 (Pr b h) = 12 * (a / h) ^ 2 * Iy (Pr b h) 0 ∧ 12 * Iy (Pr b h) 0 ≤ a ^ 2 * mom 0 0 (Pr b h) ∧
      (k * a) ^ 2 * mom 0 0 (Pr b h) = k ^ 2 * (a ^ 2 * mom 0 0 (Pr b h)) := by
  have e : a ^ 2 * mom 0 0 (Pr b h) = 12 * (a / h) ^ 2 * Iy (Pr b h) 0 := by
    rw [(pr_I hb hh).1, (pravokotnik hb hh).2]; field_simp
  refine ⟨e, ?_, by ring⟩
  rw [e]
  have h1 : 1 ≤ a / h := (one_le_div hh).2 ha
  have := Iy_poz (pr_lik hb hh) 0
  have h2 : 1 ≤ (a / h) ^ 2 := one_le_pow₀ h1
  nlinarith
example := pasnica (b := 80) (h := 10) (a := 100) (by norm_num) (by norm_num) (by norm_num) 2
/-- Simetrijska os (navpična ali vodoravna) da deviacijski moment 0, enako poševna simetrijska os kot os y′ zasukanega sistema; Steinerjev izrek za deviacijski moment s predznačenima odmikoma težišča.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#deviacijski
besedilo: »Če je ena od osi simetrijska os prereza, je $I_{yz} = 0$, saj se delčka na obeh straneh simetrale izničita. Tudi zanj velja Steinerjev izrek, $I_{yz} = I_{y_T z_T} + y_a z_a A$« -/
theorem deviacijski {S : Set (ℝ × ℝ)} (h : Lik S) (a c : ℝ) :
    (SimN S a ∨ SimO S a c 0 → Iyz S a c = 0) ∧ (∀ φ, SimO S a c φ → D1 S a c φ = 0) ∧ Iyz S a c = Iyz S (yT S) (zT S) + (yT S - a) * (zT S - c) * mom 0 0 S :=
  ⟨fun hs => hs.elim (fun hs => (sim_nic hs h c).1) fun hs => by simpa [D1, Iyz] using (os_nic hs).1, fun _ hs => (os_nic hs).1, steinerYZ h a c⟩
example := (deviacijski (S := (Pr 30 3)) (pr_lik (by norm_num) (by norm_num)) 0 1).1 (Or.inl (pr_sim 30 3))
example := (deviacijski kv.1 0 0).2.1 _ kv_os
/-- Pri zasuku osi za poljuben kot je vsota momentov enaka polarnemu momentu ∫ (y² + z²) dA; pri nekem kotu je deviacijski moment 0.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#vsota-stalna
besedilo: »vsota $I_y + I_z$ pa ostane enaka (to je polarni moment $I_p$ iz torzije). Pri nekem kotu $\varphi_0$ postane $I_{yz} = 0$« -/
theorem vsota_stalna {S : Set (ℝ × ℝ)} (h : Lik S) (a c : ℝ) :
    (∀ φ, Iz1 S a c φ + Iz1 S a c (φ + π / 2) = Iy S c + Iz S a) ∧ Iy S c + Iz S a = ∫ p in S, ((p.1 - a) ^ 2 + (p.2 - c) ^ 2) ∧
      ∃ φ, D1 S a c φ = 0 := by
  refine ⟨fun φ => ?_, ?_, ?_⟩
  · rw [(zasuk h.omejen a c φ).1, (zasuk h.omejen a c _).1, sin_add_pi_div_two, cos_add_pi_div_two]
    linear_combination (Iy S c + Iz S a) * sin_sq_add_cos_sq φ
  · rw [MeasureTheory.integral_add (zv_int h.omejen (by fun_prop)) (zv_int h.omejen (by fun_prop)), add_comm]; rfl
  · obtain ⟨φ, -, h2⟩ := kot ((Iy S c - Iz S a) / 2) (Iyz S a c)
    exact ⟨φ, by rw [(zasuk2 h.omejen a c φ).2]; exact h2⟩
example := vsota_stalna (S := (Pr 30 3)) (pr_lik (by norm_num) (by norm_num)) 0 0
/-- Glavna momenta sta največji in najmanjši I po vseh kotih in sta enaka I_s ± R.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#glavna-momenta
besedilo: »$$I_{1,2} = I_s \pm R$$« -/
theorem glavna_momenta {S : Set (ℝ × ℝ)} (h : Lik S) (a c : ℝ) :
    IsGreatest (Set.range (Iz1 S a c)) (Is S a c + Rk S a c) ∧ IsLeast (Set.range (Iz1 S a c)) (Is S a c - Rk S a c) :=
  glavna h.omejen a c
example := glavna_momenta (S := (Pr 30 3)) (pr_lik (by norm_num) (by norm_num)) 0 0
/-- pomozno -/ theorem pr_neenak : Iz (Pr 30 3) 0 - Iy (Pr 30 3) 0 ≠ 0 := by
  rw [(pr_I (by norm_num) (by norm_num)).2.2.2.2.1, (pravokotnik (by norm_num) (by norm_num)).2]; norm_num
/-- Pri I_y ≠ I_z je kot glavne osi določen z enačbo za tan 2φ₀.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#tangens
besedilo: »$$\tan 2\varphi_0 = \frac{2 I_{yz}}{I_z - I_y}$$« -/
theorem tangens {S : Set (ℝ × ℝ)} (h : Lik S) (a c φ : ℝ) (hI : Iz S a - Iy S c ≠ 0) :
    D1 S a c φ = 0 ↔ cos (2 * φ) ≠ 0 ∧ tan (2 * φ) = 2 * Iyz S a c / (Iz S a - Iy S c) := tan_pogoj h.omejen a c φ hI
example := tangens (S := (Pr 30 3)) (pr_lik (by norm_num) (by norm_num)) 0 0 0 pr_neenak
/-- Rešitve enačbe za kot glavne osi so natanko φ₀ + k·90°, pri zasuku za 90° pa pridemo na drugo glavno os (vsota momentov je 2 I_s).
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#dve-resitvi
besedilo: »Ta enačba ima dve rešitvi, ki se razlikujeta za $90^\circ$« -/
theorem dve_resitvi {S : Set (ℝ × ℝ)} (h : Lik S) (a c φ₀ φ : ℝ) (hI : Iz S a - Iy S c ≠ 0) (h0 : D1 S a c φ₀ = 0) :
    D1 S a c φ = 0 ↔ ∃ k : ℤ, φ = φ₀ + k * (π / 2) := by
  have t := tan_pogoj h.omejen a c
  obtain ⟨c0, e0⟩ := (t φ₀ hI).1 h0
  have key : D1 S a c φ = 0 ↔ sin (2 * (φ - φ₀)) = 0 := by
    rw [mul_sub, sin_sub]
    rw [tan_eq_sin_div_cos, div_eq_iff c0] at e0
    rw [(zasuk2 h.omejen a c φ).2, e0]
    have : sin (2 * φ) * cos (2 * φ₀) - cos (2 * φ) * (2 * Iyz S a c / (Iz S a - Iy S c) * cos (2 * φ₀)) =
        ((Iy S c - Iz S a) / 2 * sin (2 * φ) + Iyz S a c * cos (2 * φ)) * (-2 * cos (2 * φ₀) / (Iz S a - Iy S c)) := by field_simp; ring
    rw [this, mul_eq_zero, or_iff_left]
    exact div_ne_zero (mul_ne_zero (by norm_num) c0) hI
  rw [key, sin_eq_zero_iff]
  constructor
  · rintro ⟨k, hk⟩; exact ⟨k, by linarith⟩
  · rintro ⟨k, hk⟩; exact ⟨k, by rw [hk]; ring⟩
example := dve_resitvi (S := (Pr 30 3)) (pr_lik (by norm_num) (by norm_num)) 0 0 0 (π / 2) pr_neenak
  (by rw [(zasuk2 (pr_lik (by norm_num) (by norm_num)).omejen 0 0 0).2, (pr_I (by norm_num) (by norm_num)).2.2.2.2.2]; simp)
/-- Moment okrog zasukane osi z dvojnimi koti.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#zasukana-os
besedilo: »$$I_{y'} = I_s + \frac{I_y - I_z}{2}\cos 2\varphi_0 - I_{yz}\sin 2\varphi_0$$« -/
theorem zasukana_os {S : Set (ℝ × ℝ)} (h : Lik S) (a c φ : ℝ) :
    Iz1 S a c φ = Is S a c + (Iy S c - Iz S a) / 2 * cos (2 * φ) - Iyz S a c * sin (2 * φ) := (zasuk2 h.omejen a c φ).1
example := zasukana_os (S := (Pr 30 3)) (pr_lik (by norm_num) (by norm_num)) 0 0 1
/-- Prerez s simetrijsko osjo y = a: os y = a in pravokotna os skozi težišče sta glavni težiščni osi.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#simetricni
besedilo: »Pri simetričnih prerezih (pravokotnik, T, I) sta glavni osi kar simetrijska os in os pravokotno nanjo.« -/
theorem simetricni {S : Set (ℝ × ℝ)} (h : Lik S) {a : ℝ} (hs : SimN S a) :
    yT S = a ∧ D1 S (yT S) (zT S) 0 = 0 ∧ D1 S (yT S) (zT S) (π / 2) = 0 := by
  have e := (sim_nic hs h (zT S)).1
  have e2 := (sim_nic hs h 0).2
  rw [e2, (zasuk2 h.omejen a _ 0).2, (zasuk2 h.omejen a _ (π / 2)).2, e, mul_div_cancel₀ _ two_ne_zero]
  simp
example := simetricni (S := (Pr 30 3)) (pr_lik (by norm_num) (by norm_num)) (pr_sim 30 3)
/-- Največja napetost |M z / I| na prerezu je M / W, kjer je W = I/e_max.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#najvecja-napetost
besedilo: »$$\sigma_{\max} = \frac{M}{W_y}$$« -/
theorem najvecja_napetost {S : Set (ℝ × ℝ)} (h : Lik S) {c e m : ℝ} (hm : 0 ≤ m) (he : Skrajna S (fun p => p.2 - c) e) :
    Najv S c m (m / (Iy S c / e)) := (najv h hm he).2 rfl
example := najvecja_napetost (S := (Pr 30 3)) (pr_lik (by norm_num) (by norm_num)) (m := 5) (by norm_num) (pr_e (by norm_num) (by norm_num))
/-- Pravokotnik: skrajno vlakno in odpornostni moment.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#odpornostni-pravokotnik
besedilo: »Za pravokotnik je $e_{\max} = \dfrac{h}{2}$, zato $W_y = \dfrac{b h^2}{6}$« -/
theorem odpornostni_pravokotnik {b h : ℝ} (hb : 0 < b) (hh : 0 < h) :
    Skrajna (Pr b h) (fun p => p.2 - 0) (h / 2) ∧ Iy (Pr b h) 0 / (h / 2) = b * h ^ 2 / 6 := ⟨pr_e hb hh, pr_W hb hh⟩
example := odpornostni_pravokotnik (b := 30) (h := 6) (by norm_num) (by norm_num)

/-! ## Primer 1 -/
/-- Formuli za pravokotnik.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#p1-formula
besedilo: »$I = \dfrac{b h^3}{12}$, $\quad W = \dfrac{b h^2}{6}$« -/
theorem p1_formula {b h : ℝ} (hb : 0 < b) (hh : 0 < h) : Iy (Pr b h) 0 = b * h ^ 3 / 12 ∧ Wo (Pr b h) 0 (h / 2) = b * h ^ 2 / 6 :=
  ⟨(pravokotnik hb hh).2, pr_W hb hh⟩
example := p1_formula (b := 30) (h := 6) (by norm_num) (by norm_num)
/-- pomozno -/ theorem letvica : Iy (Pr 30 6) 0 = 540 ∧ Wo (Pr 30 6) 0 (6 / 2) = 180 ∧ Iy (Pr 6 30) 0 = 13500 ∧ Wo (Pr 6 30) 0 (30 / 2) = 900 := by
  rw [(p1_formula (by norm_num) (by norm_num)).1, (p1_formula (by norm_num) (by norm_num)).2, (p1_formula (by norm_num) (by norm_num)).1,
    (p1_formula (by norm_num) (by norm_num)).2]; norm_num
/-- Ležeča letvica, I.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#p1-1
besedilo: »Ležeče: $I = \dfrac{30 \cdot 6^3}{12} = 540\,\mathrm{mm^4}$« -/
theorem p1_1 : Iy (Pr 30 6) 0 = 30 * 6 ^ 3 / 12 ∧ Iy (Pr 30 6) 0 = 540 := ⟨by rw [letvica.1]; norm_num, letvica.1⟩
/-- Ležeča letvica, W.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#p1-2
besedilo: »Ležeče: $W = \dfrac{30 \cdot 6^2}{6} = 180\,\mathrm{mm^3}$.« -/
theorem p1_2 : Wo (Pr 30 6) 0 (6 / 2) = 30 * 6 ^ 2 / 6 ∧ Wo (Pr 30 6) 0 (6 / 2) = 180 := ⟨by rw [letvica.2.1]; norm_num, letvica.2.1⟩
/-- Pokončna letvica, I.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#p1-3
besedilo: »Pokonci: $I = \dfrac{6 \cdot 30^3}{12} = 13500\,\mathrm{mm^4}$.« -/
theorem p1_3 : Iy (Pr 6 30) 0 = 6 * 30 ^ 3 / 12 ∧ Iy (Pr 6 30) 0 = 13500 := ⟨by rw [letvica.2.2.1]; norm_num, letvica.2.2.1⟩
/-- Pokončna letvica, W.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#p1-4
besedilo: »Pokonci: $W = \dfrac{6 \cdot 30^2}{6} = 900\,\mathrm{mm^3}$.« -/
theorem p1_4 : Wo (Pr 6 30) 0 (30 / 2) = 6 * 30 ^ 2 / 6 ∧ Wo (Pr 6 30) 0 (30 / 2) = 900 := ⟨by rw [letvica.2.2.2]; norm_num, letvica.2.2.2⟩
/-- Razmerji I in W pokončne in ležeče letvice; v splošnem sta (h/b)² in h/b.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#p1-5
besedilo: »Razmerji: $I$ je $25$-krat večji, $W$ pa $5$-krat večji, ker ima $W$ višino le na kvadrat.« -/
theorem p1_5 : Iy (Pr 6 30) 0 = 25 * Iy (Pr 30 6) 0 ∧ Wo (Pr 6 30) 0 (30 / 2) = 5 * Wo (Pr 30 6) 0 (6 / 2) ∧
    ∀ b h : ℝ, 0 < b → 0 < h → Iy (Pr b h) 0 = (h / b) ^ 2 * Iy (Pr h b) 0 ∧ Wo (Pr b h) 0 (h / 2) = h / b * Wo (Pr h b) 0 (b / 2) := by
  refine ⟨by rw [letvica.1, letvica.2.2.1]; norm_num, by rw [letvica.2.1, letvica.2.2.2]; norm_num, fun b h hb hh => ?_⟩
  rw [(p1_formula hb hh).1, (p1_formula hb hh).2, (p1_formula hh hb).1, (p1_formula hh hb).2]
  constructor <;> field_simp
example := p1_5.2.2 6 30 (by norm_num) (by norm_num)
/-- Odgovor: pri istem momentu ima pokončna letvica petkrat manjšo največjo napetost.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#p1-odgovor
besedilo: »Odgovor: ležeča letvica ima $I = 540\,\mathrm{mm^4}$ in $W = 180\,\mathrm{mm^3}$, pokončna $I = 13500\,\mathrm{mm^4}$ in $W = 900\,\mathrm{mm^3}$. Pri istem momentu ima pokončna letvica petkrat manjšo največjo napetost.« -/
theorem p1_odgovor : (Iy (Pr 30 6) 0 = 540 ∧ Wo (Pr 30 6) 0 (6 / 2) = 180 ∧ Iy (Pr 6 30) 0 = 13500 ∧ Wo (Pr 6 30) 0 (30 / 2) = 900) ∧
    ∀ m s s', 0 ≤ m → Najv (Pr 30 6) 0 m s → Najv (Pr 6 30) 0 m s' → s' = s / 5 := by
  refine ⟨letvica, fun m s s' hm h1 h2 => ?_⟩
  rw [pr_najv (by norm_num) (by norm_num) hm] at h1 h2
  rw [h1, h2]; ring
example := p1_odgovor.2 180 1 (1 / 5) (by norm_num) ((pr_najv (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num))
  ((pr_najv (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num))

/-! ## Primer 2: T-prerez -/
/-- Stojina in pasnica T-prereza (z od spodnjega roba, y od simetrijske osi). -/ noncomputable def sto : Set (ℝ × ℝ) := prav (-(1 / 2)) (1 / 2) 0 6
@[inherit_doc sto] noncomputable def pas : Set (ℝ × ℝ) := prav (-4) 4 6 7
/-- T-prerez. -/ noncomputable def Tp : Set (ℝ × ℝ) := sto ∪ pas
/-- pomozno -/ theorem sto_lik : Lik sto := prav_lik (by norm_num) (by norm_num)
/-- pomozno -/ theorem pas_lik : Lik pas := prav_lik (by norm_num) (by norm_num)
/-- pomozno -/ theorem t_loc : MeasureTheory.AEDisjoint MeasureTheory.volume sto pas := prav_loceno (by norm_num)
/-- pomozno -/ theorem t_lik : Lik Tp := unija_lik sto_lik pas_lik t_loc
/-- pomozno -/ theorem t_mom (i j : ℕ) : mom i j Tp = mom i j sto + mom i j pas := mom_unija i j t_loc pas_lik.merljiv sto_lik.omejen pas_lik.omejen
/-- pomozno -/ theorem sto_mom : mom 0 0 sto = 6 ∧ mom 0 1 sto = 18 ∧ mom 0 2 sto = 72 := by
  simp only [sto, mom_prav _ _ (by norm_num : (-(1 / 2) : ℝ) ≤ 1 / 2) (by norm_num : (0 : ℝ) ≤ 6)]; norm_num
/-- pomozno -/ theorem pas_mom : mom 0 0 pas = 8 ∧ mom 0 1 pas = 52 ∧ mom 0 2 pas = 1016 / 3 := by
  simp only [pas, mom_prav _ _ (by norm_num : (-4 : ℝ) ≤ 4) (by norm_num : (6 : ℝ) ≤ 7)]; norm_num
/-- pomozno -/ theorem t_z : zT Tp = 5 ∧ mom 0 0 Tp = 14 ∧ zT sto = 3 ∧ zT pas = 13 / 2 := by
  rw [zT, zT, zT, t_mom, t_mom, sto_mom.1, sto_mom.2.1, pas_mom.1, pas_mom.2.1]; norm_num
/-- pomozno -/ theorem t_I : Iy sto 3 = 18 ∧ Iy pas (13 / 2) = 2 / 3 ∧ Iy Tp 5 = 182 / 3 := by
  rw [Iy_mom sto_lik.omejen, Iy_mom pas_lik.omejen, Iy_mom t_lik.omejen, t_mom, t_mom, t_mom, sto_mom.1, sto_mom.2.1, sto_mom.2.2, pas_mom.1,
    pas_mom.2.1, pas_mom.2.2]; norm_num
/-- pomozno -/ theorem t_e : Skrajna Tp (fun p => p.2 - 5) 5 := by
  constructor
  · exact ⟨(0, 0), Or.inl ⟨⟨by norm_num, by norm_num⟩, ⟨by norm_num, by norm_num⟩⟩, by norm_num⟩
  · rintro _ ⟨p, hp | hp, rfl⟩ <;> have h := hp.2 <;> simp only [Set.mem_Icc] at h <;> exact abs_le.2 ⟨by linarith, by linarith⟩
/-- Formule za sestavljen prerez iz poljubno mnogo delov: težišče, vztrajnostni moment, največja napetost M/W.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#p2-formula
besedilo: »$z_T = \dfrac{\sum A_i z_i}{\sum A_i}$, $\quad I_y = \sum \left(I_{y_T,i} + a_i^2 A_i\right)$, $\quad W = \dfrac{I_y}{e_{\max}}$« -/
theorem p2_formula {ι : Type} [Fintype ι] {S : ι → Set (ℝ × ℝ)} (h : ∀ i, Lik (S i))
    (hd : Pairwise fun i j => MeasureTheory.AEDisjoint MeasureTheory.volume (S i) (S j)) :
    zT (⋃ i, S i) = (∑ i, mom 0 0 (S i) * zT (S i)) / ∑ i, mom 0 0 (S i) ∧
    (∀ c, Iy (⋃ i, S i) c = ∑ i, (Iy (S i) (zT (S i)) + (zT (S i) - c) ^ 2 * mom 0 0 (S i))) ∧
    ∀ c e m s, Lik (⋃ i, S i) → 0 ≤ m → Skrajna (⋃ i, S i) (fun p => p.2 - c) e → (Najv (⋃ i, S i) c m s ↔ s = m / (Iy (⋃ i, S i) c / e)) := by
  refine ⟨?_, fun c => sestavljen h hd c, fun c e m s hl hm he => najv hl hm he⟩
  rw [zT, mom, mom, sestav h hd (by fun_prop), sestav h hd (by fun_prop)]
  congr 1
  exact Finset.sum_congr rfl fun i _ => (mul_div_cancel₀ _ (h i).ploscina.ne').symm
example := (p2_formula (S := ![sto, pas])
  (by intro i; fin_cases i; exacts [sto_lik, pas_lik])
  (by intro i j hij; fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | exact t_loc | exact t_loc.symm)).2.2 5 5 1 (5 / (182 / 3))
  (by rw [show (⋃ i, (![sto, pas] : Fin 2 → Set (ℝ × ℝ)) i) = Tp by ext; simp [Fin.exists_fin_two, Tp]]; exact t_lik) (by norm_num)
  (by rw [show (⋃ i, (![sto, pas] : Fin 2 → Set (ℝ × ℝ)) i) = Tp by ext; simp [Fin.exists_fin_two, Tp]]; exact t_e)
/-- Ploščini in težišči delov.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#p2-1
besedilo: »stojina $A_1 = 6\,\mathrm{cm^2}$, $z_1 = 3\,\mathrm{cm}$; pasnica $A_2 = 8\,\mathrm{cm^2}$, $z_2 = 6{,}5\,\mathrm{cm}$.« -/
theorem p2_1 : mom 0 0 sto = 6 ∧ zT sto = 3 ∧ mom 0 0 pas = 8 ∧ zT pas = 6.5 :=
  ⟨sto_mom.1, t_z.2.2.1, pas_mom.1, by rw [t_z.2.2.2]; norm_num⟩
/-- Skupno težišče.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#p2-2
besedilo: »Skupno težišče: $z_T = \dfrac{6 \cdot 3 + 8 \cdot 6{,}5}{14} = 5\,\mathrm{cm}$ od spodnjega roba.« -/
theorem p2_2 : zT Tp = (6 * 3 + 8 * 6.5) / 14 ∧ zT Tp = 5 := ⟨by rw [t_z.1]; norm_num, t_z.1⟩
/-- Stojina: lastni in Steinerjev del.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#p2-3
besedilo: »Stojina, lastni del: $\dfrac{1 \cdot 6^3}{12} = 18\,\mathrm{cm^4}$; Steiner z $a_1 = 2\,\mathrm{cm}$: $2^2 \cdot 6 = 24\,\mathrm{cm^4}$.« -/
theorem p2_3 : Iy sto (zT sto) = 1 * 6 ^ 3 / 12 ∧ Iy sto (zT sto) = 18 ∧ |zT sto - zT Tp| = 2 ∧ |zT sto - zT Tp| ^ 2 * mom 0 0 sto = 24 := by
  rw [t_z.1, t_z.2.2.1, sto_mom.1, t_I.1]; norm_num
/-- Pasnica: lastni in Steinerjev del (0,67 je zaokroženih 2/3).
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#p2-4
besedilo: »Pasnica, lastni del: $\dfrac{8 \cdot 1^3}{12} \approx 0{,}67\,\mathrm{cm^4}$; Steiner z $a_2 = 1{,}5\,\mathrm{cm}$: $1{,}5^2 \cdot 8 = 18\,\mathrm{cm^4}$.« -/
theorem p2_4 : Iy pas (zT pas) = 8 * 1 ^ 3 / 12 ∧ |Iy pas (zT pas) - 0.67| < 0.005 ∧ |zT pas - zT Tp| = 1.5 ∧
    |zT pas - zT Tp| ^ 2 * mom 0 0 pas = 18 := by
  rw [t_z.1, t_z.2.2.2, pas_mom.1, t_I.2.1]; norm_num [abs_of_pos, abs_lt]
/-- Vsota; brez Steinerjevih členov bi dobili več kot trikrat premalo.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#p2-5
besedilo: »Vsota: $I_y = 18 + 24 + 0{,}67 + 18 \approx 60{,}67\,\mathrm{cm^4}$. Brez Steinerjevih členov bi dobili le $18{,}67\,\mathrm{cm^4}$, torej več kot trikrat premalo.« -/
theorem p2_5 : Iy Tp (zT Tp) = (Iy sto 3 + 2 ^ 2 * mom 0 0 sto) + (Iy pas (13 / 2) + 1.5 ^ 2 * mom 0 0 pas) ∧ |Iy Tp (zT Tp) - 60.67| < 0.005 ∧
    |Iy sto 3 + Iy pas (13 / 2) - 18.67| < 0.005 ∧ 3 * (Iy sto 3 + Iy pas (13 / 2)) < Iy Tp (zT Tp) := by
  rw [t_z.1, t_I.1, t_I.2.1, t_I.2.2, sto_mom.1, pas_mom.1]; norm_num [abs_lt]
/-- Razdalji robov od težišča in največja razdalja.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#p2-6
besedilo: »Spodnji rob je $5\,\mathrm{cm}$ od težišča, zgornji $2\,\mathrm{cm}$, zato $e_{\max} = 5\,\mathrm{cm}$.« -/
theorem p2_6 : |0 - zT Tp| = 5 ∧ |7 - zT Tp| = 2 ∧ Skrajna Tp (fun p => p.2 - zT Tp) 5 := by
  rw [t_z.1]; exact ⟨by norm_num, by norm_num, t_e⟩
/-- Merodajni (manjši) odpornostni moment; za zgornji rob bi bil večji.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#p2-7
besedilo: »$W_{\min} = \dfrac{60{,}67}{5} \approx 12{,}13\,\mathrm{cm^3}$.« -/
theorem p2_7 : |Wo Tp (zT Tp) 5 - 12.13| < 0.005 ∧ Wo Tp (zT Tp) 5 < Wo Tp (zT Tp) 2 ∧ |(60.67 / 5 : ℝ) - 12.13| < 0.005 := by
  rw [Wo, Wo, t_z.1, t_I.2.2]; norm_num [abs_lt]
/-- Odgovor; največja napetost je M / W_min.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#p2-odgovor
besedilo: »Odgovor: težišče je $5\,\mathrm{cm}$ nad spodnjim robom, $I_y \approx 60{,}7\,\mathrm{cm^4}$, merodajni odpornostni moment $W_{\min} \approx 12{,}1\,\mathrm{cm^3}$ (spodnji rob).« -/
theorem p2_odgovor : zT Tp = 5 ∧ |Iy Tp (zT Tp) - 60.7| < 0.05 ∧ |Wo Tp (zT Tp) 5 - 12.1| < 0.05 ∧
    ∀ m s, 0 ≤ m → (Najv Tp (zT Tp) m s ↔ s = m / Wo Tp (zT Tp) 5) := by
  refine ⟨t_z.1, ?_, ?_, fun m s hm => najv t_lik hm p2_6.2.2⟩
  · rw [t_z.1, t_I.2.2]; norm_num [abs_lt]
  · rw [Wo, t_z.1, t_I.2.2]; norm_num [abs_lt]
example := p2_odgovor.2.2.2 100 (100 / Wo Tp (zT Tp) 5) (by norm_num)

/-! ## Primer 3: kotnik L -/
/-- Navpični in vodoravni krak kotnika. -/ noncomputable def k1 : Set (ℝ × ℝ) := prav 0 1 0 6
@[inherit_doc k1] noncomputable def k2 : Set (ℝ × ℝ) := prav 1 5 0 1
/-- Kotnik. -/ noncomputable def Lp : Set (ℝ × ℝ) := k1 ∪ k2
/-- pomozno -/ theorem k1_lik : Lik k1 := prav_lik (by norm_num) (by norm_num)
/-- pomozno -/ theorem k2_lik : Lik k2 := prav_lik (by norm_num) (by norm_num)
/-- pomozno -/ theorem l_loc : MeasureTheory.AEDisjoint MeasureTheory.volume k1 k2 := prav_loceno (by norm_num)
/-- pomozno -/ theorem l_lik : Lik Lp := unija_lik k1_lik k2_lik l_loc
/-- pomozno -/ theorem l_mom (i j : ℕ) : mom i j Lp = mom i j k1 + mom i j k2 := mom_unija i j l_loc k2_lik.merljiv k1_lik.omejen k2_lik.omejen
/-- pomozno -/ theorem k1_mom : mom 0 0 k1 = 6 ∧ mom 1 0 k1 = 3 ∧ mom 0 1 k1 = 18 ∧ mom 2 0 k1 = 2 ∧ mom 0 2 k1 = 72 ∧ mom 1 1 k1 = 9 := by
  simp only [k1, mom_prav _ _ (by norm_num : (0 : ℝ) ≤ 1) (by norm_num : (0 : ℝ) ≤ 6)]; norm_num
/-- pomozno -/ theorem k2_mom : mom 0 0 k2 = 4 ∧ mom 1 0 k2 = 12 ∧ mom 0 1 k2 = 2 ∧ mom 2 0 k2 = 124 / 3 ∧ mom 0 2 k2 = 4 / 3 ∧ mom 1 1 k2 = 6 := by
  simp only [k2, mom_prav _ _ (by norm_num : (1 : ℝ) ≤ 5) (by norm_num : (0 : ℝ) ≤ 1)]; norm_num
/-- pomozno -/ theorem l_t : yT Lp = 3 / 2 ∧ zT Lp = 2 ∧ yT k1 = 1 / 2 ∧ zT k1 = 3 ∧ yT k2 = 3 ∧ zT k2 = 1 / 2 := by
  obtain ⟨a, b, c, -⟩ := k1_mom
  obtain ⟨a', b', c', -⟩ := k2_mom
  simp only [yT, zT, l_mom, a, b, c, a', b', c']; norm_num
/-- pomozno -/ theorem l_I : Iy Lp 2 = 100 / 3 ∧ Iz Lp (3 / 2) = 125 / 6 ∧ Iyz Lp (3 / 2) 2 = -15 ∧ Is Lp (3 / 2) 2 = 325 / 12 ∧ Rk Lp (3 / 2) 2 = 65 / 4 := by
  obtain ⟨a, b, c, d, e, f⟩ := k1_mom
  obtain ⟨a', b', c', d', e', f'⟩ := k2_mom
  have h1 : Iy Lp 2 = 100 / 3 := by rw [Iy_mom l_lik.omejen]; simp only [l_mom, a, b, c, d, e, f, a', b', c', d', e', f']; norm_num
  have h2 : Iz Lp (3 / 2) = 125 / 6 := by rw [Iz_mom l_lik.omejen]; simp only [l_mom, a, b, c, d, e, f, a', b', c', d', e', f']; norm_num
  have h3 : Iyz Lp (3 / 2) 2 = -15 := by rw [Iyz_mom l_lik.omejen]; simp only [l_mom, a, b, c, d, e, f, a', b', c', d', e', f']; norm_num
  refine ⟨h1, h2, h3, by rw [Is, h1, h2]; norm_num, ?_⟩
  rw [Rk, h1, h2, h3, show ((100 / 3 - 125 / 6) / 2 : ℝ) ^ 2 + (-15) ^ 2 = (65 / 4) ^ 2 by norm_num]
  exact Real.sqrt_sq (by norm_num)
/-- pomozno -/ theorem k_I : Iy k1 3 = 18 ∧ Iy k2 (1 / 2) = 1 / 3 ∧ Iz k1 (1 / 2) = 1 / 2 ∧ Iz k2 3 = 16 / 3 ∧ Iyz k1 (1 / 2) 3 = 0 ∧ Iyz k2 3 (1 / 2) = 0 := by
  obtain ⟨a, b, c, d, e, f⟩ := k1_mom
  obtain ⟨a', b', c', d', e', f'⟩ := k2_mom
  rw [Iy_mom k1_lik.omejen, Iy_mom k2_lik.omejen, Iz_mom k1_lik.omejen, Iz_mom k2_lik.omejen, Iyz_mom k1_lik.omejen, Iyz_mom k2_lik.omejen,
    a, b, c, d, e, f, a', b', c', d', e', f']; norm_num
/-- Kot glavne osi: 2φ₀ = arctan 2,4. -/ noncomputable def fL : ℝ := arctan 2.4 / 2
/-- pomozno -/ theorem fL_cs : cos (2 * fL) = 5 / 13 ∧ sin (2 * fL) = 12 / 13 := by
  have e : √(1 + (2.4 : ℝ) ^ 2) = 13 / 5 := by
    rw [show (1 + 2.4 ^ 2 : ℝ) = (13 / 5) ^ 2 by norm_num]; exact Real.sqrt_sq (by norm_num)
  rw [fL, mul_div_cancel₀ _ two_ne_zero, cos_arctan, sin_arctan, e]; norm_num
/-- Meji za arctan majhnega števila iz ocen za sinus in kosinus.
pomozno -/
theorem arctan_meja {x u : ℝ} (hx : 0 < x) (hu0 : 0 < u) (hu1 : u < 1) (h : (u - u ^ 3 / 6 + u ^ 5 / 100) < x * (1 - u ^ 2 / 2 - u ^ 4 * (5 / 96))) :
    u < arctan x ∧ arctan x < x := by
  have a : |u| = u := abs_of_pos hu0
  have s := (abs_le.1 (Real.sin_bound (x := u) (by rw [a]; exact hu1.le))).2
  have c := (abs_le.1 (Real.cos_bound (x := u) (by rw [a]; exact hu1.le))).1
  rw [a] at s c
  have hp := pi_gt_three
  have cp : 0 < cos u := cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  constructor
  · rw [← arctan_tan (x := u) (by linarith) (by linarith)]
    refine arctan_strictMono ?_
    rw [tan_eq_sin_div_cos, div_lt_iff₀ cp]
    nlinarith
  · have := lt_tan (arctan_pos.2 hx) (arctan_lt_pi_div_two x)
    rwa [tan_arctan] at this
/-- pomozno -/ theorem fL_meja : 0.58792 < fL ∧ fL < 0.58806 := by
  have e : arctan 2.4 = 2 * (π / 4 - arctan (1 / 5)) := by
    have h1 : arctan (1 / 5) + arctan (2 / 3) = π / 4 := by
      rw [arctan_add (by norm_num), ← arctan_one]; norm_num
    have h2 : arctan 2.4 = 2 * arctan (2 / 3) := by rw [two_mul_arctan (x := 2 / 3) (by norm_num) (by norm_num)]; norm_num
    rw [h2, ← h1]; ring
  have := arctan_meja (x := 1 / 5) (u := 0.19735) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h3 : arctan (1 / 5) < 0.19745 := by
    rw [← arctan_tan (x := 0.19745) (by linarith [pi_gt_three]) (by linarith [pi_gt_three])]
    refine arctan_strictMono ?_
    have a : |(0.19745 : ℝ)| = 0.19745 := by norm_num [abs_of_pos]
    have s := (abs_le.1 (Real.sin_bound (x := 0.19745) (by rw [a]; norm_num))).1
    have c := (abs_le.1 (Real.cos_bound (x := 0.19745) (by rw [a]; norm_num))).2
    rw [a] at s c
    have cp : 0 < cos 0.19745 := cos_pos_of_mem_Ioo ⟨by linarith [pi_gt_three], by linarith [pi_gt_three]⟩
    rw [tan_eq_sin_div_cos, lt_div_iff₀ cp]
    norm_num at s c ⊢; linarith
  have p1 := pi_gt_d4
  have p2 := pi_lt_d4
  rw [fL, e]; constructor <;> linarith [this.1]
/-- Težišče kotnika.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#p3-1
besedilo: »Težišče: $y_T = \dfrac{6 \cdot 0{,}5 + 4 \cdot 3}{10} = 1{,}5\,\mathrm{cm}$ in $z_T = \dfrac{6 \cdot 3 + 4 \cdot 0{,}5}{10} = 2\,\mathrm{cm}$.« -/
theorem p3_1 : yT Lp = (6 * 0.5 + 4 * 3) / 10 ∧ yT Lp = 1.5 ∧ zT Lp = (6 * 3 + 4 * 0.5) / 10 ∧ zT Lp = 2 := by
  rw [l_t.1, l_t.2.1]; norm_num
/-- Odmiki težišč krakov in lastni momenti (0,33 in 5,33 zaokroženo).
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#p3-2
besedilo: »Odmiki težišč krakov od skupnega težišča: krak 1 $(-1;\ 1)\,\mathrm{cm}$, krak 2 $(1{,}5;\ -1{,}5)\,\mathrm{cm}$. Lastni momenti krakov po $\dfrac{b h^3}{12}$: za $I_y$ sta $18$ in $0{,}33\,\mathrm{cm^4}$, za $I_z$ pa $0{,}5$ in $5{,}33\,\mathrm{cm^4}$.« -/
theorem p3_2 : ((yT k1 - yT Lp, zT k1 - zT Lp) = ((-1, 1) : ℝ × ℝ) ∧ (yT k2 - yT Lp, zT k2 - zT Lp) = ((1.5, -1.5) : ℝ × ℝ)) ∧
    (Iy k1 (zT k1) = 18 ∧ |Iy k2 (zT k2) - 0.33| < 0.005) ∧ (Iz k1 (yT k1) = 0.5 ∧ |Iz k2 (yT k2) - 5.33| < 0.005) := by
  obtain ⟨a, b, c, d, e, f⟩ := l_t
  rw [a, b, c, d, e, f, k_I.1, k_I.2.1, k_I.2.2.1, k_I.2.2.2.1]; norm_num [abs_lt]
/-- I_y kotnika.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#p3-3
besedilo: »$I_y = 18 + 1^2 \cdot 6 + 0{,}33 + 1{,}5^2 \cdot 4 \approx 33{,}33\,\mathrm{cm^4}$.« -/
theorem p3_3 : Iy Lp (zT Lp) = (Iy k1 3 + 1 ^ 2 * 6) + (Iy k2 (1 / 2) + 1.5 ^ 2 * 4) ∧ |Iy Lp (zT Lp) - 33.33| < 0.005 := by
  rw [l_t.2.1, l_I.1, k_I.1, k_I.2.1]; norm_num [abs_lt]
/-- I_z kotnika.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#p3-4
besedilo: »$I_z = 0{,}5 + 1^2 \cdot 6 + 5{,}33 + 1{,}5^2 \cdot 4 \approx 20{,}83\,\mathrm{cm^4}$.« -/
theorem p3_4 : Iz Lp (yT Lp) = (Iz k1 (1 / 2) + 1 ^ 2 * 6) + (Iz k2 3 + 1.5 ^ 2 * 4) ∧ |Iz Lp (yT Lp) - 20.83| < 0.005 := by
  rw [l_t.1, l_I.2.1, k_I.2.2.1, k_I.2.2.2.1]; norm_num [abs_lt]
/-- I_yz kotnika; lastna deviacijska momenta krakov sta 0, težišči krakov imata glede na skupno težišče koordinati nasprotnih predznakov.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#p3-5
besedilo: »$I_{yz} = (-1) \cdot 1 \cdot 6 + 1{,}5 \cdot (-1{,}5) \cdot 4 = -15\,\mathrm{cm^4}$. Kraka ležita v »drugem« in »četrtem« kvadrantu okrog težišča, zato je predznak negativen.« -/
theorem p3_5 : Iyz Lp (yT Lp) (zT Lp) = -1 * 1 * 6 + 1.5 * -1.5 * 4 ∧ Iyz Lp (yT Lp) (zT Lp) = -15 ∧ Iyz k1 (yT k1) (zT k1) = 0 ∧
    Iyz k2 (yT k2) (zT k2) = 0 ∧ (yT k1 < yT Lp ∧ zT Lp < zT k1) ∧ yT Lp < yT k2 ∧ zT k2 < zT Lp := by
  obtain ⟨a, b, c, d, e, f⟩ := l_t
  rw [a, b, c, d, e, f, l_I.2.2.1, k_I.2.2.2.2.1, k_I.2.2.2.2.2]; norm_num
/-- I_s in R.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#p3-6
besedilo: »$I_s = \dfrac{33{,}33 + 20{,}83}{2} \approx 27{,}08\,\mathrm{cm^4}$ in $R = \sqrt{6{,}25^2 + 15^2} = 16{,}25\,\mathrm{cm^4}$.« -/
theorem p3_6 : |Is Lp (yT Lp) (zT Lp) - 27.08| < 0.005 ∧ (Iy Lp (zT Lp) - Iz Lp (yT Lp)) / 2 = 6.25 ∧
    Rk Lp (yT Lp) (zT Lp) = √(6.25 ^ 2 + 15 ^ 2) ∧ Rk Lp (yT Lp) (zT Lp) = 16.25 := by
  rw [l_t.1, l_t.2.1, l_I.1, l_I.2.1, l_I.2.2.2.1, l_I.2.2.2.2, show (6.25 ^ 2 + 15 ^ 2 : ℝ) = (65 / 4) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  norm_num [abs_lt]
/-- Glavna momenta kotnika.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#p3-7
besedilo: »$I_1 = 27{,}08 + 16{,}25 \approx 43{,}33\,\mathrm{cm^4}$, $I_2 = 27{,}08 - 16{,}25 \approx 10{,}83\,\mathrm{cm^4}$.« -/
theorem p3_7 : ∃ I₁ I₂, IsGreatest (Set.range (Iz1 Lp (yT Lp) (zT Lp))) I₁ ∧ IsLeast (Set.range (Iz1 Lp (yT Lp) (zT Lp))) I₂ ∧
    |I₁ - 43.33| < 0.005 ∧ |I₂ - 10.83| < 0.005 := by
  refine ⟨_, _, (glavna l_lik.omejen _ _).1, (glavna l_lik.omejen _ _).2, ?_⟩
  rw [l_t.1, l_t.2.1, l_I.2.2.2.1, l_I.2.2.2.2]; norm_num [abs_lt]
/-- Kot glavne osi v stopinjah.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#p3-8
besedilo: »$\tan 2\varphi_0 = \dfrac{2 \cdot (-15)}{20{,}83 - 33{,}33} = 2{,}4$, torej $2\varphi_0 \approx 67{,}4^\circ$ in $\varphi_0 \approx 33{,}7^\circ$.« -/
theorem p3_8 : 2 * Iyz Lp (yT Lp) (zT Lp) / (Iz Lp (yT Lp) - Iy Lp (zT Lp)) = 2.4 ∧ tan (2 * fL) = 2.4 ∧ D1 Lp (yT Lp) (zT Lp) fL = 0 ∧
    |2 * fL * 180 / π - 67.4| < 0.05 ∧ |fL * 180 / π - 33.7| < 0.05 := by
  have p1 := pi_gt_d4
  have p2 := pi_lt_d4
  have hp := pi_pos
  refine ⟨by rw [l_t.1, l_t.2.1, l_I.1, l_I.2.1, l_I.2.2.1]; norm_num, by rw [fL, mul_div_cancel₀ _ two_ne_zero, tan_arctan], ?_, ?_, ?_⟩
  · rw [(zasuk2 l_lik.omejen _ _ _).2, l_t.1, l_t.2.1, l_I.1, l_I.2.1, l_I.2.2.1, fL_cs.1, fL_cs.2]; norm_num
  · rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hp, div_lt_iff₀ hp]; constructor <;> linarith [fL_meja.1, fL_meja.2]
  · rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hp, div_lt_iff₀ hp]; constructor <;> linarith [fL_meja.1, fL_meja.2]
/-- Preizkus: os pod kotom φ₀ nosi I₁.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#p3-9
besedilo: »Preizkus: $I_{y'} = 27{,}08 + 6{,}25 \cdot 0{,}385 + 15 \cdot 0{,}923 \approx 43{,}33\,\mathrm{cm^4}$. Os, zavrtena za $33{,}7^\circ$ od $y$ proti $z$, nosi $I_1$.« -/
theorem p3_9 : |cos (2 * fL) - 0.385| < 0.0005 ∧ |sin (2 * fL) - 0.923| < 0.0005 ∧ |Iz1 Lp (yT Lp) (zT Lp) fL - 43.33| < 0.005 ∧
    IsGreatest (Set.range (Iz1 Lp (yT Lp) (zT Lp))) (Iz1 Lp (yT Lp) (zT Lp) fL) ∧ |(27.08 + 6.25 * 0.385 + 15 * 0.923 : ℝ) - 43.33| < 0.005 := by
  have e : Iz1 Lp (yT Lp) (zT Lp) fL = Is Lp (yT Lp) (zT Lp) + Rk Lp (yT Lp) (zT Lp) := by
    rw [(zasuk2 l_lik.omejen _ _ _).1, l_t.1, l_t.2.1, l_I.1, l_I.2.1, l_I.2.2.1, l_I.2.2.2.1, l_I.2.2.2.2, fL_cs.1, fL_cs.2]; norm_num
  refine ⟨by rw [fL_cs.1]; norm_num [abs_lt], by rw [fL_cs.2]; norm_num [abs_lt], ?_, by rw [e]; exact (glavna l_lik.omejen _ _).1,
    by norm_num [abs_lt]⟩
  rw [e, l_t.1, l_t.2.1, l_I.2.2.2.1, l_I.2.2.2.2]; norm_num [abs_lt]
/-- Odgovor; pravokotna os nosi I₂, vsota se ohrani.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#p3-odgovor
besedilo: »Odgovor: $I_1 \approx 43{,}3\,\mathrm{cm^4}$ okrog osi pod $33{,}7^\circ$, $I_2 \approx 10{,}8\,\mathrm{cm^4}$ okrog osi pravokotno nanjo. Vsota $I_1 + I_2 = I_y + I_z = 54{,}17\,\mathrm{cm^4}$ ostane enaka.« -/
theorem p3_odgovor : |Iz1 Lp (yT Lp) (zT Lp) fL - 43.3| < 0.05 ∧ |fL * 180 / π - 33.7| < 0.05 ∧ |Iz1 Lp (yT Lp) (zT Lp) (fL + π / 2) - 10.8| < 0.05 ∧
    Iz1 Lp (yT Lp) (zT Lp) fL + Iz1 Lp (yT Lp) (zT Lp) (fL + π / 2) = Iy Lp (zT Lp) + Iz Lp (yT Lp) ∧
    |Iy Lp (zT Lp) + Iz Lp (yT Lp) - 54.17| < 0.005 := by
  have h1 := (vsota_stalna l_lik (yT Lp) (zT Lp)).1 fL
  have h2 : Iz1 Lp (yT Lp) (zT Lp) fL = 130 / 3 := by
    rw [(zasuk2 l_lik.omejen _ _ _).1, l_t.1, l_t.2.1, l_I.1, l_I.2.1, l_I.2.2.1, l_I.2.2.2.1, fL_cs.1, fL_cs.2]; norm_num
  have h3 : Iy Lp (zT Lp) + Iz Lp (yT Lp) = 325 / 6 := by rw [l_t.1, l_t.2.1, l_I.1, l_I.2.1]; norm_num
  refine ⟨by rw [h2]; norm_num [abs_lt], p3_8.2.2.2.2, ?_, h1, by rw [h3]; norm_num [abs_lt]⟩
  rw [show Iz1 Lp (yT Lp) (zT Lp) (fL + π / 2) = 325 / 6 - 130 / 3 by linarith]; norm_num [abs_lt]

/-! ## Primer 4 -/
/-- Pogoj trdnosti za pravokotnik: napetost ne preseže σ_dop natanko tedaj, ko je W ≥ M/σ_dop.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#p4-formula
besedilo: »$W \ge \dfrac{M}{\sigma_{\mathrm{dop}}}$, $\quad W = \dfrac{b h^2}{6}$« -/
theorem p4_formula {b h m sd s : ℝ} (hb : 0 < b) (hh : 0 < h) (hm : 0 < m) (hs : 0 < sd) (h1 : Najv (Pr b h) 0 m s) :
    (s ≤ sd ↔ m / sd ≤ Wo (Pr b h) 0 (h / 2)) ∧ Wo (Pr b h) 0 (h / 2) = b * h ^ 2 / 6 := by
  rw [pr_najv hb hh hm.le] at h1
  refine ⟨?_, pr_W hb hh⟩
  rw [h1, pr_W hb hh, div_le_iff₀ (by positivity), div_le_iff₀ hs, mul_comm]
example := p4_formula (b := 20) (h := 6) (m := 2000) (sd := 100) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  ((pr_najv (by norm_num) (by norm_num) (by norm_num)).2 rfl)
/-- Potrebni odpornostni moment letvice pri M = 2000 N mm in 100 N/mm².
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#p4-1
besedilo: »Potrebni odpornostni moment: $W = \dfrac{2000}{100} = 20\,\mathrm{mm^3}$.« -/
theorem p4_1 {h s : ℝ} (hh : 0 < h) (h1 : Najv (Pr 20 h) 0 2000 s) : (s ≤ 100 ↔ 2000 / 100 ≤ Wo (Pr 20 h) 0 (h / 2)) ∧ (2000 / 100 : ℝ) = 20 :=
  ⟨(p4_formula (by norm_num) hh (by norm_num) (by norm_num) h1).1, by norm_num⟩
example := p4_1 (h := 6) (by norm_num) ((pr_najv (by norm_num) (by norm_num) (by norm_num)).2 rfl)
/-- Najmanjša višina, pri kateri napetost ne preseže 100 MPa, je √6 ≈ 2,45 mm; izbrana 2,5 mm ustreza.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#p4-2
besedilo: »$h^2 = \dfrac{6 \cdot 20}{20} = 6\,\mathrm{mm^2}$, $h \approx 2{,}45\,\mathrm{mm}$. Izberemo $h = 2{,}5\,\mathrm{mm}$. Preizkus: $W = \dfrac{20 \cdot 2{,}5^2}{6} \approx 20{,}8\,\mathrm{mm^3}$, napetost $\approx 96\,\mathrm{MPa}$, kar je pod dopustno.« -/
theorem p4_2 : (∀ h : ℝ, 0 < h → (20 * h ^ 2 / 6 = 20 ↔ h = √6)) ∧ (6 * 20 / 20 : ℝ) = 6 ∧ |√6 - 2.45| < 0.005 ∧
    |Wo (Pr 20 2.5) 0 (2.5 / 2) - 20.8| < 0.05 ∧ (∀ s, Najv (Pr 20 2.5) 0 2000 s → |s - 96| < 0.5 ∧ s < 100) ∧
    ∀ h s : ℝ, 0 < h → Najv (Pr 20 h) 0 2000 s → (s ≤ 100 ↔ √6 ≤ h) := by
  refine ⟨fun h hh => ?_, by norm_num, kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num), ?_, fun s hs => ?_, fun h s hh hs => ?_⟩
  · rw [eq_comm (b := √6), Real.sqrt_eq_iff_mul_self_eq (by norm_num) hh.le]; constructor <;> intro k <;> nlinarith
  · rw [pr_W (by norm_num) (by norm_num)]; norm_num [abs_lt]
  · rw [pr_najv (by norm_num) (by norm_num) (by norm_num)] at hs; rw [hs]; norm_num [abs_lt]
  · rw [pr_najv (by norm_num) hh (by norm_num)] at hs
    rw [hs, div_le_iff₀ (by positivity), Real.sqrt_le_left hh.le]; constructor <;> intro k <;> linarith
example := p4_2.2.2.2.2.1 _ ((pr_najv (by norm_num) (by norm_num) (by norm_num)).2 rfl)
example := p4_2.2.2.2.2.2 3 _ (by norm_num) ((pr_najv (by norm_num) (by norm_num) (by norm_num)).2 rfl)

/-! ## Pogoste napake -/
/-- Sama vsota lastnih momentov T-prereza je napačna.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#n-brez-steinerja
besedilo: »Pri T-prerezu iz primera 2 bi dobil $18{,}67$ namesto $60{,}67\,\mathrm{cm^4}$. Vsak del prenesi na *skupno* težišče s členom $a^2 A$.« -/
theorem n_brez_steinerja : |Iy sto (zT sto) + Iy pas (zT pas) - 18.67| < 0.005 ∧ |Iy Tp (zT Tp) - 60.67| < 0.005 ∧
    Iy Tp (zT Tp) = (Iy sto (zT sto) + (zT sto - zT Tp) ^ 2 * mom 0 0 sto) + (Iy pas (zT pas) + (zT pas - zT Tp) ^ 2 * mom 0 0 pas) := by
  rw [t_z.1, t_z.2.2.1, t_z.2.2.2, t_I.1, t_I.2.1, t_I.2.2, sto_mom.1, pas_mom.1]; norm_num [abs_lt]
/-- Prehod med dvema netežiščnima osema gre prek težišča.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#n-dve-osi
besedilo: »Če imaš $I$ glede na rob in želiš $I$ glede na drugo os, najprej odštej $a^2 A$ do težišča, šele nato prištej novi člen.« -/
theorem n_dve_osi {S : Set (ℝ × ℝ)} (h : Lik S) (c c' : ℝ) : Iy S c - (zT S - c) ^ 2 * mom 0 0 S = Iy S (zT S) ∧
    Iy S c' = Iy S c - (zT S - c) ^ 2 * mom 0 0 S + (zT S - c') ^ 2 * mom 0 0 S := by
  rw [steiner h c, steiner h c']; constructor <;> ring
example := n_dve_osi (S := (Pr 30 3)) (pr_lik (by norm_num) (by norm_num)) 1 2
/-- Pri T-prerezu je e_max večja od razdalj 5 in 2; I/h in I/e od zgornjega roba dasta drugačno vrednost.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#n-razdalja
besedilo: »Prav je $e_{\max}$, razdalja od *nevtralne osi* do najbolj oddaljenega vlakna. Pri T-prerezu je to daljša od obeh razdalj.« -/
theorem n_razdalja : Skrajna Tp (fun p => p.2 - zT Tp) (max |0 - zT Tp| |7 - zT Tp|) ∧ Iy Tp (zT Tp) / 7 ≠ Wo Tp (zT Tp) 5 ∧
    Iy Tp (zT Tp) / 2 ≠ Wo Tp (zT Tp) 5 := by
  rw [p2_6.1, p2_6.2.1, show max (5 : ℝ) 2 = 5 by norm_num, Wo, t_z.1, t_I.2.2]; exact ⟨t_e, by norm_num, by norm_num⟩
/-- Pri obeh oseh je s tretjo potenco mera pravokotno na os.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#n-zamenjava
besedilo: »Za pravokotnik je v $b h^3$ s tretjo potenco vedno mera pravokotno na os.« -/
theorem n_zamenjava {b h : ℝ} (hb : 0 < b) (hh : 0 < h) : Iy (Pr b h) 0 = b * h ^ 3 / 12 ∧ Iz (Pr b h) 0 = h * b ^ 3 / 12 :=
  ⟨(pr_I hb hh).2.2.2.1, (pr_I hb hh).2.2.2.2.1⟩
example := n_zamenjava (b := 30) (h := 6) (by norm_num) (by norm_num)
/-- Deviacijski moment ni vedno pozitiven.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#n-predznak
besedilo: »»$I_{yz}$ je kot $I_y$ vedno pozitiven« ne drži. Pri kotniku je bil $-15\,\mathrm{cm^4}$« -/
theorem n_predznak : (¬ ∀ S a c, Lik S → 0 < Iyz S a c) ∧ Iyz Lp (yT Lp) (zT Lp) = -15 := by
  have := p3_5.2.1
  exact ⟨fun h => by have := h Lp (yT Lp) (zT Lp) l_lik; linarith, this⟩

/-! ## Povzetek in za izpit -/
/-- Povzetek: I je pozitiven, pravokotnik ima bh³/12.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#pov-1
besedilo: »$I_y = \int_A z^2\,\mathrm{d}A$: razdalja na kvadrat, vedno pozitiven, enota $\mathrm{mm^4}$. Pravokotnik: $\dfrac{b h^3}{12}$.« -/
theorem pov_1 : (∀ S c, Lik S → 0 < ∫ p in S, (p.2 - c) ^ 2) ∧ ∀ b h : ℝ, 0 < b → 0 < h → ∫ p in Pr b h, p.2 ^ 2 = b * h ^ 3 / 12 := by
  refine ⟨fun S c h => Iy_poz h c, fun b h hb hh => ?_⟩
  rw [← (pravokotnik hb hh).2, Iy]; simp only [sub_zero]
example := pov_1.1 (Pr 30 3) 0 (pr_lik (by norm_num) (by norm_num))
example := pov_1.2 30 3 (by norm_num) (by norm_num)
/-- Povzetek: Steinerjev izrek in najmanjši moment.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#pov-2
besedilo: »Steinerjev izrek: $I_y = I_{y_T} + a^2 A$. Težiščna os da najmanjši $I$.« -/
theorem pov_2 {S : Set (ℝ × ℝ)} (h : Lik S) (a : ℝ) : Iy S (zT S - a) = Iy S (zT S) + a ^ 2 * mom 0 0 S ∧ ∀ c, Iy S (zT S) ≤ Iy S c :=
  ⟨(premik_osi h a).2, fun c => (tabela_tezisce h).2.2 ⟨c, rfl⟩⟩
example := pov_2 (S := (Pr 30 3)) (pr_lik (by norm_num) (by norm_num)) 1
/-- Povzetek: deviacijski moment je lahko negativen, pri simetrijski osi (navpični ali pod poljubnim kotom φ) je 0.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#pov-3
besedilo: »Deviacijski moment $I_{yz} = \int_A y z\,\mathrm{d}A$ je lahko negativen; pri simetrijski osi je $0$.« -/
theorem pov_3 : (∃ S, Lik S ∧ ∫ p in S, (p.1 - yT S) * (p.2 - zT S) < 0) ∧ ∀ S a c, Lik S → (SimN S a → ∫ p in S, (p.1 - a) * (p.2 - c) = 0) ∧ ∀ φ, SimO S a c φ → D1 S a c φ = 0 :=
  ⟨⟨Lp, l_lik, by have := p3_5.2.1; rw [Iyz] at this; linarith⟩, fun _ _ c h => ⟨fun hs => (sim_nic hs h c).1, fun _ hs => (os_nic hs).1⟩⟩
example := (pov_3.2 (Pr 30 3) 0 0 (pr_lik (by norm_num) (by norm_num))).1 (pr_sim 30 3)
example := (pov_3.2 (Pr 6 6) 0 0 kv.1).2 _ kv_os
/-- Povzetek: v glavnih oseh (D = 0) je moment natanko I_s + R ali I_s − R; kot iz tangensa.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#pov-4
besedilo: »Glavni osi: $I_{yz} = 0$; $I_{1,2} = I_s \pm R$, kot iz $\tan 2\varphi_0 = \dfrac{2 I_{yz}}{I_z - I_y}$, s preizkusom, katera os nosi $I_1$.« -/
theorem pov_4 {S : Set (ℝ × ℝ)} (h : Lik S) (a c φ : ℝ) (hI : Iz S a - Iy S c ≠ 0) :
    (D1 S a c φ = 0 ↔ Iz1 S a c φ = Is S a c + Rk S a c ∨ Iz1 S a c φ = Is S a c - Rk S a c) ∧
    (D1 S a c φ = 0 ↔ cos (2 * φ) ≠ 0 ∧ tan (2 * φ) = 2 * Iyz S a c / (Iz S a - Iy S c)) := by
  refine ⟨?_, tan_pogoj h.omejen a c φ hI⟩
  have k := krog2 h.omejen a c φ
  constructor
  · intro e
    rw [e] at k
    rcases sq_eq_sq_iff_eq_or_eq_neg.1 (by linarith : (Iz1 S a c φ - Is S a c) ^ 2 = Rk S a c ^ 2) with e | e
    · left; linarith
    · right; linarith
  · rintro (e | e) <;> rw [e] at k <;> exact pow_eq_zero_iff two_ne_zero |>.1 (by linarith)
example := pov_4 (S := (Pr 30 3)) (pr_lik (by norm_num) (by norm_num)) 0 0 0 pr_neenak
/-- Povzetek: odpornostni moment; merodajna je največja razdalja, torej manjši W.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#pov-5
besedilo: »Odpornostni moment $W = \dfrac{I}{e_{\max}}$, $\sigma_{\max} = \dfrac{M}{W}$. Pravokotnik: $\dfrac{b h^2}{6}$; če prerez ni simetričen glede na nevtralno os, je merodajen manjši $W$.« -/
theorem pov_5 : (∀ S c e m s, Lik S → 0 ≤ m → Skrajna S (fun p => p.2 - c) e → (Najv S c m s ↔ s = m / (Iy S c / e))) ∧
    (∀ b h : ℝ, 0 < b → 0 < h → Iy (Pr b h) 0 / (h / 2) = b * h ^ 2 / 6) ∧
    ∀ S c e e', Lik S → 0 < e' → e' ≤ e → Iy S c / e ≤ Iy S c / e' :=
  ⟨fun _ _ _ _ _ h hm he => najv h hm he, fun _ _ hb hh => pr_W hb hh, fun _ c _ _ h h1 h2 => div_le_div_of_nonneg_left (Iy_poz h c).le h1 h2⟩
example := pov_5.1 Tp 5 5 100 1 t_lik (by norm_num) t_e
example := pov_5.2.1 30 6 (by norm_num) (by norm_num)
example := pov_5.2.2 Tp 5 5 2 t_lik (by norm_num) (by norm_num)
/-- Steinerjev izrek za obe obliki.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#izp-1
besedilo: »Steinerjev izrek $I_y = I_{y_T} + a^2 A$ z dokazom in s pogojem, da je ena od vzporednih osi težiščna« -/
theorem izp_1 {S : Set (ℝ × ℝ)} (h : Lik S) {a : ℝ} (ha : a ≠ 0) (c : ℝ) :
    Iy S (c - a) = Iy S c + a ^ 2 * mom 0 0 S ↔ c = zT S := by
  rw [steiner h (c - a), steiner h c]
  have := h.ploscina
  constructor
  · intro e
    have : 2 * a * mom 0 0 S * (zT S - c) = 0 := by linear_combination e
    have := (mul_eq_zero.1 this).resolve_left (by positivity)
    linarith
  · rintro rfl; ring
example := izp_1 (S := (Pr 30 3)) (pr_lik (by norm_num) (by norm_num)) (a := 1) (by norm_num) 0
/-- Glavni osi: enaki formuli kot v razlagi, os s kotom φ₀ pa nosi I₁ natanko tedaj, ko preizkus da I_s + R.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#izp-2
besedilo: »kaj sta glavni težiščni osi ($I_{yz} = 0$), formuli $I_{1,2} = I_s \pm R$ in $\tan 2\varphi_0 = \dfrac{2 I_{yz}}{I_z - I_y}$ ter preizkus, katera os nosi $I_1$;« -/
theorem izp_2 {S : Set (ℝ × ℝ)} (h : Lik S) (φ : ℝ) (hI : Iz S (yT S) - Iy S (zT S) ≠ 0) :
    (D1 S (yT S) (zT S) φ = 0 ↔ cos (2 * φ) ≠ 0 ∧ tan (2 * φ) = 2 * Iyz S (yT S) (zT S) / (Iz S (yT S) - Iy S (zT S))) ∧
    IsGreatest (Set.range (Iz1 S (yT S) (zT S))) (Is S (yT S) (zT S) + Rk S (yT S) (zT S)) ∧
    IsLeast (Set.range (Iz1 S (yT S) (zT S))) (Is S (yT S) (zT S) - Rk S (yT S) (zT S)) ∧
    (IsGreatest (Set.range (Iz1 S (yT S) (zT S))) (Iz1 S (yT S) (zT S) φ) ↔ Iz1 S (yT S) (zT S) φ = Is S (yT S) (zT S) + Rk S (yT S) (zT S)) := by
  have g := glavna h.omejen (yT S) (zT S)
  exact ⟨tan_pogoj h.omejen _ _ φ hI, g.1, g.2, fun k => k.unique g.1, fun k => k ▸ g.1⟩
example := izp_2 l_lik fL (by rw [l_t.1, l_t.2.1, l_I.1, l_I.2.1]; norm_num)
/-- Stalna vsota (ker je y′² + z′² = y² + z²) in simetrijska os pod poljubnim kotom kot glavna os.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#izp-3
besedilo: »zakaj je $I_y + I_z$ pri zasuku osi stalna in zakaj je simetrijska os vedno glavna os;« -/
theorem izp_3 {S : Set (ℝ × ℝ)} (h : Lik S) (a c : ℝ) :
    (∀ φ y z : ℝ, (y * cos φ + z * sin φ) ^ 2 + (-y * sin φ + z * cos φ) ^ 2 = y ^ 2 + z ^ 2) ∧
    (∀ φ, Iz1 S a c φ + Iz1 S a c (φ + π / 2) = Iy S c + Iz S a) ∧ (SimN S a → D1 S a c 0 = 0) ∧ ∀ φ, SimO S a c φ → D1 S a c φ = 0 := by
  refine ⟨fun φ y z => by linear_combination (y ^ 2 + z ^ 2) * sin_sq_add_cos_sq φ, (vsota_stalna h a c).1, fun hs => ?_, fun _ hs => (os_nic hs).1⟩
  rw [(zasuk2 h.omejen a c 0).2, (sim_nic hs h c).1]; simp
example := (izp_3 (S := (Pr 30 3)) (pr_lik (by norm_num) (by norm_num)) 0 0).2.2.1 (pr_sim 30 3)
example := (izp_3 kv.1 0 0).2.2.2 _ kv_os
/-- Napetost M/W; merodajen je W z največjo razdaljo.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#izp-4
besedilo: »definicijo odpornostnega momenta $W = \dfrac{I}{e_{\max}}$, zvezo $\sigma_{\max} = \dfrac{M}{W}$ in kateri $W$ je merodajen pri nesimetričnem prerezu.« -/
theorem izp_4 {S : Set (ℝ × ℝ)} (h : Lik S) {c e e' m s : ℝ} (hm : 0 ≤ m) (he : Skrajna S (fun p => p.2 - c) e) (h0 : 0 < e') (h1 : e' ≤ e) :
    (Najv S c m s ↔ s = m / (Iy S c / e)) ∧ Iy S c / e ≤ Iy S c / e' := ⟨najv h hm he, pov_5.2.2 S c e e' h h0 h1⟩
example := izp_4 t_lik (e' := 2) (m := 100) (s := 1) (by norm_num) t_e (by norm_num) (by norm_num)

/-! ## Naloga 1: Z-profil -/
/-- Stojina, zgornja in spodnja pasnica Z-profila. -/ noncomputable def zs : Set (ℝ × ℝ) := prav (-(1 / 2)) (1 / 2) (-5) 5
@[inherit_doc zs] noncomputable def zz : Set (ℝ × ℝ) := prav (-(9 / 2)) (-(1 / 2)) 4 5
@[inherit_doc zs] noncomputable def zd : Set (ℝ × ℝ) := prav (1 / 2) (9 / 2) (-5) (-4)
/-- Z-profil. -/ noncomputable def Zp : Set (ℝ × ℝ) := (zs ∪ zz) ∪ zd
/-- pomozno -/ theorem zs_lik : Lik zs := prav_lik (by norm_num) (by norm_num)
/-- pomozno -/ theorem zz_lik : Lik zz := prav_lik (by norm_num) (by norm_num)
/-- pomozno -/ theorem zd_lik : Lik zd := prav_lik (by norm_num) (by norm_num)
/-- pomozno -/ theorem z_loc1 : MeasureTheory.AEDisjoint MeasureTheory.volume zs zz := prav_loceno (by norm_num)
/-- pomozno -/ theorem z_loc2 : MeasureTheory.AEDisjoint MeasureTheory.volume (zs ∪ zz) zd :=
  MeasureTheory.AEDisjoint.union_left (prav_loceno (by norm_num)) (prav_loceno (by norm_num))
/-- pomozno -/ theorem z_lik : Lik Zp := unija_lik (unija_lik zs_lik zz_lik z_loc1) zd_lik z_loc2
/-- pomozno -/ theorem z_mom (i j : ℕ) : mom i j Zp = mom i j zs + mom i j zz + mom i j zd := by
  rw [Zp, mom_unija i j z_loc2 zd_lik.merljiv (zs_lik.omejen.union zz_lik.omejen) zd_lik.omejen,
    mom_unija i j z_loc1 zz_lik.merljiv zs_lik.omejen zz_lik.omejen]
/-- pomozno -/ theorem zs_mom : mom 0 0 zs = 10 ∧ mom 1 0 zs = 0 ∧ mom 0 1 zs = 0 ∧ mom 2 0 zs = 5 / 6 ∧ mom 0 2 zs = 250 / 3 ∧ mom 1 1 zs = 0 := by
  simp only [zs, mom_prav _ _ (by norm_num : (-(1 / 2) : ℝ) ≤ 1 / 2) (by norm_num : (-5 : ℝ) ≤ 5)]; norm_num
/-- pomozno -/ theorem zz_mom : mom 0 0 zz = 4 ∧ mom 1 0 zz = -10 ∧ mom 0 1 zz = 18 ∧ mom 2 0 zz = 91 / 3 ∧ mom 0 2 zz = 244 / 3 ∧ mom 1 1 zz = -45 := by
  simp only [zz, mom_prav _ _ (by norm_num : (-(9 / 2) : ℝ) ≤ -(1 / 2)) (by norm_num : (4 : ℝ) ≤ 5)]; norm_num
/-- pomozno -/ theorem zd_mom : mom 0 0 zd = 4 ∧ mom 1 0 zd = 10 ∧ mom 0 1 zd = -18 ∧ mom 2 0 zd = 91 / 3 ∧ mom 0 2 zd = 244 / 3 ∧ mom 1 1 zd = -45 := by
  simp only [zd, mom_prav _ _ (by norm_num : ((1 / 2) : ℝ) ≤ 9 / 2) (by norm_num : (-5 : ℝ) ≤ -4)]; norm_num
/-- pomozno -/ theorem z_I : yT Zp = 0 ∧ zT Zp = 0 ∧ mom 0 0 Zp = 18 ∧ Iy Zp 0 = 246 ∧ Iz Zp 0 = 61.5 ∧ Iyz Zp 0 0 = -90 := by
  obtain ⟨a, b, c, d, e, f⟩ := zs_mom
  obtain ⟨a', b', c', d', e', f'⟩ := zz_mom
  obtain ⟨a'', b'', c'', d'', e'', f''⟩ := zd_mom
  rw [Iy_mom z_lik.omejen, Iz_mom z_lik.omejen, Iyz_mom z_lik.omejen, yT, zT]
  simp only [z_mom, a, b, c, d, e, f, a', b', c', d', e', f', a'', b'', c'', d'', e'', f'']; norm_num
/-- pomozno -/ theorem z_IsR : Is Zp 0 0 = 153.75 ∧ Rk Zp 0 0 = 2.25 * √3281 := by
  rw [Is, Rk, z_I.2.2.2.1, z_I.2.2.2.2.1, z_I.2.2.2.2.2]
  refine ⟨by norm_num, ?_⟩
  rw [show ((246 - 61.5) / 2 : ℝ) ^ 2 + (-90) ^ 2 = 2.25 ^ 2 * 3281 by norm_num, Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
/-- pomozno -/ theorem q_meja : 57.28 < √3281 ∧ √3281 < 57.28002 := ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩
/-- Kot glavne osi Z-profila: 2φ₀ = arctan (40/41). -/ noncomputable def fZ : ℝ := arctan (40 / 41) / 2
/-- pomozno -/ theorem fZ_cs : cos (2 * fZ) = 41 / √3281 ∧ sin (2 * fZ) = 40 / √3281 := by
  have e : √(1 + (40 / 41 : ℝ) ^ 2) = √3281 / 41 := by
    rw [show (1 + (40 / 41) ^ 2 : ℝ) = 3281 / 41 ^ 2 by norm_num, Real.sqrt_div (by norm_num), Real.sqrt_sq (by norm_num)]
  rw [fZ, mul_div_cancel₀ _ two_ne_zero, cos_arctan, sin_arctan, e]
  have := q_meja.1
  constructor <;> field_simp
/-- pomozno -/ theorem fZ_meja : 0.38652 < fZ ∧ fZ < 0.38654 := by
  have h1 : arctan (1 / 81) + arctan (40 / 41) = π / 4 := by rw [arctan_add (by norm_num), ← arctan_one]; norm_num
  have := arctan_meja (x := 1 / 81) (u := 0.012345) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have p1 := pi_gt_d6
  have p2 := pi_lt_d6
  rw [fZ, show arctan (40 / 41) = π / 4 - arctan (1 / 81) by linarith]; constructor <;> linarith [this.1, this.2]
/-- pomozno -/ theorem fZ_s : |sin fZ - 0.3770| < 0.00005 ∧ |cos fZ - 0.9262| < 0.00005 := by
  have hs : 0 < sin fZ := sin_pos_of_pos_of_lt_pi (by linarith [fZ_meja.1]) (by linarith [fZ_meja.2, pi_gt_three])
  have hc : 0 < cos fZ := cos_pos_of_mem_Ioo ⟨by linarith [fZ_meja.1, pi_gt_three], by linarith [fZ_meja.2, pi_gt_three]⟩
  have k := sin_sq_add_cos_sq fZ
  have c := fZ_cs.1
  have q := q_meja
  have c1 : 0.71578 < cos (2 * fZ) := by rw [c, lt_div_iff₀ (by linarith)]; linarith
  have c2 : cos (2 * fZ) < 0.71579 := by rw [c, div_lt_iff₀ (by linarith)]; linarith
  rw [cos_two_mul] at c1 c2
  rw [abs_lt, abs_lt]
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
  · nlinarith
  · nlinarith
  · nlinarith
  · nlinarith
/-- pomozno -/ theorem fZ_e : 6.3275 < 4.5 * sin fZ + 5 * cos fZ ∧ 4.5 * sin fZ + 5 * cos fZ < 6.3276 := by
  obtain ⟨h1, h2⟩ := fZ_s
  have a := abs_lt.1 h1
  have b := abs_lt.1 h2
  have q := q_meja
  have hq : 0 < √3281 := by linarith
  have e : (4.5 * sin fZ + 5 * cos fZ) ^ 2 = 22.625 + 997.375 / √3281 := by
    have c := fZ_cs.1
    have s := fZ_cs.2
    rw [cos_two_mul] at c
    rw [sin_two_mul] at s
    rw [show 997.375 / √3281 = 2.375 * (41 / √3281) + 22.5 * (40 / √3281) by ring, ← c, ← s]
    linear_combination 20.25 * sin_sq_add_cos_sq fZ
  have l : 17.41226 < 997.375 / √3281 := by rw [lt_div_iff₀ hq]; linarith
  have u : 997.375 / √3281 < 17.4123 := by rw [div_lt_iff₀ hq]; linarith
  constructor <;> nlinarith
/-- Točkovna simetrija, težišče v izhodišču, ploščine delov.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#z-1
besedilo: »Težišče: prerez je točkovno simetričen glede na izhodišče (vsaki točki $(y;\ z)$ pripada točka $(-y;\ -z)$), zato je težišče v izhodišču. Ploščine: stojina $10\,\mathrm{cm^2}$, vsaka pasnica $4\,\mathrm{cm^2}$, skupaj $18\,\mathrm{cm^2}$.« -/
theorem z_1 : (∀ y z, (y, z) ∈ Zp ↔ (-y, -z) ∈ Zp) ∧ yT Zp = 0 ∧ zT Zp = 0 ∧ mom 0 0 zs = 10 ∧ mom 0 0 zz = 4 ∧ mom 0 0 zd = 4 ∧ mom 0 0 Zp = 18 := by
  refine ⟨fun y z => ?_, z_I.1, z_I.2.1, zs_mom.1, zz_mom.1, zd_mom.1, z_I.2.2.1⟩
  simp only [Zp, zs, zz, zd, prav, Set.mem_union, Set.mem_prod, Set.mem_Icc]
  constructor
  · rintro ((⟨⟨_, _⟩, _, _⟩ | ⟨⟨_, _⟩, _, _⟩) | ⟨⟨_, _⟩, _, _⟩)
    · left; left; refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith
    · right; refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith
    · left; right; refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith
  · rintro ((⟨⟨_, _⟩, _, _⟩ | ⟨⟨_, _⟩, _, _⟩) | ⟨⟨_, _⟩, _, _⟩)
    · left; left; refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith
    · right; refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith
    · left; right; refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith
/-- Težišča pasnic in stojine.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#z-2
besedilo: »Težišči pasnic: zgornja $(-2{,}5;\ 4{,}5)\,\mathrm{cm}$, spodnja $(2{,}5;\ -4{,}5)\,\mathrm{cm}$. Težišče stojine je v izhodišču, zato stojina nima Steinerjevih členov.« -/
theorem z_2 : (yT zz, zT zz) = ((-2.5, 4.5) : ℝ × ℝ) ∧ (yT zd, zT zd) = ((2.5, -4.5) : ℝ × ℝ) ∧ (yT zs, zT zs) = ((0, 0) : ℝ × ℝ) ∧
    (zT zs - zT Zp) ^ 2 * mom 0 0 zs = 0 ∧ (yT zs - yT Zp) ^ 2 * mom 0 0 zs = 0 := by
  obtain ⟨a, b, c, -⟩ := zs_mom
  obtain ⟨a', b', c', -⟩ := zz_mom
  obtain ⟨a'', b'', c'', -⟩ := zd_mom
  rw [z_I.1, z_I.2.1]
  simp only [yT, zT, a, b, c, a', b', c', a'', b'', c'']; norm_num
/-- I_y Z-profila.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#z-3
besedilo: »$I_y = \dfrac{1 \cdot 10^3}{12} + 2 \cdot \left(\dfrac{4 \cdot 1^3}{12} + 4{,}5^2 \cdot 4\right) = 246\,\mathrm{cm^4}$.« -/
theorem z_3 : Iy Zp (zT Zp) = 1 * 10 ^ 3 / 12 + 2 * (4 * 1 ^ 3 / 12 + 4.5 ^ 2 * 4) ∧ Iy Zp (zT Zp) = 246 := by
  rw [z_I.2.1, z_I.2.2.2.1]; norm_num
/-- I_z Z-profila.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#z-4
besedilo: »$I_z = \dfrac{10 \cdot 1^3}{12} + 2 \cdot \left(\dfrac{1 \cdot 4^3}{12} + 2{,}5^2 \cdot 4\right) = 61{,}5\,\mathrm{cm^4}$.« -/
theorem z_4 : Iz Zp (yT Zp) = 10 * 1 ^ 3 / 12 + 2 * (1 * 4 ^ 3 / 12 + 2.5 ^ 2 * 4) ∧ Iz Zp (yT Zp) = 61.5 := by
  rw [z_I.1, z_I.2.2.2.2.1]; norm_num
/-- I_yz Z-profila; lastni deviacijski momenti so 0.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#z-5
besedilo: »Lastni deviacijski momenti pravokotnikov so $0$, ostaneta Steinerjeva člena pasnic: $I_{yz} = (-2{,}5) \cdot 4{,}5 \cdot 4 + 2{,}5 \cdot (-4{,}5) \cdot 4 = -90\,\mathrm{cm^4}$.« -/
theorem z_5 : (∀ a b c d : ℝ, a < b → c < d → Iyz (prav a b c d) (yT (prav a b c d)) (zT (prav a b c d)) = 0) ∧
    Iyz Zp (yT Zp) (zT Zp) = -2.5 * 4.5 * 4 + 2.5 * -4.5 * 4 ∧ Iyz Zp (yT Zp) (zT Zp) = -90 := by
  refine ⟨fun a b c d h1 h2 => ?_, by rw [z_I.1, z_I.2.1, z_I.2.2.2.2.2]; norm_num, by rw [z_I.1, z_I.2.1, z_I.2.2.2.2.2]⟩
  have hs : SimN (prav a b c d) ((a + b) / 2) := by
    intro y z; simp only [prav, Set.mem_prod, Set.mem_Icc]
    constructor <;> rintro ⟨⟨h1, h2⟩, h3⟩ <;> exact ⟨⟨by linarith, by linarith⟩, h3⟩
  have := prav_lik h1 h2
  rw [(sim_nic hs this 0).2]; exact (sim_nic hs this _).1
example := z_5.1 0 1 0 6 (by norm_num) (by norm_num)
/-- I_s in polovična razlika.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#z-6
besedilo: »$I_s = \dfrac{246 + 61{,}5}{2} = 153{,}75\,\mathrm{cm^4}$, polovična razlika $\dfrac{246 - 61{,}5}{2} = 92{,}25\,\mathrm{cm^4}$.« -/
theorem z_6 : Is Zp (yT Zp) (zT Zp) = (246 + 61.5) / 2 ∧ Is Zp (yT Zp) (zT Zp) = 153.75 ∧ (Iy Zp (zT Zp) - Iz Zp (yT Zp)) / 2 = 92.25 := by
  rw [z_I.1, z_I.2.1, z_IsR.1, z_I.2.2.2.1, z_I.2.2.2.2.1]; norm_num
/-- Polmer R.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#z-7
besedilo: »$R = \sqrt{92{,}25^2 + 90^2} \approx 128{,}88\,\mathrm{cm^4}$.« -/
theorem z_7 : Rk Zp (yT Zp) (zT Zp) = √(92.25 ^ 2 + 90 ^ 2) ∧ |Rk Zp (yT Zp) (zT Zp) - 128.88| < 0.005 := by
  constructor
  · rw [z_I.1, z_I.2.1, Rk, z_I.2.2.2.1, z_I.2.2.2.2.1, z_I.2.2.2.2.2]; norm_num
  · rw [z_I.1, z_I.2.1, z_IsR.2, abs_lt]; constructor <;> linarith [q_meja.1, q_meja.2]
/-- Glavna momenta Z-profila.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#z-8
besedilo: »$I_1 = 153{,}75 + 128{,}88 \approx 282{,}63\,\mathrm{cm^4}$, $I_2 = 153{,}75 - 128{,}88 \approx 24{,}87\,\mathrm{cm^4}$.« -/
theorem z_8 : ∃ I₁ I₂, IsGreatest (Set.range (Iz1 Zp (yT Zp) (zT Zp))) I₁ ∧ IsLeast (Set.range (Iz1 Zp (yT Zp) (zT Zp))) I₂ ∧
    |I₁ - 282.63| < 0.005 ∧ |I₂ - 24.87| < 0.005 := by
  refine ⟨_, _, (glavna z_lik.omejen _ _).1, (glavna z_lik.omejen _ _).2, ?_⟩
  rw [z_I.1, z_I.2.1, z_IsR.1, z_IsR.2, abs_lt, abs_lt]
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith [q_meja.1, q_meja.2]
/-- Kot glavne osi Z-profila.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#z-9
besedilo: »$\tan 2\varphi_0 = \dfrac{2 \cdot (-90)}{61{,}5 - 246} \approx 0{,}9756$, torej $2\varphi_0 \approx 44{,}29^\circ$ in $\varphi_0 \approx 22{,}15^\circ$.« -/
theorem z_9 : |2 * Iyz Zp (yT Zp) (zT Zp) / (Iz Zp (yT Zp) - Iy Zp (zT Zp)) - 0.9756| < 0.00005 ∧
    tan (2 * fZ) = 2 * Iyz Zp (yT Zp) (zT Zp) / (Iz Zp (yT Zp) - Iy Zp (zT Zp)) ∧ |2 * fZ * 180 / π - 44.29| < 0.005 ∧ |fZ * 180 / π - 22.15| < 0.005 := by
  have p1 := pi_gt_d6
  have p2 := pi_lt_d6
  have hp := pi_pos
  rw [fZ, mul_div_cancel₀ _ two_ne_zero, tan_arctan, ← mul_div_cancel₀ (arctan (40 / 41)) two_ne_zero, mul_div_assoc 2, ← fZ,
    z_I.1, z_I.2.1, z_I.2.2.2.1, z_I.2.2.2.2.1, z_I.2.2.2.2.2]
  refine ⟨by norm_num [abs_lt], by norm_num, ?_, ?_⟩ <;>
  · rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hp, div_lt_iff₀ hp]; constructor <;> linarith [fZ_meja.1, fZ_meja.2]
/-- pomozno -/ theorem z_glavna : Iz1 Zp 0 0 fZ = Is Zp 0 0 + Rk Zp 0 0 := by
  rw [(zasuk2 z_lik.omejen _ _ _).1, z_IsR.1, z_IsR.2, z_I.2.2.2.1, z_I.2.2.2.2.1, z_I.2.2.2.2.2, fZ_cs.1, fZ_cs.2]
  have h := Real.mul_self_sqrt (show (0 : ℝ) ≤ 3281 by norm_num)
  have := q_meja.1
  field_simp
  norm_num
  linarith
/-- Preizkus: os pod φ₀ nosi I₁.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#z-10
besedilo: »Preizkus: $\cos 44{,}29^\circ \approx 0{,}7158$, $\sin 44{,}29^\circ \approx 0{,}6983$, zato $I_{y'} = 153{,}75 + 92{,}25 \cdot 0{,}7158 + 90 \cdot 0{,}6983 \approx 282{,}63\,\mathrm{cm^4}$. Os, zavrtena za $22{,}15^\circ$ od $y$ proti $z$, nosi $I_1$.« -/
theorem z_10 : |cos (2 * fZ) - 0.7158| < 0.00005 ∧ |sin (2 * fZ) - 0.6983| < 0.00005 ∧ |Iz1 Zp (yT Zp) (zT Zp) fZ - 282.63| < 0.005 ∧
    |(153.75 + 92.25 * 0.7158 + 90 * 0.6983 : ℝ) - 282.63| < 0.005 ∧ IsGreatest (Set.range (Iz1 Zp (yT Zp) (zT Zp))) (Iz1 Zp (yT Zp) (zT Zp) fZ) := by
  have q := q_meja
  have hq : 0 < √3281 := by linarith
  rw [z_I.1, z_I.2.1, z_glavna]
  refine ⟨?_, ?_, ?_, by norm_num [abs_lt], (glavna z_lik.omejen _ _).1⟩
  · rw [fZ_cs.1, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hq, div_lt_iff₀ hq]; constructor <;> linarith
  · rw [fZ_cs.2, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hq, div_lt_iff₀ hq]; constructor <;> linarith
  · rw [z_IsR.1, z_IsR.2, abs_lt]; constructor <;> linarith
/-- Najbolj oddaljeno vlakno od zasukane osi je oglišče (−4,5; 5), enako daleč je (4,5; −5).
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#z-11
besedilo: »Najbolj oddaljeno vlakno: razdalja točke od osi $y'$ je $z' = -y\sin\varphi_0 + z\cos\varphi_0$, s $\sin 22{,}15^\circ \approx 0{,}3770$ in $\cos 22{,}15^\circ \approx 0{,}9262$. Največja je v zunanjem oglišču zgornje pasnice $(-4{,}5;\ 5)$: $e_{\max} = 4{,}5 \cdot 0{,}3770 + 5 \cdot 0{,}9262 \approx 6{,}328\,\mathrm{cm}$. Zaradi točkovne simetrije je enako oddaljeno oglišče $(4{,}5;\ -5)$.« -/
theorem z_11 : Skrajna Zp (fun p => -p.1 * sin fZ + p.2 * cos fZ) (4.5 * sin fZ + 5 * cos fZ) ∧ ((-4.5, 5) : ℝ × ℝ) ∈ Zp ∧ ((4.5, -5) : ℝ × ℝ) ∈ Zp ∧
    |-(4.5) * sin fZ + -5 * cos fZ| = 4.5 * sin fZ + 5 * cos fZ ∧ |sin fZ - 0.3770| < 0.00005 ∧ |cos fZ - 0.9262| < 0.00005 ∧
    |4.5 * sin fZ + 5 * cos fZ - 6.328| < 0.0005 ∧ |(4.5 * 0.3770 + 5 * 0.9262 : ℝ) - 6.328| ≤ 0.0005 := by
  obtain ⟨h1, h2⟩ := fZ_s
  have a := abs_lt.1 h1
  have b := abs_lt.1 h2
  have m1 : ((-4.5, 5) : ℝ × ℝ) ∈ Zp := Or.inl (Or.inr ⟨⟨by norm_num, by norm_num⟩, ⟨by norm_num, by norm_num⟩⟩)
  refine ⟨⟨⟨_, m1, ?_⟩, ?_⟩, m1, Or.inr ⟨⟨by norm_num, by norm_num⟩, ⟨by norm_num, by norm_num⟩⟩, ?_, h1, h2, ?_, by norm_num [abs_le]⟩
  · simp only [neg_neg]; exact abs_of_pos (by linarith)
  · rintro _ ⟨p, hp, rfl⟩
    have : (-4.5 ≤ p.1 ∧ p.1 ≤ 4.5) ∧ -5 ≤ p.2 ∧ p.2 ≤ 5 := by
      rcases hp with (hp | hp) | hp <;> obtain ⟨⟨_, _⟩, _, _⟩ := hp <;> refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith
    obtain ⟨⟨_, _⟩, _, _⟩ := this
    have s0 : 0 < sin fZ := by linarith
    have c0 : 0 < cos fZ := by linarith
    refine abs_le.2 ⟨?_, ?_⟩ <;> nlinarith
  · rw [abs_of_neg (by linarith)]; ring
  · rw [abs_lt]; constructor <;> linarith [fZ_e.1, fZ_e.2]
/-- W₁ z zaokroženima vrednostma lekcije; točni količnik I₁/e_max se zaokroži na 44,67.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#z-12
besedilo: »$W_1 = \dfrac{282{,}63}{6{,}328} \approx 44{,}66\,\mathrm{cm^3} = 44660\,\mathrm{mm^3}$.« -/
theorem z_12 : |(282.63 / 6.328 : ℝ) - 44.66| < 0.005 ∧ (44.66 * 1000 : ℝ) = 44660 ∧
    |Iz1 Zp (yT Zp) (zT Zp) fZ / (4.5 * sin fZ + 5 * cos fZ) - 44.67| < 0.005 := by
  have a := fZ_e
  have b := abs_lt.1 z_10.2.2.1
  refine ⟨by norm_num [abs_lt], by norm_num, ?_⟩
  have h0 : 0 < 4.5 * sin fZ + 5 * cos fZ := by linarith
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ h0, div_lt_iff₀ h0]; constructor <;> linarith
/-- pomozno -/ theorem z_meje : 44.665 < Iz1 Zp (yT Zp) (zT Zp) fZ / (4.5 * sin fZ + 5 * cos fZ) ∧ Iz1 Zp (yT Zp) (zT Zp) fZ / (4.5 * sin fZ + 5 * cos fZ) < 44.675 := by
  have := abs_lt.1 z_12.2.2
  constructor <;> linarith
/-- Dopustni moment: največja napetost |M z′/I₁| na prerezu je M/W₁ in ne preseže 120 MPa natanko do M = 120 W₁.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#z-13
besedilo: »$M_{\mathrm{dop}} = \sigma_{\mathrm{dop}} W_1 = 120 \cdot 44660 \approx 5{,}36 \cdot 10^6\,\mathrm{N\,mm}$.« -/
theorem z_13 : (∀ W m : ℝ, 0 < W → (m / W ≤ 120 ↔ m ≤ 120 * W)) ∧ |(120 * 44660 : ℝ) - 5.36 * 10 ^ 6| < 0.005 * 10 ^ 6 ∧
    ∀ m : ℝ, 0 ≤ m → IsGreatest ((fun p : ℝ × ℝ => |m * (-p.1 * sin fZ + p.2 * cos fZ) / Iz1 Zp 0 0 fZ|) '' Zp) (m / (Iz1 Zp 0 0 fZ / (4.5 * sin fZ + 5 * cos fZ))) :=
  ⟨fun W m hW => div_le_iff₀ hW, by norm_num [abs_lt], fun m hm => najv_os (by have := abs_lt.1 z_10.2.2.1; rw [z_I.1, z_I.2.1] at this; linarith) hm z_11.1⟩
example := z_13.1 44660 1000 (by norm_num)
example := z_13.2.2 1000 (by norm_num)
/-- Odgovor za Z-profil (M_dop v kN m: 120 N/mm² · W₁ · 1000 mm³/cm³ / 10⁶).
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#z-odgovor
besedilo: »Odgovor: $I_y = 246\,\mathrm{cm^4}$, $I_z = 61{,}5\,\mathrm{cm^4}$, $I_{yz} = -90\,\mathrm{cm^4}$; $I_1 \approx 282{,}6\,\mathrm{cm^4}$ okrog osi pod $22{,}15^\circ$, $I_2 \approx 24{,}9\,\mathrm{cm^4}$; $W_1 \approx 44{,}7\,\mathrm{cm^3}$ in $M_{\mathrm{dop}} \approx 5{,}36\,\mathrm{kN\,m}$. Kontrola: $I_1 + I_2 = I_y + I_z = 307{,}5\,\mathrm{cm^4}$.« -/
theorem z_odgovor : (Iy Zp (zT Zp) = 246 ∧ Iz Zp (yT Zp) = 61.5 ∧ Iyz Zp (yT Zp) (zT Zp) = -90) ∧
    (|Iz1 Zp (yT Zp) (zT Zp) fZ - 282.6| < 0.05 ∧ |fZ * 180 / π - 22.15| < 0.005 ∧ |Iz1 Zp (yT Zp) (zT Zp) (fZ + π / 2) - 24.9| < 0.05) ∧
    |Iz1 Zp (yT Zp) (zT Zp) fZ / (4.5 * sin fZ + 5 * cos fZ) - 44.7| < 0.05 ∧
    |120 * (Iz1 Zp (yT Zp) (zT Zp) fZ / (4.5 * sin fZ + 5 * cos fZ) * 1000) / 10 ^ 6 - 5.36| < 0.005 ∧
    Iz1 Zp (yT Zp) (zT Zp) fZ + Iz1 Zp (yT Zp) (zT Zp) (fZ + π / 2) = Iy Zp (zT Zp) + Iz Zp (yT Zp) ∧ Iy Zp (zT Zp) + Iz Zp (yT Zp) = 307.5 := by
  have b := abs_lt.1 z_10.2.2.1
  have v := (vsota_stalna z_lik (yT Zp) (zT Zp)).1 fZ
  have v2 : Iy Zp (zT Zp) + Iz Zp (yT Zp) = 307.5 := by rw [z_3.2, z_4.2]; norm_num
  have w := z_meje
  refine ⟨⟨z_3.2, z_4.2, z_5.2.2⟩, ⟨?_, z_9.2.2.2, ?_⟩, ?_, ?_, v, v2⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-! ## Naloga 2: Steinerjev izrek in dve netežiščni osi -/
/-- Razvoj integrala po oddaljenosti ζ = z − z_T od težiščne osi, z − c = ζ + a.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#n2-2
besedilo: »$I_y = \int_A (\zeta + a)^2\,\mathrm{d}A = \int_A \zeta^2\,\mathrm{d}A + 2a\int_A \zeta\,\mathrm{d}A + a^2\int_A \mathrm{d}A$.« -/
theorem n2_2 {S : Set (ℝ × ℝ)} (h : Lik S) (a : ℝ) :
    Iy S (zT S - a) = ∫ p in S, ((p.2 - zT S) + a) ^ 2 ∧
    ∫ p in S, ((p.2 - zT S) + a) ^ 2 = (∫ p in S, (p.2 - zT S) ^ 2) + 2 * a * (∫ p in S, (p.2 - zT S)) + a ^ 2 * ∫ _p in S, (1 : ℝ) := by
  have e : Iy S (zT S - a) = ∫ p in S, ((p.2 - zT S) + a) ^ 2 := by rw [Iy]; congr 1; funext p; ring
  refine ⟨e, ?_⟩
  rw [← e, (premik_osi h a).2]
  have : ∫ p in S, (p.2 - zT S) = 0 := (staticni_tezisce h 0).1
  rw [this, mul_zero, add_zero, Iy, mom]; simp
example := n2_2 (S := (Pr 30 3)) (pr_lik (by norm_num) (by norm_num)) 1
/-- Trije integrali: I_T, 0 in ploščina.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#n2-3
besedilo: »Prvi integral je $I_{y_T}$, tretji je ploščina $A$. Srednji je statični moment glede na težiščno os, ki je $0$. Sledi $I_y = I_{y_T} + a^2 A$.« -/
theorem n2_3 {S : Set (ℝ × ℝ)} (h : Lik S) (a : ℝ) : ∫ _p in S, (1 : ℝ) = MeasureTheory.volume.real S ∧ ∫ p in S, (p.2 - zT S) = 0 ∧
    Iy S (zT S - a) = Iy S (zT S) + a ^ 2 * MeasureTheory.volume.real S :=
  ⟨by simp [MeasureTheory.Measure.real], (staticni_tezisce h 0).1, by rw [← mom_ploscina]; exact (premik_osi h a).2⟩
example := n2_3 (S := (Pr 30 3)) (pr_lik (by norm_num) (by norm_num)) 1
/-- Srednji člen 2a∫(z − c) dA izgine natanko tedaj, ko je os z = c težiščna; I je najmanjši na težiščni osi.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#n2-4
besedilo: »Samo tedaj srednji člen izgine. Posledica: med vsemi vzporednimi osmi je $I$ najmanjši glede na težiščno.« -/
theorem n2_4 {S : Set (ℝ × ℝ)} (h : Lik S) {a : ℝ} (ha : a ≠ 0) (c : ℝ) : (2 * a * Sy S c = 0 ↔ c = zT S) ∧ Iy S (zT S) ≤ Iy S c :=
  ⟨by rw [mul_eq_zero_iff_left (by positivity), (staticni_tezisce h c).2], (tabela_tezisce h).2.2 ⟨c, rfl⟩⟩
example := n2_4 (S := (Pr 30 3)) (pr_lik (by norm_num) (by norm_num)) (a := 1) (by norm_num) 1
/-- Pravokotnik 6 × 12 nad spodnjim robom z = 0. -/ noncomputable def P6 : Set (ℝ × ℝ) := prav 0 6 0 12
/-- pomozno -/ theorem p6 : Lik P6 ∧ zT P6 = 6 ∧ mom 0 0 P6 = 72 ∧ Iy P6 6 = 864 := by
  have l : Lik P6 := prav_lik (by norm_num) (by norm_num)
  have e : ∀ i j : ℕ, mom i j P6 = _ := fun i j => mom_prav i j (by norm_num) (by norm_num)
  refine ⟨l, ?_⟩
  rw [zT, Iy_mom l.omejen]; simp only [e]; norm_num
/-- Težiščna os pravokotnika 6 × 12.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#n2-5
besedilo: »Pravokotnik, težiščna os: $I_T = \dfrac{6 \cdot 12^3}{12} = 864\,\mathrm{cm^4}$, ploščina $A = 6 \cdot 12 = 72\,\mathrm{cm^2}$.« -/
theorem n2_5 : Iy P6 (zT P6) = 6 * 12 ^ 3 / 12 ∧ Iy P6 (zT P6) = 864 ∧ mom 0 0 P6 = 6 * 12 ∧ mom 0 0 P6 = 72 := by
  rw [p6.2.1, p6.2.2.1, p6.2.2.2]; norm_num
/-- Spodnji rob.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#n2-6
besedilo: »Spodnji rob je od težišča oddaljen $6\,\mathrm{cm}$: $I_{\mathrm{rob}} = 864 + 6^2 \cdot 72 = 3456\,\mathrm{cm^4}$ (to je $\dfrac{b h^3}{3}$).« -/
theorem n2_6 : |zT P6 - 0| = 6 ∧ Iy P6 0 = 864 + 6 ^ 2 * 72 ∧ Iy P6 0 = 3456 ∧ Iy P6 0 = 6 * 12 ^ 3 / 3 := by
  rw [steiner p6.1 0, p6.2.1, p6.2.2.1, p6.2.2.2]; norm_num
/-- Os 2 cm nad robom.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#n2-7
besedilo: »Os $2\,\mathrm{cm}$ nad robom je od težišča oddaljena $4\,\mathrm{cm}$: $I = 864 + 4^2 \cdot 72 = 2016\,\mathrm{cm^4}$.« -/
theorem n2_7 : |zT P6 - 2| = 4 ∧ Iy P6 2 = 864 + 4 ^ 2 * 72 ∧ Iy P6 2 = 2016 := by
  rw [steiner p6.1 2, p6.2.1, p6.2.2.1, p6.2.2.2]; norm_num
/-- Napačna pot neposredno z roba.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#n2-8
besedilo: »Napačna pot, neposredno z roba na to os z odmikom $2\,\mathrm{cm}$: $3456 + 2^2 \cdot 72 = 3744\,\mathrm{cm^4}$ ali $3456 - 2^2 \cdot 72 = 3168\,\mathrm{cm^4}$. Nobena vrednost ni $2016\,\mathrm{cm^4}$.« -/
theorem n2_8 : Iy P6 0 + 2 ^ 2 * mom 0 0 P6 = 3744 ∧ Iy P6 0 - 2 ^ 2 * mom 0 0 P6 = 3168 ∧ Iy P6 2 = 2016 ∧ Iy P6 0 + 2 ^ 2 * mom 0 0 P6 ≠ Iy P6 2 ∧
    Iy P6 0 - 2 ^ 2 * mom 0 0 P6 ≠ Iy P6 2 := by
  rw [n2_7.2.2, n2_6.2.2.1, p6.2.2.1]; norm_num
/-- Pravilna pot prek težišča.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#n2-9
besedilo: »Odgovor: izrek velja le med težiščno osjo in njej vzporedno osjo. Med dvema netežiščnima osema greš vedno prek težišča: najprej odšteješ $6^2 \cdot 72$, nato prišteješ $4^2 \cdot 72$.« -/
theorem n2_9 : Iy P6 2 = Iy P6 0 - 6 ^ 2 * 72 + 4 ^ 2 * 72 ∧
    ∀ S a c, Lik S → a ≠ 0 → (Iy S (c - a) = Iy S c + a ^ 2 * mom 0 0 S ↔ c = zT S) :=
  ⟨by rw [n2_7.2.2, n2_6.2.2.1]; norm_num, fun _ _ c h ha => izp_1 h ha c⟩
example := n2_9.2 P6 2 6 p6.1 (by norm_num)

/-! ## Naloga 3: kvadrat -/
/-- Kvadrat s stranico 6.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#n3-1
besedilo: »Glede na osi, vzporedni stranicama: $I_y = I_z = \dfrac{6 \cdot 6^3}{12} = 108\,\mathrm{cm^4}$. Obe osi sta simetrijski, zato je $I_{yz} = 0$.« -/
theorem n3_1 : Iy (Pr 6 6) 0 = 6 * 6 ^ 3 / 12 ∧ Iy (Pr 6 6) 0 = 108 ∧ Iz (Pr 6 6) 0 = 108 ∧ SimN (Pr 6 6) 0 ∧ Iyz (Pr 6 6) 0 0 = 0 :=
  ⟨by rw [kv.2.1]; norm_num, kv.2.1, kv.2.2.1, pr_sim 6 6, kv.2.2.2⟩
/-- I_s, R in glavna momenta kvadrata.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#n3-2
besedilo: »Potem je $I_s = 108\,\mathrm{cm^4}$ in $R = \sqrt{0^2 + 0^2} = 0$. Sledi $I_1 = I_2 = 108\,\mathrm{cm^4}$.« -/
theorem n3_2 : Is (Pr 6 6) 0 0 = 108 ∧ Rk (Pr 6 6) 0 0 = 0 ∧ IsGreatest (Set.range (Iz1 (Pr 6 6) 0 0)) 108 ∧ IsLeast (Set.range (Iz1 (Pr 6 6) 0 0)) 108 := by
  have h1 : Is (Pr 6 6) 0 0 = 108 := by rw [Is, kv.2.1, kv.2.2.1]; norm_num
  have h2 : Rk (Pr 6 6) 0 0 = 0 := by rw [Rk, kv.2.1, kv.2.2.1, kv.2.2.2]; norm_num
  have := glavna kv.1.omejen 0 0
  rw [h1, h2, add_zero, sub_zero] at this
  exact ⟨h1, h2, this.1, this.2⟩
/-- Pri vsakem kotu je moment 108 in deviacijski moment 0, tudi okrog diagonale (φ = 45°).
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#n3-3
besedilo: »Formula za zasuk da $I_{y'} = I_s + 0 \cdot \cos 2\varphi - 0 \cdot \sin 2\varphi = 108\,\mathrm{cm^4}$ pri vsakem kotu $\varphi$. Vsaka težiščna os kvadrata je torej glavna os in vztrajnostni moment okrog diagonale je enak kot okrog osi, vzporedne stranici.« -/
theorem n3_3 : (∀ φ, Iz1 (Pr 6 6) 0 0 φ = 108 ∧ D1 (Pr 6 6) 0 0 φ = 0) ∧ Iz1 (Pr 6 6) 0 0 (π / 4) = Iy (Pr 6 6) 0 := by
  have : ∀ φ, Iz1 (Pr 6 6) 0 0 φ = 108 ∧ D1 (Pr 6 6) 0 0 φ = 0 := fun φ => by
    rw [(zasuk2 kv.1.omejen 0 0 φ).1, (zasuk2 kv.1.omejen 0 0 φ).2, n3_2.1, kv.2.1, kv.2.2.1, kv.2.2.2]; norm_num
  exact ⟨this, by rw [(this _).1, kv.2.1]⟩
/-- Os vzporedno stranici.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#n3-4
besedilo: »Os vzporedno stranici: $e_{\max} = 3\,\mathrm{cm}$, $W = \dfrac{108}{3} = 36\,\mathrm{cm^3}$.« -/
theorem n3_4 : Skrajna (Pr 6 6) (fun p => p.2 - 0) 3 ∧ Wo (Pr 6 6) 0 3 = 108 / 3 ∧ Wo (Pr 6 6) 0 3 = 36 := by
  have := pr_e (b := 6) (h := 6) (by norm_num) (by norm_num)
  rw [show (6 / 2 : ℝ) = 3 by norm_num] at this
  rw [Wo, kv.2.1]; exact ⟨this, rfl, by norm_num⟩
/-- pomozno -/ theorem s2 : 1.414213 < √2 ∧ √2 < 1.414214 := ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩
/-- pomozno -/ theorem s2d : (6 / √2 : ℝ) = 3 * √2 := by
  have := Real.mul_self_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
  have h := s2.1
  rw [div_eq_iff (by linarith)]; linarith
/-- Diagonala: najbolj oddaljeno je oglišče.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#n3-5
besedilo: »Diagonala: najbolj oddaljeno je oglišče, $e_{\max} = \dfrac{6}{\sqrt{2}} \approx 4{,}243\,\mathrm{cm}$, $W = \dfrac{108}{6/\sqrt{2}} = 18\sqrt{2} \approx 25{,}46\,\mathrm{cm^3}$.« -/
theorem n3_5 : Skrajna (Pr 6 6) (fun p => -(p.1 - 0) * sin (π / 4) + (p.2 - 0) * cos (π / 4)) (6 / √2) ∧ ((-3, 3) : ℝ × ℝ) ∈ Pr 6 6 ∧
    |6 / √2 - 4.243| < 0.0005 ∧ Iz1 (Pr 6 6) 0 0 (π / 4) / (6 / √2) = 18 * √2 ∧ |18 * √2 - 25.46| < 0.005 := by
  have s := s2
  have m : ((-3, 3) : ℝ × ℝ) ∈ Pr 6 6 := ⟨⟨by norm_num, by norm_num⟩, ⟨by norm_num, by norm_num⟩⟩
  refine ⟨⟨⟨_, m, ?_⟩, ?_⟩, m, ?_, ?_, by rw [abs_lt]; constructor <;> linarith⟩
  · rw [s2d, sin_pi_div_four, cos_pi_div_four]; simp only [sub_zero]; rw [abs_of_pos (by linarith)]; ring
  · rintro _ ⟨p, hp, rfl⟩
    obtain ⟨⟨_, _⟩, _, _⟩ := hp
    rw [s2d, sin_pi_div_four, cos_pi_div_four]
    refine abs_le.2 ⟨?_, ?_⟩ <;> nlinarith
  · rw [s2d, abs_lt]; constructor <;> linarith
  · rw [(n3_3.1 _).1, s2d, div_eq_iff (by linarith)]
    linear_combination -54 * Real.mul_self_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
/-- Razmerje odpornostnih momentov je natanko √2.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#n3-6
besedilo: »Razmerje: $\dfrac{36}{25{,}46} \approx 1{,}41$, to je $\sqrt{2}$.« -/
theorem n3_6 : Wo (Pr 6 6) 0 3 / (Iz1 (Pr 6 6) 0 0 (π / 4) / (6 / √2)) = √2 ∧ |√2 - 1.41| < 0.005 ∧ |(36 / 25.46 : ℝ) - 1.41| < 0.005 := by
  have s := s2
  refine ⟨?_, by rw [abs_lt]; constructor <;> linarith, by norm_num [abs_lt]⟩
  rw [n3_4.2.2, (n3_3.1 _).1, s2d]; field_simp; norm_num
/-- Odgovor: enaka momenta, različni nosilnosti: na oglu je največja napetost |m z′/I| = m/W, dopustni moment je σ_dop·W.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#n3-7
besedilo: »Odgovor: vztrajnostna momenta sta enaka ($108\,\mathrm{cm^4}$), ker ima kvadrat $I_y = I_z$ in $I_{yz} = 0$. Nosilnost pa ni enaka: v legi s stranico vzporedno osi je $W = 36\,\mathrm{cm^3}$, na oglu le $25{,}5\,\mathrm{cm^3}$, zato kvadrat na oglu prenese $\sqrt{2}$-krat manjši moment.« -/
theorem n3_7 : Iy (Pr 6 6) 0 = 108 ∧ Iz1 (Pr 6 6) 0 0 (π / 4) = 108 ∧ Wo (Pr 6 6) 0 3 = 36 ∧
    |Iz1 (Pr 6 6) 0 0 (π / 4) / (6 / √2) - 25.5| < 0.05 ∧
    (∀ sd : ℝ, sd * (Iz1 (Pr 6 6) 0 0 (π / 4) / (6 / √2)) = sd * Wo (Pr 6 6) 0 3 / √2) ∧
    ∀ m : ℝ, 0 ≤ m → Najv (Pr 6 6) 0 m (m / Wo (Pr 6 6) 0 3) ∧
      IsGreatest ((fun p : ℝ × ℝ => |m * (-(p.1 - 0) * sin (π / 4) + (p.2 - 0) * cos (π / 4)) / Iz1 (Pr 6 6) 0 0 (π / 4)|) '' Pr 6 6) (m / (Iz1 (Pr 6 6) 0 0 (π / 4) / (6 / √2))) := by
  have s := s2
  refine ⟨kv.2.1, (n3_3.1 _).1, n3_4.2.2, ?_, fun sd => ?_, fun m hm => ⟨(najv kv.1 hm n3_4.1).2 rfl, najv_os (by rw [(n3_3.1 _).1]; norm_num) hm n3_5.1⟩⟩
  · rw [(n3_3.1 _).1, s2d, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (by linarith), div_lt_iff₀ (by linarith)]
    constructor <;> linarith
  · rw [n3_4.2.2, (n3_3.1 _).1, s2d]; field_simp; ring

/-! ## Drugače in preveri se -/
/-- Točka (I_y′, I_y′z′) kroži po krogu s središčem I_s in polmerom R; skrajni vrednosti sta I₁ in I₂.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#mohr
besedilo: »Ko ga obrneš za $\varphi$, se $I_{y'}$ spreminja kot točka na krogu s središčem $I_s$ in polmerom $R$. Skrajna desna točka kroga je $I_1$, skrajna leva $I_2$.« -/
theorem mohr {S : Set (ℝ × ℝ)} (h : Lik S) (a c : ℝ) : (∀ φ, (Iz1 S a c φ - Is S a c) ^ 2 + D1 S a c φ ^ 2 = Rk S a c ^ 2) ∧
    IsGreatest (Set.range (Iz1 S a c)) (Is S a c + Rk S a c) ∧ IsLeast (Set.range (Iz1 S a c)) (Is S a c - Rk S a c) :=
  ⟨krog2 h.omejen a c, glavna h.omejen a c⟩
example := mohr l_lik 1 1
/-- Telefon 75 × 8 mm.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#telefon
besedilo: »Telefon s prerezom $75\,\mathrm{mm} \times 8\,\mathrm{mm}$ ima pri upogibu čez ploščato stran $I = 3200\,\mathrm{mm^4}$, čez rob pa $2{,}81 \cdot 10^5\,\mathrm{mm^4}$, skoraj $88$-krat več.« -/
theorem telefon : Iy (Pr 75 8) 0 = 3200 ∧ |Iy (Pr 8 75) 0 - 2.81 * 10 ^ 5| < 0.005 * 10 ^ 5 ∧ 87.8 < Iy (Pr 8 75) 0 / Iy (Pr 75 8) 0 ∧
    Iy (Pr 8 75) 0 / Iy (Pr 75 8) 0 < 88 := by
  rw [(pravokotnik (by norm_num) (by norm_num)).2, (pravokotnik (by norm_num) (by norm_num)).2]; norm_num [abs_lt]
/-- Dokaz Steinerjevega izreka: razvoj integrala.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#dokaz-steiner
besedilo: »$$I_y = \int_A (\zeta + a)^2\,\mathrm{d}A = \int_A \zeta^2\,\mathrm{d}A + 2a\int_A \zeta\,\mathrm{d}A + a^2\int_A \mathrm{d}A = I_{y_T} + 0 + a^2 A$$« -/
theorem dokaz_steiner {S : Set (ℝ × ℝ)} (h : Lik S) (a : ℝ) :
    Iy S (zT S - a) = ∫ p in S, ((p.2 - zT S) + a) ^ 2 ∧
    ∫ p in S, ((p.2 - zT S) + a) ^ 2 = (∫ p in S, (p.2 - zT S) ^ 2) + 2 * a * (∫ p in S, (p.2 - zT S)) + a ^ 2 * ∫ _p in S, (1 : ℝ) ∧
    ∫ p in S, ((p.2 - zT S) + a) ^ 2 = Iy S (zT S) + 0 + a ^ 2 * mom 0 0 S :=
  ⟨(n2_2 h a).1, (n2_2 h a).2, by rw [← (n2_2 h a).1, (premik_osi h a).2, add_zero]⟩
example := dokaz_steiner (S := (Pr 30 3)) (pr_lik (by norm_num) (by norm_num)) 1
/-- Srednji člen je 2a-krat statični moment; pri netežiščni osi ne izgine.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#dokaz-srednji
besedilo: »Srednji člen je $2a$-kratni statični moment glede na težiščno os, ki je $0$. Zato izrek velja samo, če je ena od osi težiščna: pri dveh netežiščnih oseh srednji člen ne izgine.« -/
theorem dokaz_srednji {S : Set (ℝ × ℝ)} (h : Lik S) {a c : ℝ} (ha : a ≠ 0) (hc : c ≠ zT S) :
    2 * a * Sy S (zT S) = 0 ∧ 2 * a * Sy S c ≠ 0 ∧ Iy S (c - a) ≠ Iy S c + a ^ 2 * mom 0 0 S :=
  ⟨by rw [(staticni_tezisce h 0).1, mul_zero], fun e => hc ((n2_4 h ha c).1.1 e), fun e => hc ((izp_1 h ha c).1 e)⟩
example := dokaz_srednji p6.1 (a := 2) (c := 2) (by norm_num) (by rw [p6.2.1]; norm_num)
/-- Zasuk osi: nove koordinate in I_y′.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#zasuk-koordinate
besedilo: »Iz $I_{y'} = \int_A z'^2\,\mathrm{d}A$ dobimo $I_y\cos^2\varphi + I_z\sin^2\varphi - 2I_{yz}\sin\varphi\cos\varphi$,« -/
theorem zasuk_koordinate {S : Set (ℝ × ℝ)} (h : Lik S) (φ : ℝ) :
    ∫ p in S, (-p.1 * sin φ + p.2 * cos φ) ^ 2 = Iy S 0 * cos φ ^ 2 + Iz S 0 * sin φ ^ 2 - 2 * Iyz S 0 0 * sin φ * cos φ := by
  have := (zasuk h.omejen 0 0 φ).1
  simpa only [Iz1, sub_zero] using this
example := zasuk_koordinate l_lik 1
/-- Deviacijski moment glede na zasukani osi.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#zasuk-deviacijski
besedilo: »$$I_{y'z'} = \frac{I_y - I_z}{2}\sin 2\varphi + I_{yz}\cos 2\varphi$$« -/
theorem zasuk_deviacijski {S : Set (ℝ × ℝ)} (h : Lik S) (a c φ : ℝ) :
    D1 S a c φ = (Iy S c - Iz S a) / 2 * sin (2 * φ) + Iyz S a c * cos (2 * φ) := (zasuk2 h.omejen a c φ).2
example := zasuk_deviacijski l_lik 1 1 1
/-- Odvod I_y′ po kotu je −2 I_y′z′, zato oba pogoja dasta isti kot; največji odmik od I_s je R.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#ekstrem
besedilo: »Pogoj $I_{y'z'} = 0$ da $\tan 2\varphi_0 = \dfrac{2 I_{yz}}{I_z - I_y}$. Isti pogoj dobimo iz $\dfrac{\mathrm{d}I_{y'}}{\mathrm{d}\varphi} = 0$, zato sta glavna momenta hkrati ekstremna. Ker je $I_{y'} - I_s$ vsota kosinusa in sinusa kota $2\varphi$ z amplitudama $\dfrac{I_y - I_z}{2}$ in $I_{yz}$, je njen največji odmik $\sqrt{\left(\dfrac{I_y - I_z}{2}\right)^2 + I_{yz}^2} = R$. Od tod $I_{1,2} = I_s \pm R$.« -/
theorem ekstrem {S : Set (ℝ × ℝ)} (h : Lik S) (a c φ : ℝ) (hI : Iz S a - Iy S c ≠ 0) :
    (D1 S a c φ = 0 ↔ cos (2 * φ) ≠ 0 ∧ tan (2 * φ) = 2 * Iyz S a c / (Iz S a - Iy S c)) ∧
    HasDerivAt (Iz1 S a c) (-2 * D1 S a c φ) φ ∧ (deriv (Iz1 S a c) φ = 0 ↔ D1 S a c φ = 0) ∧
    IsGreatest (Set.range fun ψ => |Iz1 S a c ψ - Is S a c|) (√(((Iy S c - Iz S a) / 2) ^ 2 + Iyz S a c ^ 2)) ∧
    IsGreatest (Set.range (Iz1 S a c)) (Is S a c + Rk S a c) ∧ IsLeast (Set.range (Iz1 S a c)) (Is S a c - Rk S a c) := by
  have d : HasDerivAt (Iz1 S a c) (-2 * D1 S a c φ) φ := by
    rw [funext fun ψ => (zasuk2 h.omejen a c ψ).1, (zasuk2 h.omejen a c φ).2]
    have k : HasDerivAt (fun ψ : ℝ => 2 * ψ) 2 φ := by simpa using (hasDerivAt_id' φ).const_mul 2
    exact ((((k.cos).const_mul ((Iy S c - Iz S a) / 2)).const_add (Is S a c)).sub ((k.sin).const_mul (Iyz S a c))).congr_deriv (by ring)
  have g := glavna h.omejen a c
  refine ⟨tan_pogoj h.omejen a c φ hI, d, by rw [d.deriv]; simp, ⟨?_, ?_⟩, g⟩
  · obtain ⟨ψ, hψ⟩ := g.1.1
    exact ⟨ψ, by simp only [hψ, add_sub_cancel_left]; exact abs_of_nonneg (Real.sqrt_nonneg _)⟩
  · rintro _ ⟨ψ, rfl⟩
    exact abs_le.2 ⟨by have := g.2.2 ⟨ψ, rfl⟩; rw [Rk] at this; linarith, by have := g.1.2 ⟨ψ, rfl⟩; rw [Rk] at this; linarith⟩
example := ekstrem l_lik (3 / 2) 2 0 (by rw [l_I.1, l_I.2.1]; norm_num)
/-- Predznak produkta y·z.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#kviz-predznak
besedilo: »produkt $y z$, ki je negativen, kadar ima delček koordinati nasprotnih predznakov.« -/
theorem kviz_predznak (y z : ℝ) : y * z < 0 ↔ (0 < y ∧ z < 0) ∨ (y < 0 ∧ 0 < z) := mul_neg_iff
/-- Steinerjev izrek za I_yz na kotniku.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#kviz-steiner
besedilo: »Velja, s produktom predznačenih odmikov $y_a z_a A$, kot pri kotniku v primeru 3.« -/
theorem kviz_steiner (S : Set (ℝ × ℝ)) (h : Lik S) (a c : ℝ) :
    Iyz S a c = Iyz S (yT S) (zT S) + (yT S - a) * (zT S - c) * mom 0 0 S ∧
    Iyz Lp (yT Lp) (zT Lp) = (yT k1 - yT Lp) * (zT k1 - zT Lp) * mom 0 0 k1 + (yT k2 - yT Lp) * (zT k2 - zT Lp) * mom 0 0 k2 := by
  refine ⟨steinerYZ h a c, ?_⟩
  obtain ⟨a, b, c, d, e, f⟩ := l_t
  rw [a, b, c, d, e, f, l_I.2.2.1, k1_mom.1, k2_mom.1]; norm_num
example := kviz_steiner Lp l_lik 0 0
/-- Simetrijska os, tudi poševna, gre skozi težišče in je glavna os.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#kviz-glavni
besedilo: »Pri simetričnem prerezu je simetrijska os ena od njiju.« -/
theorem kviz_glavni {S : Set (ℝ × ℝ)} (h : Lik S) {a : ℝ} (hs : SimN S a) : (D1 S (yT S) (zT S) 0 = 0 ∧ yT S = a) ∧
    ∀ S' a' c φ, Lik S' → SimO S' a' c φ → -(yT S' - a') * sin φ + (zT S' - c) * cos φ = 0 ∧ D1 S' (yT S') (zT S') φ = 0 :=
  ⟨⟨(simetricni h hs).2.1, (simetricni h hs).1⟩, fun _ _ _ _ h hs => (os_nic hs).2 h⟩
example := (kviz_glavni (S := (Pr 30 3)) (pr_lik (by norm_num) (by norm_num)) (pr_sim 30 3)).2 (Pr 6 6) 0 0 _ kv.1 kv_os
/-- pomozno – vrednosti I in W, ki jih uporabijo naslednje razlage -/
theorem kviz40 : Iy (Pr 40 10) 0 = 10000 / 3 ∧ Wo (Pr 40 10) 0 (10 / 2) = 2000 / 3 := by
  rw [(pravokotnik (by norm_num) (by norm_num)).2, pr_W (by norm_num) (by norm_num)]; norm_num
/-- 3333 je I, ne W.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#kviz-i
besedilo: »To je $I = \dfrac{b h^3}{12}$ (v $\mathrm{mm^4}$). $W$ dobiš šele z deljenjem z $e_{\max} = 5\,\mathrm{mm}$.« -/
theorem kviz_i : |Iy (Pr 40 10) 0 - 3333| < 0.5 ∧ Skrajna (Pr 40 10) (fun p => p.2 - 0) 5 ∧ Wo (Pr 40 10) 0 5 = Iy (Pr 40 10) 0 / 5 ∧
    Wo (Pr 40 10) 0 5 ≠ Iy (Pr 40 10) 0 := by
  have := pr_e (b := 40) (h := 10) (by norm_num) (by norm_num)
  rw [show (10 / 2 : ℝ) = 5 by norm_num] at this
  rw [Wo, kviz40.1]; exact ⟨by norm_num [abs_lt], this, rfl, by norm_num⟩
/-- Zamenjani stranici: vrednost za pokončno lego.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#kviz-zamenjava
besedilo: »Zamenjal si $b$ in $h$: $\dfrac{10 \cdot 40^2}{6}$ velja za pokončno lego.« -/
theorem kviz_zamenjava : Wo (Pr 10 40) 0 (40 / 2) = 10 * 40 ^ 2 / 6 ∧ |Wo (Pr 10 40) 0 (40 / 2) - 2667| < 0.5 ∧ Wo (Pr 10 40) 0 (40 / 2) ≠ Wo (Pr 40 10) 0 (10 / 2) := by
  rw [kviz40.2, pr_W (by norm_num) (by norm_num)]; norm_num [abs_lt]
/-- Deljenje s celo višino da polovico pravega W.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#kviz-visina
besedilo: »Deliš z višino $h$ namesto z $e_{\max} = \dfrac{h}{2}$.« -/
theorem kviz_visina : |Iy (Pr 40 10) 0 / 10 - 333| < 0.5 ∧ Iy (Pr 40 10) 0 / 10 = Wo (Pr 40 10) 0 (10 / 2) / 2 ∧
    Iy (Pr 40 10) 0 / 10 ≠ Wo (Pr 40 10) 0 (10 / 2) := by
  rw [kviz40.2, kviz40.1]; norm_num [abs_lt]
/-- Pravilni odpornostni moment.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#kviz-w
besedilo: »$W = \dfrac{b h^2}{6} = \dfrac{40 \cdot 10^2}{6} \approx 667\,\mathrm{mm^3}$, ali $\dfrac{I}{h/2} = \dfrac{3333}{5}$.« -/
theorem kviz_w : Wo (Pr 40 10) 0 (10 / 2) = 40 * 10 ^ 2 / 6 ∧ |Wo (Pr 40 10) 0 (10 / 2) - 667| < 0.5 ∧ |(3333 / 5 : ℝ) - 667| < 0.5 := by
  rw [kviz40.2]; norm_num [abs_lt]
/-- Pasnica: s tretjo potenco nastopa višina 1.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#kviz-pasnica
besedilo: »Pasnica je vodoravna; s tretjo potenco nastopa njena višina $1\,\mathrm{cm}$ pravokotno na os, torej je $\dfrac{8 \cdot 1^3}{12}$ pravilno.« -/
theorem kviz_pasnica : Iy pas (zT pas) = 8 * 1 ^ 3 / 12 ∧ Iy pas (zT pas) ≠ 1 * 8 ^ 3 / 12 := by rw [p2_4.1]; norm_num
/-- Momenta delov sta pozitivna in se pri nestikajočih se delih seštejeta.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#kviz-sestevanje
besedilo: »Vztrajnostni momenti so vedno pozitivni in se pri sestavljanju seštevajo.« -/
theorem kviz_sestevanje {S U : Set (ℝ × ℝ)} (hS : Lik S) (hU : Lik U) (h : MeasureTheory.AEDisjoint MeasureTheory.volume S U) (c : ℝ) :
    0 < Iy S c ∧ 0 < Iy U c ∧ Iy (S ∪ U) c = Iy S c + Iy U c := by
  refine ⟨Iy_poz hS c, Iy_poz hU c, ?_⟩
  rw [Iy_mom (hS.omejen.union hU.omejen), Iy_mom hS.omejen, Iy_mom hU.omejen, mom_unija 0 2 h hU.merljiv hS.omejen hU.omejen,
    mom_unija 0 1 h hU.merljiv hS.omejen hU.omejen, mom_unija 0 0 h hU.merljiv hS.omejen hU.omejen]; ring
example := kviz_sestevanje sto_lik pas_lik t_loc 5
/-- Prava vrednost T-prereza.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#kviz-t
besedilo: »Prava vrednost je $60{,}67\,\mathrm{cm^4}$: k lastnima momentoma prištejemo $2^2 \cdot 6 = 24$ in $1{,}5^2 \cdot 8 = 18\,\mathrm{cm^4}$.« -/
theorem kviz_t : |Iy Tp (zT Tp) - 60.67| < 0.005 ∧ (zT sto - zT Tp) ^ 2 * mom 0 0 sto = 24 ∧ (zT pas - zT Tp) ^ 2 * mom 0 0 pas = 18 ∧
    Iy Tp (zT Tp) = Iy sto (zT sto) + Iy pas (zT pas) + 24 + 18 := by
  rw [t_z.1, t_z.2.2.1, t_z.2.2.2, t_I.1, t_I.2.1, t_I.2.2, sto_mom.1, pas_mom.1]; norm_num [abs_lt]
/-- pomozno – vrednosti I in W, ki jih uporabijo naslednje razlage -/
theorem kviz60 : Iy (Pr 20 60) 0 = 360000 ∧ Iy (Pr 60 20) 0 = 40000 ∧ Wo (Pr 20 60) 0 (60 / 2) = 12000 ∧ Wo (Pr 60 20) 0 (20 / 2) = 4000 := by
  rw [(pravokotnik (by norm_num) (by norm_num)).2, (pravokotnik (by norm_num) (by norm_num)).2, pr_W (by norm_num) (by norm_num),
    pr_W (by norm_num) (by norm_num)]; norm_num
/-- Enaka ploščina, različna I.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#kviz-ploscina
besedilo: »$I$ ni odvisen le od ploščine, ampak od razdalje materiala od osi na kvadrat.« -/
theorem kviz_ploscina : mom 0 0 (Pr 20 60) = mom 0 0 (Pr 60 20) ∧ Iy (Pr 20 60) 0 ≠ Iy (Pr 60 20) 0 := by
  rw [(pr_I (by norm_num) (by norm_num)).1, (pr_I (by norm_num) (by norm_num)).1, kviz60.1, kviz60.2.1]; norm_num
/-- Razmerje W je 3, razmerje I pa ne.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#kviz-tri
besedilo: »Toliko je razmerje odpornostnih momentov $W$, ki vsebujeta $h^2$, ne $h^3$.« -/
theorem kviz_tri : Wo (Pr 20 60) 0 (60 / 2) = 3 * Wo (Pr 60 20) 0 (20 / 2) ∧ Iy (Pr 20 60) 0 ≠ 3 * Iy (Pr 60 20) 0 := by
  rw [kviz60.1, kviz60.2.1, kviz60.2.2.1, kviz60.2.2.2]; norm_num
/-- Samo h³ bi dal 27; širina vzame faktor 3.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#kviz-sedemindvajset
besedilo: »Upošteval si le $h^3$; širina $b$ se pri obrnitvi tudi spremeni in vzame en faktor $3$.« -/
theorem kviz_sedemindvajset : ((60 / 20) ^ 3 : ℝ) = 27 ∧ Iy (Pr 20 60) 0 / Iy (Pr 60 20) 0 = 27 / 3 ∧ Iy (Pr 20 60) 0 / Iy (Pr 60 20) 0 ≠ 27 := by
  rw [kviz60.1, kviz60.2.1]; norm_num
/-- Razmerje je 9.
trditev: UNI-UMFS-MEH2/ploskovni-vztrajnostni-momenti#kviz-devet
besedilo: »$\dfrac{20 \cdot 60^3}{12} = 360000$ proti $\dfrac{60 \cdot 20^3}{12} = 40000\,\mathrm{mm^4}$. Razmerje je $\left(\dfrac{60}{20}\right)^2 = 9$.« -/
theorem kviz_devet : Iy (Pr 20 60) 0 = 360000 ∧ Iy (Pr 60 20) 0 = 40000 ∧ Iy (Pr 20 60) 0 / Iy (Pr 60 20) 0 = (60 / 20) ^ 2 ∧
    Iy (Pr 20 60) 0 / Iy (Pr 60 20) 0 = 9 := by
  rw [kviz60.1, kviz60.2.1]; norm_num

end Evklid.Lekcije.UNI_UMFS_MEH2.PloskovniVztrajnostniMomenti
