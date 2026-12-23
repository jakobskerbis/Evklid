/-
vir: content/lessons/UNI-ULFKKT-MAT/doloceni-integral.md
sha256: 7e880fce29788d47eabdfa58e703d1e799309180e143191d7484f108e7c41090
Model: `∫ x in a..b, f x` je Mathlibov (Lebesgueov) integral po intervalu z ∫_b^a = −∫_a^b; za Riemannovo integrabilne funkcije je
enak Riemannovemu. Povezava z lekcijo je dokazana posebej: `RInt f a b I` je natanko definicija iz lekcije (ε, δ, vse delitve in vse
točke ξᵢ), izrek `riemann_zvezna` pa pove, da je vsaka zvezna f na [a, b] integrabilna in je število I ravno ta integral. »Integrabilna«
je v lastnostih `IntervalIntegrable`; linearnost in monotonost sta dokazani tudi neposredno za `RInt`. Ploščina med grafoma in prostornina vrtenine sta dokazani kot Lebesgueova mera lika oziroma telesa.
Enote (dm, L, mm/h, mg/L, J) so izpuščene, računa se s števili; numerični približki so dokazani z mejami.
Ni v Leanu: integrabilnost monotonih funkcij in funkcij s končno mnogo nezveznostmi (Riemannov smisel), Darbouxove vsote, tabela primerjav,
zgodovina (Arhimed, Riemann, Newton, Leibniz), kromatografija, masna bilanca, risbe; formuli za pot in delo kot fizikalni definiciji,
formula za dolžino krivulje ∫√(1 + f'²), ploščina kot ∫|f − g| pri grafih, ki se sekata, konvergenca vsot za ∫₀¹ x² proti 1/3 pri
n → ∞ za konkretne delitve (posebni primer `riemann_zvezna`), Lebesgueov integral Dirichletove funkcije (0).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_MAT.DoloceniIntegral

open Set Real MeasureTheory Filter Topology

/-- Riemannova integrabilnost: število I z lastnostjo iz definicije (delitev x₀ < … < xₙ, točke ξᵢ ∈ [xᵢ, xᵢ₊₁]). -/
def RInt (f : ℝ → ℝ) (a b I : ℝ) : Prop :=
  ∀ ε > 0, ∃ δ > 0, ∀ (n : ℕ) (x ξ : ℕ → ℝ), x 0 = a → x n = b → (∀ i < n, x i < x (i + 1)) →
    (∀ i < n, x (i + 1) - x i < δ) → (∀ i < n, ξ i ∈ Icc (x i) (x (i + 1))) →
    |∑ i ∈ Finset.range n, f (ξ i) * (x (i + 1) - x i) - I| < ε

/-- Newton-Leibniz za zvezno f na ℝ.
pomozno -/
theorem nl {f F : ℝ → ℝ} (h : ∀ x, HasDerivAt F (f x) x) (hf : Continuous f) (a b : ℝ) :
    ∫ x in a..b, f x = F b - F a :=
  intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => h x) (hf.intervalIntegrable a b)

/-- pomozno -/
theorem delitev_v {a b : ℝ} {n : ℕ} {x : ℕ → ℝ} (h0 : x 0 = a) (hn : x n = b) (hx : ∀ i < n, x i < x (i + 1)) :
    ∀ i ≤ n, a ≤ x i ∧ x i ≤ b := by
  have h1 : ∀ i ≤ n, a ≤ x i := by
    intro i
    induction i with
    | zero => intro _; exact h0.ge
    | succ k ih => intro hk; exact (ih (by omega)).trans (hx k (by omega)).le
  have h2 : ∀ j ≤ n, x (n - j) ≤ b := by
    intro j
    induction j with
    | zero => intro _; exact hn.le
    | succ k ih =>
      intro hk
      have := hx (n - (k + 1)) (by omega)
      rw [show n - (k + 1) + 1 = n - k by omega] at this
      exact this.le.trans (ih (by omega))
  intro i hi
  refine ⟨h1 i hi, ?_⟩
  have := h2 (n - i) (by omega)
  rwa [show n - (n - i) = i by omega] at this

/-- Riemannove vsote zvezne funkcije gredo proti integralu.
pomozno -/
theorem riemann_zv {f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b)) :
    RInt f a b (∫ x in a..b, f x) := by
  intro ε hε
  have huc := isCompact_Icc.uniformContinuousOn_of_continuous hf
  rw [Metric.uniformContinuousOn_iff] at huc
  have hε' : 0 < ε / (2 * (b - a + 1)) := div_pos hε (by linarith)
  obtain ⟨δ, hδ, h⟩ := huc _ hε'
  refine ⟨δ, hδ, fun n x ξ h0 hn hx hd hξ => ?_⟩
  have hv := delitev_v h0 hn hx
  have hsub : ∀ i < n, Icc (x i) (x (i + 1)) ⊆ Icc a b := fun i hi =>
    Icc_subset_Icc (hv i hi.le).1 (hv (i + 1) hi).2
  have hint : ∀ i < n, IntervalIntegrable f volume (x i) (x (i + 1)) := fun i hi =>
    ((hf.mono (hsub i hi)).mono (by rw [uIcc_of_le (hx i hi).le])).intervalIntegrable
  have hsum := intervalIntegral.sum_integral_adjacent_intervals hint
  rw [h0, hn] at hsum
  rw [← hsum, ← Finset.sum_sub_distrib]
  have hterm : ∀ i ∈ Finset.range n, |f (ξ i) * (x (i + 1) - x i) - ∫ t in x i..x (i + 1), f t| ≤
      ε / (2 * (b - a + 1)) * (x (i + 1) - x i) := by
    intro i hi
    have hi := Finset.mem_range.mp hi
    have e : f (ξ i) * (x (i + 1) - x i) - ∫ t in x i..x (i + 1), f t = ∫ t in x i..x (i + 1), (f (ξ i) - f t) := by
      rw [intervalIntegral.integral_sub intervalIntegrable_const (hint i hi), intervalIntegral.integral_const,
        smul_eq_mul, mul_comm]
    rw [e, ← Real.norm_eq_abs]
    refine (intervalIntegral.norm_integral_le_of_norm_le_const fun t ht => ?_).trans
      (by rw [abs_of_pos (sub_pos.mpr (hx i hi))])
    rw [uIoc_of_le (hx i hi).le] at ht
    have ht' : t ∈ Icc (x i) (x (i + 1)) := Ioc_subset_Icc_self ht
    have := h (ξ i) (hsub i hi (hξ i hi)) t (hsub i hi ht') (by
      rw [Real.dist_eq]
      have h1 := hξ i hi
      have h2 := hd i hi
      rw [abs_lt]; constructor <;> linarith [h1.1, h1.2, ht'.1, ht'.2])
    rw [Real.dist_eq] at this
    exact this.le
  have htel : ∑ i ∈ Finset.range n, (x (i + 1) - x i) = b - a := by rw [Finset.sum_range_sub, h0, hn]
  calc _ ≤ ∑ i ∈ Finset.range n, |f (ξ i) * (x (i + 1) - x i) - ∫ t in x i..x (i + 1), f t| :=
        Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ i ∈ Finset.range n, ε / (2 * (b - a + 1)) * (x (i + 1) - x i) := Finset.sum_le_sum hterm
    _ = ε / (2 * (b - a + 1)) * (b - a) := by rw [← Finset.mul_sum, htel]
    _ < ε := by
      rw [div_mul_eq_mul_div, div_lt_iff₀ (by linarith)]
      nlinarith

/-- Enakomerna delitev: za vsak δ > 0 obstaja delitev [a, b], a < b, s koraki pod δ.
pomozno -/
theorem fina_delitev {a b δ : ℝ} (hab : a < b) (hδ : 0 < δ) : ∃ (n : ℕ) (x : ℕ → ℝ), x 0 = a ∧ x n = b ∧
    (∀ i < n, x i < x (i + 1)) ∧ (∀ i < n, x (i + 1) - x i < δ) ∧ ∀ i, x i = a + i * ((b - a) / n) := by
  obtain ⟨n, hn⟩ := exists_nat_gt ((b - a) / δ)
  have hba : 0 < b - a := sub_pos.mpr hab
  have hn0 : (0 : ℝ) < n := (div_pos hba hδ).trans hn
  have hs : 0 < (b - a) / n := div_pos hba hn0
  refine ⟨n, fun i => a + i * ((b - a) / n), by simp, by field_simp; ring, fun i _ => ?_, fun i _ => ?_, fun i => rfl⟩
  · push_cast; linarith
  · push_cast
    rw [div_lt_iff₀ hδ] at hn
    have : (b - a) / n < δ := by rw [div_lt_iff₀ hn0]; linarith
    linarith

/-- Število I je eno samo.
pomozno -/
theorem rint_enolicen {f : ℝ → ℝ} {a b I J : ℝ} (hab : a < b) (hI : RInt f a b I) (hJ : RInt f a b J) : I = J := by
  by_contra hne
  have hp : 0 < |I - J| / 2 := half_pos (abs_pos.mpr (sub_ne_zero.mpr hne))
  obtain ⟨δ₁, h1, H1⟩ := hI _ hp
  obtain ⟨δ₂, h2, H2⟩ := hJ _ hp
  obtain ⟨n, x, x0, xn, hx, hd, -⟩ := fina_delitev hab (lt_min h1 h2)
  have hm : ∀ i < n, x i ∈ Icc (x i) (x (i + 1)) := fun i hi => ⟨le_rfl, (hx i hi).le⟩
  have a1 := H1 n x x x0 xn hx (fun i hi => (hd i hi).trans_le (min_le_left _ _)) hm
  have a2 := H2 n x x x0 xn hx (fun i hi => (hd i hi).trans_le (min_le_right _ _)) hm
  rw [abs_lt] at a1 a2
  have : |I - J| < |I - J| := by
    nth_rewrite 1 [abs_lt]
    constructor <;> linarith [a1.1, a1.2, a2.1, a2.2]
  exact lt_irrefl _ this

/-! ## Razlaga -/

/-- Definicija integrabilnosti (ε–δ po vseh delitvah in točkah ξᵢ); za a < b je tako število I največ eno.
trditev: UNI-ULFKKT-MAT/doloceni-integral#definicija
besedilo: »Funkcija $f$ je **integrabilna** na $[a, b]$« -/
theorem definicija (f : ℝ → ℝ) {a b : ℝ} (hab : a < b) :
    (∀ I, RInt f a b I ↔ ∀ ε > 0, ∃ δ > 0, ∀ (n : ℕ) (x ξ : ℕ → ℝ), x 0 = a → x n = b → (∀ i < n, x i < x (i + 1)) →
      (∀ i < n, x (i + 1) - x i < δ) → (∀ i < n, ξ i ∈ Icc (x i) (x (i + 1))) →
      |∑ i ∈ Finset.range n, f (ξ i) * (x (i + 1) - x i) - I| < ε) ∧
    ∀ I J, RInt f a b I → RInt f a b J → I = J :=
  ⟨fun _ => Iff.rfl, fun _ _ => rint_enolicen hab⟩

example := (definicija cos (a := 0) (b := 1) zero_lt_one).2 _ _ (riemann_zv zero_le_one continuous_cos.continuousOn)
  (riemann_zv zero_le_one continuous_cos.continuousOn)

/-- Integral je limita Riemannovih vsot (za zvezno f, za vsako izbiro točk ξᵢ).
trditev: UNI-ULFKKT-MAT/doloceni-integral#limita-riemannovih-vsot
besedilo: »$$\int_a^b f(x)\, dx = \lim_{\max \Delta x_i \to 0} \sum_{i=1}^{n} f(\xi_i)\, \Delta x_i.$$« -/
theorem limita_riemannovih_vsot {f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b)) :
    RInt f a b (∫ x in a..b, f x) := riemann_zv hab hf

example := limita_riemannovih_vsot (f := cos) (a := 0) (b := 1) zero_le_one continuous_cos.continuousOn

/-- Zvezna funkcija na [a, b] je integrabilna.
trditev: UNI-ULFKKT-MAT/doloceni-integral#zvezna-integrabilna
besedilo: »Če je $f$ zvezna na zaprtem intervalu $[a, b]$, je na njem integrabilna.« -/
theorem zvezna_integrabilna {f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b)) :
    ∃ I, RInt f a b I := ⟨_, riemann_zv hab hf⟩

example := zvezna_integrabilna (f := cos) (a := 0) (b := 1) zero_le_one continuous_cos.continuousOn

/-- pomozno -/
theorem int_sin (a b : ℝ) : ∫ x in a..b, sin x = cos a - cos b := integral_sin

/-- ∫₀^{2π} sin x dx = 0, sinus pa ni povsod 0 (|sin| ima integral 4).
trditev: UNI-ULFKKT-MAT/doloceni-integral#sinus-nic
besedilo: »Zato je $\int_0^{2\pi} \sin x\, dx = 0$, čeprav lik med grafom in osjo ni prazen.« -/
theorem sinus_nic : ∫ x in (0 : ℝ)..(2 * π), sin x = 0 ∧ sin (π / 2) ≠ 0 ∧
    (∫ x in (0 : ℝ)..π, sin x) - ∫ x in π..(2 * π), sin x = 4 := by
  simp only [int_sin]
  norm_num

/-- Linearnost.
trditev: UNI-ULFKKT-MAT/doloceni-integral#linearnost
besedilo: »**linearnost:** $\int_a^b (\alpha f + \beta g)\, dx = \alpha \int_a^b f\, dx + \beta \int_a^b g\, dx$,« -/
theorem linearnost {f g : ℝ → ℝ} {a b : ℝ} (hf : IntervalIntegrable f volume a b) (hg : IntervalIntegrable g volume a b)
    (α β : ℝ) : ∫ x in a..b, (α * f x + β * g x) = α * (∫ x in a..b, f x) + β * ∫ x in a..b, g x := by
  rw [intervalIntegral.integral_add (hf.const_mul α) (hg.const_mul β), intervalIntegral.integral_const_mul,
    intervalIntegral.integral_const_mul]

example := linearnost (continuous_cos.intervalIntegrable 0 1) (continuous_sin.intervalIntegrable 0 1) 2 3

/-- Aditivnost.
trditev: UNI-ULFKKT-MAT/doloceni-integral#aditivnost
besedilo: »**aditivnost:** $\int_a^b f\, dx = \int_a^c f\, dx + \int_c^b f\, dx$,« -/
theorem aditivnost {f : ℝ → ℝ} {a b c : ℝ} (h1 : IntervalIntegrable f volume a c) (h2 : IntervalIntegrable f volume c b) :
    ∫ x in a..b, f x = (∫ x in a..c, f x) + ∫ x in c..b, f x :=
  (intervalIntegral.integral_add_adjacent_intervals h1 h2).symm

example := aditivnost (continuous_cos.intervalIntegrable 0 1) (continuous_cos.intervalIntegrable 1 2)

/-- Dogovor o mejah.
trditev: UNI-ULFKKT-MAT/doloceni-integral#dogovor
besedilo: »**dogovor:** $\int_a^a f\, dx = 0$ in $\int_b^a f\, dx = -\int_a^b f\, dx$,« -/
theorem dogovor (f : ℝ → ℝ) (a b : ℝ) : ∫ x in a..a, f x = 0 ∧ ∫ x in b..a, f x = -∫ x in a..b, f x :=
  ⟨intervalIntegral.integral_same, intervalIntegral.integral_symm a b⟩

/-- Monotonost (a ≤ b).
trditev: UNI-ULFKKT-MAT/doloceni-integral#monotonost
besedilo: »**monotonost:** če je $f \le g$ na $[a, b]$, je $\int_a^b f\, dx \le \int_a^b g\, dx$,« -/
theorem monotonost {f g : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : IntervalIntegrable f volume a b)
    (hg : IntervalIntegrable g volume a b) (h : ∀ x ∈ Icc a b, f x ≤ g x) : ∫ x in a..b, f x ≤ ∫ x in a..b, g x :=
  intervalIntegral.integral_mono_on hab hf hg h

example := monotonost zero_le_one (continuous_cos.intervalIntegrable 0 1) (continuous_const.intervalIntegrable 0 1)
  (fun x _ => cos_le_one x)

/-- pomozno -/
theorem ocena_p {f : ℝ → ℝ} {a b m M : ℝ} (hab : a ≤ b) (hf : IntervalIntegrable f volume a b)
    (h : ∀ x ∈ Icc a b, m ≤ f x ∧ f x ≤ M) : m * (b - a) ≤ ∫ x in a..b, f x ∧ ∫ x in a..b, f x ≤ M * (b - a) := by
  have c : ∀ k : ℝ, ∫ _x in a..b, k = k * (b - a) := fun k => by
    rw [intervalIntegral.integral_const, smul_eq_mul, mul_comm]
  exact ⟨(c m).symm.le.trans (monotonost hab intervalIntegrable_const hf fun x hx => (h x hx).1),
    (monotonost hab hf intervalIntegrable_const fun x hx => (h x hx).2).trans (c M).le⟩

/-- Ocena integrala z mejama m in M, iz monotonosti na konstantah.
trditev: UNI-ULFKKT-MAT/doloceni-integral#ocena
besedilo: »**ocena:** če je $m \le f(x) \le M$ na $[a, b]$, je $m(b - a) \le \int_a^b f\, dx \le M(b - a)$ (monotonost, uporabljena na konstantah $m$ in $M$),« -/
theorem ocena {f : ℝ → ℝ} {a b m M : ℝ} (hab : a ≤ b) (hf : IntervalIntegrable f volume a b)
    (h : ∀ x ∈ Icc a b, m ≤ f x ∧ f x ≤ M) : m * (b - a) ≤ ∫ x in a..b, f x ∧ ∫ x in a..b, f x ≤ M * (b - a) :=
  ocena_p hab hf h

example := ocena zero_le_one (continuous_cos.intervalIntegrable 0 1) (fun x _ => ⟨neg_one_le_cos x, cos_le_one x⟩)

/-- Pri strogo naraščajoči f je leva Riemannova vsota strogo manjša od integrala.
pomozno -/
theorem leva_strogo {f : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hf : StrictMonoOn f (Icc a b)) {n : ℕ} {x : ℕ → ℝ} (h0 : x 0 = a) (hn : x n = b)
    (hx : ∀ i < n, x i < x (i + 1)) : ∑ i ∈ Finset.range n, f (x i) * (x (i + 1) - x i) < ∫ t in a..b, f t := by
  have v := delitev_v h0 hn hx
  have sub (i : ℕ) (hi : i < n) : Icc (x i) (x (i + 1)) ⊆ Icc a b := Icc_subset_Icc (v i hi.le).1 (v (i + 1) hi).2
  have int (i : ℕ) (hi : i < n) : IntervalIntegrable f volume (x i) (x (i + 1)) :=
    MonotoneOn.intervalIntegrable (by rw [uIcc_of_le (hx i hi).le]; exact hf.monotoneOn.mono (sub i hi))
  have n0 : n ≠ 0 := by rintro rfl; exact hab.ne (h0.symm.trans hn)
  rw [← h0, ← hn, ← intervalIntegral.sum_integral_adjacent_intervals int]
  refine Finset.sum_lt_sum_of_nonempty (Finset.nonempty_range_iff.2 n0) fun i hi => ?_
  have hi := Finset.mem_range.1 hi
  have p : 0 < ∫ t in x i..x (i + 1), (f t - f (x i)) :=
    intervalIntegral.intervalIntegral_pos_of_pos_on ((int i hi).sub intervalIntegrable_const)
      (fun t ht => sub_pos.2 (hf (sub i hi (left_mem_Icc.2 (hx i hi).le)) (sub i hi (Ioo_subset_Icc_self ht)) ht.1)) (hx i hi)
  rw [intervalIntegral.integral_sub (int i hi) intervalIntegrable_const, intervalIntegral.integral_const, smul_eq_mul] at p
  linarith

