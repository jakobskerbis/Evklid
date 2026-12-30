/-
vir: content/lessons/MAT-SS-3/posevna-telesa-in-vrtenine.md
sha256: 9b9283986f51f4c6a81abe9505b904a26a066c231930fea3ee210e426c54e9b2
Model: telo je množica točk (p, h) ∈ Ravnina × ℝ (Ravnina = EuclideanSpace ℝ (Fin 2), h je višina), prostornina in ploščina sta
Lebesgueovi meri; prizma in piramida sta uniji daljic iz osnovne ploskve B do premaknjene ploskve oziroma do vrha (premik t in vrh T
kjerkoli). Cavalierijevo načelo je dokazano kot izrek o meri (`ustno_cavalieri`), V = O·v in V = O·v/3 za vsako kompaktno osnovno
ploskev, tudi poševno. `vrtenina L` so točke, katerih (višina na osi, razdalja od osi) leži v liku L polravnine; valj, stožec, dvojni
stožec, krogla in izrezani stožec so dokazani kot enakosti množic. Plašč stožca je ploščina izseka v razgrnitvi. Stranski rob je vektor
(t, v), naklon kot med njim in projekcijo (t, 0). Starejši računi: ∫₀ᵛ A(h) dh ploščin presekov, pravokotni trikotnik v Mathlib
`EuclideanGeometry`. Zaokrožene vrednosti so dokazane kot |x − vrednost| < pol enote zadnjega mesta (π med 3,141592 in 3,141593, sin 40°
in cos 40° iz Taylorjevih mej).
Ni v Leanu: da je plašč stožca kot ploskev v prostoru izometričen svoji razgrnitvi (vzeto kot definicija ploščine plašča); površina
poševne prizme je sestavljena iz ploščin mnogokotnikov, ne mera ploskve v prostoru; površina prizme z nekonveksno osnovno ploskvijo;
vrtenje samo (rotacija za kot okoli osi), vrtenina je
opisana z razdaljo od osi; risbe, simulacija, zgodba, navodila nalog, točkovanje.
Lean: √ negativnega je 0 in x/0 = 0; trditve imajo zato pozitivne podatke.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_3.PosevnaTelesaInVrtenine
open Real EuclideanGeometry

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
  rw [hn, hfac, hz] at hb; constructor
  · refine le_trans ?_ hb
    have := Complex.abs_re_le_norm ((((Real.cos x - (1 - x^2/2 + x^4/24 - x^6/720 + x^8/40320)) : ℝ) : ℂ) +
      (((Real.sin x - (x - x^3/6 + x^5/120 - x^7/5040)) : ℝ) : ℂ) * I)
    simp only [add_re, ofReal_re, mul_re, I_re, I_im, ofReal_im, mul_zero, mul_one, sub_zero,
      add_zero] at this
    exact this
  · refine le_trans ?_ hb
    have := Complex.abs_im_le_norm ((((Real.cos x - (1 - x^2/2 + x^4/24 - x^6/720 + x^8/40320)) : ℝ) : ℂ) +
      (((Real.sin x - (x - x^3/6 + x^5/120 - x^7/5040)) : ℝ) : ℂ) * I)
    simp only [add_im, ofReal_re, mul_im, I_re, I_im, ofReal_im, mul_zero, mul_one, zero_add,
      add_zero] at this
    exact this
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
/-- Kot v stopinjah iz arcsin: če je y₁ ≤ y ≤ y₂ in sZg a ≤ y₁, y₂ < sSp b za točki a, b tik ob
(D ∓ e)·π/180, je |arcsin y · 180/π − D| < e.
pomozno -/
theorem arcsin_stopinje {y D e y₁ y₂ : ℝ} (a b : ℝ) (hDe : 0 < D - e)
    (ha : (D - e) * 3.141593 / 180 ≤ a) (hb : b ≤ (D + e) * 3.141592 / 180) (ha1 : a ≤ 1)
    (hb0 : 0 ≤ b) (hb1 : b ≤ 1) (hy₁ : y₁ ≤ y) (hy₂ : y ≤ y₂) (hy1 : y ≤ 1)
    (hna : sZg a ≤ y₁) (hnb : y₂ < sSp b) : |arcsin y * 180 / π - D| < e := by
  have hpi1 := pi_gt_d6; have hpi2 := pi_lt_d6; have ha0 : 0 ≤ a := by nlinarith
  have hma := meje a ha0 ha1; have hmb := meje b hb0 hb1; have hya : sin a ≤ y := by linarith [hma.2.1]
  have hyb : y < sin b := by linarith [hmb.1]
  have hym : -1 ≤ y := le_trans (neg_one_le_sin a) hya
  have h1 : a ≤ arcsin y :=
    (le_arcsin_iff_sin_le ⟨by linarith, by linarith⟩ ⟨hym, hy1⟩).2 hya
  have h2 : arcsin y < b := (arcsin_lt_iff_lt_sin ⟨hym, hy1⟩ ⟨by linarith, by linarith⟩).2 hyb; have hpi : 0 < π := pi_pos
  rw [abs_sub_lt_iff]; constructor
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ hpi]; nlinarith
  · rw [sub_lt_comm, lt_div_iff₀ hpi]; nlinarith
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
/-- Predpostavke orodij `sc_bound` in `meje` se dajo izpolniti (x = 1/2). Predpostavke `arcsin_stopinje` in
`arctan_stopinje` so izpolnjene ob vsaki uporabi spodaj (npr. pri kotu 35,26°). -/
example : |(1 / 2 : ℝ)| ≤ 1 ∧ (0 : ℝ) ≤ 1 / 2 ∧ (1 / 2 : ℝ) ≤ 1 := by norm_num [abs_of_pos]
/-- Predpostavke trditve `meje_stopinj` se dajo izpolniti (k = 35). -/
example : (0 : ℝ) ≤ 35 ∧ (35 : ℝ) * 3.141593 / 180 ≤ 1 := by norm_num
/-- Meje za √2.
pomozno -/
theorem sqrt2_meje : (1.41421356 : ℝ) < √2 ∧ √2 < 1.41421357 :=
  ⟨by rw [Real.lt_sqrt (by norm_num)]; norm_num, by rw [Real.sqrt_lt' (by norm_num)]; norm_num⟩
/-- Meje za √3.
pomozno -/
theorem sqrt3_meje : (1.73205080 : ℝ) < √3 ∧ √3 < 1.73205081 :=
  ⟨by rw [Real.lt_sqrt (by norm_num)]; norm_num, by rw [Real.sqrt_lt' (by norm_num)]; norm_num⟩
/-- Meje za sin 40° in cos 40°.
pomozno -/
theorem meje_40 : (0.64278726 : ℝ) < sin (40 * π / 180) ∧ sin (40 * π / 180) < 0.64278769 ∧
    (0.76604428 : ℝ) < cos (40 * π / 180) ∧ cos (40 * π / 180) < 0.76604467 := by
  obtain ⟨h1, h2, h3, h4⟩ := meje_stopinj 40 (by norm_num) (by norm_num)
  exact ⟨lt_of_lt_of_le (by norm_num [sSp]) h1, lt_of_le_of_lt h2 (by norm_num [sZg]),
    lt_of_lt_of_le (by norm_num [cSp]) h3, lt_of_le_of_lt h4 (by norm_num [cZg])⟩

/-! ## Telesa in vrtenine kot množice: prostornina je Lebesgueova mera -/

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
/-- Skalarni produkt v prostoru `Ravnina × ℝ`. -/
@[expose] noncomputable def sk (x y : Ravnina × ℝ) : ℝ := x.1 0 * y.1 0 + x.1 1 * y.1 1 + x.2 * y.2
/-- Ploščina paralelograma na vektorjih x, y: √(|x|²|y|² − (x·y)²) = |x||y| sin φ. -/
@[expose] noncomputable def parPl (x y : Ravnina × ℝ) : ℝ := √(sk x x * sk y y - sk x y ^ 2)
/-- Krožni izsek s polmerom s in središčnim kotom θ (v ravnini ℂ). -/
@[expose] def izsek (s θ : ℝ) : Set ℂ := {z | z ≠ 0 ∧ ‖z‖ < s ∧ Complex.arg z ∈ Ioo (-π) (-π + θ)}
/-- Ploščina plašča stožca: izsek s polmerom s, katerega lok s·θ je dolg 2πr, torej θ = 2πr/s. -/
@[expose] noncomputable def plStozca (r s : ℝ) : ℝ := (volume (izsek s (2 * π * r / s))).toReal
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
/-- Ploščina plašča stožca πrs.
pomozno -/
theorem pl_stozca {r s : ℝ} (hr : 0 < r) (hs : r ≤ s) : plStozca r s = π * r * s := by
  have s0 : 0 < s := hr.trans_le hs; have p := pi_pos
  rw [plStozca, pl_izseka _ _ s0.le (by rw [div_le_iff₀ s0]; nlinarith), ENNReal.toReal_ofReal (by positivity)]; field_simp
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
/-- Kvadrat dolžine vektorja v ravnini.
pomozno -/
theorem norm_kv (p : Ravnina) : ‖p‖ ^ 2 = p 0 ^ 2 + p 1 ^ 2 := by
  rw [EuclideanSpace.norm_eq, Real.sq_sqrt (by positivity)]; simp [Fin.sum_univ_two]
/-- Dolžina stranskega roba (tvorilke) poševne prizme od (b, 0) do (b + t, v). -/
@[expose] noncomputable def rob (t : Ravnina) (v : ℝ) : ℝ := √(sk (t, v) (t, v))
/-- Kot med stranskim robom (t, v) in osnovno ravnino: kot med robom in njegovo pravokotno projekcijo (t, 0). -/
@[expose] noncomputable def kotRob (t : Ravnina) (v : ℝ) : ℝ := arccos (sk (t, v) (t, 0) / (rob t v * rob t 0))
/-- Vrtenina: lik L leži v polravnini s koordinatama (h, ρ), h je lega na osi, ρ ≥ 0 razdalja od osi; telo sestavljajo točke prostora,
katerih višina in razdalja od osi sta v L (vsaka točka lika opiše krožnico). -/
@[expose] def vrtenina (L : Set (ℝ × ℝ)) : Set (Ravnina × ℝ) := {x | (x.2, ‖x.1‖) ∈ L}
/-- Trikotnik z oglišči A, B, C (težiščne koordinate). -/
@[expose] def trik (A B C : ℝ × ℝ) : Set (ℝ × ℝ) := {x | ∃ α β γ : ℝ, 0 ≤ α ∧ 0 ≤ β ∧ 0 ≤ γ ∧ α + β + γ = 1 ∧ x = α • A + β • B + γ • C}
/-- Pravokotni trapez z osnovnico a na osi, osnovnico b na razdalji r od osi in krakom r, pravokotnim na os (pri h = 0); sestavljajo ga
osi vzporedne daljice dolžine (1 − s)·a + s·b na razdalji s·r. -/
@[expose] def trapez (a b r : ℝ) : Set (ℝ × ℝ) := {x | ∃ s ∈ Icc (0:ℝ) 1, ∃ u ∈ Icc (0:ℝ) 1, x = (u * ((1 - s) * a + s * b), s * r)}
/-- Stranski rob s = √(‖t‖² + v²) z naklonom α: sin α = v/s, cos α = ‖t‖/s, 0 < α < 90° (t ≠ 0, poševno telo).
pomozno -/
theorem rob_kot {t : Ravnina} (ht : t ≠ 0) {v : ℝ} (hv : 0 < v) :
    rob t v ^ 2 = ‖t‖ ^ 2 + v ^ 2 ∧ 0 < rob t v ∧ sin (kotRob t v) = v / rob t v ∧
    cos (kotRob t v) = ‖t‖ / rob t v ∧ 0 < kotRob t v ∧ kotRob t v < π / 2 := by
  have n : 0 < ‖t‖ := norm_pos_iff.2 ht; have e : ∀ w, sk (t, w) (t, w) = ‖t‖ ^ 2 + w ^ 2 := fun w => by rw [norm_kv]; simp [sk]; ring
  have q : 0 < rob t v := by rw [rob, e]; positivity
  have h1 : rob t v ^ 2 = ‖t‖ ^ 2 + v ^ 2 := by rw [rob, e, Real.sq_sqrt (by positivity)]
  have h0 : rob t 0 = ‖t‖ := by rw [rob, e]; simp
  have a : kotRob t v = arccos (‖t‖ / rob t v) := by
    rw [kotRob, h0, show sk (t, v) (t, 0) = ‖t‖ ^ 2 by rw [norm_kv]; simp [sk]; ring]; congr 1; field_simp
  have l : ‖t‖ / rob t v < 1 := by rw [div_lt_one q]; nlinarith
  have l0 : 0 < ‖t‖ / rob t v := by positivity
  refine ⟨h1, q, ?_, by rw [a, cos_arccos (by linarith) l.le], by rw [a]; exact arccos_pos.2 l,
    by rw [a]; exact arccos_lt_pi_div_two.2 l0⟩
  rw [a, sin_arccos, show 1 - (‖t‖ / rob t v) ^ 2 = (v / rob t v) ^ 2 by field_simp; linarith, Real.sqrt_sq (by positivity)]
/-- Presek stožca z vrhom T na višini v je krog s polmerom r(v − h)/v.
pomozno -/
theorem presek_stozca {r v h : ℝ} (hr : 0 ≤ r) (T : Ravnina) (hv : 0 < v) (hh : h ∈ Icc 0 v) :
    presek (piramida (krog r) T v) h = Metric.closedBall ((h / v) • T) (r * (v - h) / v) := by
  have e : ∀ c : ℝ, 0 ≤ c → AffineMap.homothety T c '' krog r = Metric.closedBall ((1 - c) • T) (r * c) := by
    intro c hc
    have : ∀ b : Ravnina, AffineMap.homothety T c b = (1 - c) • T + c • b := by
      intro b; rw [AffineMap.homothety_apply, vsub_eq_sub, vadd_eq_add]; module
    rw [show (⇑(AffineMap.homothety T c) : Ravnina → Ravnina) = (fun x => (1 - c) • T + x) ∘ fun b => c • b from
      funext this, image_comp, image_smul, krog, smul_closedBall c 0 hr]
    simp [abs_of_nonneg hc, mul_comm c]
  rw [presek_piramide _ T hv hh, e _ (div_nonneg (by linarith [hh.2]) hv.le)]; congr 1
  · congr 1; field_simp; ring
  · ring
/-- Točke valja in stožca: razdalja od osi na višini h je največ r oziroma r(v − h)/v.
pomozno -/
theorem v_valju_stozcu {r v : ℝ} (hr : 0 ≤ r) (hv : 0 < v) (p : Ravnina) (h : ℝ) :
    ((p, h) ∈ prizma (krog r) 0 v ↔ h ∈ Icc 0 v ∧ ‖p‖ ≤ r) ∧
    ((p, h) ∈ piramida (krog r) 0 v ↔ h ∈ Icc 0 v ∧ ‖p‖ * v ≤ r * (v - h)) := by
  by_cases hh : h ∈ Icc 0 v
  · have a := congrArg (p ∈ ·) (presek_prizme (krog r) 0 hv hh); have b := congrArg (p ∈ ·) (presek_stozca hr 0 hv hh)
    simp only [presek, mem_ofPred_eq] at a b; rw [a, b]; simp [krog, hh.1, hh.2, le_div_iff₀ hv]
  · have k := presek_prazen (krog r) 0 hv hh; have a := congrArg (p ∈ ·) k.1; have b := congrArg (p ∈ ·) k.2
    simp only [presek, mem_ofPred_eq, mem_empty_iff_false] at a b; simp only [a, b, hh, false_and, and_self]
/-- Prostornina vrtenine lika med grafoma g ≤ f nad [a, b]: preseki so kolobarji, V = ∫ π(f² − g²).
pomozno -/
theorem vol_vrtenine {L : Set (ℝ × ℝ)} {a b : ℝ} (hab : a ≤ b) {f g : ℝ → ℝ} (hf : Continuous f) (hg : Continuous g)
    (h0 : ∀ h ∈ Icc a b, 0 ≤ g h ∧ g h ≤ f h)
    (hL : ∀ h ρ, 0 ≤ ρ → ((h, ρ) ∈ L ↔ h ∈ Icc a b ∧ g h ≤ ρ ∧ ρ ≤ f h)) : Vol (vrtenina L) = ∫ h in a..b, π * (f h ^ 2 - g h ^ 2) := by
  have e : vrtenina L = {x | a ≤ x.2} ∩ {x | x.2 ≤ b} ∩ {x | g x.2 ≤ ‖x.1‖} ∩ {x | ‖x.1‖ ≤ f x.2} := by
    ext x; simp only [vrtenina, mem_ofPred_eq, mem_inter_iff, hL _ _ (norm_nonneg x.1), mem_Icc]; tauto
  have m : MeasurableSet (vrtenina L) := by
    rw [e]
    exact (((isClosed_le (by fun_prop) (by fun_prop)).inter (isClosed_le (by fun_prop) (by fun_prop))).inter
      (isClosed_le (by fun_prop) (by fun_prop))).inter (isClosed_le (by fun_prop) (by fun_prop)) |>.measurableSet
  refine vol_presekov m hab _ (by fun_prop) (fun h hh => ?_) (fun h hh => ?_) (fun h hh => ?_)
  · obtain ⟨k1, k2⟩ := h0 h hh; exact mul_nonneg pi_pos.le (by nlinarith)
  · obtain ⟨k1, k2⟩ := h0 h hh
    have : presek (vrtenina L) h = Metric.closedBall 0 (f h) \ Metric.ball 0 (g h) := by
      ext p
      simp only [presek, vrtenina, mem_ofPred_eq, hL _ _ (norm_nonneg p), hh, true_and, mem_sdiff,
        mem_closedBall_zero_iff, mem_ball_zero_iff, not_lt]; tauto
    rw [this, measure_sdiff (Metric.ball_subset_closedBall.trans (Metric.closedBall_subset_closedBall k2))
      measurableSet_ball.nullMeasurableSet measure_ball_lt_top.ne, EuclideanSpace.volume_closedBall_fin_two,
      EuclideanSpace.volume_ball_fin_two, ← ENNReal.ofReal_pow (k1.trans k2), ← ENNReal.ofReal_pow k1,
      ← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_sub _ (by positivity)]
    congr 1; ring
  · refine eq_empty_of_forall_notMem fun p hp => hh ?_
    exact ((hL _ _ (norm_nonneg p)).1 hp).1
/-- Integral po dveh odsekih, na katerih je funkcija G oziroma H.
pomozno -/
theorem integral_dveh {F G H : ℝ → ℝ} (hF : Continuous F) {a m b : ℝ} (h1 : a ≤ m) (h2 : m ≤ b)
    (hG : ∀ x ∈ Icc a m, F x = G x) (hH : ∀ x ∈ Icc m b, F x = H x) : ∫ x in a..b, F x = (∫ x in a..m, G x) + ∫ x in m..b, H x := by
  rw [← intervalIntegral.integral_add_adjacent_intervals (hF.intervalIntegrable a m) (hF.intervalIntegrable m b)]
  congr 1 <;> refine intervalIntegral.integral_congr fun x hx => ?_
  · rw [uIcc_of_le h1] at hx; exact hG x hx
  · rw [uIcc_of_le h2] at hx; exact hH x hx
/-- Integrali presekov stožca z višino q in polmerom r, z vrhom desno, levo; valj.
pomozno -/
theorem integrali (r m : ℝ) {q : ℝ} (hq : 0 < q) : ∫ x in m..m + q, π * (r * (m + q - x) / q) ^ 2 = π * r ^ 2 * q / 3 ∧
    ∫ x in m..m + q, π * (r * (x - m) / q) ^ 2 = π * r ^ 2 * q / 3 := by
  have k := integral_pomanjsav (π * r ^ 2) q hq
  have k' : ∫ h in (0:ℝ)..q, π * (r * h / q) ^ 2 = π * r ^ 2 * q / 3 := by
    rw [← k]; have := intervalIntegral.integral_comp_sub_left (a := 0) (b := q) (fun h : ℝ => π * (r * h / q) ^ 2) q
    simp only [sub_self, sub_zero] at this; rw [← this]; congr 1; ext h; ring
  constructor
  · have := intervalIntegral.integral_comp_sub_left (a := m) (b := m + q) (fun h : ℝ => π * (r * h / q) ^ 2) (m + q)
    simp only [sub_self, add_sub_cancel_left] at this; rw [this, k']
  · have := intervalIntegral.integral_comp_sub_right (a := m) (b := m + q) (fun h : ℝ => π * (r * h / q) ^ 2) m
    simp only [sub_self, add_sub_cancel_left] at this; rw [this, k']
/-- Trikotnik z oglišči (0, 0), (p + q, 0) na osi in (p, r): meji ga os in premici skozi tretje oglišče.
pomozno -/
theorem v_trik {p q r : ℝ} (hpq : 0 < p + q) (hr : 0 < r) (h ρ : ℝ) :
    ((h, ρ) ∈ trik (0, 0) (p + q, 0) (p, r) ↔ 0 ≤ ρ ∧ ρ * p ≤ r * h ∧ ρ * q ≤ r * (p + q - h)) := by
  constructor
  · rintro ⟨α, β, γ, ha, hb, hc, hs, e⟩; simp at e; obtain ⟨rfl, rfl⟩ := e; refine ⟨by positivity, ?_, ?_⟩
    · nlinarith [mul_nonneg (mul_nonneg hr.le hb) hpq.le]
    · obtain rfl : α = 1 - β - γ := by linarith
      nlinarith [mul_nonneg (mul_nonneg hr.le ha) hpq.le]
  · rintro ⟨h1, h2, h3⟩
    refine ⟨1 - (h - ρ / r * p) / (p + q) - ρ / r, (h - ρ / r * p) / (p + q), ρ / r, ?_, ?_, by positivity, by ring, ?_⟩
    · rw [show 1 - (h - ρ / r * p) / (p + q) - ρ / r = (r * (p + q - h) - ρ * q) / (r * (p + q)) by field_simp; ring]
      exact div_nonneg (by linarith) (by positivity)
    · rw [show (h - ρ / r * p) / (p + q) = (r * h - ρ * p) / (r * (p + q)) by field_simp]
      exact div_nonneg (by linarith) (by positivity)
    · ext <;> simp <;> field_simp; ring
/-- Pravokotni trapez: 0 ≤ ρ ≤ r in 0 ≤ h ≤ dolžina daljice na razdalji ρ.
pomozno -/
theorem v_trapezu {a b r : ℝ} (ha : 0 < a) (hb : 0 < b) (hr : 0 < r) (h ρ : ℝ) :
    (h, ρ) ∈ trapez a b r ↔ 0 ≤ ρ ∧ ρ ≤ r ∧ 0 ≤ h ∧ h * r ≤ (r - ρ) * a + ρ * b := by
  constructor
  · rintro ⟨s, ⟨s0, s1⟩, u, ⟨u0, u1⟩, e⟩; obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
    have k : 0 ≤ (1 - s) * a + s * b := add_nonneg (mul_nonneg (by linarith) ha.le) (mul_nonneg s0 hb.le)
    refine ⟨by positivity, by nlinarith, mul_nonneg u0 k, ?_⟩; nlinarith [mul_le_mul_of_nonneg_right u1 (mul_nonneg k hr.le)]
  · rintro ⟨h1, h2, h3, h4⟩; have s0 : 0 ≤ ρ / r := by positivity
    have s1 : ρ / r ≤ 1 := (div_le_one hr).2 h2
    have k : 0 < (1 - ρ / r) * a + ρ / r * b := by
      rcases s1.eq_or_lt with e | e
      · rw [e]; linarith
      · exact add_pos_of_pos_of_nonneg (mul_pos (by linarith) ha) (by positivity)
    refine ⟨ρ / r, ⟨s0, s1⟩, h / ((1 - ρ / r) * a + ρ / r * b), ⟨by positivity, (div_le_one k).2 ?_⟩, ?_⟩
    · rw [show (1 - ρ / r) * a + ρ / r * b = ((r - ρ) * a + ρ * b) / r by field_simp, le_div_iff₀ hr]; exact h4
    · ext
      · exact (div_mul_cancel₀ _ k.ne').symm
      · exact (div_mul_cancel₀ _ hr.ne').symm
/-- Trikotnik, zavrten okoli stranice p + q (višina r z nožiščem med ogliščema): V = πr²p/3 + πr²q/3; okoli vzporednice skozi tretje
oglišče: V = πr²(p + q) − πr²(p + q)/3.
pomozno -/
theorem vol_trik {p q r : ℝ} (hp : 0 < p) (hq : 0 < q) (hr : 0 < r) :
    Vol (vrtenina (trik (0, 0) (p + q, 0) (p, r))) = π * r ^ 2 * p / 3 + π * r ^ 2 * q / 3 ∧
    Vol (vrtenina (trik (0, r) (p + q, r) (p, 0))) = π * r ^ 2 * (p + q) - (π * r ^ 2 * p / 3 + π * r ^ 2 * q / 3) := by
  set f : ℝ → ℝ := fun h => min (r * h / p) (r * (p + q - h) / q) with hf
  have c : Continuous f := by fun_prop
  have f1 : ∀ h ∈ Icc 0 p, f h = r * h / p := by
    intro h hh; refine min_eq_left ((div_le_div_iff₀ hp hq).2 ?_)
    nlinarith [mul_nonneg hr.le (mul_nonneg (sub_nonneg.2 hh.2) (add_pos hp hq).le)]
  have f2 : ∀ h ∈ Icc p (p + q), f h = r * (p + q - h) / q := by
    intro h hh; refine min_eq_right ((div_le_div_iff₀ hq hp).2 ?_)
    nlinarith [mul_nonneg hr.le (mul_nonneg (sub_nonneg.2 hh.1) (add_pos hp hq).le)]
  have f0 : ∀ h ∈ Icc 0 (p + q), 0 ≤ f h ∧ f h ≤ r := by
    intro h hh
    refine ⟨le_min (div_nonneg (mul_nonneg hr.le hh.1) hp.le)
      (div_nonneg (mul_nonneg hr.le (by linarith [hh.2])) hq.le), ?_⟩
    rcases le_total h p with k | k
    · exact (min_le_left _ _).trans ((div_le_iff₀ hp).2 (mul_le_mul_of_nonneg_left k hr.le))
    · exact (min_le_right _ _).trans ((div_le_iff₀ hq).2 (mul_le_mul_of_nonneg_left (by linarith) hr.le))
  have I : ∫ h in (0:ℝ)..(p + q), π * f h ^ 2 = π * r ^ 2 * p / 3 + π * r ^ 2 * q / 3 := by
    rw [integral_dveh (by fun_prop) hp.le (by linarith) (fun x hx => by rw [f1 x hx]) (fun x hx => by rw [f2 x hx]),
      (integrali r p hq).1]
    congr 1; have := (integrali r 0 hp).2; simpa using this
  constructor
  · rw [vol_vrtenine (by linarith) c continuous_const (g := fun _ => 0) (fun h hh => ⟨le_rfl, (f0 h hh).1⟩), ← I]
    · simp
    · intro h ρ h0; rw [v_trik (by linarith) hr, hf]; simp only [le_min_iff, le_div_iff₀ hp, le_div_iff₀ hq, mem_Icc]; constructor
      · rintro ⟨-, k1, k2⟩; exact ⟨⟨by nlinarith [mul_nonneg h0 hp.le], by nlinarith [mul_nonneg h0 hq.le]⟩, h0, k1, k2⟩
      · rintro ⟨-, -, k1, k2⟩; exact ⟨h0, k1, k2⟩
  · have z : ∀ h ρ, (h, ρ) ∈ trik (0, r) (p + q, r) (p, 0) ↔ (h, r - ρ) ∈ trik (0, 0) (p + q, 0) (p, r) := by
      intro h ρ
      constructor <;> rintro ⟨α, β, γ, ha, hb, hc, hs, e⟩ <;> refine ⟨α, β, γ, ha, hb, hc, hs, ?_⟩ <;>
        simp at e ⊢ <;> refine ⟨e.1, ?_⟩ <;> have : α = 1 - β - γ := (by linarith) <;> subst this <;> linarith [e.2]
    rw [vol_vrtenine (a := 0) (b := p + q) (by linarith) (f := fun _ => r) (g := fun h => r - f h) continuous_const
      (by fun_prop) (fun h hh => ⟨by linarith [(f0 h hh).2], by linarith [(f0 h hh).1]⟩)]
    · have J : ∫ h in (0:ℝ)..(p + q), π * (r - f h) ^ 2 = π * r ^ 2 * p / 3 + π * r ^ 2 * q / 3 := by
        have a := (integrali r 0 hp).1; rw [zero_add] at a
        rw [integral_dveh (by fun_prop) hp.le (by linarith) (G := fun x => π * (r * (p - x) / p) ^ 2)
          (H := fun x => π * (r * (x - p) / q) ^ 2) (fun x hx => by rw [f1 x hx]; field_simp)
          (fun x hx => by rw [f2 x hx]; field_simp; ring), a, (integrali r p hq).2]
      rw [← J, show (fun h => π * (r ^ 2 - (r - f h) ^ 2)) = fun h => π * r ^ 2 - π * (r - f h) ^ 2 by ext; ring,
        intervalIntegral.integral_sub (by simp) ((by fun_prop : Continuous _).intervalIntegrable _ _)]
      simp; ring
    · intro h ρ h0; rw [z, v_trik (by linarith) hr, sub_le_comm, hf]
      simp only [le_min_iff, le_div_iff₀ hp, le_div_iff₀ hq, mem_Icc, sub_nonneg]; constructor
      · rintro ⟨k, k1, k2⟩
        exact ⟨⟨by nlinarith [mul_nonneg (sub_nonneg.2 k) hp.le], by nlinarith [mul_nonneg (sub_nonneg.2 k) hq.le]⟩, ⟨k1, k2⟩, k⟩
      · rintro ⟨-, ⟨k1, k2⟩, k⟩; exact ⟨k, k1, k2⟩
/-- Pravokotni trapez okoli daljše osnovnice (b + q na osi, b vzporedna): valj in stožec. Okoli krajše osnovnice (b na osi, b + q
vzporedna): valj brez stožca.
pomozno -/
theorem vol_trapeza {b q r : ℝ} (hb : 0 < b) (hq : 0 < q) (hr : 0 < r) :
    Vol (vrtenina (trapez (b + q) b r)) = π * r ^ 2 * b + π * r ^ 2 * q / 3 ∧
    Vol (vrtenina (trapez b (b + q) r)) = π * r ^ 2 * (b + q) - π * r ^ 2 * q / 3 := by
  constructor
  · set f : ℝ → ℝ := fun h => min r (r * (b + q - h) / q) with hf
    have c : Continuous f := by fun_prop
    rw [vol_vrtenine (a := 0) (b := b + q) (by linarith) c continuous_const (g := fun _ => 0)
      (fun h hh => ⟨le_rfl, le_min hr.le (div_nonneg (mul_nonneg hr.le (by linarith [hh.2])) hq.le)⟩)]
    · rw [integral_dveh (G := fun _ => π * r ^ 2) (H := fun x => π * (r * (b + q - x) / q) ^ 2) (by fun_prop) hb.le
        (by linarith) (fun x hx => ?_) (fun x hx => ?_), (integrali r b hq).1]
      · simp; ring
      · rw [hf]; dsimp only; rw [min_eq_left ((le_div_iff₀ hq).2 (mul_le_mul_of_nonneg_left (by linarith [hx.2]) hr.le))]; ring
      · rw [hf]; dsimp only; rw [min_eq_right ((div_le_iff₀ hq).2 (mul_le_mul_of_nonneg_left (by linarith [hx.1]) hr.le))]; ring
    · intro h ρ h0; rw [v_trapezu (by linarith) hb hr, hf]; simp only [le_min_iff, le_div_iff₀ hq, mem_Icc]; constructor
      · rintro ⟨-, k1, k2, k3⟩; exact ⟨⟨k2, by nlinarith [mul_nonneg h0 hq.le]⟩, h0, k1, by nlinarith⟩
      · rintro ⟨⟨k1, k2⟩, -, k3, k4⟩; exact ⟨h0, k3, k1, by nlinarith⟩
  · set g : ℝ → ℝ := fun h => max 0 (r * (h - b) / q) with hg
    have c : Continuous g := by fun_prop
    rw [vol_vrtenine (a := 0) (b := b + q) (by linarith) (continuous_const (y := r)) c
      (fun h hh => ⟨le_max_left _ _, max_le hr.le ((div_le_iff₀ hq).2
        (mul_le_mul_of_nonneg_left (by linarith [hh.2]) hr.le))⟩)]
    · rw [integral_dveh (G := fun _ => π * r ^ 2) (H := fun x => π * r ^ 2 - π * (r * (x - b) / q) ^ 2) (by fun_prop) hb.le
        (by linarith) (fun x hx => ?_) (fun x hx => ?_), intervalIntegral.integral_sub (by simp)
        ((by fun_prop : Continuous _).intervalIntegrable _ _), (integrali r b hq).2]
      · simp; ring
      · rw [hg]; dsimp only; rw [max_eq_left ((div_le_iff₀ hq).2 (by nlinarith [mul_nonneg hr.le (sub_nonneg.2 hx.2)]))]; ring
      · rw [hg]; dsimp only; rw [max_eq_right (div_nonneg (mul_nonneg hr.le (by linarith [hx.1])) hq.le)]; ring
    · intro h ρ h0; rw [v_trapezu hb (by linarith) hr, hg]; simp only [max_le_iff, div_le_iff₀ hq, mem_Icc]; constructor
      · rintro ⟨-, k1, k2, k3⟩; exact ⟨⟨k2, by nlinarith [mul_nonneg (sub_nonneg.2 k1) hq.le]⟩, ⟨h0, by nlinarith⟩, k1⟩
      · rintro ⟨⟨k1, k2⟩, ⟨-, k4⟩, k3⟩; exact ⟨h0, k3, k1, by nlinarith⟩
/-- Razdalja točk v polravnini (h, ρ). -/
@[expose] noncomputable def razd2 (A B : ℝ × ℝ) : ℝ := √((A.1 - B.1) ^ 2 + (A.2 - B.2) ^ 2)
/-- Plašč stožca z vrhom (0, w) in osnovno krožnico polmera r na višini m: daljice od točk krožnice do vrha. -/
@[expose] def plasc (m w r : ℝ) : Set (Ravnina × ℝ) := {x | ∃ b : Ravnina, ‖b‖ = r ∧ x ∈ segment ℝ (b, m) (0, w)}
/-- Lik v osnovni ravnini z danimi koordinatami. -/
@[expose] def lik (L : Set (ℝ × ℝ)) : Set Ravnina := {x | (x 0, x 1) ∈ L}
/-- Daljica od (m, r) do točke (w, 0) na osi opiše plašč stožca, osi vzporedna daljica plašč valja, točka krožnico.
pomozno -/
theorem vrt_daljice {r : ℝ} (hr : 0 < r) (m w : ℝ) : vrtenina (segment ℝ (m, r) (w, 0)) = plasc m w r ∧
    vrtenina (segment ℝ (0, r) (m, r)) = {x | x.2 ∈ segment ℝ 0 m ∧ ‖x.1‖ = r} ∧ vrtenina {(m, r)} = {x | x.2 = m ∧ ‖x.1‖ = r} := by
  refine ⟨?_, ?_, by ext x; simp [vrtenina]⟩
  · ext ⟨p, h⟩; constructor
    · rintro ⟨a, b, ha, hb, hs, e⟩; simp at e; rcases ha.eq_or_lt with a0 | a0
      · subst a0; have p0 : p = 0 := norm_eq_zero.1 (by linarith [e.2])
        refine ⟨!₂[r, 0], ?_, 0, b, le_rfl, hb, hs, by simp [p0, ← e.1]⟩
        rw [EuclideanSpace.norm_eq]; simp [Fin.sum_univ_two, Real.sqrt_sq hr.le]
      · refine ⟨a⁻¹ • p, ?_, a, b, ha, hb, hs, by simp [smul_smul, a0.ne', ← e.1]⟩
        rw [norm_smul, ← e.2, norm_inv, Real.norm_of_nonneg ha]; field_simp
    · rintro ⟨c, hc, a, b, ha, hb, hs, e⟩; simp at e; refine ⟨a, b, ha, hb, hs, ?_⟩
      simp [← e.1, ← e.2, norm_smul, abs_of_nonneg ha, hc]
  · ext ⟨p, h⟩; constructor
    · rintro ⟨a, b, ha, hb, hs, e⟩; simp at e; exact ⟨⟨a, b, ha, hb, hs, by simpa using e.1⟩, by rw [← e.2, ← add_mul, hs, one_mul]⟩
    · rintro ⟨⟨a, b, ha, hb, hs, e⟩, k⟩; simp at e k; exact ⟨a, b, ha, hb, hs, by simp [e, k, ← add_mul, hs]⟩
/-- Trikotnik s stranico p + q in višino r nanjo je kompakten in ima ploščino (p + q)·r/2 (mera).
pomozno -/
theorem pl_trik {p q r : ℝ} (hp : 0 ≤ p) (hq : 0 ≤ q) (hpq : 0 < p + q) (hr : 0 < r) :
    IsCompact (lik (trik (0, 0) (p + q, 0) (p, r))) ∧ Pl (lik (trik (0, 0) (p + q, 0) (p, r))) = (p + q) * r / 2 := by
  set S := trik (0, 0) (p + q, 0) (p, r) with hS
  have e : S = {x | 0 ≤ x.2} ∩ {x | x.2 * p ≤ r * x.1} ∩ {x | x.2 * q ≤ r * (p + q - x.1)} := by
    ext ⟨h, ρ⟩; rw [hS, v_trik hpq hr]; simp only [mem_inter_iff, mem_ofPred_eq]; tauto
  have c : IsClosed S := by
    rw [e]
    exact ((isClosed_le (by fun_prop) (by fun_prop)).inter (isClosed_le (by fun_prop) (by fun_prop))).inter
      (isClosed_le (by fun_prop) (by fun_prop))
  have b : ∀ h ρ, (h, ρ) ∈ S → h ∈ Icc 0 (p + q) ∧ ρ ∈ Icc 0 r := by
    intro h ρ k; obtain ⟨h1, h2, h3⟩ := (v_trik hpq hr h ρ).1 k; refine ⟨⟨?_, ?_⟩, h1, ?_⟩
    · exact nonneg_of_mul_nonneg_right ((mul_nonneg h1 hp).trans h2) hr
    · linarith [nonneg_of_mul_nonneg_right ((mul_nonneg h1 hq).trans h3) hr]
    · exact le_of_mul_le_mul_right (by nlinarith) hpq
  have m : MeasurePreserving (fun x : Ravnina => (x 0, x 1)) volume volume :=
    (volume_preserving_finTwoArrow ℝ).comp (PiLp.volume_preserving_ofLp (Fin 2))
  constructor
  · refine Metric.isCompact_of_isClosed_isBounded (c.preimage (f := fun x : Ravnina => (x 0, x 1)) (by fun_prop))
      ((Metric.isBounded_closedBall (x := 0) (r := p + q + r)).subset fun x hx => ?_)
    obtain ⟨⟨h1, h2⟩, h3, h4⟩ := b _ _ hx; rw [mem_closedBall_zero_iff]; refine (abs_le_of_sq_le_sq ?_ (by linarith) |> abs_le.1).2
    rw [EuclideanSpace.norm_eq, Real.sq_sqrt (by positivity)]; simp [Fin.sum_univ_two]; nlinarith
  · have s : ∀ ρ, volume ((fun h : ℝ => (h, ρ)) ⁻¹' S) = (Icc 0 r).indicator (fun ρ => ENNReal.ofReal ((p + q) * (1 - ρ / r))) ρ := by
      intro ρ; by_cases hρ : ρ ∈ Icc 0 r
      · rw [indicator_of_mem hρ, show (fun h : ℝ => (h, ρ)) ⁻¹' S = Icc (ρ * p / r) (p + q - ρ * q / r) from ?_, Real.volume_Icc]
        · congr 1; field_simp; ring
        · ext h; rw [mem_preimage, v_trik hpq hr, mem_Icc, div_le_iff₀ hr, le_sub_comm, div_le_iff₀ hr]; constructor
          · rintro ⟨-, k1, k2⟩; exact ⟨by linarith, by linarith⟩
          · rintro ⟨k1, k2⟩; exact ⟨hρ.1, by linarith, by linarith⟩
      · rw [indicator_of_notMem hρ, show (fun h : ℝ => (h, ρ)) ⁻¹' S = ∅ from
          eq_empty_of_forall_notMem fun h k => hρ (b h ρ k).2, measure_empty]
    have n : ∀ ρ ∈ Icc 0 r, 0 ≤ (p + q) * (1 - ρ / r) := fun ρ hρ =>
      mul_nonneg hpq.le (sub_nonneg.2 ((div_le_one hr).2 hρ.2))
    have i : Continuous fun ρ : ℝ => (p + q) * (1 - ρ / r) := by fun_prop
    change (volume ((fun x : Ravnina => (x 0, x 1)) ⁻¹' S)).toReal = _
    rw [m.measure_preimage c.measurableSet.nullMeasurableSet, Measure.volume_eq_prod,
      Measure.prod_apply_symm c.measurableSet, lintegral_congr s, lintegral_indicator measurableSet_Icc,
      ← ofReal_integral_eq_lintegral_ofReal i.integrableOn_Icc
        ((ae_restrict_iff' measurableSet_Icc).2 (Filter.Eventually.of_forall n)),
      ENNReal.toReal_ofReal (setIntegral_nonneg measurableSet_Icc n), integral_Icc_eq_integral_Ioc,
      ← intervalIntegral.integral_of_le hr.le, intervalIntegral.integral_const_mul, intervalIntegral.integral_sub (by simp) (by simp)]
    simp; field_simp; ring
end Telesa

/-! ## Razlaga 1, 2: Cavalierijevo načelo -/

/-- Razlaga 2, Povzetek, Ustno vprašanje 1 (Cavalierijevo načelo v modelu presekov): telesi z enako
ploščino presekov na vsaki višini h ∈ [0, v] imata enako prostornino ∫₀ᵛ A(h) dh.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#cavalieri
besedilo: »Cavalierijevo načelo:** telesi z enako ploščino prerezov na vsaki višini imata enako prostornino.« -/
theorem cavalieri (A₁ A₂ : ℝ → ℝ) (v : ℝ) (hv : 0 ≤ v) (h : ∀ x ∈ Set.Icc 0 v, A₁ x = A₂ x) :
    ∫ x in (0:ℝ)..v, A₁ x = ∫ x in (0:ℝ)..v, A₂ x := by
  apply intervalIntegral.integral_congr; intro x hx; rw [Set.uIcc_of_le hv] at hx; exact h x hx
/-- Predpostavke trditve `cavalieri` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0:ℝ) ≤ 1 ∧ ∀ x ∈ Set.Icc (0:ℝ) 1, (fun _ => (1:ℝ)) x = (fun _ => (1:ℝ)) x :=
    ⟨zero_le_one, fun _ _ => rfl⟩
  cavalieri (hv := w.1) (h := w.2)
/-- Razlaga 2, Povzetek: prerezi poševne (in pokončne) prizme ali valja so skladni z osnovno ploskvijo
(A(h) = O), zato V = ∫₀ᵛ O dh = O·v.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#prizma-v
besedilo: »Zato za poševno prizmo in poševni valj velja ista formula kot za pokončna: $$V = O\,v$$« -/
theorem prizma_V (O v : ℝ) : ∫ _ in (0:ℝ)..v, O = O * v := by simp; ring
/-- Razlaga 2, Povzetek: pri poševni piramidi ali stožcu je prerez na višini h osnovna ploskev, pomanjšana
v razmerju (v − h)/v, zato V = ∫₀ᵛ O((v − h)/v)² dh = O·v/3 (enako kot pri pokončni).
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#piramida-v
besedilo: »Zato za poševno piramido in poševni stožec, pri katerih vrh ne leži nad središčem osnovne ploskve, velja $V = \frac{O\,v}{3}$.« -/
theorem piramida_V (O v : ℝ) (hv : 0 < v) : ∫ h in (0:ℝ)..v, O * ((v - h) / v) ^ 2 = O * v / 3 := by
  have hF : ∀ x ∈ Set.uIcc (0:ℝ) v, HasDerivAt (fun h : ℝ => -(O * (v - h) ^ 3 / (3 * v ^ 2)))
      (O * ((v - x) / v) ^ 2) x := by
    intro x _
    have h1 : HasDerivAt (fun h : ℝ => (v - h) ^ 3) (3 * (v - x) ^ 2 * (-1)) x := by
      have h := (hasDerivAt_pow 3 (v - x)).comp x ((hasDerivAt_const x v).sub (hasDerivAt_id x))
      simp only [Function.comp_def, Nat.cast_ofNat] at h; convert h using 1; simp
    convert (h1.const_mul (O / (3 * v ^ 2))).neg using 1
    · ext h; simp only [Pi.neg_apply]; ring
    · field_simp
  have hc : Continuous (fun h : ℝ => O * ((v - h) / v) ^ 2) := by fun_prop
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF (hc.intervalIntegrable 0 v)]; field_simp; ring
example := have w : (0:ℝ) < 1 := one_pos; piramida_V (hv := w)
/-- Povzetek, poševna piramida in stožec: V = O·v/3 za vsako (zaprto in omejeno) osnovno ploskev B in vrh T kjerkoli na višini v.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#povzetek-piramida
besedilo: »$$V = \frac{O\,v}{3}$$« -/
theorem povzetek_piramida (B : Set Ravnina) (hB : IsCompact B) (T : Ravnina) (v : ℝ) (hv : 0 < v) :
    Vol (piramida B T v) = Pl B * v / 3 := vol_piramide hB T hv
example := povzetek_piramida (krog 1) (krog_komp 1) (!₂[5, 0]) 3 (by norm_num)
/-- Ponovitev, prizma in valj: premik t zgornje ploskve je poljuben (t = 0 pokončna).
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#ponovitev-prizma
besedilo: »prizma in valj: $V = O\,v$ (na pamet)« -/
theorem ponovitev_prizma (B : Set Ravnina) (hB : IsCompact B) (t : Ravnina) (v : ℝ) (hv : 0 < v) :
    Vol (prizma B t v) = Pl B * v := vol_prizme hB t hv
example := ponovitev_prizma (krog 1) (krog_komp 1) (!₂[5, 0]) 3 (by norm_num)
/-- Ponovitev, piramida in stožec z osnovno ploskvijo B; pri krogu V = πr²v/3.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#ponovitev-piramida
besedilo: »piramida in stožec: $V = \dfrac{O\,v}{3}$ (na pamet)« -/
theorem ponovitev_piramida (B : Set Ravnina) (hB : IsCompact B) (T : Ravnina) (v r : ℝ) (hv : 0 < v) (hr : 0 ≤ r) :
    Vol (piramida B T v) = Pl B * v / 3 ∧ Vol (piramida (krog r) T v) = π * r ^ 2 * v / 3 :=
  ⟨vol_piramide hB T hv, by rw [vol_piramide (krog_komp r) T hv, pl_krog hr]⟩
example := ponovitev_piramida (krog 1) (krog_komp 1) (!₂[5, 0]) 3 2 (by norm_num) (by norm_num)
/-- Ustno vprašanje 1: Cavalierijevo načelo za merljivi telesi K, L (Lebesgueova mera) in prizma: preseki poševne prizme so vzporedno
premaknjena (skladna) osnovna ploskev, zato ima vsak ploščino O in je V = O·v kot pri pokončni.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#ustno-cavalieri
besedilo: »Če dve telesi ležita med dvema vzporednima ravninama in ju vsaka vzporedna ravnina med njima seka v likih z enako ploščino, imata telesi enako prostornino. Poševno prizmo primerjamo s pokončno prizmo z enako osnovno ploskvijo in enako višino. Prerezi obeh prizem, vzporedni z osnovno ploskvijo, so skladni z osnovno ploskvijo, zato imajo enako ploščino. Poševna prizma ima torej enako prostornino kot pokončna, $V = O\,v$, kjer je $v$ razdalja med ravninama osnovnih ploskev.« -/
theorem ustno_cavalieri (K L : Set (Ravnina × ℝ)) (hK : MeasurableSet K) (hL : MeasurableSet L)
    (h : ∀ x, MeasureTheory.volume (presek K x) = MeasureTheory.volume (presek L x)) (B : Set Ravnina)
    (hB : IsCompact B) (t : Ravnina) (v : ℝ) (hv : 0 < v) : MeasureTheory.volume K = MeasureTheory.volume L ∧
    (∀ x ∈ Set.Icc 0 v, presek (prizma B t v) x = (fun b => b + (x / v) • t) '' B ∧ Pl (presek (prizma B t v) x) = Pl B) ∧
    Vol (prizma B t v) = Vol (prizma B 0 v) ∧ Vol (prizma B t v) = Pl B * v := by
  refine ⟨cavalieri_mera K L hK hL h, fun x hx => ⟨presek_prizme B t hv hx, ?_⟩, ?_, vol_prizme hB t hv⟩
  · rw [Pl, (ploscina_preseka hB t hv hx).1]; exact ENNReal.toReal_ofReal ENNReal.toReal_nonneg
  · rw [vol_prizme hB t hv, vol_prizme hB 0 hv]
/-- Pokončni in poševni valj (premik (5, 0)) z višino 3 imata na vsaki višini enako ploščino preseka.
pomozno -/
theorem valja_preseki (x : ℝ) : MeasureTheory.volume (presek (prizma (krog 1) 0 3) x) =
    MeasureTheory.volume (presek (prizma (krog 1) (!₂[5, 0]) 3) x) := by
  by_cases hx : x ∈ Set.Icc (0:ℝ) 3
  · rw [(ploscina_preseka (krog_komp 1) 0 (by norm_num) hx).1, (ploscina_preseka (krog_komp 1) (!₂[5, 0]) (by norm_num) hx).1]
  · rw [(presek_prazen (krog 1) 0 (by norm_num) hx).1, (presek_prazen (krog 1) (!₂[5, 0]) (by norm_num) hx).1]
example := (ustno_cavalieri (prizma (krog 1) 0 3) (prizma (krog 1) (!₂[5, 0]) 3) ((telo_merljivo (krog_komp 1) 0 3).1)
  ((telo_merljivo (krog_komp 1) (!₂[5, 0]) 3).1) valja_preseki (krog 1) (krog_komp 1) (!₂[5, 0]) 3 (by norm_num)).2.1 1 (by norm_num)

/-- Razlaga 1 (tabela), premisli: kup 16 palačink debeline 0,5 cm ima višino 8 cm in ploščino π·10² = 100π;
prerezi pokončnega, nagnjenega in cik-cak kupa imajo isto ploščino 100π na vsaki višini, zato vsi
∫₀⁸ 100π = 800π, ne glede na dolžino stranskega roba.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#palacinke
besedilo: »$V = 100\pi \cdot 8 = 800\pi \approx 2513\,\mathrm{cm^3}$, enako kot pri pokončnem kupu (Cavalierijevo načelo).« -/
theorem palacinke (A : ℝ → ℝ) (hA : ∀ x ∈ Set.Icc (0:ℝ) 8, A x = 100 * π) :
    (16 : ℝ) * 0.5 = 8 ∧ π * 10 ^ 2 = 100 * π ∧ ∫ x in (0:ℝ)..8, A x = 800 * π := by
  refine ⟨by norm_num, by ring, ?_⟩; rw [cavalieri A (fun _ => 100 * π) 8 (by norm_num) hA, prizma_V]; ring
example := have w : ∀ x ∈ Set.Icc (0:ℝ) 8, (fun _ => 100 * π) x = 100 * π := fun _ _ => rfl; palacinke (hA := w)

/-! ## Razlaga 3: višina ni stranski rob -/

/-- Razlaga 3, Povzetek, Ponovitev: stranski rob XK z nožiščem N (pravi kot pri N) in kotom α = ∠ N X K
med robom in osnovno ploskvijo: višina v = KN = s·sin α ≤ s.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#visina
besedilo: »Višina** je razdalja med ravninama osnovnih ploskev, ne stranski rob: $v = s\sin\alpha$.« -/
theorem visina {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P]
    [NormedAddTorsor V P] {X N K : P} (h : ∠ K N X = π / 2) (_hX : X ≠ N) (_hK : K ≠ N) :
    dist K N = dist K X * sin (∠ N X K) ∧ dist K N ≤ dist K X := by
  have e := sin_angle_mul_dist_of_angle_eq_pi_div_two h; refine ⟨by rw [mul_comm]; exact e.symm, ?_⟩
  rw [← e]; exact mul_le_of_le_one_left dist_nonneg (sin_le_one _)
/-- Predpostavke trditve `visina` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : ∠ (!₂[(0:ℝ), 1] : EuclideanSpace ℝ (Fin 2)) !₂[0, 0] !₂[1, 0] = π / 2 ∧ (!₂[(1:ℝ), 0] : EuclideanSpace ℝ (Fin 2)) ≠ !₂[0, 0] ∧ (!₂[(0:ℝ), 1] : EuclideanSpace ℝ (Fin 2)) ≠ !₂[0, 0] := by
    refine ⟨?_, ?_, ?_⟩
    · rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]
      simp [EuclideanSpace.inner_eq_star_dotProduct, Fin.sum_univ_two, dotProduct]
    · intro h; have := congrFun (congrArg (⇑) h) 0; simp at this
    · intro h; have := congrFun (congrArg (⇑) h) 1; simp at this
  visina (h := w.1) (_hX := w.2.1) (_hK := w.2.2)
/-- Razlaga 3: poševno telo s stranskim robom (t, v), t ≠ 0, dolžine s; α je kot med robom in njegovo projekcijo na osnovno ravnino.
Višina je v = s·sin α.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#visina-formula
besedilo: »$$v = s\sin\alpha$$« -/
theorem visina_formula (t : Ravnina) (ht : t ≠ 0) (v : ℝ) (hv : 0 < v) : v = rob t v * sin (kotRob t v) := by
  obtain ⟨-, h1, h2, -⟩ := rob_kot ht hv; rw [h2]; field_simp
/-- Zamik (a, 0) z a ≠ 0 ni nič in ima dolžino |a|.
pomozno -/
theorem zamik {a : ℝ} (ha : 0 < a) : (!₂[a, 0] : Ravnina) ≠ 0 ∧ ‖(!₂[a, 0] : Ravnina)‖ = a := by
  have n : ‖(!₂[a, 0] : Ravnina)‖ = a := by rw [EuclideanSpace.norm_eq]; simp [Fin.sum_univ_two, Real.sqrt_sq ha.le]
  exact ⟨fun h => by rw [h, norm_zero] at n; linarith, n⟩
example := visina_formula (!₂[6, 0]) ((zamik (by norm_num)).1) 8 (by norm_num)
/-- Ponovitev, višina poševnega telesa: v = s·sin α za naklon 0 < α < 90°.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#ponovitev-visina
besedilo: »višina poševnega telesa: $v = s\sin\alpha$ ($s$ stranski rob, $\alpha$ njegov kot z osnovno ploskvijo) (na pamet)« -/
theorem ponovitev_visina (t : Ravnina) (ht : t ≠ 0) (v : ℝ) (hv : 0 < v) :
    v = rob t v * sin (kotRob t v) ∧ rob t v ^ 2 = ‖t‖ ^ 2 + v ^ 2 ∧ 0 < kotRob t v ∧ kotRob t v < π / 2 :=
  ⟨visina_formula t ht v hv, (rob_kot ht hv).1, (rob_kot ht hv).2.2.2.2⟩
example := ponovitev_visina (!₂[6, 0]) ((zamik (by norm_num)).1) 8 (by norm_num)
/-- Postopek 5: prostornina poševne prizme iz stranskega roba in naklona, V = O·(s·sin α).
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#postopek-visina
besedilo: »Pri poševnem telesu izračunaj višino $v = s\sin\alpha$ in jo vstavi v $V$.« -/
theorem postopek_visina (B : Set Ravnina) (hB : IsCompact B) (t : Ravnina) (ht : t ≠ 0) (v : ℝ) (hv : 0 < v) :
    v = rob t v * sin (kotRob t v) ∧ Vol (prizma B t v) = Pl B * (rob t v * sin (kotRob t v)) := by
  rw [← visina_formula t ht v hv]; exact ⟨rfl, vol_prizme hB t hv⟩
example := postopek_visina (krog 1) (krog_komp 1) (!₂[6, 0]) ((zamik (by norm_num)).1) 8 (by norm_num)
/-- Pazi: stranski rob s ni višina, pri poševnem telesu je v = s·sin α < s.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#rob-ni-visina
besedilo: »Stranski rob ni višina: $v = s\sin\alpha$.« -/
theorem rob_ni_visina (t : Ravnina) (ht : t ≠ 0) (v : ℝ) (hv : 0 < v) : v = rob t v * sin (kotRob t v) ∧ v < rob t v := by
  have n := norm_pos_iff.2 ht; exact ⟨visina_formula t ht v hv, by nlinarith [(rob_kot ht hv).1, (rob_kot ht hv).2.1]⟩
example := rob_ni_visina (!₂[6, 0]) ((zamik (by norm_num)).1) 8 (by norm_num)
/-- Preveri se (2): pri enaki višini v je rob poševne prizme (t ≠ 0) daljši od roba pokončne (t = 0, dolžina v): s = v/sin α.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#kviz-rob
besedilo: »Stranska roba nista enaka: pri enaki višini je rob poševne prizme daljši, $s = \frac{v}{\sin\alpha}$.« -/
theorem kviz_rob (t : Ravnina) (ht : t ≠ 0) (v : ℝ) (hv : 0 < v) :
    rob 0 v = v ∧ rob 0 v < rob t v ∧ rob t v = v / sin (kotRob t v) := by
  have e : rob 0 v = v := by simp [rob, sk, Real.sqrt_mul_self hv.le]
  obtain ⟨-, h1, h2, -⟩ := rob_kot ht hv; exact ⟨e, by rw [e]; exact (rob_ni_visina t ht v hv).2, by rw [h2]; field_simp⟩
example := kviz_rob (!₂[6, 0]) ((zamik (by norm_num)).1) 8 (by norm_num)
/-- Preveri se (2), razlaga: telo med višinama 0 in v, ki ima na vsaki višini prerez s ploščino O, ima prostornino O·v.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#kviz-cavalieri
besedilo: »Cavalierijevo načelo: enaki prerezi na vsaki višini pomenijo enako prostornino, $V = O\,v$.« -/
theorem kviz_cavalieri (K : Set (Ravnina × ℝ)) (hK : MeasurableSet K) (O v : ℝ) (hO : 0 ≤ O) (hv : 0 ≤ v)
    (h1 : ∀ h ∈ Set.Icc 0 v, MeasureTheory.volume (presek K h) = ENNReal.ofReal O)
    (h0 : ∀ h, h ∉ Set.Icc 0 v → presek K h = ∅) : Vol K = O * v := by
  rw [vol_presekov hK hv (fun _ => O) continuous_const (fun _ _ => hO) h1 h0]; simp; ring
example := kviz_cavalieri (prizma (krog 1) 0 3) ((telo_merljivo (krog_komp 1) 0 3).1) (Pl (krog 1)) 3 ENNReal.toReal_nonneg
  (by norm_num) (fun h hh => (ploscina_preseka (krog_komp 1) 0 (by norm_num) hh).1)
  (fun h hh => (presek_prazen (krog 1) 0 (by norm_num) hh).1)

/-- Preveri se (2): pri enaki višini v in kotu 0 < α < 90° je stranski rob s = v/sin α daljši od v.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#rob-daljsi
besedilo: »Pri poševni je stranski rob $s$ daljši od $v$.« -/
theorem rob_daljsi (v α : ℝ) (hv : 0 < v) (h0 : 0 < α) (h1 : α < π / 2) : v < v / sin α := by
  have hs : 0 < sin α := sin_pos_of_pos_of_lt_pi h0 (by linarith [pi_pos])
  have hs1 : sin α < 1 := by rw [← sin_pi_div_two]; exact sin_lt_sin_of_lt_of_le_pi_div_two (by linarith) le_rfl h1
  rw [lt_div_iff₀ hs]; nlinarith
example := have w : (0:ℝ) < 5 ∧ (0:ℝ) < π / 6 ∧ π / 6 < π / 2 := ⟨by norm_num, by positivity, by linarith [pi_pos]⟩; rob_daljsi (hv := w.1) (h0 := w.2.1) (h1 := w.2.2)
/-- Ustno vprašanje 3 (ena stranska ploskev): če je stranska ploskev nagnjena proti osnovni za kot β, je
višina prizme v = h·sin β ≤ h (h višina paralelograma na rob e), zato e·v ≤ e·h; enakost pri sin β = 1.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#stranska-ploskev
besedilo: »zato je $h \ge v$; enakost velja le, če je stranska ploskev pravokotna na osnovno ploskev.« -/
theorem stranska_ploskev (e h β : ℝ) (he : 0 < e) (hh : 0 < h) :
    e * (h * sin β) ≤ e * h ∧ (e * (h * sin β) = e * h ↔ sin β = 1) := by
  refine ⟨mul_le_mul_of_nonneg_left (mul_le_of_le_one_right hh.le (sin_le_one β)) he.le, ?_⟩; constructor
  · intro h1; have : h * sin β = h * 1 := by nlinarith [mul_pos he hh]
    exact mul_left_cancel₀ hh.ne' this
  · intro h1; rw [h1, mul_one]
example := have w : (0:ℝ) < 1 := one_pos; stranska_ploskev (he := w) (hh := w)

/-- Površina prizme z mnogokotno osnovno ploskvijo (oglišča A) in stranskim robom (t, v): dve osnovni ploskvi in stranski paralelogrami.
Pomen površine ima, kadar so A oglišča konveksnega mnogokotnika v vrstnem redu po obodu. -/
@[expose] noncomputable def povPrizme {n : ℕ} [NeZero n] (A : Fin n → Ravnina) (t : Ravnina) (v : ℝ) : ℝ :=
  2 * Pl (convexHull ℝ (Set.range A)) + ∑ i, parPl (A (i + 1) - A i, 0) (t, v)
/-- Ustno vprašanje 3: poševna prizma (t ≠ 0) ima večjo površino kot pokončna z isto osnovno ploskvijo in višino. Vsaka stranska ploskev
je vsaj e·v; ker osnovna ploskev nima vseh robov vzporednih (robova i in j nista), ena ni pravokotna na osnovno ravnino.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#posevna-vecja
besedilo: »zato ima poševna prizma večjo površino.« -/
theorem posevna_vecja {n : ℕ} [NeZero n] (A : Fin n → Ravnina) (t : Ravnina) (ht : t ≠ 0) (v : ℝ) (hv : 0 < v) (i j : Fin n)
    (hij : (A (i + 1) - A i) 0 * (A (j + 1) - A j) 1 ≠ (A (i + 1) - A i) 1 * (A (j + 1) - A j) 0) :
    (∀ k, parPl (A (k + 1) - A k, 0) (0, v) = ‖A (k + 1) - A k‖ * v) ∧ povPrizme A 0 v < povPrizme A t v := by
  have g : ∀ e w : Ravnina, parPl (e, 0) (w, v) = √((‖e‖ * v) ^ 2 + (e 0 * w 1 - e 1 * w 0) ^ 2) := by
    intro e w; rw [parPl, mul_pow, norm_kv]; congr 1; simp [sk]; ring
  have g0 : ∀ e : Ravnina, parPl (e, 0) (0, v) = ‖e‖ * v := by intro e; rw [g]; simp [Real.sqrt_sq (mul_nonneg (norm_nonneg e) hv.le)]
  refine ⟨fun k => g0 _, add_lt_add_right (Finset.sum_lt_sum (fun k _ => ?_) ?_) _⟩
  · rw [g0, g]; exact Real.le_sqrt_of_sq_le (by nlinarith [sq_nonneg ((A (k + 1) - A k) 0 * t 1 - (A (k + 1) - A k) 1 * t 0)])
  · by_contra c
    push Not at c
    have z : ∀ k, (A (k + 1) - A k) 0 * t 1 - (A (k + 1) - A k) 1 * t 0 = 0 := by
      intro k; have := c k (Finset.mem_univ k); rw [g0, g] at this; have h2 := (Real.sqrt_le_left (by positivity)).1 this
      exact pow_eq_zero_iff (n := 2) (by norm_num) |>.1 (le_antisymm (by linarith) (sq_nonneg _))
    have zi := z i; have zj := z j
    set a := A (i + 1) - A i
    set b := A (j + 1) - A j
    have d : a 0 * b 1 - a 1 * b 0 ≠ 0 := sub_ne_zero.2 hij; refine ht (norm_eq_zero.1 (pow_eq_zero_iff (n := 2) (by norm_num) |>.1 ?_))
    have t0 : t 0 = 0 := mul_left_cancel₀ d (by linear_combination b 0 * zi - a 0 * zj)
    have t1 : t 1 = 0 := mul_left_cancel₀ d (by linear_combination b 1 * zi - a 1 * zj); rw [norm_kv, t0, t1]; norm_num
example := posevna_vecja (![!₂[0, 0], !₂[4, 0], !₂[0, 3]]) (!₂[6, 0]) ((zamik (by norm_num)).1) 8 (by norm_num) 0 1
  (by simp)

/-! ## Razlaga 4: vrtenine (računi) -/

/-- Tabela vrtenin: pravokotnik v × r okoli stranice v.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#vrtenina-valj
besedilo: »| pravokotnik okoli stranice | valj |« -/
theorem vrtenina_valj (r v : ℝ) (hr : 0 < r) (hv : 0 < v) : vrtenina (Set.Icc 0 v ×ˢ Set.Icc 0 r) = prizma (krog r) 0 v := by
  ext ⟨p, h⟩; rw [(v_valju_stozcu hr.le hv p h).1]; simp [vrtenina, and_assoc]
example := vrtenina_valj 2 4 (by norm_num) (by norm_num)
/-- Tabela vrtenin: pravokotni trikotnik s katetama v (na osi) in r.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#vrtenina-stozec
besedilo: »| pravokotni trikotnik okoli katete | stožec |« -/
theorem vrtenina_stozec (r v : ℝ) (hr : 0 < r) (hv : 0 < v) : vrtenina (trik (0, 0) (v, 0) (0, r)) = piramida (krog r) 0 v := by
  ext ⟨p, h⟩; have k := v_trik (p := 0) (q := v) (by linarith) hr h ‖p‖; rw [zero_add] at k; rw [(v_valju_stozcu hr.le hv p h).2]
  change (h, ‖p‖) ∈ trik (0, 0) (v, 0) (0, r) ↔ _; rw [k, mul_zero, Set.mem_Icc]; constructor
  · rintro ⟨h1, h2, h3⟩
    exact ⟨⟨nonneg_of_mul_nonneg_right h2 hr, by linarith [nonneg_of_mul_nonneg_right ((mul_nonneg h1 hv.le).trans h3) hr]⟩, h3⟩
  · rintro ⟨⟨h1, h2⟩, h3⟩; exact ⟨norm_nonneg p, mul_nonneg hr.le h1, h3⟩
example := vrtenina_stozec 3 12 (by norm_num) (by norm_num)
/-- Tabela vrtenin: trikotnik okoli stranice p + q, višina r nanjo jo deli na p in q (pri pravokotnem trikotniku in hipotenuzi je r² =
pq). Nastaneta stožca z višinama p in q nad skupnim krogom polmera r.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#vrtenina-dvojni
besedilo: »| pravokotni trikotnik okoli hipotenuze | dvojni stožec |« -/
theorem vrtenina_dvojni (p q r : ℝ) (hp : 0 < p) (hq : 0 < q) (hr : 0 < r) : vrtenina (trik (0, 0) (p + q, 0) (p, r)) =
      {x | (x.1, p - x.2) ∈ piramida (krog r) 0 p} ∪ {x | (x.1, x.2 - p) ∈ piramida (krog r) 0 q} := by
  ext ⟨y, h⟩; have n := norm_nonneg y
  simp only [Set.mem_union, Set.mem_ofPred_eq, (v_valju_stozcu hr.le hp y _).2, (v_valju_stozcu hr.le hq y _).2, Set.mem_Icc]
  change (h, ‖y‖) ∈ trik (0, 0) (p + q, 0) (p, r) ↔ _; rw [v_trik (by linarith) hr]; constructor
  · rintro ⟨-, h1, h2⟩; have a := nonneg_of_mul_nonneg_right ((mul_nonneg n hp.le).trans h1) hr
    have b := nonneg_of_mul_nonneg_right ((mul_nonneg n hq.le).trans h2) hr; rcases le_total h p with c | c
    · exact Or.inl ⟨⟨by linarith, by linarith⟩, by linarith⟩
    · exact Or.inr ⟨⟨by linarith, by linarith⟩, by linarith⟩
  · rintro (⟨⟨h1, h2⟩, h3⟩ | ⟨⟨h1, h2⟩, h3⟩)
    · have k : ‖y‖ ≤ r := le_of_mul_le_mul_right (by nlinarith) hp; exact ⟨n, by linarith, by nlinarith⟩
    · have k : ‖y‖ ≤ r := le_of_mul_le_mul_right (by nlinarith) hq; exact ⟨n, by nlinarith, by linarith⟩
example := vrtenina_dvojni 3.6 6.4 4.8 (by norm_num) (by norm_num) (by norm_num)
/-- Tabela vrtenin: polkrog s polmerom r okoli premera.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#vrtenina-krogla
besedilo: »| polkrog okoli premera | krogla |« -/
theorem vrtenina_krogla (r : ℝ) : vrtenina {x | 0 ≤ x.2 ∧ x.1 ^ 2 + x.2 ^ 2 ≤ r ^ 2} = krogla r := by
  ext x; simp [vrtenina, krogla, add_comm]
/-- Iz enakih ploščin ab/2 = cr/2 je r = ab/c, krajši od obeh katet.
pomozno -/
theorem visina_iz_ploscine (a b c r : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : c = √(a ^ 2 + b ^ 2)) (h : a * b / 2 = c * r / 2) :
    r = a * b / c ∧ r < a ∧ r < b := by
  have c0 : 0 < c := by rw [hc]; positivity
  have c2 : c ^ 2 = a ^ 2 + b ^ 2 := by rw [hc, Real.sq_sqrt (by positivity)]
  have ca : a < c := by nlinarith [pow_pos hb 2]
  have cb : b < c := by nlinarith [pow_pos ha 2]
  have e : r = a * b / c := by rw [eq_div_iff c0.ne']; linarith
  refine ⟨e, ?_, ?_⟩ <;> rw [e, div_lt_iff₀ c0] <;> nlinarith
example := visina_iz_ploscine 6 8 10 4.8 (by norm_num) (by norm_num)
  (by rw [show (6:ℝ) ^ 2 + 8 ^ 2 = 10 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]) (by norm_num)
/-- Pogoste napake: hipotenuza c leži na osi od (0, 0) do (c, 0), oglišče s pravim kotom (p, r) je od krajišč oddaljeno za kateti a in b.
Polmer r dvojnega stožca je njegova razdalja od osi, r = ab/c, in je krajši od obeh katet; vrtenina okoli hipotenuze je dvojni
stožec (glej tudi `vrtenina_dvojni`).
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#napaka-stozec
besedilo: »Njegov polmer ni kateta, ampak višina na hipotenuzo, $r = \frac{a\,b}{c}$.« -/
theorem napaka_stozec (a b c p r : ℝ) (hr : 0 < r) (h1 : razd2 (0, 0) (p, r) = a) (h2 : razd2 (c, 0) (p, r) = b)
    (hc : c = √(a ^ 2 + b ^ 2)) : r = a * b / c ∧ r < a ∧ r < b := by
  have ha : 0 < a := by rw [← h1, razd2]; exact Real.sqrt_pos.2 (by dsimp only; nlinarith [sq_nonneg (0 - p), pow_pos hr 2])
  have hb : 0 < b := by rw [← h2, razd2]; exact Real.sqrt_pos.2 (by dsimp only; nlinarith [sq_nonneg (c - p), pow_pos hr 2])
  have a2 : a ^ 2 = p ^ 2 + r ^ 2 := by rw [← h1, razd2, Real.sq_sqrt (by positivity)]; ring
  have b2 : b ^ 2 = (c - p) ^ 2 + r ^ 2 := by rw [← h2, razd2, Real.sq_sqrt (by positivity)]; ring
  have c0 : 0 < c := by rw [hc]; positivity
  have c2 : c ^ 2 = a ^ 2 + b ^ 2 := by rw [hc, Real.sq_sqrt (by positivity)]
  have pc : p * c = a ^ 2 := by linarith [show (c - p) ^ 2 = c ^ 2 - 2 * (p * c) + p ^ 2 by ring]
  have k : (c * r) ^ 2 = (a * b) ^ 2 := by
    linear_combination (-c ^ 2) * a2 + a ^ 2 * c2 - (p * c + a ^ 2) * pc
  have e : c * r = a * b := (sq_eq_sq₀ (by positivity) (by positivity)).1 k
  exact visina_iz_ploscine a b c r ha hb hc (by rw [e])
example := napaka_stozec 6 8 10 3.6 4.8 (by norm_num)
  (by rw [razd2, show ((0:ℝ) - 3.6) ^ 2 + (0 - 4.8) ^ 2 = 6 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)])
  (by rw [razd2, show ((10:ℝ) - 3.6) ^ 2 + (0 - 4.8) ^ 2 = 8 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)])
  (by rw [show (6:ℝ) ^ 2 + 8 ^ 2 = 10 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)])
/-- Pravokotni trikotnik s katetama a, b in hipotenuzo c na osi: nožišče višine deli c na p = a²/c in q = b²/c, r = ab/c; stranici
stožcev sta kateti.
pomozno -/
theorem hipotenuza {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : let c := √(a ^ 2 + b ^ 2)
    0 < c ∧ a ^ 2 / c + b ^ 2 / c = c ∧ (a * b / c) ^ 2 = a ^ 2 / c * (b ^ 2 / c) ∧
    razd2 (0, 0) (a ^ 2 / c, a * b / c) = a ∧ razd2 (c, 0) (a ^ 2 / c, a * b / c) = b ∧ a * b / c < a ∧ a * b / c < b := by
  intro c; have c0 : 0 < c := by positivity
  have c2 : c ^ 2 = a ^ 2 + b ^ 2 := Real.sq_sqrt (by positivity); have k := visina_iz_ploscine a b c (a * b / c) ha hb rfl (by field_simp)
  refine ⟨c0, by field_simp; linarith, by field_simp, ?_, ?_, k.2⟩
  · rw [razd2, ← Real.sqrt_sq ha.le]; congr 1; rw [Real.sqrt_sq ha.le]; field_simp; rw [c2]; ring
  · rw [razd2, ← Real.sqrt_sq hb.le]; congr 1; rw [Real.sqrt_sq hb.le]; field_simp; rw [c2]; ring
/-- Povzetek: pravokotni trikotnik s katetama a, b, zavrten okoli hipotenuze c, da dvojni stožec s polmerom r = ab/c.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#povzetek-dvojni
besedilo: »Pravokotni trikotnik okoli hipotenuze: dvojni stožec z $r = \frac{a\,b}{c}$.« -/
theorem povzetek_dvojni (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : c = √(a ^ 2 + b ^ 2)) :
    vrtenina (trik (0, 0) (c, 0) (a ^ 2 / c, a * b / c)) = {x | (x.1, a ^ 2 / c - x.2) ∈ piramida (krog (a * b / c)) 0 (a ^ 2 / c)} ∪
      {x | (x.1, x.2 - a ^ 2 / c) ∈ piramida (krog (a * b / c)) 0 (b ^ 2 / c)} := by
  subst hc; obtain ⟨c0, h1, -⟩ := hipotenuza ha hb
  have k := vrtenina_dvojni (a ^ 2 / √(a ^ 2 + b ^ 2)) (b ^ 2 / √(a ^ 2 + b ^ 2)) (a * b / √(a ^ 2 + b ^ 2)) (by positivity)
    (by positivity) (by positivity)
  rwa [h1] at k
example := povzetek_dvojni 6 8 _ (by norm_num) (by norm_num) rfl
/-- Ponovitev, plašč stožca: s je razdalja roba od vrha, P_pl = πrs je ploščina izseka s polmerom s in lokom 2πr.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#ponovitev-plasc
besedilo: »plašč stožca: $P_{pl} = \pi r s$, $s = \sqrt{r^2 + v^2}$ (na pamet)« -/
theorem ponovitev_plasc (r v s : ℝ) (hr : 0 < r) (hs : s = razd2 (0, r) (v, 0)) : s = √(r ^ 2 + v ^ 2) ∧ plStozca r s = π * r * s := by
  have e : s = √(r ^ 2 + v ^ 2) := by rw [hs, razd2]; congr 1; ring
  exact ⟨e, pl_stozca hr (by rw [e]; exact Real.le_sqrt_of_sq_le (by nlinarith [sq_nonneg v]))⟩
example := ponovitev_plasc 3 12 _ (by norm_num) rfl
/-- Ponovitev, dvojni stožec: r je razdalja oglišča s pravim kotom od hipotenuze c; ploščina trikotnika (mera) je cr/2; oglišče (a²/c, r)
je od (0, 0) oddaljeno za kateto a natanko pri r = ab/c.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#ponovitev-dvojni
besedilo: »dvojni stožec (trikotnik okoli hipotenuze $c$): $r = \dfrac{a\,b}{c}$ (na pamet)« -/
theorem ponovitev_dvojni (a b c r : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : c = √(a ^ 2 + b ^ 2)) (hr : 0 < r) :
    Pl (lik (trik (0, 0) (c, 0) (a ^ 2 / c, r))) = c * r / 2 ∧ (razd2 (0, 0) (a ^ 2 / c, r) = a ↔ r = a * b / c) := by
  subst hc; obtain ⟨c0, h1, -, h3, -⟩ := hipotenuza ha hb
  have k := (pl_trik (p := a ^ 2 / √(a ^ 2 + b ^ 2)) (q := b ^ 2 / √(a ^ 2 + b ^ 2)) (by positivity) (by positivity)
    (by rw [h1]; exact c0) hr).2
  rw [h1] at k; refine ⟨k, fun h => ?_, fun h => by rw [h]; exact h3⟩
  replace h := h.trans h3.symm; rw [razd2, razd2, Real.sqrt_inj (by positivity) (by positivity)] at h
  exact (sq_eq_sq₀ hr.le (by positivity)).1 (by dsimp only at h; linarith)
example := ponovitev_dvojni 6 8 _ 4.8 (by norm_num) (by norm_num) rfl (by norm_num)

/-- Razlaga 4, premisli: trikotnik 3, 4 okoli krajše katete (os 3, polmer 4) da π·16·3/3 = 16π, okoli
daljše (os 4, polmer 3) π·9·4/3 = 12π; 16π > 12π.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#premisli-stozca
besedilo: »Okoli krajše katete. Os $3$, polmer $4$: $V = \frac{\pi \cdot 16 \cdot 3}{3} = 16\pi$. Os $4$, polmer $3$: $V = \frac{\pi \cdot 9 \cdot 4}{3} = 12\pi$. Polmer je v formuli na kvadrat, višina ne, zato zmaga večji polmer.« -/
theorem premisli_stozca : π * 16 * 3 / 3 = 16 * π ∧ π * 9 * 4 / 3 = 12 * π ∧ 12 * π < 16 * π := by
  have := pi_pos; exact ⟨by ring, by ring, by linarith⟩
/-- Razlaga 4 (simulacija): valj r = 2, v = 4 ima π·4·4 = 16π ≈ 50,3, stožec 16π/3 ≈ 16,8, natanko
tretjino: (π·2²·4/3)/(π·2²·4) = 1/3.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#simulacija
besedilo: »Primerjaj prostornini (približno $50{,}3$ in $16{,}8$): stožec ima natanko tretjino prostornine valja z isto osnovno ploskvijo in višino.« -/
theorem simulacija : π * 2 ^ 2 * 4 = 16 * π ∧ |16 * π - 50.3| < 0.05 ∧ |16 * π / 3 - 16.8| < 0.05 ∧
    (π * 2 ^ 2 * 4 / 3) / (π * 2 ^ 2 * 4) = 1 / 3 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6; have := pi_pos
  refine ⟨by ring, ?_, ?_, by field_simp⟩ <;> rw [abs_lt] <;> constructor <;> linarith
/-- Povzetek, Ponovitev, Pogoste napake (3), Ustno vprašanje 2: ploščina trikotnika na dva načina
ab/2 = cr/2 da polmer dvojnega stožca r = ab/c.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#polmer-dvojnega
besedilo: »Iz dveh zapisov ploščine trikotnika, $\frac{a\,b}{2} = \frac{c\,r}{2}$, dobimo $r = \frac{a\,b}{c}$.« -/
theorem polmer_dvojnega (a b c r : ℝ) (hc : 0 < c) : a * b / 2 = c * r / 2 ↔ r = a * b / c := by
  rw [eq_div_iff hc.ne']; constructor <;> intro h <;> linarith
example := have w : (0:ℝ) < 10 := (by norm_num); polmer_dvojnega (hc := w)
/-- Primer 3 (korak 4), naloga 2 c): dvojni stožec – prostornini stožcev z višinama c₁ in c₂ (c₁ + c₂ = c)
seštejemo in izpostavimo πr²/3: πr²c₁/3 + πr²c₂/3 = πr²c/3.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#dvojni-stozec
besedilo: »Prostornini stožcev seštejemo in izpostavimo $\frac{\pi r^2}{3}$; višini obeh stožcev skupaj dasta $c$« -/
theorem dvojni_stozec (r c₁ c₂ : ℝ) : π * r ^ 2 * c₁ / 3 + π * r ^ 2 * c₂ / 3 = π * r ^ 2 * (c₁ + c₂) / 3 := by ring

/-! ## Rešeni primeri -/

/-- Primer 1: v = 16·0,5 = 8, r = 10, O = 100π, V = 100π·8 = 800π ≈ 2513 cm³; sin α = 8/10 = 0,8,
α ≈ 53,13° ≈ 53,1°.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#primer1
besedilo: »Odgovor: v kupu je približno $2513\,\mathrm{cm^3}$ testa; rob je proti krožniku nagnjen za približno $53{,}1^\circ$.« -/
theorem primer1 :
    (16 : ℝ) * 0.5 = 8 ∧ (20 : ℝ) / 2 = 10 ∧ π * 10 ^ 2 = 100 * π ∧ 100 * π * 8 = 800 * π ∧
    |800 * π - 2513| < 0.5 ∧ (8 : ℝ) / 10 = 0.8 ∧ |arcsin 0.8 * 180 / π - 53.13| < 0.005 ∧
    |arcsin 0.8 * 180 / π - 53.1| < 0.05 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  have h := arcsin_stopinje (y := 0.8) (D := 53.13) (e := 0.005) (y₁ := 0.8) (y₂ := 0.8)
    ((53.13 - 0.005) * 3.141593 / 180) ((53.13 + 0.005) * 3.141592 / 180)
    (by norm_num) le_rfl le_rfl (by norm_num) (by norm_num) (by norm_num) le_rfl le_rfl (by norm_num)
    (by norm_num [sZg]) (by norm_num [sSp])
  refine ⟨by norm_num, by norm_num, by ring, by ring, by rw [abs_lt]; constructor <;> linarith,
    by norm_num, h, ?_⟩
  rw [abs_lt] at h ⊢; constructor <;> linarith [h.1, h.2]
/-- Primer 2 (kornet, kateti 3 in 12, os 12): V = π·9·12/3 = 36π ≈ 113,1 (≈ 113), s = √(9 + 144) = √153
≈ 12,37, P_pl = π·3·12,37 ≈ 116,6 (tudi z nezaokroženim √153).
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#primer2
besedilo: »Odgovor: v kornet gre približno $113\,\mathrm{cm^3}$ sladoleda, plašč iz vaflja meri približno $116{,}6\,\mathrm{cm^2}$.« -/
theorem primer2 :
    π * 9 * 12 / 3 = 36 * π ∧ |36 * π - 113.1| < 0.05 ∧ |36 * π - 113| < 0.5 ∧
    √((3 : ℝ) ^ 2 + 12 ^ 2) = √153 ∧ |√153 - 12.37| < 0.005 ∧ |π * 3 * 12.37 - 116.6| < 0.05 ∧
    |π * 3 * √153 - 116.6| < 0.05 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6; have s1 : (12.369316 : ℝ) < √153 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have s2 : √153 < (12.369317 : ℝ) := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have hp : 0 < π := pi_pos; refine ⟨by ring, ?_, ?_, by norm_num, ?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> nlinarith
/-- Primer 3 (kalup, kateti 6 in 8, os hipotenuza): c = √(36 + 64) = 10; polmer je razdalja oglišča s
pravim kotom (0,0) od hipotenuze 8x + 6y = 48: |0 + 0 − 48|/√(8² + 6²) = 4,8 = 6·8/10;
V = π·4,8²·10/3 = 76,8π ≈ 241,3 (≈ 241), P = π·4,8·14 = 67,2π ≈ 211,1 (≈ 211).
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#primer3
besedilo: »Odgovor: v kalup gre približno $241\,\mathrm{cm^3}$ čokolade, površina izdelka je približno $211\,\mathrm{cm^2}$.« -/
theorem primer3 :
    √((36 : ℝ) + 64) = 10 ∧ |8 * 0 + 6 * 0 - 48| / √((8 : ℝ) ^ 2 + 6 ^ 2) = 4.8 ∧ (6 : ℝ) * 8 / 10 = 4.8 ∧
    π * 4.8 ^ 2 * 10 / 3 = 76.8 * π ∧ |76.8 * π - 241.3| < 0.05 ∧ |76.8 * π - 241| < 0.5 ∧
    π * 4.8 * (6 + 8) = 67.2 * π ∧ |67.2 * π - 211.1| < 0.05 ∧ |67.2 * π - 211| < 0.5 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  have h10 : √((36 : ℝ) + 64) = 10 := by rw [show (36 : ℝ) + 64 = 10 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  refine ⟨h10, ?_, by norm_num, by ring, ?_, ?_, by ring, ?_, ?_⟩
  · rw [show (8 : ℝ) ^ 2 + 6 ^ 2 = 36 + 64 by norm_num, h10]; norm_num [abs_of_neg]
  all_goals rw [abs_lt]; constructor <;> linarith
/-- Primer 4 (trapez okoli daljše osnovnice): r = 4, V_valj = π·16·3 = 48π, v₂ = 6 − 3 = 3,
V_stožec = π·16·3/3 = 16π, V = 64π ≈ 201,1.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#primer4
besedilo: »$V_{stožec} = \frac{\pi \cdot 16 \cdot 3}{3} = 16\pi\,\mathrm{cm^3}$, zato $V = 48\pi + 16\pi = 64\pi \approx 201{,}1\,\mathrm{cm^3}$.« -/
theorem primer4 :
    π * 4 ^ 2 * 3 = 48 * π ∧ (6 : ℝ) - 3 = 3 ∧ π * 16 * 3 / 3 = 16 * π ∧ 48 * π + 16 * π = 64 * π ∧
    |64 * π - 201.1| < 0.05 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6; refine ⟨by ring, by norm_num, by ring, by ring, ?_⟩; rw [abs_lt]; constructor <;> linarith
/-- Drugače (trapez okoli krajše osnovnice): V = π·16·6 − π·16·3/3 = 96π − 16π = 80π ≈ 251,3; okoli daljše
64π.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#trapez-krajsa
besedilo: »$V = \pi \cdot 16 \cdot 6 - \dfrac{\pi \cdot 16 \cdot 3}{3} = 96\pi - 16\pi = 80\pi \approx 251{,}3\,\mathrm{cm^3}$« -/
theorem trapez_krajsa :
    π * 16 * 6 - π * 16 * 3 / 3 = 96 * π - 16 * π ∧ 96 * π - 16 * π = 80 * π ∧ |80 * π - 251.3| < 0.05 ∧
    64 * π ≠ 80 * π := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6; refine ⟨by ring, by ring, by rw [abs_lt]; constructor <;> linarith, by intro h; linarith⟩

/-- Primer 1, formuli: nagnjen kup je poševni valj s polmerom r, višino v in robom (t, v).
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#primer1-formuli
besedilo: »$V = O\,v = \pi r^2 v$, $\sin\alpha = \dfrac{v}{s}$« -/
theorem primer1_formuli (r v : ℝ) (t : Ravnina) (hr : 0 < r) (hv : 0 < v) (ht : t ≠ 0) :
    Vol (prizma (krog r) t v) = Pl (krog r) * v ∧ Pl (krog r) * v = π * r ^ 2 * v ∧ sin (kotRob t v) = v / rob t v :=
  ⟨vol_prizme (krog_komp r) t hv, by rw [pl_krog hr.le], (rob_kot ht hv).2.2.1⟩
example := primer1_formuli 10 8 (!₂[6, 0]) (by norm_num) (by norm_num) ((zamik (by norm_num)).1)
/-- Primer 1, korak 1: višina 16 palačink; valj s poljubnim nagibom t sega od višine 0 do 8.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#primer1-visina
besedilo: »Višina kupa: $v = 16 \cdot 0{,}5 = 8\,\mathrm{cm}$. Nagib je ne spremeni.« -/
theorem primer1_visina (t : Ravnina) : (16 : ℝ) * 0.5 = 8 ∧ {h | (presek (prizma (krog 10) t 8) h).Nonempty} = Set.Icc 0 8 := by
  refine ⟨by norm_num, Set.ext fun h => ⟨fun k => ?_, fun k => ?_⟩⟩
  · by_contra c
    rw [Set.mem_ofPred_eq, (presek_prazen (krog 10) t (by norm_num) c).1] at k; exact Set.not_nonempty_empty k
  · rw [Set.mem_ofPred_eq, presek_prizme (krog 10) t (by norm_num) k]; exact ⟨_, 0, Metric.mem_closedBall_self (by norm_num), rfl⟩
/-- Primer 1, korak 2: polmer iz premera 20 in ploščina palačinke.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#primer1-ploscina
besedilo: »Polmer: $r = 10\,\mathrm{cm}$, zato $O = 100\pi\,\mathrm{cm^2}$.« -/
theorem primer1_ploscina (r : ℝ) (h : 2 * r = 20) : r = 10 ∧ Pl (krog r) = 100 * π := by
  obtain rfl : r = 10 := by linarith
  exact ⟨rfl, by rw [pl_krog (by norm_num)]; ring⟩
example := primer1_ploscina 10 (by norm_num)
/-- Primer 1, korak 4: pri višini 8 in robu 10 je sin α = 0,8 in α ≈ 53,13°.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#primer1-kot
besedilo: »$\sin\alpha = \dfrac{8}{10} = 0{,}8$, torej $\alpha \approx 53{,}13^\circ$.« -/
theorem primer1_kot (t : Ravnina) (ht : t ≠ 0) (h : rob t 8 = 10) :
    sin (kotRob t 8) = 8 / 10 ∧ (8 : ℝ) / 10 = 0.8 ∧ |kotRob t 8 * 180 / π - 53.13| < 0.005 := by
  obtain ⟨-, -, s, -, k0, k1⟩ := rob_kot ht (show (0:ℝ) < 8 by norm_num); rw [h] at s; refine ⟨s, by norm_num, ?_⟩
  rw [← arcsin_sin (x := kotRob t 8) (by linarith) k1.le, s, show (8:ℝ) / 10 = 0.8 by norm_num]; exact primer1.2.2.2.2.2.2.1
/-- Dolžina roba z zamikom (a, 0).
pomozno -/
theorem rob_zamik {a v s : ℝ} (ha : 0 < a) (hv : 0 < v) (hs : 0 < s) (h : a ^ 2 + v ^ 2 = s ^ 2) : rob !₂[a, 0] v = s := by
  obtain ⟨h1, h2, -⟩ := rob_kot (zamik ha).1 hv; rw [(zamik ha).2, h] at h1; exact (sq_eq_sq₀ h2.le hs.le).1 h1
example := primer1_kot (!₂[6, 0]) ((zamik (by norm_num)).1) (rob_zamik (by norm_num) (by norm_num) (by norm_num) (by norm_num))
/-- Primer 2, formule: vrtenina pravokotnega trikotnika s katetama v (os) in r ima V = πr²v/3, hipotenuza s = √(r² + v²) je stranica,
plašč πrs.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#primer2-formule
besedilo: »$V = \dfrac{\pi r^2 v}{3}$, $s = \sqrt{r^2 + v^2}$, $P_{pl} = \pi r s$« -/
theorem primer2_formule (r v : ℝ) (hr : 0 < r) (hv : 0 < v) :
    Vol (vrtenina (trik (0, 0) (v, 0) (0, r))) = π * r ^ 2 * v / 3 ∧ razd2 (0, r) (v, 0) = √(r ^ 2 + v ^ 2) ∧
    plStozca r (razd2 (0, r) (v, 0)) = π * r * razd2 (0, r) (v, 0) :=
  ⟨by rw [vrtenina_stozec r v hr hv, vS hr.le hv], (ponovitev_plasc r v _ hr rfl).1, (ponovitev_plasc r v _ hr rfl).2⟩
example := primer2_formule 3 12 (by norm_num) (by norm_num)
/-- Primer 2, korak 1: kateti 12 (os) in 3 dasta stožec z višino 12 in polmerom 3, hipotenuza od (0, 3) do (12, 0) opiše njegov plašč.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#primer2-telo
besedilo: »Kateta na osi je višina, druga kateta je polmer: $v = 12\,\mathrm{cm}$, $r = 3\,\mathrm{cm}$. Hipotenuza opiše plašč, zato je stranica stožca $s$.« -/
theorem primer2_telo : vrtenina (trik (0, 0) (12, 0) (0, 3)) = piramida (krog 3) 0 12 ∧
    vrtenina (segment ℝ (0, 3) (12, 0)) = plasc 0 12 3 :=
  ⟨vrtenina_stozec 3 12 (by norm_num) (by norm_num), (vrt_daljice (by norm_num) 0 12).1⟩
/-- Primer 2, korak 2: prostornina korneta.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#primer2-prostornina
besedilo: »$V = \dfrac{\pi \cdot 9 \cdot 12}{3} = 36\pi \approx 113{,}1\,\mathrm{cm^3}$.« -/
theorem primer2_prostornina : Vol (vrtenina (trik (0, 0) (12, 0) (0, 3))) = π * 9 * 12 / 3 ∧
    π * 9 * 12 / 3 = 36 * π ∧ |36 * π - 113.1| < 0.05 := by
  rw [(primer2_formule 3 12 (by norm_num) (by norm_num)).1]
  exact ⟨by ring, by ring, pi_pribl (by norm_num) (by norm_num) (by norm_num)⟩
/-- Primer 2, korak 3: stranica je hipotenuza.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#primer2-stranica
besedilo: »$s = \sqrt{9 + 144} = \sqrt{153} \approx 12{,}37\,\mathrm{cm}$.« -/
theorem primer2_stranica : razd2 (0, 3) (12, 0) = √(9 + 144) ∧ √(9 + 144 : ℝ) = √153 ∧ |√153 - 12.37| < 0.005 := by
  refine ⟨?_, by norm_num, primer2.2.2.2.2.1⟩; rw [(primer2_formule 3 12 (by norm_num) (by norm_num)).2.1]; norm_num
/-- Primer 2, korak 4: ploščina plašča (z nezaokroženo stranico in z 12,37).
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#primer2-plasc
besedilo: »$P_{pl} = \pi \cdot 3 \cdot 12{,}37 \approx 116{,}6\,\mathrm{cm^2}$.« -/
theorem primer2_plasc : plStozca 3 √153 = π * 3 * √153 ∧ |plStozca 3 √153 - 116.6| < 0.05 ∧
    |π * 3 * 12.37 - 116.6| < 0.05 := by
  have e : plStozca 3 √153 = π * 3 * √153 := pl_stozca (by norm_num) (Real.le_sqrt_of_sq_le (by norm_num))
  exact ⟨e, by rw [e]; exact primer2.2.2.2.2.2.2, primer2.2.2.2.2.2.1⟩
/-- Primer 3, formule za vrtenino pravokotnega trikotnika s katetama a, b okoli hipotenuze c (nožišče višine pri a²/c): V in vsota
ploščin plaščev s stranicama a in b.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#primer3-formule
besedilo: »$c = \sqrt{a^2 + b^2}$, $r = \dfrac{a\,b}{c}$, $V = \dfrac{\pi r^2 c}{3}$, $P = \pi r (a + b)$« -/
theorem primer3_formule (a b c r : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : c = √(a ^ 2 + b ^ 2)) (hr : r = a * b / c) :
    Vol (vrtenina (trik (0, 0) (c, 0) (a ^ 2 / c, r))) = π * r ^ 2 * c / 3 ∧
    razd2 (0, 0) (a ^ 2 / c, r) = a ∧ razd2 (c, 0) (a ^ 2 / c, r) = b ∧ plStozca r a + plStozca r b = π * r * (a + b) := by
  subst hc hr; obtain ⟨c0, h1, -, h3, h4, h5, h6⟩ := hipotenuza ha hb
  have k := (vol_trik (p := a ^ 2 / √(a ^ 2 + b ^ 2)) (q := b ^ 2 / √(a ^ 2 + b ^ 2)) (r := a * b / √(a ^ 2 + b ^ 2))
    (by positivity) (by positivity) (by positivity)).1
  rw [h1] at k; refine ⟨?_, h3, h4, by rw [pl_stozca (by positivity) h5.le, pl_stozca (by positivity) h6.le]; ring⟩
  rw [k, ← add_div, ← mul_add, h1]
example := primer3_formule 6 8 _ _ (by norm_num) (by norm_num) rfl rfl
/-- Primer 3, korak 2: hipotenuza kot razdalja koncev katet 6 in 8.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#primer3-hipotenuza
besedilo: »Hipotenuza: $c = \sqrt{36 + 64} = 10\,\mathrm{cm}$.« -/
theorem primer3_hipotenuza : razd2 (6, 0) (0, 8) = √(36 + 64) ∧ √(36 + 64 : ℝ) = 10 := ⟨by rw [razd2]; norm_num, primer3.1⟩
/-- Primer 3, korak 3: trikotnik s katetama 6 in 8 ima ploščino 6·8/2, trikotnik s stranico 10 in višino r nanjo 10r/2; enaka je 6·8/2 natanko pri r = 4,8.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#primer3-polmer
besedilo: »Ploščino trikotnika zapišemo na dva načina, $\frac{a\,b}{2} = \frac{c\,r}{2}$, zato $r = \dfrac{6 \cdot 8}{10} = 4{,}8\,\mathrm{cm}$.« -/
theorem primer3_polmer (r : ℝ) (hr : 0 < r) : Pl (lik (trik (0, 0) (3.6 + 6.4, 0) (3.6, r))) = 10 * r / 2 ∧
    ((6 : ℝ) * 8 / 2 = 10 * r / 2 ↔ r = 6 * 8 / 10) ∧ (6 : ℝ) * 8 / 10 = 4.8 ∧
    Pl (lik (trik (0, 0) (0 + 6, 0) (0, 8))) = 6 * 8 / 2 := by
  refine ⟨?_, ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, ?_⟩
  · rw [(pl_trik (by norm_num) (by norm_num) (by norm_num) hr).2]; norm_num
  · rw [(pl_trik (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2]; norm_num
example := primer3_polmer 4.8 (by norm_num)
/-- Primer 3, korak 5: površina sta plašča s stranicama 6 in 8 pri polmeru 4,8.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#primer3-povrsina
besedilo: »Površino sestavljata le oba plašča (skupna osnovna ploskev je znotraj). Stranici stožcev sta kateti: $P = \pi \cdot 4{,}8 \cdot 14 = 67{,}2\pi \approx 211{,}1\,\mathrm{cm^2}$.« -/
theorem primer3_povrsina : plStozca 4.8 6 + plStozca 4.8 8 = π * 4.8 * 14 ∧ π * 4.8 * 14 = 67.2 * π ∧
    |67.2 * π - 211.1| < 0.05 := by
  rw [pl_stozca (by norm_num) (by norm_num), pl_stozca (by norm_num) (by norm_num)]
  exact ⟨by ring, by ring, pi_pribl (by norm_num) (by norm_num) (by norm_num)⟩
/-- Primer 4, formula: trapez z osnovnicama v₁ + v₂ (na osi) in v₁ ter pravokotnim krakom r da valj in stožec.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#primer4-formula
besedilo: »$V = V_{valj} + V_{stožec} = \pi r^2 v_1 + \dfrac{\pi r^2 v_2}{3}$« -/
theorem primer4_formula (r v₁ v₂ : ℝ) (hr : 0 < r) (h1 : 0 < v₁) (h2 : 0 < v₂) :
    Vol (vrtenina (trapez (v₁ + v₂) v₁ r)) = Vol (prizma (krog r) 0 v₁) + Vol (piramida (krog r) 0 v₂) ∧
    Vol (prizma (krog r) 0 v₁) + Vol (piramida (krog r) 0 v₂) = π * r ^ 2 * v₁ + π * r ^ 2 * v₂ / 3 := by
  rw [(vol_trapeza h1 h2 hr).1, vV hr.le h1, vS hr.le h2]; exact ⟨rfl, rfl⟩
example := primer4_formula 4 3 3 (by norm_num) (by norm_num) (by norm_num)
/-- Primer 4, korak 1: točke trapeza z osnovnicama 6 (os) in 3 so od osi oddaljene največ 4, oglišči (0, 4) in (3, 4) natanko 4.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#primer4-polmer
besedilo: »Vsa oglišča zunaj osi so od nje oddaljena $4\,\mathrm{cm}$, zato je $r = 4\,\mathrm{cm}$.« -/
theorem primer4_polmer : (∀ x ∈ trapez 6 3 4, 0 ≤ x.2 ∧ x.2 ≤ 4) ∧ ({(0, 0), (6, 0), (3, 4), (0, 4)} : Set (ℝ × ℝ)) ⊆ trapez 6 3 4 ∧
    ∀ x ∈ ({(0, 0), (6, 0), (3, 4), (0, 4)} : Set (ℝ × ℝ)), x.2 ≠ 0 → x.2 = 4 := by
  refine ⟨fun x hx => ?_, ?_, ?_⟩
  · have := (v_trapezu (by norm_num) (by norm_num) (by norm_num) x.1 x.2).1 hx; exact ⟨this.1, this.2.1⟩
  · rintro x (rfl | rfl | rfl | rfl) <;> rw [v_trapezu (by norm_num) (by norm_num) (by norm_num)] <;> norm_num
  · rintro x (rfl | rfl | rfl | rfl) <;> norm_num
example := primer4_polmer.2.2 (3, 4) (by simp) (by norm_num)
/-- Primer 4, korak 2: krajša osnovnica od (0, 4) do (3, 4) opiše plašč valja, valj ima prostornino 48π.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#primer4-valj
besedilo: »Krajša osnovnica je vzporedna z osjo in opiše plašč valja z višino $v_1 = 3\,\mathrm{cm}$: $V_{valj} = \pi \cdot 16 \cdot 3 = 48\pi\,\mathrm{cm^3}$.« -/
theorem primer4_valj : vrtenina (segment ℝ (0, 4) (3, 4)) = {x | x.2 ∈ Set.Icc 0 3 ∧ ‖x.1‖ = 4} ∧
    Vol (prizma (krog 4) 0 3) = π * 16 * 3 ∧ π * 16 * 3 = 48 * π := by
  rw [(vrt_daljice (by norm_num) 3 0).2.1, segment_eq_Icc (by norm_num), vV (by norm_num) (by norm_num)]; exact ⟨rfl, by ring, by ring⟩
/-- Primer 4, korak 3: poševni krak od (3, 4) do (6, 0) opiše plašč stožca z osnovnim krogom na višini 3 in vrhom na 6.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#primer4-stozec
besedilo: »Poševni krak opiše plašč stožca z višino $v_2 = 6 - 3 = 3\,\mathrm{cm}$« -/
theorem primer4_stozec : vrtenina (segment ℝ (3, 4) (6, 0)) = plasc 3 6 4 ∧ (6 : ℝ) - 3 = 3 :=
  ⟨(vrt_daljice (by norm_num) 3 6).1, by norm_num⟩
/-- Točke vrtenine trapeza okoli krajše osnovnice: valj, iz katerega je izrezan stožec z vrhom (0, b) in osnovno ploskvijo na višini b +
q.
pomozno -/
theorem izrezan {b q r : ℝ} (hb : 0 < b) (hq : 0 < q) (hr : 0 < r) (x : Ravnina × ℝ) :
    x ∈ vrtenina (trapez b (b + q) r) ↔ x ∈ prizma (krog r) 0 (b + q) ∧ ¬ (‖x.1‖ * q < r * (x.2 - b)) := by
  obtain ⟨p, h⟩ := x; rw [(v_valju_stozcu hr.le (by linarith) p h).1]; change (h, ‖p‖) ∈ trapez b (b + q) r ↔ _
  rw [v_trapezu hb (by linarith) hr, not_lt, Set.mem_Icc]; have n := norm_nonneg p; constructor
  · rintro ⟨-, h1, h2, h3⟩; exact ⟨⟨⟨h2, le_of_mul_le_mul_right (by nlinarith) hr⟩, h1⟩, by linarith⟩
  · rintro ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩; exact ⟨n, h3, h1, by linarith⟩
/-- Drugače, korak 3: poševni krak od (3, 0) na osi do (6, 4) opiše plašč stožca s polmerom 4 in višino 3; vrtenina je valj (polmer 4,
višina 6) brez notranjosti tega stožca (‖p‖·3 < 4(h − 3)).
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#krajsa-stozec
besedilo: »Poševni krak gre od konca krajše osnovnice (na osi) do konca daljše. Opiše plašč stožca, ki je izrezan iz valja: polmer $4\,\mathrm{cm}$, višina $6 - 3 = 3\,\mathrm{cm}$.« -/
theorem krajsa_stozec : vrtenina (segment ℝ (6, 4) (3, 0)) = plasc 6 3 4 ∧ (6 : ℝ) - 3 = 3 ∧
    vrtenina (trapez 3 6 4) = {x | x ∈ prizma (krog 4) 0 6 ∧ ¬ (‖x.1‖ * 3 < 4 * (x.2 - 3))} := by
  refine ⟨(vrt_daljice (by norm_num) 6 3).1, by norm_num, ?_⟩; ext x
  have := izrezan (b := 3) (q := 3) (r := 4) (by norm_num) (by norm_num) (by norm_num) x; norm_num at this ⊢; exact this

/-! ## Pogoste napake -/

/-- Pogoste napake: rob s = 10 pod 30° da v = 10 sin 30° = 5; z v = 10 je prostornina dvakrat prevelika.
Pravokotnik 2 × 4 okoli stranice 4 ima polmer 2: π·2²·4 = 16π, ne π·4²·2 = 32π.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#pogoste-napake
besedilo: »Stranski rob namesto višine.** Pri poševnem valju z robom $s = 10\,\mathrm{cm}$ pod kotom $30^\circ$ nekdo računa z $v = 10\,\mathrm{cm}$ in dobi dvakrat preveč. Višina je razdalja med osnovnima ploskvama: $v = s\sin\alpha$.« -/
theorem pogoste_napake (O : ℝ) :
    10 * sin (30 * π / 180) = 5 ∧ O * 10 = 2 * (O * 5) ∧ π * 2 ^ 2 * 4 = 16 * π ∧ π * 4 ^ 2 * 2 = 32 * π := by
  refine ⟨?_, by ring, by ring, by ring⟩; rw [show (30 : ℝ) * π / 180 = π / 6 by ring, sin_pi_div_six]; norm_num

/-! ## Preveri se -/

/-- Preveri se (1): daljša osnovnica od (0, 4) do (6, 4) opiše plašč valja (r = 4, v = 6), poševni krak (vrh na osi pri 3) plašč stožca;
ta je izrezan: V = valj − stožec z višino 3.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#kviz-trapez
besedilo: »Daljša osnovnica je vzporedna z osjo in opiše plašč valja ($r = 4\,\mathrm{cm}$, $v = 6\,\mathrm{cm}$). Poševni krak se osi dotika v krajišču krajše osnovnice in opiše plašč stožca, ki je iz valja izrezan.« -/
theorem kviz_trapez : vrtenina (segment ℝ (0, 4) (6, 4)) = {x | x.2 ∈ Set.Icc 0 6 ∧ ‖x.1‖ = 4} ∧
    vrtenina (segment ℝ (6, 4) (3, 0)) = plasc 6 3 4 ∧
    vrtenina (trapez 3 6 4) = {x | x ∈ prizma (krog 4) 0 6 ∧ ¬ (‖x.1‖ * 3 < 4 * (x.2 - 3))} ∧
    Vol (vrtenina (trapez 3 6 4)) = Vol (prizma (krog 4) 0 6) - Vol (piramida (krog 4) 0 3) := by
  refine ⟨?_, krajsa_stozec.1, krajsa_stozec.2.2, ?_⟩
  · rw [(vrt_daljice (by norm_num) 6 0).2.1, segment_eq_Icc (by norm_num)]
  · have := (vol_trapeza (b := 3) (q := 3) (r := 4) (by norm_num) (by norm_num) (by norm_num)).2
    rw [vV (by norm_num) (by norm_num), vS (by norm_num) (by norm_num), show (6:ℝ) = 3 + 3 by norm_num, this]

/-- Preveri se (3): piškoti r = 5, rob 10 pod 30°: v = 10 sin 30° = 5, V ≈ 3·25·5 = 375 (π ≈ 3), natančno
125π ≈ 393 (392,7); oba v pasu 390 ± 20. Napačni: 3·25·10 = 750, π·25·10 ≈ 785, s kosinusom
3·25·10·cos 30° ≈ 650 in π·25·10·cos 30° ≈ 680.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#piskoti
besedilo: »$v = 10 \cdot \frac{1}{2} = 5\,\mathrm{cm}$, $V \approx 3 \cdot 25 \cdot 5 = 375\,\mathrm{cm^3}$ (natančno $125\pi \approx 393\,\mathrm{cm^3}$).« -/
theorem piskoti :
    10 * sin (30 * π / 180) = 5 ∧ (3 : ℝ) * 25 * 5 = 375 ∧ π * 5 ^ 2 * 5 = 125 * π ∧ |125 * π - 393| < 0.5 ∧
    |125 * π - 392.7| < 0.05 ∧ |(375 : ℝ) - 390| ≤ 20 ∧ |125 * π - 390| ≤ 20 ∧ (3 : ℝ) * 25 * 10 = 750 ∧
    |π * 25 * 10 - 785| < 0.5 ∧ |3 * 25 * 10 * cos (30 * π / 180) - 650| < 0.5 ∧
    |π * 25 * 10 * cos (30 * π / 180) - 680| < 0.5 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6; obtain ⟨t1, t2⟩ := sqrt3_meje; have h30 : (30 : ℝ) * π / 180 = π / 6 := by ring
  have hp : 0 < π := pi_pos
  refine ⟨by rw [h30, sin_pi_div_six]; norm_num, by norm_num, by ring, ?_, ?_, by norm_num [abs_le], ?_,
    by norm_num, ?_, ?_, ?_⟩
  all_goals (try rw [h30, cos_pi_div_six])
  all_goals first
    | (rw [abs_lt]; constructor <;> nlinarith)
    | (rw [abs_le]; constructor <;> nlinarith)
/-- Preveri se (3), napačna odgovora 750 in 785: rob 10 vzet za višino (s π ≈ 3 oziroma π); prava višina je 5 in V = 125π.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#kviz-rob-visina
besedilo: »Za višino si vzel rob $10\,\mathrm{cm}$. Višina je $v = 10 \sin 30^\circ = 5\,\mathrm{cm}$.« -/
theorem kviz_rob_visina : (3 : ℝ) * 25 * 10 = 750 ∧ |Vol (prizma (krog 5) 0 10) - 785| < 0.5 ∧
    10 * sin (30 * π / 180) = 5 ∧ Vol (prizma (krog 5) 0 5) = 125 * π ∧ Vol (prizma (krog 5) 0 10) = 2 * Vol (prizma (krog 5) 0 5) := by
  rw [vV (by norm_num) (by norm_num), vV (by norm_num) (by norm_num)]; refine ⟨by norm_num, ?_, piskoti.1, by ring, by ring⟩
  rw [show π * 5 ^ 2 * 10 = 250 * π by ring]; exact pi_pribl (by norm_num) (by norm_num) (by norm_num)
/-- Preveri se (3), napačna odgovora 650 in 680: s kosinusom dobiš projekcijo roba, ne višine; višina je v = s·sin α (nasproti kota),
pri 30° in s = 10 je s·sin α = 5 ≠ s·cos α.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#kviz-kosinus
besedilo: »Uporabil si kosinus. Višina je nasproti kota $30^\circ$, zato $v = s\sin\alpha$.« -/
theorem kviz_kosinus (t : Ravnina) (ht : t ≠ 0) (v : ℝ) (hv : 0 < v) :
    v = rob t v * sin (kotRob t v) ∧ ‖t‖ = rob t v * cos (kotRob t v) ∧
    |3 * 25 * 10 * cos (30 * π / 180) - 650| < 0.5 ∧ |π * 25 * 10 * cos (30 * π / 180) - 680| < 0.5 ∧
    10 * sin (30 * π / 180) = 5 ∧ 10 * cos (30 * π / 180) ≠ 5 := by
  obtain ⟨-, h1, -, h2, -⟩ := rob_kot ht hv
  refine ⟨visina_formula t ht v hv, by rw [h2]; field_simp, piskoti.2.2.2.2.2.2.2.2.2.1, piskoti.2.2.2.2.2.2.2.2.2.2, piskoti.1, ?_⟩
  rw [show (30:ℝ) * π / 180 = π / 6 by ring, cos_pi_div_six]; intro h; linarith [sqrt3_meje.1]
example := kviz_kosinus (!₂[6, 0]) ((zamik (by norm_num)).1) 8 (by norm_num)

/-- Preveri se (4): πr²·8/3 = 96π ⇔ r² = 36 ⇔ r = 6 (r > 0); brez 1/3 bi dobil r² = 12, r ≈ 3,46;
36 je r². RAČUN: √(96·3/8) = 6.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#kateta-6
besedilo: »Druga kateta je polmer: $\frac{\pi r^2 \cdot 8}{3} = 96\pi$, zato $r^2 = 36$ in $r = 6\,\mathrm{cm}$.« -/
theorem kateta_6 (r : ℝ) (hr : 0 < r) :
    (π * r ^ 2 * 8 / 3 = 96 * π ↔ r ^ 2 = 36) ∧ (r ^ 2 = 36 ↔ r = 6) ∧ √(96 * 3 / 8 : ℝ) = 6 ∧
    (π * r ^ 2 * 8 = 96 * π ↔ r ^ 2 = 12) ∧ |√(12 : ℝ) - 3.46| < 0.005 := by
  have hp := pi_pos
  refine ⟨⟨fun h => by nlinarith, fun h => by rw [h]; ring⟩,
    ⟨fun h => by nlinarith [sq_nonneg (r - 6), sq_nonneg (r + 6)], by rintro rfl; norm_num⟩, ?_,
    ⟨fun h => by nlinarith, fun h => by rw [h]; ring⟩, ?_⟩
  · rw [show (96 * 3 / 8 : ℝ) = 6 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · have h1 : (3.4641 : ℝ) < √12 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
    have h2 : √12 < (3.4642 : ℝ) := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
    rw [abs_lt]; constructor <;> linarith
example := have w : (0:ℝ) < 6 := (by norm_num); kateta_6 (hr := w)
/-- Preveri se (5): kateti 6, 8: okoli hipotenuze 76,8π, okoli katete 8: π·36·8/3 = 96π, okoli katete 6:
π·64·6/3 = 128π; 76,8π < 96π < 128π.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#razvrsti
besedilo: »Okoli hipotenuze $76{,}8\pi$ (polmer le $4{,}8$), okoli katete $8$: $\frac{\pi \cdot 36 \cdot 8}{3} = 96\pi$, okoli katete $6$: $\frac{\pi \cdot 64 \cdot 6}{3} = 128\pi$.« -/
theorem razvrsti :
    π * 36 * 8 / 3 = 96 * π ∧ π * 64 * 6 / 3 = 128 * π ∧ 76.8 * π < 96 * π ∧ 96 * π < 128 * π := by
  have := pi_pos; refine ⟨by ring, by ring, by linarith, by linarith⟩

/-! ## Za maturo -/

/-- Naloga 1: v = 6 sin 60° = 3√3, O = √3/4·4² = 4√3, V = 4√3·3√3 = 36, V' = 4√3·6 = 24√3,
V/V' = 36/(24√3) = 3/(2√3) = √3/2 = sin 60°.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#naloga1
besedilo: »Odgovor: a) $v = 3\sqrt{3}\,\mathrm{cm}$; b) $V = 36\,\mathrm{cm^3}$; c) $V : V' = \sqrt{3} : 2$.« -/
theorem naloga1 :
    6 * sin (60 * π / 180) = 6 * (√3 / 2) ∧ 6 * (√3 / 2) = 3 * √3 ∧ √3 / 4 * 4 ^ 2 = 4 * √3 ∧
    4 * √3 * (3 * √3) = 36 ∧ 4 * √3 * 6 = 24 * √3 ∧ 36 / (24 * √3) = 3 / (2 * √3) ∧
    3 / (2 * √3) = √3 / 2 ∧ √3 / 2 = sin (60 * π / 180) := by
  have h60 : (60 : ℝ) * π / 180 = π / 3 := by ring
  have h3 : √3 * √3 = 3 := Real.mul_self_sqrt (by norm_num); have hs : 0 < √3 := by positivity
  refine ⟨by rw [h60, sin_pi_div_three], by ring, by ring, by nlinarith, by ring, ?_, ?_, by rw [h60, sin_pi_div_three]⟩
  · field_simp; ring
  · field_simp; nlinarith
/-- Osnovna ploskev naloge 1: enakostranični trikotnik s stranico 4 (oglišča (0, 0), (4, 0), (2, 2√3)). -/
@[expose] noncomputable def trikotnik4 : Set Ravnina := lik (trik (0, 0) (2 + 2, 0) (2, 2 * √3))
/-- Naloga 1 a), trikotnik: rob s, projekcija ‖t‖ in višina v so stranice pravokotnega trikotnika; višina leži nasproti kota α.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#naloga1-trikotnik
besedilo: »a) Stranski rob, njegova pravokotna projekcija na osnovno ploskev in višina tvorijo pravokotni trikotnik; višina leži nasproti kota $\alpha = 60^\circ$.« -/
theorem naloga1_trikotnik (t : Ravnina) (ht : t ≠ 0) (v : ℝ) (hv : 0 < v) (h : kotRob t v = 60 * π / 180) :
    rob t v ^ 2 = ‖t‖ ^ 2 + v ^ 2 ∧ sin (60 * π / 180) = v / rob t v ∧ cos (60 * π / 180) = ‖t‖ / rob t v := by
  obtain ⟨h1, -, h2, h3, -⟩ := rob_kot ht hv; rw [h] at h2 h3; exact ⟨h1, h2, h3⟩
/-- Rob z zamikom (3, 0) in višino 3√3 je dolg 6 in ima naklon 60°.
pomozno -/
theorem rob60 : rob !₂[3, 0] (3 * √3) = 6 ∧ kotRob !₂[3, 0] (3 * √3) = 60 * π / 180 := by
  have h3 : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have r : rob !₂[3, 0] (3 * √3) = 6 := rob_zamik (by norm_num) (by positivity) (by norm_num) (by rw [mul_pow, h3]; norm_num)
  obtain ⟨-, -, s, -, k0, k1⟩ := rob_kot (zamik (a := 3) (by norm_num)).1 (show 0 < 3 * √3 by positivity)
  refine ⟨r, injOn_sin ⟨by linarith, k1.le⟩ ⟨by linarith [pi_pos], by linarith [pi_pos]⟩ ?_⟩
  rw [s, r, show (60:ℝ) * π / 180 = π / 3 by ring, sin_pi_div_three]; ring
example := naloga1_trikotnik (!₂[3, 0]) ((zamik (by norm_num)).1) (3 * √3) (by positivity) (rob60.2)
/-- Naloga 1 a), višina prizme z robom 6 pod kotom 60°.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#naloga1-visina
besedilo: »a) $v = s\sin\alpha = 6 \cdot \dfrac{\sqrt{3}}{2} = 3\sqrt{3}\,\mathrm{cm}$.« -/
theorem naloga1_visina (t : Ravnina) (ht : t ≠ 0) (v : ℝ) (hv : 0 < v) (hs : rob t v = 6) (h : kotRob t v = 60 * π / 180) :
    v = rob t v * sin (kotRob t v) ∧ v = 6 * (√3 / 2) ∧ 6 * (√3 / 2) = 3 * √3 := by
  have k := visina_formula t ht v hv; refine ⟨k, ?_, by ring⟩
  rw [hs, h, show (60:ℝ) * π / 180 = π / 3 by ring, sin_pi_div_three] at k; exact k
example := naloga1_visina (!₂[3, 0]) ((zamik (by norm_num)).1) (3 * √3) (by positivity) (rob60.1) (rob60.2)
/-- Naloga 1 b), osnovna ploskev: vse stranice so 4, ploščina (mera) je √3/4·4² = 4√3.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#naloga1-osnovna
besedilo: »b) Osnovna ploskev: $O = \dfrac{\sqrt{3}}{4} \cdot 4^2 = 4\sqrt{3}\,\mathrm{cm^2}$.« -/
theorem naloga1_osnovna : razd2 (0, 0) (4, 0) = 4 ∧ razd2 (0, 0) (2, 2 * √3) = 4 ∧ razd2 (4, 0) (2, 2 * √3) = 4 ∧
    Pl trikotnik4 = √3 / 4 * 4 ^ 2 ∧ √3 / 4 * 4 ^ 2 = 4 * √3 := by
  have h3 : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num); have k : √((4:ℝ) ^ 2) = 4 := Real.sqrt_sq (by norm_num)
  refine ⟨?_, ?_, ?_, ?_, by ring⟩
  · rw [razd2, ← k]; congr 1; rw [k]; norm_num
  · rw [razd2, ← k]; congr 1; dsimp only; ring_nf; rw [h3]; norm_num
  · rw [razd2, ← k]; congr 1; rw [k]; dsimp only; ring_nf; rw [h3]; norm_num
  · rw [trikotnik4, (pl_trik (by norm_num) (by norm_num) (by norm_num) (by positivity)).2]; ring
/-- Trikotnik s stranico 4 je kompakten.
pomozno -/
theorem trikotnik4_komp : IsCompact trikotnik4 := (pl_trik (by norm_num) (by norm_num) (by norm_num) (by positivity)).1
/-- Naloga 1 b), prostornina poševne prizme (rob 6, naklon 60°).
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#naloga1-prostornina
besedilo: »b) Po Cavalierijevem načelu velja $V = O\,v = 4\sqrt{3} \cdot 3\sqrt{3} = 36\,\mathrm{cm^3}$.« -/
theorem naloga1_prostornina (t : Ravnina) (ht : t ≠ 0) (v : ℝ) (hv : 0 < v) (hs : rob t v = 6)
    (h : kotRob t v = 60 * π / 180) : Vol (prizma trikotnik4 t v) = Pl trikotnik4 * v ∧
    Pl trikotnik4 * v = 4 * √3 * (3 * √3) ∧ 4 * √3 * (3 * √3) = 36 := by
  obtain ⟨-, k1, k2⟩ := naloga1_visina t ht v hv hs h; refine ⟨vol_prizme trikotnik4_komp t hv, ?_, naloga1.2.2.2.1⟩
  rw [naloga1_osnovna.2.2.2.1, naloga1_osnovna.2.2.2.2, k1, k2]
example := naloga1_prostornina (!₂[3, 0]) ((zamik (by norm_num)).1) (3 * √3) (by positivity) (rob60.1) (rob60.2)
/-- Naloga 1 c), pokončna prizma z robom 6: višina je enaka robu.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#naloga1-pokoncna
besedilo: »c) Pokončna prizma ima višino enako stranskemu robu, $6\,\mathrm{cm}$, zato $V' = 4\sqrt{3} \cdot 6 = 24\sqrt{3}\,\mathrm{cm^3}$.« -/
theorem naloga1_pokoncna : rob 0 6 = 6 ∧ Vol (prizma trikotnik4 0 6) = 4 * √3 * 6 ∧ 4 * √3 * 6 = 24 * √3 := by
  refine ⟨by simp [rob, sk], ?_, by ring⟩
  rw [vol_prizme trikotnik4_komp 0 (by norm_num), naloga1_osnovna.2.2.2.1, naloga1_osnovna.2.2.2.2]
