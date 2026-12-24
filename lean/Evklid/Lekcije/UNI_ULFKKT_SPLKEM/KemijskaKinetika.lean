/-
vir: content/lessons/UNI-ULFKKT-SPLKEM/kemijska-kinetika.md
sha256: faa6b04dd8eda54cfba438b0b3292230136c982c91ac2c8f341ba07c71bf5dfb
Model: koncentracije so realna števila v mol/L, časi v s, min ali h (kot v lekciji), temperature v K, energije v J/mol; enote so izpuščene. `Kin m k c₀ T c`: na časovnem intervalu [0, T] ima
koncentracija c začetno vrednost c₀ > 0, ostaja pozitivna (snov A še ni porabljena) in zadošča zakonu hitrosti −d[A]/dt = k[A]^m (v krajiščih enostranski odvod). `arr A Ea R T` je Arrheniusova
enačba. Predpostavke modela (naravni zakoni in podatki) so zakon hitrosti, Arrheniusova enačba, stehiometrija (`Potek`: koncentracije se spreminjajo z enim samim obsegom reakcije ξ),
K = k→/k← za elementarni korak in enak predeksponentni faktor s katalizatorjem in brez njega; vsi izidi so izpeljani. »≈« je dokazan z mejo pol enote zadnjega zapisanega
mesta; »=« pri zaokroženih vrednostih je dokazan enako kot »≈«, izid pa praviloma še z nezaokroženimi vmesnimi vrednostmi.
Ni v Leanu: da zakoni hitrosti in Arrheniusova enačba veljajo za resnične snovi (izkustvo); obrazec v = k[A]^m[B]^n in Arrheniusova enačba sama (definiciji); enote konstant;
mehanizmi, molekularnost in korak, ki določa hitrost, kot kemijski pojmi (dokazani so seštevek korakov, redi in izidi iz zakona hitrosti); teorija trkov in število trkov (2 %); ΔH in ΔG
katalizirane reakcije; homogena in heterogena kataliza; Eyringova enačba; približek stacionarnega stanja; uporaba v stroki, analogije, risba; besedila nalog (podatki so v predpostavkah izrekov).
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.UNI_ULFKKT_SPLKEM.KemijskaKinetika

open Real Set

/-- Koncentracija c(t) snovi A na intervalu [0, T] pri zakonu hitrosti −d[A]/dt = k[A]^m z začetno koncentracijo c₀. -/
structure Kin (m : ℕ) (k c₀ T : ℝ) (c : ℝ → ℝ) : Prop where
  zakon : ∀ t ∈ Icc 0 T, HasDerivWithinAt c (-(k * c t ^ m)) (Icc 0 T) t
  zacetek : c 0 = c₀
  poz : ∀ t ∈ Icc 0 T, 0 < c t

/-- Zakon hitrosti v = k[A]^m[B]^n (reda sta realni števili). -/
noncomputable def zak (k m n A B : ℝ) : ℝ := k * A ^ m * B ^ n

/-- Arrheniusova enačba k = A·e^(−Ea/(RT)). -/
noncomputable def arr (A Ea R T : ℝ) : ℝ := A * exp (-(Ea / (R * T)))

/-- Potek reakcije: za vsak mol/L obsega ξ se porabi a mol/L snovi A in nastane c mol/L snovi C. -/
structure Potek (a c : ℝ) (A C ξ : ℝ → ℝ) : Prop where
  poraba : ∀ t, A t = A 0 - a * ξ t
  nastanek : ∀ t, C t = C 0 + c * ξ t

/-! ## Pomožno -/

/-- Spodnja meja za ln c iz cele potence števila e.
pomozno -/
theorem ln_sp (c : ℝ) (q a : ℕ) (hq : 0 < q) (h : (2.7182818286 : ℝ) ^ a < c ^ q) : (a : ℝ) / q < Real.log c := by
  have k : Real.exp 1 ^ a < c ^ q := lt_of_le_of_lt (pow_le_pow_left₀ (Real.exp_pos 1).le Real.exp_one_lt_d9.le a) h
  have k2 := Real.log_lt_log (pow_pos (Real.exp_pos 1) a) k
  rw [Real.log_pow, Real.log_pow, Real.log_exp, mul_one] at k2
  rw [div_lt_iff₀ (by exact_mod_cast hq)]; linarith

/-- Zgornja meja za ln c iz cele potence števila e.
pomozno -/
theorem ln_zg (c : ℝ) (q b : ℕ) (hc : 0 < c) (hq : 0 < q) (h : c ^ q < (2.7182818283 : ℝ) ^ b) : Real.log c < (b : ℝ) / q := by
  have k : c ^ q < Real.exp 1 ^ b := lt_of_lt_of_le h (pow_le_pow_left₀ (by norm_num) Real.exp_one_gt_d9.le b)
  have k2 := Real.log_lt_log (pow_pos hc q) k
  rw [Real.log_pow, Real.log_pow, Real.log_exp, mul_one] at k2
  rw [lt_div_iff₀ (by exact_mod_cast hq)]; linarith

/-- pomozno -/
theorem ln2 : 0.693147 < log 2 ∧ log 2 < 0.693148 := by
  have a := Real.log_two_gt_d9
  have b := Real.log_two_lt_d9
  constructor <;> linarith

/-- Meji za ln 5.
pomozno -/
theorem ln5 : 1.6093 < Real.log (5) ∧ Real.log (5) < 1.6095 := by
  have h1 := ln_sp (5) 64 103 (by norm_num) (by norm_num)
  have h2 := ln_zg (5) 169 272 (by norm_num) (by norm_num) (by rw [show 272 = 200 * 1 + 72 from rfl, pow_add, pow_mul]; norm_num)
  norm_num at h1 h2 ⊢
  constructor <;> linarith

/-- Meji za ln 10/9.
pomozno -/
theorem ln109 : 0.10535 < Real.log (10/9) ∧ Real.log (10/9) < 0.10537 := by
  have h1 := ln_sp (10/9) 541 57 (by norm_num) (by rw [show 541 = 200 * 2 + 141 from rfl, pow_add, pow_mul]; norm_num)
  have h2 := ln_zg (10/9) 503 53 (by norm_num) (by norm_num) (by rw [show 503 = 200 * 2 + 103 from rfl, pow_add, pow_mul]; norm_num)
  norm_num at h1 h2 ⊢
  constructor <;> linarith

/-- pomozno -/
theorem ln09 : log 0.90 = -log (10 / 9) := by rw [← log_inv]; norm_num

/-- Integrirani zakon v splošnem: če je G′(x)·x^m = 1, je G(c(t)) = G(c₀) − kt.
pomozno -/
theorem int_zakon {m : ℕ} {k c₀ T : ℝ} {c : ℝ → ℝ} (h : Kin m k c₀ T c) (G g : ℝ → ℝ) (hG : ∀ x, 0 < x → HasDerivAt G (g x) x)
    (hg : ∀ x, 0 < x → g x * x ^ m = 1) {t : ℝ} (ht : t ∈ Icc 0 T) : G (c t) = G c₀ - k * t := by
  have d : ∀ s ∈ Icc 0 T, HasDerivWithinAt (fun s => G (c s) + k * s) 0 (Icc 0 T) s := fun s hs => by
    have h1 := (hG (c s) (h.poz s hs)).comp_hasDerivWithinAt s (h.zakon s hs)
    have h2 : HasDerivWithinAt (fun s => k * s) (k * 1) (Icc 0 T) s := ((hasDerivAt_id s).const_mul k).hasDerivWithinAt
    refine (h1.add h2).congr_deriv ?_
    have := hg (c s) (h.poz s hs)
    linear_combination -k * this
  have k1 := constant_of_has_deriv_right_zero (a := 0) (b := T) (f := fun s => G (c s) + k * s)
    (fun s hs => (d s hs).continuousWithinAt) (fun s hs => (d s ⟨hs.1, hs.2.le⟩).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem hs)) t ht
  simp only [h.zacetek, mul_zero, add_zero] at k1
  linarith

/-- Rešitev za 0. red.
pomozno -/
theorem r0 {k c₀ T : ℝ} {c : ℝ → ℝ} (h : Kin 0 k c₀ T c) {t : ℝ} (ht : t ∈ Icc 0 T) : c t = c₀ - k * t :=
  int_zakon h (fun x => x) (fun _ => 1) (fun x _ => hasDerivAt_id x) (fun x _ => by simp) ht

/-- pomozno -/
theorem c0_poz {m : ℕ} {k c₀ T : ℝ} {c : ℝ → ℝ} (h : Kin m k c₀ T c) (hT : 0 ≤ T) : 0 < c₀ := by
  rw [← h.zacetek]; exact h.poz 0 ⟨le_rfl, hT⟩

/-- Rešitev za 1. red, logaritemska oblika.
pomozno -/
theorem r1l {k c₀ T : ℝ} {c : ℝ → ℝ} (h : Kin 1 k c₀ T c) {t : ℝ} (ht : t ∈ Icc 0 T) : log (c t) = log c₀ - k * t :=
  int_zakon h log (fun x => x⁻¹) (fun x hx => hasDerivAt_log hx.ne') (fun x hx => by rw [pow_one, inv_mul_cancel₀ hx.ne']) ht

/-- Rešitev za 1. red.
pomozno -/
theorem r1 {k c₀ T : ℝ} {c : ℝ → ℝ} (h : Kin 1 k c₀ T c) {t : ℝ} (ht : t ∈ Icc 0 T) : c t = c₀ * exp (-(k * t)) := by
  have hc := c0_poz h (ht.1.trans ht.2)
  rw [← exp_log (h.poz t ht), r1l h ht, sub_eq_add_neg, exp_add, exp_log hc]