/-- Za naraščajočo f je na vsakem podintervalu najmanjša vrednost v levem krajišču, zato je leva Riemannova vsota ≤ ∫ f (desna pa ≥ ∫ f), za vsako delitev.
Za strogo naraščajočo f je leva vsota strogo manjša; pri konstantni f velja enakost.
trditev: UNI-ULFKKT-MAT/doloceni-integral#leva-desna
besedilo: »Manjša. Naraščajoča funkcija ima na vsakem podintervalu najmanjšo vrednost v levem krajišču, zato vsak pravokotnik leži pod grafom.« -/
theorem leva_desna {f : ℝ → ℝ} {a b : ℝ} (hf : MonotoneOn f (Icc a b)) {n : ℕ} {x : ℕ → ℝ} (h0 : x 0 = a) (hn : x n = b)
    (hx : ∀ i < n, x i < x (i + 1)) :
    (∀ i < n, ∀ t ∈ Icc (x i) (x (i + 1)), f (x i) ≤ f t) ∧
      ∑ i ∈ Finset.range n, f (x i) * (x (i + 1) - x i) ≤ ∫ t in a..b, f t ∧
      ∫ t in a..b, f t ≤ ∑ i ∈ Finset.range n, f (x (i + 1)) * (x (i + 1) - x i) ∧
      (a < b → StrictMonoOn f (Icc a b) → ∑ i ∈ Finset.range n, f (x i) * (x (i + 1) - x i) < ∫ t in a..b, f t) := by
  have str := fun hab hs => leva_strogo (f := f) hab hs h0 hn hx
  have v := delitev_v h0 hn hx
  have sub (i : ℕ) (hi : i < n) : Icc (x i) (x (i + 1)) ⊆ Icc a b := Icc_subset_Icc (v i hi.le).1 (v (i + 1) hi).2
  have int (i : ℕ) (hi : i < n) : IntervalIntegrable f volume (x i) (x (i + 1)) :=
    MonotoneOn.intervalIntegrable (by rw [uIcc_of_le (hx i hi).le]; exact hf.mono (sub i hi))
  have e : ∫ t in a..b, f t = ∑ i ∈ Finset.range n, ∫ t in x i..x (i + 1), f t := by
    rw [intervalIntegral.sum_integral_adjacent_intervals int, h0, hn]
  have oc (i : ℕ) (hi : i < n) := ocena_p (m := f (x i)) (M := f (x (i + 1))) (hx i hi).le (int i hi) fun t ht =>
    ⟨hf (sub i hi (left_mem_Icc.mpr (hx i hi).le)) (sub i hi ht) ht.1, hf (sub i hi ht) (sub i hi (right_mem_Icc.mpr (hx i hi).le)) ht.2⟩
  refine ⟨?_, ?_, ?_, str⟩ <;> try rw [e]
  exacts [fun i hi t ht => hf (sub i hi (left_mem_Icc.mpr (hx i hi).le)) (sub i hi ht) ht.1, Finset.sum_le_sum fun i hi => (oc i (Finset.mem_range.mp hi)).1, Finset.sum_le_sum fun i hi => (oc i (Finset.mem_range.mp hi)).2]

example := leva_desna (f := exp) (a := 0) (b := 1) (n := 4) (x := fun i => (i : ℝ) / 4) (Real.exp_monotone.monotoneOn _)
  (by simp) (by norm_num) (fun i _ => by push_cast; linarith)

/-- Linearnost neposredno za Riemannov integral iz definicije: če sta f in g integrabilni z integraloma I in J, je αf + βg integrabilna z integralom αI + βJ.
trditev: UNI-ULFKKT-MAT/doloceni-integral#linearnost-riemann
besedilo: »**linearnost:** $\int_a^b (\alpha f + \beta g)\, dx = \alpha \int_a^b f\, dx + \beta \int_a^b g\, dx$,« -/
theorem rint_linearnost {f g : ℝ → ℝ} {a b I J : ℝ} (hf : RInt f a b I) (hg : RInt g a b J) :
    ∀ α β : ℝ, RInt (fun x => α * f x + β * g x) a b (α * I + β * J) := by
  intro α β ε hε
  have hK : 0 < |α| + |β| + 1 := by positivity
  obtain ⟨d1, h1, H1⟩ := hf (ε / (|α| + |β| + 1)) (by positivity)
  obtain ⟨d2, h2, H2⟩ := hg (ε / (|α| + |β| + 1)) (by positivity)
  refine ⟨min d1 d2, lt_min h1 h2, fun n x ξ h0 hn hx hd hξ => ?_⟩
  have a1 := H1 n x ξ h0 hn hx (fun i hi => (hd i hi).trans_le (min_le_left _ _)) hξ
  have a2 := H2 n x ξ h0 hn hx (fun i hi => (hd i hi).trans_le (min_le_right _ _)) hξ
  have e : ∑ i ∈ Finset.range n, (α * f (ξ i) + β * g (ξ i)) * (x (i + 1) - x i) - (α * I + β * J) =
      α * (∑ i ∈ Finset.range n, f (ξ i) * (x (i + 1) - x i) - I) + β * (∑ i ∈ Finset.range n, g (ξ i) * (x (i + 1) - x i) - J) := by
    rw [mul_sub, mul_sub, Finset.mul_sum, Finset.mul_sum, sub_add_sub_comm, ← Finset.sum_add_distrib]
    congr 1; exact Finset.sum_congr rfl fun i _ => by ring
  rw [e]
  calc _ ≤ |α| * |_| + |β| * |_| := by rw [← abs_mul, ← abs_mul]; exact abs_add_le _ _
    _ ≤ |α| * (ε / (|α| + |β| + 1)) + |β| * (ε / (|α| + |β| + 1)) := by gcongr
    _ < (|α| + |β| + 1) * (ε / (|α| + |β| + 1)) := by nlinarith [div_pos hε hK]
    _ = ε := by field_simp

example := rint_linearnost (riemann_zv zero_le_one continuous_cos.continuousOn)
  (riemann_zv zero_le_one continuous_sin.continuousOn) 2 3

/-- Monotonost neposredno za Riemannov integral iz definicije.
trditev: UNI-ULFKKT-MAT/doloceni-integral#monotonost-riemann
besedilo: »**monotonost:** če je $f \le g$ na $[a, b]$, je $\int_a^b f\, dx \le \int_a^b g\, dx$,« -/
theorem rint_monotonost {f g : ℝ → ℝ} {a b I J : ℝ} (hab : a < b) (hf : RInt f a b I) (hg : RInt g a b J)
    (h : ∀ x ∈ Icc a b, f x ≤ g x) : I ≤ J := by
  refine le_of_forall_pos_lt_add fun ε hε => ?_
  obtain ⟨d1, h1, H1⟩ := hf (ε / 2) (by positivity)
  obtain ⟨d2, h2, H2⟩ := hg (ε / 2) (by positivity)
  obtain ⟨n, x, h0, hn, hx, hd, -⟩ := fina_delitev hab (lt_min h1 h2)
  have L (i : ℕ) (hi : i < n) : x i ∈ Icc (x i) (x (i + 1)) := left_mem_Icc.mpr (hx i hi).le
  have a1 := abs_lt.mp (H1 n x x h0 hn hx (fun i hi => (hd i hi).trans_le (min_le_left _ _)) L)
  have a2 := abs_lt.mp (H2 n x x h0 hn hx (fun i hi => (hd i hi).trans_le (min_le_right _ _)) L)
  have s : ∑ i ∈ Finset.range n, f (x i) * (x (i + 1) - x i) ≤ ∑ i ∈ Finset.range n, g (x i) * (x (i + 1) - x i) :=
    Finset.sum_le_sum fun i hi => mul_le_mul_of_nonneg_right (h _ (delitev_v h0 hn hx i (Finset.mem_range.mp hi).le))
      (sub_nonneg.mpr (hx i (Finset.mem_range.mp hi)).le)
  linarith [a1.1, a2.2]

example := rint_monotonost one_pos (riemann_zv zero_le_one continuous_cos.continuousOn)
  (riemann_zv zero_le_one (continuous_const (y := (1 : ℝ))).continuousOn) (fun x _ => cos_le_one x)

/-- Absolutna vrednost integrala; −|f| ≤ f ≤ |f| (a ≤ b).
trditev: UNI-ULFKKT-MAT/doloceni-integral#absolutna-vrednost
besedilo: »**absolutna vrednost:** $\left|\int_a^b f\, dx\right| \le \int_a^b |f|\, dx$ (iz $-|f| \le f \le |f|$).« -/
theorem absolutna_vrednost {f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) :
    |∫ x in a..b, f x| ≤ ∫ x in a..b, |f x| ∧ ∀ x, -|f x| ≤ f x ∧ f x ≤ |f x| :=
  ⟨intervalIntegral.abs_integral_le_integral_abs hab, fun _ => ⟨neg_abs_le _, le_abs_self _⟩⟩

example := absolutna_vrednost (f := sin) (a := 0) (b := 1) zero_le_one

/-- Simetrija: liha f ima integral 0, soda dvojni integral na [0, a]; vmesni korak x = −t; ∫₋₂² x⁵ cos x dx = 0.
trditev: UNI-ULFKKT-MAT/doloceni-integral#simetrija
besedilo: »**Simetrija.** Naj bo $f$ integrabilna na $[-a, a]$. Če je $f$ liha, je $\int_{-a}^{a} f(x)\, dx = 0$, ker se ploščini levo in desno od osi $y$ izničita (s substitucijo $x = -t$ je $\int_{-a}^0 f\,dx = \int_0^a f(-t)\,dt = -\int_0^a f\,dt$). Če je $f$ soda, je $\int_{-a}^{a} f(x)\, dx = 2\int_0^a f(x)\, dx$. To pogosto prihrani računanje: $\int_{-2}^{2} x^5 \cos x\, dx = 0$ brez iskanja primitivne funkcije.« -/
theorem simetrija {f : ℝ → ℝ} {a : ℝ} (ha : 0 ≤ a) (hf : IntervalIntegrable f volume (-a) a) :
    ((∀ x, f (-x) = -f x) → ∫ x in (-a)..a, f x = 0 ∧
      ∫ x in (-a)..0, f x = ∫ t in (0 : ℝ)..a, f (-t) ∧ ∫ t in (0 : ℝ)..a, f (-t) = -∫ t in (0 : ℝ)..a, f t) ∧
    ((∀ x, f (-x) = f x) → ∫ x in (-a)..a, f x = 2 * ∫ x in (0 : ℝ)..a, f x) ∧
    ∫ x in (-2 : ℝ)..2, x ^ 5 * cos x = 0 := by
  have key : ∀ (g : ℝ → ℝ) (c : ℝ), ∫ x in (-c)..0, g x = ∫ t in (0 : ℝ)..c, g (-t) := fun g c => by
    rw [intervalIntegral.integral_comp_neg, neg_zero]
  have hodd : ∀ (g : ℝ → ℝ) (c : ℝ), 0 ≤ c → IntervalIntegrable g volume (-c) c → (∀ x, g (-x) = -g x) →
      ∫ t in (0 : ℝ)..c, g (-t) = -(∫ t in (0 : ℝ)..c, g t) ∧ ∫ x in (-c)..c, g x = 0 := by
    intro g c hc hg h
    have h1 : ∫ t in (0 : ℝ)..c, g (-t) = -∫ t in (0 : ℝ)..c, g t := by
      simp only [h, intervalIntegral.integral_neg]
    refine ⟨h1, ?_⟩
    rw [aditivnost (c := 0) (hg.mono_set (by rw [uIcc_of_le (by linarith), uIcc_of_le (by linarith)]
                                             exact Icc_subset_Icc le_rfl hc))
      (hg.mono_set (by rw [uIcc_of_le hc, uIcc_of_le (by linarith)]
                       exact Icc_subset_Icc (by linarith) le_rfl)), key, h1]
    ring
  refine ⟨fun h => ⟨(hodd f a ha hf h).2, key f a, (hodd f a ha hf h).1⟩, fun h => ?_, ?_⟩
  · rw [aditivnost (c := 0) (hf.mono_set (by rw [uIcc_of_le (by linarith), uIcc_of_le (by linarith)]
                                             exact Icc_subset_Icc le_rfl ha))
      (hf.mono_set (by rw [uIcc_of_le ha, uIcc_of_le (by linarith)]
                       exact Icc_subset_Icc (by linarith) le_rfl)), key]
    simp only [h]
    ring
  · exact (hodd (fun x => x ^ 5 * cos x) 2 (by norm_num) ((by fun_prop : Continuous fun x : ℝ => x ^ 5 * cos x).intervalIntegrable _ _)
      (fun x => by simp only [cos_neg]; ring)).2

example := (simetrija (f := sin) (a := 1) zero_le_one (continuous_sin.intervalIntegrable _ _)).1 sin_neg
example := (simetrija (f := cos) (a := 1) zero_le_one (continuous_cos.intervalIntegrable _ _)).2.1 cos_neg

/-- Ocena: e⁻¹ ≤ e^(−x²) ≤ 1 na [0, 1], zato 0,367 < ∫₀¹ e^(−x²) dx ≤ 1.
trditev: UNI-ULFKKT-MAT/doloceni-integral#ocena-gaussa
besedilo: »Na primer za $f(x) = e^{-x^2}$ na $[0, 1]$ je $e^{-1} \le f(x) \le 1$, zato je $0{,}367 < \int_0^1 e^{-x^2}\, dx \le 1$.« -/
theorem ocena_gaussa : (∀ x ∈ Icc (0 : ℝ) 1, exp (-1) ≤ exp (-x ^ 2) ∧ exp (-x ^ 2) ≤ 1) ∧
    0.367 < ∫ x in (0 : ℝ)..1, exp (-x ^ 2) ∧ ∫ x in (0 : ℝ)..1, exp (-x ^ 2) ≤ 1 := by
  have h : ∀ x ∈ Icc (0 : ℝ) 1, exp (-1) ≤ exp (-x ^ 2) ∧ exp (-x ^ 2) ≤ 1 := by
    intro x hx
    refine ⟨Real.exp_le_exp.mpr ?_, Real.exp_le_one_iff.mpr ?_⟩ <;> nlinarith [hx.1, hx.2]
  have o := ocena_p zero_le_one ((by fun_prop : Continuous fun x : ℝ => exp (-x ^ 2)).intervalIntegrable 0 1) h
  have e : (0.367 : ℝ) < exp (-1) := by linarith [Real.exp_neg_one_gt_d9]
  exact ⟨h, by linarith [o.1], by linarith [o.2]⟩

example := ocena_gaussa.1 0 (by simp)

/-- Izrek o povprečni vrednosti z dokazom iz lekcije.
pomozno -/
theorem povp {f : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hf : ContinuousOn f (Icc a b)) :
    ∃ m M, (∃ p ∈ Icc a b, f p = m) ∧ (∃ q ∈ Icc a b, f q = M) ∧ (∀ x ∈ Icc a b, m ≤ f x ∧ f x ≤ M) ∧
      m ≤ 1 / (b - a) * (∫ x in a..b, f x) ∧ 1 / (b - a) * (∫ x in a..b, f x) ≤ M ∧
      ∃ ξ ∈ Icc a b, f ξ = 1 / (b - a) * ∫ x in a..b, f x := by
  have hne : (Icc a b).Nonempty := ⟨a, le_rfl, hab.le⟩
  obtain ⟨p, hp, hpm⟩ := isCompact_Icc.exists_isMinOn hne hf
  obtain ⟨q, hq, hqm⟩ := isCompact_Icc.exists_isMaxOn hne hf
  have hb : ∀ x ∈ Icc a b, f p ≤ f x ∧ f x ≤ f q := fun x hx => ⟨hpm hx, hqm hx⟩
  have o := ocena_p hab.le (hf.mono (by rw [uIcc_of_le hab.le])).intervalIntegrable hb
  have hba : 0 < b - a := sub_pos.mpr hab
  have o1 : f p ≤ 1 / (b - a) * ∫ x in a..b, f x := by
    rw [one_div, inv_mul_eq_div, le_div_iff₀ hba]; exact o.1
  have o2 : 1 / (b - a) * (∫ x in a..b, f x) ≤ f q := by
    rw [one_div, inv_mul_eq_div, div_le_iff₀ hba]; exact o.2
  obtain ⟨ξ, hξ, he⟩ := isPreconnected_Icc.intermediate_value hp hq hf ⟨o1, o2⟩
  exact ⟨f p, f q, ⟨p, hp, rfl⟩, ⟨q, hq, rfl⟩, hb, o1, o2, ξ, hξ, he⟩

/-- pomozno -/
theorem povp' {f : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hf : ContinuousOn f (Icc a b)) :
    ∃ ξ ∈ Icc a b, ∫ x in a..b, f x = f ξ * (b - a) := by
  obtain ⟨-, -, -, -, -, -, -, ξ, hξ, he⟩ := povp hab hf
  refine ⟨ξ, hξ, ?_⟩
  have : b - a ≠ 0 := (sub_pos.mpr hab).ne'
  rw [he]; field_simp

/-- Izrek o povprečni vrednosti (f zvezna na [a, b], a < b).
trditev: UNI-ULFKKT-MAT/doloceni-integral#povprecna-vrednost
besedilo: »$$\int_a^b f(x)\, dx = f(\xi)(b - a).$$« -/
theorem povprecna_vrednost {f : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hf : ContinuousOn f (Icc a b)) :
    ∃ ξ ∈ Icc a b, ∫ x in a..b, f x = f ξ * (b - a) := povp' hab hf

example := povprecna_vrednost (f := cos) (a := 0) (b := 1) zero_lt_one continuous_cos.continuousOn

/-- Pravokotnik z višino f̄ in širino b − a ima ploščino ∫ₐᵇ f; f̄ je edina taka višina.
trditev: UNI-ULFKKT-MAT/doloceni-integral#pravokotnik-povprecje
besedilo: »Pravokotnik z višino $\bar f$ ima enako ploščino kot lik pod grafom.« -/
theorem pravokotnik_povprecje (f : ℝ → ℝ) {a b : ℝ} (hab : a < b) (h : ℝ) :
    h * (b - a) = ∫ x in a..b, f x ↔ h = 1 / (b - a) * ∫ x in a..b, f x := by
  have : b - a ≠ 0 := (sub_pos.mpr hab).ne'
  constructor
  · intro e; rw [← e]; field_simp
  · rintro rfl; field_simp

example := pravokotnik_povprecje cos (a := 0) (b := 1) zero_lt_one 2

/-- Stopnica 0 na [0, 1), 1 na [1, 2]. -/
noncomputable def stopnica (x : ℝ) : ℝ := if x < 1 then 0 else 1