/-- Naloga 1 c), razmerje prostornin je sin 60°.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#naloga1-razmerje
besedilo: »c) $\dfrac{V}{V'} = \dfrac{36}{24\sqrt{3}} = \dfrac{3}{2\sqrt{3}} = \dfrac{\sqrt{3}}{2}$. Razmerje je enako $\sin 60^\circ$, ker se prizmi razlikujeta le v višini.« -/
theorem naloga1_razmerje (t : Ravnina) (ht : t ≠ 0) (v : ℝ) (hv : 0 < v) (hs : rob t v = 6)
    (h : kotRob t v = 60 * π / 180) : Vol (prizma trikotnik4 t v) / Vol (prizma trikotnik4 0 6) = 36 / (24 * √3) ∧
    36 / (24 * √3) = 3 / (2 * √3) ∧ 3 / (2 * √3) = √3 / 2 ∧ √3 / 2 = sin (60 * π / 180) := by
  obtain ⟨k1, k2, k3⟩ := naloga1_prostornina t ht v hv hs h; refine ⟨?_, naloga1.2.2.2.2.2⟩
  rw [k1, k2, k3, naloga1_pokoncna.2.1, naloga1_pokoncna.2.2]
example := naloga1_razmerje (!₂[3, 0]) ((zamik (by norm_num)).1) (3 * √3) (by positivity) (rob60.1) (rob60.2)

/-- Naloga 2 a): BC² = 7² + 10² − 2·7·10 cos 40° ≈ 41,754, BC ≈ 6,4617 ≈ 6,46.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#naloga2a
besedilo: »a) Kosinusni izrek: $BC^2 = 7^2 + 10^2 - 2 \cdot 7 \cdot 10 \cos 40^\circ \approx 41{,}754$, zato $BC \approx 6{,}4617\,\mathrm{cm} \approx 6{,}46\,\mathrm{cm}$.« -/
theorem naloga2a :
    |7 ^ 2 + 10 ^ 2 - 2 * 7 * 10 * cos (40 * π / 180) - 41.754| < 0.0005 ∧
    |√(7 ^ 2 + 10 ^ 2 - 2 * 7 * 10 * cos (40 * π / 180)) - 6.4617| < 0.00005 ∧
    |√(7 ^ 2 + 10 ^ 2 - 2 * 7 * 10 * cos (40 * π / 180)) - 6.46| < 0.005 := by
  obtain ⟨-, -, c1, c2⟩ := meje_40
  set q := (7 : ℝ) ^ 2 + 10 ^ 2 - 2 * 7 * 10 * cos (40 * π / 180)
  have q1 : 41.7537 < q := by simp only [q]; nlinarith
  have q2 : q < 41.75381 := by simp only [q]; nlinarith
  have b1 : (6.46171 : ℝ) < √q := by rw [Real.lt_sqrt (by norm_num)]; nlinarith
  have b2 : √q < (6.46172 : ℝ) := by rw [Real.sqrt_lt' (by norm_num)]; nlinarith
  refine ⟨?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith
/-- Naloga 2 b): kota pri A in B sta ostra – pri A je 40°, pri B velja AC² < AB² + BC²; zato nožišče D
višine iz C leži med A in B: 0 < AD = 7 cos 40° < 10. Polmer r = 7 sin 40° ≈ 4,4995 ≈ 4,50.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#naloga2b
besedilo: »b) Polmer: $r = AC\sin 40^\circ = 7\sin 40^\circ \approx 4{,}4995\,\mathrm{cm} \approx 4{,}50\,\mathrm{cm}$.« -/
theorem naloga2b :
    40 * π / 180 < π / 2 ∧
    (7 : ℝ) ^ 2 < 10 ^ 2 + (7 ^ 2 + 10 ^ 2 - 2 * 7 * 10 * cos (40 * π / 180)) ∧
    0 < 7 * cos (40 * π / 180) ∧ 7 * cos (40 * π / 180) < 10 ∧
    |7 * sin (40 * π / 180) - 4.4995| < 0.00005 ∧ |7 * sin (40 * π / 180) - 4.50| < 0.005 := by
  obtain ⟨s1, s2, c1, c2⟩ := meje_40; have := pi_pos
  refine ⟨by linarith, by nlinarith, by linarith, by linarith, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;>
    linarith
