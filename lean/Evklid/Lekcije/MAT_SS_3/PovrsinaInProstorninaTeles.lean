/-
vir: content/lessons/MAT-SS-3/povrsina-in-prostornina-teles.md
sha256: 712b7519c0a3434ad9b22e77938c473e5a22f3c476db51c3b76a80a2697d2724
Model: prostor je `Ravnina × ℝ` (točka osnovne ravnine in višina), prostornina `Vol` in ploščina `Pl` sta Lebesgueovi meri. Prizma,
valj, piramida in stožec so unije daljic nad osnovno ploskvijo B (zaprta in omejena), krogla je množica ‖x‖² + h² ≤ r². V = S·v,
V = S·v/3 (vrh kjerkoli na višini v) in V = 4πr³/3 so izpeljane iz ploščin presekov z mero produkta; tako je dokazano tudi
Cavalierijevo načelo (`cavalieri_mera`). Površina je vsota ploščin mejnih ploskev: krog in mnogokotnik z mero, stranske ploskve kot
paralelogrami in trikotniki v prostoru, plašč valja in stožca kot razgrnjen pravokotnik 2πr × v oziroma izsek s polmerom s in lokom
2πr (da plašč valja in stožca pri razgrnitvi ohrani ploščino, je vzeto iz lekcije), površina krogle r² · mera enotske sfere
(`Measure.toSphere`). Koti v telesih so koti v trikotniku središče–točka roba–vrh v ℝ³. Enote (cm, m) so izpuščene; litri so
pretvorjeni s faktorjem. Približki »≈« so |x − vrednost| < pol enote zadnjega mesta, π med 3,141592 in 3,141593.
Ni v Leanu: enakost 1 dm³ = 1 l (definicija), definiciji površine in prostornine, besedila nalog, vprašanja, navodila in točkovanje;
simulacija, risbe, mreže in besedni deli (»Na sliki«, »Zakaj se tega učimo«, premisli o plašču, vsakdanje življenje razen števil,
kviza 1 in 2 o mreži in razlogu za tretjino); da se plašč valja in stožca res razgrne v pravokotnik oziroma izsek; površina
prizme z nekonveksno osnovno ploskvijo; P = S + S_p za
splošno piramido (dokazano za pravilno štiristrano); da krogla, včrtana stožcu, seka osni prerez v včrtanem krogu in da njeno središče
leži na osi (dokazani so dotik osnovne ploskve, podobnost in enačba); pri ustnem vprašanju 2 povečanje površine ukrivljenega
telesa k²-krat v splošnem (dokazano za vsako ravno ploskev in za kroglo; prostornina k³-krat za vsako telo).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_3.PovrsinaInProstorninaTeles
open Real

/-! ## Numerično orodje: meje za sin in cos na [0, 1] -/

open Complex Finset in
/-- Taylorjev polinom za cos in sin do x⁸ z ostankom (iz `Complex.exp_bound`, n = 9).
pomozno -/
theorem sc_bound (x : ℝ) (hx : |x| ≤ 1) :
    |Real.cos x - (1 - x^2/2 + x^4/24 - x^6/720 + x^8/40320)| ≤ |x|^9 * (10 / (362880 * 9)) ∧
    |Real.sin x - (x - x^3/6 + x^5/120 - x^7/5040)| ≤ |x|^9 * (10 / (362880 * 9)) := by
  have hb := Complex.exp_bound (x := (x : ℂ) * I) (n := 9) (by simpa using hx) (by norm_num); have hn : ‖(x:ℂ) * I‖ = |x| := by simp
  have hI3 : I ^ 3 = -I := by rw [pow_succ, I_sq]; ring
  have hfac : ((Nat.succ 9 : ℕ) : ℝ) * ((Nat.factorial 9 : ℕ) * (9:ℕ) : ℝ)⁻¹ = 10 / (362880 * 9) := by norm_num [Nat.factorial]
  have hz : cexp ((x:ℂ) * I) - ∑ m ∈ range 9, ((x:ℂ) * I) ^ m / (m.factorial : ℂ) =
      (((Real.cos x - (1 - x^2/2 + x^4/24 - x^6/720 + x^8/40320)) : ℝ) : ℂ) +
      (((Real.sin x - (x - x^3/6 + x^5/120 - x^7/5040)) : ℝ) : ℂ) * I := by
    rw [exp_mul_I]; simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial, mul_pow]
    push_cast
    ring_nf
    simp only [I_sq, hI3]
    ring_nf
  rw [hn, hfac, hz] at hb
  have k : ∀ A B : ℝ, |A| ≤ ‖(A : ℂ) + (B : ℂ) * I‖ ∧ |B| ≤ ‖(A : ℂ) + (B : ℂ) * I‖ := fun A B =>
    ⟨by simpa using Complex.abs_re_le_norm ((A : ℂ) + (B : ℂ) * I), by simpa using Complex.abs_im_le_norm ((A : ℂ) + (B : ℂ) * I)⟩
  exact ⟨(k _ _).1.trans hb, (k _ _).2.trans hb⟩
/-- Spodnja meja za sin. -/
@[expose] noncomputable def sSp (x : ℝ) : ℝ := x - x^3/6 + x^5/120 - x^7/5040 - x^9/326592
/-- Zgornja meja za sin. -/
@[expose] noncomputable def sZg (x : ℝ) : ℝ := x - x^3/6 + x^5/120 - x^7/5040 + x^9/326592
/-- Spodnja meja za cos. -/
@[expose] noncomputable def cSp (x : ℝ) : ℝ := 1 - x^2/2 + x^4/24 - x^6/720 + x^8/40320 - x^9/326592
/-- Zgornja meja za cos. -/
@[expose] noncomputable def cZg (x : ℝ) : ℝ := 1 - x^2/2 + x^4/24 - x^6/720 + x^8/40320 + x^9/326592
/-- Meje sSp ≤ sin ≤ sZg, cSp ≤ cos ≤ cZg na [0, 1].
pomozno -/
theorem meje (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) :
    sSp x ≤ sin x ∧ sin x ≤ sZg x ∧ cSp x ≤ cos x ∧ cos x ≤ cZg x := by
  have hx : |x| = x := abs_of_nonneg h0; obtain ⟨hc, hs⟩ := sc_bound x (by rw [hx]; exact h1); rw [hx, abs_le] at hc hs
  unfold sSp sZg cSp cZg; refine ⟨?_, ?_, ?_, ?_⟩ <;> nlinarith [hc.1, hc.2, hs.1, hs.2]
/-- Kot v stopinjah iz arctan: q₁ ≤ q ≤ q₂ in numerične meje za sin, cos v točkah a, b.
pomozno -/
theorem arctan_stopinje {q D e q₁ q₂ : ℝ} (a b : ℝ) (hDe : 0 < D - e)
    (ha : (D - e) * 3.141593 / 180 ≤ a) (hb : b ≤ (D + e) * 3.141592 / 180) (ha1 : a ≤ 1)
    (hb0 : 0 ≤ b) (hb1 : b ≤ 1) (hq₁ : q₁ ≤ q) (hq₂ : q ≤ q₂) (hq0 : 0 ≤ q₁)
    (hca0 : 0 ≤ cSp a) (hcb0 : 0 ≤ cZg b)
    (hna : sZg a ≤ q₁ * cSp a) (hnb : q₂ * cZg b < sSp b) : |arctan q * 180 / π - D| < e := by
  have hpi1 := pi_gt_d6; have hpi2 := pi_lt_d6; have ha0 : 0 ≤ a := by nlinarith
  have hma := meje a ha0 ha1; have hmb := meje b hb0 hb1; have hca : 0 < cos a := cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have hcb : 0 < cos b := cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have hqa : sin a ≤ q * cos a := by nlinarith [hma.2.1, hma.2.2.1]
  have hqb : q * cos b < sin b := by nlinarith [hmb.1, hmb.2.2.2]
  have h1 : a ≤ arctan q := by
    have : tan a ≤ q := by rw [tan_eq_sin_div_cos, div_le_iff₀ hca]; exact hqa
    calc a = arctan (tan a) := (arctan_tan (by linarith) (by linarith)).symm
      _ ≤ arctan q := arctan_strictMono.monotone this
  have h2 : arctan q < b := by
    have : q < tan b := by rw [tan_eq_sin_div_cos, lt_div_iff₀ hcb]; exact hqb
    calc arctan q < arctan (tan b) := arctan_strictMono this
      _ = b := arctan_tan (by linarith) (by linarith)
  have hpi : 0 < π := pi_pos; rw [abs_sub_lt_iff]; constructor
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ hpi]; nlinarith
  · rw [sub_lt_comm, lt_div_iff₀ hpi]; nlinarith
/-- Meje za sin in cos kota k° (k·π/180 ≤ 1) prek mej za π (`pi_gt_d6`, `pi_lt_d6`).
pomozno -/
theorem meje_stopinj (k : ℝ) (hk : 0 ≤ k) (hk1 : k * 3.141593 / 180 ≤ 1) :
    sSp (k * 3.141592 / 180) ≤ sin (k * π / 180) ∧ sin (k * π / 180) ≤ sZg (k * 3.141593 / 180) ∧
    cSp (k * 3.141593 / 180) ≤ cos (k * π / 180) ∧ cos (k * π / 180) ≤ cZg (k * 3.141592 / 180) := by
  have hpi1 := pi_gt_d6; have hpi2 := pi_lt_d6; have l1 : k * 3.141592 / 180 ≤ k * π / 180 := by nlinarith
  have l2 : k * π / 180 ≤ k * 3.141593 / 180 := by nlinarith
  have h0 : 0 ≤ k * 3.141592 / 180 := by positivity
  have m1 := meje _ h0 (by nlinarith); have m2 := meje _ (by positivity) hk1; refine ⟨?_, ?_, ?_, ?_⟩
  · exact m1.1.trans (sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by linarith) l1)
  · exact (sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by linarith) l2).trans m2.2.1
  · exact m2.2.2.1.trans (cos_le_cos_of_nonneg_of_le_pi (by linarith) (by linarith) l2)
  · exact (cos_le_cos_of_nonneg_of_le_pi h0 (by linarith) l1).trans m1.2.2.2
