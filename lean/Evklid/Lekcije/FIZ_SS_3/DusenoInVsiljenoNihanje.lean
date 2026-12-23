/-
vir: content/lessons/FIZ-SS-3/duseno-in-vsiljeno-nihanje.md
sha256: 2283b38d79e04c4404530d02cad0e2ad75a35b17d2133b9364c6f49d00439839
Model: količine so realna števila v osnovnih enotah SI (kjer je račun v cm ali mm, je to povedano). Dušeno nihanje opisuje
amplituda A(t) (`Dusenje A`): zvezna, pozitivna in v enakih časih se zmanjša za enak faktor; iz tega so izpeljani zakon z
razpolovnim in s karakterističnim časom. Energija nihala je delo pri raztegu vzmeti, k x₀²/2 (`En k x₀`). Lastno nihanje uteži na vzmeti
(`VzmetnoNihanje m k x v a`): 2. Newtonov zakon m·a = −k·x; pri nihajnem krogu je m = L, k = 1/C, x naboj. `amp s d r` = s/√((1 − r²)² + (d r)²) je amplituda pri razmerju frekvenc r = ν/ν₀ (formula grafov lekcije).
Zaokrožene vrednosti so dokazane z mejami, ki ustrezajo zapisanim mestom.
Ni v Leanu: vzroki dušenja, izguba v toploto kot pojav, prehodni pojav in da se vsiljeno nihanje ustali pri frekvenci vzbujevalnika
(enačba vsiljenega nihanja; formula za amplitudo je vzeta iz grafov lekcije); da se nihajni čas pri šibkem dušenju skoraj ne spremeni; širina vrha; zgodbe (brv, pralni stroj, nebotičnik, gugalnica,
struna), risbe, stolpci in simulacije.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_3.DusenoInVsiljenoNihanje

open Real Filter Topology

/-! ## Osnove -/

/-- Centimeter. -/
noncomputable def cm : ℝ := 1 / 100
/-- Prožnostna energija vzmeti pri raztegu x₀ kot delo sile k x. -/
noncomputable def En (k x₀ : ℝ) : ℝ := ∫ x in (0 : ℝ)..x₀, k * x
/-- Amplituda dušenega nihanja: v enakih časih se spremeni za enak faktor. -/
structure Dusenje (A : ℝ → ℝ) : Prop where
  zvezna : Continuous A
  poz : ∀ t, 0 < A t
  faktor : ∀ s, ∃ q, ∀ t, A (t + s) = q * A t
/-- Amplituda vsiljenega nihanja pri razmerju frekvenc r (s je odmik pri stalni sili, d mera dušenja). -/
noncomputable def amp (s d r : ℝ) : ℝ := s / √((1 - r ^ 2) ^ 2 + (d * r) ^ 2)
/-- Krožna frekvenca uteži na vzmeti. -/
noncomputable def om (k m : ℝ) : ℝ := √(k / m)

/-- Nihanje uteži z maso m na vzmeti s koeficientom k: v je odvod x, a odvod v, m·a = −k·x. -/
structure VzmetnoNihanje (m k : ℝ) (x v a : ℝ → ℝ) : Prop where
  hx : ∀ t, HasDerivAt x (v t) t
  hv : ∀ t, HasDerivAt v (a t) t
  N : ∀ t, m * a t = -k * x t

/-- pomozno -/
theorem om_poz {k m : ℝ} (hk : 0 < k) (hm : 0 < m) : 0 < om k m := Real.sqrt_pos.2 (by positivity)
/-- pomozno -/
theorem om_sq {k m : ℝ} (hk : 0 < k) (hm : 0 < m) : om k m ^ 2 = k / m := Real.sq_sqrt (by positivity)

