/-
vir: content/lessons/UNI-ULFKKT-FIZ/harmonicno-nihanje.md
sha256: 99ac876ae235d933396ea52d500f3306a81582353fbd57810c1edd108ea2d384
Model: količine so realna števila v osnovnih enotah SI (kg, N/m, m, s, J, rad); cm je faktor `cm`, stopinje `st x` = x·π/180.
Gibanja so rešitve 2. Newtonovega zakona: nedušeno m·a = −k·x (`VzmetnoNihanje`), dušeno m·a = −k·x − b·v (`Duseno`, upor
sorazmeren s hitrostjo), oziroma po deljenju z m: a + 2βv + ω₀²x = 0 (`DusEn`), vsiljeno še s silo F·cos(ω t) (`Vsiljeno`); v je
odvod x, a odvod v. `om k m` = √(k/m). Nihajni čas (`NihCas x T`) je najmanjša pozitivna perioda gibanja, največja vrednost
(`Najv f M`) je največji element množice |f(t)|; oba sta torej lastnosti gibanja, obrazci zanju so izpeljani. `Izpust m k A …` je
nihanje, spuščeno iz mirovanja v legi x(0) = A. Matematično nihalo: 2. Newtonov zakon v ravnini s silo vrvice vzdolž vrvice; pri
majhnih odklonih je sin φ zamenjan s φ (predpostavka modela, m·a = −(mg/l)·x vzdolž loka). »Najhitreje« pri kritičnem dušenju
pomeni: vsako kritično gibanje pojema hitreje od e^(−p·t), kjer je p = `poj` hitrost pojemanja najpočasnejših gibanj pri drugem dušenju, »brez nihanja« največ en prehod skozi ravnovesno lego. Zaokrožene
vrednosti so dokazane z mejami, ki ustrezajo zapisanim mestom. Atomske mase H, D, Cl (1,008, 2,014, 35,45 u) so tabelirani podatki.
Ni v Leanu: da posebna nadkritična gibanja (samo člen e^(−q·t), q = β + √(β² − ω₀²)) pojemajo hitreje kot kritična; da zakoni sile veljajo za resnične vzmeti in upor, da je sin φ ≈ φ dober približek (dokazana je napaka pri 10°) in da
nihajni čas matematičnega nihala z amplitudo narašča (eliptični integral, vrsta 1 + φ₀²/16 + …, popravek pri 20°), periodičnost pri
velikih odklonih, umerjanje mikroskopa AFM (ekviparticijski izrek), kvarčna mikrotehtnica, izolacija tresljajev, definicije pojmov
same, besedila nalog, zgodbe, risba in simulacije.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_FIZ.HarmonicnoNihanje

open Real Filter Topology

set_option linter.unusedSimpArgs false

/-! ## Osnove -/

/-- Centimeter v metrih. -/
noncomputable def cm : ℝ := 0.01
/-- Kot x stopinj v radianih. -/
noncomputable def st (x : ℝ) : ℝ := x * π / 180
/-- Krožna frekvenca uteži na vzmeti. -/
noncomputable def om (k m : ℝ) : ℝ := √(k / m)
/-- T je nihajni čas gibanja x: najmanjša pozitivna perioda. -/
def NihCas (x : ℝ → ℝ) (T : ℝ) : Prop := IsLeast {T | 0 < T ∧ ∀ t, x (t + T) = x t} T
/-- M je največja velikost, ki jo količina f med gibanjem doseže. -/
def Najv (f : ℝ → ℝ) (M : ℝ) : Prop := IsGreatest (Set.range fun t => |f t|) M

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
def NihajniCas (m k T : ℝ) : Prop := ∀ x v a : ℝ → ℝ, VzmetnoNihanje m k x v a → (x 0 ≠ 0 ∨ v 0 ≠ 0) →
  IsLeast {T | 0 < T ∧ ∀ t, x (t + T) = x t} T
/-- Enačba dušenega nihanja po deljenju z maso. -/
structure DusEn (β w₀ : ℝ) (x v a : ℝ → ℝ) : Prop where
  hx : ∀ t, HasDerivAt x (v t) t
  hv : ∀ t, HasDerivAt v (a t) t
  en : ∀ t, a t + 2 * β * v t + w₀ ^ 2 * x t = 0
/-- Nihanje, spuščeno iz mirovanja v legi A > 0, z nihajnim časom T, največjo hitrostjo V in največjim pospeškom B. -/
structure Izpust (m k A : ℝ) (x v a : ℝ → ℝ) (T V B : ℝ) : Prop where
  niha : VzmetnoNihanje m k x v a
  x0 : x 0 = A
  v0 : v 0 = 0
  hT : NihCas x T
  hV : Najv v V
  hB : Najv a B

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

/-- pomozno -/
theorem pim : 3.141592 < π ∧ π < 3.141593 := ⟨pi_gt_d6, pi_lt_d6⟩
/-- pomozno -/
theorem l2 : 0.6931471 < log 2 ∧ log 2 < 0.6931472 := by
  constructor <;> linarith [log_two_gt_d9, log_two_lt_d9]