/-- Dokaz (najmanjša in največja vrednost, ocena, vmesna vrednost) in protiprimer stopnice brez zveznosti.
trditev: UNI-ULFKKT-MAT/doloceni-integral#povprecna-vrednost-dokaz
besedilo: »*Dokaz.* Zvezna funkcija na $[a, b]$ zavzame najmanjšo vrednost $m$ in največjo $M$. Po oceni je $m \le \bar f \le M$, po izreku o vmesnih vrednostih pa obstaja $\xi \in [a, b]$ z $f(\xi) = \bar f$. Brez zveznosti izrek ne velja: za $f = 0$ na $[0, 1)$ in $f = 1$ na $[1, 2]$ je $\bar f = \frac{1}{2}$, vrednosti $\frac12$ pa $f$ ne zavzame.« -/
theorem povprecna_vrednost_dokaz : (∀ (f : ℝ → ℝ) (a b : ℝ), a < b → ContinuousOn f (Icc a b) →
    ∃ m M, (∃ p ∈ Icc a b, f p = m) ∧ (∃ q ∈ Icc a b, f q = M) ∧ (∀ x ∈ Icc a b, m ≤ f x ∧ f x ≤ M) ∧
      m ≤ 1 / (b - a) * (∫ x in a..b, f x) ∧ 1 / (b - a) * (∫ x in a..b, f x) ≤ M ∧
      ∃ ξ ∈ Icc a b, f ξ = 1 / (b - a) * ∫ x in a..b, f x) ∧
    (1 : ℝ) / (2 - 0) * (∫ x in (0 : ℝ)..2, stopnica x) = 1 / 2 ∧ ∀ x, stopnica x ≠ 1 / 2 := by
  refine ⟨fun f a b hab hf => povp hab hf, ?_, fun x => by unfold stopnica; split_ifs <;> norm_num⟩
  have h1 : ∫ x in (0 : ℝ)..1, stopnica x = ∫ _x in (0 : ℝ)..1, (0 : ℝ) := by
    refine intervalIntegral.integral_congr_ae ?_
    filter_upwards [compl_mem_ae_iff.mpr (measure_singleton (1 : ℝ))] with x hx hx'
    rw [uIoc_of_le zero_le_one] at hx'
    exact ite_eq_left (lt_of_le_of_ne hx'.2 hx)
  have h2 : ∫ x in (1 : ℝ)..2, stopnica x = ∫ _x in (1 : ℝ)..2, (1 : ℝ) := by
    refine intervalIntegral.integral_congr fun x hx => ?_
    rw [uIcc_of_le (by norm_num)] at hx
    exact ite_eq_right (not_lt.mpr hx.1)
  have hm : Measurable stopnica := Measurable.ite measurableSet_Iio measurable_const measurable_const
  have hi : ∀ a b : ℝ, IntervalIntegrable stopnica volume a b := fun a b =>
    (intervalIntegrable_const (c := (1 : ℝ))).mono_fun hm.aestronglyMeasurable
      (Eventually.of_forall fun x => by simp only [stopnica]; split_ifs <;> simp)
  rw [aditivnost (hi 0 1) (hi 1 2), h1, h2]
  norm_num

example := povprecna_vrednost_dokaz.1 cos 0 1 zero_lt_one continuous_cos.continuousOn

/-- Osnovni izrek analize na [a, b].
pomozno -/
theorem oia {f : ℝ → ℝ} {a b : ℝ} (hf : ContinuousOn f (Icc a b)) {x : ℝ} (hx : x ∈ Icc a b) :
    HasDerivWithinAt (fun x => ∫ t in a..x, f t) (f x) (Icc a b) x := by
  have : Fact (x ∈ Icc a b) := ⟨hx⟩
  exact intervalIntegral.integral_hasDerivWithinAt_right (s := Icc a b) (t := Icc a b)
    ((hf.mono (by rw [uIcc_of_le hx.1]; exact Icc_subset_Icc le_rfl hx.2)).intervalIntegrable)
    (hf.stronglyMeasurableAtFilter_nhdsWithin measurableSet_Icc x) (hf x hx)

/-- Osnovni izrek analize: F(x) = ∫ₐˣ f je na [a, b] odvedljiva (v krajiščih enostransko) in F' = f.
trditev: UNI-ULFKKT-MAT/doloceni-integral#osnovni-izrek
besedilo: »je odvedljiva na $[a, b]$ (v krajiščih enostransko) in velja $F'(x) = f(x)$.« -/
theorem osnovni_izrek {f : ℝ → ℝ} {a b : ℝ} (hf : ContinuousOn f (Icc a b)) :
    ∀ x ∈ Icc a b, HasDerivWithinAt (fun x => ∫ t in a..x, f t) (f x) (Icc a b) x := fun _ hx => oia hf hx

example := osnovni_izrek (f := cos) (a := 0) (b := 1) continuous_cos.continuousOn 0 (by simp)

/-- Diferenčni količnik je vrednost f v vmesni točki.
pomozno -/
theorem kolicnik {f : ℝ → ℝ} {a b : ℝ} (hf : ContinuousOn f (Icc a b)) {x h : ℝ} (hh : h ≠ 0) (hx : x ∈ Icc a b)
    (hxh : x + h ∈ Icc a b) :
    ((∫ t in a..(x + h), f t) - ∫ t in a..x, f t) / h = 1 / h * ∫ t in x..(x + h), f t ∧
      ∃ ξ ∈ uIcc x (x + h), 1 / h * (∫ t in x..(x + h), f t) = f ξ := by
  have hi : ∀ y ∈ Icc a b, IntervalIntegrable f volume a y := fun y hy =>
    (hf.mono (by rw [uIcc_of_le hy.1]; exact Icc_subset_Icc le_rfl hy.2)).intervalIntegrable
  refine ⟨?_, ?_⟩
  · rw [← intervalIntegral.integral_interval_sub_left (hi _ hxh) (hi _ hx)]; ring
  · rcases lt_or_gt_of_ne hh with h0 | h0
    · obtain ⟨ξ, hξ, he⟩ := povp' (show x + h < x by linarith) (hf.mono (Icc_subset_Icc hxh.1 hx.2))
      refine ⟨ξ, by rw [uIcc_of_ge (by linarith)]; exact hξ, ?_⟩
      rw [intervalIntegral.integral_symm, he]; field_simp; ring
    · obtain ⟨ξ, hξ, he⟩ := povp' (show x < x + h by linarith) (hf.mono (Icc_subset_Icc hx.1 hxh.2))
      refine ⟨ξ, by rw [uIcc_of_le (by linarith)]; exact hξ, ?_⟩
      rw [he]; field_simp; ring

/-- Dokaz: diferenčni količnik je f(ξₕ) za neki ξₕ med x in x + h.
trditev: UNI-ULFKKT-MAT/doloceni-integral#osnovni-izrek-dokaz
besedilo: »$$\frac{F(x + h) - F(x)}{h} = \frac{1}{h} \int_x^{x+h} f(t)\, dt = f(\xi_h)$$« -/
theorem osnovni_izrek_dokaz {f : ℝ → ℝ} {a b : ℝ} (hf : ContinuousOn f (Icc a b)) {x h : ℝ} (hh : h ≠ 0)
    (hx : x ∈ Icc a b) (hxh : x + h ∈ Icc a b) :
    ((∫ t in a..(x + h), f t) - ∫ t in a..x, f t) / h = 1 / h * ∫ t in x..(x + h), f t ∧
      ∃ ξ ∈ uIcc x (x + h), 1 / h * (∫ t in x..(x + h), f t) = f ξ := kolicnik hf hh hx hxh

example := osnovni_izrek_dokaz (f := cos) (a := 0) (b := 1) continuous_cos.continuousOn (x := 0) (h := 1) one_ne_zero
  (by simp) (by simp)

/-- pomozno -/
theorem xi_limita {f : ℝ → ℝ} {a b x : ℝ} (hf : ContinuousOn f (Icc a b)) (hx : x ∈ Icc a b) {ξ : ℝ → ℝ}
    (hξ : ∀ h, x + h ∈ Icc a b → ξ h ∈ uIcc x (x + h)) :
    Tendsto ξ (𝓝[{h | x + h ∈ Icc a b}] 0) (𝓝 x) ∧ Tendsto (fun h => f (ξ h)) (𝓝[{h | x + h ∈ Icc a b}] 0) (𝓝 (f x)) := by
  have hmem : ∀ᶠ h in 𝓝[{h | x + h ∈ Icc a b}] (0 : ℝ), x + h ∈ Icc a b := self_mem_nhdsWithin
  have h1 : Tendsto ξ (𝓝[{h | x + h ∈ Icc a b}] 0) (𝓝 x) := by
    rw [tendsto_iff_norm_sub_tendsto_zero]
    have h2 : Tendsto (fun h : ℝ => |h|) (𝓝[{h | x + h ∈ Icc a b}] 0) (𝓝 0) := by
      have : Tendsto (fun h : ℝ => |h|) (𝓝 0) (𝓝 |0|) := continuous_abs.tendsto 0
      rw [abs_zero] at this
      exact this.mono_left nhdsWithin_le_nhds
    refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ?_ h2
    filter_upwards [hmem] with h hh
    have := abs_sub_left_of_mem_uIcc (hξ h hh)
    rwa [add_sub_cancel_left] at this
  refine ⟨h1, (hf x hx).tendsto.comp (tendsto_nhdsWithin_iff.mpr ⟨h1, ?_⟩)⟩
  filter_upwards [hmem] with h hh
  exact ordConnected_Icc.uIcc_subset hx hh (hξ h hh)

/-- Dokaz, sklep: ko gre h → 0, gre ξₕ → x in f(ξₕ) → f(x).
trditev: UNI-ULFKKT-MAT/doloceni-integral#osnovni-izrek-limita
besedilo: »za neki $\xi_h$ med $x$ in $x + h$. Ko gre $h \to 0$, gre $\xi_h \to x$, zaradi zveznosti pa $f(\xi_h) \to f(x)$.« -/
theorem osnovni_izrek_limita {f : ℝ → ℝ} {a b x : ℝ} (hf : ContinuousOn f (Icc a b)) (hx : x ∈ Icc a b) {ξ : ℝ → ℝ}
    (hξ : ∀ h, x + h ∈ Icc a b → ξ h ∈ uIcc x (x + h)) :
    Tendsto ξ (𝓝[{h | x + h ∈ Icc a b}] 0) (𝓝 x) ∧
      Tendsto (fun h => f (ξ h)) (𝓝[{h | x + h ∈ Icc a b}] 0) (𝓝 (f x)) := xi_limita hf hx hξ

example := osnovni_izrek_limita (f := cos) (a := 0) (b := 1) (x := 0) continuous_cos.continuousOn (by simp)
  (ξ := fun h => 0 + h) (fun _ _ => right_mem_uIcc)

/-- pomozno -/
theorem oiaR {f : ℝ → ℝ} (hf : Continuous f) (a x : ℝ) : HasDerivAt (fun x => ∫ t in a..x, f t) (f x) x :=
  intervalIntegral.integral_hasDerivAt_right (hf.intervalIntegrable a x) hf.aestronglyMeasurable.stronglyMeasurableAtFilter
    hf.continuousAt

/-- Zgornja meja u(x): odvod je f(u(x)) u'(x) (f zvezna na ℝ, u odvedljiva).
trditev: UNI-ULFKKT-MAT/doloceni-integral#zgornja-meja-u
besedilo: »Če je zgornja meja odvedljiva funkcija $u(x)$, po verižnem pravilu velja $\frac{d}{dx}\int_a^{u(x)} f(t)\,dt = f(u(x))\,u'(x)$.« -/
theorem zgornja_meja_u {f u : ℝ → ℝ} {u' a x : ℝ} (hf : Continuous f) (hu : HasDerivAt u u' x) :
    HasDerivAt (fun x => ∫ t in a..u x, f t) (f (u x) * u') x := (oiaR hf a (u x)).comp x hu

example := zgornja_meja_u (a := 0) (x := 1) continuous_cos (hasDerivAt_sin 1)

/-- F(a) = 0; če je f > 0, F(x) = ∫ₐˣ f strogo narašča, F' = f > 0 (f zvezna na ℝ).
trditev: UNI-ULFKKT-MAT/doloceni-integral#premisli-f-narasca
besedilo: »$F(a) = \int_a^a f(t)\, dt = 0$. Ko zgornjo mejo premakneš v desno, dodaš pozitivno ploščino, zato $F$ narašča; enako pove $F' = f > 0$.« -/
theorem premisli_f_narasca {f : ℝ → ℝ} (hf : Continuous f) (a : ℝ) : ∫ t in a..a, f t = 0 ∧
    ((∀ x, 0 < f x) → (∀ x y, x < y → ∫ t in a..x, f t < ∫ t in a..y, f t) ∧
      ∀ x, deriv (fun x => ∫ t in a..x, f t) x = f x ∧ 0 < f x) := by
  refine ⟨intervalIntegral.integral_same, fun h => ⟨fun x y hxy => ?_, fun x => ⟨(oiaR hf a x).deriv, h x⟩⟩⟩
  have h1 := intervalIntegral.integral_interval_sub_left (hf.intervalIntegrable (μ := volume) a y)
    (hf.intervalIntegrable a x)
  have h2 := intervalIntegral.intervalIntegral_pos_of_pos (hf.intervalIntegrable x y) h hxy
  linarith

example := (premisli_f_narasca Real.continuous_exp 0).2 Real.exp_pos

/-- Newton-Leibniz na [a, b].
pomozno -/
theorem nlab {f F : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b))
    (hF : ∀ x ∈ Icc a b, HasDerivWithinAt F (f x) (Icc a b) x) : ∫ x in a..b, f x = F b - F a :=
  intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le hab (fun x hx => (hF x hx).continuousWithinAt)
    (fun x hx => (hF x (Ioo_subset_Icc_self hx)).hasDerivAt (Icc_mem_nhds hx.1 hx.2))
    (hf.mono (by rw [uIcc_of_le hab])).intervalIntegrable

/-- Newton-Leibnizova formula za zvezno f in vsako primitivno funkcijo F na [a, b].
trditev: UNI-ULFKKT-MAT/doloceni-integral#newton-leibniz
besedilo: »$$\int_a^b f(x)\, dx = F(b) - F(a) = \Big[F(x)\Big]_a^b.$$« -/
theorem newton_leibniz {f F : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b))
    (hF : ∀ x ∈ Icc a b, HasDerivWithinAt F (f x) (Icc a b) x) : ∫ x in a..b, f x = F b - F a := nlab hab hf hF

example := newton_leibniz (f := cos) (F := sin) (a := 0) (b := 1) zero_le_one continuous_cos.continuousOn
  (fun x _ => (hasDerivAt_sin x).hasDerivWithinAt)

/-- Dokaz: Φ(x) = ∫ₐˣ f je primitivna, (F − Φ)' = 0, F − Φ je konstanta, zato F(b) − F(a) = Φ(b) − Φ(a) = ∫ₐᵇ f − 0.
trditev: UNI-ULFKKT-MAT/doloceni-integral#newton-leibniz-dokaz
besedilo: »*Dokaz.* Funkcija $\Phi(x) = \int_a^x f(t)\,dt$ je po osnovnem izreku primitivna funkcija $f$. Ker je $(F - \Phi)' = 0$, je $F - \Phi$ na intervalu konstanta (posledica Lagrangeovega izreka), zato je $F(b) - F(a) = \Phi(b) - \Phi(a) = \int_a^b f(t)\,dt - 0$.« -/
theorem newton_leibniz_dokaz {f F : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b))
    (hF : ∀ x ∈ Icc a b, HasDerivWithinAt F (f x) (Icc a b) x) :
    (∀ x ∈ Icc a b, HasDerivWithinAt (fun x => ∫ t in a..x, f t) (f x) (Icc a b) x ∧
      HasDerivWithinAt (fun x => F x - ∫ t in a..x, f t) 0 (Icc a b) x) ∧
    (∃ C, ∀ x ∈ Icc a b, F x - (∫ t in a..x, f t) = C) ∧
    F b - F a = (∫ t in a..b, f t) - ∫ t in a..a, f t ∧ (∫ t in a..a, f t) = 0 := by
  have ha : a ∈ Icc a b := ⟨le_rfl, hab⟩
  refine ⟨fun x hx => ⟨oia hf hx, ((hF x hx).fun_sub (oia hf hx)).congr_deriv (sub_self _)⟩, ⟨F a, fun x hx => ?_⟩, ?_,
    intervalIntegral.integral_same⟩
  · have hs : Icc a x ⊆ Icc a b := Icc_subset_Icc le_rfl hx.2
    rw [nlab hx.1 (hf.mono hs) fun y hy => (hF y (hs hy)).mono hs]; ring
  · rw [nlab hab hf hF, intervalIntegral.integral_same, sub_zero]

example := newton_leibniz_dokaz (f := cos) (F := sin) (a := 0) (b := 1) zero_le_one continuous_cos.continuousOn
  (fun x _ => (hasDerivAt_sin x).hasDerivWithinAt)

/-- pomozno -/
theorem dsq (x : ℝ) : HasDerivAt (fun x : ℝ => x ^ 2) (2 * x) x := by simpa using hasDerivAt_pow 2 x

