/-
vir: content/lessons/MAT-SS-1/stirikotniki-in-krog.md
sha256: aefa511325a100128a41895d2dde2e65996f7e21c4d24ce30419025201121233
Model: točke so v evklidskem prostoru (V, P) ali v ℂ, dolžine so `dist`/‖·‖, koti `∠` v radianih (θ° = θ·π/180), enote so
izpuščene. Paralelogram ABCD je B − A = C − D (u = B − A, w = D − A), pravokotnik še ⟪u, w⟫ = 0, romb ‖u‖ = ‖w‖, trapez
C − D = t(B − A) s t ≥ 0, deltoid |AB| = |AD|, |CB| = |CD|. Ploščina štirikotnika je Lebesgueova mera njegove notranjosti
(`Lik`: točke levo od vseh štirih stranic, torej konveksen lik), prvo oglišče je v 0, osnovnica na realni osi (premik ohrani
ploščino, `ploscina_premik`); obseg je vsota razdalj. Dolžina loka je ∫|γ′| po krožnici, izsek je množica točk kroga s kotom
|arg z| < θ/2, krog je zaprta krogla. Točke na krožnici so `circleMap S r x` (kot x v radianih); »lok AB s kotom α« je od x do
x + α, preostali lok je od x + α do x + 2π. »≈ a« na k decimalk je |vrednost − a| < ½·10⁻ᵏ. Naloga 2: S = 0, AB vodoravna.
Ustno 1 je dokazano za φ ≤ 90°; φ > 90° (∠ASB je tedaj udrti kot) pokriva `obodni_splosno`.
Ni v Leanu: zgodbe, risbe, simulaciji, opisne definicije, besedila nalog, točkovanje, simboli; vsota kotov nekonveksnega
štirikotnika (za konveksnega: `vsota_konveksni`), ploščina nekonveksnega deltoida; »štirikotnik z enakima paroma nasprotnih
stranic je paralelogram« (dokazano je: paralelogram z enakima diagonalama je pravokotnik); rezanje papirja pri paralelogramu;
obrat »α + γ = 180° ⇒ tetiven«; »tangenta je pravokotna na polmer« (dokazan je obrat, `tangenta`); središče s kotnikom.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_1.StirikotnikiInKrog

open Real EuclideanGeometry MeasureTheory

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
variable {W P : Type*} [NormedAddCommGroup W] [InnerProductSpace ℝ W] [MetricSpace P] [NormedAddTorsor W P]
/-- Pomožno: kvadrat razdalje v ℂ iz koordinat.
pomozno – orodje (kvadrat razdalje v ℂ) -/
theorem dist_c_sq (z w : ℂ) : dist z w ^ 2 = (z.re - w.re) ^ 2 + (z.im - w.im) ^ 2 := by
  rw [Complex.dist_eq_re_im, Real.sq_sqrt (by positivity)]
/-- Pomožno: √(k²) = k za k ≥ 0.
pomozno – orodje (√(k²) = k za k ≥ 0) -/
theorem sqrt_kv {k : ℝ} (hk : 0 ≤ k) : √(k ^ 2) = k := Real.sqrt_sq hk
example := sqrt_kv (k := 3) (by norm_num)

/-! ## Orodja: ploščina kot mera, dolžina loka, koti na krožnici -/
/-- pomozno – ploščina območja med levim robom f in desnim robom g na višinah s < y < t je ∫(g − f) -/
theorem obmocje (f g : ℝ → ℝ) {s t : ℝ} (hst : s ≤ t) (hf : Continuous f) (hg : Continuous g) (h : ∀ y ∈ Set.Ioo s t, f
    y ≤ g y) : (volume {z : ℂ | (s < z.im ∧ z.im < t) ∧ f z.im < z.re ∧ z.re < g z.im}).toReal = ∫ y in s..t, (g y - f
    y) := by
  have e : {z : ℂ | (s < z.im ∧ z.im < t) ∧ f z.im < z.re ∧ z.re < g z.im} =
      Complex.measurableEquivRealProd ⁻¹' (Prod.swap ⁻¹' regionBetween f g (Set.Ioo s t)) := by
    ext z; simp [regionBetween]
  have hm : MeasurableSet (regionBetween f g (Set.Ioo s t)) :=
    measurableSet_regionBetween hf.measurable hg.measurable measurableSet_Ioo
  have hi : ∀ u : ℝ → ℝ, Continuous u → IntegrableOn u (Set.Ioo s t) volume := fun u hu =>
    (hu.integrableOn_Icc).mono_set Set.Ioo_subset_Icc_self
  rw [e, Complex.volume_preserving_equiv_real_prod.measure_preimage_equiv, Measure.volume_eq_prod,
    Measure.measurePreserving_swap.measure_preimage hm.nullMeasurableSet,
    volume_regionBetween_eq_integral (hi f hf) (hi g hg) measurableSet_Ioo h, ENNReal.toReal_ofReal,
    intervalIntegral.integral_of_le hst, integral_Ioc_eq_integral_Ioo]
  · rfl
  · exact setIntegral_nonneg measurableSet_Ioo fun y hy => by simpa using h y hy
/-- pomozno – integral linearne funkcije -/
theorem int_lin (p q s t : ℝ) : ∫ y in s..t, (p + q * y) = p * (t - s) + q * (t ^ 2 - s ^ 2) / 2 := by
  have hq : Continuous fun y : ℝ => q * y := by fun_prop
  rw [intervalIntegral.integral_add intervalIntegrable_const (hq.intervalIntegrable s t)]
  rw [intervalIntegral.integral_const, intervalIntegral.integral_const_mul, integral_id, smul_eq_mul]; ring
/-- Notranjost (konveksnega) štirikotnika ABCD z oglišči v nasprotni smeri urinega kazalca: točke, ki so levo od vseh
štirih stranic AB, BC, CD, DA. -/
def Lik (A B C D : ℂ) : Set ℂ := {z | 0 < (B.re - A.re) * (z.im - A.im) - (B.im - A.im) * (z.re - A.re) ∧
  0 < (C.re - B.re) * (z.im - B.im) - (C.im - B.im) * (z.re - B.re) ∧
  0 < (D.re - C.re) * (z.im - C.im) - (D.im - C.im) * (z.re - C.re) ∧
  0 < (A.re - D.re) * (z.im - D.im) - (A.im - D.im) * (z.re - D.re)}
/-- Ploščina štirikotnika: Lebesgueova mera njegove notranjosti. -/
noncomputable def ploscina (A B C D : ℂ) : ℝ := (volume (Lik A B C D)).toReal
/-- pomozno – premik lika ne spremeni ploščine -/
theorem ploscina_premik (A B C D t : ℂ) : ploscina (A + t) (B + t) (C + t) (D + t) = ploscina A B C D := by
  unfold ploscina; rw [← measure_preimage_add_right volume t (Lik (A + t) (B + t) (C + t) (D + t))]
  congr 2; ext z; simp [Lik]
/-- pomozno – ploščina lika z oglišči 0, a, (p + c, v), (p, v) (trapez; pri c = a paralelogram, pri p = 0, c = a pravokotnik) -/
theorem ploscina_trapez {a c v : ℝ} (p : ℝ) (ha : 0 < a) (hc : 0 < c) (hv : 0 < v) : ploscina 0 a ⟨p + c, v⟩ ⟨p, v⟩ = (a
    + c) * v / 2 := by
  have e : Lik 0 a ⟨p + c, v⟩ ⟨p, v⟩ = {z : ℂ | (0 < z.im ∧ z.im < v) ∧ p / v * z.im < z.re ∧
      z.re < a + (p + c - a) / v * z.im} := by
    ext z
    simp only [Lik, Set.mem_ofPred_eq, Complex.zero_re, Complex.zero_im, Complex.ofReal_re, Complex.ofReal_im]
    have h1 : v * (p / v * z.im) = p * z.im := by field_simp
    have h2 : v * ((p + c - a) / v * z.im) = (p + c - a) * z.im := by field_simp
    constructor
    · rintro ⟨h, h', h'', h'''⟩; have y0 : 0 < z.im := by by_contra hh; nlinarith
      have y1 : z.im < v := by by_contra hh; nlinarith
      refine ⟨⟨y0, y1⟩, ?_, ?_⟩
      · refine lt_of_mul_lt_mul_left ?_ hv.le; rw [h1]; linarith
      · refine lt_of_mul_lt_mul_left ?_ hv.le; rw [mul_add, h2]; linarith
    · rintro ⟨⟨y0, y1⟩, h, h'⟩; have k1 := mul_lt_mul_of_pos_left h hv; have k2 := mul_lt_mul_of_pos_left h' hv
      rw [h1] at k1; rw [mul_add, h2] at k2; refine ⟨by nlinarith, by nlinarith, by nlinarith, by nlinarith⟩
  unfold ploscina; rw [e, obmocje (fun y => p / v * y) (fun y => a + (p + c - a) / v * y) hv.le (by fun_prop) (by fun_prop)]
  · have : ∀ y : ℝ, a + (p + c - a) / v * y - p / v * y = a + (c - a) / v * y := fun y => by field_simp; ring
    simp only [this]; rw [int_lin]; field_simp; ring
  · rintro y ⟨y0, y1⟩; have : a + (p + c - a) / v * y - p / v * y = (a * (v - y) + c * y) / v := by field_simp; ring
    have : 0 ≤ (a * (v - y) + c * y) / v := by have := sub_pos.2 y1; positivity
    linarith
/-- pomozno – ploščina lika z oglišči 0, (q, −h), e, (q, h) (konveksni deltoid z diagonalama e in 2h) -/
theorem ploscina_deltoid {e h q : ℝ} (hq : 0 < q) (hqe : q < e) (hh : 0 < h) : ploscina 0 ⟨q, -h⟩ e ⟨q, h⟩ = e * h := by
  have hl : Lik 0 ⟨q, -h⟩ e ⟨q, h⟩ = {z : ℂ | (-h < z.im ∧ z.im < h) ∧ q / h * |z.im| < z.re ∧
      z.re < e - (e - q) / h * |z.im|} := by
    ext z
    simp only [Lik, Set.mem_ofPred_eq, Complex.zero_re, Complex.zero_im, Complex.ofReal_re, Complex.ofReal_im]
    have h1 : h * (q / h * |z.im|) = q * |z.im| := by field_simp
    have h2 : h * ((e - q) / h * |z.im|) = (e - q) * |z.im| := by field_simp
    have hd := sub_pos.2 hqe
    constructor
    · rintro ⟨a1, a2, a3, a4⟩
      have b1 : q * |z.im| < h * z.re := by rcases abs_cases z.im with ⟨k, _⟩ | ⟨k, _⟩ <;> rw [k] <;> linarith
      have b2 : (e - q) * |z.im| < h * (e - z.re) := by
        rcases abs_cases z.im with ⟨k, _⟩ | ⟨k, _⟩ <;> rw [k] <;> linarith
      have b3 : |z.im| < h := by by_contra hh'; nlinarith
      refine ⟨abs_lt.1 b3, ?_, ?_⟩
      · refine lt_of_mul_lt_mul_left ?_ hh.le; rw [h1]; linarith
      · refine lt_of_mul_lt_mul_left ?_ hh.le; rw [mul_sub, h2]; linarith
    · rintro ⟨⟨y0, y1⟩, k1, k2⟩; have k1 := mul_lt_mul_of_pos_left k1 hh; have k2 := mul_lt_mul_of_pos_left k2 hh
      rw [h1] at k1; rw [mul_sub, h2] at k2; have m1 := mul_le_mul_of_nonneg_left (le_abs_self z.im) hq.le
      have m2 := mul_le_mul_of_nonneg_left (neg_abs_le z.im) hq.le
      have m3 := mul_le_mul_of_nonneg_left (le_abs_self z.im) hd.le
      have m4 := mul_le_mul_of_nonneg_left (neg_abs_le z.im) hd.le
      refine ⟨by linarith, by linarith, by linarith, by linarith⟩
  unfold ploscina; rw [hl, obmocje (fun y => q / h * |y|) (fun y => e - (e - q) / h * |y|) (by linarith) (by fun_prop) (by fun_prop)]
  · have hc : Continuous fun y : ℝ => e - (e - q) / h * |y| - q / h * |y| := by fun_prop
    rw [← intervalIntegral.integral_add_adjacent_intervals (b := 0) (hc.intervalIntegrable ..) (hc.intervalIntegrable ..)]
    rw [intervalIntegral.integral_congr (g := fun y => e + e / h * y) (a := -h) (b := 0),
      intervalIntegral.integral_congr (g := fun y => e + -(e / h) * y) (a := 0) (b := h)]
    · rw [int_lin, int_lin]; field_simp; ring
    · intro y hy; rw [Set.uIcc_of_le hh.le] at hy; simp only [abs_of_nonneg hy.1]; field_simp; ring
    · intro y hy; rw [Set.uIcc_of_le (by linarith)] at hy; simp only [abs_of_nonpos hy.2]; field_simp; ring
  · rintro y ⟨y0, y1⟩; have : e - (e - q) / h * |y| - q / h * |y| = e * (h - |y|) / h := by field_simp; ring
    have : 0 ≤ e * (h - |y|) / h := by have := sub_pos.2 (abs_lt.2 ⟨y0, y1⟩); have := hq.trans hqe; positivity
    linarith
/-- Dolžina krožnega loka: ∫₀^θ |γ′(t)| dt za γ(t) = r·e^{it}. -/
noncomputable def lok (r θ : ℝ) : ℝ := ∫ t in (0 : ℝ)..θ, ‖deriv (circleMap 0 r) t‖
/-- pomozno – dolžina loka s kotom θ v radianih je rθ -/
theorem lok_dolzina {r : ℝ} (hr : 0 ≤ r) (θ : ℝ) : lok r θ = r * θ := by
  simp [lok, deriv_circleMap, abs_of_nonneg hr, mul_comm]
