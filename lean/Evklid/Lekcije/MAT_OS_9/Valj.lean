/-
vir: content/lessons/MAT-OS-9/valj.md
sha256: 3e56fe73147eda6354b829253e2f455746e23bee2281ea7f7c462ad5a45fe86d
Model: formule so funkcije na ℝ: `O r = π r²`, `V r v = π r² v`, `pl r v = 2π r v`, `P r v = 2·O r + pl r v`.
Prostornina je dokazana kot mera: valj je množica (krog s polmerom r v ravnini) × (0, v) v
`EuclideanSpace ℝ (Fin 2) × ℝ` z Lebesguovo mero, in ima prostornino π r² v (`prostornina_mera`); telo `valj r v` je
zaprta oblika (daljice nad krogom), `Vol`, `Pl` sta meri, `plValja` je ploščina pravokotnika 2πr × v (razvit plašč),
`povValja` ploščina mreže (dva kroga in razvit plašč); `mere` pove, da so enake V, O, pl, P. Vrtenina: točka (ρ, h)
pravokotnika opiše vse (ρ·e, h), ‖e‖ = 1. Osni presek so točke (s·e, h) valja za poljubno smer e. Arhimedova
trditev je primerjava mer: krogla s polmerom r v ℝ³ (`EuclideanSpace ℝ (Fin 3)`) in valj s polmerom r in višino
2r. Količine so brez enot (cm, m, l so le v docstringih); decimalna števila so točni ulomki. »≈ a« na k decimalk je
|x − a| < ½·10⁻ᵏ (pri »približno N l« |x − N| < 1/2, pri »približno 100 l« na desetice |x − 100| < 5); meje za π
so `Real.pi_gt_d6`/`Real.pi_lt_d6` (pri 518π `pi_gt_d20`/`pi_lt_d20`).
Ni v Leanu: zgodovina (Arhimed, Cicero) in da se krogla »natanko prilega« v valj (geometrijska lega; dokazano je
le razmerje prostornin krogle s polmerom r in valja s polmerom r, višino 2r); pojmi (osnovni ploskvi, plašč, os,
višina, mreža) kot definicije; da se plašč razvije v pravokotnik 2πr × v oz. da je ploščina
ukrivljene ploskve 2πrv (ploščina ploskve v prostoru in dolžina krožnice — zahtevno, še ni dokazano; ploščina
plašča je tu ploščina pravokotnika 2πr × v); kviz 1 (pojmi; krožni izsek je plašč stožca); risba, simulacija, zgodba
o pločevinki (opis, njene trditve so dokazane kot formule); da valjar v enem obratu povalja natanko svoj plašč
(vzeto iz lekcije); vprašanja, ponujeni odgovori in učenčev račun v kvizu 3 kot celota (dokazani so pravilni koraki
in napaka v koraku 4); izbira formule in recept (navodila).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_9.Valj

open Real MeasureTheory

/-- Ploščina osnovne ploskve O = π r². -/
noncomputable def O (r : ℝ) : ℝ := π * r ^ 2

/-- Prostornina valja V = π r² v. -/
noncomputable def V (r v : ℝ) : ℝ := π * r ^ 2 * v

/-- Ploščina plašča pl = 2π r v. -/
noncomputable def pl (r v : ℝ) : ℝ := 2 * π * r * v

/-- Površina valja P = 2O + pl. -/
noncomputable def P (r v : ℝ) : ℝ := 2 * O r + pl r v

/-- Pomožno: |k·π − c| < e iz mej 3,141592 < π < 3,141593 (k ≥ 0).
pomozno – orodje: meje za π -/
theorem blizu (k c e : ℝ) (hk : 0 ≤ k) (h1 : c - e < k * 3.141592) (h2 : k * 3.141593 < c + e) :
    |k * π - c| < e := by
  have l := Real.pi_gt_d6
  have u := Real.pi_lt_d6
  rw [abs_lt]
  constructor <;> nlinarith

/-- Predpostavke `blizu` se dajo izpolniti (49π ≈ 153,94). -/
example := blizu 49 (15394 / 100) (1 / 200) (by norm_num) (by norm_num) (by norm_num)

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

/-- Pokončni valj s polmerom r in višino v (pokončna prizma nad krogom). -/
noncomputable def valj (r v : ℝ) : Set (Ravnina × ℝ) := prizma (krog r) 0 v

/-- Razvit plašč valja: pravokotnik, katerega ena stranica je obseg osnovnega kroga 2πr, druga pa višina v; ploščina je mera. -/
noncomputable def plValja (r v : ℝ) : ℝ := (volume (Icc 0 (2 * π * r) ×ˢ Icc 0 v)).toReal

/-- Površina valja iz mreže: dva kroga in razvit plašč. -/
noncomputable def povValja (r v : ℝ) : ℝ := Pl (krog r) + Pl (krog r) + plValja r v

