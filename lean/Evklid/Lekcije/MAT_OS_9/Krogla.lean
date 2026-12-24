/-
vir: content/lessons/MAT-OS-9/krogla.md
sha256: b987f0f5b08533f5f21aa52fcd82218196fd6d59f6080cfcdc835300746317fd
Model: krogla je `Metric.closedBall S r` v `EuclideanSpace ℝ (Fin 3)`, kroglina ploskev `Metric.sphere S r`.
Prostornina krogle je dokazana z Mathlibovo Lebesgueovo mero (`EuclideanSpace.volume_closedBall_fin_three`).
Telesa so tudi množice v prostoru `Ravnina × ℝ` (točka ravnine, višina): `krogla r`, `polKrogla r`, `valj`, `stozec`
(daljice nad krogom), `valjBrezStozca r` (valj z višino r brez stožca s konico navzdol); `Vol` in `Pl` sta Lebesgueovi meri.
Prostornina polkrogle je izpeljana iz presekov in Cavalierijevega načela (`cavalieri`), ki je dokazano za merljiva telesa.
`Vk r` je prostornina krogle v ℝ³ (središče ne vpliva). Površina `povKrogle r` je r²-kratnik mere enotske sfere (Mathlibova
`Measure.toSphere`, definirana s »stožci« iz središča); dokazano je, da je 4πr² in da je to limita (V(r + ε) − V(r))/ε, ko
gre debelina plasti ε → 0. Zaokrožene vrednosti so dokazane kot |točna − približek| < pol enote zadnjega mesta (π med
3,141592 in 3,141593); decimalna števila so točna racionalna števila v ℝ. Lean: √ negativnega je 0, zato imajo trditve s
koreni pogoj r > 0 oziroma |h| ≤ r.
Ni v Leanu: risbe in simulaciji; »Zakaj se tega učimo« in »Iz vsakdanjega življenja« kot opisi (dokazana
so števila); krogla kot vrtenina polkroga (zahtevno, še ni dokazano); »kroglina ploskev se ne da razgrniti v
ravnino brez popačenja« (zahtevno, še ni dokazano); da ukrivljena ploskev »je enako velika kot plašč valja« po
razgrnitvi (dokazano je 4πr² = 2πr·2r); »prerez z ravnino je vedno krog« za poševne ravnine (dokazano za vodoravne);
»lupina pomaranče pokrije štiri kroge« kot poskus; milni mehurček (izoperimetrična neenakost: zahtevno, še ni
dokazano); dejstvo o polmerih Zemlje in Lune (podatek, dokazan je račun 3,7³); enote (cm², cm³; 1 dm³ = 1 l je dokazano
kot 10³ = 1000); navodila za računanje (koraki 2, 3 in 5 v razlagi 6); vprašanja in ponujeni odgovori v Preveri se
(dokazano je, da so napačne vrednosti take, kot pravi razlaga); »krogla nima ne osnovnih ploskev ne robov ne oglišč«
(zahtevno, še ni dokazano); najmanjši valj okoli krogle in »krogla se dotika obeh osnovnih ploskev in plašča« kot
geometrijska trditev (zahtevno, še ni dokazano; dokazani so računi z r in 2r); zgodovinska opomba o Arhimedu (podatek).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_9.Krogla

open Real

/-! ## Orodja: telesa kot množice točk, prostornina in ploščina kot Lebesgueovi meri -/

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

/-- Cavalierijevo načelo za Lebesgueovo mero: telesi z enako ploščino presekov na vsaki višini imata enako prostornino.
pomozno -/
theorem cavalieri_mera (K L : Set (Ravnina × ℝ)) (hK : MeasurableSet K) (hL : MeasurableSet L)
    (h : ∀ x, volume (presek K x) = volume (presek L x)) : volume K = volume L := by
  rw [Measure.volume_eq_prod, Measure.prod_apply_symm hK, Measure.prod_apply_symm hL]; exact lintegral_congr h

/-- Pokončni valj s polmerom r in višino v. -/
noncomputable def valj (r v : ℝ) : Set (Ravnina × ℝ) := prizma (krog r) 0 v

/-- Pokončni stožec s polmerom r in višino v. -/
noncomputable def stozec (r v : ℝ) : Set (Ravnina × ℝ) := piramida (krog r) 0 v

/-- Krogla s polmerom r in središčem v izhodišču prostora `Ravnina × ℝ`. -/
def krogla (r : ℝ) : Set (Ravnina × ℝ) := {x | ‖x.1‖ ^ 2 + x.2 ^ 2 ≤ r ^ 2}

/-- Zgornja polkrogla. -/
def polKrogla (r : ℝ) : Set (Ravnina × ℝ) := {x | ‖x.1‖ ^ 2 + x.2 ^ 2 ≤ r ^ 2 ∧ 0 ≤ x.2}

/-- Valj s polmerom in višino r brez stožca s konico navzdol (vrh v (0, 0)): na višini h ima stožec polmer h. -/
def valjBrezStozca (r : ℝ) : Set (Ravnina × ℝ) := {x | ‖x.1‖ ≤ r ∧ 0 ≤ x.2 ∧ x.2 ≤ r ∧ x.2 ≤ ‖x.1‖}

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

end Telesa

/-- Približek k·π iz mej 3,141592 < π < 3,141593.
pomozno -/
theorem pribl {k c e : ℝ} (h0 : 0 ≤ k) (h1 : c - e < k * 3.141592) (h2 : k * 3.141593 < c + e) : |k * π - c| < e := by
  have := pi_gt_d6; have := pi_lt_d6; rw [abs_lt]; constructor <;> nlinarith

/-- Površina krogle s polmerom r: r²-kratnik mere enotske sfere v ℝ³. -/
noncomputable def povKrogle (r : ℝ) : ℝ :=
  r ^ 2 * (MeasureTheory.volume : MeasureTheory.Measure (EuclideanSpace ℝ (Fin 3))).toSphere.real Set.univ

/-- Prostornina krogle s polmerom r (Lebesgueova mera v ℝ³). -/
noncomputable def Vk (r : ℝ) : ℝ := (MeasureTheory.volume (Metric.closedBall (0 : EuclideanSpace ℝ (Fin 3)) r)).toReal

/-! ## Razlaga 1: kaj je krogla -/

/-- Razlaga 1: krogla s središčem S in polmerom r so vse točke, ki so od S oddaljene največ r; kroglina
ploskev so točke na razdalji natanko r in je (za r > 0) meja krogle.
trditev: MAT-OS-9/krogla#krogla-in-ploskev
besedilo: »**Krogla** s središčem $S$ in **polmerom** $r$ je telo iz vseh točk prostora, ki so od $S$ oddaljene največ $r$. Krogla je torej polna, kot zrno toče. Njena meja je **kroglina ploskev** (sfera): vse njene točke so od $S$ oddaljene natanko $r$.« -/
theorem krogla_in_ploskev (S : EuclideanSpace ℝ (Fin 3)) (r : ℝ) (hr : 0 < r) :
    (∀ p, p ∈ Metric.closedBall S r ↔ dist p S ≤ r) ∧ (∀ p, p ∈ Metric.sphere S r ↔ dist p S = r) ∧
    frontier (Metric.closedBall S r) = Metric.sphere S r :=
  ⟨fun _ => Metric.mem_closedBall, fun _ => Metric.mem_sphere, frontier_closedBall S hr.ne'⟩
/-- Predpostavka trditve `krogla_in_ploskev` se da izpolniti (r = 1). -/
example := krogla_in_ploskev 0 3 (by norm_num)

/-- Razlaga 1, Povzetek: premer je d = 2r: nobeni dve točki krogle nista oddaljeni več kot 2r, dve
nasprotni točki pa sta oddaljeni natanko 2r.
trditev: MAT-OS-9/krogla#premer
besedilo: »Premer je dvakrat daljši od polmera: $d = 2r$.« -/
theorem premer (S : EuclideanSpace ℝ (Fin 3)) (r : ℝ) (hr : 0 ≤ r) :
    Metric.diam (Metric.closedBall S r) ≤ 2 * r ∧
    ∃ p ∈ Metric.closedBall S r, ∃ q ∈ Metric.closedBall S r, dist p q = 2 * r := by
  refine ⟨Metric.diam_closedBall hr, ?_⟩
  set e : EuclideanSpace ℝ (Fin 3) := EuclideanSpace.single 0 1
  have he : ‖e‖ = 1 := by simp [e]
  refine ⟨S + r • e, ?_, S - r • e, ?_, ?_⟩
  · rw [Metric.mem_closedBall, dist_eq_norm]; simp [norm_smul, he, abs_of_nonneg hr]
  · rw [Metric.mem_closedBall, dist_eq_norm]; simp [norm_smul, he, abs_of_nonneg hr]
  · rw [dist_eq_norm, show S + r • e - (S - r • e) = (2 * r) • e by module, norm_smul, he]
    simp [abs_of_nonneg hr]
/-- Predpostavka trditve `premer` se da izpolniti (r = 1). -/
example := premer 0 3 (by norm_num)

/-! ## Razlaga 2: krogla ob valju (tabela) -/

/-- Razlaga 2: valj okoli krogle (polmer r, višina 2r) ima prostornino πr² · 2r = 2πr³ (mera telesa).
trditev: MAT-OS-9/krogla#valj-okoli
besedilo: »valj: polmer $r$, višina $2r$, prostornina $\pi r^2 \cdot 2r = 2\pi r^3$« -/
theorem valj_okoli (r : ℝ) (hr : 0 < r) : Vol (valj r (2 * r)) = π * r ^ 2 * (2 * r) ∧ π * r ^ 2 * (2 * r) = 2 * π * r ^ 3 :=
  ⟨(vol_valja_stozca hr.le (by linarith) 0).1, by ring⟩
/-- Predpostavka trditve `valj_okoli` se da izpolniti. -/
example := valj_okoli 3 (by norm_num)

/-- Razlaga 2 (tabela): valj s polmerom r in višino 2r ima osnovni ploskvi 2πr², plašč 2πr·2r = 4πr²,
površino 2πr² + 4πr² = 6πr² in prostornino πr²·2r = 2πr³; kroglina ploskev 4πr² je enaka plašču.
trditev: MAT-OS-9/krogla#tabela
besedilo: »| plašč / kroglina ploskev | $4\pi r^2$ | $4\pi r^2$ |« -/
theorem tabela (r : ℝ) :
    2 * (π * r ^ 2) = 2 * π * r ^ 2 ∧ 2 * π * r * (2 * r) = 4 * π * r ^ 2 ∧
    2 * π * r ^ 2 + 2 * π * r * (2 * r) = 6 * π * r ^ 2 ∧ π * r ^ 2 * (2 * r) = 2 * π * r ^ 3 :=
  ⟨by ring, by ring, by ring, by ring⟩

