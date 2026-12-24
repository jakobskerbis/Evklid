/-
vir: content/lessons/UNI-UMFS-MEH2/ravninsko-napetostno-stanje.md
sha256: 3b34832f7d0354af2cc93b8b61a1903f23fbd14bf85c07b839592ab4e526a1b1
Model: ravninsko stanje v točki so števila sx, sy, t (σ_x, σ_y, τ_xy v MPa; na ploskvah z normalama x in y deluje ista τ_xy, v smeri z ni napetosti). Napetosti na zavrteni ploskvi sta
rešitvi ravnovesja sil na klin (`Klin`, `klin_iff`), transformacijski enačbi `sig` in `tau` sta torej izpeljani. Koti so v radianih, `st` pretvori stopinje v radiane, `deg` nazaj.
Glavni napetosti (`Gl`) sta največja in najmanjša vrednost `sig` po vseh kotih, največji strig (`Smax`) je največja vrednost |tau| po vseh kotih; izrazi σ_s ± R in R so izpeljani.
`smer` = ½ arctan(2τ_xy/(σ_x − σ_y)) je kot glavne smeri za σ_x > σ_y. »≈« so meje na zapisana mesta.
Ni v Leanu: formuli σ = F/A in τ = Tr/I_p (drugi lekciji), da kreda in kost počita v smeri glavnega natega in jeklo zaradi striga (lastnost snovi), dogovor o predznakih, risanje
kroga, da je tako obremenjena površina cevi in posod, zgodba, besedila nalog, seznam izpitnih vprašanj 175, 176, 179, 180, ponujeni odgovori kviza.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_UMFS_MEH2.RavninskoNapetostnoStanje

open Real Set

/-! ## Orodje -/

/-- Stopinje v radiane. -/
noncomputable def st (x : ℝ) : ℝ := x * π / 180
/-- Radiani v stopinje. -/
noncomputable def deg (x : ℝ) : ℝ := x * 180 / π
/-- Srednja napetost. -/
noncomputable def sred (sx sy : ℝ) : ℝ := (sx + sy) / 2
/-- Polmer Mohrovega kroga. -/
noncomputable def pol (sx sy t : ℝ) : ℝ := √(((sx - sy) / 2) ^ 2 + t ^ 2)
/-- Normalna napetost na ploskvi z normalo pod kotom f. -/
noncomputable def sig (sx sy t f : ℝ) : ℝ := sred sx sy + (sx - sy) / 2 * cos (2 * f) + t * sin (2 * f)
/-- Strižna napetost na ploskvi z normalo pod kotom f. -/
noncomputable def tau (sx sy t f : ℝ) : ℝ := -((sx - sy) / 2) * sin (2 * f) + t * cos (2 * f)
/-- Ravnovesje klina s poševno ploskvijo A (normala pod kotom f): normalna napetost s in strižna u na njej, na ploskvi A cos f delujeta −σ_x in −τ_xy, na ploskvi A sin f pa −τ_xy in −σ_y;
vsota sil v smeri x in v smeri y je nič. -/
def Klin (sx sy t A f s u : ℝ) : Prop :=
  A * (s * cos f - u * sin f) - A * cos f * sx - A * sin f * t = 0 ∧ A * (s * sin f + u * cos f) - A * cos f * t - A * sin f * sy = 0
/-- Glavni napetosti: največja in najmanjša normalna napetost med vsemi ploskvami. -/
def Gl (sx sy t s₁ s₂ : ℝ) : Prop := IsGreatest (range (sig sx sy t)) s₁ ∧ IsLeast (range (sig sx sy t)) s₂
/-- Največja strižna napetost v ravnini. -/
def Smax (sx sy t m : ℝ) : Prop := IsGreatest (range fun f => |tau sx sy t f|) m
/-- Kot glavne smeri od osi x (za σ_x > σ_y). -/
noncomputable def smer (sx sy t : ℝ) : ℝ := arctan (2 * t / (sx - sy)) / 2