/-- Meje za √2.
pomozno -/
theorem sqrt2_meje : (1.41421356 : ℝ) < √2 ∧ √2 < 1.41421357 :=
  ⟨by rw [Real.lt_sqrt (by norm_num)]; norm_num, by rw [Real.sqrt_lt' (by norm_num)]; norm_num⟩
/-- Meje za √3.
pomozno -/
theorem sqrt3_meje : (1.73205080 : ℝ) < √3 ∧ √3 < 1.73205081 :=
  ⟨by rw [Real.lt_sqrt (by norm_num)]; norm_num, by rw [Real.sqrt_lt' (by norm_num)]; norm_num⟩
/-- Meje za tan 35° in cos 35°.
pomozno -/
theorem meje_35 : (0.7002072 : ℝ) < tan (35 * π / 180) ∧ tan (35 * π / 180) < 0.7002077 ∧
    (0.81915197 : ℝ) < cos (35 * π / 180) ∧ cos (35 * π / 180) < 0.81915216 := by
  obtain ⟨h1, h2, h3, h4⟩ := meje_stopinj 35 (by norm_num) (by norm_num)
  have s1 : (0.57357626 : ℝ) < sin (35 * π / 180) := lt_of_lt_of_le (by norm_num [sSp]) h1
  have s2 : sin (35 * π / 180) < 0.57357650 := lt_of_le_of_lt h2 (by norm_num [sZg])
  have c1 : (0.81915197 : ℝ) < cos (35 * π / 180) := lt_of_lt_of_le (by norm_num [cSp]) h3
  have c2 : cos (35 * π / 180) < 0.81915216 := lt_of_le_of_lt h4 (by norm_num [cZg]); have hc : 0 < cos (35 * π / 180) := by linarith
  refine ⟨?_, ?_, c1, c2⟩
  · rw [tan_eq_sin_div_cos, lt_div_iff₀ hc]; nlinarith
  · rw [tan_eq_sin_div_cos, div_lt_iff₀ hc]; nlinarith
/-- Kot v pravokotnem trikotniku s katetama p (ob kotu) in v (nasproti) je α = arctan(v/p); velja
tan α = v/p, cos α = p/√(p² + v²) = p/s, sin α = v/s, 0 < α < 90°.
pomozno -/
theorem kot_trikotnik (p v : ℝ) (hp : 0 < p) (hv : 0 < v) :
    tan (arctan (v / p)) = v / p ∧ cos (arctan (v / p)) = p / √(p ^ 2 + v ^ 2) ∧
    sin (arctan (v / p)) = v / √(p ^ 2 + v ^ 2) ∧ 0 < arctan (v / p) ∧ arctan (v / p) < π / 2 := by
  have hs : √(1 + (v / p) ^ 2) = √(p ^ 2 + v ^ 2) / p := by
    rw [show 1 + (v / p) ^ 2 = (p ^ 2 + v ^ 2) / p ^ 2 by field_simp, Real.sqrt_div' _ (by positivity),
      Real.sqrt_sq hp.le]
  have hq : 0 < √(p ^ 2 + v ^ 2) := Real.sqrt_pos.2 (by positivity)
  refine ⟨tan_arctan _, ?_, ?_, arctan_pos.2 (by positivity), arctan_lt_pi_div_two _⟩
  · rw [cos_arctan, hs]; field_simp
  · rw [sin_arctan, hs]; field_simp

/-! ## Telesa kot množice: prostornina je Lebesgueova mera, ploščine plaščev so mere razgrnjenih likov -/

section Telesa
open MeasureTheory Set
/-- Osnovna ravnina z običajno razdaljo; prostor je `Ravnina × ℝ` (točka ravnine in višina). -/
abbrev Ravnina := EuclideanSpace ℝ (Fin 2)
/-- Ploščina lika (Lebesgueova mera v ravnini). -/
@[expose] noncomputable def Pl (B : Set Ravnina) : ℝ := (volume B).toReal
/-- Prostornina telesa (Lebesgueova mera v prostoru). -/
@[expose] noncomputable def Vol (K : Set (Ravnina × ℝ)) : ℝ := (volume K).toReal
/-- Vodoravni presek telesa na višini h. -/
@[expose] def presek (K : Set (Ravnina × ℝ)) (h : ℝ) : Set Ravnina := {p | (p, h) ∈ K}
/-- Prizma (valj) z osnovno ploskvijo B: vse daljice od (b, 0) do (b + t, v); pokončna je pri t = 0. -/
@[expose] def prizma (B : Set Ravnina) (t : Ravnina) (v : ℝ) : Set (Ravnina × ℝ) :=
  {x | ∃ b ∈ B, ∃ u ∈ Icc (0:ℝ) 1, x = (b + u • t, u * v)}
/-- Piramida (stožec) z osnovno ploskvijo B: vse daljice od (b, 0) do vrha (T, v). -/
@[expose] def piramida (B : Set Ravnina) (T : Ravnina) (v : ℝ) : Set (Ravnina × ℝ) :=
  {x | ∃ b ∈ B, ∃ u ∈ Icc (0:ℝ) 1, x = ((1 - u) • b + u • T, u * v)}
/-- Krog s polmerom r in središčem v izhodišču. -/
@[expose] noncomputable def krog (r : ℝ) : Set Ravnina := Metric.closedBall 0 r
/-- Krogla s polmerom r in središčem v izhodišču. -/
@[expose] def krogla (r : ℝ) : Set (Ravnina × ℝ) := {x | ‖x.1‖ ^ 2 + x.2 ^ 2 ≤ r ^ 2}
/-- Zgornja polkrogla. -/
@[expose] def polKrogla (r : ℝ) : Set (Ravnina × ℝ) := {x | ‖x.1‖ ^ 2 + x.2 ^ 2 ≤ r ^ 2 ∧ 0 ≤ x.2}
/-- Cavalierijevo načelo za Lebesgueovo mero: telesi z enako ploščino presekov na vsaki višini imata enako prostornino.
pomozno -/
theorem cavalieri_mera (K L : Set (Ravnina × ℝ)) (hK : MeasurableSet K) (hL : MeasurableSet L)
    (h : ∀ x, volume (presek K x) = volume (presek L x)) : volume K = volume L := by
  rw [Measure.volume_eq_prod, Measure.prod_apply_symm hK, Measure.prod_apply_symm hL]; exact lintegral_congr h
/-- Prostornina telesa med višinama a in b je integral ploščin presekov.
pomozno -/
theorem vol_presekov {K : Set (Ravnina × ℝ)} (hK : MeasurableSet K) {a b : ℝ} (hab : a ≤ b) (A : ℝ → ℝ)
    (hA : Continuous A) (hA0 : ∀ h ∈ Icc a b, 0 ≤ A h)
    (h1 : ∀ h ∈ Icc a b, volume (presek K h) = ENNReal.ofReal (A h))
    (h0 : ∀ h, h ∉ Icc a b → presek K h = ∅) : Vol K = ∫ h in a..b, A h := by
  have e : volume K = ∫⁻ h in Icc a b, ENNReal.ofReal (A h) := by
    rw [Measure.volume_eq_prod, Measure.prod_apply_symm hK, ← lintegral_indicator measurableSet_Icc]; refine lintegral_congr fun h => ?_
    by_cases hh : h ∈ Icc a b
    · rw [indicator_of_mem hh]; exact h1 h hh
    · rw [indicator_of_notMem hh]; have := h0 h hh; unfold presek at this; change volume {p | (p, h) ∈ K} = 0; rw [this, measure_empty]
  rw [Vol, e, ← ofReal_integral_eq_lintegral_ofReal hA.integrableOn_Icc
    ((ae_restrict_iff' measurableSet_Icc).2 (Filter.Eventually.of_forall hA0)),
    ENNReal.toReal_ofReal (setIntegral_nonneg measurableSet_Icc hA0), intervalIntegral.integral_of_le hab, integral_Icc_eq_integral_Ioc]
/-- Prizma in piramida s kompaktno osnovno ploskvijo sta merljivi (sliki kompaktne množice).
pomozno -/
theorem telo_merljivo {B : Set Ravnina} (hB : IsCompact B) (t : Ravnina) (v : ℝ) :
    MeasurableSet (prizma B t v) ∧ MeasurableSet (piramida B t v) := by
  have k : ∀ f : Ravnina × ℝ → Ravnina × ℝ, Continuous f → MeasurableSet {x | ∃ b ∈ B, ∃ u ∈ Icc (0:ℝ) 1, x = f (b, u)} := by
    intro f hf; convert ((hB.prod isCompact_Icc).image hf).measurableSet using 1; ext x; constructor
    · rintro ⟨b, hb, u, hu, rfl⟩; exact ⟨(b, u), ⟨hb, hu⟩, rfl⟩
    · rintro ⟨⟨b, u⟩, ⟨hb, hu⟩, rfl⟩; exact ⟨b, hb, u, hu, rfl⟩
  exact ⟨k (fun q => (q.1 + q.2 • t, q.2 * v)) (by fun_prop), k (fun q => ((1 - q.2) • q.1 + q.2 • t, q.2 * v)) (by fun_prop)⟩
/-- Presek prizme na višini h je vzporedno premaknjena osnovna ploskev.
pomozno -/
theorem presek_prizme (B : Set Ravnina) (t : Ravnina) {v h : ℝ} (hv : 0 < v) (hh : h ∈ Icc 0 v) :
    presek (prizma B t v) h = (fun b => b + (h / v) • t) '' B := by
  ext p; constructor
  · rintro ⟨b, hb, u, hu, e⟩; obtain ⟨e1, e2⟩ := Prod.mk.inj e; exact ⟨b, hb, by rw [e1, e2, mul_div_cancel_right₀ _ hv.ne']⟩
  · rintro ⟨b, hb, rfl⟩; exact ⟨b, hb, h / v, ⟨div_nonneg hh.1 hv.le, (div_le_one hv).2 hh.2⟩, by rw [div_mul_cancel₀ _ hv.ne']⟩
/-- Presek piramide na višini h je osnovna ploskev, pomanjšana v razmerju (v − h)/v.
pomozno -/
theorem presek_piramide (B : Set Ravnina) (T : Ravnina) {v h : ℝ} (hv : 0 < v) (hh : h ∈ Icc 0 v) :
    presek (piramida B T v) h = AffineMap.homothety T ((v - h) / v) '' B := by
  have k : ∀ b : Ravnina, AffineMap.homothety T ((v - h) / v) b = (1 - h / v) • b + (h / v) • T := by
    intro b; rw [AffineMap.homothety_apply, vsub_eq_sub, vadd_eq_add, sub_div, div_self hv.ne']; module
  ext p; constructor
  · rintro ⟨b, hb, u, hu, e⟩; obtain ⟨e1, e2⟩ := Prod.mk.inj e; exact ⟨b, hb, by rw [k, e1, e2, mul_div_cancel_right₀ _ hv.ne']⟩
  · rintro ⟨b, hb, rfl⟩; exact ⟨b, hb, h / v, ⟨div_nonneg hh.1 hv.le, (div_le_one hv).2 hh.2⟩, by rw [div_mul_cancel₀ _ hv.ne', ← k]⟩
/-- Zunaj višin 0 do v prizma in piramida nimata točk.
pomozno -/
theorem presek_prazen (B : Set Ravnina) (t : Ravnina) {v h : ℝ} (hv : 0 < v) (hh : h ∉ Icc 0 v) :
    presek (prizma B t v) h = ∅ ∧ presek (piramida B t v) h = ∅ := by
  constructor <;>
  · refine eq_empty_of_forall_notMem ?_; rintro p ⟨b, -, u, hu, e⟩; obtain ⟨-, e2⟩ := Prod.mk.inj e
    exact hh (e2 ▸ ⟨mul_nonneg hu.1 hv.le, by nlinarith [hu.2]⟩)
/-- Ploščina preseka prizme je O, piramide O·((v − h)/v)².
pomozno -/
theorem ploscina_preseka {B : Set Ravnina} (hB : IsCompact B) (t : Ravnina) {v h : ℝ} (hv : 0 < v)
    (hh : h ∈ Icc 0 v) : volume (presek (prizma B t v) h) = ENNReal.ofReal (Pl B) ∧
    volume (presek (piramida B t v) h) = ENNReal.ofReal (Pl B * ((v - h) / v) ^ 2) := by
  have e : ENNReal.ofReal (Pl B) = volume B := ENNReal.ofReal_toReal hB.measure_lt_top.ne; constructor
  · rw [presek_prizme B t hv hh, e, image_add_right, measure_preimage_add_right]
  · rw [presek_piramide B t hv hh, Measure.addHaar_image_homothety, finrank_euclideanSpace_fin,
      abs_of_nonneg (by positivity), mul_comm (Pl B), ENNReal.ofReal_mul (by positivity), e]
/-- Prostornina prizme in valja, pokončnega ali poševnega: V = S·v.
pomozno -/
theorem vol_prizme {B : Set Ravnina} (hB : IsCompact B) (t : Ravnina) {v : ℝ} (hv : 0 < v) : Vol (prizma B t v) = Pl B * v := by
  rw [vol_presekov (telo_merljivo hB t v).1 hv.le (fun _ => Pl B) continuous_const
    (fun _ _ => ENNReal.toReal_nonneg) (fun h hh => (ploscina_preseka hB t hv hh).1)
    (fun h hh => (presek_prazen B t hv hh).1)]
  simp; ring
/-- Integral pomanjšav: ∫₀ᵛ ((v − h)/v)² dh = v/3, pomnožen s S.
pomozno -/
theorem integral_pomanjsav (S v : ℝ) (hv : 0 < v) : ∫ h in (0:ℝ)..v, S * ((v - h) / v) ^ 2 = S * v / 3 := by
  have hF : ∀ x ∈ uIcc (0:ℝ) v, HasDerivAt (fun h : ℝ => -(S * (v - h) ^ 3 / (3 * v ^ 2)))
      (S * ((v - x) / v) ^ 2) x := by
    intro x _; have h1 := (((hasDerivAt_id' x).const_sub v).pow 3).const_mul (-(S / (3 * v ^ 2)))
    refine (h1.congr_deriv ?_).congr_of_eventuallyEq (Filter.Eventually.of_forall fun h => ?_)
    · norm_num; field_simp
    · simp only [Pi.pow_apply]; ring
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF
    ((by fun_prop : Continuous fun h : ℝ => S * ((v - h) / v) ^ 2).intervalIntegrable 0 v)]
  field_simp; ring
/-- Prostornina piramide in stožca, pokončnega ali poševnega (vrh kjerkoli na višini v): V = S·v/3.
pomozno -/
theorem vol_piramide {B : Set Ravnina} (hB : IsCompact B) (T : Ravnina) {v : ℝ} (hv : 0 < v) : Vol (piramida B T v) = Pl B * v / 3 := by
  have h0 : 0 ≤ Pl B := ENNReal.toReal_nonneg
  rw [vol_presekov (telo_merljivo hB T v).2 hv.le (fun h => Pl B * ((v - h) / v) ^ 2) (by fun_prop)
    (fun _ _ => by positivity) (fun h hh => (ploscina_preseka hB T hv hh).2)
    (fun h hh => (presek_prazen B T hv hh).2), integral_pomanjsav _ v hv]
/-- Krog je kompakten.
pomozno -/
theorem krog_komp (r : ℝ) : IsCompact (krog r) := isCompact_closedBall 0 r
/-- Ploščina kroga πr² (mera).
pomozno -/
theorem pl_krog {r : ℝ} (hr : 0 ≤ r) : Pl (krog r) = π * r ^ 2 := by
  rw [Pl, krog, EuclideanSpace.volume_closedBall_fin_two, ENNReal.toReal_mul, ENNReal.toReal_pow,
    ENNReal.toReal_ofReal hr, ENNReal.toReal_ofReal pi_pos.le]; ring
/-- Prostornina valja in stožca s polmerom r in višino v (t oziroma T poljubna: tudi poševna).
pomozno -/
theorem vol_valja_stozca {r v : ℝ} (hr : 0 ≤ r) (hv : 0 < v) (t : Ravnina) :
    Vol (prizma (krog r) t v) = π * r ^ 2 * v ∧ Vol (piramida (krog r) t v) = π * r ^ 2 * v / 3 := by
  rw [vol_prizme (krog_komp r) t hv, vol_piramide (krog_komp r) t hv, pl_krog hr]; simp
/-- Presek krogle na višini h je krog s polmerom √(r² − h²) in ploščino π(r² − h²).
pomozno -/
theorem presek_krogle {r h : ℝ} (hh : h ^ 2 ≤ r ^ 2) : presek (krogla r) h = krog √(r ^ 2 - h ^ 2) ∧
    volume (presek (krogla r) h) = ENNReal.ofReal (π * (r ^ 2 - h ^ 2)) := by
  have e : presek (krogla r) h = krog √(r ^ 2 - h ^ 2) := by
    ext p; simp only [presek, krogla, krog, mem_ofPred_eq, mem_closedBall_zero_iff]; rw [Real.le_sqrt (norm_nonneg p) (by linarith)]
    constructor <;> intro k <;> linarith
  refine ⟨e, ?_⟩; rw [e, ← ENNReal.ofReal_toReal (krog_komp _).measure_lt_top.ne]; change ENNReal.ofReal (Pl _) = _
  rw [pl_krog (Real.sqrt_nonneg _), Real.sq_sqrt (by linarith)]
/-- Polkrogla je merljiva (zaprta).
pomozno -/
theorem polKrogla_merljiva (r : ℝ) : MeasurableSet (polKrogla r) := by
  have c1 : IsClosed (krogla r) := isClosed_le (by fun_prop) continuous_const
  exact (c1.inter (isClosed_le continuous_const continuous_snd)).measurableSet
/-- Prostornina krogle in polkrogle iz presekov.
pomozno -/
theorem vol_krogle {r : ℝ} (hr : 0 ≤ r) : Vol (krogla r) = 4 * π * r ^ 3 / 3 ∧ Vol (polKrogla r) = 2 * π * r ^ 3 / 3 := by
  have c1 : IsClosed (krogla r) := isClosed_le (by fun_prop) continuous_const
  have hF : ∀ a : ℝ, ∫ h in a..r, π * (r ^ 2 - h ^ 2) = π * (2 * r ^ 3 / 3 - r ^ 2 * a + a ^ 3 / 3) := by
    intro a; rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_sub (by simp) (by simp)]; simp; ring
  have s : ∀ h, h ∉ Icc (-r) r → presek (krogla r) h = ∅ := by
    refine fun h hh => eq_empty_of_forall_notMem fun p hp => hh (abs_le.1 (abs_le_of_sq_le_sq ?_ hr))
    have : ‖p‖ ^ 2 + h ^ 2 ≤ r ^ 2 := hp; nlinarith [sq_nonneg ‖p‖]
  have q : ∀ h ∈ Icc (-r) r, h ^ 2 ≤ r ^ 2 := fun h hh => sq_le_sq' hh.1 hh.2
  have p0 := pi_pos; constructor
  · rw [vol_presekov c1.measurableSet (by linarith) (fun h => π * (r ^ 2 - h ^ 2)) (by fun_prop)
      (fun h hh => mul_nonneg p0.le (by linarith [q h hh])) (fun h hh => (presek_krogle (q h hh)).2) s, hF]
    ring
  · have e : ∀ h, 0 ≤ h → presek (polKrogla r) h = presek (krogla r) h := by intro h h0; ext p; simp [presek, polKrogla, krogla, h0]
    rw [vol_presekov (polKrogla_merljiva r) hr (fun h => π * (r ^ 2 - h ^ 2)) (by fun_prop)
      (fun h hh => mul_nonneg p0.le (by linarith [q h ⟨by linarith [hh.1], hh.2⟩]))
      (fun h hh => by rw [e h hh.1]; exact (presek_krogle (q h ⟨by linarith [hh.1], hh.2⟩)).2) ?_, hF]
    · ring
    · intro h hh; by_cases h0 : 0 ≤ h
      · rw [e h h0]; exact s h fun k => hh ⟨h0, k.2⟩
      · exact eq_empty_of_forall_notMem fun p hp => h0 hp.2
/-- Skalarni produkt v prostoru `Ravnina × ℝ`. -/
@[expose] noncomputable def sk (x y : Ravnina × ℝ) : ℝ := x.1 0 * y.1 0 + x.1 1 * y.1 1 + x.2 * y.2
/-- Ploščina paralelograma na vektorjih x, y: √(|x|²|y|² − (x·y)²) = |x||y| sin φ. -/
@[expose] noncomputable def parPl (x y : Ravnina × ℝ) : ℝ := √(sk x x * sk y y - sk x y ^ 2)
/-- Ploščina trikotnika ABC v prostoru: polovica paralelograma. -/
@[expose] noncomputable def triPl (A B C : Ravnina × ℝ) : ℝ := parPl (B - A) (C - A) / 2
/-- Krožni izsek s polmerom s in središčnim kotom θ (v ravnini ℂ). -/
@[expose] def izsek (s θ : ℝ) : Set ℂ := {z | z ≠ 0 ∧ ‖z‖ < s ∧ Complex.arg z ∈ Ioo (-π) (-π + θ)}
/-- Ploščina plašča stožca: izsek s polmerom s, katerega lok s·θ je dolg 2πr, torej θ = 2πr/s. -/
@[expose] noncomputable def plStozca (r s : ℝ) : ℝ := (volume (izsek s (2 * π * r / s))).toReal
/-- Ploščina plašča valja: pravokotnik s stranicama 2πr in v. -/
@[expose] noncomputable def plValja (r v : ℝ) : ℝ := (volume (Icc 0 (2 * π * r) ×ˢ Icc 0 v)).toReal
/-- Površina krogle s polmerom r: r²-kratnik mere enotske sfere v ℝ³. -/
@[expose] noncomputable def povKrogle (r : ℝ) : ℝ := r ^ 2 * ((volume : Measure (EuclideanSpace ℝ (Fin 3))).toSphere univ).toReal
/-- Površina valja: dva kroga in plašč. -/
@[expose] noncomputable def povValja (r v : ℝ) : ℝ := 2 * Pl (krog r) + plValja r v
/-- Površina stožca: krog in plašč. -/
@[expose] noncomputable def povStozca (r s : ℝ) : ℝ := Pl (krog r) + plStozca r s
/-- Ploščina krožnega izseka je s²θ/2 (polarne koordinate).
pomozno -/
theorem pl_izseka (r θ : ℝ) (hr : 0 ≤ r) (hθ2 : θ ≤ 2 * π) : volume (izsek r θ) = ENNReal.ofReal (r ^ 2 * θ / 2) := by
  have hm : MeasurableSet (izsek r θ) := by
    unfold izsek
    refine (measurableSet_singleton 0).compl.inter ((measurableSet_lt measurable_norm measurable_const).inter
      (Complex.measurable_arg measurableSet_Ioo))
  rw [← lintegral_indicator_one hm, ← Complex.lintegral_comp_polarCoord_symm]
  have key : ∀ p ∈ polarCoord.target, ENNReal.ofReal p.1 • (izsek r θ).indicator 1 (Complex.polarCoord.symm p) =
      (Ioo 0 r ×ˢ Ioo (-π) (-π + θ)).indicator (fun p => ENNReal.ofReal p.1) p := by
    rintro ⟨ρ, t⟩ ⟨hρ, ht⟩; simp only [mem_Ioi] at hρ; simp only [mem_Ioo] at ht
    have hz : Complex.polarCoord.symm (ρ, t) = ρ * Complex.exp (t * Complex.I) := by
      simp [Complex.polarCoord_symm_apply, Complex.exp_mul_I]
    have hn : ‖Complex.polarCoord.symm (ρ, t)‖ = ρ := by rw [hz]; simp [abs_of_pos hρ]
    have ha : Complex.arg (Complex.polarCoord.symm (ρ, t)) = t := by
      rw [hz, Complex.arg_real_mul _ hρ, Complex.arg_exp_mul_I, toIocMod_eq_self]; constructor <;> linarith
    have h0 : Complex.polarCoord.symm (ρ, t) ≠ 0 := by intro h; rw [h, norm_zero] at hn; linarith
    by_cases hin : (ρ, t) ∈ Ioo 0 r ×ˢ Ioo (-π) (-π + θ)
    · rw [indicator_of_mem hin, indicator_of_mem]; · simp
      simp only [mem_prod, mem_Ioo] at hin; exact ⟨h0, by rw [hn]; exact hin.1.2, by rw [ha]; exact hin.2⟩
    · rw [indicator_of_notMem hin, indicator_of_notMem]; · simp
      rintro ⟨_, h1, h2⟩; rw [hn] at h1; rw [ha] at h2; exact hin ⟨⟨hρ, h1⟩, h2⟩
  rw [setLIntegral_congr_fun polarCoord.open_target.measurableSet key]
  have hA : MeasurableSet (Ioo 0 r ×ˢ Ioo (-π) (-π + θ)) := measurableSet_Ioo.prod measurableSet_Ioo
  have hsub : Ioo 0 r ×ˢ Ioo (-π) (-π + θ) ⊆ polarCoord.target := by rintro ⟨ρ, t⟩ ⟨h1, h2⟩; exact ⟨h1.1, h2.1, by linarith [h2.2]⟩
  rw [lintegral_indicator hA, Measure.restrict_restrict hA, inter_eq_left.2 hsub, Measure.volume_eq_prod, ← Measure.prod_restrict]
  rw [show (fun a : ℝ × ℝ => ENNReal.ofReal a.1) = fun a => ENNReal.ofReal a.1 * (fun _ : ℝ => (1 : ENNReal)) a.2 by
    funext a; simp]
  rw [lintegral_prod_mul ENNReal.measurable_ofReal.aemeasurable aemeasurable_const]; rw [← ofReal_integral_eq_lintegral_ofReal]
  · have hi : ∫ x in Ioo 0 r, x = r ^ 2 / 2 := by
      rw [← integral_Ioc_eq_integral_Ioo, ← intervalIntegral.integral_of_le hr, integral_id]; ring
    simp only [lintegral_const, Measure.restrict_apply MeasurableSet.univ, univ_inter, Real.volume_Ioo, one_mul, hi]
    rw [← ENNReal.ofReal_mul (by positivity)]; congr 1; ring
  · exact (continuous_id.integrableOn_Icc (a := 0) (b := r)).mono_set Ioo_subset_Icc_self
  · exact (ae_restrict_iff' measurableSet_Ioo).2 (Filter.Eventually.of_forall fun x hx => hx.1.le)
/-- Plašč valja 2πrv, plašč stožca πrs, površina valja 2πr(r + v), stožca πr(r + s), krogle 4πr².
pomozno -/
theorem povrsine {r : ℝ} (hr : 0 < r) : (∀ v, 0 ≤ v → plValja r v = 2 * π * r * v ∧ povValja r v = 2 * π * r * (r + v)) ∧
    (∀ s, r ≤ s → plStozca r s = π * r * s ∧ povStozca r s = π * r ^ 2 + π * r * s) ∧ povKrogle r = 4 * π * r ^ 2 := by
  have p := pi_pos
  have a : ∀ v, 0 ≤ v → plValja r v = 2 * π * r * v := by
    intro v hv
    rw [plValja, Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Icc, Real.volume_Icc, ENNReal.toReal_mul,
      ENNReal.toReal_ofReal (by nlinarith [mul_pos p hr]), ENNReal.toReal_ofReal (by linarith)]; ring
  have b : ∀ s, r ≤ s → plStozca r s = π * r * s := by
    intro s hs; have s0 : 0 < s := hr.trans_le hs
    rw [plStozca, pl_izseka _ _ s0.le (by rw [div_le_iff₀ s0]; nlinarith), ENNReal.toReal_ofReal (by positivity)]; field_simp
  refine ⟨fun v hv => ⟨a v hv, ?_⟩, fun s hs => ⟨b s hs, ?_⟩, ?_⟩
  · rw [povValja, a v hv, pl_krog hr.le]; ring
  · rw [povStozca, b s hs, pl_krog hr.le]
  · rw [povKrogle, Measure.toSphere_apply_univ, EuclideanSpace.volume_ball_fin_three, finrank_euclideanSpace_fin]
    rw [ENNReal.toReal_mul, ENNReal.toReal_mul, ENNReal.toReal_ofReal (by positivity)]; simp; ring
/-- Unija teles, ki imata skupne le točke na višini 0, ima prostornino, ki je vsota prostornin.
pomozno -/
theorem vol_unije {K L : Set (Ravnina × ℝ)} (hL : MeasurableSet L) (hK0 : 0 < Vol K) (hL0 : 0 < Vol L)
    (h : ∀ x ∈ K, x ∈ L → x.2 = 0) : Vol (K ∪ L) = Vol K + Vol L := by
  have n : volume (K ∩ L) = 0 := by
    refine measure_mono_null (t := univ ×ˢ {(0:ℝ)}) (fun x hx => ⟨trivial, h x hx.1 hx.2⟩) ?_
    rw [Measure.volume_eq_prod, Measure.prod_prod, Real.volume_singleton, mul_zero]
  have e := measure_union_add_inter (μ := volume) K hL; rw [n, add_zero] at e; unfold Vol at *
  rw [e, ENNReal.toReal_add (fun k => by simp [k] at hK0) (fun k => by simp [k] at hL0)]
/-- Zrcaljenje čez osnovno ravnino (višina h ↦ −h) ohrani prostornino.
pomozno -/
theorem vol_zrcalno {K : Set (Ravnina × ℝ)} (hK : MeasurableSet K) :
    MeasurableSet {x : Ravnina × ℝ | (x.1, -x.2) ∈ K} ∧ Vol {x : Ravnina × ℝ | (x.1, -x.2) ∈ K} = Vol K := by
  have m : MeasurePreserving (fun x : Ravnina × ℝ => (x.1, -x.2)) volume volume :=
    (MeasurePreserving.id volume).prod (Measure.measurePreserving_neg volume)
  exact ⟨m.measurable hK, congrArg ENNReal.toReal (m.measure_preimage hK.nullMeasurableSet)⟩
/-- Prostornina pokončnega valja in stožca.
pomozno -/
theorem vV {r v : ℝ} (hr : 0 ≤ r) (hv : 0 < v) : Vol (prizma (krog r) 0 v) = π * r ^ 2 * v := (vol_valja_stozca hr hv 0).1
/-- Prostornina pokončnega stožca.
pomozno -/
theorem vS {r v : ℝ} (hr : 0 ≤ r) (hv : 0 < v) : Vol (piramida (krog r) 0 v) = π * r ^ 2 * v / 3 := (vol_valja_stozca hr hv 0).2
/-- Približek k·π iz mej 3,141592 < π < 3,141593.
pomozno -/
theorem pi_pribl {k c e : ℝ} (h0 : 0 ≤ k) (h1 : c - e < k * 3.141592) (h2 : k * 3.141593 < c + e) :
    |k * π - c| < e := by
  have := pi_gt_d6; have := pi_lt_d6; rw [abs_lt]; constructor <;> nlinarith
/-- Razdalja v prostoru `Ravnina × ℝ`. -/
@[expose] noncomputable def razd (x y : Ravnina × ℝ) : ℝ := √(sk (x - y) (x - y))
/-- Kvadrat s stranico a in središčem v izhodišču. -/
@[expose] def kvadrat (a : ℝ) : Set Ravnina := {p | |p 0| ≤ a / 2 ∧ |p 1| ≤ a / 2}
/-- Oglišča kvadrata s stranico a. -/
@[expose] noncomputable def ogl (a : ℝ) : Fin 4 → Ravnina :=
  ![!₂[a / 2, a / 2], !₂[-(a / 2), a / 2], !₂[-(a / 2), -(a / 2)], !₂[a / 2, -(a / 2)]]
/-- Plašč pravilne štiristrane piramide z osnovnim robom a in višino v: ploščine štirih trikotnikov z vrhom (0, v). -/
@[expose] noncomputable def plPir (a v : ℝ) : ℝ := ∑ i, triPl (ogl a i, 0) (ogl a (i + 1), 0) (0, v)
/-- Površina pokončne prizme z mnogokotno osnovno ploskvijo z oglišči A: dve osnovni ploskvi in stranske ploskve (paralelogrami na
osnovnem robu in stranskem robu (0, v)). Pomen površine ima, kadar so A oglišča konveksnega mnogokotnika v vrstnem redu po obodu. -/
@[expose] noncomputable def povPrizme {n : ℕ} [NeZero n] (A : Fin n → Ravnina) (v : ℝ) : ℝ :=
  2 * Pl (convexHull ℝ (range A)) + ∑ i, parPl (A (i + 1) - A i, 0) (0, v)
/-- Kvadrat dolžine vektorja v ravnini.
pomozno -/
theorem norm_kv (p : Ravnina) : ‖p‖ ^ 2 = p 0 ^ 2 + p 1 ^ 2 := by
  rw [EuclideanSpace.norm_eq, Real.sq_sqrt (by positivity)]; simp [Fin.sum_univ_two]
/-- Osnovna ploskev z oglišči A je kompaktna.
pomozno -/
theorem mnogokotnik_komp {n : ℕ} (A : Fin n → Ravnina) : IsCompact (convexHull ℝ (range A)) :=
  (finite_range A).isCompact_convexHull (𝕜 := ℝ)
/-- Kvadrat je kompakten in ima ploščino a².
pomozno -/
theorem pl_kvadrata {a : ℝ} (ha : 0 ≤ a) : IsCompact (kvadrat a) ∧ Pl (kvadrat a) = a ^ 2 := by
  have e : kvadrat a = (WithLp.ofLp : Ravnina → Fin 2 → ℝ) ⁻¹' Icc (fun _ => -(a / 2)) (fun _ => a / 2) := by
    ext p; simp [kvadrat, Pi.le_def, Fin.forall_fin_two, abs_le]; tauto
  constructor
  · rw [e]; exact (EuclideanSpace.equiv (Fin 2) ℝ).toHomeomorph.isCompact_preimage.2 isCompact_Icc
  · rw [Pl, e, (PiLp.volume_preserving_ofLp (Fin 2)).measure_preimage measurableSet_Icc.nullMeasurableSet,
      Real.volume_Icc_pi_toReal (fun _ => by linarith)]
    simp [sq]
/-- Plašč pravilne štiristrane piramide je 4·(a·v_s/2) z v_s = √(v² + (a/2)²).
pomozno -/
theorem pl_piramide {a : ℝ} (ha : 0 ≤ a) (v : ℝ) :
    (∀ i, triPl (ogl a i, 0) (ogl a (i + 1), 0) (0, v) = a * √(v ^ 2 + (a / 2) ^ 2) / 2) ∧
    plPir a v = 4 * (a * √(v ^ 2 + (a / 2) ^ 2) / 2) := by
  have k : ∀ i, triPl (ogl a i, 0) (ogl a (i + 1), 0) (0, v) = a * √(v ^ 2 + (a / 2) ^ 2) / 2 := by
    intro i
    have e : a * √(v ^ 2 + (a / 2) ^ 2) = √(a ^ 2 * (v ^ 2 + (a / 2) ^ 2)) := by rw [Real.sqrt_mul (sq_nonneg a), Real.sqrt_sq ha]
    rw [e, triPl, parPl]; congr 2; fin_cases i <;> simp [sk, ogl] <;> ring
  exact ⟨k, by simp [plPir, k]⟩
/-- Razdalja točke (p, 0) od vrha (0, v).
pomozno -/
theorem razd_vrh (p : Ravnina) (v : ℝ) : razd (p, 0) (0, v) = √(‖p‖ ^ 2 + v ^ 2) := by simp [razd, sk, norm_kv]; ring_nf
open EuclideanGeometry in
/-- Kot ob točki M = (x, y, 0) osnovne ravnine med daljicama do središča N = (0, 0, 0) in do vrha T = (0, 0, v). -/
@[expose] noncomputable def kotOb (x y v : ℝ) : ℝ := ∠ (!₂[0, 0, 0] : EuclideanSpace ℝ (Fin 3)) !₂[x, y, 0] !₂[0, 0, v]
open EuclideanGeometry in
/-- Kot ob vrhu T = (0, 0, v) med višino TN in daljico TM. -/
@[expose] noncomputable def kotVrh (x y v : ℝ) : ℝ := ∠ (!₂[0, 0, 0] : EuclideanSpace ℝ (Fin 3)) !₂[0, 0, v] !₂[x, y, 0]
open EuclideanGeometry in
/-- Naklon daljice od točke M = (x, y, 0) do vrha (0, 0, v) proti osnovni ravnini: kot ob M v trikotniku z ogliščem v središču osnovne
ploskve je arctan(v/d), kot ob vrhu arctan(d/v); d je razdalja M od središča.
pomozno -/
theorem naklon {x y d v : ℝ} (hd : 0 < d) (hv : 0 < v) (h : x ^ 2 + y ^ 2 = d ^ 2) :
    kotOb x y v = arctan (v / d) ∧ kotVrh x y v = arctan (d / v) ∧
    ∠ (!₂[x, y, 0] : EuclideanSpace ℝ (Fin 3)) !₂[0, 0, 0] !₂[0, 0, v] = π / 2 := by
  have k1 := kot_trikotnik d v hd hv; have k2 := kot_trikotnik v d hv hd; refine ⟨?_, ?_, ?_⟩
  · rw [← arccos_cos k1.2.2.2.1.le (by linarith [k1.2.2.2.2, pi_pos]), k1.2.1, kotOb, EuclideanGeometry.angle,
      InnerProductGeometry.angle]
    congr 1; simp only [EuclideanSpace.norm_eq, PiLp.inner_apply, Fin.sum_univ_three, vsub_eq_sub, PiLp.sub_apply]; simp
    rw [h, Real.sqrt_sq hd.le]; field_simp
  · rw [← arccos_cos k2.2.2.2.1.le (by linarith [k2.2.2.2.2, pi_pos]), k2.2.1, kotVrh, EuclideanGeometry.angle,
      InnerProductGeometry.angle]
    congr 1; simp only [EuclideanSpace.norm_eq, PiLp.inner_apply, Fin.sum_univ_three, vsub_eq_sub, PiLp.sub_apply]; simp
    rw [show x ^ 2 + y ^ 2 + v ^ 2 = v ^ 2 + d ^ 2 by rw [h]; ring, Real.sqrt_sq hv.le]; field_simp
  · rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]
    simp [PiLp.inner_apply, Fin.sum_univ_three]
end Telesa

/-! ## Razlaga 2–6: formule -/

/-- Razlaga 2: plašč pokončne prizme so pravokotniki z osnovnicami eᵢ in višino v, zato
S_p = Σ eᵢ·v = o·v (o = Σ eᵢ obseg osnovne ploskve).
trditev: MAT-SS-3/povrsina-in-prostornina-teles#plasc-prizme
besedilo: »Plašč pokončne prizme je sestavljen iz pravokotnikov, visokih $v$. Njegova ploščina je $S_p = o \cdot v$, kjer je $o$ obseg osnovne ploskve.« -/
theorem plasc_prizme {n : ℕ} (e : Fin n → ℝ) (v : ℝ) : ∑ i, e i * v = (∑ i, e i) * v :=
  (Finset.sum_mul _ _ _).symm
/-- Prizma z mnogokotno osnovno ploskvijo (oglišča A): P = 2S + o·v (plašč S_p = o·v je vsota ploščin stranskih pravokotnikov) in V =
S·v.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#prizma-formuli
besedilo: »$$P = 2S + S_p \qquad V = S \cdot v$$« -/
theorem prizma_PV {n : ℕ} [NeZero n] (A : Fin n → Ravnina) (v : ℝ) (hv : 0 < v) :
    povPrizme A v = 2 * Pl (convexHull ℝ (Set.range A)) + (∑ i, dist (A (i + 1)) (A i)) * v ∧
    Vol (prizma (convexHull ℝ (Set.range A)) 0 v) = Pl (convexHull ℝ (Set.range A)) * v := by
  refine ⟨?_, vol_prizme (mnogokotnik_komp A) 0 hv⟩; rw [povPrizme, Finset.sum_mul]; congr 1; refine Finset.sum_congr rfl fun i _ => ?_
  rw [parPl, dist_eq_norm, ← Real.sqrt_sq (mul_nonneg (norm_nonneg (A (i + 1) - A i)) hv.le), mul_pow, norm_kv]
  congr 1; simp [sk]; ring
example := prizma_PV (![!₂[0, 0], !₂[4, 0], !₂[0, 3]]) 5 (by norm_num)
/-- Prostornina piramide s poljubno (zaprto in omejeno) osnovno ploskvijo B in vrhom T na višini v.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#piramida-v
besedilo: »V = \frac{S \cdot v}{3}$$« -/
theorem piramida_V (B : Set Ravnina) (hB : IsCompact B) (T : Ravnina) (v : ℝ) (hv : 0 < v) :
    Vol (piramida B T v) = Pl B * v / 3 := vol_piramide hB T hv
example := piramida_V (kvadrat 6) ((pl_kvadrata (by norm_num)).1) 0 4 (by norm_num)

/-- Razlaga 3: pri pravilni štiristrani piramidi je višina stranske ploskve hipotenuza trikotnika s
katetama v in a/2: v_s² = v² + (a/2)², torej v_s = √(v² + (a/2)²) (Pitagora v ℝ³: vrh (0,0,v),
sredina roba (a/2, 0, 0)).
trditev: MAT-SS-3/povrsina-in-prostornina-teles#visina-stranske
besedilo: »Povezuje jo z višino piramide Pitagorov izrek: pri pravilni štiristrani piramidi z osnovnim robom $a$ je $v_s^2 = v^2 + \left(\frac{a}{2}\right)^2$.« -/
theorem visina_stranske (a v : ℝ) :
    dist (!₂[0, 0, v] : EuclideanSpace ℝ (Fin 3)) !₂[a / 2, 0, 0] ^ 2 = v ^ 2 + (a / 2) ^ 2 := by
  rw [EuclideanSpace.dist_eq, Real.sq_sqrt (by positivity)]; simp [Fin.sum_univ_three, Real.dist_eq, sq_abs]; ring
/-- Valj je prizma nad krogom: V = S·v s S = πr².
trditev: MAT-SS-3/povrsina-in-prostornina-teles#valj-prizma
besedilo: »Valj je »okrogla prizma«: enaka formula $V = S \cdot v$, le da je osnovna ploskev krog s ploščino $S = \pi r^2$.« -/
theorem valj_prizma (r v : ℝ) (hr : 0 < r) (hv : 0 < v) : Pl (krog r) = π * r ^ 2 ∧ Vol (prizma (krog r) 0 v) = Pl (krog r) * v :=
  ⟨pl_krog hr.le, vol_prizme (krog_komp r) 0 hv⟩
example := valj_prizma 3 8 (by norm_num) (by norm_num)

/-- Razlaga 4: površina valja P = 2πr² + 2πrv = 2πr(r + v).
trditev: MAT-SS-3/povrsina-in-prostornina-teles#povrsina-valja
besedilo: »P = 2\pi r^2 + 2\pi r v = 2\pi r(r + v)« -/
theorem povrsina_valja (r v : ℝ) : 2 * π * r ^ 2 + 2 * π * r * v = 2 * π * r * (r + v) := by ring
/-- Stranica stožca: razdalja s poljubne točke p na robu osnovnega kroga (‖p‖ = r) do vrha (0, v) zadošča s² = r² + v².
trditev: MAT-SS-3/povrsina-in-prostornina-teles#stranica-stozca
besedilo: »Velja $s^2 = r^2 + v^2$.« -/
theorem stranica_stozca (r v : ℝ) (p : Ravnina) (hp : ‖p‖ = r) : razd (p, 0) (0, v) ^ 2 = r ^ 2 + v ^ 2 := by
  rw [razd_vrh, Real.sq_sqrt (by positivity), hp]
example := stranica_stozca 3 4 (!₂[3, 0]) (by rw [EuclideanSpace.norm_eq]; simp [Fin.sum_univ_two])
/-- Stožec s polmerom r, višino v in stranico s = √(r² + v²): P = πr² + πrs (krog in izsek), V = πr²v/3.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#stozec-formuli
besedilo: »$$P = \pi r^2 + \pi r s \qquad V = \frac{\pi r^2 v}{3}$$« -/
theorem stozec_PV (r v : ℝ) (hr : 0 < r) (hv : 0 < v) : povStozca r √(r ^ 2 + v ^ 2) = π * r ^ 2 + π * r * √(r ^ 2 + v ^ 2) ∧
    Vol (piramida (krog r) 0 v) = π * r ^ 2 * v / 3 :=
  ⟨((povrsine hr).2.1 _ (Real.le_sqrt_of_sq_le (by nlinarith [sq_nonneg v]))).2, vS hr.le hv⟩
example := stozec_PV 3 4 (by norm_num) (by norm_num)

/-- Razlaga 5, Povzetek: površina stožca P = πr² + πrs = πr(r + s).
trditev: MAT-SS-3/povrsina-in-prostornina-teles#povrsina-stozca
besedilo: »P = \pi r^2 + \pi r s«
besedilo-kratko: formula površine stožca (14 znakov) -/
theorem povrsina_stozca (r s : ℝ) : π * r ^ 2 + π * r * s = π * r * (r + s) := by ring
/-- Ustno vprašanje 1, Na sliki: plašč stožca je izsek s polmerom s in lokom 2πr, ploščina izseka je
½·lok·polmer = ½·2πr·s = πrs; pri valju je plašč pravokotnik 2πr × v.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#plasc-izsek
besedilo: »Lok izseka ima dolžino $2\pi r$ (obseg osnovnega kroga). Ploščina izseka je $\dfrac12 \cdot s \cdot 2\pi r = \pi r s$.« -/
theorem plasc_izsek (r s : ℝ) : 1 / 2 * (2 * π * r) * s = π * r * s := by ring
/-- Ustno vprašanje 1: izsek s polmerom s in kotom 2πr/s ima lok dolžine s·(2πr/s) = 2πr in ploščino ½·2πr·s = πrs.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#plasc-ustno
besedilo: »Plašč stožca razrežemo vzdolž stranice in ga razgrnemo v ravnino. Dobimo krožni izsek s polmerom $s$, katerega lok je dolg toliko kot obseg osnovnega kroga, $2\pi r$. Ploščina krožnega izseka je polovica produkta dolžine loka in polmera. Zato je ploščina plašča $\frac{1}{2} \cdot 2\pi r \cdot s = \pi r s$.« -/
theorem plasc_ustno (r s : ℝ) (hr : 0 < r) (hs : r ≤ s) : s * (2 * π * r / s) = 2 * π * r ∧
    plStozca r s = 1 / 2 * (2 * π * r) * s ∧ 1 / 2 * (2 * π * r) * s = π * r * s := by
  have s0 : 0 < s := hr.trans_le hs; exact ⟨by field_simp, by rw [((povrsine hr).2.1 s hs).1]; ring, by ring⟩
example := plasc_ustno 3 5 (by norm_num) (by norm_num)

/-- Razlaga 6 (krogla): prostornina krogle s polmerom r ≥ 0 je 4πr³/3 (Lebesgueova mera v ℝ³).
trditev: MAT-SS-3/povrsina-in-prostornina-teles#prostornina-krogle
besedilo: »V = \frac{4\pi r^3}{3}« -/
theorem prostornina_krogle (x : EuclideanSpace ℝ (Fin 3)) (r : ℝ) (hr : 0 ≤ r) :
    (MeasureTheory.volume (Metric.closedBall x r)).toReal = 4 * π * r ^ 3 / 3 := by
  rw [EuclideanSpace.volume_closedBall_fin_three, ENNReal.toReal_mul, ENNReal.toReal_pow,
    ENNReal.toReal_ofReal hr, ENNReal.toReal_ofReal (by positivity)]
  ring
example := have w : (0:ℝ) ≤ 1 := zero_le_one; prostornina_krogle (hr := w)
/-- Razlaga 6, Razlaga 7 (tabela): krogla zavzame 2/3 valja s polmerom r in višino 2r.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#krogla-v-valju
besedilo: »Postavimo jo v valj, ki se je ravno dotika (polmer $r$, višina $2r$): krogla zavzame natanko $\frac{2}{3}$ njegove prostornine.« -/
theorem krogla_v_valju (r : ℝ) (hr : 0 < r) : (4 * π * r ^ 3 / 3) / (π * r ^ 2 * (2 * r)) = 2 / 3 := by have := pi_pos; field_simp; ring
example := have w : (0:ℝ) < 1 := one_pos; krogla_v_valju (hr := w)
/-- Razmerje 1/3 velja natanko pri isti višini (ista osnovna ploskev s S > 0) oziroma pri istem polmeru (ista višina); krogla je 2/3
valja z enakim polmerom natanko pri višini v = 2r.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#primerjava-pogoji
besedilo: »Pri piramidi in stožcu primerjava velja le pri isti osnovni ploskvi in isti višini. Kroglo primerjamo z valjem, ki ima enak polmer in višino $v = 2r$.« -/
theorem primerjava_pogoji (B : Set Ravnina) (hB : IsCompact B) (hS : 0 < Pl B) (r R v w : ℝ) (hr : 0 < r)
    (hR : 0 < R) (hv : 0 < v) (hw : 0 < w) : (Vol (piramida B 0 v) = 1 / 3 * Vol (prizma B 0 w) ↔ v = w) ∧
    (Vol (piramida (krog r) 0 v) = 1 / 3 * Vol (prizma (krog R) 0 v) ↔ r = R) ∧
    (Vol (krogla r) = 2 / 3 * Vol (prizma (krog r) 0 v) ↔ v = 2 * r) := by
  have p := pi_pos; rw [vol_piramide hB 0 hv, vol_prizme hB 0 hw, vS hr.le hv, vV hR.le hv, (vol_krogle hr.le).1, vV hr.le hv]
  refine ⟨⟨fun h => ?_, fun h => by rw [h]; ring⟩, ⟨fun h => ?_, fun h => by rw [h]; ring⟩, ⟨fun h => ?_, fun h => by rw [h]; ring⟩⟩
  · exact mul_left_cancel₀ hS.ne' (by linarith)
  · refine (sq_eq_sq₀ hr.le hR.le).1 (mul_left_cancel₀ (mul_pos p hv).ne' ?_); linarith
  · refine mul_left_cancel₀ (show π * r ^ 2 ≠ 0 by positivity) ?_; linarith
example := primerjava_pogoji (krog 1) (krog_komp 1) (by rw [pl_krog (by norm_num)]; positivity) 3 3 8 4
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 6 (premisli), Iz vsakdanjega življenja (žoga): pri dvakratnem premeru se prostornina poveča
osemkrat (2³ = 8; 8·4 g = 32 g), površina štirikrat (2² = 4).
trditev: MAT-SS-3/povrsina-in-prostornina-teles#toca
besedilo: »Osemkrat, ker je v prostornini $r^3$ in $2^3 = 8$. Zrno s premerom $4 \text{cm}$ tehta okoli $8 \cdot 4 \text{g} = 32 \text{g}$, ne $8 \text{g}$. Površina pa se poveča le štirikrat ($2^2 = 4$).« -/
theorem toca (r : ℝ) :
    4 * π * (2 * r) ^ 3 / 3 = 8 * (4 * π * r ^ 3 / 3) ∧ 4 * π * (2 * r) ^ 2 = 4 * (4 * π * r ^ 2) ∧
    (2 : ℝ) ^ 3 = 8 ∧ (8 : ℝ) * 4 = 32 ∧ (2 : ℝ) ^ 2 = 4 := by
  refine ⟨by ring, by ring, by norm_num, by norm_num, by norm_num⟩
/-- Ustno vprašanje 2: pri polmeru kr se površina krogle poveča k²-krat, prostornina k³-krat.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#krogla-k
besedilo: »Površina krogle je $P = 4\pi r^2$, zato se pri polmeru $k r$ poveča $k^2$-krat. Prostornina je $V = \frac{4\pi r^3}{3}$, zato se poveča $k^3$-krat.« -/
theorem krogla_k (k r : ℝ) :
    4 * π * (k * r) ^ 2 = k ^ 2 * (4 * π * r ^ 2) ∧
    4 * π * (k * r) ^ 3 / 3 = k ^ 3 * (4 * π * r ^ 3 / 3) := ⟨by ring, by ring⟩
open scoped Pointwise in
/-- Ustno vprašanje 2 (splošno): telo, povečano k-krat (k ≥ 0), ima k³-krat večjo prostornino (mera v ℝ³), vsak ravninski lik
(ploskev telesa) pa k²-krat večjo ploščino (mera v ravnini).
trditev: MAT-SS-3/povrsina-in-prostornina-teles#podobno-telo-prostornina
besedilo: »Enako velja za vsa podobna telesa: ploščine se povečajo s kvadratom, prostornine s kubom razmerja dolžin.« -/
theorem podobno_telo_prostornina (K : Set (EuclideanSpace ℝ (Fin 3))) (k : ℝ) (hk : 0 ≤ k) :
    MeasureTheory.volume (k • K) = ENNReal.ofReal (k ^ 3) * MeasureTheory.volume K ∧
    ∀ L : Set Ravnina, MeasureTheory.volume (k • L) = ENNReal.ofReal (k ^ 2) * MeasureTheory.volume L := by
  constructor
  · rw [MeasureTheory.Measure.addHaar_smul, finrank_euclideanSpace_fin, abs_of_nonneg (pow_nonneg hk 3)]
  · intro L; rw [MeasureTheory.Measure.addHaar_smul, finrank_euclideanSpace_fin, abs_of_nonneg (pow_nonneg hk 2)]
example := have w : (0:ℝ) ≤ 2 := (by norm_num); podobno_telo_prostornina (hk := w)
/-- Razlaga 7, Na sliki, Preveri se (2): stožec je zložen iz plasti – presek na višini h je krog s polmerom
r(v − h)/v; vsota (integral) ploščin presekov je πr²v/3, tretjina valja πr²·v.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#stozec-plasti
besedilo: »Pri piramidi in stožcu se plasti proti vrhu manjšajo, zato je prostornina manjša, natanko tretjina.« -/
theorem stozec_plasti (r v : ℝ) (hv : 0 < v) :
    ∫ h in (0:ℝ)..v, π * (r * (v - h) / v) ^ 2 = π * r ^ 2 * v / 3 := by
  rw [← integral_pomanjsav _ v hv]; congr 1; ext h; ring
/-- Razlaga 7 (piramida), Bolj natančno: pri piramidi z osnovno ploskvijo S je presek na višini h osnovna
ploskev, pomanjšana v razmerju (v − h)/v; ∫ ploščin = S·v/3, tretjina prizme S·v. Pri kocki z robom a:
a³/3 = a²·a/3 (Ustno vprašanje 3).
trditev: MAT-SS-3/povrsina-in-prostornina-teles#piramida-plasti
besedilo: »Pri piramidi in stožcu se plasti proti vrhu manjšajo, zato je prostornina manjša, natanko tretjina.« -/
theorem piramida_plasti (S v : ℝ) (hv : 0 < v) :
    ∫ h in (0:ℝ)..v, S * ((v - h) / v) ^ 2 = S * v / 3 := integral_pomanjsav S v hv
/-- Kocka z robom a je unija treh teles Dᵢ = {xᵢ je največja koordinata}. Vsako je piramida z vrhom v oglišču (0, 0, 0) in osnovno
ploskvijo xᵢ = a (unija daljic od vrha do točk te ploskve); Dᵢ se z menjavo koordinat preslika v Dⱼ (skladnost), skupne točke imajo xᵢ =
xⱼ. Piramida z osnovno ploskvijo a² in višino a ima prostornino a³/3 = a²·a/3 (vrh kjerkoli na višini a, tudi nad ogliščem).
trditev: MAT-SS-3/povrsina-in-prostornina-teles#kocka-razrez
besedilo: »Kocka z robom $a$ se da razdeliti na tri skladne štiristrane piramide, katerih vrh je v enem oglišču kocke. Vsaka ima osnovno ploskev $a^2$ in višino $a$. Torej je $V_{\text{piramide}} = \dfrac{a^3}{3} = \dfrac{a^2 \cdot a}{3}$.« -/
theorem kocka_razrez (a : ℝ) (ha : 0 < a) (T : Ravnina)
    (D : Fin 3 → Set (Fin 3 → ℝ)) (hD : D = fun i => {x | (∀ j, 0 ≤ x j ∧ x j ≤ a) ∧ ∀ j, x j ≤ x i}) :
    (⋃ i, D i) = {x | ∀ j, 0 ≤ x j ∧ x j ≤ a} ∧ (∀ i, D i = {x | ∃ y ∈ D i, y i = a ∧ ∃ t ∈ Set.Icc (0:ℝ) 1, x = t • y}) ∧
    (∀ i j x, x ∈ D i ↔ x ∘ Equiv.swap i j ∈ D j) ∧ (∀ i j, ∀ x ∈ D i ∩ D j, x i = x j) ∧
    Vol (piramida (kvadrat a) T a) = a ^ 3 / 3 ∧ a ^ 3 / 3 = a ^ 2 * a / 3 := by
  subst hD; refine ⟨?_, fun i => ?_, fun i j x => ?_, fun i j x hx => le_antisymm (hx.2.2 i) (hx.1.2 j), ?_, by ring⟩
  · ext x; simp only [Set.mem_iUnion]; refine ⟨fun ⟨i, h⟩ => h.1, fun h => ?_⟩; obtain ⟨i, hi⟩ := Finite.exists_max x; exact ⟨i, h, hi⟩
  · ext x; constructor
    · rintro ⟨h1, h2⟩; rcases (h1 i).1.eq_or_lt with h0 | h0
      · refine ⟨fun _ => a, ⟨fun _ => ⟨ha.le, le_rfl⟩, fun _ => le_rfl⟩, rfl, 0, ⟨le_rfl, zero_le_one⟩, ?_⟩
        ext j; simpa using le_antisymm (h0 ▸ h2 j) (h1 j).1
      · refine ⟨fun j => a / x i * x j, ⟨fun j => ⟨by have := (h1 j).1; positivity, ?_⟩, fun j => ?_⟩, by field_simp,
          x i / a, ⟨by positivity, (div_le_one ha).2 (h1 i).2⟩, by ext j; simp; field_simp⟩
        · show a / x i * x j ≤ a; rw [div_mul_eq_mul_div, div_le_iff₀ h0]; exact mul_le_mul_of_nonneg_left (h2 j) ha.le
        · exact mul_le_mul_of_nonneg_left (h2 j) (by positivity)
    · rintro ⟨y, ⟨h1, h2⟩, -, t, ⟨t0, t1⟩, rfl⟩
      refine ⟨fun j => ⟨mul_nonneg t0 (h1 j).1, ?_⟩, fun j => mul_le_mul_of_nonneg_left (h2 j) t0⟩
      exact (mul_le_of_le_one_left (h1 j).1 t1).trans (h1 j).2
  · constructor
    · rintro ⟨h1, h2⟩; exact ⟨fun k => h1 _, fun k => by simpa using h2 (Equiv.swap i j k)⟩
    · rintro ⟨h1, h2⟩; refine ⟨fun k => by simpa using h1 (Equiv.swap i j k), fun k => ?_⟩
      simpa using h2 (Equiv.swap i j k)
  · rw [vol_piramide (pl_kvadrata ha.le).1 T ha, (pl_kvadrata ha.le).2]; ring
example := kocka_razrez 6 (by norm_num) (!₂[3, 3]) _ rfl

/-- Ustno vprašanje 3, Bolj natančno: a³/3 = a²·a/3.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#kocka-tretjina
besedilo: »$\frac{a^3}{3} = \frac{a^2 \cdot a}{3}$« -/
theorem kocka_tretjina (a : ℝ) : a ^ 3 / 3 = a ^ 2 * a / 3 := by ring
example := have w : (0:ℝ) < 1 := one_pos; piramida_plasti (hv := w)
example := have w : (0:ℝ) < 1 := one_pos; stozec_plasti (hv := w)
/-- Prostornina polkrogle s polmerom r (mera): valj minus stožec z višino r.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#polkrogla-v
besedilo: »$$V_{\text{polkrogle}} = \pi r^2 \cdot r - \frac{\pi r^2 \cdot r}{3} = \frac{2\pi r^3}{3}$$« -/
theorem polkrogla_V (r : ℝ) (hr : 0 < r) : Vol (polKrogla r) = Vol (prizma (krog r) 0 r) - Vol (piramida (krog r) 0 r) ∧
    Vol (polKrogla r) = π * r ^ 2 * r - π * r ^ 2 * r / 3 ∧ π * r ^ 2 * r - π * r ^ 2 * r / 3 = 2 * π * r ^ 3 / 3 := by
  rw [vV hr.le hr, vS hr.le hr, (vol_krogle hr.le).2]; exact ⟨by ring, by ring, by ring⟩
example := polkrogla_V 3 (by norm_num)
/-- Krogla je dvakrat tolikšna kot polkrogla.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#krogla-dvakrat
besedilo: »Krogla je dvakrat tolikšna: $V = \dfrac{4\pi r^3}{3}$.« -/
theorem krogla_dvakrat (r : ℝ) (hr : 0 < r) : Vol (krogla r) = 2 * Vol (polKrogla r) ∧ Vol (krogla r) = 4 * π * r ^ 3 / 3 := by
  rw [(vol_krogle hr.le).2, (vol_krogle hr.le).1]; exact ⟨by ring, rfl⟩
example := krogla_dvakrat 3 (by norm_num)

/-- Bolj natančno (višja raven): presek polkrogle na višini h je krog s polmerom √(r² − h²), ploščina
π(r² − h²) = πr² − πh² (kolobar valja brez stožca); ∫₀ʳ = πr²·r − πr²·r/3 = 2πr³/3, krogla 4πr³/3.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#polkrogla
besedilo: »presek polkrogle je krog s polmerom $\sqrt{r^2 - h^2}$, ploščina $\pi(r^2 - h^2)$, - presek »valja brez stožca« je kolobar: velik krog $\pi r^2$ minus krog stožca s polmerom $h$ (stožec ima enako višino in polmer, zato je na višini $h$ polmer $h$): $\pi r^2 - \pi h^2$. Preseka sta enaka, zato sta enaki tudi prostornini: $$V_{\text{polkrogle}} = \pi r^2 \cdot r - \frac{\pi r^2 \cdot r}{3} = \frac{2\pi r^3}{3}$$ Krogla je dvakrat tolikšna: $V = \dfrac{4\pi r^3}{3}$.« -/
theorem polkrogla (r : ℝ) (hr : 0 ≤ r) :
    (∀ h, |h| ≤ r → π * √(r ^ 2 - h ^ 2) ^ 2 = π * (r ^ 2 - h ^ 2)) ∧
    (∀ h : ℝ, π * (r ^ 2 - h ^ 2) = π * r ^ 2 - π * h ^ 2) ∧
    ∫ h in (0:ℝ)..r, π * (r ^ 2 - h ^ 2) = π * r ^ 2 * r - π * r ^ 2 * r / 3 ∧
    π * r ^ 2 * r - π * r ^ 2 * r / 3 = 2 * π * r ^ 3 / 3 ∧ 2 * (2 * π * r ^ 3 / 3) = 4 * π * r ^ 3 / 3 := by
  refine ⟨fun h hh => ?_, fun h => by ring, ?_, by ring, by ring⟩
  · rw [Real.sq_sqrt]; nlinarith [abs_le.1 hh, sq_abs h, abs_nonneg h]
  · have hF : ∀ x ∈ Set.uIcc (0:ℝ) r, HasDerivAt (fun h : ℝ => π * (r ^ 2 * h - h ^ 3 / 3))
        (π * (r ^ 2 - x ^ 2)) x := by
      intro x _; have := (((hasDerivAt_id x).const_mul (r ^ 2)).sub ((hasDerivAt_pow 3 x).div_const 3)).const_mul π
      convert this using 1; simp; ring
    have hc : Continuous (fun h : ℝ => π * (r ^ 2 - h ^ 2)) := by fun_prop
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF (hc.intervalIntegrable 0 r)]; ring
example := have w : (0:ℝ) ≤ 1 := zero_le_one; polkrogla (hr := w)

/-! ## Razlaga 8: koti v telesih -/

/-- Razlaga 8: pri pravilni štiristrani piramidi tan α = v/(a/2) = 2v/a, tan φ = v/(a√2/2) = 2v/(a√2);
ker je a√2/2 > a/2, je stranski rob položnejši od stranske ploskve: φ < α.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#rob-polozenejsi
besedilo: »Iz tabele preberemo $\tan\alpha = \frac{2v}{a}$ in $\tan\varphi = \frac{2v}{a\sqrt{2}}$. Ker je polovica diagonale daljša od polovice roba, je stranski rob vedno položnejši od stranske ploskve: $\varphi < \alpha$.« -/
theorem rob_polozenejsi (a v : ℝ) (ha : 0 < a) (hv : 0 < v) :
    v / (a / 2) = 2 * v / a ∧ v / (a * √2 / 2) = 2 * v / (a * √2) ∧ a / 2 < a * √2 / 2 ∧
    arctan (2 * v / (a * √2)) < arctan (2 * v / a) := by
  have h2 : 1 < √2 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  refine ⟨by field_simp, by field_simp, by nlinarith, arctan_strictMono ?_⟩
  apply div_lt_div_of_pos_left (by positivity) ha (by nlinarith)
/-- Razlaga 8 (tabela): stranski rob pravilne štiristrane piramide je hipotenuza trikotnika s katetama v in
a√2/2: l² = v² + a²/2 (vrh (0,0,v), oglišče (a/2, a/2, 0)).
trditev: MAT-SS-3/povrsina-in-prostornina-teles#rob-piramide
besedilo: »| $\frac{a\sqrt{2}}{2}$ | $l$ | $\varphi$ |« -/
theorem rob_piramide (a v : ℝ) :
    dist (!₂[0, 0, v] : EuclideanSpace ℝ (Fin 3)) !₂[a / 2, a / 2, 0] ^ 2 = v ^ 2 + a ^ 2 / 2 := by
  rw [EuclideanSpace.dist_eq, Real.sq_sqrt (by positivity)]; simp [Fin.sum_univ_three, Real.dist_eq, sq_abs]; ring
example := have w : (0:ℝ) < 8 ∧ (0:ℝ) < 4 * √3 := ⟨by norm_num, by positivity⟩; rob_polozenejsi (ha := w.1) (hv := w.2)
/-- Razlaga 8 (stožec): za α = arctan(v/r) velja cos α = r/s, tan α = v/r (s = √(r² + v²)); polovični kot
ob vrhu je arctan(r/v) = 90° − α, zato kot ob vrhu osnega preseka meri 180° − 2α.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#stozec-koti
besedilo: »Pri stožcu je osni presek enakokraki trikotnik s krakoma $s$ in osnovnico $2r$. Stranica oklepa z osnovno ploskvijo kot $\alpha$, za katerega velja $\cos\alpha = \frac{r}{s}$ in $\tan\alpha = \frac{v}{r}$. Kot ob vrhu osnega preseka meri $180^\circ - 2\alpha$.« -/
theorem stozec_koti (r v : ℝ) (hr : 0 < r) (hv : 0 < v) :
    cos (arctan (v / r)) = r / √(r ^ 2 + v ^ 2) ∧ tan (arctan (v / r)) = v / r ∧
    2 * arctan (r / v) = π - 2 * arctan (v / r) := by
  obtain ⟨h1, h2, -, -, -⟩ := kot_trikotnik r v hr hv; refine ⟨h2, h1, ?_⟩; have := arctan_inv_of_pos (show 0 < v / r by positivity)
  rw [inv_div] at this; rw [this]; ring
example := have w : (0:ℝ) < 3 ∧ (0:ℝ) < 4 := (by norm_num); stozec_koti (hr := w.1) (hv := w.2)

/-! ## Rešeni primeri -/

/-- Primer 1, formule za pravilno štiristrano piramido z osnovnim robom a in višino v: v_s je razdalja vrha od sredine roba, V = S·v/3,
P = S + S_p s plaščem iz štirih trikotnikov.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#piramida-kvadratna
besedilo: »$V = \dfrac{S \cdot v}{3}$, $P = S + S_p$, $v_s^2 = v^2 + \left(\dfrac{a}{2}\right)^2$« -/
theorem piramida_kvadratna (a v : ℝ) (ha : 0 < a) (hv : 0 < v) : Vol (piramida (kvadrat a) 0 v) = Pl (kvadrat a) * v / 3 ∧
    Pl (kvadrat a) + plPir a v = a ^ 2 + 4 * (a * √(v ^ 2 + (a / 2) ^ 2) / 2) ∧
    razd (!₂[a / 2, 0], 0) (0, v) ^ 2 = v ^ 2 + (a / 2) ^ 2 := by
  refine ⟨vol_piramide (pl_kvadrata ha.le).1 0 hv, by rw [(pl_kvadrata ha.le).2, (pl_piramide ha.le v).2], ?_⟩
  rw [razd_vrh, Real.sq_sqrt (by positivity), norm_kv]; simp; ring
example := piramida_kvadratna 6 4 (by norm_num) (by norm_num)
/-- Primer 1, korak 1: ploščina kvadrata s stranico 6.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#primer1-s
besedilo: »**Osnovna ploskev** je kvadrat: $S = 6^2 = 36\,\text{cm}^2$.« -/
theorem primer1_S : Pl (kvadrat 6) = 6 ^ 2 ∧ (6 : ℝ) ^ 2 = 36 := ⟨(pl_kvadrata (by norm_num)).2, by norm_num⟩
/-- Primer 1, korak 2: prostornina piramide (a = 6, v = 4).
trditev: MAT-SS-3/povrsina-in-prostornina-teles#primer1-v
besedilo: »**Prostornina:** $V = \dfrac{S \cdot v}{3} = \dfrac{36 \cdot 4}{3} = 48\,\text{cm}^3$.« -/
theorem primer1_V : Vol (piramida (kvadrat 6) 0 4) = Pl (kvadrat 6) * 4 / 3 ∧ Pl (kvadrat 6) * 4 / 3 = 36 * 4 / 3 ∧
    (36 : ℝ) * 4 / 3 = 48 := by
  rw [vol_piramide (pl_kvadrata (by norm_num)).1 0 (by norm_num), primer1_S.1]; exact ⟨rfl, by norm_num, by norm_num⟩
/-- Primer 1, korak 3: v_s je razdalja vrha (0, 0, 4) od sredine roba (3, 0, 0); središče je od nje oddaljeno 3 = a/2.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#primer1-vs
besedilo: »Za površino potrebujemo plašč, torej višino stranske ploskve. Pravokotni trikotnik s katetama $v = 4$ in $\frac{a}{2} = 3$ ima hipotenuzo $v_s$: $v_s = \sqrt{4^2 + 3^2} = \sqrt{25} = 5\,\text{cm}$. Zakaj polovica roba? Višina piramide pade v središče kvadrata, kjer je od sredine roba oddaljena za $\frac{a}{2}$.« -/
theorem primer1_vs : razd (!₂[6 / 2, 0], 0) (0, 4) = √(4 ^ 2 + 3 ^ 2) ∧ √((4 : ℝ) ^ 2 + 3 ^ 2) = √25 ∧
    √(25 : ℝ) = 5 ∧ razd (!₂[6 / 2, 0], 0) (0, 0) = 6 / 2 := by
  refine ⟨?_, by norm_num, by rw [show (25 : ℝ) = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)], ?_⟩
  · rw [razd_vrh, norm_kv]; norm_num
  · rw [razd_vrh, norm_kv]; rw [show ((6:ℝ) / 2) = 3 by norm_num]; simp
/-- Primer 1, korak 4: vsaka od štirih stranskih ploskev (trikotnik z vrhom piramide) ima ploščino a·v_s/2 = 6·5/2 = 15, plašč 60.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#primer1-plasc
besedilo: »Ena stranska ploskev je trikotnik: $\dfrac{a \cdot v_s}{2} = \dfrac{6 \cdot 5}{2} = 15\,\text{cm}^2$. Plašč ima 4 takšne ploskve: $S_p = 60\,\text{cm}^2$.« -/
theorem primer1_plasc : (∀ i, triPl (ogl 6 i, 0) (ogl 6 (i + 1), 0) (0, 4) = 6 * 5 / 2) ∧ (6 : ℝ) * 5 / 2 = 15 ∧ plPir 6 4 = 60 := by
  have h : √((4 : ℝ) ^ 2 + (6 / 2) ^ 2) = 5 := by rw [show (4 : ℝ) ^ 2 + (6 / 2) ^ 2 = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  obtain ⟨h1, h2⟩ := pl_piramide (show (0:ℝ) ≤ 6 by norm_num) 4; rw [h] at h1 h2; exact ⟨h1, by norm_num, by rw [h2]; norm_num⟩
/-- Primer 1, korak 5: površina piramide.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#primer1-p
besedilo: »**Površina:** $P = S + S_p = 36 + 60 = 96\,\text{cm}^2$.« -/
theorem primer1_P : Pl (kvadrat 6) + plPir 6 4 = 36 + 60 ∧ (36 : ℝ) + 60 = 96 := by rw [primer1_S.1, primer1_plasc.2.2]; norm_num

/-- Primer 1: S = 6² = 36, V = 36·4/3 = 48, v_s = √(4² + 3²) = √25 = 5, stranska ploskev 6·5/2 = 15,
S_p = 4·15 = 60, P = 36 + 60 = 96.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#primer1
besedilo: »**Osnovna ploskev** je kvadrat: $S = 6^2 = 36\,\text{cm}^2$. 2. **Prostornina:** $V = \dfrac{S \cdot v}{3} = \dfrac{36 \cdot 4}{3} = 48\,\text{cm}^3$. 3. Za površino potrebujemo plašč, torej višino stranske ploskve. Pravokotni trikotnik s katetama $v = 4$ in $\frac{a}{2} = 3$ ima hipotenuzo $v_s$: $v_s = \sqrt{4^2 + 3^2} = \sqrt{25} = 5\,\text{cm}$. Zakaj polovica roba? Višina piramide pade v središče kvadrata, kjer je od sredine roba oddaljena za $\frac{a}{2}$. 4. Ena stranska ploskev je trikotnik: $\dfrac{a \cdot v_s}{2} = \dfrac{6 \cdot 5}{2} = 15\,\text{cm}^2$. Plašč ima 4 takšne ploskve: $S_p = 60\,\text{cm}^2$. 5. **Površina:** $P = S + S_p = 36 + 60 = 96\,\text{cm}^2$.« -/
theorem primer1 :
    (6 : ℝ) ^ 2 = 36 ∧ (36 : ℝ) * 4 / 3 = 48 ∧ (6 : ℝ) / 2 = 3 ∧ √((4 : ℝ) ^ 2 + 3 ^ 2) = √25 ∧
    √(25 : ℝ) = 5 ∧ (6 : ℝ) * 5 / 2 = 15 ∧ (4 : ℝ) * 15 = 60 ∧ (36 : ℝ) + 60 = 96 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, ?_, by norm_num, by norm_num, by norm_num⟩
  rw [show (25 : ℝ) = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
/-- Primer 2, formule za valj in stožec (stranica s je razdalja roba od vrha).
trditev: MAT-SS-3/povrsina-in-prostornina-teles#primer2-formule
besedilo: »Valj: $V = \pi r^2 v$, $P = 2\pi r(r + v)$. Stožec: $s = \sqrt{r^2 + v^2}$, $V = \dfrac{\pi r^2 v}{3}$, $P = \pi r^2 + \pi r s$« -/
theorem primer2_formule (r v : ℝ) (hr : 0 < r) (hv : 0 < v) :
    Vol (prizma (krog r) 0 v) = π * r ^ 2 * v ∧ povValja r v = 2 * π * r * (r + v) ∧
    (∀ p : Ravnina, ‖p‖ = r → razd (p, 0) (0, v) = √(r ^ 2 + v ^ 2)) ∧ Vol (piramida (krog r) 0 v) = π * r ^ 2 * v / 3 ∧
    povStozca r √(r ^ 2 + v ^ 2) = π * r ^ 2 + π * r * √(r ^ 2 + v ^ 2) :=
  ⟨vV hr.le hv, ((povrsine hr).1 v hv.le).2, fun p hp => by rw [razd_vrh, hp], (stozec_PV r v hr hv).2, (stozec_PV r v hr hv).1⟩
example := (primer2_formule 3 4 (by norm_num) (by norm_num)).2.2.1 (!₂[3, 0])
  (by rw [EuclideanSpace.norm_eq]; simp [Fin.sum_univ_two])
/-- Primer 2 a), prostornina valja z r = 3, v = 8.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#primer2a-v
besedilo: »$V = \pi r^2 v = \pi \cdot 9 \cdot 8 = 72\pi \approx 226{,}19\,\text{cm}^3$, ker je osnovna ploskev krog s ploščino $9\pi$.« -/
theorem primer2a_V : Vol (prizma (krog 3) 0 8) = π * 9 * 8 ∧ π * 9 * 8 = 72 * π ∧ |72 * π - 226.19| < 0.005 ∧ Pl (krog 3) = 9 * π := by
  rw [vV (by norm_num) (by norm_num), pl_krog (by norm_num)]
  exact ⟨by ring, by ring, pi_pribl (by norm_num) (by norm_num) (by norm_num), by ring⟩
/-- Primer 2 a), površina valja z r = 3, v = 8 (dva kroga in plašč).
trditev: MAT-SS-3/povrsina-in-prostornina-teles#primer2a-p
besedilo: »$P = 2\pi r(r + v) = 2\pi \cdot 3 \cdot 11 = 66\pi \approx 207{,}35\,\text{cm}^2$, ker štejemo dva kroga in plašč.« -/
theorem primer2a_P : povValja 3 8 = 2 * π * 3 * 11 ∧ 2 * π * 3 * 11 = 66 * π ∧ |66 * π - 207.35| < 0.005 ∧
    povValja 3 8 = 2 * Pl (krog 3) + plValja 3 8 := by
  rw [((povrsine (by norm_num)).1 8 (by norm_num)).2]; refine ⟨by ring, by ring, pi_pribl (by norm_num) (by norm_num) (by norm_num), ?_⟩
  rw [pl_krog (by norm_num), ((povrsine (by norm_num)).1 8 (by norm_num)).1]; ring

/-- Primer 2 a) (valj r = 3, v = 8): V = π·9·8 = 72π ≈ 226,19, P = 2π·3·11 = 66π ≈ 207,35.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#primer2a
besedilo: »$V = \pi r^2 v = \pi \cdot 9 \cdot 8 = 72\pi \approx 226{,}19\,\text{cm}^3$, ker je osnovna ploskev krog s ploščino $9\pi$. 2. $P = 2\pi r(r + v) = 2\pi \cdot 3 \cdot 11 = 66\pi \approx 207{,}35\,\text{cm}^2$, ker štejemo dva kroga in plašč.« -/
theorem primer2a :
    π * 3 ^ 2 * 8 = 72 * π ∧ |72 * π - 226.19| < 0.005 ∧ 2 * π * 3 * (3 + 8) = 66 * π ∧
    |66 * π - 207.35| < 0.005 := by
  have := pi_gt_d6; have := pi_lt_d6; refine ⟨by ring, ?_, by ring, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith
/-- Primer 2 b) (stožec r = 3, v = 4): s = √(9 + 16) = 5, V = π·9·4/3 = 12π ≈ 37,70, P = 9π + 15π = 24π
≈ 75,40; opazi: 12π ≠ 72π/3 (primerjava s tretjino valja velja le pri enaki višini).
trditev: MAT-SS-3/povrsina-in-prostornina-teles#primer2b
besedilo: »Najprej stranica: $s = \sqrt{r^2 + v^2} = \sqrt{9 + 16} = 5\,\text{cm}$. Potrebujemo jo za plašč, ker ta leži »poševno«. 2. $V = \dfrac{\pi \cdot 9 \cdot 4}{3} = 12\pi \approx 37{,}70\,\text{cm}^3$. 3. $P = \pi r^2 + \pi r s = 9\pi + 15\pi = 24\pi \approx 75{,}40\,\text{cm}^2$.« -/
theorem primer2b :
    √((3 : ℝ) ^ 2 + 4 ^ 2) = √(9 + 16) ∧ √(9 + 16 : ℝ) = 5 ∧ π * 9 * 4 / 3 = 12 * π ∧
    |12 * π - 37.70| < 0.005 ∧ π * 3 ^ 2 + π * 3 * 5 = 9 * π + 15 * π ∧ 9 * π + 15 * π = 24 * π ∧
    |24 * π - 75.40| < 0.005 ∧ 12 * π ≠ 72 * π / 3 := by
  have := pi_gt_d6; have := pi_lt_d6; refine ⟨by norm_num, ?_, by ring, ?_, by ring, by ring, ?_, ?_⟩
  · rw [show (9 + 16 : ℝ) = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  all_goals first | (rw [abs_lt]; constructor <;> linarith) | (intro h; linarith)
/-- Primer 2 b), stranica stožca z r = 3, v = 4: razdalja roba od vrha.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#primer2b-s
besedilo: »Najprej stranica: $s = \sqrt{r^2 + v^2} = \sqrt{9 + 16} = 5\,\text{cm}$.« -/
theorem primer2b_s : (∀ p : Ravnina, ‖p‖ = 3 → razd (p, 0) (0, 4) = √(9 + 16)) ∧ √(9 + 16 : ℝ) = 5 :=
  ⟨fun p hp => by rw [razd_vrh, hp]; norm_num, by rw [show (9 + 16 : ℝ) = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]⟩
example := primer2b_s.1 (!₂[3, 0]) (by rw [EuclideanSpace.norm_eq]; simp [Fin.sum_univ_two])
/-- Primer 2 b), prostornina stožca z r = 3, v = 4.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#primer2b-v
besedilo: »$V = \dfrac{\pi \cdot 9 \cdot 4}{3} = 12\pi \approx 37{,}70\,\text{cm}^3$.« -/
theorem primer2b_V : Vol (piramida (krog 3) 0 4) = π * 9 * 4 / 3 ∧ π * 9 * 4 / 3 = 12 * π ∧
    |12 * π - 37.70| < 0.005 := by
  rw [vS (by norm_num) (by norm_num)]; exact ⟨by ring, by ring, pi_pribl (by norm_num) (by norm_num) (by norm_num)⟩
/-- Primer 2 b), površina stožca z r = 3 in stranico s = 5.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#primer2b-p
besedilo: »$P = \pi r^2 + \pi r s = 9\pi + 15\pi = 24\pi \approx 75{,}40\,\text{cm}^2$.« -/
theorem primer2b_P : povStozca 3 5 = π * 3 ^ 2 + π * 3 * 5 ∧ π * 3 ^ 2 + π * 3 * 5 = 9 * π + 15 * π ∧
    9 * π + 15 * π = 24 * π ∧ |24 * π - 75.40| < 0.005 :=
  ⟨((povrsine (by norm_num)).2.1 5 (by norm_num)).2, by ring, by ring, pi_pribl (by norm_num) (by norm_num) (by norm_num)⟩
/-- Primer 2, odgovor: prostornini in površini valja (3, 8) in stožca (3, 4) s stranico √(3² + 4²).
trditev: MAT-SS-3/povrsina-in-prostornina-teles#primer2-odgovor
besedilo: »Odgovor: valj ima $V = 72\pi\,\text{cm}^3$ in $P = 66\pi\,\text{cm}^2$, stožec $V = 12\pi\,\text{cm}^3$ in $P = 24\pi\,\text{cm}^2$.« -/
theorem primer2_odgovor : Vol (prizma (krog 3) 0 8) = 72 * π ∧ povValja 3 8 = 66 * π ∧
    Vol (piramida (krog 3) 0 4) = 12 * π ∧ povStozca 3 √(3 ^ 2 + 4 ^ 2) = 24 * π := by
  refine ⟨primer2a_V.1.trans primer2a_V.2.1, primer2a_P.1.trans primer2a_P.2.1, primer2b_V.1.trans primer2b_V.2.1, ?_⟩
  rw [show ((3:ℝ) ^ 2 + 4 ^ 2) = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num), primer2b_P.1]; ring
/-- Primer 2, opomba: stožec z višino 4 ni tretjina valja z višino 8; pri enaki višini 8 je.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#primer2-opazi
besedilo: »Zato tu ne moreš neposredno primerjati prostornin $V_{\text{stožca}} = \frac13 V_{\text{valja}}$. To velja šele pri enaki višini.« -/
theorem primer2_opazi : Vol (piramida (krog 3) 0 4) ≠ 1 / 3 * Vol (prizma (krog 3) 0 8) ∧
    ∀ r v : ℝ, 0 < v → Vol (piramida (krog r) 0 v) = 1 / 3 * Vol (prizma (krog r) 0 v) := by
  refine ⟨?_, fun r v hv => by rw [vol_piramide (krog_komp r) 0 hv, vol_prizme (krog_komp r) 0 hv]; ring⟩
  rw [vS (by norm_num) (by norm_num), vV (by norm_num) (by norm_num)]; intro h; nlinarith [pi_pos]
example := primer2_opazi.2 3 8 (by norm_num)
/-- Kornet s sladoledom, postavljen z vrhom navzgor: stožec nad osnovnim krogom in polkrogla pod njim. -/
@[expose] noncomputable def kornet (r v : ℝ) : Set (Ravnina × ℝ) := piramida (krog r) 0 v ∪ {x | (x.1, -x.2) ∈ polKrogla r}
/-- Zunanja površina korneta: plašč stožca in polovica površine krogle. -/
@[expose] noncomputable def kornetP (r s : ℝ) : ℝ := plStozca r s + 1 / 2 * povKrogle r
/-- Primer 3, formuli: prostornina unije stožca in polkrogle ter zunanja površina.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#kornet-formuli
besedilo: »$V = \dfrac{\pi r^2 v}{3} + \dfrac{1}{2} \cdot \dfrac{4\pi r^3}{3}$, $P = \pi r s + \dfrac{1}{2} \cdot 4\pi r^2$« -/
theorem kornet_PV (r v s : ℝ) (hr : 0 < r) (hv : 0 < v) (hs : r ≤ s) :
    Vol (kornet r v) = π * r ^ 2 * v / 3 + 1 / 2 * (4 * π * r ^ 3 / 3) ∧ kornetP r s = π * r * s + 1 / 2 * (4 * π * r ^ 2) := by
  have p := pi_pos; have c : MeasurableSet (polKrogla r) := polKrogla_merljiva r; obtain ⟨m, e⟩ := vol_zrcalno c
  have e2 := (vol_krogle hr.le).2; constructor
  · rw [kornet, vol_unije m (by rw [vS hr.le hv]; positivity) (by rw [e, e2]; positivity), e, e2, vS hr.le hv]
    · ring
    · rintro x ⟨b, -, u, hu, rfl⟩ hx; have h1 : 0 ≤ -(u * v) := hx.2; exact le_antisymm (by linarith) (mul_nonneg hu.1 hv.le)
  · rw [kornetP, ((povrsine hr).2.1 s hs).1, (povrsine hr).2.2]
example := kornet_PV 3 4 5 (by norm_num) (by norm_num) (by norm_num)
/-- Primer 3, korak 3: prostornina polkrogle s polmerom 3.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#primer3-polkrogla
besedilo: »**Prostornina polkrogle:** polovica krogle, $\dfrac12 \cdot \dfrac{4\pi \cdot 27}{3} = \dfrac12 \cdot 36\pi = 18\pi\,\text{cm}^3$.« -/
theorem primer3_polkrogla : Vol (polKrogla 3) = 1 / 2 * Vol (krogla 3) ∧ Vol (polKrogla 3) = 1 / 2 * (4 * π * 27 / 3) ∧
    1 / 2 * (4 * π * 27 / 3) = 1 / 2 * (36 * π) ∧ 1 / 2 * (36 * π) = 18 * π := by
  rw [(vol_krogle (by norm_num)).2, (vol_krogle (by norm_num)).1]; exact ⟨by ring, by ring, by ring, by ring⟩
/-- Primer 3, korak 4: skupna prostornina.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#primer3-v
besedilo: »**Skupaj:** $V = 12\pi + 18\pi = 30\pi \approx 94{,}25\,\text{cm}^3$.« -/
theorem primer3_V : Vol (kornet 3 4) = 12 * π + 18 * π ∧ 12 * π + 18 * π = 30 * π ∧ |30 * π - 94.25| < 0.005 := by
  rw [(kornet_PV 3 4 5 (by norm_num) (by norm_num) (by norm_num)).1]
  exact ⟨by ring, by ring, pi_pribl (by norm_num) (by norm_num) (by norm_num)⟩
/-- Primer 3, korak 5: plašč stožca (s = 5) in polovica površine krogle.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#primer3-plasc
besedilo: »**Površina od zunaj.** Plašč stožca je $\pi r s = \pi \cdot 3 \cdot 5 = 15\pi$. Površina polkrogle (brez kroga spodaj) je polovica površine krogle: $\dfrac12 \cdot 4\pi \cdot 9 = 18\pi$.« -/
theorem primer3_plasc : plStozca 3 5 = π * 3 * 5 ∧ π * 3 * 5 = 15 * π ∧ 1 / 2 * povKrogle 3 = 1 / 2 * (4 * π * 9) ∧
    1 / 2 * (4 * π * 9) = 18 * π := by
  rw [((povrsine (by norm_num)).2.1 5 (by norm_num)).1, (povrsine (by norm_num)).2.2]; exact ⟨rfl, by ring, by ring, by ring⟩
/-- Primer 3, korak 6: zunanja površina korneta.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#primer3-p
besedilo: »Skupaj: $15\pi + 18\pi = 33\pi \approx 103{,}67\,\text{cm}^2$.« -/
theorem primer3_P : kornetP 3 5 = 15 * π + 18 * π ∧ 15 * π + 18 * π = 33 * π ∧ |33 * π - 103.67| < 0.005 := by
  rw [(kornet_PV 3 4 5 (by norm_num) (by norm_num) (by norm_num)).2]
  exact ⟨by ring, by ring, pi_pribl (by norm_num) (by norm_num) (by norm_num)⟩

/-- Primer 3 (kornet): stožec 12π, polkrogla ½·4π·27/3 = ½·36π = 18π, skupaj 30π ≈ 94,25; plašč
π·3·5 = 15π, polkrogla ½·4π·9 = 18π, skupaj 33π ≈ 103,67.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#primer3
besedilo: »Odgovor: kornet s sladoledom ima prostornino $30\pi \approx 94{,}25 \text{cm}^3$, od zunaj vidiš $33\pi \approx 103{,}67 \text{cm}^2$.« -/
theorem primer3 :
    1 / 2 * (4 * π * 27 / 3) = 1 / 2 * (36 * π) ∧ 1 / 2 * (36 * π) = 18 * π ∧ 12 * π + 18 * π = 30 * π ∧
    |30 * π - 94.25| < 0.005 ∧ π * 3 * 5 = 15 * π ∧ 1 / 2 * (4 * π * 9) = 18 * π ∧
    15 * π + 18 * π = 33 * π ∧ |33 * π - 103.67| < 0.005 := by
  have := pi_gt_d6; have := pi_lt_d6
  refine ⟨by ring, by ring, by ring, ?_, by ring, by ring, by ring, ?_⟩ <;>
    rw [abs_lt] <;> constructor <;> linarith
/-- Primer 4, formula: višina valja iz prostornine.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#primer4-formula
besedilo: »$V = \pi r^2 v$, zato $v = \dfrac{V}{\pi r^2}$« -/
theorem primer4_formula (r v V : ℝ) (hr : 0 < r) (hv : 0 < v) :
    Vol (prizma (krog r) 0 v) = π * r ^ 2 * v ∧ (Vol (prizma (krog r) 0 v) = V ↔ v = V / (π * r ^ 2)) := by
  have p := pi_pos; rw [vV hr.le hv, eq_div_iff (by positivity)]; exact ⟨rfl, by rw [mul_comm]⟩
example := primer4_formula 8 2 500 (by norm_num) (by norm_num)
/-- Decimeter v centimetrih. -/
@[expose] def dm : ℝ := 10
/-- Liter v kubičnih centimetrih: 1 l = 1 dm³. -/
@[expose] noncomputable def liter : ℝ := dm ^ 3
/-- Primer 4, korak 1: pretvorba litrov v cm³.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#primer4-pretvorba
besedilo: »Pretvorimo prostornino v $\text{cm}^3$, da se ujema s polmerom: $0{,}5\,\text{l} = 0{,}5\,\text{dm}^3 = 500\,\text{cm}^3$.« -/
theorem primer4_pretvorba : 0.5 * liter = 0.5 * dm ^ 3 ∧ 0.5 * dm ^ 3 = 500 := by refine ⟨rfl, ?_⟩; rw [dm]; norm_num
/-- Primer 4, korak 2: ploščina odprtine s polmerom 8.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#primer4-s
besedilo: »Ploščina odprtine: $S = \pi r^2 = 64\pi \approx 201{,}1\,\text{cm}^2$.« -/
theorem primer4_S : Pl (krog 8) = π * 8 ^ 2 ∧ π * 8 ^ 2 = 64 * π ∧ |64 * π - 201.1| < 0.05 :=
  ⟨pl_krog (by norm_num), by ring, pi_pribl (by norm_num) (by norm_num) (by norm_num)⟩

/-- Primer 4 (dežemer): 0,5 l = 500 cm³, S = 64π ≈ 201,1; π·64·v = 500 ⇔ v = 500/(64π) ≈ 2,49 cm ≈ 25 mm.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#primer4
besedilo: »$v = \dfrac{500}{201{,}1} \approx 2{,}49 \text{cm} \approx 25 \text{mm}$« -/
theorem primer4 (v : ℝ) :
    (0.5 : ℝ) * 1000 = 500 ∧ π * 8 ^ 2 = 64 * π ∧ |64 * π - 201.1| < 0.05 ∧
    (π * 8 ^ 2 * v = 500 ↔ v = 500 / (64 * π)) ∧ |500 / (64 * π) - 2.49| < 0.005 ∧
    |10 * (500 / (64 * π)) - 25| < 0.5 := by
  have h1 := pi_gt_d6; have h2 := pi_lt_d6; have hp : 0 < 64 * π := by positivity
  refine ⟨by norm_num, by ring, by rw [abs_lt]; constructor <;> linarith, ?_, ?_, ?_⟩
  · rw [eq_div_iff hp.ne']; constructor <;> intro h <;> linarith
  · rw [abs_lt]; constructor
    · rw [lt_sub_iff_add_lt, lt_div_iff₀ hp]; nlinarith
    · rw [sub_lt_iff_lt_add, div_lt_iff₀ hp]; nlinarith
  · rw [abs_lt]; constructor
    · rw [lt_sub_iff_add_lt, mul_div_assoc', lt_div_iff₀ hp]; nlinarith
    · rw [sub_lt_iff_lt_add, mul_div_assoc', div_lt_iff₀ hp]; nlinarith
/-- Primer 5 (streha): a/2 = 4, v = 4·tan 60° = 4√3 ≈ 6,93, v_s = 4/cos 60° = 4/0,5 = 8,
S_p = 4·8·8/2 = 128 m², polovica diagonale 8√2/2 = 4√2 ≈ 5,66, tan φ = 4√3/(4√2) ≈ 1,2247,
φ ≈ 50,8° < 60°.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#primer5
besedilo: »polovica roba $\frac{a}{2} = 4\,\text{m}$ in višina stranske ploskve $v_s$ tvorijo pravokotni trikotnik. Kot $60^\circ$ leži ob kateti $\frac{a}{2}$. 2. **Višina:** $v = \dfrac{a}{2} \cdot \tan 60^\circ = 4\sqrt{3} \approx 6{,}93\,\text{m}$, ker je $v$ nasprotna kateta kota. 3. **Višina stranske ploskve:** $v_s = \dfrac{a/2}{\cos 60^\circ} = \dfrac{4}{0{,}5} = 8\,\text{m}$, ker je $v_s$ hipotenuza. 4. **Kritina** pokrije plašč (dna strehe ne pokrivamo): $S_p = 4 \cdot \dfrac{8 \cdot 8}{2} = 128\,\text{m}^2$. 5. **Stranski rob** se projicira na polovico diagonale kvadrata: $\dfrac{a\sqrt{2}}{2} = 4\sqrt{2} \approx 5{,}66\,\text{m}$. Zato je $\tan\varphi = \dfrac{4\sqrt{3}}{4\sqrt{2}} \approx 1{,}2247$ in $\varphi \approx 50{,}8^\circ$.« -/
theorem primer5 :
    (8 : ℝ) / 2 = 4 ∧ 4 * tan (60 * π / 180) = 4 * √3 ∧ |4 * √3 - 6.93| < 0.005 ∧
    4 / cos (60 * π / 180) = 4 / 0.5 ∧ (4 : ℝ) / 0.5 = 8 ∧ (4 : ℝ) * (8 * 8 / 2) = 128 ∧
    8 * √2 / 2 = 4 * √2 ∧ |4 * √2 - 5.66| < 0.005 ∧ |4 * √3 / (4 * √2) - 1.2247| < 0.00005 ∧
    |arctan (4 * √3 / (4 * √2)) * 180 / π - 50.8| < 0.05 ∧ arctan (4 * √3 / (4 * √2)) < 60 * π / 180 := by
  obtain ⟨s1, s2⟩ := sqrt2_meje; obtain ⟨t1, t2⟩ := sqrt3_meje; have h60 : (60 : ℝ) * π / 180 = π / 3 := by ring
  have hq : 4 * √3 / (4 * √2) = √(3 / 2) := by rw [Real.sqrt_div' _ (by norm_num)]; field_simp
  have q1 : (1.22474487 : ℝ) < √(3 / 2) := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have q2 : √(3 / 2) < (1.22474488 : ℝ) := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  refine ⟨by norm_num, by rw [h60, tan_pi_div_three], by rw [abs_lt]; constructor <;> linarith,
    by rw [h60, cos_pi_div_three]; norm_num, by norm_num, by norm_num, by ring,
    by rw [abs_lt]; constructor <;> linarith, by rw [hq, abs_lt]; constructor <;> linarith, ?_, ?_⟩
  · rw [hq]
    exact arctan_stopinje (q₁ := 1.22474487) (q₂ := 1.22474488) ((50.8 - 0.05) * 3.141593 / 180)
      ((50.8 + 0.05) * 3.141592 / 180) (by norm_num) le_rfl le_rfl (by norm_num) (by norm_num)
      (by norm_num) q1.le q2.le (by norm_num) (by norm_num [cSp]) (by norm_num [cZg])
      (by norm_num [sZg, cSp]) (by norm_num [sSp, cZg])
  · rw [h60, ← arctan_sqrt_three, hq]; exact arctan_strictMono (Real.sqrt_lt_sqrt (by norm_num) (by norm_num))

/-- Polovica diagonale: (a/2)² + (a/2)² = (a√2/2)².
pomozno -/
theorem pol_diagonale (a : ℝ) : (a / 2) ^ 2 + (a / 2) ^ 2 = (a * √2 / 2) ^ 2 := by
  rw [div_pow (a * √2), mul_pow, Real.sq_sqrt (by norm_num)]; ring
/-- Primer 5, formule: α je kot ob sredini roba (a/2, 0, 0), φ kot ob oglišču (a/2, a/2, 0), v_s razdalja vrha od sredine roba, S_p
vsota ploščin štirih stranskih ploskev.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#streha-formule
besedilo: »$\tan\alpha = \dfrac{v}{a/2}$, $\cos\alpha = \dfrac{a/2}{v_s}$, $S_p = 4 \cdot \dfrac{a \cdot v_s}{2}$, $\tan\varphi = \dfrac{v}{a\sqrt{2}/2}$« -/
theorem streha_formule (a v : ℝ) (ha : 0 < a) (hv : 0 < v) :
    tan (kotOb (a / 2) 0 v) = v / (a / 2) ∧ cos (kotOb (a / 2) 0 v) = (a / 2) / razd (!₂[a / 2, 0], 0) (0, v) ∧
    plPir a v = 4 * (a * razd (!₂[a / 2, 0], 0) (0, v) / 2) ∧ tan (kotOb (a / 2) (a / 2) v) = v / (a * √2 / 2) := by
  have e : razd (!₂[a / 2, 0], 0) (0, v) = √((a / 2) ^ 2 + v ^ 2) := by rw [razd_vrh, norm_kv]; simp
  have k := kot_trikotnik (a / 2) v (by linarith) hv
  rw [(naklon (d := a / 2) (by linarith) hv (by ring)).1, e, k.1, k.2.1,
    (naklon (by positivity) hv (pol_diagonale a)).1, tan_arctan, (pl_piramide ha.le v).2, add_comm (v ^ 2)]
  exact ⟨rfl, rfl, rfl, rfl⟩
example := streha_formule 8 (4 * √3) (by norm_num) (by positivity)
/-- Primer 5, korak 1: višina, polovica roba 8/2 = 4 in v_s tvorijo pravokotni trikotnik (pravi kot ob središču, v_s je hipotenuza); kot
ob kateti a/2 je naklon stranske ploskve in je 60° natanko pri v = 4√3.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#streha-trikotnik
besedilo: »Višina $v$, polovica roba $\frac{a}{2} = 4\,\text{m}$ in višina stranske ploskve $v_s$ tvorijo pravokotni trikotnik. Kot $60^\circ$ leži ob kateti $\frac{a}{2}$.« -/
theorem streha_trikotnik (v : ℝ) (hv : 0 < v) : (8 : ℝ) / 2 = 4 ∧
    EuclideanGeometry.angle (!₂[4, 0, 0] : EuclideanSpace ℝ (Fin 3)) !₂[0, 0, 0] !₂[0, 0, v] = π / 2 ∧
    razd (!₂[4, 0], 0) (0, v) ^ 2 = 4 ^ 2 + v ^ 2 ∧ (kotOb 4 0 v = 60 * π / 180 ↔ v = 4 * √3) := by
  have k := naklon (x := 4) (y := 0) (d := 4) (by norm_num) hv (by norm_num)
  refine ⟨by norm_num, k.2.2, by rw [razd_vrh, Real.sq_sqrt (by positivity), norm_kv]; simp, ?_⟩
  rw [k.1, show 60 * π / 180 = π / 3 by ring, ← arctan_sqrt_three, arctan_injective.eq_iff, div_eq_iff (by norm_num), mul_comm]
example := streha_trikotnik (4 * √3) (by positivity)
/-- Primer 5, korak 2: iz naklona stranske ploskve 60° sledi v = (a/2)·tan 60° = 4√3 ≈ 6,93.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#streha-visina
besedilo: »**Višina:** $v = \dfrac{a}{2} \cdot \tan 60^\circ = 4\sqrt{3} \approx 6{,}93\,\text{m}$, ker je $v$ nasprotna kateta kota.« -/
theorem streha_visina (v : ℝ) (hv : 0 < v) (h : kotOb (8 / 2) 0 v = 60 * π / 180) :
    v = 8 / 2 * tan (60 * π / 180) ∧ 8 / 2 * tan (60 * π / 180) = 4 * √3 ∧ |4 * √3 - 6.93| < 0.005 := by
  rw [primer5.1] at h ⊢; exact ⟨((streha_trikotnik v hv).2.2.2.1 h).trans primer5.2.1.symm, primer5.2.1, primer5.2.2.1⟩
example := streha_visina (4 * √3) (by positivity)
  (by rw [primer5.1]; exact (streha_trikotnik (4 * √3) (by positivity)).2.2.2.2 rfl)
/-- Primer 5, korak 3: v_s = (a/2)/cos 60° = 4/0,5 = 8 (razdalja vrha od sredine roba).
trditev: MAT-SS-3/povrsina-in-prostornina-teles#streha-vs
besedilo: »**Višina stranske ploskve:** $v_s = \dfrac{a/2}{\cos 60^\circ} = \dfrac{4}{0{,}5} = 8\,\text{m}$, ker je $v_s$ hipotenuza.« -/
theorem streha_vs : razd (!₂[8 / 2, 0], 0) (0, 4 * √3) = 8 / 2 / cos (60 * π / 180) ∧
    8 / 2 / cos (60 * π / 180) = 4 / 0.5 ∧ (4 : ℝ) / 0.5 = 8 := by
  have h : 8 / 2 / cos (60 * π / 180) = 8 := by rw [primer5.1, primer5.2.2.2.1]; norm_num
  refine ⟨?_, by rw [h]; norm_num, by norm_num⟩
  rw [h, razd_vrh, norm_kv, mul_pow, Real.sq_sqrt (by norm_num), show ((8:ℝ)) = √(8 ^ 2) from (Real.sqrt_sq (by norm_num)).symm]
  congr 1; simp; norm_num
/-- Primer 5, korak 4: plašč strehe z a = 8, v = 4√3.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#streha-plasc
besedilo: »**Kritina** pokrije plašč (dna strehe ne pokrivamo): $S_p = 4 \cdot \dfrac{8 \cdot 8}{2} = 128\,\text{m}^2$.« -/
theorem streha_plasc : plPir 8 (4 * √3) = 4 * (8 * 8 / 2) ∧ (4 : ℝ) * (8 * 8 / 2) = 128 := by
  have h := (streha_formule 8 (4 * √3) (by norm_num) (by positivity)).2.2.1; rw [streha_vs.1, streha_vs.2.1, streha_vs.2.2] at h
  exact ⟨h, by norm_num⟩
/-- Primer 5, korak 5: projekcija stranskega roba je polovica diagonale, φ je kot ob oglišču (4, 4, 0).
trditev: MAT-SS-3/povrsina-in-prostornina-teles#streha-rob
besedilo: »**Stranski rob** se projicira na polovico diagonale kvadrata: $\dfrac{a\sqrt{2}}{2} = 4\sqrt{2} \approx 5{,}66\,\text{m}$. Zato je $\tan\varphi = \dfrac{4\sqrt{3}}{4\sqrt{2}} \approx 1{,}2247$ in $\varphi \approx 50{,}8^\circ$.« -/
theorem streha_rob : razd (!₂[8 / 2, 8 / 2], 0) (0, 0) = 8 * √2 / 2 ∧ 8 * √2 / 2 = 4 * √2 ∧ |4 * √2 - 5.66| < 0.005 ∧
    tan (kotOb (8 / 2) (8 / 2) (4 * √3)) = 4 * √3 / (4 * √2) ∧ |4 * √3 / (4 * √2) - 1.2247| < 0.00005 ∧
    |kotOb (8 / 2) (8 / 2) (4 * √3) * 180 / π - 50.8| < 0.05 := by
  obtain ⟨-, -, -, -, -, -, h1, h2, h3, h4, -⟩ := primer5
  have k := (naklon (v := 4 * √3) (by positivity) (by positivity) (pol_diagonale 8)).1; rw [h1] at k
  refine ⟨?_, h1, h2, by rw [k, tan_arctan], h3, by rw [k]; exact h4⟩
  rw [razd_vrh, norm_kv, ← Real.sqrt_sq (show 0 ≤ 8 * √2 / 2 by positivity), ← pol_diagonale 8]; simp
/-- Primer 5, opomba: rob je položnejši od ploskve, projekcija roba je daljša od projekcije ploskve.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#streha-polozneje
besedilo: »Opazi: rob je položnejši od ploskve ($50{,}8^\circ < 60^\circ$), ker je njegova projekcija daljša.« -/
theorem streha_polozneje : kotOb (8 / 2) (8 / 2) (4 * √3) < kotOb (8 / 2) 0 (4 * √3) ∧
    kotOb (8 / 2) 0 (4 * √3) = 60 * π / 180 ∧ (50.8 : ℝ) < 60 ∧ (8 : ℝ) / 2 < 8 * √2 / 2 := by
  have k := (naklon (v := 4 * √3) (by positivity) (by positivity) (pol_diagonale 8)).1
  have e : kotOb (8 / 2) 0 (4 * √3) = 60 * π / 180 := by rw [primer5.1]; exact (streha_trikotnik (4 * √3) (by positivity)).2.2.2.2 rfl
  rw [primer5.2.2.2.2.2.2.1] at k; exact ⟨by rw [k, e]; exact primer5.2.2.2.2.2.2.2.2.2.2, e, by norm_num, by linarith [sqrt2_meje.1]⟩

/-! ## Pogoste napake -/

/-- Pogoste napake (pozabljena osnovna ploskev): pri r > 0 je sam plašč 2πrv manjši od površine
2πr(r + v), ker manjkata dno in pokrov 2πr².
trditev: MAT-SS-3/povrsina-in-prostornina-teles#pozabljena-osnovna
besedilo: »Površino valja učenec računa samo kot plašč $2\pi r v$. Pločevinka pa ima tudi dno in pokrov.« -/
theorem pozabljena_osnovna (r v : ℝ) (hr : 0 < r) :
    2 * π * r * (r + v) - 2 * π * r * v = 2 * π * r ^ 2 ∧ 2 * π * r * v < 2 * π * r * (r + v) := by
  have := pi_pos; have h : 0 < 2 * π * r ^ 2 := by positivity
  refine ⟨by ring, by nlinarith⟩
example := have w : (0:ℝ) < 3 := (by norm_num); pozabljena_osnovna (hr := w)
/-- Pogoste napake, faktor 1/3: 36π je prostornina valja z r = 3, v = 4; stožec je tretjina, 12π.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#napaka-tretjina
besedilo: »Učenec za stožec z $r = 3\,\text{cm}$, $v = 4\,\text{cm}$ računa $\pi \cdot 9 \cdot 4 = 36\pi$, kot pri valju. To je prostornina valja, stožec pa se proti vrhu oži in zavzame le tretjino. Popravek: pri piramidi in stožcu deli s $3$.« -/
theorem napaka_tretjina : π * 9 * 4 = 36 * π ∧ Vol (prizma (krog 3) 0 4) = 36 * π ∧
    Vol (piramida (krog 3) 0 4) = Vol (prizma (krog 3) 0 4) / 3 ∧ Vol (piramida (krog 3) 0 4) ≠ 36 * π := by
  rw [vV (by norm_num) (by norm_num), vS (by norm_num) (by norm_num)]; exact ⟨by ring, by ring, rfl, fun h => by nlinarith [pi_pos]⟩
/-- Pogoste napake, višina namesto stranice: πrv je vedno premalo, plašč je πrs s s = √(r² + v²) (izsek s polmerom s); pri piramidi je
stranska ploskev a·v_s/2, ne a·v/2.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#napaka-visina
besedilo: »»Plašč stožca je $\pi r v$, saj je $v$ višina.« Plašč pa leži poševno in razgrnjen je izsek s polmerom $s$. Popravek: najprej $s = \sqrt{r^2 + v^2}$; pri piramidi enako $v_s$ namesto $v$.« -/
theorem napaka_visina (r v a : ℝ) (hr : 0 < r) (ha : 0 < a) :
    plStozca r √(r ^ 2 + v ^ 2) = π * r * √(r ^ 2 + v ^ 2) ∧ π * r * v < plStozca r √(r ^ 2 + v ^ 2) ∧ 4 * (a * v / 2) < plPir a v := by
  have h1 : v < √(r ^ 2 + v ^ 2) := Real.lt_sqrt_of_sq_lt (by nlinarith [pow_pos hr 2])
  have h2 : v < √(v ^ 2 + (a / 2) ^ 2) := Real.lt_sqrt_of_sq_lt (by nlinarith [pow_pos ha 2])
  have e := ((povrsine hr).2.1 √(r ^ 2 + v ^ 2) (Real.le_sqrt_of_sq_le (by nlinarith [sq_nonneg v]))).1
  refine ⟨e, by rw [e]; exact mul_lt_mul_of_pos_left h1 (by positivity), ?_⟩; rw [(pl_piramide ha.le v).2]; nlinarith
example := napaka_visina 3 4 6 (by norm_num) (by norm_num)
/-- Pogoste napake, premer namesto polmera: krogla z r = 4 ima osemkratno prostornino krogle s premerom 4.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#napaka-premer
besedilo: »Pri toči s premerom $4\,\text{cm}$ učenec vstavi $r = 4$ in dobi osemkrat preveliko prostornino. Popravek: premer najprej razpolovi.« -/
theorem napaka_premer : Vol (krogla 4) = 8 * Vol (krogla (4 / 2)) ∧ Vol (krogla (4 / 2)) ≠ Vol (krogla 4) := by
  rw [(vol_krogle (by norm_num)).1, (vol_krogle (by norm_num)).1]; exact ⟨by ring, fun h => by nlinarith [pi_pos]⟩
/-- Pogoste napake, potenca: pri r = 6 je r³ = 216 in r² = 36; v površini krogle je r², v prostornini r³.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#napaka-potenca
besedilo: »Pri $r = 6$ je $r^3 = 216$, ne $36$. Popravek: v površini je $r^2$, v prostornini $r^3$.« -/
theorem napaka_potenca : (6 : ℝ) ^ 3 = 216 ∧ (216 : ℝ) ≠ 36 ∧
    ∀ r : ℝ, 0 < r → povKrogle r = 4 * π * r ^ 2 ∧ Vol (krogla r) = 4 * π / 3 * r ^ 3 :=
  ⟨by norm_num, by norm_num, fun r hr => ⟨(povrsine hr).2.2, by rw [(vol_krogle hr.le).1]; ring⟩⟩
example := napaka_potenca.2.2 6 (by norm_num)

/-- Pogoste napake: brez 1/3 dobiš π·9·4 = 36π (valj), stožec ima 12π; plašč s v namesto s: πrv ≠ πrs
(3·4 ≠ 3·5); premer 4 namesto polmera 2 da (4/2)³ = 8-krat preveč; r = 6: r³ = 216, ne r² = 36.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#pogoste-napake
besedilo: »Učenec za stožec z $r = 3\,\text{cm}$, $v = 4\,\text{cm}$ računa $\pi \cdot 9 \cdot 4 = 36\pi$, kot pri valju. To je prostornina valja, stožec pa se proti vrhu oži in zavzame le tretjino. Popravek: pri piramidi in stožcu deli s $3$. - **Višina namesto stranice.** »Plašč stožca je $\pi r v$, saj je $v$ višina.« Plašč pa leži poševno in razgrnjen je izsek s polmerom $s$. Popravek: najprej $s = \sqrt{r^2 + v^2}$; pri piramidi enako $v_s$ namesto $v$. - **Premer namesto polmera.** Pri toči s premerom $4\,\text{cm}$ učenec vstavi $r = 4$ in dobi osemkrat preveliko prostornino. Popravek: premer najprej razpolovi. - **Napačna potenca.** »Krogla je okrogla kot krog, torej $r^2$.« A prostornina ima tri razsežnosti, zato $r^3$. Pri $r = 6$ je $r^3 = 216$, ne $36$.« -/
theorem pogoste_napake :
    π * 9 * 4 = 36 * π ∧ 36 * π / 3 = 12 * π ∧ π * 3 * 4 ≠ π * 3 * 5 ∧
    4 * π * 4 ^ 3 / 3 = 8 * (4 * π * 2 ^ 3 / 3) ∧ (6 : ℝ) ^ 3 = 216 ∧ (6 : ℝ) ^ 2 = 36 := by
  have := pi_pos; refine ⟨by ring, by ring, ?_, by ring, by norm_num, by norm_num⟩; intro h; nlinarith

/-! ## Povzetek in Ponovitev -/

/-- Povzetek in Ponovitev: stranica stožca je razdalja vrha od roba osnovnega kroga.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#povzetek-s
besedilo: »$s = \sqrt{r^2+v^2}$« -/
theorem povzetek_s (r v : ℝ) (p : Ravnina) (hp : ‖p‖ = r) : razd (p, 0) (0, v) = √(r ^ 2 + v ^ 2) := by rw [razd_vrh, hp]
example := povzetek_s 3 4 (!₂[3, 0]) (by rw [EuclideanSpace.norm_eq]; simp [Fin.sum_univ_two])
/-- Ponovitev, prizma (S_p = o·v).
trditev: MAT-SS-3/povrsina-in-prostornina-teles#ponovitev-prizma
besedilo: »prizma: $P = 2S + S_p$, $V = S\,v$ (na pamet)« -/
theorem ponovitev_prizma {n : ℕ} [NeZero n] (A : Fin n → Ravnina) (v : ℝ) (hv : 0 < v) :
    povPrizme A v = 2 * Pl (convexHull ℝ (Set.range A)) + (∑ i, dist (A (i + 1)) (A i)) * v ∧
    Vol (prizma (convexHull ℝ (Set.range A)) 0 v) = Pl (convexHull ℝ (Set.range A)) * v := prizma_PV A v hv
example := ponovitev_prizma (![!₂[0, 0], !₂[4, 0], !₂[0, 3]]) 5 (by norm_num)
/-- Ponovitev, piramida: prostornina pri poljubni osnovni ploskvi z oglišči A.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#ponovitev-piramida
besedilo: »$V = \dfrac{S\,v}{3}$ (na pamet)« -/
theorem ponovitev_piramida {n : ℕ} (A : Fin n → Ravnina) (T : Ravnina) (v : ℝ) (hv : 0 < v) :
    Vol (piramida (convexHull ℝ (Set.range A)) T v) = Pl (convexHull ℝ (Set.range A)) * v / 3 :=
  vol_piramide (mnogokotnik_komp A) T hv
example := ponovitev_piramida (![!₂[0, 0], !₂[4, 0], !₂[0, 3]]) 0 5 (by norm_num)
/-- Ponovitev, valj.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#ponovitev-valj
besedilo: »valj: $P = 2\pi r(r+v)$, $V = \pi r^2 v$ (na pamet)« -/
theorem ponovitev_valj (r v : ℝ) (hr : 0 < r) (hv : 0 < v) :
    povValja r v = 2 * π * r * (r + v) ∧ Vol (prizma (krog r) 0 v) = π * r ^ 2 * v :=
  ⟨((povrsine hr).1 v hv.le).2, vV hr.le hv⟩
example := ponovitev_valj 3 8 (by norm_num) (by norm_num)
/-- Ponovitev, stožec s stranico s = √(r² + v²).
trditev: MAT-SS-3/povrsina-in-prostornina-teles#ponovitev-stozec
besedilo: »stožec: $P = \pi r(r+s)$, $V = \dfrac{\pi r^2 v}{3}$ (na pamet)« -/
theorem ponovitev_stozec (r v : ℝ) (hr : 0 < r) (hv : 0 < v) : povStozca r √(r ^ 2 + v ^ 2) = π * r * (r + √(r ^ 2 + v ^ 2)) ∧
    Vol (piramida (krog r) 0 v) = π * r ^ 2 * v / 3 :=
  ⟨by rw [(stozec_PV r v hr hv).1]; ring, vS hr.le hv⟩
example := ponovitev_stozec 3 4 (by norm_num) (by norm_num)
/-- Ponovitev, krogla: površina (mera sfere) in prostornina.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#ponovitev-krogla
besedilo: »krogla: $P = 4\pi r^2$, $V = \dfrac{4\pi r^3}{3}$ (priloga)« -/
theorem ponovitev_krogla (r : ℝ) (hr : 0 < r) : povKrogle r = 4 * π * r ^ 2 ∧ Vol (krogla r) = 4 * π * r ^ 3 / 3 :=
  ⟨(povrsine hr).2.2, (vol_krogle hr.le).1⟩
example := ponovitev_krogla 3 (by norm_num)

/-! ## Za maturo -/

/-- Naloga 1, korak 1: valj z višino v = 2r.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#naloga1-v
besedilo: »Višina je enaka premeru: $v = 2r$. Zato je $V = \pi r^2 \cdot 2r = 2\pi r^3$.« -/
theorem naloga1_V (r v : ℝ) (hr : 0 < r) (h : v = 2 * r) :
    Vol (prizma (krog r) 0 v) = π * r ^ 2 * (2 * r) ∧ π * r ^ 2 * (2 * r) = 2 * π * r ^ 3 := by
  rw [vV hr.le (by linarith), h]; exact ⟨rfl, by ring⟩
example := naloga1_V 3 6 (by norm_num) (by norm_num)
/-- Naloga 1, korak 2: iz V = 54π in v = 2r sledi r = 3 in v = 6 (in obratno).
trditev: MAT-SS-3/povrsina-in-prostornina-teles#naloga1-r
besedilo: »Iz $2\pi r^3 = 54\pi$ sledi $r^3 = 27$, torej $r = 3\,\text{cm}$ in $v = 6\,\text{cm}$.« -/
theorem naloga1_r (r v : ℝ) (hr : 0 < r) : (2 * π * r ^ 3 = 54 * π ↔ r ^ 3 = 27) ∧
    (v = 2 * r ∧ Vol (prizma (krog r) 0 v) = 54 * π ↔ r = 3 ∧ v = 6) := by
  have p := pi_pos
  have e : 2 * π * r ^ 3 = 54 * π ↔ r ^ 3 = 27 :=
    ⟨fun h => mul_left_cancel₀ (show 2 * π ≠ 0 by positivity) (by linarith), fun h => by rw [h]; ring⟩
  refine ⟨e, ⟨fun ⟨h1, h2⟩ => ?_, fun ⟨h1, h2⟩ => ?_⟩⟩
  · rw [(naloga1_V r v hr h1).1, (naloga1_V r v hr h1).2, e] at h2
    have : r = 3 := by nlinarith [sq_nonneg (r - 3), sq_nonneg (r + 3 / 2)]
    exact ⟨this, by rw [h1, this]; norm_num⟩
  · subst h1 h2; exact ⟨by norm_num, by rw [vV hr.le (by norm_num)]; ring⟩
example := naloga1_r 3 6 (by norm_num)
/-- Naloga 1, korak 3: površina valja z r = 3, v = 6.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#naloga1-p
besedilo: »$P = 2\pi r(r + v) = 2\pi \cdot 3 \cdot 9 = 54\pi\,\text{cm}^2$.« -/
theorem naloga1_P : povValja 3 6 = 2 * π * 3 * 9 ∧ 2 * π * 3 * 9 = 54 * π := by
  rw [((povrsine (by norm_num)).1 6 (by norm_num)).2]; exact ⟨by ring, by ring⟩

/-- Naloga 1: valj z v = 2r ima V = πr²·2r = 2πr³; 2πr³ = 54π ⇔ r³ = 27 ⇔ r = 3 (za realni r), v = 6,
P = 2π·3·9 = 54π.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#naloga1
besedilo: »Višina je enaka premeru: $v = 2r$. Zato je $V = \pi r^2 \cdot 2r = 2\pi r^3$. 2. Iz $2\pi r^3 = 54\pi$ sledi $r^3 = 27$, torej $r = 3\,\text{cm}$ in $v = 6\,\text{cm}$. 3. $P = 2\pi r(r + v) = 2\pi \cdot 3 \cdot 9 = 54\pi\,\text{cm}^2$.« -/
theorem naloga1 (r : ℝ) :
    π * r ^ 2 * (2 * r) = 2 * π * r ^ 3 ∧ (2 * π * r ^ 3 = 54 * π ↔ r ^ 3 = 27) ∧ (r ^ 3 = 27 ↔ r = 3) ∧
    2 * (3 : ℝ) = 6 ∧ 2 * π * 3 * (3 + 6) = 54 * π := by
  have hp := pi_pos; refine ⟨by ring, ?_, ?_, by norm_num, by ring⟩
  · constructor
    · intro h; nlinarith
    · intro h; rw [h]; ring
  · constructor
    · intro h; nlinarith [sq_nonneg (r - 3), sq_nonneg (r + 3 / 2)]
    · rintro rfl; norm_num
/-- RAČUN: 27^(1/3) = 3, 2π·3³ = 54π.
pomozno -/
theorem racun_naloga1 : (27 : ℝ) ^ ((1 : ℝ) / 3) = 3 ∧ 2 * π * 3 ^ 3 = 54 * π := by
  refine ⟨?_, by ring⟩; rw [show (27 : ℝ) = 3 ^ (3 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]; norm_num
/-- Naloga 2 a), trikotnik: pravi kot ob središču, s² = r² + v₂², kot ob osnovni ploskvi 35° natanko pri v₂ = 2·tan 35°.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#naloga2-trikotnik
besedilo: »Višina strehe $v_2$, polmer $r$ in stranica $s$ tvorijo pravokotni trikotnik s kotom $35^\circ$ ob osnovni ploskvi.« -/
theorem naloga2_trikotnik (v : ℝ) (hv : 0 < v) :
    EuclideanGeometry.angle (!₂[2, 0, 0] : EuclideanSpace ℝ (Fin 3)) !₂[0, 0, 0] !₂[0, 0, v] = π / 2 ∧
    razd (!₂[2, 0], 0) (0, v) ^ 2 = 2 ^ 2 + v ^ 2 ∧ (kotOb 2 0 v = 35 * π / 180 ↔ v = 2 * tan (35 * π / 180)) := by
  have k := naklon (x := 2) (y := 0) (d := 2) (by norm_num) hv (by norm_num)
  refine ⟨k.2.2, by rw [razd_vrh, Real.sq_sqrt (by positivity), norm_kv]; simp, ?_⟩
  rw [k.1, ← arctan_tan (x := 35 * π / 180) (by linarith [pi_pos]) (by linarith [pi_pos]), arctan_injective.eq_iff,
    div_eq_iff (by norm_num), mul_comm, arctan_tan (by linarith [pi_pos]) (by linarith [pi_pos])]
example := naloga2_trikotnik (2 * tan (35 * π / 180)) (by linarith [meje_35.1])

/-- Naloga 2 a) (silos, r = 2, kot 35°): višina strehe v₂ = 2 tan 35° ≈ 1,4004 ≈ 1,40 m, stranica
s = 2/cos 35° ≈ 2,4415 ≈ 2,44 m.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#naloga2a
besedilo: »a) $v_2 = r\tan 35^\circ = 2\tan 35^\circ \approx 1{,}4004 \text{m} \approx 1{,}40 \text{m}$ in $s = \dfrac{r}{\cos 35^\circ} \approx 2{,}4415 \text{m} \approx 2{,}44 \text{m}$.« -/
theorem naloga2a :
    |2 * tan (35 * π / 180) - 1.4004| < 0.00005 ∧ |2 * tan (35 * π / 180) - 1.40| < 0.005 ∧
    |2 / cos (35 * π / 180) - 2.4415| < 0.00005 ∧ |2 / cos (35 * π / 180) - 2.44| < 0.005 := by
  obtain ⟨t1, t2, c1, c2⟩ := meje_35; have hc : 0 < cos (35 * π / 180) := by linarith
  have u1 : (2.4415486 : ℝ) < 2 / cos (35 * π / 180) := by rw [lt_div_iff₀ hc]; nlinarith
  have u2 : 2 / cos (35 * π / 180) < (2.4415494 : ℝ) := by rw [div_lt_iff₀ hc]; nlinarith
  refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith
/-- Naloga 2 b): V₁ = π·4·9 = 36π ≈ 113,097, V₂ = π·4·v₂/3 ≈ 5,866 (tudi z zaokroženim v₂ = 1,4004),
skupaj ≈ 118,963 ≈ 119,0 m³.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#naloga2b
besedilo: »b) Valj: $V_1 = \pi r^2 v_1 = \pi \cdot 4 \cdot 9 = 36\pi \approx 113{,}097\,\text{m}^3$. 4. b) Streha: $V_2 = \dfrac{\pi r^2 v_2}{3} \approx \dfrac{\pi \cdot 4 \cdot 1{,}4004}{3} \approx 5{,}866\,\text{m}^3$. Skupaj $V \approx 118{,}963\,\text{m}^3 \approx 119{,}0\,\text{m}^3$.« -/
theorem naloga2b :
    π * 2 ^ 2 * 9 = 36 * π ∧ |36 * π - 113.097| < 0.0005 ∧
    |π * 4 * (2 * tan (35 * π / 180)) / 3 - 5.866| < 0.0005 ∧ |π * 4 * 1.4004 / 3 - 5.866| < 0.0005 ∧
    |36 * π + π * 4 * (2 * tan (35 * π / 180)) / 3 - 118.963| < 0.0005 ∧
    |36 * π + π * 4 * (2 * tan (35 * π / 180)) / 3 - 119.0| < 0.05 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6; obtain ⟨t1, t2, -, -⟩ := meje_35; have hp : 0 < π := pi_pos
  refine ⟨by ring, ?_, ?_, ?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> nlinarith
/-- Naloga 2 b), prostornina valja z r = 2, v₁ = 9.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#naloga2b-valj
besedilo: »b) Valj: $V_1 = \pi r^2 v_1 = \pi \cdot 4 \cdot 9 = 36\pi \approx 113{,}097\,\text{m}^3$.« -/
theorem naloga2b_valj : Vol (prizma (krog 2) 0 9) = π * 4 * 9 ∧ π * 4 * 9 = 36 * π ∧ |36 * π - 113.097| < 0.0005 := by
  rw [vV (by norm_num) (by norm_num)]; exact ⟨by ring, by ring, pi_pribl (by norm_num) (by norm_num) (by norm_num)⟩
/-- Naloga 2 b), prostornina strehe z v₂ = 2·tan 35° in skupna prostornina.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#naloga2b-skupaj
besedilo: »b) Streha: $V_2 = \dfrac{\pi r^2 v_2}{3} \approx \dfrac{\pi \cdot 4 \cdot 1{,}4004}{3} \approx 5{,}866\,\text{m}^3$. Skupaj $V \approx 118{,}963\,\text{m}^3 \approx 119{,}0\,\text{m}^3$.« -/
theorem naloga2b_skupaj : Vol (piramida (krog 2) 0 (2 * tan (35 * π / 180))) = π * 4 * (2 * tan (35 * π / 180)) / 3 ∧
    |π * 4 * 1.4004 / 3 - 5.866| < 0.0005 ∧
    |Vol (piramida (krog 2) 0 (2 * tan (35 * π / 180))) - 5.866| < 0.0005 ∧
    |Vol (prizma (krog 2) 0 9) + Vol (piramida (krog 2) 0 (2 * tan (35 * π / 180))) - 118.963| < 0.0005 ∧
    |Vol (prizma (krog 2) 0 9) + Vol (piramida (krog 2) 0 (2 * tan (35 * π / 180))) - 119.0| < 0.05 := by
  obtain ⟨-, -, h1, h2, h3, h4⟩ := naloga2b
  have e : Vol (piramida (krog 2) 0 (2 * tan (35 * π / 180))) = π * 4 * (2 * tan (35 * π / 180)) / 3 := by
    rw [vS (by norm_num) (by linarith [meje_35.1])]; ring
  rw [naloga2b_valj.1, naloga2b_valj.2.1, e]; exact ⟨rfl, h2, h1, h3, h4⟩

