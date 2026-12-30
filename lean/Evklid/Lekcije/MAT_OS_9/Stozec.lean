/-
vir: content/lessons/MAT-OS-9/stozec.md
sha256: a2f47b89f4a930654cd949c6344303fb08b1504fbce80253644b304f8dd334d4
Model: prostor je `Ravnina × ℝ` (točka ravnine in višina). `stozec r v` so vse daljice od osnovnega kroga do vrha (0, v),
`valj r v` pokončni valj, `Vol` in `Pl` Lebesgueovi meri; V = πr²v/3 = O·v/3 je izpeljana iz ploščin presekov. Stranica
je razdalja vrha od točke roba (`razd`). Plašč je razgrnjen izsek (`izsek`, množica v ℂ) s polmerom s in lokom 2πr, `plStozca`
je njegova mera; `lok s θ` = s·θ (θ v radianih), `st` pretvori stopinje v radiane; `povStozca` je krog in plašč. Vrtenina:
točka (ρ, h) trikotnika opiše vse (ρ·e, h), ‖e‖ = 1; osni presek so točke (t·e, h) stožca. Liter je kocka z robom 1 dm.
Starejši obrazci v datoteki so algebra s pomenom iz lekcije; `prostornina_integral` je integral prerezov
∫₀^v π(rt/v)² dt. Približki (≈) so dokazani kot |točna − približek| < pol enote zadnjega mesta (s π iz `Real.pi_gt_d6`,
`Real.pi_lt_d6`). Decimalna števila so točna racionalna števila v ℝ. Lean deli z 0 kot x/0 = 0, zato imajo obrazci
z r/s pogoj s ≠ 0 (pri stožcu s > 0).
Ni v Leanu: risba in simulacija kot sliki; imena delov (osnovna ploskev, vrh, plašč, višina, stranica); da se ukrivljen
plašč res razgrne v krožni izsek z enako ploščino (vzeto iz lekcije) in da je dolžina loka s·θ (definicija); vrtenje
enakokrakega trikotnika okoli višine; Preveri se 1 (druga kateta postane polmer) kot vprašanje; »poskus z vodo« in da se
pravilne piramide stožcu »čedalje bolj prilegajo« (limita; formula O·v/3 je dokazana za vsako mnogokotno osnovno
ploskev in za krog); »pri zelo ploščatem stožcu je izsek skoraj cel krog« kot limita (dokazano: manjša višina ⇒ večji
r/s < 1); pahljača in »papir se ne raztegne«; »zelo veliko ozkih trikotnikov« je dokazano le kot račun 2πr·s/2 = πrs;
vprašanja, ponujeni odgovori in učenčev račun v kvizu 3 kot celota.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_9.Stozec

open Real

/-- Pomožno: √(a²) = a za a ≥ 0 (za korake »√625 = 25«).
pomozno – orodje: √(a²) = a za a ≥ 0 -/
theorem koren_kvadrata (a : ℝ) (ha : 0 ≤ a) : √(a ^ 2) = a := Real.sqrt_sq ha

/-- Predpostavka `koren_kvadrata` se da izpolniti (a = 25). -/
example := koren_kvadrata 25 (by norm_num)

/-! ## Orodja: stožec kot množica točk, prostornina in ploščina kot Lebesgueovi meri -/

section Telesa

open MeasureTheory Set

/-- Osnovna ravnina z običajno razdaljo; prostor je `Ravnina × ℝ` (točka ravnine in višina). -/
abbrev Ravnina := EuclideanSpace ℝ (Fin 2)

/-- Ploščina lika (Lebesgueova mera v ravnini). -/
noncomputable def Pl (B : Set Ravnina) : ℝ := (volume B).toReal

/-- Prostornina telesa (Lebesgueova mera v prostoru). -/
noncomputable def Vol (K : Set (Ravnina × ℝ)) : ℝ := (volume K).toReal

/-- Vodoravni presek telesa na višini h. -/
def presek (K : Set (Ravnina × ℝ)) (h : ℝ) : Set Ravnina := {p | (p, h) ∈ K}

/-- Prizma (valj) z osnovno ploskvijo B: vse daljice od (b, 0) do (b + t, v); pokončna je pri t = 0. -/
def prizma (B : Set Ravnina) (t : Ravnina) (v : ℝ) : Set (Ravnina × ℝ) :=
  {x | ∃ b ∈ B, ∃ u ∈ Icc (0:ℝ) 1, x = (b + u • t, u * v)}

/-- Piramida (stožec) z osnovno ploskvijo B: vse daljice od (b, 0) do vrha (T, v). -/
def piramida (B : Set Ravnina) (T : Ravnina) (v : ℝ) : Set (Ravnina × ℝ) :=
  {x | ∃ b ∈ B, ∃ u ∈ Icc (0:ℝ) 1, x = ((1 - u) • b + u • T, u * v)}

/-- Krog s polmerom r in središčem v izhodišču. -/
noncomputable def krog (r : ℝ) : Set Ravnina := Metric.closedBall 0 r

/-- Prostornina telesa med višinama a in b je integral ploščin presekov.
pomozno – orodje za prostornino teles kot mero -/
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
pomozno – orodje za prostornino teles kot mero -/
theorem telo_merljivo {B : Set Ravnina} (hB : IsCompact B) (t : Ravnina) (v : ℝ) :
    MeasurableSet (prizma B t v) ∧ MeasurableSet (piramida B t v) := by
  have k : ∀ f : Ravnina × ℝ → Ravnina × ℝ, Continuous f → MeasurableSet {x | ∃ b ∈ B, ∃ u ∈ Icc (0:ℝ) 1, x = f (b, u)} := by
    intro f hf; convert ((hB.prod isCompact_Icc).image hf).measurableSet using 1; ext x; constructor
    · rintro ⟨b, hb, u, hu, rfl⟩; exact ⟨(b, u), ⟨hb, hu⟩, rfl⟩
    · rintro ⟨⟨b, u⟩, ⟨hb, hu⟩, rfl⟩; exact ⟨b, hb, u, hu, rfl⟩
  exact ⟨k (fun q => (q.1 + q.2 • t, q.2 * v)) (by fun_prop), k (fun q => ((1 - q.2) • q.1 + q.2 • t, q.2 * v)) (by fun_prop)⟩

