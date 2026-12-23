/-
vir: content/lessons/FIZ-TEK-SS/nihanje-in-valovanje.md
sha256: f20521d3928c9640d56edb850719fcae553a538371dde9fae078181f36c6ef13
Model: količine so realna števila v osnovnih enotah SI (kg, m, s, N, N/m, Hz, J); cm je faktor `cm`, stopinje `st x` = x·π/180.
Nihanje na vzmeti (`VzmetnoNihanje m k x v a`): hitrost v je odvod odmika x, pospešek a odvod hitrosti, 2. Newtonov zakon
m·a = −k·x; iz njega sledijo gibanje, nihajni čas (najmanjša perioda) in ohranitev energije. Nihalo pri majhnih kotih je isto
nihanje s k = m g/l, fizično nihalo pa z J namesto m in k = m g d (sin φ ≈ φ; do 10° je napaka pod 1 %, dokazano).
`T0v m k` = 2π√(m/k), `T0n l g` = 2π√(l/g). Kroglica kroži po (A cos ωt, A sin ωt), senca je prva koordinata.
Vsota nasproti potujočih valov je `stoj A lam nu x t` = 2A sin(2πx/λ) cos(2πνt); `Vozel`: lega, ki ves čas miruje; `Hrbet`:
lega z največjo amplitudo. Vpeta konca strune sta vozla. Zaokrožene vrednosti so meje na zapisana mesta.
Ni v Leanu: definicije pojmov (nihaj, amplituda, hertz, prečno in vzdolžno valovanje), segrevanje hrane v hrbtih, odboj vala, da
je izmerjena hitrost res hitrost svetlobe, da napetost strune ob pritisku ostane enaka (predpostavka), da se energija širi, valovanje v
steklenici z ozkim vratom, preverjanje enot pod korenom, zgodbe, risbe in simulacija.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false

namespace Evklid.Lekcije.FIZ_TEK_SS.NihanjeInValovanje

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

/-- Harmonično nihanje z amplitudo A.
pomozno -/
theorem zgled (m k A : ℝ) (hm : 0 < m) (hk : 0 < k) : VzmetnoNihanje m k (fun t => A * cos (om k m * t))
    (fun t => -(om k m * A) * sin (om k m * t)) (fun t => -(om k m ^ 2 * A) * cos (om k m * t)) where
  hx t := ((odvod_cos (om k m) t).const_mul A).congr_deriv (by ring)
  hv t := ((odvod_sin (om k m) t).const_mul (-(om k m * A))).congr_deriv (by ring)
  N t := by rw [om_sq hk hm]; field_simp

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

/-- Stoječe valovanje z valovno dolžino lam in frekvenco nu; v x = 0 je vozel. -/
noncomputable def stoj (A lam nu x t : ℝ) : ℝ := 2 * A * sin (2 * π * x / lam) * cos (2 * π * nu * t)
/-- Lega x je vozel: tam odmik ves čas ostane nič. -/
def Vozel (A lam nu x : ℝ) : Prop := ∀ t, stoj A lam nu x t = 0
/-- Lega x je hrbet: tam je amplituda največja možna, 2|A|. -/
def Hrbet (A lam nu x : ℝ) : Prop := |stoj A lam nu x 0| = 2 * |A|

/-- pomozno -/
theorem stojece_je_vsota (A lam nu x t : ℝ) :
    A * sin (2 * π * (x / lam - nu * t)) + A * sin (2 * π * (x / lam + nu * t)) = stoj A lam nu x t := by
  rw [stoj, show 2 * π * (x / lam - nu * t) = 2 * π * x / lam - 2 * π * nu * t by ring,
    show 2 * π * (x / lam + nu * t) = 2 * π * x / lam + 2 * π * nu * t by ring, sin_sub, sin_add]
  ring

/-- pomozno -/
theorem vozel_n (A lam nu x : ℝ) (hA : A ≠ 0) (hl : lam ≠ 0) : Vozel A lam nu x ↔ ∃ n : ℤ, x = n * (lam / 2) := by
  have hp := pi_ne_zero
  have h1 : Vozel A lam nu x ↔ sin (2 * π * x / lam) = 0 := by
    constructor
    · intro h
      have := h 0
      simpa [stoj, hA] using this
    · intro h t; simp [stoj, h]
  rw [h1, sin_eq_zero_iff]
  refine exists_congr fun n => ?_
  rw [eq_div_iff hl]
  constructor
  · intro h
    exact mul_left_cancel₀ (mul_ne_zero two_ne_zero hp) (by linarith)
  · intro h; rw [h]; ring

