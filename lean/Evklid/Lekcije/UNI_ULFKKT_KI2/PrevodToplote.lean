/-
vir: content/lessons/UNI-ULFKKT-KI2/prevod-toplote.md
sha256: 5d8000b291da2c2f90dc6b0b88cdd4ff8dd7afa13ef7230b9d367b53c69fac72
Model: količine so realna števila v osnovnih enotah SI, temperature so v °C ali K (nastopajo le razlike). Fourierov zakon in bilanca v stacionarnem stanju brez virov (skozi vsak presek
oziroma plašč teče isti toplotni tok) sta predpostavki struktur `Ravna`, `Valj` in `Krogla`; stalni tok, linearni, logaritemski in 1/r profil ter toplotni upori so iz njiju izpeljani.
Plasti v stiku imajo skupno temperaturo na stiku (tesen stik, brez kontaktnega upora). »≈« so meje pol enote zadnjega zapisanega mesta, »okoli« in računi z zaokroženimi vmesnimi
vrednostmi pa meje, ki jih izrek zapiše.
Ni v Leanu: Fourierov zakon kot izkustveno dejstvo, definicije pojmov z enotami, zaščitena vroča plošča, velikostni redi prevodnosti, kontaktni upor, prevod v anizotropnih snoveh, segrevanje
(formula ravne stene v nestacionarnem stanju), toplotna enačba v prostoru, položaj najvišje temperature pri virih (velja le, če se temperaturi površin ne razlikujeta preveč), Fickov
zakon kot dejstvo, liofilizacija, hipotermija, postopek, risbi, besedila nalog, navodila.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_ULFKKT_KI2.PrevodToplote

open Real Set Finset

/-! ## Orodje: števila -/

/-- pomozno -/
theorem pi_meji : 3.141592 < π ∧ π < 3.141593 := ⟨pi_gt_d6, pi_lt_d6⟩
/-- pomozno -/
theorem ulomek {x y : ℝ} (hy : 0 < y) (a e : ℝ) (h1 : (a - e) * y ≤ x) (h2 : x ≤ (a + e) * y) : |x / y - a| ≤ e := by
  rw [abs_le]
  have := (le_div_iff₀ hy).2 h1; have := (div_le_iff₀ hy).2 h2
  constructor <;> linarith
/-- pomozno -/
theorem meja {x a e : ℝ} (h1 : a - e ≤ x) (h2 : x ≤ a + e) : |x - a| ≤ e := abs_le.2 ⟨by linarith, by linarith⟩
/-- pomozno -/
theorem ln12 : 0.18232 < log 1.2 ∧ log 1.2 < 0.182323 := by
  have h := abs_le.1 (abs_log_sub_add_sum_range_le (x := 1 / 6) (by rw [abs_lt]; constructor <;> norm_num) 8)
  have e : log (1 - 1 / 6) = -log 1.2 := by rw [← log_inv]; norm_num
  rw [e, abs_of_pos (by norm_num : (0 : ℝ) < 1 / 6)] at h
  norm_num [Finset.sum_range_succ] at h ⊢
  constructor <;> linarith [h.1, h.2]
/-- pomozno -/
theorem ln73 : 0.84729 < log (7 / 3) ∧ log (7 / 3) < 0.84731 := by
  have h := abs_le.1 (abs_log_sub_add_sum_range_le (x := 1 / 7) (by rw [abs_lt]; constructor <;> norm_num) 8)
  have e : log (1 - 1 / 7) = log 2 - log (7 / 3) := by rw [← log_div (by norm_num) (by norm_num)]; norm_num
  rw [e, abs_of_pos (by norm_num : (0 : ℝ) < 1 / 7)] at h
  have h1 := log_two_gt_d9; have h2 := log_two_lt_d9
  norm_num [Finset.sum_range_succ] at h h1 h2 ⊢
  constructor <;> linarith [h.1, h.2]
/-- pomozno -/
theorem exp_meji : 3.468 < exp 1.2438 ∧ exp 1.2442 < 3.472 := by
  have a := exp_one_gt_d9; have b := exp_one_lt_d9
  have c := sum_le_exp_of_nonneg (x := 0.2438) (by norm_num) 5
  have d := exp_bound' (x := 0.2442) (by norm_num) (by norm_num) (n := 5) (by norm_num)
  norm_num [Finset.sum_range_succ, Nat.factorial] at a b c d ⊢
  constructor
  · rw [show (6219 / 5000 : ℝ) = 1 + 1219 / 5000 by norm_num, exp_add]; nlinarith
  · rw [show (6221 / 5000 : ℝ) = 1 + 1221 / 5000 by norm_num, exp_add]
    have := exp_pos (1221 / 5000 : ℝ); nlinarith

