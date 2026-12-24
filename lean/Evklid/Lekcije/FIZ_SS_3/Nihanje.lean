/-
vir: content/lessons/FIZ-SS-3/nihanje.md
sha256: 753268aa84ca2a08e6061188d3da2a4edb2b1ebef8ab9fb14ca733ad03ebb7e1
Model: količine so realna števila v osnovnih enotah SI (kg, N/m, m, s, J); cm je faktor `cm`, stopinje `st x` = x·π/180.
Nihanje uteži na vzmeti (`VzmetnoNihanje m k x v a`): hitrost v je odvod odmika x, pospešek a odvod hitrosti, 2. Newtonov
zakon m·a = −k·x (x od ravnovesne lege); iz njega so izpeljani x(t), v(t), a(t), nihajni čas (najmanjša perioda) in
ohranitev energije. Matematično nihalo pri majhnih odmikih je isto nihanje s k = m g/l (tangentna komponenta teže
−m g φ, φ = x/l, sin φ ≈ φ). `T0v m k` = 2π√(m/k), `T0n l g` = 2π√(l/g). Nitno nihalo: energija m g h se pretvori v
m v²/2. Pri zaokroženih vrednostih so dokazane meje, ki ustrezajo zapisanim mestom.
Ni v Leanu: izmerjeni časi (0,63 s, 0,89 s; dokazano, da se obrazec z njimi ujema), dušenje in resnične izgube; da je
sin φ ≈ φ dober približek in tabela podaljšanja nihajnega časa pri 10°, 30°, 60° ter zamuda ure (eliptični integral);
definicije odmika, amplitude in frekvence same; preglednica dvojčkov razen nihajnega časa (analogija); zakaj vročina
podaljša palico; zgodbe (metronom, Galilei, Huygens), risbe in simulacije.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_3.Nihanje

open Real

/-! ## Osnove -/

/-- Centimeter v metrih. -/
noncomputable def cm : ℝ := 0.01
/-- Kot x stopinj v radianih. -/
noncomputable def st (x : ℝ) : ℝ := x * π / 180
/-- Nihajni čas uteži na vzmeti. -/
noncomputable def T0v (m k : ℝ) : ℝ := 2 * π * √(m / k)
/-- Nihajni čas matematičnega nihala. -/
noncomputable def T0n (l g : ℝ) : ℝ := 2 * π * √(l / g)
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

/-- Zveza med nihajnim časom in krožno frekvenco.
pomozno -/
theorem T0v_om (k m : ℝ) : T0v m k = 2 * π / om k m := by
  rw [T0v, om, ← inv_div k m, Real.sqrt_inv]; rfl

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
    (hv : v 0 = 0) : IsLeast {T | 0 < T ∧ ∀ t, x (t + T) = x t} (T0v m k) := by
  have hw := om_poz hk hm
  have e : ∀ t, x t = x 0 * cos (om k m * t) := fun t => by rw [(resitev hm hk h t).1, hv]; ring
  rw [T0v_om]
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

/-- Energija nihanja m v²/2 + k x²/2 se ohranja.
pomozno -/
theorem energija {m k : ℝ} {x v a : ℝ → ℝ} (h : VzmetnoNihanje m k x v a) (t s : ℝ) :
    1 / 2 * m * v t ^ 2 + 1 / 2 * k * x t ^ 2 = 1 / 2 * m * v s ^ 2 + 1 / 2 * k * x s ^ 2 := by
  refine konst (fun t => 1 / 2 * m * v t ^ 2 + 1 / 2 * k * x t ^ 2) (fun t => ?_) t s
  refine ((((h.hv t).pow 2).const_mul (1 / 2 * m)).add (((h.hx t).pow 2).const_mul (1 / 2 * k))).congr_deriv ?_
  push_cast; linear_combination v t * h.N t

/-- Meje za 2π√x iz mej za √x.
pomozno -/
theorem ocena (x a b lo hi : ℝ) (ha : 0 ≤ a) (hb : 0 < b) (h1 : a ^ 2 < x) (h2 : x < b ^ 2)
    (h3 : lo ≤ 2 * 3.1415 * a) (h4 : 2 * 3.1416 * b ≤ hi) : lo < 2 * π * √x ∧ 2 * π * √x < hi := by
  have p1 := pi_gt_d4; have p2 := pi_lt_d4
  have s1 : a < √x := Real.lt_sqrt_of_sq_lt h1
  have s2 : √x < b := (Real.sqrt_lt' hb).2 h2
  constructor <;> nlinarith

/-- pomozno -/
theorem cos30 : cos (st 30) = √3 / 2 := by
  rw [show st 30 = π / 6 by unfold st; ring, cos_pi_div_six]
/-- pomozno -/
theorem koren3 : 1.732 < √3 ∧ √3 < 1.7321 :=
  ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩

/-- Meje za cos 2 in sin 2 (radiani).
pomozno -/
theorem sin2_cos2 : 0.905 < sin 2 ∧ sin 2 < 0.9098 ∧ -0.4165 < cos 2 ∧ cos 2 < -0.4155 := by
  have p1 := pi_gt_d4; have p2 := pi_lt_d4
  obtain ⟨y, hy⟩ : ∃ y, y = 2 - π / 2 := ⟨_, rfl⟩
  have y1 : 0.4292 ≤ y := by rw [hy]; linarith
  have y2 : y ≤ 0.42925 := by rw [hy]; linarith
  have hs : sin 2 = cos y := by rw [hy, cos_sub_pi_div_two]
  have hc : cos 2 = -sin y := by rw [hy, sin_sub_pi_div_two, neg_neg]
  have ha : |y| = y := abs_of_nonneg (by linarith)
  have b1 := abs_le.1 (cos_bound (x := y) (by rw [ha]; linarith))
  have b2 := abs_le.1 (sin_bound (x := y) (by rw [ha]; linarith))
  rw [ha] at b1 b2
  have q1 : 0.4292 ^ 2 ≤ y ^ 2 := by gcongr
  have q2 : y ^ 2 ≤ 0.42925 ^ 2 := by gcongr
  have c1 : 0.4292 ^ 3 ≤ y ^ 3 := by gcongr
  have c2 : y ^ 3 ≤ 0.42925 ^ 3 := by gcongr
  have d2 : y ^ 4 ≤ 0.42925 ^ 4 := by gcongr
  have e2 : y ^ 5 ≤ 0.42925 ^ 5 := by gcongr
  norm_num at q1 q2 c1 c2 d2 e2
  rw [hs, hc]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith [b1.1, b1.2, b2.1, b2.2]

/-- Meje za cos 0,5 in sin 0,5 (radiani).
pomozno -/
theorem pol_radiana : 0.871 < cos 0.5 ∧ cos 0.5 < 0.879 ∧ 0.478 < sin 0.5 ∧ sin 0.5 < 0.48 := by
  have b1 := abs_le.1 (cos_bound (x := 0.5) (by rw [abs_of_nonneg] <;> norm_num))
  have b2 := abs_le.1 (sin_bound (x := 0.5) (by rw [abs_of_nonneg] <;> norm_num))
  rw [abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 0.5)] at b1 b2
  norm_num at b1 b2 ⊢
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith [b1.1, b1.2, b2.1, b2.2]

/-- Meje za cos 20° iz cos 60° = 4c³ − 3c, za sin 20° iz sin 60° = 3s − 4s³.
pomozno -/
theorem dvajset : 0.9396 < cos (st 20) ∧ cos (st 20) < 0.9398 ∧ 0.3418 < sin (st 20) ∧ sin (st 20) < 0.3422 := by
  have hp := pi_pos
  have h3 : cos (st 20) * (4 * cos (st 20) ^ 2 - 3) = 1 / 2 := by
    have := cos_three_mul (st 20)
    rw [show 3 * st 20 = π / 3 by unfold st; ring, cos_pi_div_three] at this
    linarith
  have hc : 1 / 2 < cos (st 20) := by
    rw [← cos_pi_div_three]
    have e : st 20 = π / 9 := by unfold st; ring
    rw [e]
    refine cos_lt_cos_of_nonneg_of_le_pi_div_two ?_ ?_ ?_ <;> linarith
  have hs : 0 < sin (st 20) := sin_pos_of_pos_of_lt_pi (by unfold st; positivity) (by unfold st; linarith)
  have hq := sin_sq_add_cos_sq (st 20)
  generalize cos (st 20) = c at *
  generalize sin (st 20) = s at *
  have c0 : 0.866 < c := by
    by_contra hh
    have : 4 * c ^ 2 - 3 ≤ 0 := by nlinarith
    nlinarith
  have c1 : 0.9396 < c := by
    by_contra hh
    have a1 : 4 * c ^ 2 - 3 ≤ 4 * 0.9396 ^ 2 - 3 := by nlinarith
    have a2 : 0 < 4 * c ^ 2 - 3 := by by_contra h'; nlinarith
    nlinarith
  have c2 : c < 0.9398 := by
    by_contra hh
    have a1 : 4 * 0.9398 ^ 2 - 3 ≤ 4 * c ^ 2 - 3 := by nlinarith
    nlinarith
  refine ⟨c1, c2, ?_, ?_⟩ <;> nlinarith

/-! ## Razlaga 1 in 2 -/

/-- Razlaga 1: 10 nihajev v 6,3 s da t₀ = 0,63 s in frekvenco približno 1,6 Hz.
trditev: FIZ-SS-3/nihanje#stoparica
besedilo: »S štoparico izmerimo $10$ nihajev v $6{,}3\,\mathrm{s}$. En nihaj torej traja $t_0 = 0{,}63\,\mathrm{s}$, frekvenca je približno $1{,}6\,\mathrm{Hz}$.« -/
theorem stoparica (t : ℝ) (h : 10 * t = 6.3) : t = 0.63 ∧ |1 / t - 1.6| < 0.05 := by
  have h' : t = 0.63 := by linarith
  subst h'; refine ⟨rfl, ?_⟩
  rw [abs_lt]; norm_num

example := stoparica 0.63 (by norm_num)

/-- Razlaga 1: v ravnovesni legi raztezek s uravnoteži težo (k s = m g); pri odmiku x navzdol je rezultanta teže in sile
vzmeti −k x: velikosti k|x| in usmerjena proti ravnovesni legi.
trditev: FIZ-SS-3/nihanje#rezultanta
besedilo: »Njuna rezultanta vedno kaže proti ravnovesni legi in je sorazmerna z odmikom: $F = k x$.« -/
theorem rezultanta (m g k s x : ℝ) (hk : 0 < k) (h : k * s = m * g) :
    m * g - k * (s + x) = -k * x ∧ |m * g - k * (s + x)| = k * |x| ∧ (x ≠ 0 → (m * g - k * (s + x)) * x < 0) := by
  have e : m * g - k * (s + x) = -k * x := by linarith
  refine ⟨e, by rw [e, abs_mul, abs_neg, abs_of_pos hk], fun hx => ?_⟩
  rw [e]; have : 0 < x ^ 2 := by positivity
  nlinarith

example := (rezultanta 0.4 10 40 0.1 0.05 (by norm_num) (by norm_num)).2.2 (by norm_num)

/-- Razlaga 1 (tabela): 5 cm nad ali pod ravnovesno lego je rezultanta velika 2 N in nasprotna odmiku (spodaj
kaže gor), hitrost v skrajni legi pa 0.
trditev: FIZ-SS-3/nihanje#skrajna-lega
besedilo: »| spodaj, $5\,\mathrm{cm}$ | $2\,\mathrm{N}$ gor | $0$ |« -/
theorem skrajna_lega (x v a : ℝ → ℝ) (h : VzmetnoNihanje 0.4 40 x v a) (t : ℝ) (hx : |x t| = 5 * cm)
    (hE : 1 / 2 * 0.4 * v t ^ 2 + 1 / 2 * 40 * x t ^ 2 = 1 / 2 * 40 * (5 * cm) ^ 2) :
    |0.4 * a t| = 2 ∧ 0.4 * a t * x t < 0 ∧ v t = 0 := by
  refine ⟨by rw [h.N, abs_mul, hx, cm]; norm_num, ?_, ?_⟩
  · rw [h.N, mul_assoc, ← sq, ← sq_abs (x t), hx, cm]; norm_num
  · rw [← sq_abs (x t), hx] at hE
    exact pow_eq_zero_iff (two_ne_zero) |>.1 (by linarith)

example := skrajna_lega _ _ _ zgled_cos 0 (by norm_num [cm]) (by norm_num [cm])

/-- Razlaga 1 (tabela): v ravnovesni legi je rezultanta nič, hitrost pa po velikosti največja.
trditev: FIZ-SS-3/nihanje#ravnovesna-lega
besedilo: »| ravnovesna, $x = 0$ | $0$ | največja |« -/
theorem ravnovesna_lega (m k : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a) (t : ℝ)
    (hx : x t = 0) : m * a t = 0 ∧ ∀ s, |v s| ≤ |v t| := by
  refine ⟨by rw [h.N, hx, mul_zero], fun s => ?_⟩
  have e := energija h s t
  rw [hx] at e
  refine sq_le_sq.1 ?_
  have : 0 ≤ k * x s ^ 2 := by positivity
  nlinarith

example := ravnovesna_lega _ _ _ _ _ (by norm_num) (by norm_num) zgled_sin 0 (by simp)

