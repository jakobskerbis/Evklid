/-
vir: content/lessons/UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije.md
sha256: 691f03e46ba320b9717612dc6909959c4246cbecd5b318fd82346235ed019569
Model: e^z je Mathlibova `Complex.exp`, dokazano enaka vsoti vrste (`HasSum`; absolutna konvergenca je `Summable` absolutnih vrednosti).
`Kot u z` pomeni z = |z|(cos u + i sin u), u v radianih. `P` in `Q` sta modela prodaje v tisočih evrov, t so meseci od januarja (0) naprej.
Realni x v e^{ix} je vložen v ℂ; približki so dokazani z mejami, integral je določeni integral na [0, π/2].
Ni v Leanu: zgodbi o Nini in Borisu (dokazani sta le enačbi K' = K in K' = iK z rešitvama), slika točke na krožnici, vrednosti v tabelah
delnih vsot vrste za e^{iπ}, stavki o preureditvi členov kot postopku (dokazani so razcep vrste na sode in lihe člene in absolutna konvergenca),
primerjava s koti v stopinjah kot navodilo (dokazano je e^{90 i} ≠ i), stavek o dokazu z množenjem vrst, napotki za izpit.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_UPFAMNIT_ANA2.ElementarneKompleksneFunkcije

open Complex (I)
open Filter Topology
open scoped Nat Real

local notation "cexp" => Complex.exp

/-- Model mesečne prodaje v Ninini trgovini (tisoč evrov). -/
noncomputable def P (t : ℝ) : ℝ := 50 + (20 * cexp (I * π * t / 6)).re

/-- Model prodaje v trgovini z rolkami (tisoč evrov). -/
noncomputable def Q (t : ℝ) : ℝ := 80 + (30 * cexp (I * π * t / 6)).re

/-- u je kot števila z. -/
def Kot (u : ℝ) (z : ℂ) : Prop := z = ‖z‖ * (Real.cos u + I * Real.sin u)

/-- pomozno -/
theorem vr (z : ℂ) : HasSum (fun n : ℕ => z ^ n / n !) (cexp z) := by
  rw [Complex.exp_eq_exp_ℂ]; exact NormedSpace.expSeries_div_hasSum_exp z

/-- pomozno -/
theorem vrr (x : ℝ) : HasSum (fun n : ℕ => x ^ n / n !) (Real.exp x) := by
  rw [Real.exp_eq_exp_ℝ]; exact NormedSpace.expSeries_div_hasSum_exp x

/-- pomozno -/
theorem vra (z : ℂ) : HasSum (fun n : ℕ => ‖z ^ n / (n ! : ℂ)‖) (Real.exp ‖z‖) := by
  refine (vrr ‖z‖).congr_fun fun n => ?_
  rw [norm_div, norm_pow, Complex.norm_natCast]

/-- pomozno -/
theorem eu (x : ℝ) : cexp (I * x) = Real.cos x + I * Real.sin x := by
  rw [mul_comm, Complex.exp_mul_I, Complex.ofReal_cos, Complex.ofReal_sin]; ring

/-- pomozno -/
theorem kart (x y : ℝ) : cexp (x + I * y) = Real.exp x * (Real.cos y + I * Real.sin y) := by
  rw [Complex.exp_add, eu, Complex.ofReal_exp]

/-- pomozno -/
theorem kart' (z : ℂ) : cexp z = Real.exp z.re * (Real.cos z.im + I * Real.sin z.im) := by
  rw [← kart]; congr 1; conv_lhs => rw [← Complex.re_add_im z]
  ring

/-- pomozno -/
theorem n1 (x : ℝ) : ‖cexp (I * x)‖ = 1 := by rw [mul_comm]; exact Complex.norm_exp_ofReal_mul_I x

/-- pomozno -/
theorem n2 (x : ℝ) : ‖(Real.cos x + I * Real.sin x : ℂ)‖ = 1 := by rw [← eu]; exact n1 x

/-- pomozno -/
theorem epi : cexp (I * π) = -1 := by rw [mul_comm]; exact Complex.exp_pi_mul_I

/-- pomozno -/
theorem epi2 : cexp (I * π / 2) = I := by
  have := eu (π / 2)
  rw [Real.cos_pi_div_two, Real.sin_pi_div_two] at this
  push_cast at this
  rw [mul_div_assoc, this]; ring

/-- pomozno -/
theorem en (z : ℂ) : cexp z = 1 ↔ ∃ k : ℤ, z = 2 * k * π * I := by
  rw [Complex.exp_eq_one_iff]
  refine exists_congr fun k => ?_
  rw [show (k : ℂ) * (2 * π * I) = 2 * k * π * I by ring]

/-- pomozno -/
theorem ena (z w : ℂ) : cexp z = cexp w ↔ ∃ k : ℤ, z - w = 2 * k * π * I := by
  rw [← en, Complex.exp_sub, div_eq_one_iff_eq (Complex.exp_ne_zero w)]

/-- pomozno -/
theorem lg {z : ℂ} (hz : z ≠ 0) {u : ℝ} (hu : Kot u z) (w : ℂ) :
    cexp w = z ↔ ∃ k : ℤ, w = Real.log ‖z‖ + I * (u + 2 * k * π) := by
  have h : cexp (Real.log ‖z‖ + I * u) = z := by
    rw [kart, Real.exp_log (norm_pos_iff.mpr hz)]; exact hu.symm
  conv_lhs => rw [← h]
  rw [ena]
  refine exists_congr fun k => ⟨fun e => by linear_combination e, fun e => by linear_combination e⟩

/-- pomozno -/
theorem kotarg (z : ℂ) : Kot z.arg z := by
  unfold Kot
  have := Complex.norm_mul_exp_arg_mul_I z
  rw [mul_comm (z.arg : ℂ) I, eu] at this
  exact this.symm

/-- pomozno -/
theorem per (z : ℂ) : cexp (z + 2 * π * I) = cexp z := Complex.exp_periodic z

/-- pomozno -/
theorem reh (a c s : ℝ) : ((a : ℂ) * (c + I * s)).re = a * c := by simp

/-- pomozno -/
theorem Pc (t : ℝ) : P t = 50 + 20 * Real.cos (π * t / 6) := by
  unfold P
  rw [show I * π * t / 6 = I * ((π * t / 6 : ℝ) : ℂ) by push_cast; ring, eu]
  exact_mod_cast congrArg (50 + ·) (reh 20 _ _)

/-- pomozno -/
theorem Qc (t : ℝ) : Q t = 80 + 30 * Real.cos (π * t / 6) := by
  unfold Q
  rw [show I * π * t / 6 = I * ((π * t / 6 : ℝ) : ℂ) by push_cast; ring, eu]
  exact_mod_cast congrArg (80 + ·) (reh 30 _ _)

/-- pomozno -/
theorem c23 : Real.cos (2 * π / 3) = -1 / 2 := by
  rw [show 2 * π / 3 = π - π / 3 by ring, Real.cos_pi_sub, Real.cos_pi_div_three]; ring

/-- pomozno -/
theorem s3 : 1.73205 < √3 ∧ √3 < 1.73206 :=
  ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)⟩

/-- pomozno -/
theorem s2 : 1.41421 < √2 ∧ √2 < 1.41422 :=
  ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)⟩

/-- pomozno -/
theorem e2 : |Real.exp 2 - 7.389| < 0.0005 := by
  have h1 := Real.exp_one_gt_d9
  have h2 := Real.exp_one_lt_d9
  have : Real.exp 2 = Real.exp 1 * Real.exp 1 := by rw [← Real.exp_add]; norm_num
  rw [this, abs_lt]; constructor <;> nlinarith

/-- pomozno -/
theorem em : |Real.exp (-1) - 0.367879| < 0.000001 := by
  have h1 := Real.exp_neg_one_gt_d9
  have h2 := Real.exp_neg_one_lt_d9
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem e1 : |Real.exp 1 - 2.718| < 0.0005 := by
  have h1 := Real.exp_one_gt_d9
  have h2 := Real.exp_one_lt_d9
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem eoc {x c e : ℝ} (n : ℕ) (hx : |x| ≤ 1) (hn : 0 < n)
    (h : |(∑ m ∈ Finset.range n, x ^ m / m !) - c| + |x| ^ n * (n.succ / (n ! * n)) < e) : |Real.exp x - c| < e := by
  have h1 := Real.exp_bound hx hn
  have := abs_sub_le (Real.exp x) (∑ m ∈ Finset.range n, x ^ m / m !) c
  linarith

/-- pomozno -/
theorem lnt : |Real.log (2 + √3) - 1.317| < 0.0005 := by
  have hs := s3
  have h1 := Real.exp_one_gt_d9
  have h2 := Real.exp_one_lt_d9
  have a : |Real.exp 0.3165 - 1.37231| < 0.0001 :=
    eoc 7 (by norm_num [abs_le]) (by norm_num) (by norm_num [Finset.sum_range_succ, Nat.factorial, abs_of_pos, abs_of_neg])
  have b : |Real.exp 0.3175 - 1.37369| < 0.0001 :=
    eoc 7 (by norm_num [abs_le]) (by norm_num) (by norm_num [Finset.sum_range_succ, Nat.factorial, abs_of_pos, abs_of_neg])
  rw [abs_lt] at a b ⊢
  have p : 0 < 2 + √3 := by linarith
  constructor
  · have : 1.3165 < Real.log (2 + √3) := by
      rw [Real.lt_log_iff_exp_lt p, show (1.3165 : ℝ) = 1 + 0.3165 by norm_num, Real.exp_add]; nlinarith
    linarith
  · have : Real.log (2 + √3) < 1.3175 := by
      rw [Real.log_lt_iff_lt_exp p, show (1.3175 : ℝ) = 1 + 0.3175 by norm_num, Real.exp_add]; nlinarith
    linarith

/-- pomozno -/
theorem ccos (z : ℂ) : Complex.cos z = (cexp (I * z) + cexp (-(I * z))) / 2 := by
  rw [Complex.cos, mul_comm I z, neg_mul]

/-- pomozno -/
theorem csin (z : ℂ) : Complex.sin z = (cexp (I * z) - cexp (-(I * z))) / (2 * I) := by
  rw [Complex.sin, mul_comm I z, neg_mul]; field_simp; rw [Complex.I_sq]; ring

/-- pomozno -/
theorem ciy (y : ℝ) : Complex.cos (I * y) = ((Real.exp (-y) + Real.exp y) / 2 : ℝ) := by
  rw [ccos, show I * (I * y) = ((-y : ℝ) : ℂ) by push_cast; linear_combination (y : ℂ) * Complex.I_sq, ← Complex.ofReal_neg, neg_neg]
  push_cast; rfl

/-- pomozno -/
theorem siy (y : ℝ) : Complex.sin (I * y) = I * ((Real.exp y - Real.exp (-y)) / 2 : ℝ) := by
  rw [csin, show I * (I * y) = ((-y : ℝ) : ℂ) by push_cast; linear_combination (y : ℂ) * Complex.I_sq, ← Complex.ofReal_neg, neg_neg]
  push_cast; field_simp; rw [Complex.I_sq]; ring

/-- pomozno -/
theorem rast : Tendsto (fun y : ℝ => (Real.exp (-y) + Real.exp y) / 2) atTop atTop := by
  refine tendsto_atTop_mono (fun y => ?_) (Real.tendsto_exp_atTop.atTop_div_const two_pos)
  have := Real.exp_pos (-y)
  linarith

/-- pomozno -/
theorem neom (M : ℝ) : (∃ z : ℂ, M < ‖Complex.cos z‖) ∧ ∃ z : ℂ, M < ‖Complex.sin z‖ := by
  have h1 : ∀ y : ℝ, 0 ≤ y → y / 2 ≤ (Real.exp y - Real.exp (-y)) / 2 := fun y hy => by
    have := Real.add_one_le_exp y
    have := Real.exp_le_one_iff.mpr (neg_nonpos.mpr hy)
    linarith
  have h0 : 0 ≤ 2 * |M| + 1 := by positivity
  have h2 := h1 _ h0
  have hM := le_abs_self M
  refine ⟨⟨I * (2 * |M| + 1 : ℝ), ?_⟩, ⟨I * (2 * |M| + 1 : ℝ), ?_⟩⟩
  · rw [ciy, Complex.norm_real]
    have := Real.exp_pos (-(2 * |M| + 1))
    refine lt_of_lt_of_le ?_ (le_abs_self _)
    linarith
  · rw [siy, norm_mul, Complex.norm_I, one_mul, Complex.norm_real]
    refine lt_of_lt_of_le ?_ (le_abs_self _)
    linarith