/-- Naloga 2 c): plašč valja 2π·2·9 = 36π ≈ 113,097, plašč stožca π·2·s ≈ 15,341 (s = 2/cos 35°), skupaj
≈ 128,44 m²; navzgor zaokroženo ⌈·⌉ = 129 m².
trditev: MAT-SS-3/povrsina-in-prostornina-teles#naloga2c
besedilo: »c) Plašč valja: $2\pi r v_1 = 36\pi \approx 113{,}097\,\text{m}^2$. Plašč stožca: $\pi r s = \pi \cdot 2 \cdot s \approx 15{,}341\,\text{m}^2$. 6. c) Skupaj $\approx 128{,}44\,\text{m}^2$; pločevine ne sme zmanjkati, zato zaokrožimo navzgor na $129\,\text{m}^2$.« -/
theorem naloga2c :
    2 * π * 2 * 9 = 36 * π ∧ |π * 2 * (2 / cos (35 * π / 180)) - 15.341| < 0.0005 ∧
    |36 * π + π * 2 * (2 / cos (35 * π / 180)) - 128.44| < 0.005 ∧
    ⌈36 * π + π * 2 * (2 / cos (35 * π / 180))⌉ = 129 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6; obtain ⟨-, -, c1, c2⟩ := meje_35; have hc : 0 < cos (35 * π / 180) := by linarith
  have u1 : (2.4415486 : ℝ) < 2 / cos (35 * π / 180) := by rw [lt_div_iff₀ hc]; nlinarith
  have u2 : 2 / cos (35 * π / 180) < (2.4415494 : ℝ) := by rw [div_lt_iff₀ hc]; nlinarith
  have hp : 0 < π := pi_pos; refine ⟨by ring, ?_, ?_, ?_⟩
  · rw [abs_lt]; constructor <;> nlinarith
  · rw [abs_lt]; constructor <;> nlinarith
  · rw [Int.ceil_eq_iff]; constructor <;> push_cast <;> nlinarith