/-- Naloga 2 b): A = (0, 0) in B = (p + q, 0) sta na osi, C = (p, r), D = (p, 0), r = CD. Točka C opiše krožnico s polmerom r, CA in CB
plašča stožcev z vrhovoma v A in B, trikotnik dvojni stožec s skupnim krogom polmera r na višini p.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#naloga2b-dvojni
besedilo: »b) Točki $A$ in $B$ ležita na osi, točka $C$ opiše krožnico s polmerom $r = CD$. Stranica $CA$ opiše plašč stožca z vrhom $A$, stranica $CB$ plašč stožca z vrhom $B$. Nastane dvojni stožec s skupno osnovno ploskvijo.« -/
theorem naloga2b_dvojni (p q r : ℝ) (hp : 0 < p) (hq : 0 < q) (hr : 0 < r) :
    razd2 (p, r) (p, 0) = r ∧ vrtenina {(p, r)} = {x | x.2 = p ∧ ‖x.1‖ = r} ∧
    vrtenina {(0, 0)} = {(0, 0)} ∧ vrtenina {(p + q, 0)} = {(0, p + q)} ∧
    vrtenina (segment ℝ (p, r) (0, 0)) = plasc p 0 r ∧ vrtenina (segment ℝ (p, r) (p + q, 0)) = plasc p (p + q) r ∧
    vrtenina (trik (0, 0) (p + q, 0) (p, r)) =
      {x | (x.1, p - x.2) ∈ piramida (krog r) 0 p} ∪ {x | (x.1, x.2 - p) ∈ piramida (krog r) 0 q} := by
  refine ⟨by simp [razd2, Real.sqrt_sq hr.le], (vrt_daljice hr p 0).2.2, ?_, ?_, (vrt_daljice hr p 0).1,
    (vrt_daljice hr p (p + q)).1, vrtenina_dvojni p q r hp hq hr⟩ <;>
  · ext ⟨y, h⟩; simp [vrtenina, and_comm]
