/-
vir: content/lessons/FIZ-SS-3/duseno-in-vsiljeno-nihanje.md
sha256: 2fe5fd02d0995ab3543f65cfd2de9308e88ec1f0c77cbaaa6580a91c709cdaec
Model: količine so realna števila v osnovnih enotah SI (kjer je račun v mm, cm ali v vrtljajih na minuto, je to povedano).
Zaporedne amplitude so zaporedje x N, zvezni potek amplitude je A(t) (`Dusenje A`: zvezna, pozitivna, v enakih časih se spremeni za enak
faktor); iz tega so izpeljani zakoni s q, razpolovnim in karakterističnim časom. Energija v skrajni legi je delo pri raztegu vzmeti
(`En k x₀`). Gibanja so rešitve 2. Newtonovega zakona: nedušeno m·a = −k·x (`VzmetnoNihanje`), dušeno m·a = −k·x − b·v (`Duseno`, upor
sorazmeren s hitrostjo), vsiljeno m·a = −k·x − b·v + F·cos(ω t) (`Vsiljeno`, ω = 2πν). Lekcija meri dušenje s q; tu je mera
d = b/√(k m), »šibko« pomeni 0 < d ≤ 1/5 (toliko ima bolj dušena deska v lekciji: vrh 5 mm pri 1 mm, manj dušena 14 mm).
Nihajni čas (`NihajniCas m k T`) je najmanjša perioda vsakega nedušenega gibanja, ki ni mirovanje; nihajni čas dušenega nihanja je
najmanjši T, po katerem se ves potek ponovi, pomnožen s pozitivnim faktorjem q. Nihalo na vrvi: majhni odmiki, k = m g/l.
Vrh resonančne krivulje je natančno pri ν₀·√(1 − d²/2), torej malo pod ν₀; trditve »vrh je pri ν₀« so dokazane z mejami za šibko dušenje.
Zaokrožene vrednosti so dokazane z mejami, ki ustrezajo zapisanim mestom.
Ni v Leanu: da so sile upora v resnici take, segrevanje kot pojav, lastna frekvenca vode v vedru (podatek), ustalitev vsiljenega
nihanja pri močnem dušenju (b² ≥ 4mk), širina vrha kot razlika frekvenc (dokazano je razmerje do vrednosti pri ν₀),
začetno neurejeno gibanje pred ustalitvijo, približevanje ovojnic ničli, radijski sprejemnik in blažilniki v avtu, »Na sliki« (rast amplitude po vklopu, isto dušenje določa oboje),
gugalnica, motor in šipa kot resnična pojava, risbe, skice in simulacije.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_3.DusenoInVsiljenoNihanje

open Real Filter Topology

set_option linter.unusedSimpArgs false

/-! ## Osnove -/

/-- Prožnostna energija vzmeti pri raztegu x₀ kot delo sile k x. -/
noncomputable def En (k x₀ : ℝ) : ℝ := ∫ x in (0 : ℝ)..x₀, k * x
/-- Amplituda dušenega nihanja: v enakih časih se spremeni za enak faktor. -/
structure Dusenje (A : ℝ → ℝ) : Prop where
  zvezna : Continuous A
  poz : ∀ t, 0 < A t
  faktor : ∀ s, ∃ q, ∀ t, A (t + s) = q * A t
/-- Amplituda vsiljenega nihanja pri razmerju frekvenc r = ν/ν₀ (s je odmik pri stalni sili, d mera dušenja); da to sledi iz
2. Newtonovega zakona, pove izrek `vsiljeno`. -/
noncomputable def amp (s d r : ℝ) : ℝ := s / √((1 - r ^ 2) ^ 2 + (d * r) ^ 2)
/-- Krožna frekvenca uteži na vzmeti. -/
noncomputable def om (k m : ℝ) : ℝ := √(k / m)
/-- Obrazec za lastno frekvenco; da velja, pove izrek `lastna_frekvenca`. -/
noncomputable def nu (k m : ℝ) : ℝ := 1 / (2 * π) * √(k / m)

/-- Nihanje uteži z maso m na vzmeti s koeficientom k: v je odvod x, a odvod v, m·a = −k·x. -/
structure VzmetnoNihanje (m k : ℝ) (x v a : ℝ → ℝ) : Prop where
  hx : ∀ t, HasDerivAt x (v t) t
  hv : ∀ t, HasDerivAt v (a t) t
  N : ∀ t, m * a t = -k * x t
/-- Nihanje z uporom, sorazmernim s hitrostjo. -/
structure Duseno (m k b : ℝ) (x v a : ℝ → ℝ) : Prop where
  hx : ∀ t, HasDerivAt x (v t) t
  hv : ∀ t, HasDerivAt v (a t) t
  N : ∀ t, m * a t = -k * x t - b * v t
/-- Vsiljeno nihanje: poleg vzmeti in upora še zunanja sila F cos(w t). -/
structure Vsiljeno (m k b F w : ℝ) (x v a : ℝ → ℝ) : Prop where
  hx : ∀ t, HasDerivAt x (v t) t
  hv : ∀ t, HasDerivAt v (a t) t
  N : ∀ t, m * a t = -k * x t - b * v t + F * cos (w * t)
/-- T je nihajni čas uteži m na vzmeti k: najmanjša perioda vsakega gibanja, ki ni mirovanje. -/
def NihajniCas (m k T : ℝ) : Prop := ∀ x v a : ℝ → ℝ, VzmetnoNihanje m k x v a → (x 0 ≠ 0 ∨ v 0 ≠ 0) →
  IsLeast {T | 0 < T ∧ ∀ t, x (t + T) = x t} T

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

/-- pomozno -/
theorem koren_je {a b : ℝ} (hb : 0 ≤ b) (h : b ^ 2 = a) : √a = b := by rw [← h, Real.sqrt_sq hb]
/-- pomozno -/
theorem om_nu (k m : ℝ) : om k m = 2 * π * nu k m := by
  have := pi_pos
  rw [om, nu]; field_simp