/-- Točke valja: od osi so oddaljene največ r, njihova višina je med 0 in v.
pomozno -/
theorem mem_valj {r v : ℝ} (hv : 0 < v) (x : Ravnina × ℝ) : x ∈ valj r v ↔ ‖x.1‖ ≤ r ∧ x.2 ∈ Icc 0 v := by
  simp only [valj, prizma, krog, mem_ofPred_eq, mem_closedBall_zero_iff, smul_zero, add_zero]
  constructor
  · rintro ⟨b, hb, u, hu, rfl⟩
    exact ⟨hb, mul_nonneg hu.1 hv.le, by nlinarith [hu.2]⟩
  · rintro ⟨h1, h2⟩
    exact ⟨x.1, h1, x.2 / v, ⟨div_nonneg h2.1 hv.le, (div_le_one hv).2 h2.2⟩, by rw [div_mul_cancel₀ _ hv.ne']⟩

/-- Mere valja: ploščina kroga je O, razvitega plašča pl, mreže P, prostornina telesa je V.
pomozno -/
theorem mere {r v : ℝ} (hr : 0 ≤ r) (hv : 0 < v) :
    Pl (krog r) = O r ∧ plValja r v = pl r v ∧ povValja r v = P r v ∧ Vol (valj r v) = V r v := by
  have h1 : Pl (krog r) = O r := pl_krog hr
  have h2 : plValja r v = pl r v := by
    rw [plValja, Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Icc, Real.volume_Icc, ENNReal.toReal_mul, sub_zero,
      sub_zero, ENNReal.toReal_ofReal (by positivity), ENNReal.toReal_ofReal hv.le, pl]
  exact ⟨h1, h2, by rw [povValja, h1, h2, P]; ring, by rw [valj, (vol_valja_stozca hr hv 0).1, V]⟩

end Telesa

/-! ## Splošne formule -/

/-- Razlaga (prostornina) kot mera: valj s polmerom r ≥ 0 in višino v (krog × interval (0, v)) ima prostornino
π r² v = O · v (pri v < 0 je množica prazna in obe strani sta 0, ker je `ENNReal.ofReal` negativnega števila 0).
trditev: MAT-OS-9/valj#prostornina
besedilo: »$$V = \pi r^2 v$$« -/
theorem prostornina_mera (r v : ℝ) (hr : 0 ≤ r) :
    volume (Metric.ball (0 : EuclideanSpace ℝ (Fin 2)) r ×ˢ Set.Ioo (0 : ℝ) v) = ENNReal.ofReal (V r v) := by
  rw [Measure.volume_eq_prod, Measure.prod_prod, EuclideanSpace.volume_ball_fin_two, Real.volume_Ioo, sub_zero,
    ← ENNReal.ofReal_pow hr, ← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_mul (by positivity)]
  unfold V
  congr 1
  ring

/-- Predpostavka `prostornina_mera` se da izpolniti (r = 3). -/
example := prostornina_mera 3 10 (by norm_num)

/-- Razlaga (prostornina): vsaka plast valja na višini h med 0 in v je krog s ploščino O = πr², nad v in pod 0 valj nima
točk, zato je prostornina valja (mera telesa) O · v.
trditev: MAT-OS-9/valj#plasti
besedilo: »Vsaka plast ima ploščino osnovne ploskve $O = \pi r^2$, plasti pa sežejo do višine $v$. Tako kot pri prizmi je prostornina ploščina osnovne ploskve krat višina« -/
theorem plasti (r v : ℝ) (hr : 0 ≤ r) (hv : 0 < v) :
    (∀ h ∈ Set.Icc 0 v, presek (valj r v) h = krog r) ∧ (∀ h, h ∉ Set.Icc 0 v → presek (valj r v) h = ∅) ∧
    Pl (krog r) = π * r ^ 2 ∧ Vol (valj r v) = Pl (krog r) * v := by
  refine ⟨fun h hh => ?_, fun h hh => (presek_prazen _ _ hv hh).1, pl_krog hr, vol_prizme (krog_komp r) 0 hv⟩
  rw [valj, presek_prizme _ _ hv hh]; simp
/-- Predpostavke trditve `plasti` se dajo izpolniti. -/
example := (plasti 3 10 (by norm_num) (by norm_num)).1 5 (by norm_num)

/-- Zakaj se tega učimo (Arhimed): krogla s polmerom r ≥ 0 ima dve tretjini prostornine valja s polmerom r in
višino 2r (4/3 π r³ = 2/3 · π r² · 2r).
trditev: MAT-OS-9/valj#arhimed
besedilo: »da ima krogla, ki se natanko prilega v valj, dve tretjini prostornine tega valja« -/
theorem arhimed (r : ℝ) (hr : 0 ≤ r) :
    volume (Metric.ball (0 : EuclideanSpace ℝ (Fin 3)) r) =
      ENNReal.ofReal (2 / 3) * volume (Metric.ball (0 : EuclideanSpace ℝ (Fin 2)) r ×ˢ Set.Ioo (0 : ℝ) (2 * r)) := by
  rw [prostornina_mera r (2 * r) hr, EuclideanSpace.volume_ball_fin_three,
    ← ENNReal.ofReal_pow hr, ← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_mul (by norm_num)]
  unfold V
  congr 1
  ring

/-- Predpostavka `arhimed` se da izpolniti. -/
example := arhimed 1 (by norm_num)

/-- Razlaga (plašč): razvit plašč je pravokotnik 2πr × v, njegova ploščina je pl = 2πrv.
trditev: MAT-OS-9/valj#plasc-formula
besedilo: »$$\mathrm{pl} = 2\pi r v$$« -/
theorem plasc_formula (r v : ℝ) (hr : 0 ≤ r) (hv : 0 < v) : plValja r v = 2 * π * r * v := (mere hr hv).2.1
/-- Predpostavke trditve `plasc_formula` se dajo izpolniti. -/
example := plasc_formula 3 10 (by norm_num) (by norm_num)

/-- Razlaga (površina): spodnja in zgornja osnovna ploskev valja (preseka na višinah 0 in v) imata obe ploščino kroga O, zato je
ploščina mreže (dva kroga in razvit plašč) P = 2O + pl.
trditev: MAT-OS-9/valj#povrsina-mreza
besedilo: »$$P = 2O + \mathrm{pl}$$« -/
theorem povrsina_mreza (r v : ℝ) (hr : 0 ≤ r) (hv : 0 < v) :
    Pl (presek (valj r v) 0) = Pl (krog r) ∧ Pl (presek (valj r v) v) = Pl (krog r) ∧
    povValja r v = 2 * Pl (krog r) + plValja r v := by
  have q := (plasti r v hr hv).1
  exact ⟨by rw [q 0 ⟨le_rfl, hv.le⟩], by rw [q v ⟨hv.le, le_rfl⟩], by unfold povValja; ring⟩
/-- Predpostavke trditve `povrsina_mreza` se dajo izpolniti. -/
example := povrsina_mreza 3 10 (by norm_num) (by norm_num)

/-- Razlaga (površina): P = 2πr² + 2πrv.
trditev: MAT-OS-9/valj#povrsina-obrazec
besedilo: »$$P = 2\pi r^2 + 2\pi r v$$« -/
theorem povrsina_obrazec (r v : ℝ) (hr : 0 ≤ r) (hv : 0 < v) : povValja r v = 2 * π * r ^ 2 + 2 * π * r * v := by
  rw [(mere hr hv).2.2.1]; unfold P O pl; ring
/-- Predpostavke trditve `povrsina_obrazec` se dajo izpolniti. -/
example := povrsina_obrazec 3 10 (by norm_num) (by norm_num)

/-- Razlaga (površina): v obeh členih je skupni faktor 2πr, zato P = 2πr(r + v).
trditev: MAT-OS-9/valj#povrsina-faktor
besedilo: »Oba člena imata skupni faktor $2\pi r$, zato lahko pišemo tudi $P = 2\pi r (r + v)$.« -/
theorem povrsina_faktor (r v : ℝ) (hr : 0 ≤ r) (hv : 0 < v) : 2 * π * r ^ 2 = 2 * π * r * r ∧
    2 * π * r * r + 2 * π * r * v = 2 * π * r * (r + v) ∧ povValja r v = 2 * π * r * (r + v) :=
  ⟨by ring, by ring, by rw [povrsina_obrazec r v hr hv]; ring⟩
/-- Predpostavke trditve `povrsina_faktor` se dajo izpolniti. -/
example := povrsina_faktor 3 10 (by norm_num) (by norm_num)

/-- Povzetek (vrtenina): valj so natanko točke, ki jih opiše pravokotnik [0, r] × [0, v] pri vrtenju okoli stranice dolžine v:
točka (ρ, h) pravokotnika gre v (ρ·e, h) za vsako smer e. Stranica ob osi je višina, sosednja polmer.
trditev: MAT-OS-9/valj#vrtenina
besedilo: »Valj je vrtenina: nastane z vrtenjem pravokotnika okoli ene stranice. Ta stranica je višina, sosednja je polmer.« -/
theorem vrtenina (r v : ℝ) (hv : 0 < v) (x : Ravnina × ℝ) :
    x ∈ valj r v ↔ ∃ ρ ∈ Set.Icc 0 r, ∃ h ∈ Set.Icc 0 v, ∃ e : Ravnina, ‖e‖ = 1 ∧ x = (ρ • e, h) := by
  rw [mem_valj hv]
  constructor
  · rintro ⟨h1, h2⟩
    by_cases h0 : x.1 = 0
    · refine ⟨0, ⟨le_rfl, (norm_nonneg _).trans h1⟩, x.2, h2, EuclideanSpace.single 0 1, by simp, ?_⟩
      rw [zero_smul, ← h0]
    · refine ⟨‖x.1‖, ⟨norm_nonneg _, h1⟩, x.2, h2, ‖x.1‖⁻¹ • x.1, ?_, ?_⟩
      · rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.2 h0)]
      · rw [smul_smul, mul_inv_cancel₀ (norm_ne_zero_iff.2 h0), one_smul]
  · rintro ⟨ρ, hρ, h, hh, e, he, rfl⟩
    exact ⟨by rw [norm_smul, he, mul_one, Real.norm_of_nonneg hρ.1]; exact hρ.2, hh⟩
