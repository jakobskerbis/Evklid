/-
vir: content/lessons/UNI-ULFMF-ANALIZA1/posploseni-integral.md
sha256: f97ed337c47b6c0dd41534a0e9ffbef018fd0ee93de321db8ef3f6c3b52ddec6
Model: `KI f a L` pomeni ∫_a^∞ f = L kot limita ∫_a^b f (b → ∞), `KS f a b L` integral s singularnostjo v a kot limita ∫_{a+ε}^b f (ε → 0⁺), `KM f c L`
pomeni ∫_{−∞}^c f = L; `Konv`, `KonvS`, `KonvD`, `KonvM` pomenijo, da je f integrabilna na vsakem vmesnem
omejenem intervalu in da je limita končna, negacija divergenco. Integrandi v primerih divergence so na vmesnih intervalih zvezni, zato negacija pomeni,
da končne limite ni (`kiE`, `ksE`, `konvergenca`). Znotraj je Mathlibov integral po [a, b]; integrabilnost
je `IntervalIntegrable`. x^p je realna potenca, x^(−p) je zapisano kot 1/x^p. Enote (km, km/h) so izpuščene; »≈« je dokazan z mejo napake.
Ni v Leanu: zgodbe, risbe in razrez na pasove, navodila in seznam za izpit, Riemannova definicija, numerična vrednost ∫₁^∞ e^(−x²) ≈ 0,139,
splošna limitna oblika primerjalnega kriterija, primerjalni kriterij pri singularnosti na končnem intervalu za poljubni funkciji (dokazan je za funkciji,
zvezni na (0, ∞), s singularnostjo v 0), konvergenca in pogojna konvergenca ∫₁^∞ sin x/x, neelementarnost primitivne funkcije e^(−x²).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFMF_ANALIZA1.PosploseniIntegral

open Set Real MeasureTheory Filter Topology

/-- ∫_a^∞ f = L. -/
def KI (f : ℝ → ℝ) (a L : ℝ) : Prop := Tendsto (fun b => ∫ x in a..b, f x) atTop (𝓝 L)

/-- ∫_a^∞ f konvergira: f je integrabilna na vsakem [a, b], limita je končna. -/
def Konv (f : ℝ → ℝ) (a : ℝ) : Prop := (∀ b ≥ a, IntervalIntegrable f volume a b) ∧ ∃ L, KI f a L

/-- ∫_a^b f = L, singularnost v a. -/
def KS (f : ℝ → ℝ) (a b L : ℝ) : Prop := Tendsto (fun ε => ∫ x in (a + ε)..b, f x) (𝓝[>] 0) (𝓝 L)

/-- ∫_a^b f s singularnostjo v a konvergira: f je integrabilna na vsakem [c, b] z a < c, limita je končna. -/
def KonvS (f : ℝ → ℝ) (a b : ℝ) : Prop := (∀ c ∈ Ioc a b, IntervalIntegrable f volume c b) ∧ ∃ L, KS f a b L

/-- ∫_a^b f s singularnostjo v b konvergira. -/
def KonvD (f : ℝ → ℝ) (a b : ℝ) : Prop := (∀ c ∈ Ico a b, IntervalIntegrable f volume a c) ∧ ∃ L, Tendsto (fun ε => ∫ x in a..(b - ε), f x) (𝓝[>] 0) (𝓝 L)

/-- ∫_{−∞}^c f = L. -/
def KM (f : ℝ → ℝ) (c L : ℝ) : Prop := Tendsto (fun a => ∫ x in a..c, f x) atBot (𝓝 L)

/-- ∫_{−∞}^c f konvergira. -/
def KonvM (f : ℝ → ℝ) (c : ℝ) : Prop := (∀ a ≤ c, IntervalIntegrable f volume a c) ∧ ∃ L, KM f c L

/-- pomozno -/
theorem poz {a b x : ℝ} (ha : 0 < a) (hb : 0 < b) (h : x ∈ uIcc a b) : 0 < x := (lt_min ha hb).trans_le h.1