/-- Razlaga 2 (premisli): celotna površina valja (dva kroga s ploščino πr² in razvit plašč 2πr × 2r) je 6πr².
trditev: MAT-OS-9/krogla#povrsina-valja
besedilo: »Celotna površina tega valja je $2\pi r^2 + 2\pi r \cdot 2r = 6\pi r^2$« -/
theorem povrsina_valja (r : ℝ) (hr : 0 ≤ r) :
    2 * Pl (krog r) + (MeasureTheory.volume (Set.Icc 0 (2 * π * r) ×ˢ Set.Icc 0 (2 * r))).toReal =
      2 * π * r ^ 2 + 2 * π * r * (2 * r) ∧ 2 * π * r ^ 2 + 2 * π * r * (2 * r) = 6 * π * r ^ 2 := by
  refine ⟨?_, by ring⟩
  rw [pl_krog hr, MeasureTheory.Measure.volume_eq_prod, MeasureTheory.Measure.prod_prod, Real.volume_Icc, Real.volume_Icc,
    ENNReal.toReal_mul, sub_zero, sub_zero, ENNReal.toReal_ofReal (by positivity), ENNReal.toReal_ofReal (by positivity)]
  ring
/-- Predpostavka trditve `povrsina_valja` se da izpolniti. -/
example := povrsina_valja 3 (by norm_num)

/-- Razlaga 2 (premisli): površina krogle 4πr² je manjša od površine valja 6πr² (r > 0); krogla zapolni več
kot polovico valja (2/3 > 1/2); v osnem preseku krog pokrije π/4 ≈ 79 % kvadrata, kar je več od 2/3.
trditev: MAT-OS-9/krogla#premisli-valj
besedilo: »Površina krogle je manjša, saj je krogla v valju in ne seže v njegove »vogale«. Prostornine zapolni več kot polovico: že v osnem preseku krog pokrije približno $79\,\%$ kvadrata« -/
theorem premisli_valj (r : ℝ) (hr : 0 < r) :
    4 * π * r ^ 2 < 6 * π * r ^ 2 ∧ (1:ℝ) / 2 < 2 / 3 ∧
    (π * r ^ 2) / ((2 * r) ^ 2) = π / 4 ∧ |π / 4 - 0.79| < 0.005 ∧ (2:ℝ) / 3 < π / 4 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  have h : 0 < π * r ^ 2 := by positivity
  refine ⟨by nlinarith, by norm_num, by field_simp; ring, ?_, by linarith⟩
  rw [abs_lt]; constructor <;> linarith
/-- Predpostavka trditve `premisli_valj` se da izpolniti (r = 1). -/
example := premisli_valj 3 (by norm_num)

/-! ## Razlaga 3 in 4: površina in prostornina -/

/-- Razlaga 3: površina 4πr² je štirikratnik ploščine največjega kroga πr² in je enaka plašču valja
2πr·2r.
trditev: MAT-OS-9/krogla#povrsina-stirje-krogi
besedilo: »Površina: $P = 4\pi r^2$ (štirikratnik ploščine največjega kroga; enako kot plašč valja s polmerom $r$ in višino $2r$).« -/
theorem povrsina_stirje_krogi (r : ℝ) : 4 * π * r ^ 2 = 4 * (π * r ^ 2) ∧
    4 * π * r ^ 2 = 2 * π * r * (2 * r) := ⟨by ring, by ring⟩

/-- Razlaga 3, Na sliki (krogla iz piramid): mera enotske kroglinine ploskve (Mathlibova `toSphere`,
definirana s stožci iz središča) je 3 · (prostornina enotske krogle) = 4π = 4π·1².
pomozno – lekcija trdi P = 4πr² za vsak r (Razlaga 3), izrek pa mero ploskve dokaže le za r = 1 -/
theorem povrsina_enotske :
    (MeasureTheory.volume : MeasureTheory.Measure (EuclideanSpace ℝ (Fin 3))).toSphere.real Set.univ
      = 4 * π * 1 ^ 2 := by
  rw [MeasureTheory.Measure.toSphere_real_apply_univ, finrank_euclideanSpace_fin,
    MeasureTheory.measureReal_def, EuclideanSpace.volume_ball_fin_three, ENNReal.toReal_mul,
    ENNReal.toReal_pow, ENNReal.toReal_ofReal zero_le_one, ENNReal.toReal_ofReal (by positivity)]
  push_cast; ring

/-- Površina krogle je 4πr².
pomozno -/
theorem pov (r : ℝ) : povKrogle r = 4 * π * r ^ 2 := by rw [povKrogle, povrsina_enotske]; ring

/-- Razlaga 4: prostornina krogle s polmerom r ≥ 0 je V = 4/3·π·r³ (Lebesgueova mera v ℝ³).
trditev: MAT-OS-9/krogla#prostornina-krogle
besedilo: »Prostornina: $V = \dfrac{4}{3}\pi r^3$« -/
theorem prostornina_krogle (S : EuclideanSpace ℝ (Fin 3)) (r : ℝ) (hr : 0 ≤ r) :
    (MeasureTheory.volume (Metric.closedBall S r)).toReal = 4 / 3 * π * r ^ 3 := by
  rw [EuclideanSpace.volume_closedBall_fin_three, ENNReal.toReal_mul, ENNReal.toReal_pow,
    ENNReal.toReal_ofReal hr, ENNReal.toReal_ofReal (by positivity)]
  ring
/-- Predpostavka trditve `prostornina_krogle` se da izpolniti (r = 1). -/
example := prostornina_krogle 0 3 (by norm_num)

/-- Prostornina krogle je 4/3·πr³, za vsako središče enaka.
pomozno -/
theorem vk {r : ℝ} (hr : 0 ≤ r) : Vk r = 4 / 3 * π * r ^ 3 := prostornina_krogle 0 r hr

/-- Razlaga 3: površina krogle je P = 4πr². Mera ploskve se ujema z mejo prostornina tanke plasti : debelina plasti
((V(r + ε) − V(r))/ε za ε → 0).
trditev: MAT-OS-9/krogla#povrsina-krogle
besedilo: »$$P = 4\pi r^2$$«
besedilo-kratko: samostojen obrazec v lekciji -/
theorem povrsina_krogle (r : ℝ) (hr : 0 ≤ r) : povKrogle r = 4 * π * r ^ 2 ∧
    Filter.Tendsto (fun ε => (Vk (r + ε) - Vk r) / ε) (nhdsWithin 0 (Set.Ioi 0)) (nhds (4 * π * r ^ 2)) := by
  refine ⟨pov r, ?_⟩
  have h : Filter.Tendsto (fun ε : ℝ => 4 / 3 * π * (3 * r ^ 2 + 3 * r * ε + ε ^ 2)) (nhdsWithin 0 (Set.Ioi 0))
      (nhds (4 / 3 * π * (3 * r ^ 2 + 3 * r * 0 + 0 ^ 2))) :=
    ((by fun_prop : Continuous fun ε : ℝ => 4 / 3 * π * (3 * r ^ 2 + 3 * r * ε + ε ^ 2)).tendsto 0).mono_left nhdsWithin_le_nhds
  rw [show 4 / 3 * π * (3 * r ^ 2 + 3 * r * 0 + 0 ^ 2) = 4 * π * r ^ 2 by ring] at h
  refine h.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with ε hε
  have hε' : 0 < ε := hε
  rw [vk hr, vk (by linarith)]; field_simp; ring
/-- Predpostavka trditve `povrsina_krogle` se da izpolniti. -/
example := povrsina_krogle 3 (by norm_num)

/-- Razlaga 4: krogla zapolni dve tretjini valja s polmerom r in višino 2r, njena prostornina je 4/3·πr³ (za vsako središče S).
trditev: MAT-OS-9/krogla#prostornina-formula
besedilo: »$$V = \frac{4}{3}\pi r^3$$« -/
theorem prostornina_formula (S : EuclideanSpace ℝ (Fin 3)) (r : ℝ) (hr : 0 < r) :
    (MeasureTheory.volume (Metric.closedBall S r)).toReal = 4 / 3 * π * r ^ 3 ∧ Vk r = 4 / 3 * π * r ^ 3 ∧
    Vk r = 2 / 3 * Vol (valj r (2 * r)) :=
  ⟨prostornina_krogle S r hr.le, vk hr.le, by rw [vk hr.le, (valj_okoli r hr).1]; ring⟩
/-- Predpostavka trditve `prostornina_formula` se da izpolniti. -/
example := prostornina_formula 0 3 (by norm_num)

/-- Razlaga 4, Povzetek: krogla zapolni 2/3 valja s polmerom r in višino 2r; stožec iz istega valja ima
1/3·πr²·2r = 2/3·πr³; valj, krogla in stožec so v razmerju 3 : 2 : 1.
trditev: MAT-OS-9/krogla#valj-krogla-stozec
besedilo: »njegova prostornina je $\frac{1}{3}\pi r^2 \cdot 2r = \frac{2}{3}\pi r^3$. Valj, krogla in stožec z istim polmerom in višino $2r$ imajo prostornine v razmerju $3 : 2 : 1$.« -/
theorem valj_krogla_stozec (r : ℝ) (hr : 0 < r) :
    (4 / 3 * π * r ^ 3) / (π * r ^ 2 * (2 * r)) = 2 / 3 ∧
    1 / 3 * π * r ^ 2 * (2 * r) = 2 / 3 * π * r ^ 3 ∧
    2 * π * r ^ 3 = 3 * (2 / 3 * π * r ^ 3) ∧ 4 / 3 * π * r ^ 3 = 2 * (2 / 3 * π * r ^ 3) := by
  have := pi_pos
  refine ⟨by field_simp; ring, by ring, by ring, by ring⟩
/-- Predpostavka trditve `valj_krogla_stozec` se da izpolniti (r = 1). -/
example := valj_krogla_stozec 3 (by norm_num)

