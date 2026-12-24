/-
vir: content/lessons/MAT-OS-9/piramida.md
sha256: ffe09ca1102b50531e84ced554b8ca0a7c5e31db80e4d10f8530cced224cbbe7
Model: formule so funkcije na ℝ: `O4 a = a²` (kvadratna osnovna ploskev), `pl n a vs = n·(a·vs/2)`,
`P O pl = O + pl`, `Vpir O v = O·v/3`, `Vpri O v = O·v` (prizma). Pravilna štiristrana piramida je v prostoru
ℝ³ (`EuclideanSpace ℝ (Fin 3)`) s središčem osnovne ploskve v izhodišču, oglišči (±a/2, ±a/2, 0) in vrhom
(0, 0, v); v_s je razdalja od vrha do razpolovišča osnovnega roba (a/2, 0, 0), stranski rob razdalja od vrha do
oglišča. Telesa kot množice so v prostoru `Ravnina × ℝ`: `piramida B T v` so vse daljice od točk osnovne ploskve B do vrha
(T, v), `prizma B 0 v` pokončna prizma, `Vol` in `Pl` sta Lebesgueovi meri; V = O·v/3 je izpeljana iz ploščin presekov.
`osnovna A` je konveksni mnogokotnik z oglišči A, `plTelesa` vsota ploščin stranskih trikotnikov, `vsTelesa` razdalja vrha od
razpolovišča osnovnega roba, `ogl a` oglišča kvadrata; `Pravilna A R a`: oglišča na razdalji R od središča, robovi dolgi a
(izpolni ga vsak pravilni n-kotnik, `pravilna_n`, pa tudi zvezdasti in izrojeni razporedi).
Iz vᵢ² = … in vᵢ > 0 je vᵢ enolično določen (`koren_enolicno`). »≈« na dano mesto je |x − a| < pol enote
zadnjega mesta. Količine so brez enot (cm, m, €).
Ni v Leanu: pojmi (piramida, osnovna in stranske ploskve, robovi, plašč, poimenovanje po osnovni ploskvi, »od prizme
do piramide«) kot definicije; tabela razlik prizma/piramida razen formul piramide in V prizme (plašč o·v in
površina 2O + pl prizme sta v lekciji Prizma); risbe in mreža; »stranske ploskve pravilne piramide so skladni
enakokraki trikotniki« kot skladnost likov (dokazano je, da imajo enake osnovnice, višine v_s in ploščine); da je v_s res
višina stranskega trikotnika (pravokotnost; v modelu je razdalja do razpolovišča roba, ploščina a·v_s/2 pa je dokazana iz
oglišč) in da je v razdalja vrha od osnovne ploskve; da kocka z daljicami od središča do oglišč res razpade na šest skladnih
piramid (dokazano je: ploskve so a/2 oddaljene od središča, taka piramida ima prostornino a³/6 in šest takih toliko kot
kocka); poskus z mivko (dokazano je 3·V = O·v); »trikotnik se zoži v eni smeri, piramida v dveh« (razlaga); streha,
lampion, streha proti tlom podstrešja (izbira, kaj se računa; dokazani so računi); vprašanja in ponujeni odgovori.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_9.Piramida

/-- Ploščina kvadratne osnovne ploskve O = a². -/
noncomputable def O4 (a : ℝ) : ℝ := a ^ 2

/-- Plašč pravilne n-strane piramide: pl = n · (a · v_s / 2). -/
noncomputable def pl (n a vs : ℝ) : ℝ := n * (a * vs / 2)

/-- Površina piramide P = O + pl. -/
noncomputable def P (O plasc : ℝ) : ℝ := O + plasc

/-- Prostornina piramide V = O · v / 3. -/
noncomputable def Vpir (O v : ℝ) : ℝ := O * v / 3

/-- Prostornina prizme V = O · v. -/
noncomputable def Vpri (O v : ℝ) : ℝ := O * v

/-- Pomožno: pozitivno število z danim kvadratom je enolično: x > 0 in x² = c² (c > 0) natanko pri x = c.
pomozno – pomožna lema o enoličnosti pozitivnega korena, uporabljena v primerih -/
theorem koren_enolicno (x c : ℝ) (hc : 0 < c) : (0 < x ∧ x ^ 2 = c ^ 2) ↔ x = c := by
  constructor
  · rintro ⟨hx, h⟩
    have := (sq_eq_sq₀ hx.le hc.le).1 h
    exact this
  · rintro rfl
    exact ⟨hc, rfl⟩

/-- Predpostavka `koren_enolicno` se da izpolniti. -/
example := koren_enolicno 5 5 (by norm_num)

/-! ## Model pravilne štiristrane piramide v ℝ³ -/

/-- Vrh piramide (0, 0, v). -/
noncomputable def vrh (v : ℝ) : EuclideanSpace ℝ (Fin 3) := !₂[0, 0, v]

/-- Razpolovišče osnovnega roba (a/2, 0, 0). -/
noncomputable def razpolovisce (a : ℝ) : EuclideanSpace ℝ (Fin 3) := !₂[a / 2, 0, 0]

/-- Oglišče osnovne ploskve (±a/2, ±a/2, 0). -/
noncomputable def oglisce (a : ℝ) (p q : ℝ) : EuclideanSpace ℝ (Fin 3) := !₂[p * (a / 2), q * (a / 2), 0]

/-- Razlaga 4, Povzetek: v_s² = v² + (a/2)², kjer je v_s razdalja od vrha do razpolovišča osnovnega roba.
trditev: MAT-OS-9/piramida#vs-kvadrat
besedilo: »v_s^2 = v^2 + \left(\frac{a}{2}\right)^2« -/
theorem vs_kvadrat (a v : ℝ) : dist (vrh v) (razpolovisce a) ^ 2 = v ^ 2 + (a / 2) ^ 2 := by
  rw [EuclideanSpace.dist_sq_eq]
  simp [vrh, razpolovisce, Fin.sum_univ_three, Real.dist_eq, sq_abs]
  ring

/-- Razlaga 4, Povzetek: stranski rob s (od vrha do oglišča) zadošča s² = v_s² + (a/2)².
trditev: MAT-OS-9/piramida#s-kvadrat
besedilo: »torej $s^2 = v_s^2 + \left(\dfrac{a}{2}\right)^2$« -/
theorem s_kvadrat (a v : ℝ) :
    dist (vrh v) (oglisce a 1 1) ^ 2 = dist (vrh v) (razpolovisce a) ^ 2 + (a / 2) ^ 2 := by
  rw [EuclideanSpace.dist_sq_eq, EuclideanSpace.dist_sq_eq]
  simp [vrh, razpolovisce, oglisce, Fin.sum_univ_three, Real.dist_eq, sq_abs]
  ring

/-- Razlaga 2 (delno): v modelu pravilne štiristrane piramide so vsi štirje stranski robovi enako dolgi.
pomozno – lekcija izreče le močnejšo trditev (stranske ploskve so skladni enakokraki trikotniki); izrek dokaže samo enakost stranskih robov v modelu -/
theorem stranski_robovi_enaki (a v : ℝ) :
    dist (vrh v) (oglisce a 1 (-1)) = dist (vrh v) (oglisce a 1 1) ∧
    dist (vrh v) (oglisce a (-1) 1) = dist (vrh v) (oglisce a 1 1) ∧
    dist (vrh v) (oglisce a (-1) (-1)) = dist (vrh v) (oglisce a 1 1) := by
  simp only [EuclideanSpace.dist_eq]
  simp [vrh, oglisce, Fin.sum_univ_three, Real.dist_eq, sq_abs]

/-- Razlaga 4, Preveri se 3: v_s je hipotenuza, zato je pri a > 0 vedno daljša od v (v ≥ 0, v_s ≥ 0,
v_s² = v² + (a/2)²).
trditev: MAT-OS-9/piramida#vs-vecja
besedilo: »Zato je pri pravilni piramidi $v_s$ vedno daljša od $v$.« -/
theorem vs_vecja (a v vs : ℝ) (ha : 0 < a) (hv : 0 ≤ v) (hvs : 0 ≤ vs) (h : vs ^ 2 = v ^ 2 + (a / 2) ^ 2) :
    v < vs := by
  nlinarith

/-- Predpostavke `vs_vecja` se dajo izpolniti (a = 6, v = 4, v_s = 5). -/
example := vs_vecja 6 4 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Pogoste napake, Preveri se 3: v_s ≠ v + a/2; pri v > 0, a > 0 je v_s celo manjša od vsote v + a/2.
trditev: MAT-OS-9/piramida#vs-manjsa-od-vsote
besedilo: »zato je $v_s$ manjša od vsote $v + \dfrac{a}{2}$« -/
theorem vs_manjsa_od_vsote (a v vs : ℝ) (ha : 0 < a) (hv : 0 < v) (hvs : 0 ≤ vs)
    (h : vs ^ 2 = v ^ 2 + (a / 2) ^ 2) : vs < v + a / 2 := by
  nlinarith

/-- Predpostavke `vs_manjsa_od_vsote` se dajo izpolniti (a = 6, v = 4, v_s = 5 < 7). -/
example := vs_manjsa_od_vsote 6 4 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Telesa kot množice točk: prostornina, ploščina, stranske ploskve in plašč -/