/-- Krožni izsek s polmerom r in središčnim kotom θ (simetričen glede na realno os). -/
def Izsek (r θ : ℝ) : Set ℂ := {z | ‖z‖ < r ∧ |z.arg| < θ / 2}
/-- pomozno – ploščina izseka s kotom θ v radianih je r²θ/2 -/
theorem izsek_ploscina {r θ : ℝ} (hr : 0 ≤ r) (h0 : 0 ≤ θ) (h1 : θ ≤ 2 * π) :
    (volume (Izsek r θ)).toReal = r ^ 2 * θ / 2 := by
  have hm : MeasurableSet (Izsek r θ) := by
    have e : Izsek r θ = {z : ℂ | ‖z‖ < r} ∩ {z : ℂ | |z.arg| < θ / 2} := rfl; rw [e]
    exact (measurableSet_lt continuous_norm.measurable measurable_const).inter
      (measurableSet_lt (by fun_prop) measurable_const)
  have k := Complex.lintegral_comp_polarCoord_symm ((Izsek r θ).indicator 1); rw [lintegral_indicator_one hm] at k
  have k2 : ∫⁻ p in polarCoord.target, ENNReal.ofReal p.1 • (Izsek r θ).indicator (1 : ℂ → ENNReal) (Complex.polarCoord.symm p)
      = ∫⁻ p in Set.Ioo 0 r ×ˢ Set.Ioo (-(θ / 2)) (θ / 2), ENNReal.ofReal p.1 := by
    rw [← lintegral_indicator (measurableSet_Ioo.prod measurableSet_Ioo),
      ← lintegral_indicator polarCoord.open_target.measurableSet]
    congr 1; ext p
    by_cases hp : p ∈ polarCoord.target
    · rw [Set.indicator_of_mem hp]; have hp' : 0 < p.1 ∧ -π < p.2 ∧ p.2 < π := by simpa [polarCoord] using hp
      have ha : (Complex.polarCoord.symm p).arg = p.2 := by
        rw [Complex.polarCoord_symm_apply]; have := Complex.arg_mul_cos_add_sin_mul_I hp'.1 ⟨hp'.2.1, hp'.2.2.le⟩
        simpa using this
      have hn : ‖Complex.polarCoord.symm p‖ = p.1 := by simp [abs_of_pos hp'.1]
      by_cases hq : p ∈ Set.Ioo 0 r ×ˢ Set.Ioo (-(θ / 2)) (θ / 2)
      · rw [Set.indicator_of_mem hq, Set.indicator_of_mem, Pi.one_apply, smul_eq_mul, mul_one]
        exact ⟨by rw [hn]; exact hq.1.2, by rw [ha]; exact abs_lt.2 hq.2⟩
      · rw [Set.indicator_of_notMem hq, Set.indicator_of_notMem, smul_zero]; rintro ⟨q1, q2⟩
        rw [hn] at q1; rw [ha] at q2; exact hq ⟨⟨hp'.1, q1⟩, abs_lt.1 q2⟩
    · rw [Set.indicator_of_notMem hp, Set.indicator_of_notMem]; rintro ⟨q1, q2⟩; apply hp; simp only [polarCoord]
      exact ⟨q1.1, by have := q2.1; linarith, by have := q2.2; linarith⟩
  rw [k2] at k; rw [← k, Measure.volume_eq_prod, ← Measure.prod_restrict, lintegral_prod _ (by fun_prop)]
  simp only [lintegral_const, Measure.restrict_apply_univ, Real.volume_Ioo]
  rw [lintegral_mul_const _ (by fun_prop), ← ofReal_integral_eq_lintegral_ofReal, ENNReal.toReal_mul,
    ← integral_Ioc_eq_integral_Ioo, ← intervalIntegral.integral_of_le hr]
  · rw [ENNReal.toReal_ofReal (by simp; positivity), ENNReal.toReal_ofReal (by linarith)]; simp; ring
  · exact (continuous_id.integrableOn_Icc).mono_set Set.Ioo_subset_Icc_self
  · exact (ae_restrict_iff' measurableSet_Ioo).2 (Filter.Eventually.of_forall fun x hx => hx.1.le)
/-- pomozno – kot med poltrakoma s smerema x in y -/
theorem kot_exp {x y a b : ℝ} (ha : 0 < a) (hb : 0 < b) (h0 : x ≤ y) (h1 : y ≤ x + π) : InnerProductGeometry.angle ((a :
    ℂ) * Complex.exp (x * Complex.I)) (b * Complex.exp (y * Complex.I)) = y - x := by
  unfold InnerProductGeometry.angle
  rw [norm_mul, norm_mul, Complex.norm_exp_ofReal_mul_I, Complex.norm_exp_ofReal_mul_I, Complex.norm_real,
    Complex.norm_real, Real.norm_of_nonneg ha.le, Real.norm_of_nonneg hb.le, mul_one, mul_one]
  have hi : inner ℝ ((a : ℂ) * Complex.exp (x * Complex.I)) ((b : ℂ) * Complex.exp (y * Complex.I)) =
      a * b * Real.cos (y - x) := by
    rw [Complex.inner, Complex.exp_mul_I, Complex.exp_mul_I, Real.cos_sub]
    simp [← Complex.ofReal_cos, ← Complex.ofReal_sin]; ring
  rw [hi, mul_div_cancel_left₀ _ (by positivity), Real.arccos_cos (by linarith) (by linarith)]
/-- pomozno – polarni zapis v koordinatah -/
theorem exp_koor (m θ : ℝ) : (m : ℂ) * Complex.exp (θ * Complex.I) = ⟨m * Real.cos θ, m * Real.sin θ⟩ := by
  apply Complex.ext <;> simp [Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im]
/-- pomozno – tetiva med točkama krožnice v polarnem zapisu -/
theorem tetiva_exp (S : ℂ) (r x z : ℝ) : circleMap S r x - circleMap S r z = ((2 * r * Real.sin ((z - x) / 2) : ℝ) : ℂ)
    * Complex.exp (((x + z - π) / 2 : ℝ) * Complex.I) := by
  simp only [circleMap]
  rw [exp_koor, exp_koor, exp_koor, add_sub_add_left_eq_sub, show (x + z - π) / 2 = (x + z) / 2 - π / 2 by ring,
    Real.cos_sub_pi_div_two, Real.sin_sub_pi_div_two]
  have c1 := Real.cos_sub_cos x z; have c2 := Real.sin_sub_sin x z
  have c3 : Real.sin ((x - z) / 2) = -Real.sin ((z - x) / 2) := by rw [← Real.sin_neg]; ring_nf
  rw [c3] at c1 c2; apply Complex.ext <;> simp only [Complex.sub_re, Complex.sub_im]
  · linear_combination r * c1
  · linear_combination r * c2
/-- pomozno – obodni kot nad lokom od x do y iz točke z na preostalem loku -/
theorem obodni (S : ℂ) {r x y z : ℝ} (hr : 0 < r) (h1 : x < y) (h2 : y < z) (h3 : z < x + 2 * π) : ∠ (circleMap S r x)
    (circleMap S r z) (circleMap S r y) = (y - x) / 2 := by
  simp only [EuclideanGeometry.angle, vsub_eq_sub]
  have s1 := Real.sin_pos_of_pos_of_lt_pi (x := (z - x) / 2) (by linarith) (by linarith)
  have s2 := Real.sin_pos_of_pos_of_lt_pi (x := (z - y) / 2) (by linarith) (by linarith)
  rw [tetiva_exp, tetiva_exp, kot_exp (by positivity) (by positivity) (by linarith) (by linarith)]; ring
/-- pomozno – vsi trije koti trikotnika s točkami x < y < z < x + 2π na krožnici -/
theorem obodni_koti (S : ℂ) {r x y z : ℝ} (hr : 0 < r) (h1 : x < y) (h2 : y < z) (h3 : z < x + 2 * π) : ∠ (circleMap S r
    x) (circleMap S r z) (circleMap S r y) = (y - x) / 2 ∧ ∠ (circleMap S r y) (circleMap S r x) (circleMap S r z) = (z
    - y) / 2 ∧ ∠ (circleMap S r z) (circleMap S r y) (circleMap S r x) = (x + 2 * π - z) / 2 := by
  refine ⟨obodni S hr h1 h2 h3, ?_, ?_⟩
  · rw [← periodic_circleMap S r x]; exact obodni S hr h2 h3 (by linarith)
  · rw [← periodic_circleMap S r x, ← periodic_circleMap S r y]; exact obodni S hr h3 (by linarith) (by linarith)
/-- pomozno – središčni kot nad lokom od x do y (y − x ≤ π) -/
theorem sredisni (S : ℂ) {r x y : ℝ} (hr : 0 < r) (h1 : x ≤ y) (h2 : y ≤ x + π) : ∠ (circleMap S r x) S (circleMap S r
    y) = y - x := by
  simp only [EuclideanGeometry.angle, vsub_eq_sub, circleMap, add_sub_cancel_left]; exact kot_exp hr hr h1 h2
/-- Obseg štirikotnika: vsota dolžin stranic. -/
noncomputable def obseg {X : Type*} [MetricSpace X] (A B C D : X) : ℝ := dist A B + dist B C + dist C D + dist D A
/-- pomozno – razdalja v ℂ iz koordinat -/
theorem dist_c {z w : ℂ} {d : ℝ} (hd : 0 ≤ d) (h : (z.re - w.re) ^ 2 + (z.im - w.im) ^ 2 = d ^ 2) : dist z w = d := by
  rw [Complex.dist_eq_re_im, h, Real.sqrt_sq hd]

/-! ## 1. Vsota kotov -/
/-- Razlaga 1 in Povzetek: diagonala AC razreže štirikotnik na trikotnika ABC in ACD; če razdeli kota pri A in C
(∠DAB = ∠DAC + ∠CAB, ∠BCD = ∠BCA + ∠ACD), je α + β + γ + δ = 2π (360°).
trditev: MAT-SS-1/stirikotniki-in-krog#vsota-kotov
besedilo: »\alpha + \beta + \gamma + \delta = 360^\circ« -/
theorem vsota_kotov {A B C D : P} (hAC : A ≠ C) (hA : ∠ D A B = ∠ D A C + ∠ C A B)
    (hC : ∠ B C D = ∠ B C A + ∠ A C D) : ∠ D A B + ∠ A B C + ∠ B C D + ∠ C D A = 2 * π := by
  have t1 := EuclideanGeometry.angle_add_angle_add_angle_eq_pi B hAC.symm
  have t2 := EuclideanGeometry.angle_add_angle_add_angle_eq_pi D hAC; rw [hA, hC]
  linarith [EuclideanGeometry.angle_comm C A B, EuclideanGeometry.angle_comm A B C,
    EuclideanGeometry.angle_comm B C A, EuclideanGeometry.angle_comm D A C, EuclideanGeometry.angle_comm A C D,
    EuclideanGeometry.angle_comm C D A]
/-- Razlaga 1: v konveksnem štirikotniku (diagonali se sekata v E) ga vsaka diagonala razreže na trikotnika, AC na ABC in ACD,
BD na DAB in BCD; vsi imajo vsoto kotov π, štirikotnik zato 2π. (Nekonveksni štirikotnik tu ni dokazan.)
trditev: MAT-SS-1/stirikotniki-in-krog#vsota-konveksni
besedilo: »Vsaj ena od diagonal ga razreže na dva trikotnika (pri konveksnem štirikotniku, torej brez udrtega kota, vsaka). Vsak trikotnik ima vsoto kotov $180^\circ$« -/
theorem vsota_konveksni {A B C D E : P} (h1 : Sbtw ℝ A E C) (h2 : Sbtw ℝ B E D) :
    ∠ C A B + ∠ A B C + ∠ B C A = π ∧ ∠ D A C + ∠ A C D + ∠ C D A = π ∧
      ∠ D A B + ∠ A B D + ∠ B D A = π ∧ ∠ B C D + ∠ C D B + ∠ D B C = π ∧
      ∠ D A B + ∠ A B C + ∠ B C D + ∠ C D A = 2 * π := by
  have hBD := h2.left_ne_right; have t3 := EuclideanGeometry.angle_add_angle_add_angle_eq_pi A hBD
  have t4 := EuclideanGeometry.angle_add_angle_add_angle_eq_pi C hBD.symm
  have hAC := h1.left_ne_right; have t1 := EuclideanGeometry.angle_add_angle_add_angle_eq_pi B hAC.symm
  have t2 := EuclideanGeometry.angle_add_angle_add_angle_eq_pi D hAC
  have a1 := angle_add_angle_eq_of_sbtw_of_sameRay (p := A) h2.symm h1.wbtw.sameRay_vsub_left hAC.symm
  have a2 := angle_add_angle_eq_of_sbtw_of_sameRay (p := C) h2 h1.symm.wbtw.sameRay_vsub_left hAC
  have e1 := EuclideanGeometry.angle_comm C A B; have e2 := EuclideanGeometry.angle_comm A B C
  have e3 := EuclideanGeometry.angle_comm B C A; have e4 := EuclideanGeometry.angle_comm D A C
  have e5 := EuclideanGeometry.angle_comm A C D; have e6 := EuclideanGeometry.angle_comm C D A
  have e7 := EuclideanGeometry.angle_comm D A B; have e8 := EuclideanGeometry.angle_comm A B D
  have e9 := EuclideanGeometry.angle_comm B D A; have e10 := EuclideanGeometry.angle_comm B C D
  have e11 := EuclideanGeometry.angle_comm C D B; have e12 := EuclideanGeometry.angle_comm D B C
  refine ⟨by linarith, by linarith, by linarith, by linarith, by linarith⟩
/-- Pomožno: 0 leži strogo med −z in z.
pomozno – orodje za primere izpolnljivosti -/
theorem med_nic {z : ℂ} (hz : z ≠ 0) : Sbtw ℝ (-z) 0 z := by
  have := sbtw_midpoint_of_ne ℝ (show -z ≠ z from fun h => hz (by linear_combination (-1 / 2 : ℂ) * h))
  rwa [show midpoint ℝ (-z) z = 0 by rw [midpoint_eq_smul_add]; simp] at this
example := vsota_konveksni (med_nic one_ne_zero) (med_nic Complex.I_ne_zero)
/-- Razlaga 1: meritev poljubnega štirikotnika da 359°, za 1° manj od 360°.
trditev: MAT-SS-1/stirikotniki-in-krog#meritev-poljuben
besedilo: »poljuben štirikotnik: $88^\circ + 97^\circ + 104^\circ + 70^\circ = 359^\circ$;« -/
theorem meritev_poljuben : (88 : ℝ) + 97 + 104 + 70 = 359 ∧ |(359 : ℝ) - 360| = 1 := by norm_num
/-- Razlaga 1: meritev paralelograma da 361°, za 1° več od 360°.
trditev: MAT-SS-1/stirikotniki-in-krog#meritev-paralelogram
besedilo: »paralelogram: $120^\circ + 60^\circ + 119^\circ + 62^\circ = 361^\circ$;« -/
theorem meritev_paralelogram : (120 : ℝ) + 60 + 119 + 62 = 361 ∧ |(361 : ℝ) - 360| = 1 := by norm_num
/-- Razlaga 1: meritev kvadrata da natanko 360°.
trditev: MAT-SS-1/stirikotniki-in-krog#meritev-kvadrat
besedilo: »kvadrat: $90^\circ + 90^\circ + 90^\circ + 90^\circ = 360^\circ$.« -/
theorem meritev_kvadrat : (90 : ℝ) + 90 + 90 + 90 = 360 := by norm_num
/-- Razlaga 1: izmerjene vsote 88 + 97 + 104 + 70 = 359, 120 + 60 + 119 + 62 = 361, 4·90 = 360.
trditev: MAT-SS-1/stirikotniki-in-krog#meritve
besedilo: »poljuben štirikotnik: $88^\circ + 97^\circ + 104^\circ + 70^\circ = 359^\circ$; - paralelogram: $120^\circ + 60^\circ + 119^\circ + 62^\circ = 361^\circ$; - kvadrat: $90^\circ + 90^\circ + 90^\circ + 90^\circ = 360^\circ$.« -/
theorem meritve : (88 : ℝ) + 97 + 104 + 70 = 359 ∧ (120 : ℝ) + 60 + 119 + 62 = 361 ∧
    (90 : ℝ) + 90 + 90 + 90 = 360 := by norm_num

/-! ## 2. Paralelogram, pravokotnik, romb, kvadrat, trapez, deltoid -/
/-- Razlaga 2 (paralelogram): ABCD z B − A = C − D ima enaki nasprotni stranici, diagonali se razpolavljata
(skupno razpolovišče), in obratno: če se diagonali razpolavljata, je ABCD paralelogram.
trditev: MAT-SS-1/stirikotniki-in-krog#paralelogram
besedilo: »Diagonali paralelograma se razpolavljata.« -/
theorem paralelogram (A B C D : V) :
    (B - A = C - D → ‖B - A‖ = ‖C - D‖ ∧ ‖C - B‖ = ‖D - A‖ ∧ midpoint ℝ A C = midpoint ℝ B D) ∧
      (midpoint ℝ A C = midpoint ℝ B D → B - A = C - D) := by
  constructor
  · intro h
    have h2 : C - B = D - A := by
      have : C = B - A + D := by rw [h]; abel
      rw [this]; abel
    refine ⟨by rw [h], by rw [h2], ?_⟩
    simp only [midpoint_eq_smul_add, invOf_eq_inv]
    have : A + C = B + D := by
      have : C = B - A + D := by rw [h]; abel
      rw [this]; abel
    rw [this]
  · intro h; simp only [midpoint_eq_smul_add, invOf_eq_inv] at h
    have h' : A + C = B + D := by
      have := congrArg (fun x => (2 : ℝ) • x) h
      simpa [smul_smul] using this
    have : B = A + C - D := by rw [h']; abel
    rw [this]; abel
example := (paralelogram (0 : ℂ) 2 (3 + Complex.I) (1 + Complex.I)).2
  ((paralelogram (0 : ℂ) 2 (3 + Complex.I) (1 + Complex.I)).1 (by ring)).2.2
/-- Razlaga 2 (paralelogram, koti): pri u = B − A, w = D − A in C = A + u + w sta nasprotna kota enaka
(∠DAB = ∠BCD), sosednja pa se dopolnjujeta do π (∠DAB + ∠ABC = π).
trditev: MAT-SS-1/stirikotniki-in-krog#paralelogram-koti
besedilo: »nasprotna kota enaka, sosednja kota se dopolnjujeta do $180^\circ$« -/
theorem paralelogram_koti (A u w : V) :
    ∠ (A + w) A (A + u) = ∠ (A + u) (A + u + w) (A + w) ∧ ∠ (A + w) A (A + u) + ∠ A (A + u) (A + u + w) = π := by
  simp only [EuclideanGeometry.angle, vsub_eq_sub]
  constructor
  · rw [show A + w - A = w by abel, show A + u - A = u by abel, show A + u - (A + u + w) = -w by abel,
      show A + w - (A + u + w) = -u by abel, InnerProductGeometry.angle_neg_neg,
      InnerProductGeometry.angle_comm]
  · rw [show A + w - A = w by abel, show A + u - A = u by abel, show A - (A + u) = -u by abel,
      show A + u + w - (A + u) = w by abel, InnerProductGeometry.angle_neg_left, InnerProductGeometry.angle_comm u w]
    ring
/-- Razlaga 2 (pravokotnik): v paralelogramu s pravim kotom pri A (⟪u, w⟫ = 0) sta diagonali enako dolgi in
|AC|² = a² + b²; Premisli (mizarjev trik): paralelogram z enako dolgima diagonalama ima pravi kot.
trditev: MAT-SS-1/stirikotniki-in-krog#pravokotnik
besedilo: »Med paralelogrami imajo enako dolgi diagonali le pravokotniki, zato so vsi vogali pravi.« -/
theorem pravokotnik (u w : V) :
    (inner ℝ u w = 0 → ‖u + w‖ = ‖w - u‖ ∧ ‖u + w‖ ^ 2 = ‖u‖ ^ 2 + ‖w‖ ^ 2) ∧
      (‖u + w‖ = ‖w - u‖ → inner ℝ u w = 0) := by
  have e1 : ‖u + w‖ ^ 2 = ‖u‖ ^ 2 + 2 * inner ℝ u w + ‖w‖ ^ 2 := norm_add_sq_real u w
  have e2 : ‖w - u‖ ^ 2 = ‖w‖ ^ 2 - 2 * inner ℝ w u + ‖u‖ ^ 2 := norm_sub_sq_real w u; rw [real_inner_comm u w] at e2
  constructor
  · intro h; refine ⟨?_, by rw [e1, h]; ring⟩
    have : ‖u + w‖ ^ 2 = ‖w - u‖ ^ 2 := by rw [e1, e2, h]; ring
    exact (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp this
  · intro h; have : ‖u + w‖ ^ 2 = ‖w - u‖ ^ 2 := by rw [h]
    linarith
/-- Razlaga 3 in Povzetek: diagonala pravokotnika je √(a² + b²), diagonala kvadrata a√2 (a ≥ 0).
trditev: MAT-SS-1/stirikotniki-in-krog#diagonala
besedilo: »Diagonala kvadrata je $a\sqrt{2}$, pravokotnika $\sqrt{a^2 + b^2}$.« -/
theorem diagonala (u w : V) (h : inner ℝ u w = 0) :
    ‖u + w‖ = √(‖u‖ ^ 2 + ‖w‖ ^ 2) ∧ (‖u‖ = ‖w‖ → ‖u + w‖ = ‖u‖ * √2) := by
  have e := ((pravokotnik u w).1 h).2; have h1 : ‖u + w‖ = √(‖u‖ ^ 2 + ‖w‖ ^ 2) := by rw [← e, sqrt_kv (norm_nonneg _)]
  refine ⟨h1, fun hn => ?_⟩
  rw [h1, hn, show ‖w‖ ^ 2 + ‖w‖ ^ 2 = ‖w‖ ^ 2 * 2 by ring, Real.sqrt_mul (sq_nonneg _), sqrt_kv (norm_nonneg _)]
/-- Razlaga 2 (romb): v paralelogramu z enakima stranicama (‖u‖ = ‖w‖) sta diagonali u + w in w − u pravokotni,
diagonala AC razpolavlja kot pri A (∠(u, u + w) = ∠(w, u + w)), in Razlaga 3: a² = (e/2)² + (f/2)².
trditev: MAT-SS-1/stirikotniki-in-krog#romb
besedilo: »**romb**: paralelogram z enakimi stranicami. Diagonali sta pravokotni« -/
theorem romb (u w : V) (h : ‖u‖ = ‖w‖) :
    inner ℝ (u + w) (w - u) = 0 ∧
      InnerProductGeometry.angle u (u + w) = InnerProductGeometry.angle w (u + w) ∧
      ‖u‖ ^ 2 = (‖u + w‖ / 2) ^ 2 + (‖w - u‖ / 2) ^ 2 := by
  refine ⟨?_, ?_, ?_⟩
  · rw [inner_add_left, inner_sub_right, inner_sub_right, real_inner_self_eq_norm_sq,
      real_inner_self_eq_norm_sq, real_inner_comm w u, h]; ring
  · unfold InnerProductGeometry.angle
    rw [inner_add_right, inner_add_right, real_inner_self_eq_norm_sq, real_inner_self_eq_norm_sq,
      real_inner_comm w u, h]
    ring_nf
  · have e1 : ‖u + w‖ ^ 2 = ‖u‖ ^ 2 + 2 * inner ℝ u w + ‖w‖ ^ 2 := norm_add_sq_real u w
    have e2 : ‖w - u‖ ^ 2 = ‖w‖ ^ 2 - 2 * inner ℝ w u + ‖u‖ ^ 2 := norm_sub_sq_real w u; rw [real_inner_comm u w] at e2
    rw [div_pow, div_pow, e1, e2, h]; ring
example := romb (1 : ℂ) Complex.I (by simp)
/-- Razlaga 2 (kvadrat): kvadrat ima vse lastnosti pravokotnika in romba (enaki in pravokotni diagonali).
trditev: MAT-SS-1/stirikotniki-in-krog#kvadrat
besedilo: »Ima vse lastnosti pravokotnika in romba.« -/
theorem kvadrat (u w : V) (h0 : inner ℝ u w = 0) (h : ‖u‖ = ‖w‖) :
    ‖u + w‖ = ‖w - u‖ ∧ inner ℝ (u + w) (w - u) = 0 :=
  ⟨((pravokotnik u w).1 h0).1, (romb u w h).1⟩
example := (pravokotnik (1 : ℂ) Complex.I).1 (by simp [Complex.inner])
example := (diagonala (1 : ℂ) Complex.I (by simp [Complex.inner])).2 (by simp)
example := kvadrat (1 : ℂ) Complex.I (by simp [Complex.inner]) (by simp)
/-- Razlaga 2 (trapez): pri C − D = t(B − A), t ≥ 0, je srednjica MN (razpolovišči krakov AD in BC) vzporedna
osnovnici AB (N − M = ((1 + t)/2)(B − A)) in dolga (a + c)/2, kjer a = |AB|, c = |DC|.
trditev: MAT-SS-1/stirikotniki-in-krog#srednjica
besedilo: »Srednjica (daljica med središčema krakov) je vzporedna osnovnicama« -/
theorem srednjica (A B C D : V) {t : ℝ} (ht : 0 ≤ t) (h : C - D = t • (B - A)) :
    midpoint ℝ B C - midpoint ℝ A D = ((1 + t) / 2) • (B - A) ∧
      ‖midpoint ℝ B C - midpoint ℝ A D‖ = (‖B - A‖ + ‖C - D‖) / 2 := by
  have e : midpoint ℝ B C - midpoint ℝ A D = ((1 + t) / 2) • (B - A) := by
    simp only [midpoint_eq_smul_add, invOf_eq_inv]; have hC : C = D + t • (B - A) := by rw [← h]; abel
    rw [hC]; module
  refine ⟨e, ?_⟩
  rw [e, h, norm_smul, norm_smul, Real.norm_of_nonneg (by positivity), Real.norm_of_nonneg ht]; ring
example := srednjica (0 : ℂ) 2 (1 + Complex.I) Complex.I (t := 1 / 2) (by norm_num) (by simp)
/-- Razlaga 2 (enakokraki trapez): A = −p, B = p, C = q + hi, D = −q + hi v ℂ ima enaka kraka in enako dolgi
diagonali, in Razlaga 7: točka ki, k = (q² + h² − p²)/(2h), je enako oddaljena od vseh oglišč (je tetiven).
trditev: MAT-SS-1/stirikotniki-in-krog#enakokraki-trapez
besedilo: »enakokraki trapez (enaka kraka, ni paralelogram) ima enako dolgi diagonali« -/
theorem enakokraki_trapez (p q h : ℝ) (hh : h ≠ 0) :
    dist (⟨-p, 0⟩ : ℂ) ⟨-q, h⟩ = dist (⟨p, 0⟩ : ℂ) ⟨q, h⟩ ∧ dist (⟨-p, 0⟩ : ℂ) ⟨q, h⟩ = dist (⟨p, 0⟩ : ℂ) ⟨-q, h⟩ ∧
      let O : ℂ := ⟨0, (q ^ 2 + h ^ 2 - p ^ 2) / (2 * h)⟩
      dist O ⟨-p, 0⟩ = dist O ⟨p, 0⟩ ∧ dist O ⟨p, 0⟩ = dist O ⟨q, h⟩ ∧ dist O ⟨q, h⟩ = dist O ⟨-q, h⟩ := by
  refine ⟨?_, ?_, ?_⟩
  · rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; ring_nf
  · rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; ring_nf
  · intro O; refine ⟨?_, ?_, ?_⟩
    all_goals (rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; congr 1; simp [O])
    field_simp; ring
example := enakokraki_trapez 12 5 17 (by norm_num)
/-- Razlaga 7 (pravokotnik je tetiven): vsa oglišča A, A + u, A + u + w, A + w so enako oddaljena od razpolovišča
diagonale (središča očrtane krožnice, R = d/2), če je ⟪u, w⟫ = 0.
trditev: MAT-SS-1/stirikotniki-in-krog#pravokotnik-tetiven
besedilo: »Obe diagonali sta premera očrtane krožnice (obrat Talesovega izreka: pravi kot stoji nad diagonalo).« -/
theorem pravokotnik_tetiven (A u w : V) (h : inner ℝ u w = 0) :
    let O := midpoint ℝ A (A + u + w)
    dist O A = ‖u + w‖ / 2 ∧ dist O (A + u) = ‖u + w‖ / 2 ∧ dist O (A + u + w) = ‖u + w‖ / 2 ∧
      dist O (A + w) = ‖u + w‖ / 2 := by
  intro O
  have hO : O = A + (1 / 2 : ℝ) • (u + w) := by
    simp only [O, midpoint_eq_smul_add, invOf_eq_inv]; module
  have hn : ‖u - w‖ = ‖u + w‖ := by
    have := ((pravokotnik u w).1 h).1; rw [this, ← norm_neg]; congr 1; abel
  rw [hO]; simp only [dist_eq_norm]; refine ⟨?_, ?_, ?_, ?_⟩
  · rw [show A + (1 / 2 : ℝ) • (u + w) - A = (1 / 2 : ℝ) • (u + w) by abel, norm_smul]; norm_num; ring
  · rw [show A + (1 / 2 : ℝ) • (u + w) - (A + u) = (-(1 / 2) : ℝ) • (u - w) by module, norm_smul, hn]
    norm_num; ring
  · rw [show A + (1 / 2 : ℝ) • (u + w) - (A + u + w) = (-(1 / 2) : ℝ) • (u + w) by module, norm_smul]
    norm_num; ring
  · rw [show A + (1 / 2 : ℝ) • (u + w) - (A + w) = (1 / 2 : ℝ) • (u - w) by module, norm_smul, hn]
    norm_num; ring
example := pravokotnik_tetiven (0 : ℂ) 1 Complex.I (by simp [Complex.inner])
/-- Razlaga 2 (deltoid): pri |AB| = |AD| in |CB| = |CD| sta diagonali pravokotni, A in C ležita na simetrali
diagonale BD (diagonala AC je simetrala BD).
trditev: MAT-SS-1/stirikotniki-in-krog#deltoid
besedilo: »Diagonali sta pravokotni, ena diagonala je simetrala druge.« -/
theorem deltoid {A B C D : P} (h1 : dist B A = dist D A) (h2 : dist B C = dist D C) :
    inner ℝ (C -ᵥ A) (D -ᵥ B) = 0 ∧ A ∈ AffineSubspace.perpBisector B D ∧
      C ∈ AffineSubspace.perpBisector B D := by
  refine ⟨inner_vsub_vsub_of_dist_eq_of_dist_eq h1 h2, ?_, ?_⟩ <;>
    rw [AffineSubspace.mem_perpBisector_iff_dist_eq']
  · exact h1
  · exact h2
example := deltoid (A := (0 : ℂ)) (B := 1 + Complex.I) (C := 3) (D := 1 - Complex.I)
  (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num)
  (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num)

/-! ## 3. Ploščine (zveze med formulami) -/
/-- Razlaga 3 (tabela): pravokotnik 0, a, a + bi, bi ima ploščino ab.
trditev: MAT-SS-1/stirikotniki-in-krog#s-pravokotnik
besedilo: »pravokotnik | $S = a \cdot b$ |« -/
theorem s_pravokotnik {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : ploscina 0 a ⟨a, b⟩ ⟨0, b⟩ = a * b := by
  have := ploscina_trapez 0 ha ha hb; rw [zero_add] at this; rw [this]; ring
example := s_pravokotnik (a := 9) (b := 12) (by norm_num) (by norm_num)
/-- Razlaga 3 (tabela): kvadrat s stranico a ima ploščino a².
trditev: MAT-SS-1/stirikotniki-in-krog#s-kvadrat
besedilo: »kvadrat | $S = a^2$ |« -/
theorem s_kvadrat {a : ℝ} (ha : 0 < a) : ploscina 0 a ⟨a, a⟩ ⟨0, a⟩ = a ^ 2 := by rw [s_pravokotnik ha ha]; ring
example := s_kvadrat (a := 3) (by norm_num)
/-- Razlaga 3 (tabela): paralelogram z osnovnico a in višino v_a (zamik p poljuben) ima ploščino a·v_a.
trditev: MAT-SS-1/stirikotniki-in-krog#s-paralelogram
besedilo: »paralelogram | $S = a \cdot v_a$ |« -/
theorem s_paralelogram {a v : ℝ} (p : ℝ) (ha : 0 < a) (hv : 0 < v) :
    ploscina 0 a ⟨p + a, v⟩ ⟨p, v⟩ = a * v := by rw [ploscina_trapez p ha ha hv]; ring
example := s_paralelogram (a := 10) (v := 4) 3 (by norm_num) (by norm_num)
/-- Razlaga 3 (tabela): romb s stranico a in višino v (p² + v² = a²) ima ploščino a·v = e·f/2 (e, f diagonali).
trditev: MAT-SS-1/stirikotniki-in-krog#s-romb
besedilo: »romb | $S = \dfrac{e \cdot f}{2}$ ali $a \cdot v$ |« -/
theorem s_romb {a v p : ℝ} (ha : 0 < a) (hv : 0 < v) (h : p ^ 2 + v ^ 2 = a ^ 2) :
    dist (0 : ℂ) a = a ∧ dist (0 : ℂ) ⟨p, v⟩ = a ∧ ploscina 0 a ⟨p + a, v⟩ ⟨p, v⟩ = a * v ∧
      ploscina 0 a ⟨p + a, v⟩ ⟨p, v⟩ = dist (0 : ℂ) ⟨p + a, v⟩ * dist (a : ℂ) ⟨p, v⟩ / 2 := by
  refine ⟨dist_c ha.le (by simp), dist_c ha.le (by simp; linarith), s_paralelogram p ha hv, ?_⟩
  rw [s_paralelogram p ha hv]; have e1 := dist_c_sq (0 : ℂ) ⟨p + a, v⟩; have e2 := dist_c_sq (a : ℂ) ⟨p, v⟩
  simp only [Complex.zero_re, Complex.zero_im, Complex.ofReal_re, Complex.ofReal_im] at e1 e2
  have k : (dist (0 : ℂ) ⟨p + a, v⟩ * dist (a : ℂ) ⟨p, v⟩) ^ 2 = (2 * (a * v)) ^ 2 := by
    rw [mul_pow, e1, e2]; linear_combination (p ^ 2 + v ^ 2 - a ^ 2) * h
  have := (sq_eq_sq₀ (by positivity) (by positivity)).mp k
  linarith
example := s_romb (a := 5) (v := 4) (p := 3) (by norm_num) (by norm_num) (by norm_num)
/-- Razlaga 3 (tabela): trapez z osnovnicama a, c in višino v (poljuben zamik p) ima ploščino (a + c)v/2.
trditev: MAT-SS-1/stirikotniki-in-krog#s-trapez
besedilo: »trapez | $S = \dfrac{(a + c)\, v}{2}$ |« -/
theorem s_trapez {a c v : ℝ} (p : ℝ) (ha : 0 < a) (hc : 0 < c) (hv : 0 < v) :
    ploscina 0 a ⟨p + c, v⟩ ⟨p, v⟩ = (a + c) * v / 2 := ploscina_trapez p ha hc hv
example := s_trapez (a := 14) (c := 8) (v := 4) 3 (by norm_num) (by norm_num) (by norm_num)
/-- Razlaga 3 (tabela): konveksni deltoid z diagonalama e (simetrala) in f ima ploščino ef/2.
trditev: MAT-SS-1/stirikotniki-in-krog#s-deltoid
besedilo: »deltoid | $S = \dfrac{e \cdot f}{2}$ |« -/
theorem s_deltoid {e f q : ℝ} (hq : 0 < q) (hqe : q < e) (hf : 0 < f) :
    dist (0 : ℂ) ⟨q, -(f / 2)⟩ = dist (0 : ℂ) ⟨q, f / 2⟩ ∧ dist (e : ℂ) ⟨q, -(f / 2)⟩ = dist (e : ℂ) ⟨q, f / 2⟩ ∧
      dist (0 : ℂ) e = e ∧ dist (⟨q, -(f / 2)⟩ : ℂ) ⟨q, f / 2⟩ = f ∧
      ploscina 0 ⟨q, -(f / 2)⟩ e ⟨q, f / 2⟩ = e * f / 2 := by
  refine ⟨?_, ?_, dist_c (hq.trans hqe).le (by simp), dist_c hf.le (by simp; ring), ?_⟩
  · rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; simp
  · rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; simp
  · rw [ploscina_deltoid hq hqe (by positivity)]; ring
example := s_deltoid (e := 5) (f := 4) (q := 1) (by norm_num) (by norm_num) (by norm_num)
/-- Razlaga 3 (obsegi): paralelogram (in pravokotnik) 2(a + b), z enakima stranicama (romb, kvadrat) 4a, deltoid z |AB| =
|AD|, |CB| = |CD| 2(|AB| + |BC|), trapez vsota vseh štirih stranic.
trditev: MAT-SS-1/stirikotniki-in-krog#obsegi
besedilo: »Obseg: pravokotnik, paralelogram in deltoid imajo $o = 2(a + b)$, kvadrat in romb $o = 4a$, trapez $o = a + b + c + d$.« -/
theorem obsegi (A u w : ℂ) {K L M N : P} (h1 : dist K L = dist K N) (h2 : dist M L = dist M N) : obseg A (A + u) (A + u
    + w) (A + w) = 2 * (‖u‖ + ‖w‖) ∧ (‖u‖ = ‖w‖ → obseg A (A + u) (A + u + w) (A + w) = 4 * ‖u‖) ∧ obseg K L M N = 2 *
    (dist K L + dist L M) ∧ ∀ X Y Z T : P, obseg X Y Z T = dist X Y + dist Y Z + dist Z T + dist T X := by
  have e : obseg A (A + u) (A + u + w) (A + w) = 2 * (‖u‖ + ‖w‖) := by
    simp only [obseg, dist_eq_norm]
    rw [show A - (A + u) = -u by abel, show A + u - (A + u + w) = -w by abel,
      show A + u + w - (A + w) = u by abel, show A + w - A = w by abel, norm_neg, norm_neg]; ring
  refine ⟨e, fun h => by rw [e, ← h]; ring, ?_, fun _ _ _ _ => rfl⟩
  simp only [obseg]; rw [dist_comm L M, h2, dist_comm N K, ← h1]; ring
example := (obsegi (0 : ℂ) 1 Complex.I (K := (0 : ℂ)) (L := ⟨1, 1⟩) (M := 3) (N := ⟨1, -1⟩)
  (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num)
  (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num)).2.1 (by simp)
/-- Razlaga 3: srednjica m = (a + c)/2, zato je S = (a + c)v/2 = m·v; obsegi 2(a + b), 4a.
trditev: MAT-SS-1/stirikotniki-in-krog#trapez-srednjica
besedilo: »Srednjica trapeza je $m = \dfrac{a + c}{2}$, zato je $S = m \cdot v$.« -/
theorem trapez_srednjica (a c v : ℝ) : (a + c) * v / 2 = ((a + c) / 2) * v := by ring
/-- Razlaga 3 (enakokraki trapez): v² = b² − ((a − c)/2)²: višina iz Pitagore v trikotniku s kateto (a − c)/2.
trditev: MAT-SS-1/stirikotniki-in-krog#trapez-visina
besedilo: »višina iz Pitagorovega izreka: $v^2 = b^2 - \left(\dfrac{a - c}{2}\right)^2$« -/
theorem trapez_visina (a c b v : ℝ) (hv : 0 ≤ v) (h : v ^ 2 + ((a - c) / 2) ^ 2 = b ^ 2) :
    v = √(b ^ 2 - ((a - c) / 2) ^ 2) := by
  rw [← h, add_sub_cancel_right, sqrt_kv hv]
example := trapez_visina 14 8 5 4 (by norm_num) (by norm_num)

/-! ## 4.–6. Krog, lok, izsek, tangenta, obodni kot -/
/-- Razlaga 4: tetiva AB ni daljša od 2r; dolžino 2r ima natanko tedaj, ko je središče S njeno razpolovišče.
trditev: MAT-SS-1/stirikotniki-in-krog#najdaljsa-tetiva
besedilo: »Tetiva je daljica med dvema točkama krožnice, premer je najdaljša tetiva ($d = 2r$)« -/
theorem najdaljsa_tetiva {A B S : P} {r : ℝ} (hA : dist A S = r) (hB : dist B S = r) : dist A B ≤ 2 * r ∧ (dist A B = 2
    * r ↔ S = midpoint ℝ A B) := by
  have hB' : dist S B = r := by rw [dist_comm, hB]
  refine ⟨by linarith [dist_triangle A S B], fun h => ?_, fun h => ?_⟩
  · exact eq_midpoint_of_dist_eq_half (by linarith) (by linarith)
  · rw [h, dist_left_midpoint (𝕜 := ℝ)] at hA; norm_num at hA; linarith
example := najdaljsa_tetiva (A := (1 : ℂ)) (B := Complex.I) (S := 0) (r := 1) (by simp) (by simp)
/-- Razlaga 4 in Povzetek: ploščina kroga s polmerom r ≥ 0 (Lebesgueova mera zaprtega kroga v ℂ) je πr².
trditev: MAT-SS-1/stirikotniki-in-krog#ploscina-kroga
besedilo: »$S = \pi r^2$«
besedilo-kratko: formula za ploščino kroga; daljši citat (»$o = 2\pi r, \qquad S = \pi r^2$«) bi vključil obseg, ki ga izrek ne dokaže -/
theorem ploscina_kroga (a : ℂ) (r : ℝ) (hr : 0 ≤ r) : (volume (Metric.closedBall a r)).toReal = π * r ^ 2 := by
  rw [Complex.volume_closedBall, ENNReal.toReal_mul, ENNReal.toReal_pow, ENNReal.toReal_ofReal hr]; simp [mul_comm]
example := ploscina_kroga 0 9 (by norm_num)
/-- Razlaga 4: dolžina krožnice (lok s kotom 2π) je 2πr, ploščina kroga πr².
trditev: MAT-SS-1/stirikotniki-in-krog#krog
besedilo: »$$o = 2\pi r, \qquad S = \pi r^2$$« -/
theorem krog (S : ℂ) {r : ℝ} (hr : 0 ≤ r) : lok r (2 * π) = 2 * π * r ∧ (volume (Metric.closedBall S r)).toReal = π * r
    ^ 2 :=
  ⟨by rw [lok_dolzina hr]; ring, ploscina_kroga S r hr⟩
example := krog 0 (r := 9) (by norm_num)
/-- Povzetek: obseg 2πr in ploščina πr²; cel krog je izsek s kotom 360°, zato ima enako ploščino.
trditev: MAT-SS-1/stirikotniki-in-krog#krog-povzetek
besedilo: »$$o = 2\pi r \qquad S = \pi r^2$$« -/
theorem krog_povzetek {r : ℝ} (hr : 0 ≤ r) : lok r (360 * π / 180) = 2 * π * r ∧ (volume (Izsek r (360 * π /
    180))).toReal = π * r ^ 2 := by
  rw [lok_dolzina hr, izsek_ploscina hr (by positivity) (by linarith)]; constructor <;> ring
example := krog_povzetek (r := 9) (by norm_num)
/-- Ponovitev: obseg 2πr in ploščina πr² (vsak polmer, vsako središče).
trditev: MAT-SS-1/stirikotniki-in-krog#krog-ponovitev
besedilo: »krog $o = 2\pi r$, $S = \pi r^2$ (na pamet)« -/
theorem krog_ponovitev (S : ℂ) (r : ℝ) (hr : 0 ≤ r) :
    lok r (2 * π) = 2 * π * r ∧ (volume (Metric.closedBall S r)).toReal = π * r ^ 2 := krog S hr
example := krog_ponovitev 0 9 (by norm_num)
/-- Razlaga 5: lok s središčnim kotom α° (0 ≤ α ≤ 360) je dolg πrα/180, izsek ima ploščino πr²α/360.
trditev: MAT-SS-1/stirikotniki-in-krog#lok-izsek-mera
besedilo: »$$l = \frac{\pi r \alpha}{180^\circ}, \qquad S_{\text{izs}} = \frac{\pi r^2 \alpha}{360^\circ}$$« -/
theorem lok_izsek_mera {r α : ℝ} (hr : 0 ≤ r) (h0 : 0 ≤ α) (h1 : α ≤ 360) :
    lok r (α * π / 180) = π * r * α / 180 ∧ (volume (Izsek r (α * π / 180))).toReal = π * r ^ 2 * α / 360 := by
  have hp := pi_pos; rw [lok_dolzina hr, izsek_ploscina hr (by positivity) (by nlinarith)]; constructor <;> ring
example := lok_izsek_mera (r := 9) (α := 80) (by norm_num) (by norm_num) (by norm_num)
/-- Povzetek: dolžina loka s kotom α°.
trditev: MAT-SS-1/stirikotniki-in-krog#lok-povzetek
besedilo: »$$l = \dfrac{\pi r \alpha}{180^\circ}$$« -/
theorem lok_povzetek {r : ℝ} (hr : 0 ≤ r) (α : ℝ) : lok r (α * π / 180) = π * r * α / 180 := by
  rw [lok_dolzina hr]; ring
example := lok_povzetek (r := 9) (by norm_num) 80
/-- Povzetek: ploščina izseka s kotom α° (0 ≤ α ≤ 360).
trditev: MAT-SS-1/stirikotniki-in-krog#izsek-povzetek
besedilo: »$$S = \dfrac{\pi r^2 \alpha}{360^\circ}$$« -/
theorem izsek_povzetek {r α : ℝ} (hr : 0 ≤ r) (h0 : 0 ≤ α) (h1 : α ≤ 360) :
    (volume (Izsek r (α * π / 180))).toReal = π * r ^ 2 * α / 360 := (lok_izsek_mera hr h0 h1).2
example := izsek_povzetek (r := 9) (α := 80) (by norm_num) (by norm_num) (by norm_num)
/-- Ponovitev: dolžina loka in ploščina izseka s kotom α° (0 ≤ α ≤ 360).
trditev: MAT-SS-1/stirikotniki-in-krog#lok-izsek-ponovitev
besedilo: »lok $l = \dfrac{\pi r \alpha}{180^\circ}$, izsek $S = \dfrac{\pi r^2 \alpha}{360^\circ}$ (na pamet)« -/
theorem lok_izsek_ponovitev {r α : ℝ} (hr : 0 ≤ r) (h0 : 0 ≤ α) (h1 : α ≤ 360) : lok r (α * π / 180) = π * r * α / 180 ∧
    (volume (Izsek r (α * π / 180))).toReal = π * r ^ 2 * α / 360 := lok_izsek_mera hr h0 h1
example := lok_izsek_ponovitev (r := 9) (α := 80) (by norm_num) (by norm_num) (by norm_num)
/-- Razlaga 5 in Povzetek: lok je delež α/360 obsega 2πr, izsek delež α/360 ploščine πr²:
(α/360)·2πr = πrα/180 in (α/360)·πr² = πr²α/360.
trditev: MAT-SS-1/stirikotniki-in-krog#lok-izsek
besedilo: »Lok je delež $\dfrac{\alpha}{360^\circ}$ krožnice, izsek pa enak delež kroga. Pri loku se $2$ iz $2\pi r$ pokrajša s $360^\circ$ v $180^\circ$: $$l = \frac{\pi r \alpha}{180^\circ}, \qquad S_{\text{izs}} = \frac{\pi r^2 \alpha}{360^\circ}$$« -/
theorem lok_izsek (r α : ℝ) : α / 360 * (2 * π * r) = π * r * α / 180 ∧ α / 360 * (π * r ^ 2) = π * r ^ 2 * α / 360 := by
  constructor <;> ring
/-- Razlaga 4: premer je dvakratni polmer: točki S + v in S − v (‖v‖ = r) sta na krožnici in |PQ| = 2r.
trditev: MAT-SS-1/stirikotniki-in-krog#premer
besedilo: »($d = 2r$)«
besedilo-kratko: »premer je najdaljša tetiva« izrek ne dokaže, zato le zapis d = 2r -/
theorem premer (S v : V) : dist (S + v) S = ‖v‖ ∧ dist (S - v) S = ‖v‖ ∧ dist (S + v) (S - v) = 2 * ‖v‖ := by
  simp only [dist_eq_norm]; refine ⟨by simp, by simp, ?_⟩
  rw [show S + v - (S - v) = (2 : ℝ) • v by module, norm_smul]; norm_num
/-- Razlaga 4: premica skozi točko T krožnice (|ST| = r), pravokotna na polmer ST (⟪T − S, v⟫ = 0, v ≠ 0), ima s
krožnico eno samo skupno točko T: |S − (T + tv)|² = r² + t²‖v‖² > r² za t ≠ 0.
pomozno – lekcija pove smer »tangenta je pravokotna na polmer«; izrek dokaže obrat (pravokotnica na polmer ima s krožnico eno samo skupno točko) -/
theorem tangenta (S T v : V) (hv : v ≠ 0) (h : inner ℝ (T - S) v = 0) (t : ℝ) :
    ‖T + t • v - S‖ = ‖T - S‖ ↔ t = 0 := by
  constructor
  · intro he
    have e : ‖T + t • v - S‖ ^ 2 = ‖T - S‖ ^ 2 + t ^ 2 * ‖v‖ ^ 2 := by
      rw [show T + t • v - S = (T - S) + t • v by abel, norm_add_sq_real, inner_smul_right, h, norm_smul,
        Real.norm_eq_abs, mul_pow, sq_abs]; ring
    rw [he] at e; have hv' : 0 < ‖v‖ ^ 2 := by positivity
    have : t ^ 2 * ‖v‖ ^ 2 = 0 := by linarith
    rcases mul_eq_zero.mp this with h0 | h0
    · exact pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h0
    · linarith
  · rintro rfl; simp
/-- Predpostavke trditve `tangenta` se dajo izpolniti (S = 0, T = 1, v = i v ℂ). -/
example : (Complex.I : ℂ) ≠ 0 ∧ inner ℝ ((1 : ℂ) - 0) Complex.I = 0 := ⟨Complex.I_ne_zero, by simp [Complex.inner]⟩
/-- Razlaga 6, Ustno vprašanje 1, Bolj natančno (obodni kot je polovica središčnega): S je središče
(|SA| = |SB| = |SC|), D je drugo presečišče premice CS s krožnico (S strogo med C in D), S leži znotraj kota ACB
in znotraj kota ASB. Potem je ∠ASB = 2·∠ACB.
trditev: MAT-SS-1/stirikotniki-in-krog#obodni-kot
besedilo: »Središčni kot je torej $\alpha = 2(\varphi_1 + \varphi_2) = 2\varphi$.« -/
theorem obodni_kot {A B C D S : P} (hA : dist S A = dist S C) (hB : dist S B = dist S C) (hD : Sbtw ℝ C S D)
    (hC : ∠ A C B = ∠ A C S + ∠ S C B) (hS : ∠ A S B = ∠ A S D + ∠ D S B) : ∠ A S B = 2 * ∠ A C B := by
  have i1 := EuclideanGeometry.angle_eq_angle_of_dist_eq hA; have i2 := EuclideanGeometry.angle_eq_angle_of_dist_eq hB
  have z1 := EuclideanGeometry.exterior_angle_eq_angle_add_angle (p₃ := A) D hD.symm
  have z2 := EuclideanGeometry.exterior_angle_eq_angle_add_angle (p₃ := B) D hD.symm
  rw [hS, hC, z1, EuclideanGeometry.angle_comm D S B, z2, i1, i2]
  linarith [EuclideanGeometry.angle_comm S C A, EuclideanGeometry.angle_comm A C S,
    EuclideanGeometry.angle_comm S C B, EuclideanGeometry.angle_comm B C S]
/-- Pomožno: kot med 1 + i in 1 (ter med 1 in 1 − i) v ℂ je π/4.
pomozno – orodje za primer izpolnljivosti (kot π/4 v ℂ) -/
theorem kot_pi4 : InnerProductGeometry.angle ((1 : ℂ) + Complex.I) 1 = π / 4 ∧
    InnerProductGeometry.angle (1 : ℂ) (1 - Complex.I) = π / 4 := by
  have hn1 : ‖(1 : ℂ) + Complex.I‖ = √2 := by
    rw [Complex.norm_eq_sqrt_sq_add_sq]; norm_num
  have hn2 : ‖(1 : ℂ) - Complex.I‖ = √2 := by
    rw [Complex.norm_eq_sqrt_sq_add_sq]; norm_num
  have h2 : (√2 : ℝ) ≠ 0 := by positivity
  have hc : (√2 : ℝ)⁻¹ = Real.cos (π / 4) := by
    rw [Real.cos_pi_div_four]; field_simp; rw [Real.sq_sqrt (by norm_num)]
  unfold InnerProductGeometry.angle; rw [hn1, hn2]; simp only [Complex.inner, norm_one, mul_one, one_mul]; simp
  rw [hc, Real.arccos_cos (by positivity) (by linarith [pi_pos])]
/-- Pomožno: kot med i in 1 + i v ℂ je π/4.
pomozno – orodje za primer izpolnljivosti (kot π/4 v ℂ) -/
theorem kot_pi4' : InnerProductGeometry.angle Complex.I (1 + Complex.I) = π / 4 := by
  have hn1 : ‖(1 : ℂ) + Complex.I‖ = √2 := by
    rw [Complex.norm_eq_sqrt_sq_add_sq]; norm_num
  have hc : (√2 : ℝ)⁻¹ = Real.cos (π / 4) := by
    rw [Real.cos_pi_div_four]; field_simp; rw [Real.sq_sqrt (by norm_num)]
  unfold InnerProductGeometry.angle; rw [hn1]; simp [Complex.inner]
  rw [hc, Real.arccos_cos (by positivity) (by linarith [pi_pos])]
/-- Pomožno: kvadrat A = 0, B = 1, C = 1 + i, D = i v ℂ (diagonala AC razdeli prava kota pri A in C na π/4 + π/4).
pomozno – orodje za primer izpolnljivosti -/
theorem kvadrat_i : (0 : ℂ) ≠ 1 + Complex.I ∧ ∠ Complex.I (0 : ℂ) 1 = ∠ Complex.I (0 : ℂ) (1 + Complex.I) + ∠ (1 + Complex.I) 0 1 ∧
    ∠ (1 : ℂ) (1 + Complex.I) Complex.I = ∠ (1 : ℂ) (1 + Complex.I) 0 + ∠ (0 : ℂ) (1 + Complex.I) Complex.I := by
  have hpi2 : InnerProductGeometry.angle Complex.I 1 = π / 2 :=
    (InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two _ _).mp (by simp [Complex.inner])
  refine ⟨fun h => by simpa using congrArg Complex.re h, ?_, ?_⟩
  · simp only [EuclideanGeometry.angle, vsub_eq_sub, sub_zero]; rw [hpi2, kot_pi4', kot_pi4.1]; ring
  · simp only [EuclideanGeometry.angle, vsub_eq_sub]
    rw [show (1 : ℂ) - (1 + Complex.I) = -Complex.I by ring, show Complex.I - (1 + Complex.I) = -1 by ring,
      show (0 : ℂ) - (1 + Complex.I) = -(1 + Complex.I) by ring, InnerProductGeometry.angle_neg_neg,
      InnerProductGeometry.angle_neg_neg, InnerProductGeometry.angle_neg_neg, hpi2, kot_pi4', kot_pi4.1]
    ring
example := vsota_kotov kvadrat_i.1 kvadrat_i.2.1 kvadrat_i.2.2
/-- Pomožno: S = 0, C = −1, D = 1, A = i, B = −i v ℂ (∠ACS = ∠SCB = π/4, ∠ASD = ∠DSB = π/2).
pomozno – orodje za primer izpolnljivosti (`obodni_kot`, `obodna_enaka` s C' = C, `ustno1`) -/
theorem lega_i : dist (0 : ℂ) Complex.I = dist (0 : ℂ) (-1) ∧ dist (0 : ℂ) (-Complex.I) = dist (0 : ℂ) (-1) ∧
    Sbtw ℝ (-1 : ℂ) 0 1 ∧
    ∠ Complex.I (-1 : ℂ) (-Complex.I) = ∠ Complex.I (-1 : ℂ) 0 + ∠ (0 : ℂ) (-1) (-Complex.I) ∧
    ∠ Complex.I (0 : ℂ) (-Complex.I) = ∠ Complex.I (0 : ℂ) 1 + ∠ (1 : ℂ) 0 (-Complex.I) := by
  have hpi2 : ∀ x y : ℂ, inner ℝ x y = 0 → InnerProductGeometry.angle x y = π / 2 :=
    fun x y h => InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two x y |>.mp h
  refine ⟨by simp, by simp, ?_, ?_, ?_⟩
  · have := sbtw_midpoint_of_ne ℝ (show (-1 : ℂ) ≠ 1 by norm_num)
    rwa [show midpoint ℝ (-1 : ℂ) 1 = 0 by rw [midpoint_eq_smul_add]; simp] at this
  · simp only [EuclideanGeometry.angle, vsub_eq_sub, sub_neg_eq_add, zero_add]
    rw [hpi2 _ _ (by simp [Complex.inner]), add_comm Complex.I 1,
      show -Complex.I + 1 = 1 - Complex.I by ring, kot_pi4.1, kot_pi4.2]
    ring
  · simp only [EuclideanGeometry.angle, vsub_eq_sub, sub_zero]
    rw [InnerProductGeometry.angle_neg_right, InnerProductGeometry.angle_self (Complex.I_ne_zero),
      hpi2 _ _ (by simp [Complex.inner]), hpi2 _ _ (by simp [Complex.inner])]
    ring
example := obodni_kot lega_i.1 lega_i.2.1 lega_i.2.2.1 lega_i.2.2.2.1 lega_i.2.2.2.2
/-- Razlaga 6 (obodni koti nad istim lokom v dokazani legi): dva obodna kota pri C in C' nad lokom AB sta enaka.
pomozno – izrek dokaže enakost obodnih kotov le v legi, ko je središče znotraj obeh kotov; lekcija trdi splošno -/
theorem obodna_enaka {A B C C' D D' S : P} (hA : dist S A = dist S C) (hB : dist S B = dist S C)
    (hD : Sbtw ℝ C S D) (hC : ∠ A C B = ∠ A C S + ∠ S C B) (hS : ∠ A S B = ∠ A S D + ∠ D S B)
    (hA' : dist S A = dist S C') (hB' : dist S B = dist S C') (hD' : Sbtw ℝ C' S D')
    (hC' : ∠ A C' B = ∠ A C' S + ∠ S C' B) (hS' : ∠ A S B = ∠ A S D' + ∠ D' S B) : ∠ A C B = ∠ A C' B := by
  have := obodni_kot hA hB hD hC hS; have := obodni_kot hA' hB' hD' hC' hS'; linarith
/-- Razlaga 6 (splošno, katerakoli lega točke C): A in B sta krajišči loka s središčnim kotom α (0 < α < 2π), C je poljubna
točka preostalega loka. Obodni kot pri C je α/2; kot ∠ASB je pri α ≤ π res α.
trditev: MAT-SS-1/stirikotniki-in-krog#obodni-splosno
besedilo: »**obodni kot je polovica središčnega:** $\varphi = \dfrac{\alpha}{2}$,« -/
theorem obodni_splosno (S : ℂ) {r τ α θ : ℝ} (hr : 0 < r) (h0 : 0 < α) (h1 : α < θ) (h2 : θ < 2 * π) :
    ∠ (circleMap S r τ) (circleMap S r (τ + θ)) (circleMap S r (τ + α)) = α / 2 ∧
      (α ≤ π → ∠ (circleMap S r τ) S (circleMap S r (τ + α)) = α) := by
  refine ⟨?_, fun h => ?_⟩
  · rw [obodni S hr (by linarith) (by linarith) (by linarith)]; ring
  · rw [sredisni S hr (by linarith) (by linarith)]; ring
example := (obodni_splosno 0 (r := 1) (τ := 0) (α := π / 2) (θ := π) (by norm_num) (by positivity)
  (by linarith [pi_pos]) (by linarith [pi_pos])).2 (by linarith [pi_pos])
/-- Razlaga 7: točke A, B, C, D si sledijo po krožnici (x < y < z < t < x + 2π), zato je α + γ = π in β + δ = π.
trditev: MAT-SS-1/stirikotniki-in-krog#tetivni-koti
besedilo: »$$\alpha + \gamma = 180^\circ, \qquad \beta + \delta = 180^\circ$$« -/
theorem tetivni_koti (S : ℂ) {r x y z t : ℝ} (hr : 0 < r) (h1 : x < y) (h2 : y < z) (h3 : z < t) (h4 : t < x + 2 * π) :
    ∠ (circleMap S r t) (circleMap S r x) (circleMap S r y) + ∠ (circleMap S r y) (circleMap S r z) (circleMap S r t) =
    π ∧ ∠ (circleMap S r x) (circleMap S r y) (circleMap S r z) + ∠ (circleMap S r z) (circleMap S r t) (circleMap S r
    x) = π := by
  rw [EuclideanGeometry.angle_comm _ (circleMap S r x), EuclideanGeometry.angle_comm _ (circleMap S r z),
    EuclideanGeometry.angle_comm _ (circleMap S r y), EuclideanGeometry.angle_comm _ (circleMap S r t),
    (obodni_koti S hr (h1.trans h2) h3 h4).1, (obodni_koti S hr h1 h2 (h3.trans h4)).2.2,
    (obodni_koti S hr h1 (h2.trans h3) h4).2.1, (obodni_koti S hr h2 h3 (by linarith)).2.2]
  constructor <;> ring
/-- Pomožno: točke 0, 1, 2, 3 (radiani) si sledijo po krožnici, ker je 3 < 2π.
pomozno – orodje za primere izpolnljivosti -/
theorem stiri_tocke : (0 : ℝ) < 1 ∧ (1 : ℝ) < 2 ∧ (2 : ℝ) < 3 ∧ (3 : ℝ) < 0 + 2 * π :=
  ⟨by norm_num, by norm_num, by norm_num, by linarith [pi_gt_three]⟩
example := tetivni_koti 0 (r := 1) (by norm_num) stiri_tocke.1 stiri_tocke.2.1 stiri_tocke.2.2.1 stiri_tocke.2.2.2
/-- Razlaga 7: 1. pravokotnik ima točko, enako oddaljeno od vseh oglišč; 2. paralelogram (torej tudi romb) z očrtano
krožnico ima pravi kot, tetivni romb je torej kvadrat; 3. trapez z osnovnicama 2p ≠ 2q na razdalji h ≠ 0 (A = −p, B = p,
D = x + hi, C = x + 2q + hi) je tetiven natanko tedaj, ko sta kraka enaka.
trditev: MAT-SS-1/stirikotniki-in-krog#tetivni-vrste
besedilo: »Pravokotnik in enakokraki trapez sta tetivna, romb (razen kvadrata) in neenakokraki trapez nista.« -/
theorem tetivni_vrste (A u w : V) {p q x h : ℝ} (hh : h ≠ 0) (hpq : p ≠ q) (hq : 0 < q) (hp : 0 < p) : (inner ℝ u w = 0
    → ∃ O, dist O A = dist O (A + u) ∧ dist O A = dist O (A + u + w) ∧ dist O A = dist O (A + w)) ∧ ((∃ O, dist O A =
    dist O (A + u) ∧ dist O A = dist O (A + u + w) ∧ dist O A = dist O (A + w)) → inner ℝ u w = 0) ∧ ((∃ O : ℂ, dist O
    ⟨-p, 0⟩ = dist O ⟨p, 0⟩ ∧ dist O ⟨p, 0⟩ = dist O ⟨x + 2 * q, h⟩ ∧ dist O ⟨x + 2 * q, h⟩ = dist O ⟨x, h⟩) ↔ dist
    (⟨-p, 0⟩ : ℂ) ⟨x, h⟩ = dist (⟨p, 0⟩ : ℂ) ⟨x + 2 * q, h⟩) := by
  refine ⟨fun h0 => ?_, ?_, ?_, fun he => ?_⟩
  · have := pravokotnik_tetiven A u w h0
    exact ⟨_, by rw [this.1, this.2.1], by rw [this.1, this.2.2.1], by rw [this.1, this.2.2.2]⟩
  · rintro ⟨O, h1, h2, h3⟩; simp only [dist_eq_norm] at h1 h2 h3
    have k : ∀ v : V, ‖O - (A + v)‖ ^ 2 = ‖O - A‖ ^ 2 - 2 * inner ℝ (O - A) v + ‖v‖ ^ 2 := fun v => by
      rw [show O - (A + v) = (O - A) - v by abel, norm_sub_sq_real]
    have k1 := k u; have k2 := k w; have k3 := k (u + w)
    rw [← h1] at k1; rw [← h3] at k2; rw [← add_assoc, ← h2, inner_add_right, norm_add_sq_real] at k3; linarith
  · rintro ⟨O, h1, h2, h3⟩; have e1 := congrArg (· ^ 2) h1; have e3 := congrArg (· ^ 2) h3
    simp only [dist_c_sq] at e1 e3
    have o1 : O.re = 0 := by
      have : p * O.re = 0 := by linarith
      exact (mul_eq_zero.mp this).resolve_left hp.ne'
    have o3 : x = -q := by
      rw [o1] at e3; have : q * (x + q) = 0 := by linarith
      linarith [(mul_eq_zero.mp this).resolve_left hq.ne']
    rw [o3, Complex.dist_eq_re_im, Complex.dist_eq_re_im]; ring_nf
  · have e := congrArg (· ^ 2) he; simp only [dist_c_sq] at e
    have hx : x = -q := by
      have : (p - q) * (x + q) = 0 := by linarith
      linarith [(mul_eq_zero.mp this).resolve_left (sub_ne_zero.2 hpq)]
    have t := (enakokraki_trapez p q h hh).2.2; rw [hx, show -q + 2 * q = q by ring]
    exact ⟨_, t.1, t.2.1, t.2.2⟩
example := (tetivni_vrste (0 : ℂ) 1 Complex.I (p := 12) (q := 5) (x := -5) (h := 17) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)).2.1 ((tetivni_vrste (0 : ℂ) 1 Complex.I (p := 12) (q := 5) (x := -5) (h := 17)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 (by simp [Complex.inner]))
/-- Razlaga 6 in Razlaga 3 lekcije Trikotnik (Talesov izrek): kot pri C je pravi natanko tedaj, ko C leži na
krožnici s premerom AB; Iz Kot zgodba (kotnik): oglišče pravega kota na robu ⇒ PQ je premer.
trditev: MAT-SS-1/stirikotniki-in-krog#tales
besedilo: »obodni kot nad premerom je pravi ($\alpha = 180^\circ$, zato $\varphi = 90^\circ$)« -/
theorem tales (A B C : P) : ∠ A C B = π / 2 ↔ dist C (midpoint ℝ A B) = dist A B / 2 := by
  rw [EuclideanGeometry.Sphere.angle_eq_pi_div_two_iff_mem_sphere_ofDiameter, EuclideanGeometry.mem_sphere]
  rfl
/-- Razlaga 7 (tangentni štirikotnik): tangentna odseka iz točke P na krožnico sta enako dolga
(|PT|² = |PS|² − r² pri ⟪T − S, P − T⟫ = 0), zato iz a = x + y, b = y + z, c = z + w, d = w + x sledi a + c = b + d.
pomozno – lekcija enakosti tangentnih odsekov ne zapiše (le posledico a + c = b + d) -/
theorem tangentni_odseki (S P T T' : V) (hT : inner ℝ (T - S) (P - T) = 0) (hT' : inner ℝ (T' - S) (P - T') = 0)
    (hr : ‖T - S‖ = ‖T' - S‖) : ‖P - T‖ = ‖P - T'‖ := by
  have e1 : ‖P - S‖ ^ 2 = ‖T - S‖ ^ 2 + ‖P - T‖ ^ 2 := by
    rw [show P - S = (T - S) + (P - T) by abel, norm_add_sq_real, hT]; ring
  have e2 : ‖P - S‖ ^ 2 = ‖T' - S‖ ^ 2 + ‖P - T'‖ ^ 2 := by
    rw [show P - S = (T' - S) + (P - T') by abel, norm_add_sq_real, hT']; ring
  have : ‖P - T‖ ^ 2 = ‖P - T'‖ ^ 2 := by rw [hr] at e1; linarith
  exact (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp this
/-- Predpostavke trditve `tangentni_odseki` se dajo izpolniti (S = 0, T = 1, T' = i, P = 1 + i v ℂ). -/
example : inner ℝ ((1 : ℂ) - 0) ((1 + Complex.I) - 1) = 0 ∧
    inner ℝ (Complex.I - 0) ((1 + Complex.I) - Complex.I) = 0 ∧ ‖(1 : ℂ) - 0‖ = ‖Complex.I - 0‖ := by
  simp [Complex.inner]
/-- Razlaga 7: iz enakih tangentnih odsekov x, y, z, w je a + c = b + d.
pomozno – izrek je le algebrska enakost vsot tangentnih odsekov; trditve o tangentnem štirikotniku (a + c = b + d) ne dokaže -/
theorem pitot (x y z w : ℝ) : (x + y) + (z + w) = (y + z) + (w + x) := by ring
/-- Stranica AB se v svoji točki T dotika krožnice s središčem S in polmerom r: |ST| = r, polmer ST je pravokoten na
stranico. -/
def Dotik (S : V) (r : ℝ) (A B T : V) : Prop :=
  Wbtw ℝ A T B ∧ ‖T - S‖ = r ∧ inner ℝ (T - S) (A - T) = 0 ∧ inner ℝ (T - S) (B - T) = 0
/-- Razlaga 7 in Povzetek (tangentni štirikotnik): dotikališča K, L, M, N; |AB| + |CD| = |BC| + |DA|.
trditev: MAT-SS-1/stirikotniki-in-krog#tangentni
besedilo: »**Tangentni štirikotnik**: $a + c = b + d$.« -/
theorem tangentni {S A B C D K L M N : V} {r : ℝ} (hK : Dotik S r A B K) (hL : Dotik S r B C L) (hM : Dotik S r C D M)
    (hN : Dotik S r D A N) : dist A B + dist C D = dist B C + dist D A := by
  obtain ⟨wK, rK, kA, kB⟩ := hK; obtain ⟨wL, rL, lB, lC⟩ := hL; obtain ⟨wM, rM, mC, mD⟩ := hM
  obtain ⟨wN, rN, nD, nA⟩ := hN; have a := tangentni_odseki S A K N kA nA (rK.trans rN.symm)
  have b := tangentni_odseki S B K L kB lB (rK.trans rL.symm)
  have c := tangentni_odseki S C L M lC mC (rL.trans rM.symm)
  have d := tangentni_odseki S D M N mD nD (rM.trans rN.symm); simp only [← dist_eq_norm] at a b c d
  rw [← wK.dist_add_dist, ← wL.dist_add_dist, ← wM.dist_add_dist, ← wN.dist_add_dist, dist_comm K B, dist_comm L C,
    dist_comm M D, dist_comm N A]
  linarith
/-- Pomožno: stranice kvadrata ±1 ± i se enotske krožnice dotikajo v −i, 1, i, −1.
pomozno – orodje za primere izpolnljivosti -/
theorem dotik_i : Dotik (0 : ℂ) 1 (-1 - Complex.I) (1 - Complex.I) (-Complex.I) ∧ Dotik (0 : ℂ) 1 (1 - Complex.I) (1 +
    Complex.I) 1 ∧ Dotik (0 : ℂ) 1 (1 + Complex.I) (-1 + Complex.I) Complex.I ∧ Dotik (0 : ℂ) 1 (-1 + Complex.I) (-1 -
    Complex.I) (-1) := by
  have m : ∀ A K B : ℂ, K = (A + B) / 2 → Wbtw ℝ A K B := fun A K B h => by
    have := wbtw_midpoint ℝ A B; rwa [show midpoint ℝ A B = K by rw [midpoint_eq_smul_add, h]; simp; ring] at this
  refine ⟨⟨m _ _ _ (by ring), ?_⟩, ⟨m _ _ _ (by ring), ?_⟩, ⟨m _ _ _ (by ring), ?_⟩, ⟨m _ _ _ (by ring), ?_⟩⟩ <;>
    simp [Complex.inner]
example := tangentni dotik_i.1 dotik_i.2.1 dotik_i.2.2.1 dotik_i.2.2.2

/-! ## Rešeni primeri in računi -/
/-- Pomožno: π ≈ 3,141592…3,141593.
pomozno – orodje (meje za π) -/
theorem pi_meje : (3141592 / 1000000 : ℝ) < π ∧ π < 3141593 / 1000000 := by
  constructor
  · have := Real.pi_gt_d6; norm_num at this ⊢; linarith
  · have := Real.pi_lt_d6; norm_num at this ⊢; linarith
/-- Razlaga 6 (tabela in premisli): obodni kot je polovica: 60/2 = 30, 100/2 = 50, 180/2 = 90; nad lokom 140°
je 70°, nad preostalim lokom 360 − 140 = 220, obodni 110°, skupaj 180°.
trditev: MAT-SS-1/stirikotniki-in-krog#razlaga6
besedilo: »Prvi je $70^\circ$, polovica od $140^\circ$. Drugi stoji nad preostalim lokom, ki mu pripada središčni kot $360^\circ - 140^\circ = 220^\circ$, zato meri $110^\circ$. Skupaj imata $180^\circ$.« -/
theorem razlaga6 : (60 : ℝ) / 2 = 30 ∧ (100 : ℝ) / 2 = 50 ∧ (180 : ℝ) / 2 = 90 ∧ (140 : ℝ) / 2 = 70 ∧
    (360 : ℝ) - 140 = 220 ∧ (220 : ℝ) / 2 = 110 ∧ (70 : ℝ) + 110 = 180 := by norm_num
/-- Primer 1: romb e = 12, f = 16: a = √(6² + 8²) = √100 = 10, o = 4·10 = 40, S = 12·16/2 = 96.
trditev: MAT-SS-1/stirikotniki-in-krog#primer1
besedilo: »Odgovor: stranica ploščice je $10\,\text{cm}$, obseg $40\,\text{cm}$, ploščina $96\,\text{cm}^2$.« -/
theorem primer1 : (12 : ℝ) / 2 = 6 ∧ (16 : ℝ) / 2 = 8 ∧ √((6 : ℝ) ^ 2 + 8 ^ 2) = √100 ∧ √(100 : ℝ) = 10 ∧
    (4 : ℝ) * 10 = 40 ∧ (12 : ℝ) * 16 / 2 = 96 := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_, by norm_num, by norm_num⟩
  rw [show (100 : ℝ) = 10 ^ 2 by norm_num, sqrt_kv (by norm_num)]
/-- Primer 1 (formula): romb z diagonalama e, f ima vse stranice enake a, a² = (e/2)² + (f/2)², o = 4a in S = ef/2.
trditev: MAT-SS-1/stirikotniki-in-krog#romb-formule
besedilo: »$a^2 = \left(\dfrac{e}{2}\right)^2 + \left(\dfrac{f}{2}\right)^2$, $\;o = 4a$, $\;S = \dfrac{e \cdot f}{2}$« -/
theorem romb_formule {e f : ℝ} (he : 0 < e) (hf : 0 < f) :
    let A : ℂ := 0; let B : ℂ := ⟨e / 2, -(f / 2)⟩; let C : ℂ := e; let D : ℂ := ⟨e / 2, f / 2⟩
    dist A C = e ∧ dist B D = f ∧ (dist B C = dist A B ∧ dist C D = dist A B ∧ dist D A = dist A B) ∧
      dist A B ^ 2 = (e / 2) ^ 2 + (f / 2) ^ 2 ∧ obseg A B C D = 4 * dist A B ∧ ploscina A B C D = e * f / 2 := by
  intro A B C D; have k : ∀ z w : ℂ, (z.re - w.re) ^ 2 + (z.im - w.im) ^ 2 = (e / 2) ^ 2 + (f / 2) ^ 2 →
      dist z w = √((e / 2) ^ 2 + (f / 2) ^ 2) := fun z w h => by rw [Complex.dist_eq_re_im, h]
  have d1 : dist A B = _ := k A B (by simp [A, B])
  have d2 : dist B C = _ := k B C (by simp [C, B]; ring)
  have d3 : dist C D = _ := k C D (by simp [C, D]; ring)
  have d4 : dist D A = _ := k D A (by simp [D, A])
  have hd := s_deltoid (q := e / 2) (by positivity) (half_lt_self he) hf
  refine ⟨hd.2.2.1, hd.2.2.2.1, ⟨by rw [d2, d1], by rw [d3, d1], by rw [d4, d1]⟩, ?_, ?_, hd.2.2.2.2⟩
  · rw [d1, Real.sq_sqrt (by positivity)]
  · rw [obseg, d1, d2, d3, d4]; ring
example := romb_formule (e := 12) (f := 16) (by norm_num) (by norm_num)
/-- Primer 1, korak 1: v vsakem rombu A, A + u, A + u + w, A + w z diagonalama 12 in 16 se diagonali razpolavljata (skupno
razpolovišče O), sta pravokotni, kateti |AO| = 6 in |BO| = 8 oklepata pravi kot, hipotenuza je stranica romba.
trditev: MAT-SS-1/stirikotniki-in-krog#primer1-korak1
besedilo: »Diagonali se v rombu razpolavljata in sta pravokotni, zato nastane pravokotni trikotnik s katetama $\dfrac{e}{2} = 6\,\text{cm}$ in $\dfrac{f}{2} = 8\,\text{cm}$, njegova hipotenuza je stranica romba.« -/
theorem primer1_korak1 (A u w : V) (h : ‖u‖ = ‖w‖) (he : dist A (A + u + w) = 12) (hf : dist (A + u) (A + w) = 16) :
    let O := midpoint ℝ A (A + u + w)
    O = midpoint ℝ (A + u) (A + w) ∧ inner ℝ (A + u + w - A) (A + w - (A + u)) = 0 ∧ dist A O = 12 / 2 ∧
      dist (A + u) O = 16 / 2 ∧ ∠ A O (A + u) = π / 2 ∧ dist A O ^ 2 + dist (A + u) O ^ 2 = dist A (A + u) ^ 2 := by
  intro O; have hO : O = midpoint ℝ (A + u) (A + w) := by simp only [O, midpoint_eq_smul_add, invOf_eq_inv]; module
  have h0 := (romb u w h).1; have d1 : dist A O = 12 / 2 := by rw [dist_left_midpoint (𝕜 := ℝ), he]; norm_num
  have d2 : dist (A + u) O = 16 / 2 := by rw [hO, dist_left_midpoint (𝕜 := ℝ), hf]; norm_num
  have ha : ∠ A O (A + u) = π / 2 := by
    refine (InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two _ _).mp ?_
    have e1 : A -ᵥ O = (-(1 / 2) : ℝ) • (u + w) := by
      simp only [O, midpoint_eq_smul_add, invOf_eq_inv, vsub_eq_sub]; module
    have e2 : (A + u) -ᵥ O = (-(1 / 2) : ℝ) • (w - u) := by
      simp only [O, midpoint_eq_smul_add, invOf_eq_inv, vsub_eq_sub]; module
    rw [e1, e2, inner_smul_left, inner_smul_right, h0]; simp
  refine ⟨hO, ?_, d1, d2, ha, ?_⟩
  · rw [show A + u + w - A = u + w by abel, show A + w - (A + u) = w - u by abel, h0]
  · have := (EuclideanGeometry.dist_sq_eq_dist_sq_add_dist_sq_iff_angle_eq_pi_div_two A O (A + u)).mpr ha
    rw [pow_two, pow_two, pow_two, this]
example := primer1_korak1 (0 : ℂ) ⟨6, -8⟩ ⟨6, 8⟩ (by rw [Complex.norm_eq_sqrt_sq_add_sq, Complex.norm_eq_sqrt_sq_add_sq]; norm_num)
  (dist_c (by norm_num) (by norm_num)) (dist_c (by norm_num) (by norm_num))
/-- Primer 1 (geometrijsko): romb z diagonalama 12 in 16 (u = 6 − 8i, w = 6 + 8i v ℂ) ima stranico 10.
trditev: MAT-SS-1/stirikotniki-in-krog#primer1-geo
besedilo: »$a = \sqrt{6^2 + 8^2} = \sqrt{100} = 10\,\text{cm}$.« -/
theorem primer1_geo : ‖(⟨6, -8⟩ : ℂ)‖ = 10 ∧ ‖(⟨6, -8⟩ : ℂ)‖ = ‖(⟨6, 8⟩ : ℂ)‖ ∧
    ‖(⟨6, -8⟩ : ℂ) + ⟨6, 8⟩‖ = 12 ∧ ‖(⟨6, 8⟩ : ℂ) - ⟨6, -8⟩‖ = 16 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [Complex.norm_eq_sqrt_sq_add_sq] <;> try rw [Complex.norm_eq_sqrt_sq_add_sq]
  all_goals norm_num
/-- Primer 1, korak 3: obseg romba z diagonalama 12 in 16 (stranica 10) je 4·10 = 40.
trditev: MAT-SS-1/stirikotniki-in-krog#primer1-obseg
besedilo: »Obseg: $o = 4 \cdot 10\,\text{cm} = 40\,\text{cm}$.« -/
theorem primer1_obseg : dist (0 : ℂ) ⟨6, -8⟩ = 10 ∧ obseg (0 : ℂ) ⟨6, -8⟩ 12 ⟨6, 8⟩ = 4 * 10 ∧ (4 : ℝ) * 10 = 40 := by
  have d1 : dist (0 : ℂ) ⟨6, -8⟩ = 10 := dist_c (by norm_num) (by norm_num)
  have d2 : dist (⟨6, -8⟩ : ℂ) 12 = 10 := dist_c (by norm_num) (by norm_num)
  have d3 : dist (12 : ℂ) ⟨6, 8⟩ = 10 := dist_c (by norm_num) (by norm_num)
  have d4 : dist (⟨6, 8⟩ : ℂ) 0 = 10 := dist_c (by norm_num) (by norm_num)
  refine ⟨d1, ?_, by norm_num⟩
  rw [obseg, d1, d2, d3, d4]; norm_num
/-- Primer 1, korak 4: ploščina istega romba je 12·16/2 = 96.
trditev: MAT-SS-1/stirikotniki-in-krog#primer1-ploscina
besedilo: »Ploščina: $S = \dfrac{12\,\text{cm} \cdot 16\,\text{cm}}{2} = 96\,\text{cm}^2$.« -/
theorem primer1_ploscina : ploscina 0 ⟨12 / 2, -(16 / 2)⟩ (12 : ℝ) ⟨12 / 2, 16 / 2⟩ = 12 * 16 / 2 ∧ (12 : ℝ) * 16 / 2 =
    96 :=
  ⟨(romb_formule (e := 12) (f := 16) (by norm_num) (by norm_num)).2.2.2.2.2, by norm_num⟩
/-- Primer 2: x = (14 − 8)/2 = 3, v = √(5² − 3²) = √16 = 4, S = (14 + 8)·4/2 = 44, o = 14 + 5 + 8 + 5 = 32.
trditev: MAT-SS-1/stirikotniki-in-krog#primer2
besedilo: »Odgovor: višina je $4\,\text{cm}$, ploščina $44\,\text{cm}^2$, obseg $32\,\text{cm}$.« -/
theorem primer2 : ((14 : ℝ) - 8) / 2 = 3 ∧ √((5 : ℝ) ^ 2 - 3 ^ 2) = √16 ∧ √(16 : ℝ) = 4 ∧
    ((14 : ℝ) + 8) * 4 / 2 = 44 ∧ (14 : ℝ) + 5 + 8 + 5 = 32 := by
  refine ⟨by norm_num, by norm_num, ?_, by norm_num, by norm_num⟩
  rw [show (16 : ℝ) = 4 ^ 2 by norm_num, sqrt_kv (by norm_num)]
/-- Primer 2, korak 1: enakokraki trapez A = 0, B = 14, C = x + 8 + vi, D = x + vi (v > 0) s krakoma 5: nožišči višin sta x
in x + 8 (vmes pravokotnik s stranico 8), kateti x in 14 − (x + 8) sta enaki (14 − 8)/2 = 3, hipotenuza je 5.
trditev: MAT-SS-1/stirikotniki-in-krog#primer2-korak1
besedilo: »Nastane pravokotnik s stranico $c = 8\,\text{cm}$ in dva skladna pravokotna trikotnika. Vsak ima vodoravno kateto $x = \dfrac{a - c}{2} = \dfrac{14 - 8}{2} = 3\,\text{cm}$ in hipotenuzo $b = 5\,\text{cm}$« -/
theorem primer2_korak1 {x v : ℝ} (h1 : dist (0 : ℂ) ⟨x, v⟩ = 5) (h2 : dist (14 : ℂ) ⟨x + 8, v⟩ = 5) : dist (⟨x, 0⟩ : ℂ)
    ⟨x + 8, 0⟩ = 8 ∧ x = (14 - 8) / 2 ∧ 14 - (x + 8) = (14 - 8) / 2 ∧ ((14 : ℝ) - 8) / 2 = 3 ∧ x ^ 2 + v ^ 2 = 5 ^ 2 ∧
    (14 - (x + 8)) ^ 2 + v ^ 2 = 5 ^ 2 := by
  have e1 := dist_c_sq (0 : ℂ) ⟨x, v⟩; have e2 := dist_c_sq (14 : ℂ) ⟨x + 8, v⟩; rw [h1] at e1; rw [h2] at e2
  simp at e1 e2; have hx : x = 3 := by linarith
  refine ⟨dist_c (by norm_num) (by norm_num), by rw [hx]; norm_num, by rw [hx]; norm_num, by norm_num, by linarith,
    by linarith⟩
example := primer2_korak1 (x := 3) (v := 4) (dist_c (by norm_num) (by norm_num)) (dist_c (by norm_num) (by norm_num))
/-- Primer 2, korak 2: v istem trapezu je višina v = √(5² − 3²) = √16 = 4.
trditev: MAT-SS-1/stirikotniki-in-krog#primer2-visina
besedilo: »Višina: $v = \sqrt{5^2 - 3^2} = \sqrt{16} = 4\,\text{cm}$.« -/
theorem primer2_visina {x v : ℝ} (hv : 0 ≤ v) (h1 : dist (0 : ℂ) ⟨x, v⟩ = 5) (h2 : dist (14 : ℂ) ⟨x + 8, v⟩ = 5) : v =
    √(5 ^ 2 - 3 ^ 2) ∧ √((5 : ℝ) ^ 2 - 3 ^ 2) = √16 ∧ √(16 : ℝ) = 4 := by
  obtain ⟨-, hx, -, h3, h, -⟩ := primer2_korak1 h1 h2; refine ⟨?_, primer2.2.1, primer2.2.2.1⟩
  rw [← h, hx, h3, add_sub_cancel_left, sqrt_kv hv]
example := primer2_visina (x := 3) (v := 4) (by norm_num) (dist_c (by norm_num) (by norm_num))
  (dist_c (by norm_num) (by norm_num))
/-- Primer 2, korak 3: ploščina trapeza 0, 14, 11 + 4i, 3 + 4i je (14 + 8)·4/2 = 44.
trditev: MAT-SS-1/stirikotniki-in-krog#primer2-ploscina
besedilo: »Ploščina: $S = \dfrac{(14 + 8)\,\text{cm} \cdot 4\,\text{cm}}{2} = 44\,\text{cm}^2$.« -/
theorem primer2_ploscina : ploscina 0 (14 : ℝ) ⟨3 + 8, 4⟩ ⟨3, 4⟩ = (14 + 8) * 4 / 2 ∧ ((14 : ℝ) + 8) * 4 / 2 = 44 :=
  ⟨ploscina_trapez 3 (by norm_num) (by norm_num) (by norm_num), by norm_num⟩
/-- Primer 2, korak 4: obseg istega trapeza je 14 + 5 + 8 + 5 = 32.
trditev: MAT-SS-1/stirikotniki-in-krog#primer2-obseg
besedilo: »Obseg: $o = 14 + 5 + 8 + 5 = 32\,\text{cm}$.« -/
theorem primer2_obseg : obseg (0 : ℂ) 14 ⟨11, 4⟩ ⟨3, 4⟩ = 14 + 5 + 8 + 5 ∧ (14 : ℝ) + 5 + 8 + 5 = 32 := by
  refine ⟨?_, by norm_num⟩
  rw [obseg, dist_c (d := 14) (by norm_num) (by norm_num), dist_c (d := 5) (by norm_num) (by norm_num),
    dist_c (d := 8) (by norm_num) (by norm_num), dist_c (d := 5) (by norm_num) (by norm_num)]
/-- Primer 3 (formule): A, B krajišči loka α° (0 < α < 180), C na večjem, D na manjšem loku AB: φ = α/2, φ + ∠ADB = 180°,
lok πrα/180, izsek πr²α/360.
trditev: MAT-SS-1/stirikotniki-in-krog#primer3-formule
besedilo: »$\varphi = \dfrac{\alpha}{2}$, $\;\varphi + \angle ADB = 180^\circ$, $\;l = \dfrac{\pi r \alpha}{180^\circ}$, $\;S_{\text{izs}} = \dfrac{\pi r^2 \alpha}{360^\circ}$« -/
theorem primer3_formule (S : ℂ) {r α θ δ : ℝ} (hr : 0 < r) (hα : α < 180) (h1 : α * π / 180 < θ)
    (h2 : θ < 2 * π) (h3 : 0 < δ) (h4 : δ < α * π / 180) :
    let A := circleMap S r 0; let B := circleMap S r (α * π / 180)
    let C := circleMap S r θ; let D := circleMap S r δ
    ∠ A S B = α * π / 180 ∧ ∠ A C B = α * π / 180 / 2 ∧ ∠ A C B + ∠ A D B = π ∧
      lok r (α * π / 180) = π * r * α / 180 ∧ (volume (Izsek r (α * π / 180))).toReal = π * r ^ 2 * α / 360 := by
  intro A B C D; have h0 : 0 < α * π / 180 := h3.trans h4
  have hα0 : 0 < α := by
    by_contra hh; push Not at hh
    nlinarith [mul_nonneg (neg_nonneg.2 hh) pi_pos.le]
  have k := obodni_splosno S (τ := 0) hr h0 h1 h2; rw [zero_add, zero_add] at k
  have hD := (obodni_koti S hr h3 h4 (by linarith : α * π / 180 < 0 + 2 * π)).2.2
  rw [EuclideanGeometry.angle_comm] at hD; have l := lok_izsek_mera hr.le hα0.le (by linarith : α ≤ 360)
  refine ⟨k.2 (by nlinarith [pi_pos]), k.1, ?_, l.1, l.2⟩
  show ∠ (circleMap S r 0) (circleMap S r θ) (circleMap S r (α * π / 180)) +
    ∠ (circleMap S r 0) (circleMap S r δ) (circleMap S r (α * π / 180)) = π
  rw [k.1, hD]; ring
example := primer3_formule 0 (r := 9) (α := 80) (θ := π) (δ := 40 * π / 180) (by norm_num) (by norm_num)
  (by linarith [pi_pos]) (by linarith [pi_pos]) (by positivity) (by linarith [pi_pos])
/-- Primer 3, korak 1: za vsako točko C na večjem loku AB (središčni kot 80°) je ∠ACB = 80°/2 = 40°.
trditev: MAT-SS-1/stirikotniki-in-krog#primer3-korak1
besedilo: »Obodni kot nad manjšim lokom je polovica središčnega: $\varphi = \dfrac{80^\circ}{2} = 40^\circ$.« -/
theorem primer3_korak1 (S : ℂ) {θ : ℝ} (h1 : 80 * π / 180 < θ) (h2 : θ < 2 * π) : ∠ (circleMap S 9 0) S (circleMap S 9
    (80 * π / 180)) = 80 * π / 180 ∧ ∠ (circleMap S 9 0) (circleMap S 9 θ) (circleMap S 9 (80 * π / 180)) = 80 / 2 * π /
    180 ∧ (80 : ℝ) / 2 = 40 := by
  have k := primer3_formule S (r := 9) (α := 80) (θ := θ) (δ := 40 * π / 180) (by norm_num) (by norm_num) h1 h2
    (by positivity) (by linarith [pi_pos])
  exact ⟨k.1, by rw [k.2.1]; ring, by norm_num⟩
example := primer3_korak1 0 (θ := π) (by linarith [pi_pos]) (by linarith [pi_pos])
/-- Primer 3, korak 2: A, D, B, C si sledijo po krožnici, zato je ∠ACB + ∠ADB = 180° in ∠ADB = 180° − 40° = 140°.
trditev: MAT-SS-1/stirikotniki-in-krog#primer3-korak2
besedilo: »Štirikotnik $ACBD$ je tetivni, zato sta nasprotna kota pri $C$ in $D$ suplementarna (vsota $180^\circ$): $\angle ADB = 180^\circ - 40^\circ = 140^\circ$.« -/
theorem primer3_korak2 (S : ℂ) {θ δ : ℝ} (h1 : 80 * π / 180 < θ) (h2 : θ < 2 * π) (h3 : 0 < δ)
    (h4 : δ < 80 * π / 180) :
    let A := circleMap S 9 0; let B := circleMap S 9 (80 * π / 180)
    ∠ A (circleMap S 9 θ) B + ∠ A (circleMap S 9 δ) B = π ∧
      ∠ A (circleMap S 9 δ) B = (180 - 40) * π / 180 ∧ (180 : ℝ) - 40 = 140 := by
  intro A B; have k := primer3_formule S (r := 9) (α := 80) (by norm_num) (by norm_num) h1 h2 h3 h4
  have k1 := k.2.1; have k2 := k.2.2.1; exact ⟨k2, by linarith, by norm_num⟩
example := primer3_korak2 0 (θ := π) (δ := 40 * π / 180) (by linarith [pi_pos]) (by linarith [pi_pos])
  (by positivity) (by linarith [pi_pos])
/-- Primer 3, korak 3: lok s polmerom 9 in kotom 80° je dolg π·9·80/180 = 4π ≈ 12,57.
trditev: MAT-SS-1/stirikotniki-in-krog#primer3-lok
besedilo: »Dolžina loka: $l = \dfrac{\pi \cdot 9\,\text{cm} \cdot 80^\circ}{180^\circ} = 4\pi\,\text{cm} \approx 12{,}57\,\text{cm}$.« -/
theorem primer3_lok : lok 9 (80 * π / 180) = π * 9 * 80 / 180 ∧ π * 9 * 80 / 180 = 4 * π ∧ |4 * π - 1257 / 100| < 1 /
    200 := by
  obtain ⟨l, u⟩ := pi_meje; refine ⟨(lok_izsek_mera (by norm_num) (by norm_num) (by norm_num)).1, by ring, ?_⟩
  rw [abs_lt]; constructor <;> linarith
/-- Primer 3, korak 4: izsek s polmerom 9 in kotom 80° ima ploščino π·9²·80/360 = 18π ≈ 56,55.
trditev: MAT-SS-1/stirikotniki-in-krog#primer3-izsek
besedilo: »Ploščina izseka: $S_{\text{izs}} = \dfrac{\pi \cdot (9\,\text{cm})^2 \cdot 80^\circ}{360^\circ} = 18\pi\,\text{cm}^2 \approx 56{,}55\,\text{cm}^2$.« -/
theorem primer3_izsek : (volume (Izsek 9 (80 * π / 180))).toReal = π * 9 ^ 2 * 80 / 360 ∧ π * 9 ^ 2 * 80 / 360 = 18 * π
    ∧ |18 * π - 5655 / 100| < 5 / 1000 := by
  obtain ⟨l, u⟩ := pi_meje; refine ⟨(lok_izsek_mera (by norm_num) (by norm_num) (by norm_num)).2, by ring, ?_⟩
  rw [abs_lt]; constructor <;> linarith
/-- Primer 3: φ = 80/2 = 40, ∠ADB = 180 − 40 = 140, l = π·9·80/180 = 4π ≈ 12,57, S = π·9²·80/360 = 18π ≈ 56,55.
trditev: MAT-SS-1/stirikotniki-in-krog#primer3
besedilo: »Odgovor: $\varphi = 40^\circ$, $\angle ADB = 140^\circ$, svinčeni rob je dolg $4\pi\,\text{cm} \approx 12{,}57\,\text{cm}$, barvno steklo ima ploščino $18\pi\,\text{cm}^2 \approx 56{,}55\,\text{cm}^2$.« -/
theorem primer3 : (80 : ℝ) / 2 = 40 ∧ (180 : ℝ) - 40 = 140 ∧ π * 9 * 80 / 180 = 4 * π ∧
    π * 9 ^ 2 * 80 / 360 = 18 * π ∧ |4 * π - 1257 / 100| < 5 / 1000 ∧ |18 * π - 5655 / 100| < 5 / 1000 := by
  obtain ⟨l, u⟩ := pi_meje
  refine ⟨by norm_num, by norm_num, by ring, by ring, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith
/-- Primer 4 (formula): v pravokotniku (⟪u, w⟫ = 0) je d² = a² + b² za obe diagonali; pravi kot je pri A + u.
trditev: MAT-SS-1/stirikotniki-in-krog#primer4-pitagora
besedilo: »$d^2 = a^2 + b^2$ (Pitagorov izrek v polovici pravokotnika)« -/
theorem primer4_pitagora (A u w : V) (h : inner ℝ u w = 0) : ∠ A (A + u) (A + u + w) = π / 2 ∧ dist A (A + u + w) ^ 2 =
    dist A (A + u) ^ 2 + dist (A + u) (A + u + w) ^ 2 ∧ dist (A + u) (A + w) = dist A (A + u + w) := by
  have e1 : dist A (A + u + w) = ‖u + w‖ := by
    rw [dist_comm, dist_eq_norm, show A + u + w - A = u + w by abel]
  have e2 : dist A (A + u) = ‖u‖ := by rw [dist_comm, dist_eq_norm, add_sub_cancel_left]
  have e3 : dist (A + u) (A + u + w) = ‖w‖ := by rw [dist_comm, dist_eq_norm, add_sub_cancel_left]
  have e4 : dist (A + u) (A + w) = ‖w - u‖ := by
    rw [dist_comm, dist_eq_norm, show A + w - (A + u) = w - u by abel]
  have k := (pravokotnik u w).1 h; refine ⟨?_, by rw [e1, e2, e3, k.2], by rw [e1, e4, k.1]⟩
  refine (InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two _ _).mp ?_
  rw [vsub_eq_sub, vsub_eq_sub, show A - (A + u) = -u by abel, add_sub_cancel_left, inner_neg_left, h, neg_zero]
example := primer4_pitagora (0 : ℂ) 90 (200 * Complex.I) (by simp [Complex.inner])
/-- Primer 4, korak 2: v pravokotniku 90 × 200 je d² = 90² + 200² = 8100 + 40000 = 48100.
trditev: MAT-SS-1/stirikotniki-in-krog#primer4-korak2
besedilo: »$d^2 = 90^2 + 200^2 = 8100 + 40000 = 48100$.« -/
theorem primer4_korak2 : dist (0 : ℂ) ⟨90, 200⟩ ^ 2 = 90 ^ 2 + 200 ^ 2 ∧ dist (90 : ℂ) ⟨0, 200⟩ ^ 2 = 90 ^ 2 + 200 ^ 2 ∧
    (90 : ℝ) ^ 2 + 200 ^ 2 = 8100 + 40000 ∧ (8100 : ℝ) + 40000 = 48100 := by
  rw [dist_c_sq, dist_c_sq]; norm_num
/-- Primer 4 (premisli): d² = 90² + 200² = 8100 + 40000 = 48100, d = √48100 ≈ 219,3 (≈ 219).
trditev: MAT-SS-1/stirikotniki-in-krog#primer4
besedilo: »$d = \sqrt{48100} \approx 219{,}3\,\text{cm}$. Obe diagonali morata meriti približno $219\,\text{cm}$« -/
theorem primer4 : (90 : ℝ) ^ 2 + 200 ^ 2 = 8100 + 40000 ∧ (8100 : ℝ) + 40000 = 48100 ∧
    |√(48100 : ℝ) - 2193 / 10| < 5 / 100 ∧ |√(48100 : ℝ) - 219| < 1 / 2 := by
  have l : (2192 / 10 : ℝ) < √48100 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have l2 : (21928 / 100 : ℝ) < √48100 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have u : √(48100 : ℝ) < 21932 / 100 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  refine ⟨by norm_num, by norm_num, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith
/-- Pogoste napake: paralelogram 10·6 = 60 je ploščina pravokotnika; obodni kot nad 100° je 50°.
trditev: MAT-SS-1/stirikotniki-in-krog#napake
besedilo: »Za lok, ki ustreza kotu $100^\circ$ v središču, je obodni kot $50^\circ$.« -/
theorem napake : (10 : ℝ) * 6 = 60 ∧ (100 : ℝ) / 2 = 50 := by norm_num
/-- Pogoste napake: paralelogram z osnovnico a in stranico b = √(p² + v²) ima ploščino a·v, višina v ni nikoli večja od b,
zato je ploščina največ a·b, enaka a·b pa natanko pri pravokotniku (p = 0).
trditev: MAT-SS-1/stirikotniki-in-krog#napaka-visina
besedilo: »Pravilno: $S = a \cdot v_a$, kjer je $v_a$ pravokotna razdalja med stranico $a$ in njej vzporedno stranico, zato ni nikoli večja od stranice $b$.« -/
theorem napaka_visina {a b v p : ℝ} (ha : 0 < a) (hv : 0 < v) (hb : dist (0 : ℂ) ⟨p, v⟩ = b) : ploscina 0 a ⟨p + a, v⟩
    ⟨p, v⟩ = a * v ∧ v ≤ b ∧ (ploscina 0 a ⟨p + a, v⟩ ⟨p, v⟩ = a * b ↔ p = 0) := by
  have e := dist_c_sq (0 : ℂ) ⟨p, v⟩; rw [hb] at e; simp at e; have b0 : 0 ≤ b := hb ▸ dist_nonneg
  have hle : v ≤ b := by nlinarith [sq_nonneg p]
  refine ⟨s_paralelogram p ha hv, hle, ?_⟩
  rw [s_paralelogram p ha hv]
  constructor
  · intro h; have : v = b := mul_left_cancel₀ ha.ne' h; rw [this] at e
    exact pow_eq_zero_iff two_ne_zero |>.mp (by linarith)
  · rintro rfl; have : b ^ 2 = v ^ 2 := by linarith
    rw [(sq_eq_sq₀ b0 hv.le).mp this]
example := napaka_visina (a := 10) (b := 5) (v := 4) (p := 3) (by norm_num) (by norm_num)
  (dist_c (by norm_num) (by norm_num))
/-- Pogoste napake: v ploščino trapeza gresta obe osnovnici, S = (a + c)v/2; višina je pravokotna na osnovnici in ni daljša
od kraka.
trditev: MAT-SS-1/stirikotniki-in-krog#napaka-trapez
besedilo: »višina je pravokotna na osnovnici, v formulo gresta obe osnovnici, $S = \dfrac{(a + c)\, v}{2}$« -/
theorem napaka_trapez {a c v p : ℝ} (ha : 0 < a) (hc : 0 < c) (hv : 0 < v) : ploscina 0 a ⟨p + c, v⟩ ⟨p, v⟩ = (a + c) *
    v / 2 ∧ inner ℝ ((⟨p, v⟩ : ℂ) - ⟨p, 0⟩) ((a : ℂ) - 0) = 0 ∧ inner ℝ ((⟨p, v⟩ : ℂ) - ⟨p, 0⟩) (⟨p + c, v⟩ - ⟨p, v⟩) =
    0 ∧ dist (⟨p, 0⟩ : ℂ) ⟨p, v⟩ = v ∧ v ≤ dist (0 : ℂ) ⟨p, v⟩ := by
  have e := dist_c_sq (0 : ℂ) ⟨p, v⟩; simp at e; have b0 : 0 ≤ dist (0 : ℂ) ⟨p, v⟩ := dist_nonneg
  simp only [Complex.dist_eq, zero_sub, norm_neg] at e b0 ⊢
  refine ⟨ploscina_trapez p ha hc hv, by simp [Complex.inner], by simp [Complex.inner], ?_, ?_⟩
  · rw [← Complex.dist_eq]; exact dist_c hv.le (by simp)
  · nlinarith [sq_nonneg p]
example := napaka_trapez (a := 14) (c := 8) (v := 4) (p := 3) (by norm_num) (by norm_num) (by norm_num)
/-- Pogoste napake: konveksni deltoid (pri q = e/2 romb) zavzame natanko polovico pravokotnika e × f, v katerem leži.
trditev: MAT-SS-1/stirikotniki-in-krog#napaka-polovica
besedilo: »lik zavzame natanko polovico tega pravokotnika. Pravilno: $S = \dfrac{e \cdot f}{2}$.« -/
theorem napaka_polovica {e f q : ℝ} (hq : 0 < q) (hqe : q < e) (hf : 0 < f) :
    let L := Lik 0 ⟨q, -(f / 2)⟩ e ⟨q, f / 2⟩
    let R := Lik ⟨0, -(f / 2)⟩ ⟨e, -(f / 2)⟩ ⟨e, f / 2⟩ ⟨0, f / 2⟩
    L ⊆ R ∧ (volume R).toReal = e * f ∧ (volume L).toReal = (volume R).toReal / 2 ∧ (volume L).toReal = e * f / 2 := by
  intro L R; have he := hq.trans hqe
  have hR : (volume R).toReal = e * f := by
    have k := ploscina_premik 0 (e : ℂ) ⟨e, f⟩ ⟨0, f⟩ ⟨0, -(f / 2)⟩; rw [s_pravokotnik he hf] at k
    rw [← k]; unfold ploscina
    have e4 : ∀ x y : ℝ, (⟨x, y⟩ : ℂ) + ⟨0, -(f / 2)⟩ = ⟨x, y - f / 2⟩ := fun x y => by
      apply Complex.ext <;> simp; ring
    rw [e4, e4, show (0 : ℂ) = ⟨0, 0⟩ from rfl, show (e : ℂ) = ⟨e, 0⟩ from rfl, e4, e4, zero_sub,
      show f - f / 2 = f / 2 by ring]
  have hL : (volume L).toReal = e * f / 2 := (s_deltoid hq hqe hf).2.2.2.2
  refine ⟨fun z hz => ?_, hR, by rw [hL, hR], hL⟩
  simp only [L, R, Lik, Set.mem_ofPred_eq, Complex.zero_re, Complex.zero_im, Complex.ofReal_re,
    Complex.ofReal_im] at hz ⊢
  obtain ⟨a1, a2, a3, a4⟩ := hz; have hd := sub_pos.2 hqe; have x0 : 0 < z.re := by by_contra hh; nlinarith
  have x1 : z.re < e := by by_contra hh; nlinarith
  have y1 : z.im < f / 2 := by
    by_contra hh
    nlinarith [mul_nonneg hq.le (sub_nonneg.2 (not_lt.1 hh)), mul_nonneg hd.le (sub_nonneg.2 (not_lt.1 hh))]
  have y0 : -(f / 2) < z.im := by
    by_contra hh
    nlinarith [mul_nonneg hq.le (sub_nonneg.2 (not_lt.1 hh)), mul_nonneg hd.le (sub_nonneg.2 (not_lt.1 hh))]
  refine ⟨by nlinarith, by nlinarith, by nlinarith, by nlinarith⟩
example := napaka_polovica (e := 5) (f := 4) (q := 1) (by norm_num) (by norm_num) (by norm_num)
/-- Pogoste napake: če je AB premer (gre skozi S) z dolžino d, je polmer r = d/2.
trditev: MAT-SS-1/stirikotniki-in-krog#napaka-premer
besedilo: »najprej izračunaj $r = \dfrac{d}{2}$« -/
theorem napaka_premer {A B S : ℂ} {d : ℝ} (hd : dist A B = d) (hS : S = midpoint ℝ A B) : dist A S = d / 2 ∧ dist B S =
    d / 2 := by
  constructor
  · rw [hS, dist_left_midpoint (𝕜 := ℝ), hd, Real.norm_two]; ring
  · rw [hS, dist_right_midpoint (𝕜 := ℝ), hd, Real.norm_two]; ring
example := napaka_premer (A := 0) (B := 12) (d := 12) (dist_c (by norm_num) (by norm_num)) rfl
/-- Ponovitev: ploščina paralelograma a·v_a in trapeza (a + c)v/2.
trditev: MAT-SS-1/stirikotniki-in-krog#ponovitev-par-trapez
besedilo: »paralelogram $S = a \cdot v_a$, trapez $S = \dfrac{(a + c)\, v}{2}$ (na pamet)« -/
theorem ponovitev_par_trapez {a c v : ℝ} (p : ℝ) (ha : 0 < a) (hc : 0 < c) (hv : 0 < v) : ploscina 0 a ⟨p + a, v⟩ ⟨p, v⟩
    = a * v ∧ ploscina 0 a ⟨p + c, v⟩ ⟨p, v⟩ = (a + c) * v / 2 :=
  ⟨s_paralelogram p ha hv, ploscina_trapez p ha hc hv⟩
example := ponovitev_par_trapez (a := 14) (c := 8) (v := 4) 3 (by norm_num) (by norm_num) (by norm_num)
/-- Ponovitev: romb in konveksni deltoid z diagonalama e, f imata ploščino ef/2 (romb: q = e/2).
trditev: MAT-SS-1/stirikotniki-in-krog#ponovitev-romb-deltoid
besedilo: »romb in deltoid $S = \dfrac{e \cdot f}{2}$ (na pamet)« -/
theorem ponovitev_romb_deltoid {e f q : ℝ} (hq : 0 < q) (hqe : q < e) (hf : 0 < f) : ploscina 0 ⟨e / 2, -(f / 2)⟩ e ⟨e /
    2, f / 2⟩ = e * f / 2 ∧ ploscina 0 ⟨q, -(f / 2)⟩ e ⟨q, f / 2⟩ = e * f / 2 :=
  ⟨(romb_formule (hq.trans hqe) hf).2.2.2.2.2, (s_deltoid hq hqe hf).2.2.2.2⟩
example := ponovitev_romb_deltoid (e := 5) (f := 4) (q := 1) (by norm_num) (by norm_num) (by norm_num)
/-- Ponovitev: tetivni štirikotnik ima α + γ = 180° (točke si sledijo po krožnici); v tangentnem je vsota nasprotnih stranic
enaka, ker sta odseka z istega oglišča do dotikališč K, L, M, N enako dolga.
trditev: MAT-SS-1/stirikotniki-in-krog#ponovitev-tetivni-tangentni
besedilo: »tetivni: $\alpha + \gamma = 180^\circ$; tangentni: $a + c = b + d$ (na pamet)« -/
theorem ponovitev_tetivni_tangentni (O : ℂ) {r x y z t ρ : ℝ} (hr : 0 < r) (h1 : x < y) (h2 : y < z) (h3 : z < t) (h4 :
    t < x + 2 * π) {S A B C D K L M N : V} (hK : Dotik S ρ A B K) (hL : Dotik S ρ B C L) (hM : Dotik S ρ C D M) (hN :
    Dotik S ρ D A N) : ∠ (circleMap O r t) (circleMap O r x) (circleMap O r y) + ∠ (circleMap O r y) (circleMap O r z)
    (circleMap O r t) = π ∧ dist A B + dist C D = dist B C + dist D A :=
  ⟨(tetivni_koti O hr h1 h2 h3 h4).1, tangentni hK hL hM hN⟩
example := ponovitev_tetivni_tangentni 0 (r := 1) (by norm_num) stiri_tocke.1 stiri_tocke.2.1 stiri_tocke.2.2.1
  stiri_tocke.2.2.2 dotik_i.1 dotik_i.2.1 dotik_i.2.2.1 dotik_i.2.2.2
/-- Postopek 2: iz premera d dobiš polmer r = d/2 (S razpolovišče premera AB).
trditev: MAT-SS-1/stirikotniki-in-krog#postopek-premer
besedilo: »Če je podan premer, izračunaj $r = \dfrac{d}{2}$.« -/
theorem postopek_premer {A B S : ℂ} {r d : ℝ} (hA : dist A S = r) (hS : S = midpoint ℝ A B) (hd : dist A B = d) :
    r = d / 2 := by rw [← hA, (napaka_premer hd hS).1]
example := postopek_premer (A := 0) (B := 12) (S := 6) (r := 6) (d := 12) (dist_c (by norm_num) (by norm_num))
  (by rw [midpoint_eq_smul_add]; simp; norm_num) (dist_c (by norm_num) (by norm_num))
/-- Pazi na: ploščina paralelograma je a·v_a; pri rombu s stranico a in višino v < a je a·v manj kot a·a.
trditev: MAT-SS-1/stirikotniki-in-krog#pazi-visina
besedilo: »vzemi višino, ne stranice: $S = a \cdot v_a$.« -/
theorem pazi_visina {a v p : ℝ} (ha : 0 < a) (hv : 0 < v) :
    ploscina 0 a ⟨p + a, v⟩ ⟨p, v⟩ = a * v ∧
      (dist (0 : ℂ) ⟨p, v⟩ = a → p ≠ 0 → ploscina 0 a ⟨p + a, v⟩ ⟨p, v⟩ < a * a) := by
  refine ⟨s_paralelogram p ha hv, fun h hp => ?_⟩
  obtain ⟨k1, k2, k3⟩ := napaka_visina ha hv h; rw [k1] at k3 ⊢
  exact lt_of_le_of_ne (mul_le_mul_of_nonneg_left k2 ha.le) fun h => hp (k3.1 h)
example := (pazi_visina (a := 5) (v := 4) (p := 3) (by norm_num) (by norm_num)).2 (dist_c (by norm_num) (by norm_num))
  (by norm_num)
/-- Pazi na: romb (q = e/2) in konveksni deltoid imata ploščino ef/2, ne ef.
trditev: MAT-SS-1/stirikotniki-in-krog#pazi-polovica
besedilo: »Pri rombu in deltoidu deli z $2$: $S = \dfrac{e \cdot f}{2}$.« -/
theorem pazi_polovica {e f q : ℝ} (hq : 0 < q) (hqe : q < e) (hf : 0 < f) : ploscina 0 ⟨q, -(f / 2)⟩ e ⟨q, f / 2⟩ = e *
    f / 2 ∧ e * f / 2 < e * f :=
  ⟨(s_deltoid hq hqe hf).2.2.2.2, by linarith [mul_pos (hq.trans hqe) hf]⟩
example := pazi_polovica (e := 5) (f := 4) (q := 1) (by norm_num) (by norm_num) (by norm_num)
/-- Naloga 1 in `RACUN`: ∠B = ∠D = 90° (Tales), ∠CAD = 76/2 = 38, ∠BAD = 34 + 38 = 72, ∠BCD = 180 − 72 = 108,
preizkus 72 + 90 + 108 + 90 = 360.
trditev: MAT-SS-1/stirikotniki-in-krog#naloga1
besedilo: »$\angle CAD = \dfrac{76^\circ}{2} = 38^\circ$. Diagonala $AC$ razdeli kot pri $A$ na dva dela: $\angle BAD = 34^\circ + 38^\circ = 72^\circ$. 3. Štirikotnik je tetiven, zato imata nasprotna kota vsoto $180^\circ$: $\angle BCD = 180^\circ - 72^\circ = 108^\circ$. 4. Preverimo z vsoto kotov štirikotnika: $72^\circ + 90^\circ + 108^\circ + 90^\circ = 360^\circ$.« -/
theorem naloga1 : (76 : ℝ) / 2 = 38 ∧ (34 : ℝ) + 38 = 72 ∧ (180 : ℝ) - 72 = 108 ∧ (72 : ℝ) + 90 + 108 + 90 = 360 := by
  norm_num
/-- Naloga 1, korak 1: B in D ležita na krožnici s premerom AC (S razpolovišče), zato sta kota ABC, ADC prava.
trditev: MAT-SS-1/stirikotniki-in-krog#naloga1-korak1
besedilo: »Kota pri $B$ in $D$ sta obodna kota nad premerom $AC$, zato sta po Talesovem izreku prava: $\angle ABC = \angle ADC = 90^\circ$.« -/
theorem naloga1_korak1 {A B C D S : P} (hS : S = midpoint ℝ A C) (hB : dist B S = dist A C / 2) (hD : dist D S = dist A
    C / 2) : ∠ A B C = 90 * π / 180 ∧ ∠ A D C = 90 * π / 180 := by
  subst hS; rw [(tales A C B).2 hB, (tales A C D).2 hD]; constructor <;> ring
example := naloga1_korak1 (A := (0 : ℂ)) (C := 5) (B := ⟨1, 2⟩) (D := ⟨4, -2⟩) rfl
  (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im, midpoint_eq_smul_add]; norm_num [Complex.div_re, Complex.div_im])
  (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im, midpoint_eq_smul_add]; norm_num)
/-- Pomožno: na krožnici K s premerom AC (A = K 0, C = K π), B = K β, D = K (π + δ) so vsi koti izraženi z β in δ.
pomozno – orodje (koti tetivnega štirikotnika s premerom AC) -/
theorem premer_koti (S : ℂ) {r β δ : ℝ} (hr : 0 < r) (h1 : 0 < β) (h2 : β < π) (h3 : 0 < δ) (h4 : δ < π) {K : ℝ → ℂ} (hK
    : K = circleMap S r) : ∠ (K β) (K 0) (K π) = (π - β) / 2 ∧ ∠ (K π) S (K (π + δ)) = δ ∧ ∠ (K π) (K 0) (K (π + δ)) = δ
    / 2 ∧ ∠ (K β) (K 0) (K (π + δ)) = (π - β) / 2 + δ / 2 ∧ ∠ (K β) (K π) (K (π + δ)) = (β + π - δ) / 2 ∧ ∠ (K 0) (K β)
    (K π) = π / 2 ∧ ∠ (K 0) (K (π + δ)) (K π) = π / 2 := by
  subst hK; have a := obodni_koti S hr h1 h2 (by linarith)
  have b := obodni_koti S hr (x := 0) (y := π) (z := π + δ) pi_pos (by linarith) (by linarith)
  have c := (obodni_koti S hr (z := π + δ) h1 (by linarith) (by linarith)).2.1
  have d := (obodni_koti S hr (z := π + δ) h2 (by linarith) (by linarith)).2.2
  rw [EuclideanGeometry.angle_comm] at d; have e := a.2.2; rw [EuclideanGeometry.angle_comm] at e
  exact ⟨a.2.1, by rw [sredisni S hr (by linarith) (by linarith)]; ring, by rw [b.2.1]; ring, by rw [c]; ring,
    by rw [d]; ring, by rw [e]; ring, by rw [b.1]; ring⟩
/-- Podatki Naloge 1: krožnica K s središčem S in premerom AC (A = K 0, C = K π), B = K β in D = K (π + δ) na različnih
straneh premera, ∠BAC = 34°, ∠CSD = 76°. -/
def Nal1 (S : ℂ) (r β δ : ℝ) (K : ℝ → ℂ) : Prop := 0 < r ∧ 0 < β ∧ β < π ∧ 0 < δ ∧ δ < π ∧ K = circleMap S r ∧
  ∠ (K β) (K 0) (K π) = 34 * π / 180 ∧ ∠ (K π) S (K (π + δ)) = 76 * π / 180
/-- Naloga 1, korak 2: iz ∠BAC = 34° in ∠CSD = 76° sledi ∠CAD = 76°/2 = 38° in ∠BAD = 34° + 38° = 72°.
trditev: MAT-SS-1/stirikotniki-in-krog#naloga1-korak2
besedilo: »Kot $\angle CAD$ je obodni kot nad lokom $CD$, zato je polovica središčnega kota $\angle CSD$: $\angle CAD = \dfrac{76^\circ}{2} = 38^\circ$. Diagonala $AC$ razdeli kot pri $A$ na dva dela: $\angle BAD = 34^\circ + 38^\circ = 72^\circ$.« -/
theorem naloga1_korak2 {S : ℂ} {r β δ : ℝ} {K : ℝ → ℂ} (h : Nal1 S r β δ K) :
    ∠ (K π) (K 0) (K (π + δ)) = ∠ (K π) S (K (π + δ)) / 2 ∧ ∠ (K π) (K 0) (K (π + δ)) = 38 * π / 180 ∧
      ∠ (K β) (K 0) (K (π + δ)) = ∠ (K β) (K 0) (K π) + ∠ (K π) (K 0) (K (π + δ)) ∧
      ∠ (K β) (K 0) (K (π + δ)) = 72 * π / 180 ∧ (76 : ℝ) / 2 = 38 ∧ (34 : ℝ) + 38 = 72 := by
  obtain ⟨hr, h1, h2, h3, h4, hK, hB, hD⟩ := h; obtain ⟨k1, k2, k3, k4, -⟩ := premer_koti S hr h1 h2 h3 h4 hK
  rw [k1] at hB; rw [k2] at hD
  exact ⟨by rw [k2, k3], by rw [k3]; linarith, by rw [k4, k1, k3], by rw [k4]; linarith, by norm_num, by norm_num⟩
/-- Naloga 1, korak 3: ∠BAD + ∠BCD = 180° in ∠BCD = 180° − 72° = 108°.
trditev: MAT-SS-1/stirikotniki-in-krog#naloga1-korak3
besedilo: »Štirikotnik je tetiven, zato imata nasprotna kota vsoto $180^\circ$: $\angle BCD = 180^\circ - 72^\circ = 108^\circ$.« -/
theorem naloga1_korak3 {S : ℂ} {r β δ : ℝ} {K : ℝ → ℂ} (h : Nal1 S r β δ K) : ∠ (K β) (K 0) (K (π + δ)) + ∠ (K β) (K π)
    (K (π + δ)) = π ∧ ∠ (K β) (K π) (K (π + δ)) = 108 * π / 180 ∧ (180 : ℝ) - 72 = 108 := by
  obtain ⟨hr, h1, h2, h3, h4, hK, hB, hD⟩ := h; obtain ⟨k1, k2, -, k4, k5, -⟩ := premer_koti S hr h1 h2 h3 h4 hK
  rw [k1] at hB; rw [k2] at hD; exact ⟨by rw [k4, k5]; ring, by rw [k5]; linarith, by norm_num⟩
/-- Naloga 1, korak 4: vsi štirje koti A, B, C, D so 72°, 90°, 108°, 90° z vsoto 360°.
trditev: MAT-SS-1/stirikotniki-in-krog#naloga1-korak4
besedilo: »Preverimo z vsoto kotov štirikotnika: $72^\circ + 90^\circ + 108^\circ + 90^\circ = 360^\circ$.« -/
theorem naloga1_korak4 {S : ℂ} {r β δ : ℝ} {K : ℝ → ℂ} (h : Nal1 S r β δ K) : ∠ (K β) (K 0) (K (π + δ)) + ∠ (K 0) (K β)
    (K π) + ∠ (K β) (K π) (K (π + δ)) + ∠ (K 0) (K (π + δ)) (K π) = (72 + 90 + 108 + 90) * π / 180 ∧ (72 : ℝ) + 90 + 108
    + 90 = 360 := by
  obtain ⟨-, -, -, -, -, k6, k7⟩ := premer_koti S h.1 h.2.1 h.2.2.1 h.2.2.2.1 h.2.2.2.2.1 h.2.2.2.2.2.1
  rw [k6, k7, (naloga1_korak2 h).2.2.2.1, (naloga1_korak3 h).2.1]
  constructor <;> ring
/-- Pomožno: podatki so izpolnljivi z β = 112°, δ = 76°, r = 1, S = 0.
pomozno – orodje za primere izpolnljivosti -/
theorem nal1_podatki : Nal1 0 1 (112 * π / 180) (76 * π / 180) (circleMap 0 1) := by
  have hp := pi_pos
  have a : (0 : ℝ) < 112 * π / 180 ∧ 112 * π / 180 < π ∧ (0 : ℝ) < 76 * π / 180 ∧ 76 * π / 180 < π :=
    ⟨by positivity, by linarith, by positivity, by linarith⟩
  have k := premer_koti 0 (r := 1) (by norm_num) a.1 a.2.1 a.2.2.1 a.2.2.2 rfl
  exact ⟨one_pos, a.1, a.2.1, a.2.2.1, a.2.2.2, rfl, by rw [k.1]; ring, k.2.1⟩
example := naloga1_korak2 nal1_podatki
example := naloga1_korak3 nal1_podatki
example := naloga1_korak4 nal1_podatki
/-- Naloga 2 a) (splošno): razdalja središča S od tetive AB (|SA| = |SB| = r) do njenega razpolovišča E je
|SE|² = r² − (|AB|/2)², in SE ⊥ AB.
trditev: MAT-SS-1/stirikotniki-in-krog#tetiva-razdalja
besedilo: »Simetrala tetive gre skozi središče krožnice, zato je $SE \perp AB$.« -/
theorem tetiva_razdalja {A B S : P} {r : ℝ} (hA : dist S A = r) (hB : dist S B = r) :
    dist S (midpoint ℝ A B) ^ 2 = r ^ 2 - (dist A B / 2) ^ 2 ∧
      inner ℝ (S -ᵥ midpoint ℝ A B) (B -ᵥ A) = 0 := by
  have h := dist_sq_add_dist_sq_eq_two_mul_dist_midpoint_sq_add_half_dist_sq S A B; rw [hA, hB] at h
  refine ⟨by linarith, ?_⟩
  apply inner_vsub_vsub_of_dist_eq_of_dist_eq
  · rw [dist_left_midpoint (𝕜 := ℝ), dist_right_midpoint (𝕜 := ℝ)]
  · rw [dist_comm, hA, dist_comm, hB]
example := tetiva_razdalja (S := (0 : ℂ)) (A := 1) (B := -1) (r := 1) (by simp) (by simp)
/-- Trapez iz Naloge 2: oglišča na krožnici s središčem 0 in polmerom 13, AB in DC vodoravni in dolgi 24 in 10,
središče med osnovnicama (A pod njim, D nad njim). -/
def Trapez2 (A B C D : ℂ) : Prop := ‖A‖ = 13 ∧ ‖B‖ = 13 ∧ ‖C‖ = 13 ∧ ‖D‖ = 13 ∧ B = A + 24 ∧ C = D + 10 ∧ A.im < 0 ∧
  0 < D.im
/-- Pomožno: podatki določajo lego: A = (−12, −5), B = (12, −5), C = (5, 12), D = (−5, 12).
pomozno – orodje (lega oglišč iz podatkov) -/
theorem trapez2_lega {A B C D : ℂ} : Trapez2 A B C D ↔ A = ⟨-12, -5⟩ ∧ B = ⟨12, -5⟩ ∧ C = ⟨5, 12⟩ ∧ D = ⟨-5, 12⟩ := by
  have n : ∀ z : ℂ, ‖z‖ ^ 2 = z.re ^ 2 + z.im ^ 2 := fun z => by rw [Complex.sq_norm, Complex.normSq_apply]; ring
  constructor
  · rintro ⟨a, b, c, d, rfl, rfl, h1, h2⟩; have a := n A ▸ congrArg (· ^ 2) a; have b := n (A + 24) ▸ congrArg (· ^ 2) b
    have c := n (D + 10) ▸ congrArg (· ^ 2) c; have d := n D ▸ congrArg (· ^ 2) d; simp at a b c d
    have x1 : A.re = -12 := by linarith
    have x2 : D.re = -5 := by linarith
    rw [x1] at a; rw [x2] at d; have y1 : A.im = -5 := by nlinarith
    have y2 : D.im = 12 := by nlinarith
    refine ⟨Complex.ext x1 y1, ?_, ?_, Complex.ext x2 y2⟩ <;> apply Complex.ext <;> simp [x1, x2, y1, y2] <;> norm_num
  · rintro ⟨rfl, rfl, rfl, rfl⟩
    have k : ∀ x y : ℝ, x ^ 2 + y ^ 2 = 13 ^ 2 → ‖(⟨x, y⟩ : ℂ)‖ = 13 := fun x y h => by
      rw [Complex.norm_eq_sqrt_sq_add_sq, h, sqrt_kv (by norm_num)]
    refine ⟨k _ _ (by norm_num), k _ _ (by norm_num), k _ _ (by norm_num), k _ _ (by norm_num), ?_, ?_, by norm_num,
      by norm_num⟩ <;> apply Complex.ext <;> norm_num
/-- Naloga 2 in `RACUN`: |SE| = √(13² − 12²) = √25 = 5, |SF| = √(13² − 5²) = √144 = 12, v = 5 + 12 = 17,
(24 − 10)/2 = 7, b = √(7² + 17²) = √338 ≈ 18,3848 ≈ 18,38, o = 24 + 10 + 2√338 ≈ 70,770 ≈ 70,77,
S = (24 + 10)·17/2 = 289, πr² = 169π ≈ 530,93, delež 289/(169π) ≈ 0,5443 ≈ 54,4 %.
trditev: MAT-SS-1/stirikotniki-in-krog#naloga2
besedilo: »Odgovor: a) $|SE| = 5\,\text{cm}$, $|SF| = 12\,\text{cm}$, višina meri $17\,\text{cm}$; b) krak meri približno $18{,}38\,\text{cm}$, obseg približno $70{,}77\,\text{cm}$; c) trapez pokriva približno $54{,}4\,\%$ kroga.« -/
theorem naloga2 : √((13 : ℝ) ^ 2 - 12 ^ 2) = √25 ∧ √(25 : ℝ) = 5 ∧ √((13 : ℝ) ^ 2 - 5 ^ 2) = √144 ∧
    √(144 : ℝ) = 12 ∧ (5 : ℝ) + 12 = 17 ∧ ((24 : ℝ) - 10) / 2 = 7 ∧ √((7 : ℝ) ^ 2 + 17 ^ 2) = √338 ∧
    |√(338 : ℝ) - 183848 / 10000| < 5 / 100000 ∧ |√(338 : ℝ) - 1838 / 100| < 5 / 1000 ∧
    |24 + 10 + 2 * √(338 : ℝ) - 70770 / 1000| < 5 / 10000 ∧ |24 + 10 + 2 * √(338 : ℝ) - 7077 / 100| < 5 / 1000 ∧
    ((24 : ℝ) + 10) * 17 / 2 = 289 ∧ |169 * π - 53093 / 100| < 5 / 1000 ∧
    |289 / (169 * π) - 5443 / 10000| < 5 / 100000 ∧ |289 / (169 * π) * 100 - 544 / 10| < 5 / 100 := by
  obtain ⟨pl, pu⟩ := pi_meje; have l : (18384776 / 1000000 : ℝ) < √338 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have u : √(338 : ℝ) < 18384777 / 1000000 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have hp : 0 < 169 * π := by positivity
  refine ⟨by norm_num, ?_, by norm_num, ?_, by norm_num, by norm_num, by norm_num, ?_, ?_, ?_, ?_, by norm_num,
    ?_, ?_, ?_⟩
  · rw [show (25 : ℝ) = 5 ^ 2 by norm_num, sqrt_kv (by norm_num)]
  · rw [show (144 : ℝ) = 12 ^ 2 by norm_num, sqrt_kv (by norm_num)]
  all_goals rw [abs_lt]; constructor
  all_goals first
    | linarith
    | (rw [lt_sub_iff_add_lt, lt_div_iff₀ hp]; nlinarith)
    | (rw [sub_lt_iff_lt_add, div_lt_iff₀ hp]; nlinarith)
    | (rw [lt_sub_iff_add_lt, div_mul_eq_mul_div, lt_div_iff₀ hp]; nlinarith)
    | (rw [sub_lt_iff_lt_add, div_mul_eq_mul_div, div_lt_iff₀ hp]; nlinarith)
/-- Naloga 2, korak 2: F je razpolovišče CD; trikotnik DFS ima pravi kot pri F, zato |SF| = √(13² − 5²) = √144 = 12.
trditev: MAT-SS-1/stirikotniki-in-krog#naloga2-korak2
besedilo: »a) Enako v trikotniku $DFS$: $|SF| = \sqrt{13^2 - 5^2}\,\text{cm} = \sqrt{144}\,\text{cm} = 12\,\text{cm}$.« -/
theorem naloga2_korak2 {A B C D : ℂ} (h : Trapez2 A B C D) : ∠ D (midpoint ℝ C D) 0 = π / 2 ∧ dist 0 (midpoint ℝ C D) =
    √(13 ^ 2 - 5 ^ 2) ∧ √((13 : ℝ) ^ 2 - 5 ^ 2) = √144 ∧ √(144 : ℝ) = 12 := by
  obtain ⟨-, -, rfl, rfl⟩ := trapez2_lega.1 h
  have e : midpoint ℝ (⟨5, 12⟩ : ℂ) ⟨-5, 12⟩ = ⟨0, 12⟩ := by
    rw [midpoint_eq_smul_add]; apply Complex.ext <;> norm_num
  rw [e, naloga2.2.2.1, naloga2.2.2.2.1]
  refine ⟨(InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two _ _).mp (by simp [Complex.inner]),
    dist_c (by norm_num) (by norm_num), rfl, rfl⟩
/-- Naloga 2, korak 3: E, S = 0 in F (razpolovišči AB, CD) so enako oddaljeni od A in B ter od C in D (ležijo na skupni
simetrali osnovnic), S je med E in F, zato je višina v = |SE| + |SF| = 5 + 12 = 17.
trditev: MAT-SS-1/stirikotniki-in-krog#naloga2-korak3
besedilo: »a) Točke $E$, $S$ in $F$ ležijo na skupni simetrali obeh osnovnic, $S$ pa je med osnovnicama, zato je višina $v = |SE| + |SF| = 5\,\text{cm} + 12\,\text{cm} = 17\,\text{cm}$.« -/
theorem naloga2_korak3 {A B C D : ℂ} (h : Trapez2 A B C D) :
    let E := midpoint ℝ A B; let F := midpoint ℝ C D
    (∀ X ∈ ({E, 0, F} : Set ℂ), dist X A = dist X B ∧ dist X C = dist X D) ∧ Sbtw ℝ E 0 F ∧
      D.im - A.im = dist 0 E + dist 0 F ∧ dist 0 E = 5 ∧ dist 0 F = 12 ∧ D.im - A.im = 17 ∧ (5 : ℝ) + 12 = 17 := by
  obtain ⟨rfl, rfl, rfl, rfl⟩ := trapez2_lega.1 h
  have e : midpoint ℝ (⟨5, 12⟩ : ℂ) ⟨-5, 12⟩ = ⟨0, 12⟩ := by
    rw [midpoint_eq_smul_add]; apply Complex.ext <;> norm_num
  have f : midpoint ℝ (⟨-12, -5⟩ : ℂ) ⟨12, -5⟩ = ⟨0, -5⟩ := by
    rw [midpoint_eq_smul_add]; apply Complex.ext <;> norm_num
  have d1 : dist (0 : ℂ) ⟨0, -5⟩ = 5 := dist_c (by norm_num) (by norm_num)
  have d2 : dist (0 : ℂ) ⟨0, 12⟩ = 12 := dist_c (by norm_num) (by norm_num)
  simp only [e, f, d1, d2]; refine ⟨?_, ⟨⟨5 / 17, ⟨by norm_num, by norm_num⟩, ?_⟩, ?_, ?_⟩, by norm_num, by norm_num⟩
  · rintro X (rfl | rfl | rfl) <;> constructor <;> rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im] <;> norm_num
  · rw [AffineMap.lineMap_apply]; apply Complex.ext <;> norm_num
  · intro hh; have := congrArg Complex.im hh; norm_num at this
  · intro hh; have := congrArg Complex.im hh; norm_num at this
/-- Naloga 2, korak 4: nožišče višine iz D je 7 = (24 − 10)/2 od A, višina je 17, b = √338 ≈ 18,3848 ≈ 18,38.
trditev: MAT-SS-1/stirikotniki-in-krog#naloga2-korak4
besedilo: »b) Višina iz $D$ na $AB$ ima nožišče, ki je od $A$ oddaljeno $\dfrac{a - c}{2} = \dfrac{24 - 10}{2}\,\text{cm} = 7\,\text{cm}$. Krak je hipotenuza pravokotnega trikotnika s katetama $7\,\text{cm}$ in $17\,\text{cm}$: $b = \sqrt{7^2 + 17^2}\,\text{cm} = \sqrt{338}\,\text{cm} \approx 18{,}3848\,\text{cm} \approx 18{,}38\,\text{cm}$.« -/
theorem naloga2_korak4 {A B C D : ℂ} (h : Trapez2 A B C D) : dist A ⟨D.re, A.im⟩ = (24 - 10) / 2 ∧ ((24 : ℝ) - 10) / 2 =
    7 ∧ dist ⟨D.re, A.im⟩ D = 17 ∧ dist A D = √(7 ^ 2 + 17 ^ 2) ∧ dist B C = dist A D ∧ √((7 : ℝ) ^ 2 + 17 ^ 2) = √338 ∧
    |√(338 : ℝ) - 183848 / 10000| < 5 / 100000 ∧ |√(338 : ℝ) - 1838 / 100| < 5 / 1000 := by
  obtain ⟨rfl, rfl, rfl, rfl⟩ := trapez2_lega.1 h; obtain ⟨-, -, -, -, -, -, k1, k2, k3, -⟩ := naloga2
  refine ⟨dist_c (by norm_num) (by norm_num), by norm_num, dist_c (by norm_num) (by norm_num), ?_, ?_, k1, k2, k3⟩
  · rw [Complex.dist_eq_re_im]; norm_num
  · rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num
/-- Naloga 2, korak 5: obseg je a + c + 2b = 24 + 10 + 2√338 ≈ 70,770 ≈ 70,77.
trditev: MAT-SS-1/stirikotniki-in-krog#naloga2-korak5
besedilo: »b) Obseg: $o = a + c + 2b = (24 + 10 + 2\sqrt{338})\,\text{cm} \approx 70{,}770\,\text{cm} \approx 70{,}77\,\text{cm}$.« -/
theorem naloga2_korak5 {A B C D : ℂ} (h : Trapez2 A B C D) : obseg A B C D = dist A B + dist C D + 2 * dist B C ∧ obseg
    A B C D = 24 + 10 + 2 * √338 ∧ |24 + 10 + 2 * √(338 : ℝ) - 70770 / 1000| < 5 / 10000 ∧ |24 + 10 + 2 * √(338 : ℝ) -
    7077 / 100| < 5 / 1000 := by
  obtain ⟨-, -, -, h1, h2, h3, -⟩ := naloga2_korak4 h; obtain ⟨-, -, -, -, -, -, -, -, -, k1, k2, -⟩ := naloga2
  obtain ⟨rfl, rfl, rfl, rfl⟩ := trapez2_lega.1 h
  have d1 : dist (⟨-12, -5⟩ : ℂ) ⟨12, -5⟩ = 24 := dist_c (by norm_num) (by norm_num)
  have d2 : dist (⟨5, 12⟩ : ℂ) ⟨-5, 12⟩ = 10 := dist_c (by norm_num) (by norm_num)
  have e : obseg (⟨-12, -5⟩ : ℂ) ⟨12, -5⟩ ⟨5, 12⟩ ⟨-5, 12⟩ = 24 + 10 + 2 * √338 := by
    rw [obseg, dist_comm _ (⟨-12, -5⟩ : ℂ), h2, h1, h3, d1, d2]; ring
  exact ⟨by rw [e, d1, d2, h2, h1, h3], e, k1, k2⟩
/-- Naloga 2, korak 6: ploščina tega trapeza je (24 + 10)·17/2 = 289.
trditev: MAT-SS-1/stirikotniki-in-krog#naloga2-korak6
besedilo: »c) Ploščina trapeza: $\dfrac{(a + c)\, v}{2} = \dfrac{(24 + 10) \cdot 17}{2}\,\text{cm}^2 = 289\,\text{cm}^2$.« -/
theorem naloga2_korak6 {A B C D : ℂ} (h : Trapez2 A B C D) : ploscina A B C D = (24 + 10) * 17 / 2 ∧ ((24 : ℝ) + 10) *
    17 / 2 = 289 := by
  obtain ⟨rfl, rfl, rfl, rfl⟩ := trapez2_lega.1 h; refine ⟨?_, by norm_num⟩
  rw [← ploscina_trapez (a := 24) (c := 10) (v := 17) 7 (by norm_num) (by norm_num) (by norm_num),
    ← ploscina_premik 0 _ _ _ ⟨-12, -5⟩]
  congr 1 <;> apply Complex.ext <;> norm_num
/-- Naloga 2, korak 7: krog skozi oglišča trapeza (polmer |A| = 13) ima ploščino 169π ≈ 530,93.
trditev: MAT-SS-1/stirikotniki-in-krog#naloga2-korak7
besedilo: »c) Ploščina kroga: $\pi r^2 = 169\pi\,\text{cm}^2 \approx 530{,}93\,\text{cm}^2$.« -/
theorem naloga2_korak7 {A B C D : ℂ} (h : Trapez2 A B C D) : (volume (Metric.closedBall (0 : ℂ) ‖A‖)).toReal = 169 * π ∧
    |169 * π - 53093 / 100| < 5 / 1000 := by
  obtain ⟨-, -, -, -, -, -, -, -, -, -, -, -, k, -⟩ := naloga2; refine ⟨?_, k⟩
  rw [h.1, ploscina_kroga 0 13 (by norm_num)]; ring
example := naloga2_korak2 (trapez2_lega.2 ⟨rfl, rfl, rfl, rfl⟩)
example := naloga2_korak3 (trapez2_lega.2 ⟨rfl, rfl, rfl, rfl⟩)
example := naloga2_korak4 (trapez2_lega.2 ⟨rfl, rfl, rfl, rfl⟩)
example := naloga2_korak5 (trapez2_lega.2 ⟨rfl, rfl, rfl, rfl⟩)
example := naloga2_korak6 (trapez2_lega.2 ⟨rfl, rfl, rfl, rfl⟩)
example := naloga2_korak7 (trapez2_lega.2 ⟨rfl, rfl, rfl, rfl⟩)
/-- Pomožno: če je S središče, D na podaljšku CS, S znotraj kota ACB in ta kot največ π/2, poltrak SD razdeli kot ASB.
pomozno – orodje za `ustno1` (∠ASB = ∠ASD + ∠DSB je izpeljano, ne predpostavljeno) -/
theorem sredisce_znotraj {A B C D S : P} (hA : dist S A = dist S C) (hB : dist S B = dist S C) (hD : Sbtw ℝ C S D)
    (hC : ∠ A C B = ∠ A C S + ∠ S C B) (hφ : ∠ A C B ≤ π / 2) : ∠ A S B = ∠ A S D + ∠ D S B := by
  have i1 := EuclideanGeometry.angle_eq_angle_of_dist_eq hA
  have i2 := EuclideanGeometry.angle_eq_angle_of_dist_eq hB
  have z1 := EuclideanGeometry.exterior_angle_eq_angle_add_angle (p₃ := A) D hD.symm
  have z2 := EuclideanGeometry.exterior_angle_eq_angle_add_angle (p₃ := B) D hD.symm
  have c1 := EuclideanGeometry.angle_comm A C S; have c2 := EuclideanGeometry.angle_comm B C S
  have c3 := EuclideanGeometry.angle_comm D S B; have c4 := EuclideanGeometry.angle_comm S C A
  have c5 := EuclideanGeometry.angle_comm S A C; have c6 := EuclideanGeometry.angle_comm S B C
  have e : ∠ A S D + ∠ D S B = 2 * (∠ A C S + ∠ S C B) := by linarith
  rw [e]
  have hr : 0 < dist S C := dist_pos.2 hD.2.1
  have na : ‖A -ᵥ S‖ = dist S C := by rw [← hA, dist_comm, dist_eq_norm_vsub W]
  have nb : ‖B -ᵥ S‖ = dist S C := by rw [← hB, dist_comm, dist_eq_norm_vsub W]
  have nc : ‖S -ᵥ C‖ = dist S C := (dist_eq_norm_vsub W S C).symm
  have va : A -ᵥ C = (A -ᵥ S) + (S -ᵥ C) := (vsub_add_vsub_cancel _ _ _).symm
  have vb : B -ᵥ C = (B -ᵥ S) + (S -ᵥ C) := (vsub_add_vsub_cancel _ _ _).symm
  have q0 := InnerProductGeometry.cos_angle_mul_norm_mul_norm (A -ᵥ S) (B -ᵥ S)
  have q1 := InnerProductGeometry.cos_angle_mul_norm_mul_norm (A -ᵥ C) (S -ᵥ C)
  have q2 := InnerProductGeometry.cos_angle_mul_norm_mul_norm (S -ᵥ C) (B -ᵥ C)
  have q3 := InnerProductGeometry.cos_angle_mul_norm_mul_norm (A -ᵥ C) (B -ᵥ C)
  have m1 : ‖A -ᵥ C‖ ^ 2 = 2 * inner ℝ (A -ᵥ C) (S -ᵥ C) := by
    rw [va, norm_add_sq_real, inner_add_left, real_inner_self_eq_norm_sq, na, nc]; ring
  have m2 : ‖B -ᵥ C‖ ^ 2 = 2 * inner ℝ (S -ᵥ C) (B -ᵥ C) := by
    rw [vb, norm_add_sq_real, inner_add_right, real_inner_self_eq_norm_sq, nb, nc, real_inner_comm]; ring
  have m3 : inner ℝ (A -ᵥ C) (B -ᵥ C) = inner ℝ (A -ᵥ S) (B -ᵥ S) + inner ℝ (A -ᵥ C) (S -ᵥ C) +
      inner ℝ (S -ᵥ C) (B -ᵥ C) - dist S C ^ 2 := by
    rw [va, vb]; simp only [inner_add_left, inner_add_right, real_inner_self_eq_norm_sq, nc]; ring
  change Real.cos (∠ A S B) * _ = _ at q0
  change Real.cos (∠ A C S) * _ = _ at q1
  change Real.cos (∠ S C B) * _ = _ at q2
  change Real.cos (∠ A C B) * _ = _ at q3
  rw [hC, Real.cos_add] at q3
  rw [na, nb] at q0
  rw [nc] at q1 q2
  have hs1 := Real.sin_sq_add_cos_sq (∠ A C S); have hs2 := Real.sin_sq_add_cos_sq (∠ S C B)
  generalize dist S C = r at *
  have l1 : ‖A -ᵥ C‖ = 2 * r * Real.cos (∠ A C S) := by
    rcases eq_or_ne ‖A -ᵥ C‖ 0 with h | h
    · have hz : A = C := vsub_eq_zero_iff_eq.1 (norm_eq_zero.1 h)
      rw [h, hz, EuclideanGeometry.angle_self_left, Real.cos_pi_div_two, mul_zero]
    · apply mul_left_cancel₀ h; linear_combination m1 - 2 * q1
  have l2 : ‖B -ᵥ C‖ = 2 * r * Real.cos (∠ S C B) := by
    rcases eq_or_ne ‖B -ᵥ C‖ 0 with h | h
    · have hz : B = C := vsub_eq_zero_iff_eq.1 (norm_eq_zero.1 h)
      rw [h, hz, EuclideanGeometry.angle_self_right, Real.cos_pi_div_two, mul_zero]
    · apply mul_left_cancel₀ h; linear_combination m2 - 2 * q2
  rw [m3, ← q0, ← q1, ← q2, l1, l2] at q3
  apply Real.injOn_cos ⟨EuclideanGeometry.angle_nonneg _ _ _, EuclideanGeometry.angle_le_pi _ _ _⟩
    ⟨by linarith [EuclideanGeometry.angle_nonneg A C S, EuclideanGeometry.angle_nonneg S C B], by linarith⟩
  rw [Real.cos_two_mul, Real.cos_add]
  apply mul_left_cancel₀ (pow_ne_zero 2 hr.ne')
  generalize Real.cos (∠ A C S) = x at *
  generalize Real.cos (∠ S C B) = y at *
  generalize Real.sin (∠ A C S) = s at *
  generalize Real.sin (∠ S C B) = t at *
  linear_combination -q3 - 2 * r ^ 2 * (t ^ 2 * hs1 + (1 - x ^ 2) * hs2)
/-- Ustno vprašanje 1 (vsi koraki): enaki koti φ₁, φ₂ ob osnovnicah, zunanja kota 2φ₁, 2φ₂; ko S leži znotraj kota ACB
(φ = φ₁ + φ₂) in je φ ≤ π/2, je α = ∠ASB = ∠ASD + ∠BSD = 2φ₁ + 2φ₂ = 2φ.
trditev: MAT-SS-1/stirikotniki-in-krog#ustno1
besedilo: »Trikotnika $SAC$ in $SBC$ sta enakokraka, ker sta $SA$, $SB$ in $SC$ polmeri, zato je $\angle SAC = \angle SCA = \varphi_1$ in $\angle SBC = \angle SCB = \varphi_2$. Kot $\angle ASD$ je zunanji kot trikotnika $SAC$, zato je enak vsoti nenaležnih notranjih kotov, $2\varphi_1$; enako je $\angle BSD = 2\varphi_2$. Ker leži $S$ znotraj obodnega kota, je $\varphi = \varphi_1 + \varphi_2$ in središčni kot $\alpha = \angle ASB = \angle ASD + \angle BSD = 2\varphi_1 + 2\varphi_2 = 2\varphi$, torej je obodni kot polovica središčnega.« -/
theorem ustno1 {A B C D S : P} (hA : dist S A = dist S C) (hB : dist S B = dist S C) (hD : Sbtw ℝ C S D) (hC : ∠ A C B =
    ∠ A C S + ∠ S C B) (hφ : ∠ A C B ≤ π / 2) : ∠ S A C = ∠ S C A ∧ ∠ S B C = ∠ S C B ∧ ∠ A S D = 2 * ∠ S C A ∧
      ∠ B S D = 2 * ∠ S C B ∧ ∠ A C B = ∠ S C A + ∠ S C B ∧ ∠ A S B = ∠ A S D + ∠ B S D ∧
      ∠ A S B = 2 * ∠ S C A + 2 * ∠ S C B ∧ ∠ A S B = 2 * ∠ A C B := by
  have hS := sredisce_znotraj hA hB hD hC hφ
  have i1 := EuclideanGeometry.angle_eq_angle_of_dist_eq hA; have i2 := EuclideanGeometry.angle_eq_angle_of_dist_eq hB
  have z1 := EuclideanGeometry.exterior_angle_eq_angle_add_angle (p₃ := A) D hD.symm
  have z2 := EuclideanGeometry.exterior_angle_eq_angle_add_angle (p₃ := B) D hD.symm
  have c1 := EuclideanGeometry.angle_comm A C S; have c2 := EuclideanGeometry.angle_comm B C S
  have c3 := EuclideanGeometry.angle_comm D S B; have c4 := EuclideanGeometry.angle_comm S C A
  have c5 := EuclideanGeometry.angle_comm S A C; have c6 := EuclideanGeometry.angle_comm S B C
  have k := obodni_kot hA hB hD hC hS
  refine ⟨by linarith, by linarith, by linarith, by linarith, by linarith, by linarith, by linarith, k⟩
example := ustno1 lega_i.1 lega_i.2.1 lega_i.2.2.1 lega_i.2.2.2.1 (by
  have h := obodni_kot lega_i.1 lega_i.2.1 lega_i.2.2.1 lega_i.2.2.2.1 lega_i.2.2.2.2
  linarith [EuclideanGeometry.angle_le_pi Complex.I (0 : ℂ) (-Complex.I)])
/-- Ustno vprašanje 3: trapez T = (0, a, p + c + vi, p + vi) in T′, zasukan za 180° okoli razpolovišča kraka BC (z ↦ B + C −
z), ležita brez prekrivanja v paralelogramu z osnovnico a + c in višino v, vsak ima polovico ploščine: S = m·v.
trditev: MAT-SS-1/stirikotniki-in-krog#ustno3
besedilo: »Trapezu dodamo enak trapez, zasukan za $180^\circ$ okoli razpolovišča enega kraka. Skupaj sestavita paralelogram z osnovnico $a + c$ in višino $v$. Ploščina paralelograma je $(a + c) \cdot v$, trapez pa je njegova polovica, zato je $S = \dfrac{(a + c)\, v}{2}$. Ker je srednjica $m = \dfrac{a + c}{2}$, velja tudi $S = m \cdot v$.« -/
theorem ustno3 {a c v : ℝ} (p : ℝ) (ha : 0 < a) (hc : 0 < c) (hv : 0 < v) :
    let T := Lik 0 a ⟨p + c, v⟩ ⟨p, v⟩
    let T' := {z : ℂ | (a : ℂ) + ⟨p + c, v⟩ - z ∈ T}
    let R := Lik 0 (a + c : ℝ) ⟨p + (a + c), v⟩ ⟨p, v⟩
    T ⊆ R ∧ T' ⊆ R ∧ Disjoint T T' ∧ (volume R).toReal = (a + c) * v ∧ (volume T').toReal = (volume T).toReal ∧
      (volume T).toReal = (volume R).toReal / 2 ∧ (volume T).toReal = (a + c) * v / 2 ∧
      (volume T).toReal = (a + c) / 2 * v := by
  intro T T' R; have hT : (volume T).toReal = (a + c) * v / 2 := ploscina_trapez p ha hc hv
  have hR : (volume R).toReal = (a + c) * v := s_paralelogram p (by positivity) hv
  have k : ∀ z ∈ T, (0 < z.im ∧ z.im < v) ∧ 0 < z.re * v - p * z.im ∧
      0 < (p + c - a) * z.im - v * (z.re - a) := by
    intro z hz
    simp only [T, Lik, Set.mem_ofPred_eq, Complex.zero_re, Complex.zero_im, Complex.ofReal_re, Complex.ofReal_im] at hz
    obtain ⟨a1, a2, a3, a4⟩ := hz
    exact ⟨⟨by by_contra hh; nlinarith, by by_contra hh; nlinarith⟩, by linarith, by linarith⟩
  have k' : ∀ z ∈ T', (0 < z.im ∧ z.im < v) ∧ 0 < (a + p + c - z.re) * v - p * (v - z.im) ∧
      0 < (p + c - a) * (v - z.im) - v * (p + c - z.re) := by
    intro z hz; have := k _ hz; simp at this
    exact ⟨⟨this.1.2, this.1.1⟩, by linarith [this.2.1], by linarith [this.2.2]⟩
  refine ⟨fun z hz => ?_, fun z hz => ?_, ?_, hR, ?_, by rw [hT, hR], hT, by rw [hT]; ring⟩
  · obtain ⟨⟨a1, a2⟩, a3, a4⟩ := k z hz
    simp only [R, Lik, Set.mem_ofPred_eq, Complex.zero_re, Complex.zero_im, Complex.ofReal_re, Complex.ofReal_im]
    refine ⟨by nlinarith, by nlinarith, by nlinarith, by linarith⟩
  · obtain ⟨⟨a1, a2⟩, a3, a4⟩ := k' z hz
    simp only [R, Lik, Set.mem_ofPred_eq, Complex.zero_re, Complex.zero_im, Complex.ofReal_re, Complex.ofReal_im]
    refine ⟨by nlinarith, by nlinarith, by nlinarith, by nlinarith⟩
  · refine Set.disjoint_left.2 fun z hz hz' => ?_
    linarith [(k z hz).2.2, (k' z hz').2.2]
  · congr 1
    exact (Measure.measurePreserving_sub_left volume ((a : ℂ) + ⟨p + c, v⟩)).measure_preimage_equiv
      (f := MeasurableEquiv.subLeft _) T
example := ustno3 (a := 14) (c := 8) (v := 4) 3 (by norm_num) (by norm_num) (by norm_num)
/-- Korak za korakom (pravokotnik 9 × 12): S = 108, o = 2(9 + 12) = 42, d = √(9² + 12²) = √225 = 15, R = 7,5,
S_k = π·7,5² = 56,25π ≈ 176,71, delež 108/(56,25π) ≈ 0,611 (≈ 61 %), o_k = 2π·7,5 = 15π ≈ 47,12 > 42.
trditev: MAT-SS-1/stirikotniki-in-krog#korak-za-korakom
besedilo: »**Polmer očrtane krožnice:** $R = \dfrac{d}{2} = 7{,}5\,\text{cm}$. 5. **Ploščina kroga:** $S_k = \pi \cdot 7{,}5^2 = 56{,}25\pi \approx 176{,}71\,\text{cm}^2$. 6. **Delež pravokotnika v krogu:** $\dfrac{108}{176{,}71} \approx 0{,}611$, torej približno $61\,\%$. 7. **Obseg kroga:** $o = 2\pi \cdot 7{,}5 = 15\pi \approx 47{,}12\,\text{cm}$, kar je več kot obseg pravokotnika ($42\,\text{cm}$).« -/
theorem korak_za_korakom : (9 : ℝ) * 12 = 108 ∧ (2 : ℝ) * (9 + 12) = 42 ∧ √((9 : ℝ) ^ 2 + 12 ^ 2) = √225 ∧
    √(225 : ℝ) = 15 ∧ (15 : ℝ) / 2 = 75 / 10 ∧ π * (75 / 10) ^ 2 = 5625 / 100 * π ∧
    |5625 / 100 * π - 17671 / 100| < 5 / 1000 ∧ |108 / (5625 / 100 * π) - 611 / 1000| < 5 / 10000 ∧
    |108 / (5625 / 100 * π) * 100 - 61| < 1 / 2 ∧ 2 * π * (75 / 10) = 15 * π ∧ |15 * π - 4712 / 100| < 5 / 1000 ∧
    42 < 15 * π := by
  obtain ⟨pl, pu⟩ := pi_meje; have hp : 0 < 5625 / 100 * π := by positivity
  refine ⟨by norm_num, by norm_num, by norm_num, ?_, by norm_num, by ring, ?_, ?_, ?_, by ring, ?_, by linarith⟩
  · rw [show (225 : ℝ) = 15 ^ 2 by norm_num, sqrt_kv (by norm_num)]
  all_goals rw [abs_lt]; constructor
  all_goals first
    | linarith
    | (rw [lt_sub_iff_add_lt, lt_div_iff₀ hp]; nlinarith)
    | (rw [sub_lt_iff_lt_add, div_lt_iff₀ hp]; nlinarith)
    | (rw [lt_sub_iff_add_lt, div_mul_eq_mul_div, lt_div_iff₀ hp]; nlinarith)
    | (rw [sub_lt_iff_lt_add, div_mul_eq_mul_div, div_lt_iff₀ hp]; nlinarith)
/-- Korak za korakom 1: pravokotnik 0, 9, 9 + 12i, 12i ima ploščino 9·12 = 108 in obseg 2(9 + 12) = 42.
trditev: MAT-SS-1/stirikotniki-in-krog#korak-ploscina
besedilo: »**Ploščina in obseg pravokotnika:** $S = 9 \cdot 12 = 108\,\text{cm}^2$, $o = 2 \cdot (9 + 12) = 42\,\text{cm}$.« -/
theorem korak_ploscina : ploscina 0 (9 : ℝ) ⟨9, 12⟩ ⟨0, 12⟩ = 9 * 12 ∧ (9 : ℝ) * 12 = 108 ∧ obseg (0 : ℂ) 9 ⟨9, 12⟩ ⟨0,
    12⟩ = 2 * (9 + 12) ∧ (2 : ℝ) * (9 + 12) = 42 := by
  refine ⟨s_pravokotnik (by norm_num) (by norm_num), by norm_num, ?_, by norm_num⟩
  rw [obseg, dist_c (d := 9) (by norm_num) (by norm_num), dist_c (d := 12) (by norm_num) (by norm_num),
    dist_c (d := 9) (by norm_num) (by norm_num), dist_c (d := 12) (by norm_num) (by norm_num)]; norm_num
/-- Korak za korakom 2: diagonali istega pravokotnika sta dolgi √(9² + 12²) = √225 = 15.
trditev: MAT-SS-1/stirikotniki-in-krog#korak-diagonala
besedilo: »**Diagonala:** $d = \sqrt{9^2 + 12^2} = \sqrt{225} = 15\,\text{cm}$.« -/
theorem korak_diagonala : dist (0 : ℂ) ⟨9, 12⟩ = √(9 ^ 2 + 12 ^ 2) ∧ dist (9 : ℂ) ⟨0, 12⟩ = √(9 ^ 2 + 12 ^ 2) ∧ √((9 :
    ℝ) ^ 2 + 12 ^ 2) = √225 ∧ √(225 : ℝ) = 15 := by
  refine ⟨?_, ?_, by norm_num, korak_za_korakom.2.2.2.1⟩ <;> rw [Complex.dist_eq_re_im] <;> norm_num
/-- Korak za korakom 4: središče diagonale (4,5, 6) je od vseh oglišč oddaljeno R = d/2 = 7,5.
trditev: MAT-SS-1/stirikotniki-in-krog#korak-polmer
besedilo: »**Polmer očrtane krožnice:** $R = \dfrac{d}{2} = 7{,}5\,\text{cm}$.« -/
theorem korak_polmer : let O : ℂ := ⟨9 / 2, 6⟩
    O = midpoint ℝ 0 ⟨9, 12⟩ ∧ (∀ X ∈ ({0, 9, ⟨9, 12⟩, ⟨0, 12⟩} : Set ℂ), dist O X = 75 / 10) ∧
      dist (0 : ℂ) ⟨9, 12⟩ / 2 = 75 / 10 := by
  refine ⟨?_, ?_, ?_⟩
  · rw [midpoint_eq_smul_add]; apply Complex.ext <;> norm_num
  · rintro X (rfl | rfl | rfl | rfl) <;> exact dist_c (by norm_num) (by norm_num)
  · rw [dist_c (d := 15) (by norm_num) (by norm_num)]; norm_num
/-- Korak za korakom 5: očrtani krog ima ploščino π·7,5² = 56,25π ≈ 176,71.
trditev: MAT-SS-1/stirikotniki-in-krog#korak-krog
besedilo: »**Ploščina kroga:** $S_k = \pi \cdot 7{,}5^2 = 56{,}25\pi \approx 176{,}71\,\text{cm}^2$.« -/
theorem korak_krog : (volume (Metric.closedBall (⟨9 / 2, 6⟩ : ℂ) (75 / 10))).toReal = π * (75 / 10) ^ 2 ∧ π * (75 / 10)
    ^ 2 = 5625 / 100 * π ∧ |5625 / 100 * π - 17671 / 100| < 5 / 1000 :=
  ⟨ploscina_kroga _ _ (by norm_num), korak_za_korakom.2.2.2.2.2.1, korak_za_korakom.2.2.2.2.2.2.1⟩
/-- Korak za korakom 7: obseg kroga je 2π·7,5 = 15π ≈ 47,12, več od obsega pravokotnika 42.
trditev: MAT-SS-1/stirikotniki-in-krog#korak-obseg-kroga
besedilo: »**Obseg kroga:** $o = 2\pi \cdot 7{,}5 = 15\pi \approx 47{,}12\,\text{cm}$, kar je več kot obseg pravokotnika ($42\,\text{cm}$).« -/
theorem korak_obseg_kroga : lok (75 / 10) (2 * π) = 2 * π * (75 / 10) ∧ 2 * π * (75 / 10) = 15 * π ∧ |15 * π - 4712 /
    100| < 5 / 1000 ∧ obseg (0 : ℂ) 9 ⟨9, 12⟩ ⟨0, 12⟩ = 42 ∧ 42 < lok (75 / 10) (2 * π) := by
  obtain ⟨-, -, -, -, -, -, -, -, -, k1, k2, k3⟩ := korak_za_korakom; have h := (krog 0 (r := 75 / 10) (by norm_num)).1
  have o : obseg (0 : ℂ) 9 ⟨9, 12⟩ ⟨0, 12⟩ = 42 := by rw [korak_ploscina.2.2.1]; norm_num
  exact ⟨h, k1, k2, o, by rw [h, k1]; exact k3⟩
/-- Kot zgodba: trikotnik iz vrvice s stranicama 3 in 4 ob oglišču A in razdaljo 5 med oznakama B, C ima pri A pravi kot.
trditev: MAT-SS-1/stirikotniki-in-krog#zgodba-vogal
besedilo: »$3^2 + 4^2 = 25 = 5^2$, trikotnik iz vrvice je torej pravokoten (obrat Pitagorovega izreka).« -/
theorem zgodba_vogal {A B C : P} (h1 : dist B A = 3) (h2 : dist C A = 4) (h3 : dist B C = 5) : (3 : ℝ) ^ 2 + 4 ^ 2 = 25
    ∧ (25 : ℝ) = 5 ^ 2 ∧ ∠ B A C = π / 2 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  refine (EuclideanGeometry.dist_sq_eq_dist_sq_add_dist_sq_iff_angle_eq_pi_div_two B A C).mp ?_
  rw [h1, h2, h3]; norm_num
example := zgodba_vogal (A := (0 : ℂ)) (B := 3) (C := ⟨0, 4⟩) (dist_c (by norm_num) (by norm_num))
  (dist_c (by norm_num) (by norm_num)) (dist_c (by norm_num) (by norm_num))
/-- Kot zgodba: 3² + 4² = 25 = 5² (obrat Pitagore, `pravokotnik`), S = (180 + 120)·80/2 = 12000 cm² = 1,2 m²,
2π·30 ≈ 188,5, π·30² ≈ 2827.
trditev: MAT-SS-1/stirikotniki-in-krog#zgodba
besedilo: »$S = \dfrac{(180 + 120) \cdot 80}{2} = 12000\,\text{cm}^2$, torej $1{,}2\,\text{m}^2$« -/
theorem zgodba : (3 : ℝ) ^ 2 + 4 ^ 2 = 25 ∧ (25 : ℝ) = 5 ^ 2 ∧ ((180 : ℝ) + 120) * 80 / 2 = 12000 ∧
    (12000 : ℝ) / 10000 = 12 / 10 ∧ |2 * π * 30 - 1885 / 10| < 5 / 100 ∧ |π * 30 ^ 2 - 2827| < 1 / 2 := by
  obtain ⟨l, u⟩ := pi_meje
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-! ## Preveri se
Preveri se 1 (romb) pokrivata `romb` in `paralelogram`, Preveri se 3 (obodna kota nad istim lokom) `obodna_enaka`,
Preveri se 5 (središče s kotnikom) `tales`. -/
/-- Preveri se 2: r = 0,6, S = π·0,6² = 0,36π ≈ 1,13 (napačni: π·1,2² ≈ 4,52, obseg 2π·0,6 ≈ 3,77).
trditev: MAT-SS-1/stirikotniki-in-krog#kviz2
besedilo: »$r = 0{,}6\,\text{m}$, $S = \pi r^2 = \pi \cdot 0{,}36 \approx 1{,}13\,\text{m}^2$.« -/
theorem kviz2 : (12 / 10 : ℝ) / 2 = 6 / 10 ∧ π * (6 / 10) ^ 2 = 36 / 100 * π ∧ |36 / 100 * π - 113 / 100| < 5 / 1000 ∧
    |π * (12 / 10) ^ 2 - 452 / 100| < 5 / 1000 ∧ |2 * π * (6 / 10) - 377 / 100| < 5 / 1000 := by
  obtain ⟨l, u⟩ := pi_meje; refine ⟨by norm_num, by ring, ?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> nlinarith
/-- Preveri se 4: S = (11 + 9)v/2 = 60 ⇔ v = 6 (napačno: 60/20 = 3, 60/11 ≈ 5,45).
trditev: MAT-SS-1/stirikotniki-in-krog#kviz4
besedilo: »Iz $S = \dfrac{(a + c)\, v}{2}$ sledi $v = \dfrac{2S}{a + c} = \dfrac{120}{20} = 6\,\text{cm}$.« -/
theorem kviz4 (v : ℝ) : ((11 : ℝ) + 9) * v / 2 = 60 ↔ v = 6 := by
  constructor
  · intro h; linarith
  · rintro rfl; norm_num
/-- Preveri se 4 (pozabljena polovica): iz S = (a + c)v/2 sledi v = 2S/(a + c); S/(a + c) da 60/20 = 3, kar ni v.
trditev: MAT-SS-1/stirikotniki-in-krog#kviz4-polovica
besedilo: »je v formuli deljenje z $2$: $v = \dfrac{2S}{a + c}$, ne $\dfrac{S}{a + c}$.« -/
theorem kviz4_polovica {a c v : ℝ} (p : ℝ) (ha : 0 < a) (hc : 0 < c) (hv : 0 < v) : v = 2 * ploscina 0 a ⟨p + c, v⟩ ⟨p,
    v⟩ / (a + c) ∧ v ≠ ploscina 0 a ⟨p + c, v⟩ ⟨p, v⟩ / (a + c) ∧ (60 : ℝ) / (11 + 9) = 3 := by
  have h : a + c ≠ 0 := by positivity
  rw [ploscina_trapez p ha hc hv]; refine ⟨by field_simp, fun e => ?_, by norm_num⟩
  field_simp at e; linarith
example := kviz4_polovica (a := 11) (c := 9) (v := 6) 1 (by norm_num) (by norm_num) (by norm_num)
/-- Preveri se 4 (napačni odgovori): 60/20 = 3 in 60/11 ≈ 5,45.
trditev: MAT-SS-1/stirikotniki-in-krog#kviz4-napacni
besedilo: »Računal si kot pri paralelogramu z eno osnovnico, $\dfrac{60}{11} \approx 5{,}45$.« -/
theorem kviz4_napacni : (60 : ℝ) / 20 = 3 ∧ |(60 : ℝ) / 11 - 545 / 100| < 5 / 1000 := by
  refine ⟨by norm_num, ?_⟩; rw [abs_lt]; norm_num

end Evklid.Lekcije.MAT_SS_1.StirikotnikiInKrog