/-- pomozno -/
theorem c2 (z : ℂ) : Complex.cos z = 2 ↔ cexp (I * z) = (2 + √3 : ℝ) ∨ cexp (I * z) = (2 - √3 : ℝ) := by
  have h := Complex.exp_ne_zero (I * z)
  have s : ((√3 : ℝ) : ℂ) ^ 2 = 3 := by exact_mod_cast Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 3)
  rw [ccos, Complex.exp_neg]
  have : (cexp (I * z) + (cexp (I * z))⁻¹) / 2 = 2 ↔ (cexp (I * z) - (2 + √3 : ℝ)) * (cexp (I * z) - (2 - √3 : ℝ)) = 0 := by
    push_cast
    constructor
    · intro e; field_simp at e; linear_combination e - s
    · intro e; field_simp; linear_combination e + s
  rw [this, mul_eq_zero, sub_eq_zero, sub_eq_zero]

/-- pomozno -/
theorem pr3 : (2 + √3) * (2 - √3) = 1 := by linear_combination -(Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 3))

/-- pomozno -/
theorem lm : Real.log (2 - √3) = -Real.log (2 + √3) := by
  rw [← Real.log_inv]; congr 1
  exact eq_inv_of_mul_eq_one_left (by linarith [pr3])

/-- pomozno -/
theorem rw0 {w : ℝ} (hw : 0 < w) (z : ℂ) : cexp (I * z) = w ↔ ∃ k : ℤ, z = 2 * k * π - I * Real.log w := by
  have h : cexp (Real.log w : ℂ) = w := by rw [← Complex.ofReal_exp, Real.exp_log hw]
  conv_lhs => rw [← h]
  rw [ena]
  refine exists_congr fun k => ⟨fun e => ?_, fun e => ?_⟩
  · linear_combination -I * e + z * Complex.I_sq - 2 * k * π * Complex.I_sq
  · rw [e]; linear_combination -(Real.log w : ℂ) * Complex.I_sq

/-- pomozno -/
theorem rc2 (z : ℂ) : Complex.cos z = 2 ↔ ∃ k : ℤ, z = 2 * k * π + I * Real.log (2 + √3) ∨ z = 2 * k * π - I * Real.log (2 + √3) := by
  have hs := s3
  rw [c2, rw0 (by linarith), rw0 (by linarith), lm, or_comm, ← exists_or]
  push_cast
  simp only [mul_neg, sub_neg_eq_add]

/-- pomozno -/
theorem c4 (x : ℝ) : Real.cos x ^ 4 = 3 / 8 + 1 / 2 * Real.cos (2 * x) + 1 / 8 * Real.cos (4 * x) := by
  rw [show 4 * x = 2 * (2 * x) by ring, Real.cos_two_mul (2 * x), Real.cos_two_mul x]; ring

/-- pomozno -/
theorem ec (x : ℝ) : (Real.cos x : ℂ) = (cexp (I * x) + cexp (-(I * x))) / 2 := by rw [Complex.ofReal_cos, ccos]

/-- pomozno -/
theorem int4 : ∫ x in (0 : ℝ)..(π / 2), Real.cos x ^ 4 = (3 * (π / 2) / 8 + Real.sin (2 * (π / 2)) / 4 + Real.sin (4 * (π / 2)) / 32) -
    (3 * 0 / 8 + Real.sin (2 * 0) / 4 + Real.sin (4 * 0) / 32) := by
  refine intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun x => 3 * x / 8 + Real.sin (2 * x) / 4 + Real.sin (4 * x) / 32) (fun x _ => ?_)
    ((by fun_prop : Continuous fun x : ℝ => Real.cos x ^ 4).intervalIntegrable _ _)
  have a := (((hasDerivAt_id x).const_mul 3).div_const 8).add ((((hasDerivAt_id x).const_mul 2).sin).div_const 4)
  have b := a.add ((((hasDerivAt_id x).const_mul 4).sin).div_const 32)
  refine b.congr_deriv ?_
  rw [c4]; simp only [id]; ring

/-- pomozno -/
theorem intv : ∫ x in (0 : ℝ)..(π / 2), Real.cos x ^ 4 = 3 * π / 16 := by
  rw [int4, show 2 * (π / 2) = π by ring, show 4 * (π / 2) = 2 * π by ring, Real.sin_pi, Real.sin_two_pi]; simp; ring

/-- pomozno -/
theorem lde (c : ℂ) (K : ℝ → ℂ) : (∀ t, HasDerivAt K (c * K t) t) ↔ ∀ t, K t = K 0 * cexp (c * t) := by
  have e : ∀ (a : ℂ) (t : ℝ), HasDerivAt (fun t : ℝ => cexp (a * t)) (a * cexp (a * t)) t := fun a t => by
    have := ((Complex.ofRealCLM.hasDerivAt (x := t)).const_mul a).cexp
    simpa [mul_comm] using this
  constructor
  · intro h t
    have d : ∀ t, HasDerivAt (fun t : ℝ => K t * cexp (-c * t)) 0 t := fun t => ((h t).mul (e (-c) t)).congr_deriv (by ring)
    have k := is_const_of_deriv_eq_zero (fun t => (d t).differentiableAt) (fun t => (d t).deriv) t 0
    simp only [Complex.ofReal_zero, mul_zero, Complex.exp_zero, mul_one] at k
    rw [← k, mul_assoc, ← Complex.exp_add]; simp
  · intro h t
    have := (e c t).const_mul (K 0)
    rw [show K = fun t : ℝ => K 0 * cexp (c * t) from funext h]
    exact this.congr_deriv (by ring)

/-! ## Razlaga -/

/-- Model prodaje; zapisan s kosinusom.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#model
besedilo: »$$P(t) = 50 + \operatorname{Re}\big(20\,e^{i\pi t/6}\big),$$« -/
theorem model (t : ℝ) : P t = 50 + (20 * cexp (I * π * t / 6)).re ∧ P t = 50 + 20 * Real.cos (π * t / 6) := ⟨rfl, Pc t⟩

/-- Realna eksponentna vrsta.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#realna-vrsta
besedilo: »$$e^{x} = \sum_{n=0}^{\infty} \frac{x^{n}}{n!}$$« -/
theorem realna_vrsta (x : ℝ) : HasSum (fun n : ℕ => x ^ n / n !) (Real.exp x) ∧ Real.exp x = ∑' n : ℕ, x ^ n / n ! :=
  ⟨vrr x, (vrr x).tsum_eq.symm⟩

/-- Vrsta absolutnih vrednosti ima vsoto e^|z|, zato vrsta konvergira absolutno.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#absolutna
besedilo: »Ker vrsta $\sum |z|^{n}/n!$ konvergira (njena vsota je $e^{|z|}$), vrsta $\sum z^{n}/n!$ konvergira absolutno.« -/
theorem absolutna (z : ℂ) : HasSum (fun n : ℕ => ‖z‖ ^ n / n !) (Real.exp ‖z‖) ∧ Summable fun n : ℕ => ‖z ^ n / (n ! : ℂ)‖ :=
  ⟨vrr _, (vra z).summable⟩

/-- Kompleksna eksponentna funkcija je vsota vrste.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#definicija
besedilo: »$$e^{z} = \exp z = \sum_{n=0}^{\infty} \frac{z^{n}}{n!}, \qquad z \in \mathbb{C}.$$« -/
theorem definicija (z : ℂ) : HasSum (fun n : ℕ => z ^ n / (n ! : ℂ)) (cexp z) ∧ cexp z = ∑' n : ℕ, z ^ n / (n ! : ℂ) :=
  ⟨vr z, (vr z).tsum_eq.symm⟩

/-- Na realni osi se ujema z realno eksponentno funkcijo.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#realna-os
besedilo: »Na realni osi se ujema s staro funkcijo« -/
theorem realna_os (x : ℝ) : cexp x = Real.exp x := (Complex.ofReal_exp x).symm

/-- Potence števila i imajo periodo 4.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#potence-i
besedilo: »Potence števila $i$ se ponavljajo s periodo $4$« -/
theorem potence_i (n : ℕ) : I ^ (n + 4) = I ^ n ∧ I ^ 0 = 1 ∧ I ^ 1 = I ∧ I ^ 2 = -1 ∧ I ^ 3 = -I := by
  refine ⟨?_, pow_zero _, pow_one _, Complex.I_sq, Complex.I_pow_three⟩
  rw [pow_add, Complex.I_pow_four, mul_one]

/-- pomozno -/
theorem razcep_pom (x : ℝ) : HasSum (fun n : ℕ => (-1) ^ n * x ^ (2 * n) / (2 * n)!) (Real.cos x) ∧
    HasSum (fun n : ℕ => (-1) ^ n * x ^ (2 * n + 1) / (2 * n + 1)!) (Real.sin x) := ⟨Real.hasSum_cos x, Real.hasSum_sin x⟩