section Telesa

open MeasureTheory Set Real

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

/-- Skalarni produkt v prostoru `Ravnina × ℝ`. -/
noncomputable def sk (x y : Ravnina × ℝ) : ℝ := x.1 0 * y.1 0 + x.1 1 * y.1 1 + x.2 * y.2

/-- Ploščina trikotnika ABC v prostoru: polovica paralelograma, √(|x|²|y|² − (x·y)²)/2 za x = B − A, y = C − A. -/
noncomputable def triPl (A B C : Ravnina × ℝ) : ℝ :=
  √(sk (B - A) (B - A) * sk (C - A) (C - A) - sk (B - A) (C - A) ^ 2) / 2

/-- Razdalja v prostoru `Ravnina × ℝ`. -/
noncomputable def razd (x y : Ravnina × ℝ) : ℝ := √(sk (x - y) (x - y))

/-- Osnovna ploskev z oglišči A (konveksni mnogokotnik). -/
def osnovna {n : ℕ} (A : Fin n → Ravnina) : Set Ravnina := convexHull ℝ (range A)

/-- Plašč piramide z osnovno ploskvijo A₀A₁…Aₙ₋₁ in vrhom (0, v): vsota ploščin trikotnikov AᵢAᵢ₊₁V. -/
noncomputable def plTelesa {n : ℕ} [NeZero n] (A : Fin n → Ravnina) (v : ℝ) : ℝ := ∑ i, triPl (A i, 0) (A (i + 1), 0) (0, v)

/-- Površina piramide: ena osnovna ploskev in plašč. -/
noncomputable def povTelesa {n : ℕ} [NeZero n] (A : Fin n → Ravnina) (v : ℝ) : ℝ := Pl (osnovna A) + plTelesa A v

/-- Osnovna ploskev pravilne piramide s središčem 0: oglišča so enako oddaljena od središča, vsi osnovni robovi so dolgi a.
Pogoj, ki ga izpolni vsak pravilni n-kotnik (`pravilna_n`); dopušča tudi zvezdaste in izrojene razporede, zato izreka o plašču
(`pl_formula`, `povzetek_pl_P`) veljata splošneje. -/
def Pravilna {n : ℕ} [NeZero n] (A : Fin n → Ravnina) (R a : ℝ) : Prop := (∀ i, ‖A i‖ = R) ∧ ∀ i, ‖A (i + 1) - A i‖ = a

/-- Višina stranske ploskve na robu AᵢAᵢ₊₁: razdalja vrha (0, v) od razpolovišča roba. -/
noncomputable def vsTelesa {n : ℕ} [NeZero n] (A : Fin n → Ravnina) (v : ℝ) (i : Fin n) : ℝ :=
  razd ((1 / 2 : ℝ) • (A i + A (i + 1)), 0) (0, v)

/-- Kvadrat dolžine vektorja v ravnini.
pomozno -/
theorem norm_kv (p : Ravnina) : ‖p‖ ^ 2 = p 0 ^ 2 + p 1 ^ 2 := by
  rw [EuclideanSpace.norm_eq, Real.sq_sqrt (by positivity)]; simp [Fin.sum_univ_two]

/-- Stranske ploskve pravilne piramide: v_s² = v² + R² − (a/2)² za vsako, ploščina vsake je a·v_s/2, plašč je n·(a·v_s/2).
pomozno -/
theorem stranske {n : ℕ} [NeZero n] (A : Fin n → Ravnina) (R a v vs : ℝ) (h : Pravilna A R a) (hvs : 0 ≤ vs)
    (e : vs ^ 2 = v ^ 2 + R ^ 2 - (a / 2) ^ 2) : (∀ i, vsTelesa A v i = vs) ∧
    (∀ i, triPl (A i, 0) (A (i + 1), 0) (0, v) = a * vs / 2) ∧ plTelesa A v = n * (a * vs / 2) := by
  have k : ∀ i, vsTelesa A v i = vs ∧ triPl (A i, 0) (A (i + 1), 0) (0, v) = a * vs / 2 := by
    intro i
    have h1 := norm_kv (A i)
    have h2 := norm_kv (A (i + 1))
    have h3 := norm_kv (A (i + 1) - A i)
    have ha : 0 ≤ a := (h.2 i) ▸ norm_nonneg _
    rw [h.1] at h1 h2
    rw [h.2] at h3
    simp only [PiLp.sub_apply] at h3
    constructor
    · rw [vsTelesa, razd, ← Real.sqrt_sq hvs, e]; congr 1
      simp only [sk, Prod.fst_sub, Prod.snd_sub, sub_zero, zero_sub, PiLp.smul_apply, PiLp.add_apply, smul_eq_mul]
      nlinarith
    · rw [triPl, show a * vs = √(a ^ 2 * vs ^ 2) by rw [← mul_pow, Real.sqrt_sq (mul_nonneg ha hvs)], e]; congr 2
      simp only [sk, Prod.fst_sub, Prod.snd_sub, sub_zero, zero_sub, PiLp.sub_apply, PiLp.neg_apply]
      generalize A (i + 1) 0 = b0 at *
      generalize A (i + 1) 1 = b1 at *
      generalize A i 0 = c0 at *
      generalize A i 1 = c1 at *
      have s : (b0 - c0) * -c0 + (b1 - c1) * -c1 = a ^ 2 / 2 := by linarith
      have t1 : (b0 - c0) * (b0 - c0) + (b1 - c1) * (b1 - c1) + 0 * 0 = a ^ 2 := by linarith
      have t2 : -c0 * -c0 + -c1 * -c1 + v * v = R ^ 2 + v ^ 2 := by linarith
      rw [show (b0 - c0) * -c0 + (b1 - c1) * -c1 + 0 * v = a ^ 2 / 2 by linarith, t1, t2]; ring
  exact ⟨fun i => (k i).1, fun i => (k i).2, by simp [plTelesa, fun i => (k i).2]⟩

/-- Kvadrat s stranico a in središčem v izhodišču. -/
def kvadrat (a : ℝ) : Set Ravnina := {p | |p 0| ≤ a / 2 ∧ |p 1| ≤ a / 2}

/-- Oglišča kvadrata s stranico a. -/
noncomputable def ogl (a : ℝ) : Fin 4 → Ravnina :=
  ![!₂[a / 2, a / 2], !₂[-(a / 2), a / 2], !₂[-(a / 2), -(a / 2)], !₂[a / 2, -(a / 2)]]

/-- Osnovna ploskev z oglišči kvadrata je kvadrat, ploščina je a².
pomozno -/
theorem pl_osnovne {a : ℝ} (ha : 0 < a) : osnovna (ogl a) = kvadrat a ∧ Pl (osnovna (ogl a)) = a ^ 2 := by
  have hK := convex_convexHull ℝ (range (ogl a))
  have m : ∀ i, ogl a i ∈ convexHull ℝ (range (ogl a)) := fun i => subset_convexHull ℝ _ ⟨i, rfl⟩
  have e : osnovna (ogl a) = kvadrat a := by
    apply Subset.antisymm
    · refine convexHull_min ?_ ?_
      · rintro _ ⟨i, rfl⟩
        have h2 := (abs_of_pos (half_pos ha)).le
        fin_cases i <;> simp [kvadrat, ogl, h2]
      · rintro p ⟨p1, p2⟩ q ⟨q1, q2⟩ α β hα hβ hab
        rw [abs_le] at p1 p2 q1 q2
        have s : a / 2 = α * (a / 2) + β * (a / 2) := by rw [← add_mul, hab, one_mul]
        have g : ∀ x y : ℝ, -(a / 2) ≤ x ∧ x ≤ a / 2 → -(a / 2) ≤ y ∧ y ≤ a / 2 → |α * x + β * y| ≤ a / 2 := by
          intro x y hx hy
          have i1 := mul_le_mul_of_nonneg_left hx.1 hα
          have i2 := mul_le_mul_of_nonneg_left hx.2 hα
          have i3 := mul_le_mul_of_nonneg_left hy.1 hβ
          have i4 := mul_le_mul_of_nonneg_left hy.2 hβ
          rw [abs_le]; constructor <;> linarith
        exact ⟨by simpa using g _ _ p1 q1, by simpa using g _ _ p2 q2⟩
    · rintro p ⟨p1, p2⟩
      rw [abs_le] at p1 p2
      have x0 : 0 ≤ (a / 2 + p 0) / a := div_nonneg (by linarith) ha.le
      have x1 : 0 ≤ (a / 2 - p 0) / a := div_nonneg (by linarith) ha.le
      have y0 : 0 ≤ (a / 2 + p 1) / a := div_nonneg (by linarith) ha.le
      have y1 : 0 ≤ (a / 2 - p 1) / a := div_nonneg (by linarith) ha.le
      have sx : (a / 2 + p 0) / a + (a / 2 - p 0) / a = 1 := by field_simp; ring
      have sy : (a / 2 + p 1) / a + (a / 2 - p 1) / a = 1 := by field_simp; ring
      have t := hK (hK (m 0) (m 1) x0 x1 sx) (hK (m 3) (m 2) x0 x1 sx) y0 y1 sy
      unfold osnovna
      convert t using 1
      ext i
      fin_cases i <;> simp [ogl] <;> field_simp <;> ring
  refine ⟨e, ?_⟩
  have e2 : kvadrat a = (WithLp.ofLp : Ravnina → Fin 2 → ℝ) ⁻¹' Icc (fun _ => -(a / 2)) (fun _ => a / 2) := by
    ext p; simp [kvadrat, Pi.le_def, Fin.forall_fin_two, abs_le]; tauto
  rw [e, Pl, e2, (PiLp.volume_preserving_ofLp (Fin 2)).measure_preimage measurableSet_Icc.nullMeasurableSet,
    Real.volume_Icc_pi_toReal (fun _ => by linarith)]
  simp [sq]