example := naloga2b_dvojni 5 5 4 (by norm_num) (by norm_num) (by norm_num)

/-- Naloga 2 c): V = πr²·AD/3 + πr²·DB/3 = πr²·AB/3 ≈ 212,01 ≈ 212,0 (z zaokroženim r = 4,50 pa ≈ 212,1);
P = πr(AC + BC) ≈ π·4,4995·13,4617 ≈ 190,29 ≈ 190,3.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#naloga2c
besedilo: »c) $V \approx 212{,}0\,\mathrm{cm^3}$ in $P \approx 190{,}3\,\mathrm{cm^2}$« -/
theorem naloga2c :
    |π * (7 * sin (40 * π / 180)) ^ 2 * 10 / 3 - 212.01| < 0.005 ∧
    |π * (7 * sin (40 * π / 180)) ^ 2 * 10 / 3 - 212.0| < 0.05 ∧ |π * 4.50 ^ 2 * 10 / 3 - 212.1| < 0.05 ∧
    |π * (7 * sin (40 * π / 180)) * (7 + √(7 ^ 2 + 10 ^ 2 - 2 * 7 * 10 * cos (40 * π / 180))) - 190.29| < 0.005 ∧
    |π * (7 * sin (40 * π / 180)) * (7 + √(7 ^ 2 + 10 ^ 2 - 2 * 7 * 10 * cos (40 * π / 180))) - 190.3| < 0.05 ∧
    |π * 4.4995 * 13.4617 - 190.29| < 0.005 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6; obtain ⟨s1, s2, c1, c2⟩ := meje_40
  set q := (7 : ℝ) ^ 2 + 10 ^ 2 - 2 * 7 * 10 * cos (40 * π / 180)
  have q1 : 41.7537 < q := by simp only [q]; nlinarith
  have q2 : q < 41.75381 := by simp only [q]; nlinarith
  have b1 : (6.46171 : ℝ) < √q := by rw [Real.lt_sqrt (by norm_num)]; nlinarith
  have b2 : √q < (6.46172 : ℝ) := by rw [Real.sqrt_lt' (by norm_num)]; nlinarith
  set s := sin (40 * π / 180)
  have r1 : (20.24555 : ℝ) < (7 * s) ^ 2 := by nlinarith
  have r2 : (7 * s) ^ 2 < (20.24565 : ℝ) := by nlinarith
  have hp : 0 < π := pi_pos; have a1 : (4.4995108 : ℝ) < 7 * s := by linarith
  have a2 : 7 * s < (4.4995139 : ℝ) := by linarith
  have k1 : (13.46171 : ℝ) < 7 + √q := by linarith
  have k2 : 7 + √q < (13.46172 : ℝ) := by linarith
  have m1 := mul_lt_mul'' a1 k1 (by norm_num) (by norm_num); have m2 := mul_lt_mul'' a2 k2 (by linarith) (by linarith)
  have n1 := mul_lt_mul'' p1 m1 (by norm_num) (by norm_num); have n2 := mul_lt_mul'' p2 m2 (by linarith) (by nlinarith)
  have e : π * (7 * s) * (7 + √q) = π * (7 * s * (7 + √q)) := by ring
  have v1 := mul_lt_mul'' p1 r1 (by norm_num) (by norm_num); have v2 := mul_lt_mul'' p2 r2 (by linarith) (by positivity)
  have ev : π * (7 * s) ^ 2 * 10 / 3 = π * (7 * s) ^ 2 * (10 / 3) := by ring
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [ev, abs_lt]; constructor <;> nlinarith
  · rw [ev, abs_lt]; constructor <;> nlinarith
  · rw [abs_lt]; constructor <;> linarith
  · rw [e, abs_lt]; constructor <;> linarith
  · rw [e, abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> linarith
/-- Naloga 2 c), prostornina: r = 7 sin 40°, AD = 7 cos 40°, DB = 10 − 7 cos 40° (točka C je od A oddaljena 7 pod kotom 40°).
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#naloga2c-prostornina
besedilo: »c) Višini stožcev sta $AD$ in $DB$, skupaj $AB$. Zato $V = \dfrac{\pi r^2 \cdot AD}{3} + \dfrac{\pi r^2 \cdot DB}{3} = \dfrac{\pi r^2 \cdot AB}{3} \approx 212{,}01\,\mathrm{cm^3} \approx 212{,}0\,\mathrm{cm^3}$.« -/
theorem naloga2c_prostornina (r AD DB : ℝ) (hr : r = 7 * sin (40 * π / 180)) (hA : AD = 7 * cos (40 * π / 180))
    (hB : AD + DB = 10) : Vol (vrtenina (trik (0, 0) (10, 0) (AD, r))) = π * r ^ 2 * AD / 3 + π * r ^ 2 * DB / 3 ∧
    π * r ^ 2 * AD / 3 + π * r ^ 2 * DB / 3 = π * r ^ 2 * 10 / 3 ∧ |π * r ^ 2 * 10 / 3 - 212.01| < 0.005 ∧
    |π * r ^ 2 * 10 / 3 - 212.0| < 0.05 := by
  obtain ⟨-, -, a1, a2, -⟩ := naloga2b
  have k := (vol_trik (p := AD) (q := DB) (r := r) (by linarith) (by linarith) (by linarith [meje_40.1])).1; rw [hB] at k
  exact ⟨k, by rw [← hB]; ring, by rw [hr]; exact naloga2c.1, by rw [hr]; exact naloga2c.2.1⟩
