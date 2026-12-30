/-
vir: content/lessons/UNI-ULFS-NMEHATR/prenosne-funkcije.md
sha256: a80ec8a058e103b99004855eaf8bfee53f757c3c4682a1ec267c9b8f177d17cb
Model: `HL f s F` pomeni, da posplošeni integral ∫₀^∞ e^(−st) f(t) dt v realni točki s konvergira in je enak F (`HC` isto za kompleksni f in s).
Prenosna funkcija je razmerje slik Y/U pri ničelnih začetnih pogojih. `Odziv1 a b k u y` pomeni a y' + b y = k u, y(0) = 0, `Odziv2 a b c k u y`
pa a y'' + b y' + c y = k u, y(0) = y'(0) = 0, oboje za t ≥ 0 (v 0 desni odvod); odzivi so dokazani kot edine rešitve, zato Lerchovega izreka ne rabimo.
Poli so ničle imenovalca med kompleksnimi števili, `Omejena` pomeni omejeno na t ≥ 0. Znak R v lekciji (želena vrednost) je tu R ali r.
Enote so izpuščene; približki imajo mejo polovice zadnjega mesta.
Ni v Leanu: risbe in interaktivna skica; izrek o končni vrednosti je dokazan za Y v obliki razcepa na parcialne ulomke (da tak razcep obstaja, je
standardna algebra, ki je lekcija ne dokazuje); izrek o BIBO stabilnosti: smer ⇐ za poljubne stopnje polov, smer ⇒ s protiprimeri lekcije pri enojnem
polu, ne pa za splošen G z več poli hkrati; ocena umiritvenega časa 4/σ z ovojnico; analogije, uporaba v stroki, meje modela, vprašanja in
ponujeni odgovori kviza.
-/
module

public import Mathlib

@[expose] public section

namespace Evklid.Lekcije.UNI_ULFS_NMEHATR.PrenosneFunkcije

open Real Filter Topology Set MeasureTheory Polynomial
open scoped Nat

/-- Laplaceova slika funkcije f v realni točki s je F: posplošeni integral konvergira k F. -/
def HL (f : ℝ → ℝ) (s F : ℝ) : Prop := (∀ R : ℝ, 0 ≤ R → IntervalIntegrable (fun t => exp (-(s * t)) * f t) volume 0 R) ∧ Tendsto (fun R : ℝ => ∫ t in (0 : ℝ)..R, exp (-(s * t)) * f t) atTop (𝓝 F)

/-- Odziv sistema a y' + b y = k u iz ničelnega začetnega stanja (za t ≥ 0). -/
def Odziv1 (a b k : ℝ) (u y : ℝ → ℝ) : Prop := y 0 = 0 ∧ ∀ t ≥ 0, ∃ v, HasDerivWithinAt y v (Ici 0) t ∧ a * v + b * y t = k * u t

/-- Odziv sistema a y'' + b y' + c y = k u iz ničelnega začetnega stanja (za t ≥ 0). -/
def Odziv2 (a b c k : ℝ) (u y : ℝ → ℝ) : Prop := y 0 = 0 ∧ ∃ v : ℝ → ℝ, v 0 = 0 ∧ ∀ t ≥ 0, HasDerivWithinAt y (v t) (Ici 0) t ∧ ∃ w, HasDerivWithinAt v w (Ici 0) t ∧ a * w + b * v t + c * y t = k * u t

/-- Funkcija je omejena na t ≥ 0. -/
def Omejena {E : Type*} [Norm E] (f : ℝ → E) : Prop := ∃ M : ℝ, ∀ t ≥ 0, ‖f t‖ ≤ M

/-! ## Pomožni izreki -/
/-- pomozno -/ theorem ofI {f : ℝ → ℝ} {s F : ℝ} (h : IntegrableOn (fun t => exp (-(s * t)) * f t) (Ioi 0)) (e : ∫ t in Ioi (0 : ℝ), exp (-(s * t)) * f t = F) : HL f s F :=
  ⟨fun _ hR => (intervalIntegrable_iff_integrableOn_Ioc_of_le hR).mpr (h.mono_set Ioc_subset_Ioi_self), e ▸ intervalIntegral_tendsto_integral_Ioi 0 h tendsto_id⟩