/-- Predpostavka trditve `vrtenina` se da izpolniti: zastavica 4 × 7 okoli stranice 7. -/
example := (vrtenina 4 7 (by norm_num) (0, 7)).1 ((mem_valj (by norm_num) _).2 (by norm_num))

/-- Osni presek: ravnina skozi os v smeri e (enotski vektor) ima točke (s·e, h); valj prereže v pravokotniku [−r, r] × [0, v]
(stranici 2r in v), ki je unija dveh kopij pravokotnika r × v ob osi.
trditev: MAT-OS-9/valj#osni-presek
besedilo: »Valj prerežemo z ravnino, ki vsebuje os. Presek je pravokotnik s stranicama $2r$ in $v$: to sta dve kopiji prvotnega pravokotnika, iz katerega je valj nastal, položeni druga ob drugo« -/
theorem osni_presek (r v : ℝ) (hr : 0 ≤ r) (hv : 0 < v) (e : Ravnina) (he : ‖e‖ = 1) :
    {q : ℝ × ℝ | (q.1 • e, q.2) ∈ valj r v} = Set.Icc (-r) r ×ˢ Set.Icc 0 v ∧ r - -r = 2 * r ∧
    Set.Icc (-r) r ×ˢ Set.Icc 0 v = Set.Icc (-r) 0 ×ˢ Set.Icc 0 v ∪ Set.Icc 0 r ×ˢ Set.Icc 0 v := by
  refine ⟨?_, by ring, ?_⟩
  · ext q
    rw [Set.mem_ofPred_eq, mem_valj hv, norm_smul, he, mul_one, Real.norm_eq_abs, abs_le]; rfl
  · rw [← Set.union_prod, Set.Icc_union_Icc_eq_Icc (by linarith) hr]

/-- Smer za zgled: (1, 0). -/
example := osni_presek 3 10 (by norm_num) (by norm_num) (EuclideanSpace.single 0 1) (by simp)

/-- Povzetek (osni presek): presek je pravokotnik 2r krat v; kvadrat (stranica a) je natanko tedaj, ko je v = 2r.
trditev: MAT-OS-9/valj#enakostranicni
besedilo: »Osni presek je pravokotnik $2r$ krat $v$. Enakostranični valj ima $v = 2r$.« -/
theorem enakostranicni (r v : ℝ) (hr : 0 < r) (hv : 0 < v) (e : Ravnina) (he : ‖e‖ = 1) :
    {q : ℝ × ℝ | (q.1 • e, q.2) ∈ valj r v} = Set.Icc (-r) r ×ˢ Set.Icc 0 v ∧
    ((∃ a : ℝ, {q : ℝ × ℝ | (q.1 • e, q.2) ∈ valj r v} = Set.Icc (-(a / 2)) (a / 2) ×ˢ Set.Icc 0 a) ↔ v = 2 * r) := by
  have h := (osni_presek r v hr.le hv e he).1
  refine ⟨h, ?_⟩
  rw [h]
  constructor
  · rintro ⟨a, ha⟩
    have k1 : ((r, v) : ℝ × ℝ) ∈ Set.Icc (-(a / 2)) (a / 2) ×ˢ Set.Icc 0 a := by
      rw [← ha]; exact ⟨⟨by linarith, le_rfl⟩, hv.le, le_rfl⟩
    have a1 : r ≤ a / 2 := k1.1.2
    have a2 : v ≤ a := k1.2.2
    have k2 : ((a / 2, a) : ℝ × ℝ) ∈ Set.Icc (-r) r ×ˢ Set.Icc 0 v := by
      rw [ha]; exact ⟨⟨by linarith, le_rfl⟩, by linarith, le_rfl⟩
    have a3 : a / 2 ≤ r := k2.1.2
    have a4 : a ≤ v := k2.2.2
    linarith
  · rintro rfl
    exact ⟨2 * r, by rw [mul_div_cancel_left₀ _ (two_ne_zero)]⟩
/-- Predpostavke trditve `enakostranicni` se dajo izpolniti (r = 3, v = 6). -/
example := (enakostranicni 3 6 (by norm_num) (by norm_num) (EuclideanSpace.single 0 1) (by simp)).2.2 (by norm_num)

/-- 1 dm v cm. -/
noncomputable def dm : ℝ := 10

/-- Liter: prostornina kocke z robom 1 dm (v cm³). -/
noncomputable def litr : ℝ := Vol (kocka dm)

/-- Povzetek: 1 l = 1 dm³ = 1000 cm³.
trditev: MAT-OS-9/valj#liter-dm3
besedilo: »$1\,\text{l} = 1\,\text{dm}^3 = 1000\,\text{cm}^3$.« -/
theorem liter_dm3 : litr = dm ^ 3 ∧ dm ^ 3 = 1000 := ⟨vol_kocke (by norm_num [dm]), by norm_num [dm]⟩

/-- Razlaga (enote): če dolžine izrazimo v k-krat manjši enoti, se površina pomnoži s k² (kvadratne enote), prostornina s k³
(kubične); 1 l = 1 dm³ = 1000 cm³.
trditev: MAT-OS-9/valj#enote
besedilo: »Površino merimo v kvadratnih enotah ($\text{cm}^2$, $\text{m}^2$), prostornino v kubičnih ($\text{cm}^3$, $\text{dm}^3$). Velja $1\,\text{l} = 1\,\text{dm}^3 = 1000\,\text{cm}^3$« -/
theorem enote (k r v : ℝ) (hk : 0 < k) (hr : 0 ≤ r) (hv : 0 < v) :
    povValja (k * r) (k * v) = k ^ 2 * povValja r v ∧ Vol (valj (k * r) (k * v)) = k ^ 3 * Vol (valj r v) ∧
    litr = dm ^ 3 ∧ dm ^ 3 = 1000 := by
  have a := mere (mul_nonneg hk.le hr) (mul_pos hk hv)
  have b := mere hr hv
  exact ⟨by rw [a.2.2.1, b.2.2.1]; unfold P O pl; ring, by rw [a.2.2.2, b.2.2.2]; unfold V; ring, liter_dm3⟩
/-- Predpostavke trditve `enote` se dajo izpolniti (dm v cm). -/
example := enote 10 3 4 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga, Povzetek: V = O · v.
trditev: MAT-OS-9/valj#prostornina-o-v
besedilo: »Prostornina: $V = O \cdot v = \pi r^2 v$.« -/
theorem V_O (r v : ℝ) : V r v = O r * v := by
  unfold V O; ring

/-- Razlaga, Povzetek: P = 2π r² + 2π r v = 2π r (r + v).
trditev: MAT-OS-9/valj#povrsina
besedilo: »Površina: $P = 2O + \mathrm{pl} = 2\pi r^2 + 2\pi r v = 2\pi r (r + v)$.« -/
theorem P_razpis (r v : ℝ) : P r v = 2 * π * r ^ 2 + 2 * π * r * v ∧ P r v = 2 * π * r * (r + v) := by
  unfold P O pl; constructor <;> ring

