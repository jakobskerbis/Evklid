/-
Obrazci generatorjev nalog, enajsti sveženj (server/practice/generators/*.js, polje `formula`, ki ga učenec vidi pod
»Pokaži formulo«); nadaljevanje Obrazci10.lean. Tu: obseg kroga, krožni lok in izsek, ploščina kroga, prostornine
stožca, piramide, (poševne) prizme, valja, krogle, polkrogle in vrtenin, površine teles z mrežo, podobna telesa,
normalna porazdelitev, Bayesov obrazec, permutacije s ponavljanjem. Dogovori zapisa so v Obrazci.lean (koti v
radianih: 180° = π, 360° = 2π; kot α v stopinjah je α·π/180 radianov).

Zapis v docstringu (bere ga scripts/lean-popis.mjs): `obrazec: »<dobesedni niz iz polja formula>«`; vrstica
`pogoj: »…«` pomeni, da izrek velja le s pogojem, ki ga obrazec ne zapiše.
Modeli (dopolnijo »Ni v Leanu (lasten model)« iz Obrazci8.lean):
* Ravnina je ℂ (x = Re, y = Im), ploščina lika je Lebesguova mera (`volume`). Krožnica s središčem c in polmerom r je
  pot `circleMap c r` (t ↦ c + r·e^{it}); dolžina loka od 0 do θ je ∫₀^θ |γ'(t)| dt. Krožni izsek `izsek r θ` ima
  središče 0, polmer r in središčni kot θ ≤ 2π.
* Telo je množica v ℝ × ℂ (prva koordinata je višina z, druga točka vodoravne ravnine), prostornina je produktna
  mera. `stozec B c h`: stožec ali piramida z osnovno ploskvijo B (pri z = 0) in vrhom nad c v višini h (presek v
  višini z je B, raztegnjena s središčem c s faktorjem 1 − z/h). `prizma B w v`: (poševna) prizma z osnovno ploskvijo
  B in višino v; presek v višini z je B, premaknjena za z·w (pokončna prizma ali valj: w = 0). `vrtenina f a b`: telo,
  ki nastane z vrtenjem lika pod grafom f na [a, b] okoli osi x (prva koordinata je x, druga točka ravnine,
  pravokotne na os).
* Krogla in polkrogla sta v `EuclideanSpace ℝ (Fin 3)`. Površina krogle (in ukrivljenega dela polkrogle) je odvod
  prostornine po polmeru; to je skladno z Mathlibovo mero na enotski sferi z maso 4π (`sfera_mathlib`; tudi ta je
  definirana prek prostornine, zato ni neodvisna preverba).
* Površina telesa je vsota ploščin likov njegove mreže: osnovni krogi, plašč valja (pravokotnik 2πr × v), plašč
  stožca (krožni izsek s polmerom s in lokom 2πr), stranske ploskve piramide (trikotniki, `Triangle.volume`).
* Podobnost s faktorjem k > 0 je x ↦ f(H(x)) + t (H središčni razteg, f linearna izometrija, t premik); površina
  ploskve v prostoru je sorazmerna dvorazsežni Hausdorffovi meri μH[2] (Mathlibova μH[2] ni normirana na ploščino;
  za razmerje površin P₂/P₁ konstanta ne šteje). Površina krogle zgoraj je zato podana z odvodom prostornine.
* Pravilni šestkotnik z robom a razrežemo na šest enakostraničnih trikotnikov z robom a (ploščina je vsota).
* Normalna porazdelitev N(μ, σ²) je `gaussianReal μ v` z v = σ²; Φ je porazdelitvena funkcija N(0, 1);
  verjetnost dogodka je `μ.real`. Pogojna verjetnost P(A | E) je `cond μ E A` (μ[A|E]).
* Permutacije s ponavljanjem: beseda dolžine n je w : Fin n → α; štejemo besede, v katerih se vsaka črka pojavi
  tolikokrat kot v dani besedi w₀ (k₁, k₂, … pojavitev, k₁ + k₂ + … = n).
-/
module

public import Mathlib
public import Evklid.Generatorji.Obrazci8

public section

namespace Evklid.Generatorji.Obrazci11

open Real MeasureTheory Set Metric Pointwise

/-! ## Krog, telesa, vrtenine, podobnost -/

local notation "E3" => EuclideanSpace ℝ (Fin 3)

/-- Dolžina loka krožnice s polmerom r ≥ 0 od kota 0 do kota θ (krožnica circleMap c r, dolžina = ∫₀^θ |γ'|; pri
θ ≥ 0 je to dolžina loka s središčnim kotom θ). -/
theorem dolzina_loka (c : ℂ) (r θ : ℝ) (hr : 0 ≤ r) :
    ∫ t in (0 : ℝ)..θ, ‖deriv (circleMap c r) t‖ = r * θ := by
  simp only [deriv_circleMap, norm_mul, norm_circleMap_zero, Complex.norm_I, mul_one, abs_of_nonneg hr]
  simp [mul_comm]

/-- Krožni izsek s središčem 0, polmerom r in središčnim kotom θ ∈ (0, 2π] (točke z |z| < r, z ≠ 0, arg z ∈ (−π, −π + θ)). -/
def izsek (r θ : ℝ) : Set ℂ := {z | z ≠ 0 ∧ ‖z‖ < r ∧ Complex.arg z ∈ Ioo (-π) (-π + θ)}

theorem ploscina_izseka (r θ : ℝ) (hr : 0 ≤ r) (hθ2 : θ ≤ 2 * π) :
    volume (izsek r θ) = ENNReal.ofReal (r ^ 2 * θ / 2) := by
  have hm : MeasurableSet (izsek r θ) := by
    unfold izsek
    refine (measurableSet_singleton 0).compl.inter ((measurableSet_lt measurable_norm measurable_const).inter
      (Complex.measurable_arg measurableSet_Ioo))
  rw [← lintegral_indicator_one hm, ← Complex.lintegral_comp_polarCoord_symm]
  have key : ∀ p ∈ polarCoord.target, ENNReal.ofReal p.1 • (izsek r θ).indicator 1 (Complex.polarCoord.symm p) =
      (Ioo 0 r ×ˢ Ioo (-π) (-π + θ)).indicator (fun p => ENNReal.ofReal p.1) p := by
    rintro ⟨ρ, t⟩ ⟨hρ, ht⟩
    simp only [mem_Ioi] at hρ
    simp only [mem_Ioo] at ht
    have hz : Complex.polarCoord.symm (ρ, t) = ρ * Complex.exp (t * Complex.I) := by
      simp [Complex.polarCoord_symm_apply, Complex.exp_mul_I]
    have hn : ‖Complex.polarCoord.symm (ρ, t)‖ = ρ := by rw [hz]; simp [abs_of_pos hρ]
    have ha : Complex.arg (Complex.polarCoord.symm (ρ, t)) = t := by
      rw [hz, Complex.arg_real_mul _ hρ, Complex.arg_exp_mul_I, toIocMod_eq_self]; constructor <;> linarith
    have h0 : Complex.polarCoord.symm (ρ, t) ≠ 0 := by
      intro h; rw [h, norm_zero] at hn; linarith
    by_cases hin : (ρ, t) ∈ Ioo 0 r ×ˢ Ioo (-π) (-π + θ)
    · rw [indicator_of_mem hin, indicator_of_mem]; · simp
      simp only [mem_prod, mem_Ioo] at hin
      exact ⟨h0, by rw [hn]; exact hin.1.2, by rw [ha]; exact hin.2⟩
    · rw [indicator_of_notMem hin, indicator_of_notMem]; · simp
      rintro ⟨_, h1, h2⟩
      rw [hn] at h1; rw [ha] at h2
      exact hin ⟨⟨hρ, h1⟩, h2⟩
  rw [setLIntegral_congr_fun polarCoord.open_target.measurableSet key]
  have hA : MeasurableSet (Ioo 0 r ×ˢ Ioo (-π) (-π + θ)) := measurableSet_Ioo.prod measurableSet_Ioo
  have hsub : Ioo 0 r ×ˢ Ioo (-π) (-π + θ) ⊆ polarCoord.target := by
    rintro ⟨ρ, t⟩ ⟨h1, h2⟩
    exact ⟨h1.1, h2.1, by linarith [h2.2]⟩
  rw [lintegral_indicator hA, Measure.restrict_restrict hA, inter_eq_left.2 hsub, Measure.volume_eq_prod,
    ← Measure.prod_restrict]
  rw [show (fun a : ℝ × ℝ => ENNReal.ofReal a.1) = fun a => ENNReal.ofReal a.1 * (fun _ : ℝ => (1 : ENNReal)) a.2 by
    funext a; simp]
  rw [lintegral_prod_mul ENNReal.measurable_ofReal.aemeasurable aemeasurable_const]
  rw [← ofReal_integral_eq_lintegral_ofReal]
  · have hi : ∫ x in Ioo 0 r, x = r ^ 2 / 2 := by
      rw [← integral_Ioc_eq_integral_Ioo, ← intervalIntegral.integral_of_le hr, integral_id]; ring
    simp only [lintegral_const, Measure.restrict_apply MeasurableSet.univ, univ_inter, Real.volume_Ioo, one_mul, hi]
    rw [← ENNReal.ofReal_mul (by positivity)]; congr 1; ring
  · exact (continuous_id.integrableOn_Icc (a := 0) (b := r)).mono_set Ioo_subset_Icc_self
  · exact (ae_restrict_iff' measurableSet_Ioo).2 (Filter.Eventually.of_forall fun x hx => hx.1.le)

/-- Stožec (piramida) z osnovno ploskvijo B v ravnini ℂ (višina 0), vrhom nad točko c na višini h: točke na daljicah od
točk osnovne ploskve do vrha; v višini z je presek homotetična slika B s središčem c in faktorjem 1 − z/h. -/
def stozec (B : Set ℂ) (c : ℂ) (h : ℝ) : Set (ℝ × ℂ) :=
  {q | 0 ≤ q.1 ∧ q.1 < h ∧ ∃ b ∈ B, q.2 = (1 - q.1 / h) • (b - c) + c}

private lemma integral_kvadrat (h : ℝ) (hh : 0 < h) : ∫ z in (0 : ℝ)..h, (1 - z / h) ^ 2 = h / 3 := by
  have hd : ∀ z ∈ uIcc 0 h, HasDerivAt (fun z => -(h / 3) * (1 - z / h) ^ 3) ((1 - z / h) ^ 2) z := by
    intro z _
    have hh0 : h ≠ 0 := hh.ne'
    have := (((hasDerivAt_id' z).div_const h).const_sub 1).pow 3 |>.const_mul (-(h / 3))
    exact this.congr_deriv (by norm_num; field_simp)
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd]
  · field_simp; ring_nf
  · exact (by fun_prop : Continuous fun z => (1 - z / h) ^ 2).intervalIntegrable _ _

/-- Prostornina stožca/piramide: V = O·v/3 (O = ploščina osnovne ploskve, v = h višina). -/
theorem prostornina_stozca (B : Set ℂ) (hB : MeasurableSet B) (c : ℂ) (h : ℝ) (hh : 0 < h) :
    volume (stozec B c h) = volume B * ENNReal.ofReal (h / 3) := by
  have hrep : stozec B c h = {q : ℝ × ℂ | 0 ≤ q.1 ∧ q.1 < h ∧ (1 - q.1 / h)⁻¹ • (q.2 - c) + c ∈ B} := by
    ext ⟨z, p⟩
    simp only [stozec, mem_ofPred_eq]
    constructor
    · rintro ⟨h0, h1, b, hb, rfl⟩
      refine ⟨h0, h1, ?_⟩
      have ht : (1 - z / h) ≠ 0 := by
        have : z / h < 1 := (div_lt_one hh).2 h1
        linarith
      rwa [add_sub_cancel_right, smul_smul, inv_mul_cancel₀ ht, one_smul, sub_add_cancel]
    · rintro ⟨h0, h1, hb⟩
      refine ⟨h0, h1, _, hb, ?_⟩
      have ht : (1 - z / h) ≠ 0 := by
        have : z / h < 1 := (div_lt_one hh).2 h1
        linarith
      rw [add_sub_cancel_right, smul_smul, mul_inv_cancel₀ ht, one_smul, sub_add_cancel]
  have hK : MeasurableSet (stozec B c h) := by
    rw [hrep]
    refine (measurableSet_le measurable_const measurable_fst).inter
      ((measurableSet_lt measurable_fst measurable_const).inter (hB.preimage (by fun_prop)))
  rw [Measure.volume_eq_prod, Measure.prod_apply hK]
  have hs : ∀ z : ℝ, volume (Prod.mk z ⁻¹' stozec B c h) =
      (Ico 0 h).indicator (fun z => ENNReal.ofReal ((1 - z / h) ^ 2) * volume B) z := by
    intro z
    by_cases hz : z ∈ Ico 0 h
    · rw [indicator_of_mem hz]
      have : Prod.mk z ⁻¹' stozec B c h = AffineMap.homothety c (1 - z / h) '' B := by
        ext p
        simp only [stozec, mem_preimage, mem_ofPred_eq, mem_image, AffineMap.homothety_apply, vsub_eq_sub,
          vadd_eq_add]
        constructor
        · rintro ⟨_, _, b, hb, rfl⟩; exact ⟨b, hb, rfl⟩
        · rintro ⟨b, hb, rfl⟩; exact ⟨hz.1, hz.2, b, hb, rfl⟩
      rw [this, Measure.addHaar_image_homothety, Complex.finrank_real_complex, abs_of_nonneg (sq_nonneg _)]
    · rw [indicator_of_notMem hz]
      have : Prod.mk z ⁻¹' stozec B c h = ∅ := by
        ext p; simp only [stozec, mem_preimage, mem_ofPred_eq, mem_empty_iff_false, iff_false]
        rintro ⟨h0, h1, _⟩; exact hz ⟨h0, h1⟩
      rw [this, measure_empty]
  simp_rw [hs]
  rw [lintegral_indicator measurableSet_Ico, lintegral_mul_const _ (by fun_prop), mul_comm]
  congr 1
  rw [← ofReal_integral_eq_lintegral_ofReal]
  · rw [integral_Ico_eq_integral_Ioo, ← integral_Ioc_eq_integral_Ioo, ← intervalIntegral.integral_of_le hh.le,
      integral_kvadrat h hh]
  · exact (by fun_prop : Continuous fun z : ℝ => (1 - z / h) ^ 2).integrableOn_Icc.mono_set Ico_subset_Icc_self
  · exact Filter.Eventually.of_forall fun z => sq_nonneg _

/-- Poševna prizma (valj) z osnovno ploskvijo B in višino v: v višini z je presek B, premaknjen za z·w (stranski
robovi imajo smer (w, 1)); V = O·v. -/
def prizma (B : Set ℂ) (w : ℂ) (v : ℝ) : Set (ℝ × ℂ) := {q | 0 ≤ q.1 ∧ q.1 ≤ v ∧ q.2 - q.1 • w ∈ B}

/-- Prostornina (poševne) prizme z osnovno ploskvijo B in višino v: V = O·v (vsi vodoravni preseki so
skladni z B, Cavalierijevo načelo).
obrazec: »V = O\,v« -/
theorem prostornina_prizme (B : Set ℂ) (hB : MeasurableSet B) (w : ℂ) (v : ℝ) :
    volume (prizma B w v) = volume B * ENNReal.ofReal v := by
  have hK : MeasurableSet (prizma B w v) :=
    (measurableSet_le measurable_const measurable_fst).inter
      ((measurableSet_le measurable_fst measurable_const).inter (hB.preimage (by fun_prop)))
  rw [Measure.volume_eq_prod, Measure.prod_apply hK]
  have hs : ∀ z : ℝ, volume (Prod.mk z ⁻¹' prizma B w v) = (Icc 0 v).indicator (fun _ => volume B) z := by
    intro z
    by_cases hz : z ∈ Icc 0 v
    · rw [indicator_of_mem hz]
      have : Prod.mk z ⁻¹' prizma B w v = (fun p => p - z • w) ⁻¹' B := by
        ext p; simp [prizma, hz.1, hz.2]
      rw [this, show (fun p : ℂ => p - z • w) = fun p => p + -(z • w) by funext p; ring,
        measure_preimage_add_right]
    · rw [indicator_of_notMem hz]
      have : Prod.mk z ⁻¹' prizma B w v = ∅ := by
        ext p; simp only [prizma, mem_preimage, mem_ofPred_eq, mem_empty_iff_false, iff_false]
        rintro ⟨h0, h1, _⟩; exact hz ⟨h0, h1⟩
      rw [this, measure_empty]
  simp_rw [hs]
  rw [lintegral_indicator measurableSet_Icc, setLIntegral_const, Real.volume_Icc, sub_zero, mul_comm]

/-- Pravokotnik [x₀, x₀ + a] × [y₀, y₀ + b] v ℂ (x = Re, y = Im). -/
def pravokotnik (x₀ y₀ a b : ℝ) : Set ℂ := {z | z.re ∈ Icc x₀ (x₀ + a) ∧ z.im ∈ Icc y₀ (y₀ + b)}

theorem ploscina_pravokotnika (x₀ y₀ a b : ℝ) (ha : 0 ≤ a) :
    volume (pravokotnik x₀ y₀ a b) = ENNReal.ofReal (a * b) := by
  have : pravokotnik x₀ y₀ a b = Complex.measurableEquivRealProd ⁻¹' (Icc x₀ (x₀ + a) ×ˢ Icc y₀ (y₀ + b)) := by
    ext z; simp [pravokotnik, Complex.measurableEquivRealProd]; tauto
  rw [this, Complex.volume_preserving_equiv_real_prod.measure_preimage
    (measurableSet_Icc.prod measurableSet_Icc).nullMeasurableSet, Measure.volume_eq_prod, Measure.prod_prod,
    Real.volume_Icc, Real.volume_Icc, ← ENNReal.ofReal_mul (by linarith)]
  congr 1; ring

/-- Vrtenina: lik med grafom f in osjo x nad [a, b] zavrtimo okoli osi x; točka (x, p), p ∈ ℂ ravnina pravokotno na
os, leži v vrtenini, ko je x ∈ [a, b] in |p| ≤ |f(x)|. -/
def vrtenina (f : ℝ → ℝ) (a b : ℝ) : Set (ℝ × ℂ) := {q | q.1 ∈ Icc a b ∧ ‖q.2‖ ≤ |f q.1|}

private theorem prostornina_vrtenine_zv (f : ℝ → ℝ) (a b : ℝ) (hab : a ≤ b) (hf : Continuous f) :
    volume (vrtenina f a b) = ENNReal.ofReal (π * ∫ x in a..b, f x ^ 2) := by
  have hK : MeasurableSet (vrtenina f a b) :=
    (measurable_fst measurableSet_Icc).inter
      (measurableSet_le measurable_snd.norm (hf.measurable.comp measurable_fst).abs)
  rw [Measure.volume_eq_prod, Measure.prod_apply hK]
  have hs : ∀ x : ℝ, volume (Prod.mk x ⁻¹' vrtenina f a b) =
      (Icc a b).indicator (fun x => ENNReal.ofReal (π * f x ^ 2)) x := by
    intro x
    by_cases hx : x ∈ Icc a b
    · rw [indicator_of_mem hx]
      have : Prod.mk x ⁻¹' vrtenina f a b = Metric.closedBall 0 |f x| := by
        ext p; simp [vrtenina, hx.1, hx.2]
      rw [this, Complex.volume_closedBall, ← ENNReal.ofReal_pow (abs_nonneg _), sq_abs,
        ← ENNReal.ofReal_coe_nnreal, NNReal.coe_real_pi, ← ENNReal.ofReal_mul (sq_nonneg _), mul_comm]
    · rw [indicator_of_notMem hx]
      have : Prod.mk x ⁻¹' vrtenina f a b = ∅ := by
        ext p; simp only [vrtenina, mem_preimage, mem_ofPred_eq, mem_empty_iff_false, iff_false]
        rintro ⟨h0, _⟩; exact hx h0
      rw [this, measure_empty]
  simp_rw [hs]
  rw [lintegral_indicator measurableSet_Icc, ← ofReal_integral_eq_lintegral_ofReal]
  · rw [integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le hab, intervalIntegral.integral_const_mul]
  · exact (by fun_prop : Continuous fun x => π * f x ^ 2).integrableOn_Icc
  · exact Filter.Eventually.of_forall fun x => by positivity

/-- Vrtenina lika med grafoma 0 ≤ f ≤ g nad [a, b] okoli osi x (kolobarji f(x) ≤ |p| ≤ g(x)). -/
def vrtenina_med (f g : ℝ → ℝ) (a b : ℝ) : Set (ℝ × ℂ) := {q | q.1 ∈ Icc a b ∧ f q.1 ≤ ‖q.2‖ ∧ ‖q.2‖ ≤ g q.1}

private theorem prostornina_vrtenine_med_zv (f g : ℝ → ℝ) (a b : ℝ) (hab : a ≤ b) (hf : Continuous f) (hg : Continuous g)
    (h0 : ∀ x ∈ Icc a b, 0 ≤ f x) (hfg : ∀ x ∈ Icc a b, f x ≤ g x) :
    volume (vrtenina_med f g a b) = ENNReal.ofReal (π * ∫ x in a..b, (g x ^ 2 - f x ^ 2)) := by
  have hK : MeasurableSet (vrtenina_med f g a b) :=
    (measurable_fst measurableSet_Icc).inter
      ((measurableSet_le (hf.measurable.comp measurable_fst) measurable_snd.norm).inter
        (measurableSet_le measurable_snd.norm (hg.measurable.comp measurable_fst)))
  rw [Measure.volume_eq_prod, Measure.prod_apply hK]
  have hs : ∀ x : ℝ, volume (Prod.mk x ⁻¹' vrtenina_med f g a b) =
      (Icc a b).indicator (fun x => ENNReal.ofReal (π * (g x ^ 2 - f x ^ 2))) x := by
    intro x
    by_cases hx : x ∈ Icc a b
    · rw [indicator_of_mem hx]
      have : Prod.mk x ⁻¹' vrtenina_med f g a b = Metric.closedBall 0 (g x) \ Metric.ball 0 (f x) := by
        ext p; simp [vrtenina_med, hx.1, hx.2, and_comm]
      have hf0 := h0 x hx
      have hg0 : 0 ≤ g x := le_trans hf0 (hfg x hx)
      rw [this, measure_sdiff (Metric.ball_subset_closedBall.trans (Metric.closedBall_subset_closedBall (hfg x hx)))
        Metric.isOpen_ball.measurableSet.nullMeasurableSet (by rw [Complex.volume_ball]; finiteness),
        Complex.volume_closedBall, Complex.volume_ball, ← ENNReal.ofReal_pow hg0, ← ENNReal.ofReal_pow hf0,
        ← ENNReal.ofReal_coe_nnreal, NNReal.coe_real_pi, ← ENNReal.ofReal_mul (by positivity),
        ← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_sub _ (by positivity)]
      congr 1; ring
    · rw [indicator_of_notMem hx]
      have : Prod.mk x ⁻¹' vrtenina_med f g a b = ∅ := by
        ext p; simp only [vrtenina_med, mem_preimage, mem_ofPred_eq, mem_empty_iff_false, iff_false]
        rintro ⟨h, _⟩; exact hx h
      rw [this, measure_empty]
  simp_rw [hs]
  rw [lintegral_indicator measurableSet_Icc, ← ofReal_integral_eq_lintegral_ofReal]
  · rw [integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le hab, intervalIntegral.integral_const_mul]
  · exact (by fun_prop : Continuous fun x => π * (g x ^ 2 - f x ^ 2)).integrableOn_Icc
  · refine (ae_restrict_iff' measurableSet_Icc).2 (Filter.Eventually.of_forall fun x hx => ?_)
    have := h0 x hx; have := hfg x hx
    have : f x ^ 2 ≤ g x ^ 2 := by nlinarith
    positivity


theorem prostornina_krogle (r : ℝ) (hr : 0 ≤ r) :
    volume (ball (0 : E3) r) = ENNReal.ofReal (4 * π * r ^ 3 / 3) := by
  rw [EuclideanSpace.volume_ball_fin_three, ← ENNReal.ofReal_pow hr, ← ENNReal.ofReal_mul (by positivity)]
  congr 1; ring

/-- Omejitev na [a, b]: x ↦ max a (min x b) je zvezna in leži v [a, b]. -/
private lemma omejitev (a b : ℝ) (hab : a ≤ b) :
    Continuous (fun x : ℝ => max a (min x b)) ∧ ∀ x, max a (min x b) ∈ Icc a b ∧
      (x ∈ Icc a b → max a (min x b) = x) :=
  ⟨continuous_const.max (continuous_id.min continuous_const), fun x =>
    ⟨⟨le_max_left _ _, max_le hab (min_le_right _ _)⟩, fun hx => by rw [min_eq_left hx.2, max_eq_right hx.1]⟩⟩

/-- Prostornina vrtenine, ki nastane z vrtenjem lika pod grafom f na [a, b] okoli osi x:
V = π∫ₐᵇ f²(x) dx (f zvezna na [a, b]; sme menjati predznak: vrtenje lika nad osjo in pod njo da isto telo).
obrazec: »V = \pi \int_a^b f^2(x)\,dx« -/
theorem prostornina_vrtenine (f : ℝ → ℝ) (a b : ℝ) (hab : a ≤ b) (hf : ContinuousOn f (Icc a b)) :
    volume (vrtenina f a b) = ENNReal.ofReal (π * ∫ x in a..b, f x ^ 2) := by
  obtain ⟨hp, hI⟩ := omejitev a b hab
  have hF : Continuous (fun x => f (max a (min x b))) := hf.comp_continuous hp fun x => (hI x).1
  have he : ∀ x ∈ Icc a b, f (max a (min x b)) = f x := fun x hx => by rw [(hI x).2 hx]
  have hs : vrtenina f a b = vrtenina (fun x => f (max a (min x b))) a b := by
    ext q; simp only [vrtenina, mem_ofPred_eq]; exact and_congr_right fun h => by rw [he _ h]
  rw [hs, prostornina_vrtenine_zv _ a b hab hF]
  congr 2
  apply intervalIntegral.integral_congr
  intro x hx; rw [uIcc_of_le hab] at hx; simp only [he x hx]

/-- Prostornina vrtenine lika med grafoma na [a, b] zveznih f in g, 0 ≤ f ≤ g na [a, b] (vrtenje okoli osi x):
V = π∫ₐᵇ (g²(x) − f²(x)) dx.
obrazec: »V = \pi\int_{x_1}^{x_2} \big(g^2(x) - f^2(x)\big)\,dx«
pogoj: »0 \le f(x) \le g(x) \text{ na } [x_1, x_2] \text{ in } f, g \text{ zvezni na } [x_1, x_2]« -/
theorem prostornina_vrtenine_med (f g : ℝ → ℝ) (a b : ℝ) (hab : a ≤ b) (hf : ContinuousOn f (Icc a b))
    (hg : ContinuousOn g (Icc a b)) (h0 : ∀ x ∈ Icc a b, 0 ≤ f x) (hfg : ∀ x ∈ Icc a b, f x ≤ g x) :
    volume (vrtenina_med f g a b) = ENNReal.ofReal (π * ∫ x in a..b, (g x ^ 2 - f x ^ 2)) := by
  obtain ⟨hp, hI⟩ := omejitev a b hab
  have hF : Continuous (fun x => f (max a (min x b))) := hf.comp_continuous hp fun x => (hI x).1
  have hG : Continuous (fun x => g (max a (min x b))) := hg.comp_continuous hp fun x => (hI x).1
  have he : ∀ x ∈ Icc a b, f (max a (min x b)) = f x ∧ g (max a (min x b)) = g x := fun x hx => by
    rw [(hI x).2 hx]; exact ⟨rfl, rfl⟩
  have hs : vrtenina_med f g a b = vrtenina_med (fun x => f (max a (min x b))) (fun x => g (max a (min x b))) a b := by
    ext q; simp only [vrtenina_med, mem_ofPred_eq]
    exact and_congr_right fun h => by rw [(he _ h).1, (he _ h).2]
  rw [hs, prostornina_vrtenine_med_zv _ _ a b hab hF hG (fun x hx => by rw [(he x hx).1]; exact h0 x hx)
    (fun x hx => by rw [(he x hx).1, (he x hx).2]; exact hfg x hx)]
  congr 2
  apply intervalIntegral.integral_congr
  intro x hx; rw [uIcc_of_le hab] at hx; simp only [(he x hx).1, (he x hx).2]


/-- Površina krogle kot odvod prostornine po polmeru: S(r) = V'(r) = 4πr² (r > 0).
obrazec: »P = 4\pi r^2«
obrazec: »S = 4\pi r^2« -/
theorem povrsina_krogle (r : ℝ) (hr : 0 < r) :
    deriv (fun ρ => (volume (ball (0 : E3) ρ)).toReal) r = 4 * π * r ^ 2 := by
  have he : (fun ρ => (volume (ball (0 : E3) ρ)).toReal) =ᶠ[nhds r] fun ρ => 4 * π * ρ ^ 3 / 3 := by
    filter_upwards [lt_mem_nhds hr] with ρ hρ
    rw [prostornina_krogle ρ hρ.le, ENNReal.toReal_ofReal (by positivity)]
  rw [he.deriv_eq]
  have : HasDerivAt (fun ρ : ℝ => 4 * π * ρ ^ 3 / 3) (4 * π * (3 * r ^ 2) / 3) r := by
    simpa using ((hasDerivAt_pow 3 r).const_mul (4 * π)).div_const 3
  rw [this.deriv]; ring

/-- Skladnost z Mathlibom: mera na enotski sferi (`Measure.toSphere`, definirana prek prostornine stožcev) ima
skupno maso 4π. -/
theorem sfera_mathlib : (volume : Measure E3).toSphere univ = ENNReal.ofReal (4 * π) := by
  rw [Measure.toSphere_apply_univ, EuclideanSpace.volume_ball_fin_three]
  simp only [finrank_euclideanSpace, Fintype.card_fin, Nat.cast_ofNat, ENNReal.ofReal_one, one_pow, one_mul]
  rw [show (3 : ENNReal) = ENNReal.ofReal 3 by simp, ← ENNReal.ofReal_mul (by norm_num)]
  congr 1; ring

/-- Polkrogla: točke krogle s polmerom r z nenegativno tretjo koordinato. -/
def polkrogla (r : ℝ) : Set E3 := {x | ‖x‖ < r ∧ 0 ≤ x 2}

/-- Prostornina polkrogle s polmerom r ≥ 0: V = ⅔πr³ (polovica krogle).
obrazec: »V = \dfrac{2}{3}\pi r^3« -/
theorem prostornina_polkrogle (r : ℝ) (hr : 0 ≤ r) :
    volume (polkrogla r) = ENNReal.ofReal (2 * π * r ^ 3 / 3) := by
  set H := polkrogla r
  set H' : Set E3 := {x | ‖x‖ < r ∧ x 2 ≤ 0}
  have hm2 : Measurable (fun x : E3 => x 2) := (EuclideanSpace.proj (𝕜 := ℝ) (2 : Fin 3)).continuous.measurable
  have hH' : MeasurableSet H' := (measurableSet_lt measurable_norm measurable_const).inter
    (measurableSet_le hm2 measurable_const)
  have hneg : H' = (-1 : ℝ) • H := by
    ext x; constructor
    · rintro ⟨h1, h2⟩; refine ⟨-x, ⟨by simpa using h1, by simp; linarith⟩, by simp⟩
    · rintro ⟨y, ⟨h1, h2⟩, rfl⟩; exact ⟨by simpa using h1, by simp; linarith⟩
  have heq : volume H' = volume H := by
    rw [hneg, Measure.addHaar_smul]; simp
  have hu : H ∪ H' = ball 0 r := by
    ext x; simp only [H, H', polkrogla, mem_union, mem_ofPred_eq, mem_ball_zero_iff]
    constructor
    · rintro (⟨h, _⟩ | ⟨h, _⟩) <;> exact h
    · intro h; rcases le_total 0 (x 2) with h2 | h2
      · exact Or.inl ⟨h, h2⟩
      · exact Or.inr ⟨h, h2⟩
  have hi : volume (H ∩ H') = 0 := by
    have hsub : H ∩ H' ⊆ (LinearMap.ker (EuclideanSpace.proj (𝕜 := ℝ) (2 : Fin 3)).toLinearMap : Set E3) := by
      rintro x ⟨⟨_, h1⟩, ⟨_, h2⟩⟩
      simp only [SetLike.mem_coe, LinearMap.mem_ker, ContinuousLinearMap.coe_coe]
      show x 2 = 0
      linarith
    refine measure_mono_null hsub (Measure.addHaar_submodule _ _ ?_)
    intro htop
    have : EuclideanSpace.single (2 : Fin 3) (1 : ℝ) ∈ LinearMap.ker (EuclideanSpace.proj (𝕜 := ℝ) (2 : Fin 3)).toLinearMap := by
      rw [htop]; trivial
    simp at this
  have key := measure_union_add_inter₀ (μ := volume) H hH'.nullMeasurableSet
  rw [hu, hi, add_zero, heq, prostornina_krogle r hr] at key
  have h2 : volume H = ENNReal.ofReal (4 * π * r ^ 3 / 3) / 2 := by
    rw [key, ← two_mul, mul_comm, ENNReal.mul_div_cancel_right (by norm_num) (by norm_num)]
  rw [h2, show (2 : ENNReal) = ENNReal.ofReal 2 by simp, ← ENNReal.ofReal_div_of_pos (by norm_num)]
  congr 1; ring

/-- Plašč stožca s polmerom osnovne ploskve r in stranico s (0 < r ≤ s) razgrnemo v krožni izsek s polmerom s, katerega
lok je obseg osnovne ploskve 2πr (središčni kot θ = 2πr/s); ploščina plašča je πrs.
obrazec: »pl = \pi r s«
obrazec: »S = \pi r l« -/
theorem plasc_stozca (r s : ℝ) (hs : 0 < s) (hrs : r ≤ s) :
    ∫ t in (0 : ℝ)..2 * π * r / s, ‖deriv (circleMap 0 s) t‖ = 2 * π * r ∧
    volume (izsek s (2 * π * r / s)) = ENNReal.ofReal (π * r * s) := by
  refine ⟨by rw [dolzina_loka 0 s _ hs.le]; field_simp, ?_⟩
  rw [ploscina_izseka s _ hs.le ?_]
  · congr 1; field_simp
  · rw [div_le_iff₀ hs]; nlinarith [pi_pos]

/-- Plašč valja s polmerom r in višino v razgrnemo v pravokotnik 2πr × v; ploščina je 2πrv.
obrazec: »S = 2\pi r h« -/
theorem plasc_valja (r v : ℝ) (hr : 0 ≤ r) :
    volume (pravokotnik 0 0 (2 * π * r) v) = ENNReal.ofReal (2 * π * r * v) :=
  ploscina_pravokotnika 0 0 _ v (by positivity)

/-- Ploščina kroga s polmerom r ≥ 0 je πr². -/
theorem ploscina_kroga (c : ℂ) (r : ℝ) (hr : 0 ≤ r) : volume (closedBall c r) = ENNReal.ofReal (π * r ^ 2) := by
  rw [Complex.volume_closedBall, ← ENNReal.ofReal_pow hr, ← ENNReal.ofReal_coe_nnreal, NNReal.coe_real_pi,
    ← ENNReal.ofReal_mul (by positivity), mul_comm]

/-- Podobnost s faktorjem k > 0 v prostoru: x ↦ f(H(x)) + t, H = središčni razteg s središčem c in faktorjem k,
f linearna izometrija (vrtež ali zrcaljenje), t premik. Razdalje se pomnožijo s k (b' = k·b), prostornine s k³,
površine (dvorazsežna Hausdorffova mera μH[2] ploskve, sorazmerna ploščini) s k².
obrazec: »b' = k \cdot b«
obrazec: »\dfrac{P_2}{P_1} = k^2« -/
theorem podobnost (f : E3 ≃ₗᵢ[ℝ] E3) (c t : E3) (k : ℝ) (hk : 0 < k) (K S : Set E3) :
    (∀ x y, dist (f (AffineMap.homothety c k x) + t) (f (AffineMap.homothety c k y) + t) = k * dist x y) ∧
    volume ((fun x => f (AffineMap.homothety c k x) + t) '' K) = ENNReal.ofReal (k ^ 3) * volume K ∧
    μH[2] ((fun x => f (AffineMap.homothety c k x) + t) '' S) = ENNReal.ofReal (k ^ 2) * μH[2] S := by
  have him : ∀ A : Set E3, (fun x => f (AffineMap.homothety c k x) + t) '' A =
      (fun y => y + t) '' (f '' (AffineMap.homothety c k '' A)) := by
    intro A; simp only [image_image]
  refine ⟨fun x y => ?_, ?_, ?_⟩
  · rw [dist_add_right, LinearIsometryEquiv.dist_map, dist_eq_norm, dist_eq_norm]
    simp only [AffineMap.homothety_apply, vsub_eq_sub, vadd_eq_add, add_sub_add_right_eq_sub, ← smul_sub,
      sub_sub_sub_cancel_right, norm_smul, Real.norm_eq_abs, abs_of_pos hk]
  · rw [him, image_add_right, measure_preimage_add_right, LinearIsometryEquiv.image_eq_preimage_symm,
      f.symm.measurePreserving.measure_preimage_emb f.symm.toHomeomorph.measurableEmbedding,
      Measure.addHaar_image_homothety, finrank_euclideanSpace, Fintype.card_fin, abs_of_pos (pow_pos hk 3)]
  · rw [him, show (fun y : E3 => y + t) '' (f '' (AffineMap.homothety c k '' S)) =
        IsometryEquiv.addRight t '' (f '' (AffineMap.homothety c k '' S)) from rfl,
      IsometryEquiv.hausdorffMeasure_image, f.isometry.hausdorffMeasure_image (Or.inl (by norm_num)),
      hausdorffMeasure_homothety_image (by norm_num) c hk.ne']
    rw [ENNReal.smul_def, smul_eq_mul]
    congr 1
    rw [← ENNReal.ofReal_coe_nnreal]; congr 1
    simp [Real.norm_eq_abs, abs_of_pos hk]


/-- Obseg kroga s polmerom r ≥ 0 je dolžina cele krožnice (kot 2π): o = 2πr = πd (d = 2r), r = o/(2π).
obrazec: »o = 2 \pi r«
obrazec: »r = \dfrac{o}{2\pi}«
obrazec: »o = \pi d = 2\pi r« -/
theorem obseg_kroga (c : ℂ) (r : ℝ) (hr : 0 ≤ r) :
    let o := ∫ t in (0 : ℝ)..2 * π, ‖deriv (circleMap c r) t‖
    o = 2 * π * r ∧ o = π * (2 * r) ∧ r = o / (2 * π) := by
  intro o
  have h : o = r * (2 * π) := dolzina_loka c r (2 * π) hr
  refine ⟨by rw [h]; ring, by rw [h]; ring, ?_⟩
  rw [h]; field_simp

/-- Dolžina krožnega loka pri središčnem kotu α, podanem v stopinjah (α° = α·π/180 radianov, 0 ≤ α ≤ 360°):
l = 2πrα/360° (enakost velja za vsak α).
obrazec: »l = \dfrac{2\pi r \alpha}{360^\circ}« -/
theorem lok_stopinje (c : ℂ) (r α : ℝ) (hr : 0 ≤ r) :
    ∫ t in (0 : ℝ)..α * π / 180, ‖deriv (circleMap c r) t‖ = 2 * π * r * α / 360 := by
  rw [dolzina_loka c r _ hr]; ring

/-- Ploščina krožnega izseka s polmerom r in središčnim kotom α ≤ 360° (v stopinjah): S = πr²α/360° = (α/360°)·πr².
obrazec: »S = \dfrac{\pi r^2 \alpha}{360^\circ}«
obrazec: »A = \dfrac{\theta}{360^\circ}\pi r^2« -/
theorem izsek_stopinje (r α : ℝ) (hr : 0 ≤ r) (hα : α ≤ 360) :
    volume (izsek r (α * π / 180)) = ENNReal.ofReal (π * r ^ 2 * α / 360) ∧
    volume (izsek r (α * π / 180)) = ENNReal.ofReal (α / 360 * (π * r ^ 2)) := by
  have h2 : α * π / 180 ≤ 2 * π := by nlinarith [pi_pos]
  rw [ploscina_izseka r _ hr h2]
  constructor <;> congr 1 <;> ring

/-- Ploščina kroga kot ENNReal.ofReal, zapisana za središče v ℂ. -/
private lemma krog (c : ℂ) (r : ℝ) (hr : 0 ≤ r) : volume (closedBall c r) = ENNReal.ofReal (π * r ^ 2) :=
  ploscina_kroga c r hr

/-- Stožec z osnovno ploskvijo krog s polmerom r in višino v > 0 (vrh nad poljubno točko c'): V = πr²v/3 = ⅓πr²v,
obratno v = 3V/(πr²) je izrek `visina_stozca`.
obrazec: »V = \dfrac{\pi r^2 v}{3}«
obrazec: »V = \dfrac{1}{3}\pi r^2 h«
obrazec: »V_{\text{cone}} = \dfrac{1}{3}\pi r^2 h« -/
theorem prostornina_stozca_kroga (c c' : ℂ) (r v : ℝ) (hr : 0 ≤ r) (hv : 0 < v) :
    volume (stozec (closedBall c r) c' v) = ENNReal.ofReal (π * r ^ 2 * v / 3) ∧
    volume (stozec (closedBall c r) c' v) = ENNReal.ofReal (1 / 3 * π * r ^ 2 * v) := by
  rw [prostornina_stozca _ measurableSet_closedBall c' v hv, krog c r hr, ← ENNReal.ofReal_mul (by positivity)]
  constructor <;> congr 1 <;> ring

/-- Višina stožca iz prostornine: h = 3V/(πr²) (r > 0, h > 0).
obrazec: »h = \dfrac{3V}{\pi r^2}« -/
theorem visina_stozca (c c' : ℂ) (r v : ℝ) (hr : 0 < r) (hv : 0 < v) :
    v = 3 * (volume (stozec (closedBall c r) c' v)).toReal / (π * r ^ 2) := by
  rw [(prostornina_stozca_kroga c c' r v hr.le hv).1, ENNReal.toReal_ofReal (by positivity)]
  field_simp

/-- Piramida z osnovno ploskvijo B (ploščina O) in višino v > 0: V = O·v/3; pri kvadratni osnovni ploskvi z robom a:
V = a²v/3.
obrazec: »V = \dfrac{O \cdot v}{3} = \dfrac{a^2 v}{3}«
obrazec: »V = \dfrac{a^2 v}{3}« -/
theorem prostornina_piramide (B : Set ℂ) (hB : MeasurableSet B) (c : ℂ) (x₀ y₀ a v : ℝ) (ha : 0 ≤ a) (hv : 0 < v) :
    volume (stozec B c v) = volume B * ENNReal.ofReal (v / 3) ∧
    volume (stozec (pravokotnik x₀ y₀ a a) c v) = ENNReal.ofReal (a ^ 2 * v / 3) := by
  refine ⟨prostornina_stozca B hB c v hv, ?_⟩
  have hm : MeasurableSet (pravokotnik x₀ y₀ a a) :=
    (measurableSet_Icc.preimage Complex.measurable_re).inter (measurableSet_Icc.preimage Complex.measurable_im)
  rw [prostornina_stozca _ hm c v hv, ploscina_pravokotnika x₀ y₀ a a ha, ← ENNReal.ofReal_mul (by positivity)]
  congr 1; ring

/-- Valj (pokončen: premik osnovne ploskve w = 0) s polmerom r > 0 in višino v > 0: V = πr²v, v = V/(πr²);
valj ima trikratno prostornino stožca z isto osnovno ploskvijo in višino.
obrazec: »h = \dfrac{V}{\pi r^2}« -/
theorem valj (c c' : ℂ) (r v : ℝ) (hr : 0 < r) (hv : 0 < v) :
    volume (prizma (closedBall c r) 0 v) = ENNReal.ofReal (π * r ^ 2 * v) ∧
    v = (volume (prizma (closedBall c r) 0 v)).toReal / (π * r ^ 2) ∧
    volume (prizma (closedBall c r) 0 v) = 3 * volume (stozec (closedBall c r) c' v) := by
  have hV : volume (prizma (closedBall c r) 0 v) = ENNReal.ofReal (π * r ^ 2 * v) := by
    rw [prostornina_prizme _ measurableSet_closedBall 0 v, krog c r hr.le, ← ENNReal.ofReal_mul (by positivity)]
  refine ⟨hV, ?_, ?_⟩
  · rw [hV, ENNReal.toReal_ofReal (by positivity)]; field_simp
  · rw [hV, (prostornina_stozca_kroga c c' r v hr.le hv).1, show (3 : ENNReal) = ENNReal.ofReal 3 by simp,
      ← ENNReal.ofReal_mul (by norm_num)]
    congr 1; ring

/-- Površina krogle S = 4πr² (odvod prostornine po polmeru) in obratno r = √(S/(4π)).
obrazec: »r = \sqrt{\dfrac{S}{4\pi}}« -/
theorem polmer_krogle (r : ℝ) (hr : 0 < r) :
    r = √(deriv (fun ρ => (volume (ball (0 : E3) ρ)).toReal) r / (4 * π)) := by
  rw [povrsina_krogle r hr, show 4 * π * r ^ 2 / (4 * π) = r ^ 2 by field_simp, Real.sqrt_sq hr.le]

/-- Ukrivljeni del površine polkrogle je odvod njene prostornine po polmeru: 2πr² (ravna osnovna ploskev pri večanju
r ne prispeva); skupaj z osnovnim krogom πr² je površina polkrogle 3πr².
obrazec: »S = 2\pi r^2«
obrazec: »S = 3\pi r^2« -/
theorem povrsina_polkrogle (r : ℝ) (hr : 0 < r) :
    deriv (fun ρ => (volume (polkrogla ρ)).toReal) r = 2 * π * r ^ 2 ∧
    deriv (fun ρ => (volume (polkrogla ρ)).toReal) r + (volume (closedBall (0 : ℂ) r)).toReal = 3 * π * r ^ 2 := by
  have hd : deriv (fun ρ => (volume (polkrogla ρ)).toReal) r = 2 * π * r ^ 2 := by
    have he : (fun ρ => (volume (polkrogla ρ)).toReal) =ᶠ[nhds r] fun ρ => 2 * π * ρ ^ 3 / 3 := by
      filter_upwards [lt_mem_nhds hr] with ρ hρ
      rw [prostornina_polkrogle ρ hρ.le, ENNReal.toReal_ofReal (by positivity)]
    rw [he.deriv_eq]
    have : HasDerivAt (fun ρ : ℝ => 2 * π * ρ ^ 3 / 3) (2 * π * (3 * r ^ 2) / 3) r := by
      simpa using ((hasDerivAt_pow 3 r).const_mul (2 * π)).div_const 3
    rw [this.deriv]; ring
  refine ⟨hd, ?_⟩
  rw [hd, krog 0 r hr.le, ENNReal.toReal_ofReal (by positivity)]; ring

/-- Površina valja z mrežo: dva kroga (osnovni ploskvi) in plašč (pravokotnik 2πr × v): P = 2πr² + 2πrv;
brez pokrova (en krog): P = πr² + 2πrv.
obrazec: »P = 2\pi r^2 + 2\pi r v«
obrazec: »P = \pi r^2 + 2\pi r v« -/
theorem povrsina_valja (r v : ℝ) (hr : 0 ≤ r) (hv : 0 ≤ v) :
    (volume (closedBall (0 : ℂ) r)).toReal * 2 + (volume (pravokotnik 0 0 (2 * π * r) v)).toReal =
      2 * π * r ^ 2 + 2 * π * r * v ∧
    (volume (closedBall (0 : ℂ) r)).toReal + (volume (pravokotnik 0 0 (2 * π * r) v)).toReal =
      π * r ^ 2 + 2 * π * r * v := by
  rw [krog 0 r hr, plasc_valja r v hr, ENNReal.toReal_ofReal (by positivity), ENNReal.toReal_ofReal (by positivity)]
  constructor <;> ring

/-- Površina stožca z mrežo: osnovni krog in plašč (krožni izsek s polmerom s in lokom 2πr), 0 ≤ r ≤ s, s > 0:
P = πr² + πrs (obratno s = S/(πr) je izrek `stranica_stozca`).
obrazec: »P = \pi r^2 + \pi r s« -/
theorem povrsina_stozca (r s : ℝ) (hr : 0 ≤ r) (hs : 0 < s) (hrs : r ≤ s) :
    (volume (closedBall (0 : ℂ) r)).toReal + (volume (izsek s (2 * π * r / s))).toReal = π * r ^ 2 + π * r * s := by
  rw [krog 0 r hr, (plasc_stozca r s hs hrs).2, ENNReal.toReal_ofReal (by positivity),
    ENNReal.toReal_ofReal (by positivity)]

/-- Stranica stožca iz ploščine plašča S = πrs: s = S/(πr) (0 < r ≤ s).
obrazec: »l = \dfrac{S}{\pi r}« -/
theorem stranica_stozca (r s : ℝ) (hr : 0 < r) (hs : 0 < s) (hrs : r ≤ s) :
    s = (volume (izsek s (2 * π * r / s))).toReal / (π * r) := by
  rw [(plasc_stozca r s hs hrs).2, ENNReal.toReal_ofReal (by positivity)]; field_simp


section Mreze
variable {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]

/-- Površina pravilne štiristrane piramide z mrežo: kvadrat z robom a in štirje trikotniki z osnovnico a in višino
v_a (ploščina trikotnika je Mathlibova `Triangle.volume`): P = a² + 4·(a·v_a/2) = a² + 2a·v_a. Izrek sešteje ploščine
likov mreže (štirje trikotniki z osnovnico a in višino v_a; kako so zloženi v piramido, ne dokazuje).
obrazec: »P = a^2 + 4 \cdot \dfrac{a v_a}{2} = a^2 + 2 a v_a« -/
theorem povrsina_piramide (a va : ℝ) (ha : 0 ≤ a) (t : Fin 4 → Affine.Triangle ℝ P)
    (h1 : ∀ i, dist ((t i).points 1) ((t i).points 2) = a) (h2 : ∀ i, (t i).height 0 = va) :
    (volume (pravokotnik 0 0 a a)).toReal + ∑ i, (t i).volume = a ^ 2 + 4 * (a * va / 2) ∧
    (volume (pravokotnik 0 0 a a)).toReal + ∑ i, (t i).volume = a ^ 2 + 2 * a * va := by
  have ht : ∀ i, (t i).volume = a * va / 2 := fun i => by
    rw [(Evklid.Generatorji.Obrazci8.ploscina_visina (t i)).1, h1, h2]
  simp only [ht, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  rw [ploscina_pravokotnika 0 0 a a ha, ENNReal.toReal_ofReal (by positivity)]
  constructor <;> push_cast <;> ring

/-- Pravilni šestkotnik z robom a razrežemo na šest enakostraničnih trikotnikov z robom a: ploščina je
6·a²√3/4 (izrek sešteje ploščine šestih trikotnikov; razreza šestkotnika ne dokazuje).
obrazec: »O = 6 \cdot \dfrac{a^2\sqrt{3}}{4}« -/
theorem sestkotnik (a : ℝ) (t : Fin 6 → Affine.Triangle ℝ P)
    (h1 : ∀ i, dist ((t i).points 1) ((t i).points 2) = a) (h2 : ∀ i, dist ((t i).points 2) ((t i).points 0) = a)
    (h3 : ∀ i, dist ((t i).points 0) ((t i).points 1) = a) :
    ∑ i, (t i).volume = 6 * (a ^ 2 * √3 / 4) := by
  simp only [fun i => Evklid.Generatorji.Obrazci8.enakostranicni (t i) a (h1 i) (h2 i) (h3 i), Finset.sum_const,
    Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  push_cast; ring

end Mreze

/-! ## Normalna porazdelitev -/

section Normalna

open ProbabilityTheory
open scoped NNReal

/-- Φ: porazdelitvena funkcija standardizirane normalne porazdelitve N(0, 1). -/
noncomputable def Φ (z : ℝ) : ℝ := cdf (gaussianReal 0 1) z

private lemma Φ_def (z : ℝ) : Φ z = (gaussianReal 0 1).real (Iic z) := cdf_eq_real _ z

private lemma N01_Ioo (a b : ℝ) (hab : a ≤ b) : (gaussianReal 0 1).real (Ioo a b) = Φ b - Φ a := by
  have := nullSingletonClass_gaussianReal (μ := 0) (v := 1) one_ne_zero
  rw [measureReal_def, measure_congr Ioo_ae_eq_Ioc, ← measure_cdf (μ := gaussianReal 0 1),
    StieltjesFunction.measure_Ioc, ENNReal.toReal_ofReal]
  · rfl
  · exact sub_nonneg.2 ((cdf _).mono hab)

/-- X ∼ N(μ, σ²) (σ > 0) je slika N(0, 1) pri z ↦ μ + σz. -/
private lemma normalna (m σ : ℝ) (v : ℝ≥0) (hv : (v : ℝ) = σ ^ 2) :
    gaussianReal m v = (gaussianReal 0 1).map (fun z => m + σ * z) := by
  have h1 := gaussianReal_map_const_mul (μ := 0) (v := 1) σ
  have h2 := gaussianReal_map_const_add (μ := σ * 0) (v := .mk (σ ^ 2) (sq_nonneg σ) * 1) m
  calc gaussianReal m v = gaussianReal (σ * 0 + m) (.mk (σ ^ 2) (sq_nonneg σ) * 1) := by
        congr 1
        · ring
        · ext; simp [hv]
    _ = (gaussianReal (σ * 0) (.mk (σ ^ 2) (sq_nonneg σ) * 1)).map (m + ·) := h2.symm
    _ = ((gaussianReal 0 1).map (σ * ·)).map (m + ·) := by rw [h1]
    _ = (gaussianReal 0 1).map (fun z => m + σ * z) := Measure.map_map (by fun_prop) (by fun_prop)

/-- X ∼ N(μ, σ²), σ > 0, zᵢ = (xᵢ − μ)/σ: P(x₁ < X < x₂) = Φ(z₂) − Φ(z₁) (Φ je porazdelitvena funkcija; za Φ₀ iz
slovenskih tabel glej `verjetnost_intervala_obe`). -/
theorem verjetnost_intervala (m σ x₁ x₂ : ℝ) (v : ℝ≥0) (hσ : 0 < σ) (hv : (v : ℝ) = σ ^ 2) (h : x₁ ≤ x₂) :
    (gaussianReal m v).real (Ioo x₁ x₂) = Φ ((x₂ - m) / σ) - Φ ((x₁ - m) / σ) := by
  rw [normalna m σ v hv, measureReal_def, Measure.map_apply (by fun_prop) measurableSet_Ioo]
  have : (fun z => m + σ * z) ⁻¹' Ioo x₁ x₂ = Ioo ((x₁ - m) / σ) ((x₂ - m) / σ) := by
    ext z; simp only [mem_preimage, mem_Ioo, div_lt_iff₀ hσ, lt_div_iff₀ hσ]; constructor <;>
      rintro ⟨h1, h2⟩ <;> constructor <;> linarith
  rw [this, ← measureReal_def, N01_Ioo]
  exact div_le_div_of_nonneg_right (by linarith) hσ.le

/-- Standardizirana spremenljivka: P(a < Z < b) = Φ(b) − Φ(a).
obrazec: »P(a < Z < b) = \Phi(b) - \Phi(a)« -/
theorem standardna_interval (a b : ℝ) (hab : a ≤ b) : (gaussianReal 0 1).real (Ioo a b) = Φ b - Φ a :=
  N01_Ioo a b hab

private lemma N01_Iio (t : ℝ) : (gaussianReal 0 1).real (Iio t) = Φ t := by
  have := nullSingletonClass_gaussianReal (μ := 0) (v := 1) one_ne_zero
  rw [Φ_def, measureReal_def, measureReal_def, measure_congr Iio_ae_eq_Iic]

/-- Simetrija: P(Z < −z) = 1 − Φ(z) (zgornji rep P(Z > z) = 1 − Φ(z) je izrek `zgornji_rep`).
obrazec: »P(Z < -z) = 1 - \Phi(z)« -/
theorem simetrija (z : ℝ) : (gaussianReal 0 1).real (Iio (-z)) = 1 - Φ z := by
  have hm : (gaussianReal 0 1).map (fun x => -x) = gaussianReal 0 1 := by
    rw [gaussianReal_map_neg, neg_zero]
  rw [← hm, measureReal_def, Measure.map_apply (by fun_prop) measurableSet_Iio, ← measureReal_def]
  have : (fun x : ℝ => -x) ⁻¹' Iio (-z) = (Iic z)ᶜ := by ext x; simp
  rw [this, probReal_compl_eq_one_sub measurableSet_Iic, Φ_def]

/-- Φ₀ iz slovenskih tabel: Φ₀(z) = Φ(z) − ½ (pri z ≥ 0 je to P(0 ≤ Z ≤ z), izrek `Φ₀_lastnosti`). -/
noncomputable def Φ₀ (z : ℝ) : ℝ := Φ z - 1 / 2

theorem Φ_nic : Φ 0 = 1 / 2 := by
  have h := simetrija 0
  rw [neg_zero, N01_Iio] at h
  linarith

/-- Φ₀ je liha in pri z ≥ 0 je Φ₀(z) = P(0 ≤ Z ≤ z). -/
theorem Φ₀_lastnosti (z : ℝ) : Φ₀ (-z) = -Φ₀ z ∧ (0 ≤ z → Φ₀ z = (gaussianReal 0 1).real (Icc 0 z)) := by
  refine ⟨?_, fun hz => ?_⟩
  · have h := simetrija z
    rw [N01_Iio] at h
    unfold Φ₀; linarith
  · have := nullSingletonClass_gaussianReal (μ := 0) (v := 1) one_ne_zero
    rw [measureReal_def, ← measure_congr (Ioo_ae_eq_Icc (μ := gaussianReal 0 1) (a := 0) (b := z)),
      ← measureReal_def, N01_Ioo 0 z hz, Φ_nic]
    unfold Φ₀; ring

/-- X ∼ N(μ, σ²), σ > 0, zᵢ = (xᵢ − μ)/σ: P(x₁ < X < x₂) = Φ(z₂) − Φ(z₁) velja v obeh dogovorih: s porazdelitveno
funkcijo Φ(z) = P(Z ≤ z) in s Φ₀(z) = P(0 ≤ Z ≤ z) iz slovenskih tabel (Φ₀(−z) = −Φ₀(z)).
obrazec: »P(x_1 < X < x_2) = \Phi(z_2) - \Phi(z_1)« -/
theorem verjetnost_intervala_obe (m σ x₁ x₂ : ℝ) (v : ℝ≥0) (hσ : 0 < σ) (hv : (v : ℝ) = σ ^ 2) (h : x₁ ≤ x₂) :
    (gaussianReal m v).real (Ioo x₁ x₂) = Φ ((x₂ - m) / σ) - Φ ((x₁ - m) / σ) ∧
    (gaussianReal m v).real (Ioo x₁ x₂) = Φ₀ ((x₂ - m) / σ) - Φ₀ ((x₁ - m) / σ) := by
  have h1 := verjetnost_intervala m σ x₁ x₂ v hσ hv h
  refine ⟨h1, ?_⟩
  rw [h1]; unfold Φ₀; ring

/-- Φ je strogo naraščajoča: z s Φ(z) = p je en sam. -/
theorem Φ_narasca : StrictMono Φ := by
  intro a b hab
  have h := N01_Ioo a b hab.le
  have hpos : 0 < (gaussianReal 0 1) (Ioo a b) := by
    rw [gaussianReal_apply 0 one_ne_zero]
    rw [lintegral_pos_iff_support (measurable_gaussianPDF 0 1)]
    have : Function.support (gaussianPDF 0 1) = univ := by
      ext x; simp
    rw [this, Measure.restrict_apply MeasurableSet.univ, univ_inter, Real.volume_Ioo]
    simpa using hab
  have : 0 < (gaussianReal 0 1).real (Ioo a b) := ENNReal.toReal_pos hpos.ne' (measure_ne_top _ _)
  linarith

/-- X ∼ N(μ, σ²), σ > 0: vrednost k = μ + zσ ima P(X < k) = Φ(z) in P(X > k) = 1 − Φ(z); obratno je x s
P(X < x) = Φ(z) (ali P(X > x) = 1 − Φ(z)) natanko x = μ + zσ (Φ je strogo naraščajoča).
obrazec: »k = \mu + z\sigma«
obrazec: »x = \mu + z\sigma« -/
theorem kvantil (m σ z : ℝ) (v : ℝ≥0) (hσ : 0 < σ) (hv : (v : ℝ) = σ ^ 2) :
    ((gaussianReal m v).real (Iio (m + z * σ)) = Φ z ∧ (gaussianReal m v).real (Ioi (m + z * σ)) = 1 - Φ z) ∧
    (∀ x, (gaussianReal m v).real (Iio x) = Φ z → x = m + z * σ) ∧
    (∀ x, (gaussianReal m v).real (Ioi x) = 1 - Φ z → x = m + z * σ) := by
  have hpre : ∀ t, (fun y => m + σ * y) ⁻¹' Iio t = Iio ((t - m) / σ) := by
    intro t; ext y; simp only [mem_preimage, mem_Iio, lt_div_iff₀ hσ]; constructor <;> intro h <;> linarith
  have h1 : ∀ z', (gaussianReal m v).real (Iio (m + z' * σ)) = Φ z' := by
    intro z'
    rw [normalna m σ v hv, measureReal_def, Measure.map_apply (by fun_prop) measurableSet_Iio, hpre,
      ← measureReal_def, N01_Iio]
    congr 1; field_simp; ring
  have hv0 : v ≠ 0 := by
    intro h0; rw [h0, NNReal.coe_zero] at hv; nlinarith
  have := nullSingletonClass_gaussianReal (μ := m) hv0
  have h2 : ∀ z', (gaussianReal m v).real (Ioi (m + z' * σ)) = 1 - Φ z' := by
    intro z'
    have hI : Ioi (m + z' * σ) = (Iic (m + z' * σ))ᶜ := by ext; simp
    rw [hI, probReal_compl_eq_one_sub measurableSet_Iic, ← h1, measureReal_def, measureReal_def,
      measure_congr Iio_ae_eq_Iic]
  have hx : ∀ x, x = m + (x - m) / σ * σ := fun x => by field_simp; ring
  refine ⟨⟨h1 z, h2 z⟩, fun x h => ?_, fun x h => ?_⟩
  · rw [hx x, h1] at h
    rw [hx x, Φ_narasca.injective h]
  · rw [hx x, h2] at h
    have h' : Φ ((x - m) / σ) = Φ z := by linarith
    rw [hx x, Φ_narasca.injective h']

/-- Zgornji rep: P(Z > z) = 1 − Φ(z). -/
theorem zgornji_rep (z : ℝ) : (gaussianReal 0 1).real (Ioi z) = 1 - Φ z := by
  simpa using (kvantil 0 1 z 1 one_pos (by norm_num)).1.2

end Normalna

/-! ## Bayesov obrazec -/

section Bayes

open ProbabilityTheory

/-- Bayesov obrazec za popoln sistem dogodkov E₁, …, Eₙ (paroma nezdružljivi, unija je gotov dogodek):
P(Eᵢ | E) = P(Eᵢ)P(E | Eᵢ) / Σⱼ P(Eⱼ)P(E | Eⱼ); imenovalec je P(E) (obrazec o popolni verjetnosti).
obrazec: »P(E_i \mid E) = \dfrac{P(E_i)P(E \mid E_i)}{\sum_j P(E_j)P(E \mid E_j)}«
pogoj: »E_j \text{ paroma nezdružljivi, njihova unija je gotov dogodek}« -/
theorem bayes {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsFiniteMeasure μ] {n : ℕ} (E : Fin n → Set Ω)
    (hE : ∀ j, MeasurableSet (E j)) (hd : Pairwise (Function.onFun Disjoint E)) (hU : ⋃ j, E j = univ)
    (A : Set Ω) (hA : MeasurableSet A) (i : Fin n) :
    ∑ j, μ (E j) * μ[A | E j] = μ A ∧ μ[E i | A] = μ (E i) * μ[A | E i] / ∑ j, μ (E j) * μ[A | E j] := by
  have hs : ∑ j, μ (E j) * μ[A | E j] = μ A := by
    simp_rw [mul_comm (μ _), cond_mul_eq_inter (hE _) A μ]
    have h := measure_biUnion_finset (μ := μ) (s := Finset.univ) (f := fun j => E j ∩ A)
      (fun i _ j _ hij => (hd hij).mono inter_subset_left inter_subset_left) (fun j _ => (hE j).inter hA)
    rw [← h]
    congr 1
    ext ω
    have : ω ∈ ⋃ j, E j := hU ▸ mem_univ ω
    simp only [Finset.mem_univ, iUnion_true, mem_iUnion, mem_inter_iff] at this ⊢
    obtain ⟨j, hj⟩ := this
    exact ⟨fun ⟨_, _, h⟩ => h, fun h => ⟨j, hj, h⟩⟩
  refine ⟨hs, ?_⟩
  rw [hs, cond_apply hA, mul_comm (μ (E i)), cond_mul_eq_inter (hE i) A μ, inter_comm, ENNReal.div_eq_inv_mul]

end Bayes

/-! ## Permutacije s ponavljanjem -/

section Permutacije

open Finset

/-- Beseda dolžine n nad abecedo α je w : Fin n → α; k(a) je število pojavitev črke a. -/
private lemma prerazporeditev {n : ℕ} {α : Type*} [Fintype α] [DecidableEq α] (w v : Fin n → α)
    (h : ∀ a, #{i | w i = a} = #{i | v i = a}) : ∃ τ : Equiv.Perm (Fin n), ∀ i, v (τ i) = w i := by
  have e : ∀ a, {i // w i = a} ≃ {i // v i = a} := fun a =>
    Fintype.equivOfCardEq (by rw [Fintype.card_subtype, Fintype.card_subtype]; exact h a)
  refine ⟨(Equiv.sigmaFiberEquiv w).symm.trans ((Equiv.sigmaCongrRight e).trans (Equiv.sigmaFiberEquiv v)), ?_⟩
  intro i
  simp only [Equiv.trans_apply, Equiv.sigmaCongrRight_apply, Equiv.sigmaFiberEquiv_apply]
  exact ((e (w i)) ⟨i, rfl⟩).2

/-- Permutacije s ponavljanjem: besed dolžine n s k₁, k₂, … ponovitvami črk je n!/(k₁!·k₂!·…), tj.
N·∏ kₐ! = n!, kjer so kₐ števila pojavitev črk v dani besedi w₀ (Σ kₐ = n). -/
theorem permutacije_s_ponavljanjem {n : ℕ} {α : Type*} [Fintype α] [DecidableEq α] (w₀ : Fin n → α) :
    #{w : Fin n → α | ∀ a, #{i | w i = a} = #{i | w₀ i = a}} * ∏ a, (#{i | w₀ i = a}).factorial = n.factorial := by
  set W := (univ : Finset (Fin n → α)).filter (fun w => ∀ a, #{i | w i = a} = #{i | w₀ i = a})
  set St := (univ : Finset (Equiv.Perm (Fin n))).filter (fun σ : Equiv.Perm (Fin n) => w₀ ∘ ⇑σ = w₀)
  have hstab : #St = ∏ a, (#{i | w₀ i = a}).factorial := by
    rw [← Fintype.card_subtype, DomMulAct.stabilizer_card]
    simp only [Fintype.card_subtype]
  have hfib : ∀ w ∈ W, #((univ : Finset (Equiv.Perm (Fin n))).filter (fun σ : Equiv.Perm (Fin n) => w₀ ∘ ⇑σ = w)) = #St := by
    intro w hw
    obtain ⟨τ, hτ⟩ := prerazporeditev w w₀ (mem_filter.1 hw).2
    refine card_nbij' (fun σ => σ * τ⁻¹) (fun ρ => ρ * τ) ?_ ?_ ?_ ?_
    · intro σ hσ
      simp only [coe_filter, Finset.mem_univ, true_and, Set.mem_ofPred_eq, St] at hσ ⊢
      funext i
      simp only [Function.comp_apply, Equiv.Perm.mul_apply]
      have := congrFun hσ (τ⁻¹ i)
      simp only [Function.comp_apply] at this
      rw [this, ← hτ]; simp
    · intro ρ hρ
      simp only [coe_filter, Finset.mem_univ, true_and, Set.mem_ofPred_eq, St] at hρ ⊢
      funext i
      simp only [Function.comp_apply, Equiv.Perm.mul_apply]
      have := congrFun hρ (τ i)
      simp only [Function.comp_apply] at this
      rw [this, hτ]
    · intro σ _; simp
    · intro ρ _; simp
  have hall : ∀ σ ∈ (univ : Finset (Equiv.Perm (Fin n))), w₀ ∘ ⇑σ ∈ W := by
    intro σ _
    simp only [W, mem_filter, Finset.mem_univ, true_and]
    intro a
    refine card_nbij' (fun i => σ i) (fun j => σ.symm j) ?_ ?_ ?_ ?_ <;> intro i hi <;> simp_all
  have hsum := card_eq_sum_card_fiberwise hall
  rw [Finset.card_univ, Fintype.card_perm, Fintype.card_fin, sum_congr rfl hfib, sum_const, smul_eq_mul] at hsum
  rw [← hstab, hsum]

/-- Število besed s k₁, k₂, … ponovitvami črk (k₁ + k₂ + … = n) je n!/(k₁!·k₂!·…) (deljenje je brez
ostanka po izreku `permutacije_s_ponavljanjem`).
obrazec: »P_n^{k_1, k_2, \ldots} = \dfrac{n!}{k_1!\,k_2!\cdots}«
obrazec: »N = \dfrac{n!}{k_1!\, k_2! \cdots}« -/
theorem permutacije {n : ℕ} {α : Type*} [Fintype α] [DecidableEq α] (w₀ : Fin n → α) :
    #{w : Fin n → α | ∀ a, #{i | w i = a} = #{i | w₀ i = a}} = n.factorial / ∏ a, (#{i | w₀ i = a}).factorial := by
  rw [← permutacije_s_ponavljanjem w₀, Nat.mul_div_cancel _ (Finset.prod_pos fun a _ => Nat.factorial_pos _)]

end Permutacije

/-! ## Primeri izpolnljivosti (predpostavke vsakega izreka hkrati izpolnijo konkretne vrednosti) -/

section Primeri

open ProbabilityTheory
open scoped NNReal

private lemma nekolinearne (A B C : ℂ) (h : (B.re - A.re) * (C.im - A.im) - (C.re - A.re) * (B.im - A.im) ≠ 0) :
    ¬Collinear ℝ ({A, B, C} : Set ℂ) := by
  rw [collinear_iff_of_mem (p₀ := A) (by simp)]
  rintro ⟨v, hv⟩
  obtain ⟨r, hr⟩ := hv B (by simp)
  obtain ⟨s, hs⟩ := hv C (by simp)
  apply h
  have h1 := congrArg Complex.re hr
  have h2 := congrArg Complex.im hr
  have h3 := congrArg Complex.re hs
  have h4 := congrArg Complex.im hs
  simp only [vadd_eq_add, Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im, smul_eq_mul] at h1 h2 h3 h4
  rw [h1, h2, h3, h4]
  ring

/-- Trikotnik z oglišči A, B, C v ravnini ℂ. -/
private noncomputable def trikotnik (A B C : ℂ)
    (h : (B.re - A.re) * (C.im - A.im) - (C.re - A.re) * (B.im - A.im) ≠ 0) : Affine.Triangle ℝ ℂ :=
  ⟨![A, B, C], affineIndependent_iff_not_collinear_set.2 (nekolinearne A B C h)⟩

/-- Stranska ploskev: oglišče i nad osnovnico od 0 do 1 (osnovnica 1, višina 1). -/
private noncomputable abbrev tP : Affine.Triangle ℝ ℂ := trikotnik Complex.I 0 1 (by simp)

private lemma visina_P : dist (tP.points 1) (tP.points 2) = 1 ∧ tP.height 0 = 1 := by
  have hd : dist (tP.points 1) (tP.points 2) = 1 := by simp [trikotnik]
  refine ⟨hd, ?_⟩
  rw [(Evklid.Generatorji.Obrazci8.ploscina_visina tP).2.2, hd, Evklid.Generatorji.Obrazci8.ploscina_koordinate]
  simp [trikotnik]

/-- Enakostranični trikotnik z robom 1. -/
private noncomputable abbrev tE : Affine.Triangle ℝ ℂ := trikotnik 0 1 (1 / 2 + √3 / 2 * Complex.I) (by simp)

private lemma stranica_E : dist (tE.points 1) (tE.points 2) = 1 ∧ dist (tE.points 2) (tE.points 0) = 1 ∧
    dist (tE.points 0) (tE.points 1) = 1 := by
  have h3 : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  simp only [trikotnik, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
    Matrix.tail_cons]
  refine ⟨?_, ?_, by simp⟩ <;> rw [Complex.dist_eq_re_im, Real.sqrt_eq_one] <;> simp <;> nlinarith

example := dolzina_loka 0 1 1 (by norm_num)
example := ploscina_izseka 1 π (by norm_num) (by linarith [pi_pos])
example := prostornina_stozca (closedBall 0 1) measurableSet_closedBall 0 1 one_pos
example := prostornina_prizme (closedBall 0 1) measurableSet_closedBall 1 2
example := ploscina_pravokotnika 0 0 1 2 (by norm_num)
example := prostornina_vrtenine (fun x => 1 / x) 1 2 (by norm_num)
  (continuousOn_const.div continuousOn_id fun x hx => (show (0 : ℝ) < x by linarith [hx.1]).ne')
example := prostornina_vrtenine_med (fun x => x ^ 2) (fun x => 2 * x) 0 2 (by norm_num) (by fun_prop) (by fun_prop)
  (fun x _ => sq_nonneg x) (fun x hx => by nlinarith [hx.1, hx.2])
example := prostornina_krogle 1 (by norm_num)
example := povrsina_krogle 1 one_pos
example := prostornina_polkrogle 1 (by norm_num)
example := plasc_stozca 1 2 (by norm_num) (by norm_num)
example := plasc_valja 1 2 (by norm_num)
example := ploscina_kroga 0 1 (by norm_num)
example := podobnost (LinearIsometryEquiv.refl ℝ (EuclideanSpace ℝ (Fin 3))) 0 0 2 two_pos (ball 0 1) (ball 0 1)
example := obseg_kroga 0 1 (by norm_num)
example := lok_stopinje 0 1 90 (by norm_num)
example := izsek_stopinje 1 90 (by norm_num) (by norm_num)
example := prostornina_stozca_kroga 0 0 1 1 (by norm_num) one_pos
example := visina_stozca 0 0 1 1 one_pos one_pos
example := prostornina_piramide (closedBall 0 1) measurableSet_closedBall 0 0 0 1 1 (by norm_num) one_pos
example := valj 0 0 1 1 one_pos one_pos
example := polmer_krogle 1 one_pos
example := povrsina_polkrogle 1 one_pos
example := povrsina_valja 1 1 (by norm_num) (by norm_num)
example := povrsina_stozca 1 2 (by norm_num) (by norm_num) (by norm_num)
example := stranica_stozca 1 2 one_pos (by norm_num) (by norm_num)
example := povrsina_piramide 1 1 (by norm_num) (fun _ => tP) (fun _ => visina_P.1) (fun _ => visina_P.2)
example := sestkotnik 1 (fun _ => tE) (fun _ => stranica_E.1) (fun _ => stranica_E.2.1) (fun _ => stranica_E.2.2)
example := verjetnost_intervala 0 1 (-1) 1 1 one_pos (by norm_num) (by norm_num)
example := verjetnost_intervala_obe 0 1 (-1) 1 1 one_pos (by norm_num) (by norm_num)
example := (Φ₀_lastnosti 1).2 (by norm_num)
example := standardna_interval (-1) 1 (by norm_num)
example := kvantil 0 1 1 1 one_pos (by norm_num)
private def Eb : Fin 2 → Set Bool := ![{true}, {false}]
private def Ab : Set Bool := {true}
private lemma Eb_merljivi : ∀ j, MeasurableSet (Eb j) := fun j => by fin_cases j <;> simp [Eb]
private lemma Eb_disjunktni : Pairwise (Function.onFun Disjoint Eb) := fun i j hij => by
  fin_cases i <;> fin_cases j <;> simp_all [Function.onFun, Eb]
private lemma Eb_unija : ⋃ j, Eb j = univ := by ext b; cases b <;> simp [Fin.exists_fin_two, Eb]

example := bayes (Measure.count : Measure Bool) Eb Eb_merljivi Eb_disjunktni Eb_unija Ab (measurableSet_singleton _) 0

end Primeri


end Evklid.Generatorji.Obrazci11