/-- pomozno -/
theorem intg {f : ℝ → ℝ} (hc : ContinuousOn f (Ioi 0)) {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : IntervalIntegrable f volume a b :=
  (hc.mono fun _ hx => poz ha hb hx).intervalIntegrable

/-- pomozno -/
theorem kiK {f : ℝ → ℝ} (hc : ContinuousOn f (Ioi 0)) {a L : ℝ} (ha : 0 < a) (h : KI f a L) : Konv f a :=
  ⟨fun _ hb => intg hc ha (ha.trans_le hb), L, h⟩

/-- pomozno -/
theorem ksK {f : ℝ → ℝ} (hc : ContinuousOn f (Ioi 0)) {b L : ℝ} (h : KS f 0 b L) : KonvS f 0 b :=
  ⟨fun _ hc' => intg hc hc'.1 (hc'.1.trans_le hc'.2), L, h⟩

/-- Za f, zvezno na (0, ∞), divergenca pomeni natanko, da končne limite ni (integrabilnost je izpolnjena).
pomozno -/
theorem kiE {f : ℝ → ℝ} (hc : ContinuousOn f (Ioi 0)) {a : ℝ} (ha : 0 < a) : ¬ Konv f a ↔ ¬ ∃ L, KI f a L :=
  not_congr ⟨fun h => h.2, fun ⟨_, h⟩ => kiK hc ha h⟩

example := kiE (f := fun x => 1 / x) (continuousOn_const.div continuousOn_id fun _ hx => ne_of_gt hx) one_pos

/-- Enako pri singularnosti v 0.
pomozno -/
theorem ksE {f : ℝ → ℝ} (hc : ContinuousOn f (Ioi 0)) (b : ℝ) : ¬ KonvS f 0 b ↔ ¬ ∃ L, KS f 0 b L :=
  not_congr ⟨fun h => h.2, fun ⟨_, h⟩ => ksK hc h⟩

example := ksE (f := fun x => 1 / x) (continuousOn_const.div continuousOn_id fun _ hx => ne_of_gt hx) 1

/-- pomozno -/
theorem pcz (p : ℝ) : ContinuousOn (fun x : ℝ => 1 / x ^ p) (Ioi 0) :=
  continuousOn_const.div (continuousOn_id.rpow_const fun _ hx => Or.inl (ne_of_gt hx)) fun _ hx => (rpow_pos_of_pos hx p).ne'

/-- Newton-Leibniz na (0, ∞).
pomozno -/
theorem nlp {f F : ℝ → ℝ} (h : ∀ x > 0, HasDerivAt F (f x) x) (hc : ContinuousOn f (Ioi 0)) {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    ∫ x in a..b, f x = F b - F a :=
  intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x hx => h x (poz ha hb hx)) (intg hc ha hb)

/-- pomozno -/
theorem ena0 : ∀ᶠ ε : ℝ in 𝓝[>] 0, 0 < ε := self_mem_nhdsWithin

/-- pomozno -/
theorem kiF {f F : ℝ → ℝ} (h : ∀ x > 0, HasDerivAt F (f x) x) (hc : ContinuousOn f (Ioi 0)) {a M : ℝ} (ha : 0 < a) (hM : Tendsto F atTop (𝓝 M)) :
    KI f a (M - F a) := by
  refine (hM.sub_const (F a)).congr' ?_
  filter_upwards [eventually_gt_atTop 0] with b hb using (nlp h hc ha hb).symm

/-- pomozno -/
theorem ksF {f F : ℝ → ℝ} (h : ∀ x > 0, HasDerivAt F (f x) x) (hc : ContinuousOn f (Ioi 0)) {b m : ℝ} (hb : 0 < b) (hm : Tendsto F (𝓝[>] 0) (𝓝 m)) :
    KS f 0 b (F b - m) := by
  refine (hm.const_sub (F b)).congr' ?_
  filter_upwards [ena0] with ε he
  rw [zero_add]; exact (nlp h hc he hb).symm

/-- pomozno -/
theorem c0 {F : ℝ → ℝ} (h : ContinuousAt F 0) : Tendsto F (𝓝[>] 0) (𝓝 (F 0)) := h.tendsto.mono_left nhdsWithin_le_nhds

/-- pomozno -/
theorem ip2 {b : ℝ} (hb : 0 < b) : ∫ x in (1 : ℝ)..b, 1 / x ^ 2 = 1 - 1 / b := by
  have d : ∀ x > 0, HasDerivAt (fun x : ℝ => -(1 / x)) (1 / x ^ 2) x := fun x hx => by
    have := (hasDerivAt_inv (ne_of_gt hx)).neg
    simp only [one_div]; exact this.congr_deriv (by rw [neg_neg])
  have c : ContinuousOn (fun x : ℝ => 1 / x ^ 2) (Ioi 0) := continuousOn_const.div (by fun_prop) fun x hx => pow_ne_zero 2 (ne_of_gt hx)
  rw [nlp d c one_pos hb]; ring

/-- pomozno -/
theorem ip1 {b : ℝ} (hb : 0 < b) : ∫ x in (1 : ℝ)..b, 1 / x = log b := by rw [integral_one_div_of_pos one_pos hb, div_one]

/-- pomozno -/
theorem lim1b : Tendsto (fun b : ℝ => 1 - 1 / b) atTop (𝓝 1) := by
  have := (tendsto_inv_atTop_zero (𝕜 := ℝ)).const_sub 1
  rw [sub_zero] at this; simpa only [one_div] using this

/-- pomozno -/
theorem k2 : KI (fun x => 1 / x ^ 2) 1 1 := lim1b.congr' (by filter_upwards [eventually_gt_atTop 0] with b hb using (ip2 hb).symm)

/-- pomozno -/
theorem k2K : Konv (fun x => 1 / x ^ 2) 1 := kiK (continuousOn_const.div (by fun_prop) fun x hx => pow_ne_zero 2 (ne_of_gt hx)) one_pos k2

/-- pomozno -/
theorem k1inf : Tendsto (fun b => ∫ x in (1 : ℝ)..b, 1 / x) atTop atTop :=
  tendsto_log_atTop.congr' (by filter_upwards [eventually_gt_atTop 0] with b hb using (ip1 hb).symm)

/-- pomozno -/
theorem k1 : ¬ Konv (fun x => 1 / x) 1 := fun ⟨_, L, h⟩ => not_tendsto_nhds_of_tendsto_atTop k1inf L h

/-- ∫ x^(−p) med pozitivnima mejama.
pomozno -/
theorem ip {p : ℝ} (hp : p ≠ 1) {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : ∫ x in a..b, 1 / x ^ p = (b ^ (1 - p) - a ^ (1 - p)) / (1 - p) := by
  have e : ∫ x in a..b, 1 / x ^ p = ∫ x in a..b, x ^ (-p) := intervalIntegral.integral_congr fun x hx => by
    show 1 / x ^ p = x ^ (-p); rw [Real.rpow_neg (poz ha hb hx).le, one_div]
  rw [e, integral_rpow (Or.inr ⟨fun h => hp (by linarith), fun h => lt_irrefl _ (poz ha hb h)⟩), show -p + 1 = 1 - p by ring]

/-- pomozno -/
theorem ipe {b : ℝ} : ∫ x in (1 : ℝ)..b, 1 / x ^ (1 : ℝ) = ∫ x in (1 : ℝ)..b, 1 / x := by simp only [Real.rpow_one]

/-- pomozno -/
theorem pin (p : ℝ) : (1 < p → KI (fun x => 1 / x ^ p) 1 (1 / (p - 1))) ∧ (p ≤ 1 → Tendsto (fun b => ∫ x in (1 : ℝ)..b, 1 / x ^ p) atTop atTop) := by
  constructor
  · intro h
    have t := ((tendsto_rpow_neg_atTop (sub_pos.2 h)).sub_const 1).div_const (1 - p)
    rw [show (0 - 1) / (1 - p) = 1 / (p - 1) by rw [zero_sub, ← neg_sub p 1, neg_div_neg_eq]] at t
    refine t.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with b hb
    rw [ip h.ne' one_pos hb, Real.one_rpow, neg_sub]
  · intro h
    rcases h.lt_or_eq with h | rfl
    · have t := (tendsto_atTop_add_const_right _ (-1) (tendsto_rpow_atTop (sub_pos.2 h))).atTop_div_const (sub_pos.2 h)
      refine t.congr' ?_
      filter_upwards [eventually_gt_atTop 0] with b hb
      rw [ip h.ne one_pos hb, Real.one_rpow, ← sub_eq_add_neg]
    · simp only [ipe]; exact k1inf

/-- pomozno -/
theorem pinf (p : ℝ) : Konv (fun x => 1 / x ^ p) 1 ↔ 1 < p :=
  ⟨fun ⟨_, L, h⟩ => by by_contra k; exact not_tendsto_nhds_of_tendsto_atTop ((pin p).2 (not_lt.1 k)) L h, fun h => kiK (pcz p) one_pos ((pin p).1 h)⟩

/-- pomozno -/
theorem pn (p : ℝ) : (p < 1 → KS (fun x => 1 / x ^ p) 0 1 (1 / (1 - p))) ∧ (1 ≤ p → Tendsto (fun ε => ∫ x in (0 + ε)..1, 1 / x ^ p) (𝓝[>] 0) atTop) := by
  constructor
  · intro h
    have q := sub_pos.2 h
    have z := c0 (F := fun x => x ^ (1 - p)) (Real.continuousAt_rpow_const _ _ (Or.inr q.le))
    simp only [Real.zero_rpow q.ne'] at z
    have t := (z.const_sub 1).div_const (1 - p)
    rw [sub_zero] at t
    refine t.congr' ?_
    filter_upwards [ena0] with ε he
    rw [zero_add, ip h.ne he one_pos, Real.one_rpow]
  · intro h
    rcases h.lt_or_eq with h | rfl
    · have q := sub_pos.2 h
      have t := (tendsto_atTop_add_const_right _ (-1) (tendsto_rpow_neg_nhdsGT_zero (y := 1 - p) (by linarith))).atTop_div_const q
      refine t.congr' ?_
      filter_upwards [ena0] with ε he
      rw [zero_add, ip h.ne' he one_pos, Real.one_rpow, div_eq_div_iff q.ne' (sub_neg.2 h).ne]; ring
    · have t := tendsto_neg_atBot_atTop.comp (tendsto_log_nhdsNE_zero.mono_left (nhdsWithin_mono (0 : ℝ) (s := Ioi 0) (t := {0}ᶜ) fun x hx => show x ≠ 0 from ne_of_gt hx))
      refine t.congr' ?_
      filter_upwards [ena0] with ε he
      simp only [Real.rpow_one, Function.comp]
      rw [zero_add, integral_one_div_of_pos he one_pos, one_div, Real.log_inv]

/-- pomozno -/
theorem pnic (p : ℝ) : KonvS (fun x => 1 / x ^ p) 0 1 ↔ p < 1 :=
  ⟨fun ⟨_, L, h⟩ => by by_contra k; exact not_tendsto_nhds_of_tendsto_atTop ((pn p).2 (not_lt.1 k)) L h, fun h => ksK (pcz p) ((pn p).1 h)⟩

/-- pomozno -/
theorem s2 : ¬ KonvS (fun x => 1 / x ^ 2) 0 1 := fun h => absurd ((pnic 2).1 (by simpa only [Real.rpow_two] using h)) (by norm_num)

/-- pomozno -/
theorem mono_lim {Φ : ℝ → ℝ} {c M : ℝ} (h : ∀ x ≥ c, ∀ y ≥ x, Φ x ≤ Φ y) (hM : ∀ x ≥ c, Φ x ≤ M) : ∃ L ≤ M, Tendsto Φ atTop (𝓝 L) ∧ ∀ x ≥ c, Φ x ≤ L := by
  have m : Monotone fun x => Φ (max c x) := fun x y k => h _ (le_max_left _ _) _ (max_le_max le_rfl k)
  have b : BddAbove (range fun x => Φ (max c x)) := ⟨M, by rintro _ ⟨x, rfl⟩; exact hM _ (le_max_left _ _)⟩
  refine ⟨⨆ x, Φ (max c x), ciSup_le fun x => hM _ (le_max_left _ _), (tendsto_atTop_ciSup m b).congr' ?_, fun x hx => ?_⟩
  · filter_upwards [eventually_ge_atTop c] with x hx
    rw [max_eq_right hx]
  · have := le_ciSup b x; simp only [max_eq_right hx] at this; exact this

/-- pomozno -/
theorem narasca {f : ℝ → ℝ} {a : ℝ} (hf : ∀ b ≥ a, IntervalIntegrable f volume a b) (h0 : ∀ x ≥ a, 0 ≤ f x) {b b' : ℝ} (hb : a ≤ b) (k : b ≤ b') :
    (∫ x in a..b', f x) - ∫ x in a..b, f x = ∫ x in b..b', f x ∧ 0 ≤ ∫ x in b..b', f x :=
  ⟨intervalIntegral.integral_interval_sub_left (hf b' (hb.trans k)) (hf b hb), intervalIntegral.integral_nonneg k fun x hx => h0 x (hb.trans hx.1)⟩

/-- Primerjalni kriterij.
pomozno -/
theorem prim {f g : ℝ → ℝ} {a G : ℝ} (hf : ∀ b ≥ a, IntervalIntegrable f volume a b) (hg : ∀ b ≥ a, IntervalIntegrable g volume a b)
    (h : ∀ x ≥ a, 0 ≤ f x ∧ f x ≤ g x) (hG : KI g a G) : (∀ b ≥ a, ∫ x in a..b, f x ≤ ∫ x in a..b, g x ∧ ∫ x in a..b, g x ≤ G) ∧
      ∃ L ≤ G, KI f a L ∧ ∀ b ≥ a, ∫ x in a..b, f x ≤ L := by
  have g0 : ∀ x ≥ a, 0 ≤ g x := fun x hx => (h x hx).1.trans (h x hx).2
  have k : ∀ b ≥ a, ∫ x in a..b, f x ≤ ∫ x in a..b, g x ∧ ∫ x in a..b, g x ≤ G := fun b hb =>
    ⟨intervalIntegral.integral_mono_on hb (hf b hb) (hg b hb) fun x hx => (h x hx.1).2,
      ge_of_tendsto hG (eventually_atTop.2 ⟨b, fun c hc => by have := narasca hg g0 hb hc; linarith [this.1, this.2]⟩)⟩
  exact ⟨k, mono_lim (fun x hx y hy => by have := narasca hf (fun x hx => (h x hx).1) hx hy; linarith [this.1, this.2]) fun x hx => (k x hx).1.trans (k x hx).2⟩

/-- pomozno -/
theorem primK {f g : ℝ → ℝ} {a : ℝ} (hf : ∀ b ≥ a, IntervalIntegrable f volume a b) (hg : ∀ b ≥ a, IntervalIntegrable g volume a b)
    (h : ∀ x ≥ a, 0 ≤ f x ∧ f x ≤ g x) : (Konv g a → Konv f a) ∧ (¬ Konv f a → ¬ Konv g a) := by
  have k : Konv g a → Konv f a := fun ⟨_, _, hG⟩ => by obtain ⟨-, L, -, l, -⟩ := prim hf hg h hG; exact ⟨hf, L, l⟩
  exact ⟨k, mt k⟩

/-- pomozno -/
theorem inv_t {F : ℝ → ℝ} {L : ℝ} : Tendsto F (𝓝[>] 0) (𝓝 L) ↔ Tendsto (fun t => F t⁻¹) atTop (𝓝 L) :=
  ⟨fun h => h.comp tendsto_inv_atTop_nhdsGT_zero, fun h => (h.comp tendsto_inv_nhdsGT_zero).congr fun x => by simp⟩

/-- Primerjalni kriterij pri singularnosti v 0 za zvezni funkciji na (0, ∞).
pomozno -/
theorem primS {f g : ℝ → ℝ} (hf : ContinuousOn f (Ioi 0)) (hg : ContinuousOn g (Ioi 0)) (h : ∀ x, 0 < x → x ≤ 1 → 0 ≤ f x ∧ f x ≤ g x) :
    KonvS g 0 1 → KonvS f 0 1 := by
  rintro ⟨-, G, hG⟩
  have w : ∀ u : ℝ → ℝ, ContinuousOn u (Ioi 0) → (∀ x, 0 < x → x ≤ 1 → 0 ≤ u x) → ∀ x ≥ (1 : ℝ), ∀ y ≥ x, ∫ t in (0 + x⁻¹)..1, u t ≤ ∫ t in (0 + y⁻¹)..1, u t :=
    fun u hu u0 x hx y hy => by
      have x0 : 0 < x := by linarith
      have y0 : 0 < y := by linarith
      have p := inv_pos.2 x0
      have q := inv_pos.2 y0
      have r : y⁻¹ ≤ x⁻¹ := inv_anti₀ x0 hy
      have s : x⁻¹ ≤ 1 := inv_le_one_of_one_le₀ hx
      rw [zero_add, zero_add, ← intervalIntegral.integral_add_adjacent_intervals (intg hu q p) (intg hu p one_pos)]
      linarith [intervalIntegral.integral_nonneg (μ := volume) r fun t ht => u0 t (q.trans_le ht.1) (ht.2.trans s)]
  have m := inv_t.1 hG
  have mg := w g hg fun x a b => (h x a b).1.trans (h x a b).2
  obtain ⟨L, -, l, -⟩ := mono_lim (M := G) (w f hf fun x a b => (h x a b).1) fun x hx => by
    have p := inv_pos.2 (show 0 < x by linarith)
    have s : x⁻¹ ≤ 1 := inv_le_one_of_one_le₀ hx
    rw [zero_add]
    refine (intervalIntegral.integral_mono_on s (intg hf p one_pos) (intg hg p one_pos) fun t ht => (h t (p.trans_le ht.1) ht.2).2).trans ?_
    have := ge_of_tendsto m (eventually_atTop.2 ⟨x, fun y hy => mg x hx y hy⟩)
    rwa [zero_add] at this
  exact ksK hf (inv_t.2 l)

/-- pomozno -/
theorem sqrt_d {x : ℝ} (hx : 0 < x) : HasDerivAt (fun x => 2 * √x) (1 / √x) x :=
  ((Real.hasDerivAt_sqrt hx.ne').const_mul 2).congr_deriv (by have := (sqrt_pos.2 hx).ne'; field_simp)

/-- pomozno -/
theorem sqrt_c : ContinuousOn (fun x : ℝ => 1 / √x) (Ioi 0) := continuousOn_const.div (by fun_prop) fun _ hx => (sqrt_pos.2 hx).ne'

/-- pomozno -/
theorem k0 : Tendsto (fun ε : ℝ => 2 * √ε) (𝓝[>] 0) (𝓝 0) := by simpa using c0 (F := fun x => 2 * √x) (by fun_prop)

/-- pomozno -/
theorem s4 : √(4 : ℝ) = 2 := by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-! ## Razlaga -/

/-- Integrala do zastavice b.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#zastavica
besedilo: »$\int_1^b \frac{dx}{x^2} = 1 - \frac1b$ in $\int_1^b \frac{dx}{x} = \ln b$« -/
theorem zastavica {b : ℝ} (hb : 1 ≤ b) : ∫ x in (1 : ℝ)..b, 1 / x ^ 2 = 1 - 1 / b ∧ ∫ x in (1 : ℝ)..b, 1 / x = log b :=
  ⟨ip2 (by linarith), ip1 (by linarith)⟩

example := zastavica (b := 2) (by norm_num)

/-- pomozno -/
theorem ln10 : 2.3025 < log 10 ∧ log 10 < 2.3027 := by
  have a := Real.log_two_gt_d9
  have b := Real.log_two_lt_d9
  have h : ∀ {q : ℝ} (n : ℕ), |log (1 + q) - log (1 + q)| ≤ 0 := fun _ => by simp
  have e : log 10 = 3 * log 2 + log (5 / 4) := by
    rw [show (10 : ℝ) = 2 ^ 3 * (5 / 4) by norm_num, Real.log_mul (by norm_num) (by norm_num), Real.log_pow]; norm_num
  have u := Real.abs_log_sub_add_sum_range_le (x := (1 / 5 : ℝ)) (by norm_num [abs_of_pos]) 7
  rw [show (1 : ℝ) - 1 / 5 = (5 / 4)⁻¹ by norm_num, Real.log_inv] at u
  norm_num [Finset.sum_range_succ, abs_of_pos] at u
  have u := abs_le.1 u
  rw [e]; constructor <;> linarith [u.1, u.2]

/-- b = 10.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#tabela-10
besedilo: »| $10$ | $0{,}9$ | $\approx 2{,}303$ |« -/
theorem tabela_10 : ∫ x in (1 : ℝ)..10, 1 / x ^ 2 = 0.9 ∧ |(∫ x in (1 : ℝ)..10, 1 / x) - 2.303| < 0.0005 := by
  rw [ip2 (by norm_num), ip1 (by norm_num)]
  exact ⟨by norm_num, by rw [abs_lt]; constructor <;> linarith [ln10.1, ln10.2]⟩

/-- pomozno -/
theorem ln_vec : log 100 = 2 * log 10 ∧ log 1000 = 3 * log 10 := by
  constructor
  · rw [show (100 : ℝ) = 10 ^ 2 by norm_num, Real.log_pow]; norm_num
  · rw [show (1000 : ℝ) = 10 ^ 3 by norm_num, Real.log_pow]; norm_num

/-- b = 100.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#tabela-100
besedilo: »| $100$ | $0{,}99$ | $\approx 4{,}605$ |« -/
theorem tabela_100 : ∫ x in (1 : ℝ)..100, 1 / x ^ 2 = 0.99 ∧ |(∫ x in (1 : ℝ)..100, 1 / x) - 4.605| < 0.0005 := by
  rw [ip2 (by norm_num), ip1 (by norm_num), ln_vec.1]
  exact ⟨by norm_num, by rw [abs_lt]; constructor <;> linarith [ln10.1, ln10.2]⟩

/-- b = 1000.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#tabela-1000
besedilo: »| $1000$ | $0{,}999$ | $\approx 6{,}908$ |« -/
theorem tabela_1000 : ∫ x in (1 : ℝ)..1000, 1 / x ^ 2 = 0.999 ∧ |(∫ x in (1 : ℝ)..1000, 1 / x) - 6.908| < 0.0005 := by
  rw [ip2 (by norm_num), ip1 (by norm_num), ln_vec.2]
  exact ⟨by norm_num, by rw [abs_lt]; constructor <;> linarith [ln10.1, ln10.2]⟩

/-- Srednji stolpec gre proti 1, desni čez vse meje; do vsakega b je pot manjša od 1.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#stolpca
besedilo: »Srednji stolpec se približuje $1$, desni raste čez vse meje, čeprav počasi. Lik pod $\frac{1}{x^2}$ se proti desni tanjša tako hitro, da ima končno ploščino $1$: Lena nikoli ne prehodi več kot $1$ km« -/
theorem stolpca : KI (fun x => 1 / x ^ 2) 1 1 ∧ Tendsto (fun b => ∫ x in (1 : ℝ)..b, 1 / x) atTop atTop ∧ ∀ b ≥ 1, ∫ x in (1 : ℝ)..b, 1 / x ^ 2 < 1 :=
  ⟨k2, k1inf, fun b hb => by
    have : 0 < b := by linarith [show b ≥ 1 from hb]
    rw [ip2 this]; linarith [one_div_pos.2 this]⟩

example := stolpca.2.2 2 (by norm_num)

/-- Definicija; limita je ena sama.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#definicija
besedilo: »$$\int_a^\infty f(x)\,dx = \lim_{b \to \infty} \int_a^b f(x)\,dx .$$« -/
theorem definicija (f : ℝ → ℝ) (a : ℝ) : (∀ L, KI f a L ↔ Tendsto (fun b => ∫ x in a..b, f x) atTop (𝓝 L)) ∧ ∀ L M, KI f a L → KI f a M → L = M :=
  ⟨fun _ => Iff.rfl, fun _ _ h k => tendsto_nhds_unique h k⟩

example := (definicija (fun x => 1 / x ^ 2) 1).2 1 1 k2 k2

/-- Konvergenca in divergenca funkcije, integrabilne na vsakem [a, b].
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#konvergenca
besedilo: »Tu je $f$ integrabilna na vsakem intervalu $[a, b]$. Če limita obstaja in je končna, posplošeni integral **konvergira**. Sicer (limita je $\pm\infty$ ali ne obstaja) integral **divergira**.« -/
theorem konvergenca (f : ℝ → ℝ) (a : ℝ) : (Konv f a ↔ (∀ b ≥ a, IntervalIntegrable f volume a b) ∧ ∃ L, Tendsto (fun b => ∫ x in a..b, f x) atTop (𝓝 L)) ∧
    ((∀ b ≥ a, IntervalIntegrable f volume a b) → (Konv f a ↔ ∃ L, Tendsto (fun b => ∫ x in a..b, f x) atTop (𝓝 L))) ∧
    (Tendsto (fun b => ∫ x in a..b, f x) atTop atTop → ¬ Konv f a) ∧ (Tendsto (fun b => ∫ x in a..b, f x) atTop atBot → ¬ Konv f a) :=
  ⟨Iff.rfl, fun h => ⟨fun k => k.2, fun k => ⟨h, k⟩⟩, fun h ⟨_, L, k⟩ => not_tendsto_nhds_of_tendsto_atTop h L k,
    fun h ⟨_, L, k⟩ => not_tendsto_nhds_of_tendsto_atBot h L k⟩

example := (konvergenca (fun x => 1 / x ^ 2) 1).2.1 k2K.1
example := (konvergenca _ _).2.2.1 k1inf

/-- pomozno -/
theorem min1 : Tendsto (fun b => ∫ _x in (1 : ℝ)..b, (-1 : ℝ)) atTop atBot := by
  simp only [intervalIntegral.integral_const, smul_eq_mul]
  exact (tendsto_neg_atTop_atBot.comp (tendsto_atTop_add_const_right _ (-1) tendsto_id)).congr fun b => by simp only [Function.comp, id]; ring

example := (konvergenca _ _).2.2.2 min1

/-- pomozno -/
theorem o0 : Tendsto (fun x : ℝ => 1 / x) atTop (𝓝 0) := by simpa only [one_div] using tendsto_inv_atTop_zero (𝕜 := ℝ)

/-- 1/x → 0, integral divergira.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#ni-dovolj
besedilo: »Primer $\frac1x$ kaže, da funkcija lahko gre proti $0$, integral pa vseeno divergira« -/
theorem ni_dovolj : Tendsto (fun x : ℝ => 1 / x) atTop (𝓝 0) ∧ ¬ Konv (fun x => 1 / x) 1 := ⟨o0, k1⟩

/-- Integral potence in limiti.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#potence
besedilo: »Za $p \neq 1$ je $\int_1^b x^{-p}\,dx = \dfrac{b^{1-p} - 1}{1-p}$. Člen $b^{1-p}$ gre proti $0$, če je $p > 1$, in proti $\infty$, če je $p < 1$. Za $p = 1$ dobimo $\ln b \to \infty$. Torej:« -/
theorem potence : (∀ p b : ℝ, p ≠ 1 → 0 < b → ∫ x in (1 : ℝ)..b, 1 / x ^ p = (b ^ (1 - p) - 1) / (1 - p)) ∧ (∀ p : ℝ, 1 < p → Tendsto (fun b : ℝ => b ^ (1 - p)) atTop (𝓝 0)) ∧
    (∀ p : ℝ, p < 1 → Tendsto (fun b : ℝ => b ^ (1 - p)) atTop atTop) ∧ (∀ b : ℝ, 0 < b → ∫ x in (1 : ℝ)..b, 1 / x ^ (1 : ℝ) = log b) ∧ Tendsto log atTop atTop :=
  ⟨fun p b h hb => by rw [ip h one_pos hb, Real.one_rpow], fun p h => by simpa using tendsto_rpow_neg_atTop (sub_pos.2 h), fun p h => tendsto_rpow_atTop (sub_pos.2 h),
    fun b hb => by rw [ipe, ip1 hb], tendsto_log_atTop⟩

example := potence.1 2 2 (by norm_num) (by norm_num)
example := potence.2.1 2 (by norm_num)
example := potence.2.2.1 0 (by norm_num)
example := potence.2.2.2.1 2 (by norm_num)

/-- Konvergenca pri ∞.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#potence-inf
besedilo: »$$\int_1^\infty \frac{dx}{x^p} \ \text{konvergira} \iff p > 1 .$$« -/
theorem potence_inf (p : ℝ) : Konv (fun x => 1 / x ^ p) 1 ↔ p > 1 := pinf p

/-- Definicija pri singularnosti v a.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#singularnost
besedilo: »$$\int_a^b f(x)\,dx = \lim_{\varepsilon \to 0^+} \int_{a+\varepsilon}^b f(x)\,dx ,$$« -/
theorem singularnost (f : ℝ → ℝ) (a b : ℝ) : (∀ L, KS f a b L ↔ Tendsto (fun ε => ∫ x in (a + ε)..b, f x) (𝓝[>] 0) (𝓝 L)) ∧ ∀ L M, KS f a b L → KS f a b M → L = M :=
  ⟨fun _ => Iff.rfl, fun _ _ h k => tendsto_nhds_unique h k⟩

example := (singularnost (fun x => 1 / x ^ (0 : ℝ)) 0 1).2 _ _ ((pn 0).1 one_pos) ((pn 0).1 one_pos)

/-- Integral od ε do 1.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#potence-eps
besedilo: »$\int_\varepsilon^1 x^{-p}\,dx = \dfrac{1 - \varepsilon^{1-p}}{1-p}$ za $p \neq 1$« -/
theorem potence_eps {p ε : ℝ} (hp : p ≠ 1) (he : 0 < ε) : ∫ x in ε..1, 1 / x ^ p = (1 - ε ^ (1 - p)) / (1 - p) := by rw [ip hp he one_pos, Real.one_rpow]

example := potence_eps (p := 2) (ε := 1) (by norm_num) one_pos

/-- Konvergenca pri 0.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#potence-nic
besedilo: »$$\int_0^1 \frac{dx}{x^p} \ \text{konvergira} \iff p < 1 .$$« -/
theorem potence_nic (p : ℝ) : KonvS (fun x => 1 / x ^ p) 0 1 ↔ p < 1 := pnic p

/-- Vrstica p < 1.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#vrstica-manj
besedilo: »| $p < 1$ | divergira | konvergira |« -/
theorem vrstica_manj {p : ℝ} (h : p < 1) : ¬ Konv (fun x => 1 / x ^ p) 1 ∧ KonvS (fun x => 1 / x ^ p) 0 1 := ⟨fun k => absurd ((pinf p).1 k) (not_lt.2 h.le), (pnic p).2 h⟩

example := vrstica_manj zero_lt_one

/-- Vrstica p = 1.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#vrstica-ena
besedilo: »| $p = 1$ | divergira | divergira |« -/
theorem vrstica_ena : ¬ Konv (fun x => 1 / x ^ (1 : ℝ)) 1 ∧ ¬ KonvS (fun x => 1 / x ^ (1 : ℝ)) 0 1 :=
  ⟨fun k => absurd ((pinf 1).1 k) (lt_irrefl _), fun k => absurd ((pnic 1).1 k) (lt_irrefl _)⟩

/-- Vrstica p > 1.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#vrstica-vec
besedilo: »| $p > 1$ | konvergira | divergira |« -/
theorem vrstica_vec {p : ℝ} (h : p > 1) : Konv (fun x => 1 / x ^ p) 1 ∧ ¬ KonvS (fun x => 1 / x ^ p) 0 1 := ⟨(pinf p).2 h, fun k => absurd ((pnic p).1 k) (not_lt.2 h.le)⟩

example := vrstica_vec (one_lt_two : (1 : ℝ) < 2)

/-- Od 0 do ∞ divergira za vsak p.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#nikoli-oba
besedilo: »V nobeni vrstici ne konvergirata oba, zato integral $\int_0^\infty \frac{dx}{x^p}$ divergira za vsak $p$.« -/
theorem nikoli_oba (p : ℝ) : ¬ (KonvS (fun x => 1 / x ^ p) 0 1 ∧ Konv (fun x => 1 / x ^ p) 1) := by
  rw [pnic, pinf]; rintro ⟨h, k⟩; linarith

/-- Konvergenca integrala s singularnostjo v notranji točki c. -/
def KonvN (f : ℝ → ℝ) (a c b : ℝ) : Prop := KonvD f a c ∧ KonvS f c b

/-- pomozno -/
theorem n2 : ¬ KonvN (fun x => 1 / x ^ 2) (-1) 0 1 := fun h => s2 h.2

/-- 1/x² na [−1, 1].
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#notranja
besedilo: »Razdelimo ga v točki singularnosti: $\int_{-1}^0 + \int_0^1$. Integral konvergira le, če konvergirata **oba** dela posebej. Tu je $p = 2 \geq 1$, zato že $\int_0^1 \frac{dx}{x^2}$ divergira in celoten integral divergira.« -/
theorem notranja : (∀ (f : ℝ → ℝ) (a c b : ℝ), KonvN f a c b ↔ KonvD f a c ∧ KonvS f c b) ∧ (2 : ℝ) ≥ 1 ∧
    ¬ KonvS (fun x => 1 / x ^ 2) 0 1 ∧ ¬ KonvN (fun x => 1 / x ^ 2) (-1) 0 1 := ⟨fun _ _ _ _ => Iff.rfl, by norm_num, s2, n2⟩

/-- Točka c je poljubna: konvergenca in vrednost vsote nista odvisni od nje (f je integrabilna na vsakem omejenem intervalu; pri konvergenci je to že del pojma).
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#obe-meji
besedilo: »Integral $\int_{-\infty}^{\infty} f(x)\,dx$ razdelimo v poljubni točki $c$ na $\int_{-\infty}^c + \int_c^\infty$. Konvergira, če konvergirata oba dela« -/
theorem obe_meji (f : ℝ → ℝ) (c d : ℝ) : ((∀ a b, IntervalIntegrable f volume a b) → ∀ L M, KM f c L → KI f c M →
      ∃ L' M', KM f d L' ∧ KI f d M' ∧ L' + M' = L + M) ∧ (KonvM f c ∧ Konv f c ↔ KonvM f d ∧ Konv f d) := by
  have k : (∀ a b, IntervalIntegrable f volume a b) → ∀ c d L M, KM f c L → KI f c M → ∃ L' M', KM f d L' ∧ KI f d M' ∧ L' + M' = L + M := fun i c d L M h k =>
    ⟨L + ∫ x in c..d, f x, (∫ x in d..c, f x) + M, (h.add_const _).congr fun a => intervalIntegral.integral_add_adjacent_intervals (i _ _) (i _ _),
      (k.const_add _).congr fun a => intervalIntegral.integral_add_adjacent_intervals (i _ _) (i _ _), by rw [intervalIntegral.integral_symm c d]; ring⟩
  have j : ∀ c d, KonvM f c ∧ Konv f c → KonvM f d ∧ Konv f d := by
    rintro c d ⟨⟨h, L, l⟩, h', M, m⟩
    have i0 : ∀ a, IntervalIntegrable f volume a c := fun a => (le_total a c).elim (h a) fun s => (h' a s).symm
    have i : ∀ a b, IntervalIntegrable f volume a b := fun a b => (i0 a).trans (i0 b).symm
    obtain ⟨A, B, x, y, -⟩ := k i c d L M l m
    exact ⟨⟨fun _ _ => i _ _, A, x⟩, fun _ _ => i _ _, B, y⟩
  exact ⟨fun i => k i c d, j c d, j d c⟩

example := (obe_meji (fun x => 1 / (1 + x ^ 2)) 0 1).1 (fun _ _ => (continuous_const.div (by fun_prop) fun x => by positivity : Continuous fun x : ℝ => 1 / (1 + x ^ 2)).intervalIntegrable _ _)

/-- Iz konvergence g sledi konvergenca f.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#primerjava-konv
besedilo: »če $\int_a^\infty g$ konvergira, konvergira tudi $\int_a^\infty f$;« -/
theorem primerjava_konv {f g : ℝ → ℝ} {a : ℝ} (hf : ∀ b ≥ a, IntervalIntegrable f volume a b) (hg : ∀ b ≥ a, IntervalIntegrable g volume a b)
    (h : ∀ x ≥ a, 0 ≤ f x ∧ f x ≤ g x) : Konv g a → Konv f a := (primK hf hg h).1

/-- Iz divergence f sledi divergenca g.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#primerjava-div
besedilo: »če $\int_a^\infty f$ divergira, divergira tudi $\int_a^\infty g$.« -/
theorem primerjava_div {f g : ℝ → ℝ} {a : ℝ} (hf : ∀ b ≥ a, IntervalIntegrable f volume a b) (hg : ∀ b ≥ a, IntervalIntegrable g volume a b)
    (h : ∀ x ≥ a, 0 ≤ f x ∧ f x ≤ g x) : ¬ Konv f a → ¬ Konv g a := (primK hf hg h).2

/-- pomozno -/
theorem i2 : ∀ b ≥ (1 : ℝ), IntervalIntegrable (fun x : ℝ => 1 / x ^ 2) volume 1 b := fun b hb =>
  intg (continuousOn_const.div (by fun_prop) fun x hx => pow_ne_zero 2 (ne_of_gt hx)) one_pos (by linarith [show 1 ≤ b from hb])

/-- pomozno -/
theorem i1 : ∀ b ≥ (1 : ℝ), IntervalIntegrable (fun x : ℝ => 1 / x) volume 1 b := fun b hb =>
  intg (continuousOn_const.div (by fun_prop) fun x hx => ne_of_gt hx) one_pos (by linarith [show 1 ≤ b from hb])

example := primerjava_konv i2 i2 (fun _ _ => ⟨by positivity, le_rfl⟩) k2K
example := primerjava_div i1 i1 (fun x hx => ⟨by have : 1 ≤ x := hx
                                                 positivity, le_rfl⟩) k1

/-! ## Primer 1 -/

/-- Definicija.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#p1-formula
besedilo: »$\displaystyle \int_a^\infty f(x)\,dx = \lim_{b \to \infty} \int_a^b f(x)\,dx$« -/
theorem p1_formula (f : ℝ → ℝ) (a L : ℝ) : KI f a L ↔ Tendsto (fun b => ∫ x in a..b, f x) atTop (𝓝 L) := Iff.rfl

/-- Primitivna funkcija za x⁻².
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#p1-primitivna
besedilo: »Primitivna funkcija: $\int x^{-2}\,dx = -\dfrac{1}{x} + C$.« -/
theorem p1_primitivna {x : ℝ} (hx : x ≠ 0) (C : ℝ) : HasDerivAt (fun x => -(1 / x) + C) (x ^ (-2 : ℤ)) x := by
  have := ((hasDerivAt_inv hx).neg).add_const C
  simp only [one_div]; exact this.congr_deriv (by rw [neg_neg, zpow_neg]; norm_cast)

example := p1_primitivna one_ne_zero 0

/-- Integral do b.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#p1-integral
besedilo: »Integral do končne meje: $\int_1^b \dfrac{dx}{x^2} = \left[-\dfrac1x\right]_1^b = 1 - \dfrac1b$.« -/
theorem p1_integral {b : ℝ} (hb : 0 < b) : ∫ x in (1 : ℝ)..b, 1 / x ^ 2 = -(1 / b) - -(1 / 1) ∧ -(1 / b) - -(1 / 1) = 1 - 1 / b := by
  rw [ip2 hb]; constructor <;> ring

example := p1_integral one_pos

/-- Limita.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#p1-limita
besedilo: »Limita: $\lim_{b\to\infty}\left(1 - \dfrac1b\right) = 1$, ker gre $\dfrac1b \to 0$.« -/
theorem p1_limita : Tendsto (fun b : ℝ => 1 - 1 / b) atTop (𝓝 1) ∧ Tendsto (fun b : ℝ => 1 / b) atTop (𝓝 0) := ⟨lim1b, o0⟩

/-- Odgovor.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#p1-odgovor
besedilo: »integral konvergira in je enak $1$. Lena po prvi uri prehodi manj kot $1$ km« -/
theorem p1_odgovor : KI (fun x => 1 / x ^ 2) 1 1 ∧ ∀ b ≥ 1, ∫ x in (1 : ℝ)..b, 1 / x ^ 2 < 1 := ⟨k2, stolpca.2.2⟩

example := p1_odgovor.2 2 (by norm_num)

/-! ## Primer 2 -/

/-- Definicija pri singularnosti v 0.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#p2-formula
besedilo: »$\displaystyle \int_0^b f(x)\,dx = \lim_{\varepsilon \to 0^+} \int_\varepsilon^b f(x)\,dx$« -/
theorem p2_formula (f : ℝ → ℝ) (b L : ℝ) : KS f 0 b L ↔ Tendsto (fun ε => ∫ x in ε..b, f x) (𝓝[>] 0) (𝓝 L) := by unfold KS; simp only [zero_add]

/-- 1/√x ni omejena pri 0.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#p2-neomejena
besedilo: »Funkcija ni omejena pri $x \to 0^+$« -/
theorem p2_neomejena : Tendsto (fun x : ℝ => 1 / √x) (𝓝[>] 0) atTop := by
  have t : Tendsto (fun x : ℝ => √x) (𝓝[>] 0) (𝓝[>] 0) := tendsto_nhdsWithin_iff.2 ⟨by simpa using c0 (F := fun x => √x) (by fun_prop), by
    filter_upwards [ena0] with x hx using sqrt_pos.2 hx⟩
  exact (tendsto_inv_nhdsGT_zero.comp t).congr fun x => by simp

/-- Primitivna funkcija.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#p2-primitivna
besedilo: »Primitivna funkcija: $\int x^{-1/2}\,dx = 2\sqrt x + C$.« -/
theorem p2_primitivna {x : ℝ} (hx : 0 < x) (C : ℝ) : HasDerivAt (fun x => 2 * √x + C) (x ^ (-(1 / 2) : ℝ)) x := by
  rw [Real.rpow_neg hx.le, ← Real.sqrt_eq_rpow, ← one_div]; exact (sqrt_d hx).add_const C

example := p2_primitivna one_pos 0

/-- Integral od ε do 4.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#p2-integral
besedilo: »$\int_\varepsilon^4 \dfrac{dx}{\sqrt x} = 2\sqrt 4 - 2\sqrt\varepsilon = 4 - 2\sqrt\varepsilon$.« -/
theorem p2_integral {ε : ℝ} (he : 0 < ε) : ∫ x in ε..4, 1 / √x = 2 * √4 - 2 * √ε ∧ 2 * √4 - 2 * √ε = 4 - 2 * √ε :=
  ⟨nlp (fun _ hx => sqrt_d hx) sqrt_c he (by norm_num), by rw [s4]; norm_num⟩

example := p2_integral one_pos

/-- pomozno -/
theorem p2l : Tendsto (fun ε : ℝ => 4 - 2 * √ε) (𝓝[>] 0) (𝓝 4) := by have := k0.const_sub 4; rwa [sub_zero] at this

/-- Limita.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#p2-limita
besedilo: »Limita: $\lim_{\varepsilon\to 0^+}(4 - 2\sqrt\varepsilon) = 4$.« -/
theorem p2_limita : Tendsto (fun ε : ℝ => 4 - 2 * √ε) (𝓝[>] 0) (𝓝 4) := p2l

/-- Odgovor.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#p2-odgovor
besedilo: »Odgovor: integral konvergira in je enak $4$. Ujema se s pravilom: $p = \frac12 < 1$.« -/
theorem p2_odgovor : KS (fun x => 1 / √x) 0 4 4 ∧ (∀ x : ℝ, 1 / √x = 1 / x ^ (1 / 2 : ℝ)) ∧ (1 / 2 : ℝ) < 1 ∧ KonvS (fun x => 1 / x ^ (1 / 2 : ℝ)) 0 1 :=
  ⟨(p2_formula _ _ _).2 (p2l.congr' (by filter_upwards [ena0] with ε he; rw [(p2_integral he).1, (p2_integral he).2])), fun x => by rw [Real.sqrt_eq_rpow], by norm_num,
    (pnic _).2 (by norm_num)⟩

/-! ## Primer 3 -/

/-- pomozno -/
theorem at_i (a b : ℝ) : ∫ x in a..b, 1 / (1 + x ^ 2) = arctan b - arctan a := integral_one_div_one_add_sq

/-- pomozno -/
theorem at_t : Tendsto arctan atTop (𝓝 (π / 2)) ∧ Tendsto (fun a => -arctan a) atBot (𝓝 (π / 2)) := by
  refine ⟨tendsto_arctan_atTop.mono_right nhdsWithin_le_nhds, ?_⟩
  have := (tendsto_arctan_atBot.mono_right nhdsWithin_le_nhds).neg
  rwa [neg_neg] at this

/-- pomozno -/
theorem at_k : KM (fun x => 1 / (1 + x ^ 2)) 0 (π / 2) ∧ KI (fun x => 1 / (1 + x ^ 2)) 0 (π / 2) := by
  unfold KM KI; simp only [at_i, arctan_zero, zero_sub, sub_zero]; exact ⟨at_t.2, at_t.1⟩

/-- Desni del.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#p3-desni
besedilo: »Desni del: $\int_0^b \dfrac{dx}{1+x^2} = \operatorname{arctg} b \to \dfrac{\pi}{2}$, ko $b \to \infty$.« -/
theorem p3_desni : (∀ b : ℝ, ∫ x in (0 : ℝ)..b, 1 / (1 + x ^ 2) = arctan b) ∧ Tendsto arctan atTop (𝓝 (π / 2)) := ⟨fun b => by rw [at_i, arctan_zero, sub_zero], at_t.1⟩

/-- Levi del.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#p3-levi
besedilo: »Levi del: $\int_a^0 \dfrac{dx}{1+x^2} = -\operatorname{arctg} a \to \dfrac{\pi}{2}$, ko $a \to -\infty$.« -/
theorem p3_levi : (∀ a : ℝ, ∫ x in a..(0 : ℝ), 1 / (1 + x ^ 2) = -arctan a) ∧ Tendsto (fun a => -arctan a) atBot (𝓝 (π / 2)) :=
  ⟨fun b => by rw [at_i, arctan_zero, zero_sub], at_t.2⟩

/-- Vsota.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#p3-vsota
besedilo: »Oba dela konvergirata, zato konvergira tudi celoten integral: $S = \dfrac\pi2 + \dfrac\pi2 = \pi$.« -/
theorem p3_vsota : KM (fun x => 1 / (1 + x ^ 2)) 0 (π / 2) ∧ KI (fun x => 1 / (1 + x ^ 2)) 0 (π / 2) ∧ π / 2 + π / 2 = π := ⟨at_k.1, at_k.2, by ring⟩

/-- pomozno -/
theorem pi3 : |π - 3.14| < 0.005 := by rw [abs_lt]; constructor <;> linarith [Real.pi_gt_d4, Real.pi_lt_d4]

/-- Odgovor.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#p3-odgovor
besedilo: »Odgovor: neskončno dolg lik ima ploščino $\pi \approx 3{,}14$.« -/
theorem p3_odgovor : (∃ L M, KM (fun x => 1 / (1 + x ^ 2)) 0 L ∧ KI (fun x => 1 / (1 + x ^ 2)) 0 M ∧ L + M = π) ∧ |π - 3.14| < 0.005 := ⟨⟨_, _, at_k.1, at_k.2, by ring⟩, pi3⟩

/-! ## Primer 4 -/

/-- Primerjalni kriterij z oceno.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#p4-formula
besedilo: »Primerjalni kriterij: $0 \leq f \leq g$ in $\int_a^\infty g$ konvergira $\Rightarrow$ $\int_a^\infty f$ konvergira in $\int_a^\infty f \leq \int_a^\infty g$« -/
theorem p4_formula {f g : ℝ → ℝ} {a G : ℝ} (hf : ∀ b ≥ a, IntervalIntegrable f volume a b) (hg : ∀ b ≥ a, IntervalIntegrable g volume a b)
    (h : ∀ x ≥ a, 0 ≤ f x ∧ f x ≤ g x) (hG : KI g a G) : ∃ L, KI f a L ∧ L ≤ G := by obtain ⟨-, L, l, k, -⟩ := prim hf hg h hG; exact ⟨L, k, l⟩

example := p4_formula i2 i2 (fun _ _ => ⟨by positivity, le_rfl⟩) k2

/-- x² ≥ x.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#p4-kvadrat
besedilo: »Za $x \geq 1$ je $x^2 \geq x$, zato $-x^2 \leq -x$.« -/
theorem p4_kvadrat {x : ℝ} (h : x ≥ 1) : x ^ 2 ≥ x ∧ -x ^ 2 ≤ -x := ⟨by nlinarith, by nlinarith⟩

example := p4_kvadrat (x := 1) le_rfl

/-- e^(−x²) ≤ e^(−x).
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#p4-ocena
besedilo: »Eksponentna funkcija narašča, torej $0 < e^{-x^2} \leq e^{-x}$ za $x \geq 1$.« -/
theorem p4_ocena : StrictMono exp ∧ ∀ x : ℝ, x ≥ 1 → 0 < exp (-x ^ 2) ∧ exp (-x ^ 2) ≤ exp (-x) := ⟨exp_strictMono, fun _ h => ⟨exp_pos _, exp_le_exp.2 (p4_kvadrat h).2⟩⟩

example := p4_ocena.2 1 le_rfl

/-- pomozno -/
theorem ex {c : ℝ} (hc : 0 < c) (a b : ℝ) : ∫ x in a..b, exp (-(c * x)) = 1 / c * exp (-(c * a)) - 1 / c * exp (-(c * b)) := by
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun x => -(1 / c * exp (-(c * x)))) (fun x _ => ?_) ((by fun_prop : Continuous fun x => exp (-(c * x))).intervalIntegrable _ _)]
  · ring
  · exact ((((hasDerivAt_id' x).const_mul c).neg.exp.const_mul (1 / c)).neg).congr_deriv (by field_simp; rfl)

/-- pomozno -/
theorem ext {c : ℝ} (hc : 0 < c) (a : ℝ) : KI (fun x => exp (-(c * x))) a (1 / c * exp (-(c * a))) := by
  have t : Tendsto (fun b : ℝ => exp (-(c * b))) atTop (𝓝 0) := tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_id.const_mul_atTop hc)
  have := (t.const_mul (1 / c)).const_sub (1 / c * exp (-(c * a)))
  rw [mul_zero, sub_zero] at this
  exact this.congr fun b => (ex hc a b).symm

/-- pomozno -/
theorem ex1 : (∀ b : ℝ, ∫ x in (1 : ℝ)..b, exp (-x) = exp (-1) - exp (-b)) ∧ KI (fun x => exp (-x)) 1 (exp (-1)) := by
  have a := ext one_pos 1
  have b := ex one_pos 1
  simp only [one_mul, div_one] at a b
  exact ⟨b, a⟩

/-- Sklep Primera 4 (brez približka 0,139).
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#p4-sklep
besedilo: »$\int_1^b e^{-x}\,dx = e^{-1} - e^{-b} \to e^{-1} = \frac1e \approx 0{,}368$. Integral $\int_1^\infty e^{-x}$ konvergira, zato po primerjalnem kriteriju konvergira tudi $\int_1^\infty e^{-x^2}\,dx$ in je največ $\frac1e \approx 0{,}368$« -/
theorem p4_sklep : (∀ b : ℝ, ∫ x in (1 : ℝ)..b, exp (-x) = exp (-1) - exp (-b)) ∧ Tendsto (fun b => exp (-1) - exp (-b)) atTop (𝓝 (exp (-1))) ∧ exp (-1) = 1 / exp 1 ∧
    |1 / exp 1 - 0.368| < 0.0005 ∧ Konv (fun x => exp (-x)) 1 ∧ ∃ L, KI (fun x => exp (-x ^ 2)) 1 L ∧ L ≤ 1 / exp 1 := by
  have e : exp (-1) = 1 / exp 1 := by rw [Real.exp_neg, one_div]
  refine ⟨ex1.1, ex1.2.congr ex1.1, e, ?_, ⟨fun b _ => (by fun_prop : Continuous fun x : ℝ => exp (-x)).intervalIntegrable _ _, _, ex1.2⟩, ?_⟩
  · have l := Real.exp_one_gt_d9
    have u := Real.exp_one_lt_d9
    rw [abs_sub_lt_iff]
    constructor
    · rw [sub_lt_iff_lt_add, div_lt_iff₀ (by positivity)]; linarith
    · rw [sub_lt_comm, lt_div_iff₀ (by positivity)]; linarith
  · rw [← e]
    exact p4_formula (fun b _ => (by fun_prop : Continuous fun x : ℝ => exp (-x ^ 2)).intervalIntegrable _ _) (fun b _ => (by fun_prop : Continuous fun x : ℝ => exp (-x)).intervalIntegrable _ _)
      (fun x hx => ⟨(p4_ocena.2 x hx).1.le, (p4_ocena.2 x hx).2⟩) ex1.2

/-! ## Pogoste napake -/

/-- ∫₀¹ dx/x² divergira, zato divergira tudi integral na [−1, 1].
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#napaka-singularnost
besedilo: »Pravilno: razdeli v $0$; $\int_0^1 \frac{dx}{x^2}$ divergira, zato divergira ves integral.« -/
theorem napaka_singularnost : ¬ KonvS (fun x => 1 / x ^ 2) 0 1 ∧ ¬ KonvN (fun x => 1 / x ^ 2) (-1) 0 1 := ⟨s2, n2⟩

/-- pomozno -/
theorem idx : (∀ a : ℝ, ∫ x in (-a)..a, x = 0) ∧ Tendsto (fun b => ∫ x in (0 : ℝ)..b, x) atTop atTop := by
  simp only [integral_id]
  refine ⟨fun a => by ring, ?_⟩
  exact ((tendsto_pow_atTop two_ne_zero).atTop_div_const two_pos).congr fun b => by ring

/-- Simetrična limita ∫₋ₐᵃ x dx je 0, integral pa divergira.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#napaka-simetricna
besedilo: »Pravilno: $\int_0^\infty x\,dx$ divergira, zato divergira ves integral.« -/
theorem napaka_simetricna : ¬ Konv (fun x => x) 0 ∧ ¬ (KonvM (fun x => x) 0 ∧ Konv (fun x => x) 0) ∧ Tendsto (fun b => ∫ x in (0 : ℝ)..b, x) atTop atTop ∧
    (∀ a : ℝ, ∫ x in (-a)..a, x = 0) ∧ Tendsto (fun a : ℝ => ∫ x in (-a)..a, x) atTop (𝓝 0) := by
  have : ¬ Konv (fun x => x) 0 := fun ⟨_, L, h⟩ => not_tendsto_nhds_of_tendsto_atTop idx.2 L h
  exact ⟨this, fun h => this h.2, idx.2, idx.1, by simp only [idx.1]; exact tendsto_const_nhds⟩

/-- Pogoj ni zadosten.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#napaka-nic
besedilo: »Pogoj ni zadosten: $\frac1x \to 0$, a $\int_1^\infty \frac{dx}{x}$ divergira.« -/
theorem napaka_nic : Tendsto (fun x : ℝ => 1 / x) atTop (𝓝 0) ∧ ¬ Konv (fun x => 1 / x) 1 := ⟨o0, k1⟩

/-- Smer pravila.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#napaka-smer
besedilo: »Pri $\infty$ konvergira za $p > 1$, pri $0$ pa za $p < 1$« -/
theorem napaka_smer (p : ℝ) : (Konv (fun x => 1 / x ^ p) 1 ↔ p > 1) ∧ (KonvS (fun x => 1 / x ^ p) 0 1 ↔ p < 1) := ⟨pinf p, pnic p⟩

/-- Primera 1 in 2.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#napaka-neomejena
besedilo: »Primera 1 in 2 kažeta, da ima tak lik lahko končno ploščino« -/
theorem napaka_neomejena : KI (fun x => 1 / x ^ 2) 1 1 ∧ Tendsto (fun x : ℝ => 1 / √x) (𝓝[>] 0) atTop ∧ KS (fun x => 1 / √x) 0 4 4 := ⟨k2, p2_neomejena, p2_odgovor.1⟩

/-! ## Povzetek -/

/-- Definiciji.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#povz-definicija
besedilo: »Posplošeni integral je limita določenih integralov: $\int_a^\infty f = \lim_{b\to\infty}\int_a^b f$; pri singularnosti v $a$: $\int_a^b f = \lim_{\varepsilon\to0^+}\int_{a+\varepsilon}^b f$.« -/
theorem povz_definicija (f : ℝ → ℝ) (a b L : ℝ) : (KI f a L ↔ Tendsto (fun b => ∫ x in a..b, f x) atTop (𝓝 L)) ∧
    (KS f a b L ↔ Tendsto (fun ε => ∫ x in (a + ε)..b, f x) (𝓝[>] 0) (𝓝 L)) := ⟨Iff.rfl, Iff.rfl⟩

/-- Pravili za potence.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#povz-potence
besedilo: »$\int_1^\infty \frac{dx}{x^p}$ konvergira natanko za $p > 1$; $\int_0^1 \frac{dx}{x^p}$ natanko za $p < 1$.« -/
theorem povz_potence (p : ℝ) : (Konv (fun x => 1 / x ^ p) 1 ↔ p > 1) ∧ (KonvS (fun x => 1 / x ^ p) 0 1 ↔ p < 1) := ⟨pinf p, pnic p⟩

/-- Primerjalni kriterij.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#povz-primerjalni
besedilo: »Primerjalni kriterij za $0 \leq f \leq g$: iz konvergence $\int g$ sledi konvergenca $\int f$, iz divergence $\int f$ divergenca $\int g$.« -/
theorem povz_primerjalni {f g : ℝ → ℝ} {a : ℝ} (hf : ∀ b ≥ a, IntervalIntegrable f volume a b) (hg : ∀ b ≥ a, IntervalIntegrable g volume a b)
    (h : ∀ x ≥ a, 0 ≤ f x ∧ f x ≤ g x) : (Konv g a → Konv f a) ∧ (¬ Konv f a → ¬ Konv g a) := primK hf hg h

example := (povz_primerjalni i2 i2 (fun _ _ => ⟨by positivity, le_rfl⟩)).1 k2K
example := (povz_primerjalni i1 i1 (fun x hx => ⟨by have : 1 ≤ x := hx
                                                    positivity, le_rfl⟩)).2 k1

/-- f → 0 ne zadošča.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#povz-nic
besedilo: »Pogoj $f(x) \to 0$ ni dovolj za konvergenco.« -/
theorem povz_nic : ¬ ∀ f : ℝ → ℝ, Tendsto f atTop (𝓝 0) → Konv f 1 := fun h => k1 (h _ o0)

/-- Pravilo za potence (za izpit).
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#izpit-potence
besedilo: »$\int_1^\infty \frac{dx}{x^p}$ konvergira natanko za $p > 1$, $\int_0^1 \frac{dx}{x^p}$ natanko za $p < 1$;« -/
theorem izpit_potence (p : ℝ) : (Konv (fun x => 1 / x ^ p) 1 ↔ p > 1) ∧ (KonvS (fun x => 1 / x ^ p) 0 1 ↔ p < 1) := ⟨pinf p, pnic p⟩

/-! ## Naloga 1 -/

/-- Integrand 1/(√x (1 + x)). -/
noncomputable def q (x : ℝ) : ℝ := 1 / (√x * (1 + x))

/-- pomozno -/
theorem qd {x : ℝ} (hx : 0 < x) : HasDerivAt (fun x => 2 * arctan (√x)) (q x) x := by
  refine (((Real.hasDerivAt_sqrt hx.ne').arctan).const_mul 2).congr_deriv ?_
  unfold q
  rw [Real.sq_sqrt hx.le]
  have := (sqrt_pos.2 hx).ne'
  field_simp

/-- pomozno -/
theorem qc : ContinuousOn q (Ioi 0) := by
  unfold q
  refine continuousOn_const.div (by fun_prop) fun x hx => ?_
  have hx : 0 < x := hx
  have := sqrt_pos.2 hx
  positivity

/-- Primitivna funkcija; substitucija x = u², dx = 2u du.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#n1-primitivna
besedilo: »Primitivna funkcija: s substitucijo $x = u^2$, $dx = 2u\,du$ dobimo $\int \dfrac{2u\,du}{u(1+u^2)} = 2\operatorname{arctg} u + C = 2\operatorname{arctg}\sqrt x + C$.« -/
theorem n1_primitivna : (∀ u C : ℝ, 0 < u → HasDerivAt (fun u : ℝ => u ^ 2) (2 * u) u ∧ q (u ^ 2) * (2 * u) = 2 * u / (u * (1 + u ^ 2)) ∧
      HasDerivAt (fun u => 2 * arctan u + C) (2 * u / (u * (1 + u ^ 2))) u) ∧ ∀ x C : ℝ, 0 < x → HasDerivAt (fun x => 2 * arctan (√x) + C) (q x) x := by
  refine ⟨fun u C hu => ⟨by simpa using hasDerivAt_pow 2 u, ?_, ?_⟩, fun x C hx => (qd hx).add_const C⟩
  · unfold q; rw [Real.sqrt_sq hu.le]; ring
  · exact (((Real.hasDerivAt_arctan u).const_mul 2).add_const C).congr_deriv (by field_simp)

example := n1_primitivna.1 1 0 one_pos
example := n1_primitivna.2 1 0 one_pos

/-- pomozno -/
theorem at1 : 2 * arctan 1 = π / 2 ∧ arctan (√1) = π / 4 := by rw [Real.sqrt_one, Real.arctan_one]; constructor <;> ring

/-- pomozno -/
theorem q1l : Tendsto (fun ε => 2 * arctan (√ε)) (𝓝[>] 0) (𝓝 0) := by simpa using c0 (F := fun x => 2 * arctan (√x)) (by fun_prop)

/-- pomozno -/
theorem q2l : Tendsto (fun b => 2 * arctan (√b)) atTop (𝓝 (2 * (π / 2))) := (at_t.1.comp tendsto_sqrt_atTop).const_mul 2

/-- pomozno -/
theorem qk : KS q 0 1 (π / 2) ∧ KI q 1 (π / 2) := by
  have a := ksF (fun _ => qd) qc one_pos q1l
  have b := kiF (fun _ => qd) qc one_pos q2l
  rw [at1.2] at a b
  exact ⟨by convert a using 1; ring, by convert b using 1; ring⟩

/-- Prvi del.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#n1-prvi
besedilo: »Prvi del: $\int_\varepsilon^1 \dfrac{dx}{\sqrt x\,(1+x)} = 2\operatorname{arctg} 1 - 2\operatorname{arctg}\sqrt\varepsilon = \dfrac\pi2 - 2\operatorname{arctg}\sqrt\varepsilon \to \dfrac\pi2$, ko $\varepsilon \to 0^+$.« -/
theorem n1_prvi : (∀ ε : ℝ, 0 < ε → ∫ x in ε..1, q x = 2 * arctan 1 - 2 * arctan (√ε) ∧ 2 * arctan 1 - 2 * arctan (√ε) = π / 2 - 2 * arctan (√ε)) ∧
    Tendsto (fun ε => π / 2 - 2 * arctan (√ε)) (𝓝[>] 0) (𝓝 (π / 2)) := by
  refine ⟨fun ε he => ⟨?_, by rw [at1.1]⟩, by have := q1l.const_sub (π / 2); rwa [sub_zero] at this⟩
  have := nlp (fun _ => qd) qc he one_pos
  rwa [Real.sqrt_one] at this

example := n1_prvi.1 1 one_pos

/-- Drugi del.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#n1-drugi
besedilo: »Drugi del: $\int_1^b \dfrac{dx}{\sqrt x\,(1+x)} = 2\operatorname{arctg}\sqrt b - \dfrac\pi2 \to 2 \cdot \dfrac\pi2 - \dfrac\pi2 = \dfrac\pi2$, ko $b \to \infty$.« -/
theorem n1_drugi : (∀ b : ℝ, 0 < b → ∫ x in (1 : ℝ)..b, q x = 2 * arctan (√b) - π / 2) ∧
    Tendsto (fun b => 2 * arctan (√b) - π / 2) atTop (𝓝 (2 * (π / 2) - π / 2)) ∧ 2 * (π / 2) - π / 2 = π / 2 := by
  refine ⟨fun b hb => ?_, q2l.sub_const _, by ring⟩
  rw [nlp (fun _ => qd) qc one_pos hb, at1.2]; ring

example := n1_drugi.1 1 one_pos

/-- Vsota.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#n1-vsota
besedilo: »Oba dela konvergirata, zato konvergira ves integral: $\dfrac\pi2 + \dfrac\pi2 = \pi$.« -/
theorem n1_vsota : KS q 0 1 (π / 2) ∧ KI q 1 (π / 2) ∧ π / 2 + π / 2 = π := ⟨qk.1, qk.2, by ring⟩

/-- Odgovor.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#n1-odgovor
besedilo: »Odgovor: integral konvergira in je enak $\pi \approx 3{,}14$.« -/
theorem n1_odgovor : (∃ L M, KS q 0 1 L ∧ KI q 1 M ∧ L + M = π) ∧ |π - 3.14| < 0.005 := ⟨⟨_, _, qk.1, qk.2, by ring⟩, pi3⟩

/-! ## Naloga 2 -/

/-- Integrand 1/(xᵖ(1 + x)). -/
noncomputable def r (p x : ℝ) : ℝ := 1 / (x ^ p * (1 + x))

/-- pomozno -/
theorem pc (p c : ℝ) (hc : c ≠ 0) : ContinuousOn (fun x : ℝ => 1 / (c * x ^ p)) (Ioi 0) :=
  continuousOn_const.div (continuousOn_const.mul (continuousOn_id.rpow_const fun _ hx => Or.inl (ne_of_gt hx))) fun _ hx => mul_ne_zero hc (rpow_pos_of_pos hx p).ne'

/-- pomozno -/
theorem pc1 (p : ℝ) : ContinuousOn (fun x : ℝ => 1 / x ^ p) (Ioi 0) := by simpa only [one_mul] using pc p 1 one_ne_zero

/-- pomozno -/
theorem rc (p : ℝ) : ContinuousOn (r p) (Ioi 0) :=
  continuousOn_const.div ((continuousOn_id.rpow_const fun _ hx => Or.inl (ne_of_gt hx)).mul (by fun_prop)) fun x hx => by
    have hx : 0 < x := hx
    have := rpow_pos_of_pos hx p
    positivity

/-- pomozno -/
theorem r1 (p : ℝ) {x : ℝ} (h : 0 < x) (h1 : x ≤ 1) : (1 ≤ 1 + x ∧ 1 + x ≤ 2) ∧ 1 / (2 * x ^ p) ≤ r p x ∧ r p x ≤ 1 / x ^ p := by
  have k := rpow_pos_of_pos h p
  refine ⟨⟨by linarith, by linarith⟩, ?_, ?_⟩ <;> unfold r
  · exact one_div_le_one_div_of_le (by positivity) (by nlinarith)
  · exact one_div_le_one_div_of_le k (by nlinarith)

/-- pomozno -/
theorem r2 (p : ℝ) {x : ℝ} (h : 1 ≤ x) : (x ≤ 1 + x ∧ 1 + x ≤ 2 * x) ∧ 1 / (2 * x ^ (p + 1)) ≤ r p x ∧ r p x ≤ 1 / x ^ (p + 1) := by
  have x0 : 0 < x := by linarith
  have k := rpow_pos_of_pos x0 p
  rw [Real.rpow_add x0, Real.rpow_one]
  refine ⟨⟨by linarith, by linarith⟩, ?_, ?_⟩ <;> unfold r
  · exact one_div_le_one_div_of_le (by positivity) (by nlinarith)
  · exact one_div_le_one_div_of_le (by positivity) (by nlinarith)

/-- pomozno -/
theorem polS (p : ℝ) : KonvS (fun x => 1 / (2 * x ^ p)) 0 1 ↔ p < 1 := by
  rw [← pnic]
  have e : ∀ x : ℝ, 1 / (2 * x ^ p) = 1 / 2 * (1 / x ^ p) := fun x => by rw [one_div_mul_one_div]
  constructor <;> rintro ⟨-, L, h⟩
  · refine ksK (pc1 p) (L := 2 * L) ((h.const_mul 2).congr fun ε => ?_)
    simp only [e, intervalIntegral.integral_const_mul]; ring
  · refine ksK (pc p 2 two_ne_zero) (L := 1 / 2 * L) ((h.const_mul (1 / 2)).congr fun ε => ?_)
    simp only [e, intervalIntegral.integral_const_mul]

/-- pomozno -/
theorem polI (p : ℝ) : Konv (fun x => 1 / (2 * x ^ p)) 1 ↔ 1 < p := by
  rw [← pinf]
  have e : ∀ x : ℝ, 1 / (2 * x ^ p) = 1 / 2 * (1 / x ^ p) := fun x => by rw [one_div_mul_one_div]
  constructor <;> rintro ⟨-, L, h⟩
  · refine kiK (pc1 p) one_pos (L := 2 * L) ((h.const_mul 2).congr fun ε => ?_)
    simp only [e, intervalIntegral.integral_const_mul]; ring
  · refine kiK (pc p 2 two_ne_zero) one_pos (L := 1 / 2 * L) ((h.const_mul (1 / 2)).congr fun ε => ?_)
    simp only [e, intervalIntegral.integral_const_mul]

/-- pomozno -/
theorem rS (p : ℝ) : KonvS (r p) 0 1 ↔ p < 1 := by
  constructor
  · intro h
    refine (polS p).1 (primS (pc p 2 two_ne_zero) (rc p) (fun x a b => ⟨?_, (r1 p a b).2.1⟩) h)
    have := rpow_pos_of_pos a p; positivity
  · intro h
    refine primS (rc p) (pc1 p) (fun x a b => ⟨?_, (r1 p a b).2.2⟩) ((pnic p).2 h)
    have := rpow_pos_of_pos a p; unfold r; positivity

/-- pomozno -/
theorem rI (p : ℝ) : Konv (r p) 1 ↔ 0 < p := by
  have i : ∀ {u : ℝ → ℝ}, ContinuousOn u (Ioi 0) → ∀ b ≥ (1 : ℝ), IntervalIntegrable u volume 1 b := fun hu b hb => intg hu one_pos (by linarith [show 1 ≤ b from hb])
  constructor
  · intro h
    have := (polI (p + 1)).1 ((primK (i (pc (p + 1) 2 two_ne_zero)) (i (rc p)) fun x (hx : 1 ≤ x) => ⟨by
      have := rpow_pos_of_pos (show 0 < x by linarith) (p + 1); positivity, (r2 p hx).2.1⟩).1 h)
    linarith
  · intro h
    refine (primK (i (rc p)) (i (pc1 (p + 1))) fun x (hx : 1 ≤ x) => ⟨?_, (r2 p hx).2.2⟩).1 ((pinf _).2 (by linarith))
    have x0 : 0 < x := by linarith
    have := rpow_pos_of_pos x0 p; unfold r; positivity

/-- Pozitiven in zvezen.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#n2-pozitiven
besedilo: »Integrand $f(x) = \dfrac{1}{x^p(1+x)}$ je na $(0, \infty)$ pozitiven in zvezen« -/
theorem n2_pozitiven (p : ℝ) : (∀ x ∈ Ioi (0 : ℝ), 0 < r p x) ∧ ContinuousOn (r p) (Ioi 0) := ⟨fun x hx => by
  have hx : 0 < x := hx
  have := rpow_pos_of_pos hx p; unfold r; positivity, rc p⟩

example := (n2_pozitiven 1).1 1 one_pos

/-- Oceni na (0, 1].
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#n2-ocena1
besedilo: »Na $(0, 1]$ je $1 \le 1 + x \le 2$, zato $\dfrac{1}{2x^p} \le f(x) \le \dfrac{1}{x^p}$.« -/
theorem n2_ocena1 (p : ℝ) {x : ℝ} (h : 0 < x) (h1 : x ≤ 1) : (1 ≤ 1 + x ∧ 1 + x ≤ 2) ∧ 1 / (2 * x ^ p) ≤ r p x ∧ r p x ≤ 1 / x ^ p := r1 p h h1

example := n2_ocena1 1 one_pos le_rfl

/-- Prvi del konvergira natanko za p < 1.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#n2-prvi
besedilo: »Če je $p < 1$, $\int_0^1 \dfrac{dx}{x^p}$ konvergira, zato po primerjalnem kriteriju konvergira $\int_0^1 f$. Če je $p \ge 1$, $\int_0^1 \dfrac{dx}{2x^p}$ divergira, zato divergira tudi $\int_0^1 f$. Prvi del torej konvergira natanko za $p < 1$.« -/
theorem n2_prvi (p : ℝ) : (p < 1 → KonvS (fun x => 1 / x ^ p) 0 1 ∧ KonvS (r p) 0 1) ∧ (p ≥ 1 → ¬ KonvS (fun x => 1 / (2 * x ^ p)) 0 1 ∧ ¬ KonvS (r p) 0 1) ∧
    (KonvS (r p) 0 1 ↔ p < 1) :=
  ⟨fun h => ⟨(pnic p).2 h, (rS p).2 h⟩, fun h => ⟨fun k => absurd ((polS p).1 k) (not_lt.2 h), fun k => absurd ((rS p).1 k) (not_lt.2 h)⟩, rS p⟩

example := (n2_prvi 0).1 (by norm_num)
example := (n2_prvi 1).2.1 le_rfl

/-- Oceni na [1, ∞).
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#n2-ocena2
besedilo: »Na $[1, \infty)$ je $x \le 1 + x \le 2x$, zato $\dfrac{1}{2x^{p+1}} \le f(x) \le \dfrac{1}{x^{p+1}}$.« -/
theorem n2_ocena2 (p : ℝ) {x : ℝ} (h : 1 ≤ x) : (x ≤ 1 + x ∧ 1 + x ≤ 2 * x) ∧ 1 / (2 * x ^ (p + 1)) ≤ r p x ∧ r p x ≤ 1 / x ^ (p + 1) := r2 p h

example := n2_ocena2 1 le_rfl

/-- Drugi del konvergira natanko za p > 0.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#n2-drugi
besedilo: »Če je $p + 1 > 1$, $\int_1^\infty \dfrac{dx}{x^{p+1}}$ konvergira, zato konvergira $\int_1^\infty f$. Če je $p + 1 \le 1$, $\int_1^\infty \dfrac{dx}{2x^{p+1}}$ divergira, zato divergira $\int_1^\infty f$. Drugi del torej konvergira natanko za $p > 0$.« -/
theorem n2_drugi (p : ℝ) : (p + 1 > 1 → Konv (fun x => 1 / x ^ (p + 1)) 1 ∧ Konv (r p) 1) ∧ (p + 1 ≤ 1 → ¬ Konv (fun x => 1 / (2 * x ^ (p + 1))) 1 ∧ ¬ Konv (r p) 1) ∧
    (Konv (r p) 1 ↔ p > 0) :=
  ⟨fun h => ⟨(pinf _).2 h, (rI p).2 (by linarith)⟩, fun h => ⟨fun k => absurd ((polI _).1 k) (not_lt.2 h), fun k => by linarith [(rI p).1 k]⟩, rI p⟩

example := (n2_drugi 1).1 (by norm_num)
example := (n2_drugi 0).2.1 (by norm_num)

/-- Oba pogoja.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#n2-oba
besedilo: »Oba pogoja skupaj: $0 < p < 1$.« -/
theorem n2_oba (p : ℝ) : (KonvS (r p) 0 1 ∧ Konv (r p) 1) ↔ 0 < p ∧ p < 1 := by rw [rS, rI, and_comm]

/-- Odgovor in preizkus p = 1/2.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#n2-odgovor
besedilo: »Odgovor: integral konvergira natanko za $0 < p < 1$. Preizkus: $p = \frac12$ je v tem intervalu in po nalogi 1 je integral enak $\pi$.« -/
theorem n2_odgovor : (∀ p, (KonvS (r p) 0 1 ∧ Konv (r p) 1) ↔ 0 < p ∧ p < 1) ∧ (0 < (1 / 2 : ℝ) ∧ (1 / 2 : ℝ) < 1) ∧ KS (r (1 / 2)) 0 1 (π / 2) ∧ KI (r (1 / 2)) 1 (π / 2) ∧
    π / 2 + π / 2 = π := by
  have e : r (1 / 2) = q := by ext x; unfold r q; rw [Real.sqrt_eq_rpow]
  refine ⟨fun p => by rw [rS, rI, and_comm], by norm_num, by rw [e]; exact qk.1, by rw [e]; exact qk.2, by ring⟩

/-! ## Naloga 3 -/

/-- Primerjalni kriterij.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#n3-izrek
besedilo: »Izrek: naj bosta $f$ in $g$ integrabilni na vsakem $[a, b]$ in $0 \le f(x) \le g(x)$ za vse $x \ge a$. Če $\int_a^\infty g$ konvergira, konvergira tudi $\int_a^\infty f$ in velja $\int_a^\infty f \le \int_a^\infty g$. Enakovredno: če $\int_a^\infty f$ divergira, divergira tudi $\int_a^\infty g$.« -/
theorem n3_izrek {f g : ℝ → ℝ} {a : ℝ} (hf : ∀ b ≥ a, IntervalIntegrable f volume a b) (hg : ∀ b ≥ a, IntervalIntegrable g volume a b)
    (h : ∀ x ≥ a, 0 ≤ f x ∧ f x ≤ g x) : (∀ G, KI g a G → ∃ L, KI f a L ∧ L ≤ G) ∧ (¬ Konv f a → ¬ Konv g a) := ⟨fun _ => p4_formula hf hg h, (primK hf hg h).2⟩

example := (n3_izrek i2 i2 (fun _ _ => ⟨by positivity, le_rfl⟩)).1 1 k2
example := (n3_izrek i1 i1 (fun x hx => ⟨by have : 1 ≤ x := hx
                                            positivity, le_rfl⟩)).2 k1

/-- F narašča.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#n3-narasca
besedilo: »Ker je $f \ge 0$, je $F$ naraščajoča: za $b < b'$ je $F(b') - F(b) = \int_b^{b'} f \ge 0$.« -/
theorem n3_narasca {f : ℝ → ℝ} {a : ℝ} (hf : ∀ b ≥ a, IntervalIntegrable f volume a b) (h0 : ∀ x ≥ a, 0 ≤ f x) {b b' : ℝ} (hb : a ≤ b) (k : b < b') :
    (∫ x in a..b', f x) - ∫ x in a..b, f x = ∫ x in b..b', f x ∧ 0 ≤ ∫ x in b..b', f x := narasca hf h0 hb k.le

example := n3_narasca i2 (fun _ _ => by positivity) le_rfl one_lt_two

/-- F je omejena.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#n3-omejena
besedilo: »$F$ je navzgor omejena: $F(b) \le \int_a^b g \le \int_a^\infty g$. Druga neenakost velja, ker je zaradi $g \ge 0$ tudi $b \mapsto \int_a^b g$ naraščajoča in zato ne preseže svoje limite.« -/
theorem n3_omejena {f g : ℝ → ℝ} {a G : ℝ} (hf : ∀ b ≥ a, IntervalIntegrable f volume a b) (hg : ∀ b ≥ a, IntervalIntegrable g volume a b)
    (h : ∀ x ≥ a, 0 ≤ f x ∧ f x ≤ g x) (hG : KI g a G) : (∀ b ≥ a, ∫ x in a..b, f x ≤ ∫ x in a..b, g x ∧ ∫ x in a..b, g x ≤ G) ∧
    ∀ b ≥ a, ∀ b' ≥ b, ∫ x in a..b, g x ≤ ∫ x in a..b', g x :=
  ⟨(prim hf hg h hG).1, fun b hb b' k => by have := narasca hg (fun x hx => (h x hx).1.trans (h x hx).2) hb k; linarith [this.1, this.2]⟩

example := n3_omejena i2 i2 (fun _ _ => ⟨by positivity, le_rfl⟩) k2

/-- Limita je supremum s; s ≤ G.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#n3-supremum
besedilo: »Množica vrednosti $\{F(b) : b \ge a\}$ je neprazna in navzgor omejena, zato ima po aksiomu o polnosti supremum $s$. Za vsak $\varepsilon > 0$ obstaja $b_0$ z $F(b_0) > s - \varepsilon$; ker $F$ narašča, je $s - \varepsilon < F(b) \le s$ za vse $b \ge b_0$. Torej $\lim_{b\to\infty} F(b) = s$ in integral $\int_a^\infty f$ konvergira. Iz $F(b) \le \int_a^\infty g$ sledi še $s \le \int_a^\infty g$.« -/
theorem n3_supremum {F : ℝ → ℝ} {a G : ℝ} (hm : ∀ b ≥ a, ∀ b' ≥ b, F b ≤ F b') (hG : ∀ b ≥ a, F b ≤ G) : ∃ s, IsLUB {y | ∃ b ≥ a, y = F b} s ∧
    (∀ ε > 0, ∃ b₀ ≥ a, F b₀ > s - ε ∧ ∀ b ≥ b₀, s - ε < F b ∧ F b ≤ s) ∧ Tendsto F atTop (𝓝 s) ∧ s ≤ G := by
  have hs := isLUB_csSup (s := {y | ∃ b ≥ a, y = F b}) ⟨F a, a, le_rfl, rfl⟩ ⟨G, by rintro _ ⟨b, h, rfl⟩; exact hG b h⟩
  set s := sSup {y | ∃ b ≥ a, y = F b}
  have k : ∀ ε > 0, ∃ b₀ ≥ a, F b₀ > s - ε ∧ ∀ b ≥ b₀, s - ε < F b ∧ F b ≤ s := fun ε he => by
    obtain ⟨_, ⟨b, hb, rfl⟩, l, -⟩ := hs.exists_between (sub_lt_self s he)
    exact ⟨b, hb, l, fun c hc => ⟨l.trans_le (hm b hb c hc), hs.1 ⟨c, le_trans hb hc, rfl⟩⟩⟩
  refine ⟨s, hs, k, Metric.tendsto_atTop.2 fun ε he => ?_, hs.2 (by rintro _ ⟨b, h, rfl⟩; exact hG b h)⟩
  obtain ⟨b, -, -, l⟩ := k ε he
  refine ⟨b, fun c hc => ?_⟩
  rw [Real.dist_eq, abs_lt]; constructor <;> linarith [(l c hc).1, (l c hc).2]

example := n3_supremum (F := fun _ => 0) (a := 0) (G := 0) (fun _ _ _ _ => le_rfl) (fun _ _ => le_rfl)

/-- Protiprimer f = −1, g = 0.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#n3-protiprimer
besedilo: »Predpostavke $f \ge 0$ ne smemo izpustiti. Protiprimer: $f(x) = -1$, $g(x) = 0$ na $[1, \infty)$. Velja $f \le g$ in $\int_1^\infty g = 0$ konvergira, a $\int_1^b f = -(b - 1) \to -\infty$, torej $\int_1^\infty f$ divergira.« -/
theorem n3_protiprimer : (-1 : ℝ) ≤ 0 ∧ KI (fun _ => 0) 1 0 ∧ (∀ b : ℝ, ∫ _x in (1 : ℝ)..b, (-1 : ℝ) = -(b - 1)) ∧ Tendsto (fun b : ℝ => -(b - 1)) atTop atBot ∧ ¬ Konv (fun _ => -1) 1 := by
  have e : ∀ b : ℝ, ∫ _x in (1 : ℝ)..b, (-1 : ℝ) = -(b - 1) := fun b => by simp
  exact ⟨by norm_num, by simp [KI], e, min1.congr e, (konvergenca _ _).2.2.2 min1⟩

/-! ## Drugače -/

/-- ∫₁ᵇ dx/x³.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#korak-kub
besedilo: »$\int_1^b \frac{dx}{x^3} = \frac12 - \frac{1}{2b^2}$.« -/
theorem korak_kub {b : ℝ} (hb : 0 < b) : ∫ x in (1 : ℝ)..b, 1 / x ^ 3 = 1 / 2 - 1 / (2 * b ^ 2) := by
  have := ip (p := 3) (by norm_num) one_pos hb
  rw [show (1 : ℝ) - 3 = -(2 : ℕ) by norm_num, Real.one_rpow, Real.rpow_neg hb.le, Real.rpow_natCast] at this
  have e : ∀ x : ℝ, x ^ (3 : ℝ) = x ^ 3 := fun x => by rw [show (3 : ℝ) = (3 : ℕ) by norm_num, Real.rpow_natCast]
  simp only [e] at this
  rw [this]; push_cast; field_simp; ring

example := korak_kub one_pos

/-- Limita 1/2.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#korak-limita
besedilo: »**Limita:** $b \to \infty$ da $\frac12$. Če je limita končna, del konvergira.« -/
theorem korak_limita : KI (fun x => 1 / x ^ 3) 1 (1 / 2) ∧ Konv (fun x => 1 / x ^ 3) 1 := by
  have t : Tendsto (fun b : ℝ => 1 / 2 - 1 / 2 * (b ^ 2)⁻¹) atTop (𝓝 (1 / 2 - 1 / 2 * 0)) :=
    ((tendsto_inv_atTop_zero.comp (tendsto_pow_atTop two_ne_zero)).const_mul (1 / 2)).const_sub (1 / 2)
  have k : KI (fun x => 1 / x ^ 3) 1 (1 / 2) := by
    rw [mul_zero, sub_zero] at t
    refine t.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with b hb
    rw [korak_kub hb]; field_simp
  exact ⟨k, kiK (continuousOn_const.div (by fun_prop) fun x hx => pow_ne_zero 3 (ne_of_gt hx)) one_pos k⟩

/-- Izrek.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#bolj-izrek
besedilo: »Naj bosta $f$ in $g$ integrabilni na vsakem $[a, b]$ in $0 \leq f \leq g$ na $[a, \infty)$. Če $\int_a^\infty g$ konvergira, konvergira tudi $\int_a^\infty f$.« -/
theorem bolj_izrek {f g : ℝ → ℝ} {a : ℝ} (hf : ∀ b ≥ a, IntervalIntegrable f volume a b) (hg : ∀ b ≥ a, IntervalIntegrable g volume a b)
    (h : ∀ x ≥ a, 0 ≤ f x ∧ f x ≤ g x) (hG : Konv g a) : Konv f a := (primK hf hg h).1 hG

example := bolj_izrek i2 i2 (fun _ _ => ⟨by positivity, le_rfl⟩) k2K

/-- Dokaz: F narašča, je omejena, limita je supremum.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#bolj-dokaz
besedilo: »Funkcija $F(b) = \int_a^b f(x)\,dx$ je naraščajoča, ker je $f \geq 0$. Navzgor je omejena: $F(b) \leq \int_a^b g \leq \int_a^\infty g$. Naraščajoča navzgor omejena funkcija ima končno limito, ko $b \to \infty$ (limita je supremum vrednosti)« -/
theorem bolj_dokaz {f g : ℝ → ℝ} {a G : ℝ} (hf : ∀ b ≥ a, IntervalIntegrable f volume a b) (hg : ∀ b ≥ a, IntervalIntegrable g volume a b)
    (h : ∀ x ≥ a, 0 ≤ f x ∧ f x ≤ g x) (hG : KI g a G) : (∀ b ≥ a, ∀ b' ≥ b, ∫ x in a..b, f x ≤ ∫ x in a..b', f x) ∧
    (∀ b ≥ a, ∫ x in a..b, f x ≤ ∫ x in a..b, g x ∧ ∫ x in a..b, g x ≤ G) ∧ ∃ s, IsLUB {y | ∃ b ≥ a, y = ∫ x in a..b, f x} s ∧ KI f a s := by
  have m : ∀ b ≥ a, ∀ b' ≥ b, ∫ x in a..b, f x ≤ ∫ x in a..b', f x := fun b hb b' k => by
    have := narasca hf (fun x hx => (h x hx).1) hb k; linarith [this.1, this.2]
  have o := (prim hf hg h hG).1
  obtain ⟨s, l, -, t, -⟩ := n3_supremum m fun b hb => (o b hb).1.trans (o b hb).2
  exact ⟨m, o, s, l, t⟩

example := bolj_dokaz i2 i2 (fun _ _ => ⟨by positivity, le_rfl⟩) k2

/-- Primer 1/(x² + √x): količnik z 1/x² gre proti 1, integral konvergira.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#bolj-limitna
besedilo: »$\frac{1}{x^2 + \sqrt x}$ se pri velikih $x$ obnaša kot $\frac1{x^2}$, zato integral od $1$ do $\infty$ konvergira.« -/
theorem bolj_limitna : Tendsto (fun x : ℝ => (1 / (x ^ 2 + √x)) / (1 / x ^ 2)) atTop (𝓝 1) ∧ Konv (fun x => 1 / (x ^ 2 + √x)) 1 := by
  constructor
  · have t : Tendsto (fun x : ℝ => (1 + x ^ (-(3 / 2) : ℝ))⁻¹) atTop (𝓝 (1 + 0)⁻¹) := ((tendsto_rpow_neg_atTop (by norm_num)).const_add 1).inv₀ (by norm_num)
    rw [add_zero, inv_one] at t
    refine t.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with x hx
    have e : √x = x ^ 2 * x ^ (-(3 / 2) : ℝ) := by
      rw [Real.sqrt_eq_rpow, ← Real.rpow_natCast x 2, ← Real.rpow_add hx]; norm_num
    have := rpow_pos_of_pos hx (-(3 / 2))
    rw [e]; field_simp
  · refine bolj_izrek (g := fun x => 1 / x ^ 2) (fun b hb => intg ?_ one_pos (by linarith [show 1 ≤ b from hb])) i2 (fun x hx => ?_) k2K
    · refine continuousOn_const.div (by fun_prop) fun x hx => ?_
      have hx : 0 < x := hx
      positivity
    · have x0 : 0 < x := by linarith [show 1 ≤ x from hx]
      exact ⟨by positivity, one_div_le_one_div_of_le (by positivity) (by linarith [sqrt_nonneg x])⟩

/-- Absolutna konvergenca ⟹ konvergenca, z oceno iz dokaza.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#bolj-absolutna
besedilo: »Iz absolutne konvergence sledi konvergenca (dokaz s Cauchyjevim pogojem: $\left|\int_b^{b'} f\right| \leq \int_b^{b'} |f|$« -/
theorem bolj_absolutna {f : ℝ → ℝ} {a : ℝ} (hf : ∀ b ≥ a, IntervalIntegrable f volume a b) : (Konv (fun x => |f x|) a → Konv f a) ∧
    ∀ b b' : ℝ, b ≤ b' → |∫ x in b..b', f x| ≤ ∫ x in b..b', |f x| := by
  refine ⟨fun ⟨_, L, h⟩ => ?_, fun b b' k => intervalIntegral.abs_integral_le_integral_abs k⟩
  have ha : ∀ b ≥ a, IntervalIntegrable (fun x => |f x|) volume a b := fun b hb => (hf b hb).abs
  have h2 : KI (fun x => 2 * |f x|) a (2 * L) := (h.const_mul 2).congr fun b => (intervalIntegral.integral_const_mul _ _).symm
  obtain ⟨M, m, -⟩ := p4_formula (f := fun x => f x + |f x|) (fun b hb => (hf b hb).add (ha b hb)) (fun b hb => (ha b hb).const_mul 2)
    (fun x _ => ⟨by linarith [neg_abs_le (f x)], by linarith [le_abs_self (f x)]⟩) h2
  refine ⟨hf, M - L, (m.sub h).congr' ?_⟩
  filter_upwards [eventually_ge_atTop a] with b hb
  rw [← intervalIntegral.integral_sub ((hf b hb).add (ha b hb)) (ha b hb)]
  exact intervalIntegral.integral_congr fun x _ => by simp

example := (bolj_absolutna i2).1 (by
  have e : (fun x : ℝ => |1 / x ^ 2|) = fun x => 1 / x ^ 2 := funext fun x => abs_of_nonneg (by positivity)
  rw [e]; exact k2K)
example := (bolj_absolutna i2).2 1 2 (by norm_num)

/-- Glavna vrednost za f(x) = x je 0, integral divergira.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#bolj-glavna
besedilo: »Lahko obstaja, ko integral divergira (npr. za $f(x) = x$ je enaka $0$« -/
theorem bolj_glavna : Tendsto (fun a : ℝ => ∫ x in (-a)..a, x) atTop (𝓝 0) ∧ ¬ (KonvM (fun x => x) 0 ∧ Konv (fun x => x) 0) :=
  ⟨by simp only [idx.1]; exact tendsto_const_nhds, napaka_simetricna.2.1⟩

/-! ## Preveri se -/

/-- p = 1.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#kviz-p-ena
besedilo: »Pri $p = 1$ je $\int_1^b \frac{dx}{x} = \ln b \to \infty$, zato meja $p = 1$ ne spada zraven.« -/
theorem kviz_p_ena : (∀ b : ℝ, 0 < b → ∫ x in (1 : ℝ)..b, 1 / x = log b) ∧ Tendsto log atTop atTop ∧ ¬ Konv (fun x => 1 / x) 1 := ⟨fun _ => ip1, tendsto_log_atTop, k1⟩

example := kviz_p_ena.1 2 two_pos

/-- p < 1 je pogoj pri 0.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#kviz-p-nic
besedilo: »To je pogoj za singularnost v $0$, $\int_0^1 \frac{dx}{x^p}$.« -/
theorem kviz_p_nic (p : ℝ) : KonvS (fun x => 1 / x ^ p) 0 1 ↔ p < 1 := pnic p

/-- 1/x → 0, a divergira.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#kviz-p-zero
besedilo: »Da gre funkcija proti $0$, ni dovolj; $\frac1x$ gre proti $0$, integral pa divergira.« -/
theorem kviz_p_zero : Tendsto (fun x : ℝ => 1 / x) atTop (𝓝 0) ∧ ¬ Konv (fun x => 1 / x) 1 := ⟨o0, k1⟩

/-- Končna limita natanko za p > 1.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#kviz-p
besedilo: »$\int_1^b x^{-p}\,dx = \frac{b^{1-p} - 1}{1-p}$ ima končno limito natanko tedaj, ko $b^{1-p} \to 0$, torej $p > 1$; pri $p = 1$ dobimo $\ln b \to \infty$.« -/
theorem kviz_p : (∀ p b : ℝ, p ≠ 1 → 0 < b → ∫ x in (1 : ℝ)..b, 1 / x ^ p = (b ^ (1 - p) - 1) / (1 - p)) ∧
    (∀ p : ℝ, p ≠ 1 → ((Konv (fun x => 1 / x ^ p) 1 ↔ Tendsto (fun b : ℝ => b ^ (1 - p)) atTop (𝓝 0)) ∧ (Tendsto (fun b : ℝ => b ^ (1 - p)) atTop (𝓝 0) ↔ p > 1))) ∧
    Tendsto log atTop atTop := by
  refine ⟨potence.1, fun p hp => ?_, tendsto_log_atTop⟩
  have : Tendsto (fun b : ℝ => b ^ (1 - p)) atTop (𝓝 0) ↔ p > 1 := ⟨fun h => by
    by_contra k
    exact not_tendsto_nhds_of_tendsto_atTop (potence.2.2.1 p (lt_of_le_of_ne (not_lt.1 k) hp)) 0 h, potence.2.1 p⟩
  exact ⟨(pinf p).trans this.symm, this⟩

example := kviz_p.1 2 2 (by norm_num) (by norm_num)
example := kviz_p.2.1 2 (by norm_num)

/-- Protiprimer 1/x.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#kviz-gotovo-konv
besedilo: »Protiprimer je $f(x) = \frac1x$: gre proti $0$, integral pa divergira.« -/
theorem kviz_gotovo_konv : Tendsto (fun x : ℝ => 1 / x) atTop (𝓝 0) ∧ ¬ Konv (fun x => 1 / x) 1 := ⟨o0, k1⟩

/-- pomozno -/
theorem o2 : Tendsto (fun x : ℝ => 1 / x ^ 2) atTop (𝓝 0) := by
  exact (tendsto_inv_atTop_zero.comp (tendsto_pow_atTop (α := ℝ) two_ne_zero)).congr fun x => by simp

/-- Protiprimer 1/x².
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#kviz-gotovo-div
besedilo: »Protiprimer je $f(x) = \frac1{x^2}$: integral je enak $1$.« -/
theorem kviz_gotovo_div : Tendsto (fun x : ℝ => 1 / x ^ 2) atTop (𝓝 0) ∧ KI (fun x => 1 / x ^ 2) 1 1 := ⟨o2, k2⟩

/-- Obe gresta proti 0.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#kviz-hitrost
besedilo: »Primerjaj $\frac1x$ (divergira) in $\frac1{x^2}$ (konvergira). Obe gresta proti $0$« -/
theorem kviz_hitrost : ¬ Konv (fun x => 1 / x) 1 ∧ Konv (fun x => 1 / x ^ 2) 1 ∧ Tendsto (fun x : ℝ => 1 / x) atTop (𝓝 0) ∧ Tendsto (fun x : ℝ => 1 / x ^ 2) atTop (𝓝 0) :=
  ⟨k1, k2K, o0, o2⟩

/-- Integral divergira.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#kviz-notranja
besedilo: »Razdelimo v $0$: $\int_0^1 \frac{dx}{x^2}$ divergira ($p = 2 \geq 1$), zato divergira ves integral.« -/
theorem kviz_notranja : ¬ KonvS (fun x => 1 / x ^ 2) 0 1 ∧ (2 : ℝ) ≥ 1 ∧ ¬ KonvN (fun x => 1 / x ^ 2) (-1) 0 1 := ⟨s2, by norm_num, n2⟩

/-- pomozno -/
theorem ed (c C x : ℝ) (hc : c ≠ 0) : HasDerivAt (fun x => -(1 / c) * exp (-(c * x)) + C) (exp (-(c * x))) x :=
  ((((hasDerivAt_id' x).const_mul c).neg.exp.const_mul (-(1 / c))).add_const C).congr_deriv (by field_simp; rfl)

/-- Primitivna funkcija za e^(−2x).
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#kviz-eksp-2
besedilo: »Primitivna funkcija za $e^{-2x}$ je $-\frac12 e^{-2x}$;« -/
theorem kviz_eksp_2 (x : ℝ) : HasDerivAt (fun x => -(1 / 2) * exp (-(2 * x)) + 0) (exp (-(2 * x))) x := ed 2 0 x two_ne_zero

/-- Za e^(−x) je rezultat 1.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#kviz-eksp-1
besedilo: »To bi bil rezultat za $e^{-x}$. Pri $e^{-2x}$ pazi na faktor iz notranjega odvoda.« -/
theorem kviz_eksp_1 : KI (fun x => exp (-(1 * x))) 0 1 ∧ KI (fun x => exp (-(2 * x))) 0 (1 / 2) := by
  have a := ext one_pos 0
  have b := ext two_pos 0
  rw [mul_zero, neg_zero, exp_zero, mul_one] at a b
  exact ⟨by rwa [div_one] at a, b⟩

/-- 1/2.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#kviz-eksp
besedilo: »$\int_0^b e^{-2x}\,dx = \frac12 - \frac12 e^{-2b} \to \frac12$, ko $b \to \infty$.« -/
theorem kviz_eksp : (∀ b : ℝ, ∫ x in (0 : ℝ)..b, exp (-(2 * x)) = 1 / 2 - 1 / 2 * exp (-(2 * b))) ∧ KI (fun x => exp (-(2 * x))) 0 (1 / 2) :=
  ⟨fun b => by rw [ex two_pos]; simp, kviz_eksp_1.2⟩

/-- Funkcija 1/x^(1/3) je ob 0 neomejena.
pomozno -/
theorem koren_neomejen : Tendsto (fun x : ℝ => 1 / x ^ (1 / 3 : ℝ)) (𝓝[>] 0) atTop := by
  refine (tendsto_rpow_neg_nhdsGT_zero (y := -(1 / 3 : ℝ)) (by norm_num)).congr' ?_
  filter_upwards [self_mem_nhdsWithin] with x hx
  exact (Real.rpow_neg (le_of_lt hx) _).trans (one_div _).symm

/-- p = 1/3: funkcija je ob 0 neomejena, integral pa konvergira.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#kviz-koren-div
besedilo: »Neomejena funkcija ima lahko končen integral. Tu je $p = \frac13 < 1$, zato konvergira.« -/
theorem kviz_koren_div : Tendsto (fun x : ℝ => 1 / x ^ (1 / 3 : ℝ)) (𝓝[>] 0) atTop ∧ (1 / 3 : ℝ) < 1 ∧ KonvS (fun x => 1 / x ^ (1 / 3 : ℝ)) 0 1 ∧
    KS (fun x => 1 / x ^ (1 / 3 : ℝ)) 0 1 (3 / 2) :=
  ⟨koren_neomejen, by norm_num, (pnic _).2 (by norm_num), by have := (pn (1 / 3)).1 (by norm_num); norm_num at this ⊢; exact this⟩

/-- pomozno -/
theorem osem : (8 : ℝ) ^ (2 / 3 : ℝ) = 4 ∧ (8 : ℝ) ^ (1 / 3 : ℝ) = 2 := by
  constructor
  · rw [show (8 : ℝ) = 2 ^ (3 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]; norm_num
  · rw [show (8 : ℝ) = 2 ^ (3 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]; norm_num

/-- 8^(2/3) = 4.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#kviz-koren-3
besedilo: »Pri vstavljanju je $8^{2/3} = 4$, ne $8^{1/3} = 2$.« -/
theorem kviz_koren_3 : (8 : ℝ) ^ (2 / 3 : ℝ) = 4 ∧ (8 : ℝ) ^ (1 / 3 : ℝ) = 2 ∧ (4 : ℝ) ≠ 2 := ⟨osem.1, osem.2, by norm_num⟩

/-- Primitivna funkcija za x^(−1/3).
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#kviz-koren-12
besedilo: »Primitivna funkcija za $x^{-1/3}$ je $\frac32 x^{2/3}$, ne $3x^{2/3}$.« -/
theorem kviz_koren_12 {x : ℝ} (hx : 0 < x) : HasDerivAt (fun x => 3 / 2 * x ^ (2 / 3 : ℝ)) (x ^ (-(1 / 3) : ℝ)) x ∧ ¬ HasDerivAt (fun x => 3 * x ^ (2 / 3 : ℝ)) (x ^ (-(1 / 3) : ℝ)) x := by
  have d := Real.hasDerivAt_rpow_const (x := x) (p := 2 / 3) (Or.inl hx.ne')
  rw [show (2 / 3 : ℝ) - 1 = -(1 / 3) by norm_num] at d
  refine ⟨(d.const_mul (3 / 2)).congr_deriv (by ring), fun h => ?_⟩
  have := h.unique (d.const_mul 3)
  linarith [rpow_pos_of_pos hx (-(1 / 3))]

example := kviz_koren_12 one_pos

/-- Vrednost 6.
trditev: UNI-ULFMF-ANALIZA1/posploseni-integral#kviz-koren
besedilo: »$\int_\varepsilon^8 x^{-1/3}\,dx = \frac32\left(8^{2/3} - \varepsilon^{2/3}\right) \to \frac32 \cdot 4 = 6$, ko $\varepsilon \to 0^+$.« -/
theorem kviz_koren : (∀ ε : ℝ, 0 < ε → ∫ x in ε..8, x ^ (-(1 / 3) : ℝ) = 3 / 2 * (8 ^ (2 / 3 : ℝ) - ε ^ (2 / 3 : ℝ))) ∧
    KS (fun x => x ^ (-(1 / 3) : ℝ)) 0 8 (3 / 2 * 4) ∧ (3 / 2 * 4 : ℝ) = 6 := by
  have c : ContinuousOn (fun x : ℝ => x ^ (-(1 / 3) : ℝ)) (Ioi 0) := continuousOn_id.rpow_const fun _ hx => Or.inl (ne_of_gt hx)
  have z : Tendsto (fun x : ℝ => 3 / 2 * x ^ (2 / 3 : ℝ)) (𝓝[>] 0) (𝓝 0) := by
    have := c0 (F := fun x : ℝ => 3 / 2 * x ^ (2 / 3 : ℝ)) (continuousAt_const.mul (Real.continuousAt_rpow_const _ _ (Or.inr (by norm_num))))
    simpa [Real.zero_rpow] using this
  refine ⟨fun ε he => ?_, ?_, by norm_num⟩
  · rw [nlp (fun x hx => (kviz_koren_12 hx).1) c he (by norm_num)]; ring
  · have := ksF (fun x hx => (kviz_koren_12 hx).1) c (b := 8) (by norm_num) z
    rwa [osem.1, sub_zero] at this

example := kviz_koren.1 1 one_pos

end Evklid.Lekcije.UNI_ULFMF_ANALIZA1.PosploseniIntegral
