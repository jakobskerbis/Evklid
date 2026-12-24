/-
vir: content/lessons/UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile.md
sha256: 4ae8486320b1ae2e6bf4cf6543821cfe382fac7ceb5b5d311f9a6e984aa56664
Model: količine so realna števila v osnovnih enotah SI; km/h je faktor `kmh` = 1/3,6 m/s, stopinje `st x` = x·π/180. Ravnina so kompleksna števila (realna os vodoravno, imaginarna navzgor),
sile so vektorji. Newtonovi zakoni so predpostavke (2. zakon za vsak delec, 3. zakon za notranje sile); iz njih so izpeljani zakon za telo, klanec
(`Klanec`), vodoravna tla (`Tla`), nagnjen ovinek (`Ovinek`) in krožni tir (`Tir`, 2. zakon z gravitacijo na krožnici). Lepenje je pogoj |F| ≤ k F_N, telo
»ne zdrsne«, kadar obstajata F_N in F, ki 2. zakonu in temu pogoju zadoščata. Pospešek pri kroženju je drugi odvod lege. »≈« so meje na zapisana mesta, tudi za
račune z zaokroženimi vmesnimi vrednostmi, kot jih zapiše lekcija; zapis »= 29,4 N« (natančno 29,43) je dokazan kot približek.
Ni v Leanu: da zakoni veljajo za resnična telesa, obstoj inercialnih sistemov, izrek o lupini, neodvisnost trenja od hitrosti in ploskve, Hookov zakon in enota newton
(definiciji), ABS, tehtanje, posedanje v centrifugi, drugi primeri radialne sile, odhod po tangenti, zgodovina, risba, besedila nalog, navodila.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_ULFKKT_FIZ.NewtonoviZakoniInSile

open Real

/-! ## Orodje -/

/-- Prostor. -/
abbrev V := EuclideanSpace ℝ (Fin 3)
/-- Kot x stopinj v radianih. -/
noncomputable def st (x : ℝ) : ℝ := x * π / 180
/-- Kilometer na uro v m/s. -/
noncomputable def kmh : ℝ := 1 / 3.6

/-- pomozno -/
theorem v_kmh (x : ℝ) : x / kmh = 3.6 * x := by unfold kmh; norm_num; ring