/-- Razlaga 5 in »3D: prerez z ravnino«: vodoravna ravnina z = h (|h| ≤ r) seka kroglo s središčem v
izhodišču v krog s polmerom √(r² − h²); ta je največji (r² − h² = r²) natanko pri h = 0.
pomozno – lekcija trdi za vsako ravnino; izrek le za vodoravne ravnine z = h skozi kroglo s središčem v izhodišču -/
theorem prerez (r h : ℝ) (hh : |h| ≤ r) :
    (∀ x y : ℝ, x ^ 2 + y ^ 2 + h ^ 2 ≤ r ^ 2 ↔ x ^ 2 + y ^ 2 ≤ √(r ^ 2 - h ^ 2) ^ 2) ∧
    r ^ 2 - h ^ 2 ≤ r ^ 2 ∧ (r ^ 2 - h ^ 2 = r ^ 2 ↔ h = 0) := by
  have h0 : 0 ≤ r ^ 2 - h ^ 2 := by nlinarith [abs_le.1 hh, sq_abs h, abs_nonneg h]
  refine ⟨fun x y => by rw [Real.sq_sqrt h0]; constructor <;> intro <;> linarith,
    by nlinarith [sq_nonneg h], ⟨fun e => by nlinarith [sq_nonneg h], fun e => by subst e; ring⟩⟩
/-- Predpostavka trditve `prerez` se da izpolniti (r = 1, h = 0). -/
example := prerez 5 3 (by norm_num)

/-! ## Razlaga 5: kvadrat in kub -/

/-- Razlaga 5: (2r)² = 4r², (2r)³ = 8r³: pri dvakratnem polmeru je površina 4-krat, prostornina 8-krat
večja; 1 dm³ = 10³ cm³ = 1000 cm³ = 1 l.
trditev: MAT-OS-9/krogla#dvakratni-polmer
besedilo: »Ko polmer podvojiš, je $(2r)^2 = 4r^2$ in $(2r)^3 = 8r^3$: površina je štirikrat, prostornina pa osemkrat večja.« -/
theorem dvakratni_polmer (r : ℝ) :
    (2 * r) ^ 2 = 4 * r ^ 2 ∧ (2 * r) ^ 3 = 8 * r ^ 3 ∧
    4 * π * (2 * r) ^ 2 = 4 * (4 * π * r ^ 2) ∧ 4 / 3 * π * (2 * r) ^ 3 = 8 * (4 / 3 * π * r ^ 3) ∧
    (10:ℝ) ^ 3 = 1000 := ⟨by ring, by ring, by ring, by ring, by norm_num⟩

/-- Razlaga 5 (premisli o toči): zrno s premerom 4 cm ima polmer 4-krat večji od zrna s premerom 1 cm,
zato je ledu 4³ = 64-krat več, površina pa 4² = 16-krat večja.
trditev: MAT-OS-9/krogla#toca-64
besedilo: »Polmer je $4$-krat večji, zato je ledu $4^3 = 64$-krat več, površina pa je $4^2 = 16$-krat večja.« -/
theorem toca_64 :
    (4:ℝ) / 2 = 4 * (1 / 2) ∧ 4 / 3 * π * (4 / 2) ^ 3 = 64 * (4 / 3 * π * (1 / 2) ^ 3) ∧
    4 * π * (4 / 2) ^ 2 = 16 * (4 * π * (1 / 2) ^ 2) ∧ (4:ℝ) ^ 3 = 64 ∧ (4:ℝ) ^ 2 = 16 :=
  ⟨by norm_num, by ring, by ring, by norm_num, by norm_num⟩

/-- Razlaga 6, korak 1: iz premera d dobimo polmer z razpolovitvijo: d = 2r natanko pri r = d/2.
trditev: MAT-OS-9/krogla#polmer-iz-premera
besedilo: »Preveri, ali imaš podan polmer ali premer. Če imaš premer, ga najprej razpolovi: $r = d : 2$.« -/
theorem polmer_iz_premera (d r : ℝ) : d = 2 * r ↔ r = d / 2 := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Razlaga 6, korak 4: π ≈ 3,14159.
trditev: MAT-OS-9/krogla#pi-priblizek
besedilo: »$\pi \approx 3{,}14159$« -/
theorem pi_priblizek : |π - 3.14159| < 0.000005 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  rw [abs_lt]; constructor <;> linarith

/-! ## Razlaga 7: obratna naloga -/

/-- Razlaga 7, Pogoste napake (zadnja): kubični koren iz 216 je 6 (6·6·6 = 216): r³ = 216 velja natanko za
r = 6.
trditev: MAT-OS-9/krogla#kubicni-koren
besedilo: »Kubični koren iz $216$ je število, ki na tretjo potenco da $216$: to je $6$, ker je $6 \cdot 6 \cdot 6 = 216$.« -/
theorem kubicni_koren (r : ℝ) : (6:ℝ) * 6 * 6 = 216 ∧ (r ^ 3 = 216 ↔ r = 6) :=
  ⟨by norm_num, ⟨fun h => by nlinarith [sq_nonneg (r - 6), sq_nonneg (r + 3)], by rintro rfl; norm_num⟩⟩

/-- Pogoste napake (zadnja): za polmer r > 0 velja r² = 25 natanko pri r = 5 (ne r = 25); √216 ≠ 6.
pomozno – lekcija pove splošno pravilo o odpravi kvadrata in kuba; izrek le r² = 25 ⇔ r = 5 (r > 0) in √216 ≠ 6, česar lekcija ne izreče -/
theorem kvadratni_koren (r : ℝ) (hr : 0 < r) : (r ^ 2 = 25 ↔ r = 5) ∧ √(216:ℝ) ≠ 6 := by
  refine ⟨⟨fun h => by nlinarith [sq_nonneg (r - 5)], by rintro rfl; norm_num⟩, ?_⟩
  intro h
  have := Real.sq_sqrt (show (0:ℝ) ≤ 216 by norm_num)
  rw [h] at this; norm_num at this
/-- Predpostavka trditve `kvadratni_koren` se da izpolniti (r = 5). -/
example := kvadratni_koren 5 (by norm_num)

/-! ## Rešeni primeri -/

/-- Primer 1 (formuli): za vsako kroglo s polmerom r > 0 je P = 4πr² in V = 4/3·πr³.
trditev: MAT-OS-9/krogla#primer1-formuli
besedilo: »$P = 4\pi r^2$ in $V = \dfrac{4}{3}\pi r^3$« -/
theorem primer1_formuli (r : ℝ) (hr : 0 < r) : povKrogle r = 4 * π * r ^ 2 ∧ Vk r = 4 / 3 * π * r ^ 3 := ⟨pov r, vk hr.le⟩
/-- Predpostavka trditve `primer1_formuli` se da izpolniti. -/
example := primer1_formuli 6 (by norm_num)

/-- Primer 1, korak 1: površina krogle s polmerom 6 je 4π · 6².
trditev: MAT-OS-9/krogla#primer1-k1
besedilo: »**Površina:** $P = 4\pi r^2 = 4\pi \cdot 6^2$.« -/
theorem primer1_k1 : povKrogle 6 = 4 * π * 6 ^ 2 := pov 6

/-- Primer 1, korak 2: 6² = 36, površina je 4π · 36 = 144π (ne (4 · 6)²π: potenca ima prednost).
trditev: MAT-OS-9/krogla#primer1-k2
besedilo: »Najprej potenca, ker ima prednost pred množenjem: $6^2 = 36$. Torej $P = 4\pi \cdot 36 = 144\pi\,\text{cm}^2$.« -/
theorem primer1_k2 : (6:ℝ) ^ 2 = 36 ∧ povKrogle 6 = 4 * π * 36 ∧ 4 * π * 36 = 144 * π ∧ (4 * 6) ^ 2 * π ≠ 144 * π := by
  have := pi_pos
  exact ⟨by norm_num, by rw [pov]; ring, by ring, fun h => by linarith⟩

/-- Primer 1, korak 4: prostornina krogle s polmerom 6 je 4/3·π·6³.
trditev: MAT-OS-9/krogla#primer1-k4
besedilo: »**Prostornina:** $V = \frac{4}{3}\pi r^3 = \frac{4}{3}\pi \cdot 6^3$.« -/
theorem primer1_k4 : Vk 6 = 4 / 3 * π * 6 ^ 3 := vk (by norm_num)

/-- Primer 1, korak 5: 6³ = 216, 4/3 · 216 = 4 · 72 = 288, prostornina je 288π ≈ 904,78.
trditev: MAT-OS-9/krogla#primer1-k5
besedilo: »$6^3 = 6 \cdot 6 \cdot 6 = 216$. Velja $\frac{4}{3} \cdot 216 = 4 \cdot 72 = 288$. Torej $V = 288\pi\,\text{cm}^3 \approx 904{,}78\,\text{cm}^3$.« -/
theorem primer1_k5 : (6:ℝ) ^ 3 = 6 * 6 * 6 ∧ (6:ℝ) * 6 * 6 = 216 ∧ (4:ℝ) / 3 * 216 = 4 * 72 ∧ (4:ℝ) * 72 = 288 ∧
    Vk 6 = 288 * π ∧ |288 * π - 904.78| < 0.005 :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num, by rw [vk (by norm_num)]; ring,
    pribl (by norm_num) (by norm_num) (by norm_num)⟩

/-- Primer 1: r = 6 cm: P = 4π·6² = 4π·36 = 144π ≈ 452,39 cm²; V = 4/3·π·6³ = 4/3·π·216 = 288π ≈ 904,78 cm³,
pri čemer 6³ = 6·6·6 = 216 in 4/3·216 = 4·72 = 288.
trditev: MAT-OS-9/krogla#primer1
besedilo: »Odgovor: površina krogle je $144\pi\,\text{cm}^2 \approx 452{,}39\,\text{cm}^2$, prostornina $288\pi\,\text{cm}^3 \approx 904{,}78\,\text{cm}^3$.« -/
theorem primer1 :
    4 * π * 6 ^ 2 = 144 * π ∧ |144 * π - 452.39| < 0.005 ∧
    4 / 3 * π * 6 ^ 3 = 288 * π ∧ |288 * π - 904.78| < 0.005 ∧
    (6:ℝ) ^ 3 = 6 * 6 * 6 ∧ (6:ℝ) * 6 * 6 = 216 ∧ (4:ℝ) / 3 * 216 = 4 * 72 ∧ (4:ℝ) * 72 = 288 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  refine ⟨?_, ?_, ?_, ?_, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · calc 4 * π * 6 ^ 2 = 4 * π * 36 := by norm_num
      _ = 144 * π := by ring
  · rw [abs_lt]; constructor <;> linarith
  · calc 4 / 3 * π * 6 ^ 3 = 4 / 3 * π * 216 := by norm_num
      _ = 288 * π := by ring
  · rw [abs_lt]; constructor <;> linarith