/-- Razlaga, Pogoste napake, Povzetek, Preveri se 2: dvakrat večji polmer (enaka višina) da štirikrat večjo
prostornino.
trditev: MAT-OS-9/valj#dvojni-polmer-v
besedilo: »Dvakrat večji polmer da štirikrat večjo prostornino.« -/
theorem dvojni_polmer_V (r v : ℝ) : V (2 * r) v = 4 * V r v := by
  unfold V; ring

/-- Razlaga: dvakrat višji valj (enak polmer) ima dvakrat večjo prostornino.
pomozno – lekcija dvakrat višjega valja ne pove splošno, le za posodi A in B (izrek posode) -/
theorem dvojna_visina_V (r v : ℝ) : V r (2 * v) = 2 * V r v := by
  unfold V; ring

/-- Razlaga, Premisli 1 (bidon): trikrat večji premer, torej trikrat večji polmer, pri enaki višini da
3 · 3 = 9-krat več.
trditev: MAT-OS-9/valj#bidon
besedilo: »Devetkrat več. Premer je trikrat večji, zato je tudi polmer trikrat večji. Osnovna ploskev je $3 \cdot 3 = 9$-krat večja, višina pa ostane enaka.« -/
theorem bidon (r v : ℝ) : V (3 * r) v = 9 * V r v := by
  unfold V; ring

/-- Razlaga, Premisli 2: pri dvojnem polmeru se plašč le podvoji.
trditev: MAT-OS-9/valj#dvojni-polmer-pl
besedilo: »Ne, plašč se samo podvoji.« -/
theorem dvojni_polmer_pl (r v : ℝ) : pl (2 * r) v = 2 * pl r v := by
  unfold pl; ring

/-- Razlaga, Premisli 2: pri dvojnem polmeru (r, v > 0) se površina ne podvoji in ne početveri.
trditev: MAT-OS-9/valj#dvojni-polmer-p
besedilo: »Površina se zato ne podvoji in ne početveri« -/
theorem dvojni_polmer_P (r v : ℝ) (hr : 0 < r) (hv : 0 < v) : P (2 * r) v ≠ 2 * P r v ∧ P (2 * r) v ≠ 4 * P r v := by
  unfold P O pl
  have h1 : 0 < π * r ^ 2 := by positivity
  have h2 : 0 < π * r * v := by positivity
  constructor <;> intro h <;> nlinarith

/-- Predpostavke `dvojni_polmer_P` se dajo izpolniti. -/
example := dvojni_polmer_P 3 10 (by norm_num) (by norm_num)

/-- Pogoste napake (prva): dvakrat večji polmer da štirikrat večjo prostornino valja, dvakrat večja višina le dvakrat večjo.
trditev: MAT-OS-9/valj#dvakrat-sirsi
besedilo: »Polmer je v $V = \pi r^2 v$ kvadriran, zato dvakrat večji polmer da štirikrat večjo prostornino.« -/
theorem dvakrat_sirsi (r v : ℝ) (hr : 0 ≤ r) (hv : 0 < v) : Vol (valj r v) = π * r ^ 2 * v ∧
    Vol (valj (2 * r) v) = 4 * Vol (valj r v) ∧ Vol (valj r (2 * v)) = 2 * Vol (valj r v) := by
  rw [(mere hr hv).2.2.2, (mere (by linarith : 0 ≤ 2 * r) hv).2.2.2, (mere hr (by linarith : 0 < 2 * v)).2.2.2]
  exact ⟨rfl, dvojni_polmer_V r v, dvojna_visina_V r v⟩
/-- Predpostavke trditve `dvakrat_sirsi` se dajo izpolniti (posoda B). -/
example := dvakrat_sirsi 3 10 (by norm_num) (by norm_num)

/-- Povzetek: razvit plašč je pravokotnik s stranicama 2πr (obseg osnovnega kroga) in v, ploščina 2πrv.
trditev: MAT-OS-9/valj#povzetek-pl
besedilo: »Razvit plašč je pravokotnik $2\pi r$ krat $v$: $\mathrm{pl} = 2\pi r v$.« -/
theorem povzetek_pl (r v : ℝ) (hr : 0 ≤ r) (hv : 0 < v) :
    (MeasureTheory.volume (Set.Icc 0 (2 * π * r) ×ˢ Set.Icc 0 v)).toReal = 2 * π * r * v := (mere hr hv).2.1
/-- Predpostavke trditve `povzetek_pl` se dajo izpolniti. -/
example := povzetek_pl 3 10 (by norm_num) (by norm_num)

/-- Pogoste napake (premer namesto polmera): π d² v pri d = 2r je štirikrat preveč.
trditev: MAT-OS-9/valj#premer-namesto-polmera
besedilo: »Pri $\pi r^2 v$ dobiš tako štirikrat preveliko prostornino.« -/
theorem premer_namesto_polmera (r v : ℝ) : V (2 * r) v = 4 * V r v := dvojni_polmer_V r v

/-- Pogoste napake (ena osnovna ploskev premalo): pri r > 0 je O + pl < 2O + pl.
trditev: MAT-OS-9/valj#ena-ploskev-premalo
besedilo: »**Ena osnovna ploskev premalo.** Učenec računa $P = O + \mathrm{pl}$ in prešteje samo dno.« -/
theorem ena_ploskev_premalo (r v : ℝ) (hr : 0 < r) : O r + pl r v < P r v := by
  unfold P O
  have : 0 < π * r ^ 2 := by positivity
  linarith

/-- Predpostavka `ena_ploskev_premalo` se da izpolniti. -/
example := ena_ploskev_premalo 5 6 (by norm_num)

/-- Razlaga (enote), Pogoste napake: 1 dm = 10 cm, zato 1 dm³ = 10³ = 1000 cm³ (ne 100).
trditev: MAT-OS-9/valj#liter
besedilo: »Liter je kubični decimeter, $1\,\text{l} = 1000\,\text{cm}^3$, zato deliš s $1000$.« -/
theorem liter : (10 : ℝ) ^ 3 = 1000 ∧ (10 : ℝ) ^ 3 ≠ 100 := by norm_num

/-! ## Razlaga: trenerjeve posode -/

/-- Razlaga (posode): B (r = 3, v = 10) 90π, A (r = 3, v = 20) 180π, C (r = 6, v = 10) 360π; A = 2B, C = 4B;
6² = 36, 3² = 9.
trditev: MAT-OS-9/valj#posode
besedilo: »V A gre res dvakrat toliko kot v B. V C pa štirikrat toliko.« -/
theorem posode : V 3 10 = 90 * π ∧ V 3 20 = 180 * π ∧ V 6 10 = 360 * π ∧ V 3 20 = 2 * V 3 10 ∧
    V 6 10 = 4 * V 3 10 ∧ (6 : ℝ) ^ 2 = 36 ∧ (3 : ℝ) ^ 2 = 9 := by
  unfold V; refine ⟨by ring, by ring, by ring, by ring, by ring, by norm_num, by norm_num⟩

/-! ## Rešeni primeri -/

/-- Primer 1 (formuli): za vsak valj je P = 2πr² + 2πrv in V = πr²v (meri mreže in telesa).
trditev: MAT-OS-9/valj#primer1-formuli
besedilo: »$P = 2\pi r^2 + 2\pi r v$ in $V = \pi r^2 v$« -/
theorem primer1_formuli (r v : ℝ) (hr : 0 ≤ r) (hv : 0 < v) :
    povValja r v = 2 * π * r ^ 2 + 2 * π * r * v ∧ Vol (valj r v) = π * r ^ 2 * v :=
  ⟨povrsina_obrazec r v hr hv, (mere hr hv).2.2.2⟩