/-- Naloga 2 c), plašč valja (r = 2, v₁ = 9) in plašč stožca s stranico s = 2/cos 35°.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#naloga2c-plasca
besedilo: »c) Plašč valja: $2\pi r v_1 = 36\pi \approx 113{,}097\,\text{m}^2$. Plašč stožca: $\pi r s = \pi \cdot 2 \cdot s \approx 15{,}341\,\text{m}^2$.« -/
theorem naloga2c_plasca : plValja 2 9 = 36 * π ∧ |36 * π - 113.097| < 0.0005 ∧
    plStozca 2 (2 / cos (35 * π / 180)) = π * 2 * (2 / cos (35 * π / 180)) ∧
    |π * 2 * (2 / cos (35 * π / 180)) - 15.341| < 0.0005 := by
  have c := meje_35.2.2
  have hs : (2:ℝ) ≤ 2 / cos (35 * π / 180) := by rw [le_div_iff₀ (by linarith)]; linarith [cos_le_one (35 * π / 180)]
  exact ⟨by rw [((povrsine (by norm_num)).1 9 (by norm_num)).1]; ring, naloga2b_valj.2.2,
    ((povrsine (by norm_num)).2.1 _ hs).1, naloga2c.2.1⟩

/-- Naloga 2 d): m = 36π m³ · 750 kg/m³ ≈ 84 823 kg ≈ 84,8 t (tudi 113,097·750 ≈ 84 823); RAČUN
π·2²·9·0,75 ≈ 84,82 t.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#naloga2d
besedilo: »$m = 113{,}097 \text{m}^3 \cdot 750 \text{kg/m}^3 \approx 84 823 \text{kg} \approx 84{,}8 \text{t}$« -/
theorem naloga2d :
    |36 * π * 750 - 84823| < 0.5 ∧ |(113.097 : ℝ) * 750 - 84823| < 0.5 ∧
    |36 * π * 750 / 1000 - 84.8| < 0.05 ∧ |π * 2 ^ 2 * 9 * 0.75 - 84.82| < 0.005 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6; refine ⟨?_, by rw [abs_lt]; norm_num, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith
/-- Naloga 3 a) (r = 6, v = 8): s = √(36 + 64) = 10, P = 36π + 60π = 96π, V = π·36·8/3 = 96π.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#naloga3a
besedilo: »a) Stranica: $s = \sqrt{6^2 + 8^2} = 10\,\text{cm}$. Površina: $P = \pi r^2 + \pi r s = 36\pi + 60\pi = 96\pi\,\text{cm}^2$. 2. a) Prostornina: $V = \dfrac{\pi r^2 v}{3} = \dfrac{\pi \cdot 36 \cdot 8}{3} = 96\pi\,\text{cm}^3$.« -/
theorem naloga3a :
    √((6 : ℝ) ^ 2 + 8 ^ 2) = 10 ∧ π * 6 ^ 2 + π * 6 * 10 = 36 * π + 60 * π ∧ 36 * π + 60 * π = 96 * π ∧
    π * 6 ^ 2 * 8 / 3 = 96 * π := by
  refine ⟨?_, by ring, by ring, by ring⟩; rw [show (6 : ℝ) ^ 2 + 8 ^ 2 = 10 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
/-- Naloga 3 a), stranica in površina stožca z r = 6, v = 8.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#naloga3a-p
besedilo: »a) Stranica: $s = \sqrt{6^2 + 8^2} = 10\,\text{cm}$. Površina: $P = \pi r^2 + \pi r s = 36\pi + 60\pi = 96\pi\,\text{cm}^2$.« -/
theorem naloga3a_P : (∀ p : Ravnina, ‖p‖ = 6 → razd (p, 0) (0, 8) = √(6 ^ 2 + 8 ^ 2)) ∧ √((6:ℝ) ^ 2 + 8 ^ 2) = 10 ∧
    povStozca 6 10 = π * 6 ^ 2 + π * 6 * 10 ∧ π * 6 ^ 2 + π * 6 * 10 = 36 * π + 60 * π ∧ 36 * π + 60 * π = 96 * π :=
  ⟨fun p hp => povzetek_s 6 8 p hp, naloga3a.1, ((povrsine (by norm_num)).2.1 10 (by norm_num)).2, by ring, by ring⟩
