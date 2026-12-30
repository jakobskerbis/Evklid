/-
vir: content/lessons/UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe.md
sha256: a1ea4634c94b552a5cea636aaaeb99a5174e6031dcc3eebaebed0e6a3815f650
Model: `D2 f x d`: f je v okolici x odvedljiva in njen odvod ima v x odvod d. `Topl a u x t`, `Val c u x t`, `Lap u x y`: toplotna, valovna in Laplaceova enačba v točki, s parcialnimi odvodi v
tem pomenu. `ToplL` je ista enačba z levim časovnim odvodom (zadošča za princip maksimuma pri t = τ). `Hip`, `Par`, `Eli A B C`: predznak B² − AC za A u_xx + 2B u_xt + C u_tt + … . `Rob X X' κ L`: X″ = κX na [0, L],
X(0) = X(L) = 0. `FD f fx ft`: f je diferenciabilna s parcialnima odvodoma fx, ft. `vr b k a`: vrsta Σ bₙ sin kₙx e^{−akₙ²t}; `dal φ ψ c`: d'Alembertova formula. Vrste imajo v Leanu indeks od 0, zato je člen n + 1
lekcije člen n. Klasične rešitve so dvakrat zvezno odvedljive na vsej ravnini. Fourierov, Fickov, Hookov in gibalni zakon ter enačbi za tlak in hitrost vode so predpostavke modela, enote so izpuščene.
Približki so dokazani z mejo polovice zadnjega zapisanega mesta.
Ni v Leanu: konvergenca sinusne vrste za vsak zvezen in odsekoma zvezno odvedljiv profil (privzeta je vrsta z absolutno konvergentnimi koeficienti), zato tudi ne začetni pogoj pri glini, zgornji rob
nosilca in pravokotni val napetosti kot vsota vrste; zvezna odvisnost v splošnem, rešitev na vsej osi z integralom, Sturm-Liouvillova teorija, neobstoj rešitve obratne naloge za splošen profil, uporabe v
stroki, skice in seznam za izpit.
-/
module

public import Mathlib

@[expose] public section

namespace Evklid.Lekcije.UNI_ULFS_PDEKOMPL.ParcialneDiferencialneEnacbe

open Filter Topology Set MeasureTheory

