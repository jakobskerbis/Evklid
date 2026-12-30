/-
vir: content/lessons/UNI-ULFKKT-ANAL2/spektrometricne-metode.md
sha256: 6056a39750d94787c06d12445d2d1cacd7d9c8621d46aa153ce8fbfd1e3a51a9
Model: prepustnost je T = I/I₀ (`prep`), absorbanca A = −log₁₀ T (`absorb`). Beer-Lambertov zakon je izpeljan iz modelske predpostavke, da tanka plast
vpije delež svetlobe, sorazmeren s koncentracijo: jakost I(x) v raztopini na [0, b] zadošča dI/dx = −K·I, I(0) = I₀ > 0 (`Snop K b I₀ I`), pri eni snovi
K = k·c, pri več snoveh K = Σ kᵢcᵢ. V računskih nalogah zakon zapišemo kot T = 10^(−εbc) (`BL T ε b c`), kar je po izpeljavi isto z ε = k/ln 10.
Umeritvena premica gre skozi izhodišče: A = k·c. Redčenje ohrani količino snovi: c₀V₁ = cV₂. Podatki (absorbance, ε, molske mase, dva atoma Cr v
Cr₂O₇²⁻, 1 % sipane svetlobe) so iz lekcije; koncentracije v mol/L, poti v cm, enote so izpuščene.
»≈« in »=« pri zaokroženih vrednostih sta dokazana z mejo pol enote zadnjega zapisanega mesta.
Ni v Leanu: zakaj zakon velja in pogoji zanj (monokromatska vzporedna svetloba, homogena, razredčena raztopina brez ravnotežij), kemijska odstopanja in meja
linearnosti A ≈ 1 kot izkustveno dejstvo; UV-VIS spektri, barve, izbira λ_max in kremenove kivete; zgradba spektrometrov, plamen, grafitna kiveta in votla katodna
žarnica, širine črt; uporaba v stroki; vprašanje, kje je negotovost najmanjša; risba; besedila nalog in vprašanja.
-/
module

public import Mathlib

@[expose] public section

open Real

namespace Evklid.Lekcije.UNI_ULFKKT_ANAL2.SpektrometricneMetode

/-- Prepustnost T = I/I₀. -/
noncomputable def prep (I I₀ : ℝ) : ℝ := I / I₀
/-- Absorbanca A = −log₁₀ T. -/
noncomputable def absorb (T : ℝ) : ℝ := -logb 10 T
/-- Beer-Lambertov zakon za prepustnost: T = 10^(−εbc). -/
def BL (T ε b c : ℝ) : Prop := T = (10 : ℝ) ^ (-(ε * b * c))
/-- Snop z vpadno jakostjo I₀ v plasti [0, b]: dI = −K I dx. -/
structure Snop (K b I₀ : ℝ) (I : ℝ → ℝ) : Prop where
  poz : 0 < I₀
  deb : 0 ≤ b
  zac : I 0 = I₀
  odv : ∀ x ∈ Set.Icc 0 b, HasDerivWithinAt I (-(K * I x)) (Set.Icc 0 b) x
/-- Absorbanca, ki jo izmerimo, če do detektorja mimo vzorca pride še svetloba z jakostjo Is. -/
noncomputable def izm (I I₀ Is : ℝ) : ℝ := logb 10 ((I₀ + Is) / (I + Is))

/-! ## Pomožno -/

/-- pomozno -/
theorem absorb_pot (a : ℝ) : absorb ((10 : ℝ) ^ (-a)) = a := by
  rw [absorb, logb_rpow (by norm_num) (by norm_num), neg_neg]
/-- pomozno -/
theorem absorb_iff {T a : ℝ} (hT : 0 < T) : absorb T = a ↔ T = (10 : ℝ) ^ (-a) := by
  constructor
  · rintro rfl; rw [absorb, neg_neg, rpow_logb (by norm_num) (by norm_num) hT]
  · rintro rfl; exact absorb_pot a
/-- pomozno -/
theorem absorb_mul {S T : ℝ} (hS : 0 < S) (hT : 0 < T) : absorb (S * T) = absorb S + absorb T := by
  rw [absorb, logb_mul hS.ne' hT.ne', neg_add]; rfl
/-- pomozno -/
theorem absorb_pow (T : ℝ) (n : ℕ) : absorb (T ^ n) = n * absorb T := by
  rw [absorb, logb_pow, absorb, mul_neg]
/-- pomozno -/
theorem absorb_lt {S T : ℝ} (hS : 0 < S) (h : S < T) : absorb T < absorb S := neg_lt_neg (logb_lt_logb (by norm_num) hS h)
/-- pomozno -/
theorem absorb_des : absorb (1 / 10) = 1 := by
  rw [show (1 / 10 : ℝ) = 10 ^ (-(1 : ℝ)) by rw [rpow_neg_one]; norm_num, absorb_pot]