example := naloga3a_P.1 (!₂[6, 0]) (by rw [EuclideanSpace.norm_eq]; simp [Fin.sum_univ_two])
/-- Naloga 3 a), prostornina stožca z r = 6, v = 8.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#naloga3a-v
besedilo: »a) Prostornina: $V = \dfrac{\pi r^2 v}{3} = \dfrac{\pi \cdot 36 \cdot 8}{3} = 96\pi\,\text{cm}^3$.« -/
theorem naloga3a_V : Vol (piramida (krog 6) 0 8) = π * 36 * 8 / 3 ∧ π * 36 * 8 / 3 = 96 * π := by
  rw [vS (by norm_num) (by norm_num)]; exact ⟨by ring, by ring⟩
/-- Naloga 3 b): krogla s središčem O = (0, 0, z) na osi in polmerom ρ se dotika osnovne ravnine od zgoraj (leži nad njo in jo doseže)
natanko pri z = ρ; tedaj je ON = ρ in OT = 8 − ρ (N = (0, 0, 0), T = (0, 0, 8)).
trditev: MAT-SS-3/povrsina-in-prostornina-teles#naloga3b-sredisce
besedilo: »Ker se krogla dotika osnovne ploskve, je $ON = \rho$ in $OT = 8 - \rho$.« -/
theorem naloga3b_sredisce (z ρ : ℝ) (h0 : 0 ≤ ρ) (h8 : ρ ≤ 8) :
    ((∀ x ∈ Metric.closedBall (!₂[0, 0, z] : EuclideanSpace ℝ (Fin 3)) ρ, 0 ≤ x 2) ∧
      (∃ x ∈ Metric.closedBall (!₂[0, 0, z] : EuclideanSpace ℝ (Fin 3)) ρ, x 2 = 0) ↔ z = ρ) ∧
    dist (!₂[0, 0, ρ] : EuclideanSpace ℝ (Fin 3)) !₂[0, 0, 0] = ρ ∧
    dist (!₂[0, 0, ρ] : EuclideanSpace ℝ (Fin 3)) !₂[0, 0, 8] = 8 - ρ := by
  have k : ∀ x ∈ Metric.closedBall (!₂[0, 0, z] : EuclideanSpace ℝ (Fin 3)) ρ, |x 2 - z| ≤ ρ := by
    intro x hx; have := PiLp.norm_apply_le (x - !₂[0, 0, z]) 2; rw [mem_closedBall_iff_norm] at hx
    simpa using this.trans hx
  have d : ∀ s t : ℝ, dist (!₂[0, 0, s] : EuclideanSpace ℝ (Fin 3)) !₂[0, 0, t] = |s - t| := by
    intro s t; rw [EuclideanSpace.dist_eq]; simp [Fin.sum_univ_three, Real.dist_eq, Real.sqrt_sq_eq_abs]
  refine ⟨⟨fun ⟨h1, x, hx, e⟩ => ?_, fun h => ⟨fun x hx => ?_, !₂[0, 0, 0], ?_, by simp⟩⟩, ?_, ?_⟩
  · have a := h1 !₂[0, 0, z - ρ] (by rw [Metric.mem_closedBall, d]; simp [abs_of_nonneg h0]); have b := (abs_le.1 (k x hx)).1
    simp at a; linarith
  · have := (abs_le.1 (k x hx)).1; linarith
  · rw [Metric.mem_closedBall, d, h]; simp [abs_of_nonneg h0]
  · rw [d]; simp [abs_of_nonneg h0]
  · rw [d, abs_sub_comm, abs_of_nonneg (by linarith)]