/-- Osnovna ploskev je kompaktna.
pomozno -/
theorem osnovna_komp {n : ℕ} (A : Fin n → Ravnina) : IsCompact (osnovna A) := (finite_range A).isCompact_convexHull (𝕜 := ℝ)

/-- Oglišča kvadrata so osnovna ploskev pravilne štiristrane piramide.
pomozno -/
theorem ogl_pravilna {a : ℝ} (ha : 0 ≤ a) : Pravilna (ogl a) √(a ^ 2 / 2) a := by
  constructor <;> intro i
  · rw [← Real.sqrt_sq (norm_nonneg _), norm_kv]; congr 1; fin_cases i <;> simp [ogl] <;> ring
  · refine (sq_eq_sq₀ (norm_nonneg _) ha).1 ?_; rw [norm_kv]; fin_cases i <;> simp [ogl] <;> ring

/-- Pravilni n-kotnik izpolni `Pravilna` (n ≥ 3; račun velja za vsak n ≥ 1): oglišča na krogu s polmerom R, našteta po obodu v
korakih po 360°/n, stranica 2R·sin(180°/n).
pomozno – `Pravilna` je izpolnljiva za vsak n (ne le za kvadrat) -/
theorem pravilna_n (n : ℕ) [NeZero n] (R : ℝ) (hR : 0 ≤ R) :
    Pravilna (fun i : Fin n => (!₂[R * cos (2 * π * (i : ℕ) / n), R * sin (2 * π * (i : ℕ) / n)] : Ravnina)) R (2 * R * sin (π / n)) := by
  have hn : (n:ℝ) ≠ 0 := Nat.cast_ne_zero.2 (NeZero.ne n)
  have hn1 : (1:ℝ) ≤ n := by exact_mod_cast Nat.one_le_iff_ne_zero.2 (NeZero.ne n)
  have hs : 0 ≤ sin (π / n) := sin_nonneg_of_nonneg_of_le_pi (by positivity) (div_le_self pi_pos.le hn1)
  refine ⟨fun i => ?_, fun i => ?_⟩
  · refine (pow_left_inj₀ (norm_nonneg _) hR two_ne_zero).1 ?_
    rw [norm_kv]; simp only [Matrix.cons_val_zero, Matrix.cons_val_one]
    linear_combination R ^ 2 * sin_sq_add_cos_sq (2 * π * (i : ℕ) / n)
  · have e : (((i + 1 : Fin n) : ℕ) : ℝ) = (i : ℕ) + 1 - n * (((i : ℕ) + 1) / n : ℕ) := by
      have h1 : ((i + 1 : Fin n) : ℕ) = ((i : ℕ) + 1) % n := by rw [Fin.val_add, Fin.coe_ofNat_eq_mod, Nat.add_mod_mod]
      have h2 := Nat.div_add_mod ((i : ℕ) + 1) n
      rw [h1]
      have h3 : ((n * (((i : ℕ) + 1) / n) + ((i : ℕ) + 1) % n : ℕ) : ℝ) = ((i : ℕ) + 1 : ℕ) := by rw [h2]
      push_cast at h3 ⊢; linarith
    have e2 : 2 * π * ((i + 1 : Fin n) : ℕ) / n = 2 * π * (i : ℕ) / n + 2 * (π / n) - (((i : ℕ) + 1) / n : ℕ) * (2 * π) := by
      rw [e]; field_simp
    refine (pow_left_inj₀ (norm_nonneg _) (by positivity) two_ne_zero).1 ?_
    rw [norm_kv]
    simp only [PiLp.sub_apply, Matrix.cons_val_zero, Matrix.cons_val_one, e2, cos_sub_nat_mul_two_pi, sin_sub_nat_mul_two_pi]
    generalize 2 * π * (i : ℕ) / n = x
    generalize π / n = y
    rw [cos_add, sin_add, cos_two_mul, sin_two_mul]
    have h1 := sin_sq_add_cos_sq x
    have h2 := sin_sq_add_cos_sq y
    have h3 : cos y ^ 2 = 1 - sin y ^ 2 := by linarith
    have h4 : cos x ^ 2 = 1 - sin x ^ 2 := by linarith
    ring_nf
    simp only [show cos y ^ 4 = (cos y ^ 2) ^ 2 by ring, h3, h4]
    ring

/-- Pravilna štiristrana piramida z osnovnim robom a, višino v in v_s² = v² + (a/2)²: O, v_s, stranska ploskev, pl, P in V.
pomozno -/
theorem stiristrana (a v vs : ℝ) (ha : 0 < a) (hv : 0 < v) (hvs : 0 ≤ vs) (e : vs ^ 2 = v ^ 2 + (a / 2) ^ 2) :
    Pl (osnovna (ogl a)) = a ^ 2 ∧ (∀ i, vsTelesa (ogl a) v i = vs) ∧
    (∀ i, triPl (ogl a i, 0) (ogl a (i + 1), 0) (0, v) = a * vs / 2) ∧ plTelesa (ogl a) v = 4 * (a * vs / 2) ∧
    povTelesa (ogl a) v = a ^ 2 + 4 * (a * vs / 2) ∧ Vol (piramida (osnovna (ogl a)) 0 v) = a ^ 2 * v / 3 := by
  have h := stranske (ogl a) √(a ^ 2 / 2) a v vs (ogl_pravilna ha.le) hvs (by rw [Real.sq_sqrt (by positivity), e]; ring)
  have h4 : plTelesa (ogl a) v = 4 * (a * vs / 2) := by rw [h.2.2]; norm_num
  have hO := (pl_osnovne ha).2
  exact ⟨hO, h.1, h.2.1, h4, by rw [povTelesa, hO, h4], by rw [vol_piramide (osnovna_komp _) 0 hv, hO]⟩

end Telesa

/-! ## Splošne formule -/

/-- Razlaga 5: pri štiristrani piramidi (n = 4) je pl = 2 a v_s.
trditev: MAT-OS-9/piramida#pl-stiristrana
besedilo: »Pri štiristrani piramidi je $n = 4$, zato $\mathrm{pl} = 2 a v_s$.« -/
theorem pl_stiristrana (a vs : ℝ) : pl 4 a vs = 2 * a * vs := by
  unfold pl; ring

/-- Razlaga 5: z obsegom o = n · a je plašč pl = o · v_s / 2.
trditev: MAT-OS-9/piramida#pl-obseg
besedilo: »Ker je $n \cdot a$ obseg osnovne ploskve $o$, je plašč tudi $\dfrac{o \cdot v_s}{2}$« -/
theorem pl_obseg (n a vs : ℝ) : pl n a vs = (n * a) * vs / 2 := by
  unfold pl; ring

/-- Razlaga 5: pravilna n-strana piramida (oglišča na razdalji R od središča, robovi a, vrh nad središčem): vse stranske ploskve
imajo enako višino v_s in ploščino a·v_s/2, zato je pl = n · a·v_s/2.
trditev: MAT-OS-9/piramida#pl-formula
besedilo: »$$\mathrm{pl} = n \cdot \frac{a \cdot v_s}{2}$$« -/
theorem pl_formula {n : ℕ} [NeZero n] (A : Fin n → Ravnina) (R a v : ℝ) (h : Pravilna A R a) :
    ∃ vs, 0 ≤ vs ∧ (∀ i, vsTelesa A v i = vs) ∧ (∀ i, triPl (A i, 0) (A (i + 1), 0) (0, v) = a * vs / 2) ∧
      plTelesa A v = n * (a * vs / 2) := by
  have hR : a / 2 ≤ R := by
    have t := norm_sub_le (A (0 + 1)) (A 0)
    rw [h.2, h.1, h.1] at t; linarith
  have ha : 0 ≤ a := (h.2 0) ▸ norm_nonneg _
  exact ⟨√(v ^ 2 + R ^ 2 - (a / 2) ^ 2), Real.sqrt_nonneg _,
    stranske A R a v _ h (Real.sqrt_nonneg _) (Real.sq_sqrt (by nlinarith [sq_nonneg v]))⟩
/-- Predpostavka trditve `pl_formula` se da izpolniti (kvadrat s stranico 6). -/
example := pl_formula (ogl 6) (√(6 ^ 2 / 2)) 6 4 (ogl_pravilna (by norm_num))
/-- Zgled za `pl_formula`: pravilna šeststrana piramida (R = 3, višina 4). -/
example := pl_formula _ _ _ 4 (pravilna_n 6 3 (by norm_num))