/-- pomozno -/ theorem cg {f g : ℝ → ℝ} {s F G : ℝ} (h : HL f s F) (e : ∀ t, g t = f t) (e2 : G = F) : HL g s G := by rw [e2, show g = f from funext e]; exact h
/-- pomozno -/ theorem lin {f g : ℝ → ℝ} {s F G : ℝ} (h : HL f s F) (k : HL g s G) (a b : ℝ) : HL (fun t => a * f t + b * g t) s (a * F + b * G) := by
  (have e : (fun t => exp (-(s * t)) * (a * f t + b * g t)) = fun t => a * (exp (-(s * t)) * f t) + b * (exp (-(s * t)) * g t) := by funext t; ring); unfold HL
  (rw [e]; refine ⟨fun R hR => ((h.1 R hR).const_mul a).add ((k.1 R hR).const_mul b), ((h.2.const_mul a).add (k.2.const_mul b)).congr' ?_⟩); filter_upwards [eventually_ge_atTop 0] with R hR
  rw [intervalIntegral.integral_add ((h.1 R hR).const_mul a) ((k.1 R hR).const_mul b), intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul]
/-- pomozno -/ theorem pw (n : ℕ) {a s : ℝ} (h : a < s) : HL (fun t => t ^ n * exp (a * t)) s (n ! / (s - a) ^ (n + 1)) := by
  ((have p : 0 < s - a := by linarith); have k := Real.integral_rpow_mul_exp_neg_mul_Ioi (a := (n : ℝ) + 1) (r := s - a) (by positivity) p); have e : ∫ t in Ioi (0 : ℝ), exp (-(s * t)) * (t ^ n * exp (a * t)) = n ! / (s - a) ^ (n + 1) := by
    (rw [Real.Gamma_nat_eq_factorial, add_sub_cancel_right, show (n : ℝ) + 1 = ((n + 1 : ℕ) : ℝ) by push_cast; ring, Real.rpow_natCast, one_div_pow, one_div_mul_eq_div] at k); rw [← k]
    (refine setIntegral_congr_fun measurableSet_Ioi fun t _ => ?_); rw [Real.rpow_natCast, mul_left_comm, ← Real.exp_add]; congr 2; ring
  refine ofI ?_ e; by_contra h0; rw [integral_undef h0] at e; exact absurd e (ne_of_lt (by positivity))
/-- pomozno -/ theorem ex {a s : ℝ} (h : a < s) : HL (fun t => exp (a * t)) s (1 / (s - a)) := cg (pw 0 h) (fun t => by simp) (by simp)
/-- pomozno -/ theorem en {s : ℝ} (h : 0 < s) : HL (fun _ => 1) s (1 / s) := cg (ex h) (fun t => by simp) (by simp)
/-- pomozno -/ theorem ko {s : ℝ} (h : 0 < s) (c : ℝ) : HL (fun _ => c) s (c / s) := cg (lin (en h) (en h) c 0) (fun _ => by ring) (by ring)
/-- pomozno -/ theorem cs {a s : ℝ} (w : ℝ) (h : a < s) : HL (fun t => exp (a * t) * cos (w * t)) s ((s - a) / ((s - a) ^ 2 + w ^ 2)) ∧ HL (fun t => exp (a * t) * sin (w * t)) s (w / ((s - a) ^ 2 + w ^ 2)) := by
  ((have p : 0 < s - a := by linarith); obtain ⟨c, hc⟩ : ∃ c : ℂ, c = ⟨-(s - a), w⟩ := ⟨_, rfl⟩); (have cr : c.re = -(s - a) := by rw [hc]); have ci : c.im = w := by rw [hc]
  ((have hr : c.re < 0 := by rw [cr]; linarith); have hi := integrableOn_exp_mul_complex_Ioi hr 0); have hv := integral_exp_mul_complex_Ioi hr 0; have e1 : ∀ t : ℝ, RCLike.re (Complex.exp (c * t)) = exp (-(s * t)) * (exp (a * t) * cos (w * t)) := fun t => by
    rw [← mul_assoc, ← Real.exp_add]; simp only [RCLike.re_eq_complex_re, Complex.exp_re, Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, cr, ci]; congr 2 <;> ring
  have e2 : ∀ t : ℝ, RCLike.im (Complex.exp (c * t)) = exp (-(s * t)) * (exp (a * t) * sin (w * t)) := fun t => by rw [← mul_assoc, ← Real.exp_add]; simp only [RCLike.im_eq_complex_im, Complex.exp_im, Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, cr, ci]; congr 2 <;> ring
  (have q : (s - a) ^ 2 + w ^ 2 ≠ 0 := by positivity); have r1 := integral_re hi
  have r2 := integral_im hi; rw [hv] at r1 r2; have i1 := hi.re; have i2 := hi.im; simp only [e1] at r1 i1; simp only [e2] at r2 i2; refine ⟨ofI i1 (r1.trans ?_), ofI i2 (r2.trans ?_)⟩
  · simp [Complex.div_re, Complex.normSq_apply, cr, ci]; field_simp; rw [show (a - s) ^ 2 = (s - a) ^ 2 by ring, div_self q]
  · simp [Complex.div_im, Complex.normSq_apply, cr, ci]; field_simp; rw [show (a - s) ^ 2 = (s - a) ^ 2 by ring, mul_div_assoc, div_self q, mul_one]
/-- pomozno -/ theorem de (a x : ℝ) : HasDerivAt (fun t => exp (a * t)) (a * exp (a * x)) x := by simpa [mul_comm] using ((hasDerivAt_id x).const_mul a).exp
/-- pomozno -/ theorem dc (w x : ℝ) : HasDerivAt (fun t => cos (w * t)) (-(w * sin (w * x))) x := by simpa [mul_comm] using ((hasDerivAt_id x).const_mul w).cos
/-- pomozno -/ theorem di (w x : ℝ) : HasDerivAt (fun t => sin (w * t)) (w * cos (w * x)) x := by simpa [mul_comm] using ((hasDerivAt_id x).const_mul w).sin
/-- pomozno -/ theorem ex0 {p : ℝ} (hp : p < 0) : Tendsto (fun t => exp (p * t)) atTop (𝓝 0) := tendsto_exp_atBot.comp (tendsto_id.const_mul_atTop_of_neg hp)
/-- pomozno -/ theorem exoo {p : ℝ} (hp : 0 < p) : Tendsto (fun t => exp (p * t)) atTop atTop := tendsto_exp_atTop.comp (tendsto_id.const_mul_atTop hp)
/-- pomozno -/ theorem at0 {f : ℝ → ℝ} {v t : ℝ} (h : HasDerivWithinAt f v (Ici 0) t) (ht : 0 < t) : HasDerivAt f v t := h.hasDerivAt (Ici_mem_nhds ht)
/-- pomozno -/ theorem nic1 {z : ℝ → ℝ} {q : ℝ} (h0 : z 0 = 0) (h : ∀ t ≥ 0, HasDerivWithinAt z (q * z t) (Ici 0) t) {t : ℝ} (ht : 0 ≤ t) : z t = 0 := by
  have hg : ∀ x ≥ 0, HasDerivWithinAt (fun x => exp (-q * x) * z x) 0 (Ici 0) x := fun x hx => by refine ((de (-q) x).hasDerivWithinAt.mul (h x hx)).congr_deriv ?_; ring
  (have k := constant_of_has_deriv_right_zero (a := 0) (b := t) (fun x hx => ((hg x hx.1).continuousWithinAt).mono Icc_subset_Ici_self) (fun x hx => (hg x hx.1).mono (Ici_subset_Ici.mpr hx.1)) t ⟨ht, le_rfl⟩); simpa [h0, (exp_pos _).ne'] using k
/-- pomozno -/ theorem nic2 {z v : ℝ → ℝ} {b c : ℝ} (hb : 0 ≤ b) (hc : 0 < c) (h0 : z 0 = 0) (h0' : v 0 = 0) (h : ∀ t ≥ 0, HasDerivWithinAt z (v t) (Ici 0) t) (h' : ∀ t ≥ 0, HasDerivWithinAt v (-b * v t - c * z t) (Ici 0) t) {t : ℝ} (ht : 0 ≤ t) : z t = 0 := by
  (have hg : ∀ x ≥ 0, HasDerivWithinAt (fun x => v x ^ 2 + c * z x ^ 2) (-2 * b * v x ^ 2) (Ici 0) x := fun x hx => by refine (((h' x hx).fun_pow 2).add (((h x hx).fun_pow 2).const_mul c)).congr_deriv ?_; push_cast; ring); have k : AntitoneOn (fun x => v x ^ 2 + c * z x ^ 2) (Ici 0) := by
    (refine antitoneOn_of_hasDerivWithinAt_nonpos (convex_Ici 0) (fun x hx => (hg x hx).continuousWithinAt) (fun x hx => (hg x (interior_subset hx)).mono interior_subset) fun x _ => ?_); nlinarith [mul_nonneg hb (sq_nonneg (v x))]
  (have := k (mem_Ici.mpr le_rfl) (mem_Ici.mpr ht) ht; simp only [h0, h0'] at this; have h3 : z t ^ 2 = 0 := by nlinarith [sq_nonneg (v t), mul_nonneg hc.le (sq_nonneg (z t)), sq_nonneg (z t)]); exact pow_eq_zero_iff (two_ne_zero) |>.mp h3
/-- pomozno -/ theorem eno1 {a b k : ℝ} {u y z : ℝ → ℝ} (ha : a ≠ 0) (hz : Odziv1 a b k u z) : Odziv1 a b k u y ↔ ∀ t ≥ 0, y t = z t := by
  constructor
  · (intro hy t ht; have := nic1 (z := fun t => y t - z t) (q := -(b / a)) (by simp [hy.1, hz.1]) (fun t ht => by obtain ⟨v, hv, e⟩ := hy.2 t ht; obtain ⟨w, hw, f⟩ := hz.2 t ht; refine (hv.sub hw).congr_deriv ?_; field_simp; linarith) ht); linarith
  · (intro h; refine ⟨by rw [h 0 le_rfl, hz.1], fun t ht => ?_⟩); obtain ⟨w, hw, f⟩ := hz.2 t ht
    exact ⟨w, hw.congr (fun x hx => h x hx) (h t ht), by rw [h t ht, f]⟩
/-- pomozno -/ theorem eno2 {a b c k : ℝ} {u y z : ℝ → ℝ} (ha : 0 < a) (hb : 0 ≤ b) (hc : 0 < c) (hz : Odziv2 a b c k u z) : Odziv2 a b c k u y ↔ ∀ t ≥ 0, y t = z t := by
  constructor
  · rintro ⟨y0, v, v0, hy⟩ t ht; obtain ⟨z0, w, w0, hz⟩ := hz; have := nic2 (z := fun t => y t - z t) (v := fun t => v t - w t) (b := b / a) (c := c / a) (by positivity) (by positivity) (by simp [y0, z0]) (by simp [v0, w0]) (fun t ht => (hy t ht).1.sub (hz t ht).1) (fun t ht => by
      obtain ⟨p, hp, e⟩ := (hy t ht).2; obtain ⟨q, hq, f⟩ := (hz t ht).2; refine (hp.sub hq).congr_deriv ?_; field_simp; linarith) ht
    linarith
  · (intro h; obtain ⟨z0, w, w0, hz⟩ := hz; refine ⟨by rw [h 0 le_rfl, z0], w, w0, fun t ht => ?_⟩); obtain ⟨h1, q, hq, f⟩ := hz t ht
    exact ⟨h1.congr (fun x hx => h x hx) (h t ht), q, hq, by rw [h t ht, f]⟩
/-- pomozno -/ theorem st1 {a b : ℝ} (k u₀ : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) : Odziv1 a b k (fun _ => u₀) (fun t => k * u₀ / b * (1 - exp (-(b / a) * t))) := by (refine ⟨by simp, fun t _ => ⟨_, (((de (-(b / a)) t).const_sub 1).const_mul (k * u₀ / b)).hasDerivWithinAt, ?_⟩⟩); field_simp; ring
/-- pomozno -/ theorem st2 {σ ω : ℝ} (k u₀ : ℝ) (h : ω ≠ 0) : (∀ t, HasDerivAt (fun t => k * u₀ / (σ ^ 2 + ω ^ 2) * (1 - exp (-σ * t) * (cos (ω * t) + σ / ω * sin (ω * t)))) (k * u₀ / ω * (exp (-σ * t) * sin (ω * t))) t) ∧
    Odziv2 1 (2 * σ) (σ ^ 2 + ω ^ 2) k (fun _ => u₀) (fun t => k * u₀ / (σ ^ 2 + ω ^ 2) * (1 - exp (-σ * t) * (cos (ω * t) + σ / ω * sin (ω * t)))) := by
  (have q : σ ^ 2 + ω ^ 2 ≠ 0 := by positivity); have d : ∀ t, HasDerivAt (fun t => k * u₀ / (σ ^ 2 + ω ^ 2) * (1 - exp (-σ * t) * (cos (ω * t) + σ / ω * sin (ω * t)))) (k * u₀ / ω * (exp (-σ * t) * sin (ω * t))) t := fun t => by
    refine ((((de (-σ) t).mul ((dc ω t).add ((di ω t).const_mul (σ / ω)))).const_sub 1).const_mul (k * u₀ / (σ ^ 2 + ω ^ 2))).congr_deriv ?_; simp only [Pi.add_apply]; field_simp; ring
  (refine ⟨d, by simp, fun t => k * u₀ / ω * (exp (-σ * t) * sin (ω * t)), by simp, fun t _ => ⟨(d t).hasDerivWithinAt, _, (((de (-σ) t).mul (di ω t)).const_mul (k * u₀ / ω)).hasDerivWithinAt, ?_⟩⟩); field_simp; ring

/-! ## Prvi red: enačba, Laplaceova transformacija, prenosna funkcija -/
/-- Enačba hitrosti motorja: pri vsakem zveznem vhodu u ima iz mirovanja natanko eno rešitev, y(t) = (K/T) ∫₀ᵗ e^(−(t−τ)/T) u(τ) dτ.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#enacba-motorja
besedilo: »$$T y'(t) + y(t) = K u(t)$$« -/
theorem enacba_motorja (T K : ℝ) (hT : 0 < T) (u y : ℝ → ℝ) (hu : Continuous u) : Odziv1 T 1 K u y ↔ ∀ t ≥ 0, y t = exp (-(1 / T) * t) * ∫ τ in (0 : ℝ)..t, K / T * (exp (1 / T * τ) * u τ) := by
  refine eno1 hT.ne' ⟨by simp, fun t _ => ⟨_, ((de (-(1 / T)) t).mul (intervalIntegral.integral_hasDerivAt_right (Continuous.intervalIntegrable (by fun_prop) _ _) (Continuous.stronglyMeasurableAtFilter (by fun_prop) _ _) (Continuous.continuousAt (by fun_prop)))).hasDerivWithinAt, ?_⟩⟩
  ((have e : exp (-(1 / T) * t) * exp (1 / T * t) = 1 := by rw [← Real.exp_add]; simp); field_simp at e ⊢); linear_combination K * u t * e
example := enacba_motorja 0.4 20 (by norm_num) (fun t => sin t) (fun _ => 0) continuous_sin
/-- Ko je y' = 0, je enačba natanko y = K u; ob stalnem vhodu u₀ gre hitrost proti K u₀.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#ustaljeno-stanje
besedilo: »Ko se hitrost ustali, je $y' = 0$ in ostane natanko stari statični opis $y = Ku$« -/
theorem ustaljeno (T K : ℝ) (hT : 0 < T) : (∀ y u : ℝ, T * 0 + y = K * u ↔ y = K * u) ∧ ∀ (u₀ : ℝ) (y : ℝ → ℝ), Odziv1 T 1 K (fun _ => u₀) y → Tendsto y atTop (𝓝 (K * u₀)) := by
  (refine ⟨fun y u => by rw [mul_zero, zero_add], fun u₀ y h => ?_⟩); have k := ((ex0 (p := -(1 / T)) (by have := one_div_pos.mpr hT; linarith)).const_sub 1).const_mul (K * u₀ / 1)
  rw [sub_zero, mul_one, div_one] at k; refine k.congr' ?_; filter_upwards [eventually_ge_atTop 0] with t ht; rw [(eno1 hT.ne' (st1 K u₀ hT.ne' one_ne_zero)).mp h t ht, div_one]
example := ustaljeno 0.4 20 (by norm_num)
/-- Slika je posplošeni integral: če je e^(−st) f(t) integrabilna na (0, ∞), je F slika f natanko tedaj, ko je enaka temu integralu.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#laplaceova-slika
besedilo: »$$F(s) = \int_0^\infty e^{-st} f(t)\,dt$$« -/
theorem laplace_def (f : ℝ → ℝ) (s F : ℝ) (h : IntegrableOn (fun t => exp (-(s * t)) * f t) (Ioi 0)) : HL f s F ↔ F = ∫ t in Ioi (0 : ℝ), exp (-(s * t)) * f t := ⟨fun k => tendsto_nhds_unique k.2 (ofI h rfl).2, fun e => ofI h e.symm⟩
example := laplace_def (fun _ => 0) 1 0 (by simp)
/-- pomozno -/ theorem odI {f f' : ℝ → ℝ} (s : ℝ) (hd : ∀ t ≥ 0, HasDerivWithinAt f (f' t) (Ici 0) t) (hc : ContinuousOn f' (Ici 0)) {R : ℝ} (hR : 0 ≤ R) : IntervalIntegrable (fun t => exp (-(s * t)) * f' t) volume 0 R ∧ IntervalIntegrable (fun t => exp (-(s * t)) * f t) volume 0 R ∧
    ∫ t in (0 : ℝ)..R, exp (-(s * t)) * f' t = exp (-(s * R)) * f R - f 0 + s * ∫ t in (0 : ℝ)..R, exp (-(s * t)) * f t := by
  (have hs : uIcc 0 R ⊆ Ici 0 := by rw [uIcc_of_le hR]; exact Icc_subset_Ici_self); have hf : ContinuousOn f (Ici 0) := fun t ht => (hd t ht).continuousWithinAt
  have i1 : IntervalIntegrable (fun t => exp (-(s * t)) * f' t) volume 0 R := ((Continuous.continuousOn (by fun_prop)).mul (hc.mono hs)).intervalIntegrable
  (have i2 : IntervalIntegrable (fun t => exp (-(s * t)) * f t) volume 0 R := ((Continuous.continuousOn (by fun_prop)).mul (hf.mono hs)).intervalIntegrable); refine ⟨i1, i2, ?_⟩
  have k := intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le hR (f := fun t => exp (-(s * t)) * f t) (f' := fun t => exp (-(s * t)) * f' t - s * (exp (-(s * t)) * f t)) ((Continuous.continuousOn (by fun_prop)).mul (hf.mono Icc_subset_Ici_self)) (fun t ht => by
      have := (de (-s) t).mul (at0 (hd t ht.1.le) ht.1); simp only [neg_mul] at this; refine this.congr_deriv ?_; ring) (i1.sub (i2.const_mul s))
  rw [intervalIntegral.integral_sub i1 (i2.const_mul s), intervalIntegral.integral_const_mul] at k; simp only [mul_zero, neg_zero, Real.exp_zero, one_mul] at k; linarith
/-- Integracija po delih: na [0, R] in v limiti R → ∞, ko je zgornja meja e^(−sR) f(R) → 0.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#izpeljava-odvoda
besedilo: »$$\begin{aligned}\int_0^\infty e^{-st} f'(t)\,dt &= \left[e^{-st} f(t)\right]_0^\infty \\ &\quad + s \int_0^\infty e^{-st} f(t)\,dt\end{aligned}$$« -/
theorem po_delih (f f' : ℝ → ℝ) (s F : ℝ) (hd : ∀ t ≥ 0, HasDerivWithinAt f (f' t) (Ici 0) t) (hc : ContinuousOn f' (Ici 0)) (h0 : Tendsto (fun t => exp (-(s * t)) * f t) atTop (𝓝 0))
    (hF : HL f s F) : (∀ R ≥ 0, ∫ t in (0 : ℝ)..R, exp (-(s * t)) * f' t = exp (-(s * R)) * f R - exp (-(s * 0)) * f 0 + s * ∫ t in (0 : ℝ)..R, exp (-(s * t)) * f t) ∧
    Tendsto (fun R => ∫ t in (0 : ℝ)..R, exp (-(s * t)) * f' t) atTop (𝓝 ((0 - f 0) + s * F)) := by
  ((refine ⟨fun R hR => by rw [(odI s hd hc hR).2.2]; simp, ((h0.sub_const (f 0)).add (hF.2.const_mul s)).congr' ?_⟩); filter_upwards [eventually_ge_atTop 0] with R hR); exact (odI s hd hc hR).2.2.symm
/-- pomozno -/ theorem z1 : HL (fun t => exp (-1 * t)) 1 (1 / (1 - -1)) ∧ (∀ t ≥ 0, HasDerivWithinAt (fun t => exp (-1 * t)) (-1 * exp (-1 * t)) (Ici 0) t) ∧ Tendsto (fun t => exp (-(1 * t)) * exp (-1 * t)) atTop (𝓝 0) :=
  ⟨ex (by norm_num), fun t _ => (de (-1) t).hasDerivWithinAt, (ex0 (p := -2) (by norm_num)).congr fun t => by rw [← Real.exp_add]; congr 1; ring⟩
example := po_delih (fun t => exp (-1 * t)) (fun t => -1 * exp (-1 * t)) 1 (1 / (1 - -1)) z1.2.1 (by fun_prop) z1.2.2 z1.1
/-- pomozno -/ theorem odv {f f' : ℝ → ℝ} {s F : ℝ} (hd : ∀ t ≥ 0, HasDerivWithinAt f (f' t) (Ici 0) t) (hc : ContinuousOn f' (Ici 0)) (h0 : Tendsto (fun t => exp (-(s * t)) * f t) atTop (𝓝 0)) (hF : HL f s F) : HL f' s (s * F - f 0) := by
  ((refine ⟨fun R hR => (odI s hd hc hR).1, ?_⟩); have k := (po_delih f f' s F hd hc h0 hF).2); rwa [show 0 - f 0 + s * F = s * F - f 0 by ring] at k
/-- pomozno -/ theorem rast {f : ℝ → ℝ} {a M s : ℝ} (hM : ∀ t ≥ 0, |f t| ≤ M * exp (a * t)) (h : a < s) : Tendsto (fun t => exp (-(s * t)) * f t) atTop (𝓝 0) := by
  (have l := (ex0 (p := a - s) (by linarith)).const_mul M); rw [mul_zero] at l
  refine squeeze_zero_norm' ?_ l; filter_upwards [eventually_ge_atTop 0] with t ht; rw [norm_mul, Real.norm_eq_abs, Real.norm_eq_abs, abs_of_pos (exp_pos _)]; refine (mul_le_mul_of_nonneg_left (hM t ht) (exp_pos _).le).trans_eq ?_; rw [mul_left_comm, ← Real.exp_add]; congr 2; ring
/-- Slika odvoda: če f raste največ eksponentno (|f| ≤ M e^(at)), gre pri s > a vrednost e^(−st) f(t) proti 0 in slika f' je sF(s) − f(0).
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#slika-odvoda
besedilo: »Pri dovolj velikem realnem delu $s$ je vrednost na zgornji meji enaka nič, zato je transformiranka odvoda $sF(s) - f(0)$.« -/
theorem slika_odvoda (f f' : ℝ → ℝ) (a M s F : ℝ) (hd : ∀ t ≥ 0, HasDerivWithinAt f (f' t) (Ici 0) t) (hc : ContinuousOn f' (Ici 0)) (hM : ∀ t ≥ 0, |f t| ≤ M * exp (a * t)) (h : a < s)
    (hF : HL f s F) : Tendsto (fun t => exp (-(s * t)) * f t) atTop (𝓝 0) ∧ HL f' s (s * F - f 0) := ⟨rast hM h, odv hd hc (rast hM h) hF⟩
example := slika_odvoda (fun t => exp (-1 * t)) (fun t => -1 * exp (-1 * t)) (-1) 1 1 (1 / (1 - -1)) z1.2.1 (by fun_prop) (fun t _ => by rw [abs_of_pos (exp_pos _), one_mul]) (by norm_num) z1.1
/-- pomozno -/ theorem prenos_motorja (T K s Y U : ℝ) (u y y' : ℝ → ℝ) (hd : ∀ t ≥ 0, HasDerivWithinAt y (y' t) (Ici 0) t) (hc : ContinuousOn y' (Ici 0)) (h0 : y 0 = 0) (he : ∀ t ≥ 0, T * y' t + y t = K * u t) (hl : Tendsto (fun t => exp (-(s * t)) * y t) atTop (𝓝 0)) (hY : HL y s Y) (hU : HL u s U) :
    T * s * Y + Y = K * U ∧ (T * s + 1 ≠ 0 → Y = K / (T * s + 1) * U) := by
  have a := lin (odv hd hc hl hY) hY T 1; have b := lin hU hU K 0; have e : T * s * Y + Y = K * U := by
    have := tendsto_nhds_unique (a.2.congr' (by
      ((filter_upwards [eventually_ge_atTop 0] with R hR; refine intervalIntegral.integral_congr fun t ht => ?_); rw [uIcc_of_le hR] at ht); rw [one_mul, he t ht.1, zero_mul, add_zero])) b.2
    rw [h0] at this; linarith
  exact ⟨e, fun h => by field_simp; linarith⟩
/-- Slika enačbe motorja T y' + y = K u ob y(0) = 0 (e^(−st) y(t) → 0).
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#slika-enacbe
besedilo: »Dobimo $T s\,Y(s) + Y(s) = K\,U(s)$, torej« -/
theorem slika_enacbe (T K s Y U : ℝ) (u y y' : ℝ → ℝ) (hd : ∀ t ≥ 0, HasDerivWithinAt y (y' t) (Ici 0) t) (hc : ContinuousOn y' (Ici 0)) (h0 : y 0 = 0)
    (he : ∀ t ≥ 0, T * y' t + y t = K * u t) (hl : Tendsto (fun t => exp (-(s * t)) * y t) atTop (𝓝 0)) (hY : HL y s Y) (hU : HL u s U) : T * s * Y + Y = K * U :=
  (prenos_motorja T K s Y U u y y' hd hc h0 he hl hY hU).1
/-- Iz T s Y + Y = K U sledi Y = K/(Ts + 1) · U, ko Ts + 1 ≠ 0.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#prenos-motorja
besedilo: »$$Y(s) = \frac{K}{Ts + 1}\,U(s)$$« -/
theorem prenos_resitev (T K s Y U : ℝ) (h : T * s + 1 ≠ 0) : T * s * Y + Y = K * U ↔ Y = K / (T * s + 1) * U := by rw [div_mul_eq_mul_div, eq_div_iff h]; constructor <;> intro e <;> linarith
example := prenos_resitev 0.4 20 1 1 1 (by norm_num)
/-- pomozno -/ theorem z2 : (∀ t ≥ 0, HasDerivWithinAt (fun t => 1 - exp (-1 * t)) (1 * exp (-1 * t)) (Ici 0) t) ∧ HL (fun t => 1 - exp (-1 * t)) 1 (1 * (1 / 1) + -1 * (1 / (1 - -1))) ∧ Tendsto (fun t => exp (-(1 * t)) * (1 - exp (-1 * t))) atTop (𝓝 0) := by
  (refine ⟨fun t _ => ((de (-1) t).const_sub 1).hasDerivWithinAt.congr_deriv (by ring), cg (lin (en one_pos) z1.1 1 (-1)) (fun t => by ring) rfl, ?_⟩); refine ((ex0 (p := -1) (by norm_num)).sub z1.2.2).congr (fun t => ?_) |>.trans (by simp)
  ring_nf
example := slika_enacbe 1 1 1 (1 * (1 / 1) + -1 * (1 / (1 - -1))) (1 / 1) (fun _ => 1) (fun t => 1 - exp (-1 * t)) (fun t => 1 * exp (-1 * t)) z2.1 (by fun_prop) (by simp) (fun t _ => by ring) z2.2.2 z2.2.1 (en one_pos)
/-- Slika enačbe, zapisana brez deljenja: iz T s Y + Y = K U dobimo prenosno funkcijo G = Y/U = K/(Ts + 1), ki od vhoda ni odvisna.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#prenosna-funkcija
besedilo: »$$G(s) = \frac{Y(s)}{U(s)}$$« -/
theorem prenosna (T K s : ℝ) (h : T * s + 1 ≠ 0) (Y U : ℝ) (hU : U ≠ 0) : T * s * Y + Y = K * U ↔ Y / U = K / (T * s + 1) := by rw [div_eq_div_iff hU h]; constructor <;> intro e <;> linarith
example := prenosna 0.4 20 1 (by norm_num) 1 2 (by norm_num)
/-- pomozno -/ theorem kod {y : ℝ → ℝ} {s Y : ℝ} (hy : ContDiff ℝ (⊤ : ℕ∞) y) (hY : HL y s Y) : ∀ k : ℕ, (∀ i < k, iteratedDeriv i y 0 = 0) → (∀ i < k, Tendsto (fun t => exp (-(s * t)) * iteratedDeriv i y t) atTop (𝓝 0)) → HL (iteratedDeriv k y) s (s ^ k * Y)
  | 0, _, _ => by simpa using hY
  | k + 1, h0, hl => by
    have ih := kod hy hY k (fun i hi => h0 i (by omega)) (fun i hi => hl i (by omega))
    have := odv (f := iteratedDeriv k y) (f' := iteratedDeriv (k + 1) y) (s := s) (F := s ^ k * Y) (fun t _ => by rw [iteratedDeriv_succ]; exact (hy.differentiable_iteratedDeriv k (by exact_mod_cast WithTop.coe_lt_top k) t).hasDerivAt.hasDerivWithinAt) (hy.continuous_iteratedDeriv _ (by simp)).continuousOn (hl k (by omega)) ih
    (rw [h0 k (by omega), sub_zero, ← mul_assoc, ← pow_succ'] at this); exact this
/-- pomozno -/ theorem vsH {f : ℕ → ℝ → ℝ} {F : ℕ → ℝ} {s : ℝ} (n : ℕ) (c : ℕ → ℝ) (h : ∀ i < n, HL (f i) s (F i)) : HL (fun t => ∑ i ∈ Finset.range n, c i * f i t) s (∑ i ∈ Finset.range n, c i * F i) := by
  induction n with
  | zero => simp only [Finset.range_zero, Finset.sum_empty]; exact ⟨fun R _ => by simp, by simp⟩
  | succ n ih => exact cg (lin (ih fun i hi => h i (by omega)) (h n (by omega)) 1 (c n)) (fun t => by rw [Finset.sum_range_succ, one_mul]) (by rw [Finset.sum_range_succ, one_mul])
/-- pomozno -/ theorem splosna (n m : ℕ) (a b : ℕ → ℝ) (y u : ℝ → ℝ) (s Y U : ℝ) (hy : ContDiff ℝ (⊤ : ℕ∞) y) (hu : ContDiff ℝ (⊤ : ℕ∞) u) (hY : HL y s Y) (hU : HL u s U) (hy0 : ∀ i < n, iteratedDeriv i y 0 = 0) (hu0 : ∀ i < m, iteratedDeriv i u 0 = 0) (hyl : ∀ i < n, Tendsto (fun t => exp (-(s * t)) * iteratedDeriv i y t) atTop (𝓝 0)) (hul : ∀ i < m, Tendsto (fun t => exp (-(s * t)) * iteratedDeriv i u t) atTop (𝓝 0)) (he : ∀ t, ∑ i ∈ Finset.range (n + 1), a i * iteratedDeriv i y t = ∑ j ∈ Finset.range (m + 1), b j * iteratedDeriv j u t) :
    (∑ i ∈ Finset.range (n + 1), a i * s ^ i) * Y = (∑ j ∈ Finset.range (m + 1), b j * s ^ j) * U ∧
    (∑ i ∈ Finset.range (n + 1), a i * s ^ i ≠ 0 → U ≠ 0 → Y / U = (∑ j ∈ Finset.range (m + 1), b j * s ^ j) / ∑ i ∈ Finset.range (n + 1), a i * s ^ i) := by
  (have A := vsH (n + 1) a fun i hi => kod hy hY i (fun j hj => hy0 j (by omega)) (fun j hj => hyl j (by omega))); have B := vsH (m + 1) b fun i hi => kod hu hU i (fun j hj => hu0 j (by omega)) (fun j hj => hul j (by omega))
  ((rw [show (fun t => ∑ i ∈ Finset.range (n + 1), a i * iteratedDeriv i y t) = _ from funext he] at A); have e := tendsto_nhds_unique A.2 B.2); simp only [← mul_assoc, ← Finset.sum_mul] at e; exact ⟨e, fun h1 h2 => by rw [div_eq_div_iff h2 h1, mul_comm, e]⟩
/-- Slika enačbe a_n y⁽ⁿ⁾ + … + a₀ y = b_m u⁽ᵐ⁾ + … + b₀ u ob ničelnih začetnih pogojih: (Σ a_i s^i) Y = (Σ b_j s^j) U.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#splosna-enacba
besedilo: »$$\begin{aligned}&a_n y^{(n)} + \dots + a_0 y \\ &\quad = b_m u^{(m)} + \dots + b_0 u\end{aligned}$$« -/
theorem splosna_slika (n m : ℕ) (a b : ℕ → ℝ) (y u : ℝ → ℝ) (s Y U : ℝ) (hy : ContDiff ℝ (⊤ : ℕ∞) y) (hu : ContDiff ℝ (⊤ : ℕ∞) u) (hY : HL y s Y) (hU : HL u s U) (hy0 : ∀ i < n, iteratedDeriv i y 0 = 0) (hu0 : ∀ i < m, iteratedDeriv i u 0 = 0) (hyl : ∀ i < n, Tendsto (fun t => exp (-(s * t)) * iteratedDeriv i y t) atTop (𝓝 0)) (hul : ∀ i < m, Tendsto (fun t => exp (-(s * t)) * iteratedDeriv i u t) atTop (𝓝 0)) (he : ∀ t, ∑ i ∈ Finset.range (n + 1), a i * iteratedDeriv i y t = ∑ j ∈ Finset.range (m + 1), b j * iteratedDeriv j u t) :
    (∑ i ∈ Finset.range (n + 1), a i * s ^ i) * Y = (∑ j ∈ Finset.range (m + 1), b j * s ^ j) * U := (splosna n m a b y u s Y U hy hu hY hU hy0 hu0 hyl hul he).1
example := splosna_slika 0 0 (fun _ => 1) (fun _ => 2) (fun _ => 2) (fun _ => 1) 1 (2 / 1) (1 / 1) contDiff_const contDiff_const (ko one_pos 2) (en one_pos) (by simp) (by simp) (by simp) (by simp) (by simp)
/-- Prenosna funkcija te enačbe je razmerje polinomov, Y/U = (Σ b_j s^j)/(Σ a_i s^i), kadar U in imenovalec v s nista nič.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#splosna-prenosna-funkcija
besedilo: »$$G(s) = \frac{b_m s^m + \dots + b_1 s + b_0}{a_n s^n + \dots + a_1 s + a_0}$$« -/
theorem splosna_prenosna (n m : ℕ) (a b : ℕ → ℝ) (y u : ℝ → ℝ) (s Y U : ℝ) (hy : ContDiff ℝ (⊤ : ℕ∞) y) (hu : ContDiff ℝ (⊤ : ℕ∞) u) (hY : HL y s Y) (hU : HL u s U) (hy0 : ∀ i < n, iteratedDeriv i y 0 = 0) (hu0 : ∀ i < m, iteratedDeriv i u 0 = 0) (hyl : ∀ i < n, Tendsto (fun t => exp (-(s * t)) * iteratedDeriv i y t) atTop (𝓝 0)) (hul : ∀ i < m, Tendsto (fun t => exp (-(s * t)) * iteratedDeriv i u t) atTop (𝓝 0)) (he : ∀ t, ∑ i ∈ Finset.range (n + 1), a i * iteratedDeriv i y t = ∑ j ∈ Finset.range (m + 1), b j * iteratedDeriv j u t)
    (h1 : (∑ i ∈ Finset.range (n + 1), a i * s ^ i) ≠ 0) (h2 : U ≠ 0) : Y / U = (∑ j ∈ Finset.range (m + 1), b j * s ^ j) / (∑ i ∈ Finset.range (n + 1), a i * s ^ i) := (splosna n m a b y u s Y U hy hu hY hU hy0 hu0 hyl hul he).2 h1 h2
example := splosna_prenosna 0 0 (fun _ => 1) (fun _ => 2) (fun _ => 2) (fun _ => 1) 1 (2 / 1) (1 / 1) contDiff_const contDiff_const (ko one_pos 2) (en one_pos) (by simp) (by simp) (by simp) (by simp) (by simp) (by simp) (by simp)
/-- Od vhoda ni odvisna: če se vhod pomnoži s c (npr. podvoji), se pomnoži tudi izhod, razmerje pa ostane enako.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#neodvisna-od-vhoda
besedilo: »Prenosna funkcija je lastnost sistema. Od vhoda ni odvisna, čeprav vhod nastopa v definiciji: če $U$ podvojiš, se podvoji tudi $Y$.« -/
theorem neodvisna (T K : ℝ) (hT : 0 < T) (u y : ℝ → ℝ) (h : Odziv1 T 1 K u y) (c : ℝ) : (∀ z, Odziv1 T 1 K (fun t => c * u t) z ↔ ∀ t ≥ 0, z t = c * y t) ∧ ∀ s Y U : ℝ, c ≠ 0 → HL y s Y → HL u s U → HL (fun t => c * y t) s (c * Y) ∧ HL (fun t => c * u t) s (c * U) ∧ c * Y / (c * U) = Y / U := by
  (refine ⟨fun z => ?_, fun s Y U hc hY hU => ⟨cg (lin hY hY c 0) (fun _ => by ring) (by ring), cg (lin hU hU c 0) (fun _ => by ring) (by ring), mul_div_mul_left _ _ hc⟩⟩); refine eno1 hT.ne' ⟨by simp [h.1], fun t ht => ?_⟩
  obtain ⟨v, hv, e⟩ := h.2 t ht; exact ⟨c * v, hv.const_mul c, by linear_combination c * e⟩
example := neodvisna 1 1 one_pos (fun _ => 1) (fun t => 1 * 1 / 1 * (1 - exp (-(1 / 1) * t))) (st1 1 1 one_ne_zero one_ne_zero) 2
/-- Statično ojačenje motorja G(0) = K; imenovalec Ts + 1 ima (tudi med kompleksnimi števili) natanko eno ničlo.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#staticno-ojacenje
besedilo: »Pri motorju je $G(0) = K$, edini pol pa je« -/
theorem staticno (T K : ℝ) (hT : 0 < T) : K / (T * 0 + 1) = K ∧ ∃! s : ℂ, T * s + 1 = 0 := by (have h : (T : ℂ) ≠ 0 := by exact_mod_cast hT.ne'); exact ⟨by simp, -(1 / T), by dsimp only; field_simp; ring, fun s e => by field_simp; linear_combination e⟩
example := staticno 0.4 20 (by norm_num)
/-- Pol motorja je −1/T.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#pol-motorja
besedilo: »$$p = -\frac{1}{T}$$« -/
theorem pol_motorja (T : ℝ) (hT : 0 < T) (p : ℂ) : T * p + 1 = 0 ↔ p = -(1 / T) := by (have h : (T : ℂ) ≠ 0 := by exact_mod_cast hT.ne'); refine ⟨fun e => by field_simp; linear_combination e, fun e => by rw [e]; field_simp; ring⟩
example := pol_motorja 0.4 (by norm_num)
/-- Stopnica velikosti u₀ ima sliko u₀/s.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#slika-stopnice
besedilo: »Da ločimo njuni vlogi, damo na vhod stopnico velikosti $u_0$, torej $U(s) = u_0/s$« -/
theorem slika_stopnice (u₀ s : ℝ) (h : 0 < s) : HL (fun _ => u₀) s (u₀ / s) := ko h u₀
example := slika_stopnice 6 1 one_pos
/-- Razcep slike odziva na parcialna ulomka.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#parcialna-ulomka
besedilo: »$$\begin{aligned}Y(s) &= \frac{K u_0}{s(Ts + 1)} \\ &= K u_0\left(\frac{1}{s} - \frac{1}{s + 1/T}\right)\end{aligned}$$« -/
theorem parcialna (T K u₀ s : ℝ) (hT : 0 < T) (h : 0 < s) : K / (T * s + 1) * (u₀ / s) = K * u₀ / (s * (T * s + 1)) ∧ K * u₀ / (s * (T * s + 1)) = K * u₀ * (1 / s - 1 / (s + 1 / T)) := by
  (((have : T * s + 1 ≠ 0 := by positivity); have h2 : s + 1 / T ≠ 0 := by positivity); constructor); (field_simp); ((have h3 : s + 1 / T = (T * s + 1) / T := by field_simp); rw [h3]; field_simp; ring)
example := parcialna 0.4 20 6 1 (by norm_num) one_pos
/-- Odziv na stopnico: K u₀ (1 − e^(−t/T)) ima sliko K/(Ts + 1) · u₀/s in je edini odziv enačbe T y' + y = K u₀ iz mirovanja.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#odziv-na-stopnico
besedilo: »$$y(t) = K u_0\left(1 - e^{-t/T}\right)$$« -/
theorem odziv_stopnica (T K u₀ : ℝ) (hT : 0 < T) : (∀ y, Odziv1 T 1 K (fun _ => u₀) y ↔ ∀ t ≥ 0, y t = K * u₀ * (1 - exp (-(t / T)))) ∧ ∀ s > 0, HL (fun t => K * u₀ * (1 - exp (-(t / T)))) s (K / (T * s + 1) * (u₀ / s)) := by
  (have e : ∀ t, -(t / T) = -(1 / T) * t := fun t => by ring); constructor
  · intro y; rw [eno1 hT.ne' (st1 K u₀ hT.ne' one_ne_zero)]; simp only [show ∀ t, -(1 / T) * t = -(t / T) from fun t => (e t).symm, div_one]
  · (intro s hs; have := one_div_pos.mpr hT; refine cg (lin (en hs) (ex (a := -(1 / T)) (s := s) (by linarith)) (K * u₀) (-(K * u₀))) (fun t => by rw [e]; ring) ?_); rw [(parcialna T K u₀ s hT hs).1, (parcialna T K u₀ s hT hs).2]; ring
example := odziv_stopnica 0.4 20 6 (by norm_num)
/-- pomozno -/ theorem lvr (x : ℝ) (hx : |x| < 1) (n : ℕ) : |∑ i ∈ Finset.range n, x ^ (i + 1) / (i + 1) + Real.log (1 - x)| ≤ |x| ^ (n + 1) / (1 - |x|) := Real.abs_log_sub_add_sum_range_le hx n
/-- pomozno -/ theorem ln5 : 1.609437 < Real.log 5 ∧ Real.log 5 < 1.609438 := by
  (have h := lvr (1 / 5) (by norm_num [abs_of_pos]) 12); norm_num [Finset.sum_range_succ, abs_of_pos] at h
  (rw [abs_le] at h; have e : Real.log 5 = 2 * Real.log 2 - Real.log (4 / 5) := by rw [Real.log_div (by norm_num) (by norm_num), show (4 : ℝ) = 2 ^ 2 by norm_num, Real.log_pow]; push_cast; ring); have l1 := Real.log_two_gt_d9
  have l2 := Real.log_two_lt_d9; constructor <;> linarith [h.1, h.2]
/-- pomozno -/ theorem ln20 : 2.99573 < Real.log 20 ∧ Real.log 20 < 2.99574 := by
  (have e : Real.log 20 = 2 * Real.log 2 + Real.log 5 := by rw [show (20 : ℝ) = 2 ^ 2 * 5 by norm_num, Real.log_mul (by norm_num) (by norm_num), Real.log_pow]; norm_num); have l1 := Real.log_two_gt_d9
  have l2 := Real.log_two_lt_d9; constructor <;> linarith [ln5.1, ln5.2]
/-- pomozno -/ theorem ln50 : 3.91202 < Real.log 50 ∧ Real.log 50 < 3.91203 := by
  (have e : Real.log 50 = Real.log 2 + 2 * Real.log 5 := by rw [show (50 : ℝ) = 2 * 5 ^ 2 by norm_num, Real.log_mul (by norm_num) (by norm_num), Real.log_pow]; norm_num); have l1 := Real.log_two_gt_d9
  have l2 := Real.log_two_lt_d9; constructor <;> linarith [ln5.1, ln5.2]
/-- pomozno -/ theorem exR {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1) (k : ℕ) : (∑ i ∈ Finset.range 10, x ^ i / i !) ^ k ≤ exp (k * x) ∧ exp (k * x) ≤ (∑ i ∈ Finset.range 10, x ^ i / i ! + x ^ 10 * 11 / (10 ! * 10)) ^ k := by
  (rw [Real.exp_nat_mul]; have b := Real.exp_bound' h0 h1 (n := 10) (by norm_num)); refine ⟨pow_le_pow_left₀ (Finset.sum_nonneg fun i _ => by positivity) (Real.sum_le_exp_of_nonneg h0 10) k, pow_le_pow_left₀ (exp_pos _).le (b.trans (le_of_eq ?_)) k⟩
  norm_num
/-- pomozno -/ theorem e1 : 0.36787 < exp (-1) ∧ exp (-1) < 0.36788 := ⟨by have := Real.exp_neg_one_gt_d9; linarith, by have := Real.exp_neg_one_lt_d9; linarith⟩
/-- pomozno -/ theorem eN (n : ℕ) : exp (-n) = exp (-1) ^ n := by rw [← Real.exp_nat_mul]; congr 1; ring
/-- pomozno -/ theorem e3 : 0.04978 < exp (-3) ∧ exp (-3) < 0.0498 := by have h := eN 3; push_cast at h; rw [h]; exact ⟨lt_of_lt_of_le (by norm_num) (pow_le_pow_left₀ (by norm_num) e1.1.le 3), lt_of_le_of_lt (pow_le_pow_left₀ (exp_pos _).le e1.2.le 3) (by norm_num)⟩
/-- Pogon A (ojačenje 20, T = 0,4) pri 6 V in pogon B (ojačenje 10, T = 0,1) pri 12 V: oba gresta proti 120 rad/s, B je pri vsakem času t > 0 bližje cilju.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#pogona-a-in-b
besedilo: »Vrnimo se k pogonoma. Meritev pokaže $T_A = 0{,}4\,\mathrm{s}$ in $T_B = 0{,}1\,\mathrm{s}$. Pogon A dobi $6\,\mathrm{V}$, pogon B pa $12\,\mathrm{V}$, da oba končata pri $120\,\mathrm{rad/s}$.« -/
theorem pogona : (20 * 6 : ℝ) = 120 ∧ (10 * 12 : ℝ) = 120 ∧ Tendsto (fun t => 20 * 6 * (1 - exp (-(t / 0.4)))) atTop (𝓝 120) ∧ Tendsto (fun t => 10 * 12 * (1 - exp (-(t / 0.1)))) atTop (𝓝 120) ∧ ∀ t > 0, (20 * 6 * (1 - exp (-(t / 0.4))) : ℝ) < 10 * 12 * (1 - exp (-(t / 0.1))) := by
  have a : ∀ T : ℝ, 0 < T → Tendsto (fun t => 120 * (1 - exp (-(t / T)))) atTop (𝓝 120) := fun T hT => by
    ((have := ((ex0 (p := -(1 / T)) (by have := one_div_pos.mpr hT; linarith)).const_sub 1).const_mul 120); rw [sub_zero, mul_one] at this); exact this.congr fun t => by congr 3; ring
  (refine ⟨by norm_num, by norm_num, (a 0.4 (by norm_num)).congr fun t => by ring, (a 0.1 (by norm_num)).congr fun t => by ring, fun t ht => ?_⟩); have := exp_lt_exp.mpr (show -(t / 0.1) < -(t / 0.4) by rw [neg_lt_neg_iff, div_lt_div_iff₀ (by norm_num) (by norm_num)]; linarith)
  linarith
example := pogona.2.2.2.2 1 one_pos
/-- Podvojena napetost: 95 % nove končne vrednosti doseže ob istem času T ln 20 (za T = 0,4 blizu 3T = 1,2 s), ker se podvoji cela krivulja; pri 3T je delež približno 95,0 %.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#podvojena-napetost
besedilo: »Nič, ostane približno $3T = 1{,}2\,\mathrm{s}$. Sistem je linearen: podvoji se cela krivulja, tudi njena končna vrednost.« -/
theorem podvojena : (3 * 0.4 : ℝ) = 1.2 ∧ (∀ T K u₀ t : ℝ, K * (2 * u₀) * (1 - exp (-(t / T))) = 2 * (K * u₀ * (1 - exp (-(t / T))))) ∧ (∀ T K u₀ t : ℝ, 0 < T → 0 < K → 0 < u₀ → (K * u₀ * (1 - exp (-(t / T))) = 0.95 * (K * u₀) ↔ t = T * Real.log 20)) ∧
    |1 - exp (-3) - 0.95| < 0.0005 ∧ |0.4 * Real.log 20 - 1.2| < 0.05 := by
  have l5 := ln5; have l2 := Real.log_two_gt_d9; have l2' := Real.log_two_lt_d9; have e : Real.log 20 = 2 * Real.log 2 + Real.log 5 := by rw [show (20 : ℝ) = 2 ^ 2 * 5 by norm_num, Real.log_mul (by norm_num) (by norm_num), Real.log_pow]; norm_num
  refine ⟨by norm_num, fun T K u₀ t => by ring, fun T K u₀ t hT hK hu => ?_, ?_, ?_⟩
  · (have : 0 < K * u₀ := by positivity); rw [show (K * u₀ * (1 - exp (-(t / T))) = 0.95 * (K * u₀) ↔ exp (-(t / T)) = 1 / 20) from ⟨fun h => by
      have := mul_left_cancel₀ this.ne' (h.trans (mul_comm _ _)); linarith, fun h => by rw [h]; ring⟩, show (1 / 20 : ℝ) = exp (-Real.log 20) by rw [Real.exp_neg, Real.exp_log (by norm_num)]; norm_num, Real.exp_eq_exp, neg_inj, div_eq_iff hT.ne', mul_comm]
  (have := e3; rw [abs_lt]; constructor <;> linarith [this.1, this.2]); (rw [e, abs_lt]; constructor <;> linarith)
example := podvojena.2.2.1 0.4 20 6 1 (by norm_num) (by norm_num) (by norm_num)

/-! ## Izrek o končni vrednosti -/
/-- Laplaceova slika kompleksne funkcije v kompleksni točki. -/
def HC (f : ℝ → ℂ) (s F : ℂ) : Prop := (∀ R : ℝ, 0 ≤ R → IntervalIntegrable (fun t : ℝ => Complex.exp (-(s * t)) * f t) volume 0 R) ∧ Tendsto (fun R : ℝ => ∫ t in (0 : ℝ)..R, Complex.exp (-(s * t)) * f t) atTop (𝓝 F)
/-- pomozno -/ theorem pe0 (k : ℕ) {p : ℂ} (hp : p.re < 0) : Tendsto (fun t : ℝ => (t : ℂ) ^ k * Complex.exp (p * t)) atTop (𝓝 0) := by
  (rw [tendsto_zero_iff_norm_tendsto_zero]; have := tendsto_pow_mul_exp_neg_atTop_nhds_zero k |>.comp (tendsto_id.const_mul_atTop (show 0 < -p.re by linarith)) |>.const_mul ((1 / -p.re) ^ k)); rw [mul_zero] at this
  refine this.congr' ?_; filter_upwards [eventually_ge_atTop 0] with t ht; have hq : -p.re ≠ 0 := by linarith
  simp only [Function.comp, id, norm_mul, norm_pow, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg ht, Complex.norm_exp, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, mul_zero, sub_zero]; rw [← mul_assoc, ← mul_pow, ← mul_assoc, one_div_mul_cancel hq, one_mul]; congr 2; ring
/-- pomozno -/ theorem ipw (n : ℕ) {r : ℝ} (hr : 0 < r) : IntegrableOn (fun t : ℝ => t ^ n * exp (-(r * t))) (Ioi 0) := by
  (have k := Real.integral_rpow_mul_exp_neg_mul_Ioi (a := (n : ℝ) + 1) (r := r) (by positivity) hr); rw [Real.Gamma_nat_eq_factorial, add_sub_cancel_right] at k
  simp only [Real.rpow_natCast] at k; by_contra h0; rw [integral_undef h0] at k; exact absurd k (ne_of_lt (by positivity))
/-- pomozno -/ theorem icw (n : ℕ) {q : ℂ} (hq : 0 < q.re) : IntegrableOn (fun t : ℝ => (t : ℂ) ^ n * Complex.exp (-q * t)) (Ioi 0) := by
  (refine (ipw n hq).mono' (Continuous.aestronglyMeasurable (by fun_prop)) ?_); filter_upwards [ae_restrict_mem measurableSet_Ioi] with t ht
  (have ht' : (0 : ℝ) ≤ t := le_of_lt ht); simp only [norm_mul, norm_pow, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg ht', Complex.norm_exp, Complex.mul_re, Complex.neg_re, Complex.ofReal_re, Complex.ofReal_im, mul_zero, sub_zero, neg_mul, le_refl]
/-- pomozno -/ theorem vcw {q : ℂ} (hq : 0 < q.re) (n : ℕ) : ∫ t in Ioi (0 : ℝ), (t : ℂ) ^ n * Complex.exp (-q * t) = n ! / q ^ (n + 1) := by
  (have q0 : q ≠ 0 := fun e => by rw [e] at hq; exact lt_irrefl _ hq); have ne : (-q).re < 0 := by rw [Complex.neg_re]; linarith
  induction n with
  | zero => simpa [neg_div_neg_eq] using integral_exp_mul_complex_Ioi ne 0
  | succ n ih =>
    have d : ∀ x ∈ Ioi (0 : ℝ), HasDerivAt (fun t : ℝ => (t : ℂ) ^ (n + 1) * Complex.exp (-q * t)) ((n + 1) * ((x : ℂ) ^ n * Complex.exp (-q * x)) - q * ((x : ℂ) ^ (n + 1) * Complex.exp (-q * x))) x := fun x _ => by
      have h1 := (hasDerivAt_id (x : ℂ)).fun_pow (n + 1) |>.fun_mul (((hasDerivAt_id (x : ℂ)).const_mul (-q)).cexp) |>.comp_ofReal; refine h1.congr_deriv ?_; simp only [id, Nat.add_sub_cancel]; push_cast; ring
    have k := integral_Ioi_of_hasDerivAt_of_tendsto (Continuous.continuousWithinAt (by fun_prop)) d (((icw n hq).const_mul _).sub ((icw (n + 1) hq).const_mul _)) (pe0 (n + 1) ne)
    rw [integral_sub ((icw n hq).const_mul _) ((icw (n + 1) hq).const_mul _), integral_const_mul, integral_const_mul, ih] at k; simp only [Complex.ofReal_zero, ne_eq, Nat.add_eq_zero_iff, one_ne_zero, and_false, not_false_eq_true, zero_pow, zero_mul, sub_zero] at k
    generalize ∫ t in Ioi (0 : ℝ), (t : ℂ) ^ (n + 1) * Complex.exp (-q * t) = J at k ⊢
    rw [eq_div_iff (pow_ne_zero _ q0), Nat.factorial_succ]; field_simp at k; push_cast; linear_combination -k
/-- pomozno -/ theorem hpw (n : ℕ) {p s : ℂ} (h : p.re < s.re) : HC (fun t => (t : ℂ) ^ n * Complex.exp (p * t)) s (n ! / (s - p) ^ (n + 1)) := by
  (have q : 0 < (s - p).re := by rw [Complex.sub_re]; linarith); have e : (fun t : ℝ => Complex.exp (-(s * t)) * ((t : ℂ) ^ n * Complex.exp (p * t))) = fun t : ℝ => (t : ℂ) ^ n * Complex.exp (-(s - p) * t) := by funext t; rw [mul_left_comm, ← Complex.exp_add]; congr 2; ring
  unfold HC; rw [e, ← vcw q n]; exact ⟨fun _ hR => (intervalIntegrable_iff_integrableOn_Ioc_of_le hR).mpr ((icw n q).mono_set Ioc_subset_Ioi_self), intervalIntegral_tendsto_integral_Ioi 0 (icw n q) tendsto_id⟩
/-- pomozno -/ theorem hlin {f g : ℝ → ℂ} {s F G : ℂ} (h : HC f s F) (k : HC g s G) (a b : ℂ) : HC (fun t => a * f t + b * g t) s (a * F + b * G) := by
  (have e : (fun t : ℝ => Complex.exp (-(s * t)) * (a * f t + b * g t)) = fun t : ℝ => a * (Complex.exp (-(s * t)) * f t) + b * (Complex.exp (-(s * t)) * g t) := by funext t; ring); unfold HC
  (rw [e]; refine ⟨fun R hR => ((h.1 R hR).const_mul a).add ((k.1 R hR).const_mul b), ((h.2.const_mul a).add (k.2.const_mul b)).congr' ?_⟩); filter_upwards [eventually_ge_atTop 0] with R hR
  rw [intervalIntegral.integral_add ((h.1 R hR).const_mul a) ((k.1 R hR).const_mul b), intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul]
/-- pomozno -/ theorem hsum {n : ℕ} (A p : Fin n → ℂ) (k : Fin n → ℕ) {s : ℂ} (h : ∀ i, (p i).re < s.re) (S : Finset (Fin n)) : HC (fun t => ∑ i ∈ S, A i * ((t : ℂ) ^ k i * Complex.exp (p i * t))) s (∑ i ∈ S, A i * ((k i) ! / (s - p i) ^ (k i + 1))) := by
  classical
  induction S using Finset.induction_on with
  | empty => simp only [Finset.sum_empty]; exact ⟨fun R _ => by simp, by simp⟩
  | insert a S ha ih => have := hlin (hpw (k a) (h a)) ih (A a) 1; simp only [one_mul] at this; simp only [Finset.sum_insert ha]; exact this
/-- Izrek o končni vrednosti za Y(s) = L/s + Σ A_i k_i!/(s − p_i)^(k_i+1), kar je razcep na parcialne ulomke, ko ima sY(s) same pole p_i z negativnim realnim delom: Y je slika funkcije L + Σ A_i t^(k_i) e^(p_i t), ta ima limito, in limita je enaka limiti sY(s) pri s → 0.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#koncna-vrednost
besedilo: »$$\lim_{t \to \infty} y(t) = \lim_{s \to 0} s\,Y(s)$$« -/
theorem koncna_vrednost {n : ℕ} (L : ℂ) (A p : Fin n → ℂ) (k : Fin n → ℕ) (hp : ∀ i, (p i).re < 0) : (∀ s : ℂ, 0 < s.re → HC (fun t => L + ∑ i, A i * ((t : ℂ) ^ k i * Complex.exp (p i * t))) s (L / s + ∑ i, A i * ((k i) ! / (s - p i) ^ (k i + 1)))) ∧
    ∃ l : ℂ, Tendsto (fun t : ℝ => L + ∑ i, A i * ((t : ℂ) ^ k i * Complex.exp (p i * t))) atTop (𝓝 l) ∧ Tendsto (fun s : ℂ => s * (L / s + ∑ i, A i * ((k i) ! / (s - p i) ^ (k i + 1)))) (𝓝[≠] 0) (𝓝 l) := by
  refine ⟨fun s hs => ?_, L, ?_, ?_⟩
  · (have a := hlin (hpw 0 (p := 0) (s := s) (by simpa using hs)) (hsum A p k (fun i => (hp i).trans hs) Finset.univ) L 1); simpa [div_eq_mul_inv] using a
  · (have := tendsto_finsetSum Finset.univ fun i _ => (pe0 (k i) (hp i)).const_mul (A i)); simpa using this.const_add L
  · have c : Tendsto (fun s : ℂ => L + s * ∑ i, A i * ((k i) ! / (s - p i) ^ (k i + 1))) (𝓝 0) (𝓝 (L + 0 * ∑ i, A i * ((k i) ! / (0 - p i) ^ (k i + 1)))) := by
      (refine tendsto_const_nhds.add (tendsto_id.mul (tendsto_finsetSum _ fun i _ => tendsto_const_nhds.mul (tendsto_const_nhds.div ((tendsto_id.sub_const _).pow _) (pow_ne_zero _ ?_))))); intro e; have := hp i; rw [show p i = 0 by linear_combination -e] at this; simp at this
    rw [zero_mul, add_zero] at c; refine (c.mono_left nhdsWithin_le_nhds).congr' ?_; filter_upwards [self_mem_nhdsWithin] with s hs; have : s ≠ 0 := hs; field_simp
example := koncna_vrednost (n := 1) 1 (fun _ => 1) (fun _ => -1) (fun _ => 0) (by simp)
/-- Pogoja ne smemo izpustiti: G(s) = 1/(s − 1) ob stopnici u₀. Formula da −u₀, pravi odziv sistema y' − y = u₀ pa je u₀(eᵗ − 1) in |y| → ∞.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#protiprimer-koncna-vrednost
besedilo: »Pogoja ne smeš izpustiti. Pri $G(s) = \dfrac{1}{s - 1}$ bi formula dala $-u_0$, pravi odziv $u_0(e^t - 1)$ pa raste čez vse meje.« -/
theorem protiprimer (u₀ : ℝ) (hu : u₀ ≠ 0) : Tendsto (fun s : ℝ => s * (1 / (s - 1) * (u₀ / s))) (𝓝[≠] 0) (𝓝 (-u₀)) ∧ (∀ s > 1, HL (fun t => u₀ * (exp t - 1)) s (1 / (s - 1) * (u₀ / s))) ∧ (∀ y, Odziv1 1 (-1) 1 (fun _ => u₀) y ↔ ∀ t ≥ 0, y t = u₀ * (exp t - 1)) ∧
    Tendsto (fun t => |u₀ * (exp t - 1)|) atTop atTop := by
  refine ⟨?_, fun s hs => ?_, fun y => ?_, ?_⟩
  · (have c : Tendsto (fun s : ℝ => u₀ / (s - 1)) (𝓝 0) (𝓝 (u₀ / (0 - 1))) := tendsto_const_nhds.div (tendsto_id.sub_const 1) (by norm_num)); rw [zero_sub, div_neg, div_one] at c
    refine (c.mono_left nhdsWithin_le_nhds).congr' ?_; filter_upwards [self_mem_nhdsWithin] with s hs; have : s ≠ 0 := hs; field_simp
  · (have h0 : 0 < s := by linarith); have h1 : s - 1 ≠ 0 := by linarith
    (refine cg (lin (ex hs) (en h0) u₀ (-u₀)) (fun t => by rw [one_mul]; ring) ?_); field_simp; ring
  · (rw [eno1 one_ne_zero (st1 1 u₀ one_ne_zero (by norm_num))]); refine forall₂_congr fun t _ => ?_
    rw [show 1 * u₀ / -1 * (1 - exp (-(-1 / 1) * t)) = u₀ * (exp t - 1) by norm_num; ring]
  · simp only [abs_mul]; refine Tendsto.const_mul_atTop (abs_pos.mpr hu) (tendsto_abs_atTop_atTop.comp (tendsto_atTop_add_const_right _ (-1) tendsto_exp_atTop))
example := protiprimer 1 one_ne_zero

/-! ## Drugi red -/
/-- pomozno -/ theorem kK (σ w : ℝ) (s : ℂ) : s ^ 2 + 2 * σ * s + (σ ^ 2 + w ^ 2) = 0 ↔ s = -σ + w * Complex.I ∨ s = -σ - w * Complex.I := by
  rw [show s ^ 2 + 2 * σ * s + ((σ : ℂ) ^ 2 + w ^ 2) = (s - (-σ + w * Complex.I)) * (s - (-σ - w * Complex.I)) by linear_combination ((w : ℂ) ^ 2) * Complex.I_sq, mul_eq_zero, sub_eq_zero, sub_eq_zero]
/-- pomozno -/ theorem kR (σ μ : ℝ) (s : ℂ) : s ^ 2 + 2 * σ * s + (σ ^ 2 - μ ^ 2) = 0 ↔ s = ((-σ + μ : ℝ) : ℂ) ∨ s = ((-σ - μ : ℝ) : ℂ) := by rw [show s ^ 2 + 2 * σ * s + ((σ : ℂ) ^ 2 - μ ^ 2) = (s - ((-σ + μ : ℝ) : ℂ)) * (s - ((-σ - μ : ℝ) : ℂ)) by push_cast; ring, mul_eq_zero, sub_eq_zero, sub_eq_zero]
/-- Standardna oblika: masa na vzmeti z dušilnikom 1/(ms² + ds + k) je Kω₀²/(s² + 2ζω₀s + ω₀²) s K = 1/k, ω₀ = √(k/m), ζ = d/(2√(mk)).
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#standardna-oblika
besedilo: »$$G(s) = \frac{K \omega_0^2}{s^2 + 2\zeta\omega_0 s + \omega_0^2}$$« -/
theorem standardna (m d k : ℝ) (hm : 0 < m) (hk : 0 < k) (s : ℝ) : 1 / (m * s ^ 2 + d * s + k) = 1 / k * √(k / m) ^ 2 / (s ^ 2 + 2 * (d / (2 * √(m * k))) * √(k / m) * s + √(k / m) ^ 2) := by
  have h1 : √(k / m) / √(m * k) = 1 / m := by rw [← Real.sqrt_div (by positivity), show k / m / (m * k) = (1 / m) ^ 2 by field_simp, Real.sqrt_sq (by positivity)]
  (rw [show 2 * (d / (2 * √(m * k))) * √(k / m) * s = d * s * (√(k / m) / √(m * k)) by ring, h1, Real.sq_sqrt (by positivity), show s ^ 2 + d * s * (1 / m) + k / m = (m * s ^ 2 + d * s + k) / m by field_simp]); rcases eq_or_ne (m * s ^ 2 + d * s + k) 0 with h | h
  (simp [h]); (field_simp)
example := standardna 2 80 4000 (by norm_num) (by norm_num) 1
/-- Diskriminanta imenovalca s² + 2ζω₀s + ω₀² je 4ω₀²(ζ² − 1); njen predznak je predznak ζ − 1.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#diskriminanta
besedilo: »Diskriminanta imenovalca je $4\omega_0^2(\zeta^2 - 1)$, zato o vrsti polov odloča $\zeta$« -/
theorem diskriminanta (ω₀ ζ : ℝ) (hω : 0 < ω₀) (hζ : 0 ≤ ζ) : discrim 1 (2 * ζ * ω₀) (ω₀ ^ 2) = 4 * ω₀ ^ 2 * (ζ ^ 2 - 1) ∧ (0 < discrim 1 (2 * ζ * ω₀) (ω₀ ^ 2) ↔ 1 < ζ) ∧ (discrim 1 (2 * ζ * ω₀) (ω₀ ^ 2) = 0 ↔ ζ = 1) ∧ (discrim 1 (2 * ζ * ω₀) (ω₀ ^ 2) < 0 ↔ ζ < 1) := by
  ((have e : discrim 1 (2 * ζ * ω₀) (ω₀ ^ 2) = 4 * ω₀ ^ 2 * (ζ ^ 2 - 1) := by unfold discrim; ring); have p : 0 < 4 * ω₀ ^ 2 := by positivity); refine ⟨e, ?_, ?_, ?_⟩ <;> rw [e]
  (rw [mul_pos_iff_of_pos_left p, sub_pos, one_lt_sq_iff₀ hζ]); (rw [mul_eq_zero_iff_left p.ne', sub_eq_zero]; exact ⟨fun h => by nlinarith, fun h => by rw [h]; norm_num⟩); (rw [← sq_lt_one_iff₀ hζ]; exact ⟨fun h => by nlinarith, fun h => by nlinarith⟩)
example := diskriminanta 2 0.5 (by norm_num) (by norm_num)
/-- ζ > 1: pola sta realna, različna in negativna; tisti bliže nič je bliže kot −ω₀, zato je odziv počasnejši od mejnega.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#zeta-vecji-od-1
besedilo: »| $\zeta > 1$ | realna | počasen |« -/
theorem realna (ω₀ ζ : ℝ) (hω : 0 < ω₀) (hζ : 1 < ζ) : (∀ s : ℂ, s ^ 2 + 2 * (ζ * ω₀ : ℝ) * s + ω₀ ^ 2 = 0 ↔ s = ((-(ζ * ω₀) + ω₀ * √(ζ ^ 2 - 1) : ℝ) : ℂ) ∨ s = ((-(ζ * ω₀) - ω₀ * √(ζ ^ 2 - 1) : ℝ) : ℂ)) ∧
    -(ζ * ω₀) - ω₀ * √(ζ ^ 2 - 1) < -ω₀ ∧ -ω₀ < -(ζ * ω₀) + ω₀ * √(ζ ^ 2 - 1) ∧ -(ζ * ω₀) + ω₀ * √(ζ ^ 2 - 1) < 0 := by
  ((have h : 0 < ζ ^ 2 - 1 := by nlinarith); have q := Real.sq_sqrt h.le); have p := Real.sqrt_pos.mpr h; refine ⟨fun s => ?_, ?_, ?_, ?_⟩
  ((rw [← kR]; have : (ω₀ : ℂ) ^ 2 = ((ζ * ω₀ : ℝ) : ℂ) ^ 2 - ((ω₀ * √(ζ ^ 2 - 1) : ℝ) : ℂ) ^ 2 := by norm_cast; rw [mul_pow ω₀, q]; ring); rw [this]); (nlinarith [mul_pos hω p])
  ((have : ζ - 1 < √(ζ ^ 2 - 1) := Real.lt_sqrt_of_sq_lt (by nlinarith)); nlinarith); ((have : √(ζ ^ 2 - 1) < ζ := (Real.sqrt_lt' (by linarith)).mpr (by linarith)); nlinarith)
example := realna 2 1.5 (by norm_num) (by norm_num)
/-- ζ = 1: imenovalec je (s + ω₀)², torej dvojni pol −ω₀.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#zeta-1
besedilo: »| $\zeta = 1$ | dvojni $-\omega_0$ | mejni |« -/
theorem dvojni (ω₀ : ℝ) (s : ℂ) : s ^ 2 + 2 * (1 * ω₀ : ℝ) * s + ω₀ ^ 2 = (s + ω₀) ^ 2 ∧ (s ^ 2 + 2 * (1 * ω₀ : ℝ) * s + ω₀ ^ 2 = 0 ↔ s = -ω₀) := by
  ((have e : s ^ 2 + 2 * (1 * ω₀ : ℝ) * s + ω₀ ^ 2 = (s + ω₀) ^ 2 := by push_cast; ring); refine ⟨e, ?_⟩); rw [e, sq_eq_zero_iff]; exact eq_neg_iff_add_eq_zero.symm
/-- pomozno -/ theorem kompleksna (ω₀ ζ : ℝ) (hω : 0 < ω₀) (h0 : 0 < ζ) (h1 : ζ < 1) : 0 < ζ * ω₀ ∧ 0 < ω₀ * √(1 - ζ ^ 2) ∧ ∀ s : ℂ, s ^ 2 + 2 * (ζ * ω₀ : ℝ) * s + ω₀ ^ 2 = 0 ↔ s = -(ζ * ω₀ : ℝ) + (ω₀ * √(1 - ζ ^ 2) : ℝ) * Complex.I ∨ s = -(ζ * ω₀ : ℝ) - (ω₀ * √(1 - ζ ^ 2) : ℝ) * Complex.I := by
  ((have h : 0 < 1 - ζ ^ 2 := by nlinarith); refine ⟨by positivity, by positivity, fun s => ?_⟩); (rw [← kK]; have : (ω₀ : ℂ) ^ 2 = ((ζ * ω₀ : ℝ) : ℂ) ^ 2 + ((ω₀ * √(1 - ζ ^ 2) : ℝ) : ℂ) ^ 2 := by norm_cast; rw [mul_pow ω₀, Real.sq_sqrt h.le]; ring); rw [this]
/-- Pri 0 < ζ < 1 ima imenovalec s² + 2ζω₀s + ω₀² samo nerealne ničle in s polom p je pol tudi konjugirani p̄.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#konjugirana-pola
besedilo: »Pri $0 < \zeta < 1$ sta pola konjugirano kompleksna in ju pišemo kot« -/
theorem konjugirana (ω₀ ζ : ℝ) (hω : 0 < ω₀) (h0 : 0 < ζ) (h1 : ζ < 1) (p : ℂ) (hp : p ^ 2 + 2 * (ζ * ω₀ : ℝ) * p + ω₀ ^ 2 = 0) : p.im ≠ 0 ∧ (starRingEnd ℂ p) ^ 2 + 2 * (ζ * ω₀ : ℝ) * starRingEnd ℂ p + ω₀ ^ 2 = 0 := by
  ((obtain ⟨_, h2, h3⟩ := kompleksna ω₀ ζ hω h0 h1; refine ⟨?_, by have := congrArg (starRingEnd ℂ) hp; simpa [map_ofNat (starRingEnd ℂ) 2] using this⟩); have g : (ω₀ * √(1 - ζ ^ 2)) ≠ 0 := h2.ne'); rcases (h3 p).mp hp with e | e <;> rw [e] <;> simpa using g
example := konjugirana 2 0.5 (by norm_num) (by norm_num) (by norm_num) _ (((kompleksna 2 0.5 (by norm_num) (by norm_num) (by norm_num)).2.2 _).mpr (Or.inl rfl))
/-- Pola −σ ± jω_d polinoma s² + 2σs + σ² + ω_d².
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#pola-drugega-reda
besedilo: »$$p_{1,2} = -\sigma \pm \mathrm{j}\omega_d$$« -/
theorem pola2 (σ ωd : ℝ) (p : ℂ) : p ^ 2 + 2 * σ * p + (σ ^ 2 + ωd ^ 2) = 0 ↔ p = -σ + ωd * Complex.I ∨ p = -σ - ωd * Complex.I := kK σ ωd p
/-- Zveza σ = ζω₀, ω_d = ω₀√(1 − ζ²) s standardno obliko: s² + 2ζω₀s + ω₀² = s² + 2σs + σ² + ω_d² in ω_d > 0.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#sigma-in-omega
besedilo: »s $\sigma = \zeta\omega_0$ in $\omega_d = \omega_0\sqrt{1 - \zeta^2}$« -/
theorem sigma_omega (ω₀ ζ σ ωd : ℝ) (hω : 0 < ω₀) (h0 : 0 ≤ ζ) (h1 : ζ < 1) (hσ : σ = ζ * ω₀) (hd : ωd = ω₀ * √(1 - ζ ^ 2)) : 0 ≤ σ ∧ 0 < ωd ∧ ∀ s : ℂ, s ^ 2 + 2 * ζ * ω₀ * s + ω₀ ^ 2 = s ^ 2 + 2 * σ * s + (σ ^ 2 + ωd ^ 2) := by
  (have h : 0 < 1 - ζ ^ 2 := by nlinarith); have e : ω₀ ^ 2 = σ ^ 2 + ωd ^ 2 := by rw [hσ, hd, mul_pow, mul_pow, Real.sq_sqrt h.le]; ring
  ((refine ⟨by rw [hσ]; positivity, by rw [hd]; positivity, fun s => ?_⟩); have ec : (ω₀ : ℂ) ^ 2 = (σ : ℂ) ^ 2 + (ωd : ℂ) ^ 2 := by exact_mod_cast e); rw [ec, hσ]; push_cast; ring
example := sigma_omega 2 0.5 (0.5 * 2) (2 * √(1 - 0.5 ^ 2)) (by norm_num) (by norm_num) (by norm_num) rfl rfl
/-- pomozno -/ theorem od2 {σ w : ℝ} (k u₀ : ℝ) (hσ : 0 ≤ σ) (h : w ≠ 0) (y : ℝ → ℝ) : Odziv2 1 (2 * σ) (σ ^ 2 + w ^ 2) k (fun _ => u₀) y ↔ ∀ t ≥ 0, y t = k * u₀ / (σ ^ 2 + w ^ 2) * (1 - exp (-σ * t) * (cos (w * t) + σ / w * sin (w * t))) := eno2 one_pos (by linarith) (by positivity) (st2 k u₀ h).2
/-- pomozno -/ theorem kp1 (ω₀ : ℝ) (y : ℝ → ℝ) (hω : 0 < ω₀) (hy : Odziv2 1 (2 * ω₀) (ω₀ ^ 2) (ω₀ ^ 2) (fun _ => 1) y) : ∀ t ≥ 0, y t = 1 - (1 + ω₀ * t) * exp (-ω₀ * t) := by
  (refine (eno2 one_pos (by positivity) (by positivity) ?_).mp hy); have d1 : ∀ t : ℝ, HasDerivAt (fun t => 1 + ω₀ * t) ω₀ t := fun t => by simpa using ((hasDerivAt_id t).const_mul ω₀).const_add 1
  have d2 : ∀ t : ℝ, HasDerivAt (fun t => ω₀ ^ 2 * t) (ω₀ ^ 2) t := fun t => by simpa using (hasDerivAt_id t).const_mul (ω₀ ^ 2)
  (refine ⟨by simp, fun t => ω₀ ^ 2 * t * exp (-ω₀ * t), by simp, fun t _ => ⟨((((d1 t).fun_mul (de (-ω₀) t)).const_sub 1).congr_deriv (by ring)).hasDerivWithinAt, _, ((d2 t).fun_mul (de (-ω₀) t)).hasDerivWithinAt, ?_⟩⟩); ring
/-- pomozno -/ theorem mon0 {f f' : ℝ → ℝ} (h0 : f 0 = 0) (hc : ContinuousOn f (Ici 0)) (hd : ∀ t > 0, HasDerivAt f (f' t) t) (hp : ∀ t > 0, 0 < f' t) {t : ℝ} (ht : 0 < t) : 0 < f t := by
  ((have : StrictMonoOn f (Ici 0) := strictMonoOn_of_deriv_pos (convex_Ici 0) hc fun x hx => by rw [interior_Ici] at hx; rw [(hd x hx).deriv]; exact hp x hx); have := this (mem_Ici.mpr le_rfl) (mem_Ici.mpr ht.le) ht); rwa [h0] at this
/-- pomozno -/ theorem poc {ω₀ ζ : ℝ} (hω : 0 < ω₀) (hζ : 1 < ζ) {y : ℝ → ℝ} (hy : Odziv2 1 (2 * ζ * ω₀) (ω₀ ^ 2) (ω₀ ^ 2) (fun _ => 1) y) {t : ℝ} (ht : 0 < t) : y t < 1 - (1 + ω₀ * t) * exp (-ω₀ * t) := by
  (obtain ⟨y0, v, v0, H⟩ := hy; have cy : ContinuousOn y (Ici 0) := fun x hx => (H x hx).1.continuousWithinAt); have cv : ContinuousOn v (Ici 0) := fun x hx => by obtain ⟨_, _, hw, _⟩ := H x hx; exact hw.continuousWithinAt
  (have dv : ∀ x > 0, HasDerivAt v (ω₀ ^ 2 * (1 - y x) - 2 * ζ * ω₀ * v x) x := fun x hx => by obtain ⟨_, w, hw, e⟩ := H x hx.le; exact (at0 hw hx).congr_deriv (by linarith)); have dy : ∀ x > 0, HasDerivAt y (v x) x := fun x hx => at0 (H x hx.le).1 hx
  ((have h1 : 0 < ζ ^ 2 - 1 := by nlinarith); obtain ⟨μ, hμ, em⟩ : ∃ μ, 0 < μ ∧ μ ^ 2 = ζ ^ 2 - 1 := ⟨√(ζ ^ 2 - 1), Real.sqrt_pos.mpr h1, Real.sq_sqrt h1.le⟩); have pv : ∀ x > 0, 0 < v x := by
    have k : ∀ c d : ℝ, c + d = 2 * ζ * ω₀ → c * d = ω₀ ^ 2 → ∀ x > 0, (v x + c * (y x - 1)) * exp (d * x) = -c := fun c d h2 h3 x hx => by
      have := constant_of_has_deriv_right_zero (f := fun x => (v x + c * (y x - 1)) * exp (d * x)) (a := 0) (b := x) (((cv.add ((cy.sub continuousOn_const).const_mul c)).mul (Continuous.continuousOn (by fun_prop))).mono Icc_subset_Ici_self) (fun z hz => by
          obtain ⟨a1, w, a2, e⟩ := H z hz.1; refine ((((a2.add ((a1.sub_const 1).const_mul c)).fun_mul (de d z).hasDerivWithinAt)).congr_deriv ?_).mono (Ici_subset_Ici.mpr hz.1); simp only [Pi.add_apply]
          linear_combination exp (d * z) * e + exp (d * z) * v z * h2 + exp (d * z) * (y z - 1) * h3) x ⟨hx.le, le_rfl⟩
      simpa [v0, y0] using this
    (intro x hx; have a := k (ω₀ * (ζ - μ)) (ω₀ * (ζ + μ)) (by ring) (by linear_combination -ω₀ ^ 2 * em) x hx); have b := k (ω₀ * (ζ + μ)) (ω₀ * (ζ - μ)) (by ring) (by linear_combination -ω₀ ^ 2 * em) x hx
    ((have hm : μ < ζ := by nlinarith); have l : exp (ω₀ * (ζ - μ) * x) < exp (ω₀ * (ζ + μ) * x) := exp_lt_exp.mpr (by nlinarith [mul_pos (mul_pos hω hμ) hx])); have p1 := exp_pos (ω₀ * (ζ - μ) * x)
    generalize exp (ω₀ * (ζ - μ) * x) = P at *
    generalize exp (ω₀ * (ζ + μ) * x) = Q at *
    (have e : 2 * μ * v x * (P * Q) = ω₀ * (Q - P) * (ζ ^ 2 - μ ^ 2) := by linear_combination (ζ + μ) * P * a - (ζ - μ) * Q * b); rw [em] at e
    ((have : 0 < 2 * μ * v x * (P * Q) := by rw [e]; have := mul_pos hω (sub_pos.mpr l); linarith); have hQ : 0 < P * Q := mul_pos p1 (p1.trans l)); have := (pos_iff_pos_of_mul_pos this).mpr hQ; exact (pos_iff_pos_of_mul_pos this).mp (by linarith)
  (have d1 : ∀ t : ℝ, HasDerivAt (fun t => ω₀ * t) ω₀ t := fun t => by simpa using (hasDerivAt_id t).const_mul ω₀); have g1 : ∀ x > 0, 0 < exp (ω₀ * x) * (ω₀ * (1 - y x) - v x) - ω₀ := fun x hx => by
    refine mon0 (f := fun x => exp (ω₀ * x) * (ω₀ * (1 - y x) - v x) - ω₀) (f' := fun x => exp (ω₀ * x) * (2 * (ζ - 1) * ω₀ * v x)) (by simp [y0, v0]) ?_ (fun x hx => ?_) (fun x hx => ?_) hx
    (exact ((Continuous.continuousOn (by fun_prop)).mul (((continuousOn_const.sub cy).const_mul ω₀).sub cv)).sub continuousOn_const); (exact (((de ω₀ x).fun_mul ((((dy x hx).const_sub 1).const_mul ω₀).fun_sub (dv x hx))).sub_const ω₀).congr_deriv (by ring))
    · (have := pv x hx; have : 0 < ζ - 1 := by linarith); positivity
  have g2 : 0 < exp (ω₀ * t) * (1 - y t) - (1 + ω₀ * t) := by
    refine mon0 (f := fun x => exp (ω₀ * x) * (1 - y x) - (1 + ω₀ * x)) (f' := fun x => exp (ω₀ * x) * (ω₀ * (1 - y x) - v x) - ω₀) (by simp [y0]) ?_ (fun x hx => ?_) g1 ht
    (exact ((Continuous.continuousOn (by fun_prop)).mul (continuousOn_const.sub cy)).sub (Continuous.continuousOn (by fun_prop))); (exact (((de ω₀ x).fun_mul ((dy x hx).const_sub 1)).fun_sub ((d1 x).const_add 1)).congr_deriv (by ring))
  (have m : exp (ω₀ * t) * exp (-ω₀ * t) = 1 := by rw [← Real.exp_add]; simp); have := mul_pos g2 (exp_pos (-ω₀ * t))
  (rw [show (exp (ω₀ * t) * (1 - y t) - (1 + ω₀ * t)) * exp (-ω₀ * t) = (1 - y t) - (1 + ω₀ * t) * exp (-ω₀ * t) by linear_combination (1 - y t) * m] at this); linarith
/-- Mejni odziv (ζ = 1) je 1 − (1 + ω₀t)e^(−ω₀t) < 1 in nikoli ne preseže končne vrednosti 1; vsak odziv z ζ > 1 je ob vsakem t > 0 pod njim, pri ζ < 1 pa odziv končno vrednost preseže (glej prenihaj). Zapisano za K u₀ = 1.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#mejni-odziv
besedilo: »Mejni odziv pri $\zeta = 1$ je najhitrejši, ki končne vrednosti še ne preseže.« -/
theorem mejni (ω₀ : ℝ) (hω : 0 < ω₀) (y : ℝ → ℝ) (hy : Odziv2 1 (2 * ω₀) (ω₀ ^ 2) (ω₀ ^ 2) (fun _ => 1) y) : (∀ t ≥ 0, y t = 1 - (1 + ω₀ * t) * exp (-ω₀ * t) ∧ y t < 1) ∧ (∀ ζ > 1, ∀ z, Odziv2 1 (2 * ζ * ω₀) (ω₀ ^ 2) (ω₀ ^ 2) (fun _ => 1) z → ∀ t > 0, z t < y t) ∧
    ∀ ζ, 0 < ζ → ζ < 1 → ∀ z, Odziv2 1 (2 * ζ * ω₀) (ω₀ ^ 2) (ω₀ ^ 2) (fun _ => 1) z → ∃ t > 0, 1 < z t := by
  (have h := kp1 ω₀ y hω hy; refine ⟨fun t ht => ⟨h t ht, ?_⟩, fun ζ hζ z hz t ht => ?_, fun ζ h0 h1 z hz => ?_⟩); ((rw [h t ht]; have : 0 < (1 + ω₀ * t) * exp (-ω₀ * t) := by positivity); linarith); (rw [h t ht.le]; exact poc hω hζ hz ht)
  · (have q : 0 < 1 - ζ ^ 2 := by nlinarith); have w0 : 0 < ω₀ * √(1 - ζ ^ 2) := by positivity
    (have e : ω₀ ^ 2 = (ζ * ω₀) ^ 2 + (ω₀ * √(1 - ζ ^ 2)) ^ 2 := by rw [mul_pow, mul_pow, Real.sq_sqrt q.le]; ring); have := od2 (σ := ζ * ω₀) (ω₀ ^ 2) 1 (by positivity) w0.ne' z
    (rw [← e, ← mul_assoc] at this; refine ⟨π / (ω₀ * √(1 - ζ ^ 2)), by positivity, ?_⟩); rw [this.mp hz _ (by positivity), mul_div_cancel₀ _ w0.ne', Real.cos_pi, Real.sin_pi, mul_one, div_self (by positivity)]
    have := exp_pos (-(ζ * ω₀) * (π / (ω₀ * √(1 - ζ ^ 2)))); linarith
/-- pomozno -/ theorem kpo : Odziv2 1 (2 * 1) (1 ^ 2) (1 ^ 2) (fun _ => 1) (fun t => 1 - (1 + 1 * t) * exp (-1 * t)) := by
  have d1 : ∀ t : ℝ, HasDerivAt (fun t : ℝ => 1 + 1 * t) 1 t := fun t => by simpa using (hasDerivAt_id t).const_add 1
  (refine ⟨by simp, fun t => t * exp (-1 * t), by simp, fun t _ => ⟨((((d1 t).fun_mul (de (-1) t)).const_sub 1).congr_deriv (by ring)).hasDerivWithinAt, _, ((hasDerivAt_id' t).fun_mul (de (-1) t)).hasDerivWithinAt, ?_⟩⟩); ring
example := mejni 1 one_pos (fun t => 1 - (1 + 1 * t) * exp (-1 * t)) kpo
/-- ζ = 0: pola sta ±jω₀, odziv na stopnico je K u₀(1 − cos ω₀t), torej nihanje s stalno amplitudo, ki se ponavlja in nima limite.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#zeta-0
besedilo: »| $\zeta = 0$ | $\pm \mathrm{j}\omega_0$ | niha |« -/
theorem nedusen (ω₀ K u₀ : ℝ) (hω : 0 < ω₀) (hK : K * u₀ ≠ 0) : (∀ s : ℂ, s ^ 2 + ω₀ ^ 2 = 0 ↔ s = ω₀ * Complex.I ∨ s = -(ω₀ * Complex.I)) ∧ (∀ y, Odziv2 1 0 (ω₀ ^ 2) (K * ω₀ ^ 2) (fun _ => u₀) y ↔ ∀ t ≥ 0, y t = K * u₀ * (1 - cos (ω₀ * t))) ∧
    (∀ t, K * u₀ * (1 - cos (ω₀ * (t + 2 * π / ω₀))) = K * u₀ * (1 - cos (ω₀ * t))) ∧ ¬ ∃ l, Tendsto (fun t => K * u₀ * (1 - cos (ω₀ * t))) atTop (𝓝 l) := by
  (have per : ∀ t, K * u₀ * (1 - cos (ω₀ * (t + 2 * π / ω₀))) = K * u₀ * (1 - cos (ω₀ * t)) := fun t => by rw [show ω₀ * (t + 2 * π / ω₀) = ω₀ * t + 2 * π by field_simp, Real.cos_add_two_pi]); refine ⟨fun s => ?_, fun y => ?_, per, ?_⟩
  · have := kK 0 ω₀ s; simpa using this
  · have := od2 (K * ω₀ ^ 2) u₀ le_rfl hω.ne' y; simp only [mul_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, zero_add, neg_zero, zero_mul, Real.exp_zero, one_mul, zero_div, add_zero] at this; rw [this, show K * ω₀ ^ 2 * u₀ / ω₀ ^ 2 = K * u₀ by field_simp]
  · (rintro ⟨l, hl⟩; have a : ∀ x, 0 ≤ x → Tendsto (fun n : ℕ => x + n * (2 * π / ω₀)) atTop atTop := fun x _ => tendsto_atTop_add_const_left _ _ (tendsto_natCast_atTop_atTop.atTop_mul_const (by positivity))); have b : ∀ x, 0 ≤ x → K * u₀ * (1 - cos (ω₀ * x)) = l := fun x hx => by
      ((refine tendsto_nhds_unique ?_ (hl.comp (a x hx)); refine tendsto_const_nhds.congr fun n => ?_); simp only [Function.comp]); rw [show ω₀ * (x + n * (2 * π / ω₀)) = ω₀ * x + n * (2 * π) by field_simp, Real.cos_add_nat_mul_two_pi]
    ((have h1 := b 0 le_rfl; have h2 := b (π / ω₀) (by positivity)); rw [mul_div_cancel₀ _ hω.ne', Real.cos_pi] at h2); simp at h1; rw [← h1] at h2; exact hK (by linarith)
example := nedusen 3 1 1 (by norm_num) (by norm_num)
/-- Odziv na stopnico pri 0 < ζ < 1 (σ = ζω₀, ω_d = ω₀√(1 − ζ²)): formula je edini odziv iz mirovanja sistema s prenosno funkcijo G v standardni obliki.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#odziv-drugega-reda
besedilo: »$$\begin{aligned}y(t) = K u_0\Big[1 - e^{-\sigma t}\Big(&\cos\omega_d t \\ &+ \frac{\sigma}{\omega_d}\sin\omega_d t\Big)\Big]\end{aligned}$$« -/
theorem odziv2 (ω₀ ζ K u₀ σ ωd : ℝ) (hω : 0 < ω₀) (h0 : 0 < ζ) (h1 : ζ < 1) (hσ : σ = ζ * ω₀) (hd : ωd = ω₀ * √(1 - ζ ^ 2)) (y : ℝ → ℝ) : Odziv2 1 (2 * ζ * ω₀) (ω₀ ^ 2) (K * ω₀ ^ 2) (fun _ => u₀) y ↔ ∀ t ≥ 0, y t = K * u₀ * (1 - exp (-σ * t) * (cos (ωd * t) + σ / ωd * sin (ωd * t))) := by
  (have h := kompleksna ω₀ ζ hω h0 h1; rw [← hσ, ← hd] at h; have e : ω₀ ^ 2 = σ ^ 2 + ωd ^ 2 := by rw [hσ, hd, mul_pow, mul_pow, Real.sq_sqrt (by nlinarith)]; ring); have := od2 (K * ω₀ ^ 2) u₀ h.1.le h.2.1.ne' y
  rw [← e] at this; rw [mul_assoc, ← hσ, this, show K * ω₀ ^ 2 * u₀ / ω₀ ^ 2 = K * u₀ by field_simp]
example := odziv2 2 0.5 1 1 (0.5 * 2) (2 * √(1 - 0.5 ^ 2)) (by norm_num) (by norm_num) (by norm_num) rfl rfl
/-- 0 < ζ < 1: par nerealnih konjugiranih polov; odziv zaniha: ob časih nπ/ω_d je izmenično pod končno vrednostjo A in nad njo, za A e^(−nπσ/ω_d).
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#zeta-med-0-in-1
besedilo: »| $(0; 1)$ | par | zaniha |« -/
theorem zaniha (A ω₀ ζ σ ωd : ℝ) (hω : 0 < ω₀) (h0 : 0 < ζ) (h1 : ζ < 1) (hσ : σ = ζ * ω₀) (hd : ωd = ω₀ * √(1 - ζ ^ 2)) : (∀ s : ℂ, s ^ 2 + 2 * σ * s + ω₀ ^ 2 = 0 ↔ s = -σ + ωd * Complex.I ∨ s = -σ - ωd * Complex.I) ∧ 0 < ωd ∧
    ∀ n : ℕ, A * (1 - exp (-σ * (n * π / ωd)) * (cos (ωd * (n * π / ωd)) + σ / ωd * sin (ωd * (n * π / ωd)))) = A - (-1) ^ n * (A * exp (-(n * π * σ / ωd))) := by
  (have h := kompleksna ω₀ ζ hω h0 h1; rw [← hσ, ← hd] at h; refine ⟨h.2.2, h.2.1, fun n => ?_⟩); rw [mul_div_cancel₀ _ h.2.1.ne', Real.cos_nat_mul_pi, Real.sin_nat_mul_pi, show -σ * (n * π / ωd) = -(n * π * σ / ωd) by ring]; ring
example := zaniha 1 2 0.5 (0.5 * 2) (2 * √(1 - 0.5 ^ 2)) (by norm_num) (by norm_num) (by norm_num) rfl rfl
/-- pomozno -/ theorem dY {σ w : ℝ} (A : ℝ) (h : w ≠ 0) (t : ℝ) : HasDerivAt (fun t => A * (1 - exp (-σ * t) * (cos (w * t) + σ / w * sin (w * t)))) (A * ((σ ^ 2 + w ^ 2) / w) * exp (-σ * t) * sin (w * t)) t := by
  ((have q : σ ^ 2 + w ^ 2 ≠ 0 := by positivity); have := (st2 (σ := σ) (A * (σ ^ 2 + w ^ 2)) 1 h).1 t); rw [mul_one, mul_div_cancel_right₀ _ q] at this; exact this.congr_deriv (by ring)
/-- Odvod odziva; ω₀² = σ² + ω_d².
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#odvod-odziva
besedilo: »$$y'(t) = K u_0\,\frac{\omega_0^2}{\omega_d}\,e^{-\sigma t}\sin\omega_d t$$« -/
theorem odvod_odziva (K u₀ σ ωd ω₀ : ℝ) (h : 0 < ωd) (e : ω₀ ^ 2 = σ ^ 2 + ωd ^ 2) (t : ℝ) : HasDerivAt (fun t => K * u₀ * (1 - exp (-σ * t) * (cos (ωd * t) + σ / ωd * sin (ωd * t)))) (K * u₀ * (ω₀ ^ 2 / ωd) * exp (-σ * t) * sin (ωd * t)) t := by rw [e]; exact dY (K * u₀) h.ne' t
example := odvod_odziva 1 1 3 4 5 (by norm_num) (by norm_num)
/-- pomozno -/ theorem zam {σ w : ℝ} (hσ : 0 ≤ σ) (hw : 0 < w) {t : ℝ} (ht : 0 ≤ t) : -(exp (-σ * t) * (cos (w * t) + σ / w * sin (w * t))) ≤ exp (-(π * σ / w)) := by
  (obtain ⟨h, hh⟩ : ∃ h : ℝ → ℝ, ∀ t, h t = -(exp (-σ * t) * (cos (w * t) + σ / w * sin (w * t))) := ⟨_, fun _ => rfl⟩); have hp : 0 < π / w := div_pos pi_pos hw
  (have q1 : exp (-(π * σ / w)) ≤ 1 := by rw [Real.exp_le_one_iff, neg_nonpos]; positivity); have sh : ∀ t, h (t + π / w) = -exp (-(π * σ / w)) * h t := fun t => by
    rw [hh, hh, show w * (t + π / w) = w * t + π by field_simp, Real.cos_add_pi, Real.sin_add_pi, show -σ * (t + π / w) = -σ * t + -(π * σ / w) by ring, Real.exp_add]; ring
  (have hπ : h (π / w) = exp (-(π * σ / w)) := by have := sh 0; rw [zero_add] at this; rw [this, hh]; simp); have mo : MonotoneOn h (Icc 0 (π / w)) := by
    have d : ∀ x, HasDerivAt h (1 * ((σ ^ 2 + w ^ 2) / w) * exp (-σ * x) * sin (w * x)) x := fun x => by have := (dY (σ := σ) 1 hw.ne' x).sub_const 1; exact this.congr_of_eventuallyEq (Eventually.of_forall fun t => by rw [hh]; ring)
    (refine monotoneOn_of_deriv_nonneg (convex_Icc _ _) (fun x _ => (d x).continuousAt.continuousWithinAt) (fun x _ => (d x).differentiableAt.differentiableWithinAt) fun x hx => ?_); rw [interior_Icc] at hx
    (rw [(d x).deriv]; refine mul_nonneg (by positivity) (Real.sin_nonneg_of_nonneg_of_le_pi (mul_nonneg hw.le hx.1.le) ?_)); have := (lt_div_iff₀ hw).mp hx.2; linarith
  have b0 : ∀ x ∈ Icc 0 (π / w), |h x| ≤ 1 := fun x hx => by have a := mo (left_mem_Icc.mpr hp.le) hx hx.1; have b := mo hx (right_mem_Icc.mpr hp.le) hx.2; rw [hπ] at b; rw [hh 0] at a; simp at a; rw [abs_le]; constructor <;> linarith
  have bn : ∀ n : ℕ, ∀ x ∈ Icc 0 (π / w), |h (x + n * (π / w))| ≤ exp (-(π * σ / w)) ^ n := fun n => by
    induction n with
    | zero => intro x hx; simpa using b0 x hx
    | succ n ih => (intro x hx; rw [show x + ((n + 1 : ℕ) : ℝ) * (π / w) = x + n * (π / w) + π / w by push_cast; ring, sh, abs_mul, abs_neg, abs_of_pos (exp_pos _), pow_succ']); exact mul_le_mul_of_nonneg_left (ih x hx) (exp_pos _).le
  rw [← hh]; have f1 := Nat.floor_le (div_nonneg ht hp.le); have f2 := Nat.lt_floor_add_one (t / (π / w)); rw [le_div_iff₀ hp] at f1; rw [div_lt_iff₀ hp] at f2; have hx : t - ⌊t / (π / w)⌋₊ * (π / w) ∈ Icc 0 (π / w) := ⟨by linarith, by linarith⟩
  rcases Nat.eq_zero_or_pos ⌊t / (π / w)⌋₊ with h0 | h0
  · rw [h0] at hx; simp only [Nat.cast_zero, zero_mul, sub_zero] at hx; rw [← hπ]; exact mo hx (right_mem_Icc.mpr hp.le) hx.2
  · have := bn ⌊t / (π / w)⌋₊ _ hx; rw [sub_add_cancel] at this; exact (le_abs_self _).trans (this.trans (pow_le_of_le_one (exp_pos _).le q1 (by omega)))
/-- pomozno -/ theorem cas_vrha (A σ ωd : ℝ) (hA : 0 < A) (hσ : 0 ≤ σ) (h : 0 < ωd) : IsLeast {t : ℝ | 0 < t ∧ deriv (fun t => A * (1 - exp (-σ * t) * (cos (ωd * t) + σ / ωd * sin (ωd * t)))) t = 0} (π / ωd) ∧ IsMaxOn (fun t => A * (1 - exp (-σ * t) * (cos (ωd * t) + σ / ωd * sin (ωd * t)))) (Ici 0) (π / ωd) := by
  have e : ∀ t, deriv (fun t => A * (1 - exp (-σ * t) * (cos (ωd * t) + σ / ωd * sin (ωd * t)))) t = 0 ↔ sin (ωd * t) = 0 := fun t => by rw [(dY A h.ne' t).deriv, mul_eq_zero_iff_left (by positivity)]
  refine ⟨⟨⟨by positivity, (e _).mpr (by rw [mul_div_cancel₀ _ h.ne', Real.sin_pi])⟩, fun t ht => ?_⟩, fun t ht => ?_⟩
  · have := (e t).mp ht.2; rw [div_le_iff₀ h]; by_contra hc; exact (Real.sin_pos_of_pos_of_lt_pi (mul_pos h ht.1) (by linarith)).ne' this
  · (have := zam hσ h ht; simp only [mem_ofPred_eq]; refine mul_le_mul_of_nonneg_left ?_ hA.le; rw [mul_div_cancel₀ _ h.ne', Real.cos_pi, Real.sin_pi, show -σ * (π / ωd) = -(π * σ / ωd) by ring]); linarith
/-- Prvi čas t > 0 z y' = 0 je tisti, pri katerem je ω_d t = π.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#prvi-cas
besedilo: »Prvič po začetku je nič pri $\omega_d t = \pi$. Prvi in najvišji vrh je zato ob času« -/
theorem prvi_cas (A σ ωd t : ℝ) (hA : 0 < A) (hσ : 0 ≤ σ) (h : 0 < ωd) : IsLeast {t : ℝ | 0 < t ∧ deriv (fun t => A * (1 - exp (-σ * t) * (cos (ωd * t) + σ / ωd * sin (ωd * t)))) t = 0} t ↔ ωd * t = π := by
  have k := (cas_vrha A σ ωd hA hσ h).1; rw [mul_comm, ← eq_div_iff h.ne']; exact ⟨fun a => a.unique k, fun a => by rw [a]; exact k⟩
example := prvi_cas 5 20 40 1 (by norm_num) (by norm_num) (by norm_num)
/-- Čas vrha t_p = π/ω_d: tam ima y največjo vrednost med vsemi t ≥ 0.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#cas-vrha
besedilo: »$$t_p = \frac{\pi}{\omega_d}$$« -/
theorem cas_vrha_max (A σ ωd tp : ℝ) (hA : 0 < A) (hσ : 0 ≤ σ) (h : 0 < ωd) (e : tp = π / ωd) : 0 < tp ∧ IsMaxOn (fun t => A * (1 - exp (-σ * t) * (cos (ωd * t) + σ / ωd * sin (ωd * t)))) (Ici 0) tp := by rw [e]; exact ⟨by positivity, (cas_vrha A σ ωd hA hσ h).2⟩
example := cas_vrha_max 5 20 40 (π / 40) (by norm_num) (by norm_num) (by norm_num) rfl
/-- V vrhu je cos ω_d t_p = −1 in sin ω_d t_p = 0, zato izhod končno vrednost A preseže za delež e^(−σ t_p).
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#vrednost-v-vrhu
besedilo: »Tam je $\cos\pi = -1$ in $\sin\pi = 0$, zato izhod preseže končno vrednost za delež« -/
theorem v_vrhu (A σ ωd : ℝ) (hA : 0 < A) (h : 0 < ωd) : cos (ωd * (π / ωd)) = -1 ∧ sin (ωd * (π / ωd)) = 0 ∧ (A * (1 - exp (-σ * (π / ωd)) * (cos (ωd * (π / ωd)) + σ / ωd * sin (ωd * (π / ωd)))) - A) / A = exp (-σ * (π / ωd)) := by
  rw [mul_div_cancel₀ _ h.ne', Real.cos_pi, Real.sin_pi]; refine ⟨rfl, rfl, by field_simp; ring⟩
example := v_vrhu 5 20 40 (by norm_num) (by norm_num)
/-- Prenihaj: (y(t_p) − y(∞))/y(∞) = e^(−πσ/ω_d) = e^(−πζ/√(1−ζ²)), kjer je y(∞) = A = K u₀.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#prenihaj
besedilo: »$$M_p = e^{-\pi\sigma/\omega_d} = e^{-\pi\zeta/\sqrt{1 - \zeta^2}}$$« -/
theorem prenihaj (A ω₀ ζ : ℝ) (hA : 0 < A) (hω : 0 < ω₀) (h0 : 0 < ζ) (h1 : ζ < 1) (σ ωd : ℝ) (hσ : σ = ζ * ω₀) (hd : ωd = ω₀ * √(1 - ζ ^ 2)) : Tendsto (fun t => A * (1 - exp (-σ * t) * (cos (ωd * t) + σ / ωd * sin (ωd * t)))) atTop (𝓝 A) ∧
    (A * (1 - exp (-σ * (π / ωd)) * (cos (ωd * (π / ωd)) + σ / ωd * sin (ωd * (π / ωd)))) - A) / A = exp (-π * σ / ωd) ∧ exp (-π * σ / ωd) = exp (-π * ζ / √(1 - ζ ^ 2)) := by
  have h := kompleksna ω₀ ζ hω h0 h1; rw [← hσ, ← hd] at h; have hq := h.2.1.ne'; have c : ωd * (π / ωd) = π := mul_div_cancel₀ _ hq; refine ⟨?_, ?_, ?_⟩
  · have k : Tendsto (fun t => exp (-σ * t) * (cos (ωd * t) + σ / ωd * sin (ωd * t))) atTop (𝓝 0) := by
      (refine (ex0 (p := -σ) (by linarith [h.1])).zero_mul_isBoundedUnder_le ⟨1 + |σ / ωd|, eventually_map.mpr (Eventually.of_forall fun t => ?_)⟩); simp only [Function.comp, Real.norm_eq_abs]
      refine (abs_add_le _ _).trans (add_le_add (Real.abs_cos_le_one _) ?_); rw [abs_mul]; exact mul_le_of_le_one_right (abs_nonneg _) (Real.abs_sin_le_one _)
    simpa using (k.const_sub 1).const_mul A
  ((rw [c, Real.cos_pi, Real.sin_pi, show -σ * (π / ωd) = -π * σ / ωd by ring]); field_simp; ring); ((congr 1; rw [hσ, hd]; have : √(1 - ζ ^ 2) ≠ 0 := (Real.sqrt_pos.mpr (by nlinarith)).ne'); field_simp)
example := prenihaj 5 2 0.5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (0.5 * 2) (2 * √(1 - 0.5 ^ 2)) rfl rfl

/-! ## Stabilnost -/
/-- pomozno -/ theorem pdiv (P Q : ℂ[X]) (hQ : Q ≠ 0) (h : P.natDegree ≤ Q.natDegree) : ∃ (c : ℂ) (R : ℂ[X]), R.degree < Q.degree ∧ P = C c * Q + R := by
  have h1 : (P / Q).natDegree = 0 := by
    rcases eq_or_ne (P / Q) 0 with h0 | h0
    · rw [h0]; simp
    · (have h2 := not_lt.mp (mt (Polynomial.div_eq_zero_iff hQ).mpr h0); have h3 := Polynomial.degree_add_div hQ h2; have hP : P ≠ 0 := fun e => h0 (by rw [e]; simp)); rw [Polynomial.degree_eq_natDegree hQ, Polynomial.degree_eq_natDegree h0, Polynomial.degree_eq_natDegree hP] at h3
      norm_cast at h3; omega
  refine ⟨(P / Q).coeff 0, P % Q, EuclideanDomain.mod_lt P hQ, ?_⟩; rw [← Polynomial.eq_C_of_natDegree_eq_zero h1, mul_comm]; exact (EuclideanDomain.div_add_mod P Q).symm
/-- Pravilni ulomek P/Q je konstanta c plus ulomek R/Q, katerega števec ima nižjo stopnjo od imenovalca.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#konstanta-in-ostanek
besedilo: »Zapišimo $G(s) = c + G_1(s)$, kjer je $c$ konstanta, števec $G_1$ pa ima nižjo stopnjo od imenovalca.« -/
theorem konstanta_ostanek (P Q : ℂ[X]) (hQ : Q ≠ 0) (h : P.natDegree ≤ Q.natDegree) : ∃ (c : ℂ) (R : ℂ[X]), R.degree < Q.degree ∧ ∀ s : ℂ, Q.eval s ≠ 0 → P.eval s / Q.eval s = c + R.eval s / Q.eval s := by
  obtain ⟨c, R, hR, e⟩ := pdiv P Q hQ h; exact ⟨c, R, hR, fun s hs => by rw [e]; simp; field_simp⟩
example := konstanta_ostanek X X X_ne_zero le_rfl
/-- Izhod je konvolucija (enojni poli p_i, G = c + Σ A_i/(s − p_i), g(t) = Σ A_i e^(p_i t)): integral je vsota odzivov x_i enačb x_i' = p_i x_i + A_i u iz mirovanja.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#konvolucija
besedilo: »$$y(t) = c\,u(t) + \int_0^t g(\tau)\,u(t - \tau)\,d\tau$$« -/
theorem konvolucija {n : ℕ} (c : ℂ) (A p : Fin n → ℂ) (u : ℝ → ℂ) (hu : Continuous u) : ∃ x : Fin n → ℝ → ℂ, (∀ i, x i 0 = 0 ∧ ∀ t, HasDerivAt (x i) (p i * x i t + A i * u t) t) ∧ ∀ t, c * u t + ∑ i, x i t = c * u t + ∫ τ in (0 : ℝ)..t, (∑ i, A i * Complex.exp (p i * τ)) * u (t - τ) := by
  refine ⟨fun i t => Complex.exp (p i * t) * ∫ r in (0 : ℝ)..t, A i * (Complex.exp (-p i * r) * u r), fun i => ⟨by simp, fun t => ?_⟩, fun t => ?_⟩
  · have d : HasDerivAt (fun t : ℝ => Complex.exp (p i * t)) (p i * Complex.exp (p i * t)) t := by have := (((hasDerivAt_id (t : ℂ)).const_mul (p i)).cexp).comp_ofReal; simpa [mul_comm] using this
    refine (d.fun_mul (intervalIntegral.integral_hasDerivAt_right (Continuous.intervalIntegrable (by fun_prop) _ _) (Continuous.stronglyMeasurableAtFilter (by fun_prop) _ _) (Continuous.continuousAt (by fun_prop)))).congr_deriv ?_
    (have e : Complex.exp (p i * t) * Complex.exp (-p i * t) = 1 := by rw [← Complex.exp_add]; simp); linear_combination A i * u t * e
  · (congr 1; simp only [Finset.sum_mul]; rw [intervalIntegral.integral_finsetSum fun i _ => Continuous.intervalIntegrable (by fun_prop) _ _]); refine Finset.sum_congr rfl fun i _ => ?_
    (have := intervalIntegral.integral_comp_sub_left (fun r => Complex.exp (p i * t) * (A i * (Complex.exp (-p i * r) * u r))) (a := 0) (b := t) t); rw [sub_self, sub_zero] at this
    (rw [← intervalIntegral.integral_const_mul, ← this]; refine intervalIntegral.integral_congr fun τ _ => ?_); rw [show p i * (τ : ℂ) = p i * t + -p i * ((t - τ : ℝ) : ℂ) by push_cast; ring, Complex.exp_add]; ring
example := konvolucija (n := 1) 1 (fun _ => 1) (fun _ => -1) (fun _ => 1) continuous_const
/-- (⇐) Ko imajo vsi poli negativen realni del, je N = ∫₀^∞ |g| končen in iz |u| ≤ M sledi |y(t)| ≤ |c|M + MN. Tu je g vsota členov A t^k e^(pt) (poljubno mnogo, poljubne stopnje).
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#stabilnost-zadosten
besedilo: »(⇐) Naj bo $\operatorname{Re} p < 0$ za vse pole. Potem $g$ eksponentno pojema in je integral $\int_0^\infty |g(\tau)|\,d\tau$ končen; njegovo vrednost označimo z $N$. Iz $|u| \le M$ sledi $|y(t)| \le |c|M + MN$, torej je izhod omejen.« -/
theorem bibo_zadosten {n : ℕ} (c : ℂ) (A p : Fin n → ℂ) (k : Fin n → ℕ) (hp : ∀ i, (p i).re < 0) (g : ℝ → ℂ) (hg : g = fun τ : ℝ => ∑ i, A i * ((τ : ℂ) ^ k i * Complex.exp (p i * τ))) :
    IntegrableOn (fun τ => ‖g τ‖) (Ioi 0) ∧ ∀ (u y : ℝ → ℂ) (M : ℝ), (∀ t ≥ 0, ‖u t‖ ≤ M) → (∀ t ≥ 0, y t = c * u t + ∫ τ in (0 : ℝ)..t, g τ * u (t - τ)) →
    ∀ t ≥ 0, ‖y t‖ ≤ ‖c‖ * M + M * ∫ τ in Ioi (0 : ℝ), ‖g τ‖ := by
  have i1 : IntegrableOn (fun τ => ‖g τ‖) (Ioi 0) := by
    ((rw [hg]; refine Integrable.norm (integrable_finsetSum _ fun i _ => Integrable.const_mul ?_ _)); have := icw (k i) (q := -p i) (by rw [Complex.neg_re]; linarith [hp i])); simp only [neg_neg] at this; exact this
  ((refine ⟨i1, fun u y M hu hy t ht => ?_⟩); have hM : 0 ≤ M := (norm_nonneg _).trans (hu 0 le_rfl)); rw [hy t ht]; refine (norm_add_le _ _).trans (add_le_add (by rw [norm_mul]; exact mul_le_mul_of_nonneg_left (hu t ht) (norm_nonneg _)) ?_)
  have b := intervalIntegral.norm_integral_le_of_norm_le ht (f := fun τ => g τ * u (t - τ)) (g := fun τ => M * ‖g τ‖) (μ := volume) (Eventually.of_forall fun τ hτ => by rw [norm_mul, mul_comm]; exact mul_le_mul_of_nonneg_right (hu _ (by linarith [hτ.2])) (norm_nonneg _)) ((intervalIntegrable_iff_integrableOn_Ioc_of_le ht).mpr ((i1.mono_set Ioc_subset_Ioi_self).const_mul M))
  refine b.trans ?_; rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_of_le ht]; exact mul_le_mul_of_nonneg_left (setIntegral_mono_set i1 (Eventually.of_forall fun _ => norm_nonneg _) (Eventually.of_forall Ioc_subset_Ioi_self)) hM
example := bibo_zadosten (n := 1) 1 (fun _ => 1) (fun _ => -1) (fun _ => 0) (by simp) _ rfl
/-- pomozno -/ theorem neo {f : ℝ → ℂ} {l : ℝ → ℝ} (h : ∀ t ≥ 0, l t ≤ ‖f t‖) (hl : Tendsto l atTop atTop) : ¬ Omejena f := by rintro ⟨M, hM⟩; obtain ⟨t, h1, h2⟩ := ((hl.eventually_gt_atTop M).and (eventually_ge_atTop 0)).exists; exact absurd (h t h2) (not_le.mpr ((hM t h2).trans_lt h1))
/-- (⇒) Omejen vhod z neomejenim izhodom pri polu p z Re p ≥ 0 (enojni pol, g(t) = A e^(pt)): stopnica pri Re p > 0 (izhod raste z e^(pt)) in pri p = 0 (izhod A t), pri p = jω, ω ≠ 0, pa vhod sin ωt.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#stabilnost-potreben
besedilo: »Pokažimo, da pol z $\operatorname{Re} p \ge 0$ stabilnost pokvari. Če je $\operatorname{Re} p > 0$, stopnica na vhodu tega pola ne odstrani in odziv vsebuje rastoči člen z $e^{pt}$. Če je $p = 0$, stopnica s svojim $1/s$ naredi vsaj dvojni pol in odziv vsebuje člen s $t$. Če je $p = \pm\mathrm{j}\omega$, naredi dvojni pol vhod $\sin\omega t$ in amplituda raste s $t$. V vseh treh primerih je vhod omejen, izhod pa ne.« -/
theorem bibo_potreben (A : ℂ) (hA : A ≠ 0) : Omejena (fun _ : ℝ => (1 : ℂ)) ∧ (∀ ω : ℝ, Omejena fun t : ℝ => ((sin (ω * t) : ℝ) : ℂ)) ∧
    (∀ p : ℂ, 0 < p.re → (∀ t : ℝ, ∫ τ in (0 : ℝ)..t, A * Complex.exp (p * τ) * 1 = A / p * (Complex.exp (p * t) - 1)) ∧ ¬ Omejena fun t : ℝ => ∫ τ in (0 : ℝ)..t, A * Complex.exp (p * τ) * 1) ∧
    ((∀ t : ℝ, ∫ τ in (0 : ℝ)..t, A * Complex.exp (0 * τ) * 1 = A * t) ∧ ¬ Omejena fun t : ℝ => ∫ τ in (0 : ℝ)..t, A * Complex.exp (0 * τ) * 1) ∧
    ∀ ω : ℝ, ω ≠ 0 → ¬ Omejena fun t : ℝ => ∫ τ in (0 : ℝ)..t, A * Complex.exp (ω * Complex.I * τ) * ((sin (ω * (t - τ)) : ℝ) : ℂ) := by
  have hA' := norm_pos_iff.mpr hA; have v : ∀ p : ℂ, p ≠ 0 → ∀ t : ℝ, ∫ τ in (0 : ℝ)..t, A * Complex.exp (p * τ) * 1 = A / p * (Complex.exp (p * t) - 1) := fun p hp t => by simp only [mul_one]; rw [intervalIntegral.integral_const_mul, integral_exp_mul_complex hp]; simp; ring
  refine ⟨⟨1, fun t _ => by simp⟩, fun ω => ⟨1, fun t _ => by rw [Complex.norm_real]; exact Real.abs_sin_le_one _⟩, fun p hp => ?_, ⟨fun t => by simp [mul_comm], ?_⟩, fun ω hω => ?_⟩
  · (have p0 : p ≠ 0 := fun e => by rw [e] at hp; exact lt_irrefl _ hp); refine ⟨v p p0, neo (l := fun t => ‖A / p‖ * (exp (p.re * t) - 1)) (fun t _ => ?_) ?_⟩
    · rw [v p p0, norm_mul]; refine mul_le_mul_of_nonneg_left ?_ (norm_nonneg _); have := norm_sub_norm_le (Complex.exp (p * t)) 1; simpa [Complex.norm_exp] using this
    · exact Tendsto.const_mul_atTop (norm_pos_iff.mpr (div_ne_zero hA p0)) (tendsto_atTop_add_const_right _ (-1) (exoo hp))
  · (refine neo (l := fun t => ‖A‖ * t) (fun t ht => ?_) (tendsto_id.const_mul_atTop hA')); simp [abs_of_nonneg ht, mul_comm]
  · (have hc : (ω : ℂ) ≠ 0 := by exact_mod_cast hω); have w : ∀ t : ℝ, ∫ τ in (0 : ℝ)..t, A * Complex.exp (ω * Complex.I * τ) * ((sin (ω * (t - τ)) : ℝ) : ℂ) = A * (-Complex.I / 2 * t * Complex.exp (ω * Complex.I * t) + Complex.I * (sin (ω * t) : ℝ) / (2 * ω)) := fun t => by
      have d : ∀ x : ℝ, HasDerivAt (fun x : ℝ => A * (-Complex.I / 2 * Complex.exp (ω * Complex.I * t) * x + Complex.exp (-(ω * Complex.I * t)) * Complex.exp (2 * ω * Complex.I * x) / (4 * ω))) (A * Complex.exp (ω * Complex.I * x) * ((sin (ω * (t - x)) : ℝ) : ℂ)) x := fun x => by
        have a := (((((hasDerivAt_id (x : ℂ)).const_mul (-Complex.I / 2 * Complex.exp (ω * Complex.I * t))).fun_add ((((hasDerivAt_id (x : ℂ)).const_mul (2 * ω * Complex.I)).cexp.const_mul (Complex.exp (-(ω * Complex.I * t)))).div_const (4 * ω))).const_mul A)).comp_ofReal; refine a.congr_deriv ?_
        have s1 : ((sin (ω * (t - x)) : ℝ) : ℂ) = (Complex.exp (-(ω * Complex.I * t)) * Complex.exp (ω * Complex.I * x) - Complex.exp (ω * Complex.I * t) * Complex.exp (-(ω * Complex.I * x))) * Complex.I / 2 := by
          rw [Complex.ofReal_sin, Complex.sin, ← Complex.exp_add, ← Complex.exp_add]; push_cast; ring_nf
        (have s2 : Complex.exp (2 * ω * Complex.I * x) = Complex.exp (ω * Complex.I * x) ^ 2 := by rw [← Complex.exp_nat_mul]; congr 1; push_cast; ring); have s3 : Complex.exp (ω * Complex.I * x) * Complex.exp (-(ω * Complex.I * x)) = 1 := by rw [← Complex.exp_add]; simp
        simp only [id]; rw [s1, s2]
        generalize Complex.exp (ω * Complex.I * x) = X, Complex.exp (-(ω * Complex.I * x)) = X' at s3 ⊢
        generalize Complex.exp (ω * Complex.I * t) = T
        field_simp; linear_combination 4 * T * s3
      (rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => d x) (Continuous.intervalIntegrable (by fun_prop) _ _)]); have s4 : ((sin (ω * t) : ℝ) : ℂ) = (Complex.exp (-(ω * Complex.I * t)) - Complex.exp (ω * Complex.I * t)) * Complex.I / 2 := by
        rw [Complex.ofReal_sin, Complex.sin]; push_cast; ring_nf
      (have s5 : Complex.exp (2 * ω * Complex.I * t) = Complex.exp (ω * Complex.I * t) ^ 2 := by rw [← Complex.exp_nat_mul]; congr 1; push_cast; ring); have s3 : Complex.exp (ω * Complex.I * t) * Complex.exp (-(ω * Complex.I * t)) = 1 := by rw [← Complex.exp_add]; simp
      rw [s4, s5]; simp only [Complex.ofReal_zero, mul_zero, Complex.exp_zero, mul_one, zero_add]
      generalize Complex.exp (ω * Complex.I * t) = T, Complex.exp (-(ω * Complex.I * t)) = T' at s3 ⊢
      field_simp; linear_combination 4 * T * s3 + 4 * (T - T') * Complex.I_sq
    (refine neo (l := fun t => ‖A‖ * (1 / 2 * t - 1 / (2 * |ω|))) (fun t ht => ?_) (Tendsto.const_mul_atTop hA' (tendsto_atTop_add_const_right _ _ (tendsto_id.const_mul_atTop (by norm_num))))); rw [w, norm_mul]
    refine mul_le_mul_of_nonneg_left ?_ hA'.le; have n1 : ‖-Complex.I / 2 * t * Complex.exp (ω * Complex.I * t)‖ = 1 / 2 * t := by rw [norm_mul, show (ω : ℂ) * Complex.I * t = ((ω * t : ℝ) : ℂ) * Complex.I by push_cast; ring, Complex.norm_exp_ofReal_mul_I]; simp [abs_of_nonneg ht]
    have n2 : ‖Complex.I * (sin (ω * t) : ℝ) / (2 * ω)‖ ≤ 1 / (2 * |ω|) := by rw [norm_div, norm_mul, norm_mul, Complex.norm_I, one_mul, Complex.norm_real, Complex.norm_real]; simp only [Complex.norm_ofNat, Real.norm_eq_abs]; exact div_le_div_of_nonneg_right (Real.abs_sin_le_one _) (by positivity)
    have := norm_sub_le_norm_add (-Complex.I / 2 * t * Complex.exp (ω * Complex.I * t)) (Complex.I * (sin (ω * t) : ℝ) / (2 * ω)); linarith
example := bibo_potreben 1 one_ne_zero
/-- pomozno -/ theorem kv {b c : ℝ} : (∀ s : ℂ, s ^ 2 + b * s + c = 0 → s.re < 0) ↔ 0 < b ∧ 0 < c := by
  rcases le_total (c) ((b / 2) ^ 2) with h | h
  · have q := Real.sq_sqrt (sub_nonneg.mpr h); have p := Real.sqrt_nonneg ((b / 2) ^ 2 - c)
    generalize √((b / 2) ^ 2 - c) = μ at q p
    (have k : ∀ s : ℂ, s ^ 2 + b * s + c = 0 ↔ s = ((-(b / 2) + μ : ℝ) : ℂ) ∨ s = ((-(b / 2) - μ : ℝ) : ℂ) := fun s => by (rw [← kR]; have : (c : ℂ) = ((b / 2 : ℝ) : ℂ) ^ 2 - (μ : ℂ) ^ 2 := by norm_cast; linarith); rw [this]; push_cast; ring_nf); refine ⟨fun H => ?_, fun H s hs => ?_⟩
    (have := H _ ((k _).mpr (Or.inl rfl)); rw [Complex.ofReal_re] at this; constructor <;> nlinarith); ((have : μ < b / 2 := by nlinarith); rcases (k s).mp hs with e | e <;> rw [e, Complex.ofReal_re] <;> linarith)
  · have q := Real.sq_sqrt (sub_nonneg.mpr h)
    generalize √(c - (b / 2) ^ 2) = w at q
    have k : ∀ s : ℂ, s ^ 2 + b * s + c = 0 ↔ s = -((b / 2 : ℝ) : ℂ) + w * Complex.I ∨ s = -((b / 2 : ℝ) : ℂ) - w * Complex.I := fun s => by (rw [← kK]; have : (c : ℂ) = ((b / 2 : ℝ) : ℂ) ^ 2 + (w : ℂ) ^ 2 := by norm_cast; linarith); rw [this]; push_cast; ring_nf
    (refine ⟨fun H => ?_, fun H s hs => ?_⟩); (have := H _ ((k _).mpr (Or.inl rfl)); simp at this; exact ⟨by linarith, by nlinarith⟩); (rcases (k s).mp hs with e | e <;> rw [e] <;> simp <;> linarith)
/-- Drugi red, a₂ > 0: obe ničli imata negativen realni del natanko tedaj, ko je a₁ > 0 in a₀ > 0; vsota ničel je −a₁/a₂, produkt a₀/a₂.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#kriterij-drugega-reda
besedilo: »Za polinom **drugega reda** $a_2 s^2 + a_1 s + a_0$ z $a_2 > 0$ velja: obe ničli imata negativen realni del natanko tedaj, ko sta $a_1 > 0$ in $a_0 > 0$. Vsota ničel je namreč $-a_1/a_2$, produkt pa $a_0/a_2$.« -/
theorem kriterij2 (a₂ a₁ a₀ : ℝ) (h : 0 < a₂) : ((∀ s : ℂ, a₂ * s ^ 2 + a₁ * s + a₀ = 0 → s.re < 0) ↔ 0 < a₁ ∧ 0 < a₀) ∧ ∀ z w : ℂ, (∀ s : ℂ, a₂ * s ^ 2 + a₁ * s + a₀ = a₂ * ((s - z) * (s - w))) → z + w = -a₁ / a₂ ∧ z * w = a₀ / a₂ := by
  (have hc : (a₂ : ℂ) ≠ 0 := by exact_mod_cast h.ne'); constructor
  · (have e : ∀ s : ℂ, a₂ * s ^ 2 + a₁ * s + a₀ = 0 ↔ s ^ 2 + (a₁ / a₂ : ℝ) * s + (a₀ / a₂ : ℝ) = 0 := fun s => by rw [show (a₂ : ℂ) * s ^ 2 + a₁ * s + a₀ = a₂ * (s ^ 2 + (a₁ / a₂ : ℝ) * s + (a₀ / a₂ : ℝ)) by push_cast; field_simp, mul_eq_zero_iff_left hc]); simp only [e]
    rw [kv, div_pos_iff_of_pos_right h, div_pos_iff_of_pos_right h]
  · intro z w H; have h0 := H 0; have h1 := H 1; constructor
    (rw [eq_div_iff hc]; linear_combination h1 - h0); (rw [eq_div_iff hc]; linear_combination -h0)
example := kriterij2 1 8 16 one_pos
/-- pomozno -/ theorem fM (b c d : ℝ) : 0 < (1 + |b| + |c| + |d|) ^ 3 + b * (1 + |b| + |c| + |d|) ^ 2 + c * (1 + |b| + |c| + |d|) + d := by
  have hb := neg_abs_le b; have hc := neg_abs_le c; have hd := neg_abs_le d; have b0 := abs_nonneg b; have c0 := abs_nonneg c; have d0 := abs_nonneg d; obtain ⟨M, hM⟩ : ∃ M, M = 1 + |b| + |c| + |d| := ⟨_, rfl⟩; rw [← hM]; have m1 : 1 ≤ M := by linarith
  (have e : M ^ 3 = M ^ 2 + |b| * M ^ 2 + |c| * M ^ 2 + |d| * M ^ 2 := by rw [pow_succ]; nth_rewrite 2 [hM]; ring); have m2 : M ≤ M ^ 2 := by nlinarith
  (have t1 : -|b| * M ^ 2 ≤ b * M ^ 2 := mul_le_mul_of_nonneg_right hb (by positivity)); have t2 : -|c| * M ≤ c * M := mul_le_mul_of_nonneg_right hc (by linarith)
  ((have t3 : |c| * M ≤ |c| * M ^ 2 := mul_le_mul_of_nonneg_left m2 c0); have t4 : |d| * 1 ≤ |d| * M ^ 2 := mul_le_mul_of_nonneg_left (by linarith) d0); linarith
/-- pomozno -/ theorem kub (b c d : ℝ) : ∃ r p q : ℝ, b = p - r ∧ c = q - p * r ∧ d = -(q * r) := by
  (have h1 := fM b c d; have h2 := fM (-b) c (-d); rw [abs_neg, abs_neg] at h2; have hc : Continuous fun x : ℝ => x ^ 3 + b * x ^ 2 + c * x + d := by fun_prop); obtain ⟨r, hr⟩ := mem_range_of_exists_le_of_exists_ge hc (c := 0) ⟨-(1 + |b| + |c| + |d|), by nlinarith⟩ ⟨_, h1.le⟩
  exact ⟨r, b + r, c + (b + r) * r, by ring, by ring, by linear_combination hr⟩
/-- Hurwitzev kriterij za tretji red (a₃ > 0): vse ničle imajo negativen realni del natanko tedaj, ko so koeficienti pozitivni in je a₂a₁ > a₃a₀.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#hurwitz
besedilo: »$$a_2 a_1 > a_3 a_0$$« -/
theorem hurwitz (a₃ a₂ a₁ a₀ : ℝ) (h : 0 < a₃) : (∀ s : ℂ, a₃ * s ^ 3 + a₂ * s ^ 2 + a₁ * s + a₀ = 0 → s.re < 0) ↔ (0 < a₂ ∧ 0 < a₁ ∧ 0 < a₀) ∧ a₃ * a₀ < a₂ * a₁ := by
  (obtain ⟨r, p, q, e1, e2, e3⟩ := kub (a₂ / a₃) (a₁ / a₃) (a₀ / a₃); have f2 : a₂ = a₃ * (p - r) := by rw [← e1]; field_simp); have f1 : a₁ = a₃ * (q - p * r) := by rw [← e2]; field_simp
  (have f0 : a₀ = a₃ * -(q * r) := by rw [← e3]; field_simp); have hc : (a₃ : ℂ) ≠ 0 := by exact_mod_cast h.ne'
  have k : ∀ s : ℂ, a₃ * s ^ 3 + a₂ * s ^ 2 + a₁ * s + a₀ = 0 ↔ s = r ∨ s ^ 2 + p * s + q = 0 := fun s => by rw [show (a₃ : ℂ) * s ^ 3 + a₂ * s ^ 2 + a₁ * s + a₀ = a₃ * ((s - r) * (s ^ 2 + p * s + q)) by rw [f2, f1, f0]; push_cast; ring, mul_eq_zero_iff_left hc, mul_eq_zero, sub_eq_zero]
  have K : (∀ s : ℂ, a₃ * s ^ 3 + a₂ * s ^ 2 + a₁ * s + a₀ = 0 → s.re < 0) ↔ r < 0 ∧ 0 < p ∧ 0 < q := by
    rw [← kv]; exact ⟨fun H => ⟨by simpa using H r ((k _).mpr (Or.inl rfl)), fun s hs => H s ((k s).mpr (Or.inr hs))⟩, fun H s hs => by
      rcases (k s).mp hs with e | e
      · rw [e]; simpa using H.1
      · exact H.2 s e⟩
  rw [K, f2, f1, f0, mul_pos_iff_of_pos_left h, mul_pos_iff_of_pos_left h, mul_pos_iff_of_pos_left h, show a₃ * (a₃ * -(q * r)) < a₃ * (p - r) * (a₃ * (q - p * r)) ↔ 0 < a₃ ^ 2 * (p * (q - p * r + r ^ 2)) from ⟨fun h => by nlinarith, fun h => by nlinarith⟩, mul_pos_iff_of_pos_left (by positivity)]
  constructor
  · rintro ⟨hr, hp, hq⟩; have h1 := mul_pos hq (neg_pos.mpr hr); have h2 := mul_pos hp (neg_pos.mpr hr); exact ⟨⟨by linarith, by linarith, by linarith⟩, mul_pos hp (by nlinarith)⟩
  · (rintro ⟨⟨h2, h1, h0⟩, h3⟩; have hp : 0 < p := (pos_iff_pos_of_mul_pos h3).mpr (by nlinarith [sq_nonneg r])); have hr : r < 0 := by (by_contra hr; have hr := not_lt.mp hr; have hq : 0 < q := by nlinarith [mul_nonneg hp.le hr]); nlinarith [mul_nonneg hq.le hr]
    exact ⟨hr, hp, by nlinarith⟩
example := hurwitz 1 7 10 10 one_pos

/-! ## Vezave blokov -/
/-- Zaporedna vezava.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#zaporedno
besedilo: »**zaporedno:** $Y = G_2 (G_1 U)$, zato je $G = G_1 G_2$;« -/
theorem zaporedno (G₁ G₂ U Y : ℂ) (h : Y = G₂ * (G₁ * U)) (hU : U ≠ 0) : Y / U = G₁ * G₂ := by rw [h]; field_simp
example := zaporedno 2 3 1 6 (by norm_num) one_ne_zero
/-- Vzporedna vezava.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#vzporedno
besedilo: »**vzporedno:** $Y = G_1 U + G_2 U$, zato je $G = G_1 + G_2$.« -/
theorem vzporedno (G₁ G₂ U Y : ℂ) (h : Y = G₁ * U + G₂ * U) (hU : U ≠ 0) : Y / U = G₁ + G₂ := by rw [h]; field_simp
example := vzporedno 2 3 1 5 (by norm_num) one_ne_zero
/-- Negativna povratna zveza: iz E = R − HY in Y = GE sledi (1 + GH)Y = GR; ko 1 + GH ≠ 0 in R ≠ 0, je Y/R = G/(1 + GH), in to je edini tak Y.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#povratna-zveza
besedilo: »Naj bo $R$ želena vrednost, $E = R - HY$ razlika in $Y = GE$. Vstavimo in izrazimo $Y$: $(1 + GH)Y = GR$. **Negativna povratna zveza** ima torej prenosno funkcijo« -/
theorem povratna (G H R Y : ℂ) (h : 1 + G * H ≠ 0) (hR : R ≠ 0) : (Y = G * (R - H * Y) ↔ (1 + G * H) * Y = G * R) ∧ (Y = G * (R - H * Y) ↔ Y / R = G / (1 + G * H)) := by
  ((have e : Y = G * (R - H * Y) ↔ (1 + G * H) * Y = G * R := ⟨fun e => by linear_combination e, fun e => by linear_combination e⟩); refine ⟨e, ?_⟩); rw [e, div_eq_div_iff hR h, mul_comm]
example := povratna 2 1 1 0 (by norm_num) one_ne_zero
/-- Prenosna funkcija negativne povratne zveze Y/R = G/(1 + GH).
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#zaprta-zanka
besedilo: »$$\frac{Y(s)}{R(s)} = \frac{G(s)}{1 + G(s)H(s)}$$« -/
theorem zanka (G H R Y : ℂ) (h : 1 + G * H ≠ 0) (hR : R ≠ 0) (hY : Y = G * (R - H * Y)) : Y / R = G / (1 + G * H) := (povratna G H R Y h hR).2.mp hY
example := zanka 1 0 1 1 (by norm_num) one_ne_zero (by norm_num)
/-- Karakteristična enačba: za G = B/A in H = N/D (AD ≠ 0 v točki s) je 1 + GH = 0 natanko tam, kjer je ničla imenovalec zaprte zanke AD + BN; poli zato niso poli G.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#karakteristicna-enacba
besedilo: »Poli zaprte zanke so rešitve **karakteristične enačbe** $1 + GH = 0$, ne poli $G$.« -/
theorem karakteristicna (A B N D : ℂ) (hA : A ≠ 0) (hD : D ≠ 0) : (1 + B / A * (N / D) = 0 ↔ A * D + B * N = 0) ∧ B / A / (1 + B / A * (N / D)) = B * D / (A * D + B * N) := by
  (((have e : 1 + B / A * (N / D) = (A * D + B * N) / (A * D) := by field_simp); rw [e]); (refine ⟨by rw [div_eq_zero_iff, or_iff_left (mul_ne_zero hA hD)], ?_⟩); rcases eq_or_ne (A * D + B * N) 0 with h | h); (simp [h]); (field_simp)
example := karakteristicna 1 1 1 1 one_ne_zero one_ne_zero
/-- Povratna zveza pole premakne: poli zanke z G = B/A in H = 1 rešijo A + B = 0; stabilen sistem 1/(s + 1)³ z ojačenjem 10 postane nestabilen, 20/(0,4s + 1) z 0,15 pa hitrejši (glej motor).
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#povratna-zveza-povzetek
besedilo: »**Povratna zveza** pole premakne na rešitve enačbe $1 + GH = 0$.« -/
theorem premik_polov : (∀ s : ℂ, (s + 1) ^ 3 = 0 → s.re < 0) ∧ (∃ s : ℂ, s + 1 ≠ 0 ∧ 1 + 10 / (s + 1) ^ 3 * 1 = 0 ∧ 0 < s.re) ∧ ∀ A B : ℂ, A ≠ 0 → (1 + B / A * 1 = 0 ↔ A + B = 0) := by
  refine ⟨fun s hs => ?_, ?_, fun A B h => by rw [mul_one, one_add_div h, div_eq_zero_iff, or_iff_left h]⟩
  · rw [eq_neg_of_add_eq_zero_left (pow_eq_zero_iff three_ne_zero |>.mp hs)]; simp
  · by_contra H; push Not at H; have := (hurwitz 1 3 3 11 one_pos).mp fun s hs => ?_
    · norm_num at this
    · (have n : s + 1 ≠ 0 := fun e => by rw [eq_neg_of_add_eq_zero_left e] at hs; norm_num at hs); have h2 := H s n (by rw [mul_one, one_add_div (pow_ne_zero _ n), div_eq_zero_iff]; left; push_cast at hs; linear_combination hs)
      (refine lt_of_le_of_ne h2 fun e => ?_); have hs' : s = s.im * Complex.I := by conv_lhs => rw [← Complex.re_add_im s, e]; simp
      ((rw [hs'] at hs; have r := congrArg Complex.re hs; have i := congrArg Complex.im hs; simp [pow_succ] at r i; have : s.im * (s.im ^ 2 - 3) = 0 := by linear_combination -i); rcases mul_eq_zero.mp this with h | h); (rw [h] at r; norm_num at r); (nlinarith)
example := premik_polov.1 (-1) (by norm_num)
example := premik_polov.2.2 1 1 one_ne_zero
/-- pomozno -/ theorem exB {x l u : ℝ} (k : ℕ) (h0 : 0 ≤ x) (h1 : x ≤ 1) (hl : 0 < l) (h2 : l * (∑ i ∈ Finset.range 10, x ^ i / i ! + x ^ 10 * 11 / (10 ! * 10)) ^ k < 1) (h3 : 1 < u * (∑ i ∈ Finset.range 10, x ^ i / i !) ^ k) : l < exp (-(k * x)) ∧ exp (-(k * x)) < u := by
  (have b := exR h0 h1 k; have p := exp_pos (k * x); have hu : 0 < u := by (by_contra hu; have : u * (∑ i ∈ Finset.range 10, x ^ i / i !) ^ k ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (not_lt.mp hu) (pow_nonneg (Finset.sum_nonneg fun i _ => by positivity) _)); linarith); rw [Real.exp_neg]
  constructor; (rw [lt_inv_comm₀ hl p, ← one_div, lt_div_iff₀ hl]; nlinarith); (rw [inv_lt_comm₀ p hu, ← one_div, div_lt_iff₀ hu]; nlinarith)
/-- pomozno -/ theorem eph : 0.20787 < exp (-(π / 2)) ∧ exp (-(π / 2)) < 0.20789 := by
  have a := Real.pi_gt_d6; have b := Real.pi_lt_d6; have c := (exB (x := 0.7854) (l := 0.20787) (u := 1) 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num [Finset.sum_range_succ, Nat.factorial]) (by norm_num [Finset.sum_range_succ, Nat.factorial])).1
  (have d := (exB (x := 0.785398) (l := 0.1) (u := 0.20789) 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num [Finset.sum_range_succ, Nat.factorial]) (by norm_num [Finset.sum_range_succ, Nat.factorial])).2); push_cast at c d
  exact ⟨c.trans (exp_lt_exp.mpr (by linarith)), (exp_lt_exp.mpr (by linarith)).trans d⟩
/-- pomozno -/ theorem ep : 0.0432 < exp (-π) ∧ exp (-π) < 0.0433 := by
  ((have h : exp (-π) = exp (-(π / 2)) ^ 2 := by rw [← Real.exp_nat_mul]; congr 1; push_cast; ring); rw [h]); constructor <;> nlinarith [eph.1, eph.2]
/-- Motor 20/(0,4s + 1) z ojačevalnikom 0,15 v zanki s H = 1: karakteristična enačba 0,4s + 1 + 0,15 · 20 = 0 ima edino rešitev −10, časovna konstanta zanke je 0,1 = 0,4/4, statično ojačenje 3/4.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#motor-v-zanki
besedilo: »Karakteristična enačba je $0{,}4s + 1 + 0{,}15 \cdot 20 = 0$, torej $0{,}4s + 4 = 0$ in $s = -10\,\mathrm{s^{-1}}$. Časovna konstanta pade z $0{,}4\,\mathrm{s}$ na $0{,}1\,\mathrm{s}$.« -/
theorem motor_zanka : (∀ s : ℂ, 0.4 * s + 1 + 0.15 * 20 = 0 ↔ s = -10) ∧ (∀ s : ℝ, 0.4 * s + 1 ≠ 0 → 0.15 * (20 / (0.4 * s + 1)) / (1 + 0.15 * (20 / (0.4 * s + 1)) * 1) = 3 / 4 / (0.1 * s + 1)) ∧ (0.4 / 0.1 : ℝ) = 4 ∧ (3 / 4 / (0.1 * 0 + 1) : ℝ) = 3 / 4 ∧ ∀ r : ℝ, r ≠ 0 → 3 / 4 * r ≠ r := by
  (refine ⟨fun s => ⟨fun h => by linear_combination (2.5 : ℂ) * h, fun h => by rw [h]; norm_num⟩, fun s h => ?_, by norm_num, by norm_num, fun r hr h => hr (by linarith)⟩); have e : 1 + 0.15 * (20 / (0.4 * s + 1)) * 1 = 4 * (0.1 * s + 1) / (0.4 * s + 1) := by field_simp; ring
  rw [e]; rcases eq_or_ne (0.1 * s + 1) 0 with k | k; (simp [k]); (field_simp; norm_num)
example := motor_zanka.2.1 1 (by norm_num)
example := motor_zanka.2.2.2.2 1 one_ne_zero
/-- Želena vrednost ni dosežena: odziv zanke T y' + y = K_r K(r − y) na r ≠ 0 gre proti 3r/4 s časovno konstanto 0,1.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#motor-napaka
besedilo: »Motor s prenosno funkcijo $\dfrac{20}{0{,}4s + 1}$ zapreš v povratno zvezo s $H = 1$ in ojačevalnikom $K_r = 0{,}15$ pred motorjem.« -/
theorem motor_odziv (r : ℝ) (y : ℝ → ℝ) (h0 : y 0 = 0) (h : ∀ t ≥ 0, ∃ v, HasDerivWithinAt y v (Ici 0) t ∧ 0.4 * v + y t = 20 * (0.15 * (r - y t))) : (∀ t ≥ 0, y t = 3 / 4 * r * (1 - exp (-(t / 0.1)))) ∧ Tendsto y atTop (𝓝 (3 / 4 * r)) := by
  (have o : Odziv1 0.4 4 3 (fun _ => r) y := ⟨h0, fun t ht => by obtain ⟨v, hv, e⟩ := h t ht; exact ⟨v, hv, by linarith⟩⟩); have k := (eno1 (by norm_num) (st1 3 r (by norm_num) (by norm_num))).mp o
  (have k' : ∀ t ≥ 0, y t = 3 / 4 * r * (1 - exp (-(t / 0.1))) := fun t ht => by rw [k t ht, show -(4 / 0.4) * t = -(t / 0.1) by norm_num; ring]; ring); refine ⟨k', ?_⟩
  ((have l := ((ex0 (p := -10) (by norm_num)).const_sub 1).const_mul (3 / 4 * r)); rw [sub_zero, mul_one] at l); refine l.congr' ?_; filter_upwards [eventually_ge_atTop 0] with t ht; rw [k' t ht, show -(t / 0.1) = -10 * t by norm_num; ring]
example := motor_odziv 0 (fun _ => 0) rfl fun t _ => ⟨0, hasDerivWithinAt_const _ _ _, by norm_num⟩

/-! ## Primer 1: grelnik vode -/
/-- Podatki grelnika pri specifični toploti vode 4200 J/(kg K) in 1 kg na liter: C = 50 · 4,2 = 210 kJ/K, odtok 1 l/min odnaša h = 4200/60 = 70 W/K; bilanca C ϑ' = P − h ϑ je C ϑ' + h ϑ = P.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#primer1-podatki
besedilo: »Njena toplotna kapaciteta je $C = 210\,\mathrm{kJ/K}$ (toliko toplote jo segreje za $1\,\mathrm{K}$). Vsako minuto priteče $1\,\mathrm{l}$ vode s temperaturo okolice, prav toliko segrete odteče. Odtok zato odnaša $h = 70\,\mathrm{W}$ na vsak kelvin razlike do okolice. Za temperaturno razliko do okolice $\vartheta$ velja $C\vartheta' + h\vartheta = P$« -/
theorem grelnik_podatki : (50 * 4.2 : ℝ) = 210 ∧ (1 / 60 * 4200 : ℝ) = 70 ∧ ∀ C h P θ θ' : ℝ, C * θ' = P - h * θ ↔ C * θ' + h * θ = P := by refine ⟨by norm_num, by norm_num, fun C h P θ θ' => eq_sub_iff_add_eq⟩
/-- Enačba C ϑ' + h ϑ = P₀ ima iz ničelnega začetnega stanja edini odziv K P₀(1 − e^(−t/T)) s K = 1/h in T = C/h.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#primer1-formula
besedilo: »$G(s) = \dfrac{K}{Ts + 1}$, $\quad \vartheta(t) = K P_0\left(1 - e^{-t/T}\right)$« -/
theorem grelnik_formula (C h P₀ : ℝ) (hC : 0 < C) (hh : 0 < h) (θ : ℝ → ℝ) : Odziv1 C h 1 (fun _ => P₀) θ ↔ ∀ t ≥ 0, θ t = 1 / h * P₀ * (1 - exp (-(t / (C / h)))) := by
  (rw [eno1 hC.ne' (st1 1 P₀ hC.ne' hh.ne')]; refine forall₂_congr fun t _ => ?_); rw [show -(h / C) * t = -(t / (C / h)) by field_simp, show 1 * P₀ / h = 1 / h * P₀ by ring]
example := grelnik_formula 210000 70 2800 (by norm_num) (by norm_num) fun _ => 0
/-- Prenosna funkcija grelnika 1/(Cs + h) v standardni obliki.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#primer1-prenosna
besedilo: »Odvod nadomestimo z množenjem s $s$ in delimo s $h$, da dobimo standardno obliko: $G(s) = \dfrac{1/h}{(C/h)s + 1}$.« -/
theorem grelnik_prenosna (C h s : ℝ) (hh : 0 < h) (Θ P : ℝ) (e : C * (s * Θ) + h * Θ = P) (hP : P ≠ 0) : Θ / P = 1 / h / (C / h * s + 1) := by
  ((have k : C / h * s + 1 = (C * s + h) / h := by field_simp); have q : (C * s + h) * Θ = P := by linarith); (have n : C * s + h ≠ 0 := fun z => hP (by rw [← q, z, zero_mul])); rw [k, ← q]
  (have : Θ ≠ 0 := fun z => hP (by rw [← q, z, mul_zero])); field_simp
example := grelnik_prenosna 210000 70 1 (by norm_num) 1 210070 (by norm_num) (by norm_num)
/-- Ojačenje in časovna konstanta grelnika.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#primer1-k-in-t
besedilo: »Preberemo $K = 1/70 \approx 0{,}0143$ (v $\mathrm{K/W}$) in $T = 210\,000/70 = 3000$ (v sekundah, torej $50$ minut).« -/
theorem grelnik_KT : |(1 / 70 : ℝ) - 0.0143| < 0.00005 ∧ (210000 / 70 : ℝ) = 3000 ∧ (3000 / 60 : ℝ) = 50 := by refine ⟨by rw [abs_lt]; constructor <;> norm_num, by norm_num, by norm_num⟩
/-- Edini pol grelnika je −1/3000 < 0, zato končna vrednost obstaja in je lim sY(s) za vsako moč P₀.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#primer1-pol
besedilo: »Pol je $p = -1/3000$ (v $\mathrm{s^{-1}}$). Je negativen, sistem je stabilen, zato smemo uporabiti izrek o končni vrednosti.« -/
theorem grelnik_pol (P₀ : ℝ) : (∀ s : ℂ, 3000 * s + 1 = 0 ↔ s = ((-1 / 3000 : ℝ) : ℂ)) ∧ (-1 / 3000 : ℝ) < 0 ∧ ∃ l, Tendsto (fun t => 1 / 70 * P₀ * (1 - exp (-(t / 3000)))) atTop (𝓝 l) ∧ Tendsto (fun s : ℝ => s * (1 / 70 / (3000 * s + 1) * (P₀ / s))) (𝓝[≠] 0) (𝓝 l) := by
  refine ⟨fun s => ⟨fun h => by push_cast; linear_combination (1 / 3000 : ℂ) * h, fun h => by rw [h]; push_cast; ring⟩, by norm_num, 1 / 70 * P₀, ?_, ?_⟩
  · (have := ((ex0 (p := -(1 / 3000)) (by norm_num)).const_sub 1).const_mul (1 / 70 * P₀)); rw [sub_zero, mul_one] at this
    exact this.congr fun t => by congr 3; ring
  · (have c : Tendsto (fun s : ℝ => 1 / 70 / (3000 * s + 1) * P₀) (𝓝 0) (𝓝 (1 / 70 / (3000 * 0 + 1) * P₀)) := (tendsto_const_nhds.div ((tendsto_id.const_mul 3000).add_const 1) (by norm_num)).mul_const _); rw [mul_zero, zero_add, div_one] at c
    refine (c.mono_left nhdsWithin_le_nhds).congr' ?_; filter_upwards [self_mem_nhdsWithin] with s hs; have : s ≠ 0 := hs; rw [mul_left_comm, mul_div_cancel₀ _ this]
/-- Končna razlika temperature.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#primer1-koncna
besedilo: »Končna razlika: $G(0)\,P_0 = 2800/70 = 40$ (v kelvinih).« -/
theorem grelnik_koncna : (1 / 70 / (3000 * 0 + 1) * 2800 : ℝ) = 2800 / 70 ∧ (2800 / 70 : ℝ) = 40 := by norm_num
/-- pomozno -/ theorem t95 (A t : ℝ) (hA : 0 < A) : A * (1 - exp (-(t / 3000))) = 0.95 * A ↔ t = 3000 * Real.log 20 := by (have k := podvojena.2.2.1 3000 A 1 t (by norm_num) hA one_pos); rwa [mul_one] at k
/-- Čas do 95 % končne vrednosti: e^(−t/T) = 0,05 natanko pri t = 3000 ln 20 ≈ 8987, kar je blizu 3T = 9000.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#primer1-cas
besedilo: »Do cilja manjka še $5\,\%$, torej je $e^{-t/T} = 0{,}05$. Sledi $t_{95} = 3000\ln 20 \approx 8987$ sekund. To je pričakovanih $3T$.« -/
theorem grelnik_cas (t : ℝ) : (40 * (1 - exp (-(t / 3000))) = 0.95 * 40 ↔ exp (-(t / 3000)) = 0.05) ∧ (exp (-(t / 3000)) = 0.05 ↔ t = 3000 * Real.log 20) ∧
    |3000 * Real.log 20 - 8987| < 0.5 ∧ |3000 * Real.log 20 - 3 * 3000| < 15 := by
  (have a : 40 * (1 - exp (-(t / 3000))) = 0.95 * 40 ↔ exp (-(t / 3000)) = 0.05 := ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩); have b := ln20
  exact ⟨a, by rw [← a, t95 40 t (by norm_num)], by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith⟩
/-- Odgovor: 40 K, približno 150 minut; pri moči P > 2800 W je končna razlika P/70 višja, čas do 95 % pa enak.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#primer1-odgovor
besedilo: »Odgovor: voda se ustali $40\,\mathrm{K}$ nad okolico, $95\,\%$ te razlike doseže po približno $150$ minutah. Močnejši grelnik bi dal višjo končno temperaturo, časovna konstanta $50$ minut pa bi ostala.« -/
theorem grelnik_odgovor : (2800 / 70 : ℝ) = 40 ∧ |3000 * Real.log 20 / 60 - 150| < 0.5 ∧ ∀ P > (2800 : ℝ), 40 < P / 70 ∧ ∀ t, P / 70 * (1 - exp (-(t / 3000))) = 0.95 * (P / 70) ↔ t = 3000 * Real.log 20 := by
  have b := ln20; refine ⟨by norm_num, by rw [abs_lt]; constructor <;> linarith, fun P hP => ⟨by linarith, fun t => t95 _ t (by linarith)⟩⟩
example := grelnik_odgovor.2.2 3000 (by norm_num)

/-! ## Primer 2: pogona -/
/-- Umiritveni čas prvega reda: T ln 50 je najmanjši čas, od katerega naprej hitrost ostane v pasu 2 % okoli končne vrednosti ω_k = K u₀.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#primer2-formula
besedilo: »$\omega_k = K u_0$, $\quad t_{2\%} = T\ln 50$« -/
theorem umiritveni (T K u₀ ωk : ℝ) (hT : 0 < T) (hω : 0 < ωk) (e : ωk = K * u₀) : IsLeast {t : ℝ | ∀ τ ≥ t, |K * u₀ * (1 - exp (-(τ / T))) - ωk| ≤ 0.02 * ωk} (T * Real.log 50) := by
  have k : ∀ τ, |K * u₀ * (1 - exp (-(τ / T))) - ωk| ≤ 0.02 * ωk ↔ T * Real.log 50 ≤ τ := fun τ => by
    rw [← e, show ωk * (1 - exp (-(τ / T))) - ωk = -(ωk * exp (-(τ / T))) by ring, abs_neg, abs_of_pos (by positivity), mul_comm, mul_le_mul_iff_left₀ hω,
      show (0.02 : ℝ) = exp (-Real.log 50) by rw [Real.exp_neg, Real.exp_log (by norm_num)]; norm_num, Real.exp_le_exp, neg_le_neg_iff, le_div_iff₀ hT, mul_comm]
  exact ⟨fun τ hτ => (k τ).mpr hτ, fun t ht => (k t).mp (ht t le_rfl)⟩
example := umiritveni 0.4 20 6 120 (by norm_num) (by norm_num) (by norm_num)
/-- Čakanje do pasu 2 % okoli 120 rad/s pri pogonih A (20/(0,4s + 1)) in B (10/(0,1s + 1)).
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#primer2-podatki
besedilo: »Pogona iz uvoda imata prenosni funkciji $G_A(s) = \dfrac{20}{0{,}4s + 1}$ in $G_B(s) = \dfrac{10}{0{,}1s + 1}$ (hitrost v $\mathrm{rad/s}$, napetost v $\mathrm{V}$). Robot po vsakem zagonu čaka, da se hitrost ustali v pasu $2\,\%$ okoli $120\,\mathrm{rad/s}$.« -/
theorem primer2_podatki : IsLeast {t : ℝ | ∀ τ ≥ t, |20 * 6 * (1 - exp (-(τ / 0.4))) - 120| ≤ 0.02 * 120} (0.4 * Real.log 50) ∧ IsLeast {t : ℝ | ∀ τ ≥ t, |10 * 12 * (1 - exp (-(τ / 0.1))) - 120| ≤ 0.02 * 120} (0.1 * Real.log 50) :=
  ⟨umiritveni 0.4 20 6 120 (by norm_num) (by norm_num) (by norm_num), umiritveni 0.1 10 12 120 (by norm_num) (by norm_num) (by norm_num)⟩
/-- Napetosti.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#primer2-napetosti
besedilo: »Napetosti: $u_A = 120/20 = 6$ in $u_B = 120/10 = 12$ (v voltih).« -/
theorem primer2_napetosti (uA uB : ℝ) : (20 * uA = 120 ↔ uA = 6) ∧ (10 * uB = 120 ↔ uB = 12) ∧ (120 / 20 : ℝ) = 6 ∧ (120 / 10 : ℝ) = 12 := by refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num⟩
/-- Umiritvena časa iz e^(−t/T) = 0,02.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#primer2-casa
besedilo: »Umiritvena časa iz $e^{-t/T} = 0{,}02$: $t_A = 0{,}4 \cdot \ln 50 \approx 1{,}565$ in $t_B = 0{,}1 \cdot \ln 50 \approx 0{,}391$ (v sekundah).« -/
theorem primer2_casa : (∀ T t : ℝ, 0 < T → (exp (-(t / T)) = 0.02 ↔ t = T * Real.log 50)) ∧ |0.4 * Real.log 50 - 1.565| < 0.0005 ∧ |0.1 * Real.log 50 - 0.391| < 0.0005 := by
  (have b := ln50; refine ⟨fun T t hT => ?_, by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith⟩); rw [show (0.02 : ℝ) = exp (-Real.log 50) by rw [Real.exp_neg, Real.exp_log (by norm_num)]; norm_num, Real.exp_eq_exp, neg_inj, div_eq_iff hT.ne', mul_comm]
example := primer2_casa.1 0.4 1 (by norm_num)
/-- Prihranek časa pri enem zagonu.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#primer2-prihranek-casa
besedilo: »Pogon B prihrani pri zagonu $0{,}3 \cdot \ln 50 \approx 1{,}174$ sekunde, ker se odštejeta časovni konstanti.« -/
theorem primer2_prihranek : 0.4 * Real.log 50 - 0.1 * Real.log 50 = 0.3 * Real.log 50 ∧ |0.3 * Real.log 50 - 1.174| < 0.0005 := by have b := ln50; exact ⟨by ring, by rw [abs_lt]; constructor <;> linarith⟩
/-- Dnevni prihranek z zaokroženim časom; z nezaokroženim je 6 ln 50 ≈ 23,47.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#primer2-dnevni
besedilo: »Dnevni prihranek: $2000 \cdot 1{,}174 \cdot 0{,}01 = 23{,}48$ evra.« -/
theorem primer2_dnevni : (2000 * 1.174 * 0.01 : ℝ) = 23.48 ∧ |2000 * (0.3 * Real.log 50) * 0.01 - 23.47| < 0.005 := by have b := ln50; exact ⟨by norm_num, by rw [abs_lt]; constructor <;> linarith⟩
/-- Število dni.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#primer2-dnevi
besedilo: »Razlika cen je $900$ evrov, zato je $n = 900/23{,}48 \approx 38{,}3$.« -/
theorem primer2_dnevi : (1500 - 600 : ℝ) = 900 ∧ |(900 / 23.48 : ℝ) - 38.3| < 0.05 := by refine ⟨by norm_num, by rw [abs_lt]; constructor <;> norm_num⟩
/-- Odgovor: 39. dan je prvi, ko skupni prihranek (nezaokrožen, 2000 · 0,3 ln 50 · 0,01 na dan) doseže 900 evrov.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#primer2-odgovor
besedilo: »Odgovor: pogona potrebujeta $6\,\mathrm{V}$ in $12\,\mathrm{V}$; dražji pogon B se povrne v 39. delovnem dnevu.« -/
theorem primer2_odgovor : (20 * 6 : ℝ) = 120 ∧ (10 * 12 : ℝ) = 120 ∧ IsLeast {n : ℕ | (1500 - 600 : ℝ) ≤ n * (2000 * (0.3 * Real.log 50) * 0.01)} 39 := by
  have b := ln50; refine ⟨by norm_num, by norm_num, ?_, fun n hn => ?_⟩
  · simp only [mem_ofPred_eq]; push_cast; linarith
  · (by_contra h; have h2 : (n : ℝ) ≤ 38 := by exact_mod_cast (by omega : n ≤ 38)); have : (1500 - 600 : ℝ) ≤ n * (2000 * (0.3 * Real.log 50) * 0.01) := hn
    (have h3 : (n : ℝ) * (2000 * (0.3 * Real.log 50) * 0.01) ≤ 38 * (2000 * (0.3 * Real.log 50) * 0.01) := mul_le_mul_of_nonneg_right h2 (by linarith)); linarith

/-! ## Primer 3: miza merilnega stroja -/
/-- pomozno -/ theorem skal {a b c k : ℝ} (ha : a ≠ 0) (u y : ℝ → ℝ) : Odziv2 a b c k u y ↔ Odziv2 1 (b / a) (c / a) (k / a) u y := by
  (unfold Odziv2; refine and_congr_right fun _ => exists_congr fun v => and_congr_right fun _ => forall₂_congr fun t _ => and_congr_right fun _ => exists_congr fun w => and_congr_right fun _ => ?_); constructor <;> intro h
  (field_simp; linarith); (field_simp at h; linarith)
/-- Masa z dušilnikom m x'' + d x' + k x = F₀ (d² < 4mk), σ = d/(2m), ω_d = √(k/m − σ²): odziv iz mirovanja, čas in višina prvega vrha.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#primer3-formula
besedilo: »$m x'' + d x' + k x = F$, $\quad M_p = e^{-\pi\sigma/\omega_d}$, $\quad t_p = \dfrac{\pi}{\omega_d}$« -/
theorem miza_formula (m d k F₀ σ ωd : ℝ) (hm : 0 < m) (hd : 0 < d) (hF : 0 < F₀) (h : d ^ 2 < 4 * m * k) (hσ : σ = d / (2 * m)) (hω : ωd = √(k / m - σ ^ 2)) (x : ℝ → ℝ) (hx : Odziv2 m d k 1 (fun _ => F₀) x) :
    (∀ t ≥ 0, x t = F₀ / k * (1 - exp (-σ * t) * (cos (ωd * t) + σ / ωd * sin (ωd * t)))) ∧ IsMaxOn x (Ici 0) (π / ωd) ∧ (x (π / ωd) - F₀ / k) / (F₀ / k) = exp (-π * σ / ωd) := by
  (have hk : 0 < k := by nlinarith [sq_nonneg d]); have p : 0 < k / m - σ ^ 2 := by (rw [hσ, show k / m - (d / (2 * m)) ^ 2 = (4 * m * k - d ^ 2) / (4 * m ^ 2) by field_simp; ring]); exact div_pos (by linarith) (by positivity)
  (have w0 : 0 < ωd := by rw [hω]; exact Real.sqrt_pos.mpr p); have e : k / m = σ ^ 2 + ωd ^ 2 := by rw [hω, Real.sq_sqrt p.le]; ring
  (have s0 : 0 < σ := by rw [hσ]; positivity); rw [skal hm.ne', e, show d / m = 2 * σ by rw [hσ]; field_simp, od2 _ _ s0.le w0.ne', ← e, show 1 / m * F₀ / (k / m) = F₀ / k by field_simp] at hx
  ((have A : 0 < F₀ / k := by positivity); have t0 : 0 ≤ π / ωd := by positivity); refine ⟨hx, fun t ht => ?_, ?_⟩
  (have := (cas_vrha (F₀ / k) σ ωd A s0.le w0).2 ht; simp only [mem_ofPred_eq] at this ⊢; rw [hx t ht, hx _ t0]; exact this); ((rw [hx _ t0, mul_div_cancel₀ _ w0.ne', Real.cos_pi, Real.sin_pi, show -σ * (π / ωd) = -π * σ / ωd by ring]); field_simp; ring)
/-- pomozno -/ theorem mz (x : ℝ → ℝ) : Odziv2 2 80 4000 1000 (fun _ => 20) x ↔ ∀ t ≥ 0, x t = 5 - exp (-20 * t) * (5 * cos (40 * t) + 2.5 * sin (40 * t)) := by
  (rw [skal two_ne_zero, show (80 / 2 : ℝ) = 2 * 20 by norm_num, show (4000 / 2 : ℝ) = 20 ^ 2 + 40 ^ 2 by norm_num, od2 _ _ (by norm_num) (by norm_num)]); refine forall₂_congr fun t _ => ?_
  rw [show (1000 / 2 * 20 / (20 ^ 2 + 40 ^ 2) : ℝ) = 5 by norm_num, show (20 / 40 : ℝ) = 0.5 by norm_num]; ring_nf
/-- pomozno -/ theorem mz1 : Odziv2 2 80 4000 1 (fun _ => 20) (fun t => (5 - exp (-20 * t) * (5 * cos (40 * t) + 2.5 * sin (40 * t))) / 1000) := by
  (obtain ⟨h0, v, v0, H⟩ := (mz _).mpr fun t _ => rfl); refine ⟨by simp only [h0, zero_div], fun t => v t / 1000, by simp only [v0, zero_div], fun t ht => ⟨(H t ht).1.div_const 1000, ?_⟩⟩
  obtain ⟨w, hw, e⟩ := (H t ht).2; exact ⟨w / 1000, hw.div_const 1000, by linarith⟩
example := miza_formula 2 80 4000 20 (80 / (2 * 2)) (√(4000 / 2 - (80 / (2 * 2)) ^ 2)) (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl rfl _ mz1
/-- Prenosna funkcija mize.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#primer3-prenosna
besedilo: »(a) Transformacija da $(2s^2 + 80s + 4000)X = F$, zato je $G(s) = \dfrac{1}{2s^2 + 80s + 4000}$. Ulomek delimo z $2$: $G(s) = \dfrac{0{,}5}{s^2 + 40s + 2000}$.« -/
theorem miza_prenosna (s X F : ℝ) (hF : F ≠ 0) (e : 2 * (s ^ 2 * X) + 80 * (s * X) + 4000 * X = F) : (2 * s ^ 2 + 80 * s + 4000) * X = F ∧ X / F = 1 / (2 * s ^ 2 + 80 * s + 4000) ∧ 1 / (2 * s ^ 2 + 80 * s + 4000) = 0.5 / (s ^ 2 + 40 * s + 2000) := by
  ((have p : 0 < s ^ 2 + 40 * s + 2000 := by nlinarith [sq_nonneg (s + 20)]); have q : 2 * s ^ 2 + 80 * s + 4000 ≠ 0 := by linarith); refine ⟨by linarith, by rw [div_eq_div_iff hF q]; linarith, by rw [div_eq_div_iff q p.ne']; ring⟩
example := miza_prenosna 0 1 4000 (by norm_num) (by norm_num)
/-- Pola mize.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#primer3-pola
besedilo: »Imenovalec dopolnimo do kvadrata: dobimo $(s + 20)^2 + 1600$. Pola sta $p_{1,2} = -20 \pm 40\mathrm{j}$ (v $\mathrm{s^{-1}}$), torej $\sigma = 20$ in $\omega_d = 40$.« -/
theorem miza_pola (s : ℂ) : s ^ 2 + 40 * s + 2000 = (s + 20) ^ 2 + 1600 ∧ (s ^ 2 + 40 * s + 2000 = 0 ↔ s = -20 + 40 * Complex.I ∨ s = -20 - 40 * Complex.I) := by
  ((refine ⟨by ring, ?_⟩); have := kK 20 40 s); push_cast at this; rw [← this, show s ^ 2 + 2 * 20 * s + ((20 : ℂ) ^ 2 + 40 ^ 2) = s ^ 2 + 40 * s + 2000 by ring]
/-- Lastna frekvenca in razmernik dušenja (2ζω₀ = 40), ζ med 0 in 1.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#primer3-frekvenca
besedilo: »Lastna frekvenca je $\omega_0 = \sqrt{2000} \approx 44{,}72$, razmernik dušenja $\zeta = 20/44{,}72 \approx 0{,}447$. Ker je med $0$ in $1$, pričakujemo prenihaj.« -/
theorem miza_frekvenca (ω₀ ζ : ℝ) (h : 0 < ω₀) (h1 : ω₀ ^ 2 = 2000) (h2 : 2 * ζ * ω₀ = 40) : ω₀ = √2000 ∧ |ω₀ - 44.72| < 0.005 ∧ ζ = 20 / ω₀ ∧ |ζ - 0.447| < 0.0005 ∧ 0 < ζ ∧ ζ < 1 := by
  ((have a : 44.72 < ω₀ := by nlinarith); have b : ω₀ < 44.722 := by nlinarith); (have e : ζ = 20 / ω₀ := by field_simp; linarith); have c1 : 0.4471 < ζ := by rw [e, lt_div_iff₀ h]; linarith
  (have c2 : ζ < 0.4473 := by rw [e, div_lt_iff₀ h]; linarith); exact ⟨by rw [← h1, Real.sqrt_sq h.le], by rw [abs_lt]; constructor <;> linarith, e, by rw [abs_lt]; constructor <;> linarith, by linarith, by linarith⟩
example := miza_frekvenca (√2000) (20 / √2000) (by positivity) (by norm_num) (by field_simp; norm_num)
/-- Končni odmik.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#primer3-koncni
besedilo: »(b) Sistem je stabilen, zato končni odmik $G(0)\,F_0 = 20/4000 = 0{,}005$ (v metrih).« -/
theorem miza_koncni : (1 / (2 * 0 ^ 2 + 80 * 0 + 4000) * 20 : ℝ) = 20 / 4000 ∧ (20 / 4000 : ℝ) = 0.005 := by norm_num
/-- Prenihaj in čas vrha.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#primer3-prenihaj
besedilo: »Prenihaj: $M_p = e^{-\pi \cdot 20/40} \approx 0{,}208$. Vrh je ob $t_p = \pi/40 \approx 0{,}0785$ sekunde.« -/
theorem miza_prenihaj : |exp (-π * 20 / 40) - 0.208| < 0.0005 ∧ |π / 40 - 0.0785| < 0.00005 := by (have a := Real.pi_gt_d6; have b := Real.pi_lt_d6; rw [show -π * 20 / 40 = -(π / 2) by ring]); constructor <;> rw [abs_lt] <;> constructor <;> linarith [eph.1, eph.2]
/-- Višina vrha (v mm); tudi z nezaokroženim prenihajem je blizu 6,04.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#primer3-vrh
besedilo: »Višina vrha: $x_{max} = 5 \cdot (1 + 0{,}208) = 6{,}04$ (v milimetrih).« -/
theorem miza_vrh : (5 * (1 + 0.208) : ℝ) = 6.04 ∧ |5 * (1 + exp (-π * 20 / 40)) - 6.04| < 0.005 := by (rw [show -π * 20 / 40 = -(π / 2) by ring]); exact ⟨by norm_num, by rw [abs_lt]; constructor <;> linarith [eph.1, eph.2]⟩
/-- Odziv mize v milimetrih je edina rešitev enačbe 2x'' + 80x' + 4000x = 20 · 1000 iz mirovanja.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#primer3-odziv
besedilo: »V splošni odziv vstavimo $\sigma/\omega_d = 0{,}5$. V milimetrih je $x(t) = 5 - e^{-20t}(5\cos 40t$ $+\ 2{,}5\sin 40t)$.« -/
theorem miza_odziv (x : ℝ → ℝ) : (20 / 40 : ℝ) = 0.5 ∧ (Odziv2 2 80 4000 1000 (fun _ => 20) x ↔ ∀ t ≥ 0, x t = 5 - exp (-20 * t) * (5 * cos (40 * t) + 2.5 * sin (40 * t))) := ⟨by norm_num, mz x⟩
example := (miza_odziv _).2.mpr fun _ _ => rfl
/-- Kritični dušilnik: ζ = d/(2√(mk)) = 1 natanko pri d² = 4mk, kar da d = 2√8000 ≈ 178,9. Da je tak odziv najhitrejši brez prenihaja, pove izrek o mejnem odzivu.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#primer3-kriticni
besedilo: »Iz $d^2 = 4mk$ sledi $d_k = 2\sqrt{2 \cdot 4000} \approx 178{,}9$ (v $\mathrm{N\,s/m}$).« -/
theorem miza_kriticni (d : ℝ) (hd : 0 < d) : (d / (2 * √(2 * 4000)) = 1 ↔ d ^ 2 = 4 * 2 * 4000) ∧ (d ^ 2 = 4 * 2 * 4000 ↔ d = 2 * √(2 * 4000)) ∧ |2 * √(2 * 4000) - 178.9| < 0.05 := by
  (have q : √(2 * 4000 : ℝ) ^ 2 = 2 * 4000 := Real.sq_sqrt (by norm_num)); have p : 0 < √(2 * 4000 : ℝ) := by positivity
  generalize √(2 * 4000 : ℝ) = r at q p
  ((have e : d ^ 2 = 4 * 2 * 4000 ↔ d = 2 * r := by rw [show (4 * 2 * 4000 : ℝ) = (2 * r) ^ 2 by rw [mul_pow, q]; norm_num, sq_eq_sq₀ hd.le (by positivity)]); refine ⟨by rw [e, div_eq_one_iff_eq (by positivity)], e, ?_⟩); rw [abs_lt]; constructor <;> nlinarith
example := miza_kriticni 1 one_pos
/-- Odgovor: odmik gre proti 5 mm, največji je ob π/40 ≈ 0,079 s in znaša približno 6,04 mm (20,8 % nad 5 mm); mejni dušilnik ima približno 179 N s/m.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#primer3-odgovor
besedilo: »Odgovor: miza se ustali pri $5{,}0\,\mathrm{mm}$, prej pa po $0{,}079\,\mathrm{s}$ doseže $6{,}04\,\mathrm{mm}$ ($20{,}8\,\%$ prenihaja). Za odziv brez prenihaja bi potrebovali dušilnik s približno $179\,\mathrm{N\,s/m}$.« -/
theorem miza_odgovor (x : ℝ → ℝ) (hx : Odziv2 2 80 4000 1000 (fun _ => 20) x) : Tendsto x atTop (𝓝 5) ∧ IsMaxOn x (Ici 0) (π / 40) ∧ |π / 40 - 0.079| < 0.0005 ∧ |x (π / 40) - 6.04| < 0.005 ∧
    |(x (π / 40) - 5) / 5 - 0.208| < 0.0005 ∧ |2 * √(2 * 4000) - 179| < 0.5 := by
  (have a := Real.pi_gt_d6; have b := Real.pi_lt_d6; have h := (mz x).mp hx; have h' : ∀ t ≥ 0, x t = 5 * (1 - exp (-20 * t) * (cos (40 * t) + 20 / 40 * sin (40 * t))) := fun t ht => by rw [h t ht]; ring); have v : x (π / 40) = 5 * (1 + exp (-(π / 2))) := by
    rw [h' _ (by positivity), mul_div_cancel₀ _ (by norm_num), Real.cos_pi, Real.sin_pi, show -20 * (π / 40) = -(π / 2) by ring]; ring
  have k := abs_lt.mp (miza_kriticni 1 one_pos).2.2; refine ⟨?_, fun t ht => ?_, by rw [abs_lt]; constructor <;> linarith, by rw [v, abs_lt]; constructor <;> linarith [eph.1, eph.2], by rw [v, abs_lt]; constructor <;> linarith [eph.1, eph.2], by rw [abs_lt]; constructor <;> linarith [k.1, k.2]⟩
  · have := (prenihaj 5 (√2000) (20 / √2000) (by norm_num) (by positivity) (by positivity) (by rw [div_lt_one (by positivity)]; exact Real.lt_sqrt_of_sq_lt (by norm_num)) 20 40 (by field_simp) (by rw [div_pow, Real.sq_sqrt (by norm_num), ← Real.sqrt_mul (by norm_num)]; norm_num)).1
    refine this.congr' ?_; filter_upwards [eventually_ge_atTop 0] with t ht; exact (h' t ht).symm
  · (have := (cas_vrha 5 20 40 (by norm_num) (by norm_num) (by norm_num)).2 ht); simp only [mem_ofPred_eq] at this ⊢
    rw [h' t ht, h' _ (by positivity)]; exact this
example := miza_odgovor _ ((mz _).mpr fun _ _ => rfl)

/-! ## Primer 4: robotski sklep -/
/-- Motor sam ima pola 0 in −8; ob stalni napetosti u₀ > 0 kot φ (φ'' + 8φ' = 4u₀, φ(0) = φ'(0) = 0) raste čez vse meje.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#primer4-motor
besedilo: »Motor sam ni stabilen: ima pol $s = 0$, saj se ob stalni napetosti vrti naprej in kot raste.« -/
theorem sklep_motor : (∀ s : ℂ, s * (s + 8) = 0 ↔ s = 0 ∨ s = -8) ∧ ∀ u₀ > (0 : ℝ), Odziv2 1 8 0 4 (fun _ => u₀) (fun t => u₀ * (t / 2 - (1 - exp (-8 * t)) / 16)) ∧ Tendsto (fun t => u₀ * (t / 2 - (1 - exp (-8 * t)) / 16)) atTop atTop := by
  refine ⟨fun s => by rw [mul_eq_zero, add_eq_zero_iff_eq_neg], fun u₀ hu => ⟨⟨by simp, fun t => u₀ * (1 - exp (-8 * t)) / 2, by simp, fun t _ => ⟨?_, _, ((((de (-8) t).const_sub 1).const_mul u₀).div_const 2).hasDerivWithinAt, by ring⟩⟩, ?_⟩⟩
  · exact (((((hasDerivAt_id' t).div_const 2).fun_sub (((de (-8) t).const_sub 1).div_const 16)).const_mul u₀).congr_deriv (by ring)).hasDerivWithinAt
  · (refine Tendsto.const_mul_atTop hu (tendsto_atTop_mono' _ ?_ (tendsto_atTop_add_const_right atTop (-(1 / 16)) (tendsto_id.const_mul_atTop (show (0 : ℝ) < 1 / 2 by norm_num))))); filter_upwards with t
    have := exp_pos (-8 * t); simp only [id]; linarith
example := sklep_motor.2 1 one_pos
/-- Zanka je stabilna (vsi poli imajo negativen realni del) za vsak K_r > 0.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#primer4-stabilna
besedilo: »Karakteristična enačba zanke je $s(s + 8) + 4K_r = 0$, torej $s^2 + 8s + 4K_r = 0$. Oba koeficienta sta pozitivna, zato je zanka stabilna za vsak $K_r > 0$.« -/
theorem sklep_stabilna (K : ℝ) (hK : 0 < K) (s : ℂ) : (s * (s + 8) + 4 * K = 0 ↔ s ^ 2 + 8 * s + 4 * K = 0) ∧ (s ^ 2 + 8 * s + 4 * K = 0 → s.re < 0) := by
  ((refine ⟨by rw [mul_add, ← sq, mul_comm s 8], fun h => ?_⟩); refine (kv (b := 8) (c := 4 * K)).mpr ⟨by norm_num, by linarith⟩ s ?_); push_cast; exact h
example := sklep_stabilna 4 (by norm_num) 1
/-- Dvojni pol pri K_r = 4, pola pri K_r = 8 in prenihaj e^(−π).
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#primer4-dvojni-pol
besedilo: »Diskriminanta mora biti nič: $64 - 16K_r = 0$, torej $K_r = 4$ (v $\mathrm{V/rad}$). Dvojni pol je $s = -4\,\mathrm{s^{-1}}$. Pri $K_r = 8$ dobiš $s^2 + 8s + 32 = 0$ in $s = -4 \pm 4\mathrm{j}$: realni del ostane enak, zato ovojnica ne zamre nič hitreje, pojavi pa se prenihaj $e^{-\pi} \approx 4{,}3\,\%$.« -/
theorem sklep_dvojni : (∀ K : ℝ, discrim 1 8 (4 * K) = 64 - 16 * K ∧ (64 - 16 * K = 0 ↔ K = 4)) ∧ (∀ s : ℂ, s ^ 2 + 8 * s + 4 * 4 = 0 ↔ s = -4) ∧ (∀ s : ℂ, s ^ 2 + 8 * s + 32 = 0 ↔ s = -4 + 4 * Complex.I ∨ s = -4 - 4 * Complex.I) ∧ exp (-π * 4 / 4) = exp (-π) ∧ |exp (-π) - 0.043| < 0.0005 := by
  refine ⟨fun K => ⟨by unfold discrim; ring, ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩⟩, fun s => ?_, fun s => ?_, by rw [mul_div_cancel_right₀ _ (by norm_num)], by rw [abs_lt]; constructor <;> linarith [ep.1, ep.2]⟩
  (rw [show s ^ 2 + 8 * s + 4 * 4 = (s + 4) ^ 2 by ring, sq_eq_zero_iff, add_eq_zero_iff_eq_neg]); (have := kK 4 4 s; push_cast at this; rw [← this, show s ^ 2 + 2 * 4 * s + ((4 : ℂ) ^ 2 + 4 ^ 2) = s ^ 2 + 8 * s + 32 by ring])
/-- Najhitrejši odziv brez prenihaja je pri K_r = 4: pri 0 < K_r < 4 je kot (cilj 1) ob vsakem t > 0 manjši kot pri K_r = 4, ta ostane pod 1, pri K_r > 4 pa kot cilj preseže.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#primer4-najhitrejsi
besedilo: »Kolikšen $K_r$ da najhitrejši odziv brez prenihaja?« -/
theorem sklep_najhitrejsi (y : ℝ → ℝ) (hy : Odziv2 1 8 (4 * 4) (4 * 4) (fun _ => 1) y) : (∀ t ≥ 0, y t < 1) ∧ (∀ K, 0 < K → K < 4 → ∀ z, Odziv2 1 8 (4 * K) (4 * K) (fun _ => 1) z → ∀ t > 0, z t < y t) ∧ ∀ K > 4, ∀ z, Odziv2 1 8 (4 * K) (4 * K) (fun _ => 1) z → ∃ t > 0, 1 < z t := by
  (have h := kp1 4 y (by norm_num) (by norm_num at hy ⊢; exact hy)); refine ⟨fun t ht => ?_, fun K h0 h1 z hz t ht => ?_, fun K hK z hz => ?_⟩
  · (rw [h t ht]; have : 0 < (1 + 4 * t) * exp (-4 * t) := by positivity); linarith
  · (obtain ⟨μ, hμ, em⟩ : ∃ μ, 0 < μ ∧ μ ^ 2 = 16 - 4 * K := ⟨√(16 - 4 * K), Real.sqrt_pos.mpr (by linarith), Real.sq_sqrt (by linarith)⟩); have m4 : μ < 4 := by nlinarith
    have kz : ∀ t ≥ 0, z t = 1 - ((4 + μ) * exp (-(4 - μ) * t) - (4 - μ) * exp (-(4 + μ) * t)) / (2 * μ) := by
      refine (eno2 one_pos (by norm_num) (by linarith) ⟨?_, fun t => (16 - μ ^ 2) * (exp (-(4 - μ) * t) - exp (-(4 + μ) * t)) / (2 * μ), by simp, fun t _ => ⟨?_, _, ((((de (-(4 - μ)) t).fun_sub (de (-(4 + μ)) t)).const_mul (16 - μ ^ 2)).div_const (2 * μ)).hasDerivWithinAt, ?_⟩⟩).mp hz
      (simp; field_simp; ring); (exact ((((((de (-(4 - μ)) t).const_mul (4 + μ)).fun_sub ((de (-(4 + μ)) t).const_mul (4 - μ))).div_const (2 * μ)).const_sub 1).congr_deriv (by ring)).hasDerivWithinAt)
      · rw [show 4 * K = 16 - μ ^ 2 by linarith]; field_simp; ring
    (rw [kz t ht.le, h t ht.le]; have e1 : exp (-(4 - μ) * t) = exp (-4 * t) * exp (μ * t) := by rw [← Real.exp_add]; congr 1; ring); have e2 : exp (-(4 + μ) * t) = exp (-4 * t) * exp (-μ * t) := by rw [← Real.exp_add]; congr 1; ring
    have main : 0 < (4 + μ) * exp (μ * t) - (4 - μ) * exp (-μ * t) - 2 * μ * (1 + 4 * t) := by
      refine mon0 (f := fun x => (4 + μ) * exp (μ * x) - (4 - μ) * exp (-μ * x) - 2 * μ * (1 + 4 * x)) (f' := fun x => μ * ((4 + μ) * exp (μ * x) + (4 - μ) * exp (-μ * x) - 8)) (by simp; ring) (Continuous.continuousOn (by fun_prop)) (fun x _ => ?_) (fun x hx => ?_) ht
      · (have d1 : HasDerivAt (fun x : ℝ => 1 + 4 * x) 4 x := by simpa using ((hasDerivAt_id x).const_mul 4).const_add 1); exact ((((de μ x).const_mul (4 + μ)).fun_sub ((de (-μ) x).const_mul (4 - μ))).fun_sub (d1.const_mul (2 * μ))).congr_deriv (by ring)
      · refine mul_pos hμ ?_; have := mon0 (f := fun x => (4 + μ) * exp (μ * x) + (4 - μ) * exp (-μ * x) - 8) (f' := fun x => μ * ((4 + μ) * exp (μ * x) - (4 - μ) * exp (-μ * x))) (by simp; ring) (Continuous.continuousOn (by fun_prop))
          (fun x _ => ((((de μ x).const_mul (4 + μ)).fun_add ((de (-μ) x).const_mul (4 - μ))).sub_const 8).congr_deriv (by ring)) (fun x hx => mul_pos hμ (by (have a := Real.one_lt_exp_iff.mpr (mul_pos hμ hx); have b := Real.exp_lt_one_iff.mpr (show -μ * x < 0 by nlinarith)); nlinarith)) hx
        exact this
    (have E := exp_pos (-4 * t); rw [e1, e2, sub_lt_sub_iff_left, lt_div_iff₀ (by positivity)]); nlinarith [mul_pos E main]
  · (have q : 0 < 4 * K - 16 := by linarith); have w := Real.sqrt_pos.mpr q
    have q2 := Real.sq_sqrt q.le
    generalize √(4 * K - 16) = ω at w q2
    (rw [show (8 : ℝ) = 2 * 4 by norm_num, show 4 * K = 4 ^ 2 + ω ^ 2 by linarith, od2 _ _ (by norm_num) w.ne'] at hz); refine ⟨π / ω, by positivity, ?_⟩
    ((rw [hz _ (by positivity), mul_div_cancel₀ _ w.ne', Real.cos_pi, Real.sin_pi, mul_one, div_self (by positivity)]); have := exp_pos (-4 * (π / ω))); linarith
/-- pomozno -/ theorem kp4 : Odziv2 1 8 (4 * 4) (4 * 4) (fun _ => 1) (fun t => 1 - (1 + 4 * t) * exp (-4 * t)) := by
  have d1 : ∀ t : ℝ, HasDerivAt (fun t : ℝ => 1 + 4 * t) 4 t := fun t => by simpa using ((hasDerivAt_id t).const_mul 4).const_add 1
  (refine ⟨by simp, fun t => 16 * (t * exp (-4 * t)), by simp, fun t _ => ⟨((((d1 t).fun_mul (de (-4) t)).const_sub 1).congr_deriv (by ring)).hasDerivWithinAt, _, (((hasDerivAt_id' t).fun_mul (de (-4) t)).const_mul 16).hasDerivWithinAt, ?_⟩⟩); ring
example := sklep_najhitrejsi _ kp4

/-! ## Pogoste napake in povzetek -/
/-- Pozitivni koeficienti pri tretjem redu ne zadoščajo: razcep, ničla z realnim delom 0,5 in kršen Hurwitzev pogoj.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#napaka-koeficienti
besedilo: »Polinom $s^3 + s^2 + s + 6$ ima same pozitivne koeficiente. Razstavi se v $(s + 2)(s^2 - s + 3)$, drugi faktor pa ima par ničel z realnim delom $0{,}5$.« -/
theorem napaka_koeficienti (s : ℂ) : s ^ 3 + s ^ 2 + s + 6 = (s + 2) * (s ^ 2 - s + 3) ∧ (s ^ 2 - s + 3 = 0 → s.re = 0.5) ∧ (∃ z : ℂ, z ^ 3 + z ^ 2 + z + 6 = 0 ∧ z.re = 0.5) ∧ ¬ (1 * 6 < (1 : ℝ) * 1) := by
  (have q : (√(11 / 4) : ℝ) ^ 2 = 11 / 4 := Real.sq_sqrt (by norm_num)); have k : ∀ s : ℂ, s ^ 2 - s + 3 = 0 ↔ s = -(-(1 / 2) : ℝ) + (√(11 / 4) : ℝ) * Complex.I ∨ s = -(-(1 / 2) : ℝ) - (√(11 / 4) : ℝ) * Complex.I := fun s => by
    (rw [← kK]; have : (((√(11 / 4) : ℝ) : ℂ)) ^ 2 = 11 / 4 := by rw [← Complex.ofReal_pow, q]; push_cast; ring); rw [this]; push_cast; ring_nf
  (have r : ∀ s : ℂ, s ^ 2 - s + 3 = 0 → s.re = 0.5 := fun s h => by rcases (k s).mp h with e | e <;> rw [e] <;> simp <;> norm_num); have e : ∀ s : ℂ, s ^ 3 + s ^ 2 + s + 6 = (s + 2) * (s ^ 2 - s + 3) := fun s => by ring
  have z := (k _).mpr (Or.inl rfl); exact ⟨e s, r s, ⟨_, by rw [e, z, mul_zero], r _ z⟩, by norm_num⟩
example := napaka_koeficienti 1
example : ∃ z : ℂ, z.re = 0.5 := (napaka_koeficienti 1).2.2.1.imp fun _ h => h.2
/-- Zgled: G = 1/(s − 1) ima pol 1 in ni stabilen, zanka z ojačenjem 2 in H = 1 pa ima edini pol −1.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#napaka-odprta-zanka
besedilo: »Ko sistem zapreš v povratno zvezo, o stabilnosti odloča $1 + GH = 0$.« -/
theorem napaka_odprta : (∀ s : ℂ, s - 1 = 0 ↔ s = 1) ∧ ∀ s : ℂ, (s - 1 ≠ 0 ∧ 1 + 2 * (1 / (s - 1)) * 1 = 0) ↔ s = -1 := by
  (refine ⟨fun s => sub_eq_zero, fun s => ⟨fun ⟨h, e⟩ => ?_, fun e => ?_⟩⟩); (field_simp at e; linear_combination e); (rw [e]; norm_num)
/-- Prenihaj drugega reda s poloma −σ ± jω_d: prvi vrh je (1 + e^(−πσ/ω_d))-kratnik končne vrednosti A in je najvišji.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#povzetek-prenihaj
besedilo: »$$M_p = e^{-\pi\sigma/\omega_d}$$« -/
theorem povzetek_prenihaj (A σ ωd : ℝ) (hA : 0 < A) (hσ : 0 ≤ σ) (h : 0 < ωd) : IsGreatest ((fun t => A * (1 - exp (-σ * t) * (cos (ωd * t) + σ / ωd * sin (ωd * t)))) '' Ici 0) (A * (1 + exp (-π * σ / ωd))) := by
  (have t0 : (0 : ℝ) ≤ π / ωd := by positivity); have e : A * (1 - exp (-σ * (π / ωd)) * (cos (ωd * (π / ωd)) + σ / ωd * sin (ωd * (π / ωd)))) = A * (1 + exp (-π * σ / ωd)) := by rw [mul_div_cancel₀ _ h.ne', Real.cos_pi, Real.sin_pi, show -σ * (π / ωd) = -π * σ / ωd by ring]; ring
  refine ⟨⟨_, t0, e⟩, ?_⟩; rintro _ ⟨t, ht, rfl⟩; rw [← e]; exact (cas_vrha A σ ωd hA hσ h).2 ht
example := povzetek_prenihaj 5 20 40 (by norm_num) (by norm_num) (by norm_num)

/-! ## Naloga 1: antena -/
/-- pomozno -/ theorem ulo {F : Type*} [Field F] (K c D : F) (h : D ≠ 0) : 1 + K * (c / D) * 1 = (D + c * K) / D := by field_simp
/-- Karakteristična enačba.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#naloga1-enacba
besedilo: »(a) Karakteristična enačba: $s(s + 2)(s + 5) + 10K_r = 0$, torej $s^3 + 7s^2 + 10s + 10K_r = 0$.« -/
theorem antena_enacba (K : ℝ) (s : ℂ) (h : s * (s + 2) * (s + 5) ≠ 0) : (1 + K * (10 / (s * (s + 2) * (s + 5))) * 1 = 0 ↔ s * (s + 2) * (s + 5) + 10 * K = 0) ∧ (s * (s + 2) * (s + 5) + 10 * K = 0 ↔ s ^ 3 + 7 * s ^ 2 + 10 * s + 10 * K = 0) := by
  (refine ⟨?_, by rw [show s * (s + 2) * (s + 5) = s ^ 3 + 7 * s ^ 2 + 10 * s by ring]⟩); rw [ulo _ _ _ h, div_eq_zero_iff, or_iff_left h]
example := antena_enacba 1 1 (by norm_num)
/-- pomozno -/ theorem ant (K : ℝ) : (∀ s : ℂ, s ^ 3 + 7 * s ^ 2 + 10 * s + 10 * K = 0 → s.re < 0) ↔ 0 < K ∧ K < 7 := by
  have := hurwitz 1 7 10 (10 * K) one_pos; push_cast at this; simp only [one_mul] at this; rw [this]; exact ⟨fun h => ⟨by linarith [h.1.2.2], by linarith [h.2]⟩, fun h => ⟨⟨by norm_num, by norm_num, by linarith [h.1]⟩, by linarith [h.2]⟩⟩
/-- Zanka antene je stabilna natanko za 0 < K_r < 7.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#naloga1-stabilnost
besedilo: »Hurwitzev kriterij: vsi koeficienti so pozitivni za $K_r > 0$, drugi pogoj pa zahteva $7 \cdot 10 > 10K_r$. Zanka je stabilna za $0 < K_r < 7$.« -/
theorem antena_stabilna (K : ℝ) : ((∀ s : ℂ, s ^ 3 + 7 * s ^ 2 + 10 * s + 10 * K = 0 → s.re < 0) ↔ 0 < K ∧ K < 7) ∧ (10 * K < 7 * 10 ↔ K < 7) := ⟨ant K, ⟨fun h => by linarith, fun h => by linarith⟩⟩
example := (antena_stabilna 1).1.mpr ⟨one_pos, by norm_num⟩
/-- Meja stabilnosti K_r = 7.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#naloga1-meja
besedilo: »(b) Pri $K_r = 7$ se polinom $s^3 + 7s^2 + 10s + 70$ razstavi v $(s + 7)(s^2 + 10)$. Pola na imaginarni osi sta $\pm\mathrm{j}\sqrt{10}$.« -/
theorem antena_meja (s : ℂ) : s ^ 3 + 7 * s ^ 2 + 10 * s + 70 = (s + 7) * (s ^ 2 + 10) ∧ (s ^ 2 + 10 = 0 ↔ s = Complex.I * √10 ∨ s = -(Complex.I * √10)) := by
  (refine ⟨by ring, ?_⟩); have q : ((√10 : ℝ) : ℂ) ^ 2 = 10 := by rw [← Complex.ofReal_pow, Real.sq_sqrt (by norm_num)]; push_cast; ring
  rw [show s ^ 2 + 10 = (s - Complex.I * √10) * (s + Complex.I * √10) by linear_combination (-1 : ℂ) * q + (√10 : ℂ) ^ 2 * Complex.I_sq, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]
/-- pomozno -/ theorem s10 : 3.1622 < √10 ∧ √10 < 3.1623 := ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)⟩
/-- Frekvenca in perioda na meji stabilnosti: cos(√10 t) ima periodo 2π/√10.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#naloga1-frekvenca
besedilo: »Krožna frekvenca je $\omega = \sqrt{10} \approx 3{,}16$ (v $\mathrm{rad/s}$), perioda $2\pi/\sqrt{10} \approx 1{,}99$ sekunde.« -/
theorem antena_frekvenca : |√10 - 3.16| < 0.005 ∧ |2 * π / √10 - 1.99| < 0.005 ∧ ∀ t, cos (√10 * (t + 2 * π / √10)) = cos (√10 * t) := by
  (have a := Real.pi_gt_d6; have b := Real.pi_lt_d6; have c := s10; have p : 0 < √10 := by linarith); refine ⟨by rw [abs_lt]; constructor <;> linarith, ?_, fun t => by rw [show √10 * (t + 2 * π / √10) = √10 * t + 2 * π by field_simp, Real.cos_add_two_pi]⟩
  rw [abs_lt]; constructor; (rw [lt_sub_iff_add_lt, lt_div_iff₀ p]; linarith); (rw [sub_lt_iff_lt_add, div_lt_iff₀ p]; linarith)
/-- Pri K_r = 0 so poli 0, −2, −5. Če ima polinom dvojni pol a, je v njem nič tudi odvod 3s² + 14s + 10.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#naloga1-dvojni-pol
besedilo: »V dvojnem polu je nič tudi odvod polinoma: $3s^2 + 14s + 10 = 0$.« -/
theorem antena_dvojni : (∀ s : ℂ, s ^ 3 + 7 * s ^ 2 + 10 * s + 10 * 0 = 0 ↔ s = 0 ∨ s = -2 ∨ s = -5) ∧ (∀ s K : ℝ, HasDerivAt (fun s => s ^ 3 + 7 * s ^ 2 + 10 * s + 10 * K) (3 * s ^ 2 + 14 * s + 10) s) ∧
    ∀ K a b : ℝ, (∀ s : ℝ, s ^ 3 + 7 * s ^ 2 + 10 * s + 10 * K = (s - a) ^ 2 * (s - b)) → 3 * a ^ 2 + 14 * a + 10 = 0 := by
  refine ⟨fun s => ?_, fun s K => ?_, fun K a b h => ?_⟩
  · rw [show s ^ 3 + 7 * s ^ 2 + 10 * s + 10 * 0 = s * ((s + 2) * (s + 5)) by ring, mul_eq_zero, mul_eq_zero, add_eq_zero_iff_eq_neg, add_eq_zero_iff_eq_neg]
  · have := (((((hasDerivAt_id' s).fun_pow 3).fun_add (((hasDerivAt_id' s).fun_pow 2).const_mul 7)).fun_add ((hasDerivAt_id' s).const_mul 10)).add_const (10 * K)); exact this.congr_deriv (by push_cast; ring)
  · (have h0 := h 0; have h1 := h 1; have h2 := h (-1); have e1 : 2 * a + b = -7 := by linarith); have e2 : a ^ 2 + 2 * a * b = 10 := by linarith
    (rw [show b = -7 - 2 * a by linarith] at e2); linarith
example := antena_dvojni.2.2 0 0 (-7)
/-- pomozno -/ theorem s76 : 8.71779 < √76 ∧ √76 < 8.7178 := ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)⟩
/-- Rešitvi enačbe 3s² + 14s + 10 = 0; samo prva je med −2 in 0, druga da negativen K_r = −s(s + 2)(s + 5)/10.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#naloga1-sd
besedilo: »Rešitev med $-2$ in $0$ je $s_d = (-14 + \sqrt{76})/6$, približno $-0{,}8804$. Druga rešitev, okoli $-3{,}79$, pripada negativnemu $K_r$ in odpade.« -/
theorem antena_sd (s : ℝ) : (3 * s ^ 2 + 14 * s + 10 = 0 ↔ s = (-14 + √76) / 6 ∨ s = (-14 - √76) / 6) ∧ |(-14 + √76) / 6 - -0.8804| < 0.00005 ∧ |(-14 - √76) / 6 - -3.79| < 0.005 ∧ -((-14 - √76) / 6 * ((-14 - √76) / 6 + 2) * ((-14 - √76) / 6 + 5)) / 10 < 0 := by
  (have q : √76 ^ 2 = 76 := Real.sq_sqrt (by norm_num)); have b := s76
  generalize √76 = r at q b
  refine ⟨?_, by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith, ?_⟩
  · rw [show 3 * s ^ 2 + 14 * s + 10 = 3 * ((s - (-14 + r) / 6) * (s - (-14 - r) / 6)) by linear_combination (1 / 12 : ℝ) * q, mul_eq_zero_iff_left (by norm_num), mul_eq_zero, sub_eq_zero, sub_eq_zero]
  · (have : -((-14 - r) / 6 * ((-14 - r) / 6 + 2) * ((-14 - r) / 6 + 5)) = (38 * ((-14 - r) / 6) + 70) / 9 := by linear_combination (r / 216) * q); rw [this]; linarith
/-- pomozno -/ theorem sdp (a : ℝ) (h : a = (-14 + √76) / 6) : 3 * a ^ 2 + 14 * a + 10 = 0 ∧ -(a * (a + 2) * (a + 5)) = (38 * a + 70) / 9 ∧ -0.88037 < a ∧ a < -0.88036 := by have b := s76; have q := ((antena_sd a).1).mpr (Or.inl h); exact ⟨q, by linear_combination (-a / 3 - 7 / 9) * q, by linarith, by linarith⟩
/-- Iz karakteristične enačbe v dvojnem polu: 10K_r = −s_d(s_d + 2)(s_d + 5) ≈ 4,061.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#naloga1-kr
besedilo: »Iz karakteristične enačbe sledi, da je $10K_r$ nasprotna vrednost produkta $s_d(s_d + 2)(s_d + 5)$, torej $0{,}8804 \cdot 1{,}1196 \cdot 4{,}1196$ ali $4{,}061$, zato je $K_r \approx 0{,}406$.« -/
theorem antena_kr (a K : ℝ) (h : a = (-14 + √76) / 6) (hK : a ^ 3 + 7 * a ^ 2 + 10 * a + 10 * K = 0) : 10 * K = -(a * (a + 2) * (a + 5)) ∧ |0.8804 * 1.1196 * 4.1196 - (4.061 : ℝ)| < 0.0005 ∧
    |10 * K - 4.061| < 0.0005 ∧ |K - 0.406| < 0.0005 := by
  ((obtain ⟨_, e, b1, b2⟩ := sdp a h; have k : 10 * K = -(a * (a + 2) * (a + 5)) := by linarith); rw [e] at k); exact ⟨by rw [e, k], by rw [abs_lt]; constructor <;> norm_num, by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith⟩
example := antena_kr _ (-((-14 + √76) / 6 * ((-14 + √76) / 6 + 2) * ((-14 + √76) / 6 + 5)) / 10) rfl (by ring)
/-- Vsota polov je −7; z zaokroženim s_d je tretji pol −5,2392, z nezaokroženim pa −7 − 2s_d (razlika pod 0,0001).
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#naloga1-tretji-pol
besedilo: »Vsota polov je $-7$, zato je tretji pol $-7 + 2 \cdot 0{,}8804 = -5{,}2392$.« -/
theorem antena_tretji (a K b : ℝ) (h : a = (-14 + √76) / 6) (hf : ∀ s : ℝ, s ^ 3 + 7 * s ^ 2 + 10 * s + 10 * K = (s - a) ^ 2 * (s - b)) : a + a + b = -7 ∧ (-7 + 2 * 0.8804 : ℝ) = -5.2392 ∧ b = -7 - 2 * a ∧ |b - -5.2392| < 0.0001 := by
  (obtain ⟨_, _, b1, b2⟩ := sdp a h; have h0 := hf 0; have h1 := hf 1; have h2 := hf (-1); have e : a + a + b = -7 := by linarith); exact ⟨e, by norm_num, by linarith, by rw [abs_lt]; constructor <;> linarith⟩
/-- pomozno -/ theorem fak (a : ℝ) (h : a = (-14 + √76) / 6) (s : ℝ) : s ^ 3 + 7 * s ^ 2 + 10 * s + 10 * (-(a * (a + 2) * (a + 5)) / 10) = (s - a) ^ 2 * (s - (-7 - 2 * a)) := by have q := (sdp a h).1; linear_combination (s - a) * q
example := antena_tretji _ _ _ rfl (fak _ rfl)
/-- Prenosna funkcija zanke; pri s = 0 je razmerje 1 (za K_r ≠ 0) in proti 1 gre tudi pri s → 0.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#naloga1-koncna
besedilo: »(d) Zanka je stabilna in ima $\dfrac{Y}{R} = \dfrac{10K_r}{s^3 + 7s^2 + 10s + 10K_r}$. Pri $s = 0$ je razmerje $1$, zato je končna vrednost enaka želeni.« -/
theorem antena_koncna (K : ℝ) (hK : 0 < K) : (∀ s : ℝ, s * (s + 2) * (s + 5) ≠ 0 → K * (10 / (s * (s + 2) * (s + 5))) / (1 + K * (10 / (s * (s + 2) * (s + 5))) * 1) = 10 * K / (s ^ 3 + 7 * s ^ 2 + 10 * s + 10 * K)) ∧
    10 * K / (0 ^ 3 + 7 * 0 ^ 2 + 10 * 0 + 10 * K) = 1 ∧ ∀ R : ℝ, Tendsto (fun s : ℝ => s * (10 * K / (s ^ 3 + 7 * s ^ 2 + 10 * s + 10 * K) * (R / s))) (𝓝[≠] 0) (𝓝 R) := by
  ((have h10 : 10 * K ≠ 0 := by positivity); have h1 : 10 * K / (0 ^ 3 + 7 * 0 ^ 2 + 10 * 0 + 10 * K) = 1 := by norm_num; exact hK.ne'); refine ⟨fun s hs => ?_, h1, fun R => ?_⟩
  · rw [ulo _ _ _ hs, ← mul_div_assoc, div_div_div_cancel_right₀ hs, mul_comm K, show s * (s + 2) * (s + 5) = s ^ 3 + 7 * s ^ 2 + 10 * s by ring]
  · (have c : Tendsto (fun s : ℝ => 10 * K / (s ^ 3 + 7 * s ^ 2 + 10 * s + 10 * K) * R) (𝓝 0) (𝓝 (10 * K / (0 ^ 3 + 7 * 0 ^ 2 + 10 * 0 + 10 * K) * R)) := (tendsto_const_nhds.div (Continuous.tendsto (by fun_prop) 0) (by norm_num; exact hK.ne')).mul_const R); rw [h1, one_mul] at c
    refine (c.mono_left nhdsWithin_le_nhds).congr' ?_; filter_upwards [self_mem_nhdsWithin] with s hs; have : s ≠ 0 := hs; rw [mul_left_comm, mul_div_cancel₀ _ this]
example := antena_koncna 0.4 (by norm_num)
/-- Največji K_r > 0 s samimi realnimi poli je −s_d(s_d + 2)(s_d + 5)/10 ≈ 0,406 s poli s_d (dvojni) in −7 − 2s_d ≈ −5,24; stabilnost natanko za 0 < K_r < 7.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#naloga1-odgovor
besedilo: »Odgovor: stabilna je za $0 < K_r < 7$; na meji niha s $3{,}16\,\mathrm{rad/s}$ (perioda $1{,}99\,\mathrm{s}$); največji $K_r$ s samimi realnimi poli je približno $0{,}406$, poli so $-0{,}880$ (dvojni) in $-5{,}24$ (v $\mathrm{s^{-1}}$)« -/
theorem antena_odgovor (a : ℝ) (h : a = (-14 + √76) / 6) : IsGreatest {K : ℝ | 0 < K ∧ ∀ s : ℂ, s ^ 3 + 7 * s ^ 2 + 10 * s + 10 * K = 0 → s.im = 0} (-(a * (a + 2) * (a + 5)) / 10) ∧
    |-(a * (a + 2) * (a + 5)) / 10 - 0.406| < 0.0005 ∧ |a - -0.880| < 0.0005 ∧ |-7 - 2 * a - -5.24| < 0.005 ∧ (∀ K : ℝ, (∀ s : ℂ, s ^ 3 + 7 * s ^ 2 + 10 * s + 10 * K = 0 → s.re < 0) ↔ 0 < K ∧ K < 7) ∧
    |√10 - 3.16| < 0.005 ∧ |2 * π / √10 - 1.99| < 0.005 := by
  obtain ⟨q, e, b1, b2⟩ := sdp a h; refine ⟨⟨⟨by rw [e]; linarith, fun s hs => ?_⟩, fun K ⟨hK, H⟩ => ?_⟩, by rw [e, abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith, ant, antena_frekvenca.1, antena_frekvenca.2.1⟩
  · (have qc : (3 * (a : ℂ) ^ 2 + 14 * a + 10) = 0 := by exact_mod_cast q); have : (s - a) ^ 2 * (s - (-7 - 2 * a : ℝ)) = 0 := by push_cast at hs ⊢; linear_combination hs - (s - a) * qc
    rcases mul_eq_zero.mp this with k | k; (rw [sub_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp k)]; exact Complex.ofReal_im _); (rw [sub_eq_zero.mp k]; exact Complex.ofReal_im _)
  · obtain ⟨r, p, t, e1, e2, e3⟩ := kub 7 10 (10 * K); have D : 0 ≤ p ^ 2 - 4 * t := by
      ((by_contra hD; have hD : 0 < t - (p / 2) ^ 2 := by linarith [not_le.mp hD]); have w := Real.sqrt_pos.mpr hD); have w2 := Real.sq_sqrt hD.le
      generalize √(t - (p / 2) ^ 2) = w' at w w2
      (have k := (kK (p / 2) w' _).mpr (Or.inl rfl); have et : (t : ℂ) = ((p / 2 : ℝ) : ℂ) ^ 2 + (w' : ℂ) ^ 2 := by norm_cast; linarith); have := H (-((p / 2 : ℝ) : ℂ) + w' * Complex.I) (by
        ((have c1 : (7 : ℂ) = p - r := by exact_mod_cast e1); have c2 : (10 : ℂ) = t - p * r := by exact_mod_cast e2); have c3 : (10 * K : ℂ) = -(t * r) := by exact_mod_cast e3
        generalize -((p / 2 : ℝ) : ℂ) + w' * Complex.I = z at k ⊢
        rw [c3]
        nth_rewrite 1 [c1]
        rw [c2]; rw [← et] at k; push_cast at k; linear_combination (z - r) * k)
      simp at this; exact w.ne' this
    have disc : 0 ≤ 900 - 112 * (10 * K) - 27 * (10 * K) ^ 2 := by
      have : 900 - 112 * (10 * K) - 27 * (10 * K) ^ 2 = (p ^ 2 - 4 * t) * (r ^ 2 + p * r + t) ^ 2 := by
        (((rw [e3]; have : p = 7 + r := by linarith); subst this); (have : t = 10 + (7 + r) * r := by linarith); subst this); ring
      rw [this]; positivity
    (have dd : 900 - 112 * ((38 * a + 70) / 9) - 27 * ((38 * a + 70) / 9) ^ 2 = 0 := by linear_combination (-(27 * 38 ^ 2 / 81) / 3 : ℝ) * q); rw [e]
    ((by_contra hc; have hc := not_le.mp hc; have p1 : 0 < 10 * K - (38 * a + 70) / 9 := by linarith); have p2 : 0 < 10 * K + (38 * a + 70) / 9 := by linarith); nlinarith [mul_pos p1 p2]
example := antena_odgovor _ rfl

/-! ## Naloga 2: dve vezji -/
/-- pomozno -/ theorem noR {f : ℝ → ℝ} {t : ℕ → ℝ} (h0 : ∀ n, 0 ≤ t n) (h : Tendsto (fun n => |f (t n)|) atTop atTop) : ¬ Omejena f := by rintro ⟨M, hM⟩; obtain ⟨n, hn⟩ := (h.eventually_gt_atTop M).exists; exact absurd (hM (t n) (h0 n)) (not_le.mpr hn)
/-- Integrator: ob vhodu u = 1 je slika izhoda 1/s², izhod y(t) = t (edini z y' = 1 in y(0) = 0), kar ni omejeno; pol je 0.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#naloga2-integrator
besedilo: »Integrator ima pol $0$, zato po izreku ni stabilen. Omejen vhod $u = 1$ da $Y = \dfrac{1}{s^2}$, torej $y(t) = t$, kar ni omejeno.« -/
theorem integrator : (∀ s : ℝ, 0 < s → HL (fun t => t) s (1 / s * (1 / s)) ∧ 1 / s * (1 / s) = 1 / s ^ 2) ∧ (∀ y, Odziv1 1 0 1 (fun _ => 1) y ↔ ∀ t ≥ 0, y t = t) ∧ Omejena (fun _ : ℝ => (1 : ℝ)) ∧ ¬ Omejena (fun t : ℝ => t) := by
  (have e : ∀ s : ℝ, 1 / s * (1 / s) = 1 / s ^ 2 := fun s => by rw [div_mul_div_comm, one_mul, sq]); refine ⟨fun s hs => ⟨cg (pw 1 (a := 0) hs) (fun t => by simp) (by rw [e]; norm_num), e s⟩, fun y => ?_, ⟨1, fun t _ => by simp⟩, noR (t := fun n => n) (fun n => by positivity) ?_⟩
  (exact eno1 (z := fun t => t) one_ne_zero ⟨rfl, fun t _ => ⟨1, hasDerivWithinAt_id _ _, by norm_num⟩⟩); (exact (tendsto_natCast_atTop_atTop (R := ℝ)).congr fun n => (abs_of_nonneg (by positivity)).symm)
example := integrator.1 1 one_pos
example := (integrator.2.1 fun t => t).mpr fun _ _ => rfl
/-- Krog G₂ = 9/(s² + 9) ima pola ±3j z realnim delom nič.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#naloga2-pola
besedilo: »Krog ima pola $\pm 3\mathrm{j}$ z realnim delom nič« -/
theorem krog_pola (s : ℂ) : (s ^ 2 + 9 = 0 ↔ s = 3 * Complex.I ∨ s = -(3 * Complex.I)) ∧ (s ^ 2 + 9 = 0 → s.re = 0) := by
  have e : s ^ 2 + 9 = 0 ↔ s = 3 * Complex.I ∨ s = -(3 * Complex.I) := by rw [show s ^ 2 + 9 = (s - 3 * Complex.I) * (s + 3 * Complex.I) by linear_combination (9 : ℂ) * Complex.I_sq, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]
  exact ⟨e, fun h => by rcases e.mp h with k | k <;> rw [k] <;> simp⟩
example := (krog_pola (3 * Complex.I)).2 ((krog_pola _).1.mpr (Or.inl rfl))
/-- pomozno -/ theorem kr1 (t : ℝ) : HasDerivAt (fun t => 1.5 * t * sin (3 * t)) (1.5 * sin (3 * t) + 4.5 * t * cos (3 * t)) t ∧ HasDerivAt (fun t => 1.5 * sin (3 * t) + 4.5 * t * cos (3 * t)) (9 * cos (3 * t) - 13.5 * t * sin (3 * t)) t := by
  (have a : ∀ c : ℝ, HasDerivAt (fun t => c * t) c t := fun c => by simpa using (hasDerivAt_id t).const_mul c); exact ⟨((a 1.5).fun_mul (di 3 t)).congr_deriv (by ring), (((di 3 t).const_mul 1.5).fun_add ((a 4.5).fun_mul (dc 3 t))).congr_deriv (by ring)⟩
/-- Začetni vrednosti in odvoda funkcije y(t) = 1,5 t sin 3t.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#naloga2-odvoda
besedilo: »Poskusimo $y(t) = 1{,}5\,t\sin 3t$, za katero je $y(0) = 0$ in $y'(0) = 0$. Prvi odvod je $y' = 1{,}5\sin 3t + 4{,}5\,t\cos 3t$, drugi $y'' = 9\cos 3t - 13{,}5\,t\sin 3t$.« -/
theorem krog_odvoda : (1.5 * 0 * sin (3 * 0) : ℝ) = 0 ∧ deriv (fun t => 1.5 * t * sin (3 * t)) 0 = 0 ∧ (∀ t, deriv (fun t => 1.5 * t * sin (3 * t)) t = 1.5 * sin (3 * t) + 4.5 * t * cos (3 * t)) ∧ ∀ t, deriv (deriv fun t => 1.5 * t * sin (3 * t)) t = 9 * cos (3 * t) - 13.5 * t * sin (3 * t) := by
  (have h : deriv (fun t => 1.5 * t * sin (3 * t)) = fun t => 1.5 * sin (3 * t) + 4.5 * t * cos (3 * t) := funext fun t => (kr1 t).1.deriv); refine ⟨by simp, by rw [h]; simp, fun t => by rw [h], fun t => by rw [h]; exact (kr1 t).2.deriv⟩
/-- y(t) = 1,5 t sin 3t je edini odziv kroga y'' + 9y = 9 cos 3t iz mirovanja; vhod je omejen, izhod ni.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#naloga2-resonanca
besedilo: »Ker je $9y = 13{,}5\,t\sin 3t$, se člena s $t$ uničita in ostane $y'' + 9y = 9\cos 3t$. Amplituda $1{,}5\,t$ raste čez vse meje (resonanca).« -/
theorem krog_resonanca : (∀ t : ℝ, 9 * (1.5 * t * sin (3 * t)) = 13.5 * t * sin (3 * t) ∧ 9 * cos (3 * t) - 13.5 * t * sin (3 * t) + 9 * (1.5 * t * sin (3 * t)) = 9 * cos (3 * t)) ∧
    (∀ y, Odziv2 1 0 9 9 (fun t => cos (3 * t)) y ↔ ∀ t ≥ 0, y t = 1.5 * t * sin (3 * t)) ∧ Omejena (fun t => cos (3 * t)) ∧ ¬ Omejena fun t => 1.5 * t * sin (3 * t) := by
  refine ⟨fun t => ⟨by ring, by ring⟩, fun y => eno2 one_pos le_rfl (by norm_num) ⟨by simp, fun t => 1.5 * sin (3 * t) + 4.5 * t * cos (3 * t), by simp, fun t _ => ⟨(kr1 t).1.hasDerivWithinAt, _, (kr1 t).2.hasDerivWithinAt, by ring⟩⟩,
    ⟨1, fun t _ => Real.abs_cos_le_one _⟩, noR (t := fun n => (π / 2 + n * (2 * π)) / 3) (fun n => by positivity) ?_⟩
  (have : ∀ n : ℕ, |1.5 * ((π / 2 + n * (2 * π)) / 3) * sin (3 * ((π / 2 + n * (2 * π)) / 3))| = π / 4 + n * π := fun n => by rw [mul_div_cancel₀ _ (by norm_num), Real.sin_add_nat_mul_two_pi, Real.sin_pi_div_two, mul_one, abs_of_nonneg (by positivity)]; ring); simp only [this]
  exact tendsto_atTop_add_const_left _ _ (tendsto_natCast_atTop_atTop.atTop_mul_const pi_pos)
example := (krog_resonanca.2.1 _).mpr fun _ _ => rfl
/-- Odziv kroga na enotino stopnico je 1 − cos 3t in je omejen (med 0 in 2).
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#naloga2-stopnica
besedilo: »Na enotino stopnico pa se krog odzove z $y(t) = 1 - \cos 3t$, kar je omejeno.« -/
theorem krog_stopnica : (∀ y, Odziv2 1 0 9 9 (fun _ => 1) y ↔ ∀ t ≥ 0, y t = 1 - cos (3 * t)) ∧ Omejena (fun t => 1 - cos (3 * t)) := by
  (refine ⟨fun y => ?_, ⟨2, fun t _ => ?_⟩⟩); ((have := (nedusen 3 1 1 (by norm_num) (by norm_num)).2.1 y); norm_num at this; exact this); (rw [Real.norm_eq_abs, abs_le]; constructor <;> linarith [Real.neg_one_le_cos (3 * t), Real.cos_le_one (3 * t)])
example := (krog_stopnica.1 _).mpr fun _ _ => rfl

/-! ## Naloga 3: os za ostrenje -/
/-- pomozno -/ theorem lge {a b : ℝ} (ha : 0 < a) : a = exp b ↔ Real.log a = b := ⟨fun h => by rw [h, Real.log_exp], fun h => by rw [← h, Real.exp_log ha]⟩
/-- Iz prenihaja 0 < M < 1 dobimo ζ: med 0 < ζ < 1 je M = e^(−πζ/√(1−ζ²)) natanko tedaj, ko je ζ = −ln M/√(π² + ln²M).
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#naloga3-zeta
besedilo: »(a) Iz $M_p = e^{-\pi\zeta/\sqrt{1 - \zeta^2}}$ z logaritmom in kvadriranjem dobimo $(\ln M_p)^2(1 - \zeta^2) = \pi^2\zeta^2$. Ker je $\ln M_p < 0$, je pozitivna rešitev $\zeta = \dfrac{-\ln M_p}{\sqrt{\pi^2 + (\ln M_p)^2}}$.« -/
theorem os_zeta (M ζ : ℝ) (hM : 0 < M) (hM1 : M < 1) (h0 : 0 < ζ) (h1 : ζ < 1) : (M = exp (-π * ζ / √(1 - ζ ^ 2)) → Real.log M ^ 2 * (1 - ζ ^ 2) = π ^ 2 * ζ ^ 2) ∧ Real.log M < 0 ∧ (M = exp (-π * ζ / √(1 - ζ ^ 2)) ↔ ζ = -Real.log M / √(π ^ 2 + Real.log M ^ 2)) := by
  (have hl := Real.log_neg hM hM1; have p : 0 < 1 - ζ ^ 2 := by nlinarith); have r := Real.sqrt_pos.mpr p
  (have r2 := Real.sq_sqrt p.le; have k : M = exp (-π * ζ / √(1 - ζ ^ 2)) ↔ Real.log M * √(1 - ζ ^ 2) = -π * ζ := by rw [lge hM, eq_div_iff r.ne']); have k2 : Real.log M * √(1 - ζ ^ 2) = -π * ζ ↔ Real.log M ^ 2 * (1 - ζ ^ 2) = π ^ 2 * ζ ^ 2 := by
    constructor
    · intro h; have := congrArg (· ^ 2) h; simp only [mul_pow, r2] at this; linarith
    · (intro h; have h2 : (-Real.log M * √(1 - ζ ^ 2)) ^ 2 = (π * ζ) ^ 2 := by rw [mul_pow, mul_pow, r2]; linarith); have := (sq_eq_sq₀ (mul_nonneg (by linarith) r.le) (by positivity)).mp h2
      linarith
  (have q : 0 < π ^ 2 + Real.log M ^ 2 := by positivity); refine ⟨fun h => k2.mp (k.mp h), hl, ?_⟩
  (have z : ζ * √(π ^ 2 + Real.log M ^ 2) = -Real.log M ↔ ζ ^ 2 * (π ^ 2 + Real.log M ^ 2) = Real.log M ^ 2 := by rw [← sq_eq_sq₀ (by positivity) (by linarith), mul_pow, Real.sq_sqrt q.le, neg_sq]); rw [k, k2, eq_div_iff (Real.sqrt_pos.mpr q).ne', z]
  constructor <;> intro h <;> linarith
example := os_zeta (1 / 2) (1 / 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Ojačenje.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#naloga3-ojacenje
besedilo: »(b) Ojačenje: $K = 8/2 = 4$ (v $\mathrm{mm/V}$).« -/
theorem os_ojacenje (K : ℝ) : (K * 2 = 8 ↔ K = 4) ∧ (8 / 2 : ℝ) = 4 := by refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩
/-- pomozno -/ theorem l4 : 1.38629 < Real.log 4 ∧ Real.log 4 < 1.3863 ∧ -Real.log 0.25 = Real.log 4 := by
  ((have e : Real.log 4 = 2 * Real.log 2 := by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.log_pow]; norm_num); have a := Real.log_two_gt_d9); have b := Real.log_two_lt_d9; exact ⟨by linarith, by linarith, by rw [← Real.log_inv]; norm_num⟩
/-- pomozno -/ theorem oz {l : ℝ} (h1 : 1.38629 < l) (h2 : l < 1.38631) : 0.4036 < l / √(π ^ 2 + l ^ 2) ∧ l / √(π ^ 2 + l ^ 2) < 0.4038 := by
  ((have a := Real.pi_gt_d6; have b := Real.pi_lt_d6; have q : 0 < √(π ^ 2 + l ^ 2) := by positivity); rw [lt_div_iff₀ q, div_lt_iff₀ q]); constructor
  ((have : √(π ^ 2 + l ^ 2) < 3.4342 := (Real.sqrt_lt' (by norm_num)).mpr (by nlinarith)); linarith); ((have : 3.4337 < √(π ^ 2 + l ^ 2) := Real.lt_sqrt_of_sq_lt (by nlinarith)); linarith)
/-- Prenihaj in razmernik dušenja, z zaokroženim (1,3863) in nezaokroženim logaritmom.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#naloga3-prenihaj
besedilo: »Prenihaj: $M_p = (10 - 8)/8 = 0{,}25$, zato je $\zeta = \dfrac{1{,}3863}{\sqrt{\pi^2 + 1{,}3863^2}} \approx 0{,}404$.« -/
theorem os_prenihaj : ((10 - 8) / 8 : ℝ) = 0.25 ∧ |-Real.log 0.25 - 1.3863| < 0.00005 ∧ |1.3863 / √(π ^ 2 + 1.3863 ^ 2) - 0.404| < 0.0005 ∧ |-Real.log 0.25 / √(π ^ 2 + Real.log 0.25 ^ 2) - 0.404| < 0.0005 := by
  (obtain ⟨a, b, c⟩ := l4; have k := oz (l := 1.3863) (by norm_num) (by norm_num)); have k' := oz (l := Real.log 4) a (by linarith)
  (rw [show Real.log 0.25 ^ 2 = Real.log 4 ^ 2 by rw [← c]; ring, c]); refine ⟨by norm_num, by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith [k.1, k.2], by rw [abs_lt]; constructor <;> linarith [k'.1, k'.2]⟩
/-- pomozno -/ theorem d5 (x : ℝ) : x / 0.05 = 20 * x := by rw [div_eq_iff (by norm_num)]; ring
/-- Dušena frekvenca iz časa vrha t_p = π/ω_d.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#naloga3-wd
besedilo: »Iz časa vrha: $\omega_d = \pi/0{,}050 \approx 62{,}83$ (v $\mathrm{rad/s}$).« -/
theorem os_wd (ωd : ℝ) (h : 0 < ωd) (e : π / ωd = 0.05) : ωd = π / 0.05 ∧ |π / 0.05 - 62.83| < 0.005 := by
  ((have a := Real.pi_gt_d6; have b := Real.pi_lt_d6; refine ⟨?_, by rw [d5, abs_lt]; constructor <;> linarith⟩); rw [div_eq_iff h.ne'] at e); rw [e]; field_simp
example := os_wd (π / 0.05) (by positivity) (by field_simp)
/-- σ iz M_p = e^(−σ t_p) in ω₀ iz ω₀² = ω_d² + σ², z zaokroženima in nezaokroženima vrednostma.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#naloga3-sigma
besedilo: »Iz $M_p = e^{-\sigma t_p}$ dobimo $\sigma = 1{,}3863/0{,}050 \approx 27{,}73$. Potem je $\omega_0 = \sqrt{\omega_d^2 + \sigma^2}$, torej $\sqrt{62{,}83^2 + 27{,}73^2} \approx 68{,}68$.« -/
theorem os_sigma : (∀ σ : ℝ, 0.25 = exp (-σ * 0.05) ↔ σ = Real.log 4 / 0.05) ∧ |1.3863 / 0.05 - (27.73 : ℝ)| < 0.005 ∧ |Real.log 4 / 0.05 - 27.73| < 0.005 ∧ |√(62.83 ^ 2 + 27.73 ^ 2) - 68.68| < 0.005 ∧
    |√((π / 0.05) ^ 2 + (Real.log 4 / 0.05) ^ 2) - 68.68| < 0.005 := by
  obtain ⟨a, b, c⟩ := l4; have p := Real.pi_gt_d6; have p' := Real.pi_lt_d6; refine ⟨fun σ => ?_, by rw [abs_lt]; constructor <;> norm_num, by rw [d5, abs_lt]; constructor <;> linarith, ?_, ?_⟩
  · (rw [lge (by norm_num), eq_div_iff (by norm_num), ← c]); constructor <;> intro h <;> linarith
  · rw [abs_lt, neg_lt_sub_iff_lt_add, sub_lt_iff_lt_add]; exact ⟨by rw [← sub_lt_iff_lt_add']; exact Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)⟩
  · (have l1 : 62.8318 < π / 0.05 := by rw [d5]; linarith); have l2 : π / 0.05 < 62.8319 := by rw [d5]; linarith
    (have l3 : 27.7258 < Real.log 4 / 0.05 := by rw [d5]; linarith); have l4 : Real.log 4 / 0.05 < 27.7261 := by rw [d5]; linarith
    rw [abs_lt, neg_lt_sub_iff_lt_add, sub_lt_iff_lt_add]; exact ⟨by rw [← sub_lt_iff_lt_add']; exact Real.lt_sqrt_of_sq_lt (by nlinarith), (Real.sqrt_lt' (by norm_num)).mpr (by nlinarith)⟩
/-- Koeficienti prenosne funkcije (nezaokroženi σ = ln 4/0,05 in ω_d = π/0,05).
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#naloga3-imenovalec
besedilo: »Imenovalec: $2\sigma \approx 55{,}5$ in $\omega_0^2 \approx 4717$, števec $K\omega_0^2 \approx 18\,870$. Prenosna funkcija je $G(s) \approx \dfrac{18\,870}{s^2 + 55{,}5s + 4717}$.« -/
theorem os_imenovalec (σ ωd : ℝ) (h1 : σ = Real.log 4 / 0.05) (h2 : ωd = π / 0.05) : |2 * σ - 55.5| < 0.05 ∧ |ωd ^ 2 + σ ^ 2 - 4717| < 0.5 ∧ |4 * (ωd ^ 2 + σ ^ 2) - 18870| < 5 := by
  (obtain ⟨a, b, c⟩ := l4; have p := Real.pi_gt_d6; have p' := Real.pi_lt_d6; have l1 : 62.8318 < ωd := by rw [h2, d5]; linarith); have l2 : ωd < 62.8319 := by rw [h2, d5]; linarith
  ((have l3 : 27.7258 < σ := by rw [h1, d5]; linarith); have l4 : σ < 27.7261 := by rw [h1, d5]; linarith); refine ⟨by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> nlinarith, by rw [abs_lt]; constructor <;> nlinarith⟩
example := os_imenovalec _ _ rfl rfl
/-- Umiritveni čas po oceni 4/σ.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#naloga3-umiritev
besedilo: »(c) Umiritveni čas: približno $4/27{,}73 \approx 0{,}144$ sekunde.« -/
theorem os_umiritev : |(4 / 27.73 : ℝ) - 0.144| < 0.0005 := by rw [abs_lt]; constructor <;> norm_num
/-- Odgovor: 10 pomikov na sekundo dopušča 0,10 s na pomik, umiritev 4/σ pa traja približno 0,14 s > 0,10 s.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#naloga3-odgovor
besedilo: »Odgovor: $K = 4\,\mathrm{mm/V}$, $\zeta \approx 0{,}40$, $\omega_0 \approx 68{,}7\,\mathrm{rad/s}$. Za $10$ pomikov na sekundo bi smel pomik trajati največ $0{,}10\,\mathrm{s}$, naprava pa potrebuje okoli $0{,}14\,\mathrm{s}$« -/
theorem os_odgovor (σ : ℝ) (h : σ = Real.log 4 / 0.05) : (8 / 2 : ℝ) = 4 ∧ |-Real.log 0.25 / √(π ^ 2 + Real.log 0.25 ^ 2) - 0.40| < 0.005 ∧ |√((π / 0.05) ^ 2 + σ ^ 2) - 68.7| < 0.05 ∧ (1 / 10 : ℝ) = 0.10 ∧
    |4 / σ - 0.14| < 0.005 ∧ 0.10 < 4 / σ := by
  (have a := abs_lt.mp os_prenihaj.2.2.2; have b := abs_lt.mp os_sigma.2.2.1; have c := abs_lt.mp os_sigma.2.2.2.2; rw [← h] at b c; have s0 : 0 < σ := by linarith [b.1]); have d1 : 0.144 < 4 / σ := by rw [lt_div_iff₀ s0]; linarith [b.2]
  (have d2 : 4 / σ < 0.1445 := by rw [div_lt_iff₀ s0]; linarith [b.1]); refine ⟨by norm_num, by rw [abs_lt]; constructor <;> linarith [a.1, a.2], by rw [abs_lt]; constructor <;> linarith [c.1, c.2], by norm_num, by rw [abs_lt]; constructor <;> linarith, by linarith⟩
example := os_odgovor _ rfl

/-! ## Na sliki, v stroki in kviz -/
/-- σ = 0: nihanje se ponavlja; σ < 0: odmiki vrhov ob nπ/ω rastejo; podvojena σ in ω: enaka višina prvega vrha, odziv pa je y(2t).
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#na-sliki
besedilo: »V aplikaciji najprej nastavi $\sigma = 0$: nihanje se ponavlja z nespremenjeno amplitudo. Nato $\sigma$ zmanjšaj pod nič; vsak naslednji vrh je višji, sistem je nestabilen. Nazadnje podvoji $\sigma$ in $\omega$ hkrati, z $1$ in $4$ na $2$ in $8$. Višina prvega vrha se ne spremeni, saj je odvisna samo od razmerja $\sigma/\omega$, vse skupaj pa se zgodi dvakrat hitreje.« -/
theorem na_sliki (σ ω : ℝ) (hω : 0 < ω) (y : ℝ → ℝ → ℝ → ℝ) (hy : ∀ a b t, y a b t = 1 - exp (-a * t) * (cos (b * t) + a / b * sin (b * t))) :
    (∀ t, y 0 ω (t + 2 * π / ω) = y 0 ω t) ∧ (σ < 0 → ∀ n : ℕ, |y σ ω (n * π / ω) - 1| < |y σ ω ((n + 1 : ℕ) * π / ω) - 1|) ∧ (∀ t, y (2 * σ) (2 * ω) t = y σ ω (2 * t)) ∧
    y (2 * σ) (2 * ω) (π / (2 * ω)) = y σ ω (π / ω) ∧ y σ ω (π / ω) = 1 + exp (-π * (σ / ω)) := by
  (have w := hω.ne'; have d : ∀ t, y (2 * σ) (2 * ω) t = y σ ω (2 * t) := fun t => by rw [hy, hy, mul_div_mul_left _ _ two_ne_zero, show -(2 * σ) * t = -σ * (2 * t) by ring, show 2 * ω * t = ω * (2 * t) by ring]); have v : ∀ n : ℕ, |y σ ω (n * π / ω) - 1| = exp (-σ * (n * π / ω)) := fun n => by
    rw [hy, mul_div_cancel₀ _ w, Real.sin_nat_mul_pi, mul_zero, add_zero, sub_sub_cancel_left, abs_neg, abs_mul, abs_of_pos (exp_pos _), Real.cos_nat_mul_pi, abs_pow, abs_neg, abs_one, one_pow, mul_one]
  refine ⟨fun t => ?_, fun hs n => ?_, d, by rw [d]; congr 1; field_simp, ?_⟩
  · rw [hy, hy, show ω * (t + 2 * π / ω) = ω * t + 2 * π by field_simp, Real.cos_add_two_pi, Real.sin_add_two_pi]; simp
  · (rw [v, v, Real.exp_lt_exp]; refine mul_lt_mul_of_pos_left ?_ (by linarith)); refine div_lt_div_of_pos_right (mul_lt_mul_of_pos_right ?_ pi_pos) hω
    push_cast; linarith
  · rw [hy, mul_div_cancel₀ _ w, Real.cos_pi, Real.sin_pi, show -σ * (π / ω) = -π * (σ / ω) by ring]; ring
example := na_sliki 1 4 (by norm_num) (fun a b t => 1 - exp (-a * t) * (cos (b * t) + a / b * sin (b * t))) fun _ _ _ => rfl
/-- Prenihaj pri ζ = 0,7.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#zeta-07
besedilo: »Projektanti zato pogosto izberejo $\zeta$ okoli $0{,}7$: prenihaj je približno $4{,}6\,\%$« -/
theorem zeta07 : |exp (-π * 0.7 / √(1 - 0.7 ^ 2)) - 0.046| < 0.0005 := by
  (have p := Real.pi_gt_d6; have p' := Real.pi_lt_d6; have q1 : 0.71414 < √(1 - 0.7 ^ 2 : ℝ) := Real.lt_sqrt_of_sq_lt (by norm_num)); have q2 : √(1 - 0.7 ^ 2 : ℝ) < 0.71415 := (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
  generalize √(1 - 0.7 ^ 2 : ℝ) = r at q1 q2
  (have r0 : 0 < r := by linarith); have c := (exB (x := 0.77) (l := 0.0459) (u := 1) 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num [Finset.sum_range_succ, Nat.factorial]) (by norm_num [Finset.sum_range_succ, Nat.factorial])).1
  (have d := (exB (x := 0.7698) (l := 0.01) (u := 0.0461) 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num [Finset.sum_range_succ, Nat.factorial]) (by norm_num [Finset.sum_range_succ, Nat.factorial])).2); push_cast at c d
  ((have b1 : -(4 * 0.77) < -π * 0.7 / r := by rw [lt_div_iff₀ r0]; nlinarith); have b2 : -π * 0.7 / r < -(4 * 0.7698) := by rw [div_lt_iff₀ r0]; nlinarith); have c' := exp_lt_exp.mpr b1; have d' := exp_lt_exp.mpr b2; rw [abs_lt]; constructor <;> linarith
/-- Prenosna funkcija od izbire vhoda ni odvisna: razmerji slik za katera koli vhoda z U₁, U₂ ≠ 0 sta enaki.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#kviz-prenosna
besedilo: »$G(s) = Y(s)/U(s)$ pri ničelnih začetnih pogojih. Ker je sistem linearen, od izbire vhoda ni odvisna.« -/
theorem kviz_prenosna (T K s Y₁ U₁ Y₂ U₂ : ℝ) (h : T * s + 1 ≠ 0) (h1 : U₁ ≠ 0) (h2 : U₂ ≠ 0) (e1 : T * s * Y₁ + Y₁ = K * U₁) (e2 : T * s * Y₂ + Y₂ = K * U₂) : Y₁ / U₁ = Y₂ / U₂ := by rw [(prenosna T K s h Y₁ U₁ h1).mp e1, (prenosna T K s h Y₂ U₂ h2).mp e2]
example := kviz_prenosna 1 2 0 2 1 4 2 (by norm_num) one_ne_zero two_ne_zero (by norm_num) (by norm_num)
/-- Izračunana limita je res 2, čeprav sistem ni stabilen (pola imata realni del 0,5).
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#kviz-limita
besedilo: »Pri $s = 0$ v imenovalcu ostane $3$, zato je limita res $2$.« -/
theorem kviz_limita : (6 / (0 ^ 2 - 0 + 3) : ℝ) = 2 ∧ Tendsto (fun s : ℝ => 6 / (s ^ 2 - s + 3)) (𝓝 0) (𝓝 2) ∧ ∀ s : ℂ, s ^ 2 - s + 3 = 0 → s.re = 0.5 := by
  (have e : (6 / (0 ^ 2 - 0 + 3) : ℝ) = 2 := by norm_num); refine ⟨e, ?_, fun s => (napaka_koeficienti s).2.1⟩
  (have : Tendsto (fun s : ℝ => 6 / (s ^ 2 - s + 3)) (𝓝 0) (𝓝 (6 / (0 ^ 2 - 0 + 3))) := tendsto_const_nhds.div (Continuous.tendsto (by fun_prop) 0) (by norm_num)); rwa [e] at this
example := kviz_limita.2.2 1
/-- Statično ojačenje prvega senzorja.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#kviz-ojacenje
besedilo: »Statično ojačenje je $G_1(0) = 50/2 = 25$, ne kar števec. Ulomek najprej izračunaj pri $s = 0$.« -/
theorem kviz_ojacenje : (50 / (0 + 2) : ℝ) = 50 / 2 ∧ (50 / 2 : ℝ) = 25 ∧ (25 : ℝ) ≠ 50 := by norm_num
/-- Odvisnost od ojačenja na zanki antene iz naloge 1: za 0 < K_r < 7 so vsi poli levo, pri K_r = 7 je par ±j√10 na imaginarni osi, za K_r > 7 je pol v desni polovici.
trditev: UNI-ULFS-NMEHATR/prenosne-funkcije#kviz-prehod
besedilo: »Poli zaprte zanke rešijo $1 + GH = 0$ in so odvisni od ojačenja regulatorja. Ko par preide imaginarno os, nihanje ne zamira več, ampak narašča.« -/
theorem kviz_prehod : (∀ K : ℝ, 0 < K → K < 7 → ∀ s : ℂ, s ^ 3 + 7 * s ^ 2 + 10 * s + 10 * K = 0 → s.re < 0) ∧ (Complex.I * √10) ^ 3 + 7 * (Complex.I * √10) ^ 2 + 10 * (Complex.I * √10) + 10 * (7 : ℝ) = 0 ∧ ∀ K : ℝ, 7 < K → ∃ s : ℂ, s ^ 3 + 7 * s ^ 2 + 10 * s + 10 * K = 0 ∧ 0 < s.re := by
  refine ⟨fun K h0 h1 => (ant K).mpr ⟨h0, h1⟩, ?_, fun K hK => ?_⟩
  · have := (antena_meja (Complex.I * √10)).2.mpr (Or.inl rfl); push_cast; linear_combination (Complex.I * √10 + 7) * this
  · (by_contra H; push Not at H; refine absurd ((ant K).mp fun s hs => ?_).2 (by linarith)); refine lt_of_le_of_ne (H s hs) fun e => ?_
    (have hs' : s = s.im * Complex.I := by conv_lhs => rw [← Complex.re_add_im s, e]; simp); rw [hs'] at hs
    ((have r := congrArg Complex.re hs; have i := congrArg Complex.im hs; simp [pow_succ] at r i; have : s.im * (s.im ^ 2 - 10) = 0 := by linear_combination -i); rcases mul_eq_zero.mp this with h | h); (rw [h] at r; norm_num at r; linarith); (nlinarith)
example := kviz_prehod.1 1 one_pos (by norm_num)
example := kviz_prehod.2.2 8 (by norm_num)

end Evklid.Lekcije.UNI_ULFS_NMEHATR.PrenosneFunkcije