/-- pomozno -/
theorem hrbet_n (A lam nu x : ℝ) (hA : A ≠ 0) (hl : lam ≠ 0) :
    Hrbet A lam nu x ↔ ∃ n : ℤ, x = (n + 1 / 2) * (lam / 2) := by
  have hp := pi_ne_zero
  have h1 : Hrbet A lam nu x ↔ cos (2 * π * x / lam) = 0 := by
    have e : |stoj A lam nu x 0| = 2 * |A| * |sin (2 * π * x / lam)| := by
      rw [stoj, mul_zero, cos_zero, mul_one, abs_mul, abs_mul, abs_two]
    have hA' : 2 * |A| ≠ 0 := by positivity
    rw [Hrbet, e, mul_eq_left₀ hA', ← sq_eq_sq₀ (abs_nonneg _) zero_le_one, sq_abs, ← sq_eq_zero_iff (a := cos _)]
    have := sin_sq_add_cos_sq (2 * π * x / lam)
    constructor <;> intro h <;> linarith
  rw [h1, cos_eq_zero_iff]
  refine exists_congr fun n => ?_
  rw [div_eq_iff hl]
  constructor
  · intro h
    exact mul_left_cancel₀ (mul_ne_zero two_ne_zero hp) (by linarith)
  · intro h; rw [h]; ring

/-- Amplituda v hrbtu je res največja, |2A|.
pomozno -/
theorem stoj_le (A lam nu x t : ℝ) : |stoj A lam nu x t| ≤ 2 * |A| := by
  rw [stoj, abs_mul, abs_mul, abs_mul, abs_two, mul_assoc]
  refine mul_le_of_le_one_right (by positivity) ?_
  have h1 := abs_sin_le_one (2 * π * x / lam)
  have h2 := abs_cos_le_one (2 * π * nu * t)
  nlinarith [abs_nonneg (sin (2 * π * x / lam)), abs_nonneg (cos (2 * π * nu * t))]

/-- Struna z dolžino L je vpeta v 0 in L (vozla) natanko tedaj, ko je L celo število polovic λ.
pomozno -/
theorem vpeta (A lam nu L : ℝ) (hA : A ≠ 0) (hl : 0 < lam) (hL : 0 < L) :
    (Vozel A lam nu 0 ∧ Vozel A lam nu L) ↔ ∃ n : ℕ, 1 ≤ n ∧ L = n * (lam / 2) := by
  rw [vozel_n _ _ _ _ hA hl.ne', vozel_n _ _ _ _ hA hl.ne']
  constructor
  · rintro ⟨-, n, hn⟩
    have h0 : (0 : ℝ) < n := pos_of_mul_pos_left (hn ▸ hL) (by positivity)
    have h1 : 0 < n := by exact_mod_cast h0
    refine ⟨n.toNat, by omega, ?_⟩
    rw [hn]; congr 1
    exact_mod_cast (Int.toNat_of_nonneg h1.le).symm
  · rintro ⟨n, -, hn⟩
    exact ⟨⟨0, by simp⟩, ⟨n, by exact_mod_cast hn⟩⟩

/-- Vozli n-tega lastnega nihanja (λ = 2L/n) na struni: 0, L/n, …, L; skupaj n + 1.
pomozno -/
theorem vozli_mn (A nu L : ℝ) (n : ℕ) (hA : A ≠ 0) (hL : 0 < L) (hn : 1 ≤ n) :
    {x | x ∈ Set.Icc 0 L ∧ Vozel A (2 * L / n) nu x} = (fun k : ℕ => (k : ℝ) * (L / n)) '' ↑(Finset.range (n + 1)) ∧
      {x | x ∈ Set.Icc 0 L ∧ Vozel A (2 * L / n) nu x}.ncard = n + 1 := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hd : 0 < L / n := by positivity
  have e : {x | x ∈ Set.Icc 0 L ∧ Vozel A (2 * L / n) nu x} =
      (fun k : ℕ => (k : ℝ) * (L / n)) '' ↑(Finset.range (n + 1)) := by
    ext x
    rw [Set.mem_ofPred_eq, vozel_n _ _ _ _ hA (by positivity), show 2 * L / n / 2 = L / n by ring]
    simp only [Set.mem_Icc, Set.mem_image, Finset.coe_range, Set.mem_Iio]
    constructor
    · rintro ⟨⟨h0, h1⟩, k, rfl⟩
      have k0 : (0 : ℝ) ≤ k := nonneg_of_mul_nonneg_left h0 hd
      have k0' : 0 ≤ k := by exact_mod_cast k0
      have k1 : (k : ℝ) ≤ n := by
        have : (k : ℝ) * (L / n) ≤ n * (L / n) := by rw [mul_div_cancel₀ _ hn'.ne']; exact h1
        exact le_of_mul_le_mul_right this hd
      have k1' : k ≤ n := by exact_mod_cast k1
      refine ⟨k.toNat, by omega, ?_⟩
      congr 1
      exact_mod_cast Int.toNat_of_nonneg k0'
    · rintro ⟨k, hk, rfl⟩
      have hk' : (k : ℝ) ≤ n := by exact_mod_cast Nat.lt_succ_iff.1 hk
      refine ⟨⟨by positivity, ?_⟩, k, by push_cast; rfl⟩
      calc (k : ℝ) * (L / n) ≤ n * (L / n) := by gcongr
        _ = L := mul_div_cancel₀ _ hn'.ne'
  refine ⟨e, ?_⟩
  rw [e, Set.ncard_image_of_injective, Set.ncard_coe_finset, Finset.card_range]
  intro a b h
  exact_mod_cast mul_right_cancel₀ hd.ne' h

/-- Hrbti n-tega lastnega nihanja (λ = 2L/n) na struni: L/(2n), 3L/(2n), …; skupaj n.
pomozno -/
theorem hrbti_mn (A nu L : ℝ) (n : ℕ) (hA : A ≠ 0) (hL : 0 < L) (hn : 1 ≤ n) :
    {x | x ∈ Set.Icc 0 L ∧ Hrbet A (2 * L / n) nu x}.ncard = n := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hd : 0 < L / n := by positivity
  have hL' : (n : ℝ) * (L / n) = L := mul_div_cancel₀ _ hn'.ne'
  have e : {x | x ∈ Set.Icc 0 L ∧ Hrbet A (2 * L / n) nu x} =
      (fun k : ℕ => ((k : ℝ) + 1 / 2) * (L / n)) '' ↑(Finset.range n) := by
    ext x
    rw [Set.mem_ofPred_eq, hrbet_n _ _ _ _ hA (by positivity), show 2 * L / n / 2 = L / n by ring]
    simp only [Set.mem_Icc, Set.mem_image, Finset.coe_range, Set.mem_Iio]
    constructor
    · rintro ⟨⟨h0, h1⟩, k, rfl⟩
      have k0 : (0 : ℝ) ≤ k + 1 / 2 := nonneg_of_mul_nonneg_left h0 hd
      have k1 : (k : ℝ) + 1 / 2 ≤ n := le_of_mul_le_mul_right (by rw [hL']; exact h1) hd
      have k0' : -1 < k := by
        have : ((-1 : ℤ) : ℝ) < k := by push_cast; linarith
        exact_mod_cast this
      have k1' : k < n := by
        have : (k : ℝ) < n := by linarith
        exact_mod_cast this
      refine ⟨k.toNat, by omega, ?_⟩
      congr 2
      exact_mod_cast Int.toNat_of_nonneg (by omega : 0 ≤ k)
    · rintro ⟨k, hk, rfl⟩
      have hk' : (k : ℝ) + 1 ≤ n := by exact_mod_cast hk
      refine ⟨⟨by positivity, ?_⟩, k, by push_cast; rfl⟩
      calc ((k : ℝ) + 1 / 2) * (L / n) ≤ n * (L / n) := by gcongr; linarith
        _ = L := hL'
  rw [e, Set.ncard_image_of_injective, Set.ncard_coe_finset, Finset.card_range]
  intro a b h
  have := mul_right_cancel₀ hd.ne' h
  exact_mod_cast add_right_cancel this

/-- pomozno -/
theorem T0v_poz (m k : ℝ) (hm : 0 < m) (hk : 0 < k) : 0 < T0v m k := by have := pi_pos; unfold T0v; positivity
/-- pomozno -/
theorem T0v_krat (m k c : ℝ) (hc : 0 ≤ c) : T0v (c ^ 2 * m) k = c * T0v m k := by
  rw [T0v, T0v, mul_div_assoc, Real.sqrt_mul (by positivity), Real.sqrt_sq hc]; ring
/-- pomozno -/
theorem T0n_krat (l g c : ℝ) (hc : 0 ≤ c) : T0n (c * l) g = √c * T0n l g := by
  rw [T0n, T0n, mul_div_assoc, Real.sqrt_mul hc]; ring
/-- Vzmet s k = m g/l niha kot nihalo dolžine l.
pomozno -/
theorem T0v_nihalo (m l g : ℝ) (hm : 0 < m) : T0v m (m * g / l) = T0n l g := by
  rw [T0v, T0n]; congr 2
  rw [div_div_eq_mul_div, mul_div_mul_left _ _ hm.ne']
/-- pomozno -/
theorem T0v_ostro (m m' k : ℝ) (hm : 0 < m) (hk : 0 < k) (h : m < m') : T0v m k < T0v m' k := by
  have hp := pi_pos
  unfold T0v
  have : √(m / k) < √(m' / k) := Real.sqrt_lt_sqrt (by positivity) (by gcongr)
  gcongr
/-- pomozno -/
theorem T0v_enak (m m' k : ℝ) (hm : 0 < m) (hm' : 0 < m') (hk : 0 < k) : T0v m k = T0v m' k ↔ m = m' := by
  constructor
  · intro h
    rcases lt_trichotomy m m' with g | g | g
    · exact absurd h (T0v_ostro m m' k hm hk g).ne
    · exact g
    · exact absurd h (T0v_ostro m' m k hm' hk g).ne'
  · rintro rfl; rfl

/-! ## Razlaga 1 in 2 -/

/-- Razlaga 1: N nihajev po t₀ traja T = N t₀; frekvenca ν je število nihajev na sekundo (ν T = N), torej ν = 1/t₀.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#frekvenca
besedilo: »$$\nu = \frac{1}{t_0}$$« -/
theorem frekvenca (N T t₀ nu : ℝ) (hN : 0 < N) (ht : 0 < t₀) (hT : T = N * t₀) (hnu : nu * T = N) : nu = 1 / t₀ := by
  rw [eq_div_iff ht.ne']
  exact mul_right_cancel₀ hN.ne' (by rw [one_mul]; rw [hT] at hnu; linarith)

example := frekvenca 50 40 0.8 1.25 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 1: 50 nihajev v 40 s: nihajni čas in frekvenca.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#metronom
besedilo: »*Preizkus:* metronom na kuhinjski polici naredi $50$ nihajev v $40\,\mathrm{s}$. Nihajni čas je $0{,}8\,\mathrm{s}$, frekvenca $1{,}25\,\mathrm{Hz}$.« -/
theorem metronom (t₀ nu : ℝ) (h : 50 * t₀ = 40) (hnu : nu * 40 = 50) : t₀ = 0.8 ∧ nu = 1.25 ∧ nu = 1 / t₀ := by
  have h1 : t₀ = 0.8 := by linarith
  have h2 : nu = 1.25 := by linarith
  subst h1 h2; norm_num

example := metronom 0.8 1.25 (by norm_num) (by norm_num)

/-- Razlaga 2: če je x(t) nihanje na vzmeti, je tudi 2x(t): v vsakem trenutku dvakratni odmik, dvakratna sila in dvakratna
hitrost, torej dvakrat daljša pot v istem času; nihajni čas (najmanjša perioda) je pri vseh amplitudah isti.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#amplituda
besedilo: »Zato nihajni čas ni odvisen od amplitude: dvakrat večji odmik da dvakrat večjo silo in utež dvakrat daljšo pot opravi v enakem času.« -/
theorem amplituda (m k : ℝ) (x v a y w b : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a)
    (h' : VzmetnoNihanje m k y w b) (hx : x 0 ≠ 0) (hv : v 0 = 0) (hy : y 0 = 2 * x 0) (hw : w 0 = 0) :
    (∀ t, y t = 2 * x t ∧ -k * y t = 2 * (-k * x t) ∧ w t = 2 * v t) ∧
      IsLeast {T | 0 < T ∧ ∀ t, x (t + T) = x t} (T0v m k) ∧ IsLeast {T | 0 < T ∧ ∀ t, y (t + T) = y t} (T0v m k) := by
  have e : ∀ t, y t = 2 * x t := fun t => by
    rw [(resitev hm hk h t).1, (resitev hm hk h' t).1, hy, hw, hv]; ring
  refine ⟨fun t => ⟨e t, by rw [e]; ring, ?_⟩, perioda hm hk h hx hv,
    perioda hm hk h' (by rw [hy]; simpa using hx) hw⟩
  · rw [(resitev hm hk h t).2, (resitev hm hk h' t).2, hy, hw, hv]; ring

example := amplituda 1 4 _ _ _ _ _ _ (by norm_num) (by norm_num) (zgled 1 4 3 (by norm_num) (by norm_num))
  (zgled 1 4 6 (by norm_num) (by norm_num)) (by simp) (by simp) (by simp; norm_num) (by simp)

/-- Razlaga 2: Hookov zakon F = −kx s k = 200 N/m in x = 3 cm; sila je nasprotna odmiku (kaže proti ravnovesni legi).
trditev: FIZ-TEK-SS/nihanje-in-valovanje#sila-vzmeti
besedilo: »*Preizkus:* vzmet s $k = 200\,\mathrm{N/m}$ odmakneš za $3\,\mathrm{cm}$. Vleče s silo $6\,\mathrm{N}$ proti ravnovesni legi.« -/
theorem sila_vzmeti (F x : ℝ) (hx : x = 3 * cm) (h : F = -200 * x) : |F| = 6 ∧ F * x < 0 := by
  subst hx h; norm_num [cm, abs_of_neg]

example := sila_vzmeti (-6) 0.03 (by norm_num [cm]) (by norm_num)

/-! ## Razlaga 3: kroženje -/

/-- Kroglica na krožnici s polmerom A po času t. -/
noncomputable def krog (A w t : ℝ) : ℝ × ℝ := (A * cos (w * t), A * sin (w * t))

/-- pomozno -/
theorem krog_perioda (A w : ℝ) (hA : 0 < A) (hw : 0 < w) :
    IsLeast {T | 0 < T ∧ ∀ t, krog A w (t + T) = krog A w t} (2 * π / w) := by
  have hp := pi_pos
  constructor
  · refine ⟨by positivity, fun t => ?_⟩
    rw [krog, krog, mul_add, mul_div_cancel₀ _ hw.ne', cos_add_two_pi, sin_add_two_pi]
  · rintro T ⟨hT, hper⟩
    have h0 := congrArg Prod.fst (hper 0)
    simp only [krog, zero_add, mul_zero, cos_zero] at h0
    obtain ⟨n, hn⟩ := (cos_eq_one_iff _).1 (mul_left_cancel₀ hA.ne' h0)
    have hpos : 0 < (n : ℝ) * (2 * π) := by rw [hn]; positivity
    have hn0 : (0 : ℝ) < n := pos_of_mul_pos_left hpos (by positivity)
    have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast Int.cast_pos.1 hn0
    rw [div_le_iff₀ hw]; nlinarith

/-- Razlaga 3: če kroglica opiše kot ωt in prvič konča obrat po času t₀, je ω = 2π/t₀.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#krozna-frekvenca
besedilo: »$$\omega = \frac{2\pi}{t_0}$$« -/
theorem krozna_frekvenca (A w t₀ : ℝ) (hA : 0 < A) (hw : 0 < w)
    (h : IsLeast {T | 0 < T ∧ ∀ t, krog A w (t + T) = krog A w t} t₀) : w = 2 * π / t₀ := by
  have := pi_pos
  rw [h.unique (krog_perioda A w hA hw)]; field_simp

example := krozna_frekvenca 1 2 _ (by norm_num) (by norm_num) (krog_perioda 1 2 (by norm_num) (by norm_num))

/-- pomozno -/
theorem krog_odvod (A w t : ℝ) : HasDerivAt (fun t => A * cos (w * t)) (-(w * A) * sin (w * t)) t ∧
    HasDerivAt (fun t => A * sin (w * t)) (w * A * cos (w * t)) t ∧
    HasDerivAt (fun t => -(w * A) * sin (w * t)) (-w ^ 2 * (A * cos (w * t))) t ∧
    HasDerivAt (fun t => w * A * cos (w * t)) (-w ^ 2 * (A * sin (w * t))) t :=
  ⟨((odvod_cos w t).const_mul A).congr_deriv (by ring), ((odvod_sin w t).const_mul A).congr_deriv (by ring),
    ((odvod_sin w t).const_mul _).congr_deriv (by ring), ((odvod_cos w t).const_mul _).congr_deriv (by ring)⟩

/-- pomozno -/
theorem pit (c a : ℝ) (hc : 0 ≤ c) : √((c * cos a) ^ 2 + (c * sin a) ^ 2) = c := by
  rw [show (c * cos a) ^ 2 + (c * sin a) ^ 2 = c ^ 2 * (sin a ^ 2 + cos a ^ 2) by ring, sin_sq_add_cos_sq, mul_one,
    Real.sqrt_sq hc]

/-- Razlaga 3: drugi odvod lege kroglice je −ω²·(lega): velikost ω²A = 4π²A/t₀², smer proti središču; prva koordinata
(senca) ima pospešek −ω²x. Newtonov zakon m·a = −k·x velja za senco v vsakem trenutku natanko tedaj, ko je ω² = k/m.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#senca-pospesek
besedilo: »pospešek kroglice $\frac{4\pi^2 A}{t_0^2}$, kar je ravno $\omega^2 A$, in kaže proti središču. Senca ima pospešek, ki je projekcija tega pospeška na vodoravno os. Odmik sence $x$ je projekcija polmera $A$, zato se pospešek skrči v enakem razmerju: $a = -\omega^2 x$, z minusom, ker kaže proti središču. Newtonov zakon za utež pa da $a = \frac{F}{m} = -\frac{k}{m}x$. Obe zvezi se ujemata, če je $\omega^2 = \frac{k}{m}$. Od tod:« -/
theorem senca_pospesek (A w t₀ m k : ℝ) (hA : 0 < A) (hw : 0 < w) (hm : 0 < m) (ht : w = 2 * π / t₀) :
    (∀ t, deriv (deriv fun t => (krog A w t).1) t = -w ^ 2 * (krog A w t).1 ∧
      deriv (deriv fun t => (krog A w t).2) t = -w ^ 2 * (krog A w t).2 ∧
      √((-w ^ 2 * (krog A w t).1) ^ 2 + (-w ^ 2 * (krog A w t).2) ^ 2) = w ^ 2 * A) ∧
      4 * π ^ 2 * A / t₀ ^ 2 = w ^ 2 * A ∧
      (∀ x a : ℝ, m * a = -k * x ↔ a = -(k / m) * x) ∧
      ((∀ t, m * deriv (deriv fun t => (krog A w t).1) t = -k * (krog A w t).1) ↔ w ^ 2 = k / m) := by
  have d1 : ∀ t, deriv (deriv fun t => (krog A w t).1) t = -w ^ 2 * (krog A w t).1 := fun t => by
    rw [show (deriv fun t => (krog A w t).1) = fun t => -(w * A) * sin (w * t) from
      funext fun t => (krog_odvod A w t).1.deriv]
    exact (krog_odvod A w t).2.2.1.deriv
  have d2 : ∀ t, deriv (deriv fun t => (krog A w t).2) t = -w ^ 2 * (krog A w t).2 := fun t => by
    rw [show (deriv fun t => (krog A w t).2) = fun t => w * A * cos (w * t) from
      funext fun t => (krog_odvod A w t).2.1.deriv]
    exact (krog_odvod A w t).2.2.2.deriv
  refine ⟨fun t => ⟨d1 t, d2 t, ?_⟩, by rw [ht]; ring, fun x a => ?_, ?_⟩
  · rw [show (-w ^ 2 * (krog A w t).1) ^ 2 + (-w ^ 2 * (krog A w t).2) ^ 2 =
      (w ^ 2 * A * cos (w * t)) ^ 2 + (w ^ 2 * A * sin (w * t)) ^ 2 by simp only [krog]; ring]
    exact pit _ _ (by positivity)
  · constructor
    · intro h; field_simp; linarith
    · intro h; rw [h]; field_simp
  · simp only [d1]
    rw [eq_div_iff hm.ne']
    constructor
    · intro h
      have h0 := h 0
      simp only [krog, mul_zero, cos_zero, mul_one] at h0
      exact mul_right_cancel₀ hA.ne' (by linarith)
    · intro h t; rw [← h]; ring

example := senca_pospesek 1 2 π 3 12 (by norm_num) (by norm_num) (by norm_num) (by field_simp)

/-- Razlaga 3: iz m·a = −k·x: utež, spuščena iz odmika x(0) ≠ 0, se prvič vrne v isto stanje po 2π√(m/k).
trditev: FIZ-TEK-SS/nihanje-in-valovanje#nihajni-cas-vzmet
besedilo: »$$t_0 = 2\pi\sqrt{\frac{m}{k}}$$« -/
theorem nihajni_cas_vzmet (m k : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (h : VzmetnoNihanje m k x v a)
    (hx : x 0 ≠ 0) (hv : v 0 = 0) : IsLeast {T | 0 < T ∧ ∀ t, x (t + T) = x t} (2 * π * √(m / k)) :=
  perioda hm hk h hx hv

example := nihajni_cas_vzmet 1 4 _ _ _ (by norm_num) (by norm_num) (zgled 1 4 3 (by norm_num) (by norm_num))
  (by simp) (by simp)

/-- pomozno -/
theorem senca_skrajno (A w t : ℝ) (hA : 0 < A) (hw : 0 < w) :
    √((-(w * A) * sin (w * t)) ^ 2 + (w * A * cos (w * t)) ^ 2) = w * A ∧
    |-(w * A) * sin (w * t)| ≤ w * A ∧ (|-(w * A) * sin (w * t)| = w * A ↔ A * cos (w * t) = 0) ∧
      |-w ^ 2 * (A * cos (w * t))| ≤ w ^ 2 * A ∧
      (|-w ^ 2 * (A * cos (w * t))| = w ^ 2 * A ↔ |A * cos (w * t)| = A) := by
  have h1 : 0 < w * A := by positivity
  have h2 : 0 < w ^ 2 * A := by positivity
  have e1 : |-(w * A) * sin (w * t)| = w * A * |sin (w * t)| := by rw [abs_mul, abs_neg, abs_of_pos h1]
  have e2 : |-w ^ 2 * (A * cos (w * t))| = w ^ 2 * A * |cos (w * t)| := by
    rw [abs_mul, abs_mul, abs_neg, abs_of_pos hA, abs_of_pos (by positivity : 0 < w ^ 2)]; ring
  have hq := sin_sq_add_cos_sq (w * t)
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [show (-(w * A) * sin (w * t)) ^ 2 + (w * A * cos (w * t)) ^ 2 =
      (w * A * cos (w * t)) ^ 2 + (w * A * sin (w * t)) ^ 2 by ring]
    exact pit _ _ h1.le
  · rw [e1]; exact mul_le_of_le_one_right h1.le (abs_sin_le_one _)
  · rw [e1, mul_eq_left₀ h1.ne', ← sq_eq_sq₀ (abs_nonneg _) zero_le_one, sq_abs, mul_eq_zero_iff_left hA.ne',
      ← sq_eq_zero_iff (a := cos _)]
    constructor <;> intro h <;> linarith
  · rw [e2]; exact mul_le_of_le_one_right h2.le (abs_cos_le_one _)
  · rw [e2, mul_eq_left₀ h2.ne', abs_mul, abs_of_pos hA, mul_eq_left₀ hA.ne']

/-- Razlaga 3: hitrost sence je odvod A cos ωt, −ωA sin ωt, po velikosti največ ωA, in to natanko v ravnovesni legi (x = 0);
ωA = 2πA/t₀ je hitrost kroglice. Pospešek −ω²x je po velikosti največ ω²A, natanko v skrajni legi (|x| = A).
trditev: FIZ-TEK-SS/nihanje-in-valovanje#najvecja-hitrost
besedilo: »Iz kroženja dobiš brez dela tudi največjo hitrost $v_0 = \omega A$ (to je hitrost kroglice, $\frac{2\pi A}{t_0}$; senca jo doseže v ravnovesni legi) in največji pospešek $a_0 = \omega^2 A$ (v skrajni legi).« -/
theorem najvecja_hitrost (A w t₀ t : ℝ) (hA : 0 < A) (hw : 0 < w) (ht : w = 2 * π / t₀) :
    HasDerivAt (fun t => A * cos (w * t)) (-(w * A) * sin (w * t)) t ∧
      HasDerivAt (fun t => -(w * A) * sin (w * t)) (-w ^ 2 * (A * cos (w * t))) t ∧
      √((-(w * A) * sin (w * t)) ^ 2 + (w * A * cos (w * t)) ^ 2) = w * A ∧ w * A = 2 * π * A / t₀ ∧
      |-(w * A) * sin (w * t)| ≤ w * A ∧ (|-(w * A) * sin (w * t)| = w * A ↔ A * cos (w * t) = 0) ∧
      |-w ^ 2 * (A * cos (w * t))| ≤ w ^ 2 * A ∧
      (|-w ^ 2 * (A * cos (w * t))| = w ^ 2 * A ↔ |A * cos (w * t)| = A) := by
  have s := senca_skrajno A w t hA hw
  exact ⟨(krog_odvod A w t).1, (krog_odvod A w t).2.2.1, s.1, by rw [ht]; ring, s.2⟩

example := najvecja_hitrost 1 2 π 1 (by norm_num) (by norm_num) (by field_simp)

/-- Razlaga 3: 0,20 kg na vzmeti z 20 N/m.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#utez-020
besedilo: »*Preizkus:* utež $0{,}20\,\mathrm{kg}$ na vzmeti z $k = 20\,\mathrm{N/m}$ niha z nihajnim časom približno $0{,}63\,\mathrm{s}$.« -/
theorem utez_020 : |T0v 0.20 20 - 0.63| < 0.005 := by
  obtain ⟨h1, h2⟩ := ocena (0.20 / 20) 0.0999 0.1001 0.626 0.63 (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) (by norm_num)
  rw [T0v, abs_lt]; constructor <;> linarith

/-- Premisli po razlagi 3: štirikratna masa podvoji t₀; amplituda nanj ne vpliva (isti nihajni čas za vsak x(0) ≠ 0), večji
odmik pomeni večjo silo.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#stirikratna-masa
besedilo: »Podvoji se. Masa je pod korenom: $\sqrt{4} = 2$. Amplituda nanj ne vpliva, ker večji odmik pomeni tudi večjo vračajočo silo.« -/
theorem stirikratna_masa (m k : ℝ) (hm : 0 < m) (hk : 0 < k) : T0v (4 * m) k = 2 * T0v m k ∧ √4 = 2 ∧
    (∀ A > 0, IsLeast {T | 0 < T ∧ ∀ t, A * cos (om k m * (t + T)) = A * cos (om k m * t)} (T0v m k)) ∧
      ∀ x y : ℝ, |x| < |y| → |-k * x| < |-k * y| := by
  refine ⟨?_, ?_, fun A hA => ?_, fun x y h => ?_⟩
  · have := T0v_krat m k 2 (by norm_num)
    norm_num at this; exact this
  · rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · exact perioda hm hk (zgled m k A hm hk) (by simpa using hA.ne') (by simp)
  · rw [abs_mul, abs_mul, abs_neg, abs_of_pos hk]; gcongr

example := (stirikratna_masa 1 2 (by norm_num) (by norm_num)).2.2.1 1 (by norm_num)
example := (stirikratna_masa 1 2 (by norm_num) (by norm_num)).2.2.2 1 2 (by norm_num)

/-! ## Razlaga 4: nihalo -/

/-- Do 10° se sin φ od φ razlikuje za manj kot 1 %.
pomozno -/
theorem majhen_kot (p : ℝ) (h : |p| ≤ st 10) : |sin p - p| ≤ 0.01 * |p| := by
  have key : ∀ q : ℝ, 0 < q → q ≤ st 10 → |sin q - q| ≤ 0.01 * q := fun q h0 h1 => by
    have p2 := pi_lt_d4
    have h2 : q ≤ 0.1746 := by unfold st at h1; linarith
    have a1 := sin_gt_sub_cube h0
    have a2 := sin_lt h0
    have a3 : q ^ 3 / 6 ≤ 0.01 * q := by nlinarith [mul_pos h0 h0]
    rw [abs_le]; constructor <;> linarith
  rcases lt_trichotomy p 0 with hp | rfl | hp
  · rw [abs_of_neg hp] at h ⊢
    have := key (-p) (by linarith) h
    rwa [sin_neg, show -sin p - -p = -(sin p - p) by ring, abs_neg] at this
  · simp
  · rw [abs_of_pos hp] at h ⊢; exact key p hp h

/-- Razlaga 4: φ = x/l (lok), sila vzdolž tira −m g sin φ. Pri |φ| ≤ 10° je sin φ na 1 % enak x/l; s sin φ = x/l je sila
−(m g/l)x, kot pri vzmeti s k = m g/l, in 2π√(m/k) = 2π√(l/g) brez mase.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#nihalo-kot-vzmet
besedilo: »Pri majhnih kotih (do približno $10°$) je $\sin\varphi \approx \frac{x}{l}$, kjer je $x$ odmik vzdolž loka. Vračajoča sila je tedaj $-\frac{mg}{l}x$: nihalo se obnaša kot vzmet s $k = \frac{mg}{l}$. Ko to vstaviš v formulo za vzmet, se masa okrajša:« -/
theorem nihalo_kot_vzmet (m g l x : ℝ) (hm : 0 < m) (hl : 0 < l) :
    (|x / l| ≤ st 10 → |sin (x / l) - x / l| ≤ 0.01 * |x / l|) ∧ -(m * g * (x / l)) = -(m * g / l) * x ∧
      T0v m (m * g / l) = T0n l g :=
  ⟨majhen_kot _, by field_simp, T0v_nihalo m l g hm⟩

example := (nihalo_kot_vzmet 1 10 1 0.1 (by norm_num) (by norm_num)).1 (by rw [st, abs_of_pos (by norm_num)]; linarith [pi_gt_three])

/-- Nihalo pri majhnih kotih: najmanjša perioda.
pomozno -/
theorem nihalo_perioda (m l g : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hl : 0 < l) (hg : 0 < g)
    (h : VzmetnoNihanje m (m * g / l) x v a) (hx : x 0 ≠ 0) (hv : v 0 = 0) :
    IsLeast {T | 0 < T ∧ ∀ t, x (t + T) = x t} (2 * π * √(l / g)) := by
  have := perioda hm (by positivity) h hx hv
  rwa [T0v_nihalo m l g hm] at this

/-- Razlaga 4: gibanje po Newtonovem zakonu m·a = −(m g/l)x ima najmanjšo periodo 2π√(l/g).
trditev: FIZ-TEK-SS/nihanje-in-valovanje#nihajni-cas-nihalo
besedilo: »$$t_0 = 2\pi\sqrt{\frac{l}{g}}$$« -/
theorem nihajni_cas_nihalo (m l g : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hl : 0 < l) (hg : 0 < g)
    (h : VzmetnoNihanje m (m * g / l) x v a) (hx : x 0 ≠ 0) (hv : v 0 = 0) :
    IsLeast {T | 0 < T ∧ ∀ t, x (t + T) = x t} (2 * π * √(l / g)) := nihalo_perioda m l g x v a hm hl hg h hx hv

example := nihajni_cas_nihalo 1 1 10 _ _ _ (by norm_num) (by norm_num) (by norm_num)
  (zgled 1 (1 * 10 / 1) 3 (by norm_num) (by norm_num)) (by simp) (by simp)

/-- Razlaga 4: četrtina dolžine da polovico nihajnega časa.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#cetrtina-dolzine
besedilo: »*Preizkus:* nihalo skrajšaš na četrtino dolžine. Nihajni čas se razpolovi.« -/
theorem cetrtina_dolzine (l g : ℝ) : T0n (l / 4) g = T0n l g / 2 := by
  have := T0n_krat l g (1 / 4) (by norm_num)
  rw [show (1 / 4 : ℝ) = (1 / 2) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)] at this
  rw [show l / 4 = (1 / 2) ^ 2 * l by ring, this]; ring

/-- Preglednica po razlagi 4, vrstica t₀ (vzmet s koeficientom k; nihalo kot vzmet s k = m g/l).
trditev: FIZ-TEK-SS/nihanje-in-valovanje#preglednica-cas
besedilo: »| $t_0$ | $2\pi\sqrt{m/k}$ | $2\pi\sqrt{l/g}$ |« -/
theorem preglednica_cas (m k l g : ℝ) (x v a y w b : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (hl : 0 < l) (hg : 0 < g)
    (h : VzmetnoNihanje m k x v a) (hx : x 0 ≠ 0) (hv : v 0 = 0)
    (h' : VzmetnoNihanje m (m * g / l) y w b) (hy : y 0 ≠ 0) (hw : w 0 = 0) :
    IsLeast {T | 0 < T ∧ ∀ t, x (t + T) = x t} (2 * π * √(m / k)) ∧
      IsLeast {T | 0 < T ∧ ∀ t, y (t + T) = y t} (2 * π * √(l / g)) :=
  ⟨perioda hm hk h hx hv, nihalo_perioda m l g y w b hm hl hg h' hy hw⟩

example := preglednica_cas 1 4 1 10 _ _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (zgled 1 4 3 (by norm_num) (by norm_num)) (by simp) (by simp)
  (zgled 1 (1 * 10 / 1) 3 (by norm_num) (by norm_num)) (by simp) (by simp)

/-- Preglednica po razlagi 4, vrstica o masi: pri vzmeti različni masi dasta različna nihajna časa, pri nihalu istega.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#preglednica-masa
besedilo: »| vpliv mase | da | ne |« -/
theorem preglednica_masa (m m' k l g : ℝ) (hm : 0 < m) (hm' : 0 < m') (hk : 0 < k) (h : m ≠ m') :
    T0v m k ≠ T0v m' k ∧ T0v m (m * g / l) = T0v m' (m' * g / l) :=
  ⟨fun e => h ((T0v_enak m m' k hm hm' hk).1 e), by rw [T0v_nihalo m l g hm, T0v_nihalo m' l g hm']⟩

example := preglednica_masa 1 2 3 1 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Razlaga 5 in 6: valovanje -/

/-- Val se v nihajnem času t₀ = 1/ν premakne za λ.
pomozno -/
theorem val (c lam nu t₀ : ℝ) (ht : nu * t₀ = 1) (h : c * t₀ = lam) : c = lam * nu := by
  rw [← h]; linear_combination (-c) * ht

/-- Razlaga 5: val se v času t₀ (ν t₀ = 1) premakne za λ, zato c = λν; oblika sin 2π(x/λ − νt) se v času s res premakne za c·s.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#hitrost-vala
besedilo: »$$c = \lambda \nu$$« -/
theorem hitrost_vala (c lam nu t₀ : ℝ) (hl : lam ≠ 0) (ht : nu * t₀ = 1) (h : c * t₀ = lam) :
    c = lam * nu ∧ ∀ x t s : ℝ, sin (2 * π * ((x + c * s) / lam - nu * (t + s))) = sin (2 * π * (x / lam - nu * t)) := by
  have e := val c lam nu t₀ ht h
  refine ⟨e, fun x t s => ?_⟩
  rw [e, show (x + lam * nu * s) / lam - nu * (t + s) = x / lam - nu * t by field_simp; ring]

example := hitrost_vala 6 3 2 0.5 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 5: valovi na juhi, 8 Hz in 3 cm.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#juha
besedilo: »*Preizkus:* valovi na juhi imajo $\nu = 8\,\mathrm{Hz}$ in $\lambda = 3\,\mathrm{cm}$. Potujejo s hitrostjo $24\,\mathrm{cm/s}$.« -/
theorem juha (c t₀ : ℝ) (ht : 8 * t₀ = 1) (h : c * t₀ = 3 * cm) : c = 24 * cm := by
  rw [val c _ 8 t₀ ht h]; ring

example := juha 0.24 (1 / 8) (by norm_num) (by norm_num [cm])

/-- Razlaga 6: vsota nasproti potujočih enakih valov; vozli so natanko na n·λ/2, hrbti natanko na (n + 1/2)·λ/2, sosednji so
torej λ/2 narazen; v hrbtu je amplituda največja.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#vozli-in-hrbti
besedilo: »Njuna vsota ne potuje: nekatere točke strune ves čas mirujejo, to so **vozli**; vmes so **hrbti**, kjer struna niha najbolj. Sosednja vozla sta razmaknjena za $\frac{\lambda}{2}$, prav tako sosednja hrbta.« -/
theorem vozli_in_hrbti (A lam nu : ℝ) (hA : A ≠ 0) (hl : lam ≠ 0) :
    (∀ x t, A * sin (2 * π * (x / lam - nu * t)) + A * sin (2 * π * (x / lam + nu * t)) = stoj A lam nu x t) ∧
      (∀ x, Vozel A lam nu x ↔ ∃ n : ℤ, x = n * (lam / 2)) ∧
      (∀ x, Hrbet A lam nu x ↔ ∃ n : ℤ, x = (n + 1 / 2) * (lam / 2)) ∧ ∀ x t, |stoj A lam nu x t| ≤ 2 * |A| :=
  ⟨stojece_je_vsota A lam nu, fun x => vozel_n A lam nu x hA hl, fun x => hrbet_n A lam nu x hA hl, stoj_le A lam nu⟩

example := vozli_in_hrbti 1 2 3 (by norm_num) (by norm_num)

/-- Razlaga 6: vozla v x = 0 in x = L natanko tedaj, ko je L = n λ/2, n = 1, 2, 3, …
trditev: FIZ-TEK-SS/nihanje-in-valovanje#polovice-na-struni
besedilo: »Struna, vpeta na obeh koncih, ima na koncih vozla. Zato mora na njeno dolžino $L$ iti celo število polovic valovne dolžine: $L = n\frac{\lambda}{2}$, kjer je $n = 1, 2, 3, \ldots$« -/
theorem polovice_na_struni (A lam nu L : ℝ) (hA : A ≠ 0) (hl : 0 < lam) (hL : 0 < L) :
    (Vozel A lam nu 0 ∧ Vozel A lam nu L) ↔ ∃ n : ℕ, 1 ≤ n ∧ L = n * (lam / 2) := vpeta A lam nu L hA hl hL

example := polovice_na_struni 1 2 3 4 (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem lam_n (n : ℕ) (lam L : ℝ) (hn : 1 ≤ n) : L = n * (lam / 2) ↔ lam = 2 * L / n := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  rw [eq_div_iff hn'.ne']
  constructor <;> intro h <;> linarith

/-- Iz L = n λ/2 in c = λν.
pomozno -/
theorem nu_n (n : ℕ) (c lam nu L : ℝ) (hn : 1 ≤ n) (hL : 0 < L) (h : L = n * (lam / 2)) (hc : c = lam * nu) :
    nu = n * c / (2 * L) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  rw [eq_div_iff (by positivity), hc, h]; ring

/-- Razlaga 6: valovna dolžina n-tega lastnega nihanja.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#valovna-dolzina-n
besedilo: »$$\lambda_n = \frac{2L}{n}$$« -/
theorem valovna_dolzina_n (n : ℕ) (lam L : ℝ) (hn : 1 ≤ n) : L = n * (lam / 2) ↔ lam = 2 * L / n := lam_n n lam L hn

example := valovna_dolzina_n 3 0.8 1.2 (by norm_num)

/-- Razlaga 6: frekvenca n-tega lastnega nihanja iz L = n λ/2 in c = λν.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#frekvenca-n
besedilo: »$$\nu_n = \frac{n c}{2L}$$« -/
theorem frekvenca_n (n : ℕ) (c lam nu L : ℝ) (hn : 1 ≤ n) (hL : 0 < L) (h : L = n * (lam / 2)) (hc : c = lam * nu) :
    nu = n * c / (2 * L) := nu_n n c lam nu L hn hL h hc

example := frekvenca_n 3 80 0.8 100 1.2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Lastna frekvenca strune. -/
noncomputable def lastna (n : ℕ) (c L : ℝ) : ℝ := n * c / (2 * L)

/-- pomozno -/
theorem lastna_krat (n : ℕ) (c L : ℝ) : lastna n c L = n * lastna 1 c L := by simp only [lastna]; push_cast; ring

/-- Razlaga 6: ν₁ = c/(2L), ν_n = n ν₁.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#osnovno-nihanje
besedilo: »Pri $n = 1$ je to **osnovno nihanje** (osnovni ton), višja so njegovi večkratniki.« -/
theorem osnovno_nihanje (n : ℕ) (c L : ℝ) : lastna 1 c L = c / (2 * L) ∧ lastna n c L = n * lastna 1 c L :=
  ⟨by simp [lastna], lastna_krat n c L⟩

/-- pomozno -/
theorem lastna_raste (n : ℕ) (c L L' : ℝ) (hn : 1 ≤ n) (hc : 0 < c) (hL : 0 < L') (h : L' < L) :
    lastna n c L < lastna n c L' := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  unfold lastna; gcongr

/-- Razlaga 6: harmonik n = 3 (L = 3·λ/2): na struni [0, L] so natanko štirje vozli, λ = (2/3)L, krajša struna da višjo frekvenco.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#harmonik-tri
besedilo: »vozli vedno štirje, valovna dolžina je vedno $\frac{2}{3}$ dolžine strune, frekvenca pa raste, ko struno krajšaš« -/
theorem harmonik_tri (A nu c lam L L' : ℝ) (hA : A ≠ 0) (hc : 0 < c) (hL : 0 < L') (h : L' < L)
    (hl : L = (3 : ℕ) * (lam / 2)) : {x | x ∈ Set.Icc 0 L ∧ Vozel A lam nu x}.ncard = 4 ∧ lam = 2 / 3 * L ∧
      lastna 3 c L < lastna 3 c L' := by
  have e := (lam_n 3 lam L (by norm_num)).1 hl
  refine ⟨?_, by rw [e]; push_cast; ring, lastna_raste 3 c L L' (by norm_num) hc hL h⟩
  rw [e]; exact (vozli_mn A nu L 3 hA (hL.trans h) (by norm_num)).2

example := harmonik_tri 1 1 1 0.8 1.2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 6: drugo lastno nihanje (λ = 2L/2) ima natanko vozle 0, L/2 in L.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#drugo-nihanje
besedilo: »*Preizkus:* pri drugem lastnem nihanju so trije vozli, eden je točno na sredini strune.« -/
theorem drugo_nihanje (A nu L : ℝ) (hA : A ≠ 0) (hL : 0 < L) :
    {x | x ∈ Set.Icc 0 L ∧ Vozel A (2 * L / (2 : ℕ)) nu x} = {0, L / 2, L} ∧
      {x | x ∈ Set.Icc 0 L ∧ Vozel A (2 * L / (2 : ℕ)) nu x}.ncard = 3 := by
  have h := vozli_mn A nu L 2 hA hL (by norm_num)
  refine ⟨?_, h.2⟩
  rw [h.1]
  ext x
  simp only [Finset.coe_range, Set.mem_image, Set.mem_Iio, Set.mem_insert_iff, Set.mem_singleton_iff]
  constructor
  · rintro ⟨k, hk, rfl⟩
    interval_cases k
    · left; norm_num
    · right; left; norm_num
    · right; right; push_cast; ring
  · rintro (rfl | rfl | rfl)
    · exact ⟨0, by norm_num, by norm_num⟩
    · exact ⟨1, by norm_num, by norm_num⟩
    · exact ⟨2, by norm_num, by push_cast; ring⟩

example := drugo_nihanje 1 1 1 (by norm_num) (by norm_num)

/-- Osnovno nihanje: λ je 2L ne glede na hitrost, večji c da višjo frekvenco.
pomozno -/
theorem napeta (c c' lam lam' nu nu' L : ℝ) (hL : 0 < L) (h : L = (1 : ℕ) * (lam / 2)) (h' : L = (1 : ℕ) * (lam' / 2))
    (hc : c = lam * nu) (hc' : c' = lam' * nu') (hcc : c < c') : lam = 2 * L ∧ lam' = 2 * L ∧ nu = c / (2 * L) ∧ nu < nu' := by
  have e := nu_n 1 c lam nu L (by norm_num) hL h hc
  have e' := nu_n 1 c' lam' nu' L (by norm_num) hL h' hc'
  push_cast at h h' e e'
  rw [one_mul] at e e'
  refine ⟨by linarith, by linarith, e, ?_⟩
  rw [e, e']; gcongr

/-- Premisli po razlagi 6: ista struna (L) v osnovnem nihanju pri hitrostih c < c′.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#napeta-struna
besedilo: »Valovna dolžina ostane $2L$, ker jo določata le vpeta konca. Ker je $c$ večji, je $\nu_1 = \frac{c}{2L}$ večja: ton je višji.« -/
theorem napeta_struna (c c' lam lam' nu nu' L : ℝ) (hL : 0 < L) (h : L = (1 : ℕ) * (lam / 2))
    (h' : L = (1 : ℕ) * (lam' / 2)) (hc : c = lam * nu) (hc' : c' = lam' * nu') (hcc : c < c') :
    lam = 2 * L ∧ lam' = 2 * L ∧ nu = c / (2 * L) ∧ nu < nu' := napeta c c' lam lam' nu nu' L hL h h' hc hc' hcc

example := napeta_struna 2 4 2 2 1 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Rešeni primeri -/

/-- pomozno -/
theorem bliznjica (m k g dx : ℝ) (hk : 0 < k) (hg : 0 < g) (h : k * dx = m * g) :
    m / k = dx / g ∧ T0v m k = 2 * π * √(dx / g) := by
  have e : m / k = dx / g := by rw [div_eq_div_iff hk.ne' hg.ne']; linarith
  exact ⟨e, by rw [T0v, e]⟩

/-- Primer 1, obrazca: iz ravnovesja k Δx = m g sledi k; utež nato niha z najmanjšo periodo 2π√(m/k).
trditev: FIZ-TEK-SS/nihanje-in-valovanje#primer1-obrazca
besedilo: »$k = \dfrac{mg}{\Delta x}$, $t_0 = 2\pi\sqrt{\dfrac{m}{k}}$« -/
theorem primer1_obrazca (m k g dx : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (hd : 0 < dx) (h : k * dx = m * g)
    (hN : VzmetnoNihanje m k x v a) (hx : x 0 ≠ 0) (hv : v 0 = 0) :
    k = m * g / dx ∧ IsLeast {T | 0 < T ∧ ∀ t, x (t + T) = x t} (2 * π * √(m / k)) :=
  ⟨by rw [eq_div_iff hd.ne', h], perioda hm hk hN hx hv⟩

example := primer1_obrazca 1 392.4 9.81 0.025 _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (zgled 1 392.4 3 (by norm_num) (by norm_num)) (by simp) (by simp)

/-- Primer 1, korak 1.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#primer1-koeficient
besedilo: »V ravnovesju vzmet drži težo, zato $k\,\Delta x = mg$: $k = \dfrac{1{,}0 \cdot 9{,}81}{0{,}025}\,\mathrm{N/m} = 392{,}4\,\mathrm{N/m}$.« -/
theorem primer1_koeficient (k : ℝ) : k * 0.025 = 1.0 * 9.81 ↔ k = 392.4 := by
  constructor <;> intro h <;> linarith

/-- pomozno -/
theorem cas_moke : 0.3166 < T0v 1.0 392.4 ∧ T0v 1.0 392.4 < 0.3174 :=
  ocena (1.0 / 392.4) 0.0504 0.0505 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 1, korak 2: zaokroženo na tisočinko.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#primer1-cas
besedilo: »$t_0 = 2\pi\sqrt{\dfrac{1{,}0}{392{,}4}}\,\mathrm{s} \approx 0{,}317\,\mathrm{s}$.« -/
theorem primer1_cas : |2 * π * √(1.0 / 392.4) - 0.317| < 0.0005 := by
  have h := cas_moke
  rw [T0v] at h; rw [abs_lt]; constructor <;> linarith [h.1, h.2]

/-- Primer 1, korak 3: bližnjica brez mase.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#primer1-bliznjica
besedilo: »Bližnjica za tekmovanje: ker je $\frac{m}{k} = \frac{\Delta x}{g}$, velja $t_0 = 2\pi\sqrt{\frac{\Delta x}{g}}$. Mase sploh ne potrebuješ, le raztezek v ravnovesju.« -/
theorem primer1_bliznjica (m k g dx : ℝ) (hk : 0 < k) (hg : 0 < g) (h : k * dx = m * g) :
    m / k = dx / g ∧ T0v m k = 2 * π * √(dx / g) := bliznjica m k g dx hk hg h

example := primer1_bliznjica 1 392.4 9.81 0.025 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 1, odgovor: nihajni čas in frekvenca 1/t₀ (zaokroženo na celo število nihajev na sekundo).
trditev: FIZ-TEK-SS/nihanje-in-valovanje#primer1-odgovor
besedilo: »Odgovor: vrečka niha z nihajnim časom približno $0{,}32\,\mathrm{s}$, to je okoli trije nihaji na sekundo.« -/
theorem primer1_odgovor (k : ℝ) (h : k * 0.025 = 1.0 * 9.81) :
    |T0v 1.0 k - 0.32| < 0.005 ∧ |1 / T0v 1.0 k - 3| < 0.5 := by
  rw [(primer1_koeficient k).1 h]
  obtain ⟨h1, h2⟩ := cas_moke
  have h0 : 0 < T0v 1.0 392.4 := by linarith
  refine ⟨by rw [abs_lt]; constructor <;> linarith, ?_⟩
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ h0, div_lt_iff₀ h0]
  constructor <;> linarith

example := primer1_odgovor 392.4 (by norm_num)

/-- Primer 2, obrazca: sosednja hrbta (stopljeni pegi) (n + 1/2)λ/2 in (n + 3/2)λ/2 sta narazen za d, val se v t₀ premakne za λ.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#primer2-obrazca
besedilo: »$\lambda = 2d$, $c = \lambda \nu$« -/
theorem primer2_obrazca (n : ℤ) (x₁ x₂ d lam c nu t₀ : ℝ) (h1 : x₁ = (n + 1 / 2) * (lam / 2))
    (h2 : x₂ = ((n + 1 : ℤ) + 1 / 2) * (lam / 2)) (hd : d = x₂ - x₁) (ht : nu * t₀ = 1) (h : c * t₀ = lam) :
    lam = 2 * d ∧ c = lam * nu := by
  refine ⟨?_, val c lam nu t₀ ht h⟩
  rw [hd, h2, h1]; push_cast; ring

example := primer2_obrazca 0 1 3 2 4 8 2 0.5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, korak 1.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#primer2-valovna
besedilo: »Pege so v hrbtih stoječega valovanja, sosednja hrbta pa sta narazen za $\frac{\lambda}{2}$. Torej $\lambda = 2 \cdot 0{,}061\,\mathrm{m} = 0{,}122\,\mathrm{m}$.« -/
theorem primer2_valovna (n : ℤ) (x₁ x₂ lam : ℝ) (h1 : x₁ = (n + 1 / 2) * (lam / 2))
    (h2 : x₂ = ((n + 1 : ℤ) + 1 / 2) * (lam / 2)) : x₂ - x₁ = lam / 2 ∧ (x₂ - x₁ = 0.061 → lam = 0.122) := by
  have e : x₂ - x₁ = lam / 2 := by rw [h2, h1]; push_cast; ring
  exact ⟨e, fun h => by rw [e] at h; linarith⟩

example := (primer2_valovna 0 0.0305 0.0915 0.122 (by norm_num) (by norm_num)).2 (by norm_num)

/-- Primer 2, korak 2.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#primer2-hitrost
besedilo: »$c = 0{,}122\,\mathrm{m} \cdot 2{,}45 \cdot 10^9\,\mathrm{Hz} \approx 2{,}99 \cdot 10^8\,\mathrm{m/s}$.« -/
theorem primer2_hitrost (c t₀ : ℝ) (ht : 2.45 * 10 ^ 9 * t₀ = 1) (h : c * t₀ = 0.122) :
    c = 0.122 * (2.45 * 10 ^ 9) ∧ |c - 2.99 * 10 ^ 8| < 0.005 * 10 ^ 8 := by
  have e := val c 0.122 _ t₀ ht h
  refine ⟨e, ?_⟩
  rw [e, abs_lt]; norm_num

example := primer2_hitrost (0.122 * (2.45 * 10 ^ 9)) (1 / (2.45 * 10 ^ 9)) (by norm_num) (by norm_num)

/-- Primer 2, odgovor: iz razmika peg d = λ/2 = 0,061 m in ν = 2,45·10⁹ Hz.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#primer2-odgovor
besedilo: »mikrovalovi potujejo s približno $3{,}0 \cdot 10^8\,\mathrm{m/s}$« -/
theorem primer2_odgovor (c lam t₀ : ℝ) (hd : lam / 2 = 0.061) (ht : 2.45 * 10 ^ 9 * t₀ = 1) (h : c * t₀ = lam) :
    |c - 3.0 * 10 ^ 8| < 0.05 * 10 ^ 8 := by
  rw [val c lam _ t₀ ht h, show lam = 0.122 by linarith, abs_lt]; norm_num

example := primer2_odgovor (0.122 * (2.45 * 10 ^ 9)) 0.122 (1 / (2.45 * 10 ^ 9)) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, obrazca.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#primer3-obrazca
besedilo: »$\nu_n = \dfrac{n c}{2L}$; za osnovno nihanje $c = 2L\nu_1$« -/
theorem primer3_obrazca (n : ℕ) (c lam nu nu₁ L : ℝ) (hn : 1 ≤ n) (hL : 0 < L) (h : L = n * (lam / 2)) (hc : c = lam * nu)
    (h1 : nu₁ = lastna 1 c L) : nu = n * c / (2 * L) ∧ c = 2 * L * nu₁ := by
  refine ⟨nu_n n c lam nu L hn hL h hc, ?_⟩
  rw [h1, lastna]; push_cast; field_simp

example := primer3_obrazca 3 80 0.8 100 (lastna 1 80 1.2) 1.2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl

/-- pomozno -/
theorem c_strune (c : ℝ) : lastna 1 c 0.65 = 110 ↔ c = 143 := by
  rw [lastna, div_eq_iff (by norm_num)]; push_cast
  constructor <;> intro h <;> linarith

/-- Primer 3, korak 1: ν₁ = 110 Hz pri L = 0,65 m.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#primer3-hitrost
besedilo: »$c = 2 \cdot 0{,}65 \cdot 110\,\mathrm{m/s} = 143\,\mathrm{m/s}$.« -/
theorem primer3_hitrost (c : ℝ) (h : lastna 1 c 0.65 = 110) : c = 2 * 0.65 * 110 ∧ c = 143 := by
  rw [(c_strune c).1 h]; norm_num

example := primer3_hitrost 143 ((c_strune 143).2 rfl)

/-- pomozno -/
theorem L_strune (c L' : ℝ) (hL : 0 < L') (h : lastna 1 c 0.65 = 110) (h' : lastna 1 c L' = 165) : L' = 143 / (2 * 165) := by
  rw [(c_strune c).1 h, lastna, div_eq_iff (by positivity)] at h'
  push_cast at h'; linarith

/-- pomozno -/
theorem L_zgled : lastna 1 143 0.65 = 110 ∧ lastna 1 143 (13 / 30) = 165 := by simp only [lastna]; norm_num

/-- Primer 3, korak 2: pri isti hitrosti c naj bo osnovna frekvenca 165 Hz; dolžina na milimeter.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#primer3-dolzina
besedilo: »Pri pritisnjeni struni niha le del $L'$: $L' = \dfrac{c}{2\nu'} = \dfrac{143}{2 \cdot 165}\,\mathrm{m} \approx 0{,}433\,\mathrm{m}$.« -/
theorem primer3_dolzina (c L' : ℝ) (hL : 0 < L') (h : lastna 1 c 0.65 = 110) (h' : lastna 1 c L' = 165) :
    L' = c / (2 * 165) ∧ L' = 143 / (2 * 165) ∧ |L' - 0.433| < 0.0005 := by
  have e := L_strune c L' hL h h'
  refine ⟨by rw [e, (c_strune c).1 h], e, ?_⟩
  rw [e, abs_lt]; norm_num

example := primer3_dolzina 143 (13 / 30) (by norm_num) L_zgled.1 L_zgled.2

/-- Primer 3, korak 3: mesto pritiska L − L′ je natanko tretjina dolžine, na milimeter 0,217 m.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#primer3-mesto
besedilo: »Pritisniti moraš $0{,}65\,\mathrm{m} - 0{,}433\,\mathrm{m} = 0{,}217\,\mathrm{m}$ od zgornjega konca strune, to je pri tretjini dolžine.« -/
theorem primer3_mesto (c L' : ℝ) (hL : 0 < L') (h : lastna 1 c 0.65 = 110) (h' : lastna 1 c L' = 165) :
    0.65 - L' = 0.65 / 3 ∧ |(0.65 - L') - 0.217| < 0.0005 ∧ (0.65 : ℝ) - 0.433 = 0.217 := by
  rw [L_strune c L' hL h h', abs_lt]; norm_num

example := primer3_mesto 143 (13 / 30) (by norm_num) L_zgled.1 L_zgled.2

/-- Primer 3, korak 4: ν₃ in število vozlov na struni (λ = 2L/3) s koncema vred.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#primer3-tretje
besedilo: »Tretje lastno nihanje: $\nu_3 = 3\nu_1 = 330\,\mathrm{Hz}$. Na struno gredo tri polovice valovne dolžine, zato ima $3 + 1 = 4$ vozle, vključno s koncema.« -/
theorem primer3_tretje (A nu c : ℝ) (hA : A ≠ 0) (h : lastna 1 c 0.65 = 110) :
    lastna 3 c 0.65 = 3 * lastna 1 c 0.65 ∧ lastna 3 c 0.65 = 330 ∧
      {x | x ∈ Set.Icc 0 0.65 ∧ Vozel A (2 * 0.65 / (3 : ℕ)) nu x}.ncard = 3 + 1 ∧
      Vozel A (2 * 0.65 / (3 : ℕ)) nu 0 ∧ Vozel A (2 * 0.65 / (3 : ℕ)) nu 0.65 := by
  have e := lastna_krat 3 c 0.65
  push_cast at e
  refine ⟨e, by rw [e, h]; norm_num, (vozli_mn A nu 0.65 3 hA (by norm_num) (by norm_num)).2, ?_⟩
  exact (vpeta A (2 * 0.65 / (3 : ℕ)) nu 0.65 hA (by norm_num) (by norm_num)).2 ⟨3, by norm_num, by norm_num⟩

example := primer3_tretje 1 1 143 (by norm_num) L_zgled.1

/-- Primer 3, odgovor.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#primer3-odgovor
besedilo: »struno pritisneš $21{,}7\,\mathrm{cm}$ od zgornjega konca; tretje lastno nihanje ima $330\,\mathrm{Hz}$ in $4$ vozle.« -/
theorem primer3_odgovor (A nu c L' : ℝ) (hA : A ≠ 0) (hL : 0 < L') (h : lastna 1 c 0.65 = 110) (h' : lastna 1 c L' = 165) :
    |(0.65 - L') - 21.7 * cm| < 0.05 * cm ∧ lastna 3 c 0.65 = 330 ∧
      {x | x ∈ Set.Icc 0 0.65 ∧ Vozel A (2 * 0.65 / (3 : ℕ)) nu x}.ncard = 4 := by
  have t := primer3_tretje A nu c hA h
  refine ⟨?_, t.2.1, t.2.2.1⟩
  rw [L_strune c L' hL h h', abs_lt, cm]; norm_num

example := primer3_odgovor 1 1 143 (13 / 30) (by norm_num) (by norm_num) L_zgled.1 L_zgled.2

/-- Primer 3, obrat: pri istem c je L·ν₁ stalen, torej L′/L = ν₁/ν′.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#primer3-obrat
besedilo: »Obrat, ki ga je vredno opaziti: frekvenca je obratno sorazmerna z dolžino, zato razmerje $\frac{165}{110} = \frac{3}{2}$ takoj pove $L' = \frac{2}{3}L$.« -/
theorem primer3_obrat (c L L' : ℝ) (hL : 0 < L) (hL' : 0 < L') (h : lastna 1 c L = 110) (h' : lastna 1 c L' = 165) :
    L * lastna 1 c L = L' * lastna 1 c L' ∧ (165 / 110 : ℝ) = 3 / 2 ∧ L' = 2 / 3 * L := by
  have e : ∀ l : ℝ, 0 < l → l * lastna 1 c l = c / 2 := fun l hl => by rw [lastna]; push_cast; field_simp
  have e1 := e L hL
  have e2 := e L' hL'
  refine ⟨by rw [e1, e2], by norm_num, ?_⟩
  rw [h] at e1; rw [h'] at e2; linarith

example := primer3_obrat 143 0.65 (13 / 30) (by norm_num) (by norm_num) L_zgled.1 L_zgled.2

/-- pomozno -/
theorem dolzina (l g t₀ : ℝ) (hg : 0 < g) (ht : 0 < t₀) : t₀ = T0n l g ↔ l = g * t₀ ^ 2 / (4 * π ^ 2) := by
  have hp := pi_pos
  rw [T0n]
  constructor
  · intro h
    have hs : 0 < √(l / g) := by
      by_contra hh
      have : √(l / g) = 0 := le_antisymm (not_lt.1 hh) (Real.sqrt_nonneg _)
      rw [this, mul_zero] at h; exact ht.ne' h
    have := Real.sq_sqrt (Real.sqrt_pos.1 hs).le
    rw [h, mul_pow, this]; field_simp; ring
  · intro h
    rw [h, show g * t₀ ^ 2 / (4 * π ^ 2) / g = (t₀ / (2 * π)) ^ 2 by field_simp; ring, Real.sqrt_sq (by positivity)]
    field_simp

/-- Za majhen delež e: √(1+e) − 1 je med e/2 − e²/8 in e/2.
pomozno -/
theorem polovica (e : ℝ) (h : 0 ≤ e) (h1 : e ≤ 1) : e / 2 - e ^ 2 / 8 ≤ √(1 + e) - 1 ∧ √(1 + e) - 1 ≤ e / 2 := by
  constructor
  · have : 1 + e / 2 - e ^ 2 / 8 ≤ √(1 + e) := Real.le_sqrt_of_sq_le (by nlinarith [pow_nonneg h 3, pow_nonneg h 4])
    linarith
  · have : √(1 + e) ≤ 1 + e / 2 := (Real.sqrt_le_left (by positivity)).2 (by nlinarith)
    linarith

/-- Primer 4, obrazec: l iz t₀ = 2π√(l/g); podaljšanje nihala za delež e podaljša t₀ za delež e/2 z napako največ e²/8.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#primer4-obrazec
besedilo: »$l = \dfrac{g t_0^2}{4\pi^2}$; pri majhni spremembi: relativna sprememba $t_0$ je polovica relativne spremembe $l$« -/
theorem primer4_obrazec (l g t₀ e : ℝ) (hg : 0 < g) (ht : 0 < t₀) (he : 0 ≤ e) (h1 : e ≤ 1) (h : t₀ = T0n l g) :
    l = g * t₀ ^ 2 / (4 * π ^ 2) ∧ |(T0n ((1 + e) * l) g - t₀) / t₀ - e / 2| ≤ e ^ 2 / 8 := by
  refine ⟨(dolzina l g t₀ hg ht).1 h, ?_⟩
  rw [T0n_krat l g (1 + e) (by linarith), ← h, show (√(1 + e) * t₀ - t₀) / t₀ = √(1 + e) - 1 by field_simp]
  have := polovica e he h1
  have h2 := sq_nonneg e
  rw [abs_le]; constructor <;> linarith [this.1, this.2]

example := primer4_obrazec 1 1 (T0n 1 1) 0.1 (by norm_num) (by have := pi_pos; unfold T0n; positivity) (by norm_num)
  (by norm_num) rfl

/-- Primer 4, korak 1: dolžina nihala z nihajnim časom 2,00 s, na milimeter.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#primer4-dolzina
besedilo: »Dolžina nihala: $l = \dfrac{9{,}81 \cdot 2{,}00^2}{4\pi^2}\,\mathrm{m} \approx 0{,}994\,\mathrm{m}$.« -/
theorem primer4_dolzina (l : ℝ) (h : 2.00 = T0n l 9.81) :
    l = 9.81 * 2.00 ^ 2 / (4 * π ^ 2) ∧ |l - 0.994| < 0.0005 := by
  have e := (dolzina l 9.81 2.00 (by norm_num) (by norm_num)).1 h
  refine ⟨e, ?_⟩
  have p1 := pi_gt_d4; have p2 := pi_lt_d4
  have q1 : 3.1415 ^ 2 < π ^ 2 := by gcongr
  have q2 : π ^ 2 < 3.1416 ^ 2 := by gcongr
  norm_num at q1 q2
  rw [e, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (by positivity), div_lt_iff₀ (by positivity)]
  constructor <;> linarith

example := primer4_dolzina _ ((dolzina _ 9.81 2.00 (by norm_num) (by norm_num)).2 rfl)

/-- Primer 4, korak 2: relativni podaljšek (na dve mesti), t₀ kot √l (faktor a dolžine da faktor √a časa), √1,001 ≈ 1,0005.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#primer4-podaljsek
besedilo: »Relativni podaljšek: $\dfrac{\Delta l}{l} = \dfrac{0{,}0010}{0{,}994} \approx 1{,}0 \cdot 10^{-3}$. Ker je $t_0$ sorazmeren s $\sqrt{l}$, se nihajni čas podaljša za polovico tega deleža (preveri: $\sqrt{1{,}001} \approx 1{,}0005$).« -/
theorem primer4_podaljsek (l g a : ℝ) (ha : 0 ≤ a) : |(0.0010 / 0.994 : ℝ) - 1.0 * 10 ^ (-3 : ℤ)| < 0.05 * 10 ^ (-3 : ℤ) ∧
    T0n (a * l) g = √a * T0n l g ∧ |√1.001 - 1.0005| < 0.000001 ∧
      |(√(1 + 0.0010 / 0.994) - 1) - 1 / 2 * (0.0010 / 0.994)| < 0.000001 := by
  refine ⟨by rw [abs_lt]; norm_num, T0n_krat l g a ha, ?_, ?_⟩
  · have h1 : 1.000499 < √1.001 := Real.lt_sqrt_of_sq_lt (by norm_num)
    have h2 : √1.001 < 1.000501 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
    rw [abs_lt]; constructor <;> linarith
  · have := polovica (0.0010 / 0.994) (by norm_num) (by norm_num)
    have h3 : (0.0010 / 0.994 : ℝ) ^ 2 / 8 < 0.000001 := by norm_num
    rw [abs_lt]; constructor <;> linarith [this.1, this.2]

example := primer4_podaljsek 1 1 4 (by norm_num)

/-- Primer 4, odgovor: ura v 86 400 s naredi 86 400/t₀′ nihajev in vsakega šteje za t₀, zaostane torej 86 400(1 − t₀/t₀′).
Približni račun in natančni zaostanek sta oba, zaokrožena na sekundo, 43 s, kar je pod tričetrt minute.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#primer4-odgovor
besedilo: »Relativno se $t_0$ podaljša za $\frac{1}{2} \cdot \frac{0{,}0010}{0{,}994} \approx 5{,}03 \cdot 10^{-4}$. Ura šteje nihaje, vsak traja malo dlje, zato v dnevu zaostane za približno $86\,400\,\mathrm{s} \cdot 5{,}03 \cdot 10^{-4} \approx 43\,\mathrm{s}$, torej skoraj tri četrt minute.« -/
theorem primer4_odgovor (T T' : ℝ) (h : T = T0n 0.994 9.81) (h' : T' = T0n (0.994 + 0.0010) 9.81) :
    |1 / 2 * (0.0010 / 0.994 : ℝ) - 5.03 * 10 ^ (-4 : ℤ)| < 0.005 * 10 ^ (-4 : ℤ) ∧
      |(T' - T) / T - 5.03 * 10 ^ (-4 : ℤ)| < 0.01 * 10 ^ (-4 : ℤ) ∧
      |(86400 * (5.03 * 10 ^ (-4 : ℤ)) : ℝ) - 43| < 0.5 ∧
      |86400 - 86400 / T' * T - 43| < 0.5 ∧ 86400 - 86400 / T' * T < 3 / 4 * 60 ∧ 43 < 86400 - 86400 / T' * T := by
  have hp := pi_pos
  have hT : 0 < T := by rw [h, T0n]; positivity
  have e : T' = √(1 + 0.0010 / 0.994) * T := by
    rw [h', h, ← T0n_krat _ _ _ (by norm_num)]; congr 1; norm_num
  have r1 : 1.000502 < √(1 + 0.0010 / 0.994) := Real.lt_sqrt_of_sq_lt (by norm_num)
  have r2 : √(1 + 0.0010 / 0.994) < 1.000503 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  generalize √(1 + 0.0010 / 0.994) = r at *
  have r0 : 0 < r := by linarith
  have e1 : 86400 / T' * T = 86400 / r := by rw [e]; field_simp
  have b1 : 86356.55 < 86400 / r := by rw [lt_div_iff₀ r0]; linarith
  have b2 : 86400 / r < 86356.7 := by rw [div_lt_iff₀ r0]; linarith
  rw [e1]
  refine ⟨by rw [abs_lt]; norm_num, ?_, by rw [abs_lt]; norm_num, ?_, by linarith, by linarith⟩
  · rw [show (T' - T) / T = r - 1 by rw [e]; field_simp, abs_lt]; norm_num; constructor <;> linarith
  · rw [abs_lt]; constructor <;> linarith

example := primer4_odgovor _ _ rfl rfl

/-! ## Pogoste napake -/

/-- Pogosta napaka 1: pri nihalu (k = m g/l) se masa okrajša, pri vzmeti je t₀ odvisen od mase.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#napaka-masa
besedilo: »masa se v $t_0 = 2\pi\sqrt{l/g}$ okrajša. Pri vzmeti je drugače: tam vračajočo silo določa $k$, ne teža, zato je $t_0$ odvisen od mase.« -/
theorem napaka_masa (m m' k l g : ℝ) (hm : 0 < m) (hm' : 0 < m') (hk : 0 < k) :
    T0v m (m * g / l) = 2 * π * √(l / g) ∧ T0v m' (m' * g / l) = 2 * π * √(l / g) ∧ (T0v m k = T0v m' k ↔ m = m') :=
  ⟨T0v_nihalo m l g hm, T0v_nihalo m' l g hm', T0v_enak m m' k hm hm' hk⟩

example := napaka_masa 1 2 3 4 5 (by norm_num) (by norm_num) (by norm_num)

/-- Pogosta napaka 2: štirikrat težja utež na vzmeti niha dvakrat, ne štirikrat počasneje.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#napaka-koren
besedilo: »Kdor misli, da štirikrat težja utež na vzmeti niha štirikrat počasneje, je pozabil koren« -/
theorem napaka_koren (m k : ℝ) (hm : 0 < m) (hk : 0 < k) : T0v (4 * m) k = 2 * T0v m k ∧ T0v (4 * m) k ≠ 4 * T0v m k := by
  have e := (stirikratna_masa m k hm hk).1
  have := T0v_poz m k hm hk
  exact ⟨e, fun h => by linarith⟩

example := napaka_koren 1 1 (by norm_num) (by norm_num)

/-- Pogosta napaka 3: sosednja vozla (n in n + 1) in sosednja hrbta so λ/2 narazen; zato λ = 2d in λ_n = 2L/n, ne L/n.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#napaka-vozla
besedilo: »sosednja vozla (ali sosednja hrbta) sta narazen za $\frac{\lambda}{2}$. Zato pri mikrovalovki razmik peg podvojiš, pri struni pa $\lambda_n = \frac{2L}{n}$ in ne $\frac{L}{n}$.« -/
theorem napaka_vozla (k : ℤ) (n : ℕ) (lam L d : ℝ) (hn : 1 ≤ n) (hL : 0 < L) (h : L = n * (lam / 2))
    (hd : d = ((k + 1 : ℤ) + 1 / 2) * (lam / 2) - (k + 1 / 2) * (lam / 2)) :
    ((k + 1 : ℤ) : ℝ) * (lam / 2) - k * (lam / 2) = lam / 2 ∧ d = lam / 2 ∧ lam = 2 * d ∧ lam = 2 * L / n ∧ lam ≠ L / n := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have e : d = lam / 2 := by rw [hd]; push_cast; ring
  have e2 := (lam_n n lam L hn).1 h
  refine ⟨by push_cast; ring, e, by linarith, e2, ?_⟩
  rw [e2, mul_div_assoc]
  have : 0 < L / n := by positivity
  intro h; linarith

example := napaka_vozla 0 3 0.8 1.2 0.4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Pogosta napaka 4: pri isti dolžini in istem n je λ pri obeh hitrostih enaka, frekvenci pa sta različni.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#napaka-napetost
besedilo: »Pri vpeti struni $\lambda$ določata le konca. Napetost spremeni hitrost $c$ in s tem frekvenco.« -/
theorem napaka_napetost (n : ℕ) (c c' lam lam' nu nu' L : ℝ) (hn : 1 ≤ n) (h : L = n * (lam / 2))
    (h' : L = n * (lam' / 2)) (hc : c = lam * nu) (hc' : c' = lam' * nu') (hcc : c ≠ c') :
    lam = 2 * L / n ∧ lam' = lam ∧ nu ≠ nu' := by
  have e := (lam_n n lam L hn).1 h
  have e' := (lam_n n lam' L hn).1 h'
  have e2 : lam' = lam := by rw [e, e']
  exact ⟨e, e2, fun hh => hcc (by rw [hc, hc', e2, hh])⟩

example := napaka_napetost 1 2 4 2 2 1 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Pogosta napaka 5: za poljubni amplitudi A, B > 0 je nihajni čas (najmanjša perioda) isti; nihalo pri majhnih kotih je primer
s k = m g/l.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#napaka-amplituda
besedilo: »Pri harmoničnem nihanju je $t_0$ neodvisen od amplitude; pri nihalu to velja za majhne kote.« -/
theorem napaka_amplituda (m k A l g : ℝ) (hm : 0 < m) (hk : 0 < k) (hA : 0 < A) (hl : 0 < l) (hg : 0 < g) :
    IsLeast {T | 0 < T ∧ ∀ t, A * cos (om k m * (t + T)) = A * cos (om k m * t)} (T0v m k) ∧
      IsLeast {T | 0 < T ∧ ∀ t, A * cos (om (m * g / l) m * (t + T)) = A * cos (om (m * g / l) m * t)} (T0n l g) := by
  have hk' : 0 < m * g / l := by positivity
  refine ⟨perioda hm hk (zgled m k A hm hk) (by simpa using hA.ne') (by simp), ?_⟩
  rw [← T0v_nihalo m l g hm]
  exact perioda hm hk' (zgled m _ A hm hk') (by simpa using hA.ne') (by simp)

example := napaka_amplituda 1 2 3 4 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Povzetek -/

/-- Povzetek 1: en nihaj traja t₀ (ν t₀ = 1), v tem času kroglica opiše kot ω t₀ = 2π.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#povzetek-frekvenca
besedilo: »Frekvenca $\nu = \frac{1}{t_0}$, krožna frekvenca $\omega = \frac{2\pi}{t_0}$.« -/
theorem povzetek_frekvenca (nu w t₀ : ℝ) (ht : 0 < t₀) (h1 : nu * t₀ = 1) (h2 : w * t₀ = 2 * π) :
    nu = 1 / t₀ ∧ w = 2 * π / t₀ := ⟨by rw [eq_div_iff ht.ne', h1], by rw [eq_div_iff ht.ne', h2]⟩

example := povzetek_frekvenca 0.5 π 2 (by norm_num) (by norm_num) (by ring)

/-- Povzetek 2: nihanje m·a = −kx, spuščeno iz x(0) = A, je projekcija kroženja z ω = √(k/m); največja hitrost je ωA, največji
pospešek ω²A (dosežena).
trditev: FIZ-TEK-SS/nihanje-in-valovanje#povzetek-harmonicno
besedilo: »Harmonično nihanje: vračajoča sila $F = -kx$. Je projekcija enakomernega kroženja: $v_0 = \omega A$, $a_0 = \omega^2 A$.« -/
theorem povzetek_harmonicno (m k A : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (hA : 0 < A)
    (h : VzmetnoNihanje m k x v a) (hx : x 0 = A) (hv : v 0 = 0) : (∀ t, x t = (krog A (om k m) t).1) ∧
      IsGreatest (Set.range fun t => |v t|) (om k m * A) ∧ IsGreatest (Set.range fun t => |a t|) (om k m ^ 2 * A) := by
  have hw := om_poz hk hm
  have e1 : ∀ t, x t = A * cos (om k m * t) := fun t => by rw [(resitev hm hk h t).1, hv, hx]; ring
  have e2 : ∀ t, v t = -(om k m * A) * sin (om k m * t) := fun t => by rw [(resitev hm hk h t).2, hv, hx]; ring
  have e3 : ∀ t, a t = -om k m ^ 2 * (A * cos (om k m * t)) := fun t => by rw [pospesek hm hk h t, e1]
  refine ⟨e1, ⟨⟨π / 2 / om k m, ?_⟩, ?_⟩, ⟨⟨0, ?_⟩, ?_⟩⟩
  · simp only [e2]; rw [mul_div_cancel₀ _ hw.ne', sin_pi_div_two, mul_one, abs_neg, abs_of_pos (by positivity)]
  · rintro _ ⟨t, rfl⟩; simp only [e2]; exact (senca_skrajno A _ t hA hw).2.1
  · simp only [e3]; rw [mul_zero, cos_zero, mul_one, neg_mul, abs_neg, abs_of_pos (by positivity)]
  · rintro _ ⟨t, rfl⟩; simp only [e3]; exact (senca_skrajno A _ t hA hw).2.2.2.1

example := povzetek_harmonicno 1 4 3 _ _ _ (by norm_num) (by norm_num) (by norm_num)
  (zgled 1 4 3 (by norm_num) (by norm_num)) (by simp) (by simp)

/-- Povzetek 3: utež na vzmeti; pri navpični vzmeti z raztezkom Δx v ravnovesju (k Δx = m g) tudi 2π√(Δx/g).
trditev: FIZ-TEK-SS/nihanje-in-valovanje#povzetek-vzmet
besedilo: »Utež na vzmeti: $t_0 = 2\pi\sqrt{m/k}$; za navpično vzmet tudi $t_0 = 2\pi\sqrt{\Delta x/g}$.« -/
theorem povzetek_vzmet (m k g dx : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (hg : 0 < g)
    (hN : VzmetnoNihanje m k x v a) (hx : x 0 ≠ 0) (hv : v 0 = 0) (h : k * dx = m * g) :
    IsLeast {T | 0 < T ∧ ∀ t, x (t + T) = x t} (2 * π * √(m / k)) ∧ 2 * π * √(m / k) = 2 * π * √(dx / g) :=
  ⟨perioda hm hk hN hx hv, (bliznjica m k g dx hk hg h).2⟩

example := povzetek_vzmet 1 392.4 9.81 0.025 _ _ _ (by norm_num) (by norm_num) (by norm_num)
  (zgled 1 392.4 3 (by norm_num) (by norm_num)) (by simp) (by simp) (by norm_num)

/-- Povzetek 4: nihajni čas nihala je 2π√(l/g) za vsako maso in vsako (majhno) amplitudo x(0) ≠ 0.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#povzetek-nihalo
besedilo: »Matematično nihalo pri majhnih kotih: $t_0 = 2\pi\sqrt{l/g}$, neodvisno od mase in amplitude.« -/
theorem povzetek_nihalo (l g : ℝ) (hl : 0 < l) (hg : 0 < g) : ∀ (m : ℝ) (x v a : ℝ → ℝ), 0 < m →
    VzmetnoNihanje m (m * g / l) x v a → x 0 ≠ 0 → v 0 = 0 →
      IsLeast {T | 0 < T ∧ ∀ t, x (t + T) = x t} (2 * π * √(l / g)) :=
  fun m x v a hm h hx hv => nihalo_perioda m l g x v a hm hl hg h hx hv

example := povzetek_nihalo 1 10 (by norm_num) (by norm_num) 1 _ _ _ (by norm_num)
  (zgled 1 (1 * 10 / 1) 3 (by norm_num) (by norm_num)) (by simp) (by simp)

/-- Povzetek 5: v t₀ se val premakne za λ.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#povzetek-valovanje
besedilo: »Valovanje: $c = \lambda\nu$.« -/
theorem povzetek_valovanje (c lam nu t₀ : ℝ) (ht : nu * t₀ = 1) (h : c * t₀ = lam) : c = lam * nu := val c lam nu t₀ ht h

example := povzetek_valovanje 6 3 2 0.5 (by norm_num) (by norm_num)

/-- Povzetek 6: vozli so na k·λ/2 (razmik λ/2); struna z vozloma v 0 in L ima za neki n ≥ 1 λ = 2L/n in ν = nc/(2L).
trditev: FIZ-TEK-SS/nihanje-in-valovanje#povzetek-stojece
besedilo: »Stoječe valovanje: vozli in hrbti, sosednja vozla narazen za $\frac{\lambda}{2}$. Struna, vpeta na obeh koncih: $\lambda_n = \frac{2L}{n}$, $\nu_n = \frac{nc}{2L}$.« -/
theorem povzetek_stojece (A lam nu c L : ℝ) (hA : A ≠ 0) (hl : 0 < lam) (hL : 0 < L) (hc : c = lam * nu)
    (h : Vozel A lam nu 0 ∧ Vozel A lam nu L) : (∀ x, Vozel A lam nu x ↔ ∃ k : ℤ, x = k * (lam / 2)) ∧
      ∃ n : ℕ, 1 ≤ n ∧ lam = 2 * L / n ∧ nu = n * c / (2 * L) := by
  obtain ⟨n, hn, e⟩ := (vpeta A lam nu L hA hl hL).1 h
  exact ⟨fun x => vozel_n A lam nu x hA hl.ne', n, hn, (lam_n n lam L hn).1 e, nu_n n c lam nu L hn hL e hc⟩

example := povzetek_stojece 1 0.8 100 80 1.2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  ((vpeta 1 0.8 100 1.2 (by norm_num) (by norm_num) (by norm_num)).2 ⟨3, by norm_num, by norm_num⟩)

/-! ## Drugače: Na sliki -/

/-- Na sliki 1: kadar je kroglica skrajno levo ali desno (|x| = A), je hitrost sence 0, velikost pospeška pa največja, ω²A.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#slika-skrajna
besedilo: »Kadar je kroglica na skrajni levi ali desni, senca miruje (obrat), pospešek sence pa je največji, $\omega^2 A$.« -/
theorem slika_skrajna (A w t : ℝ) (hA : 0 < A) (hw : 0 < w) (h : |(krog A w t).1| = A) :
    -(w * A) * sin (w * t) = 0 ∧ |-w ^ 2 * (krog A w t).1| = w ^ 2 * A ∧ ∀ s, |-w ^ 2 * (krog A w s).1| ≤ w ^ 2 * A := by
  refine ⟨?_, (senca_skrajno A w t hA hw).2.2.2.2.2 h, fun s => (senca_skrajno A w s hA hw).2.2.2.1⟩
  have h1 : |cos (w * t)| = 1 := by
    simp only [krog] at h
    rwa [abs_mul, abs_of_pos hA, mul_eq_left₀ hA.ne'] at h
  have h2 : sin (w * t) ^ 2 = 0 := by
    have := sin_sq_add_cos_sq (w * t)
    rw [← sq_abs (cos _), h1] at this; linarith
  rw [sq_eq_zero_iff.1 h2, mul_zero]

example := slika_skrajna 1 2 0 (by norm_num) (by norm_num) (by simp [krog])

/-- Na sliki 2: kroglica na vrhu (lega (0, A)): senca je v ravnovesni legi, ima največjo hitrost ωA in pospešek 0.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#slika-vrh
besedilo: »Kadar je kroglica na vrhu, gre senca skozi ravnovesno lego z največjo hitrostjo $\omega A$, pospeška pa nima.« -/
theorem slika_vrh (A w t : ℝ) (hA : 0 < A) (hw : 0 < w) (h : krog A w t = (0, A)) :
    (krog A w t).1 = 0 ∧ |-(w * A) * sin (w * t)| = w * A ∧ (∀ s, |-(w * A) * sin (w * s)| ≤ w * A) ∧
      -w ^ 2 * (krog A w t).1 = 0 := by
  have h1 : (krog A w t).1 = 0 := by rw [h]
  exact ⟨h1, (senca_skrajno A w t hA hw).2.2.1.2 h1, fun s => (senca_skrajno A w s hA hw).2.1, by rw [h1, mul_zero]⟩

example := slika_vrh 1 1 (π / 2) (by norm_num) (by norm_num) (by simp [krog])

/-- Na sliki 3: obhodni čas kroglice in nihajni čas sence sta ista najmanjša perioda.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#slika-obrat
besedilo: »En obrat kroglice je en nihaj sence. Zato je nihajni čas obeh enak.« -/
theorem slika_obrat (A w : ℝ) (hA : 0 < A) (hw : 0 < w) :
    IsLeast {T | 0 < T ∧ ∀ t, krog A w (t + T) = krog A w t} (2 * π / w) ∧
      IsLeast {T | 0 < T ∧ ∀ t, (krog A w (t + T)).1 = (krog A w t).1} (2 * π / w) := by
  refine ⟨krog_perioda A w hA hw, ?_⟩
  have e : om (w ^ 2) 1 = w := by rw [om, div_one, Real.sqrt_sq hw.le]
  have := perioda one_pos (by positivity : 0 < w ^ 2) (zgled 1 (w ^ 2) A one_pos (by positivity)) (by simpa using hA.ne') (by simp)
  rw [T0v_om, e] at this
  exact this

example := slika_obrat 1 2 (by norm_num) (by norm_num)

/-! ## Drugače: Bolj natančno -/

/-- Hitrost na struni: 2. Newtonov zakon za košček strune je μ ∂²y/∂t² = F ∂²y/∂x². Potujoča oblika y = f(x − ct), ki ni povsod
ravna, ga izpolni le s c = √(F/μ); 4F da 2c in dvakratno osnovno frekvenco.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#hitrost-na-struni
besedilo: »**Hitrost valovanja na struni** je $c = \sqrt{F/\mu}$, kjer je $F$ sila, ki struno napenja, $\mu$ pa masa na enoto dolžine. Štirikrat večja sila podvoji $c$ in s tem frekvenco tona.« -/
theorem hitrost_na_struni (F mu c L : ℝ) (f f1 f2 : ℝ → ℝ) (hc : 0 < c) (hmu : 0 < mu)
    (h1 : ∀ s, HasDerivAt f (f1 s) s) (h2 : ∀ s, HasDerivAt f1 (f2 s) s) (s₀ : ℝ) (hs : f2 s₀ ≠ 0)
    (N : ∀ x t, mu * deriv (deriv fun t => f (x - c * t)) t = F * deriv (deriv fun x => f (x - c * t)) x) :
    c = √(F / mu) ∧ √(4 * F / mu) = 2 * c ∧ lastna 1 (√(4 * F / mu)) L = 2 * lastna 1 c L := by
  have k1 : ∀ x t : ℝ, HasDerivAt (fun t => x - c * t) (-c) t := fun x t =>
    (((hasDerivAt_id' t).const_mul c).const_sub x).congr_deriv (by ring)
  have k2 : ∀ x t : ℝ, HasDerivAt (fun x => x - c * t) 1 x := fun x t => (hasDerivAt_id' x).sub_const _
  have a1 : ∀ x t, deriv (deriv fun t => f (x - c * t)) t = c ^ 2 * f2 (x - c * t) := fun x t => by
    rw [show (deriv fun t => f (x - c * t)) = fun t => f1 (x - c * t) * -c from
      funext fun t => ((h1 _).comp t (k1 x t)).deriv]
    exact ((((h2 _).comp t (k1 x t)).mul_const (-c)).congr_deriv (by ring)).deriv
  have a2 : ∀ x t, deriv (deriv fun x => f (x - c * t)) x = f2 (x - c * t) := fun x t => by
    rw [show (deriv fun x => f (x - c * t)) = fun x => f1 (x - c * t) * 1 from
      funext fun x => ((h1 _).comp x (k2 x t)).deriv]
    exact ((((h2 _).comp x (k2 x t)).mul_const 1).congr_deriv (by ring)).deriv
  have n := N s₀ 0
  rw [a1, a2, mul_zero, sub_zero] at n
  have e : F / mu = c ^ 2 := by
    rw [div_eq_iff hmu.ne']; exact mul_right_cancel₀ hs (by linarith)
  have e4 : √(4 * F / mu) = 2 * c := by
    rw [mul_div_assoc, e, show 4 * c ^ 2 = (2 * c) ^ 2 by ring, Real.sqrt_sq (by positivity)]
  refine ⟨by rw [e, Real.sqrt_sq hc.le], e4, ?_⟩
  rw [e4, lastna, lastna]; ring

/-- Oblika exp(x − t) izpolni valovno enačbo s F = μ = c = 1.
pomozno -/
theorem val_exp (x t : ℝ) : 1 * deriv (deriv fun t => exp (x - 1 * t)) t = 1 * deriv (deriv fun x => exp (x - 1 * t)) x := by
  have k1 : ∀ t : ℝ, HasDerivAt (fun t => exp (x - 1 * t)) (-exp (x - 1 * t)) t := fun t =>
    ((((hasDerivAt_id' t).const_mul 1).const_sub x).exp).congr_deriv (by ring)
  have k2 : ∀ x : ℝ, HasDerivAt (fun x => exp (x - 1 * t)) (exp (x - 1 * t)) x := fun x =>
    (((hasDerivAt_id' x).sub_const (1 * t)).exp).congr_deriv (by ring)
  rw [show (deriv fun t => exp (x - 1 * t)) = fun t => -exp (x - 1 * t) from funext fun t => (k1 t).deriv,
    show (deriv fun x => exp (x - 1 * t)) = fun x => exp (x - 1 * t) from funext fun x => (k2 x).deriv,
    (k2 x).deriv, (k1 t).fun_neg.deriv]; ring

example := hitrost_na_struni 1 1 1 1 exp exp exp one_pos one_pos Real.hasDerivAt_exp Real.hasDerivAt_exp 0 (exp_ne_zero 0) val_exp

/-- Fizično nihalo pri majhnih kotih: J·α = −m g d·φ (navor teže); najmanjša perioda 2π√(J/(mgd)); J = ml², d = l da 2π√(l/g).
trditev: FIZ-TEK-SS/nihanje-in-valovanje#fizicno-nihalo
besedilo: »Togo telo, ki niha okoli osi na razdalji $d$ od težišča, ima nihajni čas $t_0 = 2\pi\sqrt{J/(mgd)}$, kjer je $J$ vztrajnostni moment glede na os. Za točkasto utež je $J = ml^2$, $d = l$, in dobiš znano formulo« -/
theorem fizicno_nihalo (J m g d l : ℝ) (p w a : ℝ → ℝ) (hJ : 0 < J) (hm : 0 < m) (hg : 0 < g) (hd : 0 < d) (hl : 0 < l)
    (h : VzmetnoNihanje J (m * g * d) p w a) (hp : p 0 ≠ 0) (hw : w 0 = 0) :
    IsLeast {T | 0 < T ∧ ∀ t, p (t + T) = p t} (2 * π * √(J / (m * g * d))) ∧
      2 * π * √(m * l ^ 2 / (m * g * l)) = 2 * π * √(l / g) :=
  ⟨perioda hJ (by positivity) h hp hw, by congr 2; field_simp⟩

example := fizicno_nihalo 1 1 10 1 1 _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (zgled 1 (1 * 10 * 1) 3 (by norm_num) (by norm_num)) (by simp) (by simp)

/-- Dve vzmeti: vzporedno isti raztezek x in vsota sil; zaporedno ista sila F in vsota raztezkov.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#dve-vzmeti
besedilo: »**Dve vzmeti.** Vzporedno vezani vzmeti delujeta kot $k_1 + k_2$; zaporedno vezani kot $\frac{k_1 k_2}{k_1 + k_2}$, ker se raztezka seštejeta, sila pa je v obeh enaka.« -/
theorem dve_vzmeti (k₁ k₂ x F x₁ x₂ : ℝ) (h1 : 0 < k₁) (h2 : 0 < k₂) (hs : x₁ + x₂ = x) (e1 : F = k₁ * x₁)
    (e2 : F = k₂ * x₂) : k₁ * x + k₂ * x = (k₁ + k₂) * x ∧ F = k₁ * k₂ / (k₁ + k₂) * x := by
  refine ⟨by ring, ?_⟩
  rw [div_mul_eq_mul_div, eq_div_iff (by positivity), ← hs]
  linear_combination k₂ * e1 + k₁ * e2

example := dve_vzmeti 1 2 3 2 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Epruveta: vozel na dnu (x = 0), hrbet ob odprtini (x = L) natanko tedaj, ko je L = (2n − 1)λ/4, n = 1, 2, …; pri istem n
in c krajši steber da višjo frekvenco.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#epruveta
besedilo: »na dnu je vozel, ob odprtini hrbet. Na dolžino gre lih večkratnik četrtine vala, $L = (2n - 1)\frac{\lambda}{4}$. Bolj ko je epruveta polna, krajši je zračni steber in višji ton« -/
theorem epruveta (A lam nu L : ℝ) (hA : A ≠ 0) (hl : 0 < lam) (hL : 0 < L) :
    ((Vozel A lam nu 0 ∧ Hrbet A lam nu L) ↔ ∃ n : ℕ, 1 ≤ n ∧ L = (2 * n - 1) * (lam / 4)) ∧
      ∀ (n : ℕ) (c lam' nu₁ nu₂ L' : ℝ), 1 ≤ n → 0 < c → 0 < L' → L' < L → L = (2 * n - 1) * (lam / 4) →
        L' = (2 * n - 1) * (lam' / 4) → c = lam * nu₁ → c = lam' * nu₂ → nu₁ < nu₂ := by
  constructor
  · rw [vozel_n _ _ _ _ hA hl.ne', hrbet_n _ _ _ _ hA hl.ne']
    constructor
    · rintro ⟨-, k, hk⟩
      have h0 : (-1 : ℝ) < k := by
        by_contra hh
        have : (k + 1 / 2 : ℝ) * (lam / 2) < 0 := mul_neg_of_neg_of_pos (by linarith) (by positivity)
        linarith
      have h1 : -1 < k := by exact_mod_cast h0
      refine ⟨(k + 1).toNat, by omega, ?_⟩
      have h2 : (((k + 1).toNat : ℕ) : ℝ) = k + 1 := by exact_mod_cast Int.toNat_of_nonneg (by omega : 0 ≤ k + 1)
      rw [h2, hk]; ring
    · rintro ⟨n, -, hn⟩
      exact ⟨⟨0, by simp⟩, ⟨(n : ℤ) - 1, by push_cast; rw [hn]; ring⟩⟩
  · intro n c lam' nu₁ nu₂ L' hn hc hL' hLL e e' c1 c2
    have hn' : (1 : ℝ) ≤ n := by exact_mod_cast hn
    have hl' : 0 < lam' := by
      by_contra hh
      have : (2 * (n : ℝ) - 1) * (lam' / 4) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by linarith) (by linarith)
      linarith
    have h3 : lam' < lam := by
      by_contra hh
      have : (2 * (n : ℝ) - 1) * (lam / 4) ≤ (2 * n - 1) * (lam' / 4) :=
        mul_le_mul_of_nonneg_left (by linarith) (by linarith)
      linarith
    have n1 : nu₁ = c / lam := by rw [eq_div_iff hl.ne']; linarith
    have n2 : nu₂ = c / lam' := by rw [eq_div_iff hl'.ne']; linarith
    rw [n1, n2]; gcongr

example := (epruveta 1 4 1 1 (by norm_num) (by norm_num) (by norm_num)).2 1 4 2 1 2 0.5 (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Energija: vsota kinetične in prožnostne energije se ohranja. V skrajni legi (x = A, v = 0) je vsa prožnostna, v ravnovesni
(x = 0) vsa kinetična, zato kA²/2 = mv₀²/2 in v₀ = ωA.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#energija-nihanja
besedilo: »**Energija.** Pri nihanju na vzmeti se prožnostna energija $\frac{1}{2}kx^2$ pretaka v kinetično. V skrajni legi je vsa prožnostna, $\frac{1}{2}kA^2 = \frac{1}{2}mv_0^2$, kar spet da $v_0 = \omega A$.« -/
theorem energija_nihanja (m k A v₀ t s : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hk : 0 < k) (hA : 0 < A) (hv₀ : 0 ≤ v₀)
    (h : VzmetnoNihanje m k x v a) (hx : x t = A) (hv : v t = 0) (hs : x s = 0) (hvs : |v s| = v₀) :
    (∀ r, 1 / 2 * m * v r ^ 2 + 1 / 2 * k * x r ^ 2 = 1 / 2 * k * A ^ 2) ∧ 1 / 2 * k * A ^ 2 = 1 / 2 * m * v₀ ^ 2 ∧
      v₀ = om k m * A := by
  have e : ∀ r, 1 / 2 * m * v r ^ 2 + 1 / 2 * k * x r ^ 2 = 1 / 2 * k * A ^ 2 := fun r => by
    rw [energija h r t, hx, hv]; ring
  have e2 : 1 / 2 * k * A ^ 2 = 1 / 2 * m * v₀ ^ 2 := by rw [← e s, hs, ← hvs, sq_abs]; ring
  refine ⟨e, e2, ?_⟩
  have hw := om_poz hk hm
  rw [← sq_eq_sq₀ hv₀ (by positivity), mul_pow, om_sq hk hm]; field_simp; linarith

example := energija_nihanja 1 4 3 (om 4 1 * 3) 0 (π / 2 / om 4 1) _ _ _ (by norm_num) (by norm_num) (by norm_num)
  (by have := om_poz (k := 4) (m := 1) (by norm_num) (by norm_num); positivity)
  (zgled 1 4 3 (by norm_num) (by norm_num)) (by simp) (by simp)
  (by rw [mul_div_cancel₀ _ (om_poz (by norm_num) (by norm_num)).ne', cos_pi_div_two, mul_zero])
  (by
    have := om_poz (k := 4) (m := 1) (by norm_num) (by norm_num)
    rw [mul_div_cancel₀ _ this.ne', sin_pi_div_two, mul_one, abs_neg, abs_of_pos (by positivity)])

/-! ## Preveri se -/

/-- Vprašanje o risbi: λ_n = L natanko pri n = 2.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#kviz-dolzina-strune
besedilo: »Valovna dolžina je enaka dolžini strune le pri drugem lastnem nihanju.« -/
theorem kviz_dolzina_strune (n : ℕ) (lam L : ℝ) (hn : 1 ≤ n) (hL : 0 < L) (h : L = n * (lam / 2)) : lam = L ↔ n = 2 := by
  constructor
  · intro e
    rw [e] at h
    have : (n : ℝ) = 2 := mul_right_cancel₀ hL.ne' (by linarith)
    exact_mod_cast this
  · rintro rfl; push_cast at h; linarith

example := kviz_dolzina_strune 2 1 1 (by norm_num) (by norm_num) (by norm_num)

/-- Vprašanje o risbi: struna 0,9 m s štirimi hrbti (n = 4): sosednja vozla k in k + 1 sta 0,225 m narazen, polovica λ.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#kviz-razdalja
besedilo: »To je razdalja med sosednjima vozloma, torej polovica valovne dolžine.« -/
theorem kviz_razdalja (k : ℤ) (lam : ℝ) (h : 0.9 = (4 : ℕ) * (lam / 2)) :
    ((k + 1 : ℤ) : ℝ) * (lam / 2) - k * (lam / 2) = 0.225 ∧ 0.225 = lam / 2 := by
  push_cast at h ⊢; constructor <;> linarith

example := kviz_razdalja 0 0.45 (by norm_num)

/-- Na struni 0,9 m naštejemo štiri hrbte: n-to lastno nihanje jih ima n, zato je n = 4.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#kviz-osnovno
besedilo: »To je $2L$, valovna dolžina osnovnega nihanja. Na risbi so štirje hrbti, torej $n = 4$.« -/
theorem kviz_osnovno (A nu : ℝ) (n : ℕ) (hA : A ≠ 0) (hn : 1 ≤ n)
    (h : {x | x ∈ Set.Icc 0 0.9 ∧ Hrbet A (2 * 0.9 / n) nu x}.ncard = 4) :
    (2 * 0.9 / (1 : ℕ) : ℝ) = 1.8 ∧ n = 4 := by
  rw [hrbti_mn A nu 0.9 n hA (by norm_num) hn] at h
  exact ⟨by norm_num, h⟩

example := kviz_osnovno 1 1 4 (by norm_num) (by norm_num) (hrbti_mn 1 1 0.9 4 (by norm_num) (by norm_num) (by norm_num))

/-- Vprašanje o risbi, odgovor: na struni so štirje hrbti, zato je n = 4, to da λ = 0,45 m, dva razmika λ/2 = 0,225 m med vozli.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#kviz-valovna
besedilo: »Štirje hrbti pomenijo $n = 4$: $\lambda = \frac{2L}{n} = \frac{2 \cdot 0{,}9\,\mathrm{m}}{4} = 0{,}45\,\mathrm{m}$, kar sta dva sosednja razmika med vozli.« -/
theorem kviz_valovna (A nu lam : ℝ) (n : ℕ) (hA : A ≠ 0) (hn : 1 ≤ n) (hl : lam = 2 * 0.9 / n)
    (h : {x | x ∈ Set.Icc 0 0.9 ∧ Hrbet A lam nu x}.ncard = 4) :
    n = 4 ∧ lam = 2 * 0.9 / 4 ∧ lam = 0.45 ∧ ∀ k : ℤ, lam = ((k + 2 : ℤ) : ℝ) * (lam / 2) - k * (lam / 2) := by
  rw [hl, hrbti_mn A nu 0.9 n hA (by norm_num) hn] at h
  subst h
  push_cast at hl ⊢
  exact ⟨trivial, hl, by rw [hl]; norm_num, fun k => by ring⟩

example := kviz_valovna 1 1 (2 * 0.9 / (4 : ℕ)) 4 (by norm_num) (by norm_num) rfl
  (hrbti_mn 1 1 0.9 4 (by norm_num) (by norm_num) (by norm_num))

/-- Kviz o masi: vzmet s k = m g/l da za vsako maso m isti 2π√(l/g).
trditev: FIZ-TEK-SS/nihanje-in-valovanje#kviz-mase-ni
besedilo: »V $t_0 = 2\pi\sqrt{l/g}$ mase ni« -/
theorem kviz_mase_ni (l g : ℝ) : ∀ m > 0, T0v m (m * g / l) = 2 * π * √(l / g) := fun m hm => T0v_nihalo m l g hm

example := kviz_mase_ni 1 10 2 (by norm_num)

/-- Kviz o masi: k = m g/l je sorazmeren z maso, a k/m ni odvisen od nje.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#kviz-koeficient
besedilo: »Nihalo se obnaša kot vzmet s $k = \frac{mg}{l}$. Ta $k$ je odvisen od mase, a ga deliš z maso.« -/
theorem kviz_koeficient (m m' g l x : ℝ) (hm : 0 < m) (hm' : 0 < m') (hg : 0 < g) (hl : 0 < l) :
    -(m * g * (x / l)) = -(m * g / l) * x ∧ (m * g / l = m' * g / l ↔ m = m') ∧ m * g / l / m = m' * g / l / m' := by
  refine ⟨by field_simp, ?_, by field_simp⟩
  constructor
  · intro h; field_simp at h; exact h
  · rintro rfl; rfl

example := kviz_koeficient 1 2 10 1 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz o masi, razlaga: iz F = −(m g/l)x in m·a = F je a = −(g/l)x, najmanjša perioda pa 2π√(l/g).
trditev: FIZ-TEK-SS/nihanje-in-valovanje#kviz-masa-razlaga
besedilo: »Vračajoča sila je $-\frac{mg}{l}x$, pospešek pa $\frac{F}{m} = -\frac{g}{l}x$. Masa se okrajša, zato $t_0 = 2\pi\sqrt{l/g}$.« -/
theorem kviz_masa_razlaga (m l g : ℝ) (x v a : ℝ → ℝ) (hm : 0 < m) (hl : 0 < l) (hg : 0 < g)
    (h : VzmetnoNihanje m (m * g / l) x v a) (hx : x 0 ≠ 0) (hv : v 0 = 0) :
    (∀ t, a t = -(m * g / l) * x t / m ∧ a t = -(g / l) * x t) ∧
      IsLeast {T | 0 < T ∧ ∀ t, x (t + T) = x t} (2 * π * √(l / g)) := by
  refine ⟨fun t => ?_, nihalo_perioda m l g x v a hm hl hg h hx hv⟩
  have e : a t = -(m * g / l) * x t / m := by rw [eq_div_iff hm.ne', ← h.N t]; ring
  exact ⟨e, by rw [e]; field_simp⟩

example := kviz_masa_razlaga 1 1 10 _ _ _ (by norm_num) (by norm_num) (by norm_num)
  (zgled 1 (1 * 10 / 1) 3 (by norm_num) (by norm_num)) (by simp) (by simp)

/-- Kviz o podvojitvi: dvakratna masa da faktor √2 (manj kot 2).
trditev: FIZ-TEK-SS/nihanje-in-valovanje#kviz-dvakrat
besedilo: »$t_0$ je sorazmeren s $\sqrt{m}$, zato dvakratna masa podaljša $t_0$ le za faktor $\sqrt{2}$.« -/
theorem kviz_dvakrat (m k c : ℝ) (hc : 0 ≤ c) : T0v (c * m) k = √c * T0v m k ∧ T0v (2 * m) k = √2 * T0v m k ∧ √2 < 2 := by
  have e : ∀ c : ℝ, 0 ≤ c → T0v (c * m) k = √c * T0v m k := fun c hc => by
    rw [T0v, T0v, mul_div_assoc, Real.sqrt_mul hc]; ring
  exact ⟨e c hc, e 2 (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩

example := kviz_dvakrat 1 1 3 (by norm_num)

/-- Kviz o podvojitvi: √m se podvoji natanko pri štirikratni masi.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#kviz-koren
besedilo: »Da se $\sqrt{m}$ podvoji, mora biti $m$ štirikrat večja.« -/
theorem kviz_koren (m m' : ℝ) (hm : 0 < m) (hm' : 0 < m') : √m' = 2 * √m ↔ m' = 4 * m := by
  rw [← sq_eq_sq₀ (by positivity) (by positivity), mul_pow, Real.sq_sqrt hm'.le, Real.sq_sqrt hm.le]; norm_num

example := kviz_koren 1 4 (by norm_num) (by norm_num)

/-- Kviz o podvojitvi, razlaga: na isti vzmeti se nihajni čas podvoji natanko pri štirikratni masi.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#kviz-stirikrat
besedilo: »$t_0 = 2\pi\sqrt{m/k}$: $2 = \sqrt{4}$, zato potrebuješ štirikratno maso.« -/
theorem kviz_stirikrat (m m' k : ℝ) (hm : 0 < m) (hm' : 0 < m') (hk : 0 < k) :
    (T0v m' k = 2 * T0v m k ↔ m' = 4 * m) ∧ 2 = √4 := by
  have e := (stirikratna_masa m k hm hk).1
  refine ⟨?_, ((stirikratna_masa m k hm hk).2.1).symm⟩
  rw [← e]; exact T0v_enak m' (4 * m) k hm' (by positivity) hk

example := kviz_stirikrat 1 4 1 (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem lonec : 0.2019 < √(0.40 / 9.81) ∧ √(0.40 / 9.81) < 0.202 :=
  ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩
/-- pomozno -/
theorem lonec_cas : 1.268 < T0n 0.40 9.81 ∧ T0n 0.40 9.81 < 1.2695 :=
  ocena (0.40 / 9.81) 0.2019 0.202 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Vprašanje o loncu: brez 2π dobiš 0,20 s, kar ni nihajni čas.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#kviz-lonec-napaka
besedilo: »Pozabil si faktor $2\pi$: $\sqrt{l/g} \approx 0{,}20\,\mathrm{s}$ je šele del formule.« -/
theorem kviz_lonec_napaka : |√(0.40 / 9.81) - 0.20| < 0.005 ∧ T0n 0.40 9.81 = 2 * π * √(0.40 / 9.81) ∧
    √(0.40 / 9.81) ≠ T0n 0.40 9.81 := by
  have h1 := lonec; have h2 := lonec_cas
  exact ⟨by rw [abs_lt]; constructor <;> linarith [h1.1, h1.2], rfl, by linarith [h1.2, h2.1] |> ne_of_lt⟩

/-- Vprašanje o loncu: 31 je vrednost z obrnjenim ulomkom, 2π√(g/l), in ni nihajni čas 2π√(l/g).
trditev: FIZ-TEK-SS/nihanje-in-valovanje#kviz-lonec-obrnjen
besedilo: »Ulomek pod korenom si obrnil. Pravilno je $\sqrt{l/g}$« -/
theorem kviz_lonec_obrnjen : |2 * π * √(9.81 / 0.40) - 31| < 0.5 ∧ 2 * π * √(9.81 / 0.40) ≠ T0n 0.40 9.81 := by
  obtain ⟨h1, h2⟩ := ocena (9.81 / 0.40) 4.95 4.953 31.1 31.13 (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) (by norm_num)
  have h3 := lonec_cas
  refine ⟨by rw [abs_lt]; constructor <;> linarith, fun h => ?_⟩
  rw [h] at h1; linarith [h3.2]

/-- Vprašanje o loncu, odgovor.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#kviz-lonec
besedilo: »$t_0 = 2\pi\sqrt{\frac{0{,}40\,\mathrm{m}}{9{,}81\,\mathrm{m/s^2}}} \approx 1{,}27\,\mathrm{s}$.« -/
theorem kviz_lonec : |2 * π * √(0.40 / 9.81) - 1.27| < 0.005 := by
  have h := lonec_cas
  rw [T0n] at h; rw [abs_lt]; constructor <;> linarith [h.1, h.2]

/-- Vprašanje o vrstnem redu: nihajni časi po vrsti na stotinko in njihov vrstni red; nihalo na Luni niha počasneje kot na Zemlji.
trditev: FIZ-TEK-SS/nihanje-in-valovanje#kviz-vrstni-red
besedilo: »Nihajni časi so po vrsti $0{,}63\,\mathrm{s}$; $1{,}00\,\mathrm{s}$; $2{,}01\,\mathrm{s}$; $3{,}14\,\mathrm{s}$ in $4{,}94\,\mathrm{s}$. Na Luni je $g$ manjši, zato nihalo niha počasneje.« -/
theorem kviz_vrstni_red : |T0v 1 100 - 0.63| < 0.005 ∧ |T0n 0.25 9.81 - 1.00| < 0.005 ∧ |T0n 1.0 9.81 - 2.01| < 0.005 ∧
    |T0v 1 4 - 3.14| < 0.005 ∧ |T0n 1.0 1.62 - 4.94| < 0.005 ∧ T0v 1 100 < T0n 0.25 9.81 ∧ T0n 0.25 9.81 < T0n 1.0 9.81 ∧
    T0n 1.0 9.81 < T0v 1 4 ∧ T0v 1 4 < T0n 1.0 1.62 ∧ T0n 1.0 9.81 < T0n 1.0 1.62 := by
  obtain ⟨a1, a2⟩ := ocena (1 / 100) 0.0999 0.1001 0.626 0.63 (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨b1, b2⟩ := ocena (0.25 / 9.81) 0.1596 0.1597 1.002 1.004 (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨c1, c2⟩ := ocena (1.0 / 9.81) 0.3192 0.3193 2.0055 2.0063 (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨d1, d2⟩ := ocena (1 / 4) 0.4999 0.5001 3.14 3.143 (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨e1, e2⟩ := ocena (1.0 / 1.62) 0.7856 0.7857 4.9355 4.937 (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) (by norm_num)
  simp only [T0v, T0n]
  simp only [abs_lt]
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

end Evklid.Lekcije.FIZ_TEK_SS.NihanjeInValovanje