/-- Funkciji z istim odvodom v notranjosti intervala se razlikujeta za konstanto.
pomozno -/
theorem ista {f G d : ℝ → ℝ} {a b : ℝ} (hf : ContinuousOn f (Icc a b)) (hG : ContinuousOn G (Icc a b)) (h : ∀ t ∈ Ioo a b, HasDerivAt f (d t) t)
    (k : ∀ t ∈ Ioo a b, HasDerivAt G (d t) t) (t : ℝ) (ht : t ∈ Icc a b) : f t - G t = f a - G a := by
  rcases eq_or_lt_of_le ht.1 with l | l
  · rw [← l]
  · obtain ⟨c, hc, e⟩ := exists_hasDerivAt_eq_slope (fun u => f u - G u) (fun _ => 0) l ((hf.sub hG).mono (Icc_subset_Icc le_rfl ht.2))
      fun u hu => ((h u ⟨hu.1, hu.2.trans_le ht.2⟩).sub (k u ⟨hu.1, hu.2.trans_le ht.2⟩)).congr_deriv (sub_self _)
    have := sub_pos.2 l
    rw [eq_comm, div_eq_iff this.ne', zero_mul] at e
    linarith

/-! ## Orodje: ravna, valjasta in krogelna plast -/

/-- Ravna plast debeline d s stalno prevodnostjo k (= λ) in ploščino A: T(x) je temperatura, q(x) gostota toka; Fourierov zakon v notranjosti in bilanca (v vsako plast vstopi toliko
toplote, kot iz nje izstopi). -/
structure Ravna (k A d T₁ T₂ : ℝ) (T q : ℝ → ℝ) : Prop where
  prevodnost : 0 < k
  ploscina : 0 < A
  debelina : 0 < d
  zvezna : ContinuousOn T (Icc 0 d)
  fourier : ∀ x ∈ Ioo 0 d, ∃ s, HasDerivAt T s x ∧ q x = -k * s
  bilanca : ∀ a ∈ Icc 0 d, ∀ b ∈ Icc 0 d, q a * A = q b * A
  prva : T 0 = T₁
  druga : T d = T₂

/-- pomozno -/
theorem ravna {k A d T₁ T₂ : ℝ} {T q : ℝ → ℝ} (c : Ravna k A d T₁ T₂ T q) : ∀ x ∈ Icc 0 d, q x = q 0 ∧ T x = T₁ - q 0 / k * x ∧ q 0 = k * (T₁ - T₂) / d := by
  have h0 : (0 : ℝ) ∈ Icc 0 d := ⟨le_rfl, c.debelina.le⟩
  have hk := c.prevodnost.ne'; have hd := c.debelina.ne'
  have e : ∀ x ∈ Icc 0 d, q x = q 0 := fun x hx => mul_right_cancel₀ c.ploscina.ne' (c.bilanca x hx 0 h0)
  have D : ∀ x ∈ Ioo 0 d, HasDerivAt T (-(q 0 / k)) x := fun x hx => by
    obtain ⟨s, h, f⟩ := c.fourier x hx
    refine h.congr_deriv ?_
    rw [← e x (Ioo_subset_Icc_self hx), f]; field_simp
  have L : ∀ x ∈ Icc 0 d, T x = T₁ - q 0 / k * x := fun x hx => by
    have := ista (G := fun x => -(q 0 / k) * x) c.zvezna (by fun_prop) D (fun x _ => by simpa using (hasDerivAt_id' x).const_mul (-(q 0 / k))) x hx
    rw [c.prva] at this; linarith
  have E : q 0 = k * (T₁ - T₂) / d := by
    have := L d ⟨c.debelina.le, le_rfl⟩
    rw [← c.druga, this]; field_simp; ring
  exact fun x hx => ⟨e x hx, L x hx, E⟩

/-- Padec temperature na ravni plasti je tok krat upor d/(kA).
pomozno -/
theorem ravna_R {k A d T₁ T₂ : ℝ} {T q : ℝ → ℝ} (c : Ravna k A d T₁ T₂ T q) : T₁ - T₂ = q 0 * A * (d / (k * A)) ∧ q 0 * A = k * A / d * (T₁ - T₂) := by
  have hk := c.prevodnost.ne'; have hd := c.debelina.ne'; have hA := c.ploscina.ne'
  rw [(ravna c 0 ⟨le_rfl, c.debelina.le⟩).2.2]; constructor <;> field_simp

/-- pomozno -/
theorem ravna_zgled {k A d : ℝ} (T₁ T₂ : ℝ) (hk : 0 < k) (hA : 0 < A) (hd : 0 < d) : Ravna k A d T₁ T₂ (fun x => T₁ - (T₁ - T₂) / d * x) (fun _ => k * (T₁ - T₂) / d) where
  prevodnost := hk
  ploscina := hA
  debelina := hd
  zvezna := by fun_prop
  fourier x _ := ⟨-((T₁ - T₂) / d), by simpa using ((hasDerivAt_id' x).const_mul ((T₁ - T₂) / d)).const_sub T₁, by ring⟩
  bilanca _ _ _ _ := rfl
  prva := by ring
  druga := by field_simp; ring

/-- Valjasta plast med polmeroma r₁ < r₂ in dolžine L: skozi vsak plašč s ploščino 2πrL teče isti tok F (= Φ). -/
structure Valj (k L r₁ r₂ T₁ T₂ : ℝ) (T : ℝ → ℝ) (F : ℝ) : Prop where
  prevodnost : 0 < k
  dolzina : 0 < L
  notranji : 0 < r₁
  zunanji : r₁ < r₂
  zvezna : ContinuousOn T (Icc r₁ r₂)
  fourier : ∀ r ∈ Ioo r₁ r₂, ∃ s, HasDerivAt T s r ∧ F = -k * (2 * π * r * L) * s
  prva : T r₁ = T₁
  druga : T r₂ = T₂

/-- Upor valjaste plasti. -/
noncomputable def Rc (k L r₁ r₂ : ℝ) : ℝ := log (r₂ / r₁) / (2 * π * k * L)

/-- pomozno -/
theorem valj_odvod {k L r₁ r₂ T₁ T₂ F : ℝ} {T : ℝ → ℝ} (c : Valj k L r₁ r₂ T₁ T₂ T F) : ∀ r ∈ Ioo r₁ r₂, HasDerivAt T (-(F / (2 * π * k * L)) / r) r := fun r hr => by
  obtain ⟨s, h, e⟩ := c.fourier r hr
  have h1 := c.prevodnost.ne'; have h2 := c.dolzina.ne'; have h3 := (c.notranji.trans hr.1).ne'; have h4 := pi_pos.ne'
  refine h.congr_deriv ?_
  rw [e]; field_simp

/-- pomozno -/
theorem valj_profil {k L r₁ r₂ T₁ T₂ F : ℝ} {T : ℝ → ℝ} (c : Valj k L r₁ r₂ T₁ T₂ T F) : ∀ r ∈ Icc r₁ r₂, T r = T₁ - F / (2 * π * k * L) * log (r / r₁) := fun r hr => by
  have h0 := c.notranji
  have g : ContinuousOn (fun r => -(F / (2 * π * k * L)) * log r) (Icc r₁ r₂) := continuousOn_const.mul (continuousOn_log.mono fun x hx => (h0.trans_le hx.1).ne')
  have := ista c.zvezna g (valj_odvod c) (fun r hr => ((hasDerivAt_log (h0.trans hr.1).ne').const_mul _).congr_deriv (by ring)) r hr
  rw [c.prva] at this
  rw [log_div (h0.trans_le hr.1).ne' h0.ne']; linarith

/-- pomozno -/
theorem valj_R {k L r₁ r₂ T₁ T₂ F : ℝ} {T : ℝ → ℝ} (c : Valj k L r₁ r₂ T₁ T₂ T F) : T₁ - T₂ = F * Rc k L r₁ r₂ ∧ 0 < log (r₂ / r₁) ∧ 0 < Rc k L r₁ r₂ := by
  have l : 0 < log (r₂ / r₁) := log_pos ((one_lt_div c.notranji).2 c.zunanji)
  have h1 := c.prevodnost; have h2 := c.dolzina; have h4 := pi_pos
  refine ⟨?_, l, by unfold Rc; positivity⟩
  rw [← c.druga, valj_profil c r₂ ⟨c.zunanji.le, le_rfl⟩, Rc]; ring

/-- pomozno -/
theorem valj_zgled {k L r₁ r₂ T₁ T₂ F : ℝ} (h1 : 0 < k) (h2 : 0 < L) (h3 : 0 < r₁) (h4 : r₁ < r₂) (h : T₂ = T₁ - F * Rc k L r₁ r₂) :
    Valj k L r₁ r₂ T₁ T₂ (fun r => T₁ - F / (2 * π * k * L) * log (r / r₁)) F where
  prevodnost := h1
  dolzina := h2
  notranji := h3
  zunanji := h4
  zvezna := continuousOn_const.sub (continuousOn_const.mul (ContinuousOn.log (by fun_prop) fun x hx => (div_pos (h3.trans_le hx.1) h3).ne'))
  fourier r hr := by
    have hr0 := h3.trans hr.1
    refine ⟨_, ((((hasDerivAt_id' r).div_const r₁).log (div_pos hr0 h3).ne').const_mul (F / (2 * π * k * L))).const_sub T₁, ?_⟩
    have := pi_pos; field_simp
  prva := by rw [div_self h3.ne', log_one]; ring
  druga := by rw [h, Rc]; ring

/-- Votla krogla med polmeroma r₁ < r₂: skozi vsako sfero s ploščino 4πr² teče isti tok F. -/
structure Krogla (k r₁ r₂ T₁ T₂ : ℝ) (T : ℝ → ℝ) (F : ℝ) : Prop where
  prevodnost : 0 < k
  notranji : 0 < r₁
  zunanji : r₁ < r₂
  zvezna : ContinuousOn T (Icc r₁ r₂)
  fourier : ∀ r ∈ Ioo r₁ r₂, ∃ s, HasDerivAt T s r ∧ F = -k * (4 * π * r ^ 2) * s
  prva : T r₁ = T₁
  druga : T r₂ = T₂

/-- Upor krogelne plasti. -/
noncomputable def Rk (k r₁ r₂ : ℝ) : ℝ := (1 / r₁ - 1 / r₂) / (4 * π * k)

/-- pomozno -/
theorem krogla_odvod {k r₁ r₂ T₁ T₂ F : ℝ} {T : ℝ → ℝ} (c : Krogla k r₁ r₂ T₁ T₂ T F) : ∀ r ∈ Ioo r₁ r₂, HasDerivAt T (-(F / (4 * π * k)) / r ^ 2) r := fun r hr => by
  obtain ⟨s, h, e⟩ := c.fourier r hr
  have h1 := c.prevodnost.ne'; have h3 := (c.notranji.trans hr.1).ne'; have h4 := pi_pos.ne'
  refine h.congr_deriv ?_
  rw [e]; field_simp

/-- pomozno -/
theorem krogla_R {k r₁ r₂ T₁ T₂ F : ℝ} {T : ℝ → ℝ} (c : Krogla k r₁ r₂ T₁ T₂ T F) : T₁ - T₂ = F * Rk k r₁ r₂ ∧ 0 < Rk k r₁ r₂ := by
  have h0 := c.notranji; have h1 := c.prevodnost; have h4 := pi_pos
  have g : ContinuousOn (fun r => F / (4 * π * k) * r⁻¹) (Icc r₁ r₂) := continuousOn_const.mul (continuousOn_inv₀.mono fun x hx => (h0.trans_le hx.1).ne')
  have := ista c.zvezna g (krogla_odvod c) (fun r hr => ((hasDerivAt_inv (h0.trans hr.1).ne').const_mul _).congr_deriv (by ring)) r₂ ⟨c.zunanji.le, le_rfl⟩
  rw [c.prva, c.druga] at this
  refine ⟨by rw [Rk]; simp only [one_div]; linear_combination -this, ?_⟩
  have := one_div_lt_one_div_of_lt h0 c.zunanji
  rw [Rk]; exact div_pos (by linarith) (by positivity)

/-- pomozno -/
theorem krogla_zgled {k r₁ r₂ T₁ T₂ F : ℝ} (h1 : 0 < k) (h3 : 0 < r₁) (h4 : r₁ < r₂) (h : T₂ = T₁ - F * Rk k r₁ r₂) :
    Krogla k r₁ r₂ T₁ T₂ (fun r => T₁ - F / (4 * π * k) * (1 / r₁ - r⁻¹)) F where
  prevodnost := h1
  notranji := h3
  zunanji := h4
  zvezna := continuousOn_const.sub (continuousOn_const.mul (continuousOn_const.sub (continuousOn_inv₀.mono fun x hx => (h3.trans_le hx.1).ne')))
  fourier r hr := by
    have hr0 := h3.trans hr.1
    refine ⟨_, (((hasDerivAt_inv hr0.ne').const_sub (1 / r₁)).const_mul (F / (4 * π * k))).const_sub T₁, ?_⟩
    have := pi_pos; field_simp
  prva := by rw [one_div, sub_self]; ring
  druga := by rw [h, Rk]; ring

/-- n plasti v stiku: T i je temperatura pred plastjo i, padec na plasti je tok krat njen upor.
pomozno -/
theorem zaporedno {n : ℕ} {T R : ℕ → ℝ} {F : ℝ} (h : ∀ i < n, T i - T (i + 1) = F * R i) : T 0 - T n = F * ∑ i ∈ range n, R i := by
  rw [← Finset.sum_range_sub' T n, Finset.mul_sum]
  exact Finset.sum_congr rfl fun i hi => h i (Finset.mem_range.1 hi)

/-! ## Razlaga: meritve in ravna stena -/

/-- Formula za ravno steno in njeno ujemanje s štirimi meritvami (λ = 0,035, A = 0,25; zapisani tokovi so zaokroženi na 0,01, meja je pol enote).
trditev: UNI-ULFKKT-KI2/prevod-toplote#formula-iz-meritev
besedilo: »$$\Phi = \lambda A \frac{\Delta T}{d}.$$« -/
theorem formula_iz_meritev : (∀ {k A d T₁ T₂ : ℝ} {T q : ℝ → ℝ}, Ravna k A d T₁ T₂ T q → q 0 * A = k * A * ((T₁ - T₂) / d)) ∧
    |0.035 * 0.25 * (10 / 0.020) - (4.38 : ℝ)| ≤ 0.005 ∧ (0.035 * 0.25 * (20 / 0.020) : ℝ) = 8.75 ∧ |0.035 * 0.25 * (20 / 0.040) - (4.38 : ℝ)| ≤ 0.005 ∧
    (0.035 * 0.25 * (40 / 0.040) : ℝ) = 8.75 := by
  refine ⟨fun c => by rw [(ravna_R c).2]; ring, ?_, by norm_num, ?_, by norm_num⟩ <;> rw [abs_le] <;> constructor <;> norm_num

example := formula_iz_meritev.1 (ravna_zgled 30 5 (by norm_num : (0 : ℝ) < 0.033) (by norm_num : (0 : ℝ) < 0.6) (by norm_num : (0 : ℝ) < 0.03))

/-- Prevodnost iz prve meritve: s tokom 4,375 W je enolično določena.
trditev: UNI-ULFKKT-KI2/prevod-toplote#prevodnost-iz-meritve
besedilo: »$\lambda = \Phi d/(A\,\Delta T) = 4{,}375 \cdot 0{,}020/(0{,}25 \cdot 10) = 0{,}035\,\mathrm{W/(m\,K)}$.« -/
theorem prevodnost_iz_meritve (k : ℝ) : (4.375 = k * 0.25 * (10 / 0.020) ↔ k = 4.375 * 0.020 / (0.25 * 10)) ∧ (4.375 * 0.020 / (0.25 * 10) : ℝ) = 0.035 := by
  refine ⟨?_, by norm_num⟩
  norm_num; constructor <;> intro h <;> linarith

/-- Prostor. -/
abbrev E := EuclideanSpace ℝ (Fin 3)

/-- pomozno -/
theorem fourier_v {T : E → ℝ} {G p : E} (h : HasGradientAt T G p) (k : ℝ) (i : Fin 3) : (-(k • G)) i = -k * deriv (fun s : ℝ => T (p + s • EuclideanSpace.single i (1 : ℝ))) 0 := by
  have a : HasDerivAt (fun s : ℝ => p + s • EuclideanSpace.single i (1 : ℝ)) (EuclideanSpace.single i (1 : ℝ)) 0 := by
    simpa using ((hasDerivAt_id' (0 : ℝ)).smul_const (EuclideanSpace.single i (1 : ℝ) : E)).const_add p
  have b := HasFDerivAt.comp_hasDerivAt (0 : ℝ) (by simpa using h.hasFDerivAt : HasFDerivAt T _ (p + (0 : ℝ) • EuclideanSpace.single i (1 : ℝ))) a
  have e : deriv (fun s : ℝ => T (p + s • EuclideanSpace.single i (1 : ℝ))) 0 = G i := by
    refine b.deriv.trans ?_
    rw [InnerProductSpace.toDual_apply_apply, EuclideanSpace.inner_single_right]; simp
  rw [e]; simp

/-- Zgled: T(x, y, z) = 3x ima gradient (3, 0, 0).
pomozno -/
theorem grad_zgled (p : E) : HasGradientAt (fun y : E => inner ℝ (EuclideanSpace.single (0 : Fin 3) (3 : ℝ)) y) (EuclideanSpace.single 0 3) p := by
  rw [hasGradientAt_iff_hasFDerivAt]
  exact ((InnerProductSpace.toDual ℝ E) (EuclideanSpace.single 0 3)).hasFDerivAt

/-- Iz vektorskega Fourierovega zakona sledi zapis po komponentah: komponenta v smeri i (npr. i = 0 za x) je −λ krat odvod temperature v tej smeri.
trditev: UNI-ULFKKT-KI2/prevod-toplote#fourier-komponente
besedilo: »$$\vec{q} = -\lambda\,\nabla T, \qquad q_x = -\lambda\frac{\mathrm{d}T}{\mathrm{d}x}.$$« -/
theorem fourier_komponente {T : E → ℝ} {G p q : E} (h : HasGradientAt T G p) (k : ℝ) (hq : q = -(k • G)) (i : Fin 3) :
    q i = -k * deriv (fun s : ℝ => T (p + s • EuclideanSpace.single i (1 : ℝ))) 0 := by rw [hq]; exact fourier_v h k i

example := fourier_komponente (grad_zgled 0) 0.6 rfl 0

/-- Predznak: pri λ > 0 je qₓ > 0 natanko tedaj, ko temperatura v smeri x pada.
trditev: UNI-ULFKKT-KI2/prevod-toplote#predznak
besedilo: »kjer $T$ z $x$ pada ($\mathrm{d}T/\mathrm{d}x < 0$), je $q_x > 0$« -/
theorem predznak (k s q : ℝ) (hk : 0 < k) (h : q = -k * s) : 0 < q ↔ s < 0 := by
  rw [h]; constructor <;> intro h <;> nlinarith

example := predznak 0.6 (-2) 1.2 (by norm_num) (by norm_num)

/-- Bilanca: gostota toka je v vsej plasti enaka in ima odvod 0.
trditev: UNI-ULFKKT-KI2/prevod-toplote#bilanca
besedilo: »Bilanca za tanko plast med $x$ in $x + \mathrm{d}x$: kar vstopi, mora izstopiti, zato je $q(x) = q(x + \mathrm{d}x)$, torej $\mathrm{d}q/\mathrm{d}x = 0$ in $q$ je stalen.« -/
theorem bilanca {k A d T₁ T₂ : ℝ} {T q : ℝ → ℝ} (c : Ravna k A d T₁ T₂ T q) : (∀ x ∈ Icc 0 d, ∀ y ∈ Icc 0 d, q x = q y) ∧ ∀ x ∈ Ioo 0 d, HasDerivAt q 0 x := by
  have e := ravna c
  refine ⟨fun x hx y hy => by rw [(e x hx).1, (e y hy).1], fun x hx => (hasDerivAt_const x (q 0)).congr_of_eventuallyEq ?_⟩
  filter_upwards [Ioo_mem_nhds hx.1 hx.2] with y hy using (e y (Ioo_subset_Icc_self hy)).1

/-- Zgled.
pomozno -/
theorem rz : Ravna 2 3 4 30 10 (fun x => 30 - (30 - 10) / 4 * x) (fun _ => 2 * (30 - 10) / 4) := ravna_zgled 30 10 (by norm_num) (by norm_num) (by norm_num)

example := (bilanca rz).1 1 (by constructor <;> norm_num) 2 (by constructor <;> norm_num)
example := (bilanca rz).2 1 (by constructor <;> norm_num)

/-- Odvod temperature je stalen, zato je temperatura linearna funkcija x.
trditev: UNI-ULFKKT-KI2/prevod-toplote#linearen-profil
besedilo: »Iz Fourierovega zakona je $\mathrm{d}T/\mathrm{d}x = -q/\lambda$ stalen, zato je temperatura v steni **linearna** funkcija $x$.« -/
theorem linearen_profil {k A d T₁ T₂ : ℝ} {T q : ℝ → ℝ} (c : Ravna k A d T₁ T₂ T q) :
    (∀ x ∈ Ioo 0 d, HasDerivAt T (-q x / k) x ∧ -q x / k = -q 0 / k) ∧ ∃ a b, ∀ x ∈ Icc 0 d, T x = a * x + b := by
  refine ⟨fun x hx => ⟨?_, by rw [(ravna c x (Ioo_subset_Icc_self hx)).1]⟩, -(q 0 / k), T₁, fun x hx => by rw [(ravna c x hx).2.1]; ring⟩
  obtain ⟨s, h, f⟩ := c.fourier x hx
  have := c.prevodnost.ne'
  exact h.congr_deriv (by rw [f]; field_simp)

example := (linearen_profil rz).1 1 (by constructor <;> norm_num)

/-- Razlika temperatur in gostota toka.
trditev: UNI-ULFKKT-KI2/prevod-toplote#gostota-toka
besedilo: »Integracija od $0$ do $d$: $T_2 - T_1 = -q\,d/\lambda$, torej $q = \lambda(T_1 - T_2)/d$« -/
theorem gostota_toka {k A d T₁ T₂ : ℝ} {T q : ℝ → ℝ} (c : Ravna k A d T₁ T₂ T q) : ∀ x ∈ Icc 0 d, T₂ - T₁ = -q x * d / k ∧ q x = k * (T₁ - T₂) / d := fun x hx => by
  obtain ⟨a, -, b⟩ := ravna c x hx
  have h1 := c.prevodnost.ne'; have h2 := c.debelina.ne'
  rw [a, b]; exact ⟨by field_simp; ring, rfl⟩

example := gostota_toka rz 1 (by constructor <;> norm_num)

/-- Toplotni tok skozi ravno steno.
trditev: UNI-ULFKKT-KI2/prevod-toplote#tok-ravna
besedilo: »$$\Phi = \frac{\lambda A}{d}\,(T_1 - T_2).$$« -/
theorem tok_ravna {k A d T₁ T₂ F : ℝ} {T q : ℝ → ℝ} (c : Ravna k A d T₁ T₂ T q) (x : ℝ) (hx : x ∈ Icc 0 d) (hF : F = q x * A) : F = k * A / d * (T₁ - T₂) := by
  rw [hF, (ravna c x hx).1]; exact (ravna_R c).2

example := tok_ravna rz 1 (by constructor <;> norm_num) rfl

/-- Prevodnost, ki s temperaturo strogo narašča (stena toplejša pri x = 0, tok q > 0): profil pada, naklon je q/λ in je bliže hladni strani večji, zato profil ni premica.
trditev: UNI-ULFKKT-KI2/prevod-toplote#spremenljiva-prevodnost
besedilo: »Ne bi bil več premica. Gostota toka $q = -\lambda\,\mathrm{d}T/\mathrm{d}x$ je še vedno povsod enaka, zato mora biti naklon $|\mathrm{d}T/\mathrm{d}x| = q/\lambda$ večji tam, kjer je $\lambda$ manjša, torej na hladni strani. Profil je na topli strani položnejši, na hladni strmejši.« -/
theorem spremenljiva_prevodnost {d q : ℝ} {l T T' : ℝ → ℝ} (hq : 0 < q) (hl : ∀ t, 0 < l t) (hm : StrictMono l) (hc : ContinuousOn T (Icc 0 d))
    (hT : ∀ x ∈ Ioo 0 d, HasDerivAt T (T' x) x) (hf : ∀ x ∈ Ioo 0 d, q = -l (T x) * T' x) :
    (∀ x ∈ Ioo 0 d, |T' x| = q / l (T x)) ∧ StrictAntiOn T (Icc 0 d) ∧ (∀ x ∈ Ioo 0 d, ∀ y ∈ Ioo 0 d, x < y → l (T y) < l (T x) ∧ |T' x| < |T' y|) ∧
      (0 < d → ¬ ∃ a b, ∀ x ∈ Ioo 0 d, T x = a * x + b) := by
  have e : ∀ x ∈ Ioo 0 d, T' x = -(q / l (T x)) := fun x hx => by have := (hl (T x)).ne'; rw [hf x hx]; field_simp
  have a : ∀ x ∈ Ioo 0 d, |T' x| = q / l (T x) := fun x hx => by rw [e x hx, abs_neg, abs_of_pos (div_pos hq (hl _))]
  have b : StrictAntiOn T (Icc 0 d) := strictAntiOn_of_deriv_neg (convex_Icc 0 d) hc fun x hx => by
    rw [interior_Icc] at hx
    rw [(hT x hx).deriv, e x hx]; exact neg_neg_of_pos (div_pos hq (hl _))
  have k : ∀ x ∈ Ioo 0 d, ∀ y ∈ Ioo 0 d, x < y → l (T y) < l (T x) ∧ |T' x| < |T' y| := fun x hx y hy h => by
    have m := hm (b (Ioo_subset_Icc_self hx) (Ioo_subset_Icc_self hy) h)
    exact ⟨m, by rw [a x hx, a y hy]; exact div_lt_div_of_pos_left hq (hl _) m⟩
  refine ⟨a, b, k, fun hd ⟨u, w, h⟩ => ?_⟩
  have s : ∀ x ∈ Ioo 0 d, T' x = u := fun x hx => by
    refine (hT x hx).unique (HasDerivAt.congr_of_eventuallyEq (f := fun x => u * x + w) (by simpa using ((hasDerivAt_id' x).const_mul u).add_const w) ?_)
    filter_upwards [Ioo_mem_nhds hx.1 hx.2] with y hy using h y hy
  have h1 : d / 3 ∈ Ioo 0 d := ⟨by linarith, by linarith⟩
  have h2 : d / 2 ∈ Ioo 0 d := ⟨by linarith, by linarith⟩
  have := (k _ h1 _ h2 (by linarith)).2
  rw [s _ h1, s _ h2] at this; exact lt_irrefl _ this

/-- Zgled: λ(T) = e^T, T(x) = ln(3 − x), q = 1.
pomozno -/
theorem spremenljiva_zgled : (∀ x ∈ Ioo (0 : ℝ) 2, HasDerivAt (fun x => log (3 - x)) (-1 / (3 - x)) x) ∧ ∀ x ∈ Ioo (0 : ℝ) 2, 1 = -exp (log (3 - x)) * (-1 / (3 - x)) := by
  refine ⟨fun x hx => ((hasDerivAt_id' x).const_sub 3).log (by have := hx.2; linarith), fun x hx => ?_⟩
  have : 0 < 3 - x := by have := hx.2; linarith
  rw [exp_log this]; field_simp

example := (spremenljiva_prevodnost (d := 2) one_pos exp_pos exp_strictMono (ContinuousOn.log (by fun_prop) fun x hx => by have := hx.2; linarith) (spremenljiva_zgled.1) (spremenljiva_zgled.2)).1
  1 (by constructor <;> norm_num)
example := (spremenljiva_prevodnost (d := 2) one_pos exp_pos exp_strictMono (ContinuousOn.log (by fun_prop) fun x hx => by have := hx.2; linarith) (spremenljiva_zgled.1) (spremenljiva_zgled.2)).2.2.1
  1 (by constructor <;> norm_num) 1.5 (by constructor <;> norm_num) (by norm_num)
example := (spremenljiva_prevodnost (d := 2) one_pos exp_pos exp_strictMono (ContinuousOn.log (by fun_prop) fun x hx => by have := hx.2; linarith) (spremenljiva_zgled.1) (spremenljiva_zgled.2)).2.2.2
  (by norm_num)

/-! ## Toplotni upor -/

/-- Zapis z uporom R = d/(λA): Φ = ΔT/R.
trditev: UNI-ULFKKT-KI2/prevod-toplote#ohmova-oblika
besedilo: »Zapis $\Phi = \lambda A\Delta T/d$ ima enako obliko kot Ohmov zakon $I = U/R$« -/
theorem ohmova_oblika (k A D d : ℝ) (hk : 0 < k) (hA : 0 < A) (hd : 0 < d) : k * A * D / d = D / (d / (k * A)) := by field_simp

example := ohmova_oblika 0.033 0.6 25 0.03 (by norm_num) (by norm_num) (by norm_num)

/-- Upor ravne stene kot razmerje temperaturne razlike in toka (T₁ ≠ T₂).
trditev: UNI-ULFKKT-KI2/prevod-toplote#upor-ravna
besedilo: »$$R_t = \frac{d}{\lambda A}.$$« -/
theorem upor_ravna {k A d T₁ T₂ : ℝ} {T q : ℝ → ℝ} (c : Ravna k A d T₁ T₂ T q) (h : T₁ ≠ T₂) : (T₁ - T₂) / (q 0 * A) = d / (k * A) := by
  have a := (ravna_R c).1
  have : q 0 * A ≠ 0 := fun z => h (by rw [z, zero_mul] at a; linarith)
  rw [div_eq_iff this, a]; ring

example := upor_ravna rz (by norm_num)

/-- Ploskovni upor d/λ je upor stene s ploščino 1; gostota toka je ΔT/(d/λ).
trditev: UNI-ULFKKT-KI2/prevod-toplote#ploskovni-upor
besedilo: »je upor enega kvadratnega metra; z njim je $q = \Delta T/R_A$« -/
theorem ploskovni_upor {k A d T₁ T₂ : ℝ} {T q : ℝ → ℝ} (c : Ravna k A d T₁ T₂ T q) : d / (k * 1) = d / k ∧ ∀ x ∈ Icc 0 d, q x = (T₁ - T₂) / (d / k) := by
  have h1 := c.prevodnost.ne'; have h2 := c.debelina.ne'
  exact ⟨by rw [mul_one], fun x hx => by rw [(ravna c x hx).1, (ravna c x hx).2.2]; field_simp⟩

example := (ploskovni_upor rz).2 1 (by constructor <;> norm_num)

/-- Zaporedna vezava n plasti z istim tokom F ≠ 0; upor plasti je razmerje padca temperature na njej in toka.
trditev: UNI-ULFKKT-KI2/prevod-toplote#zaporedna-vezava
besedilo: »$$R_\mathrm{sk} = R_1 + R_2 + \dots + R_n.$$« -/
theorem zaporedna_vezava (n : ℕ) (T : ℕ → ℝ) (F : ℝ) (hF : F ≠ 0) : (T 0 - T n) / F = ∑ i ∈ range n, (T i - T (i + 1)) / F := by
  have := zaporedno (n := n) (T := T) (R := fun i => (T i - T (i + 1)) / F) (F := F) fun i _ => by field_simp
  rw [this]; field_simp

example := zaporedna_vezava 3 (fun i => 30 - 5 * i) 2 (by norm_num)

/-- Dokaz: padci ΔTᵢ = ΦRᵢ se seštejejo; za ravne plasti v stiku, skozi katere teče isti tok, so upori dᵢ/(λᵢA).
trditev: UNI-ULFKKT-KI2/prevod-toplote#zaporedna-dokaz
besedilo: »Na plasti $i$ je padec temperature $\Delta T_i = \Phi R_i$, ker je $\Phi$ za vse plasti enak (stacionarno stanje, ni virov). Celotna razlika je vsota padcev: $\Delta T = \sum\Delta T_i = \Phi\sum R_i$, zato je $\Delta T/\Phi = \sum R_i$« -/
theorem zaporedna_dokaz (n : ℕ) (T R : ℕ → ℝ) (F : ℝ) (hF : F ≠ 0) (h : ∀ i < n, T i - T (i + 1) = F * R i) :
    T 0 - T n = ∑ i ∈ range n, (T i - T (i + 1)) ∧ T 0 - T n = F * ∑ i ∈ range n, R i ∧ (T 0 - T n) / F = ∑ i ∈ range n, R i ∧
      ∀ (k d : ℕ → ℝ) (A : ℝ) (t q : ℕ → ℝ → ℝ), (∀ i < n, Ravna (k i) A (d i) (T i) (T (i + 1)) (t i) (q i) ∧ q i 0 * A = F) → ∀ i < n, R i = d i / (k i * A) := by
  have a := zaporedno h
  refine ⟨(Finset.sum_range_sub' T n).symm, a, by rw [a]; field_simp, fun k d A t q c i hi => ?_⟩
  have := (ravna_R (c i hi).1).1
  rw [(c i hi).2, h i hi] at this
  exact mul_left_cancel₀ hF this

example := zaporedna_dokaz 2 (fun i => 30 - 5 * i) (fun _ => 2.5) 2 (by norm_num) (fun i _ => by push_cast; ring)
/-- pomozno -/
theorem plasti_zgled : ∀ i < 2, Ravna ((fun _ : ℕ => (1 : ℝ)) i) 1 ((fun _ : ℕ => (2 : ℝ)) i) ((fun i : ℕ => 30 - 4 * (i : ℝ)) i) ((fun i : ℕ => 30 - 4 * (i : ℝ)) (i + 1))
    ((fun (i : ℕ) x => (30 - 4 * (i : ℝ)) - ((30 - 4 * (i : ℝ)) - (30 - 4 * ((i + 1 : ℕ) : ℝ))) / 2 * x) i)
    ((fun (i : ℕ) (_ : ℝ) => 1 * ((30 - 4 * (i : ℝ)) - (30 - 4 * ((i + 1 : ℕ) : ℝ))) / 2) i) ∧
    ((fun (i : ℕ) (_ : ℝ) => 1 * ((30 - 4 * (i : ℝ)) - (30 - 4 * ((i + 1 : ℕ) : ℝ))) / 2) i) 0 * 1 = (2 : ℝ) :=
  fun i _ => ⟨ravna_zgled _ _ one_pos one_pos two_pos, by push_cast; ring⟩
example := (zaporedna_dokaz 2 (fun i => 30 - 4 * i) (fun _ => 2) 2 (by norm_num) (fun i _ => by push_cast; ring)).2.2.2 (fun _ => 1) (fun _ => 2) 1 _ _ (plasti_zgled) 1 (by norm_num)

/-- Delež padca na plasti je delež njenega upora (skupna razlika ni 0).
trditev: UNI-ULFKKT-KI2/prevod-toplote#delez-padca
besedilo: »padec temperature na plasti je sorazmeren z njenim uporom: $\Delta T_i/\Delta T = R_i/R_\mathrm{sk}$« -/
theorem delez_padca (n : ℕ) (T R : ℕ → ℝ) (F : ℝ) (h : ∀ i < n, T i - T (i + 1) = F * R i) (h0 : T 0 ≠ T n) :
    ∀ i < n, (T i - T (i + 1)) / (T 0 - T n) = R i / ∑ j ∈ range n, R j := fun i hi => by
  have a := zaporedno h
  have : F ≠ 0 := fun z => h0 (by rw [z, zero_mul] at a; linarith)
  rw [a, h i hi, mul_div_mul_left _ _ this]

example := delez_padca 2 (fun i => 30 - 5 * i) (fun _ => 2.5) 2 (fun i _ => by push_cast; ring) (by norm_num) 1 (by norm_num)

/-- Vzporedne poti med istima temperaturama (razlika D ≠ 0): tok po poti i je D/Rᵢ, nadomestni upor je razmerje D in vsote tokov.
trditev: UNI-ULFKKT-KI2/prevod-toplote#vzporedna-vezava
besedilo: »toplotni tokovi seštejejo, zato je $1/R_\mathrm{sk} = \sum 1/R_i$. Dokaz je enak kot pri električnih uporih: $\Phi = \sum\Phi_i = \Delta T\sum 1/R_i$.« -/
theorem vzporedna_vezava (n : ℕ) (R F : ℕ → ℝ) (D : ℝ) (hD : D ≠ 0) (h : ∀ i < n, F i = D / R i) :
    ∑ i ∈ range n, F i = D * ∑ i ∈ range n, 1 / R i ∧ ∀ Rs, Rs = D / ∑ i ∈ range n, F i → 1 / Rs = ∑ i ∈ range n, 1 / R i := by
  have a : ∑ i ∈ range n, F i = D * ∑ i ∈ range n, 1 / R i := by
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun i hi => by rw [h i (Finset.mem_range.1 hi)]; ring
  exact ⟨a, fun Rs e => by rw [e, a, one_div_div]; field_simp⟩

example := (vzporedna_vezava 2 (fun _ => 4) (fun _ => 5) 20 (by norm_num) (fun _ _ => by norm_num)).2 2 (by norm_num)

/-! ## Valjasta in krogelna plast -/

/-- Zgled valja z logaritemskim profilom.
pomozno -/
theorem vz : Valj 1 1 1 2 (30 + 2 * π * Rc 1 1 1 2) 30 (fun r => 30 + 2 * π * Rc 1 1 1 2 - 2 * π / (2 * π * 1 * 1) * log (r / 1)) (2 * π) :=
  valj_zgled one_pos one_pos one_pos one_lt_two (by ring)

/-- Gostota toka v valjasti plasti: F = q(r)·2πrL na vsakem polmeru, zato je q sorazmerna z 1/r.
trditev: UNI-ULFKKT-KI2/prevod-toplote#gostota-v-valju
besedilo: »Skozi vsak valjasti plašč s polmerom $r$ ($r_1 \le r \le r_2$) teče isti tok $\Phi$, ploščina plašča pa je $A(r) = 2\pi rL$. Zato gostota toka pada kot $1/r$.« -/
theorem gostota_v_valju {k L r₁ r₂ T₁ T₂ F : ℝ} {T : ℝ → ℝ} (c : Valj k L r₁ r₂ T₁ T₂ T F) :
    ∀ r ∈ Ioo r₁ r₂, F = -k * deriv T r * (2 * π * r * L) ∧ -k * deriv T r = F / (2 * π * L) * (1 / r) := fun r hr => by
  have h1 := c.prevodnost.ne'; have h2 := c.dolzina.ne'; have h3 := (c.notranji.trans hr.1).ne'; have h4 := pi_pos.ne'
  rw [(valj_odvod c r hr).deriv]; constructor <;> field_simp

example := gostota_v_valju vz 1.5 (by constructor <;> norm_num)

/-- Fourierov zakon v valjasti plasti, razrešen po odvodu temperature.
trditev: UNI-ULFKKT-KI2/prevod-toplote#fourier-valj
besedilo: »Fourier: $\Phi = -\lambda\,2\pi rL\,\dfrac{\mathrm{d}T}{\mathrm{d}r}$, torej $\mathrm{d}T = -\dfrac{\Phi}{2\pi\lambda L}\,\dfrac{\mathrm{d}r}{r}$.« -/
theorem fourier_valj {k L r₁ r₂ T₁ T₂ F : ℝ} {T : ℝ → ℝ} (c : Valj k L r₁ r₂ T₁ T₂ T F) :
    ∀ r ∈ Ioo r₁ r₂, F = -k * 2 * π * r * L * deriv T r ∧ HasDerivAt T (-(F / (2 * π * k * L)) * (1 / r)) r := fun r hr => by
  have h1 := c.prevodnost.ne'; have h2 := c.dolzina.ne'; have h3 := (c.notranji.trans hr.1).ne'; have h4 := pi_pos.ne'
  refine ⟨by rw [(valj_odvod c r hr).deriv]; field_simp, (valj_odvod c r hr).congr_deriv (by ring)⟩

example := fourier_valj vz 1.5 (by constructor <;> norm_num)

/-- Integracija od r₁ do r₂.
trditev: UNI-ULFKKT-KI2/prevod-toplote#integracija-valj
besedilo: »Integracija od $r_1$ do $r_2$: $T_2 - T_1 = -\dfrac{\Phi}{2\pi\lambda L}\ln\dfrac{r_2}{r_1}$« -/
theorem integracija_valj {k L r₁ r₂ T₁ T₂ F : ℝ} {T : ℝ → ℝ} (c : Valj k L r₁ r₂ T₁ T₂ T F) : T₂ - T₁ = -(F / (2 * π * k * L)) * log (r₂ / r₁) := by
  have := (valj_R c).1; rw [Rc] at this; linear_combination -this

example := integracija_valj vz

/-- Toplotni tok skozi valjasto steno.
trditev: UNI-ULFKKT-KI2/prevod-toplote#tok-valj
besedilo: »$$\Phi = \frac{2\pi\lambda L\,(T_1 - T_2)}{\ln(r_2/r_1)}.$$« -/
theorem tok_valj {k L r₁ r₂ T₁ T₂ F : ℝ} {T : ℝ → ℝ} (c : Valj k L r₁ r₂ T₁ T₂ T F) : F = 2 * π * k * L * (T₁ - T₂) / log (r₂ / r₁) := by
  have h1 := c.prevodnost.ne'; have h2 := c.dolzina.ne'; have h4 := pi_pos.ne'; have h5 := (valj_R c).2.1.ne'
  rw [(valj_R c).1, Rc]; field_simp

example := tok_valj vz

/-- Upor valjaste plasti kot razmerje (T₁ − T₂)/Φ (T₁ ≠ T₂).
trditev: UNI-ULFKKT-KI2/prevod-toplote#upor-valj
besedilo: »$$R_c = \frac{\ln(r_2/r_1)}{2\pi\lambda L}.$$« -/
theorem upor_valj {k L r₁ r₂ T₁ T₂ F : ℝ} {T : ℝ → ℝ} (c : Valj k L r₁ r₂ T₁ T₂ T F) (h : T₁ ≠ T₂) : (T₁ - T₂) / F = log (r₂ / r₁) / (2 * π * k * L) := by
  have a := (valj_R c).1
  have : F ≠ 0 := fun z => h (by rw [z, zero_mul] at a; linarith)
  rw [a, Rc]; field_simp

example := upor_valj vz (by have := mul_pos (mul_pos two_pos pi_pos) (valj_R vz).2.2; linarith)

/-- Meji za logaritem, iz katerih sledi primerjava z ravno steno.
pomozno -/
theorem ln_meji {x : ℝ} (hx : 0 < x) : x - x ^ 2 / 2 ≤ log (1 + x) ∧ log (1 + x) < x := by
  refine ⟨le_trans ?_ (le_log_one_add_of_nonneg hx.le), by have := log_lt_sub_one_of_pos (x := 1 + x) (by linarith) (by linarith); linarith⟩
  rw [le_div_iff₀ (by linarith)]; nlinarith [pow_pos hx 3]

/-- Logaritemski profil z naklonom, ki navzven strogo pojema (T₁ ≠ T₂); pri tanki steni debeline e se ln(r₂/r₁) od e/r₁ razlikuje največ za (e/r₁)²/2, upor pa od upora ravne stene
s ploščino 2πr₁L relativno največ za e/(2r₁).
trditev: UNI-ULFKKT-KI2/prevod-toplote#logaritemski-profil
besedilo: »Temperatura v steni pada logaritemsko, ne linearno: blizu notranje površine je profil strm, navzven vse bolj položen. Za tanko steno ($r_2 - r_1 = \delta \ll r_1$) je $\ln(r_2/r_1) \approx \delta/r_1$ in $R_c \approx \delta/(\lambda\,2\pi r_1L)$, kar je upor ravne stene s ploščino plašča« -/
theorem logaritemski_profil {k L r₁ r₂ T₁ T₂ F : ℝ} {T : ℝ → ℝ} (c : Valj k L r₁ r₂ T₁ T₂ T F) (h : T₁ ≠ T₂) (e : ℝ) (he : r₂ - r₁ = e) :
    (∀ r ∈ Icc r₁ r₂, T r = T₁ - (T₁ - T₂) / log (r₂ / r₁) * log (r / r₁)) ∧ (∀ r ∈ Ioo r₁ r₂, ∀ s ∈ Ioo r₁ r₂, r < s → |deriv T s| < |deriv T r|) ∧
      |log (r₂ / r₁) - e / r₁| ≤ (e / r₁) ^ 2 / 2 ∧ |Rc k L r₁ r₂ / (e / (k * (2 * π * r₁ * L))) - 1| ≤ e / r₁ / 2 := by
  have h1 := c.prevodnost; have h2 := c.dolzina; have h3 := c.notranji; have h4 := pi_pos; have h5 := (valj_R c).2.1
  have he0 : 0 < e := by have := c.zunanji; linarith
  have x0 : 0 < e / r₁ := div_pos he0 h3
  have E : r₂ / r₁ = 1 + e / r₁ := by rw [← he]; field_simp; ring
  obtain ⟨m1, m2⟩ := ln_meji x0
  rw [← E] at m1 m2
  have hF : F ≠ 0 := fun z => h (by have := (valj_R c).1; rw [z, zero_mul] at this; linarith)
  refine ⟨fun r hr => ?_, fun r hr s hs hrs => ?_, abs_le.2 ⟨by linarith, by nlinarith⟩, ?_⟩
  · rw [valj_profil c r hr, (valj_R c).1, Rc]; field_simp
  · have r0 := h3.trans hr.1; have s0 := h3.trans hs.1
    rw [(valj_odvod c r hr).deriv, (valj_odvod c s hs).deriv, abs_div, abs_div, abs_of_pos r0, abs_of_pos s0]
    exact div_lt_div_of_pos_left (abs_pos.2 (neg_ne_zero.2 (div_ne_zero hF (by positivity)))) r0 hrs
  · have q : Rc k L r₁ r₂ / (e / (k * (2 * π * r₁ * L))) = log (r₂ / r₁) / (e / r₁) := by rw [Rc]; field_simp
    rw [q]
    refine ulomek x0 _ _ ?_ ?_ <;> nlinarith

example := (logaritemski_profil vz (by have := mul_pos (mul_pos two_pos pi_pos) (valj_R vz).2.2; linarith) 1 (by norm_num)).1 1.5 (by constructor <;> norm_num)
example := (logaritemski_profil vz (by have := mul_pos (mul_pos two_pos pi_pos) (valj_R vz).2.2; linarith) 1 (by norm_num)).2.1 1.2 (by constructor <;> norm_num) 1.5
  (by constructor <;> norm_num) (by norm_num)

/-- Zgled krogelne plasti.
pomozno -/
theorem kz : Krogla 1 1 2 (30 + 5 * Rk 1 1 2) 30 (fun r => 30 + 5 * Rk 1 1 2 - 5 / (4 * π * 1) * (1 / 1 - r⁻¹)) 5 := krogla_zgled one_pos one_pos one_lt_two (by ring)

/-- Upor votle krogle, izpeljan iz Fourierovega zakona s ploščino 4πr² (T₁ ≠ T₂).
trditev: UNI-ULFKKT-KI2/prevod-toplote#upor-krogla
besedilo: »Za votlo kroglo s polmeroma $r_1$ in $r_2$ ista pot (ploščina $4\pi r^2$) da $R_k = \dfrac{1/r_1 - 1/r_2}{4\pi\lambda}$« -/
theorem upor_krogla {k r₁ r₂ T₁ T₂ F : ℝ} {T : ℝ → ℝ} (c : Krogla k r₁ r₂ T₁ T₂ T F) (h : T₁ ≠ T₂) : (T₁ - T₂) / F = (1 / r₁ - 1 / r₂) / (4 * π * k) := by
  have a := (krogla_R c).1
  have : F ≠ 0 := fun z => h (by rw [z, zero_mul] at a; linarith)
  rw [a, Rk]; field_simp

example := upor_krogla kz (by have := (krogla_R kz).2; linarith)

/-! ## Rešena primera 1 in 2 -/

/-- Tok skozi steno in čas, v katerem ta tok dovede talilno toploto m·qₜ (Φ·t = m·qₜ, T₁ > T₂).
trditev: UNI-ULFKKT-KI2/prevod-toplote#skatla-obrazca
besedilo: »$\Phi = \dfrac{\lambda A\,(T_1 - T_2)}{d}$, $t = \dfrac{m\,q_t}{\Phi}$« -/
theorem skatla_obrazca {k A d T₁ T₂ : ℝ} {T q : ℝ → ℝ} (c : Ravna k A d T₁ T₂ T q) (h : T₂ < T₁) (m qt t : ℝ) (ht : q 0 * A * t = m * qt) :
    q 0 * A = k * A * (T₁ - T₂) / d ∧ t = m * qt / (q 0 * A) := by
  have a := (ravna_R c).2
  have h1 := c.prevodnost; have h2 := c.debelina; have h3 := c.ploscina
  have : 0 < q 0 * A := by rw [a]; exact mul_pos (by positivity) (by linarith)
  exact ⟨by rw [a]; ring, by rw [eq_div_iff this.ne', ← ht]; ring⟩

example := skatla_obrazca rz (by norm_num) 3 10 1 (by norm_num)

/-- Razlika v °C in v K (premik za 273,15) je enaka.
trditev: UNI-ULFKKT-KI2/prevod-toplote#skatla-razlika
besedilo: »Temperaturna razlika je enaka v $^\circ\mathrm{C}$ in v K: $T_1 - T_2 = 25\,\mathrm{K}$.« -/
theorem skatla_razlika : (∀ a b : ℝ, (a + 273.15) - (b + 273.15) = a - b) ∧ (30 - 5 : ℝ) = 25 := ⟨fun a b => by ring, by norm_num⟩

/-- Toplotni tok skozi steno škatle.
trditev: UNI-ULFKKT-KI2/prevod-toplote#skatla-tok
besedilo: »Stena je tanka v primerjavi z velikostjo škatle, zato jo računamo kot ravno: $\Phi = 0{,}033 \cdot 0{,}60 \cdot 25/0{,}030\,\mathrm{W} = 16{,}5\,\mathrm{W}$« -/
theorem skatla_tok {T q : ℝ → ℝ} (c : Ravna 0.033 0.60 0.030 30 5 T q) : q 0 * 0.60 = 0.033 * 0.60 * 25 / 0.030 ∧ q 0 * 0.60 = 16.5 := by
  rw [(ravna_R c).2]; norm_num

example := skatla_tok (ravna_zgled 30 5 (by norm_num) (by norm_num) (by norm_num))

/-- Toplota za taljenje 1 kg ledu.
trditev: UNI-ULFKKT-KI2/prevod-toplote#skatla-toplota
besedilo: »Led porabi vso prejeto toploto za taljenje: $m\,q_t = 1{,}0\,\mathrm{kg} \cdot 334\,000\,\mathrm{J/kg} = 334\,000\,\mathrm{J}$.« -/
theorem skatla_toplota : (1.0 * (334 * 1000) : ℝ) = 334000 := by norm_num

/-- Čas taljenja v sekundah (na stotice) in urah.
trditev: UNI-ULFKKT-KI2/prevod-toplote#skatla-cas
besedilo: »Čas: $t = 334\,000\,\mathrm{J}/16{,}5\,\mathrm{W} \approx 20\,200\,\mathrm{s} \approx 5{,}6\,\mathrm{h}$.« -/
theorem skatla_cas {T q : ℝ → ℝ} (c : Ravna 0.033 0.60 0.030 30 5 T q) (t : ℝ) (h : q 0 * 0.60 * t = 1.0 * 334000) : t = 334000 / 16.5 ∧ |t - 20200| ≤ 50 ∧ |t / 3600 - 5.6| ≤ 0.05 := by
  rw [(skatla_tok c).2] at h
  have e : t = 334000 / 16.5 := by rw [eq_div_iff (by norm_num)]; linarith
  rw [e]; refine ⟨rfl, ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num

example := skatla_cas (ravna_zgled 30 5 (by norm_num) (by norm_num) (by norm_num)) (334000 / 16.5) (by norm_num)

/-- Tri plasti ravne stene v stiku z isto gostoto toka: ploskovni upori se seštejejo.
pomozno -/
theorem tri {k₁ k₂ k₃ A d₁ d₂ d₃ T₁ T₂ T₃ T₄ : ℝ} {t₁ t₂ t₃ q₁ q₂ q₃ : ℝ → ℝ} (a : Ravna k₁ A d₁ T₁ T₂ t₁ q₁) (b : Ravna k₂ A d₂ T₂ T₃ t₂ q₂) (c : Ravna k₃ A d₃ T₃ T₄ t₃ q₃)
    (h : q₁ 0 = q₂ 0) (h' : q₂ 0 = q₃ 0) : q₁ 0 = (T₁ - T₄) / (d₁ / k₁ + d₂ / k₂ + d₃ / k₃) ∧ T₁ - T₂ = q₁ 0 * (d₁ / k₁) ∧ T₂ - T₃ = q₁ 0 * (d₂ / k₂) ∧ T₃ - T₄ = q₁ 0 * (d₃ / k₃) := by
  have p : ∀ {k A d T₁ T₂ : ℝ} {T q : ℝ → ℝ}, Ravna k A d T₁ T₂ T q → T₁ - T₂ = q 0 * (d / k) ∧ 0 < d / k := fun c => by
    have h1 := c.prevodnost; have h2 := c.debelina
    exact ⟨by rw [(ravna c 0 ⟨le_rfl, h2.le⟩).2.2]; field_simp, by positivity⟩
  have pa := p a; have pb := p b; have pc := p c
  rw [← h] at pb; rw [← h', ← h] at pc
  refine ⟨?_, pa.1, pb.1, pc.1⟩
  rw [eq_div_iff (by linarith [pa.2, pb.2, pc.2])]; linarith [pa.1, pb.1, pc.1]

/-- Trije sloji z dano gostoto toka.
pomozno -/
theorem sloj {k A d : ℝ} (T₁ q : ℝ) (hk : 0 < k) (hA : 0 < A) (hd : 0 < d) : Ravna k A d T₁ (T₁ - q * (d / k)) (fun x => T₁ - q / k * x) (fun _ => q) where
  prevodnost := hk
  ploscina := hA
  debelina := hd
  zvezna := by fun_prop
  fourier x _ := ⟨-(q / k), by simpa using ((hasDerivAt_id' x).const_mul (q / k)).const_sub T₁, by field_simp⟩
  bilanca _ _ _ _ := rfl
  prva := by ring
  druga := by field_simp

/-- pomozno -/
theorem sloj' {k A d T₁ T₂ : ℝ} (q : ℝ) (hk : 0 < k) (hA : 0 < A) (hd : 0 < d) (h : T₂ = T₁ - q * (d / k)) : Ravna k A d T₁ T₂ (fun x => T₁ - q / k * x) (fun _ => q) := by
  rw [h]; exact sloj T₁ q hk hA hd

/-- Panel jeklo – pena – jeklo.
trditev: UNI-ULFKKT-KI2/prevod-toplote#panel-obrazci
besedilo: »$R_A = \dfrac{d_j}{\lambda_j} + \dfrac{d_p}{\lambda_p} + \dfrac{d_j}{\lambda_j}$, $q = \dfrac{T_\mathrm{z} - T_\mathrm{n}}{R_A}$, $\Delta T_i = q\,\dfrac{d_i}{\lambda_i}$« -/
theorem panel_obrazci {kj kp A dj dp Tz T₂ T₃ Tn : ℝ} {t₁ t₂ t₃ q₁ q₂ q₃ : ℝ → ℝ} (a : Ravna kj A dj Tz T₂ t₁ q₁) (b : Ravna kp A dp T₂ T₃ t₂ q₂) (c : Ravna kj A dj T₃ Tn t₃ q₃)
    (h : q₁ 0 = q₂ 0) (h' : q₂ 0 = q₃ 0) : q₁ 0 = (Tz - Tn) / (dj / kj + dp / kp + dj / kj) ∧ Tz - T₂ = q₁ 0 * (dj / kj) ∧ T₂ - T₃ = q₁ 0 * (dp / kp) ∧ T₃ - Tn = q₁ 0 * (dj / kj) := tri a b c h h'

example := panel_obrazci (sloj 50 2 one_pos one_pos one_pos) (sloj (50 - 2 * (1 / 1)) 2 two_pos one_pos one_pos) (sloj (50 - 2 * (1 / 1) - 2 * (1 / 2)) 2 one_pos one_pos one_pos) (by rfl) (by rfl)

/-- Ploskovni upor pločevine.
trditev: UNI-ULFKKT-KI2/prevod-toplote#panel-jeklo
besedilo: »Vsaka pločevina: $0{,}0010/16\,\mathrm{m^2\,K/W} = 6{,}25 \cdot 10^{-5}\,\mathrm{m^2\,K/W}$.« -/
theorem panel_jeklo : (0.0010 / 16 : ℝ) = 6.25 * 10⁻¹ ^ 5 := by norm_num

/-- Ploskovni upor pene.
trditev: UNI-ULFKKT-KI2/prevod-toplote#panel-pena
besedilo: »Pena: $0{,}100/0{,}025\,\mathrm{m^2\,K/W} = 4{,}0\,\mathrm{m^2\,K/W}$.« -/
theorem panel_pena : (0.100 / 0.025 : ℝ) = 4.0 := by norm_num

/-- Celotni ploskovni upor panela.
pomozno -/
theorem panel_R : (0.0010 / 16 + 0.100 / 0.025 + 0.0010 / 16 : ℝ) = 4.000125 := by norm_num

/-- Panel pri temperaturah 25 °C in −20 °C.
pomozno -/
theorem panel {T₂ T₃ : ℝ} {t₁ t₂ t₃ q₁ q₂ q₃ : ℝ → ℝ} (a : Ravna 16 60 0.0010 25 T₂ t₁ q₁) (b : Ravna 0.025 60 0.100 T₂ T₃ t₂ q₂) (c : Ravna 16 60 0.0010 T₃ (-20) t₃ q₃)
    (h : q₁ 0 = q₂ 0) (h' : q₂ 0 = q₃ 0) : q₁ 0 = 45 / 4.000125 ∧ 25 - T₂ = 45 / 4.000125 * (0.0010 / 16) ∧ T₃ + 20 = 45 / 4.000125 * (0.0010 / 16) := by
  obtain ⟨e, x, -, y⟩ := tri a b c h h'
  rw [panel_R] at e
  have e' : q₁ 0 = 45 / 4.000125 := by rw [e]; norm_num
  rw [e'] at x y
  exact ⟨e', x, by linarith⟩

/-- pomozno -/
theorem panel_a : Ravna 16 60 0.0010 25 (25 - 45 / 4.000125 * (0.0010 / 16)) (fun x => 25 - 45 / 4.000125 / 16 * x) (fun _ => 45 / 4.000125) := sloj 25 (45 / 4.000125) (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/
theorem panel_b : Ravna 0.025 60 0.100 (25 - 45 / 4.000125 * (0.0010 / 16)) (25 - 45 / 4.000125 * (0.0010 / 16) - 45 / 4.000125 * (0.100 / 0.025))
    (fun x => 25 - 45 / 4.000125 * (0.0010 / 16) - 45 / 4.000125 / 0.025 * x) (fun _ => 45 / 4.000125) := sloj _ (45 / 4.000125) (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/
theorem panel_c : Ravna 16 60 0.0010 (25 - 45 / 4.000125 * (0.0010 / 16) - 45 / 4.000125 * (0.100 / 0.025)) (-20)
    (fun x => 25 - 45 / 4.000125 * (0.0010 / 16) - 45 / 4.000125 * (0.100 / 0.025) - 45 / 4.000125 / 16 * x) (fun _ => 45 / 4.000125) := by
  have := sloj (k := 16) (A := 60) (d := 0.0010) (25 - 45 / 4.000125 * (0.0010 / 16) - 45 / 4.000125 * (0.100 / 0.025)) (45 / 4.000125) (by norm_num) (by norm_num) (by norm_num)
  rwa [show 25 - 45 / 4.000125 * (0.0010 / 16) - 45 / 4.000125 * (0.100 / 0.025) - 45 / 4.000125 * (0.0010 / 16) = (-20 : ℝ) by norm_num] at this

/-- Gostota toka skozi panel.
trditev: UNI-ULFKKT-KI2/prevod-toplote#panel-gostota
besedilo: »Gostota toka: $q = 45\,\mathrm{K}/4{,}000\,\mathrm{m^2\,K/W} \approx 11{,}25\,\mathrm{W/m^2}$.« -/
theorem panel_gostota {T₂ T₃ : ℝ} {t₁ t₂ t₃ q₁ q₂ q₃ : ℝ → ℝ} (a : Ravna 16 60 0.0010 25 T₂ t₁ q₁) (b : Ravna 0.025 60 0.100 T₂ T₃ t₂ q₂) (c : Ravna 16 60 0.0010 T₃ (-20) t₃ q₃)
    (h : q₁ 0 = q₂ 0) (h' : q₂ 0 = q₃ 0) : q₁ 0 = 45 / (0.0010 / 16 + 0.100 / 0.025 + 0.0010 / 16) ∧ |(0.0010 / 16 + 0.100 / 0.025 + 0.0010 / 16) - (4.000 : ℝ)| ≤ 0.0005 ∧ |q₁ 0 - 11.25| ≤ 0.005 := by
  rw [(panel a b c h h').1, panel_R]
  refine ⟨rfl, ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num

example := panel_gostota (panel_a) (panel_b) (panel_c) (by rfl) (by rfl)

/-- Celotni tok na cele vate; z zaokroženo gostoto 11,25 natanko 675.
trditev: UNI-ULFKKT-KI2/prevod-toplote#panel-tok
besedilo: »Celotni tok: $\Phi = qA = 11{,}25 \cdot 60\,\mathrm{W} = 675\,\mathrm{W}$« -/
theorem panel_tok {T₂ T₃ : ℝ} {t₁ t₂ t₃ q₁ q₂ q₃ : ℝ → ℝ} (a : Ravna 16 60 0.0010 25 T₂ t₁ q₁) (b : Ravna 0.025 60 0.100 T₂ T₃ t₂ q₂) (c : Ravna 16 60 0.0010 T₃ (-20) t₃ q₃)
    (h : q₁ 0 = q₂ 0) (h' : q₂ 0 = q₃ 0) : |q₁ 0 * 60 - 675| ≤ 0.5 ∧ (11.25 * 60 : ℝ) = 675 := by
  rw [(panel a b c h h').1]; exact ⟨by rw [abs_le]; constructor <;> norm_num, by norm_num⟩

example := panel_tok (panel_a) (panel_b) (panel_c) (by rfl) (by rfl)

/-- Padec na pločevini in temperaturi na obeh stikih (odmik manjši od 0,001 K).
trditev: UNI-ULFKKT-KI2/prevod-toplote#panel-padec
besedilo: »Padec na pločevini: $\Delta T_j = 11{,}25 \cdot 6{,}25 \cdot 10^{-5}\,\mathrm{K} \approx 7 \cdot 10^{-4}\,\mathrm{K}$. Stika imata zato praktično $25\,^\circ\mathrm{C}$ in $-20\,^\circ\mathrm{C}$.« -/
theorem panel_padec {T₂ T₃ : ℝ} {t₁ t₂ t₃ q₁ q₂ q₃ : ℝ → ℝ} (a : Ravna 16 60 0.0010 25 T₂ t₁ q₁) (b : Ravna 0.025 60 0.100 T₂ T₃ t₂ q₂) (c : Ravna 16 60 0.0010 T₃ (-20) t₃ q₃)
    (h : q₁ 0 = q₂ 0) (h' : q₂ 0 = q₃ 0) : |(25 - T₂) - 7 * 10⁻¹ ^ 4| ≤ 0.5 * 10⁻¹ ^ 4 ∧ |11.25 * (6.25 * 10⁻¹ ^ 5) - (7 * 10⁻¹ ^ 4 : ℝ)| ≤ 0.5 * 10⁻¹ ^ 4 ∧ |T₂ - 25| < 0.001 ∧ |T₃ - (-20)| < 0.001 := by
  obtain ⟨-, x, y⟩ := panel a b c h h'
  have x' : T₂ - 25 = -(45 / 4.000125 * (0.0010 / 16)) := by linarith
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [x, abs_le]; constructor <;> norm_num
  · rw [abs_le]; constructor <;> norm_num
  · rw [x', abs_lt]; constructor <;> norm_num
  · rw [sub_neg_eq_add, y, abs_lt]; constructor <;> norm_num

example := panel_padec (panel_a) (panel_b) (panel_c) (by rfl) (by rfl)

/-! ## Rešeni primer 3: parna cev -/

/-- Cev in izolacija (valjasti plasti v stiku, isti tok), energija pri stalnem toku.
trditev: UNI-ULFKKT-KI2/prevod-toplote#cev-obrazci
besedilo: »$R_c = \dfrac{\ln(r_\mathrm{zun}/r_\mathrm{not})}{2\pi\lambda L}$, $\Phi = \dfrac{T_1 - T_3}{R_j + R_v}$, $T_2 = T_1 - \Phi R_j$, $E = \Phi t$« -/
theorem cev_obrazci {kj kv L r₁ r₂ r₃ T₁ T₂ T₃ F : ℝ} {t s : ℝ → ℝ} (a : Valj kj L r₁ r₂ T₁ T₂ t F) (b : Valj kv L r₂ r₃ T₂ T₃ s F) :
    Rc kj L r₁ r₂ = log (r₂ / r₁) / (2 * π * kj * L) ∧ Rc kv L r₂ r₃ = log (r₃ / r₂) / (2 * π * kv * L) ∧ F = (T₁ - T₃) / (Rc kj L r₁ r₂ + Rc kv L r₂ r₃) ∧ T₂ = T₁ - F * Rc kj L r₁ r₂ ∧
      ∀ (Q : ℝ → ℝ) (u : ℝ), (∀ v, HasDerivAt Q F v) → Q 0 = 0 → Q u = F * u := by
  obtain ⟨x, -, x0⟩ := valj_R a
  obtain ⟨y, -, y0⟩ := valj_R b
  refine ⟨rfl, rfl, by rw [eq_div_iff (by positivity)]; linarith, by linarith, fun Q u hQ h0 => ?_⟩
  have := is_const_of_deriv_eq_zero (f := fun v => Q v - F * v) (fun v => ((hQ v).sub (by simpa using (hasDerivAt_id' v).const_mul F)).differentiableAt)
    (fun v => ((hQ v).sub (by simpa using (hasDerivAt_id' v).const_mul F : HasDerivAt (fun v => F * v) F v)).deriv.trans (sub_self F)) u 0
  simp only [h0, mul_zero, sub_zero] at this; linarith

/-- Tok na meter parne cevi z izolacijo. -/
noncomputable def Fc : ℝ := 99 / (Rc 45 1 0.025 0.030 + Rc 0.040 1 0.030 0.070)

/-- Upora jekla in volne z mejami.
pomozno -/
theorem cev_R : Rc 45 1 0.025 0.030 = log 1.2 / (2 * π * 45) ∧ Rc 0.040 1 0.030 0.070 = log (7 / 3) / (2 * π * 0.040) ∧ 0.0006447 < Rc 45 1 0.025 0.030 ∧ Rc 45 1 0.025 0.030 < 0.0006449 ∧
    3.3712 < Rc 0.040 1 0.030 0.070 ∧ Rc 0.040 1 0.030 0.070 < 3.3714 := by
  have a := ln12; have b := ln73; have p := pi_meji; have p0 := pi_pos
  have e1 : Rc 45 1 0.025 0.030 = log 1.2 / (2 * π * 45) := by rw [Rc, mul_one]; norm_num
  have e2 : Rc 0.040 1 0.030 0.070 = log (7 / 3) / (2 * π * 0.040) := by rw [Rc, mul_one]; norm_num
  refine ⟨e1, e2, ?_, ?_, ?_, ?_⟩
  · rw [e1, lt_div_iff₀ (by positivity)]; norm_num at a ⊢; linarith
  · rw [e1, div_lt_iff₀ (by positivity)]; norm_num at a ⊢; linarith
  · rw [e2, lt_div_iff₀ (by positivity)]; norm_num at b ⊢; linarith
  · rw [e2, div_lt_iff₀ (by positivity)]; norm_num at b ⊢; linarith

/-- pomozno -/
theorem Fc_meji : 29.359 < Fc ∧ Fc < 29.361 := by
  obtain ⟨-, -, a, b, c, d⟩ := cev_R
  rw [Fc, lt_div_iff₀ (by linarith), div_lt_iff₀ (by linarith)]
  constructor <;> norm_num at * <;> linarith

/-- pomozno -/
theorem cev_a : Valj 45 1 0.025 0.030 134 (134 - Fc * Rc 45 1 0.025 0.030) (fun r => 134 - Fc / (2 * π * 45 * 1) * log (r / 0.025)) Fc := valj_zgled (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl
/-- pomozno -/
theorem cev_b : Valj 0.040 1 0.030 0.070 (134 - Fc * Rc 45 1 0.025 0.030) 35 (fun r => 134 - Fc * Rc 45 1 0.025 0.030 - Fc / (2 * π * 0.040 * 1) * log (r / 0.030)) Fc := by
  refine valj_zgled (by norm_num) (by norm_num) (by norm_num) (by norm_num) ?_
  obtain ⟨-, -, a, b, c, d⟩ := cev_R
  have : Fc * (Rc 45 1 0.025 0.030 + Rc 0.040 1 0.030 0.070) = 99 := by rw [Fc, div_mul_cancel₀ _ (by linarith)]
  linarith

example := (cev_obrazci (cev_a) (cev_b)).2.2.2.2 (fun u => Fc * u) 3 (fun v => by simpa using (hasDerivAt_id' v).const_mul Fc) (by ring)

/-- Upor jekla na meter cevi.
trditev: UNI-ULFKKT-KI2/prevod-toplote#cev-jeklo
besedilo: »Upor jekla na meter: $R_j = \ln(1{,}2)/(2\pi \cdot 45)\,\mathrm{K/W} \approx 6{,}45 \cdot 10^{-4}\,\mathrm{K/W}$.« -/
theorem cev_jeklo : Rc 45 1 0.025 0.030 = log 1.2 / (2 * π * 45) ∧ |log 1.2 / (2 * π * 45) - 6.45 * 10⁻¹ ^ 4| ≤ 0.005 * 10⁻¹ ^ 4 := by
  obtain ⟨e, -, a, b, -⟩ := cev_R
  refine ⟨e, ?_⟩
  rw [← e, abs_le]; constructor <;> norm_num at * <;> linarith

/-- Upor volne na meter cevi; kvocient zaokroženih števil 0,8473 in 0,2513 je 3,3717, zato je zanj meja 0,001.
trditev: UNI-ULFKKT-KI2/prevod-toplote#cev-volna
besedilo: »Upor volne: $R_v = \ln(0{,}070/0{,}030)/(2\pi \cdot 0{,}040)\,\mathrm{K/W} = 0{,}8473/0{,}2513\,\mathrm{K/W} \approx 3{,}371\,\mathrm{K/W}$.« -/
theorem cev_volna : Rc 0.040 1 0.030 0.070 = log (0.070 / 0.030) / (2 * π * 0.040) ∧ |log (0.070 / 0.030) - 0.8473| ≤ 0.00005 ∧ |2 * π * 0.040 - 0.2513| ≤ 0.00005 ∧
    |Rc 0.040 1 0.030 0.070 - 3.371| ≤ 0.0005 ∧ |0.8473 / 0.2513 - (3.371 : ℝ)| ≤ 0.001 := by
  obtain ⟨-, -, -, -, a, b⟩ := cev_R
  have l := ln73; have p := pi_meji
  refine ⟨by rw [Rc, mul_one], ?_, ?_, ?_, ?_⟩
  · rw [show (0.070 / 0.030 : ℝ) = 7 / 3 by norm_num, abs_le]; constructor <;> norm_num at l ⊢ <;> linarith
  · rw [abs_le]; constructor <;> norm_num <;> linarith
  · rw [abs_le]; constructor <;> norm_num at a b ⊢ <;> linarith
  · rw [abs_le]; constructor <;> norm_num

/-- pomozno -/
theorem cev_F {T₂ F : ℝ} {t s : ℝ → ℝ} (a : Valj 45 1 0.025 0.030 134 T₂ t F) (b : Valj 0.040 1 0.030 0.070 T₂ 35 s F) : F = Fc := by
  rw [(cev_obrazci a b).2.2.1, Fc]; norm_num

/-- Skupni upor in tok na meter.
trditev: UNI-ULFKKT-KI2/prevod-toplote#cev-tok
besedilo: »Upora sta zaporedna, skupaj $3{,}372\,\mathrm{K/W}$. Tok: $\Phi = 99\,\mathrm{K}/3{,}372\,\mathrm{K/W} \approx 29{,}4\,\mathrm{W}$ na meter.« -/
theorem cev_tok {T₂ F : ℝ} {t s : ℝ → ℝ} (a : Valj 45 1 0.025 0.030 134 T₂ t F) (b : Valj 0.040 1 0.030 0.070 T₂ 35 s F) :
    F = 99 / (Rc 45 1 0.025 0.030 + Rc 0.040 1 0.030 0.070) ∧ |Rc 45 1 0.025 0.030 + Rc 0.040 1 0.030 0.070 - 3.372| ≤ 0.0005 ∧ |F - 29.4| ≤ 0.05 ∧ |99 / 3.372 - (29.4 : ℝ)| ≤ 0.05 := by
  obtain ⟨-, -, u, v, w, z⟩ := cev_R
  have f := Fc_meji
  rw [cev_F a b]
  refine ⟨rfl, ?_, ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num at * <;> linarith

example := cev_tok (cev_a) (cev_b)

/-- Temperatura na stiku jekla in volne.
trditev: UNI-ULFKKT-KI2/prevod-toplote#cev-stik
besedilo: »Stik: $T_2 = 134\,^\circ\mathrm{C} - 29{,}4 \cdot 6{,}45 \cdot 10^{-4}\,\mathrm{K} \approx 133{,}98\,^\circ\mathrm{C}$« -/
theorem cev_stik {T₂ F : ℝ} {t s : ℝ → ℝ} (a : Valj 45 1 0.025 0.030 134 T₂ t F) (b : Valj 0.040 1 0.030 0.070 T₂ 35 s F) :
    T₂ = 134 - F * Rc 45 1 0.025 0.030 ∧ |T₂ - 133.98| ≤ 0.005 ∧ |134 - 29.4 * (6.45 * 10⁻¹ ^ 4) - (133.98 : ℝ)| ≤ 0.005 := by
  obtain ⟨-, -, u, v, -⟩ := cev_R
  have f := Fc_meji
  have e := (cev_obrazci a b).2.2.2.1
  refine ⟨e, ?_, by rw [abs_le]; constructor <;> norm_num⟩
  rw [e, cev_F a b, abs_le]
  constructor <;> norm_num at * <;> nlinarith

example := cev_stik (cev_a) (cev_b)

/-- Ravna stena debeline 0,040 s ploščino notranjega plašča volne: upor, tok in napaka več kot tretjina pravega toka; plašč zunaj je več kot dvakrat večji.
trditev: UNI-ULFKKT-KI2/prevod-toplote#cev-ravninsko
besedilo: »b) Ravna stena s ploščino $2\pi r_2 L = 0{,}1885\,\mathrm{m^2}$: $R = 0{,}040/(0{,}040 \cdot 0{,}1885)\,\mathrm{K/W} \approx 5{,}31\,\mathrm{K/W}$ in $\Phi \approx 99/5{,}31\,\mathrm{W} \approx 18{,}7\,\mathrm{W}$. Napaka je več kot tretjina, ker se ploščina od notranjega do zunanjega roba volne več kot podvoji.« -/
theorem cev_ravninsko {T₂ F : ℝ} {t s : ℝ → ℝ} (a : Valj 45 1 0.025 0.030 134 T₂ t F) (b : Valj 0.040 1 0.030 0.070 T₂ 35 s F) :
    |2 * π * 0.030 * 1 - 0.1885| ≤ 0.00005 ∧ |0.040 / (0.040 * (2 * π * 0.030 * 1)) - 5.31| ≤ 0.005 ∧ |99 / (0.040 / (0.040 * (2 * π * 0.030 * 1))) - 18.7| ≤ 0.05 ∧
      1 / 3 * F < F - 99 / (0.040 / (0.040 * (2 * π * 0.030 * 1))) ∧ 2 * (2 * π * 0.030 * 1) < 2 * π * 0.070 * 1 := by
  have p := pi_meji; have p0 := pi_pos; have f := Fc_meji
  have e : 0.040 / (0.040 * (2 * π * 0.030 * 1)) = 1 / (0.06 * π) := by field_simp; norm_num
  rw [e, cev_F a b, div_div_eq_mul_div, div_one]
  refine ⟨?_, ulomek (by positivity) _ _ ?_ ?_, ?_, ?_, ?_⟩
  · rw [abs_le]; constructor <;> norm_num <;> linarith
  · norm_num; linarith
  · norm_num; linarith
  · rw [abs_le]; constructor <;> norm_num <;> linarith
  · norm_num at *; linarith
  · norm_num; linarith

example := cev_ravninsko (cev_a) (cev_b)

/-- Energija, ki jo 25 m voda izgubi v 8 urah; tok Fv skozi celoten vod je 25-krat tok na meter.
trditev: UNI-ULFKKT-KI2/prevod-toplote#cev-energija
besedilo: »c) Za ves vod: $E = 29{,}36\,\mathrm{W/m} \cdot 25\,\mathrm{m} \cdot 28\,800\,\mathrm{s} \approx 2{,}11 \cdot 10^7\,\mathrm{J} = 21\,\mathrm{MJ}$.« -/
theorem cev_energija {T₂ F : ℝ} {t s : ℝ → ℝ} (a : Valj 45 1 0.025 0.030 134 T₂ t F) (b : Valj 0.040 1 0.030 0.070 T₂ 35 s F) :
    |F - 29.36| ≤ 0.005 ∧ (8 * 3600 : ℝ) = 28800 ∧ |F * 25 * 28800 - 2.11 * 10 ^ 7| ≤ 0.005 * 10 ^ 7 ∧ |F * 25 * 28800 / 10 ^ 6 - 21| ≤ 0.5 ∧ |29.36 * 25 * 28800 - (2.11 * 10 ^ 7 : ℝ)| ≤ 0.005 * 10 ^ 7 := by
  have f := Fc_meji
  rw [cev_F a b]
  refine ⟨?_, by norm_num, ?_, ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num at * <;> linarith

example := cev_energija (cev_a) (cev_b)

/-- Pogoj, da je tok pri razliki 99 K največ 20 W na meter: skupni upor je vsaj 4,95 oziroma upor volne vsaj 4,95 − Rⱼ.
trditev: UNI-ULFKKT-KI2/prevod-toplote#cev-potrebni-upor
besedilo: »d) Potrebni skupni upor: $99/20\,\mathrm{K/W} = 4{,}95\,\mathrm{K/W}$; volna mora dati $4{,}95 - 0{,}000645 \approx 4{,}949\,\mathrm{K/W}$.« -/
theorem cev_potrebni_upor : (99 / 20 : ℝ) = 4.95 ∧ (∀ R > 0, 99 / (Rc 45 1 0.025 0.030 + R) ≤ 20 ↔ 4.95 - Rc 45 1 0.025 0.030 ≤ R) ∧ |4.95 - Rc 45 1 0.025 0.030 - 4.949| ≤ 0.0005 ∧
    |4.95 - 0.000645 - (4.949 : ℝ)| ≤ 0.0005 := by
  obtain ⟨-, -, u, v, -⟩ := cev_R
  refine ⟨by norm_num, fun R hR => ?_, ?_, by rw [abs_le]; constructor <;> norm_num⟩
  · rw [div_le_iff₀ (by linarith)]; norm_num; constructor <;> intro h <;> linarith
  · rw [abs_le]; constructor <;> norm_num at * <;> linarith

example := cev_potrebni_upor.2.1 5 (by norm_num)

/-- Polmer izolacije, pri katerem ima volna potrebni upor 4,95 − Rⱼ.
trditev: UNI-ULFKKT-KI2/prevod-toplote#cev-debelina
besedilo: »Iz $\ln(r_3/r_2) = 2\pi\lambda_v R_v = 0{,}2513 \cdot 4{,}949 \approx 1{,}244$ sledi $r_3 = 0{,}030\,\mathrm{m} \cdot \mathrm{e}^{1{,}244} \approx 0{,}104\,\mathrm{m}$.« -/
theorem cev_debelina (r : ℝ) (hr : 0 < r) (h : Rc 0.040 1 0.030 r = 4.95 - Rc 45 1 0.025 0.030) :
    log (r / 0.030) = 2 * π * 0.040 * (4.95 - Rc 45 1 0.025 0.030) ∧ |log (r / 0.030) - 1.244| ≤ 0.0005 ∧ r = 0.030 * exp (log (r / 0.030)) ∧ |r - 0.104| ≤ 0.0005 ∧
      |0.2513 * 4.949 - (1.244 : ℝ)| ≤ 0.0005 := by
  obtain ⟨-, -, u, v, -⟩ := cev_R
  have p := pi_meji; have p0 := pi_pos
  have e : log (r / 0.030) = 2 * π * 0.040 * (4.95 - Rc 45 1 0.025 0.030) := by
    rw [Rc, div_eq_iff (by positivity)] at h; rw [h]; ring
  have l : 1.2438 < log (r / 0.030) ∧ log (r / 0.030) < 1.2442 := by
    rw [e]; constructor <;> norm_num at * <;> nlinarith
  have e' : r = 0.030 * exp (log (r / 0.030)) := by rw [exp_log (by positivity)]; field_simp
  have y1 := exp_meji.1.trans (exp_lt_exp.2 l.1); have y2 := (exp_lt_exp.2 l.2).trans exp_meji.2
  refine ⟨e, ?_, e', ?_, by rw [abs_le]; constructor <;> norm_num⟩
  · rw [abs_le]; constructor <;> norm_num at l ⊢ <;> linarith [l.1, l.2]
  · rw [e', abs_le]; constructor <;> linarith

/-- pomozno -/
theorem debelina_zgled : Rc 0.040 1 0.030 (0.030 * exp (2 * π * 0.040 * 1 * (4.95 - Rc 45 1 0.025 0.030))) = 4.95 - Rc 45 1 0.025 0.030 := by
  have := pi_pos
  nth_rewrite 1 [Rc]
  rw [mul_div_cancel_left₀ _ (by norm_num), log_exp]; field_simp

example := cev_debelina _ (by positivity) (debelina_zgled)

/-! ## Rešeni primer 4: obkladek -/

/-- Brisača (od obkladka z T_o do kože s T_s) in koža (do tkiva s T_t); q je gostota toka od tkiva proti obkladku.
trditev: UNI-ULFKKT-KI2/prevod-toplote#obkladek-obrazci
besedilo: »$R_A = \dfrac{d_b}{\lambda_b} + \dfrac{d_k}{\lambda_k}$, $q = \dfrac{T_t - T_o}{R_A}$, $T_s = T_o + q\,\dfrac{d_b}{\lambda_b}$« -/
theorem obkladek_obrazci {kb kk A db dk To Ts Tt : ℝ} {t s p q : ℝ → ℝ} (k : Ravna kk A dk Tt Ts s p) (b : Ravna kb A db Ts To t q) (h : p 0 = q 0) :
    p 0 = (Tt - To) / (db / kb + dk / kk) ∧ Ts = To + p 0 * (db / kb) := by
  have h1 := k.prevodnost; have h2 := k.debelina; have h3 := b.prevodnost; have h4 := b.debelina
  have x := (ravna k 0 ⟨le_rfl, h2.le⟩).2.2; have y := (ravna b 0 ⟨le_rfl, h4.le⟩).2.2
  have x' : Tt - Ts = p 0 * (dk / kk) := by rw [x]; field_simp
  have y' : Ts - To = p 0 * (db / kb) := by rw [h, y]; field_simp
  exact ⟨by rw [eq_div_iff (by positivity)]; linarith, by linarith⟩

example := obkladek_obrazci (sloj 34 2 one_pos one_pos one_pos) (sloj (34 - 2 * (1 / 1)) 2 two_pos one_pos one_pos) (by rfl)

/-- Ploskovni upor brisače.
trditev: UNI-ULFKKT-KI2/prevod-toplote#obkladek-brisaca
besedilo: »Brisača: $0{,}0030/0{,}060\,\mathrm{m^2\,K/W} = 0{,}050\,\mathrm{m^2\,K/W}$.« -/
theorem obkladek_brisaca : (0.0030 / 0.060 : ℝ) = 0.050 := by norm_num

/-- Gostota toka, temperatura kože in delež padca na brisači.
trditev: UNI-ULFKKT-KI2/prevod-toplote#obkladek-izid
besedilo: »$q = 34\,\mathrm{K}/0{,}0833\,\mathrm{m^2\,K/W} \approx 408\,\mathrm{W/m^2}$, $T_s = 0\,^\circ\mathrm{C} + 408 \cdot 0{,}050\,\mathrm{K} \approx 20{,}4\,^\circ\mathrm{C}$. Brisača ima večji upor od kože, zato na njej pade več kot polovica razlike« -/
theorem obkladek_izid {Ts : ℝ} {t s p q : ℝ → ℝ} (k : Ravna 0.30 1 0.010 34 Ts s p) (b : Ravna 0.060 1 0.0030 Ts 0 t q) (h : p 0 = q 0) :
    |0.0030 / 0.060 + 0.010 / 0.30 - (0.0833 : ℝ)| ≤ 0.00005 ∧ p 0 = 408 ∧ Ts = 0 + 408 * 0.050 ∧ Ts = 20.4 ∧ (0.0030 / 0.060 : ℝ) > 0.010 / 0.30 ∧ 34 / 2 < Ts - 0 := by
  obtain ⟨a, c⟩ := obkladek_obrazci k b h
  have a' : p 0 = 408 := by rw [a]; norm_num
  rw [a'] at c
  have c' : Ts = 20.4 := by rw [c]; norm_num
  refine ⟨by rw [abs_le]; constructor <;> norm_num, a', by rw [c']; norm_num, c', by norm_num, by rw [c']; norm_num⟩

/-- pomozno -/
theorem obkladek_a : Ravna 0.30 1 0.010 34 20.4 (fun x => 34 - 408 / 0.30 * x) (fun _ => 408) := by
  have := sloj (k := 0.30) (A := 1) (d := 0.010) 34 408 (by norm_num) (by norm_num) (by norm_num)
  rwa [show (34 - 408 * (0.010 / 0.30) : ℝ) = 20.4 by norm_num] at this
/-- pomozno -/
theorem obkladek_b : Ravna 0.060 1 0.0030 20.4 0 (fun x => 20.4 - 408 / 0.060 * x) (fun _ => 408) := by
  have := sloj (k := 0.060) (A := 1) (d := 0.0030) 20.4 408 (by norm_num) (by norm_num) (by norm_num)
  rwa [show (20.4 - 408 * (0.0030 / 0.060) : ℝ) = 0 by norm_num] at this

example := obkladek_izid (obkladek_a) (obkladek_b) (by rfl)

/-! ## Pogoste napake in povzetek -/

/-- Dimenzijska kontrola: ob menjavi enot (faktorji w za W, m za dolžino, K za temperaturo) se λAΔT·d pomnoži z w·m², kar ni enako faktorju w enote W, če se enota za dolžino spremeni;
pravi obrazec λAΔT/d se pomnoži z w.
trditev: UNI-ULFKKT-KI2/prevod-toplote#napacna-enota
besedilo: »$\mathrm{W/(m\,K)} \cdot \mathrm{m^2} \cdot \mathrm{K} \cdot \mathrm{m}$ ni W« -/
theorem napacna_enota (w m K : ℝ) (hw : 0 < w) (hm : 0 < m) (hK : 0 < K) :
    w / (m * K) * m ^ 2 * K * m = w * m ^ 2 ∧ (m ≠ 1 → w / (m * K) * m ^ 2 * K * m ≠ w) ∧ w / (m * K) * m ^ 2 * K / m = w := by
  have e : w / (m * K) * m ^ 2 * K * m = w * m ^ 2 := by field_simp
  refine ⟨e, fun h c => h ?_, by field_simp⟩
  rw [e] at c
  have : m ^ 2 = 1 := by have := mul_left_cancel₀ hw.ne' (c.trans (mul_one w).symm); exact this
  nlinarith

example := (napacna_enota 1 100 1 (by norm_num) (by norm_num) (by norm_num)).2.1 (by norm_num)

/-- Valjasta plast v primerjavi z ravno steno iste debeline pri isti pozitivni razliki temperatur D: z notranjo ploščino je tok premajhen, z zunanjo prevelik.
trditev: UNI-ULFKKT-KI2/prevod-toplote#ravninski-model
besedilo: »Uporabi $R_c = \ln(r_2/r_1)/(2\pi\lambda L)$; ravninski model z notranjo ploščino tok podceni, z zunanjo preceni.« -/
theorem ravninski_model (k L r₁ r₂ D : ℝ) (hk : 0 < k) (hL : 0 < L) (h1 : 0 < r₁) (h2 : r₁ < r₂) (hD : 0 < D) :
    k * (2 * π * r₁ * L) * D / (r₂ - r₁) < D / (log (r₂ / r₁) / (2 * π * k * L)) ∧ D / (log (r₂ / r₁) / (2 * π * k * L)) < k * (2 * π * r₂ * L) * D / (r₂ - r₁) := by
  have p := pi_pos; have h3 := h1.trans h2; have d0 : 0 < r₂ - r₁ := sub_pos.2 h2
  have l0 : 0 < log (r₂ / r₁) := log_pos ((one_lt_div h1).2 h2)
  have a : log (r₂ / r₁) < (r₂ - r₁) / r₁ := by
    have := log_lt_sub_one_of_pos (div_pos h3 h1) ((one_lt_div h1).2 h2).ne'
    rwa [div_sub_one h1.ne'] at this
  have b : (r₂ - r₁) / r₂ < log (r₂ / r₁) := by
    have := log_lt_sub_one_of_pos (div_pos h1 h3) ((div_lt_one h3).2 h2).ne
    rw [← inv_div r₂ r₁, log_inv, inv_div, div_sub_one h3.ne'] at this
    rw [show (r₂ - r₁) / r₂ = -((r₁ - r₂) / r₂) by ring]; linarith
  rw [lt_div_iff₀ h1] at a; rw [div_lt_iff₀ h3] at b
  have q : 0 < 2 * π * k * L * D := by positivity
  rw [show D / (log (r₂ / r₁) / (2 * π * k * L)) = 2 * π * k * L * D / log (r₂ / r₁) by field_simp]
  constructor
  · rw [div_lt_div_iff₀ d0 l0]; nlinarith [mul_lt_mul_of_pos_left a q]
  · rw [div_lt_div_iff₀ l0 d0]; nlinarith [mul_lt_mul_of_pos_left b q]

example := ravninski_model 0.04 1 0.03 0.07 99 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Vektorski Fourierov zakon: v smeri toka q = −λ∇T se temperatura strogo zmanjšuje, kjer gradient ni 0 (odvod vzdolž q je negativen), λ > 0.
trditev: UNI-ULFKKT-KI2/prevod-toplote#smer-toka
besedilo: »Fourierov zakon: $\vec{q} = -\lambda\nabla T$; toplota teče proti nižji temperaturi« -/
theorem smer_toka {T : E → ℝ} {G p : E} (h : HasGradientAt T G p) (k : ℝ) (hk : 0 < k) (hG : G ≠ 0) : deriv (fun s : ℝ => T (p + s • -(k • G))) 0 < 0 := by
  have a : HasDerivAt (fun s : ℝ => p + s • -(k • G)) (-(k • G)) 0 := by simpa using ((hasDerivAt_id' (0 : ℝ)).smul_const (-(k • G))).const_add p
  have b := HasFDerivAt.comp_hasDerivAt (0 : ℝ) (by simpa using h.hasFDerivAt : HasFDerivAt T _ (p + (0 : ℝ) • -(k • G))) a
  have e : deriv (fun s : ℝ => T (p + s • -(k • G))) 0 = -(k * ‖G‖ ^ 2) := by
    refine b.deriv.trans ?_
    rw [InnerProductSpace.toDual_apply_apply, inner_neg_right, real_inner_smul_right, real_inner_self_eq_norm_sq]
  have := norm_pos_iff.2 hG
  rw [e]; exact neg_neg_of_pos (by positivity)

example := smer_toka (grad_zgled 0) 0.6 (by norm_num) (by simp)

/-- Ravna stena: profil in tok pri pogojih strukture `Ravna`.
trditev: UNI-ULFKKT-KI2/prevod-toplote#ravna-povzetek
besedilo: »Ravna stena (stacionarno, brez virov, stalna $\lambda$): linearen profil, $\Phi = \lambda A\Delta T/d$.« -/
theorem ravna_povzetek {k A d T₁ T₂ : ℝ} {T q : ℝ → ℝ} (c : Ravna k A d T₁ T₂ T q) : (∀ x ∈ Icc 0 d, T x = T₁ + (T₂ - T₁) / d * x) ∧ q 0 * A = k * A * (T₁ - T₂) / d := by
  have h1 := c.prevodnost.ne'; have h2 := c.debelina.ne'
  refine ⟨fun x hx => ?_, by rw [(ravna_R c).2]; ring⟩
  obtain ⟨-, a, b⟩ := ravna c x hx
  rw [a, b]; field_simp; ring

example := (ravna_povzetek rz).1 1 (by constructor <;> norm_num)

/-- Trije upori kot razmerja temperaturne razlike in toka (razlike niso 0).
trditev: UNI-ULFKKT-KI2/prevod-toplote#upori-povzetek
besedilo: »Toplotni upor $R_t = \Delta T/\Phi$: ravna stena $d/(\lambda A)$, valjasta $\ln(r_2/r_1)/(2\pi\lambda L)$, krogelna $(1/r_1 - 1/r_2)/(4\pi\lambda)$.« -/
theorem upori_povzetek : (∀ {k A d T₁ T₂ : ℝ} {T q : ℝ → ℝ}, Ravna k A d T₁ T₂ T q → T₁ ≠ T₂ → (T₁ - T₂) / (q 0 * A) = d / (k * A)) ∧
    (∀ {k L r₁ r₂ T₁ T₂ F : ℝ} {T : ℝ → ℝ}, Valj k L r₁ r₂ T₁ T₂ T F → T₁ ≠ T₂ → (T₁ - T₂) / F = log (r₂ / r₁) / (2 * π * k * L)) ∧
    ∀ {k r₁ r₂ T₁ T₂ F : ℝ} {T : ℝ → ℝ}, Krogla k r₁ r₂ T₁ T₂ T F → T₁ ≠ T₂ → (T₁ - T₂) / F = (1 / r₁ - 1 / r₂) / (4 * π * k) :=
  ⟨fun c h => upor_ravna c h, fun c h => upor_valj c h, fun c h => upor_krogla c h⟩

example := upori_povzetek.1 (rz) (by norm_num)
example := upori_povzetek.2.1 (vz) (by have := mul_pos (mul_pos two_pos pi_pos) (valj_R vz).2.2; linarith)
example := upori_povzetek.2.2 (kz) (by have := (krogla_R kz).2; linarith)

/-- Izpeljava: stalna gostota toka, stalen odvod, tok.
trditev: UNI-ULFKKT-KI2/prevod-toplote#ravna-za-izpit
besedilo: »izpeljavo linearnega profila in $\Phi = \lambda A\Delta T/d$ za ravno steno« -/
theorem ravna_za_izpit {k A d T₁ T₂ : ℝ} {T q : ℝ → ℝ} (c : Ravna k A d T₁ T₂ T q) :
    (∀ x ∈ Icc 0 d, q x = q 0) ∧ (∀ x ∈ Ioo 0 d, deriv T x = -q 0 / k) ∧ (∃ a b, ∀ x ∈ Icc 0 d, T x = a * x + b) ∧ q 0 * A = k * A * (T₁ - T₂) / d := by
  obtain ⟨a, b⟩ := linearen_profil c
  exact ⟨fun x hx => (ravna c x hx).1, fun x hx => by rw [(a x hx).1.deriv, (a x hx).2], b, (ravna_povzetek c).2⟩

example := (ravna_za_izpit rz).1 1 (by constructor <;> norm_num)
example := (ravna_za_izpit rz).2.1 1 (by constructor <;> norm_num)

/-! ## Naloga 1: inkubator -/

/-- Ploskovni upor stene na 0,0001 (natančno 1,33346) in upor stene s ploščino 1,30.
trditev: UNI-ULFKKT-KI2/prevod-toplote#inkubator-stena
besedilo: »Stena (zaporedne plasti), najprej ploskovni upor: $R_A = 2 \cdot 0{,}0010/16 + 0{,}040/0{,}030 \approx 1{,}3334\,\mathrm{m^2\,K/W}$, nato $R_s = 1{,}3334/1{,}30\,\mathrm{K/W} \approx 1{,}026\,\mathrm{K/W}$.« -/
theorem inkubator_stena : |2 * 0.0010 / 16 + 0.040 / 0.030 - (1.3334 : ℝ)| ≤ 0.0001 ∧ |(2 * 0.0010 / 16 + 0.040 / 0.030) / 1.30 - (1.026 : ℝ)| ≤ 0.0005 ∧ |1.3334 / 1.30 - (1.026 : ℝ)| ≤ 0.0005 := by
  refine ⟨?_, ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num

/-- Ploskovni upor vrat in upor vrat s ploščino 0,20.
trditev: UNI-ULFKKT-KI2/prevod-toplote#inkubator-vrata
besedilo: »Vrata: $R_A = 2 \cdot 0{,}0040/1{,}0 + 0{,}010/0{,}026 \approx 0{,}3926\,\mathrm{m^2\,K/W}$, nato $R_v = 0{,}3926/0{,}20\,\mathrm{K/W} \approx 1{,}963\,\mathrm{K/W}$.« -/
theorem inkubator_vrata : |2 * 0.0040 / 1.0 + 0.010 / 0.026 - (0.3926 : ℝ)| ≤ 0.00005 ∧ |(2 * 0.0040 / 1.0 + 0.010 / 0.026) / 0.20 - (1.963 : ℝ)| ≤ 0.0005 ∧ |0.3926 / 0.20 - (1.963 : ℝ)| ≤ 0.0005 := by
  refine ⟨?_, ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num

/-- Tok skozi troslojno steno s ploščino A: plasti v stiku, isti tok.
pomozno -/
theorem troslojna {k₁ k₂ A d₁ d₂ T₁ T₂ T₃ T₄ : ℝ} {t₁ t₂ t₃ q₁ q₂ q₃ : ℝ → ℝ} (a : Ravna k₁ A d₁ T₁ T₂ t₁ q₁) (b : Ravna k₂ A d₂ T₂ T₃ t₂ q₂) (c : Ravna k₁ A d₁ T₃ T₄ t₃ q₃)
    (h : q₁ 0 = q₂ 0) (h' : q₂ 0 = q₃ 0) : q₁ 0 * A = (T₁ - T₄) / ((2 * d₁ / k₁ + d₂ / k₂) / A) := by
  have := a.ploscina.ne'
  rw [(tri a b c h h').1, div_div_eq_mul_div, show d₁ / k₁ + d₂ / k₂ + d₁ / k₁ = 2 * d₁ / k₁ + d₂ / k₂ by ring]; ring

/-- Tokova skozi stene in vrata (vsaka pot troslojna, obe med 37 °C in 22 °C).
trditev: UNI-ULFKKT-KI2/prevod-toplote#inkubator-tokova
besedilo: »Stene in vrata so vzporedne poti med istima temperaturama: $\Phi_s = 15/1{,}026\,\mathrm{W} \approx 14{,}62\,\mathrm{W}$, $\Phi_v = 15/1{,}963\,\mathrm{W} \approx 7{,}64\,\mathrm{W}$.« -/
theorem inkubator_tokova {T₂ T₃ S₂ S₃ : ℝ} {t₁ t₂ t₃ q₁ q₂ q₃ s₁ s₂ s₃ p₁ p₂ p₃ : ℝ → ℝ} (a : Ravna 16 1.30 0.0010 37 T₂ t₁ q₁) (b : Ravna 0.030 1.30 0.040 T₂ T₃ t₂ q₂)
    (c : Ravna 16 1.30 0.0010 T₃ 22 t₃ q₃) (h : q₁ 0 = q₂ 0) (h' : q₂ 0 = q₃ 0) (a' : Ravna 1.0 0.20 0.0040 37 S₂ s₁ p₁) (b' : Ravna 0.026 0.20 0.010 S₂ S₃ s₂ p₂)
    (c' : Ravna 1.0 0.20 0.0040 S₃ 22 s₃ p₃) (k : p₁ 0 = p₂ 0) (k' : p₂ 0 = p₃ 0) :
    |q₁ 0 * 1.30 - 14.62| ≤ 0.005 ∧ |p₁ 0 * 0.20 - 7.64| ≤ 0.005 ∧ |15 / 1.026 - (14.62 : ℝ)| ≤ 0.005 ∧ |15 / 1.963 - (7.64 : ℝ)| ≤ 0.005 := by
  rw [troslojna a b c h h', troslojna a' b' c' k k']
  refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num

example := inkubator_tokova (sloj 37 (15 / (2 * 0.0010 / 16 + 0.040 / 0.030)) (by norm_num) (by norm_num) (by norm_num)) (sloj _ (15 / (2 * 0.0010 / 16 + 0.040 / 0.030)) (by norm_num) (by norm_num) (by norm_num))
  (sloj' (15 / (2 * 0.0010 / 16 + 0.040 / 0.030)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)) (by rfl) (by rfl) (sloj 37 (15 / (2 * 0.0040 / 1.0 + 0.010 / 0.026)) (by norm_num) (by norm_num) (by norm_num))
  (sloj _ (15 / (2 * 0.0040 / 1.0 + 0.010 / 0.026)) (by norm_num) (by norm_num) (by norm_num)) (sloj' (15 / (2 * 0.0040 / 1.0 + 0.010 / 0.026)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)) (by rfl) (by rfl)

/-- Upora stene in vrat ter tokova v inkubatorju. -/
noncomputable def Rs : ℝ := (2 * 0.0010 / 16 + 0.040 / 0.030) / 1.30
/-- Upor vrat. -/
noncomputable def Rv : ℝ := (2 * 0.0040 / 1.0 + 0.010 / 0.026) / 0.20

/-- Moč grelnika je vsota tokov po obeh poteh.
trditev: UNI-ULFKKT-KI2/prevod-toplote#inkubator-moc
besedilo: »Moč grelnika: $\Phi = 14{,}62\,\mathrm{W} + 7{,}64\,\mathrm{W} \approx 22{,}3\,\mathrm{W}$.« -/
theorem inkubator_moc : |15 / Rs + 15 / Rv - 22.3| ≤ 0.05 ∧ |14.62 + 7.64 - (22.3 : ℝ)| ≤ 0.05 := by
  rw [Rs, Rv]; refine ⟨?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num

/-- Nadomestni upor (razlika, deljena s celotnim tokom) je kot pri vzporedni vezavi in manjši od obeh.
trditev: UNI-ULFKKT-KI2/prevod-toplote#inkubator-upor
besedilo: »Nadomestni upor: $R = 15/22{,}26\,\mathrm{K/W} \approx 0{,}674\,\mathrm{K/W}$ (manjši od obeh, kot pri vzporednih električnih uporih).« -/
theorem inkubator_upor (R : ℝ) (h : R = 15 / (15 / Rs + 15 / Rv)) : 1 / R = 1 / Rs + 1 / Rv ∧ |R - 0.674| ≤ 0.0005 ∧ |15 / 22.26 - (0.674 : ℝ)| ≤ 0.0005 ∧ R < Rs ∧ R < Rv := by
  rw [h, Rs, Rv]
  refine ⟨by norm_num, ?_, ?_, by norm_num, by norm_num⟩ <;> rw [abs_le] <;> constructor <;> norm_num

example := inkubator_upor _ rfl

/-- Upor stene, pri katerem je skupna izguba 18 W.
trditev: UNI-ULFKKT-KI2/prevod-toplote#inkubator-cilj
besedilo: »Za $18\,\mathrm{W}$ morajo stene prepuščati $18 - 7{,}64 = 10{,}36\,\mathrm{W}$, torej $R_s = 15/10{,}36\,\mathrm{K/W} \approx 1{,}448\,\mathrm{K/W}$ in $R_A = 1{,}448 \cdot 1{,}30\,\mathrm{m^2\,K/W} \approx 1{,}882\,\mathrm{m^2\,K/W}$.« -/
theorem inkubator_cilj (R : ℝ) (hR : 0 < R) (h : 15 / R + 15 / Rv = 18) :
    |15 / R - 10.36| ≤ 0.005 ∧ (18 - 7.64 : ℝ) = 10.36 ∧ |R - 1.448| ≤ 0.0005 ∧ |R * 1.30 - 1.882| ≤ 0.0005 ∧ |15 / 10.36 - (1.448 : ℝ)| ≤ 0.0005 ∧ |1.448 * 1.30 - (1.882 : ℝ)| ≤ 0.0005 := by
  have e : 15 / R = 18 - 15 / Rv := by linarith
  have e' : R = 15 / (18 - 15 / Rv) := by rw [← e]; field_simp
  refine ⟨by rw [e, Rv, abs_le]; constructor <;> norm_num, by norm_num, ?_, ?_, ?_, ?_⟩
  · rw [e', Rv, abs_le]; constructor <;> norm_num
  · rw [e', Rv, abs_le]; constructor <;> norm_num
  · rw [abs_le]; constructor <;> norm_num
  · rw [abs_le]; constructor <;> norm_num

example := inkubator_cilj (15 / (18 - 15 / Rv)) (by rw [Rv]; norm_num) (by rw [Rv]; norm_num)

/-- Debelina pene d, pri kateri je skupna izguba 18 W; račun z zaokroženim uporom da isto.
trditev: UNI-ULFKKT-KI2/prevod-toplote#inkubator-pena
besedilo: »Pena: $d = (1{,}882 - 0{,}000125) \cdot 0{,}030\,\mathrm{m} \approx 0{,}0565\,\mathrm{m}$.« -/
theorem inkubator_pena (d : ℝ) (hd : 0 < d) (h : 15 / ((2 * 0.0010 / 16 + d / 0.030) / 1.30) + 15 / Rv = 18) :
    d = (1.30 * (15 / (18 - 15 / Rv)) - 0.000125) * 0.030 ∧ |d - 0.0565| ≤ 0.00005 ∧ |(1.882 - 0.000125) * 0.030 - (0.0565 : ℝ)| ≤ 0.00005 := by
  have R0 : 0 < (2 * 0.0010 / 16 + d / 0.030) / 1.30 := by positivity
  have e : 15 / ((2 * 0.0010 / 16 + d / 0.030) / 1.30) = 18 - 15 / Rv := by linarith
  have e' : (2 * 0.0010 / 16 + d / 0.030) / 1.30 = 15 / (18 - 15 / Rv) := by rw [← e]; field_simp
  have e2 : d = (1.30 * (15 / (18 - 15 / Rv)) - 0.000125) * 0.030 := by rw [← e']; field_simp; ring
  refine ⟨e2, ?_, by rw [abs_le]; constructor <;> norm_num⟩
  rw [e2, Rv, abs_le]; constructor <;> norm_num

example := inkubator_pena ((1.30 * (15 / (18 - 15 / Rv)) - 0.000125) * 0.030) (by rw [Rv]; norm_num) (by rw [Rv]; norm_num)

/-! ## Naloga 2 -/

/-- Zapis zakona v eni razsežnosti iz vektorskega in smer toka proti nižji temperaturi (λ > 0).
trditev: UNI-ULFKKT-KI2/prevod-toplote#zakon-naloga
besedilo: »Zakon: $\vec{q} = -\lambda\nabla T$, v eni razsežnosti $q_x = -\lambda\,\mathrm{d}T/\mathrm{d}x$; $\lambda > 0$ je toplotna prevodnost, minus pomeni tok proti nižji temperaturi.« -/
theorem zakon_naloga {T : E → ℝ} {G p : E} (h : HasGradientAt T G p) (k : ℝ) (hk : 0 < k) :
    (-(k • G)) 0 = -k * deriv (fun s : ℝ => T (p + s • EuclideanSpace.single 0 (1 : ℝ))) 0 ∧ (G ≠ 0 → deriv (fun s : ℝ => T (p + s • -(k • G))) 0 < 0) ∧
      (0 < (-(k • G)) 0 ↔ deriv (fun s : ℝ => T (p + s • EuclideanSpace.single 0 (1 : ℝ))) 0 < 0) :=
  ⟨fourier_v h k 0, smer_toka h k hk, predznak k _ _ hk (fourier_v h k 0)⟩

example := (zakon_naloga (grad_zgled 0) 0.6 (by norm_num)).2.1 (by simp)

/-- Iz bilance je odvod gostote toka 0, iz zakona pa odvod temperature stalen.
trditev: UNI-ULFKKT-KI2/prevod-toplote#pogoji-naloga
besedilo: »Tedaj iz bilance sledi $\mathrm{d}q/\mathrm{d}x = 0$, iz zakona pa $\mathrm{d}T/\mathrm{d}x = -q/\lambda = $ konst.« -/
theorem pogoji_naloga {k A d T₁ T₂ : ℝ} {T q : ℝ → ℝ} (c : Ravna k A d T₁ T₂ T q) : ∀ x ∈ Ioo 0 d, deriv q x = 0 ∧ deriv T x = -q x / k ∧ -q x / k = -q 0 / k := fun x hx =>
  ⟨((bilanca c).2 x hx).deriv, ((linearen_profil c).1 x hx).1.deriv, ((linearen_profil c).1 x hx).2⟩

example := pogoji_naloga rz 1 (by constructor <;> norm_num)

/-- Če sta tokova skozi sosednji plasti različna, se toplota Q na stiku spreminja (bilanca stika), zato je v stacionarnem stanju tok isti; skupni upor je vsota uporov.
trditev: UNI-ULFKKT-KI2/prevod-toplote#zaporedne-naloga
besedilo: »Zaporedne plasti: v stacionarnem stanju brez virov skozi vsako plast teče isti $\Phi$, sicer bi se toplota na stiku kopičila in temperatura bi se spreminjala. Padec na plasti $i$ je $\Delta T_i = \Phi R_i$, vsota padcev je celotna razlika, zato $R_\mathrm{sk} = \Delta T/\Phi = \sum R_i$.« -/
theorem zaporedne_naloga : (∀ (Q : ℝ → ℝ) (F G : ℝ), (∀ t, HasDerivAt Q (F - G) t) → ((∀ t, Q t = Q 0) ↔ F = G)) ∧
    ∀ (n : ℕ) (T R : ℕ → ℝ) (F : ℝ), F ≠ 0 → (∀ i < n, T i - T (i + 1) = F * R i) →
      ∑ i ∈ range n, (T i - T (i + 1)) = T 0 - T n ∧ (T 0 - T n) / F = ∑ i ∈ range n, R i := by
  refine ⟨fun Q F G h => ⟨fun c => ?_, fun e t => ?_⟩, fun n T R F hF h => ⟨Finset.sum_range_sub' T n, (zaporedna_dokaz n T R F hF h).2.2.1⟩⟩
  · have q : Q = fun _ => Q 0 := funext c
    have := (h 0).unique (by rw [q]; exact hasDerivAt_const 0 _)
    linarith
  · exact is_const_of_deriv_eq_zero (fun s => (h s).differentiableAt) (fun s => by rw [(h s).deriv, e, sub_self]) t 0

example := zaporedne_naloga.1 (fun _ => 3) 2 2 (fun t => by simpa using hasDerivAt_const t (3 : ℝ))
example := zaporedne_naloga.2 2 (fun i => 30 - 5 * i) (fun _ => 2.5) 2 (by norm_num) (fun i _ => by push_cast; ring)

/-- Dvoslojna stena z isto gostoto toka q ≠ 0: naklona sta |q|/λ, strmejši je v plasti z manjšo prevodnostjo in samo tam.
trditev: UNI-ULFKKT-KI2/prevod-toplote#naklon-naloga
besedilo: »Trditev drži: gostota toka $q$ je v obeh plasteh enaka (enaka ploščina, isti tok), zato je $|\mathrm{d}T/\mathrm{d}x| = q/\lambda$ obratno sorazmeren z $\lambda$. Plast z manjšo $\lambda$ ima strmejši profil.« -/
theorem naklon_naloga {k l A d e T₁ T₂ T₃ : ℝ} {t s p q : ℝ → ℝ} (a : Ravna k A d T₁ T₂ t p) (b : Ravna l A e T₂ T₃ s q) (h : p 0 = q 0) (h0 : p 0 ≠ 0) :
    ∀ x ∈ Ioo 0 d, ∀ y ∈ Ioo 0 e, |deriv t x| = |p 0| / k ∧ |deriv s y| = |p 0| / l ∧ |deriv t x| * k = |deriv s y| * l ∧ (|deriv t x| < |deriv s y| ↔ l < k) := fun x hx y hy => by
  have h1 := a.prevodnost; have h2 := b.prevodnost
  have u : |deriv t x| = |p 0| / k := by rw [((ravna_za_izpit a).2.1 x hx), abs_div, abs_neg, abs_of_pos h1]
  have v : |deriv s y| = |p 0| / l := by rw [((ravna_za_izpit b).2.1 y hy), abs_div, abs_neg, abs_of_pos h2, h]
  refine ⟨u, v, by rw [u, v]; field_simp, ?_⟩
  rw [u, v, div_lt_div_iff_of_pos_left (abs_pos.2 h0) h1 h2]

example := naklon_naloga (sloj 34 2 two_pos one_pos one_pos) (sloj (34 - 2 * (1 / 2)) 2 one_pos one_pos one_pos) (by rfl) (by norm_num) (1 / 2) (by constructor <;> norm_num) (1 / 2)
  (by constructor <;> norm_num)

/-! ## Naloga 3: krogelna plast -/

/-- Fourierov zakon v krogelni plasti.
trditev: UNI-ULFKKT-KI2/prevod-toplote#krogla-fourier
besedilo: »Fourier: $\Phi = -\lambda\,4\pi r^2\,\mathrm{d}T/\mathrm{d}r$, torej $\mathrm{d}T = -\dfrac{\Phi}{4\pi\lambda}\dfrac{\mathrm{d}r}{r^2}$.« -/
theorem krogla_fourier {k r₁ r₂ T₁ T₂ F : ℝ} {T : ℝ → ℝ} (c : Krogla k r₁ r₂ T₁ T₂ T F) :
    ∀ r ∈ Ioo r₁ r₂, F = -k * 4 * π * r ^ 2 * deriv T r ∧ HasDerivAt T (-(F / (4 * π * k)) * (1 / r ^ 2)) r := fun r hr => by
  have h1 := c.prevodnost.ne'; have h3 := (c.notranji.trans hr.1).ne'; have h4 := pi_pos.ne'
  exact ⟨by rw [(krogla_odvod c r hr).deriv]; field_simp, (krogla_odvod c r hr).congr_deriv (by ring)⟩

example := krogla_fourier kz 1.5 (by constructor <;> norm_num)

/-- Integracija in upor (T₁ ≠ T₂).
trditev: UNI-ULFKKT-KI2/prevod-toplote#krogla-upor
besedilo: »Integracija: $T_1 - T_2 = \dfrac{\Phi}{4\pi\lambda}\left(\dfrac{1}{r_1} - \dfrac{1}{r_2}\right)$, torej $R_k = \dfrac{1/r_1 - 1/r_2}{4\pi\lambda}$.« -/
theorem krogla_upor {k r₁ r₂ T₁ T₂ F : ℝ} {T : ℝ → ℝ} (c : Krogla k r₁ r₂ T₁ T₂ T F) :
    T₁ - T₂ = F / (4 * π * k) * (1 / r₁ - 1 / r₂) ∧ (T₁ ≠ T₂ → (T₁ - T₂) / F = (1 / r₁ - 1 / r₂) / (4 * π * k)) := by
  refine ⟨?_, upor_krogla c⟩
  rw [(krogla_R c).1, Rk]; ring

example := (krogla_upor kz).2 (by have := (krogla_R kz).2; linarith)

/-- Upor krogelne plasti je upor ravne stene debeline r₂ − r₁ s ploščino 4πr₁r₂, geometrijsko sredino obeh ploščin.
trditev: UNI-ULFKKT-KI2/prevod-toplote#krogla-ravna
besedilo: »Ker je $\dfrac{1}{r_1} - \dfrac{1}{r_2} = \dfrac{r_2 - r_1}{r_1r_2}$, je $R_k = \dfrac{r_2 - r_1}{\lambda\,4\pi r_1r_2}$: ravna stena debeline $r_2 - r_1$ s ploščino $4\pi r_1r_2$ (geometrijska sredina notranje in zunanje ploščine).« -/
theorem krogla_ravna (k r₁ r₂ : ℝ) (h1 : 0 < r₁) (h2 : 0 < r₂) :
    1 / r₁ - 1 / r₂ = (r₂ - r₁) / (r₁ * r₂) ∧ Rk k r₁ r₂ = (r₂ - r₁) / (k * (4 * π * r₁ * r₂)) ∧ 4 * π * r₁ * r₂ = √((4 * π * r₁ ^ 2) * (4 * π * r₂ ^ 2)) := by
  have e : 1 / r₁ - 1 / r₂ = (r₂ - r₁) / (r₁ * r₂) := by field_simp
  have p := pi_pos
  refine ⟨e, by rw [Rk, e, div_div]; congr 1; ring, ?_⟩
  rw [show (4 * π * r₁ ^ 2) * (4 * π * r₂ ^ 2) = (4 * π * r₁ * r₂) ^ 2 by ring, sqrt_sq (by positivity)]

example := krogla_ravna 0.025 0.2 0.3 (by norm_num) (by norm_num)

/-- Kroglasta posoda (znotraj −20 °C, zunaj 25 °C): ploščina, upor in tok navznoter (−Φ, ker je Φ štet od notranje proti zunanji površini).
trditev: UNI-ULFKKT-KI2/prevod-toplote#krogla-stevilke
besedilo: »Številke: $4\pi r_1r_2 = 4\pi \cdot 0{,}20 \cdot 0{,}30\,\mathrm{m^2} \approx 0{,}754\,\mathrm{m^2}$, $R_k = 0{,}10/(0{,}025 \cdot 0{,}754)\,\mathrm{K/W} \approx 5{,}31\,\mathrm{K/W}$, $\Phi = 45/5{,}31\,\mathrm{W} \approx 8{,}48\,\mathrm{W}$.« -/
theorem krogla_stevilke {T : ℝ → ℝ} {F : ℝ} (c : Krogla 0.025 0.20 0.30 (-20) 25 T F) :
    |4 * π * 0.20 * 0.30 - 0.754| ≤ 0.0005 ∧ Rk 0.025 0.20 0.30 = 0.10 / (0.025 * (4 * π * 0.20 * 0.30)) ∧ |Rk 0.025 0.20 0.30 - 5.31| ≤ 0.005 ∧ -F = 45 / Rk 0.025 0.20 0.30 ∧ |-F - 8.48| ≤ 0.005 ∧
      |45 / 5.31 - (8.48 : ℝ)| ≤ 0.01 := by
  have p := pi_meji; have p0 := pi_pos
  have R : Rk 0.025 0.20 0.30 = 0.10 / (0.025 * (4 * π * 0.20 * 0.30)) := by rw [(krogla_ravna 0.025 0.20 0.30 (by norm_num) (by norm_num)).2.1]; norm_num
  have R' : Rk 0.025 0.20 0.30 = 0.10 / (0.006 * π) := by rw [R]; congr 1; ring
  have f : -F = 45 / Rk 0.025 0.20 0.30 := by rw [eq_div_iff (krogla_R c).2.ne']; have := (krogla_R c).1; linarith
  refine ⟨?_, R, ?_, f, ?_, ?_⟩
  · rw [abs_le]; constructor <;> norm_num <;> linarith
  · rw [R']; refine ulomek (by positivity) _ _ ?_ ?_ <;> norm_num <;> linarith
  · rw [f, R', div_div_eq_mul_div, abs_le]; constructor <;> norm_num <;> linarith
  · rw [abs_le]; constructor <;> norm_num

example := krogla_stevilke (krogla_zgled (F := -45 / Rk 0.025 0.20 0.30) (by norm_num) (by norm_num) (by norm_num)
  (by rw [div_mul_cancel₀ _ (krogla_R (krogla_zgled (k := 0.025) (r₁ := 0.20) (r₂ := 0.30) (T₁ := 0) (F := 0) (by norm_num) (by norm_num) (by norm_num) rfl)).2.ne']; norm_num))

/-! ## Uporaba, številke, natančneje -/

/-- Čas taljenja t pri isti ploščini, debelini, temperaturni razliki in talilni toploti Q je obratno sorazmeren s prevodnostjo; λ = 0,004 namesto 0,035 da 8,75-krat daljši čas.
trditev: UNI-ULFKKT-KI2/prevod-toplote#vakuumski-panel
besedilo: »Vakuumski izolacijski paneli imajo $\lambda$ okoli $0{,}004\,\mathrm{W/(m\,K)}$, kar pri enaki debelini podaljša zdržnost skoraj desetkrat glede na polistiren.« -/
theorem vakuumski_panel (A D d Q t t' : ℝ) (hA : 0 < A) (hD : 0 < D) (hd : 0 < d) (h : 0.035 * A * D / d * t = Q) (h' : 0.004 * A * D / d * t' = Q) : t' = 8.75 * t := by
  have p : 0 < A * D / d := by positivity
  have : A * D / d * (0.004 * t') = A * D / d * (0.035 * t) := by linear_combination h' - h
  have := mul_left_cancel₀ p.ne' this
  norm_num at this ⊢; linarith

example := vakuumski_panel 1 1 1 0.035 1 8.75 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Upor stekla.
trditev: UNI-ULFKKT-KI2/prevod-toplote#steklo-upor
besedilo: »**Upor:** $R_t = d/(\lambda A) = 0{,}0040/(1{,}0 \cdot 1{,}5)\,\mathrm{K/W} \approx 0{,}00267\,\mathrm{K/W}$.« -/
theorem steklo_upor : |0.0040 / (1.0 * 1.5) - (0.00267 : ℝ)| ≤ 0.000005 := by rw [abs_le]; constructor <;> norm_num

/-- Tok skozi steklo iz nezaokroženega upora je natanko 750 W (z zaokroženim 0,00267 bi bil 749 W).
trditev: UNI-ULFKKT-KI2/prevod-toplote#steklo-tok
besedilo: »**Tok:** $\Phi = \Delta T/R_t = 2{,}0/0{,}00267\,\mathrm{W} = 750\,\mathrm{W}$.« -/
theorem steklo_tok {T₁ T₂ : ℝ} {T q : ℝ → ℝ} (c : Ravna 1.0 1.5 0.0040 T₁ T₂ T q) (h : T₁ - T₂ = 2.0) :
    q 0 * 1.5 = 2.0 / (0.0040 / (1.0 * 1.5)) ∧ q 0 * 1.5 = 750 ∧ |2.0 / 0.00267 - (750 : ℝ)| ≤ 1 := by
  rw [(ravna_R c).2, h]; exact ⟨by norm_num, by norm_num, by rw [abs_le]; constructor <;> norm_num⟩

example := steklo_tok (ravna_zgled 12 10 (by norm_num) (by norm_num) (by norm_num)) (by norm_num)

/-- Toplota v eni uri.
trditev: UNI-ULFKKT-KI2/prevod-toplote#steklo-ura
besedilo: »**Na uro:** $Q = 750\,\mathrm{W} \cdot 3600\,\mathrm{s} = 2{,}7 \cdot 10^6\,\mathrm{J} = 2{,}7\,\mathrm{MJ}$.« -/
theorem steklo_ura : (750 * 3600 : ℝ) = 2.7 * 10 ^ 6 ∧ (750 * 3600 / 10 ^ 6 : ℝ) = 2.7 := by norm_num

/-- Ocena d²/a za meso: 1 cm približno 12 minut, dvakratna globina štirikraten čas.
trditev: UNI-ULFKKT-KI2/prevod-toplote#cas-prodora
besedilo: »za $1\,\mathrm{cm}$ mesa ($a \approx 1{,}4 \cdot 10^{-7}\,\mathrm{m^2/s}$) je to okoli $12$ minut, za $2\,\mathrm{cm}$ štirikrat več« -/
theorem cas_prodora : |0.01 ^ 2 / (1.4 * 10⁻¹ ^ 7) / 60 - (12 : ℝ)| ≤ 0.5 ∧ ∀ d a : ℝ, (2 * d) ^ 2 / a = 4 * (d ^ 2 / a) := by
  refine ⟨by rw [abs_le]; constructor <;> norm_num, fun d a => by ring⟩

/-- Enakomerni viri s (= q̇_V) > 0 v steni, tok v eni smeri: iz λT″ = −s sledi kvadratni profil z negativnim vodilnim členom; pri enakih temperaturah površin (T 0 = T d) je
najvišja temperatura natanko na sredini.
trditev: UNI-ULFKKT-KI2/prevod-toplote#viri-v-steni
besedilo: »iz $\lambda\,\mathrm{d}^2T/\mathrm{d}x^2 = -\dot{q}_V$ sledi paraboličen profil« -/
theorem viri_v_steni {k s d : ℝ} {T U : ℝ → ℝ} (hk : 0 < k) (hs : 0 < s) (h1 : ∀ x, HasDerivAt T (U x) x) (h2 : ∀ x, HasDerivAt U (-s / k) x) :
    (∀ x, T x = -(s / (2 * k)) * x ^ 2 + U 0 * x + T 0) ∧ -(s / (2 * k)) < 0 ∧ (0 < d → T 0 = T d → ∀ x, x ≠ d / 2 → T x < T (d / 2)) := by
  have u : ∀ x, U x = -s / k * x + U 0 := fun x => by
    have := is_const_of_deriv_eq_zero (f := fun x => U x - -s / k * x) (fun x => ((h2 x).sub ((hasDerivAt_id' x).const_mul (-s / k))).differentiableAt)
      (fun x => ((h2 x).sub ((hasDerivAt_id' x).const_mul (-s / k))).deriv.trans (by ring)) x 0
    simp only [mul_zero, sub_zero] at this; linarith
  have t : ∀ x, T x = -(s / (2 * k)) * x ^ 2 + U 0 * x + T 0 := fun x => by
    have D : ∀ x, HasDerivAt (fun x => T x - (-(s / (2 * k)) * x ^ 2 + U 0 * x)) 0 x := fun x =>
      ((h1 x).sub (((hasDerivAt_pow 2 x).const_mul (-(s / (2 * k)))).add ((hasDerivAt_id' x).const_mul (U 0)))).congr_deriv (by rw [u x]; push_cast; field_simp; ring)
    have := is_const_of_deriv_eq_zero (fun x => (D x).differentiableAt) (fun x => (D x).deriv) x 0
    simp only [mul_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, add_zero, sub_zero] at this; linarith
  have p : 0 < s / (2 * k) := by positivity
  refine ⟨t, by linarith, fun hd e x hx => ?_⟩
  rw [t d] at e
  have e' : U 0 = s / (2 * k) * d := mul_right_cancel₀ hd.ne' (by linarith)
  rw [t x, t (d / 2), e']
  have : 0 < (x - d / 2) ^ 2 := by have := sub_ne_zero.2 hx; positivity
  nlinarith [mul_pos p this]

example := (viri_v_steni (k := 1) (s := 2) (d := 4) (T := fun x => 4 * x - x ^ 2) (U := fun x => 4 - 2 * x) (by norm_num) (by norm_num)
  (fun x => (((hasDerivAt_id' x).const_mul 4).sub (hasDerivAt_pow 2 x)).congr_deriv (by norm_num)) (fun x => (((hasDerivAt_id' x).const_mul 2).const_sub 4).congr_deriv (by norm_num))).2.2 (by norm_num) (by norm_num) 1 (by norm_num)

/-! ## Preveri se -/

/-- Steklo pri razliki 1 K in ploščini 1 m².
trditev: UNI-ULFKKT-KI2/prevod-toplote#kviz-steklo
besedilo: »$\Phi = \lambda A\Delta T/d = 1 \cdot 1 \cdot 1/0{,}004\,\mathrm{W} = 250\,\mathrm{W}$« -/
theorem kviz_steklo {T₁ T₂ : ℝ} {T q : ℝ → ℝ} (c : Ravna 1 1 0.004 T₁ T₂ T q) (h : T₁ - T₂ = 1) : q 0 * 1 = 1 * 1 * 1 / 0.004 ∧ q 0 * 1 = 250 := by
  rw [(ravna_R c).2, h]; norm_num

example := kviz_steklo (ravna_zgled 11 10 (by norm_num) (by norm_num) (by norm_num)) (by norm_num)

/-- Tok od notranje proti zunanji površini (Φ ≥ 0): naklon je Φ/(2πλrL), sorazmeren z 1/r, profil logaritemski.
trditev: UNI-ULFKKT-KI2/prevod-toplote#kviz-valj
besedilo: »V stacionarnem stanju je $\Phi$ skozi vsak plašč enak, ploščina $2\pi rL$ pa raste z $r$. Zato je $|\mathrm{d}T/\mathrm{d}r| = \Phi/(2\pi\lambda rL)$ sorazmeren z $1/r$, integral pa da $\ln r$.« -/
theorem kviz_valj {k L r₁ r₂ T₁ T₂ F : ℝ} {T : ℝ → ℝ} (c : Valj k L r₁ r₂ T₁ T₂ T F) (hF : 0 ≤ F) :
    (∀ r ∈ Ioo r₁ r₂, |deriv T r| = F / (2 * π * k * r * L) ∧ |deriv T r| = F / (2 * π * k * L) * (1 / r)) ∧ (∀ r s, 0 < L → r < s → 2 * π * r * L < 2 * π * s * L) ∧
      ∀ r ∈ Icc r₁ r₂, T r = T₁ - F / (2 * π * k * L) * (log r - log r₁) := by
  have h1 := c.prevodnost; have h2 := c.dolzina; have h4 := pi_pos
  refine ⟨fun r hr => ?_, fun r s hL h => ?_, fun r hr => by rw [valj_profil c r hr, log_div (c.notranji.trans_le hr.1).ne' c.notranji.ne']⟩
  · have r0 := c.notranji.trans hr.1
    have e : |deriv T r| = F / (2 * π * k * L) * (1 / r) := by
      rw [(valj_odvod c r hr).deriv, neg_div, abs_neg, abs_of_nonneg (by positivity)]; ring
    exact ⟨by rw [e]; field_simp, e⟩
  · have := mul_lt_mul_of_pos_left h (mul_pos (mul_pos two_pos h4) hL); linarith

example := (kviz_valj vz (by have := pi_pos; positivity)).1 1.5 (by constructor <;> norm_num)
example := (kviz_valj vz (by have := pi_pos; positivity)).2.1 1 2 (by norm_num) (by norm_num)
example := (kviz_valj vz (by have := pi_pos; positivity)).2.2 1.5 (by constructor <;> norm_num)

/-- Napačna kombinacija λq/ΔT da 1,2 cm, kar ni prava debelina; iz q = λΔT/d sledi d = λΔT/q.
trditev: UNI-ULFKKT-KI2/prevod-toplote#kviz-napacna-debelina
besedilo: »Izračunal si $\lambda q/\Delta T$ ali podobno napačno kombinacijo. Iz $q = \lambda\Delta T/d$ sledi $d = \lambda\Delta T/q$.« -/
theorem kviz_napacna_debelina : |0.035 * 10 / 30 * 100 - (1.2 : ℝ)| ≤ 0.05 ∧ (∀ q k D d : ℝ, 0 < q → 0 < d → (q = k * D / d ↔ d = k * D / q)) ∧ (0.035 * 10 / 30 : ℝ) ≠ 0.035 * 30 / 10 := by
  refine ⟨by rw [abs_le]; constructor <;> norm_num, fun q k D d hq hd => ?_, by norm_num⟩
  rw [eq_div_iff hd.ne', eq_div_iff hq.ne', mul_comm]

example := kviz_napacna_debelina.2.1 10 0.035 30 0.105 (by norm_num) (by norm_num)

/-- Najmanjša debelina, pri kateri gostota toka pri razliki 30 K ne preseže 10 W/m².
trditev: UNI-ULFKKT-KI2/prevod-toplote#kviz-debelina
besedilo: »$d = \lambda\Delta T/q = 0{,}035 \cdot 30/10\,\mathrm{m} = 0{,}105\,\mathrm{m} = 10{,}5\,\mathrm{cm}$.« -/
theorem kviz_debelina : IsLeast {d : ℝ | 0 < d ∧ 0.035 * 30 / d ≤ 10} (0.035 * 30 / 10) ∧ (0.035 * 30 / 10 : ℝ) = 0.105 ∧ (0.105 * 100 : ℝ) = 10.5 := by
  refine ⟨⟨by constructor <;> norm_num, fun d hd => ?_⟩, by norm_num, by norm_num⟩
  have := (div_le_iff₀ hd.1).1 hd.2
  rw [div_le_iff₀ (by norm_num)]; linarith

/-- Difuzija skozi ravno membrano po zakonu J = −D dc/dx v stacionarnem stanju je ista naloga kot `Ravna` (D namesto λ, c namesto T): J = DΔc/d; pri dvakrat debelejši membrani z istima
koncentracijama na robovih je upor d/D dvakraten, tok pa polovičen.
trditev: UNI-ULFKKT-KI2/prevod-toplote#kviz-difuzija
besedilo: »Po analogiji s $q = \lambda\Delta T/d$ je $J = D\Delta c/d$. Dvakratna debelina pomeni dvakratni »upor« $d/D$ in polovični tok.« -/
theorem kviz_difuzija {D A d c₁ c₂ : ℝ} {c c' J J' : ℝ → ℝ} (a : Ravna D A d c₁ c₂ c J) (b : Ravna D A (2 * d) c₁ c₂ c' J') :
    J 0 = D * (c₁ - c₂) / d ∧ 2 * d / D = 2 * (d / D) ∧ J' 0 = J 0 / 2 := by
  have h1 := (ravna a 0 ⟨le_rfl, a.debelina.le⟩).2.2
  have h2 := (ravna b 0 ⟨le_rfl, b.debelina.le⟩).2.2
  have := a.debelina.ne'
  exact ⟨h1, by ring, by rw [h1, h2]; field_simp⟩

example := kviz_difuzija (ravna_zgled 5 1 one_pos one_pos one_pos) (ravna_zgled 5 1 one_pos one_pos (by norm_num))

end Evklid.Lekcije.UNI_ULFKKT_KI2.PrevodToplote
