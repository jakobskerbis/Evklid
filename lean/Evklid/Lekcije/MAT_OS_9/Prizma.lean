/-
vir: content/lessons/MAT-OS-9/prizma.md
sha256: b62b0a9480354cfb53846dc5bb6fceb8137fc451d72a1360ee6e22e48f2610b2
Model: prostor je ℝ × (ℝ × ℝ) (prva koordinata je višina z) z Lebesgueovo mero (produktna mera). Prizma z
osnovno ploskvijo B ⊆ ℝ² (merljiva množica), višino v in stranskim robom v smeri (w, 1) je množica točk
(z, p) z 0 ≤ z ≤ v in p − z·w ∈ B (plast na višini z je B, premaknjena za z·w); w = 0 je pokončna prizma.
Dokazano je, da ima vsaka taka prizma (pokončna ali poševna) prostornino vol(B)·v, in Cavalierijevo
načelo (enako velike plasti na vsaki višini ⇒ enaka prostornina). Mnogokotna osnovna ploskev `lik A` je
konveksna ovojnica oglišč A₀, …, Aₙ₋₁ (konveksni mnogokotnik, oglišča po obodu), `Pl` in `Vol` sta Lebesgueovi
meri, `obseg A` je vsota dolžin stranic, plašč `plPrizme` vsota ploščin stranskih ploskev kot paralelogramov v
prostoru, površina `povPrizme` spodnja in zgornja osnovna ploskev ter plašč. O = ab, ah/2 in (a + c)h/2, pl = o·v,
P = 2O + pl in V = O·v so iz tega izpeljani; vsi primeri, zgodba, recept in Preveri se so prizme z danimi oglišči.
Decimalnih števil ni.
Ni v Leanu: risbe in mreža kot slika; definicije in poimenovanja (prizma, osnovna in stranska ploskev,
plašč, robovi, pokončna/poševna/pravilna prizma, tristrana …, kvader je štiristrana prizma); površina prizme z
nekonveksno osnovno ploskvijo; »stranske ploskve so paralelogrami« (poševna prizma) kot lastnost telesa (pri
pokončni prizmi so v modelu pravokotniki AᵢAᵢ₊₁ × v); enote (dokazano je, da v k-krat manjši enoti plašč in
površina dobita faktor k², prostornina k³; 1 dm³ = 1 l je definicija litra) in nasvet o enotah; besedni premisli
(zakaj 2O; kovček je »isto telo«: dokazana je enakost 15·4 = 12·5) in navodila (Povzetek, zadnja alineja);
Preveri se (1) o tem, kaj je plašč (poimenovanje); besedilo napačnih odgovorov (dokazano je, da so napačne
vrednosti take, kot pravi razlaga).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_9.Prizma

open MeasureTheory Set

/-! ## Prostornina: plasti in Cavalierijevo načelo -/

/-- Prizma z osnovno ploskvijo B, višino v in stranskim robom v smeri (w, 1): plast na višini z ∈ [0, v] je
osnovna ploskev B, premaknjena za z·w (w = 0: pokončna prizma). -/
noncomputable def prizma (B : Set (ℝ × ℝ)) (w : ℝ × ℝ) (v : ℝ) : Set (ℝ × (ℝ × ℝ)) :=
  {q | q.1 ∈ Icc 0 v ∧ q.2 - q.1 • w ∈ B}

/-- Prizma nad merljivo osnovno ploskvijo je merljiva množica.
pomozno -/
theorem prizma_merljiva (B : Set (ℝ × ℝ)) (hB : MeasurableSet B) (w : ℝ × ℝ) (v : ℝ) : MeasurableSet (prizma B w v) :=
  (measurableSet_Icc.preimage measurable_fst).inter (hB.preimage (Continuous.measurable (by fun_prop)))

/-- Bolj natančno (Cavalierijevo načelo): telesi, ki imata na vsaki višini z preseka z enako ploščino,
imata enako prostornino.
trditev: MAT-OS-9/prizma#cavalieri
besedilo: »telesi z enako višino, ki imata na vsaki višini preseka z enako ploščino, imata enako prostornino« -/
theorem cavalieri (S T : Set (ℝ × (ℝ × ℝ))) (hS : MeasurableSet S) (hT : MeasurableSet T)
    (h : ∀ z, volume (Prod.mk z ⁻¹' S) = volume (Prod.mk z ⁻¹' T)) : volume S = volume T := by
  rw [Measure.volume_eq_prod, Measure.prod_apply hS, Measure.prod_apply hT]
  simp_rw [h]
/-- Predpostavke trditve `cavalieri` se dajo izpolniti (S = T = ∅). -/
example := cavalieri (prizma (Icc (0:ℝ) 20 ×ˢ Icc (0:ℝ) 10) 0 15) (prizma (Icc (0:ℝ) 20 ×ˢ Icc (0:ℝ) 10) 0 15)
  (prizma_merljiva _ (measurableSet_Icc.prod measurableSet_Icc) 0 15)
  (prizma_merljiva _ (measurableSet_Icc.prod measurableSet_Icc) 0 15) (fun _ => rfl)