/-- Sodi členi so realni, lihi imaginarni.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#razcep
besedilo: »$$e^{ix} = \Big(1 - \frac{x^{2}}{2!} + \frac{x^{4}}{4!} - \dots\Big)$$  $$\qquad + \, i\Big(x - \frac{x^{3}}{3!} + \frac{x^{5}}{5!} - \dots\Big).$$« -/
theorem razcep (x : ℝ) : cexp (I * x) = ((∑' n : ℕ, (-1) ^ n * x ^ (2 * n) / (2 * n)! : ℝ) : ℂ) +
      I * ((∑' n : ℕ, (-1) ^ n * x ^ (2 * n + 1) / (2 * n + 1)! : ℝ) : ℂ) ∧
    (∀ n : ℕ, (I * x) ^ (2 * n) / ((2 * n)! : ℂ) = (((-1) ^ n * x ^ (2 * n) / (2 * n)! : ℝ) : ℂ)) ∧
    ∀ n : ℕ, (I * x) ^ (2 * n + 1) / ((2 * n + 1)! : ℂ) = I * (((-1) ^ n * x ^ (2 * n + 1) / (2 * n + 1)! : ℝ) : ℂ) := by
  refine ⟨by rw [(razcep_pom x).1.tsum_eq, (razcep_pom x).2.tsum_eq, eu], fun n => ?_, fun n => ?_⟩
  · rw [mul_pow, pow_mul I, Complex.I_sq]; push_cast; rfl
  · rw [mul_pow, pow_succ I, pow_mul I, Complex.I_sq]; push_cast; ring

/-- Eulerjeva formula.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#euler
besedilo: »$$e^{ix} = \cos x + i \sin x, \qquad x \in \mathbb{R}.$$« -/
theorem euler (x : ℝ) : cexp (I * x) = Real.cos x + I * Real.sin x := eu x

/-- Absolutna vrednost e^{ix} je 1.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#kroznica
besedilo: »Njegova absolutna vrednost je vedno $|e^{ix}| = \sqrt{\cos^{2}x + \sin^{2}x} = 1$.« -/
theorem kroznica (x : ℝ) : ‖cexp (I * x)‖ = √(Real.cos x ^ 2 + Real.sin x ^ 2) ∧ √(Real.cos x ^ 2 + Real.sin x ^ 2) = 1 := by
  rw [Real.cos_sq_add_sin_sq, Real.sqrt_one]; exact ⟨n1 x, rfl⟩

/-- Tabela točk na krožnici: x = 3π/2.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#krog-tri-cetrt
besedilo: »| $3\pi/2$ | $-i$ |« -/
theorem krog_tri_cetrt : cexp (I * ((3 * π / 2 : ℝ) : ℂ)) = -I := by
  rw [eu]
  rw [show 3 * π / 2 = π / 2 + π by ring, Real.cos_add_pi, Real.sin_add_pi, Real.cos_pi_div_two, Real.sin_pi_div_two]
  push_cast; ring

/-- Tabela točk na krožnici: x = 2π.
besedilo-kratko: cela vrstica tabele vrednosti
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#krog-cel
besedilo: »| $2\pi$ | $1$ |« -/
theorem krog_cel : cexp (I * ((2 * π : ℝ) : ℂ)) = 1 := by
  rw [eu]
  rw [Real.cos_two_pi, Real.sin_two_pi]
  push_cast; ring

/-- Julij: t = 6.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#premisli-julij
besedilo: »takrat kot $\pi$ in $e^{i\pi} = -1$. Prodaja je $P(6) = 50 + 20 \cdot (-1) = 30$ tisoč evrov, torej pod $50$, ne nad.« -/
theorem premisli_julij : π * 6 / 6 = π ∧ cexp (I * π) = -1 ∧ P 6 = 50 + 20 * (-1) ∧ (50 + 20 * (-1) : ℝ) = 30 ∧ P 6 < 50 := by
  have : P 6 = 50 + 20 * (-1) := by rw [Pc, show π * 6 / 6 = π by ring, Real.cos_pi]
  exact ⟨by ring, epi, this, by norm_num, by rw [this]; norm_num⟩

/-- Adicijski izrek.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#adicijski
besedilo: »Za eksponentno funkcijo velja adicijski izrek $e^{z+w} = e^{z}e^{w}$ za vse $z, w \in \mathbb{C}$.« -/
theorem adicijski (z w : ℂ) : cexp (z + w) = cexp z * cexp w := Complex.exp_add z w

/-- Splošen eksponent.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#kartezicno
besedilo: »$$e^{x+iy} = e^{x}\,(\cos y + i \sin y).$$« -/
theorem kartezicno (x y : ℝ) : cexp (x + I * y) = Real.exp x * (Real.cos y + I * Real.sin y) := kart x y

/-- Velikost in smer.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#velikost-smer
besedilo: »Realni del eksponenta določa **velikost**, $|e^{z}| = e^{\operatorname{Re} z}$. Imaginarni del določa **smer**: kot števila $e^{z}$ je $\operatorname{Im} z$.« -/
theorem velikost_smer (z : ℂ) : ‖cexp z‖ = Real.exp z.re ∧ Kot z.im (cexp z) := by
  refine ⟨Complex.norm_exp z, ?_⟩
  unfold Kot; rw [Complex.norm_exp]; exact kart' z

/-- e^z ni nikoli 0.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#ni-nic
besedilo: »$e^{z} \neq 0$ za vsak $z$, ker je $e^{x} > 0$.« -/
theorem ni_nic (z : ℂ) : cexp z ≠ 0 ∧ ∀ x : ℝ, 0 < Real.exp x := ⟨Complex.exp_ne_zero z, Real.exp_pos⟩

/-- Perioda 2πi in neinjektivnost.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#perioda
besedilo: »$e^{z + 2\pi i} = e^{z}$: funkcija je **periodična s periodo $2\pi i$**, zato ni injektivna.« -/
theorem perioda : (∀ z, cexp (z + 2 * π * I) = cexp z) ∧ ¬ Function.Injective Complex.exp := by
  refine ⟨per, fun h => ?_⟩
  have h1 := h ((per 0).trans rfl)
  rw [zero_add] at h1
  exact Complex.two_pi_I_ne_zero h1

/-- Rešitve enačbe e^z = 1.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#enacba-ena
besedilo: »Iz $e^{x}(\cos y + i\sin y) = 1$ sledi $e^{x} = 1$ in kot $y$ je večkratnik $2\pi$. Rešitve so $z = 2k\pi i$, $k \in \mathbb{Z}$. Na realni osi je bila rešitev le $z = 0$.« -/
theorem enacba_ena : (∀ x y : ℝ, (Real.exp x : ℂ) * (Real.cos y + I * Real.sin y) = 1 ↔ Real.exp x = 1 ∧ ∃ k : ℤ, y = k * (2 * π)) ∧
    (∀ z, cexp z = 1 ↔ ∃ k : ℤ, z = 2 * k * π * I) ∧ ∀ x : ℝ, cexp x = 1 ↔ x = 0 := by
  refine ⟨fun x y => ?_, en, fun x => ?_⟩
  · constructor
    · intro h
      have h1 := congrArg norm h
      rw [norm_mul, n2, mul_one, Complex.norm_real, Real.norm_of_nonneg (Real.exp_pos x).le, norm_one] at h1
      refine ⟨h1, ?_⟩
      rw [h1, Complex.ofReal_one, one_mul, ← eu, en] at h
      obtain ⟨k, hk⟩ := h
      refine ⟨k, ?_⟩
      have h2 : ((y : ℝ) : ℂ) = ((k * (2 * π) : ℝ) : ℂ) := by
        push_cast; linear_combination -I * hk + (y - 2 * k * π) * Complex.I_sq
      exact_mod_cast h2
    · rintro ⟨h1, k, rfl⟩
      rw [h1, Real.cos_int_mul_two_pi, ← Real.sin_periodic.sub_int_mul_eq k]; simp
  · rw [← Complex.ofReal_exp, Complex.ofReal_eq_one, Real.exp_eq_one_iff]

/-- Kosinus in sinus kompleksnega števila: Mathlibova `Complex.cos` in `Complex.sin` sta natanko ti formuli.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#kompleksni-cos-sin
besedilo: »$$\cos z = \frac{e^{iz} + e^{-iz}}{2}, \qquad \sin z = \frac{e^{iz} - e^{-iz}}{2i}.$$« -/
theorem kompleksni_cos_sin (z : ℂ) : Complex.cos z = (cexp (I * z) + cexp (-(I * z))) / 2 ∧ Complex.sin z = (cexp (I * z) - cexp (-(I * z))) / (2 * I) :=
  ⟨ccos z, csin z⟩

/-- pomozno -/
theorem ci1 : Complex.cos I = ((Real.exp (-1) + Real.exp 1) / 2 : ℝ) := by simpa using ciy 1

/-- Ujemanje s Taylorjevima vrstama; kosinus ni omejen.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#cos-ni-omejen
besedilo: »Ujemata se s Taylorjevima vrstama. Pozor: kompleksni kosinus ni omejen: že $\cos i = \dfrac{e^{-1} + e}{2} \approx 1{,}543$ je večji od $1$, $\cos(iy) = \dfrac{e^{-y} + e^{y}}{2}$ pa z $y$ raste čez vse meje.« -/
theorem cos_ni_omejen : (∀ z : ℂ, HasSum (fun n : ℕ => (-1) ^ n * z ^ (2 * n) / ((2 * n)! : ℂ)) (Complex.cos z) ∧
      HasSum (fun n : ℕ => (-1) ^ n * z ^ (2 * n + 1) / ((2 * n + 1)! : ℂ)) (Complex.sin z)) ∧ (¬ ∃ M : ℝ, ∀ z, ‖Complex.cos z‖ ≤ M) ∧
    Complex.cos I = ((Real.exp (-1) + Real.exp 1) / 2 : ℝ) ∧ |(Real.exp (-1) + Real.exp 1) / 2 - 1.543| < 0.0005 ∧ 1 < (Real.exp (-1) + Real.exp 1) / 2 ∧
    (∀ y : ℝ, Complex.cos (I * y) = ((Real.exp (-y) + Real.exp y) / 2 : ℝ)) ∧ Tendsto (fun y : ℝ => (Real.exp (-y) + Real.exp y) / 2) atTop atTop := by
  have h := em
  have h1 := Real.exp_one_gt_d9
  have h2 := Real.exp_one_lt_d9
  rw [abs_lt] at h
  refine ⟨fun z => ⟨Complex.hasSum_cos z, Complex.hasSum_sin z⟩, ?_, ci1, ?_, by linarith, ciy, rast⟩
  · rintro ⟨M, hM⟩
    obtain ⟨z, hz⟩ := (neom M).1
    exact absurd (hM z) (not_le.mpr hz)
  · rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem neskonc (z : ℂ) (hz : z ≠ 0) : {w : ℂ | cexp w = z}.Infinite := by
  refine Set.infinite_of_injective_forall_mem (f := fun k : ℤ => (Real.log ‖z‖ + I * (z.arg + 2 * k * π) : ℂ)) (fun a b h => ?_) fun k => (lg hz (kotarg z) _).mpr ⟨k, rfl⟩
  have h1 : (a : ℂ) = b := by
    have h2 : (2 * π * I) * (a - b : ℂ) = 0 := by linear_combination h
    exact sub_eq_zero.mp ((mul_eq_zero.mp h2).resolve_left Complex.two_pi_I_ne_zero)
  exact_mod_cast h1

/-- pomozno -/
theorem veja (z : ℂ) (hz : z ≠ 0) : ∃! w : ℂ, cexp w = z ∧ -π < w.im ∧ w.im ≤ π :=
  ⟨Complex.log z, ⟨Complex.exp_log hz, Complex.neg_pi_lt_log_im z, Complex.log_im_le_pi z⟩, fun w ⟨h1, h2, h3⟩ => by
    rw [← h1, Complex.log_exp h2 h3]⟩

/-- Vsi logaritmi števila z ≠ 0; veja s kotom v (−π, π].
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#logaritem
besedilo: »**Logaritem.** Ker $\exp$ ni injektiven, ima enačba $e^{w} = z$ za $z \neq 0$ neskončno rešitev: $w = \ln|z| + i(\varphi + 2k\pi)$, kjer je $\varphi$ kot števila $z$. Kompleksni logaritem je zato večličen: vsako $z \neq 0$ ima neskončno logaritmov. Za računanje izberemo eno vejo (en izbor $k$), običajno tisto s $\varphi \in (-\pi, \pi]$.« -/
theorem logaritem (z : ℂ) (hz : z ≠ 0) : ¬ Function.Injective Complex.exp ∧
    (∀ u : ℝ, Kot u z → ∀ w, cexp w = z ↔ ∃ k : ℤ, w = Real.log ‖z‖ + I * (u + 2 * k * π)) ∧
    {w : ℂ | cexp w = z}.Infinite ∧ (∃ u, Kot u z ∧ -π < u ∧ u ≤ π) ∧ ∃! w : ℂ, cexp w = z ∧ -π < w.im ∧ w.im ≤ π :=
  ⟨perioda.2, fun _ h => lg hz h, neskonc z hz, ⟨z.arg, kotarg z, Complex.neg_pi_lt_arg z, Complex.arg_le_pi z⟩, veja z hz⟩

example := logaritem 1 one_ne_zero
example := (logaritem 1 one_ne_zero).2.1 0 (by simp [Kot])

/-! ## Primeri -/

/-- Formula primera 1.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#formula-1
besedilo: »$e^{x+iy} = e^{x}(\cos y + i\sin y)$« -/
theorem formula_1 (x y : ℝ) : cexp (x + I * y) = Real.exp x * (Real.cos y + I * Real.sin y) := kart x y

/-- pomozno -/
theorem z1 : cexp (I * π / 3) = Real.cos (π / 3) + I * Real.sin (π / 3) := by
  have := eu (π / 3)
  push_cast at this ⊢
  rw [mul_div_assoc, this]

/-- pomozno -/
theorem z1' : cexp (I * π / 3) = ((1 / 2 : ℝ) : ℂ) + ((√3 / 2 : ℝ) : ℂ) * I := by
  rw [z1, Real.cos_pi_div_three, Real.sin_pi_div_three, mul_comm I]

/-- pomozno -/
theorem z2 : cexp (2 + I * π / 2) = Real.exp 2 * I := by rw [Complex.exp_add, epi2, Complex.ofReal_exp]; norm_num

/-- pomozno -/
theorem z3 : cexp (Real.log 2 + I * π / 4) = 2 * (((√2 / 2 : ℝ) : ℂ) + ((√2 / 2 : ℝ) : ℂ) * I) := by
  have := kart (Real.log 2) (π / 4)
  rw [Real.exp_log two_pos, Real.cos_pi_div_four, Real.sin_pi_div_four] at this
  rw [show I * π / 4 = I * ((π / 4 : ℝ) : ℂ) by push_cast; ring, this]; push_cast; ring

/-- pomozno -/
theorem z3' : cexp (Real.log 2 + I * π / 4) = √2 + √2 * I := by rw [z3]; push_cast; ring

/-- Primer 1, z₁.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#primer-1-1
besedilo: »Pri $z_1$ je $x = 0$, zato je $e^{i\pi/3} = \cos\frac{\pi}{3} + i\sin\frac{\pi}{3} = \frac12 + \frac{\sqrt3}{2}i \approx 0{,}5 + 0{,}866i$.« -/
theorem primer_1_1 : cexp (I * π / 3) = Real.cos (π / 3) + I * Real.sin (π / 3) ∧
    (Real.cos (π / 3) + I * Real.sin (π / 3) : ℂ) = ((1 / 2 : ℝ) : ℂ) + ((√3 / 2 : ℝ) : ℂ) * I ∧ (1 / 2 : ℝ) = 0.5 ∧ |√3 / 2 - 0.866| < 0.0005 := by
  have h := s3
  exact ⟨z1, z1.symm.trans z1', by norm_num, by rw [abs_lt]; constructor <;> linarith⟩

/-- Primer 1, z₂.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#primer-1-2
besedilo: »Pri $z_2$ je $\cos\frac{\pi}{2} = 0$ in $\sin\frac{\pi}{2} = 1$, zato je $e^{2+i\pi/2} = e^{2}\,i \approx 7{,}389\,i$. Število leži na imaginarni osi« -/
theorem primer_1_2 : Real.cos (π / 2) = 0 ∧ Real.sin (π / 2) = 1 ∧ cexp (2 + I * π / 2) = Real.exp 2 * I ∧ |Real.exp 2 - 7.389| < 0.0005 ∧
    (cexp (2 + I * π / 2)).re = 0 :=
  ⟨Real.cos_pi_div_two, Real.sin_pi_div_two, z2, e2, by rw [z2, Complex.re_ofReal_mul, Complex.I_re, mul_zero]⟩

/-- Primer 1, z₃.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#primer-1-3
besedilo: »Pri $z_3$ je $e^{\ln 2} = 2$, torej $e^{z_3} = 2\big(\frac{\sqrt2}{2} + \frac{\sqrt2}{2}i\big) = \sqrt2 + \sqrt2\,i \approx 1{,}414 + 1{,}414i$.« -/
theorem primer_1_3 : Real.exp (Real.log 2) = 2 ∧ cexp (Real.log 2 + I * π / 4) = 2 * (((√2 / 2 : ℝ) : ℂ) + ((√2 / 2 : ℝ) : ℂ) * I) ∧
    cexp (Real.log 2 + I * π / 4) = √2 + √2 * I ∧ |√2 - 1.414| < 0.0005 := by
  have h := s2
  exact ⟨Real.exp_log two_pos, z3, z3', by rw [abs_lt]; constructor <;> linarith⟩

/-- Primer 1, odgovor.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#primer-1-4
besedilo: »Odgovor: $e^{i\pi/3} \approx 0{,}5 + 0{,}866i$, $e^{2+i\pi/2} = e^{2} i$, $e^{\ln 2 + i\pi/4} = \sqrt2 + \sqrt2\,i$.« -/
theorem primer_1_4 : (cexp (I * π / 3)).re = 0.5 ∧ |(cexp (I * π / 3)).im - 0.866| < 0.0005 ∧ cexp (2 + I * π / 2) = Real.exp 2 * I ∧
    cexp (Real.log 2 + I * π / 4) = √2 + √2 * I := by
  refine ⟨?_, ?_, z2, z3'⟩
  · rw [z1', Complex.add_re, Complex.re_ofReal_mul, Complex.ofReal_re, Complex.I_re]; norm_num
  · rw [z1', Complex.add_im, Complex.im_ofReal_mul, Complex.ofReal_im, Complex.I_im, zero_add, mul_one]; exact primer_1_1.2.2.2

/-- Formuli primera 2.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#formula-2
besedilo: »$e^{ix} = \cos x + i\sin x$ in $e^{z+w} = e^{z}e^{w}$« -/
theorem formula_2 : (∀ x : ℝ, cexp (I * x) = Real.cos x + I * Real.sin x) ∧ ∀ z w : ℂ, cexp (z + w) = cexp z * cexp w := ⟨eu, Complex.exp_add⟩

/-- Primer 2, podatek.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#primer-2-podatek
besedilo: »$a, b \in \mathbb{R}$; velja $e^{i(a+b)} = e^{ia}e^{ib}$« -/
theorem primer_2_podatek (a b : ℝ) : cexp (I * (a + b)) = cexp (I * a) * cexp (I * b) := by rw [mul_add, Complex.exp_add]

/-- Primer 2, leva stran.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#primer-2-1
besedilo: »Leva stran: $e^{i(a+b)} = \cos(a+b) + i\sin(a+b)$.« -/
theorem primer_2_1 (a b : ℝ) : cexp (I * (a + b)) = Real.cos (a + b) + I * Real.sin (a + b) := by exact_mod_cast eu (a + b)

/-- pomozno -/
theorem zm (c s c' s' : ℂ) : (c + I * s) * (c' + I * s') = (c * c' - s * s') + I * (s * c' + c * s') := by
  linear_combination s * s' * Complex.I_sq

/-- Primer 2, desna stran (zmnožek je izračunan v naslednjem izreku).
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#primer-2-2
besedilo: »Desna stran: $(\cos a + i\sin a)(\cos b + i\sin b)$. Zmnožimo in upoštevamo $i^{2} = -1$:« -/
theorem primer_2_2 (a b : ℝ) : cexp (I * a) * cexp (I * b) = (Real.cos a + I * Real.sin a) * (Real.cos b + I * Real.sin b) ∧ I ^ 2 = -1 ∧
    (Real.cos a + I * Real.sin a : ℂ) * (Real.cos b + I * Real.sin b) =
      Real.cos a * Real.cos b + I * Real.cos a * Real.sin b + I * Real.sin a * Real.cos b + I ^ 2 * Real.sin a * Real.sin b :=
  ⟨by rw [eu, eu], Complex.I_sq, by ring⟩

/-- Primer 2, zmnožek.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#primer-2-2-b
besedilo: »$= (\cos a\cos b - \sin a\sin b) + i(\sin a\cos b + \cos a\sin b)$.« -/
theorem primer_2_2_b (a b : ℝ) : (Real.cos a + I * Real.sin a : ℂ) * (Real.cos b + I * Real.sin b) =
    (Real.cos a * Real.cos b - Real.sin a * Real.sin b) + I * (Real.sin a * Real.cos b + Real.cos a * Real.sin b) := zm _ _ _ _

/-- Primer 2, enakost realnih in imaginarnih delov.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#primer-2-3
besedilo: »Kompleksni števili sta enaki natanko tedaj, ko se ujemata realna in imaginarna dela« -/
theorem primer_2_3 (z w : ℂ) : z = w ↔ z.re = w.re ∧ z.im = w.im := Complex.ext_iff

/-- Primer 2, adicijski izrek za kosinus (iz realnega dela).
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#primer-2-3-b
besedilo: »$\cos(a+b) = \cos a\cos b - \sin a\sin b$.« -/
theorem primer_2_3_b (a b : ℝ) : Real.cos (a + b) = Real.cos a * Real.cos b - Real.sin a * Real.sin b := by
  have h := (primer_2_1 a b).symm.trans ((primer_2_podatek a b).trans ((primer_2_2 a b).1.trans (primer_2_2_b a b)))
  have := congrArg Complex.re h
  simpa only [← Complex.ofReal_mul, ← Complex.ofReal_sub, ← Complex.ofReal_add, Complex.add_re, Complex.ofReal_re, Complex.I_mul_re, Complex.ofReal_im,
    neg_zero, add_zero] using this

/-- Formula primera 3.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#formula-3
besedilo: »$\operatorname{Re}\big(e^{iy}\big) = \cos y$, zato $P(t) = 50 + 20\cos\dfrac{\pi t}{6}$« -/
theorem formula_3 : (∀ y : ℝ, (cexp (I * y)).re = Real.cos y) ∧ ∀ t, P t = 50 + 20 * Real.cos (π * t / 6) := by
  refine ⟨fun y => ?_, Pc⟩
  rw [eu, Complex.add_re, Complex.ofReal_re, Complex.I_mul_re, Complex.ofReal_im]; ring

/-- Primer 3, model.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#primer-3-1
besedilo: »Z Eulerjevo formulo zapišemo model brez kompleksnih števil: $P(t) = 50 + 20\cos\frac{\pi t}{6}$.« -/
theorem primer_3_1 (t : ℝ) : P t = 50 + 20 * Real.cos (π * t / 6) := Pc t

/-- pomozno -/
theorem P4 : P 4 = 40 := by rw [Pc, show π * 4 / 6 = 2 * π / 3 by ring, c23]; norm_num

/-- pomozno -/
theorem P6 : P 6 = 30 := by rw [premisli_julij.2.2.1]; norm_num

/-- Primer 3, maj.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#primer-3-2
besedilo: »Maj: $\frac{\pi \cdot 4}{6} = \frac{2\pi}{3}$ in $\cos\frac{2\pi}{3} = -\frac12$. Torej $P(4) = 50 + 20 \cdot (-0{,}5) = 40$.« -/
theorem primer_3_2 : π * 4 / 6 = 2 * π / 3 ∧ Real.cos (2 * π / 3) = -(1 / 2) ∧ P 4 = 50 + 20 * (-0.5) ∧ P 4 = 40 :=
  ⟨by ring, by rw [c23]; ring, by rw [P4]; norm_num, P4⟩

/-- pomozno -/
theorem cm1 (t : ℝ) (h0 : 0 ≤ t) (h1 : t < 12) : Real.cos (π * t / 6) = -1 ↔ t = 6 := by
  have hp := Real.pi_pos
  constructor
  · intro h
    have h2 : Real.cos (π * t / 6 - π) = 1 := by rw [Real.cos_sub_pi, h]; norm_num
    have h3 := (Real.cos_eq_one_iff_of_lt_of_lt (by nlinarith) (by nlinarith)).mp h2
    have h4 : π * (t - 6) = 0 := by linarith
    linarith [(mul_eq_zero.mp h4).resolve_left hp.ne']
  · rintro rfl; rw [show π * 6 / 6 = π by ring, Real.cos_pi]

/-- Primer 3, najmanjša vrednost: med 0 in 12 meseci le pri t = 6.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#primer-3-3
besedilo: »Najmanjšo vrednost dobimo, ko je kosinus enak $-1$, torej ko je točka $e^{i\pi t/6}$ na levem koncu krožnice: $\frac{\pi t}{6} = \pi$, $t = 6$.« -/
theorem primer_3_3 : (∀ t, 30 ≤ P t) ∧ (∀ t, P t = 30 ↔ Real.cos (π * t / 6) = -1) ∧ (∀ t : ℝ, cexp (I * π * t / 6) = -1 ↔ Real.cos (π * t / 6) = -1) ∧
    (∀ t : ℝ, 0 ≤ t → t < 12 → (Real.cos (π * t / 6) = -1 ↔ t = 6)) ∧ ∀ t : ℝ, π * t / 6 = π ↔ t = 6 := by
  have hp := Real.pi_pos
  refine ⟨fun t => ?_, fun t => ?_, fun t => ?_, cm1, fun t => ⟨fun h => ?_, fun h => by rw [h]; ring⟩⟩
  · rw [Pc]; linarith [Real.neg_one_le_cos (π * t / 6)]
  · rw [Pc]; constructor <;> intro h <;> linarith
  · have h := eu (π * t / 6)
    rw [show I * π * t / 6 = I * ((π * t / 6 : ℝ) : ℂ) by push_cast; ring, h]
    constructor
    · intro e
      have := congrArg Complex.re e
      simpa only [Complex.add_re, Complex.ofReal_re, Complex.I_mul_re, Complex.ofReal_im, neg_zero, add_zero, Complex.neg_re, Complex.one_re] using this
    · intro e
      have : Real.sin (π * t / 6) = 0 := by
        have := Real.sin_sq_add_cos_sq (π * t / 6)
        rw [e] at this; nlinarith
      rw [e, this]; simp
  · have : π * (t - 6) = 0 := by linarith
    linarith [(mul_eq_zero.mp this).resolve_left hp.ne']

example := primer_3_3.2.2.2.1 6 (by norm_num) (by norm_num)

/-- Primer 3, najmanjša prodaja.
besedilo-kratko: vrstica je cel račun
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#primer-3-4
besedilo: »$P(6) = 50 - 20 = 30$.« -/
theorem primer_3_4 : P 6 = 50 - 20 ∧ (50 - 20 : ℝ) = 30 := ⟨by rw [P6]; norm_num, by norm_num⟩

/-- Primer 3, odgovor (januar je t = 0, maj 4, julij 6; meseci 0–11).
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#primer-3-5
besedilo: »Odgovor: v maju Nina pričakuje $40$ tisoč €, najmanj pa v juliju, $30$ tisoč €.« -/
theorem primer_3_5 : P 4 = 40 ∧ P 6 = 30 ∧ ∀ m : ℕ, m < 12 → m ≠ 6 → 30 < P m := by
  refine ⟨P4, P6, fun m hm h => lt_of_le_of_ne (primer_3_3.1 m) fun e => h ?_⟩
  exact_mod_cast (cm1 m (by positivity) (by exact_mod_cast hm)).mp ((primer_3_3.2.1 m).mp e.symm)

example := primer_3_5.2.2 0 (by norm_num) (by norm_num)

/-- Formula primera 4.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#formula-4
besedilo: »$|e^{z}| = e^{x}$, kot števila $e^{z}$ je $y$« -/
theorem formula_4 (x y : ℝ) : ‖cexp (x + I * y)‖ = Real.exp x ∧ Kot y (cexp (x + I * y)) := by
  have h : ‖cexp (x + I * y)‖ = Real.exp x := by rw [Complex.norm_exp]; simp
  exact ⟨h, by unfold Kot; rw [h]; exact kart x y⟩

/-- Primer 4, absolutna vrednost.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#primer-4-1
besedilo: »Absolutni vrednosti se morata ujemati: $e^{x} = |-2| = 2$, torej $x = \ln 2$.« -/
theorem primer_4_1 (x y : ℝ) (h : cexp (x + I * y) = -2) : Real.exp x = ‖(-2 : ℂ)‖ ∧ ‖(-2 : ℂ)‖ = 2 ∧ x = Real.log 2 := by
  have e : ‖(-2 : ℂ)‖ = 2 := by simp
  have : Real.exp x = 2 := by rw [← (formula_4 x y).1, h, e]
  exact ⟨by rw [this, e], e, by rw [← this, Real.log_exp]⟩

/-- pomozno -/
theorem km2 : Kot π (-2) := by unfold Kot; simp

/-- pomozno -/
theorem rm2 (z : ℂ) : cexp z = -2 ↔ ∃ k : ℤ, z = Real.log 2 + I * (2 * k + 1) * π := by
  rw [lg (by norm_num) km2]
  refine exists_congr fun k => ?_
  rw [show ‖(-2 : ℂ)‖ = 2 by simp, show I * (π + 2 * k * π) = I * (2 * k + 1) * (π : ℂ) by ring]

example := primer_4_1 (Real.log 2) π (by rw [kart, Real.exp_log two_pos]; simp)

/-- Primer 4, kot števila −2.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#primer-4-2
besedilo: »Število $-2$ leži na negativni realni osi, njegov kot je $\pi$.« -/
theorem primer_4_2 : (-2 : ℂ).im = 0 ∧ (-2 : ℂ).re < 0 ∧ Kot π (-2) := ⟨by simp, by simp, km2⟩

/-- Primer 4, vse rešitve.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#primer-4-3
besedilo: »Kot je določen do večkratnika $2\pi$: $y = \pi + 2k\pi$. Rešitve so $z = \ln 2 + i(2k+1)\pi$, $k \in \mathbb{Z}$, na primer $\ln 2 + i\pi \approx 0{,}693 + 3{,}142i$.« -/
theorem primer_4_3 : (∀ y : ℝ, Kot y (-2) ↔ ∃ k : ℤ, y = π + 2 * k * π) ∧ (∀ z, cexp z = -2 ↔ ∃ k : ℤ, z = Real.log 2 + I * (2 * k + 1) * π) ∧
    cexp (Real.log 2 + I * π) = -2 ∧ |Real.log 2 - 0.693| < 0.0005 ∧ |π - 3.142| < 0.0005 := by
  refine ⟨fun y => ?_, rm2, (rm2 _).mpr ⟨0, by simp⟩, ?_, ?_⟩
  · have h1 : Kot y (-2) ↔ cexp (Real.log 2 + I * y) = -2 := by
      unfold Kot; rw [kart, Real.exp_log two_pos, show ‖(-2 : ℂ)‖ = 2 by simp, eq_comm]
    rw [h1, rm2]
    refine exists_congr fun k => ⟨fun e => ?_, fun e => by rw [e]; push_cast; ring⟩
    have : ((y : ℝ) : ℂ) = ((π + 2 * k * π : ℝ) : ℂ) := by
      push_cast; linear_combination -I * e + (y - (2 * k + 1) * π) * Complex.I_sq
    exact_mod_cast this
  · have h1 := Real.log_two_gt_d9
    have h2 := Real.log_two_lt_d9
    rw [abs_lt]; constructor <;> linarith
  · have h1 := Real.pi_gt_d4
    have h2 := Real.pi_lt_d4
    rw [abs_lt]; constructor <;> linarith

/-! ## Pogoste napake in povzetek -/

/-- Pozitivnost velja le za realne z.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#napaka-pozitiven
besedilo: »To velja le za realne $z$. Ninin primer: $e^{i\pi} = -1$. Pri kompleksnem eksponentu je pozitivna le absolutna vrednost $|e^{z}| = e^{\operatorname{Re} z}$.« -/
theorem napaka_pozitiven : (∀ x : ℝ, 0 < Real.exp x ∧ cexp x = Real.exp x) ∧ cexp (I * π) = -1 ∧ ∀ z, ‖cexp z‖ = Real.exp z.re ∧ 0 < ‖cexp z‖ :=
  ⟨fun x => ⟨Real.exp_pos x, (Complex.ofReal_exp x).symm⟩, epi, fun z => ⟨Complex.norm_exp z, norm_pos_iff.mpr (Complex.exp_ne_zero z)⟩⟩

/-- Pravilo je produkt, ne vsota.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#napaka-vsota
besedilo: »Pravilno je $e^{x+iy} = e^{x}e^{iy}$.« -/
theorem napaka_vsota : (∀ x y : ℝ, cexp (x + I * y) = cexp x * cexp (I * y)) ∧ ∃ x y : ℝ, cexp (x + I * y) ≠ cexp x + cexp (I * y) :=
  ⟨fun x y => Complex.exp_add _ _, 0, 0, by simp⟩

/-- e^{90 i} ni i.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#napaka-stopinje
besedilo: »$e^{i\cdot 90}$ ni $i$; pravilno je $e^{i\pi/2} = i$.« -/
theorem napaka_stopinje : cexp (I * 90) ≠ I ∧ cexp (I * π / 2) = I := by
  refine ⟨fun h => ?_, epi2⟩
  have h := h.trans epi2.symm
  rw [ena] at h
  obtain ⟨k, hk⟩ := h
  have h1 : ((90 : ℝ) : ℂ) = ((π / 2 + 2 * k * π : ℝ) : ℂ) := by
    push_cast; linear_combination -I * hk + (90 - π / 2 - 2 * k * π) * Complex.I_sq
  have h2 : (90 : ℝ) = π / 2 + 2 * k * π := by exact_mod_cast h1
  have p1 := Real.pi_gt_d4
  have p2 := Real.pi_lt_d4
  rcases le_or_gt k 14 with hk | hk
  · have : (k : ℝ) ≤ 14 := by exact_mod_cast hk
    nlinarith [mul_le_mul_of_nonneg_right this Real.pi_pos.le, h2]
  · have : (15 : ℝ) ≤ k := by exact_mod_cast hk
    nlinarith

/-- Velikost določa le realni del.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#napaka-velikost
besedilo: »Velikost določa le realni del. Na primer $|e^{3i}| = 1$, ne $e^{3}$.« -/
theorem napaka_velikost : (∀ z, ‖cexp z‖ = Real.exp z.re) ∧ ‖cexp (3 * I)‖ = 1 ∧ ‖cexp (3 * I)‖ ≠ Real.exp 3 := by
  have h : ‖cexp (3 * I)‖ = 1 := by rw [Complex.norm_exp]; simp
  refine ⟨Complex.norm_exp, h, ?_⟩
  rw [h]; exact (Real.one_lt_exp_iff.mpr (by norm_num)).ne

/-- Neskončno rešitev enačbe e^z = w.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#napaka-ena-resitev
besedilo: »**Ena rešitev enačbe $e^{z} = w$ ($w \neq 0$).** Ker je $\exp$ periodičen s periodo $2\pi i$, je rešitev neskončno, vse se razlikujejo za $2k\pi i$.« -/
theorem napaka_ena_resitev (w : ℂ) (hw : w ≠ 0) : (∀ z, cexp (z + 2 * π * I) = cexp z) ∧ {z : ℂ | cexp z = w}.Infinite ∧
    ∀ z z' : ℂ, cexp z = w → (cexp z' = w ↔ ∃ k : ℤ, z' - z = 2 * k * π * I) :=
  ⟨per, neskonc w hw, fun z z' h => by rw [← h]; exact ena z' z⟩

example := (napaka_ena_resitev 1 one_ne_zero).2.2 0 0 Complex.exp_zero

/-- Povzetek 1.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#povzetek-1
besedilo: »Kompleksno eksponentno funkcijo definiramo z vrsto $e^{z} = \sum z^{n}/n!$, ki konvergira za vse $z \in \mathbb{C}$.« -/
theorem povzetek_1 (z : ℂ) : Summable (fun n : ℕ => z ^ n / (n ! : ℂ)) ∧ cexp z = ∑' n : ℕ, z ^ n / (n ! : ℂ) := ⟨(vr z).summable, (vr z).tsum_eq.symm⟩

/-- Povzetek 2.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#povzetek-2
besedilo: »Eulerjeva formula: $e^{ix} = \cos x + i\sin x$; točka $e^{ix}$ leži na enotski krožnici pod kotom $x$ (radiani). Posebej $e^{i\pi} = -1$.« -/
theorem povzetek_2 : (∀ x : ℝ, cexp (I * x) = Real.cos x + I * Real.sin x ∧ ‖cexp (I * x)‖ = 1 ∧ Kot x (cexp (I * x))) ∧ cexp (I * π) = -1 :=
  ⟨fun x => ⟨eu x, n1 x, by unfold Kot; rw [n1, Complex.ofReal_one, one_mul]; exact eu x⟩, epi⟩

/-- Povzetek 3.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#povzetek-3
besedilo: »$e^{x+iy} = e^{x}(\cos y + i\sin y)$, $|e^{z}| = e^{\operatorname{Re} z}$, $e^{z+w} = e^{z}e^{w}$.« -/
theorem povzetek_3 : (∀ x y : ℝ, cexp (x + I * y) = Real.exp x * (Real.cos y + I * Real.sin y)) ∧ (∀ z, ‖cexp z‖ = Real.exp z.re) ∧
    ∀ z w, cexp (z + w) = cexp z * cexp w := ⟨kart, Complex.norm_exp, Complex.exp_add⟩

/-- Povzetek 4.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#povzetek-4
besedilo: »$e^{z} \neq 0$, funkcija je periodična s periodo $2\pi i$; logaritem je zato večličen.« -/
theorem povzetek_4 : (∀ z, cexp z ≠ 0 ∧ cexp (z + 2 * π * I) = cexp z) ∧ ∀ z : ℂ, z ≠ 0 → {w : ℂ | cexp w = z}.Infinite :=
  ⟨fun z => ⟨Complex.exp_ne_zero z, per z⟩, neskonc⟩

example := povzetek_4.2 1 one_ne_zero

/-- Povzetek 5.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#povzetek-5
besedilo: »$\cos z = \frac{e^{iz}+e^{-iz}}{2}$, $\sin z = \frac{e^{iz}-e^{-iz}}{2i}$; za kompleksne $z$ nista omejena.« -/
theorem povzetek_5 : (∀ z, Complex.cos z = (cexp (I * z) + cexp (-(I * z))) / 2 ∧ Complex.sin z = (cexp (I * z) - cexp (-(I * z))) / (2 * I)) ∧
    ∀ M : ℝ, (∃ z : ℂ, M < ‖Complex.cos z‖) ∧ ∃ z : ℂ, M < ‖Complex.sin z‖ := ⟨fun z => ⟨ccos z, csin z⟩, neom⟩

/-- Izpit: definicija in absolutna konvergenca.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#izpit-1
besedilo: »definicijo $e^{z} = \sum_{n=0}^{\infty} \frac{z^{n}}{n!}$ za $z \in \mathbb{C}$ in zakaj vrsta konvergira absolutno za vsak $z$« -/
theorem izpit_1 (z : ℂ) : cexp z = ∑' n : ℕ, z ^ n / (n ! : ℂ) ∧ HasSum (fun n : ℕ => ‖z ^ n / (n ! : ℂ)‖) (Real.exp ‖z‖) := ⟨(vr z).tsum_eq.symm, vra z⟩

/-- Izpit: Eulerjeva formula.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#izpit-2
besedilo: »Eulerjevo formulo $e^{ix} = \cos x + i\sin x$« -/
theorem izpit_2 (x : ℝ) : cexp (I * x) = Real.cos x + I * Real.sin x := eu x

/-- Izpit: adicijski izrek in posledice.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#izpit-3
besedilo: »adicijski izrek $e^{z+w} = e^{z}e^{w}$ in posledice: $e^{x+iy} = e^{x}(\cos y + i\sin y)$, $|e^{z}| = e^{\operatorname{Re} z}$, $e^{z} \neq 0$, perioda $2\pi i$« -/
theorem izpit_3 : (∀ z w, cexp (z + w) = cexp z * cexp w) ∧ (∀ x y : ℝ, cexp (x + I * y) = Real.exp x * (Real.cos y + I * Real.sin y)) ∧
    ∀ z, ‖cexp z‖ = Real.exp z.re ∧ cexp z ≠ 0 ∧ cexp (z + 2 * π * I) = cexp z :=
  ⟨Complex.exp_add, kart, fun z => ⟨Complex.norm_exp z, Complex.exp_ne_zero z, per z⟩⟩

/-- Izpit: kosinus in sinus.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#izpit-4
besedilo: »definiciji $\cos z = \frac{e^{iz}+e^{-iz}}{2}$ in $\sin z = \frac{e^{iz}-e^{-iz}}{2i}$ ter zakaj za kompleksne $z$ nista omejena« -/
theorem izpit_4 : (∀ z, Complex.cos z = (cexp (I * z) + cexp (-(I * z))) / 2 ∧ Complex.sin z = (cexp (I * z) - cexp (-(I * z))) / (2 * I)) ∧
    ∀ M : ℝ, (∃ z : ℂ, M < ‖Complex.cos z‖) ∧ ∃ z : ℂ, M < ‖Complex.sin z‖ := povzetek_5

/-- Izpit: vsi logaritmi.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#izpit-5
besedilo: »vse rešitve enačbe $e^{w} = z$ za $z \neq 0$: $w = \ln|z| + i(\varphi + 2k\pi)$« -/
theorem izpit_5 (z : ℂ) (hz : z ≠ 0) (u : ℝ) (hu : Kot u z) (w : ℂ) : cexp w = z ↔ ∃ k : ℤ, w = Real.log ‖z‖ + I * (u + 2 * k * π) := lg hz hu w

example := izpit_5 1 one_ne_zero 0 (by simp [Kot]) 0

/-! ## Naloge -/

/-- Naloga 1, zamenjava w = e^{iz}.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#naloga-1-1
besedilo: »Po definiciji je $\cos z = \dfrac{e^{iz} + e^{-iz}}{2}$. Označimo $w = e^{iz}$; ker je $e^{iz} \neq 0$, je $e^{-iz} = \dfrac{1}{w}$. Enačba postane $w + \dfrac{1}{w} = 4$.« -/
theorem naloga_1_1 (z : ℂ) : Complex.cos z = (cexp (I * z) + cexp (-(I * z))) / 2 ∧ cexp (I * z) ≠ 0 ∧ cexp (-(I * z)) = 1 / cexp (I * z) ∧
    (Complex.cos z = 2 ↔ cexp (I * z) + 1 / cexp (I * z) = 4) := by
  have h : cexp (-(I * z)) = 1 / cexp (I * z) := by rw [Complex.exp_neg, one_div]
  refine ⟨ccos z, Complex.exp_ne_zero _, h, ?_⟩
  rw [ccos, h]
  constructor <;> intro e
  · linear_combination 2 * e
  · linear_combination e / 2

/-- pomozno -/
theorem kv (w : ℂ) : w ^ 2 - 4 * w + 1 = 0 ↔ w = (2 + √3 : ℝ) ∨ w = (2 - √3 : ℝ) := by
  have s : ((√3 : ℝ) : ℂ) ^ 2 = 3 := by exact_mod_cast Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 3)
  rw [← sub_eq_zero (a := w), ← sub_eq_zero (a := w) (b := ((2 - √3 : ℝ) : ℂ)), ← mul_eq_zero]
  push_cast
  constructor <;> intro e
  · linear_combination e - s
  · linear_combination e + s

/-- Naloga 1, kvadratna enačba.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#naloga-1-2
besedilo: »Pomnožimo z $w$: $w^{2} - 4w + 1 = 0$, torej $w = \dfrac{4 \pm \sqrt{12}}{2} = 2 \pm \sqrt3$. Obe vrednosti sta pozitivni realni števili: $2 + \sqrt3 \approx 3{,}732$ in $2 - \sqrt3 \approx 0{,}268$.« -/
theorem naloga_1_2 : (∀ w : ℂ, w ≠ 0 → (w + 1 / w = 4 ↔ w ^ 2 - 4 * w + 1 = 0)) ∧ (∀ w : ℂ, w ^ 2 - 4 * w + 1 = 0 ↔ w = (2 + √3 : ℝ) ∨ w = (2 - √3 : ℝ)) ∧
    (4 + √12) / 2 = 2 + √3 ∧ (4 - √12) / 2 = 2 - √3 ∧ 0 < 2 + √3 ∧ 0 < 2 - √3 ∧ |2 + √3 - 3.732| < 0.0005 ∧ |2 - √3 - 0.268| < 0.0005 := by
  have h := s3
  have h12 : √12 = 2 * √3 := by
    rw [show (12 : ℝ) = 2 ^ 2 * 3 by norm_num, Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
  refine ⟨fun w hw => ?_, kv, by rw [h12]; ring, by rw [h12]; ring, by linarith, by linarith, ?_, ?_⟩
  · constructor <;> intro e
    · field_simp at e; linear_combination e
    · field_simp; linear_combination e
  · rw [abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> linarith

example := naloga_1_2.1 1 one_ne_zero

/-- Naloga 1, obratni vrednosti.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#naloga-1-3
besedilo: »Ker je $(2+\sqrt3)(2-\sqrt3) = 4 - 3 = 1$, je $2 - \sqrt3 = \dfrac{1}{2+\sqrt3}$ in $\ln(2-\sqrt3) = -\ln(2+\sqrt3)$.« -/
theorem naloga_1_3 : (2 + √3) * (2 - √3) = 4 - 3 ∧ (4 - 3 : ℝ) = 1 ∧ 2 - √3 = 1 / (2 + √3) ∧ Real.log (2 - √3) = -Real.log (2 + √3) := by
  have h := s3
  refine ⟨by rw [pr3]; norm_num, by norm_num, ?_, lm⟩
  rw [eq_div_iff (by linarith)]; linarith [pr3]

/-- Naloga 1, rešitev e^{iz} = w za pozitiven w.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#naloga-1-4
besedilo: »Rešimo $e^{iz} = w$. Število $w$ je pozitivno, njegov kot je $0$, zato je $iz = \ln w + 2k\pi i$, $k \in \mathbb{Z}$. Delimo z $i$ (upoštevamo $\frac{1}{i} = -i$): $z = 2k\pi - i\ln w$.« -/
theorem naloga_1_4 (w : ℝ) (hw : 0 < w) (z : ℂ) : Kot 0 w ∧ (cexp (I * z) = w ↔ ∃ k : ℤ, I * z = Real.log w + 2 * k * π * I) ∧ 1 / I = -I ∧
    (cexp (I * z) = w ↔ ∃ k : ℤ, z = 2 * k * π - I * Real.log w) := by
  refine ⟨?_, ?_, by simp, rw0 hw z⟩
  · unfold Kot; rw [Complex.norm_real, Real.norm_of_nonneg hw.le]; simp
  · conv_lhs => rw [← Real.exp_log hw, Complex.ofReal_exp]
    rw [ena]
    exact exists_congr fun k => sub_eq_iff_eq_add'

example := naloga_1_4 1 one_pos 0

/-- Naloga 1, obe družini.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#naloga-1-5
besedilo: »Za $w = 2 + \sqrt3$ dobimo $z = 2k\pi - i\ln(2+\sqrt3)$, za $w = 2 - \sqrt3$ pa $z = 2k\pi + i\ln(2+\sqrt3)$.« -/
theorem naloga_1_5 (z : ℂ) : (cexp (I * z) = (2 + √3 : ℝ) ↔ ∃ k : ℤ, z = 2 * k * π - I * Real.log (2 + √3)) ∧
    (cexp (I * z) = (2 - √3 : ℝ) ↔ ∃ k : ℤ, z = 2 * k * π + I * Real.log (2 + √3)) := by
  have h := s3
  refine ⟨rw0 (by linarith) z, ?_⟩
  rw [rw0 (by linarith), lm]; push_cast; simp only [mul_neg, sub_neg_eq_add]

/-- Naloga 1, preizkus.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#naloga-1-6
besedilo: »Preizkus za $z = i\ln(2+\sqrt3)$: $e^{iz} = e^{-\ln(2+\sqrt3)} = 2 - \sqrt3$ in $e^{-iz} = 2 + \sqrt3$, zato je $\cos z = \dfrac{(2-\sqrt3) + (2+\sqrt3)}{2} = 2$.« -/
theorem naloga_1_6 (z : ℂ) (hz : z = I * Real.log (2 + √3)) : cexp (I * z) = (Real.exp (-Real.log (2 + √3)) : ℝ) ∧ Real.exp (-Real.log (2 + √3)) = 2 - √3 ∧
    cexp (-(I * z)) = (2 + √3 : ℝ) ∧ Complex.cos z = (((2 - √3) + (2 + √3)) / 2 : ℝ) ∧ ((2 - √3) + (2 + √3)) / 2 = 2 := by
  have h := s3
  have a : I * z = ((-Real.log (2 + √3) : ℝ) : ℂ) := by rw [hz]; push_cast; linear_combination (Real.log (2 + √3) : ℂ) * Complex.I_sq
  have b : Real.exp (-Real.log (2 + √3)) = 2 - √3 := by rw [← lm, Real.exp_log (by linarith)]
  have c : cexp (-(I * z)) = (2 + √3 : ℝ) := by rw [a, ← Complex.ofReal_neg, neg_neg, ← Complex.ofReal_exp, Real.exp_log (by linarith)]
  have d : cexp (I * z) = (Real.exp (-Real.log (2 + √3)) : ℝ) := by rw [a, Complex.ofReal_exp]
  refine ⟨d, b, c, ?_, by ring⟩
  rw [ccos, c, d, b]; push_cast; ring

example := naloga_1_6 _ rfl

/-- Naloga 1, odgovor.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#naloga-1-7
besedilo: »Odgovor: $z = 2k\pi \pm i\ln(2+\sqrt3)$, $k \in \mathbb{Z}$, kjer je $\ln(2+\sqrt3) \approx 1{,}317$. Nobena rešitev ni realna, kar se ujema z $|\cos x| \le 1$ za realne $x$.« -/
theorem naloga_1_7 : (∀ z, Complex.cos z = 2 ↔ ∃ k : ℤ, z = 2 * k * π + I * Real.log (2 + √3) ∨ z = 2 * k * π - I * Real.log (2 + √3)) ∧
    |Real.log (2 + √3) - 1.317| < 0.0005 ∧ (∀ x : ℝ, Complex.cos x ≠ 2) ∧ ∀ x : ℝ, |Real.cos x| ≤ 1 := by
  refine ⟨rc2, lnt, fun x h => ?_, Real.abs_cos_le_one⟩
  rw [← Complex.ofReal_cos] at h
  have h1 : Real.cos x = 2 := by exact_mod_cast h
  linarith [Real.cos_le_one x]

/-- Naloga 2, kosinus z eksponentno funkcijo.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#naloga-2-1
besedilo: »Za realni $x$ je $\cos x = \dfrac{e^{ix} + e^{-ix}}{2}$, zato je $\cos^{4}x = \dfrac{(e^{ix} + e^{-ix})^{4}}{16}$.« -/
theorem naloga_2_1 (x : ℝ) : (Real.cos x : ℂ) = (cexp (I * x) + cexp (-(I * x))) / 2 ∧ (Real.cos x : ℂ) ^ 4 = (cexp (I * x) + cexp (-(I * x))) ^ 4 / 16 :=
  ⟨ec x, by rw [ec]; ring⟩

/-- pomozno -/
theorem bin4 (x : ℝ) : (cexp (I * x) + cexp (-(I * x))) ^ 4 = cexp (4 * I * x) + 4 * cexp (2 * I * x) + 6 + 4 * cexp (-(2 * I * x)) + cexp (-(4 * I * x)) := by
  have h : cexp (I * x) * cexp (-(I * x)) = 1 := by rw [← Complex.exp_add, add_neg_cancel, Complex.exp_zero]
  have a : ∀ (n : ℕ) (u : ℂ), cexp (n * u) = cexp u ^ n := fun n u => Complex.exp_nat_mul u n
  have a4 := a 4 (I * x)
  have a2 := a 2 (I * x)
  have b4 := a 4 (-(I * x))
  have b2 := a 2 (-(I * x))
  push_cast at a4 a2 b4 b2
  rw [show 4 * I * x = 4 * (I * x) by ring, show 2 * I * x = 2 * (I * x) by ring, show -(4 * (I * (x : ℂ))) = 4 * -(I * x) by ring, show -(2 * (I * (x : ℂ))) = 2 * -(I * x) by ring, a4, a2, b4, b2]
  generalize cexp (I * x) = u at h ⊢
  generalize cexp (-(I * x)) = v at h ⊢
  linear_combination (4 * u ^ 2 + 4 * v ^ 2 + 6 * u * v + 6) * h

/-- Naloga 2, binomska formula.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#naloga-2-2
besedilo: »Binomska formula s koeficienti $1, 4, 6, 4, 1$ in pravilo $e^{z}e^{w} = e^{z+w}$ dasta« -/
theorem naloga_2_2 : (∀ u v : ℂ, (u + v) ^ 4 = 1 * u ^ 4 + 4 * (u ^ 3 * v) + 6 * (u ^ 2 * v ^ 2) + 4 * (u * v ^ 3) + 1 * v ^ 4) ∧
    ∀ z w, cexp z * cexp w = cexp (z + w) := ⟨fun u v => by ring, fun z w => (Complex.exp_add z w).symm⟩

/-- Naloga 2, razvoj.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#naloga-2-2-b
besedilo: »$(e^{ix} + e^{-ix})^{4} = e^{4ix} + 4e^{2ix} + 6 + 4e^{-2ix} + e^{-4ix}$.« -/
theorem naloga_2_2_b (x : ℝ) : (cexp (I * x) + cexp (-(I * x))) ^ 4 =
    cexp (4 * I * x) + 4 * cexp (2 * I * x) + 6 + 4 * cexp (-(2 * I * x)) + cexp (-(4 * I * x)) := bin4 x

/-- pomozno -/
theorem par (n : ℕ) (x : ℝ) : cexp (n * I * x) + cexp (-(n * I * x)) = 2 * Real.cos (n * x) := by
  have := ec (n * x)
  push_cast at this
  rw [Complex.ofReal_cos]; push_cast; rw [this, show (n : ℂ) * I * x = I * (n * x) by ring]; ring

/-- Naloga 2, simetrični členi.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#naloga-2-3
besedilo: »Združimo simetrične člene: $e^{4ix} + e^{-4ix} = 2\cos 4x$ in $4(e^{2ix} + e^{-2ix}) = 8\cos 2x$.« -/
theorem naloga_2_3 (x : ℝ) : cexp (4 * I * x) + cexp (-(4 * I * x)) = 2 * Real.cos (4 * x) ∧
    4 * (cexp (2 * I * x) + cexp (-(2 * I * x))) = 8 * Real.cos (2 * x) := by
  have h4 := par 4 x
  have h2 := par 2 x
  rw [Nat.cast_ofNat, Nat.cast_ofNat] at h4 h2
  exact ⟨h4, by rw [h2]; ring⟩

/-- Naloga 2, izražava.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#naloga-2-4
besedilo: »Torej $\cos^{4}x = \dfrac{2\cos 4x + 8\cos 2x + 6}{16} = \dfrac{3}{8} + \dfrac{1}{2}\cos 2x + \dfrac{1}{8}\cos 4x$.« -/
theorem naloga_2_4 (x : ℝ) : Real.cos x ^ 4 = (2 * Real.cos (4 * x) + 8 * Real.cos (2 * x) + 6) / 16 ∧
    (2 * Real.cos (4 * x) + 8 * Real.cos (2 * x) + 6) / 16 = 3 / 8 + 1 / 2 * Real.cos (2 * x) + 1 / 8 * Real.cos (4 * x) :=
  ⟨by rw [c4]; ring, by ring⟩

/-- Naloga 2, preizkus.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#naloga-2-5
besedilo: »Preizkus pri $x = 0$: $\frac38 + \frac12 + \frac18 = 1 = \cos^{4}0$.« -/
theorem naloga_2_5 : (3 / 8 + 1 / 2 + 1 / 8 : ℝ) = 1 ∧ 1 = Real.cos 0 ^ 4 := ⟨by norm_num, by simp⟩

/-- Naloga 2, integral.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#naloga-2-6
besedilo: »Integriramo po členih: $\displaystyle\int_{0}^{\pi/2}\cos^{4}x\,dx = \Big[\frac{3x}{8} + \frac{\sin 2x}{4} + \frac{\sin 4x}{32}\Big]_{0}^{\pi/2}$. Ker je $\sin\pi = \sin 2\pi = 0$, ostane le prvi člen.« -/
theorem naloga_2_6 : ∫ x in (0 : ℝ)..(π / 2), Real.cos x ^ 4 = (3 * (π / 2) / 8 + Real.sin (2 * (π / 2)) / 4 + Real.sin (4 * (π / 2)) / 32) -
      (3 * 0 / 8 + Real.sin (2 * 0) / 4 + Real.sin (4 * 0) / 32) ∧ Real.sin π = 0 ∧ Real.sin (2 * π) = 0 ∧
    ∫ x in (0 : ℝ)..(π / 2), Real.cos x ^ 4 = 3 * (π / 2) / 8 :=
  ⟨int4, Real.sin_pi, Real.sin_two_pi, by rw [intv]; ring⟩

/-- Naloga 2, odgovor.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#naloga-2-7
besedilo: »Odgovor: $\cos^{4}x = \frac38 + \frac12\cos 2x + \frac18\cos 4x$ in $\displaystyle\int_{0}^{\pi/2}\cos^{4}x\,dx = \frac{3\pi}{16} \approx 0{,}589$.« -/
theorem naloga_2_7 : (∀ x : ℝ, Real.cos x ^ 4 = 3 / 8 + 1 / 2 * Real.cos (2 * x) + 1 / 8 * Real.cos (4 * x)) ∧
    ∫ x in (0 : ℝ)..(π / 2), Real.cos x ^ 4 = 3 * π / 16 ∧ |3 * π / 16 - 0.589| < 0.0005 := by
  have h1 := Real.pi_gt_d4
  have h2 := Real.pi_lt_d4
  exact ⟨c4, intv, by rw [abs_lt]; constructor <;> linarith⟩

/-- Naloga 3, definicija.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#naloga-3-1
besedilo: »Definicija: $e^{z} = \sum_{n=0}^{\infty} \dfrac{z^{n}}{n!}$ za $z \in \mathbb{C}$. Vrsta konvergira absolutno, ker vrsta absolutnih vrednosti $\sum \dfrac{|z|^{n}}{n!}$ konvergira (njena vsota je $e^{|z|}$).« -/
theorem naloga_3_1 (z : ℂ) : cexp z = ∑' n : ℕ, z ^ n / (n ! : ℂ) ∧ Summable (fun n : ℕ => ‖z ^ n / (n ! : ℂ)‖) ∧
    HasSum (fun n : ℕ => ‖z‖ ^ n / n !) (Real.exp ‖z‖) := ⟨(vr z).tsum_eq.symm, (vra z).summable, vrr _⟩

/-- Naloga 3, adicijski izrek.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#naloga-3-2
besedilo: »Adicijski izrek: $e^{z+w} = e^{z}e^{w}$ za vse $z, w \in \mathbb{C}$. Iz njega in iz Eulerjeve formule sledi za $z = x + iy$ ($x, y \in \mathbb{R}$): $e^{z} = e^{x}e^{iy} = e^{x}(\cos y + i\sin y)$.« -/
theorem naloga_3_2 : (∀ z w, cexp (z + w) = cexp z * cexp w) ∧ ∀ x y : ℝ, cexp (x + I * y) = Real.exp x * cexp (I * y) ∧
    Real.exp x * cexp (I * y) = Real.exp x * (Real.cos y + I * Real.sin y) :=
  ⟨Complex.exp_add, fun x y => ⟨by rw [Complex.exp_add, Complex.ofReal_exp], by rw [eu]⟩⟩

/-- Naloga 3 (a).
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#naloga-3-3
besedilo: »(a) Absolutna vrednost produkta je produkt absolutnih vrednosti: $|e^{z}| = e^{x}\,|\cos y + i\sin y| = e^{x}\sqrt{\cos^{2}y + \sin^{2}y} = e^{x} = e^{\operatorname{Re} z}$.« -/
theorem naloga_3_3 : (∀ z w : ℂ, ‖z * w‖ = ‖z‖ * ‖w‖) ∧ ∀ z : ℂ, ‖cexp z‖ = Real.exp z.re * ‖(Real.cos z.im + I * Real.sin z.im : ℂ)‖ ∧
    ‖(Real.cos z.im + I * Real.sin z.im : ℂ)‖ = √(Real.cos z.im ^ 2 + Real.sin z.im ^ 2) ∧
    Real.exp z.re * √(Real.cos z.im ^ 2 + Real.sin z.im ^ 2) = Real.exp z.re := by
  refine ⟨norm_mul, fun z => ?_⟩
  rw [n2, Real.cos_sq_add_sin_sq, Real.sqrt_one, mul_one]
  exact ⟨Complex.norm_exp z, rfl, rfl⟩

/-- Naloga 3 (a), neničelnost.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#naloga-3-4
besedilo: »Realna eksponentna funkcija je pozitivna, zato je $|e^{z}| = e^{x} > 0$ in $e^{z} \neq 0$. Drugi dokaz: $e^{z}e^{-z} = e^{0} = 1$, torej noben faktor ni enak $0$.« -/
theorem naloga_3_4 (z : ℂ) : ‖cexp z‖ = Real.exp z.re ∧ 0 < Real.exp z.re ∧ cexp z ≠ 0 ∧ cexp z * cexp (-z) = cexp 0 ∧ cexp 0 = 1 :=
  ⟨Complex.norm_exp z, Real.exp_pos _, Complex.exp_ne_zero z, by rw [← Complex.exp_add, add_neg_cancel], Complex.exp_zero⟩

/-- pomozno -/
theorem c2k (k : ℤ) : Real.cos (2 * k * π) = 1 ∧ Real.sin (2 * k * π) = 0 := by
  rw [show 2 * (k : ℝ) * π = k * (2 * π) by ring]
  refine ⟨Real.cos_int_mul_two_pi k, ?_⟩
  rw [show (k : ℝ) * (2 * π) = ((2 * k : ℤ) : ℝ) * π by push_cast; ring]; exact Real.sin_int_mul_pi _

/-- Naloga 3 (b), smer nazaj.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#naloga-3-5
besedilo: »(b) Smer »$\Leftarrow$«: $e^{2k\pi i} = \cos 2k\pi + i\sin 2k\pi = 1$, zato je $e^{w + 2k\pi i} = e^{w}e^{2k\pi i} = e^{w}$.« -/
theorem naloga_3_5 (w : ℂ) (k : ℤ) : cexp (2 * k * π * I) = Real.cos (2 * k * π) + I * Real.sin (2 * k * π) ∧
    (Real.cos (2 * k * π) + I * Real.sin (2 * k * π) : ℂ) = 1 ∧ cexp (w + 2 * k * π * I) = cexp w * cexp (2 * k * π * I) ∧ cexp (w + 2 * k * π * I) = cexp w := by
  have h : cexp (2 * k * π * I) = 1 := (en _).mpr ⟨k, rfl⟩
  have h2 : (Real.cos (2 * k * π) + I * Real.sin (2 * k * π) : ℂ) = 1 := by rw [(c2k k).1, (c2k k).2]; simp
  exact ⟨h.trans h2.symm, h2, Complex.exp_add _ _, by rw [Complex.exp_add, h, mul_one]⟩

/-- pomozno -/
theorem cs1 (v : ℝ) : (Real.cos v = 1 ∧ Real.sin v = 0) ↔ ∃ k : ℤ, v = 2 * k * π := by
  constructor
  · rintro ⟨h, _⟩
    obtain ⟨k, hk⟩ := (Real.cos_eq_one_iff v).mp h
    exact ⟨k, by rw [← hk]; ring⟩
  · rintro ⟨k, rfl⟩; exact c2k k

/-- Naloga 3 (b), smer naprej.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#naloga-3-6
besedilo: »Smer »$\Rightarrow$«: iz $e^{z} = e^{w}$ sledi $e^{z-w} = e^{z}e^{-w} = e^{w}e^{-w} = 1$. Pišimo $z - w = u + iv$ z realnima $u$ in $v$. Iz $|e^{u+iv}| = e^{u} = 1$ sledi $u = 0$. Ostane $\cos v + i\sin v = 1$, torej $\cos v = 1$ in $\sin v = 0$, kar velja natanko za $v = 2k\pi$. Zato je $z - w = 2k\pi i$.« -/
theorem naloga_3_6 (z w : ℂ) (h : cexp z = cexp w) : cexp (z - w) = cexp z * cexp (-w) ∧ cexp z * cexp (-w) = cexp w * cexp (-w) ∧ cexp w * cexp (-w) = 1 ∧
    ‖cexp (z - w)‖ = Real.exp (z - w).re ∧ Real.exp (z - w).re = 1 ∧ (z - w).re = 0 ∧ (Real.cos (z - w).im + I * Real.sin (z - w).im : ℂ) = 1 ∧
    Real.cos (z - w).im = 1 ∧ Real.sin (z - w).im = 0 ∧ (∀ v : ℝ, (Real.cos v = 1 ∧ Real.sin v = 0) ↔ ∃ k : ℤ, v = 2 * k * π) ∧
    ∃ k : ℤ, z - w = 2 * k * π * I := by
  have a : cexp w * cexp (-w) = 1 := (naloga_3_4 w).2.2.2.1.trans Complex.exp_zero
  have b : cexp (z - w) = 1 := by rw [sub_eq_add_neg, Complex.exp_add, h, a]
  have c : Real.exp (z - w).re = 1 := by rw [← Complex.norm_exp, b, norm_one]
  obtain ⟨k, hk⟩ := (en _).mp b
  have d : (z - w).im = 2 * k * π := by rw [hk]; simp
  refine ⟨by rw [sub_eq_add_neg, Complex.exp_add], by rw [h], a, Complex.norm_exp _, c, (Real.exp_eq_one_iff _).mp c, ?_, by rw [d]; exact (c2k k).1,
    by rw [d]; exact (c2k k).2, cs1, k, hk⟩
  rw [d, (c2k k).1, (c2k k).2]; simp

example := naloga_3_6 0 0 rfl

/-- Naloga 3, sklep.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#naloga-3-7
besedilo: »Sklep: $\exp$ ni injektivna funkcija; vsako vrednost $z \neq 0$ zavzame v neskončno mnogo točkah, ki se razlikujejo za večkratnike $2\pi i$. Enačba $e^{w} = z$ ima zato rešitve $w = \ln|z| + i(\varphi + 2k\pi)$, logaritem je večličen in za računanje moramo izbrati eno vejo, običajno $\varphi \in (-\pi, \pi]$.« -/
theorem naloga_3_7 (z : ℂ) (hz : z ≠ 0) : ¬ Function.Injective Complex.exp ∧ {w : ℂ | cexp w = z}.Infinite ∧
    (∀ w w', cexp w = z → cexp w' = z → ∃ k : ℤ, w - w' = 2 * k * π * I) ∧
    (∀ u : ℝ, Kot u z → ∀ w, cexp w = z ↔ ∃ k : ℤ, w = Real.log ‖z‖ + I * (u + 2 * k * π)) ∧ ∃! w : ℂ, cexp w = z ∧ -π < w.im ∧ w.im ≤ π :=
  ⟨perioda.2, neskonc z hz, fun w w' h h' => (ena w w').mp (h.trans h'.symm), fun _ h => lg hz h, veja z hz⟩

example := (naloga_3_7 1 one_ne_zero).2.2.1 0 0 Complex.exp_zero Complex.exp_zero
example := (naloga_3_7 1 one_ne_zero).2.2.2.1 0 (by simp [Kot])

/-! ## Zgodba in preverjanje -/

/-- Enačba K' = K.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#zgodba-realna
besedilo: »Pri obrestni meri $1$ velja za stanje $K'(t) = K(t)$, zato stanje raste kot $e^{t}$« -/
theorem zgodba_realna (K : ℝ → ℝ) : (∀ t, HasDerivAt K (K t) t) ↔ ∀ t, K t = K 0 * Real.exp t := by
  have h := lde 1 fun t => (K t : ℂ)
  simp only [one_mul, ← Complex.ofReal_exp, ← Complex.ofReal_mul, Complex.ofReal_inj] at h
  rw [← h]
  refine forall_congr' fun t => ⟨fun a => a.ofReal_comp, fun a => ?_⟩
  exact Complex.reCLM.hasFDerivAt.comp_hasDerivAt t a

/-- Enačba K' = iK z začetno vrednostjo 1.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#zgodba-imaginarna
besedilo: »To je $K'(t) = i\,K(t)$, rešitev pa $K(t) = e^{it}$, če začne z $1$« -/
theorem zgodba_imaginarna (K : ℝ → ℂ) : ((∀ t, HasDerivAt K (I * K t) t) ∧ K 0 = 1) ↔ ∀ t, K t = cexp (I * t) := by
  rw [lde]
  constructor
  · rintro ⟨h, h0⟩ t; rw [h t, h0, one_mul]
  · intro h
    have h0 : K 0 = 1 := by rw [h]; simp
    exact ⟨fun t => by rw [h0, one_mul, h t], h0⟩

/-- Delne vsote vrste gredo proti −1.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#spirala
besedilo: »Spirala se ustali pri $-1$: to je $e^{i\pi} = -1$« -/
theorem spirala : Tendsto (fun n => ∑ k ∈ Finset.range n, (I * π) ^ k / (k ! : ℂ)) atTop (𝓝 (-1)) ∧ cexp (I * π) = -1 := by
  have := (vr (I * π)).tendsto_sum_nat
  rw [epi] at this
  exact ⟨this, epi⟩

/-- Kviz 1.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#kviz-1-a
besedilo: »Eksponent je čisto imaginaren, zato je $|e^{i\pi/7}| = e^{0} = 1$.« -/
theorem kviz_1_a : ‖cexp (I * π / 7)‖ = Real.exp 0 ∧ Real.exp 0 = 1 := by
  have := n1 (π / 7)
  push_cast at this
  exact ⟨by rw [mul_div_assoc, this, Real.exp_zero], Real.exp_zero⟩

/-- Kviz 1.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#kviz-1-b
besedilo: »Tudi negativen kot da točko na krožnici: $|e^{-3i}| = 1$.« -/
theorem kviz_1_b : ‖cexp (-3 * I)‖ = 1 := by rw [Complex.norm_exp]; simp

/-- Kviz 1, razlaga.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#kviz-1
besedilo: »$|e^{z}| = e^{\operatorname{Re} z}$. Le pri $e^{1+i}$ je realni del $1$, zato je $|e^{1+i}| = e \approx 2{,}718$.« -/
theorem kviz_1 : (∀ z, ‖cexp z‖ = Real.exp z.re) ∧ (1 + I).re = 1 ∧ ‖cexp (1 + I)‖ = Real.exp 1 ∧ |Real.exp 1 - 2.718| < 0.0005 ∧ (I * π / 7).re = 0 ∧
    (-3 * I).re = 0 ∧ (100 * I).re = 0 :=
  ⟨Complex.norm_exp, by simp, by rw [Complex.norm_exp]; simp, e1, by rw [show I * π / 7 = I * ((π / 7 : ℝ) : ℂ) by push_cast; ring]; simp, by simp, by simp⟩

/-- pomozno -/
theorem k2 : cexp (2 + I * π) = -Real.exp 2 := by rw [Complex.exp_add, epi, Complex.ofReal_exp]; norm_num

/-- Kviz 2, produkt.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#kviz-2-a
besedilo: »Pravilno je produkt $e^{2}e^{i\pi}$.« -/
theorem kviz_2_a : cexp (2 + I * π) = cexp 2 * cexp (I * π) := Complex.exp_add _ _

/-- Kviz 2, predznak.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#kviz-2-b
besedilo: »$e^{i\pi} = -1$ obrne predznak.« -/
theorem kviz_2_b : cexp (I * π) = -1 ∧ cexp (2 + I * π) = -Real.exp 2 := ⟨epi, k2⟩

/-- Kviz 2, razlaga.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#kviz-2
besedilo: »$e^{2+i\pi} = e^{2}(\cos\pi + i\sin\pi) = -e^{2}$.« -/
theorem kviz_2 : cexp (2 + I * π) = Real.exp 2 * (Real.cos π + I * Real.sin π) ∧ (Real.exp 2 * (Real.cos π + I * Real.sin π) : ℂ) = -Real.exp 2 := by
  have : (Real.exp 2 * (Real.cos π + I * Real.sin π) : ℂ) = -Real.exp 2 := by simp
  exact ⟨k2.trans this.symm, this⟩

/-- Kviz 3, protiprimera.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#kviz-3-a
besedilo: »Ni res: $e^{i\pi} = -1$, $e^{i\pi/2} = i$. Pozitivna je le absolutna vrednost.« -/
theorem kviz_3_a : cexp (I * π) = -1 ∧ cexp (I * π / 2) = I ∧ ∀ z, 0 < ‖cexp z‖ := ⟨epi, epi2, fun z => (napaka_pozitiven.2.2 z).2⟩

/-- Kviz 3, konvergenca povsod.
besedilo-kratko: del povratne informacije o konvergenci
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#kviz-3-b
besedilo: »konvergira za vsak $z$« -/
theorem kviz_3_b (z : ℂ) : Summable fun n : ℕ => z ^ n / (n ! : ℂ) := (vr z).summable

/-- Kviz 3, razlaga.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#kviz-3
besedilo: »Število z absolutno vrednostjo $e^{x} > 0$ ne more biti $0$.« -/
theorem kviz_3 (x : ℝ) (w : ℂ) (h : ‖w‖ = Real.exp x) : 0 < Real.exp x ∧ w ≠ 0 :=
  ⟨Real.exp_pos x, norm_pos_iff.mp (h ▸ Real.exp_pos x)⟩

example := kviz_3 0 1 (by simp)

/-- Kviz 4, adicijski izrek.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#kviz-4-a
besedilo: »Adicijski izrek $e^{z+w} = e^{z}e^{w}$ velja za vse kompleksne $z$ in $w$.« -/
theorem kviz_4_a (z w : ℂ) : cexp (z + w) = cexp z * cexp w := Complex.exp_add z w

/-- Kviz 4, absolutna vrednost produkta.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#kviz-4-b
besedilo: »Absolutna vrednost produkta je produkt absolutnih vrednosti, $e^{3} > 0$.« -/
theorem kviz_4_b : (∀ z w : ℂ, ‖z * w‖ = ‖z‖ * ‖w‖) ∧ 0 < Real.exp 3 := ⟨norm_mul, Real.exp_pos 3⟩

/-- Kviz 4, razlaga.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#kviz-4
besedilo: »$e^{4i}$ leži na enotski krožnici, zato je $|e^{4i}| = 1$ in $|e^{3+4i}| = e^{3}$.« -/
theorem kviz_4 : ‖cexp (4 * I)‖ = 1 ∧ ‖cexp (3 + 4 * I)‖ = Real.exp 3 := by
  constructor <;> rw [Complex.norm_exp] <;> simp

/-- Kviz 5, zamenjava delov.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#kviz-5-b
besedilo: »To je $80 + 30\sin\frac{\pi}{3}$: vzet je imaginarni del namesto realnega.« -/
theorem kviz_5_b : |80 + 30 * Real.sin (π / 3) - 106| < 0.5 ∧ (cexp (I * π / 3)).im = Real.sin (π / 3) := by
  have h := s3
  refine ⟨by rw [Real.sin_pi_div_three, abs_lt]; constructor <;> linarith, ?_⟩
  rw [z1', Real.sin_pi_div_three, Complex.add_im, Complex.im_ofReal_mul, Complex.ofReal_im, Complex.I_im]; ring

/-- Kviz 5, razlaga.
trditev: UNI-UPFAMNIT-ANA2/elementarne-kompleksne-funkcije#kviz-5
besedilo: »$\operatorname{Re}(e^{i\pi/3}) = \cos\frac{\pi}{3} = \frac12$, zato $P(2) = 80 + 30 \cdot 0{,}5 = 95$.« -/
theorem kviz_5 : (cexp (I * π / 3)).re = Real.cos (π / 3) ∧ Real.cos (π / 3) = 1 / 2 ∧ Q 2 = 80 + 30 * 0.5 ∧ (80 + 30 * 0.5 : ℝ) = 95 := by
  refine ⟨?_, Real.cos_pi_div_three, ?_, by norm_num⟩
  · rw [primer_1_4.1, Real.cos_pi_div_three]; norm_num
  · rw [Qc, show π * 2 / 6 = π / 3 by ring, Real.cos_pi_div_three]; norm_num

end Evklid.Lekcije.UNI_UPFAMNIT_ANA2.ElementarneKompleksneFunkcije