example := naloga2c_prostornina _ _ (10 - 7 * cos (40 * π / 180)) rfl rfl (by ring)
/-- Naloga 2 c), površina: plašča s stranicama AC = 7 in BC iz kosinusnega izreka (razdalja C od A oziroma B).
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#naloga2c-povrsina
besedilo: »c) Površino sestavljata le plašča, stranici stožcev sta $AC$ in $BC$: $P = \pi r\,(AC + BC) \approx \pi \cdot 4{,}4995 \cdot 13{,}4617 \approx 190{,}29\,\mathrm{cm^2} \approx 190{,}3\,\mathrm{cm^2}$.« -/
theorem naloga2c_povrsina (r BC : ℝ) (hr : r = 7 * sin (40 * π / 180)) (h : BC = razd2 (10, 0) (7 * cos (40 * π / 180), r)) :
    razd2 (0, 0) (7 * cos (40 * π / 180), r) = 7 ∧ BC = √(7 ^ 2 + 10 ^ 2 - 2 * 7 * 10 * cos (40 * π / 180)) ∧
    plStozca r 7 + plStozca r BC = π * r * (7 + BC) ∧ |π * r * (7 + BC) - 190.29| < 0.005 ∧
    |π * 4.4995 * 13.4617 - 190.29| < 0.005 ∧ |π * r * (7 + BC) - 190.3| < 0.05 := by
  have s2 := sin_sq_add_cos_sq (40 * π / 180)
  have e : BC = √(7 ^ 2 + 10 ^ 2 - 2 * 7 * 10 * cos (40 * π / 180)) := by
    rw [h, hr, razd2]; congr 1; dsimp only; linear_combination 49 * s2
  have m := meje_40; have b := abs_lt.1 naloga2a.2.2; rw [← e] at b; have r0 : 0 < r := by linarith
  have a7 : razd2 (0, 0) (7 * cos (40 * π / 180), r) = 7 := by
    rw [hr, razd2, show ((7:ℝ)) = √(7 ^ 2) from (Real.sqrt_sq (by norm_num)).symm]
    congr 1; rw [Real.sqrt_sq (by norm_num)]; dsimp only; linear_combination 49 * s2
  refine ⟨a7, e, by rw [pl_stozca r0 (by linarith), pl_stozca r0 (by linarith)]; ring, ?_, naloga2c.2.2.2.2.2, ?_⟩
  · rw [hr, e]; exact naloga2c.2.2.2.1
  · rw [hr, e]; exact naloga2c.2.2.2.2.1