/-- Rešitev za 2. red.
pomozno -/
theorem r2 {k c₀ T : ℝ} {c : ℝ → ℝ} (h : Kin 2 k c₀ T c) {t : ℝ} (ht : t ∈ Icc 0 T) : 1 / c t = 1 / c₀ + k * t := by
  have := int_zakon h (fun x => -x⁻¹) (fun x => (x ^ 2)⁻¹) (fun x hx => (hasDerivAt_inv hx.ne').neg.congr_deriv (neg_neg _))
    (fun x hx => inv_mul_cancel₀ (pow_pos hx 2).ne') ht
  simp only [one_div]; linarith

/-- Obstoj rešitve 0. reda, dokler snov ni porabljena.
pomozno -/
theorem j0 {k c₀ T : ℝ} (hk : 0 ≤ k) (h : k * T < c₀) : Kin 0 k c₀ T fun t => c₀ - k * t := by
  refine ⟨fun t _ => ?_, by simp, fun t ht => ?_⟩
  · exact (((hasDerivAt_id t).const_mul k).const_sub c₀).hasDerivWithinAt.congr_deriv (by simp)
  · have := mul_le_mul_of_nonneg_left ht.2 hk
    show 0 < c₀ - k * t
    linarith

/-- Obstoj rešitve 1. reda.
pomozno -/
theorem j1 (k T : ℝ) {c₀ : ℝ} (hc : 0 < c₀) : Kin 1 k c₀ T fun t => c₀ * exp (-(k * t)) := by
  refine ⟨fun t _ => ?_, by simp, fun t _ => by positivity⟩
  exact ((((hasDerivAt_id t).const_mul k).neg.exp).const_mul c₀).hasDerivWithinAt.congr_deriv (by simp; ring)

/-- Obstoj rešitve 2. reda.
pomozno -/
theorem j2 {k c₀ : ℝ} (T : ℝ) (hk : 0 ≤ k) (hc : 0 < c₀) : Kin 2 k c₀ T fun t => (1 / c₀ + k * t)⁻¹ := by
  have p : ∀ t ∈ Icc 0 T, 0 < 1 / c₀ + k * t := fun t ht => by have := mul_nonneg hk ht.1; positivity
  refine ⟨fun t ht => ?_, by simp, fun t ht => inv_pos.2 (p t ht)⟩
  exact ((((hasDerivAt_id t).const_mul k).const_add (1 / c₀)).inv (p t ht).ne').hasDerivWithinAt.congr_deriv (by simp [div_eq_mul_inv])

/-- Razpolovni časi treh redov.
pomozno -/
theorem pol0 {k c₀ T : ℝ} {c : ℝ → ℝ} (hk : 0 < k) (h : Kin 0 k c₀ T c) {τ : ℝ} (hτ : τ ∈ Icc 0 T) : c τ = c₀ / 2 ↔ τ = c₀ / (2 * k) := by
  rw [r0 h hτ, eq_div_iff two_ne_zero, eq_div_iff (by positivity)]; constructor <;> intro e <;> linarith

/-- pomozno -/
theorem pol1 {k c₀ T : ℝ} {c : ℝ → ℝ} (hk : 0 < k) (h : Kin 1 k c₀ T c) {τ : ℝ} (hτ : τ ∈ Icc 0 T) : c τ = c₀ / 2 ↔ τ = log 2 / k := by
  have hc := c0_poz h (hτ.1.trans hτ.2)
  rw [← log_injOn_pos.eq_iff (h.poz τ hτ) (show 0 < c₀ / 2 by positivity), r1l h hτ, log_div hc.ne' two_ne_zero, eq_div_iff hk.ne']
  constructor <;> intro e <;> linarith

/-- pomozno -/
theorem pol2 {k c₀ T : ℝ} {c : ℝ → ℝ} (hk : 0 < k) (h : Kin 2 k c₀ T c) {τ : ℝ} (hτ : τ ∈ Icc 0 T) : c τ = c₀ / 2 ↔ τ = 1 / (k * c₀) := by
  have hc := c0_poz h (hτ.1.trans hτ.2)
  have e : c τ = c₀ / 2 ↔ 1 / c τ = 2 / c₀ := by
    rw [div_eq_div_iff (h.poz τ hτ).ne' hc.ne']; constructor <;> intro e <;> linarith
  have e2 : (2 / c₀ : ℝ) = 1 / c₀ + 1 / c₀ := by ring
  rw [e, r2 h hτ, e2, add_right_inj, eq_div_iff hc.ne', eq_div_iff (by positivity)]
  constructor <;> intro e <;> linarith

/-! ## Hitrost in red reakcije -/

/-- Za reakcijo aA + … → cC + … (A(t) = A(0) − aξ(t), C(t) = C(0) + cξ(t)) dajeta obe snovi isto hitrost, in ta je odvod obsega reakcije ξ.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#hitrost
besedilo: »$$v = -\frac{1}{a}\frac{\mathrm{d}[\mathrm{A}]}{\mathrm{d}t} = \frac{1}{c}\frac{\mathrm{d}[\mathrm{C}]}{\mathrm{d}t}.$$« -/
theorem hitrost {a c A' C' t : ℝ} {A C ξ : ℝ → ℝ} (ha : a ≠ 0) (hc : c ≠ 0) (h : Potek a c A C ξ) (hA : HasDerivAt A A' t) (hC : HasDerivAt C C' t) :
    -(1 / a) * A' = 1 / c * C' ∧ HasDerivAt ξ (-(1 / a) * A') t := by
  have e1 : ξ = fun t => (A 0 - A t) / a := by funext s; rw [h.poraba s]; field_simp; ring
  have e2 : ξ = fun t => (C t - C 0) / c := by funext s; rw [h.nastanek s]; field_simp; ring
  have d1 : HasDerivAt ξ (-A' / a) t := by rw [e1]; exact (hA.const_sub (A 0)).div_const a
  have d2 : HasDerivAt ξ (C' / c) t := by rw [e2]; exact (hC.sub_const (C 0)).div_const c
  have k := d1.unique d2
  exact ⟨by rw [one_div_mul_eq_div, ← k]; ring, d1.congr_deriv (by ring)⟩

/-- pomozno -/
theorem potek_je (a c A₀ C₀ v : ℝ) : Potek a c (fun t => A₀ - a * (v * t)) (fun t => C₀ + c * (v * t)) (fun t => v * t) := ⟨fun t => by simp, fun t => by simp⟩

/-- pomozno -/
theorem lin (p q v t : ℝ) : HasDerivAt (fun t => p + q * (v * t)) (q * v) t :=
  ((((hasDerivAt_id t).const_mul v).const_mul q).const_add p).congr_deriv (by simp)

example := hitrost (a := 2) (c := 4) (t := 1) two_ne_zero four_ne_zero (potek_je 2 4 5 0 3)
  ((lin 5 (-2) 3 1).congr_of_eventuallyEq (Filter.Eventually.of_forall fun s => by ring)) (lin 0 4 3 1)

/-- Hitrost, izračunana iz snovi A, je enaka hitrosti, izračunani iz produkta C, in je odvod obsega reakcije.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#povzetek-hitrost
besedilo: »Hitrost reakcije: $v = -\frac{1}{a}\frac{\mathrm{d}[\mathrm{A}]}{\mathrm{d}t}$« -/
theorem povzetek_hitrost {a c A' C' v t : ℝ} {A C ξ : ℝ → ℝ} (ha : a ≠ 0) (hc : c ≠ 0) (h : Potek a c A C ξ) (hA : HasDerivAt A A' t) (hC : HasDerivAt C C' t)
    (hv : HasDerivAt ξ v t) : v = -(1 / a) * A' ∧ v = 1 / c * C' := by
  have k := hitrost ha hc h hA hC
  have e := hv.unique k.2
  exact ⟨e, by rw [e, k.1]⟩

example := povzetek_hitrost (a := 2) (c := 4) (t := 1) (v := 3) two_ne_zero four_ne_zero (potek_je 2 4 5 0 3)
  ((lin 5 (-2) 3 1).congr_of_eventuallyEq (Filter.Eventually.of_forall fun s => by ring)) (lin 0 4 3 1) (((hasDerivAt_id (1 : ℝ)).const_mul 3).congr_deriv (by norm_num))

/-- pomozno -/
theorem dvakrat {k m n A B : ℝ} (hk : 0 < k) (hA : 0 < A) (hB : 0 < B) (f : ℝ) : zak k m n (2 * A) B = f * zak k m n A B ↔ (2 : ℝ) ^ m = f := by
  have p : 0 < k * A ^ m * B ^ n := by positivity
  rw [zak, zak, mul_rpow (by norm_num) hA.le, show k * (2 ^ m * A ^ m) * B ^ n = 2 ^ m * (k * A ^ m * B ^ n) by ring]
  exact ⟨fun h => mul_right_cancel₀ p.ne' h, fun h => by rw [h]⟩

/-- pomozno -/
theorem dvakratB {k m n A B : ℝ} (hk : 0 < k) (hA : 0 < A) (hB : 0 < B) (f : ℝ) : zak k m n A (2 * B) = f * zak k m n A B ↔ (2 : ℝ) ^ n = f := by
  have e : ∀ x y, zak k m n x y = zak k n m y x := fun x y => by unfold zak; ring
  rw [e, e A]; exact dvakrat hk hB hA f

/-- pomozno -/
theorem dva_na {m : ℝ} (r : ℕ) : (2 : ℝ) ^ m = 2 ^ r ↔ m = r := by
  rw [← rpow_natCast]; exact ⟨fun h => le_antisymm ((rpow_le_rpow_left_iff (by norm_num)).1 h.le) ((rpow_le_rpow_left_iff (by norm_num)).1 h.ge), fun h => by rw [h]⟩

/-- Podvojitev [A] početveri hitrost natanko tedaj, ko je 2^m = 4, in to natanko tedaj, ko je m = 2 (za vse realne rede).
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#red-iz-podvojitve
besedilo: »Če se ob podvojitvi $[\mathrm{A}]$ hitrost početveri, je $2^m = 4$ in $m = 2$.« -/
theorem red_iz_podvojitve {k m n A B : ℝ} (hk : 0 < k) (hA : 0 < A) (hB : 0 < B) :
    (zak k m n (2 * A) B = 4 * zak k m n A B ↔ (2 : ℝ) ^ m = 4) ∧ ((2 : ℝ) ^ m = 4 ↔ m = 2) := by
  refine ⟨dvakrat hk hA hB 4, ?_⟩
  have := dva_na (m := m) 2
  norm_num at this
  exact this

example := red_iz_podvojitve (k := 1) (m := 2) (n := 1) (A := 3) (B := 5) (by norm_num) (by norm_num) (by norm_num)

/-- Hitrost se ob podvojitvi [A] ne spremeni natanko tedaj, ko je m = 0; tedaj je enaka pri vsaki koncentraciji A.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#red-nic
besedilo: »$2^m = 1$, torej $m = 0$: hitrost od $[\mathrm{A}]$ ni odvisna.« -/
theorem red_nic {k m n A B : ℝ} (hk : 0 < k) (hA : 0 < A) (hB : 0 < B) : (zak k m n (2 * A) B = zak k m n A B ↔ (2 : ℝ) ^ m = 1) ∧
    ((2 : ℝ) ^ m = 1 ↔ m = 0) ∧ (m = 0 → ∀ x y, zak k m n x B = zak k m n y B) := by
  have a := dvakrat (m := m) (n := n) hk hA hB 1
  have b := dva_na (m := m) 0
  rw [one_mul] at a
  norm_num at b
  exact ⟨a, b, fun h x y => by simp [zak, h]⟩

example := (red_nic (k := 1) (m := 0) (n := 1) (A := 3) (B := 5) (by norm_num) (by norm_num) (by norm_num)).2.2 rfl

/-! ## Integrirani zakoni in razpolovni čas -/

/-- Iz v = −(1/a)·d[A]/dt in v = k[A]^m sledi poraba −d[A]/dt = a·v = (ak)[A]^m: koncentracija zadošča istemu zakonu s konstanto ak namesto k.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#konstanta-porabe
besedilo: »Pri reakciji $a\mathrm{A} \to$ produkti je poraba A $-\mathrm{d}[\mathrm{A}]/\mathrm{d}t = a\,v$, zato v spodnjih zvezah namesto $k$ nastopa $ak$ (konstanta porabe snovi A).« -/
theorem konstanta_porabe {m : ℕ} {a k c₀ T : ℝ} {c d v : ℝ → ℝ} (ha : a ≠ 0) (hd : ∀ t ∈ Icc 0 T, HasDerivWithinAt c (d t) (Icc 0 T) t)
    (hv : ∀ t ∈ Icc 0 T, v t = -(1 / a) * d t) (hz : ∀ t ∈ Icc 0 T, v t = k * c t ^ m) (h0 : c 0 = c₀) (hp : ∀ t ∈ Icc 0 T, 0 < c t) :
    (∀ t ∈ Icc 0 T, -d t = a * v t) ∧ Kin m (a * k) c₀ T c := by
  have e : ∀ t ∈ Icc 0 T, -d t = a * v t := fun t ht => by rw [hv t ht]; field_simp
  exact ⟨e, fun t ht => (hd t ht).congr_deriv (by linear_combination -(e t ht) - a * hz t ht), h0, hp⟩

/-- Izpolnljivost: 2A → produkti, k = 3, zato c = e^(−6t).
pomozno -/
theorem konstanta_porabe_pric : (∀ t ∈ Icc (0 : ℝ) 1, HasDerivWithinAt (fun t => 1 * exp (-(6 * t))) (-(6 * (1 * exp (-(6 * t))) ^ 1)) (Icc 0 1) t) ∧
    (∀ t ∈ Icc (0 : ℝ) 1, 3 * (1 * exp (-(6 * t))) ^ 1 = -(1 / 2) * -(6 * (1 * exp (-(6 * t))) ^ 1)) ∧ ∀ t ∈ Icc (0 : ℝ) 1, 0 < 1 * exp (-(6 * t)) :=
  ⟨(j1 6 1 one_pos).zakon, fun t _ => by ring, (j1 6 1 one_pos).poz⟩

example := konstanta_porabe (m := 1) (a := 2) (k := 3) (c₀ := 1) (T := 1) (c := fun t => 1 * exp (-(6 * t))) (v := fun t => 3 * (1 * exp (-(6 * t))) ^ 1)
  two_ne_zero konstanta_porabe_pric.1 konstanta_porabe_pric.2.1 (fun _ _ => rfl) (by simp) konstanta_porabe_pric.2.2

/-- Izpeljava za 1. red: integral od [A]₀ do [A] funkcije 1/x je −k krat integral po času od 0 do t, torej ln([A]/[A]₀) = −kt.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#izpeljava-1
besedilo: »$\int \dfrac{\mathrm{d}[\mathrm{A}]}{[\mathrm{A}]} = -k\int\mathrm{d}t$, torej $\ln\dfrac{[\mathrm{A}]}{[\mathrm{A}]_0} = -kt$« -/
theorem izpeljava_1 {k c₀ T : ℝ} {c : ℝ → ℝ} (h : Kin 1 k c₀ T c) {t : ℝ} (ht : t ∈ Icc 0 T) :
    ∫ x in c₀..c t, 1 / x = -k * ∫ _s in (0 : ℝ)..t, (1 : ℝ) ∧ log (c t / c₀) = -(k * t) := by
  have hc := c0_poz h (ht.1.trans ht.2)
  have e : log (c t / c₀) = -(k * t) := by rw [log_div (h.poz t ht).ne' hc.ne', r1l h ht]; ring
  refine ⟨?_, e⟩
  rw [integral_one_div_of_pos hc (h.poz t ht), e, intervalIntegral.integral_const]
  simp

example := izpeljava_1 (j1 2 5 (c₀ := 3) (by norm_num)) (t := 1) ⟨by norm_num, by norm_num⟩

/-- Zakon 1. reda z začetno koncentracijo [A]₀ > 0 na [0, T] velja natanko za c(t) = [A]₀e^(−kt).
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#zakon-1
besedilo: »$$[\mathrm{A}] = [\mathrm{A}]_0\,e^{-kt}.$$« -/
theorem zakon_1 {k c₀ T : ℝ} (hT : 0 ≤ T) (hc : 0 < c₀) (c : ℝ → ℝ) : Kin 1 k c₀ T c ↔ ∀ t ∈ Icc 0 T, c t = c₀ * exp (-(k * t)) := by
  refine ⟨fun h t ht => r1 h ht, fun h => ⟨fun t ht => ?_, by rw [h 0 ⟨le_rfl, hT⟩]; simp, fun t ht => by rw [h t ht]; positivity⟩⟩
  have := ((j1 k T hc).zakon t ht).congr h (h t ht)
  rwa [← h t ht] at this

example := zakon_1 (k := 2) (T := 1) (c₀ := 3) (by norm_num) (by norm_num)

/-- Iz ½ = e^(−kτ) sledi τ = ln 2/k (k > 0), in to je edini čas, ko je koncentracija na polovici začetne.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#razpolovni-1
besedilo: »$$t_{1/2} = \frac{\ln 2}{k},$$« -/
theorem razpolovni_1 {k c₀ T : ℝ} {c : ℝ → ℝ} (hk : 0 < k) (h : Kin 1 k c₀ T c) {τ : ℝ} (hτ : τ ∈ Icc 0 T) :
    (c τ = c₀ / 2 ↔ 1 / 2 = exp (-(k * τ))) ∧ (c τ = c₀ / 2 ↔ τ = log 2 / k) := by
  refine ⟨?_, pol1 hk h hτ⟩
  have hc := c0_poz h (hτ.1.trans hτ.2)
  rw [r1 h hτ]
  constructor
  · intro e; exact mul_left_cancel₀ hc.ne' (by linarith)
  · intro e; rw [← e]; ring

example := razpolovni_1 (T := 3) (τ := 1) one_pos (j1 1 3 one_pos) ⟨by norm_num, by norm_num⟩

/-- Razpolovni čas je za vse začetne koncentracije isti; pri razpolovnem času 23 min je konstanta porabe ln 2/23 ≈ 0,030 min⁻¹, in vrednosti tabele (0,0200; 0,0100; 0,0050; 0,0025
ob 0, 23, 46 in 69 min) so natanko vrednosti [A]₀e^(−kt).
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#tabela-n2o5
besedilo: »neodvisno od začetne koncentracije, točno kot pri $\mathrm{N_2O_5}$ v tabeli (konstanta porabe $\mathrm{N_2O_5}$ je $\ln 2/23\,\mathrm{min} \approx 0{,}030\,\mathrm{min^{-1}}$« -/
theorem tabela_n2o5 {k k' c₁ c₂ T : ℝ} {c d : ℝ → ℝ} (hT : 69 ≤ T) (hk : 0 < k) (h1 : Kin 1 k c₁ T c) (h2 : Kin 1 k c₂ T d) (hk' : 0 < k') {e : ℝ → ℝ} (h3 : Kin 1 k' 0.0200 T e)
    (h23 : e 23 = 0.0100) : (∀ τ ∈ Icc 0 T, c τ = c₁ / 2 ↔ d τ = c₂ / 2) ∧ k' = log 2 / 23 ∧ |k' - 0.030| < 0.0005 ∧ e 46 = 0.0050 ∧ e 69 = 0.0025 := by
  have i : ∀ s : ℝ, 0 ≤ s → s ≤ 69 → s ∈ Icc 0 T := fun s a b => ⟨a, b.trans hT⟩
  have hp := (pol1 hk' h3 (i 23 (by norm_num) (by norm_num))).1 (by rw [h23]; norm_num)
  have hk2 : k' = log 2 / 23 := by rw [eq_div_iff (by norm_num)]; rw [eq_div_iff hk'.ne'] at hp; linarith
  have q : exp (-(k' * 23)) = 1 / 2 := by rw [hk2, show -(log 2 / 23 * 23) = -log 2 by ring, exp_neg, exp_log two_pos]; norm_num
  refine ⟨fun τ hτ => by rw [pol1 hk h1 hτ, pol1 hk h2 hτ], hk2, ?_, ?_, ?_⟩
  · rw [hk2, abs_lt]; constructor <;> linarith [ln2.1, ln2.2]
  · rw [r1 h3 (i 46 (by norm_num) (by norm_num)), show -(k' * 46) = -(k' * 23) + -(k' * 23) by ring, exp_add, q]; norm_num
  · rw [r1 h3 (i 69 (by norm_num) (by norm_num)), show -(k' * 69) = -(k' * 23) + -(k' * 23) + -(k' * 23) by ring, exp_add, exp_add, q]; norm_num

/-- Izpolnljivost.
pomozno -/
theorem tabela_pric : 0.0200 * exp (-(log 2 / 23 * 23)) = 0.0100 := by
  rw [show -(log 2 / 23 * 23) = -log 2 by ring, exp_neg, exp_log two_pos]; norm_num

example := tabela_n2o5 (T := 69) le_rfl one_pos (j1 1 69 one_pos) (j1 1 69 two_pos) (k' := log 2 / 23) (div_pos (log_pos (by norm_num)) (by norm_num))
  (j1 (log 2 / 23) 69 (by norm_num)) tabela_pric

/-- 0. red, dokler je snov A prisotna: [A] pada linearno s časom, razpolovni čas je [A]₀/(2k).
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#red-0
besedilo: »**0. red:** $[\mathrm{A}] = [\mathrm{A}]_0 - kt$; premica $[\mathrm{A}]$ proti $t$; $t_{1/2} = [\mathrm{A}]_0/(2k)$.« -/
theorem red_0 {k c₀ T : ℝ} {c : ℝ → ℝ} (hk : 0 < k) (h : Kin 0 k c₀ T c) :
    (∀ t ∈ Icc 0 T, c t = c₀ - k * t) ∧ ∀ τ ∈ Icc 0 T, c τ = c₀ / 2 ↔ τ = c₀ / (2 * k) := ⟨fun _ ht => r0 h ht, fun _ hτ => pol0 hk h hτ⟩

example := (red_0 (T := 3) one_pos (j0 (c₀ := 4) zero_le_one (by norm_num))).2 2 ⟨by norm_num, by norm_num⟩

/-- 1. red: ln[A] je linearna funkcija časa z naklonom −k, razpolovni čas je ln 2/k.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#red-1
besedilo: »**1. red:** $\ln[\mathrm{A}] = \ln[\mathrm{A}]_0 - kt$; premica $\ln[\mathrm{A}]$ proti $t$; $t_{1/2} = \ln 2/k$.« -/
theorem red_1 {k c₀ T : ℝ} {c : ℝ → ℝ} (hk : 0 < k) (h : Kin 1 k c₀ T c) :
    (∀ t ∈ Icc 0 T, log (c t) = log c₀ - k * t) ∧ ∀ τ ∈ Icc 0 T, c τ = c₀ / 2 ↔ τ = log 2 / k := ⟨fun _ ht => r1l h ht, fun _ hτ => pol1 hk h hτ⟩

example := (red_1 (T := 3) one_pos (j1 1 3 (c₀ := 4) (by norm_num))).2 2 ⟨by norm_num, by norm_num⟩

/-- 2. red: 1/[A] je linearna funkcija časa z naklonom k, razpolovni čas je 1/(k[A]₀).
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#red-2
besedilo: »**2. red:** $1/[\mathrm{A}] = 1/[\mathrm{A}]_0 + kt$; premica $1/[\mathrm{A}]$ proti $t$; $t_{1/2} = 1/(k[\mathrm{A}]_0)$.« -/
theorem red_2 {k c₀ T : ℝ} {c : ℝ → ℝ} (hk : 0 < k) (h : Kin 2 k c₀ T c) :
    (∀ t ∈ Icc 0 T, 1 / c t = 1 / c₀ + k * t) ∧ ∀ τ ∈ Icc 0 T, c τ = c₀ / 2 ↔ τ = 1 / (k * c₀) := ⟨fun _ ht => r2 h ht, fun _ hτ => pol2 hk h hτ⟩

example := (red_2 (T := 3) one_pos (j2 3 zero_le_one (c₀ := 1) one_pos)).2 1 ⟨by norm_num, by norm_num⟩

/-- Čas od začetka do razpolovitve je τ₁, do četrtine τ₂; druga razpolovitev (τ₂ − τ₁) traja pri 2. redu dvakrat toliko kot prva.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#naslednji-razpolovni
besedilo: »Pri 2. redu je naslednji razpolovni čas dvakrat daljši od prejšnjega« -/
theorem naslednji_razpolovni {k c₀ T τ₁ τ₂ : ℝ} {c : ℝ → ℝ} (h : Kin 2 k c₀ T c) (h1 : τ₁ ∈ Icc 0 T) (h2 : τ₂ ∈ Icc 0 T) (hk : 0 < k)
    (e1 : c τ₁ = c₀ / 2) (e2 : c τ₂ = c₀ / 2 / 2) : τ₂ - τ₁ = 2 * τ₁ := by
  have hc := c0_poz h (h1.1.trans h1.2)
  have a := r2 h h1
  have b := r2 h h2
  rw [e1] at a
  rw [e2] at b
  have a' : k * τ₁ = 1 / c₀ := by field_simp at a ⊢; linarith
  have b' : k * τ₂ = 3 / c₀ := by field_simp at b ⊢; linarith
  refine mul_left_cancel₀ hk.ne' ?_
  linear_combination b' - 3 * a'

example := naslednji_razpolovni (T := 3) (τ₁ := 1) (τ₂ := 3) (j2 3 zero_le_one (c₀ := 1) one_pos) ⟨by norm_num, by norm_num⟩ ⟨by norm_num, by norm_num⟩ one_pos
  (by norm_num) (by norm_num)

/-- Razpolovitvi istega reda m z isto konstanto k iz začetnih koncentracij c in d (poteka x na [0, T] in y na [0, S]): razpolovna časa sta τ in σ. -/
def Dva (m : ℕ) (k c d τ σ : ℝ) : Prop :=
  ∃ (T S : ℝ) (x y : ℝ → ℝ), Kin m k c T x ∧ Kin m k d S y ∧ τ ∈ Icc 0 T ∧ σ ∈ Icc 0 S ∧ x τ = c / 2 ∧ y σ = d / 2

/-- Vsaka razpolovitev je nov začetek z manjšo koncentracijo (d < c): pri 1. redu je razpolovni čas enak, pri 2. redu daljši, pri 0. redu krajši.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#razpolovni-stalen
besedilo: »Stalen je le pri 1. redu. Pri 2. redu se z vsakim razpolovom podaljša, pri 0. redu skrajša.« -/
theorem razpolovni_stalen {k₀ k₁ k₂ c d τ₀ σ₀ τ₁ σ₁ τ₂ σ₂ : ℝ} (h0 : 0 < k₀) (h1 : 0 < k₁) (h2 : 0 < k₂) (hd : d < c) (r0 : Dva 0 k₀ c d τ₀ σ₀)
    (r1 : Dva 1 k₁ c d τ₁ σ₁) (r2 : Dva 2 k₂ c d τ₂ σ₂) : σ₁ = τ₁ ∧ τ₂ < σ₂ ∧ σ₀ < τ₀ := by
  obtain ⟨T, S, x, y, a, b, ta, tb, e, f⟩ := r0
  obtain ⟨T', S', x', y', a', b', ta', tb', e', f'⟩ := r1
  obtain ⟨T'', S'', x'', y'', a'', b'', ta'', tb'', e'', f''⟩ := r2
  have p : 0 < d := c0_poz b (tb.1.trans tb.2)
  have q : 0 < c := p.trans hd
  rw [pol0 h0 a ta] at e
  rw [pol0 h0 b tb] at f
  rw [pol1 h1 a' ta'] at e'
  rw [pol1 h1 b' tb'] at f'
  rw [pol2 h2 a'' ta''] at e''
  rw [pol2 h2 b'' tb''] at f''
  refine ⟨by rw [e', f'], ?_, ?_⟩
  · rw [e'', f'']; exact one_div_lt_one_div_of_lt (by positivity) (mul_lt_mul_of_pos_left hd h2)
  · rw [e, f]; exact div_lt_div_of_pos_right hd (by positivity)

/-- Izpolnljivost: k = 1, koncentraciji 2 in 1 (druga razpolovitev je nadaljevanje prve).
pomozno -/
theorem dva_je : Dva 0 1 2 1 1 0.5 ∧ Dva 1 1 2 1 (log 2) (log 2) ∧ Dva 2 1 2 1 0.5 1 := by
  have l1 : log 2 ∈ Icc (0 : ℝ) 1 := ⟨by linarith [ln2.1], by linarith [ln2.2]⟩
  have a := j1 1 1 two_pos
  have b := j1 1 1 one_pos
  have a2 := j2 (k := 1) 1 zero_le_one two_pos
  have b2 := j2 (k := 1) 1 zero_le_one one_pos
  refine ⟨⟨1.5, 0.75, _, _, j0 zero_le_one (by norm_num), j0 zero_le_one (by norm_num), ⟨by norm_num, by norm_num⟩, ⟨by norm_num, by norm_num⟩, by norm_num, by norm_num⟩,
    ⟨1, 1, _, _, a, b, l1, l1, (pol1 one_pos a l1).2 (by simp), (pol1 one_pos b l1).2 (by simp)⟩,
    ⟨1, 1, _, _, a2, b2, ⟨by norm_num, by norm_num⟩, ⟨by norm_num, by norm_num⟩, by norm_num, by norm_num⟩⟩

example := razpolovni_stalen one_pos one_pos one_pos (by norm_num) dva_je.1 dva_je.2.1 dva_je.2.2

/-! ## Temperatura -/

/-- pomozno -/
theorem exp_obrat {x l u : ℝ} (hl : 0 < l) (h : l < exp x ∧ exp x < u) : 1 / u < exp (-x) ∧ exp (-x) < 1 / l := by
  rw [exp_neg, ← one_div]
  exact ⟨one_div_lt_one_div_of_lt (exp_pos x) h.2, one_div_lt_one_div_of_lt hl h.1⟩

/-- Meji za e na 50000/(8.314*298.15).
pomozno -/
theorem e25 : 574000000 < Real.exp (50000/(8.314*298.15)) ∧ Real.exp (50000/(8.314*298.15)) < 578000000 := by
  have h1 := ln_zg (574000000) 41 827 (by norm_num) (by norm_num) (by rw [show 827 = 200 * 4 + 27 from rfl, pow_add, pow_mul]; norm_num)
  have h2 := ln_sp (578000000) 23 464 (by norm_num) (by rw [show 464 = 200 * 2 + 64 from rfl, pow_add, pow_mul]; norm_num)
  have h3 := (Real.log_lt_iff_lt_exp (by norm_num)).1 (h1.trans_le (show _ ≤ (50000/(8.314*298.15) : ℝ) by norm_num))
  have h4 := (Real.lt_log_iff_exp_lt (by norm_num)).1 (lt_of_le_of_lt (show (50000/(8.314*298.15) : ℝ) ≤ _ by norm_num) h2)
  exact ⟨h3, h4⟩

/-- Meji za e na 50000/(8.314*308.15).
pomozno -/
theorem e35 : 298800000 < Real.exp (50000/(8.314*308.15)) ∧ Real.exp (50000/(8.314*308.15)) < 300000000 := by
  have h1 := ln_zg (298800000) 31 605 (by norm_num) (by norm_num) (by rw [show 605 = 200 * 3 + 5 from rfl, pow_add, pow_mul]; norm_num)
  have h2 := ln_sp (300000000) 27 527 (by norm_num) (by rw [show 527 = 200 * 2 + 127 from rfl, pow_add, pow_mul]; norm_num)
  have h3 := (Real.log_lt_iff_lt_exp (by norm_num)).1 (h1.trans_le (show _ ≤ (50000/(8.314*308.15) : ℝ) by norm_num))
  have h4 := (Real.lt_log_iff_exp_lt (by norm_num)).1 (lt_of_le_of_lt (show (50000/(8.314*308.15) : ℝ) ≤ _ by norm_num) h2)
  exact ⟨h3, h4⟩

/-- Meji za e na 50000/8.314*(1/298-1/308).
pomozno -/
theorem e98 : 1.92 < Real.exp (50000/8.314*(1/298-1/308)) ∧ Real.exp (50000/8.314*(1/298-1/308)) < 1.93 := by
  have h1 := ln_zg (1.92) 26 17 (by norm_num) (by norm_num) (by norm_num)
  have h2 := ln_sp (1.93) 32 21 (by norm_num) (by norm_num)
  have h3 := (Real.log_lt_iff_lt_exp (by norm_num)).1 (h1.trans_le (show _ ≤ (50000/8.314*(1/298-1/308) : ℝ) by norm_num))
  have h4 := (Real.lt_log_iff_exp_lt (by norm_num)).1 (lt_of_le_of_lt (show (50000/8.314*(1/298-1/308) : ℝ) ≤ _ by norm_num) h2)
  exact ⟨h3, h4⟩

/-- Delež e^(−Ea/RT) pri Ea = 50 kJ/mol in R = 8,314: pri 298,15 K približno 1,7·10⁻⁹, pri 308,15 K približno 3,3·10⁻⁹; razmerje je med 1,9 in 1,95, torej približno dvakrat več.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#delez-trkov
besedilo: »Pri $E_a = 50\,\mathrm{kJ/mol}$ je ta delež pri $25\,^\circ\mathrm{C}$ okoli $1{,}7 \cdot 10^{-9}$, pri $35\,^\circ\mathrm{C}$ pa $3{,}3 \cdot 10^{-9}$: dvakrat več« -/
theorem delez_trkov : |exp (-(50000 / (8.314 * 298.15))) - 1.7 * 10 ^ (-9 : ℤ)| < 0.05 * 10 ^ (-9 : ℤ) ∧
    |exp (-(50000 / (8.314 * 308.15))) - 3.3 * 10 ^ (-9 : ℤ)| < 0.05 * 10 ^ (-9 : ℤ) ∧
    1.9 < exp (-(50000 / (8.314 * 308.15))) / exp (-(50000 / (8.314 * 298.15))) ∧
    exp (-(50000 / (8.314 * 308.15))) / exp (-(50000 / (8.314 * 298.15))) < 1.95 := by
  have a := exp_obrat (by norm_num) e25
  have b := exp_obrat (by norm_num) e35
  have p := exp_pos (-(50000 / (8.314 * 298.15)))
  norm_num at a b p ⊢
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> linarith
  · rw [lt_div_iff₀ p]; linarith
  · rw [div_lt_iff₀ p]; linarith

/-- pomozno -/
theorem arr_poz {A Ea R T : ℝ} (hA : 0 < A) : 0 < arr A Ea R T := by unfold arr; positivity

/-- Logaritem Arrheniusove enačbe (A > 0): ln k je linearna funkcija 1/T, sprememba ln k na enoto 1/T je −Ea/R.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#arrhenius-premica
besedilo: »premico $\ln k = \ln A - \dfrac{E_a}{R}\cdot\dfrac{1}{T}$ z naklonom $-E_a/R$.« -/
theorem arrhenius_premica {A Ea R : ℝ} (hA : 0 < A) (hR : R ≠ 0) : (∀ T, T ≠ 0 → log (arr A Ea R T) = log A - Ea / R * (1 / T)) ∧
    ∀ T S, T ≠ 0 → S ≠ 0 → T ≠ S → (log (arr A Ea R T) - log (arr A Ea R S)) / (1 / T - 1 / S) = -(Ea / R) := by
  have e : ∀ T, T ≠ 0 → log (arr A Ea R T) = log A - Ea / R * (1 / T) := fun T hT => by
    rw [arr, log_mul hA.ne' (exp_pos _).ne', log_exp]; field_simp; ring
  refine ⟨e, fun T S hT hS h => ?_⟩
  have : 1 / T - 1 / S ≠ 0 := by rw [sub_ne_zero, one_div, one_div]; exact fun h' => h (inv_injective h')
  rw [e T hT, e S hS, div_eq_iff this]; ring

example := (arrhenius_premica (A := 2) (Ea := 3) (R := 4) (by norm_num) (by norm_num)).2 5 6 (by norm_num) (by norm_num) (by norm_num)

/-- Dvotočkovna oblika iz Arrheniusove enačbe pri temperaturah T₁, T₂ (A > 0).
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#dvotockovna
besedilo: »$$\ln\frac{k_2}{k_1} = \frac{E_a}{R}\left(\frac{1}{T_1} - \frac{1}{T_2}\right).$$« -/
theorem dvotockovna {A Ea R T₁ T₂ : ℝ} (hA : 0 < A) (hR : R ≠ 0) (h1 : T₁ ≠ 0) (h2 : T₂ ≠ 0) :
    log (arr A Ea R T₂ / arr A Ea R T₁) = Ea / R * (1 / T₁ - 1 / T₂) := by
  rw [log_div (arr_poz hA).ne' (arr_poz hA).ne', (arrhenius_premica hA hR).1 _ h1, (arrhenius_premica hA hR).1 _ h2]; ring

example := dvotockovna (A := 2) (Ea := 3) (R := 4) (T₁ := 5) (T₂ := 6) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: iz Arrheniusove enačbe sledi dvotočkovna oblika.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#povzetek-arrhenius
besedilo: »Arrhenius: $k = Ae^{-E_a/(RT)}$; $\ln(k_2/k_1) = \frac{E_a}{R}(1/T_1 - 1/T_2)$« -/
theorem povzetek_arrhenius {A Ea R T₁ T₂ k₁ k₂ : ℝ} (hA : 0 < A) (hR : R ≠ 0) (h1 : T₁ ≠ 0) (h2 : T₂ ≠ 0) (e1 : k₁ = A * exp (-Ea / (R * T₁)))
    (e2 : k₂ = A * exp (-Ea / (R * T₂))) : log (k₂ / k₁) = Ea / R * (1 / T₁ - 1 / T₂) := by
  rw [e1, e2, neg_div, neg_div]; exact dvotockovna hA hR h1 h2

example := povzetek_arrhenius (A := 2) (Ea := 3) (R := 4) (T₁ := 5) (T₂ := 6) (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl rfl

/-! ## Kataliza -/

/-- Konstanti elementarnega koraka v obe smeri: energija prehodnega stanja je P, izhodnih snovi I, produktov D. -/
noncomputable def naprej (A P I R T : ℝ) : ℝ := arr A (P - I) R T

/-- Znižanje prehodnega stanja za δ pomnoži konstanto s faktorjem e^(δ/(RT)).
pomozno -/
theorem znizanje (A P I R T δ : ℝ) : naprej A (P - δ) I R T = naprej A P I R T * exp (δ / (R * T)) := by
  rw [naprej, naprej, arr, arr, mul_assoc, ← exp_add]; congr 2; ring

/-- Skupno prehodno stanje obeh smeri se zniža s P na P − δ, δ > 0 (predeksponentna faktorja ostaneta enaka): obe konstanti se povečata za isti faktor f > 1, K = k→/k← se ne spremeni.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#katalizator-k
besedilo: »Ker je za elementarni korak $K = k_{\to}/k_{\leftarrow}$ in obe smeri potekata skozi isto nižje prehodno stanje, se obe konstanti povečata za enak faktor.« -/
theorem katalizator_K {A B P I D R T δ K : ℝ} (hB : 0 < B) (hR : 0 < R) (hT : 0 < T) (hδ : 0 < δ) (hK : K = naprej A P I R T / naprej B P D R T) :
    ∃ f : ℝ, 1 < f ∧ naprej A (P - δ) I R T = f * naprej A P I R T ∧ naprej B (P - δ) D R T = f * naprej B P D R T ∧
      naprej A (P - δ) I R T / naprej B (P - δ) D R T = K := by
  have p : naprej B P D R T ≠ 0 := (arr_poz hB).ne'
  have q : exp (δ / (R * T)) ≠ 0 := (exp_pos _).ne'
  refine ⟨exp (δ / (R * T)), one_lt_exp_iff.2 (by positivity), by rw [znizanje]; ring, by rw [znizanje]; ring, ?_⟩
  rw [znizanje, znizanje, hK, mul_div_mul_right _ _ q]

example := katalizator_K (A := 2) (B := 3) (P := 9) (I := 4) (D := 1) (R := 8) (T := 300) (δ := 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl

/-- V ravnotežju je k→·x = k←·y, zato je y/x = k→/k← = K. Nova pot z istim prehodnim stanjem v obe smeri zniža Ea v obe smeri za isti δ (predeksponentna faktorja ostaneta enaka),
obe konstanti se povečata za faktor e^(δ/(RT)) > 1, ravnotežno razmerje ostane enako.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#naloga2-katalizator
besedilo: »v ravnotežju je $k_{\to}[\ldots] = k_{\leftarrow}[\ldots]$, $K = k_{\to}/k_{\leftarrow}$; nova pot ima isto prehodno stanje za obe smeri, zato se $E_a$ v obe smeri zniža za enak $\Delta E_a$ in (pri nespremenjenih predeksponentnih faktorjih) se obe konstanti povečata za isti faktor $e^{\Delta E_a/(RT)}$, razmerje ostane enako« -/
theorem naloga2_katalizator {A B P I D R T δ x y x' y' : ℝ} (hB : 0 < B) (hR : 0 < R) (hT : 0 < T) (hδ : 0 < δ) (hx : 0 < x) (hx' : 0 < x')
    (r : naprej A P I R T * x = naprej B P D R T * y) (r' : naprej A (P - δ) I R T * x' = naprej B (P - δ) D R T * y') :
    y / x = naprej A P I R T / naprej B P D R T ∧ (P - δ - I = (P - I) - δ ∧ P - δ - D = (P - D) - δ) ∧
    naprej A (P - δ) I R T = exp (δ / (R * T)) * naprej A P I R T ∧ naprej B (P - δ) D R T = exp (δ / (R * T)) * naprej B P D R T ∧ 1 < exp (δ / (R * T)) ∧ y' / x' = y / x := by
  have p : 0 < naprej B P D R T := arr_poz hB
  have p' : 0 < naprej B (P - δ) D R T := arr_poz hB
  have e : y / x = naprej A P I R T / naprej B P D R T := by rw [div_eq_div_iff hx.ne' p.ne']; linarith
  have e' : y' / x' = naprej A (P - δ) I R T / naprej B (P - δ) D R T := by rw [div_eq_div_iff hx'.ne' p'.ne']; linarith
  refine ⟨e, ⟨by ring, by ring⟩, by rw [znizanje]; ring, by rw [znizanje]; ring, one_lt_exp_iff.2 (by positivity), ?_⟩
  rw [e, e', znizanje, znizanje, mul_div_mul_right _ _ (exp_pos _).ne']

example := naloga2_katalizator (A := 1) (B := 1) (P := 9) (I := 4) (D := 4) (R := 8) (T := 300) (δ := 2) (x := 1) (y := 1) (x' := 3) (y' := 3) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl rfl

/-! ## Primer 1: 2 N₂O₅ → 4 NO₂ + O₂ -/

/-- Povprečna hitrost med t₁ in t₂ je iz vseh treh snovi ista (sprememba obsega reakcije na čas).
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#p1-obrazec
besedilo: »$v = -\dfrac{1}{2}\dfrac{\Delta[\mathrm{N_2O_5}]}{\Delta t} = \dfrac{1}{4}\dfrac{\Delta[\mathrm{NO_2}]}{\Delta t} = \dfrac{\Delta[\mathrm{O_2}]}{\Delta t}$« -/
theorem p1_obrazec {N Q O ξ : ℝ → ℝ} (h : Potek 2 4 N Q ξ) (h' : Potek 2 1 N O ξ) (t₁ t₂ : ℝ) :
    (ξ t₂ - ξ t₁) / (t₂ - t₁) = -(1 / 2) * ((N t₂ - N t₁) / (t₂ - t₁)) ∧
    -(1 / 2) * ((N t₂ - N t₁) / (t₂ - t₁)) = 1 / 4 * ((Q t₂ - Q t₁) / (t₂ - t₁)) ∧ 1 / 4 * ((Q t₂ - Q t₁) / (t₂ - t₁)) = (O t₂ - O t₁) / (t₂ - t₁) := by
  rw [h.poraba t₁, h.poraba t₂, h.nastanek t₁, h.nastanek t₂, h'.nastanek t₁, h'.nastanek t₂]
  refine ⟨by ring, by ring, by ring⟩

example := p1_obrazec (potek_je 2 4 5 0 3) (potek_je 2 1 5 0 3) 1 2

/-- Podatki primera: koncentracija N₂O₅ pade v 100 s z 0,0200 na 0,0169; NO₂ in O₂ nastajata po enačbi reakcije. -/
structure P1 (N Q O ξ : ℝ → ℝ) : Prop where
  no2 : Potek 2 4 N Q ξ
  o2 : Potek 2 1 N O ξ
  zac : N 0 = 0.0200
  kon : N 100 = 0.0169

/-- Priča: enakomeren potek.
pomozno -/
theorem p1_je : P1 (fun t => 0.0200 - 2 * (1.55e-5 * t)) (fun t => 0 + 4 * (1.55e-5 * t)) (fun t => 0 + 1 * (1.55e-5 * t)) (fun t => 1.55e-5 * t) :=
  ⟨potek_je _ _ _ _ _, potek_je _ _ _ _ _, by norm_num, by norm_num⟩

/-- trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#p1-sprememba
besedilo: »$\Delta[\mathrm{N_2O_5}] = 0{,}0169 - 0{,}0200 = -0{,}0031\,\mathrm{mol/L}$.« -/
theorem p1_sprememba {N Q O ξ : ℝ → ℝ} (h : P1 N Q O ξ) : N 100 - N 0 = 0.0169 - 0.0200 ∧ N 100 - N 0 = -0.0031 := by
  rw [h.zac, h.kon]; norm_num
example := p1_sprememba p1_je

/-- pomozno -/
theorem p1_vse {N Q O ξ : ℝ → ℝ} (h : P1 N Q O ξ) : (ξ 100 - ξ 0) / 100 = 1.55 * 10 ^ (-5 : ℤ) ∧ (Q 100 - Q 0) / 100 = 4 * ((ξ 100 - ξ 0) / 100) ∧
    (O 100 - O 0) / 100 = (ξ 100 - ξ 0) / 100 := by
  have a := h.no2.poraba 100
  have b := h.no2.poraba 0
  have c := h.no2.nastanek 100
  have d := h.no2.nastanek 0
  have e := h.o2.nastanek 100
  have f := h.o2.nastanek 0
  rw [h.zac] at a b
  rw [h.kon] at a
  norm_num
  refine ⟨by linarith, by linarith, by linarith⟩

/-- Hitrost reakcije je ista ne glede na izbrano snov; iz N₂O₅ je −½·ΔN/100 = 0,0031/(2·100) = 1,55·10⁻⁵.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#p1-hitrost
besedilo: »Hitrost reakcije delimo s koeficientom $2$, da je neodvisna od izbrane snovi: $v = 0{,}0031/(2 \cdot 100)\,\mathrm{mol\,L^{-1}\,s^{-1}} = 1{,}55 \cdot 10^{-5}\,\mathrm{mol\,L^{-1}\,s^{-1}}$.« -/
theorem p1_hitrost {N Q O ξ : ℝ → ℝ} (h : P1 N Q O ξ) : (ξ 100 - ξ 0) / 100 = -(1 / 2) * ((N 100 - N 0) / 100) ∧ -(1 / 2) * ((N 100 - N 0) / 100) = 0.0031 / (2 * 100) ∧
    (0.0031 / (2 * 100) : ℝ) = 1.55 * 10 ^ (-5 : ℤ) ∧ 1 / 4 * ((Q 100 - Q 0) / 100) = (ξ 100 - ξ 0) / 100 ∧ (O 100 - O 0) / 100 = (ξ 100 - ξ 0) / 100 := by
  have a := p1_vse h
  rw [h.zac, h.kon]
  refine ⟨by rw [a.1]; norm_num, by norm_num, by norm_num, by rw [a.2.1]; ring, a.2.2⟩
example := p1_hitrost p1_je

/-- trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#p1-no2
besedilo: »$\mathrm{NO_2}$ ima koeficient $4$: nastaja s $4v = 6{,}2 \cdot 10^{-5}\,\mathrm{mol\,L^{-1}\,s^{-1}}$.« -/
theorem p1_no2 {N Q O ξ : ℝ → ℝ} (h : P1 N Q O ξ) : (Q 100 - Q 0) / 100 = 4 * ((ξ 100 - ξ 0) / 100) ∧ 4 * ((ξ 100 - ξ 0) / 100) = 6.2 * 10 ^ (-5 : ℤ) := by
  have a := p1_vse h
  exact ⟨a.2.1, by rw [a.1]; norm_num⟩
example := p1_no2 p1_je

/-- trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#p1-o2
besedilo: »$\mathrm{O_2}$ ima koeficient $1$: nastaja z $v = 1{,}55 \cdot 10^{-5}\,\mathrm{mol\,L^{-1}\,s^{-1}}$.« -/
theorem p1_o2 {N Q O ξ : ℝ → ℝ} (h : P1 N Q O ξ) : (O 100 - O 0) / 100 = (ξ 100 - ξ 0) / 100 ∧ (O 100 - O 0) / 100 = 1.55 * 10 ^ (-5 : ℤ) := by
  have a := p1_vse h
  exact ⟨a.2.2, by rw [a.2.2, a.1]⟩
example := p1_o2 p1_je

/-- trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#p1-odgovor
besedilo: »povprečna hitrost reakcije je $1{,}55 \cdot 10^{-5}\,\mathrm{mol\,L^{-1}\,s^{-1}}$; $\mathrm{NO_2}$ nastaja štirikrat hitreje, $\mathrm{O_2}$ pa enako hitro.« -/
theorem p1_odgovor {N Q O ξ : ℝ → ℝ} (h : P1 N Q O ξ) : (ξ 100 - ξ 0) / 100 = 1.55 * 10 ^ (-5 : ℤ) ∧ (Q 100 - Q 0) / 100 = 4 * ((ξ 100 - ξ 0) / 100) ∧
    (O 100 - O 0) / 100 = (ξ 100 - ξ 0) / 100 := p1_vse h
example := p1_odgovor p1_je

/-! ## Primer 2: metoda začetnih hitrosti -/

/-- Meritvi, v katerih se le [A] podvoji: razmerje hitrosti je 2^m; če se le [B] podvoji, je 2^n.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#p2-obrazec
besedilo: »iz razmerja dveh meritev, kjer se spremeni le ena koncentracija: $\dfrac{v_2}{v_1} = 2^m$« -/
theorem p2_obrazec {k m n A B : ℝ} (hk : 0 < k) (hA : 0 < A) (hB : 0 < B) : zak k m n (2 * A) B / zak k m n A B = 2 ^ m ∧ zak k m n A (2 * B) / zak k m n A B = 2 ^ n := by
  have p : zak k m n A B ≠ 0 := by unfold zak; positivity
  exact ⟨by rw [div_eq_iff p]; exact (dvakrat hk hA hB _).2 rfl, by rw [div_eq_iff p]; exact (dvakratB hk hA hB _).2 rfl⟩
example := p2_obrazec (k := 1) (m := 2) (n := 1) (A := 3) (B := 5) (by norm_num) (by norm_num) (by norm_num)

/-- Tabela primera: tri meritve začetne hitrosti pri zakonu v₀ = k[A]₀^m[B]₀^n, k > 0. -/
structure P2 (k m n : ℝ) : Prop where
  poz : 0 < k
  prva : zak k m n 0.10 0.10 = 2.0 * 10 ^ (-4 : ℤ)
  druga : zak k m n 0.20 0.10 = 8.0 * 10 ^ (-4 : ℤ)
  tretja : zak k m n 0.10 0.20 = 4.0 * 10 ^ (-4 : ℤ)

/-- pomozno -/
theorem p2_reda {k m n : ℝ} (h : P2 k m n) : (2 : ℝ) ^ m = 4 ∧ m = 2 ∧ (2 : ℝ) ^ n = 2 ∧ n = 1 := by
  have a := (dvakrat (m := m) (n := n) h.poz (show (0 : ℝ) < 0.10 by norm_num) (show (0 : ℝ) < 0.10 by norm_num) 4).1
    (by rw [show (2 * 0.10 : ℝ) = 0.20 by norm_num, h.prva, h.druga]; norm_num)
  have b := (dvakratB (m := m) (n := n) h.poz (show (0 : ℝ) < 0.10 by norm_num) (show (0 : ℝ) < 0.10 by norm_num) 2).1
    (by rw [show (2 * 0.10 : ℝ) = 0.20 by norm_num, h.prva, h.tretja]; norm_num)
  have c := dva_na (m := m) 2
  have d := dva_na (m := n) 1
  norm_num at c d
  exact ⟨a, c.1 a, b, d.1 b⟩

/-- Tabelo pojasni natanko en zakon hitrosti.
pomozno -/
theorem p2_iff (k m n : ℝ) : P2 k m n ↔ k = 0.20 ∧ m = 2 ∧ n = 1 := by
  constructor
  · intro h
    obtain ⟨-, rfl, -, rfl⟩ := p2_reda h
    have := h.prva
    simp only [zak, rpow_two, rpow_one] at this
    norm_num at this
    exact ⟨by norm_num; linarith, rfl, rfl⟩
  · rintro ⟨rfl, rfl, rfl⟩
    refine ⟨by norm_num, ?_, ?_, ?_⟩ <;> simp only [zak, rpow_two, rpow_one] <;> norm_num

/-- pomozno -/
theorem p2_je : P2 0.20 2 1 := (p2_iff _ _ _).2 ⟨rfl, rfl, rfl⟩

/-- trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#p2-m
besedilo: »hitrost se početveri: $2^m = 4$, $m = 2$.« -/
theorem p2_m {k m n : ℝ} (h : P2 k m n) : zak k m n 0.20 0.10 = 4 * zak k m n 0.10 0.10 ∧ (2 : ℝ) ^ m = 4 ∧ m = 2 :=
  ⟨by rw [h.prva, h.druga]; norm_num, (p2_reda h).1, (p2_reda h).2.1⟩
example := p2_m p2_je

/-- trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#p2-n
besedilo: »hitrost se podvoji: $n = 1$. Skupni red je $3$.« -/
theorem p2_n {k m n : ℝ} (h : P2 k m n) : zak k m n 0.10 0.20 = 2 * zak k m n 0.10 0.10 ∧ n = 1 ∧ m + n = 3 :=
  ⟨by rw [h.prva, h.tretja]; norm_num, (p2_reda h).2.2.2, by rw [(p2_reda h).2.2.2, (p2_reda h).2.1]; norm_num⟩
example := p2_n p2_je

/-- trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#p2-k
besedilo: »Iz meritve 1: $k = \dfrac{2{,}0 \cdot 10^{-4}}{0{,}10^2 \cdot 0{,}10}\,\mathrm{L^2\,mol^{-2}\,s^{-1}} = 0{,}20\,\mathrm{L^2\,mol^{-2}\,s^{-1}}$« -/
theorem p2_k {k m n : ℝ} (h : P2 k m n) : k = 2.0 * 10 ^ (-4 : ℤ) / (0.10 ^ 2 * 0.10) ∧ k = 0.20 := by
  have := ((p2_iff _ _ _).1 h).1
  exact ⟨by rw [this]; norm_num, this⟩
example := p2_k p2_je

/-- trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#p2-nova
besedilo: »Nova hitrost: $v_0 = 0{,}20 \cdot 0{,}15^2 \cdot 0{,}25\,\mathrm{mol\,L^{-1}\,s^{-1}} \approx 1{,}1 \cdot 10^{-3}\,\mathrm{mol\,L^{-1}\,s^{-1}}$.« -/
theorem p2_nova {k m n : ℝ} (h : P2 k m n) : zak k m n 0.15 0.25 = 0.20 * 0.15 ^ 2 * 0.25 ∧ |zak k m n 0.15 0.25 - 1.1 * 10 ^ (-3 : ℤ)| < 0.05 * 10 ^ (-3 : ℤ) := by
  obtain ⟨rfl, rfl, rfl⟩ := (p2_iff _ _ _).1 h
  have e : zak 0.20 2 1 0.15 0.25 = 0.20 * 0.15 ^ 2 * 0.25 := by simp only [zak, rpow_two, rpow_one]
  refine ⟨e, ?_⟩
  rw [e, abs_lt]; constructor <;> norm_num
example := p2_nova p2_je

/-- Meritve so skladne natanko z zakonom v = 0,20·[A]²[B]; pri novih koncentracijah je hitrost ≈ 1,1·10⁻³.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#p2-odgovor
besedilo: »Odgovor: $v = k[\mathrm{A}]^2[\mathrm{B}]$ s $k = 0{,}20\,\mathrm{L^2\,mol^{-2}\,s^{-1}}$; pri novih koncentracijah je začetna hitrost okoli $1{,}1 \cdot 10^{-3}\,\mathrm{mol\,L^{-1}\,s^{-1}}$.« -/
theorem p2_odgovor (k m n : ℝ) : (P2 k m n ↔ k = 0.20 ∧ m = 2 ∧ n = 1) ∧ (P2 k m n → (∀ A B, zak k m n A B = k * A ^ 2 * B) ∧
    |zak k m n 0.15 0.25 - 1.1 * 10 ^ (-3 : ℤ)| < 0.05 * 10 ^ (-3 : ℤ)) := by
  refine ⟨p2_iff k m n, fun h => ⟨fun A B => ?_, (p2_nova h).2⟩⟩
  obtain ⟨rfl, rfl, rfl⟩ := (p2_iff _ _ _).1 h
  simp only [zak, rpow_two, rpow_one]
example := (p2_odgovor 0.20 2 1).2 p2_je

/-! ## Primer 3: pospešeno staranje lepila -/

/-- Čas, v katerem pri 1. redu ostane delež q začetne koncentracije.
pomozno -/
theorem delez {k c₀ T q : ℝ} {c : ℝ → ℝ} (hk : 0 < k) (hq : 0 < q) (h : Kin 1 k c₀ T c) {τ : ℝ} (hτ : τ ∈ Icc 0 T) : c τ = q * c₀ ↔ τ = -log q / k := by
  have hc := c0_poz h (hτ.1.trans hτ.2)
  rw [← log_injOn_pos.eq_iff (h.poz τ hτ) (show 0 < q * c₀ by positivity), r1l h hτ, log_mul hq.ne' hc.ne', eq_div_iff hk.ne']
  constructor <;> intro e <;> linarith

/-- Trije obrazci za kinetiko 1. reda in Arrheniusovo enačbo: k iz razpolovnega časa, dvotočkovna oblika in čas, ko ostane 90 %.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#p3-obrazec
besedilo: »$k = \dfrac{\ln 2}{t_{1/2}}$; $\ln\dfrac{k_2}{k_1} = \dfrac{E_a}{R}\left(\dfrac{1}{T_1} - \dfrac{1}{T_2}\right)$; $t_{10} = \dfrac{-\ln 0{,}90}{k_0}$« -/
theorem p3_obrazec {k c₀ T τ σ A Ea R T₁ T₂ : ℝ} {c : ℝ → ℝ} (hk : 0 < k) (h : Kin 1 k c₀ T c) (hτ : τ ∈ Icc 0 T) (hσ : σ ∈ Icc 0 T) (e : c τ = c₀ / 2)
    (f : c σ = 0.90 * c₀) (hA : 0 < A) (hR : R ≠ 0) (h1 : T₁ ≠ 0) (h2 : T₂ ≠ 0) :
    k = log 2 / τ ∧ log (arr A Ea R T₂ / arr A Ea R T₁) = Ea / R * (1 / T₁ - 1 / T₂) ∧ σ = -log 0.90 / k := by
  have a := (pol1 hk h hτ).1 e
  have l : 0 < log 2 := log_pos (by norm_num)
  exact ⟨by rw [a]; field_simp, dvotockovna hA hR h1 h2, (delez hk (by norm_num) h hσ).1 f⟩

/-- Priča: k = ln 2, τ = 1.
pomozno -/
theorem p3_pric : 1 * exp (-(log 2 * 1)) = 1 / 2 ∧ -log 0.90 / log 2 ∈ Icc (0 : ℝ) 1 := by
  refine ⟨by rw [mul_one, one_mul, exp_neg, exp_log two_pos]; norm_num, ?_⟩
  have a := ln109
  have b := ln2
  rw [ln09, neg_neg]
  exact ⟨div_nonneg (by linarith) (by linarith), (div_le_one (by linarith)).2 (by linarith)⟩

example := p3_obrazec (A := 1) (Ea := 1) (R := 1) (T₁ := 1) (T₂ := 2) (log_pos (by norm_num)) (j1 (log 2) 1 one_pos) ⟨zero_le_one, le_rfl⟩ p3_pric.2 p3_pric.1
  ((delez (log_pos (by norm_num)) (by norm_num) (j1 (log 2) 1 one_pos) p3_pric.2).2 rfl) one_pos one_ne_zero one_ne_zero two_ne_zero

/-- Podatki: Arrheniusova enačba z R = 8,314; razpolovni čas 1. reda ln 2/k je pri 343,15 K 2000 h, pri 363,15 K 400 h. -/
structure Lepilo (A Ea : ℝ) : Prop where
  poz : 0 < A
  pri70 : log 2 / arr A Ea 8.314 343.15 = 2000
  pri90 : log 2 / arr A Ea 8.314 363.15 = 400

/-- pomozno -/
theorem lep_k {A Ea : ℝ} (h : Lepilo A Ea) : arr A Ea 8.314 343.15 = log 2 / 2000 ∧ arr A Ea 8.314 363.15 = log 2 / 400 := by
  have a := h.pri70
  have b := h.pri90
  have p : 0 < arr A Ea 8.314 343.15 := arr_poz h.poz
  have q : 0 < arr A Ea 8.314 363.15 := arr_poz h.poz
  rw [div_eq_iff p.ne'] at a
  rw [div_eq_iff q.ne'] at b
  exact ⟨by linarith, by linarith⟩

/-- Ea/R iz podatkov.
pomozno -/
theorem lep_E {A Ea : ℝ} (h : Lepilo A Ea) : Ea / 8.314 = log 5 / (1 / 343.15 - 1 / 363.15) := by
  have d := dvotockovna (Ea := Ea) (R := 8.314) (T₁ := 343.15) (T₂ := 363.15) h.poz (by norm_num) (by norm_num) (by norm_num)
  have l : 0 < log 2 := log_pos (by norm_num)
  rw [(lep_k h).1, (lep_k h).2, show log 2 / 400 / (log 2 / 2000) = 5 by field_simp; norm_num] at d
  rw [d, mul_div_cancel_right₀ _ (by norm_num)]

/-- Konstanta pri T iz k₁.
pomozno -/
theorem lep_T {A Ea T : ℝ} (hT : T ≠ 0) (h : Lepilo A Ea) : arr A Ea 8.314 T = log 2 / 2000 * exp (-(Ea / 8.314 * (1 / T - 1 / 343.15))) := by
  rw [← (lep_k h).1, arr, arr, mul_assoc, ← exp_add]; congr 2; field_simp; ring

/-- pomozno -/
theorem lep_A {A Ea : ℝ} (h : Lepilo A Ea) : A = log 2 / 2000 * exp (Ea / (8.314 * 343.15)) := by
  rw [← (lep_k h).1, arr, mul_assoc, ← exp_add, neg_add_cancel, exp_zero, mul_one]

/-- Podatki so izpolnljivi.
pomozno -/
theorem lep_je : ∃ A Ea, Lepilo A Ea := by
  have l : 0 < log 2 := log_pos (by norm_num)
  refine ⟨log 2 / 2000 * exp (log 5 * (363.15 / 20)), 8.314 * (log 5 * (343.15 * 363.15 / 20)), by positivity, ?_, ?_⟩
  · rw [arr, mul_assoc, ← exp_add, show log 5 * (363.15 / 20) + -(8.314 * (log 5 * (343.15 * 363.15 / 20)) / (8.314 * 343.15)) = 0 by field_simp; ring, exp_zero]; field_simp
  · rw [arr, mul_assoc, ← exp_add, show log 5 * (363.15 / 20) + -(8.314 * (log 5 * (343.15 * 363.15 / 20)) / (8.314 * 363.15)) = log 5 by field_simp; norm_num,
      exp_log (by norm_num)]; field_simp; norm_num

/-- k₁ = ln 2/2000 ≈ 3,47·10⁻⁴, k₂ = ln 2/400 ≈ 1,73·10⁻³, razmerje je natanko 5.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#p3-konstanti
besedilo: »Konstanti hitrosti: $k_1 = 0{,}6931/2000\,\mathrm{h^{-1}} \approx 3{,}47 \cdot 10^{-4}\,\mathrm{h^{-1}}$, $k_2 = 0{,}6931/400\,\mathrm{h^{-1}} \approx 1{,}73 \cdot 10^{-3}\,\mathrm{h^{-1}}$; razmerje $k_2/k_1 = 5$« -/
theorem p3_konstanti {A Ea : ℝ} (h : Lepilo A Ea) : |arr A Ea 8.314 343.15 - 3.47 * 10 ^ (-4 : ℤ)| < 0.005 * 10 ^ (-4 : ℤ) ∧
    |arr A Ea 8.314 363.15 - 1.73 * 10 ^ (-3 : ℤ)| < 0.005 * 10 ^ (-3 : ℤ) ∧ arr A Ea 8.314 363.15 / arr A Ea 8.314 343.15 = 5 ∧ |log 2 - 0.6931| < 0.00005 := by
  have l := ln2
  have p : log 2 ≠ 0 := by linarith
  rw [(lep_k h).1, (lep_k h).2]
  refine ⟨?_, ?_, by field_simp; norm_num, ?_⟩ <;> rw [abs_lt] <;> norm_num <;> constructor <;> linarith
example := p3_konstanti lep_je.choose_spec.choose_spec

/-- trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#p3-razlika
besedilo: »$1/343{,}15 - 1/363{,}15 \approx 1{,}605 \cdot 10^{-4}\,\mathrm{K^{-1}}$.« -/
theorem p3_razlika : |(1 / 343.15 - 1 / 363.15 : ℝ) - 1.605 * 10 ^ (-4 : ℤ)| < 0.0005 * 10 ^ (-4 : ℤ) := by rw [abs_lt]; constructor <;> norm_num

/-- Aktivacijska energija iz podatkov, z natančno in z zaokroženo razliko recipročnih temperatur.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#p3-ea
besedilo: »Aktivacijska energija: $E_a = \dfrac{8{,}314 \cdot \ln 5}{1{,}605 \cdot 10^{-4}}\,\mathrm{J/mol} \approx 8{,}34 \cdot 10^4\,\mathrm{J/mol} = 83{,}4\,\mathrm{kJ/mol}$.« -/
theorem p3_Ea {A Ea : ℝ} (h : Lepilo A Ea) : Ea = 8.314 * log 5 / (1 / 343.15 - 1 / 363.15) ∧ |Ea - 8.34 * 10 ^ 4| < 0.005 * 10 ^ 4 ∧
    |8.314 * log 5 / (1.605 * 10 ^ (-4 : ℤ)) - 8.34 * 10 ^ 4| < 0.005 * 10 ^ 4 ∧ (8.34 * 10 ^ 4 : ℝ) = 83.4 * 1000 := by
  have e : Ea = 8.314 * log 5 / (1 / 343.15 - 1 / 363.15) := by have := lep_E h; rw [div_eq_iff (by norm_num)] at this; rw [this]; ring
  have l := ln5
  refine ⟨e, ?_, ?_, by norm_num⟩
  · rw [e, abs_lt]; norm_num; constructor <;> linarith
  · rw [abs_lt]; norm_num; constructor <;> linarith
example := p3_Ea lep_je.choose_spec.choose_spec

/-- Meji za e na 29.22.
pomozno -/
theorem e2922 : 4890000000000 < Real.exp (29.22) ∧ Real.exp (29.22) < 4910000000000 := by
  have h1 := ln_zg (4890000000000) 32 935 (by norm_num) (by norm_num) (by rw [show 935 = 200 * 4 + 135 from rfl, pow_add, pow_mul]; norm_num)
  have h2 := ln_sp (4910000000000) 9 263 (by norm_num) (by rw [show 263 = 200 * 1 + 63 from rfl, pow_add, pow_mul]; norm_num)
  have h3 := (Real.log_lt_iff_lt_exp (by norm_num)).1 (h1.trans_le (show _ ≤ (29.22 : ℝ) by norm_num))
  have h4 := (Real.lt_log_iff_exp_lt (by norm_num)).1 (lt_of_le_of_lt (show (29.22 : ℝ) ≤ _ by norm_num) h2)
  exact ⟨h3, h4⟩

/-- Meji za e na 29.227.
pomozno -/
theorem e2923 : 4900000000000 < Real.exp (29.227) ∧ Real.exp (29.227) < 4940000000000 := by
  have h1 := ln_zg (4900000000000) 9 263 (by norm_num) (by norm_num) (by rw [show 263 = 200 * 1 + 63 from rfl, pow_add, pow_mul]; norm_num)
  have h2 := ln_sp (4940000000000) 22 643 (by norm_num) (by rw [show 643 = 200 * 3 + 43 from rfl, pow_add, pow_mul]; norm_num)
  have h3 := (Real.log_lt_iff_lt_exp (by norm_num)).1 (h1.trans_le (show _ ≤ (29.227 : ℝ) by norm_num))
  have h4 := (Real.lt_log_iff_exp_lt (by norm_num)).1 (lt_of_le_of_lt (show (29.227 : ℝ) ≤ _ by norm_num) h2)
  exact ⟨h3, h4⟩

/-- pomozno -/
theorem lep_x {A Ea : ℝ} (h : Lepilo A Ea) : 29.22 < Ea / (8.314 * 343.15) ∧ Ea / (8.314 * 343.15) < 29.225 := by
  have l := ln5
  rw [← div_div, lep_E h]; norm_num; constructor <;> linarith

/-- A = k₁e^(Ea/(RT₁)); eksponent je približno 29,22, A približno 1,7·10⁹ (z natančnimi in z zaokroženimi vrednostmi).
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#p3-a
besedilo: »$A = k_1\,e^{E_a/(RT_1)} \approx 3{,}47 \cdot 10^{-4} \cdot e^{29{,}22}\,\mathrm{h^{-1}} \approx 1{,}7 \cdot 10^9\,\mathrm{h^{-1}}$.« -/
theorem p3_A {A Ea : ℝ} (h : Lepilo A Ea) : A = arr A Ea 8.314 343.15 * exp (Ea / (8.314 * 343.15)) ∧ |Ea / (8.314 * 343.15) - 29.22| < 0.005 ∧
    |A - 1.7 * 10 ^ 9| < 0.05 * 10 ^ 9 ∧ |3.47 * 10 ^ (-4 : ℤ) * exp 29.22 - 1.7 * 10 ^ 9| < 0.05 * 10 ^ 9 := by
  have x := lep_x h
  have a := e2922
  have b := e2923
  have l := ln2
  have u := exp_lt_exp.2 x.1
  have v := exp_lt_exp.2 (x.2.trans (show (29.225 : ℝ) < 29.227 by norm_num))
  refine ⟨by rw [(lep_k h).1]; exact lep_A h, by rw [abs_lt]; constructor <;> linarith, ?_, ?_⟩
  · rw [lep_A h, abs_lt]
    set E := exp (Ea / (8.314 * 343.15))
    constructor <;> nlinarith
  · rw [abs_lt]; norm_num; norm_num at a; constructor <;> linarith
example := p3_A lep_je.choose_spec.choose_spec

/-- Meji za e na 4.41.
pomozno -/
theorem e441 : 82.25 < Real.exp (4.41) ∧ Real.exp (4.41) < 82.35 := by
  have h1 := ln_zg (82.25) 61 269 (by norm_num) (by norm_num) (by rw [show 269 = 200 * 1 + 69 from rfl, pow_add, pow_mul]; norm_num)
  have h2 := ln_sp (82.35) 39 172 (by norm_num) (by norm_num)
  have h3 := (Real.log_lt_iff_lt_exp (by norm_num)).1 (h1.trans_le (show _ ≤ (4.41 : ℝ) by norm_num))
  have h4 := (Real.lt_log_iff_exp_lt (by norm_num)).1 (lt_of_le_of_lt (show (4.41 : ℝ) ≤ _ by norm_num) h2)
  exact ⟨h3, h4⟩

/-- Meji za e na 4.4103.
pomozno -/
theorem e4410 : 82.28 < Real.exp (4.4103) ∧ Real.exp (4.4103) < 82.31 := by
  have h1 := ln_zg (82.28) 39 172 (by norm_num) (by norm_num) (by norm_num)
  have h2 := ln_sp (82.31) 134 591 (by norm_num) (by rw [show 591 = 200 * 2 + 191 from rfl, pow_add, pow_mul]; norm_num)
  have h3 := (Real.log_lt_iff_lt_exp (by norm_num)).1 (h1.trans_le (show _ ≤ (4.4103 : ℝ) by norm_num))
  have h4 := (Real.lt_log_iff_exp_lt (by norm_num)).1 (lt_of_le_of_lt (show (4.4103 : ℝ) ≤ _ by norm_num) h2)
  exact ⟨h3, h4⟩

/-- Meji za e na 4.4112.
pomozno -/
theorem e4412 : 82.35 < Real.exp (4.4112) ∧ Real.exp (4.4112) < 82.38 := by
  have h1 := ln_zg (82.35) 90 397 (by norm_num) (by norm_num) (by rw [show 397 = 200 * 1 + 197 from rfl, pow_add, pow_mul]; norm_num)
  have h2 := ln_sp (82.38) 107 472 (by norm_num) (by rw [show 472 = 200 * 2 + 72 from rfl, pow_add, pow_mul]; norm_num)
  have h3 := (Real.log_lt_iff_lt_exp (by norm_num)).1 (h1.trans_le (show _ ≤ (4.4112 : ℝ) by norm_num))
  have h4 := (Real.lt_log_iff_exp_lt (by norm_num)).1 (lt_of_le_of_lt (show (4.4112 : ℝ) ≤ _ by norm_num) h2)
  exact ⟨h3, h4⟩

/-- pomozno -/
theorem lep_y {A Ea : ℝ} (h : Lepilo A Ea) : 4.4103 < Ea / 8.314 * (1 / 298.15 - 1 / 343.15) ∧ Ea / 8.314 * (1 / 298.15 - 1 / 343.15) < 4.4112 := by
  have l := ln5
  rw [lep_E h]; norm_num; constructor <;> linarith

/-- pomozno -/
theorem lep_k0 {A Ea : ℝ} (h : Lepilo A Ea) : 4.207 * 10 ^ (-6 : ℤ) < arr A Ea 8.314 298.15 ∧ arr A Ea 8.314 298.15 < 4.213 * 10 ^ (-6 : ℤ) := by
  have y := lep_y h
  have l := ln2
  have a := e4410.1.trans (exp_lt_exp.2 y.1)
  have b := (exp_lt_exp.2 y.2).trans e4412.2
  have c := exp_obrat (by norm_num) ⟨a, b⟩
  rw [lep_T (by norm_num) h]
  set E := exp (-(Ea / 8.314 * (1 / 298.15 - 1 / 343.15)))
  norm_num at c ⊢
  constructor <;> nlinarith

/-- Konstanta pri 298,15 K: iz natančnih podatkov k₀ ≈ 4,21·10⁻⁶. (Vmesni zaokroženi količnik 3,47·10⁻⁴/82,3 je 4,216·10⁻⁶ in se od te vrednosti razlikuje za manj kot 0,01·10⁻⁶.)
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#p3-k0
besedilo: »$1/298{,}15 - 1/343{,}15 \approx 4{,}398 \cdot 10^{-4}\,\mathrm{K^{-1}}$, eksponent $\dfrac{83\,373}{8{,}314} \cdot 4{,}398 \cdot 10^{-4} \approx 4{,}41$, zato $k_0 = k_1/e^{4{,}41} \approx 3{,}47 \cdot 10^{-4}/82{,}3\,\mathrm{h^{-1}} \approx 4{,}21 \cdot 10^{-6}\,\mathrm{h^{-1}}$.« -/
theorem p3_k0 {A Ea : ℝ} (h : Lepilo A Ea) : |(1 / 298.15 - 1 / 343.15 : ℝ) - 4.398 * 10 ^ (-4 : ℤ)| < 0.0005 * 10 ^ (-4 : ℤ) ∧
    |Ea / 8.314 * (1 / 298.15 - 1 / 343.15) - 4.41| < 0.005 ∧ |(83373 / 8.314 * (4.398 * 10 ^ (-4 : ℤ)) : ℝ) - 4.41| < 0.005 ∧
    arr A Ea 8.314 298.15 = arr A Ea 8.314 343.15 / exp (Ea / 8.314 * (1 / 298.15 - 1 / 343.15)) ∧ |exp 4.41 - 82.3| < 0.05 ∧
    |arr A Ea 8.314 298.15 - 4.21 * 10 ^ (-6 : ℤ)| < 0.005 * 10 ^ (-6 : ℤ) ∧ |(3.47 * 10 ^ (-4 : ℤ) / 82.3 : ℝ) - 4.21 * 10 ^ (-6 : ℤ)| < 0.01 * 10 ^ (-6 : ℤ) := by
  have y := lep_y h
  have z := lep_k0 h
  have a := e441
  refine ⟨by rw [abs_lt]; constructor <;> norm_num, by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> norm_num, ?_, ?_, ?_, by rw [abs_lt]; constructor <;> norm_num⟩
  · rw [lep_T (by norm_num) h, (lep_k h).1, exp_neg, ← div_eq_mul_inv]
  · rw [abs_lt]; constructor <;> linarith
  · norm_num at z ⊢; rw [abs_lt]; constructor <;> linarith
example := p3_k0 lep_je.choose_spec.choose_spec

/-- pomozno -/
theorem lep_t {A Ea : ℝ} (h : Lepilo A Ea) : 25005 < -log 0.90 / arr A Ea 8.314 298.15 ∧ -log 0.90 / arr A Ea 8.314 298.15 < 25049 := by
  have z := lep_k0 h
  have p : 0 < arr A Ea 8.314 298.15 := arr_poz h.poz
  have l := ln109
  norm_num at z
  rw [ln09, neg_neg, lt_div_iff₀ p, div_lt_iff₀ p]
  constructor <;> linarith

/-- Koncentracija lepila pri 298,15 K pade na 0,90 začetne natanko ob t₁₀ = −ln 0,90/k₀ ≈ 2,50·10⁴ h.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#p3-t10
besedilo: »Razgradnja $10\,\%$ pomeni $[\mathrm{A}]/[\mathrm{A}]_0 = 0{,}90$: $t_{10} = \dfrac{-\ln 0{,}90}{k_0} = \dfrac{0{,}1054}{4{,}21 \cdot 10^{-6}}\,\mathrm{h} \approx 2{,}50 \cdot 10^4\,\mathrm{h}$.« -/
theorem p3_t10 {A Ea c₀ T τ : ℝ} {c : ℝ → ℝ} (h : Lepilo A Ea) (hc : Kin 1 (arr A Ea 8.314 298.15) c₀ T c) (hτ : τ ∈ Icc 0 T) :
    (c τ = 0.90 * c₀ ↔ τ = -log 0.90 / arr A Ea 8.314 298.15) ∧ |-log 0.90 / arr A Ea 8.314 298.15 - 2.50 * 10 ^ 4| < 0.005 * 10 ^ 4 ∧
    |-log 0.90 - 0.1054| < 0.00005 ∧ |(0.1054 / (4.21 * 10 ^ (-6 : ℤ)) : ℝ) - 2.50 * 10 ^ 4| < 0.005 * 10 ^ 4 := by
  have t := lep_t h
  have l := ln109
  refine ⟨delez (arr_poz h.poz) (by norm_num) hc hτ, by rw [abs_lt]; constructor <;> linarith, ?_, by rw [abs_lt]; constructor <;> norm_num⟩
  rw [ln09, abs_lt]; constructor <;> linarith
example := p3_t10 (T := 1) (τ := 1) lep_je.choose_spec.choose_spec (j1 _ 1 one_pos) ⟨zero_le_one, le_rfl⟩

/-- trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#p3-leta
besedilo: »V letih: $2{,}50 \cdot 10^4/8760 \approx 2{,}9$ leta.« -/
theorem p3_leta {A Ea : ℝ} (h : Lepilo A Ea) : |-log 0.90 / arr A Ea 8.314 298.15 / 8760 - 2.9| < 0.05 ∧ |(2.50 * 10 ^ 4 / 8760 : ℝ) - 2.9| < 0.05 := by
  have t := lep_t h
  refine ⟨?_, by rw [abs_lt]; constructor <;> norm_num⟩
  rw [abs_lt]; constructor <;> linarith
example := p3_leta lep_je.choose_spec.choose_spec

/-- trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#p3-odgovor
besedilo: »$E_a \approx 83{,}4\,\mathrm{kJ/mol}$, $A \approx 1{,}7 \cdot 10^9\,\mathrm{h^{-1}}$; pri $25\,^\circ\mathrm{C}$ se $10\,\%$ lepila razgradi v okoli $2{,}5 \cdot 10^4\,\mathrm{h}$, torej v slabih treh letih.« -/
theorem p3_odgovor {A Ea : ℝ} (h : Lepilo A Ea) : |Ea / 1000 - 83.4| < 0.05 ∧ |A - 1.7 * 10 ^ 9| < 0.05 * 10 ^ 9 ∧
    |-log 0.90 / arr A Ea 8.314 298.15 - 2.5 * 10 ^ 4| < 0.05 * 10 ^ 4 ∧ 2.8 < -log 0.90 / arr A Ea 8.314 298.15 / 8760 ∧ -log 0.90 / arr A Ea 8.314 298.15 / 8760 < 3 := by
  have t := lep_t h
  have e := (p3_Ea h).2.1
  rw [abs_lt] at e
  refine ⟨by rw [abs_lt]; constructor <;> linarith, (p3_A h).2.2.1, by rw [abs_lt]; constructor <;> linarith, by linarith, by linarith⟩
example := p3_odgovor lep_je.choose_spec.choose_spec

/-! ## Primer 4: razpad 1. reda s k = 5,0·10⁻⁴ -/

/-- trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#p4-obrazec
besedilo: »$t_{1/2} = \dfrac{\ln 2}{k}$, $[\mathrm{A}] = [\mathrm{A}]_0\,e^{-kt}$« -/
theorem p4_obrazec {k c₀ T : ℝ} {c : ℝ → ℝ} (hk : 0 < k) (h : Kin 1 k c₀ T c) {t : ℝ} (ht : t ∈ Icc 0 T) : (c t = c₀ / 2 ↔ t = log 2 / k) ∧ c t = c₀ * exp (-(k * t)) :=
  ⟨pol1 hk h ht, r1 h ht⟩
example := p4_obrazec (T := 3) one_pos (j1 1 3 one_pos) (t := 1) ⟨by norm_num, by norm_num⟩

/-- trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#p4-razpolovni
besedilo: »$t_{1/2} = 0{,}6931/(5{,}0 \cdot 10^{-4})\,\mathrm{s} \approx 1386\,\mathrm{s} \approx 23\,\mathrm{min}$.« -/
theorem p4_razpolovni {T τ : ℝ} {c : ℝ → ℝ} (h : Kin 1 (5.0 * 10 ^ (-4 : ℤ)) 0.050 T c) (hτ : τ ∈ Icc 0 T) (e : c τ = 0.050 / 2) :
    |τ - 1386| < 0.5 ∧ |τ / 60 - 23| < 0.5 ∧ |0.6931 / (5.0 * 10 ^ (-4 : ℤ)) - 1386| < (0.5 : ℝ) := by
  have a := (pol1 (by norm_num) h hτ).1 e
  have l := ln2
  norm_num at a
  refine ⟨?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num <;> linarith

/-- Izpolnljivost.
pomozno -/
theorem p4_pric : log 2 / (5.0 * 10 ^ (-4 : ℤ)) ∈ Icc (0 : ℝ) 1800 := by
  have l := ln2
  norm_num; constructor <;> linarith
example := p4_razpolovni (j1 (5.0 * 10 ^ (-4 : ℤ)) 1800 (by norm_num)) p4_pric ((pol1 (by norm_num) (j1 (5.0 * 10 ^ (-4 : ℤ)) 1800 (by norm_num)) p4_pric).2 rfl)

/-- trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#p4-kt
besedilo: »$t = 1800\,\mathrm{s}$, $kt = 0{,}90$.« -/
theorem p4_kt {t k : ℝ} (ht : t = 30 * 60) (hk : k = 5.0 * 10 ^ (-4 : ℤ)) : t = 1800 ∧ k * t = 0.90 := by rw [ht, hk]; norm_num
example := p4_kt (t := 1800) (k := 0.0005) (by norm_num) (by norm_num)

/-- Meji za e na 0.90.
pomozno -/
theorem e09 : 2.4594 < Real.exp (0.90) ∧ Real.exp (0.90) < 2.4598 := by
  have h1 := ln_zg (2.4594) 10 9 (by norm_num) (by norm_num) (by norm_num)
  have h2 := ln_sp (2.4598) 10 9 (by norm_num) (by norm_num)
  have h3 := (Real.log_lt_iff_lt_exp (by norm_num)).1 (h1.trans_le (show _ ≤ (0.90 : ℝ) by norm_num))
  have h4 := (Real.lt_log_iff_exp_lt (by norm_num)).1 (lt_of_le_of_lt (show (0.90 : ℝ) ≤ _ by norm_num) h2)
  exact ⟨h3, h4⟩

/-- Po 1800 s ostane 0,050·e^(−0,90) ≈ 0,020 mol/L; 1800 s je več kot en razpolovni čas in manj kot 1,5 razpolovnega časa, zato ostane manj kot polovica (0,025), a več kot tretjina.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#p4-koncentracija
besedilo: »$[\mathrm{A}] = 0{,}050 \cdot e^{-0{,}90}\,\mathrm{mol/L} \approx 0{,}050 \cdot 0{,}407\,\mathrm{mol/L} \approx 0{,}020\,\mathrm{mol/L}$. Smiselno: $30$ minut je nekaj več kot en razpolovni čas, zato ostane nekaj manj kot polovica.« -/
theorem p4_koncentracija {T : ℝ} {c : ℝ → ℝ} (hT : 1800 ≤ T) (h : Kin 1 (5.0 * 10 ^ (-4 : ℤ)) 0.050 T c) : c 1800 = 0.050 * exp (-0.90) ∧ |exp (-0.90) - 0.407| < 0.0005 ∧
    |c 1800 - 0.020| < 0.0005 ∧ |0.050 * 0.407 - 0.020| < (0.0005 : ℝ) ∧ log 2 / (5.0 * 10 ^ (-4 : ℤ)) < 1800 ∧ 1800 < 1.5 * (log 2 / (5.0 * 10 ^ (-4 : ℤ))) ∧
    c 1800 < 0.050 / 2 ∧ 0.050 / 3 < c 1800 := by
  have e : c 1800 = 0.050 * exp (-0.90) := by rw [r1 h ⟨by norm_num, hT⟩]; norm_num
  have a := exp_obrat (by norm_num) e09
  have l := ln2
  norm_num at a
  rw [e]
  norm_num
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> first | (rw [abs_lt]; constructor <;> linarith) | linarith
example := p4_koncentracija le_rfl (j1 (5.0 * 10 ^ (-4 : ℤ)) 1800 (by norm_num))

/-- Povzetek zakonov (vsak red na svojem časovnem intervalu): 1. red z razpolovnim časom, neodvisnim od [A]₀; 2. red; razpolovni čas pri 0. redu.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#povzetek-redi
besedilo: »1. red: $[\mathrm{A}] = [\mathrm{A}]_0e^{-kt}$, $t_{1/2} = \ln 2/k$ (neodvisen od $[\mathrm{A}]_0$); 2. red: $1/[\mathrm{A}] = 1/[\mathrm{A}]_0 + kt$, $t_{1/2} = 1/(k[\mathrm{A}]_0)$; 0. red: $t_{1/2} = [\mathrm{A}]_0/(2k)$.« -/
theorem povzetek_redi {k c₀ T₀ T₁ T₂ : ℝ} {x y z : ℝ → ℝ} (hk : 0 < k) (h1 : Kin 1 k c₀ T₁ x) (h2 : Kin 2 k c₀ T₂ y) (h0 : Kin 0 k c₀ T₀ z) :
    (∀ t ∈ Icc 0 T₁, x t = c₀ * exp (-(k * t)) ∧ (x t = c₀ / 2 ↔ t = log 2 / k)) ∧ (∀ t ∈ Icc 0 T₂, 1 / y t = 1 / c₀ + k * t ∧ (y t = c₀ / 2 ↔ t = 1 / (k * c₀))) ∧
    ∀ t ∈ Icc 0 T₀, z t = c₀ / 2 ↔ t = c₀ / (2 * k) :=
  ⟨fun _ ht => ⟨r1 h1 ht, pol1 hk h1 ht⟩, fun _ ht => ⟨r2 h2 ht, pol2 hk h2 ht⟩, fun _ ht => pol0 hk h0 ht⟩
example := (povzetek_redi (T₀ := 1.5) one_pos (j1 1 10 two_pos) (j2 10 zero_le_one two_pos) (j0 zero_le_one (by norm_num))).2.2 1 ⟨by norm_num, by norm_num⟩

/-! ## Naloga 1: 2 NO₂ → 2 NO + O₂ -/

/-- Meji za ln 1/0.00787.
pomozno -/
theorem n787 : 4.8445 < Real.log (1/0.00787) ∧ Real.log (1/0.00787) < 4.845 := by
  have h1 := ln_sp (1/0.00787) 103 499 (by norm_num) (by rw [show 499 = 200 * 2 + 99 from rfl, pow_add, pow_mul]; norm_num)
  have h2 := ln_zg (1/0.00787) 58 281 (by norm_num) (by norm_num) (by rw [show 281 = 200 * 1 + 81 from rfl, pow_add, pow_mul]; norm_num)
  norm_num at h1 h2 ⊢
  constructor <;> linarith

/-- Meji za ln 1/0.00649.
pomozno -/
theorem n649 : 5.0370 < Real.log (1/0.00649) ∧ Real.log (1/0.00649) < 5.0375 := by
  have h1 := ln_sp (1/0.00649) 27 136 (by norm_num) (by norm_num)
  have h2 := ln_zg (1/0.00649) 80 403 (by norm_num) (by norm_num) (by rw [show 403 = 200 * 2 + 3 from rfl, pow_add, pow_mul]; norm_num)
  norm_num at h1 h2 ⊢
  constructor <;> linarith

/-- Meji za ln 1/0.00481.
pomozno -/
theorem n481 : 5.3366 < Real.log (1/0.00481) ∧ Real.log (1/0.00481) < 5.3374 := by
  have h1 := ln_sp (1/0.00481) 92 491 (by norm_num) (by rw [show 491 = 200 * 2 + 91 from rfl, pow_add, pow_mul]; norm_num)
  have h2 := ln_zg (1/0.00481) 83 443 (by norm_num) (by norm_num) (by rw [show 443 = 200 * 2 + 43 from rfl, pow_add, pow_mul]; norm_num)
  norm_num at h1 h2 ⊢
  constructor <;> linarith

/-- Meji za ln 100.
pomozno -/
theorem n100 : 4.6050 < Real.log (100) ∧ Real.log (100) < 4.6053 := by
  have h1 := ln_sp (100) 119 548 (by norm_num) (by rw [show 548 = 200 * 2 + 148 from rfl, pow_add, pow_mul]; norm_num)
  have h2 := ln_zg (100) 38 175 (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  constructor <;> linarith

/-- Meritve koncentracije NO₂ (0, 50, 100, 200 s), podane z zaokrožitvijo na zapisana mesta. -/
structure Meritve (c : ℝ → ℝ) : Prop where
  m0 : |c 0 - 0.0100| ≤ 0.00005
  m1 : |c 50 - 0.00787| ≤ 0.000005
  m2 : |c 100 - 0.00649| ≤ 0.000005
  m3 : |c 200 - 0.00481| ≤ 0.000005

/-- Logaritmi meritev so −4,605; −4,845; −5,037; −5,337, nakloni po intervalih približno −0,0048; −0,0038; −0,0030, torej niso enaki. Meritvam (tudi znotraj zaokrožitve) ne ustreza noben
potek 1. reda.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#n1-ni-prvega
besedilo: »$\ln[\mathrm{NO_2}]$ je $-4{,}605$; $-4{,}845$; $-5{,}037$; $-5{,}337$. Nakloni po intervalih: $-0{,}240/50 \approx -0{,}0048$; $-0{,}192/50 \approx -0{,}0038$; $-0{,}300/100 \approx -0{,}0030\,\mathrm{s^{-1}}$. Ni premica, zato reakcija ni 1. reda.« -/
theorem n1_ni_prvega : (|log 0.0100 - -4.605| < 0.0005 ∧ |log 0.00787 - -4.845| < 0.0005 ∧ |log 0.00649 - -5.037| < 0.0005 ∧ |log 0.00481 - -5.337| < 0.0005) ∧
    ((-4.845 - -4.605) / 50 = (-0.0048 : ℝ) ∧ |(-5.037 - -4.845) / 50 - -0.0038| < (0.00005 : ℝ) ∧ (-5.337 - -5.037) / 100 = (-0.0030 : ℝ)) ∧
    ∀ (k c₀ : ℝ) (c : ℝ → ℝ), Kin 1 k c₀ 200 c → ¬ Meritve c := by
  have i : ∀ x : ℝ, log x = -log (1 / x) := fun x => by rw [one_div, log_inv, neg_neg]
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨by norm_num, by rw [abs_lt]; constructor <;> norm_num, by norm_num⟩, ?_⟩
  · rw [i, show (1 / 0.0100 : ℝ) = 100 by norm_num, abs_lt]; constructor <;> linarith [n100.1, n100.2]
  · rw [i, abs_lt]; constructor <;> linarith [n787.1, n787.2]
  · rw [i, abs_lt]; constructor <;> linarith [n649.1, n649.2]
  · rw [i, abs_lt]; constructor <;> linarith [n481.1, n481.2]
  · intro k c₀ c h m
    have a := r1 h (t := 50) ⟨by norm_num, by norm_num⟩
    have b := r1 h (t := 100) ⟨by norm_num, by norm_num⟩
    have e : c 50 * c 50 = c 0 * c 100 := by
      rw [a, b, h.zacetek, show -(k * 100) = -(k * 50) + -(k * 50) by ring, exp_add]; ring
    have m0 := abs_le.1 m.m0
    have m1 := abs_le.1 m.m1
    have m2 := abs_le.1 m.m2
    have p : c 50 * c 50 ≤ 0.007875 * 0.007875 := mul_le_mul (by linarith) (by linarith) (by linarith) (by norm_num)
    have q : 0.00995 * 0.006485 ≤ c 0 * c 100 := mul_le_mul (by linarith) (by linarith) (by norm_num) (by linarith)
    norm_num at p q
    linarith

/-- Priča: vsak dejanski potek 1. reda, npr. s k = 1.
pomozno -/
theorem n1_pric : Kin 1 1 1 200 fun t => 1 * exp (-(1 * t)) := j1 1 200 one_pos
example := n1_ni_prvega.2.2 1 1 (fun t => 1 * exp (-(1 * t))) n1_pric

/-- Potek 2. reda s k = 0,54 in [NO₂]₀ = 0,0100 da natanko 1/[NO₂] = 100, 127, 154, 208 (enaki prirastki 27 na 50 s, 54 na 100 s) in ustreza vsem štirim meritvam znotraj zaokrožitve;
iz meritev so 1/[NO₂] približno iste vrednosti.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#n1-drugi
besedilo: »$1/[\mathrm{NO_2}]$ je $100$; $127$; $154$; $208\,\mathrm{L/mol}$. Prirastki na $50\,\mathrm{s}$: $27$, $27$, $27$ (zadnji interval $54$ na $100\,\mathrm{s}$). Premica, torej 2. red.« -/
theorem n1_drugi {c : ℝ → ℝ} (h : Kin 2 0.54 0.0100 200 c) : (1 / c 0 = 100 ∧ 1 / c 50 = 127 ∧ 1 / c 100 = 154 ∧ 1 / c 200 = 208) ∧
    (1 / c 50 - 1 / c 0 = 27 ∧ 1 / c 100 - 1 / c 50 = 27 ∧ 1 / c 200 - 1 / c 100 = 54) ∧ Meritve c ∧
    (1 / 0.0100 = (100 : ℝ) ∧ |1 / 0.00787 - 127| < (0.5 : ℝ) ∧ |1 / 0.00649 - 154| < (0.5 : ℝ) ∧ |1 / 0.00481 - 208| < (0.5 : ℝ)) := by
  have v : ∀ t : ℝ, 0 ≤ t → t ≤ 200 → 1 / c t = 100 + 0.54 * t := fun t a b => by rw [r2 h ⟨a, b⟩]; norm_num
  have a0 : 1 / c 0 = 100 := by rw [v 0 (by norm_num) (by norm_num)]; norm_num
  have a1 : 1 / c 50 = 127 := by rw [v 50 (by norm_num) (by norm_num)]; norm_num
  have a2 : 1 / c 100 = 154 := by rw [v 100 (by norm_num) (by norm_num)]; norm_num
  have a3 : 1 / c 200 = 208 := by rw [v 200 (by norm_num) (by norm_num)]; norm_num
  have o : ∀ x y : ℝ, 1 / x = y → x = 1 / y := fun x y e => by rw [← e, one_div_one_div]
  refine ⟨⟨a0, a1, a2, a3⟩, by rw [a0, a1, a2, a3]; norm_num, ⟨?_, ?_, ?_, ?_⟩, by norm_num, ?_, ?_, ?_⟩
  · rw [o _ _ a0, abs_le]; constructor <;> norm_num
  · rw [o _ _ a1, abs_le]; constructor <;> norm_num
  · rw [o _ _ a2, abs_le]; constructor <;> norm_num
  · rw [o _ _ a3, abs_le]; constructor <;> norm_num
  all_goals rw [abs_lt]; constructor <;> norm_num

/-- pomozno -/
theorem n1_je : Kin 2 0.54 0.0100 200 fun t => (1 / 0.0100 + 0.54 * t)⁻¹ := j2 200 (by norm_num) (by norm_num)
example := n1_drugi n1_je

/-- Pri 2. redu je k naklon premice 1/[A]; iz vrednosti 100 (t = 0) in 208 (t = 200 s) je k = 0,54.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#n1-k
besedilo: »$k$ je naklon: $k = (208 - 100)/200\,\mathrm{L\,mol^{-1}\,s^{-1}} = 0{,}54\,\mathrm{L\,mol^{-1}\,s^{-1}}$.« -/
theorem n1_k {k c₀ : ℝ} {c : ℝ → ℝ} (h : Kin 2 k c₀ 200 c) (h0 : 1 / c 0 = 100) (h2 : 1 / c 200 = 208) : k = (208 - 100) / 200 ∧ k = 0.54 := by
  have e := r2 h (t := 200) ⟨by norm_num, le_rfl⟩
  rw [h2, ← h.zacetek, h0] at e
  constructor <;> linarith
example := n1_k n1_je ((n1_drugi n1_je).1.1) ((n1_drugi n1_je).1.2.2.2)

/-- trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#n1-razpolovni
besedilo: »$t_{1/2} = \dfrac{1}{k[\mathrm{NO_2}]_0} = \dfrac{1}{0{,}54 \cdot 0{,}0100}\,\mathrm{s} \approx 185\,\mathrm{s}$.« -/
theorem n1_razpolovni {c : ℝ → ℝ} (h : Kin 2 0.54 0.0100 200 c) {τ : ℝ} (hτ : τ ∈ Icc 0 200) : (c τ = 0.0100 / 2 ↔ τ = 1 / (0.54 * 0.0100)) ∧
    |1 / (0.54 * 0.0100) - 185| < (0.5 : ℝ) := ⟨pol2 (by norm_num) h hτ, by rw [abs_lt]; constructor <;> norm_num⟩
example := n1_razpolovni n1_je (τ := 1 / (0.54 * 0.0100)) ⟨by norm_num, by norm_num⟩

/-- Meji za e na 20000/(8.314*600).
pomozno -/
theorem e401 : 54.9 < Real.exp (20000/(8.314*600)) ∧ Real.exp (20000/(8.314*600)) < 55.3 := by
  have h1 := ln_zg (54.9) 108 433 (by norm_num) (by norm_num) (by rw [show 433 = 200 * 2 + 33 from rfl, pow_add, pow_mul]; norm_num)
  have h2 := ln_sp (55.3) 79 317 (by norm_num) (by rw [show 317 = 200 * 1 + 117 from rfl, pow_add, pow_mul]; norm_num)
  have h3 := (Real.log_lt_iff_lt_exp (by norm_num)).1 (h1.trans_le (show _ ≤ (20000/(8.314*600) : ℝ) by norm_num))
  have h4 := (Real.lt_log_iff_exp_lt (by norm_num)).1 (lt_of_le_of_lt (show (20000/(8.314*600) : ℝ) ≤ _ by norm_num) h2)
  exact ⟨h3, h4⟩

/-- Enak A, aktivacijska energija nižja za 20 kJ/mol, T = 600 K: razmerje konstant je e^(20 000/(8,314·600)) (eksponent ≈ 4,01), približno 55.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#n1-katalizator
besedilo: »Pri enakem $A$ je razmerje konstant $\dfrac{k_{kat}}{k} = e^{\Delta E_a/(RT)} = e^{20\,000/(8{,}314 \cdot 600)} = e^{4{,}01} \approx 55$.« -/
theorem n1_katalizator {A Ea : ℝ} (hA : 0 < A) : arr A (Ea - 20000) 8.314 600 / arr A Ea 8.314 600 = exp (20000 / (8.314 * 600)) ∧
    |(20000 / (8.314 * 600) : ℝ) - 4.01| < 0.005 ∧ |exp (20000 / (8.314 * 600)) - 55| < 0.5 := by
  refine ⟨?_, by rw [abs_lt]; constructor <;> norm_num, ?_⟩
  · rw [arr, arr, mul_div_mul_left _ _ hA.ne', ← exp_sub]; congr 1; ring
  · have := e401
    rw [abs_lt]; constructor <;> linarith
example := n1_katalizator (A := 1) (Ea := 100000) one_pos

/-- pomozno -/
theorem n1_cas {k c₀ T t : ℝ} {c : ℝ → ℝ} (hk : 0 < k) (h : Kin 2 k c₀ T c) (ht : t ∈ Icc 0 T) : t = (1 / c t - 1 / c₀) / k := by
  rw [r2 h ht, eq_div_iff hk.ne']; ring

/-- Čas do koncentracije x pri 2. redu je (1/x − 1/c₀)/k, zato je obratno sorazmeren s k; za x = 1/208 ≈ 0,00481 je Δ(1/[NO₂]) = 108, brez katalizatorja 200 s, s konstanto,
večjo za faktor e^(20 000/(8,314·600)) ≈ 55, pa ≈ 3,6 s.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#n1-cas-kat
besedilo: »Isti padec koncentracije pri 2. redu zahteva $\Delta(1/[\mathrm{NO_2}]) = 108\,\mathrm{L/mol}$; čas je obratno sorazmeren s $k$: $200\,\mathrm{s}/55 \approx 3{,}6\,\mathrm{s}$.« -/
theorem n1_cas_kat {k T t t' : ℝ} {c d : ℝ → ℝ} (hk : k = 0.54) (h : Kin 2 k 0.0100 T c) (h' : Kin 2 (k * exp (20000 / (8.314 * 600))) 0.0100 T d) (ht : t ∈ Icc 0 T) (ht' : t' ∈ Icc 0 T)
    (e : 1 / c t = 208) (e' : d t' = c t) : 1 / c t - 1 / 0.0100 = 108 ∧ t = 200 ∧ t' = t / exp (20000 / (8.314 * 600)) ∧ |t' - 3.6| < 0.05 ∧ |(200 / 55 : ℝ) - 3.6| < 0.05 := by
  have p := exp_pos (20000 / (8.314 * 600))
  have x := e401
  have a := n1_cas (by rw [hk]; norm_num) h ht
  have b := n1_cas (by rw [hk]; positivity) h' ht'
  have z : t = 200 := by rw [a, e, hk]; norm_num
  have f : t' = t / exp (20000 / (8.314 * 600)) := by rw [b, e', ← div_div, ← a]
  refine ⟨by rw [e]; norm_num, z, f, ?_, by rw [abs_lt]; constructor <;> norm_num⟩
  rw [f, z, abs_lt]
  constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ p]; linarith
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ p]; linarith

/-- Izpolnljivost: potek s katalizatorjem doseže vrednost 1/208 ob 200/f.
pomozno -/
theorem n1_cas_pric {f : ℝ} (hf : 1 < f) : 200 / f ∈ Icc (0 : ℝ) 200 ∧ 1 / (1 / 0.0100 + 0.54 * 200)⁻¹ = (208 : ℝ) ∧
    (1 / 0.0100 + 0.54 * f * (200 / f))⁻¹ = ((1 / 0.0100 + 0.54 * 200)⁻¹ : ℝ) := by
  have p : 0 < f := by linarith
  refine ⟨⟨by positivity, ?_⟩, by norm_num, by congr 2; field_simp⟩
  rw [div_le_iff₀ p]; linarith

example := n1_cas_kat (k := 0.54) (T := 200) (t := 200) rfl n1_je (j2 200 (by positivity) (by norm_num)) ⟨by norm_num, le_rfl⟩
  ((n1_cas_pric (f := exp (20000 / (8.314 * 600))) (by linarith [e401.1])).1) ((n1_cas_pric (f := 2) (by norm_num)).2.1)
  ((n1_cas_pric (f := exp (20000 / (8.314 * 600))) (by linarith [e401.1])).2.2)

/-- Meritvam ne ustreza noben potek 1. reda, ustreza pa potek 2. reda s k = 0,54; razpolovni čas ≈ 185 s; faktor katalizatorja ≈ 55; čas do 1/208 ≈ 0,00481 mol/L je s katalizatorjem ≈ 3,6 s.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#n1-odgovor
besedilo: »Odgovor: reakcija je 2. reda, $k = 0{,}54\,\mathrm{L\,mol^{-1}\,s^{-1}}$, $t_{1/2} \approx 185\,\mathrm{s}$; katalizator jo pospeši okoli $55$-krat, padec na $0{,}00481\,\mathrm{mol/L}$ traja le okoli $3{,}6\,\mathrm{s}$.« -/
theorem n1_odgovor : (∀ (k c₀ : ℝ) (c : ℝ → ℝ), Kin 1 k c₀ 200 c → ¬ Meritve c) ∧ (∀ c : ℝ → ℝ, Kin 2 0.54 0.0100 200 c → Meritve c ∧
    ∀ τ ∈ Icc (0 : ℝ) 200, c τ = 0.0100 / 2 → |τ - 185| < 0.5) ∧ |exp (20000 / (8.314 * 600)) - 55| < 0.5 ∧ |(1 / 208 : ℝ) - 0.00481| < 0.000005 ∧
    ∀ (d : ℝ → ℝ), Kin 2 (0.54 * exp (20000 / (8.314 * 600))) 0.0100 200 d → ∀ t ∈ Icc (0 : ℝ) 200, 1 / d t = 208 → |t - 3.6| < 0.05 := by
  have p := exp_pos (20000 / (8.314 * 600))
  have x := e401
  refine ⟨n1_ni_prvega.2.2, fun c h => ⟨(n1_drugi h).2.2.1, fun τ hτ e => ?_⟩, by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> norm_num, ?_⟩
  · rw [(n1_razpolovni h hτ).1.1 e]; exact (n1_razpolovni h hτ).2
  · intro d h t ht e
    have a := n1_cas (by positivity) h ht
    rw [e] at a
    have b : t = 200 / exp (20000 / (8.314 * 600)) := by rw [a]; field_simp; norm_num
    rw [b, abs_lt]
    constructor
    · rw [lt_sub_iff_add_lt, lt_div_iff₀ p]; linarith
    · rw [sub_lt_iff_lt_add, div_lt_iff₀ p]; linarith
example := (n1_odgovor.2.1 (fun t => (1 / 0.0100 + 0.54 * t)⁻¹) n1_je).2 (1 / (0.54 * 0.0100)) ⟨by norm_num, by norm_num⟩ (by norm_num)

/-! ## Naloga 2: izpeljava za 2. red -/

/-- Iz −d[A]/dt = k[A]² po delitvi z [A]² ≠ 0 sledi −d[A]/dt / [A]² = k; to je odvod funkcije 1/[A].
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#n2-locitev
besedilo: »$-\dfrac{\mathrm{d}[\mathrm{A}]}{\mathrm{d}t} = k[\mathrm{A}]^2$. Ločimo spremenljivki: $-\dfrac{\mathrm{d}[\mathrm{A}]}{[\mathrm{A}]^2} = k\,\mathrm{d}t$.« -/
theorem n2_locitev {k d t : ℝ} {c : ℝ → ℝ} (hd : HasDerivAt c d t) (hp : 0 < c t) (h : -d = k * c t ^ 2) : -d / c t ^ 2 = k ∧ HasDerivAt (fun s => (c s)⁻¹) k t := by
  have e : -d / c t ^ 2 = k := by rw [h, mul_div_cancel_right₀ _ (pow_pos hp 2).ne']
  exact ⟨e, (hd.inv hp.ne').congr_deriv e⟩

example := n2_locitev (k := 1) (d := -1) (t := 1) (c := fun s => s⁻¹) (by simpa using hasDerivAt_inv (one_ne_zero (α := ℝ))) (by norm_num) (by norm_num)

/-- trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#n2-integral
besedilo: »od $0$ do $t$: $\dfrac{1}{[\mathrm{A}]} - \dfrac{1}{[\mathrm{A}]_0} = kt$.« -/
theorem n2_integral {k c₀ T : ℝ} {c : ℝ → ℝ} (h : Kin 2 k c₀ T c) {t : ℝ} (ht : t ∈ Icc 0 T) : 1 / c t - 1 / c₀ = k * t := by rw [r2 h ht]; ring
example := n2_integral (T := 3) (j2 (k := 1) 3 zero_le_one one_pos) (t := 1) ⟨by norm_num, by norm_num⟩

/-- trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#n2-razpolovni
besedilo: »Pri $t = t_{1/2}$ je $[\mathrm{A}] = [\mathrm{A}]_0/2$: $\dfrac{2}{[\mathrm{A}]_0} - \dfrac{1}{[\mathrm{A}]_0} = kt_{1/2}$, torej $t_{1/2} = \dfrac{1}{k[\mathrm{A}]_0}$.« -/
theorem n2_razpolovni {k c₀ T τ : ℝ} {c : ℝ → ℝ} (hk : 0 < k) (h : Kin 2 k c₀ T c) (hτ : τ ∈ Icc 0 T) (e : c τ = c₀ / 2) : 2 / c₀ - 1 / c₀ = k * τ ∧ τ = 1 / (k * c₀) := by
  refine ⟨?_, (pol2 hk h hτ).1 e⟩
  rw [← n2_integral h hτ, e, one_div_div]
example := n2_razpolovni (T := 3) one_pos (j2 (k := 1) 3 zero_le_one one_pos) (τ := 1) ⟨by norm_num, by norm_num⟩ (by norm_num)

/-- Relativna hitrost je pri 1. redu stalna (k), zato v vsakem intervalu dolžine s ostane isti delež e^(−ks); pri 2. redu je k[A] in s časom strogo pada.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#n2-relativna
besedilo: »Pri 1. redu je relativna hitrost $-\frac{1}{[\mathrm{A}]}\frac{\mathrm{d}[\mathrm{A}]}{\mathrm{d}t} = k$ stalna: v vsakem enakem intervalu izgine enak delež. Pri 2. redu je relativna hitrost $k[\mathrm{A}]$ in z manjšanjem koncentracije pada« -/
theorem n2_relativna {k c₀ T : ℝ} {x y : ℝ → ℝ} (hk : 0 < k) (h1 : Kin 1 k c₀ T x) (h2 : Kin 2 k c₀ T y) :
    (∀ t ∈ Icc 0 T, ∃ d, HasDerivWithinAt x d (Icc 0 T) t ∧ -(1 / x t) * d = k) ∧ (∀ t ∈ Icc 0 T, ∀ s, 0 ≤ s → t + s ≤ T → x (t + s) / x t = exp (-(k * s))) ∧
    (∀ t ∈ Icc 0 T, ∃ d, HasDerivWithinAt y d (Icc 0 T) t ∧ -(1 / y t) * d = k * y t) ∧ ∀ t ∈ Icc 0 T, ∀ s ∈ Icc 0 T, t < s → k * y s < k * y t := by
  refine ⟨fun t ht => ⟨_, h1.zakon t ht, ?_⟩, fun t ht s hs hT => ?_, fun t ht => ⟨_, h2.zakon t ht, ?_⟩, fun t ht s hs hts => ?_⟩
  · have := (h1.poz t ht).ne'; field_simp
  · have p := c0_poz h1 (ht.1.trans ht.2)
    rw [r1 h1 ht, r1 h1 ⟨add_nonneg ht.1 hs, hT⟩, mul_div_mul_left _ _ p.ne', ← exp_sub]; congr 1; ring
  · have := (h2.poz t ht).ne'; field_simp
  · refine mul_lt_mul_of_pos_left ?_ hk
    have a := r2 h2 ht
    have b := r2 h2 hs
    refine (one_div_lt_one_div (h2.poz t ht) (h2.poz s hs)).1 ?_
    rw [a, b]; have := mul_lt_mul_of_pos_left hts hk; linarith
example := (n2_relativna (T := 3) one_pos (j1 1 3 one_pos) (j2 3 zero_le_one one_pos)).2.2.2 1 ⟨by norm_num, by norm_num⟩ 2 ⟨by norm_num, by norm_num⟩ (by norm_num)

/-! ## Naloga 3: razpad H₂O₂ z jodidom -/

/-- Snovi v mehanizmu. -/
inductive Snov | H2O2 | I | H2O | IO | O2
  deriving DecidableEq

/-- Sprememba števila molekul v koraku 1 (H₂O₂ + I⁻ → H₂O + IO⁻). -/
def korak1 : Snov → ℤ | .H2O2 => -1 | .I => -1 | .H2O => 1 | .IO => 1 | .O2 => 0
/-- Sprememba števila molekul v koraku 2 (H₂O₂ + IO⁻ → H₂O + O₂ + I⁻). -/
def korak2 : Snov → ℤ | .H2O2 => -1 | .IO => -1 | .H2O => 1 | .O2 => 1 | .I => 1 

/-- Seštevek korakov je 2 H₂O₂ → 2 H₂O + O₂; I⁻ se v koraku 1 porabi in v koraku 2 vrne, IO⁻ nastane v koraku 1 in se porabi v koraku 2, oba v enakem številu.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#n3-sestevek
besedilo: »Seštevek: $2\,\mathrm{H_2O_2} \to 2\,\mathrm{H_2O} + \mathrm{O_2}$. $\mathrm{I^-}$ se v koraku 1 porabi in v koraku 2 vrne: katalizator (homogen). $\mathrm{IO^-}$ nastane in se porabi« -/
theorem n3_sestevek : (korak1 .H2O2 + korak2 .H2O2 = -2 ∧ korak1 .H2O + korak2 .H2O = 2 ∧ korak1 .O2 + korak2 .O2 = 1 ∧ korak1 .I + korak2 .I = 0 ∧ korak1 .IO + korak2 .IO = 0) ∧
    (korak1 .I = -1 ∧ korak2 .I = 1) ∧ (korak1 .IO = 1 ∧ korak2 .IO = -1) := by decide

/-- Zakon elementarnega koraka v = k₁xy: sorazmeren je z vsako koncentracijo posebej (1. red), sprememba obeh za faktor f pa da faktor f² (skupno 2. red).
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#n3-zakon
besedilo: »$v = k_1[\mathrm{H_2O_2}][\mathrm{I^-}]$, 1. red glede na vsako snov, skupno 2. red« -/
theorem n3_zakon {k₁ : ℝ} {v : ℝ → ℝ → ℝ} (h : ∀ x y, v x y = k₁ * x * y) (f x y : ℝ) : v (f * x) y = f * v x y ∧ v x (f * y) = f * v x y ∧ v (f * x) (f * y) = f ^ 2 * v x y := by
  simp only [h]; refine ⟨by ring, by ring, by ring⟩
example := n3_zakon (k₁ := 2) (v := fun x y => 2 * x * y) (fun _ _ => rfl)

/-- Poraba H₂O₂ je 2v (v vsakem od obeh korakov ena molekula), v = k₁[H₂O₂][I⁻] s stalno [I⁻] = J: H₂O₂ zadošča zakonu 1. reda s k′ = 2k₁J; za k₁ = 0,0115 in J = 0,10 je k′ = 2,30·10⁻³.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#n3-navidezni
besedilo: »poraba $-\mathrm{d}[\mathrm{H_2O_2}]/\mathrm{d}t = 2v = 2k_1[\mathrm{I^-}][\mathrm{H_2O_2}]$. Ker je $[\mathrm{I^-}]$ stalna, je to $k'[\mathrm{H_2O_2}]$ s $k' = 2k_1[\mathrm{I^-}] = 2 \cdot 0{,}0115 \cdot 0{,}10\,\mathrm{s^{-1}} = 2{,}30 \cdot 10^{-3}\,\mathrm{s^{-1}}$: navidezno 1. red.« -/
theorem n3_navidezni {k₁ J c₀ T : ℝ} {H d v : ℝ → ℝ} (hd : ∀ t ∈ Icc 0 T, HasDerivWithinAt H (d t) (Icc 0 T) t) (hv : ∀ t ∈ Icc 0 T, v t = k₁ * H t * J)
    (hp : ∀ t ∈ Icc 0 T, -d t = 2 * v t) (h0 : H 0 = c₀) (hH : ∀ t ∈ Icc 0 T, 0 < H t) : (∀ t ∈ Icc 0 T, -d t = 2 * k₁ * J * H t) ∧ Kin 1 (2 * k₁ * J) c₀ T H ∧
    (2 * 0.0115 * 0.10 : ℝ) = 2.30 * 10 ^ (-3 : ℤ) := by
  have e : ∀ t ∈ Icc 0 T, -d t = 2 * k₁ * J * H t := fun t ht => by rw [hp t ht, hv t ht]; ring
  exact ⟨e, ⟨fun t ht => (hd t ht).congr_deriv (by linear_combination -(e t ht)), h0, hH⟩, by norm_num⟩

example := (n3_navidezni (k₁ := 3) (J := 1) (c₀ := 1) (T := 1) (H := fun t => 1 * exp (-(6 * t))) (v := fun t => 3 * (1 * exp (-(6 * t))) * 1) ((j1 6 1 one_pos).zakon) (fun _ _ => rfl)
  (fun t _ => by ring) (by simp) ((j1 6 1 one_pos).poz)).1 1 ⟨zero_le_one, le_rfl⟩

/-- trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#n3-razpolovni
besedilo: »$t_{1/2} = \ln 2/k' = 0{,}6931/(2{,}30 \cdot 10^{-3})\,\mathrm{s} \approx 301\,\mathrm{s} \approx 5{,}0\,\mathrm{min}$.« -/
theorem n3_razpolovni {T τ c₀ : ℝ} {H : ℝ → ℝ} (h : Kin 1 (2 * 0.0115 * 0.10) c₀ T H) (hτ : τ ∈ Icc 0 T) (e : H τ = c₀ / 2) : τ = log 2 / (2 * 0.0115 * 0.10) ∧
    |τ - 301| < 0.5 ∧ |τ / 60 - 5.0| < 0.05 ∧ |0.6931 / (2.30 * 10 ^ (-3 : ℤ)) - 301| < (0.5 : ℝ) := by
  have a := (pol1 (by norm_num) h hτ).1 e
  have l := ln2
  refine ⟨a, ?_, ?_, by rw [abs_lt]; constructor <;> norm_num⟩ <;> rw [a, abs_lt] <;> norm_num <;> constructor <;> linarith

/-- Izpolnljivost.
pomozno -/
theorem n3_pric : log 2 / (2 * 0.0115 * 0.10) ∈ Icc (0 : ℝ) 400 := by
  have l := ln2
  norm_num; constructor <;> linarith
example := n3_razpolovni (j1 (2 * 0.0115 * 0.10) 400 one_pos) n3_pric ((pol1 (by norm_num) (j1 (2 * 0.0115 * 0.10) 400 one_pos) n3_pric).2 rfl)

/-- Pri stalnem jodidu J razpada H₂O₂ po 1. redu s konstanto 2k₁J; za podane podatke je razpolovni čas okoli 5 min, dvojna koncentracija jodida ga razpolovi.
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#n3-odgovor
besedilo: »pri stalnem jodidu $\mathrm{H_2O_2}$ razpada navidezno po 1. redu z razpolovnim časom okoli $5\,\mathrm{min}$. Podvojitev jodida bi ga razpolovila.« -/
theorem n3_odgovor {k₁ J c₀ d₀ T τ σ : ℝ} {H G : ℝ → ℝ} (hk : k₁ = 0.0115) (hJ : J = 0.10) (h : Kin 1 (2 * k₁ * J) c₀ T H) (g : Kin 1 (2 * k₁ * (2 * J)) d₀ T G) (hτ : τ ∈ Icc 0 T)
    (hσ : σ ∈ Icc 0 T) (e : H τ = c₀ / 2) (f : G σ = d₀ / 2) : |τ / 60 - 5| < 0.5 ∧ σ = τ / 2 := by
  subst hk hJ
  have a := (n3_razpolovni h hτ e)
  have b := (pol1 (by norm_num) g hσ).1 f
  have c := abs_lt.1 a.2.1
  refine ⟨by rw [abs_lt]; constructor <;> linarith, by rw [b, a.1]; ring⟩

/-- Izpolnljivost.
pomozno -/
theorem n3_pric2 : log 2 / (2 * 0.0115 * (2 * 0.10)) ∈ Icc (0 : ℝ) 400 := by
  have l := ln2
  norm_num; constructor <;> linarith
example := n3_odgovor rfl rfl (j1 (2 * 0.0115 * 0.10) 400 one_pos) (j1 (2 * 0.0115 * (2 * 0.10)) 400 one_pos) n3_pric n3_pric2
  ((pol1 (by norm_num) (j1 (2 * 0.0115 * 0.10) 400 one_pos) n3_pric).2 rfl) ((pol1 (by norm_num) (j1 (2 * 0.0115 * (2 * 0.10)) 400 one_pos) n3_pric2).2 rfl)

/-! ## Preveri se -/

/-- Reakcija 1. reda z razpolovnim časom 12 min in [A]₀ = 0,80.
pomozno -/
theorem k12 {k T : ℝ} {c : ℝ → ℝ} (hT : 36 ≤ T) (hk : 0 < k) (h : Kin 1 k 0.80 T c) (h12 : c 12 = 0.80 / 2) : c 12 = 0.40 ∧ c 24 = 0.20 ∧ c 36 = 0.10 := by
  have a := (pol1 hk h ⟨by norm_num, by linarith⟩).1 h12
  have hk2 : k * 12 = log 2 := by rw [eq_div_iff hk.ne'] at a; linarith
  have q : exp (-(k * 12)) = 1 / 2 := by rw [hk2, exp_neg, exp_log two_pos]; norm_num
  refine ⟨by rw [h12]; norm_num, ?_, ?_⟩
  · rw [r1 h ⟨by norm_num, by linarith⟩, show -(k * 24) = -(k * 12) + -(k * 12) by ring, exp_add, q]; norm_num
  · rw [r1 h ⟨by norm_num, by linarith⟩, show -(k * 36) = -(k * 12) + -(k * 12) + -(k * 12) by ring, exp_add, exp_add, q]; norm_num

/-- Izpolnljivost.
pomozno -/
theorem k12_pric : 0.80 * exp (-(log 2 / 12 * 12)) = 0.80 / 2 := by rw [show -(log 2 / 12 * 12) = -log 2 by ring, exp_neg, exp_log two_pos]; norm_num

/-- trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#kviz-trije
besedilo: »$36\,\mathrm{min}$ so trije razpolovni časi: $0{,}80 \to 0{,}40 \to 0{,}20 \to 0{,}10\,\mathrm{mol/L}$; skupno $0{,}80/2^3$.« -/
theorem kviz_trije {k T : ℝ} {c : ℝ → ℝ} (hT : 36 ≤ T) (hk : 0 < k) (h : Kin 1 k 0.80 T c) (h12 : c 12 = 0.80 / 2) : (36 / 12 : ℝ) = 3 ∧ c 0 = 0.80 ∧ c 12 = 0.40 ∧ c 24 = 0.20 ∧
    c 36 = 0.10 ∧ c 36 = 0.80 / 2 ^ 3 := by
  have a := k12 hT hk h h12
  exact ⟨by norm_num, h.zacetek, a.1, a.2.1, a.2.2, by rw [a.2.2]; norm_num⟩
example := kviz_trije le_rfl (div_pos (log_pos (by norm_num)) (by norm_num)) (j1 (log 2 / 12) 36 (by norm_num)) k12_pric

/-- Deljenje s 3 da 0,80/3 ≈ 0,27, kar ni prava koncentracija po 36 min (0,10).
trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#kviz-deljenje
besedilo: »Koncentracijo si delil s $3$ (številom razpolovnih časov), namesto da bi jo trikrat razpolovil.« -/
theorem kviz_deljenje {k T : ℝ} {c : ℝ → ℝ} (hT : 36 ≤ T) (hk : 0 < k) (h : Kin 1 k 0.80 T c) (h12 : c 12 = 0.80 / 2) : |(0.80 / 3 : ℝ) - 0.27| < 0.005 ∧ c 36 = 0.80 / 2 / 2 / 2 ∧
    c 36 ≠ 0.80 / 3 := by
  have a := k12 hT hk h h12
  refine ⟨by rw [abs_lt]; constructor <;> norm_num, by rw [a.2.2]; norm_num, by rw [a.2.2]; norm_num⟩
example := kviz_deljenje le_rfl (div_pos (log_pos (by norm_num)) (by norm_num)) (j1 (log 2 / 12) 36 (by norm_num)) k12_pric

/-- trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#kviz-dva-casa
besedilo: »To je koncentracija po dveh razpolovnih časih ($24\,\mathrm{min}$).« -/
theorem kviz_dva_casa {k T : ℝ} {c : ℝ → ℝ} (hT : 36 ≤ T) (hk : 0 < k) (h : Kin 1 k 0.80 T c) (h12 : c 12 = 0.80 / 2) : c (2 * 12) = 0.20 ∧ (2 * 12 : ℝ) = 24 ∧ c 36 ≠ 0.20 := by
  have a := k12 hT hk h h12
  exact ⟨by rw [show (2 * 12 : ℝ) = 24 by norm_num]; exact a.2.1, by norm_num, by rw [a.2.2]; norm_num⟩
example := kviz_dva_casa le_rfl (div_pos (log_pos (by norm_num)) (by norm_num)) (j1 (log 2 / 12) 36 (by norm_num)) k12_pric

/-- trditev: UNI-ULFKKT-SPLKEM/kemijska-kinetika#kviz-temperatura
besedilo: »Pri $E_a = 50\,\mathrm{kJ/mol}$ je $e^{-E_a/RT}$ pri $308\,\mathrm{K}$ okoli $1{,}9$-krat večji kot pri $298\,\mathrm{K}$« -/
theorem kviz_temperatura : |exp (-(50000 / (8.314 * 308))) / exp (-(50000 / (8.314 * 298))) - 1.9| < 0.05 := by
  rw [← exp_sub, show (-(50000 / (8.314 * 308)) - -(50000 / (8.314 * 298)) : ℝ) = 50000 / 8.314 * (1 / 298 - 1 / 308) by norm_num, abs_lt]
  constructor <;> linarith [e98.1, e98.2]

end Evklid.Lekcije.UNI_ULFKKT_SPLKEM.KemijskaKinetika