example := naloga3b_sredisce 3 3 (by norm_num) (by norm_num)
/-- Naloga 3 b), osni prerez: T = (0, 8), N = (0, 0), M = (6, 0), O = (0, ρ); D je točka na TM (delež u od T proti M) s pravim kotom med
DO in TM. Tedaj je OD/OT = NM/TM = 6/10; dotik OD = ρ pomeni ρ/(8 − ρ) = 6/10.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#naloga3b-podobnost
besedilo: »zato $\dfrac{OD}{OT} = \dfrac{NM}{TM}$, torej $\dfrac{\rho}{8 - \rho} = \dfrac{6}{10}$.« -/
theorem naloga3b_podobnost (ρ u : ℝ) (h8 : ρ < 8) (D : Ravnina) (hD : D = !₂[6 * u, 8 - 8 * u])
    (hp : inner ℝ (!₂[0, ρ] - D) (!₂[6, 0] - !₂[0, 8] : Ravnina) = 0) : dist !₂[0, ρ] D / dist (!₂[0, ρ] : Ravnina) !₂[0, 8] =
      dist (!₂[0, 0] : Ravnina) !₂[6, 0] / dist (!₂[0, 8] : Ravnina) !₂[6, 0] ∧
    dist (!₂[0, 0] : Ravnina) !₂[6, 0] / dist (!₂[0, 8] : Ravnina) !₂[6, 0] = 6 / 10 ∧
    (dist !₂[0, ρ] D = ρ ↔ ρ / (8 - ρ) = 6 / 10) := by
  subst hD; simp [PiLp.inner_apply, Fin.sum_univ_two] at hp; have hu : u = (8 - ρ) * 8 / 100 := by linarith
  have a : dist (!₂[0, ρ] : Ravnina) !₂[0, 8] = 8 - ρ := by
    rw [EuclideanSpace.dist_eq]; simp [Fin.sum_univ_two, Real.dist_eq, Real.sqrt_sq_eq_abs]; rw [abs_of_neg (by linarith)]; ring
  have b : dist (!₂[0, 0] : Ravnina) !₂[6, 0] = 6 := by rw [EuclideanSpace.dist_eq]; simp [Fin.sum_univ_two, Real.dist_eq]
  have c : dist (!₂[0, 8] : Ravnina) !₂[6, 0] = 10 := by
    rw [EuclideanSpace.dist_eq, show (10:ℝ) = √(10 ^ 2) from (Real.sqrt_sq (by norm_num)).symm]
    congr 1; simp [Fin.sum_univ_two, Real.dist_eq]; norm_num
  have d : dist (!₂[0, ρ] : Ravnina) !₂[6 * u, 8 - 8 * u] = (8 - ρ) * (6 / 10) := by
    rw [EuclideanSpace.dist_eq, ← Real.sqrt_sq (show 0 ≤ (8 - ρ) * (6 / 10) by nlinarith)]
    congr 1; simp [Fin.sum_univ_two, Real.dist_eq, sq_abs]; rw [hu]; ring
  have h : 8 - ρ ≠ 0 := by linarith
  rw [a, b, c, d]; refine ⟨by field_simp, rfl, ?_⟩; rw [div_eq_iff h]; constructor <;> intro k <;> linarith