example := naloga2c_povrsina _ _ rfl rfl

/-- Naloga 2 d): vrtenina okoli premice skozi C, vzporedne z AB, je valj (polmer r, višina AB) brez dveh
stožcev z višinama AD in DB: V' = πr²·AB − πr²(AD + DB)/3 = 2·πr²·AB/3 = 2V ≈ 424,0.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#naloga2d
besedilo: »$V' = \pi r^2 \cdot AB - \dfrac{\pi r^2 (AD + DB)}{3} = \pi r^2 \cdot AB - \dfrac{\pi r^2 \cdot AB}{3} = 2 \cdot \dfrac{\pi r^2 \cdot AB}{3} = 2V \approx 424{,}0\,\mathrm{cm^3}$« -/
theorem naloga2d (r AD DB : ℝ) :
    π * r ^ 2 * (AD + DB) - π * r ^ 2 * (AD + DB) / 3 = 2 * (π * r ^ 2 * (AD + DB) / 3) ∧
    |2 * (π * (7 * sin (40 * π / 180)) ^ 2 * 10 / 3) - 424.0| < 0.05 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6; obtain ⟨s1, s2, -, -⟩ := meje_40
  set s := sin (40 * π / 180)
  have r1 : (20.24555 : ℝ) < (7 * s) ^ 2 := by nlinarith
  have r2 : (7 * s) ^ 2 < (20.24565 : ℝ) := by nlinarith
  refine ⟨by ring, ?_⟩; rw [abs_lt]; constructor <;> nlinarith