/-- Presek prizme na višini h je vzporedno premaknjena osnovna ploskev.
pomozno – orodje za prostornino teles kot mero -/
theorem presek_prizme (B : Set Ravnina) (t : Ravnina) {v h : ℝ} (hv : 0 < v) (hh : h ∈ Icc 0 v) :
    presek (prizma B t v) h = (fun b => b + (h / v) • t) '' B := by
  ext p; constructor
  · rintro ⟨b, hb, u, hu, e⟩; obtain ⟨e1, e2⟩ := Prod.mk.inj e; exact ⟨b, hb, by rw [e1, e2, mul_div_cancel_right₀ _ hv.ne']⟩
  · rintro ⟨b, hb, rfl⟩; exact ⟨b, hb, h / v, ⟨div_nonneg hh.1 hv.le, (div_le_one hv).2 hh.2⟩, by rw [div_mul_cancel₀ _ hv.ne']⟩

/-- Presek piramide na višini h je osnovna ploskev, pomanjšana v razmerju (v − h)/v.
pomozno – orodje za prostornino teles kot mero -/
theorem presek_piramide (B : Set Ravnina) (T : Ravnina) {v h : ℝ} (hv : 0 < v) (hh : h ∈ Icc 0 v) :
    presek (piramida B T v) h = AffineMap.homothety T ((v - h) / v) '' B := by
  have k : ∀ b : Ravnina, AffineMap.homothety T ((v - h) / v) b = (1 - h / v) • b + (h / v) • T := by
    intro b; rw [AffineMap.homothety_apply, vsub_eq_sub, vadd_eq_add, sub_div, div_self hv.ne']; module
  ext p; constructor
  · rintro ⟨b, hb, u, hu, e⟩; obtain ⟨e1, e2⟩ := Prod.mk.inj e; exact ⟨b, hb, by rw [k, e1, e2, mul_div_cancel_right₀ _ hv.ne']⟩
  · rintro ⟨b, hb, rfl⟩; exact ⟨b, hb, h / v, ⟨div_nonneg hh.1 hv.le, (div_le_one hv).2 hh.2⟩, by rw [div_mul_cancel₀ _ hv.ne', ← k]⟩

/-- Zunaj višin 0 do v prizma in piramida nimata točk.
pomozno – orodje za prostornino teles kot mero -/
theorem presek_prazen (B : Set Ravnina) (t : Ravnina) {v h : ℝ} (hv : 0 < v) (hh : h ∉ Icc 0 v) :
    presek (prizma B t v) h = ∅ ∧ presek (piramida B t v) h = ∅ := by
  constructor <;>
  · refine eq_empty_of_forall_notMem ?_; rintro p ⟨b, -, u, hu, e⟩; obtain ⟨-, e2⟩ := Prod.mk.inj e
    exact hh (e2 ▸ ⟨mul_nonneg hu.1 hv.le, by nlinarith [hu.2]⟩)

/-- Ploščina preseka prizme je O, piramide O·((v − h)/v)².
pomozno – orodje za prostornino teles kot mero -/
theorem ploscina_preseka {B : Set Ravnina} (hB : IsCompact B) (t : Ravnina) {v h : ℝ} (hv : 0 < v)
    (hh : h ∈ Icc 0 v) : volume (presek (prizma B t v) h) = ENNReal.ofReal (Pl B) ∧
    volume (presek (piramida B t v) h) = ENNReal.ofReal (Pl B * ((v - h) / v) ^ 2) := by
  have e : ENNReal.ofReal (Pl B) = volume B := ENNReal.ofReal_toReal hB.measure_lt_top.ne; constructor
  · rw [presek_prizme B t hv hh, e, image_add_right, measure_preimage_add_right]
  · rw [presek_piramide B t hv hh, Measure.addHaar_image_homothety, finrank_euclideanSpace_fin,
      abs_of_nonneg (by positivity), mul_comm (Pl B), ENNReal.ofReal_mul (by positivity), e]

/-- Prostornina prizme in valja, pokončnega ali poševnega: V = S·v.
pomozno – orodje za prostornino teles kot mero -/
theorem vol_prizme {B : Set Ravnina} (hB : IsCompact B) (t : Ravnina) {v : ℝ} (hv : 0 < v) : Vol (prizma B t v) = Pl B * v := by
  rw [vol_presekov (telo_merljivo hB t v).1 hv.le (fun _ => Pl B) continuous_const
    (fun _ _ => ENNReal.toReal_nonneg) (fun h hh => (ploscina_preseka hB t hv hh).1)
    (fun h hh => (presek_prazen B t hv hh).1)]
  simp; ring

/-- Integral pomanjšav: ∫₀ᵛ ((v − h)/v)² dh = v/3, pomnožen s S.
pomozno – orodje za prostornino teles kot mero -/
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
pomozno – orodje za prostornino teles kot mero -/
theorem vol_piramide {B : Set Ravnina} (hB : IsCompact B) (T : Ravnina) {v : ℝ} (hv : 0 < v) : Vol (piramida B T v) = Pl B * v / 3 := by
  have h0 : 0 ≤ Pl B := ENNReal.toReal_nonneg
  rw [vol_presekov (telo_merljivo hB T v).2 hv.le (fun h => Pl B * ((v - h) / v) ^ 2) (by fun_prop)
    (fun _ _ => by positivity) (fun h hh => (ploscina_preseka hB T hv hh).2)
    (fun h hh => (presek_prazen B T hv hh).2), integral_pomanjsav _ v hv]

/-- Krog je kompakten.
pomozno – orodje za prostornino teles kot mero -/
theorem krog_komp (r : ℝ) : IsCompact (krog r) := isCompact_closedBall 0 r

/-- Ploščina kroga πr² (mera).
pomozno – orodje za prostornino teles kot mero -/
theorem pl_krog {r : ℝ} (hr : 0 ≤ r) : Pl (krog r) = π * r ^ 2 := by
  rw [Pl, krog, EuclideanSpace.volume_closedBall_fin_two, ENNReal.toReal_mul, ENNReal.toReal_pow,
    ENNReal.toReal_ofReal hr, ENNReal.toReal_ofReal pi_pos.le]; ring

/-- Prostornina valja in stožca s polmerom r in višino v (t oziroma T poljubna: tudi poševna).
pomozno – orodje za prostornino teles kot mero -/
theorem vol_valja_stozca {r v : ℝ} (hr : 0 ≤ r) (hv : 0 < v) (t : Ravnina) :
    Vol (prizma (krog r) t v) = π * r ^ 2 * v ∧ Vol (piramida (krog r) t v) = π * r ^ 2 * v / 3 := by
  rw [vol_prizme (krog_komp r) t hv, vol_piramide (krog_komp r) t hv, pl_krog hr]; simp

/-- Pravokotnik s stranicama a in b. -/
def pravokotnik (a b : ℝ) : Set Ravnina := {p | 0 ≤ p 0 ∧ p 0 ≤ a ∧ 0 ≤ p 1 ∧ p 1 ≤ b}

/-- Pravokotnik je kompakten in ima ploščino a · b.
pomozno – orodje: ploščina pravokotnika kot mera -/
theorem pl_pravokotnika {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) :
    IsCompact (pravokotnik a b) ∧ Pl (pravokotnik a b) = a * b := by
  have e : pravokotnik a b = (WithLp.ofLp : Ravnina → Fin 2 → ℝ) ⁻¹' Icc 0 ![a, b] := by
    ext p; simp [pravokotnik, Pi.le_def, Fin.forall_fin_two]; tauto
  constructor
  · rw [e]; exact (EuclideanSpace.equiv (Fin 2) ℝ).toHomeomorph.isCompact_preimage.2 isCompact_Icc
  · rw [Pl, e, (PiLp.volume_preserving_ofLp (Fin 2)).measure_preimage measurableSet_Icc.nullMeasurableSet,
      Real.volume_Icc_pi_toReal (by intro i; fin_cases i <;> simp [ha, hb])]
    simp [Fin.prod_univ_two]

/-- Kocka z robom a: prizma nad kvadratom a × a z višino a. -/
def kocka (a : ℝ) : Set (Ravnina × ℝ) := prizma (pravokotnik a a) 0 a

/-- Prostornina kocke z robom a je a³.
pomozno – orodje: prostornina kocke kot mera -/
theorem vol_kocke {a : ℝ} (ha : 0 < a) : Vol (kocka a) = a ^ 3 := by
  rw [kocka, vol_prizme (pl_pravokotnika ha.le ha.le).1 0 ha, (pl_pravokotnika ha.le ha.le).2]; ring

/-- Pokončni stožec s polmerom r in višino v: vse daljice od osnovnega kroga do vrha (0, v). -/
noncomputable def stozec (r v : ℝ) : Set (Ravnina × ℝ) := piramida (krog r) 0 v

/-- Pokončni valj s polmerom r in višino v. -/
noncomputable def valj (r v : ℝ) : Set (Ravnina × ℝ) := prizma (krog r) 0 v

/-- Razdalja v prostoru `Ravnina × ℝ`. -/
noncomputable def razd (x y : Ravnina × ℝ) : ℝ := √(‖x.1 - y.1‖ ^ 2 + (x.2 - y.2) ^ 2)

/-- Krožni izsek s polmerom s in središčnim kotom θ (v radianih, v ravnini ℂ). -/
def izsek (s θ : ℝ) : Set ℂ := {z | z ≠ 0 ∧ ‖z‖ < s ∧ Complex.arg z ∈ Ioo (-π) (-π + θ)}

/-- Kot v stopinjah kot radiani. -/
noncomputable def st (α : ℝ) : ℝ := α * π / 180

/-- Dolžina loka izseka s polmerom s in kotom θ v radianih. -/
noncomputable def lok (s θ : ℝ) : ℝ := s * θ

/-- Ploščina plašča stožca: ploščina izseka s polmerom s, katerega lok je dolg 2πr (θ = 2πr/s). -/
noncomputable def plStozca (r s : ℝ) : ℝ := (volume (izsek s (2 * π * r / s))).toReal

/-- Površina stožca: osnovni krog in plašč. -/
noncomputable def povStozca (r s : ℝ) : ℝ := Pl (krog r) + plStozca r s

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

/-- Točke stožca na višini h so od osi oddaljene največ r(v − h)/v.
pomozno -/
theorem mem_stozec {r v : ℝ} (hr : 0 ≤ r) (hv : 0 < v) (x : Ravnina × ℝ) :
    x ∈ stozec r v ↔ ‖x.1‖ * v ≤ r * (v - x.2) ∧ x.2 ∈ Icc 0 v := by
  simp only [stozec, piramida, krog, mem_ofPred_eq, mem_closedBall_zero_iff, smul_zero, add_zero]
  constructor
  · rintro ⟨b, hb, u, hu, rfl⟩
    refine ⟨?_, mul_nonneg hu.1 hv.le, by nlinarith [hu.2]⟩
    have h1 : 0 ≤ 1 - u := by linarith [hu.2]
    simp only [norm_smul, Real.norm_of_nonneg h1]
    nlinarith [mul_le_mul_of_nonneg_left hb (mul_nonneg h1 hv.le)]
  · rintro ⟨h1, h2⟩
    rcases eq_or_lt_of_le h2.2 with e | e
    · have h0 : ‖x.1‖ = 0 := by
        rw [e, sub_self, mul_zero] at h1
        exact le_antisymm (by by_contra k; push Not at k; nlinarith [mul_pos k hv]) (norm_nonneg _)
      exact ⟨0, by simpa using hr, 1, ⟨zero_le_one, le_rfl⟩, Prod.ext (by simpa using h0) (by simpa using e)⟩
    · have d : 0 < v - x.2 := by linarith
      have d1 : 1 - x.2 / v = (v - x.2) / v := by field_simp
      refine ⟨(v / (v - x.2)) • x.1, ?_, x.2 / v, ⟨div_nonneg h2.1 hv.le, (div_le_one hv).2 h2.2⟩, Prod.ext ?_ ?_⟩
      · rw [norm_smul, Real.norm_of_nonneg (by positivity), div_mul_eq_mul_div, div_le_iff₀ d, mul_comm v]; exact h1
      · simp only [d1, smul_smul]
        rw [show (v - x.2) / v * (v / (v - x.2)) = 1 by field_simp, one_smul]
      · simp only [div_mul_cancel₀ _ hv.ne']

/-- Mere stožca s polmerom r, višino v in stranico s: razdalja vrha od roba, plašč, površina, prostornina.
pomozno -/
theorem mere (r v s : ℝ) (hr : 0 < r) (hv : 0 < v) (hs : 0 ≤ s) (e : s ^ 2 = r ^ 2 + v ^ 2) :
    (∀ p : Ravnina, ‖p‖ = r → razd (0, v) (p, 0) = s) ∧ plStozca r s = π * r * s ∧
    povStozca r s = π * r ^ 2 + π * r * s ∧ Vol (stozec r v) = π * r ^ 2 * v / 3 := by
  have hrs : r < s := by nlinarith
  have s0 : 0 < s := hr.trans hrs
  have hp := pi_pos
  have b : plStozca r s = π * r * s := by
    rw [plStozca, pl_izseka _ _ s0.le (by rw [div_le_iff₀ s0]; nlinarith), ENNReal.toReal_ofReal (by positivity)]; field_simp
  refine ⟨fun p h => ?_, b, by rw [povStozca, b, pl_krog hr.le], (vol_valja_stozca hr.le hv 0).2⟩
  simp only [razd, zero_sub, norm_neg, sub_zero, h, ← e, Real.sqrt_sq hs]

end Telesa

/-- Približek k·π iz mej 3,141592 < π < 3,141593.
pomozno -/
theorem pribl {k c e : ℝ} (h0 : 0 ≤ k) (h1 : c - e < k * 3.141592) (h2 : k * 3.141593 < c + e) : |k * π - c| < e := by
  have := pi_gt_d6; have := pi_lt_d6; rw [abs_lt]; constructor <;> nlinarith

/-! ## Razlaga 1 in 2: deli in stranica -/

/-- Razlaga 1: premer odprtine 14 cm ⇒ polmer r = 14/2 = 7 cm.
trditev: MAT-OS-9/stozec#polmer-megafona
besedilo: »njen polmer je $r = 7\,\text{cm}$« -/
theorem polmer_megafona : (14:ℝ) / 2 = 7 := by norm_num

/-- Razlaga 2 in Povzetek: iz s² = r² + v² in s ≥ 0 sledi s = √(r² + v²) (edina nenegativna rešitev).
trditev: MAT-OS-9/stozec#stranica
besedilo: »$s^2 = r^2 + v^2$, zato $s = \sqrt{r^2 + v^2}$.« -/
theorem stranica (r v s : ℝ) (hs : 0 ≤ s) : s ^ 2 = r ^ 2 + v ^ 2 ↔ s = √(r ^ 2 + v ^ 2) := by
  constructor
  · intro h
    rw [← h, Real.sqrt_sq hs]
  · intro h
    rw [h, Real.sq_sqrt (by positivity)]

/-- Predpostavka `stranica` se da izpolniti (s = 25). -/
example := stranica 7 24 25 (by norm_num)

/-- Razlaga 2: s = √(7² + 24²) = √625 = 25 cm.
trditev: MAT-OS-9/stozec#stranica-megafona
besedilo: »Pitagorov izrek da $s = \sqrt{7^2 + 24^2} = \sqrt{625} = 25\,\text{cm}$.« -/
theorem stranica_megafona : √((7:ℝ) ^ 2 + 24 ^ 2) = 25 := by
  calc √((7:ℝ) ^ 2 + 24 ^ 2) = √625 := by norm_num
    _ = 25 := by rw [show (625:ℝ) = 25 ^ 2 by norm_num]; exact koren_kvadrata 25 (by norm_num)

/-- Razlaga 2: stranica s (razdalja vrha (0, v) od poljubne točke p roba osnovne ploskve) zadošča s² = r² + v².
trditev: MAT-OS-9/stozec#stranica-kvadrat
besedilo: »$$s^2 = r^2 + v^2$$« -/
theorem stranica_kvadrat (r v : ℝ) (p : Ravnina) (hp : ‖p‖ = r) : razd (0, v) (p, 0) ^ 2 = r ^ 2 + v ^ 2 := by
  rw [razd, Real.sq_sqrt (by positivity)]; simp [hp]
/-- Predpostavka trditve `stranica_kvadrat` se da izpolniti (r = 7, v = 24). -/
example := stranica_kvadrat 7 24 (EuclideanSpace.single 0 7) (by simp)

/-- Pogoste napake 3: pri r, v > 0 je s = √(r² + v²) < r + v (stranic ne seštevamo).
trditev: MAT-OS-9/stozec#stranica-manj-od-vsote
besedilo: »zato velja $s = \sqrt{r^2 + v^2}$, kar je manj kot $r + v$« -/
theorem stranica_manj_od_vsote (r v : ℝ) (hr : 0 < r) (hv : 0 < v) : √(r ^ 2 + v ^ 2) < r + v := by
  rw [Real.sqrt_lt' (by linarith)]
  nlinarith

/-- Predpostavki `stranica_manj_od_vsote` se dasta izpolniti (r = 7, v = 24). -/
example := stranica_manj_od_vsote 7 24 (by norm_num) (by norm_num)

/-- Pogoste napake 3: kateto dobimo z odštevanjem: pri s² = r² + v² in v ≥ 0 je v = √(s² − r²).
trditev: MAT-OS-9/stozec#kateta
besedilo: »Ko iščeš kateto ($v$ ali $r$), pod korenom odštevaš.« -/
theorem kateta (r v s : ℝ) (hv : 0 ≤ v) (h : s ^ 2 = r ^ 2 + v ^ 2) : v = √(s ^ 2 - r ^ 2) := by
  rw [h, show r ^ 2 + v ^ 2 - r ^ 2 = v ^ 2 by ring, Real.sqrt_sq hv]

/-- Predpostavke `kateta` se dajo izpolniti (r = 6, v = 8, s = 10). -/
example := kateta 6 8 10 (by norm_num) (by norm_num)

/-! ## Razlaga 3: plašč -/

/-- Razlaga 3: vsaka točka roba odprtine (r = 7, v = 24) je od vrha oddaljena 25, zato je polmer izseka 25; lok izseka je
dolg toliko kot obseg odprtine, 2π · 7 = 14π, natanko pri kotu 100,8°, in ploščina plašča je ploščina tega izseka.
trditev: MAT-OS-9/stozec#megafon-izsek
besedilo: »Njegov polmer je stranica $s = 25\,\text{cm}$, saj vsaka točka roba odprtine leži $25\,\text{cm}$ od vrha. Lok izseka se ovije okoli odprtine, zato je dolg toliko kot njen obseg: $2\pi \cdot 7 = 14\pi\,\text{cm}$« -/
theorem megafon_izsek : (∀ p : Ravnina, ‖p‖ = 7 → razd (0, 24) (p, 0) = 25) ∧
    (∀ α : ℝ, lok 25 (st α) = 2 * π * 7 ↔ α = 100.8) ∧ plStozca 7 25 = (MeasureTheory.volume (izsek 25 (st 100.8))).toReal ∧
    2 * π * 7 = 14 * π := by
  refine ⟨(mere 7 24 25 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1, fun α => ?_, ?_, by ring⟩
  · have hp := Real.pi_pos
    unfold lok st
    constructor
    · intro h
      have : π * (α - 100.8) = 0 := by linarith
      rcases mul_eq_zero.mp this with h | h
      · exact absurd h hp.ne'
      · linarith
    · rintro rfl; ring
  · unfold plStozca st; congr 3; ring

/-- Zgled za `megafon_izsek`: točka (7, 0) roba. -/
example := megafon_izsek.1 (EuclideanSpace.single 0 7) (by simp)

/-- Razlaga 3: lok 2π·7 = 14π, obseg kroga 2π·25 = 50π, ploščina π·25² = 625π, delež 14π/50π = 14/50 =
7/25, ploščina izseka 7/25·625π = 175π, kot 7/25·360° = 100,8°.
trditev: MAT-OS-9/stozec#megafon-plasc
besedilo: »Cel krog s polmerom $25\,\text{cm}$ ima obseg $50\pi\,\text{cm}$ in ploščino $625\pi\,\text{cm}^2$. Izsek ima lok $14\pi$ od $50\pi$, torej je $\frac{14}{50} = \frac{7}{25}$ celega kroga.« -/
theorem megafon_plasc :
    2 * π * 7 = 14 * π ∧ 2 * π * 25 = 50 * π ∧ π * 25 ^ 2 = 625 * π ∧ (14 * π) / (50 * π) = 14 / 50 ∧
      (14:ℝ) / 50 = 7 / 25 ∧ 7 / 25 * (625 * π) = 175 * π ∧ (7:ℝ) / 25 * 360 = 100.8 := by
  have hp : π ≠ 0 := Real.pi_ne_zero
  refine ⟨by ring, by ring, by ring, ?_, by norm_num, by ring, by norm_num⟩
  rw [mul_div_mul_right _ _ hp]

/-- Razlaga 3: 175π ≈ 549,78 cm² (|175π − 549,78| < 0,005).
trditev: MAT-OS-9/stozec#megafon-plasc-priblizek
besedilo: »Njegova ploščina je $\frac{7}{25} \cdot 625\pi = 175\pi \approx 549{,}78\,\text{cm}^2$.« -/
theorem megafon_plasc_priblizek : |175 * π - 549.78| < 0.005 := by
  rw [abs_lt]
  constructor <;> linarith [Real.pi_gt_d6, Real.pi_lt_d6]

/-- Razlaga 3: plašč je r/s celega kroga s polmerom s: lok 2πr je r/s obsega 2πs, in (r/s)·πs² = πrs
(pri s ≠ 0).
trditev: MAT-OS-9/stozec#plasc
besedilo: »Lok izseka je $2\pi r$, obseg celega kroga pa $2\pi s$. Izsek je zato vedno $\frac{r}{s}$ celega kroga s polmerom $s$. Ploščina plašča je zato $\frac{r}{s} \cdot \pi s^2$, kar se okrajša v $$\mathrm{pl} = \pi r s$$« -/
theorem plasc (r s : ℝ) (hs : s ≠ 0) : r / s * (2 * π * s) = 2 * π * r ∧ r / s * (π * s ^ 2) = π * r * s := by
  constructor <;> field_simp

/-- Predpostavka `plasc` se da izpolniti (s = 25). -/
example := plasc 7 25 (by norm_num)

/-- Razlaga 3: ploščina plašča (izseka s polmerom s in lokom 2πr) je πrs.
trditev: MAT-OS-9/stozec#plasc-obrazec
besedilo: »$$\mathrm{pl} = \pi r s$$« -/
theorem plasc_obrazec (r v s : ℝ) (hr : 0 < r) (hv : 0 < v) (hs : 0 ≤ s) (e : s ^ 2 = r ^ 2 + v ^ 2) :
    plStozca r s = π * r * s := (mere r v s hr hv hs e).2.1
/-- Predpostavke trditve `plasc_obrazec` se dajo izpolniti (megafon). -/
example := plasc_obrazec 7 24 25 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 3: izsek s polmerom s in kotom α stopinj ima lok 2πr natanko pri α = (r/s)·360°; to je kot izseka v plašču.
trditev: MAT-OS-9/stozec#kot-obrazec
besedilo: »$$\alpha = \frac{r}{s} \cdot 360^\circ$$« -/
theorem kot_obrazec (r s α : ℝ) (hs : 0 < s) : (lok s (st α) = 2 * π * r ↔ α = r / s * 360) ∧
    st (r / s * 360) = 2 * π * r / s := by
  have hp := pi_pos
  unfold lok st
  refine ⟨⟨fun h => ?_, fun h => by rw [h]; field_simp; ring⟩, by field_simp; ring⟩
  have h2 : π * (s * α) = π * (360 * r) := by linarith [show s * (α * π / 180) * 180 = π * (s * α) by ring]
  have := mul_left_cancel₀ hp.ne' h2
  field_simp; linarith
/-- Predpostavka trditve `kot_obrazec` se da izpolniti. -/
example := kot_obrazec 6 10 216 (by norm_num)

/-- Razlaga 3: stožec ima spodaj krog s ploščino O, pri vrhu pa presek s ploščino 0, zato je v površini le ena osnovna ploskev:
površina zaprtega stožca (osnovni krog in plašč) je πr² + πrs.
trditev: MAT-OS-9/stozec#povrsina-obrazec
besedilo: »$$P = \pi r^2 + \pi r s$$« -/
theorem povrsina_obrazec (r v s : ℝ) (hr : 0 < r) (hv : 0 < v) (hs : 0 ≤ s) (e : s ^ 2 = r ^ 2 + v ^ 2) :
    Pl (presek (stozec r v) 0) = Pl (krog r) ∧ Pl (presek (stozec r v) v) = 0 ∧
    povStozca r s = Pl (krog r) + plStozca r s ∧ povStozca r s = π * r ^ 2 + π * r * s := by
  have q := fun h hh => (ploscina_preseka (krog_komp r) 0 hv (h := h) hh).2
  refine ⟨?_, ?_, rfl, (mere r v s hr hv hs e).2.2.1⟩
  · rw [Pl, stozec, q 0 ⟨le_rfl, hv.le⟩, sub_zero, div_self hv.ne', one_pow, mul_one]; exact ENNReal.toReal_ofReal (show 0 ≤ Pl (krog r) from ENNReal.toReal_nonneg)
  · rw [Pl, stozec, q v ⟨hv.le, le_rfl⟩, sub_self]; simp
/-- Predpostavke trditve `povrsina_obrazec` se dajo izpolniti. -/
example := povrsina_obrazec 7 24 25 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 3 in Primer 3: lok izseka (α/360)·2πs je enak obsegu osnovne ploskve 2πr natanko tedaj, ko je
α = (r/s)·360 (pri s ≠ 0).
trditev: MAT-OS-9/stozec#kot-izseka
besedilo: »Razgrnjen plašč je krožni izsek s polmerom $s$ in lokom $2\pi r$; središčni kot je $\alpha = \frac{r}{s} \cdot 360^\circ$.« -/
theorem kot_izseka (r s α : ℝ) (hs : s ≠ 0) : α / 360 * (2 * π * s) = 2 * π * r ↔ α = r / s * 360 := by
  have hp : π ≠ 0 := Real.pi_ne_zero
  constructor
  · intro h
    field_simp
    field_simp at h
    linarith
  · rintro rfl
    field_simp

/-- Predpostavka `kot_izseka` se da izpolniti (s = 10). -/
example := kot_izseka 6 10 216 (by norm_num)

/-- Razlaga 3 in Povzetek: površina zaprtega stožca je osnovna ploskev plus plašč, πr² + πrs = πr(r + s).
pomozno – razstavljena oblika πr(r + s) v lekciji ni zapisana; lekcija ima le P = πr² + πrs (definicija) -/
theorem povrsina (r s : ℝ) : π * r ^ 2 + π * r * s = π * r * (r + s) := by ring

/-- Razlaga 3, Premisli: pri istem r > 0 manjša višina (0 ≤ v₁ < v₂) da manjšo stranico in zato večji delež
r/s (večji središčni kot).
trditev: MAT-OS-9/stozec#splosceni
besedilo: »Pri manjši višini se zmanjša stranica $s$, polmer $r$ pa ostane. Razmerje $\frac{r}{s}$ se poveča, zato se poveča tudi središčni kot.« -/
theorem splosceni (r v₁ v₂ : ℝ) (hr : 0 < r) (hv₁ : 0 ≤ v₁) (hv : v₁ < v₂) :
    √(r ^ 2 + v₁ ^ 2) < √(r ^ 2 + v₂ ^ 2) ∧ r / √(r ^ 2 + v₂ ^ 2) < r / √(r ^ 2 + v₁ ^ 2) := by
  have hlt : √(r ^ 2 + v₁ ^ 2) < √(r ^ 2 + v₂ ^ 2) :=
    Real.sqrt_lt_sqrt (by positivity) (by nlinarith)
  have hpos : 0 < √(r ^ 2 + v₁ ^ 2) := Real.sqrt_pos.mpr (by positivity)
  exact ⟨hlt, div_lt_div_of_pos_left hr hpos hlt⟩

/-- Predpostavke `splosceni` se dajo izpolniti (r = 7, v₁ = 10, v₂ = 24). -/
example := splosceni 7 10 24 (by norm_num) (by norm_num) (by norm_num)

/-- Pogoste napake 5: pri r > 0 in v > 0 je r < s, zato r/s < 1 in (r/s)·360° < 360° (izsek manjši od
kroga), obrnjeni ulomek s/r·360° pa je > 360°.
trditev: MAT-OS-9/stozec#kot-manj-od-360
besedilo: »Učenec računa $\frac{s}{r} \cdot 360^\circ$ in dobi več kot $360^\circ$. Ker je $r < s$, je izsek vedno manjši od celega kroga: $\alpha = \frac{r}{s} \cdot 360^\circ$.« -/
theorem kot_manj_od_360 (r v : ℝ) (hr : 0 < r) (hv : 0 < v) :
    r < √(r ^ 2 + v ^ 2) ∧ r / √(r ^ 2 + v ^ 2) * 360 < 360 ∧ 360 < √(r ^ 2 + v ^ 2) / r * 360 := by
  have hs : r < √(r ^ 2 + v ^ 2) := by
    rw [Real.lt_sqrt hr.le]
    nlinarith
  have hspos : 0 < √(r ^ 2 + v ^ 2) := by linarith
  refine ⟨hs, ?_, ?_⟩
  · have : r / √(r ^ 2 + v ^ 2) < 1 := (div_lt_one hspos).mpr hs
    linarith
  · have : 1 < √(r ^ 2 + v ^ 2) / r := (one_lt_div hr).mpr hs
    linarith

/-- Predpostavki `kot_manj_od_360` se dasta izpolniti (r = 9, v = 12). -/
example := kot_manj_od_360 9 12 (by norm_num) (by norm_num)

/-! ## Razlaga 4: prostornina -/

/-- Razlaga 4: valj π·7²·24 = 1176π, stožec 1176π/3 = 392π.
trditev: MAT-OS-9/stozec#megafon-prostornina
besedilo: »Ta ima prostornino $\pi \cdot 7^2 \cdot 24 = 1176\pi\,\text{cm}^3$.« -/
theorem megafon_prostornina : π * 7 ^ 2 * 24 = 1176 * π ∧ 1176 * π / 3 = 392 * π := by
  constructor <;> ring

/-- Razlaga 4: 392π ≈ 1231,50 cm³ (|392π − 1231,50| < 0,005), malo več kot liter (1000 cm³ < 392π < 1300 cm³).
trditev: MAT-OS-9/stozec#megafon-prostornina-priblizek
besedilo: »Stožec ima torej tretjino prostornine valja: $1176\pi : 3 = 392\pi \approx 1231{,}50\,\text{cm}^3$, kar je malo več kot liter.« -/
theorem megafon_prostornina_priblizek : |392 * π - 1231.50| < 0.005 ∧ 1000 < 392 * π ∧ 392 * π < 1300 := by
  refine ⟨?_, by linarith [Real.pi_gt_d6], by linarith [Real.pi_lt_d6]⟩
  rw [abs_lt]
  constructor <;> linarith [Real.pi_gt_d6, Real.pi_lt_d6]

/-- Razlaga 4, Pogoste napake 2: trikrat prelit stožec napolni valj: 3·(πr²v/3) = πr²v; stožec je tretjina
valja.
pomozno – izrek je le račun 3·(πr²v/3) = πr²v; lekcija trdi geometrijsko »stožec ima tretjino valja« (to dokaže prostornina_integral) -/
theorem tretjina_valja (r v : ℝ) : 3 * (π * r ^ 2 * v / 3) = π * r ^ 2 * v := by ring

/-- Razlaga 4, Z analogijo: V = πr²v/3 je O·v/3 z O = πr² (kot pri piramidi).
trditev: MAT-OS-9/stozec#kot-piramida
besedilo: »To je ista zveza kot pri piramidi, $V = \frac{O \cdot v}{3}$, le da je osnovna ploskev krog.« -/
theorem kot_piramida (r v : ℝ) : π * r ^ 2 * v / 3 = (π * r ^ 2) * v / 3 := rfl

/-- Razlaga 4, Premisli: stožec s trikratno višino ima prostornino valja: π r²·(3v)/3 = πr²v.
trditev: MAT-OS-9/stozec#trikrat-visji
besedilo: »Enako veliko. Tretjina in trikrat večja višina se izničita: $\frac{\pi r^2 \cdot 3v}{3} = \pi r^2 v$.« -/
theorem trikrat_visji (r v : ℝ) : π * r ^ 2 * (3 * v) / 3 = π * r ^ 2 * v := by ring

/-- Bolj natančno (zakaj tretjina; drug dokaz kot v lekciji): prerez stožca na višini t od vrha je krog s
polmerom rt/v; vsota (integral) ploščin prerezov je ∫₀^v π(rt/v)² dt = πr²v/3 (pri v ≠ 0).
trditev: MAT-OS-9/stozec#prostornina
besedilo: »$$V = \frac{\pi r^2 v}{3}$$« -/
theorem prostornina_integral (r v : ℝ) (hv : v ≠ 0) :
    ∫ t in (0:ℝ)..v, π * (r * t / v) ^ 2 = π * r ^ 2 * v / 3 := by
  have h : ∀ t : ℝ, π * (r * t / v) ^ 2 = (π * r ^ 2 / v ^ 2) * t ^ 2 := fun t => by
    field_simp
  simp_rw [h]
  rw [intervalIntegral.integral_const_mul, integral_pow]
  field_simp
  ring

/-- Predpostavka `prostornina_integral` se da izpolniti (v = 24). -/
example := prostornina_integral 7 24 (by norm_num)

/-- Razlaga 7: 1000 cm³ = 1 l, zato 392π cm³ = 392π/1000 l > 1 l.
trditev: MAT-OS-9/stozec#enote
besedilo: »kar je malo več kot liter« -/
theorem enote : 392 * π / 1000 > 1 := by
  rw [gt_iff_lt, one_lt_div (by norm_num)]
  linarith [Real.pi_gt_d6]

/-! ## Razlaga 5: stožec kot vrtenina -/

/-- Povzetek (vrtenina): stožec so natanko točke, ki jih opiše pravokotni trikotnik z oglišči (0, 0), (r, 0), (0, v) pri vrtenju
okoli katete na osi: točka (ρ, h) gre v (ρ·e, h) za vsako smer e. Kateta ob osi je v, druga r, hipotenuza s = √(r² + v²).
trditev: MAT-OS-9/stozec#vrtenina
besedilo: »Stožec je vrtenina: pravokotni trikotnik zavrtimo okoli katete. Kateta ob osi je $v$, druga kateta $r$, hipotenuza $s$.« -/
theorem vrtenina (r v : ℝ) (hr : 0 < r) (hv : 0 < v) :
    stozec r v = {x | ∃ ρ h : ℝ, 0 ≤ ρ ∧ 0 ≤ h ∧ ρ / r + h / v ≤ 1 ∧ ∃ e : Ravnina, ‖e‖ = 1 ∧ x = (ρ • e, h)} ∧
    ∀ p : Ravnina, ‖p‖ = r → razd (0, v) (p, 0) = √(r ^ 2 + v ^ 2) := by
  refine ⟨?_, (mere r v _ hr hv (Real.sqrt_nonneg _) (Real.sq_sqrt (by positivity))).1⟩
  ext x
  rw [mem_stozec hr.le hv, Set.mem_ofPred_eq]
  have key : ∀ ρ h : ℝ, ρ / r + h / v ≤ 1 ↔ ρ * v ≤ r * (v - h) := fun ρ h => by
    rw [div_add_div _ _ hr.ne' hv.ne', div_le_one (by positivity)]
    constructor <;> intro k <;> linarith
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨‖x.1‖, x.2, norm_nonneg _, h2.1, (key _ _).2 h1, ?_⟩
    by_cases h0 : x.1 = 0
    · exact ⟨EuclideanSpace.single 0 1, by simp, Prod.ext (by simp [h0]) rfl⟩
    · refine ⟨‖x.1‖⁻¹ • x.1, ?_, Prod.ext ?_ rfl⟩
      · rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.2 h0)]
      · simp only [smul_smul, mul_inv_cancel₀ (norm_ne_zero_iff.2 h0), one_smul]
  · rintro ⟨ρ, h, h1, h2, h3, e, he, rfl⟩
    have k := (key _ _).1 h3
    refine ⟨by simpa only [norm_smul, he, mul_one, Real.norm_of_nonneg h1] using k, h2, ?_⟩
    have := mul_nonneg h1 hv.le
    by_contra q; push Not at q
    simp only at q
    nlinarith [mul_pos hr (sub_pos.2 q)]
/-- Predpostavke trditve `vrtenina` se dajo izpolniti (megafon). -/
example := (vrtenina 7 24 (by norm_num) (by norm_num)).2 (EuclideanSpace.single 0 7) (by simp)

/-! ## Razlaga 6 in Bolj natančno: enakostranični stožec -/

/-- Trikotnik z oglišči (−r, 0), (r, 0), (0, v) kot množica točk.
pomozno -/
theorem trikotnik (r v : ℝ) (hr : 0 < r) (hv : 0 < v) :
    convexHull ℝ {((-r, 0) : ℝ × ℝ), (r, 0), (0, v)} = {q | |q.1| * v ≤ r * (v - q.2) ∧ q.2 ∈ Set.Icc 0 v} := by
  have hK := convex_convexHull ℝ {((-r, 0) : ℝ × ℝ), (r, 0), (0, v)}
  have m1 := subset_convexHull ℝ {((-r, 0) : ℝ × ℝ), (r, 0), (0, v)} (Set.mem_insert _ _)
  have m2 := subset_convexHull ℝ {((-r, 0) : ℝ × ℝ), (r, 0), (0, v)} (Set.mem_insert_of_mem _ (Set.mem_insert _ _))
  have m3 := subset_convexHull ℝ {((-r, 0) : ℝ × ℝ), (r, 0), (0, v)}
    (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_singleton _)))
  apply Set.Subset.antisymm
  · refine convexHull_min ?_ ?_
    · rintro q (rfl | rfl | rfl)
      · exact ⟨by simp [abs_of_pos hr], le_rfl, hv.le⟩
      · exact ⟨by simp [abs_of_pos hr], le_rfl, hv.le⟩
      · exact ⟨by simp, hv.le, le_rfl⟩
    · rintro ⟨x, y⟩ ⟨p1, p2, p3⟩ ⟨x', y'⟩ ⟨q1, q2, q3⟩ α β hα hβ hab
      simp only [Set.mem_ofPred_eq, Prod.smul_mk, Prod.mk_add_mk, smul_eq_mul, Set.mem_Icc] at *
      have t : |α * x + β * x'| ≤ α * |x| + β * |x'| := by
        have := abs_add_le (α * x) (β * x')
        rwa [abs_mul, abs_mul, abs_of_nonneg hα, abs_of_nonneg hβ] at this
      have i1 := mul_le_mul_of_nonneg_left p1 hα
      have i2 := mul_le_mul_of_nonneg_left q1 hβ
      have i3 := mul_le_mul_of_nonneg_left p3 hα
      have i4 := mul_le_mul_of_nonneg_left q3 hβ
      have s1 : α * v + β * v = v := by rw [← add_mul, hab, one_mul]
      refine ⟨?_, by positivity, by linarith⟩
      have i5 := mul_le_mul_of_nonneg_right t hv.le
      have s2 : r * (v - (α * y + β * y')) = α * (r * (v - y)) + β * (r * (v - y')) := by
        linear_combination (-r) * s1
      rw [s2]; linarith
  · rintro ⟨x, y⟩ ⟨p1, p2, p3⟩
    simp only at p1 p2 p3
    have g1 : 0 ≤ 1 - y / v := sub_nonneg.2 ((div_le_one hv).2 p3)
    have g2 : 0 ≤ y / v := div_nonneg p2 hv.le
    have k := abs_le.1 (show |x| ≤ r * (1 - y / v) by
      rw [show r * (1 - y / v) = r * (v - y) / v by field_simp, le_div_iff₀ hv]; exact p1)
    have ds : ∀ D x : ℝ, 0 < D → (D - x) / (2 * D) + (D + x) / (2 * D) = 1 := fun D x h => by field_simp; ring
    have L := hK m1 m3 g1 g2 (by ring)
    have R := hK m2 m3 g1 g2 (by ring)
    rcases eq_or_lt_of_le g1 with e | e
    · rw [← e, mul_zero, neg_zero] at k
      have hy : y = v := by field_simp at e; linarith
      rw [show x = 0 from le_antisymm k.2 k.1, hy]; exact m3
    · have d : 0 < r * (1 - y / v) := mul_pos hr e
      have t := hK L R (a := (r * (1 - y / v) - x) / (2 * (r * (1 - y / v)))) (b := (r * (1 - y / v) + x) / (2 * (r * (1 - y / v))))
        (div_nonneg (by linarith) (by linarith)) (div_nonneg (by linarith) (by linarith)) (ds _ _ d)
      convert t using 1
      generalize hz : 1 - y / v = z at *
      have hy : y / v = 1 - z := by linarith
      have hy2 : y = (1 - z) * v := by rw [← hy]; field_simp
      simp only [Prod.smul_mk, Prod.mk_add_mk, smul_eq_mul, Prod.mk.injEq, hy]
      constructor
      · field_simp; ring
      · rw [hy2]; field_simp; ring

/-- Osni presek: ravnina skozi os v smeri e (točke (t·e, h)) prereže stožec v trikotniku z oglišči (−r, 0), (r, 0), (0, v);
osnovnica je 2r, kraka sta s = √(r² + v²). Vse tri stranice so enake natanko pri s = 2r.
trditev: MAT-OS-9/stozec#osni-presek
besedilo: »**6. Osni presek.** Ravnina skozi os prereže stožec v enakokraki trikotnik z osnovnico $2r$ in krakoma $s$. Če je ta trikotnik enakostraničen, je $s = 2r$ in stožec je **enakostraničen**.« -/
theorem osni_presek (r v : ℝ) (hr : 0 < r) (hv : 0 < v) (e : Ravnina) (he : ‖e‖ = 1) :
    {q : ℝ × ℝ | (q.1 • e, q.2) ∈ stozec r v} = convexHull ℝ {(-r, 0), (r, 0), (0, v)} ∧
    razd ((-r) • e, 0) (r • e, 0) = 2 * r ∧ razd (0, v) (r • e, 0) = √(r ^ 2 + v ^ 2) ∧
    razd (0, v) ((-r) • e, 0) = √(r ^ 2 + v ^ 2) ∧
    ((razd ((-r) • e, 0) (r • e, 0) = razd (0, v) (r • e, 0) ∧ razd (0, v) (r • e, 0) = razd (0, v) ((-r) • e, 0)) ↔
      √(r ^ 2 + v ^ 2) = 2 * r) := by
  have k1 : ‖r • e‖ = r := by rw [norm_smul, he, mul_one, Real.norm_of_nonneg hr.le]
  have k2 : ‖(-r) • e‖ = r := by rw [norm_smul, he, mul_one, norm_neg, Real.norm_of_nonneg hr.le]
  have k3 : razd ((-r) • e, 0) (r • e, 0) = 2 * r := by
    rw [razd, show ((-r) • e, (0:ℝ)).1 - (r • e, (0:ℝ)).1 = (-(2 * r)) • e by simp only; module, norm_smul, he, norm_neg,
      Real.norm_of_nonneg (by linarith : 0 ≤ 2 * r), mul_one]
    exact (congrArg _ (show (2 * r) ^ 2 + ((0:ℝ) - 0) ^ 2 = (2 * r) ^ 2 by ring)).trans (Real.sqrt_sq (by linarith))
  have k4 : ∀ p : Ravnina, ‖p‖ = r → razd (0, v) (p, 0) = √(r ^ 2 + v ^ 2) := (vrtenina r v hr hv).2
  refine ⟨?_, k3, k4 _ k1, k4 _ k2, ?_⟩
  · rw [trikotnik r v hr hv]; ext q
    rw [Set.mem_ofPred_eq, mem_stozec hr.le hv, norm_smul, he, mul_one, Real.norm_eq_abs]; rfl
  · rw [k3, k4 _ k1, k4 _ k2]
    exact ⟨fun h => h.1.symm, fun h => ⟨h.symm, rfl⟩⟩
/-- Predpostavke trditve `osni_presek` se dajo izpolniti (megafon). -/
example := osni_presek 7 24 (by norm_num) (by norm_num) (EuclideanSpace.single 0 1) (by simp)

/-- Povzetek: osni presek je enakokraki trikotnik (kraka od vrha do (r, 0) in (−r, 0) sta enaka), enakostraničen natanko
pri s = 2r.
trditev: MAT-OS-9/stozec#povzetek-osni-presek
besedilo: »Osni presek je enakokraki trikotnik; enakostranični stožec ima $s = 2r$.« -/
theorem povzetek_osni_presek (r v : ℝ) (hr : 0 < r) (hv : 0 < v) (e : Ravnina) (he : ‖e‖ = 1) :
    {q : ℝ × ℝ | (q.1 • e, q.2) ∈ stozec r v} = convexHull ℝ {(-r, 0), (r, 0), (0, v)} ∧
    razd (0, v) (r • e, 0) = razd (0, v) ((-r) • e, 0) ∧
    (razd ((-r) • e, 0) (r • e, 0) = razd (0, v) (r • e, 0) ↔ √(r ^ 2 + v ^ 2) = 2 * r) := by
  have h := osni_presek r v hr hv e he
  refine ⟨h.1, by rw [h.2.2.1, h.2.2.2.1], ?_⟩
  rw [h.2.1, h.2.2.1]; exact eq_comm
/-- Predpostavke trditve `povzetek_osni_presek` se dajo izpolniti. -/
example := povzetek_osni_presek 7 24 (by norm_num) (by norm_num) (EuclideanSpace.single 0 1) (by simp)

/-- 1 dm v cm. -/
noncomputable def dm : ℝ := 10

/-- Liter: prostornina kocke z robom 1 dm (v cm³). -/
noncomputable def liter : ℝ := Vol (kocka dm)

/-- Razlaga 7: v k-krat manjši enoti se površini pomnožita s k² (kvadratne enote), prostornina s k³ (kubične enote);
liter ima 1000 cm³.
trditev: MAT-OS-9/stozec#enote-k
besedilo: »Plašč in površina sta v $\text{cm}^2$, prostornina v $\text{cm}^3$, pri tem je $1000\,\text{cm}^3 = 1\,\text{l}$« -/
theorem enote_k (k r v s : ℝ) (hk : 0 < k) (hr : 0 < r) (hv : 0 < v) (hs : 0 ≤ s) (e : s ^ 2 = r ^ 2 + v ^ 2) :
    plStozca (k * r) (k * s) = k ^ 2 * plStozca r s ∧ povStozca (k * r) (k * s) = k ^ 2 * povStozca r s ∧
    Vol (stozec (k * r) (k * v)) = k ^ 3 * Vol (stozec r v) ∧ liter = 1000 := by
  have a := mere r v s hr hv hs e
  have b := mere (k * r) (k * v) (k * s) (mul_pos hk hr) (mul_pos hk hv) (mul_nonneg hk.le hs) (by rw [mul_pow, e]; ring)
  exact ⟨by rw [a.2.1, b.2.1]; ring, by rw [a.2.2.1, b.2.2.1]; ring, by rw [a.2.2.2, b.2.2.2]; ring,
    by rw [liter, vol_kocke (by norm_num [dm])]; norm_num [dm]⟩
/-- Predpostavke trditve `enote_k` se dajo izpolniti (m v cm). -/
example := enote_k 100 7 24 25 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 6, Bolj natančno: pri s = 2r (r > 0) je r/s = 1/2, kot (1/2)·360° = 180° (polkrog), plašč
πr·2r = 2πr², površina πr² + 2πr² = 3πr².
trditev: MAT-OS-9/stozec#enakostranicni
besedilo: »Ker je $s = 2r$, je $\frac{r}{s} = \frac{1}{2}$ in razgrnjen plašč je polkrog ($180^\circ$). Plašč je $\pi r \cdot 2r = 2\pi r^2$, površina pa $\pi r^2 + 2\pi r^2 = 3\pi r^2$.« -/
theorem enakostranicni (r : ℝ) (hr : 0 < r) :
    r / (2 * r) = 1 / 2 ∧ (1:ℝ) / 2 * 360 = 180 ∧ π * r * (2 * r) = 2 * π * r ^ 2 ∧
      π * r ^ 2 + 2 * π * r ^ 2 = 3 * π * r ^ 2 := by
  refine ⟨by field_simp, by norm_num, by ring, by ring⟩

/-- Predpostavka `enakostranicni` se da izpolniti (r = 1). -/
example := enakostranicni 5 (by norm_num)

/-- Povzetek: plašč πrs, površina πr² + πrs (r, v > 0, s = √(r² + v²)).
trditev: MAT-OS-9/stozec#povzetek-pl-p
besedilo: »Plašč: $\mathrm{pl} = \pi r s$. Površina: $P = \pi r^2 + \pi r s$.« -/
theorem povzetek_pl_P (r v s : ℝ) (hr : 0 < r) (hv : 0 < v) (hs : 0 ≤ s) (e : s ^ 2 = r ^ 2 + v ^ 2) :
    plStozca r s = π * r * s ∧ povStozca r s = π * r ^ 2 + π * r * s :=
  ⟨(mere r v s hr hv hs e).2.1, (mere r v s hr hv hs e).2.2.1⟩
/-- Predpostavke trditve `povzetek_pl_P` se dajo izpolniti. -/
example := povzetek_pl_P 8 6 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: prostornina stožca (mera telesa) je πr²v/3, tretjina valja z enako osnovno ploskvijo in višino.
trditev: MAT-OS-9/stozec#povzetek-v
besedilo: »Prostornina: $V = \dfrac{\pi r^2 v}{3}$, tretjina valja z enako osnovno ploskvijo in višino.« -/
theorem povzetek_V (r v : ℝ) (hr : 0 ≤ r) (hv : 0 < v) : Vol (stozec r v) = π * r ^ 2 * v / 3 ∧
    Vol (stozec r v) = Vol (valj r v) / 3 := by
  have h := vol_valja_stozca hr hv 0
  exact ⟨h.2, by rw [stozec, valj, h.1, h.2]⟩
/-- Predpostavki trditve `povzetek_V` se dasta izpolniti. -/
example := povzetek_V 7 24 (by norm_num) (by norm_num)

/-- Z analogijo: prizma in valj imata pri vrhu (višina v) enako velik presek O kot spodaj in prostornino O·v, piramida in stožec
se končata v vrhu (presek z ploščino 0) in imata O·v/3, za poljubno osnovno ploskev B; pri stožcu in valju je O = πr².
trditev: MAT-OS-9/stozec#analogija
besedilo: »Prizma in valj imata dve osnovni ploskvi in prostornino $O \cdot v$. Piramida in stožec imata eno osnovno ploskev in vrh, zato le tretjino: $\frac{O \cdot v}{3}$. Če znaš piramido, za stožec samo zamenjaš osnovno ploskev s krogom, $O = \pi r^2$.« -/
theorem analogija (B : Set Ravnina) (hB : IsCompact B) (r v : ℝ) (hr : 0 ≤ r) (hv : 0 < v) :
    Pl (presek (prizma B 0 v) v) = Pl B ∧ Vol (prizma B 0 v) = Pl B * v ∧ Pl (presek (piramida B 0 v) v) = 0 ∧
    Vol (piramida B 0 v) = Pl B * v / 3 ∧ Pl (krog r) = π * r ^ 2 ∧ Vol (valj r v) = Pl (krog r) * v ∧
    Vol (stozec r v) = Pl (krog r) * v / 3 := by
  have h := ploscina_preseka hB 0 hv (h := v) ⟨hv.le, le_rfl⟩
  refine ⟨?_, vol_prizme hB 0 hv, ?_, vol_piramide hB 0 hv, pl_krog hr, vol_prizme (krog_komp r) 0 hv,
    vol_piramide (krog_komp r) 0 hv⟩
  · rw [Pl, h.1, ENNReal.toReal_ofReal (show 0 ≤ Pl B from ENNReal.toReal_nonneg)]
  · rw [Pl, h.2]; simp
/-- Predpostavke trditve `analogija` se dajo izpolniti. -/
example := analogija (krog 5) (krog_komp 5) 7 24 (by norm_num) (by norm_num)

/-- Bolj natančno: V = O·v/3 velja za piramido z vsako mnogokotno osnovno ploskvijo (oglišča A) in enako za stožec.
trditev: MAT-OS-9/stozec#zakaj-tretjina
besedilo: »Za vsako tako piramido velja $V = \frac{O \cdot v}{3}$, zato velja tudi za stožec.« -/
theorem zakaj_tretjina {n : ℕ} (A : Fin n → Ravnina) (r v : ℝ) (hv : 0 < v) :
    Vol (piramida (convexHull ℝ (Set.range A)) 0 v) = Pl (convexHull ℝ (Set.range A)) * v / 3 ∧
    Vol (stozec r v) = Pl (krog r) * v / 3 :=
  ⟨vol_piramide ((Set.finite_range A).isCompact_convexHull (𝕜 := ℝ)) 0 hv, vol_piramide (krog_komp r) 0 hv⟩
/-- Predpostavka trditve `zakaj_tretjina` se da izpolniti (trikotna piramida). -/
example := zakaj_tretjina (![0, EuclideanSpace.single 0 3, EuclideanSpace.single 1 4]) 7 24 (by norm_num)

/-- Bolj natančno (ozki trikotniki): trikotnik z osnovnico 2πr in višino s ima ploščino 2πr·s/2 = πrs.
trditev: MAT-OS-9/stozec#ozki-trikotniki
besedilo: »Vsota ploščin je zato $\frac{2\pi r \cdot s}{2} = \pi r s$.« -/
theorem ozki_trikotniki (r s : ℝ) : 2 * π * r * s / 2 = π * r * s := by ring

/-! ## Rešeni primeri -/

/-- Primer 1 (formule): s² = r² + v², pl = πrs, α = (r/s)·360° (kot izseka z lokom 2πr) za vsak stožec.
trditev: MAT-OS-9/stozec#primer1-formule
besedilo: »$s^2 = r^2 + v^2$, $\mathrm{pl} = \pi r s$, $\alpha = \dfrac{r}{s} \cdot 360^\circ$« -/
theorem primer1_formule (r v s : ℝ) (hr : 0 < r) (hv : 0 < v) (hs : 0 ≤ s) (p : Ravnina) (hp : ‖p‖ = r)
    (h : razd (0, v) (p, 0) = s) (α : ℝ) :
    s ^ 2 = r ^ 2 + v ^ 2 ∧ plStozca r s = π * r * s ∧ (lok s (st α) = 2 * π * r ↔ α = r / s * 360) := by
  have e : s ^ 2 = r ^ 2 + v ^ 2 := by rw [← h]; exact stranica_kvadrat r v p hp
  exact ⟨e, (mere r v s hr hv hs e).2.1, (kot_obrazec r s α (by nlinarith)).1⟩
/-- Predpostavke trditve `primer1_formule` se dajo izpolniti (membrana). -/
example := primer1_formule 8 6 10 (by norm_num) (by norm_num) (by norm_num) (EuclideanSpace.single 0 8) (by simp)
  ((mere 8 6 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 _ (by simp)) 288

/-- Primer 1, korak 1: stranica membrane (razdalja vrha od roba) je √(8² + 6²) = √100 = 10.
trditev: MAT-OS-9/stozec#primer1-s
besedilo: »Plašč potrebuje stranico, zato jo najprej izračunamo: $s = \sqrt{8^2 + 6^2} = \sqrt{100} = 10\,\text{cm}$.« -/
theorem primer1_s : (∀ p : Ravnina, ‖p‖ = 8 → razd (0, 6) (p, 0) = 10) ∧ √((8:ℝ) ^ 2 + 6 ^ 2) = √100 ∧ √(100:ℝ) = 10 := by
  refine ⟨(mere 8 6 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1, by norm_num, ?_⟩
  rw [show (100:ℝ) = 10 ^ 2 by norm_num]; exact koren_kvadrata 10 (by norm_num)

/-- Zgled za `primer1_s`. -/
example := primer1_s.1 (EuclideanSpace.single 0 8) (by simp)

/-- Primer 1, korak 2: plašč membrane π · 8 · 10 = 80π ≈ 251,33.
trditev: MAT-OS-9/stozec#primer1-pl
besedilo: »Plašč: $\mathrm{pl} = \pi \cdot 8 \cdot 10 = 80\pi \approx 251{,}33\,\text{cm}^2$.« -/
theorem primer1_pl : plStozca 8 10 = π * 8 * 10 ∧ π * 8 * 10 = 80 * π ∧ |80 * π - 251.33| < 0.005 :=
  ⟨(mere 8 6 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.1, by ring,
    pribl (by norm_num) (by norm_num) (by norm_num)⟩

/-- Primer 1, korak 3: izsek s polmerom 10 ima lok 2π · 8 natanko pri kotu 8/10 · 360° = 288°.
trditev: MAT-OS-9/stozec#primer1-kot
besedilo: »Središčni kot: $\alpha = \dfrac{8}{10} \cdot 360^\circ = 288^\circ$.« -/
theorem primer1_kot (α : ℝ) : (lok 10 (st α) = 2 * π * 8 ↔ α = 8 / 10 * 360) ∧ (8:ℝ) / 10 * 360 = 288 :=
  ⟨(kot_obrazec 8 10 α (by norm_num)).1, by norm_num⟩

/-- Primer 1: s = √(8² + 6²) = √100 = 10; pl = π·8·10 = 80π; α = 8/10·360° = 288°.
trditev: MAT-OS-9/stozec#primer1
besedilo: »Izrežemo izsek s polmerom $10\,\text{cm}$ in kotom $288^\circ$.« -/
theorem primer1 :
    √((8:ℝ) ^ 2 + 6 ^ 2) = 10 ∧ π * 8 * 10 = 80 * π ∧ (8:ℝ) / 10 * 360 = 288 := by
  refine ⟨?_, by ring, by norm_num⟩
  calc √((8:ℝ) ^ 2 + 6 ^ 2) = √100 := by norm_num
    _ = 10 := by rw [show (100:ℝ) = 10 ^ 2 by norm_num]; exact koren_kvadrata 10 (by norm_num)

/-- Primer 1: 80π ≈ 251,33 cm² (|80π − 251,33| < 0,005), približno 251 cm².
trditev: MAT-OS-9/stozec#primer1-priblizek
besedilo: »Odgovor: v membrani je približno $251\,\text{cm}^2$ papirja.« -/
theorem primer1_priblizek : |80 * π - 251.33| < 0.005 ∧ |80 * π - 251| < 0.5 := by
  constructor <;> rw [abs_lt] <;> constructor <;> linarith [Real.pi_gt_d6, Real.pi_lt_d6]

/-- Primer 2 (formule): trikotnik s kateto v ob osi, drugo kateto r in hipotenuzo s se zavrti v stožec s prostornino πr²v/3 in
površino πr² + πrs.
trditev: MAT-OS-9/stozec#primer2-formule
besedilo: »$V = \dfrac{\pi r^2 v}{3}$, $P = \pi r^2 + \pi r s$; kateta ob osi je $v$, druga kateta je $r$, hipotenuza je $s$« -/
theorem primer2_formule (r v s : ℝ) (hr : 0 < r) (hv : 0 < v) (hs : 0 ≤ s) (e : s ^ 2 = r ^ 2 + v ^ 2) :
    Vol {x : Ravnina × ℝ | ∃ ρ h : ℝ, 0 ≤ ρ ∧ 0 ≤ h ∧ ρ / r + h / v ≤ 1 ∧ ∃ e : Ravnina, ‖e‖ = 1 ∧ x = (ρ • e, h)} =
      π * r ^ 2 * v / 3 ∧ povStozca r s = π * r ^ 2 + π * r * s ∧ ∀ p : Ravnina, ‖p‖ = r → razd (0, v) (p, 0) = s := by
  have h := mere r v s hr hv hs e
  exact ⟨by rw [← (vrtenina r v hr hv).1]; exact h.2.2.2, h.2.2.1, h.1⟩
/-- Predpostavke trditve `primer2_formule` se dajo izpolniti (kateti 5 in 12). -/
example := (primer2_formule 5 12 13 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2 (EuclideanSpace.single 0 5) (by simp)

/-- Primer 2, korak 1: s = √(5² + 12²) = √169 = 13.
trditev: MAT-OS-9/stozec#primer2-s
besedilo: »Hipotenuza je v obeh primerih stranica: $s = \sqrt{5^2 + 12^2} = \sqrt{169} = 13\,\text{cm}$.« -/
theorem primer2_s : √((5:ℝ) ^ 2 + 12 ^ 2) = 13 := by
  calc √((5:ℝ) ^ 2 + 12 ^ 2) = √169 := by norm_num
    _ = 13 := by rw [show (169:ℝ) = 13 ^ 2 by norm_num]; exact koren_kvadrata 13 (by norm_num)

/-- Stožca iz trikotnika s katetama 5 in 12: V₁ = π·5²·12/3 = 100π, P₁ = π·5² + π·5·13 = 25π + 65π = 90π, V₂ = π·12²·5/3 =
240π, P₂ = π·12² + π·12·13 = 144π + 156π = 300π.
pomozno – točne vrednosti; korake s približki in telesi citirajo primer2_V1, primer2_P1, primer2_V2 in primer2_P2 -/
theorem primer2 :
    π * 5 ^ 2 * 12 / 3 = 100 * π ∧ π * 5 ^ 2 + π * 5 * 13 = 25 * π + 65 * π ∧ 25 * π + 65 * π = 90 * π ∧
      π * 12 ^ 2 * 5 / 3 = 240 * π ∧ π * 12 ^ 2 + π * 12 * 13 = 144 * π + 156 * π ∧
      144 * π + 156 * π = 300 * π := by
  refine ⟨by ring, by ring, by ring, by ring, by ring, by ring⟩

/-- Primer 2, korak 2: os ob kateti 12: V₁ = π · 5² · 12 / 3 = 100π ≈ 314,16.
trditev: MAT-OS-9/stozec#primer2-v1
besedilo: »Os ob daljši kateti: $v = 12\,\text{cm}$, $r = 5\,\text{cm}$. $V_1 = \dfrac{\pi \cdot 5^2 \cdot 12}{3} = 100\pi \approx 314{,}16\,\text{cm}^3$.« -/
theorem primer2_V1 : Vol (stozec 5 12) = π * 5 ^ 2 * 12 / 3 ∧ π * 5 ^ 2 * 12 / 3 = 100 * π ∧ |100 * π - 314.16| < 0.005 :=
  ⟨(povzetek_V 5 12 (by norm_num) (by norm_num)).1, by ring, pribl (by norm_num) (by norm_num) (by norm_num)⟩

/-- Primer 2, korak 3: P₁ = π · 5² + π · 5 · 13 = 25π + 65π = 90π ≈ 282,74.
trditev: MAT-OS-9/stozec#primer2-p1
besedilo: »$P_1 = \pi \cdot 5^2 + \pi \cdot 5 \cdot 13 = 25\pi + 65\pi = 90\pi \approx 282{,}74\,\text{cm}^2$.« -/
theorem primer2_P1 : povStozca 5 13 = π * 5 ^ 2 + π * 5 * 13 ∧ π * 5 ^ 2 + π * 5 * 13 = 25 * π + 65 * π ∧
    25 * π + 65 * π = 90 * π ∧ |90 * π - 282.74| < 0.005 :=
  ⟨(mere 5 12 13 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2.1, by ring, by ring,
    pribl (by norm_num) (by norm_num) (by norm_num)⟩

/-- Primer 2, korak 4: os ob kateti 5: V₂ = π · 12² · 5 / 3 = 240π ≈ 753,98.
trditev: MAT-OS-9/stozec#primer2-v2
besedilo: »Os ob krajši kateti: vlogi se zamenjata, $v = 5\,\text{cm}$, $r = 12\,\text{cm}$. $V_2 = \dfrac{\pi \cdot 12^2 \cdot 5}{3} = 240\pi \approx 753{,}98\,\text{cm}^3$.« -/
theorem primer2_V2 : Vol (stozec 12 5) = π * 12 ^ 2 * 5 / 3 ∧ π * 12 ^ 2 * 5 / 3 = 240 * π ∧ |240 * π - 753.98| < 0.005 :=
  ⟨(povzetek_V 12 5 (by norm_num) (by norm_num)).1, by ring, pribl (by norm_num) (by norm_num) (by norm_num)⟩

/-- Primer 2, korak 5: P₂ = π · 12² + π · 12 · 13 = 144π + 156π = 300π ≈ 942,48.
trditev: MAT-OS-9/stozec#primer2-p2
besedilo: »$P_2 = \pi \cdot 12^2 + \pi \cdot 12 \cdot 13 = 144\pi + 156\pi = 300\pi \approx 942{,}48\,\text{cm}^2$.« -/
theorem primer2_P2 : povStozca 12 13 = π * 12 ^ 2 + π * 12 * 13 ∧ π * 12 ^ 2 + π * 12 * 13 = 144 * π + 156 * π ∧
    144 * π + 156 * π = 300 * π ∧ |300 * π - 942.48| < 0.005 :=
  ⟨(mere 12 5 13 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2.1, by ring, by ring,
    pribl (by norm_num) (by norm_num) (by norm_num)⟩

/-- Primer 2, približki: 100π ≈ 314,16, 90π ≈ 282,74, 240π ≈ 753,98, 300π ≈ 942,48 (na 0,005); v odgovoru
≈ 314, 283, 754, 942 (na 0,5); drugi stožec je večji (240π > 100π, 300π > 90π).
trditev: MAT-OS-9/stozec#primer2-odgovor
besedilo: »prvi stožec ima $V_1 \approx 314\,\text{cm}^3$ in $P_1 \approx 283\,\text{cm}^2$, drugi $V_2 \approx 754\,\text{cm}^3$ in $P_2 \approx 942\,\text{cm}^2$. Drugi je večji« -/
theorem primer2_priblizki :
    |100 * π - 314.16| < 0.005 ∧ |90 * π - 282.74| < 0.005 ∧ |240 * π - 753.98| < 0.005 ∧
      |300 * π - 942.48| < 0.005 ∧ |100 * π - 314| < 0.5 ∧ |90 * π - 283| < 0.5 ∧ |240 * π - 754| < 0.5 ∧
      |300 * π - 942| < 0.5 ∧ 100 * π < 240 * π ∧ 90 * π < 300 * π := by
  have h1 := Real.pi_gt_d6
  have h2 := Real.pi_lt_d6
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, by linarith, by linarith⟩ <;> rw [abs_lt] <;> constructor <;>
    linarith

/-- Primer 3 (formule): izsek s polmerom s in kotom α ima lok (α/360)·2πs; ta je enak obsegu 2πr natanko pri r = (α/360)·s; nato
s² = r² + v² in V = πr²v/3.
trditev: MAT-OS-9/stozec#primer3-formule
besedilo: »lok izseka $l = \dfrac{\alpha}{360^\circ} \cdot 2\pi s$, ta je enak obsegu osnovne ploskve $2\pi r$; nato $s^2 = r^2 + v^2$ in $V = \dfrac{\pi r^2 v}{3}$« -/
theorem primer3_formule (r v s α : ℝ) (hr : 0 < r) (hv : 0 < v) (hs : 0 ≤ s) (e : s ^ 2 = r ^ 2 + v ^ 2) :
    lok s (st α) = α / 360 * (2 * π * s) ∧ (lok s (st α) = 2 * π * r ↔ r = α / 360 * s) ∧
    (∀ p : Ravnina, ‖p‖ = r → razd (0, v) (p, 0) = s) ∧ Vol (stozec r v) = π * r ^ 2 * v / 3 := by
  have hp := pi_pos
  have h1 : lok s (st α) = α / 360 * (2 * π * s) := by unfold lok st; ring
  refine ⟨h1, ?_, (mere r v s hr hv hs e).1, (mere r v s hr hv hs e).2.2.2⟩
  rw [h1]
  exact ⟨fun h => mul_left_cancel₀ (by positivity : (2 * π) ≠ 0) (by linarith), fun h => by rw [h]; ring⟩
/-- Predpostavke trditve `primer3_formule` se dajo izpolniti (rog). -/
example := (primer3_formule 6 8 10 216 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2.1 (EuclideanSpace.single 0 6)
  (by simp)

/-- Primer 3, korak 1: izsek s polmerom 10 in kotom 216° je razgrnjen plašč stožca s polmerom 6 in stranico 10: vsaka točka
roba osnovne ploskve je od vrha oddaljena 10.
trditev: MAT-OS-9/stozec#primer3-s
besedilo: »Polmer izseka postane stranica stožca: $s = 10\,\text{cm}$.« -/
theorem primer3_s : izsek 10 (st 216) = izsek 10 (2 * π * 6 / 10) ∧ (∀ z ∈ izsek 10 (st 216), ‖z‖ < 10) ∧
    ∀ p : Ravnina, ‖p‖ = 6 → razd (0, 8) (p, 0) = 10 :=
  ⟨by congr 1; unfold st; ring, fun _ h => h.2.1, (mere 6 8 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1⟩

/-- Zgled za `primer3_s`. -/
example := primer3_s.2.2 (EuclideanSpace.single 0 6) (by simp)

/-- Primer 3, korak 2: lok izseka s polmerom 10 in kotom 216° je 216/360 · 2π · 10 = 12π.
trditev: MAT-OS-9/stozec#primer3-dolzina-loka
besedilo: »Lok izseka: $l = \dfrac{216}{360} \cdot 2\pi \cdot 10 = 12\pi\,\text{cm}$.« -/
theorem primer3_dolzina_loka : lok 10 (st 216) = 216 / 360 * (2 * π) * 10 ∧ 216 / 360 * (2 * π) * 10 = 12 * π :=
  ⟨by unfold lok st; ring, by ring⟩

/-- Primer 3, koraki 1–3: l = 216/360·2π·10 = 12π; 2πr = 12π ⇔ r = 6.
trditev: MAT-OS-9/stozec#primer3-lok
besedilo: »Lok izseka: $l = \dfrac{216}{360} \cdot 2\pi \cdot 10 = 12\pi\,\text{cm}$. 3. Lok se ovije okoli osnovne ploskve, zato je $2\pi r = 12\pi$ in $r = 6\,\text{cm}$.« -/
theorem primer3_lok (r : ℝ) : 216 / 360 * (2 * π * 10) = 12 * π ∧ (2 * π * r = 12 * π ↔ r = 6) := by
  have hp : 0 < π := Real.pi_pos
  refine ⟨by ring, ⟨fun h => ?_, fun h => by rw [h]; ring⟩⟩
  have : π * (2 * r - 12) = 0 := by linarith
  rcases mul_eq_zero.mp this with h' | h'
  · linarith
  · linarith

/-- Primer 3, korak 3: lok se ovije okoli osnovne ploskve natanko pri 2πr = 12π, to je pri r = 6.
trditev: MAT-OS-9/stozec#primer3-r
besedilo: »Lok se ovije okoli osnovne ploskve, zato je $2\pi r = 12\pi$ in $r = 6\,\text{cm}$.« -/
theorem primer3_r (r : ℝ) : (lok 10 (st 216) = 2 * π * r ↔ 2 * π * r = 12 * π) ∧ (2 * π * r = 12 * π ↔ r = 6) := by
  rw [primer3_dolzina_loka.1, primer3_dolzina_loka.2]; exact ⟨eq_comm, (primer3_lok r).2⟩

/-- Primer 3, Premisli: pri s = 10, r = 6 je višina v ≥ 0 natanko v = √(10² − 6²) = √64 = 8.
trditev: MAT-OS-9/stozec#primer3-visina
besedilo: »$v = \sqrt{10^2 - 6^2} = \sqrt{64} = 8\,\text{cm}$« -/
theorem primer3_visina (v : ℝ) (hv : 0 ≤ v) :
    ((10:ℝ) ^ 2 = 6 ^ 2 + v ^ 2 ↔ v = 8) ∧ √((10:ℝ) ^ 2 - 6 ^ 2) = √64 ∧ √(64:ℝ) = 8 := by
  refine ⟨⟨fun h => by nlinarith, fun h => by rw [h]; norm_num⟩, by norm_num, ?_⟩
  rw [show (64:ℝ) = 8 ^ 2 by norm_num]
  exact koren_kvadrata 8 (by norm_num)

/-- Predpostavka `primer3_visina` se da izpolniti (v = 8). -/
example := primer3_visina 8 (by norm_num)

/-- Primer 3, Premisli: V = π·6²·8/3 = 96π ≈ 301,59 cm³, približno 0,3 l (|96π/1000 − 0,3| < 0,05).
trditev: MAT-OS-9/stozec#primer3-prostornina
besedilo: »$V = \dfrac{\pi \cdot 6^2 \cdot 8}{3} = 96\pi \approx 301{,}59\,\text{cm}^3$, torej približno $0{,}3\,\text{l}$ zraka.« -/
theorem primer3_prostornina :
    π * 6 ^ 2 * 8 / 3 = 96 * π ∧ |96 * π - 301.59| < 0.005 ∧ |96 * π / 1000 - 0.3| < 0.05 := by
  refine ⟨by ring, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [Real.pi_gt_d6, Real.pi_lt_d6]

/-! ## Preveri se -/

/-- Preveri se 2: s = √(9² + 12²) = 15, α = 9/15·360° = 216°; napačni 9/12·360° = 270°,
15/9·360° = 600°, 9/15·180° = 108°.
trditev: MAT-OS-9/stozec#preveri2
besedilo: »$s = \sqrt{9^2 + 12^2} = 15\,\text{cm}$, $\alpha = \frac{9}{15} \cdot 360^\circ = 216^\circ$.« -/
theorem preveri2 :
    √((9:ℝ) ^ 2 + 12 ^ 2) = 15 ∧ (9:ℝ) / 15 * 360 = 216 ∧ (9:ℝ) / 12 * 360 = 270 ∧ (15:ℝ) / 9 * 360 = 600 ∧
      (9:ℝ) / 15 * 180 = 108 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num, by norm_num⟩
  rw [show (9:ℝ) ^ 2 + 12 ^ 2 = 15 ^ 2 by norm_num]
  exact koren_kvadrata 15 (by norm_num)

/-- Preveri se 3: koraki (1)–(3) so pravilni (√(25 + 144) = 13, π·5² = 25π, π·5·13 = 65π), korak (4) ne:
V = π·25·12/3 = 100π ≠ π·25·13/3.
trditev: MAT-OS-9/stozec#preveri3
besedilo: »V prostornino spada višina, ne stranica: $V = \frac{\pi \cdot 25 \cdot 12}{3} = 100\pi\,\text{cm}^3$.« -/
theorem preveri3 :
    √((25:ℝ) + 144) = 13 ∧ π * 5 ^ 2 = 25 * π ∧ π * 5 * 13 = 65 * π ∧ π * 25 * 12 / 3 = 100 * π ∧
      π * 25 * 13 / 3 ≠ 100 * π := by
  have hp : 0 < π := Real.pi_pos
  refine ⟨?_, by ring, by ring, by ring, fun h => by nlinarith⟩
  rw [show (25:ℝ) + 144 = 13 ^ 2 by norm_num]
  exact koren_kvadrata 13 (by norm_num)

/-- Preveri se 3, korak (1): stranica (hipotenuza) pri r = 5, v = 12 je √(5² + 12²) = 13.
trditev: MAT-OS-9/stozec#preveri3-s
besedilo: »Stranica je res hipotenuza: $\sqrt{5^2 + 12^2} = 13$.« -/
theorem preveri3_s : (∀ p : Ravnina, ‖p‖ = 5 → razd (0, 12) (p, 0) = √(5 ^ 2 + 12 ^ 2)) ∧ √((5:ℝ) ^ 2 + 12 ^ 2) = 13 :=
  ⟨(vrtenina 5 12 (by norm_num) (by norm_num)).2, primer2_s⟩

/-- Zgled za `preveri3_s`. -/
example := preveri3_s.1 (EuclideanSpace.single 0 5) (by simp)

/-- Preveri se 3, korak (3): plašč s stranico 13 je π · 5 · 13 = 65π (z višino 12 bi dobili 60π).
trditev: MAT-OS-9/stozec#preveri3-pl
besedilo: »Plašč res potrebuje stranico: $\pi r s = 65\pi$.« -/
theorem preveri3_pl : plStozca 5 13 = π * 5 * 13 ∧ π * 5 * 13 = 65 * π ∧ plStozca 5 13 ≠ π * 5 * 12 := by
  have h := (mere 5 12 13 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.1
  have hp := pi_pos
  exact ⟨h, by ring, by rw [h]; intro k; linarith⟩

/-- Preveri se 4: V = π·6²·8/3 = 288π/3 = 96π; napačni: valj π·6²·8 = 288π, s s = 10: π·6²·10/3 = 120π,
brez kvadrata: π·6·8/3 = 16π.
trditev: MAT-OS-9/stozec#preveri4
besedilo: »$V = \frac{\pi \cdot 6^2 \cdot 8}{3} = \frac{288\pi}{3} = 96\pi\,\text{cm}^3$.« -/
theorem preveri4 :
    π * 6 ^ 2 * 8 / 3 = 288 * π / 3 ∧ 288 * π / 3 = 96 * π ∧ π * 6 ^ 2 * 8 = 288 * π ∧
      π * 6 ^ 2 * 10 / 3 = 120 * π ∧ π * 6 * 8 / 3 = 16 * π := by
  refine ⟨by ring, by ring, by ring, by ring, by ring⟩

/-- Preveri se 4 (napačna pot): stranica je √(6² + 8²) = 10; z njo namesto višine dobimo 120π, prava prostornina je 96π.
trditev: MAT-OS-9/stozec#preveri4-stranica
besedilo: »Vstavil si stranico $s = 10\,\text{cm}$ namesto višine.« -/
theorem preveri4_stranica : (∀ p : Ravnina, ‖p‖ = 6 → razd (0, 8) (p, 0) = 10) ∧ π * 6 ^ 2 * 10 / 3 = 120 * π ∧
    Vol (stozec 6 8) = 96 * π ∧ Vol (stozec 6 8) ≠ 120 * π := by
  have h := mere 6 8 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have hv : Vol (stozec 6 8) = 96 * π := by rw [h.2.2.2]; ring
  have hp := pi_pos
  exact ⟨h.1, by ring, hv, by rw [hv]; intro k; linarith⟩

/-- Zgled za `preveri4_stranica`. -/
example := preveri4_stranica.1 (EuclideanSpace.single 0 6) (by simp)

/-- Preveri se 5: s = √(10² + 24²) = 26, plašč π·10·26 = 260π ≈ 817 cm²; napačni: π·10·24 = 240π ≈ 754,
260π + 100π = 360π ≈ 1131, π·10²·24/3 = 800π ≈ 2513 (vsi na 0,5).
trditev: MAT-OS-9/stozec#preveri5
besedilo: »$s = \sqrt{10^2 + 24^2} = 26\,\text{cm}$, plašč $\pi \cdot 10 \cdot 26 = 260\pi \approx 817\,\text{cm}^2$.« -/
theorem preveri5 :
    √((10:ℝ) ^ 2 + 24 ^ 2) = 26 ∧ π * 10 * 26 = 260 * π ∧ |260 * π - 817| < 0.5 ∧
      π * 10 * 24 = 240 * π ∧ |240 * π - 754| < 0.5 ∧ 260 * π + π * 10 ^ 2 = 360 * π ∧
      |360 * π - 1131| < 0.5 ∧ π * 10 ^ 2 * 24 / 3 = 800 * π ∧ |800 * π - 2513| < 0.5 := by
  have h1 := Real.pi_gt_d6
  have h2 := Real.pi_lt_d6
  refine ⟨?_, by ring, ?_, by ring, ?_, by ring, ?_, by ring, ?_⟩
  · rw [show (10:ℝ) ^ 2 + 24 ^ 2 = 26 ^ 2 by norm_num]
    exact koren_kvadrata 26 (by norm_num)
  all_goals rw [abs_lt]; constructor <;> linarith

end Evklid.Lekcije.MAT_OS_9.Stozec