example := naloga3b_podobnost 3 (2 / 5) (by norm_num) _ rfl
  (by simp [PiLp.inner_apply, Fin.sum_univ_two]; norm_num)
/-- Naloga 3 b), račun: enačba in primerjava s polmerom včrtanega kroga (ploščina trikotnika z osnovnico 12 in višino 8, polobseg
stranic 12, 10, 10).
trditev: MAT-SS-3/povrsina-in-prostornina-teles#naloga3b-racun
besedilo: »b) $10\rho = 48 - 6\rho$, $16\rho = 48$, $\rho = 3\,\text{cm}$. (Enako da formula za polmer včrtanega kroga: ploščina $48\,\text{cm}^2$ deljena s polobsegom $16\,\text{cm}$.)« -/
theorem naloga3b_racun (ρ : ℝ) : (10 * ρ = 48 - 6 * ρ ↔ 16 * ρ = 48) ∧ (16 * ρ = 48 ↔ ρ = 3) ∧
    (12 : ℝ) * 8 / 2 = 48 ∧ ((12 : ℝ) + 10 + 10) / 2 = 16 ∧ (48 : ℝ) / 16 = 3 :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num, by norm_num⟩

/-- Naloga 3 b): v osnem prerezu (N = (0,0), M = (6,0), T = (0,8)) ima premica TM enačbo 8x + 6y = 48;
središče O = (0, ρ) na osi je od nje oddaljeno |6ρ − 48|/10, dotik pomeni |6ρ − 48|/10 = ρ; za 0 < ρ < 8
je to natanko ρ = 3. Enačba iz podobnosti ρ/(8 − ρ) = 6/10 da 10ρ = 48 − 6ρ, 16ρ = 48, ρ = 3; tudi
ploščina 48 deljena s polobsegom 16 je 3.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#naloga3b
besedilo: »torej $\dfrac{\rho}{8 - \rho} = \dfrac{6}{10}$. 6. b) $10\rho = 48 - 6\rho$, $16\rho = 48$, $\rho = 3\,\text{cm}$. (Enako da formula za polmer včrtanega kroga: ploščina $48\,\text{cm}^2$ deljena s polobsegom $16\,\text{cm}$.)« -/
theorem naloga3b (ρ : ℝ) (h8 : ρ < 8) :
    (|6 * ρ - 48| / 10 = ρ ↔ ρ = 3) ∧ (ρ / (8 - ρ) = 6 / 10 ↔ 10 * ρ = 48 - 6 * ρ) ∧
    (10 * ρ = 48 - 6 * ρ ↔ 16 * ρ = 48) ∧ (16 * ρ = 48 ↔ ρ = 3) ∧
    (12 : ℝ) * 8 / 2 = 48 ∧ ((12 : ℝ) + 10 + 10) / 2 = 16 ∧ (48 : ℝ) / 16 = 3 := by
  have h8' : 8 - ρ ≠ 0 := by linarith
  refine ⟨?_, ?_, ⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩,
    by norm_num, by norm_num, by norm_num⟩
  · rw [abs_of_neg (by linarith)]; constructor <;> intro h <;> linarith
  · rw [div_eq_div_iff h8' (by norm_num)]; constructor <;> intro h <;> linarith
example := have w : (3:ℝ) < 8 := (by norm_num); naloga3b (h8 := w)
/-- Naloga 3 c): V_k = 4π·27/3 = 36π, delež 36π/(96π) = 3/8 = 37,5 %.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#naloga3c
besedilo: »c) $V_k = \dfrac{4\pi \rho^3}{3} = \dfrac{4\pi \cdot 27}{3} = 36\pi \text{cm}^3$. Delež: $\dfrac{36\pi}{96\pi} = \dfrac{3}{8} = 37{,}5 \%$.« -/
theorem naloga3c : 4 * π * 3 ^ 3 / 3 = 36 * π ∧ (36 * π) / (96 * π) = 3 / 8 ∧ (3 : ℝ) / 8 * 100 = 37.5 := by
  have := pi_pos; refine ⟨by ring, by field_simp; ring, by norm_num⟩
/-- Naloga 3 d): stožec z osnovnim krogom r = 6 in vrhom kjerkoli na višini 8 (T = 0 pokončni, T ≠ 0 poševni) ima na višini h
prerez krog s polmerom 6(8 − h)/8; vsota (integral) ploščin presekov je 96π.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#naloga3d
besedilo: »Na višini $h$ nad osnovno ploskvijo je prerez pri obeh krog s polmerom $\frac{6(8 - h)}{8}$,« -/
theorem naloga3d : (∀ T : Ravnina, ∀ h ∈ Set.Icc (0:ℝ) 8,
      presek (piramida (krog 6) T 8) h = Metric.closedBall ((h / 8) • T) (6 * (8 - h) / 8)) ∧
    ∫ h in (0:ℝ)..8, π * (6 * (8 - h) / 8) ^ 2 = 96 * π := by
  refine ⟨fun T h hh => ?_, by rw [stozec_plasti 6 8 (by norm_num)]; ring⟩
  have e : ∀ c : ℝ, 0 ≤ c → AffineMap.homothety T c '' krog 6 = Metric.closedBall ((1 - c) • T) (6 * c) := by
    intro c hc
    have : ∀ b : Ravnina, AffineMap.homothety T c b = (1 - c) • T + c • b := by
      intro b; rw [AffineMap.homothety_apply, vsub_eq_sub, vadd_eq_add]; module
    rw [show (⇑(AffineMap.homothety T c) : Ravnina → Ravnina) = (fun x => (1 - c) • T + x) ∘ fun b => c • b from
      funext this, Set.image_comp, Set.image_smul, krog, smul_closedBall c 0 (by norm_num)]
    simp [abs_of_nonneg hc, mul_comm c]
  rw [presek_piramide _ T (by norm_num) hh, e _ (div_nonneg (by linarith [hh.2]) (by norm_num))]; congr 1
  · congr 1; ring
  · ring
/-- Predpostavka trditve `naloga3d` se da izpolniti (poševni stožec z vrhom nad (6, 0), h = 4). -/
example := naloga3d.1 (!₂[6, 0]) 4 (by norm_num)

/-- Naloga 3 d): prereza poševnega in pokončnega stožca imata na vsaki višini enako ploščino, zato je po Cavalierijevem načelu
prostornina enaka, 96π (izpeljano iz enakosti presekov).
trditev: MAT-SS-3/povrsina-in-prostornina-teles#naloga3d-cavalieri
besedilo: »d) Prereza imata na vsaki višini enako ploščino, zato imata stožca po Cavalierijevem načelu enako prostornino, $96\pi\,\text{cm}^3$.« -/
theorem naloga3d_cavalieri (T : Ravnina) : (∀ h, MeasureTheory.volume (presek (piramida (krog 6) T 8) h) =
      MeasureTheory.volume (presek (piramida (krog 6) 0 8) h)) ∧
    Vol (piramida (krog 6) T 8) = Vol (piramida (krog 6) 0 8) ∧ Vol (piramida (krog 6) T 8) = 96 * π := by
  have k : ∀ h, MeasureTheory.volume (presek (piramida (krog 6) T 8) h) = MeasureTheory.volume (presek (piramida (krog 6) 0 8) h) := by
    intro h; by_cases hh : h ∈ Set.Icc (0:ℝ) 8
    · rw [(ploscina_preseka (krog_komp 6) T (by norm_num) hh).2, (ploscina_preseka (krog_komp 6) 0 (by norm_num) hh).2]
    · rw [(presek_prazen _ T (by norm_num) hh).2, (presek_prazen _ 0 (by norm_num) hh).2]
  have e : Vol (piramida (krog 6) T 8) = Vol (piramida (krog 6) 0 8) := congrArg ENNReal.toReal
    (cavalieri_mera _ _ (telo_merljivo (krog_komp 6) T 8).2 (telo_merljivo (krog_komp 6) 0 8).2 k)
  exact ⟨k, e, by rw [e, naloga3a_V.1, naloga3a_V.2]⟩
/-- Naloga 3, odgovor: P in V stožca (r = 6, s = 10, v = 8), polmer včrtane krogle iz dotika plašča v osnem prerezu (razdalja točke (0,
ρ) od premice 8x + 6y = 48 je ρ), delež krogle in prostornina poševnega stožca.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#naloga3-odgovor
besedilo: »Odgovor: a) $P = 96\pi\,\text{cm}^2$, $V = 96\pi\,\text{cm}^3$; b) $\rho = 3\,\text{cm}$, središče je na osi $3\,\text{cm}$ nad osnovno ploskvijo; c) krogla zavzame $\frac{3}{8}$ prostornine; d) $96\pi\,\text{cm}^3$.« -/
theorem naloga3_odgovor (ρ : ℝ) (h8 : ρ < 8) (T : Ravnina) :
    povStozca 6 10 = 96 * π ∧ Vol (piramida (krog 6) 0 8) = 96 * π ∧ (|6 * ρ - 48| / 10 = ρ ↔ ρ = 3) ∧
    Vol (krogla 3) / Vol (piramida (krog 6) 0 8) = 3 / 8 ∧ Vol (piramida (krog 6) T 8) = 96 * π := by
  have p := pi_pos; have h := naloga3a_V.1.trans naloga3a_V.2
  refine ⟨by rw [naloga3a_P.2.2.1]; ring, h, (naloga3b ρ h8).1, ?_, (naloga3d_cavalieri T).2.2⟩
  rw [h, (vol_krogle (by norm_num)).1]; field_simp; norm_num
example := naloga3_odgovor 3 (by norm_num) (!₂[6, 0])

/-! ## Preveri se -/

/-- Preveri se (3): 4πr³/3 = 288π ⇔ r³ = 3·288/4 = 216 ⇔ r = 6; napačni odgovori ∛288 ≈ 6,6 in √216 ≈ 14,7.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#krogla-288
besedilo: »Iz $\dfrac{4\pi r^3}{3} = 288\pi$ sledi $r^3 = \dfrac{3 \cdot 288}{4} = 216$, torej $r = \sqrt[3]{216} = 6\,\text{cm}$.« -/
theorem krogla_288 (r : ℝ) :
    (4 * π * r ^ 3 / 3 = 288 * π ↔ r ^ 3 = 216) ∧ (3 : ℝ) * 288 / 4 = 216 ∧ (r ^ 3 = 216 ↔ r = 6) ∧
    |(288 : ℝ) ^ ((1 : ℝ) / 3) - 6.6| < 0.05 ∧ |√(216 : ℝ) - 14.7| < 0.05 := by
  have hp := pi_pos
  refine ⟨⟨fun h => by nlinarith, fun h => by rw [h]; ring⟩, by norm_num,
    ⟨fun h => by nlinarith [sq_nonneg (r - 6), sq_nonneg (r + 3)], by rintro rfl; norm_num⟩, ?_, ?_⟩
  · set c := (288 : ℝ) ^ ((1 : ℝ) / 3) with hcdef
    have hc : c ^ 3 = 288 := by rw [hcdef, ← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]; norm_num
    have hc0 : 0 < c := by positivity
    rw [abs_lt]; constructor
    · by_contra h; push Not at h
      have := pow_le_pow_left₀ hc0.le (show c ≤ 6.55 by linarith) 3; norm_num at this; linarith
    · by_contra h; push Not at h
      have := pow_le_pow_left₀ (by norm_num) (show (6.65 : ℝ) ≤ c by linarith) 3; norm_num at this; linarith
  · have h1 : (14.65 : ℝ) < √216 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
    have h2 : √216 < (14.75 : ℝ) := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
    rw [abs_lt]; constructor <;> linarith
/-- Preveri se (3), napačni odgovor ∛288 ≈ 6,6: krogla s tem polmerom nima prostornine 288π; pravilno je r³ = 216.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#krogla-napacna
besedilo: »To je $\sqrt[3]{288}$. Pozabljen je faktor $\frac{4}{3}$: iz $\frac{4\pi r^3}{3} = 288\pi$ najprej dobiš $r^3 = 216$.« -/
theorem krogla_napacna (r : ℝ) (hr : 0 < r) : |(288 : ℝ) ^ ((1 : ℝ) / 3) - 6.6| < 0.05 ∧
    Vol (krogla ((288 : ℝ) ^ ((1 : ℝ) / 3))) ≠ 288 * π ∧
    (Vol (krogla r) = 288 * π ↔ 4 * π * r ^ 3 / 3 = 288 * π) ∧ (4 * π * r ^ 3 / 3 = 288 * π ↔ r ^ 3 = 216) := by
  have k := krogla_288 ((288 : ℝ) ^ ((1 : ℝ) / 3)); refine ⟨k.2.2.2.1, fun h => ?_, by rw [(vol_krogle hr.le).1], (krogla_288 r).1⟩
  rw [(vol_krogle (by positivity)).1, k.1, k.2.2.1] at h; have := k.2.2.2.1; rw [h] at this; norm_num [abs_lt] at this
example := krogla_napacna 6 (by norm_num)

/-- Preveri se (4): kup soli r = 2, v = 1,5: V = π·4·1,5/3 = 2π ≈ 6,3 (≈ 6 m³); napačni: valj
π·4·1,5 ≈ 18,8 (≈ 19), brez kvadrata π·2·1,5/3 ≈ 3,1 (≈ 3), premer π·16·1,5/3 ≈ 25,1 (≈ 25).
trditev: MAT-SS-3/povrsina-in-prostornina-teles#sol
besedilo: »$V = \dfrac{\pi r^2 v}{3} = \dfrac{\pi \cdot 4 \cdot 1{,}5}{3} = 2\pi \approx 6{,}3 \text{m}^3$« -/
theorem sol :
    π * 4 * 1.5 / 3 = 2 * π ∧ |2 * π - 6.3| < 0.05 ∧ |2 * π - 6| < 0.5 ∧ |π * 4 * 1.5 - 18.8| < 0.05 ∧
    |π * 2 * 1.5 / 3 - 3.1| < 0.05 ∧ |π * 16 * 1.5 / 3 - 25.1| < 0.05 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6; refine ⟨by ring, ?_, ?_, ?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith
/-- Preveri se (5): r = 5, v = 12: s = √(25 + 144) = 13, P = 25π + 65π = 90π; napačni: 25π + 5·12π = 85π,
plašč 65π, prostornina π·25·12/3 = 100π.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#stozec-90
besedilo: »Stranica je $s = \sqrt{25 + 144} = 13 \text{cm}$. Potem $P = \pi r^2 + \pi r s = 25\pi + 65\pi = 90\pi$. Odgovor $85\pi$ uporabi $v$ namesto $s$, $65\pi$ je samo plašč, $100\pi$ pa je prostornina.« -/
theorem stozec_90 :
    √((25 : ℝ) + 144) = 13 ∧ π * 5 ^ 2 + π * 5 * 13 = 25 * π + 65 * π ∧ 25 * π + 65 * π = 90 * π ∧
    25 * π + 5 * 12 * π = 85 * π ∧ π * 25 * 12 / 3 = 100 * π := by
  refine ⟨?_, by ring, by ring, by ring, by ring⟩; rw [show (25 : ℝ) + 144 = 13 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
/-- Preveri se (6), stožec z r = 5 in s = 10 (torej v = √75): kot ob vrhu med stranico in višino je 30°; kot ob osnovni ploskvi ima cos
α = 5/10 in je 60°, ne 30°.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#kot-30
besedilo: »To je kot med stranico in višino ob vrhu. Polmer $5$ je priležna kateta kota ob osnovni ploskvi, zato velja $\cos\alpha = \frac{5}{10}$.« -/
theorem kot_30 : √((5:ℝ) ^ 2 + √75 ^ 2) = 10 ∧ kotVrh 5 0 √75 = 30 * π / 180 ∧ cos (kotOb 5 0 √75) = 5 / 10 ∧
    kotOb 5 0 √75 = 60 * π / 180 ∧ kotOb 5 0 √75 ≠ 30 * π / 180 := by
  have s : √((5:ℝ) ^ 2 + √75 ^ 2) = 10 := by
    rw [Real.sq_sqrt (by norm_num), show (5:ℝ) ^ 2 + 75 = 10 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have h : √75 = 5 * √3 := by rw [show (75:ℝ) = 5 ^ 2 * 3 by norm_num, Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
  have n := naklon (x := 5) (y := 0) (d := 5) (v := √75) (by norm_num) (by positivity) (by norm_num)
  have a : kotOb 5 0 √75 = 60 * π / 180 := by rw [n.1, h, mul_div_cancel_left₀ _ (by norm_num), arctan_sqrt_three]; ring
  refine ⟨s, ?_, ?_, a, by rw [a]; intro k; linarith [pi_pos]⟩
  · rw [n.2.1, ← inv_div, arctan_inv_of_pos (by positivity), ← n.1, a]; ring
  · rw [n.1, (kot_trikotnik 5 √75 (by norm_num) (by positivity)).2.1, s]

/-- Preveri se (6): r = 5, s = 10, cos α = 5/10 = 1/2, α = 60°; napačna: 30° (kot ob vrhu, 90° − 60°)
in arctan(10/5) ≈ 63,4°. RAČUN: arccos(5/10)·180/π = 60.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#stozec-60
besedilo: »V osnem preseku je polmer priležna kateta, stranica hipotenuza: $\cos\alpha = \frac{5}{10} = \frac{1}{2}$, zato $\alpha = 60^\circ$.« -/
theorem stozec_60 :
    arccos (5 / 10) * 180 / π = 60 ∧ (90 : ℝ) - 60 = 30 ∧ |arctan (10 / 5) * 180 / π - 63.4| < 0.05 := by
  refine ⟨?_, by norm_num, ?_⟩
  · rw [show (5 : ℝ) / 10 = 1 / 2 by norm_num, ← cos_pi_div_three,
      arccos_cos (by linarith [pi_pos]) (by linarith [pi_pos])]
    field_simp; ring
  · have e : arctan (10 / 5) = π / 2 - arctan (5 / 10) := by rw [← arctan_inv_of_pos (by norm_num)]; norm_num
    have h := arctan_stopinje (q := 5 / 10) (D := 26.6) (e := 0.05) (q₁ := 5 / 10) (q₂ := 5 / 10)
      ((26.6 - 0.05) * 3.141593 / 180) ((26.6 + 0.05) * 3.141592 / 180) (by norm_num) le_rfl le_rfl
      (by norm_num) (by norm_num) (by norm_num) le_rfl le_rfl (by norm_num) (by norm_num [cSp])
      (by norm_num [cZg]) (by norm_num [sZg, cSp]) (by norm_num [sSp, cZg])
    have hpi : (π / 2 - arctan (5 / 10)) * 180 / π = 90 - arctan (5 / 10) * 180 / π := by field_simp; ring
    rw [e, hpi]; rw [abs_lt] at h ⊢; constructor <;> linarith [h.1, h.2]
/-- Preveri se (6), napačni odgovor: iz tan α = 10/5 bi dobil 63,4°, a 10 je hipotenuza (razdalja roba od vrha), pravi kot ima tan α =
√75/5 ≠ 10/5 in ni arctan(10/5).
trditev: MAT-SS-3/povrsina-in-prostornina-teles#kot-63
besedilo: »Uporabil si $\tan\alpha = \frac{10}{5}$, a stranica $10$ je hipotenuza, ne kateta. S stranico in polmerom računaš kosinus.« -/
theorem kot_63 : |arctan (10 / 5) * 180 / π - 63.4| < 0.05 ∧ razd (!₂[5, 0], 0) (0, √75) = 10 ∧
    tan (kotOb 5 0 √75) = √75 / 5 ∧ kotOb 5 0 √75 ≠ arctan (10 / 5) := by
  have n := naklon (x := 5) (y := 0) (d := 5) (v := √75) (by norm_num) (by positivity) (by norm_num)
  refine ⟨stozec_60.2.2, ?_, by rw [n.1, tan_arctan], fun h => ?_⟩
  · rw [razd_vrh, norm_kv, ← kot_30.1]; simp
  · rw [n.1, arctan_injective.eq_iff] at h; have h5 : √75 = 10 := by linarith
    rw [Real.sqrt_eq_iff_eq_sq (by norm_num) (by norm_num)] at h5; norm_num at h5

/-- Iz vsakdanjega življenja: pločevinka r = 3, v = 8 ima V = 72π ≈ 226 cm³ ≈ 0,23 l.
trditev: MAT-SS-3/povrsina-in-prostornina-teles#plocevinka
besedilo: »Pločevinka z $r = 3 \text{cm}$ in $v = 8 \text{cm}$ ima $V \approx 226 \text{cm}^3$, torej okoli $0{,}23 \text{l}$.« -/
theorem plocevinka : |72 * π - 226| < 0.5 ∧ |72 * π / 1000 - 0.23| < 0.005 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6; constructor <;> rw [abs_lt] <;> constructor <;> linarith
/-- RAČUN: 4·tan 60° ≈ 6,93; 4/cos 60° = 8; 4·8·8/2 = 128; 10x = 6(8 − x) ⇔ x = 3. (Ostali računi
so v `primer5`, `naloga3a`, `naloga3b` in `naloga3c`.)
pomozno -/
theorem racun :
    |4 * tan (60 * π / 180) - 6.93| < 0.005 ∧ 4 / cos (60 * π / 180) = 8 ∧ (4 : ℝ) * 8 * 8 / 2 = 128 ∧
    (∀ x : ℝ, 10 * x = 6 * (8 - x) ↔ x = 3) := by
  obtain ⟨t1, t2⟩ := sqrt3_meje; refine ⟨?_, ?_, by norm_num, fun x => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩⟩
  · rw [show (60 : ℝ) * π / 180 = π / 3 by ring, tan_pi_div_three, abs_lt]; constructor <;> linarith
  · rw [show (60 : ℝ) * π / 180 = π / 3 by ring, cos_pi_div_three]; norm_num
end Evklid.Lekcije.MAT_SS_3.PovrsinaInProstorninaTeles