/-- pomozno -/
theorem koren_je {a b : ℝ} (hb : 0 ≤ b) (h : b ^ 2 = a) : √a = b := by rw [← h, Real.sqrt_sq hb]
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
theorem odvod_exp (c t : ℝ) : HasDerivAt (fun t => exp (c * t)) (c * exp (c * t)) t :=
  (((hasDerivAt_id' t).const_mul c).exp).congr_deriv (by ring)
/-- pomozno -/
theorem prvi_red {u : ℝ → ℝ} {c : ℝ} (h : ∀ t, HasDerivAt u (-c * u t) t) (t : ℝ) : u t = u 0 * exp (-c * t) := by
  have := konst (fun t => exp (c * t) * u t) (fun t => ((odvod_exp c t).mul (h t)).congr_deriv (by ring)) t 0
  simp only [mul_zero, exp_zero, one_mul] at this
  rw [← this, mul_comm, ← mul_assoc, ← exp_add]; simp
/-- pomozno -/
theorem exp_nic {c : ℝ} (hc : 0 < c) : Tendsto (fun t => exp (-(c * t))) atTop (𝓝 0) :=
  tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_id.const_mul_atTop hc)

/-- pomozno -/
theorem ddva (x : ℝ) : √(x ^ 2) = |x| := Real.sqrt_sq_eq_abs x
/-- Zveza med nihajnim časom in krožno frekvenco.
pomozno -/
theorem om_T (k m : ℝ) : 2 * π / om k m = 2 * π * √(m / k) := by
  rw [om, ← inv_div m k, Real.sqrt_inv, div_inv_eq_mul]
/-- pomozno -/
theorem om_deli {k m : ℝ} (hk : 0 < k) (hm : 0 < m) : m * om k m ^ 2 = k := by rw [om_sq hk hm]; field_simp
/-- Polarni zapis točke (p, q).
pomozno -/
theorem polarno (p q : ℝ) : ∃ δ, √(p ^ 2 + q ^ 2) * cos δ = p ∧ √(p ^ 2 + q ^ 2) * sin δ = q := by
  have e : ‖(⟨p, q⟩ : ℂ)‖ = √(p ^ 2 + q ^ 2) := by
    rw [← Real.sqrt_sq (norm_nonneg _), Complex.sq_norm, Complex.normSq_mk]; congr 1; ring
  exact ⟨Complex.arg ⟨p, q⟩, by rw [← e]; exact Complex.norm_mul_cos_arg _, by rw [← e]; exact Complex.norm_mul_sin_arg _⟩
/-- Potek nihanja z amplitudo in faznim zamikom iz začetnih vrednosti.
pomozno -/
theorem potek {m k : ℝ} {x v a : ℝ → ℝ} (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a) {A δ : ℝ}
    (h1 : A * cos δ = x 0) (h2 : A * sin δ = -(v 0 / om k m)) (t : ℝ) :
    x t = A * cos (om k m * t + δ) ∧ v t = -om k m * A * sin (om k m * t + δ) ∧
      a t = -om k m ^ 2 * A * cos (om k m * t + δ) := by
  have hw := (om_poz hk hm).ne'
  have ex : x t = A * cos (om k m * t + δ) := by
    rw [(resitev hm hk h t).1, cos_add]; linear_combination -cos (om k m * t) * h1 + sin (om k m * t) * h2
  refine ⟨ex, ?_, by rw [pospesek hm hk h, ex]; ring⟩
  have h2' : om k m * (A * sin δ) = -v 0 := by rw [h2]; field_simp
  rw [(resitev hm hk h t).2, sin_add]
  linear_combination om k m * sin (om k m * t) * h1 + cos (om k m * t) * h2'
/-- pomozno -/
theorem amp_poz {p q : ℝ} (h : p ≠ 0 ∨ q ≠ 0) : 0 < √(p ^ 2 + q ^ 2) := by
  refine Real.sqrt_pos.2 ?_
  rcases h with h | h <;> positivity
/-- Največje vrednosti pri znani amplitudi.
pomozno -/
theorem najvecje {A w δ : ℝ} {x v a : ℝ → ℝ} (hA : 0 ≤ A) (hw : 0 < w) (hx : ∀ t, x t = A * cos (w * t + δ))
    (hv : ∀ t, v t = -w * A * sin (w * t + δ)) (ha : ∀ t, a t = -w ^ 2 * A * cos (w * t + δ)) :
    Najv x A ∧ Najv v (w * A) ∧ Najv a (w ^ 2 * A) := by
  have e1 : w * (-δ / w) + δ = 0 := by field_simp; ring
  have e2 : w * ((π / 2 - δ) / w) + δ = π / 2 := by field_simp; ring
  refine ⟨⟨⟨-δ / w, ?_⟩, ?_⟩, ⟨⟨(π / 2 - δ) / w, ?_⟩, ?_⟩, ⟨⟨-δ / w, ?_⟩, ?_⟩⟩
  · simp only [hx, e1, cos_zero, mul_one, abs_of_nonneg hA]
  · rintro _ ⟨t, rfl⟩
    simp only [hx, abs_mul, abs_of_nonneg hA]
    exact mul_le_of_le_one_right hA (abs_cos_le_one _)
  · simp only [hv, e2, sin_pi_div_two, mul_one, abs_mul, abs_neg, abs_of_nonneg hA, abs_of_pos hw]
  · rintro _ ⟨t, rfl⟩
    simp only [hv, abs_mul, abs_neg, abs_of_nonneg hA, abs_of_pos hw]
    exact mul_le_of_le_one_right (by positivity) (abs_sin_le_one _)
  · simp only [ha, e1, cos_zero, mul_one, abs_mul, abs_neg, abs_of_nonneg hA, abs_of_pos (pow_pos hw 2)]
  · rintro _ ⟨t, rfl⟩
    simp only [ha, abs_mul, abs_neg, abs_of_nonneg hA, abs_of_pos (pow_pos hw 2)]
    exact mul_le_of_le_one_right (by positivity) (abs_cos_le_one _)
/-- Amplituda, največja hitrost in največji pospešek iz začetnih vrednosti.
pomozno -/
theorem osnovno {m k : ℝ} {x v a : ℝ → ℝ} (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a) :
    Najv x (√(x 0 ^ 2 + (v 0 / om k m) ^ 2)) ∧ Najv v (om k m * √(x 0 ^ 2 + (v 0 / om k m) ^ 2)) ∧
      Najv a (om k m ^ 2 * √(x 0 ^ 2 + (v 0 / om k m) ^ 2)) := by
  obtain ⟨δ, h1, h2⟩ := polarno (x 0) (-(v 0 / om k m))
  rw [neg_sq] at h1 h2
  exact najvecje (Real.sqrt_nonneg _) (om_poz hk hm) (fun t => (potek hm hk h h1 h2 t).1)
    (fun t => (potek hm hk h h1 h2 t).2.1) (fun t => (potek hm hk h h1 h2 t).2.2)
/-- Amplituda je nič le pri mirovanju.
pomozno -/
theorem ni_mir {m k A : ℝ} {x v a : ℝ → ℝ} (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a) (hA : Najv x A)
    (h0 : 0 < A) : x 0 ≠ 0 ∨ v 0 ≠ 0 := by
  by_contra hh; push Not at hh
  have := hA.unique (osnovno hm hk h).1
  rw [hh.1, hh.2] at this; simp at this; linarith
/-- Vse lastnosti nihanja z amplitudo A > 0.
pomozno -/
theorem vse {m k A : ℝ} {x v a : ℝ → ℝ} (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a) (hA : Najv x A)
    (h0 : 0 < A) : NihCas x (2 * π / om k m) ∧ Najv v (om k m * A) ∧ Najv a (om k m ^ 2 * A) ∧
      A = √(x 0 ^ 2 + (v 0 / om k m) ^ 2) := by
  have e := hA.unique (osnovno hm hk h).1
  exact ⟨perioda hm hk h (ni_mir hm hk h hA h0), by rw [e]; exact (osnovno hm hk h).2.1,
    by rw [e]; exact (osnovno hm hk h).2.2, e⟩
/-- pomozno -/
theorem izpust {m k A T V B : ℝ} {x v a : ℝ → ℝ} (hm : 0 < m) (hk : 0 < k) (hA : 0 < A) (h : Izpust m k A x v a T V B) :
    T = 2 * π / om k m ∧ V = om k m * A ∧ B = om k m ^ 2 * A ∧ Najv x A := by
  have hx : Najv x A := by
    have := (osnovno hm hk h.niha).1
    rwa [h.x0, h.v0, zero_div, zero_pow two_ne_zero, add_zero, Real.sqrt_sq hA.le] at this
  obtain ⟨h1, h2, h3, -⟩ := vse hm hk h.niha hx hA
  exact ⟨h.hT.unique h1, h.hV.unique h2, h.hB.unique h3, hx⟩
/-- Odmik pri izpustu iz mirovanja v legi A. -/
noncomputable def px (m k A t : ℝ) : ℝ := A * cos (om k m * t)
/-- Hitrost pri izpustu iz mirovanja v legi A. -/
noncomputable def pv (m k A t : ℝ) : ℝ := A * (-om k m * sin (om k m * t))
/-- Pospešek pri izpustu iz mirovanja v legi A. -/
noncomputable def pa (m k A t : ℝ) : ℝ := A * (-om k m ^ 2 * cos (om k m * t))
/-- pomozno -/
theorem prica (m k A : ℝ) (hm : 0 < m) (hk : 0 < k) (hA : 0 < A) :
    Izpust m k A (px m k A) (pv m k A) (pa m k A) (2 * π / om k m) (om k m * A) (om k m ^ 2 * A) := by
  have hn : VzmetnoNihanje m k (px m k A) (pv m k A) (pa m k A) :=
    ⟨fun t => ((niha m k hm hk).hx t).const_mul A, fun t => ((niha m k hm hk).hv t).const_mul A,
      fun t => by simp only [px, pa]; linear_combination A * (niha m k hm hk).N t⟩
  have hx : Najv (px m k A) A := by
    have := (osnovno hm hk hn).1
    simpa [px, pv, Real.sqrt_sq hA.le] using this
  obtain ⟨h1, h2, h3, -⟩ := vse hm hk hn hx hA
  exact ⟨hn, by simp [px], by simp [pv], h1, h2, h3⟩
/-- Energija nihanja m v²/2 + k x²/2 se ohranja.
pomozno -/
theorem energija {m k : ℝ} {x v a : ℝ → ℝ} (h : VzmetnoNihanje m k x v a) (t s : ℝ) :
    1 / 2 * m * v t ^ 2 + 1 / 2 * k * x t ^ 2 = 1 / 2 * m * v s ^ 2 + 1 / 2 * k * x s ^ 2 := by
  refine konst (fun t => 1 / 2 * m * v t ^ 2 + 1 / 2 * k * x t ^ 2) (fun t => ?_) t s
  refine ((((h.hv t).pow 2).const_mul (1 / 2 * m)).add (((h.hx t).pow 2).const_mul (1 / 2 * k))).congr_deriv ?_
  push_cast; linear_combination v t * h.N t
/-- Energija pri amplitudi A je k A²/2.
pomozno -/
theorem energija_A {m k A : ℝ} {x v a : ℝ → ℝ} (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a) (hA : Najv x A)
    (t : ℝ) : 1 / 2 * m * v t ^ 2 + 1 / 2 * k * x t ^ 2 = 1 / 2 * k * A ^ 2 := by
  have e := hA.unique (osnovno hm hk h).1
  have hw := (om_poz hk hm).ne'
  rw [energija h t 0, e, Real.sq_sqrt (by positivity), div_pow, om_sq hk hm]; field_simp; ring

/-! Dušeno nihanje: rešitve v vseh treh primerih -/

/-- pomozno -/
theorem dus_en {m k b : ℝ} {x v a : ℝ → ℝ} (hm : 0 < m) (hk : 0 < k) (h : Duseno m k b x v a) :
    DusEn (b / (2 * m)) (om k m) x v a := by
  refine ⟨h.hx, h.hv, fun t => ?_⟩
  have := h.N t
  rw [om_sq hk hm]; field_simp; linarith
/-- pomozno -/
theorem y_vzmet {β w₀ : ℝ} {x v a : ℝ → ℝ} (h : DusEn β w₀ x v a) :
    VzmetnoNihanje 1 (w₀ ^ 2 - β ^ 2) (fun t => exp (β * t) * x t) (fun t => exp (β * t) * (v t + β * x t))
      (fun t => exp (β * t) * (a t + 2 * β * v t + β ^ 2 * x t)) where
  hx t := ((odvod_exp _ t).mul (h.hx t)).congr_deriv (by ring)
  hv t := ((odvod_exp _ t).mul ((h.hv t).add ((h.hx t).const_mul _))).congr_deriv
    (by simp only [Pi.add_apply]; ring)
  N t := by linear_combination exp (β * t) * h.en t
/-- pomozno -/
theorem krat_exp (β t y : ℝ) : exp (-(β * t)) * (exp (β * t) * y) = y := by rw [← mul_assoc, ← exp_add]; simp
/-- Šibko dušenje.
pomozno -/
theorem sibko {β w₀ : ℝ} {x v a : ℝ → ℝ} (hw : β ^ 2 < w₀ ^ 2) (h : DusEn β w₀ x v a) (t : ℝ) :
    x t = exp (-(β * t)) * (x 0 * cos (√(w₀ ^ 2 - β ^ 2) * t) +
      (v 0 + β * x 0) / √(w₀ ^ 2 - β ^ 2) * sin (√(w₀ ^ 2 - β ^ 2) * t)) := by
  have e := (resitev one_pos (sub_pos.2 hw) (y_vzmet h) t).1
  simp only [mul_zero, exp_zero, one_mul, om, div_one] at e
  rw [← e, krat_exp]
/-- Kritično dušenje.
pomozno -/
theorem kriticno {β : ℝ} {x v a : ℝ → ℝ} (h : DusEn β β x v a) (t : ℝ) :
    x t = (x 0 + (v 0 + β * x 0) * t) * exp (-(β * t)) := by
  have y := y_vzmet h
  have ha : ∀ t, exp (β * t) * (a t + 2 * β * v t + β ^ 2 * x t) = 0 := fun t => by
    have := y.N t; linear_combination this
  have h1 : ∀ t, exp (β * t) * (v t + β * x t) = v 0 + β * x 0 := fun t => by
    have := konst _ (fun t => (y.hv t).congr_deriv (ha t)) t 0; simpa using this
  have h2 := konst (fun t => exp (β * t) * x t - (v 0 + β * x 0) * t)
    (fun t => ((y.hx t).sub ((hasDerivAt_id' t).const_mul _)).congr_deriv (by rw [h1]; ring)) t 0
  simp only [mul_zero, exp_zero, one_mul, sub_zero] at h2
  have := krat_exp β t (x t)
  rw [← this, show exp (β * t) * x t = x 0 + (v 0 + β * x 0) * t by linarith]; ring
/-- Nadkritično dušenje, p < q sta nasprotni vrednosti korenov.
pomozno -/
theorem nadkriticno {β w₀ p q : ℝ} {x v a : ℝ → ℝ} (hpq : p < q) (h1 : p + q = 2 * β) (h2 : p * q = w₀ ^ 2)
    (h : DusEn β w₀ x v a) (t : ℝ) :
    x t = (v 0 + q * x 0) / (q - p) * exp (-(p * t)) - (v 0 + p * x 0) / (q - p) * exp (-(q * t)) := by
  have ha : ∀ t, a t = -(p * q) * x t - (p + q) * v t := fun t => by rw [h1, h2]; linear_combination h.en t
  have u1 := prvi_red (u := fun t => v t + q * x t) (c := p)
    (fun t => ((h.hv t).add ((h.hx t).const_mul q)).congr_deriv (by rw [ha]; ring)) t
  have u2 := prvi_red (u := fun t => v t + p * x t) (c := q)
    (fun t => ((h.hv t).add ((h.hx t).const_mul p)).congr_deriv (by rw [ha]; ring)) t
  simp only [neg_mul] at u1 u2
  have hd : q - p ≠ 0 := by linarith
  field_simp; linear_combination u1 - u2
/-- Korena pri nadkritičnem dušenju.
pomozno -/
theorem korena {β w₀ : ℝ} (h0 : 0 < w₀) (h : w₀ < β) : 0 < β - √(β ^ 2 - w₀ ^ 2) ∧ β - √(β ^ 2 - w₀ ^ 2) < w₀ ∧
    β - √(β ^ 2 - w₀ ^ 2) < β + √(β ^ 2 - w₀ ^ 2) ∧ β - √(β ^ 2 - w₀ ^ 2) + (β + √(β ^ 2 - w₀ ^ 2)) = 2 * β ∧
    (β - √(β ^ 2 - w₀ ^ 2)) * (β + √(β ^ 2 - w₀ ^ 2)) = w₀ ^ 2 := by
  have hs : 0 < √(β ^ 2 - w₀ ^ 2) := Real.sqrt_pos.2 (by nlinarith)
  have hs2 : √(β ^ 2 - w₀ ^ 2) ^ 2 = β ^ 2 - w₀ ^ 2 := Real.sq_sqrt (by nlinarith)
  generalize √(β ^ 2 - w₀ ^ 2) = s at *
  refine ⟨?_, ?_, by linarith, by ring, by linear_combination -hs2⟩
  · have := lt_of_pow_lt_pow_left₀ 2 (by linarith : 0 ≤ β) (by nlinarith : s ^ 2 < β ^ 2); linarith
  · have := lt_of_pow_lt_pow_left₀ 2 hs.le (by nlinarith : (β - w₀) ^ 2 < s ^ 2); linarith
/-- pomozno -/
theorem t_exp_nic {β : ℝ} (hβ : 0 < β) : Tendsto (fun t => t * exp (-(β * t))) atTop (𝓝 0) := by
  have h := (Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero 1).comp (tendsto_id.const_mul_atTop hβ)
  have := h.const_mul β⁻¹
  rw [mul_zero] at this
  refine this.congr fun t => ?_
  simp only [Function.comp, id, pow_one]; field_simp
/-- Vsako dušeno nihanje zamre.
pomozno -/
theorem v_nic {β w₀ : ℝ} {x v a : ℝ → ℝ} (hβ : 0 < β) (hw : 0 < w₀) (h : DusEn β w₀ x v a) : Tendsto x atTop (𝓝 0) := by
  rcases lt_trichotomy β w₀ with hh | rfl | hh
  · have e := sibko (by gcongr) h
    generalize √(w₀ ^ 2 - β ^ 2) = w at *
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
  · rw [show x = _ from funext (kriticno h)]
    have := ((exp_nic hβ).const_mul (x 0)).add ((t_exp_nic hβ).const_mul (v 0 + β * x 0))
    simp only [mul_zero, add_zero] at this
    exact this.congr fun t => by ring
  · obtain ⟨h1, h2, h3, h4, h5⟩ := korena hw hh
    rw [show x = _ from funext (nadkriticno h3 h4 h5 h)]
    simpa using ((exp_nic h1).const_mul _).sub ((exp_nic (h1.trans h3)).const_mul _)
/-- Pri kritičnem dušenju gre telo, ki ni v mirovanju, skozi ravnovesno lego največ enkrat.
pomozno -/
theorem krit_nicla {β : ℝ} {x v a : ℝ → ℝ} (h : DusEn β β x v a) (h0 : x 0 ≠ 0 ∨ v 0 ≠ 0) {s t : ℝ} (hs : x s = 0)
    (ht : x t = 0) : s = t := by
  rw [kriticno h] at hs ht
  have hs := (mul_eq_zero.1 hs).resolve_right (exp_pos _).ne'
  have ht := (mul_eq_zero.1 ht).resolve_right (exp_pos _).ne'
  by_contra hne
  have hB : v 0 + β * x 0 = 0 := by
    have : (v 0 + β * x 0) * (s - t) = 0 := by linear_combination hs - ht
    exact (mul_eq_zero.1 this).resolve_right (sub_ne_zero.2 hne)
  rw [hB] at hs
  have hx : x 0 = 0 := by linarith
  rw [hx] at hB
  exact h0.elim (fun h => h hx) (fun h => h (by linarith))
/-- Enako pri nadkritičnem dušenju.
pomozno -/
theorem nad_nicla {β w₀ p q : ℝ} {x v a : ℝ → ℝ} (hpq : p < q) (h1 : p + q = 2 * β) (h2 : p * q = w₀ ^ 2)
    (h : DusEn β w₀ x v a) (h0 : x 0 ≠ 0 ∨ v 0 ≠ 0) {s t : ℝ} (hs : x s = 0) (ht : x t = 0) : s = t := by
  have hd : 0 < q - p := by linarith
  have key : ∀ t, x t = 0 → (v 0 + q * x 0) = (v 0 + p * x 0) * exp (-((q - p) * t)) := fun t ht => by
    rw [nadkriticno hpq h1 h2 h] at ht
    have e : exp (-(q * t)) = exp (-(p * t)) * exp (-((q - p) * t)) := by rw [← exp_add]; ring_nf
    rw [e] at ht
    have hp := exp_pos (-(p * t))
    have hx : exp (-(p * t)) * ((v 0 + q * x 0) - (v 0 + p * x 0) * exp (-((q - p) * t))) = 0 := by
      have e2 : exp (-(p * t)) * ((v 0 + q * x 0) - (v 0 + p * x 0) * exp (-((q - p) * t))) = ((v 0 + q * x 0) / (q - p) * exp (-(p * t)) -
          (v 0 + p * x 0) / (q - p) * (exp (-(p * t)) * exp (-((q - p) * t)))) * (q - p) := by field_simp
      rw [e2, ht, zero_mul]
    linarith [(mul_eq_zero.1 hx).resolve_left hp.ne']
  have ks := key s hs; have kt := key t ht
  by_contra hne
  have hD : v 0 + p * x 0 = 0 := by
    have : (v 0 + p * x 0) * (exp (-((q - p) * s)) - exp (-((q - p) * t))) = 0 := by linear_combination kt - ks
    refine (mul_eq_zero.1 this).resolve_right (sub_ne_zero.2 fun hh => hne ?_)
    have := exp_injective hh
    exact mul_left_cancel₀ hd.ne' (by linarith)
  rw [hD, zero_mul] at ks
  have hx : x 0 = 0 := by
    have : (q - p) * x 0 = 0 := by linear_combination ks - hD
    exact (mul_eq_zero.1 this).resolve_left hd.ne'
  rw [hx] at hD
  exact h0.elim (fun h => h hx) (fun h => h (by linarith))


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

/-! Številske meje -/

/-- pomozno -/
theorem koren_med {u lo hi : ℝ} (hhi : 0 < hi) (h1 : lo ^ 2 < u) (h2 : u < hi ^ 2) : lo < √u ∧ √u < hi :=
  ⟨Real.lt_sqrt_of_sq_lt h1, (Real.sqrt_lt' hhi).2 h2⟩
/-- pomozno -/
theorem med {y c e : ℝ} (h1 : c - e < y) (h2 : y < c + e) : |y - c| < e := abs_lt.2 ⟨by linarith, by linarith⟩
/-- Meje za 2π/w.
pomozno -/
theorem T_med {w a b lo hi : ℝ} (ha : 0 < a) (h1 : a < w) (h2 : w < b) (h3 : lo * b ≤ 6.28318) (h4 : 6.28319 ≤ hi * a) :
    lo < 2 * π / w ∧ 2 * π / w < hi := by
  obtain ⟨p1, p2⟩ := pim
  have hhi : 0 < hi := pos_of_mul_pos_left (by linarith : 0 < hi * a) ha.le
  rw [lt_div_iff₀ (by linarith), div_lt_iff₀ (by linarith)]
  constructor <;> nlinarith
/-- Meje za kot v prvem kvadrantu iz sinusa in kosinusa (sin > cos).
pomozno -/
theorem kot_med {δ c s : ℝ} (h1 : -π < δ) (h2 : δ ≤ π) (hc : cos δ = c) (hs : sin δ = s) (h0 : 0 < c) (h : c < s) :
    π / 4 + 0.70710 * (s - c) < δ ∧ ∀ y, 0 < y → 0.70711 * (s - c) ≤ y - y ^ 3 / 6 → δ < π / 4 + y := by
  have hp := pi_pos
  have hs0 : 0 < sin δ := by linarith
  have d0 : 0 < δ := by
    by_contra hh; push Not at hh
    linarith [sin_nonpos_of_nonpos_of_neg_pi_le hh h1.le]
  have d1 : δ < π / 2 := by
    by_contra hh; push Not at hh
    linarith [cos_nonpos_of_pi_div_two_le_of_le hh (by linarith)]
  have e : sin (δ - π / 4) = √2 / 2 * (s - c) := by
    rw [sin_sub, cos_pi_div_four, sin_pi_div_four, hc, hs]; ring
  obtain ⟨r1, r2⟩ := koren_med (u := 2) (lo := 1.41420) (hi := 1.41422) (by norm_num) (by norm_num) (by norm_num)
  have u0 : 0 < δ - π / 4 := by
    by_contra hh; push Not at hh
    have := sin_nonpos_of_nonpos_of_neg_pi_le hh (by linarith)
    rw [e] at this
    have : 0 < √2 / 2 * (s - c) := mul_pos (by linarith) (by linarith)
    linarith
  constructor
  · have := sin_lt u0
    rw [e] at this; nlinarith
  · intro y hy hyy
    by_contra hh; push Not at hh
    have m1 : sin y ≤ sin (δ - π / 4) := sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by linarith) (by linarith)
    have m2 := sin_gt_sub_cube hy
    rw [e] at m1; nlinarith

/-! ## Razlaga -/

/-- Razlaga 1: nihajni čas nihanja x₀ cos(ω t + δ) (najmanjša perioda) in krožna frekvenca sta povezana z ω = 2π/t₀ = 2πν, ν = 1/t₀.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#krozna-frekvenca
besedilo: »**frekvenca** $\nu = 1/t_0$ (enota $\mathrm{Hz} = \mathrm{s^{-1}}$), **krožna frekvenca** pa $\omega = 2\pi\nu = 2\pi/t_0$.« -/
theorem krozna_frekvenca (A w δ t₀ ν : ℝ) (hA : 0 < A) (hw : 0 < w) (hT : NihCas (fun t => A * cos (w * t + δ)) t₀) (hν : ν = 1 / t₀) :
    w = 2 * π * ν ∧ w = 2 * π / t₀ := by
  have hp := pi_pos
  have h : NihCas (fun t => A * cos (w * t + δ)) (2 * π / w) := by
    refine ⟨⟨by positivity, fun t => ?_⟩, ?_⟩
    · simp only []
      rw [show w * (t + 2 * π / w) + δ = w * t + δ + 2 * π by field_simp; ring, cos_add_two_pi]
    · rintro T ⟨hT, hper⟩
      refine skupna (A := cos δ) (B := -sin δ) (c := 1) hw ?_ one_pos hT fun t => ?_
      · by_contra hh; push Not at hh
        have := sin_sq_add_cos_sq δ
        rw [hh.1, neg_eq_zero.1 hh.2] at this; norm_num at this
      · have e := mul_left_cancel₀ hA.ne' (hper t)
        rw [cos_add, cos_add] at e; linear_combination e
  have e := hT.unique h
  subst hν; subst e
  constructor <;> field_simp

example := krozna_frekvenca 0.04 (om 40 0.25) 0 (2 * π / om 40 0.25) _ (by norm_num) (om_poz (by norm_num) (by norm_num))
  (by simp only [add_zero]; exact (prica 0.25 40 0.04 (by norm_num) (by norm_num) (by norm_num)).hT) rfl

/-- Razlaga 2 (definicija): sila je sorazmerna z odmikom in pri vsakem odmiku usmerjena proti ravnovesni legi natanko tedaj, ko je
F = −k x z nekim k > 0.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#harmonicna-sila
besedilo: »$$F = -kx, \qquad k > 0.$$« -/
theorem harmonicna_sila (F : ℝ → ℝ) :
    ((∃ c, ∀ x, F x = c * x) ∧ ∀ x, x ≠ 0 → F x * x < 0) ↔ ∃ k, 0 < k ∧ ∀ x, F x = -k * x := by
  constructor
  · rintro ⟨⟨c, hc⟩, h⟩
    have := h 1 one_ne_zero
    rw [hc] at this
    exact ⟨-c, by linarith, fun x => by rw [hc]; ring⟩
  · rintro ⟨k, hk, h⟩
    refine ⟨⟨-k, h⟩, fun x hx => ?_⟩
    have : 0 < k * x ^ 2 := by positivity
    rw [h]; linarith

example := (harmonicna_sila (fun x => -2 * x)).2 ⟨2, by norm_num, fun _ => rfl⟩
example := ((harmonicna_sila (fun x => -2 * x)).2 ⟨2, by norm_num, fun _ => rfl⟩).2 3 (by norm_num)

/-- Razlaga 2: harmonična sila F = −k x v 2. Newtonovem zakonu F = m·a.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#newton
besedilo: »Po drugem Newtonovem zakonu je $m\ddot{x} = -kx$ oziroma« -/
theorem newton (m k : ℝ) (F x a : ℝ → ℝ) (hF : ∀ t, F t = -k * x t) :
    (∀ t, F t = m * a t) ↔ ∀ t, m * a t = -k * x t :=
  forall_congr' fun t => by rw [hF]; exact eq_comm

example := newton 1 2 (fun t => -2 * t) (fun t => t) (fun t => -2 * t) (fun _ => rfl)

/-- Razlaga 2: enačba nihanja je 2. Newtonov zakon, deljen z maso, z ω₀ = √(k/m) > 0.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#enacba-nihanja
besedilo: »$$\ddot{x} + \omega_0^2 x = 0, \qquad \omega_0 = \sqrt{\frac{k}{m}}.$$« -/
theorem enacba_nihanja (m k x a : ℝ) (hm : 0 < m) (hk : 0 < k) :
    (m * a = -k * x ↔ a + √(k / m) ^ 2 * x = 0) ∧ 0 < √(k / m) := by
  refine ⟨?_, Real.sqrt_pos.2 (by positivity)⟩
  rw [Real.sq_sqrt (by positivity)]
  constructor <;> intro h
  · field_simp; linarith
  · field_simp at h; linarith

example := enacba_nihanja 0.25 40 1 (-160) (by norm_num) (by norm_num)

/-- pomozno -/
theorem cos_resi (w A δ t : ℝ) : HasDerivAt (fun t => A * cos (w * t + δ)) (-w * A * sin (w * t + δ)) t ∧
    HasDerivAt (fun t => -w * A * sin (w * t + δ)) (-w ^ 2 * A * cos (w * t + δ)) t :=
  ⟨((((hasDerivAt_id' t).const_mul w).add_const δ).cos.const_mul A).congr_deriv (by ring),
    ((((hasDerivAt_id' t).const_mul w).add_const δ).sin.const_mul (-w * A)).congr_deriv (by ring)⟩
/-- Iz enačbe nihanja nazaj na vzmet z m = 1, k = ω².
pomozno -/
theorem iz_enacbe {w : ℝ} {x v a : ℝ → ℝ} (hx : ∀ t, HasDerivAt x (v t) t) (hv : ∀ t, HasDerivAt v (a t) t)
    (h : ∀ t, a t + w ^ 2 * x t = 0) : VzmetnoNihanje 1 (w ^ 2) x v a := ⟨hx, hv, fun t => by linear_combination h t⟩
/-- pomozno -/
theorem om_kv {w : ℝ} (hw : 0 < w) : om (w ^ 2) 1 = w := by rw [om, div_one, Real.sqrt_sq hw.le]

/-- Izrek: x (dvakrat odvedljiva) reši x'' + ω₀²x = 0 natanko tedaj, ko je x(t) = x₀ cos(ω₀ t + δ) za neka x₀ ≥ 0 in δ.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#splosna-resitev
besedilo: »$$x(t) = x_0\cos(\omega_0 t + \delta),$$« -/
theorem splosna_resitev (w : ℝ) (x v a : ℝ → ℝ) (hw : 0 < w) (hx : ∀ t, HasDerivAt x (v t) t) (hv : ∀ t, HasDerivAt v (a t) t) :
    (∀ t, a t + w ^ 2 * x t = 0) ↔ ∃ A δ, 0 ≤ A ∧ ∀ t, x t = A * cos (w * t + δ) := by
  constructor
  · intro h
    obtain ⟨δ, h1, h2⟩ := polarno (x 0) (-(v 0 / w))
    have hn := iz_enacbe hx hv h
    refine ⟨√(x 0 ^ 2 + (-(v 0 / w)) ^ 2), δ, Real.sqrt_nonneg _, fun t => ?_⟩
    have := (potek one_pos (by positivity) hn h1 (by rw [om_kv hw]; exact h2) t).1
    rwa [om_kv hw] at this
  · rintro ⟨A, δ, -, h⟩ t
    obtain rfl : x = fun t => A * cos (w * t + δ) := funext h
    obtain rfl : v = fun t => -w * A * sin (w * t + δ) := funext fun t => (hx t).unique (cos_resi w A δ t).1
    rw [(hv t).unique (cos_resi w A δ t).2]; ring

example := splosna_resitev 2 _ _ _ (by norm_num) (fun t => (cos_resi 2 3 1 t).1) (fun t => (cos_resi 2 3 1 t).2)

/-- Kota z istim kosinusom in sinusom se razlikujeta za večkratnik 2π.
pomozno -/
theorem isti_kot {A δ δ' : ℝ} (hA : A ≠ 0) (h1 : A * cos δ = A * cos δ') (h2 : A * sin δ = A * sin δ') : ∃ n : ℤ, δ' = δ + n * (2 * π) := by
  have c := mul_left_cancel₀ hA h1
  have s := mul_left_cancel₀ hA h2
  have : cos (δ' - δ) = 1 := by rw [cos_sub, c, s]; nlinarith [sin_sq_add_cos_sq δ']
  obtain ⟨n, hn⟩ := (cos_eq_one_iff _).1 this
  exact ⟨n, by linarith⟩

/-- Izrek, enoličnost: gibanji z enako začetno lego in hitrostjo imata isto amplitudo, pri x₀ > 0 pa se fazna zamika razlikujeta le za
večkratnik 2π; obratno enaka zapisa data enake začetne vrednosti.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#enolicnost
besedilo: »kjer sta amplituda $x_0 \ge 0$ in **fazni zamik** $\delta$ določena z začetno lego $x(0)$ in začetno hitrostjo $v(0)$ (amplituda enolično, pri $x_0 > 0$ pa $\delta$ enolično do večkratnika $2\pi$):« -/
theorem enolicnost (w A δ A' δ' : ℝ) (hw : 0 < w) (hA : 0 ≤ A) (hA' : 0 ≤ A') :
    (A * cos δ = A' * cos δ' ∧ -w * A * sin δ = -w * A' * sin δ') ↔ A = A' ∧ (0 < A → ∃ n : ℤ, δ' = δ + n * (2 * π)) := by
  constructor
  · rintro ⟨h1, h2⟩
    have h2 : A * sin δ = A' * sin δ' := mul_left_cancel₀ (neg_ne_zero.2 hw.ne') (by linarith)
    have e : A ^ 2 = A' ^ 2 := by
      have a1 := sin_sq_add_cos_sq δ; have a2 := sin_sq_add_cos_sq δ'
      linear_combination -A ^ 2 * a1 + A' ^ 2 * a2 + (A * cos δ + A' * cos δ') * h1 + (A * sin δ + A' * sin δ') * h2
    obtain rfl : A = A' := (sq_eq_sq₀ hA hA').1 e
    exact ⟨rfl, fun h => isti_kot h.ne' h1 h2⟩
  · rintro ⟨rfl, h⟩
    rcases hA.eq_or_lt with rfl | hA
    · simp
    · obtain ⟨n, rfl⟩ := h hA
      rw [cos_add_int_mul_two_pi, sin_add_int_mul_two_pi]; simp

example := (enolicnost 2 3 1 3 (1 + (1 : ℤ) * (2 * π)) (by norm_num) (by norm_num) (by norm_num)).2 ⟨rfl, fun _ => ⟨1, rfl⟩⟩

/-- Izrek: amplituda (največji odmik) iz začetne lege in hitrosti.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#amplituda-zacetna
besedilo: »$$x_0 = \sqrt{x(0)^2 + \left(\frac{v(0)}{\omega_0}\right)^2},$$« -/
theorem amplituda_zacetna (w A : ℝ) (x v a : ℝ → ℝ) (hw : 0 < w) (hx : ∀ t, HasDerivAt x (v t) t) (hv : ∀ t, HasDerivAt v (a t) t)
    (h : ∀ t, a t + w ^ 2 * x t = 0) (hA : Najv x A) : A = √(x 0 ^ 2 + (v 0 / w) ^ 2) := by
  have := hA.unique (osnovno one_pos (by positivity) (iz_enacbe hx hv h)).1
  rwa [om_kv hw] at this

/-- pomozno -/
theorem prica_en : (∀ t : ℝ, HasDerivAt (fun t => 3 * cos (2 * t + 0)) (-2 * 3 * sin (2 * t + 0)) t) ∧
    (∀ t : ℝ, HasDerivAt (fun t => -2 * 3 * sin (2 * t + 0)) (-2 ^ 2 * 3 * cos (2 * t + 0)) t) ∧
    (∀ t : ℝ, -2 ^ 2 * 3 * cos (2 * t + 0) + 2 ^ 2 * (3 * cos (2 * t + 0)) = 0) ∧ Najv (fun t => 3 * cos (2 * t + 0)) 3 :=
  ⟨fun t => (cos_resi 2 3 0 t).1, fun t => (cos_resi 2 3 0 t).2, fun t => by ring,
    (najvecje (v := fun t => -2 * 3 * sin (2 * t + 0)) (a := fun t => -2 ^ 2 * 3 * cos (2 * t + 0)) (by norm_num) (by norm_num)
      (fun _ => rfl) (fun _ => rfl) (fun _ => rfl)).1⟩

example := amplituda_zacetna 2 3 _ _ _ (by norm_num) prica_en.1 prica_en.2.1 prica_en.2.2.1 prica_en.2.2.2

/-- Izrek: fazni zamik iz začetne lege in hitrosti.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#fazni-zamik
besedilo: »$$\cos\delta = \frac{x(0)}{x_0}, \qquad \sin\delta = -\frac{v(0)}{\omega_0 x_0}.$$« -/
theorem fazni_zamik (w A δ : ℝ) (x v : ℝ → ℝ) (hw : 0 < w) (hA : 0 < A) (hx : ∀ t, HasDerivAt x (v t) t)
    (h : ∀ t, x t = A * cos (w * t + δ)) : cos δ = x 0 / A ∧ sin δ = -(v 0 / (w * A)) := by
  obtain rfl : x = fun t => A * cos (w * t + δ) := funext h
  have e := (hx 0).unique (cos_resi w A δ 0).1
  constructor
  · simp only [mul_zero, zero_add]; field_simp
  · rw [e]; simp only [mul_zero, zero_add]; field_simp

example := fazni_zamik 2 3 1 _ _ (by norm_num) (by norm_num) (fun t => (cos_resi 2 3 1 t).1) (fun _ => rfl)

/-- Skica dokaza: dvakratni odvod da −ω₀²x; pri t = 0 je x(0) = x₀ cos δ in v(0) = −ω₀x₀ sin δ, vsota kvadratov da x₀; rešitev z istima
začetnima vrednostma je ena sama.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#skica-dokaza
besedilo: »*Dokaz (skica).* Z dvakratnim odvajanjem dobiš $\ddot{x} = -\omega_0^2x_0\cos(\omega_0 t + \delta) = -\omega_0^2x$, torej funkcija enačbo reši. Pri $t = 0$ je $x(0) = x_0\cos\delta$ in $v(0) = -\omega_0x_0\sin\delta$; kvadriramo in seštejemo, pa dobimo $x_0$. Da drugih rešitev ni, sledi iz izreka o enoličnosti za linearne enačbe drugega reda (razdelek »Bolj natančno«).« -/
theorem skica_dokaza (w A δ : ℝ) (x v a : ℝ → ℝ) (hw : 0 < w) (hx : ∀ t, HasDerivAt x (v t) t)
    (hv : ∀ t, HasDerivAt v (a t) t) (h : ∀ t, x t = A * cos (w * t + δ)) :
    (∀ t, a t = -w ^ 2 * A * cos (w * t + δ) ∧ a t = -w ^ 2 * x t) ∧ x 0 = A * cos δ ∧ v 0 = -w * A * sin δ ∧
      x 0 ^ 2 + (v 0 / w) ^ 2 = A ^ 2 ∧
      ∀ y u b : ℝ → ℝ, (∀ t, HasDerivAt y (u t) t) → (∀ t, HasDerivAt u (b t) t) → (∀ t, b t + w ^ 2 * y t = 0) →
        y 0 = x 0 → u 0 = v 0 → y = x := by
  obtain rfl : x = fun t => A * cos (w * t + δ) := funext h
  obtain rfl : v = fun t => -w * A * sin (w * t + δ) := funext fun t => (hx t).unique (cos_resi w A δ t).1
  have ea : ∀ t, a t = -w ^ 2 * A * cos (w * t + δ) := fun t => (hv t).unique (cos_resi w A δ t).2
  refine ⟨fun t => ⟨ea t, by rw [ea]; ring⟩, by simp, by simp, ?_, fun y u b hy hu hb h1 h2 => funext fun t => ?_⟩
  · simp only [mul_zero, zero_add]
    field_simp; linear_combination A ^ 2 * sin_sq_add_cos_sq δ
  · have h3 := (resitev one_pos (by positivity) (iz_enacbe hy hu hb) t).1
    have h4 := (resitev one_pos (by positivity) (iz_enacbe hx hv fun t => by rw [ea]; ring) t).1
    rw [h3, h4, h1, h2]

example := (skica_dokaza 2 3 0 _ _ _ (by norm_num) prica_en.1 prica_en.2.1 (fun _ => rfl)).2.2.2.2 _ _ _
  prica_en.1 prica_en.2.1 prica_en.2.2.1 rfl rfl

/-- Razlaga 3: hitrost in pospešek kot prvi in drugi odvod odmika.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#hitrost-in-pospesek
besedilo: »$$v = \dot{x} = -\omega_0 x_0\sin(\omega_0 t + \delta), \qquad a = \ddot{x} = -\omega_0^2 x_0\cos(\omega_0 t + \delta) = -\omega_0^2 x.$$« -/
theorem hitrost_in_pospesek (w A δ : ℝ) (x v a : ℝ → ℝ) (hx : ∀ t, HasDerivAt x (v t) t)
    (hv : ∀ t, HasDerivAt v (a t) t) (h : ∀ t, x t = A * cos (w * t + δ)) (t : ℝ) :
    v t = -w * A * sin (w * t + δ) ∧ a t = -w ^ 2 * A * cos (w * t + δ) ∧ a t = -w ^ 2 * x t := by
  obtain rfl : x = fun t => A * cos (w * t + δ) := funext h
  obtain rfl : v = fun t => -w * A * sin (w * t + δ) := funext fun t => (hx t).unique (cos_resi w A δ t).1
  have ea := (hv t).unique (cos_resi w A δ t).2
  exact ⟨rfl, ea, by rw [ea]; ring⟩

example := hitrost_in_pospesek 2 3 1 _ _ _ (fun t => (cos_resi 2 3 1 t).1) (fun t => (cos_resi 2 3 1 t).2) (fun _ => rfl) 0

/-- Pri amplitudi A: |v| = ω A natanko v ravnovesni legi, |a| = ω²A natanko v skrajnih legah, kjer je v = 0.
pomozno -/
theorem lege {m k A : ℝ} {x v a : ℝ → ℝ} (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a) (hA : Najv x A)
    (h0 : 0 < A) (t : ℝ) : (|v t| = om k m * A ↔ x t = 0) ∧ (|a t| = om k m ^ 2 * A ↔ |x t| = A) ∧ (|x t| = A ↔ v t = 0) := by
  have hw := om_poz hk hm
  have e : v t ^ 2 = om k m ^ 2 * (A ^ 2 - x t ^ 2) := by
    have := energija_A hm hk h hA t
    rw [om_sq hk hm]; field_simp; linarith
  have q1 : |v t| = om k m * A ↔ v t ^ 2 = (om k m * A) ^ 2 := by
    rw [← sq_abs (v t)]; exact (sq_eq_sq₀ (abs_nonneg _) (by positivity)).symm
  have q2 : |x t| = A ↔ x t ^ 2 = A ^ 2 := by
    rw [← sq_abs (x t)]; exact (sq_eq_sq₀ (abs_nonneg _) h0.le).symm
  have hw2 : om k m ^ 2 ≠ 0 := (pow_pos hw 2).ne'
  refine ⟨?_, ?_, ?_⟩
  · rw [q1, e, mul_pow, mul_right_inj' hw2]
    constructor
    · intro h; exact pow_eq_zero_iff two_ne_zero |>.1 (by linarith)
    · intro h; rw [h]; ring
  · rw [pospesek hm hk h, abs_mul, abs_neg, abs_of_pos (pow_pos hw 2), mul_right_inj' hw2]
  · rw [q2, ← pow_eq_zero_iff (two_ne_zero) (a := v t), e, mul_eq_zero]
    constructor
    · intro h; right; linarith
    · rintro (h | h)
      · exact absurd h hw2
      · linarith

/-- Razlaga 3: največja hitrost ω₀x₀ je dosežena natanko v ravnovesni legi, največji pospešek ω₀²x₀ natanko v skrajnih legah, kjer je
hitrost nič; nihajni čas je 2π/ω₀ pri vsaki amplitudi x₀ > 0.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#najvecji-vrednosti
besedilo: »Največja hitrost $v_{\max} = \omega_0 x_0$ je v ravnovesni legi, največji pospešek $a_{\max} = \omega_0^2 x_0$ pa v skrajnih legah, kjer je hitrost nič. Nihajni čas $t_0 = 2\pi/\omega_0$ ni odvisen od amplitude; to je značilnost harmoničnega nihanja.« -/
theorem najvecji_vrednosti (m k A : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a) (hA : Najv x A)
    (h0 : 0 < A) : Najv v (om k m * A) ∧ Najv a (om k m ^ 2 * A) ∧ (∀ t, |v t| = om k m * A ↔ x t = 0) ∧
      (∀ t, |a t| = om k m ^ 2 * A ↔ |x t| = A) ∧ (∀ t, |x t| = A ↔ v t = 0) ∧ NihCas x (2 * π / om k m) := by
  obtain ⟨h1, h2, h3, -⟩ := vse hm hk h hA h0
  exact ⟨h2, h3, fun t => (lege hm hk h hA h0 t).1, fun t => (lege hm hk h hA h0 t).2.1, fun t => (lege hm hk h hA h0 t).2.2, h1⟩

/-- pomozno -/
theorem najv_prica (m k A : ℝ) (hm : 0 < m) (hk : 0 < k) (hA : 0 < A) : Najv (px m k A) A :=
  (izpust hm hk hA (prica m k A hm hk hA)).2.2.2

example := najvecji_vrednosti 0.25 40 0.04 _ _ _ (by norm_num) (by norm_num)
  ((prica 0.25 40 0.04 (by norm_num) (by norm_num) (by norm_num)).niha) (najv_prica 0.25 40 0.04 (by norm_num) (by norm_num) (by norm_num)) (by norm_num)

/-- Razlaga 3 (premisli): isti krak (m, k) pri podvojeni amplitudi ima dvakratno največjo hitrost in isti nihajni čas (ton enako visok).
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#podvojena-amplituda
besedilo: »Največja hitrost $v_{\max} = \omega_0 x_0$ se podvoji, nihajni čas $t_0 = 2\pi/\omega_0$ pa se ne spremeni, ker $\omega_0$ ni odvisna od $x_0$. Ton je glasnejši, a enako visok.« -/
theorem podvojena_amplituda (m k A V V' T T' : ℝ) (x v a x' v' a' : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (h0 : 0 < A)
    (h : VzmetnoNihanje m k x v a) (h' : VzmetnoNihanje m k x' v' a') (hA : Najv x A) (hA' : Najv x' (2 * A))
    (hV : Najv v V) (hV' : Najv v' V') (hT : NihCas x T) (hT' : NihCas x' T') :
    V = om k m * A ∧ V' = 2 * V ∧ T = 2 * π / om k m ∧ T' = T := by
  obtain ⟨h1, h2, -, -⟩ := vse hm hk h hA h0
  obtain ⟨h3, h4, -, -⟩ := vse hm hk h' hA' (by linarith)
  have e1 := hV.unique h2; have e2 := hV'.unique h4; have e3 := hT.unique h1; have e4 := hT'.unique h3
  exact ⟨e1, by rw [e1, e2]; ring, e3, by rw [e3, e4]⟩

example := podvojena_amplituda 1 4 1 _ _ _ _ _ _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) ((prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)).niha)
  ((prica 1 4 (2 * 1) (by norm_num) (by norm_num) (by norm_num)).niha) (najv_prica 1 4 1 (by norm_num) (by norm_num) (by norm_num))
  (najv_prica 1 4 (2 * 1) (by norm_num) (by norm_num) (by norm_num)) ((prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)).hV)
  ((prica 1 4 (2 * 1) (by norm_num) (by norm_num) (by norm_num)).hV) ((prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)).hT)
  ((prica 1 4 (2 * 1) (by norm_num) (by norm_num) (by norm_num)).hT)

/-- Razlaga 4: iz 2. Newtonovega zakona za utež na vzmeti sledi najmanjša perioda 2π√(m/k).
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#nihajni-cas-vzmet
besedilo: »$$t_0 = 2\pi\sqrt{\frac{m}{k}}.$$« -/
theorem nihajni_cas_vzmet (m k T : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a)
    (h0 : x 0 ≠ 0 ∨ v 0 ≠ 0) : NihCas x T ↔ T = 2 * π * √(m / k) := by
  have := perioda hm hk h h0
  rw [om_T] at this
  exact ⟨fun h => h.unique this, fun h => h ▸ this⟩

example := nihajni_cas_vzmet 0.25 40 1 _ _ _ (by norm_num) (by norm_num) ((prica 0.25 40 0.04 (by norm_num) (by norm_num) (by norm_num)).niha) (Or.inl (by norm_num [px]))

/-- Razlaga 4, navpična vzmet: y je raztezek (navzdol), sila je m g − k y. Ravnovesje je natanko pri y = m g/k, odmik od njega niha po
isti enačbi in z istim nihajnim časom 2π√(m/k).
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#navpicna-vzmet
besedilo: »Pri navpični vzmeti teža le premakne ravnovesno lego za $mg/k$ navzdol; okoli nove ravnovesne lege utež niha z istim nihajnim časom.« -/
theorem navpicna_vzmet (m k g : ℝ) (y v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (hx : ∀ t, HasDerivAt y (v t) t)
    (hv : ∀ t, HasDerivAt v (a t) t) (N : ∀ t, m * a t = m * g - k * y t) (h0 : y 0 ≠ m * g / k ∨ v 0 ≠ 0) :
    (∀ s, m * g - k * s = 0 ↔ s = m * g / k) ∧ VzmetnoNihanje m k (fun t => y t - m * g / k) v a ∧ NihCas y (2 * π * √(m / k)) := by
  have hn : VzmetnoNihanje m k (fun t => y t - m * g / k) v a :=
    ⟨fun t => (hx t).sub_const _, hv, fun t => by rw [N]; field_simp; ring⟩
  refine ⟨fun s => ?_, hn, ?_⟩
  · rw [eq_div_iff hk.ne']; constructor <;> intro h <;> linarith
  · have := perioda hm hk hn (h0.imp sub_ne_zero.2 id)
    rw [om_T] at this
    simpa [NihCas] using this

example := navpicna_vzmet 0.25 40 9.81 (fun t => px 0.25 40 0.04 t + 0.25 * 9.81 / 40) _ _ (by norm_num) (by norm_num)
  (fun t => (((prica 0.25 40 0.04 (by norm_num) (by norm_num) (by norm_num)).niha).hx t).add_const _) ((prica 0.25 40 0.04 (by norm_num) (by norm_num) (by norm_num)).niha.hv) (fun t => by linear_combination ((prica 0.25 40 0.04 (by norm_num) (by norm_num) (by norm_num)).niha).N t) (Or.inl (by norm_num [px]))

/-- Razlaga 4, vezave: pri vzporedni sta raztezka enaka, sili se seštejeta (k = k₁ + k₂, nihajni čas krajši kot pri vsaki vzmeti posebej);
pri zaporedni je sila F v obeh enaka, raztezka se seštejeta (1/k = 1/k₁ + 1/k₂, nihajni čas daljši). Enaki vzmeti: zaporedno k₁/2, vzporedno 2k₁.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#vezave
besedilo: »Pri **vzporedni** vezavi (vzmeti druga ob drugi) se raztezka ujemata, sili pa seštejeta, zato je $k = k_1 + k_2$ in nihalo niha hitreje. Pri **zaporedni** vezavi (vzmet pod vzmetjo) obe nosita isto silo, raztezka pa se seštejeta, zato je $1/k = 1/k_1 + 1/k_2$ in nihalo niha počasneje. Dve enaki vzmeti zaporedno imata polovični koeficient, vzporedno pa dvakratnega.« -/
theorem vezave (m k₁ k₂ kv kz s s₁ s₂ F : ℝ) (hm : 0 < m) (h1 : 0 < k₁) (h2 : 0 < k₂) (hs : s ≠ 0) (hF : F ≠ 0)
    (hv : kv * s = k₁ * s + k₂ * s) (e1 : F = k₁ * s₁) (e2 : F = k₂ * s₂) (hz : F = kz * (s₁ + s₂)) :
    kv = k₁ + k₂ ∧ 1 / kz = 1 / k₁ + 1 / k₂ ∧
      2 * π * √(m / kv) < 2 * π * √(m / k₁) ∧ 2 * π * √(m / kv) < 2 * π * √(m / k₂) ∧
      2 * π * √(m / k₁) < 2 * π * √(m / kz) ∧ 2 * π * √(m / k₂) < 2 * π * √(m / kz) ∧
      (k₁ = k₂ → kz = k₁ / 2 ∧ kv = 2 * k₁) := by
  have hp := pi_pos
  have ev : kv = k₁ + k₂ := mul_right_cancel₀ hs (by linarith)
  have s1 : s₁ = F / k₁ := by rw [e1]; field_simp
  have s2 : s₂ = F / k₂ := by rw [e2]; field_simp
  have ez : kz * (1 / k₁ + 1 / k₂) = 1 := mul_left_cancel₀ hF (by rw [s1, s2] at hz; linear_combination -hz)
  have hz0 : 0 < kz := pos_of_mul_pos_left (by rw [ez]; exact one_pos) (by positivity)
  have eq : 1 / kz = 1 / k₁ + 1 / k₂ := by field_simp at ez ⊢; linarith
  have l : ∀ p q : ℝ, 0 < p → p < q → 2 * π * √(m / q) < 2 * π * √(m / p) := fun p q hp hq => by
    have : √(m / q) < √(m / p) := Real.sqrt_lt_sqrt (by have := hp.trans hq; positivity) (by gcongr)
    gcongr
  have b1 : kz < k₁ := (one_div_lt_one_div h1 hz0).1 (by rw [eq]; linarith [show 0 < 1 / k₂ by positivity])
  have b2 : kz < k₂ := (one_div_lt_one_div h2 hz0).1 (by rw [eq]; linarith [show 0 < 1 / k₁ by positivity])
  refine ⟨ev, eq, l _ _ h1 (by linarith), l _ _ h2 (by linarith), l _ _ hz0 b1, l _ _ hz0 b2, ?_⟩
  rintro rfl
  refine ⟨?_, by rw [ev]; ring⟩
  field_simp at ez ⊢; linarith

example := (vezave 0.4 60 30 90 20 1 (1 / 60) (1 / 30) 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num))
example := (vezave 0.4 60 60 120 30 1 (1 / 60) (1 / 60) 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2.2.2.2.2 rfl

/-- Razlaga 5: utež v legi (l sin φ, −l cos φ). Komponenta teže (0, −m g) vzdolž tangente (cos φ, sin φ) je −m g sin φ, lok od
navpičnice do φ je l φ, drugi odvod loka l φ(t) je l φ''.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#tangentna-komponenta
besedilo: »**5. Matematično nihalo.** Točkasta utež na lahki neraztegljivi vrvici dolžine $l$. Če je odklon $\varphi$, je tangentna komponenta teže $-mg\sin\varphi$, lok pa $s = l\varphi$, zato je pospešek vzdolž loka $\ddot{s} = l\ddot{\varphi}$.« -/
theorem tangentna_komponenta (m g l φ : ℝ) (hl : 0 < l) (f f' f'' : ℝ → ℝ) (h1 : ∀ t, HasDerivAt f (f' t) t)
    (h2 : ∀ t, HasDerivAt f' (f'' t) t) :
    0 * cos φ + -(m * g) * sin φ = -m * g * sin φ ∧
      (∀ θ, HasDerivAt (fun θ => l * sin θ) (l * cos θ) θ ∧ HasDerivAt (fun θ => -l * cos θ) (l * sin θ) θ) ∧
      ∫ θ in (0 : ℝ)..φ, √((l * cos θ) ^ 2 + (l * sin θ) ^ 2) = l * φ ∧
      (∀ t, HasDerivAt (fun t => l * f t) (l * f' t) t ∧ HasDerivAt (fun t => l * f' t) (l * f'' t) t) := by
  refine ⟨by ring, fun θ => ⟨(hasDerivAt_sin θ).const_mul l, ((hasDerivAt_cos θ).const_mul (-l)).congr_deriv (by ring)⟩, ?_,
    fun t => ⟨(h1 t).const_mul l, (h2 t).const_mul l⟩⟩
  have : ∀ θ, √((l * cos θ) ^ 2 + (l * sin θ) ^ 2) = l := fun θ =>
    koren_je hl.le (by linear_combination -l ^ 2 * sin_sq_add_cos_sq θ)
  simp only [this]; simp; ring

example := tangentna_komponenta 1 9.81 1.2 0.1 (by norm_num) (fun t => t) (fun _ => 1) (fun _ => 0) (fun t => hasDerivAt_id' t)
  (fun t => hasDerivAt_const t 1)

/-- Razlaga 5: 2. Newtonov zakon v ravnini za utež v legi (l sin φ, −l cos φ), na katero delujeta teža (0, −m g) in sila vrvice N vzdolž
vrvice (−sin φ, cos φ), da enačbo m l φ'' = −m g sin φ.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#enacba-nihala
besedilo: »$$ml\ddot{\varphi} = -mg\sin\varphi.$$« -/
theorem enacba_nihala (m g l : ℝ) (φ φ' φ'' N ux uy ax ay : ℝ → ℝ) (h1 : ∀ t, HasDerivAt φ (φ' t) t)
    (h2 : ∀ t, HasDerivAt φ' (φ'' t) t) (hx : ∀ t, HasDerivAt (fun t => l * sin (φ t)) (ux t) t)
    (hy : ∀ t, HasDerivAt (fun t => -l * cos (φ t)) (uy t) t) (hax : ∀ t, HasDerivAt ux (ax t) t)
    (hay : ∀ t, HasDerivAt uy (ay t) t) (Nx : ∀ t, m * ax t = N t * -sin (φ t))
    (Ny : ∀ t, m * ay t = -(m * g) + N t * cos (φ t)) (t : ℝ) : m * l * φ'' t = -m * g * sin (φ t) := by
  obtain rfl : ux = fun t => l * (cos (φ t) * φ' t) := funext fun t => (hx t).unique ((h1 t).sin.const_mul l)
  obtain rfl : uy = fun t => -l * (-sin (φ t) * φ' t) := funext fun t => (hy t).unique ((h1 t).cos.const_mul (-l))
  have a1 := (hax t).unique ((((h1 t).cos).mul (h2 t)).const_mul l)
  have a2 := (hay t).unique ((((h1 t).sin.neg).mul (h2 t)).const_mul (-l))
  simp only [Pi.neg_apply] at a2
  have n1 := Nx t; have n2 := Ny t
  rw [a1] at n1; rw [a2] at n2
  linear_combination cos (φ t) * n1 + sin (φ t) * n2 - m * l * φ'' t * sin_sq_add_cos_sq (φ t)

example := enacba_nihala 1 9.81 1 (fun _ => 0) (fun _ => 0) (fun _ => 0) (fun _ => 9.81) (fun _ => 0) (fun _ => 0) (fun _ => 0)
  (fun _ => 0) (fun t => hasDerivAt_const t 0) (fun t => hasDerivAt_const t 0) (fun t => by simpa using hasDerivAt_const t (0 : ℝ))
  (fun t => by simpa using hasDerivAt_const t (-1 : ℝ)) (fun t => hasDerivAt_const t 0) (fun t => hasDerivAt_const t 0)
  (fun t => by simp) (fun t => by simp) 0

/-- Majhno nihanje nihala φ (m l φ'' = −m g φ) je harmonično z ω₀ = √(g/l) in T = 2π√(l/g).
pomozno -/
theorem malo_nihalo {m g l : ℝ} {φ φ' φ'' : ℝ → ℝ} (hm : 0 < m) (hg : 0 < g) (hl : 0 < l) (h1 : ∀ t, HasDerivAt φ (φ' t) t)
    (h2 : ∀ t, HasDerivAt φ' (φ'' t) t) (h : ∀ t, m * l * φ'' t = -m * g * φ t) (h0 : φ 0 ≠ 0 ∨ φ' 0 ≠ 0) :
    (∀ t, φ'' t + √(g / l) ^ 2 * φ t = 0) ∧ NihCas φ (2 * π * √(l / g)) := by
  have hn : VzmetnoNihanje l g φ φ' φ'' := ⟨h1, h2, fun t => mul_left_cancel₀ hm.ne' (by linear_combination h t)⟩
  refine ⟨fun t => ?_, by rw [← om_T]; exact perioda hl hg hn h0⟩
  have := pospesek hl hg hn t
  rw [om] at this; rw [this]; ring

/-- pomozno -/
theorem nihalo_prica : VzmetnoNihanje 1.2 9.81 (fun t => cos (om 9.81 1.2 * t))
    (fun t => -om 9.81 1.2 * sin (om 9.81 1.2 * t)) (fun t => -om 9.81 1.2 ^ 2 * cos (om 9.81 1.2 * t)) := niha 1.2 9.81 (by norm_num) (by norm_num)

/-- Razlaga 5: ko v enačbi nihala sin φ zamenjamo s φ, je nihanje harmonično z ω₀ = √(g/l) in nihajnim časom 2π√(l/g).
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#matematicno-nihalo
besedilo: »$$\omega_0 = \sqrt{\frac{g}{l}}, \qquad t_0 = 2\pi\sqrt{\frac{l}{g}}.$$« -/
theorem matematicno_nihalo (m g l : ℝ) (φ φ' φ'' : ℝ → ℝ) (hm : 0 < m) (hg : 0 < g) (hl : 0 < l) (h1 : ∀ t, HasDerivAt φ (φ' t) t)
    (h2 : ∀ t, HasDerivAt φ' (φ'' t) t) (h : ∀ t, m * l * φ'' t = -m * g * φ t) (h0 : φ 0 ≠ 0 ∨ φ' 0 ≠ 0) :
    (∀ t, φ'' t + √(g / l) ^ 2 * φ t = 0) ∧ NihCas φ (2 * π * √(l / g)) := malo_nihalo hm hg hl h1 h2 h h0

example := matematicno_nihalo 2 9.81 1.2 _ _ _ (by norm_num) (by norm_num) (by norm_num) nihalo_prica.hx nihalo_prica.hv
  (fun t => by linear_combination 2 * nihalo_prica.N t) (Or.inl (by simp))

/-! ## Razlaga 6–8: energija, dušenje, resonanca -/

/-- Razlaga 6: vsota kinetične in prožnostne energije je ves čas enaka k x₀²/2 = m v_max²/2.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#energija-nihanja
besedilo: »$$W = \tfrac{1}{2}mv^2 + \tfrac{1}{2}kx^2 = \tfrac{1}{2}kx_0^2 = \tfrac{1}{2}mv_{\max}^2.$$« -/
theorem energija_nihanja (m k A V : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a) (hA : Najv x A)
    (hV : Najv v V) (h0 : 0 < A) (t : ℝ) :
    1 / 2 * m * v t ^ 2 + 1 / 2 * k * x t ^ 2 = 1 / 2 * k * A ^ 2 ∧ 1 / 2 * k * A ^ 2 = 1 / 2 * m * V ^ 2 := by
  refine ⟨energija_A hm hk h hA t, ?_⟩
  rw [hV.unique (vse hm hk h hA h0).2.1, mul_pow]
  linear_combination -(1 / 2 * A ^ 2) * om_deli hk hm

example := energija_nihanja 1 4 1 _ _ _ _ (by norm_num) (by norm_num) ((prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)).niha)
  (najv_prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)) ((prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)).hV) (by norm_num) 0

/-- Razlaga 6, dokaz: odvod energije je v·(m a + k x) = 0; v skrajni legi (v = 0) je W = k x₀²/2.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#energija-dokaz
besedilo: »*Dokaz.* Odvajamo vsoto po času: $\dot{W} = mv\dot{v} + kx\dot{x} = v(m\ddot{x} + kx) = 0$, ker je po enačbi gibanja $m\ddot{x} + kx = 0$. Energija je torej stalna; v skrajni legi je $v = 0$ in $W = \tfrac{1}{2}kx_0^2$.« -/
theorem energija_dokaz (m k : ℝ) (x v a : ℝ → ℝ) (h : VzmetnoNihanje m k x v a) (t : ℝ) :
    HasDerivAt (fun t => 1 / 2 * m * v t ^ 2 + 1 / 2 * k * x t ^ 2) (m * v t * a t + k * x t * v t) t ∧
      m * v t * a t + k * x t * v t = v t * (m * a t + k * x t) ∧ m * a t + k * x t = 0 ∧ v t * (m * a t + k * x t) = 0 ∧
      ∀ s, v s = 0 → 1 / 2 * m * v t ^ 2 + 1 / 2 * k * x t ^ 2 = 1 / 2 * k * x s ^ 2 := by
  have e : m * a t + k * x t = 0 := by linear_combination h.N t
  refine ⟨(((h.hv t).pow 2).const_mul (1 / 2 * m)).add (((h.hx t).pow 2).const_mul (1 / 2 * k)) |>.congr_deriv (by push_cast; ring),
    by ring, e, by rw [e, mul_zero], fun s hs => ?_⟩
  rw [energija h t s, hs]; ring

example := (energija_dokaz _ _ _ _ _ ((prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)).niha) 0).2.2.2.2 0 (by norm_num [pv])

/-- Hitrost pri odmiku x.
pomozno -/
theorem hitrost_x {m k A : ℝ} {x v a : ℝ → ℝ} (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a) (hA : Najv x A) (t : ℝ) :
    v t = √(k / m) * √(A ^ 2 - x t ^ 2) ∨ v t = -(√(k / m) * √(A ^ 2 - x t ^ 2)) := by
  have e := energija_A hm hk h hA t
  have hx : 0 ≤ A ^ 2 - x t ^ 2 := by
    have : k * (A ^ 2 - x t ^ 2) = m * v t ^ 2 := by linarith
    exact nonneg_of_mul_nonneg_right (by rw [this]; positivity) hk
  rw [← sq_eq_sq_iff_eq_or_eq_neg, mul_pow, Real.sq_sqrt hx, Real.sq_sqrt (by positivity)]
  field_simp; linarith

/-- Razlaga 6: energija je sorazmerna s kvadratom amplitude (c-kratna amplituda → c²-kratna energija), hitrost pri odmiku x pa je
±ω₀√(x₀² − x²).
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#hitrost-pri-odmiku
besedilo: »Energija je sorazmerna s **kvadratom amplitude**. Iz $\tfrac{1}{2}mv^2 + \tfrac{1}{2}kx^2 = \tfrac{1}{2}kx_0^2$ in $k/m = \omega_0^2$ dobimo hitrost pri poljubnem odmiku: $v = \pm\omega_0\sqrt{x_0^2 - x^2}$.« -/
theorem hitrost_pri_odmiku (m k A c : ℝ) (x v a x' v' a' : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a)
    (hA : Najv x A) (h' : VzmetnoNihanje m k x' v' a') (hA' : Najv x' (c * A)) (t : ℝ) :
    1 / 2 * m * v' t ^ 2 + 1 / 2 * k * x' t ^ 2 = c ^ 2 * (1 / 2 * m * v t ^ 2 + 1 / 2 * k * x t ^ 2) ∧
      k / m = om k m ^ 2 ∧ (v t = om k m * √(A ^ 2 - x t ^ 2) ∨ v t = -(om k m * √(A ^ 2 - x t ^ 2))) :=
  ⟨by rw [energija_A hm hk h hA t, energija_A hm hk h' hA' t]; ring, (om_sq hk hm).symm, hitrost_x hm hk h hA t⟩

example := hitrost_pri_odmiku 1 4 1 2 _ _ _ _ _ _ (by norm_num) (by norm_num) ((prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)).niha)
  (najv_prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)) ((prica 1 4 (2 * 1) (by norm_num) (by norm_num) (by norm_num)).niha)
  (najv_prica 1 4 (2 * 1) (by norm_num) (by norm_num) (by norm_num)) 1

/-- Razlaga 7: 2. Newtonov zakon s silo vzmeti −k x in silo upora F_u = −b v je enačba m x'' + b x' + k x = 0.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#dusena-enacba
besedilo: »$$m\ddot{x} + b\dot{x} + kx = 0,$$« -/
theorem dusena_enacba (m k b x v a Fu : ℝ) (hu : Fu = -b * v) : m * a = -k * x + Fu ↔ m * a + b * v + k * x = 0 := by
  rw [hu]; constructor <;> intro h <;> linear_combination h

example := dusena_enacba 1 2 3 1 1 (-5) (-3) (by norm_num)

/-- Razlaga 7: po deljenju z m dobimo obliko z β = b/(2m) in ω₀² = k/m.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#dusena-beta
besedilo: »$$\ddot{x} + 2\beta\dot{x} + \omega_0^2 x = 0, \qquad \beta = \frac{b}{2m}.$$« -/
theorem dusena_beta (m k b x v a β : ℝ) (hm : 0 < m) (hk : 0 < k) (hβ : β = b / (2 * m)) :
    m * a + b * v + k * x = 0 ↔ a + 2 * β * v + om k m ^ 2 * x = 0 := by
  rw [om_sq hk hm, hβ]
  have e : a + 2 * (b / (2 * m)) * v + k / m * x = (m * a + b * v + k * x) / m := by field_simp
  rw [e, div_eq_zero_iff]; simp [hm.ne']

example := dusena_beta 1 2 3 1 1 (-5) (3 / (2 * 1)) (by norm_num) (by norm_num) rfl

/-- Odvod kompleksne eksponentne funkcije realnega časa.
pomozno -/
theorem odvod_cexp (l : ℂ) (t : ℝ) : HasDerivAt (fun t : ℝ => Complex.exp (l * t)) (l * Complex.exp (l * t)) t := by
  have := ((hasDerivAt_id (t : ℂ)).const_mul l).cexp.comp_ofReal
  simpa [mul_comm] using this
/-- Nastavek e^{λt} reši enačbo natanko tedaj, ko λ reši karakteristično enačbo.
pomozno -/
theorem nastavek (β w₀ : ℝ) (l : ℂ) : (∀ t, deriv (deriv fun t : ℝ => Complex.exp (l * t)) t +
    2 * β * deriv (fun t : ℝ => Complex.exp (l * t)) t + w₀ ^ 2 * Complex.exp (l * t) = 0) ↔ l ^ 2 + 2 * β * l + w₀ ^ 2 = 0 := by
  have e1 : deriv (fun t : ℝ => Complex.exp (l * t)) = fun t : ℝ => l * Complex.exp (l * t) := funext fun t => (odvod_cexp l t).deriv
  have e2 : ∀ t, deriv (fun t : ℝ => l * Complex.exp (l * t)) t = l * (l * Complex.exp (l * t)) :=
    fun t => ((odvod_cexp l t).const_mul l).deriv
  simp only [e1, e2]
  constructor
  · intro h; have := h 0; simp at this; linear_combination this
  · intro h t; linear_combination Complex.exp (l * t) * h
/-- Koreni karakteristične enačbe; s je kvadratni koren iz β² − ω₀² (pri šibkem dušenju kompleksen).
pomozno -/
theorem kar_koreni (β w₀ : ℝ) (l s : ℂ) (hs : s ^ 2 = β ^ 2 - w₀ ^ 2) : l ^ 2 + 2 * β * l + w₀ ^ 2 = 0 ↔ l = -β + s ∨ l = -β - s := by
  have e : l ^ 2 + 2 * β * l + w₀ ^ 2 = (l - (-β + s)) * (l - (-β - s)) := by linear_combination hs
  rw [e, mul_eq_zero, sub_eq_zero, sub_eq_zero]

/-- Razlaga 7: e^{λt} (λ sme biti kompleksen) reši enačbo dušenega nihanja natanko tedaj, ko je λ² + 2βλ + ω₀² = 0, torej λ = −β ± s
z s² = β² − ω₀².
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#karakteristicna-enacba
besedilo: »Nastavek $x = e^{\lambda t}$ da karakteristično enačbo $\lambda^2 + 2\beta\lambda + \omega_0^2 = 0$ s koreni $\lambda = -\beta \pm \sqrt{\beta^2 - \omega_0^2}$.« -/
theorem karakteristicna_enacba (β w₀ : ℝ) (l s : ℂ) (hs : s ^ 2 = β ^ 2 - w₀ ^ 2) :
    ((∀ t, deriv (deriv fun t : ℝ => Complex.exp (l * t)) t + 2 * β * deriv (fun t : ℝ => Complex.exp (l * t)) t +
      w₀ ^ 2 * Complex.exp (l * t) = 0) ↔ l ^ 2 + 2 * β * l + w₀ ^ 2 = 0) ∧
      (l ^ 2 + 2 * β * l + w₀ ^ 2 = 0 ↔ l = -β + s ∨ l = -β - s) := ⟨nastavek β w₀ l, kar_koreni β w₀ l s hs⟩

example := karakteristicna_enacba 3 5 (-3 + 4 * Complex.I) (4 * Complex.I) (by rw [mul_pow, Complex.I_sq]; push_cast; norm_num)

/-- Šibko dušeno nihanje kot x₀ e^{−βt} cos(ω t + δ).
pomozno -/
theorem sibko_cos {β w₀ : ℝ} {x v a : ℝ → ℝ} (hw : β ^ 2 < w₀ ^ 2) (h : DusEn β w₀ x v a) :
    ∃ A δ, 0 ≤ A ∧ ∀ t, x t = A * exp (-(β * t)) * cos (√(w₀ ^ 2 - β ^ 2) * t + δ) := by
  obtain ⟨δ, h1, h2⟩ := polarno (x 0) (-((v 0 + β * x 0) / √(w₀ ^ 2 - β ^ 2)))
  refine ⟨_, δ, Real.sqrt_nonneg (x 0 ^ 2 + (-((v 0 + β * x 0) / √(w₀ ^ 2 - β ^ 2))) ^ 2), fun t => ?_⟩
  have e := sibko hw h t
  rw [e, cos_add]
  generalize √(x 0 ^ 2 + (-((v 0 + β * x 0) / √(w₀ ^ 2 - β ^ 2))) ^ 2) = A at *
  linear_combination exp (-(β * t)) * (sin (√(w₀ ^ 2 - β ^ 2) * t) * h2 - cos (√(w₀ ^ 2 - β ^ 2) * t) * h1)
/-- Zgled dušenega gibanja: e^{−βt} cos(ω t).
pomozno -/
theorem dus_prica (β w : ℝ) : (∀ t, HasDerivAt (fun t => exp (-β * t) * cos (w * t)) (exp (-β * t) * (-β * cos (w * t) - w * sin (w * t))) t) ∧
    ∀ t, HasDerivAt (fun t => exp (-β * t) * (-β * cos (w * t) - w * sin (w * t)))
      (exp (-β * t) * ((β ^ 2 - w ^ 2) * cos (w * t) + 2 * β * w * sin (w * t))) t :=
  ⟨fun t => ((odvod_exp (-β) t).mul (odvod_cos w t)).congr_deriv (by ring),
    fun t => ((odvod_exp (-β) t).mul (((odvod_cos w t).const_mul (-β)).sub ((odvod_sin w t).const_mul w))).congr_deriv
      (by simp only [Pi.sub_apply]; ring)⟩
/-- pomozno -/
theorem prica35 : DusEn 3 5 (fun t => exp (-3 * t) * cos (4 * t)) (fun t => exp (-3 * t) * (-3 * cos (4 * t) - 4 * sin (4 * t)))
    (fun t => exp (-3 * t) * ((3 ^ 2 - 4 ^ 2) * cos (4 * t) + 2 * 3 * 4 * sin (4 * t))) :=
  ⟨(dus_prica 3 4).1, (dus_prica 3 4).2, fun t => by ring⟩
/-- Kritično: (1 + t) e^{−t}.
pomozno -/
theorem prica11 : DusEn 1 1 (fun t => (1 + t) * exp (-1 * t)) (fun t => -t * exp (-1 * t)) (fun t => (t - 1) * exp (-1 * t)) :=
  ⟨fun t => (((hasDerivAt_id' t).const_add 1).mul (odvod_exp (-1) t)).congr_deriv (by ring),
    fun t => ((hasDerivAt_id' t).neg.mul (odvod_exp (-1) t)).congr_deriv (by simp only [Pi.neg_apply]; ring), fun t => by ring⟩
/-- Nadkritično: β = 5, ω₀ = 4.
pomozno -/
theorem prica54 : DusEn 5 4 (fun t => 4 * exp (-2 * t) - exp (-8 * t)) (fun t => -8 * exp (-2 * t) + 8 * exp (-8 * t))
    (fun t => 16 * exp (-2 * t) - 64 * exp (-8 * t)) :=
  ⟨fun t => (((odvod_exp (-2) t).const_mul 4).sub (odvod_exp (-8) t)).congr_deriv (by ring),
    fun t => (((odvod_exp (-2) t).const_mul (-8)).add ((odvod_exp (-8) t).const_mul 8)).congr_deriv (by ring), fun t => by ring⟩

/-- Razlaga 7, šibko dušenje: vsaka rešitev ima obliko x₀ e^{−βt} cos(ω t + δ) z ω = √(ω₀² − β²) > 0; amplituda x₀ e^{−βt} pojema
eksponentno, energija k·(amplituda)²/2 pa kot e^{−2βt}.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#sibko-dusenje
besedilo: »**šibko dušenje** ($\beta < \omega_0$): $x(t) = x_0\,e^{-\beta t}\cos(\omega t + \delta)$ z $\omega = \sqrt{\omega_0^2 - \beta^2}$; amplituda eksponentno pojema, energija pa kot $e^{-2\beta t}$;« -/
theorem sibko_dusenje (β w₀ k : ℝ) (x v a : ℝ → ℝ) (hβ : 0 < β) (hw : β < w₀) (h : DusEn β w₀ x v a) :
    0 < √(w₀ ^ 2 - β ^ 2) ∧ ∃ A δ, 0 ≤ A ∧ (∀ t, x t = A * exp (-(β * t)) * cos (√(w₀ ^ 2 - β ^ 2) * t + δ)) ∧
      Tendsto (fun t => A * exp (-(β * t))) atTop (𝓝 0) ∧
      ∀ t, 1 / 2 * k * (A * exp (-(β * t))) ^ 2 = 1 / 2 * k * A ^ 2 * exp (-(2 * β * t)) := by
  obtain ⟨A, δ, h0, h1⟩ := sibko_cos (by gcongr) h
  refine ⟨Real.sqrt_pos.2 (by nlinarith), A, δ, h0, h1, by simpa using (exp_nic hβ).const_mul A, fun t => ?_⟩
  rw [mul_pow, ← exp_nat_mul]; push_cast; ring_nf

example := sibko_dusenje 3 5 1 _ _ _ (by norm_num) (by norm_num) prica35

/-- Eksponentna hitrost pojemanja najpočasnejšega člena rešitve: β pri šibkem in kritičnem dušenju (faktor e^{−βt}), β − √(β² − ω₀²)
pri nadkritičnem. -/
noncomputable def poj (β w₀ : ℝ) : ℝ := if β ≤ w₀ then β else β - √(β ^ 2 - w₀ ^ 2)

/-- Kritično gibanje pojema hitreje od vsake eksponentne funkcije e^{−pt} s p < β.
pomozno -/
theorem krit_hitreje {β p : ℝ} {x v a : ℝ → ℝ} (hp : p < β) (h : DusEn β β x v a) : x =o[atTop] fun t => exp (-(p * t)) := by
  rw [Asymptotics.isLittleO_iff_tendsto fun t ht => absurd ht (exp_pos _).ne']
  have := ((exp_nic (sub_pos.2 hp)).const_mul (x 0)).add ((t_exp_nic (sub_pos.2 hp)).const_mul (v 0 + β * x 0))
  simp only [mul_zero, add_zero] at this
  refine this.congr fun t => ?_
  have e : exp (-(β * t)) = exp (-((β - p) * t)) * exp (-(p * t)) := by rw [← exp_add]; ring_nf
  rw [kriticno h t, e, eq_div_iff (exp_pos _).ne']; ring
/-- Pri vsakem dušenju obstaja gibanje, ki ne pojema hitreje od e^{−pt}, p = `poj`.
pomozno -/
theorem poj_dosezen {β w₀ : ℝ} (hw : 0 < w₀) (hβ : 0 < β) : ∃ y u b, DusEn β w₀ y u b ∧ ¬ y =o[atTop] fun t => exp (-(poj β w₀ * t)) := by
  rcases lt_or_ge β w₀ with hh | hh
  · have hs : 0 < √(w₀ ^ 2 - β ^ 2) := Real.sqrt_pos.2 (by nlinarith)
    have hs2 : √(w₀ ^ 2 - β ^ 2) ^ 2 = w₀ ^ 2 - β ^ 2 := Real.sq_sqrt (by nlinarith)
    generalize √(w₀ ^ 2 - β ^ 2) = w at *
    refine ⟨_, _, _, ⟨(dus_prica β w).1, (dus_prica β w).2, fun t => by linear_combination (-(exp (-β * t) * cos (w * t))) * hs2⟩, fun ho => ?_⟩
    have hT : Tendsto (fun n : ℕ => (n : ℝ) * (2 * π / w)) atTop atTop := tendsto_natCast_atTop_atTop.atTop_mul_const (by positivity)
    obtain ⟨n, hn⟩ := (hT.eventually (ho.bound (show (0 : ℝ) < 1 / 2 by norm_num))).exists
    have e : w * ((n : ℝ) * (2 * π / w)) = n * (2 * π) := by field_simp
    rw [e, cos_nat_mul_two_pi, mul_one, poj, ite_eq_left hh.le, ← neg_mul, Real.norm_of_nonneg (exp_pos _).le] at hn
    linarith [exp_pos (-β * ((n : ℝ) * (2 * π / w)))]
  · have hs2 : √(β ^ 2 - w₀ ^ 2) ^ 2 = β ^ 2 - w₀ ^ 2 := Real.sq_sqrt (by nlinarith)
    have e : poj β w₀ = β - √(β ^ 2 - w₀ ^ 2) := by
      rw [poj]; split_ifs with h1
      · rw [le_antisymm h1 hh]; simp
      · rfl
    rw [e]
    generalize √(β ^ 2 - w₀ ^ 2) = s at *
    refine ⟨fun t => exp (-(β - s) * t), fun t => -(β - s) * exp (-(β - s) * t), fun t => -(β - s) * (-(β - s) * exp (-(β - s) * t)),
      ⟨fun t => odvod_exp _ t, fun t => (odvod_exp _ t).const_mul _, fun t => by linear_combination exp (-(β - s) * t) * hs2⟩, fun ho => ?_⟩
    obtain ⟨t, ht⟩ := (ho.bound (show (0 : ℝ) < 1 / 2 by norm_num)).exists
    rw [← neg_mul, Real.norm_of_nonneg (exp_pos _).le] at ht
    linarith [exp_pos (-(β - s) * t)]

/-- Razlaga 7, kritično dušenje: telo se vrača v ravnovesno lego in gre skozi njo največ enkrat (ne niha). Pri vsakem drugem dušenju β z istim ω₀
je hitrost pojemanja p = `poj` manjša: kritično gibanje pojema hitreje od e^{−pt}, pri dušenju β pa obstaja gibanje, ki od e^{−pt} ne pojema hitreje.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#kriticno-dusenje
besedilo: »**kritično dušenje** ($\beta = \omega_0$): telo se najhitreje vrne v ravnovesno lego brez nihanja;« -/
theorem kriticno_dusenje (w₀ : ℝ) (x v a : ℝ → ℝ) (hw : 0 < w₀) (h : DusEn w₀ w₀ x v a) (h0 : x 0 ≠ 0 ∨ v 0 ≠ 0) :
    Tendsto x atTop (𝓝 0) ∧ (∀ s t, x s = 0 → x t = 0 → s = t) ∧ ∀ β, 0 < β → β ≠ w₀ → poj β w₀ < poj w₀ w₀ ∧
      x =o[atTop] (fun t => exp (-(poj β w₀ * t))) ∧ ∃ y u b, DusEn β w₀ y u b ∧ ¬ y =o[atTop] fun t => exp (-(poj β w₀ * t)) := by
  refine ⟨v_nic hw hw h, fun s t hs ht => krit_nicla h h0 hs ht, fun β hβ hne => ?_⟩
  have e : poj w₀ w₀ = w₀ := by simp [poj]
  suffices hp : poj β w₀ < w₀ from ⟨by rwa [e], krit_hitreje hp h, poj_dosezen hw hβ⟩
  rw [poj]
  split_ifs with hh
  · exact lt_of_le_of_ne hh hne
  · exact (korena hw (not_le.1 hh)).2.1

example := (kriticno_dusenje 1 _ _ _ (by norm_num) prica11 (Or.inl (by simp))).2.2 2 (by norm_num) (by norm_num)
example := (kriticno_dusenje 1 _ _ _ (by norm_num) prica11 (Or.inl (by simp))).2.1 (-1) (-1) (by simp) (by simp)

/-- Razlaga 7, nadkritično dušenje: telo se vrača v ravnovesno lego, gre skozi njo največ enkrat (ne niha). Če je v₀ ≠ −q x₀,
q = β + √(β² − ω₀²) (rešitev vsebuje počasnejši člen), pojema počasneje kot vsako kritično gibanje z istim ω₀.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#nadkriticno-dusenje
besedilo: »**nadkritično dušenje** ($\beta > \omega_0$): telo se počasi, brez nihanja, plazi v ravnovesno lego.« -/
theorem nadkriticno_dusenje (β w₀ : ℝ) (x v a : ℝ → ℝ) (hw : 0 < w₀) (hβ : w₀ < β) (h : DusEn β w₀ x v a) (h0 : x 0 ≠ 0 ∨ v 0 ≠ 0) :
    Tendsto x atTop (𝓝 0) ∧ (∀ s t, x s = 0 → x t = 0 → s = t) ∧ poj β w₀ < poj w₀ w₀ ∧
      (v 0 + (β + √(β ^ 2 - w₀ ^ 2)) * x 0 ≠ 0 → ∀ y u b, DusEn w₀ w₀ y u b → y =o[atTop] x) := by
  obtain ⟨-, h2, h3, h4, h5⟩ := korena hw hβ
  refine ⟨v_nic (hw.trans hβ) hw h, fun s t hs ht => nad_nicla h3 h4 h5 h h0 hs ht, ?_, fun hC y u b hy => (krit_hitreje h2 hy).trans_isBigO ?_⟩
  · rw [poj, poj]; simpa [not_le.2 hβ] using h2
  · generalize β - √(β ^ 2 - w₀ ^ 2) = p at *
    generalize β + √(β ^ 2 - w₀ ^ 2) = q at *
    have hd : 0 < q - p := sub_pos.2 h3
    have ht : Tendsto (fun t => x t / exp (-(p * t))) atTop (𝓝 ((v 0 + q * x 0) / (q - p))) := by
      have := ((exp_nic hd).const_mul ((v 0 + p * x 0) / (q - p))).const_sub ((v 0 + q * x 0) / (q - p))
      rw [mul_zero, sub_zero] at this
      refine this.congr fun t => ?_
      have e : exp (-(q * t)) = exp (-((q - p) * t)) * exp (-(p * t)) := by rw [← exp_add]; ring_nf
      rw [nadkriticno h3 h4 h5 h t, e, eq_div_iff (exp_pos _).ne']; ring
    exact Asymptotics.isBigO_of_div_tendsto_nhds_of_ne_zero ht (div_ne_zero hC hd.ne')

example := (nadkriticno_dusenje 5 4 _ _ _ (by norm_num) (by norm_num) prica54 (Or.inl (by norm_num))).2.1
  (log (1 / 4) / 6) (log (1 / 4) / 6)
example := (nadkriticno_dusenje 5 4 _ _ _ (by norm_num) (by norm_num) prica54 (Or.inl (by norm_num))).2.2.2 (by
  have : √((5 : ℝ) ^ 2 - 4 ^ 2) = 3 := koren_je (by norm_num) (by norm_num)
  rw [this]; norm_num)

/-- Razlaga 7: amplituda x₀ e^{−βt} pade na polovico natanko po ln 2/β; frekvenca ω = √(ω₀² − β²) se od ω₀ relativno razlikuje za največ
(β/ω₀)²; odvod energije je moč upora F_u v = −b v² ≤ 0.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#razpolovni-cas
besedilo: »Pri šibkem dušenju se amplituda v času $t_{1/2} = \ln 2/\beta$ razpolovi. Ker je navadno $\beta \ll \omega_0$, se krožna frekvenca zaradi dušenja skoraj ne spremeni. Energija vedno pojema, ker je moč sile upora $\dot{W} = F_uv = -bv^2 \le 0$.« -/
theorem razpolovni_cas (β w₀ A T m k b : ℝ) (x v a : ℝ → ℝ) (hA : 0 < A) (hβ : 0 < β) (hw : β < w₀) (h : Duseno m k b x v a) :
    (A * exp (-(β * T)) = A / 2 ↔ T = log 2 / β) ∧ √(w₀ ^ 2 - β ^ 2) < w₀ ∧ (w₀ - √(w₀ ^ 2 - β ^ 2)) / w₀ ≤ (β / w₀) ^ 2 ∧
      (∀ t, HasDerivAt (fun t => 1 / 2 * m * v t ^ 2 + 1 / 2 * k * x t ^ 2) (-b * v t * v t) t ∧ -b * v t * v t = -b * v t ^ 2) ∧
      (0 ≤ b → ∀ t, -b * v t ^ 2 ≤ 0) := by
  have h0 : 0 < w₀ := hβ.trans hw
  have hs : 0 ≤ √(w₀ ^ 2 - β ^ 2) := Real.sqrt_nonneg _
  have hs2 : √(w₀ ^ 2 - β ^ 2) ^ 2 = w₀ ^ 2 - β ^ 2 := Real.sq_sqrt (by nlinarith)
  have hl : √(w₀ ^ 2 - β ^ 2) < w₀ := lt_of_pow_lt_pow_left₀ 2 h0.le (by rw [hs2]; nlinarith)
  refine ⟨?_, hl, ?_, fun t => ⟨?_, by ring⟩, fun hb t => ?_⟩
  · rw [div_eq_mul_one_div A 2, mul_right_inj' hA.ne', ← exp_log (show (0 : ℝ) < 1 / 2 by norm_num), exp_eq_exp, one_div, log_inv,
      neg_inj, eq_div_iff hβ.ne', mul_comm]
  · rw [div_pow, div_le_div_iff₀ h0 (by positivity)]
    generalize √(w₀ ^ 2 - β ^ 2) = s at *
    have : 0 ≤ w₀ * (s * (w₀ - s)) := mul_nonneg h0.le (mul_nonneg hs (by linarith))
    nlinarith
  · exact (((h.hv t).pow 2).const_mul (1 / 2 * m)).add (((h.hx t).pow 2).const_mul (1 / 2 * k)) |>.congr_deriv
      (by push_cast; linear_combination v t * h.N t)
  · have : 0 ≤ b * v t ^ 2 := by positivity
    linarith

/-- pomozno -/
theorem prica_dus : Duseno 1 25 6 (fun t => exp (-3 * t) * cos (4 * t)) (fun t => exp (-3 * t) * (-3 * cos (4 * t) - 4 * sin (4 * t)))
    (fun t => exp (-3 * t) * ((3 ^ 2 - 4 ^ 2) * cos (4 * t) + 2 * 3 * 4 * sin (4 * t))) :=
  ⟨(dus_prica 3 4).1, (dus_prica 3 4).2, fun t => by ring⟩

example := (razpolovni_cas 3 5 1 1 1 25 6 _ _ _ (by norm_num) (by norm_num) (by norm_num) prica_dus).2.2.2.2 (by norm_num) 0

/-- Amplituda vsiljenega nihanja po obrazcu lekcije. -/
noncomputable def vamp (F m β w₀ w : ℝ) : ℝ := F / m / √((w₀ ^ 2 - w ^ 2) ^ 2 + 4 * β ^ 2 * w ^ 2)
/-- pomozno -/
theorem ust_vamp {m k b F w : ℝ} (hm : 0 < m) (hk : 0 < k) : ust m k b F w = vamp F m (b / (2 * m)) (om k m) w := by
  have e : im m k b w = m ^ 2 * (((om k m) ^ 2 - w ^ 2) ^ 2 + 4 * (b / (2 * m)) ^ 2 * w ^ 2) := by
    rw [im, om_sq hk hm]; field_simp; ring
  rw [ust, vamp, e, Real.sqrt_mul (by positivity), Real.sqrt_sq hm.le, div_div]

/-- Razlaga 8: vsako gibanje dušenega oscilatorja pod silo F₀ cos(ω t) se približa nihanju s krožno frekvenco sile in amplitudo iz
obrazca.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#vsiljeno-nihanje
besedilo: »$$x_0(\omega_v) = \frac{F_0/m}{\sqrt{(\omega_0^2 - \omega_v^2)^2 + 4\beta^2\omega_v^2}}.$$« -/
theorem vsiljeno_nihanje (m k b F w : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (hb : 0 < b) (hF : 0 < F) (hw : 0 < w)
    (h : Vsiljeno m k b F w x v a) :
    ∃ φ, Tendsto (fun t => x t - F / m / √((om k m ^ 2 - w ^ 2) ^ 2 + 4 * (b / (2 * m)) ^ 2 * w ^ 2) * cos (w * t - φ)) atTop (𝓝 0) ∧
      Najv (fun t => F / m / √((om k m ^ 2 - w ^ 2) ^ 2 + 4 * (b / (2 * m)) ^ 2 * w ^ 2) * cos (w * t - φ))
        (F / m / √((om k m ^ 2 - w ^ 2) ^ 2 + 4 * (b / (2 * m)) ^ 2 * w ^ 2)) := by
  obtain ⟨φ, -, -, -, hφ⟩ := ux_faza (m := m) (k := k) (F := F) hb hw
  refine ⟨φ, ?_, ?_⟩
  · have := v_nic (by positivity) (om_poz hk hm) (dus_en hm hk (razlika h (u_resitev hb hw)))
    simp only [hφ, ust_vamp hm hk] at this
    exact this
  · have hP : 0 ≤ F / m / √((om k m ^ 2 - w ^ 2) ^ 2 + 4 * (b / (2 * m)) ^ 2 * w ^ 2) := by positivity
    exact (najvecje (δ := -φ) hP hw (fun t => by rw [← sub_eq_add_neg]) (fun _ => rfl) (fun _ => rfl)).1

example := vsiljeno_nihanje 1 1 1 1 1 _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (u_resitev (by norm_num) (by norm_num))

/-- pomozno -/
theorem imen {β w₀ w : ℝ} : (w₀ ^ 2 - w ^ 2) ^ 2 + 4 * β ^ 2 * w ^ 2 = 4 * β ^ 2 * (w₀ ^ 2 - β ^ 2) + (w ^ 2 - (w₀ ^ 2 - 2 * β ^ 2)) ^ 2 := by ring

/-- Razlaga 8: pri β < ω₀/√2 je amplituda vsiljenega nihanja največja natanko pri ω_v = √(ω₀² − 2β²), ta je pod ω₀ za največ 2β²/ω₀
(blizu ω₀ pri šibkem dušenju), najvišja vrednost pa je pri šibkejšem dušenju večja.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#resonanca
besedilo: »Če je $\beta < \omega_0/\sqrt{2}$, je amplituda največja pri $\omega_v = \sqrt{\omega_0^2 - 2\beta^2}$, torej blizu $\omega_0$ (**resonanca**), in tem večja, čim šibkejše je dušenje.« -/
theorem resonanca (F m β β' w₀ : ℝ) (hF : 0 < F) (hm : 0 < m) (hβ : 0 < β) (hw₀ : 0 < w₀) (h : β < w₀ / √2) (hβ' : 0 < β') (hb : β' < β) :
    (∀ w, 0 < w → vamp F m β w₀ w ≤ vamp F m β w₀ (√(w₀ ^ 2 - 2 * β ^ 2)) ∧
      (vamp F m β w₀ w = vamp F m β w₀ (√(w₀ ^ 2 - 2 * β ^ 2)) → w = √(w₀ ^ 2 - 2 * β ^ 2))) ∧
      0 < √(w₀ ^ 2 - 2 * β ^ 2) ∧ √(w₀ ^ 2 - 2 * β ^ 2) < w₀ ∧ w₀ - √(w₀ ^ 2 - 2 * β ^ 2) ≤ 2 * β ^ 2 / w₀ ∧
      vamp F m β w₀ (√(w₀ ^ 2 - 2 * β ^ 2)) < vamp F m β' w₀ (√(w₀ ^ 2 - 2 * β' ^ 2)) := by
  have h2 : 2 * β ^ 2 < w₀ ^ 2 := by
    rw [lt_div_iff₀ (by positivity)] at h
    have := pow_lt_pow_left₀ h (by positivity) two_ne_zero
    rw [mul_pow, Real.sq_sqrt (by norm_num)] at this; linarith
  have h2' : 2 * β' ^ 2 < w₀ ^ 2 := by nlinarith
  have hs : ∀ γ : ℝ, 2 * γ ^ 2 < w₀ ^ 2 → √(w₀ ^ 2 - 2 * γ ^ 2) ^ 2 = w₀ ^ 2 - 2 * γ ^ 2 := fun γ hγ => Real.sq_sqrt (by linarith)
  have hv : ∀ γ : ℝ, 2 * γ ^ 2 < w₀ ^ 2 → vamp F m γ w₀ (√(w₀ ^ 2 - 2 * γ ^ 2)) = F / m / √(4 * γ ^ 2 * (w₀ ^ 2 - γ ^ 2)) := fun γ hγ => by
    rw [vamp, imen, hs γ hγ, sub_self]; simp
  have hFm : 0 < F / m := by positivity
  have p1 : 0 < 4 * β ^ 2 * (w₀ ^ 2 - β ^ 2) := mul_pos (by positivity) (by nlinarith)
  have hr : 0 < √(w₀ ^ 2 - 2 * β ^ 2) := Real.sqrt_pos.2 (by linarith)
  have hr2 := hs β h2
  have hr3 : √(w₀ ^ 2 - 2 * β ^ 2) < w₀ := lt_of_pow_lt_pow_left₀ 2 hw₀.le (by rw [hr2]; nlinarith)
  refine ⟨fun w hw => ⟨?_, fun e => ?_⟩, hr, hr3, ?_, ?_⟩
  · rw [hv β h2, vamp, imen]
    have : 0 ≤ (w ^ 2 - (w₀ ^ 2 - 2 * β ^ 2)) ^ 2 := sq_nonneg _
    gcongr; linarith
  · rw [hv β h2, vamp, imen] at e
    have p2 : 0 < 4 * β ^ 2 * (w₀ ^ 2 - β ^ 2) + (w ^ 2 - (w₀ ^ 2 - 2 * β ^ 2)) ^ 2 := by positivity
    have q1 := Real.sqrt_pos.2 p1; have q2 := Real.sqrt_pos.2 p2
    rw [div_eq_div_iff q2.ne' q1.ne'] at e
    have e := (Real.sqrt_inj p1.le p2.le).1 (mul_left_cancel₀ hFm.ne' e)
    have e : w ^ 2 - (w₀ ^ 2 - 2 * β ^ 2) = 0 := pow_eq_zero_iff two_ne_zero |>.1 (by linarith)
    rw [show w₀ ^ 2 - 2 * β ^ 2 = w ^ 2 by linarith, Real.sqrt_sq hw.le]
  · rw [le_div_iff₀ hw₀]
    generalize √(w₀ ^ 2 - 2 * β ^ 2) = r at *
    nlinarith
  · rw [hv β h2, hv β' h2']
    have p3 : 0 < 4 * β' ^ 2 * (w₀ ^ 2 - β' ^ 2) := mul_pos (by positivity) (by nlinarith)
    have hq : β' ^ 2 < β ^ 2 := by gcongr
    have : √(4 * β' ^ 2 * (w₀ ^ 2 - β' ^ 2)) < √(4 * β ^ 2 * (w₀ ^ 2 - β ^ 2)) := by
      refine Real.sqrt_lt_sqrt p3.le ?_
      nlinarith [mul_pos (sub_pos.2 hq) (show 0 < w₀ ^ 2 - β ^ 2 - β' ^ 2 by linarith)]
    have := Real.sqrt_pos.2 p3
    gcongr

/-- pomozno -/
theorem res_pogoj : (1 : ℝ) < 3 / √2 := by
  rw [lt_div_iff₀ (by positivity), one_mul]; exact (Real.sqrt_lt' (by norm_num)).2 (by norm_num)

example := (resonanca 1 1 1 0.5 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num) res_pogoj (by norm_num) (by norm_num)).1 1
  (by norm_num)
example := ((resonanca 1 1 1 0.5 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num) res_pogoj (by norm_num) (by norm_num)).1 _
  (Real.sqrt_pos.2 (by norm_num))).2 rfl

/-! ## Rešeni primeri -/

/-- Primer 1, obrazci: nihajni čas, frekvenca, največja hitrost in največji pospešek gibanja z amplitudo x₀.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#primer1-obrazci
besedilo: »$\omega_0 = \sqrt{k/m}$, $t_0 = 2\pi/\omega_0$, $\nu = 1/t_0$, $v_{\max} = \omega_0 x_0$, $a_{\max} = \omega_0^2 x_0$« -/
theorem primer1_obrazci (m k A T ν V B : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (hA : 0 < A) (h : Izpust m k A x v a T V B)
    (hν : ν = 1 / T) : om k m = √(k / m) ∧ T = 2 * π / om k m ∧ ν = 1 / T ∧ V = om k m * A ∧ B = om k m ^ 2 * A :=
  ⟨rfl, (izpust hm hk hA h).1, hν, (izpust hm hk hA h).2.1, (izpust hm hk hA h).2.2.1⟩

example := primer1_obrazci 1 4 1 _ _ _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) (prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)) rfl

/-- pomozno -/
theorem om_p1 : om 40 0.25 = √160 ∧ 12.649 < √(160 : ℝ) ∧ √(160 : ℝ) < 12.6492 :=
  ⟨by rw [om]; norm_num, koren_med (by norm_num) (by norm_num) (by norm_num)⟩
/-- pomozno -/
theorem p1 {x v a : ℝ → ℝ} {T V B : ℝ} (h : Izpust 0.25 40 (4.0 * cm) x v a T V B) :
    T = 2 * π / √160 ∧ V = √160 * 0.040 ∧ B = 160 * 0.040 ∧ (0.4965 < T ∧ T < 0.4969) := by
  obtain ⟨h1, h2, h3, -⟩ := izpust (by norm_num) (by norm_num) (by norm_num [cm]) h
  have e : (4.0 * cm : ℝ) = 0.040 := by norm_num [cm]
  rw [om_p1.1] at h1 h2 h3
  rw [Real.sq_sqrt (by norm_num)] at h3
  rw [e] at h2 h3
  refine ⟨h1, h2, h3, ?_⟩
  rw [h1]; exact T_med (by norm_num) om_p1.2.1 om_p1.2.2 (by norm_num) (by norm_num)

/-- Primer 1, korak 1: ω₀ = √(40/0,25) = √160 ≈ 12,6 s⁻¹.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#primer1-omega
besedilo: »$\omega_0 = \sqrt{40\,\mathrm{N/m} / 0{,}25\,\mathrm{kg}} = \sqrt{160}\,\mathrm{s^{-1}} \approx 12{,}6\,\mathrm{s^{-1}}$.« -/
theorem primer1_omega : om 40 0.25 = √(40 / 0.25) ∧ √(40 / 0.25) = √(160 : ℝ) ∧ |√(160 : ℝ) - 12.6| < 0.05 := by
  obtain ⟨h1, h2, h3⟩ := om_p1
  exact ⟨rfl, h1, med (by linarith) (by linarith)⟩

/-- Primer 1, korak 2: utež (0,25 kg, 40 N/m, spuščena iz 4,0 cm) ima nihajni čas ≈ 0,497 s in frekvenco ≈ 2,01 Hz.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#primer1-nihajni-cas
besedilo: »$t_0 = 2\pi/12{,}65\,\mathrm{s^{-1}} \approx 0{,}497\,\mathrm{s}$, $\nu = 1/t_0 \approx 2{,}01\,\mathrm{Hz}$.« -/
theorem primer1_nihajni_cas (x v a : ℝ → ℝ) (T V B ν : ℝ) (h : Izpust 0.25 40 (4.0 * cm) x v a T V B) (hν : ν = 1 / T) :
    |√(160 : ℝ) - 12.65| < 0.005 ∧ |T - 0.497| < 0.0005 ∧ |ν - 2.01| < 0.005 := by
  obtain ⟨-, -, -, h1, h2⟩ := p1 h
  obtain ⟨-, h3, h4⟩ := om_p1
  refine ⟨med (by linarith) (by linarith), med (by linarith) (by linarith), ?_⟩
  rw [hν]
  refine med ?_ ?_
  · rw [lt_div_iff₀ (by linarith)]; linarith
  · rw [div_lt_iff₀ (by linarith)]; linarith
example := primer1_nihajni_cas _ _ _ _ _ _ _ (prica 0.25 40 (4.0 * cm) (by norm_num) (by norm_num) (by norm_num [cm])) rfl

/-- Primer 1, korak 3: največja hitrost ≈ 0,506 m/s.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#primer1-hitrost
besedilo: »$v_{\max} = 12{,}65\,\mathrm{s^{-1}} \cdot 0{,}040\,\mathrm{m} \approx 0{,}506\,\mathrm{m/s}$.« -/
theorem primer1_hitrost (x v a : ℝ → ℝ) (T V B : ℝ) (h : Izpust 0.25 40 (4.0 * cm) x v a T V B) :
    V = √160 * 0.040 ∧ |V - 0.506| < 0.0005 ∧ (∀ t, |v t| = V ↔ x t = 0) := by
  obtain ⟨-, h1, -⟩ := p1 h
  obtain ⟨h0, h3, h4⟩ := om_p1
  obtain ⟨-, e, -, hx⟩ := izpust (by norm_num) (by norm_num) (by norm_num [cm]) h
  refine ⟨h1, by rw [h1]; exact med (by linarith) (by linarith), fun t => ?_⟩
  rw [e]; exact (lege (by norm_num) (by norm_num) h.niha hx (by norm_num [cm]) t).1
example := primer1_hitrost _ _ _ _ _ _ (prica 0.25 40 (4.0 * cm) (by norm_num) (by norm_num) (by norm_num [cm]))

/-- Primer 1, korak 4: največji pospešek je v skrajni legi in je 6,4 m/s².
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#primer1-pospesek
besedilo: »Največji pospešek je v skrajni legi, kjer je sila vzmeti največja: $a_{\max} = 160\,\mathrm{s^{-2}} \cdot 0{,}040\,\mathrm{m} = 6{,}4\,\mathrm{m/s^2}$.« -/
theorem primer1_pospesek (x v a : ℝ → ℝ) (T V B : ℝ) (h : Izpust 0.25 40 (4.0 * cm) x v a T V B) :
    B = 160 * 0.040 ∧ B = 6.4 ∧ ∀ t, |a t| = B ↔ |x t| = 4.0 * cm := by
  obtain ⟨-, -, h1, -⟩ := p1 h
  obtain ⟨-, -, e, hx⟩ := izpust (by norm_num) (by norm_num) (by norm_num [cm]) h
  refine ⟨h1, by rw [h1]; norm_num, fun t => ?_⟩
  rw [e]; exact (lege (by norm_num) (by norm_num) h.niha hx (by norm_num [cm]) t).2.1
example := primer1_pospesek _ _ _ _ _ _ (prica 0.25 40 (4.0 * cm) (by norm_num) (by norm_num) (by norm_num [cm]))

/-- Primer 2, obrazci: majhno nihanje vzdolž loka, m·a = −(m g/l)·x.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#primer2-obrazci
besedilo: »$\omega_0 = \sqrt{g/l}$, $t_0 = 2\pi\sqrt{l/g}$, $v_{\max} = \omega_0 x_0$« -/
theorem primer2_obrazci (m g l A T V B : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hg : 0 < g) (hl : 0 < l) (hA : 0 < A)
    (h : Izpust m (m * g / l) A x v a T V B) :
    om (m * g / l) m = √(g / l) ∧ T = 2 * π * √(l / g) ∧ V = √(g / l) * A := by
  have e : om (m * g / l) m = √(g / l) := by rw [om]; congr 1; field_simp
  have := izpust hm (by positivity) hA h
  rw [e] at this
  refine ⟨e, ?_, this.2.1⟩
  rw [this.1, ← om_T, om]
example := primer2_obrazci 0.1 9.81 1.20 (5.0 * cm) _ _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num [cm])
  (prica 0.1 (0.1 * 9.81 / 1.20) (5.0 * cm) (by norm_num) (by norm_num) (by norm_num [cm]))

/-- pomozno -/
theorem om_p2 : 2.8591 < √(9.81 / 1.20 : ℝ) ∧ √(9.81 / 1.20 : ℝ) < 2.8593 := koren_med (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/
theorem p2 {m T V B : ℝ} {x v a : ℝ → ℝ} (hm : 0 < m) (h : Izpust m (m * 9.81 / 1.20) (5.0 * cm) x v a T V B) :
    T = 2 * π / √(9.81 / 1.20) ∧ V = √(9.81 / 1.20) * 0.050 ∧ 2.1974 < T ∧ T < 2.1977 := by
  obtain ⟨-, h2, h3⟩ := primer2_obrazci m 9.81 1.20 (5.0 * cm) T V B x v a hm (by norm_num) (by norm_num) (by norm_num [cm]) h
  have h2 : T = 2 * π / √(9.81 / 1.20) := by rw [h2, ← om_T, om]
  refine ⟨h2, by rw [h3]; norm_num [cm], ?_⟩
  rw [h2]; exact T_med (by norm_num) om_p2.1 om_p2.2 (by norm_num) (by norm_num)

/-- Primer 2, korak 2: krožna frekvenca nihala z dolžino 1,20 m.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#primer2-omega
besedilo: »$\omega_0 = \sqrt{9{,}81/1{,}20}\,\mathrm{s^{-1}} \approx 2{,}86\,\mathrm{s^{-1}}$.« -/
theorem primer2_omega (m : ℝ) (hm : 0 < m) : om (m * 9.81 / 1.20) m = √(9.81 / 1.20) ∧ |√(9.81 / 1.20 : ℝ) - 2.86| < 0.005 := by
  refine ⟨by rw [om]; congr 1; field_simp, ?_⟩
  exact med (by linarith [om_p2.1]) (by linarith [om_p2.2])
example := primer2_omega 0.1 (by norm_num)

/-- Primer 2, korak 3: nihajni čas ≈ 2,20 s.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#primer2-nihajni-cas
besedilo: »$t_0 = 2\pi/2{,}859\,\mathrm{s^{-1}} \approx 2{,}20\,\mathrm{s}$.« -/
theorem primer2_nihajni_cas (m T V B : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (h : Izpust m (m * 9.81 / 1.20) (5.0 * cm) x v a T V B) :
    T = 2 * π / √(9.81 / 1.20) ∧ |√(9.81 / 1.20 : ℝ) - 2.859| < 0.0005 ∧ |T - 2.20| < 0.005 := by
  obtain ⟨h1, -, h2, h3⟩ := p2 hm h
  exact ⟨h1, med (by linarith [om_p2.1]) (by linarith [om_p2.2]), med (by linarith) (by linarith)⟩
example := primer2_nihajni_cas 0.1 _ _ _ _ _ _ (by norm_num) (prica 0.1 (0.1 * 9.81 / 1.20) (5.0 * cm) (by norm_num) (by norm_num) (by norm_num [cm]))

/-- Primer 2, korak 4: največja hitrost ≈ 0,143 m/s.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#primer2-hitrost
besedilo: »$v_{\max} = 2{,}859\,\mathrm{s^{-1}} \cdot 0{,}050\,\mathrm{m} \approx 0{,}143\,\mathrm{m/s}$.« -/
theorem primer2_hitrost (m T V B : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (h : Izpust m (m * 9.81 / 1.20) (5.0 * cm) x v a T V B) :
    V = √(9.81 / 1.20) * 0.050 ∧ |V - 0.143| < 0.0005 := by
  obtain ⟨-, h1, -⟩ := p2 hm h
  exact ⟨h1, by rw [h1]; exact med (by linarith [om_p2.1]) (by linarith [om_p2.2])⟩
example := primer2_hitrost 0.1 _ _ _ _ _ _ (by norm_num) (prica 0.1 (0.1 * 9.81 / 1.20) (5.0 * cm) (by norm_num) (by norm_num) (by norm_num [cm]))

/-- Primer 2, korak 5: dvig l(1 − cos φ₀) pri φ₀ = 0,050/1,20 je ≈ l φ₀²/2 ≈ 1,04 mm; iz m g h = m v²/2 sledi v ≈ 0,143 m/s.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#primer2-energija
besedilo: »Preizkus z energijo: dvig uteži je $h = l(1 - \cos\varphi_0) \approx l\varphi_0^2/2 \approx 1{,}04\,\mathrm{mm}$, $v = \sqrt{2gh} \approx 0{,}143\,\mathrm{m/s}$. ✓« -/
theorem primer2_energija (m φ h v : ℝ) (hm : 0 < m) (hφ : φ = 0.050 / 1.20) (hh : h = 1.20 * (1 - cos φ)) (hv : 0 ≤ v)
    (hE : m * 9.81 * h = 1 / 2 * m * v ^ 2) :
    |h - 1.20 * φ ^ 2 / 2| < 0.00001 ∧ |h - 0.00104| < 0.000005 ∧ v = √(2 * 9.81 * h) ∧ |v - 0.143| < 0.0005 := by
  have hv2 : v ^ 2 = 2 * 9.81 * h := mul_left_cancel₀ hm.ne' (by linear_combination -2 * hE)
  have b := abs_le.1 (cos_bound (x := φ) (by rw [hφ, abs_of_nonneg] <;> norm_num))
  rw [hφ, abs_of_nonneg (by norm_num)] at b
  rw [hφ] at hh
  have h1 : 0.0010414 < h := by rw [hh]; norm_num at b ⊢; linarith [b.2]
  have h2 : h < 0.001042 := by rw [hh]; norm_num at b ⊢; linarith [b.1]
  have e : v = √(2 * 9.81 * h) := by rw [← hv2, Real.sqrt_sq hv]
  obtain ⟨r1, r2⟩ := koren_med (u := 2 * 9.81 * h) (lo := 0.1427) (hi := 0.1431) (by norm_num) (by linarith) (by linarith)
  refine ⟨?_, med (by linarith) (by linarith), e, by rw [e]; exact med (by linarith) (by linarith)⟩
  rw [hφ]; exact abs_lt.2 ⟨by norm_num; linarith, by norm_num; linarith⟩

/-- pomozno -/
theorem dvig_poz : 0 ≤ (1.20 : ℝ) * (1 - cos (0.050 / 1.20)) := mul_nonneg (by norm_num) (by linarith [cos_le_one (0.050 / 1.20)])
example := primer2_energija 1 _ _ (√(2 * 9.81 * (1.20 * (1 - cos (0.050 / 1.20))))) (by norm_num) rfl rfl (Real.sqrt_nonneg _)
  (by rw [Real.sq_sqrt (mul_nonneg (by norm_num) dvig_poz)]; ring)

/-- pomozno -/
theorem p3 {β : ℝ} (h : 0.10 * exp (-(β * 8.0)) = 0.050) : β = log 2 / 8.0 ∧ 0.08664 < β ∧ β < 0.08665 := by
  have e : exp (-(β * 8.0)) = exp (-log 2) := by rw [exp_neg (log 2), exp_log (by norm_num)]; linarith
  have e := exp_injective e
  have := l2
  refine ⟨by rw [eq_div_iff (by norm_num)]; linarith, by linarith, by linarith⟩
/-- pomozno -/
theorem p3_prica : 0.10 * exp (-(log 2 / 8.0 * 8.0)) = 0.050 := by
  rw [div_mul_cancel₀ _ (by norm_num), exp_neg, exp_log (by norm_num)]; norm_num

/-- Primer 3, obrazci: energija v skrajni legi je k x₀²/2; dušenje je kritično (dvojni koren) natanko pri β = ω₀.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#primer3-obrazci
besedilo: »kritično dušenje pri $\beta = \omega_0$« -/
theorem primer3_obrazci (β w₀ : ℝ) (hβ : 0 < β) (hw : 0 < w₀) :
    (∃! l : ℂ, l ^ 2 + 2 * β * l + w₀ ^ 2 = 0) ↔ β = w₀ := by
  obtain ⟨s, hs⟩ := IsAlgClosed.exists_pow_nat_eq ((β : ℂ) ^ 2 - w₀ ^ 2) two_pos
  constructor
  · rintro ⟨l, -, hu⟩
    have a1 := hu _ ((kar_koreni β w₀ _ s hs).2 (Or.inl rfl))
    have a2 := hu _ ((kar_koreni β w₀ _ s hs).2 (Or.inr rfl))
    have s0 : s = 0 := by linear_combination (a1 - a2) / 2
    rw [s0] at hs
    have : (β : ℂ) ^ 2 = (w₀ : ℂ) ^ 2 := by linear_combination -hs
    exact (sq_eq_sq₀ hβ.le hw.le).1 (by exact_mod_cast this)
  · rintro rfl
    refine ⟨-β, by ring, fun l hl => ?_⟩
    have : (l + β) ^ 2 = 0 := by linear_combination hl
    linear_combination pow_eq_zero_iff two_ne_zero |>.1 this
example := primer3_obrazci 1 1 (by norm_num) (by norm_num)

/-- Primer 3, korak 1: amplituda 0,10 e^{−βt} se v 8,0 s razpolovi, zato e^{−8β} = 1/2 in β = ln 2/8 ≈ 0,0866 s⁻¹.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#primer3-beta
besedilo: »Amplituda pojema kot $x_0e^{-\beta t}$ in se v $t_1$ razpolovi, zato iz $e^{-\beta t_1} = 1/2$ sledi $\beta = \ln 2/t_1 = 0{,}693/8{,}0\,\mathrm{s} \approx 0{,}0866\,\mathrm{s^{-1}}$.« -/
theorem primer3_beta (β : ℝ) (h : 0.10 * exp (-(β * 8.0)) = 0.050) :
    exp (-(β * 8.0)) = 1 / 2 ∧ β = log 2 / 8.0 ∧ |log 2 - 0.693| < 0.0005 ∧ |β - 0.0866| < 0.00005 := by
  obtain ⟨h1, h2, h3⟩ := p3 h
  have := l2
  exact ⟨by linarith, h1, med (by linarith) (by linarith), med (by linarith) (by linarith)⟩
example := primer3_beta _ p3_prica

/-- Primer 3, korak 2: koeficient upora b = 2mβ ≈ 0,0866 kg/s.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#primer3-b
besedilo: »Koeficient upora: $b = 2m\beta = 2 \cdot 0{,}50\,\mathrm{kg} \cdot 0{,}0866\,\mathrm{s^{-1}} \approx 0{,}0866\,\mathrm{kg/s}$.« -/
theorem primer3_b (β b : ℝ) (h : 0.10 * exp (-(β * 8.0)) = 0.050) (hb : β = b / (2 * 0.50)) :
    b = 2 * 0.50 * β ∧ |b - 0.0866| < 0.00005 := by
  obtain ⟨h1, h2, h3⟩ := p3 h
  have e : b = 2 * 0.50 * β := by rw [hb]; ring
  exact ⟨e, by rw [e]; exact med (by linarith) (by linarith)⟩
example := primer3_b _ (log 2 / 8.0) p3_prica (by norm_num)

/-- pomozno -/
theorem p3_om {β : ℝ} (h : 0.10 * exp (-(β * 8.0)) = 0.050) : om 50 0.50 = 10 ∧ 9.999 < √(om 50 0.50 ^ 2 - β ^ 2) ∧ √(om 50 0.50 ^ 2 - β ^ 2) < 10 := by
  obtain ⟨-, h2, h3⟩ := p3 h
  have e : om 50 0.50 = 10 := koren_je (by norm_num) (by norm_num)
  rw [e]
  exact ⟨rfl, koren_med (by norm_num) (by nlinarith) (by nlinarith)⟩

/-- Primer 3, korak 3: ω₀ = √(50/0,50) = 10 s⁻¹, β² ≈ 0,0075, ω = √(100 − β²) ≈ 10,0 s⁻¹ in t₀ = 2π/ω ≈ 0,628 s.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#primer3-omega
besedilo: »Lastna krožna frekvenca: $\omega_0 = \sqrt{50/0{,}50}\,\mathrm{s^{-1}} = 10\,\mathrm{s^{-1}}$. Ker je $\beta \ll \omega_0$, je $\omega = \sqrt{100 - 0{,}0075}\,\mathrm{s^{-1}} \approx 10{,}0\,\mathrm{s^{-1}}$ in $t_0 \approx 0{,}628\,\mathrm{s}$.« -/
theorem primer3_omega (β t₀ : ℝ) (h : 0.10 * exp (-(β * 8.0)) = 0.050) (ht : t₀ = 2 * π / √(om 50 0.50 ^ 2 - β ^ 2)) :
    om 50 0.50 = √(50 / 0.50) ∧ om 50 0.50 = 10 ∧ β < 0.01 * om 50 0.50 ∧ |β ^ 2 - 0.0075| < 0.00005 ∧
      |√(om 50 0.50 ^ 2 - β ^ 2) - 10.0| < 0.05 ∧ |t₀ - 0.628| < 0.0005 := by
  obtain ⟨-, h2, h3⟩ := p3 h
  obtain ⟨e, h4, h5⟩ := p3_om h
  obtain ⟨h6, h7⟩ := T_med (lo := 0.6283) (hi := 0.6284) (by norm_num) h4 h5 (by norm_num) (by norm_num)
  exact ⟨rfl, e, by rw [e]; linarith, med (by nlinarith) (by nlinarith), med (by linarith) (by linarith),
    by rw [ht]; exact med (by linarith) (by linarith)⟩
example := primer3_omega _ _ p3_prica rfl

set_option exponentiation.threshold 600 in
/-- pomozno -/
theorem ln100 : 6.6438 * log 2 < log 100 ∧ log 100 < 6.6441 * log 2 := by
  have h1 : log ((2 : ℝ) ^ 485) < log ((100 : ℝ) ^ 73) := log_lt_log (by positivity) (by norm_num)
  have h2 : log ((100 : ℝ) ^ 59) < log ((2 : ℝ) ^ 392) := log_lt_log (by positivity) (by norm_num)
  rw [log_pow, log_pow] at h1 h2
  push_cast at h1 h2
  have := l2
  constructor <;> nlinarith

/-- pomozno -/
theorem p3_t2 {β t : ℝ} (h : 0.10 * exp (-(β * 8.0)) = 0.050) (h2 : 0.10 * exp (-(β * t)) = 0.01 * 0.10) :
    t = log 100 / β ∧ 53.1 < t ∧ t < 53.2 := by
  obtain ⟨h1, h3, h4⟩ := p3 h
  have hβ : 0 < β := by linarith
  have e : exp (-(β * t)) = exp (-log 100) := by rw [exp_neg (log 100), exp_log (by norm_num)]; linarith
  have e := exp_injective e
  obtain ⟨a1, a2⟩ := ln100
  have := l2
  refine ⟨by rw [eq_div_iff hβ.ne']; linarith, ?_, ?_⟩
  · by_contra hh; push Not at hh
    have : β * t ≤ β * 53.1 := by gcongr
    rw [h1] at this e; linarith
  · by_contra hh; push Not at hh
    have : β * 53.2 ≤ β * t := by gcongr
    rw [h1] at this e; linarith

/-- Primer 3, korak 4: število nihajev N v 8,0 s (N·t₀ = 8,0, t₀ = 2π/ω) je ≈ 12,7.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#primer3-stevilo
besedilo: »Število nihajev v $8{,}0\,\mathrm{s}$ (čas, deljen z nihajnim časom): $8{,}0/0{,}628 \approx 12{,}7$.« -/
theorem primer3_stevilo (β t₀ N : ℝ) (h : 0.10 * exp (-(β * 8.0)) = 0.050) (ht : t₀ = 2 * π / √(om 50 0.50 ^ 2 - β ^ 2))
    (hN : N * t₀ = 8.0) : N = 8.0 / t₀ ∧ |t₀ - 0.628| < 0.0005 ∧ |N - 12.7| < 0.05 := by
  obtain ⟨-, h4, h5⟩ := p3_om h
  obtain ⟨h6, h7⟩ := T_med (lo := 0.6283) (hi := 0.6284) (by norm_num) h4 h5 (by norm_num) (by norm_num)
  rw [← ht] at h6 h7
  have e : N = 8.0 / t₀ := by rw [eq_div_iff (by linarith)]; exact hN
  refine ⟨e, med (by linarith) (by linarith), ?_⟩
  rw [e]; refine med ?_ ?_
  · rw [lt_div_iff₀ (by linarith)]; linarith
  · rw [div_lt_iff₀ (by linarith)]; linarith
/-- pomozno -/
theorem p3_t0 : (0 : ℝ) < 2 * π / √(om 50 0.50 ^ 2 - (log 2 / 8.0) ^ 2) := by
  have := (p3_om p3_prica).2.1
  exact div_pos (by positivity) (by linarith)
example := primer3_stevilo _ _ (8.0 / (2 * π / √(om 50 0.50 ^ 2 - (log 2 / 8.0) ^ 2))) p3_prica rfl (div_mul_cancel₀ _ p3_t0.ne')

/-- Primer 3, korak 5: energija pri amplitudi A (skrajna lega) je k A²/2; z amplitudama 0,10 m in 0,050 m je 0,25 J in 0,0625 J,
razlika ≈ 0,19 J; razmerje energij je kvadrat razmerja amplitud.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#primer3-energija
besedilo: »Energija je sorazmerna s kvadratom amplitude: na začetku $W_1 = \tfrac{1}{2} \cdot 50\,\mathrm{N/m} \cdot (0{,}10\,\mathrm{m})^2 = 0{,}25\,\mathrm{J}$, po $8{,}0\,\mathrm{s}$ pa $\tfrac{1}{2} \cdot 50 \cdot 0{,}050^2\,\mathrm{J} = 0{,}0625\,\mathrm{J}$. Sila upora pretvori $\Delta W = 0{,}25 - 0{,}0625 \approx 0{,}19\,\mathrm{J}$.« -/
theorem primer3_energija (β W₁ W₂ : ℝ) (h : 0.10 * exp (-(β * 8.0)) = 0.050) (h1 : W₁ = 1 / 2 * 50 * (0.10 * exp (-(β * 0))) ^ 2)
    (h2 : W₂ = 1 / 2 * 50 * (0.10 * exp (-(β * 8.0))) ^ 2) :
    W₁ = 0.25 ∧ W₂ = 0.0625 ∧ W₂ / W₁ = (0.050 / 0.10) ^ 2 ∧ |W₁ - W₂ - 0.19| < 0.005 := by
  rw [h] at h2
  rw [mul_zero, neg_zero, exp_zero] at h1
  rw [h1, h2, abs_lt]; norm_num
example := primer3_energija _ _ _ p3_prica rfl rfl

/-- Primer 3, korak 6: amplituda pade na 1 % začetne po t₂ = ln 100/β ≈ 53 s.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#primer3-stotina
besedilo: »Amplituda $1\,\%$: $e^{-\beta t_2} = 0{,}01$, torej $t_2 = \ln 100/\beta = 4{,}605/0{,}0866\,\mathrm{s} \approx 53\,\mathrm{s}$.« -/
theorem primer3_stotina (β t₂ : ℝ) (h : 0.10 * exp (-(β * 8.0)) = 0.050) (h2 : 0.10 * exp (-(β * t₂)) = 0.01 * 0.10) :
    exp (-(β * t₂)) = 0.01 ∧ t₂ = log 100 / β ∧ |log 100 - 4.605| < 0.0005 ∧ |t₂ - 53| < 0.5 := by
  obtain ⟨h3, h4, h5⟩ := p3_t2 h h2
  obtain ⟨a1, a2⟩ := ln100
  have := l2
  exact ⟨by linarith, h3, med (by linarith) (by linarith), med (by linarith) (by linarith)⟩
/-- pomozno -/
theorem p3_prica2 : 0.10 * exp (-(log 2 / 8.0 * (log 100 / (log 2 / 8.0)))) = 0.01 * 0.10 := by
  have := l2
  rw [mul_div_cancel₀ _ (div_pos (by linarith) (by norm_num)).ne', exp_neg, exp_log (by norm_num)]; norm_num
example := primer3_stotina _ _ p3_prica p3_prica2

/-- Primer 3, korak 7: kritični koeficient upora (b_k/(2m) = ω₀) je 10 kg/s, približno 115-krat večji od dejanskega.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#primer3-kriticno
besedilo: »Kritično dušenje zahteva $\beta = \omega_0$, torej $b_k = 2m\omega_0 = 2 \cdot 0{,}50\,\mathrm{kg} \cdot 10\,\mathrm{s^{-1}} = 10\,\mathrm{kg/s}$, kar je približno $115$-krat več od dejanskega $b$.« -/
theorem primer3_kriticno (β b bk : ℝ) (h : 0.10 * exp (-(β * 8.0)) = 0.050) (hb : β = b / (2 * 0.50))
    (hk : bk / (2 * 0.50) = om 50 0.50) : bk = 2 * 0.50 * om 50 0.50 ∧ bk = 10 ∧ |bk / b - 115| < 0.5 := by
  obtain ⟨-, h2, h3⟩ := p3 h
  have e := (p3_om h).1
  have e1 : bk = 2 * 0.50 * om 50 0.50 := by rw [← hk]; ring
  have e2 : bk = 10 := by rw [e1, e]; norm_num
  have e3 : b = β := by rw [hb]; norm_num
  refine ⟨e1, e2, ?_⟩
  rw [e2, e3]; refine med ?_ ?_
  · rw [lt_div_iff₀ (by linarith)]; linarith
  · rw [div_lt_iff₀ (by linarith)]; linarith
example := primer3_kriticno _ (log 2 / 8.0) 10 p3_prica (by norm_num) (by rw [(p3_om p3_prica).1]; norm_num)

/-- Primer 3, odgovor: vse količine skupaj; izgubljene so tri četrtine energije.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#primer3-odgovor
besedilo: »Odgovor: koeficient dušenja je približno $0{,}087\,\mathrm{s^{-1}}$, koeficient upora približno $0{,}087\,\mathrm{kg/s}$; v $8{,}0\,\mathrm{s}$ utež naredi približno $12{,}7$ nihaja in izgubi približno $0{,}19\,\mathrm{J}$ (tri četrtine) energije, amplituda pade na $1\,\%$ po približno $53\,\mathrm{s}$. Za kritično dušenje bi potrebovali $b_k = 10\,\mathrm{kg/s}$« -/
theorem primer3_odgovor (β b bk t₀ N t₂ W₁ W₂ : ℝ) (h : 0.10 * exp (-(β * 8.0)) = 0.050) (hb : β = b / (2 * 0.50))
    (ht : t₀ = 2 * π / √(om 50 0.50 ^ 2 - β ^ 2)) (hN : N * t₀ = 8.0) (h1 : W₁ = 1 / 2 * 50 * (0.10 * exp (-(β * 0))) ^ 2)
    (h2 : W₂ = 1 / 2 * 50 * (0.10 * exp (-(β * 8.0))) ^ 2) (h3 : 0.10 * exp (-(β * t₂)) = 0.01 * 0.10)
    (hk : bk / (2 * 0.50) = om 50 0.50) :
    |β - 0.087| < 0.0005 ∧ |b - 0.087| < 0.0005 ∧ |N - 12.7| < 0.05 ∧ |W₁ - W₂ - 0.19| < 0.005 ∧ W₁ - W₂ = 3 / 4 * W₁ ∧
      |t₂ - 53| < 0.5 ∧ bk = 10 := by
  obtain ⟨-, a2, a3⟩ := p3 h
  have e3 : b = β := by rw [hb]; norm_num
  obtain ⟨e1, e2, -, e4⟩ := primer3_energija β W₁ W₂ h h1 h2
  exact ⟨med (by linarith) (by linarith), by rw [e3]; exact med (by linarith) (by linarith), (primer3_stevilo β t₀ N h ht hN).2.2, e4,
    by rw [e1, e2]; norm_num, (primer3_stotina β t₂ h h3).2.2.2, (primer3_kriticno β b bk h hb hk).2.1⟩
example := primer3_odgovor _ (log 2 / 8.0) 10 _ (8.0 / (2 * π / √(om 50 0.50 ^ 2 - (log 2 / 8.0) ^ 2))) _ _ _ p3_prica (by norm_num) rfl
  (div_mul_cancel₀ _ p3_t0.ne') rfl rfl p3_prica2 (by rw [(p3_om p3_prica).1]; norm_num)

/-- pomozno -/
theorem om_p4 : om 2000 0.020 = √100000 ∧ 316.22 < √(100000 : ℝ) ∧ √(100000 : ℝ) < 316.23 :=
  ⟨by rw [om]; norm_num, koren_med (by norm_num) (by norm_num) (by norm_num)⟩
/-- pomozno -/
theorem p4 {x v a : ℝ → ℝ} {T V B : ℝ} (h : Izpust 0.020 2000 0.0020 x v a T V B) :
    T = 2 * π / √100000 ∧ V = √100000 * 0.0020 ∧ B = 100000 * 0.0020 := by
  obtain ⟨h1, h2, h3, -⟩ := izpust (by norm_num) (by norm_num) (by norm_num) h
  rw [om_p4.1] at h1 h2 h3
  rw [Real.sq_sqrt (by norm_num)] at h3
  exact ⟨h1, h2, h3⟩
/-- Lastna frekvenca iz nihajnega časa.
pomozno -/
theorem nu_med {w T a b lo hi : ℝ} (hT : T = 2 * π / w) (ha : 0 < a) (h1 : a < w) (h2 : w < b) (h3 : lo * 6.28319 ≤ a) (h4 : b ≤ hi * 6.28318) : 1 / T = w / (2 * π) ∧ lo < 1 / T ∧ 1 / T < hi := by
  obtain ⟨p1, p2⟩ := pim
  have e : 1 / T = w / (2 * π) := by rw [hT, one_div_div]
  refine ⟨e, ?_, ?_⟩ <;> rw [e]
  · rw [lt_div_iff₀ (by positivity)]
    by_cases hl : 0 ≤ lo <;> nlinarith
  · have : 0 < hi := by nlinarith
    rw [div_lt_iff₀ (by positivity)]; nlinarith

/-- Primer 4, obrazci (ν₀ je obratna vrednost nihajnega časa).
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#primer4-obrazci
besedilo: »$\omega_0 = \sqrt{k/m}$, $\nu_0 = \omega_0/(2\pi)$, $v_{\max} = \omega_0 x_0$, $a_{\max} = \omega_0^2 x_0$« -/
theorem primer4_obrazci (m k A T ν V B : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (hA : 0 < A) (h : Izpust m k A x v a T V B)
    (hν : ν = 1 / T) : om k m = √(k / m) ∧ ν = om k m / (2 * π) ∧ V = om k m * A ∧ B = om k m ^ 2 * A := by
  obtain ⟨h1, h2, h3, -⟩ := izpust hm hk hA h
  exact ⟨rfl, by rw [hν, h1, one_div_div], h2, h3⟩
example := primer4_obrazci 1 4 1 _ _ _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) (prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)) rfl

/-- Primer 4, korak 1: ω₀ = √(2000/0,020) = √100 000 ≈ 316 s⁻¹.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#primer4-omega
besedilo: »$\omega_0 = \sqrt{2000/0{,}020}\,\mathrm{s^{-1}} = \sqrt{100\,000}\,\mathrm{s^{-1}} \approx 316\,\mathrm{s^{-1}}$.« -/
theorem primer4_omega : om 2000 0.020 = √(2000 / 0.020) ∧ √(2000 / 0.020) = √(100000 : ℝ) ∧ |√(100000 : ℝ) - 316| < 0.5 := by
  obtain ⟨h1, h2, h3⟩ := om_p4
  exact ⟨rfl, h1, med (by linarith) (by linarith)⟩

/-- Primer 4, korak 2: lastna frekvenca membrane ≈ 50,3 Hz.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#primer4-frekvenca
besedilo: »Lastna frekvenca: $\nu_0 = 316/(2\pi)\,\mathrm{Hz} \approx 50{,}3\,\mathrm{Hz}$« -/
theorem primer4_frekvenca (x v a : ℝ → ℝ) (T V B ν : ℝ) (h : Izpust 0.020 2000 0.0020 x v a T V B) (hν : ν = 1 / T) :
    ν = √100000 / (2 * π) ∧ |ν - 50.3| < 0.05 := by
  obtain ⟨h1, h2, h3⟩ := nu_med (lo := 50.32) (hi := 50.33) (p4 h).1 (by norm_num) om_p4.2.1 om_p4.2.2 (by norm_num) (by norm_num)
  rw [hν]; exact ⟨h1, med (by linarith) (by linarith)⟩
example := primer4_frekvenca _ _ _ _ _ _ _ (prica 0.020 2000 0.0020 (by norm_num) (by norm_num) (by norm_num)) rfl

/-- Primer 4, korak 3: največja hitrost ≈ 0,63 m/s, največji pospešek 200 m/s², približno 20-krat g.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#primer4-hitrost-pospesek
besedilo: »$v_{\max} = 316\,\mathrm{s^{-1}} \cdot 0{,}0020\,\mathrm{m} \approx 0{,}63\,\mathrm{m/s}$, $a_{\max} = 100\,000\,\mathrm{s^{-2}} \cdot 0{,}0020\,\mathrm{m} = 200\,\mathrm{m/s^2}$, kar je približno $20$-krat več od $g$.« -/
theorem primer4_hitrost_pospesek (x v a : ℝ → ℝ) (T V B : ℝ) (h : Izpust 0.020 2000 0.0020 x v a T V B) :
    V = √100000 * 0.0020 ∧ |V - 0.63| < 0.005 ∧ B = 100000 * 0.0020 ∧ B = 200 ∧ |B / 9.81 - 20| < 0.5 := by
  obtain ⟨-, h1, h2⟩ := p4 h
  obtain ⟨-, h3, h4⟩ := om_p4
  refine ⟨h1, by rw [h1]; exact med (by linarith) (by linarith), h2, by rw [h2]; norm_num, by rw [h2, abs_lt]; norm_num⟩
example := primer4_hitrost_pospesek _ _ _ _ _ _ (prica 0.020 2000 0.0020 (by norm_num) (by norm_num) (by norm_num))

/-! ## Pogoste napake, povzetek, za izpit -/

/-- Pogoste napake: ω = 2πν; 2π√(m/k) je že nihajni čas, še enkrat deljen z 2π pa ni.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#mesanje-omega-nu
besedilo: »$\omega$ in $\nu$.** $\omega = 2\pi\nu$. Formula $t_0 = 2\pi\sqrt{m/k}$ že vsebuje faktor $2\pi$; ne deli še enkrat.« -/
theorem mesanje_omega_nu (m k T ν : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a)
    (h0 : x 0 ≠ 0 ∨ v 0 ≠ 0) (hT : NihCas x T) (hν : ν = 1 / T) :
    om k m = 2 * π * ν ∧ T = 2 * π * √(m / k) ∧ 2 * π * √(m / k) / (2 * π) ≠ T := by
  have e := (nihajni_cas_vzmet m k T x v a hm hk h h0).1 hT
  have hp := pi_gt_three
  have hs : 0 < √(m / k) := Real.sqrt_pos.2 (by positivity)
  refine ⟨?_, e, ?_⟩
  · rw [hν, e, ← om_T]; have := om_poz hk hm; field_simp
  · rw [e, mul_div_cancel_left₀ _ (by positivity)]
    nlinarith
example := mesanje_omega_nu 1 4 _ _ _ _ _ (by norm_num) (by norm_num) ((prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)).niha)
  (Or.inl (by norm_num [px])) ((prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)).hT) rfl

/-- Povzetek: za silo F = −k x je m x'' = F enakovredno x'' + ω₀²x = 0 in to natanko obliki x₀ cos(ω₀ t + δ).
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#povzetek-nihanje
besedilo: »Harmonično nihanje: $F = -kx$, $\ddot{x} + \omega_0^2x = 0$, $x = x_0\cos(\omega_0 t + \delta)$.« -/
theorem povzetek_nihanje (m k : ℝ) (F x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (hF : ∀ t, F t = -k * x t)
    (hx : ∀ t, HasDerivAt x (v t) t) (hv : ∀ t, HasDerivAt v (a t) t) :
    ((∀ t, F t = m * a t) ↔ ∀ t, a t + om k m ^ 2 * x t = 0) ∧
      ((∀ t, a t + om k m ^ 2 * x t = 0) ↔ ∃ A δ, 0 ≤ A ∧ ∀ t, x t = A * cos (om k m * t + δ)) := by
  refine ⟨?_, splosna_resitev _ x v a (om_poz hk hm) hx hv⟩
  rw [newton m k F x a hF]
  exact forall_congr' fun t => (enacba_nihanja m k (x t) (a t) hm hk).1
example := povzetek_nihanje 1 4 (fun t => -4 * px 1 4 1 t) _ _ _ (by norm_num) (by norm_num) (fun _ => rfl)
  ((prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)).niha.hx) ((prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)).niha.hv)

/-- Povzetek: največja hitrost v ravnovesni legi, največji pospešek v skrajni; t₀ = 2π/ω₀, ν = 1/t₀ (ν·t₀ = 1).
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#povzetek-najvecje
besedilo: »$v_{\max} = \omega_0x_0$ (v ravnovesni legi), $a_{\max} = \omega_0^2x_0$ (v skrajni legi); $t_0 = 2\pi/\omega_0$, $\nu = 1/t_0$.« -/
theorem povzetek_najvecje (m k A V B T ν : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a)
    (hA : Najv x A) (h0 : 0 < A) (hV : Najv v V) (hB : Najv a B) (hT : NihCas x T) (hν : ν * T = 1) :
    V = om k m * A ∧ (∀ t, |v t| = V ↔ x t = 0) ∧ B = om k m ^ 2 * A ∧ (∀ t, |a t| = B ↔ |x t| = A) ∧ T = 2 * π / om k m ∧ ν = 1 / T := by
  obtain ⟨h1, h2, h3, -⟩ := vse hm hk h hA h0
  have e1 := hV.unique h2; have e2 := hB.unique h3
  refine ⟨e1, fun t => ?_, e2, fun t => ?_, hT.unique h1, eq_one_div_of_mul_eq_one_left hν⟩
  · rw [e1]; exact (lege hm hk h hA h0 t).1
  · rw [e2]; exact (lege hm hk h hA h0 t).2.1
example := povzetek_najvecje 1 4 1 _ _ _ (1 / (2 * π / om 4 1)) _ _ _ (by norm_num) (by norm_num) ((prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)).niha)
  (najv_prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) ((prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)).hV)
  ((prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)).hB) ((prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)).hT)
  (one_div_mul_cancel ((prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)).hT.1.1.ne'))

/-- Nihajni čas vzmeti in matematičnega nihala iz enačb gibanja.
pomozno -/
theorem oba_casa {m k l g T T' : ℝ} {x v a φ φ' φ'' : ℝ → ℝ} (hm : 0 < m) (hk : 0 < k) (hl : 0 < l) (hg : 0 < g)
    (h : VzmetnoNihanje m k x v a) (h0 : x 0 ≠ 0 ∨ v 0 ≠ 0) (hT : NihCas x T) (h1 : ∀ t, HasDerivAt φ (φ' t) t)
    (h2 : ∀ t, HasDerivAt φ' (φ'' t) t) (hφ : ∀ t, m * l * φ'' t = -m * g * φ t) (h0' : φ 0 ≠ 0 ∨ φ' 0 ≠ 0) (hT' : NihCas φ T') :
    T = 2 * π * √(m / k) ∧ T' = 2 * π * √(l / g) :=
  ⟨(nihajni_cas_vzmet m k T x v a hm hk h h0).1 hT, hT'.unique (malo_nihalo hm hg hl h1 h2 hφ h0').2⟩

/-- Povzetek: nihajni čas uteži na vzmeti in matematičnega nihala z majhnimi odkloni (sin φ zamenjan s φ).
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#povzetek-nihajna-casa
besedilo: »Vzmet: $t_0 = 2\pi\sqrt{m/k}$; matematično nihalo (majhni odkloni): $t_0 = 2\pi\sqrt{l/g}$.« -/
theorem povzetek_nihajna_casa (m k l g T T' : ℝ) (x v a φ φ' φ'' : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (hl : 0 < l) (hg : 0 < g)
    (h : VzmetnoNihanje m k x v a) (h0 : x 0 ≠ 0 ∨ v 0 ≠ 0) (hT : NihCas x T) (h1 : ∀ t, HasDerivAt φ (φ' t) t)
    (h2 : ∀ t, HasDerivAt φ' (φ'' t) t) (hφ : ∀ t, m * l * φ'' t = -m * g * φ t) (h0' : φ 0 ≠ 0 ∨ φ' 0 ≠ 0) (hT' : NihCas φ T') :
    T = 2 * π * √(m / k) ∧ T' = 2 * π * √(l / g) := oba_casa hm hk hl hg h h0 hT h1 h2 hφ h0' hT'
example := povzetek_nihajna_casa 1 4 4 1 _ _ _ _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  ((prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)).niha) (Or.inl (by norm_num [px])) ((prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)).hT)
  ((prica 4 1 1 (by norm_num) (by norm_num) (by norm_num)).niha.hx) ((prica 4 1 1 (by norm_num) (by norm_num) (by norm_num)).niha.hv)
  (fun t => by linear_combination (prica 4 1 1 (by norm_num) (by norm_num) (by norm_num)).niha.N t) (Or.inl (by norm_num [px]))
  ((prica 4 1 1 (by norm_num) (by norm_num) (by norm_num)).hT)

/-- Povzetek: energija W = k x₀²/2 = m v_max²/2 in je sorazmerna s kvadratom amplitude.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#povzetek-energija
besedilo: »Energija: $W = \tfrac{1}{2}kx_0^2 = \tfrac{1}{2}mv_{\max}^2$, sorazmerna s kvadratom amplitude.« -/
theorem povzetek_energija (m k A V c W W' : ℝ) (x v a x' v' a' : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (h0 : 0 < A)
    (h : VzmetnoNihanje m k x v a) (hA : Najv x A) (hV : Najv v V) (h' : VzmetnoNihanje m k x' v' a') (hA' : Najv x' (c * A)) (t : ℝ)
    (hW : W = 1 / 2 * m * v t ^ 2 + 1 / 2 * k * x t ^ 2) (hW' : W' = 1 / 2 * m * v' t ^ 2 + 1 / 2 * k * x' t ^ 2) :
    W = 1 / 2 * k * A ^ 2 ∧ W = 1 / 2 * m * V ^ 2 ∧ W' = c ^ 2 * W := by
  obtain ⟨h1, h2⟩ := energija_nihanja m k A V x v a hm hk h hA hV h0 t
  refine ⟨by rw [hW, h1], by rw [hW, h1, h2], ?_⟩
  rw [hW, hW']; exact (hitrost_pri_odmiku m k A c x v a x' v' a' hm hk h hA h' hA' t).1
example := povzetek_energija 1 4 1 _ 2 _ _ _ _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) ((prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)).niha)
  (najv_prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)) ((prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)).hV)
  ((prica 1 4 (2 * 1) (by norm_num) (by norm_num) (by norm_num)).niha) (najv_prica 1 4 (2 * 1) (by norm_num) (by norm_num) (by norm_num)) 0 rfl rfl

/-- Povzetek dušenja: rešitev enačbe pri β < ω₀ ima amplitudo, sorazmerno z e^{−βt}, in ω = √(ω₀² − β²); korena karakteristične enačbe
sovpadeta natanko pri β = ω₀ (kritično dušenje).
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#povzetek-dusenje
besedilo: »Dušenje: $\ddot{x} + 2\beta\dot{x} + \omega_0^2x = 0$; šibko: amplituda $\propto e^{-\beta t}$, $\omega = \sqrt{\omega_0^2 - \beta^2}$; kritično pri $\beta = \omega_0$.« -/
theorem povzetek_dusenje (β w₀ : ℝ) (x v a : ℝ → ℝ) (hβ : 0 < β) (hw : 0 < w₀) (h : DusEn β w₀ x v a) :
    (β < w₀ → ∃ A δ, 0 ≤ A ∧ ∀ t, x t = A * exp (-(β * t)) * cos (√(w₀ ^ 2 - β ^ 2) * t + δ)) ∧
      ((∃! l : ℂ, l ^ 2 + 2 * β * l + w₀ ^ 2 = 0) ↔ β = w₀) :=
  ⟨fun hh => sibko_cos (by gcongr) h, primer3_obrazci β w₀ hβ hw⟩
example := (povzetek_dusenje 3 5 _ _ _ (by norm_num) (by norm_num) prica35).1 (by norm_num)

/-- Za izpit: oba obrazca za nihajni čas; pri nihalu je sin φ zamenjan s φ.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#izpit-nihajna-casa
besedilo: »$t_0 = 2\pi\sqrt{m/k}$ ter $t_0 = 2\pi\sqrt{l/g}$ s pogojem majhnih odklonov« -/
theorem izpit_nihajna_casa (m k l g T T' : ℝ) (x v a φ φ' φ'' : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (hl : 0 < l) (hg : 0 < g)
    (h : VzmetnoNihanje m k x v a) (h0 : x 0 ≠ 0 ∨ v 0 ≠ 0) (hT : NihCas x T) (h1 : ∀ t, HasDerivAt φ (φ' t) t)
    (h2 : ∀ t, HasDerivAt φ' (φ'' t) t) (hφ : ∀ t, m * l * φ'' t = -m * g * φ t) (h0' : φ 0 ≠ 0 ∨ φ' 0 ≠ 0) (hT' : NihCas φ T') :
    T = 2 * π * √(m / k) ∧ T' = 2 * π * √(l / g) := oba_casa hm hk hl hg h h0 hT h1 h2 hφ h0' hT'
example := izpit_nihajna_casa 1 4 4 1 _ _ _ _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  ((prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)).niha) (Or.inl (by norm_num [px])) ((prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)).hT)
  ((prica 4 1 1 (by norm_num) (by norm_num) (by norm_num)).niha.hx) ((prica 4 1 1 (by norm_num) (by norm_num) (by norm_num)).niha.hv)
  (fun t => by linear_combination (prica 4 1 1 (by norm_num) (by norm_num) (by norm_num)).niha.N t) (Or.inl (by norm_num [px]))
  ((prica 4 1 1 (by norm_num) (by norm_num) (by norm_num)).hT)

/-- Za izpit: iz ohranitve energije sledi v = ±ω₀√(x₀² − x²).
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#izpit-hitrost
besedilo: »dokaz ohranitve energije nedušenega nihala in izpeljavo $v = \pm\omega_0\sqrt{x_0^2 - x^2}$;« -/
theorem izpit_hitrost (m k A : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a) (hA : Najv x A) :
    (∀ s t, 1 / 2 * m * v t ^ 2 + 1 / 2 * k * x t ^ 2 = 1 / 2 * m * v s ^ 2 + 1 / 2 * k * x s ^ 2) ∧
      ∀ t, v t = om k m * √(A ^ 2 - x t ^ 2) ∨ v t = -(om k m * √(A ^ 2 - x t ^ 2)) :=
  ⟨fun s t => energija h t s, fun t => hitrost_x hm hk h hA t⟩
example := izpit_hitrost 1 4 1 _ _ _ (by norm_num) (by norm_num) ((prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)).niha)
  (najv_prica 1 4 1 (by norm_num) (by norm_num) (by norm_num))

/-! ## Za izpit: nalogi -/

/-- Splošno nihanje z začetno lego p in hitrostjo q.
pomozno -/
theorem splosno (m k p q : ℝ) (hm : 0 < m) (hk : 0 < k) : ∃ x v a : ℝ → ℝ, VzmetnoNihanje m k x v a ∧ x 0 = p ∧ v 0 = q := by
  have hw := (om_poz hk hm).ne'
  refine ⟨fun t => p * cos (om k m * t) + q / om k m * sin (om k m * t), fun t => q * cos (om k m * t) - om k m * p * sin (om k m * t),
    fun t => -om k m ^ 2 * (p * cos (om k m * t) + q / om k m * sin (om k m * t)), ⟨fun t => ?_, fun t => ?_, fun t => ?_⟩, by simp, by simp⟩
  · exact (((odvod_cos _ t).const_mul p).add ((odvod_sin _ t).const_mul (q / om k m))).congr_deriv (by field_simp; ring)
  · exact (((odvod_cos _ t).const_mul q).sub ((odvod_sin _ t).const_mul (om k m * p))).congr_deriv (by field_simp; ring)
  · linear_combination -(p * cos (om k m * t) + q / om k m * sin (om k m * t)) * om_deli hk hm
/-- Naloga 1: vzmeti 60 in 30 N/m zaporedno s skupnim koeficientom k, utež 0,40 kg, x (navzdol) od ravnovesne lege, x(0) = 0,030,
v(0) = −0,25 (navzgor), amplituda A, nihajni čas T, fazni zamik δ med −π in π. -/
structure Nal1 (k : ℝ) (x v a : ℝ → ℝ) (A T δ : ℝ) : Prop where
  hk : 1 / k = 1 / 60 + 1 / 30
  niha : VzmetnoNihanje 0.40 k x v a
  x0 : x 0 = 0.030
  v0 : v 0 = -0.25
  hA : Najv x A
  hT : NihCas x T
  d1 : -π < δ
  d2 : δ ≤ π
  hδ : ∀ t, x t = A * cos (om k 0.40 * t + δ)
/-- pomozno -/
theorem om_n1 : om 20 0.40 = √50 ∧ 7.07106 < √(50 : ℝ) ∧ √(50 : ℝ) < 7.07107 :=
  ⟨by rw [om]; norm_num, koren_med (by norm_num) (by norm_num) (by norm_num)⟩
/-- pomozno -/
theorem A_n1 : 0.046368 < √(0.00215 : ℝ) ∧ √(0.00215 : ℝ) < 0.046369 := koren_med (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/
theorem n1 {k A T δ : ℝ} {x v a : ℝ → ℝ} (h : Nal1 k x v a A T δ) : k = 20 ∧ A = √0.00215 ∧ T = 2 * π / √50 ∧
    cos δ = 0.030 / A ∧ sin δ = 0.25 / (√50 * A) := by
  have ek : k = 20 := by
    have := h.hk
    have : 1 / k = 1 / 20 := by rw [this]; norm_num
    simpa using this
  have hn := h.niha
  have hd := h.hδ
  rw [ek] at hn hd
  have e := h.hA.unique (osnovno (by norm_num) (by norm_num) hn).1
  have h5 : √(50 : ℝ) ^ 2 = 50 := Real.sq_sqrt (by norm_num)
  have eA : A = √0.00215 := by rw [e, h.x0, h.v0, om_n1.1, div_pow, h5]; norm_num
  have hA0 : 0 < A := by rw [eA]; linarith [A_n1.1]
  have w0 : 0 < √(50 : ℝ) := by linarith [om_n1.2.1]
  have f := fazni_zamik _ A δ x v (om_poz (by norm_num) (by norm_num)) hA0 hn.hx hd
  rw [h.x0, h.v0, om_n1.1] at f
  refine ⟨ek, eA, ?_, f.1, by rw [f.2]; ring⟩
  have := (vse (by norm_num) (by norm_num) hn h.hA hA0).1
  rw [om_n1.1] at this
  exact h.hT.unique this
/-- pomozno -/
theorem n1_kot {k A T δ : ℝ} {x v a : ℝ → ℝ} (h : Nal1 k x v a A T δ) :
    0.6469 < cos δ ∧ cos δ < 0.6471 ∧ 0.76248 < sin δ ∧ sin δ < 0.7625 ∧ 0.8667 < δ ∧ δ < 0.8674 := by
  obtain ⟨-, eA, -, hc, hs⟩ := n1 h
  obtain ⟨a1, a2⟩ := A_n1
  obtain ⟨-, w1, w2⟩ := om_n1
  rw [← eA] at a1 a2
  have c1 : 0.6469 < cos δ := by rw [hc, lt_div_iff₀ (by linarith)]; linarith
  have c2 : cos δ < 0.6471 := by rw [hc, div_lt_iff₀ (by linarith)]; linarith
  have p1 : 0 < √50 * A := mul_pos (by linarith) (by linarith)
  have q : √50 * A = √0.1075 := by rw [eA, ← Real.sqrt_mul (by norm_num)]; norm_num
  obtain ⟨q1, q2⟩ := koren_med (u := 0.1075) (lo := 0.327871) (hi := 0.327873) (by norm_num) (by norm_num) (by norm_num)
  rw [← q] at q1 q2
  have s1 : 0.76248 < sin δ := by rw [hs, lt_div_iff₀ p1]; linarith
  have s2 : sin δ < 0.7625 := by rw [hs, div_lt_iff₀ p1]; linarith
  obtain ⟨r1, r2⟩ := kot_med h.d1 h.d2 rfl rfl (by linarith) (by linarith : cos δ < sin δ)
  have := pim
  refine ⟨c1, c2, s1, s2, by linarith, ?_⟩
  have := r2 0.0819 (by norm_num) (by norm_num; linarith)
  linarith
/-- Obstoj gibanja s takimi podatki.
pomozno -/
theorem n1_prica : ∃ k x v a A T δ, Nal1 k x v a A T δ := by
  obtain ⟨x, v, a, h, h1, h2⟩ := splosno 0.40 20 0.030 (-0.25) (by norm_num) (by norm_num)
  have hA := (osnovno (by norm_num) (by norm_num) h).1
  set A := √(x 0 ^ 2 + (v 0 / om 20 0.40) ^ 2) with eA
  have h0 : 0 < A := amp_poz (Or.inl (by rw [h1]; norm_num))
  let z : ℂ := ⟨x 0, -(v 0 / om 20 0.40)⟩
  have e : ‖z‖ = A := by
    rw [← Real.sqrt_sq (norm_nonneg _), Complex.sq_norm, Complex.normSq_mk, eA]; congr 1; ring
  exact ⟨20, x, v, a, A, _, z.arg, by norm_num, h, h1, h2, hA, (vse (by norm_num) (by norm_num) h hA h0).1, Complex.neg_pi_lt_arg z,
    Complex.arg_le_pi z, fun t => (potek (by norm_num) (by norm_num) h (by rw [← e]; exact Complex.norm_mul_cos_arg z)
      (by rw [← e]; exact Complex.norm_mul_sin_arg z) t).1⟩

/-- Naloga 1, korak 1: zaporedni vzmeti 60 in 30 N/m; skupni koeficient (F = k(s₁ + s₂)) je 20 N/m.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#naloga1-koeficient
besedilo: »Zaporedna vezava: $1/k = 1/60 + 1/30 = 3/60\,\mathrm{m/N}$, torej $k = 20\,\mathrm{N/m}$.« -/
theorem naloga1_koeficient (k s₁ s₂ F : ℝ) (hF : F ≠ 0) (e1 : F = 60 * s₁) (e2 : F = 30 * s₂) (hz : F = k * (s₁ + s₂)) :
    1 / k = 1 / 60 + 1 / 30 ∧ (1 / 60 + 1 / 30 : ℝ) = 3 / 60 ∧ k = 20 := by
  have ek : k = 20 := by
    have s1 : s₁ = F / 60 := by linarith
    have s2 : s₂ = F / 30 := by linarith
    rw [s1, s2] at hz
    exact mul_left_cancel₀ hF (by linarith)
  subst ek; norm_num
example := naloga1_koeficient 20 (1 / 60) (1 / 30) 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Naloga 1, korak 2: v mirovanju obe vzmeti nosita silo m g ≈ 3,92 N, zato sta raztezka ≈ 6,5 cm in ≈ 13,1 cm, skupaj m g/k ≈ 19,6 cm.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#naloga1-raztezka
besedilo: »Obe vzmeti nosita isto silo $mg = 0{,}40 \cdot 9{,}81\,\mathrm{N} \approx 3{,}92\,\mathrm{N}$, zato $\Delta l_1 = 3{,}924/60\,\mathrm{m} \approx 6{,}5\,\mathrm{cm}$ in $\Delta l_2 = 3{,}924/30\,\mathrm{m} \approx 13{,}1\,\mathrm{cm}$; skupaj $mg/k \approx 19{,}6\,\mathrm{cm}$.« -/
theorem naloga1_raztezka (s₁ s₂ : ℝ) (h1 : 60 * s₁ = 0.40 * 9.81) (h2 : 30 * s₂ = 0.40 * 9.81) :
    |(0.40 * 9.81 : ℝ) - 3.92| < 0.005 ∧ s₁ = 3.924 / 60 ∧ |s₁ - 6.5 * cm| < 0.05 * cm ∧ s₂ = 3.924 / 30 ∧ |s₂ - 13.1 * cm| < 0.05 * cm ∧
      s₁ + s₂ = 0.40 * 9.81 / 20 ∧ |s₁ + s₂ - 19.6 * cm| < 0.05 * cm := by
  have e1 : s₁ = 0.0654 := by linarith
  have e2 : s₂ = 0.1308 := by linarith
  rw [e1, e2]; simp only [cm, abs_lt]; norm_num
example := naloga1_raztezka 0.0654 0.1308 (by norm_num) (by norm_num)

/-- Naloga 1, korak 3: ω₀ = √(20/0,40) = √50 ≈ 7,07 s⁻¹ in t₀ ≈ 0,889 s.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#naloga1-nihajni-cas
besedilo: »$\omega_0 = \sqrt{20/0{,}40}\,\mathrm{s^{-1}} = \sqrt{50}\,\mathrm{s^{-1}} \approx 7{,}07\,\mathrm{s^{-1}}$, $t_0 = 2\pi/7{,}071\,\mathrm{s} \approx 0{,}889\,\mathrm{s}$.« -/
theorem naloga1_nihajni_cas (k A T δ : ℝ) (x v a : ℝ → ℝ) (h : Nal1 k x v a A T δ) :
    om k 0.40 = √(20 / 0.40) ∧ √(20 / 0.40) = √(50 : ℝ) ∧ |√(50 : ℝ) - 7.07| < 0.005 ∧ T = 2 * π / √50 ∧ |T - 0.889| < 0.0005 := by
  obtain ⟨ek, -, hT, -⟩ := n1 h
  obtain ⟨w0, w1, w2⟩ := om_n1
  obtain ⟨h6, h7⟩ := T_med (lo := 0.8885) (hi := 0.8887) (by norm_num) w1 w2 (by norm_num) (by norm_num)
  exact ⟨by rw [ek]; rfl, w0, med (by linarith) (by linarith), hT, by rw [hT]; exact med (by linarith) (by linarith)⟩
example : ∃ k x v a A T δ, Nal1 k x v a A T δ ∧ |T - 0.889| < 0.0005 := by
  obtain ⟨k, x, v, a, A, T, δ, h⟩ := n1_prica
  exact ⟨k, x, v, a, A, T, δ, h, (naloga1_nihajni_cas k A T δ x v a h).2.2.2.2⟩

/-- Naloga 1, korak 4: amplituda x₀ = √(0,030² + (0,25/ω₀)²) = √0,00215 ≈ 0,0464 m.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#naloga1-amplituda
besedilo: »$x(0) = 0{,}030\,\mathrm{m}$, $v(0) = -0{,}25\,\mathrm{m/s}$. Amplituda: $x_0 = \sqrt{0{,}030^2 + (0{,}25/7{,}071)^2}\,\mathrm{m} = \sqrt{0{,}00215}\,\mathrm{m} \approx 0{,}0464\,\mathrm{m}$.« -/
theorem naloga1_amplituda (k A T δ : ℝ) (x v a : ℝ → ℝ) (h : Nal1 k x v a A T δ) :
    x 0 = 0.030 ∧ v 0 = -0.25 ∧ A = √(0.030 ^ 2 + (0.25 / √50) ^ 2) ∧ A = √0.00215 ∧ |A - 0.0464| < 0.00005 := by
  obtain ⟨-, eA, -⟩ := n1 h
  obtain ⟨a1, a2⟩ := A_n1
  have h5 : √(50 : ℝ) ^ 2 = 50 := Real.sq_sqrt (by norm_num)
  refine ⟨h.x0, h.v0, by rw [eA, div_pow, h5]; norm_num, eA, by rw [eA]; exact med (by linarith) (by linarith)⟩
example : ∃ k x v a A T δ, Nal1 k x v a A T δ ∧ |A - 0.0464| < 0.00005 := by
  obtain ⟨k, x, v, a, A, T, δ, h⟩ := n1_prica
  exact ⟨k, x, v, a, A, T, δ, h, (naloga1_amplituda k A T δ x v a h).2.2.2.2⟩

/-- Naloga 1, korak 5: cos δ ≈ 0,647, sin δ ≈ 0,762 in δ ≈ 0,867 rad (δ med −π in π).
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#naloga1-zamik
besedilo: »Fazni zamik: $\cos\delta = x(0)/x_0 = 0{,}030/0{,}04637 \approx 0{,}647$, $\sin\delta = -v(0)/(\omega_0x_0) = 0{,}25/(7{,}071 \cdot 0{,}04637) \approx 0{,}762$, torej $\delta \approx 0{,}867\,\mathrm{rad}$.« -/
theorem naloga1_zamik (k A T δ : ℝ) (x v a : ℝ → ℝ) (h : Nal1 k x v a A T δ) :
    cos δ = x 0 / A ∧ |cos δ - 0.647| < 0.0005 ∧ sin δ = -v 0 / (om k 0.40 * A) ∧ |sin δ - 0.762| < 0.0005 ∧ |δ - 0.867| < 0.0005 := by
  obtain ⟨ek, -, -, hc, hs⟩ := n1 h
  obtain ⟨c1, c2, s1, s2, d1, d2⟩ := n1_kot h
  exact ⟨by rw [h.x0, hc], med (by linarith) (by linarith), by rw [h.v0, hs, ek, om_n1.1, neg_neg], med (by linarith) (by linarith),
    med (by linarith) (by linarith)⟩
example : ∃ k x v a A T δ, Nal1 k x v a A T δ ∧ |δ - 0.867| < 0.0005 := by
  obtain ⟨k, x, v, a, A, T, δ, h⟩ := n1_prica
  exact ⟨k, x, v, a, A, T, δ, h, (naloga1_zamik k A T δ x v a h).2.2.2.2⟩

/-- Prvi čas t > 0, ko je x = −A, je (π − δ)/ω.
pomozno -/
theorem prvic {w δ A : ℝ} (hw : 0 < w) (hA : 0 < A) (h0 : 0 < δ) (h1 : δ < π) :
    IsLeast {t | 0 < t ∧ A * cos (w * t + δ) = -A} ((π - δ) / w) := by
  refine ⟨⟨div_pos (by linarith) hw, by rw [mul_div_cancel₀ _ hw.ne', sub_add_cancel, cos_pi]; ring⟩, ?_⟩
  rintro t ⟨ht, hc⟩
  have hc : cos (w * t + δ) = -1 := mul_left_cancel₀ hA.ne' (by linarith)
  rw [div_le_iff₀ hw]
  by_contra hh; push Not at hh
  have : cos π < cos (w * t + δ) := cos_lt_cos_of_nonneg_of_le_pi (by positivity) le_rfl (by linarith)
  rw [cos_pi, hc] at this; linarith

/-- Naloga 1, korak 6: najvišja lega je x = −x₀; prvič jo utež doseže, ko je ω₀t + δ = π, to je po ≈ 0,322 s.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#naloga1-najvisja-lega
besedilo: »Najvišja lega je $x = -x_0$, kar zahteva $\omega_0t + \delta = \pi$: $t = (\pi - 0{,}867)/7{,}071\,\mathrm{s} \approx 0{,}322\,\mathrm{s}$.« -/
theorem naloga1_najvisja_lega (k A T δ t : ℝ) (x v a : ℝ → ℝ) (h : Nal1 k x v a A T δ) (ht : IsLeast {t | 0 < t ∧ x t = -A} t) :
    om k 0.40 * t + δ = π ∧ t = (π - δ) / √50 ∧ |t - 0.322| < 0.0005 := by
  obtain ⟨ek, eA, -⟩ := n1 h
  obtain ⟨-, -, -, -, d1, d2⟩ := n1_kot h
  obtain ⟨w0, w1, w2⟩ := om_n1
  have p := pim
  have e : t = (π - δ) / √50 := by
    have := prvic (w := om k 0.40) (δ := δ) (A := A) (by rw [ek, w0]; linarith) (by rw [eA]; linarith [A_n1.1]) (by linarith) (by linarith)
    simp only [← h.hδ] at this
    rw [ht.unique this, ek, w0]
  have w3 : 0 < √(50 : ℝ) := by linarith
  refine ⟨by rw [e, ek, w0]; field_simp; ring, e, ?_⟩
  rw [e]; refine med ?_ ?_
  · rw [lt_div_iff₀ w3]; linarith
  · rw [div_lt_iff₀ w3]; linarith
example : ∃ k x v a A T δ t, Nal1 k x v a A T δ ∧ IsLeast {t | 0 < t ∧ x t = -A} t ∧ |t - 0.322| < 0.0005 := by
  obtain ⟨k, x, v, a, A, T, δ, h⟩ := n1_prica
  obtain ⟨ek, eA, -⟩ := n1 h
  obtain ⟨-, -, -, -, d1, d2⟩ := n1_kot h
  have := prvic (w := om k 0.40) (δ := δ) (A := A) (by rw [ek, om_n1.1]; linarith [om_n1.2.1]) (by rw [eA]; linarith [A_n1.1])
    (by linarith) (by linarith [pim.1])
  simp only [← h.hδ] at this
  exact ⟨k, x, v, a, A, T, δ, _, h, this, (naloga1_najvisja_lega k A T δ _ x v a h this).2.2⟩

/-- Skrajni vrednosti linearne funkcije odmika c + k x.
pomozno -/
theorem skrajni {w δ A c k : ℝ} (hw : 0 < w) (hA : 0 ≤ A) (hk : 0 ≤ k) :
    IsGreatest (Set.range fun t => c + k * (A * cos (w * t + δ))) (c + k * A) ∧
      IsLeast (Set.range fun t => c + k * (A * cos (w * t + δ))) (c - k * A) := by
  have hkA := mul_nonneg hk hA
  refine ⟨⟨⟨-δ / w, ?_⟩, ?_⟩, ⟨⟨(π - δ) / w, ?_⟩, ?_⟩⟩
  · simp only []; rw [show w * (-δ / w) + δ = 0 by field_simp; ring, cos_zero, mul_one]
  · rintro _ ⟨t, rfl⟩; nlinarith [cos_le_one (w * t + δ)]
  · simp only []; rw [show w * ((π - δ) / w) + δ = π by field_simp; ring, cos_pi]; ring
  · rintro _ ⟨t, rfl⟩; nlinarith [neg_one_le_cos (w * t + δ)]

/-- Naloga 1, korak 7: sila v vzmeteh k(m g/k + x) = m g + k x je največ ≈ 4,85 N in najmanj ≈ 3,00 N.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#naloga1-sila
besedilo: »Sila v vzmeteh je $F = k(mg/k + x) = mg + kx$: največja v spodnji legi, $F_{\max} = 3{,}924 + 20 \cdot 0{,}04637 \approx 4{,}85\,\mathrm{N}$, najmanjša v zgornji, $F_{\min} = 3{,}924 - 0{,}927 \approx 3{,}00\,\mathrm{N}$.« -/
theorem naloga1_sila (k A T δ F₁ F₂ : ℝ) (x v a : ℝ → ℝ) (h : Nal1 k x v a A T δ)
    (h1 : IsGreatest (Set.range fun t => k * (0.40 * 9.81 / k + x t)) F₁)
    (h2 : IsLeast (Set.range fun t => k * (0.40 * 9.81 / k + x t)) F₂) :
    (∀ t, k * (0.40 * 9.81 / k + x t) = 0.40 * 9.81 + k * x t) ∧ F₁ = 3.924 + 20 * A ∧ |F₁ - 4.85| < 0.005 ∧ F₂ = 3.924 - 20 * A ∧
      |20 * A - 0.927| < 0.0005 ∧ |F₂ - 3.00| < 0.005 := by
  obtain ⟨ek, eA, -⟩ := n1 h
  obtain ⟨a1, a2⟩ := A_n1
  have e : ∀ t, k * (0.40 * 9.81 / k + x t) = 0.40 * 9.81 + k * x t := fun t => by rw [ek]; ring
  obtain ⟨m1, m2⟩ := skrajni (w := om k 0.40) (δ := δ) (A := A) (c := 0.40 * 9.81) (k := k) (by rw [ek]; exact om_poz (by norm_num) (by norm_num))
    (by rw [eA]; positivity) (by rw [ek]; norm_num)
  simp only [e] at h1 h2
  simp only [h.hδ] at h1 h2
  have e1 := h1.unique m1; have e2 := h2.unique m2
  rw [ek] at e1 e2
  refine ⟨e, by rw [e1]; norm_num, ?_, by rw [e2]; norm_num, ?_, ?_⟩
  · rw [e1, eA]; exact med (by linarith) (by linarith)
  · rw [eA]; exact med (by linarith) (by linarith)
  · rw [e2, eA]; exact med (by linarith) (by linarith)
/-- pomozno -/
theorem n1_prica2 : ∃ k x v a A T δ t F₁ F₂, Nal1 k x v a A T δ ∧ IsLeast {t | 0 < t ∧ x t = -A} t ∧
    IsGreatest (Set.range fun t => k * (0.40 * 9.81 / k + x t)) F₁ ∧ IsLeast (Set.range fun t => k * (0.40 * 9.81 / k + x t)) F₂ := by
  obtain ⟨k, x, v, a, A, T, δ, h⟩ := n1_prica
  obtain ⟨ek, eA, -⟩ := n1 h
  obtain ⟨-, -, -, -, d1, d2⟩ := n1_kot h
  have ht := prvic (w := om k 0.40) (δ := δ) (A := A) (by rw [ek, om_n1.1]; linarith [om_n1.2.1]) (by rw [eA]; linarith [A_n1.1])
    (by linarith) (by linarith [pim.1])
  simp only [← h.hδ] at ht
  have e : ∀ t, k * (0.40 * 9.81 / k + x t) = 0.40 * 9.81 + k * x t := fun t => by rw [ek]; ring
  obtain ⟨m1, m2⟩ := skrajni (w := om k 0.40) (δ := δ) (A := A) (c := 0.40 * 9.81) (k := k) (by rw [ek]; exact om_poz (by norm_num) (by norm_num))
    (by rw [eA]; positivity) (by rw [ek]; norm_num)
  simp only [← h.hδ, ← e] at m1 m2
  exact ⟨k, x, v, a, A, T, δ, _, _, _, h, ht, m1, m2⟩
example : ∃ k x v a A T δ F₁ F₂, Nal1 k x v a A T δ ∧ IsGreatest (Set.range fun t => k * (0.40 * 9.81 / k + x t)) F₁ ∧
    IsLeast (Set.range fun t => k * (0.40 * 9.81 / k + x t)) F₂ ∧ |F₂ - 3.00| < 0.005 := by
  obtain ⟨k, x, v, a, A, T, δ, t, F₁, F₂, h, -, h1, h2⟩ := n1_prica2
  exact ⟨k, x, v, a, A, T, δ, F₁, F₂, h, h1, h2, (naloga1_sila k A T δ F₁ F₂ x v a h h1 h2).2.2.2.2.2⟩

/-- Naloga 2, točka 1: sila je oblike −k x (k > 0) natanko tedaj, ko je sorazmerna z odmikom in usmerjena proti ravnovesni legi; tedaj
velja x'' + ω₀²x = 0 z ω₀ = √(k/m).
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#naloga2-harmonicno
besedilo: »Nihanje je harmonično, če na telo deluje sila $F = -kx$ s $k > 0$, sorazmerna z odmikom od ravnovesne lege in usmerjena proti njej; potem velja $\ddot{x} + \omega_0^2x = 0$ z $\omega_0 = \sqrt{k/m}$.« -/
theorem naloga2_harmonicno (m : ℝ) (F x a : ℝ → ℝ) (hm : 0 < m) (h1 : ∃ c, ∀ y, F y = c * y) (h2 : ∀ y, y ≠ 0 → F y * y < 0)
    (N : ∀ t, F (x t) = m * a t) : ∃ k, 0 < k ∧ (∀ y, F y = -k * y) ∧ ∀ t, a t + √(k / m) ^ 2 * x t = 0 := by
  obtain ⟨k, hk, h⟩ := (harmonicna_sila F).1 ⟨h1, h2⟩
  exact ⟨k, hk, h, fun t => (enacba_nihanja m k (x t) (a t) hm hk).1.1 (by rw [← N, h])⟩
example := naloga2_harmonicno 1 (fun y => -4 * y) (px 1 4 1) (pa 1 4 1) (by norm_num) ⟨-4, fun _ => rfl⟩
  (fun y hy => by have : 0 < y ^ 2 := by positivity
                  linarith) (fun t => ((prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)).niha.N t).symm)

/-- Naloga 2, točka 2: odvod energije je nič, zato je stalna in enaka k x₀²/2 iz skrajne lege.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#naloga2-energija
besedilo: »Energija $W = \tfrac{1}{2}m\dot{x}^2 + \tfrac{1}{2}kx^2$ ima odvod $\dot{W} = \dot{x}(m\ddot{x} + kx) = 0$, zato je stalna. V skrajni legi je $\dot{x} = 0$, torej $W = \tfrac{1}{2}kx_0^2$.« -/
theorem naloga2_energija (m k : ℝ) (x v a : ℝ → ℝ) (h : VzmetnoNihanje m k x v a) (t : ℝ) :
    HasDerivAt (fun t => 1 / 2 * m * v t ^ 2 + 1 / 2 * k * x t ^ 2) (v t * (m * a t + k * x t)) t ∧ v t * (m * a t + k * x t) = 0 ∧
      ∀ s, v s = 0 → 1 / 2 * m * v t ^ 2 + 1 / 2 * k * x t ^ 2 = 1 / 2 * k * x s ^ 2 := by
  obtain ⟨h1, h2, -, h3, h4⟩ := energija_dokaz m k x v a h t
  exact ⟨h1.congr_deriv h2, h3, h4⟩
example := (naloga2_energija _ _ _ _ _ ((prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)).niha) 1).2.2 0 (by norm_num [pv])

/-- Naloga 2, točka 3: enačba za kinetično energijo je enakovredna v = ±ω₀√(x₀² − x²).
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#naloga2-hitrost
besedilo: »Iz $\tfrac{1}{2}mv^2 = \tfrac{1}{2}k(x_0^2 - x^2)$ sledi $v = \pm\omega_0\sqrt{x_0^2 - x^2}$.« -/
theorem naloga2_hitrost (m k A x v : ℝ) (hm : 0 < m) (hk : 0 < k) (hx : |x| ≤ A) :
    1 / 2 * m * v ^ 2 = 1 / 2 * k * (A ^ 2 - x ^ 2) ↔ v = om k m * √(A ^ 2 - x ^ 2) ∨ v = -(om k m * √(A ^ 2 - x ^ 2)) := by
  have h0 : 0 ≤ A ^ 2 - x ^ 2 := by
    have := pow_le_pow_left₀ (abs_nonneg x) hx 2
    rw [sq_abs] at this; linarith
  rw [← sq_eq_sq_iff_eq_or_eq_neg, mul_pow, Real.sq_sqrt h0, om_sq hk hm]
  constructor <;> intro h
  · field_simp; linarith
  · rw [h]; field_simp
example := naloga2_hitrost 1 4 1 0.5 1 (by norm_num) (by norm_num) (by rw [abs_of_pos] <;> norm_num)

/-- Naloga 2, točka 4: vračajoča sila −m g sin(s/l) ni oblike −k s za noben k, zato nihanje pri poljubnem odklonu ni harmonično.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#naloga2-ni-harmonicno
besedilo: »Vračajoča sila je sorazmerna s $\sin\varphi$, ne z lokom $s$, zato nihanje pri poljubnem odklonu **ni** harmonično« -/
theorem naloga2_ni_harmonicno (m g l : ℝ) (hm : 0 < m) (hg : 0 < g) (hl : 0 < l) :
    (∀ s, -m * g * sin (s / l) = -(m * g) * sin (s / l)) ∧ ¬ ∃ k, ∀ s, -m * g * sin (s / l) = -k * s := by
  refine ⟨fun s => by ring, ?_⟩
  rintro ⟨k, h⟩
  have h1 := h (l * π)
  have h2 := h (l * (π / 2))
  rw [mul_div_cancel_left₀ _ hl.ne', sin_pi] at h1
  rw [mul_div_cancel_left₀ _ hl.ne', sin_pi_div_two] at h2
  have : 0 < m * g := by positivity
  linarith
example := naloga2_ni_harmonicno 1 9.81 1 (by norm_num) (by norm_num) (by norm_num)

/-- Naloga 2, točka 5: pri 10° je relativna napaka približka sin φ ≈ φ okoli 0,5 %; z njim je enačba nihala enakovredna φ'' + (g/l)φ = 0.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#naloga2-majhni-odkloni
besedilo: »Pri majhnih odklonih je $\sin\varphi \approx \varphi$ (kot v radianih; pri $10^\circ$ je napaka okoli $0{,}5\,\%$). Enačba preide v $\ddot{\varphi} + (g/l)\varphi = 0$, ki ima obliko iz točke 1.« -/
theorem naloga2_majhni_odkloni (m g l φ a : ℝ) (hm : 0 < m) (hl : 0 < l) :
    |(st 10 - sin (st 10)) / sin (st 10) - 0.005| < 0.0005 ∧ (m * l * a = -m * g * φ ↔ a + g / l * φ = 0) := by
  constructor
  · have p := pim
    obtain ⟨y, hy⟩ : ∃ y, y = st 10 := ⟨_, rfl⟩
    rw [← hy]
    have y1 : 0.17453 < y := by rw [hy, st]; linarith
    have y2 : y < 0.174533 := by rw [hy, st]; linarith
    have b1 := sin_gt_sub_cube (x := y) (by linarith)
    have b2 := (abs_le.1 (sin_bound (x := y) (by rw [abs_of_pos] <;> linarith))).2
    rw [abs_of_pos (by linarith)] at b2
    have c1 : 0.17453 ^ 3 < y ^ 3 := by gcongr
    have c2 : y ^ 3 < 0.174533 ^ 3 := by gcongr
    have c3 : y ^ 5 < 0.174533 ^ 5 := by gcongr
    have c4 : y ^ 4 < 0.174533 ^ 4 := by gcongr
    norm_num at c1 c2 c3 c4 b2
    have s0 : 0 < sin y := by linarith
    refine med ?_ ?_
    · rw [lt_div_iff₀ s0]; linarith
    · rw [div_lt_iff₀ s0]; linarith
  · have e : a + g / l * φ = (m * l * a + m * g * φ) / (m * l) := by field_simp
    rw [e, div_eq_zero_iff]
    have : m * l ≠ 0 := by positivity
    constructor
    · intro h; left; linarith
    · rintro (h | h)
      · linarith
      · exact absurd h this
example := naloga2_majhni_odkloni 1 9.81 1 0.1 (-0.981) (by norm_num) (by norm_num)

/-- Naloga 2, odgovor: pri majhnih odklonih imata nihali z istim l, a različnima masama in začetnima stanjema isti nihajni čas 2π√(l/g).
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#naloga2-odgovor
besedilo: »Odgovor: pri majhnih odklonih je $\omega_0 = \sqrt{g/l}$ in $t_0 = 2\pi\sqrt{l/g}$, neodvisno od mase in amplitude« -/
theorem naloga2_odgovor (m m' g l T T' : ℝ) (φ φ' φ'' ψ ψ' ψ'' : ℝ → ℝ) (hm : 0 < m) (hm' : 0 < m') (hg : 0 < g) (hl : 0 < l)
    (h1 : ∀ t, HasDerivAt φ (φ' t) t) (h2 : ∀ t, HasDerivAt φ' (φ'' t) t) (h : ∀ t, m * l * φ'' t = -m * g * φ t) (h0 : φ 0 ≠ 0 ∨ φ' 0 ≠ 0)
    (g1 : ∀ t, HasDerivAt ψ (ψ' t) t) (g2 : ∀ t, HasDerivAt ψ' (ψ'' t) t) (h' : ∀ t, m' * l * ψ'' t = -m' * g * ψ t) (h0' : ψ 0 ≠ 0 ∨ ψ' 0 ≠ 0)
    (hT : NihCas φ T) (hT' : NihCas ψ T') :
    (∀ t, φ'' t + √(g / l) ^ 2 * φ t = 0) ∧ T = 2 * π * √(l / g) ∧ T' = T := by
  obtain ⟨a1, a2⟩ := malo_nihalo hm hg hl h1 h2 h h0
  obtain ⟨-, a3⟩ := malo_nihalo hm' hg hl g1 g2 h' h0'
  exact ⟨a1, hT.unique a2, by rw [hT.unique a2, hT'.unique a3]⟩
example := naloga2_odgovor 1 2 1 4 _ _ _ _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  ((prica 4 1 1 (by norm_num) (by norm_num) (by norm_num)).niha.hx) ((prica 4 1 1 (by norm_num) (by norm_num) (by norm_num)).niha.hv)
  (fun t => by linear_combination (prica 4 1 1 (by norm_num) (by norm_num) (by norm_num)).niha.N t) (Or.inl (by norm_num [px]))
  ((prica 4 1 0.5 (by norm_num) (by norm_num) (by norm_num)).niha.hx) ((prica 4 1 0.5 (by norm_num) (by norm_num) (by norm_num)).niha.hv)
  (fun t => by linear_combination 2 * (prica 4 1 0.5 (by norm_num) (by norm_num) (by norm_num)).niha.N t) (Or.inl (by norm_num [px]))
  ((prica 4 1 1 (by norm_num) (by norm_num) (by norm_num)).hT) ((prica 4 1 0.5 (by norm_num) (by norm_num) (by norm_num)).hT)

/-! ## Uporaba v stroki -/

/-- Atomska masna enota. -/
noncomputable def u : ℝ := 1.66054e-27
/-- Reducirana masa. -/
noncomputable def red (m₁ m₂ : ℝ) : ℝ := m₁ * m₂ / (m₁ + m₂)

/-- Infrardeča spektroskopija: vez s k = 516 N/m in reducirano maso HCl (≈ 1,63·10⁻²⁷ kg) niha s frekvenco √(k/μ)/(2π) ≈ 9,0·10¹³ Hz.
Z devterijem je μ skoraj dvakratna (1,9- do 2-krat), frekvenca pri istem k pa okoli 1/√2 prvotne (do 0,011).
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#spektroskopija
besedilo: »reducirana masa $\mu = m_\mathrm{H}m_\mathrm{Cl}/(m_\mathrm{H} + m_\mathrm{Cl}) \approx 1{,}63 \cdot 10^{-27}\,\mathrm{kg}$, frekvenca $\nu = \frac{1}{2\pi}\sqrt{k/\mu} \approx 9{,}0 \cdot 10^{13}\,\mathrm{Hz}$ (infrardeče). Pri zamenjavi $\mathrm{H}$ z devterijem se $k$ ne spremeni, $\mu$ pa se skoraj podvoji, zato se trak premakne na okoli $1/\sqrt{2}$ prvotne frekvence« -/
theorem spektroskopija (x v a y w b : ℝ → ℝ) (T T' : ℝ) (h : VzmetnoNihanje (red (1.008 * u) (35.45 * u)) 516 x v a)
    (h' : VzmetnoNihanje (red (2.014 * u) (35.45 * u)) 516 y w b) (h0 : x 0 ≠ 0 ∨ v 0 ≠ 0) (h0' : y 0 ≠ 0 ∨ w 0 ≠ 0)
    (hT : NihCas x T) (hT' : NihCas y T') :
    |red (1.008 * u) (35.45 * u) - 1.63e-27| < 0.005e-27 ∧ 1 / T = 1 / (2 * π) * √(516 / red (1.008 * u) (35.45 * u)) ∧
      |1 / T - 9.0e13| < 0.05e13 ∧ 1.9 < red (2.014 * u) (35.45 * u) / red (1.008 * u) (35.45 * u) ∧
      red (2.014 * u) (35.45 * u) / red (1.008 * u) (35.45 * u) < 2 ∧ |1 / T' / (1 / T) - 1 / √2| < 0.011 := by
  have m1 : 0 < red (1.008 * u) (35.45 * u) := by unfold red u; positivity
  have m2 : 0 < red (2.014 * u) (35.45 * u) := by unfold red u; positivity
  have e1 := hT.unique (perioda m1 (by norm_num) h h0)
  have e2 := hT'.unique (perioda m2 (by norm_num) h' h0')
  have hw : 0 < om 516 (red (1.008 * u) (35.45 * u)) := om_poz (by norm_num) m1
  obtain ⟨r1, r2⟩ : 5.63e14 < om 516 (red (1.008 * u) (35.45 * u)) ∧ om 516 (red (1.008 * u) (35.45 * u)) < 5.632e14 :=
    koren_med (by norm_num) (by unfold red u; norm_num) (by unfold red u; norm_num)
  obtain ⟨n1, n2, n3⟩ := nu_med (lo := 8.96e13) (hi := 8.97e13) e1 (by norm_num) r1 r2 (by norm_num) (by norm_num)
  have q : red (2.014 * u) (35.45 * u) / red (1.008 * u) (35.45 * u) = 2.014 * 36.458 / (37.464 * 1.008) := by unfold red u; norm_num
  have hq : 1 / T' / (1 / T) = √(1.008 * 37.464 / (2.014 * 36.458)) := by
    have hp := pi_pos
    have hw2 : 0 < om 516 (red (2.014 * u) (35.45 * u)) := om_poz (by norm_num) m2
    have : 1 / T' / (1 / T) = om 516 (red (2.014 * u) (35.45 * u)) / om 516 (red (1.008 * u) (35.45 * u)) := by
      rw [e1, e2]; field_simp
    rw [this, om, om, ← Real.sqrt_div (by positivity)]
    congr 1
    unfold red u; norm_num
  obtain ⟨s1, s2⟩ := koren_med (u := 1.008 * 37.464 / (2.014 * 36.458)) (lo := 0.7171) (hi := 0.7172) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨t1, t2⟩ := koren_med (u := 2) (lo := 1.4142) (hi := 1.4143) (by norm_num) (by norm_num) (by norm_num)
  have g1 : 0.707 < 1 / √2 := by rw [lt_div_iff₀ (by positivity)]; linarith
  have g2 : 1 / √2 < 0.7072 := by rw [div_lt_iff₀ (by positivity)]; linarith
  refine ⟨?_, by rw [n1, om]; ring, med (by linarith) (by linarith), by rw [q]; norm_num, by rw [q]; norm_num, ?_⟩
  · unfold red u; rw [abs_lt]; norm_num
  · rw [hq]; exact abs_lt.2 ⟨by linarith, by linarith⟩
/-- pomozno -/
theorem red_poz : 0 < red (1.008 * u) (35.45 * u) ∧ 0 < red (2.014 * u) (35.45 * u) := by unfold red u; constructor <;> positivity
example := spektroskopija _ _ _ _ _ _ _ _ ((prica _ 516 1 red_poz.1 (by norm_num) (by norm_num)).niha)
  ((prica _ 516 1 red_poz.2 (by norm_num) (by norm_num)).niha) (Or.inl (by norm_num [px])) (Or.inl (by norm_num [px]))
  ((prica _ 516 1 red_poz.1 (by norm_num) (by norm_num)).hT) ((prica _ 516 1 red_poz.2 (by norm_num) (by norm_num)).hT)

/-! ## Korak za korakom s številkami -/

/-- Utež 0,20 kg na vzmeti 20 N/m, ob t = 0 v legi 0,030 m s hitrostjo +0,40 m/s, amplituda A. -/
structure Kor (x v a : ℝ → ℝ) (A : ℝ) : Prop where
  niha : VzmetnoNihanje 0.20 20 x v a
  x0 : x 0 = 0.030
  v0 : v 0 = 0.40
  hA : Najv x A
/-- pomozno -/
theorem kor_om : om 20 0.20 = 10 := koren_je (by norm_num) (by norm_num)
/-- pomozno -/
theorem kor {x v a : ℝ → ℝ} {A : ℝ} (h : Kor x v a A) : A = √(0.030 ^ 2 + 0.040 ^ 2) ∧ A = 0.050 := by
  have e := h.hA.unique (osnovno (by norm_num) (by norm_num) h.niha).1
  rw [h.x0, h.v0, kor_om, show (0.40 / 10 : ℝ) = 0.040 by norm_num] at e
  exact ⟨e, by rw [e]; exact koren_je (by norm_num) (by norm_num)⟩
/-- pomozno -/
theorem kor_prica : ∃ x v a A, Kor x v a A := by
  obtain ⟨x, v, a, h, h1, h2⟩ := splosno 0.20 20 0.030 0.40 (by norm_num) (by norm_num)
  exact ⟨x, v, a, _, h, h1, h2, (osnovno (by norm_num) (by norm_num) h).1⟩

/-- Korak 1: ω₀ = √(20/0,20) = 10 s⁻¹.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#korak-omega
besedilo: »$\omega_0 = \sqrt{20/0{,}20}\,\mathrm{s^{-1}} = 10\,\mathrm{s^{-1}}$.« -/
theorem korak_omega : om 20 0.20 = √(20 / 0.20) ∧ om 20 0.20 = 10 := ⟨rfl, kor_om⟩

/-- Korak 2: energija ob t = 0 (in zato ves čas) je 0,0090 J + 0,016 J = 0,025 J.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#korak-energija
besedilo: »**Energija ob $t = 0$:** $W = \tfrac{1}{2} \cdot 20 \cdot 0{,}030^2 + \tfrac{1}{2} \cdot 0{,}20 \cdot 0{,}40^2 = 0{,}0090 + 0{,}016 = 0{,}025\,\mathrm{J}$.« -/
theorem korak_energija (x v a : ℝ → ℝ) (A : ℝ) (h : Kor x v a A) :
    1 / 2 * 20 * x 0 ^ 2 = 0.0090 ∧ 1 / 2 * 0.20 * v 0 ^ 2 = 0.016 ∧ ∀ t, 1 / 2 * 0.20 * v t ^ 2 + 1 / 2 * 20 * x t ^ 2 = 0.025 := by
  refine ⟨by rw [h.x0]; norm_num, by rw [h.v0]; norm_num, fun t => ?_⟩
  rw [energija h.niha t 0, h.x0, h.v0]; norm_num
example : ∃ x v a A, Kor x v a A ∧ 1 / 2 * 0.20 * v 1 ^ 2 + 1 / 2 * 20 * x 1 ^ 2 = 0.025 := by
  obtain ⟨x, v, a, A, h⟩ := kor_prica
  exact ⟨x, v, a, A, h, (korak_energija x v a A h).2.2 1⟩

/-- Korak 3: iz k x₀²/2 = 0,025 J je x₀ = √(2·0,025/20) = 0,050 m.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#korak-amplituda
besedilo: »**Amplituda iz energije:** $\tfrac{1}{2}kx_0^2 = 0{,}025\,\mathrm{J}$, torej $x_0 = \sqrt{2 \cdot 0{,}025/20}\,\mathrm{m} = 0{,}050\,\mathrm{m}$.« -/
theorem korak_amplituda (x v a : ℝ → ℝ) (A : ℝ) (h : Kor x v a A) :
    1 / 2 * 20 * A ^ 2 = 0.025 ∧ A = √(2 * 0.025 / 20) ∧ A = 0.050 := by
  have e := (kor h).2
  have e1 : 1 / 2 * 20 * A ^ 2 = 0.025 := by
    rw [← energija_A (by norm_num) (by norm_num) h.niha h.hA 0, h.x0, h.v0]; norm_num
  have h0 : 0 ≤ A := by rw [e]; norm_num
  exact ⟨e1, by rw [show (2 * 0.025 / 20 : ℝ) = A ^ 2 by linarith, Real.sqrt_sq h0], e⟩
example : ∃ x v a A, Kor x v a A ∧ A = 0.050 := by
  obtain ⟨x, v, a, A, h⟩ := kor_prica
  exact ⟨x, v, a, A, h, (korak_amplituda x v a A h).2.2⟩

/-- Korak 4: preizkus s formulo.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#korak-preizkus
besedilo: »$x_0 = \sqrt{x(0)^2 + (v(0)/\omega_0)^2} = \sqrt{0{,}030^2 + 0{,}040^2}\,\mathrm{m} = 0{,}050\,\mathrm{m}$. ✓« -/
theorem korak_preizkus (x v a : ℝ → ℝ) (A : ℝ) (h : Kor x v a A) :
    A = √(x 0 ^ 2 + (v 0 / om 20 0.20) ^ 2) ∧ √(x 0 ^ 2 + (v 0 / om 20 0.20) ^ 2) = √(0.030 ^ 2 + 0.040 ^ 2) ∧ A = 0.050 := by
  have e := h.hA.unique (osnovno (by norm_num) (by norm_num) h.niha).1
  exact ⟨e, by rw [← e]; exact (kor h).1, (kor h).2⟩
example : ∃ x v a A, Kor x v a A ∧ A = √(x 0 ^ 2 + (v 0 / om 20 0.20) ^ 2) := by
  obtain ⟨x, v, a, A, h⟩ := kor_prica
  exact ⟨x, v, a, A, h, (korak_preizkus x v a A h).1⟩

/-- Korak 5: največja hitrost je 0,50 m/s.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#korak-hitrost
besedilo: »$v_{\max} = \omega_0x_0 = 10 \cdot 0{,}050\,\mathrm{m/s} = 0{,}50\,\mathrm{m/s}$.« -/
theorem korak_hitrost (x v a : ℝ → ℝ) (A V : ℝ) (h : Kor x v a A) (hV : Najv v V) : V = 10 * 0.050 ∧ V = 0.50 := by
  have e := hV.unique (vse (by norm_num) (by norm_num) h.niha h.hA (by rw [(kor h).2]; norm_num)).2.1
  rw [kor_om, (kor h).2] at e
  exact ⟨e, by rw [e]; norm_num⟩
example : ∃ x v a A V, Kor x v a A ∧ Najv v V ∧ V = 0.50 := by
  obtain ⟨x, v, a, A, h⟩ := kor_prica
  have := (osnovno (by norm_num) (by norm_num) h.niha).2.1
  exact ⟨x, v, a, A, _, h, this, (korak_hitrost x v a A _ h this).2⟩

/-- Korak 6: cos δ = 0,60, sin δ = −0,80 in δ ≈ −0,93 rad (δ med −π in π).
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#korak-zamik
besedilo: »**Fazni zamik** (za $x = x_0\cos(\omega_0t + \delta)$): $\cos\delta = 0{,}030/0{,}050 = 0{,}60$ in $\sin\delta = -v(0)/(\omega_0x_0) = -0{,}80$, torej $\delta \approx -0{,}93\,\mathrm{rad}$.« -/
theorem korak_zamik (x v a : ℝ → ℝ) (A δ : ℝ) (h : Kor x v a A) (hδ : ∀ t, x t = A * cos (om 20 0.20 * t + δ)) (d1 : -π < δ) (d2 : δ ≤ π) :
    cos δ = 0.030 / 0.050 ∧ cos δ = 0.60 ∧ sin δ = -(v 0 / (om 20 0.20 * A)) ∧ sin δ = -0.80 ∧ |δ + 0.93| < 0.005 := by
  have e := (kor h).2
  obtain ⟨f1, f2⟩ := fazni_zamik _ A δ x v (om_poz (by norm_num) (by norm_num)) (by rw [e]; norm_num) h.niha.hx hδ
  have c : cos δ = 0.60 := by rw [f1, h.x0, e]; norm_num
  have s : sin δ = -0.80 := by rw [f2, h.v0, e, kor_om]; norm_num
  have d3 : δ ≠ π := fun hh => by rw [hh, sin_pi] at s; norm_num at s
  obtain ⟨r1, r2⟩ := kot_med (δ := -δ) (c := 0.60) (s := 0.80) (by linarith [lt_of_le_of_ne d2 d3]) (by linarith) (by rw [cos_neg, c])
    (by rw [sin_neg, s, neg_neg]) (by norm_num) (by norm_num)
  have r3 := r2 0.143 (by norm_num) (by norm_num)
  have := pim
  refine ⟨by rw [c]; norm_num, c, f2, s, abs_lt.2 ⟨by linarith, by linarith⟩⟩
example : ∃ x v a A δ, Kor x v a A ∧ (∀ t, x t = A * cos (om 20 0.20 * t + δ)) ∧ -π < δ ∧ δ ≤ π ∧ |δ + 0.93| < 0.005 := by
  obtain ⟨x, v, a, A, h⟩ := kor_prica
  let z : ℂ := ⟨x 0, -(v 0 / om 20 0.20)⟩
  have e : ‖z‖ = A := by
    rw [← Real.sqrt_sq (norm_nonneg _), Complex.sq_norm, Complex.normSq_mk, (korak_preizkus x v a A h).1]; congr 1; ring
  have hd := fun t => (potek (A := A) (δ := z.arg) (by norm_num) (by norm_num) h.niha (by rw [← e]; exact Complex.norm_mul_cos_arg z)
      (by rw [← e]; exact Complex.norm_mul_sin_arg z) t).1
  exact ⟨x, v, a, A, z.arg, h, hd, Complex.neg_pi_lt_arg z, Complex.arg_le_pi z,
    (korak_zamik x v a A z.arg h hd (Complex.neg_pi_lt_arg z) (Complex.arg_le_pi z)).2.2.2.2⟩

/-! ## Bolj natančno -/

/-- Karakteristična enačba λ² + ω₀² = 0 ima rešitvi ±iω₀; vsaka realna rešitev je A cos ω₀t + B sin ω₀t = x₀ cos(ω₀t + δ) z
x₀ = √(A² + B²), A = x(0), Bω₀ = x'(0); rešitev z danima začetnima vrednostma je ena sama.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#splosna-realna-resitev
besedilo: »Nastavek $x = e^{\lambda t}$ da karakteristično enačbo $\lambda^2 + \omega_0^2 = 0$ z rešitvama $\lambda = \pm i\omega_0$. Realna splošna rešitev je $x = A\cos\omega_0t + B\sin\omega_0t = x_0\cos(\omega_0t + \delta)$ z $x_0 = \sqrt{A^2 + B^2}$. Konstanti določita začetna pogoja $x(0) = A$ in $\dot{x}(0) = B\omega_0$; po izreku o enoličnosti je rešitev s temi pogoji ena sama.« -/
theorem splosna_realna_resitev (w : ℝ) (x v a : ℝ → ℝ) (hw : 0 < w) (hx : ∀ t, HasDerivAt x (v t) t) (hv : ∀ t, HasDerivAt v (a t) t)
    (h : ∀ t, a t + w ^ 2 * x t = 0) :
    (∀ l : ℂ, ((∀ t, deriv (deriv fun t : ℝ => Complex.exp (l * t)) t + w ^ 2 * Complex.exp (l * t) = 0) ↔ l ^ 2 + w ^ 2 = 0) ∧
      (l ^ 2 + w ^ 2 = 0 ↔ l = Complex.I * w ∨ l = -(Complex.I * w))) ∧
      (∃ A B δ, (∀ t, x t = A * cos (w * t) + B * sin (w * t) ∧ x t = √(A ^ 2 + B ^ 2) * cos (w * t + δ)) ∧ x 0 = A ∧ v 0 = B * w) ∧
      ∀ y u b : ℝ → ℝ, (∀ t, HasDerivAt y (u t) t) → (∀ t, HasDerivAt u (b t) t) → (∀ t, b t + w ^ 2 * y t = 0) →
        y 0 = x 0 → u 0 = v 0 → y = x := by
  refine ⟨fun l => ⟨?_, ?_⟩, ?_, fun y u b hy hu hb h1 h2 => funext fun t => ?_⟩
  · have := nastavek 0 w l
    simpa using this
  · have := kar_koreni 0 w l (Complex.I * w) (by rw [mul_pow, Complex.I_sq]; push_cast; ring)
    simpa using this
  · obtain ⟨δ, h1, h2⟩ := polarno (x 0) (-(v 0 / w))
    have hn := iz_enacbe hx hv h
    refine ⟨x 0, v 0 / w, δ, fun t => ⟨?_, ?_⟩, rfl, by field_simp⟩
    · have := (resitev one_pos (by positivity) hn t).1; rwa [om_kv hw] at this
    · rw [neg_sq] at h1 h2
      have := (potek one_pos (by positivity) hn h1 (by rw [om_kv hw]; exact h2) t).1
      rwa [om_kv hw] at this
  · rw [(resitev one_pos (by positivity) (iz_enacbe hy hu hb) t).1, (resitev one_pos (by positivity) (iz_enacbe hx hv h) t).1, h1, h2]
example := (splosna_realna_resitev 2 _ _ _ (by norm_num) prica_en.1 prica_en.2.1 prica_en.2.2.1).2.2 _ _ _
  prica_en.1 prica_en.2.1 prica_en.2.2.1 rfl rfl

/-- Trije primeri dušenja: pri β < ω₀ korena −β ± iω in rešitev x₀ e^{−βt} cos(ω t + δ); pri β = ω₀ dvojni koren in (A + B t)e^{−βt};
pri β > ω₀ realna negativna korena in vsota dveh pojemajočih eksponentnih funkcij z največ eno ničlo; odvod energije je moč upora −b v² ≤ 0.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#trije-primeri
besedilo: »Pri $\beta < \omega_0$ sta korena kompleksna, $\lambda = -\beta \pm i\omega$, in rešitev je $x_0e^{-\beta t}\cos(\omega t + \delta)$. Pri $\beta = \omega_0$ je dvojni koren in $x = (A + Bt)e^{-\beta t}$. Pri $\beta > \omega_0$ sta oba korena realna in negativna, zato je rešitev vsota dveh pojemajočih eksponentnih funkcij brez nihanja. Moč sile upora je $P = F_uv = -bv^2$, zato je $\mathrm{d}W/\mathrm{d}t = -bv^2 \le 0$.« -/
theorem trije_primeri (m k b : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (hb : 0 < b) (h : Duseno m k b x v a) (h0 : x 0 ≠ 0 ∨ v 0 ≠ 0) :
    (b / (2 * m) < om k m → (∀ l : ℂ, l ^ 2 + 2 * (b / (2 * m) : ℝ) * l + (om k m : ℝ) ^ 2 = 0 ↔
        l = -(b / (2 * m) : ℝ) + Complex.I * √(om k m ^ 2 - (b / (2 * m)) ^ 2) ∨ l = -(b / (2 * m) : ℝ) - Complex.I * √(om k m ^ 2 - (b / (2 * m)) ^ 2)) ∧
        ∃ A δ, 0 ≤ A ∧ ∀ t, x t = A * exp (-(b / (2 * m) * t)) * cos (√(om k m ^ 2 - (b / (2 * m)) ^ 2) * t + δ)) ∧
      (b / (2 * m) = om k m → (∃! l : ℂ, l ^ 2 + 2 * (b / (2 * m) : ℝ) * l + (om k m : ℝ) ^ 2 = 0) ∧
        ∃ A B, ∀ t, x t = (A + B * t) * exp (-(b / (2 * m) * t))) ∧
      (om k m < b / (2 * m) → ∃ l₁ l₂ A B : ℝ, l₁ < 0 ∧ l₂ < 0 ∧ l₁ ≠ l₂ ∧ (∀ l : ℂ, l ^ 2 + 2 * (b / (2 * m) : ℝ) * l + (om k m : ℝ) ^ 2 = 0 ↔ l = l₁ ∨ l = l₂) ∧
        (∀ t, x t = A * exp (l₁ * t) + B * exp (l₂ * t)) ∧ ∀ s t, x s = 0 → x t = 0 → s = t) ∧
      ∀ t, HasDerivAt (fun t => 1 / 2 * m * v t ^ 2 + 1 / 2 * k * x t ^ 2) (-b * v t ^ 2) t ∧ -b * v t ^ 2 ≤ 0 := by
  have hw := om_poz hk hm
  have hβ : 0 < b / (2 * m) := by positivity
  have hd := dus_en hm hk h
  have hE : ∀ t, HasDerivAt (fun t => 1 / 2 * m * v t ^ 2 + 1 / 2 * k * x t ^ 2) (-b * v t ^ 2) t := fun t =>
    (((h.hv t).pow 2).const_mul (1 / 2 * m)).add (((h.hx t).pow 2).const_mul (1 / 2 * k)) |>.congr_deriv
      (by push_cast; linear_combination v t * h.N t)
  generalize b / (2 * m) = β at *
  generalize om k m = w at *
  refine ⟨fun hh => ⟨fun l => ?_, sibko_cos (by gcongr) hd⟩, fun hh => ?_, fun hh => ?_, fun t => ⟨hE t, ?_⟩⟩
  · refine kar_koreni β w l _ ?_
    have : ((√(w ^ 2 - β ^ 2) : ℝ) : ℂ) ^ 2 = (w : ℂ) ^ 2 - β ^ 2 := by
      rw [← Complex.ofReal_pow, Real.sq_sqrt (by nlinarith)]; push_cast; ring
    rw [mul_pow, Complex.I_sq, this]; ring
  · refine ⟨(primer3_obrazci β w hβ hw).2 hh, ?_⟩
    subst hh
    exact ⟨_, _, kriticno hd⟩
  · obtain ⟨h1, h2, h3, h4, h5⟩ := korena hw hh
    refine ⟨-(β - √(β ^ 2 - w ^ 2)), -(β + √(β ^ 2 - w ^ 2)), (v 0 + (β + √(β ^ 2 - w ^ 2)) * x 0) / (β + √(β ^ 2 - w ^ 2) - (β - √(β ^ 2 - w ^ 2))),
      -((v 0 + (β - √(β ^ 2 - w ^ 2)) * x 0) / (β + √(β ^ 2 - w ^ 2) - (β - √(β ^ 2 - w ^ 2)))), by linarith, by linarith, by linarith, fun l => ?_, fun t => ?_,
      fun s t hs ht => nad_nicla h3 h4 h5 hd h0 hs ht⟩
    · have : ((√(β ^ 2 - w ^ 2) : ℝ) : ℂ) ^ 2 = (β : ℂ) ^ 2 - w ^ 2 := by
        rw [← Complex.ofReal_pow, Real.sq_sqrt (by nlinarith)]; push_cast; ring
      rw [kar_koreni β w l _ this]
      push_cast
      constructor <;> rintro (h | h)
      · left; rw [h]; ring
      · right; rw [h]; ring
      · left; rw [h]; ring
      · right; rw [h]; ring
    · rw [nadkriticno h3 h4 h5 hd t, neg_mul, neg_mul]; ring_nf
  · have : 0 ≤ b * v t ^ 2 := by positivity
    linarith
/-- pomozno -/
theorem om51 : om 25 1 = 5 := koren_je (by norm_num) (by norm_num)
example := (trije_primeri 1 25 6 _ _ _ (by norm_num) (by norm_num) (by norm_num) prica_dus (Or.inl (by simp))).1 (by rw [om51]; norm_num)

/-- Ohranitev energije nihala pri poljubnih odklonih: iz m l φ'' = −m g sin φ in izpusta iz mirovanja pri φ₀.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#energija-nihala
besedilo: »**Matematično nihalo pri velikih odklonih.** Iz ohranitve energije $\tfrac{1}{2}ml^2\dot{\varphi}^2 = mgl(\cos\varphi - \cos\varphi_0)$« -/
theorem energija_nihala (m g l φ₀ : ℝ) (φ φ' φ'' : ℝ → ℝ) (h1 : ∀ t, HasDerivAt φ (φ' t) t) (h2 : ∀ t, HasDerivAt φ' (φ'' t) t)
    (h : ∀ t, m * l * φ'' t = -m * g * sin (φ t)) (h0 : φ 0 = φ₀) (h0' : φ' 0 = 0) (t : ℝ) :
    1 / 2 * m * l ^ 2 * φ' t ^ 2 = m * g * l * (cos (φ t) - cos φ₀) := by
  have := konst (fun t => 1 / 2 * m * l ^ 2 * φ' t ^ 2 - m * g * l * cos (φ t)) (fun t =>
    ((((h2 t).pow 2).const_mul (1 / 2 * m * l ^ 2)).sub ((h1 t).cos.const_mul (m * g * l))).congr_deriv
      (by push_cast; linear_combination l * φ' t * h t)) t 0
  simp only [h0, h0'] at this
  linear_combination this
example := energija_nihala 1 9.81 1 π (fun _ => π) (fun _ => 0) (fun _ => 0) (fun t => hasDerivAt_const t π) (fun t => hasDerivAt_const t 0)
  (fun t => by simp) rfl rfl 1

/-- Fizično nihalo pri majhnih odklonih (J φ'' = −m g d φ) ima t₀ = 2π√(J/(m g d)); za J = m l², d = l je to 2π√(l/g).
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#fizicno-nihalo
besedilo: »pri majhnih odklonih $t_0 = 2\pi\sqrt{J/(mgd)}$. Za točkasto maso je $J = ml^2$ in $d = l$, kar da formulo za matematično nihalo.« -/
theorem fizicno_nihalo (J m g d : ℝ) (φ φ' φ'' : ℝ → ℝ) (hJ : 0 < J) (hm : 0 < m) (hg : 0 < g) (hd : 0 < d) (h1 : ∀ t, HasDerivAt φ (φ' t) t)
    (h2 : ∀ t, HasDerivAt φ' (φ'' t) t) (h : ∀ t, J * φ'' t = -m * g * d * φ t) (h0 : φ 0 ≠ 0 ∨ φ' 0 ≠ 0) :
    NihCas φ (2 * π * √(J / (m * g * d))) ∧ ∀ l, J = m * l ^ 2 → d = l → NihCas φ (2 * π * √(l / g)) := by
  have hn : VzmetnoNihanje J (m * g * d) φ φ' φ'' := ⟨h1, h2, fun t => by linear_combination h t⟩
  have := perioda hJ (by positivity) hn h0
  rw [om_T] at this
  refine ⟨this, ?_⟩
  rintro l rfl rfl
  rwa [show m * d ^ 2 / (m * g * d) = d / g by field_simp] at this
example := (fizicno_nihalo (1 * 4 ^ 2) 1 1 4 _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) ((prica 4 1 1 (by norm_num) (by norm_num) (by norm_num)).niha.hx)
  ((prica 4 1 1 (by norm_num) (by norm_num) (by norm_num)).niha.hv) (fun t => by linear_combination 4 * (prica 4 1 1 (by norm_num) (by norm_num) (by norm_num)).niha.N t)
  (Or.inl (by norm_num [px]))).2 4 rfl rfl

/-- V minimumu pri x = 0 s K = W_p''(0) > 0 je W_p'(0) = 0; odstopanje W_p od W_p(0) + W_p''(0)x²/2 je majhno v primeri z x², odstopanje sile −W_p' od
−W_p''(0)x pa majhno v primeri z x; blizu minimuma sila zato res vleče nazaj proti x = 0.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#razvoj-potenciala
besedilo: »**Zakaj je harmonično nihanje tako splošno.** Potencialno energijo okoli minimuma pri $x = 0$ razvijemo v Taylorjevo vrsto: $W_p(x) \approx W_p(0) + \tfrac{1}{2}W_p''(0)x^2$, ker je $W_p'(0) = 0$. Sila $F = -W_p'(x) \approx -W_p''(0)x$ je v prvem približku harmonična s $k = W_p''(0)$, če je $W_p''(0) > 0$.« -/
theorem razvoj_potenciala (W W' : ℝ → ℝ) (K : ℝ) (hK : 0 < K) (h1 : ∀ x, HasDerivAt W (W' x) x) (h2 : HasDerivAt W' K 0) (hmin : IsLocalMin W 0) :
    W' 0 = 0 ∧ (fun x => W x - (W 0 + 1 / 2 * K * x ^ 2)) =o[𝓝 0] (fun x => x ^ 2) ∧ (fun x => -W' x - -K * x) =o[𝓝 0] (fun x => x) ∧
      ∀ᶠ x in 𝓝 0, x ≠ 0 → -W' x * x < 0 := by
  have e0 : W' 0 = 0 := hmin.hasDerivAt_eq_zero (h1 0)
  have o1 : (fun x => W' x - K * x) =o[𝓝 0] (fun x : ℝ => x) := by
    have := h2.isLittleO
    simpa [e0, mul_comm] using this
  refine ⟨e0, ?_, by simpa [neg_mul, ← sub_eq_add_neg, neg_add_eq_sub] using o1.neg_left, ?_⟩
  swap
  · filter_upwards [o1.bound (half_pos hK)] with x hx h0
    rw [Real.norm_eq_abs, Real.norm_eq_abs] at hx
    have hp : 0 < x ^ 2 := by positivity
    have h3 : |(W' x - K * x) * x| ≤ K / 2 * x ^ 2 := by
      rw [abs_mul, ← sq_abs x, pow_two, ← mul_assoc]; gcongr
    have := (abs_le.1 h3).1
    nlinarith
  rw [Asymptotics.isLittleO_iff] at o1 ⊢
  intro c hc
  obtain ⟨r, hr, hb⟩ := Metric.eventually_nhds_iff.1 (o1 hc)
  refine Metric.eventually_nhds_iff.2 ⟨r, hr, fun y hy => ?_⟩
  have hd : ∀ x ∈ Set.uIcc 0 y, HasDerivWithinAt (fun x => W x - (W 0 + 1 / 2 * K * x ^ 2)) (W' x - K * x) (Set.uIcc 0 y) x := fun x _ =>
    ((h1 x).sub (((hasDerivAt_pow 2 x).const_mul (1 / 2 * K)).const_add (W 0))).congr_deriv (by push_cast; ring) |>.hasDerivWithinAt
  have hle : ∀ x ∈ Set.uIcc 0 y, |x| ≤ |y| := fun x hx => by
    have := Set.abs_sub_left_of_mem_uIcc hx
    simpa using this
  have hbd : ∀ x ∈ Set.uIcc 0 y, ‖W' x - K * x‖ ≤ c * |y| := fun x hx => by
    have hxr : dist x 0 < r := by
      rw [dist_zero_right, Real.norm_eq_abs] at hy ⊢; exact (hle x hx).trans_lt hy
    refine (hb hxr).trans ?_
    rw [Real.norm_eq_abs]; have := hle x hx; gcongr
  have := (convex_uIcc 0 y).norm_image_sub_le_of_norm_hasDerivWithin_le hd hbd Set.left_mem_uIcc Set.right_mem_uIcc
  simp only [sub_zero, Real.norm_eq_abs] at this ⊢
  rw [abs_pow, pow_two |y|, ← mul_assoc]
  simpa using this
example := razvoj_potenciala (fun x => 5 + 3 * x ^ 2) (fun x => 6 * x) 6 (by norm_num)
  (fun x => (((hasDerivAt_pow 2 x).const_mul 3).const_add 5).congr_deriv (by push_cast; ring))
  (((hasDerivAt_id' (0 : ℝ)).const_mul 6).congr_deriv (by ring))
  (Filter.Eventually.of_forall fun x => by have : 0 ≤ x ^ 2 := sq_nonneg x
                                           simp; linarith)

/-! ## Preveri se -/

/-- Nihajna časa pri masah m in 4m.
pomozno -/
theorem stirikrat {m k T T' : ℝ} {x v a y w b : ℝ → ℝ} (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a)
    (h' : VzmetnoNihanje (4 * m) k y w b) (h0 : x 0 ≠ 0 ∨ v 0 ≠ 0) (h0' : y 0 ≠ 0 ∨ w 0 ≠ 0) (hT : NihCas x T) (hT' : NihCas y T') :
    T = 2 * π * √(m / k) ∧ √(4 : ℝ) = 2 ∧ T' = 2 * T ∧ T' ≠ 4 * T := by
  have e1 := (nihajni_cas_vzmet m k T x v a hm hk h h0).1 hT
  have e2 := (nihajni_cas_vzmet (4 * m) k T' y w b (by positivity) hk h' h0').1 hT'
  have s : √(4 : ℝ) = 2 := koren_je (by norm_num) (by norm_num)
  have e : T' = 2 * T := by rw [e1, e2, mul_div_assoc, Real.sqrt_mul (by norm_num), s]; ring
  have := hT.1.1
  exact ⟨e1, s, e, by rw [e]; intro hh; linarith⟩

/-- Preveri se (napačna pot): pri štirikratni masi je nihajni čas 2-kraten, ne 4-kraten.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#kviz-masa-napacno
besedilo: »Nihajni čas ni sorazmeren z maso, ampak s korenom mase: pod korenom v $t_0 = 2\pi\sqrt{m/k}$.« -/
theorem kviz_masa_napacno (m k T T' : ℝ) (x v a y w b : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a)
    (h' : VzmetnoNihanje (4 * m) k y w b) (h0 : x 0 ≠ 0 ∨ v 0 ≠ 0) (h0' : y 0 ≠ 0 ∨ w 0 ≠ 0) (hT : NihCas x T) (hT' : NihCas y T') :
    T = 2 * π * √(m / k) ∧ T' ≠ 4 * T := ⟨(stirikrat hm hk h h' h0 h0' hT hT').1, (stirikrat hm hk h h' h0 h0' hT hT').2.2.2⟩
example := kviz_masa_napacno 1 4 _ _ _ _ _ _ _ _ (by norm_num) (by norm_num) ((prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)).niha)
  ((prica (4 * 1) 4 1 (by norm_num) (by norm_num) (by norm_num)).niha) (Or.inl (by norm_num [px])) (Or.inl (by norm_num [px]))
  ((prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)).hT) ((prica (4 * 1) 4 1 (by norm_num) (by norm_num) (by norm_num)).hT)

/-- Preveri se: nihajni čas je sorazmeren s √m, pri štirikratni masi √4 = 2-krat daljši.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#kviz-masa
besedilo: »$t_0 = 2\pi\sqrt{m/k}$, zato je nihajni čas sorazmeren s $\sqrt{m}$; $\sqrt{4} = 2$.« -/
theorem kviz_masa (m k T T' : ℝ) (x v a y w b : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a)
    (h' : VzmetnoNihanje (4 * m) k y w b) (h0 : x 0 ≠ 0 ∨ v 0 ≠ 0) (h0' : y 0 ≠ 0 ∨ w 0 ≠ 0) (hT : NihCas x T) (hT' : NihCas y T') :
    T = 2 * π * √(m / k) ∧ T = 2 * π / √k * √m ∧ √(4 : ℝ) = 2 ∧ T' = 2 * T := by
  obtain ⟨h1, h2, h3, -⟩ := stirikrat hm hk h h' h0 h0' hT hT'
  exact ⟨h1, by rw [h1, Real.sqrt_div hm.le]; ring, h2, h3⟩
example := kviz_masa 1 4 _ _ _ _ _ _ _ _ (by norm_num) (by norm_num) ((prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)).niha)
  ((prica (4 * 1) 4 1 (by norm_num) (by norm_num) (by norm_num)).niha) (Or.inl (by norm_num [px])) (Or.inl (by norm_num [px]))
  ((prica 1 4 1 (by norm_num) (by norm_num) (by norm_num)).hT) ((prica (4 * 1) 4 1 (by norm_num) (by norm_num) (by norm_num)).hT)

/-- Preveri se: za x = 0,10 cos(4,0 t) je največja hitrost 0,40 m/s; 1,6 je največji pospešek, ne hitrost.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#kviz-hitrost
besedilo: »$v_{\max} = \omega_0x_0 = 4{,}0\,\mathrm{s^{-1}} \cdot 0{,}10\,\mathrm{m} = 0{,}40\,\mathrm{m/s}$. $1{,}6$ je največji pospešek v $\mathrm{m/s^2}$.« -/
theorem kviz_hitrost (x v a : ℝ → ℝ) (V B : ℝ) (hx : ∀ t, HasDerivAt x (v t) t) (hv : ∀ t, HasDerivAt v (a t) t)
    (h : ∀ t, x t = 0.10 * cos (4.0 * t)) (hV : Najv v V) (hB : Najv a B) :
    V = 4.0 * 0.10 ∧ V = 0.40 ∧ B = 1.6 ∧ V ≠ 1.6 := by
  have h' : ∀ t, x t = 0.10 * cos (4.0 * t + 0) := fun t => by rw [add_zero, h]
  have hp := hitrost_in_pospesek 4.0 0.10 0 x v a hx hv h'
  obtain ⟨-, n1, n2⟩ := najvecje (by norm_num) (by norm_num) h' (fun t => (hp t).1) (fun t => (hp t).2.1)
  have e1 := hV.unique n1; have e2 := hB.unique n2
  exact ⟨e1, by rw [e1]; norm_num, by rw [e2]; norm_num, by rw [e1]; norm_num⟩
example := kviz_hitrost (fun t => 0.10 * cos (4.0 * t)) (fun t => -4.0 * 0.10 * sin (4.0 * t + 0)) (fun t => -4.0 ^ 2 * 0.10 * cos (4.0 * t + 0)) _ _
  (fun t => by simpa using (cos_resi 4.0 0.10 0 t).1) (fun t => (cos_resi 4.0 0.10 0 t).2) (fun _ => rfl)
  ((najvecje (A := 0.10) (w := 4.0) (δ := 0) (x := fun t => 0.10 * cos (4.0 * t + 0)) (by norm_num) (by norm_num) (fun _ => rfl) (fun _ => rfl) (fun _ => rfl)).2.1)
  ((najvecje (A := 0.10) (w := 4.0) (δ := 0) (x := fun t => 0.10 * cos (4.0 * t + 0)) (by norm_num) (by norm_num) (fun _ => rfl) (fun _ => rfl) (fun _ => rfl)).2.2)

/-- Preveri se: nihalo z l = 1,0 m ima t₀ ≈ 2,0 s; 0,32 s je √(l/g) brez faktorja 2π in ni nihajni čas.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#kviz-nihalo
besedilo: »$t_0 = 2\pi\sqrt{1{,}0/9{,}81}\,\mathrm{s} \approx 2{,}0\,\mathrm{s}$. $0{,}32\,\mathrm{s}$ je $\sqrt{l/g}$ brez faktorja $2\pi$.« -/
theorem kviz_nihalo (T : ℝ) (φ φ' φ'' : ℝ → ℝ) (h1 : ∀ t, HasDerivAt φ (φ' t) t) (h2 : ∀ t, HasDerivAt φ' (φ'' t) t)
    (h : ∀ t, 1.0 * φ'' t = -9.81 * φ t) (h0 : φ 0 ≠ 0 ∨ φ' 0 ≠ 0) (hT : NihCas φ T) :
    T = 2 * π * √(1.0 / 9.81) ∧ |T - 2.0| < 0.05 ∧ |√(1.0 / 9.81 : ℝ) - 0.32| < 0.005 ∧ √(1.0 / 9.81) ≠ T := by
  have e := hT.unique (malo_nihalo (m := 1) (g := 9.81) (l := 1.0) (by norm_num) (by norm_num) (by norm_num) h1 h2
    (fun t => by have := h t; simpa only [one_mul, neg_mul] using this) h0).2
  obtain ⟨r1, r2⟩ := koren_med (u := 1.0 / 9.81) (lo := 0.3192) (hi := 0.3193) (by norm_num) (by norm_num) (by norm_num)
  have p := pim
  have b1 : 2.005 < T := by rw [e]; nlinarith
  have b2 : T < 2.007 := by rw [e]; nlinarith
  exact ⟨e, med (by linarith) (by linarith), med (by linarith) (by linarith), by linarith⟩
example := kviz_nihalo _ _ _ _ ((prica 1.0 9.81 1 (by norm_num) (by norm_num) (by norm_num)).niha.hx) ((prica 1.0 9.81 1 (by norm_num) (by norm_num) (by norm_num)).niha.hv)
  ((prica 1.0 9.81 1 (by norm_num) (by norm_num) (by norm_num)).niha.N) (Or.inl (by norm_num [px])) ((prica 1.0 9.81 1 (by norm_num) (by norm_num) (by norm_num)).hT)

/-- Preveri se (napačna pot): pri polovični amplitudi energija ni polovična.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#kviz-energija-napacno
besedilo: »Energija ni sorazmerna z amplitudo, ampak z njenim kvadratom, $W = \tfrac{1}{2}kx_0^2$.« -/
theorem kviz_energija_napacno (k A W W' : ℝ) (hk : 0 < k) (hA : 0 < A) (h : W = 1 / 2 * k * A ^ 2) (h' : W' = 1 / 2 * k * (A / 2) ^ 2) :
    W' = (1 / 2) ^ 2 * W ∧ W' ≠ 1 / 2 * W := by
  have e : W' = (1 / 2) ^ 2 * W := by rw [h, h']; ring
  have : 0 < W := by rw [h]; positivity
  exact ⟨e, by rw [e]; intro hh; linarith⟩
example := kviz_energija_napacno 1 2 _ _ (by norm_num) (by norm_num) rfl rfl

/-- Preveri se: šibko dušeno nihanje z amplitudo x₀ e^{−βt}; ko se ta razpolovi, ostane (1/2)² = 1/4 energije, ne (1/2)³.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#kviz-energija
besedilo: »Energija je sorazmerna s kvadratom amplitude: $(1/2)^2 = 1/4$.« -/
theorem kviz_energija (k A β t : ℝ) (hk : 0 < k) (hA : 0 < A) (h : A * exp (-(β * t)) = A / 2) :
    1 / 2 * k * (A * exp (-(β * t))) ^ 2 = (1 / 2) ^ 2 * (1 / 2 * k * A ^ 2) ∧ ((1 / 2) ^ 2 : ℝ) = 1 / 4 ∧
      1 / 2 * k * (A * exp (-(β * t))) ^ 2 ≠ (1 / 2) ^ 3 * (1 / 2 * k * A ^ 2) := by
  have : 0 < k * A ^ 2 := by positivity
  rw [h]; exact ⟨by ring, by norm_num, by intro hh; linarith⟩
example := kviz_energija 1 2 (log 2) 1 (by norm_num) (by norm_num) (by rw [mul_one, exp_neg, exp_log (by norm_num)]; norm_num)

/-- Preveri se: krožna frekvenca tona A je 2π·440 ≈ 2760 s⁻¹ (na tri mesta), torej ni 440.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#kviz-krozna
besedilo: »Krožna frekvenca je $2\pi$-krat večja, $\omega = 2\pi\nu \approx 2760\,\mathrm{s^{-1}}$.« -/
theorem kviz_krozna (w ν : ℝ) (h : w = 2 * π * ν) (hν : ν = 440) : w / ν = 2 * π ∧ |w - 2760| < 5 ∧ w ≠ 440 := by
  have p := pim
  subst hν; subst h
  exact ⟨by field_simp, med (by linarith) (by linarith), by linarith⟩
example := kviz_krozna _ 440 rfl rfl

/-- Preveri se: če v času t telo naredi N celih nihajev z nihajnim časom t₀ (N·t₀ = t), je N/t = 1/t₀; v 1 s jih je ν.
trditev: UNI-ULFKKT-FIZ/harmonicno-nihanje#kviz-frekvenca
besedilo: »Frekvenca $\nu = 1/t_0$ je število nihajev v sekundi, enota $\mathrm{Hz} = \mathrm{s^{-1}}$.« -/
theorem kviz_frekvenca (N t t₀ : ℝ) (ht : 0 < t) (h0 : 0 < t₀) (h : N * t₀ = t) : N / t = 1 / t₀ ∧ (t = 1 → N = 1 / t₀) := by
  subst h
  have hN : N ≠ 0 := fun hh => by rw [hh, zero_mul] at ht; exact lt_irrefl _ ht
  exact ⟨by field_simp, fun hh => eq_one_div_of_mul_eq_one_left hh⟩
example := (kviz_frekvenca 440 1 (1 / 440) (by norm_num) (by norm_num) (by norm_num)).2 rfl

end Evklid.Lekcije.UNI_ULFKKT_FIZ.HarmonicnoNihanje