/-- Perioda (do pozitivnega faktorja c) vsote A cos + B sin je vsaj 2π/w in faktor je 1.
pomozno -/
theorem skupna {w A B T c : ℝ} (hw : 0 < w) (hAB : A ≠ 0 ∨ B ≠ 0) (hc : 0 < c) (hT : 0 < T)
    (h : ∀ t, A * cos (w * (t + T)) + B * sin (w * (t + T)) = c * (A * cos (w * t) + B * sin (w * t))) :
    2 * π / w ≤ T := by
  have hp := pi_pos
  have h0 : A * cos (w * T) + B * sin (w * T) = c * A := by simpa using h 0
  have h1 : A * -sin (w * T) + B * cos (w * T) = c * B := by
    have := h (π / 2 / w)
    rw [show w * (π / 2 / w + T) = w * T + π / 2 by field_simp; ring, show w * (π / 2 / w) = π / 2 by field_simp,
      cos_add_pi_div_two, sin_add_pi_div_two, cos_pi_div_two, sin_pi_div_two] at this
    simpa using this
  have hP : 0 < A ^ 2 + B ^ 2 := by rcases hAB with h | h <;> positivity
  have hS : sin (w * T) = 0 := by
    have : (A ^ 2 + B ^ 2) * sin (w * T) = 0 := by linear_combination B * h0 - A * h1
    exact (mul_eq_zero.1 this).resolve_left hP.ne'
  have hC : cos (w * T) = c := by
    have : (A ^ 2 + B ^ 2) * (cos (w * T) - c) = 0 := by linear_combination A * h0 + B * h1
    linarith [(mul_eq_zero.1 this).resolve_left hP.ne']
  have hC1 : cos (w * T) = 1 := by
    have := sin_sq_add_cos_sq (w * T)
    rw [hS] at this; rw [hC] at this ⊢; nlinarith
  obtain ⟨n, hn⟩ := (cos_eq_one_iff _).1 hC1
  have hpos : 0 < (n : ℝ) * (2 * π) := by rw [hn]; positivity
  have hn0 : (0 : ℝ) < n := pos_of_mul_pos_left hpos (by positivity)
  have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast Int.cast_pos.1 hn0
  rw [div_le_iff₀ hw]; nlinarith
/-- pomozno -/
theorem perioda {m k : ℝ} {x v a : ℝ → ℝ} (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a)
    (h0 : x 0 ≠ 0 ∨ v 0 ≠ 0) : IsLeast {T | 0 < T ∧ ∀ t, x (t + T) = x t} (2 * π / om k m) := by
  have hw := om_poz hk hm
  have hp := pi_pos
  have e := fun t => (resitev hm hk h t).1
  generalize om k m = w at *
  constructor
  · refine ⟨by positivity, fun t => ?_⟩
    rw [e, e t, show w * (t + 2 * π / w) = w * t + 2 * π by field_simp, cos_add_two_pi, sin_add_two_pi]
  · rintro T ⟨hT, hper⟩
    refine skupna (A := x 0) (B := v 0 / w) hw (h0.imp id fun h => div_ne_zero h hw.ne') one_pos hT fun t => ?_
    rw [← e, ← e, one_mul, hper]
/-- pomozno -/
theorem niha (m k : ℝ) (hm : 0 < m) (hk : 0 < k) : VzmetnoNihanje m k (fun t => cos (om k m * t))
    (fun t => -om k m * sin (om k m * t)) (fun t => -om k m ^ 2 * cos (om k m * t)) where
  hx t := odvod_cos _ t
  hv t := ((odvod_sin _ t).const_mul _).congr_deriv (by ring)
  N t := by rw [om_sq hk hm]; field_simp
/-- pomozno -/
theorem nc {m k T : ℝ} (hm : 0 < m) (hk : 0 < k) : NihajniCas m k T ↔ T = 2 * π * √(m / k) := by
  have e : 2 * π / om k m = 2 * π * √(m / k) := by
    rw [om, ← inv_div m k, Real.sqrt_inv, div_inv_eq_mul]
  rw [← e]
  constructor
  · intro h
    have hn : (fun t => cos (om k m * t)) 0 ≠ 0 ∨ (fun t => -om k m * sin (om k m * t)) 0 ≠ 0 := Or.inl (by simp)
    exact (h _ _ _ (niha m k hm hk) hn).unique (perioda hm hk (niha m k hm hk) hn)
  · rintro rfl x v a h h0; exact perioda hm hk h h0
/-- pomozno -/
theorem nu_poz {k m : ℝ} (hk : 0 < k) (hm : 0 < m) : 0 < nu k m := by
  have := pi_pos
  have : 0 < √(k / m) := Real.sqrt_pos.2 (by positivity)
  unfold nu; positivity
/-- pomozno -/
theorem lf {m k ν : ℝ} (hm : 0 < m) (hk : 0 < k) : NihajniCas m k (1 / ν) ↔ ν = nu k m := by
  have e : 2 * π * √(m / k) = 1 / nu k m := by
    rw [nu, ← inv_div k m, Real.sqrt_inv]; have := pi_pos; field_simp
  rw [nc hm hk, e, one_div, one_div, inv_inj]

/-! Dušeno nihanje iz 2. Newtonovega zakona -/

/-- pomozno -/
theorem odvod_exp (c t : ℝ) : HasDerivAt (fun t => exp (c * t)) (c * exp (c * t)) t :=
  (((hasDerivAt_id' t).const_mul c).exp).congr_deriv (by ring)
/-- Krožna frekvenca dušenega nihanja. -/
noncomputable def wd (m k b : ℝ) : ℝ := om (k / m - (b / (2 * m)) ^ 2) 1
/-- pomozno -/
theorem wd_arg {m k b : ℝ} (hm : 0 < m) (hb : b ^ 2 < 4 * m * k) : 0 < k / m - (b / (2 * m)) ^ 2 := by
  rw [show k / m - (b / (2 * m)) ^ 2 = (4 * m * k - b ^ 2) / (4 * m ^ 2) by field_simp; ring]
  exact div_pos (by linarith) (by positivity)
/-- pomozno -/
theorem v_vzmet {m k b : ℝ} {x v a : ℝ → ℝ} (hm : 0 < m) (h : Duseno m k b x v a) :
    VzmetnoNihanje 1 (k / m - (b / (2 * m)) ^ 2) (fun t => exp (b / (2 * m) * t) * x t)
      (fun t => exp (b / (2 * m) * t) * (v t + b / (2 * m) * x t))
      (fun t => exp (b / (2 * m) * t) * (a t + 2 * (b / (2 * m)) * v t + (b / (2 * m)) ^ 2 * x t)) where
  hx t := ((odvod_exp _ t).mul (h.hx t)).congr_deriv (by ring)
  hv t := ((odvod_exp _ t).mul ((h.hv t).add ((h.hx t).const_mul _))).congr_deriv
    (by simp only [Pi.add_apply]; ring)
  N t := by
    have e : a t = -(k / m) * x t - 2 * (b / (2 * m)) * v t := by
      have := h.N t
      field_simp; linarith
    rw [e]; ring
/-- pomozno -/
theorem oblika {m k b : ℝ} {x v a : ℝ → ℝ} (hm : 0 < m) (hb : b ^ 2 < 4 * m * k) (h : Duseno m k b x v a) (t : ℝ) :
    x t = exp (-(b / (2 * m) * t)) * (x 0 * cos (wd m k b * t) + (v 0 + b / (2 * m) * x 0) / wd m k b * sin (wd m k b * t)) := by
  have e := (resitev one_pos (wd_arg hm hb) (v_vzmet hm h) t).1
  simp only [mul_zero, exp_zero, one_mul] at e
  rw [wd, ← e, ← mul_assoc, ← exp_add]; simp
/-- pomozno -/
theorem dus_perioda {m k b : ℝ} {x v a : ℝ → ℝ} (hm : 0 < m) (hb : b ^ 2 < 4 * m * k) (h : Duseno m k b x v a)
    (h0 : x 0 ≠ 0 ∨ v 0 ≠ 0) :
    IsLeast {T | 0 < T ∧ ∃ q, 0 < q ∧ ∀ t, x (t + T) = q * x t} (2 * π / wd m k b) ∧
      ∀ t, x (t + 2 * π / wd m k b) = exp (-(b / (2 * m) * (2 * π / wd m k b))) * x t := by
  have hw : 0 < wd m k b := om_poz (wd_arg hm hb) one_pos
  have hp := pi_pos
  have e := oblika hm hb h
  generalize wd m k b = w at *
  generalize b / (2 * m) = β at *
  have hq : ∀ t, x (t + 2 * π / w) = exp (-(β * (2 * π / w))) * x t := fun t => by
    rw [e, e t, show w * (t + 2 * π / w) = w * t + 2 * π by field_simp, cos_add_two_pi, sin_add_two_pi,
      show -(β * (t + 2 * π / w)) = -(β * (2 * π / w)) + -(β * t) by ring, exp_add]; ring
  refine ⟨⟨⟨by positivity, _, exp_pos _, hq⟩, ?_⟩, hq⟩
  rintro T ⟨hT, q, hq0, hper⟩
  refine skupna (A := x 0) (B := (v 0 + β * x 0) / w) (c := q * exp (β * T)) hw ?_ (by positivity) hT fun t => ?_
  · by_cases hx : x 0 = 0
    · right; rw [hx] at h0 ⊢
      have : v 0 ≠ 0 := by simpa using h0
      simpa using ⟨this, hw.ne'⟩
    · exact Or.inl hx
  · have := hper t
    rw [e, e t, show -(β * (t + T)) = -(β * t) + -(β * T) by ring, exp_add] at this
    have h1 : exp (β * T) * exp (-(β * T)) = 1 := by rw [← exp_add]; simp
    have h2 := exp_pos (-(β * t))
    refine mul_left_cancel₀ h2.ne' ?_
    linear_combination exp (β * T) * this - exp (-(β * t)) *
      (x 0 * cos (w * (t + T)) + (v 0 + β * x 0) / w * sin (w * (t + T))) * h1
/-- pomozno -/
theorem dus_q {m k b T q : ℝ} {x v a : ℝ → ℝ} (hm : 0 < m) (hb : b ^ 2 < 4 * m * k) (h : Duseno m k b x v a)
    (h0 : x 0 ≠ 0 ∨ v 0 ≠ 0) (hT : IsLeast {T | 0 < T ∧ ∃ q, 0 < q ∧ ∀ t, x (t + T) = q * x t} T)
    (hq : ∀ t, x (t + T) = q * x t) : T = 2 * π / wd m k b ∧ q = exp (-(b / (2 * m) * T)) := by
  obtain ⟨h1, h2⟩ := dus_perioda hm hb h h0
  have e := hT.unique h1
  refine ⟨e, ?_⟩
  rw [← e] at h2
  by_contra hne
  have hx : ∀ t, x t = 0 := fun t => by
    have : (q - exp (-(b / (2 * m) * T))) * x t = 0 := by rw [sub_mul, ← hq, ← h2]; simp
    exact (mul_eq_zero.1 this).resolve_left (sub_ne_zero.2 hne)
  have hv : v 0 = 0 := by
    have := h.hx 0
    rw [show x = fun _ => 0 from funext hx] at this
    exact this.unique (hasDerivAt_const _ _)
  rcases h0 with h0 | h0
  · exact h0 (hx 0)
  · exact h0 hv
/-- pomozno -/
theorem dus_razmerje {m k b T T₀ q : ℝ} {x v a : ℝ → ℝ} (hm : 0 < m) (hk : 0 < k) (hb : b ^ 2 < 4 * m * k)
    (h : Duseno m k b x v a) (h0 : x 0 ≠ 0 ∨ v 0 ≠ 0)
    (hT : IsLeast {T | 0 < T ∧ ∃ q, 0 < q ∧ ∀ t, x (t + T) = q * x t} T) (hq : ∀ t, x (t + T) = q * x t)
    (hT₀ : NihajniCas m k T₀) : 0 < T₀ ∧ T / T₀ = √(1 + (log q / (2 * π)) ^ 2) := by
  obtain ⟨e, eq⟩ := dus_q hm hb h h0 hT hq
  have hw : 0 < wd m k b := om_poz (wd_arg hm hb) one_pos
  have hw2 : wd m k b ^ 2 = k / m - (b / (2 * m)) ^ 2 := by rw [wd, om_sq (wd_arg hm hb) one_pos, div_one]
  have hp := pi_pos
  rw [nc hm hk] at hT₀
  have hs : 0 < √(m / k) := Real.sqrt_pos.2 (by positivity)
  have hs2 : √(m / k) ^ 2 = m / k := Real.sq_sqrt (by positivity)
  have hT0 : 0 < T₀ := by rw [hT₀]; positivity
  refine ⟨hT0, ?_⟩
  rw [eq, log_exp, e, hT₀]
  generalize √(m / k) = s at *
  generalize wd m k b = w at *
  have hs3 : s ^ 2 * (k / m) = 1 := by rw [hs2]; field_simp
  have hw3 : k / m = w ^ 2 + (b / (2 * m)) ^ 2 := by linarith
  generalize b / (2 * m) = β at *
  rw [hw3] at hs3
  rw [show 2 * π / w / (2 * π * s) = 1 / (w * s) by field_simp, show -(β * (2 * π / w)) / (2 * π) = -(β / w) by field_simp]
  refine (koren_je (by positivity) ?_).symm
  calc (1 / (w * s)) ^ 2 = s ^ 2 * (w ^ 2 + β ^ 2) * (1 / (w * s)) ^ 2 := by rw [hs3, one_mul]
    _ = 1 + (-(β / w)) ^ 2 := by field_simp
/-- Dušeno nihanje z danim β in krožno frekvenco w.
pomozno -/
theorem dus_prica (β w : ℝ) : Duseno 1 (β ^ 2 + w ^ 2) (2 * β) (fun t => exp (-β * t) * cos (w * t))
    (fun t => exp (-β * t) * (-β * cos (w * t) - w * sin (w * t)))
    (fun t => exp (-β * t) * ((β ^ 2 - w ^ 2) * cos (w * t) + 2 * β * w * sin (w * t))) where
  hx t := ((odvod_exp _ t).mul (odvod_cos w t)).congr_deriv (by ring)
  hv t := ((odvod_exp _ t).mul (((odvod_cos w t).const_mul (-β)).sub ((odvod_sin w t).const_mul w))).congr_deriv
    (by simp only [Pi.sub_apply]; ring)
  N t := by ring
/-- pomozno -/
theorem prica_wd {β w : ℝ} (hw : 0 < w) : wd 1 (β ^ 2 + w ^ 2) (2 * β) = w := by
  rw [wd, om, show ((β ^ 2 + w ^ 2) / 1 - (2 * β / (2 * 1)) ^ 2) / 1 = w ^ 2 by ring, Real.sqrt_sq hw.le]
/-- pomozno -/
theorem prica_per {β w : ℝ} (hw : 0 < w) : IsLeast {T | 0 < T ∧ ∃ q, 0 < q ∧ ∀ t,
    (fun t => exp (-β * t) * cos (w * t)) (t + T) = q * (fun t => exp (-β * t) * cos (w * t)) t} (2 * π / w) := by
  have := (dus_perioda (by norm_num) (by nlinarith [mul_pos hw hw]) (dus_prica β w) (Or.inl (by simp))).1
  rwa [prica_wd hw] at this
/-- Deska s q = 0,8 in nihajnim časom 1 (enota časa je nihaj).
pomozno -/
theorem prica_q (t : ℝ) : (fun t => exp (-log 1.25 * t) * cos (2 * π * t)) (t + 2 * π / (2 * π)) =
    0.8 * (fun t => exp (-log 1.25 * t) * cos (2 * π * t)) t := by
  have hp := pi_pos
  have e : exp (-log 1.25) = 0.8 := by rw [exp_neg, exp_log (by norm_num)]; norm_num
  simp only []
  rw [div_self (by positivity), show -log 1.25 * (t + 1) = -log 1.25 + -log 1.25 * t by ring, exp_add, e,
    show 2 * π * (t + 1) = 2 * π * t + 2 * π by ring, cos_add_two_pi, mul_assoc]
/-- pomozno -/
theorem prvi_red {u : ℝ → ℝ} {c : ℝ} (h : ∀ t, HasDerivAt u (-c * u t) t) (t : ℝ) : u t = u 0 * exp (-c * t) := by
  have := konst (fun t => exp (c * t) * u t) (fun t => ((odvod_exp c t).mul (h t)).congr_deriv (by ring)) t 0
  simp only [mul_zero, exp_zero, one_mul] at this
  rw [← this, mul_comm, ← mul_assoc, ← exp_add]; simp
/-- pomozno -/
theorem exp_nic {c : ℝ} (hc : 0 < c) : Tendsto (fun t => exp (-(c * t))) atTop (𝓝 0) :=
  tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_id.const_mul_atTop hc)

/-! Vsiljeno nihanje iz 2. Newtonovega zakona -/

/-- Imenovalec: (k − m w²)² + (b w)². -/
noncomputable def im (m k b w : ℝ) : ℝ := (k - m * w ^ 2) ^ 2 + (b * w) ^ 2
/-- Amplituda ustaljenega vsiljenega nihanja (izrek `vsiljeno`). -/
noncomputable def ust (m k b F w : ℝ) : ℝ := F / √(im m k b w)
/-- Ustaljeno gibanje. -/
noncomputable def ux (m k b F w t : ℝ) : ℝ := F / im m k b w * ((k - m * w ^ 2) * cos (w * t) + b * w * sin (w * t))
/-- Hitrost ustaljenega gibanja. -/
noncomputable def uv (m k b F w t : ℝ) : ℝ := F / im m k b w * w * (b * w * cos (w * t) - (k - m * w ^ 2) * sin (w * t))
/-- pomozno -/
theorem im_poz {m k b w : ℝ} (hb : 0 < b) (hw : 0 < w) : 0 < im m k b w := by unfold im; positivity
/-- pomozno -/
theorem u_resitev {m k b F w : ℝ} (hb : 0 < b) (hw : 0 < w) :
    Vsiljeno m k b F w (ux m k b F w) (uv m k b F w) (fun t => -w ^ 2 * ux m k b F w t) where
  hx t := ((((odvod_cos w t).const_mul (k - m * w ^ 2)).add ((odvod_sin w t).const_mul (b * w))).const_mul
    (F / im m k b w)).congr_deriv (by rw [uv]; ring)
  hv t := ((((odvod_cos w t).const_mul (b * w)).sub ((odvod_sin w t).const_mul (k - m * w ^ 2))).const_mul
    (F / im m k b w * w)).congr_deriv (by rw [ux]; ring)
  N t := by
    have h : F / im m k b w * im m k b w = F := div_mul_cancel₀ _ (im_poz hb hw).ne'
    have h2 : im m k b w = (k - m * w ^ 2) ^ 2 + (b * w) ^ 2 := rfl
    rw [ux, uv]
    linear_combination cos (w * t) * h - F / im m k b w * cos (w * t) * h2
/-- pomozno -/
theorem razlika {m k b F w : ℝ} {x v a x' v' a' : ℝ → ℝ} (h : Vsiljeno m k b F w x v a) (h' : Vsiljeno m k b F w x' v' a') :
    Duseno m k b (fun t => x t - x' t) (fun t => v t - v' t) (fun t => a t - a' t) where
  hx t := (h.hx t).sub (h'.hx t)
  hv t := (h.hv t).sub (h'.hv t)
  N t := by linear_combination h.N t - h'.N t
/-- pomozno -/
theorem dus_v_nic {m k b : ℝ} {x v a : ℝ → ℝ} (hm : 0 < m) (hb0 : 0 < b) (hb : b ^ 2 < 4 * m * k) (h : Duseno m k b x v a) :
    Tendsto x atTop (𝓝 0) := by
  have e := oblika hm hb h
  generalize wd m k b = w at *
  have hβ : 0 < b / (2 * m) := by positivity
  generalize b / (2 * m) = β at *
  generalize (v 0 + β * x 0) / w = B at *
  refine squeeze_zero_norm (a := fun t => exp (-(β * t)) * (|x 0| + |B|)) (fun t => ?_) ?_
  · rw [e t, norm_mul, Real.norm_eq_abs, abs_of_pos (exp_pos _), Real.norm_eq_abs]
    gcongr
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul, abs_mul]
    have h1 := abs_cos_le_one (w * t)
    have h2 := abs_sin_le_one (w * t)
    nlinarith [abs_nonneg (x 0), abs_nonneg B]
  · simpa using (exp_nic hβ).mul_const (|x 0| + |B|)
/-- pomozno -/
theorem ux_faza {m k b F w : ℝ} (hb : 0 < b) (hw : 0 < w) :
    ∃ φ, 0 < φ ∧ φ < π ∧ cos φ = (k - m * w ^ 2) / √(im m k b w) ∧ ∀ t, ux m k b F w t = ust m k b F w * cos (w * t - φ) := by
  have hi := im_poz (m := m) (k := k) hb hw
  have hD : 0 < √(im m k b w) := Real.sqrt_pos.2 hi
  have hD2 : √(im m k b w) ^ 2 = im m k b w := Real.sq_sqrt hi.le
  have h2 : im m k b w = (k - m * w ^ 2) ^ 2 + (b * w) ^ 2 := rfl
  have hbw : 0 < b * w := by positivity
  have hu : ∀ t, ux m k b F w t = F / √(im m k b w) ^ 2 * ((k - m * w ^ 2) * cos (w * t) + b * w * sin (w * t)) := fun t => by
    rw [hD2, ux]
  unfold ust
  generalize √(im m k b w) = D at *
  rw [h2] at hD2
  generalize k - m * w ^ 2 = A at *
  generalize b * w = B at *
  have hc1 : A / D < 1 := by rw [div_lt_one hD]; exact lt_of_pow_lt_pow_left₀ 2 hD.le (by nlinarith)
  have hc2 : -1 < A / D := by rw [lt_div_iff₀ hD]; nlinarith [sq_nonneg (A + D)]
  have hs : sin (arccos (A / D)) = B / D := by
    rw [sin_arccos]; refine koren_je (by positivity) ?_; field_simp; linarith
  refine ⟨arccos (A / D), arccos_pos.2 hc1, ?_, cos_arccos hc2.le hc1.le, fun t => ?_⟩
  · refine lt_of_le_of_ne (arccos_le_pi _) fun h => ?_
    rw [arccos_eq_pi] at h; linarith
  · rw [cos_sub, cos_arccos hc2.le hc1.le, hs, hu]; field_simp
/-- pomozno -/
theorem ust_amp {m k b F w : ℝ} (hm : 0 < m) (hk : 0 < k) :
    ust m k b F w = amp (F / k) (b / √(k * m)) (w / om k m) := by
  have hs : √(k * m) ^ 2 = k * m := Real.sq_sqrt (by positivity)
  have ho := om_sq hk hm
  have e : (1 - (w / om k m) ^ 2) ^ 2 + (b / √(k * m) * (w / om k m)) ^ 2 = im m k b w / k ^ 2 := by
    rw [mul_pow, div_pow, div_pow, hs, ho, im]; field_simp
  rw [amp, e, Real.sqrt_div' _ (by positivity), Real.sqrt_sq hk.le, ust]; field_simp

/-! Resonančna krivulja -/

/-- pomozno -/
theorem amp1 {s d : ℝ} (hd : 0 < d) : amp s d 1 = s / d := by
  rw [amp]; norm_num; rw [Real.sqrt_sq hd.le]
/-- pomozno -/
theorem im_vrh {d r : ℝ} (hd : 0 < d) (h1 : d ^ 2 < 2) : 0 < d ^ 2 * (1 - d ^ 2 / 4) ∧
    d ^ 2 * (1 - d ^ 2 / 4) ≤ (1 - r ^ 2) ^ 2 + (d * r) ^ 2 :=
  ⟨mul_pos (by positivity) (by linarith), by nlinarith [sq_nonneg (r ^ 2 - (1 - d ^ 2 / 2))]⟩
/-- pomozno -/
theorem vrh {s d : ℝ} (hs : 0 < s) (h0 : 0 < d) (h1 : d ^ 2 < 2) (r : ℝ) : amp s d r ≤ amp s d (√(1 - d ^ 2 / 2)) := by
  have hq : √(1 - d ^ 2 / 2) ^ 2 = 1 - d ^ 2 / 2 := Real.sq_sqrt (by linarith)
  obtain ⟨m, l⟩ := im_vrh (r := r) h0 h1
  unfold amp
  rw [show (1 - √(1 - d ^ 2 / 2) ^ 2) ^ 2 + (d * √(1 - d ^ 2 / 2)) ^ 2 = d ^ 2 * (1 - d ^ 2 / 4) by rw [mul_pow, hq]; ring]
  have := Real.sqrt_le_sqrt l
  have : 0 < √(d ^ 2 * (1 - d ^ 2 / 4)) := Real.sqrt_pos.2 m
  gcongr
/-- Pri šibkem dušenju je amplituda pri lastni frekvenci na 0,6 % enaka največji.
pomozno -/
theorem skoraj_vrh {s d : ℝ} (hs : 0 < s) (h0 : 0 < d) (h1 : d ≤ 1 / 5) (r : ℝ) : amp s d r ≤ 1.006 * amp s d 1 := by
  have hd2 : d ^ 2 ≤ 1 / 25 := by nlinarith
  obtain ⟨m, l⟩ := im_vrh (r := r) h0 (by linarith)
  rw [amp1 h0]
  unfold amp
  have h : d / 1.006 ≤ √((1 - r ^ 2) ^ 2 + (d * r) ^ 2) := by
    apply Real.le_sqrt_of_sq_le
    refine le_trans ?_ l
    have k : 1 ≤ (1 - d ^ 2 / 4) * 1.006 ^ 2 := by norm_num; linarith
    rw [div_pow, div_le_iff₀ (by norm_num), mul_assoc]
    exact le_mul_of_one_le_right (sq_nonneg d) k
  calc s / √((1 - r ^ 2) ^ 2 + (d * r) ^ 2) ≤ s / (d / 1.006) := by gcongr
    _ = 1.006 * (s / d) := by field_simp
/-- pomozno -/
theorem vrh_lega {d : ℝ} (h0 : 0 < d) (h1 : d ≤ 1 / 5) : 0.9898 < √(1 - d ^ 2 / 2) ∧ √(1 - d ^ 2 / 2) < 1 := by
  have hd2 : d ^ 2 ≤ 1 / 25 := by nlinarith
  have : 0 < d ^ 2 := by positivity
  constructor
  · rw [Real.lt_sqrt (by norm_num)]; norm_num at *; linarith
  · rw [Real.sqrt_lt' one_pos]; linarith
/-- pomozno -/
theorem amp_med {s d r c : ℝ} (hs : 0 < s) (hc : 0 < c) (h : c ^ 2 < (1 - r ^ 2) ^ 2 + (d * r) ^ 2) : amp s d r < s / c := by
  unfold amp
  have := (Real.lt_sqrt hc.le).2 h
  gcongr

/-! Ocene -/

/-- pomozno -/
theorem nu_ocena (u lo hi : ℝ) (hlo : 0 ≤ lo) (hhi : 0 < hi) (h1 : (lo * 6.283186) ^ 2 < u) (h2 : u < (hi * 6.283184) ^ 2) :
    lo < 1 / (2 * π) * √u ∧ 1 / (2 * π) * √u < hi := by
  obtain ⟨a, b⟩ := pim
  have hp := pi_pos
  have h1 := (Real.lt_sqrt (by positivity)).2 h1
  have h2 := (Real.sqrt_lt' (by positivity)).2 h2
  rw [one_div, inv_mul_eq_div, lt_div_iff₀ (by positivity), div_lt_iff₀ (by positivity)]
  constructor <;> nlinarith
/-- pomozno -/
theorem t0_ocena (u lo hi : ℝ) (hlo : 0 ≤ lo) (hhi : 0 < hi) (h1 : (lo / 6.283184) ^ 2 < u) (h2 : u < (hi / 6.283186) ^ 2) :
    lo < 2 * π * √u ∧ 2 * π * √u < hi := by
  obtain ⟨a, b⟩ := pim
  have h1 := (Real.lt_sqrt (by positivity)).2 h1
  have h2 := (Real.sqrt_lt' (by positivity)).2 h2
  rw [div_lt_iff₀ (by norm_num)] at h1
  rw [lt_div_iff₀ (by norm_num)] at h2
  have := Real.sqrt_nonneg u
  constructor <;> nlinarith
/-- pomozno -/
theorem l125 : 0.22288 < log 1.25 ∧ log 1.25 < 0.22322 := by
  obtain ⟨a, b⟩ := l2
  have h1 : log (1.25 ^ 59) < log (2 ^ 19) := log_lt_log (by norm_num) (by norm_num)
  have h2 : log (2 ^ 28) < log (1.25 ^ 87) := log_lt_log (by norm_num) (by norm_num)
  rw [log_pow, log_pow] at h1 h2
  norm_num at h1 h2 ⊢
  constructor <;> linarith
/-- pomozno -/
theorem dus_c (a c : ℝ) (ha : 0 < a) : Dusenje (fun t => a * exp (t * c)) := by
  refine ⟨by fun_prop, fun t => by positivity, fun s => ⟨exp (s * c), fun t => ?_⟩⟩
  rw [add_mul, exp_add]; ring
/-- pomozno -/
theorem raz_c (a c : ℝ) (hc : c ≠ 0) : (fun t => a * exp (t * c)) (log (1 / 2) / c) = (fun t => a * exp (t * c)) 0 / 2 := by
  simp only [div_mul_cancel₀ _ hc, exp_log (show (0 : ℝ) < 1 / 2 by norm_num), zero_mul, exp_zero]; ring
/-- pomozno -/
theorem fak_c (a q t₁ : ℝ) (hq : 0 < q) (ht : t₁ ≠ 0) :
    (fun t => a * exp (t * (log q / t₁))) t₁ = q * (fun t => a * exp (t * (log q / t₁))) 0 := by
  simp only [mul_div_cancel₀ _ ht, exp_log hq, zero_mul, exp_zero]; ring
/-- Razpolovni čas iz faktorja q v času t₁.
pomozno -/
theorem raz_iz_q {A : ℝ → ℝ} {t₁ T q : ℝ} (h : Dusenje A) (h1 : A t₁ = q * A 0) (hT : A T = A 0 / 2) :
    T * log q = -(t₁ * log 2) ∧ ∀ c, (∀ t, A t = A 0 * exp (t * c)) → t₁ * c = log q := by
  have h0 := h.poz 0
  have key : ∀ c, (∀ t, A t = A 0 * exp (t * c)) → t₁ * c = log q := fun c hc => by
    have : exp (t₁ * c) = q := mul_left_cancel₀ h0.ne' (by rw [← hc, h1]; ring)
    rw [← this, log_exp]
  obtain ⟨c, hc⟩ := eksp h
  have e2 : exp (T * c) = 1 / 2 := mul_left_cancel₀ h0.ne' (by rw [← hc, hT]; ring)
  have e3 : T * c = -log 2 := by rw [← log_inv, ← one_div, ← e2, log_exp]
  exact ⟨by rw [← key c hc]; linear_combination t₁ * e3, key⟩
/-- pomozno -/
theorem geom {x : ℕ → ℝ} {q : ℝ} (h : ∀ N, x (N + 1) = q * x N) (N : ℕ) : x N = x 0 * q ^ N := by
  induction N with
  | zero => simp
  | succ n ih => rw [h, ih, pow_succ]; ring
/-- pomozno -/
theorem geom_prica (a q : ℝ) (N : ℕ) : (fun n : ℕ => a * q ^ n) (N + 1) = q * (fun n : ℕ => a * q ^ n) N := by
  simp only [pow_succ]; ring
/-- pomozno -/
theorem raz_en (k x x' : ℝ) (hk : k ≠ 0) (hx : x ≠ 0) : En k x' / En k x = (x' / x) ^ 2 := by
  rw [En_eq, En_eq]; field_simp

/-! ## Razlaga 1 in 2: kako amplituda pojema -/

/-- Razlaga 1: nihajni čas nedušenega nihanja (najmanjša perioda) je isti za vsaki dve gibanji iste uteži na isti vzmeti.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#napaka-upocasni
besedilo: »Nihajni čas že pri nedušenem nihanju ni bil odvisen od amplitude.« -/
theorem napaka_upocasni (m k : ℝ) (x v a x' v' a' : ℝ → ℝ) (T T' : ℝ) (hm : 0 < m) (hk : 0 < k)
    (h : VzmetnoNihanje m k x v a) (h' : VzmetnoNihanje m k x' v' a') (hx : x 0 ≠ 0 ∨ v 0 ≠ 0) (hx' : x' 0 ≠ 0 ∨ v' 0 ≠ 0)
    (hT : IsLeast {T | 0 < T ∧ ∀ t, x (t + T) = x t} T)
    (hT' : IsLeast {T | 0 < T ∧ ∀ t, x' (t + T) = x' t} T') : T = T' :=
  (hT.unique (perioda hm hk h hx)).trans (hT'.unique (perioda hm hk h' hx')).symm
/-- pomozno -/
theorem zgled_per : IsLeast {T | 0 < T ∧ ∀ t : ℝ, (fun t => 0.05 * cos (10 * t)) (t + T) =
    (fun t => 0.05 * cos (10 * t)) t} (2 * π / om 40 0.4) :=
  perioda (by norm_num) (by norm_num) zgled_cos (Or.inl (by norm_num))
/-- pomozno -/
theorem zgled_per2 : IsLeast {T | 0 < T ∧ ∀ t : ℝ, (fun t => 0.05 * sin (10 * t)) (t + T) =
    (fun t => 0.05 * sin (10 * t)) t} (2 * π / om 40 0.4) :=
  perioda (by norm_num) (by norm_num) zgled_sin (Or.inr (by norm_num))
example := napaka_upocasni _ _ _ _ _ _ _ _ _ _ (by norm_num) (by norm_num) zgled_cos zgled_sin (Or.inl (by norm_num))
  (Or.inr (by norm_num)) zgled_per zgled_per2
/-- pomozno -/
theorem deska {x : ℕ → ℝ} (h : ∀ N, x (N + 1) = 0.8 * x N) (h0 : x 0 = 10) :
    x 1 = 8 ∧ x 2 = 6.4 ∧ x 3 = 5.12 := by
  rw [geom h, geom h 2, geom h 3, h0]; norm_num
/-- Razlaga 2, tabela: po enem nihaju 8 mm in 64 % energije.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#tabela-1
besedilo: »| $1$ | $8\,\mathrm{mm}$ | $64\,\%$ |« -/
theorem tabela_1 (x : ℕ → ℝ) (k : ℝ) (hk : k ≠ 0) (h : ∀ N, x (N + 1) = 0.8 * x N) (h0 : x 0 = 10) :
    x 1 = 8 ∧ En k (x 1) / En k (x 0) = 64 / 100 := by
  obtain ⟨a, -, -⟩ := deska h h0
  refine ⟨a, ?_⟩
  rw [raz_en k _ _ hk (by rw [h0]; norm_num), a, h0]; norm_num
example := tabela_1 (fun n => 10 * 0.8 ^ n) 1 (by norm_num) (geom_prica 10 0.8) (by norm_num)
/-- Razlaga 2, tabela: po dveh nihajih 6,4 mm in 41 % energije (na odstotek).
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#tabela-2
besedilo: »| $2$ | $6{,}4\,\mathrm{mm}$ | $41\,\%$ |« -/
theorem tabela_2 (x : ℕ → ℝ) (k : ℝ) (hk : k ≠ 0) (h : ∀ N, x (N + 1) = 0.8 * x N) (h0 : x 0 = 10) :
    x 2 = 6.4 ∧ |En k (x 2) / En k (x 0) * 100 - 41| < 0.5 := by
  obtain ⟨-, a, -⟩ := deska h h0
  refine ⟨a, ?_⟩
  rw [raz_en k _ _ hk (by rw [h0]; norm_num), a, h0, abs_lt]; norm_num
example := tabela_2 (fun n => 10 * 0.8 ^ n) 1 (by norm_num) (geom_prica 10 0.8) (by norm_num)
/-- Razlaga 2, tabela: po treh nihajih 5,1 mm (na desetinko) in 26 % energije (na odstotek).
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#tabela-3
besedilo: »| $3$ | $5{,}1\,\mathrm{mm}$ | $26\,\%$ |« -/
theorem tabela_3 (x : ℕ → ℝ) (k : ℝ) (hk : k ≠ 0) (h : ∀ N, x (N + 1) = 0.8 * x N) (h0 : x 0 = 10) :
    |x 3 - 5.1| < 0.05 ∧ |En k (x 3) / En k (x 0) * 100 - 26| < 0.5 := by
  obtain ⟨-, -, a⟩ := deska h h0
  rw [raz_en k _ _ hk (by rw [h0]; norm_num), a, h0, abs_lt, abs_lt]; norm_num
example := tabela_3 (fun n => 10 * 0.8 ^ n) 1 (by norm_num) (geom_prica 10 0.8) (by norm_num)
/-- Razlaga 2: razlike vrhov 10; 8; 6,4; 5,12 mm so 2; 1,6 in 1,28 mm (na desetinko 1,3), razmerje je ves čas 0,8.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#razlike-in-razmerje
besedilo: »Razlike med vrsticami niso enake: $2\,\mathrm{mm}$; $1{,}6\,\mathrm{mm}$; približno $1{,}3\,\mathrm{mm}$. Enako ostaja **razmerje** $q$ med naslednjo in prejšnjo amplitudo, tu $q = 0{,}8$. Začetno amplitudo $x_0$ torej z vsakim nihajem še enkrat pomnožimo s $q$.« -/
theorem razlike_in_razmerje (x : ℕ → ℝ) (h : ∀ N, x (N + 1) = 0.8 * x N) (h0 : x 0 = 10) :
    x 0 - x 1 = 2 ∧ x 1 - x 2 = 1.6 ∧ |x 2 - x 3 - 1.3| < 0.05 ∧ (∀ N, x (N + 1) / x N = 0.8) ∧
      ∀ N, x (N + 1) = x N * 0.8 := by
  obtain ⟨a, b, c⟩ := deska h h0
  refine ⟨by rw [a, h0]; norm_num, by rw [a, b]; norm_num, by rw [b, c, abs_lt]; norm_num, fun N => ?_, fun N => by rw [h, mul_comm]⟩
  have : x N ≠ 0 := by rw [geom h, h0]; positivity
  rw [h, mul_div_cancel_right₀ _ this]
example := razlike_in_razmerje (fun n => 10 * 0.8 ^ n) (geom_prica 10 0.8) (by norm_num)
/-- Razlaga 2 in povzetek: če je vsaka amplituda q-kratnik prejšnje, je po N nihajih x₀ qᴺ (in obratno).
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#amplituda-po-n
besedilo: »$$x_N = x_0\, q^N$$« -/
theorem amplituda_po_n (x : ℕ → ℝ) (q : ℝ) : (∀ N, x (N + 1) = q * x N) ↔ ∀ N, x N = x 0 * q ^ N :=
  ⟨fun h N => geom h N, fun h N => by rw [h, h N, pow_succ]; ring⟩
/-- Razlaga 2: če se amplituda v času s zmanjša, se v vsakem času s zmanjša za isti faktor q (0 < q < 1), torej A(t) = A(0)·q^(t/s); zmanjšanje v mm
ni stalno.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#eksponentno
besedilo: »Tako pojemanje je **eksponentno**: v enako dolgih časih se amplituda zmanjša za enak *faktor*, ne za enako število milimetrov.« -/
theorem eksponentno (A : ℝ → ℝ) (s q : ℝ) (h : Dusenje A) (hs0 : 0 < s) (h1 : A s = q * A 0) (hs : A s < A 0) :
    0 < q ∧ q < 1 ∧ (∀ t, A (t + s) = q * A t) ∧ (∀ t, A t = A 0 * q ^ (t / s)) ∧ ¬ ∃ r, ∀ t, A t - A (t + s) = r := by
  have p0 := h.poz 0
  have ps := h.poz s
  rw [h1] at ps hs
  have q0 : 0 < q := pos_of_mul_pos_left ps p0.le
  have q1 : q < 1 := by nlinarith
  have hq : ∀ t, A (t + s) = q * A t := by
    obtain ⟨p, hp⟩ := h.faktor s
    have e0 := hp 0
    rw [zero_add, h1] at e0
    rwa [mul_right_cancel₀ p0.ne' e0]
  refine ⟨q0, q1, hq, fun t => ?_, ?_⟩
  · obtain ⟨c, hc⟩ := eksp h
    have e : q = exp (s * c) := by
      have := hc s; rw [h1, mul_comm] at this; exact mul_left_cancel₀ p0.ne' this
    rw [hc t, e, ← exp_mul]; congr 2; field_simp
  · rintro ⟨r, hr⟩
    have r0 := hr 0; have r1 := hr s
    rw [hq s, h1] at r1; rw [zero_add, h1] at r0
    have : (1 - q) ^ 2 * A 0 = 0 := by linear_combination r0 - r1
    have : 0 < (1 - q) ^ 2 * A 0 := by have : 0 < 1 - q := by linarith
                                       positivity
    linarith
example := eksponentno _ 3 (1 / 2) (dus_zgled 4 3 (by norm_num)) (by norm_num) (by norm_num) (by norm_num)
/-- Razlaga 2: če se amplituda v enakih časih zmanjša za enak faktor in se v času T razpolovi, je A(t) = A(0)·(½)^(t/T).
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#razpolovni-zakon
besedilo: »$$x_0(t) = x_0(0) \cdot \left(\frac{1}{2}\right)^{t/t_{1/2}}$$« -/
theorem razpolovni_zakon (A : ℝ → ℝ) (T : ℝ) (h : Dusenje A) (hT : 0 < T) (h2 : A T = A 0 / 2) (t : ℝ) :
    A t = A 0 * (1 / 2) ^ (t / T) := razp h hT h2 t
example := razpolovni_zakon _ 3 (dus_zgled 4 3 (by norm_num)) (by norm_num) (dus_zgled2 4 3 (by norm_num)) 6
/-- pomozno -/
theorem deska_T {A : ℝ → ℝ} {T : ℝ} (h : Dusenje A) (h1 : A 0.25 = 0.8 * A 0) (hT : A T = A 0 / 2) :
    0.775 < T ∧ T < 0.7775 := by
  have e := (raz_iz_q h h1 hT).1
  rw [show (0.8 : ℝ) = 1.25⁻¹ by norm_num, log_inv] at e
  obtain ⟨a, b⟩ := l125
  obtain ⟨c, d⟩ := l2
  constructor <;> by_contra hh <;> rw [not_lt] at hh <;> nlinarith
/-- Razlaga 2: deska z nihajnim časom 0,25 s in q = 0,8: razpolovni čas T ≈ 0,78 s je med tremi in tremi in pol nihaji; po
1,55 s ostane četrtina (natančno v času 2T ≈ 1,55 s, amplituda ob 1,55 s je četrtina na stotinko).
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#deska-razpolovni
besedilo: »Deski se amplituda razpolovi v približno $0{,}78\,\mathrm{s}$, to je v dobrih treh nihajih. Po $1{,}55\,\mathrm{s}$ ostane še četrtina začetne amplitude.« -/
theorem deska_razpolovni (A : ℝ → ℝ) (T : ℝ) (h : Dusenje A) (h1 : A 0.25 = 0.8 * A 0) (hT : A T = A 0 / 2) :
    |T - 0.78| < 0.005 ∧ 3 < T / 0.25 ∧ T / 0.25 < 3.5 ∧ A (2 * T) = A 0 / 4 ∧ |2 * T - 1.55| < 0.005 ∧
      |A 1.55 / A 0 - 1 / 4| < 0.01 := by
  obtain ⟨a, b⟩ := deska_T h h1 hT
  have h0 := h.poz 0
  have hT0 : 0 < T := by linarith
  refine ⟨by rw [abs_lt]; constructor <;> linarith, by rw [lt_div_iff₀ (by norm_num)]; linarith, by
    rw [div_lt_iff₀ (by norm_num)]; linarith, ?_, by rw [abs_lt]; constructor <;> linarith, ?_⟩
  · rw [razp h hT0 hT, mul_div_assoc, div_self hT0.ne', show (2 * 1 : ℝ) = ((2 : ℕ) : ℝ) by norm_num, rpow_natCast]; ring
  · rw [razp h hT0 hT, mul_div_cancel_left₀ _ h0.ne']
    have e : (1 / 2 : ℝ) ^ (1.55 / T) = exp (-(1.55 / T * log 2)) := by
      rw [rpow_def_of_pos (by norm_num), one_div, log_inv]; congr 1; ring
    have q1 : 1.55 / T < 2.0001 := by rw [div_lt_iff₀ hT0]; linarith
    have q2 : 1.99 < 1.55 / T := by rw [lt_div_iff₀ hT0]; linarith
    have p1 : (1 / 2 : ℝ) ^ (1.55 / T) < (1 / 2) ^ (1.99 : ℝ) := rpow_lt_rpow_of_exponent_gt (by norm_num) (by norm_num) q2
    have p2 : (1 / 2 : ℝ) ^ (2.0001 : ℝ) < (1 / 2) ^ (1.55 / T) := rpow_lt_rpow_of_exponent_gt (by norm_num) (by norm_num) q1
    have b0 : ∀ u : ℝ, (1 / 2 : ℝ) ^ (2 - u) = 1 / 4 * exp (u * log 2) := fun u => by
      rw [rpow_sub (by norm_num), rpow_def_of_pos (by norm_num) u,
        show log (1 / 2) * u = -(u * log 2) by rw [one_div, log_inv]; ring, exp_neg]; norm_num
    obtain ⟨c, d⟩ := l2
    have u1 : exp (0.01 * log 2) < 1.01 := by
      rw [← lt_log_iff_exp_lt (by norm_num)]
      have := one_sub_inv_le_log_of_pos (show (0 : ℝ) < 1.01 by norm_num)
      norm_num at this ⊢; linarith
    have u2 := add_one_le_exp (-0.0001 * log 2)
    rw [show (1.99 : ℝ) = 2 - 0.01 by norm_num, b0] at p1
    rw [show (2.0001 : ℝ) = 2 - -0.0001 by norm_num, b0] at p2
    rw [abs_lt]; constructor <;> linarith
/-- pomozno -/
theorem l08 : log 0.8 ≠ 0 := by
  rw [show (0.8 : ℝ) = 1.25⁻¹ by norm_num, log_inv]; linarith [l125.1]
example := deska_razpolovni _ _ (dus_c 10 (log 0.8 / 0.25) (by norm_num)) (fak_c 10 0.8 0.25 (by norm_num) (by norm_num))
  (raz_c 10 (log 0.8 / 0.25) (div_ne_zero l08 (by norm_num)))
/-- Razlaga 2: pri enakem nihajnem času t₁ da manjši q (< 1) krajši razpolovni čas.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#manjsi-q
besedilo: »Manjši $q$ pomeni močnejše dušenje, zato je tudi razpolovni čas krajši.« -/
theorem manjsi_q (A A' : ℝ → ℝ) (t₁ q q' T T' : ℝ) (h : Dusenje A) (h' : Dusenje A') (ht : 0 < t₁) (hq' : q' < q) (hq : q < 1)
    (h1 : A t₁ = q * A 0) (h1' : A' t₁ = q' * A' 0) (hT : A T = A 0 / 2) (hT' : A' T' = A' 0 / 2) : 0 < T' ∧ T' < T := by
  have e := (raz_iz_q h h1 hT).1
  have e' := (raz_iz_q h' h1' hT').1
  have q0 : 0 < q' := pos_of_mul_pos_left (h1' ▸ h'.poz t₁) (h'.poz 0).le
  have l1 : log q' < log q := log_lt_log q0 hq'
  have l0 : log q < 0 := log_neg (q0.trans hq') hq
  have hp : 0 < t₁ * log 2 := by have := l2.1; positivity
  have T0 : 0 < T' := by by_contra hh; rw [not_lt] at hh; nlinarith
  refine ⟨T0, ?_⟩
  by_contra hh; rw [not_lt] at hh; nlinarith
/-- pomozno -/
theorem l05 : log 0.5 ≠ 0 := by
  rw [show (0.5 : ℝ) = 2⁻¹ by norm_num, log_inv]; linarith [l2.1]
example := manjsi_q _ _ 1 0.8 0.5 _ _ (dus_c 10 (log 0.8 / 1) (by norm_num)) (dus_c 10 (log 0.5 / 1) (by norm_num))
  (by norm_num) (by norm_num) (by norm_num) (fak_c 10 0.8 1 (by norm_num) (by norm_num))
  (fak_c 10 0.5 1 (by norm_num) (by norm_num)) (raz_c 10 _ (div_ne_zero l08 (by norm_num)))
  (raz_c 10 _ (div_ne_zero l05 (by norm_num)))
/-- pomozno -/
theorem mocno {l₁ l₂ : ℝ} {x v a : ℝ → ℝ} (h1 : 0 < l₂) (h2 : l₂ < l₁) (hx : ∀ t, HasDerivAt x (v t) t)
    (hv : ∀ t, HasDerivAt v (a t) t) (ha : ∀ t, a t = -(l₁ * l₂) * x t - (l₁ + l₂) * v t) (h0 : 0 < x 0) (hv0 : v 0 = 0) :
    (∀ t, 0 ≤ t → 0 < x t) ∧ Tendsto x atTop (𝓝 0) := by
  have u1 := prvi_red (u := fun t => v t + l₁ * x t) (c := l₂)
    (fun t => ((hv t).add ((hx t).const_mul l₁)).congr_deriv (by rw [ha]; ring))
  have u2 := prvi_red (u := fun t => v t + l₂ * x t) (c := l₁)
    (fun t => ((hv t).add ((hx t).const_mul l₂)).congr_deriv (by rw [ha]; ring))
  simp only [hv0, zero_add] at u1 u2
  have hd : 0 < l₁ - l₂ := by linarith
  have e : ∀ t, x t = x 0 / (l₁ - l₂) * (l₁ * exp (-(l₂ * t)) - l₂ * exp (-(l₁ * t))) := fun t => by
    have a1 := u1 t; have a2 := u2 t
    rw [neg_mul] at a1 a2
    field_simp; linear_combination a1 - a2
  constructor
  · intro t ht
    rw [e]
    have : exp (-(l₁ * t)) ≤ exp (-(l₂ * t)) := by gcongr
    have p := exp_pos (-(l₁ * t))
    have : 0 < l₁ * exp (-(l₂ * t)) - l₂ * exp (-(l₁ * t)) := by nlinarith
    positivity
  · rw [show x = _ from funext e]
    simpa using (((exp_nic h1).const_mul l₁).sub ((exp_nic (h1.trans h2)).const_mul l₂)).const_mul (x 0 / (l₁ - l₂))
/-- Razlaga 2: pri zelo močnem dušenju (b² > 4mk) telo, spuščeno iz x(0) > 0, ne pride nikoli na drugo stran in se
približuje ravnovesni legi.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#zelo-mocno-dusenje
besedilo: »telo sploh ne zaniha, ampak se počasi vrne v ravnovesno lego.« -/
theorem zelo_mocno_dusenje (m k b : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (hb : 0 < b) (h4 : 4 * m * k < b ^ 2)
    (h : Duseno m k b x v a) (h0 : 0 < x 0) (hv : v 0 = 0) : (∀ t, 0 ≤ t → 0 < x t) ∧ Tendsto x atTop (𝓝 0) := by
  have hs : 0 < √(b ^ 2 - 4 * m * k) := Real.sqrt_pos.2 (by linarith)
  have hs2 : √(b ^ 2 - 4 * m * k) ^ 2 = b ^ 2 - 4 * m * k := Real.sq_sqrt (by linarith)
  generalize √(b ^ 2 - 4 * m * k) = s at *
  have hmk : 0 < m * k := by positivity
  have hsb : s < b := lt_of_pow_lt_pow_left₀ 2 hb.le (by linarith)
  refine mocno (l₁ := (b + s) / (2 * m)) (l₂ := (b - s) / (2 * m)) (div_pos (by linarith) (by positivity))
    (by gcongr; linarith) h.hx h.hv (fun t => ?_) h0 hv
  have e1 : (b + s) / (2 * m) * ((b - s) / (2 * m)) = k / m := by field_simp; linear_combination -hs2
  have e2 : (b + s) / (2 * m) + (b - s) / (2 * m) = b / m := by field_simp; ring
  rw [e1, e2]
  have := h.N t
  field_simp; linarith
/-- pomozno -/
theorem prica_mocno : Duseno 1 2 3 (fun t => 2 * exp (-1 * t) - exp (-2 * t)) (fun t => -2 * exp (-1 * t) + 2 * exp (-2 * t))
    (fun t => 2 * exp (-1 * t) - 4 * exp (-2 * t)) where
  hx t := (((odvod_exp (-1) t).const_mul 2).sub (odvod_exp (-2) t)).congr_deriv (by ring)
  hv t := (((odvod_exp (-1) t).const_mul (-2)).add ((odvod_exp (-2) t).const_mul 2)).congr_deriv (by ring)
  N t := by ring
example := (zelo_mocno_dusenje 1 2 3 _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) prica_mocno (by norm_num)
  (by norm_num)).1 1 (by norm_num)

/-! ## Razlaga 3: energija -/

/-- Razlaga 3: pri nedušenem nihanju je vsota kinetične in prožnostne energije stalna.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#energija-stalna
besedilo: »Pri nedušenem nihanju se energija le pretaka med prožnostno in kinetično, vsota je stalna.« -/
theorem energija_stalna (m k : ℝ) (x v a : ℝ → ℝ) (h : VzmetnoNihanje m k x v a) (t s : ℝ) :
    1 / 2 * m * v t ^ 2 + En k (x t) = 1 / 2 * m * v s ^ 2 + En k (x s) := by
  simp only [En_eq]
  exact konst (fun t => 1 / 2 * m * v t ^ 2 + 1 / 2 * k * x t ^ 2) (fun t =>
    ((((h.hv t).pow 2).const_mul (1 / 2 * m)).add (((h.hx t).pow 2).const_mul (1 / 2 * k))).congr_deriv
      (by norm_num; linear_combination v t * h.N t)) t s
example := energija_stalna _ _ _ _ _ zgled_cos 0 1
/-- Razlaga 3: v skrajni legi (krajevni ekstrem odmika) dušenega nihanja je hitrost 0, zato je vsa energija prožnostna, ½ k x₀² (delo pri raztegu); energija je sorazmerna s kvadratom
amplitude; 0,8-kratna amplituda pomeni 0,64-kratno energijo.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#energija
besedilo: »V skrajni legi deska za hip miruje, zato je tam vsa energija prožnostna. Na začetku je $W_0 = \frac{1}{2} k x_0^2$, po $N$ nihajih pa $W_N = \frac{1}{2} k x_N^2$, kjer je $k$ koeficient prožnosti deske. Energija je torej sorazmerna s **kvadratom** amplitude. Ko amplituda pade na $0{,}8$ prejšnje, pade energija na $0{,}8^2 = 0{,}64$ prejšnje:« -/
theorem energija (m k : ℝ) (x : ℕ → ℝ) (v : ℕ → ℝ) (hv : ∀ N, v N = 0) (N : ℕ) :
    (∀ (b : ℝ) (y w a : ℝ → ℝ) (t : ℝ), Duseno m k b y w a → IsLocalExtr y t →
      w t = 0 ∧ 1 / 2 * m * w t ^ 2 + En k (y t) = 1 / 2 * k * y t ^ 2) ∧
    1 / 2 * m * v N ^ 2 + En k (x N) = En k (x N) ∧ En k (x 0) = 1 / 2 * k * x 0 ^ 2 ∧ En k (x N) = 1 / 2 * k * x N ^ 2 ∧
      (∀ c y, En k (c * y) = c ^ 2 * En k y) ∧ (0.8 ^ 2 : ℝ) = 0.64 ∧ ∀ y, En k (0.8 * y) = 0.64 * En k y := by
  simp only [En_eq, hv]
  exact ⟨fun b y w a t h he => by
    have := he.hasDerivAt_eq_zero (h.hx t)
    exact ⟨this, by rw [this]; ring⟩, by ring, trivial, trivial, fun c y => by ring, by norm_num, fun y => by norm_num; ring⟩
example := energija 1 1 (fun n => 10 * 0.8 ^ n) (fun _ => 0) (fun _ => rfl) 1
example := (energija 0.4 40 (fun _ => 0.05) (fun _ => 0) (fun _ => rfl) 0).1 0 _ _ _ 0
  ⟨zgled_cos.hx, zgled_cos.hv, fun t => by rw [zgled_cos.N t]; ring⟩
  (Or.inr (Filter.Eventually.of_forall fun t => by simp only [mul_zero, cos_zero]; linarith [cos_le_one (10 * t)]))
/-- Razlaga 3: razmerje energij je kvadrat razmerja amplitud.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#razmerje-energij
besedilo: »$$\frac{W_N}{W_0} = \left(\frac{x_N}{x_0}\right)^2$$« -/
theorem razmerje_energij (k x₀ xN : ℝ) (hk : k ≠ 0) (hx : x₀ ≠ 0) : En k xN / En k x₀ = (xN / x₀) ^ 2 := raz_en k x₀ xN hk hx
example := razmerje_energij 1 2 1 (by norm_num) (by norm_num)
/-- Razlaga 3: če amplituda pade za delež p, energija pade za 2p − p², torej malo manj kot dvakrat toliko (razmerje 2 − p gre pri
šibkem dušenju proti 2); pri p = 10 % ostane 0,81, izgubi se 19 %.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#izguba-v-nihaju
besedilo: »Pri šibkem dušenju je odstotek izgubljene energije skoraj dvakrat večji od odstotka, za katerega pade amplituda. Če amplituda v enem nihaju pade za $10\,\%$, ostane $0{,}9^2 = 0{,}81$ energije, izgubi pa se $19\,\%$ energije.« -/
theorem izguba_v_nihaju (k y : ℝ) (hk : 0 < k) (hy : 0 < y) :
    (∀ p, 0 < p → (En k y - En k ((1 - p) * y)) / En k y / p = 2 - p) ∧ (0.9 ^ 2 : ℝ) = 0.81 ∧
      En k ((1 - 10 / 100) * y) = 0.81 * En k y ∧ En k y - En k ((1 - 10 / 100) * y) = 19 / 100 * En k y := by
  simp only [En_eq]
  refine ⟨fun p hp => by field_simp; ring, by norm_num, by norm_num; ring, by ring⟩
example := (izguba_v_nihaju 1 1 (by norm_num) (by norm_num)).1 0.1 (by norm_num)
/-- Razlaga 3, vprašanje za razmislek: razpolovni čas 3 s, po 9 s trije razpolovni časi: amplituda (½)³ = 1/8, energija (1/8)² = 1/64 ≈ 1,6 %.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#devet-sekund
besedilo: »V $9\,\mathrm{s}$ minejo trije razpolovni časi. Amplituda je $\left(\frac{1}{2}\right)^3 = \frac{1}{8}$ začetne. Energija gre s kvadratom amplitude: $\left(\frac{1}{8}\right)^2 = \frac{1}{64}$, to je približno $1{,}6\,\%$ začetne.« -/
theorem devet_sekund (A : ℝ → ℝ) (k : ℝ) (hk : k ≠ 0) (h : Dusenje A) (h1 : A 3 = A 0 / 2) :
    (9 / 3 : ℝ) = 3 ∧ A 9 = (1 / 2) ^ 3 * A 0 ∧ ((1 / 2) ^ 3 : ℝ) = 1 / 8 ∧ En k (A 9) / En k (A 0) = (1 / 8) ^ 2 ∧
      ((1 / 8) ^ 2 : ℝ) = 1 / 64 ∧ |1 / 64 * 100 - (1.6 : ℝ)| < 0.05 := by
  have h0 := h.poz 0
  have e : A 9 = (1 / 2) ^ 3 * A 0 := by
    rw [razp h (by norm_num) h1, show (9 / 3 : ℝ) = ((3 : ℕ) : ℝ) by norm_num, rpow_natCast]; ring
  refine ⟨by norm_num, e, by norm_num, ?_, by norm_num, by rw [abs_lt]; norm_num⟩
  rw [raz_en k _ _ hk h0.ne', e, mul_div_assoc, div_self h0.ne']; norm_num
example := devet_sekund _ 1 (by norm_num) (dus_zgled 4 3 (by norm_num)) (dus_zgled2 4 3 (by norm_num))

/-! ## Razlaga 4 do 7: lastna frekvenca, vsiljeno nihanje, resonanca -/

/-- Razlaga 4: nihajni čas uteži na vzmeti iz 2. Newtonovega zakona in frekvenca kot njegova obratna vrednost (ν₀ t₀ = 1).
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#nihajni-cas-vzmet
besedilo: »Pri nihalu na vzmeti jo dobiš iz nihajnega časa $t_0 = 2\pi\sqrt{\frac{m}{k}}$, saj je $\nu_0 = \frac{1}{t_0}$:« -/
theorem nihajni_cas_vzmet (m k t₀ ν₀ : ℝ) (hm : 0 < m) (hk : 0 < k) (h : NihajniCas m k t₀) (hν : ν₀ * t₀ = 1) :
    t₀ = 2 * π * √(m / k) ∧ ν₀ = 1 / t₀ := ⟨(nc hm hk).1 h, eq_one_div_of_mul_eq_one_left hν⟩
example := nihajni_cas_vzmet 1 1 (2 * π * √(1 / 1)) (1 / (2 * π)) (by norm_num) (by norm_num)
  ((nc (by norm_num) (by norm_num)).2 rfl) (by have := pi_pos; norm_num; field_simp)
/-- Razlaga 4: lastna frekvenca uteži na vzmeti iz 2. Newtonovega zakona.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#lastna-frekvenca
besedilo: »$$\nu_0 = \frac{1}{2\pi}\sqrt{\frac{k}{m}}$$« -/
theorem lastna_frekvenca (m k ν : ℝ) (hm : 0 < m) (hk : 0 < k) :
    NihajniCas m k (1 / ν) ↔ ν = 1 / (2 * π) * √(k / m) := lf hm hk
example := lastna_frekvenca 0.4 40 1 (by norm_num) (by norm_num)
/-- Razlaga 4: pri šibkem dušenju (b² < 4mk) se vsako gibanje pod silo F cos(2πν t) približa nihanju s frekvenco sile ν
(nihajni čas 1/ν) in z amplitudo s resonančne krivulje pri razmerju ν/ν₀, ne glede na začetek gibanja.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#vsiljeno
besedilo: »nato se ustali. Deska niha s frekvenco **naprave**, ne s svojo.« -/
theorem vsiljeno (m k b F ν : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (hb : 0 < b) (h4 : b ^ 2 < 4 * m * k) (hF : 0 < F)
    (hν : 0 < ν) (h : Vsiljeno m k b F (2 * π * ν) x v a) :
    ∃ φ, Tendsto (fun t => x t - amp (F / k) (b / √(k * m)) (ν / nu k m) * cos (2 * π * ν * t - φ)) atTop (𝓝 0) ∧
      IsLeast {T | 0 < T ∧ ∀ t, amp (F / k) (b / √(k * m)) (ν / nu k m) * cos (2 * π * ν * (t + T) - φ) =
        amp (F / k) (b / √(k * m)) (ν / nu k m) * cos (2 * π * ν * t - φ)} (1 / ν) := by
  have hp := pi_pos
  have hw : 0 < 2 * π * ν := by positivity
  have hn := nu_poz hk hm
  have hr : ν / nu k m = 2 * π * ν / om k m := by rw [om_nu]; field_simp
  rw [hr, ← ust_amp hm hk]
  obtain ⟨φ, -, -, -, hφ⟩ := ux_faza (m := m) (k := k) (F := F) hb hw
  have hX : 0 < ust m k b F (2 * π * ν) := div_pos hF (Real.sqrt_pos.2 (im_poz hb hw))
  generalize ust m k b F (2 * π * ν) = X at *
  refine ⟨φ, ?_, ⟨by positivity, fun t => ?_⟩, ?_⟩
  · simp only [← hφ]
    exact dus_v_nic hm hb h4 (razlika h (u_resitev hb hw))
  · rw [show 2 * π * ν * (t + 1 / ν) - φ = 2 * π * ν * t - φ + 2 * π by field_simp; ring, cos_add_two_pi]
  · rintro T ⟨hT, hper⟩
    have := skupna (A := cos φ) (B := sin φ) (c := 1) hw ?_ one_pos hT fun t => ?_
    · calc 1 / ν = 2 * π / (2 * π * ν) := by field_simp
        _ ≤ T := this
    · by_contra hh; push Not at hh
      have := sin_sq_add_cos_sq φ
      rw [hh.1, hh.2] at this; norm_num at this
    · have e := mul_left_cancel₀ hX.ne' (hper t)
      rw [cos_sub, cos_sub] at e; linear_combination e
example := vsiljeno 1 1 1 1 1 _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (u_resitev (by norm_num) (by have := pi_pos; positivity))
/-- Razlaga 5, vprašanje za razmislek: pri 8 Hz = 2·4 Hz in počasnem odmiku 1 mm je amplituda (šibko dušenje) med 0,25 in 0,35 mm, torej manjša.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#osem-hercev
besedilo: »Manjša, približno $0{,}3\,\mathrm{mm}$.« -/
theorem osem_hercev (d : ℝ) (h0 : 0 < d) (h1 : d ≤ 1 / 5) : amp 1 d (8 / 4) < 1 ∧ |amp 1 d (8 / 4) - 0.3| < 0.05 := by
  have hd2 : d ^ 2 ≤ 1 / 25 := by nlinarith
  have hd : 0 < d ^ 2 := by positivity
  have e : amp 1 d (8 / 4) = 1 / √(9 + 4 * d ^ 2) := by unfold amp; congr 2; ring
  have a : 3 < √(9 + 4 * d ^ 2) := by rw [Real.lt_sqrt (by norm_num)]; linarith
  have b : √(9 + 4 * d ^ 2) < 3.03 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num; linarith
  have c1 : 1 / √(9 + 4 * d ^ 2) < 1 / 3 := by gcongr
  have c2 : 1 / 3.03 < 1 / √(9 + 4 * d ^ 2) := by gcongr
  rw [e, abs_lt]; norm_num at *; refine ⟨by linarith, by linarith, by linarith⟩
example := osem_hercev 0.1 (by norm_num) (by norm_num)
/-- Razlaga 5: resonančna krivulja deske (ν₀ = 4 Hz, odmik 1 mm, šibko dušenje) ima vrh pri 4,0 Hz (na desetinko herca; natančno pri
4√(1 − d²/2)); amplituda pri ν₀ se od največje razlikuje za manj kot 1 % in je vsaj 5-kratna.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#vrh-krivulje
besedilo: »Vrh je pri šibkem dušenju tam, kjer je $\nu = \nu_0$.« -/
theorem vrh_krivulje (d : ℝ) (h0 : 0 < d) (h1 : d ≤ 1 / 5) : ∃ νm, |νm - 4| < 0.05 ∧ (∀ ν, amp 1 d (ν / 4) ≤ amp 1 d (νm / 4)) ∧
    (∀ ν, amp 1 d (ν / 4) ≤ 1.006 * amp 1 d (4 / 4)) ∧ 5 ≤ amp 1 d (4 / 4) := by
  have hd2 : d ^ 2 ≤ 1 / 25 := by nlinarith
  obtain ⟨a, b⟩ := vrh_lega h0 h1
  rw [show (4 / 4 : ℝ) = 1 by norm_num]
  refine ⟨4 * √(1 - d ^ 2 / 2), by rw [abs_lt]; constructor <;> linarith, fun ν => ?_, fun ν => skoraj_vrh one_pos h0 h1 _, ?_⟩
  · rw [mul_div_cancel_left₀ _ (by norm_num)]; exact vrh one_pos h0 (by linarith) _
  · rw [amp1 h0, le_div_iff₀ h0]; linarith
example := vrh_krivulje 0.1 (by norm_num) (by norm_num)
/-- Razlaga 6: v resonanci (k = m ω²) je ustaljena hitrost v vsakem trenutku v smeri sile (moč F·v ≥ 0); pri vsaki drugi frekvenci sila v
nekem trenutku deluje proti gibanju (moč < 0). `ux`, `uv` sta odmik in hitrost ustaljenega gibanja.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#sila-v-smeri
besedilo: »V resonanci sila vedno potiska v smeri gibanja, zato deski ves čas dovaja energijo. Pri drugih frekvencah jo del nihaja zavira.« -/
theorem sila_v_smeri (m k b F w : ℝ) (hb : 0 < b) (hF : 0 < F) (hw : 0 < w) :
    Vsiljeno m k b F w (ux m k b F w) (uv m k b F w) (fun t => -w ^ 2 * ux m k b F w t) ∧
      (k = m * w ^ 2 ↔ ∀ t, 0 ≤ F * cos (w * t) * uv m k b F w t) := by
  refine ⟨u_resitev hb hw, ?_⟩
  have hi := im_poz (m := m) (k := k) hb hw
  have hc : 0 < F / im m k b w * w * F := by positivity
  have hbw : 0 < b * w := by positivity
  constructor
  · intro hk t
    have e : F * cos (w * t) * uv m k b F w t = F / im m k b w * w * F * (b * w * cos (w * t) ^ 2) := by
      have h0 : k - m * w ^ 2 = 0 := by rw [hk]; ring
      rw [uv, h0]; ring
    rw [e]; positivity
  · intro h
    by_contra hne
    have hA : k - m * w ^ 2 ≠ 0 := sub_ne_zero.2 hne
    have := h (arctan (2 * (b * w) / (k - m * w ^ 2)) / w)
    rw [uv, show w * (arctan (2 * (b * w) / (k - m * w ^ 2)) / w) = arctan (2 * (b * w) / (k - m * w ^ 2)) by field_simp] at this
    have hcos := cos_arctan_pos (2 * (b * w) / (k - m * w ^ 2))
    have ht : (k - m * w ^ 2) * sin (arctan (2 * (b * w) / (k - m * w ^ 2))) =
        2 * (b * w) * cos (arctan (2 * (b * w) / (k - m * w ^ 2))) := by
      have := tan_arctan (2 * (b * w) / (k - m * w ^ 2))
      rw [tan_eq_sin_div_cos, div_eq_div_iff hcos.ne' hA] at this
      linarith
    generalize arctan (2 * (b * w) / (k - m * w ^ 2)) = θ at *
    rw [ht] at this
    have e : F * cos θ * (F / im m k b w * w * (b * w * cos θ - 2 * (b * w) * cos θ)) =
        -(F / im m k b w * w * F * (b * w * cos θ ^ 2)) := by ring
    rw [e] at this
    have : 0 < F / im m k b w * w * F * (b * w * cos θ ^ 2) := by positivity
    linarith
example := sila_v_smeri 1 1 1 1 2 (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/
theorem cos2 (c w : ℝ) (hw : 0 < w) : ∫ t in (0 : ℝ)..(2 * π / w), c * cos (w * t) ^ 2 = c * (π / w) := by
  rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_comp_mul_left (fun u => cos u ^ 2) hw.ne',
    mul_div_cancel₀ _ hw.ne', integral_cos_sq]
  simp; left; field_simp
/-- Energija, ki jo v enem nihaju dovede sila F cos(ω t) v smeri hitrosti X ω cos(ω t), in energija, ki jo odvzame upor b·v.
pomozno -/
theorem bilanca (b F w X : ℝ) (hw : 0 < w) : ∫ t in (0 : ℝ)..(2 * π / w), F * cos (w * t) * (X * w * cos (w * t)) = π * F * X ∧
    ∫ t in (0 : ℝ)..(2 * π / w), b * (X * w * cos (w * t)) * (X * w * cos (w * t)) = π * b * w * X ^ 2 := by
  have e1 : ∀ t, F * cos (w * t) * (X * w * cos (w * t)) = F * X * w * cos (w * t) ^ 2 := fun t => by ring
  have e2 : ∀ t, b * (X * w * cos (w * t)) * (X * w * cos (w * t)) = b * X ^ 2 * w ^ 2 * cos (w * t) ^ 2 := fun t => by ring
  simp only [e1, e2, cos2 _ w hw]
  constructor <;> field_simp
/-- Razlaga 6: v resonanci pri amplitudi X je v enem nihaju izguba ∫ b v² dt manjša od dovedene energije ∫ F v dt natanko tedaj, ko je X manjša od
F/(b ω); pri tej amplitudi se izenačita in to je amplituda ustaljenega nihanja.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#energijska-bilanca
besedilo: »Amplituda zato raste le, dokler dušenje v enem nihaju ne odvzame toliko energije, kolikor je naprava dovede.« -/
theorem energijska_bilanca (m b F w X : ℝ) (hb : 0 < b) (hw : 0 < w) (hX : 0 < X) :
    ((∫ t in (0 : ℝ)..(2 * π / w), b * (X * w * cos (w * t)) * (X * w * cos (w * t))) <
      (∫ t in (0 : ℝ)..(2 * π / w), F * cos (w * t) * (X * w * cos (w * t))) ↔ X < F / (b * w)) ∧
    ((∫ t in (0 : ℝ)..(2 * π / w), b * (X * w * cos (w * t)) * (X * w * cos (w * t))) =
      (∫ t in (0 : ℝ)..(2 * π / w), F * cos (w * t) * (X * w * cos (w * t))) ↔ X = F / (b * w)) ∧
    ust m (m * w ^ 2) b F w = F / (b * w) := by
  have hp := pi_pos
  have hc : 0 < π * X := by positivity
  rw [(bilanca b F w X hw).1, (bilanca b F w X hw).2, show π * b * w * X ^ 2 = π * X * (X * (b * w)) by ring,
    show π * F * X = π * X * F by ring, mul_lt_mul_iff_right₀ hc, mul_right_inj' hc.ne', lt_div_iff₀ (by positivity),
    eq_div_iff (by positivity)]
  refine ⟨Iff.rfl, Iff.rfl, ?_⟩
  rw [ust, im, sub_self, zero_pow two_ne_zero, zero_add, Real.sqrt_sq (by positivity)]
example := energijska_bilanca 1 1 1 1 1 (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/
theorem nizji {s d d' : ℝ} (hs : 0 < s) (h0 : 0 < d) (hd : d < d') : amp s d' 1 < amp s d 1 ∧
    ∀ r, 0 < r → r ≠ 1 → amp s d r / amp s d 1 < amp s d' r / amp s d' 1 := by
  have hd' : 0 < d' := h0.trans hd
  rw [amp1 h0, amp1 hd']
  refine ⟨by gcongr, fun r hr hr1 => ?_⟩
  have hA : 0 < (1 - r ^ 2) ^ 2 := by
    have : 1 - r ^ 2 ≠ 0 := fun h => hr1 ((pow_eq_one_iff_of_nonneg hr.le two_ne_zero).1 (by linarith))
    positivity
  have e : ∀ c, 0 < c → amp s c r / (s / c) = c / √((1 - r ^ 2) ^ 2 + (c * r) ^ 2) := fun c hc => by
    unfold amp; field_simp
  rw [e d h0, e d' hd', div_lt_div_iff₀ (Real.sqrt_pos.2 (by positivity)) (Real.sqrt_pos.2 (by positivity))]
  refine lt_of_pow_lt_pow_left₀ 2 (by positivity) ?_
  rw [mul_pow d, mul_pow d' √((1 - r ^ 2) ^ 2 + (d * r) ^ 2), Real.sq_sqrt (by positivity), Real.sq_sqrt (by positivity)]
  have : d ^ 2 < d' ^ 2 := by gcongr
  nlinarith [mul_lt_mul_of_pos_left this hA]
/-- Razlaga 6: pri močnejšem dušenju je ustaljena amplituda v resonanci F/(b ω), pri kateri se izgube izenačijo z dovedeno energijo, manjša.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#nizji-vrh
besedilo: »Pri močnejšem dušenju to ravnovesje nastopi že pri manjši amplitudi, zato je vrh nižji.« -/
theorem nizji_vrh (m b b' F w : ℝ) (hb : 0 < b) (hbb : b < b') (hF : 0 < F) (hw : 0 < w) :
    ust m (m * w ^ 2) b' F w < ust m (m * w ^ 2) b F w := by
  have hb' := hb.trans hbb
  rw [(energijska_bilanca m b F w 1 hb hw one_pos).2.2, (energijska_bilanca m b' F w 1 hb' hw one_pos).2.2]
  gcongr
example := nizji_vrh 1 1 2 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Razlaga 7: voda z ν₀ = 1,8 Hz: pri 1,8 koraka na sekundo je v resonanci (vsaj 5-kratni počasni odmik), pri 1,2 koraka na sekundo je
amplituda manj kot 1,81-kratna, torej več kot 2,7-krat manjša (šibko dušenje).
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#vedro
besedilo: »Voda ima $\nu_0 \approx 1{,}8\,\mathrm{Hz}$, tvoji koraki pa so jo potiskali z $\nu = 1{,}8\,\mathrm{Hz}$. Počasnejša hoja je dovolj, da se resonanci izogneš.« -/
theorem vedro (s d : ℝ) (hs : 0 < s) (h0 : 0 < d) (h1 : d ≤ 1 / 5) : (∀ r, amp s d r ≤ 1.006 * amp s d (1.8 / 1.8)) ∧
    5 * s ≤ amp s d (1.8 / 1.8) ∧ amp s d (1.2 / 1.8) < 1.81 * s ∧ 2.7 * amp s d (1.2 / 1.8) < amp s d (1.8 / 1.8) := by
  rw [show (1.8 / 1.8 : ℝ) = 1 by norm_num, show (1.2 / 1.8 : ℝ) = 2 / 3 by norm_num]
  have a : 5 * s ≤ amp s d 1 := by rw [amp1 h0, le_div_iff₀ h0]; nlinarith
  have b : amp s d (2 / 3) < 1.81 * s := by
    refine (amp_med hs (c := 0.553) (by norm_num) (by nlinarith [sq_nonneg d])).trans ?_
    rw [div_lt_iff₀ (by norm_num)]; nlinarith
  exact ⟨skoraj_vrh hs h0 h1, a, b, by linarith⟩
example := vedro 1 0.1 (by norm_num) (by norm_num) (by norm_num)
/-- Razlaga 7: k = 40 N/m: pri 1 kg je lastna frekvenca 1,01 Hz, pri 2 kg 0,71 Hz.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#podvojena-masa
besedilo: »Nato maso podvoji z drugo utežjo: lastna frekvenca se zniža z $1{,}01\,\mathrm{Hz}$ na $0{,}71\,\mathrm{Hz}$« -/
theorem podvojena_masa (ν ν' : ℝ) (h : NihajniCas 1 40 (1 / ν)) (h' : NihajniCas (2 * 1) 40 (1 / ν')) :
    |ν - 1.01| < 0.005 ∧ |ν' - 0.71| < 0.005 ∧ ν' < ν := by
  rw [lf (by norm_num) (by norm_num)] at h h'
  obtain ⟨a, b⟩ := nu_ocena (40 / 1) 1.0055 1.0145 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨c, d⟩ := nu_ocena (40 / (2 * 1)) 0.7055 0.7145 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [← nu, ← h] at a b; rw [← nu, ← h'] at c d
  rw [abs_lt, abs_lt]; refine ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩, by linarith⟩
example := podvojena_masa _ _ ((lf (by norm_num) (by norm_num)).2 rfl) ((lf (by norm_num) (by norm_num)).2 rfl)

/-! ## Rešeni primeri -/

/-- Primer 1: delež energije po N nihajih je kvadrat razmerja amplitud, torej q^(2N).
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#svincnica-obrazec-energija
besedilo: »$\dfrac{W_N}{W_0} = \left(\dfrac{x_N}{x_0}\right)^2$« -/
theorem svincnica_obrazec_energija (x : ℕ → ℝ) (k q : ℝ) (hk : k ≠ 0) (h : ∀ N, x (N + 1) = q * x N) (h0 : x 0 ≠ 0) (N : ℕ) :
    En k (x N) / En k (x 0) = (x N / x 0) ^ 2 ∧ En k (x N) / En k (x 0) = (q ^ N) ^ 2 := by
  have e := raz_en k (x 0) (x N) hk h0
  exact ⟨e, by rw [e, geom h N, mul_div_cancel_left₀ _ h0]⟩
example := svincnica_obrazec_energija (fun n => 40 * 0.7 ^ n) 1 0.7 (by norm_num) (geom_prica 40 0.7) (by norm_num) 3
/-- Primer 1: vsak nihaj množi z 0,70, trije skupaj z 0,70³ = 0,343.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#svincnica-potenca
besedilo: »Vsak nihaj amplitudo pomnoži z istim številom, zato uporabimo potenco: $0{,}70^3 = 0{,}343$.« -/
theorem svincnica_potenca (x : ℕ → ℝ) (h : ∀ N, x (N + 1) = 0.70 * x N) : x 3 = x 0 * 0.70 ^ 3 ∧ (0.70 ^ 3 : ℝ) = 0.343 :=
  ⟨geom h 3, by norm_num⟩
example := svincnica_potenca (fun n => 40 * 0.70 ^ n) (geom_prica 40 0.70)
/-- Primer 1: x₃ = 40·0,343 = 13,72 mm ≈ 14 mm.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#svincnica-amplituda
besedilo: »Amplituda: $x_3 = 40\,\mathrm{mm} \cdot 0{,}343 = 13{,}72\,\mathrm{mm} \approx 14\,\mathrm{mm}$.« -/
theorem svincnica_amplituda (x : ℕ → ℝ) (h : ∀ N, x (N + 1) = 0.70 * x N) (h0 : x 0 = 40) :
    x 3 = 40 * 0.343 ∧ x 3 = 13.72 ∧ |x 3 - 14| < 0.5 := by
  rw [geom h 3, h0, abs_lt]; norm_num
example := svincnica_amplituda (fun n => 40 * 0.70 ^ n) (geom_prica 40 0.70) (by norm_num)
/-- Primer 1: delež energije je 0,343² ≈ 0,12.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#svincnica-energija
besedilo: »Energija je sorazmerna s kvadratom amplitude, zato razmerje amplitud kvadriramo: $0{,}343^2 \approx 0{,}12$.« -/
theorem svincnica_energija (x : ℕ → ℝ) (k : ℝ) (hk : k ≠ 0) (h : ∀ N, x (N + 1) = 0.70 * x N) (h0 : x 0 = 40) :
    (∀ c y, En k (c * y) = c ^ 2 * En k y) ∧ x 3 / x 0 = 0.343 ∧ En k (x 3) / En k (x 0) = 0.343 ^ 2 ∧
      |0.343 ^ 2 - (0.12 : ℝ)| < 0.005 := by
  have e : x 3 / x 0 = 0.343 := by rw [geom h 3, h0]; norm_num
  refine ⟨fun c y => by rw [En_eq, En_eq]; ring, e, ?_, by rw [abs_lt]; norm_num⟩
  rw [raz_en k _ _ hk (by rw [h0]; norm_num), e]
example := svincnica_energija (fun n => 40 * 0.70 ^ n) 1 (by norm_num) (geom_prica 40 0.70) (by norm_num)
/-- Primer 1, odgovor: približno 14 mm, približno 12 % energije.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#svincnica-odgovor
besedilo: »po treh nihajih je amplituda približno $14\,\mathrm{mm}$, ostalo je le še okrog $12\,\%$ energije.« -/
theorem svincnica_odgovor (x : ℕ → ℝ) (k : ℝ) (hk : k ≠ 0) (h : ∀ N, x (N + 1) = 0.70 * x N) (h0 : x 0 = 40) :
    |x 3 - 14| < 0.5 ∧ |En k (x 3) / En k (x 0) * 100 - 12| < 0.5 := by
  refine ⟨(svincnica_amplituda x h h0).2.2, ?_⟩
  rw [(svincnica_energija x k hk h h0).2.2.1, abs_lt]; norm_num
example := svincnica_odgovor (fun n => 40 * 0.70 ^ n) 1 (by norm_num) (geom_prica 40 0.70) (by norm_num)

/-- Primer 2: lastna frekvenca kompresorja na nogicah kot uteži na vzmeti.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#kompresor-obrazec
besedilo: »$\nu_0 = \dfrac{1}{2\pi}\sqrt{\dfrac{k}{m}}$« -/
theorem kompresor_obrazec (m k ν₀ : ℝ) (hm : 0 < m) (hk : 0 < k) (h : NihajniCas m k (1 / ν₀)) :
    ν₀ = 1 / (2 * π) * √(k / m) := (lf hm hk).1 h
example := kompresor_obrazec 40 160000 _ (by norm_num) (by norm_num) ((lf (by norm_num) (by norm_num)).2 rfl)
/-- Primer 2: 1500 sunkov v 60 s je 25 Hz.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#kompresor-vzbujanje
besedilo: »Vrtljaje na minuto pretvorimo v herce, ker primerjamo frekvenci v isti enoti: $\nu = \dfrac{1500}{60\,\mathrm{s}} = 25\,\mathrm{Hz}$.« -/
theorem kompresor_vzbujanje (ν : ℝ) (h : ν * 60 = 1500) : ν = 1500 / 60 ∧ ν = 25 := by
  constructor <;> linarith
example := kompresor_vzbujanje 25 (by norm_num)
/-- Primer 2: krožna frekvenca √(k/m) = √4000 ≈ 63,2.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#kompresor-koren
besedilo: »Najprej koren: $\sqrt{\dfrac{160\,000}{40}} = \sqrt{4000} \approx 63{,}2$« -/
theorem kompresor_koren : om 160000 40 = √4000 ∧ √(160000 / 40) = √(4000 : ℝ) ∧ |√(4000 : ℝ) - 63.2| < 0.05 := by
  have a : 63.24 < √(4000 : ℝ) := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have b : √(4000 : ℝ) < 63.25 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  exact ⟨by rw [om]; norm_num, by norm_num, by rw [abs_lt]; constructor <;> linarith⟩
/-- pomozno -/
theorem kompresor_nu {ν₀ : ℝ} (h : NihajniCas 40 160000 (1 / ν₀)) : 10.06 < ν₀ ∧ ν₀ < 10.07 := by
  rw [lf (by norm_num) (by norm_num)] at h
  rw [h]
  exact nu_ocena (160000 / 40) 10.06 10.07 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Primer 2: ν₀ = 63,2/(2π) ≈ 10,1 Hz (tudi brez vmesnega zaokroževanja); manj kot polovica od 25 Hz. Sila motorja raste s kvadratom
vrtljajev (kot v skici lekcije; s je odmik, ki bi ga povzročila stalna sila, enaka tisti pri ν₀): amplituda med delom je (šibko dušenje) več kot 4-krat manjša
kot v resonanci.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#kompresor-lastna
besedilo: »Lastna frekvenca: $\nu_0 = \dfrac{63{,}2\,\mathrm{s^{-1}}}{2\pi} \approx 10{,}1\,\mathrm{Hz}$. To je precej manj od $25\,\mathrm{Hz}$, zato resonance med delom ni.« -/
theorem kompresor_lastna (ν₀ s d : ℝ) (h : NihajniCas 40 160000 (1 / ν₀)) (hs : 0 < s) (h0 : 0 < d) (h1 : d ≤ 1 / 5) :
    |63.2 / (2 * π) - 10.1| < 0.05 ∧ |ν₀ - 10.1| < 0.05 ∧ ν₀ < 25 / 2 ∧
      4 * amp (s * (25 / ν₀) ^ 2) d (25 / ν₀) < amp (s * (ν₀ / ν₀) ^ 2) d (ν₀ / ν₀) := by
  obtain ⟨a, b⟩ := kompresor_nu h
  obtain ⟨c, e⟩ := pim
  refine ⟨?_, by rw [abs_lt]; constructor <;> linarith, by linarith, ?_⟩
  · rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (by positivity), div_lt_iff₀ (by positivity)]
    constructor <;> linarith
  · have hp : 0 < ν₀ := by linarith
    have r1 : 6.163 < (25 / ν₀) ^ 2 := by rw [div_pow, lt_div_iff₀ (by positivity)]; nlinarith
    have r2 : (25 / ν₀) ^ 2 < 6.177 := by rw [div_pow, div_lt_iff₀ (by positivity)]; nlinarith
    rw [div_self hp.ne', one_pow, mul_one, amp1 h0]
    have e : amp (s * (25 / ν₀) ^ 2) d (25 / ν₀) < s * (25 / ν₀) ^ 2 / 5.16 :=
      amp_med (by positivity) (by norm_num) (by nlinarith [sq_nonneg (d * (25 / ν₀))])
    have f : 5 * s ≤ s / d := by rw [le_div_iff₀ h0]; nlinarith
    have g : s * (25 / ν₀) ^ 2 < s * 6.177 := by gcongr
    have : s * (25 / ν₀) ^ 2 / 5.16 < s * 6.177 / 5.16 := by gcongr
    norm_num at *; linarith
example := kompresor_lastna _ 1 0.1 ((lf (by norm_num) (by norm_num)).2 rfl) (by norm_num) (by norm_num) (by norm_num)
/-- Primer 2: 10,1·60 = 606 sunkov na minuto; nezaokrožena vrednost je 604, na stotice in na desetice 600.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#kompresor-na-minuto
besedilo: »V resonanci bi motor sunil $10{,}1$-krat na sekundo, torej $10{,}1 \cdot 60 = 606$-krat na minuto, okrog $600$-krat.« -/
theorem kompresor_na_minuto (ν₀ : ℝ) (h : NihajniCas 40 160000 (1 / ν₀)) :
    |ν₀ - 10.1| < 0.05 ∧ (10.1 * 60 : ℝ) = 606 ∧ |ν₀ * 60 - 600| < 5 := by
  obtain ⟨a, b⟩ := kompresor_nu h
  rw [abs_lt, abs_lt]; refine ⟨⟨by linarith, by linarith⟩, by norm_num, ⟨by linarith, by linarith⟩⟩
example := kompresor_na_minuto _ ((lf (by norm_num) (by norm_num)).2 rfl)
/-- Primer 2, odgovor: v resonanci je pri približno 600 vrtljajih na minuto, kar je med 0 in 1500 vrtljaji.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#kompresor-odgovor
besedilo: »med delom kompresor ni v resonanci. Vanjo pride pri približno $600$ vrtljajih na minuto.« -/
theorem kompresor_odgovor (ν₀ n : ℝ) (h : NihajniCas 40 160000 (1 / ν₀)) (hn : n / 60 = ν₀) :
    ν₀ ≠ 1500 / 60 ∧ |n - 600| < 5 ∧ 0 < n ∧ n < 1500 := by
  obtain ⟨a, b⟩ := kompresor_nu h
  have : n = 60 * ν₀ := by linarith
  rw [abs_lt]; refine ⟨by intro hh; rw [hh] at b; norm_num at b, ⟨by linarith, by linarith⟩, by linarith, by linarith⟩
example := kompresor_odgovor _ (60 * nu 160000 40) ((lf (by norm_num) (by norm_num)).2 rfl) (by ring)

/-- pomozno -/
theorem k_iz_nu {m k ν : ℝ} (hm : 0 < m) (hk : 0 < k) (h : ν = nu k m) : k = m * (2 * π * ν) ^ 2 := by
  have := om_sq hk hm
  rw [om_nu, ← h] at this; rw [this]; field_simp
/-- pomozno -/
theorem k_razmerje {m k₁ k₂ ν₁ ν₂ : ℝ} (hm : 0 < m) (h1 : 0 < k₁) (h2 : 0 < k₂) (n1 : NihajniCas m k₁ (1 / ν₁))
    (n2 : NihajniCas m k₂ (1 / ν₂)) : k₂ / k₁ = (ν₂ / ν₁) ^ 2 := by
  have e1 := (lf hm h1).1 n1
  have hp := pi_pos
  have p1 : 0 < ν₁ := by rw [e1]; exact nu_poz h1 hm
  rw [k_iz_nu hm h1 e1, k_iz_nu hm h2 ((lf hm h2).1 n2)]
  field_simp
/-- Primer 3: iz lastne frekvence ν₀ = (1/2π)√(k/m) pri isti masi m sledi, da je k = m(2πν₀)² in zato k₂/k₁ = (ν₂/ν₁)².
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#brv-iz-obrazca
besedilo: »Iz $\nu_0 = \dfrac{1}{2\pi}\sqrt{\dfrac{k}{m}}$ pri enaki masi sledi« -/
theorem brv_iz_obrazca (m k₁ k₂ ν₁ ν₂ : ℝ) (hm : 0 < m) (h1 : 0 < k₁) (h2 : 0 < k₂) (e1 : ν₁ = 1 / (2 * π) * √(k₁ / m))
    (e2 : ν₂ = 1 / (2 * π) * √(k₂ / m)) : k₁ = m * (2 * π * ν₁) ^ 2 ∧ k₂ = m * (2 * π * ν₂) ^ 2 ∧ k₂ / k₁ = (ν₂ / ν₁) ^ 2 :=
  ⟨k_iz_nu hm h1 e1, k_iz_nu hm h2 e2, k_razmerje hm h1 h2 ((lf hm h1).2 e1) ((lf hm h2).2 e2)⟩
example := brv_iz_obrazca 1 1 4 _ _ (by norm_num) (by norm_num) (by norm_num) rfl rfl
/-- Primer 3: razmerje koeficientov prožnosti pri enaki masi, iz 2. Newtonovega zakona.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#brv-razmerje
besedilo: »$\dfrac{k_2}{k_1} = \left(\dfrac{\nu_2}{\nu_1}\right)^2$« -/
theorem brv_razmerje (m k₁ k₂ ν₁ ν₂ : ℝ) (hm : 0 < m) (h1 : 0 < k₁) (h2 : 0 < k₂) (n1 : NihajniCas m k₁ (1 / ν₁))
    (n2 : NihajniCas m k₂ (1 / ν₂)) : k₂ / k₁ = (ν₂ / ν₁) ^ 2 := k_razmerje hm h1 h2 n1 n2
example := brv_razmerje 1 1 4 _ _ (by norm_num) (by norm_num) (by norm_num) ((lf (by norm_num) (by norm_num)).2 rfl)
  ((lf (by norm_num) (by norm_num)).2 rfl)
/-- Primer 3: 12 nihajev v 6,0 s je 2,0 Hz.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#brv-lastna
besedilo: »preizkus pokaže lastno frekvenco: $\nu_1 = \dfrac{12}{6{,}0\,\mathrm{s}} = 2{,}0\,\mathrm{Hz}$.« -/
theorem brv_lastna (t₀ ν₁ : ℝ) (h : 12 * t₀ = 6.0) (hν : ν₁ * t₀ = 1) : ν₁ = 12 / 6.0 ∧ ν₁ = 2.0 := by
  have : t₀ = 0.5 := by linarith
  rw [this] at hν
  constructor <;> linarith
example := brv_lastna 0.5 2 (by norm_num) (by norm_num)
/-- Primer 3: frekvenca korakov 2 Hz je enaka lastni; v resonanci je amplituda pri šibkem dušenju vsaj 5-krat večja od odmika pri stalni sili.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#brv-resonanca
besedilo: »Koraki imajo enako frekvenco, $2\,\mathrm{Hz}$. Hoja vzbuja brv v resonanci« -/
theorem brv_resonanca (s d ν₁ : ℝ) (hs : 0 < s) (h0 : 0 < d) (h1 : d ≤ 1 / 5) (h : ν₁ * (6.0 / 12) = 1) :
    ν₁ = 2 ∧ 5 * s ≤ amp s d (2 / ν₁) := by
  have e : ν₁ = 2 := by linarith
  refine ⟨e, ?_⟩
  rw [e, div_self two_ne_zero, amp1 h0, le_div_iff₀ h0]; nlinarith
example := brv_resonanca 1 0.1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Primer 3: lastna frekvenca je sorazmerna s √k, k s kvadratom frekvence; s 2,0 Hz na 3,0 Hz je k₂/k₁ = 1,5² = 2,25.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#brv-izid
besedilo: »Lastna frekvenca je sorazmerna s korenom iz $k$, zato je $k$ sorazmeren s kvadratom frekvence: $\dfrac{k_2}{k_1} = \left(\dfrac{3{,}0}{2{,}0}\right)^2 = 2{,}25$.« -/
theorem brv_izid (m k₁ k₂ : ℝ) (hm : 0 < m) (h1 : 0 < k₁) (h2 : 0 < k₂) (n1 : NihajniCas m k₁ (1 / 2.0))
    (n2 : NihajniCas m k₂ (1 / 3.0)) : k₂ / k₁ = (3.0 / 2.0) ^ 2 ∧ k₂ / k₁ = 2.25 ∧
      (∀ k, nu k m = 1 / (2 * π * √m) * √k) ∧ ∀ q, 0 < q → nu (q ^ 2 * k₁) m = q * nu k₁ m := by
  have e := k_razmerje hm h1 h2 n1 n2
  refine ⟨e, by rw [e]; norm_num, fun k => ?_, fun q hq => ?_⟩
  · rw [nu, Real.sqrt_div' _ hm.le]; have := pi_pos; field_simp
  · rw [nu, nu, mul_div_assoc, Real.sqrt_mul (by positivity), Real.sqrt_sq hq.le]; ring
/-- pomozno -/
theorem prica_nu {m ν : ℝ} (hm : 0 < m) (hν : 0 < ν) : NihajniCas m (m * (2 * π * ν) ^ 2) (1 / ν) := by
  have hp := pi_pos
  rw [lf hm (by positivity), nu, mul_div_cancel_left₀ _ hm.ne', Real.sqrt_sq (by positivity)]; field_simp
example := (brv_izid 1 _ _ (by norm_num) (by have := pi_pos; positivity) (by have := pi_pos; positivity)
  (prica_nu (by norm_num) (by norm_num)) (prica_nu (by norm_num) (by norm_num))).2.2.2 2 (by norm_num)
/-- Primer 3, odgovor: k mora biti 2,25-krat večji; če je masa z nosilci večja (m₂ > m₁), je potrebno razmerje večje od 2,25.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#brv-odgovor
besedilo: »Tesar mora koeficient prožnosti povečati na $2{,}25$-kratnik, na primer z dodatnimi nosilci. Ker tudi ti nekaj tehtajo, mora biti povečanje v resnici še malo večje.« -/
theorem brv_odgovor (m₁ m₂ k₁ k₂ : ℝ) (hm : 0 < m₁) (hm2 : m₁ < m₂) (h1 : 0 < k₁) (h2 : 0 < k₂)
    (n1 : NihajniCas m₁ k₁ (1 / 2.0)) (n2 : NihajniCas m₂ k₂ (1 / 3.0)) :
    (∀ k, 0 < k → (NihajniCas m₁ k (1 / 3.0) ↔ k = 2.25 * k₁)) ∧ 2.25 < k₂ / k₁ := by
  have hp := pi_pos
  have e1 := k_iz_nu hm h1 ((lf hm h1).1 n1)
  have e2 := k_iz_nu (hm.trans hm2) h2 ((lf (hm.trans hm2) h2).1 n2)
  refine ⟨fun k hk => ⟨fun h => ?_, fun h => ?_⟩, ?_⟩
  · rw [k_iz_nu hm hk ((lf hm hk).1 h), e1]; norm_num; ring
  · have := prica_nu (ν := 3.0) hm (by norm_num)
    rwa [show m₁ * (2 * π * 3.0) ^ 2 = k by rw [h, e1]; norm_num; ring] at this
  · rw [lt_div_iff₀ h1, e1, e2, show 2.25 * (m₁ * (2 * π * 2.0) ^ 2) = m₁ * (36 * π ^ 2) by norm_num; ring,
      show m₂ * (2 * π * 3.0) ^ 2 = m₂ * (36 * π ^ 2) by rw [show (3.0 : ℝ) = 3 by norm_num]; ring]
    gcongr
example := (brv_odgovor 1 1.1 _ _ (by norm_num) (by norm_num) (by have := pi_pos; positivity) (by have := pi_pos; positivity)
  (prica_nu (by norm_num) (by norm_num)) (prica_nu (by norm_num) (by norm_num))).1 1 (by norm_num)

/-- pomozno -/
theorem vrv {m l g T : ℝ} (hm : 0 < m) (hl : 0 < l) (hg : 0 < g) : NihajniCas m (m * g / l) T ↔ T = 2 * π * √(l / g) := by
  rw [nc hm (by positivity), show m / (m * g / l) = l / g by field_simp]
/-- Primer 4: breme na vrvi pri majhnih odmikih (m·a = −(m g/l)·x) ima nihajni čas 2π√(l/g).
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#nihalo-obrazec
besedilo: »$t_0 = 2\pi\sqrt{\dfrac{l}{g}}$« -/
theorem nihalo_obrazec (m l g t₀ : ℝ) (hm : 0 < m) (hl : 0 < l) (hg : 0 < g) :
    NihajniCas m (m * g / l) t₀ ↔ t₀ = 2 * π * √(l / g) := vrv hm hl hg
example := nihalo_obrazec 100 36 9.81 12 (by norm_num) (by norm_num) (by norm_num)
/-- Primer 4: pri 36 m je t₀ ≈ 12,0 s.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#zerjav-dolga-vrv
besedilo: »Breme na vrvi je nihalo. Pri dolgi vrvi je $t_0 = 2\pi\sqrt{\dfrac{36}{9{,}81}}\,\mathrm{s} \approx 12{,}0\,\mathrm{s}$.« -/
theorem zerjav_dolga_vrv (m t₀ : ℝ) (hm : 0 < m) (h : NihajniCas m (m * 9.81 / 36) t₀) :
    t₀ = 2 * π * √(36 / 9.81) ∧ |t₀ - 12.0| < 0.05 := by
  rw [vrv hm (by norm_num) (by norm_num)] at h
  obtain ⟨a, b⟩ := t0_ocena (36 / 9.81) 12.03 12.04 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [h, abs_lt]; exact ⟨rfl, by linarith, by linarith⟩
example := zerjav_dolga_vrv 100 _ (by norm_num) ((vrv (by norm_num) (by norm_num) (by norm_num)).2 rfl)
/-- Primer 4: enaka nihajna časa pomenita enaki frekvenci; sunki na 12 s in breme z nihajnim časom 12,04 s imajo frekvenci, ki se
razlikujeta za manj kot 0,5 %; amplituda je pri vsakem šibkem dušenju (0 < d ≤ 1/5) več kot 4,9-krat večja od odmika pri stalni sili s,
pri 1/20 ≤ d pa več kot 95 % tiste pri ν₀; ta je na 0,6 % enaka največji.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#zerjav-resonanca
besedilo: »Enaka časa pomenita tudi enaki frekvenci, zato so sunki breme zibali v resonanci.« -/
theorem zerjav_resonanca (m t₀ s d : ℝ) (hm : 0 < m) (h : NihajniCas m (m * 9.81 / 36) t₀) (hs : 0 < s) (h0 : 0 < d)
    (h1 : d ≤ 1 / 5) : (∀ T T' : ℝ, 1 / T = 1 / T' ↔ T = T') ∧ |1 / 12 / (1 / t₀) - 1| < 0.005 ∧
      4.9 * s < amp s d (1 / 12 / (1 / t₀)) ∧ (1 / 20 ≤ d → 0.95 * amp s d 1 < amp s d (1 / 12 / (1 / t₀))) ∧ ∀ r, amp s d r ≤ 1.006 * amp s d 1 := by
  obtain ⟨a, b⟩ := t0_ocena (36 / 9.81) 12.03 12.04 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [vrv hm (by norm_num) (by norm_num)] at h
  rw [← h] at a b
  refine ⟨fun T T' => by simp, ?_, ?_, fun hd => ?_, skoraj_vrh hs h0 h1⟩ <;> rw [show 1 / 12 / (1 / t₀) = t₀ / 12 by field_simp]
  · rw [abs_lt]; constructor <;> linarith
  · have r1 : 1.0025 ≤ t₀ / 12 := by linarith
    have r2 : t₀ / 12 ≤ 1.00334 := by linarith
    generalize t₀ / 12 = r at *
    have q1 : 1 ≤ r ^ 2 := by nlinarith
    have q2 : r ^ 2 ≤ 1.0067 := by nlinarith
    have q3 : (1 - r ^ 2) ^ 2 ≤ 0.000045 := by nlinarith
    have q4 : d ^ 2 ≤ 1 / 25 := by nlinarith
    have q5 : (d * r) ^ 2 ≤ 1 / 25 * 1.0067 := by rw [mul_pow]; gcongr
    have p : 0 < (1 - r ^ 2) ^ 2 + (d * r) ^ 2 := by
      have : 0 < r := by linarith
      positivity
    have q6 : √((1 - r ^ 2) ^ 2 + (d * r) ^ 2) < 1 / 4.9 := by
      rw [Real.sqrt_lt' (by positivity)]; norm_num at *; linarith
    rw [amp, lt_div_iff₀ (Real.sqrt_pos.2 p)]
    calc 4.9 * s * √((1 - r ^ 2) ^ 2 + (d * r) ^ 2) < 4.9 * s * (1 / 4.9) := by gcongr
      _ = s := by field_simp
  · have r1 : 1.0025 ≤ t₀ / 12 := by linarith
    have r2 : t₀ / 12 ≤ 1.00334 := by linarith
    generalize t₀ / 12 = r at *
    have q1 : 1 ≤ r ^ 2 := by nlinarith
    have q2 : r ^ 2 ≤ 1.0067 := by nlinarith
    have q3 : (1 - r ^ 2) ^ 2 ≤ 0.000045 := by nlinarith
    have q4 : 1 / 400 ≤ d ^ 2 := by nlinarith
    have q5 : (d * r) ^ 2 ≤ d ^ 2 * 1.0067 := by rw [mul_pow]; gcongr
    have p : 0 < (1 - r ^ 2) ^ 2 + (d * r) ^ 2 := by
      have : 0 < r := by linarith
      positivity
    have q6 : √((1 - r ^ 2) ^ 2 + (d * r) ^ 2) < d / 0.95 := by
      rw [Real.sqrt_lt' (by positivity), div_pow, lt_div_iff₀ (by norm_num)]; norm_num at *; linarith
    rw [amp1 h0, amp, lt_div_iff₀ (Real.sqrt_pos.2 p)]
    calc 0.95 * (s / d) * √((1 - r ^ 2) ^ 2 + (d * r) ^ 2) < 0.95 * (s / d) * (d / 0.95) := by gcongr
      _ = s := by field_simp
example := zerjav_resonanca 100 _ 1 0.1 (by norm_num) ((vrv (by norm_num) (by norm_num) (by norm_num)).2 rfl) (by norm_num)
  (by norm_num) (by norm_num)
/-- Primer 4: pri 16 m je t₀ ≈ 8,0 s; sunki na 12 s se ne ujemajo več: razmerje frekvenc je približno 2/3 in amplituda je manj kot 1,85-kratna
namesto vsaj 5-kratna (šibko dušenje).
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#zerjav-kratka-vrv
besedilo: »$t_0 = 2\pi\sqrt{\dfrac{16}{9{,}81}}\,\mathrm{s} \approx 8{,}0\,\mathrm{s}$. Sunki na $12\,\mathrm{s}$ se z nihanjem ne ujemajo več. Žerjavist je ravnal prav: resonance ni« -/
theorem zerjav_kratka_vrv (m t₀ s d : ℝ) (hm : 0 < m) (h : NihajniCas m (m * 9.81 / 16) t₀) (hs : 0 < s) (h0 : 0 < d)
    (h1 : d ≤ 1 / 5) : t₀ = 2 * π * √(16 / 9.81) ∧ |t₀ - 8.0| < 0.05 ∧ t₀ ≠ 12 ∧ amp s d (1 / 12 / (1 / t₀)) < 1.85 * s ∧
      5 * s ≤ amp s d 1 := by
  obtain ⟨a, b⟩ := t0_ocena (16 / 9.81) 8.02 8.03 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [vrv hm (by norm_num) (by norm_num)] at h
  rw [← h] at a b
  refine ⟨h, by rw [abs_lt]; constructor <;> linarith, by linarith, ?_, ?_⟩
  · rw [show 1 / 12 / (1 / t₀) = t₀ / 12 by field_simp]
    have h2 : (t₀ / 12) ^ 2 < 0.448 := by rw [div_pow]; nlinarith
    refine (amp_med hs (c := 0.551) (by norm_num) (by nlinarith [sq_nonneg (d * (t₀ / 12))])).trans ?_
    rw [div_lt_iff₀ (by norm_num)]; nlinarith
  · rw [amp1 h0, le_div_iff₀ h0]; nlinarith
example := zerjav_kratka_vrv 100 _ 1 0.1 (by norm_num) ((vrv (by norm_num) (by norm_num) (by norm_num)).2 rfl) (by norm_num)
  (by norm_num) (by norm_num)

/-! ## Pogoste napake in povzetek -/

/-- Pogoste napake: odštevanje 10 % začetne amplitude da po desetih nihajih 0; ob izgubi 10 % trenutne ostane 0,9¹⁰ ≈ 0,35, torej približno tretjina.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#napaka-odstevanje
besedilo: »Tako odštevaš vedno $10\,\%$ *začetne* amplitude. V resnici se vsakič izgubi $10\,\%$ *trenutne*, zato množiš: $0{,}9^{10} \approx 0{,}35$. Po desetih nihajih ostane še približno tretjina amplitude.« -/
theorem napaka_odstevanje (x : ℕ → ℝ) (h : ∀ N, x (N + 1) = x N - 10 / 100 * x N) (h0 : 0 < x 0) :
    x 0 - 10 * (10 / 100 * x 0) = 0 ∧ x 10 = 0.9 ^ 10 * x 0 ∧ |0.9 ^ 10 - (0.35 : ℝ)| < 0.005 ∧ |x 10 / x 0 - 1 / 3| < 0.02 ∧
      0 < x 10 := by
  have g : ∀ N, x (N + 1) = 0.9 * x N := fun N => by rw [h]; ring
  have e : x 10 = 0.9 ^ 10 * x 0 := by rw [geom g 10, mul_comm]
  refine ⟨by ring, e, by rw [abs_lt]; norm_num, ?_, by rw [e]; positivity⟩
  rw [e, mul_div_assoc, div_self h0.ne', abs_lt]; norm_num
example := napaka_odstevanje (fun n => 1 * 0.9 ^ n) (fun N => by simp only [pow_succ]; ring) (by norm_num)
/-- Pogoste napake: energija c-kratne amplitude je c²-kratna, pri polovični ostane četrtina, ne polovica.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#napaka-energija
besedilo: »Energija je sorazmerna s kvadratom amplitude. Pri polovični amplitudi ostane le četrtina energije.« -/
theorem napaka_energija (k x₀ : ℝ) (hk : 0 < k) (hx : 0 < x₀) :
    (∀ c, En k (c * x₀) = c ^ 2 * En k x₀) ∧ En k (x₀ / 2) = En k x₀ / 4 ∧ En k (x₀ / 2) ≠ En k x₀ / 2 := by
  simp only [En_eq]
  have : 0 < k * x₀ ^ 2 := by positivity
  exact ⟨fun c => by ring, by ring, fun h => by nlinarith⟩
example := napaka_energija 1 1 (by norm_num) (by norm_num)
/-- Pogoste napake: desetkrat šibkejša sila v pravem ritmu (r = 1) zaniha telo bolj kot močnejša pri dvakratni lastni frekvenci (šibko dušenje).
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#napaka-moc-sile
besedilo: »Šibka sila v pravem ritmu lahko telo zaniha bolj kot velika v napačnem.« -/
theorem napaka_moc_sile (F k d : ℝ) (hF : 0 < F) (hk : 0 < k) (h0 : 0 < d) (h1 : d ≤ 1 / 5) :
    amp (10 * F / k) d 2 < amp (F / k) d 1 := by
  have hs : 0 < F / k := by positivity
  rw [mul_div_assoc]
  generalize F / k = s at *
  have : amp (10 * s) d 2 < 10 * s / 2.9 := amp_med (by positivity) (by norm_num) (by nlinarith [sq_nonneg (d * 2)])
  refine this.trans ?_
  rw [amp1 h0, div_lt_div_iff₀ (by norm_num) h0]; nlinarith
example := napaka_moc_sile 1 1 0.1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/
theorem q_meja {q : ℝ} (h0 : 1 / 2 ≤ q) (h1 : q < 1) : 1 < √(1 + (log q / (2 * π)) ^ 2) ∧ √(1 + (log q / (2 * π)) ^ 2) < 1.01 := by
  obtain ⟨a, b⟩ := pim
  obtain ⟨c, d⟩ := l2
  have l0 : log q < 0 := log_neg (by linarith) h1
  have l1 : -log 2 ≤ log q := by rw [← log_inv]; exact log_le_log (by norm_num) (by linarith)
  have hp := pi_pos
  have h : (log q / (2 * π)) ^ 2 < 0.0125 := by
    rw [div_pow, div_lt_iff₀ (by positivity)]; nlinarith
  have h2 : 0 < (log q / (2 * π)) ^ 2 := by have := l0.ne; positivity
  constructor
  · rw [Real.lt_sqrt (by norm_num)]; linarith
  · rw [Real.sqrt_lt' (by norm_num)]; norm_num at *; linarith
/-- Povzetek: pri uporu, sorazmernem s hitrostjo, se odmik po vsakem nihaju pomnoži s q < 1, nihajni čas T je daljši od
nedušenega T₀, vendar pri q ≥ 1/2 za manj kot 1 %.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#povzetek-duseno
besedilo: »**Dušeno nihanje**: amplituda zaradi trenja in upora pojema, nihajni čas ostane skoraj enak.« -/
theorem povzetek_duseno (m k b T T₀ q : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (hb0 : 0 < b) (hb : b ^ 2 < 4 * m * k)
    (h : Duseno m k b x v a) (h0 : x 0 ≠ 0 ∨ v 0 ≠ 0)
    (hT : IsLeast {T | 0 < T ∧ ∃ q, 0 < q ∧ ∀ t, x (t + T) = q * x t} T) (hq : ∀ t, x (t + T) = q * x t)
    (hT₀ : NihajniCas m k T₀) (hq2 : 1 / 2 ≤ q) : q < 1 ∧ T₀ < T ∧ T < 1.01 * T₀ := by
  obtain ⟨e, eq⟩ := dus_q hm hb h h0 hT hq
  obtain ⟨hT0, er⟩ := dus_razmerje hm hk hb h h0 hT hq hT₀
  have h1 : q < 1 := by
    rw [eq, exp_lt_one_iff]
    have := hT.1.1
    have : 0 < b / (2 * m) * T := by positivity
    linarith
  obtain ⟨c, d⟩ := q_meja hq2 h1
  rw [← er] at c d
  exact ⟨h1, by rwa [lt_div_iff₀ hT0, one_mul] at c, by rwa [div_lt_iff₀ hT0] at d⟩
/-- pomozno -/
theorem l125p : 0 < log 1.25 := by linarith [l125.1]
example := povzetek_duseno _ _ _ _ _ 0.8 _ _ _ one_pos (by have := pi_pos; positivity) (by linarith [l125p])
  (by have := pi_pos; nlinarith [mul_pos pi_pos pi_pos]) (dus_prica (log 1.25) (2 * π)) (Or.inl (by simp))
  (prica_per (by have := pi_pos; positivity)) prica_q ((nc one_pos (by have := pi_pos; positivity)).2 rfl) (by norm_num)
/-- Povzetek: v vsakem razpolovnem času (ne le v prvem) se amplituda razpolovi.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#povzetek-zakon
besedilo: »v vsakem razpolovnem času $t_{1/2}$ se amplituda razpolovi.« -/
theorem povzetek_zakon (A : ℝ → ℝ) (T : ℝ) (h : Dusenje A) (h1 : A T = A 0 / 2) (t : ℝ) : A (t + T) = A t / 2 := by
  obtain ⟨q, hq⟩ := h.faktor T
  have e := hq 0
  rw [zero_add, h1] at e
  have : q = 1 / 2 := mul_right_cancel₀ (h.poz 0).ne' (by rw [← e]; ring)
  rw [hq, this]; ring
example := povzetek_zakon _ 3 (dus_zgled 4 3 (by norm_num)) (dus_zgled2 4 3 (by norm_num)) 1
/-- Povzetek: energija ½ k x₀² je sorazmerna s kvadratom amplitude; pri uporu se vsota kinetične in prožnostne energije zmanjšuje z
močjo −b v².
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#povzetek-energija
besedilo: »Energija je sorazmerna s kvadratom amplitude« -/
theorem povzetek_energija (m k b : ℝ) (x v a : ℝ → ℝ) (h : Duseno m k b x v a) :
    (∀ c y, En k (c * y) = c ^ 2 * En k y) ∧
      ∀ t, HasDerivAt (fun t => 1 / 2 * m * v t ^ 2 + En k (x t)) (-(b * v t ^ 2)) t := by
  simp only [En_eq]
  exact ⟨fun c y => by ring, fun t => ((((h.hv t).pow 2).const_mul (1 / 2 * m)).add
    (((h.hx t).pow 2).const_mul (1 / 2 * k))).congr_deriv (by norm_num; linear_combination v t * h.N t)⟩
example := povzetek_energija _ _ _ _ _ _ prica_mocno
/-- Povzetek: pri dani frekvenci sile ω = 2πν je ustaljena amplituda med vsemi k (torej vsemi lastnimi frekvencami) največja natanko pri ν₀ = ν. Če pa
pri danem telesu spreminjamo ν, je amplituda pri ν₀ enaka največji na 0,6 % (šibko dušenje).
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#povzetek-resonanca
besedilo: »**Resonanca**: pri šibkem dušenju je amplituda največja, ko je $\nu = \nu_0$.« -/
theorem povzetek_resonanca (m k b F ν : ℝ) (hm : 0 < m) (hk : 0 < k) (hb : 0 < b) (hF : 0 < F) (hν : 0 < ν)
    (hd : b / √(k * m) ≤ 1 / 5) :
    (ν = nu k m ↔ ∀ k', 0 < k' → ust m k' b F (2 * π * ν) ≤ ust m k b F (2 * π * ν)) ∧
      ∀ ν', ust m k b F (2 * π * ν') ≤ 1.006 * ust m k b F (2 * π * nu k m) := by
  have hp := pi_pos
  have hw : 0 < 2 * π * ν := by positivity
  have hks : 0 < √(k * m) := Real.sqrt_pos.2 (by positivity)
  constructor
  · constructor
    · intro h k' hk'
      have e := k_iz_nu hm hk h
      unfold ust
      have h1 : im m k b (2 * π * ν) ≤ im m k' b (2 * π * ν) := by
        have : k - m * (2 * π * ν) ^ 2 = 0 := by linarith
        unfold im; rw [this]; nlinarith [sq_nonneg (k' - m * (2 * π * ν) ^ 2)]
      have := Real.sqrt_le_sqrt h1
      have : 0 < √(im m k b (2 * π * ν)) := Real.sqrt_pos.2 (im_poz hb hw)
      gcongr
    · intro h
      have hk' : 0 < m * (2 * π * ν) ^ 2 := by positivity
      have h1 := h _ hk'
      unfold ust at h1
      have p1 : 0 < √(im m k b (2 * π * ν)) := Real.sqrt_pos.2 (im_poz hb hw)
      have p2 : 0 < √(im m (m * (2 * π * ν) ^ 2) b (2 * π * ν)) := Real.sqrt_pos.2 (im_poz hb hw)
      rw [div_le_div_iff_of_pos_left hF p2 p1, Real.sqrt_le_sqrt_iff (im_poz hb hw).le] at h1
      unfold im at h1
      rw [sub_self] at h1
      have h2 : (k - m * (2 * π * ν) ^ 2) ^ 2 = 0 := le_antisymm (by linarith) (sq_nonneg _)
      have h3 : k = m * (2 * π * ν) ^ 2 := sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 h2)
      have := prica_nu hm hν
      rw [← h3] at this
      exact (lf hm hk).1 this
  · intro ν'
    have := (om_poz hk hm).ne'
    rw [ust_amp hm hk, ust_amp hm hk, ← om_nu, div_self this]
    exact skoraj_vrh (by positivity) (by positivity) hd _
example := (povzetek_resonanca 1 1 0.1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)).2 1
/-- Povzetek: vsiljeno nihanje telesa s šibkim dušenjem (b² < 4mk) se ustali pri frekvenci sile ν: razlika do nihanja z nihajnim časom 1/ν gre proti 0.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#povzetek-vsiljeno
besedilo: »**Vsiljeno nihanje**: zunanja sila stalno vzbuja telo, ki niha s frekvenco vzbujanja $\nu$.« -/
theorem povzetek_vsiljeno (m k b F ν : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hb : 0 < b) (h4 : b ^ 2 < 4 * m * k) (hF : 0 < F)
    (hν : 0 < ν) (h : Vsiljeno m k b F (2 * π * ν) x v a) :
    ∃ u : ℝ → ℝ, IsLeast {T | 0 < T ∧ ∀ t, u (t + T) = u t} (1 / ν) ∧ Tendsto (fun t => x t - u t) atTop (𝓝 0) := by
  have hk : 0 < k := by
    by_contra hk
    nlinarith [sq_nonneg b, mul_nonneg hm.le (not_lt.1 hk |> neg_nonneg.2)]
  obtain ⟨φ, h1, h2⟩ := vsiljeno m k b F ν x v a hm hk hb h4 hF hν h
  exact ⟨_, h2, h1⟩
example := povzetek_vsiljeno 1 1 1 1 1 _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (u_resitev (by norm_num) (by have := pi_pos; positivity))
/-- Povzetek: večji d da nižji vrh pri r = 1; vrh je širši: pri vsakem drugem r je amplituda glede na vrednost pri ν₀ večja, krivulja torej pada počasneje.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#povzetek-krivulja
besedilo: »močnejše dušenje pomeni nižji in širši vrh.« -/
theorem povzetek_krivulja (s d d' : ℝ) (hs : 0 < s) (h0 : 0 < d) (hd : d < d') : amp s d' 1 < amp s d 1 ∧
    ∀ r, 0 < r → r ≠ 1 → amp s d r / amp s d 1 < amp s d' r / amp s d' 1 := nizji hs h0 hd
example := (povzetek_krivulja 1 0.1 0.2 (by norm_num) (by norm_num) (by norm_num)).2 2 (by norm_num) (by norm_num)

/-! ## Bolj natančno -/

/-- Bolj natančno: pri uporu, sorazmernem s hitrostjo (m·a = −k·x − b·v, b² < 4mk), se ves potek po vsakem nihajnem času T ponovi, pomnožen z istim q
med 0 in 1; po N nihajih s qᴺ.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#stalno-razmerje
besedilo: »Stalno razmerje $q$ velja, kadar je zaviralna sila sorazmerna s hitrostjo.« -/
theorem stalno_razmerje (m k b : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hb0 : 0 < b) (hb : b ^ 2 < 4 * m * k)
    (h : Duseno m k b x v a) (h0 : x 0 ≠ 0 ∨ v 0 ≠ 0) :
    ∃ T q, IsLeast {T | 0 < T ∧ ∃ q, 0 < q ∧ ∀ t, x (t + T) = q * x t} T ∧
      0 < q ∧ q < 1 ∧ (∀ t, x (t + T) = q * x t) ∧ ∀ (N : ℕ) t, x (t + N * T) = q ^ N * x t := by
  obtain ⟨hT, hq⟩ := dus_perioda hm hb h h0
  have hw : 0 < 2 * π / wd m k b := hT.1.1
  refine ⟨2 * π / wd m k b, exp (-(b / (2 * m) * (2 * π / wd m k b))), hT, exp_pos _, ?_, hq, fun N t => ?_⟩
  · rw [exp_lt_one_iff, neg_lt_zero]; positivity
  · induction N with
    | zero => simp
    | succ n ih =>
      rw [show t + ((n + 1 : ℕ) : ℝ) * (2 * π / wd m k b) = t + n * (2 * π / wd m k b) + 2 * π / wd m k b by push_cast; ring,
        hq, ih, pow_succ]; ring
example := stalno_razmerje _ _ _ _ _ _ one_pos (by norm_num) (by norm_num) (dus_prica 1 1) (Or.inl (by simp))
/-- Bolj natančno: pri stalni sili trenja f je izguba prožnostne energije med zaporednima skrajnima legama f·(A n + A (n+1)) (delo
trenja na poti). Potem je vsaka amplituda za 2f/k manjša, po celem nihaju (dve skrajni legi) za 4f/k: enaka razlika; število skrajnih leg
M z neničelno amplitudo je omejeno s k A₀/(2f), nihanje se ustavi.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#suho-trenje
besedilo: »Pri suhem drsnem trenju se amplituda vsak nihaj zmanjša za enako **razliko**, zato vrhovi padajo po premici in nihanje se res ustavi po končnem številu nihajev.« -/
theorem suho_trenje (k f : ℝ) (A : ℕ → ℝ) (M : ℕ) (hk : 0 < k) (hf : 0 < f) (hA : ∀ n, n ≤ M → 0 < A n)
    (hE : ∀ n, n < M → En k (A n) - En k (A (n + 1)) = f * (A n + A (n + 1))) :
    (∀ N, 2 * N ≤ M → A (2 * N) = A 0 - N * (4 * f / k)) ∧ (M : ℝ) < k * A 0 / (2 * f) := by
  have key : ∀ n, n ≤ M → A n = A 0 - n * (2 * f / k) := by
    intro n
    induction n with
    | zero => intro _; simp
    | succ n ih =>
      intro hn
      have e := hE n hn
      have p := add_pos (hA n (by omega)) (hA (n + 1) hn)
      rw [En_eq, En_eq] at e
      have : (A n + A (n + 1)) * (k * (A n - A (n + 1)) - 2 * f) = 0 := by linear_combination 2 * e
      have := (mul_eq_zero.1 this).resolve_left p.ne'
      have h2 : A n - A (n + 1) = 2 * f / k := by rw [eq_div_iff hk.ne']; linarith
      have h3 := ih (by omega)
      push_cast; linarith
  refine ⟨fun N hN => by rw [key _ hN]; push_cast; ring, ?_⟩
  have := hA M le_rfl
  rw [key M le_rfl] at this
  rw [lt_div_iff₀ (by positivity)]
  have e : (M : ℝ) * (2 * f / k) * k = M * (2 * f) := by field_simp
  nlinarith
example := (suho_trenje 1 0.5 (fun n => 10 - n) 8 (by norm_num) (by norm_num)
  (fun n hn => by have : (n : ℝ) ≤ 8 := by exact_mod_cast hn
                  linarith) (fun n _ => by simp only [En_eq]; push_cast; ring)).1 2 (by norm_num)
/-- Bolj natančno: isti zakon z osnovo e; τ je čas, v katerem amplituda pade na 1/e začetne.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#zakon-z-e
besedilo: »$$x_0(t) = x_0(0) \cdot e^{-t/\tau}$$« -/
theorem zakon_z_e (A : ℝ → ℝ) (τ : ℝ) (h : Dusenje A) (hT : 0 < τ) (h2 : A τ = A 0 / exp 1) (t : ℝ) :
    A t = A 0 * exp (-t / τ) := kar h hT h2 t
example := zakon_z_e _ 1 (dus_e 4 (by norm_num)) (by norm_num) (by simp [exp_neg]; ring) 2
/-- Bolj natančno: 1/e ≈ 37 %, oba zapisa sta ista funkcija, razpolovni čas je τ ln 2 ≈ 0,69 τ.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#karakteristicni-cas
besedilo: »v njem amplituda pade na $\frac{1}{e} \approx 37\,\%$ začetne. To je isti zakon kot z razpolovnim časom, saj je $t_{1/2} = \tau \ln 2 \approx 0{,}69\,\tau$.« -/
theorem karakteristicni_cas (A : ℝ → ℝ) (T τ : ℝ) (h : Dusenje A) (hτ : 0 < τ) (hT : 0 < T) (h1 : A T = A 0 / 2)
    (h2 : A τ = A 0 / exp 1) :
    A τ = 1 / exp 1 * A 0 ∧ |1 / exp 1 - 0.37| < 0.005 ∧ (∀ t, A 0 * exp (-t / τ) = A 0 * (1 / 2) ^ (t / T)) ∧
      T = τ * log 2 ∧ |log 2 - 0.69| < 0.005 := by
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
  refine ⟨by rw [h2]; ring, ?_, fun t => by rw [← kar h hτ h2 t, razp h hT h1 t], e, by rw [abs_lt]; constructor <;> linarith⟩
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (exp_pos 1), div_lt_iff₀ (exp_pos 1)]
  constructor <;> norm_num <;> linarith
/-- pomozno -/
theorem dus_e_razp : (fun t => 4 * exp (-t / 1)) (log 2) = (fun t => 4 * exp (-t / 1)) 0 / 2 := by
  simp only [div_one, exp_neg, exp_log (show (0 : ℝ) < 2 by norm_num), exp_zero]; norm_num
example := karakteristicni_cas _ (log 2) 1 (dus_e 4 (by norm_num)) (by norm_num) (log_pos (by norm_num)) dus_e_razp
  (by simp [exp_neg]; ring)
/-- Bolj natančno: deska (q = 0,8 v 0,25 s): τ ≈ 1,1 s.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#karakteristicni-cas-deska
besedilo: »Pri deski je $\tau \approx 1{,}1\,\mathrm{s}$.« -/
theorem karakteristicni_cas_deska (A : ℝ → ℝ) (τ : ℝ) (h : Dusenje A) (hτ : 0 < τ) (h1 : A 0.25 = 0.8 * A 0)
    (h2 : A τ = A 0 / exp 1) : |τ - 1.1| < 0.05 := by
  have h0 := h.poz 0
  have e : exp (-0.25 / τ) = 0.8 := mul_left_cancel₀ h0.ne' (by rw [← kar h hτ h2, h1]; ring)
  have e1 : -0.25 / τ = -log 1.25 := by rw [← log_inv, show (1.25⁻¹ : ℝ) = 0.8 by norm_num, ← e, log_exp]
  rw [div_eq_iff hτ.ne'] at e1
  obtain ⟨a, b⟩ := l125
  rw [abs_lt]; constructor <;> by_contra hh <;> rw [not_lt] at hh <;> nlinarith
example := karakteristicni_cas_deska _ (1 / log 1.25 * 0.25) (dus_c 10 (log 0.8 / 0.25) (by norm_num))
  (by have := l125p; positivity) (fak_c 10 0.8 0.25 (by norm_num) (by norm_num)) (by
    have h := l125p.ne'
    simp only [zero_mul, exp_zero, show (0.8 : ℝ) = 1.25⁻¹ by norm_num, log_inv]
    rw [show 1 / log 1.25 * 0.25 * (-log 1.25 / 0.25) = -1 by field_simp, exp_neg]; ring)
/-- Bolj natančno: nihajni čas dušenega nihanja z q = 0,8 je daljši od nedušenega za 0,06 % (na stotinko odstotka).
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#podaljsan-nihajni-cas
besedilo: »Dušenje nihajni čas malenkost podaljša: pri deski s $q = 0{,}8$ le za približno $0{,}06\,\%$.« -/
theorem podaljsan_nihajni_cas (m k b T T₀ : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (hb : b ^ 2 < 4 * m * k)
    (h : Duseno m k b x v a) (h0 : x 0 ≠ 0 ∨ v 0 ≠ 0)
    (hT : IsLeast {T | 0 < T ∧ ∃ q, 0 < q ∧ ∀ t, x (t + T) = q * x t} T) (hq : ∀ t, x (t + T) = 0.8 * x t)
    (hT₀ : NihajniCas m k T₀) : T₀ < T ∧ |(T - T₀) / T₀ * 100 - 0.06| < 0.005 := by
  obtain ⟨hT0, er⟩ := dus_razmerje hm hk hb h h0 hT hq hT₀
  rw [show (0.8 : ℝ) = 1.25⁻¹ by norm_num, log_inv] at er
  obtain ⟨a, b⟩ := l125
  obtain ⟨c, d⟩ := pim
  have hp := pi_pos
  have u : (-log 1.25 / (2 * π)) ^ 2 < 0.00127 := by rw [div_pow, div_lt_iff₀ (by positivity)]; nlinarith
  have l : 0.00125 < (-log 1.25 / (2 * π)) ^ 2 := by rw [div_pow, lt_div_iff₀ (by positivity)]; nlinarith
  have r1 : T / T₀ < 1.00064 := by rw [er, Real.sqrt_lt' (by norm_num)]; norm_num at *; linarith
  have r2 : 1.0006 < T / T₀ := by rw [er, Real.lt_sqrt (by norm_num)]; norm_num at *; linarith
  refine ⟨?_, ?_⟩
  · rw [lt_div_iff₀ hT0] at r2; linarith
  · rw [sub_div, div_self hT0.ne', abs_lt]; constructor <;> linarith
example := podaljsan_nihajni_cas _ _ _ _ _ _ _ _ one_pos (by have := pi_pos; positivity)
  (by have := pi_pos; nlinarith [mul_pos pi_pos pi_pos]) (dus_prica (log 1.25) (2 * π)) (Or.inl (by simp))
  (prica_per (by have := pi_pos; positivity)) prica_q ((nc one_pos (by have := pi_pos; positivity)).2 rfl)
/-- Bolj natančno: vrh resonančne krivulje je pri r = √(1 − d²/2) < 1, torej pod lastno frekvenco, z močnejšim dušenjem niže; pri šibkem
(d ≤ 1/5) je premik manjši od 1,1 %.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#premik-vrha
besedilo: »Pri močnem dušenju se tudi vrh resonančne krivulje pomakne nekoliko pod $\nu_0$. Pri šibkem je razlika premajhna, da bi jo opazil.« -/
theorem premik_vrha (s d : ℝ) (hs : 0 < s) (h0 : 0 < d) (h1 : d ^ 2 < 2) :
    (∀ r, amp s d r ≤ amp s d (√(1 - d ^ 2 / 2))) ∧ √(1 - d ^ 2 / 2) < 1 ∧
      (∀ d', d < d' → d' ^ 2 < 2 → √(1 - d' ^ 2 / 2) < √(1 - d ^ 2 / 2)) ∧ (d ≤ 1 / 5 → 1 - √(1 - d ^ 2 / 2) < 0.011) := by
  refine ⟨vrh hs h0 h1, ?_, fun d' hd h2 => Real.sqrt_lt_sqrt (by linarith) (by gcongr), fun h => by linarith [(vrh_lega h0 h).1]⟩
  rw [Real.sqrt_lt' one_pos]; have : 0 < d ^ 2 := by positivity
  linarith
example := (premik_vrha 1 0.1 (by norm_num) (by norm_num) (by norm_num)).2.2.1 1 (by norm_num) (by norm_num)
example := (premik_vrha 1 0.1 (by norm_num) (by norm_num) (by norm_num)).2.2.2 (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1: krivulja z grafa police (s = 1, d = 1/9, ν₀ = 6): vrh je pri 6,0 Hz (na desetinko), višina pri 6 Hz je 9 mm.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#kviz-polica
besedilo: »Amplituda je največja v resonanci, ko je $\nu = \nu_0$. Vrh krivulje leži nad $6\,\mathrm{Hz}$.« -/
theorem kviz_polica : ∃ νm, |νm - 6| < 0.05 ∧ (∀ ν, amp 1 (1 / 9) (ν / 6) ≤ amp 1 (1 / 9) (νm / 6)) ∧ amp 1 (1 / 9) (6 / 6) = 9 ∧
    ∀ ν, amp 1 (1 / 9) (ν / 6) = 1 / √((1 - (ν / 6) ^ 2) ^ 2 + (ν / 54) ^ 2) := by
  have a : 0.9968 < √(1 - (1 / 9) ^ 2 / 2 : ℝ) := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have b := (vrh_lega (d := 1 / 9) (by norm_num) (by norm_num)).2
  refine ⟨6 * √(1 - (1 / 9) ^ 2 / 2), by rw [abs_lt]; constructor <;> linarith, fun ν => ?_, ?_, fun ν => ?_⟩
  · rw [mul_div_cancel_left₀ _ (by norm_num)]; exact vrh one_pos (by norm_num) (by norm_num) _
  · rw [div_self (by norm_num), amp1 (by norm_num)]; norm_num
  · unfold amp; congr 3; ring
/-- Kviz 2: 5 dobiš z odštevanjem 10 % začetne amplitude (1 − 5·0,1 = 0,5); po petih nihajih je v resnici še 0,9⁵ ≈ 0,59.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#kviz-odstevanje
besedilo: »Odšteval si vsakič 10 % začetne amplitude. Izguba je vsakič 10 % trenutne amplitude, zato množi z 0,9.« -/
theorem kviz_odstevanje (x : ℕ → ℝ) (h : ∀ N, x (N + 1) = x N - 10 / 100 * x N) (h0 : 0 < x 0) :
    x 0 - 5 * (10 / 100 * x 0) = x 0 / 2 ∧ (∀ N, x (N + 1) = 0.9 * x N) ∧ |x 5 / x 0 - 0.59| < 0.005 := by
  have e : ∀ N, x (N + 1) = 0.9 * x N := fun N => by rw [h]; ring
  refine ⟨by ring, e, ?_⟩
  rw [geom e 5, mul_div_cancel_left₀ _ h0.ne', abs_lt]; norm_num
example := kviz_odstevanje (fun n => 1 * 0.9 ^ n) (fun N => by simp only [pow_succ]; ring) (by norm_num)
/-- Kviz 2: po treh nihajih je energija 0,9⁶ ≈ 0,53 začetne, amplituda pa še 0,73.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#kviz-tri-nihaji
besedilo: »Po treh nihajih se na približno polovico zmanjša energija.« -/
theorem kviz_tri_nihaji (x : ℕ → ℝ) (k : ℝ) (hk : k ≠ 0) (h : ∀ N, x (N + 1) = 0.9 * x N) (h0 : x 0 ≠ 0) :
    |En k (x 3) / En k (x 0) - 1 / 2| < 0.05 ∧ 0.7 < x 3 / x 0 := by
  rw [raz_en k _ _ hk h0, geom h 3, mul_div_cancel_left₀ _ h0, abs_lt]; norm_num
example := kviz_tri_nihaji (fun n => 1 * 0.9 ^ n) 1 (by norm_num) (geom_prica 1 0.9) (by norm_num)
/-- Kviz 2: 0,9⁶ ≈ 0,53, 0,9⁷ ≈ 0,48; po največ šestih nihajih je amplituda nad polovico, po sedmih ali več pod njo.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#kviz-polovica
besedilo: »Množiš z $0{,}9$: $0{,}9^6 \approx 0{,}53$ in $0{,}9^7 \approx 0{,}48$. Polovica je vmes, zato sta sprejeti oceni $6$ in $7$.« -/
theorem kviz_polovica (x : ℕ → ℝ) (h : ∀ N, x (N + 1) = 0.9 * x N) (h0 : 0 < x 0) :
    |0.9 ^ 6 - (0.53 : ℝ)| < 0.005 ∧ |0.9 ^ 7 - (0.48 : ℝ)| < 0.005 ∧ ∀ N, x 0 / 2 < x N ↔ N ≤ 6 := by
  refine ⟨by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, fun N => ?_⟩
  rw [geom h N]
  constructor
  · intro hN
    by_contra hh
    have : (0.9 : ℝ) ^ N ≤ 0.9 ^ 7 := pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
    norm_num at this; nlinarith
  · intro hN
    have : (0.9 : ℝ) ^ 6 ≤ 0.9 ^ N := pow_le_pow_of_le_one (by norm_num) (by norm_num) hN
    norm_num at this; nlinarith
example := kviz_polovica (fun n => 1 * 0.9 ^ n) (geom_prica 1 0.9) (by norm_num)
/-- Kviz 3: izguba v enem nihaju z amplitudo X raste, z dovedeno energijo se izenači pri X = F/(b ω) in to je tudi ustaljena amplituda pri lastni frekvenci; pri dovolj
šibkem dušenju (vsak b pod neko mejo) ta amplituda preseže vsako vrednost.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#kviz-ravnovesje
besedilo: »Z večjo amplitudo rastejo izgube. Ko se izenačijo z dovedeno energijo, se amplituda ustali. Pri šibkem dušenju se to zgodi šele pri zelo velikem nihanju« -/
theorem kviz_ravnovesje (b F w : ℝ) (hb : 0 < b) (hF : 0 < F) (hw : 0 < w) :
    (∀ X Y, 0 < X → X < Y → (∫ t in (0 : ℝ)..(2 * π / w), b * (X * w * cos (w * t)) * (X * w * cos (w * t))) <
      ∫ t in (0 : ℝ)..(2 * π / w), b * (Y * w * cos (w * t)) * (Y * w * cos (w * t))) ∧
    (∀ X, 0 < X → ((∫ t in (0 : ℝ)..(2 * π / w), b * (X * w * cos (w * t)) * (X * w * cos (w * t))) =
      (∫ t in (0 : ℝ)..(2 * π / w), F * cos (w * t) * (X * w * cos (w * t))) ↔ X = F / (b * w))) ∧
    (∀ m, ust m (m * w ^ 2) b F w = F / (b * w)) ∧
    ∀ M, ∃ b₀, 0 < b₀ ∧ ∀ b', 0 < b' → b' < b₀ → M < F / (b' * w) := by
  have hp := pi_pos
  refine ⟨fun X Y hX hY => ?_, fun X hX => (energijska_bilanca 1 b F w X hb hw hX).2.1,
    fun m => (energijska_bilanca m b F w 1 hb hw one_pos).2.2, fun M => ?_⟩
  · rw [(bilanca b F w X hw).2, (bilanca b F w Y hw).2]; gcongr
  · refine ⟨F / (w * (|M| + 1)), by positivity, fun b' h0 h => ?_⟩
    rw [lt_div_iff₀ (by positivity)] at h ⊢
    nlinarith [le_abs_self M, mul_pos h0 hw]
example := (kviz_ravnovesje 1 1 1 (by norm_num) (by norm_num) (by norm_num)).1 1 2 (by norm_num) (by norm_num)
example := (kviz_ravnovesje 1 1 1 (by norm_num) (by norm_num) (by norm_num)).2.1 1 (by norm_num)
/-- pomozno -/
theorem sestina {k x : ℝ} (hk : 0 < k) (hx : 0 ≤ x) (h : En k x = 0.36 * En k 10) : x = 6 := by
  rw [En_eq, En_eq] at h
  have h1 : k * (x ^ 2 - 36) = 0 := by linear_combination 2 * h
  have h2 : x ^ 2 = 6 ^ 2 := by linarith [(mul_eq_zero.1 h1).resolve_left hk.ne']
  exact (pow_left_inj₀ hx (by norm_num) two_ne_zero).1 h2
/-- pomozno -/
theorem sestina_prica : En 1 6 = 0.36 * En 1 10 := by rw [En_eq, En_eq]; norm_num
/-- pomozno -/
theorem koren36 : √0.36 = (0.6 : ℝ) := by rw [show (0.36 : ℝ) = 0.6 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
/-- Kviz 4: 3,6 cm dobiš, če amplitudo množiš z deležem energije 0,36; delež amplitude je koren iz deleža energije.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#kviz-sorazmerje
besedilo: »Amplitudo si zmanjšal v enakem razmerju kot energijo. Energija je sorazmerna s kvadratom amplitude, zato delež energije koreni.« -/
theorem kviz_sorazmerje (k x : ℝ) (hk : 0 < k) (hx : 0 ≤ x) (h : En k x = 0.36 * En k 10) :
    (0.36 * 10 : ℝ) = 3.6 ∧ x ≠ 3.6 ∧ (∀ c y, En k (c * y) = c ^ 2 * En k y) ∧ x / 10 = √0.36 := by
  rw [sestina hk hx h, koren36]
  refine ⟨by norm_num, by norm_num, fun c y => by rw [En_eq, En_eq]; ring, by norm_num⟩
example := kviz_sorazmerje 1 6 (by norm_num) (by norm_num) sestina_prica
/-- Kviz 4: 1,3 cm dobiš s kvadriranjem deleža energije (0,36²·10 ≈ 1,3); prav je s korenom.
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#kviz-kvadriranje
besedilo: »Delež energije si kvadriral. Pot je obratna: iz deleža energije do deleža amplitude prideš s korenom.« -/
theorem kviz_kvadriranje (k x : ℝ) (hk : 0 < k) (hx : 0 ≤ x) (h : En k x = 0.36 * En k 10) :
    |0.36 ^ 2 * 10 - (1.3 : ℝ)| < 0.05 ∧ x ≠ 0.36 ^ 2 * 10 ∧ x / 10 = √(En k x / En k 10) := by
  have h10 : En k 10 ≠ 0 := by rw [En_eq]; positivity
  rw [h, mul_div_cancel_right₀ _ h10, sestina hk hx h, koren36, abs_lt]; norm_num
example := kviz_kvadriranje 1 6 (by norm_num) (by norm_num) sestina_prica
/-- Kviz 4: razmerje amplitud je √0,36 = 0,6, zato 6 cm (v cm).
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#kviz-amplituda
besedilo: »$\dfrac{x_5}{x_0} = \sqrt{0{,}36} = 0{,}6$, zato je $x_5 = 0{,}6 \cdot 10\,\mathrm{cm} = 6\,\mathrm{cm}$.« -/
theorem kviz_amplituda (k x₅ : ℝ) (hk : 0 < k) (hx : 0 ≤ x₅) :
    En k x₅ = 0.36 * En k 10 ↔ x₅ / 10 = √0.36 ∧ √0.36 = (0.6 : ℝ) ∧ x₅ = 0.6 * 10 ∧ x₅ = 6 := by
  constructor
  · intro h; rw [sestina hk hx h, koren36]; norm_num
  · rintro ⟨-, -, -, rfl⟩; rw [En_eq, En_eq]; norm_num; ring
example := kviz_amplituda 1 6 (by norm_num) (by norm_num)
/-- Kviz 5: nad resonanco (r = ν/ν₀ ≥ 1) amplituda z rastočo ν pada; pri ν ≥ 1,5 ν₀ je več kot 6-krat manjša kot pri ν₀ (šibko dušenje).
trditev: FIZ-SS-3/duseno-in-vsiljeno-nihanje#kviz-sipa
besedilo: »Resonanca je pri $\nu = \nu_0$. Ko motor pospeši, se $\nu$ oddalji od $\nu_0$ in amplituda šipe močno upade.« -/
theorem kviz_sipa (s d ν₀ : ℝ) (hs : 0 < s) (h0 : 0 < d) (h1 : d ≤ 1 / 5) (hν : 0 < ν₀) :
    (∀ ν ν', ν₀ ≤ ν → ν < ν' → amp s d (ν' / ν₀) < amp s d (ν / ν₀)) ∧
      ∀ ν, 1.5 * ν₀ ≤ ν → 6 * amp s d (ν / ν₀) < amp s d (ν₀ / ν₀) := by
  constructor
  · intro ν ν' h2 h3
    have a : 1 ≤ ν / ν₀ := by rwa [le_div_iff₀ hν, one_mul]
    have b : ν / ν₀ < ν' / ν₀ := by gcongr
    generalize ν / ν₀ = r at *
    generalize ν' / ν₀ = r' at *
    have hr : 0 < r := by linarith
    have c : r ^ 2 < r' ^ 2 := by gcongr
    have c1 : 1 ≤ r ^ 2 := by nlinarith
    have : (1 - r ^ 2) ^ 2 + (d * r) ^ 2 < (1 - r' ^ 2) ^ 2 + (d * r') ^ 2 := by
      have x1 : (d * r) ^ 2 < (d * r') ^ 2 := by gcongr
      nlinarith
    have p : 0 < (1 - r ^ 2) ^ 2 + (d * r) ^ 2 := by positivity
    have := Real.sqrt_lt_sqrt p.le this
    have := Real.sqrt_pos.2 p
    unfold amp; gcongr
  · intro ν h2
    have a : 1.5 ≤ ν / ν₀ := by rwa [le_div_iff₀ hν]
    rw [div_self hν.ne', amp1 h0]
    generalize ν / ν₀ = r at *
    have c1 : 2.25 ≤ r ^ 2 := by nlinarith
    have : amp s d r < s / 1.249 := amp_med hs (by norm_num) (by nlinarith [sq_nonneg (d * r)])
    have h3 : 5 * s ≤ s / d := by rw [le_div_iff₀ h0]; nlinarith
    have h4 : 6 * (s / 1.249) < 5 * s := by rw [mul_div_assoc', div_lt_iff₀ (by norm_num)]; linarith
    linarith
example := (kviz_sipa 1 0.1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 1 2 (by norm_num) (by norm_num)
example := (kviz_sipa 1 0.1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 2 (by norm_num)

end Evklid.Lekcije.FIZ_SS_3.DusenoInVsiljenoNihanje
