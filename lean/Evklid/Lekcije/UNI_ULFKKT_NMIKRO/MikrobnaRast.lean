/-
vir: content/lessons/UNI-ULFKKT-NMIKRO/mikrobna-rast.md
sha256: ba8372f4663654fd6f7a6ed9e8b73a8b280448304c5dc51c289c0ea762252f6d
Model: število celic N(t) je pozitivna realna funkcija časa (kot v lekciji: »število raste zvezno«), časi so realna števila v minutah (razen kjer piše h), koncentracije
v celicah na mL ali na g; enote so izpuščene. Eksponentna rast (`Rast`) je zakon modela: specifična hitrost rasti je ves čas enaka (N' = μN z istim μ) in N(g) = 2N(0); obrazec
N = N₀·2^(t/g), generacijski čas iz dveh meritev in μ = ln 2/g so iz njega izpeljani. `Kultura` ima pred eksponentno fazo še lag fazo s stalnim številom celic. Štetje kolonij: vsaka
kolonija je zrasla iz ene kolonijske enote. log je log₁₀. »≈« (in »=« pri zaokroženih logaritmih) so meje na pol enote zadnjega zapisanega mesta.
Podvajanje v vsakem intervalu dolžine g samo po sebi ne da obrazca za necele t/g (protiprimer `protiprimer_podvajanja`), zato `Rast` zahteva stalen μ.
Ni v Leanu: da celice res rastejo po tem modelu, biologija faz, gojišča in agar, vzroki za faze, statistika štetja kolonij (30–300), meja za enterotoksin, kemostat, zgodba, risba,
uporaba v stroki, besedila nalog, navodila korakov; sklep, da gojišče ne vpliva na naklon, je dokazan le kot lastnost Monodove enačbe.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option exponentiation.threshold 2000

@[expose] public section

namespace Evklid.Lekcije.UNI_ULFKKT_NMIKRO.MikrobnaRast

open Filter Topology

/-! ## Orodje -/

/-- Desetiški logaritem. -/
noncomputable def lg (x : ℝ) : ℝ := Real.logb 10 x

/-- pomozno -/
theorem lg_pot (n : ℤ) : lg ((10 : ℝ) ^ n) = n := by
  rw [lg, Real.logb, Real.log_zpow, mul_div_assoc, div_self (Real.log_pos (by norm_num)).ne', mul_one]

/-- Meji za log₁₀ x iz celih potenc.
pomozno -/
theorem lgt {x t e : ℝ} (q q' : ℕ) (a b : ℤ)
    (h : 0 < x ∧ 0 < q ∧ 0 < q' ∧ (10 : ℝ) ^ a < x ^ q ∧ x ^ q' < (10 : ℝ) ^ b ∧ t - e ≤ (a : ℝ) / q ∧ (b : ℝ) / q' ≤ t + e) : |lg x - t| < e := by
  obtain ⟨hx, hq, hq', A, B, T1, T2⟩ := h
  have k1 := (Real.logb_lt_logb_iff (b := 10) (by norm_num) (zpow_pos (by norm_num) a) (pow_pos hx q)).2 A
  have k2 := (Real.logb_lt_logb_iff (b := 10) (by norm_num) (pow_pos hx q') (zpow_pos (by norm_num) b)).2 B
  have p := lg_pot
  unfold lg at p ⊢
  rw [p, Real.logb_pow] at k1 k2
  have m1 : (a : ℝ) / q < Real.logb 10 x := by rw [div_lt_iff₀ (by exact_mod_cast hq)]; linarith
  have m2 : Real.logb 10 x < (b : ℝ) / q' := by rw [lt_div_iff₀ (by exact_mod_cast hq')]; linarith
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem lg2 : 0.30102 < lg 2 ∧ lg 2 < 0.30104 := by
  have := abs_lt.1 (lgt (x := 2) (t := 0.30103) (e := 0.00001) 196 289 59 87 (by norm_num))
  constructor <;> linarith [this.1, this.2]

/-- pomozno -/
theorem lg2p : 0 < lg 2 := by linarith [lg2.1]

/-- pomozno -/
theorem lg_mul {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : lg (a * b) = lg a + lg b := Real.logb_mul ha.ne' hb.ne'

/-- pomozno -/
theorem lg_div {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : lg (a / b) = lg a - lg b := Real.logb_div ha.ne' hb.ne'

/-- pomozno -/
theorem lg_dva (n : ℝ) : lg ((2 : ℝ) ^ n) = n * lg 2 := Real.logb_rpow_eq_mul_logb_of_pos (by norm_num)

/-- pomozno -/
theorem lg_inj {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : lg a = lg b ↔ a = b :=
  ⟨fun h => Real.logb_injOn_pos (by norm_num : (1 : ℝ) < 10) ha hb h, fun h => by rw [h]⟩

/-- pomozno -/
theorem dvap (x : ℝ) : 0 < (2 : ℝ) ^ x := Real.rpow_pos_of_pos (by norm_num) x

/-- Število generacij iz razmerja.
pomozno -/
theorem gen {N₀ N n : ℝ} (h0 : 0 < N₀) (hN : 0 < N) : N = N₀ * 2 ^ n ↔ n = (lg N - lg N₀) / lg 2 := by
  rw [← lg_inj hN (mul_pos h0 (dvap n)), lg_mul h0 (dvap n), lg_dva, eq_div_iff lg2p.ne']
  constructor <;> intro h <;> linarith

/-- pomozno -/
theorem dva_inj {x y : ℝ} : (2 : ℝ) ^ x = 2 ^ y ↔ x = y :=
  (Real.strictMono_rpow_of_base_gt_one (by norm_num : (1 : ℝ) < 2)).injective.eq_iff

/-- pomozno -/
theorem dva_ln (x : ℝ) : (2 : ℝ) ^ x = Real.exp (Real.log 2 * x) := Real.rpow_def_of_pos (by norm_num) x

/-- Eksponentna rast z generacijskim časom g: vsaka celica se ves čas deli enako hitro in nobena ne odmre (specifična hitrost rasti μ je stalna), v času g se število podvoji. -/
structure Rast (g : ℝ) (N : ℝ → ℝ) : Prop where
  gpoz : 0 < g
  zac : 0 < N 0
  stalna : ∃ μ : ℝ, ∀ t, HasDerivAt N (μ * N t) t
  podvoji : N g = 2 * N 0

/-- pomozno -/
theorem eks {μ : ℝ} {N : ℝ → ℝ} (h : ∀ t, HasDerivAt N (μ * N t) t) (t : ℝ) : N t = N 0 * Real.exp (μ * t) := by
  have k : ∀ s, HasDerivAt (fun s => N s * Real.exp (-(μ * s))) 0 s := fun s => by
    have e : HasDerivAt (fun s => Real.exp (-(μ * s))) (Real.exp (-(μ * s)) * -(μ * 1)) s := (((hasDerivAt_id' s).const_mul μ).neg).exp
    exact ((h s).mul e).congr_deriv (by ring)
  have c := is_const_of_deriv_eq_zero (fun s => (k s).differentiableAt) (fun s => (k s).deriv) t 0
  simp only [mul_zero, neg_zero, Real.exp_zero, mul_one] at c
  rw [← c, mul_assoc, ← Real.exp_add, neg_add_cancel, Real.exp_zero, mul_one]

/-- pomozno -/
theorem zakon {g : ℝ} {N : ℝ → ℝ} (h : Rast g N) (t : ℝ) : N t = N 0 * 2 ^ (t / g) := by
  obtain ⟨μ, hμ⟩ := h.stalna
  have e : Real.exp (μ * g) = 2 := by
    have := h.podvoji
    rw [eks hμ g, mul_comm] at this
    exact mul_right_cancel₀ h.zac.ne' this
  have m : μ * g = Real.log 2 := by rw [← e, Real.log_exp]
  rw [eks hμ t, dva_ln, ← m]
  congr 2; field_simp [h.gpoz.ne']

/-- pomozno -/
theorem zgled {g N₀ : ℝ} (hg : 0 < g) (h0 : 0 < N₀) : Rast g (fun t => N₀ * 2 ^ (t / g)) where
  gpoz := hg
  zac := mul_pos h0 (dvap _)
  stalna := ⟨Real.log 2 / g, fun t => by
    have e : HasDerivAt (fun t => Real.exp (Real.log 2 * (t / g))) (Real.exp (Real.log 2 * (t / g)) * (Real.log 2 * (1 / g))) t :=
      (((hasDerivAt_id' t).div_const g).const_mul (Real.log 2)).exp
    simp only [dva_ln]
    exact (e.const_mul N₀).congr_deriv (by ring)⟩
  podvoji := by simp only [zero_div, div_self hg.ne', Real.rpow_zero, Real.rpow_one]; ring

/-- pomozno -/
theorem zakon_k {g t : ℝ} {N : ℝ → ℝ} (h : Rast g N) (k : ℕ) (e : t = k * g) : N t = N 0 * 2 ^ k := by
  rw [zakon h, e, mul_div_cancel_right₀ _ h.gpoz.ne', Real.rpow_natCast]

/-- pomozno -/
theorem poz {g : ℝ} {N : ℝ → ℝ} (h : Rast g N) (t : ℝ) : 0 < N t := by rw [zakon h]; exact mul_pos h.zac (dvap _)

/-- pomozno -/
theorem gen_t {g : ℝ} {N : ℝ → ℝ} (h : Rast g N) (t : ℝ) : t / g = (lg (N t) - lg (N 0)) / lg 2 := (gen h.zac (poz h t)).1 (zakon h t)

/-- pomozno -/
theorem premica {g : ℝ} {N : ℝ → ℝ} (h : Rast g N) (t : ℝ) : lg (N t) = lg (N 0) + lg 2 / g * t := by
  have := gen_t h t
  rw [eq_div_iff lg2p.ne'] at this
  linear_combination -this

/-- Zaprta kultura do konca eksponentne faze (`kon`): do časa `lag` je celic N₀, nato rastejo eksponentno z generacijskim časom g. -/
structure Kultura (N₀ lag kon g : ℝ) (N : ℝ → ℝ) : Prop where
  lag0 : 0 ≤ lag
  poz0 : 0 < N₀
  miruje : ∀ t, 0 ≤ t → t ≤ lag → N t = N₀
  raste : ∃ E, Rast g E ∧ ∀ t, lag ≤ t → t ≤ kon → N t = E t

/-- pomozno -/
theorem kult {N₀ lag kon g : ℝ} {N : ℝ → ℝ} (h : Kultura N₀ lag kon g N) (t : ℝ) (h1 : lag ≤ t) (h2 : t ≤ kon) :
    0 < g ∧ N t = N₀ * 2 ^ ((t - lag) / g) := by
  obtain ⟨E, hE, e⟩ := h.raste
  refine ⟨hE.gpoz, ?_⟩
  have a : N₀ = E 0 * 2 ^ (lag / g) := by rw [← zakon hE, ← e lag le_rfl (h1.trans h2), h.miruje lag h.lag0 le_rfl]
  rw [e t h1 h2, zakon hE, a, mul_assoc, ← Real.rpow_add (by norm_num)]
  congr 2; ring

/-- pomozno -/
theorem kult_zgled {N₀ lag kon g : ℝ} (hg : 0 < g) (hl : 0 ≤ lag) (h0 : 0 < N₀) : Kultura N₀ lag kon g (fun t => N₀ * 2 ^ (max (t - lag) 0 / g)) where
  lag0 := hl
  poz0 := h0
  miruje t _ h := by beta_reduce; rw [max_eq_right (by linarith), zero_div, Real.rpow_zero, mul_one]
  raste := ⟨_, zgled (N₀ := N₀ * 2 ^ (-lag / g)) hg (mul_pos h0 (dvap _)), fun t h _ => by
    beta_reduce; rw [max_eq_left (by linarith), mul_assoc, ← Real.rpow_add (by norm_num)]; congr 2; ring⟩

/-- pomozno -/
theorem kult_gen {N₀ lag kon g : ℝ} {N : ℝ → ℝ} (h : Kultura N₀ lag kon g N) (t : ℝ) (h1 : lag ≤ t) (h2 : t ≤ kon) :
    t = lag + g * ((lg (N t) - lg N₀) / lg 2) := by
  obtain ⟨hg, e⟩ := kult h t h1 h2
  rw [← (gen h.poz0 (by rw [e]; exact mul_pos h.poz0 (dvap _))).1 e]
  field_simp; ring

/-- Specifična hitrost rasti iz generacijskega časa.
pomozno -/
theorem mi {g μ : ℝ} {N : ℝ → ℝ} (h : Rast g N) (e : ∀ t, N t = N 0 * Real.exp (μ * t)) : Real.exp (μ * g) = 2 ∧ μ = Real.log 2 / g := by
  have a : Real.exp (μ * g) = 2 := by
    have := h.podvoji
    rw [e g, mul_comm] at this
    exact mul_right_cancel₀ h.zac.ne' this
  refine ⟨a, ?_⟩
  rw [eq_div_iff h.gpoz.ne', ← a, Real.log_exp]

/-- Funkcija 2^t·(2 + sin 2πt) se podvoji v vsakem intervalu dolžine 1, a pri t = 1/4 ni enaka N₀·2^t: samo podvajanje na g ne da obrazca za necele t/g.
pomozno -/
theorem protiprimer_podvajanja : ∃ N : ℝ → ℝ, Continuous N ∧ (∀ t, 0 < N t) ∧ (∀ t, N (t + 1) = 2 * N t) ∧ N (1 / 4) ≠ N 0 * 2 ^ ((1 / 4 : ℝ) / 1) := by
  refine ⟨fun t => 2 ^ t * (2 + Real.sin (2 * Real.pi * t)), ?_, fun t => ?_, fun t => ?_, ?_⟩
  · exact (Real.continuous_const_rpow (by norm_num)).mul (by fun_prop)
  · exact mul_pos (dvap t) (by linarith [Real.neg_one_le_sin (2 * Real.pi * t)])
  · beta_reduce
    rw [Real.rpow_add (by norm_num), Real.rpow_one, show 2 * Real.pi * (t + 1) = 2 * Real.pi * t + 2 * Real.pi by ring, Real.sin_add_two_pi]; ring
  · beta_reduce
    rw [show 2 * Real.pi * (1 / 4) = Real.pi / 2 by ring, Real.sin_pi_div_two, mul_zero, Real.sin_zero, Real.rpow_zero, div_one]
    have := dvap (1 / 4)
    intro h; linarith

/-! ## Uvod in razlaga -/

/-- Uvod: v dveh dneh (48 · 60 minut) pri g = 20 min iz ene celice nastane 2¹⁴⁴ celic.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#dva-dni
besedilo: »v dveh dneh nastalo približno $2{,}2 \cdot 10^{43}$ celic« -/
theorem dva_dni {N : ℝ → ℝ} (h : Rast 20 N) (h0 : N 0 = 1) : N (48 * 60) = 2 ^ 144 ∧ |N (48 * 60) - 2.2 * 10 ^ 43| < 0.05 * 10 ^ 43 := by
  have e : N (48 * 60) = 2 ^ 144 := by rw [zakon_k h 144 (by norm_num), h0, one_mul]
  exact ⟨e, by rw [e, abs_lt]; constructor <;> norm_num⟩
example := dva_dni (zgled (g := 20) (N₀ := 1) (by norm_num) (by norm_num)) (by norm_num)

/-- Preglednica: prištevanje (P) in podvajanje (D) po korakih 20 minut iz 1000 celic.
pomozno -/
theorem korak {P D : ℕ → ℝ} (p0 : P 0 = 1000) (d0 : D 0 = 1000) (hp : ∀ k, P (k + 1) = P k + 1000) (hd : ∀ k, D (k + 1) = 2 * D k) (k : ℕ) :
    P k = 1000 * (k + 1) ∧ D k = 1000 * 2 ^ k := by
  induction k with
  | zero => simp [p0, d0]
  | succ n ih => rw [hp, hd, ih.1, ih.2]; push_cast; constructor <;> ring

/-- pomozno -/
theorem korak_zgled : (∀ k : ℕ, (fun k : ℕ => 1000 * ((k : ℝ) + 1)) (k + 1) = (fun k : ℕ => 1000 * ((k : ℝ) + 1)) k + 1000) ∧
    ∀ k : ℕ, (fun k : ℕ => (1000 : ℝ) * 2 ^ k) (k + 1) = 2 * (fun k : ℕ => (1000 : ℝ) * 2 ^ k) k :=
  ⟨fun k => by push_cast; ring, fun k => by beta_reduce; ring⟩

/-- Preglednica, 40 minut = 2 koraka po 20 minut: prištevanje da 3000, podvajanje 4000.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#tabela-40
besedilo: »| $40$ | $3000$ | $4000$ |« -/
theorem tabela_40 {P D : ℕ → ℝ} (p0 : P 0 = 1000) (d0 : D 0 = 1000) (hp : ∀ k, P (k + 1) = P k + 1000) (hd : ∀ k, D (k + 1) = 2 * D k)
    (k : ℕ) (hk : 20 * k = 40) : P k = 3000 ∧ D k = 4000 := by
  obtain rfl : k = 2 := by omega
  have := korak p0 d0 hp hd 2; norm_num at this; exact this
example := tabela_40 (P := fun k => 1000 * ((k : ℝ) + 1)) (D := fun k => (1000 : ℝ) * 2 ^ k) (by norm_num) (by norm_num) korak_zgled.1 korak_zgled.2 2 (by norm_num)

/-- Preglednica, 60 minut = 3 koraki.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#tabela-60
besedilo: »| $60$ | $4000$ | $8000$ |« -/
theorem tabela_60 {P D : ℕ → ℝ} (p0 : P 0 = 1000) (d0 : D 0 = 1000) (hp : ∀ k, P (k + 1) = P k + 1000) (hd : ∀ k, D (k + 1) = 2 * D k)
    (k : ℕ) (hk : 20 * k = 60) : P k = 4000 ∧ D k = 8000 := by
  obtain rfl : k = 3 := by omega
  have := korak p0 d0 hp hd 3; norm_num at this; exact this
example := tabela_60 (P := fun k => 1000 * ((k : ℝ) + 1)) (D := fun k => (1000 : ℝ) * 2 ^ k) (by norm_num) (by norm_num) korak_zgled.1 korak_zgled.2 3 (by norm_num)

/-- Preglednica, 120 minut = 6 korakov; razmerje obeh napovedi je 64000 : 7000 ≈ 9.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#tabela-120
besedilo: »| $120$ | $7000$ | $64\,000$ |« -/
theorem tabela_120 {P D : ℕ → ℝ} (p0 : P 0 = 1000) (d0 : D 0 = 1000) (hp : ∀ k, P (k + 1) = P k + 1000) (hd : ∀ k, D (k + 1) = 2 * D k)
    (k : ℕ) (hk : 20 * k = 120) : P k = 7000 ∧ D k = 64000 ∧ |D k / P k - 9| < 0.5 := by
  obtain rfl : k = 6 := by omega
  have := korak p0 d0 hp hd 6; norm_num at this
  rw [this.1, this.2]; norm_num
example := tabela_120 (P := fun k => 1000 * ((k : ℝ) + 1)) (D := fun k => (1000 : ℝ) * 2 ^ k) (by norm_num) (by norm_num) korak_zgled.1 korak_zgled.2 6 (by norm_num)

/-- Po 3 urah (180 min) je 9 podvojitev; prištevanje po 1000 na 20 minut da v 9 korakih 10 000.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#tri-ure
besedilo: »$3$ ure so $9$ podvojitev, zato je celic $1000 \cdot 2^9 = 512\,000$. S prištevanjem bi dobil le $10\,000$.« -/
theorem tri_ure {N : ℝ → ℝ} (h : Rast 20 N) (h0 : N 0 = 1000) {P : ℕ → ℝ} (p0 : P 0 = 1000) (hp : ∀ k, P (k + 1) = P k + 1000) :
    (3 * 60 : ℝ) = 9 * 20 ∧ N (3 * 60) = 1000 * 2 ^ 9 ∧ N (3 * 60) = 512000 ∧ P 9 = 10000 := by
  have e := zakon_k h 9 (t := 3 * 60) (by norm_num)
  rw [h0] at e
  refine ⟨by norm_num, e, by rw [e]; norm_num, ?_⟩
  have := (korak (D := fun k => (1000 : ℝ) * 2 ^ k) p0 (by norm_num) hp korak_zgled.2 9).1
  rw [this]; norm_num
example := tri_ure (zgled (g := 20) (N₀ := 1000) (by norm_num) (by norm_num)) (by norm_num) (P := fun k => 1000 * ((k : ℝ) + 1)) (by norm_num) korak_zgled.1

/-- V času t je število generacij (podvojitev) n natanko t/g; v vsakem intervalu dolžine g se število podvoji.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#stevilo-generacij
besedilo: »Če rast traja čas $t$, se zvrsti $n = t/g$ **generacij**.« -/
theorem stevilo_generacij {g : ℝ} {N : ℝ → ℝ} (h : Rast g N) : (∀ t n : ℝ, N t = N 0 * 2 ^ n ↔ n = t / g) ∧ ∀ t, N (t + g) = 2 * N t := by
  refine ⟨fun t n => ?_, fun t => ?_⟩
  · rw [zakon h t, mul_right_inj' h.zac.ne', dva_inj, eq_comm]
  · rw [zakon h, zakon h t, add_div, div_self h.gpoz.ne', Real.rpow_add (by norm_num), Real.rpow_one]; ring
example := stevilo_generacij (zgled (g := 20) (N₀ := 1000) (by norm_num) (by norm_num))

/-- Trditev: iz stalne specifične hitrosti rasti in podvojitve v času g sledi obrazec za vsak (tudi necel) t/g.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#zakon-rasti
besedilo: »$$N = N_0 \cdot 2^n, \qquad n = \frac{t}{g}.$$« -/
theorem zakon_rasti {g N₀ : ℝ} {N : ℝ → ℝ} (h : Rast g N) (h0 : N 0 = N₀) (t n : ℝ) (hn : n = t / g) : N t = N₀ * 2 ^ n := by
  rw [zakon h, h0, hn]
example := zakon_rasti (zgled (g := 20) (N₀ := 1000) (by norm_num) (by norm_num)) rfl 50 2.5 (by norm_num)

/-- Izpeljava po generacijah.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#izpeljava-generacije
besedilo: »Po vsaki generaciji iz vsake celice nastaneta dve, zato je $N_k = 2N_{k-1}$. Po $n$ generacijah je $N_n = 2 \cdot 2 \cdots 2 \cdot N_0 = 2^n N_0$« -/
theorem izpeljava_generacije {N : ℕ → ℝ} (h : ∀ k, 1 ≤ k → N k = 2 * N (k - 1)) (n : ℕ) : N n = (List.replicate n 2).prod * N 0 ∧ N n = 2 ^ n * N 0 := by
  have e : N n = 2 ^ n * N 0 := by
    induction n with
    | zero => simp
    | succ m ih => rw [h (m + 1) (by omega), Nat.add_sub_cancel, ih]; ring
  exact ⟨by rw [List.prod_replicate, e], e⟩
example := izpeljava_generacije (N := fun k => 2 ^ k * 5) (fun k hk => by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hk; simp only [Nat.add_sub_cancel]; ring) 4

/-- Logaritmirani zakon in vrednost log 2.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#logaritmiranje
besedilo: »($\log = \log_{10}$, zato $\log 2 \approx 0{,}301$): $\log N = \log N_0 + n \log 2$« -/
theorem logaritmiranje {g : ℝ} {N : ℝ → ℝ} (h : Rast g N) (t n : ℝ) (hn : n = t / g) : |lg 2 - 0.301| < 0.0005 ∧ lg (N t) = lg (N 0) + n * lg 2 := by
  refine ⟨by rw [abs_lt]; constructor <;> linarith [lg2.1, lg2.2], ?_⟩
  rw [premica h, hn]; ring
example := logaritmiranje (zgled (g := 20) (N₀ := 1000) (by norm_num) (by norm_num)) 50 2.5 (by norm_num)

/-- Iz začetnega števila, števila po času t > 0 in enačbe rasti sta n in g enolično določena.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#generacije-iz-meritev
besedilo: »$$n = \frac{\log N - \log N_0}{\log 2}, \qquad g = \frac{t}{n}$$« -/
theorem generacije_iz_meritev {g : ℝ} {N : ℝ → ℝ} (h : Rast g N) (t : ℝ) (ht : 0 < t) (n : ℝ) :
    (N t = N 0 * 2 ^ n ↔ n = (lg (N t) - lg (N 0)) / lg 2) ∧ (N t = N 0 * 2 ^ n → g = t / n) := by
  refine ⟨gen h.zac (poz h t), fun e => ?_⟩
  have := ((stevilo_generacij h).1 t n).1 e
  rw [this, div_div_cancel₀ ht.ne']
example := generacije_iz_meritev (zgled (g := 20) (N₀ := 1000) (by norm_num) (by norm_num)) 50 (by norm_num) 2.5
example := (generacije_iz_meritev (zgled (g := 20) (N₀ := 1000) (by norm_num) (by norm_num)) 50 (by norm_num) 2.5).2 (by norm_num)

/-- log N(t) je afina funkcija časa z naklonom log 2/g; μ je iz N = N₀e^(μt) natanko ln 2/g.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#log-premica-in-mi
besedilo: »Ista enačba pove, da je graf $\log N$ proti $t$ v eksponentni fazi premica z naklonom $\log 2 / g$. Pogosto rast opišemo s **specifično hitrostjo rasti** $\mu$: $N = N_0\,e^{\mu t}$. Ker je pri $t = g$ število $2N_0$, velja $e^{\mu g} = 2$ in zato $\mu = \dfrac{\ln 2}{g}$.« -/
theorem log_premica_in_mi {g : ℝ} {N : ℝ → ℝ} (h : Rast g N) :
    (∀ s t, s ≠ t → (lg (N t) - lg (N s)) / (t - s) = lg 2 / g) ∧
      ∀ μ, (∀ t, N t = N 0 * Real.exp (μ * t)) → N g = 2 * N 0 ∧ Real.exp (μ * g) = 2 ∧ μ = Real.log 2 / g := by
  refine ⟨fun s t hst => ?_, fun μ e => ⟨h.podvoji, mi h e⟩⟩
  rw [premica h, premica h s, div_eq_iff (sub_ne_zero.2 hst.symm)]; ring
/-- pomozno -/
theorem zgled_e : ∀ t : ℝ, (fun t : ℝ => (1000 : ℝ) * 2 ^ (t / 20)) t = (fun t : ℝ => (1000 : ℝ) * 2 ^ (t / 20)) 0 * Real.exp (Real.log 2 / 20 * t) := fun t => by
  simp only [zero_div, Real.rpow_zero, mul_one]
  rw [dva_ln]; congr 2; ring
example := (log_premica_in_mi (zgled (g := 20) (N₀ := 1000) (by norm_num) (by norm_num))).2 (Real.log 2 / 20) zgled_e
example := (log_premica_in_mi (zgled (g := 20) (N₀ := 1000) (by norm_num) (by norm_num))).1 0 5 (by norm_num)

/-- Enaki časi pomnožijo število z enakim faktorjem, zato je na logaritemski osi v enakih časih enak korak.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#enak-faktor
besedilo: »Eksponentna rast v enakih časih pomnoži število z enakim faktorjem, zato je tam ravna črta.« -/
theorem enak_faktor {g : ℝ} {N : ℝ → ℝ} (h : Rast g N) (s t d : ℝ) : N (s + d) / N s = N (t + d) / N t ∧ lg (N (s + d)) - lg (N s) = lg (N (t + d)) - lg (N t) := by
  refine ⟨?_, by simp only [premica h (_ + d), premica h s, premica h t]; ring⟩
  have k : ∀ u, N (u + d) / N u = 2 ^ (d / g) := fun u => by
    rw [div_eq_iff (poz h u).ne', zakon h (u + d), zakon h u, add_div, Real.rpow_add (by norm_num)]; ring
  rw [k, k]
example := enak_faktor (zgled (g := 20) (N₀ := 1000) (by norm_num) (by norm_num)) 0 30 10

/-- Trajanje lag faze iz grafa: E je eksponentna rast, ki sovpada s kulturo v eksponentni fazi; njena (nazaj podaljšana) premica log E seka log N₀ natanko pri t = lag.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#odcitek-lag
besedilo: »Trajanje lag faze $t_\mathrm{lag}$ odčitamo kot čas, pri katerem premica eksponentne faze, podaljšana nazaj, seka vodoravno črto $\log N_0$.« -/
theorem odcitek_lag {N₀ lag kon g : ℝ} {N E : ℝ → ℝ} (h : Kultura N₀ lag kon g N) (hk : lag < kon) (hE : Rast g E) (e : ∀ t, lag ≤ t → t ≤ kon → N t = E t) (t : ℝ) :
    lg (E t) = lg N₀ ↔ t = lag := by
  have a : lg N₀ = lg (E 0) + lg 2 / g * lag := by rw [← premica hE, ← e lag le_rfl hk.le, h.miruje lag h.lag0 le_rfl]
  have k : lg 2 / g ≠ 0 := div_ne_zero lg2p.ne' hE.gpoz.ne'
  rw [premica hE, a, add_right_inj, mul_right_inj' k]
/-- pomozno -/
theorem kz : Kultura 200 60 330 30 (fun t => 200 * 2 ^ (max (t - 60) 0 / 30)) := kult_zgled (by norm_num) (by norm_num) (by norm_num)
example := odcitek_lag (E := fun t => (200 * 2 ^ ((-60 : ℝ) / 30)) * 2 ^ (t / 30)) kz (by norm_num) (zgled (by norm_num) (mul_pos (by norm_num) (dvap _))) (fun t h _ => by
  beta_reduce; rw [max_eq_left (by linarith), mul_assoc, ← Real.rpow_add (by norm_num)]; congr 2; ring) 5

/-- V eksponentni fazi kulture je graf log N ravna črta z naklonom log 2/g.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#faza-ravna-crta
besedilo: »Na logaritemski osi je to ravna črta.« -/
theorem faza_ravna_crta {N₀ lag kon g : ℝ} {N : ℝ → ℝ} (h : Kultura N₀ lag kon g N) (t : ℝ) (h1 : lag ≤ t) (h2 : t ≤ kon) :
    lg (N t) = lg N₀ + lg 2 / g * (t - lag) := by
  obtain ⟨hg, e⟩ := kult h t h1 h2
  rw [e, lg_mul h.poz0 (dvap _), lg_dva]; ring
example := faza_ravna_crta kz 100 (by norm_num) (by norm_num)

/-- Štetje kolonij: vzorec s c CFU/mL razredčimo na delež D, nanesemo V mL in zraste K kolonij (vsaka iz ene enote). -/
def Plosca (c D V K : ℝ) : Prop := K = (c * D) * V

/-- V razredčitvi 10⁻⁵ je 87/0,1 = 870 celic na mL, v vzorcu 10⁵-krat več.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#kolonije-87
besedilo: »če iz razredčitve $10^{-5}$ nanesemo $0{,}1\,\mathrm{mL}$ in zraste $87$ kolonij, je v razredčitvi $870$ živih celic na mililiter. Vzorec je bil razredčen $10^{5}$-krat, zato je bilo v njem $870 \cdot 10^{5} = 8{,}7 \cdot 10^{7}$ kolonijskih enot (CFU) na mililiter.« -/
theorem kolonije_87 (c : ℝ) (h : Plosca c (10 ^ (-5 : ℤ)) 0.1 87) : c * 10 ^ (-5 : ℤ) = 870 ∧ c = 870 * 10 ^ 5 ∧ c = 8.7 * 10 ^ 7 := by
  have e : c = 8.7 * 10 ^ 7 := by unfold Plosca at h; norm_num at h ⊢; linarith
  rw [e]; norm_num
example := kolonije_87 (8.7 * 10 ^ 7) (by unfold Plosca; norm_num)

/-- Splošni obrazec za koncentracijo iz števila kolonij.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#kolonije-splosno
besedilo: »Splošno: če iz razredčitve s faktorjem $D$ (npr. $D = 10^{-5}$) nanesemo prostornino $V$ in zraste $K$ kolonij, je koncentracija v vzorcu $\dfrac{K}{V \cdot D}$ CFU/mL« -/
theorem kolonije_splosno (c D V K : ℝ) (hD : 0 < D) (hV : 0 < V) : Plosca c D V K ↔ c = K / (V * D) := by
  unfold Plosca; rw [eq_div_iff (by positivity)]; constructor <;> intro h <;> linarith
example := kolonije_splosno 870 0.1 0.1 8.7 (by norm_num) (by norm_num)

/-! ## Rešeni primeri -/

/-- Obrazca, uporabljena skupaj: čas t = n·g da N₀·2ⁿ in obratno.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#obrazca-n-in-n
besedilo: »$n = \dfrac{t}{g}$, $N = N_0 \cdot 2^n$« -/
theorem obrazca_n_in_N {g : ℝ} {N : ℝ → ℝ} (h : Rast g N) (t n : ℝ) : (n = t / g ↔ N t = N 0 * 2 ^ n) ∧ (n = t / g ↔ t = n * g) :=
  ⟨((stevilo_generacij h).1 t n).symm, (eq_div_iff h.gpoz.ne').trans eq_comm⟩
example := obrazca_n_in_N (zgled (g := 20) (N₀ := 500) (by norm_num) (by norm_num)) 120 6

/-- Primer 1, korak 1: v 2 h = 120 min je natanko 6 generacij.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#primer1-generacije
besedilo: »Število generacij: $n = \dfrac{120\,\mathrm{min}}{20\,\mathrm{min}} = 6$.« -/
theorem primer1_generacije {N : ℝ → ℝ} (h : Rast 20 N) (n : ℝ) : N (2 * 60) = N 0 * 2 ^ n ↔ n = 6 := by
  rw [(stevilo_generacij h).1]; norm_num
example := primer1_generacije (zgled (g := 20) (N₀ := 500) (by norm_num) (by norm_num)) 6

/-- Primer 1, korak 2: v 120 minutah se število poveča 2⁶ = 64-krat.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#primer1-faktor
besedilo: »Celice se v vsaki generaciji podvojijo: $2^6 = 64$.« -/
theorem primer1_faktor {N : ℝ → ℝ} (h : Rast 20 N) : N 120 / N 0 = 2 ^ 6 ∧ N 120 / N 0 = 64 := by
  have e : N 120 / N 0 = 2 ^ 6 := by rw [zakon_k h 6 (by norm_num), mul_div_cancel_left₀ _ h.zac.ne']
  exact ⟨e, by rw [e]; norm_num⟩
example := primer1_faktor (zgled (g := 20) (N₀ := 500) (by norm_num) (by norm_num))

/-- Primer 1, korak 3.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#primer1-izid
besedilo: »$N = 500 \cdot 64 = 32\,000$.« -/
theorem primer1_izid {N : ℝ → ℝ} (h : Rast 20 N) (h0 : N 0 = 500) : N 120 = 500 * 64 ∧ N 120 = 32000 := by
  rw [zakon_k h 6 (by norm_num), h0]; norm_num
example := primer1_izid (zgled (g := 20) (N₀ := 500) (by norm_num) (by norm_num)) (by norm_num)

/-- Obrazca za meritvi ob poljubnih časih s < u v eksponentni fazi (t = u − s).
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#primer2-obrazca
besedilo: »$n = \dfrac{\log N - \log N_0}{\log 2}$, $g = \dfrac{t}{n}$« -/
theorem primer2_obrazca {g : ℝ} {N : ℝ → ℝ} (h : Rast g N) (s u n : ℝ) (hsu : s < u) (hn : n = (lg (N u) - lg (N s)) / lg 2) : N u = N s * 2 ^ n ∧ g = (u - s) / n := by
  have a := (gen (poz h s) (poz h u)).2 hn
  refine ⟨a, ?_⟩
  have e : n = (u - s) / g := by rw [hn, sub_div, sub_div, gen_t h u, gen_t h s]; ring
  rw [e, div_div_cancel₀ (sub_pos.2 hsu).ne']
example := primer2_obrazca (zgled (g := 20) (N₀ := 1000) (by norm_num) (by norm_num)) 10 50 _ (by norm_num) rfl

/-- Primer 2, korak 1: logaritma obeh meritev, zaokrožena na tri decimalke.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#primer2-logaritma
besedilo: »Logaritma: $\log N \approx 6{,}107$ in $\log N_0 \approx 4{,}301$.« -/
theorem primer2_logaritma : |lg (1.28 * 10 ^ 6) - 6.107| < 0.0005 ∧ |lg (2.0 * 10 ^ 4) - 4.301| < 0.0005 :=
  ⟨lgt 28 121 171 739 (by norm_num), lgt 103 73 443 314 (by norm_num)⟩

/-- Primer 2, korak 2: razlika zaokroženih logaritmov; tudi točna razlika je 1,806 na tri decimalke.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#primer2-razlika
besedilo: »Razlika: $6{,}107 - 4{,}301 = 1{,}806$.« -/
theorem primer2_razlika : (6.107 - 4.301 : ℝ) = 1.806 ∧ |lg (1.28 * 10 ^ 6) - lg (2.0 * 10 ^ 4) - 1.806| < 0.0005 := by
  refine ⟨by norm_num, ?_⟩
  rw [← lg_div (by norm_num) (by norm_num), show (1.28 * 10 ^ 6 / (2.0 * 10 ^ 4) : ℝ) = 2 ^ (6 : ℝ) by norm_num, lg_dva, abs_lt]
  constructor <;> linarith [lg2.1, lg2.2]

/-- Primer 2, korak 3: izid iz zaokroženih vrednosti je 6, prav tako točno število generacij.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#primer2-generacije
besedilo: »Število generacij: $n = \dfrac{1{,}806}{0{,}301} \approx 6$.« -/
theorem primer2_generacije : (1.806 / 0.301 : ℝ) = 6 ∧ (lg (1.28 * 10 ^ 6) - lg (2.0 * 10 ^ 4)) / lg 2 = 6 :=
  ⟨by norm_num, ((gen (by norm_num) (by norm_num)).1 (by norm_num)).symm⟩

/-- Primer 2, korak 4: razmerje meritev je 64 = 2⁶, zato je podvojitev natanko 6.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#primer2-preverba
besedilo: »Preverba brez logaritmov: $\dfrac{1{,}28 \cdot 10^{6}}{2{,}0 \cdot 10^{4}} = 64 = 2^6$, torej res $6$ podvojitev.« -/
theorem primer2_preverba {g : ℝ} {N : ℝ → ℝ} (h : Rast g N) (h0 : N 0 = 2.0 * 10 ^ 4) (h1 : N 240 = 1.28 * 10 ^ 6) :
    N 240 / N 0 = 64 ∧ (64 : ℝ) = 2 ^ 6 ∧ ∀ n : ℝ, N 240 = N 0 * 2 ^ n ↔ n = 6 := by
  refine ⟨by rw [h0, h1]; norm_num, by norm_num, fun n => ?_⟩
  rw [gen h.zac (poz h _), h0, h1, primer2_generacije.2]
example := primer2_preverba (zgled (g := 40) (N₀ := 2.0 * 10 ^ 4) (by norm_num) (by norm_num)) (by norm_num) (by norm_num)

/-- Primer 2, korak 5: meritvi v razmiku 4 h = 240 min natanko določita g.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#primer2-izid
besedilo: »$g = \dfrac{240\,\mathrm{min}}{6} = 40\,\mathrm{min}$.« -/
theorem primer2_izid {g : ℝ} {N : ℝ → ℝ} (h : Rast g N) (h0 : N 0 = 2.0 * 10 ^ 4) (h1 : N (4 * 60) = 1.28 * 10 ^ 6) : g = 240 / 6 ∧ g = 40 := by
  norm_num at h1
  have e := (generacije_iz_meritev h 240 (by norm_num) 6).2 (((primer2_preverba h h0 (by rw [h1]; norm_num)).2.2 6).2 rfl)
  exact ⟨e, by rw [e]; norm_num⟩
example := primer2_izid (zgled (g := 40) (N₀ := 2.0 * 10 ^ 4) (by norm_num) (by norm_num)) (by norm_num) (by norm_num)

/-- Primer 3, obrazca s časom eksponentne rasti T − t_lag.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#primer3-obrazec-n
besedilo: »$t_\mathrm{eksp} = t_\mathrm{skupaj} - t_\mathrm{lag}$, $n = \dfrac{t_\mathrm{eksp}}{g}$, $N = N_0 \cdot 2^n$« -/
theorem primer3_obrazec_N {N₀ lag kon g : ℝ} {N : ℝ → ℝ} (h : Kultura N₀ lag kon g N) (T te n : ℝ) (h1 : lag ≤ T) (h2 : T ≤ kon) (he : te = T - lag) (hn : n = te / g) :
    N T = N₀ * 2 ^ n := by rw [(kult h T h1 h2).2, hn, he]
example := primer3_obrazec_N kz 270 210 7 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3: kultura doseže mejo M natanko ob času t_lag + g(log M − log N₀)/log 2 (če je meja dosežena v eksponentni fazi).
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#primer3-obrazec-meja
besedilo: »$t_\mathrm{meja} = t_\mathrm{lag} + g \cdot \dfrac{\log N_\mathrm{meja} - \log N_0}{\log 2}$« -/
theorem primer3_obrazec_meja {N₀ lag kon g : ℝ} {N : ℝ → ℝ} (h : Kultura N₀ lag kon g N) (M T : ℝ) (hM : 0 < M) (h1 : lag ≤ T) (h2 : T ≤ kon) :
    N T = M ↔ T = lag + g * ((lg M - lg N₀) / lg 2) := by
  obtain ⟨hg, e⟩ := kult h T h1 h2
  refine ⟨fun k => k ▸ kult_gen h T h1 h2, fun k => ?_⟩
  rw [e, eq_comm, gen h.poz0 hM, k]; field_simp; ring
example := primer3_obrazec_meja kz 400 90 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, korak 1: 4,5 h − 1 h = 3,5 h = 210 min; do konca lag faze je celic ves čas 200.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#primer3-cas
besedilo: »Čas eksponentne rasti: $4{,}5\,\mathrm{h} - 1\,\mathrm{h} = 3{,}5\,\mathrm{h} = 210\,\mathrm{min}$. V lag fazi se število ne spreminja, zato ta čas odštejemo.« -/
theorem primer3_cas {kon : ℝ} {N : ℝ → ℝ} (h : Kultura 200 60 kon 30 N) : (4.5 - 1 : ℝ) = 3.5 ∧ (3.5 * 60 : ℝ) = 210 ∧ 4.5 * 60 - 60 = (210 : ℝ) ∧ ∀ t, 0 ≤ t → t ≤ 60 → N t = N 0 :=
  ⟨by norm_num, by norm_num, by norm_num, fun t a b => by rw [h.miruje t a b, h.miruje 0 le_rfl (by norm_num)]⟩
example := primer3_cas kz

/-- Primer 3, korak 2: do prihoda (4,5 h = 270 min) se zvrsti natanko 7 generacij.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#primer3-generacije
besedilo: »Število generacij: $n = \dfrac{210\,\mathrm{min}}{30\,\mathrm{min}} = 7$.« -/
theorem primer3_generacije {kon : ℝ} {N : ℝ → ℝ} (h : Kultura 200 60 kon 30 N) (hk : 270 ≤ kon) (n : ℝ) : N 270 = 200 * 2 ^ n ↔ n = 210 / 30 ∧ n = 7 := by
  rw [(kult h 270 (by norm_num) hk).2, mul_right_inj' (by norm_num), dva_inj]
  constructor
  · intro k; constructor <;> linarith
  · intro k; linarith [k.2]
example := primer3_generacije kz (by norm_num) 7

/-- Primer 3, korak 3.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#primer3-izid
besedilo: »$N = 200 \cdot 2^7 = 200 \cdot 128 = 25\,600$.« -/
theorem primer3_izid {kon : ℝ} {N : ℝ → ℝ} (h : Kultura 200 60 kon 30 N) (hk : 270 ≤ kon) : N 270 = 200 * 2 ^ 7 ∧ N 270 = 200 * 128 ∧ N 270 = 25600 := by
  rw [(kult h 270 (by norm_num) hk).2]; norm_num
example := primer3_izid kz (by norm_num)

/-- Primer 3, korak 4: napačni račun (rast od začetka, brez lag faze) da 9 generacij in štirikrat preveč.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#primer3-brez-lag
besedilo: »Brez lag faze: $n = \dfrac{270\,\mathrm{min}}{30\,\mathrm{min}} = 9$ in $N = 200 \cdot 2^9 = 102\,400$, kar je štirikrat preveč.« -/
theorem primer3_brez_lag {kon : ℝ} {N E : ℝ → ℝ} (h : Kultura 200 60 kon 30 N) (hk : 270 ≤ kon) (hE : Rast 30 E) (h0 : E 0 = 200) :
    (270 / 30 : ℝ) = 9 ∧ E 270 = 200 * 2 ^ 9 ∧ E 270 = 102400 ∧ E 270 = 4 * N 270 := by
  have e := zakon_k hE 9 (t := 270) (by norm_num)
  rw [h0] at e
  refine ⟨by norm_num, e, by rw [e]; norm_num, by rw [e, (primer3_izid h hk).2.2]; norm_num⟩
example := primer3_brez_lag kz (by norm_num) (zgled (g := 30) (N₀ := 200) (by norm_num) (by norm_num)) (by norm_num)

/-- Primer 3, korak 5: ob prihodu pod mejo, napačna ocena nad njo.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#primer3-primerjava
besedilo: »Primerjava z mejo: $25\,600 < 10^{5}$, napačna ocena $102\,400$ pa je nad mejo. Lag faza tu spremeni sklep, ne le številke.« -/
theorem primer3_primerjava {kon : ℝ} {N E : ℝ → ℝ} (h : Kultura 200 60 kon 30 N) (hk : 270 ≤ kon) (hE : Rast 30 E) (h0 : E 0 = 200) :
    N 270 = 25600 ∧ N 270 < 10 ^ 5 ∧ E 270 = 102400 ∧ 10 ^ 5 < E 270 := by
  rw [(primer3_brez_lag h hk hE h0).2.2.1, (primer3_izid h hk).2.2]; norm_num
example := primer3_primerjava kz (by norm_num) (zgled (g := 30) (N₀ := 200) (by norm_num) (by norm_num)) (by norm_num)

/-- pomozno -/
theorem lg200 : lg 200 = 2 + lg 2 ∧ lg (10 ^ 5) = 5 := by
  have a := lg_pot 2; have b := lg_pot 5
  norm_num at a b
  exact ⟨by rw [show (200 : ℝ) = 100 * 2 by norm_num, lg_mul (by norm_num) (by norm_num), a], by norm_num [b]⟩

/-- pomozno -/
theorem gen_meja : 8.9652 < (lg (10 ^ 5) - lg 200) / lg 2 ∧ (lg (10 ^ 5) - lg 200) / lg 2 < 8.9662 := by
  rw [lg200.1, lg200.2, lt_div_iff₀ lg2p, div_lt_iff₀ lg2p]
  constructor <;> linarith [lg2.1, lg2.2]

/-- Primer 3, korak 6: število generacij do meje, točno in z zaokroženimi logaritmi.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#primer3-generacije-do-meje
besedilo: »Obratno vprašanje: koliko generacij do meje? $n = \dfrac{\log 10^{5} - \log 200}{\log 2} = \dfrac{5 - 2{,}301}{0{,}301} \approx 8{,}97$.« -/
theorem primer3_generacije_do_meje : (∀ n : ℝ, (10 : ℝ) ^ 5 = 200 * 2 ^ n ↔ n = (lg (10 ^ 5) - lg 200) / lg 2) ∧ lg (10 ^ 5) = 5 ∧ |lg 200 - 2.301| < 0.0005 ∧
    |(5 - 2.301) / 0.301 - 8.97| < (0.005 : ℝ) ∧ |(lg (10 ^ 5) - lg 200) / lg 2 - 8.97| < 0.005 := by
  refine ⟨fun n => gen (by norm_num) (by norm_num), lg200.2, ?_, by rw [abs_lt]; norm_num, ?_⟩
  · rw [lg200.1, abs_lt]; constructor <;> linarith [lg2.1, lg2.2]
  · rw [abs_lt]; constructor <;> linarith [gen_meja.1, gen_meja.2]

/-- pomozno -/
theorem cas_meja {kon : ℝ} {N : ℝ → ℝ} (h : Kultura 200 60 kon 30 N) (T : ℝ) (h1 : 60 ≤ T) (h2 : T ≤ kon) (hT : N T = 10 ^ 5) : 328.9 < T ∧ T < 329 := by
  have e := (primer3_obrazec_meja h (10 ^ 5) T (by norm_num) h1 h2).1 hT
  constructor <;> rw [e] <;> linarith [gen_meja.1, gen_meja.2]

/-- pomozno -/
theorem kz_meja : (fun t : ℝ => (200 : ℝ) * 2 ^ (max (t - 60) 0 / 30)) (60 + 30 * ((lg (10 ^ 5) - lg 200) / lg 2)) = 10 ^ 5 := by
  beta_reduce
  have := gen_meja
  rw [max_eq_left (by linarith), add_sub_cancel_left, mul_div_cancel_left₀ _ (by norm_num), ((gen (N₀ := 200) (N := 10 ^ 5) (by norm_num) (by norm_num)).2 rfl).symm]

/-- Primer 3, korak 7: čas T, ko kultura doseže 10⁵, iz modela in iz zaokroženih vmesnih vrednosti.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#primer3-cas-do-meje
besedilo: »Čas eksponentne rasti do meje: $8{,}97 \cdot 30\,\mathrm{min} \approx 269\,\mathrm{min}$; prištejemo lag fazo, ker se v njej število ne spreminja: $t_\mathrm{meja} \approx 60 + 269 = 329\,\mathrm{min} \approx 5{,}5\,\mathrm{h}$.« -/
theorem primer3_cas_do_meje {kon : ℝ} {N : ℝ → ℝ} (h : Kultura 200 60 kon 30 N) (T : ℝ) (h1 : 60 ≤ T) (h2 : T ≤ kon) (hT : N T = 10 ^ 5) :
    |8.97 * 30 - 269| < (0.5 : ℝ) ∧ |T - 60 - 269| < 0.5 ∧ (60 + 269 : ℝ) = 329 ∧ |T - 329| < 0.5 ∧ |T / 60 - 5.5| < 0.05 ∧ ∀ t, 0 ≤ t → t ≤ 60 → N t = N 0 := by
  have := cas_meja h T h1 h2 hT
  refine ⟨by rw [abs_lt]; norm_num, ?_, by norm_num, ?_, ?_, (primer3_cas h).2.2.2⟩ <;> rw [abs_lt] <;> constructor <;> linarith
example := primer3_cas_do_meje kz (60 + 30 * ((lg (10 ^ 5) - lg 200) / lg 2)) (by linarith [gen_meja.1]) (by linarith [gen_meja.2]) kz_meja

/-- Primer 3, odgovor: od prihoda (270 min) do meje je še približno ena ura.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#primer3-odgovor
besedilo: »Odgovor: ob prihodu je na sendviču približno $25\,600$ celic na gram, kar je še pod mejo. Če lag fazo spregledaš, dobiš $102\,400$ celic na gram. Mejo bi bakterije dosegle približno $5{,}5\,\mathrm{h}$ po odhodu, zato je po prihodu za varno uživanje ostala le še ura.« -/
theorem primer3_odgovor {kon : ℝ} {N E : ℝ → ℝ} (h : Kultura 200 60 kon 30 N) (T : ℝ) (h1 : 60 ≤ T) (h2 : T ≤ kon) (hT : N T = 10 ^ 5) (hk : 270 ≤ kon)
    (hE : Rast 30 E) (h0 : E 0 = 200) : N 270 = 25600 ∧ N 270 < 10 ^ 5 ∧ E 270 = 102400 ∧ |T / 60 - 5.5| < 0.05 ∧ |(T - 270) / 60 - 1| < 0.05 := by
  have := cas_meja h T h1 h2 hT
  refine ⟨(primer3_izid h hk).2.2, (primer3_primerjava h hk hE h0).2.1, (primer3_brez_lag h hk hE h0).2.2.1, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith
example := primer3_odgovor kz (60 + 30 * ((lg (10 ^ 5) - lg 200) / lg 2)) (by linarith [gen_meja.1]) (by linarith [gen_meja.2]) kz_meja (by norm_num)
  (zgled (g := 30) (N₀ := 200) (by norm_num) (by norm_num)) (by norm_num)

/-- Primer 4: število doseže vrednost M natanko ob t = n·g.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#primer4-obrazca
besedilo: »$n = \dfrac{\log N - \log N_0}{\log 2}$, $t = n \cdot g$« -/
theorem primer4_obrazca {g : ℝ} {N : ℝ → ℝ} (h : Rast g N) (M t n : ℝ) (hM : 0 < M) (hn : n = (lg M - lg (N 0)) / lg 2) : N t = M ↔ t = n * g := by
  rw [hn, ← (obrazca_n_in_N h t _).2, (obrazca_n_in_N h t _).1, ← (gen h.zac hM).2 rfl]
example := primer4_obrazca (zgled (g := 25) (N₀ := 1000) (by norm_num) (by norm_num)) 2000 25 _ (by norm_num) rfl

/-- pomozno -/
theorem lg93 : lg (10 ^ 9) = 9 ∧ lg (10 ^ 3) = 3 := by
  have a := lg_pot 9; have b := lg_pot 3
  norm_num at a b ⊢; exact ⟨a, b⟩

/-- Primer 4, korak 1.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#primer4-logaritma
besedilo: »Logaritma sta okrogla: $\log N - \log N_0 = 9 - 3 = 6$.« -/
theorem primer4_logaritma : lg (10 ^ 9) - lg (10 ^ 3) = 9 - 3 ∧ lg (10 ^ 9) - lg (10 ^ 3) = 6 := by rw [lg93.1, lg93.2]; norm_num

/-- Primer 4, izid: kultura z g = 25 min doseže 10⁹ po približno 19,9 generacije oziroma 498 min; zaokroženi vmesni račun 19,9 · 25 = 497,5 je točno na polovici.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#primer4-izid
besedilo: »$n = \dfrac{6}{0{,}301} \approx 19{,}9$ generacij, zato je $t \approx 19{,}9 \cdot 25\,\mathrm{min} \approx 498\,\mathrm{min}$, kar je približno $8{,}3\,\mathrm{h}$.« -/
theorem primer4_izid {N : ℝ → ℝ} (h : Rast 25 N) (h0 : N 0 = 10 ^ 3) (t : ℝ) (ht : N t = 10 ^ 9) :
    |6 / 0.301 - 19.9| < (0.05 : ℝ) ∧ |t / 25 - 19.9| < 0.05 ∧ |19.9 * 25 - 498| ≤ (0.5 : ℝ) ∧ |t - 498| < 0.5 ∧ |t / 60 - 8.3| < 0.05 := by
  have e := gen_t h t
  rw [ht, h0, primer4_logaritma.2] at e
  have a : 19.93 < t / 25 := by rw [e, lt_div_iff₀ lg2p]; linarith [lg2.2]
  have b : t / 25 < 19.933 := by rw [e, div_lt_iff₀ lg2p]; linarith [lg2.1]
  refine ⟨by rw [abs_lt]; norm_num, ?_, by rw [abs_le]; norm_num, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith
example := primer4_izid (zgled (g := 25) (N₀ := 10 ^ 3) (by norm_num) (by norm_num)) (by norm_num) (25 * (6 / lg 2)) (by
  beta_reduce
  rw [mul_div_cancel_left₀ _ (by norm_num), ← primer4_logaritma.2, ((gen (N₀ := 10 ^ 3) (N := 10 ^ 9) (by norm_num) (by norm_num)).2 rfl).symm])

/-! ## Pogoste napake, povzetek, za izpit -/

/-- Prištevanje: število v generaciji k je N₀·2ᵏ; prištevanje iste vrednosti v vsaki generaciji se s tem že v drugi generaciji ne ujema več.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#napaka-pristevanje
besedilo: »Število se v vsaki generaciji pomnoži z $2$: $N = N_0 \cdot 2^n$.« -/
theorem napaka_pristevanje {g : ℝ} {N : ℝ → ℝ} (h : Rast g N) : (∀ k : ℕ, N ((k + 1) * g) = N (k * g) * 2 ∧ N (k * g) = N 0 * 2 ^ k) ∧ N (2 * g) - N g ≠ N g - N 0 := by
  have a : ∀ (k : ℕ) {t : ℝ}, t = k * g → N t = N 0 * 2 ^ k := fun k _ e => zakon_k h k e
  refine ⟨fun k => ⟨?_, a k rfl⟩, ?_⟩
  · rw [a (k + 1) (by push_cast; ring), a k rfl]; ring
  · rw [a 2 (t := 2 * g) (by norm_num), a 1 (t := g) (by norm_num)]
    have := h.zac
    intro e; norm_num at e; linarith
example := napaka_pristevanje (zgled (g := 20) (N₀ := 1000) (by norm_num) (by norm_num))

/-- Razmerje 64 pomeni 6, ne 64 generacij.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#napaka-razmerje
besedilo: »Razmerje je $2^n$, ne $n$. Iz $64 = 2^6$ sledi $6$ generacij; na splošno $n = \dfrac{\log N - \log N_0}{\log 2}$.« -/
theorem napaka_razmerje {g : ℝ} {N : ℝ → ℝ} (h : Rast g N) (t : ℝ) (n : ℝ) (hn : n = t / g) :
    N t / N 0 = 2 ^ n ∧ (64 : ℝ) = 2 ^ 6 ∧ (N t / N 0 = 64 ↔ n = 6) ∧ n = (lg (N t) - lg (N 0)) / lg 2 := by
  have e : N t / N 0 = 2 ^ n := by rw [zakon h, hn, mul_div_cancel_left₀ _ h.zac.ne']
  refine ⟨e, by norm_num, ?_, by rw [hn, gen_t h]⟩
  rw [e, show (64 : ℝ) = 2 ^ (6 : ℝ) by norm_num, dva_inj]
example := napaka_razmerje (zgled (g := 20) (N₀ := 1000) (by norm_num) (by norm_num)) 120 6 (by norm_num)

/-- Pred eksponentno fazo je treba lag fazo odšteti: obrazec z (t − t_lag)/g velja, obrazec brez odštevanja pa v kulturi z lag fazo nikoli.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#napaka-cela-krivulja
besedilo: »$N = N_0 \cdot 2^{t/g}$ opisuje le eksponentno fazo. Pred njo odštej lag fazo« -/
theorem napaka_cela_krivulja {N₀ lag kon g : ℝ} {N : ℝ → ℝ} (h : Kultura N₀ lag kon g N) (hl : 0 < lag) (t : ℝ) (h1 : lag ≤ t) (h2 : t ≤ kon) :
    N t = N₀ * 2 ^ ((t - lag) / g) ∧ N t ≠ N₀ * 2 ^ (t / g) := by
  obtain ⟨hg, e⟩ := kult h t h1 h2
  refine ⟨e, ?_⟩
  rw [e, Ne, mul_right_inj' h.poz0.ne', dva_inj, div_left_inj₀ hg.ne']
  intro k; linarith
example := napaka_cela_krivulja kz (by norm_num) 100 (by norm_num) (by norm_num)

/-- Povzetek: rast z generacijskim časom g je natanko eksponentna funkcija N₀·2^(t/g).
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#povzetek-rast
besedilo: »število raste eksponentno: $N = N_0 \cdot 2^n$, $n = t/g$.« -/
theorem povzetek_rast {g : ℝ} (hg : 0 < g) (N : ℝ → ℝ) : Rast g N ↔ 0 < N 0 ∧ ∀ t n, n = t / g → N t = N 0 * 2 ^ n := by
  refine ⟨fun h => ⟨h.zac, fun t n hn => by rw [zakon h, hn]⟩, fun ⟨h0, h⟩ => ?_⟩
  have := zgled hg h0
  rwa [show (fun t => N 0 * 2 ^ (t / g)) = N from funext fun t => (h t _ rfl).symm] at this
example := povzetek_rast (g := 20) (by norm_num)
example := ((povzetek_rast (g := 20) (by norm_num) _).1 (zgled (g := 20) (N₀ := 1000) (by norm_num) (by norm_num))).2 50 2.5 (by norm_num)

/-- Povzetek: generacijski čas iz števila celic po času t > 0.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#povzetek-generacijski-cas
besedilo: »Generacijski čas $g$ je čas podvojitve; izračunamo ga iz $n = \dfrac{\log N - \log N_0}{\log 2}$ in $g = t/n$« -/
theorem povzetek_generacijski_cas {g : ℝ} {N : ℝ → ℝ} (h : Rast g N) (t n : ℝ) (ht : 0 < t) (hn : n = (lg (N t) - lg (N 0)) / lg 2) :
    g = t / n ∧ N (0 + g) = 2 * N 0 := by
  refine ⟨?_, by rw [zero_add, h.podvoji]⟩
  rw [hn, ← gen_t h, div_div_cancel₀ ht.ne']
example := povzetek_generacijski_cas (zgled (g := 20) (N₀ := 1000) (by norm_num) (by norm_num)) 50 _ (by norm_num) rfl

/-- Pogoj »ni odmiranja«: če celice poleg delitve (ln 2/g na celico) odmirajo s stalno hitrostjo δ na celico, velja obrazec pri kateremkoli t > 0 natanko tedaj, ko je δ = 0.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#izpit-pogoji
besedilo: »pogoje, pod katerimi velja $N = N_0 \cdot 2^{t/g}$ (eksponentna faza, vse celice se delijo s stalnim $g$, ni odmiranja)« -/
theorem izpit_pogoji {g δ : ℝ} {N : ℝ → ℝ} (h0 : 0 < N 0) (h : ∀ t, HasDerivAt N (Real.log 2 / g * N t - δ * N t) t) (t : ℝ) (ht : 0 < t) :
    N t = N 0 * 2 ^ (t / g) ↔ δ = 0 := by
  have e := eks (μ := Real.log 2 / g - δ) (fun t => (h t).congr_deriv (by ring)) t
  rw [e, dva_ln, mul_right_inj' h0.ne', Real.exp_eq_exp, show Real.log 2 * (t / g) = Real.log 2 / g * t by ring, mul_left_inj' ht.ne']
  constructor <;> intro k <;> linarith
example := izpit_pogoji (g := 20) (δ := 1) (N := fun t => 5 * Real.exp ((Real.log 2 / 20 - 1) * t)) (by simp) (fun t =>
  (((hasDerivAt_id' t).const_mul (Real.log 2 / 20 - 1)).exp.const_mul 5).congr_deriv (by ring)) 3 (by norm_num)

/-- Izpeljave za izpit, skupaj: n iz logaritmov, μ iz podvojitve, log N kot linearna funkcija časa.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#izpit-izpeljave
besedilo: »izpeljavo $n = (\log N - \log N_0)/\log 2$ in $\mu = \ln 2 / g$ ter zakaj je eksponentna faza na grafu $\log N$ proti $t$ premica;« -/
theorem izpit_izpeljave {g : ℝ} {N : ℝ → ℝ} (h : Rast g N) : (∀ t n : ℝ, N t = N 0 * 2 ^ n ↔ n = (lg (N t) - lg (N 0)) / lg 2) ∧
    (∃! μ, ∀ t, N t = N 0 * Real.exp (μ * t)) ∧ (∀ μ, (∀ t, N t = N 0 * Real.exp (μ * t)) → μ = Real.log 2 / g) ∧ ∃ k n, ∀ t, lg (N t) = k * t + n := by
  refine ⟨fun t n => gen h.zac (poz h t), ⟨Real.log 2 / g, fun t => ?_, fun μ e => (mi h e).2⟩, fun μ e => (mi h e).2, lg 2 / g, lg (N 0), fun t => ?_⟩
  · rw [zakon h, dva_ln]; congr 2; ring
  · rw [premica h]; ring
example := (izpit_izpeljave (zgled (g := 20) (N₀ := 1000) (by norm_num) (by norm_num))).2.2.1 (Real.log 2 / 20) zgled_e

/-! ## Naloga 1 -/

/-- Naloga 1, korak 1: 0,1 mL razredčitve 10⁻⁴, 52 kolonij.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#naloga1-prva
besedilo: »Ob $9.00$: $N_1 = \dfrac{52}{0{,}1 \cdot 10^{-4}} = 5{,}2 \cdot 10^{6}$ CFU/mL.« -/
theorem naloga1_prva (c : ℝ) : Plosca c (10 ^ (-4 : ℤ)) 0.1 52 ↔ c = 52 / (0.1 * 10 ^ (-4 : ℤ)) ∧ c = 5.2 * 10 ^ 6 := by
  rw [kolonije_splosno _ _ _ _ (by positivity) (by norm_num)]; norm_num

/-- Naloga 1, korak 2: 0,1 mL razredčitve 10⁻⁶, 133 kolonij; obe števili sta med 30 in 300.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#naloga1-druga
besedilo: »Ob $12.00$: $N_2 = \dfrac{133}{0{,}1 \cdot 10^{-6}} = 1{,}33 \cdot 10^{9}$ CFU/mL. Obe plošči imata med $30$ in $300$ kolonij, zato sta štetji veljavni.« -/
theorem naloga1_druga (c : ℝ) : (Plosca c (10 ^ (-6 : ℤ)) 0.1 133 ↔ c = 133 / (0.1 * 10 ^ (-6 : ℤ)) ∧ c = 1.33 * 10 ^ 9) ∧ (∀ K ∈ ({52, 133} : Set ℝ), 30 ≤ K ∧ K ≤ 300) := by
  refine ⟨by rw [kolonije_splosno _ _ _ _ (by positivity) (by norm_num)]; norm_num, ?_⟩
  rintro K (rfl | rfl) <;> norm_num
example := (naloga1_druga 1).2 52 (by simp)

/-- pomozno -/
theorem lgr : 2.4078 < lg (1.33 * 10 ^ 9) - lg (5.2 * 10 ^ 6) ∧ lg (1.33 * 10 ^ 9) - lg (5.2 * 10 ^ 6) < 2.4080 := by
  have := abs_lt.1 (lgt (x := 1.33 * 10 ^ 9 / (5.2 * 10 ^ 6)) (t := 2.4079) (e := 0.0001) 179 76 431 183 (by norm_num))
  rw [lg_div (by norm_num) (by norm_num)] at this
  constructor <;> linarith [this.1, this.2]

/-- pomozno -/
theorem lg26 : 1.41492 < lg (5.2 * 10 ^ 6) - lg (2.0 * 10 ^ 5) ∧ lg (5.2 * 10 ^ 6) - lg (2.0 * 10 ^ 5) < 1.41502 := by
  have := abs_lt.1 (lgt (x := 5.2 * 10 ^ 6 / (2.0 * 10 ^ 5)) (t := 1.41497) (e := 0.00005) 147 200 208 283 (by norm_num))
  rw [lg_div (by norm_num) (by norm_num)] at this
  constructor <;> linarith [this.1, this.2]

/-- Naloga 1, korak 3: logaritma, razlika, število generacij (zaokroženo in točno) ter razmerje.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#naloga1-generacije
besedilo: »Število generacij: $\log N_2 - \log N_1 \approx 9{,}124 - 6{,}716 \approx 2{,}408$, $n = \dfrac{2{,}408}{0{,}301} \approx 8{,}0$. Preverba: $N_2/N_1 \approx 256 = 2^{8}$.« -/
theorem naloga1_generacije : |lg (1.33 * 10 ^ 9) - 9.124| < 0.0005 ∧ |lg (5.2 * 10 ^ 6) - 6.716| < 0.0005 ∧ (9.124 - 6.716 : ℝ) = 2.408 ∧
    |lg (1.33 * 10 ^ 9) - lg (5.2 * 10 ^ 6) - 2.408| < 0.0005 ∧ (2.408 / 0.301 : ℝ) = 8.0 ∧ |(lg (1.33 * 10 ^ 9) - lg (5.2 * 10 ^ 6)) / lg 2 - 8| < 0.05 ∧
    |1.33 * 10 ^ 9 / (5.2 * 10 ^ 6) - 256| < (0.5 : ℝ) ∧ (256 : ℝ) = 2 ^ 8 := by
  refine ⟨lgt 89 113 812 1031 (by norm_num), lgt 88 67 591 450 (by norm_num), by norm_num, ?_, by norm_num, ?_, by rw [abs_lt]; norm_num, by norm_num⟩
  · rw [abs_lt]; constructor <;> linarith [lgr.1, lgr.2]
  · rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ lg2p, div_lt_iff₀ lg2p]
    constructor <;> linarith [lgr.1, lgr.2, lg2.1, lg2.2]

/-- pomozno -/
theorem n1g {g : ℝ} {N : ℝ → ℝ} (h : Rast g N) (h0 : N 0 = 5.2 * 10 ^ 6) (h1 : N 180 = 1.33 * 10 ^ 9) : 22.498 < g ∧ g < 22.505 := by
  have e := gen_t h 180
  have hg := h.gpoz
  rw [h0, h1, div_eq_div_iff hg.ne' lg2p.ne'] at e
  have a := lgr; have b := lg2
  constructor <;> nlinarith

/-- Rast od 5,2·10⁶ do 1,33·10⁹ v 180 minutah.
pomozno -/
theorem n1zgled : ∃ g, ∃ N : ℝ → ℝ, Rast g N ∧ N 0 = 5.2 * 10 ^ 6 ∧ N 180 = 1.33 * 10 ^ 9 := by
  have p : 0 < (lg (1.33 * 10 ^ 9) - lg (5.2 * 10 ^ 6)) / lg 2 := div_pos (by linarith [lgr.1]) lg2p
  refine ⟨180 / ((lg (1.33 * 10 ^ 9) - lg (5.2 * 10 ^ 6)) / lg 2), _, zgled (N₀ := 5.2 * 10 ^ 6) (div_pos (by norm_num) p) (by norm_num), by simp, ?_⟩
  beta_reduce
  rw [div_div_cancel₀ (by norm_num), ((gen (N₀ := 5.2 * 10 ^ 6) (N := 1.33 * 10 ^ 9) (by norm_num) (by norm_num)).2 rfl).symm]

/-- Naloga 1, korak 4: med 9.00 in 12.00 (180 min) iz obeh koncentracij; z 8 generacijami je g natanko 22,5 min.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#naloga1-g
besedilo: »Generacijski čas: $g = \dfrac{180\,\mathrm{min}}{8} = 22{,}5\,\mathrm{min}$, to je $0{,}375\,\mathrm{h}$.« -/
theorem naloga1_g {g : ℝ} {N : ℝ → ℝ} (h : Rast g N) (h0 : N 0 = 5.2 * 10 ^ 6) (h1 : N 180 = 1.33 * 10 ^ 9) :
    |g - 22.5| < 0.05 ∧ (180 / 8 : ℝ) = 22.5 ∧ (22.5 / 60 : ℝ) = 0.375 := by
  have := n1g h h0 h1
  exact ⟨by rw [abs_lt]; constructor <;> linarith, by norm_num, by norm_num⟩
example : ∃ g, |g - 22.5| < (0.05 : ℝ) := let ⟨g, _, h, h0, h1⟩ := n1zgled; ⟨g, (naloga1_g h h0 h1).1⟩

/-- pomozno -/
theorem ln2 : 0.69314 < Real.log 2 ∧ Real.log 2 < 0.69315 := by
  constructor <;> linarith [Real.log_two_gt_d9, Real.log_two_lt_d9]

/-- Naloga 1, korak 5: specifična hitrost rasti v 1/h, z g = 22,5 min in s točnim g iz obeh meritev (g/60 ur).
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#naloga1-mi
besedilo: »$\mu = \dfrac{\ln 2}{g} = \dfrac{0{,}693}{0{,}375\,\mathrm{h}} \approx 1{,}85\,\mathrm{h^{-1}}$.« -/
theorem naloga1_mi {g : ℝ} {N : ℝ → ℝ} (h : Rast g N) (h0 : N 0 = 5.2 * 10 ^ 6) (h1 : N 180 = 1.33 * 10 ^ 9) :
    |Real.log 2 - 0.693| < 0.0005 ∧ |0.693 / 0.375 - 1.85| < (0.005 : ℝ) ∧ |Real.log 2 / (g / 60) - 1.85| < 0.005 := by
  have := n1g h h0 h1
  have l := ln2
  have hg : 0 < g / 60 := by linarith
  refine ⟨by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; norm_num, ?_⟩
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hg, div_lt_iff₀ hg]
  constructor <;> linarith
example : ∃ g, |Real.log 2 / (g / 60) - 1.85| < 0.005 := let ⟨g, _, h, h0, h1⟩ := n1zgled; ⟨g, (naloga1_mi h h0 h1).2.2⟩

/-- Naloga 1, korak 6: število generacij od N₀ do koncentracije ob 9.00.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#naloga1-n0
besedilo: »Lag faza: premica eksponentne faze, podaljšana nazaj, doseže $N_0 = 2{,}0 \cdot 10^{5}$ toliko generacij pred $9.00$, kolikor je $n_0 = \dfrac{\log (5{,}2 \cdot 10^{6}) - \log (2{,}0 \cdot 10^{5})}{\log 2} = \dfrac{1{,}415}{0{,}301} \approx 4{,}70$.« -/
theorem naloga1_n0 : (∀ n : ℝ, 5.2 * 10 ^ 6 = 2.0 * 10 ^ 5 * (2 : ℝ) ^ n ↔ n = (lg (5.2 * 10 ^ 6) - lg (2.0 * 10 ^ 5)) / lg 2) ∧
    |lg (5.2 * 10 ^ 6) - lg (2.0 * 10 ^ 5) - 1.415| < 0.0005 ∧ |1.415 / 0.301 - 4.70| < (0.005 : ℝ) ∧ |(lg (5.2 * 10 ^ 6) - lg (2.0 * 10 ^ 5)) / lg 2 - 4.70| < 0.005 := by
  refine ⟨fun n => gen (by norm_num) (by norm_num), by rw [abs_lt]; constructor <;> linarith [lg26.1, lg26.2], by rw [abs_lt]; norm_num, ?_⟩
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ lg2p, div_lt_iff₀ lg2p]
  constructor <;> linarith [lg26.1, lg26.2, lg2.1, lg2.2]

/-- Celotna kultura (čas od 6.00 v minutah): iz N₀ in obeh štetij sledita generacijski čas in trajanje lag faze.
pomozno -/
theorem n1k {lag kon g : ℝ} {N : ℝ → ℝ} (h : Kultura (2.0 * 10 ^ 5) lag kon g N) (hl : lag ≤ 180) (hk : 360 ≤ kon) (h1 : N 180 = 5.2 * 10 ^ 6) (h2 : N 360 = 1.33 * 10 ^ 9) :
    22.498 < g ∧ g < 22.505 ∧ 74 < lag ∧ lag < 74.5 := by
  have a := kult_gen h 180 hl (by linarith)
  have b := kult_gen h 360 (by linarith) hk
  obtain ⟨hg, -⟩ := kult h 180 hl (by linarith)
  rw [h1] at a; rw [h2] at b
  have l := lg2; have r := lgr; have s := lg26; have lp := lg2p
  generalize lg (1.33 * 10 ^ 9) = z at *
  generalize lg (5.2 * 10 ^ 6) = y at *
  generalize lg (2.0 * 10 ^ 5) = x at *
  generalize lg 2 = w at *
  have c : 180 * w = g * (z - y) := by field_simp at a b; linarith
  have d : (180 - lag) * w = g * (y - x) := by field_simp at a; linarith
  have g1 : 22.498 < g := by nlinarith
  have g2 : g < 22.505 := by nlinarith
  refine ⟨g1, g2, ?_, ?_⟩
  · by_contra q; push Not at q; nlinarith
  · by_contra q; push Not at q; nlinarith

/-- Kultura, ki ustreza vsem podatkom.
pomozno -/
theorem n1kz : ∃ lag g, ∃ N : ℝ → ℝ, Kultura (2.0 * 10 ^ 5) lag 360 g N ∧ lag ≤ 180 ∧ N 180 = 5.2 * 10 ^ 6 ∧ N 360 = 1.33 * 10 ^ 9 := by
  have l := lg2p; have r := lgr; have s := lg26
  have A := (gen (N₀ := 2.0 * 10 ^ 5) (N := 5.2 * 10 ^ 6) (by norm_num) (by norm_num)).2 rfl
  have B := (gen (N₀ := 5.2 * 10 ^ 6) (N := 1.33 * 10 ^ 9) (by norm_num) (by norm_num)).2 rfl
  have p : 0 < (lg (1.33 * 10 ^ 9) - lg (5.2 * 10 ^ 6)) / lg 2 := div_pos (by linarith) l
  have q : 0 < (lg (5.2 * 10 ^ 6) - lg (2.0 * 10 ^ 5)) / lg 2 := div_pos (by linarith) l
  have pq : (lg (5.2 * 10 ^ 6) - lg (2.0 * 10 ^ 5)) / lg 2 < (lg (1.33 * 10 ^ 9) - lg (5.2 * 10 ^ 6)) / lg 2 := by
    rw [div_lt_div_iff_of_pos_right l]; linarith
  generalize (lg (1.33 * 10 ^ 9) - lg (5.2 * 10 ^ 6)) / lg 2 = m at *
  generalize (lg (5.2 * 10 ^ 6) - lg (2.0 * 10 ^ 5)) / lg 2 = k at *
  have u : 180 / m * k < 180 := by rw [div_mul_eq_mul_div, div_lt_iff₀ p]; nlinarith
  have v : 0 < 180 / m * k := by positivity
  have e1 : 180 - (180 - 180 / m * k) = 180 / m * k := by ring
  have e2 : 360 - (180 - 180 / m * k) = 180 / m * (k + m) := by field_simp; ring
  refine ⟨180 - 180 / m * k, 180 / m, _, kult_zgled (by positivity) (by linarith) (by norm_num), by linarith, ?_, ?_⟩ <;> beta_reduce
  · rw [e1, max_eq_left v.le, mul_div_cancel_left₀ _ (by positivity), ← A]
  · rw [e2, max_eq_left (by positivity), mul_div_cancel_left₀ _ (by positivity), Real.rpow_add (by norm_num), ← mul_assoc, ← A, ← B]

/-- Naloga 1, korak 7: eksponentna rast do 9.00 in trajanje lag faze, z zaokroženimi vrednostmi in iz celega modela.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#naloga1-lag
besedilo: »To je $4{,}70 \cdot 22{,}5 \approx 106\,\mathrm{min}$ eksponentne rasti. Od nacepitve do $9.00$ je minilo $180\,\mathrm{min}$, zato je $t_\mathrm{lag} \approx 180 - 106 = 74\,\mathrm{min}$.« -/
theorem naloga1_lag {lag kon g : ℝ} {N : ℝ → ℝ} (h : Kultura (2.0 * 10 ^ 5) lag kon g N) (hl : lag ≤ 180) (hk : 360 ≤ kon) (h1 : N 180 = 5.2 * 10 ^ 6)
    (h2 : N 360 = 1.33 * 10 ^ 9) : |4.70 * 22.5 - 106| < (0.5 : ℝ) ∧ |180 - lag - 106| < 0.5 ∧ (180 - 106 : ℝ) = 74 ∧ |lag - 74| < 0.5 := by
  obtain ⟨-, -, a, b⟩ := n1k h hl hk h1 h2
  refine ⟨by rw [abs_lt]; norm_num, ?_, by norm_num, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith
example : ∃ lag, |lag - 74| < (0.5 : ℝ) := let ⟨l, _, _, h, hl, h1, h2⟩ := n1kz; ⟨l, (naloga1_lag h hl le_rfl h1 h2).2.2.2⟩

/-- Naloga 1, odgovor: iz štetij kolonij (52 in 133), N₀ ob 6.00 in modela kulture sledijo vse iskane količine (μ v 1/h).
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#naloga1-odgovor
besedilo: »Odgovor: ob $9.00$ je bilo $5{,}2 \cdot 10^{6}$, ob $12.00$ pa $1{,}33 \cdot 10^{9}$ CFU/mL; generacijski čas je $22{,}5\,\mathrm{min}$, $\mu \approx 1{,}85\,\mathrm{h^{-1}}$, lag faza je trajala približno $74\,\mathrm{min}$« -/
theorem naloga1_odgovor {lag kon g : ℝ} {N : ℝ → ℝ} (h : Kultura (2.0 * 10 ^ 5) lag kon g N) (hl : lag ≤ 180) (hk : 360 ≤ kon) (p1 : Plosca (N 180) (10 ^ (-4 : ℤ)) 0.1 52)
    (p2 : Plosca (N 360) (10 ^ (-6 : ℤ)) 0.1 133) :
    N 180 = 5.2 * 10 ^ 6 ∧ N 360 = 1.33 * 10 ^ 9 ∧ |g - 22.5| < 0.05 ∧ |Real.log 2 / (g / 60) - 1.85| < 0.005 ∧ |lag - 74| < 0.5 := by
  have h1 := ((naloga1_prva _).1 p1).2
  have h2 := ((naloga1_druga _).1.1 p2).2
  obtain ⟨a, b, c, d⟩ := n1k h hl hk h1 h2
  have l := ln2
  have hg : 0 < g / 60 := by linarith
  refine ⟨h1, h2, by rw [abs_lt]; constructor <;> linarith, ?_, by rw [abs_lt]; constructor <;> linarith⟩
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hg, div_lt_iff₀ hg]
  constructor <;> linarith
example : ∃ lag g, |g - 22.5| < (0.05 : ℝ) ∧ |lag - 74| < (0.5 : ℝ) := let ⟨l, g, _, h, hl, h1, h2⟩ := n1kz
  have k := naloga1_odgovor h hl le_rfl ((naloga1_prva _).2 ⟨by rw [h1]; norm_num, h1⟩) ((naloga1_druga _).1.2 ⟨by rw [h2]; norm_num, h2⟩); ⟨l, g, k.2.2.1, k.2.2.2.2⟩

/-! ## Naloga 2 -/

/-- Naloga 2, korak 2: zaporedje podvojitev in njegova vrednost na funkciji N(t) v času t = n·g.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#naloga2-izpeljava
besedilo: »Izpeljava: po vsaki generaciji je celic dvakrat več, $N_k = 2N_{k-1}$, zato po $n$ generacijah $N = 2^n N_0$; ker je $n = t/g$, velja $N = N_0 \cdot 2^{t/g}$.« -/
theorem naloga2_izpeljava {g : ℝ} {N : ℝ → ℝ} (h : Rast g N) : (∀ k : ℕ, 1 ≤ k → N (k * g) = 2 * N ((k - 1 : ℕ) * g)) ∧ (∀ n : ℕ, N (n * g) = 2 ^ n * N 0) ∧ ∀ t, N t = N 0 * 2 ^ (t / g) := by
  refine ⟨fun k hk => ?_, fun n => by rw [zakon_k h n rfl, mul_comm], zakon h⟩
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hk
  rw [zakon_k h (m + 1) rfl, Nat.add_sub_cancel, zakon_k h m rfl]; ring
example := (naloga2_izpeljava (zgled (g := 20) (N₀ := 1000) (by norm_num) (by norm_num))).1 3 (by norm_num)

/-- Naloga 2, korak 3: log N je linearna funkcija časa; naklon je stalen odvod, začetna vrednost log N₀.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#naloga2-premica
besedilo: »Logaritmiraš: $\log N = \log N_0 + \dfrac{\log 2}{g}\,t$. To je linearna funkcija $t$, torej premica z naklonom $\log 2/g$ in začetno vrednostjo $\log N_0$.« -/
theorem naloga2_premica {g : ℝ} {N : ℝ → ℝ} (h : Rast g N) :
    (∀ t, lg (N t) = lg (N 0) + lg 2 / g * t) ∧ (∀ t, HasDerivAt (fun t => lg (N t)) (lg 2 / g) t) := by
  refine ⟨premica h, fun t => ?_⟩
  rw [show (fun t => lg (N t)) = fun t => lg (N 0) + lg 2 / g * t from funext (premica h)]
  exact (((hasDerivAt_id' t).const_mul _).const_add _).congr_deriv (mul_one _)
example := naloga2_premica (zgled (g := 20) (N₀ := 1000) (by norm_num) (by norm_num))

/-- Naloga 2, korak 4.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#naloga2-mi
besedilo: »Zapis $N = N_0\,e^{\mu t}$ mora ob $t = g$ dati $2N_0$: $e^{\mu g} = 2$, zato $\mu g = \ln 2$ in $\mu = \ln 2/g$.« -/
theorem naloga2_mi {g μ N₀ : ℝ} (hg : 0 < g) (h0 : 0 < N₀) : (N₀ * Real.exp (μ * g) = 2 * N₀ ↔ Real.exp (μ * g) = 2) ∧ (Real.exp (μ * g) = 2 ↔ μ * g = Real.log 2) ∧
    (μ * g = Real.log 2 ↔ μ = Real.log 2 / g) := by
  refine ⟨by rw [mul_comm, mul_left_inj' h0.ne'], ⟨fun h => by rw [← h, Real.log_exp], fun h => by rw [h, Real.exp_log (by norm_num)]⟩, (eq_div_iff hg.ne').symm⟩
example := naloga2_mi (g := 20) (μ := 3) (N₀ := 5) (by norm_num) (by norm_num)

/-- Monodova enačba. -/
noncomputable def monod (m K S : ℝ) : ℝ := m * S / (K + S)

/-- Naloga 2, korak 5: μ_max je zgornja meja, ki se ji μ poljubno približa, K_S pa natanko tista koncentracija, pri kateri je μ = μ_max/2.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#naloga2-monod
besedilo: »je specifična hitrost rasti odvisna od koncentracije omejujočega hranila $S$ kot $\mu = \mu_\mathrm{max}\,S/(K_S + S)$, kjer je $\mu_\mathrm{max}$ največja specifična hitrost rasti, $K_S$ pa koncentracija, pri kateri je $\mu = \mu_\mathrm{max}/2$« -/
theorem naloga2_monod {m K : ℝ} (hm : 0 < m) (hK : 0 < K) : IsLUB {μ | ∃ S, 0 ≤ S ∧ μ = monod m K S} m ∧ ∀ S, 0 ≤ S → (monod m K S = m / 2 ↔ S = K) := by
  have lt : ∀ S, 0 ≤ S → monod m K S < m := fun S hS => by unfold monod; rw [div_lt_iff₀ (by linarith)]; nlinarith
  refine ⟨⟨by rintro _ ⟨S, hS, rfl⟩; exact (lt S hS).le, fun b hb => ?_⟩, fun S hS => ?_⟩
  · by_contra q; push Not at q
    have b0 : 0 ≤ b := hb ⟨0, le_rfl, by unfold monod; simp⟩
    have d : 0 < m - b := by linarith
    have := hb ⟨K * (b + 1) / (m - b), by positivity, rfl⟩
    unfold monod at this
    rw [div_le_iff₀ (by positivity)] at this
    have e : K * (b + 1) / (m - b) * (m - b) = K * (b + 1) := div_mul_cancel₀ _ d.ne'
    nlinarith
  · unfold monod; rw [div_eq_div_iff (by linarith) (by norm_num)]
    constructor
    · intro h; have : m * (S - K) = 0 := by linarith
      rcases mul_eq_zero.1 this with h | h <;> linarith
    · rintro rfl; ring
example := (naloga2_monod (m := 2) (K := 0.1) (by norm_num) (by norm_num)).2 0.1 (by norm_num)
example := naloga2_monod (m := 2) (K := 0.1) (by norm_num) (by norm_num)

/-- Naloga 2, korak 6: končna gostota je Y·S (stalen izkoristek Y na enoto hranila); podvojitev S jo podvoji in dvigne logaritem za log 2 ≈ 0,3.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#naloga2-planota
besedilo: »Planota: končna gostota je sorazmerna s porabljenim omejujočim hranilom (stalen izkoristek biomase na enoto hranila), zato je pri dvakratni količini približno dvakrat višja, če hranilo ostane omejujoče (ne poide prej kaj drugega); na logaritemski osi se dvigne za $\log 2 \approx 0{,}3$.« -/
theorem naloga2_planota {Y S : ℝ} (hY : 0 < Y) (hS : 0 < S) : Y * (2 * S) = 2 * (Y * S) ∧ lg (Y * (2 * S)) - lg (Y * S) = lg 2 ∧ |lg 2 - 0.3| < 0.05 := by
  refine ⟨by ring, ?_, by rw [abs_lt]; constructor <;> linarith [lg2.1, lg2.2]⟩
  rw [show Y * (2 * S) = 2 * (Y * S) by ring, lg_mul (by norm_num) (by positivity)]; ring
example := naloga2_planota (Y := 0.5) (S := 3) (by norm_num) (by norm_num)

/-! ## Drugače in Preveri se -/

/-- Postopek, korak 4: 1024 se od 1000 razlikuje za manj kot 2,5 %.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#potenca-1024
besedilo: »$2^{10} = 1024$, kar je približno $10^{3}$.« -/
theorem potenca_1024 : (2 : ℝ) ^ 10 = 1024 ∧ |(2 : ℝ) ^ 10 / 10 ^ 3 - 1| < 0.025 := ⟨by norm_num, by rw [abs_lt]; norm_num⟩

/-- Postopek iz dveh meritev, korak 3.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#postopek-deli
besedilo: »Deli z $\log 2 = 0{,}301$; dobiš $n$.« -/
theorem postopek_deli {N₀ N n : ℝ} (h0 : 0 < N₀) (h : N = N₀ * 2 ^ n) : (lg N - lg N₀) / lg 2 = n ∧ |lg 2 - 0.301| < 0.0005 :=
  ⟨((gen h0 (h ▸ mul_pos h0 (dvap n))).1 h).symm, by rw [abs_lt]; constructor <;> linarith [lg2.1, lg2.2]⟩
example := postopek_deli (N₀ := 5) (N := 5 * 2 ^ (3 : ℝ)) (n := 3) (by norm_num) rfl

/-- Postopek na podatkih primera 2: iz razmerja 64 v 240 minutah.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#postopek-primer2
besedilo: »razmerje je $64 = 2^6$, zato $n = 6$ in $g = 240 : 6 = 40\,\mathrm{min}$.« -/
theorem postopek_primer2 {g : ℝ} {N : ℝ → ℝ} (h : Rast g N) (h1 : N 240 / N 0 = 64) : (64 : ℝ) = 2 ^ 6 ∧ (∀ n : ℝ, N 240 = N 0 * 2 ^ n ↔ n = 6) ∧ g = 240 / 6 ∧ g = 40 := by
  have e : 240 / g = 6 := (napaka_razmerje h 240 _ rfl).2.2.1.1 h1
  have hg := h.gpoz.ne'
  have g40 : g = 40 := by field_simp at e; linarith
  exact ⟨by norm_num, fun n => by rw [(stevilo_generacij h).1, e], by rw [g40]; norm_num, g40⟩
example := postopek_primer2 (zgled (g := 40) (N₀ := 7) (by norm_num) (by norm_num)) (by norm_num)

/-- Bolj natančno: μ za g = 20 min = 1/3 h.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#mi-dvajset-minut
besedilo: »Ker se v času $g$ število podvoji, velja $\mu = \dfrac{\ln 2}{g}$. Za $g = 20\,\mathrm{min}$ je $\mu \approx 2{,}1\,\mathrm{h^{-1}}$.« -/
theorem mi_dvajset_minut {g μ : ℝ} {N : ℝ → ℝ} (h : Rast g N) (e : ∀ t, N t = N 0 * Real.exp (μ * t)) : μ = Real.log 2 / g ∧ (g = 20 / 60 → |μ - 2.1| < 0.05) := by
  have m := (mi h e).2
  refine ⟨m, fun hg => ?_⟩
  rw [m, hg, abs_lt]; constructor <;> linarith [ln2.1, ln2.2]
/-- pomozno -/
theorem zgled_h : ∀ t : ℝ, (fun t : ℝ => (1000 : ℝ) * 2 ^ (t / (20 / 60))) t = (fun t : ℝ => (1000 : ℝ) * 2 ^ (t / (20 / 60))) 0 * Real.exp (Real.log 2 / (20 / 60) * t) := fun t => by
  simp only [zero_div, Real.rpow_zero, mul_one]
  rw [dva_ln]; congr 2; ring
example := (mi_dvajset_minut (zgled (g := 20 / 60) (N₀ := 1000) (by norm_num) (by norm_num)) zgled_h).2 rfl

/-- Monodova enačba pri veliki koncentraciji: μ → μ_max; podvojitev S poveča μ za manj kot delež K_S/S, torej je pri S ≫ K_S naklon skoraj enak.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#monod-velika-koncentracija
besedilo: »Pri veliki $S$ je $\mu \approx \mu_\mathrm{max}$« -/
theorem monod_velika_koncentracija {m K : ℝ} (hm : 0 < m) (hK : 0 < K) : Tendsto (monod m K) atTop (𝓝 m) ∧
    ∀ S, 0 < S → monod m K S < monod m K (2 * S) ∧ monod m K (2 * S) < monod m K S * (1 + K / S) := by
  refine ⟨?_, fun S hS => ⟨?_, ?_⟩⟩
  · have a : Tendsto (fun S : ℝ => m - m * K / (K + S)) atTop (𝓝 (m - 0)) := tendsto_const_nhds.sub (tendsto_const_nhds.div_atTop (tendsto_atTop_add_const_left _ _ tendsto_id))
    rw [sub_zero] at a
    refine a.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with S hS
    unfold monod; field_simp; ring
  · unfold monod; rw [div_lt_div_iff₀ (by positivity) (by positivity)]
    have : 0 < m * S * K := by positivity
    linarith
  · have e : monod m K S * (1 + K / S) = m := by unfold monod; field_simp; ring
    rw [e]; unfold monod; rw [div_lt_iff₀ (by positivity)]; nlinarith
example := (monod_velika_koncentracija (m := 2) (K := 0.1) (by norm_num) (by norm_num)).2 5 (by norm_num)
example := monod_velika_koncentracija (m := 2) (K := 0.1) (by norm_num) (by norm_num)

/-- Preveri se 4, prištevanje: P raste za 100 na korak; po 4 korakih je 500, pravilno pa 1600.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#kviz4-pristevanje
besedilo: »To je prištevanje: $100 + 4 \cdot 100$. Celice se v vsaki generaciji podvojijo, torej množimo.« -/
theorem kviz4_pristevanje {P : ℕ → ℝ} (p0 : P 0 = 100) (hp : ∀ k, P (k + 1) = P k + 100) {N : ℝ → ℝ} (h : Rast 15 N) (h0 : N 0 = 100) :
    P 4 = 100 + 4 * 100 ∧ P 4 = 500 ∧ N 60 ≠ P 4 := by
  have e : P 4 = 500 := by rw [hp, hp, hp, hp, p0]; norm_num
  refine ⟨by rw [e]; norm_num, e, ?_⟩
  rw [e, zakon_k h 4 (by norm_num), h0]; norm_num
example := kviz4_pristevanje (P := fun k => 100 * ((k : ℝ) + 1)) (by norm_num) (fun k => by push_cast; ring) (zgled (g := 15) (N₀ := 100) (by norm_num) (by norm_num)) (by norm_num)

/-- Preveri se 4: 100·4·2 = 800 ni število celic po 4 generacijah; to je 100·2⁴.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#kviz4-eksponent
besedilo: »To je $100 \cdot 4 \cdot 2$. Število generacij gre v eksponent: $2^4$, ne $4 \cdot 2$.« -/
theorem kviz4_eksponent {N : ℝ → ℝ} (h : Rast 15 N) (h0 : N 0 = 100) : N 60 = 100 * 2 ^ 4 ∧ (100 * 4 * 2 : ℝ) = 800 ∧ N 60 ≠ 100 * 4 * 2 := by
  rw [zakon_k h 4 (by norm_num), h0]; norm_num
example := kviz4_eksponent (zgled (g := 15) (N₀ := 100) (by norm_num) (by norm_num)) (by norm_num)

/-- Preveri se 4: po 1 uri = 60 min.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#kviz4-izid
besedilo: »$n = \dfrac{60\,\mathrm{min}}{15\,\mathrm{min}} = 4$, $N = 100 \cdot 2^4 = 1600$.« -/
theorem kviz4_izid {N : ℝ → ℝ} (h : Rast 15 N) (h0 : N 0 = 100) : (60 / 15 : ℝ) = 4 ∧ (∀ n : ℝ, N 60 = N 0 * 2 ^ n ↔ n = 4) ∧ N 60 = 100 * 2 ^ 4 ∧ N 60 = 1600 := by
  refine ⟨by norm_num, fun n => by rw [(stevilo_generacij h).1]; norm_num, ?_⟩
  rw [zakon_k h 4 (by norm_num), h0]; norm_num
example := kviz4_izid (zgled (g := 15) (N₀ := 100) (by norm_num) (by norm_num)) (by norm_num)

/-- pomozno -/
theorem k5 {g : ℝ} {N : ℝ → ℝ} (h : Rast g N) (h0 : N 0 = 10 ^ 4) (h1 : N 90 = 8 * 10 ^ 4) : 90 / g = 3 ∧ g = 30 := by
  have e : 90 / g = 3 := by rw [gen_t h, h0, h1]; exact ((gen (by norm_num) (by norm_num)).1 (by norm_num)).symm
  have hg := h.gpoz.ne'
  exact ⟨e, by field_simp at e; linarith⟩

/-- Preveri se 5: 90 : 8 = 11,25 ni generacijski čas; generacije so 3.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#kviz5-deljenje
besedilo: »Tako dobiš, če čas deliš z razmerjem $8$. Razmerje je $2^n$, zato je generacij le $3$.« -/
theorem kviz5_deljenje {g : ℝ} {N : ℝ → ℝ} (h : Rast g N) (h0 : N 0 = 10 ^ 4) (h1 : N 90 = 8 * 10 ^ 4) :
    90 / (N 90 / N 0) = 11.25 ∧ g ≠ 11.25 ∧ N 90 / N 0 = 2 ^ (90 / g) ∧ 90 / g = 3 := by
  obtain ⟨a, b⟩ := k5 h h0 h1
  refine ⟨by rw [h0, h1]; norm_num, by rw [b]; norm_num, ?_, a⟩
  rw [a, h0, h1]; norm_num
example := kviz5_deljenje (zgled (g := 30) (N₀ := 10 ^ 4) (by norm_num) (by norm_num)) (by norm_num) (by norm_num)

/-- Preveri se 5: v 90 minutah povečanje 8-krat, to so tri podvojitve, zato 90 min ni generacijski čas.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#kviz5-devetdeset
besedilo: »V $90$ minutah se število ni le podvojilo, ampak povečalo $8$-krat; to so tri podvojitve.« -/
theorem kviz5_devetdeset {g : ℝ} {N : ℝ → ℝ} (h : Rast g N) (h0 : N 0 = 10 ^ 4) (h1 : N 90 = 8 * 10 ^ 4) :
    N 90 = 8 * N 0 ∧ N 90 ≠ 2 * N 0 ∧ (∀ n : ℝ, N 90 = N 0 * 2 ^ n ↔ n = 3) ∧ g ≠ 90 := by
  obtain ⟨a, b⟩ := k5 h h0 h1
  exact ⟨by rw [h0, h1], by rw [h0, h1]; norm_num, fun n => by rw [(stevilo_generacij h).1, a], by rw [b]; norm_num⟩
example := kviz5_devetdeset (zgled (g := 30) (N₀ := 10 ^ 4) (by norm_num) (by norm_num)) (by norm_num) (by norm_num)

/-- Preveri se 5, izid.
trditev: UNI-ULFKKT-NMIKRO/mikrobna-rast#kviz5-izid
besedilo: »Razmerje $8 = 2^3$, zato $n = 3$ in $g = \dfrac{90\,\mathrm{min}}{3} = 30\,\mathrm{min}$.« -/
theorem kviz5_izid {g : ℝ} {N : ℝ → ℝ} (h : Rast g N) (h0 : N 0 = 10 ^ 4) (h1 : N 90 = 8 * 10 ^ 4) :
    N 90 / N 0 = 8 ∧ (8 : ℝ) = 2 ^ 3 ∧ (∀ n : ℝ, N 90 = N 0 * 2 ^ n ↔ n = 3) ∧ g = 90 / 3 ∧ g = 30 := by
  obtain ⟨a, b⟩ := k5 h h0 h1
  exact ⟨by rw [h0, h1]; norm_num, by norm_num, (kviz5_devetdeset h h0 h1).2.2.1, by rw [b]; norm_num, b⟩
example := kviz5_izid (zgled (g := 30) (N₀ := 10 ^ 4) (by norm_num) (by norm_num)) (by norm_num) (by norm_num)

end Evklid.Lekcije.UNI_ULFKKT_NMIKRO.MikrobnaRast