/-- pomozno -/
theorem kor (x a e : ℝ) (h0 : 0 < e) (h1 : 0 ≤ a - e) (h2 : (a - e) ^ 2 < x) (h3 : x < (a + e) ^ 2) : |√x - a| < e := by
  have he : 0 < a + e := by linarith
  rw [abs_lt]
  constructor
  · linarith [Real.lt_sqrt_of_sq_lt h2]
  · linarith [(Real.sqrt_lt' he).2 h3]

/-- pomozno -/
theorem pi_meji : 3.141592 < π ∧ π < 3.141593 := ⟨pi_gt_d6, pi_lt_d6⟩
/-- pomozno -/
theorem pi_kv : 9.86959 < π ^ 2 ∧ π ^ 2 < 9.86961 := by have := pi_meji; constructor <;> nlinarith
/-- pomozno -/
theorem kor3 : 1.73205 < √3 ∧ √3 < 1.73206 := by
  constructor
  · exact Real.lt_sqrt_of_sq_lt (by norm_num)
  · exact (Real.sqrt_lt' (by norm_num)).2 (by norm_num)

/-- Funkcija z odvodom 0 je stalna.
pomozno -/
theorem stalna {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {f : ℝ → E} (h : ∀ t, HasDerivAt f 0 t) (t u : ℝ) : f t = f u :=
  is_const_of_deriv_eq_zero (fun s => (h s).differentiableAt) (fun s => (h s).deriv) t u

/-- pomozno -/
theorem pari {ι G : Type} [Fintype ι] [AddCommGroup G] [Module ℝ G] (g : ι → ι → G) (h : ∀ i j, g j i = -g i j) : ∑ i, ∑ j, g i j = 0 := by
  have e : ∑ i, ∑ j, g i j + ∑ i, ∑ j, g i j = 0 := by
    nth_rw 2 [Finset.sum_comm]
    rw [← Finset.sum_add_distrib]
    exact Finset.sum_eq_zero fun i _ => by
      rw [← Finset.sum_add_distrib]; exact Finset.sum_eq_zero fun j _ => by rw [h i j, add_neg_cancel]
  rw [← two_smul ℝ] at e
  exact (smul_eq_zero.1 e).resolve_left two_ne_zero

/-- Telo kot sistem delcev: legi x i, hitrosti v i, pospeški a i; 2. Newtonov zakon z zunanjo silo Z i in notranjimi N i j (j na i), 3. zakon. -/
structure Telo {ι : Type} [Fintype ι] (m : ι → ℝ) (x v a Z : ι → ℝ → V) (N : ι → ι → ℝ → V) : Prop where
  lega : ∀ i t, HasDerivAt (x i) (v i t) t
  hitrost : ∀ i t, HasDerivAt (v i) (a i t) t
  newton2 : ∀ i t, m i • a i t = Z i t + ∑ j, N i j t
  newton3 : ∀ i j t, N j i t = -N i j t

/-- Odvod skupne gibalne količine je vsota zunanjih sil.
pomozno -/
theorem telo {ι : Type} [Fintype ι] {m : ι → ℝ} {x v a Z : ι → ℝ → V} {N : ι → ι → ℝ → V} (h : Telo m x v a Z N) (t : ℝ) :
    HasDerivAt (fun s => ∑ i, m i • v i s) (∑ i, Z i t) t := by
  have e : ∑ i, Z i t = ∑ i, m i • a i t := by
    rw [Finset.sum_congr rfl fun i _ => h.newton2 i t, Finset.sum_add_distrib, pari (fun i j => N i j t) (fun i j => h.newton3 i j t), add_zero]
  rw [e]
  exact HasDerivAt.fun_sum fun i _ => (h.hitrost i t).const_smul (m i)

/-- Dva enaka delca, ki se odbijata s silama ±e in ju zunanja sila e vleče v isto smer.
pomozno -/
theorem telo_zgled (e : V) : Telo (fun _ : Fin 2 => 1) (![fun t => t ^ 2 • e, fun t => (0 * t) • e]) (![fun t => (2 * t) • e, fun _ => (0 : ℝ) • e])
    (![fun _ => (2 : ℝ) • e, fun _ => 0]) (fun _ _ => e) (![![fun _ => 0, fun _ => e], ![fun _ => -e, fun _ => 0]]) := by
  refine ⟨fun i t => ?_, fun i t => ?_, fun i t => ?_, fun i j t => ?_⟩
  · fin_cases i
    · simpa using (hasDerivAt_pow 2 t).smul_const e
    · simpa using hasDerivAt_const t (0 : V)
  · fin_cases i
    · simpa using ((hasDerivAt_id' t).const_mul 2).smul_const e
    · simpa using hasDerivAt_const t (0 : V)
  · fin_cases i <;> simp [two_smul]
  · fin_cases i <;> fin_cases j <;> simp

/-- Premo gibanje s stalnim pospeškom a: pot s (s 0 = 0), hitrost v, začetna hitrost v₀. -/
structure Premo (a v₀ : ℝ) (s v : ℝ → ℝ) : Prop where
  s0 : s 0 = 0
  v0 : v 0 = v₀
  pot : ∀ t, HasDerivAt s (v t) t
  hit : ∀ t, HasDerivAt v a t

/-- pomozno -/
theorem premo {a v₀ : ℝ} {s v : ℝ → ℝ} (h : Premo a v₀ s v) (t : ℝ) : v t ^ 2 = v₀ ^ 2 + 2 * a * s t ∧ v t = v₀ + a * t := by
  constructor
  · have := stalna (f := fun t => v t ^ 2 - 2 * a * s t) (fun t =>
      (((h.hit t).pow 2).sub ((h.pot t).const_mul (2 * a))).congr_deriv (by push_cast; ring)) t 0
    simp only [h.s0, h.v0] at this
    linarith
  · have := stalna (f := fun t => v t - a * t) (fun t => ((h.hit t).sub ((hasDerivAt_id' t).const_mul a)).congr_deriv (by ring)) t 0
    simp only [h.v0] at this
    linarith

/-- pomozno -/
theorem premo_zgled (a v₀ : ℝ) : Premo a v₀ (fun t => v₀ * t + a * t ^ 2 / 2) (fun t => v₀ + a * t) :=
  ⟨by simp, by simp, fun t => (((hasDerivAt_id' t).const_mul v₀).add (((hasDerivAt_pow 2 t).const_mul a).div_const 2)).congr_deriv
    (by push_cast; ring), fun t => (((hasDerivAt_id' t).const_mul a).const_add v₀).congr_deriv (by ring)⟩

/-- Telo na klancu z naklonom α (klanec se spušča v desno): smer po klancu navzdol je (cos α, −sin α), pravokotno (sin α, cos α). 2. Newtonov zakon s težo,
normalno silo FN in silo trenja ali lepenja F po klancu navzgor; a je pospešek po klancu navzdol. -/
def Klanec (m g α a FN F : ℝ) : Prop :=
  ((m * a : ℝ) : ℂ) * ⟨cos α, -sin α⟩ = ⟨0, -(m * g)⟩ + (FN : ℂ) * ⟨sin α, cos α⟩ - (F : ℂ) * ⟨cos α, -sin α⟩

/-- pomozno -/
theorem klanec {m g α a FN F : ℝ} : Klanec m g α a FN F ↔ FN = m * g * cos α ∧ m * a = m * g * sin α - F := by
  have q := sin_sq_add_cos_sq α
  rw [Klanec, Complex.ext_iff]
  simp only [Complex.add_re, Complex.add_im, Complex.sub_re, Complex.sub_im, Complex.re_ofReal_mul, Complex.im_ofReal_mul]
  constructor
  · rintro ⟨h1, h2⟩
    constructor
    · linear_combination (-sin α) * h1 - cos α * h2 - FN * q
    · linear_combination cos α * h1 - sin α * h2 - (m * a + F) * q
  · rintro ⟨h1, h2⟩
    constructor
    · linear_combination cos α * h2 - sin α * h1
    · linear_combination (-sin α) * h2 - cos α * h1 - m * g * q

/-- Telo na vodoravnih tleh, vleče ga sila P (vektor), trenje ali lepenje F nasproti smeri +x: 2. Newtonov zakon, pospešek a v smeri +x. -/
def Tla (m g : ℝ) (P : ℂ) (a FN F : ℝ) : Prop := ((m * a : ℝ) : ℂ) = ⟨0, -(m * g)⟩ + ⟨0, FN⟩ + P - (F : ℂ)

/-- pomozno -/
theorem tla {m g : ℝ} {P : ℂ} {a FN F : ℝ} : Tla m g P a FN F ↔ FN = m * g - P.im ∧ m * a = P.re - F := by
  rw [Tla, Complex.ext_iff]
  simp only [Complex.add_re, Complex.add_im, Complex.sub_re, Complex.sub_im, Complex.ofReal_re, Complex.ofReal_im]
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- Mirovanje na klancu z lepenjem |F| ≤ k F_N.
pomozno -/
theorem mirovanje {m g α k : ℝ} (hm : 0 < m) (hg : 0 < g) (h0 : 0 ≤ α) (h1 : α < π / 2) :
    (∃ FN F, Klanec m g α 0 FN F ∧ |F| ≤ k * FN) ↔ tan α ≤ k := by
  have hc := cos_pos_of_mem_Ioo (x := α) ⟨by linarith [pi_pos], h1⟩
  have hs := sin_nonneg_of_nonneg_of_le_pi h0 (by linarith [pi_pos])
  have hmg : 0 < m * g := by positivity
  rw [tan_eq_sin_div_cos, div_le_iff₀ hc]
  constructor
  · rintro ⟨FN, F, h, hF⟩
    obtain ⟨e1, e2⟩ := klanec.1 h
    have : F = m * g * sin α := by linarith
    rw [e1, this, abs_of_nonneg (by positivity)] at hF
    exact le_of_mul_le_mul_left (by linarith) hmg
  · intro h
    refine ⟨m * g * cos α, m * g * sin α, klanec.2 ⟨rfl, by ring⟩, ?_⟩
    rw [abs_of_nonneg (by positivity)]
    nlinarith

/-- Lega pri enakomernem kroženju s polmerom r in kotno hitrostjo ω. -/
noncomputable def lega (r ω t : ℝ) : ℂ := r * Complex.exp ((ω * t : ℝ) * Complex.I)

/-- pomozno -/
theorem lega_kart (r ω t : ℝ) : lega r ω t = (r : ℂ) * ⟨cos (ω * t), sin (ω * t)⟩ := by
  rw [lega]; congr 1
  apply Complex.ext
  · simp only [Complex.exp_ofReal_mul_I_re]
  · simp only [Complex.exp_ofReal_mul_I_im]

/-- pomozno -/
theorem lega_odvod (r ω t : ℝ) : HasDerivAt (lega r ω) (Complex.I * ω * lega r ω t) t := by
  have b := ((((hasDerivAt_id' t).const_mul ω).ofReal_comp.mul_const Complex.I).cexp).const_mul (r : ℂ)
  refine b.congr_deriv ?_
  simp only [lega]; push_cast; ring

/-- pomozno -/
theorem lega_odvoda (r ω : ℝ) : deriv (lega r ω) = (fun t => Complex.I * ω * lega r ω t) ∧ ∀ t, deriv (deriv (lega r ω)) t = -(ω : ℂ) ^ 2 * lega r ω t := by
  have a : deriv (lega r ω) = fun t => Complex.I * ω * lega r ω t := funext fun t => (lega_odvod r ω t).deriv
  refine ⟨a, fun t => ?_⟩
  rw [a, ((lega_odvod r ω t).const_mul (Complex.I * ω)).deriv]
  linear_combination ((ω : ℂ) ^ 2 * lega r ω t) * Complex.I_sq

/-- pomozno -/
theorem lega_norma (r ω t : ℝ) (hr : 0 ≤ r) : ‖lega r ω t‖ = r := by
  rw [lega, norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one, Complex.norm_real, Real.norm_of_nonneg hr]

/-- pomozno -/
theorem lega_normi (r ω t : ℝ) (hr : 0 ≤ r) (hω : 0 ≤ ω) : ‖deriv (lega r ω) t‖ = ω * r ∧ ‖deriv (deriv (lega r ω)) t‖ = ω ^ 2 * r := by
  rw [(lega_odvoda r ω).2, (lega_odvoda r ω).1]
  constructor
  · rw [norm_mul, norm_mul, lega_norma r ω t hr]; simp [abs_of_nonneg hω]
  · rw [norm_mul, lega_norma r ω t hr]; simp

/-- Gravitacijska sila na telo m₁ v točki P zaradi telesa m₂ v točki Q: velikosti G m₁m₂/r², v smeri od P proti Q. -/
noncomputable def grav {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] (G m₁ m₂ : ℝ) (P Q : E) : E :=
  (G * m₁ * m₂ / ‖Q - P‖ ^ 2) • ((1 / ‖Q - P‖) • (Q - P))

/-- pomozno -/
theorem grav_norma {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] (G m₁ m₂ : ℝ) (P Q : E) (h : P ≠ Q) (h0 : 0 ≤ G * m₁ * m₂) :
    ‖grav G m₁ m₂ P Q‖ = G * m₁ * m₂ / ‖Q - P‖ ^ 2 := by
  have hr : ‖Q - P‖ ≠ 0 := norm_ne_zero_iff.2 (sub_ne_zero.2 h.symm)
  rw [grav, norm_smul, norm_smul, Real.norm_of_nonneg (by positivity), Real.norm_of_nonneg (by positivity), one_div_mul_cancel hr, mul_one]

/-- Satelit mase m kroži s hitrostjo v po krožnici s polmerom r okoli telesa M v izhodišču, edina sila je gravitacija (2. Newtonov zakon); T je obhodni čas. -/
def Tir (G M m r v T : ℝ) : Prop :=
  0 < v ∧ T = 2 * π * r / v ∧ ∀ t, (m : ℂ) * deriv (deriv (lega r (v / r))) t = grav G m M (lega r (v / r) t) 0

/-- pomozno -/
theorem tir {G M m r v T : ℝ} (hm : 0 < m) (hr : 0 < r) :
    Tir G M m r v T ↔ 0 < v ∧ T = 2 * π * r / v ∧ G * m * M / r ^ 2 = m * (v ^ 2 / r) := by
  have key : ∀ t, ((m : ℂ) * deriv (deriv (lega r (v / r))) t = grav G m M (lega r (v / r) t) 0 ↔ G * m * M / r ^ 2 = m * (v ^ 2 / r)) := fun t => by
    have h0 : lega r (v / r) t ≠ 0 := by rw [← norm_ne_zero_iff, lega_norma _ _ _ hr.le]; exact hr.ne'
    rw [(lega_odvoda r (v / r)).2, grav, zero_sub, norm_neg, lega_norma _ _ _ hr.le, smul_neg, smul_neg, smul_smul, Complex.real_smul,
      show (m : ℂ) * (-((v / r : ℝ) : ℂ) ^ 2 * lega r (v / r) t) = -(((m * (v / r) ^ 2 : ℝ) : ℂ) * lega r (v / r) t) by push_cast; ring,
      neg_inj, mul_left_inj' h0, Complex.ofReal_inj]
    rw [show m * (v / r) ^ 2 = m * (v ^ 2 / r) / r by field_simp, mul_one_div, div_left_inj₀ hr.ne', eq_comm]
  constructor
  · rintro ⟨h1, h2, h3⟩; exact ⟨h1, h2, (key 0).1 (h3 0)⟩
  · rintro ⟨h1, h2, h3⟩; exact ⟨h1, h2, fun t => (key t).2 h3⟩

/-- pomozno -/
theorem tir_iff {G M m r v T : ℝ} (hGM : 0 < G * M) (hm : 0 < m) (hr : 0 < r) : Tir G M m r v T ↔ v = √(G * M / r) ∧ T = 2 * π * r / v := by
  rw [tir hm hr]
  constructor
  · rintro ⟨h1, h2, h3⟩
    refine ⟨?_, h2⟩
    have : v ^ 2 = G * M / r := by field_simp at h3 ⊢; linarith
    rw [← this, Real.sqrt_sq h1.le]
  · rintro ⟨h1, h2⟩
    have h0 : 0 < G * M / r := by positivity
    refine ⟨by rw [h1]; positivity, h2, ?_⟩
    rw [h1, Real.sq_sqrt h0.le]; field_simp

/-- pomozno -/
theorem kepler {G M m r v T : ℝ} (hGM : 0 < G * M) (hm : 0 < m) (hr : 0 < r) (h : Tir G M m r v T) :
    T = 2 * π * √(r ^ 3 / (G * M)) ∧ T ^ 2 = 4 * π ^ 2 / (G * M) * r ^ 3 := by
  obtain ⟨h1, h2⟩ := (tir_iff hGM hm hr).1 h
  have hv : v ^ 2 = G * M / r := by rw [h1, Real.sq_sqrt (by positivity)]
  have e : T ^ 2 = 4 * π ^ 2 / (G * M) * r ^ 3 := by rw [h2, div_pow, hv]; field_simp; ring
  have hT : 0 ≤ T := by have := h.1; rw [h2]; positivity
  refine ⟨?_, e⟩
  rw [← Real.sqrt_sq hT, e, show 4 * π ^ 2 / (G * M) * r ^ 3 = (2 * π) ^ 2 * (r ^ 3 / (G * M)) by ring, Real.sqrt_mul (by positivity),
    Real.sqrt_sq (by positivity)]

/-! ## Razlaga 1: Newtonovi zakoni -/

/-- Prvi zakon kot posledica 2. zakona (m > 0): vsota sil je ves čas nič natanko tedaj, ko je x(t) = x₀ + t v₀ (mirovanje je v₀ = 0).
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#prvi-zakon
besedilo: »če je vsota sil na telo enaka nič, telo miruje ali se giblje premo enakomerno.« -/
theorem prvi_zakon (m : ℝ) (x v a F : ℝ → V) (hm : m ≠ 0) (h1 : ∀ t, HasDerivAt x (v t) t) (h2 : ∀ t, HasDerivAt v (a t) t) (hF : ∀ t, F t = m • a t) :
    (∀ t, F t = 0) ↔ ∃ x₀ v₀ : V, ∀ t, x t = x₀ + t • v₀ := by
  constructor
  · intro h
    have ha : ∀ t, a t = 0 := fun t => by have := h t; rw [hF] at this; exact (smul_eq_zero.1 this).resolve_left hm
    have hv : ∀ t, v t = v 0 := fun t => stalna (fun s => by have := h2 s; rwa [ha] at this) t 0
    refine ⟨x 0, v 0, fun t => ?_⟩
    have := stalna (f := fun t => x t - t • v 0) (fun s => by
      have := (h1 s).sub ((hasDerivAt_id' s).smul_const (v 0))
      rw [hv s, one_smul, sub_self] at this; exact this) t 0
    simp only [zero_smul, sub_zero] at this
    rw [← this]; abel
  · rintro ⟨x₀, v₀, h⟩ t
    obtain rfl : x = fun t => x₀ + t • v₀ := funext h
    have hv : v = fun _ => v₀ := funext fun t => (h1 t).unique (by simpa using ((hasDerivAt_id' t).smul_const v₀).const_add x₀)
    have := h2 t; rw [hv] at this
    rw [hF, this.unique (hasDerivAt_const t v₀), smul_zero]

example := prvi_zakon 2 (fun t => t • WithLp.toLp 2 (![1, 2, 3])) (fun _ => WithLp.toLp 2 (![1, 2, 3])) (fun _ => 0) (fun _ => 0) (by norm_num)
  (fun t => by simpa using (hasDerivAt_id' t).smul_const (WithLp.toLp 2 (![1, 2, 3]) : V)) (fun t => hasDerivAt_const t _) (by simp)

/-- Sistem z izhodiščem o(t) = o₀ + t u: pospešek telesa je v njem isti kot v prvotnem, zato velja isti 2. zakon (in s F = 0 prvi zakon).
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#inercialni
besedilo: »vsak sistem, ki se glede na inercialnega giblje premo enakomerno, je tudi inercialen.« -/
theorem inercialni (m : ℝ) (o₀ u : V) (x v : ℝ → V) (a F : V) (t : ℝ) (h1 : ∀ t, HasDerivAt x (v t) t) (h2 : HasDerivAt v a t) (hF : F = m • a) :
    (∀ t, HasDerivAt (fun s => x s - (o₀ + s • u)) (v t - u) t) ∧ HasDerivAt (fun s => v s - u) a t ∧
      F = m • deriv (deriv fun s => x s - (o₀ + s • u)) t := by
  have e : ∀ t, HasDerivAt (fun s => x s - (o₀ + s • u)) (v t - u) t := fun t =>
    (h1 t).sub (by simpa using ((hasDerivAt_id' t).smul_const u).const_add o₀)
  have e2 : HasDerivAt (fun s => v s - u) a t := h2.sub_const u
  refine ⟨e, e2, ?_⟩
  rw [show (deriv fun s => x s - (o₀ + s • u)) = fun s => v s - u from funext fun s => (e s).deriv, e2.deriv, hF]

example := inercialni 2 0 (WithLp.toLp 2 (![1, 0, 0])) (![fun t => t ^ 2 • WithLp.toLp 2 (![0, 1, 0]), fun t => (0 * t) • WithLp.toLp 2 (![0, 1, 0])] 0) _ _ _ 1
  ((telo_zgled (WithLp.toLp 2 (![0, 1, 0]))).lega 0) ((telo_zgled (WithLp.toLp 2 (![0, 1, 0]))).hitrost 0 1) rfl

/-- Drugi zakon za telo iz delcev: zaradi 3. zakona je vsota zunanjih sil odvod skupne gibalne količine G = M v_ms, kjer je v_ms hitrost masnega
središča.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#drugi-zakon
besedilo: »vsota vseh zunanjih sil na telo enaka časovnemu odvodu njegove gibalne količine $\vec{G} = m\vec{v}$« -/
theorem drugi_zakon {ι : Type} [Fintype ι] {m : ι → ℝ} {x v a Z : ι → ℝ → V} {N : ι → ι → ℝ → V} (h : Telo m x v a Z N) 
    (hM0 : ∑ i, m i ≠ 0) (T : ℝ → V) (hT : ∀ t, T t = (1 / ∑ i, m i) • ∑ i, m i • x i t) (t : ℝ) :
    ∑ i, m i • v i t = (∑ i, m i) • deriv T t ∧ HasDerivAt (fun s => ∑ i, m i • v i s) (∑ i, Z i t) t := by
  refine ⟨?_, telo h t⟩
  have d : HasDerivAt T ((1 / ∑ i, m i) • ∑ i, m i • v i t) t := by
    obtain rfl : T = fun t => (1 / ∑ i, m i) • ∑ i, m i • x i t := funext hT
    exact (HasDerivAt.fun_sum fun i _ => (h.lega i t).const_smul (m i)).const_smul (1 / ∑ i, m i)
  rw [d.deriv, smul_smul, mul_one_div_cancel hM0, one_smul]

example := drugi_zakon (telo_zgled (WithLp.toLp 2 (![0, 1, 0]))) (by norm_num) _ (fun _ => rfl) 1

/-- Zapis drugega zakona: G = mv s spreminjajočo se maso ima odvod m'v + ma; enak ma je natanko tedaj, ko je m'v = 0, torej pri stalni masi
(m' = 0) vedno.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#drugi-zakon-obrazec
besedilo: »$$\sum \vec{F} = \frac{\mathrm{d}\vec{G}}{\mathrm{d}t} = m\vec{a} \quad (\text{pri stalni masi}).$$« -/
theorem drugi_zakon_obrazec (m : ℝ → ℝ) (v : ℝ → V) (m' t : ℝ) (a : V) (hm : HasDerivAt m m' t) (hv : HasDerivAt v a t) :
    deriv (fun s => m s • v s) t = m t • a + m' • v t ∧ (m' = 0 → deriv (fun s => m s • v s) t = m t • a) ∧
      (m' ≠ 0 → v t ≠ 0 → deriv (fun s => m s • v s) t ≠ m t • a) := by
  have e : deriv (fun s => m s • v s) t = m t • a + m' • v t := (hm.smul hv).deriv
  exact ⟨e, fun h => by rw [e, h, zero_smul, add_zero], fun h h' k => by
    rw [e, add_eq_left, smul_eq_zero] at k; exact k.elim h h'⟩

example := (drugi_zakon_obrazec (fun t => 2 + t) (fun t => t • WithLp.toLp 2 (![1, 0, 0])) 1 3 _ ((hasDerivAt_id' 3).const_add 2)
  ((hasDerivAt_id' 3).smul_const _)).2.2 (by norm_num) (fun h => by simpa using congrArg (fun x : V => x 0) h)

/-- Vektorska enačba v ravnini je enakovredna enačbama za komponenti (za več sil F i).
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#komponente
besedilo: »Enačba je vektorska, zato velja po vsaki komponenti posebej: $\sum F_x = ma_x$, $\sum F_y = ma_y$.« -/
theorem komponente {ι : Type} [Fintype ι] (m : ℝ) (F : ι → EuclideanSpace ℝ (Fin 2)) (a : EuclideanSpace ℝ (Fin 2)) :
    ∑ i, F i = m • a ↔ ∑ i, F i 0 = m * a 0 ∧ ∑ i, F i 1 = m * a 1 := by
  constructor
  · intro h
    have a := congrArg (fun x : EuclideanSpace ℝ (Fin 2) => x 0) h
    have b := congrArg (fun x : EuclideanSpace ℝ (Fin 2) => x 1) h
    exact ⟨by simpa using a, by simpa using b⟩
  · rintro ⟨h0, h1⟩
    ext j; fin_cases j
    · simpa using h0
    · simpa using h1

/-- Tretji zakon: na A deluje −f, na B deluje f; če sta to edini sili in f ≠ 0, pospešujeta obe telesi, vsoti m a pa sta nasprotni.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#tretji-zakon
besedilo: »Sili delujeta na **različni** telesi, zato se v enačbi gibanja enega telesa ne odštejeta.« -/
theorem tretji_zakon (mA mB : ℝ) (aA aB f : V) (hA : mA • aA = -f) (hB : mB • aB = f) (hf : f ≠ 0) : aA ≠ 0 ∧ aB ≠ 0 ∧ mA • aA + mB • aB = 0 :=
  ⟨fun h => hf (by rw [h, smul_zero] at hA; exact neg_eq_zero.1 hA.symm), fun h => hf (by rw [← hB, h, smul_zero]), by rw [hA, hB, neg_add_cancel]⟩

example := tretji_zakon 1 2 (WithLp.toLp 2 (![-2, 0, 0])) (WithLp.toLp 2 (![1, 0, 0])) (WithLp.toLp 2 (![2, 0, 0])) (by ext i; fin_cases i <;> simp)
  (by ext i; fin_cases i <;> simp) (fun h => by simpa using congrArg (fun x : V => x 0) h)

/-- Premisli: voziček na vodoravnih tleh, sila P naprej in trenje F nazaj.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#vozicek
besedilo: »Za voziček štejejo le sile **nanj**: tvoja sila naprej in trenje nazaj; če je tvoja večja, voziček pospeši.« -/
theorem vozicek (m g P a FN F : ℝ) (hm : 0 < m) (h : Tla m g P a FN F) : F < P ↔ 0 < a := by
  have := (tla.1 h).2
  simp only [Complex.ofReal_re] at this
  constructor
  · intro h; exact pos_of_mul_pos_right (by linarith) hm.le
  · intro h; nlinarith [mul_pos hm h]

example := vozicek 2 10 5 1 20 3 (by norm_num) (tla.2 (by norm_num))

/-! ## Razlaga 3 in 4: sile, trenje -/

/-- Normalna sila iz 2. zakona pravokotno na podlago: na klancu (tudi pri drsenju ali mirovanju) in v dvigalu s pospeškom a navzgor.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#normalna
besedilo: »Ni vedno enaka $mg$: na klancu je $F_N = mg\cos\alpha$, v dvigalu, ki pospešuje navzgor, $F_N = m(g + a)$.« -/
theorem normalna (m g : ℝ) : (∀ α a FN F, Klanec m g α a FN F → FN = m * g * cos α) ∧ (∀ a FN, FN - m * g = m * a → FN = m * (g + a)) ∧
    (0 < m → ∀ a, 0 < a → m * (g + a) ≠ m * g) :=
  ⟨fun _ _ _ _ h => (klanec.1 h).1, fun _ _ h => by linarith, fun hm a ha h => by nlinarith [mul_pos hm ha]⟩

example := (normalna 2 10).1 0 3 20 (-6) (klanec.2 (by norm_num))

/-- Lepenje na vodoravnih tleh, vodoravna sila potiskanja P: telo lahko miruje (a = 0, |F| ≤ k F_N) natanko tedaj, ko je |P| ≤ k F_N; tedaj je sila lepenja
natanko P in F_N = mg.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#lepenje
besedilo: »dokler telo ne drsi, je sila lepenja natanko tolikšna, kot je treba za ravnovesje, a največ $F_{l,\max} = k_l F_N$.« -/
theorem lepenje (m g k P : ℝ) : (∀ FN F, Tla m g P 0 FN F → F = P ∧ FN = m * g) ∧
    ((∃ FN F, Tla m g P 0 FN F ∧ |F| ≤ k * FN) ↔ |P| ≤ k * (m * g)) := by
  have e : ∀ FN F, Tla m g P 0 FN F → F = P ∧ FN = m * g := fun FN F h => by
    have := tla.1 h
    simp only [Complex.ofReal_re, Complex.ofReal_im] at this
    exact ⟨by linarith, by linarith⟩
  refine ⟨e, ?_, fun h => ⟨m * g, P, tla.2 (by simp), h⟩⟩
  rintro ⟨FN, F, h, hF⟩
  rwa [(e FN F h).1, (e FN F h).2] at hF

example := (lepenje 2 10 0.5 6).1 20 6 (tla.2 (by norm_num))

/-- Zaradi k_t < k_l je za premik (sila nad k_l F_N) potrebna večja sila kot za enakomerno drsenje (sila k_t F_N).
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#omara
besedilo: »običajno je $k_t < k_l$. Zato je težje premakniti omaro kot jo potem potiskati.« -/
theorem omara (m g kl kt P Q FN' : ℝ) (hm : 0 < m) (hg : 0 < g) (hk : kt < kl) (h1 : ¬∃ FN F, Tla m g P 0 FN F ∧ |F| ≤ kl * FN)
    (hP : 0 < P) (h2 : Tla m g Q 0 FN' (kt * FN')) : Q < P := by
  have a := h1
  rw [(lepenje m g kl P).2, not_le, abs_of_pos hP] at a
  have b := (lepenje m g kl Q).1 _ _ h2
  rw [← b.1, b.2]
  have : 0 < m * g := by positivity
  nlinarith

example := omara 1 10 0.5 0.4 6 4 10 (by norm_num) (by norm_num) (by norm_num)
  (by rw [(lepenje 1 10 0.5 6).2]; norm_num) (by norm_num) (tla.2 (by norm_num))

/-- Trditev o klancu (0 ≤ α < 90°): sila lepenja |F| ≤ k F_N, pri kateri telo miruje, obstaja natanko tedaj, ko je tan α ≤ k; v mirovanju je
F = mg sin α in F_N = mg cos α; pogoja sta enakovredna.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#klanec
besedilo: »**Trditev:** telo, ki miruje na klancu z naklonom $\alpha$, ostane v mirovanju natanko tedaj, ko je $\tan\alpha \le k_l$. *Dokaz:* v mirovanju je vsota sil nič, zato je vzdolž klanca $F_l = mg\sin\alpha$, pravokotno nanj $F_N = mg\cos\alpha$. Pogoj $F_l \le k_lF_N$ se glasi $mg\sin\alpha \le k_lmg\cos\alpha$, torej $\tan\alpha \le k_l$; pri $\tan\alpha > k_l$ telo zdrsne.« -/
theorem klanec_trditev (m g α k : ℝ) (hm : 0 < m) (hg : 0 < g) (h0 : 0 ≤ α) (h1 : α < π / 2) :
    ((∃ FN F, Klanec m g α 0 FN F ∧ |F| ≤ k * FN) ↔ tan α ≤ k) ∧
      (∀ FN F, Klanec m g α 0 FN F → F = m * g * sin α ∧ FN = m * g * cos α ∧ (F ≤ k * FN ↔ tan α ≤ k)) ∧
      (k < tan α → ¬∃ FN F, Klanec m g α 0 FN F ∧ |F| ≤ k * FN) := by
  have hc := cos_pos_of_mem_Ioo (x := α) ⟨by linarith [pi_pos], h1⟩
  have hmg : 0 < m * g := by positivity
  refine ⟨mirovanje hm hg h0 h1, fun FN F h => ?_, fun h => by rw [mirovanje hm hg h0 h1, not_le]; exact h⟩
  obtain ⟨e1, e2⟩ := klanec.1 h
  have e3 : F = m * g * sin α := by linarith
  refine ⟨e3, e1, ?_⟩
  rw [e1, e3, tan_eq_sin_div_cos, div_le_iff₀ hc, show k * (m * g * cos α) = m * g * (k * cos α) by ring]
  exact mul_le_mul_iff_right₀ hmg

example := (klanec_trditev 2 10 0 0.5 (by norm_num) (by norm_num) le_rfl (by positivity)).2.1 20 0 (klanec.2 (by norm_num))

/-! ## Razlaga 5: kroženje -/

/-- Pospešek pri enakomernem kroženju s polmerom r in hitrostjo v kaže proti središču (nasprotno od lege).
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#centripetalni
besedilo: »Telo ima **radialni (centripetalni) pospešek** proti središču:« -/
theorem centripetalni (r v t : ℝ) (hr : 0 < r) (hv : 0 < v) : ∃ c : ℝ, 0 < c ∧ deriv (deriv (lega r (v / r))) t = c • (0 - lega r (v / r) t) :=
  ⟨(v / r) ^ 2, by positivity, by rw [(lega_odvoda r (v / r)).2, zero_sub, Complex.real_smul]; push_cast; ring⟩

example := centripetalni 2 3 1 (by norm_num) (by norm_num)

/-- Velikost pospeška (drugi odvod lege) pri obodni hitrosti v = ωr.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#radialni
besedilo: »$$a_r = \frac{v^2}{r} = \omega^2 r.$$« -/
theorem radialni (r ω v t : ℝ) (hr : 0 < r) (hω : 0 ≤ ω) (hv : v = ‖deriv (lega r ω) t‖) :
    ‖deriv (deriv (lega r ω)) t‖ = v ^ 2 / r ∧ v ^ 2 / r = ω ^ 2 * r := by
  have n := lega_normi r ω t hr.le hω
  rw [hv, n.1, n.2]
  constructor <;> field_simp

example := radialni 2 3 _ 1 (by norm_num) (by norm_num) rfl

/-- Izpeljava: lega po komponentah, hitrost kot odvod, pravokotnost (skalarni produkt je 0), velikosti in drugi odvod.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#izpeljava
besedilo: »lega je $\vec{r}(t) = r(\cos\omega t, \sin\omega t)$. Odvod da hitrost $\vec{v} = r\omega(-\sin\omega t, \cos\omega t)$, ki je pravokotna na $\vec{r}$ in dolga $v = \omega r$; drugi odvod da $\vec{a} = -r\omega^2(\cos\omega t, \sin\omega t) = -\omega^2\vec{r}$. Pospešek torej kaže proti središču in je velik $\omega^2 r = v^2/r$.« -/
theorem izpeljava (r ω v t : ℝ) (hr : 0 < r) (hω : 0 ≤ ω) (hv : v = ω * r) : lega r ω t = (r : ℂ) * ⟨cos (ω * t), sin (ω * t)⟩ ∧
    deriv (lega r ω) t = ((r * ω : ℝ) : ℂ) * ⟨-sin (ω * t), cos (ω * t)⟩ ∧
    (deriv (lega r ω) t).re * (lega r ω t).re + (deriv (lega r ω) t).im * (lega r ω t).im = 0 ∧ ‖deriv (lega r ω) t‖ = v ∧
    deriv (deriv (lega r ω)) t = ((-(r * ω ^ 2) : ℝ) : ℂ) * ⟨cos (ω * t), sin (ω * t)⟩ ∧
    deriv (deriv (lega r ω)) t = -(ω : ℂ) ^ 2 * lega r ω t ∧ ‖deriv (deriv (lega r ω)) t‖ = ω ^ 2 * r ∧ ω ^ 2 * r = v ^ 2 / r := by
  have n := lega_normi r ω t hr.le hω
  have a := lega_odvoda r ω
  have k := lega_kart r ω t
  have d : deriv (lega r ω) t = ((r * ω : ℝ) : ℂ) * ⟨-sin (ω * t), cos (ω * t)⟩ := by
    rw [a.1]; simp only [k]
    apply Complex.ext <;> simp <;> ring
  refine ⟨k, d, ?_, by rw [n.1, hv], ?_, a.2 t, n.2, by rw [hv]; field_simp⟩
  · rw [d, k]; simp; ring
  · rw [a.2, k]; push_cast; ring

example := izpeljava 2 3 6 1 (by norm_num) (by norm_num) (by norm_num)

/-- Radialna sila: F = ma s pospeškom pri kroženju kaže proti središču in je velika mv²/r.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#radialna-sila
besedilo: »Po drugem zakonu mora vsota sil v radialni smeri kazati proti središču in biti $F_r = m v^2/r$.« -/
theorem radialna_sila (m r v t : ℝ) (F : ℂ) (hm : 0 < m) (hr : 0 < r) (hv : 0 < v) (hF : F = m * deriv (deriv (lega r (v / r))) t) :
    ‖F‖ = m * v ^ 2 / r ∧ ∃ c : ℝ, 0 < c ∧ F = c • (0 - lega r (v / r) t) := by
  obtain ⟨c, hc, e⟩ := centripetalni r v t hr hv
  constructor
  · rw [hF, norm_mul, (lega_normi r (v / r) t hr.le (by positivity)).2, Complex.norm_real, Real.norm_of_nonneg hm.le]; field_simp
  · refine ⟨m * c, by positivity, ?_⟩
    rw [hF, e, Complex.real_smul, Complex.real_smul]; push_cast; ring

example := radialna_sila 2 3 4 1 _ (by norm_num) (by norm_num) (by norm_num) rfl

/-- Premisli: kovanec kroži s ploščo, če lepenje F (vodoravno, |F| ≤ k mg) da njegov pospešek; to gre natanko tedaj, ko je mω²r ≤ k mg. Pri n-krat večjem ω
je potrebna sila n²-krat večja.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#kovanec
besedilo: »Potrebna sila $m\omega^2 r$ narašča s kvadratom kotne hitrosti; ko preseže največje lepenje $k_l mg$, kovanec zdrsne« -/
theorem kovanec (m g k r ω t : ℝ) (hm : 0 < m) (hr : 0 < r) (hω : 0 ≤ ω) : ((∃ F : ℂ, F = m * deriv (deriv (lega r ω)) t ∧ ‖F‖ ≤ k * (m * g)) ↔
      m * ω ^ 2 * r ≤ k * (m * g)) ∧ ∀ n : ℝ, m * (n * ω) ^ 2 * r = n ^ 2 * (m * ω ^ 2 * r) := by
  refine ⟨?_, fun n => by ring⟩
  have : ‖(m : ℂ) * deriv (deriv (lega r ω)) t‖ = m * ω ^ 2 * r := by
    rw [norm_mul, (lega_normi r ω t hr.le hω).2, Complex.norm_real, Real.norm_of_nonneg hm.le]; ring
  constructor
  · rintro ⟨F, rfl, h⟩; rwa [this] at h
  · intro h; exact ⟨_, rfl, by rwa [this]⟩

example := kovanec 1 10 0.5 0.1 2 1 (by norm_num) (by norm_num) (by norm_num)

/-! ## Razlaga 6: gravitacija -/

/-- Gravitacijska konstanta iz lekcije. -/
noncomputable def Gk : ℝ := 6.674 * 10 ^ (-11 : ℤ)
/-- Masa Zemlje iz lekcije. -/
noncomputable def MZ : ℝ := 5.972 * 10 ^ (24 : ℕ)

/-- pomozno -/
theorem gm : Gk * MZ = 3.9857128 * 10 ^ (14 : ℕ) := by unfold Gk MZ; norm_num

/-- Gravitacijski zakon: sili na telesi v P in Q sta veliki G m₁m₂/r², nasprotni in kažeta druga proti drugi.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#gravitacija
besedilo: »$$F = G\frac{m_1 m_2}{r^2}, \qquad G = 6{,}674 \cdot 10^{-11}\,\mathrm{N\,m^2/kg^2}.$$« -/
theorem gravitacija (m₁ m₂ r : ℝ) (P Q : V) (h1 : 0 < m₁) (h2 : 0 < m₂) (hr : r = ‖Q - P‖) (h : P ≠ Q) :
    ‖grav Gk m₁ m₂ P Q‖ = Gk * (m₁ * m₂ / r ^ 2) ∧ Gk = 6.674 * 10 ^ (-11 : ℤ) ∧ grav Gk m₂ m₁ Q P = -grav Gk m₁ m₂ P Q ∧
      ∃ c : ℝ, 0 < c ∧ grav Gk m₁ m₂ P Q = c • (Q - P) := by
  have hG : 0 < Gk := by unfold Gk; norm_num
  have h0 : 0 < ‖Q - P‖ := norm_pos_iff.2 (sub_ne_zero.2 h.symm)
  refine ⟨by rw [grav_norma _ _ _ _ _ h (by positivity), hr]; ring, rfl, ?_, Gk * m₁ * m₂ / ‖Q - P‖ ^ 2 * (1 / ‖Q - P‖), by positivity, ?_⟩
  · rw [grav, grav, norm_sub_rev P Q, ← neg_sub Q P, smul_neg, smul_neg, show Gk * m₂ * m₁ = Gk * m₁ * m₂ by ring]
  · rw [grav, smul_smul]

example := gravitacija 1 2 _ (WithLp.toLp 2 (![1, 0, 0])) (WithLp.toLp 2 (![3, 0, 0])) (by norm_num) (by norm_num) rfl
  (fun h => by simpa using congrArg (fun x : V => x 0) h)

/-- Težni pospešek ob površju: iz teža = gravitacijska sila sledi g = GM/R² (za vsako maso m telesa), z maso in polmerom (6371 km) Zemlje ≈ 9,8.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#tezni-pospesek
besedilo: »teža (če zanemarimo vrtenje Zemlje) gravitacijska sila: $mg = G\frac{mM_Z}{R_Z^2}$, zato $g = GM_Z/R_Z^2 \approx 9{,}8\,\mathrm{m/s^2}$.« -/
theorem tezni_pospesek (m g R : ℝ) (hm : 0 < m) (h : m * g = Gk * (m * MZ / R ^ 2)) (hR : R = 6371 * 1000) :
    g = Gk * MZ / R ^ 2 ∧ |g - 9.8| < 0.05 := by
  have e : g = Gk * MZ / R ^ 2 := by
    refine mul_left_cancel₀ hm.ne' ?_
    rw [h]; ring
  refine ⟨e, ?_⟩
  rw [e, gm, hR, abs_lt]; norm_num

example := tezni_pospesek 1 (Gk * MZ / (6371 * 1000) ^ 2) _ one_pos (by ring) rfl

/-- Z razdaljo n·r od središča je g n²-krat manjši.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#tezni-visina
besedilo: »Z višino $g$ pojema s kvadratom razdalje od središča.« -/
theorem tezni_visina (G M r n : ℝ) : G * M / (n * r) ^ 2 = G * M / r ^ 2 / n ^ 2 := by rw [mul_pow, div_div, mul_comm (n ^ 2)]

/-- Krožni tir: enačba sil na krožnici je pri v > 0 enakovredna v = √(GM/r).
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#krozni-tir
besedilo: »$$G\frac{mM}{r^2} = m\frac{v^2}{r} \quad\Rightarrow\quad v = \sqrt{\frac{GM}{r}},$$« -/
theorem krozni_tir (G M m r v : ℝ) (hGM : 0 < G * M) (hm : 0 < m) (hr : 0 < r) (hv : 0 < v) :
    (G * (m * M / r ^ 2) = m * (v ^ 2 / r) ↔ v = √(G * M / r)) ∧ (Tir G M m r v (2 * π * r / v) ↔ v = √(G * M / r)) := by
  have e := tir_iff (v := v) (T := 2 * π * r / v) hGM hm hr
  have f := tir (G := G) (M := M) (v := v) (T := 2 * π * r / v) hm hr
  simp only [and_true, true_and, hv] at e f
  exact ⟨by rw [← e, f, mul_div_assoc', mul_assoc], e⟩

example := krozni_tir 1 4 1 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Tretji Keplerjev zakon za krožni tir.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#kepler
besedilo: »$$T^2 = \frac{4\pi^2}{GM}\,r^3.$$« -/
theorem kepler3 (G M m r v T : ℝ) (hGM : 0 < G * M) (hm : 0 < m) (hr : 0 < r) (h : Tir G M m r v T) : T ^ 2 = 4 * π ^ 2 / (G * M) * r ^ 3 :=
  (kepler hGM hm hr h).2

example := kepler3 1 4 3 1 2 (2 * π * 1 / 2) (by norm_num) (by norm_num) (by norm_num) ((tir_iff (by norm_num) (by norm_num) (by norm_num)).2 ⟨by
  rw [show (1 * 4 / 1 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)], rfl⟩)

/-- Iz T = 2πr/v; satelita z različnima masama na istem tiru imata enako hitrost in obhodni čas.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#kepler-masa
besedilo: »Druga enačba sledi iz $T = 2\pi r/v$ in je tretji Keplerjev zakon za krožne tire. Masa satelita se pokrajša, zato vsa telesa na isti višini krožijo z enako hitrostjo.« -/
theorem kepler_masa (G M m m' r v v' T T' : ℝ) (hGM : 0 < G * M) (hm : 0 < m) (hm' : 0 < m') (hr : 0 < r) (h : Tir G M m r v T)
    (h' : Tir G M m' r v' T') : T = 2 * π * r / v ∧ T ^ 2 = 4 * π ^ 2 / (G * M) * r ^ 3 ∧ v = v' ∧ T = T' := by
  have a := (tir_iff hGM hm hr).1 h
  have b := (tir_iff hGM hm' hr).1 h'
  have : v = v' := by rw [a.1, b.1]
  exact ⟨a.2, (kepler hGM hm hr h).2, this, by rw [a.2, b.2, this]⟩

/-- Tir z v = 2 pri GM = 4, r = 1.
pomozno -/
theorem tir_zgled (m : ℝ) (hm : 0 < m) : Tir 1 4 m 1 2 (2 * π * 1 / 2) :=
  (tir_iff (by norm_num) hm (by norm_num)).2 ⟨by rw [show (1 * 4 / 1 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)], rfl⟩

example := kepler_masa 1 4 1 3 1 2 2 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (tir_zgled 1 (by norm_num)) (tir_zgled 3 (by norm_num))

/-! ## Primer 1: zaboj -/

/-- Primer 1, obrazec: vodoravna vleka F, zaboj drsi s trenjem k F_N.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#primer1-obrazec
besedilo: »$F_N = mg$, $F_{tr} = k_t F_N$, $\sum F_x = F - F_{tr} = ma$« -/
theorem primer1_obrazec (m g F k a FN Ft : ℝ) (h : Tla m g F a FN Ft) (hk : Ft = k * FN) : FN = m * g ∧ Ft = k * (m * g) ∧ F - Ft = m * a := by
  have := tla.1 h
  simp only [Complex.ofReal_re, Complex.ofReal_im, sub_zero] at this
  exact ⟨this.1, by rw [hk, this.1], this.2.symm⟩

/-- pomozno -/
theorem p1 {a FN Ft : ℝ} : (Tla 10 9.81 (50 : ℝ) a FN Ft ∧ Ft = 0.3 * FN) ↔ a = 2.057 ∧ FN = 98.1 ∧ Ft = 29.43 := by
  constructor
  · rintro ⟨h, hk⟩
    have := primer1_obrazec _ _ _ _ _ _ _ h hk
    refine ⟨by linarith [this.2.1, this.2.2], by linarith [this.1], by linarith [this.2.1]⟩
  · rintro ⟨rfl, rfl, rfl⟩
    exact ⟨tla.2 (by norm_num), by norm_num⟩

example := primer1_obrazec 10 9.81 (50 : ℝ) 0.3 2.057 98.1 29.43 ((p1.2 ⟨rfl, rfl, rfl⟩).1) (by norm_num)

/-- Primer 1, korak 1.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#primer1-normalna
besedilo: »$F_N = mg = 10\,\mathrm{kg} \cdot 9{,}81\,\mathrm{m/s^2} = 98{,}1\,\mathrm{N}$.« -/
theorem primer1_normalna (a FN Ft : ℝ) (h : Tla 10 9.81 (50 : ℝ) a FN Ft) : FN = 10 * 9.81 ∧ (10 * 9.81 : ℝ) = 98.1 := by
  have := tla.1 h
  simp only [Complex.ofReal_im, sub_zero] at this
  exact ⟨this.1, by norm_num⟩

example := primer1_normalna _ _ _ ((p1.2 ⟨rfl, rfl, rfl⟩).1)

/-- Primer 1, korak 2 (natančno 29,43 N).
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#primer1-trenje
besedilo: »$F_{tr} = 0{,}30 \cdot 98{,}1\,\mathrm{N} \approx 29{,}4\,\mathrm{N}$.« -/
theorem primer1_trenje (a FN Ft : ℝ) (h : Tla 10 9.81 (50 : ℝ) a FN Ft) (hk : Ft = 0.3 * FN) : Ft = 0.3 * 98.1 ∧ |Ft - 29.4| < 0.05 := by
  rw [(p1.1 ⟨h, hk⟩).2.2, abs_lt]; norm_num

example := primer1_trenje _ _ _ ((p1.2 ⟨rfl, rfl, rfl⟩).1) (by norm_num)

/-- Primer 1, korak 3 (natančno 20,57 N).
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#primer1-rezultanta
besedilo: »$ma = 50\,\mathrm{N} - 29{,}4\,\mathrm{N} = 20{,}6\,\mathrm{N}$.« -/
theorem primer1_rezultanta (a FN Ft : ℝ) (h : Tla 10 9.81 (50 : ℝ) a FN Ft) (hk : Ft = 0.3 * FN) :
    10 * a = 50 - Ft ∧ (50 - 29.4 : ℝ) = 20.6 ∧ |10 * a - 20.6| < 0.05 := by
  rw [(p1.1 ⟨h, hk⟩).2.2, (p1.1 ⟨h, hk⟩).1, abs_lt]; norm_num

example := primer1_rezultanta _ _ _ ((p1.2 ⟨rfl, rfl, rfl⟩).1) (by norm_num)

/-- Primer 1, korak 4.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#primer1-pospesek
besedilo: »$a = 20{,}6\,\mathrm{N} / 10\,\mathrm{kg} \approx 2{,}06\,\mathrm{m/s^2}$.« -/
theorem primer1_pospesek (a FN Ft : ℝ) (h : Tla 10 9.81 (50 : ℝ) a FN Ft) (hk : Ft = 0.3 * FN) :
    (20.6 / 10 : ℝ) = 2.06 ∧ |a - 2.06| < 0.005 := by
  rw [(p1.1 ⟨h, hk⟩).1, abs_lt]; norm_num

example := primer1_pospesek _ _ _ ((p1.2 ⟨rfl, rfl, rfl⟩).1) (by norm_num)

/-! ## Primer 2: klada na klancu -/

/-- pomozno -/
theorem koti30 : sin (st 30) = 1 / 2 ∧ cos (st 30) = √3 / 2 ∧ 0 ≤ st 30 ∧ st 30 < π / 2 := by
  have e : st 30 = π / 6 := by unfold st; ring
  have := pi_pos
  rw [e]; exact ⟨sin_pi_div_six, cos_pi_div_six, by positivity, by linarith⟩

/-- Primer 2, obrazec: pogoj zdrsa in pospešek drseče klade s trenjem k_t F_N, hitrost po poti s.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#primer2-obrazec
besedilo: »Zdrsne, če $\tan\alpha > k_l$. Vzdolž klanca: $ma = mg\sin\alpha - k_t\,mg\cos\alpha$, torej $a = g(\sin\alpha - k_t\cos\alpha)$; $v^2 = v_0^2 + 2as$« -/
theorem primer2_obrazec (m g α kl kt : ℝ) (hm : 0 < m) (hg : 0 < g) (h0 : 0 ≤ α) (h1 : α < π / 2) :
    ((¬∃ FN F, Klanec m g α 0 FN F ∧ |F| ≤ kl * FN) ↔ tan α > kl) ∧
      (∀ a FN, Klanec m g α a FN (kt * FN) → m * a = m * g * sin α - kt * (m * g * cos α) ∧ a = g * (sin α - kt * cos α)) ∧
      ∀ a v₀ s v, Premo a v₀ s v → ∀ t, v t ^ 2 = v₀ ^ 2 + 2 * a * s t := by
  refine ⟨by rw [mirovanje hm hg h0 h1, not_le], fun a FN h => ?_, fun a v₀ s v h t => (premo h t).1⟩
  obtain ⟨e1, e2⟩ := klanec.1 h
  rw [e1] at e2
  exact ⟨e2, mul_left_cancel₀ hm.ne' (by rw [e2]; ring)⟩

example := (primer2_obrazec 1 10 0 0.5 0 (by norm_num) (by norm_num) le_rfl (by positivity)).2.1 0 10 (klanec.2 (by norm_num))

/-- Primer 2, korak 1.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#primer2-zdrsne
besedilo: »$\tan 30^\circ \approx 0{,}577 > 0{,}25$, zato lepenje klade ne more zadržati: klada zdrsne.« -/
theorem primer2_zdrsne : |tan (st 30) - 0.577| < 0.0005 ∧ 0.25 < tan (st 30) ∧ ¬∃ FN F, Klanec 5 9.81 (st 30) 0 FN F ∧ |F| ≤ 0.25 * FN := by
  obtain ⟨hs, hc, h0, h1⟩ := koti30
  have k := kor3
  have e : tan (st 30) = √3 / 3 := by
    rw [tan_eq_sin_div_cos, hs, hc]
    have := Real.sq_sqrt (show (0 : ℝ) ≤ 3 by norm_num)
    field_simp; linarith
  have b : 0.25 < tan (st 30) := by rw [e]; linarith
  refine ⟨?_, b, by rw [mirovanje (by norm_num) (by norm_num) h0 h1, not_le]; exact b⟩
  rw [e, abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem p2 {a FN : ℝ} : Klanec 5 9.81 (st 30) a FN (0.2 * FN) ↔ FN = 49.05 * (√3 / 2) ∧ a = 4.905 - 0.981 * √3 := by
  rw [klanec, koti30.1, koti30.2.1]
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨by linarith, by rw [h1] at h2; linarith⟩
  · rintro ⟨rfl, rfl⟩
    constructor <;> ring

/-- Primer 2, korak 2: komponenta teže vzdolž klanca.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#primer2-vzdolz
besedilo: »$mg\sin\alpha = 5{,}0 \cdot 9{,}81 \cdot 0{,}5\,\mathrm{N} \approx 24{,}5\,\mathrm{N}$.« -/
theorem primer2_vzdolz : 5 * 9.81 * sin (st 30) = 5 * 9.81 * 0.5 ∧ |(5 * 9.81 * 0.5 : ℝ) - 24.5| < 0.05 := by
  rw [koti30.1, abs_lt]; norm_num

/-- Primer 2, korak 3: normalna sila in trenje iz 2. zakona ter zaokrožena računa.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#primer2-normalna
besedilo: »normalna sila $F_N = mg\cos\alpha = 5{,}0 \cdot 9{,}81 \cdot 0{,}866\,\mathrm{N} \approx 42{,}5\,\mathrm{N}$; trenje $F_{tr} = 0{,}20 \cdot 42{,}5\,\mathrm{N} \approx 8{,}50\,\mathrm{N}$.« -/
theorem primer2_normalna (a FN Ft : ℝ) (h : Klanec 5 9.81 (st 30) a FN Ft) (hk : Ft = 0.2 * FN) : FN = 5 * 9.81 * cos (st 30) ∧
    |cos (st 30) - 0.866| < 0.0005 ∧ |(5 * 9.81 * 0.866 : ℝ) - 42.5| < 0.05 ∧ |FN - 42.5| < 0.05 ∧ (0.2 * 42.5 : ℝ) = 8.5 ∧ |Ft - 8.5| < 0.005 := by
  subst hk
  have k := kor3
  have e := (p2.1 h).1
  refine ⟨(klanec.1 h).1, ?_, by rw [abs_lt]; norm_num, ?_, by norm_num, ?_⟩
  · rw [koti30.2.1, abs_lt]; constructor <;> linarith
  · rw [e, abs_lt]; constructor <;> linarith
  · rw [e, abs_lt]; constructor <;> linarith

example := primer2_normalna _ _ _ (p2.2 ⟨rfl, rfl⟩) rfl

/-- Primer 2, korak 4: rezultanta ma na desetinko, pospešek z nezaokroženimi vrednostmi 3,206.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#primer2-pospesek
besedilo: »Rezultanta vzdolž klanca: $24{,}5\,\mathrm{N} - 8{,}50\,\mathrm{N} \approx 16{,}0\,\mathrm{N}$, pospešek $a = 16{,}0\,\mathrm{N} / 5{,}0\,\mathrm{kg} \approx 3{,}21\,\mathrm{m/s^2}$ (z nezaokroženimi vmesnimi vrednostmi).« -/
theorem primer2_pospesek (a FN : ℝ) (h : Klanec 5 9.81 (st 30) a FN (0.2 * FN)) : 5 * a = 5 * 9.81 * sin (st 30) - 0.2 * FN ∧
    (24.5 - 8.5 : ℝ) = 16 ∧ |5 * a - 16| < 0.05 ∧ a = 5 * a / 5 ∧ |a - 3.21| < 0.005 := by
  have k := kor3
  refine ⟨(klanec.1 h).2, by norm_num, ?_, by ring, ?_⟩ <;> rw [(p2.1 h).2, abs_lt] <;> constructor <;> linarith

example := primer2_pospesek _ _ (p2.2 ⟨rfl, rfl⟩)

/-- Primer 2, korak 5: hitrost ob času t, ko je klada iz mirovanja zdrsnila 2,0 m.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#primer2-hitrost
besedilo: »$v = \sqrt{2as} = \sqrt{2 \cdot 3{,}21\,\mathrm{m/s^2} \cdot 2{,}0\,\mathrm{m}} \approx 3{,}58\,\mathrm{m/s}$.« -/
theorem primer2_hitrost (a FN t : ℝ) (s v : ℝ → ℝ) (h : Klanec 5 9.81 (st 30) a FN (0.2 * FN)) (hs : Premo a 0 s v) (ht : 0 ≤ t) (h2 : s t = 2) :
    v t = √(2 * a * s t) ∧ |√(2 * 3.21 * 2) - 3.58| < 0.005 ∧ |v t - 3.58| < 0.005 := by
  have k := kor3
  have ha := (p2.1 h).2
  have e : v t = √(2 * a * s t) := by
    have := premo hs t
    rw [show 2 * a * s t = v t ^ 2 by rw [this.1]; ring, Real.sqrt_sq]
    rw [this.2, ha, zero_add]; exact mul_nonneg (by linarith) ht
  refine ⟨e, kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num), ?_⟩
  rw [e, h2, ha]
  exact kor _ _ _ (by norm_num) (by norm_num) (by norm_num; linarith) (by norm_num; linarith)

/-- pomozno -/
theorem p2t (a h : ℝ) (ha : 0 < a) (hh : 0 ≤ h) : 0 * √(2 * h / a) + a * √(2 * h / a) ^ 2 / 2 = h := by
  rw [Real.sq_sqrt (by positivity)]; field_simp; ring

example := primer2_hitrost _ _ (√(2 * 2 / (4.905 - 0.981 * √3))) _ _ (p2.2 ⟨rfl, rfl⟩) (premo_zgled _ 0) (by positivity)
  (p2t _ 2 (by have := kor3; linarith) (by norm_num))

/-! ## Primer 3: geostacionarni satelit -/

/-- pomozno -/
theorem kub (x a e : ℝ) (h0 : 0 < a - e) (h : 0 < e) (h2 : (a - e) ^ 3 < x) (h3 : x < (a + e) ^ 3) : |x ^ (1 / 3 : ℝ) - a| < e := by
  have hx : 0 < x := (by positivity : (0 : ℝ) < (a - e) ^ 3).trans h2
  have k : (x ^ (1 / 3 : ℝ)) ^ 3 = x := by rw [← Real.rpow_natCast, ← Real.rpow_mul hx.le]; norm_num
  have p : 0 < x ^ (1 / 3 : ℝ) := by positivity
  rw [abs_lt]
  constructor
  · have := lt_of_pow_lt_pow_left₀ 3 p.le (h2.trans_eq k.symm); linarith
  · have := lt_of_pow_lt_pow_left₀ 3 (by linarith) (k.trans_lt h3); linarith

/-- pomozno -/
theorem kub_iff {r x : ℝ} (hr : 0 < r) (hx : 0 < x) : r ^ 3 = x ↔ r = x ^ (1 / 3 : ℝ) := by
  constructor
  · rintro rfl; rw [← Real.rpow_natCast, ← Real.rpow_mul hr.le]; norm_num
  · rintro rfl; rw [← Real.rpow_natCast, ← Real.rpow_mul hx.le]; norm_num

/-- Obzorje: opazovalec na površju krogle s polmerom R pri kotu φ od smeri satelita (na realni osi pri r > R). Satelit je nad obzorjem, kadar zveznica S − O z
navpičnico O oklepa skalarni produkt ≥ 0.
pomozno -/
theorem obzorje (R r φ : ℝ) (hr : 0 < r) :
    0 ≤ (((r : ℂ) - R * ⟨cos φ, sin φ⟩).re * cos φ + ((r : ℂ) - R * ⟨cos φ, sin φ⟩).im * sin φ) ↔ R / r ≤ cos φ := by
  have q := sin_sq_add_cos_sq φ
  have e : (((r : ℂ) - R * ⟨cos φ, sin φ⟩).re * cos φ + ((r : ℂ) - R * ⟨cos φ, sin φ⟩).im * sin φ) = r * cos φ - R := by
    simp only [Complex.sub_re, Complex.sub_im, Complex.re_ofReal_mul, Complex.im_ofReal_mul, Complex.ofReal_re, Complex.ofReal_im]
    linear_combination (-R) * q
  rw [e, div_le_iff₀ hr]; constructor <;> intro h <;> linarith

/-- Primer 3, obrazec: iz 2. zakona z gravitacijo in ω = 2π/T sledi polmer tira; satelit je nad obzorjem (0 ≤ φ ≤ 90°) natanko do kota s kosinusom R/r.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#primer3-obrazec
besedilo: »$G\dfrac{mM_Z}{r^2} = m\omega^2 r$, $\omega = \dfrac{2\pi}{T}$ $\Rightarrow$ $r = \sqrt[3]{\dfrac{GM_Z T^2}{4\pi^2}}$, $v = \dfrac{2\pi r}{T}$; $\cos\varphi_{\max} = \dfrac{R_Z}{r}$« -/
theorem primer3_obrazec (G M m r T ω R : ℝ) (hGM : 0 < G * M) (hm : 0 < m) (hr : 0 < r) (hT : 0 < T) (hω : ω = 2 * π / T) (hR : 0 < R) (hRr : R ≤ r) :
    (G * (m * M / r ^ 2) = m * ω ^ 2 * r ↔ r = (G * M * T ^ 2 / (4 * π ^ 2)) ^ (1 / 3 : ℝ)) ∧ ω * r = 2 * π * r / T ∧
      cos (arccos (R / r)) = R / r ∧ ∀ φ ∈ Set.Icc 0 (π / 2),
        (0 ≤ (((r : ℂ) - R * ⟨cos φ, sin φ⟩).re * cos φ + ((r : ℂ) - R * ⟨cos φ, sin φ⟩).im * sin φ) ↔ φ ≤ arccos (R / r)) := by
  have hp := pi_pos
  have h1 : R / r ≤ 1 := (div_le_one hr).2 hRr
  have h2 : 0 < R / r := by positivity
  refine ⟨?_, by rw [hω]; ring, cos_arccos (by linarith) h1, fun φ hφ => ?_⟩
  · rw [← kub_iff hr (by positivity), hω, eq_div_iff (by positivity)]
    constructor <;> intro h
    · field_simp at h; linarith
    · field_simp; linarith
  · rw [obzorje R r φ hr]
    constructor
    · intro h; rw [← arccos_cos hφ.1 (by linarith [hφ.2])]; exact arccos_le_arccos h
    · intro h
      have := cos_le_cos_of_nonneg_of_le_pi hφ.1 (arccos_le_pi _) h
      rwa [cos_arccos (by linarith) h1] at this

example := (primer3_obrazec 1 1 1 2 1 _ 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl (by norm_num) (by norm_num)).2.2.2 0 ⟨le_rfl, by positivity⟩

/-- Primer 3, korak 2.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#primer3-gm
besedilo: »$GM_Z = 6{,}674 \cdot 10^{-11} \cdot 5{,}972 \cdot 10^{24}\,\mathrm{m^3/s^2} \approx 3{,}986 \cdot 10^{14}\,\mathrm{m^3/s^2}$.« -/
theorem primer3_gm : Gk * MZ = 6.674 * 10 ^ (-11 : ℤ) * (5.972 * 10 ^ (24 : ℕ)) ∧ |Gk * MZ - 3.986 * 10 ^ (14 : ℕ)| < 0.0005 * 10 ^ (14 : ℕ) := by
  refine ⟨rfl, ?_⟩
  rw [gm, abs_lt]; norm_num

/-- Primer 3, korak 3: račun z zaokroženim GM.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#primer3-kub
besedilo: »$r^3 = \dfrac{3{,}986 \cdot 10^{14} \cdot (86\,164)^2}{4\pi^2}\,\mathrm{m^3} \approx 7{,}496 \cdot 10^{22}\,\mathrm{m^3}$.« -/
theorem primer3_kub : |3.986 * 10 ^ (14 : ℕ) * (86164 : ℝ) ^ 2 / (4 * π ^ 2) - 7.496 * 10 ^ (22 : ℕ)| < 0.0005 * 10 ^ (22 : ℕ) := by
  have p := pi_kv
  have h : 0 < 4 * π ^ 2 := by positivity
  rw [abs_lt]
  constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ h]; norm_num; linarith
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ h]; norm_num; linarith

/-- Primer 3, korak 4: kubični koren zaokrožene vrednosti in polmer iz obrazca z nezaokroženimi podatki, oba na štiri mesta.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#primer3-polmer
besedilo: »$r = \sqrt[3]{7{,}496 \cdot 10^{22}}\,\mathrm{m} \approx 4{,}216 \cdot 10^{7}\,\mathrm{m} \approx 42\,160\,\mathrm{km}$.« -/
theorem primer3_polmer : |(7.496 * 10 ^ (22 : ℕ) : ℝ) ^ (1 / 3 : ℝ) - 4.216 * 10 ^ (7 : ℕ)| < 0.0005 * 10 ^ (7 : ℕ) ∧
    |(Gk * MZ * 86164 ^ 2 / (4 * π ^ 2)) ^ (1 / 3 : ℝ) - 4.216 * 10 ^ (7 : ℕ)| < 0.0005 * 10 ^ (7 : ℕ) ∧ (4.216 * 10 ^ (7 : ℕ) : ℝ) = 42160 * 1000 := by
  have p := pi_kv
  have h : 0 < 4 * π ^ 2 := by positivity
  refine ⟨kub _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num), kub _ _ _ (by norm_num) (by norm_num) ?_ ?_, by norm_num⟩
  · rw [lt_div_iff₀ h, gm]; norm_num; linarith
  · rw [div_lt_iff₀ h, gm]; norm_num; linarith

/-- pomozno -/
theorem p3 : |(Gk * MZ * 86164 ^ 2 / (4 * π ^ 2)) ^ (1 / 3 : ℝ) - 4.2163 * 10 ^ (7 : ℕ)| < 0.00015 * 10 ^ (7 : ℕ) := by
  have p := pi_kv
  have h : 0 < 4 * π ^ 2 := by positivity
  refine kub _ _ _ (by norm_num) (by norm_num) ?_ ?_
  · rw [lt_div_iff₀ h, gm]; norm_num; linarith
  · rw [div_lt_iff₀ h, gm]; norm_num; linarith

/-- Primer 3, korak 5 (na desetice kilometrov): z zaokroženim polmerom in z r iz obrazca.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#primer3-visina
besedilo: »$h = 42\,160\,\mathrm{km} - 6371\,\mathrm{km} \approx 35\,790\,\mathrm{km}$.« -/
theorem primer3_visina : |(42160 - 6371 : ℝ) - 35790| < 5 ∧ |((Gk * MZ * 86164 ^ 2 / (4 * π ^ 2)) ^ (1 / 3 : ℝ) - 6371 * 1000) / 1000 - 35790| < 5 := by
  have := abs_lt.1 p3
  refine ⟨by rw [abs_lt]; norm_num, ?_⟩
  rw [abs_lt]; constructor <;> norm_num at this ⊢ <;> linarith

/-- Primer 3, korak 6: v = 2πr/T in preizkus s √(GM/r).
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#primer3-hitrost
besedilo: »$v = \dfrac{2\pi \cdot 4{,}216 \cdot 10^7\,\mathrm{m}}{86\,164\,\mathrm{s}} \approx 3{,}07 \cdot 10^3\,\mathrm{m/s}$. Preizkus: $\sqrt{GM_Z/r} = \sqrt{3{,}986 \cdot 10^{14} / 4{,}216 \cdot 10^7}\,\mathrm{m/s} \approx 3{,}07 \cdot 10^3\,\mathrm{m/s}$.« -/
theorem primer3_hitrost : |2 * π * (4.216 * 10 ^ (7 : ℕ)) / 86164 - 3.07 * 10 ^ (3 : ℕ)| < 0.005 * 10 ^ (3 : ℕ) ∧
    |√(3.986 * 10 ^ (14 : ℕ) / (4.216 * 10 ^ (7 : ℕ))) - 3.07 * 10 ^ (3 : ℕ)| < 0.005 * 10 ^ (3 : ℕ) := by
  have p := pi_meji
  refine ⟨?_, kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩
  rw [abs_lt]; constructor <;> norm_num <;> linarith

/-- Primer 3, korak 7: v mejni legi je zveznica pravokotna na polmer do opazovalca natanko tedaj, ko je cos φ = R/r; vrednost.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#primer3-obzorje
besedilo: »Satelit je ravno na obzorju, ko je zveznica opazovalec–satelit tangenta na Zemljo, torej pravokotna na polmer do opazovalca. V pravokotnem trikotniku središče–opazovalec–satelit je $\cos\varphi_{\max} = R_Z/r = 6371/42\,160 \approx 0{,}1511$.« -/
theorem primer3_obzorje (R r φ : ℝ) (hr : 0 < r) :
    (((r : ℂ) - R * ⟨cos φ, sin φ⟩).re * cos φ + ((r : ℂ) - R * ⟨cos φ, sin φ⟩).im * sin φ = 0 ↔ cos φ = R / r) ∧
      |(6371 / 42160 : ℝ) - 0.1511| < 0.00005 := by
  have q := sin_sq_add_cos_sq φ
  constructor
  · rw [eq_div_iff hr.ne']
    simp only [Complex.sub_re, Complex.sub_im, Complex.re_ofReal_mul, Complex.im_ofReal_mul, Complex.ofReal_re, Complex.ofReal_im]
    constructor <;> intro h
    · linear_combination h + R * q
    · linear_combination h - R * q
  · rw [abs_lt]; norm_num

example := primer3_obzorje 1 2 0 (by norm_num)

/-- Primer 3, korak 8 (v stopinjah).
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#primer3-kot
besedilo: »$\varphi_{\max} = \arccos 0{,}1511 \approx 81{,}3^\circ$.« -/
theorem primer3_kot : |arccos 0.1511 * 180 / π - 81.3| < 0.05 := by
  have p := pi_meji
  have hp := pi_pos
  have a : cos (st 81.35) < 0.1511 := by
    rw [show st 81.35 = π / 2 - 8.65 * π / 180 by unfold st; ring, cos_pi_div_two_sub]
    have := sin_lt (x := 8.65 * π / 180) (by positivity)
    linarith
  have b : 0.1511 < cos (st 81.25) := by
    rw [show st 81.25 = π / 2 - 8.75 * π / 180 by unfold st; ring, cos_pi_div_two_sub]
    have := sin_gt_sub_cube (x := 8.75 * π / 180) (by positivity)
    have k : (8.75 * π / 180) ^ 3 < 0.0036 := by
      calc (8.75 * π / 180) ^ 3 < 0.1528 ^ 3 := pow_lt_pow_left₀ (by linarith) (by positivity) (by norm_num)
        _ < 0.0036 := by norm_num
    linarith
  have a' : arccos 0.1511 < st 81.35 := by
    rw [← arccos_cos (x := st 81.35) (by unfold st; positivity) (by unfold st; linarith)]
    exact arccos_lt_arccos (neg_one_le_cos _) a (by norm_num)
  have b' : st 81.25 < arccos 0.1511 := by
    rw [← arccos_cos (x := st 81.25) (by unfold st; positivity) (by unfold st; linarith)]
    exact arccos_lt_arccos (by norm_num) b (cos_le_one _)
  unfold st at a' b'
  rw [abs_lt]
  constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ hp]; linarith
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ hp]; linarith

/-- Geostacionarni tir obstaja.
pomozno -/
theorem geo_zgled (m : ℝ) (hm : 0 < m) : Tir Gk MZ m ((Gk * MZ * 86164 ^ 2 / (4 * π ^ 2)) ^ (1 / 3 : ℝ))
    √(Gk * MZ / (Gk * MZ * 86164 ^ 2 / (4 * π ^ 2)) ^ (1 / 3 : ℝ)) 86164 := by
  have hG : 0 < Gk * MZ := by rw [gm]; norm_num
  have hp := pi_pos
  have hr : 0 < (Gk * MZ * 86164 ^ 2 / (4 * π ^ 2)) ^ (1 / 3 : ℝ) := by positivity
  have k := (kub_iff hr (by positivity)).2 rfl
  generalize (Gk * MZ * 86164 ^ 2 / (4 * π ^ 2)) ^ (1 / 3 : ℝ) = r at *
  have h1 := (tir_iff (T := 2 * π * r / √(Gk * MZ / r)) hG hm hr).2 ⟨rfl, rfl⟩
  have h2 := (kepler hG hm hr h1).2
  rw [k] at h2
  have h3 : (2 * π * r / √(Gk * MZ / r)) ^ 2 = 86164 ^ 2 := by rw [h2]; field_simp; exact div_self hG.ne'
  have h4 : 2 * π * r / √(Gk * MZ / r) = 86164 := (sq_eq_sq₀ (by positivity) (by norm_num)).1 h3
  rwa [h4] at h1

/-- Primer 3, odgovor: satelit poljubne mase m na krožnem tiru (2. zakon z gravitacijo Zemlje) z obhodnim časom 86 164 s.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#primer3-odgovor
besedilo: »tir ima polmer približno $42\,160\,\mathrm{km}$, satelit je približno $35\,790\,\mathrm{km}$ nad površjem in se giblje s hitrostjo približno $3{,}07\,\mathrm{km/s}$« -/
theorem primer3_odgovor (m r v : ℝ) (hm : 0 < m) (hr : 0 < r) (h : Tir Gk MZ m r v 86164) :
    |r / 1000 - 42160| < 5 ∧ |(r - 6371 * 1000) / 1000 - 35790| < 5 ∧ |v / 1000 - 3.07| < 0.005 := by
  have hG : 0 < Gk * MZ := by rw [gm]; norm_num
  have k := (kepler hG hm hr h).2
  have p := pi_meji
  have hp := pi_pos
  have e : r = (Gk * MZ * 86164 ^ 2 / (4 * π ^ 2)) ^ (1 / 3 : ℝ) := by
    rw [← kub_iff hr (by positivity), k]; field_simp; exact (div_self hG.ne').symm
  have b := abs_lt.1 p3
  rw [← e] at b
  norm_num at b
  have ev : v * 86164 = 2 * π * r := by have := h.2.1; rw [eq_div_iff h.1.ne'] at this; linarith
  refine ⟨by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith, ?_⟩
  have u1 : 2 * 3.141592 * 42161500 < v * 86164 := by rw [ev]; nlinarith
  have u2 : v * 86164 < 2 * 3.141593 * 42164500 := by rw [ev]; nlinarith
  rw [abs_lt]; constructor <;> norm_num at u1 u2 ⊢ <;> linarith

example := primer3_odgovor 1000 ((Gk * MZ * 86164 ^ 2 / (4 * π ^ 2)) ^ (1 / 3 : ℝ)) _ (by norm_num)
  (by have := gm; have := pi_pos; rw [gm]; positivity) (geo_zgled 1000 (by norm_num))

/-! ## Primer 4: paket na traku -/

/-- pomozno -/
theorem p4 {a FN F : ℝ} : Tla 1 9.81 0 a FN (-F) ↔ FN = 9.81 ∧ F = a := by
  rw [tla]; simp only [Complex.zero_re, Complex.zero_im]
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- Primer 4, obrazec: enakomerno pospeševanje od v₀ do v v času Δt; na paket deluje vodoravno le lepenje F_l v smeri traku, ki zmore največ k mg.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#primer4-obrazec
besedilo: »$a = \dfrac{\Delta v}{\Delta t}$, $F_l = ma$, $F_{l,\max} = k_l mg$« -/
theorem primer4_obrazec (m g k a v₀ dt FN Fl : ℝ) (s v : ℝ → ℝ) (hs : Premo a v₀ s v) (hdt : dt ≠ 0) (h : Tla m g 0 a FN (-Fl)) :
    a = (v dt - v 0) / dt ∧ Fl = m * a ∧ (|Fl| ≤ k * FN ↔ |Fl| ≤ k * (m * g)) := by
  have e := tla.1 h
  simp only [Complex.zero_re, Complex.zero_im] at e
  refine ⟨by rw [(premo hs dt).2, hs.v0]; field_simp; ring, by linarith, by rw [e.1, sub_zero]⟩

example := primer4_obrazec 1 9.81 0.35 0.8 0 0.5 9.81 0.8 _ _ (premo_zgled 0.8 0) (by norm_num) (p4.2 (by norm_num))

/-- Primer 4, korak 1: pospešek traku.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#primer4-pospesek
besedilo: »$a = 0{,}40\,\mathrm{m/s} / 0{,}50\,\mathrm{s} = 0{,}80\,\mathrm{m/s^2}$.« -/
theorem primer4_pospesek (a : ℝ) (s v : ℝ → ℝ) (hs : Premo a 0 s v) (h : v 0.5 = 0.4) : a = 0.4 / 0.5 ∧ a = 0.8 := by
  have := (premo hs 0.5).2
  rw [h] at this
  constructor <;> linarith

example := primer4_pospesek 0.8 _ _ (premo_zgled 0.8 0) (by norm_num)

/-- Primer 4, korak 2.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#primer4-lepenje
besedilo: »Lepenje je edina vodoravna sila na paket, zato mora dati ves pospešek: $F_l = 1{,}0\,\mathrm{kg} \cdot 0{,}80\,\mathrm{m/s^2} = 0{,}80\,\mathrm{N}$.« -/
theorem primer4_lepenje (FN Fl : ℝ) (h : Tla 1 9.81 0 0.8 FN (-Fl)) : Fl = 1 * 0.8 ∧ Fl = 0.8 := by
  rw [(p4.1 h).2]; norm_num

example := primer4_lepenje 9.81 0.8 (p4.2 (by norm_num))

/-- Primer 4, korak 3.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#primer4-najvec
besedilo: »$F_N = mg = 9{,}81\,\mathrm{N}$ in $F_{l,\max} = 0{,}35 \cdot 9{,}81\,\mathrm{N} \approx 3{,}43\,\mathrm{N}$.« -/
theorem primer4_najvec (a FN Fl : ℝ) (h : Tla 1 9.81 0 a FN (-Fl)) : FN = 9.81 ∧ |0.35 * FN - 3.43| < 0.005 := by
  rw [(p4.1 h).1, abs_lt]; norm_num

example := primer4_najvec 0.8 9.81 0.8 (p4.2 (by norm_num))

/-- Primer 4, rešitev: paket ne zdrsne; splošno za vsako maso m gre pospešek a brez zdrsa natanko tedaj, ko je |a| ≤ k g.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#primer4-odgovor
besedilo: »Ne zdrsne, ker je potrebna sila $0{,}80\,\mathrm{N}$ manjša od največjega lepenja $3{,}43\,\mathrm{N}$. Iz $ma_{\max} = k_l mg$ je $a_{\max} = k_l g \approx 3{,}43\,\mathrm{m/s^2}$; masa se pokrajša, zato velja enako za lahek in težek paket« -/
theorem primer4_odgovor : (0.8 : ℝ) < 0.35 * 9.81 ∧ (∃ FN Fl, Tla 1 9.81 0 0.8 FN (-Fl) ∧ |Fl| ≤ 0.35 * FN) ∧ |(0.35 * 9.81 : ℝ) - 3.43| < 0.005 ∧
    ∀ m g k a : ℝ, 0 < m → ((∃ FN Fl, Tla m g 0 a FN (-Fl) ∧ |Fl| ≤ k * FN) ↔ |a| ≤ k * g) := by
  refine ⟨by norm_num, ⟨9.81, 0.8, p4.2 (by norm_num), by rw [abs_le]; norm_num⟩, by rw [abs_lt]; norm_num, fun m g k a hm => ?_⟩
  have e : ∀ FN Fl, Tla m g 0 a FN (-Fl) ↔ FN = m * g ∧ Fl = m * a := fun FN Fl => by
    rw [tla]; simp only [Complex.zero_re, Complex.zero_im]
    constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith
  have f : |m * a| ≤ k * (m * g) ↔ |a| ≤ k * g := by
    rw [abs_mul, abs_of_pos hm, show k * (m * g) = m * (k * g) by ring]; exact mul_le_mul_iff_right₀ hm
  constructor
  · rintro ⟨FN, Fl, h, hF⟩
    rw [((e _ _).1 h).1, ((e _ _).1 h).2] at hF; exact f.1 hF
  · intro h; exact ⟨m * g, m * a, (e _ _).2 ⟨rfl, rfl⟩, f.2 h⟩

example := primer4_odgovor.2.2.2 2 10 0.5 3 (by norm_num)

/-! ## Pogoste napake in povzetek -/

/-- Napaka 2: na klancu mg cos α; pri vleki P pod kotom β poševno navzgor (P sin β > 0) in v pospešenem dvigalu F_N ni mg.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#napaka-normalna
besedilo: »Na klancu je $F_N = mg\cos\alpha$, če vlečemo poševno navzgor ali smo v pospešenem dvigalu, pa je drugačna.« -/
theorem napaka_normalna (m g α : ℝ) (hm : 0 < m) : (∀ a FN F, Klanec m g α a FN F → FN = m * g * cos α) ∧
    (∀ (P β a FN F : ℝ), 0 < P * sin β → Tla m g ⟨P * cos β, P * sin β⟩ a FN F → FN = m * g - P * sin β ∧ FN ≠ m * g) ∧
      ∀ a FN, FN - m * g = m * a → a ≠ 0 → FN ≠ m * g := by
  refine ⟨fun a FN F h => (klanec.1 h).1, fun P β a FN F h0 h => ?_, fun a FN h h0 h' => ?_⟩
  · have := (tla.1 h).1
    exact ⟨this, by rw [this]; linarith [h0.ne']⟩
  · rw [h', sub_self, eq_comm, mul_eq_zero] at h; exact h.elim hm.ne' h0

example := (napaka_normalna 2 10 0 (by norm_num)).2.1 5 (π / 2) 1 15 (-2) (by simp) (tla.2 (by simp; norm_num))

/-- Napaka 3: omara miruje pri potiskanju z 20 N; lepenje je 20 N, manjše od največjega, kadar je k mg > 20.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#napaka-lepenje
besedilo: »Če omaro potiskamo z $20\,\mathrm{N}$ in se ne premakne, je sila lepenja $20\,\mathrm{N}$, ne $k_l F_N$.« -/
theorem napaka_lepenje (m g k FN F : ℝ) (h : Tla m g (20 : ℝ) 0 FN F) (hk : 20 < k * FN) : F = 20 ∧ F ≠ k * FN := by
  have := (lepenje m g k 20).1 FN F h
  exact ⟨this.1, by rw [this.1]; exact hk.ne⟩

example := napaka_lepenje 10 10 0.5 100 20 (tla.2 (by norm_num)) (by norm_num)

/-- Povzetek, 1. alineja: iz F = dG/dt pri stalni masi m.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#povzetek-zakon
besedilo: »$\sum \vec{F} = \mathrm{d}\vec{G}/\mathrm{d}t = m\vec{a}$« -/
theorem povzetek_zakon (m t : ℝ) (v : ℝ → V) (a F : V) (hv : HasDerivAt v a t) (hF : F = deriv (fun s => m • v s) t) : F = m • a := by
  rw [hF]; exact (hv.const_smul m).deriv

example := povzetek_zakon 2 3 (fun t => t • WithLp.toLp 2 (![1, 0, 0])) _ _ ((hasDerivAt_id' 3).smul_const _) rfl

/-- Povzetek, 3. alineja: telo na klancu brez zadostnega lepenja (F_l ≤ k_l F_N) ne more mirovati natanko tedaj, ko je tan α > k_l.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#povzetek-klanec
besedilo: »na klancu zdrs, ko $\tan\alpha > k_l$.« -/
theorem povzetek_klanec (m g α k : ℝ) (hm : 0 < m) (hg : 0 < g) (h0 : 0 ≤ α) (h1 : α < π / 2) :
    (¬∃ FN F, Klanec m g α 0 FN F ∧ |F| ≤ k * FN) ↔ tan α > k := by rw [mirovanje hm hg h0 h1, not_le]

example := povzetek_klanec 1 10 0 0.5 (by norm_num) (by norm_num) le_rfl (by positivity)

/-- Povzetek, 4. alineja.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#povzetek-krozenje
besedilo: »Kroženje: $a_r = v^2/r = \omega^2 r$, radialna rezultanta $F_r = mv^2/r$ kaže proti središču.« -/
theorem povzetek_krozenje (m r ω v t : ℝ) (F : ℂ) (hm : 0 < m) (hr : 0 < r) (hω : 0 < ω) (hv : v = ω * r) (hF : F = m * deriv (deriv (lega r ω)) t) :
    ‖deriv (deriv (lega r ω)) t‖ = v ^ 2 / r ∧ v ^ 2 / r = ω ^ 2 * r ∧ ‖F‖ = m * v ^ 2 / r ∧
      ∃ c : ℝ, 0 < c ∧ F = c • (0 - lega r ω t) := by
  have n := (lega_normi r ω t hr.le hω.le).2
  have e : v / r = ω := by rw [hv]; field_simp
  have := radialna_sila m r v t F hm hr (by rw [hv]; positivity) (by rw [e]; exact hF)
  rw [e] at this
  exact ⟨by rw [n, hv]; field_simp, by rw [hv]; field_simp, this⟩

example := povzetek_krozenje 1 2 3 6 1 _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl

/-- Povzetek, 5. alineja: sila, težni pospešek ob površju (mg je gravitacijska sila) ter hitrost in obhodni čas na krožnem tiru.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#povzetek-gravitacija
besedilo: »Gravitacija: $F = Gm_1m_2/r^2$; $g = GM/R^2$; krožni tir: $v = \sqrt{GM/r}$, $T^2 = 4\pi^2 r^3/(GM)$.« -/
theorem povzetek_gravitacija (G M m R g r v T : ℝ) (P Q : V) (hG : 0 < G) (hM : 0 < M) (hm : 0 < m) (hr : 0 < r) (hPQ : P ≠ Q)
    (hg : m * g = G * m * M / R ^ 2) (h : Tir G M m r v T) :
    ‖grav G m M P Q‖ = G * m * M / ‖Q - P‖ ^ 2 ∧ g = G * M / R ^ 2 ∧ v = √(G * M / r) ∧ T ^ 2 = 4 * π ^ 2 * r ^ 3 / (G * M) := by
  have hGM : 0 < G * M := by positivity
  refine ⟨grav_norma _ _ _ _ _ hPQ (by positivity), mul_left_cancel₀ hm.ne' (by rw [hg]; ring), ((tir_iff hGM hm hr).1 h).1, ?_⟩
  rw [(kepler hGM hm hr h).2]; ring

example := povzetek_gravitacija 1 4 1 1 4 1 2 _ (WithLp.toLp 2 (![1, 0, 0])) (WithLp.toLp 2 (![3, 0, 0])) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (fun h => by simpa using congrArg (fun x : V => x 0) h) (by norm_num) (tir_zgled 1 (by norm_num))

/-- Izpit: oblika F = ma velja, kadar je masa stalna.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#izpit-masa
besedilo: »pogojem za obliko $\sum\vec{F} = m\vec{a}$ (stalna masa);« -/
theorem izpit_masa (m : ℝ → ℝ) (v : ℝ → V) (m' t : ℝ) (a : V) (hm : HasDerivAt m m' t) (hv : HasDerivAt v a t) (h0 : v t ≠ 0) :
    deriv (fun s => m s • v s) t = m t • a ↔ m' = 0 := by
  rw [(drugi_zakon_obrazec m v m' t a hm hv).1, add_eq_left, smul_eq_zero, or_iff_left h0]

example := izpit_masa (fun t => 2 + t) (fun t => t • WithLp.toLp 2 (![1, 0, 0])) 1 3 _ ((hasDerivAt_id' 3).const_add 2) ((hasDerivAt_id' 3).smul_const _)
  (fun h => by simpa using congrArg (fun x : V => x 0) h)

/-- Izpit: mirovanje na klancu.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#izpit-klanec
besedilo: »telo na klancu miruje natanko pri $\tan\alpha \le k_l$;« -/
theorem izpit_klanec (m g α k : ℝ) (hm : 0 < m) (hg : 0 < g) (h0 : 0 ≤ α) (h1 : α < π / 2) :
    (∃ FN F, Klanec m g α 0 FN F ∧ |F| ≤ k * FN) ↔ tan α ≤ k := mirovanje hm hg h0 h1

example := izpit_klanec 1 10 0 0.5 (by norm_num) (by norm_num) le_rfl (by positivity)

/-- Izpit: iz lege (r cos ωt, r sin ωt).
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#izpit-radialni
besedilo: »izpeljavo radialnega pospeška $a_r = \omega^2 r = v^2/r$ iz vektorja lege;« -/
theorem izpit_radialni (r ω v t : ℝ) (hr : 0 < r) (hω : 0 ≤ ω) (hv : v = ω * r) :
    ‖deriv (deriv fun s => (r : ℂ) * ⟨cos (ω * s), sin (ω * s)⟩) t‖ = ω ^ 2 * r ∧ ω ^ 2 * r = v ^ 2 / r := by
  rw [show (fun s => (r : ℂ) * ⟨cos (ω * s), sin (ω * s)⟩) = lega r ω from funext fun s => (lega_kart r ω s).symm]
  exact ⟨(lega_normi r ω t hr.le hω).2, by rw [hv]; field_simp⟩

example := izpit_radialni 2 3 6 1 (by norm_num) (by norm_num) (by norm_num)

/-- Izpit: posledice gravitacijskega zakona.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#izpit-gravitacija
besedilo: »izpeljave $g = GM/R^2$, $v = \sqrt{GM/r}$ in tretjega Keplerjevega zakona.« -/
theorem izpit_gravitacija (G M m R g r v T : ℝ) (hG : 0 < G) (hM : 0 < M) (hm : 0 < m) (hr : 0 < r) (hg : m * g = G * m * M / R ^ 2)
    (h : Tir G M m r v T) : g = G * M / R ^ 2 ∧ v = √(G * M / r) ∧ T ^ 2 = 4 * π ^ 2 / (G * M) * r ^ 3 :=
  ⟨mul_left_cancel₀ hm.ne' (by rw [hg]; ring), ((tir_iff (by positivity) hm hr).1 h).1, (kepler (by positivity) hm hr h).2⟩

example := izpit_gravitacija 1 4 1 1 4 1 2 _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (tir_zgled 1 (by norm_num))

/-! ## Naloga 1: nagnjen ovinek -/

/-- Avto v ovinku s polmerom r, cesta nagnjena za α proti središču (+x): pospešek v²/r proti središču, teža, normalna sila v smeri (sin α, cos α), lepenje F po cesti
navzdol (cos α, −sin α); 2. Newtonov zakon. -/
def Ovinek (m g r α v FN F : ℝ) : Prop :=
  ((m * (v ^ 2 / r) : ℝ) : ℂ) = ⟨0, -(m * g)⟩ + (FN : ℂ) * ⟨sin α, cos α⟩ + (F : ℂ) * ⟨cos α, -sin α⟩

/-- pomozno -/
theorem ovinek {m g r α v FN F : ℝ} : Ovinek m g r α v FN F ↔ FN * sin α + F * cos α = m * (v ^ 2 / r) ∧ FN * cos α - F * sin α = m * g := by
  rw [Ovinek, Complex.ext_iff]
  simp only [Complex.add_re, Complex.add_im, Complex.re_ofReal_mul, Complex.im_ofReal_mul, Complex.ofReal_re, Complex.ofReal_im]
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- pomozno -/
theorem ovinek_sili {m g r α v FN F : ℝ} : Ovinek m g r α v FN F ↔ FN = m * (g * cos α + v ^ 2 / r * sin α) ∧ F = m * (v ^ 2 / r * cos α - g * sin α) := by
  have q := sin_sq_add_cos_sq α
  rw [ovinek]
  constructor
  · rintro ⟨h1, h2⟩
    constructor
    · linear_combination sin α * h1 + cos α * h2 - FN * q
    · linear_combination cos α * h1 - sin α * h2 - F * q
  · rintro ⟨rfl, rfl⟩
    constructor
    · linear_combination m * (v ^ 2 / r) * q
    · linear_combination m * g * q

/-- Zgornja meja hitrosti brez zdrsa pri cos α > k sin α.
pomozno -/
theorem najvec {m g r α k : ℝ} (v : ℝ) (hm : 0 < m) (hr : 0 < r)
    (hck : k * sin α < cos α) : (∃ FN F, Ovinek m g r α v FN F ∧ |F| ≤ k * FN) → v ^ 2 ≤ r * g * ((sin α + k * cos α) / (cos α - k * sin α)) := by
  rintro ⟨FN, F, h, hF⟩
  obtain ⟨rfl, rfl⟩ := ovinek_sili.1 h
  have := (abs_le.1 hF).2
  have d : 0 < cos α - k * sin α := by linarith
  have e : v ^ 2 / r * (cos α - k * sin α) ≤ g * (sin α + k * cos α) := by
    have : m * (v ^ 2 / r * (cos α - k * sin α)) ≤ m * (g * (sin α + k * cos α)) := by linarith
    exact le_of_mul_le_mul_left this hm
  rw [mul_div_assoc', le_div_iff₀ d]
  calc v ^ 2 * (cos α - k * sin α) = r * (v ^ 2 / r * (cos α - k * sin α)) := by field_simp
    _ ≤ r * (g * (sin α + k * cos α)) := mul_le_mul_of_nonneg_left e hr.le
    _ = _ := by ring

/-- pomozno -/
theorem najvec_iff {m g r α k : ℝ} (v : ℝ) (hm : 0 < m) (hg : 0 < g) (hr : 0 < r) (hk : tan α ≤ k) (hc : 0 < cos α) (hs : 0 ≤ sin α)
    (hck : k * sin α < cos α) : (∃ FN F, Ovinek m g r α v FN F ∧ |F| ≤ k * FN) ↔ v ^ 2 ≤ r * g * ((sin α + k * cos α) / (cos α - k * sin α)) := by
  refine ⟨najvec v hm hr hck, fun h => ⟨_, _, ovinek_sili.2 ⟨rfl, rfl⟩, ?_⟩⟩
  have d : 0 < cos α - k * sin α := by linarith
  rw [tan_eq_sin_div_cos, div_le_iff₀ hc] at hk
  have hk0 : 0 ≤ k := by by_contra hh; nlinarith
  rw [mul_div_assoc', le_div_iff₀ d] at h
  have e : v ^ 2 / r * (cos α - k * sin α) ≤ g * (sin α + k * cos α) := by
    rw [div_mul_eq_mul_div, div_le_iff₀ hr]; linarith
  have u : 0 ≤ v ^ 2 / r := by positivity
  rw [abs_le]
  constructor
  · have : 0 ≤ v ^ 2 / r * (cos α + k * sin α) + g * (k * cos α - sin α) := by
      have a : 0 ≤ g * (k * cos α - sin α) := mul_nonneg hg.le (by linarith)
      have b : 0 ≤ v ^ 2 / r * (cos α + k * sin α) := mul_nonneg u (by positivity)
      linarith
    nlinarith [mul_nonneg hm.le this]
  · nlinarith [mul_nonneg hm.le (sub_nonneg.2 e)]

/-- pomozno -/
theorem koti15 : 0.258818 < sin (st 15) ∧ sin (st 15) < 0.25882 ∧ 0.965925 < cos (st 15) ∧ cos (st 15) < 0.965927 ∧ 0 < st 15 ∧ st 15 < π / 2 := by
  have hp := pi_pos
  have k3 : 1.7320506 < √3 ∧ √3 < 1.732051 :=
    ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩
  have a : 0 < st 15 := by unfold st; positivity
  have b : st 15 < π / 2 := by unfold st; linarith
  have hs := sin_pos_of_pos_of_lt_pi a (by linarith)
  have hc := cos_pos_of_mem_Ioo (x := st 15) ⟨by linarith, b⟩
  have e : 2 * cos (st 15) ^ 2 - 1 = √3 / 2 := by
    rw [← cos_two_mul, show 2 * st 15 = π / 6 by unfold st; ring, cos_pi_div_six]
  have q := sin_sq_add_cos_sq (st 15)
  refine ⟨?_, ?_, ?_, ?_, a, b⟩
  · exact lt_of_pow_lt_pow_left₀ 2 hs.le (by norm_num; linarith)
  · exact lt_of_pow_lt_pow_left₀ 2 (by norm_num) (by norm_num; linarith)
  · exact lt_of_pow_lt_pow_left₀ 2 hc.le (by norm_num; linarith)
  · exact lt_of_pow_lt_pow_left₀ 2 (by norm_num) (by norm_num; linarith)

/-- pomozno -/
theorem tan15 : 0.26794 < tan (st 15) ∧ tan (st 15) < 0.26796 := by
  obtain ⟨s1, s2, c1, c2, -, -⟩ := koti15
  have hc : 0 < cos (st 15) := by linarith
  rw [tan_eq_sin_div_cos, lt_div_iff₀ hc, div_lt_iff₀ hc]
  constructor <;> linarith

/-- Naloga 1a: brez lepenja (F = 0) je hitrost v ≥ 0 natanko √(rg tan α); vrednost pri 80 m in 15°, tudi v km/h.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#naloga1-brez
besedilo: »(a) Brez lepenja: navpično $F_N\cos\alpha = mg$, radialno $F_N\sin\alpha = mv^2/r$. Deljenje da $\tan\alpha = v^2/(rg)$, $v = \sqrt{rg\tan\alpha} = \sqrt{80 \cdot 9{,}81 \cdot 0{,}2679}\,\mathrm{m/s} \approx 14{,}5\,\mathrm{m/s} \approx 52\,\mathrm{km/h}$.« -/
theorem naloga1_brez (m g r α v : ℝ) (hm : 0 < m) (hr : 0 < r) (hg : 0 < g) (h0 : 0 ≤ α) (h1 : α < π / 2) (hv : 0 ≤ v) :
    (∀ FN, Ovinek m g r α v FN 0 → FN * cos α = m * g ∧ FN * sin α = m * v ^ 2 / r ∧ tan α = v ^ 2 / (r * g)) ∧
      ((∃ FN, Ovinek m g r α v FN 0) ↔ v = √(r * g * tan α)) ∧ |√(80 * 9.81 * 0.2679) - 14.5| < 0.05 ∧
      |√(80 * 9.81 * tan (st 15)) - 14.5| < 0.05 ∧ |√(80 * 9.81 * tan (st 15)) / kmh - 52| < 0.5 := by
  have hc := cos_pos_of_mem_Ioo (x := α) ⟨by linarith [pi_pos], h1⟩
  have t := tan15
  have a : ∀ FN, Ovinek m g r α v FN 0 → FN * cos α = m * g ∧ FN * sin α = m * v ^ 2 / r ∧ tan α = v ^ 2 / (r * g) := fun FN h => by
    obtain ⟨e1, e2⟩ := ovinek.1 h
    have k1 : FN * cos α = m * g := by linarith
    have k2 : FN * sin α = m * v ^ 2 / r := by rw [mul_div_assoc]; linarith
    refine ⟨k1, k2, ?_⟩
    have hFN : FN ≠ 0 := by rintro rfl; rw [zero_mul] at k1; have : 0 < m * g := by positivity
                            linarith
    calc tan α = (FN * sin α) / (FN * cos α) := by rw [tan_eq_sin_div_cos, mul_div_mul_left _ _ hFN]
      _ = _ := by rw [k1, k2]; field_simp
  have s := kor (80 * 9.81 * tan (st 15)) 14.5 0.05 (by norm_num) (by norm_num) (by norm_num; linarith) (by norm_num; linarith)
  refine ⟨a, ?_, kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num), s, ?_⟩
  · constructor
    · rintro ⟨FN, h⟩
      have e := (a FN h).2.2
      rw [e, show r * g * (v ^ 2 / (r * g)) = v ^ 2 by field_simp, Real.sqrt_sq hv]
    · intro h
      have hs := sin_nonneg_of_nonneg_of_le_pi h0 (by linarith [pi_pos])
      have e : v ^ 2 = r * g * tan α := by
        rw [h, Real.sq_sqrt]; rw [tan_eq_sin_div_cos]; positivity
      refine ⟨m * g / cos α, ovinek.2 ⟨?_, by field_simp; ring⟩⟩
      rw [e, tan_eq_sin_div_cos]; field_simp; ring
  · have := abs_lt.1 s
    rw [v_kmh, abs_lt]; constructor <;> linarith

example := (naloga1_brez 1 10 1 0 0 one_pos one_pos (by norm_num) le_rfl (by positivity) le_rfl).1 10 (ovinek.2 (by norm_num))

/-- Naloga 1b: ko je hitrost večja od tiste brez lepenja, kaže lepenje po cesti navzdol (F > 0); pri največji hitrosti (enakost v pogoju |F| ≤ k F_N) je F = k F_N.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#naloga1-smer
besedilo: »Pri večji hitrosti avto teži navzven, zato lepenje kaže navzdol po cesti; pri največji hitrosti je $F_l = k_lF_N$.« -/
theorem naloga1_smer (m g r α v FN F k : ℝ) (hm : 0 < m) (hr : 0 < r) (hg : 0 < g) (h0 : 0 ≤ α) (h1 : α < π / 2) (h : Ovinek m g r α v FN F)
    (hck : k * sin α < cos α) : (r * g * tan α < v ^ 2 ↔ 0 < F) ∧
      (v ^ 2 = r * g * ((sin α + k * cos α) / (cos α - k * sin α)) ↔ F = k * FN) := by
  have hc := cos_pos_of_mem_Ioo (x := α) ⟨by linarith [pi_pos], h1⟩
  have hs := sin_nonneg_of_nonneg_of_le_pi h0 (by linarith [pi_pos])
  have d : cos α - k * sin α ≠ 0 := by linarith
  obtain ⟨rfl, rfl⟩ := ovinek_sili.1 h
  constructor
  · rw [show m * (v ^ 2 / r * cos α - g * sin α) = m * cos α / r * (v ^ 2 - r * g * tan α) by rw [tan_eq_sin_div_cos]; field_simp,
      mul_pos_iff_of_pos_left (by positivity), sub_pos]
  · rw [mul_div_assoc', eq_div_iff d]
    constructor
    · intro e
      have : v ^ 2 / r * (cos α - k * sin α) = g * (sin α + k * cos α) := by rw [div_mul_eq_mul_div, e]; field_simp
      linear_combination m * this
    · intro e
      have : m * (v ^ 2 / r * (cos α - k * sin α)) = m * (g * (sin α + k * cos α)) := by linear_combination e
      have := mul_left_cancel₀ hm.ne' this
      rw [div_mul_eq_mul_div, div_eq_iff hr.ne'] at this
      linarith

example := naloga1_smer 1 10 1 0 0 10 0 0.5 (by norm_num) (by norm_num) (by norm_num) le_rfl (by positivity) (ovinek.2 (by norm_num)) (by norm_num)

/-- Naloga 1, korak 4: navpična enačba pri F = k F_N.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#naloga1-navpicno
besedilo: »Navpično: $F_N\cos\alpha - k_lF_N\sin\alpha - mg = 0$, torej $F_N = \dfrac{mg}{\cos\alpha - k_l\sin\alpha}$.« -/
theorem naloga1_navpicno (m g r α v FN k : ℝ) (h : Ovinek m g r α v FN (k * FN)) (hck : k * sin α < cos α) :
    FN * cos α - k * FN * sin α - m * g = 0 ∧ FN = m * g / (cos α - k * sin α) := by
  have := (ovinek.1 h).2
  refine ⟨by linarith, ?_⟩
  rw [eq_div_iff (by linarith)]; linarith

example := naloga1_navpicno 1 10 1 0 (√5) 10 0.5 (ovinek.2 (by norm_num)) (by norm_num)

/-- Naloga 1, korak 5: radialna enačba, največja hitrost (vozi brez zdrsa ↔ v² ≤ izraz, za vsako maso; k ≥ tan α) in primer cos α ≤ k sin α, ko lepenje pri nobeni
hitrosti ne preseže k F_N.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#naloga1-najvec
besedilo: »Radialno: $F_N\sin\alpha + k_lF_N\cos\alpha = mv^2/r$, zato $v_{\max}^2 = rg\,\dfrac{\sin\alpha + k_l\cos\alpha}{\cos\alpha - k_l\sin\alpha}$; masa se pokrajša. Izraz velja, če je $\cos\alpha > k_l\sin\alpha$ (tu je $\cos\alpha - k_l\sin\alpha \approx 0{,}81$); sicer avto ne zdrsne navzven pri nobeni hitrosti.« -/
theorem naloga1_najvec (m g r α k : ℝ) (hm : 0 < m) (hg : 0 < g) (hr : 0 < r) (h0 : 0 ≤ α) (h1 : α < π / 2) (hk : tan α ≤ k) :
    (∀ v FN, Ovinek m g r α v FN (k * FN) → k * sin α < cos α → FN * sin α + k * FN * cos α = m * v ^ 2 / r ∧
      v ^ 2 = r * g * ((sin α + k * cos α) / (cos α - k * sin α))) ∧
    (k * sin α < cos α → ∀ v, (∃ FN F, Ovinek m g r α v FN F ∧ |F| ≤ k * FN) ↔ v ^ 2 ≤ r * g * ((sin α + k * cos α) / (cos α - k * sin α))) ∧
    |cos (st 15) - 0.6 * sin (st 15) - 0.81| < 0.005 ∧
    (cos α ≤ k * sin α → ∀ v FN F, Ovinek m g r α v FN F → F ≤ k * FN) := by
  have hc := cos_pos_of_mem_Ioo (x := α) ⟨by linarith [pi_pos], h1⟩
  have hs := sin_nonneg_of_nonneg_of_le_pi h0 (by linarith [pi_pos])
  obtain ⟨s1, s2, c1, c2, -, -⟩ := koti15
  refine ⟨fun v FN h hck => ⟨by rw [mul_div_assoc]; exact (ovinek.1 h).1, ?_⟩, fun hck v => najvec_iff v hm hg hr hk hc hs hck,
    by rw [abs_lt]; constructor <;> linarith, fun hck v FN F h => ?_⟩
  · exact (naloga1_smer m g r α v FN _ k hm hr hg h0 h1 h hck).2.2 rfl
  · obtain ⟨rfl, rfl⟩ := ovinek_sili.1 h
    rw [tan_eq_sin_div_cos, div_le_iff₀ hc] at hk
    have u : 0 ≤ v ^ 2 / r := by positivity
    have a : v ^ 2 / r * (cos α - k * sin α) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos u (by linarith)
    have hk0 : 0 ≤ k := by by_contra hh; nlinarith
    have b : 0 ≤ g * (sin α + k * cos α) := by positivity
    nlinarith [mul_nonneg hm.le (sub_nonneg.2 (a.trans b))]

example := (naloga1_najvec 1 10 1 0 0.5 (by norm_num) (by norm_num) (by norm_num) le_rfl (by positivity) (by norm_num)).2.1 (by norm_num) 2

/-- pomozno -/
theorem vmax : |√(80 * 9.81 * ((sin (st 15) + 0.6 * cos (st 15)) / (cos (st 15) - 0.6 * sin (st 15)))) - 28.49| < 0.005 := by
  obtain ⟨s1, s2, c1, c2, -, -⟩ := koti15
  have d : 0 < cos (st 15) - 0.6 * sin (st 15) := by linarith
  refine kor _ _ _ (by norm_num) (by norm_num) ?_ ?_
  · rw [mul_div_assoc', lt_div_iff₀ d]; norm_num; linarith
  · rw [mul_div_assoc', div_lt_iff₀ d]; norm_num; linarith

/-- Naloga 1, korak 6: števec in imenovalec iz sin 15° in cos 15° na štiri mesta (z zaokroženima 0,2588 in 0,9659 je števec 0,83834), količnik in hitrost.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#naloga1-stevilke
besedilo: »Številke: $\dfrac{0{,}2588 + 0{,}60 \cdot 0{,}9659}{0{,}9659 - 0{,}60 \cdot 0{,}2588} = \dfrac{0{,}8383}{0{,}8106} \approx 1{,}034$, $v_{\max} = \sqrt{80 \cdot 9{,}81 \cdot 1{,}034}\,\mathrm{m/s} \approx 28{,}5\,\mathrm{m/s} \approx 103\,\mathrm{km/h}$.« -/
theorem naloga1_stevilke : |sin (st 15) - 0.2588| < 0.00005 ∧ |cos (st 15) - 0.9659| < 0.00005 ∧
    |sin (st 15) + 0.6 * cos (st 15) - 0.8384| < 0.00005 ∧ |(0.2588 + 0.6 * 0.9659 : ℝ) - 0.8384| < 0.0001 ∧
    |cos (st 15) - 0.6 * sin (st 15) - 0.8106| < 0.00005 ∧ |(0.9659 - 0.6 * 0.2588 : ℝ) - 0.8106| < 0.00005 ∧
    |(0.8384 / 0.8106 : ℝ) - 1.034| < 0.0005 ∧ |√(80 * 9.81 * 1.034) - 28.5| < 0.05 ∧
    |√(80 * 9.81 * ((sin (st 15) + 0.6 * cos (st 15)) / (cos (st 15) - 0.6 * sin (st 15)))) - 28.5| < 0.05 ∧ |28.5 / kmh - 103| < 0.5 := by
  obtain ⟨s1, s2, c1, c2, -, -⟩ := koti15
  have v := abs_lt.1 vmax
  refine ⟨?_, ?_, ?_, by rw [abs_lt]; norm_num, ?_, by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num,
    kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num), ?_, by rw [kmh, abs_lt]; norm_num⟩ <;>
    rw [abs_lt] <;> constructor <;> linarith

/-- Naloga 1c: pri v = 0 je enačba ovinka enačba klanca (lepenje po klancu navzgor); avto miruje natanko tedaj, ko je tan α ≤ k; pri 15° in 0,60 miruje.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#naloga1-miruje
besedilo: »(c) Pri $v = 0$ je to ravnovesje na klancu: avto miruje natanko, ko $\tan\alpha \le k_l$. Ker je $\tan 15^\circ \approx 0{,}268 \le 0{,}60$, avto ne zdrsne.« -/
theorem naloga1_miruje (m g r α k : ℝ) (hm : 0 < m) (hg : 0 < g) (h0 : 0 ≤ α) (h1 : α < π / 2) :
    (∀ FN F, Ovinek m g r α 0 FN (-F) ↔ Klanec m g α 0 FN F) ∧ ((∃ FN F, Ovinek m g r α 0 FN (-F) ∧ |F| ≤ k * FN) ↔ tan α ≤ k) ∧
      |tan (st 15) - 0.268| < 0.0005 ∧ tan (st 15) ≤ 0.6 ∧ ∃ FN F, Ovinek m g r (st 15) 0 FN (-F) ∧ |F| ≤ 0.6 * FN := by
  have t := tan15
  have a : ∀ α FN F, Ovinek m g r α 0 FN (-F) ↔ Klanec m g α 0 FN F := fun α FN F => by
    rw [ovinek_sili, klanec, zero_pow two_ne_zero, zero_div]
    constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith
  refine ⟨a α, ?_, by rw [abs_lt]; constructor <;> linarith, by linarith, ?_⟩
  · simp only [a]; exact mirovanje hm hg h0 h1
  · simp only [a]; exact (mirovanje hm hg koti15.2.2.2.2.1.le koti15.2.2.2.2.2).2 (by linarith)

example := naloga1_miruje 1 10 1 0 0.5 (by norm_num) (by norm_num) le_rfl (by positivity)

/-- Naloga 1, odgovor za avto poljubne mase.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#naloga1-odgovor
besedilo: »brez lepenja pelje avto s hitrostjo okoli $52\,\mathrm{km/h}$, največja hitrost je $v_{\max} = \sqrt{rg(\sin\alpha + k_l\cos\alpha)/(\cos\alpha - k_l\sin\alpha)} \approx 103\,\mathrm{km/h}$, stoječ avto pa ne zdrsne.« -/
theorem naloga1_odgovor (m : ℝ) (hm : 0 < m) : (∀ v, 0 ≤ v → (∃ FN, Ovinek m 9.81 80 (st 15) v FN 0) → |v / kmh - 52| < 0.5) ∧
    (∀ v, 0 ≤ v → ((∃ FN F, Ovinek m 9.81 80 (st 15) v FN F ∧ |F| ≤ 0.6 * FN) ↔
      v ≤ √(80 * 9.81 * ((sin (st 15) + 0.6 * cos (st 15)) / (cos (st 15) - 0.6 * sin (st 15)))))) ∧
    |√(80 * 9.81 * ((sin (st 15) + 0.6 * cos (st 15)) / (cos (st 15) - 0.6 * sin (st 15)))) / kmh - 103| < 0.5 ∧
    ∃ FN F, Ovinek m 9.81 80 (st 15) 0 FN F ∧ |F| ≤ 0.6 * FN := by
  obtain ⟨s1, s2, c1, c2, a, b⟩ := koti15
  have t := tan15
  refine ⟨fun v hv h => ?_, fun v hv => ?_, ?_, ?_⟩
  · have e := naloga1_brez m 9.81 80 (st 15) v hm (by norm_num) (by norm_num) a.le b hv
    rw [e.2.1.1 h]; exact e.2.2.2.2
  · rw [najvec_iff v hm (by norm_num) (by norm_num) (by linarith) (by linarith) (by linarith) (by linarith)]
    exact (Real.le_sqrt hv (Real.sqrt_pos.1 (by linarith [abs_lt.1 vmax])).le).symm
  · have v := abs_lt.1 vmax
    rw [v_kmh, abs_lt]; constructor <;> linarith
  · obtain ⟨FN, F, h, hF⟩ := (naloga1_miruje m 9.81 80 (st 15) 0.6 hm (by norm_num) a.le b).2.2.2.2
    exact ⟨FN, -F, h, by rwa [abs_neg]⟩

example := (naloga1_odgovor 1000 (by norm_num)).2.1 20 (by norm_num)

/-! ## Naloga 2: satelit na višini 400 km -/

/-- Naloga 2, korak 1.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#naloga2-zakon
besedilo: »se privlačita s silo $F = Gm_1m_2/r^2$ vzdolž zveznice središč.« -/
theorem naloga2_zakon (G m₁ m₂ r : ℝ) (P Q : V) (h0 : 0 < G) (h1 : 0 < m₁) (h2 : 0 < m₂) (hr : r = ‖Q - P‖) (h : P ≠ Q) :
    ‖grav G m₁ m₂ P Q‖ = G * m₁ * m₂ / r ^ 2 ∧ ‖grav G m₂ m₁ Q P‖ = G * m₁ * m₂ / r ^ 2 ∧
      (∃ c : ℝ, 0 < c ∧ grav G m₁ m₂ P Q = c • (Q - P)) ∧ ∃ c : ℝ, 0 < c ∧ grav G m₂ m₁ Q P = c • (P - Q) := by
  have q : 0 < ‖Q - P‖ := norm_pos_iff.2 (sub_ne_zero.2 h.symm)
  have q' : 0 < ‖P - Q‖ := norm_pos_iff.2 (sub_ne_zero.2 h)
  refine ⟨by rw [grav_norma _ _ _ _ _ h (by positivity), hr], by rw [grav_norma _ _ _ _ _ h.symm (by positivity), hr, norm_sub_rev]; ring,
    ⟨G * m₁ * m₂ / ‖Q - P‖ ^ 2 * (1 / ‖Q - P‖), by positivity, by rw [grav, smul_smul]⟩,
    ⟨G * m₂ * m₁ / ‖P - Q‖ ^ 2 * (1 / ‖P - Q‖), by positivity, by rw [grav, smul_smul]⟩⟩

example := naloga2_zakon 1 1 2 _ (WithLp.toLp 2 (![1, 0, 0])) (WithLp.toLp 2 (![3, 0, 0])) (by norm_num) (by norm_num) (by norm_num) rfl
  (fun h => by simpa using congrArg (fun x : V => x 0) h)

/-- Naloga 2, korak 2: 2. Newtonov zakon na krožnici z gravitacijo kot edino silo.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#naloga2-radialna
besedilo: »Pri krožnem tiru je gravitacija edina sila na satelit, zato opravlja vlogo radialne sile: $GmM/r^2 = mv^2/r$.« -/
theorem naloga2_radialna (G M m r v : ℝ) (t : ℝ) (hm : 0 < m) (hr : 0 < r)
    (h : (m : ℂ) * deriv (deriv (lega r (v / r))) t = grav G m M (lega r (v / r) t) 0) (hv : 0 < v) (hG : 0 ≤ G * m * M) :
    G * m * M / r ^ 2 = m * v ^ 2 / r := by
  have h0 : lega r (v / r) t ≠ 0 := by rw [← norm_ne_zero_iff, lega_norma _ _ _ hr.le]; exact hr.ne'
  have := congrArg norm h
  rw [grav_norma _ _ _ _ _ h0 hG, zero_sub, norm_neg, lega_norma _ _ _ hr.le, norm_mul, (lega_normi r (v / r) t hr.le (by positivity)).2,
    Complex.norm_real, Real.norm_of_nonneg hm.le] at this
  rw [← this]; field_simp

example := naloga2_radialna 1 4 1 1 2 0 (by norm_num) (by norm_num) ((tir_zgled 1 (by norm_num)).2.2 0) (by norm_num) (by norm_num)

/-- Naloga 2, korak 3: hitrost in obhodni čas sta za vsako maso satelita ista.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#naloga2-masa
besedilo: »Masa satelita $m$ se pokrajša: $v = \sqrt{GM/r}$. Hitrost in obhodni čas sta odvisna le od $M$ in $r$, ne od mase satelita« -/
theorem naloga2_masa (G M m m' r v v' T T' : ℝ) (hGM : 0 < G * M) (hm : 0 < m) (hm' : 0 < m') (hr : 0 < r) (h : Tir G M m r v T)
    (h' : Tir G M m' r v' T') : v = √(G * M / r) ∧ v' = v ∧ T' = T := by
  have := kepler_masa G M m m' r v v' T T' hGM hm hm' hr h h'
  exact ⟨((tir_iff hGM hm hr).1 h).1, this.2.2.1.symm, this.2.2.2.symm⟩

example := naloga2_masa 1 4 1 3 1 2 2 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (tir_zgled 1 (by norm_num)) (tir_zgled 3 (by norm_num))

/-- Naloga 2, korak 4.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#naloga2-kepler
besedilo: »$T = 2\pi r/v = 2\pi\sqrt{r^3/(GM)}$, kvadrat da $T^2 = \dfrac{4\pi^2}{GM}\,r^3$ (tretji Keplerjev zakon).« -/
theorem naloga2_kepler (G M m r v T : ℝ) (hGM : 0 < G * M) (hm : 0 < m) (hr : 0 < r) (h : Tir G M m r v T) :
    T = 2 * π * r / v ∧ T = 2 * π * √(r ^ 3 / (G * M)) ∧ T ^ 2 = 4 * π ^ 2 / (G * M) * r ^ 3 := ⟨h.2.1, kepler hGM hm hr h⟩

example := naloga2_kepler 1 4 1 1 2 _ (by norm_num) (by norm_num) (by norm_num) (tir_zgled 1 (by norm_num))

/-- Naloga 2, korak 5 (km = 1000 m).
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#naloga2-polmer
besedilo: »$r = 6371\,\mathrm{km} + 400\,\mathrm{km} = 6{,}771 \cdot 10^6\,\mathrm{m}$ (razdalja od središča, ne od površja).« -/
theorem naloga2_polmer : (6371 * 1000 + 400 * 1000 : ℝ) = 6.771 * 10 ^ (6 : ℕ) := by norm_num

/-- pomozno -/
theorem n2 {m v T : ℝ} (hm : 0 < m) (h : Tir 3.986 (10 ^ (14 : ℕ)) m (6.771 * 10 ^ (6 : ℕ)) v T) :
    v = √(3.986 * 10 ^ (14 : ℕ) / (6.771 * 10 ^ (6 : ℕ))) ∧ T = 2 * π * √((6.771 * 10 ^ (6 : ℕ)) ^ 3 / (3.986 * 10 ^ (14 : ℕ))) :=
  ⟨((tir_iff (by norm_num) hm (by norm_num)).1 h).1, (kepler (by norm_num) hm (by norm_num) h).1⟩

/-- Naloga 2, korak 6 (GM = 3,986 · 10¹⁴, za satelit poljubne mase).
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#naloga2-hitrost
besedilo: »$v = \sqrt{3{,}986 \cdot 10^{14}/6{,}771 \cdot 10^6}\,\mathrm{m/s} \approx 7{,}67 \cdot 10^3\,\mathrm{m/s}$.« -/
theorem naloga2_hitrost (m v T : ℝ) (hm : 0 < m) (h : Tir 3.986 (10 ^ (14 : ℕ)) m (6.771 * 10 ^ (6 : ℕ)) v T) :
    v = √(3.986 * 10 ^ (14 : ℕ) / (6.771 * 10 ^ (6 : ℕ))) ∧ |v - 7.67 * 10 ^ (3 : ℕ)| < 0.005 * 10 ^ (3 : ℕ) := by
  refine ⟨(n2 hm h).1, ?_⟩
  rw [(n2 hm h).1]; exact kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

example := naloga2_hitrost 1 _ _ one_pos ((tir_iff (by norm_num) one_pos (by norm_num)).2 ⟨rfl, rfl⟩)

/-- pomozno -/
theorem n2t : |2 * π * √((6.771 * 10 ^ (6 : ℕ)) ^ 3 / (3.986 * 10 ^ (14 : ℕ))) - 5544.86| < 0.05 := by
  have p := pi_meji
  have k := abs_lt.1 (kor ((6.771 * 10 ^ (6 : ℕ)) ^ 3 / (3.986 * 10 ^ (14 : ℕ))) 882.491 0.002 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  rw [abs_lt]; constructor <;> nlinarith

/-- Naloga 2, korak 7: sekunde na enoto, minute na desetinko.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#naloga2-cas
besedilo: »$T = 2\pi\sqrt{(6{,}771 \cdot 10^6)^3/3{,}986 \cdot 10^{14}}\,\mathrm{s} \approx 5545\,\mathrm{s} \approx 92{,}4\,\mathrm{min}$.« -/
theorem naloga2_cas (m v T : ℝ) (hm : 0 < m) (h : Tir 3.986 (10 ^ (14 : ℕ)) m (6.771 * 10 ^ (6 : ℕ)) v T) :
    T = 2 * π * √((6.771 * 10 ^ (6 : ℕ)) ^ 3 / (3.986 * 10 ^ (14 : ℕ))) ∧ |T - 5545| < 0.5 ∧ |T / 60 - 92.4| < 0.05 := by
  have k := abs_lt.1 n2t
  refine ⟨(n2 hm h).2, ?_, ?_⟩ <;> rw [(n2 hm h).2, abs_lt] <;> constructor <;> linarith

example := naloga2_cas 1 _ _ one_pos ((tir_iff (by norm_num) one_pos (by norm_num)).2 ⟨rfl, rfl⟩)

/-- Naloga 2, odgovor: za satelita z masama m in m'.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#naloga2-odgovor
besedilo: »$v = \sqrt{GM/r} \approx 7{,}67\,\mathrm{km/s}$, $T \approx 92\,\mathrm{min}$; obe količini sta neodvisni od mase satelita.« -/
theorem naloga2_odgovor (m m' v v' T T' : ℝ) (hm : 0 < m) (hm' : 0 < m') (h : Tir 3.986 (10 ^ (14 : ℕ)) m (6.771 * 10 ^ (6 : ℕ)) v T)
    (h' : Tir 3.986 (10 ^ (14 : ℕ)) m' (6.771 * 10 ^ (6 : ℕ)) v' T') : |v / 1000 - 7.67| < 0.005 ∧ |T / 60 - 92| < 0.5 ∧ v = v' ∧ T = T' := by
  have a := abs_lt.1 (naloga2_hitrost m v T hm h).2
  have b := abs_lt.1 (naloga2_cas m v T hm h).2.2
  refine ⟨by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith, by rw [(n2 hm h).1, (n2 hm' h').1], by rw [(n2 hm h).2, (n2 hm' h').2]⟩

example := naloga2_odgovor 1 2 _ _ _ _ one_pos (by norm_num) ((tir_iff (by norm_num) one_pos (by norm_num)).2 ⟨rfl, rfl⟩)
  ((tir_iff (by norm_num) (by norm_num) (by norm_num)).2 ⟨rfl, rfl⟩)

/-! ## Uporaba in koraki s številkami -/

/-- Centrifuga: 10 000 obratov na minuto, polmer 10 cm; 11 000 g je na tisoče.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#centrifuga
besedilo: »Kotna hitrost je $\omega = 2\pi \cdot 10\,000 / 60\,\mathrm{s^{-1}} \approx 1047\,\mathrm{s^{-1}}$, radialni pospešek $\omega^2 r \approx 1{,}1 \cdot 10^5\,\mathrm{m/s^2}$, kar je okoli $11\,000\,g$« -/
theorem centrifuga (ω : ℝ) (hω : ω = 2 * π * 10000 / 60) : |ω - 1047| < 0.5 ∧ |‖deriv (deriv (lega 0.1 ω)) 0‖ - 1.1 * 10 ^ (5 : ℕ)| < 0.05 * 10 ^ (5 : ℕ) ∧
    |‖deriv (deriv (lega 0.1 ω)) 0‖ / 9.81 - 11000| < 500 := by
  have q := pi_kv
  have p := pi_meji
  have h0 : 0 ≤ ω := by rw [hω]; positivity
  have e : ω ^ 2 = 1000000 / 9 * π ^ 2 := by rw [hω]; ring
  rw [(lega_normi 0.1 ω 0 (by norm_num) h0).2, e]
  refine ⟨by rw [hω, abs_lt]; constructor <;> linarith, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num <;> linarith

example := centrifuga _ rfl

/-- Tekoči trak z naklonom α, ki teče enakomerno (pospešek tovora 0): brez zdrsa natanko pri tan α ≤ k.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#trak
besedilo: »Na nagnjenem tekočem traku tovor ne zdrsne, dokler je $\tan\alpha \le k_l$« -/
theorem trak (m g α k : ℝ) (hm : 0 < m) (hg : 0 < g) (h0 : 0 ≤ α) (h1 : α < π / 2) :
    (∃ FN F, Klanec m g α 0 FN F ∧ |F| ≤ k * FN) ↔ tan α ≤ k := mirovanje hm hg h0 h1

example := trak 1 10 0 0.5 (by norm_num) (by norm_num) le_rfl (by positivity)

/-- Vodoraven ovinek, navpično: v enačbi ovinka z α = 0.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#koraki-navpicno
besedilo: »**Navpično:** $F_N = mg$.« -/
theorem koraki_navpicno (m g r v FN F : ℝ) (h : Ovinek m g r 0 v FN F) : FN = m * g := by
  have := (ovinek.1 h).2; simpa using this

example := koraki_navpicno 1 10 1 2 10 4 (ovinek.2 (by norm_num))

/-- Vodoraven ovinek, radialno.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#koraki-radialno
besedilo: »**Radialno:** lepenje opravlja vlogo radialne sile: $F_l = mv^2/r$.« -/
theorem koraki_radialno (m g r v FN F : ℝ) (h : Ovinek m g r 0 v FN F) : F = m * v ^ 2 / r := by
  have := (ovinek.1 h).1; rw [mul_div_assoc]; simpa using this

example := koraki_radialno 1 10 1 2 10 4 (ovinek.2 (by norm_num))

/-- Vodoraven ovinek, pogoj lepenja.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#koraki-pogoj
besedilo: »$F_l \le k_l F_N$, torej $mv^2/r \le k_l mg$.« -/
theorem koraki_pogoj (m g r v FN F k : ℝ) (h : Ovinek m g r 0 v FN F) : F ≤ k * FN ↔ m * v ^ 2 / r ≤ k * (m * g) := by
  rw [koraki_navpicno _ _ _ _ _ _ h, koraki_radialno _ _ _ _ _ _ h]

example := koraki_pogoj 1 10 1 2 10 4 0.5 (ovinek.2 (by norm_num))

/-- pomozno -/
theorem vodoraven {m r v k : ℝ} (hm : 0 < m) (hr : 0 < r) (hk : 0 ≤ k) : (∃ FN F, Ovinek m 9.81 r 0 v FN F ∧ |F| ≤ k * FN) ↔ v ^ 2 ≤ k * 9.81 * r := by
  rw [najvec_iff v hm (by norm_num) hr (by simpa using hk) (by simp) (by simp) (by simp)]
  simp only [sin_zero, cos_zero, zero_add, mul_one, mul_zero, sub_zero, div_one]
  rw [show r * 9.81 * k = k * 9.81 * r by ring]

/-- Vodoraven ovinek: vožnja brez zdrsa za avto poljubne mase.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#koraki-masa
besedilo: »$v^2 \le k_l g r = 0{,}80 \cdot 9{,}81 \cdot 50\,\mathrm{m^2/s^2} = 392{,}4\,\mathrm{m^2/s^2}$.« -/
theorem koraki_masa (m v : ℝ) (hm : 0 < m) : ((∃ FN F, Ovinek m 9.81 50 0 v FN F ∧ |F| ≤ 0.8 * FN) ↔ v ^ 2 ≤ 0.8 * 9.81 * 50) ∧
    (0.8 * 9.81 * 50 : ℝ) = 392.4 := ⟨vodoraven hm (by norm_num) (by norm_num), by norm_num⟩

example := koraki_masa 1000 10 (by norm_num)

/-- pomozno -/
theorem k392 : |√392.4 - 19.809| < 0.0005 := kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Vodoraven ovinek: √392,4 je največja hitrost brez zdrsa.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#koraki-hitrost
besedilo: »$v_{\max} = \sqrt{392{,}4}\,\mathrm{m/s} \approx 19{,}8\,\mathrm{m/s}$.« -/
theorem koraki_hitrost (m : ℝ) (hm : 0 < m) : IsGreatest {v : ℝ | ∃ FN F, Ovinek m 9.81 50 0 v FN F ∧ |F| ≤ 0.8 * FN} (√392.4) ∧ |√392.4 - 19.8| < 0.05 := by
  have k := abs_lt.1 k392
  have e : ∀ v, (∃ FN F, Ovinek m 9.81 50 0 v FN F ∧ |F| ≤ 0.8 * FN) ↔ v ^ 2 ≤ 392.4 := fun v => by
    rw [(koraki_masa m v hm).1, (koraki_masa m v hm).2]
  refine ⟨⟨(e _).2 (Real.sq_sqrt (by norm_num)).le, fun v hv => Real.le_sqrt_of_sq_le ((e v).1 hv)⟩, ?_⟩
  rw [abs_lt]; constructor <;> linarith

example := koraki_hitrost 1000 (by norm_num)

/-- V km/h.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#koraki-kmh
besedilo: »**V km/h:** $19{,}8 \cdot 3{,}6 \approx 71\,\mathrm{km/h}$.« -/
theorem koraki_kmh : (19.8 / kmh : ℝ) = 19.8 * 3.6 ∧ |(19.8 * 3.6 : ℝ) - 71| < 0.5 ∧ |√392.4 / kmh - 71| < 0.5 := by
  have k := abs_lt.1 k392
  refine ⟨by unfold kmh; norm_num, by rw [abs_lt]; norm_num, ?_⟩
  rw [v_kmh, abs_lt]; constructor <;> linarith

/-- Mokra cesta, k = 0,4: največja hitrost √(k g r) je √2-krat manjša, približno 50 km/h.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#koraki-mokra
besedilo: »ker je $v_{\max} \propto \sqrt{k_l}$, se največja hitrost zmanjša za faktor $\sqrt{2}$, na približno $50\,\mathrm{km/h}$.« -/
theorem koraki_mokra : (∀ k g r n : ℝ, 0 ≤ n → √(n * k * g * r) = √n * √(k * g * r)) ∧ √(0.4 * 9.81 * 50) = √(0.8 * 9.81 * 50) / √2 ∧
    |√(0.4 * 9.81 * 50) / kmh - 50| < 0.5 := by
  have k := abs_lt.1 (kor (0.4 * 9.81 * 50) 14.007 0.001 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  refine ⟨fun k g r n hn => by rw [← Real.sqrt_mul hn]; ring_nf, ?_, ?_⟩
  · rw [← Real.sqrt_div' _ (by norm_num)]; norm_num
  · rw [v_kmh, abs_lt]; constructor <;> linarith

example := koraki_mokra.1 0.4 9.81 50 2 (by norm_num)

/-! ## Bolj natančno -/

/-- Izrek o gibalni količini: sprememba G je integral zunanje sile.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#sunek
besedilo: »**izrek o gibalni količini** $\Delta\vec{G} = \int \vec{F}\,\mathrm{d}t$ (sunek sile)« -/
theorem sunek (m t₁ t₂ : ℝ) (v a F : ℝ → V) (hv : ∀ t, HasDerivAt v (a t) t) (hF : ∀ t, F t = m • a t) (hc : Continuous F) :
    m • v t₂ - m • v t₁ = ∫ t in t₁..t₂, F t :=
  (intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun t => m • v t) (fun t _ => by rw [hF]; exact (hv t).const_smul m)
    (hc.intervalIntegrable _ _)).symm

example := sunek 2 0 3 (fun t => t • WithLp.toLp 2 (![1, 0, 0])) (fun _ => (1 : ℝ) • WithLp.toLp 2 (![1, 0, 0])) _ (fun t => (hasDerivAt_id' t).smul_const _)
  (fun _ => rfl) (by fun_prop)

/-- Zaprt sistem brez zunanjih sil: vsota notranjih sil je nič in skupna gibalna količina je stalna.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#ohranitev
besedilo: »za zaprt sistem brez zunanjih sil, skupaj s tretjim zakonom, **ohranitev gibalne količine**: notranje sile se v parih odštejejo« -/
theorem ohranitev {ι : Type} [Fintype ι] {m : ι → ℝ} {x v a : ι → ℝ → V} {N : ι → ι → ℝ → V} (h : Telo m x v a (fun _ _ => 0) N) :
    (∀ t, ∑ i, ∑ j, N i j t = 0) ∧ ∀ t u, ∑ i, m i • v i t = ∑ i, m i • v i u :=
  ⟨fun t => pari (fun i j => N i j t) (fun i j => h.newton3 i j t), stalna fun t => by simpa using telo h t⟩

/-- Dva delca, ki se odbijata.
pomozno -/
theorem telo_zgled2 (e : V) : Telo (fun _ : Fin 2 => 2) (![fun t => t ^ 2 • e, fun t => (-t ^ 2) • e]) (![fun t => (2 * t) • e, fun t => (-(2 * t)) • e])
    (![fun _ => (2 : ℝ) • e, fun _ => (-2 : ℝ) • e]) (fun _ _ => 0) (![![fun _ => 0, fun _ => (4 : ℝ) • e], ![fun _ => (-4 : ℝ) • e, fun _ => 0]]) := by
  refine ⟨fun i t => ?_, fun i t => ?_, fun i t => ?_, fun i j t => ?_⟩
  · fin_cases i
    · simpa using (hasDerivAt_pow 2 t).smul_const e
    · simpa using (hasDerivAt_pow 2 t).neg.smul_const e
  · fin_cases i
    · simpa using ((hasDerivAt_id' t).const_mul 2).smul_const e
    · simpa using ((hasDerivAt_id' t).const_mul 2).neg.smul_const e
  · fin_cases i <;> simp [smul_smul] <;> norm_num
  · fin_cases i <;> fin_cases j <;> simp

example := (ohranitev (telo_zgled2 (WithLp.toLp 2 (![1, 0, 0])))).2 1 0

/-- Kroženje s spremenljivo kotno hitrostjo ω(t), v = rω: pospešek ima komponento v²/r proti središču in komponento dv/dt vzdolž tangente i·e^{iφ}.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#neenakomerno
besedilo: »če se hitrost spreminja, se radialnemu pospešku $v^2/r$ doda tangentni pospešek $a_t = \mathrm{d}v/\mathrm{d}t$.« -/
theorem neenakomerno (r t v' : ℝ) (φ ω v : ℝ → ℝ) (hr : 0 < r) (hφ : ∀ t, HasDerivAt φ (ω t) t) (hv : ∀ t, v t = r * ω t) (hv' : HasDerivAt v v' t) :
    deriv (deriv fun s => (r : ℂ) * Complex.exp (φ s * Complex.I)) t =
      ((v t ^ 2 / r : ℝ) : ℂ) * -Complex.exp (φ t * Complex.I) + (v' : ℂ) * (Complex.I * Complex.exp (φ t * Complex.I)) := by
  have b : ∀ s, HasDerivAt (fun s => Complex.exp (φ s * Complex.I)) (Complex.exp (φ s * Complex.I) * ((ω s : ℂ) * Complex.I)) s :=
    fun s => ((hφ s).ofReal_comp.mul_const Complex.I).cexp
  have e : (deriv fun s => (r : ℂ) * Complex.exp (φ s * Complex.I)) = fun s => (v s : ℂ) * (Complex.I * Complex.exp (φ s * Complex.I)) := by
    funext s; rw [((b s).const_mul (r : ℂ)).deriv, hv]; push_cast; ring
  rw [e]
  refine (hv'.ofReal_comp.mul ((b t).const_mul Complex.I)).deriv.trans ?_
  have k : ((v t ^ 2 / r : ℝ) : ℂ) = v t * ω t := by
    rw [← Complex.ofReal_mul, Complex.ofReal_inj, hv]; field_simp
  rw [k]
  linear_combination (v t * ω t * Complex.exp (φ t * Complex.I) : ℂ) * Complex.I_sq

example := neenakomerno 2 1 2 (fun t => t ^ 2 / 2) (fun t => t) (fun t => 2 * t) (by norm_num) (fun t => by simpa using (hasDerivAt_pow 2 t).div_const 2)
  (fun _ => rfl) (((hasDerivAt_id' 1).const_mul 2).congr_deriv (by norm_num))

/-- Vrednost GM/R² iz lekcije na dve decimalki; od 9,81 se razlikuje.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#formula982
besedilo: »Vrednost $9{,}82\,\mathrm{m/s^2}$, ki jo da formula, se od izmerjene $9{,}81\,\mathrm{m/s^2}$ razlikuje« -/
theorem formula982 : |Gk * MZ / (6371 * 1000) ^ 2 - 9.82| < 0.005 ∧ Gk * MZ / (6371 * 1000) ^ 2 ≠ 9.81 := by
  rw [gm, abs_lt]; norm_num

/-- Radialni pospešek na ekvatorju zaradi vrtenja Zemlje (T = 86 164 s, R = 6371 km).
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#ekvator
besedilo: »za radialni pospešek $\omega^2 R_Z \approx 0{,}034\,\mathrm{m/s^2}$.« -/
theorem ekvator : |(2 * π / 86164) ^ 2 * (6371 * 1000) - 0.034| < 0.0005 := by
  have p := pi_kv
  rw [show (2 * π / 86164) ^ 2 * (6371 * 1000) = π ^ 2 * (4 * 6371000 / 86164 ^ 2) by ring, abs_lt]; constructor <;> norm_num <;> linarith

/-- Padanje z uporom bv: vsaka rešitev enačbe m v' = mg − bv ima limito mg/b.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#koncna-hitrost
besedilo: »diferencialno enačbo $m\dot{v} = mg - bv$ s končno hitrostjo $v_\infty = mg/b$.« -/
theorem koncna_hitrost (m g b : ℝ) (v v' : ℝ → ℝ) (hm : 0 < m) (hb : 0 < b) (hv : ∀ t, HasDerivAt v (v' t) t) (h : ∀ t, m * v' t = m * g - b * v t) :
    Filter.Tendsto v Filter.atTop (nhds (m * g / b)) := by
  have hexp : ∀ t, HasDerivAt (fun t => exp (b / m * t)) (exp (b / m * t) * (b / m)) t := fun t =>
    (((hasDerivAt_id' t).const_mul (b / m)).exp).congr_deriv (by ring)
  have c := stalna (f := fun t => (v t - m * g / b) * exp (b / m * t)) fun t => (((hv t).sub_const (m * g / b)).mul (hexp t)).congr_deriv (by
    have e : v' t = (m * g - b * v t) / m := by rw [eq_div_iff hm.ne', ← h t]; ring
    rw [e]; field_simp; ring)
  have e : v = fun t => m * g / b + (v 0 - m * g / b) * exp (-(b / m * t)) := by
    funext t
    have := c t 0
    simp only [mul_zero, exp_zero, mul_one] at this
    rw [← this, mul_assoc, ← exp_add, add_neg_cancel, exp_zero]; ring
  rw [e]
  have lim : Filter.Tendsto (fun t => exp (-(b / m * t))) Filter.atTop (nhds 0) :=
    Real.tendsto_exp_neg_atTop_nhds_zero.comp (Filter.tendsto_id.const_mul_atTop (by positivity))
  simpa using (lim.const_mul (v 0 - m * g / b)).const_add (m * g / b)

example := koncna_hitrost 1 10 2 (fun _ => 5) (fun _ => 0) (by norm_num) (by norm_num) (fun t => hasDerivAt_const t _) (by norm_num)

/-- pomozno -/
theorem rez36 {F : ℂ} (hF : F = (0.2 : ℝ) * deriv (deriv (lega 0.5 (3 / 0.5))) 0) : ‖F‖ = 3.6 := by
  rw [(radialna_sila 0.2 0.5 3 0 F (by norm_num) (by norm_num) (by norm_num) hF).1]; norm_num

/-! ## Preveri se -/

/-- Kviz 1: omara miruje pri potiskanju z 20 N, meja lepenja k F_N je 30 N.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#kviz1
besedilo: »Omara miruje, zato je vsota sil nič: lepenje je natanko $20\,\mathrm{N}$ in nasprotno sili potiskanja. $30\,\mathrm{N}$ je le zgornja meja.« -/
theorem kviz1 (m g k FN F : ℝ) (h : Tla m g (20 : ℝ) 0 FN F) (hk : k * FN = 30) : F = 20 ∧ |F| ≤ k * FN ∧ F ≠ 30 := by
  have := ((lepenje m g k 20).1 FN F h).1
  rw [hk, this, abs_le]; norm_num

example := kviz1 10 10 0.3 100 20 (tla.2 (by norm_num)) (by norm_num)

/-- Kviz 1: 30 − 20 = 10 ni sila lepenja.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#kviz1-razlika
besedilo: »Odštel si $30\,\mathrm{N} - 20\,\mathrm{N}$; lepenje ni »preostanek« do meje, ampak natanko uravnoteži potiskanje.« -/
theorem kviz1_razlika (m g FN F : ℝ) (h : Tla m g (20 : ℝ) 0 FN F) : (30 - 20 : ℝ) = 10 ∧ F = 20 ∧ F ≠ 30 - 20 := by
  rw [((lepenje m g 1 20).1 FN F h).1]; norm_num

example := kviz1_razlika 10 10 100 20 (tla.2 (by norm_num))

/-- Kviz 2: brez kvadrata hitrosti; prava rezultanta F je druga.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#kviz2-kvadrat
besedilo: »Hitrosti nisi kvadriral: $0{,}20 \cdot 3{,}0/0{,}50 = 1{,}2$. Radialni pospešek je $v^2/r$.« -/
theorem kviz2_kvadrat (F : ℂ) (hF : F = (0.2 : ℝ) * deriv (deriv (lega 0.5 (3 / 0.5))) 0) : (0.2 * 3 / 0.5 : ℝ) = 1.2 ∧
    ‖deriv (deriv (lega 0.5 (3 / 0.5))) 0‖ = 3 ^ 2 / 0.5 ∧ ‖F‖ ≠ 0.2 * 3 / 0.5 := by
  refine ⟨by norm_num, ?_, by rw [rez36 hF]; norm_num⟩
  rw [(lega_normi _ _ _ (by norm_num) (by norm_num)).2]; norm_num

example := kviz2_kvadrat _ rfl

/-- Kviz 2: množenje s polmerom; splošno je pri isti hitrosti in večjem polmeru sila manjša.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#kviz2-polmer
besedilo: »S polmerom si množil namesto delil: $0{,}20 \cdot 9{,}0 \cdot 0{,}50 = 0{,}90$. Večji polmer pri isti hitrosti pomeni manjšo silo.« -/
theorem kviz2_polmer (F : ℂ) (hF : F = (0.2 : ℝ) * deriv (deriv (lega 0.5 (3 / 0.5))) 0) : (0.2 * 9 * 0.5 : ℝ) = 0.9 ∧ ‖F‖ ≠ 0.2 * 9 * 0.5 ∧
    ∀ m v r r' : ℝ, 0 < m → 0 < v → 0 < r → r < r' → m * v ^ 2 / r' < m * v ^ 2 / r := by
  refine ⟨by norm_num, by rw [rez36 hF]; norm_num, fun m v r r' hm hv hr h => div_lt_div_of_pos_left (by positivity) hr h⟩

example := (kviz2_polmer _ rfl).2.2 1 2 3 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 2, odgovor.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#kviz2
besedilo: »$F_r = mv^2/r = 0{,}20 \cdot 9{,}0 / 0{,}50\,\mathrm{N} = 3{,}6\,\mathrm{N}$. Odgovor $1{,}2\,\mathrm{N}$ dobiš, če hitrosti ne kvadriraš.« -/
theorem kviz2 (F : ℂ) (hF : F = (0.2 : ℝ) * deriv (deriv (lega 0.5 (3 / 0.5))) 0) : ‖F‖ = 0.2 * 3 ^ 2 / 0.5 ∧ (0.2 * 9 / 0.5 : ℝ) = 3.6 ∧
    ‖F‖ = 3.6 ∧ (0.2 * 3 / 0.5 : ℝ) = 1.2 := by
  rw [rez36 hF]; norm_num

example := kviz2 _ rfl

/-- Kviz 3: če je Q' dvakrat dlje od P kot Q, je sila četrtina.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#kviz3
besedilo: »Sila je obratno sorazmerna s kvadratom razdalje: $1/2^2 = 1/4$.« -/
theorem kviz3 (G m₁ m₂ : ℝ) (P Q Q' : V) (h : P ≠ Q) (hG : 0 ≤ G * m₁ * m₂) (h2 : ‖Q' - P‖ = 2 * ‖Q - P‖) :
    ‖grav G m₁ m₂ P Q'‖ = 1 / 2 ^ 2 * ‖grav G m₁ m₂ P Q‖ ∧ (1 / 2 ^ 2 : ℝ) = 1 / 4 := by
  have q : 0 < ‖Q - P‖ := norm_pos_iff.2 (sub_ne_zero.2 h.symm)
  have h' : P ≠ Q' := by rintro rfl; rw [sub_self, norm_zero] at h2; linarith
  rw [grav_norma _ _ _ _ _ h hG, grav_norma _ _ _ _ _ h' hG, h2]
  exact ⟨by field_simp, by norm_num⟩

example := kviz3 1 1 2 0 (WithLp.toLp 2 (![1, 0, 0])) ((2 : ℝ) • WithLp.toLp 2 (![1, 0, 0])) (fun h => by simpa using congrArg (fun x : V => x 0) h)
  (by norm_num) (by rw [sub_zero, sub_zero, norm_smul]; norm_num)

/-- Kviz 4: teža ni normalna sila v pospešenem dvigalu, ta je večja.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#kviz4-teza
besedilo: »To je teža $mg$. Dvigalo pospešuje, zato vsota sil ni nič in mora biti $F_N$ večja od teže.« -/
theorem kviz4_teza (m g a FN : ℝ) (hm : 0 < m) (ha : 0 < a) (h : FN - m * g = m * a) : |(60 * 9.81 : ℝ) - 589| < 0.5 ∧ FN - m * g ≠ 0 ∧ m * g < FN := by
  have : 0 < m * a := by positivity
  exact ⟨by rw [abs_lt]; norm_num, by rw [h]; exact this.ne', by linarith⟩

example := kviz4_teza 60 9.81 2 708.6 (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 4: m(g − a) = 468,6 je normalna sila pri pospešku 2,0 navzdol, ne navzgor.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#kviz4-navzdol
besedilo: »Pospešek si odštel, kot da bi dvigalo pospeševalo navzdol: $m(g - a)$.« -/
theorem kviz4_navzdol (FN FN' : ℝ) (h : FN - 60 * 9.81 = 60 * 2) (h' : FN' - 60 * 9.81 = 60 * (-2)) : FN' = 60 * (9.81 - 2) ∧
    |(60 * (9.81 - 2) : ℝ) - 469| < 0.5 ∧ FN ≠ FN' := by
  refine ⟨by linarith, by rw [abs_lt]; norm_num, fun e => by linarith⟩

example := kviz4_navzdol 708.6 468.6 (by norm_num) (by norm_num)

/-- Kviz 4, odgovor.
trditev: UNI-ULFKKT-FIZ/newtonovi-zakoni-in-sile#kviz4
besedilo: »$F_N - mg = ma$, torej $F_N = m(g + a) = 60 \cdot 11{,}81\,\mathrm{N} \approx 709\,\mathrm{N}$. $589\,\mathrm{N}$ je teža, $469\,\mathrm{N}$ bi bila pri pospešku navzdol.« -/
theorem kviz4 (FN FN' : ℝ) (h : FN - 60 * 9.81 = 60 * 2) (h' : FN' - 60 * 9.81 = 60 * (-2)) : FN = 60 * (9.81 + 2) ∧
    (60 * (9.81 + 2) : ℝ) = 60 * 11.81 ∧ |FN - 709| < 0.5 ∧ |(60 * 9.81 : ℝ) - 589| < 0.5 ∧ |FN' - 469| < 0.5 := by
  have e : FN = 708.6 := by linarith
  have e' : FN' = 468.6 := by linarith
  rw [e, e']; simp only [abs_lt]; norm_num

example := kviz4 708.6 468.6 (by norm_num) (by norm_num)

end Evklid.Lekcije.UNI_ULFKKT_FIZ.NewtonoviZakoniInSile