/-- Naloga 2 d): vrtenina okoli vzporednice skozi C (C na osi, A in B oddaljena r): valj polmera r in višine AB brez stožcev z višinama
AD in DB, natanko dvakratna prostornina vrtenine okoli AB.
trditev: MAT-SS-3/posevna-telesa-in-vrtenine#naloga2d-telo
besedilo: »d) $V' = \pi r^2 \cdot AB - \dfrac{\pi r^2 (AD + DB)}{3} = \pi r^2 \cdot AB - \dfrac{\pi r^2 \cdot AB}{3} = 2 \cdot \dfrac{\pi r^2 \cdot AB}{3} = 2V \approx 424{,}0\,\mathrm{cm^3}$.« -/
theorem naloga2d_telo (r AD DB : ℝ) (hr : r = 7 * sin (40 * π / 180)) (hA : AD = 7 * cos (40 * π / 180)) (hB : AD + DB = 10) :
    Vol (vrtenina (trik (0, r) (AD + DB, r) (AD, 0))) = π * r ^ 2 * (AD + DB) - π * r ^ 2 * (AD + DB) / 3 ∧
    Vol (vrtenina (trik (0, r) (AD + DB, r) (AD, 0))) = 2 * Vol (vrtenina (trik (0, 0) (AD + DB, 0) (AD, r))) ∧
    |Vol (vrtenina (trik (0, r) (AD + DB, r) (AD, 0))) - 424.0| < 0.05 := by
  obtain ⟨-, -, a1, a2, -⟩ := naloga2b
  obtain ⟨k1, k2⟩ := vol_trik (p := AD) (q := DB) (r := r) (by linarith) (by linarith) (by linarith [meje_40.1])
  refine ⟨by rw [k2]; ring, by rw [k1, k2]; ring, ?_⟩; have := (naloga2d r AD DB).2
  rw [k2, hB, hr, show π * (7 * sin (40 * π / 180)) ^ 2 * 10 - (π * (7 * sin (40 * π / 180)) ^ 2 * AD / 3 +
    π * (7 * sin (40 * π / 180)) ^ 2 * DB / 3) = 2 * (π * (7 * sin (40 * π / 180)) ^ 2 * 10 / 3) by rw [← hB]; ring]
  exact this
example := naloga2d_telo _ _ (10 - 7 * cos (40 * π / 180)) rfl rfl (by ring)

/-- RAČUN: π·3²·4/3 = 12π, π·4²·3/3 = 16π, √(6² + 8²) = 10, 36/(24√3) = √3/2. (6·8/10 = 4,8 je v
`primer3`; 6 sin 60° = 3√3, √3/4·4² = 4√3 in 4√3·3√3 = 36 so v `naloga1`.)
pomozno -/
theorem racun :
    π * 3 ^ 2 * 4 / 3 = 12 * π ∧ π * 4 ^ 2 * 3 / 3 = 16 * π ∧ √((6 : ℝ) ^ 2 + 8 ^ 2) = 10 ∧
    36 / (24 * √3) = √3 / 2 := by
  have h3 : √3 * √3 = 3 := Real.mul_self_sqrt (by norm_num); have hs : 0 < √3 := by positivity
  refine ⟨by ring, by ring, ?_, ?_⟩
  · rw [show (6 : ℝ) ^ 2 + 8 ^ 2 = 10 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · field_simp; nlinarith
end Evklid.Lekcije.MAT_SS_3.PosevnaTelesaInVrtenine