/-- Predpostavke trditve `primer1_formuli` se dajo izpolniti (penasti valj). -/
example := primer1_formuli 7 30 (by norm_num) (by norm_num)

/-- Približek 518π ≈ 1627,34 (meje za π na 20 mest).
pomozno -/
theorem pi518 : |518 * π - 1627.34| < 0.005 := by
  have l := Real.pi_gt_d20
  have u := Real.pi_lt_d20
  rw [abs_lt]; constructor <;> norm_num at * <;> linarith

/-- Primer 1, korak 1: osnovna ploskev (krog s polmerom 7) ima ploščino 49π ≈ 153,94.
trditev: MAT-OS-9/valj#primer1-o
besedilo: »Osnovna ploskev, ki jo potrebujemo pri obeh računih: $O = \pi \cdot 7^2 = 49\pi \approx 153{,}94\,\text{cm}^2$.« -/
theorem primer1_O : Pl (krog 7) = π * 7 ^ 2 ∧ π * 7 ^ 2 = 49 * π ∧ |49 * π - 153.94| < 0.005 :=
  ⟨pl_krog (by norm_num), by ring, blizu _ _ _ (by norm_num) (by norm_num) (by norm_num)⟩

/-- Primer 1, korak 2: razvit plašč 2π·7 krat 30 ima ploščino 420π ≈ 1319,47.
trditev: MAT-OS-9/valj#primer1-pl
besedilo: »Plašč je pravokotnik $2\pi r$ krat $v$: $\mathrm{pl} = 2\pi \cdot 7 \cdot 30 = 420\pi \approx 1319{,}47\,\text{cm}^2$.« -/
theorem primer1_pl : plValja 7 30 = 2 * π * 7 * 30 ∧ 2 * π * 7 * 30 = 420 * π ∧ |420 * π - 1319.47| < 0.005 :=
  ⟨plasc_formula 7 30 (by norm_num) (by norm_num), by ring, blizu _ _ _ (by norm_num) (by norm_num) (by norm_num)⟩

/-- Primer 1, korak 3: površina 2 · 49π + 420π = 518π ≈ 1627,34.
trditev: MAT-OS-9/valj#primer1-p
besedilo: »Prevleka pokrije obe osnovni ploskvi in plašč: $P = 2 \cdot 49\pi + 420\pi = 518\pi \approx 1627{,}34\,\text{cm}^2$.« -/
theorem primer1_P : povValja 7 30 = 2 * (49 * π) + 420 * π ∧ 2 * (49 * π) + 420 * π = 518 * π ∧ |518 * π - 1627.34| < 0.005 :=
  ⟨by rw [povrsina_obrazec 7 30 (by norm_num) (by norm_num)]; ring, by ring, pi518⟩

/-- Primer 1, korak 4: prostornina 49π · 30 = 1470π ≈ 4618,14.
trditev: MAT-OS-9/valj#primer1-v
besedilo: »Prostornina je osnovna ploskev krat višina: $V = 49\pi \cdot 30 = 1470\pi \approx 4618{,}14\,\text{cm}^3$.« -/
theorem primer1_V : Vol (valj 7 30) = Pl (krog 7) * 30 ∧ Vol (valj 7 30) = 49 * π * 30 ∧ 49 * π * 30 = 1470 * π ∧
    |1470 * π - 4618.14| < 0.005 := by
  have h := (plasti 7 30 (by norm_num) (by norm_num)).2.2.2
  exact ⟨h, by rw [h, primer1_O.1]; ring, by ring, blizu _ _ _ (by norm_num) (by norm_num) (by norm_num)⟩