/-- Razlaga 2: dvakratna masa podaljša nihajni čas √2 ≈ 1,41-krat, ne dvakrat; trša vzmet ga skrajša; za 0,8 kg in
40 N/m da obrazec 0,89 s.
trditev: FIZ-SS-3/nihanje#dvojna-masa
besedilo: »**2. Spreminjamo en podatek naenkrat.** Utež zamenjamo z dvakrat težjo, $0{,}8\,\mathrm{kg}$. Izmerimo $t_0 = 0{,}89\,\mathrm{s}$. Nihajni čas se ni podvojil, povečal se je približno $1{,}41$-krat, to je $\sqrt{2}$-krat. Trša vzmet (večji $k$) pa nihajni čas skrajša.« -/
theorem dvojna_masa (m k k' : ℝ) (hm : 0 < m) (hk : 0 < k) (hkk : k < k') :
    T0v (2 * m) k = √2 * T0v m k ∧ T0v (2 * m) k ≠ 2 * T0v m k ∧ |√2 - 1.41| < 0.005 ∧ T0v m k' < T0v m k ∧
      |T0v 0.8 40 - 0.89| < 0.005 := by
  have s1 : (1.414 : ℝ) < √2 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have s2 : √2 < 1.415 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have hp := pi_pos
  have e : T0v (2 * m) k = √2 * T0v m k := by
    rw [T0v, T0v, mul_div_assoc, Real.sqrt_mul (by norm_num)]; ring
  have hT : 0 < T0v m k := by unfold T0v; positivity
  refine ⟨e, fun h => by rw [e] at h; nlinarith, by rw [abs_lt]; constructor <;> linarith, ?_, ?_⟩
  · unfold T0v
    have : √(m / k') < √(m / k) := Real.sqrt_lt_sqrt (by have := hk.trans hkk; positivity) (by gcongr)
    gcongr
  · obtain ⟨h1, h2⟩ := ocena (0.8 / 40) 0.1414 0.1415 0.888 0.8895 (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num) (by norm_num)
    rw [T0v, abs_lt]; constructor <;> linarith

example := dvojna_masa 0.4 40 50 (by norm_num) (by norm_num) (by norm_num)

/-! ## Razlaga 3: nihajni čas -/

/-- Razlaga 3: iz m·a = −k·x: utež, spuščena iz odmika x(0) ≠ 0, se prvič vrne v isto stanje po času 2π√(m/k)
(najmanjša perioda, neodvisna od amplitude x(0)).
trditev: FIZ-SS-3/nihanje#nihajni-cas-vzmet
besedilo: »$$t_0 = 2\pi\sqrt{\frac{m}{k}}$$« -/
theorem nihajni_cas_vzmet (m k : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a)
    (hx : x 0 ≠ 0) (hv : v 0 = 0) : IsLeast {T | 0 < T ∧ ∀ t, x (t + T) = x t} (2 * π * √(m / k)) :=
  perioda hm hk h hx hv

example := nihajni_cas_vzmet _ _ _ _ _ (by norm_num) (by norm_num) zgled_cos (by norm_num) (by simp)

/-- pomozno -/
theorem T0v_mono (m m' k : ℝ) (hm : 0 < m) (hk : 0 < k) (h : m < m') : T0v m k < T0v m' k := by
  have hp := pi_pos
  unfold T0v
  have : √(m / k) < √(m' / k) := Real.sqrt_lt_sqrt (by positivity) (by gcongr)
  gcongr
/-- pomozno -/
theorem T0v_anti (m k k' : ℝ) (hm : 0 < m) (hk : 0 < k) (h : k < k') : T0v m k' < T0v m k :=
  (dvojna_masa m k k' hm hk h).2.2.2.1

/-- pomozno -/
theorem T0v_desetina (m k : ℝ) (h : m / k = 0.01) : T0v m k = 2 * π * 0.1 := by
  rw [T0v, h, show (0.01 : ℝ) = 0.1 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- Razlaga 3: za 0,4 kg in 40 N/m je t₀ = 0,628 s (na tisočinko), kar je zaokroženo izmerjenih 0,63 s; težja utež
niha počasneje, trša vzmet hitreje.
trditev: FIZ-SS-3/nihanje#preverba-obrazca
besedilo: »Preverimo na našem primeru: $t_0 = 2\pi\sqrt{\dfrac{0{,}4}{40}} \approx 0{,}628\,\mathrm{s}$, kar se ujema z meritvijo. Masa je v števcu: težja utež niha počasneje. Koeficient vzmeti je v imenovalcu: trša vzmet niha hitreje.« -/
theorem preverba_obrazca (m m' k k' : ℝ) (hm : 0 < m) (hk : 0 < k) (h1 : m < m') (h2 : k < k') :
    |T0v 0.4 40 - 0.628| < 0.0005 ∧ |T0v 0.4 40 - 0.63| < 0.005 ∧ T0v m k < T0v m' k ∧ T0v m k' < T0v m k := by
  have p1 := pi_gt_d4; have p2 := pi_lt_d4
  refine ⟨?_, ?_, T0v_mono m m' k hm hk h1, T0v_anti m k k' hm hk h2⟩ <;>
    rw [T0v_desetina _ _ (by norm_num), abs_lt] <;> constructor <;> linarith

example := preverba_obrazca 1 2 3 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 3 (drsnik): štirikratna masa pomeni dvakrat daljši nihajni čas; 1,6 kg je štirikrat 0,4 kg.
trditev: FIZ-SS-3/nihanje#stirikratna-masa
besedilo: »štirikratna masa pomeni dvakrat daljši nihajni čas.« -/
theorem stirikratna_masa (m k : ℝ) : T0v (4 * m) k = 2 * T0v m k ∧ (1.6 : ℝ) = 4 * 0.4 := by
  refine ⟨?_, by norm_num⟩
  rw [T0v, T0v, mul_div_assoc, Real.sqrt_mul (by norm_num), show (4 : ℝ) = 2 ^ 2 by norm_num,
    Real.sqrt_sq (by norm_num)]
  ring

/-! ## Razlaga 4: matematično nihalo -/

/-- pomozno -/
theorem T0n_je_T0v (m l g : ℝ) (hm : m ≠ 0) : T0v m (m * g / l) = T0n l g := by
  rw [T0v, T0n]; congr 2
  by_cases hl : l = 0
  · simp [hl]
  by_cases hg : g = 0
  · simp [hg]
  field_simp

/-- Razlaga 4: matematično nihalo pri majhnih odmikih (m·a = −(m g/l)·x) ima nihajni čas 2π√(l/g); masa se pokrajša.
trditev: FIZ-SS-3/nihanje#nihajni-cas-nihalo
besedilo: »$$t_0 = 2\pi\sqrt{\frac{l}{g}}$$« -/
theorem nihajni_cas_nihalo (m l g : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hl : 0 < l) (hg : 0 < g)
    (h : VzmetnoNihanje m (m * g / l) x v a) (hx : x 0 ≠ 0) (hv : v 0 = 0) :
    IsLeast {T | 0 < T ∧ ∀ t, x (t + T) = x t} (2 * π * √(l / g)) := by
  have := perioda hm (by positivity) h hx hv
  rwa [T0n_je_T0v m l g hm.ne'] at this

example := nihajni_cas_nihalo 0.4 0.1 10 _ _ _ (by norm_num) (by norm_num) (by norm_num)
  (by rw [show (0.4 * 10 / 0.1 : ℝ) = 40 by norm_num]; exact zgled_cos) (by norm_num) (by simp)

/-- Razlaga 4: nihalo z dolžino 1 m: t₀ ≈ 2,0 s; po pol nihaja (približno 1 s) je v nasprotni skrajni legi.
trditev: FIZ-SS-3/nihanje#sekundno-nihalo
besedilo: »Nihalo z dolžino $1\,\mathrm{m}$ ima nihajni čas okoli $2{,}0\,\mathrm{s}$, zato vsako sekundo preide iz ene skrajne lege v drugo.« -/
theorem sekundno_nihalo :
    |T0n 1 9.81 - 2.0| < 0.05 ∧ |T0n 1 9.81 / 2 - 1| < 0.05 ∧
      ∀ x₀ : ℝ, x₀ * cos (2 * π / T0n 1 9.81 * (T0n 1 9.81 / 2)) = -x₀ := by
  obtain ⟨h1, h2⟩ := ocena (1 / 9.81) 0.319 0.32 2.004 2.02 (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num) (by norm_num)
  change 2.004 < T0n 1 9.81 at h1
  change T0n 1 9.81 < 2.02 at h2
  refine ⟨by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith, fun x₀ => ?_⟩
  have h0 : T0n 1 9.81 ≠ 0 := by linarith
  rw [show 2 * π / T0n 1 9.81 * (T0n 1 9.81 / 2) = π by field_simp, cos_pi]; ring

/-- Razlaga 4 (premisli): enaka sila F težjo utež pospeši manj; pri nihalu sta pri dvakratni masi teža in masa dvakratni,
zato je pospešek komponente teže (m g sin φ)/m enak.
trditev: FIZ-SS-3/nihanje#masa-in-pospesek
besedilo: »Pri vzmeti je sila, ki vleče nazaj, odvisna le od vzmeti ($F = kx$); težjo utež enaka sila pospeši manj. Pri matematičnem nihalu silo, ki vleče nazaj, da teža. Dvakrat težja utež ima dvakrat večjo težo, a tudi dvakrat večjo maso, ki jo mora ta sila pospeševati, zato ostane pospešek enak.« -/
theorem masa_in_pospesek (F m m' g φ : ℝ) (hF : 0 < F) (hm : 0 < m) (h : m < m') :
    F / m' < F / m ∧ 2 * m * g = 2 * (m * g) ∧ 2 * m * g * sin φ / (2 * m) = m * g * sin φ / m := by
  refine ⟨by gcongr, by ring, by field_simp⟩

example := masa_in_pospesek 2 1 2 10 1 (by norm_num) (by norm_num) (by norm_num)

/-! ## Razlaga 5: energija -/

/-- Razlaga 5: delo, ki ga opraviš proti sili vzmeti k x od 0 do x₀ (prožnostna energija v skrajni legi).
trditev: FIZ-SS-3/nihanje#proznostna-energija
besedilo: »$$W = \frac{1}{2} k x_0^2$$« -/
theorem proznostna_energija (k x₀ : ℝ) : ∫ x in (0 : ℝ)..x₀, k * x = 1 / 2 * k * x₀ ^ 2 := by
  rw [intervalIntegral.integral_const_mul, integral_id]; ring

/-- Razlaga 5: energija iz skrajne lege (x₀, v = 0) je v ravnovesni legi vsa kinetična, m v₀²/2.
trditev: FIZ-SS-3/nihanje#kineticna-energija
besedilo: »$$W = \frac{1}{2} m v_0^2$$« -/
theorem kineticna_energija (m k W : ℝ) (x v a : ℝ → ℝ) (h : VzmetnoNihanje m k x v a) (s t : ℝ) (hs : v s = 0)
    (ht : x t = 0) (hW : W = 1 / 2 * k * x s ^ 2) : W = 1 / 2 * m * v t ^ 2 := by
  have := energija h s t
  rw [hs, ht] at this; rw [hW]; linarith

example := kineticna_energija _ _ (1 / 2 * 40 * 0.05 ^ 2) _ _ _ zgled_cos 0 (π / 20) (by simp)
  (by simp [show 10 * (π / 20) = π / 2 by ring]) (by simp)

/-- Največja hitrost iz energije.
pomozno -/
theorem hitrost_iz_energije (W m v : ℝ) (hm : 0 < m) (hW : 0 ≤ W) (hv : 0 ≤ v) :
    W = 1 / 2 * m * v ^ 2 ↔ v = √(2 * W / m) := by
  constructor
  · intro h
    rw [h, show 2 * (1 / 2 * m * v ^ 2) / m = v ^ 2 by field_simp, Real.sqrt_sq hv]
  · intro h
    rw [h, Real.sq_sqrt (by positivity)]; field_simp

/-- Razlaga 5: za utež 0,4 kg na vzmeti 40 N/m z amplitudo 5 cm je W = 0,05 J in v₀ = 0,5 m/s.
trditev: FIZ-SS-3/nihanje#energija-zgleda
besedilo: »Za naš primer je $W = 0{,}05\,\mathrm{J}$ in $v_0 = 0{,}5\,\mathrm{m/s}$.« -/
theorem energija_zgleda (W v₀ : ℝ) (hv : 0 ≤ v₀) (h1 : W = 1 / 2 * 40 * (5 * cm) ^ 2)
    (h2 : W = 1 / 2 * 0.4 * v₀ ^ 2) : W = 0.05 ∧ v₀ = 0.5 := by
  have hW : W = 0.05 := by rw [h1, cm]; norm_num
  refine ⟨hW, ?_⟩
  rw [hW] at h2
  exact (pow_left_inj₀ hv (by norm_num) two_ne_zero).1 (by linarith)

example := energija_zgleda 0.05 0.5 (by norm_num) (by norm_num [cm]) (by norm_num)

/-- Lega uteži na niti dolžine l pri odklonu φ (obesišče v izhodišču, os y navzgor). -/
noncomputable def legaNiti (l φ : ℝ) : ℝ × ℝ := (l * sin φ, -(l * cos φ))

/-- Razlaga 5: dvig nad najnižjo lego (φ = 0) je l(1 − cos φ₀); utež je ves čas l od obesišča.
trditev: FIZ-SS-3/nihanje#dvig
besedilo: »$$h = l(1 - \cos\varphi_0)$$« -/
theorem dvig (l φ₀ : ℝ) : (legaNiti l φ₀).2 - (legaNiti l 0).2 = l * (1 - cos φ₀) ∧
    (legaNiti l φ₀).1 ^ 2 + (legaNiti l φ₀).2 ^ 2 = l ^ 2 := by
  constructor
  · simp [legaNiti]; ring
  · simp only [legaNiti]; linear_combination l ^ 2 * sin_sq_add_cos_sq φ₀

/-- Razlaga 5: iz m g h = m v₀²/2 se masa pokrajša (m ≠ 0).
trditev: FIZ-SS-3/nihanje#masa-se-pokrajsa
besedilo: »Iz enačbe $mgh = \dfrac{1}{2} m v_0^2$ se masa pokrajša:« -/
theorem masa_se_pokrajsa (m g h v₀ : ℝ) (hm : m ≠ 0) : m * g * h = 1 / 2 * m * v₀ ^ 2 ↔ g * h = 1 / 2 * v₀ ^ 2 := by
  constructor
  · intro e; exact mul_left_cancel₀ hm (by linarith)
  · intro e; linear_combination m * e

example := masa_se_pokrajsa 2 10 5 10 (by norm_num)

/-- Razlaga 5: hitrost v najnižji legi iz ohranitve energije je √(2gh) (m, g > 0, h ≥ 0).
trditev: FIZ-SS-3/nihanje#hitrost-v-najnizji-legi
besedilo: »$$v_0 = \sqrt{2gh}$$« -/
theorem hitrost_v_najnizji_legi (m g h v₀ : ℝ) (hm : 0 < m) (hg : 0 < g) (hh : 0 ≤ h) (hv : 0 ≤ v₀) :
    m * g * h = 1 / 2 * m * v₀ ^ 2 ↔ v₀ = √(2 * g * h) := by
  rw [masa_se_pokrajsa m g h v₀ hm.ne', eq_comm (a := v₀), Real.sqrt_eq_iff_eq_sq (by positivity) hv]
  constructor <;> intro e <;> linarith

example := hitrost_v_najnizji_legi 2 10 5 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Razlaga 6: odmik, hitrost, pospešek -/

/-- Razlaga 6: krožna frekvenca, s katero utež na vzmeti niha po 2. Newtonovem zakonu, je 2π/t₀.
trditev: FIZ-SS-3/nihanje#krozna-frekvenca
besedilo: »Za račun potrebuješ **krožno frekvenco** $\omega = \dfrac{2\pi}{t_0}$« -/
theorem krozna_frekvenca (m k x₀ : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a)
    (h0 : x 0 = x₀) (hv : v 0 = 0) : om k m = 2 * π / T0v m k ∧ ∀ t, x t = x₀ * cos (2 * π / T0v m k * t) := by
  have hw := om_poz hk hm
  have hp := pi_ne_zero
  have e : om k m = 2 * π / T0v m k := by rw [T0v_om]; field_simp
  refine ⟨e, fun t => ?_⟩
  rw [← e, (resitev hm hk h t).1, h0, hv]; ring

example := krozna_frekvenca _ _ (0.05 * cos (10 * 0)) _ _ _ (by norm_num) (by norm_num) zgled_cos rfl (by simp)

/-- Rešitev, ko gre utež ob t = 0 skozi ravnovesno lego s hitrostjo ω x₀ v pozitivni smeri.
pomozno -/
theorem priloga {m k x₀ : ℝ} {x v a : ℝ → ℝ} (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a) (h0 : x 0 = 0)
    (hv : v 0 = om k m * x₀) (t : ℝ) :
    x t = x₀ * sin (om k m * t) ∧ v t = om k m * x₀ * cos (om k m * t) ∧
      a t = -om k m ^ 2 * x₀ * sin (om k m * t) := by
  have hw := (om_poz hk hm).ne'
  have hx : x t = x₀ * sin (om k m * t) := by
    rw [(resitev hm hk h t).1, h0, hv]; field_simp; ring
  refine ⟨hx, by rw [(resitev hm hk h t).2, h0, hv]; ring, by rw [pospesek hm hk h, hx]; ring⟩

/-- Razlaga 6: če gre utež ob t = 0 skozi ravnovesno lego v pozitivni smeri s hitrostjo ω x₀, je x = x₀ sin ωt.
trditev: FIZ-SS-3/nihanje#odmik-sinus
besedilo: »$$x = x_0 \sin\omega t$$« -/
theorem odmik_sinus (m k x₀ : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a) (h0 : x 0 = 0)
    (hv : v 0 = om k m * x₀) (t : ℝ) : x t = x₀ * sin (om k m * t) := (priloga hm hk h h0 hv t).1

example := odmik_sinus _ _ 0.05 _ _ _ (by norm_num) (by norm_num) zgled_sin (by simp) (by rw [om_zgled]; norm_num) 1

/-- Razlaga 6: hitrost (odvod odmika) pri istem začetku.
trditev: FIZ-SS-3/nihanje#hitrost-kosinus
besedilo: »$$v = \omega x_0 \cos\omega t$$« -/
theorem hitrost_kosinus (m k x₀ : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a)
    (h0 : x 0 = 0) (hv : v 0 = om k m * x₀) (t : ℝ) : v t = om k m * x₀ * cos (om k m * t) :=
  (priloga hm hk h h0 hv t).2.1

example := hitrost_kosinus _ _ 0.05 _ _ _ (by norm_num) (by norm_num) zgled_sin (by simp)
  (by rw [om_zgled]; norm_num) 1

/-- Razlaga 6: pospešek (odvod hitrosti) pri istem začetku.
trditev: FIZ-SS-3/nihanje#pospesek-sinus
besedilo: »$$a = -\omega^2 x_0 \sin\omega t$$« -/
theorem pospesek_sinus (m k x₀ : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a)
    (h0 : x 0 = 0) (hv : v 0 = om k m * x₀) (t : ℝ) : a t = -om k m ^ 2 * x₀ * sin (om k m * t) :=
  (priloga hm hk h h0 hv t).2.2

example := pospesek_sinus _ _ 0.05 _ _ _ (by norm_num) (by norm_num) zgled_sin (by simp)
  (by rw [om_zgled]; norm_num) 1

/-- Razlaga 6: kosinusni zapis je sinusni z drugačnim začetkom štetja časa (za četrt nihaja, π/(2ω)).
trditev: FIZ-SS-3/nihanje#sinus-in-kosinus
besedilo: »Oba zapisa opisujeta isto nihanje, razlikuje se le začetek štetja časa.« -/
theorem sinus_in_kosinus (x₀ w : ℝ) (hw : w ≠ 0) (t : ℝ) :
    x₀ * cos (w * t) = x₀ * sin (w * (t + 2 * π / w / 4)) := by
  rw [show w * (t + 2 * π / w / 4) = w * t + π / 2 by field_simp; ring, sin_add_pi_div_two]

example := sinus_in_kosinus 0.05 10 (by norm_num) 1

/-- Razlaga 6: pri x = x₀ sin ωt (x₀, ω > 0) je največja vrednost hitrosti ω x₀, pospeška ω² x₀ in obe sta doseženi.
trditev: FIZ-SS-3/nihanje#najvecji-vrednosti
besedilo: »Največja hitrost je $v_0 = \omega x_0$, največji pospešek $a_0 = \omega^2 x_0$« -/
theorem najvecji_vrednosti (x₀ w : ℝ) (hx : 0 < x₀) (hw : 0 < w) :
    IsGreatest (Set.range fun t => w * x₀ * cos (w * t)) (w * x₀) ∧
      IsGreatest (Set.range fun t => -w ^ 2 * x₀ * sin (w * t)) (w ^ 2 * x₀) := by
  have h1 : 0 < w * x₀ := by positivity
  have h2 : 0 < w ^ 2 * x₀ := by positivity
  refine ⟨⟨⟨0, by simp⟩, ?_⟩, ⟨-(π / 2) / w, ?_⟩, ?_⟩
  · rintro _ ⟨t, rfl⟩
    simp only
    nlinarith [cos_le_one (w * t)]
  · simp only
    rw [mul_div_cancel₀ _ hw.ne', sin_neg, sin_pi_div_two]; ring
  · rintro _ ⟨t, rfl⟩
    simp only
    nlinarith [neg_one_le_sin (w * t)]

example := najvecji_vrednosti 0.05 10 (by norm_num) (by norm_num)

/-- Razlaga 6: v skrajni legi (x = ±x₀) je hitrost nič, pospešek po velikosti največji in nasproten odmiku.
trditev: FIZ-SS-3/nihanje#skrajna-lega-graf
besedilo: »v skrajni legi je hitrost nič, pospešek pa največji in kaže proti ravnovesni legi;« -/
theorem skrajna_lega_graf (x₀ w t : ℝ) (hx : 0 < x₀) (hw : 0 < w) (h : |x₀ * sin (w * t)| = x₀) :
    w * x₀ * cos (w * t) = 0 ∧ |-w ^ 2 * x₀ * sin (w * t)| = w ^ 2 * x₀ ∧
      -w ^ 2 * x₀ * sin (w * t) * (x₀ * sin (w * t)) < 0 := by
  rw [abs_mul, abs_of_pos hx] at h
  have h1 : |sin (w * t)| = 1 := mul_left_cancel₀ hx.ne' (by linarith)
  have h2 : sin (w * t) ^ 2 = 1 := by rw [← sq_abs, h1]; norm_num
  have h3 : cos (w * t) = 0 := by nlinarith [sin_sq_add_cos_sq (w * t)]
  refine ⟨by rw [h3, mul_zero], ?_, ?_⟩
  · rw [abs_mul, h1, mul_one, neg_mul, abs_neg, abs_of_pos (by positivity)]
  · rw [show -w ^ 2 * x₀ * sin (w * t) * (x₀ * sin (w * t)) = -(w ^ 2 * x₀ ^ 2 * sin (w * t) ^ 2) by ring, h2]
    have : 0 < w ^ 2 * x₀ ^ 2 := by positivity
    linarith

example := skrajna_lega_graf 1 1 (π / 2) one_pos one_pos (by simp)

/-- Razlaga 6: v ravnovesni legi (x = 0) je pospešek nič, hitrost pa po velikosti največja, ω x₀.
trditev: FIZ-SS-3/nihanje#ravnovesna-lega-graf
besedilo: »v ravnovesni legi je hitrost največja, pospešek pa nič;« -/
theorem ravnovesna_lega_graf (x₀ w t : ℝ) (hx : 0 < x₀) (hw : 0 < w) (h : x₀ * sin (w * t) = 0) :
    |w * x₀ * cos (w * t)| = w * x₀ ∧ (∀ s, |w * x₀ * cos (w * s)| ≤ w * x₀) ∧ -w ^ 2 * x₀ * sin (w * t) = 0 := by
  have h1 : sin (w * t) = 0 := (mul_eq_zero.1 h).resolve_left hx.ne'
  have hp : 0 < w * x₀ := by positivity
  have h2 : |cos (w * t)| = 1 := by
    have h3 : |cos (w * t)| ^ 2 = 1 := by rw [sq_abs]; nlinarith [sin_sq_add_cos_sq (w * t)]
    exact (pow_eq_one_iff_of_nonneg (abs_nonneg _) two_ne_zero).1 h3
  refine ⟨by rw [abs_mul, h2, mul_one, abs_of_pos hp], fun s => ?_, by rw [h1, mul_zero]⟩
  rw [abs_mul, abs_of_pos hp]; nlinarith [abs_cos_le_one (w * s)]

example := ravnovesna_lega_graf 1 1 0 one_pos one_pos (by simp)

/-- Razlaga 6: hitrost, deljena z ω, ima ob t isto vrednost kot odmik četrt nihaja kasneje; pospešek je −ω²x.
trditev: FIZ-SS-3/nihanje#cetrt-nihaja
besedilo: »graf hitrosti je za četrt nihaja pred grafom odmika, graf pospeška je zrcalna slika grafa odmika: $a = -\omega^2 x$.« -/
theorem cetrt_nihaja (x₀ w : ℝ) (hw : w ≠ 0) (t : ℝ) :
    w * x₀ * cos (w * t) = w * (x₀ * sin (w * (t + 2 * π / w / 4))) ∧
      -w ^ 2 * x₀ * sin (w * t) = -w ^ 2 * (x₀ * sin (w * t)) :=
  ⟨by rw [← sinus_in_kosinus x₀ w hw t]; ring, by ring⟩

example := cetrt_nihaja 0.05 10 (by norm_num) 1

/-- Razlaga 6: v m a = −k x vstavimo a = −ω²x; dobimo m ω² x = k x, odmik x ≠ 0 se pokrajša.
trditev: FIZ-SS-3/nihanje#od-kod-omega
besedilo: »Newtonov zakon da enačbo $ma = -kx$. Vanjo vstavimo $a = -\omega^2 x$ in dobimo enačbo $m\omega^2 x = kx$. Odmik se pokrajša« -/
theorem od_kod_omega (m k w x a : ℝ) (hm : m ≠ 0) (hx : x ≠ 0) (ha : a = -w ^ 2 * x) :
    (m * a = -k * x ↔ m * w ^ 2 * x = k * x) ∧ (m * w ^ 2 * x = k * x ↔ w ^ 2 = k / m) := by
  subst ha
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ?_⟩
  rw [mul_left_inj' hx, eq_div_iff hm, mul_comm]

example := od_kod_omega 0.4 40 10 0.05 (-5) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 6: x = x₀ sin ωt (x₀, ω ≠ 0) zadošča 2. Newtonovemu zakonu m·a = −k·x natanko pri ω² = k/m.
trditev: FIZ-SS-3/nihanje#omega-kvadrat
besedilo: »$$\omega^2 = \frac{k}{m}$$« -/
theorem omega_kvadrat (m k w x₀ : ℝ) (hm : m ≠ 0) (hx : x₀ ≠ 0) (hw : w ≠ 0) :
    VzmetnoNihanje m k (fun t => x₀ * sin (w * t)) (fun t => w * x₀ * cos (w * t)) (fun t => -w ^ 2 * x₀ * sin (w * t)) ↔
      w ^ 2 = k / m := by
  constructor
  · intro h
    have := h.N (π / 2 / w)
    simp only [mul_div_cancel₀ _ hw, sin_pi_div_two, mul_one] at this
    rw [eq_div_iff hm]
    exact mul_right_cancel₀ hx (by linarith)
  · intro h
    rw [eq_div_iff hm] at h
    exact ⟨fun t => ((odvod_sin w t).const_mul x₀).congr_deriv (by ring),
      fun t => ((odvod_cos w t).const_mul (w * x₀)).congr_deriv (by ring),
      fun t => by linear_combination (-(x₀ * sin (w * t))) * h⟩

example := omega_kvadrat 0.4 40 10 0.05 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 6: iz t₀ = 2π/ω in ω² = k/m (ω > 0) sledi t₀ = 2π√(m/k); za utež iz točke 1 je ω = 10 na sekundo.
trditev: FIZ-SS-3/nihanje#nihajni-cas-iz-omega
besedilo: »Ker je $t_0 = \dfrac{2\pi}{\omega}$, od tod sledi $t_0 = 2\pi\sqrt{\dfrac{m}{k}}$ iz točke 3. Za utež iz točke 1 je $\omega = 10\,\mathrm{s^{-1}}$.« -/
theorem nihajni_cas_iz_omega (m k w t₀ : ℝ) (hw : 0 < w) (h : w ^ 2 = k / m) (ht : t₀ = 2 * π / w) :
    t₀ = 2 * π * √(m / k) ∧ om 40 0.4 = 10 := by
  have : w = om k m := by rw [om, ← h, Real.sqrt_sq hw.le]
  exact ⟨by rw [ht, this, ← T0v_om]; rfl, om_zgled⟩

example := nihajni_cas_iz_omega 0.4 40 10 (2 * π / 10) (by norm_num) (by norm_num) rfl

/-! ## Rešeni primeri -/

/-- Primer 1: frekvenca nihala ν = 1/t₀ (l, g > 0).
trditev: FIZ-SS-3/nihanje#primer-1-formula
besedilo: »$t_0 = 2\pi\sqrt{\dfrac{l}{g}}$, nato $\nu = \dfrac{1}{t_0}$« -/
theorem primer1_formula (l g t₀ ν : ℝ) (hl : 0 < l) (hg : 0 < g) (h : t₀ = 2 * π * √(l / g)) (hν : ν = 1 / t₀) :
    ν * t₀ = 1 ∧ ν = 1 / (2 * π) * √(g / l) := by
  have hp := pi_pos
  have ht : 0 < t₀ := by rw [h]; positivity
  refine ⟨by rw [hν]; field_simp, ?_⟩
  rw [hν, h, ← inv_div l g, Real.sqrt_inv]; ring

example := primer1_formula 1 1 _ _ one_pos one_pos rfl rfl

/-- Primer 1, 1. korak: 80 cm = 0,8 m.
trditev: FIZ-SS-3/nihanje#primer-1-dolzina
besedilo: »Dolžino pretvorimo v metre, da se enote ujemajo z $g$: $l = 0{,}8\,\mathrm{m}$.« -/
theorem primer1_dolzina : 80 * cm = 0.8 := by norm_num [cm]

/-- pomozno -/
theorem nihalo08 : 1.794 < T0n 0.8 9.81 ∧ T0n 0.8 9.81 < 1.7949 :=
  ocena (0.8 / 9.81) 0.28555 0.28565 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num)

/-- Primer 1, 2. korak: nihajni čas na stotinko.
trditev: FIZ-SS-3/nihanje#primer-1-nihajni-cas
besedilo: »$t_0 = 2\pi\sqrt{\dfrac{0{,}8\,\mathrm{m}}{9{,}81\,\mathrm{m/s^2}}} \approx 1{,}79\,\mathrm{s}$.« -/
theorem primer1_nihajni_cas : T0n (80 * cm) 9.81 = 2 * π * √(0.8 / 9.81) ∧ |T0n (80 * cm) 9.81 - 1.79| < 0.005 := by
  obtain ⟨h1, h2⟩ := nihalo08
  rw [primer1_dolzina, abs_lt]
  exact ⟨rfl, by linarith, by linarith⟩

/-- Primer 1, 3. korak: 1/1,79 je na stotinko 0,56.
trditev: FIZ-SS-3/nihanje#primer-1-frekvenca
besedilo: »$\nu = \dfrac{1}{1{,}79\,\mathrm{s}} \approx 0{,}56\,\mathrm{Hz}$.« -/
theorem primer1_frekvenca : |(1 : ℝ) / 1.79 - 0.56| < 0.005 := by rw [abs_lt]; norm_num

/-- Primer 1, odgovor: 1,79 s in 0,56 Hz (iz nezaokroženega nihajnega časa).
trditev: FIZ-SS-3/nihanje#primer-1-odgovor
besedilo: »nihalo naredi en nihaj v $1{,}79\,\mathrm{s}$, frekvenca je $0{,}56\,\mathrm{Hz}$.« -/
theorem primer1_odgovor : |T0n 0.8 9.81 - 1.79| < 0.005 ∧ |1 / T0n 0.8 9.81 - 0.56| < 0.005 := by
  obtain ⟨h1, h2⟩ := nihalo08
  have h : 0 < T0n 0.8 9.81 := by linarith
  refine ⟨by rw [abs_lt]; constructor <;> linarith, ?_⟩
  rw [abs_lt, lt_sub_iff_add_lt, lt_div_iff₀ h, sub_lt_iff_lt_add, div_lt_iff₀ h]
  constructor <;> linarith

/-- Primer 2: iz k x₀²/2 = W = m v₀²/2 dobimo v₀ = √(2W/m) (m, k > 0, v₀ ≥ 0).
trditev: FIZ-SS-3/nihanje#primer-2-formula
besedilo: »$W = \dfrac{1}{2} k x_0^2$, nato iz $W = \dfrac{1}{2} m v_0^2$ izrazimo $v_0 = \sqrt{\dfrac{2W}{m}}$« -/
theorem primer2_formula (W m k x₀ v₀ : ℝ) (hm : 0 < m) (hk : 0 < k) (hv : 0 ≤ v₀) (h : W = 1 / 2 * k * x₀ ^ 2) :
    W = 1 / 2 * m * v₀ ^ 2 ↔ v₀ = √(2 * W / m) :=
  hitrost_iz_energije W m v₀ hm (by rw [h]; positivity) hv

example := primer2_formula 0.08 0.25 100 0.04 0.8 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, 1. korak: 4 cm = 0,04 m.
trditev: FIZ-SS-3/nihanje#primer-2-amplituda
besedilo: »Amplituda v metrih: $x_0 = 0{,}04\,\mathrm{m}$.« -/
theorem primer2_amplituda : 4 * cm = 0.04 := by norm_num [cm]

/-- Primer 2, 2. korak: energija nihanja.
trditev: FIZ-SS-3/nihanje#primer-2-energija
besedilo: »V skrajni legi je vsa energija prožnostna: $W = \dfrac{1}{2} \cdot 100\,\mathrm{N/m} \cdot (0{,}04\,\mathrm{m})^2 = 0{,}08\,\mathrm{J}$.« -/
theorem primer2_energija :
    1 / 2 * 100 * (4 * cm) ^ 2 = 1 / 2 * 100 * 0.04 ^ 2 ∧ (1 / 2 * 100 * 0.04 ^ 2 : ℝ) = 0.08 := by norm_num [cm]

/-- Primer 2, 3. korak: največja hitrost.
trditev: FIZ-SS-3/nihanje#primer-2-hitrost
besedilo: »V ravnovesni legi je vsa energija kinetična: $v_0 = \sqrt{\dfrac{2 \cdot 0{,}08\,\mathrm{J}}{0{,}25\,\mathrm{kg}}} = 0{,}8\,\mathrm{m/s}$.« -/
theorem primer2_hitrost (v₀ : ℝ) (hv : 0 ≤ v₀) (h : 0.08 = 1 / 2 * 0.25 * v₀ ^ 2) :
    v₀ = √(2 * 0.08 / 0.25) ∧ √(2 * 0.08 / 0.25) = 0.8 := by
  refine ⟨(hitrost_iz_energije _ _ _ (by norm_num) (by norm_num) hv).1 h, ?_⟩
  rw [show (2 * 0.08 / 0.25 : ℝ) = 0.8 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

example := primer2_hitrost 0.8 (by norm_num) (by norm_num)

/-- Dolžina nihala iz nihajnega časa (l ≥ 0, g > 0, t₀ ≥ 0).
pomozno -/
theorem dolzina_nihala (l g t₀ : ℝ) (hl : 0 ≤ l) (hg : 0 < g) (ht : 0 ≤ t₀) :
    t₀ = 2 * π * √(l / g) ↔ l = g * t₀ ^ 2 / (4 * π ^ 2) := by
  have hp := pi_pos
  constructor
  · intro h
    rw [h, mul_pow, Real.sq_sqrt (by positivity)]; field_simp; ring
  · intro h
    rw [h, show g * t₀ ^ 2 / (4 * π ^ 2) / g = (t₀ / (2 * π)) ^ 2 by field_simp; ring, Real.sqrt_sq (by positivity)]
    field_simp

/-- Primer 3: iz t₀ = 2π√(l/g) je l = g t₀²/(4π²) in obratno (l, t₀ ≥ 0, g > 0).
trditev: FIZ-SS-3/nihanje#primer-3-formula
besedilo: »iz $t_0 = 2\pi\sqrt{\dfrac{l}{g}}$ izrazimo $l = \dfrac{g\, t_0^2}{4\pi^2}$« -/
theorem primer3_formula (l g t₀ : ℝ) (hl : 0 ≤ l) (hg : 0 < g) (ht : 0 ≤ t₀) :
    t₀ = 2 * π * √(l / g) ↔ l = g * t₀ ^ 2 / (4 * π ^ 2) := dolzina_nihala l g t₀ hl hg ht

example := primer3_formula 1 1 1 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, 2. korak: med udarcema je 60/120 = 0,5 s, to je pol nihaja, zato je t₀ = 1 s.
trditev: FIZ-SS-3/nihanje#primer-3-nihajni-cas
besedilo: »Med dvema udarcema utež preide iz ene skrajne lege v drugo, to je pol nihaja. Cel nihaj traja dvakrat dlje: $t_0 = 1\,\mathrm{s}$.« -/
theorem primer3_nihajni_cas (t₀ : ℝ) (h : t₀ / 2 = 60 / 120) : (60 / 120 : ℝ) = 0.5 ∧ t₀ = 2 * 0.5 ∧ t₀ = 1 := by
  refine ⟨by norm_num, ?_, ?_⟩ <;> linarith

example := primer3_nihajni_cas 1 (by norm_num)

/-- Primer 3, 3. korak: kvadriramo t₀ = 2π√(l/g), dobimo t₀² = 4π² l/g in izrazimo l.
trditev: FIZ-SS-3/nihanje#primer-3-kvadriranje
besedilo: »Enačbo kvadriramo in izrazimo $l$: $l = \dfrac{g\, t_0^2}{4\pi^2}$.« -/
theorem primer3_kvadriranje (l g t₀ : ℝ) (hl : 0 ≤ l) (hg : 0 < g) (h : t₀ = 2 * π * √(l / g)) :
    t₀ ^ 2 = 4 * π ^ 2 * (l / g) ∧ l = g * t₀ ^ 2 / (4 * π ^ 2) := by
  have hp := pi_pos
  exact ⟨by rw [h, mul_pow, Real.sq_sqrt (by positivity)]; ring,
    (dolzina_nihala l g t₀ hl hg (by rw [h]; positivity)).1 h⟩

example := primer3_kvadriranje 1 1 _ (by norm_num) (by norm_num) rfl

/-- pomozno -/
theorem sekundna_dolzina : 0.24848 < 9.81 * 1 ^ 2 / (4 * π ^ 2) ∧ 9.81 * 1 ^ 2 / (4 * π ^ 2) < 0.248495 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  have hp := pi_pos
  rw [lt_div_iff₀ (by positivity), div_lt_iff₀ (by positivity)]
  constructor <;> nlinarith

/-- Primer 3 (premisli): l = 0,248 m, okoli 25 cm; za dvakrat daljši nihajni čas je dolžina štirikratna, okoli 0,99 m.
trditev: FIZ-SS-3/nihanje#primer-3-dolzina
besedilo: »$l = \dfrac{9{,}81\,\mathrm{m/s^2} \cdot (1\,\mathrm{s})^2}{4\pi^2} \approx 0{,}248\,\mathrm{m}$, torej okoli $25\,\mathrm{cm}$. Za dvakrat počasnejši tempo mora biti nihajni čas dvakrat daljši, dolžina pa štirikrat večja: okoli $0{,}99\,\mathrm{m}$.« -/
theorem primer3_dolzina :
    |9.81 * 1 ^ 2 / (4 * π ^ 2) - 0.248| < 0.0005 ∧ |9.81 * 1 ^ 2 / (4 * π ^ 2) - 25 * cm| < 0.5 * cm ∧
      (∀ g t : ℝ, g * (2 * t) ^ 2 / (4 * π ^ 2) = 4 * (g * t ^ 2 / (4 * π ^ 2))) ∧
      |9.81 * (2 * 1) ^ 2 / (4 * π ^ 2) - 0.99| < 0.005 := by
  obtain ⟨h1, h2⟩ := sekundna_dolzina
  have e : ∀ g t : ℝ, g * (2 * t) ^ 2 / (4 * π ^ 2) = 4 * (g * t ^ 2 / (4 * π ^ 2)) := fun g t => by ring
  refine ⟨?_, ?_, e, ?_⟩
  · rw [abs_lt]; constructor <;> linarith
  · rw [abs_lt, cm]; constructor <;> linarith
  · rw [e, abs_lt]; constructor <;> linarith

/-- Primer 4: obrazci sledijo iz 2. Newtonovega zakona z ω = √(k/m), če gre utež ob t = 0 skozi ravnovesno lego.
trditev: FIZ-SS-3/nihanje#primer-4-formula
besedilo: »$\omega = \sqrt{\dfrac{k}{m}}$, nato $x = x_0 \sin\omega t$, $v = \omega x_0 \cos\omega t$ in $a = -\omega^2 x_0 \sin\omega t$« -/
theorem primer4_formula (m k x₀ w : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a)
    (hw : w = √(k / m)) (h0 : x 0 = 0) (hv : v 0 = w * x₀) (t : ℝ) :
    x t = x₀ * sin (w * t) ∧ v t = w * x₀ * cos (w * t) ∧ a t = -w ^ 2 * x₀ * sin (w * t) := by
  subst hw; exact priloga hm hk h h0 hv t

example := primer4_formula _ _ 0.05 _ _ _ _ (by norm_num) (by norm_num) zgled_sin rfl (by simp)
  (by rw [← om, om_zgled]; norm_num) 1

/-- Utež 0,4 kg na vzmeti 40 N/m z amplitudo 5 cm ob t = 0,2 s.
pomozno -/
theorem primer4_vse (x v a : ℝ → ℝ) (h : VzmetnoNihanje 0.4 40 x v a) (h0 : x 0 = 0) (hv : v 0 = om 40 0.4 * (5 * cm)) :
    x 0.2 = 0.05 * sin 2 ∧ v 0.2 = 0.5 * cos 2 ∧ a 0.2 = -5 * sin 2 := by
  obtain ⟨h1, h2, h3⟩ := priloga (by norm_num) (by norm_num) h h0 hv 0.2
  rw [om_zgled, show (10 : ℝ) * 0.2 = 2 by norm_num, cm] at h1 h2 h3
  rw [h1, h2, h3]; refine ⟨?_, ?_, ?_⟩ <;> ring

/-- pomozno -/
theorem zgled_zacetek : (0.5 * cos (10 * 0) : ℝ) = om 40 0.4 * (5 * cm) := by rw [om_zgled, cm]; norm_num

/-- Primer 4, 1. korak: krožna frekvenca in kot v radianih.
trditev: FIZ-SS-3/nihanje#primer-4-omega
besedilo: »$\omega = \sqrt{\dfrac{40\,\mathrm{N/m}}{0{,}4\,\mathrm{kg}}} = 10\,\mathrm{s^{-1}}$, zato je $\omega t = 2$ (v radianih).« -/
theorem primer4_omega : √(40 / 0.4) = 10 ∧ √(40 / 0.4) * 0.2 = (2 : ℝ) := by
  have := om_zgled; rw [om] at this
  rw [this]; norm_num

/-- Primer 4, 2. korak: odmik ob t = 0,2 s (na tisočinko).
trditev: FIZ-SS-3/nihanje#primer-4-odmik
besedilo: »$x = 0{,}05\,\mathrm{m} \cdot \sin 2 \approx 0{,}045\,\mathrm{m}$.« -/
theorem primer4_odmik (x v a : ℝ → ℝ) (h : VzmetnoNihanje 0.4 40 x v a) (h0 : x 0 = 0)
    (hv : v 0 = om 40 0.4 * (5 * cm)) : x 0.2 = 0.05 * sin 2 ∧ |x 0.2 - 0.045| < 0.0005 := by
  obtain ⟨s1, s2, -, -⟩ := sin2_cos2
  have e := (primer4_vse x v a h h0 hv).1
  refine ⟨e, ?_⟩
  rw [e, abs_lt]; constructor <;> linarith

example := primer4_odmik _ _ _ zgled_sin (by simp) zgled_zacetek

/-- Primer 4, 3. korak: največja hitrost ω x₀ = 0,5 m/s.
trditev: FIZ-SS-3/nihanje#primer-4-najvecja-hitrost
besedilo: »Največja hitrost je $v_0 = \omega x_0 = 0{,}5\,\mathrm{m/s}$.« -/
theorem primer4_najvecja_hitrost :
    IsGreatest (Set.range fun t => om 40 0.4 * (5 * cm) * cos (om 40 0.4 * t)) (om 40 0.4 * (5 * cm)) ∧
      om 40 0.4 * (5 * cm) = 0.5 :=
  ⟨(najvecji_vrednosti _ _ (by norm_num [cm]) (by rw [om_zgled]; norm_num)).1, by rw [om_zgled, cm]; norm_num⟩

/-- Primer 4, 4. korak: hitrost ob t = 0,2 s (na stotinko).
trditev: FIZ-SS-3/nihanje#primer-4-hitrost
besedilo: »$v = 0{,}5\,\mathrm{m/s} \cdot \cos 2$, to je $v \approx -0{,}21\,\mathrm{m/s}$.« -/
theorem primer4_hitrost (x v a : ℝ → ℝ) (h : VzmetnoNihanje 0.4 40 x v a) (h0 : x 0 = 0)
    (hv : v 0 = om 40 0.4 * (5 * cm)) : v 0.2 = 0.5 * cos 2 ∧ |v 0.2 - (-0.21)| < 0.005 := by
  obtain ⟨-, -, s1, s2⟩ := sin2_cos2
  have e := (primer4_vse x v a h h0 hv).2.1
  refine ⟨e, ?_⟩
  rw [e, abs_lt]; constructor <;> linarith

example := primer4_hitrost _ _ _ zgled_sin (by simp) zgled_zacetek

/-- Primer 4, 5. korak: največji pospešek ω² x₀ = 5 m/s².
trditev: FIZ-SS-3/nihanje#primer-4-najvecji-pospesek
besedilo: »Največji pospešek je $a_0 = \omega^2 x_0 = 5\,\mathrm{m/s^2}$.« -/
theorem primer4_najvecji_pospesek :
    IsGreatest (Set.range fun t => -om 40 0.4 ^ 2 * (5 * cm) * sin (om 40 0.4 * t)) (om 40 0.4 ^ 2 * (5 * cm)) ∧
      om 40 0.4 ^ 2 * (5 * cm) = 5 :=
  ⟨(najvecji_vrednosti _ _ (by norm_num [cm]) (by rw [om_zgled]; norm_num)).2, by rw [om_zgled, cm]; norm_num⟩

/-- Primer 4, 6. korak: pospešek ob t = 0,2 s (na desetinko).
trditev: FIZ-SS-3/nihanje#primer-4-pospesek
besedilo: »$a = -5\,\mathrm{m/s^2} \cdot \sin 2$, to je $a \approx -4{,}5\,\mathrm{m/s^2}$.« -/
theorem primer4_pospesek (x v a : ℝ → ℝ) (h : VzmetnoNihanje 0.4 40 x v a) (h0 : x 0 = 0)
    (hv : v 0 = om 40 0.4 * (5 * cm)) : a 0.2 = -5 * sin 2 ∧ |a 0.2 - (-4.5)| < 0.05 := by
  obtain ⟨s1, s2, -, -⟩ := sin2_cos2
  have e := (primer4_vse x v a h h0 hv).2.2
  refine ⟨e, ?_⟩
  rw [e, abs_lt]; constructor <;> linarith

example := primer4_pospesek _ _ _ zgled_sin (by simp) zgled_zacetek

/-- Primer 4, odgovor: utež je 4,5 cm nad ravnovesno lego (x > 0), hitrost kaže navzdol (v < 0, 0,21 m/s), pospešek
4,5 m/s² tudi (a < 0).
trditev: FIZ-SS-3/nihanje#primer-4-odgovor
besedilo: »utež je $4{,}5\,\mathrm{cm}$ nad ravnovesno lego in se že vrača navzdol s hitrostjo $0{,}21\,\mathrm{m/s}$. Pospešek $4{,}5\,\mathrm{m/s^2}$ kaže navzdol, proti ravnovesni legi.« -/
theorem primer4_odgovor (x v a : ℝ → ℝ) (h : VzmetnoNihanje 0.4 40 x v a) (h0 : x 0 = 0)
    (hv : v 0 = om 40 0.4 * (5 * cm)) :
    0 < x 0.2 ∧ |x 0.2 - 4.5 * cm| < 0.05 * cm ∧ v 0.2 < 0 ∧ |(|v 0.2|) - 0.21| < 0.005 ∧ a 0.2 < 0 ∧
      |(|a 0.2|) - 4.5| < 0.05 := by
  obtain ⟨s1, s2, s3, s4⟩ := sin2_cos2
  obtain ⟨e1, e2, e3⟩ := primer4_vse x v a h h0 hv
  have hv' : v 0.2 < 0 := by rw [e2]; linarith
  have ha' : a 0.2 < 0 := by rw [e3]; linarith
  refine ⟨by rw [e1]; linarith, ?_, hv', ?_, ha', ?_⟩
  · rw [e1, abs_lt, cm]; constructor <;> linarith
  · rw [abs_of_neg hv', e2, abs_lt]; constructor <;> linarith
  · rw [abs_of_neg ha', e3, abs_lt]; constructor <;> linarith

example := primer4_odgovor _ _ _ zgled_sin (by simp) zgled_zacetek

/-- Primer 5: iz dviga h = l(1 − cos φ₀) in W = m g h = m v₀²/2 sledi v₀ = √(2gh).
trditev: FIZ-SS-3/nihanje#primer-5-formula
besedilo: »$h = l(1 - \cos\varphi_0)$, $W = mgh$ in $v_0 = \sqrt{2gh}$« -/
theorem primer5_formula (m g l φ₀ h W v₀ : ℝ) (hm : 0 < m) (hg : 0 < g) (hl : 0 < l) (hv : 0 ≤ v₀)
    (hh : h = (legaNiti l φ₀).2 - (legaNiti l 0).2) (hW : W = m * g * h) (hK : W = 1 / 2 * m * v₀ ^ 2) :
    h = l * (1 - cos φ₀) ∧ W = m * g * h ∧ v₀ = √(2 * g * h) := by
  have e : h = l * (1 - cos φ₀) := hh.trans (dvig l φ₀).1
  have h0 : 0 ≤ h := by rw [e]; exact mul_nonneg hl.le (by linarith [cos_le_one φ₀])
  exact ⟨e, hW, (hitrost_v_najnizji_legi m g h v₀ hm hg h0 hv).1 (hW.symm.trans hK)⟩

example := primer5_formula 1 9 1 (π / 3) (1 / 2) (9 / 2) 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by rw [(dvig 1 (π / 3)).1, cos_pi_div_three]; norm_num) (by norm_num) (by norm_num)

/-- Primer 5, 1. korak: 1 − cos 30° na tisočinko.
trditev: FIZ-SS-3/nihanje#primer-5-kosinus
besedilo: »Dvig v skrajni legi: $1 - \cos 30° \approx 0{,}134$.« -/
theorem primer5_kosinus : |1 - cos (st 30) - 0.134| < 0.0005 := by
  obtain ⟨h1, h2⟩ := koren3
  rw [cos30, abs_lt]; constructor <;> linarith

/-- Primer 5, 2. korak: dvig iz zaokrožene vrednosti; nezaokrožen dvig je na tisočinko enak.
trditev: FIZ-SS-3/nihanje#primer-5-dvig
besedilo: »$h = 2{,}5\,\mathrm{m} \cdot 0{,}134 = 0{,}335\,\mathrm{m}$.« -/
theorem primer5_dvig : (2.5 * 0.134 : ℝ) = 0.335 ∧ |2.5 * (1 - cos (st 30)) - 0.335| < 0.0005 := by
  obtain ⟨h1, h2⟩ := koren3
  refine ⟨by norm_num, ?_⟩
  rw [cos30, abs_lt]; constructor <;> linarith

/-- Primer 5, 3. korak: energija 65,7 J (na desetinko, tudi z nezaokroženim dvigom).
trditev: FIZ-SS-3/nihanje#primer-5-energija
besedilo: »Energija: $W = 20 \cdot 9{,}81 \cdot 0{,}335\,\mathrm{J}$, to je približno $65{,}7\,\mathrm{J}$.« -/
theorem primer5_energija :
    |20 * 9.81 * 0.335 - (65.7 : ℝ)| < 0.05 ∧ |20 * 9.81 * (2.5 * (1 - cos (st 30))) - 65.7| < 0.05 := by
  obtain ⟨h1, h2⟩ := koren3
  rw [cos30, abs_lt, abs_lt]
  refine ⟨by norm_num, ?_, ?_⟩ <;> linarith

/-- Primer 5, 4. korak: vsa energija m g h je v najnižji legi kinetična (20 kg, g = 9,81).
trditev: FIZ-SS-3/nihanje#primer-5-najnizja-lega
besedilo: »V najnižji legi je vsa energija kinetična: $v_0 = \sqrt{2gh}$.« -/
theorem primer5_najnizja_lega (h v₀ : ℝ) (hh : 0 ≤ h) (hv : 0 ≤ v₀) :
    20 * 9.81 * h = 1 / 2 * 20 * v₀ ^ 2 ↔ v₀ = √(2 * 9.81 * h) :=
  hitrost_v_najnizji_legi 20 9.81 h v₀ (by norm_num) (by norm_num) hh hv

example := primer5_najnizja_lega (1 / 19.62) 1 (by norm_num) zero_le_one

/-- Primer 5, 5. korak: hitrost 2,56 m/s (na stotinko).
trditev: FIZ-SS-3/nihanje#primer-5-hitrost
besedilo: »$v_0 = \sqrt{2 \cdot 9{,}81 \cdot 0{,}335}\,\mathrm{m/s}$, to je približno $2{,}56\,\mathrm{m/s}$.« -/
theorem primer5_hitrost : |√(2 * 9.81 * 0.335) - 2.56| < 0.005 := by
  have h1 : (2.56 : ℝ) < √(2 * 9.81 * 0.335) := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √(2 * 9.81 * 0.335) < 2.565 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  rw [abs_lt]; constructor <;> linarith

/-- Primer 5, odgovor z nezaokroženimi vmesnimi vrednostmi.
trditev: FIZ-SS-3/nihanje#primer-5-odgovor
besedilo: »energija nihanja je $65{,}7\,\mathrm{J}$, v najnižji legi ima otrok hitrost $2{,}56\,\mathrm{m/s}$.« -/
theorem primer5_odgovor (v₀ : ℝ) (hv : 0 ≤ v₀)
    (h : 20 * 9.81 * (2.5 * (1 - cos (st 30))) = 1 / 2 * 20 * v₀ ^ 2) :
    |20 * 9.81 * (2.5 * (1 - cos (st 30))) - 65.7| < 0.05 ∧ |v₀ - 2.56| < 0.005 := by
  refine ⟨primer5_energija.2, ?_⟩
  obtain ⟨h1, h2⟩ := koren3
  rw [cos30] at h
  rw [abs_lt]; constructor <;> nlinarith

example := primer5_odgovor (√(2 * 9.81 * (2.5 * (1 - cos (st 30))))) (Real.sqrt_nonneg _)
  ((primer5_najnizja_lega _ _ (mul_nonneg (by norm_num) (by linarith [cos_le_one (st 30)]))
    (Real.sqrt_nonneg _)).2 rfl)

/-! ## Pogoste napake, povzetek -/

/-- Pogoste napake: amplituda x₀ m je 100 x₀ cm; energija z vstavljenimi centimetri je 10 000-krat prevelika.
trditev: FIZ-SS-3/nihanje#amplituda-v-centimetrih
besedilo: »sicer je energija povsem napačna, s centimetri kar $10\,000$-krat prevelika.« -/
theorem amplituda_v_centimetrih (k x₀ : ℝ) :
    x₀ = 100 * x₀ * cm ∧ 1 / 2 * k * (100 * x₀) ^ 2 = 10000 * (1 / 2 * k * x₀ ^ 2) := by
  refine ⟨by rw [cm]; ring, by ring⟩

/-- Povzetek: če je rezultanta sorazmerna z odmikom in kaže nazaj, je odmik uteži, spuščene iz x₀, x₀ cos ωt.
trditev: FIZ-SS-3/nihanje#harmonicno-nihanje
besedilo: »Sila, ki vleče nazaj, je sorazmerna z odmikom ($F = kx$); tako nihanje je harmonično, graf $x(t)$ je kosinusna krivulja.« -/
theorem harmonicno_nihanje (m k x₀ : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a)
    (h0 : x 0 = x₀) (hv : v 0 = 0) (t : ℝ) : |m * a t| = k * |x t| ∧ x t = x₀ * cos (om k m * t) := by
  refine ⟨by rw [h.N, abs_mul, abs_neg, abs_of_pos hk], ?_⟩
  rw [(resitev hm hk h t).1, h0, hv]; ring

example := harmonicno_nihanje _ _ (0.05 * cos (10 * 0)) _ _ _ (by norm_num) (by norm_num) zgled_cos rfl (by simp) 1

/-- Povzetek: nihajni čas na vzmeti raste z maso in pada s koeficientom vzmeti.
trditev: FIZ-SS-3/nihanje#vzmet-povzetek
besedilo: »Nihalo na vzmeti: $t_0 = 2\pi\sqrt{\dfrac{m}{k}}$. Težja utež niha počasneje, trša vzmet hitreje.« -/
theorem vzmet_povzetek (m m' k k' : ℝ) (hm : 0 < m) (hk : 0 < k) (h1 : m < m') (h2 : k < k') :
    T0v m k = 2 * π * √(m / k) ∧ T0v m k < T0v m' k ∧ T0v m k' < T0v m k :=
  ⟨rfl, T0v_mono m m' k hm hk h1, T0v_anti m k k' hm hk h2⟩

example := vzmet_povzetek 1 2 3 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: nihajni čas matematičnega nihala pri majhnih odmikih je isti za vsako maso in amplitudo; štirikratna
dolžina da dvakratni nihajni čas.
trditev: FIZ-SS-3/nihanje#nihalo-povzetek
besedilo: »Matematično nihalo pri majhnih odmikih: $t_0 = 2\pi\sqrt{\dfrac{l}{g}}$; masa in amplituda ne vplivata. Štirikrat daljše nihalo ima dvakrat daljši nihajni čas.« -/
theorem nihalo_povzetek (m l g : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hl : 0 < l) (hg : 0 < g)
    (h : VzmetnoNihanje m (m * g / l) x v a) (hx : x 0 ≠ 0) (hv : v 0 = 0) :
    IsLeast {T | 0 < T ∧ ∀ t, x (t + T) = x t} (T0n l g) ∧ T0n (4 * l) g = 2 * T0n l g := by
  refine ⟨nihajni_cas_nihalo m l g x v a hm hl hg h hx hv, ?_⟩
  rw [T0n, T0n, mul_div_assoc, Real.sqrt_mul (by norm_num), show (4 : ℝ) = 2 ^ 2 by norm_num,
    Real.sqrt_sq (by norm_num)]
  ring

example := nihalo_povzetek 0.4 0.1 10 _ _ _ (by norm_num) (by norm_num) (by norm_num)
  (by rw [show (0.4 * 10 / 0.1 : ℝ) = 40 by norm_num]; exact zgled_cos) (by norm_num) (by simp)

/-- Povzetek: energija je v skrajni legi (v = 0) k x₀²/2, v ravnovesni legi (x = 0) m v₀²/2, obakrat enaka.
trditev: FIZ-SS-3/nihanje#energija-povzetek
besedilo: »Energija se pretaka med prožnostno (potencialno) in kinetično: $W = \dfrac{1}{2} k x_0^2 = \dfrac{1}{2} m v_0^2$« -/
theorem energija_povzetek (m k : ℝ) (x v a : ℝ → ℝ) (h : VzmetnoNihanje m k x v a) (s t : ℝ) (hs : v s = 0)
    (ht : x t = 0) : 1 / 2 * k * x s ^ 2 = 1 / 2 * m * v t ^ 2 ∧
      ∀ r, 1 / 2 * m * v r ^ 2 + 1 / 2 * k * x r ^ 2 = 1 / 2 * k * x s ^ 2 :=
  ⟨kineticna_energija m k _ x v a h s t hs ht rfl, fun r => by rw [energija h r s, hs]; ring⟩

example := energija_povzetek _ _ _ _ _ zgled_cos 0 (π / 20) (by simp)
  (by simp [show 10 * (π / 20) = π / 2 by ring])

/-- Povzetek: sinusni zapisi in ω² = k/m iz m·a = −k·x.
trditev: FIZ-SS-3/nihanje#priloga-povzetek
besedilo: »Priloga: $x = x_0 \sin\omega t$, $v = \omega x_0 \cos\omega t$, $a = -\omega^2 x_0 \sin\omega t$; iz $ma = -kx$ sledi $\omega^2 = \dfrac{k}{m}$.« -/
theorem priloga_povzetek (m k x₀ : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a)
    (h0 : x 0 = 0) (hv : v 0 = om k m * x₀) :
    (∀ t, x t = x₀ * sin (om k m * t) ∧ v t = om k m * x₀ * cos (om k m * t) ∧
      a t = -om k m ^ 2 * x₀ * sin (om k m * t)) ∧ om k m ^ 2 = k / m :=
  ⟨fun t => priloga hm hk h h0 hv t, om_sq hk hm⟩

example := priloga_povzetek _ _ 0.05 _ _ _ (by norm_num) (by norm_num) zgled_sin (by simp)
  (by rw [om_zgled]; norm_num)

/-- Povzetek: dvig in hitrost v najnižji legi nitnega nihala.
trditev: FIZ-SS-3/nihanje#nitno-nihalo-povzetek
besedilo: »Nitno nihalo: dvig $h = l(1 - \cos\varphi_0)$, hitrost v najnižji legi $v_0 = \sqrt{2gh}$.« -/
theorem nitno_nihalo_povzetek (m g l φ₀ v₀ : ℝ) (hm : 0 < m) (hg : 0 < g) (hl : 0 < l) (hv : 0 ≤ v₀)
    (hE : m * g * ((legaNiti l φ₀).2 - (legaNiti l 0).2) = 1 / 2 * m * v₀ ^ 2) :
    (legaNiti l φ₀).2 - (legaNiti l 0).2 = l * (1 - cos φ₀) ∧ v₀ = √(2 * g * (l * (1 - cos φ₀))) := by
  obtain ⟨h1, -, h3⟩ := primer5_formula m g l φ₀ _ _ v₀ hm hg hl hv rfl rfl hE
  exact ⟨h1, by rw [← h1]; exact h3⟩

example := nitno_nihalo_povzetek 1 9 1 (π / 3) 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by rw [(dvig 1 (π / 3)).1, cos_pi_div_three]; norm_num)

/-! ## Drugače -/

/-- Z analogijo: m → L in k → 1/C prevede nihajni čas vzmeti v nihajni čas nihajnega kroga.
trditev: FIZ-SS-3/nihanje#nihajni-krog
besedilo: »| $t_0 = 2\pi\sqrt{\dfrac{m}{k}}$ | $t_0 = 2\pi\sqrt{LC}$ |« -/
theorem nihajni_krog (L C : ℝ) : T0v L (1 / C) = 2 * π * √(L * C) := by
  rw [T0v, div_div_eq_mul_div, div_one]

/-- Bolj natančno: pri izpustu iz skrajne lege je x = x₀ cos ωt z ω = 2π/t₀ = √(k/m); največji vrednosti hitrosti in
pospeška sta ω x₀ in ω² x₀.
trditev: FIZ-SS-3/nihanje#krozna-frekvenca-natancno
besedilo: »**Krožna frekvenca.** Odmik pri harmoničnem nihanju je $x = x_0 \cos(\omega t)$ (čas štejemo od skrajne lege, točka 6), kjer je $\omega = \dfrac{2\pi}{t_0}$ krožna frekvenca. Za nihalo na vzmeti je $\omega = \sqrt{\dfrac{k}{m}}$. Največja hitrost je $v_0 = \omega x_0$, največji pospešek $a_0 = \omega^2 x_0$.« -/
theorem krozna_frekvenca_natancno (m k x₀ : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a)
    (h0 : x 0 = x₀) (hv : v 0 = 0) (hx : 0 < x₀) :
    (∀ t, x t = x₀ * cos (om k m * t)) ∧ om k m = 2 * π / T0v m k ∧ om k m = √(k / m) ∧
      IsGreatest (Set.range v) (om k m * x₀) ∧ IsGreatest (Set.range a) (om k m ^ 2 * x₀) := by
  have hw := om_poz hk hm
  have e1 : ∀ t, x t = x₀ * cos (om k m * t) := fun t => by rw [(resitev hm hk h t).1, h0, hv]; ring
  have e2 : ∀ t, v t = -(om k m * x₀) * sin (om k m * t) := fun t => by rw [(resitev hm hk h t).2, h0, hv]; ring
  have p1 : 0 < om k m * x₀ := by positivity
  have p2 : 0 < om k m ^ 2 * x₀ := by positivity
  refine ⟨e1, (krozna_frekvenca m k x₀ x v a hm hk h h0 hv).1, rfl, ⟨⟨-(π / 2) / om k m, ?_⟩, ?_⟩,
    ⟨π / om k m, ?_⟩, ?_⟩
  · rw [e2, mul_div_cancel₀ _ hw.ne', sin_neg, sin_pi_div_two]; ring
  · rintro _ ⟨t, rfl⟩
    rw [e2]; nlinarith [neg_one_le_sin (om k m * t)]
  · rw [pospesek hm hk h, e1, mul_div_cancel₀ _ hw.ne', cos_pi]; ring
  · rintro _ ⟨t, rfl⟩
    rw [pospesek hm hk h, e1]; nlinarith [neg_one_le_cos (om k m * t)]

example := krozna_frekvenca_natancno _ _ (0.05 * cos (10 * 0)) _ _ _ (by norm_num) (by norm_num) zgled_cos rfl
  (by simp) (by norm_num)

/-- Bolj natančno: ω = 10, največja hitrost 0,5 m/s (kot iz energije), največji pospešek 5 m/s² (kot F/m = 2/0,4).
trditev: FIZ-SS-3/nihanje#zgled-natancno
besedilo: »Za utež iz razlage je $\omega = 10\,\mathrm{s^{-1}}$. Največja hitrost je $10 \cdot 0{,}05 = 0{,}5\,\mathrm{m/s}$, enako kot iz energije. Največji pospešek je $10^2 \cdot 0{,}05 = 5\,\mathrm{m/s^2}$, enako kot iz sile $2\,\mathrm{N}$ na $0{,}4\,\mathrm{kg}$.« -/
theorem zgled_natancno :
    om 40 0.4 = 10 ∧ (10 * 0.05 : ℝ) = 0.5 ∧ √(2 * (1 / 2 * 40 * 0.05 ^ 2) / 0.4) = 0.5 ∧
      (10 ^ 2 * 0.05 : ℝ) = 5 ∧ (40 * 0.05 : ℝ) = 2 ∧ (2 / 0.4 : ℝ) = 5 := by
  refine ⟨om_zgled, by norm_num, ?_, by norm_num, by norm_num, by norm_num⟩
  rw [show (2 * (1 / 2 * 40 * 0.05 ^ 2) / 0.4 : ℝ) = 0.5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- Zvok: nihajni čas pri 440 Hz je približno 2,27 ms.
trditev: FIZ-SS-3/nihanje#ton-a
besedilo: »Krak glasbenih vilic za ton A niha s frekvenco $440\,\mathrm{Hz}$, njegov nihajni čas je približno $2{,}27\,\mathrm{ms}$« -/
theorem ton_a (t₀ : ℝ) (h : 440 = 1 / t₀) : |t₀ - 2.27 * 0.001| < 0.005 * 0.001 := by
  have : t₀ = 1 / 440 := by rw [h, one_div_one_div]
  rw [this, abs_lt]; norm_num

example := ton_a (1 / 440) (by norm_num)

/-! ## Preveri se -/

/-- Preveri se: težja utež niha počasneje.
trditev: FIZ-SS-3/nihanje#kviz-masa
besedilo: »Masa je v enačbi $t_0 = 2\pi\sqrt{\dfrac{m}{k}}$, težja utež niha počasneje.« -/
theorem kviz_masa (m m' k : ℝ) (hm : 0 < m) (hk : 0 < k) (h : m < m') :
    T0v m k = 2 * π * √(m / k) ∧ T0v m k < T0v m' k := ⟨rfl, T0v_mono m m' k hm hk h⟩

example := kviz_masa 1 2 3 (by norm_num) (by norm_num) (by norm_num)

/-- Preveri se: z zamenjanima m in k dobiš približno 62,8 s; pravi čas je z maso v števcu, manjši od 1 s.
trditev: FIZ-SS-3/nihanje#kviz-zamenjana-m-k
besedilo: »Pod korenom si zamenjal $m$ in $k$. Težja utež niha počasneje, zato je masa v števcu.« -/
theorem kviz_zamenjana_m_k : |T0v 50 0.5 - 62.8| < 0.05 ∧ T0v 0.5 50 < 1 := by
  have p1 := pi_gt_d4; have p2 := pi_lt_d4
  constructor
  · rw [T0v, show (50 : ℝ) / 0.5 = 10 ^ 2 by norm_num, Real.sqrt_sq (by norm_num), abs_lt]
    constructor <;> linarith
  · rw [T0v_desetina _ _ (by norm_num)]; linarith

/-- Preveri se: 0,1 je le koren √(m/k), manjka faktor 2π.
trditev: FIZ-SS-3/nihanje#kviz-le-koren
besedilo: »To je le koren. Pozabil si pomnožiti z $2\pi$.« -/
theorem kviz_le_koren : √(0.5 / 50) = (0.1 : ℝ) ∧ T0v 0.5 50 = 2 * π * √(0.5 / 50) ∧ T0v 0.5 50 ≠ 0.1 := by
  have p1 := pi_gt_d4
  refine ⟨by rw [show (0.5 / 50 : ℝ) = 0.1 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)], rfl, fun h => ?_⟩
  rw [T0v_desetina _ _ (by norm_num)] at h; linarith

/-- Preveri se: 0,5 kg na vzmeti 50 N/m.
trditev: FIZ-SS-3/nihanje#kviz-nihajni-cas
besedilo: »$t_0 = 2\pi\sqrt{\dfrac{0{,}5\,\mathrm{kg}}{50\,\mathrm{N/m}}} = 2\pi \cdot 0{,}1\,\mathrm{s} \approx 0{,}63\,\mathrm{s}$.« -/
theorem kviz_nihajni_cas : T0v 0.5 50 = 2 * π * 0.1 ∧ |2 * π * 0.1 - 0.63| < 0.005 := by
  have p1 := pi_gt_d4; have p2 := pi_lt_d4
  exact ⟨T0v_desetina _ _ (by norm_num), by rw [abs_lt]; constructor <;> linarith⟩

/-- Preveri se: daljše nihalo ima daljši nihaj, zato naredi v enem dnevu (86 400 s) manj nihajev.
trditev: FIZ-SS-3/nihanje#kviz-ura
besedilo: »$t_0 = 2\pi\sqrt{\dfrac{l}{g}}$: večji $l$ pomeni daljši nihaj, zato ura naredi manj nihajev na dan in zaostaja.« -/
theorem kviz_ura (l l' g : ℝ) (hl : 0 < l) (hg : 0 < g) (h : l < l') :
    T0n l g < T0n l' g ∧ 86400 / T0n l' g < 86400 / T0n l g := by
  have hp := pi_pos
  have h1 : T0n l g < T0n l' g := by
    unfold T0n
    have : √(l / g) < √(l' / g) := Real.sqrt_lt_sqrt (by positivity) (by gcongr)
    gcongr
  have h0 : 0 < T0n l g := by unfold T0n; positivity
  exact ⟨h1, by gcongr⟩

example := kviz_ura 1 2 10 (by norm_num) (by norm_num) (by norm_num)

/-- Preveri se: 5 cm = 0,05 m.
trditev: FIZ-SS-3/nihanje#kviz-pretvorba
besedilo: »Pretvorba je pravilna: $5\,\mathrm{cm} = 0{,}05\,\mathrm{m}$.« -/
theorem kviz_pretvorba : 5 * cm = 0.05 := by norm_num [cm]

/-- Preveri se: brez kvadrata dobi učenec 2 J, prava energija s kvadrirano amplitudo ni 2 J.
trditev: FIZ-SS-3/nihanje#kviz-brez-kvadrata
besedilo: »Amplituda v formuli za energijo je kvadrirana, učenec pa je ni kvadriral.« -/
theorem kviz_brez_kvadrata :
    (1 / 2 * 80 * 0.05 : ℝ) = 2 ∧ 1 / 2 * 80 * (5 * cm) ^ 2 ≠ 1 / 2 * 80 * (5 * cm) := by norm_num [cm]

/-- Preveri se: W = 0,1 J in največja hitrost 1 m/s.
trditev: FIZ-SS-3/nihanje#kviz-energija
besedilo: »Pravilno je $W = \dfrac{1}{2} \cdot 80 \cdot 0{,}05^2 = 0{,}1\,\mathrm{J}$ in nato $v_0 = 1\,\mathrm{m/s}$.« -/
theorem kviz_energija (W v₀ : ℝ) (hv : 0 ≤ v₀) (h1 : W = 1 / 2 * 80 * (5 * cm) ^ 2)
    (h2 : W = 1 / 2 * 0.2 * v₀ ^ 2) : W = 1 / 2 * 80 * 0.05 ^ 2 ∧ W = 0.1 ∧ v₀ = 1 := by
  have hW : W = 0.1 := by rw [h1, cm]; norm_num
  refine ⟨by rw [h1, cm]; norm_num, hW, ?_⟩
  rw [hW] at h2
  exact (pow_left_inj₀ hv (by norm_num) two_ne_zero).1 (by linarith)

example := kviz_energija 0.1 1 (by norm_num) (by norm_num [cm]) (by norm_num)

/-- Preveri se: nihajni čas gugalnice je pri vsaki masi (tudi trikratni) isti, 2π√(l/g).
trditev: FIZ-SS-3/nihanje#kviz-gugalnica
besedilo: »Gugalnica je približno matematično nihalo: $t_0 = 2\pi\sqrt{\dfrac{l}{g}}$ je odvisen le od dolžine in $g$, ne od mase.« -/
theorem kviz_gugalnica (m l g : ℝ) (hm : 0 < m) :
    T0v m (m * g / l) = 2 * π * √(l / g) ∧ T0v (3 * m) (3 * m * g / l) = T0v m (m * g / l) := by
  rw [T0n_je_T0v m l g hm.ne', T0n_je_T0v (3 * m) l g (by positivity)]
  exact ⟨rfl, rfl⟩

example := kviz_gugalnica 20 2.5 9.81 (by norm_num)

/-- pomozno -/
theorem koren_nihala : 0.4789 < √(2.25 / 9.81) ∧ √(2.25 / 9.81) < 0.479 :=
  ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩

/-- Preveri se: brez 2π dobiš približno 0,48.
trditev: FIZ-SS-3/nihanje#kviz-brez-2pi
besedilo: »Pozabil si pomnožiti z $2\pi$.« -/
theorem kviz_brez_2pi : |√(2.25 / 9.81) - 0.48| < 0.005 ∧ T0n 2.25 9.81 = 2 * π * √(2.25 / 9.81) := by
  obtain ⟨h1, h2⟩ := koren_nihala
  exact ⟨by rw [abs_lt]; constructor <;> linarith, rfl⟩

/-- Preveri se: brez korena dobiš približno 1,44; pravi obrazec ima koren.
trditev: FIZ-SS-3/nihanje#kviz-brez-korena
besedilo: »Pozabil si koreniti: $t_0 = 2\pi\sqrt{\dfrac{l}{g}}$.« -/
theorem kviz_brez_korena :
    |2 * π * (2.25 / 9.81) - 1.44| < 0.005 ∧ T0n 2.25 9.81 = 2 * π * √(2.25 / 9.81) := by
  have p1 := pi_gt_d4; have p2 := pi_lt_d4
  exact ⟨by rw [abs_lt]; constructor <;> linarith, rfl⟩

/-- Preveri se: nihajni čas nihala z dolžino 2,25 m.
trditev: FIZ-SS-3/nihanje#kviz-nihalo
besedilo: »$t_0 = 2\pi\sqrt{\dfrac{2{,}25\,\mathrm{m}}{9{,}81\,\mathrm{m/s^2}}} \approx 2\pi \cdot 0{,}479\,\mathrm{s} \approx 3{,}01\,\mathrm{s}$.« -/
theorem kviz_nihalo : |√(2.25 / 9.81) - 0.479| < 0.0005 ∧ |T0n 2.25 9.81 - 3.01| < 0.005 := by
  obtain ⟨h1, h2⟩ := koren_nihala
  obtain ⟨h3, h4⟩ := ocena (2.25 / 9.81) 0.4789 0.479 3.008 3.01 (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by rw [abs_lt]; constructor <;> linarith, ?_⟩
  rw [T0n, abs_lt]; constructor <;> linarith

/-- Preveri se: brez kvadrata amplitude dobiš 4; iz ohranitve energije je k = m v₀²/x₀².
trditev: FIZ-SS-3/nihanje#kviz-k-brez-kvadrata
besedilo: »Amplitudo moraš kvadrirati: $k = \dfrac{m v_0^2}{x_0^2}$.« -/
theorem kviz_k_brez_kvadrata (m k x₀ v₀ : ℝ) (hx : x₀ ≠ 0) :
    (1 / 2 * k * x₀ ^ 2 = 1 / 2 * m * v₀ ^ 2 ↔ k = m * v₀ ^ 2 / x₀ ^ 2) ∧
      (0.40 * 1.0 ^ 2 / 0.10 : ℝ) = 4 := by
  refine ⟨?_, by norm_num⟩
  rw [eq_div_iff (by positivity)]
  constructor <;> intro h <;> linarith

example := kviz_k_brez_kvadrata 0.4 40 0.1 1 (by norm_num)

/-- Preveri se: 10 cm = 0,10 m; s centimetri dobiš 0,004.
trditev: FIZ-SS-3/nihanje#kviz-k-centimetri
besedilo: »Amplitudo moraš vstaviti v metrih: $10\,\mathrm{cm} = 0{,}10\,\mathrm{m}$.« -/
theorem kviz_k_centimetri : 10 * cm = 0.10 ∧ (0.40 * 1.0 ^ 2 / 10 ^ 2 : ℝ) = 0.004 := by norm_num [cm]

/-- Preveri se: koeficient vzmeti iz ohranitve energije je natanko 40 N/m.
trditev: FIZ-SS-3/nihanje#kviz-koeficient
besedilo: »Energija se ohranja: $\dfrac{1}{2} k x_0^2 = \dfrac{1}{2} m v_0^2$, zato $k = \dfrac{m v_0^2}{x_0^2} = \dfrac{0{,}40\,\mathrm{kg} \cdot (1{,}0\,\mathrm{m/s})^2}{(0{,}10\,\mathrm{m})^2} = 40\,\mathrm{N/m}$.« -/
theorem kviz_koeficient (k : ℝ) :
    (1 / 2 * k * (10 * cm) ^ 2 = 1 / 2 * 0.40 * 1.0 ^ 2 ↔ k = 0.40 * 1.0 ^ 2 / 0.10 ^ 2) ∧
      (0.40 * 1.0 ^ 2 / 0.10 ^ 2 : ℝ) = 40 := by
  rw [cm]
  refine ⟨?_, by norm_num⟩
  constructor <;> intro h <;> norm_num at h ⊢ <;> linarith

/-- Preveri se: ob prehodu skozi ravnovesno lego sta rezultanta in pospešek nič.
trditev: FIZ-SS-3/nihanje#kviz-pospesek-nic
besedilo: »Ob prehodu skozi ravnovesno lego je rezultanta sil nič, zato je nič tudi pospešek ($a = -\omega^2 x$).« -/
theorem kviz_pospesek_nic (m k : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a) (t : ℝ)
    (hx : x t = 0) : m * a t = 0 ∧ a t = 0 ∧ a t = -om k m ^ 2 * x t := by
  have := pospesek hm hk h t
  exact ⟨by rw [h.N, hx, mul_zero], by rw [this, hx, mul_zero], this⟩

example := kviz_pospesek_nic _ _ _ _ _ (by norm_num) (by norm_num) zgled_sin 0 (by simp)

/-- Preveri se: pri x = 0 je a = 0 in hitrost (strmina grafa odmika) po velikosti največja.
trditev: FIZ-SS-3/nihanje#kviz-tocka-b
besedilo: »V B gre utež skozi ravnovesno lego: $x = 0$, zato je $a = 0$, hitrost pa je največja (graf je tam najbolj strm).« -/
theorem kviz_tocka_b (m k : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a) (t : ℝ)
    (hx : x t = 0) : a t = 0 ∧ (∀ s, |v s| ≤ |v t|) ∧ ∀ s, |deriv x s| ≤ |deriv x t| := by
  have h1 := (ravnovesna_lega m k x v a hm hk h t hx).2
  refine ⟨(kviz_pospesek_nic m k x v a hm hk h t hx).2.1, h1, fun s => ?_⟩
  rw [(h.hx s).deriv, (h.hx t).deriv]; exact h1 s

example := kviz_tocka_b _ _ _ _ _ (by norm_num) (by norm_num) zgled_sin 0 (by simp)

/-- Preveri se: ω t = 5·0,1 = 0,5 (radiana); pri 0,5 stopinje bi dobil približno 0,40.
trditev: FIZ-SS-3/nihanje#kviz-stopinje
besedilo: »Računalo je bilo nastavljeno na stopinje. Kot $\omega t = 0{,}5$ je v radianih.« -/
theorem kviz_stopinje : (5 * 0.1 : ℝ) = 0.5 ∧ |5 * (8 * cm) * cos (st 0.5) - 0.40| < 0.005 := by
  have p1 := pi_pos; have p2 := pi_lt_d4
  have h1 := one_sub_sq_div_two_le_cos (x := st 0.5)
  have h2 := cos_le_one (st 0.5)
  have h3 : st 0.5 ^ 2 < 0.01 := by
    have a1 : 0 ≤ st 0.5 := by unfold st; positivity
    have a2 : st 0.5 < 0.1 := by unfold st; linarith
    nlinarith
  refine ⟨by norm_num, ?_⟩
  rw [cm, abs_lt]; constructor <;> linarith

/-- Preveri se: s sinusom dobiš približno 0,19; hitrost je odvod odmika, ω x₀ cos ωt.
trditev: FIZ-SS-3/nihanje#kviz-sinus
besedilo: »Za hitrost uporabi kosinus: $v = \omega x_0 \cos\omega t$.« -/
theorem kviz_sinus :
    (∀ x₀ w t : ℝ, HasDerivAt (fun t => x₀ * sin (w * t)) (w * x₀ * cos (w * t)) t) ∧
      |5 * (8 * cm) * sin 0.5 - 0.19| < 0.005 := by
  obtain ⟨-, -, h1, h2⟩ := pol_radiana
  refine ⟨fun x₀ w t => ((odvod_sin w t).const_mul x₀).congr_deriv (by ring), ?_⟩
  rw [cm, abs_lt]; constructor <;> linarith

/-- Preveri se: hitrost ob t = 0,1 s je 0,35 m/s (na stotinko).
trditev: FIZ-SS-3/nihanje#kviz-hitrost
besedilo: »$v = \omega x_0 \cos\omega t = 5\,\mathrm{s^{-1}} \cdot 0{,}08\,\mathrm{m} \cdot \cos 0{,}5 \approx 0{,}35\,\mathrm{m/s}$.« -/
theorem kviz_hitrost (x : ℝ → ℝ) (h : ∀ t, x t = 8 * cm * sin (5 * t)) :
    HasDerivAt x (5 * 0.08 * cos 0.5) 0.1 ∧ |5 * 0.08 * cos 0.5 - 0.35| < 0.005 := by
  obtain ⟨h1, h2, -, -⟩ := pol_radiana
  constructor
  · rw [funext h]
    refine ((odvod_sin 5 0.1).const_mul (8 * cm)).congr_deriv ?_
    rw [show (5 : ℝ) * 0.1 = 0.5 by norm_num, cm]; ring
  · rw [abs_lt]; constructor <;> linarith

example := kviz_hitrost (fun t => 8 * cm * sin (5 * t)) (fun _ => rfl)

/-- Preveri se: 4 cm = 0,04 m; z x = 4 dobiš približno 9,93 s.
trditev: FIZ-SS-3/nihanje#kviz-odmik-v-metrih
besedilo: »Odmik vstavi v metrih: $4\,\mathrm{cm} = 0{,}04\,\mathrm{m}$.« -/
theorem kviz_odmik_v_metrih : 4 * cm = 0.04 ∧ |2 * π / √(1.6 / 4) - 9.93| < 0.005 := by
  refine ⟨by norm_num [cm], ?_⟩
  obtain ⟨h1, h2⟩ := ocena (4 / 1.6) 1.58113 1.58114 9.9342 9.9349 (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num) (by norm_num)
  rw [show (1.6 : ℝ) / 4 = (4 / 1.6)⁻¹ by norm_num, Real.sqrt_inv, div_inv_eq_mul, abs_lt]
  constructor <;> linarith

/-- Preveri se: iz m a = −k x dobimo ω² = |a|/|x|; brez korena dobiš približno 0,16.
trditev: FIZ-SS-3/nihanje#kviz-brez-korenjenja
besedilo: »$\dfrac{a}{x}$ je $\omega^2$, ne $\omega$: najprej koreni.« -/
theorem kviz_brez_korenjenja (w x a : ℝ) (hx : x ≠ 0) (h : a = -w ^ 2 * x) :
    |a| / |x| = w ^ 2 ∧ |2 * π / (1.6 / 0.04) - 0.16| < 0.005 := by
  have p1 := pi_gt_d4; have p2 := pi_lt_d4
  constructor
  · rw [h, abs_mul, abs_neg, abs_of_nonneg (sq_nonneg w), mul_div_cancel_right₀ _ (abs_ne_zero.2 hx)]
  · rw [abs_lt]; constructor <;> norm_num <;> linarith

example := kviz_brez_korenjenja 2 1 (-4) (by norm_num) (by norm_num)

/-- Preveri se: pospešek 1,6 m/s² pri odmiku 4 cm da ω² = 40, ω ≈ 6,32 in t₀ ≈ 0,99 s, brez mase in koeficienta.
trditev: FIZ-SS-3/nihanje#kviz-nihajni-cas-iz-pospeska
besedilo: »Iz $ma = -kx$ sledi $a = -\omega^2 x$, torej $\omega^2 = \dfrac{1{,}6}{0{,}04}\,\mathrm{s^{-2}} = 40\,\mathrm{s^{-2}}$. Nato $\omega \approx 6{,}32\,\mathrm{s^{-1}}$ in $t_0 = \dfrac{2\pi}{\omega} \approx 0{,}99\,\mathrm{s}$.« -/
theorem kviz_nihajni_cas_iz_pospeska (m k w x a : ℝ) (hm : 0 < m) (hw : 0 < w) (hN : m * a = -k * x)
    (hk : w ^ 2 = k / m) (hx : |x| = 4 * cm) (ha : |a| = 1.6) :
    a = -w ^ 2 * x ∧ w ^ 2 = 1.6 / 0.04 ∧ w ^ 2 = 40 ∧ |w - 6.32| < 0.005 ∧ |2 * π / w - 0.99| < 0.005 := by
  have e : a = -w ^ 2 * x := by rw [hk]; field_simp; linarith
  have h40 : w ^ 2 = 40 := by
    have h1 := ha
    rw [e, abs_mul, abs_neg, abs_of_nonneg (sq_nonneg w), hx, cm] at h1
    linarith
  have w1 : 6.3245 < w := by nlinarith
  have w2 : w < 6.3247 := by nlinarith
  have p1 := pi_gt_d4; have p2 := pi_lt_d4
  refine ⟨e, by rw [h40]; norm_num, h40, by rw [abs_lt]; constructor <;> linarith, ?_⟩
  rw [abs_lt, lt_sub_iff_add_lt, lt_div_iff₀ hw, sub_lt_iff_lt_add, div_lt_iff₀ hw]
  constructor <;> linarith

example := kviz_nihajni_cas_iz_pospeska 1 40 (√40) (4 * cm) (-1.6) (by norm_num) (by positivity)
  (by rw [cm]; norm_num) (by rw [Real.sq_sqrt (by norm_num)]; norm_num)
  (abs_of_pos (by norm_num [cm])) (by rw [abs_neg, abs_of_pos (by norm_num)])

/-- Preveri se: z l cos φ₀ namesto dviga dobiš približno 4,70.
trditev: FIZ-SS-3/nihanje#kviz-dvig-kosinus
besedilo: »Dvig je $h = l(1 - \cos\varphi_0)$, ne $l\cos\varphi_0$.« -/
theorem kviz_dvig_kosinus :
    (∀ l φ, (legaNiti l φ).2 - (legaNiti l 0).2 = l * (1 - cos φ)) ∧
      |√(2 * 9.81 * (1.2 * cos (st 20))) - 4.70| < 0.005 := by
  obtain ⟨h1, h2, -, -⟩ := dvajset
  refine ⟨fun l φ => (dvig l φ).1, ?_⟩
  have a1 : (4.7 : ℝ) < √(2 * 9.81 * (1.2 * cos (st 20))) := Real.lt_sqrt_of_sq_lt (by linarith)
  have a2 : √(2 * 9.81 * (1.2 * cos (st 20))) < 4.705 := (Real.sqrt_lt' (by norm_num)).2 (by linarith)
  rw [abs_lt]; constructor <;> linarith

/-- Preveri se: z l sin φ₀ namesto dviga dobiš približno 2,84.
trditev: FIZ-SS-3/nihanje#kviz-dvig-sinus
besedilo: »Dvig je $h = l(1 - \cos\varphi_0)$, ne $l\sin\varphi_0$.« -/
theorem kviz_dvig_sinus :
    (∀ l φ, (legaNiti l φ).2 - (legaNiti l 0).2 = l * (1 - cos φ)) ∧
      |√(2 * 9.81 * (1.2 * sin (st 20))) - 2.84| < 0.005 := by
  obtain ⟨-, -, h1, h2⟩ := dvajset
  refine ⟨fun l φ => (dvig l φ).1, ?_⟩
  have a1 : (2.836 : ℝ) < √(2 * 9.81 * (1.2 * sin (st 20))) := Real.lt_sqrt_of_sq_lt (by linarith)
  have a2 : √(2 * 9.81 * (1.2 * sin (st 20))) < 2.844 := (Real.sqrt_lt' (by norm_num)).2 (by linarith)
  rw [abs_lt]; constructor <;> linarith

/-- Preveri se: dvig 0,072 m in hitrost 1,19 m/s iz ohranitve energije (nezaokrožen vmesni rezultat).
trditev: FIZ-SS-3/nihanje#kviz-nitno-nihalo
besedilo: »$h = 1{,}2\,\mathrm{m} \cdot (1 - \cos 20°) \approx 0{,}072\,\mathrm{m}$, nato $v_0 = \sqrt{2gh} \approx 1{,}19\,\mathrm{m/s}$.« -/
theorem kviz_nitno_nihalo :
    |1.2 * (1 - cos (st 20)) - 0.072| < 0.0005 ∧ |√(2 * 9.81 * (1.2 * (1 - cos (st 20)))) - 1.19| < 0.005 := by
  obtain ⟨h1, h2, -, -⟩ := dvajset
  have a1 : (1.186 : ℝ) < √(2 * 9.81 * (1.2 * (1 - cos (st 20)))) := Real.lt_sqrt_of_sq_lt (by linarith)
  have a2 : √(2 * 9.81 * (1.2 * (1 - cos (st 20)))) < 1.194 := (Real.sqrt_lt' (by norm_num)).2 (by linarith)
  constructor <;> rw [abs_lt] <;> constructor <;> linarith

end Evklid.Lekcije.FIZ_SS_3.Nihanje