/-- Substitucija z mejami (izrek).
pomozno -/
theorem subst_m {f g g' : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b)
    (hg : ∀ x ∈ Icc a b, HasDerivWithinAt g (g' x) (Icc a b) x) (hg' : ContinuousOn g' (Icc a b))
    (hf : ContinuousOn f (g '' Icc a b)) : ∫ x in a..b, f (g x) * g' x = ∫ t in g a..g b, f t := by
  rw [← uIcc_of_le hab] at hg' hf
  refine intervalIntegral.integral_comp_mul_deriv'' ?_ ?_ hg' hf
  · intro x hx; rw [uIcc_of_le hab] at hx ⊢; exact (hg x hx).continuousWithinAt
  · intro x hx
    rw [min_eq_left hab, max_eq_right hab] at hx
    exact ((hg x (Ioo_subset_Icc_self hx)).hasDerivAt (Icc_mem_nhds hx.1 hx.2)).hasDerivWithinAt

/-- Substitucija z mejami (g zvezno odvedljiva na [a, b], f zvezna na g([a, b])), obe strani sta F(g(b)) − F(g(a)); zgled ∫₀¹ 2x e^(x²) dx = e − 1 ≈ 1,718.
trditev: UNI-ULFKKT-MAT/doloceni-integral#substitucija
besedilo: »**Substitucija v določenem integralu.** Naj bo $g$ zvezno odvedljiva na $[a, b]$ in $f$ zvezna na $g([a, b])$. Če uvedemo $t = g(x)$, spremenimo tudi meje: $\int_a^b f(g(x)) g'(x)\, dx = \int_{g(a)}^{g(b)} f(t)\, dt$. (Če je $F' = f$, je $(F \circ g)' = f(g)\,g'$, zato sta obe strani enaki $F(g(b)) - F(g(a))$.) Tako se ni treba vračati k stari spremenljivki. Primer: pri $\int_0^1 2x e^{x^2}\, dx$ uvedemo $t = x^2$, $dt = 2x\, dx$; meji postaneta $t = 0$ in $t = 1$, zato je integral $\int_0^1 e^t\, dt = e - 1 \approx 1{,}718$.« -/
theorem substitucija {f g g' : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b)
    (hg : ∀ x ∈ Icc a b, HasDerivWithinAt g (g' x) (Icc a b) x) (hg' : ContinuousOn g' (Icc a b))
    (hf : ContinuousOn f (g '' Icc a b)) :
    ∫ x in a..b, f (g x) * g' x = ∫ t in g a..g b, f t ∧
    (∀ F : ℝ → ℝ, (∀ t ∈ g '' Icc a b, HasDerivWithinAt F (f t) (g '' Icc a b) t) →
      (∀ x ∈ Icc a b, HasDerivWithinAt (F ∘ g) (f (g x) * g' x) (Icc a b) x) ∧
      ∫ x in a..b, f (g x) * g' x = F (g b) - F (g a)) ∧
    ∫ x in (0 : ℝ)..1, 2 * x * exp (x ^ 2) = ∫ t in (0 : ℝ)..1, exp t ∧ ∫ t in (0 : ℝ)..1, exp t = exp 1 - 1 ∧
    |exp 1 - 1 - 1.718| < 0.0005 := by
  refine ⟨subst_m hab hg hg' hf, fun F hF => ?_, ?_, ?_, ?_⟩
  · have h : ∀ x ∈ Icc a b, HasDerivWithinAt (F ∘ g) (f (g x) * g' x) (Icc a b) x := fun x hx =>
      (hF (g x) (mem_image_of_mem g hx)).comp x (hg x hx) (mapsTo_image g _)
    exact ⟨h, nlab hab ((hf.comp (fun x hx => (hg x hx).continuousWithinAt) (mapsTo_image g _)).mul hg') h⟩
  · have := subst_m (f := exp) (g := fun x => x ^ 2) (g' := fun x => 2 * x) zero_le_one
      (fun x _ => (dsq x).hasDerivWithinAt) (by fun_prop) (by fun_prop)
    norm_num at this ⊢
    rw [← this]
    exact intervalIntegral.integral_congr fun x _ => mul_comm _ _
  · rw [integral_exp, Real.exp_zero]
  · have h1 := Real.exp_one_gt_d9
    have h2 := Real.exp_one_lt_d9
    rw [abs_lt]; constructor <;> linarith

example := substitucija (f := cos) (g := sin) (g' := cos) (a := 0) (b := 1) zero_le_one
  (fun x _ => (hasDerivAt_sin x).hasDerivWithinAt) continuous_cos.continuousOn continuous_cos.continuousOn
example := (substitucija (f := cos) (g := sin) (g' := cos) (a := 0) (b := 1) zero_le_one
  (fun x _ => (hasDerivAt_sin x).hasDerivWithinAt) continuous_cos.continuousOn continuous_cos.continuousOn).2.1 sin
  (fun t _ => (hasDerivAt_sin t).hasDerivWithinAt)

/-- Integracija po delih z mejami (u, v zvezno odvedljivi na [a, b]).
trditev: UNI-ULFKKT-MAT/doloceni-integral#po-delih
besedilo: »Za zvezno odvedljivi $u$ in $v$ velja tudi **integracija po delih** z mejami: $\int_a^b u v'\, dx = \Big[uv\Big]_a^b - \int_a^b u' v\, dx$.« -/
theorem po_delih {u v u' v' : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hu : ∀ x ∈ Icc a b, HasDerivWithinAt u (u' x) (Icc a b) x)
    (hv : ∀ x ∈ Icc a b, HasDerivWithinAt v (v' x) (Icc a b) x) (hu' : ContinuousOn u' (Icc a b))
    (hv' : ContinuousOn v' (Icc a b)) :
    ∫ x in a..b, u x * v' x = (u b * v b - u a * v a) - ∫ x in a..b, u' x * v x := by
  rw [← uIcc_of_le hab] at hu hv hu' hv'
  exact intervalIntegral.integral_mul_deriv_eq_deriv_mul_of_hasDerivWithinAt hu hv hu'.intervalIntegrable
    hv'.intervalIntegrable

example := po_delih (u := sin) (v := sin) (u' := cos) (v' := cos) (a := 0) (b := 1) zero_le_one
  (fun x _ => (hasDerivAt_sin x).hasDerivWithinAt) (fun x _ => (hasDerivAt_sin x).hasDerivWithinAt)
  continuous_cos.continuousOn continuous_cos.continuousOn

/-- pomozno -/
theorem ploscina_p {f g : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b)) (hg : ContinuousOn g (Icc a b))
    (h : ∀ x ∈ Icc a b, g x ≤ f x) :
    (volume.prod volume (regionBetween g f (Ioc a b))).toReal = ∫ x in a..b, (f x - g x) := by
  have hs : Ioc a b ⊆ Icc a b := Ioc_subset_Icc_self
  rw [volume_regionBetween_eq_integral (hg.integrableOn_Icc.mono_set hs) (hf.integrableOn_Icc.mono_set hs)
    measurableSet_Ioc fun x hx => h x (hs hx), intervalIntegral.integral_of_le hab]
  exact ENNReal.toReal_ofReal (setIntegral_nonneg measurableSet_Ioc fun x hx => sub_nonneg.mpr (h x (hs hx)))

/-- Ploščina (Lebesgueova mera) lika med grafoma f ≥ g na [a, b] je ∫ (f − g).
trditev: UNI-ULFKKT-MAT/doloceni-integral#ploscina-med-grafoma
besedilo: »$$S = \int_a^b \big(f(x) - g(x)\big)\, dx.$$« -/
theorem ploscina_med_grafoma {f g : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b))
    (hg : ContinuousOn g (Icc a b)) (h : ∀ x ∈ Icc a b, g x ≤ f x) :
    (volume.prod volume (regionBetween g f (Ioc a b))).toReal = ∫ x in a..b, (f x - g x) := ploscina_p hab hf hg h

example := ploscina_med_grafoma (f := fun _ => 1) (g := cos) (a := 0) (b := 1) zero_le_one continuousOn_const
  continuous_cos.continuousOn (fun x _ => cos_le_one x)

/-- pomozno -/
theorem absin : ∫ x in (0 : ℝ)..(2 * π), |sin x| = 4 := by
  have h1 : ∫ x in (0 : ℝ)..π, |sin x| = ∫ x in (0 : ℝ)..π, sin x :=
    intervalIntegral.integral_congr fun x hx => by
      rw [uIcc_of_le pi_pos.le] at hx
      exact abs_of_nonneg (sin_nonneg_of_mem_Icc hx)
  have h2 : ∫ x in π..(2 * π), |sin x| = ∫ x in π..(2 * π), -sin x :=
    intervalIntegral.integral_congr fun x hx => by
      rw [uIcc_of_le (by linarith [pi_pos])] at hx
      have := sin_nonneg_of_mem_Icc (x := x - π) ⟨by linarith [hx.1], by linarith [hx.2]⟩
      rw [sin_sub_pi] at this
      exact abs_of_nonpos (by linarith)
  rw [aditivnost (continuous_sin.abs.intervalIntegrable 0 π) (continuous_sin.abs.intervalIntegrable π (2 * π)), h1, h2,
    intervalIntegral.integral_neg, int_sin, int_sin]
  norm_num

/-- Ploščina med sinusoido in osjo na [0, 2π]: 2 + 2 = 4 = ∫ |sin|.
trditev: UNI-ULFKKT-MAT/doloceni-integral#ploscina-sinusa
besedilo: »Za ploščino lika med sinusoido in osjo $x$ na $[0, 2\pi]$ tako dobimo $\int_0^{\pi} \sin x\, dx - \int_{\pi}^{2\pi} \sin x\, dx = 2 + 2 = 4$.« -/
theorem ploscina_sinusa : (∫ x in (0 : ℝ)..π, sin x) - ∫ x in π..(2 * π), sin x = 2 + 2 ∧ (2 : ℝ) + 2 = 4 ∧
    ∫ x in (0 : ℝ)..(2 * π), |sin x| = 4 := by
  refine ⟨?_, by norm_num, absin⟩
  rw [int_sin, int_sin]; norm_num

/-- Prostornina vrtenine {(x, z) ∈ ℝ × ℂ : a < x ≤ b, |z| ≤ f(x)}.
pomozno -/
theorem vrtenina_p {f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : Continuous f) (h : ∀ x ∈ Icc a b, 0 ≤ f x) :
    (volume.prod volume {p : ℝ × ℂ | p.1 ∈ Ioc a b ∧ ‖p.2‖ ≤ f p.1}).toReal = π * ∫ x in a..b, f x ^ 2 := by
  have hm : MeasurableSet {p : ℝ × ℂ | p.1 ∈ Ioc a b ∧ ‖p.2‖ ≤ f p.1} :=
    (measurable_fst measurableSet_Ioc).inter
      (isClosed_le continuous_snd.norm (hf.comp continuous_fst)).measurableSet
  have hsl : ∀ x, volume (Prod.mk x ⁻¹' {p : ℝ × ℂ | p.1 ∈ Ioc a b ∧ ‖p.2‖ ≤ f p.1}) =
      (Ioc a b).indicator (fun x => ENNReal.ofReal (π * f x ^ 2)) x := by
    intro x
    by_cases hx : x ∈ Ioc a b
    · have e : Prod.mk x ⁻¹' {p : ℝ × ℂ | p.1 ∈ Ioc a b ∧ ‖p.2‖ ≤ f p.1} = Metric.closedBall 0 (f x) := by
        ext z; simp only [mem_preimage, mem_ofPred_eq, hx, true_and, mem_closedBall_zero_iff]
      rw [e, indicator_of_mem hx, Complex.volume_closedBall, mul_comm π,
        ENNReal.ofReal_mul (sq_nonneg _), ENNReal.ofReal_pow (h x (Ioc_subset_Icc_self hx))]
      congr 1
      rw [← NNReal.coe_real_pi, ENNReal.ofReal_coe_nnreal]
    · have e : Prod.mk x ⁻¹' {p : ℝ × ℂ | p.1 ∈ Ioc a b ∧ ‖p.2‖ ≤ f p.1} = ∅ := by
        ext z; simp only [mem_preimage, mem_ofPred_eq, hx, false_and, mem_empty_iff_false]
      rw [e, indicator_of_notMem hx, measure_empty]
  rw [Measure.prod_apply hm]
  simp only [hsl]
  rw [lintegral_indicator measurableSet_Ioc, ← ofReal_integral_eq_lintegral_ofReal, ENNReal.toReal_ofReal,
    integral_const_mul, intervalIntegral.integral_of_le hab]
  · exact setIntegral_nonneg measurableSet_Ioc fun x _ => by positivity
  · exact ((by fun_prop : Continuous fun x => π * f x ^ 2).integrableOn_Icc).mono_set Ioc_subset_Icc_self
  · exact Eventually.of_forall fun x => by positivity

/-- Prostornina vrtenine (Lebesgueova mera telesa {|z| ≤ f(x), a < x ≤ b} v ℝ × ℂ ≅ ℝ³) je π ∫ f², f ≥ 0 na [a, b], f zvezna.
trditev: UNI-ULFKKT-MAT/doloceni-integral#vrtenina
besedilo: »$$V = \pi \int_a^b f(x)^2\, dx.$$« -/
theorem vrtenina {f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : Continuous f) (h : ∀ x ∈ Icc a b, 0 ≤ f x) :
    (volume.prod volume {p : ℝ × ℂ | p.1 ∈ Ioc a b ∧ ‖p.2‖ ≤ f p.1}).toReal = π * ∫ x in a..b, f x ^ 2 :=
  vrtenina_p hab hf h

example := vrtenina (f := sqrt) (a := 0) (b := 4) (by norm_num) Real.continuous_sqrt (fun x _ => sqrt_nonneg x)

/-- Sprememba količine je integral hitrosti spreminjanja: ∫ Q' = Q(t₂) − Q(t₁).
trditev: UNI-ULFKKT-MAT/doloceni-integral#sprememba-kolicine
besedilo: »sprememba količine iz hitrosti spreminjanja $\Delta Q = \int Q'(t)\, dt$« -/
theorem sprememba_kolicine {Q Q' : ℝ → ℝ} {t₁ t₂ : ℝ} (h12 : t₁ ≤ t₂) (hc : ContinuousOn Q' (Icc t₁ t₂))
    (h : ∀ t ∈ Icc t₁ t₂, HasDerivWithinAt Q (Q' t) (Icc t₁ t₂) t) : Q t₂ - Q t₁ = ∫ t in t₁..t₂, Q' t :=
  (nlab h12 hc h).symm

example := sprememba_kolicine (Q := sin) (Q' := cos) (t₁ := 0) (t₂ := 1) zero_le_one continuous_cos.continuousOn
  (fun x _ => (hasDerivAt_sin x).hasDerivWithinAt)

/-! ## Rešeni primeri -/

/-- Newton-Leibniz in primitivna funkcija potence.
trditev: UNI-ULFKKT-MAT/doloceni-integral#formula-primer-1
besedilo: »Newton-Leibnizova formula: $\int_a^b f(x)\, dx = F(b) - F(a)$, kjer je $F' = f$. Za potence: $\int x^n\, dx = \frac{x^{n+1}}{n + 1}$.« -/
theorem formula_primer1 {f F : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b))
    (hF : ∀ x ∈ Icc a b, HasDerivWithinAt F (f x) (Icc a b) x) : ∫ x in a..b, f x = F b - F a ∧
      ∀ (n : ℕ) (x : ℝ), HasDerivAt (fun x : ℝ => x ^ (n + 1) / (n + 1)) (x ^ n) x := by
  refine ⟨nlab hab hf hF, fun n x => ?_⟩
  refine ((hasDerivAt_pow (n + 1) x).div_const ((n : ℝ) + 1)).congr_deriv ?_
  have : (n : ℝ) + 1 ≠ 0 := by positivity
  simp only [Nat.add_sub_cancel]; push_cast; field_simp

example := formula_primer1 (f := cos) (F := sin) (a := 0) (b := 1) zero_le_one continuous_cos.continuousOn
  (fun x _ => (hasDerivAt_sin x).hasDerivWithinAt)

/-- pomozno -/
theorem p1 (x : ℝ) : HasDerivAt (fun x : ℝ => x ^ 3 - x ^ 2) (3 * x ^ 2 - 2 * x) x :=
  ((hasDerivAt_pow 3 x).fun_sub (hasDerivAt_pow 2 x)).congr_deriv (by norm_num)

/-- Primer 1, korak 1.
trditev: UNI-ULFKKT-MAT/doloceni-integral#primer-1-primitivna
besedilo: »Primitivna funkcija: $F(x) = 3 \cdot \frac{x^3}{3} - 2 \cdot \frac{x^2}{2} = x^3 - x^2$.« -/
theorem primer1_primitivna (x : ℝ) : 3 * (x ^ 3 / 3) - 2 * (x ^ 2 / 2) = x ^ 3 - x ^ 2 ∧
    HasDerivAt (fun x : ℝ => x ^ 3 - x ^ 2) (3 * x ^ 2 - 2 * x) x := ⟨by ring, p1 x⟩

/-- Primer 1, korak 2.
trditev: UNI-ULFKKT-MAT/doloceni-integral#primer-1-preizkus
besedilo: »Preizkus z odvodom: $F'(x) = 3x^2 - 2x = f(x)$.« -/
theorem primer1_preizkus (x : ℝ) : deriv (fun x : ℝ => x ^ 3 - x ^ 2) x = 3 * x ^ 2 - 2 * x := (p1 x).deriv

/-- Primer 1, korak 3.
trditev: UNI-ULFKKT-MAT/doloceni-integral#primer-1-meji
besedilo: »Vstavimo zgornjo in spodnjo mejo: $F(3) = 27 - 9 = 18$ in $F(1) = 1 - 1 = 0$.« -/
theorem primer1_meji : (3 : ℝ) ^ 3 - 3 ^ 2 = 27 - 9 ∧ (27 : ℝ) - 9 = 18 ∧ (1 : ℝ) ^ 3 - 1 ^ 2 = 1 - 1 ∧ (1 : ℝ) - 1 = 0 := by
  norm_num

/-- Primer 1, korak 4.
trditev: UNI-ULFKKT-MAT/doloceni-integral#primer-1-integral
besedilo: »$\int_1^3 (3x^2 - 2x)\, dx = 18 - 0 = 18$.« -/
theorem primer1_integral : ∫ x in (1 : ℝ)..3, (3 * x ^ 2 - 2 * x) = 18 - 0 ∧ (18 : ℝ) - 0 = 18 := by
  rw [nl p1 (by fun_prop)]; norm_num

/-- Primer 1, odgovor: integral 18, f > 0 na [1, 3], ploščina lika pod grafom je 18.
trditev: UNI-ULFKKT-MAT/doloceni-integral#primer-1
besedilo: »Odgovor: integral je enak $18$. Ker je $f > 0$ na $[1, 3]$, je to tudi ploščina lika pod grafom.« -/
theorem primer1 : ∫ x in (1 : ℝ)..3, (3 * x ^ 2 - 2 * x) = 18 ∧ (∀ x ∈ Icc (1 : ℝ) 3, 0 < 3 * x ^ 2 - 2 * x) ∧
    (volume.prod volume (regionBetween (fun _ => 0) (fun x : ℝ => 3 * x ^ 2 - 2 * x) (Ioc 1 3))).toReal = 18 := by
  have h : ∀ x ∈ Icc (1 : ℝ) 3, 0 < 3 * x ^ 2 - 2 * x := fun x hx => by nlinarith [hx.1, hx.2]
  have e : ∫ x in (1 : ℝ)..3, (3 * x ^ 2 - 2 * x) = 18 := by rw [primer1_integral.1]; norm_num
  refine ⟨e, h, ?_⟩
  rw [ploscina_p (by norm_num) (by fun_prop) (by fun_prop) fun x hx => (h x hx).le]
  simpa only [sub_zero] using e

example := primer1.2.1 1 (by norm_num)

/-- pomozno -/
theorem p2 (x : ℝ) : HasDerivAt (fun x : ℝ => 2 * x - x ^ 2 / 2 - x ^ 3 / 3) (2 - x - x ^ 2) x :=
  ((((hasDerivAt_id' x).const_mul 2).fun_sub ((hasDerivAt_pow 2 x).div_const 2)).fun_sub
    ((hasDerivAt_pow 3 x).div_const 3)).congr_deriv (by norm_num)

/-- Primer 2, formula: ploščina med grafoma f ≥ g.
trditev: UNI-ULFKKT-MAT/doloceni-integral#primer-2-formula
besedilo: »$S = \int_a^b \big(f(x) - g(x)\big)\, dx$, kjer je $f \ge g$ na $[a, b]$, meji $a$ in $b$ pa sta rešitvi enačbe $f(x) = g(x)$.« -/
theorem primer2_formula {f g : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b))
    (hg : ContinuousOn g (Icc a b)) (h : ∀ x ∈ Icc a b, g x ≤ f x) :
    (volume.prod volume (regionBetween g f (Ioc a b))).toReal = ∫ x in a..b, (f x - g x) := ploscina_p hab hf hg h

example := primer2_formula (f := fun _ => 1) (g := cos) (a := 0) (b := 1) zero_le_one continuousOn_const
  continuous_cos.continuousOn (fun x _ => cos_le_one x)

/-- Primer 2, korak 1.
trditev: UNI-ULFKKT-MAT/doloceni-integral#primer-2-presecisci
besedilo: »Presečišči: $4 - x^2 = x + 2 \iff x^2 + x - 2 = 0 \iff (x + 2)(x - 1) = 0$, torej $a = -2$, $b = 1$.« -/
theorem primer2_presecisci (x : ℝ) : (4 - x ^ 2 = x + 2 ↔ x ^ 2 + x - 2 = 0) ∧
    (x ^ 2 + x - 2 = 0 ↔ (x + 2) * (x - 1) = 0) ∧ ((x + 2) * (x - 1) = 0 ↔ x = -2 ∨ x = 1) := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩, ?_⟩
  rw [mul_eq_zero]
  constructor <;> rintro (h | h)
  · left; linarith
  · right; linarith
  · left; linarith
  · right; linarith

/-- Primer 2, korak 2: pri x = 0 je 4 > 2; parabola je nad premico na vsem [−2, 1].
trditev: UNI-ULFKKT-MAT/doloceni-integral#primer-2-zgornji
besedilo: »Kateri graf je zgoraj: pri $x = 0$ je $f(0) = 4 > g(0) = 2$, zato je parabola nad premico.« -/
theorem primer2_zgornji : (4 : ℝ) - 0 ^ 2 = 4 ∧ (0 : ℝ) + 2 = 2 ∧ (4 : ℝ) > 2 ∧
    ∀ x ∈ Icc (-2 : ℝ) 1, x + 2 ≤ 4 - x ^ 2 := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun x hx => by nlinarith [hx.1, hx.2]⟩

example := primer2_zgornji.2.2.2 0 (by norm_num)

/-- Primer 2, korak 3: razlika je nenegativna na [−2, 1].
trditev: UNI-ULFKKT-MAT/doloceni-integral#primer-2-razlika
besedilo: »Razlika (zgornji graf minus spodnji, da je integrand nenegativen): $f(x) - g(x) = 2 - x - x^2$.« -/
theorem primer2_razlika : (∀ x : ℝ, (4 - x ^ 2) - (x + 2) = 2 - x - x ^ 2) ∧ ∀ x ∈ Icc (-2 : ℝ) 1, 0 ≤ 2 - x - x ^ 2 :=
  ⟨fun x => by ring, fun x hx => by nlinarith [hx.1, hx.2]⟩

example := primer2_razlika.2 0 (by norm_num)

/-- Primer 2, korak 4.
trditev: UNI-ULFKKT-MAT/doloceni-integral#primer-2-primitivna
besedilo: »Primitivna funkcija: $F(x) = 2x - \frac{x^2}{2} - \frac{x^3}{3}$.« -/
theorem primer2_primitivna (x : ℝ) : HasDerivAt (fun x : ℝ => 2 * x - x ^ 2 / 2 - x ^ 3 / 3) (2 - x - x ^ 2) x := p2 x

/-- Primer 2, korak 5.
trditev: UNI-ULFKKT-MAT/doloceni-integral#primer-2-vrednosti
besedilo: »$F(1) = 2 - \frac{1}{2} - \frac{1}{3} = \frac{7}{6}$ in $F(-2) = -4 - 2 + \frac{8}{3} = -\frac{10}{3}$.« -/
theorem primer2_vrednosti : 2 * (1 : ℝ) - 1 ^ 2 / 2 - 1 ^ 3 / 3 = 2 - 1 / 2 - 1 / 3 ∧ (2 : ℝ) - 1 / 2 - 1 / 3 = 7 / 6 ∧
    2 * (-2 : ℝ) - (-2) ^ 2 / 2 - (-2) ^ 3 / 3 = -4 - 2 + 8 / 3 ∧ (-4 : ℝ) - 2 + 8 / 3 = -(10 / 3) := by norm_num

/-- Primer 2, korak 6.
trditev: UNI-ULFKKT-MAT/doloceni-integral#primer-2-ploscina
besedilo: »$S = \frac{7}{6} + \frac{10}{3} = \frac{7}{6} + \frac{20}{6} = \frac{27}{6} = \frac{9}{2}$.« -/
theorem primer2_ploscina : ∫ x in (-2 : ℝ)..1, ((4 - x ^ 2) - (x + 2)) = 7 / 6 + 10 / 3 ∧
    (7 : ℝ) / 6 + 10 / 3 = 7 / 6 + 20 / 6 ∧ (7 : ℝ) / 6 + 20 / 6 = 27 / 6 ∧ (27 : ℝ) / 6 = 9 / 2 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num⟩
  simp only [primer2_razlika.1]
  rw [nl p2 (by fun_prop)]; norm_num

/-- Primer 2, odgovor (ploščina kot mera lika).
trditev: UNI-ULFKKT-MAT/doloceni-integral#primer-2
besedilo: »Odgovor: ploščina lika je $\frac{9}{2} = 4{,}5$ kvadratne enote.« -/
theorem primer2 : (volume.prod volume (regionBetween (fun x : ℝ => x + 2) (fun x => 4 - x ^ 2) (Ioc (-2) 1))).toReal = 9 / 2 ∧
    (9 : ℝ) / 2 = 4.5 := by
  refine ⟨?_, by norm_num⟩
  rw [ploscina_p (by norm_num) (by fun_prop) (by fun_prop) primer2_zgornji.2.2.2, primer2_ploscina.1]; norm_num

/-- pomozno -/
theorem dx2 (x : ℝ) : HasDerivAt (fun x : ℝ => x ^ 2 / 2) x x := ((dsq x).div_const 2).congr_deriv (by ring)

/-- Primer 3, korak 1 (x ≥ 0).
trditev: UNI-ULFKKT-MAT/doloceni-integral#primer-3-kvadrat
besedilo: »Kvadrat funkcije potrebujemo, ker je prerez krog s polmerom $f(x)$: $f(x)^2 = (\sqrt{x})^2 = x$.« -/
theorem primer3_kvadrat (x : ℝ) (hx : 0 ≤ x) : √x ^ 2 = x := sq_sqrt hx

example := primer3_kvadrat 4 (by norm_num)

/-- pomozno -/
theorem p3 (h : ℝ) : π * ∫ x in (0 : ℝ)..h, x = π * h ^ 2 / 2 := by rw [nl dx2 continuous_id]; ring

/-- Primer 3, korak 2: prostornina vrtenine √x na [0, 4] je 8π.
trditev: UNI-ULFKKT-MAT/doloceni-integral#primer-3-prostornina
besedilo: »$V = \pi \int_0^4 x\, dx = \pi \Big[\frac{x^2}{2}\Big]_0^4 = \pi \cdot \frac{16}{2} = 8\pi$.« -/
theorem primer3_prostornina :
    (volume.prod volume {p : ℝ × ℂ | p.1 ∈ Ioc (0 : ℝ) 4 ∧ ‖p.2‖ ≤ √p.1}).toReal = π * ∫ x in (0 : ℝ)..4, x ∧
    π * ∫ x in (0 : ℝ)..4, x = π * (4 ^ 2 / 2 - 0 ^ 2 / 2) ∧ π * (4 ^ 2 / 2 - 0 ^ 2 / 2) = π * (16 / 2) ∧
    π * (16 / 2) = 8 * π := by
  refine ⟨?_, by rw [p3]; ring, by ring, by ring⟩
  rw [vrtenina_p (by norm_num) Real.continuous_sqrt fun x _ => sqrt_nonneg x]
  congr 1
  refine intervalIntegral.integral_congr fun x hx => ?_
  rw [uIcc_of_le (by norm_num)] at hx
  exact sq_sqrt hx.1

/-- Primer 3, korak 3: 8π ≈ 25,13 ≈ 25,1.
trditev: UNI-ULFKKT-MAT/doloceni-integral#primer-3-stevilsko
besedilo: »Številsko: $8\pi \approx 25{,}13$, torej $V \approx 25{,}1\,\mathrm{dm^3} = 25{,}1\,\mathrm{L}$.« -/
theorem primer3_stevilsko : |8 * π - 25.13| < 0.005 ∧ |8 * π - 25.1| < 0.05 := by
  have h1 := pi_gt_d4
  have h2 := pi_lt_d4
  constructor <;> rw [abs_lt] <;> constructor <;> linarith

/-- Primer 3, korak 4: ploščina kroga s polmerom √x je πx (x ≥ 0).
trditev: UNI-ULFKKT-MAT/doloceni-integral#primer-3-prerez
besedilo: »Prerez pri $x$ je krog s ploščino $A(x) = \pi x$ (v $\mathrm{dm^2}$).« -/
theorem primer3_prerez (x : ℝ) (hx : 0 ≤ x) : (volume (Metric.closedBall (0 : ℂ) √x)).toReal = π * x := by
  rw [Complex.volume_closedBall, ← ENNReal.ofReal_pow (sqrt_nonneg x), sq_sqrt hx, ENNReal.toReal_mul,
    ENNReal.toReal_ofReal hx, mul_comm]
  rfl

example := primer3_prerez 4 (by norm_num)

/-- Primer 3, korak 5: povprečna ploščina 2π ≈ 6,28; valj 4·2π ima isto prostornino.
trditev: UNI-ULFKKT-MAT/doloceni-integral#primer-3-povprecje
besedilo: »Povprečna ploščina: $\bar A = \frac{1}{4 - 0} \cdot 8\pi = 2\pi \approx 6{,}28\,\mathrm{dm^2}$. Valj z višino $4\,\mathrm{dm}$ in tako osnovno ploskvijo ima isto prostornino.« -/
theorem primer3_povprecje : 1 / (4 - 0) * ∫ x in (0 : ℝ)..4, π * x = 1 / (4 - 0) * (8 * π) ∧ 1 / (4 - 0) * (8 * π) = 2 * π ∧
    |2 * π - 6.28| < 0.005 ∧ 4 * (2 * π) = 8 * π := by
  refine ⟨?_, by ring, ?_, by ring⟩
  · rw [intervalIntegral.integral_const_mul, p3]; ring
  · have h1 := pi_gt_d4
    have h2 := pi_lt_d4
    rw [abs_lt]; constructor <;> linarith

/-- Primer 3, korak 6: V(h) = π∫₀ʰ x dx = πh²/2.
trditev: UNI-ULFKKT-MAT/doloceni-integral#primer-3-voda
besedilo: »Prostornina vode do višine $h$ je integral s spremenljivo zgornjo mejo: $V(h) = \pi \int_0^h x\, dx = \frac{\pi h^2}{2}$.« -/
theorem primer3_voda (h : ℝ) : π * ∫ x in (0 : ℝ)..h, x = π * h ^ 2 / 2 := p3 h

/-- Primer 3, korak 7: za h ≥ 0 je πh²/2 = 4π natanko pri h = 2√2 ≈ 2,83.
trditev: UNI-ULFKKT-MAT/doloceni-integral#primer-3-polovica
besedilo: »Polovica prostornine: $\frac{\pi h^2}{2} = 4\pi$, torej $h^2 = 8$ in $h_{1/2} = 2\sqrt{2} \approx 2{,}83\,\mathrm{dm}$.« -/
theorem primer3_polovica (h : ℝ) (hh : 0 ≤ h) : (π * h ^ 2 / 2 = 4 * π ↔ h ^ 2 = 8) ∧ (h ^ 2 = 8 ↔ h = 2 * √2) ∧
    |2 * √2 - 2.83| < 0.005 ∧ (4 : ℝ) / 2 < 2 * √2 := by
  have s : √2 ^ 2 = 2 := sq_sqrt (by norm_num)
  have sp := sqrt_nonneg (2 : ℝ)
  refine ⟨⟨fun e => ?_, fun e => by rw [e]; ring⟩, ⟨fun e => ?_, fun e => by rw [e, mul_pow, s]; norm_num⟩, ?_, ?_⟩
  · have : π * (h ^ 2 - 8) = 0 := by linarith
    rcases mul_eq_zero.mp this with h0 | h0
    · exact absurd h0 pi_ne_zero
    · linarith
  · have : (h - 2 * √2) * (h + 2 * √2) = 0 := by nlinarith
    rcases mul_eq_zero.mp this with h0 | h0 <;> nlinarith
  · rw [abs_lt]; constructor <;> nlinarith
  · nlinarith

example := primer3_polovica 0 le_rfl

/-- Primer 3, korak 8: dV/dh = πh, po verižnem pravilu dV/dt = πh·dh/dt.
trditev: UNI-ULFKKT-MAT/doloceni-integral#primer-3-hitrost
besedilo: »Hitrost gladine: po osnovnem izreku je $\frac{dV}{dh} = A(h) = \pi h$, po verižnem pravilu pa $\frac{dV}{dt} = \pi h \frac{dh}{dt}$.« -/
theorem primer3_hitrost : (∀ h : ℝ, HasDerivAt (fun h => ∫ x in (0 : ℝ)..h, π * x) (π * h) h) ∧
    ∀ (h : ℝ → ℝ) (h' t : ℝ), HasDerivAt h h' t → HasDerivAt (fun t => ∫ x in (0 : ℝ)..h t, π * x) (π * h t * h') t := by
  have k : ∀ h : ℝ, HasDerivAt (fun h => ∫ x in (0 : ℝ)..h, π * x) (π * h) h := fun h => oiaR (by fun_prop) 0 h
  exact ⟨k, fun h h' t ht => (k (h t)).comp t ht⟩

example := primer3_hitrost.2 sin (cos 0) 0 (hasDerivAt_sin 0)

/-- pomozno -/
theorem p3h : |0.5 / (2 * π) - 0.0796| < 0.00005 := by
  have h1 := pi_gt_d4
  have h2 := pi_lt_d4
  have hp : 0 < 2 * π := by positivity
  rw [abs_lt]
  constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ hp]; norm_num; linarith
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ hp]; norm_num; linarith

/-- Primer 3, korak 9: pri h = 2 in dotoku 0,5 je dh/dt = 0,5/(2π) ≈ 0,0796 dm/s = 0,796 cm/s ≈ 0,80 cm/s.
trditev: UNI-ULFKKT-MAT/doloceni-integral#primer-3-dviganje
besedilo: »Pri $h = 2\,\mathrm{dm}$: $\frac{dh}{dt} = \frac{0{,}5\,\mathrm{dm^3/s}}{2\pi\,\mathrm{dm^2}} = 0{,}0796\,\mathrm{dm/s} \approx 0{,}80\,\mathrm{cm/s}$.« -/
theorem primer3_dviganje (h' : ℝ) : (0.5 = π * 2 * h' ↔ h' = 0.5 / (2 * π)) ∧ |0.5 / (2 * π) - 0.0796| < 0.00005 ∧
    |10 * (0.5 / (2 * π)) - 0.80| < 0.005 := by
  have hp : 2 * π ≠ 0 := by positivity
  refine ⟨by rw [eq_div_iff hp]; constructor <;> intro h <;> linarith, p3h, ?_⟩
  have := abs_lt.mp p3h
  rw [abs_lt]; constructor <;> linarith [this.1, this.2]

/-- Primer 3, odgovor: 8π ≈ 25,1; 2π ≈ 6,28; 2√2 ≈ 2,83; 0,80 cm/s.
trditev: UNI-ULFKKT-MAT/doloceni-integral#primer-3
besedilo: »Odgovor: posoda ima prostornino $8\pi\,\mathrm{dm^3} \approx 25{,}1\,\mathrm{L}$; povprečna ploščina prereza je $2\pi\,\mathrm{dm^2} \approx 6{,}28\,\mathrm{dm^2}$; polovica prostornine sega do višine $2{,}83\,\mathrm{dm}$, pri višini $2\,\mathrm{dm}$ pa se gladina dviga s hitrostjo približno $0{,}80\,\mathrm{cm/s}$.« -/
theorem primer3 : π * ∫ x in (0 : ℝ)..4, x = 8 * π ∧ |8 * π - 25.1| < 0.05 ∧
    1 / (4 - 0) * ∫ x in (0 : ℝ)..4, π * x = 2 * π ∧ |2 * π - 6.28| < 0.005 ∧
    (∀ h : ℝ, 0 ≤ h → (π * ∫ x in (0 : ℝ)..h, x = 8 * π / 2 ↔ h = 2 * √2)) ∧ |2 * √2 - 2.83| < 0.005 ∧
    |10 * (0.5 / (2 * π)) - 0.80| < 0.005 := by
  refine ⟨by rw [p3]; ring, primer3_stevilsko.2, by rw [primer3_povprecje.1]; ring, primer3_povprecje.2.2.1,
    fun h hh => ?_, (primer3_polovica 0 le_rfl).2.2.1, (primer3_dviganje 0).2.2⟩
  have := primer3_polovica h hh
  rw [p3, ← this.2.1, ← this.1, show 8 * π / 2 = 4 * π by ring]

example := primer3.2.2.2.2.1 1 zero_le_one

/-- pomozno -/
theorem p4 (t : ℝ) : HasDerivAt (fun t : ℝ => 3 * t ^ 2 - t ^ 3) (6 * t - 3 * t ^ 2) t :=
  (((hasDerivAt_pow 2 t).const_mul 3).fun_sub (hasDerivAt_pow 3 t)).congr_deriv (by norm_num; ring)

/-- Primer 4, korak 1.
trditev: UNI-ULFKKT-MAT/doloceni-integral#primer-4-primitivna
besedilo: »Primitivna funkcija: $F(t) = 6 \cdot \frac{t^2}{2} - 3 \cdot \frac{t^3}{3} = 3t^2 - t^3$; preizkus z odvodom da $6t - 3t^2$.« -/
theorem primer4_primitivna (t : ℝ) : 6 * (t ^ 2 / 2) - 3 * (t ^ 3 / 3) = 3 * t ^ 2 - t ^ 3 ∧
    HasDerivAt (fun t : ℝ => 3 * t ^ 2 - t ^ 3) (6 * t - 3 * t ^ 2) t := ⟨by ring, p4 t⟩

/-- Primer 4: pade 4 mm, povprečna jakost 4/2 = 2 mm/h, največja jakost je i(1) = 3; 1 mm na 1 m² je 1 liter (0,001 m · 1 m² = 0,001 m³).
trditev: UNI-ULFKKT-MAT/doloceni-integral#primer-4
besedilo: »$h = F(2) - F(0) = 12 - 8 - 0 = 4\,\mathrm{mm}$, kar so $4$ litri vode na kvadratni meter. Povprečna jakost je $\bar i = \frac{4\,\mathrm{mm}}{2\,\mathrm{h}} = 2\,\mathrm{mm/h}$, manj od največje $i(1) = 3\,\mathrm{mm/h}$.« -/
theorem primer4 : ∫ t in (0 : ℝ)..2, (6 * t - 3 * t ^ 2) = 12 - 8 - 0 ∧ (12 : ℝ) - 8 - 0 = 4 ∧
    4 * (0.001 : ℝ) * 1 * 1000 = 4 ∧ 1 / (2 - 0) * ∫ t in (0 : ℝ)..2, (6 * t - 3 * t ^ 2) = 4 / 2 ∧ (4 : ℝ) / 2 = 2 ∧ (2 : ℝ) < 3 ∧
    6 * (1 : ℝ) - 3 * 1 ^ 2 = 3 ∧ ∀ t : ℝ, 6 * t - 3 * t ^ 2 ≤ 3 := by
  refine ⟨?_, by norm_num, by norm_num, ?_, by norm_num, by norm_num, by norm_num, fun t => by nlinarith [sq_nonneg (t - 1)]⟩ <;>
  · rw [nl p4 (by fun_prop)]; norm_num

/-! ## Pogoste napake in povzetek -/

/-- Integral sinusa na [0, 2π] je 0, ploščina 4.
trditev: UNI-ULFKKT-MAT/doloceni-integral#napaka-ploscina
besedilo: »$\int_0^{2\pi} \sin x\, dx = 0$, ploščina lika pa je $4$.« -/
theorem napaka_ploscina : ∫ x in (0 : ℝ)..(2 * π), sin x = 0 ∧ ∫ x in (0 : ℝ)..(2 * π), |sin x| = 4 := ⟨sinus_nic.1, absin⟩

/-- Pri f = √x na [0, 4]: π∫f² = 8π se razlikuje od π∫f in od (∫f)².
trditev: UNI-ULFKKT-MAT/doloceni-integral#napaka-vrtenina
besedilo: »**Kvadrat pri vrtenini.** Formula je $\pi \int f^2\, dx$, ne $\pi \int f\, dx$ ali $\left(\int f\, dx\right)^2$.« -/
theorem napaka_vrtenina : π * ∫ x in (0 : ℝ)..4, √x ^ 2 = 8 * π ∧ ∫ x in (0 : ℝ)..4, √x = 16 / 3 ∧
    π * (16 / 3) ≠ 8 * π ∧ (16 / 3 : ℝ) ^ 2 ≠ 8 * π := by
  have e : ∫ x in (0 : ℝ)..4, √x ^ 2 = ∫ x in (0 : ℝ)..4, x := intervalIntegral.integral_congr fun x hx => by
    rw [uIcc_of_le (by norm_num)] at hx
    exact sq_sqrt hx.1
  refine ⟨by rw [e, p3]; ring, ?_, fun h => ?_, fun h => ?_⟩
  · simp only [Real.sqrt_eq_rpow]
    rw [integral_rpow (Or.inl (by norm_num)), show (1 / 2 : ℝ) + 1 = 3 / 2 by norm_num, Real.zero_rpow (by norm_num),
      show (4 : ℝ) = 2 ^ (2 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num), show (2 : ℝ) * (3 / 2) = (3 : ℕ) by norm_num,
      Real.rpow_natCast]
    norm_num
  · linarith [pi_pos]
  · linarith [pi_lt_d4]

/-- pomozno -/
theorem inv2 {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : ∫ x in a..b, 1 / x ^ 2 = 1 / a - 1 / b := by
  have hs : ∀ x ∈ uIcc a b, x ≠ 0 := fun x hx => by
    have := (lt_min ha hb).trans_le hx.1
    exact this.ne'
  have h : ∀ x ∈ uIcc a b, HasDerivAt (fun x : ℝ => -(1 / x)) (1 / x ^ 2) x := fun x hx => by
    simp only [one_div]
    exact (hasDerivAt_inv (hs x hx)).neg.congr_deriv (neg_neg _)
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt h
    (ContinuousOn.intervalIntegrable (continuousOn_const.div (by fun_prop) fun x hx => pow_ne_zero 2 (hs x hx)))]
  ring

/-- ∫₋₁¹ dx/x²: vrednost [−1/x] bi bila −2; integrand pri 0 ni omejen, ∫_ε¹ dx/x² = 1/ε − 1 → ∞ (divergira).
trditev: UNI-ULFKKT-MAT/doloceni-integral#napaka-pol
besedilo: »**Integral čez pol.** $\int_{-1}^{1} \frac{1}{x^2}\, dx$ ni enak $\Big[-\frac{1}{x}\Big]_{-1}^{1} = -2$. Integrand v $0$ ni omejen, zato Newton-Leibnizove formule ne smemo uporabiti; ta posplošeni integral divergira.« -/
theorem napaka_pol : -(1 / (1 : ℝ)) - -(1 / (-1 : ℝ)) = -2 ∧ (∀ M : ℝ, ∃ x ∈ Icc (-1 : ℝ) 1, x ≠ 0 ∧ M < 1 / x ^ 2) ∧
    (∀ ε : ℝ, 0 < ε → ∫ x in ε..1, 1 / x ^ 2 = 1 / ε - 1) ∧
    Tendsto (fun ε : ℝ => ∫ x in ε..1, 1 / x ^ 2) (𝓝[>] 0) atTop := by
  have k : ∀ ε : ℝ, 0 < ε → ∫ x in ε..1, 1 / x ^ 2 = 1 / ε - 1 := fun ε h => by rw [inv2 h one_pos]; norm_num
  refine ⟨by norm_num, fun M => ?_, k, ?_⟩
  · have hp : 0 < |M| + 1 := by positivity
    refine ⟨1 / (|M| + 1), ⟨by have : 0 < 1 / (|M| + 1) := by positivity
                               linarith, ?_⟩, by positivity, ?_⟩
    · rw [div_le_one hp]; linarith [abs_nonneg M]
    · rw [one_div_pow, one_div_one_div]; nlinarith [le_abs_self M, abs_nonneg M]
  · have h1 : Tendsto (fun ε : ℝ => ε⁻¹ + -1) (𝓝[>] 0) atTop :=
      tendsto_atTop_add_const_right _ _ tendsto_inv_nhdsGT_zero
    refine h1.congr' ?_
    filter_upwards [self_mem_nhdsWithin] with ε hε
    rw [k ε hε, one_div]; ring

example := napaka_pol.2.2.1 1 one_pos

/-- Če je f < 0 na [a, b], a < b, je integral negativen, ploščina (∫ |f|) je njegova absolutna vrednost.
trditev: UNI-ULFKKT-MAT/doloceni-integral#negativen-integral
besedilo: »Če je $f < 0$ na vsem intervalu, je integral negativen; ploščina je njegova absolutna vrednost.« -/
theorem negativen_integral {f : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hf : ContinuousOn f (Icc a b))
    (h : ∀ x ∈ Icc a b, f x < 0) : ∫ x in a..b, f x < 0 ∧ ∫ x in a..b, |f x| = |∫ x in a..b, f x| := by
  obtain ⟨ξ, hξ, he⟩ := povp' hab hf
  have h1 : ∫ x in a..b, f x < 0 := by rw [he]; exact mul_neg_of_neg_of_pos (h ξ hξ) (sub_pos.mpr hab)
  refine ⟨h1, ?_⟩
  rw [abs_of_neg h1, ← intervalIntegral.integral_neg]
  refine intervalIntegral.integral_congr fun x hx => ?_
  rw [uIcc_of_le hab.le] at hx
  exact abs_of_neg (h x hx)

example := negativen_integral (f := fun _ => -1) (a := 0) (b := 1) zero_lt_one continuousOn_const (fun _ _ => by norm_num)

/-- Povzetek: integral je limita Riemannovih vsot (f zvezna).
trditev: UNI-ULFKKT-MAT/doloceni-integral#povzetek-riemann
besedilo: »Določeni integral je limita Riemannovih vsot $\sum f(\xi_i) \Delta x_i$« -/
theorem povzetek_riemann {f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b)) :
    RInt f a b (∫ x in a..b, f x) := riemann_zv hab hf

example := povzetek_riemann (f := cos) (a := 0) (b := 1) zero_le_one continuous_cos.continuousOn

/-- Povzetek: linearnost, aditivnost, monotonost in zamenjava mej (zvezni f, g).
trditev: UNI-ULFKKT-MAT/doloceni-integral#povzetek-lastnosti
besedilo: »Lastnosti: linearnost, aditivnost, monotonost, $\int_b^a = -\int_a^b$.« -/
theorem povzetek_lastnosti {f g : ℝ → ℝ} (hf : Continuous f) (hg : Continuous g) (a b c α β : ℝ) :
    ∫ x in a..b, (α * f x + β * g x) = α * (∫ x in a..b, f x) + β * (∫ x in a..b, g x) ∧
    ∫ x in a..b, f x = (∫ x in a..c, f x) + (∫ x in c..b, f x) ∧
    (a ≤ b → (∀ x ∈ Icc a b, f x ≤ g x) → ∫ x in a..b, f x ≤ ∫ x in a..b, g x) ∧
    ∫ x in b..a, f x = -∫ x in a..b, f x :=
  ⟨linearnost (hf.intervalIntegrable _ _) (hg.intervalIntegrable _ _) α β,
    aditivnost (hf.intervalIntegrable _ _) (hf.intervalIntegrable _ _),
    fun hab h => monotonost hab (hf.intervalIntegrable _ _) (hg.intervalIntegrable _ _) h, (dogovor f a b).2⟩

example := (povzetek_lastnosti continuous_cos continuous_const 0 1 2 3 4 (g := fun _ => 1)).2.2.1 zero_le_one
  (fun x _ => cos_le_one x)

/-- Povzetek: osnovni izrek analize (f zvezna na ℝ).
trditev: UNI-ULFKKT-MAT/doloceni-integral#povzetek-osnovni
besedilo: »Osnovni izrek analize: $\frac{d}{dx} \int_a^x f(t)\, dt = f(x)$ za zvezni $f$.« -/
theorem povzetek_osnovni {f : ℝ → ℝ} (hf : Continuous f) (a x : ℝ) : deriv (fun x => ∫ t in a..x, f t) x = f x :=
  (oiaR hf a x).deriv

example := povzetek_osnovni continuous_cos 0 1

/-- Povzetek: Newton-Leibniz.
trditev: UNI-ULFKKT-MAT/doloceni-integral#povzetek-nl
besedilo: »Newton-Leibniz: $\int_a^b f(x)\, dx = F(b) - F(a)$, $F' = f$.« -/
theorem povzetek_nl {f F : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b))
    (hF : ∀ x ∈ Icc a b, HasDerivWithinAt F (f x) (Icc a b) x) : ∫ x in a..b, f x = F b - F a := nlab hab hf hF

example := povzetek_nl (f := cos) (F := sin) (a := 0) (b := 1) zero_le_one continuous_cos.continuousOn
  (fun x _ => (hasDerivAt_sin x).hasDerivWithinAt)

/-- Povzetek: ploščina med grafoma.
trditev: UNI-ULFKKT-MAT/doloceni-integral#povzetek-ploscina
besedilo: »Ploščina med grafoma: $\int_a^b (f - g)\, dx$, $f \ge g$« -/
theorem povzetek_ploscina {f g : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b))
    (hg : ContinuousOn g (Icc a b)) (h : ∀ x ∈ Icc a b, g x ≤ f x) :
    (volume.prod volume (regionBetween g f (Ioc a b))).toReal = ∫ x in a..b, (f x - g x) := ploscina_p hab hf hg h

example := povzetek_ploscina (f := fun _ => 1) (g := cos) (a := 0) (b := 1) zero_le_one continuousOn_const
  continuous_cos.continuousOn (fun x _ => cos_le_one x)

/-- Povzetek: prostornina vrtenine (f zvezna, f ≥ 0 na [a, b]).
trditev: UNI-ULFKKT-MAT/doloceni-integral#povzetek-vrtenina
besedilo: »Vrtenina okoli osi $x$: $V = \pi \int_a^b f(x)^2\, dx$.« -/
theorem povzetek_vrtenina {f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : Continuous f) (h : ∀ x ∈ Icc a b, 0 ≤ f x) :
    (volume.prod volume {p : ℝ × ℂ | p.1 ∈ Ioc a b ∧ ‖p.2‖ ≤ f p.1}).toReal = π * ∫ x in a..b, f x ^ 2 :=
  vrtenina_p hab hf h

example := povzetek_vrtenina (f := sqrt) (a := 0) (b := 4) (by norm_num) Real.continuous_sqrt (fun x _ => sqrt_nonneg x)

/-! ## Za izpit -/

/-- pomozno -/
theorem n1 (c x : ℝ) : HasDerivAt (fun x : ℝ => c * x ^ 2 / 2 - x ^ 3 / 3) (c * x - x ^ 2) x :=
  ((((hasDerivAt_pow 2 x).const_mul c).div_const 2).fun_sub ((hasDerivAt_pow 3 x).div_const 3)).congr_deriv
    (by norm_num; ring)

/-- Naloga 1, korak 1: ničli 0 in 2, parabola nenegativna na [0, 2], ploščina 4/3.
trditev: UNI-ULFKKT-MAT/doloceni-integral#naloga-1-lik
besedilo: »Ničli parabole sta $x = 0$ in $x = 2$, na $[0, 2]$ je $2x - x^2 \ge 0$. Ploščina lika: $S = \int_0^2 (2x - x^2)\, dx = \Big[x^2 - \frac{x^3}{3}\Big]_0^2 = 4 - \frac{8}{3} = \frac{4}{3}$.« -/
theorem naloga1_lik : (∀ x : ℝ, 2 * x - x ^ 2 = 0 ↔ x = 0 ∨ x = 2) ∧ (∀ x ∈ Icc (0 : ℝ) 2, 0 ≤ 2 * x - x ^ 2) ∧
    ∫ x in (0 : ℝ)..2, (2 * x - x ^ 2) = (2 ^ 2 - 2 ^ 3 / 3) - (0 ^ 2 - 0 ^ 3 / 3) ∧
    ((2 : ℝ) ^ 2 - 2 ^ 3 / 3) - (0 ^ 2 - 0 ^ 3 / 3) = 4 - 8 / 3 ∧ (4 : ℝ) - 8 / 3 = 4 / 3 := by
  refine ⟨fun x => ?_, fun x hx => by nlinarith [hx.1, hx.2], ?_, by norm_num, by norm_num⟩
  · rw [show 2 * x - x ^ 2 = x * (2 - x) by ring, mul_eq_zero, sub_eq_zero, eq_comm (a := (2 : ℝ))]
  · rw [nl (n1 2) (by fun_prop)]; norm_num

example := naloga1_lik.2.1 1 (by norm_num)

/-- Naloga 1, korak 2: drugo presečišče x = 2 − k leži v (0, 2) natanko za 0 < k < 2.
trditev: UNI-ULFKKT-MAT/doloceni-integral#naloga-1-presecisce
besedilo: »Premica skozi izhodišče seka parabolo še pri $kx = 2x - x^2$, torej $x = 2 - k$; da je presečišče v $(0, 2)$, mora biti $0 < k < 2$.« -/
theorem naloga1_presecisce (k : ℝ) : (∀ x : ℝ, x ≠ 0 → (k * x = 2 * x - x ^ 2 ↔ x = 2 - k)) ∧
    (2 - k ∈ Ioo (0 : ℝ) 2 ↔ 0 < k ∧ k < 2) := by
  refine ⟨fun x hx => ⟨fun h => ?_, fun h => by rw [h]; ring⟩, ?_⟩
  · have : x * (2 - k - x) = 0 := by linarith
    rcases mul_eq_zero.mp this with h0 | h0
    · exact absurd h0 hx
    · linarith
  · constructor
    · rintro ⟨h1, h2⟩; constructor <;> linarith
    · rintro ⟨h1, h2⟩; constructor <;> linarith

example := (naloga1_presecisce 1).1 1 one_ne_zero

/-- pomozno -/
theorem n1v (c : ℝ) : ∫ x in (0 : ℝ)..c, (c * x - x ^ 2) = c ^ 3 / 2 - c ^ 3 / 3 := by
  rw [nl (n1 c) (by fun_prop)]; ring

/-- Naloga 1, korak 3: na [0, 2 − k] je parabola nad premico, ploščina (2 − k)³/6.
trditev: UNI-ULFKKT-MAT/doloceni-integral#naloga-1-del
besedilo: »Na $[0, 2 - k]$ je parabola nad premico. Ploščina vmes: $\int_0^{2-k} \big((2 - k)x - x^2\big)\, dx = \frac{(2 - k)^3}{2} - \frac{(2 - k)^3}{3} = \frac{(2 - k)^3}{6}$.« -/
theorem naloga1_del (k : ℝ) : (∀ x ∈ Icc (0 : ℝ) (2 - k), k * x ≤ 2 * x - x ^ 2) ∧
    ∫ x in (0 : ℝ)..(2 - k), ((2 - k) * x - x ^ 2) = (2 - k) ^ 3 / 2 - (2 - k) ^ 3 / 3 ∧
    (2 - k) ^ 3 / 2 - (2 - k) ^ 3 / 3 = (2 - k) ^ 3 / 6 :=
  ⟨fun x hx => by nlinarith [mul_nonneg hx.1 (sub_nonneg.mpr hx.2)], n1v _, by ring⟩

example := (naloga1_del 1).1 1 (by norm_num)

/-- pomozno -/
theorem kk : 0 < (4 : ℝ) ^ (1 / 3 : ℝ) ∧ ((4 : ℝ) ^ (1 / 3 : ℝ)) ^ 3 = 4 ∧ |(4 : ℝ) ^ (1 / 3 : ℝ) - 1.587| < 0.0005 := by
  have h0 : 0 < (4 : ℝ) ^ (1 / 3 : ℝ) := by positivity
  have h3 : ((4 : ℝ) ^ (1 / 3 : ℝ)) ^ 3 = 4 := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]; norm_num
  refine ⟨h0, h3, ?_⟩
  generalize (4 : ℝ) ^ (1 / 3 : ℝ) = c at h0 h3
  rw [abs_lt]
  constructor
  · by_contra h
    have h : c ≤ 1.5865 := by linarith [not_lt.mp h]
    have := pow_le_pow_left₀ h0.le h 3
    norm_num at this; linarith
  · by_contra h
    have h : 1.5875 ≤ c := by linarith [not_lt.mp h]
    have := pow_le_pow_left₀ (by norm_num) h 3
    norm_num at this; linarith

/-- pomozno -/
theorem kub (y : ℝ) : y ^ 3 = 4 ↔ y = (4 : ℝ) ^ (1 / 3 : ℝ) := by
  constructor
  · intro h
    exact (Odd.strictMono_pow (by decide : Odd 3)).injective (h.trans kk.2.1.symm)
  · rintro rfl; exact kk.2.1

/-- Naloga 1, korak 4: polovica ploščine natanko pri k = 2 − ∛4 ≈ 0,413.
trditev: UNI-ULFKKT-MAT/doloceni-integral#naloga-1-k
besedilo: »Pogoj za polovico: $\frac{(2 - k)^3}{6} = \frac{2}{3}$, torej $(2 - k)^3 = 4$ in $k = 2 - \sqrt[3]{4} \approx 2 - 1{,}587 = 0{,}413$.« -/
theorem naloga1_k (k : ℝ) : (4 : ℝ) / 3 / 2 = 2 / 3 ∧ ((2 - k) ^ 3 / 6 = 2 / 3 ↔ (2 - k) ^ 3 = 4) ∧
    ((2 - k) ^ 3 = 4 ↔ k = 2 - (4 : ℝ) ^ (1 / 3 : ℝ)) ∧ |(4 : ℝ) ^ (1 / 3 : ℝ) - 1.587| < 0.0005 ∧ (2 : ℝ) - 1.587 = 0.413 := by
  refine ⟨by norm_num, by constructor <;> intro h <;> linarith, ?_, kk.2.2, by norm_num⟩
  rw [kub]; constructor <;> intro h <;> linarith

/-- pomozno -/
theorem n1b (x : ℝ) : HasDerivAt (fun x : ℝ => 4 * x ^ 3 / 3 - x ^ 4 + x ^ 5 / 5) (4 * x ^ 2 - 4 * x ^ 3 + x ^ 4) x :=
  (((((hasDerivAt_pow 3 x).const_mul 4).div_const 3).fun_sub (hasDerivAt_pow 4 x)).fun_add
    ((hasDerivAt_pow 5 x).div_const 5)).congr_deriv (by norm_num; ring)

/-- Naloga 1, korak 5: prostornina vrtenine (mera telesa) in kvadrat dvočlenika.
trditev: UNI-ULFKKT-MAT/doloceni-integral#naloga-1-prostornina
besedilo: »Prostornina: $V = \pi \int_0^2 (2x - x^2)^2\, dx = \pi \int_0^2 (4x^2 - 4x^3 + x^4)\, dx$.« -/
theorem naloga1_prostornina :
    (volume.prod volume {p : ℝ × ℂ | p.1 ∈ Ioc (0 : ℝ) 2 ∧ ‖p.2‖ ≤ 2 * p.1 - p.1 ^ 2}).toReal =
      π * ∫ x in (0 : ℝ)..2, (2 * x - x ^ 2) ^ 2 ∧
    π * ∫ x in (0 : ℝ)..2, (2 * x - x ^ 2) ^ 2 = π * ∫ x in (0 : ℝ)..2, (4 * x ^ 2 - 4 * x ^ 3 + x ^ 4) :=
  ⟨vrtenina_p (f := fun x => 2 * x - x ^ 2) (by norm_num) (by fun_prop) naloga1_lik.2.1, by
    congr 1; exact intervalIntegral.integral_congr fun x _ => by ring⟩

/-- Naloga 1, korak 6: V = 16π/15 ≈ 3,35.
trditev: UNI-ULFKKT-MAT/doloceni-integral#naloga-1-prostornina-racun
besedilo: »$V = \pi\Big[\frac{4x^3}{3} - x^4 + \frac{x^5}{5}\Big]_0^2 = \pi\left(\frac{32}{3} - 16 + \frac{32}{5}\right) = \frac{16\pi}{15} \approx 3{,}35$.« -/
theorem naloga1_prostornina_racun : π * ∫ x in (0 : ℝ)..2, (4 * x ^ 2 - 4 * x ^ 3 + x ^ 4) =
      π * ((4 * 2 ^ 3 / 3 - 2 ^ 4 + 2 ^ 5 / 5) - (4 * 0 ^ 3 / 3 - 0 ^ 4 + 0 ^ 5 / 5)) ∧
    π * ((4 * 2 ^ 3 / 3 - 2 ^ 4 + 2 ^ 5 / 5) - (4 * 0 ^ 3 / 3 - 0 ^ 4 + 0 ^ 5 / 5)) = π * (32 / 3 - 16 + 32 / 5) ∧
    π * (32 / 3 - 16 + 32 / 5) = 16 * π / 15 ∧ |16 * π / 15 - 3.35| < 0.005 := by
  refine ⟨by rw [nl n1b (by fun_prop)], by ring, by ring, ?_⟩
  have h1 := pi_gt_d4
  have h2 := pi_lt_d4
  rw [abs_lt]; constructor <;> linarith

/-- Naloga 1, odgovor: premica y = kx (0 < k < 2) odreže polovico lika natanko pri k = 2 − ∛4 ≈ 0,413; V = 16π/15 ≈ 3,35.
trditev: UNI-ULFKKT-MAT/doloceni-integral#naloga-1
besedilo: »Odgovor: (a) $k = 2 - \sqrt[3]{4} \approx 0{,}413$; (b) $V = \frac{16\pi}{15} \approx 3{,}35$ kubične enote.« -/
theorem naloga1 (k : ℝ) :
    (∫ x in (0 : ℝ)..(2 - k), ((2 * x - x ^ 2) - k * x) = (∫ x in (0 : ℝ)..2, (2 * x - x ^ 2)) / 2 ↔
      k = 2 - (4 : ℝ) ^ (1 / 3 : ℝ)) ∧ |2 - (4 : ℝ) ^ (1 / 3 : ℝ) - 0.413| < 0.0005 ∧
    π * ∫ x in (0 : ℝ)..2, (2 * x - x ^ 2) ^ 2 = 16 * π / 15 ∧ |16 * π / 15 - 3.35| < 0.005 := by
  have h := naloga1_prostornina_racun
  refine ⟨?_, ?_, by rw [naloga1_prostornina.2, h.1, h.2.1, h.2.2.1], h.2.2.2⟩
  · rw [naloga1_lik.2.2.1, show (fun x : ℝ => (2 * x - x ^ 2) - k * x) = fun x => (2 - k) * x - x ^ 2 by ext; ring, n1v,
      ← (naloga1_k k).2.2.1]
    constructor <;> intro h <;> linarith
  · have := abs_lt.mp kk.2.2
    rw [abs_lt]; constructor <;> linarith [this.1, this.2]

/-- Naloga 2, izrek.
trditev: UNI-ULFKKT-MAT/doloceni-integral#naloga-2-izrek
besedilo: »Izrek: naj bo $f$ zvezna na $[a, b]$; potem je $F(x) = \int_a^x f(t)\, dt$ odvedljiva na $[a, b]$ in $F'(x) = f(x)$.« -/
theorem naloga2_izrek {f : ℝ → ℝ} {a b : ℝ} (hf : ContinuousOn f (Icc a b)) :
    ∀ x ∈ Icc a b, HasDerivWithinAt (fun x => ∫ t in a..x, f t) (f x) (Icc a b) x := fun _ hx => oia hf hx

example := naloga2_izrek (f := cos) (a := 0) (b := 1) continuous_cos.continuousOn 0 (by simp)

/-- Naloga 2, dokaz: količnik je f(ξₕ), ξₕ → x, f(ξₕ) → f(x).
trditev: UNI-ULFKKT-MAT/doloceni-integral#naloga-2-dokaz
besedilo: »Dokaz: $\frac{F(x + h) - F(x)}{h} = \frac{1}{h}\int_x^{x+h} f(t)\, dt = f(\xi_h)$ za neki $\xi_h$ med $x$ in $x + h$ (izrek o povprečni vrednosti); ko gre $h \to 0$, gre $\xi_h \to x$ in zaradi zveznosti $f(\xi_h) \to f(x)$.« -/
theorem naloga2_dokaz {f : ℝ → ℝ} {a b : ℝ} (hf : ContinuousOn f (Icc a b)) {x : ℝ} (hx : x ∈ Icc a b) :
    (∀ h, h ≠ 0 → x + h ∈ Icc a b → ((∫ t in a..(x + h), f t) - ∫ t in a..x, f t) / h = 1 / h * ∫ t in x..(x + h), f t ∧
      ∃ ξ ∈ uIcc x (x + h), 1 / h * (∫ t in x..(x + h), f t) = f ξ) ∧
    ∀ ξ : ℝ → ℝ, (∀ h, x + h ∈ Icc a b → ξ h ∈ uIcc x (x + h)) →
      Tendsto ξ (𝓝[{h | x + h ∈ Icc a b}] 0) (𝓝 x) ∧ Tendsto (fun h => f (ξ h)) (𝓝[{h | x + h ∈ Icc a b}] 0) (𝓝 (f x)) :=
  ⟨fun _ hh hxh => kolicnik hf hh hx hxh, fun _ hξ => xi_limita hf hx hξ⟩

example := (naloga2_dokaz (f := cos) (a := 0) (b := 1) continuous_cos.continuousOn (x := 0) (by simp)).1 1 one_ne_zero (by simp)
example := (naloga2_dokaz (f := cos) (a := 0) (b := 1) continuous_cos.continuousOn (x := 0) (by simp)).2 (fun h => 0 + h)
  (fun _ _ => right_mem_uIcc)

/-- pomozno -/
theorem gc : Continuous fun t : ℝ => exp (-t ^ 2) := by fun_prop

/-- Naloga 2, korak 3: Φ'(u) = e^(−u²), G(x) = Φ(x²).
trditev: UNI-ULFKKT-MAT/doloceni-integral#naloga-2-phi
besedilo: »Funkcija $e^{-t^2}$ je zvezna, zato je $\Phi(u) = \int_0^u e^{-t^2}\, dt$ odvedljiva s $\Phi'(u) = e^{-u^2}$, in $G(x) = \Phi(x^2)$.« -/
theorem naloga2_phi : Continuous (fun t : ℝ => exp (-t ^ 2)) ∧
    (∀ u : ℝ, HasDerivAt (fun u => ∫ t in (0 : ℝ)..u, exp (-t ^ 2)) (exp (-u ^ 2)) u) ∧
    ∀ G Φ : ℝ → ℝ, (∀ x, G x = ∫ t in (0 : ℝ)..(x ^ 2), exp (-t ^ 2)) → (∀ u, Φ u = ∫ t in (0 : ℝ)..u, exp (-t ^ 2)) →
      ∀ x, G x = Φ (x ^ 2) := ⟨gc, oiaR gc 0, fun G Φ hG hΦ x => by rw [hG, hΦ]⟩

example := naloga2_phi.2.2 (fun x => ∫ t in (0 : ℝ)..(x ^ 2), exp (-t ^ 2)) (fun u => ∫ t in (0 : ℝ)..u, exp (-t ^ 2))
  (fun _ => rfl) (fun _ => rfl)

/-- pomozno -/
theorem n2 (x : ℝ) : HasDerivAt (fun x => ∫ t in (0 : ℝ)..(x ^ 2), exp (-t ^ 2)) (2 * x * exp (-x ^ 4)) x :=
  (zgornja_meja_u gc (dsq x)).congr_deriv (by rw [← pow_mul]; ring)

/-- Naloga 2, korak 4: G'(x) = e^(−(x²)²)·2x = 2x e^(−x⁴).
trditev: UNI-ULFKKT-MAT/doloceni-integral#naloga-2-odvod
besedilo: »Verižno pravilo: $G'(x) = \Phi'(x^2) \cdot 2x = 2x\, e^{-x^4}$.« -/
theorem naloga2_odvod (x : ℝ) : deriv (fun x => ∫ t in (0 : ℝ)..(x ^ 2), exp (-t ^ 2)) x = exp (-(x ^ 2) ^ 2) * (2 * x) ∧
    exp (-(x ^ 2) ^ 2) * (2 * x) = 2 * x * exp (-x ^ 4) := by
  have : exp (-(x ^ 2) ^ 2) * (2 * x) = 2 * x * exp (-x ^ 4) := by rw [← pow_mul]; ring
  exact ⟨by rw [(n2 x).deriv, this], this⟩

/-- pomozno -/
theorem n2l : Tendsto (fun x : ℝ => (∫ t in (0 : ℝ)..(x ^ 2), exp (-t ^ 2)) / x ^ 2) (𝓝[≠] 0) (𝓝 1) := by
  have h := (hasDerivAt_iff_tendsto_slope.mp (oiaR gc 0 0))
  have hs : Tendsto (fun x : ℝ => x ^ 2) (𝓝[≠] 0) (𝓝[≠] 0) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩
    · have : Tendsto (fun x : ℝ => x ^ 2) (𝓝 0) (𝓝 (0 ^ 2)) := (continuous_pow 2).tendsto 0
      rw [zero_pow two_ne_zero] at this
      exact this.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with x hx using pow_ne_zero 2 hx
  have h2 := h.comp hs
  simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, neg_zero, Real.exp_zero] at h2
  refine h2.congr fun x => ?_
  simp [slope_def_field]

/-- Naloga 2, korak 5: G(0) = 0; količnik odvodov je e^(−x⁴) → 1, zato G(x)/x² → 1.
trditev: UNI-ULFKKT-MAT/doloceni-integral#naloga-2-limita
besedilo: »Limita je oblike $\frac{0}{0}$, ker je $G(0) = 0$. Po L'Hospitalovem pravilu: $\lim_{x \to 0} \frac{G(x)}{x^2} = \lim_{x \to 0} \frac{2x\, e^{-x^4}}{2x} = \lim_{x \to 0} e^{-x^4} = 1$.« -/
theorem naloga2_limita : ∫ t in (0 : ℝ)..((0 : ℝ) ^ 2), exp (-t ^ 2) = 0 ∧
    (∀ x : ℝ, x ≠ 0 → 2 * x * exp (-x ^ 4) / (2 * x) = exp (-x ^ 4)) ∧
    Tendsto (fun x : ℝ => exp (-x ^ 4)) (𝓝[≠] 0) (𝓝 1) ∧
    Tendsto (fun x : ℝ => (∫ t in (0 : ℝ)..(x ^ 2), exp (-t ^ 2)) / x ^ 2) (𝓝[≠] 0) (𝓝 1) := by
  refine ⟨by simp, fun x hx => by field_simp, ?_, n2l⟩
  have : Tendsto (fun x : ℝ => exp (-x ^ 4)) (𝓝 0) (𝓝 (exp (-0 ^ 4))) :=
    (by fun_prop : Continuous fun x : ℝ => exp (-x ^ 4)).tendsto 0
  norm_num at this
  exact this.mono_left nhdsWithin_le_nhds

example := naloga2_limita.2.1 1 one_ne_zero

/-- Naloga 2, odgovor.
trditev: UNI-ULFKKT-MAT/doloceni-integral#naloga-2
besedilo: »Odgovor: $G'(x) = 2x\, e^{-x^4}$, limita je $1$.« -/
theorem naloga2 : (∀ x : ℝ, deriv (fun x => ∫ t in (0 : ℝ)..(x ^ 2), exp (-t ^ 2)) x = 2 * x * exp (-x ^ 4)) ∧
    Tendsto (fun x : ℝ => (∫ t in (0 : ℝ)..(x ^ 2), exp (-t ^ 2)) / x ^ 2) (𝓝[≠] 0) (𝓝 1) := ⟨fun x => (n2 x).deriv, n2l⟩

/-- pomozno -/
theorem n3a {f : ℝ → ℝ} {a b c d m : ℝ} (hac : a ≤ c) (hcd : c < d) (hdb : d ≤ b) (hf : ContinuousOn f (Icc a b))
    (h0 : ∀ x ∈ Icc a b, 0 ≤ f x) (hm : ∀ x ∈ Icc c d, m ≤ f x) :
    ∫ x in c..d, f x ≤ ∫ x in a..b, f x ∧ m * (d - c) ≤ ∫ x in c..d, f x := by
  have i : ∀ p ∈ Icc a b, ∀ q ∈ Icc a b, IntervalIntegrable f volume p q := fun p hp q hq =>
    (hf.mono (ordConnected_Icc.uIcc_subset hp hq)).intervalIntegrable
  have ha : a ∈ Icc a b := ⟨le_rfl, by linarith⟩
  have hb : b ∈ Icc a b := ⟨by linarith, le_rfl⟩
  have hc : c ∈ Icc a b := ⟨hac, by linarith⟩
  have hd : d ∈ Icc a b := ⟨by linarith, hdb⟩
  have p1 := intervalIntegral.integral_nonneg (μ := volume) hac fun x hx => h0 x ⟨hx.1, hx.2.trans hc.2⟩
  have p2 := intervalIntegral.integral_nonneg (μ := volume) hdb fun x hx => h0 x ⟨hd.1.trans hx.1, hx.2⟩
  have e1 := aditivnost (i a ha c hc) (i c hc b hb)
  have e2 := aditivnost (i c hc d hd) (i d hd b hb)
  refine ⟨by linarith, ?_⟩
  have := monotonost hcd.le (intervalIntegrable_const (c := m)) (i c hc d hd) hm
  rwa [intervalIntegral.integral_const, smul_eq_mul, mul_comm] at this

/-- pomozno -/
theorem n3J {f : ℝ → ℝ} {a b c : ℝ} (hab : a < b) (hf : ContinuousOn f (Icc a b)) (hc : c ∈ Icc a b) (h : 0 < f c) :
    ∃ p q, a ≤ p ∧ p < q ∧ q ≤ b ∧ c ∈ Icc p q ∧ ∀ x ∈ Icc p q, f c / 2 < f x := by
  obtain ⟨δ, hδ, H⟩ := Metric.continuousWithinAt_iff.mp (hf c hc) (f c / 2) (by linarith)
  have hk : ∀ x ∈ Icc a b, |x - c| ≤ δ / 2 → f c / 2 < f x := fun x hx hd => by
    have := H hx (by rw [Real.dist_eq]; linarith)
    rw [Real.dist_eq, abs_lt] at this
    linarith [this.1]
  refine ⟨max a (c - δ / 2), min b (c + δ / 2), le_max_left _ _, ?_, min_le_left _ _,
    ⟨max_le hc.1 (by linarith), le_min hc.2 (by linarith)⟩, fun x hx => ?_⟩
  · rcases eq_or_lt_of_le hc.1 with h1 | h1
    · exact max_lt (lt_min hab (by linarith)) (lt_min (by linarith) (by linarith))
    · exact (max_lt h1 (by linarith)).trans_le (le_min hc.2 (by linarith))
  · have l := max_le_iff.mp hx.1
    have r := le_min_iff.mp hx.2
    exact hk x ⟨l.1, r.1⟩ (abs_le.mpr ⟨by linarith [l.2], by linarith [r.2]⟩)

/-- pomozno -/
theorem n3 {f : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hf : ContinuousOn f (Icc a b)) (h0 : ∀ x ∈ Icc a b, 0 ≤ f x)
    (hi : ∫ x in a..b, f x = 0) : ∀ x ∈ Icc a b, f x = 0 := by
  intro c hc
  by_contra hne
  have hp : 0 < f c := lt_of_le_of_ne (h0 c hc) (Ne.symm hne)
  obtain ⟨p, q, h1, h2, h3, -, h5⟩ := n3J hab hf hc hp
  have := n3a h1 h2 h3 hf h0 (fun x hx => (h5 x hx).le)
  nlinarith [this.1, this.2, mul_pos hp (sub_pos.mpr h2)]

/-- Naloga 3, korak 2: iz f(c) > 0 in zveznosti dobimo podinterval J = [p, q] ∋ c z dolžino q − p > 0, na katerem je f > f(c)/2.
trditev: UNI-ULFKKT-MAT/doloceni-integral#naloga-3-interval
besedilo: »Zaradi zveznosti obstaja interval $J \subseteq [a, b]$ z dolžino $\delta > 0$, ki vsebuje $c$ in na katerem je $f(x) > \frac{f(c)}{2}$.« -/
theorem naloga3_interval {f : ℝ → ℝ} {a b c : ℝ} (hab : a < b) (hf : ContinuousOn f (Icc a b)) (hc : c ∈ Icc a b)
    (h : 0 < f c) : ∃ p q, a ≤ p ∧ p < q ∧ q ≤ b ∧ c ∈ Icc p q ∧ ∀ x ∈ Icc p q, f c / 2 < f x := n3J hab hf hc h

example := naloga3_interval (f := exp) (a := 0) (b := 1) (c := 0) zero_lt_one Real.continuous_exp.continuousOn (by simp)
  (Real.exp_pos 0)

/-- Naloga 3, korak 3: ∫ₐᵇ f ≥ ∫_J f ≥ (f(c)/2)·δ > 0, δ = q − p.
trditev: UNI-ULFKKT-MAT/doloceni-integral#naloga-3-ocena
besedilo: »Ker je $f \ge 0$, po aditivnosti in oceni velja $\int_a^b f\, dx \ge \int_J f\, dx \ge \frac{f(c)}{2}\,\delta > 0$, kar nasprotuje predpostavki.« -/
theorem naloga3_ocena {f : ℝ → ℝ} {a b c p q : ℝ} (h1 : a ≤ p) (h2 : p < q) (h3 : q ≤ b) (hf : ContinuousOn f (Icc a b))
    (h0 : ∀ x ∈ Icc a b, 0 ≤ f x) (hc : 0 < f c) (hJ : ∀ x ∈ Icc p q, f c / 2 < f x) :
    ∫ x in p..q, f x ≤ ∫ x in a..b, f x ∧ f c / 2 * (q - p) ≤ ∫ x in p..q, f x ∧ 0 < f c / 2 * (q - p) ∧
      ∫ x in a..b, f x ≠ 0 := by
  have h := n3a h1 h2 h3 hf h0 (fun x hx => (hJ x hx).le)
  have hp : 0 < f c / 2 * (q - p) := mul_pos (by linarith) (sub_pos.mpr h2)
  exact ⟨h.1, h.2, hp, by linarith [h.1, h.2]⟩

example := naloga3_ocena (f := fun _ => 1) (a := 0) (b := 1) (c := 0) (p := 0) (q := 1) le_rfl zero_lt_one le_rfl
  continuousOn_const (fun _ _ => zero_le_one) one_pos (fun _ _ => by norm_num)

/-- Funkcija, ki je 1 le v točki 1. -/
noncomputable def konica (x : ℝ) : ℝ := if x = 1 then 1 else 0

/-- pomozno -/
theorem kon : (∀ x, 0 ≤ konica x) ∧ IntervalIntegrable konica volume 0 2 ∧ ∫ x in (0 : ℝ)..2, konica x = 0 ∧ konica 1 ≠ 0 := by
  have hae : konica =ᵐ[volume] fun _ => (0 : ℝ) := by
    filter_upwards [compl_mem_ae_iff.mpr (measure_singleton (1 : ℝ))] with x hx
    exact ite_eq_right hx
  refine ⟨fun x => by unfold konica; split_ifs <;> norm_num, ?_, ?_, by simp [konica]⟩
  · exact (intervalIntegrable_const (c := (0 : ℝ))).congr_ae (ae_restrict_of_ae hae.symm)
  · rw [intervalIntegral.integral_congr_ae (hae.mono fun x hx _ => hx)]; simp

/-- Riemannove vsote funkcije `konica` gredo proti 0: točka 1 leži v največ dveh podintervalih.
pomozno -/
theorem konica_riemann : RInt konica 0 2 0 := by
  intro ε hε
  refine ⟨ε / 3, by positivity, fun n x ξ _ _ hx hd hξ => ?_⟩
  have m : ∀ i j, i < j → j ≤ n → x i < x j := fun i j hij => by
    induction j, hij using Nat.le_induction with
    | base => exact fun h => hx i h
    | succ j _ ih => exact fun h => (ih (by omega)).trans (hx j h)
  classical
  let A := (Finset.range n).filter fun i => ξ i = 1
  have hs : ∑ i ∈ Finset.range n, konica (ξ i) * (x (i + 1) - x i) = ∑ i ∈ A, (x (i + 1) - x i) := by
    simp only [A, Finset.sum_filter, konica, ite_mul, one_mul, zero_mul]
  have hA : ∀ i ∈ A, i < n ∧ x i ≤ 1 ∧ 1 ≤ x (i + 1) := fun i hi => by
    obtain ⟨h1, h2⟩ := Finset.mem_filter.1 hi
    have h3 := hξ i (Finset.mem_range.1 h1)
    rw [h2] at h3
    exact ⟨Finset.mem_range.1 h1, h3⟩
  have hc : A.card ≤ 2 := by
    rcases A.eq_empty_or_nonempty with h | h
    · simp [h]
    · refine (Finset.card_le_card (t := {A.min' h, A.min' h + 1}) fun j hj => ?_).trans Finset.card_le_two
      have h1 := A.min'_le j hj
      have h2 := hA _ (A.min'_mem h)
      by_contra hne
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hne
      have := m (A.min' h + 1) j (by omega) (hA j hj).1.le
      linarith [(hA j hj).2.1, h2.2.2]
  rw [hs, sub_zero, abs_of_nonneg (Finset.sum_nonneg fun i hi => (sub_pos.2 (hx i (hA i hi).1)).le)]
  have h := Finset.sum_le_card_nsmul A (fun i => x (i + 1) - x i) (ε / 3) fun i hi => (hd i (hA i hi).1).le
  have hc' : (A.card : ℝ) ≤ 2 := by exact_mod_cast hc
  rw [nsmul_eq_mul] at h
  nlinarith

/-- Naloga 3, korak 4: funkcija, ki je 1 le v x = 1, je nenegativna in (Riemannovo) integrabilna z integralom 0, a ni povsod 0.
trditev: UNI-ULFKKT-MAT/doloceni-integral#naloga-3-brez-zveznosti
besedilo: »$f(x) = 0$ za $x \neq 1$ in $f(1) = 1$ na $[0, 2]$ je nenegativna in integrabilna z integralom $0$« -/
theorem naloga3_brez_zveznosti : (∀ x : ℝ, x ≠ 1 → konica x = 0) ∧ konica 1 = 1 ∧ (∀ x, 0 ≤ konica x) ∧
    RInt konica 0 2 0 ∧ IntervalIntegrable konica volume 0 2 ∧ ∫ x in (0 : ℝ)..2, konica x = 0 :=
  ⟨fun _ hx => ite_eq_right hx, ite_eq_left rfl, kon.1, konica_riemann, kon.2.1, kon.2.2.1⟩

example := naloga3_brez_zveznosti.1 0 zero_ne_one

/-- Naloga 3, korak 5: sinus na [0, 2π].
trditev: UNI-ULFKKT-MAT/doloceni-integral#naloga-3-brez-nenegativnosti
besedilo: »Brez nenegativnosti ne velja: $f(x) = \sin x$ je zvezna na $[0, 2\pi]$, $\int_0^{2\pi} \sin x\, dx = 0$, a $f \not\equiv 0$.« -/
theorem naloga3_brez_nenegativnosti : ContinuousOn sin (Icc 0 (2 * π)) ∧ ∫ x in (0 : ℝ)..(2 * π), sin x = 0 ∧
    ∃ x ∈ Icc (0 : ℝ) (2 * π), sin x ≠ 0 :=
  ⟨continuous_sin.continuousOn, sinus_nic.1, π / 2, ⟨by positivity, by linarith [pi_pos]⟩, by simp⟩

/-- Naloga 3, odgovor: za zvezno nenegativno f (a < b) velja, brez zveznosti ali brez nenegativnosti ne.
trditev: UNI-ULFKKT-MAT/doloceni-integral#naloga-3
besedilo: »Odgovor: za zvezne nenegativne funkcije trditev velja, brez katerekoli od obeh predpostavk pa ne.« -/
theorem naloga3 : (∀ (f : ℝ → ℝ) (a b : ℝ), a < b → ContinuousOn f (Icc a b) → (∀ x ∈ Icc a b, 0 ≤ f x) →
      ∫ x in a..b, f x = 0 → ∀ x ∈ Icc a b, f x = 0) ∧
    (∃ f : ℝ → ℝ, RInt f 0 2 0 ∧ IntervalIntegrable f volume 0 2 ∧ (∀ x ∈ Icc (0 : ℝ) 2, 0 ≤ f x) ∧ ∫ x in (0 : ℝ)..2, f x = 0 ∧
      ¬ ∀ x ∈ Icc (0 : ℝ) 2, f x = 0) ∧
    ∃ f : ℝ → ℝ, ContinuousOn f (Icc 0 (2 * π)) ∧ ∫ x in (0 : ℝ)..(2 * π), f x = 0 ∧ ¬ ∀ x ∈ Icc (0 : ℝ) (2 * π), f x = 0 := by
  refine ⟨fun f a b hab hf h0 hi => n3 hab hf h0 hi,
    ⟨konica, konica_riemann, kon.2.1, fun x _ => kon.1 x, kon.2.2.1, fun h => kon.2.2.2 (h 1 (by norm_num))⟩, ⟨sin, ?_⟩⟩
  obtain ⟨h1, h2, x, hx, hne⟩ := naloga3_brez_nenegativnosti
  exact ⟨h1, h2, fun h => hne (h x hx)⟩

example := naloga3.1 (fun _ => 0) 0 1 zero_lt_one continuousOn_const (fun _ _ => le_rfl) (by simp) 0 (by simp)

/-! ## Drugače -/

/-- pomozno -/
theorem fk (t : ℝ) : HasDerivAt (fun t : ℝ => 3 * t ^ 2 - t ^ 3 / 3) (6 * t - t ^ 2) t :=
  (((hasDerivAt_pow 2 t).const_mul 3).fun_sub ((hasDerivAt_pow 3 t).div_const 3)).congr_deriv (by norm_num; ring)

/-- AUC = 108 − 72 = 36, povprečna koncentracija 36/6 = 6.
trditev: UNI-ULFKKT-MAT/doloceni-integral#farmakokinetika
besedilo: »$$\mathrm{AUC} = \int_0^6 (6t - t^2)\, dt = \Big[3t^2 - \frac{t^3}{3}\Big]_0^6 = 108 - 72 = 36\,\mathrm{mg\,h/L}, \qquad \bar c = \frac{36}{6} = 6\,\mathrm{mg/L},$$« -/
theorem farmakokinetika : ∫ t in (0 : ℝ)..6, (6 * t - t ^ 2) = (3 * 6 ^ 2 - 6 ^ 3 / 3) - (3 * 0 ^ 2 - 0 ^ 3 / 3) ∧
    ((3 : ℝ) * 6 ^ 2 - 6 ^ 3 / 3) - (3 * 0 ^ 2 - 0 ^ 3 / 3) = 108 - 72 ∧ (108 : ℝ) - 72 = 36 ∧
    1 / (6 - 0) * ∫ t in (0 : ℝ)..6, (6 * t - t ^ 2) = 36 / 6 ∧ (36 : ℝ) / 6 = 6 := by
  rw [nl fk (by fun_prop)]; norm_num

/-- Največja koncentracija je c(3) = 9.
trditev: UNI-ULFKKT-MAT/doloceni-integral#najvecja-koncentracija
besedilo: »največja koncentracija pa je $c(3) = 9\,\mathrm{mg/L}$.« -/
theorem najvecja_koncentracija : 6 * (3 : ℝ) - 3 ^ 2 = 9 ∧ ∀ t : ℝ, 6 * t - t ^ 2 ≤ 9 :=
  ⟨by norm_num, fun t => by nlinarith [sq_nonneg (t - 3)]⟩

/-- Delo pri izotermni razširitvi W = nRT ln(V₂/V₁) (V₁, V₂ > 0); 8,314·1·300·ln 2 ≈ 1729.
trditev: UNI-ULFKKT-MAT/doloceni-integral#delo-plina
besedilo: »**Delo plina.** Pri izotermni razširitvi idealnega plina je $p = \frac{nRT}{V}$ in $W = \int_{V_1}^{V_2} p\, dV = nRT \ln\frac{V_2}{V_1}$. Za $n = 1\,\mathrm{mol}$, $T = 300\,\mathrm{K}$ in podvojitev prostornine je $W = 8{,}314\,\mathrm{J/(mol\,K)} \cdot 1\,\mathrm{mol} \cdot 300\,\mathrm{K} \cdot \ln 2 \approx 1729\,\mathrm{J}$.« -/
theorem delo_plina {V₁ V₂ : ℝ} (h1 : 0 < V₁) (h2 : 0 < V₂) (n R T : ℝ) :
    ∫ V in V₁..V₂, n * R * T / V = n * R * T * log (V₂ / V₁) ∧ 2 * V₁ / V₁ = 2 ∧
    |8.314 * 1 * 300 * log 2 - 1729| < 0.5 := by
  refine ⟨?_, by field_simp, ?_⟩
  · rw [← integral_one_div_of_pos h1 h2, ← intervalIntegral.integral_const_mul]
    exact intervalIntegral.integral_congr fun x _ => by ring
  · have a := Real.log_two_gt_d9
    have b := Real.log_two_lt_d9
    rw [abs_lt]; constructor <;> linarith

example := delo_plina (V₁ := 1) (V₂ := 2) one_pos two_pos 1 1 1

/-- Korak za korakom 1: delilne točke 0 + i·0,25.
trditev: UNI-ULFKKT-MAT/doloceni-integral#riemann-delitev
besedilo: »**Delitev.** $\Delta x = \frac{1 - 0}{4} = 0{,}25$; delilne točke so $0$; $0{,}25$; $0{,}5$; $0{,}75$; $1$.« -/
theorem riemann_delitev : ((1 : ℝ) - 0) / 4 = 0.25 ∧ (List.range 5).map (fun i => (i : ℚ) * 0.25) = [0, 0.25, 0.5, 0.75, 1] := by
  norm_num [List.range_succ]

/-- Korak za korakom 2: leva vsota.
trditev: UNI-ULFKKT-MAT/doloceni-integral#leva-vsota
besedilo: »**Leva vsota** (višina v levem krajišču): $0{,}25 \cdot (0^2 + 0{,}25^2 + 0{,}5^2 + 0{,}75^2) = 0{,}25 \cdot 0{,}875 = 0{,}21875$.« -/
theorem leva_vsota : ∑ i ∈ Finset.range 4, ((i : ℝ) * 0.25) ^ 2 * 0.25 = 0.25 * (0 ^ 2 + 0.25 ^ 2 + 0.5 ^ 2 + 0.75 ^ 2) ∧
    (0.25 : ℝ) * (0 ^ 2 + 0.25 ^ 2 + 0.5 ^ 2 + 0.75 ^ 2) = 0.25 * 0.875 ∧ (0.25 : ℝ) * 0.875 = 0.21875 := by
  norm_num [Finset.sum_range_succ]

/-- Korak za korakom 3: desna vsota.
trditev: UNI-ULFKKT-MAT/doloceni-integral#desna-vsota
besedilo: »**Desna vsota:** $0{,}25 \cdot (0{,}25^2 + 0{,}5^2 + 0{,}75^2 + 1^2) = 0{,}25 \cdot 1{,}875 = 0{,}46875$.« -/
theorem desna_vsota : ∑ i ∈ Finset.range 4, (((i : ℝ) + 1) * 0.25) ^ 2 * 0.25 =
      0.25 * (0.25 ^ 2 + 0.5 ^ 2 + 0.75 ^ 2 + 1 ^ 2) ∧
    (0.25 : ℝ) * (0.25 ^ 2 + 0.5 ^ 2 + 0.75 ^ 2 + 1 ^ 2) = 0.25 * 1.875 ∧ (0.25 : ℝ) * 1.875 = 0.46875 := by
  norm_num [Finset.sum_range_succ]

/-- Korak za korakom 4: vsota s sredinami.
trditev: UNI-ULFKKT-MAT/doloceni-integral#sredinska-vsota
besedilo: »**Vsota s sredinami** ($0{,}125$; $0{,}375$; $0{,}625$; $0{,}875$): $0{,}25 \cdot (0{,}015625 + 0{,}140625 + 0{,}390625 + 0{,}765625) = 0{,}25 \cdot 1{,}3125 = 0{,}328125$.« -/
theorem sredinska_vsota : ∑ i ∈ Finset.range 4, (((i : ℝ) + 0.5) * 0.25) ^ 2 * 0.25 =
      0.25 * (0.015625 + 0.140625 + 0.390625 + 0.765625) ∧
    (0.125 : ℝ) ^ 2 = 0.015625 ∧ (0.375 : ℝ) ^ 2 = 0.140625 ∧ (0.625 : ℝ) ^ 2 = 0.390625 ∧ (0.875 : ℝ) ^ 2 = 0.765625 ∧
    (0.25 : ℝ) * (0.015625 + 0.140625 + 0.390625 + 0.765625) = 0.25 * 1.3125 ∧ (0.25 : ℝ) * 1.3125 = 0.328125 := by
  norm_num [Finset.sum_range_succ]

/-- pomozno -/
theorem dx3 (x : ℝ) : HasDerivAt (fun x : ℝ => x ^ 3 / 3) (x ^ 2) x :=
  ((hasDerivAt_pow 3 x).div_const 3).congr_deriv (by norm_num)

/-- Korak za korakom 5: ∫₀¹ x² dx = 1/3 ≈ 0,33333.
trditev: UNI-ULFKKT-MAT/doloceni-integral#natancna-vrednost
besedilo: »**Natančno** po Newton-Leibnizu: $\Big[\frac{x^3}{3}\Big]_0^1 = \frac{1}{3} \approx 0{,}33333$.« -/
theorem natancna_vrednost : ∫ x in (0 : ℝ)..1, x ^ 2 = 1 ^ 3 / 3 - 0 ^ 3 / 3 ∧ (1 : ℝ) ^ 3 / 3 - 0 ^ 3 / 3 = 1 / 3 ∧
    |(1 : ℝ) / 3 - 0.33333| < 0.000005 := by
  refine ⟨nl dx3 (by fun_prop) 0 1, by norm_num, by rw [abs_lt]; constructor <;> norm_num⟩

/-- Korak za korakom 6: leva < 1/3 < desna, x² na [0, 1] narašča, sredinska se razlikuje za ≈ 0,0052.
trditev: UNI-ULFKKT-MAT/doloceni-integral#primerjava-vsot
besedilo: »Leva vsota je prenizka, desna previsoka (funkcija narašča). Vsota s sredinami se razlikuje le za približno $0{,}0052$.« -/
theorem primerjava_vsot : (0.21875 : ℝ) < 1 / 3 ∧ (1 : ℝ) / 3 < 0.46875 ∧ StrictMonoOn (fun x : ℝ => x ^ 2) (Icc 0 1) ∧
    |(|(1 : ℝ) / 3 - 0.328125|) - 0.0052| < 0.00005 := by
  refine ⟨by norm_num, by norm_num, fun x hx y _ hxy => pow_lt_pow_left₀ hxy hx.1 two_ne_zero, ?_⟩
  rw [abs_of_pos (by norm_num : (0 : ℝ) < 1 / 3 - 0.328125), abs_lt]; constructor <;> norm_num

open Classical in
/-- Dirichletova funkcija. -/
noncomputable def dirichlet (x : ℝ) : ℝ := if ∃ q : ℚ, (q : ℝ) = x then 1 else 0

/-- Dirichletova funkcija: v vsakem podintervalu so racionalna in iracionalna števila; za vsako delitev [0, 1] je vsota pri racionalnih ξᵢ (zgornja) 1, pri iracionalnih (spodnja) 0; D ni integrabilna.
trditev: UNI-ULFKKT-MAT/doloceni-integral#dirichlet
besedilo: »zato je za vsako delitev $[0, 1]$ spodnja vsota $0$, zgornja pa $1$. Vsote se ne približajo, zato $D$ ni integrabilna v Riemannovem smislu.« -/
theorem dirichlet_ni : (∀ (n : ℕ) (x : ℕ → ℝ), x 0 = 0 → x n = 1 → (∀ i < n, x i < x (i + 1)) →
      (∃ ξ : ℕ → ℝ, (∀ i < n, ξ i ∈ Icc (x i) (x (i + 1)) ∧ dirichlet (ξ i) = 1) ∧
        ∑ i ∈ Finset.range n, dirichlet (ξ i) * (x (i + 1) - x i) = 1) ∧
      ∃ ξ : ℕ → ℝ, (∀ i < n, ξ i ∈ Icc (x i) (x (i + 1)) ∧ dirichlet (ξ i) = 0) ∧
        ∑ i ∈ Finset.range n, dirichlet (ξ i) * (x (i + 1) - x i) = 0) ∧
    (∀ x, 0 ≤ dirichlet x ∧ dirichlet x ≤ 1) ∧ ¬ ∃ I, RInt dirichlet 0 1 I := by
  have key : ∀ (n : ℕ) (x : ℕ → ℝ), x 0 = 0 → x n = 1 → (∀ i < n, x i < x (i + 1)) →
      (∃ ξ : ℕ → ℝ, (∀ i < n, ξ i ∈ Icc (x i) (x (i + 1)) ∧ dirichlet (ξ i) = 1) ∧
        ∑ i ∈ Finset.range n, dirichlet (ξ i) * (x (i + 1) - x i) = 1) ∧
      ∃ ξ : ℕ → ℝ, (∀ i < n, ξ i ∈ Icc (x i) (x (i + 1)) ∧ dirichlet (ξ i) = 0) ∧
        ∑ i ∈ Finset.range n, dirichlet (ξ i) * (x (i + 1) - x i) = 0 := by
    intro n x x0 xn hx
    have h1 : ∀ i, ∃ y : ℝ, i < n → y ∈ Icc (x i) (x (i + 1)) ∧ dirichlet y = 1 := fun i => by
      by_cases hi : i < n
      · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (hx i hi)
        exact ⟨q, fun _ => ⟨⟨hq1.le, hq2.le⟩, ite_eq_left ⟨q, rfl⟩⟩⟩
      · exact ⟨0, fun h => absurd h hi⟩
    have h2 : ∀ i, ∃ y : ℝ, i < n → y ∈ Icc (x i) (x (i + 1)) ∧ dirichlet y = 0 := fun i => by
      by_cases hi : i < n
      · obtain ⟨r, hr, hr1, hr2⟩ := exists_irrational_btwn (hx i hi)
        exact ⟨r, fun _ => ⟨⟨hr1.le, hr2.le⟩, ite_eq_right fun ⟨q, hq⟩ => hr ⟨q, hq⟩⟩⟩
      · exact ⟨0, fun h => absurd h hi⟩
    choose ξ hξ using h1
    choose η hη using h2
    refine ⟨⟨ξ, hξ, ?_⟩, η, hη, ?_⟩
    · rw [Finset.sum_congr rfl fun i hi => by rw [(hξ i (Finset.mem_range.mp hi)).2, one_mul], Finset.sum_range_sub,
        x0, xn, sub_zero]
    · exact Finset.sum_eq_zero fun i hi => by rw [(hη i (Finset.mem_range.mp hi)).2, zero_mul]
  refine ⟨key, fun x => by unfold dirichlet; split_ifs <;> norm_num, ?_⟩
  rintro ⟨I, hI⟩
  obtain ⟨δ, hδ, H⟩ := hI (1 / 2) (by norm_num)
  obtain ⟨n, x, x0, xn, hx, hd, -⟩ := fina_delitev zero_lt_one hδ
  obtain ⟨⟨ξ, hξ, s1⟩, η, hη, s0⟩ := key n x x0 xn hx
  have a := H n x ξ x0 xn hx hd fun i hi => (hξ i hi).1
  have b := H n x η x0 xn hx hd fun i hi => (hη i hi).1
  rw [s1, abs_lt] at a
  rw [s0, abs_lt] at b
  linarith [a.2, b.1]

example := dirichlet_ni.1 1 (fun i => i) (by simp) (by simp) (fun i _ => by simp)

/-- Posplošena integrala: ∫₁ᵇ dx/x² → 1, ∫₁ᵇ dx/x = ln b → ∞.
trditev: UNI-ULFKKT-MAT/doloceni-integral#posploseni-integral
besedilo: »**Posplošeni integral.** Če je meja neskončna ali integrand ni omejen, integral definiramo z limito, npr. $\int_1^\infty \frac{dx}{x^2} = \lim_{b \to \infty} \Big[-\frac{1}{x}\Big]_1^b = 1$. Integral $\int_1^\infty \frac{dx}{x}$ pa divergira, ker gre $\ln b \to \infty$.« -/
theorem posploseni_integral : (∀ b : ℝ, 0 < b → ∫ x in (1 : ℝ)..b, 1 / x ^ 2 = -(1 / b) - -(1 / 1)) ∧
    Tendsto (fun b : ℝ => ∫ x in (1 : ℝ)..b, 1 / x ^ 2) atTop (𝓝 1) ∧
    (∀ b : ℝ, 0 < b → ∫ x in (1 : ℝ)..b, 1 / x = log b) ∧
    Tendsto (fun b : ℝ => ∫ x in (1 : ℝ)..b, 1 / x) atTop atTop := by
  have k : ∀ b : ℝ, 0 < b → ∫ x in (1 : ℝ)..b, 1 / x ^ 2 = -(1 / b) - -(1 / 1) := fun b hb => by
    rw [inv2 one_pos hb]; ring
  have l : ∀ b : ℝ, 0 < b → ∫ x in (1 : ℝ)..b, 1 / x = log b := fun b hb => by
    rw [integral_one_div_of_pos one_pos hb, div_one]
  refine ⟨k, ?_, l, ?_⟩
  · have h : Tendsto (fun b : ℝ => 1 - b⁻¹) atTop (𝓝 (1 - 0)) := tendsto_const_nhds.sub tendsto_inv_atTop_zero
    rw [sub_zero] at h
    refine h.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with b hb
    rw [k b hb, one_div]; ring
  · refine tendsto_log_atTop.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with b hb
    exact (l b hb).symm

example := posploseni_integral.1 1 one_pos
example := posploseni_integral.2.2.1 1 one_pos

/-! ## Preveri se -/

/-- Preveri se 1: na [0, 2π] je integral 0, na [0, π] je sinus nenegativen (v notranjosti pozitiven).
trditev: UNI-ULFKKT-MAT/doloceni-integral#kviz-sinus-napacno
besedilo: »To velja na $[0, 2\pi]$; na $[0, \pi]$ je sinus ves nad osjo, zato se nič ne izniči.« -/
theorem kviz_sinus_napacno : ∫ x in (0 : ℝ)..(2 * π), sin x = 0 ∧ ∀ x ∈ Ioo (0 : ℝ) π, 0 < sin x :=
  ⟨sinus_nic.1, fun _ hx => sin_pos_of_mem_Ioo hx⟩

example := kviz_sinus_napacno.2 (π / 2) ⟨by positivity, by linarith [pi_pos]⟩

/-- Preveri se 1: −cos π = 1, F(0) = −cos 0 = −1.
trditev: UNI-ULFKKT-MAT/doloceni-integral#kviz-sinus-meja
besedilo: »Vstavil si le zgornjo mejo, $-\cos\pi = 1$, in pozabil odšteti $F(0) = -\cos 0 = -1$.« -/
theorem kviz_sinus_meja : -cos π = 1 ∧ -cos 0 = -1 := by simp

/-- Preveri se 1: ∫₀^π sin x dx = 2.
trditev: UNI-ULFKKT-MAT/doloceni-integral#kviz-sinus
besedilo: »$\Big[-\cos x\Big]_0^{\pi} = -\cos\pi + \cos 0 = 1 + 1 = 2$.« -/
theorem kviz_sinus : ∫ x in (0 : ℝ)..π, sin x = -cos π + cos 0 ∧ -cos π + cos 0 = 1 + 1 ∧ (1 : ℝ) + 1 = 2 := by
  rw [int_sin]; norm_num

/-- Preveri se 2: odvod integrala s spremenljivo zgornjo mejo je integrand pri tej meji; tu e^(x²).
trditev: UNI-ULFKKT-MAT/doloceni-integral#kviz-odvod
besedilo: »Po osnovnem izreku analize je odvod integrala s spremenljivo zgornjo mejo enak integrandu pri tej meji.« -/
theorem kviz_odvod : (∀ f : ℝ → ℝ, Continuous f → ∀ a x, deriv (fun x => ∫ t in a..x, f t) x = f x) ∧
    ∀ x : ℝ, deriv (fun x => ∫ t in (0 : ℝ)..x, exp (t ^ 2)) x = exp (x ^ 2) :=
  ⟨fun _ hf a x => (oiaR hf a x).deriv, fun x => (oiaR (by fun_prop) 0 x).deriv⟩

example := kviz_odvod.1 cos continuous_cos 0 1

/-- pomozno -/
theorem dex (x : ℝ) : HasDerivAt (fun x : ℝ => exp (x ^ 2)) (2 * x * exp (x ^ 2)) x :=
  (dsq x).exp.congr_deriv (mul_comm _ _)

/-- Preveri se 2: odvod e^(x²) je 2x e^(x²).
trditev: UNI-ULFKKT-MAT/doloceni-integral#kviz-odvod-napacno
besedilo: »To je odvod funkcije $e^{x^2}$ po verižnem pravilu« -/
theorem kviz_odvod_napacno (x : ℝ) : deriv (fun x : ℝ => exp (x ^ 2)) x = 2 * x * exp (x ^ 2) := (dex x).deriv

/-- Preveri se 2: e^(t²) ni svoja primitivna funkcija, njen odvod je 2t e^(t²).
trditev: UNI-ULFKKT-MAT/doloceni-integral#kviz-odvod-primitivna
besedilo: »Tako bi bilo, če bi bila $e^{t^2}$ primitivna funkcija integranda; ni, njen odvod je $2t e^{t^2}$.« -/
theorem kviz_odvod_primitivna : (∀ t : ℝ, deriv (fun t : ℝ => exp (t ^ 2)) t = 2 * t * exp (t ^ 2)) ∧
    ¬ ∀ t : ℝ, HasDerivAt (fun t : ℝ => exp (t ^ 2)) (exp (t ^ 2)) t := by
  refine ⟨fun t => (dex t).deriv, fun h => ?_⟩
  have := (h 0).unique (dex 0)
  norm_num at this

/-- Preveri se 3: ∫₀³ x² dx = 27/3 = 9, povprečje 9/3 = 3.
trditev: UNI-ULFKKT-MAT/doloceni-integral#kviz-povprecje
besedilo: »$\int_0^3 x^2\, dx = \frac{27}{3} = 9$, deljeno z dolžino intervala $3$ da $3$.« -/
theorem kviz_povprecje : ∫ x in (0 : ℝ)..3, x ^ 2 = 27 / 3 ∧ (27 : ℝ) / 3 = 9 ∧
    1 / (3 - 0) * ∫ x in (0 : ℝ)..3, x ^ 2 = 3 := by
  rw [nl dx3 (by fun_prop)]; norm_num

/-- Preveri se 3: povprečje krajišč (0 + 9)/2 = 4,5 ni povprečna vrednost 3.
trditev: UNI-ULFKKT-MAT/doloceni-integral#kviz-povprecje-krajisci
besedilo: »To je povprečje vrednosti v krajiščih $\frac{0 + 9}{2}$; za ukrivljen graf to ni povprečna vrednost funkcije.« -/
theorem kviz_povprecje_krajisci : ((0 : ℝ) ^ 2 + 3 ^ 2) / 2 = (0 + 9) / 2 ∧ ((0 : ℝ) + 9) / 2 = 4.5 ∧
    1 / (3 - 0) * ∫ x in (0 : ℝ)..3, x ^ 2 ≠ (0 + 9) / 2 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  rw [kviz_povprecje.2.2]; norm_num

/-- pomozno -/
theorem dx4 (x : ℝ) : HasDerivAt (fun x : ℝ => x ^ 4 / 4) (x ^ 3) x :=
  ((hasDerivAt_pow 4 x).div_const 4).congr_deriv (by norm_num)

/-- pomozno -/
theorem kub_abs : ∫ x in (-1 : ℝ)..0, |x ^ 3| = 1 / 4 ∧ ∫ x in (0 : ℝ)..1, |x ^ 3| = 1 / 4 := by
  constructor
  · rw [intervalIntegral.integral_congr (g := fun x => -x ^ 3) fun x hx => ?_, intervalIntegral.integral_neg,
      nl dx4 (by fun_prop)]
    · norm_num
    · rw [uIcc_of_le (by norm_num)] at hx
      exact abs_of_nonpos (by nlinarith [hx.2, sq_nonneg x])
  · rw [intervalIntegral.integral_congr (g := fun x => x ^ 3) fun x hx => ?_, nl dx4 (by fun_prop)]
    · norm_num
    · rw [uIcc_of_le (by norm_num)] at hx
      exact abs_of_nonneg (pow_nonneg hx.1 3)

/-- Preveri se 4: ploščina na [0, 1] je 1/4, na [−1, 0] enako.
trditev: UNI-ULFKKT-MAT/doloceni-integral#kviz-kub-pol
besedilo: »To je ploščina le na $[0, 1]$; enako velik del na $[-1, 0]$ si izpustil.« -/
theorem kviz_kub_pol : ∫ x in (0 : ℝ)..1, |x ^ 3| = 1 / 4 ∧ ∫ x in (-1 : ℝ)..0, |x ^ 3| = 1 / 4 := ⟨kub_abs.2, kub_abs.1⟩

/-- Preveri se 4: ∫₋₁¹ x³ dx = 0, ploščina 2·1/4 = 1/2.
trditev: UNI-ULFKKT-MAT/doloceni-integral#kviz-kub
besedilo: »$\int_{-1}^{1} x^3\, dx = 0$, ker se dela s predznakoma izničita. Ploščina je $2 \int_0^1 x^3\, dx = 2 \cdot \frac{1}{4} = \frac{1}{2}$.« -/
theorem kviz_kub : ∫ x in (-1 : ℝ)..1, x ^ 3 = 0 ∧ ∫ x in (-1 : ℝ)..1, |x ^ 3| = 2 * ∫ x in (0 : ℝ)..1, x ^ 3 ∧
    2 * ∫ x in (0 : ℝ)..1, x ^ 3 = 2 * (1 / 4) ∧ (2 : ℝ) * (1 / 4) = 1 / 2 := by
  have c : Continuous fun x : ℝ => |x ^ 3| := by fun_prop
  have e : ∫ x in (0 : ℝ)..1, x ^ 3 = 1 / 4 := by rw [nl dx4 (by fun_prop)]; norm_num
  refine ⟨by rw [nl dx4 (by fun_prop)]; norm_num, ?_, by rw [e], by norm_num⟩
  rw [aditivnost (c.intervalIntegrable (-1) 0) (c.intervalIntegrable 0 1), kub_abs.1, kub_abs.2, e]; norm_num

end Evklid.Lekcije.UNI_ULFKKT_MAT.DoloceniIntegral