/-- Primer 1, korak 6 (smiselnost): kocka z robom 12 = 2·6 ima prostornino 12³ = 1728 cm³; krogla ima manj,
približno 52 % kocke, kar je nekaj več kot polovica.
trditev: MAT-OS-9/krogla#primer1-smiselnost
besedilo: »ima prostornino $12^3 = 1728\,\text{cm}^3$. Krogla ima manj, $904{,}78\,\text{cm}^3$, kar je nekaj več kot polovica kocke (približno $52\,\%$).« -/
theorem primer1_smiselnost :
    (2:ℝ) * 6 = 12 ∧ (12:ℝ) ^ 3 = 1728 ∧ 288 * π < 1728 ∧ 1728 / 2 < 288 * π ∧
    |288 * π / 1728 - 0.52| < 0.005 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  refine ⟨by norm_num, by norm_num, by linarith, by linarith, ?_⟩
  rw [abs_lt]; constructor <;> linarith

/-- Primer 2 (formule): iz premera d > 0 dobimo r = d/2, nato P in V.
trditev: MAT-OS-9/krogla#primer2-formule
besedilo: »$r = d : 2$, nato $P = 4\pi r^2$ in $V = \dfrac{4}{3}\pi r^3$« -/
theorem primer2_formule (d r : ℝ) (hr : 0 < r) (h : d = 2 * r) :
    r = d / 2 ∧ povKrogle (d / 2) = 4 * π * r ^ 2 ∧ Vk (d / 2) = 4 / 3 * π * r ^ 3 := by
  have e : r = d / 2 := by linarith
  rw [← e]; exact ⟨rfl, pov r, vk hr.le⟩
/-- Predpostavke trditve `primer2_formule` se dajo izpolniti (žoga). -/
example := primer2_formule 22 11 (by norm_num) (by norm_num)

/-- Primer 2, korak 1: polmer je 22 : 2 = 11; s premerom 22 namesto polmera bi bili prostornina in površina napačni.
trditev: MAT-OS-9/krogla#primer2-k1
besedilo: »Podan je premer, zato najprej izračunamo polmer: $r = 22 : 2 = 11\,\text{cm}$. To je pogosta past: če bi vstavili $22$, bi dobili napačen rezultat.« -/
theorem primer2_k1 (r : ℝ) : (2 * r = 22 ↔ r = 11) ∧ (22:ℝ) / 2 = 11 ∧ Vk 22 ≠ Vk 11 ∧ povKrogle 22 ≠ povKrogle 11 := by
  have := pi_pos
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, ?_, ?_⟩
  · rw [vk (by norm_num), vk (by norm_num)]; intro h; linarith
  · rw [pov, pov]; intro h; linarith

/-- Primer 2, korak 2: površina 4π · 11² = 4π · 121 = 484π ≈ 1520,53.
trditev: MAT-OS-9/krogla#primer2-k2
besedilo: »**Površina:** $P = 4\pi \cdot 11^2 = 4\pi \cdot 121 = 484\pi\,\text{cm}^2 \approx 1520{,}53\,\text{cm}^2$.« -/
theorem primer2_k2 : povKrogle 11 = 4 * π * 11 ^ 2 ∧ 4 * π * 11 ^ 2 = 4 * π * 121 ∧ 4 * π * 121 = 484 * π ∧
    |484 * π - 1520.53| < 0.005 := ⟨pov 11, by ring, by ring, pribl (by norm_num) (by norm_num) (by norm_num)⟩

/-- Primer 2, korak 3: 11³ = 1331, prostornina 4/3·π·1331 = 5324/3·π ≈ 5575,28.
trditev: MAT-OS-9/krogla#primer2-k3
besedilo: »**Prostornina:** $11^3 = 1331$, zato $V = \frac{4}{3}\pi \cdot 1331 = \frac{5324}{3}\pi\,\text{cm}^3 \approx 5575{,}28\,\text{cm}^3$.« -/
theorem primer2_k3 : (11:ℝ) ^ 3 = 1331 ∧ Vk 11 = 4 / 3 * π * 1331 ∧ 4 / 3 * π * 1331 = 5324 / 3 * π ∧
    |5324 / 3 * π - 5575.28| < 0.005 :=
  ⟨by norm_num, by rw [vk (by norm_num)]; norm_num, by ring, pribl (by norm_num) (by norm_num) (by norm_num)⟩

/-- Primer 2: d = 22: r = 22 : 2 = 11; P = 4π·11² = 4π·121 = 484π ≈ 1520,53 cm² (≈ 1520,5);
11³ = 1331, V = 4/3·π·1331 = 5324/3·π ≈ 5575,28 cm³ ≈ 5,58 dm³ (≈ 5,6 l).
trditev: MAT-OS-9/krogla#primer2
besedilo: »Za prevleko potrebujemo približno $1520{,}5\,\text{cm}^2$ materiala, v žogo gre približno $5{,}6\,\text{l}$ zraka.« -/
theorem primer2 :
    (22:ℝ) / 2 = 11 ∧
    4 * π * 11 ^ 2 = 484 * π ∧ |484 * π - 1520.53| < 0.005 ∧ |484 * π - 1520.5| < 0.05 ∧
    (11:ℝ) ^ 3 = 1331 ∧ 4 / 3 * π * 1331 = 5324 / 3 * π ∧ |5324 / 3 * π - 5575.28| < 0.005 ∧
    |(5575.28 : ℝ) / 1000 - 5.58| < 0.005 ∧ |5324 / 3 * π / 1000 - 5.6| < 0.05 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  refine ⟨by norm_num, ?_, ?_, ?_, by norm_num, by ring, ?_, by norm_num [abs_lt], ?_⟩
  · calc 4 * π * 11 ^ 2 = 4 * π * 121 := by norm_num
      _ = 484 * π := by ring
  all_goals rw [abs_lt]; constructor <;> linarith

/-- Pogoste napake (prva), Primer 2 korak 1: kdor vstavi premer 22 namesto polmera 11, dobi
(2·11)³ = 2³·11³ = 8-krat preveliko prostornino; v splošnem (d)³ = (2r)³ = 8r³.
trditev: MAT-OS-9/krogla#premer-namesto-polmera
besedilo: »Ker je v prostornini $r^3$, dobiš $2^3 = 8$-krat preveliko prostornino.« -/
theorem premer_namesto_polmera (r : ℝ) :
    4 / 3 * π * 22 ^ 3 = 8 * (4 / 3 * π * 11 ^ 3) ∧ 4 / 3 * π * (2 * r) ^ 3 = 2 ^ 3 * (4 / 3 * π * r ^ 3) ∧
    (2:ℝ) ^ 3 = 8 := ⟨by ring, by ring, by norm_num⟩

/-- Primer 3 (formule): površina krogle je P natanko pri r² = P/(4π); nato V = 4/3·πr³.
trditev: MAT-OS-9/krogla#primer3-formule
besedilo: »Iz $P = 4\pi r^2$ izrazimo $r^2 = \dfrac{P}{4\pi}$, nato $V = \dfrac{4}{3}\pi r^3$« -/
theorem primer3_formule (P r : ℝ) (hr : 0 < r) : (povKrogle r = P ↔ r ^ 2 = P / (4 * π)) ∧ Vk r = 4 / 3 * π * r ^ 3 := by
  have := pi_pos
  refine ⟨?_, vk hr.le⟩
  rw [pov, eq_div_iff (by positivity)]
  constructor <;> intro h <;> linarith
/-- Predpostavka trditve `primer3_formule` se da izpolniti. -/
example := primer3_formule (100 * π) 5 (by norm_num)

/-- Primer 3, korak 2: površina krogle je 100π natanko, ko velja 4πr² = 100π.
trditev: MAT-OS-9/krogla#primer3-k2
besedilo: »Zapišemo: $4\pi r^2 = 100\pi$.« -/
theorem primer3_k2 (r : ℝ) : povKrogle r = 100 * π ↔ 4 * π * r ^ 2 = 100 * π := by rw [pov]

/-- Primer 3, korak 3: po deljenju s 4π je enačba enakovredna r² = 100π/(4π) = 25, π se pokrajša.
trditev: MAT-OS-9/krogla#primer3-k3
besedilo: »Obe strani delimo s $4\pi$: $r^2 = \dfrac{100\pi}{4\pi} = 25$. Število $\pi$ se pokrajša.« -/
theorem primer3_k3 (r : ℝ) : (4 * π * r ^ 2 = 100 * π ↔ r ^ 2 = 100 * π / (4 * π)) ∧ 100 * π / (4 * π) = 25 := by
  have := pi_pos
  refine ⟨?_, by field_simp; norm_num⟩
  rw [eq_div_iff (by positivity)]
  constructor <;> intro h <;> linarith