set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option linter.unnecessarySeqFocus false
/-- Drugi odvod funkcije f v x je d: f je v okolici x odvedljiva z odvodom v, ta pa ima v x odvod d. -/
def D2 (f : ℝ → ℝ) (x d : ℝ) : Prop := ∃ v : ℝ → ℝ, (∀ᶠ y in 𝓝 x, HasDerivAt f (v y) y) ∧ HasDerivAt v d x
/-- Toplotna enačba u_t = a u_xx v točki (x, t). -/
def Topl (a : ℝ) (u : ℝ → ℝ → ℝ) (x t : ℝ) : Prop := ∃ p q, HasDerivAt (fun s => u x s) p t ∧ D2 (fun y => u y t) x q ∧ p = a * q
/-- Valovna enačba u_tt = c² u_xx v točki (x, t). -/
def Val (c : ℝ) (u : ℝ → ℝ → ℝ) (x t : ℝ) : Prop := ∃ p q, D2 (fun s => u x s) t p ∧ D2 (fun y => u y t) x q ∧ p = c ^ 2 * q
/-- Laplaceova enačba u_xx + u_yy = 0 v točki (x, y). -/
def Lap (u : ℝ → ℝ → ℝ) (x y : ℝ) : Prop := ∃ p q, D2 (fun s => u s y) x p ∧ D2 (fun s => u x s) y q ∧ p + q = 0
/-- Enačba A u_xx + 2B u_xy + C u_yy + … = 0 je hiperbolična. -/
def Hip (A B C : ℝ) : Prop := 0 < B ^ 2 - A * C
/-- Enačba je parabolična. -/
def Par (A B C : ℝ) : Prop := B ^ 2 - A * C = 0 ∧ ¬ (A = 0 ∧ B = 0 ∧ C = 0)
/-- Enačba je eliptična. -/
def Eli (A B C : ℝ) : Prop := B ^ 2 - A * C < 0
/-! ## Pomožni izreki -/
/-- Odvod po pravilih; preostane preureditev izraza. -/
macro "odv" : tactic => `(tactic| (
  (try beta_reduce)
  apply HasDerivAt.congr_deriv
  · repeat' first
      | exact hasDerivAt_const _ _
      | exact hasDerivAt_id' _
      | with_reducible apply HasDerivAt.fun_pow
      | with_reducible apply HasDerivAt.fun_add
      | with_reducible apply HasDerivAt.fun_sub
      | with_reducible apply HasDerivAt.fun_neg
      | with_reducible apply HasDerivAt.fun_mul
      | with_reducible apply HasDerivAt.exp
      | with_reducible apply HasDerivAt.sin
      | with_reducible apply HasDerivAt.cos
      | with_reducible apply HasDerivAt.sinh
      | with_reducible apply HasDerivAt.cosh
  all_goals first | ring1 | (norm_num; done) | (norm_num; ring1)))
/-- pomozno -/ theorem d2 {f v w : ℝ → ℝ} (h1 : ∀ y, HasDerivAt f (v y) y) (h2 : ∀ y, HasDerivAt v (w y) y) (x : ℝ) : D2 f x (w x) := ⟨v, .of_forall h1, h2 x⟩
/-- pomozno -/ theorem d2add {f g : ℝ → ℝ} {x p q : ℝ} (hf : D2 f x p) (hg : D2 g x q) : D2 (fun y => f y + g y) x (p + q) := by obtain ⟨v, v1, v2⟩ := hf; obtain ⟨w, w1, w2⟩ := hg; exact ⟨fun y => v y + w y, by filter_upwards [v1, w1] with y h1 h2 using h1.fun_add h2, v2.fun_add w2⟩
/-- pomozno -/ theorem d2mul {f : ℝ → ℝ} {x p : ℝ} (c : ℝ) (hf : D2 f x p) : D2 (fun y => c * f y) x (c * p) := by obtain ⟨v, v1, v2⟩ := hf; exact ⟨fun y => c * v y, by filter_upwards [v1] with y h1 using h1.const_mul c, v2.const_mul c⟩
/-- pomozno -/ theorem d2con (c x : ℝ) : D2 (fun _ => c) x 0 := ⟨fun _ => 0, .of_forall fun _ => hasDerivAt_const _ _, hasDerivAt_const _ _⟩
/-- pomozno -/ theorem d2un {f : ℝ → ℝ} {x p q : ℝ} (h1 : D2 f x p) (h2 : D2 f x q) : p = q := by obtain ⟨v, v1, v2⟩ := h1; obtain ⟨w, w1, w2⟩ := h2; exact v2.unique (w2.congr_of_eventuallyEq (by filter_upwards [v1, w1] with y h1 h2 using h1.unique h2))
/-- Superpozicija rešitev toplotne enačbe.
pomozno -/
theorem tsup {a : ℝ} {u v : ℝ → ℝ → ℝ} {x t : ℝ} (α β : ℝ) (hu : Topl a u x t) (hv : Topl a v x t) : Topl a (fun x t => α * u x t + β * v x t) x t := by obtain ⟨p, q, h1, h2, h3⟩ := hu; obtain ⟨r, s, k1, k2, k3⟩ := hv; exact ⟨_, _, (h1.const_mul α).fun_add (k1.const_mul β), d2add (d2mul α h2) (d2mul β k2), by rw [h3, k3]; ring⟩
/-- pomozno -/ theorem tcon (a c x t : ℝ) : Topl a (fun _ _ => c) x t := ⟨0, 0, hasDerivAt_const _ _, d2con _ _, by ring⟩
/-- V lokalnem maksimumu je drugi odvod največ 0.
pomozno -/
theorem d2max {f : ℝ → ℝ} {x q : ℝ} (h : D2 f x q) (hm : ∀ᶠ y in 𝓝 x, f y ≤ f x) : q ≤ 0 := by
  obtain ⟨v, h1, h2⟩ := h; have v0 : v x = 0 := IsLocalMax.hasDerivAt_eq_zero hm h1.self_of_nhds; by_contra hq
  have s : ∀ᶠ y in 𝓝[>] x, 0 < v y := by
    have := (hasDerivAt_iff_tendsto_slope.mp h2).mono_left (nhdsWithin_mono x (show Ioi x ⊆ {x}ᶜ by intro y hy; exact ne_of_gt hy)); filter_upwards [this.eventually (lt_mem_nhds (not_le.mp hq)), self_mem_nhdsWithin] with y hy hxy; rw [slope_def_field, v0, sub_zero] at hy; exact (div_pos_iff_of_pos_right (sub_pos.mpr hxy)).mp hy
  obtain ⟨b, hb, B⟩ := (mem_nhdsGT_iff_exists_Ioc_subset).mp (s.and (nhdsWithin_le_nhds (h1.and hm))); have hb : x < b := hb; have m : StrictMonoOn f (Icc x b) := strictMonoOn_of_deriv_pos (convex_Icc x b) (fun y hy => by
      rcases eq_or_lt_of_le hy.1 with e | e
      · rw [← e]; exact h1.self_of_nhds.continuousAt.continuousWithinAt
      · exact (B ⟨e, hy.2⟩).2.1.continuousAt.continuousWithinAt) fun y hy => by
      rw [interior_Icc] at hy; have := B ⟨hy.1, hy.2.le⟩; rw [this.2.1.deriv]; exact this.1
  exact absurd (B ⟨hb, le_rfl⟩).2.2 (not_le.mpr (m (left_mem_Icc.mpr hb.le) (right_mem_Icc.mpr hb.le) hb))
/-- pomozno -/ theorem dlev {f : ℝ → ℝ} {t p : ℝ} (h : HasDerivWithinAt f p (Iic t) t) (hm : ∀ᶠ s in 𝓝[<] t, f s ≤ f t) : 0 ≤ p := by
  have := (hasDerivWithinAt_iff_tendsto_slope.mp h); rw [Iic_sdiff_right] at this; refine ge_of_tendsto this ?_; filter_upwards [hm, self_mem_nhdsWithin] with s h1 h2; rw [slope_def_field]; exact div_nonneg_of_nonpos (by linarith) (by have : s < t := h2; linarith)
/-- Toplotna enačba z levim odvodom po času (tako je pogoj smiseln tudi ob končnem času). -/
def ToplL (a : ℝ) (u : ℝ → ℝ → ℝ) (x t : ℝ) : Prop := ∃ p q, HasDerivWithinAt (fun s => u x s) p (Iic t) t ∧ D2 (fun y => u y t) x q ∧ p = a * q
/-- pomozno -/ theorem tl {a : ℝ} {u : ℝ → ℝ → ℝ} {x t : ℝ} (h : Topl a u x t) : ToplL a u x t := by obtain ⟨p, q, h1, h2, h3⟩ := h; exact ⟨p, q, h1.hasDerivWithinAt, h2, h3⟩
/-- V maksimumu funkcije w = u − εt ni notranja točka.
pomozno -/
theorem noter {a : ℝ} {u : ℝ → ℝ → ℝ} {x t L τ ε : ℝ} (ha : 0 ≤ a) (hε : 0 < ε) (hx : x ∈ Ioo 0 L) (ht : t ∈ Ioc 0 τ) (h : ToplL a u x t) (hm : ∀ y ∈ Icc 0 L, ∀ s ∈ Icc 0 τ, u y s - ε * s ≤ u x t - ε * t) : False := by
  obtain ⟨p, q, h1, h2, h3⟩ := h; have a1 : 0 ≤ p - ε := by have k : HasDerivWithinAt (fun s => u x s - ε * s) (p - ε * 1) (Iic t) t := h1.fun_sub ((hasDerivWithinAt_id t _).const_mul ε); rw [mul_one] at k; refine dlev k ?_; filter_upwards [Ioo_mem_nhdsLT ht.1] with s hs using hm x ⟨hx.1.le, hx.2.le⟩ s ⟨hs.1.le, hs.2.le.trans ht.2⟩
  have a2 : q ≤ 0 := d2max h2 (by
    filter_upwards [Ioo_mem_nhds hx.1 hx.2] with y hy
    have := hm y ⟨hy.1.le, hy.2.le⟩ t ⟨ht.1.le, ht.2⟩; linarith)
  have := mul_nonpos_of_nonneg_of_nonpos ha a2; linarith
/-- Princip maksimuma za toplotno enačbo.
pomozno -/
theorem maks {a : ℝ} {u : ℝ → ℝ → ℝ} {L τ M : ℝ} (ha : 0 ≤ a) (hτ : 0 ≤ τ) (hc : ContinuousOn (fun z : ℝ × ℝ => u z.1 z.2) (Icc 0 L ×ˢ Icc 0 τ)) (he : ∀ x ∈ Ioo 0 L, ∀ t ∈ Ioc 0 τ, ToplL a u x t)
    (hb : ∀ x ∈ Icc 0 L, ∀ t ∈ Icc 0 τ, (t = 0 ∨ x = 0 ∨ x = L) → u x t ≤ M) : ∀ x ∈ Icc 0 L, ∀ t ∈ Icc 0 τ, u x t ≤ M := by
  intro x hx t ht; have k : ∀ ε > 0, u x t ≤ M + ε * τ := fun ε hε => by
    obtain ⟨⟨x0, t0⟩, h0, hm⟩ := (isCompact_Icc.prod isCompact_Icc).exists_isMaxOn ⟨(x, t), hx, ht⟩ (hc.sub (g := fun z : ℝ × ℝ => ε * z.2) (by fun_prop)); have hm : ∀ y ∈ Icc 0 L, ∀ s ∈ Icc 0 τ, u y s - ε * s ≤ u x0 t0 - ε * t0 := fun y hy s hs => hm (show (y, s) ∈ Icc 0 L ×ˢ Icc 0 τ from ⟨hy, hs⟩)
    have e1 := hm x hx t ht; have e2 := mul_le_mul_of_nonneg_left ht.2 hε.le; have e3 := mul_nonneg hε.le h0.2.1; by_cases b : t0 = 0 ∨ x0 = 0 ∨ x0 = L
    · linarith [hb x0 h0.1 t0 h0.2 b]
    · push Not at b
      have i1 : x0 ∈ Ioo 0 L := ⟨lt_of_le_of_ne h0.1.1 (Ne.symm b.2.1), lt_of_le_of_ne h0.1.2 b.2.2⟩; have i2 : t0 ∈ Ioc 0 τ := ⟨lt_of_le_of_ne h0.2.1 (Ne.symm b.1), h0.2.2⟩; exact (noter ha hε i1 i2 (he x0 i1 t0 i2) hm).elim
  (refine le_of_forall_pos_le_add fun δ hδ => (k (δ / (τ + 1)) (by positivity)).trans ?_); (have : δ / (τ + 1) * τ ≤ δ := by rw [div_mul_eq_mul_div, div_le_iff₀ (by linarith)]; nlinarith); linarith
/-- Princip maksimuma za Laplaceovo enačbo na pravokotniku.
pomozno -/
theorem lmaks {u : ℝ → ℝ → ℝ} {L H M : ℝ} (hc : ContinuousOn (fun z : ℝ × ℝ => u z.1 z.2) (Icc 0 L ×ˢ Icc 0 H)) (he : ∀ x ∈ Ioo 0 L, ∀ y ∈ Ioo 0 H, Lap u x y)
    (hb : ∀ x ∈ Icc 0 L, ∀ y ∈ Icc 0 H, (x = 0 ∨ x = L ∨ y = 0 ∨ y = H) → u x y ≤ M) : ∀ x ∈ Icc 0 L, ∀ y ∈ Icc 0 H, u x y ≤ M := by
  intro x hx y hy; have k : ∀ ε > 0, u x y ≤ M + ε * L ^ 2 := fun ε hε => by
    obtain ⟨⟨x0, y0⟩, h0, hm⟩ := (isCompact_Icc.prod isCompact_Icc).exists_isMaxOn ⟨(x, y), hx, hy⟩ (hc.add (g := fun z : ℝ × ℝ => ε * z.1 ^ 2) (by fun_prop)); have hm : ∀ s ∈ Icc 0 L, ∀ r ∈ Icc 0 H, u s r + ε * s ^ 2 ≤ u x0 y0 + ε * x0 ^ 2 := fun s hs r hr => hm (show (s, r) ∈ Icc 0 L ×ˢ Icc 0 H from ⟨hs, hr⟩)
    (have e1 := hm x hx y hy; have e2 : ε * x0 ^ 2 ≤ ε * L ^ 2 := by have := h0.1.1; have := h0.1.2; gcongr); (have e3 : 0 ≤ ε * x ^ 2 := by positivity); by_cases b : x0 = 0 ∨ x0 = L ∨ y0 = 0 ∨ y0 = H
    · linarith [hb x0 h0.1 y0 h0.2 b]
    · push Not at b
      have i1 : x0 ∈ Ioo 0 L := ⟨lt_of_le_of_ne h0.1.1 (Ne.symm b.1), lt_of_le_of_ne h0.1.2 b.2.1⟩; have i2 : y0 ∈ Ioo 0 H := ⟨lt_of_le_of_ne h0.2.1 (Ne.symm b.2.2.1), lt_of_le_of_ne h0.2.2 b.2.2.2⟩; obtain ⟨p, q, h1, h2, h3⟩ := he x0 i1 y0 i2
      have a1 := d2max (d2add h1 (d2mul ε (d2 (f := fun s => s ^ 2) (v := fun s => 2 * s) (w := fun _ => 2) (fun s => by odv) (fun s => by odv) x0))) (by filter_upwards [Ioo_mem_nhds i1.1 i1.2] with s hs using hm s ⟨hs.1.le, hs.2.le⟩ y0 h0.2)
      have a2 := d2max h2 (by
        filter_upwards [Ioo_mem_nhds i2.1 i2.2] with r hr
        have := hm x0 h0.1 r ⟨hr.1.le, hr.2.le⟩; linarith)
      linarith
  (refine le_of_forall_pos_le_add fun δ hδ => (k (δ / (L ^ 2 + 1)) (by positivity)).trans ?_); (have : δ / (L ^ 2 + 1) * L ^ 2 ≤ δ := by rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity)]; nlinarith); linarith
/-- f ima parcialna odvoda fx, ft (kot funkcija dveh spremenljivk je diferenciabilna).
pomozno -/
def FD (f fx ft : ℝ → ℝ → ℝ) : Prop := ∀ z : ℝ × ℝ, HasFDerivAt (fun z : ℝ × ℝ => f z.1 z.2) (fx z.1 z.2 • ContinuousLinearMap.fst ℝ ℝ ℝ + ft z.1 z.2 • ContinuousLinearMap.snd ℝ ℝ ℝ) z
/-- Dvakrat zvezno odvedljiva funkcija dveh spremenljivk: parcialni odvodi in enakost mešanih.
pomozno -/
theorem c2 {u : ℝ → ℝ → ℝ} (h : ContDiff ℝ 2 fun z : ℝ × ℝ => u z.1 z.2) : ∃ ux ut uxx uxt utt : ℝ → ℝ → ℝ, FD u ux ut ∧ FD ux uxx uxt ∧ FD ut uxt utt ∧
    (Continuous fun z : ℝ × ℝ => ux z.1 z.2) ∧ (Continuous fun z : ℝ × ℝ => ut z.1 z.2) ∧ (Continuous fun z : ℝ × ℝ => uxx z.1 z.2) ∧ (Continuous fun z : ℝ × ℝ => uxt z.1 z.2) ∧ Continuous fun z : ℝ × ℝ => utt z.1 z.2 := by
  (set U := fun z : ℝ × ℝ => u z.1 z.2 with hU); have d1 : ContDiff ℝ 1 (fderiv ℝ U) := h.fderiv_right (by norm_num); have dd : Continuous (fderiv ℝ (fderiv ℝ U)) := d1.continuous_fderiv one_ne_zero; have sy : ∀ z a b, fderiv ℝ (fderiv ℝ U) z a b = fderiv ℝ (fderiv ℝ U) z b a := fun z a b => (h.contDiffAt.isSymmSndFDerivAt (by simp)) a b
  have lin : ∀ (T : ℝ × ℝ →L[ℝ] ℝ), T = T (1, 0) • ContinuousLinearMap.fst ℝ ℝ ℝ + T (0, 1) • ContinuousLinearMap.snd ℝ ℝ ℝ := fun T => by ext <;> simp
  have dv : ∀ e z, HasFDerivAt (fun z => fderiv ℝ U z e) (fderiv ℝ (fderiv ℝ U) z (1, 0) e • ContinuousLinearMap.fst ℝ ℝ ℝ + fderiv ℝ (fderiv ℝ U) z (0, 1) e • ContinuousLinearMap.snd ℝ ℝ ℝ) z := fun e z => by
    have : HasFDerivAt (fun z => fderiv ℝ U z e) _ z := (ContinuousLinearMap.apply ℝ ℝ e).hasFDerivAt.comp z ((d1.differentiable one_ne_zero) z).hasFDerivAt; exact this.congr_fderiv ((lin _).trans (by simp))
  refine ⟨fun x t => fderiv ℝ U (x, t) (1, 0), fun x t => fderiv ℝ U (x, t) (0, 1), fun x t => fderiv ℝ (fderiv ℝ U) (x, t) (1, 0) (1, 0), fun x t => fderiv ℝ (fderiv ℝ U) (x, t) (0, 1) (1, 0), fun x t => fderiv ℝ (fderiv ℝ U) (x, t) (0, 1) (0, 1), ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro z; have := ((h.differentiable two_ne_zero) z).hasFDerivAt; rw [lin (fderiv ℝ U z)] at this; exact this
  · exact dv (1, 0)
  · intro z; have := dv (0, 1) z; rw [sy z (1, 0) (0, 1)] at this; exact this
  · exact d1.continuous.clm_apply continuous_const
  · exact d1.continuous.clm_apply continuous_const
  · exact (dd.clm_apply continuous_const).clm_apply continuous_const
  · exact (dd.clm_apply continuous_const).clm_apply continuous_const
  · exact (dd.clm_apply continuous_const).clm_apply continuous_const
/-- Verižno pravilo vzdolž premice (α + βs, γ + δs).
pomozno -/
theorem prem {f fx ft : ℝ → ℝ → ℝ} (h : FD f fx ft) {g k : ℝ → ℝ} {g' k' s : ℝ} (hg : HasDerivAt g g' s) (hk : HasDerivAt k k' s) : HasDerivAt (fun s => f (g s) (k s)) (fx (g s) (k s) * g' + ft (g s) (k s) * k') s := by have := (h (g s, k s)).comp_hasDerivAt s (hg.prodMk hk); exact this.congr_deriv (by simp)
/-- pomozno -/ theorem fdx {f fx ft : ℝ → ℝ → ℝ} (h : FD f fx ft) (x t : ℝ) : HasDerivAt (fun y => f y t) (fx x t) x := (prem h (hasDerivAt_id' x) (hasDerivAt_const x t)).congr_deriv (by ring)
/-- pomozno -/ theorem fdt {f fx ft : ℝ → ℝ → ℝ} (h : FD f fx ft) (x t : ℝ) : HasDerivAt (fun s => f x s) (ft x t) t := (prem h (hasDerivAt_const t x) (hasDerivAt_id' t)).congr_deriv (by ring)
/-! ## Od bilance do enačb -/
/-- pomozno -/ theorem d2lim {f : ℝ → ℝ} {x q l : ℝ} (c : ℝ) (h : D2 f x q) (w : ℝ → ℝ) (hw : ∀ᶠ y in 𝓝 x, HasDerivAt f (w y) y) (hl : Tendsto (fun h => (c * w (x + h) - c * w x) / h) (𝓝[≠] 0) (𝓝 l)) : l = c * q := by
  obtain ⟨v, v1, v2⟩ := h; have k : HasDerivAt (fun y => c * w y) (c * q) x := (v2.congr_of_eventuallyEq (by filter_upwards [v1, hw] with y h1 h2 using h2.unique h1)).const_mul c; refine tendsto_nhds_unique hl ((hasDerivAt_iff_tendsto_slope_zero.mp k).congr fun h => ?_); rw [smul_eq_mul, div_eq_inv_mul]
/-- Iz bilance ϱ c_p S Δx u_t ≈ S(j(x) − j(x + Δx)), v limiti Δx → 0, in Fourierovega zakona j = −λ u_x (predpostavki modela) sledi u_t = λ/(ϱ c_p) u_xx.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#bilanca
besedilo: »Delimo s $S\,\Delta x$ in pošljemo $\Delta x$ proti nič, nato vstavimo Fourierov zakon $j = -\lambda\frac{\partial u}{\partial x}$. Pri stalnih $\rho$, $c_p$, $\lambda$ in brez virov ostane **toplotna** ali **difuzijska enačba**:« -/
theorem bilanca (r cp S l p q x : ℝ) (f fx j : ℝ → ℝ) (hr : 0 < r) (hc : 0 < cp) (hS : 0 < S) (hf : ∀ᶠ y in 𝓝 x, HasDerivAt f (fx y) y) (h2 : D2 f x q) (hj : ∀ y, j y = -l * fx y)
    (hb : Tendsto (fun h => S * (j x - j (x + h)) / (S * h)) (𝓝[≠] 0) (𝓝 (r * cp * p))) : p = l / (r * cp) * q := by
  have := d2lim (l := r * cp * p) l h2 fx hf (hb.congr' (by
    filter_upwards [self_mem_nhdsWithin] with h hh
    rw [mul_div_mul_left _ _ hS.ne', hj, hj]; ring))
  field_simp; linarith
/-- pomozno -/ theorem kv2 (x : ℝ) : HasDerivAt (fun y : ℝ => y ^ 2) (2 * x) x ∧ D2 (fun y : ℝ => y ^ 2) x 2 := ⟨by odv, d2 (v := fun y => 2 * y) (w := fun _ => 2) (fun y => by odv) (fun y => by odv) x⟩
example := bilanca 1 1 1 1 2 2 0 (fun y => y ^ 2) (fun y => 2 * y) (fun y => -1 * (2 * y)) one_pos one_pos one_pos (.of_forall fun y => (kv2 y).1) ((kv2 0).2) (fun _ => rfl)
  (tendsto_const_nhds.congr' (by filter_upwards [self_mem_nhdsWithin] with h hh; have : h ≠ 0 := hh; field_simp; ring))
/-- pomozno -/ theorem mt (a k x t : ℝ) : Topl a (fun x t => Real.sin (k * x) * Real.exp (-(a * k ^ 2 * t))) x t ∧ Topl a (fun x t => Real.cos (k * x) * Real.exp (-(a * k ^ 2 * t))) x t := by
  refine ⟨⟨-(a * k ^ 2) * (Real.sin (k * x) * Real.exp (-(a * k ^ 2 * t))), -k ^ 2 * (Real.sin (k * x) * Real.exp (-(a * k ^ 2 * t))), by odv, ?_, by ring⟩, -(a * k ^ 2) * (Real.cos (k * x) * Real.exp (-(a * k ^ 2 * t))), -k ^ 2 * (Real.cos (k * x) * Real.exp (-(a * k ^ 2 * t))), by odv, ?_, by ring⟩
  · exact d2 (v := fun y => k * (Real.cos (k * y) * Real.exp (-(a * k ^ 2 * t)))) (w := fun y => -k ^ 2 * (Real.sin (k * y) * Real.exp (-(a * k ^ 2 * t)))) (fun y => by odv) (fun y => by odv) x
  · exact d2 (v := fun y => -k * (Real.sin (k * y) * Real.exp (-(a * k ^ 2 * t)))) (w := fun y => -k ^ 2 * (Real.cos (k * y) * Real.exp (-(a * k ^ 2 * t)))) (fun y => by odv) (fun y => by odv) x
/-- Enačba za temperaturo: iz ϱ c_p u_t = −j_x in j = −λ u_x dobimo u_t = a u_xx z a = λ/(ϱ c_p); enačba ima neničelne rešitve.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#toplotna-enacba
besedilo: »$$\frac{\partial u}{\partial t} = a\,\frac{\partial^2u}{\partial x^2}$$« -/
theorem toplotna_enacba (r cp l a : ℝ) (hr : 0 < r) (hc : 0 < cp) (ha : a = l / (r * cp)) : (∀ (u : ℝ → ℝ → ℝ) (x t p q : ℝ), HasDerivAt (fun s => u x s) p t → D2 (fun y => u y t) x q → (r * cp * p = l * q ↔ Topl a u x t)) ∧
    ∀ k x t : ℝ, Topl a (fun x t => Real.sin (k * x) * Real.exp (-(a * k ^ 2 * t))) x t := by
  refine ⟨fun u x t p q h1 h2 => ⟨fun h => ⟨p, q, h1, h2, by rw [ha]; field_simp; linarith⟩, fun ⟨p', q', k1, k2, k3⟩ => ?_⟩, fun k x t => (mt a k x t).1⟩; rw [h1.unique k1, d2un h2 k2, k3, ha]; field_simp
example := (toplotna_enacba 1 1 1 1 one_pos one_pos (by norm_num)).1 (fun _ _ => 0) 0 0 0 0 (hasDerivAt_const _ _) (d2con _ _)
/-- pomozno -/ theorem mv (c k x t : ℝ) : Val c (fun x t => Real.sin (k * x) * Real.cos (c * k * t)) x t ∧ Val c (fun x t => Real.sin (k * x) * Real.sin (c * k * t)) x t := by
  refine ⟨⟨-(c * k) ^ 2 * (Real.sin (k * x) * Real.cos (c * k * t)), -k ^ 2 * (Real.sin (k * x) * Real.cos (c * k * t)), ?_, ?_, by ring⟩, -(c * k) ^ 2 * (Real.sin (k * x) * Real.sin (c * k * t)), -k ^ 2 * (Real.sin (k * x) * Real.sin (c * k * t)), ?_, ?_, by ring⟩
  · exact d2 (v := fun y => -(c * k) * (Real.sin (k * x) * Real.sin (c * k * y))) (w := fun y => -(c * k) ^ 2 * (Real.sin (k * x) * Real.cos (c * k * y))) (fun y => by odv) (fun y => by odv) t
  · exact d2 (v := fun y => k * (Real.cos (k * y) * Real.cos (c * k * t))) (w := fun y => -k ^ 2 * (Real.sin (k * y) * Real.cos (c * k * t))) (fun y => by odv) (fun y => by odv) x
  · exact d2 (v := fun y => (c * k) * (Real.sin (k * x) * Real.cos (c * k * y))) (w := fun y => -(c * k) ^ 2 * (Real.sin (k * x) * Real.sin (c * k * y))) (fun y => by odv) (fun y => by odv) t
  · exact d2 (v := fun y => k * (Real.cos (k * y) * Real.sin (c * k * t))) (w := fun y => -k ^ 2 * (Real.sin (k * y) * Real.sin (c * k * t))) (fun y => by odv) (fun y => by odv) x
/-- Newtonov zakon za kos strune dolžine Δx: prečna sila F u_x(x + Δx) − F u_x(x), deljena z Δx, gre proti μ u_tt (predpostavka modela). Od tod valovna enačba s c = √(F/μ).
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#valovna-enacba
besedilo: »$$\frac{\partial^2u}{\partial t^2} = c^2\,\frac{\partial^2u}{\partial x^2}, \quad c = \sqrt{\frac{F}{\mu}}$$« -/
theorem valovna_enacba (F μ x t p q : ℝ) (u : ℝ → ℝ → ℝ) (ux : ℝ → ℝ) (hF : 0 < F) (hμ : 0 < μ) (h1 : D2 (fun s => u x s) t p) (h2 : D2 (fun y => u y t) x q) (hu : ∀ᶠ y in 𝓝 x, HasDerivAt (fun y => u y t) (ux y) y)
    (hN : Tendsto (fun h => (F * ux (x + h) - F * ux x) / h) (𝓝[≠] 0) (𝓝 (μ * p))) : Val √(F / μ) u x t ∧ p = √(F / μ) ^ 2 * q := by
  (have e : p = √(F / μ) ^ 2 * q := by have := d2lim F h2 ux hu hN; rw [Real.sq_sqrt (by positivity)]; field_simp; linarith); exact ⟨⟨p, q, h1, h2, e⟩, e⟩
example := valovna_enacba 1 1 0 0 0 0 (fun _ _ => 0) (fun _ => 0) one_pos one_pos (d2con _ _) (d2con _ _) (.of_forall fun _ => hasDerivAt_const _ _) (by simp)
/-- Vzdolžni valovi v palici: ϱ u_tt = E u_xx je valovna enačba s c = √(E/ϱ).
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#palica-hitrost
besedilo: »To je **valovna enačba**. Enako obliko imajo enačbe za vzdolžne valove v palici ($c = \sqrt{E/\rho}$), tlak v cevi in napetost na vodu brez izgub.« -/
theorem palica_hitrost (E r : ℝ) (hE : 0 < E) (hr : 0 < r) (u : ℝ → ℝ → ℝ) (x t p q : ℝ) (h1 : D2 (fun s => u x s) t p) (h2 : D2 (fun y => u y t) x q) : r * p = E * q ↔ Val √(E / r) u x t := by
  have s : √(E / r) ^ 2 = E / r := Real.sq_sqrt (by positivity); refine ⟨fun h => ⟨p, q, h1, h2, by rw [s]; field_simp; linarith⟩, fun ⟨p', q', k1, k2, k3⟩ => ?_⟩; rw [d2un h1 k1, d2un h2 k2, k3, s]; field_simp
example := palica_hitrost 1 1 one_pos one_pos (fun _ _ => 0) 0 0 0 0 (d2con _ _) (d2con _ _)
/-- V stacionarnem stanju (u_t = 0) iz u_t = a(u_xx + u_yy) ostane Laplaceova enačba.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#laplace
besedilo: »$$\frac{\partial^2u}{\partial x^2} + \frac{\partial^2u}{\partial y^2} = 0$$« -/
theorem laplace (a ut x y p q : ℝ) (u : ℝ → ℝ → ℝ) (ha : 0 < a) (h1 : D2 (fun s => u s y) x p) (h2 : D2 (fun s => u x s) y q) (h : ut = a * (p + q)) (h0 : ut = 0) : p + q = 0 ∧ Lap u x y := by (have : p + q = 0 := by rw [h0] at h; exact (mul_eq_zero.mp h.symm).resolve_left ha.ne'); exact ⟨this, p, q, h1, h2, this⟩
example := laplace 1 0 0 0 0 0 (fun _ _ => 0) one_pos (d2con _ _) (d2con _ _) (by norm_num) rfl
/-- Operator 𝓛u = u_t − a u_xx je linearen: vrednost na αu + βv je α𝓛u + β𝓛v.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#linearnost
besedilo: »Enačba je **linearna**, če je oblike $\mathcal L u = f$, kjer za operator velja $\mathcal L(\alpha u + \beta v) = \alpha\mathcal Lu + \beta\mathcal Lv$« -/
theorem linearnost (a α β x t p q r s : ℝ) (u v : ℝ → ℝ → ℝ) (h1 : HasDerivAt (fun s => u x s) p t) (h2 : D2 (fun y => u y t) x q) (h3 : HasDerivAt (fun s => v x s) r t) (h4 : D2 (fun y => v y t) x s) :
    ∃ P Q, HasDerivAt (fun s => α * u x s + β * v x s) P t ∧ D2 (fun y => α * u y t + β * v y t) x Q ∧ P - a * Q = α * (p - a * q) + β * (r - a * s) :=
  ⟨_, _, (h1.const_mul α).fun_add (h3.const_mul β), d2add (d2mul α h2) (d2mul β h4), by ring⟩
example := linearnost 1 2 3 0 0 0 0 0 0 (fun _ _ => 0) (fun _ _ => 1) (hasDerivAt_const _ _) (d2con _ _) (hasDerivAt_const _ _) (d2con _ _)
/-- Valovna enačba c² u_xx − u_tt = 0 ima A = c², B = 0, C = −1.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#hiperbolicna
besedilo: »**hiperbolična**, če je $B^2 - AC > 0$,« -/
theorem hiperbolicna : (∀ A B C : ℝ, Hip A B C ↔ B ^ 2 - A * C > 0) ∧ ∀ c : ℝ, c ≠ 0 → Hip (c ^ 2) 0 (-1) := ⟨fun _ _ _ => Iff.rfl, fun c hc => (by have : 0 < c ^ 2 := pow_pos (abs_pos.mpr hc) 2 |>.trans_eq (sq_abs c); unfold Hip; linarith : Hip (c ^ 2) 0 (-1))⟩
example := hiperbolicna.2 1 one_ne_zero
/-- Toplotna enačba a u_xx − u_t = 0 ima A = a, B = C = 0.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#parabolicna
besedilo: »**parabolična**, če je $B^2 - AC = 0$ in niso vsi trije koeficienti nič,« -/
theorem parabolicna : (∀ A B C : ℝ, Par A B C ↔ B ^ 2 - A * C = 0 ∧ ¬ (A = 0 ∧ B = 0 ∧ C = 0)) ∧ ∀ a : ℝ, a ≠ 0 → Par a 0 0 := ⟨fun _ _ _ => Iff.rfl, fun a ha => ⟨by ring, fun h => ha h.1⟩⟩
example := parabolicna.2 1 one_ne_zero
/-- Laplaceova enačba ima A = C = 1, B = 0.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#elipticna
besedilo: »**eliptična**, če je $B^2 - AC < 0$.« -/
theorem elipticna : (∀ A B C : ℝ, Eli A B C ↔ B ^ 2 - A * C < 0) ∧ Eli 1 0 1 := ⟨fun _ _ _ => Iff.rfl, by unfold Eli; norm_num⟩
/-- Tip enačbe u_xx + 4u_xy + u_yy = 0.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#preizkus-tip
besedilo: »$B = 2$, torej $4 - 1 = 3 > 0$, hiperbolična.« -/
theorem preizkus_tip : (4 : ℝ) = 2 * 2 ∧ (2 ^ 2 - 1 * 1 : ℝ) = 3 ∧ Hip 1 2 1 := ⟨by norm_num, by norm_num, by unfold Hip; norm_num⟩
/-- Tok j = −λ u_x skozi konec je 0 natanko tedaj, ko je u_x = 0 (λ > 0).
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#izoliran-konec
besedilo: »Izoliran konec palice pomeni $u_x = 0$« -/
theorem izoliran_konec (l ux : ℝ) (hl : 0 < l) : -l * ux = 0 ↔ ux = 0 := by rw [mul_eq_zero, or_iff_right (neg_ne_zero.mpr hl.ne')]
example := izoliran_konec 1 0 one_pos
/-! ## Separacija -/
/-- Za u = X(x)T(t) z neničelnima faktorjema in a ≠ 0 je toplotna enačba enakovredna T′/(aT) = X″/X; če to velja za vse x in t, sta obe strani ista konstanta.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#separacija
besedilo: »$$\frac{T'(t)}{aT(t)} = \frac{X''(x)}{X(x)}$$« -/
theorem separacija : (∀ (a : ℝ) (X T : ℝ → ℝ) (x t T' X'' : ℝ), a ≠ 0 → X x ≠ 0 → T t ≠ 0 → HasDerivAt T T' t → D2 X x X'' → (Topl a (fun x t => X x * T t) x t ↔ T' / (a * T t) = X'' / X x)) ∧ ∀ f g : ℝ → ℝ, (∀ t x, f t = g x) → ∃ κ, (∀ t, f t = κ) ∧ ∀ x, g x = κ := by
  refine ⟨fun a X T x t T' X'' ha hX hT h1 h2 => ?_, fun f g h => ⟨g 0, fun t => h t 0, fun x => (h 0 x).symm.trans (h 0 0)⟩⟩; have k1 : HasDerivAt (fun s => X x * T s) (X x * T') t := h1.const_mul _; have k2 : D2 (fun y => X y * T t) x (T t * X'') := by have := d2mul (T t) h2; simpa only [mul_comm (T t)] using this
  rw [div_eq_div_iff (mul_ne_zero ha hT) hX]; refine ⟨fun ⟨p, q, e1, e2, e3⟩ => ?_, fun h => ⟨_, _, k1, k2, by linear_combination h⟩⟩; have a1 := k1.unique e1; have a2 := d2un k2 e2; rw [← a1, ← a2] at e3; linear_combination e3
example := separacija.1 1 (fun _ => 1) (fun _ => 1) 0 0 0 0 one_ne_zero one_ne_zero one_ne_zero (hasDerivAt_const _ _) (d2con _ _)
/-- Rešitev enačbe X″ = κX na [0, L] z X(0) = X(L) = 0. -/
structure Rob (X X' : ℝ → ℝ) (κ L : ℝ) : Prop where
  d1 : ∀ x ∈ Icc 0 L, HasDerivAt X (X' x) x
  d2 : ∀ x ∈ Icc 0 L, HasDerivAt X' (κ * X x) x
  r0 : X 0 = 0
  rL : X L = 0
/-- pomozno -/ theorem kap {X X' : ℝ → ℝ} {κ L : ℝ} (hL : 0 < L) (h : Rob X X' κ L) : -∫ x in (0 : ℝ)..L, X' x ^ 2 = κ * ∫ x in (0 : ℝ)..L, X x ^ 2 := by
  (have cX : ContinuousOn X (uIcc 0 L) := by rw [uIcc_of_le hL.le]; exact fun x hx => (h.d1 x hx).continuousAt.continuousWithinAt); (have cX' : ContinuousOn X' (uIcc 0 L) := by rw [uIcc_of_le hL.le]; exact fun x hx => (h.d2 x hx).continuousAt.continuousWithinAt); have s1 : ContinuousOn (fun x => X' x ^ 2) (uIcc 0 L) := cX'.pow 2
  have s2 : ContinuousOn (fun x => κ * X x ^ 2) (uIcc 0 L) := (cX.pow 2).const_mul κ
  have k := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := 0) (b := L) (f := fun x => X x * X' x) (f' := fun x => X' x ^ 2 + κ * X x ^ 2) (fun x hx => by rw [uIcc_of_le hL.le] at hx; exact ((h.d1 x hx).fun_mul (h.d2 x hx)).congr_deriv (by ring)) (s1.add s2).intervalIntegrable
  rw [intervalIntegral.integral_add s1.intervalIntegrable s2.intervalIntegrable, intervalIntegral.integral_const_mul, h.r0, h.rL] at k; linarith
/-- Enakost po integraciji po delih.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#energijska-enakost
besedilo: »$$-\int_0^L X'(x)^2\,\mathrm dx = \kappa\int_0^L X(x)^2\,\mathrm dx$$« -/
theorem energijska_enakost (X X' : ℝ → ℝ) (κ L : ℝ) (hL : 0 < L) (h : Rob X X' κ L) : -∫ x in (0 : ℝ)..L, X' x ^ 2 = κ * ∫ x in (0 : ℝ)..L, X x ^ 2 := kap hL h
/-- pomozno -/ theorem robs : Rob Real.sin Real.cos (-1) Real.pi := ⟨fun x _ => Real.hasDerivAt_sin x, fun x _ => (Real.hasDerivAt_cos x).congr_deriv (by ring), Real.sin_zero, Real.sin_pi⟩
example := energijska_enakost Real.sin Real.cos (-1) Real.pi Real.pi_pos robs
/-- Zvezna nenegativna funkcija z integralom 0 je 0.
pomozno -/
theorem nic {f : ℝ → ℝ} {L : ℝ} (hL : 0 < L) (hc : ContinuousOn f (Icc 0 L)) (h0 : ∀ x ∈ Icc 0 L, 0 ≤ f x) (h : ∫ x in (0 : ℝ)..L, f x ≤ 0) : ∀ x ∈ Icc 0 L, f x = 0 := fun x hx => by by_contra e; have := intervalIntegral.integral_pos hL hc (fun y hy => h0 y ⟨hy.1.le, hy.2⟩) ⟨x, hx, lt_of_le_of_ne (h0 x hx) (Ne.symm e)⟩; linarith
/-- pomozno -/ theorem kapneg {X X' : ℝ → ℝ} {κ L : ℝ} (hL : 0 < L) (h : Rob X X' κ L) (hn : ∃ x ∈ Icc 0 L, X x ≠ 0) : κ < 0 := by
  (have cX : ContinuousOn X (Icc 0 L) := fun x hx => (h.d1 x hx).continuousAt.continuousWithinAt); (have cX' : ContinuousOn X' (Icc 0 L) := fun x hx => (h.d2 x hx).continuousAt.continuousWithinAt); by_contra k; have e := kap hL h; have i : 0 ≤ ∫ x in (0 : ℝ)..L, X x ^ 2 := intervalIntegral.integral_nonneg hL.le fun x _ => sq_nonneg _
  have := mul_nonneg (not_lt.mp k) i; have z := nic (f := fun x => X' x ^ 2) hL (cX'.pow 2) (fun x _ => sq_nonneg _) (by linarith); obtain ⟨x, hx, hx0⟩ := hn; refine hx0 ((constant_of_has_deriv_right_zero cX (fun y hy => ?_) x hx).trans h.r0)
  have := h.d1 y ⟨hy.1, hy.2.le⟩; rw [pow_eq_zero_iff two_ne_zero |>.mp (z y ⟨hy.1, hy.2.le⟩)] at this; exact this.hasDerivWithinAt
/-- pomozno -/ theorem robr {X X' : ℝ → ℝ} {k L : ℝ} (hk : 0 < k) (h : Rob X X' (-k ^ 2) L) : ∀ x ∈ Icc 0 L, X x = X' 0 / k * Real.sin (k * x) := by
  have E : ∀ x ∈ Icc 0 L, HasDerivAt (fun x => (X' x - X' 0 * Real.cos (k * x)) ^ 2 + k ^ 2 * (X x - X' 0 / k * Real.sin (k * x)) ^ 2) 0 x := fun x hx => by
    have a : HasDerivAt (fun x => X' x - X' 0 * Real.cos (k * x)) (-k ^ 2 * X x + X' 0 * k * Real.sin (k * x)) x := ((h.d2 x hx).fun_sub (((hasDerivAt_id' x).const_mul k).cos.const_mul (X' 0))).congr_deriv (by ring)
    have b : HasDerivAt (fun x => X x - X' 0 / k * Real.sin (k * x)) (X' x - X' 0 * Real.cos (k * x)) x := ((h.d1 x hx).fun_sub (((hasDerivAt_id' x).const_mul k).sin.const_mul (X' 0 / k))).congr_deriv (by field_simp); exact ((a.fun_pow 2).fun_add ((b.fun_pow 2).const_mul (k ^ 2))).congr_deriv (by push_cast; field_simp; ring)
  intro x hx; have := constant_of_has_deriv_right_zero (fun y hy => (E y hy).continuousAt.continuousWithinAt) (fun y hy => (E y ⟨hy.1, hy.2.le⟩).hasDerivWithinAt) x hx
  (simp only [mul_zero, Real.cos_zero, Real.sin_zero, mul_one, sub_self, h.r0] at this; have s : k ^ 2 * (X x - X' 0 / k * Real.sin (k * x)) ^ 2 = 0 := by nlinarith [sq_nonneg (X' x - X' 0 * Real.cos (k * x)), mul_nonneg (sq_nonneg k) (sq_nonneg (X x - X' 0 / k * Real.sin (k * x)))]); have := (mul_eq_zero.mp s).resolve_left (by positivity)
  linarith [pow_eq_zero_iff two_ne_zero |>.mp this]
/-- Neničelna rešitev ima κ < 0; s κ = −k², k > 0, je večkratnik sin kx in velja sin kL = 0.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#kapa-negativna
besedilo: »Za neničelno $X$ je $\kappa < 0$, saj bi $\kappa = 0$ pomenilo $X' = 0$ in zaradi robu $X = 0$. Pišemo $\kappa = -k^2$. Rešitev $X = \sin kx$ izpolni pogoj $X(L) = 0$ le pri« -/
theorem kapa_negativna (X X' : ℝ → ℝ) (κ L : ℝ) (hL : 0 < L) (h : Rob X X' κ L) (hn : ∃ x ∈ Icc 0 L, X x ≠ 0) : κ < 0 ∧ ∃ k > 0, κ = -k ^ 2 ∧ (∃ B, B ≠ 0 ∧ ∀ x ∈ Icc 0 L, X x = B * Real.sin (k * x)) ∧ Real.sin (k * L) = 0 := by
  (have k0 := kapneg hL h hn; have kk : κ = -√(-κ) ^ 2 := by rw [Real.sq_sqrt (by linarith)]; ring); have p : 0 < √(-κ) := Real.sqrt_pos.mpr (by linarith); refine ⟨k0, _, p, kk, ?_⟩; (rw [kk] at h; have R := robr p h; have B : X' 0 / √(-κ) ≠ 0 := fun e => by obtain ⟨x, hx, hx0⟩ := hn; exact hx0 (by rw [R x hx, e, zero_mul])); refine ⟨⟨_, B, R⟩, ?_⟩
  have := R L ⟨hL.le, le_rfl⟩; rw [h.rL] at this; exact (mul_eq_zero.mp this.symm).resolve_left B
example := kapa_negativna Real.sin Real.cos (-1) Real.pi Real.pi_pos robs ⟨Real.pi / 2, ⟨by linarith [Real.pi_pos], by linarith [Real.pi_pos]⟩, by simp⟩
/-- Za k > 0 je sin kL = 0 natanko pri k = nπ/L, n = 1, 2, 3, ….
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#lastne-vrednosti
besedilo: »$$k_n = \frac{n\pi}{L}, \quad n = 1, 2, 3, \dots$$« -/
theorem lastne_vrednosti (L k : ℝ) (hL : 0 < L) (hk : 0 < k) : Real.sin (k * L) = 0 ↔ ∃ n : ℕ, 1 ≤ n ∧ k = n * Real.pi / L := by
  have p := Real.pi_pos; rw [Real.sin_eq_zero_iff]; constructor
  · rintro ⟨n, hn⟩
    (have n0 : 0 < (n : ℝ) := by have := mul_pos hk hL; rw [← hn] at this; exact (pos_iff_pos_of_mul_pos this).mpr p); have n0 : 0 < n := by exact_mod_cast n0
    lift n to ℕ using n0.le
    exact ⟨n, by omega, by rw [eq_div_iff hL.ne', ← hn]; push_cast; rfl⟩
  · rintro ⟨n, -, rfl⟩; exact ⟨n, by push_cast; field_simp⟩
example := lastne_vrednosti 1 1 one_pos one_pos
/-- Časovna enačba T′ = −ak²T ima natanko rešitve T = T(0)e^{−ak²t}.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#casovni-del
besedilo: »Enačba za $T$ da $T = e^{-ak_n^2t}$« -/
theorem casovni_del (a k : ℝ) (T : ℝ → ℝ) : (∀ t, HasDerivAt T (-(a * k ^ 2) * T t) t) ↔ ∀ t, T t = T 0 * Real.exp (-(a * k ^ 2 * t)) := by
  constructor
  · intro h t; (have d : ∀ t, HasDerivAt (fun t => T t * Real.exp (a * k ^ 2 * t)) 0 t := fun t => ((h t).fun_mul (((hasDerivAt_id' t).const_mul (a * k ^ 2)).exp)).congr_deriv (by ring)); have := is_const_of_deriv_eq_zero (fun t => (d t).differentiableAt) (fun t => (d t).deriv) t 0
    simp only [mul_zero, Real.exp_zero, mul_one] at this; rw [← this, mul_assoc, ← Real.exp_add, add_neg_cancel, Real.exp_zero, mul_one]
  · intro h t; (have e : T = fun t => T 0 * Real.exp (-(a * k ^ 2 * t)) := funext h); (have : HasDerivAt (fun t => T 0 * Real.exp (-(a * k ^ 2 * t))) (-(a * k ^ 2) * (T 0 * Real.exp (-(a * k ^ 2 * t)))) t := by odv); rw [← h t, ← e] at this; exact this
/-! ## Vrsta po sinusih -/
/-- pomozno -/ theorem sums {a c d t : ℝ} (ha : 0 < a) (hc : 0 < c) (hd : 0 ≤ d) (ht : 0 < t) : Summable fun n : ℕ => (1 + (c * n + d) ^ 2) * Real.exp (-(a * (c * n + d) ^ 2 * t)) := by
  (have g : Summable fun n : ℕ => (1 + 2 / (a * t)) * Real.exp (-(a * c ^ 2 * t / 2)) ^ n := (summable_geometric_of_lt_one (Real.exp_pos _).le (by rw [← Real.exp_zero]; refine Real.exp_lt_exp.mpr (neg_lt_zero.mpr (by positivity)))).mul_left _); (refine g.of_nonneg_of_le (fun n => by positivity) fun n => ?_); set k := c * (n : ℝ) + d with hk
  (have k1 : c * n ≤ k := by linarith); have k2 : c ^ 2 * n ≤ k ^ 2 := by (have : (n : ℝ) ≤ (n : ℝ) ^ 2 := by exact_mod_cast Nat.le_self_pow two_ne_zero n); (have : (c * n) ^ 2 ≤ k ^ 2 := by gcongr); nlinarith [sq_nonneg c]
  have e1 : 1 + k ^ 2 ≤ (1 + 2 / (a * t)) * Real.exp (a * k ^ 2 * t / 2) := by
    have x := Real.add_one_le_exp (a * k ^ 2 * t / 2); have y : 1 ≤ Real.exp (a * k ^ 2 * t / 2) := Real.one_le_exp (by positivity); (have z : k ^ 2 = 2 / (a * t) * (a * k ^ 2 * t / 2) := by field_simp); (have w : 2 / (a * t) * (a * k ^ 2 * t / 2) ≤ 2 / (a * t) * Real.exp (a * k ^ 2 * t / 2) := by gcongr; linarith); rw [add_mul, one_mul]; linarith
  calc _ ≤ (1 + 2 / (a * t)) * Real.exp (a * k ^ 2 * t / 2) * Real.exp (-(a * k ^ 2 * t)) := by gcongr
    _ = (1 + 2 / (a * t)) * Real.exp (-(a * k ^ 2 * t / 2)) := by rw [mul_assoc, ← Real.exp_add]; congr 2; ring
    _ ≤ (1 + 2 / (a * t)) * Real.exp (-(a * c ^ 2 * t / 2)) ^ n := by (rw [← Real.exp_nat_mul]; gcongr; have : a * t / 2 * (c ^ 2 * n) ≤ a * t / 2 * k ^ 2 := by gcongr); linarith
/-- Vrsta Σ bₙ sin(kₙx) e^{−akₙ²t}. -/
noncomputable def vr (b k : ℕ → ℝ) (a x t : ℝ) : ℝ := ∑' n, b n * (Real.sin (k n * x) * Real.exp (-(a * k n ^ 2 * t)))
/-- Vrsta z omejenimi koeficienti reši toplotno enačbo za t > 0.
pomozno -/
theorem vrT {b k : ℕ → ℝ} {a B : ℝ} (ha : 0 < a) (hB : ∀ n, |b n| ≤ B) (hs : ∀ t > 0, Summable fun n => (1 + k n ^ 2) * Real.exp (-(a * k n ^ 2 * t))) (x : ℝ) {t : ℝ} (ht : 0 < t) :
    Topl a (vr b k a) x t ∧ (∀ᶠ y in 𝓝 x, HasDerivAt (fun y => vr b k a y t) (∑' n, b n * (k n * (Real.cos (k n * y) * Real.exp (-(a * k n ^ 2 * t))))) y) := by
  have B0 : 0 ≤ B := (abs_nonneg _).trans (hB 0); have s0 : ∀ y, ∀ s > 0, Summable fun n => b n * (Real.sin (k n * y) * Real.exp (-(a * k n ^ 2 * s))) := fun y s hs' => ((hs s hs').mul_left B).of_norm_bounded fun n => by
    rw [norm_mul, norm_mul, Real.norm_eq_abs, Real.norm_eq_abs, Real.norm_eq_abs, Real.abs_exp]; have := Real.abs_sin_le_one (k n * y); gcongr
    · exact hB n
    · nlinarith [sq_nonneg (k n)]
  have kk : ∀ n, |k n| ≤ 1 + k n ^ 2 := fun n => by rw [← sq_abs]; nlinarith [sq_nonneg (|k n| - 1), abs_nonneg (k n)]
  have s1 : ∀ y, Summable fun n => b n * (k n * (Real.cos (k n * y) * Real.exp (-(a * k n ^ 2 * t)))) := fun y => ((hs t ht).mul_left B).of_norm_bounded fun n => by
    simp only [norm_mul, Real.norm_eq_abs, Real.abs_exp]; rw [show |k n| * (|Real.cos (k n * y)| * Real.exp (-(a * k n ^ 2 * t))) = |k n| * |Real.cos (k n * y)| * Real.exp (-(a * k n ^ 2 * t)) by ring]; have := Real.abs_cos_le_one (k n * y); gcongr
    · exact hB n
    · nlinarith [kk n, abs_nonneg (k n), abs_nonneg (Real.cos (k n * y))]
  have d1 : ∀ y, HasDerivAt (fun y => vr b k a y t) (∑' n, b n * (k n * (Real.cos (k n * y) * Real.exp (-(a * k n ^ 2 * t))))) y := fun y =>
    hasDerivAt_tsum_of_isPreconnected ((hs t ht).mul_left B) isOpen_univ isPreconnected_univ (g := fun n y => b n * (Real.sin (k n * y) * Real.exp (-(a * k n ^ 2 * t)))) (g' := fun n y => b n * (k n * (Real.cos (k n * y) * Real.exp (-(a * k n ^ 2 * t))))) (fun n y _ => by odv) (fun n y _ => by
      simp only [norm_mul, Real.norm_eq_abs, Real.abs_exp]; rw [show |k n| * (|Real.cos (k n * y)| * Real.exp (-(a * k n ^ 2 * t))) = |k n| * |Real.cos (k n * y)| * Real.exp (-(a * k n ^ 2 * t)) by ring]; have := Real.abs_cos_le_one (k n * y); gcongr
      · exact hB n
      · nlinarith [kk n, abs_nonneg (k n), abs_nonneg (Real.cos (k n * y))]) (mem_univ 0) (s0 0 t ht) (mem_univ y)
  have d2 : HasDerivAt (fun y => ∑' n, b n * (k n * (Real.cos (k n * y) * Real.exp (-(a * k n ^ 2 * t))))) (∑' n, -k n ^ 2 * (b n * (Real.sin (k n * x) * Real.exp (-(a * k n ^ 2 * t))))) x :=
    hasDerivAt_tsum_of_isPreconnected ((hs t ht).mul_left B) isOpen_univ isPreconnected_univ (g := fun n y => b n * (k n * (Real.cos (k n * y) * Real.exp (-(a * k n ^ 2 * t))))) (g' := fun n y => -k n ^ 2 * (b n * (Real.sin (k n * y) * Real.exp (-(a * k n ^ 2 * t))))) (fun n y _ => by odv) (fun n y _ => by
      simp only [norm_mul, norm_neg, norm_pow, Real.norm_eq_abs, Real.abs_exp, sq_abs]; rw [show k n ^ 2 * (|b n| * (|Real.sin (k n * y)| * Real.exp (-(a * k n ^ 2 * t)))) = |b n| * (k n ^ 2 * |Real.sin (k n * y)| * Real.exp (-(a * k n ^ 2 * t))) by ring]; have := Real.abs_sin_le_one (k n * y); gcongr
      · exact hB n
      · nlinarith [sq_nonneg (k n)]) (mem_univ 0) (s1 0) (mem_univ x)
  have d3 : HasDerivAt (fun s => vr b k a x s) (∑' n, -(a * k n ^ 2) * (b n * (Real.sin (k n * x) * Real.exp (-(a * k n ^ 2 * t))))) t :=
    hasDerivAt_tsum_of_isPreconnected (((hs (t / 2) (by linarith)).mul_left a).mul_left B) isOpen_Ioi isPreconnected_Ioi (t := Ioi (t / 2)) (g := fun n s => b n * (Real.sin (k n * x) * Real.exp (-(a * k n ^ 2 * s)))) (g' := fun n s => -(a * k n ^ 2) * (b n * (Real.sin (k n * x) * Real.exp (-(a * k n ^ 2 * s))))) (fun n y _ => by odv) (fun n s hs => by
      simp only [norm_mul, norm_neg, norm_pow, Real.norm_eq_abs, Real.abs_exp, sq_abs, abs_of_pos ha]; rw [show a * k n ^ 2 * (|b n| * (|Real.sin (k n * x)| * Real.exp (-(a * k n ^ 2 * s)))) = |b n| * (a * (k n ^ 2 * |Real.sin (k n * x)| * Real.exp (-(a * k n ^ 2 * s)))) by ring]; have := Real.abs_sin_le_one (k n * x); have hs : t / 2 < s := hs; gcongr
      · exact hB n
      · nlinarith [sq_nonneg (k n)]) (show t ∈ Ioi (t / 2) by simp [ht]) (s0 x t ht) (show t ∈ Ioi (t / 2) by simp [ht])
  refine ⟨⟨_, _, d3, ⟨_, .of_forall d1, d2⟩, ?_⟩, .of_forall d1⟩; rw [← tsum_mul_left]; exact tsum_congr fun n => by ring
/-- pomozno -/ theorem kpi {L : ℝ} (n : ℕ) : ((n + 1 : ℕ) : ℝ) * Real.pi / L = Real.pi / L * n + Real.pi / L := by push_cast; ring
/-- pomozno -/ theorem spi {a L : ℝ} (ha : 0 < a) (hL : 0 < L) : ∀ t > 0, Summable fun n : ℕ => (1 + (((n + 1 : ℕ) : ℝ) * Real.pi / L) ^ 2) * Real.exp (-(a * (((n + 1 : ℕ) : ℝ) * Real.pi / L) ^ 2 * t)) := fun t ht => by (have p : 0 < Real.pi / L := by have := Real.pi_pos; positivity); simp only [kpi]; exact sums ha p p.le ht
/-- pomozno -/ theorem sk {L : ℝ} (hL : L ≠ 0) (n : ℕ) : Real.sin ((n : ℝ) * Real.pi / L * L) = 0 := by rw [div_mul_cancel₀ _ hL]; exact Real.sin_nat_mul_pi n
/-- Vrsta z omejenimi koeficienti (člen n v Leanu je člen n + 1 lekcije) za t > 0 reši toplotno enačbo in ima na obeh robovih vrednost 0.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#vrsta-resitev
besedilo: »= \sum_{n=1}^\infty b_n\sin\frac{n\pi x}{L}\,e^{-a(n\pi/L)^2t}« -/
theorem vrsta_resitev (b : ℕ → ℝ) (a L B : ℝ) (ha : 0 < a) (hL : 0 < L) (hB : ∀ n, |b n| ≤ B) : ∀ x t : ℝ, 0 < t → Topl a (fun x t => ∑' n : ℕ, b n * (Real.sin (((n + 1 : ℕ) : ℝ) * Real.pi / L * x) * Real.exp (-(a * (((n + 1 : ℕ) : ℝ) * Real.pi / L) ^ 2 * t)))) x t ∧
    (∑' n : ℕ, b n * (Real.sin (((n + 1 : ℕ) : ℝ) * Real.pi / L * 0) * Real.exp (-(a * (((n + 1 : ℕ) : ℝ) * Real.pi / L) ^ 2 * t))) = 0) ∧ ∑' n : ℕ, b n * (Real.sin (((n + 1 : ℕ) : ℝ) * Real.pi / L * L) * Real.exp (-(a * (((n + 1 : ℕ) : ℝ) * Real.pi / L) ^ 2 * t))) = 0 :=
  fun x t ht => ⟨(vrT ha hB (spi ha hL) x ht).1, by simp, by simp only [sk hL.ne']; simp⟩
example := vrsta_resitev (fun _ => 1) 1 1 1 one_pos one_pos (by simp)
/-- pomozno -/ theorem ort {p q L : ℝ} (h1 : p - q ≠ 0) (h2 : p + q ≠ 0) (s1 : Real.sin ((p - q) * L) = 0) (s2 : Real.sin ((p + q) * L) = 0) : ∫ x in (0 : ℝ)..L, Real.sin (p * x) * Real.sin (q * x) = 0 := by
  have := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := 0) (b := L) (f := fun x => 1 / (2 * (p - q)) * Real.sin ((p - q) * x) - 1 / (2 * (p + q)) * Real.sin ((p + q) * x)) (f' := fun x => Real.sin (p * x) * Real.sin (q * x)) (fun x _ => by
    have k : HasDerivAt (fun x => 1 / (2 * (p - q)) * Real.sin ((p - q) * x) - 1 / (2 * (p + q)) * Real.sin ((p + q) * x)) (1 / (2 * (p - q)) * (Real.cos ((p - q) * x) * ((p - q) * 1)) - 1 / (2 * (p + q)) * (Real.cos ((p + q) * x) * ((p + q) * 1))) x :=
      (((hasDerivAt_id' x).const_mul (p - q)).sin.const_mul _).fun_sub (((hasDerivAt_id' x).const_mul (p + q)).sin.const_mul _)
    refine k.congr_deriv ?_
    rw [sub_mul, add_mul, Real.cos_sub, Real.cos_add]; field_simp; ring) ((by fun_prop : Continuous fun x => Real.sin (p * x) * Real.sin (q * x)).intervalIntegrable _ _)
  rw [this]; simp [s1, s2]
/-- pomozno -/ theorem ort2 {q L : ℝ} (h : q ≠ 0) (s : Real.sin (2 * q * L) = 0) : ∫ x in (0 : ℝ)..L, Real.sin (q * x) * Real.sin (q * x) = L / 2 := by
  have := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := 0) (b := L) (f := fun x => x / 2 - 1 / (4 * q) * Real.sin (2 * q * x)) (f' := fun x => Real.sin (q * x) * Real.sin (q * x)) (fun x _ => by
    have k : HasDerivAt (fun x => x / 2 - 1 / (4 * q) * Real.sin (2 * q * x)) (1 / 2 - 1 / (4 * q) * (Real.cos (2 * q * x) * (2 * q * 1))) x := ((hasDerivAt_id' x).div_const 2).fun_sub (((hasDerivAt_id' x).const_mul (2 * q)).sin.const_mul _); refine k.congr_deriv ?_
    rw [show 2 * q * x = 2 * (q * x) by ring, Real.cos_two_mul]; field_simp; linear_combination -8 * Real.sin_sq_add_cos_sq (q * x)) ((by fun_prop : Continuous fun x => Real.sin (q * x) * Real.sin (q * x)).intervalIntegrable _ _)
  rw [this]; simp [s]
/-- pomozno -/ theorem ml1 {a b : ℝ} (h1 : a ≤ 1) (h2 : 0 ≤ b) (h3 : b ≤ 1) : a * b ≤ 1 := (mul_le_mul_of_nonneg_right h1 h2).trans (by linarith)
/-- Koeficienti ortogonalne sinusne vrste z absolutno konvergentno vsoto koeficientov.
pomozno -/
theorem koef {b k : ℕ → ℝ} {L : ℝ} (hb : Summable fun n => |b n|) (ho : ∀ m n, ∫ x in (0 : ℝ)..L, Real.sin (k n * x) * Real.sin (k m * x) = if n = m then L / 2 else 0) (hL : 0 < L) (m : ℕ) :
    b m = 2 / L * ∫ x in (0 : ℝ)..L, (∑' n, b n * Real.sin (k n * x)) * Real.sin (k m * x) := by
  have s : ∀ x, Summable fun n => b n * Real.sin (k n * x) := fun x => hb.of_norm_bounded fun n => by rw [norm_mul, Real.norm_eq_abs, Real.norm_eq_abs]; exact mul_le_of_le_one_right (abs_nonneg _) (Real.abs_sin_le_one _)
  have := intervalIntegral.hasSum_integral_of_dominated_convergence (μ := volume) (a := 0) (b := L) (F := fun n x => b n * Real.sin (k n * x) * Real.sin (k m * x)) (f := fun x => (∑' n, b n * Real.sin (k n * x)) * Real.sin (k m * x)) (fun n _ => |b n|)
    (fun n => (by fun_prop : Continuous fun x => b n * Real.sin (k n * x) * Real.sin (k m * x)).aestronglyMeasurable) (fun n => .of_forall fun x _ => by rw [norm_mul, norm_mul, Real.norm_eq_abs, Real.norm_eq_abs, Real.norm_eq_abs, mul_assoc]; exact mul_le_of_le_one_right (abs_nonneg _) (ml1 (Real.abs_sin_le_one _) (abs_nonneg _) (Real.abs_sin_le_one _)))
    (.of_forall fun _ _ => hb) intervalIntegrable_const (.of_forall fun x _ => (s x).hasSum.mul_right _)
  have e : ∀ n, (∫ x in (0 : ℝ)..L, b n * Real.sin (k n * x) * Real.sin (k m * x)) = if n = m then b m * (L / 2) else 0 := fun n => by
    simp only [mul_assoc]; rw [intervalIntegral.integral_const_mul, ho]
    split_ifs with h
    · rw [h]
    · simp
  simp only [e] at this; rw [this.unique (hasSum_ite_eq m _)]; field_simp
/-- pomozno -/ theorem opi {L : ℝ} (hL : 0 < L) (m n : ℕ) : ∫ x in (0 : ℝ)..L, Real.sin (((n + 1 : ℕ) : ℝ) * Real.pi / L * x) * Real.sin (((m + 1 : ℕ) : ℝ) * Real.pi / L * x) = if n = m then L / 2 else 0 := by
  have p := Real.pi_pos
  split_ifs with h
  · rw [h]; refine ort2 (by positivity) ?_; rw [show 2 * (((m + 1 : ℕ) : ℝ) * Real.pi / L) * L = ((2 * (m + 1) : ℕ) : ℝ) * Real.pi by push_cast; field_simp]; exact Real.sin_nat_mul_pi _
  · refine ort ?_ (by positivity) ?_ ?_
    · rw [← sub_div, ← sub_mul]; refine div_ne_zero (mul_ne_zero (sub_ne_zero.mpr ?_) p.ne') hL.ne'
      intro e; exact h (by have : n + 1 = m + 1 := by exact_mod_cast e
                           omega)
    · rw [show (((n + 1 : ℕ) : ℝ) * Real.pi / L - ((m + 1 : ℕ) : ℝ) * Real.pi / L) * L = (((n : ℤ) - m : ℤ) : ℝ) * Real.pi by push_cast; field_simp; ring]; exact Real.sin_int_mul_pi _
    · rw [show (((n + 1 : ℕ) : ℝ) * Real.pi / L + ((m + 1 : ℕ) : ℝ) * Real.pi / L) * L = ((n + m + 2 : ℕ) : ℝ) * Real.pi by push_cast; field_simp; ring]; exact Real.sin_nat_mul_pi _
/-- Koeficienti sinusne vrste začetnega profila f (predpostavka: Σ|bₙ| konvergira).
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#koeficienti
besedilo: »$$b_n = \frac2L\int_0^L f(x)\sin\frac{n\pi x}{L}\,\mathrm dx$$« -/
theorem koeficienti (b : ℕ → ℝ) (f : ℝ → ℝ) (L : ℝ) (hL : 0 < L) (hb : Summable fun n => |b n|) (hf : ∀ x ∈ Icc 0 L, f x = ∑' n : ℕ, b n * Real.sin (((n + 1 : ℕ) : ℝ) * Real.pi / L * x)) (m : ℕ) :
    b m = 2 / L * ∫ x in (0 : ℝ)..L, f x * Real.sin (((m + 1 : ℕ) : ℝ) * Real.pi / L * x) := by
  rw [koef hb (opi hL) hL m]; congr 1; exact intervalIntegral.integral_congr fun x hx => by rw [uIcc_of_le hL.le] at hx; beta_reduce; rw [hf x hx]
example := koeficienti (fun _ => 0) (fun _ => 0) 1 one_pos (by simp) (by simp) 0
/-- Jedro dokaza: pri Σ|bₙ| < ∞ je vsota vrste zvezna za t ≥ 0, za t > 0 reši enačbo, pri t = 0 je sinusna vrsta profila, na robovih je 0. (Da Σ|bₙ| konvergira za zvezen, odsekoma zvezno odvedljiv profil, ni dokazano.)
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#vrsta-jedro
besedilo: »**Dokaz (jedro).** Tedaj $\sum|b_n|$ konvergira, zato Weierstrassov kriterij da enakomerno konvergenco za $t \ge 0$. Pri $t \ge t_0 > 0$ členi odvodov dobijo potence $n$, a jih eksponentna funkcija $e^{-a(n\pi/L)^2t_0}$ preglasi. Vrsto smemo členoma odvajati, vsak člen pa enačbi zadošča. $\blacksquare$« -/
theorem vrsta_jedro (b : ℕ → ℝ) (a L : ℝ) (ha : 0 < a) (hL : 0 < L) (hb : Summable fun n => |b n|) : ContinuousOn (fun z : ℝ × ℝ => vr b (fun n => ((n + 1 : ℕ) : ℝ) * Real.pi / L) a z.1 z.2) {z | 0 ≤ z.2} ∧
    (∀ x t, 0 < t → Topl a (vr b (fun n => ((n + 1 : ℕ) : ℝ) * Real.pi / L) a) x t) ∧ (∀ x, vr b (fun n => ((n + 1 : ℕ) : ℝ) * Real.pi / L) a x 0 = ∑' n : ℕ, b n * Real.sin (((n + 1 : ℕ) : ℝ) * Real.pi / L * x)) ∧
    ∀ t, vr b (fun n => ((n + 1 : ℕ) : ℝ) * Real.pi / L) a 0 t = 0 ∧ vr b (fun n => ((n + 1 : ℕ) : ℝ) * Real.pi / L) a L t = 0 := by
  refine ⟨?_, fun x t ht => (vrT ha (B := ∑' n, |b n|) (fun n => hb.le_tsum n fun _ _ => abs_nonneg _) (spi ha hL) x ht).1, fun x => by simp [vr], fun t => ⟨by simp [vr], by simp only [vr, sk hL.ne']; simp⟩⟩; refine continuousOn_tsum (fun n => by fun_prop) hb fun n z hz => ?_
  rw [norm_mul, norm_mul, Real.norm_eq_abs, Real.norm_eq_abs, Real.norm_eq_abs, Real.abs_exp]; refine mul_le_of_le_one_right (abs_nonneg _) (ml1 (Real.abs_sin_le_one _) (Real.exp_pos _).le (Real.exp_le_one_iff.mpr ?_)); have := mul_nonneg (mul_nonneg ha.le (sq_nonneg (((n + 1 : ℕ) : ℝ) * Real.pi / L))) hz; linarith
example := vrsta_jedro (fun _ => 0) 1 1 one_pos one_pos (by simp)
/-- Najdlje vztraja prvi sinus: e^{a(π/L)²t} u(x, t) → b₁ sin(πx/L).
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#prvi-sinus
besedilo: »Drobni detajli profila izginejo hitro, najdlje vztraja prvi sinus, če je $b_1 \ne 0$.« -/
theorem prvi_sinus (b : ℕ → ℝ) (a L x : ℝ) (ha : 0 < a) (hL : 0 < L) (hb : Summable fun n => |b n|) :
    Tendsto (fun t => Real.exp (a * (Real.pi / L) ^ 2 * t) * vr b (fun n => ((n + 1 : ℕ) : ℝ) * Real.pi / L) a x t) atTop (𝓝 (b 0 * Real.sin (Real.pi / L * x))) := by
  have p : 0 < Real.pi / L := by have := Real.pi_pos; positivity
  have T := tendsto_tsum_of_dominated_convergence (𝓕 := atTop) (f := fun (t : ℝ) n => b n * (Real.sin (((n + 1 : ℕ) : ℝ) * Real.pi / L * x) * Real.exp (-(a * (Real.pi / L) ^ 2 * ((n : ℝ) ^ 2 + 2 * n) * t)))) (g := fun n => if n = 0 then b 0 * Real.sin (Real.pi / L * x) else 0) hb (fun n => ?_) ?_
  · rw [tsum_ite_eq] at T; (refine T.congr fun t => ?_); (rw [vr, ← tsum_mul_left]; refine tsum_congr fun n => ?_); have e : Real.exp (-(a * (Real.pi / L) ^ 2 * ((n : ℝ) ^ 2 + 2 * n) * t)) = Real.exp (a * (Real.pi / L) ^ 2 * t) * Real.exp (-(a * (((n + 1 : ℕ) : ℝ) * Real.pi / L) ^ 2 * t)) := by rw [← Real.exp_add]; congr 1; push_cast; field_simp; ring
    rw [e]; ring
  · by_cases h : n = 0
    · subst h; simp
    · rw [ite_eq_right h]; (have n0 : 0 < (n : ℝ) := by exact_mod_cast Nat.pos_of_ne_zero h); have : Tendsto (fun t : ℝ => a * (Real.pi / L) ^ 2 * ((n : ℝ) ^ 2 + 2 * n) * t) atTop atTop := tendsto_id.const_mul_atTop (by positivity)
      simpa using ((Real.tendsto_exp_neg_atTop_nhds_zero.comp this).const_mul (Real.sin (((n + 1 : ℕ) : ℝ) * Real.pi / L * x))).const_mul (b n)
  · filter_upwards [eventually_ge_atTop 0] with t ht n; rw [norm_mul, norm_mul, Real.norm_eq_abs, Real.norm_eq_abs, Real.norm_eq_abs, Real.abs_exp]; refine mul_le_of_le_one_right (abs_nonneg _) (ml1 (Real.abs_sin_le_one _) (Real.exp_pos _).le (Real.exp_le_one_iff.mpr ?_)); have : 0 ≤ a * (Real.pi / L) ^ 2 * ((n : ℝ) ^ 2 + 2 * n) * t := by positivity
    linarith
example := prvi_sinus (fun _ => 0) 1 1 0 one_pos one_pos (by simp)
/-- Pri t = −s se člen z n poveča za e^{n² a(π/L)² s}; pri n = 10 je eksponent stokratnik eksponenta prvega člena.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#obratni-cas
besedilo: »Člen z $n = 10$ se poveča za faktor $e^{100\,a(\pi/L)^2|t|}$, stokrat večji eksponent kot pri prvem členu.« -/
theorem obratni_cas (a L s : ℝ) : (∀ n : ℕ, Real.exp (-(a * ((n : ℝ) * Real.pi / L) ^ 2 * -s)) = Real.exp ((n : ℝ) ^ 2 * a * (Real.pi / L) ^ 2 * s)) ∧ Real.exp (-(a * (((10 : ℕ) : ℝ) * Real.pi / L) ^ 2 * -s)) = Real.exp (100 * a * (Real.pi / L) ^ 2 * s) ∧
    100 * a * (Real.pi / L) ^ 2 * s = 100 * (a * (((1 : ℕ) : ℝ) * Real.pi / L) ^ 2 * s) :=
  ⟨fun n => by congr 1; ring, by congr 1; push_cast; ring, by push_cast; ring⟩
/-! ## Valovna enačba -/
/-- Drugi odvod vzdolž premice.
pomozno -/
theorem lin2 {v v1 v2 v11 v12 v22 : ℝ → ℝ → ℝ} (h : FD v v1 v2) (h1 : FD v1 v11 v12) (h2 : FD v2 v12 v22) (α β γ δ s : ℝ) :
    D2 (fun s => v (α + β * s) (γ + δ * s)) s (β ^ 2 * v11 (α + β * s) (γ + δ * s) + 2 * β * δ * v12 (α + β * s) (γ + δ * s) + δ ^ 2 * v22 (α + β * s) (γ + δ * s)) := by
  (have l : ∀ α β s : ℝ, HasDerivAt (fun s => α + β * s) β s := fun α β s => by odv); refine ⟨fun s => v1 (α + β * s) (γ + δ * s) * β + v2 (α + β * s) (γ + δ * s) * δ, .of_forall fun y => prem h (l α β y) (l γ δ y), ?_⟩; exact (((prem h1 (l α β s) (l γ δ s)).mul_const β).fun_add ((prem h2 (l α β s) (l γ δ s)).mul_const δ)).congr_deriv (by ring)
/-- Verižno pravilo za u(x, t) = v(x + ct, x − ct), kjer je v dvakrat zvezno odvedljiva; m je mešani odvod v_ξη.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#nove-spremenljivke
besedilo: »$$u_{tt} - c^2u_{xx} = -4c^2u_{\xi\eta}$$« -/
theorem nove_spremenljivke (v : ℝ → ℝ → ℝ) (c x t : ℝ) (hv : ContDiff ℝ 2 fun z : ℝ × ℝ => v z.1 z.2) : ∃ (vx : ℝ → ℝ → ℝ) (m p q : ℝ), (∀ ξ η, HasDerivAt (fun s => v s η) (vx ξ η) ξ) ∧ HasDerivAt (fun s => vx (x + c * t) s) m (x - c * t) ∧
    D2 (fun s => v (x + c * s) (x - c * s)) t p ∧ D2 (fun y => v (y + c * t) (y - c * t)) x q ∧ p - c ^ 2 * q = -4 * c ^ 2 * m := by
  obtain ⟨v1, v2, v11, v12, v22, h, h1, h2, -⟩ := c2 hv
  refine ⟨v1, v12 (x + c * t) (x - c * t), c ^ 2 * v11 (x + c * t) (x - c * t) + 2 * c * -c * v12 (x + c * t) (x - c * t) + (-c) ^ 2 * v22 (x + c * t) (x - c * t), 1 ^ 2 * v11 (x + c * t) (x - c * t) + 2 * 1 * 1 * v12 (x + c * t) (x - c * t) + 1 ^ 2 * v22 (x + c * t) (x - c * t), fdx h, fdt h1 _ _, ?_, ?_, by ring⟩
  · have := lin2 h h1 h2 x c x (-c) t; simpa only [neg_mul, ← sub_eq_add_neg] using this
  · have := lin2 h h1 h2 (c * t) 1 (-(c * t)) 1 x; simpa only [one_mul, add_comm (c * t), add_comm (-(c * t)), ← sub_eq_add_neg] using this
example := nove_spremenljivke (fun x y => x * y) 1 0 0 (by fun_prop)
/-- pomozno -/ theorem loci {v v1 v2 v11 v12 : ℝ → ℝ → ℝ} (h : FD v v1 v2) (h1 : FD v1 v11 v12) (h0 : ∀ ξ η, v12 ξ η = 0) (ξ η : ℝ) : v ξ η = v ξ 0 + (v 0 η - v 0 0) := by
  (have a : ∀ ξ η, v1 ξ η = v1 ξ 0 := fun ξ η => is_const_of_deriv_eq_zero (fun s => (fdt h1 ξ s).differentiableAt) (fun s => by rw [(fdt h1 ξ s).deriv, h0]) η 0); have b : ∀ ξ, HasDerivAt (fun s => v s η - v s 0) 0 ξ := fun ξ => ((fdx h ξ η).fun_sub (fdx h ξ 0)).congr_deriv (by rw [a ξ η, sub_self])
  have := is_const_of_deriv_eq_zero (fun s => (b s).differentiableAt) (fun s => (b s).deriv) ξ 0; linarith
/-- Če je mešani odvod dvakrat zvezno odvedljive funkcije povsod 0, je funkcija vsota funkcije ξ in funkcije η; obratno ima vsaka taka vsota mešani odvod 0.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#mesani-odvod
besedilo: »Enačba $u_{\xi\eta} = 0$ pove, da je $u$ vsota funkcije $\xi$ in funkcije $\eta$:« -/
theorem mesani_odvod (v : ℝ → ℝ → ℝ) (hv : ContDiff ℝ 2 fun z : ℝ × ℝ => v z.1 z.2) : (∀ ξ η, HasDerivAt (fun s => deriv (fun r => v r s) ξ) 0 η) ↔ ∃ G F : ℝ → ℝ, ContDiff ℝ 2 G ∧ ContDiff ℝ 2 F ∧ ∀ ξ η, v ξ η = G ξ + F η := by
  obtain ⟨v1, v2, v11, v12, v22, h, h1, h2, -⟩ := c2 hv; constructor
  · intro h0; refine ⟨fun ξ => v ξ 0, fun η => v 0 η - v 0 0, hv.comp (g := fun z : ℝ × ℝ => v z.1 z.2) (f := fun ξ : ℝ => (ξ, (0 : ℝ))) (by fun_prop), (hv.comp (g := fun z : ℝ × ℝ => v z.1 z.2) (f := fun η : ℝ => ((0 : ℝ), η)) (by fun_prop)).sub contDiff_const, loci h h1 fun ξ η => ?_⟩
    have := h0 ξ η; simp only [(fdx h ξ _).deriv] at this; exact (fdt h1 ξ η).unique this
  · rintro ⟨G, F, hG, hF, e⟩ ξ η
    (have : (fun s => deriv (fun r => v r s) ξ) = fun _ => deriv G ξ := by funext s; simp only [e]; rw [deriv_add_const]); rw [this]; exact hasDerivAt_const _ _
example := mesani_odvod (fun x y => x + y) (by fun_prop)
/-- pomozno -/ theorem valGF {G F G1 F1 G2 F2 : ℝ → ℝ} (g1 : ∀ y, HasDerivAt G (G1 y) y) (g2 : ∀ y, HasDerivAt G1 (G2 y) y) (f1 : ∀ y, HasDerivAt F (F1 y) y) (f2 : ∀ y, HasDerivAt F1 (F2 y) y) (c x t : ℝ) :
    Val c (fun x t => G (x + c * t) + F (x - c * t)) x t ∧ HasDerivAt (fun s => G (x + c * s) + F (x - c * s)) (c * (G1 (x + c * t) - F1 (x - c * t))) t ∧ HasDerivAt (fun y => G (y + c * t) + F (y - c * t)) (G1 (x + c * t) + F1 (x - c * t)) x := by
  (have a : ∀ s, HasDerivAt (fun s => x + c * s) c s := fun s => by odv); (have b : ∀ s, HasDerivAt (fun s => x - c * s) (-c) s := fun s => by odv); (have a' : ∀ y, HasDerivAt (fun y => y + c * t) 1 y := fun y => by odv); have b' : ∀ y, HasDerivAt (fun y => y - c * t) 1 y := fun y => by odv
  have t1 : ∀ s, HasDerivAt (fun s => G (x + c * s) + F (x - c * s)) (c * (G1 (x + c * s) - F1 (x - c * s))) s := fun s => (((g1 _).comp s (a s)).add ((f1 _).comp s (b s))).congr_deriv (by ring)
  have x1 : ∀ y, HasDerivAt (fun y => G (y + c * t) + F (y - c * t)) (G1 (y + c * t) + F1 (y - c * t)) y := fun y => (((g1 _).comp y (a' y)).add ((f1 _).comp y (b' y))).congr_deriv (by ring)
  exact ⟨⟨c ^ 2 * (G2 (x + c * t) + F2 (x - c * t)), G2 (x + c * t) + F2 (x - c * t), ⟨_, .of_forall t1, ((((g2 _).comp t (a t)).sub ((f2 _).comp t (b t))).const_mul c).congr_deriv (by ring)⟩,
    ⟨_, .of_forall x1, (((g2 _).comp x (a' x)).add ((f2 _).comp x (b' x))).congr_deriv (by ring)⟩, rfl⟩, t1 t, x1 x⟩
/-- pomozno -/ theorem cd2 {G : ℝ → ℝ} (h : ContDiff ℝ 2 G) : ∃ G1 G2 : ℝ → ℝ, (∀ y, HasDerivAt G (G1 y) y) ∧ (∀ y, HasDerivAt G1 (G2 y) y) ∧ Continuous G1 := by
  have h1 : ContDiff ℝ 1 (deriv G) := (contDiff_succ_iff_deriv (n := 1) |>.mp (by exact_mod_cast h)).2.2; exact ⟨deriv G, deriv (deriv G), fun y => (h.differentiable two_ne_zero y).hasDerivAt, fun y => (h1.differentiable one_ne_zero y).hasDerivAt, h1.continuous⟩
/-- pomozno -/ theorem splos {u : ℝ → ℝ → ℝ} {c : ℝ} (hc : c ≠ 0) (hu : ContDiff ℝ 2 fun z : ℝ × ℝ => u z.1 z.2) (h : ∀ x t, Val c u x t) : ∃ G F : ℝ → ℝ, ContDiff ℝ 2 G ∧ ContDiff ℝ 2 F ∧ ∀ x t, u x t = G (x + c * t) + F (x - c * t) := by
  have hv : ContDiff ℝ 2 fun z : ℝ × ℝ => u ((z.1 + z.2) / 2) ((z.1 - z.2) / (2 * c)) := hu.comp (g := fun z : ℝ × ℝ => u z.1 z.2) (f := fun z : ℝ × ℝ => ((z.1 + z.2) / 2, (z.1 - z.2) / (2 * c))) (by fun_prop)
  obtain ⟨u1, u2, u11, u12, u22, k, k1, k2, -⟩ := c2 hu; have w : ∀ x t, u22 x t = c ^ 2 * u11 x t := fun x t => by obtain ⟨p, q, a, b, e⟩ := h x t; rw [d2un ⟨_, .of_forall fun s => fdt k x s, fdt k2 x t⟩ a, d2un ⟨_, .of_forall fun s => fdx k s t, fdx k1 x t⟩ b, e]
  (have a1 : ∀ η ξ : ℝ, HasDerivAt (fun r => (r + η) / 2) (1 / 2) ξ := fun η ξ => ((hasDerivAt_id' ξ).add_const η).div_const 2); have a2 : ∀ η ξ : ℝ, HasDerivAt (fun r => (r - η) / (2 * c)) (1 / (2 * c)) ξ := fun η ξ => ((hasDerivAt_id' ξ).sub_const η).div_const (2 * c)
  (have b1 : ∀ η ξ : ℝ, HasDerivAt (fun r => (ξ + r) / 2) (1 / 2) η := fun η ξ => ((hasDerivAt_id' η).const_add ξ).div_const 2); have b2 : ∀ η ξ : ℝ, HasDerivAt (fun r => (ξ - r) / (2 * c)) (-1 / (2 * c)) η := fun η ξ => ((hasDerivAt_id' η).const_sub ξ).div_const (2 * c)
  obtain ⟨G, F, hG, hF, e⟩ := (mesani_odvod (fun ξ η => u ((ξ + η) / 2) ((ξ - η) / (2 * c))) hv).mp fun ξ η => by
    have : (fun s => deriv (fun r => u ((r + s) / 2) ((r - s) / (2 * c))) ξ) = fun s => u1 ((ξ + s) / 2) ((ξ - s) / (2 * c)) * (1 / 2) + u2 ((ξ + s) / 2) ((ξ - s) / (2 * c)) * (1 / (2 * c)) := by funext s; exact (prem k (a1 s ξ) (a2 s ξ)).deriv
    rw [this]; refine (((prem k1 (b1 η ξ) (b2 η ξ)).mul_const _).fun_add ((prem k2 (b1 η ξ) (b2 η ξ)).mul_const _)).congr_deriv ?_; rw [w]; field_simp; ring
  refine ⟨G, F, hG, hF, fun x t => ?_⟩; rw [← e]; congr 1 <;> field_simp <;> ring
/-- Dvakrat zvezno odvedljiva funkcija (na vsej ravnini) reši valovno enačbo natanko tedaj, ko je vsota vala v levo in vala v desno.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#splosna-resitev
besedilo: »$$u(x, t) = G(x + ct) + F_1(x - ct)$$« -/
theorem splosna_resitev (u : ℝ → ℝ → ℝ) (c : ℝ) (hc : c ≠ 0) (hu : ContDiff ℝ 2 fun z : ℝ × ℝ => u z.1 z.2) : (∀ x t, Val c u x t) ↔ ∃ G F : ℝ → ℝ, ContDiff ℝ 2 G ∧ ContDiff ℝ 2 F ∧ ∀ x t, u x t = G (x + c * t) + F (x - c * t) := by
  refine ⟨splos hc hu, fun ⟨G, F, hG, hF, e⟩ x t => ?_⟩; obtain ⟨G1, G2, g1, g2, -⟩ := cd2 hG; obtain ⟨F1, F2, f1, f2, -⟩ := cd2 hF; rw [show u = fun x t => G (x + c * t) + F (x - c * t) from funext fun x => funext fun t => e x t]; exact (valGF g1 g2 f1 f2 c x t).1
example := splosna_resitev (fun x _ => x) 1 one_ne_zero (by fun_prop)
/-- D'Alembertova formula. -/
noncomputable def dal (φ ψ : ℝ → ℝ) (c x t : ℝ) : ℝ := (φ (x - c * t) + φ (x + c * t)) / 2 + 1 / (2 * c) * ∫ s in (x - c * t)..(x + c * t), ψ s
/-- pomozno -/ theorem dalGF {ψ : ℝ → ℝ} (hψ : Continuous ψ) (φ : ℝ → ℝ) (c x t : ℝ) : dal φ ψ c x t = (φ (x + c * t) / 2 + 1 / (2 * c) * ∫ s in (0 : ℝ)..(x + c * t), ψ s) + (φ (x - c * t) / 2 - 1 / (2 * c) * ∫ s in (0 : ℝ)..(x - c * t), ψ s) := by
  rw [dal, ← intervalIntegral.integral_interval_sub_left (hψ.intervalIntegrable 0 _) (hψ.intervalIntegrable 0 _)]; ring
/-- pomozno -/ theorem dalD {φ ψ : ℝ → ℝ} {c : ℝ} (hφ : ContDiff ℝ 2 φ) (hψ : ContDiff ℝ 1 ψ) (hc : c ≠ 0) (x t : ℝ) : Val c (dal φ ψ c) x t ∧ HasDerivAt (fun s => dal φ ψ c x s) (ψ x) 0 ∧ dal φ ψ c x 0 = φ x := by
  obtain ⟨φ1, φ2, h1, h2, -⟩ := cd2 hφ; have k1 : ∀ y, HasDerivAt (fun y => ∫ s in (0 : ℝ)..y, ψ s) (ψ y) y := fun y => intervalIntegral.integral_hasDerivAt_right (hψ.continuous.intervalIntegrable _ _) (hψ.continuous.stronglyMeasurableAtFilter _ _) hψ.continuous.continuousAt
  have k2 : ∀ y, HasDerivAt ψ (deriv ψ y) y := fun y => (hψ.differentiable one_ne_zero y).hasDerivAt
  have V := valGF (G := fun y => φ y / 2 + 1 / (2 * c) * ∫ s in (0 : ℝ)..y, ψ s) (F := fun y => φ y / 2 - 1 / (2 * c) * ∫ s in (0 : ℝ)..y, ψ s) (fun y => ((h1 y).div_const 2).fun_add ((k1 y).const_mul _)) (fun y => ((h2 y).div_const 2).fun_add ((k2 y).const_mul _))
    (fun y => ((h1 y).div_const 2).fun_sub ((k1 y).const_mul _)) (fun y => ((h2 y).div_const 2).fun_sub ((k2 y).const_mul _)) c x
  (have e : dal φ ψ c = fun x t => (φ (x + c * t) / 2 + 1 / (2 * c) * ∫ s in (0 : ℝ)..(x + c * t), ψ s) + (φ (x - c * t) / 2 - 1 / (2 * c) * ∫ s in (0 : ℝ)..(x - c * t), ψ s) := funext fun x => funext fun t => dalGF hψ.continuous φ c x t); refine ⟨by rw [e]; exact (V t).1, ?_, by simp [dal]⟩
  rw [e]; refine (V 0).2.1.congr_deriv ?_; simp only [mul_zero, add_zero, sub_zero]; field_simp; ring
/-- pomozno -/ theorem dalU {G F φ ψ : ℝ → ℝ} {c : ℝ} (hc : c ≠ 0) (hψ : Continuous ψ) (hG : ContDiff ℝ 2 G) (hF : ContDiff ℝ 2 F) (h0 : ∀ x, G x + F x = φ x) (h1 : ∀ x, c * (deriv G x - deriv F x) = ψ x) (x t : ℝ) :
    (∃ C, ∀ x, G x - F x = 1 / c * (∫ s in (0 : ℝ)..x, ψ s) + C) ∧ G (x + c * t) + F (x - c * t) = dal φ ψ c x t := by
  have d : ∀ x, HasDerivAt (fun x => G x - F x - 1 / c * ∫ s in (0 : ℝ)..x, ψ s) 0 x := fun x => (((hG.differentiable two_ne_zero x).hasDerivAt.fun_sub (hF.differentiable two_ne_zero x).hasDerivAt).fun_sub
    ((intervalIntegral.integral_hasDerivAt_right (hψ.intervalIntegrable 0 x) (hψ.stronglyMeasurableAtFilter _ _) hψ.continuousAt).const_mul (1 / c))).congr_deriv (by rw [← h1]; field_simp; ring)
  have k : ∀ x, G x - F x = 1 / c * (∫ s in (0 : ℝ)..x, ψ s) + (G 0 - F 0) := fun x => by have := is_const_of_deriv_eq_zero (fun s => (d s).differentiableAt) (fun s => (d s).deriv) x 0; simp only [intervalIntegral.integral_same, mul_zero, sub_zero] at this; linarith
  refine ⟨⟨_, k⟩, ?_⟩; rw [dalGF hψ, ← h0, ← h0, show 1 / (2 * c) = 1 / c / 2 by field_simp]; linear_combination k (x + c * t) / 2 - k (x - c * t) / 2
/-- pomozno -/ theorem dalUn {u : ℝ → ℝ → ℝ} {φ ψ : ℝ → ℝ} {c : ℝ} (hc : c ≠ 0) (hψ : Continuous ψ) (hu : ContDiff ℝ 2 fun z : ℝ × ℝ => u z.1 z.2) (h : ∀ x t, Val c u x t) (h0 : ∀ x, u x 0 = φ x) (h1 : ∀ x, HasDerivAt (fun s => u x s) (ψ x) 0) (x t : ℝ) : u x t = dal φ ψ c x t := by
  obtain ⟨G, F, hG, hF, e⟩ := splos hc hu h; rw [e]; refine (dalU hc hψ hG hF (fun x => ?_) (fun x => ?_) x t).2
  · have := e x 0; simp only [mul_zero, add_zero, sub_zero] at this; rw [← this, h0]
  · obtain ⟨G1, G2, g1, g2, -⟩ := cd2 hG; obtain ⟨F1, F2, f1, f2, -⟩ := cd2 hF; have := (valGF g1 g2 f1 f2 c x 0).2.1; simp only [← e, mul_zero, add_zero, sub_zero] at this; rw [(g1 x).deriv, (f1 x).deriv]; exact this.unique (h1 x)
/-- pomozno -/ theorem dalC {φ ψ : ℝ → ℝ} {c : ℝ} (hφ : ContDiff ℝ 2 φ) (hψ : ContDiff ℝ 1 ψ) : ContDiff ℝ 2 fun z : ℝ × ℝ => dal φ ψ c z.1 z.2 := by
  have k1 : ∀ y, HasDerivAt (fun y => ∫ s in (0 : ℝ)..y, ψ s) (ψ y) y := fun y => intervalIntegral.integral_hasDerivAt_right (hψ.continuous.intervalIntegrable _ _) (hψ.continuous.stronglyMeasurableAtFilter _ _) hψ.continuous.continuousAt
  have k : ContDiff ℝ 2 fun y => ∫ s in (0 : ℝ)..y, ψ s := by have := (contDiff_succ_iff_deriv (𝕜 := ℝ) (n := 1) (f := fun y => ∫ s in (0 : ℝ)..y, ψ s)).mpr ⟨fun y => (k1 y).differentiableAt, by simp, by rw [show deriv (fun y => ∫ s in (0 : ℝ)..y, ψ s) = ψ from funext fun y => (k1 y).deriv]; exact hψ⟩; exact_mod_cast this
  (simp only [dalGF hψ.continuous]; have p1 : ContDiff ℝ 2 fun z : ℝ × ℝ => z.1 + c * z.2 := by fun_prop); (have p2 : ContDiff ℝ 2 fun z : ℝ × ℝ => z.1 - c * z.2 := by fun_prop); exact (((hφ.comp p1).div_const 2).add (contDiff_const.mul (k.comp p1))).add (((hφ.comp p2).div_const 2).sub (contDiff_const.mul (k.comp p2)))
/-- Obstoj in enoličnost: naloga ima natanko eno klasično (dvakrat zvezno odvedljivo) rešitev. (Čas t teče po vsej osi, c ≠ 0.)
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#dalembert
besedilo: »**Izrek (d'Alembert).** Naj bo $\varphi$ dvakrat in $\psi$ enkrat zvezno odvedljiva na vsej osi. Naloga $u_{tt} = c^2u_{xx}$, $u(x, 0) = \varphi(x)$, $u_t(x, 0) = \psi(x)$ ima natanko eno klasično rešitev« -/
theorem dalembert (φ ψ : ℝ → ℝ) (c : ℝ) (hφ : ContDiff ℝ 2 φ) (hψ : ContDiff ℝ 1 ψ) (hc : c ≠ 0) :
    ∃! u : ℝ → ℝ → ℝ, (ContDiff ℝ 2 fun z : ℝ × ℝ => u z.1 z.2) ∧ (∀ x t, Val c u x t) ∧ (∀ x, u x 0 = φ x) ∧ ∀ x, HasDerivAt (fun s => u x s) (ψ x) 0 :=
  ⟨dal φ ψ c, ⟨dalC hφ hψ, fun x t => (dalD hφ hψ hc x t).1, fun x => (dalD hφ hψ hc x 0).2.2, fun x => (dalD hφ hψ hc x 0).2.1⟩, fun _ ⟨h1, h2, h3, h4⟩ => funext fun x => funext fun t => dalUn hc hψ.continuous h1 h2 h3 h4 x t⟩
example := dalembert (fun x => x ^ 2) (fun x => x) 1 (by fun_prop) (by fun_prop) one_ne_zero
/-- Vsaka klasična rešitev z začetnima podatkoma φ in ψ je dana z d'Alembertovo formulo.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#dalembert-formula
besedilo: »$$u(x, t) = \frac{\varphi(x - ct) + \varphi(x + ct)}{2} + \frac{1}{2c}\int_{x-ct}^{x+ct}\psi(s)\,\mathrm ds$$« -/
theorem dalembert_formula (u : ℝ → ℝ → ℝ) (φ ψ : ℝ → ℝ) (c : ℝ) (hc : c ≠ 0) (hψ : Continuous ψ) (hu : ContDiff ℝ 2 fun z : ℝ × ℝ => u z.1 z.2) (h : ∀ x t, Val c u x t) (h0 : ∀ x, u x 0 = φ x) (h1 : ∀ x, HasDerivAt (fun s => u x s) (ψ x) 0) (x t : ℝ) :
    u x t = (φ (x - c * t) + φ (x + c * t)) / 2 + 1 / (2 * c) * ∫ s in (x - c * t)..(x + c * t), ψ s := dalUn hc hψ hu h h0 h1 x t
example := dalembert_formula (dal (fun x => x ^ 2) (fun x => x) 1) (fun x => x ^ 2) (fun x => x) 1 one_ne_zero (by fun_prop) (dalC (by fun_prop) (by fun_prop)) (fun x t => (dalD (by fun_prop) (by fun_prop) one_ne_zero x t).1) (fun x => ((dalD (by fun_prop) (by fun_prop) one_ne_zero x 0).2.2)) (fun x => ((dalD (by fun_prop) (by fun_prop) one_ne_zero x 0).2.1))
/-- Iz začetnih pogojev sledi razlika G − F₁ do konstante C, ta pa se v vsoti uniči.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#dalembert-dokaz
besedilo: »**Dokaz.** Začetna pogoja sta $G + F_1 = \varphi$ in $c(G' - F_1') = \psi$. Drugega integriramo, $G - F_1 = \frac1c\int_0^x\psi\,\mathrm ds + C$, izrazimo $G$ in $F_1$ ter vstavimo $x \pm ct$. Konstanta $C$ se uniči. Ker je vsaka rešitev vsota $G$ in $F_1$, druge rešitve ni. $\blacksquare$« -/
theorem dalembert_dokaz (G F φ ψ : ℝ → ℝ) (c : ℝ) (hc : c ≠ 0) (hψ : Continuous ψ) (hG : ContDiff ℝ 2 G) (hF : ContDiff ℝ 2 F) (h0 : ∀ x, G x + F x = φ x) (h1 : ∀ x, c * (deriv G x - deriv F x) = ψ x) :
    (∃ C, ∀ x, G x - F x = 1 / c * (∫ s in (0 : ℝ)..x, ψ s) + C) ∧ ∀ x t, G (x + c * t) + F (x - c * t) = dal φ ψ c x t := ⟨(dalU hc hψ hG hF h0 h1 0 0).1, fun x t => (dalU hc hψ hG hF h0 h1 x t).2⟩
example := dalembert_dokaz (fun _ => 1) (fun _ => 1) (fun _ => 2) (fun _ => 0) 1 one_ne_zero (by fun_prop) (by fun_prop) (by fun_prop) (fun _ => by norm_num) (by simp)
/-- Če se podatki ujemajo na [x − ct, x + ct], se ujemata tudi rešitvi v (x, t). (c, t ≥ 0)
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#obmocje-vpliva
besedilo: »Vrednost v točki $(x, t)$ je odvisna le od podatkov na intervalu $[x - ct, x + ct]$« -/
theorem obmocje_vpliva (φ φ' ψ ψ' : ℝ → ℝ) (c x t : ℝ) (h : 0 ≤ c * t) (h1 : ∀ y ∈ Icc (x - c * t) (x + c * t), φ y = φ' y) (h2 : ∀ y ∈ Icc (x - c * t) (x + c * t), ψ y = ψ' y) : dal φ ψ c x t = dal φ' ψ' c x t := by
  rw [dal, dal, h1 _ ⟨le_rfl, by linarith⟩, h1 _ ⟨by linarith, le_rfl⟩, intervalIntegral.integral_congr fun y hy => h2 y (by rwa [uIcc_of_le (by linarith)] at hy)]
example := obmocje_vpliva (fun _ => 1) (fun _ => 1) (fun _ => 1) (fun _ => 1) 1 0 1 (by norm_num) (fun _ _ => rfl) (fun _ _ => rfl)
/-! ## Princip maksimuma -/
/-- Princip maksimuma: največja vrednost je dosežena pri t = 0 ali na robu. (Pri t = τ zadošča levi odvod po času; a ≥ 0, L, τ ≥ 0.)
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#princip-maksimuma
besedilo: »**Izrek (princip maksimuma).** Naj bo $u$ zvezna na $0 \le x \le L$, $0 \le t \le \tau$ in naj za $0 < x < L$, $0 < t \le \tau$ zadošča $u_t = au_{xx}$. Potem svojo največjo vrednost doseže pri $t = 0$ ali na robu $x = 0$ oziroma $x = L$.« -/
theorem princip_maksimuma (a L τ : ℝ) (u : ℝ → ℝ → ℝ) (ha : 0 ≤ a) (hL : 0 ≤ L) (hτ : 0 ≤ τ) (hc : ContinuousOn (fun z : ℝ × ℝ => u z.1 z.2) (Icc 0 L ×ˢ Icc 0 τ)) (he : ∀ x ∈ Ioo 0 L, ∀ t ∈ Ioc 0 τ, ToplL a u x t) :
    ∃ x0 ∈ Icc 0 L, ∃ t0 ∈ Icc 0 τ, (t0 = 0 ∨ x0 = 0 ∨ x0 = L) ∧ ∀ x ∈ Icc 0 L, ∀ t ∈ Icc 0 τ, u x t ≤ u x0 t0 := by
  have K : IsCompact ((Icc 0 L ×ˢ Icc 0 τ) ∩ {z : ℝ × ℝ | z.2 = 0 ∨ z.1 = 0 ∨ z.1 = L}) := (isCompact_Icc.prod isCompact_Icc).inter_right ((isClosed_eq continuous_snd continuous_const).union ((isClosed_eq continuous_fst continuous_const).union (isClosed_eq continuous_fst continuous_const)))
  obtain ⟨⟨x0, t0⟩, h0, hm⟩ := K.exists_isMaxOn ⟨(0, 0), ⟨⟨le_rfl, hL⟩, le_rfl, hτ⟩, .inl rfl⟩ (hc.mono inter_subset_left); exact ⟨x0, h0.1.1, t0, h0.1.2, h0.2, maks ha hτ hc he fun x hx t ht hb => hm (show (x, t) ∈ _ from ⟨⟨hx, ht⟩, hb⟩)⟩
example := princip_maksimuma 1 1 1 (fun _ _ => 0) zero_le_one zero_le_one zero_le_one (by fun_prop) (fun x _ t _ => tl (tcon 1 0 x t))
/-- Za w = u − εt velja w_t − a w_xx = −ε < 0, zato w v notranjosti (vključno s t = τ) nima maksimuma; od tod w ≤ M in u ≤ M + ετ za vsak ε > 0.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#princip-dokaz
besedilo: »**Dokaz.** Naj bo $M$ največja vrednost $u$ na tem delu roba in $w = u - \varepsilon t$ z $\varepsilon > 0$. Velja $w_t - aw_{xx} = -\varepsilon < 0$. Če bi $w$ maksimum dosegla v notranji točki ali pri $t = \tau$, bi bilo tam $w_t \ge 0$ in $w_{xx} \le 0$, torej $w_t - aw_{xx} \ge 0$, kar je protislovje. Zato je $w \le M$ povsod in $u \le M + \varepsilon\tau$. Ko gre $\varepsilon$ proti nič, sledi $u \le M$. $\blacksquare$« -/
theorem princip_dokaz (a L τ M ε : ℝ) (u : ℝ → ℝ → ℝ) (ha : 0 ≤ a) (hτ : 0 ≤ τ) (hε : 0 < ε) (hc : ContinuousOn (fun z : ℝ × ℝ => u z.1 z.2) (Icc 0 L ×ˢ Icc 0 τ)) (he : ∀ x ∈ Ioo 0 L, ∀ t ∈ Ioc 0 τ, ToplL a u x t)
    (hb : ∀ x ∈ Icc 0 L, ∀ t ∈ Icc 0 τ, (t = 0 ∨ x = 0 ∨ x = L) → u x t ≤ M) : (∀ x ∈ Ioo 0 L, ∀ t ∈ Ioc 0 τ, (∃ p q, HasDerivWithinAt (fun s => u x s - ε * s) p (Iic t) t ∧ D2 (fun y => u y t - ε * t) x q ∧ p - a * q = -ε) ∧
      ¬ ∀ y ∈ Icc 0 L, ∀ s ∈ Icc 0 τ, u y s - ε * s ≤ u x t - ε * t) ∧ (∀ x ∈ Icc 0 L, ∀ t ∈ Icc 0 τ, u x t ≤ M + ε * τ) ∧ ∀ x ∈ Icc 0 L, ∀ t ∈ Icc 0 τ, u x t ≤ M := by
  have m := maks ha hτ hc he hb; refine ⟨fun x hx t ht => ⟨?_, noter ha hε hx ht (he x hx t ht)⟩, fun x hx t ht => (m x hx t ht).trans (by nlinarith), m⟩; obtain ⟨p, q, h1, h2, h3⟩ := he x hx t ht; refine ⟨p - ε * 1, q + 0, h1.fun_sub ((hasDerivWithinAt_id t _).const_mul ε), ?_, by rw [h3]; ring⟩
  simpa only [sub_eq_add_neg] using d2add h2 (d2con (-(ε * t)) x)
example := princip_dokaz 1 1 1 0 1 (fun _ _ => 0) zero_le_one zero_le_one one_pos (by fun_prop) (fun x _ t _ => tl (tcon 1 0 x t)) (fun _ _ _ _ _ => le_rfl)
/-- pomozno -/ theorem tld {a : ℝ} {u v : ℝ → ℝ → ℝ} {x t : ℝ} (hu : ToplL a u x t) (hv : ToplL a v x t) : ToplL a (fun x t => u x t - v x t) x t := by obtain ⟨p, q, h1, h2, h3⟩ := hu; obtain ⟨r, s, k1, k2, k3⟩ := hv; refine ⟨p - r, q + -1 * s, h1.fun_sub k1, ?_, by rw [h3, k3]; ring⟩; simpa only [neg_one_mul, ← sub_eq_add_neg] using d2add h2 (d2mul (-1) k2)
/-- Če se podatki dveh rešitev na začetku in robovih razlikujejo za največ δ, se za največ δ razlikujeta rešitvi; pri δ = 0 sta enaki.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#posledica
besedilo: »Če se podatki razlikujejo za največ $\delta$, se za največ $\delta$ razlikujeta tudi rešitvi.« -/
theorem posledica (a L τ δ : ℝ) (u v : ℝ → ℝ → ℝ) (ha : 0 ≤ a) (hτ : 0 ≤ τ) (hc : ContinuousOn (fun z : ℝ × ℝ => u z.1 z.2) (Icc 0 L ×ˢ Icc 0 τ)) (kc : ContinuousOn (fun z : ℝ × ℝ => v z.1 z.2) (Icc 0 L ×ˢ Icc 0 τ)) (he : ∀ x ∈ Ioo 0 L, ∀ t ∈ Ioc 0 τ, ToplL a u x t)
    (ke : ∀ x ∈ Ioo 0 L, ∀ t ∈ Ioc 0 τ, ToplL a v x t) (hb : ∀ x ∈ Icc 0 L, ∀ t ∈ Icc 0 τ, (t = 0 ∨ x = 0 ∨ x = L) → |u x t - v x t| ≤ δ) : ∀ x ∈ Icc 0 L, ∀ t ∈ Icc 0 τ, |u x t - v x t| ≤ δ := fun x hx t ht => by
  have a1 := maks (u := fun x t => u x t - v x t) ha hτ (hc.sub kc) (fun x hx t ht => tld (he x hx t ht) (ke x hx t ht)) (fun x hx t ht b => (abs_le.mp (hb x hx t ht b)).2) x hx t ht
  have a2 := maks (u := fun x t => v x t - u x t) ha hτ (kc.sub hc) (fun x hx t ht => tld (ke x hx t ht) (he x hx t ht)) (M := δ) (fun x hx t ht b => by have := (abs_le.mp (hb x hx t ht b)).1; linarith) x hx t ht; exact abs_le.mpr ⟨by linarith, a1⟩
example := posledica 1 1 1 0 (fun _ _ => 0) (fun _ _ => 0) zero_le_one zero_le_one (by fun_prop) (by fun_prop) (fun x _ t _ => tl (tcon 1 0 x t)) (fun x _ t _ => tl (tcon 1 0 x t)) (by simp)
/-! ## Rešeni primeri -/
/-- Eksponentna funkcija med delnimi vsotami, 0 ≤ x ≤ 1.
pomozno -/
theorem ex {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1) : 1 + x + x ^ 2 / 2 + x ^ 3 / 6 + x ^ 4 / 24 + x ^ 5 / 120 + x ^ 6 / 720 + x ^ 7 / 5040 ≤ Real.exp x ∧ Real.exp x ≤ 1 + x + x ^ 2 / 2 + x ^ 3 / 6 + x ^ 4 / 24 + x ^ 5 / 120 + x ^ 6 / 720 + x ^ 7 / 5040 + x ^ 8 * 9 / 322560 := by
  have a := Real.sum_le_exp_of_nonneg h0 8; have b := Real.exp_bound' h0 h1 (n := 8) (by norm_num); simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial] at a b; norm_num at a b; constructor <;> linarith
/-- Končna vsota ločenih rešitev reši enačbo ob vsakem času in ima na robovih 0.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#koncna-vsota
besedilo: »$u = \displaystyle\sum b_n\sin\frac{n\pi x}{L}\,e^{-a(n\pi/L)^2t}$« -/
theorem koncna_vsota (b : ℕ → ℝ) (N : Finset ℕ) (a L : ℝ) (hL : L ≠ 0) (x t : ℝ) : Topl a (fun x t => ∑ n ∈ N, b n * (Real.sin ((n : ℝ) * Real.pi / L * x) * Real.exp (-(a * ((n : ℝ) * Real.pi / L) ^ 2 * t)))) x t ∧
    (∑ n ∈ N, b n * (Real.sin ((n : ℝ) * Real.pi / L * 0) * Real.exp (-(a * ((n : ℝ) * Real.pi / L) ^ 2 * t))) = 0) ∧ ∑ n ∈ N, b n * (Real.sin ((n : ℝ) * Real.pi / L * L) * Real.exp (-(a * ((n : ℝ) * Real.pi / L) ^ 2 * t))) = 0 := by
  classical
  refine ⟨?_, by simp, by simp only [sk hL]; simp⟩
  induction N using Finset.induction_on with
  | empty => simpa using tcon a 0 x t
  | insert n N hn ih => simpa only [Finset.sum_insert hn, one_mul] using tsup (b n) 1 (mt a ((n : ℝ) * Real.pi / L) x t).1 ih
example := koncna_vsota (fun _ => 1) {1, 2} 1 1 one_ne_zero 0 0
/-- Temperatura palice iz primera 1. -/
noncomputable def pal (a L x t : ℝ) : ℝ := 60 * (Real.sin (Real.pi / L * x) * Real.exp (-(a * (Real.pi / L) ^ 2 * t))) + 20 * (Real.sin (3 * Real.pi / L * x) * Real.exp (-(a * (3 * Real.pi / L) ^ 2 * t)))
/-- Koeficienti profila f(x) = 60 sin(πx/L) + 20 sin(3πx/L) so b₁ = 60, b₃ = 20, drugi so 0; vsota `pal` reši enačbo.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#palica-koeficienti
besedilo: »Začetni profil je že končna sinusna vrsta. Integrirati ni treba: $b_1 = 60$, $b_3 = 20$, drugi koeficienti so nič.« -/
theorem palica_koeficienti (a L : ℝ) (hL : 0 < L) : (∀ m : ℕ, 2 / L * ∫ x in (0 : ℝ)..L, (60 * Real.sin (Real.pi / L * x) + 20 * Real.sin (3 * Real.pi / L * x)) * Real.sin (((m + 1 : ℕ) : ℝ) * Real.pi / L * x) = if m = 0 then 60 else if m = 2 then 20 else 0) ∧
    (∀ x t, Topl a (pal a L) x t) ∧ (∀ x, pal a L x 0 = 60 * Real.sin (Real.pi / L * x) + 20 * Real.sin (3 * Real.pi / L * x)) ∧ ∀ t, pal a L 0 t = 0 ∧ pal a L L t = 0 := by
  (have z : ∀ n ∉ ({0, 2} : Finset ℕ), (if n = 0 then (60 : ℝ) else if n = 2 then 20 else 0) = 0 := fun n hn => by simp at hn; simp [hn]); refine ⟨fun m => ?_, fun x t => tsup 60 20 (mt a (Real.pi / L) x t).1 (mt a (3 * Real.pi / L) x t).1, fun x => by simp [pal], fun t => ⟨by simp [pal], ?_⟩⟩
  · rw [koef (b := fun n => if n = 0 then (60 : ℝ) else if n = 2 then 20 else 0) (summable_of_ne_finset_zero (s := {0, 2}) fun n hn => by rw [z n hn, abs_zero]) (opi hL) hL m]; (congr 1; refine intervalIntegral.integral_congr fun x _ => ?_); beta_reduce; rw [tsum_eq_sum (s := {0, 2}) fun n hn => by rw [z n hn, zero_mul]]
    rw [Finset.sum_pair (by norm_num)]; norm_num
  · have s1 := sk hL.ne' 1; have s3 := sk hL.ne' 3; push_cast at s1 s3; rw [one_mul] at s1; rw [pal, s1, s3]; ring
example := palica_koeficienti 1 1 one_pos
/-- Vrednosti na sredini na začetku.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#palica-zacetek
besedilo: »Na sredini je $\sin\frac{\pi}{2} = 1$ in $\sin\frac{3\pi}{2} = -1$. Na začetku je tam $60 - 20 = 40$ stopinj.« -/
theorem palica_zacetek (a L : ℝ) (hL : 0 < L) : Real.sin (Real.pi / 2) = 1 ∧ Real.sin (3 * Real.pi / 2) = -1 ∧ pal a L (L / 2) 0 = 60 - 20 ∧ (60 - 20 : ℝ) = 40 := by
  (have s : Real.sin (3 * Real.pi / 2) = -1 := by rw [show 3 * Real.pi / 2 = Real.pi / 2 + Real.pi by ring, Real.sin_add_pi, Real.sin_pi_div_two]); refine ⟨Real.sin_pi_div_two, s, ?_, by norm_num⟩; rw [pal, show Real.pi / L * (L / 2) = Real.pi / 2 by field_simp, show 3 * Real.pi / L * (L / 2) = 3 * Real.pi / 2 by field_simp, s]; simp; norm_num
example := palica_zacetek 1 1 one_pos
/-- pomozno -/ theorem pi2 : 9.8695 < Real.pi ^ 2 ∧ Real.pi ^ 2 < 9.8697 := by have := Real.pi_gt_d6; have := Real.pi_lt_d6; constructor <;> nlinarith
/-- Eksponenta pri t = 30 s.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#palica-eksponent
besedilo: »Eksponent prvega člena pri $t = 30\,\mathrm{s}$ je $\dfrac{9{,}7 \cdot 10^{-5} \cdot \pi^2 \cdot 30}{0{,}20^2} \approx 0{,}718$. Pri tretjem je devetkrat večji, $6{,}46$.« -/
theorem palica_eksponent : |9.7e-5 * Real.pi ^ 2 * 30 / 0.20 ^ 2 - 0.718| ≤ 0.0005 ∧ |9 * (9.7e-5 * Real.pi ^ 2 * 30 / 0.20 ^ 2) - 6.46| ≤ 0.005 := by have := pi2.1; have := pi2.2; constructor <;> rw [abs_le] <;> constructor <;> norm_num <;> linarith
/-- Temperatura na sredini po 30 s (L = 0,20 m, a = 9,7 · 10⁻⁵ m²/s).
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#palica-sredina
besedilo: »Sredina: $60e^{-0{,}718} - 20e^{-6{,}46} \approx 29{,}26 - 0{,}03 \approx 29{,}2$.« -/
theorem palica_sredina : ∃ α, α = 9.7e-5 * Real.pi ^ 2 * 30 / 0.20 ^ 2 ∧ pal 9.7e-5 0.20 0.10 30 = 60 * Real.exp (-α) - 20 * Real.exp (-(9 * α)) ∧ (|60 * Real.exp (-α) - 29.26| ≤ 0.01 ∧ |20 * Real.exp (-(9 * α)) - 0.03| ≤ 0.005) ∧ |60 * Real.exp (-α) - 20 * Real.exp (-(9 * α)) - 29.2| ≤ 0.05 := by
  refine ⟨_, rfl, ?_, ?_⟩
  · have s := (palica_zacetek 1 1 one_pos).2.1
    rw [pal, show Real.pi / 0.20 * 0.10 = Real.pi / 2 by ring, show 3 * Real.pi / 0.20 * 0.10 = 3 * Real.pi / 2 by ring, s, Real.sin_pi_div_two, show 9.7e-5 * (Real.pi / 0.20) ^ 2 * 30 = 9.7e-5 * Real.pi ^ 2 * 30 / 0.20 ^ 2 by ring, show 9.7e-5 * (3 * Real.pi / 0.20) ^ 2 * 30 = 9 * (9.7e-5 * Real.pi ^ 2 * 30 / 0.20 ^ 2) by ring]; ring
  · have p1 := pi2.1; have p2 := pi2.2; (have a1 : 0.718 ≤ 9.7e-5 * Real.pi ^ 2 * 30 / 0.20 ^ 2 := by norm_num; linarith); have a2 : 9.7e-5 * Real.pi ^ 2 * 30 / 0.20 ^ 2 ≤ 0.71803 := by norm_num; linarith
    generalize 9.7e-5 * Real.pi ^ 2 * 30 / 0.20 ^ 2 = α at a1 a2
    have e1 := (ex (x := 0.718) (by norm_num) (by norm_num)).1; have e2 := (ex (x := 0.71803) (by norm_num) (by norm_num)).2
    have f1 := e1.trans (Real.exp_le_exp.mpr a1); have f2 := (Real.exp_le_exp.mpr a2).trans e2; norm_num at f1 f2; have p := Real.exp_pos α; have g1 : 0.4877 ≤ Real.exp (-α) := by rw [Real.exp_neg, le_inv_comm₀ (by norm_num) p]; refine f2.trans (by norm_num)
    (have g2 : Real.exp (-α) ≤ 0.4878 := by rw [Real.exp_neg, inv_le_comm₀ p (by norm_num)]; refine le_trans (by norm_num) f1); (have k : Real.exp (-(9 * α)) = Real.exp (-α) ^ 9 := by rw [← Real.exp_nat_mul]; congr 1; push_cast; ring); (have h1 : Real.exp (-α) ^ 9 ≤ 0.4878 ^ 9 := by gcongr); have h2 : 0.4877 ^ 9 ≤ Real.exp (-α) ^ 9 := by gcongr
    norm_num at h1 h2; rw [k]; refine ⟨⟨?_, ?_⟩, ?_⟩ <;> rw [abs_le] <;> constructor <;> linarith
/-- Tlak G(x + ct) in hitrost v₀ − G(x + ct)/(ϱc) rešita ϱ v_t = −p_x in p_t = −ϱc² v_x.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#udar-nastavek
besedilo: »$p = G(x + ct)$, $\quad v = v_0 - \dfrac{G(x + ct)}{\rho c}$« -/
theorem udar_nastavek (G G' : ℝ → ℝ) (r c v0 x t : ℝ) (hr : 0 < r) (hc : 0 < c) (hG : ∀ y, HasDerivAt G (G' y) y) : ∃ vt vx px pt, (HasDerivAt (fun s => v0 - G (x + c * s) / (r * c)) vt t ∧ HasDerivAt (fun y => v0 - G (y + c * t) / (r * c)) vx x) ∧
    (HasDerivAt (fun y => G (y + c * t)) px x ∧ HasDerivAt (fun s => G (x + c * s)) pt t) ∧ r * vt = -px ∧ pt = -(r * c ^ 2 * vx) := by
  have a : HasDerivAt (fun s => G (x + c * s)) (G' (x + c * t) * c) t := (hG _).comp t (by odv : HasDerivAt (fun s => x + c * s) c t); have b : HasDerivAt (fun y => G (y + c * t)) (G' (x + c * t) * 1) x := (hG _).comp x (by odv : HasDerivAt (fun y => y + c * t) 1 x)
  exact ⟨_, _, _, _, ⟨(a.div_const (r * c)).const_sub v0, (b.div_const (r * c)).const_sub v0⟩, ⟨b, a⟩, by field_simp, by field_simp⟩
example := udar_nastavek (fun y => y ^ 2) (fun y => 2 * y) 1000 1000 2.5 0 0 (by norm_num) (by norm_num) (fun y => (kv2 y).1)
/-- Iz ϱ v_t = −p_x in p_t = −ϱc² v_x za dvakrat zvezno odvedljivo hitrost v sledi valovna enačba za tlak.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#udar-valovna
besedilo: »Prvo enačbo odvajamo po $x$, drugo po $t$. Mešana odvoda $v$ se uničita in ostane $p_{tt} = c^2p_{xx}$, valovna enačba.« -/
theorem udar_valovna (p v vx vt : ℝ → ℝ → ℝ) (r c : ℝ) (hv : ContDiff ℝ 2 fun z : ℝ × ℝ => v z.1 z.2) (h1 : ∀ x t, HasDerivAt (fun y => v y t) (vx x t) x) (h2 : ∀ x t, HasDerivAt (fun s => v x s) (vt x t) t)
    (h3 : ∀ x t, HasDerivAt (fun y => p y t) (-(r * vt x t)) x) (h4 : ∀ x t, HasDerivAt (fun s => p x s) (-(r * c ^ 2 * vx x t)) t) (x t : ℝ) : Val c p x t := by
  (obtain ⟨w1, w2, w11, w12, w22, k, k1, k2, -⟩ := c2 hv; have e1 : vx = w1 := funext fun x => funext fun t => (h1 x t).unique (fdx k x t)); have e2 : vt = w2 := funext fun x => funext fun t => (h2 x t).unique (fdt k x t)
  rw [e1] at h4; rw [e2] at h3; exact ⟨-(r * c ^ 2 * w12 x t), -(r * w12 x t), ⟨_, .of_forall fun s => h4 x s, ((fdt k1 x t).const_mul _).fun_neg⟩, ⟨_, .of_forall fun y => h3 y t, ((fdx k2 x t).const_mul _).fun_neg⟩, by ring⟩
example := udar_valovna (fun _ _ => 0) (fun _ _ => 0) (fun _ _ => 0) (fun _ _ => 0) 1 1 (by fun_prop) (fun _ _ => hasDerivAt_const _ _) (fun _ _ => hasDerivAt_const _ _) (fun x t => (hasDerivAt_const x (0 : ℝ)).congr_deriv (by ring)) (fun x t => (hasDerivAt_const t (0 : ℝ)).congr_deriv (by ring))
/-- Val proti jezeru p = G(x + ct): iz ϱ v_t = −G′(x + ct) in začetnega stanja v = v₀, G(x) = 0 sledi v = v₀ − G(x + ct)/(ϱc).
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#udar-zveza
besedilo: »Po zaprtju se motnja širi proti jezeru, zato je $p = G(x + ct)$. Iz $\rho v_t = -G'$ dobimo zvezo v formuli.« -/
theorem udar_zveza (G G' v : ℝ → ℝ) (r c v0 x : ℝ) (hr : 0 < r) (hc : 0 < c) (hG : ∀ y, HasDerivAt G (G' y) y) (hv : ∀ t, HasDerivAt v (-G' (x + c * t) / r) t) (h0 : v 0 = v0) (g0 : G x = 0) (t : ℝ) : v t = v0 - G (x + c * t) / (r * c) := by
  (have d : ∀ t, HasDerivAt (fun t => v t + G (x + c * t) / (r * c)) 0 t := fun t => ((hv t).fun_add (((hG _).comp t (by odv : HasDerivAt (fun s => x + c * s) c t)).div_const (r * c))).congr_deriv (by field_simp; ring)); have := is_const_of_deriv_eq_zero (fun t => (d t).differentiableAt) (fun t => (d t).deriv) t 0
  simp only [mul_zero, add_zero, h0, g0, zero_div] at this; linarith
example := udar_zveza (fun _ => 0) (fun _ => 0) (fun _ => 1) 1 1 1 0 one_pos one_pos (fun _ => hasDerivAt_const _ _) (fun t => (hasDerivAt_const t (1 : ℝ)).congr_deriv (by ring)) rfl rfl
/-- Ob zaprtem ventilu je v = 0, torej je skok tlaka ϱcv₀.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#udar-skok
besedilo: »Ob zaprtem ventilu je $v = 0$, torej $\Delta p = \rho cv_0 = 1000 \cdot 1000 \cdot 2{,}5 = 2{,}5 \cdot 10^6$ (v $\mathrm{Pa}$).« -/
theorem udar_skok : (∀ r c v0 p : ℝ, 0 < r → 0 < c → (v0 - p / (r * c) = 0 ↔ p = r * c * v0)) ∧ (1000 * 1000 * 2.5 : ℝ) = 2.5e6 := by refine ⟨fun r c v0 p hr hc => ?_, by norm_num⟩; rw [sub_eq_zero, eq_div_iff (by positivity)]; constructor <;> intro h <;> linarith
example := udar_skok.1 1000 1000 2.5 2.5e6 (by norm_num) (by norm_num)
/-- Pogoj p = 0 ob jezeru (x = 0) da F₁(−ct) = −G(ct); pot 2L traja 1,2 s.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#udar-odboj
besedilo: »Ob jezeru je tlak stalen, $p = 0$. Odbiti val je zato $F_1 = -\Delta p$. Ob ventil se vrne po poti $2L$: $t_o = 2 \cdot 600/1000 = 1{,}2\,\mathrm{s}$.« -/
theorem udar_odboj (G F : ℝ → ℝ) (c : ℝ) : ((∀ t, G (0 + c * t) + F (0 - c * t) = 0) ↔ ∀ t, F (-(c * t)) = -G (c * t)) ∧ (2 * 600 / 1000 : ℝ) = 1.2 ∧ (1000 * 1.2 : ℝ) = 2 * 600 := by simp only [zero_add, zero_sub]; exact ⟨⟨fun h t => by linarith [h t], fun h t => by linarith [h t]⟩, by norm_num, by norm_num⟩
/-- Nastavek u = C₀ + X(x)T(t) z X(0) = 0, X′(L) = 0 izpolni oba robna pogoja; pri X″ = −k²X in T′ = −Dk²T reši enačbo.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#glina-nastavek
besedilo: »$u = C_0 + w$, $\quad w = X(x)T(t)$, $\quad X(0) = 0$, $\quad X'(L) = 0$« -/
theorem glina_nastavek (D C0 k L : ℝ) (X X' T : ℝ → ℝ) (h1 : ∀ x, HasDerivAt X (X' x) x) (h2 : ∀ x, HasDerivAt X' (-k ^ 2 * X x) x) (h3 : ∀ t, HasDerivAt T (-(D * k ^ 2) * T t) t) (h0 : X 0 = 0) (hL : X' L = 0) : (∀ t, C0 + X 0 * T t = C0) ∧ (∀ t, HasDerivAt (fun x => C0 + X x * T t) 0 L) ∧ ∀ x t, Topl D (fun x t => C0 + X x * T t) x t :=
  ⟨fun t => by rw [h0]; ring, fun t => (((h1 L).mul_const (T t)).const_add C0).congr_deriv (by rw [hL, zero_mul]), fun x t => ⟨_, _, ((h3 t).const_mul (X x)).const_add C0, ⟨_, .of_forall fun y => ((h1 y).mul_const (T t)).const_add C0, (h2 x).mul_const (T t)⟩, by ring⟩⟩
example := glina_nastavek 1 1 0 1 (fun _ => 0) (fun _ => 0) (fun _ => 0) (fun _ => hasDerivAt_const _ _) (fun x => (hasDerivAt_const x (0 : ℝ)).congr_deriv (by ring)) (fun x => (hasDerivAt_const x (0 : ℝ)).congr_deriv (by ring)) rfl rfl
/-- Zamik za stacionarno rešitev C₀: w = u − C₀ reši isto enačbo, pogoji pa so homogeni.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#glina-zamik
besedilo: »Rob na vrhu ni homogen. Stacionarna rešitev je $C_0$, zato vpeljemo $w = u - C_0$ z $w(0, t) = 0$, $w_x(L, t) = 0$ in $w(x, 0) = -C_0$.« -/
theorem glina_zamik (D C0 L : ℝ) (u : ℝ → ℝ → ℝ) : (∀ x t, Topl D u x t → Topl D (fun x t => u x t - C0) x t) ∧ (∀ t, u 0 t = C0 ↔ u 0 t - C0 = 0) ∧ (∀ t, HasDerivAt (fun x => u x t) 0 L ↔ HasDerivAt (fun x => u x t - C0) 0 L) ∧ ∀ x, u x 0 = 0 ↔ u x 0 - C0 = -C0 := by
  refine ⟨fun x t h => ?_, fun t => sub_eq_zero.symm, fun t => ⟨fun h => h.sub_const C0, fun h => by simpa using h.add_const C0⟩, fun x => ⟨fun h => by rw [h]; ring, fun h => by linarith⟩⟩; simpa [sub_eq_add_neg] using tsup 1 (-C0) h (tcon D 1 x t)
example := (glina_zamik 1 1 1 (fun _ _ => 1)).1 0 0 (tcon 1 1 0 0)
/-- pomozno -/ theorem coskl {k L : ℝ} (hL : 0 < L) (hk : 0 < k) : Real.cos (k * L) = 0 ↔ ∃ n : ℕ, 1 ≤ n ∧ k = (2 * n - 1) * Real.pi / (2 * L) := by
  have p := Real.pi_pos; rw [Real.cos_eq_zero_iff]; constructor
  · rintro ⟨n, hn⟩
    have n0 : 0 < (2 * (n : ℝ) + 1) := by have := mul_pos hk hL; rw [hn] at this; nlinarith
    have n0 : 0 ≤ n := by have : (0 : ℤ) < 2 * n + 1 := by exact_mod_cast n0
                          omega
    lift n to ℕ using n0
    exact ⟨n + 1, by omega, by push_cast at hn ⊢; field_simp; linarith⟩
  · rintro ⟨n, -, rfl⟩; exact ⟨(n : ℤ) - 1, by push_cast; field_simp; ring⟩
/-- pomozno -/ theorem dsin (k y : ℝ) : HasDerivAt (fun x => Real.sin (k * x)) (k * Real.cos (k * y)) y := by odv
/-- Pogoj X′(L) = 0 za X = sin kx, k > 0, velja natanko pri k = (2n − 1)π/(2L); vrednosti nπ/L ga ne izpolnijo.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#glina-lastne
besedilo: »Separacija da $X = \sin kx$. Pogoj $X'(L) = 0$ pomeni $\cos kL = 0$, torej $k_n = \dfrac{(2n - 1)\pi}{2L}$. Vstavljanje $n\pi/L$ bi bila tu napaka.« -/
theorem glina_lastne (L k : ℝ) (hL : 0 < L) (hk : 0 < k) : HasDerivAt (fun x => Real.sin (k * x)) (k * Real.cos (k * L)) L ∧ (k * Real.cos (k * L) = 0 ↔ Real.cos (k * L) = 0) ∧ (Real.cos (k * L) = 0 ↔ ∃ n : ℕ, 1 ≤ n ∧ k = (2 * n - 1) * Real.pi / (2 * L)) ∧ ∀ n : ℕ, Real.cos ((n : ℝ) * Real.pi / L * L) ≠ 0 := by
  refine ⟨dsin k L, by rw [mul_eq_zero, or_iff_right hk.ne'], coskl hL hk, fun n h => ?_⟩; have := Real.sin_sq_add_cos_sq ((n : ℝ) * Real.pi / L * L); rw [sk hL.ne', h] at this; norm_num at this
example := glina_lastne 1 1 one_pos one_pos
/-- Valovna števila za en izoliran konec (člen n v Leanu je člen n + 1 lekcije). -/
noncomputable def kp (L : ℝ) (n : ℕ) : ℝ := (2 * n + 1) * Real.pi / (2 * L)
/-- pomozno -/ theorem kpp {L : ℝ} (hL : 0 < L) (n : ℕ) : 0 < kp L n := by have := Real.pi_pos; unfold kp; positivity
/-- pomozno -/ theorem kpc {L : ℝ} (hL : 0 < L) (n : ℕ) : Real.cos (kp L n * L) = 0 := (coskl hL (kpp hL n)).mpr ⟨n + 1, by omega, by rw [kp]; push_cast; ring⟩
/-- pomozno -/ theorem okp {L : ℝ} (hL : 0 < L) (m n : ℕ) : ∫ x in (0 : ℝ)..L, Real.sin (kp L n * x) * Real.sin (kp L m * x) = if n = m then L / 2 else 0 := by
  have p := Real.pi_pos; have a := kpp hL n; have b := kpp hL m
  split_ifs with h
  · rw [h]; refine ort2 b.ne' ?_; rw [mul_assoc, Real.sin_two_mul, kpc hL, mul_zero]
  · refine ort ?_ (by positivity) ?_ ?_
    · rw [kp, kp, ← sub_div, ← sub_mul]; refine div_ne_zero (mul_ne_zero (sub_ne_zero.mpr fun e => h ?_) p.ne') (by positivity); (have : (n : ℝ) = m := by linarith); exact_mod_cast this
    · rw [sub_mul, Real.sin_sub, kpc hL, kpc hL]; ring
    · rw [add_mul, Real.sin_add, kpc hL, kpc hL]; ring
/-- Ortogonalnost in norma funkcij sin kₙx.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#glina-ortogonalne
besedilo: »Te funkcije so na $[0, L]$ ortogonalne in $\int_0^L\sin^2k_nx\,\mathrm dx = \frac L2$. Koeficient je« -/
theorem glina_ortogonalne (L : ℝ) (hL : 0 < L) : (∀ m n : ℕ, n ≠ m → ∫ x in (0 : ℝ)..L, Real.sin (kp L n * x) * Real.sin (kp L m * x) = 0) ∧ ∀ n : ℕ, ∫ x in (0 : ℝ)..L, Real.sin (kp L n * x) ^ 2 = L / 2 := ⟨fun m n h => by rw [okp hL, ite_eq_right h], fun n => by simp only [pow_two]; rw [okp hL, ite_eq_left rfl]⟩
example := glina_ortogonalne 1 one_pos
/-- pomozno -/ theorem isin {k L : ℝ} (hk : k ≠ 0) (h : Real.cos (k * L) = 0) : ∫ x in (0 : ℝ)..L, Real.sin (k * x) = 1 / k := by
  have := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := 0) (b := L) (f := fun x => -(1 / k) * Real.cos (k * x)) (f' := fun x => Real.sin (k * x)) (fun x _ => (((hasDerivAt_id' x).const_mul k).cos.const_mul (-(1 / k))).congr_deriv (by field_simp)) ((by fun_prop : Continuous fun x => Real.sin (k * x)).intervalIntegrable _ _); rw [this, h]; simp
/-- Koeficienti začetnega odstopanja −C₀.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#glina-koeficienti
besedilo: »$$b_n = -\frac{2C_0}{L}\int_0^L\sin k_nx\,\mathrm dx = -\frac{2C_0}{Lk_n} = -\frac{4C_0}{(2n - 1)\pi}$$« -/
theorem glina_koeficienti (L C0 : ℝ) (hL : 0 < L) (n : ℕ) : -(2 * C0 / L) * (∫ x in (0 : ℝ)..L, Real.sin (kp L n * x)) = -(2 * C0 / (L * kp L n)) ∧ -(2 * C0 / (L * kp L n)) = -(4 * C0 / ((2 * n + 1) * Real.pi)) := by have p := Real.pi_pos; refine ⟨by rw [isin (kpp hL n).ne' (kpc hL n)]; have := (kpp hL n).ne'; field_simp, ?_⟩; rw [kp]; field_simp; ring
example := glina_koeficienti 1 1 one_pos 0
/-- pomozno -/ theorem skp {D L : ℝ} (hD : 0 < D) (hL : 0 < L) : ∀ t > 0, Summable fun n : ℕ => (1 + kp L n ^ 2) * Real.exp (-(D * kp L n ^ 2 * t)) := fun t ht => by (have p := Real.pi_pos; have e : ∀ n : ℕ, kp L n = Real.pi / L * n + Real.pi / (2 * L) := fun n => by rw [kp]; field_simp); simp only [e]; exact sums hD (by positivity) (by positivity) ht
/-- Koncentracija u/C₀ v glini. -/
noncomputable def gl (D L x t : ℝ) : ℝ := 1 - ∑' n : ℕ, 4 / ((2 * n + 1) * Real.pi) * (Real.sin (kp L n * x) * Real.exp (-(D * kp L n ^ 2 * t)))
/-- Vrsta za u/C₀ pri t > 0 reši difuzijsko enačbo, na vrhu ima vrednost 1, ob foliji je u_x = 0. (Začetni pogoj u(x, 0) = 0 kot vsota vrste ni dokazan.)
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#glina-resitev
besedilo: »$$\frac{u}{C_0} = 1 - \sum_{n=1}^\infty\frac{4\sin(k_nx)}{(2n - 1)\pi}\,e^{-Dk_n^2t}$$« -/
theorem glina_resitev (D L : ℝ) (hD : 0 < D) (hL : 0 < L) (x t : ℝ) (ht : 0 < t) : Topl D (gl D L) x t ∧ gl D L 0 t = 1 ∧ HasDerivAt (fun x => gl D L x t) 0 L := by
  have p := Real.pi_pos; have B : ∀ n : ℕ, |4 / ((2 * (n : ℝ) + 1) * Real.pi)| ≤ 4 / Real.pi := fun n => by rw [abs_of_pos (by positivity)]; gcongr; nlinarith [Nat.cast_nonneg (α := ℝ) n]
  (have V := fun y => vrT hD B (skp hD hL) y ht); refine ⟨?_, by simp [gl], ?_⟩
  · have := tsup 1 (-1) (tcon D 1 x t) (V x).1; simpa [gl, vr, sub_eq_add_neg, Topl] using this
  · have := ((V L).2.self_of_nhds).const_sub 1; simp only [kpc hL] at this; simpa [gl, vr] using this
example := glina_resitev 1 1 one_pos one_pos 0 1 one_pos
/-- Vrednosti ob foliji in enačba s prvim členom.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#glina-prvi-clen
besedilo: »Ob foliji je $\sin k_nL = (-1)^{n+1}$, vrsta je alternirajoča. Obdržimo prvi člen: $1 - \frac4\pi e^{-D\pi^2t/(4L^2)} = \frac12$, od koder je $e^{-D\pi^2t/(4L^2)} = \frac\pi8$.« -/
theorem glina_prvi_clen (D L t : ℝ) (hL : 0 < L) : (∀ n : ℕ, Real.sin (kp L n * L) = (-1) ^ n) ∧ kp L 0 ^ 2 = Real.pi ^ 2 / (4 * L ^ 2) ∧ (1 - 4 / Real.pi * Real.exp (-(D * Real.pi ^ 2 * t / (4 * L ^ 2))) = 1 / 2 ↔ Real.exp (-(D * Real.pi ^ 2 * t / (4 * L ^ 2))) = Real.pi / 8) := by
  have p := Real.pi_ne_zero; refine ⟨fun n => ?_, by rw [kp]; push_cast; field_simp; ring, ?_⟩
  · rw [kp, show (2 * (n : ℝ) + 1) * Real.pi / (2 * L) * L = n * Real.pi + Real.pi / 2 by field_simp, Real.sin_add_pi_div_two, Real.cos_nat_mul_pi]
  · generalize Real.exp _ = y
    constructor <;> intro h
    · field_simp at h; linarith
    · rw [h]; field_simp; norm_num
example := glina_prvi_clen 1 1 1 one_pos
/-- pomozno -/ theorem ln8 : 0.93465 < Real.log (8 / Real.pi) ∧ Real.log (8 / Real.pi) < 0.93475 := by
  have p := Real.pi_pos; have p1 := Real.pi_gt_d6; have p2 := Real.pi_lt_d6; constructor
  · rw [Real.lt_log_iff_exp_lt (by positivity)]; refine (ex (by norm_num) (by norm_num)).2.trans_lt ?_; rw [lt_div_iff₀ p]; norm_num; linarith
  · rw [Real.log_lt_iff_lt_exp (by positivity)]; refine lt_of_lt_of_le ?_ (ex (by norm_num) (by norm_num)).1; rw [div_lt_iff₀ p]; norm_num; linarith
/-- Čas polovične koncentracije (v sekundah) pri L = 0,60 m in D = 5,0 · 10⁻¹⁰ m²/s.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#glina-cas
besedilo: »Čas je $t_{1/2} = \dfrac{4L^2}{\pi^2D}\ln\dfrac8\pi = \dfrac{4 \cdot 0{,}60^2}{\pi^2 \cdot 5{,}0 \cdot 10^{-10}} \cdot 0{,}9347 \approx 2{,}73 \cdot 10^8$ (v $\mathrm{s}$).« -/
theorem glina_cas : (∀ D L t : ℝ, 0 < D → 0 < L → (Real.exp (-(D * Real.pi ^ 2 * t / (4 * L ^ 2))) = Real.pi / 8 ↔ t = 4 * L ^ 2 / (Real.pi ^ 2 * D) * Real.log (8 / Real.pi))) ∧ |Real.log (8 / Real.pi) - 0.9347| ≤ 0.00005 ∧ |4 * 0.60 ^ 2 / (Real.pi ^ 2 * 5.0e-10) * Real.log (8 / Real.pi) - 2.73e8| ≤ 0.005e8 := by
  have p := Real.pi_pos; obtain ⟨l1, l2⟩ := ln8; refine ⟨fun D L t hD hL => ?_, by rw [abs_le]; constructor <;> linarith, ?_⟩
  · rw [← Real.exp_log (show 0 < Real.pi / 8 by positivity), Real.exp_eq_exp, show Real.log (Real.pi / 8) = -Real.log (8 / Real.pi) by rw [← Real.log_inv, inv_div], neg_inj, div_eq_iff (by positivity)]; constructor <;> intro h
    · field_simp; linarith
    · rw [h]; field_simp
  · have q1 := pi2.1; have q2 := pi2.2
    generalize Real.log (8 / Real.pi) = l at l1 l2
    (have e : 4 * 0.60 ^ 2 / (Real.pi ^ 2 * 5.0e-10) * l = 2.88e9 * l / Real.pi ^ 2 := by field_simp; norm_num); rw [e, abs_le]; constructor
    · rw [neg_le_sub_iff_le_add, ← sub_le_iff_le_add, le_div_iff₀ (by positivity)]; norm_num; linarith
    · rw [sub_le_iff_le_add, div_le_iff₀ (by positivity)]; norm_num; linarith
example := glina_cas.1 1 1 1 one_pos one_pos
/-- Temperaturni val v tleh. -/
noncomputable def tla (m A k ω z t : ℝ) : ℝ := m + A * (Real.exp (-(k * z)) * Real.cos (ω * t - k * z))
/-- pomozno -/ theorem tlaD (m A k ω z t : ℝ) : HasDerivAt (fun s => tla m A k ω z s) (-(ω * (A * Real.exp (-(k * z))) * Real.sin (ω * t - k * z))) t ∧ D2 (fun y => tla m A k ω y t) z (-(2 * k ^ 2 * (A * Real.exp (-(k * z))) * Real.sin (ω * t - k * z))) :=
  ⟨by unfold tla; odv, by unfold tla; exact d2 (v := fun y => A * k * Real.exp (-(k * y)) * (Real.sin (ω * t - k * y) - Real.cos (ω * t - k * y))) (w := fun y => -(2 * k ^ 2 * (A * Real.exp (-(k * y))) * Real.sin (ω * t - k * y))) (fun y => by odv) (fun y => by odv) z⟩
/-- pomozno -/ theorem tlaT {A k ω a m : ℝ} (hA : A ≠ 0) (hω : ω ≠ 0) : (∀ z t, Topl a (tla m A k ω) z t) ↔ ω = 2 * a * k ^ 2 := by
  constructor
  · intro h; obtain ⟨p, q, h1, h2, h3⟩ := h 0 (Real.pi / 2 / ω); have e1 := h1.unique (tlaD m A k ω 0 _).1; have e2 := d2un h2 (tlaD m A k ω 0 _).2; rw [e1, e2, show ω * (Real.pi / 2 / ω) - k * 0 = Real.pi / 2 by field_simp; ring, Real.sin_pi_div_two] at h3
    simp only [mul_zero, neg_zero, Real.exp_zero, mul_one] at h3; exact mul_right_cancel₀ hA (by linarith)
  · intro h z t; exact ⟨_, _, (tlaD m A k ω z t).1, (tlaD m A k ω z t).2, by rw [h]; ring⟩
/-- Nastavek zadošča robnemu pogoju u(0, t) = ū + A₀ cos ωt, v globini je omejen in reši toplotno enačbo natanko pri ω = 2ak².
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#tla-nastavek
besedilo: »nastavek: $u = \bar u + A_0e^{-kz}\cos(\omega t - kz)$« -/
theorem tla_nastavek (a m A k ω : ℝ) (hA : 0 < A) (hω : ω ≠ 0) (hk : 0 ≤ k) : (∀ z t, tla m A k ω z t = m + A * Real.exp (-(k * z)) * Real.cos (ω * t - k * z)) ∧ (∀ t, tla m A k ω 0 t = m + A * Real.cos (ω * t)) ∧ (∀ z t, 0 ≤ z → |tla m A k ω z t - m| ≤ A) ∧
    ((∀ z t, Topl a (tla m A k ω) z t) ↔ ω = 2 * a * k ^ 2) := by
  refine ⟨fun z t => by rw [tla]; ring, fun t => by simp [tla], fun z t hz => ?_, tlaT hA.ne' hω⟩; rw [tla, add_sub_cancel_left, abs_mul, abs_of_pos hA, abs_mul, abs_of_pos (Real.exp_pos _)]; have : Real.exp (-(k * z)) ≤ 1 := Real.exp_le_one_iff.mpr (by have := mul_nonneg hk hz; linarith)
  exact mul_le_of_le_one_right hA.le (ml1 this (abs_nonneg _) (Real.abs_cos_le_one _))
example := tla_nastavek 1 9 12 1 2 (by norm_num) two_ne_zero zero_le_one
/-- Časovni odvod nastavka.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#tla-casovni-odvod
besedilo: »Označimo $E_z = A_0e^{-kz}$ in $\theta = \omega t - kz$. Odvod po času je $u_t = -\omega E_z\sin\theta$.« -/
theorem tla_casovni_odvod (m A k ω z t E θ : ℝ) (hE : E = A * Real.exp (-(k * z))) (hθ : θ = ω * t - k * z) : HasDerivAt (fun s => tla m A k ω z s) (-ω * E * Real.sin θ) t := by rw [hE, hθ]; exact (tlaD m A k ω z t).1.congr_deriv (by ring)
example := tla_casovni_odvod 9 12 1 2 0 0 _ _ rfl rfl
/-- Drugi odvod po globini, pogoj ω = 2ak² ↔ k = √(ω/(2a)) (za k > 0) in neomejenost rešitve z e^{+kz}.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#tla-pogoj
besedilo: »Dvakratni odvod po $z$ da $u_{zz} = -2k^2E_z\sin\theta$. Enačba $u_t = au_{zz}$ je izpolnjena, če je $\omega = 2ak^2$, torej $k = \sqrt{\frac{\omega}{2a}}$. Rešitev z $e^{+kz}$ izločimo, ker v globini ni omejena.« -/
theorem tla_pogoj (a m A k ω : ℝ) (ha : 0 < a) (hA : 0 < A) (hω : 0 < ω) (hk : 0 < k) : (∀ z t, D2 (fun y => tla m A k ω y t) z (-2 * k ^ 2 * (A * Real.exp (-(k * z))) * Real.sin (ω * t - k * z))) ∧ ((∀ z t, Topl a (tla m A k ω) z t) ↔ ω = 2 * a * k ^ 2) ∧
    (ω = 2 * a * k ^ 2 ↔ k = √(ω / (2 * a))) ∧ (∀ z t, ω = 2 * a * k ^ 2 → Topl a (tla m A (-k) ω) z t) ∧ ∀ M, ∃ z > 0, ∃ t, M < |tla m A (-k) ω z t| := by
  refine ⟨fun z t => by have := (tlaD m A k ω z t).2; rwa [show -(2 * k ^ 2 * (A * Real.exp (-(k * z))) * Real.sin (ω * t - k * z)) = -2 * k ^ 2 * (A * Real.exp (-(k * z))) * Real.sin (ω * t - k * z) by ring] at this, tlaT hA.ne' hω.ne', ?_, fun z t h => (tlaT hA.ne' hω.ne').mpr (by rw [h]; ring) z t, fun M => ?_⟩
  · rw [eq_comm (a := k), Real.sqrt_eq_iff_mul_self_eq (by positivity) hk.le, div_eq_iff (by positivity)]; constructor <;> intro h <;> linarith
  · (have p : 0 < (|M| + |m|) / (A * k) + 1 := by positivity); refine ⟨_, p, -(k * ((|M| + |m|) / (A * k) + 1)) / ω, ?_⟩
    generalize hz : (|M| + |m|) / (A * k) + 1 = z at p
    (have e := Real.add_one_le_exp (k * z); have : A * (k * z) = |M| + |m| + A * k := by rw [← hz]; field_simp); rw [tla, show ω * (-(k * z) / ω) - -k * z = 0 by field_simp; ring, Real.cos_zero, mul_one, neg_mul, neg_neg]; refine lt_of_lt_of_le ?_ (le_abs_self _)
    have := mul_le_mul_of_nonneg_left e hA.le; have := le_abs_self M; have := neg_abs_le m; have := mul_pos hA hk; linarith
example := tla_pogoj 1 9 12 1 2 one_pos (by norm_num) two_pos one_pos
/-- Krožna frekvenca letnega vala.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#tla-frekvenca
besedilo: »Krožna frekvenca je $\omega = 2\pi/(3{,}156 \cdot 10^7) \approx 1{,}991 \cdot 10^{-7}$ (v $\mathrm{s^{-1}}$).« -/
theorem tla_frekvenca : |2 * Real.pi / 3.156e7 - 1.991e-7| ≤ 0.0005e-7 := by have := Real.pi_gt_d6; have := Real.pi_lt_d6; rw [abs_le]; constructor <;> norm_num <;> linarith
/-- Vdorna globina 1/k: tam je amplituda A₀/e.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#vdorna-globina
besedilo: »Vdorna globina, na kateri amplituda pade na $\frac1e$ vrednosti s površja, je $\frac1k = \sqrt{\dfrac{2 \cdot 5{,}0 \cdot 10^{-7}}{1{,}991 \cdot 10^{-7}}} \approx 2{,}24$ (v metrih).« -/
theorem vdorna_globina : (∀ a ω k A : ℝ, 0 < a → 0 < ω → k = √(ω / (2 * a)) → 1 / k = √(2 * a / ω) ∧ A * Real.exp (-(k * (1 / k))) = 1 / Real.exp 1 * A) ∧ |√(2 * 5.0e-7 / 1.991e-7) - 2.24| ≤ 0.005 := by
  refine ⟨fun a ω k A ha hω hk => ?_, ?_⟩
  · have : 0 < k := hk ▸ Real.sqrt_pos.mpr (by positivity); refine ⟨by rw [hk, one_div, ← Real.sqrt_inv, inv_div], ?_⟩; rw [mul_one_div_cancel this.ne', Real.exp_neg]; ring
  · rw [abs_le]; constructor
    · have : 2.235 ≤ √(2 * 5.0e-7 / 1.991e-7) := Real.le_sqrt_of_sq_le (by norm_num); linarith
    · have : √(2 * 5.0e-7 / 1.991e-7) ≤ 2.245 := Real.sqrt_le_iff.mpr ⟨by norm_num, by norm_num⟩; linarith
example := vdorna_globina.1 1 2 _ 1 one_pos two_pos rfl
/-- Najnižja vrednost skozi leto, globina brez zmrzali, obrnjeni potek in amplituda tam.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#globina-cevi
besedilo: »Najnižja vrednost na globini $z$ je $9 - 12e^{-kz}$. Nič je pri $kz = \ln\frac{12}{9}$, torej $z_c = 2{,}24 \cdot 0{,}2877 \approx 0{,}64\,\mathrm{m}$. Potek je obrnjen, ko je zamik $kz = \pi$: $z_o = 2{,}24\pi \approx 7{,}0\,\mathrm{m}$. Tam je najhladneje julija, amplituda pa je le še $12e^{-\pi} \approx 0{,}5\,^\circ\mathrm{C}$. Dnevnih mrazov, snega in zmrzovanja vode v tleh račun ne upošteva« -/
theorem globina_cevi : (∀ k ω z : ℝ, ω ≠ 0 → IsLeast (range fun t => tla 9 12 k ω z t) (9 - 12 * Real.exp (-(k * z)))) ∧ (∀ k z : ℝ, 9 - 12 * Real.exp (-(k * z)) = 0 ↔ k * z = Real.log (12 / 9)) ∧ (∀ k z : ℝ, 0 ≤ 9 - 12 * Real.exp (-(k * z)) ↔ Real.log (12 / 9) ≤ k * z) ∧ |Real.log (12 / 9) - 0.2877| ≤ 0.00005 ∧ |2.24 * 0.2877 - 0.64| ≤ (0.005 : ℝ) ∧
    (∀ k ω z t : ℝ, k * z = Real.pi → tla 9 12 k ω z t = 9 - 12 * Real.exp (-Real.pi) * Real.cos (ω * t)) ∧ |2.24 * Real.pi - 7.0| ≤ 0.05 ∧ |12 * Real.exp (-Real.pi) - 0.5| ≤ 0.05 := by
  have p1 := Real.pi_gt_d6; have p2 := Real.pi_lt_d6; have L : ∀ s : ℝ, Real.exp (-s) ≤ 9 / 12 ↔ Real.log (12 / 9) ≤ s := fun s => by rw [Real.log_le_iff_le_exp (by norm_num), Real.exp_neg, inv_le_comm₀ (Real.exp_pos _) (by norm_num)]; norm_num
  have R : ∀ s : ℝ, 9 / 12 ≤ Real.exp (-s) ↔ s ≤ Real.log (12 / 9) := fun s => by rw [Real.le_log_iff_exp_le (by norm_num), Real.exp_neg, le_inv_comm₀ (by norm_num) (Real.exp_pos _)]; norm_num
  refine ⟨fun k ω z hω => ⟨⟨(k * z + Real.pi) / ω, ?_⟩, ?_⟩, fun k z => ⟨fun h => le_antisymm ((R _).mp (by linarith)) ((L _).mp (by linarith)), fun h => ?_⟩, fun k z => ⟨fun h => (L _).mp (by linarith), fun h => by linarith [(L _).mpr h]⟩, ?_, by rw [abs_le]; constructor <;> norm_num, fun k ω z t h => ?_, by rw [abs_le]; constructor <;> linarith, ?_⟩
  · beta_reduce; rw [tla, show ω * ((k * z + Real.pi) / ω) - k * z = Real.pi by field_simp; ring, Real.cos_pi]; ring
  · rintro _ ⟨t, rfl⟩
    have := mul_nonneg (Real.exp_pos (-(k * z))).le (by linarith [Real.neg_one_le_cos (ω * t - k * z)] : 0 ≤ 1 + Real.cos (ω * t - k * z)); beta_reduce; rw [tla]; linarith
  · linarith [(L _).mpr h.ge, (R _).mpr h.le]
  · have a1 := (Real.le_log_iff_exp_le (x := 0.28765) (show (0 : ℝ) < 12 / 9 by norm_num)).mpr ((ex (by norm_num) (by norm_num)).2.trans (by norm_num)); have a2 := (Real.log_le_iff_le_exp (y := 0.28775) (show (0 : ℝ) < 12 / 9 by norm_num)).mpr (le_trans (by norm_num) (ex (by norm_num) (by norm_num)).1); rw [abs_le]; constructor <;> linarith
  · rw [tla, h, Real.cos_sub_pi]; ring
  · have q1 := (ex (x := Real.pi / 4) (by positivity) (by linarith)).1; have q2 := (ex (x := Real.pi / 4) (by positivity) (by linarith)).2; have q3 : (2.18 : ℝ) ≤ Real.exp (Real.pi / 4) := by refine le_trans ?_ (Real.exp_le_exp.mpr (by linarith : (0.785 : ℝ) ≤ _)); exact le_trans (by norm_num) (ex (by norm_num) (by norm_num)).1
    have q4 : Real.exp (Real.pi / 4) ≤ 2.2 := (Real.exp_le_exp.mpr (by linarith : _ ≤ (0.7855 : ℝ))).trans ((ex (by norm_num) (by norm_num)).2.trans (by norm_num)); (have k : Real.exp Real.pi = Real.exp (Real.pi / 4) ^ 4 := by rw [← Real.exp_nat_mul]; congr 1; push_cast; ring); have h1 : (2.18 : ℝ) ^ 4 ≤ Real.exp Real.pi := by rw [k]; gcongr
    (have h2 : Real.exp Real.pi ≤ 2.2 ^ 4 := by rw [k]; gcongr); have p := Real.exp_pos Real.pi; rw [Real.exp_neg, ← div_eq_mul_inv, abs_le]; constructor
    · rw [neg_le_sub_iff_le_add, ← sub_le_iff_le_add, le_div_iff₀ p]; norm_num at h2 ⊢; linarith
    · rw [sub_le_iff_le_add, div_le_iff₀ p]; norm_num at h1 ⊢; linarith
example := globina_cevi.1 1 1 1 one_ne_zero
example := globina_cevi.2.2.2.2.2.1 1 1 Real.pi 0 (one_mul Real.pi)
/-! ## Pogoste napake in povzetek -/
/-- Dva robova z u = 0 dasta sin kL = 0, en izoliran konec pa cos kL = 0 (k > 0).
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#napaka-isti-k
besedilo: »**Isti $k_n$ za vsak rob.** Vrednosti $\frac{n\pi}{L}$ pripadajo robovoma $u = 0$ na obeh koncih. Pri enem izoliranem koncu so $\frac{(2n-1)\pi}{2L}$. Določi jih iz robnih pogojev naloge.« -/
theorem napaka_isti_k (L k : ℝ) (hL : 0 < L) (hk : 0 < k) : (Real.sin (k * L) = 0 ↔ ∃ n : ℕ, 1 ≤ n ∧ k = n * Real.pi / L) ∧ (Real.cos (k * L) = 0 ↔ ∃ n : ℕ, 1 ≤ n ∧ k = (2 * n - 1) * Real.pi / (2 * L)) ∧ ¬ (Real.sin (k * L) = 0 ∧ Real.cos (k * L) = 0) :=
  ⟨lastne_vrednosti L k hL hk, coskl hL hk, fun ⟨h1, h2⟩ => by have := Real.sin_sq_add_cos_sq (k * L); rw [h1, h2] at this; norm_num at this⟩
example := napaka_isti_k 1 1 one_pos one_pos
/-- Vsota N členov, od katerih je vsak na robu enak C₀ ≠ 0, ima na robu N·C₀, kar je C₀ le pri enem členu; ničelni robni pogoj pa se prenese na vsako vsoto.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#napaka-nehomogen-rob
besedilo: »**Separacija pri nehomogenem robu.** Pogoj $u(0, t) = C_0$ se ne prenese na posamezen $X$, ker bi vsota členov dala vsoto konstant. Najprej odštej stacionarno rešitev.« -/
theorem napaka_nehomogen_rob (C0 : ℝ) (hC : C0 ≠ 0) (u : ℕ → ℝ → ℝ → ℝ) (N : ℕ) : ((∀ n t, u n 0 t = C0) → ∀ t, ∑ n ∈ Finset.range N, u n 0 t = N * C0 ∧ (∑ n ∈ Finset.range N, u n 0 t = C0 ↔ N = 1)) ∧ ((∀ n t, u n 0 t = 0) → ∀ t, ∑ n ∈ Finset.range N, u n 0 t = 0) ∧ ∀ t, u 0 0 t = C0 ↔ u 0 0 t - C0 = 0 := by
  refine ⟨fun h t => ?_, fun h t => by simp [h], fun t => sub_eq_zero.symm⟩; simp only [h, Finset.sum_const, Finset.card_range, nsmul_eq_mul, true_and]; rw [mul_eq_right₀ hC]; exact_mod_cast Iff.rfl
example := (napaka_nehomogen_rob 1 one_ne_zero (fun _ _ _ => 1) 2).1 (fun _ _ => rfl) 0
/-- Pri isti začetni legi u(x, 0) = 0 obstajata dve različni rešitvi; lega in začetna hitrost skupaj pa rešitev določita.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#napaka-en-pogoj
besedilo: »**Valovna enačba z enim začetnim pogojem.** Je drugega reda po času, zato poleg lege potrebuje začetno hitrost. Spuščena struna ima $u_t(x, 0) = 0$; tudi to je podatek.« -/
theorem napaka_en_pogoj (c : ℝ) (hc : c ≠ 0) : (∃ u v : ℝ → ℝ → ℝ, (∀ x t, Val c u x t ∧ Val c v x t) ∧ (∀ x, u x 0 = v x 0) ∧ u ≠ v) ∧
    ∀ (u v : ℝ → ℝ → ℝ) (ψ : ℝ → ℝ), ContDiff ℝ 2 (fun z : ℝ × ℝ => u z.1 z.2) → ContDiff ℝ 2 (fun z : ℝ × ℝ => v z.1 z.2) → Continuous ψ → (∀ x t, Val c u x t ∧ Val c v x t) → (∀ x, u x 0 = v x 0) → (∀ x, HasDerivAt (fun s => u x s) (ψ x) 0 ∧ HasDerivAt (fun s => v x s) (ψ x) 0) → u = v := by
  refine ⟨⟨fun x t => Real.sin (1 * x) * Real.sin (c * 1 * t), fun _ _ => 0, fun x t => ⟨(mv c 1 x t).2, 0, 0, d2con _ _, d2con _ _, by ring⟩, fun x => by simp, fun h => ?_⟩, fun u v ψ hu hv hψ h h0 h1 => ?_⟩
  · have := congrFun (congrFun h (Real.pi / 2)) (Real.pi / 2 / c); rw [show c * 1 * (Real.pi / 2 / c) = Real.pi / 2 by field_simp, one_mul, Real.sin_pi_div_two] at this; norm_num at this
  · funext x t; rw [dalUn hc hψ hu (fun x t => (h x t).1) (φ := fun x => v x 0) h0 (fun x => (h1 x).1), dalUn hc hψ hv (fun x t => (h x t).2) (fun _ => rfl) (fun x => (h1 x).2)]
example := napaka_en_pogoj 1 one_ne_zero
/-- En člen b sin(πx/L) je enak profilu f natanko tedaj, ko je f(x) = f(L/2) sin(πx/L), čisti sinus; profil 60 sin(πx/L) + 20 sin(3πx/L) z enim členom ni opisan.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#napaka-en-clen
besedilo: »**»Začetni profil opiše že člen z $n = 1$.«** En člen vrste se z začetnim profilom ujema le, če je ta čisti sinus. Druge profile sestavi cela vrsta.« -/
theorem napaka_en_clen (L : ℝ) (hL : 0 < L) : (∀ f : ℝ → ℝ, (∃ b, ∀ x ∈ Icc 0 L, f x = b * Real.sin (Real.pi / L * x)) ↔ ∀ x ∈ Icc 0 L, f x = f (L / 2) * Real.sin (Real.pi / L * x)) ∧ ¬ ∃ b, ∀ x ∈ Icc 0 L, 60 * Real.sin (Real.pi / L * x) + 20 * Real.sin (3 * Real.pi / L * x) = b * Real.sin (Real.pi / L * x) := by
  (have s : Real.sin (Real.pi / L * (L / 2)) = 1 := by rw [show Real.pi / L * (L / 2) = Real.pi / 2 by field_simp, Real.sin_pi_div_two]); have m : L / 2 ∈ Icc 0 L := ⟨by linarith, by linarith⟩; refine ⟨fun f => ⟨fun ⟨b, h⟩ => ?_, fun h => ⟨_, h⟩⟩, fun ⟨b, h⟩ => ?_⟩
  · have := h _ m; rw [s, mul_one] at this; rwa [this]
  · have h1 := h _ m; have h2 := h (L / 6) ⟨by linarith, by linarith⟩; rw [s, show 3 * Real.pi / L * (L / 2) = Real.pi / 2 + Real.pi by field_simp; norm_num, Real.sin_add_pi, Real.sin_pi_div_two] at h1
    rw [show 3 * Real.pi / L * (L / 6) = Real.pi / 2 by field_simp; norm_num, show Real.pi / L * (L / 6) = Real.pi / 6 by field_simp, Real.sin_pi_div_two, Real.sin_pi_div_six] at h2; linarith
example := napaka_en_clen 1 one_pos
/-- Toplotna enačba z danima odvodoma: `Topl` pomeni prav u_t = a u_xx; tip je paraboličen, sinusni načini pojemajo.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#povzetek-toplotna
besedilo: »$$u_t = au_{xx}$$« -/
theorem povzetek_toplotna (a x t p q : ℝ) (u : ℝ → ℝ → ℝ) (ha : 0 < a) (h1 : HasDerivAt (fun s => u x s) p t) (h2 : D2 (fun y => u y t) x q) : (Topl a u x t ↔ p = a * q) ∧ Par a 0 0 ∧ ∀ k ≠ 0, Topl a (fun x t => Real.sin (k * x) * Real.exp (-(a * k ^ 2 * t))) x t ∧ Tendsto (fun s => Real.sin (k * x) * Real.exp (-(a * k ^ 2 * s))) atTop (𝓝 0) := by
  refine ⟨⟨fun ⟨p', q', e1, e2, e⟩ => by rwa [h1.unique e1, d2un h2 e2], fun h => ⟨p, q, h1, h2, h⟩⟩, parabolicna.2 a ha.ne', fun k hk => ⟨(mt a k x t).1, ?_⟩⟩; have : Tendsto (fun s => a * k ^ 2 * s) atTop atTop := tendsto_id.const_mul_atTop (by positivity); simpa using (Real.tendsto_exp_neg_atTop_nhds_zero.comp this).const_mul (Real.sin (k * x))
example := povzetek_toplotna 1 0 0 0 2 (fun x _ => x ^ 2) one_pos (hasDerivAt_const _ _) ((kv2 0).2)
/-- Valovna enačba z danima odvodoma: `Val` pomeni prav u_tt = c² u_xx; tip je hiperboličen, profila G(x + ct) in G(x − ct) potujeta s c.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#povzetek-valovna
besedilo: »$$u_{tt} = c^2u_{xx}$$« -/
theorem povzetek_valovna (c x t p q : ℝ) (u : ℝ → ℝ → ℝ) (hc : 0 < c) (h1 : D2 (fun s => u x s) t p) (h2 : D2 (fun y => u y t) x q) : (Val c u x t ↔ p = c ^ 2 * q) ∧ Hip (c ^ 2) 0 (-1) ∧ ∀ G : ℝ → ℝ, ContDiff ℝ 2 G → Val c (fun x t => G (x + c * t)) x t ∧ Val c (fun x t => G (x - c * t)) x t := by
  refine ⟨⟨fun ⟨p', q', e1, e2, e⟩ => by rwa [d2un h1 e1, d2un h2 e2], fun h => ⟨p, q, h1, h2, h⟩⟩, hiperbolicna.2 c hc.ne', fun G hG => ?_⟩; (obtain ⟨g1, g2, a, b, -⟩ := cd2 hG; have z := fun y : ℝ => hasDerivAt_const y (0 : ℝ)); constructor
  · simpa using (valGF a b z z c x t).1
  · simpa using (valGF z z a b c x t).1
example := povzetek_valovna 1 0 0 0 0 (fun _ _ => 0) one_pos (d2con _ _) (d2con _ _)
/-- Laplaceova enačba z danima odvodoma in njen tip.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#povzetek-laplaceova
besedilo: »**Laplaceova enačba** je eliptična in opiše ravnovesje: $u_{xx} + u_{yy} = 0$.« -/
theorem povzetek_laplaceova (x y p q : ℝ) (u : ℝ → ℝ → ℝ) (h1 : D2 (fun s => u s y) x p) (h2 : D2 (fun s => u x s) y q) : (Lap u x y ↔ p + q = 0) ∧ Eli 1 0 1 ∧ ∀ a : ℝ, a ≠ 0 → (0 = a * (p + q) ↔ p + q = 0) :=
  ⟨⟨fun ⟨p', q', e1, e2, e⟩ => by rwa [d2un h1 e1, d2un h2 e2], fun h => ⟨p, q, h1, h2, h⟩⟩, elipticna.2, fun a ha => by rw [eq_comm, mul_eq_zero, or_iff_right ha]⟩
example := povzetek_laplaceova 0 0 2 (-1 * 2) (fun x y => x ^ 2 + -1 * y ^ 2) (by simpa using (kv2 0).2) (by simpa using d2mul (-1) (kv2 0).2)
/-- Povzetek separacije: robova določita kₙ, začetni profil (absolutno konvergentna sinusna vrsta) pa koeficiente.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#povzetek-separacija
besedilo: »**Separacija:** $u = XT$, robova določita $k_n$, začetni pogoj koeficiente. Pri $u(0,t) = u(L,t) = 0$:« -/
theorem povzetek_separacija (b : ℕ → ℝ) (f : ℝ → ℝ) (L k : ℝ) (hL : 0 < L) (hk : 0 < k) (hb : Summable fun n => |b n|) (hf : ∀ x ∈ Icc 0 L, f x = ∑' n : ℕ, b n * Real.sin (((n + 1 : ℕ) : ℝ) * Real.pi / L * x)) : (Real.sin (k * 0) = 0 ∧ Real.sin (k * L) = 0 ↔ ∃ n : ℕ, 1 ≤ n ∧ k = n * Real.pi / L) ∧
    ∀ m : ℕ, b m = 2 / L * ∫ x in (0 : ℝ)..L, f x * Real.sin (((m + 1 : ℕ) : ℝ) * Real.pi / L * x) :=
  ⟨by rw [mul_zero, Real.sin_zero, ← lastne_vrednosti L k hL hk]; simp, koeficienti b f L hL hb hf⟩
example := povzetek_separacija (fun _ => 0) (fun _ => 0) 1 1 one_pos one_pos (by simp) (fun x _ => by simp)
/-! ## Naloga 1: presek nosilca -/
/-- Zamik u = 20 + w ohrani Laplaceovo enačbo, robne vrednosti 20 in 60 postanejo 0 in 40.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#nosilec-zamik
besedilo: »(a) Vpeljemo $u = 20 + w$. Tedaj je $w_{xx} + w_{yy} = 0$, na treh stranicah $w = 0$, zgoraj $w = 40$.« -/
theorem nosilec_zamik (u : ℝ → ℝ → ℝ) (x y : ℝ) : (Lap u x y ↔ Lap (fun x y => u x y - 20) x y) ∧ (u x y = 20 ↔ u x y - 20 = 0) ∧ (u x y = 60 ↔ u x y - 20 = 40) ∧ u x y = 20 + (u x y - 20) := by
  (have k : ∀ (v : ℝ → ℝ → ℝ) (c : ℝ), Lap v x y → Lap (fun x y => v x y + c) x y := fun v c ⟨p, q, h1, h2, h⟩ => ⟨p, q, by simpa using d2add h1 (d2con c x), by simpa using d2add h2 (d2con c y), h⟩); refine ⟨⟨fun h => by simpa [sub_eq_add_neg] using k u (-20) h, fun h => by simpa using k _ 20 h⟩, ?_, ?_, by ring⟩ <;> constructor <;> intro h <;> linarith
/-- pomozno -/ theorem lapm (k : ℝ) (x y : ℝ) : D2 (fun x => Real.sin (k * x)) x (-k ^ 2 * Real.sin (k * x)) ∧ D2 (fun y => Real.sinh (k * y)) y (k ^ 2 * Real.sinh (k * y)) :=
  ⟨d2 (v := fun y => k * Real.cos (k * y)) (w := fun y => -k ^ 2 * Real.sin (k * y)) (fun y => by odv) (fun y => by odv) x, d2 (v := fun y => k * Real.cosh (k * y)) (w := fun y => k ^ 2 * Real.sinh (k * y)) (fun y => by odv) (fun y => by odv) y⟩
/-- pomozno -/ theorem lapc {X Y : ℝ → ℝ} {x y p q : ℝ} (h1 : D2 X x p) (h2 : D2 Y y q) : Lap (fun x y => X x * Y y) x y ↔ p * Y y + X x * q = 0 := by (have a : D2 (fun s => X s * Y y) x (p * Y y) := by simpa [mul_comm] using d2mul (Y y) h1); have b := d2mul (X x) h2; exact ⟨fun ⟨p', q', e1, e2, e⟩ => by rwa [d2un a e1, d2un b e2], fun h => ⟨_, _, a, b, h⟩⟩
/-- Separacija Laplaceove enačbe: X″/X = −Y″/Y; sin kx in sinh ky dasta rešitev, robova določita k, spodnji rob pa sinh.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#nosilec-separacija
besedilo: »Nastavek $w = X(x)Y(y)$ da $X'' = -k^2X$ in $Y'' = k^2Y$. Robova $x = 0$ in $x = L$ določita $k_n = \frac{n\pi}{L}$ in $X = \sin k_nx$, spodnji rob pa $Y = \sinh k_ny$.« -/
theorem nosilec_separacija : (∀ (X Y : ℝ → ℝ) (x y p q : ℝ), X x ≠ 0 → Y y ≠ 0 → D2 X x p → D2 Y y q → (Lap (fun x y => X x * Y y) x y ↔ p / X x = -(q / Y y))) ∧ (∀ k x y : ℝ, D2 (fun x => Real.sin (k * x)) x (-k ^ 2 * Real.sin (k * x)) ∧ D2 (fun y => Real.sinh (k * y)) y (k ^ 2 * Real.sinh (k * y)) ∧ Lap (fun x y => Real.sin (k * x) * Real.sinh (k * y)) x y) ∧
    (∀ k L : ℝ, 0 < L → 0 < k → (Real.sin (k * L) = 0 ↔ ∃ n : ℕ, 1 ≤ n ∧ k = n * Real.pi / L)) ∧ ∀ k A B : ℝ, A * Real.cosh (k * 0) + B * Real.sinh (k * 0) = 0 ↔ A = 0 := by
  refine ⟨fun X Y x y p q hX hY h1 h2 => ?_, fun k x y => ⟨(lapm k x y).1, (lapm k x y).2, (lapc (lapm k x y).1 (lapm k x y).2).mpr (by ring)⟩, fun k L hL hk => lastne_vrednosti L k hL hk, fun k A B => by simp⟩; rw [lapc h1 h2, ← neg_div, div_eq_div_iff hX hY]; constructor <;> intro h <;> linarith
example := nosilec_separacija.1 (fun _ => 1) (fun _ => 1) 0 0 0 0 one_ne_zero one_ne_zero (d2con _ _) (d2con _ _)
example := nosilec_separacija.2.2.1 1 1 one_pos one_pos
/-- Sinusni koeficienti konstante 40.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#nosilec-koeficienti
besedilo: »Zgornji pogoj je $40 = \sum_nB_n\sinh(k_nH)\sin k_nx$. Sinusna vrsta konstante $40$ ima koeficiente $\frac{160}{n\pi}$ pri lihih $n$ in $0$ pri sodih, zato je« -/
theorem nosilec_koeficienti (L : ℝ) (hL : 0 < L) (n : ℕ) (hn : 1 ≤ n) : 2 / L * ∫ x in (0 : ℝ)..L, 40 * Real.sin ((n : ℝ) * Real.pi / L * x) = if Odd n then 160 / (n * Real.pi) else 0 := by
  have p := Real.pi_pos; have n0 : (0 : ℝ) < n := by exact_mod_cast hn
  have := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := 0) (b := L) (f := fun x => -(40 * L / (n * Real.pi)) * Real.cos ((n : ℝ) * Real.pi / L * x)) (f' := fun x => 40 * Real.sin ((n : ℝ) * Real.pi / L * x)) (fun x _ => (((hasDerivAt_id' x).const_mul ((n : ℝ) * Real.pi / L)).cos.const_mul (-(40 * L / (n * Real.pi)))).congr_deriv (by field_simp)) ((by fun_prop : Continuous fun x => 40 * Real.sin ((n : ℝ) * Real.pi / L * x)).intervalIntegrable _ _)
  rw [this, div_mul_cancel₀ _ hL.ne', Real.cos_nat_mul_pi, mul_zero, Real.cos_zero]
  split_ifs with h
  · rw [h.neg_one_pow]; field_simp; norm_num
  · rw [(Nat.not_odd_iff_even.mp h).neg_one_pow]; ring
example := nosilec_koeficienti 1 one_pos 1 le_rfl
/-- pomozno -/ theorem sume {α β δ : ℝ} (hα : 0 < α) (hδ : 0 < δ) : Summable fun n : ℕ => (1 + (α * n + β) ^ 2) * Real.exp (-((α * n + β) * δ)) := by
  (have r : 0 < α * δ := by positivity); (have s := fun j => Real.summable_pow_mul_exp_neg_nat_mul j r); (refine ((((s 0).mul_left (1 + β ^ 2)).add ((s 1).mul_left (2 * α * β))).add ((s 2).mul_left (α ^ 2))).mul_left (Real.exp (-(β * δ))) |>.congr fun n => ?_); rw [show -((α * n + β) * δ) = -(β * δ) + -(α * δ) * n by ring, Real.exp_add]; ring
/-- pomozno -/ theorem mej {b B κ K A Q τ : ℝ} (h1 : |b| ≤ B) (h2 : |κ| ≤ K) (h3 : |A| ≤ Q) (h4 : |τ| ≤ 1) : ‖b * (κ * (A * τ))‖ ≤ B * (K * Q) := by
  (rw [Real.norm_eq_abs, abs_mul, abs_mul, abs_mul]; have a := (abs_nonneg b).trans h1; have c := (abs_nonneg κ).trans h2; have d := (abs_nonneg A).trans h3; have : |A| * |τ| ≤ Q := by nlinarith [abs_nonneg A, abs_nonneg τ]); gcongr
/-- Vrsta načinov sin kₙx · sinh kₙy / sinh kₙH reši Laplaceovo enačbo za 0 < y < H.
pomozno -/
theorem lapS {b k : ℕ → ℝ} {B k1 H : ℝ} (hB : ∀ n, |b n| ≤ B) (hk1 : 0 < k1) (hk : ∀ n, k1 ≤ k n) (hs : ∀ δ > 0, Summable fun n => (1 + k n ^ 2) * Real.exp (-(k n * δ))) (x : ℝ) {y : ℝ} (hy : 0 < y) (hyH : y < H) :
    Lap (fun x y => ∑' n, b n * (Real.sinh (k n * y) * (Real.sinh (k n * H))⁻¹ * Real.sin (k n * x))) x y := by
  have H0 : 0 < H := hy.trans hyH; set y1 := (y + H) / 2 with hy1; (have yy : y < y1 := by linarith); (have yH : y1 < H := by linarith); set C := 2 / (1 - Real.exp (-(2 * (k1 * H)))) with hC; have e1 : Real.exp (-(2 * (k1 * H))) < 1 := by rw [← Real.exp_zero]; exact Real.exp_lt_exp.mpr (by have := mul_pos hk1 H0; linarith)
  have C0 : 0 < C := div_pos two_pos (by linarith)
  have Q : ∀ n, ∀ s ∈ Ioo 0 y1, |Real.cosh (k n * s) * (Real.sinh (k n * H))⁻¹| ≤ C * Real.exp (-(k n * (H - y1))) := fun n s hs => by
    have kn : 0 < k n := hk1.trans_le (hk n); have sH : 0 < Real.sinh (k n * H) := Real.sinh_pos_iff.mpr (by positivity)
    rw [abs_of_pos (mul_pos (Real.cosh_pos _) (inv_pos.mpr sH)), ← div_eq_mul_inv, div_le_iff₀ sH]; have a : Real.cosh (k n * s) ≤ Real.exp (k n * y1) := by
      (have : Real.cosh (k n * s) ≤ Real.exp (k n * s) := by rw [Real.cosh_eq]; have := Real.exp_le_exp.mpr (by have := mul_pos kn hs.1; linarith : -(k n * s) ≤ k n * s); linarith); exact this.trans (Real.exp_le_exp.mpr (by have := hs.2; gcongr))
    refine a.trans ?_; have c : Real.exp (-(2 * (k n * H))) ≤ Real.exp (-(2 * (k1 * H))) := Real.exp_le_exp.mpr (by have := mul_le_mul_of_nonneg_right (hk n) H0.le; linarith); have d : Real.sinh (k n * H) = Real.exp (k n * H) * (1 - Real.exp (-(2 * (k n * H)))) / 2 := by rw [Real.sinh_eq, mul_sub, ← Real.exp_add, mul_one]; congr 3; ring
    have e : Real.exp (k n * y1) = Real.exp (-(k n * (H - y1))) * Real.exp (k n * H) := by rw [← Real.exp_add]; congr 1; ring
    (rw [d, e, mul_comm C, mul_assoc]; refine mul_le_mul_of_nonneg_left ?_ (Real.exp_pos _).le; have : 1 ≤ C * ((1 - Real.exp (-(2 * (k n * H)))) / 2) := by rw [hC, div_mul_div_comm, mul_comm 2, mul_div_mul_right _ _ two_ne_zero, one_le_div (by linarith)]; linarith); have := mul_le_mul_of_nonneg_left this (Real.exp_pos (k n * H)).le; linarith
  have P : ∀ n, ∀ s ∈ Ioo 0 y1, |Real.sinh (k n * s) * (Real.sinh (k n * H))⁻¹| ≤ C * Real.exp (-(k n * (H - y1))) := fun n s hs => by
    refine le_trans ?_ (Q n s hs); rw [abs_mul, abs_mul]; refine mul_le_mul_of_nonneg_right ?_ (abs_nonneg _); rw [abs_of_pos (Real.cosh_pos (k n * s)), abs_le]; have := Real.sinh_lt_cosh (k n * s); have := Real.exp_pos (k n * s); rw [← Real.cosh_add_sinh] at this; constructor <;> linarith
  (have S : Summable fun n => B * ((1 + k n ^ 2) * (C * Real.exp (-(k n * (H - y1))))) := (((hs (H - y1) (by linarith)).mul_left C).mul_left B).congr fun n => by ring); have kk : ∀ n, |k n| ≤ 1 + k n ^ 2 := fun n => by rw [← sq_abs]; nlinarith [sq_nonneg (|k n| - 1), abs_nonneg (k n)]
  (have k2 : ∀ n, |k n ^ 2| ≤ 1 + k n ^ 2 := fun n => by rw [abs_of_nonneg (sq_nonneg _)]; linarith); (have k0 : ∀ n, |(1 : ℝ)| ≤ 1 + k n ^ 2 := fun n => by rw [abs_one]; nlinarith [sq_nonneg (k n)]); have k3 : ∀ n, |-k n ^ 2| ≤ 1 + k n ^ 2 := fun n => by rw [abs_neg]; exact k2 n
  have my : y ∈ Ioo 0 y1 := ⟨hy, yy⟩; have s0 : ∀ x, ∀ s ∈ Ioo 0 y1, Summable fun n => b n * (Real.sinh (k n * s) * (Real.sinh (k n * H))⁻¹ * Real.sin (k n * x)) := fun x s h => S.of_norm_bounded fun n => by have := mej (hB n) (k0 n) (P n s h) (Real.abs_sin_le_one (k n * x)); rwa [one_mul] at this
  have c1 : ∀ x, HasDerivAt (fun x => ∑' n, b n * (Real.sinh (k n * y) * (Real.sinh (k n * H))⁻¹ * Real.sin (k n * x))) (∑' n, b n * (k n * (Real.sinh (k n * y) * (Real.sinh (k n * H))⁻¹ * Real.cos (k n * x)))) x := fun x =>
    hasDerivAt_tsum_of_isPreconnected S isOpen_univ isPreconnected_univ (g := fun n x => b n * (Real.sinh (k n * y) * (Real.sinh (k n * H))⁻¹ * Real.sin (k n * x))) (g' := fun n x => b n * (k n * (Real.sinh (k n * y) * (Real.sinh (k n * H))⁻¹ * Real.cos (k n * x)))) (fun n x _ => by odv) (fun n x _ => mej (hB n) (kk n) (P n y my) (Real.abs_cos_le_one _)) (mem_univ 0) (s0 0 y my) (mem_univ x)
  have c2 : HasDerivAt (fun x => ∑' n, b n * (k n * (Real.sinh (k n * y) * (Real.sinh (k n * H))⁻¹ * Real.cos (k n * x)))) (∑' n, b n * (-k n ^ 2 * (Real.sinh (k n * y) * (Real.sinh (k n * H))⁻¹ * Real.sin (k n * x)))) x :=
    hasDerivAt_tsum_of_isPreconnected S isOpen_univ isPreconnected_univ (g := fun n x => b n * (k n * (Real.sinh (k n * y) * (Real.sinh (k n * H))⁻¹ * Real.cos (k n * x)))) (g' := fun n x => b n * (-k n ^ 2 * (Real.sinh (k n * y) * (Real.sinh (k n * H))⁻¹ * Real.sin (k n * x)))) (fun n x _ => by odv) (fun n x _ => mej (hB n) (k3 n) (P n y my) (Real.abs_sin_le_one _)) (mem_univ 0) (S.of_norm_bounded fun n => mej (hB n) (kk n) (P n y my) (Real.abs_cos_le_one _)) (mem_univ x)
  have d1 : ∀ s ∈ Ioo 0 y1, HasDerivAt (fun s => ∑' n, b n * (Real.sinh (k n * s) * (Real.sinh (k n * H))⁻¹ * Real.sin (k n * x))) (∑' n, b n * (k n * (Real.cosh (k n * s) * (Real.sinh (k n * H))⁻¹ * Real.sin (k n * x)))) s := fun s hs =>
    hasDerivAt_tsum_of_isPreconnected S isOpen_Ioo isPreconnected_Ioo (g := fun n s => b n * (Real.sinh (k n * s) * (Real.sinh (k n * H))⁻¹ * Real.sin (k n * x))) (g' := fun n s => b n * (k n * (Real.cosh (k n * s) * (Real.sinh (k n * H))⁻¹ * Real.sin (k n * x)))) (fun n s _ => by odv) (fun n s h => mej (hB n) (kk n) (Q n s h) (Real.abs_sin_le_one _)) my (s0 x y my) hs
  have d3 : HasDerivAt (fun s => ∑' n, b n * (k n * (Real.cosh (k n * s) * (Real.sinh (k n * H))⁻¹ * Real.sin (k n * x)))) (∑' n, b n * (k n ^ 2 * (Real.sinh (k n * y) * (Real.sinh (k n * H))⁻¹ * Real.sin (k n * x)))) y :=
    hasDerivAt_tsum_of_isPreconnected S isOpen_Ioo isPreconnected_Ioo (g := fun n s => b n * (k n * (Real.cosh (k n * s) * (Real.sinh (k n * H))⁻¹ * Real.sin (k n * x)))) (g' := fun n s => b n * (k n ^ 2 * (Real.sinh (k n * s) * (Real.sinh (k n * H))⁻¹ * Real.sin (k n * x)))) (fun n s _ => by odv) (fun n s h => mej (hB n) (k2 n) (P n s h) (Real.abs_sin_le_one _)) my (S.of_norm_bounded fun n => mej (hB n) (kk n) (Q n y my) (Real.abs_sin_le_one _)) my
  refine ⟨_, _, ⟨_, .of_forall c1, c2⟩, ⟨_, by filter_upwards [Ioo_mem_nhds my.1 my.2] with s hs using d1 s hs, d3⟩, ?_⟩
  rw [show (fun n => b n * (-k n ^ 2 * (Real.sinh (k n * y) * (Real.sinh (k n * H))⁻¹ * Real.sin (k n * x)))) = fun n => -(b n * (k n ^ 2 * (Real.sinh (k n * y) * (Real.sinh (k n * H))⁻¹ * Real.sin (k n * x)))) from funext fun n => by ring, tsum_neg]; ring
/-- Liha valovna števila (člen n v Leanu je lihi indeks 2n + 1 lekcije). -/
noncomputable def kl (L : ℝ) (n : ℕ) : ℝ := (2 * n + 1) * Real.pi / L
/-- Vrsta za w = u − 20 v pravokotnem preseku. -/
noncomputable def wn (L H x y : ℝ) : ℝ := ∑' n : ℕ, 160 / ((2 * n + 1) * Real.pi) * (Real.sinh (kl L n * y) * (Real.sinh (kl L n * H))⁻¹ * Real.sin (kl L n * x))
/-- Vsota vrste je v notranjosti harmonična in na treh stranicah nič; člen ima pri y = H koeficient 160/(nπ). (Da je vsota na zgornji stranici 40, ni dokazano.)
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#nosilec-vrsta
besedilo: »$$w = \sum_{n\ \text{lih}}\frac{160}{n\pi}\,\frac{\sinh k_ny}{\sinh k_nH}\,\sin k_nx$$« -/
theorem nosilec_vrsta (L H : ℝ) (hL : 0 < L) (hH : 0 < H) : (∀ x y, 0 < y → y < H → Lap (wn L H) x y) ∧ (∀ y, wn L H 0 y = 0 ∧ wn L H L y = 0) ∧ (∀ x, wn L H x 0 = 0) ∧ ∀ (n : ℕ) (x : ℝ), 160 / ((2 * n + 1) * Real.pi) * (Real.sinh (kl L n * H) * (Real.sinh (kl L n * H))⁻¹ * Real.sin (kl L n * x)) = 160 / ((2 * n + 1) * Real.pi) * Real.sin (kl L n * x) := by
  (have p := Real.pi_pos; have k1 : ∀ n, Real.pi / L ≤ kl L n := fun n => by rw [kl]; gcongr; nlinarith [Nat.cast_nonneg (α := ℝ) n]); refine ⟨fun x y h0 h1 => lapS (B := 160 / Real.pi) (fun n => ?_) (by positivity : 0 < Real.pi / L) k1 (fun δ hδ => ?_) x h0 h1, fun y => ⟨by simp [wn], ?_⟩, fun x => by simp [wn], fun n x => ?_⟩
  · rw [abs_of_pos (by positivity)]; gcongr; nlinarith [Nat.cast_nonneg (α := ℝ) n]
  · (have e : ∀ n : ℕ, kl L n = 2 * Real.pi / L * n + Real.pi / L := fun n => by rw [kl]; ring); simp only [e]; exact sume (by positivity) hδ
  · (have : ∀ n : ℕ, Real.sin (kl L n * L) = 0 := fun n => by have := sk hL.ne' (2 * n + 1); push_cast at this; exact this); simp [wn, this]
  · have : 0 < Real.sinh (kl L n * H) := Real.sinh_pos_iff.mpr (mul_pos ((by positivity : 0 < Real.pi / L).trans_le (k1 n)) hH); rw [mul_inv_cancel₀ this.ne', one_mul]
example := nosilec_vrsta 2 1 two_pos one_pos
/-- pomozno -/ theorem sih {s : ℝ} (hs : 0 < s) : Real.sinh s * (Real.sinh (2 * s))⁻¹ = 1 / (2 * Real.cosh s) := by have := Real.sinh_pos_iff.mpr hs; have := Real.cosh_pos s; rw [Real.sinh_two_mul]; field_simp
/-- Kvocient v središču, k H/2 = nπ/4 pri H = L/2.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#nosilec-kvocient
besedilo: »(b) V središču je $y = \frac H2$. Ker je $\sinh2s = 2\sinh s\cosh s$, je kvocient enak $\frac{1}{2\cosh(k_nH/2)}$ s $k_nH/2 = \frac{n\pi}{4}$.« -/
theorem nosilec_kvocient (L H k : ℝ) (n : ℕ) (hL : 0 < L) (hH : H = L / 2) (hk : 0 < k) (h : k = n * Real.pi / L) : Real.sinh (2 * (k * H / 2)) = 2 * Real.sinh (k * H / 2) * Real.cosh (k * H / 2) ∧ Real.sinh (k * (H / 2)) / Real.sinh (k * H) = 1 / (2 * Real.cosh (k * H / 2)) ∧ k * H / 2 = n * Real.pi / 4 := by
  refine ⟨Real.sinh_two_mul _, ?_, by rw [h, hH]; field_simp; norm_num⟩; have := sih (s := k * H / 2) (by rw [hH]; positivity); rw [show k * (H / 2) = k * H / 2 by ring, div_eq_mul_inv, ← this, show 2 * (k * H / 2) = k * H by ring]
example := nosilec_kvocient Real.pi (Real.pi / 2) 1 1 Real.pi_pos rfl one_pos (by have := Real.pi_ne_zero; field_simp; norm_num)
/-- Člen vrste v središču preseka. -/
noncomputable def cl (n : ℕ) : ℝ := 160 / ((2 * n + 1) * Real.pi) * (1 / (2 * Real.cosh ((2 * n + 1) * Real.pi / 4)) * Real.sin ((2 * n + 1) * Real.pi / 2))
/-- pomozno -/ theorem cle (n : ℕ) : cl n = (-1) ^ n * (160 / ((2 * n + 1) * Real.pi * (Real.exp (Real.pi / 4) ^ (2 * n + 1) + (Real.exp (Real.pi / 4))⁻¹ ^ (2 * n + 1)))) := by
  have p := Real.pi_pos; have q := Real.exp_pos (Real.pi / 4); rw [cl, show (2 * (n : ℝ) + 1) * Real.pi / 2 = n * Real.pi + Real.pi / 2 by ring, Real.sin_add_pi_div_two, Real.cos_nat_mul_pi, Real.cosh_eq, ← Real.exp_neg, ← Real.exp_nat_mul, ← Real.exp_nat_mul,
    show ((2 * n + 1 : ℕ) : ℝ) * (Real.pi / 4) = (2 * n + 1) * Real.pi / 4 by push_cast; ring, show ((2 * n + 1 : ℕ) : ℝ) * -(Real.pi / 4) = -((2 * n + 1) * Real.pi / 4) by push_cast; ring]
  field_simp
/-- pomozno -/ theorem meja {D lo hi v e : ℝ} (h0 : 0 < lo) (h1 : lo ≤ D) (h2 : D ≤ hi) (h3 : 160 / lo ≤ v + e) (h4 : v - e ≤ 160 / hi) : |160 / D - v| ≤ e := by (have a : 160 / D ≤ 160 / lo := by gcongr); (have b : 160 / hi ≤ 160 / D := by have := h0.trans_le h1; gcongr); rw [abs_le]; constructor <;> linarith
/-- pomozno -/ theorem ee : 2.193275 ≤ Real.exp (Real.pi / 4) ∧ Real.exp (Real.pi / 4) ≤ 2.193282 ∧ 0.455937 ≤ (Real.exp (Real.pi / 4))⁻¹ ∧ (Real.exp (Real.pi / 4))⁻¹ ≤ 0.45594 := by
  have p1 := Real.pi_gt_d6; have p2 := Real.pi_lt_d6; have a : 2.193275 ≤ Real.exp (Real.pi / 4) := (le_trans (by norm_num) (ex (x := 0.785398) (by norm_num) (by norm_num)).1).trans (Real.exp_le_exp.mpr (by linarith))
  have b : Real.exp (Real.pi / 4) ≤ 2.193282 := (Real.exp_le_exp.mpr (by linarith : _ ≤ (0.78539825 : ℝ))).trans ((ex (by norm_num) (by norm_num)).2.trans (by norm_num)); have p := Real.exp_pos (Real.pi / 4); exact ⟨a, b, by rw [le_inv_comm₀ (by norm_num) p]; exact b.trans (by norm_num), by rw [inv_le_comm₀ p (by norm_num)]; exact le_trans (by norm_num) a⟩
/-- Členi, vsota in temperatura v središču; vrednost cele vrste se od 37,8 razlikuje za največ 0,05.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#nosilec-sredisce
besedilo: »Členi za $n = 1, 3, 5, 7$ so $19{,}224$; $-1{,}595$; $0{,}201$; $-0{,}030$. Vsota je $17{,}80$, naslednji člen je pod $0{,}01$. Središče ima $37{,}8\,^\circ\mathrm{C}$.« -/
theorem nosilec_sredisce : (∀ L : ℝ, 0 < L → 20 + wn L (L / 2) (L / 2) (L / 2 / 2) = 20 + ∑' n, cl n) ∧ (|cl 0 - 19.224| ≤ 0.0005 ∧ |cl 1 - -1.595| ≤ 0.0005 ∧ |cl 2 - 0.201| ≤ 0.0005 ∧ |cl 3 - -0.030| ≤ 0.0005) ∧ |cl 0 + cl 1 + cl 2 + cl 3 - 17.80| ≤ 0.005 ∧ |cl 4| < 0.01 ∧ |20 + ∑' n, cl n - 37.8| ≤ 0.05 := by
  have p1 := Real.pi_gt_d6; have p2 := Real.pi_lt_d6; have p := Real.pi_pos; obtain ⟨a1, a2, b1, b2⟩ := ee; have c := fun n => cle n
  have t : ∀ n : ℕ, |cl n| ≤ 160 / ((2 * n + 1) * Real.pi) * 0.45594 ^ (2 * n + 1) := fun n => by
    have E := Real.exp_pos (Real.pi / 4); rw [c, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul, abs_of_pos (by positivity), ← div_div, div_eq_mul_inv]; gcongr; refine le_trans ?_ (pow_le_pow_left₀ (by positivity) b2 _); rw [inv_pow]; gcongr; exact le_add_of_nonneg_right (by positivity)
  generalize Real.exp (Real.pi / 4) = E at *
  generalize hF : E⁻¹ = F at *
  have sb : ∀ n : ℕ, (2 * n + 1) * 3.141592 * (2.193275 ^ (2 * n + 1) + 0.455937 ^ (2 * n + 1)) ≤ (2 * n + 1) * Real.pi * (E ^ (2 * n + 1) + F ^ (2 * n + 1)) ∧ (2 * n + 1) * Real.pi * (E ^ (2 * n + 1) + F ^ (2 * n + 1)) ≤ (2 * n + 1) * 3.141593 * (2.193282 ^ (2 * n + 1) + 0.45594 ^ (2 * n + 1)) := fun n => by
    have F0 : 0 ≤ F := le_trans (by norm_num) b1; have E0 : 0 ≤ E := le_trans (by norm_num) a1; constructor <;> gcongr
  (have u0 : |cl 0 - 19.2243| ≤ 0.0002 := by rw [c, pow_zero, one_mul]; exact meja (by positivity) (sb 0).1 (sb 0).2 (by norm_num) (by norm_num)); have u1 : |-cl 1 - 1.5947| ≤ 0.0001 := by rw [c, pow_one, neg_one_mul, neg_neg]; exact meja (by positivity) (sb 1).1 (sb 1).2 (by norm_num) (by norm_num)
  (have u2 : |cl 2 - 0.2006| ≤ 0.0001 := by rw [c, show (-1 : ℝ) ^ 2 = 1 by norm_num, one_mul]; exact meja (by positivity) (sb 2).1 (sb 2).2 (by norm_num) (by norm_num)); have u3 : |-cl 3 - 0.0298| ≤ 0.0001 := by rw [c, show (-1 : ℝ) ^ 3 = -1 by norm_num, neg_one_mul, neg_neg]; exact meja (by positivity) (sb 3).1 (sb 3).2 (by norm_num) (by norm_num)
  have t' : ∀ j : ℕ, |cl (j + 4)| ≤ 0.005 * 0.21 ^ j := fun j => by
    refine (t _).trans ?_; (have : (0.45594 : ℝ) ^ (2 * (j + 4) + 1) ≤ 0.45594 ^ 9 * 0.21 ^ j := by rw [show 2 * (j + 4) + 1 = 9 + 2 * j by ring, pow_add, pow_mul (0.45594 : ℝ) 2]; gcongr; norm_num); have h2 : 160 / ((2 * ((j + 4 : ℕ) : ℝ) + 1) * Real.pi) ≤ 160 / (9 * 3.141592) := by gcongr; push_cast; linarith [Nat.cast_nonneg (α := ℝ) j]
    refine (mul_le_mul h2 this (by positivity) (by positivity)).trans ?_; rw [← mul_assoc]; gcongr; norm_num
  have g : HasSum (fun j : ℕ => 0.005 * (0.21 : ℝ) ^ j) (0.005 * (1 - 0.21)⁻¹) := (hasSum_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _; (have s4 : Summable fun j => cl (j + 4) := g.summable.of_norm_bounded t'); have s : Summable cl := (summable_nat_add_iff 4).mp s4; have tl := tsum_of_norm_bounded (f := fun j => cl (j + 4)) g t'
  have sp := s.sum_add_tsum_nat_add 4; simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add] at sp; rw [Real.norm_eq_abs] at tl; rw [abs_le] at u0 u1 u2 u3 tl; norm_num at tl; refine ⟨fun L hL => ?_, ⟨?_, ?_, ?_, ?_⟩, ?_, ?_, ?_⟩
  · (rw [wn]; congr 1; refine tsum_congr fun n => ?_); rw [cl, show kl L n * (L / 2 / 2) = (2 * n + 1) * Real.pi / 4 by rw [kl]; field_simp; norm_num, show kl L n * (L / 2) = 2 * ((2 * n + 1) * Real.pi / 4) by rw [kl]; field_simp; norm_num, sih (by positivity), show 2 * ((2 * (n : ℝ) + 1) * Real.pi / 4) = (2 * n + 1) * Real.pi / 2 by ring]
  · rw [abs_le]; constructor <;> linarith
  · rw [abs_le]; constructor <;> linarith
  · rw [abs_le]; constructor <;> linarith
  · rw [abs_le]; constructor <;> linarith
  · rw [abs_le]; constructor <;> linarith
  · have := t' 0; norm_num at this; linarith
  · rw [← sp, abs_le]; constructor <;> linarith
example := nosilec_sredisce.1 1 one_pos
/-- pomozno -/ theorem d2ref {f : ℝ → ℝ} {L y q : ℝ} (h : D2 f (L - y) q) : D2 (fun s => f (L - s)) y q := by
  obtain ⟨v, v1, v2⟩ := h; have t : Tendsto (fun s => L - s) (𝓝 y) (𝓝 (L - y)) := Continuous.tendsto' (by fun_prop) _ _ rfl; have g : ∀ s, HasDerivAt (fun s => L - s) (-1) s := fun s => by odv
  exact ⟨fun s => -v (L - s), by filter_upwards [t.eventually v1] with s hs using (hs.comp s (g s)).congr_deriv (by ring), ((v2.comp y (g y)).fun_neg).congr_deriv (by ring)⟩
/-- Kvadrat [0, L]²: w je harmonična v notranjosti (ena stranica vroča), druge tri naloge so njeni zasuki. Predpostavka: vsota štirih je na zaprtem kvadratu zvezna in na vsem robu 40 (v vogalih, kjer imajo posamezne rešitve skok, ji damo vrednost 40). Potem je v središču w = 10, temperatura pa 30.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#nosilec-kvadrat
besedilo: »(c) Pri kvadratu seštejmo štiri naloge, v katerih je po vrsti vsaka stranica na $w = 40$, druge na $0$. Vsota ima $w = 40$ po vsem robu, zato je zaradi enoličnosti povsod $40$. Središče ima po simetriji v vseh štirih nalogah isto vrednost, torej $40/4 = 10$. Temperatura je $30\,^\circ\mathrm{C}$.« -/
theorem nosilec_kvadrat (L : ℝ) (w : ℝ → ℝ → ℝ) (hL : 0 < L) (hw : ∀ x ∈ Ioo 0 L, ∀ y ∈ Ioo 0 L, Lap w x y) (hc : ContinuousOn (fun z : ℝ × ℝ => w z.1 z.2 + w z.1 (L - z.2) + (w z.2 z.1 + w z.2 (L - z.1))) (Icc 0 L ×ˢ Icc 0 L))
    (hr : ∀ x ∈ Icc 0 L, ∀ y ∈ Icc 0 L, x = 0 ∨ x = L ∨ y = 0 ∨ y = L → w x y + w x (L - y) + (w y x + w y (L - x)) = 40) : (∀ x ∈ Icc 0 L, ∀ y ∈ Icc 0 L, w x y + w x (L - y) + (w y x + w y (L - x)) = 40) ∧ w (L / 2) (L / 2) = 40 / 4 ∧ (40 / 4 : ℝ) = 10 ∧ 20 + w (L / 2) (L / 2) = 30 := by
  have F : ∀ x ∈ Ioo 0 L, ∀ y ∈ Ioo 0 L, ∀ σ : ℝ, Lap (fun x y => σ * (w x y + w x (L - y) + (w y x + w y (L - x)))) x y := fun x hx y hy σ => by
    have hx' : L - x ∈ Ioo 0 L := ⟨by linarith [hx.2], by linarith [hx.1]⟩; have hy' : L - y ∈ Ioo 0 L := ⟨by linarith [hy.2], by linarith [hy.1]⟩; obtain ⟨p1, q1, a1, b1, e1⟩ := hw x hx y hy; obtain ⟨p2, q2, a2, b2, e2⟩ := hw x hx _ hy'; obtain ⟨p3, q3, a3, b3, e3⟩ := hw y hy x hx; obtain ⟨p4, q4, a4, b4, e4⟩ := hw y hy _ hx'
    exact ⟨_, _, d2mul σ (d2add (d2add a1 a2) (d2add b3 (d2ref b4))), d2mul σ (d2add (d2add b1 (d2ref b2)) (d2add a3 a4)), by linear_combination σ * (e1 + e2 + e3 + e4)⟩
  have A : ∀ x ∈ Icc 0 L, ∀ y ∈ Icc 0 L, w x y + w x (L - y) + (w y x + w y (L - x)) = 40 := fun x hx y hy => by
    have u := lmaks (u := fun x y => 1 * (w x y + w x (L - y) + (w y x + w y (L - x)))) (M := 40) (by simpa only [one_mul] using hc) (fun x hx y hy => F x hx y hy 1) (fun x hx y hy h => by beta_reduce; rw [hr x hx y hy h]; norm_num) x hx y hy
    have l := lmaks (u := fun x y => (-1) * (w x y + w x (L - y) + (w y x + w y (L - x)))) (M := -40) (hc.const_mul (-1)) (fun x hx y hy => F x hx y hy (-1)) (fun x hx y hy h => by beta_reduce; rw [hr x hx y hy h]; norm_num) x hx y hy; beta_reduce at u l; linarith
  have m : L / 2 ∈ Icc 0 L := ⟨by linarith, by linarith⟩; have := A _ m _ m; rw [show L - L / 2 = L / 2 by ring] at this; refine ⟨A, by linarith, by norm_num, by linarith⟩
example := nosilec_kvadrat 1 (fun _ _ => 10) one_pos (fun _ _ _ _ => ⟨0, 0, d2con _ _, d2con _ _, by norm_num⟩) (by fun_prop) (fun _ _ _ _ _ => by norm_num)
/-! ## Naloga 2: razbremenjena palica -/
/-- Enakomerna natezna napetost σ₀ = E u_x z u(0) = 0 pomeni u = εx, ε = σ₀/E; konec brez napetosti pomeni u_x = 0.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#palica-pogoji
besedilo: »(a) $u(0, t) = 0$, $u_x(L, t) = 0$ (prost konec, brez napetosti), $u(x, 0) = \epsilon x$ z $\epsilon = \sigma_0/E$, $u_t(x, 0) = 0$.« -/
theorem palica_pogoji (E σ : ℝ) (hE : 0 < E) (u0 : ℝ → ℝ) : (∀ ux : ℝ, E * ux = 0 ↔ ux = 0) ∧ ((u0 0 = 0 ∧ ∀ x, ∃ d, HasDerivAt u0 d x ∧ E * d = σ) ↔ ∀ x, u0 x = σ / E * x) := by
  refine ⟨fun ux => by rw [mul_eq_zero, or_iff_right hE.ne'], fun ⟨h0, h⟩ x => ?_, fun h => ⟨by rw [h, mul_zero], fun x => ⟨σ / E, ?_, by field_simp⟩⟩⟩
  · (have d : ∀ x, HasDerivAt (fun x => u0 x - σ / E * x) 0 x := fun x => by obtain ⟨d, h1, h2⟩ := h x; exact (h1.fun_sub ((hasDerivAt_id' x).const_mul (σ / E))).congr_deriv (by rw [← h2]; field_simp; ring)); have := is_const_of_deriv_eq_zero (fun t => (d t).differentiableAt) (fun t => (d t).deriv) x 0; simp only [h0, mul_zero, sub_zero] at this; linarith
  · rw [funext h]; exact ((hasDerivAt_id' x).const_mul (σ / E)).congr_deriv (mul_one _)
example := palica_pogoji 210 1 (by norm_num) (fun x => x)
/-- Robova dasta kₙ; časovna enačba T″ = −c²k²T s T(0) = 1 in T′(0) = 0 ima edino rešitev cos ckt.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#palica-nacini
besedilo: »(b) Robova dasta $X_n = \sin k_nx$ s $k_n = \frac{(2n-1)\pi}{2L}$. Časovna enačba $T'' = -c^2k_n^2T$ in mirovanje na začetku dasta $T_n = \cos ck_nt$.« -/
theorem palica_nacini (L k c : ℝ) (hL : 0 < L) (hk : 0 < k) (hc : 0 < c) (T T' : ℝ → ℝ) : (Real.cos (k * L) = 0 ↔ ∃ n : ℕ, 1 ≤ n ∧ k = (2 * n - 1) * Real.pi / (2 * L)) ∧ (((∀ t, HasDerivAt T (T' t) t) ∧ (∀ t, HasDerivAt T' (-c ^ 2 * k ^ 2 * T t) t) ∧ T 0 = 1 ∧ T' 0 = 0) ↔ (∀ t, T t = Real.cos (c * k * t)) ∧ ∀ t, T' t = -(c * k * Real.sin (c * k * t))) := by
  refine ⟨coskl hL hk, fun ⟨h1, h2, h3, h4⟩ => ?_, fun ⟨h1, h2⟩ => ?_⟩
  · (have a : ∀ t, HasDerivAt (fun t => Real.cos (c * k * t)) (-(c * k * Real.sin (c * k * t))) t := fun t => by odv); have b : ∀ t, HasDerivAt (fun t => -(c * k * Real.sin (c * k * t))) (-c ^ 2 * k ^ 2 * Real.cos (c * k * t)) t := fun t => by odv
    have d : ∀ t, HasDerivAt (fun t => (T' t - -(c * k * Real.sin (c * k * t))) ^ 2 + c ^ 2 * k ^ 2 * (T t - Real.cos (c * k * t)) ^ 2) 0 t := fun t => ((((h2 t).fun_sub (b t)).fun_pow 2).fun_add ((((h1 t).fun_sub (a t)).fun_pow 2).const_mul (c ^ 2 * k ^ 2))).congr_deriv (by push_cast; ring)
    have e : ∀ t, (T' t - -(c * k * Real.sin (c * k * t))) ^ 2 + c ^ 2 * k ^ 2 * (T t - Real.cos (c * k * t)) ^ 2 = 0 := fun t => by have := is_const_of_deriv_eq_zero (fun t => (d t).differentiableAt) (fun t => (d t).deriv) t 0; beta_reduce at this; rw [this, h3, h4]; simp
    (have q : 0 < c ^ 2 * k ^ 2 := by positivity); refine ⟨fun t => ?_, fun t => ?_⟩
    · (have : (T t - Real.cos (c * k * t)) ^ 2 = 0 := by nlinarith [e t, sq_nonneg (T' t - -(c * k * Real.sin (c * k * t))), sq_nonneg (T t - Real.cos (c * k * t))]); exact sub_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp this)
    · (have : (T' t - -(c * k * Real.sin (c * k * t))) ^ 2 = 0 := by nlinarith [e t, sq_nonneg (T' t - -(c * k * Real.sin (c * k * t))), mul_nonneg q.le (sq_nonneg (T t - Real.cos (c * k * t)))]); exact sub_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp this)
  · rw [funext h1, funext h2]; exact ⟨fun t => by odv, fun t => by odv, by simp, by simp⟩
example := palica_nacini 1 1 1 one_pos one_pos one_pos Real.cos (fun t => -Real.sin t)
/-- pomozno -/ theorem kps {L : ℝ} (hL : 0 < L) (n : ℕ) : Real.sin (kp L n * L) = (-1) ^ n := by rw [kp, show (2 * (n : ℝ) + 1) * Real.pi / (2 * L) * L = n * Real.pi + Real.pi / 2 by field_simp, Real.sin_add_pi_div_two, Real.cos_nat_mul_pi]
/-- Koeficienti začetnega odmika εx.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#palica-koeficient-b
besedilo: »$$b_n = \frac{2\epsilon}{L}\int_0^Lx\sin k_nx\,\mathrm dx = \frac{2\epsilon}{L}\,\frac{\sin k_nL}{k_n^2} = \frac{8\epsilon L(-1)^{n+1}}{(2n-1)^2\pi^2}$$« -/
theorem palica_koeficient_b (L ε : ℝ) (hL : 0 < L) (n : ℕ) : Real.cos (kp L n * L) = 0 ∧ 2 * ε / L * ∫ x in (0 : ℝ)..L, x * Real.sin (kp L n * x) = 2 * ε / L * (Real.sin (kp L n * L) / kp L n ^ 2) ∧ 2 * ε / L * (Real.sin (kp L n * L) / kp L n ^ 2) = 8 * ε * L * (-1) ^ n / ((2 * n + 1) ^ 2 * Real.pi ^ 2) := by
  have k0 := kpp hL n; have p := Real.pi_pos; refine ⟨kpc hL n, ?_, ?_⟩
  · congr 1
    have := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := 0) (b := L) (f := fun x => 1 / kp L n ^ 2 * Real.sin (kp L n * x) - 1 / kp L n * (x * Real.cos (kp L n * x))) (f' := fun x => x * Real.sin (kp L n * x)) (fun x _ => by
      refine HasDerivAt.congr_deriv (((((hasDerivAt_id' x).const_mul (kp L n)).sin).const_mul _).fun_sub (((hasDerivAt_id' x).fun_mul ((hasDerivAt_id' x).const_mul (kp L n)).cos).const_mul _)) ?_
      field_simp; ring) ((by fun_prop : Continuous fun x => x * Real.sin (kp L n * x)).intervalIntegrable _ _)
    rw [this, kpc hL]; simp; ring
  · rw [kps hL, kp]; field_simp; norm_num; ring
example := palica_koeficient_b 1 1 one_pos 0
/-- Koeficient odmika. -/
noncomputable def bo (L ε : ℝ) (n : ℕ) : ℝ := 8 * ε * L * (-1) ^ n / ((2 * n + 1) ^ 2 * Real.pi ^ 2)
/-- pomozno -/ theorem bos (L ε : ℝ) : Summable fun n => |bo L ε n| := by
  have p := Real.pi_pos; have s := (((Real.summable_one_div_nat_pow (p := 2)).mpr one_lt_two).comp_injective (add_left_injective 1)).mul_left |8 * ε * L|; refine Summable.of_nonneg_of_le (fun _ => abs_nonneg _) (fun n => ?_) s
  rw [bo, abs_div, abs_mul, abs_pow, abs_neg, abs_one, one_pow, mul_one, abs_of_pos (show 0 < (2 * (n : ℝ) + 1) ^ 2 * Real.pi ^ 2 by positivity), div_eq_mul_one_div]; simp only [Function.comp]; refine mul_le_mul_of_nonneg_left (one_div_le_one_div_of_le (by positivity) ?_) (abs_nonneg _); push_cast; have : 1 ≤ Real.pi ^ 2 := by nlinarith [Real.pi_gt_three]
  nlinarith [Nat.cast_nonneg (α := ℝ) n, sq_nonneg ((n : ℝ)), mul_le_mul_of_nonneg_left this (sq_nonneg (2 * (n : ℝ) + 1))]
/-- Odmik palice kot vrsta. -/
noncomputable def od (L ε c x t : ℝ) : ℝ := ∑' n, bo L ε n * (Real.sin (kp L n * x) * Real.cos (c * kp L n * t))
/-- pomozno -/ theorem ods (L ε c x t : ℝ) : Summable fun n => bo L ε n * (Real.sin (kp L n * x) * Real.cos (c * kp L n * t)) := (bos L ε).of_norm_bounded fun n => by rw [norm_mul, Real.norm_eq_abs, Real.norm_eq_abs, abs_mul]; exact mul_le_of_le_one_right (abs_nonneg _) (ml1 (Real.abs_sin_le_one _) (abs_nonneg _) (Real.abs_cos_le_one _))
/-- Vsak člen reši valovno enačbo, ima u(0, t) = 0, u_x(L, t) = 0 in ob t = 0 hitrost nič; vrsta konvergira absolutno, njena vsota je zvezna in enaka polovici vsote levega in desnega vala začetnega profila (posplošena rešitev).
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#palica-vrsta
besedilo: »$$u = \sum_{n=1}^\infty b_n\sin(k_nx)\cos(ck_nt)$$« -/
theorem palica_vrsta (L ε c : ℝ) (hL : 0 < L) : (∀ n x t, Val c (fun x t => bo L ε n * (Real.sin (kp L n * x) * Real.cos (c * kp L n * t))) x t) ∧ (∀ n t, HasDerivAt (fun x => bo L ε n * (Real.sin (kp L n * x) * Real.cos (c * kp L n * t))) 0 L) ∧ (∀ n x, HasDerivAt (fun t => bo L ε n * (Real.sin (kp L n * x) * Real.cos (c * kp L n * t))) 0 0) ∧
    (∀ x t, Summable fun n => |bo L ε n * (Real.sin (kp L n * x) * Real.cos (c * kp L n * t))|) ∧ (Continuous fun z : ℝ × ℝ => od L ε c z.1 z.2) ∧ (∀ t, od L ε c 0 t = 0) ∧ ∀ x t, od L ε c x t = (od L ε c (x + c * t) 0 + od L ε c (x - c * t) 0) / 2 := by
  refine ⟨fun n x t => ?_, fun n t => ?_, fun n x => ?_, fun x t => (ods L ε c x t).abs, ?_, fun t => by simp [od], fun x t => ?_⟩
  · obtain ⟨p, q, h1, h2, h⟩ := (mv c (kp L n) x t).1; exact ⟨_, _, d2mul _ h1, d2mul _ h2, by rw [h]; ring⟩
  · refine HasDerivAt.congr_deriv (f' := bo L ε n * (kp L n * Real.cos (kp L n * L) * Real.cos (c * kp L n * t))) (by odv) (by rw [kpc hL]; ring)
  · refine HasDerivAt.congr_deriv (f' := bo L ε n * (Real.sin (kp L n * x) * -(c * kp L n * Real.sin (c * kp L n * 0)))) (by odv) (by simp)
  · (refine continuous_tsum (fun n => by fun_prop) (bos L ε) fun n z => ?_); rw [norm_mul, Real.norm_eq_abs, Real.norm_eq_abs, abs_mul]; exact mul_le_of_le_one_right (abs_nonneg _) (ml1 (Real.abs_sin_le_one _) (abs_nonneg _) (Real.abs_cos_le_one _))
  · rw [od, od, od, ← (ods L ε c _ 0).tsum_add (ods L ε c _ 0), ← tsum_div_const]; (refine tsum_congr fun n => ?_); rw [mul_zero, Real.cos_zero, mul_add, mul_sub, Real.sin_add, Real.sin_sub, show kp L n * (c * t) = c * kp L n * t by ring]; ring
example := palica_vrsta 1 1 1 one_pos
/-- pomozno -/ theorem hit : 5171.5 ≤ √(210e9 / 7850) ∧ √(210e9 / 7850) ≤ 5172.5 := ⟨Real.le_sqrt_of_sq_le (by norm_num), Real.sqrt_le_iff.mpr ⟨by norm_num, by norm_num⟩⟩
/-- Hitrost, najdaljši nihajni čas 4L/c (nižji n ima nižjo frekvenco), frekvenca in periodičnost.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#palica-nihajni-cas
besedilo: »(c) $c = \sqrt{210 \cdot 10^9/7850} \approx 5172$ (v $\mathrm{m/s}$). Najdaljši nihajni čas ima $n = 1$: $t_1 = 4L/c = 8{,}0/5172 \approx 1{,}55 \cdot 10^{-3}$ (v $\mathrm{s}$), frekvenca je $647\,\mathrm{Hz}$. Frekvence drugih členov so lihi večkratniki te, zato je gibanje periodično s $t_1$.« -/
theorem palica_nihajni_cas : |√(210e9 / 7850) - 5172| ≤ 0.5 ∧ (4 * 2.0 = (8.0 : ℝ)) ∧ |8.0 / 5172 - 1.55e-3| ≤ (0.005e-3 : ℝ) ∧ |1 / (4 * 2.0 / √(210e9 / 7850)) - 647| ≤ 0.6 ∧
    ∀ L ε c : ℝ, 0 < L → 0 < c → (2 * Real.pi / (c * kp L 0) = 4 * L / c ∧ ∀ n : ℕ, c * kp L n = (2 * n + 1) * (c * kp L 0)) ∧ ∀ x t, od L ε c x (t + 4 * L / c) = od L ε c x t := by
  obtain ⟨h1, h2⟩ := hit; have p := Real.pi_pos; refine ⟨by rw [abs_le]; constructor <;> linarith, by norm_num, by rw [abs_le]; constructor <;> norm_num, ?_, fun L ε c hL hc => ⟨⟨by rw [kp]; push_cast; field_simp; norm_num, fun n => by rw [kp, kp]; push_cast; ring⟩, fun x t => ?_⟩⟩
  · rw [one_div_div, abs_le]; constructor <;> norm_num at h1 h2 ⊢ <;> linarith
  · (rw [od, od]; refine tsum_congr fun n => ?_); rw [show c * kp L n * (t + 4 * L / c) = c * kp L n * t + ((2 * n + 1 : ℕ) : ℝ) * (2 * Real.pi) by rw [kp]; push_cast; field_simp; ring, Real.cos_add_nat_mul_two_pi]
example := palica_nihajni_cas.2.2.2.2 1 1 1 one_pos one_pos
/-- Čas prihoda razbremenilnega vala; val G(ct + x) z EG′ = −σ₀ potuje proti vpetju s hitrostjo c (vrednost na x ob t je tista na x + ct ob 0).
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#palica-razbremenitev
besedilo: »(d) Od prostega konca potuje razbremenilni val napetosti $-\sigma_0$ s hitrostjo $c$ in do vpetja pride po $L/c = 2{,}0/5172 \approx 3{,}87 \cdot 10^{-4}$ (v $\mathrm{s}$).« -/
theorem palica_razbremenitev : |2.0 / 5172 - 3.87e-4| ≤ (0.005e-4 : ℝ) ∧ ∀ (c L t : ℝ), 0 < c → (L - c * t = 0 ↔ t = L / c) := by refine ⟨by rw [abs_le]; constructor <;> norm_num, fun c L t hc => ?_⟩; rw [eq_div_iff hc.ne']; constructor <;> intro h <;> linarith
example := palica_razbremenitev.2 1 1 1 one_pos
/-- Vpadni val G(ct + x) in obrnjeni odbiti −G(ct − x): na vpetju je odmik 0, odvoda obeh po x sta enaka G′(ct). Če val nosi napetost EG′ = −σ₀, je skupna napetost σ₀ − 2σ₀.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#palica-odboj
besedilo: »Na vpetju se odmik odbije obrnjen, njegov odvod $u_x$ pa z istim predznakom. Napetost je zato $\sigma_0 - 2\sigma_0 = -\sigma_0$.« -/
theorem palica_odboj (G G' : ℝ → ℝ) (c E σ t : ℝ) (hG : ∀ y, HasDerivAt G (G' y) y) (h : E * G' (c * t) = -σ) : G (c * t + 0) + -G (c * t - 0) = 0 ∧ HasDerivAt (fun x => G (c * t + x)) (G' (c * t)) 0 ∧ HasDerivAt (fun x => -G (c * t - x)) (G' (c * t)) 0 ∧ σ + E * (G' (c * t) + G' (c * t)) = σ - 2 * σ ∧ σ - 2 * σ = -σ := by
  refine ⟨by simp, ?_, ?_, by linarith, by ring⟩
  · exact ((hG (c * t + 0)).comp (0 : ℝ) ((hasDerivAt_id' (0 : ℝ)).const_add (c * t))).congr_deriv (by simp)
  · exact (((hG (c * t - 0)).comp (0 : ℝ) ((hasDerivAt_id' (0 : ℝ)).const_sub (c * t))).fun_neg).congr_deriv (by simp)
example := palica_odboj (fun y => -y) (fun _ => -1) 1 1 1 0 (fun y => (hasDerivAt_id' y).fun_neg) (by norm_num)
/-! ## Naloga 3 -/
/-- Tip enačbe u_xx + 2u_xy − 3u_yy = 0.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#dokaz-tip
besedilo: »a) $A = 1$, $B = 1$, $C = -3$, zato je $B^2 - AC = 1 + 3 = 4 > 0$: hiperbolična.« -/
theorem dokaz_tip : (2 : ℝ) = 2 * 1 ∧ (1 ^ 2 - 1 * -3 : ℝ) = 1 + 3 ∧ (1 + 3 : ℝ) = 4 ∧ Hip 1 1 (-3) := ⟨by norm_num, by norm_num, by norm_num, by unfold Hip; norm_num⟩
/-- Razstavitev operatorja: za w = u_x − u_y je w_x + 3w_y = u_xx + 2u_xy − 3u_yy; F(y − 3x) izniči prvi, G(y + x) drugi faktor.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#dokaz-razstavitev
besedilo: »Operator razstavimo: $\left(\partial_x + 3\partial_y\right)\left(\partial_x - \partial_y\right)u = 0$. Prvi faktor izniči funkcije $y - 3x$, drugi funkcije $y + x$.« -/
theorem dokaz_razstavitev (u : ℝ → ℝ → ℝ) (hu : ContDiff ℝ 2 fun z : ℝ × ℝ => u z.1 z.2) (F G F' G' : ℝ → ℝ) (hF : ∀ s, HasDerivAt F (F' s) s) (hG : ∀ s, HasDerivAt G (G' s) s) :
    (∃ ux uy uxx uxy uyy : ℝ → ℝ → ℝ, FD u ux uy ∧ FD ux uxx uxy ∧ FD uy uxy uyy ∧ ∀ x y, ∃ wx wy, HasDerivAt (fun s => ux s y - uy s y) wx x ∧ HasDerivAt (fun s => ux x s - uy x s) wy y ∧ wx + 3 * wy = uxx x y + 2 * uxy x y - 3 * uyy x y) ∧
    (∀ x y, ∃ a b, HasDerivAt (fun s => F (y - 3 * s)) a x ∧ HasDerivAt (fun s => F (s - 3 * x)) b y ∧ a + 3 * b = 0) ∧ ∀ x y, ∃ a b, HasDerivAt (fun s => G (y + s)) a x ∧ HasDerivAt (fun s => G (s + x)) b y ∧ a - b = 0 := by
  obtain ⟨u1, u2, u11, u12, u22, k, k1, k2, -⟩ := c2 hu
  refine ⟨⟨u1, u2, u11, u12, u22, k, k1, k2, fun x y => ⟨_, _, (fdx k1 x y).fun_sub (fdx k2 x y), (fdt k1 x y).fun_sub (fdt k2 x y), by ring⟩⟩, fun x y => ⟨_, _, (hF _).comp x (by odv : HasDerivAt (fun s => y - 3 * s) (-3) x), (hF _).comp y (by odv : HasDerivAt (fun s => s - 3 * x) 1 y), by ring⟩,
    fun x y => ⟨_, _, (hG _).comp x (by odv : HasDerivAt (fun s => y + s) 1 x), (hG _).comp y (by odv : HasDerivAt (fun s => s + x) 1 y), by ring⟩⟩
example := dokaz_razstavitev (fun _ _ => 0) (by fun_prop) (fun _ => 0) (fun _ => 0) (fun _ => 0) (fun _ => 0) (fun _ => hasDerivAt_const _ _) (fun _ => hasDerivAt_const _ _)
/-- Splošna rešitev (u dvakrat zvezno odvedljiva na vsej ravnini).
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#dokaz-splosna
besedilo: »Z novima spremenljivkama $\xi = y - 3x$ in $\eta = y + x$ enačba postane $u_{\xi\eta} = 0$, zato je splošna rešitev $u = F_1(y - 3x) + G(y + x)$ s poljubnima dvakrat zvezno odvedljivima funkcijama.« -/
theorem dokaz_splosna (u : ℝ → ℝ → ℝ) (hu : ContDiff ℝ 2 fun z : ℝ × ℝ => u z.1 z.2) : (∀ x y, ∃ (ux : ℝ → ℝ → ℝ) (p q r : ℝ), (∀ x y, HasDerivAt (fun s => u s y) (ux x y) x) ∧ HasDerivAt (fun s => ux s y) p x ∧ HasDerivAt (fun s => ux x s) q y ∧ D2 (fun s => u x s) y r ∧ p + 2 * q - 3 * r = 0) ↔
    ∃ F G : ℝ → ℝ, ContDiff ℝ 2 F ∧ ContDiff ℝ 2 G ∧ ∀ x y, u x y = F (y - 3 * x) + G (y + x) := by
  obtain ⟨u1, u2, u11, u12, u22, k, k1, k2, -⟩ := c2 hu; have hU : ContDiff ℝ 2 fun z : ℝ × ℝ => u (z.2 / 2) (z.1 + z.2 / 2) := hu.comp (g := fun z : ℝ × ℝ => u z.1 z.2) (f := fun z : ℝ × ℝ => (z.2 / 2, z.1 + z.2 / 2)) (by fun_prop)
  have V : (∀ x y, ∃ (ux : ℝ → ℝ → ℝ) (p q r : ℝ), (∀ x y, HasDerivAt (fun s => u s y) (ux x y) x) ∧ HasDerivAt (fun s => ux s y) p x ∧ HasDerivAt (fun s => ux x s) q y ∧ D2 (fun s => u x s) y r ∧ p + 2 * q - 3 * r = 0) ↔ ∀ x y, u11 x y + 2 * u12 x y - 3 * u22 x y = 0 := by
    (refine forall_congr' fun x => forall_congr' fun y => ⟨fun ⟨ux, p, q, r, h1, h2, h3, h4, h⟩ => ?_, fun h => ⟨u1, _, _, _, fdx k, fdx k1 x y, fdt k1 x y, ⟨_, .of_forall fun s => fdt k x s, fdt k2 x y⟩, h⟩⟩); have e : ux = u1 := funext fun x => funext fun y => (h1 x y).unique (fdx k x y)
    rw [e] at h2 h3; rw [← h2.unique (fdx k1 x y), ← h3.unique (fdt k1 x y), ← d2un h4 ⟨_, .of_forall fun s => fdt k x s, fdt k2 x y⟩]; exact h
  have W : (∀ X T, Val 1 (fun X T => u (T / 2) (X + T / 2)) X T) ↔ ∀ x y, u11 x y + 2 * u12 x y - 3 * u22 x y = 0 := by
    have g1 : ∀ T, HasDerivAt (fun T : ℝ => T / 2) (1 / 2) T := fun T => (hasDerivAt_id' T).div_const 2
    have a : ∀ X T, D2 (fun T => u (T / 2) (X + T / 2)) T ((u11 (T / 2) (X + T / 2) + 2 * u12 (T / 2) (X + T / 2) + u22 (T / 2) (X + T / 2)) / 4) := fun X T => ⟨_, .of_forall fun s => prem k (g1 s) ((g1 s).const_add X), (((prem k1 (g1 T) ((g1 T).const_add X)).mul_const _).fun_add ((prem k2 (g1 T) ((g1 T).const_add X)).mul_const _)).congr_deriv (by ring)⟩
    have b : ∀ X T, D2 (fun X => u (T / 2) (X + T / 2)) X (u22 (T / 2) (X + T / 2)) := fun X T =>
      ⟨_, .of_forall fun s => prem k (hasDerivAt_const s _) ((hasDerivAt_id' s).add_const _), (((prem k1 (hasDerivAt_const X _) ((hasDerivAt_id' X).add_const _)).mul_const _).fun_add ((prem k2 (hasDerivAt_const X _) ((hasDerivAt_id' X).add_const _)).mul_const _)).congr_deriv (by ring)⟩
    constructor
    · intro h x y; obtain ⟨p, q, h1, h2, h3⟩ := h (y - x) (2 * x); have e1 := d2un h1 (a (y - x) (2 * x)); have e2 := d2un h2 (b (y - x) (2 * x)); rw [show 2 * x / 2 = x by ring, show y - x + x = y by ring] at e1 e2; linarith
    · intro h X T; exact ⟨_, _, a X T, b X T, by linarith [h (T / 2) (X + T / 2)]⟩
  rw [V, ← W, splosna_resitev _ 1 one_ne_zero hU]; constructor
  · rintro ⟨G, F, hG, hF, e⟩
    refine ⟨F, G, hF, hG, fun x y => ?_⟩; have := e (y - x) (2 * x); beta_reduce at this; rw [show 2 * x / 2 = x by ring, show y - x + x = y by ring, show y - x + 1 * (2 * x) = y + x by ring, show y - x - 1 * (2 * x) = y - 3 * x by ring] at this; rw [this]; ring
  · rintro ⟨F, G, hF, hG, e⟩
    exact ⟨G, F, hG, hF, fun X T => by beta_reduce; rw [e, show X + T / 2 - 3 * (T / 2) = X - 1 * T by ring, show X + T / 2 + T / 2 = X + 1 * T by ring]; ring⟩
example := dokaz_splosna (fun _ _ => 0) (by fun_prop)
/-- Energija strune. -/
noncomputable def en (c L : ℝ) (u : ℝ → ℝ → ℝ) (t : ℝ) : ℝ := 1 / 2 * ∫ x in (0 : ℝ)..L, (deriv (fun s => u x s) t ^ 2 + c ^ 2 * deriv (fun y => u y t) x ^ 2)
/-- Odvod energije.
pomozno -/
theorem enD {c L : ℝ} {u : ℝ → ℝ → ℝ} (hL : 0 < L) (hu : ContDiff ℝ 2 fun z : ℝ × ℝ => u z.1 z.2) (h : ∀ x ∈ Icc 0 L, ∀ t, Val c u x t) : ∃ ux ut uxt utt : ℝ → ℝ → ℝ, ((∀ x t, HasDerivAt (fun y => u y t) (ux x t) x ∧ HasDerivAt (fun s => u x s) (ut x t) t) ∧ (∀ x t, HasDerivAt (fun s => ux x s) (uxt x t) t ∧ HasDerivAt (fun s => ut x s) (utt x t) t) ∧ (Continuous fun z : ℝ × ℝ => ux z.1 z.2) ∧ Continuous fun z : ℝ × ℝ => ut z.1 z.2) ∧
    ∀ t, HasDerivAt (en c L u) (∫ x in (0 : ℝ)..L, (ut x t * utt x t + c ^ 2 * ux x t * uxt x t)) t ∧ ∫ x in (0 : ℝ)..L, (ut x t * utt x t + c ^ 2 * ux x t * uxt x t) = c ^ 2 * (ut L t * ux L t - ut 0 t * ux 0 t) := by
  obtain ⟨u1, u2, u11, u12, u22, k, k1, k2, w1, w2, w11, w12, w22⟩ := c2 hu; refine ⟨u1, u2, u12, u22, ⟨fun x t => ⟨fdx k x t, fdt k x t⟩, fun x t => ⟨fdt k1 x t, fdt k2 x t⟩, w1, w2⟩, fun t => ⟨?_, ?_⟩⟩
  · have e : en c L u = fun t => ∫ x in (0 : ℝ)..L, 1 / 2 * (u2 x t ^ 2 + c ^ 2 * u1 x t ^ 2) := funext fun t => by rw [en, ← intervalIntegral.integral_const_mul]; exact intervalIntegral.integral_congr fun x _ => by beta_reduce; rw [(fdt k x t).deriv, (fdx k x t).deriv]
    (rw [e]; have cx : ∀ {f : ℝ → ℝ → ℝ}, (Continuous fun z : ℝ × ℝ => f z.1 z.2) → ∀ t, Continuous fun x => f x t := fun hf t => hf.comp (by fun_prop : Continuous fun x : ℝ => (x, t))); have cc : Continuous fun z : ℝ × ℝ => u2 z.1 z.2 * u22 z.1 z.2 + c ^ 2 * u1 z.1 z.2 * u12 z.1 z.2 := by fun_prop
    obtain ⟨M, hM⟩ := (isCompact_Icc.prod isCompact_Icc : IsCompact (Icc 0 L ×ˢ Icc (t - 1) (t + 1))).exists_bound_of_continuousOn cc.continuousOn; have c3 : ∀ t, Continuous fun x => 1 / 2 * (u2 x t ^ 2 + c ^ 2 * u1 x t ^ 2) := fun t => by have := cx w1 t; have := cx w2 t; fun_prop
    exact (intervalIntegral.hasDerivAt_integral_of_dominated_loc_of_deriv_le (F := fun t x => 1 / 2 * (u2 x t ^ 2 + c ^ 2 * u1 x t ^ 2)) (F' := fun t x => u2 x t * u22 x t + c ^ 2 * u1 x t * u12 x t) (bound := fun _ => M) (s := Icc (t - 1) (t + 1)) (Icc_mem_nhds (by linarith) (by linarith))
      (.of_forall fun t => (c3 t).aestronglyMeasurable) ((c3 t).intervalIntegrable _ _) (cx (f := fun x t => u2 x t * u22 x t + c ^ 2 * u1 x t * u12 x t) cc t).aestronglyMeasurable
      (.of_forall fun x hx s hs => hM (x, s) ⟨by rw [uIoc_of_le hL.le] at hx; exact ⟨hx.1.le, hx.2⟩, hs⟩) intervalIntegrable_const
      (.of_forall fun x _ s _ => ((((fdt k2 x s).fun_pow 2).fun_add (((fdt k1 x s).fun_pow 2).const_mul (c ^ 2))).const_mul (1 / 2)).congr_deriv (by push_cast; ring))).2
  · have cx : ∀ {f : ℝ → ℝ → ℝ}, (Continuous fun z : ℝ × ℝ => f z.1 z.2) → Continuous fun x => f x t := fun hf => hf.comp (by fun_prop : Continuous fun x : ℝ => (x, t))
    have := cx w1; have := cx w2; have := cx w12; have := cx w22; have key := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := 0) (b := L) (f := fun x => c ^ 2 * (u2 x t * u1 x t)) (f' := fun x => u2 x t * u22 x t + c ^ 2 * u1 x t * u12 x t) (fun x hx => by
      rw [uIcc_of_le hL.le] at hx; obtain ⟨p, q, a, b, e⟩ := h x hx t; refine (((fdx k2 x t).fun_mul (fdx k1 x t)).const_mul (c ^ 2)).congr_deriv ?_
      rw [d2un ⟨_, .of_forall fun s => fdt k x s, fdt k2 x t⟩ a, d2un ⟨_, .of_forall fun s => fdx k s t, fdx k1 x t⟩ b, e]; ring) (Continuous.intervalIntegrable (by fun_prop) _ _)
    rw [key]; ring
/-- Odvod energije: pod integralom, nato z valovno enačbo in robnim členom. (Rešitev je dvakrat zvezno odvedljiva na vsej ravnini, enačba velja na [0, L].)
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#energija-odvod
besedilo: »b) Odvajamo pod integralom: $\mathcal E' = \int_0^L(u_tu_{tt} + c^2u_xu_{xt})\,\mathrm dx$. Vstavimo $u_{tt} = c^2u_{xx}$ in dobimo $\mathcal E' = c^2\int_0^L(u_tu_x)_x\,\mathrm dx = c^2\left[u_tu_x\right]_0^L$.« -/
theorem energija_odvod (c L : ℝ) (u : ℝ → ℝ → ℝ) (hL : 0 < L) (hu : ContDiff ℝ 2 fun z : ℝ × ℝ => u z.1 z.2) (h : ∀ x ∈ Icc 0 L, ∀ t, Val c u x t) : ∃ ux ut uxt utt : ℝ → ℝ → ℝ, (∀ x t, (HasDerivAt (fun y => u y t) (ux x t) x ∧ HasDerivAt (fun s => u x s) (ut x t) t) ∧ HasDerivAt (fun s => ux x s) (uxt x t) t ∧ HasDerivAt (fun s => ut x s) (utt x t) t) ∧
    ∀ t, HasDerivAt (en c L u) (∫ x in (0 : ℝ)..L, (ut x t * utt x t + c ^ 2 * ux x t * uxt x t)) t ∧ ∫ x in (0 : ℝ)..L, (ut x t * utt x t + c ^ 2 * ux x t * uxt x t) = c ^ 2 * (ut L t * ux L t - ut 0 t * ux 0 t) := by
  obtain ⟨ux, ut, uxt, utt, ⟨a, b, -⟩, e⟩ := enD hL hu h; exact ⟨ux, ut, uxt, utt, fun x t => ⟨a x t, b x t⟩, e⟩
example := energija_odvod 1 1 (fun _ _ => 0) one_pos (by fun_prop) (fun x _ t => ⟨0, 0, d2con _ _, d2con _ _, by ring⟩)
/-- pomozno -/ theorem enk {c L : ℝ} {u : ℝ → ℝ → ℝ} (hL : 0 < L) (hu : ContDiff ℝ 2 fun z : ℝ × ℝ => u z.1 z.2) (h : ∀ x ∈ Icc 0 L, ∀ t, Val c u x t) (h0 : ∀ t, u 0 t = 0) (h1 : ∀ t, u L t = 0) (t : ℝ) : HasDerivAt (en c L u) 0 t := by
  obtain ⟨ux, ut, uxt, utt, ⟨a, -⟩, e⟩ := enD hL hu h; have z0 : ut 0 t = 0 := (a 0 t).2.unique (by rw [funext h0]; exact hasDerivAt_const _ _); have z1 : ut L t = 0 := (a L t).2.unique (by rw [funext h1]; exact hasDerivAt_const _ _); exact (e t).1.congr_deriv (by rw [(e t).2, z0, z1]; ring)
/-- Pri u = 0 na robovih je u_t = 0 na robovih in energija se ohranja.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#energija-rob
besedilo: »Na robu je $u = 0$ ob vsakem času, zato je $u_t = 0$ in $\mathcal E' = 0$.« -/
theorem energija_rob (c L : ℝ) (u : ℝ → ℝ → ℝ) (hL : 0 < L) (hu : ContDiff ℝ 2 fun z : ℝ × ℝ => u z.1 z.2) (h : ∀ x ∈ Icc 0 L, ∀ t, Val c u x t) (h0 : ∀ t, u 0 t = 0) (h1 : ∀ t, u L t = 0) : ∀ t, HasDerivAt (fun s => u 0 s) 0 t ∧ HasDerivAt (fun s => u L s) 0 t ∧ HasDerivAt (en c L u) 0 t ∧ en c L u t = en c L u 0 :=
  fun t => ⟨by rw [funext h0]; exact hasDerivAt_const _ _, by rw [funext h1]; exact hasDerivAt_const _ _, enk hL hu h h0 h1 t, is_const_of_deriv_eq_zero (fun t => (enk hL hu h h0 h1 t).differentiableAt) (fun t => (enk hL hu h h0 h1 t).deriv) t 0⟩
example := energija_rob 1 1 (fun _ _ => 0) one_pos (by fun_prop) (fun x _ t => ⟨0, 0, d2con _ _, d2con _ _, by ring⟩) (fun _ => rfl) (fun _ => rfl)
/-- pomozno -/ theorem d2sub {f g : ℝ → ℝ} {x p q : ℝ} (hf : D2 f x p) (hg : D2 g x q) : D2 (fun y => f y - g y) x (p - q) := by simpa [sub_eq_add_neg] using d2add hf (d2mul (-1) hg)
/-- Enoličnost: razlika w dveh rešitev z istimi podatki ima energijo 0, zato w_t = w_x = 0 in w = 0 na [0, L] ob vsakem času.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#energija-enolicnost
besedilo: »Razlika $w$ dveh rešitev z istimi podatki ima $w(x, 0) = 0$ in $w_t(x, 0) = 0$, torej $\mathcal E(0) = 0$. Zato je $\mathcal E(t) = 0$. Integrand je zvezen in nenegativen, zato sta $w_t$ in $w_x$ povsod nič. $w$ je konstanta, zaradi roba $0$.« -/
theorem energija_enolicnost (c L : ℝ) (u v : ℝ → ℝ → ℝ) (hc : 0 < c) (hL : 0 < L) (hu : ContDiff ℝ 2 fun z : ℝ × ℝ => u z.1 z.2) (hv : ContDiff ℝ 2 fun z : ℝ × ℝ => v z.1 z.2) (h : ∀ x ∈ Icc 0 L, ∀ t, Val c u x t ∧ Val c v x t) (h0 : ∀ t, u 0 t = v 0 t ∧ u L t = v L t) (h1 : ∀ x ∈ Icc 0 L, u x 0 = v x 0)
    (h2 : ∀ x ∈ Icc 0 L, deriv (fun s => u x s) 0 = deriv (fun s => v x s) 0) : ∀ t, en c L (fun x t => u x t - v x t) t = 0 ∧ ∀ x ∈ Icc 0 L, (deriv (fun s => u x s - v x s) t = 0 ∧ deriv (fun y => u y t - v y t) x = 0) ∧ u x t = v x t := by
  (have hw : ContDiff ℝ 2 fun z : ℝ × ℝ => (fun x t => u x t - v x t) z.1 z.2 := hu.sub hv); have H : ∀ x ∈ Icc 0 L, ∀ t, Val c (fun x t => u x t - v x t) x t := fun x hx t => by obtain ⟨⟨p, q, a, b, e⟩, p', q', a', b', e'⟩ := h x hx t; exact ⟨_, _, d2sub a a', d2sub b b', by rw [e, e']; ring⟩
  have K := energija_rob c L _ hL hw H (fun t => sub_eq_zero.mpr (h0 t).1) (fun t => sub_eq_zero.mpr (h0 t).2); (obtain ⟨w1, w2, _, _, ⟨a, -, c1, c3⟩, -⟩ := enD hL hw H; have dt : ∀ x t, deriv (fun s => u x s - v x s) t = w2 x t := fun x t => (a x t).2.deriv); have dx : ∀ x t, deriv (fun y => u y t - v y t) x = w1 x t := fun x t => (a x t).1.deriv
  (have e : ∀ t, en c L (fun x t => u x t - v x t) t = 1 / 2 * ∫ x in (0 : ℝ)..L, (w2 x t ^ 2 + c ^ 2 * w1 x t ^ 2) := fun t => by rw [en]; simp only [dt, dx]); have cx : ∀ {f : ℝ → ℝ → ℝ}, (Continuous fun z : ℝ × ℝ => f z.1 z.2) → ∀ t, Continuous fun x => f x t := fun hf t => hf.comp (by fun_prop : Continuous fun x : ℝ => (x, t))
  have s0 : ∀ x ∈ Icc 0 L, w2 x 0 = 0 := fun x hx => by obtain ⟨_, u2, _, _, _, k, -⟩ := c2 hu; obtain ⟨_, v2, _, _, _, k', -⟩ := c2 hv; have := (a x 0).2.unique ((fdt k x 0).fun_sub (fdt k' x 0)); rw [this, ← (fdt k x 0).deriv, ← (fdt k' x 0).deriv, h2 x hx, sub_self]
  have r0 : ∀ x ∈ Ioo 0 L, w1 x 0 = 0 := fun x hx => (a x 0).1.unique ((hasDerivAt_const x (0 : ℝ)).congr_of_eventuallyEq (by filter_upwards [Icc_mem_nhds hx.1 hx.2] with y hy; exact sub_eq_zero.mpr (h1 y hy)))
  have z0 : en c L (fun x t => u x t - v x t) 0 = 0 := by rw [e, intervalIntegral.integral_of_le hL.le, MeasureTheory.integral_Ioc_eq_integral_Ioo, MeasureTheory.setIntegral_congr_fun measurableSet_Ioo (g := fun _ => 0) fun x hx => by beta_reduce; rw [s0 x ⟨hx.1.le, hx.2.le⟩, r0 x hx]; ring]; simp
  intro t; have zt : en c L (fun x t => u x t - v x t) t = 0 := (K t).2.2.2.trans z0; have n := nic (f := fun x => w2 x t ^ 2 + c ^ 2 * w1 x t ^ 2) hL (by have := cx c1 t; have := cx c3 t; fun_prop) (fun x _ => by positivity) (by rw [e] at zt; linarith)
  have q : ∀ x ∈ Icc 0 L, w2 x t = 0 ∧ w1 x t = 0 := fun x hx => by
    (have := n x hx; beta_reduce at this; have c2 : 0 < c ^ 2 := by positivity); (have b1 : w1 x t ^ 2 = 0 := by nlinarith [sq_nonneg (w2 x t), sq_nonneg (w1 x t)]); (have b2 : w2 x t ^ 2 = 0 := by rw [b1] at this; linarith); exact ⟨pow_eq_zero_iff two_ne_zero |>.mp b2, pow_eq_zero_iff two_ne_zero |>.mp b1⟩
  refine ⟨zt, fun x hx => ⟨by rw [dt, dx]; exact q x hx, ?_⟩⟩; have := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := 0) (b := x) (fun y _ => (a y t).1) ((cx c1 t).intervalIntegrable _ _); rw [intervalIntegral.integral_congr (g := fun _ => 0) fun y hy => (q y (by rw [uIcc_of_le hx.1] at hy; exact ⟨hy.1, hy.2.trans hx.2⟩)).2, (h0 t).1] at this
  simp at this; linarith
example := energija_enolicnost 1 1 (fun _ _ => 0) (fun _ _ => 0) one_pos one_pos (by fun_prop) (by fun_prop) (fun x _ t => ⟨⟨0, 0, d2con _ _, d2con _ _, by ring⟩, ⟨0, 0, d2con _ _, d2con _ _, by ring⟩⟩) (fun _ => ⟨rfl, rfl⟩) (fun _ _ => rfl) (fun _ _ => rfl)
/-- Funkcija iz odgovora c): reši enačbo, robova sta 0, ob t = τ je njena amplituda ε.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#obratna-funkcija
besedilo: »c) Ne drži. Funkcija $u = \varepsilon e^{-a(n\pi/L)^2(t - \tau)}\sin\frac{n\pi x}{L}$ reši toplotno enačbo z ničelnima robovoma, ob $t = \tau$ ima amplitudo $\varepsilon$.« -/
theorem obratna_funkcija (a L τ ε : ℝ) (n : ℕ) (hL : 0 < L) (hε : 0 < ε) (hn : 1 ≤ n) : (∀ x t, Topl a (fun x t => ε * Real.exp (-(a * ((n : ℝ) * Real.pi / L) ^ 2 * (t - τ))) * Real.sin ((n : ℝ) * Real.pi / L * x)) x t) ∧
    (∀ t, ε * Real.exp (-(a * ((n : ℝ) * Real.pi / L) ^ 2 * (t - τ))) * Real.sin ((n : ℝ) * Real.pi / L * 0) = 0 ∧ ε * Real.exp (-(a * ((n : ℝ) * Real.pi / L) ^ 2 * (t - τ))) * Real.sin ((n : ℝ) * Real.pi / L * L) = 0) ∧
    IsGreatest ((fun x => |ε * Real.exp (-(a * ((n : ℝ) * Real.pi / L) ^ 2 * (τ - τ))) * Real.sin ((n : ℝ) * Real.pi / L * x)|) '' Icc 0 L) ε := by
  (have n1 : (1 : ℝ) ≤ n := by exact_mod_cast hn); have p := Real.pi_pos; refine ⟨fun x t => ?_, fun t => ⟨by simp, by rw [sk hL.ne', mul_zero]⟩, ⟨L / (2 * n), ⟨by positivity, ?_⟩, ?_⟩, ?_⟩
  · have := tsup (ε * Real.exp (a * ((n : ℝ) * Real.pi / L) ^ 2 * τ)) 0 (mt a ((n : ℝ) * Real.pi / L) x t).1 (tcon a 0 x t)
    rw [show (fun x t => ε * Real.exp (-(a * ((n : ℝ) * Real.pi / L) ^ 2 * (t - τ))) * Real.sin ((n : ℝ) * Real.pi / L * x)) = fun x t => ε * Real.exp (a * ((n : ℝ) * Real.pi / L) ^ 2 * τ) * (Real.sin ((n : ℝ) * Real.pi / L * x) * Real.exp (-(a * ((n : ℝ) * Real.pi / L) ^ 2 * t))) + 0 * 0 from funext fun x => funext fun t => by
      rw [show -(a * ((n : ℝ) * Real.pi / L) ^ 2 * (t - τ)) = a * ((n : ℝ) * Real.pi / L) ^ 2 * τ + -(a * ((n : ℝ) * Real.pi / L) ^ 2 * t) by ring, Real.exp_add]; ring]
    exact this
  · rw [div_le_iff₀ (by positivity)]; nlinarith
  · beta_reduce; rw [show (n : ℝ) * Real.pi / L * (L / (2 * n)) = Real.pi / 2 by field_simp, Real.sin_pi_div_two]; simp [abs_of_pos hε]
  · rintro _ ⟨x, -, rfl⟩
    beta_reduce; rw [sub_self, mul_zero, neg_zero, Real.exp_zero, mul_one, abs_mul, abs_of_pos hε]; exact mul_le_of_le_one_right hε.le (Real.abs_sin_le_one _)
example := obratna_funkcija 1 1 1 1 1 one_pos one_pos le_rfl
/-- Amplituda ob t = 0 raste z n čez vse meje pri vsakem ε > 0; zvezne odvisnosti od končnega podatka ni.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#obratna-amplituda
besedilo: »Ob $t = 0$ je njena amplituda $\varepsilon e^{a(n\pi/L)^2\tau}$, ki z $n$ raste čez vse meje, čeprav je končni podatek poljubno majhen. Zvezne odvisnosti od podatkov ni.« -/
theorem obratna_amplituda (a L τ : ℝ) (ha : 0 < a) (hL : 0 < L) (hτ : 0 < τ) : (∀ (ε : ℝ) (n : ℕ), ε * Real.exp (-(a * ((n : ℝ) * Real.pi / L) ^ 2 * (0 - τ))) = ε * Real.exp (a * ((n : ℝ) * Real.pi / L) ^ 2 * τ)) ∧ (∀ ε > 0, Tendsto (fun n : ℕ => ε * Real.exp (a * ((n : ℝ) * Real.pi / L) ^ 2 * τ)) atTop atTop) ∧
    ∀ ε > 0, ∀ M : ℝ, ∃ u : ℝ → ℝ → ℝ, (∀ x t, Topl a u x t) ∧ (∀ t, u 0 t = 0 ∧ u L t = 0) ∧ (∀ x, |u x τ| ≤ ε) ∧ ∃ x ∈ Icc 0 L, M < |u x 0| := by
  have T : ∀ ε > 0, Tendsto (fun n : ℕ => ε * Real.exp (a * ((n : ℝ) * Real.pi / L) ^ 2 * τ)) atTop atTop := fun ε hε => by
    refine (Real.tendsto_exp_atTop.comp ?_).const_mul_atTop hε; (have p := Real.pi_pos; refine (((tendsto_pow_atTop two_ne_zero).comp (tendsto_natCast_atTop_atTop (R := ℝ))).const_mul_atTop (show 0 < a * (Real.pi / L) ^ 2 * τ by positivity)).congr fun n => ?_); simp only [Function.comp]; ring
  refine ⟨fun ε n => by congr 2; ring, T, fun ε hε M => ?_⟩; (obtain ⟨n, h1, h2⟩ := ((T ε hε).eventually_gt_atTop M |>.and (eventually_ge_atTop 1)).exists; have n1 : (1 : ℝ) ≤ n := by exact_mod_cast h2); obtain ⟨a1, a2, -⟩ := obratna_funkcija a L τ ε n hL hε h2
  refine ⟨_, a1, a2, fun x => ?_, L / (2 * n), ⟨by positivity, by rw [div_le_iff₀ (by positivity)]; nlinarith⟩, ?_⟩
  · beta_reduce; rw [sub_self, mul_zero, neg_zero, Real.exp_zero, mul_one, abs_mul, abs_of_pos hε]; exact mul_le_of_le_one_right hε.le (Real.abs_sin_le_one _)
  · beta_reduce; rw [show (n : ℝ) * Real.pi / L * (L / (2 * n)) = Real.pi / 2 by field_simp, Real.sin_pi_div_two, mul_one, abs_of_pos (by positivity), show -(a * ((n : ℝ) * Real.pi / L) ^ 2 * (0 - τ)) = a * ((n : ℝ) * Real.pi / L) ^ 2 * τ by ring]; exact h1
example := obratna_amplituda 1 1 1 one_pos one_pos one_pos
/-! ## Bolj natančno in kviz -/
/-- Transformirana enačba û_t = −ak²û ima natanko rešitve û = f̂(k) e^{−ak²t}.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#os-transformiranka
besedilo: »zato je $\hat u_t = -ak^2\hat u$ in $\hat u = \hat f(k)e^{-ak^2t}$« -/
theorem os_transformiranka (a k : ℝ) (fh : ℝ) (uh : ℝ → ℝ) : (uh 0 = fh ∧ ∀ t, HasDerivAt uh (-(a * k ^ 2) * uh t) t) ↔ ∀ t, uh t = fh * Real.exp (-(a * k ^ 2 * t)) := by rw [casovni_del]; refine ⟨fun ⟨h0, h⟩ t => by rw [h t, h0], fun h => ?_⟩; (have : uh 0 = fh := by simpa using h 0); exact ⟨this, fun t => by rw [this, h t]⟩
example := os_transformiranka 1 1 1 (fun t => Real.exp (-(1 * 1 ^ 2 * t)))
/-- Zvezna omejena f ≥ 0, ki ni povsod nič, da z integralom na vsej osi povsod pozitivno temperaturo ob vsakem t > 0.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#os-pozitivnost
besedilo: »Če je $f \ge 0$ in ni povsod nič, je $u > 0$ povsod takoj po začetku.« -/
theorem os_pozitivnost (f : ℝ → ℝ) (a M : ℝ) (ha : 0 < a) (hf : Continuous f) (hM : ∀ s, f s ≤ M) (h0 : ∀ s, 0 ≤ f s) (h1 : ∃ s, f s ≠ 0) (x t : ℝ) (ht : 0 < t) : 0 < 1 / √(4 * Real.pi * a * t) * ∫ s, f s * Real.exp (-(x - s) ^ 2 / (4 * a * t)) := by
  (have p := Real.pi_pos; have b : 0 < 1 / (4 * a * t) := by positivity); (have g : MeasureTheory.Integrable fun s : ℝ => Real.exp (-(1 / (4 * a * t)) * (s - x) ^ 2) := (integrable_exp_neg_mul_sq b).comp_sub_right x); have e : ∀ s, Real.exp (-(x - s) ^ 2 / (4 * a * t)) = Real.exp (-(1 / (4 * a * t)) * (s - x) ^ 2) := fun s => by congr 1; ring
  have c : Continuous fun s => f s * Real.exp (-(x - s) ^ 2 / (4 * a * t)) := by fun_prop
  have i : MeasureTheory.Integrable fun s => f s * Real.exp (-(x - s) ^ 2 / (4 * a * t)) := (g.const_mul M).mono' c.aestronglyMeasurable (.of_forall fun s => by beta_reduce; rw [e, Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (h0 s) (Real.exp_pos _).le)]; exact mul_le_mul_of_nonneg_right (hM s) (Real.exp_pos _).le)
  refine mul_pos (by positivity) ((MeasureTheory.integral_pos_iff_support_of_nonneg (fun s => mul_nonneg (h0 s) (Real.exp_pos _).le) i).mpr ?_); obtain ⟨s, hs⟩ := h1; exact c.isOpen_support.measure_pos _ ⟨s, mul_ne_zero hs (Real.exp_pos _).ne'⟩
example := os_pozitivnost (fun _ => 1) 1 1 one_pos continuous_const (fun _ => le_rfl) (fun _ => zero_le_one) ⟨0, one_ne_zero⟩ 0 1 one_pos
/-- Hadamardova funkcija. -/
noncomputable def ha (n : ℕ) (x y : ℝ) : ℝ := 1 / (n : ℝ) ^ 2 * (Real.sin (n * x) * Real.sinh (n * y))
/-- Funkcija reši Laplaceovo enačbo z »začetnima« pogojema.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#hadamard-pogoja
besedilo: »**Hadamardov zgled.** Laplaceovo enačbo opremimo z »začetnima« pogojema $u(x, 0) = 0$ in $u_y(x, 0) = \frac1n\sin nx$. Rešitev je« -/
theorem hadamard_pogoja (n : ℕ) (hn : 1 ≤ n) : (∀ x y, Lap (ha n) x y) ∧ (∀ x, ha n x 0 = 0) ∧ ∀ x, HasDerivAt (fun y => ha n x y) (1 / n * Real.sin (n * x)) 0 := by
  (have n0 : (n : ℝ) ≠ 0 := by exact_mod_cast (by omega : n ≠ 0)); refine ⟨fun x y => ?_, fun x => by simp [ha], fun x => ?_⟩
  · have a := (lapm n x y).1; have b := (lapm n x y).2; obtain ⟨p, q, h1, h2, h⟩ := (lapc a b).mpr (by ring); exact ⟨_, _, d2mul _ h1, d2mul _ h2, by rw [← mul_add, h, mul_zero]⟩
  · refine HasDerivAt.congr_deriv (f' := 1 / (n : ℝ) ^ 2 * (Real.sin (n * x) * (n * Real.cosh (n * 0)))) (by unfold ha; odv) (by simp; field_simp)
example := hadamard_pogoja 1 le_rfl
/-- pomozno -/ theorem shs {z : ℝ} (hz : 0 ≤ z) : z ^ 3 / 12 ≤ Real.sinh z := by have a := Real.sum_le_exp_of_nonneg hz 4; simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial] at a; norm_num at a; have b := Real.exp_le_one_iff.mpr (neg_nonpos.mpr hz); rw [Real.sinh_eq]; nlinarith [sq_nonneg z]
/-- pomozno -/ theorem haM {y : ℝ} (hy : 0 < y) : Tendsto (fun n : ℕ => Real.sinh (n * y) / (n : ℝ) ^ 2) atTop atTop := by
  refine tendsto_atTop_mono' atTop ?_ ((tendsto_natCast_atTop_atTop (R := ℝ)).const_mul_atTop (show 0 < y ^ 3 / 12 by positivity)); filter_upwards [eventually_ge_atTop 1] with n hn; (have n1 : (0 : ℝ) < n := by exact_mod_cast hn); rw [le_div_iff₀ (by positivity)]
  exact le_trans (by rw [mul_pow]; exact le_of_eq (by ring)) (shs (by positivity : 0 ≤ (n : ℝ) * y))
/-- pomozno -/ theorem haA {n : ℕ} (hn : 1 ≤ n) {y : ℝ} (hy : 0 < y) : IsGreatest (range fun x => |ha n x y|) (Real.sinh (n * y) / (n : ℝ) ^ 2) := by
  (have n1 : (0 : ℝ) < n := by exact_mod_cast hn); have s := Real.sinh_pos_iff.mpr (by positivity : 0 < (n : ℝ) * y); constructor
  · refine ⟨Real.pi / 2 / n, ?_⟩; beta_reduce; rw [ha, show (n : ℝ) * (Real.pi / 2 / n) = Real.pi / 2 by field_simp, Real.sin_pi_div_two, one_mul, abs_of_pos (by positivity)]; ring
  · rintro _ ⟨x, rfl⟩
    beta_reduce; rw [ha, abs_mul, abs_mul, abs_of_pos s, abs_of_pos (by positivity : 0 < 1 / (n : ℝ) ^ 2), one_div_mul_eq_div]; gcongr; exact mul_le_of_le_one_left s.le (Real.abs_sin_le_one _)
/-- Hadamardova rešitev in njena amplituda na višini y > 0.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#hadamard-resitev
besedilo: »$$u = \frac{1}{n^2}\sin nx\,\sinh ny$$« -/
theorem hadamard_resitev (n : ℕ) (hn : 1 ≤ n) : (∀ x y, ha n x y = 1 / (n : ℝ) ^ 2 * Real.sin (n * x) * Real.sinh (n * y)) ∧ (∀ x y, Lap (ha n) x y) ∧ ∀ y > 0, IsGreatest (range fun x => |ha n x y|) (Real.sinh (n * y) / (n : ℝ) ^ 2) := ⟨fun x y => by rw [ha]; ring, (hadamard_pogoja n hn).1, fun _ hy => haA hn hy⟩
example := hadamard_resitev 1 le_rfl
/-- Podatki gredo enakomerno proti nič, amplituda pri vsakem y > 0 pa čez vse meje: ni zvezne odvisnosti.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#hadamard-sklep
besedilo: »Ko $n$ raste, gredo podatki proti nič, rešitev pri vsakem $y > 0$ pa ima amplitudo čez vse meje. Eliptična enačba z začetnimi pogoji namesto pogoja po celem robu je zato slabo postavljena.« -/
theorem hadamard_sklep : (∀ (n : ℕ) (x : ℝ), 1 ≤ n → |1 / (n : ℝ) * Real.sin (n * x)| ≤ 1 / n) ∧ Tendsto (fun n : ℕ => 1 / (n : ℝ)) atTop (𝓝 0) ∧ (∀ y > 0, Tendsto (fun n : ℕ => Real.sinh (n * y) / (n : ℝ) ^ 2) atTop atTop) ∧
    ∀ y > 0, ∀ ε > 0, ∀ M : ℝ, ∃ u : ℝ → ℝ → ℝ, (∀ x y, Lap u x y) ∧ (∀ x, u x 0 = 0) ∧ (∀ x, ∃ d, HasDerivAt (fun y => u x y) d 0 ∧ |d| ≤ ε) ∧ ∃ x, M < |u x y| := by
  have B : ∀ (n : ℕ) (x : ℝ), 1 ≤ n → |1 / (n : ℝ) * Real.sin (n * x)| ≤ 1 / n := fun n x hn => by rw [abs_mul, abs_of_nonneg (by positivity)]; exact mul_le_of_le_one_right (by positivity) (Real.abs_sin_le_one _)
  refine ⟨B, tendsto_one_div_atTop_nhds_zero_nat, fun _ hy => haM hy, fun y hy ε hε M => ?_⟩; obtain ⟨n, ⟨h1, h2⟩, h3⟩ := (((haM hy).eventually_gt_atTop M).and ((tendsto_one_div_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually_lt_const hε) |>.and (eventually_ge_atTop 1)).exists; obtain ⟨a, b, c⟩ := hadamard_pogoja n h3; obtain ⟨x, hx⟩ := (haA h3 hy).1
  exact ⟨ha n, a, b, fun x => ⟨_, c x, (B n x h3).trans h2.le⟩, x, by beta_reduce at hx; rw [hx]; exact h1⟩
example := hadamard_sklep.2.2.1 1 one_pos
/-- Vsota rešitev enačbe u_t = u_xx + 1 zadošča u_t = u_xx + 2, prvotni pa ne.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#kviz-nehomogena
besedilo: »Enačba je nehomogena: vsota dveh rešitev zadošča $u_t = u_{xx} + 2$.« -/
theorem kviz_nehomogena (u v : ℝ → ℝ → ℝ) (x t p q r s : ℝ) (h1 : HasDerivAt (fun s => u x s) p t) (h2 : D2 (fun y => u y t) x q) (h3 : HasDerivAt (fun s => v x s) r t) (h4 : D2 (fun y => v y t) x s) (hu : p = q + 1) (hv : r = s + 1) :
    HasDerivAt (fun s => u x s + v x s) (p + r) t ∧ D2 (fun y => u y t + v y t) x (q + s) ∧ p + r = (q + s) + 2 ∧ p + r ≠ (q + s) + 1 :=
  ⟨h1.fun_add h3, d2add h2 h4, by linarith, fun h => by linarith⟩
example := kviz_nehomogena (fun _ t => t) (fun _ t => t) 0 0 1 0 1 0 (hasDerivAt_id' _) (d2con _ _) (hasDerivAt_id' _) (d2con _ _) (by norm_num) (by norm_num)
/-- Toplotna enačba a u_xx − u_t = 0 ima A = a, B = C = 0; Laplaceova ima A = C = 1, B = 0.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#kviz-tip
besedilo: »Pri toplotni enačbi je $B^2 - AC = 0$, ker drugega odvoda po času ni. Brez časovnega odvoda ostane $u_{xx} + u_{yy} = 0$ z $B^2 - AC = -1$.« -/
theorem kviz_tip (a : ℝ) (ha : a ≠ 0) : 0 ^ 2 - a * 0 = 0 ∧ Par a 0 0 ∧ (0 ^ 2 - 1 * 1 : ℝ) = -1 ∧ Eli 1 0 1 := ⟨by ring, parabolicna.2 a ha, by norm_num, elipticna.2⟩
example := kviz_tip 1 one_ne_zero
/-- Pogoj na izoliranem koncu in vrednost odvoda pri k = nπ/L.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#kviz-izoliran
besedilo: »Odvod $\cos kL$ mora biti nič, zato je $k_n = \frac{(2n-1)\pi}{2L}$. Pri $k = \frac{n\pi}{L}$ je odvod na koncu $\pm k$.« -/
theorem kviz_izoliran (L k : ℝ) (hL : 0 < L) (hk : 0 < k) : HasDerivAt (fun x => Real.sin (k * x)) (k * Real.cos (k * L)) L ∧ (k * Real.cos (k * L) = 0 ↔ ∃ n : ℕ, 1 ≤ n ∧ k = (2 * n - 1) * Real.pi / (2 * L)) ∧ ∀ n : ℕ, k = n * Real.pi / L → k * Real.cos (k * L) = k ∨ k * Real.cos (k * L) = -k := by
  refine ⟨dsin k L, by rw [mul_eq_zero, or_iff_right hk.ne', coskl hL hk], fun n h => ?_⟩; (have : Real.cos (k * L) = (-1) ^ n := by rw [h, div_mul_cancel₀ _ hL.ne', Real.cos_nat_mul_pi]); rw [this]; rcases neg_one_pow_eq_or ℝ n with h | h <;> rw [h] <;> simp
example := kviz_izoliran 1 1 one_pos one_pos
/-- Trikotni začetni odmik z grafa (v cm, x v m). -/
noncomputable def tri (x : ℝ) : ℝ := max 0 (8 - 2 * |x|)
/-- pomozno -/ theorem trv : tri 2 = 4 ∧ tri 3 = 2 ∧ tri 4 = 0 ∧ tri 5 = 0 ∧ tri 6 = 0 := by simp only [tri]; norm_num [abs_of_pos]
/-- Odmik ob t = 0 v x = 4 je 0, ob t = 1 pa 2.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#kviz-zacetni-odmik
besedilo: »Odčital si začetni odmik v $x = 4\,\mathrm{m}$, val pa je medtem že prišel.« -/
theorem kviz_zacetni_odmik : tri 4 = 0 ∧ dal tri (fun _ => 0) 2 4 0 = 0 ∧ dal tri (fun _ => 0) 2 4 1 = 2 ∧ (0 : ℝ) ≠ 2 := by obtain ⟨a, -, b, -, c⟩ := trv; refine ⟨b, by simp [dal, b], ?_, by norm_num⟩; rw [dal, show (4 : ℝ) - 2 * 1 = 2 by norm_num, show (4 : ℝ) + 2 * 1 = 6 by norm_num, a, c]; norm_num
/-- S premikom 1 m bi dobili 1; ct je 2 m.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#kviz-premik
besedilo: »Uporabil si premik $1\,\mathrm{m}$; upoštevaj, da je $ct = 2\,\mathrm{m}$.« -/
theorem kviz_premik : (tri (4 - 1) + tri (4 + 1)) / 2 = 1 ∧ (2 * 1 : ℝ) = 2 ∧ dal tri (fun _ => 0) 2 4 1 ≠ 1 := by obtain ⟨-, a, -, b, -⟩ := trv; refine ⟨by rw [show (4 : ℝ) - 1 = 3 by norm_num, show (4 : ℝ) + 1 = 5 by norm_num, a, b]; norm_num, by norm_num, by rw [kviz_zacetni_odmik.2.2.1]; norm_num⟩
/-- Odmik po d'Alembertovi formuli z ničelno začetno hitrostjo.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#kviz-dalembert
besedilo: »$u(4, 1) = \frac12\left(\varphi(2) + \varphi(6)\right) = \frac12(4 + 0) = 2\,\mathrm{cm}$.« -/
theorem kviz_dalembert : dal tri (fun _ => 0) 2 4 1 = 1 / 2 * (tri 2 + tri 6) ∧ tri 2 = 4 ∧ tri 6 = 0 ∧ 1 / 2 * (tri 2 + tri 6) = 2 := by (obtain ⟨a, -, b, -, c⟩ := trv; have : 1 / 2 * (tri 2 + tri 6) = 2 := by rw [a, c]; norm_num); exact ⟨by rw [this, kviz_zacetni_odmik.2.2.1], a, c, this⟩
/-- Čas odboja v primerjavi s časoma zapiranja; polni skok ob ustavitvi hitrosti v₀.
trditev: UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe#kviz-odboj
besedilo: »Odboj se vrne po $2 \cdot 900/1200 = 1{,}5\,\mathrm{s}$. Zapiranje v $1\,\mathrm{s}$ se konča prej in ob ventilu nastane polni skok $\rho cv_0$. Pri $3\,\mathrm{s}$ odboj skok zmanjša.« -/
theorem kviz_odboj : (2 * 900 / 1200 : ℝ) = 1.5 ∧ (1 : ℝ) < 2 * 900 / 1200 ∧ (2 * 900 / 1200 : ℝ) < 3 ∧ ∀ r c v0 p : ℝ, 0 < r → 0 < c → (v0 - p / (r * c) = 0 ↔ p = r * c * v0) := ⟨by norm_num, by norm_num, by norm_num, udar_skok.1⟩
example := kviz_odboj.2.2.2 1 1 1 1 one_pos one_pos


end Evklid.Lekcije.UNI_ULFS_PDEKOMPL.ParcialneDiferencialneEnacbe