/-- Primer 1 (penasti valj, r = 7, v = 30): O = π · 7² = 49π ≈ 153,94; pl = 2π · 7 · 30 = 420π ≈ 1319,47;
P = 2 · 49π + 420π = 518π ≈ 1627,34; V = 49π · 30 = 1470π ≈ 4618,14, okoli 4,6 l.
trditev: MAT-OS-9/valj#primer1
besedilo: »Odgovor: za prevleko potrebujemo približno $1627\,\text{cm}^2$ blaga, valj pa zavzame približno $4618\,\text{cm}^3$, torej okoli $4{,}6\,\text{l}$.« -/
theorem primer1 : O 7 = 49 * π ∧ pl 7 30 = 420 * π ∧ P 7 30 = 518 * π ∧ V 7 30 = 1470 * π ∧
    |49 * π - 15394 / 100| < 1 / 200 ∧ |420 * π - 131947 / 100| < 1 / 200 ∧
    |518 * π - 162734 / 100| < 1 / 200 ∧ |1470 * π - 461814 / 100| < 1 / 200 ∧
    |1470 * π / 1000 - 46 / 10| < 1 / 20 := by
  refine ⟨?_, ?_, ?_, ?_, blizu _ _ _ (by norm_num) (by norm_num) (by norm_num),
    blizu _ _ _ (by norm_num) (by norm_num) (by norm_num), ?_,
    blizu _ _ _ (by norm_num) (by norm_num) (by norm_num), ?_⟩
  · calc O 7 = π * 7 ^ 2 := rfl
      _ = 49 * π := by ring
  · calc pl 7 30 = 2 * π * 7 * 30 := rfl
      _ = 420 * π := by ring
  · calc P 7 30 = 2 * (49 * π) + 420 * π := by unfold P O pl; ring
      _ = 518 * π := by ring
  · calc V 7 30 = 49 * π * 30 := by unfold V; ring
      _ = 1470 * π := by ring
  · have l := Real.pi_gt_d20
    have u := Real.pi_lt_d20
    rw [abs_lt]
    constructor <;> nlinarith
  · rw [show 1470 * π / 1000 = (147 / 100) * π by ring]
    exact blizu _ _ _ (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2 (formula): pravokotnik s stranico v ob osi in sosednjo stranico r se zavrti v valj s prostornino πr²v.
trditev: MAT-OS-9/valj#primer2-formula
besedilo: »$V = \pi r^2 v$, kjer je stranica ob osi višina $v$, sosednja stranica pa polmer $r$« -/
theorem primer2_formula (r v : ℝ) (hr : 0 ≤ r) (hv : 0 < v) :
    {x : Ravnina × ℝ | ∃ ρ ∈ Set.Icc 0 r, ∃ h ∈ Set.Icc 0 v, ∃ e : Ravnina, ‖e‖ = 1 ∧ x = (ρ • e, h)} = valj r v ∧
    Vol (valj r v) = π * r ^ 2 * v :=
  ⟨Set.ext fun x => (vrtenina r v hv x).symm, (mere hr hv).2.2.2⟩
/-- Predpostavke trditve `primer2_formula` se dajo izpolniti (zastavica). -/
example := primer2_formula 4 7 (by norm_num) (by norm_num)

/-- Primer 2, korak 1: palčka ob stranici 7: zastavica [0, 4] × [0, 7] se zavrti v valj z višino 7 in polmerom 4 (točke so od
osi oddaljene največ 4, na višinah od 0 do 7).
trditev: MAT-OS-9/valj#primer2-os1
besedilo: »Palčka ob daljši stranici: ta stranica je višina, $v = 7\,\text{cm}$. Krajša stranica opiše krog, zato je $r = 4\,\text{cm}$.« -/
theorem primer2_os1 (x : Ravnina × ℝ) :
    (∃ ρ ∈ Set.Icc (0:ℝ) 4, ∃ h ∈ Set.Icc (0:ℝ) 7, ∃ e : Ravnina, ‖e‖ = 1 ∧ x = (ρ • e, h)) ↔ ‖x.1‖ ≤ 4 ∧ x.2 ∈ Set.Icc 0 7 :=
  (vrtenina 4 7 (by norm_num) x).symm.trans (mem_valj (by norm_num) x)

/-- Primer 2, korak 2: prvi valj ima prostornino π · 4² · 7 = 112π ≈ 351,86.
trditev: MAT-OS-9/valj#primer2-v1
besedilo: »$V_1 = \pi \cdot 4^2 \cdot 7 = 112\pi \approx 351{,}86\,\text{cm}^3$.« -/
theorem primer2_V1 : Vol (valj 4 7) = π * 4 ^ 2 * 7 ∧ π * 4 ^ 2 * 7 = 112 * π ∧ |112 * π - 351.86| < 0.005 :=
  ⟨(mere (by norm_num) (by norm_num)).2.2.2, by ring, blizu _ _ _ (by norm_num) (by norm_num) (by norm_num)⟩

/-- Primer 2, korak 3: palčka ob stranici 4: zastavica [0, 7] × [0, 4] se zavrti v valj z višino 4 in polmerom 7.
trditev: MAT-OS-9/valj#primer2-os2
besedilo: »Palčka ob krajši stranici: vlogi se zamenjata, $v = 4\,\text{cm}$ in $r = 7\,\text{cm}$.« -/
theorem primer2_os2 (x : Ravnina × ℝ) :
    (∃ ρ ∈ Set.Icc (0:ℝ) 7, ∃ h ∈ Set.Icc (0:ℝ) 4, ∃ e : Ravnina, ‖e‖ = 1 ∧ x = (ρ • e, h)) ↔ ‖x.1‖ ≤ 7 ∧ x.2 ∈ Set.Icc 0 4 :=
  (vrtenina 7 4 (by norm_num) x).symm.trans (mem_valj (by norm_num) x)

/-- Primer 2, korak 4: drugi valj ima prostornino π · 7² · 4 = 196π ≈ 615,75.
trditev: MAT-OS-9/valj#primer2-v2
besedilo: »$V_2 = \pi \cdot 7^2 \cdot 4 = 196\pi \approx 615{,}75\,\text{cm}^3$.« -/
theorem primer2_V2 : Vol (valj 7 4) = π * 7 ^ 2 * 4 ∧ π * 7 ^ 2 * 4 = 196 * π ∧ |196 * π - 615.75| < 0.005 :=
  ⟨(mere (by norm_num) (by norm_num)).2.2.2, by ring, blizu _ _ _ (by norm_num) (by norm_num) (by norm_num)⟩

/-- Primer 2, korak 5: razmerje prostornin je 1,75; daljša stranica kot polmer vedno da večji valj (a > b > 0).
trditev: MAT-OS-9/valj#primer2-razmerje
besedilo: »Primerjamo: $196\pi : 112\pi = 1{,}75$. Daljša stranica je v drugem primeru polmer, ki je kvadriran.« -/
theorem primer2_razmerje (a b : ℝ) (hb : 0 < b) (hab : b < a) : 196 * π / (112 * π) = 1.75 ∧
    Vol (valj 7 4) / Vol (valj 4 7) = 1.75 ∧ Vol (valj a b) / Vol (valj b a) = a / b ∧ Vol (valj b a) < Vol (valj a b) := by
  have ha : 0 < a := hb.trans hab
  have hp := Real.pi_pos
  have k : 196 * π / (112 * π) = 1.75 := by rw [mul_div_mul_right _ _ hp.ne']; norm_num
  rw [primer2_V2.1, primer2_V1.1, primer2_V2.2.1, primer2_V1.2.1, (mere ha.le hb).2.2.2, (mere hb.le ha).2.2.2]
  unfold V
  refine ⟨k, k, by field_simp, ?_⟩
  have := mul_pos (mul_pos hp (mul_pos ha hb)) (sub_pos.2 hab)
  nlinarith
/-- Predpostavke trditve `primer2_razmerje` se dajo izpolniti (zastavica 7 × 4). -/
example := primer2_razmerje 7 4 (by norm_num) (by norm_num)

/-- Primer 2 (zastavica 7 × 4): ob daljši stranici v = 7, r = 4: V₁ = π · 4² · 7 = 112π ≈ 351,86 (≈ 352); ob
krajši v = 4, r = 7: V₂ = π · 7² · 4 = 196π ≈ 615,75 (≈ 616); 196π : 112π = 1,75, drugi je večji.
trditev: MAT-OS-9/valj#primer2
besedilo: »Odgovor: prvi valj ima prostornino približno $352\,\text{cm}^3$, drugi približno $616\,\text{cm}^3$. Večji valj nastane, ko palčko pritrdimo ob krajšo stranico.« -/
theorem primer2 : V 4 7 = 112 * π ∧ V 7 4 = 196 * π ∧ |112 * π - 35186 / 100| < 1 / 200 ∧
    |196 * π - 61575 / 100| < 1 / 200 ∧ |112 * π - 352| < 1 / 2 ∧ |196 * π - 616| < 1 / 2 ∧
    V 7 4 / V 4 7 = 175 / 100 ∧ V 4 7 < V 7 4 := by
  have hp := Real.pi_pos
  refine ⟨by unfold V; ring, by unfold V; ring, blizu _ _ _ (by norm_num) (by norm_num) (by norm_num),
    blizu _ _ _ (by norm_num) (by norm_num) (by norm_num), blizu _ _ _ (by norm_num) (by norm_num) (by norm_num),
    blizu _ _ _ (by norm_num) (by norm_num) (by norm_num), ?_, ?_⟩
  · unfold V; field_simp; ring
  · unfold V; nlinarith

/-- Primer 3 (formule): polmer je polovica premera; po n obratih je povaljana ploščina n · pl, zato je n · pl = S natanko pri
n = S/pl.
trditev: MAT-OS-9/valj#primer3-formule
besedilo: »$r = \dfrac{d}{2}$, $\mathrm{pl} = 2\pi r v$, $n = \dfrac{S}{\mathrm{pl}}$« -/
theorem primer3_formule (d r v S n : ℝ) (hr : 0 < r) (hv : 0 < v) :
    (d = 2 * r ↔ r = d / 2) ∧ plValja r v = 2 * π * r * v ∧ (n * plValja r v = S ↔ n = S / plValja r v) := by
  have h := plasc_formula r v hr.le hv
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, h, ?_⟩
  rw [eq_div_iff (by rw [h]; positivity)]
/-- Predpostavke trditve `primer3_formule` se dajo izpolniti (valjar). -/
example := primer3_formule 0.6 0.3 1.2 648 287 (by norm_num) (by norm_num)

/-- 1 cm v metrih. -/
noncomputable def cm : ℝ := 1 / 100

/-- Primer 3, korak 1: polmer 60 cm : 2 = 30 cm = 0,3 m.
trditev: MAT-OS-9/valj#primer3-r
besedilo: »Polmer: $r = 60\,\text{cm} : 2 = 30\,\text{cm} = 0{,}3\,\text{m}$« -/
theorem primer3_r : 60 * cm / 2 = 30 * cm ∧ 30 * cm = 0.3 := by unfold cm; norm_num

/-- Primer 3, korak 2: v enem obratu povaljana ploskev (razvit plašč, r = 0,3, v = 1,2) je velika 0,72π ≈ 2,26 m².
trditev: MAT-OS-9/valj#primer3-pl
besedilo: »Povaljana ploskev je zato enaka plašču: $\mathrm{pl} = 2\pi \cdot 0{,}3 \cdot 1{,}2 = 0{,}72\pi \approx 2{,}26\,\text{m}^2$.« -/
theorem primer3_pl : plValja 0.3 1.2 = 2 * π * 0.3 * 1.2 ∧ 2 * π * 0.3 * 1.2 = 0.72 * π ∧ |0.72 * π - 2.26| < 0.005 :=
  ⟨plasc_formula _ _ (by norm_num) (by norm_num), by ring, blizu _ _ _ (by norm_num) (by norm_num) (by norm_num)⟩

/-- Primer 3, korak 3: igrišče (pravokotnik 36 × 18) ima ploščino 648 m².
trditev: MAT-OS-9/valj#primer3-s
besedilo: »Ploščina igrišča: $S = 36 \cdot 18 = 648\,\text{m}^2$.« -/
theorem primer3_S : Pl (pravokotnik 36 18) = 36 * 18 ∧ (36:ℝ) * 18 = 648 :=
  ⟨(pl_pravokotnika (by norm_num) (by norm_num)).2, by norm_num⟩

/-- Valjar na igrišču: r = 60 : 2 = 30 cm = 0,3 m; pl = 2π · 0,3 · 1,2 = 0,72π ≈ 2,26 m²;
S = 36 · 18 = 648 m².
pomozno – vmesni računi (polmer, plašč, ploščina igrišča); korake citirajo primer3_r, primer3_pl in primer3_S -/
theorem primer3_koraki : (60 : ℝ) / 2 = 30 ∧ (30 : ℝ) / 100 = 3 / 10 ∧ pl (3 / 10) (12 / 10) = 72 / 100 * π ∧
    |72 / 100 * π - 226 / 100| < 1 / 200 ∧ (36 : ℝ) * 18 = 648 := by
  refine ⟨by norm_num, by norm_num, by unfold pl; ring, blizu _ _ _ (by norm_num) (by norm_num) (by norm_num),
    by norm_num⟩

/-- Primer 3, Premisli: 648 / 2,26 ≈ 286,7; z natančno vrednostjo 648 / (0,72π) ≈ 286,5; 286 obratov ne povalja
vsega (286 · 0,72π < 648), zato je najmanjše število obratov ⌈648 / (0,72π)⌉ = 287.
trditev: MAT-OS-9/valj#primer3-obrati
besedilo: »$n \approx 286{,}7$ (z natančno vrednostjo $0{,}72\pi$ dobiš $286{,}5$). Zaokrožimo **navzgor**, ker $286$ obratov ne povalja vsega. Valj se mora zavrteti vsaj $287$-krat.« -/
theorem primer3_obrati : |(648 : ℝ) / (226 / 100) - 2867 / 10| < 1 / 20 ∧
    |648 / (72 / 100 * π) - 2865 / 10| < 1 / 20 ∧ 286 * (72 / 100 * π) < 648 ∧
    ⌈648 / (72 / 100 * π)⌉₊ = 287 := by
  have l := Real.pi_gt_d6
  have u := Real.pi_lt_d6
  have hp : 0 < 72 / 100 * π := by positivity
  refine ⟨by norm_num [abs_lt], ?_, by nlinarith, ?_⟩
  · rw [abs_lt]
    constructor
    · rw [lt_sub_iff_add_lt, lt_div_iff₀ hp]; nlinarith
    · rw [sub_lt_iff_lt_add, div_lt_iff₀ hp]; nlinarith
  · rw [Nat.ceil_eq_iff (by norm_num)]
    constructor
    · rw [lt_div_iff₀ hp]; norm_num; nlinarith
    · rw [div_le_iff₀ hp]; norm_num; nlinarith

/-! ## Korak za korakom -/

/-- Korak za korakom (r = 2), osnovna ploskev: πr² = π · 2² = 4π.
trditev: MAT-OS-9/valj#korak-o
besedilo: »| osnovna ploskev | $O = \pi r^2$ | $\pi \cdot 2^2 = 4\pi\,\text{cm}^2$ |« -/
theorem korak_O : Pl (krog 2) = π * 2 ^ 2 ∧ π * 2 ^ 2 = 4 * π := ⟨pl_krog (by norm_num), by ring⟩

/-- Korak za korakom (r = 2, v = 10), plašč: 2π · 2 · 10 = 40π.
trditev: MAT-OS-9/valj#korak-pl
besedilo: »| plašč | $\mathrm{pl} = 2\pi r v$ | $2\pi \cdot 2 \cdot 10 = 40\pi\,\text{cm}^2$ |« -/
theorem korak_pl : plValja 2 10 = 2 * π * 2 * 10 ∧ 2 * π * 2 * 10 = 40 * π :=
  ⟨plasc_formula _ _ (by norm_num) (by norm_num), by ring⟩

/-- Korak za korakom (r = 2, v = 10), površina: 2 · 4π + 40π = 48π.
trditev: MAT-OS-9/valj#korak-p
besedilo: »| površina | $P = 2O + \mathrm{pl}$ | $2 \cdot 4\pi + 40\pi = 48\pi\,\text{cm}^2$ |« -/
theorem korak_P : povValja 2 10 = 2 * Pl (krog 2) + plValja 2 10 ∧ povValja 2 10 = 2 * (4 * π) + 40 * π ∧
    2 * (4 * π) + 40 * π = 48 * π :=
  ⟨(povrsina_mreza 2 10 (by norm_num) (by norm_num)).2.2, by rw [povrsina_obrazec 2 10 (by norm_num) (by norm_num)]; ring, by ring⟩

/-- Korak za korakom (r = 2, v = 10), prostornina: 4π · 10 = 40π.
trditev: MAT-OS-9/valj#korak-v
besedilo: »| prostornina | $V = O \cdot v$ | $4\pi \cdot 10 = 40\pi\,\text{cm}^3$ |« -/
theorem korak_V : Vol (valj 2 10) = Pl (krog 2) * 10 ∧ Vol (valj 2 10) = 4 * π * 10 ∧ 4 * π * 10 = 40 * π := by
  have h := (plasti 2 10 (by norm_num) (by norm_num)).2.2.2
  exact ⟨h, by rw [h, korak_O.1]; ring, by ring⟩

/-- Korak za korakom (r = 2, v = 10): O = π · 2² = 4π, pl = 2π · 2 · 10 = 40π, P = 2 · 4π + 40π = 48π ≈ 150,8,
V = 4π · 10 = 40π.
trditev: MAT-OS-9/valj#korak-za-korakom
besedilo: »| osnovna ploskev | $O = \pi r^2$ | $\pi \cdot 2^2 = 4\pi\,\text{cm}^2$ | | plašč | $\mathrm{pl} = 2\pi r v$ | $2\pi \cdot 2 \cdot 10 = 40\pi\,\text{cm}^2$ | | površina | $P = 2O + \mathrm{pl}$ | $2 \cdot 4\pi + 40\pi = 48\pi\,\text{cm}^2$ | | prostornina | $V = O \cdot v$ | $4\pi \cdot 10 = 40\pi\,\text{cm}^3$ |« -/
theorem korak_za_korakom : O 2 = 4 * π ∧ pl 2 10 = 40 * π ∧ P 2 10 = 48 * π ∧ V 2 10 = 40 * π ∧
    |48 * π - 1508 / 10| < 1 / 20 := by
  refine ⟨by unfold O; ring, by unfold pl; ring, ?_, by unfold V; ring,
    blizu _ _ _ (by norm_num) (by norm_num) (by norm_num)⟩
  calc P 2 10 = 2 * (4 * π) + 40 * π := by unfold P O pl; ring
    _ = 48 * π := by ring

/-! ## Preveri se -/

/-- Preveri se 2: π (2r)² = 4π r², zato je pri enaki višini prostornina štirikrat večja.
trditev: MAT-OS-9/valj#kviz2
besedilo: »Nova osnovna ploskev je $\pi (2r)^2 = 4\pi r^2$, torej štirikrat večja. Pri enaki višini je zato štirikrat večja tudi prostornina.« -/
theorem kviz2 (r v : ℝ) : O (2 * r) = 4 * O r ∧ V (2 * r) v = 4 * V r v := by
  unfold O V; constructor <;> ring

/-- Preveri se 3, korak (1): polmer je polovica premera 10.
trditev: MAT-OS-9/valj#kviz3-r
besedilo: »Polmer je res polovica premera, $10 : 2 = 5$.« -/
theorem kviz3_r (r : ℝ) : (2 * r = 10 ↔ r = 5) ∧ (10:ℝ) / 2 = 5 := ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Preveri se 3, korak (3): razvit plašč valja s polmerom 5 in višino 6 ima ploščino 60π.
trditev: MAT-OS-9/valj#kviz3-pl
besedilo: »Plašč je res $2\pi r v = 60\pi$.« -/
theorem kviz3_pl : plValja 5 6 = 2 * π * 5 * 6 ∧ 2 * π * 5 * 6 = 60 * π :=
  ⟨plasc_formula _ _ (by norm_num) (by norm_num), by ring⟩

/-- Preveri se 3 (premer 10, višina 6): r = 10 : 2 = 5, O = 25π, pl = 60π; napačno P = O + pl = 85π, pravilno
P = 2O + pl = 50π + 60π = 110π.
trditev: MAT-OS-9/valj#kviz3
besedilo: »Valj ima dve osnovni ploskvi: $P = 2O + \mathrm{pl} = 50\pi + 60\pi = 110\pi\,\text{cm}^2$.« -/
theorem kviz3 : (10 : ℝ) / 2 = 5 ∧ O 5 = 25 * π ∧ pl 5 6 = 60 * π ∧ O 5 + pl 5 6 = 85 * π ∧ P 5 6 = 110 * π ∧
    P 5 6 ≠ O 5 + pl 5 6 := by
  have hp := Real.pi_pos
  refine ⟨by norm_num, by unfold O; ring, by unfold pl; ring, by unfold O pl; ring, by unfold P O pl; ring, ?_⟩
  unfold P O pl
  intro h
  nlinarith

/-- Preveri se 4 (pravokotnik 3 × 5 okoli stranice 5): v = 5, r = 3, V = π · 3² · 5 = 45π; napačni: zamenjani
vlogi 75π, brez kvadrata 15π, plašč 30π.
trditev: MAT-OS-9/valj#kviz4
besedilo: »Stranica ob osi je višina, $v = 5\,\text{cm}$, druga stranica je polmer, $r = 3\,\text{cm}$. $V = \pi \cdot 3^2 \cdot 5 = 45\pi\,\text{cm}^3$.« -/
theorem kviz4 : V 3 5 = 45 * π ∧ V 5 3 = 75 * π ∧ π * 3 * 5 = 15 * π ∧ pl 3 5 = 30 * π := by
  unfold V pl; refine ⟨by ring, by ring, by ring, by ring⟩

/-- Preveri se 5 (napačna pretvorba): 1 l = 1000 cm³, zato je prostornina termovke v litrih Vol/1000 ≈ 10; deljenje s 100 bi
dalo ≈ 100.
trditev: MAT-OS-9/valj#kviz5-pretvorba
besedilo: »Pri pretvorbi si delil s $100$. Ker je $1\,\text{l} = 1000\,\text{cm}^3$, deliš s $1000$.« -/
theorem kviz5_pretvorba : litr = 1000 ∧ Vol (valj 10 32) = 3200 * π ∧ Vol (valj 10 32) / litr = Vol (valj 10 32) / 1000 ∧
    |Vol (valj 10 32) / litr - 10| < 0.5 ∧ |Vol (valj 10 32) / 100 - 100| < 5 := by
  have hl : litr = 1000 := by rw [liter_dm3.1, liter_dm3.2]
  have h : Vol (valj 10 32) = 3200 * π := by rw [(mere (by norm_num) (by norm_num)).2.2.2, V]; ring
  have p1 := Real.pi_gt_d6
  have p2 := Real.pi_lt_d6
  refine ⟨hl, h, by rw [hl], ?_, ?_⟩ <;> rw [h] <;> (try rw [hl]) <;> rw [abs_lt] <;> constructor <;> linarith

/-- Preveri se 5 (termovka r = 10, v = 32): V = π · 10² · 32 = 3200π ≈ 10 053 cm³, kar je približno 10 l;
napačni: π · 10 · 32 = 320π ≈ 1005 (≈ 1 l), plašč 640π ≈ 2011 (≈ 2 l), deljenje s 100 da ≈ 100.
trditev: MAT-OS-9/valj#kviz5
besedilo: »$V = \pi \cdot 10^2 \cdot 32 = 3200\pi \approx 10\,053\,\text{cm}^3$. Ker je $1\,\text{l} = 1000\,\text{cm}^3$, drži termovka približno $10\,\text{l}$.« -/
theorem kviz5 : V 10 32 = 3200 * π ∧ |3200 * π - 10053| < 1 / 2 ∧ |3200 * π / 1000 - 10| < 1 / 2 ∧
    |320 * π - 1005| < 1 / 2 ∧ |320 * π / 1000 - 1| < 1 / 2 ∧ pl 10 32 = 640 * π ∧ |640 * π - 2011| < 1 / 2 ∧
    |640 * π / 1000 - 2| < 1 / 2 ∧ |3200 * π / 100 - 100| < 5 := by
  refine ⟨by unfold V; ring, blizu _ _ _ (by norm_num) (by norm_num) (by norm_num), ?_,
    blizu _ _ _ (by norm_num) (by norm_num) (by norm_num), ?_, by unfold pl; ring,
    blizu _ _ _ (by norm_num) (by norm_num) (by norm_num), ?_, ?_⟩
  · rw [show 3200 * π / 1000 = (32 / 10) * π by ring]
    exact blizu _ _ _ (by norm_num) (by norm_num) (by norm_num)
  · rw [show 320 * π / 1000 = (32 / 100) * π by ring]
    exact blizu _ _ _ (by norm_num) (by norm_num) (by norm_num)
  · rw [show 640 * π / 1000 = (64 / 100) * π by ring]
    exact blizu _ _ _ (by norm_num) (by norm_num) (by norm_num)
  · rw [show 3200 * π / 100 = 32 * π by ring]
    exact blizu _ _ _ (by norm_num) (by norm_num) (by norm_num)

end Evklid.Lekcije.MAT_OS_9.Valj