/-- pomozno -/
theorem odvod_cos (w t : ℝ) : HasDerivAt (fun t => cos (w * t)) (-w * sin (w * t)) t :=
  (((hasDerivAt_id' t).const_mul w).cos).congr_deriv (by ring)
/-- pomozno -/
theorem odvod_sin (w t : ℝ) : HasDerivAt (fun t => sin (w * t)) (w * cos (w * t)) t :=
  (((hasDerivAt_id' t).const_mul w).sin).congr_deriv (by ring)
/-- pomozno -/
theorem konst (f : ℝ → ℝ) (h : ∀ t, HasDerivAt f 0 t) (t s : ℝ) : f t = f s :=
  is_const_of_deriv_eq_zero (fun t => (h t).differentiableAt) (fun t => (h t).deriv) t s

/-- Iz m·a = −k·x: a = −ω²x.
pomozno -/
theorem pospesek {m k : ℝ} {x v a : ℝ → ℝ} (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a) (t : ℝ) :
    a t = -om k m ^ 2 * x t := by
  have := h.N t
  rw [om_sq hk hm]; field_simp; linarith

/-- Splošna rešitev 2. Newtonovega zakona pri danih začetnih x(0), v(0).
pomozno -/
theorem resitev {m k : ℝ} {x v a : ℝ → ℝ} (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a) (t : ℝ) :
    x t = x 0 * cos (om k m * t) + v 0 / om k m * sin (om k m * t) ∧
      v t = v 0 * cos (om k m * t) - om k m * x 0 * sin (om k m * t) := by
  have hw := om_poz hk hm
  have ha := pospesek hm hk h
  generalize om k m = w at *
  have h1 : x t * cos (w * t) - v t / w * sin (w * t) = x 0 := by
    have := konst (fun t => x t * cos (w * t) - v t / w * sin (w * t)) (fun t =>
      (((h.hx t).mul (odvod_cos w t)).sub (((h.hv t).div_const w).mul (odvod_sin w t))).congr_deriv
        (by rw [ha]; field_simp; ring)) t 0
    simpa using this
  have h2 : x t * sin (w * t) + v t / w * cos (w * t) = v 0 / w := by
    have := konst (fun t => x t * sin (w * t) + v t / w * cos (w * t)) (fun t =>
      (((h.hx t).mul (odvod_sin w t)).add (((h.hv t).div_const w).mul (odvod_cos w t))).congr_deriv
        (by rw [ha]; field_simp; ring)) t 0
    simpa using this
  have hs := sin_sq_add_cos_sq (w * t)
  have hx : x t = x 0 * cos (w * t) + v 0 / w * sin (w * t) := by
    linear_combination (-x t) * hs + cos (w * t) * h1 + sin (w * t) * h2
  have hvw : v t / w = v 0 / w * cos (w * t) - x 0 * sin (w * t) := by
    linear_combination (-(v t / w)) * hs - sin (w * t) * h1 + cos (w * t) * h2
  refine ⟨hx, ?_⟩
  have : v t = w * (v t / w) := by field_simp
  rw [this, hvw]; field_simp

/-- Utež iz lekcije (m = 0,4, k = 40, ω = 10), spuščena iz x₀ = 0,05.
pomozno -/
theorem zgled_cos : VzmetnoNihanje 0.4 40 (fun t => 0.05 * cos (10 * t)) (fun t => -0.5 * sin (10 * t))
    (fun t => -5 * cos (10 * t)) where
  hx t := ((odvod_cos 10 t).const_mul 0.05).congr_deriv (by ring)
  hv t := ((odvod_sin 10 t).const_mul (-0.5)).congr_deriv (by ring)
  N t := by ring

/-- Ista utež, ki gre ob t = 0 skozi ravnovesno lego.
pomozno -/
theorem zgled_sin : VzmetnoNihanje 0.4 40 (fun t => 0.05 * sin (10 * t)) (fun t => 0.5 * cos (10 * t))
    (fun t => -5 * sin (10 * t)) where
  hx t := ((odvod_sin 10 t).const_mul 0.05).congr_deriv (by ring)
  hv t := ((odvod_cos 10 t).const_mul 0.5).congr_deriv (by ring)
  N t := by ring

/-- pomozno -/
theorem om_zgled : om 40 0.4 = 10 := by
  rw [om, show (40 : ℝ) / 0.4 = 10 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- Najmanjša perioda pri izpustu iz mirovanja v legi x(0) ≠ 0.
pomozno -/
theorem perioda {m k : ℝ} {x v a : ℝ → ℝ} (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a) (hx : x 0 ≠ 0)
    (hv : v 0 = 0) : IsLeast {T | 0 < T ∧ ∀ t, x (t + T) = x t} (2 * π / om k m) := by
  have hw := om_poz hk hm
  have e : ∀ t, x t = x 0 * cos (om k m * t) := fun t => by rw [(resitev hm hk h t).1, hv]; ring
  generalize om k m = w at *
  have hp := pi_pos
  constructor
  · refine ⟨by positivity, fun t => ?_⟩
    rw [e, e t, mul_add, mul_div_cancel₀ _ hw.ne', cos_add_two_pi]
  · rintro T ⟨hT, hper⟩
    have h0 := hper 0
    rw [zero_add, e T] at h0
    have h1 : cos (w * T) = 1 := mul_left_cancel₀ hx (by rw [h0, mul_one])
    obtain ⟨n, hn⟩ := (cos_eq_one_iff _).1 h1
    have hpos : 0 < (n : ℝ) * (2 * π) := by rw [hn]; positivity
    have hn0 : (0 : ℝ) < n := pos_of_mul_pos_left hpos (by positivity)
    have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast Int.cast_pos.1 hn0
    rw [div_le_iff₀ hw]; nlinarith

/-- pomozno -/
theorem pim : 3.141592 < π ∧ π < 3.141593 := ⟨pi_gt_d6, pi_lt_d6⟩
/-- pomozno -/
theorem l2 : 0.6931471 < log 2 ∧ log 2 < 0.6931472 := by
  constructor <;> linarith [log_two_gt_d9, log_two_lt_d9]
/-- pomozno -/
theorem En_eq (k x : ℝ) : En k x = 1 / 2 * k * x ^ 2 := by
  rw [En, intervalIntegral.integral_const_mul, integral_id]; ring
/-- Enak faktor v enakih časih pomeni eksponentno funkcijo.
pomozno -/
theorem eksp {A : ℝ → ℝ} (h : Dusenje A) : ∃ c, ∀ t, A t = A 0 * exp (t * c) := by
  have h0 := h.poz 0
  have hq : ∀ t s, A (t + s) = A s / A 0 * A t := fun t s => by
    obtain ⟨q, hq⟩ := h.faktor s
    have e := hq 0
    rw [zero_add] at e
    rw [hq t, e]; field_simp
  have hadd : ∀ t s, log (A (t + s) / A 0) = log (A t / A 0) + log (A s / A 0) := fun t s => by
    rw [← log_mul (div_pos (h.poz t) h0).ne' (div_pos (h.poz s) h0).ne', hq t s]; congr 1; field_simp
  have hc : Continuous fun t => log (A t / A 0) :=
    (h.zvezna.div_const _).log fun t => (div_pos (h.poz t) h0).ne'
  refine ⟨log (A 1 / A 0), fun t => ?_⟩
  have e := map_real_smul (AddMonoidHom.mk' (fun t => log (A t / A 0)) hadd) hc t 1
  simp only [AddMonoidHom.mk'_apply, smul_eq_mul, mul_one] at e
  rw [← e, exp_log (div_pos (h.poz t) h0)]; field_simp
/-- pomozno -/
theorem razp {A : ℝ → ℝ} {T : ℝ} (h : Dusenje A) (hT : 0 < T) (h2 : A T = A 0 / 2) (t : ℝ) :
    A t = A 0 * (1 / 2) ^ (t / T) := by
  obtain ⟨c, hc⟩ := eksp h
  have h0 := h.poz 0
  have e : exp (T * c) = 1 / 2 := mul_left_cancel₀ h0.ne' (by rw [← hc, h2]; ring)
  have e1 : T * c = log (1 / 2) := by rw [← e, log_exp]
  rw [hc t, rpow_def_of_pos (by norm_num), ← e1]; congr 2; field_simp
/-- pomozno -/
theorem kar {A : ℝ → ℝ} {τ : ℝ} (h : Dusenje A) (hτ : 0 < τ) (h2 : A τ = A 0 / exp 1) (t : ℝ) :
    A t = A 0 * exp (-t / τ) := by
  obtain ⟨c, hc⟩ := eksp h
  have h0 := h.poz 0
  have e : exp (τ * c) = exp (-1) := mul_left_cancel₀ h0.ne' (by rw [← hc, h2, exp_neg]; rfl)
  have e1 : τ * c = -1 := exp_injective e
  rw [hc t]; congr 2; rw [eq_div_iff hτ.ne']; linear_combination t * e1
/-- Amplituda z razpolovnim časom T.
pomozno -/
theorem dus_zgled (a T : ℝ) (ha : 0 < a) : Dusenje (fun t => a * (1 / 2) ^ (t / T)) := by
  refine ⟨?_, fun t => by positivity, fun s => ⟨(1 / 2) ^ (s / T), fun t => ?_⟩⟩
  · exact continuous_const.mul (Continuous.rpow continuous_const (continuous_id.div_const _) fun _ => Or.inl (by norm_num))
  · rw [add_div, rpow_add (by norm_num)]; ring
/-- pomozno -/
theorem dus_zgled2 (a T : ℝ) (hT : 0 < T) :
    (fun t => a * (1 / 2 : ℝ) ^ (t / T)) T = (fun t => a * (1 / 2 : ℝ) ^ (t / T)) 0 / 2 := by
  simp only [div_self hT.ne', zero_div, rpow_zero, rpow_one]; ring
/-- pomozno -/
theorem dus_e (a : ℝ) (ha : 0 < a) : Dusenje (fun t => a * exp (-t / 1)) := by
  refine ⟨by fun_prop, fun t => by positivity, fun s => ⟨exp (-s), fun t => ?_⟩⟩
  rw [show -(t + s) / 1 = -s + -t / 1 by ring, exp_add]; ring

/-! ## Razlaga 2 in 3 -/

/-- Razlaga 2: če se amplituda v enakih časih zmanjša za enak faktor in se v času T razpolovi, je A(t) = A(0)·(½)^(t/T).
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#razpolovni-zakon
besedilo: »$$x_0(t) = x_0(0) \cdot \left(\frac{1}{2}\right)^{t/t_{1/2}}$$« -/
theorem razpolovni_zakon (A : ℝ → ℝ) (T : ℝ) (h : Dusenje A) (hT : 0 < T) (h2 : A T = A 0 / 2) (t : ℝ) :
    A t = A 0 * (1 / 2) ^ (t / T) := razp h hT h2 t
example := razpolovni_zakon _ 3 (dus_zgled 4 3 (by norm_num)) (by norm_num) (dus_zgled2 4 3 (by norm_num)) 6
/-- Razlaga 2: isti zakon z osnovo e; τ je čas, v katerem amplituda pade na 1/e začetne.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#zakon-z-e
besedilo: »$$x_0(t) = x_0(0) \cdot e^{-t/\tau}$$« -/
theorem zakon_z_e (A : ℝ → ℝ) (τ : ℝ) (h : Dusenje A) (hT : 0 < τ) (h2 : A τ = A 0 / exp 1) (t : ℝ) :
    A t = A 0 * exp (-t / τ) := kar h hT h2 t
example := zakon_z_e _ 1 (dus_e 4 (by norm_num)) (by norm_num) (by simp [exp_neg]; ring) 2
/-- Razlaga 2: 1/e ≈ 37 %, razpolovni čas je τ ln 2 ≈ 0,69 τ; pri T = 3 s je τ ≈ 4,3 s.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#karakteristicni-cas
besedilo: »v njem amplituda pade na $\frac{1}{e} \approx 37\,\%$ začetne. Zvezo med obema časoma lahko preveriš s kalkulatorjem: $t_{1/2} = \tau \ln 2 \approx 0{,}69\,\tau$. Na grafu zgoraj je $t_{1/2} = 3\,\mathrm{s}$ in $\tau \approx 4{,}3\,\mathrm{s}$« -/
theorem karakteristicni_cas (A : ℝ → ℝ) (T τ : ℝ) (h : Dusenje A) (hτ : 0 < τ) (h1 : A T = A 0 / 2)
    (h2 : A τ = A 0 / exp 1) :
    A τ = 1 / exp 1 * A 0 ∧ |1 / exp 1 - 0.37| < 0.005 ∧ T = τ * log 2 ∧ |log 2 - 0.69| < 0.005 ∧
      (T = 3 → |τ - 4.3| < 0.05) := by
  obtain ⟨a, b⟩ := l2
  have e1 := exp_one_gt_d9; have e2 := exp_one_lt_d9
  have h0 := h.poz 0
  have hk := kar h hτ h2 T
  have e : T = τ * log 2 := by
    have h3 : exp (-T / τ) = exp (-log 2) := by
      rw [exp_neg (log 2), exp_log (by norm_num)]
      exact mul_left_cancel₀ h0.ne' (by rw [← hk, h1]; ring)
    have h4 := exp_injective h3
    rw [div_eq_iff hτ.ne'] at h4; linarith
  refine ⟨by rw [h2]; ring, ?_, e, by rw [abs_lt]; constructor <;> linarith, ?_⟩
  · rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (exp_pos 1), div_lt_iff₀ (exp_pos 1)]
    constructor <;> norm_num <;> linarith
  · intro h3; rw [h3] at e; rw [abs_lt]; constructor <;> nlinarith
/-- pomozno -/
theorem dus_e_razp : (fun t => 4 * exp (-t / 1)) (log 2) = (fun t => 4 * exp (-t / 1)) 0 / 2 := by
  simp only [div_one, exp_neg, exp_log (show (0 : ℝ) < 2 by norm_num), exp_zero]; norm_num
example := karakteristicni_cas _ (log 2) 1 (dus_e 4 (by norm_num)) (by norm_num) dus_e_razp
  (by simp [exp_neg]; ring)
/-- Premisli: 4 cm z razpolovnim časom 3 s: po 12 s (štirje razpolovni časi) 4/16 = 0,25 cm; amplituda ni nikoli nič, a se nič
približuje poljubno blizu.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#dvanajst-sekund
besedilo: »Po $12\,\mathrm{s}$ (štirje razpolovni časi) je $4\,\mathrm{cm} \cdot \frac{1}{16} = 0{,}25\,\mathrm{cm}$. Po zakonu amplituda nikoli ne pade točno na nič, le vse bolj se približuje nič.« -/
theorem dvanajst_sekund (A : ℝ → ℝ) (h : Dusenje A) (h0 : A 0 = 4) (h1 : A 3 = 2) :
    (12 : ℝ) = 4 * 3 ∧ A 12 = 4 * (1 / 16) ∧ A 12 = 0.25 ∧ (∀ t, A t ≠ 0) ∧ (∀ s t, s < t → A t < A s) ∧
      Tendsto A atTop (𝓝 0) := by
  have e := razp h (T := 3) (by norm_num) (by rw [h0, h1]; norm_num)
  have e2 : ∀ t, A t = 4 * exp (-(log 2 / 3 * t)) := fun t => by
    rw [e t, h0, rpow_def_of_pos (by norm_num), one_div, log_inv]; congr 2; ring
  have e12 : A 12 = 0.25 := by
    rw [e 12, h0, show (12 / 3 : ℝ) = ((4 : ℕ) : ℝ) by norm_num, rpow_natCast]; norm_num
  have hl : 0 < log 2 / 3 := by have := l2.1; positivity
  refine ⟨by norm_num, by rw [e12]; norm_num, e12, fun t => (h.poz t).ne', fun s t hst => ?_, ?_⟩
  · rw [e2, e2]; gcongr
  · rw [show A = fun t => 4 * exp (-(log 2 / 3 * t)) from funext e2, show (0 : ℝ) = 4 * 0 by norm_num]
    exact (tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_id.const_mul_atTop hl)).const_mul 4
example := dvanajst_sekund _ (dus_zgled 4 3 (by norm_num)) (by simp) (by simp; norm_num)
/-- Razlaga 3: energija (delo ∫ k x dx) je ½ k x₀², sorazmerna s kvadratom amplitude; pri polovični ostane četrtina.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#energija
besedilo: »**3. Energija pri dušenju.** Energija nihala je $W = \frac{1}{2} k x_0^2$, torej je sorazmerna s **kvadratom** amplitude. Ko se amplituda razpolovi, ostane le četrtina energije:« -/
theorem energija (k x₀ : ℝ) : En k x₀ = 1 / 2 * k * x₀ ^ 2 ∧ (∀ c, En k (c * x₀) = c ^ 2 * En k x₀) ∧
    En k (x₀ / 2) = 1 / 4 * En k x₀ := by
  simp only [En_eq]; exact ⟨trivial, fun c => by ring, by ring⟩
/-- Razlaga 3: razmerje energij je kvadrat razmerja amplitud.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#razmerje-energij
besedilo: »$$\frac{W'}{W} = \left(\frac{x_0'}{x_0}\right)^2$$« -/
theorem razmerje_energij (k x x' : ℝ) (hk : k ≠ 0) (hx : x ≠ 0) : En k x' / En k x = (x' / x) ^ 2 := by
  rw [En_eq, En_eq]; field_simp
example := razmerje_energij 1 2 1 (by norm_num) (by norm_num)
/-- pomozno -/
theorem kubicni : 0.7937 < (1 / 2 : ℝ) ^ (1 / 3 : ℝ) ∧ (1 / 2 : ℝ) ^ (1 / 3 : ℝ) < 0.7938 := by
  have h : ((1 / 2 : ℝ) ^ (1 / 3 : ℝ)) ^ 3 = 1 / 2 := by
    rw [← rpow_natCast, ← rpow_mul (by norm_num)]; norm_num
  have h0 : 0 < (1 / 2 : ℝ) ^ (1 / 3 : ℝ) := by positivity
  generalize (1 / 2 : ℝ) ^ (1 / 3 : ℝ) = q at *
  constructor
  · by_contra hh
    have : q ^ 3 ≤ 0.7937 ^ 3 := by gcongr; exact not_lt.1 hh
    norm_num at this; linarith
  · by_contra hh
    have : (0.7938 : ℝ) ^ 3 ≤ q ^ 3 := by gcongr; exact not_lt.1 hh
    norm_num at this; linarith
/-- pomozno -/
theorem en_nihaj {A : ℝ → ℝ} (h : Dusenje A) (h2 : A 3 = A 0 / 2) (t : ℝ) :
    A (t + 1) = (1 / 2 : ℝ) ^ (1 / 3 : ℝ) * A t ∧ A (t + 3) = A t / 2 := by
  have e := razp h (T := 3) (by norm_num) h2
  constructor
  · rw [e, e t, add_div, rpow_add (by norm_num)]; ring
  · rw [e, e t, add_div, rpow_add (by norm_num), show (3 / 3 : ℝ) = 1 by norm_num, rpow_one]; ring
/-- Razlaga 3: nihajni čas 1 s, razpolovni čas 3 s: v treh nihajih polovica, v enem nihaju faktor ∛0,5 ≈ 79 %,
energija pa (∛0,5)² ≈ 63 %.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#en-nihaj
besedilo: »V treh nihajih se amplituda razpolovi, zato se amplituda v enem nihaju zmanjša na $\sqrt[3]{0{,}5} \approx 79\,\%$, energija pa na $\left(\sqrt[3]{0{,}5}\right)^2 \approx 63\,\%$.« -/
theorem en_nihaj_amplituda (A : ℝ → ℝ) (k : ℝ) (hk : 0 < k) (h : Dusenje A) (h2 : A 3 = A 0 / 2) (t : ℝ) :
    A (t + 3) = A t / 2 ∧ A (t + 1) = (1 / 2 : ℝ) ^ (1 / 3 : ℝ) * A t ∧ |(1 / 2 : ℝ) ^ (1 / 3 : ℝ) - 0.79| < 0.005 ∧
      En k (A (t + 1)) / En k (A t) = ((1 / 2 : ℝ) ^ (1 / 3 : ℝ)) ^ 2 ∧ |((1 / 2 : ℝ) ^ (1 / 3 : ℝ)) ^ 2 - 0.63| < 0.005 := by
  obtain ⟨a, b⟩ := kubicni
  have hA := (h.poz t).ne'
  refine ⟨(en_nihaj h h2 t).2, (en_nihaj h h2 t).1, by rw [abs_lt]; constructor <;> linarith, ?_, by
    rw [abs_lt]; constructor <;> nlinarith⟩
  rw [razmerje_energij k _ _ hk.ne' hA, (en_nihaj h h2 t).1, mul_div_assoc, div_self hA, mul_one]
example := en_nihaj_amplituda _ 1 (by norm_num) (dus_zgled 4 3 (by norm_num)) (dus_zgled2 4 3 (by norm_num)) 0
/-- Razlaga 3: v vsakem nihaju se izgubi delež energije 1 − (∛0,5)² ≈ 37 %; če amplituda pade za delež p, energija pade za
2p − p², kar se od 2p razlikuje le za p² (pri šibkem dušenju majhno).
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#izguba-v-nihaju
besedilo: »V vsakem nihaju se v toploto spremeni približno $37\,\%$ energije, ki jo nihalo še ima. Pri šibkem dušenju velja priročno pravilo: odstotek izgubljene energije je približno dvakratnik odstotka, za katerega pade amplituda.« -/
theorem izguba_v_nihaju (A : ℝ → ℝ) (k : ℝ) (hk : 0 < k) (h : Dusenje A) (h2 : A 3 = A 0 / 2) (t : ℝ) :
    |(En k (A t) - En k (A (t + 1))) / En k (A t) - 0.37| < 0.005 ∧
      ∀ x p, En k x - En k ((1 - p) * x) = (2 * p - p ^ 2) * En k x := by
  obtain ⟨a, b⟩ := kubicni
  have hA := h.poz t
  refine ⟨?_, fun x p => by rw [En_eq, En_eq]; ring⟩
  rw [(en_nihaj h h2 t).1, En_eq, En_eq]
  generalize (1 / 2 : ℝ) ^ (1 / 3 : ℝ) = q at *
  rw [show (1 / 2 * k * A t ^ 2 - 1 / 2 * k * (q * A t) ^ 2) / (1 / 2 * k * A t ^ 2) = 1 - q ^ 2 by field_simp]
  rw [abs_lt]; constructor <;> nlinarith
example := izguba_v_nihaju _ 1 (by norm_num) (dus_zgled 4 3 (by norm_num)) (dus_zgled2 4 3 (by norm_num)) 0

/-- pomozno -/
theorem cetrt {k x : ℝ} (hk : 0 < k) (hx : 0 ≤ x) (h : En k x = En k 8 / 4) : x = 4 := by
  rw [En_eq, En_eq] at h
  have h1 : k * (x ^ 2 - 16) = 0 := by linarith
  have h2 : x ^ 2 = 4 ^ 2 := by have := (mul_eq_zero.1 h1).resolve_left hk.ne'; linarith
  exact (pow_left_inj₀ hx (by norm_num) two_ne_zero).1 h2
/-- pomozno -/
theorem koren_cetrt : √(1 / 4) = (1 / 2 : ℝ) := by
  rw [show (1 / 4 : ℝ) = (1 / 2) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
/-- pomozno -/
theorem cetrt_prica : En 1 4 = En 1 8 / 4 := by rw [En_eq, En_eq]; norm_num

/-! ## Razlaga 4 do 6: lastna frekvenca, vsiljeno nihanje, resonanca -/

/-- pomozno -/
theorem frekvenca {m k ν : ℝ} {x v a : ℝ → ℝ} (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a) (hx : x 0 ≠ 0)
    (hv : v 0 = 0) : IsLeast {T | 0 < T ∧ ∀ t, x (t + T) = x t} (1 / ν) ↔ ν = 1 / (2 * π) * √(k / m) := by
  have hT := perioda hm hk h hx hv
  have hw := om_poz hk hm
  have hp := pi_pos
  have e : (1 / (2 * π) * √(k / m)) = 1 / (2 * π / om k m) := by rw [one_div_div, om]; ring
  rw [e]
  constructor
  · intro h1; rw [← h1.unique hT, one_div_one_div]
  · rintro rfl; rw [one_div_one_div]; exact hT
/-- Razlaga 4: frekvenca prostega nihanja uteži na vzmeti iz 2. Newtonovega zakona.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#lastna-frekvenca
besedilo: »$$\nu_0 = \frac{1}{2\pi}\sqrt{\frac{k}{m}}$$« -/
theorem lastna_frekvenca (m k ν : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a)
    (hx : x 0 ≠ 0) (hv : v 0 = 0) :
    IsLeast {T | 0 < T ∧ ∀ t, x (t + T) = x t} (1 / ν) ↔ ν = 1 / (2 * π) * √(k / m) := frekvenca hm hk h hx hv
example := lastna_frekvenca _ _ 1 _ _ _ (by norm_num) (by norm_num) zgled_cos (by norm_num) (by simp)
/-- Razlaga 5: pri amplitudi s/√((1 − r²)² + (d r)²) z 0 < d < √2 je vrh pri r = √(1 − d²/2) < 1, torej malo pod lastno
frekvenco; večji d da nižji vrh pri r = 1 (s/d).
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#premik-vrha
besedilo: »vrh je nizek in širok, pomakne se malo k nižji frekvenci.« -/
theorem premik_vrha (s d d' : ℝ) (hs : 0 < s) (h0 : 0 < d) (h1 : d ^ 2 < 2) (hd : d < d') :
    (∀ r, amp s d r ≤ amp s d (√(1 - d ^ 2 / 2))) ∧ √(1 - d ^ 2 / 2) < 1 ∧ amp s d 1 = s / d ∧ amp s d' 1 < amp s d 1 ∧
      ∀ r, 0 < r → r ≠ 1 → amp s d' r < amp s d r := by
  have hq : √(1 - d ^ 2 / 2) ^ 2 = 1 - d ^ 2 / 2 := Real.sq_sqrt (by linarith)
  have e1 : ∀ c, 0 < c → amp s c 1 = s / c := fun c hc => by
    rw [amp]; norm_num; rw [Real.sqrt_sq hc.le]
  have hd' : 0 < d' := h0.trans hd
  have m : 0 < d ^ 2 * (1 - d ^ 2 / 4) := mul_pos (by positivity) (by linarith)
  refine ⟨fun r => ?_, ?_, e1 d h0, ?_, fun r hr hr1 => ?_⟩
  · unfold amp
    have e : (1 - √(1 - d ^ 2 / 2) ^ 2) ^ 2 + (d * √(1 - d ^ 2 / 2)) ^ 2 = d ^ 2 * (1 - d ^ 2 / 4) := by
      rw [mul_pow, hq]; ring
    rw [e]
    have : √(d ^ 2 * (1 - d ^ 2 / 4)) ≤ √((1 - r ^ 2) ^ 2 + (d * r) ^ 2) := by
      apply Real.sqrt_le_sqrt; nlinarith [sq_nonneg (r ^ 2 - (1 - d ^ 2 / 2))]
    have : 0 < √(d ^ 2 * (1 - d ^ 2 / 4)) := Real.sqrt_pos.2 m
    gcongr
  · rw [Real.sqrt_lt' one_pos]; have : 0 < d ^ 2 := by positivity
    linarith
  · rw [e1 d h0, e1 d' hd']; gcongr
  · unfold amp
    have : 0 < (1 - r ^ 2) ^ 2 + (d * r) ^ 2 := by positivity
    have : √((1 - r ^ 2) ^ 2 + (d * r) ^ 2) < √((1 - r ^ 2) ^ 2 + (d' * r) ^ 2) := Real.sqrt_lt_sqrt this.le (by gcongr)
    have : 0 < √((1 - r ^ 2) ^ 2 + (d * r) ^ 2) := by positivity
    gcongr
example := (premik_vrha 1 (1 / 8) (1 / 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2.2.2 2 (by norm_num)
  (by norm_num)
/-- Razlaga 6 (radijski sprejemnik): nihajni krog L q'' = −q/C (m = L, k = 1/C) ima frekvenco 1/(2π√(LC)).
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#nihajni-krog
besedilo: »nihajni krog z lastno frekvenco $\nu_0 = \frac{1}{2\pi\sqrt{LC}}$« -/
theorem nihajni_krog (L C ν : ℝ) (q i i' : ℝ → ℝ) (hL : 0 < L) (hC : 0 < C) (h : VzmetnoNihanje L (1 / C) q i i')
    (hq : q 0 ≠ 0) (hi : i 0 = 0) :
    IsLeast {T | 0 < T ∧ ∀ t, q (t + T) = q t} (1 / ν) ↔ ν = 1 / (2 * π * √(L * C)) := by
  rw [frekvenca hL (by positivity) h hq hi, show 1 / C / L = 1 / (L * C) by field_simp, Real.sqrt_div zero_le_one,
    Real.sqrt_one, one_div_mul_one_div]
/-- pomozno -/
theorem zgled_krog : VzmetnoNihanje 0.4 (1 / 0.025) (fun t => 0.05 * cos (10 * t)) (fun t => -0.5 * sin (10 * t))
    (fun t => -5 * cos (10 * t)) := by
  rw [show (1 / 0.025 : ℝ) = 40 by norm_num]; exact zgled_cos
example := nihajni_krog 0.4 0.025 1 _ _ _ (by norm_num) (by norm_num) zgled_krog (by norm_num) (by simp)

/-! ## Rešena primera 1 in 2 -/

/-- Primer 1: zakon pojemanja amplitude in razmerje energij za dušeno nihanje z razpolovnim časom T.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#obrazca-1
besedilo: »$x_0(t) = x_0(0) \cdot \left(\frac{1}{2}\right)^{t/t_{1/2}}$ in $\frac{W'}{W} = \left(\frac{x_0'}{x_0}\right)^2$« -/
theorem obrazca_1 (A : ℝ → ℝ) (k T t : ℝ) (hk : k ≠ 0) (h : Dusenje A) (hT : 0 < T) (h2 : A T = A 0 / 2) :
    A t = A 0 * (1 / 2) ^ (t / T) ∧ En k (A t) / En k (A 0) = (A t / A 0) ^ 2 :=
  ⟨razp h hT h2 t, razmerje_energij k _ _ hk (h.poz 0).ne'⟩
example := obrazca_1 _ 1 0.4 1.2 (by norm_num) (dus_zgled 12 0.4 (by norm_num)) (by norm_num)
  (dus_zgled2 12 0.4 (by norm_num))
/-- Primer 1: 1,2/0,4 = 3 razpolovni časi.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#letev-casi
besedilo: »Število razpolovnih časov: $\frac{1{,}2\,\mathrm{s}}{0{,}4\,\mathrm{s}} = 3$.« -/
theorem letev_casi : (1.2 / 0.4 : ℝ) = 3 := by norm_num
/-- pomozno -/
theorem letev {A : ℝ → ℝ} (h : Dusenje A) (h0 : A 0 = 12) (h1 : A 0.4 = A 0 / 2) :
    A 0.4 = 6 ∧ A 0.8 = 3 ∧ A 1.2 = 1.5 := by
  have e := razp h (T := 0.4) (by norm_num) h1
  refine ⟨by rw [h1, h0]; norm_num, ?_, ?_⟩
  · rw [e, h0, show (0.8 / 0.4 : ℝ) = ((2 : ℕ) : ℝ) by norm_num, rpow_natCast]; norm_num
  · rw [e, h0, show (1.2 / 0.4 : ℝ) = ((3 : ℕ) : ℝ) by norm_num, rpow_natCast]; norm_num
/-- Primer 1: amplituda (v mm) po 0,4 s, 0,8 s in 1,2 s: 6, 3, 1,5.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#letev-amplituda
besedilo: »Amplituda se trikrat razpolovi: $12\,\mathrm{mm}$ → $6\,\mathrm{mm}$ → $3\,\mathrm{mm}$ → $1{,}5\,\mathrm{mm}$.« -/
theorem letev_amplituda (A : ℝ → ℝ) (h : Dusenje A) (h0 : A 0 = 12) (h1 : A 0.4 = A 0 / 2) :
    A 0.4 = 6 ∧ A (2 * 0.4) = 3 ∧ A (3 * 0.4) = 1.5 := by
  obtain ⟨a, b, c⟩ := letev h h0 h1
  exact ⟨a, by rw [← b]; norm_num, by rw [← c]; norm_num⟩
example := letev_amplituda _ (dus_zgled 12 0.4 (by norm_num)) (by simp) (dus_zgled2 12 0.4 (by norm_num))
/-- Primer 1: razmerje amplitud 1/8, energij (1/8)² = 1/64 ≈ 0,016.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#letev-energija
besedilo: »Razmerje amplitud je $\frac{1}{8}$, energija gre s kvadratom: $\left(\frac{1}{8}\right)^2 = \frac{1}{64} \approx 0{,}016$.« -/
theorem letev_energija (A : ℝ → ℝ) (k : ℝ) (hk : k ≠ 0) (h : Dusenje A) (h0 : A 0 = 12) (h1 : A 0.4 = A 0 / 2) :
    A 1.2 / A 0 = 1 / 8 ∧ En k (A 1.2) / En k (A 0) = (1 / 8) ^ 2 ∧ ((1 / 8) ^ 2 : ℝ) = 1 / 64 ∧ |1 / 64 - (0.016 : ℝ)| < 0.0005 := by
  have e : A 1.2 / A 0 = 1 / 8 := by rw [(letev h h0 h1).2.2, h0]; norm_num
  exact ⟨e, by rw [razmerje_energij k _ _ hk (h.poz 0).ne', e], by norm_num, by rw [abs_lt]; norm_num⟩
example := letev_energija _ 1 (by norm_num) (dus_zgled 12 0.4 (by norm_num)) (by simp)
  (dus_zgled2 12 0.4 (by norm_num))
/-- Primer 1, odgovor: amplituda 1,5 mm, delež energije 1,6 % (na desetinko odstotka).
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#letev-odgovor
besedilo: »po $1{,}2\,\mathrm{s}$ niha letev z amplitudo $1{,}5\,\mathrm{mm}$ in ima le še okoli $1{,}6\,\%$ začetne energije.« -/
theorem letev_odgovor (A : ℝ → ℝ) (k : ℝ) (hk : k ≠ 0) (h : Dusenje A) (h0 : A 0 = 12) (h1 : A 0.4 = A 0 / 2) :
    A 1.2 = 1.5 ∧ |En k (A 1.2) / En k (A 0) * 100 - 1.6| < 0.05 := by
  refine ⟨(letev h h0 h1).2.2, ?_⟩
  rw [(letev_energija A k hk h h0 h1).2.1, abs_lt]; norm_num
example := letev_odgovor _ 1 (by norm_num) (dus_zgled 12 0.4 (by norm_num)) (by simp)
  (dus_zgled2 12 0.4 (by norm_num))

/-- Primer 2: energija vzmeti kot delo sile k x pri raztegu do x₀.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#energija-vzmeti
besedilo: »$W = \frac{1}{2} k x_0^2$« -/
theorem energija_vzmeti (k x₀ : ℝ) : ∫ x in (0 : ℝ)..x₀, k * x = 1 / 2 * k * x₀ ^ 2 := by
  have := En_eq k x₀; rwa [En] at this
/-- Primer 2: začetna energija 20 J.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#blazilnik-zacetna
besedilo: »Začetna energija: $W = \frac{1}{2} \cdot 25\,000 \cdot 0{,}04^2\,\mathrm{J}$, torej $W = 20\,\mathrm{J}$.« -/
theorem blazilnik_zacetna : En 25000 (4.0 * cm) = 1 / 2 * 25000 * 0.04 ^ 2 ∧ (1 / 2 * 25000 * 0.04 ^ 2 : ℝ) = 20 := by
  rw [En_eq]; constructor <;> norm_num [cm]
/-- Primer 2: dober blažilnik: ostane 1,25 J, izgubljeno 18,75 J ≈ 94 %.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#blazilnik-dober
besedilo: »Dober blažilnik: $W' = \frac{1}{2} \cdot 25\,000 \cdot 0{,}01^2\,\mathrm{J}$, torej $W' = 1{,}25\,\mathrm{J}$. Izgubljeno je $18{,}75\,\mathrm{J}$, to je $\frac{18{,}75}{20} \approx 94\,\%$.« -/
theorem blazilnik_dober : En 25000 (1.0 * cm) = 1 / 2 * 25000 * 0.01 ^ 2 ∧ (1 / 2 * 25000 * 0.01 ^ 2 : ℝ) = 1.25 ∧
    En 25000 (4.0 * cm) - En 25000 (1.0 * cm) = 18.75 ∧ |18.75 / 20 - (0.94 : ℝ)| < 0.005 := by
  rw [En_eq, En_eq]
  refine ⟨by norm_num [cm], by norm_num, by norm_num [cm], by rw [abs_lt]; norm_num⟩
/-- Primer 2: obrabljen blažilnik: ostane 11,25 J, izgubljeno 8,75 J ≈ 44 %.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#blazilnik-obrabljen
besedilo: »Obrabljen blažilnik: $W'' = \frac{1}{2} \cdot 25\,000 \cdot 0{,}03^2\,\mathrm{J}$, torej $W'' = 11{,}25\,\mathrm{J}$. Izgubljeno je $8{,}75\,\mathrm{J}$, to je $\approx 44\,\%$.« -/
theorem blazilnik_obrabljen : En 25000 (3.0 * cm) = 1 / 2 * 25000 * 0.03 ^ 2 ∧ (1 / 2 * 25000 * 0.03 ^ 2 : ℝ) = 11.25 ∧
    En 25000 (4.0 * cm) - En 25000 (3.0 * cm) = 8.75 ∧ |8.75 / 20 - (0.44 : ℝ)| < 0.005 := by
  rw [En_eq, En_eq]
  refine ⟨by norm_num [cm], by norm_num, by norm_num [cm], by rw [abs_lt]; norm_num⟩
/-- Primer 2: (3/4)² = 0,5625 ≈ 56 % je razmerje energij; 56 % in 44 % sta skupaj 100 %.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#blazilnik-preverba
besedilo: »Preverba s kvadratom: $\left(\frac{3}{4}\right)^2 = 0{,}5625$, ostane $56\,\%$, kar se ujema.« -/
theorem blazilnik_preverba : ((3 / 4) ^ 2 : ℝ) = 0.5625 ∧ En 25000 (3.0 * cm) / En 25000 (4.0 * cm) = (3 / 4) ^ 2 ∧
    |0.5625 - (0.56 : ℝ)| < 0.005 ∧ (0.56 + 0.44 : ℝ) = 1 := by
  rw [En_eq, En_eq]
  refine ⟨by norm_num, by norm_num [cm], by rw [abs_lt]; norm_num, by norm_num⟩
/-- Primer 2, odgovor: delež izgubljene energije 94 % oziroma 44 % (ne glede na k ≠ 0).
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#blazilnik-odgovor
besedilo: »dober blažilnik v prvem nihaju pobere $94\,\%$ energije, obrabljen le $44\,\%$« -/
theorem blazilnik_odgovor (k : ℝ) (hk : k ≠ 0) :
    |(En k (4.0 * cm) - En k (1.0 * cm)) / En k (4.0 * cm) - 0.94| < 0.005 ∧
      |(En k (4.0 * cm) - En k (3.0 * cm)) / En k (4.0 * cm) - 0.44| < 0.005 := by
  have hc : 4.0 * cm ≠ 0 := by norm_num [cm]
  have h0 : En k (4.0 * cm) ≠ 0 := by rw [En_eq]; positivity
  have e1 := razmerje_energij k (4.0 * cm) (1.0 * cm) hk hc
  have e2 := razmerje_energij k (4.0 * cm) (3.0 * cm) hk hc
  rw [sub_div, sub_div, div_self h0, e1, e2]
  constructor <;> rw [abs_lt] <;> norm_num [cm]
example := blazilnik_odgovor 25000 (by norm_num)

/-! ## Rešeni primer 3: brv -/

/-- Primer 3: iz F = k x, nihajnega časa kot najmanjše periode in ν₀ t₀ = 1.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#obrazci-3
besedilo: »$k = \frac{F}{x}$, $t_0 = 2\pi\sqrt{\frac{m}{k}}$, $\nu_0 = \frac{1}{t_0}$« -/
theorem obrazci_3 (F d m k ν t₀ : ℝ) (x v a : ℝ → ℝ) (hF : F = k * d) (hd : 0 < d) (hm : 0 < m) (hk : 0 < k)
    (h : VzmetnoNihanje m k x v a) (hx : x 0 ≠ 0) (hv : v 0 = 0) (ht : IsLeast {T | 0 < T ∧ ∀ t, x (t + T) = x t} t₀)
    (hν : ν * t₀ = 1) : k = F / d ∧ t₀ = 2 * π * √(m / k) ∧ ν = 1 / t₀ := by
  have e := ht.unique (perioda hm hk h hx hv)
  refine ⟨by rw [hF]; field_simp, ?_, eq_one_div_of_mul_eq_one_left hν⟩
  rw [e, om, ← inv_div k m, Real.sqrt_inv]; rfl
example := obrazci_3 40 1 0.4 40 (1 / (2 * π / om 40 0.4)) (2 * π / om 40 0.4) _ _ _ (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) zgled_cos (by norm_num) (by simp)
  (perioda (by norm_num) (by norm_num) zgled_cos (by norm_num) (by simp))
  (by rw [om_zgled]; have := pi_pos; field_simp)
/-- Primer 3: iz 1000 = k·0,002 je k = 500 000 N/m.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#brv-k
besedilo: »Brv se upogiba kot vzmet: $k = \frac{1000\,\mathrm{N}}{0{,}002\,\mathrm{m}} = 500\,000\,\mathrm{N/m}$.« -/
theorem brv_k (k : ℝ) (h : 1000 = k * 0.002) : k = 1000 / 0.002 ∧ k = 500000 := by
  have e : k = 500000 := by linarith
  rw [e]; norm_num
example := brv_k 500000 (by norm_num)
/-- pomozno -/
theorem brv_koren : √(3200 / 500000) = 0.08 := by
  rw [show (3200 / 500000 : ℝ) = 0.08 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
/-- Primer 3: nihajni čas brvi (m = 3200 kg, k = 500 000 N/m) iz 2. Newtonovega zakona.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#brv-t0
besedilo: »$$t_0 = 2\pi\sqrt{\frac{3200\,\mathrm{kg}}{500\,000\,\mathrm{N/m}}}$$« -/
theorem brv_t0 (x v a : ℝ → ℝ) (h : VzmetnoNihanje 3200 500000 x v a) (hx : x 0 ≠ 0) (hv : v 0 = 0) :
    IsLeast {T | 0 < T ∧ ∀ t, x (t + T) = x t} (2 * π * √(3200 / 500000)) := by
  have := perioda (by norm_num) (by norm_num) h hx hv
  rwa [om, ← inv_div (3200 : ℝ) 500000, Real.sqrt_inv, div_inv_eq_mul] at this
/-- pomozno -/
theorem zgled_brv : VzmetnoNihanje 3200 500000 (fun t => 0.05 * cos (12.5 * t)) (fun t => -0.625 * sin (12.5 * t))
    (fun t => -7.8125 * cos (12.5 * t)) where
  hx t := ((odvod_cos 12.5 t).const_mul 0.05).congr_deriv (by norm_num; ring)
  hv t := ((odvod_sin 12.5 t).const_mul (-0.625)).congr_deriv (by norm_num; ring)
  N t := by norm_num; ring
example := brv_t0 _ _ _ zgled_brv (by norm_num) (by simp)
/-- Primer 3: t₀ = 2π·0,08 ≈ 0,50 s.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#brv-t0-izid
besedilo: »torej $t_0 = 2\pi \cdot 0{,}08\,\mathrm{s} \approx 0{,}50\,\mathrm{s}$.« -/
theorem brv_t0_izid : 2 * π * √(3200 / 500000) = 2 * π * 0.08 ∧ |2 * π * 0.08 - 0.50| < 0.005 := by
  obtain ⟨a, b⟩ := pim
  exact ⟨by rw [brv_koren], by rw [abs_lt]; constructor <;> linarith⟩
/-- Primer 3: 1/0,503 ≈ 1,99 Hz, enako natančna vrednost; od 2 Hz korakov se razlikuje za manj kot 0,02 Hz.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#brv-frekvenca
besedilo: »Lastna frekvenca: $\nu_0 = \frac{1}{0{,}503\,\mathrm{s}} \approx 1{,}99\,\mathrm{Hz}$. To je skoraj natanko frekvenca korakov« -/
theorem brv_frekvenca : |1 / 0.503 - (1.99 : ℝ)| < 0.005 ∧ |1 / (2 * π * √(3200 / 500000)) - 1.99| < 0.005 ∧
    |1 / (2 * π * √(3200 / 500000)) - 2| < 0.02 := by
  obtain ⟨a, b⟩ := pim
  have hD : 0 < 2 * π * 0.08 := by positivity
  rw [brv_koren]
  refine ⟨by rw [abs_lt]; norm_num, ?_, ?_⟩ <;>
    rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hD, div_lt_iff₀ hD] <;> constructor <;> linarith
/-- Primer 3: iz lastne frekvence k' = m(2πν)²; pri 3200 kg in 3,0 Hz ≈ 1,14·10⁶ N/m, približno 2,3-krat več kot zdaj;
frekvenca je sorazmerna s √k: za q-krat višjo je potreben q²-krat večji k.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#brv-potrebni-k
besedilo: »$k' = m\,(2\pi\nu_0')^2$. Vstavimo: $k' = 3200\,\mathrm{kg} \cdot (2\pi \cdot 3{,}0\,\mathrm{Hz})^2$, torej $k' \approx 1{,}14 \cdot 10^6\,\mathrm{N/m}$. To je približno $2{,}3$-krat več kot $500\,000\,\mathrm{N/m}$: frekvenca je sorazmerna s $\sqrt{k}$, zato za $1{,}5$-krat višjo frekvenco potrebujemo $(3{,}0/1{,}99)^2 \approx 2{,}3$-krat tršo brv.« -/
theorem brv_potrebni_k (m k ν q : ℝ) (hm : 0 < m) (hk : 0 < k) (hν : 0 < ν) (hq : 0 < q) :
    (ν = 1 / (2 * π) * √(k / m) ↔ k = m * (2 * π * ν) ^ 2) ∧ |3200 * (2 * π * 3.0) ^ 2 - 1.14 * 10 ^ 6| < 0.005 * 10 ^ 6 ∧
      |3200 * (2 * π * 3.0) ^ 2 / 500000 - 2.3| < 0.05 ∧
      1 / (2 * π) * √(q ^ 2 * k / m) = q * (1 / (2 * π) * √(k / m)) ∧ |3.0 / 1.99 - (1.5 : ℝ)| < 0.05 ∧
      |(3.0 / 1.99) ^ 2 - (2.3 : ℝ)| < 0.05 := by
  obtain ⟨a, b⟩ := pim
  have hp := pi_pos
  have p1 : 9.8696 < π ^ 2 := by nlinarith
  have p2 : π ^ 2 < 9.8697 := by nlinarith
  refine ⟨?_, ?_, ?_, ?_, by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num⟩
  · rw [show 1 / (2 * π) * √(k / m) = √(k / m) / (2 * π) by ring, eq_div_iff (by positivity)]
    constructor <;> intro h
    · have s := Real.sq_sqrt (show 0 ≤ k / m by positivity)
      rw [← h, eq_div_iff hm.ne'] at s; linarith
    · rw [h, show m * (2 * π * ν) ^ 2 / m = (ν * (2 * π)) ^ 2 by field_simp, Real.sqrt_sq (by positivity)]
  · rw [show 3200 * (2 * π * 3.0) ^ 2 = 115200 * π ^ 2 by norm_num; ring, abs_lt]; constructor <;> linarith
  · rw [show 3200 * (2 * π * 3.0) ^ 2 = 115200 * π ^ 2 by norm_num; ring, abs_lt]; constructor <;> linarith
  · rw [mul_div_assoc, Real.sqrt_mul (by positivity), Real.sqrt_sq hq.le]; ring
example := brv_potrebni_k 3200 500000 2 1.5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Pogoste napake in povzetek -/

/-- Pogoste napake: energija c-kratne amplitude je c²-kratna, pri polovični ostane četrtina, ne polovica.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#napaka-energija
besedilo: »Energija je sorazmerna s $x_0^2$. Pri polovični amplitudi ostane četrtina energije.« -/
theorem napaka_energija (k x₀ : ℝ) (hk : 0 < k) (hx : 0 < x₀) :
    (∀ c, En k (c * x₀) = c ^ 2 * En k x₀) ∧ En k (x₀ / 2) = En k x₀ / 4 ∧ En k (x₀ / 2) ≠ En k x₀ / 2 := by
  simp only [En_eq]
  have : 0 < k * x₀ ^ 2 := by positivity
  exact ⟨fun c => by ring, by ring, fun h => by nlinarith⟩
example := napaka_energija 1 1 (by norm_num) (by norm_num)
/-- Pogoste napake: s 4 cm v 3 s na 2 cm; v enakih časih enak faktor, zato je po 6 s 1 cm, ne 0.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#napaka-enakomerno
besedilo: »v enakih časih pade za enak *faktor*, zato po $6\,\mathrm{s}$ ostane $1\,\mathrm{cm}$.« -/
theorem napaka_enakomerno (A : ℝ → ℝ) (h : Dusenje A) (h0 : A 0 = 4) (h1 : A 3 = 2) :
    (∀ s, ∃ q, ∀ t, A (t + s) = q * A t) ∧ A 6 = 1 ∧ A 6 ≠ 0 := by
  have e := (en_nihaj h (by rw [h0, h1]; norm_num) 3).2
  have e6 : A 6 = 1 := by rw [show (6 : ℝ) = 3 + 3 by norm_num, e, h1]; norm_num
  exact ⟨h.faktor, e6, by rw [e6]; norm_num⟩
example := napaka_enakomerno _ (dus_zgled 4 3 (by norm_num)) (by simp) (by simp; norm_num)
/-- Pogoste napake: nihajni čas harmoničnega nihala (najmanjša perioda) je isti pri vsaki začetni amplitudi x(0) ≠ 0.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#napaka-upocasni
besedilo: »Nihajni čas harmoničnega nihala ni odvisen od amplitude.« -/
theorem napaka_upocasni (m k : ℝ) (x v a x' v' a' : ℝ → ℝ) (T T' : ℝ) (hm : 0 < m) (hk : 0 < k)
    (h : VzmetnoNihanje m k x v a) (h' : VzmetnoNihanje m k x' v' a') (hx : x 0 ≠ 0) (hv : v 0 = 0) (hx' : x' 0 ≠ 0)
    (hv' : v' 0 = 0) (hT : IsLeast {T | 0 < T ∧ ∀ t, x (t + T) = x t} T)
    (hT' : IsLeast {T | 0 < T ∧ ∀ t, x' (t + T) = x' t} T') : T = T' :=
  (hT.unique (perioda hm hk h hx hv)).trans (hT'.unique (perioda hm hk h' hx' hv')).symm
/-- pomozno -/
theorem zgled_per : IsLeast {T | 0 < T ∧ ∀ t : ℝ, (fun t => 0.05 * cos (10 * t)) (t + T) =
    (fun t => 0.05 * cos (10 * t)) t} (2 * π / om 40 0.4) := perioda (by norm_num) (by norm_num) zgled_cos (by norm_num) (by simp)
example := napaka_upocasni _ _ _ _ _ _ _ _ _ _ (by norm_num) (by norm_num) zgled_cos zgled_cos (by norm_num) (by simp)
  (by norm_num) (by simp) zgled_per zgled_per
/-- Pogoste napake: brez dušenja (d = 0) amplituda blizu resonance preseže vsako mejo; z več dušenja je vrh nižji.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#napaka-dusenje
besedilo: »Brez dušenja bi amplituda v resonanci rasla brez meje« -/
theorem napaka_dusenje (s : ℝ) (hs : 0 < s) (M : ℝ) : ∃ r, 0 < r ∧ r < 1 ∧ M < amp s 0 r := by
  have hM : 0 < |M| + 1 := by positivity
  have hd : 0 < |M| + 1 + s := by positivity
  refine ⟨√(1 - s / (|M| + 1 + s)), ?_, ?_, ?_⟩
  · refine Real.sqrt_pos.2 ?_
    rw [sub_pos, div_lt_one hd]; linarith
  · rw [Real.sqrt_lt' one_pos]; have : 0 < s / (|M| + 1 + s) := by positivity
    linarith
  · have hh : 0 ≤ 1 - s / (|M| + 1 + s) := by rw [sub_nonneg, div_le_one hd]; linarith
    unfold amp
    rw [Real.sq_sqrt hh, zero_mul, zero_pow two_ne_zero, add_zero, sub_sub_cancel, Real.sqrt_sq (by positivity),
      div_div_cancel₀ hs.ne']
    linarith [le_abs_self M]
example := napaka_dusenje 1 (by norm_num) 100
/-- Povzetek: zakon pojemanja z osnovo e.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#povzetek-zakon
besedilo: »v vsakem razpolovnem času $t_{1/2}$ se razpolovi. $$x_0(t) = x_0(0) \cdot e^{-t/\tau}$$« -/
theorem povzetek_zakon (A : ℝ → ℝ) (T τ : ℝ) (h : Dusenje A) (hT : 0 < T) (hτ : 0 < τ) (h1 : A T = A 0 / 2)
    (h2 : A τ = A 0 / exp 1) (t : ℝ) : A (t + T) = A t / 2 ∧ A t = A 0 * exp (-t / τ) := by
  refine ⟨?_, kar h hτ h2 t⟩
  rw [razp h hT h1, razp h hT h1 t, add_div, div_self hT.ne', rpow_add (by norm_num), rpow_one]; ring
example := povzetek_zakon _ (log 2) 1 (dus_e 4 (by norm_num)) (log_pos (by norm_num)) (by norm_num) dus_e_razp
  (by simp [exp_neg]; ring) 0
/-- Povzetek: energija ½ k x₀² je sorazmerna s kvadratom amplitude; pol amplitude pomeni četrtino energije.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#povzetek-energija
besedilo: »**Energija** je sorazmerna s kvadratom amplitude, $W = \frac{1}{2} k x_0^2$: pol amplitude pomeni četrtino energije.« -/
theorem povzetek_energija (k x₀ : ℝ) : (∫ x in (0 : ℝ)..x₀, k * x) = 1 / 2 * k * x₀ ^ 2 ∧
    (∀ c, En k (c * x₀) = c ^ 2 * En k x₀) ∧ En k (1 / 2 * x₀) = 1 / 4 * En k x₀ := by
  refine ⟨energija_vzmeti k x₀, (energija k x₀).2.1, by rw [En_eq, En_eq]; ring⟩
/-- Na sliki: vsak nihaj ohrani 63 % prejšnje energije; po treh nihajih (3 s) je energija četrtina, amplituda polovica.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#slika-stolpci
besedilo: »Vsak stolpec je $63\,\%$ prejšnjega. Po treh nihajih ($3\,\mathrm{s}$) je energija na četrtini, amplituda pa na polovici.« -/
theorem slika_stolpci (A : ℝ → ℝ) (k : ℝ) (hk : 0 < k) (h : Dusenje A) (h2 : A 3 = A 0 / 2) (t : ℝ) :
    |En k (A (t + 1)) / En k (A t) - 0.63| < 0.005 ∧ En k (A (t + 3)) = En k (A t) / 4 ∧ A (t + 3) = A t / 2 := by
  obtain ⟨a, b⟩ := kubicni
  have hA := h.poz t
  obtain ⟨e1, e3⟩ := en_nihaj h h2 t
  refine ⟨?_, by rw [e3, En_eq, En_eq]; ring, e3⟩
  rw [razmerje_energij k _ _ hk.ne' hA.ne', e1, mul_div_assoc, div_self hA.ne', mul_one, abs_lt]
  constructor <;> nlinarith
example := slika_stolpci _ 1 (by norm_num) (dus_zgled 4 3 (by norm_num)) (dus_zgled2 4 3 (by norm_num)) 0

/-! ## Preveri se -/

/-- Kviz 3: energija je sorazmerna s kvadratom amplitude; pri 0,9-kratni amplitudi ostane 0,9² = 0,81 energije.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#kviz3-kvadrat
besedilo: »Energija ni sorazmerna z amplitudo, ampak z njenim kvadratom: ostane $0{,}9^2 = 0{,}81$.« -/
theorem kviz3_kvadrat (k x₀ : ℝ) : (∀ c, En k (c * x₀) = c ^ 2 * En k x₀) ∧ En k (0.9 * x₀) = 0.81 * En k x₀ ∧
    (0.9 ^ 2 : ℝ) = 0.81 := by
  refine ⟨(energija k x₀).2.1, ?_, by norm_num⟩
  rw [(energija k x₀).2.1]; norm_num
/-- Kviz 3: 81 % ostane, 100 − 81 = 19 % se izgubi.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#kviz3-ostane
besedilo: »To je delež energije, ki *ostane*. Izgubi se $100\,\% - 81\,\% = 19\,\%$.« -/
theorem kviz3_ostane (k x₀ : ℝ) : En k (0.9 * x₀) = 81 / 100 * En k x₀ ∧ (100 - 81 : ℝ) = 19 ∧
    En k x₀ - En k (0.9 * x₀) = 19 / 100 * En k x₀ := by
  rw [(kviz3_kvadrat k x₀).2.1]; refine ⟨by norm_num, by norm_num, by norm_num; ring⟩
/-- Kviz 3: ostane 0,81, izgubi se 19 %, kar je (na 1 odstotno točko) dvakrat 10 %.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#kviz3-izid
besedilo: »Ostane $0{,}9^2 = 0{,}81$ energije, izgubi se $19\,\%$, približno dvakrat več kot $10\,\%$.« -/
theorem kviz3_izid (k x₀ : ℝ) : (0.9 ^ 2 : ℝ) = 0.81 ∧ En k x₀ - En k ((1 - 10 / 100) * x₀) = 19 / 100 * En k x₀ ∧
    |19 - 2 * 10| ≤ (1 : ℝ) := by
  refine ⟨by norm_num, ?_, by norm_num⟩
  rw [(energija k x₀).2.1]; ring
/-- Kviz 4: pri četrtini energije je razmerje amplitud √(1/4) = 1/2; 2 cm bi bila četrtina amplitude in šestnajstina energije.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#kviz4-koren
besedilo: »Na četrtino pade energija, ne amplituda. Amplituda je koren: $\sqrt{\frac{1}{4}} = \frac{1}{2}$.« -/
theorem kviz4_koren (k x : ℝ) (hk : 0 < k) (hx : 0 ≤ x) (h : En k x = En k 8 / 4) :
    x / 8 = √(1 / 4) ∧ √(1 / 4) = (1 / 2 : ℝ) ∧ (8 / 4 : ℝ) = 2 ∧ x ≠ 2 := by
  rw [cetrt hk hx h, koren_cetrt]; norm_num
example := kviz4_koren 1 4 (by norm_num) (by norm_num) cetrt_prica
/-- Kviz 4: 6 cm dobiš z odštevanjem četrtine amplitude 8 − 8/4; pravilna je polovica, 8/2.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#kviz4-odstevanje
besedilo: »Od amplitude si odštel četrtino. Na četrtino se zmanjša energija, zato je amplituda polovična.« -/
theorem kviz4_odstevanje (k x : ℝ) (hk : 0 < k) (hx : 0 ≤ x) (h : En k x = En k 8 / 4) :
    (8 - 8 / 4 : ℝ) = 6 ∧ x = 8 / 2 ∧ x ≠ 6 := by
  rw [cetrt hk hx h]; norm_num
example := kviz4_odstevanje 1 4 (by norm_num) (by norm_num) cetrt_prica
/-- Kviz 4: razmerje amplitud je koren razmerja energij √(1/4) = 1/2, zato 4 cm.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#kviz4-izid
besedilo: »$\frac{x_0'}{x_0} = \sqrt{\frac{W'}{W}} = \sqrt{\frac{1}{4}} = \frac{1}{2}$, torej $x_0' = 4\,\mathrm{cm}$.« -/
theorem kviz4_izid (k x : ℝ) (hk : 0 < k) (hx : 0 ≤ x) (h : En k x = En k 8 / 4) :
    x / 8 = √(En k x / En k 8) ∧ En k x / En k 8 = 1 / 4 ∧ √(1 / 4) = (1 / 2 : ℝ) ∧ x = 4 := by
  have h8 : 0 < En k 8 := by rw [En_eq]; positivity
  have e : En k x / En k 8 = 1 / 4 := by rw [h]; field_simp
  rw [e, koren_cetrt, cetrt hk hx h]; norm_num
example := kviz4_izid 1 4 (by norm_num) (by norm_num) cetrt_prica
/-- Kviz 5: lastna frekvenca nihajnega kroga (L q'' = −q/C) je določena z L in C.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#kviz5-krog
besedilo: »Lastna frekvenca $\nu_0 = \frac{1}{2\pi\sqrt{LC}}$« -/
theorem kviz5_krog (L C ν : ℝ) (q i i' : ℝ → ℝ) (hL : 0 < L) (hC : 0 < C) (h : VzmetnoNihanje L (1 / C) q i i')
    (hq : q 0 ≠ 0) (hi : i 0 = 0) :
    IsLeast {T | 0 < T ∧ ∀ t, q (t + T) = q t} (1 / ν) ↔ ν = 1 / (2 * π * √(L * C)) := nihajni_krog L C ν q i i' hL hC h hq hi
example := kviz5_krog 0.4 0.025 1 _ _ _ (by norm_num) (by norm_num) zgled_krog (by norm_num) (by simp)

end Evklid.Lekcije.FIZ_SS_3.DusenoInVsiljenoNihanje