/-- pomozno -/
theorem absorb_inv (I I₀ : ℝ) : absorb (I / I₀) = logb 10 (I₀ / I) := by rw [absorb, ← logb_inv, inv_div]
/-- pomozno -/
theorem A_vec {T : ℝ} (hT : 0 < T) (p q : ℕ) (hq : 0 < q) (h : T ^ q * 10 ^ p < 1) : (p : ℝ) / q < absorb T := by
  have q' : (0 : ℝ) < q := by exact_mod_cast hq
  have := logb_neg (b := 10) (by norm_num) (by positivity) h
  rw [logb_mul (by positivity) (by positivity), logb_pow, logb_pow, logb_self_eq_one (by norm_num)] at this
  rw [absorb, div_lt_iff₀ q']; linarith
/-- pomozno -/
theorem A_manj {T : ℝ} (hT : 0 < T) (p q : ℕ) (hq : 0 < q) (h : 1 < T ^ q * 10 ^ p) : absorb T < (p : ℝ) / q := by
  have q' : (0 : ℝ) < q := by exact_mod_cast hq
  have := logb_pos (b := 10) (by norm_num) h
  rw [logb_mul (by positivity) (by positivity), logb_pow, logb_pow, logb_self_eq_one (by norm_num)] at this
  rw [absorb, lt_div_iff₀ q']; linarith
/-- pomozno -/
theorem T_manj {a T : ℝ} (hT : 0 < T) (p q : ℕ) (hq : 0 < q) (h : T ^ q * 10 ^ p < 1) (ha : a = (p : ℝ) / q) : T < (10 : ℝ) ^ (-a) := by
  have := A_vec hT p q hq h
  rw [← logb_lt_iff_lt_rpow (by norm_num) hT, ha]; unfold absorb at this; linarith
/-- pomozno -/
theorem T_vec {a T : ℝ} (hT : 0 < T) (p q : ℕ) (hq : 0 < q) (h : 1 < T ^ q * 10 ^ p) (ha : a = (p : ℝ) / q) : (10 : ℝ) ^ (-a) < T := by
  have := A_manj hT p q hq h
  rw [← lt_logb_iff_rpow_lt (by norm_num) hT, ha]; unfold absorb at this; linarith

/-- pomozno -/
theorem a07 : |absorb 0.7 - 0.155| < 0.0005 := by
  have a := A_vec (T := 0.7) (by norm_num) 13 84 (by norm_num) (by norm_num)
  have b := A_manj (T := 0.7) (by norm_num) 9 58 (by norm_num) (by norm_num)
  norm_num at a b; rw [abs_lt]; constructor <;> linarith
/-- pomozno -/
theorem a049 : |absorb 0.49 - 0.31| < 0.0005 := by
  have a := A_vec (T := 0.49) (by norm_num) 13 42 (by norm_num) (by norm_num)
  have b := A_manj (T := 0.49) (by norm_num) 9 29 (by norm_num) (by norm_num)
  norm_num at a b; rw [abs_lt]; constructor <;> linarith
/-- pomozno -/
theorem a0343 : |absorb 0.343 - 0.465| < 0.0005 := by
  have a := A_vec (T := 0.343) (by norm_num) 46 99 (by norm_num) (by norm_num)
  have b := A_manj (T := 0.343) (by norm_num) 20 43 (by norm_num) (by norm_num)
  norm_num at a b; rw [abs_lt]; constructor <;> linarith
/-- pomozno -/
theorem a04 : |absorb 0.4 - 0.398| < 0.0005 := by
  have a := A_vec (T := 0.4) (by norm_num) 33 83 (by norm_num) (by norm_num)
  have b := A_manj (T := 0.4) (by norm_num) 39 98 (by norm_num) (by norm_num)
  norm_num at a b; rw [abs_lt]; constructor <;> linarith
/-- pomozno -/
theorem a004 : absorb 0.04 = absorb 0.4 + 1 := by
  rw [show (0.04 : ℝ) = 0.4 * (1 / 10) by norm_num, absorb_mul (by norm_num) (by norm_num), absorb_des]
set_option exponentiation.threshold 2000 in
/-- pomozno -/
theorem a0316 : |absorb 0.316 - 0.5| < 0.0005 := by
  have a := A_vec (T := 0.316) (by norm_num) 1 2 (by norm_num) (by norm_num)
  have b := A_manj (T := 0.316) (by norm_num) 501 1001 (by norm_num) (by norm_num)
  norm_num at a b; rw [abs_lt]; constructor <;> linarith
/-- pomozno -/
theorem a06 : |absorb 0.6 - 0.222| < 0.0005 := by
  have a := A_vec (T := 0.6) (by norm_num) 35 158 (by norm_num) (by norm_num)
  have b := A_manj (T := 0.6) (by norm_num) 2 9 (by norm_num) (by norm_num)
  norm_num at a b; rw [abs_lt]; constructor <;> linarith
/-- pomozno -/
theorem a036 : |absorb 0.36 - 0.444| < 0.0005 := by
  have a := A_vec (T := 0.36) (by norm_num) 55 124 (by norm_num) (by norm_num)
  have b := A_manj (T := 0.36) (by norm_num) 4 9 (by norm_num) (by norm_num)
  norm_num at a b; rw [abs_lt]; constructor <;> linarith

/-- Rešitev enačbe dI = −K I dx.
pomozno -/
theorem snop_res {K b I₀ : ℝ} {I : ℝ → ℝ} (S : Snop K b I₀ I) : ∀ x ∈ Set.Icc 0 b, I x = I₀ * exp (-(K * x)) := by
  have d : ∀ x ∈ Set.Icc 0 b, HasDerivWithinAt (fun x => I x * exp (K * x)) 0 (Set.Icc 0 b) x := fun x hx => by
    have e : HasDerivAt (fun x => exp (K * x)) (exp (K * x) * K) x := by simpa using ((hasDerivAt_id x).const_mul K).exp
    have := (S.odv x hx).mul e.hasDerivWithinAt
    refine this.congr_deriv ?_
    ring
  intro x hx
  have := constant_of_derivWithin_zero (fun y hy => (d y hy).differentiableWithinAt) (fun y hy => by
    have hy' := Set.Ico_subset_Icc_self hy
    exact (d y hy').derivWithin (uniqueDiffOn_Icc (hy.1.trans_lt hy.2) y hy')) x hx
  simp only [mul_zero, exp_zero, mul_one, S.zac] at this
  rw [← this, mul_assoc, ← exp_add, add_neg_cancel, exp_zero, mul_one]

/-- pomozno -/
theorem snop_je {K b I₀ : ℝ} (h : 0 < I₀) (hb : 0 ≤ b) : Snop K b I₀ fun x => I₀ * exp (-(K * x)) := by
  refine ⟨h, hb, by simp, fun x _ => ?_⟩
  have : HasDerivAt (fun x => I₀ * exp (-(K * x))) (I₀ * (exp (-(K * x)) * -K)) x := by
    simpa using (((hasDerivAt_id x).const_mul K).neg.exp).const_mul I₀
  exact (this.congr_deriv (by ring)).hasDerivWithinAt

/-- pomozno -/
theorem snop_ln {K b I₀ : ℝ} {I : ℝ → ℝ} (S : Snop K b I₀ I) : 0 < I b ∧ log (I₀ / I b) = K * b ∧ absorb (prep (I b) I₀) = K / log 10 * b := by
  have r := snop_res S b ⟨S.deb, le_rfl⟩
  have p := S.poz
  have q : 0 < I b := by rw [r]; positivity
  have e : log (I₀ / I b) = K * b := by
    rw [r, ← div_div, div_self p.ne', one_div, ← exp_neg, neg_neg, log_exp]
  refine ⟨q, e, ?_⟩
  rw [prep, absorb_inv, logb, e]; ring

/-- pomozno -/
theorem bl_abs {T ε b c : ℝ} (h : BL T ε b c) : absorb T = ε * b * c := by rw [h]; exact absorb_pot _
/-- pomozno -/
theorem bl_poz {T ε b c : ℝ} (h : BL T ε b c) : 0 < T := by rw [h]; positivity

/-! ## Prepustnost in plasti -/

/-- Točka 1: prepustnost pri 0 < I < I₀ je med 0 in 1 in pove, kolikšen del jakosti I₀ pride skozi.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#prepustnost
besedilo: »$$T = \frac{I}{I_0}$$« -/
theorem prepustnost {I I₀ : ℝ} (h : 0 < I) (h' : I < I₀) : prep I I₀ = I / I₀ ∧ 0 < prep I I₀ ∧ prep I I₀ < 1 ∧ I = prep I I₀ * I₀ := by
  have p := h.trans h'
  exact ⟨rfl, div_pos h p, (div_lt_one p).2 h', (div_mul_cancel₀ _ p.ne').symm⟩

example := prepustnost (I := 20) (I₀ := 80) (by norm_num) (by norm_num)

/-- Hiter preizkus: I = 20, I₀ = 80.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#preizkus-prepustnost
besedilo: »(Odgovor: $25\,\%$.)« -/
theorem preizkus_prepustnost : 100 * prep 20 80 = 25 := by unfold prep; norm_num

/-- Jakost za n plastmi po en meter, od katerih vsaka prepusti delež 0,7 vpadle svetlobe. -/
def Plasti (I₀ : ℝ) (J : ℕ → ℝ) : Prop := J 0 = I₀ ∧ ∀ n, J (n + 1) = 0.7 * J n
/-- pomozno -/
theorem plasti {I₀ : ℝ} {J : ℕ → ℝ} (h : Plasti I₀ J) (n : ℕ) : J n = 0.7 ^ n * I₀ := by
  induction n with
  | zero => rw [h.1]; ring
  | succ n ih => rw [h.2, ih]; ring
/-- pomozno -/
theorem plasti_je : Plasti 1 fun n => 0.7 ^ n := ⟨by norm_num, fun n => by ring⟩

/-- Tabela, 2 m.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#plast-dva
besedilo: »| 2 m | $0{,}490$ | $51\,\%$ |« -/
theorem plast_dva {I₀ : ℝ} {J : ℕ → ℝ} (h0 : 0 < I₀) (h : Plasti I₀ J) : J 2 / I₀ = 0.49 ∧ 1 - J 2 / I₀ = 0.51 := by
  rw [plasti h, mul_div_cancel_right₀ _ h0.ne']; norm_num

example := plast_dva one_pos plasti_je

/-- Tabela, 3 m.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#plast-tri
besedilo: »| 3 m | $0{,}343$ | $65{,}7\,\%$ |« -/
theorem plast_tri {I₀ : ℝ} {J : ℕ → ℝ} (h0 : 0 < I₀) (h : Plasti I₀ J) : J 3 / I₀ = 0.343 ∧ 1 - J 3 / I₀ = 0.657 := by
  rw [plasti h, mul_div_cancel_right₀ _ h0.ne']; norm_num

example := plast_tri one_pos plasti_je

/-- Druga plast vpije 21 % začetne svetlobe; tri plasti skupaj ne vpijejo 90 %; prepustnost pada kot 0,7ⁿ = e^(−n·ln(1/0,7)) proti 0, a je vedno pozitivna.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#sosolec
besedilo: »Druga plast vpije $30\,\%$ od preostalih $70\,\%$, torej le $21\,\%$ začetne svetlobe. Sošolec se je zmotil, ker je odstotke seštel, namesto da bi jih množil. Prepustnost z debelino pada **eksponentno** in nikoli ne doseže nič.« -/
theorem sosolec {I₀ : ℝ} {J : ℕ → ℝ} (h0 : 0 < I₀) (h : Plasti I₀ J) : J 1 = 0.7 * I₀ ∧ J 1 - J 2 = 0.3 * J 1 ∧ J 1 - J 2 = 0.21 * I₀ ∧
    1 - J 3 / I₀ ≠ 0.3 + 0.3 + 0.3 ∧ (∀ n, J n / I₀ = exp (-(n * log (1 / 0.7))) ∧ 0 < J n) ∧ Filter.Tendsto J Filter.atTop (nhds 0) := by
  refine ⟨by rw [plasti h]; ring, by rw [plasti h, plasti h]; ring, by rw [plasti h, plasti h]; ring, ?_, fun n => ⟨?_, ?_⟩, ?_⟩
  · rw [(plast_tri h0 h).2]; norm_num
  · rw [plasti h, mul_div_cancel_right₀ _ h0.ne', one_div, log_inv, mul_neg, neg_neg, mul_comm, exp_mul, exp_log (by norm_num), rpow_natCast]
  · rw [plasti h]; positivity
  · have := (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (0.7 : ℝ)) (by norm_num) (by norm_num)).mul_const I₀
    rw [zero_mul] at this
    exact this.congr fun n => (plasti h n).symm

example := sosolec one_pos plasti_je

/-- Premisli: šest metrov.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#sest-metrov
besedilo: »$0{,}7^6 \approx 0{,}118$, torej približno $12\,\%$. Šest metrov ne vpije vse svetlobe, ampak okoli $88\,\%$.« -/
theorem sest_metrov {I₀ : ℝ} {J : ℕ → ℝ} (h0 : 0 < I₀) (h : Plasti I₀ J) : J 6 / I₀ = 0.7 ^ 6 ∧ |J 6 / I₀ - 0.118| < 0.0005 ∧
    |J 6 / I₀ - 0.12| < 0.005 ∧ |(1 - J 6 / I₀) - 0.88| < 0.005 := by
  rw [plasti h, mul_div_cancel_right₀ _ h0.ne']; refine ⟨rfl, ?_, ?_, ?_⟩ <;> rw [abs_lt] <;> norm_num

example := sest_metrov one_pos plasti_je

/-! ## Absorbanca in Beer-Lambertov zakon -/

/-- Točka 3: obe obliki sta enaki; iz A dobimo T = 10^(−A).
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#absorbanca
besedilo: »$$A = -\log_{10} T = \log_{10}\frac{I_0}{I}$$« -/
theorem absorbanca {I I₀ : ℝ} (h : 0 < I) (h' : 0 < I₀) : absorb (prep I I₀) = -logb 10 (prep I I₀) ∧ absorb (prep I I₀) = logb 10 (I₀ / I) ∧
    prep I I₀ = (10 : ℝ) ^ (-absorb (prep I I₀)) := ⟨rfl, absorb_inv I I₀, (absorb_iff (div_pos h h')).1 rfl⟩

example := absorbanca (I := 20) (I₀ := 80) (by norm_num) (by norm_num)

/-- Absorbance plasti iz tabele; pri zaporednih plasteh se prepustnosti množijo, absorbance seštevajo, n enakih plasti ima n-kratno absorbanco.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#absorbance-plasti
besedilo: »Za plasti iz tabele dobimo $A = 0{,}155$; $0{,}310$ in $0{,}465$. Absorbance se pri zaporednih plasteh **seštevajo**« -/
theorem absorbance_plasti : |absorb 0.7 - 0.155| < 0.0005 ∧ |absorb 0.49 - 0.310| < 0.0005 ∧ |absorb 0.343 - 0.465| < 0.0005 ∧
    absorb 0.49 = 2 * absorb 0.7 ∧ absorb 0.343 = 3 * absorb 0.7 ∧
    (∀ I₀ I₁ I₂ : ℝ, 0 < I₀ → 0 < I₁ → 0 < I₂ → absorb (prep I₂ I₀) = absorb (prep I₁ I₀) + absorb (prep I₂ I₁)) ∧
    ∀ (T : ℝ) (n : ℕ), absorb (T ^ n) = n * absorb T := by
  refine ⟨a07, by have := a049; norm_num at this ⊢; exact this, a0343, ?_, ?_, fun I₀ I₁ I₂ h0 h1 h2 => ?_, absorb_pow⟩
  · rw [show (0.49 : ℝ) = 0.7 ^ 2 by norm_num, absorb_pow]; norm_num
  · rw [show (0.343 : ℝ) = 0.7 ^ 3 by norm_num, absorb_pow]; norm_num
  · rw [← absorb_mul (S := prep I₁ I₀) (T := prep I₂ I₁) (div_pos h1 h0) (div_pos h2 h1)]; congr 1; unfold prep; field_simp

example := absorbance_plasti.2.2.2.2.2.1 100 70 49 (by norm_num) (by norm_num) (by norm_num)

/-- Hiter preizkus: T = 0,10.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#preizkus-absorbanca
besedilo: »(Odgovor: $1{,}0$.)« -/
theorem preizkus_absorbanca : absorb 0.10 = 1 := by rw [show (0.10 : ℝ) = 1 / 10 by norm_num, absorb_des]

/-- Točka 4: dvojna koncentracija da isto kot dvojna debelina, namreč dvojno absorbanco.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#dvojna-koncentracija
besedilo: »dvakrat bolj koncentrirana raztopina vpije enako kot dvakrat debelejša plast prvotne« -/
theorem dvojna_koncentracija {T₁ T₂ T₃ ε b c : ℝ} (h₁ : BL T₁ ε b c) (h₂ : BL T₂ ε b (2 * c)) (h₃ : BL T₃ ε (2 * b) c) :
    T₂ = T₃ ∧ absorb T₂ = 2 * absorb T₁ ∧ absorb T₃ = 2 * absorb T₁ := by
  refine ⟨?_, ?_, ?_⟩
  · rw [h₂, h₃]; congr 1; ring
  · rw [bl_abs h₁, bl_abs h₂]; ring
  · rw [bl_abs h₁, bl_abs h₃]; ring

example := dvojna_koncentracija (ε := 2) (b := 1) (c := 3) rfl rfl rfl

/-- Izpeljani zakon: za snop z dI = −k c I dx je A = εbc z ε = k/ln 10, torej T = 10^(−εbc).
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#beer-lambert
besedilo: »$$A = \varepsilon \, b \, c$$« -/
theorem beer_lambert {k c b I₀ : ℝ} {I : ℝ → ℝ} (S : Snop (k * c) b I₀ I) :
    ∃ ε, ε = k / log 10 ∧ absorb (prep (I b) I₀) = ε * b * c ∧ BL (prep (I b) I₀) ε b c := by
  have h := snop_ln S
  have e : absorb (prep (I b) I₀) = k / log 10 * b * c := by rw [h.2.2]; ring
  exact ⟨_, rfl, e, (absorb_iff (div_pos h.1 S.poz)).1 e⟩

example := beer_lambert (k := 2) (c := 3) (snop_je (K := 2 * 3) (b := 1) one_pos zero_le_one)

/-- Izpeljava v točki 4: ln(I₀/I) = kcb in A = (k/ln 10)·bc.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#izpeljava
besedilo: »tanka plast debeline $\mathrm{d}x$ vpije delež svetlobe, sorazmeren s številom molekul na poti, $\mathrm{d}I = -k\,c\,I\,\mathrm{d}x$, kjer je $k$ konstanta sorazmernosti (ne naklon umeritvene premice iz točke 7). Ločimo spremenljivki in integriramo od $0$ do $b$: $\ln(I_0/I) = k\,c\,b$. Z desetiškim logaritmom je $A = \log_{10}(I_0/I) = \dfrac{k}{\ln 10}\,b\,c$, torej $\varepsilon = k/\ln 10$« -/
theorem izpeljava {k c b I₀ : ℝ} {I : ℝ → ℝ} (S : Snop (k * c) b I₀ I) : (∀ x ∈ Set.Icc 0 b, I x = I₀ * exp (-(k * c * x))) ∧
    log (I₀ / I b) = k * c * b ∧ absorb (prep (I b) I₀) = logb 10 (I₀ / I b) ∧ logb 10 (I₀ / I b) = k / log 10 * b * c := by
  have h := snop_ln S
  have e : absorb (prep (I b) I₀) = logb 10 (I₀ / I b) := absorb_inv _ _
  exact ⟨snop_res S, h.2.1, e, by rw [← e, h.2.2]; ring⟩

example := izpeljava (k := 2) (c := 3) (snop_je (K := 2 * 3) (b := 1) one_pos zero_le_one)
example := (izpeljava (k := 2) (c := 3) (snop_je (K := 2 * 3) (b := 1) one_pos zero_le_one)).1 1 ⟨zero_le_one, le_rfl⟩

/-- pomozno -/
theorem izm_abs (I I₀ Is : ℝ) : izm I I₀ Is = absorb ((I + Is) / (I₀ + Is)) := (absorb_inv _ _).symm
/-- Razmerje I se poveča bolj kot I₀, zato je izmerjena absorbanca manjša.
pomozno -/
theorem sipana_raz {I I₀ Is : ℝ} (h : 0 < I) (h' : I < I₀) (hs : 0 < Is) : (I₀ + Is) / I₀ < (I + Is) / I ∧ I / I₀ < (I + Is) / (I₀ + Is) ∧
    izm I I₀ Is < absorb (prep I I₀) := by
  have p := h.trans h'
  have a : I / I₀ < (I + Is) / (I₀ + Is) := by rw [div_lt_div_iff₀ p (by positivity)]; nlinarith
  refine ⟨by rw [div_lt_div_iff₀ p h]; nlinarith, a, ?_⟩
  rw [izm_abs]; exact absorb_lt (div_pos h p) a

/-- Sipana svetloba Is se prišteje k I₀ in I; I relativno poveča bolj, zato je izmerjena A manjša od prave.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#sipana
besedilo: »Sipana svetloba pride do detektorja mimo vzorca in se prišteje k $I_0$ in $I$; ker je $I$ manjši, ga relativno poveča bolj, zato je izmerjena $A$ manjša od prave.« -/
theorem sipana {I I₀ Is : ℝ} (h : 0 < I) (h' : I < I₀) (hs : 0 < Is) : (I₀ + Is) / I₀ < (I + Is) / I ∧ izm I I₀ Is < absorb (prep I I₀) :=
  ⟨(sipana_raz h h' hs).1, (sipana_raz h h' hs).2.2⟩

example := sipana (I := 1) (I₀ := 2) (Is := 1) (by norm_num) (by norm_num) (by norm_num)

/-- Aditivnost: iz dI = −(Σ kᵢcᵢ) I dx sledi A = b Σ εᵢcᵢ z εᵢ = kᵢ/ln 10, in A je vsota absorbanc posameznih snovi. (Sistem za dve snovi je v Nalogi 1.)
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#aditivnost
besedilo: »Če je v raztopini več absorbirajočih snovi, ki med seboj ne reagirajo, in za vsako velja Beer-Lambertov zakon, je pri vsaki valovni dolžini $A(\lambda) = b\sum_i \varepsilon_i(\lambda)\,c_i$. Dokaz: v izpeljavi je zdaj $\mathrm{d}I = -\big(\sum_i k_i c_i\big) I\,\mathrm{d}x$« -/
theorem aditivnost {ι : Type*} (s : Finset ι) {k c : ι → ℝ} {b I₀ : ℝ} {I : ℝ → ℝ} (S : Snop (∑ i ∈ s, k i * c i) b I₀ I) :
    absorb (prep (I b) I₀) = b * ∑ i ∈ s, k i / log 10 * c i ∧
      ∀ J : ι → ℝ → ℝ, (∀ i ∈ s, Snop (k i * c i) b I₀ (J i)) → absorb (prep (I b) I₀) = ∑ i ∈ s, absorb (prep (J i b) I₀) := by
  have e : absorb (prep (I b) I₀) = b * ∑ i ∈ s, k i / log 10 * c i := by
    rw [(snop_ln S).2.2, Finset.sum_div, mul_comm]; congr 1
    exact Finset.sum_congr rfl fun i _ => by ring
  refine ⟨e, fun J hJ => ?_⟩
  rw [e, Finset.mul_sum]
  exact Finset.sum_congr rfl fun i hi => by rw [(snop_ln (hJ i hi)).2.2]; ring

example := (aditivnost (Finset.range 2) (k := fun i => i + 1) (c := fun _ => 2) (snop_je (b := 1) one_pos zero_le_one)).2 _
  fun _ _ => snop_je one_pos zero_le_one

/-- Premisli: polovična koncentracija in dvakrat daljša kiveta.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#premisli-razredcitev
besedilo: »Ostane enaka. Produkt $b \cdot c$ se ne spremeni: svetloba na poti sreča enako število molekul.« -/
theorem premisli_razredcitev {T T' ε b c : ℝ} (h : BL T ε b c) (h' : BL T' ε (2 * b) (c / 2)) : 2 * b * (c / 2) = b * c ∧ absorb T' = absorb T := by
  refine ⟨by ring, ?_⟩
  rw [bl_abs h, bl_abs h']; ring

example := premisli_razredcitev (ε := 2) (b := 1) (c := 3) rfl rfl

/-- Hiter preizkus: standard 2,0 mg/L z A = 0,10 določi premico skozi izhodišče.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#preizkus-premica
besedilo: »(Odgovor: $6{,}0\,\mathrm{mg/L}$.)« -/
theorem preizkus_premica {k c : ℝ} (hs : 0.10 = k * 2.0) (hv : 0.30 = k * c) : c = 6.0 := by
  have : k = 0.05 := by linarith
  rw [this] at hv; linarith

example := preizkus_premica (k := 0.05) (c := 6) (by norm_num) (by norm_num)

/-- Točka 7: iz naklona, določenega s standardom (c₁, A₁), dobimo koncentracijo vzorca.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#premica
besedilo: »Koncentracijo spet dobimo z umeritveno premico $A = k\,c$.« -/
theorem premica {k c c₁ A A₁ : ℝ} (hc : 0 < c₁) (hA : 0 < A₁) (hs : A₁ = k * c₁) : k = A₁ / c₁ ∧ (A = k * c ↔ c = A / k) := by
  have : k = A₁ / c₁ := by rw [hs]; field_simp
  have q : 0 < k := by rw [this]; positivity
  exact ⟨this, by rw [eq_div_iff q.ne', mul_comm c, eq_comm]⟩

example := premica (c := 5) (A := 3) (k := 2) (c₁ := 1) (A₁ := 2) (by norm_num) (by norm_num) (by norm_num)

/-! ## Primera 1 in 2 -/

/-- Obrazec, z deležem: če bi vstavili odstotke (100 T), bi dobili za 2 manjšo vrednost.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#primer1-obrazec
besedilo: »$A = -\log_{10} T$, kjer je $T$ delež (ne odstotek)« -/
theorem primer1_obrazec {T : ℝ} (hT : 0 < T) : absorb T = -logb 10 T ∧ absorb (100 * T) = absorb T - 2 := by
  refine ⟨rfl, ?_⟩
  have : absorb T = absorb (100 * T) + absorb ((1 / 10) ^ 2) := by
    rw [← absorb_mul (by positivity) (by norm_num)]; congr 1; ring
  rw [absorb_pow, absorb_des] at this; norm_num at this; linarith

example := primer1_obrazec (T := 0.4) (by norm_num)

/-- Korak 1.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#primer1-delez
besedilo: »Odstotke pretvorimo v delež: $T_1 = 0{,}400$, $T_2 = 0{,}040$.« -/
theorem primer1_delez : (40.0 / 100 : ℝ) = 0.400 ∧ (4.0 / 100 : ℝ) = 0.040 := by norm_num

/-- Korak 2.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#primer1-prva
besedilo: »$A_1 = -\log_{10} 0{,}400 \approx 0{,}398$.« -/
theorem primer1_prva : |absorb 0.400 - 0.398| < 0.0005 := by have := a04; norm_num at this ⊢; exact this

/-- Korak 3: desetina prepustnosti doda natanko 1.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#primer1-druga
besedilo: »$A_2 = -\log_{10} 0{,}040 \approx 1{,}398$; desetkrat manjša prepustnost doda absorbanci natanko $1$.« -/
theorem primer1_druga : |absorb 0.040 - 1.398| < 0.0005 ∧ ∀ T : ℝ, 0 < T → absorb (T / 10) = absorb T + 1 := by
  constructor
  · rw [show (0.040 : ℝ) = 0.04 by norm_num, a004, abs_lt]; have := abs_lt.1 a04; constructor <;> linarith [this.1, this.2]
  · intro T hT; rw [div_eq_mul_one_div, absorb_mul hT (by norm_num), absorb_des]

example := primer1_druga.2 0.4 (by norm_num)

/-- Odgovor: na zapisana mesta 0,398 in 1,40; druga presega mejo linearnosti A ≈ 1 (podatek lekcije), prva ne.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#primer1-odgovor
besedilo: »absorbanca je $0{,}398$ oziroma $1{,}40$. Drugi vzorec je že nad mejo linearnosti« -/
theorem primer1_odgovor : |absorb 0.400 - 0.398| < 0.0005 ∧ |absorb 0.040 - 1.40| < 0.005 ∧ absorb 0.400 < 1 ∧ 1 < absorb 0.040 := by
  have a := abs_lt.1 primer1_prva
  have b := abs_lt.1 primer1_druga.1
  refine ⟨primer1_prva, abs_lt.2 ⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith [a.1, a.2, b.1, b.2]

/-- Obrazec Primera 2: iz zakona c = A/(εb); masna koncentracija m/V pri m = nM in c = n/V je cM.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#primer2-obrazec
besedilo: »$c = \dfrac{A}{\varepsilon\, b}$, nato $\gamma = c \cdot M$« -/
theorem primer2_obrazec {A ε b c : ℝ} (hε : 0 < ε) (hb : 0 < b) : (A = ε * b * c ↔ c = A / (ε * b)) ∧
    ∀ n V M m γ : ℝ, c = n / V → m = n * M → γ = m / V → γ = c * M := by
  refine ⟨?_, fun n V M m γ h1 h2 h3 => by rw [h3, h2, h1]; ring⟩
  rw [eq_div_iff (by positivity), mul_comm c, eq_comm]

example := primer2_obrazec (A := 6) (c := 3) (ε := 2) (b := 1) (by norm_num) (by norm_num)
example := (primer2_obrazec (A := 6) (c := 3) (ε := 2) (b := 1) (by norm_num) (by norm_num)).2 6 2 5 30 15 (by norm_num) (by norm_num) (by norm_num)

/-- Korak 1.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#primer2-koncentracija
besedilo: »Beer-Lambertov zakon obrnemo za $c$: $c = \dfrac{0{,}312}{7{,}8 \cdot 10^4 \cdot 1{,}00}\,\mathrm{mol/L} = 4{,}0 \cdot 10^{-6}\,\mathrm{mol/L}$.« -/
theorem primer2_koncentracija {c : ℝ} (h : 0.312 = 7.8 * 10 ^ 4 * 1.00 * c) : c = 0.312 / (7.8 * 10 ^ 4 * 1.00) ∧ c = 4.0 * 10 ^ (-6 : ℤ) := by
  have := (primer2_obrazec (by norm_num) (by norm_num)).1.1 h
  exact ⟨this, by rw [this]; norm_num⟩

example := primer2_koncentracija (c := 4.0 * 10 ^ (-6 : ℤ)) (by norm_num)

/-- Korak 2.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#primer2-masa
besedilo: »Pretvorimo v maso: $\gamma = 4{,}0 \cdot 10^{-6}\,\mathrm{mol/L} \cdot 893{,}5\,\mathrm{g/mol} \approx 3{,}57 \cdot 10^{-3}\,\mathrm{g/L}$.« -/
theorem primer2_masa : |4.0 * 10 ^ (-6 : ℤ) * 893.5 - 3.57 * 10 ^ (-3 : ℤ)| < (0.005 * 10 ^ (-3 : ℤ) : ℝ) := by rw [abs_lt]; norm_num

/-- Odgovor, v mg/L (1 g = 1000 mg).
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#primer2-odgovor
besedilo: »ekstrakt vsebuje $4{,}0 \cdot 10^{-6}\,\mathrm{mol/L}$ klorofila a, kar je približno $3{,}6\,\mathrm{mg/L}$.« -/
theorem primer2_odgovor {c : ℝ} (h : 0.312 = 7.8 * 10 ^ 4 * 1.00 * c) : c = 4.0 * 10 ^ (-6 : ℤ) ∧ |1000 * (c * 893.5) - 3.6| < 0.05 := by
  have := (primer2_koncentracija h).2
  refine ⟨this, ?_⟩
  rw [this, abs_lt]; norm_num

example := primer2_odgovor (c := 4.0 * 10 ^ (-6 : ℤ)) (by norm_num)

/-! ## Primer 3: cink -/

/-- Obrazec: pri redčenju z V₁ na V₂ se količina snovi ohrani (γ₀V₁ = γV₂), zato je γ₀ = fγ.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#primer3-obrazec
besedilo: »Umeritvena premica $A = k\,\gamma$; faktor razredčitve $f = \dfrac{V_2}{V_1}$; $\gamma_0 = f \cdot \gamma$« -/
theorem primer3_obrazec {A k γ γ₀ V₁ V₂ f : ℝ} (hV : 0 < V₁) (hk : 0 < k) (hr : γ₀ * V₁ = γ * V₂) (hf : f = V₂ / V₁) (hA : A = k * γ) :
    γ₀ = f * γ ∧ γ₀ = f * (A / k) := by
  have e : γ₀ = f * γ := by rw [hf]; field_simp; linarith
  exact ⟨e, by rw [e, hA]; field_simp⟩

example := primer3_obrazec (A := 6) (k := 2) (γ := 3) (γ₀ := 30) (V₁ := 5) (V₂ := 50) (f := 10) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Korak 1: vsi standardi dajo isti naklon.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#primer3-naklon
besedilo: »Naklon premice: $k = \dfrac{0{,}088}{0{,}20} = 0{,}44\,\mathrm{L/mg}$; vsi trije standardi dajo isti $k$« -/
theorem primer3_naklon : (0.088 / 0.20 : ℝ) = 0.44 ∧ ∀ k : ℝ, (0.088 = k * 0.20 ↔ k = 0.44) ∧ (0.176 = k * 0.40 ↔ k = 0.44) ∧ (0.264 = k * 0.60 ↔ k = 0.44) := by
  refine ⟨by norm_num, fun k => ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩,
    ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩⟩⟩

/-- Korak 2.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#primer3-razredceni
besedilo: »Koncentracija v razredčenem vzorcu: $\gamma = \dfrac{0{,}143}{0{,}44}\,\mathrm{mg/L} = 0{,}325\,\mathrm{mg/L}$.« -/
theorem primer3_razredceni {γ : ℝ} (h : 0.143 = 0.44 * γ) : γ = 0.143 / 0.44 ∧ γ = 0.325 := by
  have : γ = 0.325 := by linarith
  exact ⟨by rw [this]; norm_num, this⟩

example := primer3_razredceni (γ := 0.325) (by norm_num)

/-- Korak 3.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#primer3-faktor
besedilo: »Faktor razredčitve: $f = \dfrac{50{,}0}{5{,}00} = 10$, ker smo vzorec desetkrat razredčili.« -/
theorem primer3_faktor {γ γ₀ : ℝ} (h : γ₀ * 5.00 = γ * 50.0) : (50.0 / 5.00 : ℝ) = 10 ∧ γ = γ₀ / 10 := ⟨by norm_num, by linarith⟩

example := primer3_faktor (γ := 1) (γ₀ := 10) (by norm_num)

/-- Korak 4.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#primer3-potok
besedilo: »$\gamma_0 = 10 \cdot 0{,}325\,\mathrm{mg/L} = 3{,}25\,\mathrm{mg/L}$.« -/
theorem primer3_potok {γ γ₀ : ℝ} (hA : 0.143 = 0.44 * γ) (h : γ₀ * 5.00 = γ * 50.0) : γ₀ = 10 * 0.325 ∧ γ₀ = 3.25 := by
  constructor <;> linarith

example := primer3_potok (γ := 0.325) (γ₀ := 3.25) (by norm_num) (by norm_num)

/-- Korak 5: ocena, če bi premica veljala tudi nad najvišjim standardom.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#primer3-ocena
besedilo: »Drugi vzorec: $A = 0{,}350$ je nad najvišjim standardom ($0{,}264$). Zunaj območja standardov linearnosti nismo preverili, zato rezultat služi le kot ocena: $\gamma \approx 0{,}350/0{,}44 \approx 0{,}80\,\mathrm{mg/L}$, v potoku okoli $8{,}0\,\mathrm{mg/L}$.« -/
theorem primer3_ocena {γ γ₀ : ℝ} (hA : 0.350 = 0.44 * γ) (h : γ₀ * 5.00 = γ * 50.0) : (0.264 : ℝ) < 0.350 ∧ 0.60 < γ ∧ |γ - 0.80| < 0.005 ∧
    |γ₀ - 8.0| < 0.05 := by
  refine ⟨by norm_num, by linarith, abs_lt.2 ⟨?_, ?_⟩, abs_lt.2 ⟨?_, ?_⟩⟩ <;> linarith

example := primer3_ocena (γ := 0.350 / 0.44) (γ₀ := 3.5 / 0.44) (by norm_num) (by norm_num)

/-- Korak 6: z oceno 7,95 mg/L je po redčenju s faktorjem f koncentracija največ 0,60 natanko pri f ≥ 13,25; desetkratno redčenje ne zadošča, dvajsetkratno.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#primer3-izbira
besedilo: »Da bo razredčeni vzorec pod $0{,}60\,\mathrm{mg/L}$, potrebujemo $f \ge 7{,}95/0{,}60 \approx 13{,}3$ ($7{,}95\,\mathrm{mg/L} = 10 \cdot 0{,}795\,\mathrm{mg/L}$ je nezaokrožena ocena iz koraka 5). Izberemo $f = 20$ ($5{,}00\,\mathrm{mL}$ na $100{,}0\,\mathrm{mL}$): pričakovana koncentracija $\approx 0{,}40\,\mathrm{mg/L}$ in $A \approx 0{,}175$, sredina umeritvenega območja« -/
theorem primer3_izbira : (∀ f : ℝ, 0 < f → (7.95 / f ≤ 0.60 ↔ 7.95 / 0.60 ≤ f)) ∧ |(7.95 / 0.60 : ℝ) - 13.3| ≤ 0.05 ∧ |(0.350 / 0.44 : ℝ) - 0.795| < 0.0005 ∧
    10 * 0.795 = (7.95 : ℝ) ∧ ¬ (7.95 / 0.60 : ℝ) ≤ 10 ∧ (7.95 / 0.60 : ℝ) ≤ 20 ∧ (100.0 / 5.00 : ℝ) = 20 ∧ |(7.95 / 20 : ℝ) - 0.40| < 0.005 ∧
    |(0.44 * (7.95 / 20) : ℝ) - 0.175| < 0.0005 ∧ (0.20 : ℝ) < 7.95 / 20 ∧ (7.95 / 20 : ℝ) < 0.60 := by
  refine ⟨fun f hf => by rw [div_le_iff₀ hf, div_le_iff₀ (by norm_num), mul_comm], ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    norm_num [abs_lt, abs_le]

example := primer3_izbira.1 20 (by norm_num)

/-- Odgovor na zapisana mesta; pri dvajsetkratnem redčenju je ocenjena koncentracija v območju standardov.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#primer3-odgovor
besedilo: »v potoku je približno $3{,}3\,\mathrm{mg/L}$ cinka. Drugi vzorec ponovno razredčimo $20$-krat in izmerimo; prva ocena je okoli $8\,\mathrm{mg/L}$.« -/
theorem primer3_odgovor {γ γ₀ γ' γ₀' : ℝ} (hA : 0.143 = 0.44 * γ) (h : γ₀ * 5.00 = γ * 50.0) (hA' : 0.350 = 0.44 * γ') (h' : γ₀' * 5.00 = γ' * 50.0) :
    |γ₀ - 3.3| ≤ 0.05 ∧ |γ₀' - 8| < 0.5 ∧ 0.20 < γ₀' / 20 ∧ γ₀' / 20 < 0.60 := by
  refine ⟨abs_le.2 ⟨?_, ?_⟩, abs_lt.2 ⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith

example := primer3_odgovor (γ := 0.325) (γ₀ := 3.25) (γ' := 0.350 / 0.44) (γ₀' := 3.5 / 0.44) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Primer 4: fosfat -/

/-- Obrazec: iz izmerjene prepustnosti po zakonu T = 10^(−εbc).
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#primer4-obrazec
besedilo: »$A = -\log_{10} T$, nato $c = \dfrac{A}{\varepsilon\, b}$« -/
theorem primer4_obrazec {T ε b c : ℝ} (hε : 0 < ε) (hb : 0 < b) (h : BL T ε b c) : absorb T = -logb 10 T ∧ c = absorb T / (ε * b) := by
  refine ⟨rfl, ?_⟩
  rw [bl_abs h]; field_simp

example := primer4_obrazec (ε := 2) (b := 1) (c := 3) (by norm_num) (by norm_num) rfl

/-- Korak 1.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#primer4-delez
besedilo: »Prepustnost kot delež: $T = 0{,}316$.« -/
theorem primer4_delez : (31.6 / 100 : ℝ) = 0.316 := by norm_num

/-- Korak 2: pri istem ε in c daljša kiveta poveča absorbanco, enaka absorbanca pa se doseže že pri nižji koncentraciji.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#primer4-kiveta
besedilo: »Daljša kiveta poveča absorbanco, zato izmerimo tudi zelo nizke koncentracije.« -/
theorem primer4_kiveta {T T' ε b b' c c' : ℝ} (hε : 0 < ε) (hb : 0 < b) (hc : 0 < c) (hbb : b < b') (h : BL T ε b c) :
    (BL T' ε b' c → absorb T < absorb T') ∧ (BL T ε b' c' → c' < c) := by
  constructor
  · intro h'; rw [bl_abs h, bl_abs h']; gcongr
  · intro h'
    have e := (bl_abs h).symm.trans (bl_abs h')
    by_contra hh
    have a : ε * b * c < ε * b' * c := by gcongr
    have : ε * b' * c ≤ ε * b' * c' := mul_le_mul_of_nonneg_left (not_lt.1 hh) (by have := hb.trans hbb; positivity)
    linarith

example := (primer4_kiveta (ε := 2) (b := 1) (b' := 5) (c := 3) (c' := 0) (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl).1 rfl
example := (primer4_kiveta (T := 10 ^ (-(2 * 1 * 5) : ℝ)) (T' := 1) (ε := 2) (b := 1) (b' := 5) (c := 5) (c' := 1) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) rfl).2 (by unfold BL; norm_num)

/-- Rezultat.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#primer4-rezultat
besedilo: »$A = -\log_{10} 0{,}316 \approx 0{,}500$ in $c = \dfrac{0{,}500}{2{,}0 \cdot 10^4 \cdot 5{,}00}\,\mathrm{mol/L} = 5{,}0 \cdot 10^{-6}\,\mathrm{mol/L}$.« -/
theorem primer4_rezultat {c : ℝ} (h : BL 0.316 (2.0 * 10 ^ 4) 5.00 c) : |absorb 0.316 - 0.500| < 0.0005 ∧
    0.500 / (2.0 * 10 ^ 4 * 5.00) = (5.0 * 10 ^ (-6 : ℤ) : ℝ) ∧ |c - 5.0 * 10 ^ (-6 : ℤ)| < 0.05 * 10 ^ (-6 : ℤ) := by
  have a := abs_lt.1 a0316
  have b := bl_abs h
  refine ⟨by have := a0316; norm_num at this ⊢; exact this, by norm_num, ?_⟩
  rw [b] at a
  norm_num at a ⊢; rw [abs_lt]; constructor <;> linarith [a.1, a.2]

example := primer4_rezultat (c := absorb 0.316 / (2.0 * 10 ^ 4 * 5.00)) ((absorb_iff (by norm_num)).1 (by field_simp))

/-! ## Pogoste napake in povzetek -/

/-- Pri A = 0,30 je T ≈ 0,50 in vpita približno polovica, ne 30 %.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#napaka-odstotek
besedilo: »Absorbanca je logaritem: $A = 0{,}30$ pomeni $T \approx 0{,}50$, vpije se polovica. Vedno računaj prek $T = 10^{-A}$.« -/
theorem napaka_odstotek {T : ℝ} (hT : 0 < T) (h : absorb T = 0.30) : T = (10 : ℝ) ^ (-absorb T) ∧ |T - 0.50| < 0.005 ∧ |(1 - T) - 0.50| < 0.005 ∧ 1 - T ≠ 0.30 := by
  have e := (absorb_iff hT).1 h
  have a := T_manj (a := 0.30) (T := 0.5) (by norm_num) 3 10 (by norm_num) (by norm_num) (by norm_num)
  have b := T_vec (a := 0.30) (T := 0.504) (by norm_num) 3 10 (by norm_num) (by norm_num) (by norm_num)
  rw [← e] at a b
  refine ⟨(absorb_iff hT).1 rfl, abs_lt.2 ⟨?_, ?_⟩, abs_lt.2 ⟨?_, ?_⟩, fun k => ?_⟩ <;> linarith

example := napaka_odstotek (T := 10 ^ (-0.30 : ℝ)) (by positivity) (absorb_pot _)

/-- Dvojna koncentracija ali pot prepustnost kvadrira; 0,60 → 0,36, ne 0,30.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#napaka-linearna
besedilo: »Če podvojiš $c$ ali $b$, se $T$ ne razpolovi, ampak kvadrira ($0{,}60 \to 0{,}36$). Linearna je le absorbanca.« -/
theorem napaka_linearna {T T₁ T₂ ε b c : ℝ} (h : BL T ε b c) (h₁ : BL T₁ ε b (2 * c)) (h₂ : BL T₂ ε (2 * b) c) : T₁ = T ^ 2 ∧ T₂ = T ^ 2 ∧
    absorb T₁ = 2 * absorb T ∧ (T = 0.60 → T₁ = 0.36 ∧ T₁ ≠ 0.60 / 2) := by
  have e₁ : T₁ = T ^ 2 := by rw [h, h₁, ← rpow_mul_natCast (by norm_num)]; congr 1; push_cast; ring
  refine ⟨e₁, by rw [h, h₂, ← rpow_mul_natCast (by norm_num)]; congr 1; push_cast; ring, by rw [e₁, absorb_pow]; norm_num, fun k => ?_⟩
  rw [e₁, k]; norm_num

/-- pomozno -/
theorem bl_je {T ε b : ℝ} (hT : 0 < T) (hε : 0 < ε) (hb : 0 < b) : BL T ε b (absorb T / (ε * b)) := (absorb_iff hT).1 (by field_simp)

example := napaka_linearna (T := 0.60) (bl_je (ε := 1) (b := 1) (by norm_num) one_pos one_pos) rfl rfl
example := (napaka_linearna (T := 0.60) (bl_je (ε := 1) (b := 1) (by norm_num) one_pos one_pos) rfl rfl).2.2.2 rfl

/-- V kiveti je koncentracija c; ker se količina snovi pri redčenju ohrani, jo za naravni vzorec pomnožimo z V₂/V₁, ki je pri redčenju večji od 1.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#napaka-faktor
besedilo: »S premice odčitaš koncentracijo v kiveti, ne v naravnem vzorcu. Pomnoži s $V_{\text{končni}}/V_{\text{vzorca}}$.« -/
theorem napaka_faktor {c c₀ V₁ V₂ : ℝ} (h1 : 0 < V₁) (h2 : V₁ < V₂) (hc : 0 < c) (h : c₀ * V₁ = c * V₂) : c₀ = c * (V₂ / V₁) ∧ c < c₀ := by
  have e : c₀ = c * (V₂ / V₁) := by field_simp; linarith
  exact ⟨e, by rw [e]; exact lt_mul_of_one_lt_right hc ((one_lt_div h1).2 h2)⟩

example := napaka_faktor (c := 1) (c₀ := 10) (V₁ := 5) (V₂ := 50) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: absorbanca je 0 pri T = 1 in raste, ko prepustnost pada.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#povzetek-definiciji
besedilo: »Prepustnost $T = I/I_0$; absorbanca $A = -\log_{10} T$.« -/
theorem povzetek_definiciji (I I₀ : ℝ) : prep I I₀ = I / I₀ ∧ absorb (prep I I₀) = -logb 10 (I / I₀) ∧ absorb 1 = 0 ∧
    ∀ S T : ℝ, 0 < S → S < T → absorb T < absorb S := ⟨rfl, rfl, by rw [absorb, logb_one, neg_zero], fun _ _ => absorb_lt⟩

example := (povzetek_definiciji 1 2).2.2.2 0.1 0.2 (by norm_num) (by norm_num)

/-- Povzetek: A je linearna v b in v c, prepustnost pa T = e^(−ln 10·ε·b·c).
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#povzetek-zakon
besedilo: »Beer-Lambertov zakon: $A = \varepsilon\, b\, c$; absorbanca je sorazmerna z dolžino poti in koncentracijo, prepustnost pada eksponentno.« -/
theorem povzetek_zakon {T ε b c : ℝ} (h : BL T ε b c) : absorb T = ε * b * c ∧ (∀ r T', BL T' ε (r * b) c → absorb T' = r * absorb T) ∧
    (∀ r T', BL T' ε b (r * c) → absorb T' = r * absorb T) ∧ T = exp (-(log 10 * ε * b * c)) := by
  refine ⟨bl_abs h, fun r T' h' => ?_, fun r T' h' => ?_, ?_⟩
  · rw [bl_abs h, bl_abs h']; ring
  · rw [bl_abs h, bl_abs h']; ring
  · rw [h, rpow_def_of_pos (by norm_num)]; congr 1; ring

example := povzetek_zakon (ε := 2) (b := 1) (c := 3) rfl
example := (povzetek_zakon (ε := 2) (b := 1) (c := 3) rfl).2.1 5 _ rfl
example := (povzetek_zakon (ε := 2) (b := 1) (c := 3) rfl).2.2.1 5 _ rfl

/-! ## Naloga 1: mangan in krom -/

/-- pomozno -/
theorem sistem (c₁ c₂ : ℝ) : (0.698 = 2350 * c₁ + 11 * c₂ ∧ 0.385 = 95 * c₁ + 370 * c₂) ↔ c₁ = 254.025 / 868455 ∧ c₂ = 838.44 / 868455 := by
  constructor
  · rintro ⟨a, b⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; constructor <;> norm_num

/-- Korak 1: absorbance MnO₄⁻ in Cr₂O₇²⁻ se pri vsaki valovni dolžini seštejeta (kiveta 1,00 cm).
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#naloga1-sistem
besedilo: »absorbanci seštevata: $0{,}698 = 2350\,c_1 + 11\,c_2$ in $0{,}385 = 95\,c_1 + 370\,c_2$« -/
theorem naloga1_sistem {c₁ c₂ P₁ P₂ Q₁ Q₂ : ℝ} (p₁ : BL P₁ 2350 1.00 c₁) (p₂ : BL P₂ 11 1.00 c₂) (q₁ : BL Q₁ 95 1.00 c₁) (q₂ : BL Q₂ 370 1.00 c₂)
    (h545 : absorb (P₁ * P₂) = 0.698) (h440 : absorb (Q₁ * Q₂) = 0.385) : 0.698 = 2350 * c₁ + 11 * c₂ ∧ 0.385 = 95 * c₁ + 370 * c₂ := by
  rw [absorb_mul (bl_poz p₁) (bl_poz p₂), bl_abs p₁, bl_abs p₂] at h545
  rw [absorb_mul (bl_poz q₁) (bl_poz q₂), bl_abs q₁, bl_abs q₂] at h440
  constructor <;> linarith

example := naloga1_sistem (c₁ := 254.025 / 868455) (c₂ := 838.44 / 868455) rfl rfl rfl rfl
  (by rw [absorb_mul (by positivity) (by positivity), absorb_pot, absorb_pot]; norm_num)
  (by rw [absorb_mul (by positivity) (by positivity), absorb_pot, absorb_pot]; norm_num)

/-- Korak 2: determinanta matrike sistema ni nič.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#naloga1-determinanta
besedilo: »Determinanta sistema: $D = 2350 \cdot 370 - 11 \cdot 95 = 868\,455$.« -/
theorem naloga1_determinanta : (!![(2350 : ℤ), 11; 95, 370]).det = 2350 * 370 - 11 * 95 ∧ (2350 * 370 - 11 * 95 : ℤ) = 868455 ∧ (868455 : ℤ) ≠ 0 := by
  rw [Matrix.det_fin_two_of]; norm_num

/-- Korak 3.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#naloga1-c1
besedilo: »$c_1 = \dfrac{0{,}698 \cdot 370 - 11 \cdot 0{,}385}{868\,455}\,\mathrm{mol/L} \approx 2{,}925 \cdot 10^{-4}\,\mathrm{mol/L}$.« -/
theorem naloga1_c1 {c₁ c₂ : ℝ} (h : 0.698 = 2350 * c₁ + 11 * c₂ ∧ 0.385 = 95 * c₁ + 370 * c₂) : c₁ = (0.698 * 370 - 11 * 0.385) / 868455 ∧
    |c₁ - 2.925 * 10 ^ (-4 : ℤ)| < 0.0005 * 10 ^ (-4 : ℤ) := by
  rw [((sistem _ _).1 h).1, abs_lt]; norm_num

example := naloga1_c1 ((sistem _ _).2 ⟨rfl, rfl⟩)

/-- Korak 4.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#naloga1-c2
besedilo: »$c_2 = \dfrac{2350 \cdot 0{,}385 - 95 \cdot 0{,}698}{868\,455}\,\mathrm{mol/L} \approx 9{,}654 \cdot 10^{-4}\,\mathrm{mol/L}$.« -/
theorem naloga1_c2 {c₁ c₂ : ℝ} (h : 0.698 = 2350 * c₁ + 11 * c₂ ∧ 0.385 = 95 * c₁ + 370 * c₂) : c₂ = (2350 * 0.385 - 95 * 0.698) / 868455 ∧
    |c₂ - 9.654 * 10 ^ (-4 : ℤ)| < 0.0005 * 10 ^ (-4 : ℤ) := by
  rw [((sistem _ _).1 h).2, abs_lt]; norm_num

example := naloga1_c2 ((sistem _ _).2 ⟨rfl, rfl⟩)

/-- Korak 5: kontrola z zaokroženima koncentracijama.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#naloga1-kontrola
besedilo: »Kontrola pri $545\,\mathrm{nm}$: $2350 \cdot 2{,}925 \cdot 10^{-4} + 11 \cdot 9{,}654 \cdot 10^{-4} \approx 0{,}687 + 0{,}011 = 0{,}698$.« -/
theorem naloga1_kontrola : |(2350 * (2.925 * 10 ^ (-4 : ℤ)) : ℝ) - 0.687| < 0.0005 ∧ |(11 * (9.654 * 10 ^ (-4 : ℤ)) : ℝ) - 0.011| < 0.0005 ∧
    (0.687 + 0.011 : ℝ) = 0.698 ∧ |(2350 * (2.925 * 10 ^ (-4 : ℤ)) + 11 * (9.654 * 10 ^ (-4 : ℤ)) : ℝ) - 0.698| < 0.0005 := by
  simp only [abs_lt]; norm_num

/-- Korak 6: množina, masa (mg) in masni delež (%) mangana v 1,000 g jekla; vsak MnO₄⁻ ima en atom Mn.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#naloga1-mangan
besedilo: »Mangan: $n = 2{,}925 \cdot 10^{-4} \cdot 0{,}2500\,\mathrm{mol} \approx 7{,}31 \cdot 10^{-5}\,\mathrm{mol}$, $m = 7{,}31 \cdot 10^{-5} \cdot 54{,}94\,\mathrm{g} \approx 4{,}02\,\mathrm{mg}$, $w = 0{,}402\,\%$.« -/
theorem naloga1_mangan {c₁ c₂ n m w : ℝ} (h : 0.698 = 2350 * c₁ + 11 * c₂ ∧ 0.385 = 95 * c₁ + 370 * c₂) (hn : n = c₁ * 0.2500) (hm : m = n * 54.94)
    (hw : w = 100 * (m / 1.000)) : |n - 7.31 * 10 ^ (-5 : ℤ)| < 0.005 * 10 ^ (-5 : ℤ) ∧ |1000 * m - 4.02| < 0.005 ∧ |w - 0.402| < 0.0005 := by
  rw [hw, hm, hn, ((sistem _ _).1 h).1]; simp only [abs_lt]; norm_num

example := naloga1_mangan ((sistem _ _).2 ⟨rfl, rfl⟩) rfl rfl rfl

/-- Korak 7: vsak Cr₂O₇²⁻ ima dva atoma Cr.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#naloga1-krom
besedilo: »Krom: vsak $\mathrm{Cr_2O_7^{2-}}$ ima dva atoma Cr, zato $n(\mathrm{Cr}) = 2 \cdot 9{,}654 \cdot 10^{-4} \cdot 0{,}2500\,\mathrm{mol} \approx 4{,}83 \cdot 10^{-4}\,\mathrm{mol}$, $m \approx 25{,}1\,\mathrm{mg}$, $w \approx 2{,}51\,\%$.« -/
theorem naloga1_krom {c₁ c₂ n m w : ℝ} (h : 0.698 = 2350 * c₁ + 11 * c₂ ∧ 0.385 = 95 * c₁ + 370 * c₂) (hn : n = 2 * (c₂ * 0.2500)) (hm : m = n * 52.00)
    (hw : w = 100 * (m / 1.000)) : |n - 4.83 * 10 ^ (-4 : ℤ)| < 0.005 * 10 ^ (-4 : ℤ) ∧ |1000 * m - 25.1| < 0.05 ∧ |w - 2.51| < 0.005 := by
  rw [hw, hm, hn, ((sistem _ _).1 h).2]; simp only [abs_lt]; norm_num

example := naloga1_krom ((sistem _ _).2 ⟨rfl, rfl⟩) rfl rfl rfl

/-- Odgovor: masna deleža v % iz izmerjenih absorbanc.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#naloga1-odgovor
besedilo: »jeklo vsebuje okoli $0{,}40\,\%$ mangana in $2{,}51\,\%$ kroma.« -/
theorem naloga1_odgovor {c₁ c₂ : ℝ} (h : 0.698 = 2350 * c₁ + 11 * c₂ ∧ 0.385 = 95 * c₁ + 370 * c₂) :
    |100 * (c₁ * 0.2500 * 54.94 / 1.000) - 0.40| < 0.005 ∧ |100 * (2 * (c₂ * 0.2500) * 52.00 / 1.000) - 2.51| < 0.005 := by
  rw [((sistem _ _).1 h).1, ((sistem _ _).1 h).2]; simp only [abs_lt]; norm_num

example := naloga1_odgovor ((sistem _ _).2 ⟨rfl, rfl⟩)

/-! ## Naloga 2: izpeljava in sipana svetloba -/

/-- Korak 2: relativna sprememba jakosti dI/I je odvod ln I, enak −kc.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#naloga2-plast
besedilo: »Plast $\mathrm{d}x$ vpije delež, sorazmeren s koncentracijo: $\mathrm{d}I/I = -k\,c\,\mathrm{d}x$.« -/
theorem naloga2_plast {k c b I₀ : ℝ} {I : ℝ → ℝ} (S : Snop (k * c) b I₀ I) : ∀ x ∈ Set.Icc 0 b, 0 < I x ∧
    HasDerivWithinAt (fun x => log (I x)) (-(k * c)) (Set.Icc 0 b) x := by
  intro x hx
  have p : 0 < I x := by rw [snop_res S x hx]; have := S.poz; positivity
  refine ⟨p, ((S.odv x hx).log p.ne').congr_deriv ?_⟩
  field_simp

example := naloga2_plast (k := 2) (c := 3) (snop_je (K := 2 * 3) (b := 1) one_pos zero_le_one) 1 ⟨zero_le_one, le_rfl⟩

/-- Korak 3: integral −kc od 0 do b je ln I − ln I₀; z desetiškim logaritmom sledi zakon.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#naloga2-integracija
besedilo: »Integracija od $I_0$ do $I$ in od $0$ do $b$: $\ln(I_0/I) = k\,c\,b$; z $\log_{10}$ je $A = \varepsilon\,b\,c$, $\varepsilon = k/\ln 10$.« -/
theorem naloga2_integracija {k c b I₀ : ℝ} {I : ℝ → ℝ} (S : Snop (k * c) b I₀ I) : ∫ _ in (0 : ℝ)..b, -(k * c) = log (I b) - log I₀ ∧
    log (I₀ / I b) = k * c * b ∧ ∃ ε, ε = k / log 10 ∧ absorb (prep (I b) I₀) = ε * b * c := by
  have h := snop_ln S
  refine ⟨?_, h.2.1, _, rfl, by rw [h.2.2]; ring⟩
  have e := h.2.1
  rw [log_div S.poz.ne' h.1.ne'] at e
  rw [intervalIntegral.integral_const, smul_eq_mul]; linarith

example := naloga2_integracija (k := 2) (c := 3) (snop_je (K := 2 * 3) (b := 1) one_pos zero_le_one)

/-- Korak 4: odstopanje je negativno, ker se razmerje v imenovalcu poveča bolj.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#naloga2-odstopanje
besedilo: »S sipano svetlobo $I_\mathrm{s}$ detektor meri $A_\mathrm{izm} = \log_{10}\dfrac{I_0 + I_\mathrm{s}}{I + I_\mathrm{s}}$. Ker je $I_\mathrm{s}$ v imenovalcu relativno pomembnejši ($I < I_0$), je $A_\mathrm{izm} < A$: odstopanje je negativno.« -/
theorem naloga2_odstopanje {I I₀ Is : ℝ} (h : 0 < I) (h' : I < I₀) (hs : 0 < Is) : izm I I₀ Is = logb 10 ((I₀ + Is) / (I + Is)) ∧ Is / I₀ < Is / I ∧
    izm I I₀ Is < absorb (prep I I₀) ∧ izm I I₀ Is - absorb (prep I I₀) < 0 :=
  ⟨rfl, div_lt_div_of_pos_left hs h h', (sipana_raz h h' hs).2.2, sub_neg.2 (sipana_raz h h' hs).2.2⟩

example := naloga2_odstopanje (I := 1) (I₀ := 2) (Is := 1) (by norm_num) (by norm_num) (by norm_num)

/-- Izmerjena absorbanca pri 1 % sipane svetlobe je odvisna le od T.
pomozno -/
theorem izm_1 {I I₀ : ℝ} (h' : 0 < I₀) : izm I I₀ (0.01 * I₀) = absorb ((prep I I₀ + 0.01) / 1.01) := by
  rw [izm_abs]; congr 1; unfold prep; field_simp; ring

/-- pomozno -/
theorem a05 {T : ℝ} (h1 : 0.3162 < T) (h2 : T < 0.3163) : 0.4905 < absorb ((T + 0.01) / 1.01) ∧ absorb ((T + 0.01) / 1.01) < 0.491 := by
  have a := A_vec (T := 0.3263 / 1.01) (by norm_num) 26 53 (by norm_num) (by norm_num)
  have b := A_manj (T := 0.3262 / 1.01) (by norm_num) 27 55 (by norm_num) (by norm_num)
  have c := absorb_lt (S := (T + 0.01) / 1.01) (T := 0.3263 / 1.01) (by positivity) (by gcongr; linarith)
  have d := absorb_lt (S := 0.3262 / 1.01) (T := (T + 0.01) / 1.01) (by norm_num) (by gcongr; linarith)
  norm_num at a b
  constructor <;> linarith

/-- Korak 5: prava A = 0,50, sipana svetloba 1,0 % od I₀; napaka glede na pravo vrednost.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#naloga2-pol
besedilo: »Pri $A = 0{,}50$ je $I/I_0 = 0{,}316$: $A_\mathrm{izm} = \log_{10}(1{,}01/0{,}326) \approx 0{,}491$, napaka okoli $2\,\%$.« -/
theorem naloga2_pol {I I₀ : ℝ} (h : 0 < I) (h' : 0 < I₀) (hA : absorb (prep I I₀) = 0.50) : |prep I I₀ - 0.316| < 0.0005 ∧
    |logb 10 (1.01 / 0.326) - 0.491| < 0.0005 ∧ |izm I I₀ (0.01 * I₀) - 0.491| < 0.0005 ∧ |(0.50 - izm I I₀ (0.01 * I₀)) / 0.50 - 0.02| < 0.005 := by
  have p : 0 < prep I I₀ := div_pos h h'
  have e := (absorb_iff p).1 hA
  have a := T_manj (a := 0.50) (T := 0.3162) (by norm_num) 1 2 (by norm_num) (by norm_num) (by norm_num)
  have b := T_vec (a := 0.50) (T := 0.3163) (by norm_num) 1 2 (by norm_num) (by norm_num) (by norm_num)
  rw [← e] at a b
  have m := a05 a b
  have u := A_vec (T := 0.326 / 1.01) (by norm_num) 26 53 (by norm_num) (by norm_num)
  have v := A_manj (T := 0.326 / 1.01) (by norm_num) 28 57 (by norm_num) (by norm_num)
  rw [absorb_inv] at u v
  rw [izm_1 h']
  norm_num at u v m ⊢
  refine ⟨abs_lt.2 ⟨by linarith, by linarith⟩, abs_lt.2 ⟨by linarith, by linarith⟩, abs_lt.2 ⟨by linarith [m.1], by linarith [m.2]⟩,
    abs_lt.2 ⟨by linarith [m.2], by linarith [m.1]⟩⟩

example := naloga2_pol (I := 10 ^ (-0.50 : ℝ)) (I₀ := 1) (by positivity) one_pos (by rw [prep, div_one]; exact absorb_pot _)

/-- Korak 6: prava A = 2,00.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#naloga2-dva
besedilo: »Pri $A = 2{,}00$ je $I/I_0 = 0{,}0100$: $A_\mathrm{izm} = \log_{10}(1{,}01/0{,}0200) \approx 1{,}70$, napaka $15\,\%$.« -/
theorem naloga2_dva {I I₀ : ℝ} (h : 0 < I) (h' : 0 < I₀) (hA : absorb (prep I I₀) = 2.00) : prep I I₀ = 0.0100 ∧
    izm I I₀ (0.01 * I₀) = logb 10 (1.01 / 0.0200) ∧ |izm I I₀ (0.01 * I₀) - 1.70| < 0.005 ∧
    |(2.00 - izm I I₀ (0.01 * I₀)) / 2.00 - 0.15| < 0.005 := by
  have p : 0 < prep I I₀ := div_pos h h'
  have e : prep I I₀ = 0.0100 := by
    rw [(absorb_iff p).1 hA, show (-2.00 : ℝ) = ((-2 : ℤ) : ℝ) by norm_num, rpow_intCast]; norm_num
  have g : izm I I₀ (0.01 * I₀) = absorb (0.02 / 1.01) := by rw [izm_1 h', e]; norm_num
  have a := A_vec (T := 0.02 / 1.01) (by norm_num) 63 37 (by norm_num) (by norm_num)
  have b := A_manj (T := 0.02 / 1.01) (by norm_num) 46 27 (by norm_num) (by norm_num)
  refine ⟨e, by rw [g, absorb_inv]; norm_num, ?_, ?_⟩
  · rw [g]; norm_num at a b ⊢; exact abs_lt.2 ⟨by linarith, by linarith⟩
  · rw [g]; norm_num at a b ⊢; exact abs_lt.2 ⟨by linarith, by linarith⟩

example := naloga2_dva (I := 10 ^ (-2.00 : ℝ)) (I₀ := 1) (by positivity) one_pos (by rw [prep, div_one]; exact absorb_pot _)

/-- Odgovor: izmerjena absorbanca je prenizka; pri isti sipani svetlobi primanjkljaj raste s pravo absorbanco, izmerjena pa ne preseže log₁₀((I₀ + Is)/Is).
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#naloga2-odgovor
besedilo: »sipana svetloba zniža izmerjeno absorbanco, najbolj pri velikih $A$« -/
theorem naloga2_odgovor {I J I₀ Is : ℝ} (hJ : 0 < J) (h : J < I) (h' : I < I₀) (hs : 0 < Is) : izm I I₀ Is < absorb (prep I I₀) ∧
    absorb (prep I I₀) < absorb (prep J I₀) ∧ absorb (prep I I₀) - izm I I₀ Is < absorb (prep J I₀) - izm J I₀ Is ∧
    izm J I₀ Is < logb 10 ((I₀ + Is) / Is) := by
  have hI := hJ.trans h
  have p := hI.trans h'
  refine ⟨(sipana_raz hI h' hs).2.2, absorb_lt (div_pos hJ p) (div_lt_div_of_pos_right h p), ?_, ?_⟩
  · have k := (sipana_raz hJ h hs).2.2
    have a : absorb (prep J I₀) = absorb (prep J I) + absorb (prep I I₀) := by
      rw [← absorb_mul (S := prep J I) (T := prep I I₀) (div_pos hJ hI) (div_pos hI p)]; congr 1; unfold prep; field_simp
    have b : izm J I₀ Is = izm J I Is + izm I I₀ Is := by
      rw [izm_abs, izm_abs, izm_abs, ← absorb_mul (by positivity) (by positivity)]; congr 1; field_simp
    linarith
  · exact logb_lt_logb (by norm_num) (by positivity) (div_lt_div_of_pos_left (by positivity) hs (by linarith))

example := naloga2_odgovor (J := 1) (I := 2) (I₀ := 3) (Is := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Kviz 2: 0,32 je prepustnost pri A = 0,50.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#kviz-prepustnost
besedilo: »$0{,}32$ je prepustnost $T = 10^{-0{,}50}$, ne absorbanca.« -/
theorem kviz_prepustnost {T : ℝ} (h : BL T (2.0 * 10 ^ 4) 1.00 (2.5 * 10 ^ (-5 : ℤ))) : T = (10 : ℝ) ^ (-0.50 : ℝ) ∧ |T - 0.32| < 0.005 ∧
    absorb T = 0.50 ∧ absorb T ≠ 0.32 := by
  have e : absorb T = 0.50 := by rw [bl_abs h]; norm_num
  have t := (absorb_iff (bl_poz h)).1 e
  have a := T_manj (a := 0.50) (T := 0.3162) (by norm_num) 1 2 (by norm_num) (by norm_num) (by norm_num)
  have b := T_vec (a := 0.50) (T := 0.3163) (by norm_num) 1 2 (by norm_num) (by norm_num) (by norm_num)
  rw [← t] at a b
  exact ⟨t, abs_lt.2 ⟨by linarith, by linarith⟩, e, by rw [e]; norm_num⟩

example := kviz_prepustnost rfl

/-- Kviz 2: deljenje s koncentracijo da 8,0·10⁸, množenje 0,50.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#kviz-deljenje
besedilo: »S koncentracijo si delil namesto množil. Velja $A = \varepsilon\, b\, c$.« -/
theorem kviz_deljenje {T : ℝ} (h : BL T (2.0 * 10 ^ 4) 1.00 (2.5 * 10 ^ (-5 : ℤ))) : (2.0 * 10 ^ 4 * 1.00 / (2.5 * 10 ^ (-5 : ℤ)) : ℝ) = 8.0 * 10 ^ 8 ∧
    absorb T = 2.0 * 10 ^ 4 * 1.00 * (2.5 * 10 ^ (-5 : ℤ)) ∧ absorb T ≠ 8.0 * 10 ^ 8 := by
  refine ⟨by norm_num, bl_abs h, by rw [bl_abs h]; norm_num⟩

example := kviz_deljenje rfl

/-- Kviz 2: pravilni odgovor.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#kviz-absorbanca
besedilo: »$A = 2{,}0 \cdot 10^4 \cdot 1{,}00 \cdot 2{,}5 \cdot 10^{-5} = 0{,}50$.« -/
theorem kviz_absorbanca {T : ℝ} (h : BL T (2.0 * 10 ^ 4) 1.00 (2.5 * 10 ^ (-5 : ℤ))) : absorb T = 2.0 * 10 ^ 4 * 1.00 * (2.5 * 10 ^ (-5 : ℤ)) ∧
    absorb T = 0.50 := ⟨bl_abs h, by rw [bl_abs h]; norm_num⟩

example := kviz_absorbanca rfl

/-- Kviz 3: druga enaka plast prepusti delež T od že oslabljene svetlobe, torej T² in ne T/2 (razen če je T = 1/2).
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#kviz-delez
besedilo: »Sorazmerna z debelino je absorbanca, ne prepustnost. Druga plast prepusti delež od že oslabljene svetlobe.« -/
theorem kviz_delez {T T' ε b c : ℝ} (h : BL T ε b c) (h' : BL T' ε (2 * b) c) : absorb T' = 2 * absorb T ∧ T' = T * T ∧ (T' = T / 2 ↔ T = 1 / 2) := by
  have e := (napaka_linearna h rfl h').2.1
  refine ⟨by rw [e, absorb_pow]; norm_num, by rw [e]; ring, ?_⟩
  have := bl_poz h
  rw [e]; constructor
  · intro k; have : T * (T - 1 / 2) = 0 := by linarith
    rcases mul_eq_zero.1 this with k | k <;> linarith
  · rintro rfl; norm_num

example := kviz_delez (ε := 2) (b := 1) (c := 3) rfl rfl

/-- Kviz 3: daljša pot, manjša prepustnost.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#kviz-pot
besedilo: »Daljša pot pomeni več molekul na poti žarka, zato se vpije več svetlobe.« -/
theorem kviz_pot {T T' ε b b' c : ℝ} (hε : 0 < ε) (hc : 0 < c) (hb : b < b') (h : BL T ε b c) (h' : BL T' ε b' c) : b * c < b' * c ∧ T' < T ∧
    1 - T < 1 - T' := by
  have : T' < T := by
    rw [h, h']; refine rpow_lt_rpow_of_exponent_lt (by norm_num) (neg_lt_neg ?_); gcongr
  exact ⟨by gcongr, this, by linarith⟩

example := kviz_pot (ε := 2) (b := 1) (b' := 2) (c := 3) (by norm_num) (by norm_num) (by norm_num) rfl rfl

/-- Kviz 3: pravilni odgovor.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#kviz-kvadrat
besedilo: »$A$ se podvoji z $0{,}222$ na $0{,}444$, kar da $T = 0{,}36$. Deleži se množijo, ne delijo.« -/
theorem kviz_kvadrat {T' ε b c : ℝ} (h : BL 0.60 ε b c) (h' : BL T' ε (2 * b) c) : |absorb 0.60 - 0.222| < 0.0005 ∧ absorb T' = 2 * absorb 0.60 ∧
    |absorb T' - 0.444| < 0.0005 ∧ T' = 0.60 * 0.60 ∧ T' = 0.36 ∧ T' ≠ 0.60 / 2 := by
  have k := kviz_delez h h'
  have e : T' = 0.36 := by rw [k.2.1]; norm_num
  refine ⟨by have := a06; norm_num at this ⊢; exact this, k.1, by rw [e]; exact a036, k.2.1, e, by rw [e]; norm_num⟩

example := kviz_kvadrat (bl_je (ε := 1) (b := 1) (by norm_num) one_pos one_pos) rfl

/-- Kviz 4: pri stalnih ε in b je zakon A = εbc umeritvena premica A = kc z naklonom k = εb.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#kviz-premica
besedilo: »Obe metodi temeljita na istem zakonu $A = \varepsilon\, b\, c$ oziroma umeritveni premici $A = k\,c$.« -/
theorem kviz_premica (ε b : ℝ) : ∃ k, k = ε * b ∧ ∀ T c, BL T ε b c → absorb T = k * c := ⟨_, rfl, fun _ _ h => bl_abs h⟩

example := kviz_premica 2 1
example := (kviz_premica 2 1).choose_spec.2 _ 3 rfl

/-- Kviz 5: daljša kiveta absorbanco poveča, krajša ali razredčitev (f > 1) jo zmanjša.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#kviz-kiveta
besedilo: »Daljša kiveta absorbanco še poveča. Pri premočnem vzorcu potrebuješ krajšo kiveto ali razredčitev.« -/
theorem kviz_kiveta {T T' ε b c : ℝ} (hε : 0 < ε) (hb : 0 < b) (hc : 0 < c) (h : BL T ε b c) : (∀ b', b < b' → BL T' ε b' c → absorb T < absorb T') ∧
    (∀ b', b' < b → BL T' ε b' c → absorb T' < absorb T) ∧ ∀ f, 1 < f → BL T' ε b (c / f) → absorb T' < absorb T := by
  refine ⟨fun b' hh h' => ?_, fun b' hh h' => ?_, fun f hf h' => ?_⟩ <;> rw [bl_abs h, bl_abs h']
  · gcongr
  · gcongr
  · have := div_lt_self hc hf; gcongr

example := (kviz_kiveta (ε := 2) (b := 1) (c := 3) (by norm_num) (by norm_num) (by norm_num) rfl).1 2 (by norm_num) rfl
example := (kviz_kiveta (ε := 2) (b := 1) (c := 3) (by norm_num) (by norm_num) (by norm_num) rfl).2.1 0.5 (by norm_num) rfl
example := (kviz_kiveta (ε := 2) (b := 1) (c := 3) (by norm_num) (by norm_num) (by norm_num) rfl).2.2 2 (by norm_num) rfl

/-- Kviz 5: pri A = 1,8 je razredčeni vzorec v območju do 1,0 natanko pri f ≥ 1,8 (po zakonu); koncentracija izvirnega je f-kratnik izmerjene.
trditev: UNI-ULFKKT-ANAL2/spektrometricne-metode#kviz-razredcitev
besedilo: »Z razredčitvijo spraviš $A$ v linearno območje; koncentracijo v izvirnem vzorcu dobiš z množenjem s faktorjem razredčitve.« -/
theorem kviz_razredcitev {T T' ε b c c' f : ℝ} (hf : 0 < f) (h : BL T ε b c) (hA : absorb T = 1.8) (hc : c' = c / f) (h' : BL T' ε b c') :
    (absorb T' ≤ 1.0 ↔ 1.8 ≤ f) ∧ c = f * c' := by
  have e : absorb T' = 1.8 / f := by rw [← hA, bl_abs h, bl_abs h', hc]; ring
  refine ⟨?_, by rw [hc]; field_simp⟩
  rw [e, div_le_iff₀ hf]; norm_num

example := kviz_razredcitev (ε := 1.8) (b := 1) (c := 1) (f := 2) (by norm_num) rfl (by rw [absorb_pot]; norm_num) rfl rfl

end Evklid.Lekcije.UNI_ULFKKT_ANAL2.SpektrometricneMetode