/-- Primer 3, korak 4: r² = 25 ima rešitvi 5 in −5; pozitivna je samo r = √25 = 5.
trditev: MAT-OS-9/krogla#primer3-k4
besedilo: »Korenimo: $r = \sqrt{25} = 5\,\text{cm}$. Polmer je pozitiven, zato negativne rešitve ne upoštevamo.« -/
theorem primer3_k4 (r : ℝ) : (r ^ 2 = 25 ↔ r = 5 ∨ r = -5) ∧ (0 < r ∧ r ^ 2 = 25 ↔ r = √25) ∧ √(25:ℝ) = 5 := by
  have h5 : √(25:ℝ) = 5 := by rw [show (25:ℝ) = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have h : r ^ 2 = 25 ↔ r = 5 ∨ r = -5 := by rw [show (25:ℝ) = 5 ^ 2 by norm_num]; exact sq_eq_sq_iff_eq_or_eq_neg
  refine ⟨h, ?_, h5⟩
  rw [h5, h]
  constructor
  · rintro ⟨h0, rfl | rfl⟩
    · rfl
    · norm_num at h0
  · rintro rfl; exact ⟨by norm_num, Or.inl rfl⟩

/-- Primer 3, korak 5: prostornina 4/3·π·5³ = 4/3·π·125 = 500/3·π.
trditev: MAT-OS-9/krogla#primer3-k5
besedilo: »Zdaj izračunamo prostornino: $V = \frac{4}{3}\pi \cdot 5^3 = \frac{4}{3}\pi \cdot 125 = \frac{500}{3}\pi\,\text{cm}^3$.« -/
theorem primer3_k5 : Vk 5 = 4 / 3 * π * 5 ^ 3 ∧ 4 / 3 * π * 5 ^ 3 = 4 / 3 * π * 125 ∧ 4 / 3 * π * 125 = 500 / 3 * π :=
  ⟨vk (by norm_num), by ring, by ring⟩

/-- Primer 3, korak 7: krogla s polmerom 5 ima površino 4π · 25 = 100π, kot je podano.
trditev: MAT-OS-9/krogla#primer3-k7
besedilo: »Preverimo: $4\pi \cdot 5^2 = 4\pi \cdot 25 = 100\pi$, kar se ujema s podatkom.« -/
theorem primer3_k7 : 4 * π * 5 ^ 2 = 4 * π * 25 ∧ 4 * π * 25 = 100 * π ∧ povKrogle 5 = 100 * π :=
  ⟨by ring, by ring, by rw [pov]; ring⟩

/-- Primer 3: za polmer r > 0 je 4πr² = 100π natanko tedaj, ko r² = 100π/(4π) = 25, torej r = √25 = 5;
nato V = 4/3·π·5³ = 4/3·π·125 = 500/3·π ≈ 523,60 cm³; preizkus 4π·5² = 4π·25 = 100π.
trditev: MAT-OS-9/krogla#primer3
besedilo: »Odgovor: polmer krogle je $5\,\text{cm}$, prostornina pa $\frac{500}{3}\pi\,\text{cm}^3 \approx 523{,}60\,\text{cm}^3$.« -/
theorem primer3 (r : ℝ) (hr : 0 < r) :
    (4 * π * r ^ 2 = 100 * π ↔ r = 5) ∧ 100 * π / (4 * π) = 25 ∧ √(25:ℝ) = 5 ∧
    4 / 3 * π * 5 ^ 3 = 500 / 3 * π ∧ |500 / 3 * π - 523.60| < 0.005 ∧ 4 * π * 5 ^ 2 = 100 * π := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  have hp := pi_pos
  refine ⟨⟨fun h => ?_, by rintro rfl; ring⟩, by field_simp; ring, ?_, ?_, ?_, ?_⟩
  · have h2 : r ^ 2 = 25 :=
      by have := mul_right_cancel₀ hp.ne' (show (4 * r ^ 2) * π = 100 * π by linarith); linarith
    nlinarith [sq_nonneg (r - 5)]
  · rw [show (25:ℝ) = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · calc 4 / 3 * π * 5 ^ 3 = 4 / 3 * π * 125 := by norm_num
      _ = 500 / 3 * π := by ring
  · rw [abs_lt]; constructor <;> linarith
  · calc 4 * π * 5 ^ 2 = 4 * π * 25 := by norm_num
      _ = 100 * π := by ring
/-- Predpostavka trditve `primer3` se da izpolniti (r = 5). -/
example := primer3 5 (by norm_num)

/-- Primer 4 (formule): r = d/2, V = 4/3·πr³; n krogel ima skupaj 1000 cm³ (1 l) natanko pri n = 1000 : V.
trditev: MAT-OS-9/krogla#primer4-formule
besedilo: »$r = d : 2$, $V = \dfrac{4}{3}\pi r^3$, nato število zrn $= 1000\,\text{cm}^3 : V$« -/
theorem primer4_formule (d r n : ℝ) (hr : 0 < r) (h : d = 2 * r) :
    r = d / 2 ∧ Vk r = 4 / 3 * π * r ^ 3 ∧ (n * Vk r = 1000 ↔ n = 1000 / Vk r) := by
  have hv := vk hr.le
  exact ⟨by linarith, hv, by rw [eq_div_iff (by rw [hv]; positivity)]⟩
/-- Predpostavke trditve `primer4_formule` se dajo izpolniti (zrno toče). -/
example := primer4_formule 4 2 30 (by norm_num) (by norm_num)

/-- Primer 4, korak 1: polmer zrna s premerom 4 je 4 : 2 = 2.
trditev: MAT-OS-9/krogla#primer4-k1
besedilo: »Najprej polmer, ker formula potrebuje $r$: $r = 4 : 2 = 2\,\text{cm}$.« -/
theorem primer4_k1 (r : ℝ) : (2 * r = 4 ↔ r = 2) ∧ (4:ℝ) / 2 = 2 := ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Primer 4, korak 2: 2³ = 8, prostornina zrna je 4/3·π·8.
trditev: MAT-OS-9/krogla#primer4-k2
besedilo: »Potenca: $2^3 = 8$, torej $V = \frac{4}{3}\pi \cdot 8\,\text{cm}^3$.« -/
theorem primer4_k2 : (2:ℝ) ^ 3 = 8 ∧ Vk 2 = 4 / 3 * π * 8 := ⟨by norm_num, by rw [vk (by norm_num)]; norm_num⟩

/-- Primer 4 (toča): d = 4: r = 4 : 2 = 2, 2³ = 8, V = 4/3·π·8 = 32/3·π ≈ 33,51 cm³; 1000 : 33,51 ≈ 29,8 in
tudi točno 1000 : V ≈ 29,8; 29 zrn je premalo, 30 zrn je dovolj za liter (»približno 30 zrn«).
trditev: MAT-OS-9/krogla#primer4
besedilo: »$V = \frac{32}{3}\pi\,\text{cm}^3 \approx 33{,}51\,\text{cm}^3$. Število zrn: $1000 : 33{,}51 \approx 29{,}8$, torej približno $30$ zrn toče s premerom $4\,\text{cm}$ da liter ledu.« -/
theorem primer4 :
    (4:ℝ) / 2 = 2 ∧ (2:ℝ) ^ 3 = 8 ∧ 4 / 3 * π * 2 ^ 3 = 4 / 3 * π * 8 ∧ 4 / 3 * π * 8 = 32 / 3 * π ∧
    |32 / 3 * π - 33.51| < 0.005 ∧ |(1000 : ℝ) / 33.51 - 29.8| < 0.05 ∧
    |1000 / (32 / 3 * π) - 29.8| < 0.05 ∧ 29 * (32 / 3 * π) < 1000 ∧ 1000 < 30 * (32 / 3 * π) := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  have hp := pi_pos
  refine ⟨by norm_num, by norm_num, by norm_num, by ring, ?_, by norm_num [abs_lt], ?_, by linarith,
    by linarith⟩
  · rw [abs_lt]; constructor <;> linarith
  · have a1 : 1000 / (32 / 3 * (3.141593 : ℝ)) < 1000 / (32 / 3 * π) := by gcongr
    have a2 : 1000 / (32 / 3 * π) < 1000 / (32 / 3 * (3.141592 : ℝ)) := by gcongr
    norm_num at a1 a2
    rw [abs_lt]; constructor <;> linarith

/-! ## Pogoste napake -/

/-- Pogoste napake (tretja): brez deljenja s 3 je 4πr³ trikrat prevelika prostornina in večja celo od valja
2πr³ okoli krogle (r > 0); prava prostornina 4/3·πr³ je manjša od valja.
trditev: MAT-OS-9/krogla#pozabljeno-deljenje
besedilo: »brez deljenja s $3$ je prostornina $3$-krat prevelika (večja celo od valja okoli krogle, ki ima $2\pi r^3$).« -/
theorem pozabljeno_deljenje (r : ℝ) (hr : 0 < r) :
    4 * π * r ^ 3 = 3 * (4 / 3 * π * r ^ 3) ∧ 2 * π * r ^ 3 < 4 * π * r ^ 3 ∧
    4 / 3 * π * r ^ 3 < 2 * π * r ^ 3 := by
  have h : 0 < π * r ^ 3 := by positivity
  exact ⟨by ring, by nlinarith, by nlinarith⟩
/-- Predpostavka trditve `pozabljeno_deljenje` se da izpolniti (r = 1). -/
example := pozabljeno_deljenje 3 (by norm_num)

/-- Pogoste napake (koren): za r > 0 je r² = a natanko pri r = √a in r³ = a natanko pri r = ∛a; r² = 25 da r = 5 (25² ≠ 25),
r³ = 216 da r = 6 (√216 na tretjo ni 216).
trditev: MAT-OS-9/krogla#napacen-koren
besedilo: »Iz $r^2 = 25$ učenec zapiše $r = 25$, iz $r^3 = 216$ pa $r = \sqrt{216}$. Kvadrat se odpravi s kvadratnim korenom, kub pa s kubičnim: iščeš število, ki na tretjo da $216$, to je $6$.« -/
theorem napacen_koren (r a : ℝ) (hr : 0 < r) (ha : 0 < a) :
    (r ^ 2 = a ↔ r = √a) ∧ (r ^ 3 = a ↔ r = a ^ ((1:ℝ) / 3)) ∧ (r ^ 2 = 25 ↔ r = 5) ∧ (25:ℝ) ^ 2 ≠ 25 ∧
    (r ^ 3 = 216 ↔ r = 6) ∧ √(216:ℝ) ^ 3 ≠ 216 := by
  have hs := Real.sq_sqrt (show (0:ℝ) ≤ 216 by norm_num)
  have h1 : (1:ℝ) < √216 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  refine ⟨⟨fun h => by rw [← h, Real.sqrt_sq hr.le], fun h => by rw [h, Real.sq_sqrt ha.le]⟩, ⟨fun h => ?_, fun h => ?_⟩,
    (kvadratni_koren r hr).1, by norm_num, (kubicni_koren r).2, fun h => ?_⟩
  · rw [← h, ← Real.rpow_natCast, ← Real.rpow_mul hr.le]; norm_num
  · rw [h, ← Real.rpow_natCast, ← Real.rpow_mul ha.le]; norm_num
  · rw [show √(216:ℝ) ^ 3 = √216 ^ 2 * √216 by ring, hs] at h; linarith
/-- Predpostavke trditve `napacen_koren` se dajo izpolniti. -/
example := napacen_koren 6 36 (by norm_num) (by norm_num)

/-- Povzetek: krogla so točke, od S oddaljene največ r, njena meja je sfera točk na razdalji r; premer (največja razdalja dveh
točk krogle) je 2r.
trditev: MAT-OS-9/krogla#povzetek-krogla
besedilo: »Krogla so vse točke prostora, ki so od središča $S$ oddaljene največ $r$; njena meja je kroglina ploskev. Premer $d = 2r$.« -/
theorem povzetek_krogla (S : EuclideanSpace ℝ (Fin 3)) (r : ℝ) (hr : 0 < r) :
    (∀ p, p ∈ Metric.closedBall S r ↔ dist p S ≤ r) ∧ frontier (Metric.closedBall S r) = {p | dist p S = r} ∧
    Metric.diam (Metric.closedBall S r) = 2 * r := by
  obtain ⟨h1, p, hp, q, hq, h2⟩ := premer S r hr.le
  refine ⟨fun _ => Metric.mem_closedBall, (krogla_in_ploskev S r hr).2.2, le_antisymm h1 ?_⟩
  rw [← h2]; exact Metric.dist_le_diam_of_mem Metric.isBounded_closedBall hp hq
/-- Predpostavka trditve `povzetek_krogla` se da izpolniti. -/
example := povzetek_krogla 0 3 (by norm_num)

/-- Povzetek: polmer je polovica premera; krogla s premerom d ima P = πd² in V = πd³/6.
trditev: MAT-OS-9/krogla#povzetek-premer
besedilo: »Če je podan premer, najprej izračunaj $r = d : 2$.« -/
theorem povzetek_premer (d r : ℝ) (hd : 0 ≤ d) : (d = 2 * r ↔ r = d / 2) ∧ povKrogle (d / 2) = π * d ^ 2 ∧
    Vk (d / 2) = π * d ^ 3 / 6 :=
  ⟨polmer_iz_premera d r, by rw [pov]; ring, by rw [vk (by linarith)]; ring⟩
/-- Predpostavka trditve `povzetek_premer` se da izpolniti. -/
example := povzetek_premer 22 11 (by norm_num)

/-- Razlaga, Pogoste napake (četrta), Povzetek, Korak za korakom: polmer k-krat večji ⇒ površina k²-krat,
prostornina k³-krat večja.
trditev: MAT-OS-9/krogla#k-krat
besedilo: »Polmer $k$-krat večji: površina $k^2$-krat, prostornina $k^3$-krat večja.« -/
theorem k_krat (k r : ℝ) :
    4 * π * (k * r) ^ 2 = k ^ 2 * (4 * π * r ^ 2) ∧
    4 / 3 * π * (k * r) ^ 3 = k ^ 3 * (4 / 3 * π * r ^ 3) := ⟨by ring, by ring⟩

/-! ## Na sliki in Iz vsakdanjega življenja -/

/-- Na sliki (krogla iz piramid): 1/3 · 4πr² · r = 4/3·πr³.
trditev: MAT-OS-9/krogla#piramide
besedilo: »$$V = \frac{1}{3} \cdot 4\pi r^2 \cdot r = \frac{4}{3}\pi r^3.$$« -/
theorem piramide (r : ℝ) : 1 / 3 * (4 * π * r ^ 2) * r = 4 / 3 * π * r ^ 3 := by ring

/-- Iz vsakdanjega življenja (konzerva): r = 3: valj π·3²·6 = 54π, krogla 4/3·π·27 = 36π, 36π/54π = 2/3.
trditev: MAT-OS-9/krogla#konzerva
besedilo: »Račun za $r = 3\,\text{cm}$: valj ima $V = \pi \cdot 3^2 \cdot 6 = 54\pi\,\text{cm}^3$, krogla $V = \frac{4}{3}\pi \cdot 27 = 36\pi\,\text{cm}^3$, in res $\dfrac{36\pi}{54\pi} = \dfrac{2}{3}$.« -/
theorem konzerva :
    π * 3 ^ 2 * 6 = 54 * π ∧ 4 / 3 * π * 27 = 36 * π ∧ (4:ℝ) / 3 * π * 3 ^ 3 = 4 / 3 * π * 27 ∧
    (36 * π) / (54 * π) = 2 / 3 := by
  have := pi_pos
  refine ⟨by ring, by ring, by norm_num, by field_simp; ring⟩

/-- Iz vsakdanjega življenja (dežne kapljice): kapljica s 100-krat manjšim premerom ima
100³ = 1 000 000-krat manjšo prostornino: V(d) = 100³ · V(d/100).
trditev: MAT-OS-9/krogla#kapljice
besedilo: »Kapljica s stokrat manjšim premerom ima $100^3 = 1\,000\,000$-krat manjšo prostornino« -/
theorem kapljice (d : ℝ) :
    (100:ℝ) ^ 3 = 1000000 ∧ 4 / 3 * π * (d / 2) ^ 3 = 100 ^ 3 * (4 / 3 * π * (d / 100 / 2) ^ 3) :=
  ⟨by norm_num, by ring⟩

/-! ## Korak za korakom s številkami (tabela) -/

/-- Korak za korakom: r = 1: 4π ≈ 12,57, 4/3·π ≈ 4,19; r = 2: 16π ≈ 50,27, 32/3·π ≈ 33,51; r = 4:
64π ≈ 201,06, 256/3·π ≈ 268,08; pri 1 → 2 se površina poveča 4-krat, prostornina 8-krat.
trditev: MAT-OS-9/krogla#tabela-stevilke
besedilo: »Opazuj: ko polmer podvojimo ($1 \to 2$), se površina poveča $4$-krat ($4\pi \to 16\pi$), prostornina pa $8$-krat ($\frac{4}{3}\pi \to \frac{32}{3}\pi$).« -/
theorem tabela_stevilke :
    4 * π * 1 ^ 2 = 4 * π ∧ 4 / 3 * π * 1 ^ 3 = 4 / 3 * π ∧
    4 * π * 2 ^ 2 = 16 * π ∧ 4 / 3 * π * 2 ^ 3 = 32 / 3 * π ∧
    4 * π * 4 ^ 2 = 64 * π ∧ 4 / 3 * π * 4 ^ 3 = 256 / 3 * π ∧
    |4 * π - 12.57| < 0.005 ∧ |4 / 3 * π - 4.19| < 0.005 ∧ |16 * π - 50.27| < 0.005 ∧
    |32 / 3 * π - 33.51| < 0.005 ∧ |64 * π - 201.06| < 0.005 ∧ |256 / 3 * π - 268.08| < 0.005 ∧
    16 * π = 4 * (4 * π) ∧ 32 / 3 * π = 8 * (4 / 3 * π) := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  refine ⟨by ring, by ring, by ring, by ring, by ring, by ring, ?_, ?_, ?_, ?_, ?_, ?_, by ring, by ring⟩
  all_goals rw [abs_lt]; constructor <;> linarith

/-! ## Bolj natančno: polkrogla -/

/-- Bolj natančno: na višini h (0 ≤ h ≤ r) je presek polkrogle krog s ploščino π(r² − h²), presek valja brez stožca pa kolobar
{h ≤ ‖p‖ ≤ r}: zunanji krog πr², notranji (stožec) polmera h s ploščino πh², razlika π(r² − h²).
trditev: MAT-OS-9/krogla#kolobar
besedilo: »Presek valja brez stožca je kolobar (krog, iz katerega je izrezan manjši krog z istim središčem). Zunanji krog ima ploščino $\pi r^2$. Notranji krog je presek stožca; ker ima stožec enak polmer in višino, ima na višini $h$ polmer $h$ in ploščino $\pi h^2$. Ploščina kolobarja je $\pi r^2 - \pi h^2 = \pi(r^2 - h^2)$.« -/
theorem kolobar (r h : ℝ) (h0 : 0 ≤ h) (hr : h ≤ r) :
    presek (valjBrezStozca r) h = krog r \ Metric.ball 0 h ∧ Pl (krog r) = π * r ^ 2 ∧ Pl (krog h) = π * h ^ 2 ∧
    Pl (presek (valjBrezStozca r) h) = π * r ^ 2 - π * h ^ 2 ∧ π * r ^ 2 - π * h ^ 2 = π * (r ^ 2 - h ^ 2) ∧
    MeasureTheory.volume (presek (valjBrezStozca r) h) = ENNReal.ofReal (π * (r ^ 2 - h ^ 2)) := by
  have p := pi_pos
  have e : presek (valjBrezStozca r) h = krog r \ Metric.ball 0 h := by
    ext q; simp [presek, valjBrezStozca, krog, h0, hr]
  have hb : MeasureTheory.volume (Metric.ball (0 : Ravnina) h) = ENNReal.ofReal (π * h ^ 2) := by
    rw [EuclideanSpace.volume_ball_fin_two, ← ENNReal.ofReal_pow h0, ← ENNReal.ofReal_mul (by positivity)]; congr 1; ring
  have hk : MeasureTheory.volume (krog r) = ENNReal.ofReal (π * r ^ 2) := by
    rw [← pl_krog (h0.trans hr), Pl, ENNReal.ofReal_toReal (krog_komp r).measure_lt_top.ne]
  have hv : MeasureTheory.volume (presek (valjBrezStozca r) h) = ENNReal.ofReal (π * (r ^ 2 - h ^ 2)) := by
    have hsub : Metric.ball (0 : Ravnina) h ⊆ krog r := (Metric.ball_subset_ball hr).trans Metric.ball_subset_closedBall
    rw [e, MeasureTheory.measure_sdiff hsub
      measurableSet_ball.nullMeasurableSet (by rw [hb]; exact ENNReal.ofReal_ne_top), hb, hk,
      ← ENNReal.ofReal_sub _ (by positivity)]
    congr 1; ring
  refine ⟨e, pl_krog (h0.trans hr), pl_krog h0, ?_, by ring, hv⟩
  rw [Pl, hv, ENNReal.toReal_ofReal (mul_nonneg p.le (by nlinarith))]; ring
/-- Predpostavki trditve `kolobar` se dasta izpolniti (r = 5, h = 3). -/
example := kolobar 5 3 (by norm_num) (by norm_num)

/-- Valj brez stožca je merljiv (zaprta množica).
pomozno -/
theorem valjBrezStozca_merljiv (r : ℝ) : MeasurableSet (valjBrezStozca r) := by
  have a1 : IsClosed {x : Ravnina × ℝ | ‖x.1‖ ≤ r} := isClosed_le (by fun_prop) continuous_const
  have a2 : IsClosed {x : Ravnina × ℝ | 0 ≤ x.2} := isClosed_le continuous_const continuous_snd
  have a3 : IsClosed {x : Ravnina × ℝ | x.2 ≤ r} := isClosed_le continuous_snd continuous_const
  have a4 : IsClosed {x : Ravnina × ℝ | x.2 ≤ ‖x.1‖} := isClosed_le continuous_snd (by fun_prop)
  exact (a1.inter (a2.inter (a3.inter a4))).measurableSet

/-- Bolj natančno (Cavalierijevo načelo): telesi z enako velikima presekoma na vsaki višini imata enako prostornino; polkrogla in
valj brez stožca imata na vsaki višini enako velika preseka, zato imata enako prostornino.
trditev: MAT-OS-9/krogla#cavalieri
besedilo: »Na **vsaki višini** sta preseka enako velika. Telesi, ki imata na vsaki višini enako velika preseka, imata enako prostornino (Cavalierijevo načelo). Zato imata polkrogla in »valj minus stožec« enako prostornino:« -/
theorem cavalieri (r : ℝ) (hr : 0 ≤ r) :
    (∀ K L : Set (Ravnina × ℝ), MeasurableSet K → MeasurableSet L →
      (∀ h, MeasureTheory.volume (presek K h) = MeasureTheory.volume (presek L h)) → Vol K = Vol L) ∧
    (∀ h, MeasureTheory.volume (presek (polKrogla r) h) = MeasureTheory.volume (presek (valjBrezStozca r) h)) ∧
    Vol (polKrogla r) = Vol (valjBrezStozca r) := by
  have c : ∀ K L : Set (Ravnina × ℝ), MeasurableSet K → MeasurableSet L →
      (∀ h, MeasureTheory.volume (presek K h) = MeasureTheory.volume (presek L h)) → Vol K = Vol L :=
    fun K L hK hL h => congrArg ENNReal.toReal (cavalieri_mera K L hK hL h)
  have s : ∀ h, MeasureTheory.volume (presek (polKrogla r) h) = MeasureTheory.volume (presek (valjBrezStozca r) h) := by
    intro h
    by_cases hh : 0 ≤ h ∧ h ≤ r
    · rw [(kolobar r h hh.1 hh.2).2.2.2.2.2, ← (presek_krogle (by nlinarith [hh.1, hh.2])).2]
      congr 1; ext p; simp [presek, polKrogla, krogla, hh.1]
    · have e1 : presek (polKrogla r) h = ∅ := by
        refine Set.eq_empty_of_forall_notMem fun p hp => hh ⟨hp.2, ?_⟩
        have : ‖p‖ ^ 2 + h ^ 2 ≤ r ^ 2 := hp.1
        exact le_of_sq_le_sq (by nlinarith [sq_nonneg ‖p‖]) hr
      have e2 : presek (valjBrezStozca r) h = ∅ := Set.eq_empty_of_forall_notMem fun p hp => hh ⟨hp.2.1, hp.2.2.1⟩
      rw [e1, e2]
  exact ⟨c, s, c _ _ (polKrogla_merljiva r) (valjBrezStozca_merljiv r) s⟩
/-- Predpostavka trditve `cavalieri` se da izpolniti. -/
example := (cavalieri 5 (by norm_num)).1 (polKrogla 5) (valjBrezStozca 5) (polKrogla_merljiva 5) (valjBrezStozca_merljiv 5)
  (cavalieri 5 (by norm_num)).2.1

/-- Bolj natančno: prostornina polkrogle je prostornina valja minus prostornina stožca (oba s polmerom in višino r).
trditev: MAT-OS-9/krogla#polkrogla-razlika
besedilo: »$$V_{\text{polkrogle}} = \pi r^2 \cdot r - \frac{1}{3}\pi r^2 \cdot r$$« -/
theorem polkrogla_razlika (r : ℝ) (hr : 0 < r) : Vol (polKrogla r) = Vol (valj r r) - Vol (stozec r r) ∧
    Vol (polKrogla r) = π * r ^ 2 * r - 1 / 3 * π * r ^ 2 * r := by
  have h := vol_valja_stozca hr.le hr 0
  have k : Vol (polKrogla r) = π * r ^ 2 * r - 1 / 3 * π * r ^ 2 * r := by rw [(vol_krogle hr.le).2]; ring
  exact ⟨by rw [k, valj, stozec, h.1, h.2]; ring, k⟩
/-- Predpostavka trditve `polkrogla_razlika` se da izpolniti. -/
example := polkrogla_razlika 3 (by norm_num)

/-- Bolj natančno: πr³ − 1/3·πr³ = 2/3·πr³ je prostornina polkrogle.
trditev: MAT-OS-9/krogla#polkrogla-obrazec
besedilo: »$$V_{\text{polkrogle}} = \pi r^3 - \frac{1}{3}\pi r^3 = \frac{2}{3}\pi r^3.$$« -/
theorem polkrogla_obrazec (r : ℝ) (hr : 0 ≤ r) : Vol (polKrogla r) = π * r ^ 3 - 1 / 3 * π * r ^ 3 ∧
    π * r ^ 3 - 1 / 3 * π * r ^ 3 = 2 / 3 * π * r ^ 3 := ⟨by rw [(vol_krogle hr).2]; ring, by ring⟩
/-- Predpostavka trditve `polkrogla_obrazec` se da izpolniti. -/
example := polkrogla_obrazec 3 (by norm_num)

/-- Bolj natančno: cela krogla je dvakratnik polkrogle, 2 · 2/3·πr³ = 4/3·πr³.
trditev: MAT-OS-9/krogla#cela-krogla
besedilo: »Cela krogla je dvakratnik: $V = 2 \cdot \frac{2}{3}\pi r^3 = \frac{4}{3}\pi r^3$.« -/
theorem cela_krogla (r : ℝ) (hr : 0 ≤ r) : Vol (krogla r) = 2 * Vol (polKrogla r) ∧ Vol (krogla r) = 2 * (2 / 3 * π * r ^ 3) ∧
    2 * (2 / 3 * π * r ^ 3) = 4 / 3 * π * r ^ 3 := by
  have h := vol_krogle hr
  exact ⟨by rw [h.1, h.2]; ring, by rw [h.1]; ring, by ring⟩
/-- Predpostavka trditve `cela_krogla` se da izpolniti. -/
example := cela_krogla 3 (by norm_num)

/-- Bolj natančno: presek polkrogle na višini h (|h| ≤ r) je krog s polmerom √(r² − h²) in ploščino
π(r² − h²) = πr² − πh² (enako kot kolobar valja brez stožca); integral presekov od 0 do r je
πr²·r − 1/3·πr²·r = πr³ − 1/3·πr³ = 2/3·πr³; cela krogla je 2 · 2/3·πr³ = 4/3·πr³.
trditev: MAT-OS-9/krogla#polkrogla
besedilo: »$$V_{\text{polkrogle}} = \pi r^3 - \frac{1}{3}\pi r^3 = \frac{2}{3}\pi r^3.$$ Cela krogla je dvakratnik: $V = 2 \cdot \frac{2}{3}\pi r^3 = \frac{4}{3}\pi r^3$.« -/
theorem polkrogla (r : ℝ) (hr : 0 ≤ r) :
    (∀ h, |h| ≤ r → π * √(r ^ 2 - h ^ 2) ^ 2 = π * (r ^ 2 - h ^ 2)) ∧
    (∀ h : ℝ, π * r ^ 2 - π * h ^ 2 = π * (r ^ 2 - h ^ 2)) ∧
    ∫ h in (0:ℝ)..r, π * (r ^ 2 - h ^ 2) = π * r ^ 2 * r - 1 / 3 * π * r ^ 2 * r ∧
    π * r ^ 2 * r - 1 / 3 * π * r ^ 2 * r = π * r ^ 3 - 1 / 3 * π * r ^ 3 ∧
    π * r ^ 3 - 1 / 3 * π * r ^ 3 = 2 / 3 * π * r ^ 3 ∧ 2 * (2 / 3 * π * r ^ 3) = 4 / 3 * π * r ^ 3 := by
  refine ⟨fun h hh => ?_, fun h => by ring, ?_, by ring, by ring, by ring⟩
  · rw [Real.sq_sqrt]; nlinarith [abs_le.1 hh, sq_abs h, abs_nonneg h]
  · have hF : ∀ x ∈ Set.uIcc (0:ℝ) r, HasDerivAt (fun h : ℝ => π * (r ^ 2 * h - h ^ 3 / 3))
        (π * (r ^ 2 - x ^ 2)) x := by
      intro x _
      have := (((hasDerivAt_id x).const_mul (r ^ 2)).sub ((hasDerivAt_pow 3 x).div_const 3)).const_mul π
      convert this using 1; simp; ring
    have hc : Continuous (fun h : ℝ => π * (r ^ 2 - h ^ 2)) := by fun_prop
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF (hc.intervalIntegrable 0 r)]
    ring
/-- Predpostavka trditve `polkrogla` se da izpolniti (r = 1, h = 0). -/
example := (polkrogla 5 (by norm_num)).1 3 (by norm_num)

/-! ## Preveri se -/

/-- Preveri se (1): r = 3: P = 4π·3² = 36π, V = 4/3·π·3³ = 4/3·π·27 = 36π; napačni: 4π·27 = 108π (brez
deljenja s 3), 4π·3 = 12π (brez kvadrata), r = 6: 144π in 288π.
trditev: MAT-OS-9/krogla#preveri1
besedilo: »$P = 4\pi \cdot 3^2 = 36\pi\,\text{cm}^2$ in $V = \frac{4}{3}\pi \cdot 3^3 = \frac{4}{3}\pi \cdot 27 = 36\pi\,\text{cm}^3$.« -/
theorem preveri1 :
    4 * π * 3 ^ 2 = 36 * π ∧ 4 / 3 * π * 3 ^ 3 = 4 / 3 * π * 27 ∧ 4 / 3 * π * 27 = 36 * π ∧
    4 * π * 27 = 108 * π ∧ 4 * π * 3 = 12 * π ∧ 4 * π * 6 ^ 2 = 144 * π ∧ 4 / 3 * π * 6 ^ 3 = 288 * π := by
  refine ⟨by ring, by norm_num, by ring, by ring, by ring, by ring, by ring⟩

/-- Preveri se (1), napačna pot: 4π · 27 = 108π je brez deljenja s 3; prostornina krogle s polmerom 3 je 36π.
trditev: MAT-OS-9/krogla#preveri1-brez-deljenja
besedilo: »Pri prostornini si pozabil deliti s $3$: $4\pi \cdot 27 = 108\pi$. Formula je $V = \frac{4}{3}\pi r^3$.« -/
theorem preveri1_brez_deljenja : 4 * π * 27 = 108 * π ∧ Vk 3 = 4 / 3 * π * 3 ^ 3 ∧ Vk 3 = 36 * π ∧ Vk 3 = 108 * π / 3 ∧
    Vk 3 ≠ 108 * π := by
  have hp := pi_pos
  have h := vk (show (0:ℝ) ≤ 3 by norm_num)
  exact ⟨by ring, h, by rw [h]; ring, by rw [h]; ring, by rw [h]; intro k; linarith⟩

/-- Preveri se (2): d = 2, r = 1: s π ≈ 3 je 4/3·3·1³ = 4, točno 4/3·π ≈ 4,19; napačni: r = 2 da
4/3·π·8 ≈ 34 (8-krat več), 4πr² ≈ 12,6 ≈ 13 je površina, kocka 2·2·2 = 8, krogla zapolni nekaj več kot
polovico kocke.
trditev: MAT-OS-9/krogla#preveri2
besedilo: »Polmer je $1\,\text{cm}$. Z $\pi \approx 3$: $V \approx \frac{4}{3} \cdot 3 \cdot 1^3 = 4\,\text{cm}^3$. Natančneje $\frac{4}{3}\pi\,\text{cm}^3 \approx 4{,}19\,\text{cm}^3$.« -/
theorem preveri2 :
    (2:ℝ) / 2 = 1 ∧ (4:ℝ) / 3 * 3 * 1 ^ 3 = 4 ∧ |4 / 3 * π * 1 ^ 3 - 4.19| < 0.005 ∧
    |4 / 3 * π * 2 ^ 3 - 34| < 0.5 ∧ 4 / 3 * π * 2 ^ 3 = 8 * (4 / 3 * π * 1 ^ 3) ∧
    |4 * π * 1 ^ 2 - 12.6| < 0.05 ∧ |4 * π * 1 ^ 2 - 13| < 0.5 ∧ (2:ℝ) * 2 * 2 = 8 ∧
    8 / 2 < 4 / 3 * π * 1 ^ 3 ∧ 4 / 3 * π * 1 ^ 3 < 8 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  refine ⟨by norm_num, by norm_num, ?_, ?_, by ring, ?_, ?_, by norm_num, by linarith, by linarith⟩
  all_goals rw [abs_lt]; constructor <;> linarith

/-- Preveri se (3): pri dvakratnem polmeru (r > 0) je razmerje prostornin 2³ = 8, površin 2² = 4 (faktor 4/3
in π se pokrajšata); pri trikratnem 3² = 9 in 3³ = 27 ≠ 2·9 = 18.
trditev: MAT-OS-9/krogla#preveri3
besedilo: »Faktor povečave polmera se v površini kvadrira, v prostornini pa kubira.« -/
theorem preveri3 (r : ℝ) (hr : 0 < r) :
    (4 / 3 * π * (2 * r) ^ 3) / (4 / 3 * π * r ^ 3) = 2 ^ 3 ∧
    (4 * π * (2 * r) ^ 2) / (4 * π * r ^ 2) = 2 ^ 2 ∧ (2:ℝ) ^ 3 = 8 ∧ (2:ℝ) ^ 2 = 4 ∧
    (3:ℝ) ^ 2 = 9 ∧ (3:ℝ) ^ 3 = 27 ∧ (2:ℝ) * 9 ≠ 27 := by
  have := pi_pos
  refine ⟨by field_simp, by field_simp, by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num⟩
/-- Predpostavka trditve `preveri3` se da izpolniti (r = 1). -/
example := preveri3 3 (by norm_num)

/-- Preveri se (3), napačna pot: prostornina je premo sorazmerna z r³ (V/r³ je stalno 4/3·π), pri 2r je 8-krat in ne 2-krat
večja.
trditev: MAT-OS-9/krogla#preveri3-kub
besedilo: »Prostornina ni sorazmerna s polmerom, ampak z $r^3$: $(2r)^3 = 8r^3$.« -/
theorem preveri3_kub (r : ℝ) (hr : 0 < r) : Vk r / r ^ 3 = 4 / 3 * π ∧ (2 * r) ^ 3 = 8 * r ^ 3 ∧ Vk (2 * r) = 8 * Vk r ∧
    Vk (2 * r) ≠ 2 * Vk r := by
  have h1 := vk hr.le
  have h2 := vk (show 0 ≤ 2 * r by linarith)
  have hp : 0 < π * r ^ 3 := by positivity
  exact ⟨by rw [h1]; field_simp, by ring, by rw [h1, h2]; ring, by rw [h1, h2]; intro k; nlinarith⟩
/-- Predpostavka trditve `preveri3_kub` se da izpolniti. -/
example := preveri3_kub 3 (by norm_num)

/-- Preveri se (4): 4/3·π·r³ = 288π natanko tedaj, ko r³ = 288·3/4 = 216, torej natanko pri r = 6;
preizkus 4/3·π·216 = 288π; napačni: √216 ≈ 14,7, 288·4/3 = 384 in ∛384 ≈ 7,3.
trditev: MAT-OS-9/krogla#preveri4
besedilo: »$\frac{4}{3}\pi r^3 = 288\pi$, zato $r^3 = 288 \cdot \frac{3}{4} = 216$ in $r = 6\,\text{cm}$, ker $6^3 = 216$. Preizkus: $\frac{4}{3}\pi \cdot 216 = 288\pi$.« -/
theorem preveri4 (r : ℝ) :
    (4 / 3 * π * r ^ 3 = 288 * π ↔ r = 6) ∧ (288:ℝ) * (3 / 4) = 216 ∧ 4 / 3 * π * 216 = 288 * π ∧
    |√(216 : ℝ) - 14.7| < 0.05 ∧ (288:ℝ) * (4 / 3) = 384 ∧ |(384 : ℝ) ^ ((1 : ℝ) / 3) - 7.3| < 0.05 := by
  have hp := pi_pos
  refine ⟨⟨fun h => ?_, by rintro rfl; ring⟩, by norm_num, by ring, ?_, by norm_num, ?_⟩
  · have h3 : r ^ 3 = 216 := by nlinarith
    nlinarith [sq_nonneg (r - 6), sq_nonneg (r + 3)]
  · have h1 : (14.65 : ℝ) < √216 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
    have h2 : √216 < (14.75 : ℝ) := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
    rw [abs_lt]; constructor <;> linarith
  · set c := (384 : ℝ) ^ ((1 : ℝ) / 3) with hcdef
    have hc : c ^ 3 = 384 := by
      rw [hcdef, ← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]; norm_num
    have hc0 : 0 < c := by positivity
    rw [abs_lt]; constructor
    · by_contra h; push Not at h
      have := pow_le_pow_left₀ hc0.le (show c ≤ 7.25 by linarith) 3
      norm_num at this; linarith
    · by_contra h; push Not at h
      have := pow_le_pow_left₀ (by norm_num) (show (7.35 : ℝ) ≤ c by linarith) 3
      norm_num at this; linarith

/-- Preveri se (4), napačna pot: √216 (≈ 14,7) ni rešitev enačbe r³ = 216; edina rešitev je 6, ker je 6 · 6 · 6 = 216.
trditev: MAT-OS-9/krogla#preveri4-koren
besedilo: »To je $\sqrt{216}$, kvadratni koren. Kub odpraviš s kubičnim korenom: $6 \cdot 6 \cdot 6 = 216$.« -/
theorem preveri4_koren (r : ℝ) : |√(216:ℝ) - 14.7| < 0.05 ∧ √(216:ℝ) ^ 2 = 216 ∧ √(216:ℝ) ^ 3 ≠ 216 ∧ (r ^ 3 = 216 ↔ r = 6) ∧
    (6:ℝ) * 6 * 6 = 216 :=
  ⟨(preveri4 r).2.2.2.1, Real.sq_sqrt (by norm_num), (napacen_koren 1 1 (by norm_num) (by norm_num)).2.2.2.2.2,
    (kubicni_koren r).2, by norm_num⟩

/-- Preveri se (4), napačna pot: 288 · 4/3 = 384; pravilno je prostornina 288π natanko pri r³ = 288 · 3/4 = 216 ≠ 384.
trditev: MAT-OS-9/krogla#preveri4-delil
besedilo: »Pomnožil si s $\frac{4}{3}$ namesto delil: $288 \cdot \frac{4}{3} = 384$. Pravilno je $r^3 = 288 \cdot \frac{3}{4}$.« -/
theorem preveri4_delil (r : ℝ) (hr : 0 < r) : (288:ℝ) * (4 / 3) = 384 ∧ (Vk r = 288 * π ↔ r ^ 3 = 288 * (3 / 4)) ∧
    (288:ℝ) * (3 / 4) ≠ 384 := by
  have hp := pi_pos
  refine ⟨by norm_num, ?_, by norm_num⟩
  rw [vk hr.le]
  exact ⟨fun h => mul_left_cancel₀ hp.ne' (by linarith), fun h => by rw [show 4 / 3 * π * r ^ 3 = 4 / 3 * π * (r ^ 3) from rfl, h]; ring⟩
/-- Predpostavka trditve `preveri4_delil` se da izpolniti. -/
example := preveri4_delil 6 (by norm_num)

/-- Preveri se (5): pri polmeru Zemlje R = 3,7·ρ (ρ polmer Lune) je razmerje prostornin 3,7³ ≈ 50,7
(≈ 50 Lun); napačni: 3,7² ≈ 13,7 (≈ 14, razmerje površin), 3·3,7 = 11,1 (≈ 11).
trditev: MAT-OS-9/krogla#preveri5
besedilo: »Obe telesi sta približno krogli, zato je razmerje prostornin $3{,}7^3 \approx 50{,}7$. V Zemljo bi po prostornini šlo okoli $50$ Lun.« -/
theorem preveri5 (ρ : ℝ) (hρ : 0 < ρ) :
    (4 / 3 * π * (3.7 * ρ) ^ 3) / (4 / 3 * π * ρ ^ 3) = 3.7 ^ 3 ∧ |(3.7 : ℝ) ^ 3 - 50.7| < 0.05 ∧
    |(3.7 : ℝ) ^ 3 - 50| < 1 ∧ |(3.7 : ℝ) ^ 2 - 13.7| < 0.05 ∧ |(3.7 : ℝ) ^ 2 - 14| < 0.5 ∧
    (3:ℝ) * 3.7 = 11.1 := by
  have := pi_pos
  refine ⟨by field_simp, ?_, ?_, ?_, ?_, by norm_num⟩ <;> norm_num [abs_lt]
/-- Predpostavka trditve `preveri5` se da izpolniti (ρ = 1). -/
example := preveri5 1.74 (by norm_num)

/-- Preveri se (5), napačna pot: 3 · 3,7 = 11,1; pravo razmerje prostornin pri 3,7-krat večjem polmeru je 3,7³.
trditev: MAT-OS-9/krogla#preveri5-napaka
besedilo: »Razmerje si pomnožil s $3$ ($3 \cdot 3{,}7 = 11{,}1$), namesto da bi ga potenciral na tretjo.« -/
theorem preveri5_napaka (ρ : ℝ) (hρ : 0 < ρ) : (3:ℝ) * 3.7 = 11.1 ∧ Vk (3.7 * ρ) / Vk ρ = 3.7 ^ 3 ∧ (3.7:ℝ) ^ 3 ≠ 11.1 := by
  have := pi_pos
  refine ⟨by norm_num, ?_, by norm_num⟩
  rw [vk hρ.le, vk (by positivity)]; field_simp
/-- Predpostavka trditve `preveri5_napaka` se da izpolniti. -/
example := preveri5_napaka 1.74 (by norm_num)

end Evklid.Lekcije.MAT_OS_9.Krogla