/-- pomozno -/
theorem kor (x a e : ℝ) (h0 : 0 < e) (h1 : 0 ≤ a - e) (h2 : (a - e) ^ 2 < x) (h3 : x < (a + e) ^ 2) : |√x - a| < e := by
  have he : 0 < a + e := by linarith
  rw [abs_lt]
  constructor
  · linarith [Real.lt_sqrt_of_sq_lt h2]
  · linarith [(Real.sqrt_lt' he).2 h3]
/-- pomozno -/
theorem s3 : 1.73205 < √3 ∧ √3 < 1.73206 := ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩
/-- pomozno -/
theorem k30 : 2 * st 30 = π / 3 := by rw [st]; ring
/-- pomozno -/
theorem k45 : 2 * st 45 = π / 2 := by rw [st]; ring
/-- pomozno -/
theorem k60 : 2 * st 60 = π - π / 3 := by rw [st]; ring
/-- pomozno -/
theorem k90 (f : ℝ) : 2 * (f + st 90) = 2 * f + π := by rw [st]; ring
/-- pomozno -/
theorem p45 (f : ℝ) : 2 * (f + st 45) = 2 * f + π / 2 := by rw [st]; ring
/-- pomozno -/
theorem m45 (f : ℝ) : 2 * (f - st 45) = 2 * f - π / 2 := by rw [st]; ring
/-- pomozno -/
theorem deg_st (x : ℝ) : deg (st x) = x := by have := pi_pos.ne'; rw [deg, st]; field_simp
/-- pomozno -/
theorem deg_add (x y : ℝ) : deg (x + y) = deg x + deg y := by rw [deg, deg, deg]; ring
/-- pomozno -/
theorem deg_sub (x y : ℝ) : deg (x - y) = deg x - deg y := by rw [deg, deg, deg]; ring

/-- Delne vsote vrste omejujejo arctan.
pomozno -/
theorem arctan_meje (x : ℝ) (h0 : 0 ≤ x) (h1 : x < 1) (k : ℕ) : ∑ i ∈ Finset.range (2 * k), (-1) ^ i * (x ^ (2 * i + 1) / ((2 * i + 1 : ℕ) : ℝ)) ≤ arctan x ∧
    arctan x ≤ ∑ i ∈ Finset.range (2 * k + 1), (-1) ^ i * (x ^ (2 * i + 1) / ((2 * i + 1 : ℕ) : ℝ)) := by
  have hs := Real.hasSum_arctan (x := x) (by rw [Real.norm_eq_abs, abs_lt]; constructor <;> linarith)
  have ht := hs.tendsto_sum_nat
  simp only [mul_div_assoc] at ht
  have hfa : Antitone (fun i : ℕ => x ^ (2 * i + 1) / ((2 * i + 1 : ℕ) : ℝ)) := by
    refine antitone_nat_of_succ_le (fun i => ?_)
    apply div_le_div₀ (pow_nonneg h0 _) (pow_le_pow_of_le_one h0 h1.le (by omega)) (by positivity)
    exact_mod_cast (by omega : 2 * i + 1 ≤ 2 * (i + 1) + 1)
  exact ⟨hfa.alternating_series_le_tendsto ht k, hfa.tendsto_le_alternating_series ht k⟩
/-- pomozno -/
theorem a34 : 36.865 < deg (arctan (3 / 4)) ∧ deg (arctan (3 / 4)) < 36.875 := by
  obtain ⟨hL, hU⟩ := arctan_meje (3 / 4) (by norm_num) (by norm_num) 6
  norm_num [Finset.sum_range_succ] at hL hU
  have h1 := pi_gt_d6; have h2 := pi_lt_d6
  rw [deg, lt_div_iff₀ pi_pos, div_lt_iff₀ pi_pos]
  constructor <;> nlinarith

/-- pomozno -/
theorem pol_nn (sx sy t : ℝ) : 0 ≤ pol sx sy t := sqrt_nonneg _
/-- pomozno -/
theorem pol_sq (sx sy t : ℝ) : pol sx sy t ^ 2 = ((sx - sy) / 2) ^ 2 + t ^ 2 := sq_sqrt (by positivity)
/-- pomozno -/
theorem pol_eq {sx sy t R : ℝ} (h0 : 0 ≤ R) (h : ((sx - sy) / 2) ^ 2 + t ^ 2 = R ^ 2) : pol sx sy t = R := by rw [pol, h, sqrt_sq h0]
/-- pomozno -/
theorem krog (sx sy t f : ℝ) : (sig sx sy t f - sred sx sy) ^ 2 + tau sx sy t f ^ 2 = pol sx sy t ^ 2 := by
  rw [pol_sq, sig, tau]; linear_combination (((sx - sy) / 2) ^ 2 + t ^ 2) * sin_sq_add_cos_sq (2 * f)
/-- Vsako stanje ima glavno smer: (a, τ) = R (cos θ, sin θ).
pomozno -/
theorem oblika (sx sy t : ℝ) : ∃ θ, (sx - sy) / 2 = pol sx sy t * cos θ ∧ t = pol sx sy t * sin θ := by
  have e : ‖(⟨(sx - sy) / 2, t⟩ : ℂ)‖ = pol sx sy t := by rw [Complex.norm_def, Complex.normSq_apply, pol]; congr 1; ring
  exact ⟨Complex.arg ⟨(sx - sy) / 2, t⟩, by rw [← e, Complex.norm_mul_cos_arg], by rw [← e, Complex.norm_mul_sin_arg]⟩
/-- pomozno -/
theorem valna {sx sy t θ : ℝ} (h1 : (sx - sy) / 2 = pol sx sy t * cos θ) (h2 : t = pol sx sy t * sin θ) (f : ℝ) :
    sig sx sy t f = sred sx sy + pol sx sy t * cos (2 * f - θ) ∧ tau sx sy t f = -(pol sx sy t * sin (2 * f - θ)) := by
  rw [cos_sub, sin_sub, sig, tau]
  constructor
  · linear_combination cos (2 * f) * h1 + sin (2 * f) * h2
  · linear_combination -sin (2 * f) * h1 + cos (2 * f) * h2
/-- pomozno -/
theorem gl (sx sy t : ℝ) : Gl sx sy t (sred sx sy + pol sx sy t) (sred sx sy - pol sx sy t) := by
  obtain ⟨θ, h1, h2⟩ := oblika sx sy t
  have R := pol_nn sx sy t
  refine ⟨⟨⟨θ / 2, ?_⟩, ?_⟩, ⟨⟨(θ + π) / 2, ?_⟩, ?_⟩⟩
  · rw [(valna h1 h2 _).1, show 2 * (θ / 2) - θ = 0 by ring, cos_zero, mul_one]
  · rintro _ ⟨f, rfl⟩; rw [(valna h1 h2 _).1]; nlinarith [cos_le_one (2 * f - θ)]
  · rw [(valna h1 h2 _).1, show 2 * ((θ + π) / 2) - θ = π by ring, cos_pi]; ring
  · rintro _ ⟨f, rfl⟩; rw [(valna h1 h2 _).1]; nlinarith [neg_one_le_cos (2 * f - θ)]
/-- pomozno -/
theorem gl_iff {sx sy t a b : ℝ} : Gl sx sy t a b ↔ a = sred sx sy + pol sx sy t ∧ b = sred sx sy - pol sx sy t :=
  ⟨fun h => ⟨h.1.unique (gl sx sy t).1, h.2.unique (gl sx sy t).2⟩, fun h => by rw [h.1, h.2]; exact gl sx sy t⟩
/-- pomozno -/
theorem abs_tau_le (sx sy t f : ℝ) : |tau sx sy t f| ≤ pol sx sy t :=
  abs_le_of_sq_le_sq (by nlinarith [krog sx sy t f, sq_nonneg (sig sx sy t f - sred sx sy)]) (pol_nn _ _ _)
/-- Zasuk za 45°: normalna napetost je σ_s + τ, strižna −(σ − σ_s).
pomozno -/
theorem za45 (sx sy t f : ℝ) : sig sx sy t (f + st 45) = sred sx sy + tau sx sy t f ∧ tau sx sy t (f + st 45) = -(sig sx sy t f - sred sx sy) := by
  simp only [sig, tau, p45, cos_add_pi_div_two, sin_add_pi_div_two]; constructor <;> ring
/-- pomozno -/
theorem zam45 (sx sy t f : ℝ) : sig sx sy t (f - st 45) = sred sx sy - tau sx sy t f ∧ tau sx sy t (f - st 45) = sig sx sy t f - sred sx sy := by
  simp only [sig, tau, m45, cos_sub_pi_div_two, sin_sub_pi_div_two]; constructor <;> ring
/-- Zasuk za 90°: nasprotna točka kroga.
pomozno -/
theorem za90 (sx sy t f : ℝ) : sig sx sy t (f + st 90) = 2 * sred sx sy - sig sx sy t f ∧ tau sx sy t (f + st 90) = -tau sx sy t f := by
  simp only [sig, tau, k90, cos_add_pi, sin_add_pi]; constructor <;> ring
/-- pomozno -/
theorem smax (sx sy t : ℝ) : Smax sx sy t (pol sx sy t) := by
  obtain ⟨f, hf⟩ := (gl sx sy t).1.1
  refine ⟨⟨f + st 45, ?_⟩, ?_⟩
  · simp only [(za45 sx sy t f).2, hf, add_sub_cancel_left, abs_neg, abs_of_nonneg (pol_nn sx sy t)]
  · rintro _ ⟨g, rfl⟩; exact abs_tau_le _ _ _ _
/-- pomozno -/
theorem smax_iff {sx sy t m : ℝ} : Smax sx sy t m ↔ m = pol sx sy t :=
  ⟨fun h => h.unique (smax sx sy t), fun h => by rw [h]; exact smax sx sy t⟩
/-- Strig je nič natanko na ploskvah z največjo ali najmanjšo normalno napetostjo.
pomozno -/
theorem brez_striga (sx sy t f : ℝ) : tau sx sy t f = 0 ↔ sig sx sy t f = sred sx sy + pol sx sy t ∨ sig sx sy t f = sred sx sy - pol sx sy t := by
  have k := krog sx sy t f
  constructor
  · intro h
    rw [h, zero_pow two_ne_zero, add_zero] at k
    rcases sq_eq_sq_iff_eq_or_eq_neg.1 k with h | h
    · exact Or.inl (by linarith)
    · exact Or.inr (by linarith)
  · rintro (h | h) <;> rw [h] at k <;> exact pow_eq_zero_iff two_ne_zero |>.1 (by linear_combination k)
/-- pomozno -/
theorem odvod (sx sy t f : ℝ) : HasDerivAt (sig sx sy t) (2 * tau sx sy t f) f := by
  have d : HasDerivAt (fun x : ℝ => 2 * x) 2 f := by simpa using (hasDerivAt_id' f).const_mul 2
  exact (((d.cos.const_mul ((sx - sy) / 2)).const_add (sred sx sy)).add (d.sin.const_mul t)).congr_deriv (by rw [tau]; ring)
/-- Pri σ_x > σ_y je (a, τ) = R (cos 2φ₀, sin 2φ₀) s kotom φ₀ iz obrazca za tangens.
pomozno -/
theorem smer_l {sx sy t : ℝ} (h : sy < sx) : (sx - sy) / 2 = pol sx sy t * cos (2 * smer sx sy t) ∧ t = pol sx sy t * sin (2 * smer sx sy t) := by
  have a : 0 < (sx - sy) / 2 := by linarith
  have e : 2 * smer sx sy t = arctan (t / ((sx - sy) / 2)) := by rw [smer, mul_div_cancel₀ _ two_ne_zero]; congr 1; field_simp
  generalize ha : (sx - sy) / 2 = A at a
  have p : pol sx sy t = A * √(1 + (t / A) ^ 2) := by
    rw [pol, ha, ← sqrt_sq a.le, ← sqrt_mul (sq_nonneg _), sqrt_sq a.le]; congr 1; field_simp
  have q : √(1 + (t / A) ^ 2) ≠ 0 := (sqrt_pos.2 (by positivity)).ne'
  rw [e, ha, p, cos_arctan, sin_arctan]
  constructor <;> field_simp
/-- pomozno -/
theorem pol_pos {sx sy t : ℝ} (h : sy < sx) : 0 < pol sx sy t := by
  have : 0 < sx - sy := by linarith
  exact sqrt_pos.2 (by positivity)
/-- V polkrogu (−90°, 90°] je natanko ena smer z napetostjo σ₁: kot φ₀.
pomozno -/
theorem smer_1 {sx sy t : ℝ} (h : sy < sx) (f : ℝ) (hf : f ∈ Ioc (-(π / 2)) (π / 2)) : sig sx sy t f = sred sx sy + pol sx sy t ↔ f = smer sx sy t := by
  have ⟨h1, h2⟩ := smer_l (t := t) h
  have b1 := arctan_lt_pi_div_two (2 * t / (sx - sy)); have b2 := neg_pi_div_two_lt_arctan (2 * t / (sx - sy))
  have e : 2 * smer sx sy t = arctan (2 * t / (sx - sy)) := by rw [smer]; ring
  have := pi_pos
  rw [(valna h1 h2 f).1, add_right_inj, mul_eq_left₀ (pol_pos h).ne', cos_eq_one_iff_of_lt_of_lt (by rw [e]; linarith [hf.1]) (by rw [e]; linarith [hf.2])]
  constructor <;> intro k <;> linarith
/-- pomozno -/
theorem smer_mn {sx sy t : ℝ} (h : sy < sx) : {f ∈ Ioc (-(π / 2)) (π / 2) | sig sx sy t f = sred sx sy + pol sx sy t} = {smer sx sy t} := by
  have b1 := arctan_lt_pi_div_two (2 * t / (sx - sy)); have b2 := neg_pi_div_two_lt_arctan (2 * t / (sx - sy)); have := pi_pos
  ext f
  constructor
  · rintro ⟨a, b⟩; exact (smer_1 h f a).1 b
  · rintro rfl
    have m : smer sx sy t ∈ Ioc (-(π / 2)) (π / 2) := by rw [smer]; constructor <;> linarith
    exact ⟨m, (smer_1 h _ m).2 rfl⟩
/-- Vse v smeri φ₀ in v pravokotni smeri.
pomozno -/
theorem smer_vse {sx sy t : ℝ} (h : sy < sx) : sig sx sy t (smer sx sy t) = sred sx sy + pol sx sy t ∧ tau sx sy t (smer sx sy t) = 0 ∧
    sig sx sy t (smer sx sy t + st 90) = sred sx sy - pol sx sy t ∧ tau sx sy t (smer sx sy t + st 90) = 0 := by
  have a : sig sx sy t (smer sx sy t) = sred sx sy + pol sx sy t := by
    have ⟨h1, h2⟩ := smer_l (t := t) h
    rw [(valna h1 h2 _).1, sub_self, cos_zero, mul_one]
  have b := (brez_striga sx sy t _).2 (Or.inl a)
  exact ⟨a, b, by rw [(za90 _ _ _ _).1, a]; ring, by rw [(za90 _ _ _ _).2, b, neg_zero]⟩
/-- Klin je v ravnovesju natanko pri napetostih iz transformacijskih enačb.
pomozno -/
theorem klin_iff {sx sy t A f s u : ℝ} (hA : A ≠ 0) : Klin sx sy t A f s u ↔ s = sig sx sy t f ∧ u = tau sx sy t f := by
  have c := sin_sq_add_cos_sq f
  have e1 : sig sx sy t f = sx * cos f ^ 2 + sy * sin f ^ 2 + 2 * t * sin f * cos f := by
    rw [sig, sred, cos_two_mul, sin_two_mul]; linear_combination -sy * c
  have e2 : tau sx sy t f = (sy - sx) * sin f * cos f + t * (cos f ^ 2 - sin f ^ 2) := by
    rw [tau, cos_two_mul, sin_two_mul]; linear_combination t * c
  rw [e1, e2, Klin]
  constructor
  · rintro ⟨h1, h2⟩
    constructor <;> refine mul_left_cancel₀ hA ?_
    · linear_combination cos f * h1 + sin f * h2 - A * s * c
    · linear_combination -sin f * h1 + cos f * h2 - A * u * c
  · rintro ⟨rfl, rfl⟩
    constructor
    · linear_combination A * (sx * cos f + t * sin f) * c
    · linear_combination A * (t * cos f + sy * sin f) * c

/-! ## Razlaga -/

/-- Osna obremenitev: na ploskvi pod kotom f je normalna napetost σ cos² f, zato je na vsaki poševni ploskvi drugačna od σ.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#mamljiva-ideja
besedilo: »Formula da napetost samo na *prečnem* prerezu. Če isto točko prerežemo poševno, dobimo drugačno napetost.« -/
theorem mamljiva_ideja (s f : ℝ) (hs : s ≠ 0) (h0 : 0 < f) (h1 : f < π) : sig s 0 0 0 = s ∧ sig s 0 0 f = s * cos f ^ 2 ∧ sig s 0 0 f ≠ s := by
  have e : sig s 0 0 f = s * cos f ^ 2 := by rw [sig, sred, cos_two_mul]; ring
  refine ⟨by rw [sig, sred, mul_zero, cos_zero]; ring, e, ?_⟩
  rw [e]; intro k
  have a : cos f ^ 2 = 1 := mul_left_cancel₀ hs (by rw [k, mul_one])
  have := sin_pos_of_pos_of_lt_pi h0 h1
  nlinarith [sin_sq_add_cos_sq f]
example := mamljiva_ideja 100 1 (by norm_num) (by norm_num) (by linarith [pi_gt_three])

/-- Osna sila F = σA na poševni ploskvi A/cos f: komponenti sile, deljeni s ploščino; ujema se s transformacijo.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#palica
besedilo: »Sila se razstavi na del pravokotno na poševno ploskev in del vzdolž nje. Poševna ploskev je obenem večja, za faktor $1/\cos\varphi$. Dobimo $\sigma_\varphi = \sigma\cos^2\varphi$ in $\lvert\tau_\varphi\rvert = \sigma\sin\varphi\cos\varphi$:« -/
theorem palica (s A f : ℝ) (hA : 0 < A) (hs : 0 ≤ s) (h0 : 0 ≤ f) (h1 : f < π / 2) :
    s * A * cos f / (A * (1 / cos f)) = s * cos f ^ 2 ∧ s * A * sin f / (A * (1 / cos f)) = s * sin f * cos f ∧
      sig s 0 0 f = s * cos f ^ 2 ∧ |tau s 0 0 f| = s * sin f * cos f := by
  have c : 0 < cos f := cos_pos_of_mem_Ioo ⟨by linarith [pi_pos], h1⟩
  have d : 0 ≤ sin f := sin_nonneg_of_nonneg_of_le_pi h0 (by linarith [pi_pos])
  refine ⟨by field_simp, by field_simp, by rw [sig, sred, cos_two_mul]; ring, ?_⟩
  rw [tau, sin_two_mul, show -((s - 0) / 2) * (2 * sin f * cos f) + 0 * cos (2 * f) = -(s * sin f * cos f) by ring, abs_neg, abs_of_nonneg (by positivity)]
example := palica 100 2 1 (by norm_num) (by norm_num) (by norm_num) (by linarith [pi_gt_three])

/-- pomozno -/
theorem palica_v (f : ℝ) : sig 100 0 0 f = 50 + 50 * cos (2 * f) ∧ tau 100 0 0 f = -(50 * sin (2 * f)) := by rw [sig, tau, sred]; constructor <;> ring
/-- Tabela, vrstica 30°.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#tabela-30
besedilo: »| $30^\circ$ | 75 | 43,3 |« -/
theorem tabela_30 : sig 100 0 0 (st 30) = 75 ∧ |(|tau 100 0 0 (st 30)|) - 43.3| < 0.05 := by
  rw [(palica_v _).1, (palica_v _).2, k30, cos_pi_div_three, sin_pi_div_three, abs_neg, abs_of_nonneg (show 0 ≤ 50 * (√3 / 2) by positivity), abs_lt]
  have := s3
  exact ⟨by norm_num, by linarith, by linarith⟩
/-- Tabela, vrstica 45°.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#tabela-45
besedilo: »| $45^\circ$ | 50 | 50 |« -/
theorem tabela_45 : sig 100 0 0 (st 45) = 50 ∧ |tau 100 0 0 (st 45)| = 50 := by
  rw [(palica_v _).1, (palica_v _).2, k45, cos_pi_div_two, sin_pi_div_two]; norm_num
/-- Tabela, vrstica 60°.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#tabela-60
besedilo: »| $60^\circ$ | 25 | 43,3 |« -/
theorem tabela_60 : sig 100 0 0 (st 60) = 25 ∧ |(|tau 100 0 0 (st 60)|) - 43.3| < 0.05 := by
  rw [(palica_v _).1, (palica_v _).2, k60, cos_pi_sub, sin_pi_sub, cos_pi_div_three, sin_pi_div_three, abs_neg, abs_of_nonneg (show 0 ≤ 50 * (√3 / 2) by positivity), abs_lt]
  have := s3
  exact ⟨by norm_num, by linarith, by linarith⟩
/-- Palica pod nategom σ > 0: na vsaki poševni ploskvi (razen vzdolžne) je strig, največji σ/2 je pod 45°.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#najvecji-45
besedilo: »Palica, ki jo »samo vlečemo«, ima v isti točki tudi strižne napetosti. Največje so na ploskvah pod $45^\circ$.« -/
theorem najvecji_45 (s f : ℝ) (hs : 0 < s) (h0 : 0 < f) (h1 : f < π / 2) : tau s 0 0 f ≠ 0 ∧ Smax s 0 0 (s / 2) ∧ |tau s 0 0 (st 45)| = s / 2 := by
  have e : ∀ f, tau s 0 0 f = -(s / 2 * sin (2 * f)) := fun f => by rw [tau]; ring
  refine ⟨?_, smax_iff.2 (pol_eq (by positivity) (by ring)).symm, ?_⟩
  · rw [e, neg_ne_zero]; exact (mul_pos (by positivity) (sin_pos_of_pos_of_lt_pi (by linarith) (by linarith))).ne'
  · rw [e, k45, sin_pi_div_two, abs_neg, mul_one, abs_of_pos (by positivity)]
example := najvecji_45 100 1 (by norm_num) (by norm_num) (by linarith [pi_gt_three])

/-- pomozno -/
theorem cisti (t f : ℝ) : sig 0 0 t f = t * sin (2 * f) ∧ tau 0 0 t f = t * cos (2 * f) := by rw [sig, tau, sred]; constructor <;> ring
/-- Čisti strig τ: pod 45° je nateg τ brez striga, na pravokotni ploskvi tlak −τ brez striga; čisti nateg σ ima pod 45° strig σ/2.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#cisti-strig
besedilo: »Čisti nateg velikosti $\tau$, striga tam ni (na pravokotni ploskvi pa tlak $-\tau$). Tabela kaže, da čisti nateg skriva strig pod $45^\circ$. Obratno čisti strig skriva nateg pod $45^\circ$.« -/
theorem cisti_strig (t s : ℝ) : (sig 0 0 t (st 45) = t ∧ tau 0 0 t (st 45) = 0) ∧ (sig 0 0 t (st 45 + st 90) = -t ∧ tau 0 0 t (st 45 + st 90) = 0) ∧
    (tau s 0 0 0 = 0 ∧ |tau s 0 0 (st 45)| = |s| / 2) := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_, ?_⟩
  · rw [(cisti _ _).1, k45, sin_pi_div_two, mul_one]
  · rw [(cisti _ _).2, k45, cos_pi_div_two, mul_zero]
  · rw [(cisti _ _).1, k90, k45, sin_add_pi, sin_pi_div_two, mul_neg_one]
  · rw [(cisti _ _).2, k90, k45, cos_add_pi, cos_pi_div_two, neg_zero, mul_zero]
  · rw [tau]; simp
  · rw [tau, k45, sin_pi_div_two, cos_pi_div_two, show -((s - 0) / 2) * 1 + 0 * 0 = -(s / 2) by ring, abs_neg, abs_div, abs_two]

/-- Transformacijska enačba za normalno napetost iz ravnovesja klina.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#sigma-fi
besedilo: »$$\sigma_\varphi = \sigma_s + \frac{\sigma_x - \sigma_y}{2}\cos 2\varphi + \tau_{xy}\sin 2\varphi$$« -/
theorem sigma_fi {sx sy t A f s u : ℝ} (hA : 0 < A) (h : Klin sx sy t A f s u) :
    s = sred sx sy + (sx - sy) / 2 * cos (2 * f) + t * sin (2 * f) := ((klin_iff hA.ne').1 h).1
example := sigma_fi (sx := 50) (sy := 10) (t := -20) (A := 2) (f := 1) (by norm_num) ((klin_iff (by norm_num)).2 ⟨rfl, rfl⟩)
/-- Transformacijska enačba za strižno napetost iz ravnovesja klina.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#tau-fi
besedilo: »$$\tau_\varphi = -\frac{\sigma_x - \sigma_y}{2}\sin 2\varphi + \tau_{xy}\cos 2\varphi$$« -/
theorem tau_fi {sx sy t A f s u : ℝ} (hA : 0 < A) (h : Klin sx sy t A f s u) : u = -((sx - sy) / 2) * sin (2 * f) + t * cos (2 * f) := ((klin_iff hA.ne').1 h).2
example := tau_fi (sx := 50) (sy := 10) (t := -20) (A := 2) (f := 1) (by norm_num) ((klin_iff (by norm_num)).2 ⟨rfl, rfl⟩)
/-- σ_s je srednja vrednost: povprečje napetosti na poljubnih dveh pravokotnih ploskvah in povprečje glavnih napetosti.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#srednja
besedilo: »$$\sigma_s = \frac{\sigma_x + \sigma_y}{2}$$« -/
theorem srednja (sx sy t f a b : ℝ) (h : Gl sx sy t a b) : (sig sx sy t f + sig sx sy t (f + st 90)) / 2 = (sx + sy) / 2 ∧ (a + b) / 2 = (sx + sy) / 2 := by
  have ⟨p, q⟩ := gl_iff.1 h
  rw [(za90 sx sy t f).1, p, q, sred]; constructor <;> ring
example := srednja 40 0 15 1 _ _ (gl 40 0 15)
/-- Ploskev, zavrtena za 90°.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#vsota
besedilo: »Ploskev, zavrtena za $90^\circ$, je spet stranica elementa. V formuli se tedaj $2\varphi$ poveča za $180^\circ$, zato člena s $\cos 2\varphi$ in $\sin 2\varphi$ zamenjata predznak. V vsoti se odštejeta: $\sigma_\varphi + \sigma_{\varphi + 90^\circ}$ vedno ostane $\sigma_x + \sigma_y$.« -/
theorem vsota (sx sy t f : ℝ) : 2 * (f + st 90) = 2 * f + st 180 ∧ cos (2 * (f + st 90)) = -cos (2 * f) ∧ sin (2 * (f + st 90)) = -sin (2 * f) ∧
    sig sx sy t f + sig sx sy t (f + st 90) = sx + sy := by
  have e : 2 * (f + st 90) = 2 * f + st 180 := by rw [st, st]; ring
  refine ⟨e, by rw [k90, cos_add_pi], by rw [k90, sin_add_pi], by rw [(za90 _ _ _ _).1, sred]; ring⟩
/-- Odvod σ je 2τ; napetost doseže največjo ali najmanjšo vrednost natanko tam, kjer striga ni.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#glavne
besedilo: »Odvod $\sigma_\varphi$ po $\varphi$ je natanko $2\tau_\varphi$. Ekstrem je torej tam, kjer striga ni: na glavnih ploskvah je $\tau_\varphi = 0$.« -/
theorem glavne (sx sy t a b f : ℝ) (h : Gl sx sy t a b) : HasDerivAt (sig sx sy t) (2 * tau sx sy t f) f ∧ b ≤ a ∧
    (sig sx sy t f = a ∨ sig sx sy t f = b ↔ tau sx sy t f = 0) := by
  have ⟨p, q⟩ := gl_iff.1 h
  have := pol_nn sx sy t
  exact ⟨odvod _ _ _ _, by linarith, by rw [p, q, brez_striga]⟩
example := glavne 40 0 15 _ _ 1 (gl 40 0 15)
/-- Največja in najmanjša normalna napetost med vsemi ploskvami sta σ_s ± R.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#glavni
besedilo: »$\sigma_{1,2} = \sigma_s \pm R$« -/
theorem glavni (sx sy t a b : ℝ) : (IsGreatest (range (sig sx sy t)) a ↔ a = sred sx sy + pol sx sy t) ∧ (IsLeast (range (sig sx sy t)) b ↔ b = sred sx sy - pol sx sy t) :=
  ⟨⟨fun h => h.unique (gl sx sy t).1, fun h => h ▸ (gl sx sy t).1⟩, ⟨fun h => h.unique (gl sx sy t).2, fun h => h ▸ (gl sx sy t).2⟩⟩
/-- R je razdalja vsake točke (σ_φ, τ_φ) od (σ_s, 0) in polovična razlika glavnih napetosti.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#polmer
besedilo: »$$R = \sqrt{\left(\frac{\sigma_x - \sigma_y}{2}\right)^2 + \tau_{xy}^2}$$« -/
theorem polmer (sx sy t f a b : ℝ) (h : Gl sx sy t a b) : √((sig sx sy t f - sred sx sy) ^ 2 + tau sx sy t f ^ 2) = √(((sx - sy) / 2) ^ 2 + t ^ 2) ∧
    (a - b) / 2 = √(((sx - sy) / 2) ^ 2 + t ^ 2) := by
  have ⟨p, q⟩ := gl_iff.1 h
  exact ⟨by rw [krog, sqrt_sq (pol_nn _ _ _), pol], by rw [p, q, pol]; ring⟩
example := polmer 40 0 15 1 _ _ (gl 40 0 15)
/-- Ploskev je glavna (brez striga) natanko pri kotu z danim tangensom.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#tangens
besedilo: »$$\tan 2\varphi_0 = \frac{2\tau_{xy}}{\sigma_x - \sigma_y}$$« -/
theorem tangens (sx sy t f : ℝ) (h : sx ≠ sy) : tau sx sy t f = 0 ↔ cos (2 * f) ≠ 0 ∧ tan (2 * f) = 2 * t / (sx - sy) := by
  have a : sx - sy ≠ 0 := sub_ne_zero.2 h
  rw [tau]
  constructor
  · intro k
    have c : cos (2 * f) ≠ 0 := fun c => by
      rw [c, mul_zero, add_zero] at k
      have := (mul_eq_zero.1 k).resolve_left (neg_ne_zero.2 (div_ne_zero a two_ne_zero))
      have := sin_sq_add_cos_sq (2 * f); rw [c] at this; simp_all
    exact ⟨c, by rw [tan_eq_sin_div_cos, div_eq_div_iff c a]; linear_combination -2 * k⟩
  · rintro ⟨c, k⟩
    rw [tan_eq_sin_div_cos, div_eq_div_iff c a] at k; linear_combination -k / 2
example := tangens 40 0 15 1 (by norm_num)
/-- pomozno -/
theorem strig45 {sx sy t f : ℝ} (h : tau sx sy t f = 0) : |tau sx sy t (f + st 45)| = pol sx sy t ∧ |tau sx sy t (f - st 45)| = pol sx sy t ∧
    sig sx sy t (f + st 45) = sred sx sy ∧ sig sx sy t (f - st 45) = sred sx sy := by
  have R := pol_nn sx sy t
  rw [(za45 _ _ _ _).1, (za45 _ _ _ _).2, (zam45 _ _ _ _).1, (zam45 _ _ _ _).2, h, abs_neg, add_zero, sub_zero]
  have e : |sig sx sy t f - sred sx sy| = pol sx sy t := by
    rcases (brez_striga _ _ _ _).1 h with k | k <;> rw [k]
    · rw [add_sub_cancel_left, abs_of_nonneg R]
    · rw [show sred sx sy - pol sx sy t - sred sx sy = -pol sx sy t by ring, abs_neg, abs_of_nonneg R]
  exact ⟨e, e, rfl, rfl⟩
/-- Pri σ_x > σ_y je φ₀ edina smer v (−90°, 90°] z napetostjo σ₁; na vsaki glavni smeri ± 45° je strig R.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#smer-in-strig
besedilo: »Kadar je $\sigma_x > \sigma_y$, ta kot kaže na $\sigma_1$. Največja strižna napetost v ravnini $xy$ je $\tau_{\max} = R$. Deluje na ploskvah, ki so za $45^\circ$ zavrtene od glavnih smeri.« -/
theorem smer_in_strig (sx sy t f : ℝ) (h : sy < sx) (hf : tau sx sy t f = 0) :
    {f ∈ Ioc (-(π / 2)) (π / 2) | sig sx sy t f = sred sx sy + pol sx sy t} = {smer sx sy t} ∧ Smax sx sy t (pol sx sy t) ∧
      |tau sx sy t (f + st 45)| = pol sx sy t ∧ |tau sx sy t (f - st 45)| = pol sx sy t :=
  ⟨smer_mn h, smax _ _ _, (strig45 hf).1, (strig45 hf).2.1⟩
example := smer_in_strig 40 0 15 (smer 40 0 15) (by norm_num) (smer_vse (by norm_num)).2.1

/-! ## Mohrov krog -/

/-- Točki X in Y sta ploskvi s kotoma 0 in 90°.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#tocki-xy
besedilo: »točka $X(\sigma_x,\ \tau_{xy})$ predstavlja ploskev z normalo $x$, točka $Y(\sigma_y,\ -\tau_{xy})$ ploskev z normalo $y$;« -/
theorem tocki_xy (sx sy t : ℝ) : (sig sx sy t 0, tau sx sy t 0) = (sx, t) ∧ (sig sx sy t (st 90), tau sx sy t (st 90)) = (sy, -t) := by
  have e : 2 * st 90 = π := by rw [st]; ring
  simp only [sig, tau, sred, e, mul_zero, cos_zero, sin_zero, cos_pi, sin_pi, Prod.mk.injEq]
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> ring
/-- Razpolovišče daljice XY je (σ_s, 0), razdalja do X in do Y je R.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#premer
besedilo: »daljica $XY$ je premer; njeno razpolovišče je središče $C$ pri $\sigma_s$, polmer je $R$;« -/
theorem premer (sx sy t : ℝ) : midpoint ℝ ((sx, t) : ℝ × ℝ) (sy, -t) = (sred sx sy, 0) ∧ √((sx - sred sx sy) ^ 2 + (t - 0) ^ 2) = pol sx sy t ∧
    √((sy - sred sx sy) ^ 2 + (-t - 0) ^ 2) = pol sx sy t := by
  refine ⟨?_, ?_, ?_⟩
  · rw [midpoint_eq_smul_add, sred]; ext <;> simp; ring
  · rw [pol, sred]; congr 1; ring
  · rw [pol, sred]; congr 1; ring
/-- Presečišči kroga z osjo σ in točki z največjo |τ|.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#presecisca
besedilo: »presečišči kroga z osjo $\sigma$ sta $\sigma_1$ (desno) in $\sigma_2$ (levo); najnižja in najvišja točka sta $\pm\tau_{\max}$;« -/
theorem presecisca (sx sy t : ℝ) : {p : ℝ × ℝ | (p.1 - sred sx sy) ^ 2 + p.2 ^ 2 = pol sx sy t ^ 2 ∧ p.2 = 0} = {(sred sx sy + pol sx sy t, 0), (sred sx sy - pol sx sy t, 0)} ∧
    {p : ℝ × ℝ | (p.1 - sred sx sy) ^ 2 + p.2 ^ 2 = pol sx sy t ^ 2 ∧ |p.2| = pol sx sy t} = {(sred sx sy, pol sx sy t), (sred sx sy, -pol sx sy t)} := by
  have R := pol_nn sx sy t
  generalize pol sx sy t = r at *
  generalize sred sx sy = c at *
  constructor <;> ext ⟨x, y⟩ <;> simp only [Set.mem_ofPred_eq, mem_insert_iff, mem_singleton_iff, Prod.mk.injEq]
  · constructor
    · rintro ⟨h, rfl⟩
      rw [zero_pow two_ne_zero, add_zero] at h
      rcases sq_eq_sq_iff_eq_or_eq_neg.1 h with h | h
      · exact Or.inl ⟨by linarith, rfl⟩
      · exact Or.inr ⟨by linarith, rfl⟩
    · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> exact ⟨by ring, rfl⟩
  · constructor
    · rintro ⟨h, k⟩
      have : y ^ 2 = r ^ 2 := by rw [← k, sq_abs]
      have : x = c := by have : (x - c) ^ 2 = 0 := by linarith
                         linarith [pow_eq_zero_iff two_ne_zero |>.1 this]
      rcases abs_eq R |>.1 k with h | h <;> simp_all
    · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> refine ⟨by ring, ?_⟩ <;> simp [abs_of_nonneg R]
/-- V risbi z osjo τ navzdol (točka σ − iτ) zasuk elementa za f zavrti točko kroga okrog središča za 2f v isto (pozitivno) smer.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#zasuk
besedilo: »zasuk elementa za $\varphi$ je zasuk po krogu za $2\varphi$ v isti smeri.« -/
theorem zasuk (sx sy t f : ℝ) : ((sig sx sy t f - sred sx sy : ℝ) : ℂ) - (tau sx sy t f : ℝ) * Complex.I =
    Complex.exp ((2 * f : ℝ) * Complex.I) * (((sig sx sy t 0 - sred sx sy : ℝ) : ℂ) - (tau sx sy t 0 : ℝ) * Complex.I) := by
  rw [Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin]
  apply Complex.ext <;> simp [sig, tau] <;> ring
/-- Čisti strig τ > 0: središče v izhodišču, polmer τ, nateg σ₁ = τ pod 45°, največji strig τ na prečnem prerezu (f = 0).
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#krog-cisti
besedilo: »Pri čistem strigu ima Mohrov krog središče v izhodišču in polmer $\tau$. Nateg $\sigma_1 = \tau$ deluje pod $45^\circ$, največji strig pa na prečnem prerezu.« -/
theorem krog_cisti (t : ℝ) (h : 0 < t) : sred 0 0 = 0 ∧ pol 0 0 t = t ∧ Gl 0 0 t t (-t) ∧ sig 0 0 t (st 45) = t ∧ Smax 0 0 t t ∧ |tau 0 0 t 0| = t := by
  have a : sred 0 0 = 0 := by norm_num [sred]
  have b : pol 0 0 t = t := pol_eq h.le (by ring)
  exact ⟨a, b, gl_iff.2 (by rw [a, b]; constructor <;> ring), (cisti_strig t 0).1.1, smax_iff.2 b.symm, by rw [(cisti _ _).2, mul_zero, cos_zero, mul_one, abs_of_pos h]⟩
example := krog_cisti 35 (by norm_num)

/-! ## Primer 1 -/

/-- Središče in polmer pri (40, 0, 15).
pomozno -/
theorem p1 : sred 40 0 = 20 ∧ pol 40 0 15 = 25 := ⟨by norm_num [sred], pol_eq (by norm_num) (by norm_num)⟩
/-- pomozno -/
theorem p1s : smer 40 0 15 = arctan (3 / 4) / 2 := by rw [smer]; norm_num
/-- Največji strig je natanko R z danim obrazcem.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#strig-r
besedilo: »$R = \sqrt{\left(\dfrac{\sigma_x - \sigma_y}{2}\right)^2 + \tau_{xy}^2}$, $\tau_{\max} = R$« -/
theorem strig_r (sx sy t m : ℝ) : Smax sx sy t m ↔ m = √(((sx - sy) / 2) ^ 2 + t ^ 2) := smax_iff
/-- Kot φ₀ izpolni obrazec za tangens in je pri σ_x > σ_y med −45° in 45°.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#tan-formula
besedilo: »$\tan 2\varphi_0 = \dfrac{2\tau_{xy}}{\sigma_x - \sigma_y}$« -/
theorem tan_formula (sx sy t : ℝ) (h : sy < sx) : tan (2 * smer sx sy t) = 2 * t / (sx - sy) ∧ smer sx sy t ∈ Ioo (-st 45) (st 45) ∧ tau sx sy t (smer sx sy t) = 0 := by
  have b1 := arctan_lt_pi_div_two (2 * t / (sx - sy)); have b2 := neg_pi_div_two_lt_arctan (2 * t / (sx - sy)); have := k45
  refine ⟨by rw [smer, mul_div_cancel₀ _ two_ne_zero, tan_arctan], ?_, (smer_vse h).2.1⟩
  rw [smer]; constructor <;> linarith
example := tan_formula 40 0 15 (by norm_num)
/-- 1. Središče kroga: vse točke so okrog (20, 0).
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#p1-sredisce
besedilo: »Središče kroga: $\sigma_s = \dfrac{40 + 0}{2} = 20\,\mathrm{MPa}$.« -/
theorem p1_sredisce (f : ℝ) : sred 40 0 = (40 + 0) / 2 ∧ sred 40 0 = 20 ∧ (sig 40 0 15 f - 20) ^ 2 + tau 40 0 15 f ^ 2 = pol 40 0 15 ^ 2 := by
  have := krog 40 0 15 f; rw [p1.1] at this; exact ⟨rfl, p1.1, this⟩
/-- 2. Polmer.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#p1-polmer
besedilo: »Polmer: $R = \sqrt{20^2 + 15^2} = 25\,\mathrm{MPa}$, saj je $(40 - 0)/2 = 20$.« -/
theorem p1_polmer : ((40 : ℝ) - 0) / 2 = 20 ∧ pol 40 0 15 = √(20 ^ 2 + 15 ^ 2) ∧ pol 40 0 15 = 25 := ⟨by norm_num, by rw [pol]; norm_num, p1.2⟩
/-- 3. Glavni napetosti; druga je tlačna.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#p1-glavni
besedilo: »$\sigma_1 = 20 + 25 = 45\,\mathrm{MPa}$ in $\sigma_2 = 20 - 25 = -5\,\mathrm{MPa}$. Druga glavna napetost je tlačna, čeprav nobena od danih normalnih napetosti ni.« -/
theorem p1_glavni (a b : ℝ) : (Gl 40 0 15 a b ↔ a = 20 + 25 ∧ b = 20 - 25) ∧ (Gl 40 0 15 a b ↔ a = 45 ∧ b = -5) ∧ (-5 : ℝ) < 0 ∧ (0 : ℝ) ≤ 40 := by
  rw [gl_iff, p1.1, p1.2]; norm_num
/-- 4. Smer: tangens, kota na eno decimalko; to je edina smer v (−90°, 90°] z napetostjo 45.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#p1-smer
besedilo: »$\tan 2\varphi_0 = \dfrac{2 \cdot 15}{40} = 0{,}75$, torej $2\varphi_0 \approx 36{,}9^\circ$ in $\varphi_0 \approx 18{,}4^\circ$. Ker je $\sigma_x > \sigma_y$, ta smer pripada $\sigma_1$.« -/
theorem p1_smer : tan (2 * smer 40 0 15) = 2 * 15 / 40 ∧ (2 * 15 / 40 : ℝ) = 0.75 ∧ |deg (2 * smer 40 0 15) - 36.9| < 0.05 ∧ |deg (smer 40 0 15) - 18.4| < 0.05 ∧
    {f ∈ Ioc (-(π / 2)) (π / 2) | sig 40 0 15 f = 45} = {smer 40 0 15} := by
  have h := smer_mn (t := 15) (show (0 : ℝ) < 40 by norm_num)
  rw [p1.1, p1.2, show (20 + 25 : ℝ) = 45 by norm_num] at h
  have ⟨a, b⟩ := a34
  have e : deg (arctan (3 / 4) / 2) = deg (arctan (3 / 4)) / 2 := by rw [deg, deg]; ring
  refine ⟨by rw [p1s, mul_div_cancel₀ _ two_ne_zero, tan_arctan]; norm_num, by norm_num, ?_, ?_, h⟩
  · rw [p1s, mul_div_cancel₀ _ two_ne_zero, abs_lt]; constructor <;> linarith
  · rw [p1s, e, abs_lt]; constructor <;> linarith
/-- 5. Največji strig in njegovi ploskvi.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#p1-strig
besedilo: »$\tau_{\max} = R = 25\,\mathrm{MPa}$, na ploskvah pod $45^\circ$ glede na glavni smeri.« -/
theorem p1_strig (m : ℝ) : (Smax 40 0 15 m ↔ m = 25) ∧ |tau 40 0 15 (smer 40 0 15 + st 45)| = 25 ∧ |tau 40 0 15 (smer 40 0 15 - st 45)| = 25 := by
  have h := strig45 (smer_vse (t := 15) (show (0 : ℝ) < 40 by norm_num)).2.1
  rw [p1.2] at h; exact ⟨by rw [smax_iff, p1.2], h.1, h.2.1⟩
/-- Odgovor.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#p1-odgovor
besedilo: »Odgovor: $\sigma_1 = 45\,\mathrm{MPa}$ deluje v smeri, zavrteni za $18{,}4^\circ$ od osi kosti, $\sigma_2 = -5\,\mathrm{MPa}$ pravokotno nanjo, največji strig je $25\,\mathrm{MPa}$.« -/
theorem p1_odgovor : Gl 40 0 15 45 (-5) ∧ sig 40 0 15 (smer 40 0 15) = 45 ∧ |deg (smer 40 0 15) - 18.4| < 0.05 ∧ sig 40 0 15 (smer 40 0 15 + st 90) = -5 ∧ Smax 40 0 15 25 := by
  have h := smer_vse (t := 15) (show (0 : ℝ) < 40 by norm_num)
  rw [p1.1, p1.2] at h
  exact ⟨((p1_glavni _ _).2.1).2 ⟨rfl, rfl⟩, by rw [h.1]; norm_num, p1_smer.2.2.2.1, by rw [h.2.2.1]; norm_num, (p1_strig _).1.2 rfl⟩

/-! ## Primer 2 -/

/-- Napetost na ploskvi z normalo n = (cos f, sin f): normalna komponenta vektorja S·n.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#sigma-tenzor
besedilo: »$\sigma_\varphi = \sigma_s + \dfrac{\sigma_x - \sigma_y}{2}\cos 2\varphi + \tau_{xy}\sin 2\varphi$« -/
theorem sigma_tenzor (sx sy t f : ℝ) : (!![sx, t; t, sy].mulVec ![cos f, sin f]) ⬝ᵥ ![cos f, sin f] = sred sx sy + (sx - sy) / 2 * cos (2 * f) + t * sin (2 * f) := by
  have c := sin_sq_add_cos_sq f
  simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]
  rw [sred, cos_two_mul, sin_two_mul]; linear_combination sy * c
/-- Strižna komponenta vektorja S·n v smeri (−sin f, cos f).
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#tau-tenzor
besedilo: »$\tau_\varphi = -\dfrac{\sigma_x - \sigma_y}{2}\sin 2\varphi + \tau_{xy}\cos 2\varphi$« -/
theorem tau_tenzor (sx sy t f : ℝ) : (!![sx, t; t, sy].mulVec ![cos f, sin f]) ⬝ᵥ ![-sin f, cos f] = -((sx - sy) / 2) * sin (2 * f) + t * cos (2 * f) := by
  have c := sin_sq_add_cos_sq f
  simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]
  rw [cos_two_mul, sin_two_mul]; linear_combination -t * c
/-- pomozno -/
theorem p2 : sig 50 10 (-20) (st 30) = 40 - 10 * √3 ∧ tau 50 10 (-20) (st 30) = -10 - 10 * √3 := by
  rw [sig, tau, sred, k30, cos_pi_div_three, sin_pi_div_three]; constructor <;> ring
/-- 1. Priprava.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#p2-priprava
besedilo: »Pripravimo dele: $\sigma_s = 30\,\mathrm{MPa}$, $\dfrac{\sigma_x - \sigma_y}{2} = 20\,\mathrm{MPa}$, $2\varphi = 60^\circ$.« -/
theorem p2_priprava : sred 50 10 = 30 ∧ ((50 : ℝ) - 10) / 2 = 20 ∧ 2 * st 30 = st 60 := ⟨by norm_num [sred], by norm_num, by rw [st, st]; ring⟩
/-- 2. Kosinus in sinus.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#p2-funkciji
besedilo: »$\cos 60^\circ = 0{,}5$ in $\sin 60^\circ \approx 0{,}866$.« -/
theorem p2_funkciji : cos (st 60) = 0.5 ∧ |sin (st 60) - 0.866| < 0.0005 := by
  have := s3
  rw [show st 60 = π / 3 by rw [st]; ring, cos_pi_div_three, sin_pi_div_three, abs_lt]
  exact ⟨by norm_num, by linarith, by linarith⟩
/-- 3. Normalna napetost; brez striga bi bila večja.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#p2-sigma
besedilo: »$\sigma_\varphi = 30 + 20 \cdot 0{,}5 - 20 \cdot 0{,}866 \approx 22{,}7\,\mathrm{MPa}$. Negativni strig zmanjša normalno napetost na tej ploskvi.« -/
theorem p2_sigma : sig 50 10 (-20) (st 30) = 30 + 20 * 0.5 - 20 * sin (st 60) ∧ |sig 50 10 (-20) (st 30) - 22.7| < 0.05 ∧ |30 + 20 * 0.5 - 20 * 0.866 - (22.7 : ℝ)| < 0.05 ∧
    sig 50 10 (-20) (st 30) < sig 50 10 0 (st 30) := by
  have := s3
  have h : sig 50 10 0 (st 30) = 40 := by rw [sig, sred, k30, cos_pi_div_three]; norm_num
  rw [h, p2.1, show st 60 = π / 3 by rw [st]; ring, sin_pi_div_three, abs_lt]
  exact ⟨by ring, ⟨by linarith, by linarith⟩, by norm_num [abs_lt], by linarith⟩
/-- 4. Strižna napetost.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#p2-tau
besedilo: »$\tau_\varphi = -20 \cdot 0{,}866 - 20 \cdot 0{,}5 \approx -27{,}3\,\mathrm{MPa}$.« -/
theorem p2_tau : tau 50 10 (-20) (st 30) = -20 * sin (st 60) - 20 * 0.5 ∧ |tau 50 10 (-20) (st 30) - -27.3| < 0.05 ∧ |-20 * 0.866 - 20 * 0.5 - (-27.3 : ℝ)| < 0.05 := by
  have := s3
  rw [p2.2, show st 60 = π / 3 by rw [st]; ring, sin_pi_div_three, abs_lt]
  exact ⟨by ring, ⟨by linarith, by linarith⟩, by norm_num [abs_lt]⟩
/-- 5. Preverba z vsoto.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#p2-vsota
besedilo: »Preverba z vsoto: na pravokotni ploskvi je $\sigma_{\varphi + 90^\circ} = 30 - 10 + 17{,}32 \approx 37{,}3\,\mathrm{MPa}$, vsota je $22{,}7 + 37{,}3 = 60\,\mathrm{MPa} = \sigma_x + \sigma_y$.« -/
theorem p2_vsota : |sig 50 10 (-20) (st 30 + st 90) - 37.3| < 0.05 ∧ |30 - 10 + 17.32 - (37.3 : ℝ)| < 0.05 ∧ (22.7 + 37.3 : ℝ) = 60 ∧
    sig 50 10 (-20) (st 30) + sig 50 10 (-20) (st 30 + st 90) = 60 ∧ (60 : ℝ) = 50 + 10 := by
  have := s3
  rw [(za90 _ _ _ _).1, p2.1, show sred 50 10 = 30 by norm_num [sred], abs_lt]
  exact ⟨⟨by linarith, by linarith⟩, by norm_num [abs_lt], by norm_num, by ring, by norm_num⟩

/-! ## Primer 3 -/

/-- pomozno -/
theorem p3 (t : ℝ) : sred (-20) 0 = -10 ∧ pol (-20) 0 t = √(10 ^ 2 + t ^ 2) := ⟨by norm_num [sred], by rw [pol]; norm_num⟩
/-- pomozno -/
theorem p3r (t : ℝ) : IsGreatest (range (sig (-20) 0 t)) 50 ↔ pol (-20) 0 t = 60 := by
  rw [(glavni (-20) 0 t 50 0).1, (p3 t).1]; constructor <;> intro h <;> linarith
/-- pomozno -/
theorem p3t (t : ℝ) : pol (-20) 0 t = 60 ↔ |t| = √3500 := by
  rw [(p3 t).2, sqrt_eq_iff_mul_self_eq (by positivity) (by norm_num), ← sqrt_sq_eq_abs, sqrt_inj (sq_nonneg t) (by norm_num)]; constructor <;> intro h <;> linarith
/-- Največja normalna napetost je σ_s + R, kvadrat polmera je vsota kvadratov.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#p3-formula
besedilo: »$\sigma_1 = \sigma_s + R$, $R^2 = \left(\dfrac{\sigma_x - \sigma_y}{2}\right)^2 + \tau_{xy}^2$« -/
theorem p3_formula (sx sy t a : ℝ) (h : IsGreatest (range (sig sx sy t)) a) : ∃ R, 0 ≤ R ∧ a = sred sx sy + R ∧ R ^ 2 = ((sx - sy) / 2) ^ 2 + t ^ 2 :=
  ⟨pol sx sy t, pol_nn _ _ _, h.unique (gl sx sy t).1, pol_sq _ _ _⟩
example := p3_formula 40 0 15 _ (gl 40 0 15).1
/-- 1. Vsak tlak p < 0 premakne središče v levo.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#p3-sredisce
besedilo: »$\sigma_s = \dfrac{-20 + 0}{2} = -10\,\mathrm{MPa}$. Tlak premakne središče kroga v levo.« -/
theorem p3_sredisce (p : ℝ) (hp : p < 0) : sred (-20) 0 = (-20 + 0) / 2 ∧ sred (-20) 0 = -10 ∧ sred p 0 < sred 0 0 := ⟨rfl, (p3 0).1, by rw [sred, sred]; linarith⟩
example := p3_sredisce (-20) (by norm_num)
/-- 2. Pogoj loma je natanko R = 60.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#p3-polmer
besedilo: »Iz $\sigma_1 = \sigma_s + R$ dobimo $R = 50 + 10 = 60\,\mathrm{MPa}$.« -/
theorem p3_polmer (t : ℝ) : (IsGreatest (range (sig (-20) 0 t)) 50 ↔ pol (-20) 0 t = 50 + 10) ∧ (50 + 10 : ℝ) = 60 := by
  rw [p3r]; norm_num
/-- 3. Pogoj loma je natanko |τ| = √3500.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#p3-strig
besedilo: »$\tau_{xy}^2 = 60^2 - 10^2 = 3500$ (v $\mathrm{MPa}^2$), torej $\lvert\tau_{xy}\rvert = \sqrt{3500} \approx 59{,}2\,\mathrm{MPa}$.« -/
theorem p3_strig (t : ℝ) : (IsGreatest (range (sig (-20) 0 t)) 50 ↔ t ^ 2 = 60 ^ 2 - 10 ^ 2) ∧ (60 ^ 2 - 10 ^ 2 : ℝ) = 3500 ∧ (IsGreatest (range (sig (-20) 0 t)) 50 ↔ |t| = √3500) ∧
    |√3500 - 59.2| < 0.05 := by
  refine ⟨?_, by norm_num, by rw [p3r, p3t], kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩
  rw [p3r, p3t, ← sqrt_sq_eq_abs, sqrt_inj (sq_nonneg t) (by norm_num)]; norm_num
/-- 4. Brez tlaka: σ₁ = |τ|, meja 50; razmerje.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#p3-brez
besedilo: »Brez tlaka bi bil čisti strig s $\sigma_1 = \lvert\tau_{xy}\rvert$, kost bi počila že pri $50\,\mathrm{MPa}$. Razmerje $59{,}2 / 50 \approx 1{,}18$.« -/
theorem p3_brez (t : ℝ) : IsGreatest (range (sig 0 0 t)) |t| ∧ (IsGreatest (range (sig 0 0 t)) 50 ↔ |t| = 50) ∧ |√3500 / 50 - 1.18| < 0.005 ∧ |59.2 / 50 - (1.18 : ℝ)| < 0.005 := by
  have e : sred 0 0 + pol 0 0 t = |t| := by rw [pol, ← sqrt_sq_eq_abs]; norm_num [sred]
  have k := kor 3500 59.16 0.01 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [abs_lt] at k ⊢
  refine ⟨(glavni 0 0 t _ 0).1.2 e.symm, by rw [(glavni 0 0 t 50 0).1, e, eq_comm], ⟨by linarith, by linarith⟩, by norm_num [abs_lt]⟩
/-- Ob lomu: druga glavna napetost, največji strig; brez tlaka bi bila oba manjša (−50, 50), strig ob lomu pa je z njim za okrog 18 % večji.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#p3-lom
besedilo: »$\sigma_2 = \sigma_s - R = -10 - 60 = -70\,\mathrm{MPa}$ in $\tau_{\max} = R = 60\,\mathrm{MPa}$. Tlak torej zavre natezni lom (kost prenese okrog $18\,\%$ več striga), poveča pa tlačno napetost in največji strig.« -/
theorem p3_lom (t : ℝ) (h : IsGreatest (range (sig (-20) 0 t)) 50) : Gl (-20) 0 t 50 (-70) ∧ (-10 - 60 : ℝ) = -70 ∧ Smax (-20) 0 t 60 ∧ Gl 0 0 50 50 (-50) ∧ Smax 0 0 50 50 ∧
    |(|t| / 50 - 1) - 0.18| < 0.005 := by
  have r := (p3r t).1 h
  have q := krog_cisti 50 (by norm_num)
  exact ⟨gl_iff.2 (by rw [r, (p3 t).1]; norm_num), by norm_num, smax_iff.2 r.symm, q.2.2.1, q.2.2.2.2.1, by
    have := (p3_brez t).2.2.1; rw [(p3t t).1 r]; rw [abs_lt] at this ⊢; constructor <;> linarith⟩
example := p3_lom (√3500) ((p3r _).2 ((p3t _).2 (abs_of_nonneg (sqrt_nonneg _))))

/-! ## Pogoste napake in povzetek -/

/-- Osna obremenitev: poševna ploskev ima drugo normalno napetost in strig.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#napaka-ena
besedilo: »Ta velja le na prečnem prerezu. Na poševnih ploskvah so druge napetosti, tudi strig. Popravek: vedno vprašaj, na kateri ploskvi.« -/
theorem napaka_ena (s f : ℝ) (hs : 0 < s) (h0 : 0 < f) (h1 : f < π / 2) : (sig s 0 0 0 = s ∧ tau s 0 0 0 = 0) ∧ sig s 0 0 f ≠ s ∧ tau s 0 0 f ≠ 0 :=
  ⟨⟨(mamljiva_ideja s f hs.ne' h0 (by linarith)).1, by rw [tau]; simp⟩, (mamljiva_ideja s f hs.ne' h0 (by linarith)).2.2, (najvecji_45 s f hs h0 h1).1⟩
example := napaka_ena 100 1 (by norm_num) (by norm_num) (by linarith [pi_gt_three])
/-- pomozno -/
theorem vecja {sx sy t : ℝ} (h : t ≠ 0) : sx < sred sx sy + pol sx sy t ∧ sy < sred sx sy + pol sx sy t := by
  have a : |(sx - sy) / 2| < pol sx sy t := by rw [pol, ← sqrt_sq_eq_abs]; exact sqrt_lt_sqrt (sq_nonneg _) (by have := sq_pos_of_ne_zero h; linarith)
  rw [abs_lt] at a; rw [sred]; constructor <;> linarith [a.1, a.2]
/-- Pri τ ≠ 0 je σ₁ večja od obeh danih napetosti.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#napaka-vecja
besedilo: »Pri $\tau_{xy} \ne 0$ je $\sigma_1$ večja od obeh (v Primeru 1 je $45 > 40$)« -/
theorem napaka_vecja (sx sy t a : ℝ) (h : t ≠ 0) (ha : IsGreatest (range (sig sx sy t)) a) : sx < a ∧ sy < a ∧ IsGreatest (range (sig 40 0 15)) 45 ∧ (45 : ℝ) > 40 := by
  rw [(glavni sx sy t a 0).1.1 ha]
  exact ⟨(vecja h).1, (vecja h).2, p1_odgovor.1.1, by norm_num⟩
example := napaka_vecja 40 0 15 _ (by norm_num) (gl 40 0 15).1
/-- Pravokotni ploskvi elementa sta nasprotni točki kroga (središče je na sredini med njima).
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#napaka-kot
besedilo: »na krogu je vsak kot podvojen, glavni smeri sta na elementu pravokotni, na krogu pa nasprotni.« -/
theorem napaka_kot (sx sy t f : ℝ) (h : tau sx sy t f = 0) : tau sx sy t (f + st 90) = 0 ∧
    midpoint ℝ ((sig sx sy t f, tau sx sy t f) : ℝ × ℝ) (sig sx sy t (f + st 90), tau sx sy t (f + st 90)) = (sred sx sy, 0) ∧ 2 * (f + st 90) - 2 * f = st 180 := by
  refine ⟨by rw [(za90 _ _ _ _).2, h, neg_zero], ?_, by rw [st, st]; ring⟩
  rw [(za90 _ _ _ _).1, (za90 _ _ _ _).2, midpoint_eq_smul_add]; ext <;> simp
example := napaka_kot 0 0 35 (st 45) (cisti_strig 35 0).1.2
/-- Glavne ploskve so brez striga; |strig| je R natanko na ploskvah, ki so za 45° od glavne.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#napaka-strig
besedilo: »Ravno obratno: tam je strig nič. Največji strig $\tau_{\max} = R$ deluje pod $45^\circ$ od glavnih smeri.« -/
theorem napaka_strig (sx sy t f : ℝ) : (sig sx sy t f = sred sx sy + pol sx sy t ∨ sig sx sy t f = sred sx sy - pol sx sy t → tau sx sy t f = 0) ∧
    Smax sx sy t (pol sx sy t) ∧ (|tau sx sy t (f + st 45)| = pol sx sy t ↔ tau sx sy t f = 0) := by
  refine ⟨(brez_striga _ _ _ _).2, smax _ _ _, fun h => ?_, fun h => (strig45 h).1⟩
  rw [(za45 _ _ _ _).2, abs_neg] at h
  have := krog sx sy t f
  rw [← h, sq_abs] at this
  exact pow_eq_zero_iff two_ne_zero |>.1 (by linarith)
example := (napaka_strig 0 0 35 (st 45)).1 (Or.inl (by rw [(cisti_strig 35 0).1.1, (krog_cisti 35 (by norm_num)).1, (krog_cisti 35 (by norm_num)).2.1, zero_add]))
/-- Največji strig je natanko R in je pod 45° od vsake glavne smeri.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#povzetek-strig
besedilo: »$\tau_{\max} = R$« -/
theorem povzetek_strig (sx sy t m f : ℝ) (h : tau sx sy t f = 0) : (Smax sx sy t m ↔ m = pol sx sy t) ∧ |tau sx sy t (f + st 45)| = pol sx sy t ∧
    |tau sx sy t (f - st 45)| = pol sx sy t := ⟨smax_iff, (strig45 h).1, (strig45 h).2.1⟩
example := povzetek_strig 0 0 35 35 (st 45) (cisti_strig 35 0).1.2
/-- Čisti strig τ > 0: v (−90°, 90°] je σ₁ = τ natanko pod 45°.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#povzetek-cisti
besedilo: »Čisti strig ima $\sigma_1 = \tau$ pod $45^\circ$« -/
theorem povzetek_cisti (t f : ℝ) (h : 0 < t) (hf : f ∈ Ioc (-(π / 2)) (π / 2)) : IsGreatest (range (sig 0 0 t)) t ∧ (sig 0 0 t f = t ↔ f = st 45) := by
  refine ⟨(krog_cisti t h).2.2.1.1, ?_⟩
  have e : 2 * f - 2 * st 45 = 2 * f - π / 2 := by rw [k45]
  have := hf.1; have := hf.2; have := pi_pos
  rw [(cisti _ _).1, mul_eq_left₀ h.ne', ← cos_sub_pi_div_two, ← e, cos_eq_one_iff_of_lt_of_lt (by linarith) (by linarith)]
  constructor <;> intro k <;> linarith
example := povzetek_cisti 35 1 (by norm_num) ⟨by linarith [pi_gt_three], by linarith [pi_gt_three]⟩

/-! ## Naloga 1 -/

/-- pomozno -/
theorem n1 : sred 80 (-40) = 20 ∧ pol 80 (-40) (-45) = 75 := ⟨by norm_num [sred], pol_eq (by norm_num) (by norm_num)⟩
/-- pomozno -/
theorem n1s : smer 80 (-40) (-45) = -(arctan (3 / 4) / 2) := by
  rw [smer, show 2 * (-45) / (80 - -40 : ℝ) = -(3 / 4) by norm_num, arctan_neg]; ring
/-- pomozno -/
theorem n1d : -18.4375 < deg (smer 80 (-40) (-45)) ∧ deg (smer 80 (-40) (-45)) < -18.4325 ∧ deg (2 * smer 80 (-40) (-45)) = 2 * deg (smer 80 (-40) (-45)) := by
  have ⟨a, b⟩ := a34
  have e : deg (-(arctan (3 / 4) / 2)) = -(deg (arctan (3 / 4)) / 2) := by rw [deg, deg]; ring
  rw [n1s, e]; exact ⟨by linarith, by linarith, by rw [← e, deg, deg]; ring⟩
/-- 1. Srednja napetost (središče kroga) in polovična razlika.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#n1-srednja
besedilo: »Srednja napetost: $\sigma_s = \dfrac{80 - 40}{2} = 20\,\mathrm{MPa}$. Polovična razlika: $\dfrac{80 + 40}{2} = 60\,\mathrm{MPa}$.« -/
theorem n1_srednja (f : ℝ) : sred 80 (-40) = 20 ∧ ((80 : ℝ) - (-40)) / 2 = 60 ∧ (sig 80 (-40) (-45) f + sig 80 (-40) (-45) (f + st 90)) / 2 = 20 :=
  ⟨n1.1, by norm_num, by rw [(za90 _ _ _ _).1, n1.1]; ring⟩
/-- 2. Polmer.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#n1-polmer
besedilo: »Polmer: $R = \sqrt{60^2 + 45^2} = 75\,\mathrm{MPa}$.« -/
theorem n1_polmer : pol 80 (-40) (-45) = √(60 ^ 2 + 45 ^ 2) ∧ pol 80 (-40) (-45) = 75 := ⟨by rw [pol]; norm_num, n1.2⟩
/-- 3. Glavni napetosti.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#n1-glavni
besedilo: »Glavni napetosti: $\sigma_1 = 20 + 75 = 95\,\mathrm{MPa}$, $\sigma_2 = 20 - 75 = -55\,\mathrm{MPa}$.« -/
theorem n1_glavni (a b : ℝ) : (Gl 80 (-40) (-45) a b ↔ a = 20 + 75 ∧ b = 20 - 75) ∧ (Gl 80 (-40) (-45) a b ↔ a = 95 ∧ b = -55) := by
  rw [gl_iff, n1.1, n1.2]; norm_num
/-- 4. Glavna smer in pravokotna smer.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#n1-smer
besedilo: »Glavna smer: $\tan 2\varphi_0 = \dfrac{2 \cdot (-45)}{80 + 40} = -0{,}75$, torej $2\varphi_0 \approx -36{,}9^\circ$ in $\varphi_0 \approx -18{,}4^\circ$ (v smeri urnega kazalca). Ker je $\sigma_x > \sigma_y$, ta smer pripada $\sigma_1$; $\sigma_2$ deluje pravokotno nanjo, pod $71{,}6^\circ$.« -/
theorem n1_smer : tan (2 * smer 80 (-40) (-45)) = 2 * (-45) / (80 + 40) ∧ (2 * (-45) / (80 + 40) : ℝ) = -0.75 ∧ |deg (2 * smer 80 (-40) (-45)) - -36.9| < 0.05 ∧
    |deg (smer 80 (-40) (-45)) - -18.4| < 0.05 ∧ {f ∈ Ioc (-(π / 2)) (π / 2) | sig 80 (-40) (-45) f = 95} = {smer 80 (-40) (-45)} ∧
    sig 80 (-40) (-45) (smer 80 (-40) (-45) + st 90) = -55 ∧ |deg (smer 80 (-40) (-45) + st 90) - 71.6| < 0.05 := by
  have q : (-40 : ℝ) < 80 := by norm_num
  have h := smer_mn (t := -45) q
  have k := (smer_vse (t := -45) q).2.2.1
  have g := (tan_formula 80 (-40) (-45) q).1
  have ⟨a, b, c⟩ := n1d
  rw [n1.1, n1.2, show (20 + 75 : ℝ) = 95 by norm_num] at h
  rw [n1.1, n1.2] at k
  refine ⟨by rw [g]; norm_num, by norm_num, ?_, ?_, h, by rw [k]; norm_num, ?_⟩
  · rw [c, abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> linarith
  · rw [deg_add, deg_st, abs_lt]; constructor <;> linarith
/-- 5. Največji strig, njegovi ploskvi in normalna napetost na njih.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#n1-strig
besedilo: »Največji strig: $\tau_{\max} = R = 75\,\mathrm{MPa}$, na ploskvah z normalama pod $-18{,}4^\circ \pm 45^\circ$, torej pod $26{,}6^\circ$ in $-63{,}4^\circ$. Tem ploskvam na krogu pripadata najnižja in najvišja točka, zato je normalna napetost na obeh $\sigma_s = 20\,\mathrm{MPa}$.« -/
theorem n1_strig : Smax 80 (-40) (-45) 75 ∧ |tau 80 (-40) (-45) (smer 80 (-40) (-45) + st 45)| = 75 ∧ |tau 80 (-40) (-45) (smer 80 (-40) (-45) - st 45)| = 75 ∧
    |deg (smer 80 (-40) (-45) + st 45) - 26.6| < 0.05 ∧ |deg (smer 80 (-40) (-45) - st 45) - -63.4| < 0.05 ∧
    sig 80 (-40) (-45) (smer 80 (-40) (-45) + st 45) = 20 ∧ sig 80 (-40) (-45) (smer 80 (-40) (-45) - st 45) = 20 := by
  have ⟨h1, h2, h3, h4⟩ := strig45 (smer_vse (t := -45) (show (-40 : ℝ) < 80 by norm_num)).2.1
  have ⟨a, b, c⟩ := n1d
  rw [n1.2] at h1 h2; rw [n1.1] at h3 h4
  refine ⟨smax_iff.2 n1.2.symm, h1, h2, ?_, ?_, h3, h4⟩
  · rw [deg_add, deg_st, abs_lt]; constructor <;> linarith
  · rw [deg_sub, deg_st, abs_lt]; constructor <;> linarith
/-- 6. Kot 2φ = 120°.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#n1-funkciji
besedilo: »Ploskev pod $60^\circ$: $2\varphi = 120^\circ$, $\cos 120^\circ = -0{,}5$, $\sin 120^\circ \approx 0{,}866$.« -/
theorem n1_funkciji : 2 * st 60 = st 120 ∧ cos (st 120) = -0.5 ∧ |sin (st 120) - 0.866| < 0.0005 := by
  have := s3
  have e : 2 * st 60 = st 120 := by rw [st, st]; ring
  rw [← e, k60, cos_pi_sub, sin_pi_sub, cos_pi_div_three, sin_pi_div_three, abs_lt]
  exact ⟨rfl, by norm_num, by linarith, by linarith⟩
/-- pomozno -/
theorem n1v : sig 80 (-40) (-45) (st 60) = -10 - 45 / 2 * √3 ∧ tau 80 (-40) (-45) (st 60) = 45 / 2 - 30 * √3 ∧ sin (st 120) = √3 / 2 := by
  rw [show st 120 = 2 * st 60 by rw [st, st]; ring, sig, tau, sred, k60, cos_pi_sub, sin_pi_sub, cos_pi_div_three, sin_pi_div_three]
  exact ⟨by ring, by ring, rfl⟩
/-- 7. Normalna napetost pod 60°.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#n1-sigma
besedilo: »$\sigma_\varphi = 20 + 60 \cdot (-0{,}5) - 45 \cdot 0{,}866 \approx -49{,}0\,\mathrm{MPa}$.« -/
theorem n1_sigma : sig 80 (-40) (-45) (st 60) = 20 + 60 * (-0.5) - 45 * sin (st 120) ∧ |sig 80 (-40) (-45) (st 60) - -49.0| < 0.05 ∧ |20 + 60 * (-0.5) - 45 * 0.866 - (-49.0 : ℝ)| < 0.05 := by
  have := s3
  rw [n1v.1, n1v.2.2, abs_lt]
  exact ⟨by ring, ⟨by linarith, by linarith⟩, by norm_num [abs_lt]⟩
/-- 8. Strižna napetost pod 60°.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#n1-tau
besedilo: »$\tau_\varphi = -60 \cdot 0{,}866 - 45 \cdot (-0{,}5) \approx -29{,}5\,\mathrm{MPa}$.« -/
theorem n1_tau : tau 80 (-40) (-45) (st 60) = -60 * sin (st 120) - 45 * (-0.5) ∧ |tau 80 (-40) (-45) (st 60) - -29.5| < 0.05 ∧ |-60 * 0.866 - 45 * (-0.5) - (-29.5 : ℝ)| < 0.05 := by
  have := s3
  rw [n1v.2.1, n1v.2.2, abs_lt]
  exact ⟨by ring, ⟨by linarith, by linarith⟩, by norm_num [abs_lt]⟩
/-- 9. Preverba: natančno in z zaokroženima vrednostma.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#n1-preverba
besedilo: »Preverba: točka mora ležati na krogu, $\sqrt{(-49{,}0 - 20)^2 + 29{,}5^2} \approx 75\,\mathrm{MPa} = R$.« -/
theorem n1_preverba : √((sig 80 (-40) (-45) (st 60) - 20) ^ 2 + tau 80 (-40) (-45) (st 60) ^ 2) = 75 ∧ |√((-49.0 - 20) ^ 2 + 29.5 ^ 2) - 75| < 0.05 ∧ pol 80 (-40) (-45) = 75 := by
  have := krog 80 (-40) (-45) (st 60)
  rw [n1.1, n1.2] at this
  exact ⟨by rw [this, sqrt_sq (by norm_num)], kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num), n1.2⟩
/-- 10. Pogoja za σ₁ in za strig sta skupaj natanko R ≤ 80.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#n1-pogoja
besedilo: »Pogoj za $\sigma_1$: $20 + R \le 100$, torej $R \le 80\,\mathrm{MPa}$. Pogoj za strig: $R \le 90\,\mathrm{MPa}$. Merodajen je strožji, $R \le 80\,\mathrm{MPa}$.« -/
theorem n1_pogoja (t a b m : ℝ) (h : Gl 80 (-40) t a b) (hm : Smax 80 (-40) t m) :
    a = 20 + pol 80 (-40) t ∧ (a ≤ 100 ↔ pol 80 (-40) t ≤ 80) ∧ (m ≤ 90 ↔ pol 80 (-40) t ≤ 90) ∧ (a ≤ 100 ∧ m ≤ 90 ↔ pol 80 (-40) t ≤ 80) := by
  have e := (gl_iff.1 h).1
  rw [n1.1] at e
  rw [smax_iff.1 hm, e]
  refine ⟨rfl, ?_, Iff.rfl, ?_⟩ <;> constructor <;> intro h
  · linarith
  · linarith
  · linarith [h.1]
  · constructor <;> linarith
example := n1_pogoja (-45) _ _ _ (gl _ _ _) (smax _ _ _)
/-- pomozno -/
theorem n1m (t : ℝ) : pol 80 (-40) t ≤ 80 ↔ |t| ≤ √(80 ^ 2 - 60 ^ 2) := by
  rw [pol, sqrt_le_left (by norm_num), ← sqrt_sq_eq_abs, sqrt_le_sqrt_iff (by norm_num)]
  constructor <;> intro h <;> linarith
/-- 11. Dopustni strig.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#n1-dopustni
besedilo: »$\lvert\tau_{xy}\rvert \le \sqrt{80^2 - 60^2} = \sqrt{2800} \approx 52{,}9\,\mathrm{MPa}$.« -/
theorem n1_dopustni (t a b m : ℝ) (h : Gl 80 (-40) t a b) (hm : Smax 80 (-40) t m) : (a ≤ 100 ∧ m ≤ 90 ↔ |t| ≤ √(80 ^ 2 - 60 ^ 2)) ∧ √(80 ^ 2 - 60 ^ 2) = √2800 ∧ |√2800 - 52.9| < 0.05 :=
  ⟨by rw [(n1_pogoja t a b m h hm).2.2.2, n1m], by norm_num, kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩
example := n1_dopustni (-45) _ _ _ (gl _ _ _) (smax _ _ _)
/-- 12. Odgovor.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#n1-odgovor
besedilo: »Odgovor: (a) $\sigma_1 = 95\,\mathrm{MPa}$ v smeri, zavrteni za $18{,}4^\circ$ v smeri urnega kazalca od osi $x$, $\sigma_2 = -55\,\mathrm{MPa}$; (b) $\tau_{\max} = 75\,\mathrm{MPa}$ pod $45^\circ$ od glavnih smeri, tam je $\sigma = 20\,\mathrm{MPa}$; (c) $\sigma_\varphi \approx -49{,}0\,\mathrm{MPa}$, $\tau_\varphi \approx -29{,}5\,\mathrm{MPa}$; (d) $\lvert\tau_{xy}\rvert \le 52{,}9\,\mathrm{MPa}$, omejuje ga pogoj za $\sigma_1$.« -/
theorem n1_odgovor : (Gl 80 (-40) (-45) 95 (-55) ∧ sig 80 (-40) (-45) (smer 80 (-40) (-45)) = 95 ∧ |deg (smer 80 (-40) (-45)) - -18.4| < 0.05) ∧
    (Smax 80 (-40) (-45) 75 ∧ |tau 80 (-40) (-45) (smer 80 (-40) (-45) + st 45)| = 75 ∧ sig 80 (-40) (-45) (smer 80 (-40) (-45) + st 45) = 20) ∧
    (|sig 80 (-40) (-45) (st 60) - -49.0| < 0.05 ∧ |tau 80 (-40) (-45) (st 60) - -29.5| < 0.05) ∧
    ({t : ℝ | sred 80 (-40) + pol 80 (-40) t ≤ 100 ∧ pol 80 (-40) t ≤ 90} = {t | |t| ≤ √2800} ∧ {t : ℝ | sred 80 (-40) + pol 80 (-40) t ≤ 100} = {t | |t| ≤ √2800} ∧ |√2800 - 52.9| < 0.05) := by
  have k := (smer_vse (t := -45) (show (-40 : ℝ) < 80 by norm_num)).1
  rw [n1.1, n1.2] at k
  have d := (n1_dopustni 0 _ _ _ (gl _ _ _) (smax _ _ _)).2
  refine ⟨⟨((n1_glavni _ _).2).2 ⟨rfl, rfl⟩, by rw [k]; norm_num, n1_smer.2.2.2.1⟩, ⟨n1_strig.1, n1_strig.2.1, n1_strig.2.2.2.2.2.1⟩, ⟨n1_sigma.2.1, n1_tau.2.1⟩, ?_, ?_, d.2⟩ <;>
    ext t <;> have p := n1_pogoja t _ _ _ (gl _ _ _) (smax _ _ _) <;> rw [Set.mem_ofPred_eq, Set.mem_ofPred_eq, ← d.1, ← n1m]
  · exact p.2.2.2
  · exact p.2.1

/-! ## Naloga 2 in izpeljava -/

/-- 1. Odmika od središča iz ravnovesja klina, a = (σ_x − σ_y)/2.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#n2-enacbi
besedilo: »Transformacijski enačbi sta $\sigma_\varphi - \sigma_s = a\cos 2\varphi + \tau_{xy}\sin 2\varphi$ in $\tau_\varphi = -a\sin 2\varphi + \tau_{xy}\cos 2\varphi$.« -/
theorem n2_enacbi {sx sy t A f s u a : ℝ} (hA : 0 < A) (ha : a = (sx - sy) / 2) (h : Klin sx sy t A f s u) :
    s - sred sx sy = a * cos (2 * f) + t * sin (2 * f) ∧ u = -a * sin (2 * f) + t * cos (2 * f) := by
  have ⟨p, q⟩ := (klin_iff hA.ne').1 h
  rw [p, q, ha, sig, tau]; exact ⟨by ring, rfl⟩
example := n2_enacbi (sx := 50) (sy := 10) (t := -20) (A := 2) (f := 1) (a := 20) (by norm_num) (by norm_num) ((klin_iff (by norm_num)).2 ⟨rfl, rfl⟩)
/-- 2. Kvadrata in vsota: mešana člena imata nasprotna predznaka.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#n2-kvadrata
besedilo: »Obe kvadriramo in seštejemo. Mešana člena $\pm 2 a\,\tau_{xy}\sin 2\varphi\cos 2\varphi$ se odštejeta, pri $a^2$ in $\tau_{xy}^2$ pa ostane $\cos^2 2\varphi + \sin^2 2\varphi = 1$.« -/
theorem n2_kvadrata (a t f : ℝ) : (a * cos (2 * f) + t * sin (2 * f)) ^ 2 = a ^ 2 * cos (2 * f) ^ 2 + 2 * a * t * sin (2 * f) * cos (2 * f) + t ^ 2 * sin (2 * f) ^ 2 ∧
    (-a * sin (2 * f) + t * cos (2 * f)) ^ 2 = a ^ 2 * sin (2 * f) ^ 2 - 2 * a * t * sin (2 * f) * cos (2 * f) + t ^ 2 * cos (2 * f) ^ 2 ∧
    cos (2 * f) ^ 2 + sin (2 * f) ^ 2 = 1 ∧ (a * cos (2 * f) + t * sin (2 * f)) ^ 2 + (-a * sin (2 * f) + t * cos (2 * f)) ^ 2 = a ^ 2 + t ^ 2 :=
  ⟨by ring, by ring, cos_sq_add_sin_sq _, by linear_combination (a ^ 2 + t ^ 2) * cos_sq_add_sin_sq (2 * f)⟩
/-- 3. Vsaka ploskev da točko kroga.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#n2-krog
besedilo: »Dobimo $\left(\sigma_\varphi - \sigma_s\right)^2 + \tau_\varphi^2 = a^2 + \tau_{xy}^2 = R^2$. Kot je izpadel: vse ploskve skozi točko ležijo na krogu s središčem $(\sigma_s, 0)$ in polmerom $R$.« -/
theorem n2_krog (sx sy t f : ℝ) : (sig sx sy t f - sred sx sy) ^ 2 + tau sx sy t f ^ 2 = ((sx - sy) / 2) ^ 2 + t ^ 2 ∧ ((sx - sy) / 2) ^ 2 + t ^ 2 = pol sx sy t ^ 2 :=
  ⟨by rw [krog, pol_sq], (pol_sq _ _ _).symm⟩
/-- 4. Odvod.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#n2-odvod
besedilo: »(a) Odvajamo: $\dfrac{\mathrm{d}\sigma_\varphi}{\mathrm{d}\varphi} = -2a\sin 2\varphi + 2\tau_{xy}\cos 2\varphi = 2\tau_\varphi$. Odvod je nič natanko tam, kjer je $\tau_\varphi = 0$.« -/
theorem n2_odvod (sx sy t f : ℝ) : HasDerivAt (sig sx sy t) (-2 * ((sx - sy) / 2) * sin (2 * f) + 2 * t * cos (2 * f)) f ∧
    -2 * ((sx - sy) / 2) * sin (2 * f) + 2 * t * cos (2 * f) = 2 * tau sx sy t f ∧ (deriv (sig sx sy t) f = 0 ↔ tau sx sy t f = 0) := by
  have e : -2 * ((sx - sy) / 2) * sin (2 * f) + 2 * t * cos (2 * f) = 2 * tau sx sy t f := by rw [tau]; ring
  exact ⟨e ▸ odvod sx sy t f, e, by rw [(odvod sx sy t f).deriv, mul_eq_zero, or_iff_right two_ne_zero]⟩
/-- 5. Glavne ploskve: tangens, napetosti, kota 2φ₀ se razlikujeta za večkratnik 180° (najbližja različna za 180°), smeri sta pravokotni.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#n2-glavne
besedilo: »Iz $\tau_\varphi = 0$ sledi $\tan 2\varphi_0 = \dfrac{\tau_{xy}}{a} = \dfrac{2\tau_{xy}}{\sigma_x - \sigma_y}$. Enačba kroga da tam $\sigma_\varphi - \sigma_s = \pm R$, torej $\sigma_{1,2} = \sigma_s \pm R$. Rešitvi za $2\varphi_0$ se razlikujeta za $180^\circ$, glavni smeri sta zato pravokotni.« -/
theorem n2_glavne (sx sy t f : ℝ) (h : sx ≠ sy) (hf : tau sx sy t f = 0) : tan (2 * f) = t / ((sx - sy) / 2) ∧ t / ((sx - sy) / 2) = 2 * t / (sx - sy) ∧
    (sig sx sy t f - sred sx sy = pol sx sy t ∨ sig sx sy t f - sred sx sy = -pol sx sy t) ∧ {g | tau sx sy t g = 0} = {g | ∃ k : ℤ, 2 * g = 2 * f + k * π} ∧
    sig sx sy t (f + st 90) - sred sx sy = -(sig sx sy t f - sred sx sy) := by
  have a : sx - sy ≠ 0 := sub_ne_zero.2 h
  have e : t / ((sx - sy) / 2) = 2 * t / (sx - sy) := by field_simp
  have ⟨c, d⟩ := (tangens sx sy t f h).1 hf
  refine ⟨by rw [d, e], e, ?_, ?_, by rw [(za90 _ _ _ _).1]; ring⟩
  · rcases (brez_striga _ _ _ _).1 hf with k | k
    · exact Or.inl (by linarith)
    · exact Or.inr (by linarith)
  · ext g
    have w : t * cos (2 * f) = (sx - sy) / 2 * sin (2 * f) := by
      rw [tan_eq_sin_div_cos, div_eq_div_iff c a] at d; linear_combination -d / 2
    have z : tau sx sy t g * cos (2 * f) = -((sx - sy) / 2) * sin (2 * g - 2 * f) := by rw [tau, sin_sub]; linear_combination cos (2 * g) * w
    have q : tau sx sy t g = 0 ↔ sin (2 * g - 2 * f) = 0 := by
      rw [← mul_eq_zero_iff_right c, z, mul_eq_zero, or_iff_right (neg_ne_zero.2 (div_ne_zero a two_ne_zero))]
    rw [Set.mem_ofPred_eq, Set.mem_ofPred_eq, q, sin_eq_zero_iff]
    exact exists_congr fun k => ⟨fun h => by linarith, fun h => by linarith⟩
example := n2_glavne 0 1 0 0 (by norm_num) (by simp [tau])
/-- 6. Strig je po velikosti največ R, enakost natanko pri σ = σ_s.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#n2-najvecji
besedilo: »(b) Iz enačbe kroga je $\tau_\varphi^2 = R^2 - \left(\sigma_\varphi - \sigma_s\right)^2 \le R^2$. Enakost velja le pri $\sigma_\varphi = \sigma_s$, torej je $\tau_{\max} = R$ in normalna napetost tam $\sigma_s$.« -/
theorem n2_najvecji (sx sy t f : ℝ) : tau sx sy t f ^ 2 = pol sx sy t ^ 2 - (sig sx sy t f - sred sx sy) ^ 2 ∧ tau sx sy t f ^ 2 ≤ pol sx sy t ^ 2 ∧
    (|tau sx sy t f| = pol sx sy t ↔ sig sx sy t f = sred sx sy) ∧ Smax sx sy t (pol sx sy t) := by
  have k := krog sx sy t f
  refine ⟨by linarith, by nlinarith [sq_nonneg (sig sx sy t f - sred sx sy)], ⟨fun h => ?_, fun h => ?_⟩, smax _ _ _⟩
  · rw [← h, sq_abs] at k
    linarith [pow_eq_zero_iff two_ne_zero |>.1 (show (sig sx sy t f - sred sx sy) ^ 2 = 0 by linarith)]
  · rw [h, sub_self, zero_pow two_ne_zero, zero_add] at k
    rw [← sqrt_sq_eq_abs, k, sqrt_sq (pol_nn _ _ _)]
/-- 7. Zasuk elementa za 45° je zasuk za 90° na krogu in zamenja glavne ploskve s ploskvami s σ = σ_s.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#n2-45
besedilo: »Ti točki sta na krogu za $90^\circ$ oddaljeni od $\sigma_1$ in $\sigma_2$, na elementu torej za $45^\circ$ od glavnih smeri.« -/
theorem n2_45 (sx sy t f : ℝ) : 2 * (f + st 45) - 2 * f = st 90 ∧ (tau sx sy t f = 0 ↔ sig sx sy t (f + st 45) = sred sx sy) ∧ (tau sx sy t f = 0 ↔ |tau sx sy t (f + st 45)| = pol sx sy t) :=
  ⟨by rw [st, st]; ring, by rw [(za45 _ _ _ _).1, add_eq_left], by rw [(n2_najvecji _ _ _ _).2.2.1, (za45 _ _ _ _).1, add_eq_left]⟩

/-! ## Naloga 3 -/

/-- Če je na ploskvi f napetost σ₁, sta odmika točke X od središča R cos 2f in R sin 2f.
pomozno -/
theorem obrat {sx sy t f : ℝ} (h : sig sx sy t f = sred sx sy + pol sx sy t) : (sx - sy) / 2 = pol sx sy t * cos (2 * f) ∧ t = pol sx sy t * sin (2 * f) := by
  have k := pol_sq sx sy t
  have c := sin_sq_add_cos_sq (2 * f)
  rw [sig, add_assoc, add_right_inj] at h
  generalize pol sx sy t = R at *
  generalize (sx - sy) / 2 = a at *
  have s : (a - R * cos (2 * f)) ^ 2 + (t - R * sin (2 * f)) ^ 2 = 0 := by linear_combination -2 * R * h - k + R ^ 2 * c
  constructor
  · nlinarith [sq_nonneg (a - R * cos (2 * f)), sq_nonneg (t - R * sin (2 * f)), pow_eq_zero_iff two_ne_zero |>.1 (le_antisymm (by linarith [sq_nonneg (t - R * sin (2 * f))]) (sq_nonneg (a - R * cos (2 * f))))]
  · nlinarith [pow_eq_zero_iff two_ne_zero |>.1 (le_antisymm (by linarith [sq_nonneg (a - R * cos (2 * f))]) (sq_nonneg (t - R * sin (2 * f))))]
/-- Meritev: glavni napetosti 120 in −40, napetost 120 na ploskvi pod 30°. -/
def Meritev (sx sy t : ℝ) : Prop := Gl sx sy t 120 (-40) ∧ sig sx sy t (st 30) = 120
/-- pomozno -/
theorem n3r {sx sy t : ℝ} (h : Gl sx sy t 120 (-40)) : sred sx sy = 40 ∧ pol sx sy t = 80 := by
  have ⟨a, b⟩ := gl_iff.1 h; constructor <;> linarith
/-- pomozno -/
theorem n3 (sx sy t : ℝ) : Meritev sx sy t ↔ sx = 80 ∧ sy = 0 ∧ t = 40 * √3 := by
  constructor
  · rintro ⟨h, k⟩
    have ⟨a, b⟩ := n3r h
    have ⟨c, d⟩ := obrat (sx := sx) (sy := sy) (t := t) (f := st 30) (by rw [k, a, b]; norm_num)
    rw [b, k30, cos_pi_div_three] at c; rw [b, k30, sin_pi_div_three] at d; rw [sred] at a
    exact ⟨by linarith, by linarith, by linarith⟩
  · rintro ⟨rfl, rfl, rfl⟩
    have b : pol 80 0 (40 * √3) = 80 := pol_eq (by norm_num) (by rw [mul_pow, sq_sqrt (by norm_num)]; norm_num)
    have a : sred 80 0 = 40 := by norm_num [sred]
    refine ⟨gl_iff.2 (by rw [a, b]; norm_num), ?_⟩
    rw [sig, a, k30, cos_pi_div_three, sin_pi_div_three]
    linear_combination 20 * sq_sqrt (show (0 : ℝ) ≤ 3 by norm_num)
/-- pomozno -/
theorem n3z : Meritev 80 0 (40 * √3) := (n3 _ _ _).2 ⟨rfl, rfl, rfl⟩
/-- 1. Središče in polmer iz glavnih napetosti.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#n3-krog
besedilo: »Središče in polmer kroga: $\sigma_s = \dfrac{120 - 40}{2} = 40\,\mathrm{MPa}$, $R = \dfrac{120 + 40}{2} = 80\,\mathrm{MPa}$.« -/
theorem n3_krog (sx sy t : ℝ) (h : Gl sx sy t 120 (-40)) : (sred sx sy = (120 - 40) / 2 ∧ sred sx sy = 40) ∧ pol sx sy t = (120 + 40) / 2 ∧ pol sx sy t = 80 := by
  rw [(n3r h).1, (n3r h).2]; norm_num
example := n3_krog _ _ _ n3z.1
/-- 2. Odmika točke X od središča, splošno in pri kotu 60° na krogu.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#n3-tocka
besedilo: »Na krogu je točka $X$ od točke $\sigma_1$ oddaljena za $2\varphi_0 = 60^\circ$. Njeni koordinati glede na središče sta $R\cos 2\varphi_0$ in $R\sin 2\varphi_0$.« -/
theorem n3_tocka (sx sy t f : ℝ) (h : sig sx sy t f = sred sx sy + pol sx sy t) : 2 * st 30 = st 60 ∧ sx - sred sx sy = pol sx sy t * cos (2 * f) ∧ t = pol sx sy t * sin (2 * f) :=
  ⟨by rw [st, st]; ring, by rw [← (obrat h).1, sred]; ring, (obrat h).2⟩
example := n3_tocka 80 0 (40 * √3) (st 30) (by rw [n3z.2, (n3r n3z.1).1, (n3r n3z.1).2]; norm_num)
/-- 3. σ_x.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#n3-sx
besedilo: »$\sigma_x = 40 + 80 \cdot 0{,}5 = 80\,\mathrm{MPa}$.« -/
theorem n3_sx (sx sy t : ℝ) (h : Meritev sx sy t) : sx = 40 + 80 * cos (st 60) ∧ cos (st 60) = 0.5 ∧ sx = 80 := by
  have := ((n3 _ _ _).1 h).1; rw [this, p2_funkciji.1]; norm_num
example := n3_sx _ _ _ n3z
/-- 4. σ_y.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#n3-sy
besedilo: »$\sigma_y = 40 - 80 \cdot 0{,}5 = 0\,\mathrm{MPa}$.« -/
theorem n3_sy (sx sy t : ℝ) (h : Meritev sx sy t) : sy = 40 - 80 * cos (st 60) ∧ cos (st 60) = 0.5 ∧ sy = 0 := by
  have := ((n3 _ _ _).1 h).2.1; rw [this, p2_funkciji.1]; norm_num
example := n3_sy _ _ _ n3z
/-- 5. τ_xy in predznak: pri 0 < φ₀ < 90° glavne smeri s σ₁ je τ > 0.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#n3-tau
besedilo: »$\tau_{xy} = 80 \cdot 0{,}866 \approx 69{,}3\,\mathrm{MPa}$. Predznak je pozitiven, ker je $\varphi_0 > 0$ in $\sigma_x > \sigma_y$.« -/
theorem n3_tau (sx sy t : ℝ) (h : Meritev sx sy t) : t = 80 * sin (st 60) ∧ |t - 69.3| < 0.05 ∧ |80 * 0.866 - (69.3 : ℝ)| < 0.05 ∧
    ∀ x y u : ℝ, y < x → (0 < smer x y u ↔ 0 < u) := by
  have e := ((n3 _ _ _).1 h).2.2
  have := s3
  rw [show sin (st 60) = √3 / 2 by rw [show st 60 = π / 3 by rw [st]; ring, sin_pi_div_three], e, abs_lt]
  refine ⟨by ring, ⟨by linarith, by linarith⟩, by norm_num [abs_lt], fun x y u h => ?_⟩
  rw [smer, div_pos_iff_of_pos_right two_pos, arctan_pos, div_pos_iff_of_pos_right (by linarith)]; constructor <;> intro k <;> linarith
example := (n3_tau _ _ _ n3z).2.2.2 40 0 15 (by norm_num)
/-- 6. Preverba.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#n3-preverba
besedilo: »Preverba: $\tan 2\varphi_0 = \dfrac{2 \cdot 69{,}3}{80 - 0} \approx 1{,}73$, kar je $\tan 60^\circ$; vsota $80 + 0 = 80\,\mathrm{MPa} = \sigma_1 + \sigma_2$.« -/
theorem n3_preverba (sx sy t : ℝ) (h : Meritev sx sy t) : 2 * t / (sx - sy) = tan (st 60) ∧ |tan (st 60) - 1.73| < 0.005 ∧ |2 * 69.3 / (80 - 0) - (1.73 : ℝ)| < 0.005 ∧
    sx + sy = 120 + -40 ∧ (80 + 0 : ℝ) = 80 := by
  obtain ⟨rfl, rfl, rfl⟩ := (n3 _ _ _).1 h
  have := s3
  rw [show st 60 = π / 3 by rw [st]; ring, tan_pi_div_three, abs_lt]
  exact ⟨by ring, ⟨by linarith, by linarith⟩, by norm_num [abs_lt], by norm_num, by norm_num⟩
example := n3_preverba _ _ _ n3z
/-- 7. Odgovor: meritev določa natanko eno stanje; je vsota stanja osne sile (samo σ_x) in stanja torzije (samo τ_xy) z istimi napetostmi na vsaki ploskvi.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#n3-odgovor
besedilo: »Odgovor: $\sigma_x = 80\,\mathrm{MPa}$, $\sigma_y = 0$, $\tau_{xy} \approx 69{,}3\,\mathrm{MPa}$. Stanje je lahko nastalo v taki palici: osna sila da samo $\sigma_x$, torzija samo $\tau_{xy}$, napetosti $\sigma_y$ pa ni, če os $x$ kaže vzdolž palice.« -/
theorem n3_odgovor (sx sy t f : ℝ) (h : Meritev sx sy t) : sx = 80 ∧ sy = 0 ∧ |t - 69.3| < 0.05 ∧ sig sx sy t f = sig 80 0 0 f + sig 0 0 t f ∧ tau sx sy t f = tau 80 0 0 f + tau 0 0 t f := by
  have ⟨a, b, _⟩ := (n3 _ _ _).1 h
  refine ⟨a, b, (n3_tau _ _ _ h).2.1, ?_, ?_⟩ <;> rw [a, b] <;> simp only [sig, tau, sred] <;> ring
example := n3_odgovor _ _ _ 1 n3z

/-! ## Korak za korakom -/

/-- pomozno -/
theorem m : sred 50 (-30) = 10 ∧ pol 50 (-30) 30 = 50 := ⟨by norm_num [sred], pol_eq (by norm_num) (by norm_num)⟩
/-- 3. Središče je razpolovišče točk X(50, 30) in Y(−30, −30).
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#mohr-sredisce
besedilo: »Središče je razpolovišče: $\sigma_s = \dfrac{50 - 30}{2} = 10\,\mathrm{MPa}$.« -/
theorem mohr_sredisce : midpoint ℝ ((50, 30) : ℝ × ℝ) (-30, -30) = (sred 50 (-30), 0) ∧ sred 50 (-30) = 10 := ⟨(premer 50 (-30) 30).1, m.1⟩
/-- 4. Polmer je razdalja od C(10, 0) do X(50, 30).
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#mohr-polmer
besedilo: »Polmer je razdalja od $C$ do $X$: $R = \sqrt{40^2 + 30^2} = 50\,\mathrm{MPa}$.« -/
theorem mohr_polmer : √((50 - 10) ^ 2 + (30 - 0) ^ 2) = √(40 ^ 2 + 30 ^ 2) ∧ √(40 ^ 2 + 30 ^ 2) = 50 ∧ pol 50 (-30) 30 = 50 :=
  ⟨by norm_num, by rw [show (40 ^ 2 + 30 ^ 2 : ℝ) = 50 ^ 2 by norm_num, sqrt_sq (by norm_num)], m.2⟩
/-- 5. Presečišči kroga z osjo σ sta glavni napetosti.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#mohr-presecisci
besedilo: »Preberi presečišči: $\sigma_1 = 10 + 50 = 60\,\mathrm{MPa}$, $\sigma_2 = 10 - 50 = -40\,\mathrm{MPa}$.« -/
theorem mohr_presecisci : {p : ℝ × ℝ | (p.1 - 10) ^ 2 + p.2 ^ 2 = 50 ^ 2 ∧ p.2 = 0} = {(60, 0), (-40, 0)} ∧ Gl 50 (-30) 30 60 (-40) := by
  have h := (presecisca 50 (-30) 30).1
  rw [m.1, m.2] at h
  exact ⟨by rw [h]; norm_num, gl_iff.2 (by rw [m.1, m.2]; norm_num)⟩
/-- 6. Kot od X do σ₁ na krogu in pol tega kota na elementu.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#mohr-kot
besedilo: »Kot od $X$ do $\sigma_1$ na krogu: $\tan 2\varphi_0 = \dfrac{30}{40} = 0{,}75$, torej $2\varphi_0 \approx 36{,}9^\circ$. Na elementu je glavna smer zavrtena za $18{,}4^\circ$ v isti smeri.« -/
theorem mohr_kot : tan (2 * smer 50 (-30) 30) = 30 / 40 ∧ (30 / 40 : ℝ) = 0.75 ∧ |deg (2 * smer 50 (-30) 30) - 36.9| < 0.05 ∧ |deg (smer 50 (-30) 30) - 18.4| < 0.05 ∧
    sig 50 (-30) 30 (smer 50 (-30) 30) = 60 := by
  have e : smer 50 (-30) 30 = smer 40 0 15 := by rw [smer, smer]; norm_num
  have h := (smer_vse (t := 30) (show (-30 : ℝ) < 50 by norm_num)).1
  rw [m.1, m.2] at h
  exact ⟨by rw [e, p1_smer.1]; norm_num, by norm_num, by rw [e]; exact p1_smer.2.2.1, by rw [e]; exact p1_smer.2.2.2.1, by rw [h]; norm_num⟩
/-- 7. Najnižja točka kroga (os τ navzdol, torej največji τ) je (10, 50).
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#mohr-strig
besedilo: »Najnižja točka kroga: $\tau_{\max} = 50\,\mathrm{MPa}$.« -/
theorem mohr_strig : IsGreatest (Prod.snd '' {p : ℝ × ℝ | (p.1 - 10) ^ 2 + p.2 ^ 2 = 50 ^ 2}) 50 ∧ Smax 50 (-30) 30 50 := by
  refine ⟨⟨⟨(10, 50), by norm_num, rfl⟩, ?_⟩, smax_iff.2 m.2.symm⟩
  rintro _ ⟨p, hp, rfl⟩
  rw [Set.mem_ofPred_eq] at hp
  nlinarith [sq_nonneg (p.1 - 10), sq_nonneg (p.2 - 50)]
/-- 8. Preverba.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#mohr-vsota
besedilo: »Preverba: $\sigma_1 + \sigma_2 = 20\,\mathrm{MPa} = \sigma_x + \sigma_y$.« -/
theorem mohr_vsota (a b : ℝ) (h : Gl 50 (-30) 30 a b) : a + b = 20 ∧ (20 : ℝ) = 50 + -30 := by
  have ⟨p, q⟩ := gl_iff.1 h; rw [p, q, m.1]; norm_num
example := mohr_vsota _ _ mohr_presecisci.2

/-! ## Bolj natančno -/

/-- Ravnovesje klina v smeri normale poševne ploskve.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#klin-normala
besedilo: »$$\sigma_\varphi A = \sigma_x A\cos^2\varphi + \sigma_y A\sin^2\varphi + 2\tau_{xy} A\sin\varphi\cos\varphi$$« -/
theorem klin_normala {sx sy t A f s u : ℝ} (h : Klin sx sy t A f s u) : s * A = sx * A * cos f ^ 2 + sy * A * sin f ^ 2 + 2 * t * A * sin f * cos f := by
  linear_combination cos f * h.1 + sin f * h.2 - A * s * sin_sq_add_cos_sq f
example := klin_normala (sx := 50) (sy := 10) (t := -20) (A := 2) (f := 1) ((klin_iff (by norm_num)).2 ⟨rfl, rfl⟩)
/-- Dvojni koti in obe transformacijski enačbi.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#dvojni-koti
besedilo: »S $\cos^2\varphi = \tfrac{1}{2}(1 + \cos 2\varphi)$, $\sin^2\varphi = \tfrac{1}{2}(1 - \cos 2\varphi)$ in $2\sin\varphi\cos\varphi = \sin 2\varphi$ dobimo formulo za $\sigma_\varphi$ iz točke 4. Ravnovesje v smeri poševne ploskve na enak način da $\tau_\varphi$.« -/
theorem dvojni_koti (f : ℝ) {sx sy t A s u : ℝ} (hA : A ≠ 0) (h : Klin sx sy t A f s u) : cos f ^ 2 = 1 / 2 * (1 + cos (2 * f)) ∧ sin f ^ 2 = 1 / 2 * (1 - cos (2 * f)) ∧
    2 * sin f * cos f = sin (2 * f) ∧ s = sig sx sy t f ∧ u = tau sx sy t f :=
  ⟨by rw [cos_two_mul]; ring, by rw [cos_two_mul]; linear_combination sin_sq_add_cos_sq f, (sin_two_mul f).symm, (klin_iff hA).1 h⟩
example := dvojni_koti 1 (sx := 50) (sy := 10) (t := -20) (A := 2) (by norm_num) ((klin_iff (by norm_num)).2 ⟨rfl, rfl⟩)
/-- Enačba kroga iz ravnovesja klina.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#enacba-kroga
besedilo: »$$\left(\sigma_\varphi - \sigma_s\right)^2 + \tau_\varphi^2 = R^2$$« -/
theorem enacba_kroga {sx sy t A f s u : ℝ} (hA : A ≠ 0) (h : Klin sx sy t A f s u) : (s - sred sx sy) ^ 2 + u ^ 2 = pol sx sy t ^ 2 := by
  rw [((klin_iff hA).1 h).1, ((klin_iff hA).1 h).2, krog]
example := enacba_kroga (sx := 50) (sy := 10) (t := -20) (A := 2) (f := 1) (by norm_num) ((klin_iff (by norm_num)).2 ⟨rfl, rfl⟩)
/-- Ploskve dajo natanko vse točke kroga s središčem (σ_s, 0) in polmerom R.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#mohrov-krog
besedilo: »To je krog s središčem $(\sigma_s, 0)$ in polmerom $R$: Mohrov krog« -/
theorem mohrov_krog (sx sy t : ℝ) : range (fun f => (sig sx sy t f, tau sx sy t f)) = {p : ℝ × ℝ | (p.1 - sred sx sy) ^ 2 + (p.2 - 0) ^ 2 = pol sx sy t ^ 2} := by
  ext ⟨x, y⟩
  change _ ↔ (x - sred sx sy) ^ 2 + (y - 0) ^ 2 = _
  rw [sub_zero]
  constructor
  · rintro ⟨f, hf⟩; obtain ⟨rfl, rfl⟩ := Prod.mk.inj hf; exact krog _ _ _ _
  · intro h
    obtain ⟨θ, h1, h2⟩ := oblika sx sy t
    obtain ⟨α, k1, k2⟩ := oblika (2 * (x - sred sx sy)) 0 y
    have e : pol (2 * (x - sred sx sy)) 0 y = pol sx sy t := pol_eq (pol_nn _ _ _) (by rw [← h]; ring)
    rw [e] at k1 k2
    refine ⟨(θ - α) / 2, ?_⟩
    simp only [(valna h1 h2 _).1, (valna h1 h2 _).2, show 2 * ((θ - α) / 2) - θ = -α by ring, cos_neg, sin_neg, Prod.mk.injEq]
    constructor <;> linarith
/-- Odvod normalne napetosti po kotu.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#odvod-sigma
besedilo: »$$\frac{\mathrm{d}\sigma_\varphi}{\mathrm{d}\varphi} = -(\sigma_x - \sigma_y)\sin 2\varphi + 2\tau_{xy}\cos 2\varphi = 2\tau_\varphi$$« -/
theorem odvod_sigma (sx sy t f : ℝ) : HasDerivAt (sig sx sy t) (-(sx - sy) * sin (2 * f) + 2 * t * cos (2 * f)) f ∧ -(sx - sy) * sin (2 * f) + 2 * t * cos (2 * f) = 2 * tau sx sy t f := by
  have e : -(sx - sy) * sin (2 * f) + 2 * t * cos (2 * f) = 2 * tau sx sy t f := by rw [tau]; ring
  exact ⟨e ▸ odvod sx sy t f, e⟩
/-- Lokalni ekstrem je natanko na ploskvah brez striga.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#ekstrem
besedilo: »pokaže, da ima $\sigma_\varphi$ ekstrem natanko tam, kjer je $\tau_\varphi = 0$.« -/
theorem ekstrem (sx sy t f : ℝ) : IsLocalExtr (sig sx sy t) f ↔ tau sx sy t f = 0 := by
  constructor
  · intro h
    have := h.hasDerivAt_eq_zero (odvod sx sy t f); linarith
  · intro h
    rcases (brez_striga _ _ _ _).1 h with k | k
    · exact Or.inr (Filter.Eventually.of_forall fun g => by rw [k]; exact (gl sx sy t).1.2 ⟨g, rfl⟩)
    · exact Or.inl (Filter.Eventually.of_forall fun g => by rw [k]; exact (gl sx sy t).2.2 ⟨g, rfl⟩)

/-! ## Preveri se -/

/-- Kviz 1.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#kviz1
besedilo: »Na glavnih ploskvah je $\tau_\varphi = 0$, normalna napetost pa doseže največjo ($\sigma_1$) ali najmanjšo ($\sigma_2$) vrednost.« -/
theorem kviz1 (sx sy t a b f : ℝ) (h : Gl sx sy t a b) : (sig sx sy t f = a ∨ sig sx sy t f = b ↔ tau sx sy t f = 0) ∧ (∀ g, b ≤ sig sx sy t g ∧ sig sx sy t g ≤ a) :=
  ⟨(glavne sx sy t a b f h).2.2, fun g => ⟨h.2.2 ⟨g, rfl⟩, h.1.2 ⟨g, rfl⟩⟩⟩
example := kviz1 0 0 35 _ _ (st 45) (gl 0 0 35)
/-- pomozno -/
theorem k2 : sred 30 (-10) = 10 ∧ pol 30 (-10) 15 = 25 := ⟨by norm_num [sred], pol_eq (by norm_num) (by norm_num)⟩
/-- Kviz 2: σ_x ni največja, kadar je τ ≠ 0.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#kviz2-sx
besedilo: »Če je $\tau_{xy} \ne 0$, je $\sigma_1$ vedno večja od $\sigma_x$; $\sigma_x$ ni največja normalna napetost.« -/
theorem kviz2_sx (sx sy t a b : ℝ) (ht : t ≠ 0) (h : Gl sx sy t a b) : sx < a ∧ ¬ IsGreatest (range (sig sx sy t)) sx := by
  have : sx < a := by rw [(gl_iff.1 h).1]; exact (vecja ht).1
  exact ⟨this, fun k => absurd (k.unique h.1) this.ne⟩
example := kviz2_sx 30 (-10) 15 _ _ (by norm_num) (gl _ _ _)
/-- Kviz 2: pri σ_s > 0 je σ₁ večja od največjega striga.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#kviz2-strig
besedilo: »$\tau_{\max} = R$, $\sigma_1 = \sigma_s + R$; pri pozitivni $\sigma_s$ je $\sigma_1$ večja od $R$.« -/
theorem kviz2_strig (sx sy t a b m : ℝ) (hs : 0 < sred sx sy) (h : Gl sx sy t a b) (hm : Smax sx sy t m) : m = pol sx sy t ∧ a = sred sx sy + pol sx sy t ∧ m < a := by
  rw [smax_iff.1 hm, (gl_iff.1 h).1]; exact ⟨rfl, rfl, by linarith⟩
example := kviz2_strig 30 (-10) 15 _ _ _ (by norm_num [sred]) (gl _ _ _) (smax _ _ _)
/-- Kviz 2, odgovor.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#kviz2
besedilo: »$\sigma_s = 10\,\mathrm{MPa}$, $R = \sqrt{20^2 + 15^2} = 25\,\mathrm{MPa}$, torej $\sigma_1 = 35\,\mathrm{MPa} > \sigma_x = 30\,\mathrm{MPa} > \tau_{\max} = 25\,\mathrm{MPa}$.« -/
theorem kviz2 (a b m : ℝ) (h : Gl 30 (-10) 15 a b) (hm : Smax 30 (-10) 15 m) : sred 30 (-10) = 10 ∧ pol 30 (-10) 15 = √(20 ^ 2 + 15 ^ 2) ∧ pol 30 (-10) 15 = 25 ∧ a = 35 ∧ m = 25 ∧ a > 30 ∧ 30 > m := by
  rw [smax_iff.1 hm, (gl_iff.1 h).1, k2.1, k2.2, show (20 ^ 2 + 15 ^ 2 : ℝ) = 25 ^ 2 by norm_num, sqrt_sq (by norm_num)]; norm_num
example := kviz2 _ _ _ (gl _ _ _) (smax _ _ _)
/-- Kviz 3: središče (razpolovišče glavnih napetosti) je pri vsakem strigu isto.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#kviz3-sredisce
besedilo: »Središče je $\sigma_s = (\sigma_x + \sigma_y)/2$ in od striga ni odvisno.« -/
theorem kviz3_sredisce (sx sy t a b : ℝ) (h : Gl sx sy t a b) : (a + b) / 2 = (sx + sy) / 2 := (srednja sx sy t 0 a b h).2
example := kviz3_sredisce 60 20 15 _ _ (gl _ _ _)
/-- pomozno -/
theorem raste {sx sy t u : ℝ} (h : |t| < |u|) : pol sx sy t < pol sx sy u := by
  rw [pol, pol]; exact sqrt_lt_sqrt (by positivity) (by have := sq_lt_sq.2 h; linarith)
/-- Kviz 3: pri σ_x ≠ σ_y polmer zraste manj kot |τ|.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#kviz3-polmer
besedilo: »$R$ je hipotenuza, $\sqrt{(\ldots)^2 + \tau_{xy}^2}$, zato ne raste za enak znesek kot $\tau_{xy}$.« -/
theorem kviz3_polmer (sx sy t u : ℝ) (h : sx ≠ sy) (htu : |t| < |u|) : pol sx sy t = √(((sx - sy) / 2) ^ 2 + t ^ 2) ∧ 0 < pol sx sy u - pol sx sy t ∧ pol sx sy u - pol sx sy t < |u| - |t| := by
  have r := raste (sx := sx) (sy := sy) htu
  have a : 0 < ((sx - sy) / 2) ^ 2 := by have := sub_ne_zero.2 h; positivity
  have p := pol_sq sx sy t; have q := pol_sq sx sy u
  have e : ∀ v, |v| < pol sx sy v := fun v => by rw [pol, ← sqrt_sq_eq_abs]; exact sqrt_lt_sqrt (sq_nonneg _) (by linarith)
  have := e t; have := e u; have := abs_nonneg t; have := sq_abs t; have := sq_abs u
  exact ⟨rfl, by linarith, by nlinarith⟩
example := kviz3_polmer 60 20 15 20 (by norm_num) (by norm_num [abs_of_pos])
/-- Kviz 3: razdalja točke X do središča je R in zraste, ko se X odmakne od osi.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#kviz3-tocka
besedilo: »Točka $X$ se premakne stran od osi, zato se poveča razdalja do središča, torej polmer.« -/
theorem kviz3_tocka (sx sy t u : ℝ) (h : |t| < |u|) : √((sx - sred sx sy) ^ 2 + (t - 0) ^ 2) = pol sx sy t ∧ √((sx - sred sx sy) ^ 2 + (t - 0) ^ 2) < √((sx - sred sx sy) ^ 2 + (u - 0) ^ 2) := by
  rw [(premer sx sy t).2.1, (premer sx sy u).2.1]; exact ⟨rfl, raste h⟩
example := kviz3_tocka 60 20 15 20 (by norm_num [abs_of_pos])
/-- Kviz 3, odgovor.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#kviz3
besedilo: »$\sigma_s$ je odvisna samo od normalnih napetosti, $R$ pa raste s $\tau_{xy}$. Zato $\sigma_1$ zraste, $\sigma_2$ pa pade.« -/
theorem kviz3 (sx sy t u a b c d : ℝ) (htu : |t| < |u|) (h : Gl sx sy t a b) (k : Gl sx sy u c d) : (c + d) / 2 = (a + b) / 2 ∧ pol sx sy t < pol sx sy u ∧ a < c ∧ d < b := by
  have r := raste (sx := sx) (sy := sy) htu
  rw [(gl_iff.1 h).1, (gl_iff.1 h).2, (gl_iff.1 k).1, (gl_iff.1 k).2]; exact ⟨by ring, r, by linarith, by linarith⟩
example := kviz3 60 20 15 20 _ _ _ _ (by norm_num [abs_of_pos]) (gl _ _ _) (gl _ _ _)
/-- pomozno -/
theorem k4 : sred 60 20 = 40 ∧ pol 60 20 15 = 25 := ⟨by norm_num [sred], pol_eq (by norm_num) (by norm_num)⟩
/-- Kviz 4: 60 je dana napetost, σ₁ je večja.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#kviz4-dana
besedilo: »To je največja dana napetost. Zaradi striga je $\sigma_1$ večja.« -/
theorem kviz4_dana (a b : ℝ) (h : Gl 60 20 15 a b) : max 60 20 = (60 : ℝ) ∧ 60 < a := by rw [(gl_iff.1 h).1, k4.1, k4.2]; norm_num
example := kviz4_dana _ _ (gl _ _ _)
/-- Kviz 4: 60 + 15 = 75 ni σ₁.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#kviz4-vsota
besedilo: »Strig se ne prišteje kar k $\sigma_x$; prispeva k polmeru kroga.« -/
theorem kviz4_vsota (a b : ℝ) (h : Gl 60 20 15 a b) : (60 + 15 : ℝ) = 75 ∧ a ≠ 60 + 15 ∧ a = 40 + pol 60 20 15 := by rw [(gl_iff.1 h).1, k4.1, k4.2]; norm_num
example := kviz4_vsota _ _ (gl _ _ _)
/-- Kviz 4: σ_s + τ = 55 ni σ₁.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#kviz4-strig
besedilo: »To je $\sigma_s + \tau_{xy}$. Prišteti moraš polmer $R$, ne samo strig.« -/
theorem kviz4_strig (a b : ℝ) (h : Gl 60 20 15 a b) : sred 60 20 + 15 = 55 ∧ a ≠ sred 60 20 + 15 ∧ a = sred 60 20 + pol 60 20 15 := by rw [(gl_iff.1 h).1, k4.1, k4.2]; norm_num
example := kviz4_strig _ _ (gl _ _ _)
/-- Kviz 4, odgovor.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#kviz4
besedilo: »$\sigma_s = 40\,\mathrm{MPa}$, $R = \sqrt{20^2 + 15^2} = 25\,\mathrm{MPa}$, $\sigma_1 = 40 + 25 = 65\,\mathrm{MPa}$.« -/
theorem kviz4 (a b : ℝ) (h : Gl 60 20 15 a b) : sred 60 20 = 40 ∧ pol 60 20 15 = √(20 ^ 2 + 15 ^ 2) ∧ pol 60 20 15 = 25 ∧ a = 40 + 25 ∧ a = 65 := by
  rw [(gl_iff.1 h).1, k4.1, k4.2, show (20 ^ 2 + 15 ^ 2 : ℝ) = 25 ^ 2 by norm_num, sqrt_sq (by norm_num)]; norm_num
example := kviz4 _ _ (gl _ _ _)
/-- Kviz 5: polovica velja za strig v nategu, pri čistem strigu je polmer τ.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#kviz5-polovica
besedilo: »Polovica velja za strig v palici pod nategom. Pri čistem strigu je polmer kroga kar $\tau_{xy}$.« -/
theorem kviz5_polovica (s t : ℝ) (hs : 0 < s) (ht : 0 < t) : Smax s 0 0 (s / 2) ∧ pol 0 0 t = t ∧ IsGreatest (range (sig 0 0 35)) 35 ∧ (35 / 2 : ℝ) = 17.5 ∧ (17.5 : ℝ) ≠ 35 :=
  ⟨smax_iff.2 (pol_eq (by positivity) (by ring)).symm, (krog_cisti t ht).2.1, (krog_cisti 35 (by norm_num)).2.2.1.1, by norm_num, by norm_num⟩
example := kviz5_polovica 100 35 (by norm_num) (by norm_num)
/-- Kviz 5: na prečnem prerezu ni natega, glavna smer v (−90°, 90°] je 45°.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#kviz5-prerez
besedilo: »Na prečnem prerezu deluje strig, ne nateg. Glavna smer je zavrtena za $45^\circ$.« -/
theorem kviz5_prerez : sig 0 0 35 0 = 0 ∧ tau 0 0 35 0 = 35 ∧ {f ∈ Ioc (-(π / 2)) (π / 2) | sig 0 0 35 f = 35} = {st 45} := by
  refine ⟨by rw [(cisti _ _).1]; simp, by rw [(cisti _ _).2]; simp, ?_⟩
  have m : st 45 ∈ Ioc (-(π / 2)) (π / 2) := by have := k45; have := pi_pos; constructor <;> linarith
  ext f
  exact ⟨fun h => (povzetek_cisti 35 f (by norm_num) h.1).2.1 h.2, fun h => by rw [mem_singleton_iff.1 h]; exact ⟨m, (povzetek_cisti 35 _ (by norm_num) m).2.2 rfl⟩⟩
/-- Kviz 5, odgovor: σ₁ = 35 pod 45°; tan 2φ gre tja čez vse meje.
trditev: UNI-UMFS-MEH2/ravninsko-napetostno-stanje#kviz5
besedilo: »Pri čistem strigu je $\sigma_s = 0$ in $R = \tau_{xy}$, torej $\sigma_1 = 35\,\mathrm{MPa}$, $\tan 2\varphi_0 \to \infty$, $\varphi_0 = 45^\circ$« -/
theorem kviz5 : sred 0 0 = 0 ∧ pol 0 0 35 = 35 ∧ IsGreatest (range (sig 0 0 35)) 35 ∧ sig 0 0 35 (st 45) = 35 ∧
    Filter.Tendsto (fun f => tan (2 * f)) (nhdsWithin (st 45) (Iio (st 45))) Filter.atTop := by
  have h := krog_cisti 35 (by norm_num)
  refine ⟨h.1, h.2.1, h.2.2.1.1, h.2.2.2.1, tendsto_tan_pi_div_two.comp (tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩)⟩
  · have : Filter.Tendsto (fun f : ℝ => 2 * f) (nhds (st 45)) (nhds (π / 2)) := by rw [← k45]; exact (continuous_const.mul continuous_id).tendsto _
    exact this.mono_left nhdsWithin_le_nhds
  · filter_upwards [self_mem_nhdsWithin] with f hf
    have := k45; rw [mem_Iio] at hf ⊢; linarith

end Evklid.Lekcije.UNI_UMFS_MEH2.RavninskoNapetostnoStanje