/-- Razlaga 1 in 5, Pogoste napake (prva), Povzetek, Bolj natančno: vsaka prizma, pokončna ali poševna,
ima prostornino V = O·v (O = vol(B)); nagib w prostornine ne spremeni.
trditev: MAT-OS-9/prizma#prostornina
besedilo: »Plasti iz točke 1 dajo pravilo za vsako prizmo, pokončno ali poševno: prostornina je ploščina osnovne ploskve, pomnožena z višino.« -/
theorem prostornina (B : Set (ℝ × ℝ)) (hB : MeasurableSet B) (w : ℝ × ℝ) (v : ℝ) :
    volume (prizma B w v) = volume B * ENNReal.ofReal v := by
  have hS : MeasurableSet (prizma B w v) :=
    (measurableSet_Icc.preimage measurable_fst).inter
      (hB.preimage (Continuous.measurable (by fun_prop)))
  rw [Measure.volume_eq_prod, Measure.prod_apply hS]
  have hz : ∀ z, volume (Prod.mk z ⁻¹' prizma B w v) = (Icc 0 v).indicator (fun _ => volume B) z := by
    intro z
    by_cases hzv : z ∈ Icc 0 v
    · rw [indicator_of_mem hzv]
      have e : Prod.mk z ⁻¹' prizma B w v = (fun p => p + -(z • w)) ⁻¹' B := by
        ext p; simp [prizma, hzv.1, hzv.2, sub_eq_add_neg]
      rw [e, measure_preimage_add_right]
    · rw [indicator_of_notMem hzv]
      have e : Prod.mk z ⁻¹' prizma B w v = ∅ := by
        ext p; simp only [prizma, mem_preimage, mem_ofPred_eq, mem_empty_iff_false, iff_false]
        exact fun h => hzv h.1
      rw [e, measure_empty]
  simp_rw [hz]
  rw [lintegral_indicator_const measurableSet_Icc, Real.volume_Icc, sub_zero, mul_comm]
/-- Predpostavka trditve `prostornina` se da izpolniti (B = ∅). -/
example := prostornina (Icc (0:ℝ) 20 ×ˢ Icc (0:ℝ) 10) (measurableSet_Icc.prod measurableSet_Icc) (1, 0) 15

/-- Zakaj se tega učimo, Razlaga 1: kup zemljevidov 20 cm × 10 cm, visok 15 cm, ima pri vsakem nagibu w
prostornino 200 · 15 = 3000 cm³ (ne 200 · 18 = 3600 cm³).
trditev: MAT-OS-9/prizma#kup-zemljevidov
besedilo: »Oba kupa imata prostornino $200\,\text{cm}^2 \cdot 15\,\text{cm} = 3000\,\text{cm}^3$.« -/
theorem kup_zemljevidov (w : ℝ × ℝ) :
    (volume (prizma (Icc (0:ℝ) 20 ×ˢ Icc (0:ℝ) 10) w 15)).toReal = 3000 ∧
    (20:ℝ) * 10 = 200 ∧ (200:ℝ) * 15 = 3000 ∧ (200:ℝ) * 18 = 3600 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num⟩
  rw [prostornina _ (measurableSet_Icc.prod measurableSet_Icc), Measure.volume_eq_prod,
    Measure.prod_prod, Real.volume_Icc, Real.volume_Icc, ENNReal.toReal_mul, ENNReal.toReal_mul,
    ENNReal.toReal_ofReal (by norm_num), ENNReal.toReal_ofReal (by norm_num),
    ENNReal.toReal_ofReal (by norm_num)]
  norm_num

/-! ## Prizma z mnogokotno osnovno ploskvijo: O, o, pl, P in V iz oglišč -/

/-- Ploščina lika v ravnini (Lebesgueova mera). -/
noncomputable def Pl (B : Set (ℝ × ℝ)) : ℝ := (volume B).toReal

/-- Prostornina telesa v prostoru (Lebesgueova mera). -/
noncomputable def Vol (T : Set (ℝ × (ℝ × ℝ))) : ℝ := (volume T).toReal

/-- Osnovna ploskev z oglišči A (konveksni mnogokotnik). -/
def lik {n : ℕ} (A : Fin n → ℝ × ℝ) : Set (ℝ × ℝ) := convexHull ℝ (range A)

/-- Dolžina daljice s smerjo e. -/
noncomputable def dolz (e : ℝ × ℝ) : ℝ := √(e.1 ^ 2 + e.2 ^ 2)

/-- Obseg mnogokotnika: vsota dolžin stranic AᵢAᵢ₊₁. -/
noncomputable def obseg {n : ℕ} [NeZero n] (A : Fin n → ℝ × ℝ) : ℝ := ∑ i, dolz (A (i + 1) - A i)

/-- Skalarni produkt v prostoru. -/
noncomputable def sk (x y : ℝ × (ℝ × ℝ)) : ℝ := x.1 * y.1 + x.2.1 * y.2.1 + x.2.2 * y.2.2

/-- Ploščina paralelograma na vektorjih x, y v prostoru: √(|x|²|y|² − (x·y)²). -/
noncomputable def parPl (x y : ℝ × (ℝ × ℝ)) : ℝ := √(sk x x * sk y y - sk x y ^ 2)

/-- Plašč pokončne prizme: vsota ploščin stranskih ploskev (paralelogram na osnovnem robu in stranskem robu (v, 0)). -/
noncomputable def plPrizme {n : ℕ} [NeZero n] (A : Fin n → ℝ × ℝ) (v : ℝ) : ℝ :=
  ∑ i, parPl (0, A (i + 1) - A i) (v, 0)

/-- Površina pokončne prizme: spodnja osnovna ploskev (z = 0), zgornja (z = v) in plašč. -/
noncomputable def povPrizme {n : ℕ} [NeZero n] (A : Fin n → ℝ × ℝ) (v : ℝ) : ℝ :=
  Pl {p | (0, p) ∈ prizma (lik A) 0 v} + Pl {p | (v, p) ∈ prizma (lik A) 0 v} + plPrizme A v

/-- Osnovna ploskev je merljiva.
pomozno -/
theorem lik_merljiv {n : ℕ} (A : Fin n → ℝ × ℝ) : MeasurableSet (lik A) :=
  ((finite_range A).isCompact_convexHull (𝕜 := ℝ)).measurableSet

/-- Stranska ploskev pokončne prizme je pravokotnik: ploščina je dolžina osnovnega roba krat v.
pomozno -/
theorem stranska (e : ℝ × ℝ) {v : ℝ} (hv : 0 ≤ v) : sk (0, e) (v, 0) = 0 ∧ parPl (0, e) (v, 0) = dolz e * v := by
  have h : sk (0, e) (v, 0) = 0 := by simp [sk]
  refine ⟨h, ?_⟩
  rw [parPl, h, dolz, show sk (0, e) (0, e) * sk (v, 0) (v, 0) - 0 ^ 2 = (e.1 ^ 2 + e.2 ^ 2) * v ^ 2 by simp [sk]; ring,
    Real.sqrt_mul (by positivity), Real.sqrt_sq hv]

/-- Prostornina vsake prizme nad likom: ploščina osnovne ploskve krat višina.
pomozno -/
theorem vol_prizme (B : Set (ℝ × ℝ)) (hB : MeasurableSet B) (w : ℝ × ℝ) {v : ℝ} (hv : 0 ≤ v) :
    Vol (prizma B w v) = Pl B * v := by
  rw [Vol, prostornina B hB, ENNReal.toReal_mul, ENNReal.toReal_ofReal hv, Pl]

/-- Razlaga 5: prostornina vsake prizme (pokončne ali poševne) z mnogokotno osnovno ploskvijo je V = O · v.
trditev: MAT-OS-9/prizma#v-formula
besedilo: »$$V = O \cdot v$$«
besedilo-kratko: samostojen obrazec v lekciji -/
theorem V_formula {n : ℕ} (A : Fin n → ℝ × ℝ) (w : ℝ × ℝ) (v : ℝ) (hv : 0 ≤ v) :
    Vol (prizma (lik A) w v) = Pl (lik A) * v := vol_prizme _ (lik_merljiv A) w hv
/-- Predpostavka trditve `V_formula` se da izpolniti. -/
example := V_formula (![(0, 0), (4, 0), (0, 3)]) (1, 0) 6 (by norm_num)

/-- Razlaga 7: stranske ploskve pokončne prizme so pravokotniki AᵢAᵢ₊₁ × v, zato je plašč pl = o · v.
trditev: MAT-OS-9/prizma#pl-formula
besedilo: »$$\mathrm{pl} = o \cdot v$$« -/
theorem pl_formula {n : ℕ} [NeZero n] (A : Fin n → ℝ × ℝ) (v : ℝ) (hv : 0 ≤ v) :
    (∀ i, parPl (0, A (i + 1) - A i) (v, 0) = dolz (A (i + 1) - A i) * v) ∧ plPrizme A v = obseg A * v := by
  have h : ∀ i, parPl (0, A (i + 1) - A i) (v, 0) = dolz (A (i + 1) - A i) * v := fun i => (stranska _ hv).2
  exact ⟨h, by simp only [plPrizme, h, obseg, Finset.sum_mul]⟩
/-- Predpostavka trditve `pl_formula` se da izpolniti. -/
example := (pl_formula (![(0, 0), (4, 0), (0, 3)]) 6 (by norm_num)).2

/-- Razlaga 8: spodnja in zgornja osnovna ploskev imata obe ploščino O, zato je P = 2O + pl.
trditev: MAT-OS-9/prizma#p-formula
besedilo: »$$P = 2O + \mathrm{pl}$$« -/
theorem P_formula {n : ℕ} [NeZero n] (A : Fin n → ℝ × ℝ) (v : ℝ) (hv : 0 ≤ v) :
    povPrizme A v = 2 * Pl (lik A) + plPrizme A v := by
  have h0 : {p | ((0:ℝ), p) ∈ prizma (lik A) 0 v} = lik A := by ext p; simp [prizma, hv]
  have h1 : {p | (v, p) ∈ prizma (lik A) 0 v} = lik A := by ext p; simp [prizma, hv]
  rw [povPrizme, h0, h1]; ring
/-- Predpostavka trditve `P_formula` se da izpolniti. -/
example := P_formula (![(0, 0), (4, 0), (0, 3)]) 6 (by norm_num)

/-- Trapez z osnovnicama a (na osi x) in c (na višini h, od x = t do x = t + c); c = 0 da trikotnik. -/
def trapezLik (a c t h : ℝ) : Set (ℝ × ℝ) :=
  {p | 0 ≤ p.2 ∧ p.2 ≤ h ∧ t / h * p.2 ≤ p.1 ∧ p.1 ≤ a + (t + c - a) / h * p.2}

/-- Trapez je konveksna ovojnica svojih oglišč.
pomozno -/
theorem lupina {a c t h : ℝ} (hh : 0 < h) (S : Set (ℝ × ℝ)) (h0 : (0, 0) ∈ S) (h1 : (a, 0) ∈ S)
    (h2 : (t + c, h) ∈ S) (h3 : (t, h) ∈ S) (hS : S ⊆ trapezLik a c t h) : convexHull ℝ S = trapezLik a c t h := by
  have hK := convex_convexHull ℝ S
  apply Subset.antisymm
  · refine convexHull_min hS ?_
    rintro ⟨x, y⟩ ⟨p1, p2, p3, p4⟩ ⟨x', y'⟩ ⟨q1, q2, q3, q4⟩ α β hα hβ hab
    simp only [trapezLik, mem_ofPred_eq, Prod.smul_mk, Prod.mk_add_mk, smul_eq_mul] at *
    generalize t / h = k at *
    generalize (t + c - a) / h = m at *
    refine ⟨by positivity, ?_, ?_, ?_⟩
    · nlinarith [mul_le_mul_of_nonneg_left p2 hα, mul_le_mul_of_nonneg_left q2 hβ]
    · nlinarith [mul_le_mul_of_nonneg_left p3 hα, mul_le_mul_of_nonneg_left q3 hβ]
    · have := mul_le_mul_of_nonneg_left p4 hα
      have := mul_le_mul_of_nonneg_left q4 hβ
      have e : a = α * a + β * a := by rw [← add_mul, hab, one_mul]
      nlinarith
  · rintro ⟨x, y⟩ ⟨p1, p2, p3, p4⟩
    simp only at p1 p2 p3 p4
    have l0 : 0 ≤ y / h := by positivity
    have l1 : y / h ≤ 1 := (div_le_one hh).2 p2
    have L : (t / h * y, y) ∈ convexHull ℝ S := by
      have := hK (subset_convexHull ℝ S h0) (subset_convexHull ℝ S h3) (sub_nonneg.2 l1) l0 (by ring)
      convert this using 1
      simp only [Prod.smul_mk, Prod.mk_add_mk, smul_eq_mul, Prod.mk.injEq]
      constructor <;> field_simp <;> ring
    have R : (a + (t + c - a) / h * y, y) ∈ convexHull ℝ S := by
      have := hK (subset_convexHull ℝ S h1) (subset_convexHull ℝ S h2) (sub_nonneg.2 l1) l0 (by ring)
      convert this using 1
      simp only [Prod.smul_mk, Prod.mk_add_mk, smul_eq_mul, Prod.mk.injEq]
      constructor <;> field_simp <;> ring
    generalize t / h * y = u at *
    generalize a + (t + c - a) / h * y = w at *
    rcases eq_or_lt_of_le (p3.trans p4) with e | e
    · have : x = u := le_antisymm (by linarith) p3
      rw [this]; exact L
    · have d : 0 < w - u := by linarith
      have := hK L R (a := (w - x) / (w - u)) (b := (x - u) / (w - u)) (div_nonneg (by linarith) d.le)
        (div_nonneg (by linarith) d.le) (by field_simp; ring)
      convert this using 1
      simp only [Prod.smul_mk, Prod.mk_add_mk, smul_eq_mul, Prod.mk.injEq]
      constructor <;> field_simp <;> ring

/-- Ploščina trapeza (mera): (a + c) · h / 2.
pomozno -/
theorem pl_trapezLik {a c t h : ℝ} (ha : 0 ≤ a) (hc : 0 ≤ c) (hh : 0 < h) (hm : MeasurableSet (trapezLik a c t h)) :
    Pl (trapezLik a c t h) = (a + c) * h / 2 := by
  have k0 : ∀ y ∈ Icc 0 h, 0 ≤ a + (c - a) / h * y := by
    intro y hy
    have e : a + (c - a) / h * y = a * (1 - y / h) + c * (y / h) := by field_simp; ring
    have := (div_le_one hh).2 hy.2
    have := div_nonneg hy.1 hh.le
    rw [e]; exact add_nonneg (mul_nonneg ha (by linarith)) (mul_nonneg hc this)
  have hi : volume (trapezLik a c t h) = ∫⁻ y in Icc 0 h, ENNReal.ofReal (a + (c - a) / h * y) := by
    rw [Measure.volume_eq_prod, Measure.prod_apply_symm hm, ← lintegral_indicator measurableSet_Icc]
    refine lintegral_congr fun y => ?_
    by_cases hy : y ∈ Icc 0 h
    · rw [indicator_of_mem hy]
      have : (fun x => (x, y)) ⁻¹' trapezLik a c t h = Icc (t / h * y) (a + (t + c - a) / h * y) := by
        ext x; simp [trapezLik, hy.1, hy.2]
      rw [this, Real.volume_Icc]; congr 1; ring
    · rw [indicator_of_notMem hy]
      have : (fun x => (x, y)) ⁻¹' trapezLik a c t h = ∅ := by
        ext x; simp only [trapezLik, mem_preimage, mem_ofPred_eq, mem_empty_iff_false, iff_false]
        exact fun q => hy ⟨q.1, q.2.1⟩
      rw [this, measure_empty]
  have hcont : Continuous fun y : ℝ => a + (c - a) / h * y := by fun_prop
  rw [Pl, hi, ← ofReal_integral_eq_lintegral_ofReal hcont.integrableOn_Icc
    ((ae_restrict_iff' measurableSet_Icc).2 (Filter.Eventually.of_forall k0)),
    ENNReal.toReal_ofReal (setIntegral_nonneg measurableSet_Icc k0), integral_Icc_eq_integral_Ioc,
    ← intervalIntegral.integral_of_le hh.le, intervalIntegral.integral_add (by simp) (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_const_mul, integral_id]
  simp; field_simp; ring

/-- Trapez z oglišči (0, 0), (a, 0), (t + c, h), (t, h) ima ploščino (a + c) · h / 2.
pomozno -/
theorem pl_trapeza (a c t h : ℝ) (ha : 0 ≤ a) (hc : 0 ≤ c) (hh : 0 < h) :
    Pl (lik ![(0, 0), (a, 0), (t + c, h), (t, h)]) = (a + c) * h / 2 := by
  have e : lik ![(0, 0), (a, 0), (t + c, h), (t, h)] = trapezLik a c t h := by
    refine lupina hh _ ⟨0, rfl⟩ ⟨1, rfl⟩ ⟨2, rfl⟩ ⟨3, rfl⟩ ?_
    rintro _ ⟨i, rfl⟩
    fin_cases i <;> simp [trapezLik, ha, hh.le, hh.ne'] <;> linarith
  rw [e]; exact pl_trapezLik ha hc hh (e ▸ lik_merljiv _)

/-- Trikotnik z oglišči (0, 0), (a, 0), (t, h) ima ploščino a · h / 2.
pomozno -/
theorem pl_trikotnika (a t h : ℝ) (ha : 0 ≤ a) (hh : 0 < h) :
    Pl (lik ![(0, 0), (a, 0), (t, h)]) = a * h / 2 := by
  have e : lik ![(0, 0), (a, 0), (t, h)] = trapezLik a 0 t h := by
    refine lupina hh _ ⟨0, rfl⟩ ⟨1, rfl⟩ ⟨2, by simp⟩ ⟨2, rfl⟩ ?_
    rintro _ ⟨i, rfl⟩
    fin_cases i <;> simp [trapezLik, ha, hh.le, hh.ne']
  rw [e, pl_trapezLik ha le_rfl hh (e ▸ lik_merljiv _), add_zero]

/-- Dolžina iz Pitagorovega izreka.
pomozno -/
theorem dolz_eq {x y d : ℝ} (hd : 0 ≤ d) (h : x ^ 2 + y ^ 2 = d ^ 2) : dolz (x, y) = d := by
  rw [dolz]; simp only; rw [h, Real.sqrt_sq hd]

/-- Prizma s trikotno osnovno ploskvijo (0, 0), (a, 0), (t, h) in stranicama s₁, s₂: O, o, pl, P in V (tudi poševna).
pomozno -/
theorem trikotna (a t h s₁ s₂ v : ℝ) (ha : 0 ≤ a) (hh : 0 < h) (h₁ : 0 ≤ s₁) (h₂ : 0 ≤ s₂) (hv : 0 ≤ v)
    (e₁ : (t - a) ^ 2 + h ^ 2 = s₁ ^ 2) (e₂ : t ^ 2 + h ^ 2 = s₂ ^ 2) :
    Pl (lik ![(0, 0), (a, 0), (t, h)]) = a * h / 2 ∧ obseg ![(0, 0), (a, 0), (t, h)] = a + s₁ + s₂ ∧
    plPrizme ![(0, 0), (a, 0), (t, h)] v = (a + s₁ + s₂) * v ∧
    povPrizme ![(0, 0), (a, 0), (t, h)] v = 2 * (a * h / 2) + (a + s₁ + s₂) * v ∧
    ∀ w, Vol (prizma (lik ![(0, 0), (a, 0), (t, h)]) w v) = a * h / 2 * v := by
  have hO := pl_trikotnika a t h ha hh
  have ho : obseg ![(0, 0), (a, 0), (t, h)] = a + s₁ + s₂ := by
    simp only [obseg, Fin.sum_univ_three]
    have k1 : dolz ((a, 0) - (0, 0)) = a := dolz_eq ha (by ring)
    have k2 : dolz ((t, h) - (a, 0)) = s₁ := dolz_eq h₁ (by linarith)
    have k3 : dolz ((0, 0) - (t, h)) = s₂ := dolz_eq h₂ (by linarith)
    exact congrArg₂ (· + ·) (congrArg₂ (· + ·) k1 k2) k3
  have hpl := (pl_formula ![(0, 0), (a, 0), (t, h)] v hv).2
  rw [ho] at hpl
  exact ⟨hO, ho, hpl, by rw [P_formula _ v hv, hO, hpl], fun w => by rw [V_formula _ w v hv, hO]⟩

/-- Prizma s trapezno osnovno ploskvijo (0, 0), (a, 0), (t + c, h), (t, h) in krakoma s₁, s₂: O, o, pl, P in V (tudi poševna).
pomozno -/
theorem trapezna (a c t h s₁ s₂ v : ℝ) (ha : 0 ≤ a) (hc : 0 ≤ c) (hh : 0 < h) (h₁ : 0 ≤ s₁) (h₂ : 0 ≤ s₂) (hv : 0 ≤ v)
    (e₁ : (t + c - a) ^ 2 + h ^ 2 = s₁ ^ 2) (e₂ : t ^ 2 + h ^ 2 = s₂ ^ 2) :
    Pl (lik ![(0, 0), (a, 0), (t + c, h), (t, h)]) = (a + c) * h / 2 ∧
    obseg ![(0, 0), (a, 0), (t + c, h), (t, h)] = a + s₁ + c + s₂ ∧
    plPrizme ![(0, 0), (a, 0), (t + c, h), (t, h)] v = (a + s₁ + c + s₂) * v ∧
    povPrizme ![(0, 0), (a, 0), (t + c, h), (t, h)] v = 2 * ((a + c) * h / 2) + (a + s₁ + c + s₂) * v ∧
    ∀ w, Vol (prizma (lik ![(0, 0), (a, 0), (t + c, h), (t, h)]) w v) = (a + c) * h / 2 * v := by
  have hO := pl_trapeza a c t h ha hc hh
  have ho : obseg ![(0, 0), (a, 0), (t + c, h), (t, h)] = a + s₁ + c + s₂ := by
    simp only [obseg, Fin.sum_univ_four]
    have k1 : dolz ((a, 0) - (0, 0)) = a := dolz_eq ha (by ring)
    have k2 : dolz ((t + c, h) - (a, 0)) = s₁ := dolz_eq h₁ (by linarith)
    have k3 : dolz ((t, h) - (t + c, h)) = c := dolz_eq hc (by ring)
    have k4 : dolz ((0, 0) - (t, h)) = s₂ := dolz_eq h₂ (by linarith)
    exact congrArg₂ (· + ·) (congrArg₂ (· + ·) (congrArg₂ (· + ·) k1 k2) k3) k4
  have hpl := (pl_formula ![(0, 0), (a, 0), (t + c, h), (t, h)] v hv).2
  rw [ho] at hpl
  exact ⟨hO, ho, hpl, by rw [P_formula _ v hv, hO, hpl], fun w => by rw [V_formula _ w v hv, hO]⟩

/-- Oglišča pravokotnika a × b. -/
noncomputable def prav (a b : ℝ) : Fin 4 → ℝ × ℝ := ![(0, 0), (a, 0), (0 + a, b), (0, b)]

/-- Primer 1 (formule): prizma s pravokotno osnovno ploskvijo a × b in višino v: O = ab, o = 2(a + b), pl = o · v,
P = 2O + pl in V = O · v.
trditev: MAT-OS-9/prizma#kvader-formule
besedilo: »$O = a \cdot b$, $o = 2(a + b)$, $\mathrm{pl} = o \cdot v$, $P = 2O + \mathrm{pl}$, $V = O \cdot v$« -/
theorem kvader_formule (a b v : ℝ) (ha : 0 ≤ a) (hb : 0 < b) (hv : 0 ≤ v) :
    Pl (lik (prav a b)) = a * b ∧ obseg (prav a b) = 2 * (a + b) ∧ plPrizme (prav a b) v = obseg (prav a b) * v ∧
    povPrizme (prav a b) v = 2 * Pl (lik (prav a b)) + plPrizme (prav a b) v ∧
    Vol (prizma (lik (prav a b)) 0 v) = Pl (lik (prav a b)) * v := by
  have h := trapezna a a 0 b b b v ha ha hb hb.le hb.le hv (by ring) (by ring)
  exact ⟨by rw [prav, h.1]; ring, by rw [prav, h.2.1]; ring, (pl_formula _ v hv).2, P_formula _ v hv, V_formula _ 0 v hv⟩
/-- Predpostavke trditve `kvader_formule` se dajo izpolniti (kovček). -/
example := kvader_formule 5 3 4 (by norm_num) (by norm_num) (by norm_num)

open Pointwise in
/-- Razlaga 9: če vse dolžine izrazimo v k-krat manjši enoti (števila so k-krat večja), se plašč in površina pomnožita s k²
(kvadratne enote), prostornina pa s k³ (kubične enote).
trditev: MAT-OS-9/prizma#enote
besedilo: »Plašč in površina sta v kvadratnih enotah ($\text{cm}^2$, $\text{m}^2$), prostornina v kubičnih ($\text{cm}^3$, $\text{m}^3$« -/
theorem enote {n : ℕ} [NeZero n] (A : Fin n → ℝ × ℝ) (k v : ℝ) (hk : 0 ≤ k) (hv : 0 ≤ v) :
    plPrizme (k • A) (k * v) = k ^ 2 * plPrizme A v ∧ povPrizme (k • A) (k * v) = k ^ 2 * povPrizme A v ∧
    Vol (prizma (lik (k • A)) 0 (k * v)) = k ^ 3 * Vol (prizma (lik A) 0 v) := by
  have hO : Pl (lik (k • A)) = k ^ 2 * Pl (lik A) := by
    have e : lik (k • A) = k • lik A := by
      rw [lik, lik, ← convexHull_smul]; congr 1; ext p; simp [mem_smul_set]
    rw [e, Pl, Measure.addHaar_smul, ENNReal.toReal_mul, ENNReal.toReal_ofReal (abs_nonneg _), Pl]
    simp [abs_of_nonneg hk]
  have hd : ∀ e : ℝ × ℝ, dolz (k • e) = k * dolz e := fun e => by
    rw [dolz, dolz, show (k • e).1 ^ 2 + (k • e).2 ^ 2 = k ^ 2 * (e.1 ^ 2 + e.2 ^ 2) by simp; ring,
      Real.sqrt_mul (sq_nonneg k), Real.sqrt_sq hk]
  have hp : plPrizme (k • A) (k * v) = k ^ 2 * plPrizme A v := by
    rw [(pl_formula _ _ (mul_nonneg hk hv)).2, (pl_formula A v hv).2]
    simp only [obseg, Pi.smul_apply, ← smul_sub, hd, ← Finset.mul_sum]; ring
  refine ⟨hp, ?_, ?_⟩
  · rw [P_formula _ _ (mul_nonneg hk hv), P_formula A v hv, hO, hp]; ring
  · rw [V_formula _ _ _ (mul_nonneg hk hv), V_formula A 0 v hv, hO]; ring
/-- Predpostavke trditve `enote` se dajo izpolniti (dm v cm). -/
example := enote (prav 5 3) 10 4 (by norm_num) (by norm_num)

/-! ## Plašč in površina -/

/-- Razlaga 7, Bolj natančno: plašč pokončne prizme so pravokotniki z višino v in širinami a₁, …, aₙ
(stranice osnovne ploskve): a₁v + … + aₙv = (a₁ + … + aₙ)·v = o·v.
trditev: MAT-OS-9/prizma#plasc
besedilo: »a_1 v + a_2 v + \dots + a_n v = (a_1 + a_2 + \dots + a_n)\, v = o \cdot v« -/
theorem plasc {n : ℕ} (a : Fin n → ℝ) (v : ℝ) : ∑ i, a i * v = (∑ i, a i) * v := by
  rw [Finset.sum_mul]

/-- Razlaga 5, Bolj natančno: pri kvadru je O = a·b, v = c in V = (a·b)·c = a·b·c; površina 2O + o·v z
o = 2(a + b) je 2(ab + ac + bc) (Primer 1, korak 6).
trditev: MAT-OS-9/prizma#kvader
besedilo: »Pri kvadru je $O = a \cdot b$ in $v = c$, zato dobimo že znani $V = a \cdot b \cdot c$.« -/
theorem kvader (a b c : ℝ) :
    (a * b) * c = a * b * c ∧ 2 * (a * b) + 2 * (a + b) * c = 2 * (a * b + a * c + b * c) :=
  ⟨by ring, by ring⟩

/-- Pogoste napake (druga): če pozabimo eno osnovno ploskev (O + pl), je rezultat napačen za vsako
O ≠ 0.
trditev: MAT-OS-9/prizma#ena-osnovna-premalo
besedilo: »Ena osnovna ploskev premalo.« -/
theorem ena_osnovna_premalo (O pl : ℝ) (hO : O ≠ 0) : O + pl ≠ 2 * O + pl := by
  intro h; exact hO (by linarith)
/-- Predpostavka trditve `ena_osnovna_premalo` se da izpolniti (O = 1). -/
example := ena_osnovna_premalo 6 72 (by norm_num)

/-! ## Razlaga: kovček in mreža tristrane prizme -/

/-- Razlaga 5 (premisli): kovček 5 × 3 × 4: V = 15·4 = 60 dm³; postavljen na ploskev 3 × 4: O = 3·4 = 12,
v = 5, V = 12·5 = 60 dm³.
trditev: MAT-OS-9/prizma#kovcek-pokonci
besedilo: »Prej je bilo $V = 15 \cdot 4 = 60\,\text{dm}^3$, zdaj je $O = 3 \cdot 4 = 12\,\text{dm}^2$ in $v = 5\,\text{dm}$, torej spet $V = 12 \cdot 5 = 60\,\text{dm}^3$.« -/
theorem kovcek_pokonci :
    (5:ℝ) * 3 = 15 ∧ (15:ℝ) * 4 = 60 ∧ (3:ℝ) * 4 = 12 ∧ (12:ℝ) * 5 = 60 := by norm_num

/-- Razlaga 6–8 (mreža): o = 3 + 4 + 5 = 12, pl = 12·6 = 72 = 3·6 + 4·6 + 5·6 = 18 + 24 + 30,
O = 3·4/2 = 6, O·v = 6·6 = 36 je prostornina (ne plašč, 36 ≠ 72), P = 2·6 + 72 = 84; trikotnik 3, 4, 5 je
pravokoten (3² + 4² = 5²).
trditev: MAT-OS-9/prizma#mreza
besedilo: »Na risbi je $\mathrm{pl} = 12 \cdot 6 = 72$, kar je res $18 + 24 + 30$. Osnovna ploskev je trikotnik s ploščino $O = \dfrac{3 \cdot 4}{2} = 6$. Produkt $O \cdot v = 6 \cdot 6 = 36$ pa je prostornina te prizme, ne plašč.« -/
theorem mreza :
    (3:ℝ) + 4 + 5 = 12 ∧ (12:ℝ) * 6 = 72 ∧ (3:ℝ) * 6 + 4 * 6 + 5 * 6 = 18 + 24 + 30 ∧
    (18:ℝ) + 24 + 30 = 72 ∧ (3:ℝ) * 4 / 2 = 6 ∧ (6:ℝ) * 6 = 36 ∧ (36:ℝ) ≠ 72 ∧ (2:ℝ) * 6 + 72 = 84 ∧
    (3:ℝ) ^ 2 + 4 ^ 2 = 5 ^ 2 := by norm_num

/-- Razlaga 8 (prizma z risbe: trikotnik 3, 4, 5 in višina 6): P = 2 · 6 + 72 = 84; pri tem je pl = 72 in V = 36.
trditev: MAT-OS-9/prizma#risba-povrsina
besedilo: »Na risbi je $P = 2 \cdot 6 + 72 = 84$.« -/
theorem risba_povrsina : povPrizme ![(0, 0), (4, 0), (0, 3)] 6 = 2 * 6 + 72 ∧ (2:ℝ) * 6 + 72 = 84 ∧
    plPrizme ![(0, 0), (4, 0), (0, 3)] 6 = 72 ∧ Vol (prizma (lik ![(0, 0), (4, 0), (0, 3)]) 0 6) = 36 := by
  have h := trikotna 4 0 3 5 3 6 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨by rw [h.2.2.2.1]; norm_num, by norm_num, by rw [h.2.2.1]; norm_num, by rw [h.2.2.2.2]; norm_num⟩

/-- Razlaga 9: 1 dm³ = 10³ cm³ = 1000 cm³ (= 1 l).
pomozno – lekcija pove le 1 dm³ = 1 l, ne 1 dm³ = 1000 cm³ -/
theorem dm3 : (10:ℝ) ^ 3 = 1000 := by norm_num

/-! ## Rešeni primeri -/

/-- Kovček: vse količine prizme z osnovno ploskvijo 5 × 3 in višino 4.
pomozno -/
theorem kovcek : Pl (lik (prav 5 3)) = 15 ∧ obseg (prav 5 3) = 16 ∧ plPrizme (prav 5 3) 4 = 64 ∧
    povPrizme (prav 5 3) 4 = 94 ∧ Vol (prizma (lik (prav 5 3)) 0 4) = 60 := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := kvader_formule 5 3 4 (by norm_num) (by norm_num) (by norm_num)
  rw [h2] at h3
  rw [h1, h3] at h4
  rw [h1] at h5
  exact ⟨by rw [h1]; norm_num, by rw [h2]; norm_num, by rw [h3]; norm_num, by rw [h4]; norm_num, by rw [h5]; norm_num⟩

/-- Primer 1, korak 1: osnovna ploskev kovčka 5 × 3 ima ploščino 15.
trditev: MAT-OS-9/prizma#primer1-o
besedilo: »Ploščina osnovne ploskve: $O = 5 \cdot 3 = 15\,\text{dm}^2$.« -/
theorem primer1_O : Pl (lik (prav 5 3)) = 5 * 3 ∧ (5:ℝ) * 3 = 15 := ⟨by rw [kovcek.1]; norm_num, by norm_num⟩

/-- Primer 1, korak 2: obseg osnovne ploskve kovčka je 16.
trditev: MAT-OS-9/prizma#primer1-obseg
besedilo: »Obseg osnovne ploskve: $o = 2 \cdot (5 + 3) = 16\,\text{dm}$« -/
theorem primer1_obseg : obseg (prav 5 3) = 2 * (5 + 3) ∧ (2:ℝ) * (5 + 3) = 16 := ⟨by rw [kovcek.2.1]; norm_num, by norm_num⟩

/-- Primer 1, korak 3: plašč je (tudi kot en sam pravokotnik o × v) velik 16 · 4 = 64.
trditev: MAT-OS-9/prizma#primer1-pl
besedilo: »Plašč je pravokotnik z osnovnico $o$ in višino $v$: $\mathrm{pl} = 16 \cdot 4 = 64\,\text{dm}^2$.« -/
theorem primer1_pl : Pl (Icc 0 (obseg (prav 5 3)) ×ˢ Icc 0 4) = plPrizme (prav 5 3) 4 ∧
    plPrizme (prav 5 3) 4 = 16 * 4 ∧ (16:ℝ) * 4 = 64 := by
  rw [kovcek.2.1, kovcek.2.2.1]
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [Pl, Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Icc, Real.volume_Icc, ENNReal.toReal_mul,
    ENNReal.toReal_ofReal (by norm_num), ENNReal.toReal_ofReal (by norm_num)]
  norm_num

/-- Primer 1, korak 4: površina kovčka je 2 · 15 + 64 = 94.
trditev: MAT-OS-9/prizma#primer1-p
besedilo: »Površina sta dve osnovni ploskvi in plašč: $P = 2 \cdot 15 + 64 = 94\,\text{dm}^2$.« -/
theorem primer1_P : povPrizme (prav 5 3) 4 = 2 * Pl (lik (prav 5 3)) + plPrizme (prav 5 3) 4 ∧
    povPrizme (prav 5 3) 4 = 2 * 15 + 64 ∧ (2:ℝ) * 15 + 64 = 94 :=
  ⟨P_formula _ _ (by norm_num), by rw [kovcek.2.2.2.1]; norm_num, by norm_num⟩

/-- Primer 1, korak 5: prostornina kovčka je 15 · 4 = 60 dm³; 1 l = 1 dm³, zato je to 60 l.
trditev: MAT-OS-9/prizma#primer1-v
besedilo: »Prostornina: $V = O \cdot v = 15 \cdot 4 = 60\,\text{dm}^3$« -/
theorem primer1_V : Vol (prizma (lik (prav 5 3)) 0 4) = Pl (lik (prav 5 3)) * 4 ∧
    Vol (prizma (lik (prav 5 3)) 0 4) = 15 * 4 ∧ (15:ℝ) * 4 = 60 :=
  ⟨V_formula _ 0 4 (by norm_num), by rw [kovcek.2.2.2.2]; norm_num, by norm_num⟩

/-- Primer 1, korak 6: površina iz mreže se ujema s formulo za površino kvadra 2(ab + av + bv) = 2 · 47 = 94.
trditev: MAT-OS-9/prizma#primer1-preizkus
besedilo: »Preverimo s formulo za površino kvadra: $P = 2(5 \cdot 3 + 5 \cdot 4 + 3 \cdot 4) = 2 \cdot 47 = 94\,\text{dm}^2$« -/
theorem primer1_preizkus : (∀ a b v : ℝ, 0 ≤ a → 0 < b → 0 ≤ v → povPrizme (prav a b) v = 2 * (a * b + a * v + b * v)) ∧
    povPrizme (prav 5 3) 4 = 2 * (5 * 3 + 5 * 4 + 3 * 4) ∧ (2:ℝ) * (5 * 3 + 5 * 4 + 3 * 4) = 2 * 47 ∧ (2:ℝ) * 47 = 94 := by
  refine ⟨fun a b v ha hb hv => ?_, by rw [kovcek.2.2.2.1]; norm_num, by norm_num, by norm_num⟩
  obtain ⟨h1, h2, h3, h4, -⟩ := kvader_formule a b v ha hb hv
  rw [h4, h3, h2, h1]; ring

/-- Zgled za `primer1_preizkus`. -/
example := primer1_preizkus.1 5 3 4 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 1 (kovček 5 × 3 × 4): O = 5·3 = 15, o = 2·(5 + 3) = 16, pl = 16·4 = 64, P = 2·15 + 64 = 94,
V = 15·4 = 60; preizkus 2(5·3 + 5·4 + 3·4) = 2·47 = 94.
trditev: MAT-OS-9/prizma#primer1
besedilo: »Odgovor: prevleka ima $94\,\text{dm}^2$ blaga, v kovček gre $60\,\text{l}$.« -/
theorem primer1 :
    (5:ℝ) * 3 = 15 ∧ (2:ℝ) * (5 + 3) = 16 ∧ (16:ℝ) * 4 = 64 ∧ (2:ℝ) * 15 + 64 = 94 ∧ (15:ℝ) * 4 = 60 ∧
    (2:ℝ) * (5 * 3 + 5 * 4 + 3 * 4) = 2 * 47 ∧ (2:ℝ) * 47 = 94 := by norm_num

/-- Primer 2 (formule): osnovna ploskev je pravokotni trikotnik s katetama a, b (pravi kot v (0, 0)). Tretja stranica je
c = √(a² + b²), O = ab/2, pl = o · v, P = 2O + pl, V = O · v.
trditev: MAT-OS-9/prizma#pravokotni-trikotnik-formule
besedilo: »$c = \sqrt{a^2 + b^2}$, $O = \dfrac{a \cdot b}{2}$, $\mathrm{pl} = o \cdot v$, $P = 2O + \mathrm{pl}$, $V = O \cdot v$« -/
theorem pravokotni_trikotnik_formule (a b v : ℝ) (ha : 0 < a) (hb : 0 < b) (hv : 0 ≤ v) :
    dolz ((0, b) - (a, 0)) = √(a ^ 2 + b ^ 2) ∧ Pl (lik ![(0, 0), (a, 0), (0, b)]) = a * b / 2 ∧
    obseg ![(0, 0), (a, 0), (0, b)] = a + √(a ^ 2 + b ^ 2) + b ∧
    plPrizme ![(0, 0), (a, 0), (0, b)] v = obseg ![(0, 0), (a, 0), (0, b)] * v ∧
    povPrizme ![(0, 0), (a, 0), (0, b)] v = 2 * Pl (lik ![(0, 0), (a, 0), (0, b)]) + plPrizme ![(0, 0), (a, 0), (0, b)] v ∧
    Vol (prizma (lik ![(0, 0), (a, 0), (0, b)]) 0 v) = Pl (lik ![(0, 0), (a, 0), (0, b)]) * v := by
  have h := trikotna a 0 b √(a ^ 2 + b ^ 2) b v ha.le hb (Real.sqrt_nonneg _) hb.le hv
    (by rw [Real.sq_sqrt (by positivity)]; ring) (by ring)
  exact ⟨dolz_eq (Real.sqrt_nonneg _) (by rw [Real.sq_sqrt (by positivity)]; ring), h.1, h.2.1, (pl_formula _ v hv).2,
    P_formula _ v hv, V_formula _ 0 v hv⟩
/-- Predpostavke trditve `pravokotni_trikotnik_formule` se dajo izpolniti (kateti 6, 8, višina 12). -/
example := pravokotni_trikotnik_formule 6 8 12 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, korak 1: hipotenuza c > 0 s c² = 6² + 8² je natanko c = 10, in √(6² + 8²) = √100 = 10.
trditev: MAT-OS-9/prizma#primer2-hipotenuza
besedilo: »$c = \sqrt{6^2 + 8^2} = \sqrt{100} = 10\,\text{cm}$« -/
theorem primer2_hipotenuza (c : ℝ) (hc : 0 < c) :
    (c ^ 2 = 6 ^ 2 + 8 ^ 2 ↔ c = 10) ∧ √((6:ℝ) ^ 2 + 8 ^ 2) = √100 ∧ √(100:ℝ) = 10 := by
  refine ⟨⟨fun h => by nlinarith [sq_nonneg (c - 10)], by rintro rfl; norm_num⟩, by norm_num, ?_⟩
  rw [show (100:ℝ) = 10 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
/-- Predpostavka trditve `primer2_hipotenuza` se da izpolniti (c = 10). -/
example := primer2_hipotenuza 10 (by norm_num)

/-- Prizma z osnovno ploskvijo s katetama 6 in 8 ter višino 12: vse količine.
pomozno -/
theorem p2 : Pl (lik ![(0, 0), (6, 0), (0, 8)]) = 24 ∧ obseg ![(0, 0), (6, 0), (0, 8)] = 24 ∧
    plPrizme ![(0, 0), (6, 0), (0, 8)] 12 = 288 ∧ povPrizme ![(0, 0), (6, 0), (0, 8)] 12 = 336 ∧
    Vol (prizma (lik ![(0, 0), (6, 0), (0, 8)]) 0 12) = 288 := by
  have h := trikotna 6 0 8 10 8 12 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨by rw [h.1]; norm_num, by rw [h.2.1]; norm_num, by rw [h.2.2.1]; norm_num, by rw [h.2.2.2.1]; norm_num,
    by rw [h.2.2.2.2]; norm_num⟩

/-- Primer 2, korak 2: obseg trikotnika s katetama 6 in 8 je 6 + 8 + 10 = 24.
trditev: MAT-OS-9/prizma#primer2-obseg
besedilo: »Obseg: $o = 6 + 8 + 10 = 24\,\text{cm}$.« -/
theorem primer2_obseg : obseg ![(0, 0), (6, 0), (0, 8)] = 6 + 8 + 10 ∧ (6:ℝ) + 8 + 10 = 24 :=
  ⟨by rw [p2.2.1]; norm_num, by norm_num⟩

/-- Primer 2, korak 3: kateti sta pravokotni (skalarni produkt 0), ploščina trikotnika je 6 · 8 / 2 = 24.
trditev: MAT-OS-9/prizma#primer2-o
besedilo: »Ploščina osnovne ploskve (kateti sta pravokotni, zato je ena višina na drugo): $O = \dfrac{6 \cdot 8}{2} = 24\,\text{cm}^2$.« -/
theorem primer2_O : ((6:ℝ) - 0) * (0 - 0) + (0 - 0) * (8 - 0) = 0 ∧
    Pl (lik ![(0, 0), (6, 0), (0, 8)]) = 6 * 8 / 2 ∧ (6:ℝ) * 8 / 2 = 24 :=
  ⟨by norm_num, by rw [p2.1]; norm_num, by norm_num⟩

/-- Primer 2, korak 4: plašč je o · v = 24 · 12 = 288; stranske ploskve so trije pravokotniki 6 × 12, 10 × 12 in 8 × 12 s
ploščinami 72, 120 in 96, vsota je 288.
trditev: MAT-OS-9/prizma#primer2-pl
besedilo: »Plašč: $\mathrm{pl} = o \cdot v = 24 \cdot 12 = 288\,\text{cm}^2$. To so trije pravokotniki $6 \times 12$, $8 \times 12$ in $10 \times 12$; preverimo: $72 + 96 + 120 = 288$« -/
theorem primer2_pl : plPrizme ![(0, 0), (6, 0), (0, 8)] 12 = 24 * 12 ∧ (24:ℝ) * 12 = 288 ∧
    parPl (0, ((6:ℝ), (0:ℝ)) - (0, 0)) (12, 0) = 6 * 12 ∧ parPl (0, ((0:ℝ), (0:ℝ)) - (0, 8)) (12, 0) = 8 * 12 ∧
    parPl (0, ((0:ℝ), (8:ℝ)) - (6, 0)) (12, 0) = 10 * 12 ∧ (6:ℝ) * 12 + 8 * 12 + 10 * 12 = 72 + 96 + 120 ∧
    (72:ℝ) + 96 + 120 = 288 := by
  have k : ∀ e : ℝ × ℝ, ∀ d : ℝ, dolz e = d → parPl (0, e) (12, 0) = d * 12 := fun e d h => by
    rw [(stranska e (by norm_num)).2, h]
  exact ⟨by rw [p2.2.2.1]; norm_num, by norm_num, k _ _ (dolz_eq (by norm_num) (by norm_num)),
    k _ _ (dolz_eq (by norm_num) (by norm_num)), k _ _ (dolz_eq (by norm_num) (by norm_num)), by norm_num, by norm_num⟩

/-- Primer 2, korak 5: površina 2 · 24 + 288 = 336.
trditev: MAT-OS-9/prizma#primer2-p
besedilo: »Površina: $P = 2 \cdot 24 + 288 = 336\,\text{cm}^2$.« -/
theorem primer2_P : povPrizme ![(0, 0), (6, 0), (0, 8)] 12 = 2 * 24 + 288 ∧ (2:ℝ) * 24 + 288 = 336 :=
  ⟨by rw [p2.2.2.2.1]; norm_num, by norm_num⟩

/-- Primer 2, korak 6: prostornina 24 · 12 = 288.
trditev: MAT-OS-9/prizma#primer2-v
besedilo: »Prostornina: $V = 24 \cdot 12 = 288\,\text{cm}^3$.« -/
theorem primer2_V : Vol (prizma (lik ![(0, 0), (6, 0), (0, 8)]) 0 12) = 24 * 12 ∧ (24:ℝ) * 12 = 288 :=
  ⟨by rw [p2.2.2.2.2]; norm_num, by norm_num⟩

/-- Primer 2, koraki 2–6: o = 6 + 8 + 10 = 24, O = 6·8/2 = 24, pl = 24·12 = 288 = 72 + 96 + 120
(6·12, 8·12, 10·12), P = 2·24 + 288 = 336, V = 24·12 = 288.
trditev: MAT-OS-9/prizma#primer2
besedilo: »Odgovor: površina prizme je $336\,\text{cm}^2$, prostornina $288\,\text{cm}^3$.« -/
theorem primer2 :
    (6:ℝ) + 8 + 10 = 24 ∧ (6:ℝ) * 8 / 2 = 24 ∧ (24:ℝ) * 12 = 288 ∧
    (6:ℝ) * 12 = 72 ∧ (8:ℝ) * 12 = 96 ∧ (10:ℝ) * 12 = 120 ∧ (72:ℝ) + 96 + 120 = 288 ∧
    (2:ℝ) * 24 + 288 = 336 ∧ (24:ℝ) * 12 = 288 := by norm_num

/-- Primer 3 (formule): enakokraki trikotnik z osnovnico a, krakoma b in vrhom (x, h), h > 0, ima vrh nad sredino osnovnice
in višino h = √(b² − (a/2)²); O = ah/2 in V = O · v.
trditev: MAT-OS-9/prizma#enakokraki-formule
besedilo: »$h = \sqrt{b^2 - \left(\dfrac{a}{2}\right)^2}$, $O = \dfrac{a \cdot h}{2}$, $V = O \cdot v$« -/
theorem enakokraki_formule (a b h x v : ℝ) (ha : 0 < a) (hh : 0 < h) (hv : 0 ≤ v)
    (h₁ : dolz ((x, h) - (0, 0)) = b) (h₂ : dolz ((x, h) - (a, 0)) = b) :
    x = a / 2 ∧ h = √(b ^ 2 - (a / 2) ^ 2) ∧ Pl (lik ![(0, 0), (a, 0), (x, h)]) = a * h / 2 ∧
    Vol (prizma (lik ![(0, 0), (a, 0), (x, h)]) 0 v) = Pl (lik ![(0, 0), (a, 0), (x, h)]) * v := by
  have e₁ : (x - 0) ^ 2 + (h - 0) ^ 2 = b ^ 2 := by rw [← h₁, dolz, Real.sq_sqrt (by positivity)]; rfl
  have e₂ : (x - a) ^ 2 + (h - 0) ^ 2 = b ^ 2 := by rw [← h₂, dolz, Real.sq_sqrt (by positivity)]; rfl
  have hx : x = a / 2 := by
    have : a * (2 * x - a) = 0 := by linarith
    rcases mul_eq_zero.1 this with k | k <;> linarith
  refine ⟨hx, ?_, pl_trikotnika a x h ha.le hh, V_formula _ 0 v hv⟩
  rw [← hx, ← e₁, show (x - 0) ^ 2 + (h - 0) ^ 2 - x ^ 2 = h ^ 2 by ring, Real.sqrt_sq hh.le]
/-- Predpostavke trditve `enakokraki_formule` se dajo izpolniti (lopa: 6, 5, 5, vrh (3, 4)). -/
example := enakokraki_formule 6 5 4 3 8 (by norm_num) (by norm_num) (by norm_num)
  (dolz_eq (by norm_num) (by norm_num)) (dolz_eq (by norm_num) (by norm_num))

/-- Primer 3, korak 2: višina zatrepa h > 0 s h² + 3² = 5² je natanko h = 4; h = √(5² − 3²) = √16 = 4,
pri čemer je 3 = 6/2.
trditev: MAT-OS-9/prizma#primer3-visina
besedilo: »$h = \sqrt{5^2 - 3^2} = \sqrt{16} = 4\,\text{m}$« -/
theorem primer3_visina (h : ℝ) (hh : 0 < h) :
    (6:ℝ) / 2 = 3 ∧ (h ^ 2 + 3 ^ 2 = 5 ^ 2 ↔ h = 4) ∧ √((5:ℝ) ^ 2 - 3 ^ 2) = √16 ∧ √(16:ℝ) = 4 := by
  refine ⟨by norm_num, ⟨fun e => by nlinarith [sq_nonneg (h - 4)], by rintro rfl; norm_num⟩, by norm_num,
    ?_⟩
  rw [show (16:ℝ) = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
/-- Predpostavka trditve `primer3_visina` se da izpolniti (h = 4). -/
example := primer3_visina 4 (by norm_num)

/-- Primer 3, korak 3: zatrep (trikotnik z osnovnico 6, krakoma 5 in višino 4) ima ploščino 6 · 4 / 2 = 12.
trditev: MAT-OS-9/prizma#primer3-zatrep
besedilo: »**Ploščina zatrepa:** $O = \dfrac{6 \cdot 4}{2} = 12\,\text{m}^2$.« -/
theorem primer3_zatrep : dolz (((3:ℝ), (4:ℝ)) - (0, 0)) = 5 ∧ dolz (((3:ℝ), (4:ℝ)) - (6, 0)) = 5 ∧
    Pl (lik ![(0, 0), (6, 0), (3, 4)]) = 6 * 4 / 2 ∧ (6:ℝ) * 4 / 2 = 12 :=
  ⟨dolz_eq (by norm_num) (by norm_num), dolz_eq (by norm_num) (by norm_num), pl_trikotnika 6 3 4 (by norm_num) (by norm_num),
    by norm_num⟩

/-- Primer 3, korak 4: prostornina lope je 12 · 8 = 96.
trditev: MAT-OS-9/prizma#primer3-v
besedilo: »**Prostornina:** $V = O \cdot v = 12 \cdot 8 = 96\,\text{m}^3$.« -/
theorem primer3_V : Vol (prizma (lik ![(0, 0), (6, 0), (3, 4)]) 0 8) = Pl (lik ![(0, 0), (6, 0), (3, 4)]) * 8 ∧
    Vol (prizma (lik ![(0, 0), (6, 0), (3, 4)]) 0 8) = 12 * 8 ∧ (12:ℝ) * 8 = 96 := by
  have h := V_formula ![(0, 0), (6, 0), (3, 4)] 0 8 (by norm_num)
  exact ⟨h, by rw [h, primer3_zatrep.2.2.1]; norm_num, by norm_num⟩

/-- Primer 3, koraki 3–5 in premisli: O = 6·4/2 = 12, V = 12·8 = 96 m³; streha 2·5·8 = 80, zatrepa
2·12 = 24, skupaj 80 + 24 = 104 m².
trditev: MAT-OS-9/prizma#primer3
besedilo: »Streha: $2 \cdot 5 \cdot 8 = 80\,\text{m}^2$. Zatrepa: $2 \cdot 12 = 24\,\text{m}^2$. Skupaj $80 + 24 = 104\,\text{m}^2$. V lopi je $96\,\text{m}^3$ zraka.« -/
theorem primer3 :
    (6:ℝ) * 4 / 2 = 12 ∧ (12:ℝ) * 8 = 96 ∧ (2:ℝ) * 5 * 8 = 80 ∧ (2:ℝ) * 12 = 24 ∧ (80:ℝ) + 24 = 104 := by
  norm_num

/-! ## Pogoste napake in Povzetek -/

/-- Pogoste napake (prva): plast nagnjene prizme je premaknjena plast pokončne, prostornina je v obeh primerih O · v. Stranski
rob nagnjene prizme (v, v·w) je daljši od v, zato da O · rob preveč (O > 0).
trditev: MAT-OS-9/prizma#posevni-rob
besedilo: »Plasti se pri nagibu le premaknejo, zato prostornina ostane enaka. V $V = O \cdot v$ vedno vstavi višino, to je razdaljo med osnovnima ploskvama, ne dolžine poševnega roba.« -/
theorem posevni_rob (B : Set (ℝ × ℝ)) (hB : MeasurableSet B) (hO : 0 < Pl B) (w : ℝ × ℝ) (hw : w ≠ 0) (v : ℝ) (hv : 0 < v) :
    (∀ z ∈ Icc 0 v, {p | (z, p) ∈ prizma B w v} = (fun p => p + z • w) '' {p | (z, p) ∈ prizma B 0 v}) ∧
    Vol (prizma B w v) = Vol (prizma B 0 v) ∧ Vol (prizma B w v) = Pl B * v ∧
    v < √(sk (v, v • w) (v, v • w)) ∧ Vol (prizma B w v) < Pl B * √(sk (v, v • w) (v, v • w)) := by
  have h1 := vol_prizme B hB w hv.le
  have h2 := vol_prizme B hB 0 hv.le
  have hw2 : 0 < w.1 ^ 2 + w.2 ^ 2 := by
    by_contra k
    have a1 : w.1 = 0 := by nlinarith [sq_nonneg w.1, sq_nonneg w.2]
    have a2 : w.2 = 0 := by nlinarith [sq_nonneg w.1, sq_nonneg w.2]
    exact hw (Prod.ext a1 a2)
  have hs : v < √(sk (v, v • w) (v, v • w)) := by
    rw [Real.lt_sqrt hv.le]
    simp only [sk, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    nlinarith [mul_pos (pow_pos hv 2) hw2]
  refine ⟨fun z hz => ?_, by rw [h1, h2], h1, hs, by rw [h1]; exact mul_lt_mul_of_pos_left hs hO⟩
  ext p
  simp only [prizma, mem_ofPred_eq, mem_image, hz, true_and, smul_zero, sub_zero]
  exact ⟨fun h => ⟨_, h, sub_add_cancel _ _⟩, by rintro ⟨q, hq, rfl⟩; simpa using hq⟩
/-- Predpostavke trditve `posevni_rob` se dajo izpolniti (trikotnik 6, 8, 10, nagib (1, 0)). -/
example := posevni_rob (lik ![(0, 0), (6, 0), (0, 8)]) (lik_merljiv _) (by rw [p2.1]; norm_num) (1, 0) (by simp) 12 (by norm_num)

/-- Pogoste napake (zadnja): vsak trikotnik z osnovnico a in višino h ima ploščino ah/2; brez deljenja z 2 je dvakrat preveč.
trditev: MAT-OS-9/prizma#deli-z-dva
besedilo: »Pri trikotni osnovni ploskvi ne pozabi deliti z $2$: $O = \dfrac{a \cdot h}{2}$.« -/
theorem deli_z_dva (a t h : ℝ) (ha : 0 < a) (hh : 0 < h) :
    Pl (lik ![(0, 0), (a, 0), (t, h)]) = a * h / 2 ∧ a * h = 2 * Pl (lik ![(0, 0), (a, 0), (t, h)]) ∧
    Pl (lik ![(0, 0), (a, 0), (t, h)]) ≠ a * h := by
  have h1 := pl_trikotnika a t h ha.le hh
  have := mul_pos ha hh
  exact ⟨h1, by rw [h1]; ring, by rw [h1]; linarith⟩
/-- Predpostavke trditve `deli_z_dva` se dajo izpolniti. -/
example := deli_z_dva 6 3 4 (by norm_num) (by norm_num)

/-- Povzetek: plašč pokončne prizme je o · v, površina 2O + pl.
trditev: MAT-OS-9/prizma#povzetek-pl-p
besedilo: »Plašč: $\mathrm{pl} = o \cdot v$. Površina: $P = 2O + \mathrm{pl}$.« -/
theorem povzetek_pl_P {n : ℕ} [NeZero n] (A : Fin n → ℝ × ℝ) (v : ℝ) (hv : 0 ≤ v) :
    plPrizme A v = obseg A * v ∧ povPrizme A v = 2 * Pl (lik A) + plPrizme A v :=
  ⟨(pl_formula A v hv).2, P_formula A v hv⟩
/-- Predpostavka trditve `povzetek_pl_P` se da izpolniti. -/
example := povzetek_pl_P (prav 5 3) 4 (by norm_num)

/-- Povzetek: V = O · v velja za vsak nagib w, tudi za poševno prizmo.
trditev: MAT-OS-9/prizma#povzetek-v
besedilo: »Prostornina: $V = O \cdot v$ (velja tudi za poševno prizmo).« -/
theorem povzetek_V (B : Set (ℝ × ℝ)) (hB : MeasurableSet B) (v : ℝ) (hv : 0 ≤ v) (w : ℝ × ℝ) :
    Vol (prizma B w v) = Pl B * v := vol_prizme B hB w hv
/-- Predpostavki trditve `povzetek_V` se dasta izpolniti (poševna prizma nad pravokotnikom 5 × 3). -/
example := povzetek_V (lik (prav 5 3)) (lik_merljiv _) 4 (by norm_num) (1, 2)

/-! ## Drugače -/

/-- Škatla z zatrepom 3, 4, 5 in dolžino 10: vse količine.
pomozno -/
theorem skatla : Pl (lik ![(0, 0), (4, 0), (0, 3)]) = 6 ∧ obseg ![(0, 0), (4, 0), (0, 3)] = 12 ∧
    plPrizme ![(0, 0), (4, 0), (0, 3)] 10 = 120 ∧ povPrizme ![(0, 0), (4, 0), (0, 3)] 10 = 132 ∧
    Vol (prizma (lik ![(0, 0), (4, 0), (0, 3)]) 0 10) = 60 := by
  have h := trikotna 4 0 3 5 3 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨by rw [h.1]; norm_num, by rw [h.2.1]; norm_num, by rw [h.2.2.1]; norm_num, by rw [h.2.2.2.1]; norm_num,
    by rw [h.2.2.2.2]; norm_num⟩

/-- Kot zgodba: zatrep ima ploščino 6 in 6 · 10 = 60 ni plašč; trakovi 3 × 10, 4 × 10, 5 × 10 imajo skupaj
30 + 40 + 50 = 120 = 2 · 60, to je obseg 12 krat dolžina 10.
trditev: MAT-OS-9/prizma#zgodba-plasc
besedilo: »Trikotnik ima ploščino $\dfrac{3 \cdot 4}{2} = 6\,\text{dm}^2$, torej $6 \cdot 10 = 60$. Ko pa izreže trakove za stranice, vidi, da so trije: $3 \times 10$, $4 \times 10$ in $5 \times 10$. Skupaj imajo $30 + 40 + 50 = 120\,\text{dm}^2$, dvakrat toliko, kot je mislila. Trakovi so široki toliko kot stranice trikotnika, ne toliko kot njegova ploščina. Zato je plašč obseg krat dolžina: $12 \cdot 10 = 120\,\text{dm}^2$.« -/
theorem zgodba_plasc : Pl (lik ![(0, 0), (4, 0), (0, 3)]) = 3 * 4 / 2 ∧ (3:ℝ) * 4 / 2 = 6 ∧ (6:ℝ) * 10 = 60 ∧
    plPrizme ![(0, 0), (4, 0), (0, 3)] 10 = 3 * 10 + 4 * 10 + 5 * 10 ∧ (3:ℝ) * 10 + 4 * 10 + 5 * 10 = 30 + 40 + 50 ∧
    (30:ℝ) + 40 + 50 = 120 ∧ (120:ℝ) = 2 * 60 ∧
    plPrizme ![(0, 0), (4, 0), (0, 3)] 10 = obseg ![(0, 0), (4, 0), (0, 3)] * 10 ∧
    obseg ![(0, 0), (4, 0), (0, 3)] * 10 = 12 * 10 ∧ (12:ℝ) * 10 = 120 := by
  rw [skatla.1, skatla.2.1, skatla.2.2.1]; norm_num

/-- Kot zgodba: 3 · 4 / 2 = 6, 6·10 = 60 (prostornina, ne karton), trakovi 30 + 40 + 50 = 120 = 2·60,
o = 3 + 4 + 5 = 12, pl = 12·10 = 120, P = 2·6 + 120 = 132; trikotnik je pravokoten (3² + 4² = 5²).
trditev: MAT-OS-9/prizma#zgodba
besedilo: »Doda še oba trikotnika in ima $P = 2 \cdot 6 + 120 = 132\,\text{dm}^2$ kartona.« -/
theorem zgodba :
    (3:ℝ) * 4 / 2 = 6 ∧ (6:ℝ) * 10 = 60 ∧ (3:ℝ) * 10 = 30 ∧ (4:ℝ) * 10 = 40 ∧ (5:ℝ) * 10 = 50 ∧
    (30:ℝ) + 40 + 50 = 120 ∧ (120:ℝ) = 2 * 60 ∧ (3:ℝ) + 4 + 5 = 12 ∧ (12:ℝ) * 10 = 120 ∧
    (2:ℝ) * 6 + 120 = 132 ∧ (3:ℝ) ^ 2 + 4 ^ 2 = 5 ^ 2 := by norm_num

/-- Korak za korakom: enakokraki trapez z osnovnicama 10 in 4 (oglišči zgornje sta (x, h) in (x + 4, h), h > 0) in krakoma 5
ima natanko eno možno višino h = 4; pri tem je x = (10 − 4)/2 = 3 in h = √(5² − 3²).
trditev: MAT-OS-9/prizma#trapez-visina
besedilo: »osnovna ploskev je enakokraki trapez z vzporednima stranicama $10\,\text{cm}$ in $4\,\text{cm}$ ter krakoma $5\,\text{cm}$, višina prizme je $10\,\text{cm}$. Višina trapeza je $4\,\text{cm}$, ker je $\dfrac{10 - 4}{2} = 3$ in $\sqrt{5^2 - 3^2} = 4$.« -/
theorem trapez_visina (x h : ℝ) (hh : 0 < h) :
    (dolz ((x, h) - (0, 0)) = 5 ∧ dolz ((x + 4, h) - (10, 0)) = 5 ↔ x = 3 ∧ h = 4) ∧
    ((10:ℝ) - 4) / 2 = 3 ∧ √((5:ℝ) ^ 2 - 3 ^ 2) = 4 := by
  refine ⟨⟨fun ⟨h₁, h₂⟩ => ?_, ?_⟩, by norm_num, ?_⟩
  · have e₁ : (x - 0) ^ 2 + (h - 0) ^ 2 = 5 ^ 2 := by rw [← h₁, dolz, Real.sq_sqrt (by positivity)]; rfl
    have e₂ : (x + 4 - 10) ^ 2 + (h - 0) ^ 2 = 5 ^ 2 := by rw [← h₂, dolz, Real.sq_sqrt (by positivity)]; rfl
    have hx : x = 3 := by linarith
    subst hx
    exact ⟨rfl, by nlinarith⟩
  · rintro ⟨rfl, rfl⟩
    exact ⟨dolz_eq (by norm_num) (by norm_num), dolz_eq (by norm_num) (by norm_num)⟩
  · rw [show (5:ℝ) ^ 2 - 3 ^ 2 = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
/-- Predpostavka trditve `trapez_visina` se da izpolniti (h = 4). -/
example := (trapez_visina 3 4 (by norm_num)).1.2 ⟨rfl, rfl⟩

/-- Oglišča trapeza iz recepta: osnovnici 10 in 4, kraka 5, višina 4. -/
noncomputable def trap : Fin 4 → ℝ × ℝ := ![(0, 0), (10, 0), (3 + 4, 4), (3, 4)]

/-- Prizma nad trapezom z višino 10: vse količine.
pomozno -/
theorem recept : Pl (lik trap) = 28 ∧ obseg trap = 24 ∧ plPrizme trap 10 = 240 ∧ povPrizme trap 10 = 296 ∧
    Vol (prizma (lik trap) 0 10) = 280 := by
  have h := trapezna 10 4 3 4 5 5 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num)
  unfold trap
  exact ⟨by rw [h.1]; norm_num, by rw [h.2.1]; norm_num, by rw [h.2.2.1]; norm_num, by rw [h.2.2.2.1]; norm_num,
    by rw [h.2.2.2.2]; norm_num⟩

/-- Recept, vrstica 1: ploščina trapeza (10 + 4) · 4 / 2 = 28.
trditev: MAT-OS-9/prizma#recept-1
besedilo: »| 1 | Ploščina trapeza | $O = \dfrac{(10 + 4) \cdot 4}{2}$ | $28\,\text{cm}^2$ |« -/
theorem recept_1 : Pl (lik trap) = (10 + 4) * 4 / 2 ∧ ((10:ℝ) + 4) * 4 / 2 = 28 := ⟨by rw [recept.1]; norm_num, by norm_num⟩

/-- Recept, vrstica 2: obseg trapeza 10 + 4 + 5 + 5 = 24.
trditev: MAT-OS-9/prizma#recept-2
besedilo: »| 2 | Obseg trapeza | $o = 10 + 4 + 5 + 5$ | $24\,\text{cm}$ |« -/
theorem recept_2 : obseg trap = 10 + 4 + 5 + 5 ∧ (10:ℝ) + 4 + 5 + 5 = 24 := ⟨by rw [recept.2.1]; norm_num, by norm_num⟩

/-- Recept, vrstica 3: plašč 24 · 10 = 240.
trditev: MAT-OS-9/prizma#recept-3
besedilo: »| 3 | Plašč | $\mathrm{pl} = 24 \cdot 10$ | $240\,\text{cm}^2$ |« -/
theorem recept_3 : plPrizme trap 10 = 24 * 10 ∧ (24:ℝ) * 10 = 240 := ⟨by rw [recept.2.2.1]; norm_num, by norm_num⟩

/-- Recept, vrstica 4: površina 2 · 28 + 240 = 296.
trditev: MAT-OS-9/prizma#recept-4
besedilo: »| 4 | Površina | $P = 2 \cdot 28 + 240$ | $296\,\text{cm}^2$ |« -/
theorem recept_4 : povPrizme trap 10 = 2 * 28 + 240 ∧ (2:ℝ) * 28 + 240 = 296 := ⟨by rw [recept.2.2.2.1]; norm_num, by norm_num⟩

/-- Recept, vrstica 5: prostornina 28 · 10 = 280.
trditev: MAT-OS-9/prizma#recept-5
besedilo: »| 5 | Prostornina | $V = 28 \cdot 10$ | $280\,\text{cm}^3$ |« -/
theorem recept_5 : Vol (prizma (lik trap) 0 10) = 28 * 10 ∧ (28:ℝ) * 10 = 280 := ⟨by rw [recept.2.2.2.2]; norm_num, by norm_num⟩

/-- Korak za korakom: trapez 10, 4, kraka 5: (10 − 4)/2 = 3, √(5² − 3²) = 4; O = (10 + 4)·4/2 = 28,
o = 10 + 4 + 5 + 5 = 24, pl = 24·10 = 240, P = 2·28 + 240 = 296, V = 28·10 = 280.
trditev: MAT-OS-9/prizma#trapez
besedilo: »| 1 | Ploščina trapeza | $O = \dfrac{(10 + 4) \cdot 4}{2}$ | $28\,\text{cm}^2$ | | 2 | Obseg trapeza | $o = 10 + 4 + 5 + 5$ | $24\,\text{cm}$ | | 3 | Plašč | $\mathrm{pl} = 24 \cdot 10$ | $240\,\text{cm}^2$ | | 4 | Površina | $P = 2 \cdot 28 + 240$ | $296\,\text{cm}^2$ | | 5 | Prostornina | $V = 28 \cdot 10$ | $280\,\text{cm}^3$ |« -/
theorem trapez :
    ((10:ℝ) - 4) / 2 = 3 ∧ √((5:ℝ) ^ 2 - 3 ^ 2) = 4 ∧ ((10:ℝ) + 4) * 4 / 2 = 28 ∧
    (10:ℝ) + 4 + 5 + 5 = 24 ∧ (24:ℝ) * 10 = 240 ∧ (2:ℝ) * 28 + 240 = 296 ∧ (28:ℝ) * 10 = 280 := by
  refine ⟨by norm_num, ?_, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩
  rw [show (5:ℝ) ^ 2 - 3 ^ 2 = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-! ## Preveri se -/

/-- Preveri se (2): V_A = 4·3·10 = 12·10 = 120, V_B = 12·8 = 96 (ne 12·13 = 156), V_C = 6·5/2·7 = 15·7 = 105
(ne 6·5·7 = 210); vrstni red B < C < A.
trditev: MAT-OS-9/prizma#preveri2
besedilo: »$V_A = 12 \cdot 10 = 120\,\text{cm}^3$, $V_B = 12 \cdot 8 = 96\,\text{cm}^3$, $V_C = 15 \cdot 7 = 105\,\text{cm}^3$. Torej B, C, A.« -/
theorem preveri2 :
    (4:ℝ) * 3 = 12 ∧ (12:ℝ) * 10 = 120 ∧ (12:ℝ) * 8 = 96 ∧ (12:ℝ) * 13 = 156 ∧ (6:ℝ) * 5 / 2 = 15 ∧
    (15:ℝ) * 7 = 105 ∧ (6:ℝ) * 5 * 7 = 210 ∧ (96:ℝ) < 105 ∧ (105:ℝ) < 120 := by norm_num

/-- Preveri se (2), telo B: prizma nad pravokotnikom 4 × 3 z višino 8 ima pri vsakem nagibu prostornino 96, tudi če je stranski
rob (8, 8w) dolg 13; 12 · 13 = 156 je napačno.
trditev: MAT-OS-9/prizma#preveri2-b
besedilo: »Pri B si množil s stranskim robom $13\,\text{cm}$ ($12 \cdot 13 = 156$). Prostornina je odvisna od višine, ne od poševnega roba.« -/
theorem preveri2_B (w : ℝ × ℝ) : Vol (prizma (lik (prav 4 3)) w 8) = 96 ∧ (12:ℝ) * 13 = 156 ∧
    Vol (prizma (lik (prav 4 3)) w 8) ≠ 12 * 13 ∧ ∃ u : ℝ × ℝ, √(sk (8, (8:ℝ) • u) (8, (8:ℝ) • u)) = 13 := by
  have h : Vol (prizma (lik (prav 4 3)) w 8) = 96 := by
    rw [V_formula _ w 8 (by norm_num), (kvader_formule 4 3 8 (by norm_num) (by norm_num) (by norm_num)).1]; norm_num
  refine ⟨h, by norm_num, by rw [h]; norm_num, (√105 / 8, 0), ?_⟩
  have h5 := Real.sq_sqrt (show (0:ℝ) ≤ 105 by norm_num)
  rw [show sk (8, (8:ℝ) • (√105 / 8, (0:ℝ))) (8, (8:ℝ) • (√105 / 8, (0:ℝ))) = 13 ^ 2 by simp [sk]; nlinarith,
    Real.sqrt_sq (by norm_num)]

/-- Preveri se (2), telo C: ploščina pravokotnega trikotnika je polovica produkta katet, zato je prostornina 105 in ne
6 · 5 · 7 = 210.
trditev: MAT-OS-9/prizma#preveri2-c
besedilo: »Pri C si pozabil deliti z $2$ ($6 \cdot 5 \cdot 7 = 210$). Ploščina trikotnika je polovica produkta katet.« -/
theorem preveri2_C : (∀ a b : ℝ, 0 < a → 0 < b → Pl (lik ![(0, 0), (a, 0), (0, b)]) = a * b / 2) ∧
    Vol (prizma (lik ![(0, 0), (6, 0), (0, 5)]) 0 7) = 105 ∧ (6:ℝ) * 5 * 7 = 210 ∧
    Vol (prizma (lik ![(0, 0), (6, 0), (0, 5)]) 0 7) ≠ 6 * 5 * 7 := by
  have h : Vol (prizma (lik ![(0, 0), (6, 0), (0, 5)]) 0 7) = 105 := by
    rw [V_formula _ 0 7 (by norm_num), pl_trikotnika 6 0 5 (by norm_num) (by norm_num)]; norm_num
  exact ⟨fun a b ha hb => pl_trikotnika a 0 b ha.le hb, h, by norm_num, by rw [h]; norm_num⟩

/-- Zgled za `preveri2_C`. -/
example := preveri2_C.1 6 5 (by norm_num) (by norm_num)

/-- Preveri se (3): pri podvojeni višini in isti osnovni ploskvi se prostornina podvoji: O·(2v) = 2(O·v); to
ni O·v (za O·v ≠ 0) in ne 4·O·v; 4-krat bi bila večja, če bi podvojili obe stranici osnovne ploskve.
trditev: MAT-OS-9/prizma#preveri3
besedilo: »Če se $v$ podvoji, $O$ pa ostane, se podvoji tudi $V$.« -/
theorem preveri3 (O v a b : ℝ) (h : O * v ≠ 0) :
    O * (2 * v) = 2 * (O * v) ∧ O * (2 * v) ≠ O * v ∧ O * (2 * v) ≠ 4 * (O * v) ∧
    (2 * a) * (2 * b) * v = 4 * (a * b * v) := by
  refine ⟨by ring, fun e => h (by linarith), fun e => h (by linarith), by ring⟩
/-- Predpostavka trditve `preveri3` se da izpolniti (O = v = 1). -/
example := preveri3 12 5 4 3 (by norm_num)

/-- Preveri se (4): V = (4·3)·5 = 60; napačni: O = 12, površina 2(12 + 20 + 15) = 94, polovica 47 =
12 + 20 + 15 (4·3, 4·5, 3·5).
trditev: MAT-OS-9/prizma#preveri4
besedilo: »$V = O \cdot v = (4 \cdot 3) \cdot 5 = 60\,\text{cm}^3$« -/
theorem preveri4 :
    (4:ℝ) * 3 * 5 = 60 ∧ (4:ℝ) * 3 = 12 ∧ (4:ℝ) * 5 = 20 ∧ (3:ℝ) * 5 = 15 ∧ (12:ℝ) + 20 + 15 = 47 ∧
    (2:ℝ) * 47 = 94 := by norm_num

/-- Preveri se (4): 47 = 12 + 20 + 15 je vsota ploščin treh različnih ploskev (4 × 3, 4 × 5, 3 × 5), polovica površine 94;
prostornina je 60.
trditev: MAT-OS-9/prizma#preveri4-47
besedilo: »$47 = 12 + 20 + 15$ je vsota ploščin treh različnih ploskev, torej polovica površine. Prostornina ni vsota ploščin.« -/
theorem preveri4_47 : Pl (lik (prav 4 3)) = 12 ∧ parPl (0, ((4:ℝ), (0:ℝ))) (5, 0) = 20 ∧
    parPl (0, ((0:ℝ), (3:ℝ))) (5, 0) = 15 ∧ (47:ℝ) = 12 + 20 + 15 ∧ 47 = povPrizme (prav 4 3) 5 / 2 ∧
    Vol (prizma (lik (prav 4 3)) 0 5) = 60 ∧ Vol (prizma (lik (prav 4 3)) 0 5) ≠ 47 := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := kvader_formule 4 3 5 (by norm_num) (by norm_num) (by norm_num)
  have h6 : Vol (prizma (lik (prav 4 3)) 0 5) = 60 := by rw [h5, h1]; norm_num
  refine ⟨by rw [h1]; norm_num, ?_, ?_, by norm_num, by rw [h4, h3, h2, h1]; norm_num, h6, by rw [h6]; norm_num⟩
  · rw [(stranska _ (by norm_num)).2, dolz_eq (d := 4) (by norm_num) (by norm_num)]; norm_num
  · rw [(stranska _ (by norm_num)).2, dolz_eq (d := 3) (by norm_num) (by norm_num)]; norm_num

/-- Preveri se (5): enakostranični trikotnik s stranico 5: o = 3·5 = 15, pl = 15·10 = 150; napačni: ena
ploskev 5·10 = 50, štiri ploskve 4·5·10 = 200.
trditev: MAT-OS-9/prizma#preveri5
besedilo: »Obseg osnovne ploskve je $3 \cdot 5 = 15\,\text{cm}$, zato $\mathrm{pl} = o \cdot v = 15 \cdot 10 = 150\,\text{cm}^2$.« -/
theorem preveri5 :
    (3:ℝ) * 5 = 15 ∧ (15:ℝ) * 10 = 150 ∧ (5:ℝ) * 10 = 50 ∧ (4:ℝ) * 5 * 10 = 200 := by norm_num

end Evklid.Lekcije.MAT_OS_9.Prizma