/-- Razlaga 5: spodnji presek piramide je osnovna ploskev s ploščino O, zgornji (pri vrhu) ima ploščino 0, zato v površini
nastopa le ena osnovna ploskev: P = O + pl.
trditev: MAT-OS-9/piramida#p-formula
besedilo: »$$P = O + \mathrm{pl}$$« -/
theorem P_formula {n : ℕ} [NeZero n] (A : Fin n → Ravnina) (v : ℝ) (hv : 0 < v) :
    Pl (presek (piramida (osnovna A) 0 v) 0) = Pl (osnovna A) ∧ Pl (presek (piramida (osnovna A) 0 v) v) = 0 ∧
    povTelesa A v = Pl (osnovna A) + plTelesa A v := by
  have h0 : 0 ≤ Pl (osnovna A) := ENNReal.toReal_nonneg
  refine ⟨?_, ?_, rfl⟩
  · rw [Pl, (ploscina_preseka (osnovna_komp A) 0 hv ⟨le_rfl, hv.le⟩).2, ENNReal.toReal_ofReal (by positivity), sub_zero,
      div_self hv.ne']; ring
  · rw [Pl, (ploscina_preseka (osnovna_komp A) 0 hv ⟨hv.le, le_rfl⟩).2, ENNReal.toReal_ofReal (by positivity), sub_self]; ring
/-- Predpostavka trditve `P_formula` se da izpolniti (sveča 6 × 6, višina 4). -/
example := P_formula (ogl 6) 4 (by norm_num)

/-- Razlaga 6: presek piramide na višini h ima ploščino O·((v − h)/v)² ≤ O (piramida se proti vrhu zoži, prizma ne), zato je
pri O > 0 prostornina piramide manjša od O · v, prostornine prizme.
trditev: MAT-OS-9/piramida#manj-prostora
besedilo: »Pri prizmi je $V = O \cdot v$. Piramida z isto osnovno ploskvijo in višino se proti vrhu zoži, zato je v njej manj prostora.« -/
theorem manj_prostora (B : Set Ravnina) (hB : IsCompact B) (hO : 0 < Pl B) (T : Ravnina) (v : ℝ) (hv : 0 < v) :
    Vol (prizma B 0 v) = Pl B * v ∧ (∀ h ∈ Set.Icc 0 v, Pl (presek (prizma B 0 v) h) = Pl B ∧
      Pl (presek (piramida B T v) h) = Pl B * ((v - h) / v) ^ 2) ∧ Vol (piramida B T v) < Vol (prizma B 0 v) := by
  have h1 := vol_prizme hB 0 hv
  refine ⟨h1, fun h hh => ⟨?_, ?_⟩, ?_⟩
  · rw [Pl, (ploscina_preseka hB 0 hv hh).1, ENNReal.toReal_ofReal hO.le]
  · rw [Pl, (ploscina_preseka hB T hv hh).2, ENNReal.toReal_ofReal (by positivity)]
  · rw [h1, vol_piramide hB T hv]; have := mul_pos hO hv; linarith
/-- Predpostavke trditve `manj_prostora` se dajo izpolniti (kvadrat 6 × 6, višina 4). -/
example := (manj_prostora (osnovna (ogl 6)) (osnovna_komp _) (by rw [(pl_osnovne (by norm_num)).2]; norm_num) 0 4 (by norm_num)).2.1
  2 (by norm_num)

/-- Razlaga 6: prostornina piramide (mera telesa) je V = O · v / 3.
trditev: MAT-OS-9/piramida#v-formula
besedilo: »$$V = \frac{O \cdot v}{3}$$« -/
theorem V_formula (B : Set Ravnina) (hB : IsCompact B) (T : Ravnina) (v : ℝ) (hv : 0 < v) :
    Vol (piramida B T v) = Pl B * v / 3 := vol_piramide hB T hv
/-- Predpostavke trditve `V_formula` se dajo izpolniti. -/
example := V_formula (osnovna (ogl 6)) (osnovna_komp _) 0 4 (by norm_num)

/-- Razlaga 6: formula velja za vsak konveksni mnogokotnik in vsako lego vrha T na višini v, ne le za pravilno piramido; v
formuli je višina v: z večjo vrednostjo v_s > v bi pri O > 0 dobili preveč.
trditev: MAT-OS-9/piramida#vsaka-piramida
besedilo: »To velja za vsako piramido, ne le za pravilno. V formuli je višina piramide $v$, nikoli $v_s$.« -/
theorem vsaka_piramida {n : ℕ} (A : Fin n → Ravnina) (T : Ravnina) (v : ℝ) (hv : 0 < v) :
    Vol (piramida (osnovna A) T v) = Pl (osnovna A) * v / 3 ∧
    3 * Vol (piramida (osnovna A) T v) = Vol (prizma (osnovna A) 0 v) ∧
    ∀ vs, v < vs → 0 < Pl (osnovna A) → Vol (piramida (osnovna A) T v) < Pl (osnovna A) * vs / 3 := by
  have h := vol_piramide (osnovna_komp A) T hv
  refine ⟨h, by rw [h, vol_prizme (osnovna_komp A) 0 hv]; ring, fun vs hs hO => ?_⟩
  rw [h]; linarith [mul_lt_mul_of_pos_left hs hO]
/-- Predpostavka trditve `vsaka_piramida` se da izpolniti (vrh ni nad središčem). -/
example := vsaka_piramida (ogl 6) (EuclideanSpace.single 0 5) 4 (by norm_num)
/-- Tudi za zadnji del trditve `vsaka_piramida` (v = 4, v_s = 5). -/
example := (vsaka_piramida (ogl 6) 0 4 (by norm_num)).2.2 5 (by norm_num)
  (by rw [(pl_osnovne (by norm_num)).2]; norm_num)

/-- Povzetek: v_s² = v² + (a/2)² in s² = v_s² + (a/2)² za pravilno štiristrano piramido.
trditev: MAT-OS-9/piramida#povzetek-vs
besedilo: »Pri pravilni štiristrani piramidi: $v_s^2 = v^2 + \left(\dfrac{a}{2}\right)^2$ in $s^2 = v_s^2 + \left(\dfrac{a}{2}\right)^2$.« -/
theorem povzetek_vs (a v : ℝ) : dist (vrh v) (razpolovisce a) ^ 2 = v ^ 2 + (a / 2) ^ 2 ∧
    dist (vrh v) (oglisce a 1 1) ^ 2 = dist (vrh v) (razpolovisce a) ^ 2 + (a / 2) ^ 2 := ⟨vs_kvadrat a v, s_kvadrat a v⟩

/-- Povzetek: plašč pravilne n-strane piramide je n · a·v_s/2, površina O + pl.
trditev: MAT-OS-9/piramida#povzetek-pl-p
besedilo: »Plašč pravilne piramide $\mathrm{pl} = n \cdot \dfrac{a \cdot v_s}{2}$, površina $P = O + \mathrm{pl}$.« -/
theorem povzetek_pl_P {n : ℕ} [NeZero n] (A : Fin n → Ravnina) (R a v vs : ℝ) (h : Pravilna A R a)
    (hvs : ∀ i, vsTelesa A v i = vs) :
    plTelesa A v = n * (a * vs / 2) ∧ povTelesa A v = Pl (osnovna A) + n * (a * vs / 2) := by
  obtain ⟨w, -, h1, -, h3⟩ := pl_formula A R a v h
  have : w = vs := (h1 0).symm.trans (hvs 0)
  subst this
  exact ⟨h3, by rw [povTelesa, h3]⟩
/-- Predpostavki trditve `povzetek_pl_P` se dasta izpolniti (a = 6, v = 4, v_s = 5). -/
example := povzetek_pl_P (ogl 6) (√(6 ^ 2 / 2)) 6 4 5 (ogl_pravilna (by norm_num))
  (stiristrana 6 4 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.1

/-- Povzetek: prostornina piramide je tretjina prostornine prizme z isto osnovno ploskvijo in višino.
trditev: MAT-OS-9/piramida#povzetek-v
besedilo: »Prostornina $V = \dfrac{O \cdot v}{3}$: tretjina prizme z isto osnovno ploskvijo in višino.« -/
theorem povzetek_V (B : Set Ravnina) (hB : IsCompact B) (T : Ravnina) (v : ℝ) (hv : 0 < v) :
    Vol (piramida B T v) = Pl B * v / 3 ∧ Vol (piramida B T v) = Vol (prizma B 0 v) / 3 := by
  rw [vol_piramide hB T hv, vol_prizme hB 0 hv]; exact ⟨rfl, rfl⟩
/-- Predpostavke trditve `povzetek_V` se dajo izpolniti. -/
example := povzetek_V (osnovna (ogl 6)) (osnovna_komp _) 0 4 (by norm_num)

/-- Pogoste napake (Pitagorov izrek): v_s² = v² + (a/2)²; vsota v + a/2 (pri a, v > 0) in cel rob √(v² + a²) sta prevelika.
trditev: MAT-OS-9/piramida#cel-rob
besedilo: »Stranic tudi ne seštevaš: $v_s \ne v + \dfrac{a}{2}$ (napačno), ampak $v_s^2 = v^2 + \left(\dfrac{a}{2}\right)^2$.« -/
theorem cel_rob (a v : ℝ) (ha : 0 < a) (hv : 0 < v) : dist (vrh v) (razpolovisce a) ^ 2 = v ^ 2 + (a / 2) ^ 2 ∧
    dist (vrh v) (razpolovisce a) ≠ v + a / 2 ∧ dist (vrh v) (razpolovisce a) ^ 2 < v ^ 2 + a ^ 2 := by
  have h := vs_kvadrat a v
  exact ⟨h, (vs_manjsa_od_vsote a v _ ha hv dist_nonneg h).ne, by rw [h]; nlinarith⟩
/-- Predpostavki trditve `cel_rob` se dasta izpolniti. -/
example := cel_rob 6 4 (by norm_num) (by norm_num)

/-- Razlaga 6, Pogoste napake: prostornina piramide je tretjina prizme, tri piramide dajo prizmo:
3 · V_pir = V_pri.
trditev: MAT-OS-9/piramida#tri-piramide
besedilo: »Prostornina piramide je tretjina prostornine prizme z isto osnovno ploskvijo in višino« -/
theorem tri_piramide (O v : ℝ) : 3 * Vpir O v = Vpri O v := by
  unfold Vpir Vpri; ring

/-- Pogoste napake (pozabljena tretjina): pri O > 0, v > 0 je O · v / 3 < O · v.
trditev: MAT-OS-9/piramida#manjsa-od-prizme
besedilo: »Prostornina je $\dfrac{O \cdot v}{3}$; preveri, da je manjša od $O \cdot v$.« -/
theorem manjsa_od_prizme (O v : ℝ) (hO : 0 < O) (hv : 0 < v) : Vpir O v < Vpri O v := by
  unfold Vpir Vpri
  have : 0 < O * v := mul_pos hO hv
  linarith

/-- Predpostavke `manjsa_od_prizme` se dajo izpolniti (O = 36, v = 4). -/
example := manjsa_od_prizme 36 4 (by norm_num) (by norm_num)

/-- Primer 3, simboli: obrnjena formula — pri O ≠ 0 je V = O · v / 3 natanko tedaj, ko je v = 3V/O.
trditev: MAT-OS-9/piramida#visina-iz-v
besedilo: »Iz $V = \dfrac{O \cdot v}{3}$ sledi $v = \dfrac{3V}{O}$.« -/
theorem visina_iz_V (O v V : ℝ) (hO : O ≠ 0) : V = Vpir O v ↔ v = 3 * V / O := by
  unfold Vpir
  rw [eq_div_iff hO]
  constructor <;> intro h <;> linarith

/-- Predpostavka `visina_iz_V` se da izpolniti (O = 64). -/
example := visina_iz_V 64 3 64 (by norm_num)

/-- Pogoste napake (zamenjava višin): pri n, a > 0 in v < v_s da v namesto v_s premajhen plašč, v_s namesto v
pa preveliko prostornino (O > 0).
trditev: MAT-OS-9/piramida#zamenjava-visin
besedilo: »Kdor za plašč vzame $v$, dobi premajhen plašč; kdor za prostornino vzame $v_s$, preveliko prostornino.« -/
theorem zamenjava_visin (n a O v vs : ℝ) (hn : 0 < n) (ha : 0 < a) (hO : 0 < O) (hv : v < vs) :
    pl n a v < pl n a vs ∧ Vpir O v < Vpir O vs := by
  unfold pl Vpir
  have h1 : a * v < a * vs := mul_lt_mul_of_pos_left hv ha
  have h2 : O * v < O * vs := mul_lt_mul_of_pos_left hv hO
  constructor
  · have : a * v / 2 < a * vs / 2 := by linarith
    exact mul_lt_mul_of_pos_left this hn
  · linarith

/-- Predpostavke `zamenjava_visin` se dajo izpolniti (n = 4, a = 10, O = 100, v = 12, v_s = 13). -/
example := zamenjava_visin 4 10 100 12 13 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Pogoste napake (plašč kot pri prizmi): vsaka stranska ploskev pravilne štiristrane piramide ima ploščino a·v_s/2 in ne
a·v_s.
trditev: MAT-OS-9/piramida#stranska-ploskev
besedilo: »Stranska ploskev je trikotnik, zato ima ploščino $\dfrac{a \cdot v_s}{2}$, ne $a \cdot v_s$« -/
theorem stranska_ploskev (a v vs : ℝ) (ha : 0 < a) (hv : 0 < v) (hvs : 0 ≤ vs) (e : vs ^ 2 = v ^ 2 + (a / 2) ^ 2) (i : Fin 4) :
    triPl (ogl a i, 0) (ogl a (i + 1), 0) (0, v) = a * vs / 2 ∧ triPl (ogl a i, 0) (ogl a (i + 1), 0) (0, v) ≠ a * vs := by
  have h := (stiristrana a v vs ha hv hvs e).2.2.1 i
  have := mul_pos ha (hv.trans (vs_vecja a v vs ha hv.le hvs e))
  exact ⟨h, by rw [h]; linarith⟩
/-- Predpostavke trditve `stranska_ploskev` se dajo izpolniti. -/
example := stranska_ploskev 6 4 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) 0

/-- Pogoste napake (plašč kot pri prizmi): pri a, v_s > 0 je a · v_s / 2 < a · v_s.
pomozno – izrek dokaže le a·v_s/2 < a·v_s; stavek Pogostih napak trdi še, da je to ploščina stranske ploskve -/
theorem trikotnik_pol (a vs : ℝ) (ha : 0 < a) (hvs : 0 < vs) : a * vs / 2 < a * vs := by
  have := mul_pos ha hvs
  linarith

/-- Predpostavke `trikotnik_pol` se dajo izpolniti. -/
example := trikotnik_pol 10 13 (by norm_num) (by norm_num)

/-- Bolj natančno: ploskev kocke z robom a ima ploščino a²; ploskve kocke s središčem v izhodišču ležijo v ravninah
x_k = ±a/2, od središča je vsaka oddaljena a/2 (nobena točka ravnine ni bliže, ena pa je natanko toliko).
trditev: MAT-OS-9/piramida#sest-piramid
besedilo: »Vsaka ima za osnovno ploskev eno ploskev kocke ($O = a^2$), njena višina pa je razdalja od središča do te ploskve, torej $\dfrac{a}{2}$.« -/
theorem sest_piramid (a : ℝ) (ha : 0 < a) (k : Fin 3) (z : ℝ) (hz : |z| = a / 2) :
    Pl (osnovna (ogl a)) = a ^ 2 ∧ (∀ p : EuclideanSpace ℝ (Fin 3), p k = z → a / 2 ≤ dist 0 p) ∧
    ∃ p : EuclideanSpace ℝ (Fin 3), p k = z ∧ dist 0 p = a / 2 := by
  refine ⟨(pl_osnovne ha).2, fun p hp => ?_, EuclideanSpace.single k z, by simp, ?_⟩
  · rw [dist_zero_left, ← hz, ← hp]; exact PiLp.norm_apply_le p k
  · rw [dist_zero_left]; simp [hz]
/-- Predpostavke trditve `sest_piramid` se dajo izpolniti (a = 2, ravnina x₂ = −1). -/
example := sest_piramid 2 (by norm_num) 2 (-1) (by norm_num)

/-- Bolj natančno: piramida nad ploskvijo kocke z vrhom v središču (višina a/2) ima prostornino a³/6, šest takih da kocko.
trditev: MAT-OS-9/piramida#sestina-kocke
besedilo: »$$V = \frac{a^3}{6}.$$« -/
theorem sestina_kocke (a : ℝ) (ha : 0 < a) : Vol (piramida (osnovna (ogl a)) 0 (a / 2)) = a ^ 3 / 6 ∧
    Vol (prizma (osnovna (ogl a)) 0 a) = a ^ 3 ∧
    6 * Vol (piramida (osnovna (ogl a)) 0 (a / 2)) = Vol (prizma (osnovna (ogl a)) 0 a) := by
  have h1 : Vol (piramida (osnovna (ogl a)) 0 (a / 2)) = a ^ 3 / 6 := by
    rw [vol_piramide (osnovna_komp _) 0 (by linarith), (pl_osnovne ha).2]; ring
  have h2 : Vol (prizma (osnovna (ogl a)) 0 a) = a ^ 3 := by rw [vol_prizme (osnovna_komp _) 0 ha, (pl_osnovne ha).2]; ring
  exact ⟨h1, h2, by rw [h1, h2]; ring⟩
/-- Predpostavka trditve `sestina_kocke` se da izpolniti. -/
example := sestina_kocke 2 (by norm_num)

/-- Bolj natančno (kocka): piramida z osnovno ploskvijo a² in višino a/2 ima a² · (a/2) / 3 = a³/6, šest takih
da a³.
trditev: MAT-OS-9/piramida#kocka
besedilo: »\frac{a^2 \cdot \frac{a}{2}}{3} = \frac{a^3}{6}« -/
theorem kocka (a : ℝ) : Vpir (O4 a) (a / 2) = a ^ 3 / 6 ∧ 6 * (a ^ 3 / 6) = a ^ 3 := by
  unfold Vpir O4; constructor <;> ring

/-! ## Razlaga: račun z risbe in ute -/

/-- Razlaga 4 (risba, a = 6, v = 4): v_s = √(16 + 9) = 5; s² = 25 + 9 = 34 in s = √34 ≈ 5,8.
trditev: MAT-OS-9/piramida#risba
besedilo: »Pri piramidi z risbe je $s^2 = 25 + 9 = 34$ in $s \approx 5{,}8$.« -/
theorem risba : Real.sqrt (16 + 9) = 5 ∧ (25 : ℝ) + 9 = 34 ∧
    (575 / 100 : ℝ) < Real.sqrt 34 ∧ Real.sqrt 34 < 585 / 100 := by
  refine ⟨?_, by norm_num, ?_, ?_⟩
  · rw [show (16 : ℝ) + 9 = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · rw [Real.lt_sqrt (by norm_num)]; norm_num
  · rw [Real.sqrt_lt' (by norm_num)]; norm_num

/-- Razlaga 4 (risba) v modelu ℝ³: pri a = 6, v = 4 je v_s = 5 in s² = 34.
trditev: MAT-OS-9/piramida#risba-model
besedilo: »Na risbi je $v_s = \sqrt{16 + 9} = 5$.« -/
theorem risba_model : dist (vrh 4) (razpolovisce 6) = 5 ∧ dist (vrh 4) (oglisce 6 1 1) ^ 2 = 34 := by
  have h := vs_kvadrat 6 4
  have hs := s_kvadrat 6 4
  rw [h] at hs
  refine ⟨?_, by rw [hs]; norm_num⟩
  have hd : 0 ≤ dist (vrh 4) (razpolovisce 6) := dist_nonneg
  nlinarith [h]

/-- Zakaj se tega učimo (uta 4 × 4, višina 1,5): tla imajo 16 m², 16 · 15 = 240; štirje poševni trikotniki imajo skupaj 20 m²,
več od tal.
trditev: MAT-OS-9/piramida#uvod-uta
besedilo: »Hiter odgovor bi bil $4 \cdot 4 = 16\,\text{m}^2$ in $16 \cdot 15 = 240\,\text{€}$. Toda $16\,\text{m}^2$ je ploščina tal pod streho. Kritina leži na štirih poševnih trikotnikih, ki so skupaj večji od tal.« -/
theorem uvod_uta : Pl (osnovna (ogl 4)) = 4 * 4 ∧ (4:ℝ) * 4 = 16 ∧ (16:ℝ) * 15 = 240 ∧ plTelesa (ogl 4) 1.5 = 20 ∧
    Pl (osnovna (ogl 4)) < plTelesa (ogl 4) 1.5 := by
  have h := stiristrana 4 1.5 2.5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h4 : plTelesa (ogl 4) 1.5 = 20 := by rw [h.2.2.2.1]; norm_num
  exact ⟨by rw [h.1]; norm_num, by norm_num, by norm_num, h4, by rw [h4, h.1]; norm_num⟩

/-- Razlaga 5, Premisli (uta): v_s = √(1,5² + 2²) = √6,25 = 2,5; pl = 4 · (4 · 2,5)/2 = 20 m²; kritina
20 · 15 = 300 €, ne 16 · 15 = 240 €; streha je večja od tal (tla so štirje trikotniki 4 · (4 · 2)/2 = 16,
v_s = 2,5 > 2).
trditev: MAT-OS-9/piramida#uta
besedilo: »Račun: $v_s = \sqrt{1{,}5^2 + 2^2} = \sqrt{6{,}25} = 2{,}5\,\text{m}$, $\mathrm{pl} = 4 \cdot \dfrac{4 \cdot 2{,}5}{2} = 20\,\text{m}^2$. Kritina stane $20 \cdot 15 = 300\,\text{€}$, ne $240\,\text{€}$.« -/
theorem uta : Real.sqrt ((3 / 2) ^ 2 + 2 ^ 2) = Real.sqrt (625 / 100) ∧ Real.sqrt (625 / 100) = 5 / 2 ∧
    pl 4 4 (5 / 2) = 20 ∧ (20 : ℝ) * 15 = 300 ∧ O4 4 * 15 = 240 ∧ pl 4 4 2 = 16 ∧ O4 4 = 16 ∧
    (2 : ℝ) < 5 / 2 ∧ (16 : ℝ) < 20 := by
  refine ⟨by norm_num, ?_, by unfold pl; norm_num, by norm_num, by unfold O4; norm_num, by unfold pl; norm_num,
    by unfold O4; norm_num, by norm_num, by norm_num⟩
  rw [show (625 / 100 : ℝ) = (5 / 2) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-! ## Rešeni primeri -/

/-- Primer 1 (formule): pravilna štiristrana piramida z osnovnim robom a in višino v.
trditev: MAT-OS-9/piramida#stiristrana-formule
besedilo: »$O = a^2$, $V = \dfrac{O \cdot v}{3}$, $v_s^2 = v^2 + \left(\dfrac{a}{2}\right)^2$, $\mathrm{pl} = 4 \cdot \dfrac{a \cdot v_s}{2}$, $P = O + \mathrm{pl}$« -/
theorem stiristrana_formule (a v : ℝ) (ha : 0 < a) (hv : 0 < v) (i : Fin 4) :
    Pl (osnovna (ogl a)) = a ^ 2 ∧ Vol (piramida (osnovna (ogl a)) 0 v) = Pl (osnovna (ogl a)) * v / 3 ∧
    vsTelesa (ogl a) v i ^ 2 = v ^ 2 + (a / 2) ^ 2 ∧ plTelesa (ogl a) v = 4 * (a * vsTelesa (ogl a) v i / 2) ∧
    povTelesa (ogl a) v = Pl (osnovna (ogl a)) + plTelesa (ogl a) v := by
  have hs := Real.sq_sqrt (show 0 ≤ v ^ 2 + (a / 2) ^ 2 by positivity)
  have h := stiristrana a v _ ha hv (Real.sqrt_nonneg _) hs
  exact ⟨h.1, vol_piramide (osnovna_komp _) 0 hv, by rw [h.2.1, hs], by rw [h.2.1, h.2.2.2.1], rfl⟩
/-- Predpostavke trditve `stiristrana_formule` se dajo izpolniti (sveča). -/
example := stiristrana_formule 6 4 (by norm_num) (by norm_num) 0

/-- Sveča (a = 6, v = 4, v_s = 5): vse količine telesa.
pomozno -/
theorem sveca : Pl (osnovna (ogl 6)) = 36 ∧ (∀ i, vsTelesa (ogl 6) 4 i = 5) ∧
    (∀ i, triPl (ogl 6 i, 0) (ogl 6 (i + 1), 0) (0, 4) = 15) ∧ plTelesa (ogl 6) 4 = 60 ∧ povTelesa (ogl 6) 4 = 96 ∧
    Vol (piramida (osnovna (ogl 6)) 0 4) = 48 := by
  have h := stiristrana 6 4 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨by rw [h.1]; norm_num, h.2.1, fun i => by rw [h.2.2.1]; norm_num, by rw [h.2.2.2.1]; norm_num,
    by rw [h.2.2.2.2.1]; norm_num, by rw [h.2.2.2.2.2]; norm_num⟩

/-- Primer 1, korak 1: osnovna ploskev 6 × 6 ima ploščino 36.
trditev: MAT-OS-9/piramida#primer1-o
besedilo: »**Osnovna ploskev:** $O = a^2 = 6^2 = 36\,\text{cm}^2$.« -/
theorem primer1_O : Pl (osnovna (ogl 6)) = 6 ^ 2 ∧ (6:ℝ) ^ 2 = 36 := ⟨by rw [sveca.1]; norm_num, by norm_num⟩

/-- Primer 1 (sveča, a = 6, v = 4): O = 6² = 36; V = 36 · 4 / 3 = 48.
trditev: MAT-OS-9/piramida#primer1-v
besedilo: »**Prostornina:** $V = \dfrac{O \cdot v}{3} = \dfrac{36 \cdot 4}{3} = 48\,\text{cm}^3$.« -/
theorem primer1_V : O4 6 = 36 ∧ Vpir (O4 6) 4 = 48 := by
  refine ⟨?_, ?_⟩
  · calc O4 6 = 6 ^ 2 := rfl
      _ = 36 := by norm_num
  · calc Vpir (O4 6) 4 = 36 * 4 / 3 := by unfold O4 Vpir; norm_num
      _ = 48 := by norm_num

/-- Primer 1, korak 3: v_s² = 16 + 9 = 25 in (v_s > 0) natanko v_s = 5.
trditev: MAT-OS-9/piramida#primer1-vs
besedilo: »$v_s^2 = 16 + 9 = 25$, torej $v_s = 5\,\text{cm}$« -/
theorem primer1_vs (vs : ℝ) : (0 < vs ∧ vs ^ 2 = 4 ^ 2 + (6 / 2) ^ 2) ↔ vs = 5 := by
  rw [show (4 : ℝ) ^ 2 + (6 / 2) ^ 2 = 16 + 9 by norm_num, show (16 : ℝ) + 9 = 5 ^ 2 by norm_num]
  exact koren_enolicno vs 5 (by norm_num)

/-- Primer 1, korak 4: plašč (štirje trikotniki z osnovnico 6 in višino 5) je 60.
trditev: MAT-OS-9/piramida#primer1-pl
besedilo: »**Plašč:** $\mathrm{pl} = 4 \cdot \dfrac{6 \cdot 5}{2} = 60\,\text{cm}^2$.« -/
theorem primer1_pl : (∀ i, vsTelesa (ogl 6) 4 i = 5) ∧ plTelesa (ogl 6) 4 = 4 * (6 * 5 / 2) ∧ (4:ℝ) * (6 * 5 / 2) = 60 :=
  ⟨sveca.2.1, by rw [sveca.2.2.2.1]; norm_num, by norm_num⟩

/-- Primer 1, korak 6: višina stranske ploskve 5 je večja od višine piramide 4, kot pri vsaki pravilni štiristrani piramidi.
trditev: MAT-OS-9/piramida#primer1-smiselnost
besedilo: »**Smiselnost:** $v_s = 5\,\text{cm} > v = 4\,\text{cm}$, kot mora biti.« -/
theorem primer1_smiselnost : (∀ i, vsTelesa (ogl 6) 4 i = 5) ∧ (5:ℝ) > 4 ∧
    ∀ a v : ℝ, 0 < a → 0 < v → ∀ i, v < vsTelesa (ogl a) v i := by
  refine ⟨sveca.2.1, by norm_num, fun a v ha hv i => ?_⟩
  exact vs_vecja a v _ ha hv.le (Real.sqrt_nonneg _) (stiristrana_formule a v ha hv i).2.2.1

/-- Zgled za `primer1_smiselnost`. -/
example := primer1_smiselnost.2.2 6 4 (by norm_num) (by norm_num) 0

/-- Na sliki: vsak od štirih trikotnikov plašča ima ploščino 15, plašč je 4 · 15 = 60, površina 36 + 60 = 96.
trditev: MAT-OS-9/piramida#na-sliki
besedilo: »Plašč so štirje trikotniki, vsak ima osnovnico $a$ in višino $v_s$. Na risbi je plašč $4 \cdot 15 = 60$, površina pa $36 + 60 = 96$.« -/
theorem na_sliki : (∀ i, triPl (ogl 6 i, 0) (ogl 6 (i + 1), 0) (0, 4) = 15) ∧ plTelesa (ogl 6) 4 = 4 * 15 ∧ (4:ℝ) * 15 = 60 ∧
    povTelesa (ogl 6) 4 = 36 + 60 ∧ (36:ℝ) + 60 = 96 ∧ (∀ i, vsTelesa (ogl 6) 4 i = 5) ∧ ∀ i, ‖ogl 6 (i + 1) - ogl 6 i‖ = 6 :=
  ⟨sveca.2.2.1, by rw [sveca.2.2.2.1]; norm_num, by norm_num, by rw [sveca.2.2.2.2.1]; norm_num, by norm_num, sveca.2.1,
    (ogl_pravilna (by norm_num)).2⟩

/-- Primer 1, korak 4–6, Na sliki: pl = 4 · (6 · 5)/2 = 60 (vsak trikotnik 15, 4 · 15 = 60), P = 36 + 60 = 96,
in v_s = 5 > v = 4.
trditev: MAT-OS-9/piramida#primer1-p
besedilo: »**Površina:** $P = O + \mathrm{pl} = 36 + 60 = 96\,\text{cm}^2$.« -/
theorem primer1_P : pl 4 6 5 = 60 ∧ (6 : ℝ) * 5 / 2 = 15 ∧ (4 : ℝ) * 15 = 60 ∧ P (O4 6) (pl 4 6 5) = 96 ∧
    (4 : ℝ) < 5 := by
  refine ⟨by unfold pl; norm_num, by norm_num, by norm_num, ?_, by norm_num⟩
  calc P (O4 6) (pl 4 6 5) = 36 + 60 := by unfold P O4 pl; norm_num
    _ = 96 := by norm_num

/-- Primer 2 (formuli): kateto dobimo z odštevanjem, v² = v_s² − (a/2)²; V = O · v / 3.
trditev: MAT-OS-9/piramida#primer2-formuli
besedilo: »$v^2 = v_s^2 - \left(\dfrac{a}{2}\right)^2$, $V = \dfrac{O \cdot v}{3}$« -/
theorem primer2_formuli (a v : ℝ) (ha : 0 < a) (hv : 0 < v) (i : Fin 4) :
    v ^ 2 = vsTelesa (ogl a) v i ^ 2 - (a / 2) ^ 2 ∧
    Vol (piramida (osnovna (ogl a)) 0 v) = Pl (osnovna (ogl a)) * v / 3 := by
  have h := stiristrana_formule a v ha hv i
  exact ⟨by rw [h.2.2.1]; ring, h.2.1⟩
/-- Predpostavke trditve `primer2_formuli` se dajo izpolniti (a = 10, v = 12). -/
example := primer2_formuli 10 12 (by norm_num) (by norm_num) 0

/-- Primer 2 (model, a = 10, v_s = 13): a/2 = 5, v² = 13² − 5² = 169 − 25 = 144 in (v > 0) natanko v = 12.
trditev: MAT-OS-9/piramida#primer2-v
besedilo: »zato $v^2 = 13^2 - 5^2 = 169 - 25 = 144$ in $v = 12\,\text{cm}$« -/
theorem primer2_v (v : ℝ) : (0 < v ∧ v ^ 2 = 13 ^ 2 - (10 / 2) ^ 2) ↔ v = 12 := by
  have h : (13 : ℝ) ^ 2 - (10 / 2) ^ 2 = 169 - 25 := by norm_num
  rw [h, show (169 : ℝ) - 25 = 144 by norm_num, show (144 : ℝ) = 12 ^ 2 by norm_num]
  exact koren_enolicno v 12 (by norm_num)

/-- Primer 2, korak 3: osnovna ploskev 10 × 10 ima ploščino 100.
trditev: MAT-OS-9/piramida#primer2-o
besedilo: »**Osnovna ploskev:** $O = 10^2 = 100\,\text{cm}^2$.« -/
theorem primer2_O : Pl (osnovna (ogl 10)) = 10 ^ 2 ∧ (10:ℝ) ^ 2 = 100 := ⟨(pl_osnovne (by norm_num)).2, by norm_num⟩

/-- Primer 2: O = 10² = 100, V = 100 · 12 / 3 = 400.
trditev: MAT-OS-9/piramida#primer2-v-prostornina
besedilo: »**Prostornina:** $V = \dfrac{100 \cdot 12}{3} = 400\,\text{cm}^3$.« -/
theorem primer2_V : O4 10 = 100 ∧ Vpir (O4 10) 12 = 400 := by
  refine ⟨by unfold O4; norm_num, ?_⟩
  calc Vpir (O4 10) 12 = 100 * 12 / 3 := by unfold O4 Vpir; norm_num
    _ = 400 := by norm_num

/-- Primer 3 (formule): višina iz prostornine v = 3V/O, v_s² = v² + (a/2)², P = O + 4 · a·v_s/2.
trditev: MAT-OS-9/piramida#primer3-formule
besedilo: »$v = \dfrac{3V}{O}$, $v_s^2 = v^2 + \left(\dfrac{a}{2}\right)^2$, $P = O + 4 \cdot \dfrac{a \cdot v_s}{2}$« -/
theorem primer3_formule (a v : ℝ) (ha : 0 < a) (hv : 0 < v) (i : Fin 4) :
    v = 3 * Vol (piramida (osnovna (ogl a)) 0 v) / Pl (osnovna (ogl a)) ∧ vsTelesa (ogl a) v i ^ 2 = v ^ 2 + (a / 2) ^ 2 ∧
    povTelesa (ogl a) v = Pl (osnovna (ogl a)) + 4 * (a * vsTelesa (ogl a) v i / 2) := by
  have h := stiristrana_formule a v ha hv i
  exact ⟨by rw [h.2.1, h.1]; field_simp, h.2.2.1, by rw [h.2.2.2.2, h.2.2.2.1]⟩
/-- Predpostavke trditve `primer3_formule` se dajo izpolniti (a = 8, v = 3). -/
example := primer3_formule 8 3 (by norm_num) (by norm_num) 0

/-- Primer 3, korak 1: osnovna ploskev 8 × 8 ima ploščino 64.
trditev: MAT-OS-9/piramida#primer3-o
besedilo: »**Osnovna ploskev:** $O = 8^2 = 64\,\text{cm}^2$.« -/
theorem primer3_O : Pl (osnovna (ogl 8)) = 8 ^ 2 ∧ (8:ℝ) ^ 2 = 64 := ⟨(pl_osnovne (by norm_num)).2, by norm_num⟩

/-- Primer 3 (lesena piramida, a = 8, V = 64): O = 8² = 64 in V = O · v / 3 natanko pri
v = 3 · 64 / 64 = 3.
trditev: MAT-OS-9/piramida#primer3-v
besedilo: »$v = \dfrac{3V}{O} = \dfrac{3 \cdot 64}{64} = 3\,\text{cm}$« -/
theorem primer3_v (v : ℝ) : O4 8 = 64 ∧ (64 = Vpir (O4 8) v ↔ v = 3) := by
  have hO : O4 8 = 64 := by unfold O4; norm_num
  refine ⟨hO, ?_⟩
  rw [hO, visina_iz_V 64 v 64 (by norm_num)]
  norm_num

/-- Primer 3, korak 3: v_s² = 3² + 4² = 25 in (v_s > 0) natanko v_s = 5.
trditev: MAT-OS-9/piramida#primer3-vs
besedilo: »zato $v_s^2 = 3^2 + 4^2 = 25$ in $v_s = 5\,\text{cm}$« -/
theorem primer3_vs (vs : ℝ) : (0 < vs ∧ vs ^ 2 = 3 ^ 2 + (8 / 2) ^ 2) ↔ vs = 5 := by
  rw [show (3 : ℝ) ^ 2 + (8 / 2) ^ 2 = 5 ^ 2 by norm_num]
  exact koren_enolicno vs 5 (by norm_num)

/-- Primer 3, Premisli: pl = 4 · (8 · 5)/2 = 80, P = 64 + 80 = 144.
trditev: MAT-OS-9/piramida#primer3-p
besedilo: »$\mathrm{pl} = 4 \cdot \dfrac{8 \cdot 5}{2} = 80\,\text{cm}^2$, $P = 64 + 80 = 144\,\text{cm}^2$.« -/
theorem primer3_P : pl 4 8 5 = 80 ∧ P (O4 8) (pl 4 8 5) = 144 := by
  refine ⟨by unfold pl; norm_num, ?_⟩
  calc P (O4 8) (pl 4 8 5) = 64 + 80 := by unfold P O4 pl; norm_num
    _ = 144 := by norm_num

/-! ## Iz vsakdanjega življenja -/

/-- Iz vsakdanjega življenja (čaj): toliko čaja kot v prizmi je v treh piramidah (3 · V_pir = V_pri), ki stanejo
3 · 3 = 9 € > 6 €.
trditev: MAT-OS-9/piramida#caj
besedilo: »Za toliko čaja, kot ga je v eni prizmi, bi kupil tri piramide in plačal $9\,\text{€}$. Prizma je ugodnejša.« -/
theorem caj (O v : ℝ) : 3 * Vpir O v = Vpri O v ∧ (3 : ℝ) * 3 = 9 ∧ (6 : ℝ) < 9 :=
  ⟨tri_piramide O v, by norm_num, by norm_num⟩

/-! ## Preveri se -/

/-- Preveri se 1: O = 36, v = 4: prizma 36 · 4 = 144, piramida 144/3 = 48 (ne 72 = 144/2).
trditev: MAT-OS-9/piramida#kviz1
besedilo: »Prizma: $36 \cdot 4 = 144\,\text{cm}^3$. Piramida: $\dfrac{144}{3} = 48\,\text{cm}^3$.« -/
theorem kviz1 : Vpri 36 4 = 144 ∧ Vpir 36 4 = 48 ∧ (144 : ℝ) / 2 = 72 := by
  unfold Vpri Vpir; norm_num

/-- Preveri se 1 (zamenjani vrednosti): pri isti osnovni ploskvi z O = 36 in višini 4 ima prizma V = O · v = 144, piramida
tretjino tega, 48; prizma je večja.
trditev: MAT-OS-9/piramida#kviz1-zamenjani
besedilo: »Vrednosti sta zamenjani. Prizma je večja: $V = O \cdot v$, piramida ima tretjino tega.« -/
theorem kviz1_zamenjani (B : Set Ravnina) (hB : IsCompact B) (hO : Pl B = 36) (T : Ravnina) :
    Vol (prizma B 0 4) = Pl B * 4 ∧ Vol (prizma B 0 4) = 144 ∧ Vol (piramida B T 4) = Vol (prizma B 0 4) / 3 ∧
    Vol (piramida B T 4) = 48 ∧ Vol (piramida B T 4) < Vol (prizma B 0 4) := by
  rw [vol_piramide hB T (by norm_num), vol_prizme hB 0 (by norm_num), hO]; norm_num
/-- Predpostavki trditve `kviz1_zamenjani` se dasta izpolniti (kvadrat 6 × 6). -/
example := kviz1_zamenjani (osnovna (ogl 6)) (osnovna_komp _) sveca.1 0

/-- Preveri se 2 (Keopsova piramida, a ≈ 230, v ≈ 140): 230² = 52 900 ≈ 53 000, 53 000 · 140 = 7 420 000;
prostornina 230² · 140 / 3 ≈ 2,5 milijona (na desetinko milijona); napačni odgovori: prizma ≈ 7,4 milijona,
230 · 140 / 3 ≈ 11 000 (na tisoč), polovica prizme ≈ 3,7 milijona.
trditev: MAT-OS-9/piramida#kviz2
besedilo: »$230^2 \approx 53\,000$, $53\,000 \cdot 140 = 7\,420\,000$, tretjina tega je približno $2{,}5$ milijona $\text{m}^3$.« -/
theorem kviz2 : (230 : ℝ) ^ 2 = 52900 ∧ |(52900 : ℝ) - 53000| < 500 ∧ (53000 : ℝ) * 140 = 7420000 ∧
    |Vpir (O4 230) 140 - 2500000| < 50000 ∧ |Vpri (O4 230) 140 - 7400000| < 50000 ∧
    |Vpir 230 140 - 11000| < 500 ∧ |Vpri (O4 230) 140 / 2 - 3700000| < 50000 := by
  unfold Vpir Vpri O4
  norm_num [abs_lt]

/-- Preveri se 4 (napačna pot): 96 : 6 = 16 ni višina; pri a = 6 je O = 36 in prostornina 96 natanko pri v = 3 · 96 / 36 = 8.
trditev: MAT-OS-9/piramida#kviz4-napaka
besedilo: »Izračunal si $96 : 6$: delil si z robom $a$ in pozabil na trojko. Pravilno je $v = \dfrac{3V}{O}$ s ploščino $O = 36\,\text{cm}^2$.« -/
theorem kviz4_napaka (v : ℝ) (hv : 0 < v) : (96:ℝ) / 6 = 16 ∧ Pl (osnovna (ogl 6)) = 36 ∧
    (Vol (piramida (osnovna (ogl 6)) 0 v) = 96 ↔ v = 3 * 96 / Pl (osnovna (ogl 6))) ∧ 3 * 96 / Pl (osnovna (ogl 6)) = 8 ∧
    Vol (piramida (osnovna (ogl 6)) 0 16) ≠ 96 := by
  rw [vol_piramide (osnovna_komp _) 0 hv, vol_piramide (osnovna_komp _) 0 (by norm_num : (0:ℝ) < 16), sveca.1]
  refine ⟨by norm_num, rfl, ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num, by norm_num⟩
/-- Predpostavka trditve `kviz4_napaka` se da izpolniti. -/
example := kviz4_napaka 8 (by norm_num)

/-- Preveri se 4: a = 6, V = 96: O = 36 in V = O · v / 3 natanko pri v = 3 · 96 / 36 = 8; napačna odgovora:
96 : 36 ≈ 2,7 in 96 : 6 = 16.
trditev: MAT-OS-9/piramida#kviz4
besedilo: »$O = 36\,\text{cm}^2$, $v = \dfrac{3V}{O} = \dfrac{3 \cdot 96}{36} = 8\,\text{cm}$.« -/
theorem kviz4 (v : ℝ) : (96 = Vpir (O4 6) v ↔ v = 8) ∧ |(96 : ℝ) / 36 - 27 / 10| < 1 / 20 ∧
    (96 : ℝ) / 6 = 16 := by
  refine ⟨?_, by norm_num [abs_lt], by norm_num⟩
  rw [visina_iz_V _ v 96 (by unfold O4; norm_num)]
  unfold O4
  norm_num

/-- Preveri se 5 (lampion, a = 10, v = 12): v_s = √(12² + 5²) = 13, plašč 4 · (10 · 13)/2 = 260; napačni:
z v namesto v_s 240, s prišteto osnovno ploskvijo 360, brez deljenja z 2 520.
trditev: MAT-OS-9/piramida#kviz5
besedilo: »$v_s = \sqrt{12^2 + 5^2} = 13\,\text{cm}$, $\mathrm{pl} = 4 \cdot \dfrac{10 \cdot 13}{2} = 260\,\text{cm}^2$.« -/
theorem kviz5 : Real.sqrt (12 ^ 2 + 5 ^ 2) = 13 ∧ pl 4 10 13 = 260 ∧ pl 4 10 12 = 240 ∧
    O4 10 + pl 4 10 13 = 360 ∧ (4 : ℝ) * (10 * 13) = 520 := by
  refine ⟨?_, by unfold pl; norm_num, by unfold pl; norm_num, by unfold O4 pl; norm_num, by norm_num⟩
  rw [show (12 : ℝ) ^ 2 + 5 ^ 2 = 13 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

end Evklid.Lekcije.MAT_OS_9.Piramida
