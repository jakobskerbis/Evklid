/-
vir: content/lessons/MAT-SS-2/logaritem.md
sha256: f7c7bed9eb47ed7e5de1e2966e851b698f50c96c226ffee4e013d68ac2b14e73
Model: ln je `Real.log`, logₐ je `Real.logb a` (= ln x / ln a), desetiški log je `Real.logb 10`, e je `Real.exp 1`. V Leanu so po dogovoru
  definirani tudi log 0 = 0, log(−x) = log x in log₁ x = 0, zato »logaritem ne obstaja« pomeni: noben eksponent ne da tega števila. ⁿ√x je
  x^(1/n). »≈ v« pomeni interval pol enote zadnjega mesta okoli v; kjer lekcija računa z že zaokroženima log 2 in log 3, je meja navedena v
  izreku. Rast alg »na teden« je zaporedje pri celih tednih. Enote (m², hPa, km, m/s, dB, W/m², cm,
  mol/L) so izpuščene; I₀ = 10⁻¹². Zrcaljenje čez y = x je zamenjava koordinat (`Prod.swap`).
Ni v Leanu: definiciji logaritma in zapisov log, ln (dokazani so ekvivalenca z aˣ = b in enoličnost); uvodna zgodba; besedila nalog,
  vprašanja in ponujeni odgovori; navodila za računalo in postopek; točkovanje; razlaga oznak; risbe in simulacija kot dejanje (dokazane so
  oznake na skali, točke in zrcaljenje); besedne razlage (»operacija se spusti za stopnjo nižje«, »za logaritem vsote ni pravila«: dokazano
  je, kdaj enakost velja); pH, decibeli in tlak kot naravoslovna dejstva (dokazani so računi); podatki v Primeru 6 so izmišljeni.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_2.Logaritem
open Finset Filter
open Real (logb)

/-! ## Pomožne trditve: numerične meje -/
/-- Pomožno: meje za log(1 − x) iz vrste −∑ xᵏ/k (|x| < 1, n členov).
pomozno -/
theorem log_vrsta (x : ℝ) (hx : |x| < 1) (n : ℕ) : -(∑ i ∈ range n, x ^ (i + 1) / (i + 1)) - |x| ^ (n + 1) / (1 - |x|) ≤ Real.log (1 - x) ∧
    Real.log (1 - x) ≤ -(∑ i ∈ range n, x ^ (i + 1) / (i + 1)) + |x| ^ (n + 1) / (1 - |x|) := by
  have h := Real.abs_log_sub_add_sum_range_le hx n
  rw [abs_le] at h
  constructor <;> linarith [h.1, h.2]
/-- Pomožno: 0,6931471803 < ln 2 < 0,6931471808 (Mathlib).
pomozno -/
theorem ln2 : 0.6931471803 < Real.log 2 ∧ Real.log 2 < 0.6931471808 :=
  ⟨Real.log_two_gt_d9, Real.log_two_lt_d9⟩
/-- Pomožno: 1,098612 < ln 3 < 1,098613 (ln 3 = 2 ln 2 + ln(1 − 1/4)).
pomozno -/
theorem ln3 : 1.098612 < Real.log 3 ∧ Real.log 3 < 1.098613 := by
  have h := log_vrsta (1 / 4) (by norm_num [abs_of_pos]) 14
  norm_num [Finset.sum_range_succ, abs_of_pos] at h
  have e : Real.log 3 = 2 * Real.log 2 + Real.log (3 / 4) := by
    rw [Real.log_div (by norm_num) (by norm_num), show (4 : ℝ) = 2 ^ 2 by norm_num, Real.log_pow]; push_cast; ring
  obtain ⟨l1, l2⟩ := ln2
  constructor <;> linarith [h.1, h.2]
/-- Pomožno: 1,609437 < ln 5 < 1,609438 (ln 5 = 2 ln 2 − ln(1 − 1/5)).
pomozno -/
theorem ln5 : 1.609437 < Real.log 5 ∧ Real.log 5 < 1.609438 := by
  have h := log_vrsta (1 / 5) (by norm_num [abs_of_pos]) 12
  norm_num [Finset.sum_range_succ, abs_of_pos] at h
  have e : Real.log 5 = 2 * Real.log 2 - Real.log (4 / 5) := by
    rw [Real.log_div (by norm_num) (by norm_num), show (4 : ℝ) = 2 ^ 2 by norm_num, Real.log_pow]; push_cast; ring
  obtain ⟨l1, l2⟩ := ln2
  constructor <;> linarith [h.1, h.2]
/-- Pomožno: 1,945910 < ln 7 < 1,945911 (ln 7 = 3 ln 2 + ln(1 − 1/8)).
pomozno -/
theorem ln7 : 1.945910 < Real.log 7 ∧ Real.log 7 < 1.945911 := by
  have h := log_vrsta (1 / 8) (by norm_num [abs_of_pos]) 10
  norm_num [Finset.sum_range_succ, abs_of_pos] at h
  have e : Real.log 7 = 3 * Real.log 2 + Real.log (7 / 8) := by
    rw [Real.log_div (by norm_num) (by norm_num), show (8 : ℝ) = 2 ^ 3 by norm_num, Real.log_pow]; push_cast; ring
  obtain ⟨l1, l2⟩ := ln2
  constructor <;> linarith [h.1, h.2]
/-- Pomožno: ln 10 = ln 2 + ln 5 in 2,3025841 < ln 10 < 2,3025852.
pomozno -/
theorem ln10 : Real.log 10 = Real.log 2 + Real.log 5 ∧ 2.3025841 < Real.log 10 ∧ Real.log 10 < 2.3025852 := by
  have e : Real.log 10 = Real.log 2 + Real.log 5 := by
    rw [← Real.log_mul (by norm_num) (by norm_num)]; norm_num
  obtain ⟨l1, l2⟩ := ln2
  obtain ⟨l3, l4⟩ := ln5
  exact ⟨e, by linarith, by linarith⟩
/-- Pomožno: meje kvocienta: iz a₁ < a < a₂, b₁ < b < b₂ (a₁ ≥ 0, b₁ > 0) sledi a₁/b₂ < a/b < a₂/b₁.
pomozno -/
theorem kvocient {a b a₁ a₂ b₁ b₂ : ℝ} (ha₁ : 0 ≤ a₁) (hb₁ : 0 < b₁) (h1 : a₁ < a) (h2 : a < a₂) (h3 : b₁ < b) (h4 : b < b₂) :
    a₁ / b₂ < a / b ∧ a / b < a₂ / b₁ := by
  have hb : 0 < b := by linarith
  have hb2 : 0 < b₂ := by linarith
  constructor
  · rw [div_lt_div_iff₀ hb2 hb]; nlinarith
  · rw [div_lt_div_iff₀ hb hb₁]; nlinarith
/-- Pomožno: 0,30102996 < log 2 < 0,30103015 (desetiški).
pomozno -/
theorem lg2 : 0.30102996 < logb 10 2 ∧ logb 10 2 < 0.30103015 := by
  obtain ⟨a1, a2⟩ := ln2
  obtain ⟨_, b1, b2⟩ := ln10
  have q := kvocient (by norm_num) (by norm_num) a1 a2 b1 b2
  rw [logb]; constructor <;> linarith [q.1, q.2]
/-- Pomožno: 0,4771205 < log 3 < 0,477122 (desetiški).
pomozno -/
theorem lg3 : 0.4771205 < logb 10 3 ∧ logb 10 3 < 0.477122 := by
  obtain ⟨a1, a2⟩ := ln3
  obtain ⟨_, b1, b2⟩ := ln10
  have q := kvocient (by norm_num) (by norm_num) a1 a2 b1 b2
  rw [logb]; constructor <;> linarith [q.1, q.2]
/-- Pomožno: logₐ potence a: logₐ(aˣ) = x (a > 0, a ≠ 1).
pomozno -/
theorem log_pot (a x : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : logb a (a ^ x) = x :=
  Real.logb_rpow ha ha1
/-- Pomožno (za približke potenc): če je e·q = p in aᵠ < yᵖ < bᵠ (y > 0, b ≥ 0), je a < y^e < b.
pomozno -/
theorem koren_med {y a b e : ℝ} {p : ℤ} {q : ℕ} (hy : 0 < y) (hb : 0 ≤ b) (he : e * q = p) (h1 : a ^ q < y ^ p) (h2 : y ^ p < b ^ q) :
    a < y ^ e ∧ y ^ e < b := by
  have hz0 : 0 ≤ y ^ e := Real.rpow_nonneg hy.le e
  have hz : (y ^ e) ^ q = y ^ p := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hy.le, he, Real.rpow_intCast]
  constructor
  · by_contra h
    have := pow_le_pow_left₀ hz0 (not_lt.mp h) q
    linarith
  · by_contra h
    have := pow_le_pow_left₀ hb (not_lt.mp h) q
    linarith
/-- Če je aˣ = b (a > 0, a ≠ 1), je logₐ b = x.
pomozno -/
theorem vr {a b x : ℝ} (ha : 0 < a) (ha1 : a ≠ 1) (h : a ^ x = b) : logb a b = x := h ▸ log_pot a x ha ha1
/-- Pomožno: log 5 = 1 − log 2, log 20 = 1 + log 2, log 50 = 2 − log 2.
pomozno -/
theorem lgx : logb 10 5 = 1 - logb 10 2 ∧ logb 10 20 = 1 + logb 10 2 ∧ logb 10 50 = 2 - logb 10 2 := by
  have e : logb 10 10 = 1 := Real.logb_self_eq_one (by norm_num)
  have f : logb 10 (10 ^ 2) = 2 := by rw [Real.logb_pow, e]; norm_num
  have d := fun x y : ℝ => Real.logb_div (b := 10) (x := x) (y := y)
  exact ⟨by rw [← e, ← d _ _ (by norm_num) (by norm_num)]; norm_num, by rw [← e, ← Real.logb_mul (by norm_num) (by norm_num)]; norm_num,
    by rw [show (50 : ℝ) = 10 ^ 2 / 2 by norm_num, d _ _ (by norm_num) (by norm_num), f]⟩
/-- Pomožno: ln 20 = 2 ln 2 + ln 5 in 2,995731 < ln 20 < 2,995733.
pomozno -/
theorem ln20 : Real.log 20 = 2 * Real.log 2 + Real.log 5 ∧ 2.995731 < Real.log 20 ∧ Real.log 20 < 2.995733 := by
  have e : Real.log 20 = 2 * Real.log 2 + Real.log 5 := by
    rw [show (20 : ℝ) = 2 ^ 2 * 5 by norm_num, Real.log_mul (by norm_num) (by norm_num), Real.log_pow]; norm_num
  exact ⟨e, by linarith [ln2.1, ln5.1], by linarith [ln2.2, ln5.2]⟩
/-- Uvod: površina alg, ki je danes 1 in se vsak teden podvoji, je po n tednih 2ⁿ.
trditev: MAT-SS-2/logaritem#alge
besedilo: »Danes pokrivajo $1\,\text{m}^2$, čez $x$ tednov torej $2^x\,\text{m}^2$« -/
theorem alge (p : ℕ → ℝ) (h0 : p 0 = 1) (h : ∀ n, p (n + 1) = 2 * p n) (n : ℕ) : p n = 2 ^ n := by
  induction n with
  | zero => simpa using h0
  | succ n ih => rw [h, ih, pow_succ]; ring
example := alge (fun n => 2 ^ n) (by norm_num) (fun n => by ring) 3

/-! ## Razlaga 1–4: definicija in osnovne zveze -/
/-- Razlaga 1 (definicija, Povzetek, ustno vprašanje 1): za a > 0, a ≠ 1, b > 0 je logₐ b = x ⟺ aˣ = b.
trditev: MAT-SS-2/logaritem#definicija
besedilo: »$\log_a b = x \iff a^x = b$; $a > 0$, $a \ne 1$, $b > 0$« -/
theorem definicija (a b x : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hb : 0 < b) :
    logb a b = x ↔ a ^ x = b := Real.logb_eq_iff_rpow_eq ha ha1 hb
example := definicija (ha := (by norm_num : (0 : ℝ) < 2)) (ha1 := (by norm_num : (2 : ℝ) ≠ 1)) (hb := (by norm_num : (0 : ℝ) < 32))
/-- Razlaga 1, Povzetek in Ustno vprašanje 1: za a > 0, a ≠ 1, b > 0 je logₐ b = x ⟺ aˣ = b.
trditev: MAT-SS-2/logaritem#definicija-ekv
besedilo: »\log_a b = x \iff a^x = b« -/
theorem definicija_ekv (a b x : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hb : 0 < b) : logb a b = x ↔ a ^ x = b := definicija a b x ha ha1 hb
example := definicija_ekv 2 32 5 (by norm_num) (by norm_num) (by norm_num)
/-- Razlaga 1: log₂ 32 = 5 (2⁵ = 32) in log₃(1/9) = −2 (3⁻² = 1/9).
trditev: MAT-SS-2/logaritem#definicija-primera
besedilo: »Na primer $\log_2 32 = 5$, ker je $2^5 = 32$, in $\log_3 \dfrac{1}{9} = -2$, ker je $3^{-2} = \dfrac{1}{9}$.« -/
theorem definicija_primera : logb 2 32 = 5 ∧ logb 3 (1 / 9) = -2 := by
  exact ⟨vr (by norm_num) (by norm_num) (by norm_num), vr (by norm_num) (by norm_num) (by norm_num [Real.rpow_neg])⟩
/-- Razlaga 2 (pogoji): (−4)^(1/2) = √(−4) ni realno število (noben x nima x² = −4); 1ˣ = 5 nima rešitve; za a > 0 je aˣ > 0, zato aˣ = b pri b ≤ 0 nima
rešitve (posebej 2ˣ = 0, 2ˣ = −4, 3ˣ = −9).
trditev: MAT-SS-2/logaritem#pogoji
besedilo: »Pri $a \le 0$ potenca $a^x$ ni realno število za vse realne $x$ (na primer $(-4)^{\frac{1}{2}} = \sqrt{-4}$), pri $a = 1$ pa je $1^x = 1$ za vsak $x$, zato $1^x = 5$ nima rešitve. Logaritmand mora biti **pozitiven**, ker je $a^x > 0$ za vsak $x$. Izrazi $\log_2 0$, $\log_2 (-4)$ in $\log_1 5$ niso definirani.« -/
theorem pogoji : (¬ ∃ x : ℝ, x ^ 2 = -4) ∧ (¬ ∃ x : ℝ, (1 : ℝ) ^ x = 5) ∧ (∀ a b : ℝ, 0 < a → b ≤ 0 → ¬ ∃ x : ℝ, a ^ x = b) ∧
    (¬ ∃ x : ℝ, (2 : ℝ) ^ x = 0) ∧ (¬ ∃ x : ℝ, (2 : ℝ) ^ x = -4) ∧ (¬ ∃ x : ℝ, (3 : ℝ) ^ x = -9) := by
  have hb : ∀ a b : ℝ, 0 < a → b ≤ 0 → ¬ ∃ x : ℝ, a ^ x = b := fun a b ha hb ⟨x, hx⟩ => by linarith [Real.rpow_pos_of_pos ha x]
  exact ⟨fun ⟨x, hx⟩ => by nlinarith [sq_nonneg x], fun ⟨x, hx⟩ => by rw [Real.one_rpow] at hx; norm_num at hx, hb,
    hb 2 0 (by norm_num) le_rfl, hb 2 (-4) (by norm_num) (by norm_num), hb 3 (-9) (by norm_num) (by norm_num)⟩
/-- Razlaga 2: logaritem je lahko negativen, nič ali pozitiven: log₂(1/2) = −1, log₂ 1 = 0, log₂ 2 = 1.
trditev: MAT-SS-2/logaritem#predznak
besedilo: »Logaritem sam pa je lahko negativen, nič ali pozitiven.« -/
theorem predznak : logb 2 (1 / 2) = -1 ∧ logb 2 1 = 0 ∧ logb 2 2 = 1 := by
  exact ⟨vr (by norm_num) (by norm_num) (by norm_num), Real.logb_one, Real.logb_self_eq_one (by norm_num)⟩
/-- Razlaga 3 (Povzetek, Ponovitev): logₐ 1 = 0, logₐ a = 1, logₐ aˣ = x, a^(logₐ b) = b (a > 0, a ≠ 1, b > 0).
trditev: MAT-SS-2/logaritem#osnovne-zveze
besedilo: »$$\log_a 1 = 0, \qquad \log_a a = 1, \qquad \log_a a^x = x, \qquad a^{\log_a b} = b.$$« -/
theorem osnovne_zveze (a b x : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hb : 0 < b) : logb a 1 = 0 ∧ logb a a = 1 ∧ logb a (a ^ x) = x ∧
    a ^ (logb a b) = b := by
  exact ⟨Real.logb_one, vr ha ha1 (Real.rpow_one a), log_pot a x ha ha1, Real.rpow_logb ha ha1 hb⟩
example := osnovne_zveze (ha := (by norm_num : (0 : ℝ) < 2)) (ha1 := (by norm_num : (2 : ℝ) ≠ 1)) (hb := (by norm_num : (0 : ℝ) < 5))
/-- Razlaga 4: log 1000 = 3, log 1 = 0, log 0,01 = −2; naravni logaritem je log z osnovo e: log_e b = ln b, ln e = 1.
trditev: MAT-SS-2/logaritem#posebni-osnovi
besedilo: »Velja $\log 1000 = 3$, $\log 1 = 0$, $\log 0{,}01 = -2$. Logaritem z osnovo $\mathrm{e} \approx 2{,}718$ je **naravni logaritem**, pišemo $\ln b = \log_{\mathrm{e}} b$.« -/
theorem posebni_osnovi (b : ℝ) : (2.7175 < Real.exp 1 ∧ Real.exp 1 < 2.7185) ∧ logb 10 1000 = 3 ∧ logb 10 1 = 0 ∧ logb 10 0.01 = -2 ∧
    logb (Real.exp 1) b = Real.log b ∧ Real.log (Real.exp 1) = 1 := by
  exact ⟨⟨by linarith [Real.exp_one_gt_d9], by linarith [Real.exp_one_lt_d9]⟩, vr (by norm_num) (by norm_num) (by norm_num), Real.logb_one,
    vr (by norm_num) (by norm_num) (by norm_num [Real.rpow_neg]), by rw [logb, Real.log_exp, div_one], Real.log_exp 1⟩
/-- Razlaga 4, premisli: 2² = 4 < 5 < 2^2,5 = √32 ≈ 5,66, zato 2 < log₂ 5 < 2,5 (bliže 2).
trditev: MAT-SS-2/logaritem#premisli-log2-5
besedilo: »Bliže $2$. Na sredini med $2$ in $3$ bi bila potenca $2^{2{,}5} = \sqrt{32} \approx 5{,}66$, kar je že več od $5$. Zato je $\log_2 5 < 2{,}5$.« -/
theorem premisli_log2_5 : (2 : ℝ) ^ (2.5 : ℝ) = √32 ∧ (5.655 < √32 ∧ √32 < 5.665) ∧ 2 < logb 2 5 ∧ logb 2 5 < 2.5 := by
  have hs : 5.655 < (2 : ℝ) ^ (2.5 : ℝ) ∧ (2 : ℝ) ^ (2.5 : ℝ) < 5.665 :=
    koren_med (p := 5) (q := 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h32 : (2 : ℝ) ^ (2.5 : ℝ) = √32 := by
    rw [Real.sqrt_eq_rpow, show (32 : ℝ) = 2 ^ (5 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]; norm_num
  exact ⟨h32, by rw [← h32]; exact hs, (Real.lt_logb_iff_rpow_lt (by norm_num) (by norm_num)).2 (by norm_num),
    (Real.logb_lt_iff_lt_rpow (by norm_num) (by norm_num)).2 (by linarith [hs.1])⟩
/-- Uvod: 2² = 4, 2³ = 8, y = 2ˣ je zvezna; edina rešitev enačbe 2ˣ = 5 (abscisa presečišča s premico y = 5) je log₂ 5 in leži med 2 in 3.
trditev: MAT-SS-2/logaritem#alge-presecisce
besedilo: »Po dveh tednih pokrivajo $4\,\text{m}^2$, po treh $8\,\text{m}^2$, vmes pa površina raste brez skokov. Nekje med drugim in tretjim tednom torej pokrijejo natanko $5\,\text{m}^2$; graf $y = 2^x$ res seka premico $y = 5$ med $x = 2$ in $x = 3$« -/
theorem alge_presecisce : (2 : ℝ) ^ (2 : ℝ) = 4 ∧ (2 : ℝ) ^ (3 : ℝ) = 8 ∧ Continuous (fun x : ℝ => (2 : ℝ) ^ x) ∧ {x : ℝ | (2 : ℝ) ^ x = 5}
    = {logb 2 5} ∧ 2 < logb 2 5 ∧ logb 2 5 < 3 :=
  ⟨by norm_num, by norm_num, Real.continuous_const_rpow (by norm_num),
    Set.ext fun x => (definicija 2 5 x (by norm_num) (by norm_num) (by norm_num)).symm.trans eq_comm,
    premisli_log2_5.2.2.1, by linarith [premisli_log2_5.2.2.2]⟩
example := pogoji.2.2.1 2 (-4) (by norm_num) (by norm_num)

/-! ## Razlaga 5: pravila -/
/-- Razlaga 5 (Povzetek, Ponovitev): za a > 0, a ≠ 1, x, y > 0 in realen n: logₐ(xy) = logₐ x + logₐ y, logₐ(x/y) = logₐ x − logₐ y, logₐ xⁿ = n·logₐ x,
logₐ ⁿ√x = (1/n)·logₐ x.
trditev: MAT-SS-2/logaritem#pravila
besedilo: »$$\log_a (xy) = \log_a x + \log_a y$$ $$\log_a \frac{x}{y} = \log_a x - \log_a y$$ $$\log_a x^n = n \log_a x$$ $$\log_a \sqrt[n]{x} = \frac{1}{n}\log_a x$$« -/
theorem pravila (a x y n : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hx : 0 < x) (hy : 0 < y) : logb a (x * y) = logb a x + logb a y ∧ logb a (x / y)
    = logb a x - logb a y ∧ logb a (x ^ n) = n * logb a x ∧ logb a (x ^ (1 / n)) = 1 / n * logb a x := by
  have _h := And.intro ha ha1
  have hp : ∀ m : ℝ, logb a (x ^ m) = m * logb a x := by
    intro m; rw [logb, Real.log_rpow hx, logb]; ring
  exact ⟨Real.logb_mul hx.ne' hy.ne', Real.logb_div hx.ne' hy.ne', hp n, hp (1 / n)⟩
example := pravila (ha := (by norm_num : (0 : ℝ) < 2)) (ha1 := (by norm_num : (2 : ℝ) ≠ 1)) (hx := (by norm_num : (0 : ℝ) < 4)) (hy := (by norm_num : (0 : ℝ) < 8))
/-- Razlaga 5: aᵘ·aᵛ = a^(u+v) in logₐ(xy) = logₐ x + logₐ y (x, y > 0).
trditev: MAT-SS-2/logaritem#pravilo-produkt
besedilo: »$a^u \cdot a^v = a^{u+v}$, zato $\log_a (xy) = \log_a x + \log_a y$;« -/
theorem pravilo_produkt (a x y u v : ℝ) (ha : 0 < a) (hx : 0 < x) (hy : 0 < y) : a ^ u * a ^ v = a ^ (u + v) ∧
    logb a (x * y) = logb a x + logb a y := ⟨(Real.rpow_add ha u v).symm, Real.logb_mul hx.ne' hy.ne'⟩
example := pravilo_produkt 2 4 8 2 3 (by norm_num) (by norm_num) (by norm_num)
/-- Razlaga 5: aᵘ/aᵛ = a^(u−v) in logₐ(x/y) = logₐ x − logₐ y (x, y > 0).
trditev: MAT-SS-2/logaritem#pravilo-kvocient
besedilo: »$\dfrac{a^u}{a^v} = a^{u-v}$, zato $\log_a \dfrac{x}{y} = \log_a x - \log_a y$;« -/
theorem pravilo_kvocient (a x y u v : ℝ) (ha : 0 < a) (hx : 0 < x) (hy : 0 < y) : a ^ u / a ^ v = a ^ (u - v) ∧
    logb a (x / y) = logb a x - logb a y := ⟨(Real.rpow_sub ha u v).symm, Real.logb_div hx.ne' hy.ne'⟩
example := pravilo_kvocient 2 4 8 2 3 (by norm_num) (by norm_num) (by norm_num)
/-- Razlaga 5: (aᵘ)ⁿ = a^(nu) in logₐ xⁿ = n·logₐ x (x > 0, n realen).
trditev: MAT-SS-2/logaritem#pravilo-potenca
besedilo: »$\left(a^u\right)^n = a^{nu}$, zato $\log_a x^n = n \cdot \log_a x$;« -/
theorem pravilo_potenca (a x u n : ℝ) (ha : 0 < a) (hx : 0 < x) : (a ^ u) ^ n = a ^ (n * u) ∧ logb a (x ^ n) = n * logb a x :=
  ⟨by rw [← Real.rpow_mul ha.le, mul_comm], Real.logb_rpow_eq_mul_logb_of_pos hx⟩
example := pravilo_potenca 2 4 3 2 (by norm_num) (by norm_num)
/-- Razlaga 5: ⁿ√(aᵘ) = a^(u/n) in logₐ ⁿ√x = (1/n)·logₐ x (x > 0, n naravno, n ≥ 2).
trditev: MAT-SS-2/logaritem#pravilo-koren
besedilo: »$\sqrt[n]{a^u} = a^{\frac{u}{n}}$, zato $\log_a \sqrt[n]{x} = \dfrac{1}{n} \log_a x$.« -/
theorem pravilo_koren (a x u : ℝ) (n : ℕ) (hn : 2 ≤ n) (ha : 0 < a) (hx : 0 < x) : (a ^ u) ^ (1 / n : ℝ) = a ^ (u / n) ∧ (x ^ (1 / n : ℝ))
    ^ n = x ∧ logb a (x ^ (1 / n : ℝ)) = 1 / n * logb a x :=
  ⟨by rw [← Real.rpow_mul ha.le, mul_one_div], by rw [one_div, Real.rpow_inv_natCast_pow hx.le (by omega)],
    Real.logb_rpow_eq_mul_logb_of_pos hx⟩
example := pravilo_koren 2 8 6 3 (by norm_num) (by norm_num) (by norm_num)
/-- Razlaga 5: pri x = aᵘ, y = aᵛ sta u in v prav logₐ x in logₐ y.
trditev: MAT-SS-2/logaritem#skrita-eksponenta
besedilo: »Pri logaritmih sta skrita: $u = \log_a x$, $v = \log_a y$« -/
theorem skrita_eksponenta (a x y u v : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hx : x = a ^ u) (hy : y = a ^ v) : u = logb a x ∧ v = logb a y :=
  ⟨(vr ha ha1 hx.symm).symm, (vr ha ha1 hy.symm).symm⟩
example := skrita_eksponenta 2 4 8 2 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Razlaga 5 in ustno vprašanje 2 (dokaz pravila za produkt): če je u = logₐ x in v = logₐ y, je x = aᵘ, y = aᵛ, xy = a^(u+v) in logₐ(xy) = u + v.
trditev: MAT-SS-2/logaritem#dokaz-produkta
besedilo: »Dokaz prvega pravila: označimo $u = \log_a x$ in $v = \log_a y$, torej $x = a^u$, $y = a^v$. Potem je $x \cdot y = a^{u+v}$ in po definiciji $\log_a (xy) = u + v$.« -/
theorem dokaz_produkta (a x y : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hx : 0 < x) (hy : 0 < y) : x = a ^ (logb a x) ∧ y = a ^ (logb a y) ∧
    x * y = a ^ (logb a x + logb a y) ∧ logb a (x * y) = logb a x + logb a y := by
  have h1 := Real.rpow_logb ha ha1 hx
  have h2 := Real.rpow_logb ha ha1 hy
  have h3 : x * y = a ^ (logb a x + logb a y) := by rw [Real.rpow_add ha, h1, h2]
  refine ⟨h1.symm, h2.symm, h3, ?_⟩
  rw [h3, log_pot a _ ha ha1]
example := dokaz_produkta (ha := (by norm_num : (0 : ℝ) < 2)) (ha1 := (by norm_num : (2 : ℝ) ≠ 1)) (hx := (by norm_num : (0 : ℝ) < 4)) (hy := (by norm_num : (0 : ℝ) < 8))
/-- Razlaga 5, primeri: log₂(4·8) = 2 + 3 = 5, log 50 − log 5 = log 10 = 1, log₃ 9⁵ = 5·2 = 10, log₂ √8 = 3/2.
trditev: MAT-SS-2/logaritem#pravila-primeri
besedilo: »Primeri po vrsti: $\log_2 (4 \cdot 8) = 2 + 3 = 5$, $ \log 50 - \log 5 = \log 10 = 1$, $ \log_3 9^5 = 5 \cdot 2 = 10$, $ \log_2 \sqrt{8} = \dfrac{3}{2}$.« -/
theorem pravila_primeri : logb 2 (4 * 8) = logb 2 4 + logb 2 8 ∧ logb 2 4 + logb 2 8 = 2 + 3 ∧ logb 10 50 - logb 10 5 = logb 10 10 ∧
    logb 10 10 = 1 ∧ logb 3 (9 ^ 5) = 5 * logb 3 9 ∧ (5 : ℝ) * logb 3 9 = 5 * 2 ∧ logb 2 (√8) = 3 / 2 := by
  have l4 : logb 2 4 = 2 := vr (by norm_num) (by norm_num) (by norm_num)
  have l8 : logb 2 8 = 3 := vr (by norm_num) (by norm_num) (by norm_num)
  have l9 : logb 3 9 = 2 := vr (by norm_num) (by norm_num) (by norm_num)
  refine ⟨Real.logb_mul (by norm_num) (by norm_num), by rw [l4, l8], ?_,
    Real.logb_self_eq_one (by norm_num), by rw [Real.logb_pow]; norm_num, by rw [l9], ?_⟩
  · rw [← Real.logb_div (by norm_num) (by norm_num)]; norm_num
  · rw [Real.sqrt_eq_rpow, show (8 : ℝ) = 2 ^ (3 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num), log_pot 2 _ (by norm_num) (by norm_num)]
    norm_num
/-- Razlaga 5, premisli: 2¹ + 2³ = 10, log₂ 10 ≈ 3,32; log 20 ≈ 1,30, log 10 + log 10 = 2.
trditev: MAT-SS-2/logaritem#premisli-vsota
besedilo: »Ne znaš: $2^1 + 2^3 = 10$, eksponenta za $10$ ($\log_2 10 \approx 3{,}32$) pa iz $1$ in $3$ ne dobiš s preprostim računom. Ker za vsoto potenc ni pravila, ga ni niti za logaritem vsote. Na primer $\log 20 \approx 1{,}30$, $\log 10 + \log 10 = 2$.« -/
theorem premisli_vsota : (2 : ℝ) ^ 1 + 2 ^ 3 = 10 ∧ (3.315 < logb 2 10 ∧ logb 2 10 < 3.325) ∧ (1.295 < logb 10 20 ∧ logb 10 20 < 1.305) ∧
    logb 10 10 + logb 10 10 = 2 := by
  have q : _ < logb 2 10 ∧ logb 2 10 < _ := kvocient (by norm_num) (by norm_num) ln10.2.1 ln10.2.2 ln2.1 ln2.2
  rw [lgx.2.1, Real.logb_self_eq_one (by norm_num)]
  refine ⟨by norm_num, ?_, ?_, by norm_num⟩ <;> constructor <;> linarith [q.1, q.2, lg2.1, lg2.2]

/-! ## Razlaga 6: prehod na novo osnovo -/
/-- Razlaga 6 (Povzetek, ustno vprašanje 3): za a > 0, a ≠ 1, b > 0 in c > 0, c ≠ 1 je logₐ b = log_c b / log_c a; posebej logₐ b = log b / log a in
(osnova c = e) logₐ b = ln b / ln a, ker je log_e b = ln b in log_e a = ln a.
trditev: MAT-SS-2/logaritem#prehod
besedilo: »$$\log_a b = \frac{\log_c b}{\log_c a} = \frac{\log b}{\log a}$$« -/
theorem prehod (a b c : ℝ) (hc : 0 < c) (hc1 : c ≠ 1) (ha : 0 < a) (ha1 : a ≠ 1) (hb : 0 < b) : logb a b = logb c b / logb c a ∧
    logb a b = logb 10 b / logb 10 a ∧ logb a b = logb (Real.exp 1) b / logb (Real.exp 1) a ∧ logb (Real.exp 1) b = Real.log b ∧
    logb (Real.exp 1) a = Real.log a := by
  have _h := And.intro ha (And.intro ha1 hb)
  have hlc : Real.log c ≠ 0 := Real.log_ne_zero_of_pos_of_ne_one hc hc1
  have h10 : Real.log 10 ≠ 0 := Real.log_ne_zero_of_pos_of_ne_one (by norm_num) (by norm_num)
  have he : ∀ z, logb (Real.exp 1) z = Real.log z := fun z => by rw [logb, Real.log_exp, div_one]
  exact ⟨by simp only [logb]; field_simp, by simp only [logb]; field_simp, by rw [he, he, logb], he b, he a⟩
example := prehod (hc := (by norm_num : (0 : ℝ) < 10)) (hc1 := (by norm_num : (10 : ℝ) ≠ 1)) (ha := (by norm_num : (0 : ℝ) < 2)) (ha1 := (by norm_num : (2 : ℝ) ≠ 1)) (hb := (by norm_num : (0 : ℝ) < 5))
/-- Razlaga 6: logₐ je do faktorja k ≠ 0 enak logaritmu s katerokoli drugo osnovo c: logₐ b = k·log_c b za vsak b > 0 (k = 1/log_c a).
trditev: MAT-SS-2/logaritem#prehod-osnova
besedilo: »Logaritem z osnovo $a$ lahko izrazimo z logaritmi s katerokoli drugo osnovo $c$ ($c > 0$, $c \ne 1$)« -/
theorem prehod_osnova (a c : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hc : 0 < c) (hc1 : c ≠ 1) : ∃ k ≠ 0, ∀ b : ℝ, logb a b = k * logb c b := by
  have h : Real.log a ≠ 0 := Real.log_ne_zero_of_pos_of_ne_one ha ha1
  have h' : Real.log c ≠ 0 := Real.log_ne_zero_of_pos_of_ne_one hc hc1
  exact ⟨Real.log c / Real.log a, div_ne_zero h' h, fun b => by simp only [Real.logb]; field_simp⟩
example := prehod_osnova 2 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Razlaga 6: logₐ b = log_c b / log_c a (a, b, c > 0; a, c ≠ 1).
trditev: MAT-SS-2/logaritem#prehod-formula
besedilo: »$$\log_a b = \frac{\log_c b}{\log_c a}.$$« -/
theorem prehod_formula (a b c : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hb : 0 < b) (hc : 0 < c) (hc1 : c ≠ 1) : logb a b = logb c b / logb c a :=
  (prehod a b c hc hc1 ha ha1 hb).1
example := prehod_formula 6 24 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Razlaga 6: logₐ b = log b/log a = ln b/ln a (a, b > 0, a ≠ 1).
trditev: MAT-SS-2/logaritem#prehod-log-ln
besedilo: »$$\log_a b = \frac{\log b}{\log a} = \frac{\ln b}{\ln a}.$$« -/
theorem prehod_log_ln (a b : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hb : 0 < b) : logb a b = logb 10 b / logb 10 a ∧
    logb 10 b / logb 10 a = Real.log b / Real.log a :=
  have h := (prehod a b 10 (by norm_num) (by norm_num) ha ha1 hb).2.1
  ⟨h, h.symm.trans rfl⟩
example := prehod_log_ln 2 5 (by norm_num) (by norm_num) (by norm_num)
/-- Razlaga 6 (izpeljava): iz x = logₐ b sledi aˣ = b in x·log_c a = log_c b (a, b, c > 0, a ≠ 1).
trditev: MAT-SS-2/logaritem#prehod-izpeljava
besedilo: »naj bo $x = \log_a b$, torej $a^x = b$. Obe strani logaritmiramo z osnovo $c$ in uporabimo pravilo za potenco: $x \cdot \log_c a = \log_c b$.« -/
theorem prehod_izpeljava (a b c : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hb : 0 < b) : a ^ (logb a b) = b ∧ logb a b * logb c a = logb c b := by
  refine ⟨Real.rpow_logb ha ha1 hb, ?_⟩
  have h := congrArg (logb c) (Real.rpow_logb ha ha1 hb)
  rw [logb, Real.log_rpow ha] at h
  rw [← h, logb, logb]; ring
example := prehod_izpeljava (ha := (by norm_num : (0 : ℝ) < 2)) (ha1 := (by norm_num : (2 : ℝ) ≠ 1)) (hb := (by norm_num : (0 : ℝ) < 5))
/-- Razlaga 6: log₂ 5 = log 5 / log 2 ≈ 0,69897/0,30103 ≈ 2,3219 (in ≈ 2,32 tedna; 2,32·7 ≈ 16 dni); preizkus 2^2,3219 ≈ 5,000.
trditev: MAT-SS-2/logaritem#log2-5
besedilo: »$\log_2 5 = \dfrac{\log 5}{\log 2} \approx \dfrac{0{,}69897}{0{,}30103} \approx 2{,}3219$. Preizkus: $2^{2{,}3219} \approx 5{,}000$. Alge torej pokrijejo $5\,\text{m}^2$ po približno $2{,}32$ tedna, to je po približno $16$ dneh.« -/
theorem log2_5 : logb 2 5 = logb 10 5 / logb 10 2 ∧ (2.32185 < (0.69897 : ℝ) / 0.30103 ∧ (0.69897 : ℝ) / 0.30103 < 2.32195) ∧
    (2.32185 < logb 2 5 ∧ logb 2 5 < 2.32195) ∧ (15.5 < (2.32 : ℝ) * 7 ∧ (2.32 : ℝ) * 7 < 16.5) ∧
    (4.9995 < (2 : ℝ) ^ (2.3219 : ℝ) ∧ (2 : ℝ) ^ (2.3219 : ℝ) < 5.0005) := by
  have q : _ < logb 2 5 ∧ logb 2 5 < _ := kvocient (by norm_num) (by norm_num) ln5.1 ln5.2 ln2.1 ln2.2
  have hu : Real.exp (Real.log 2 * 2.3219 - Real.log 5) = (2 : ℝ) ^ (2.3219 : ℝ) / 5 := by
    rw [Real.exp_sub, Real.exp_log (by norm_num), Real.rpow_def_of_pos (by norm_num)]
  have e1 := Real.add_one_le_exp (Real.log 2 * 2.3219 - Real.log 5)
  have e2 := Real.exp_le_one_iff.2 (show Real.log 2 * 2.3219 - Real.log 5 ≤ 0 by linarith [ln2.2, ln5.1])
  rw [hu] at e1 e2
  exact ⟨(prehod 2 5 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.1, by norm_num,
    ⟨by linarith [q.1], by linarith [q.2]⟩, by norm_num, by linarith [ln2.1, ln5.2], by linarith⟩
/-- Razlaga 6: logₐ b · log_b a = 1 (a, b > 0, a, b ≠ 1); log₂ 8 · log₈ 2 = 3·(1/3) = 1.
trditev: MAT-SS-2/logaritem#obratna
besedilo: »Posledica formule je še zveza $\log_a b \cdot \log_b a = 1$, na primer $\log_2 8 \cdot \log_8 2 = 3 \cdot \dfrac{1}{3} = 1$.« -/
theorem obratna (a b : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hb : 0 < b) (hb1 : b ≠ 1) : logb a b * logb b a = 1 ∧ logb 2 8 = 3 ∧
    logb 8 2 = 1 / 3 ∧ (3 : ℝ) * (1 / 3) = 1 := by
  have hla : Real.log a ≠ 0 := Real.log_ne_zero_of_pos_of_ne_one ha ha1
  have hlb : Real.log b ≠ 0 := Real.log_ne_zero_of_pos_of_ne_one hb hb1
  have l8 : logb 2 8 = 3 := vr (by norm_num) (by norm_num) (by norm_num)
  exact ⟨by simp only [logb]; field_simp, l8, by rw [← Real.inv_logb, l8, inv_eq_one_div], by norm_num⟩
example := obratna (ha := (by norm_num : (0 : ℝ) < 2)) (ha1 := (by norm_num : (2 : ℝ) ≠ 1)) (hb := (by norm_num : (0 : ℝ) < 8)) (hb1 := (by norm_num : (8 : ℝ) ≠ 1))

/-! ## Razlaga 7: naravni logaritem -/
/-- Razlaga 7: ln 1 = 0, ln e = 1, ln eˣ = x, e^(ln b) = b (b > 0); ln e⁵ = 5, ln(1/e²) = −2, e^(ln 7) = 7.
trditev: MAT-SS-2/logaritem#naravni
besedilo: »$$\ln 1 = 0, \qquad \ln \mathrm{e} = 1, \qquad \ln \mathrm{e}^x = x, \qquad \mathrm{e}^{\ln b} = b.$$ Na primer $\ln \mathrm{e}^5 = 5$, $\;\ln \dfrac{1}{\mathrm{e}^2} = -2$ in $\mathrm{e}^{\ln 7} = 7$.« -/
theorem naravni (x b : ℝ) (hb : 0 < b) : Real.log 1 = 0 ∧ Real.log (Real.exp 1) = 1 ∧ Real.log (Real.exp x) = x ∧ Real.exp (Real.log b)
    = b ∧ Real.log (Real.exp 5) = 5 ∧ Real.log (1 / Real.exp 2) = -2 ∧ Real.exp (Real.log 7) = 7 := by
  refine ⟨Real.log_one, Real.log_exp 1, Real.log_exp x, Real.exp_log hb, Real.log_exp 5, ?_, Real.exp_log (by norm_num)⟩
  rw [one_div, Real.log_inv, Real.log_exp]
example := naravni (hb := (by norm_num : (0 : ℝ) < 7))
/-- Razlaga 7: ln 1 = 0, ln e = 1, ln eˣ = x, e^(ln b) = b (b > 0).
trditev: MAT-SS-2/logaritem#naravni-zveze
besedilo: »$$\ln 1 = 0, \qquad \ln \mathrm{e} = 1, \qquad \ln \mathrm{e}^x = x, \qquad \mathrm{e}^{\ln b} = b.$$« -/
theorem naravni_zveze (x b : ℝ) (hb : 0 < b) : Real.log 1 = 0 ∧ Real.log (Real.exp 1) = 1 ∧ Real.log (Real.exp x) = x ∧
    Real.exp (Real.log b) = b := ⟨Real.log_one, Real.log_exp 1, Real.log_exp x, Real.exp_log hb⟩
example := naravni_zveze 5 7 (by norm_num)
/-- Razlaga 7: eˣ = 20 ⟺ x = ln 20 ≈ 3,00; 3ˣ = 20 ⟺ x·ln 3 = ln 20 ⟺ x = ln 20/ln 3 ≈ 2,73.
trditev: MAT-SS-2/logaritem#naravni-enacbi
besedilo: »Enačbo $\mathrm{e}^x = b$ rešimo v enem koraku, $x = \ln b$: iz $\mathrm{e}^x = 20$ sledi $x = \ln 20 \approx 3{,}00$. Enačbo z drugo osnovo, na primer $3^x = 20$, logaritmiramo z $\ln$: $x \ln 3 = \ln 20$, zato je $x = \dfrac{\ln 20}{\ln 3} \approx 2{,}73$.« -/
theorem naravni_enacbi (x : ℝ) : (Real.exp x = 20 ↔ x = Real.log 20) ∧ (2.995 < Real.log 20 ∧ Real.log 20 < 3.005) ∧
    ((3 : ℝ) ^ x = 20 ↔ x * Real.log 3 = Real.log 20) ∧ ((3 : ℝ) ^ x = 20 ↔ x = Real.log 20 / Real.log 3) ∧
    (2.725 < Real.log 20 / Real.log 3 ∧ Real.log 20 / Real.log 3 < 2.735) := by
  obtain ⟨b1, b2⟩ := ln20.2
  have q := kvocient (by norm_num) (by norm_num) b1 b2 ln3.1 ln3.2
  have hl3 : Real.log 3 ≠ 0 := by linarith [ln3.1]
  have e3 : (3 : ℝ) ^ x = 20 ↔ x * Real.log 3 = Real.log 20 := by
    rw [Real.rpow_def_of_pos (by norm_num), ← Real.log_injOn_pos.eq_iff (Set.mem_Ioi.2 (Real.exp_pos _)) (Set.mem_Ioi.2 (by norm_num)),
      Real.log_exp, mul_comm]
  exact ⟨⟨fun h => by rw [← h, Real.log_exp], fun h => by rw [h, Real.exp_log (by norm_num)]⟩, ⟨by linarith, by linarith⟩, e3,
    by rw [e3, eq_div_iff hl3], by linarith [q.1], by linarith [q.2]⟩

/-! ## Razlaga 8 in 9: logaritemska skala, model -/
/-- Razlaga 8: oznake 2, 3, 5 ležijo pri log 2 ≈ 0,301, log 3 ≈ 0,477, log 5 ≈ 0,699 dekade, oznake 20, 30, 50 pa pri 1 + teh vrednostih; točka t dekade
desno od 10ⁿ pripada 10^(n+t) (log 10^(n+t) = n + t); sredina med 10 in 100 je 10^1,5 ≈ 31,6, ne 55.
trditev: MAT-SS-2/logaritem#skala
besedilo: »Točka, ki leži $t$ dekade desno od oznake $10^n$, pripada številu $10^{n + t}$. Sredina med $10$ in $100$ je zato $10^{1{,}5} \approx 31{,}6$, ne $55$.« -/
theorem skala (n t : ℝ) : (0.3005 < logb 10 2 ∧ logb 10 2 < 0.3015) ∧ (0.4765 < logb 10 3 ∧ logb 10 3 < 0.4775) ∧
    (0.6985 < logb 10 5 ∧ logb 10 5 < 0.6995) ∧ logb 10 20 = 1 + logb 10 2 ∧ logb 10 30 = 1 + logb 10 3 ∧ logb 10 50 = 1 + logb 10 5 ∧
    logb 10 ((10 : ℝ) ^ (n + t)) = n + t ∧ (31.55 < (10 : ℝ) ^ (1.5 : ℝ) ∧ (10 : ℝ) ^ (1.5 : ℝ) < 31.65) ∧ ((10 : ℝ) + 100) / 2 = 55 := by
  obtain ⟨⟨g1, g2⟩, h1, h2⟩ := And.intro lg2 lg3
  have m : ∀ y : ℝ, y ≠ 0 → logb 10 (10 * y) = 1 + logb 10 y := fun y hy => by
    rw [Real.logb_mul (by norm_num) hy, Real.logb_self_eq_one (by norm_num)]
  exact ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩, by rw [lgx.1]; constructor <;> linarith, lgx.2.1,
    by rw [← m 3 (by norm_num)]; norm_num, by rw [← m 5 (by norm_num)]; norm_num, log_pot 10 _ (by norm_num) (by norm_num),
    koren_med (p := 3) (q := 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num), by norm_num⟩
/-- Razlaga 9: v modelu y = A + B log x pomnožitev x s k (x, k > 0) spremeni y za isti korak B log k; pH = −log c: ko se c podeseteri, pH pade za 1, pri c
= 1 je pH = 0; ti dve lastnosti ima model A + B log c natanko pri B = −1 in A = 0.
trditev: MAT-SS-2/logaritem#model
besedilo: »Tako nastane pH: ko se $c$ podeseteri, pH pade za $1$, pri $c = 1 \text{mol/L}$ pa je $0$, torej $B = -1$ in $A = 0$.« -/
theorem model (A B x k : ℝ) (hx : 0 < x) (hk : 0 < k) : A + B * logb 10 (k * x) = (A + B * logb 10 x) + B * logb 10 k ∧ -logb 10 (10 * x)
    = -logb 10 x - 1 ∧ -logb 10 1 = 0 ∧
    ((∀ c > 0, A + B * logb 10 (10 * c) = A + B * logb 10 c - 1) ∧ A + B * logb 10 1 = 0 ↔ B = -1 ∧ A = 0) := by
  have d : ∀ c > 0, logb 10 (10 * c) = 1 + logb 10 c := fun c hc => by
    rw [Real.logb_mul (by norm_num) (ne_of_gt hc), Real.logb_self_eq_one (by norm_num)]
  refine ⟨by rw [Real.logb_mul hk.ne' hx.ne']; ring, by rw [d x hx]; ring, by rw [Real.logb_one]; norm_num, ?_, ?_⟩
  · rintro ⟨h, h0⟩; have h1 := h 1 one_pos
    rw [d 1 one_pos, Real.logb_one] at h1; rw [Real.logb_one] at h0; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; exact ⟨fun c hc => by rw [d c hc]; ring, by rw [Real.logb_one]; norm_num⟩
example := model (hx := (by norm_num : (0 : ℝ) < 1)) (hk := (by norm_num : (0 : ℝ) < 10))
/-- Razlaga 9: na grafu z logaritemsko vodoravno osjo (točka (x, y) je narisana pri u = log x) je graf modela y = A + B log x, x > 0, natanko
premica y = A + B·u.
trditev: MAT-SS-2/logaritem#model-premica
besedilo: »Na grafu z logaritemsko vodoravno osjo je model **premica**.« -/
theorem model_premica (A B : ℝ) : (fun T : ℝ × ℝ => (logb 10 T.1, T.2)) '' {T | 0 < T.1 ∧ T.2 = A + B * logb 10 T.1} =
    {S : ℝ × ℝ | S.2 = A + B * S.1} := by
  ext ⟨u, y⟩; constructor
  · rintro ⟨⟨x, z⟩, ⟨-, hz⟩, h⟩; obtain ⟨rfl, rfl⟩ := Prod.mk.inj h; exact hz
  · intro h; have e : logb 10 ((10 : ℝ) ^ u) = u := log_pot 10 u (by norm_num) (by norm_num)
    exact ⟨(10 ^ u, y), ⟨Real.rpow_pos_of_pos (by norm_num) u, by rw [e]; exact h⟩, Prod.ext e rfl⟩
/-- Razlaga 9: zvezna funkcija f na (0, ∞) je oblike A + B log x natanko tedaj, ko se ob vsakem množenju x s faktorjem k > 0 spremeni za korak, ki je
odvisen le od k.
trditev: MAT-SS-2/logaritem#model-obrat
besedilo: »$$y = A + B \log x.$$« -/
theorem model_obrat (f : ℝ → ℝ) (hf : ContinuousOn f (Set.Ioi 0)) : (∃ A B : ℝ, ∀ x > 0, f x = A + B * logb 10 x) ↔ ∀ k > 0, ∃ d, ∀ x > 0,
    f (k * x) = f x + d := by
  constructor
  · rintro ⟨A, B, h⟩ k hk; exact ⟨B * logb 10 k, fun x hx => by rw [h _ (mul_pos hk hx), h x hx, Real.logb_mul hk.ne' hx.ne']; ring⟩
  · intro h
    have p : ∀ t : ℝ, (0 : ℝ) < 10 ^ t := fun t => Real.rpow_pos_of_pos (by norm_num) t
    have m : ∀ k > 0, ∀ x > 0, f (k * x) = f x + (f k - f 1) := fun k hk x hx => by
      obtain ⟨d, hd⟩ := h k hk
      have := hd 1 one_pos
      rw [mul_one] at this; rw [hd x hx, this]; ring
    let g : ℝ →+ ℝ := AddMonoidHom.mk' (fun t => f (10 ^ t) - f 1) fun s t => by
      rw [Real.rpow_add (by norm_num), m _ (p s) _ (p t)]; ring
    have hg : Continuous g := (hf.comp_continuous (Real.continuous_const_rpow (by norm_num)) p).sub continuous_const
    refine ⟨f 1, g 1, fun x hx => ?_⟩
    have e : g (logb 10 x) = logb 10 x * g 1 := by simpa using map_real_smul g hg (logb 10 x) 1
    have e' : g (logb 10 x) = f x - f 1 := by
      show f (10 ^ logb 10 x) - f 1 = f x - f 1; rw [Real.rpow_logb (by norm_num) (by norm_num) hx]
    linarith
example := (model_obrat Real.log (Real.continuousOn_log.mono fun _ hx => ne_of_gt hx)).1 ⟨0, Real.log 10, fun x _ => by
  rw [zero_add, mul_comm, logb, div_mul_cancel₀ _ (Real.log_pos (by norm_num)).ne']⟩ 2 two_pos

/-! ## Primer 1 -/
/-- Primer 1: a) 32 = 2⁵ ⟹ log₂ 32 = 5; b) 1/9 = 3⁻² ⟹ log₃(1/9) = −2; c) 4ˣ = 8 ⟺ 2^(2x) = 2³ ⟺ 2x = 3 ⟺ x = 3/2, torej log₄ 8 = 3/2 (preizkus 4^(3/2) =
(√4)³ = 2³ = 8); d) 0,001 = 1/1000 = 10⁻³ ⟹ log 0,001 = −3.
trditev: MAT-SS-2/logaritem#primer1
besedilo: »Odgovor: $\log_2 32 = 5$, $\log_3 \dfrac{1}{9} = -2$, $\log_4 8 = \dfrac{3}{2}$ in $\log 0{,}001 = -3$.« -/
theorem primer1 : logb 2 32 = 5 ∧ logb 3 (1 / 9) = -2 ∧ (∀ x : ℝ, (4 : ℝ) ^ x = 8 ↔ x = 3 / 2) ∧ logb 4 8 = 3 / 2 ∧ (4 : ℝ) ^ (3 / 2 : ℝ)
    = (√4) ^ 3 ∧ (√4) ^ 3 = 2 ^ 3 ∧ (2 : ℝ) ^ 3 = 8 ∧ (0.001 : ℝ) = 1 / 1000 ∧ (1 / 1000 : ℝ) = 10 ^ (-3 : ℝ) ∧ logb 10 0.001 = -3 := by
  have h4 : ∀ x : ℝ, (4 : ℝ) ^ x = 8 ↔ x = 3 / 2 := fun x => by
    rw [show (4 : ℝ) = 2 ^ (2 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num), show (8 : ℝ) = 2 ^ (3 : ℝ) by norm_num,
      Real.rpow_right_inj (by norm_num) (by norm_num)]
    constructor <;> intro h <;> linarith
  have hs : √4 = (2 : ℝ) := by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  exact ⟨definicija_primera.1, definicija_primera.2, h4, vr (by norm_num) (by norm_num) ((h4 _).2 rfl),
    by rw [hs, (h4 _).2 rfl]; norm_num, by rw [hs], by norm_num, by norm_num, by norm_num [Real.rpow_neg],
    vr (by norm_num) (by norm_num) (by norm_num [Real.rpow_neg])⟩
/-- Obrazec pri Primeru 1: logₐ b = x ⟺ aˣ = b; 1/aⁿ = a⁻ⁿ; a^(m/n) = ⁿ√(aᵐ), tj. n-ta potenca je aᵐ (a > 0, a ≠ 1, b > 0, n ≠ 0).
trditev: MAT-SS-2/logaritem#obrazec1
besedilo: »$\log_a b = x \iff a^x = b$; $\;\dfrac{1}{a^n} = a^{-n}$, $\;a^{\frac{m}{n}} = \sqrt[n]{a^m}$« -/
theorem obrazec1 (a b x m : ℝ) (n : ℕ) (ha : 0 < a) (ha1 : a ≠ 1) (hb : 0 < b) (hn : n ≠ 0) : (logb a b = x ↔ a ^ x = b) ∧
    1 / a ^ n = a ^ (-n : ℝ) ∧ a ^ (m / n) = (a ^ m) ^ (1 / n : ℝ) ∧ (a ^ (m / n)) ^ n = a ^ m :=
  ⟨definicija a b x ha ha1 hb, by rw [Real.rpow_neg ha.le, Real.rpow_natCast, one_div], by rw [← Real.rpow_mul ha.le, mul_one_div],
    by rw [← Real.rpow_natCast, ← Real.rpow_mul ha.le, div_mul_cancel₀ m (Nat.cast_ne_zero.2 hn)]⟩
example := obrazec1 4 8 (3 / 2) 3 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Primer 1 a): 32 = 2⁵, zato ima 2ˣ = 32 edino rešitev 5 = log₂ 32.
trditev: MAT-SS-2/logaritem#p1a
besedilo: »a) Iščemo $x$, za katerega je $2^x = 32$. Ker je $32 = 2^5$, je $\log_2 32 = 5$.« -/
theorem p1a (x : ℝ) : (32 : ℝ) = 2 ^ (5 : ℝ) ∧ logb 2 32 = 5 ∧ ((2 : ℝ) ^ x = 32 ↔ x = 5) :=
  ⟨by norm_num, primer1.1, by rw [← definicija 2 32 x (by norm_num) (by norm_num) (by norm_num), primer1.1, eq_comm]⟩
/-- Primer 1 b): 1/9 = 3⁻², zato ima 3ˣ = 1/9 edino rešitev −2 = log₃(1/9).
trditev: MAT-SS-2/logaritem#p1b
besedilo: »b) Iščemo $x$, za katerega je $3^x = \dfrac{1}{9}$. Ker je $\dfrac{1}{9} = 3^{-2}$, je $\log_3 \dfrac{1}{9} = -2$.« -/
theorem p1b (x : ℝ) : (1 / 9 : ℝ) = 3 ^ (-2 : ℝ) ∧ logb 3 (1 / 9) = -2 ∧ ((3 : ℝ) ^ x = 1 / 9 ↔ x = -2) :=
  ⟨by norm_num [Real.rpow_neg], primer1.2.1,
    by rw [← definicija 3 (1 / 9) x (by norm_num) (by norm_num) (by norm_num), primer1.2.1, eq_comm]⟩
/-- Primer 1 c): 4ˣ = 8 ⟺ 2^(2x) = 2³ ⟺ 2x = 3 ⟺ x = 3/2; preizkus 4^(3/2) = (√4)³ = 2³ = 8.
trditev: MAT-SS-2/logaritem#p1c
besedilo: »c) Iščemo $x$, za katerega je $4^x = 8$. Obe števili zapišemo s potenco števila $2$: $2^{2x} = 2^3$, zato je $2x = 3$ in $x = \dfrac{3}{2}$. Preizkus: $4^{\frac{3}{2}} = \left(\sqrt{4}\right)^3 = 2^3 = 8$.« -/
theorem p1c (x : ℝ) : ((4 : ℝ) ^ x = 8 ↔ (2 : ℝ) ^ (2 * x) = 2 ^ (3 : ℝ)) ∧ ((2 : ℝ) ^ (2 * x) = 2 ^ (3 : ℝ) ↔ 2 * x = 3) ∧
    (2 * x = 3 ↔ x = 3 / 2) ∧ (4 : ℝ) ^ (3 / 2 : ℝ) = √4 ^ 3 ∧ √4 ^ 3 = (2 : ℝ) ^ 3 ∧ (2 : ℝ) ^ 3 = 8 :=
  ⟨by rw [Real.rpow_mul (by norm_num)]; norm_num, Real.rpow_right_inj (by norm_num) (by norm_num),
    by constructor <;> intro h <;> linarith, primer1.2.2.2.2.1, primer1.2.2.2.2.2.1, by norm_num⟩
/-- Primer 1 d): 0,001 = 1/1000 = 10⁻³, zato ima 10ˣ = 0,001 edino rešitev −3 = log 0,001.
trditev: MAT-SS-2/logaritem#p1d
besedilo: »d) Iščemo $x$, za katerega je $10^x = 0{,}001 = \dfrac{1}{1000} = 10^{-3}$, torej $\log 0{,}001 = -3$.« -/
theorem p1d (x : ℝ) : (0.001 : ℝ) = 1 / 1000 ∧ (1 / 1000 : ℝ) = 10 ^ (-3 : ℝ) ∧ ((10 : ℝ) ^ x = 0.001 ↔ x = -3) ∧ logb 10 0.001 = -3 :=
  have h := primer1.2.2.2.2.2.2.2
  ⟨h.1, h.2.1, by rw [← definicija 10 0.001 x (by norm_num) (by norm_num) (by norm_num), h.2.2, eq_comm], h.2.2⟩

/-! ## Primer 2 -/
/-- Primer 2: a) log₆ 9 + log₆ 4 = log₆(9·4) = log₆ 36 = 2; b) 2 log₃ 6 = log₃ 6² = log₃ 36, log₃ 36 − log₃ 4 = log₃(36/4) = log₃ 9 = 2; preverjanje: log₆
9 ≈ 1,2263, log₆ 4 ≈ 0,7737.
trditev: MAT-SS-2/logaritem#primer2
besedilo: »a) Posamezna logaritma nista »lepi« števili, vsota pa je: $\log_6 9 + \log_6 4 = \log_6 (9 \cdot 4) = \log_6 36$. 2. Ker je $6^2 = 36$, je $\log_6 36 = 2$. 3. b) Najprej koeficient $2$ prenesemo v eksponent: $2\log_3 6 = \log_3 6^2 = \log_3 36$. 4. Nato uporabimo pravilo za razliko: $\log_3 36 - \log_3 4 = \log_3 \dfrac{36}{4} = \log_3 9 = 2$. 5. Preverjanje z računalom: $\log_6 9 \approx 1{,}2263$ in $\log_6 4 \approx 0{,}7737$, vsota je $2{,}0000$.« -/
theorem primer2 : logb 6 9 + logb 6 4 = logb 6 (9 * 4) ∧ logb 6 (9 * 4) = logb 6 36 ∧ logb 6 36 = 2 ∧ 2 * logb 3 6 = logb 3 (6 ^ 2) ∧
    logb 3 (6 ^ 2) = logb 3 36 ∧ logb 3 36 - logb 3 4 = logb 3 (36 / 4) ∧ logb 3 (36 / 4) = logb 3 9 ∧ logb 3 9 = 2 ∧
    (1.22625 < logb 6 9 ∧ logb 6 9 < 1.22635) ∧ (0.77365 < logb 6 4 ∧ logb 6 4 < 0.77375) := by
  have l36 : logb 6 36 = 2 := vr (by norm_num) (by norm_num) (by norm_num)
  have e : logb 6 9 + logb 6 4 = logb 6 (9 * 4) := (Real.logb_mul (by norm_num) (by norm_num)).symm
  have l6 : Real.log 6 = Real.log 2 + Real.log 3 := by rw [← Real.log_mul (by norm_num) (by norm_num)]; norm_num
  have l4 : Real.log 4 = 2 * Real.log 2 := by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.log_pow]; norm_num
  obtain ⟨⟨a1, a2⟩, d1, d2⟩ := And.intro ln2 ln3
  have q : _ < logb 6 4 ∧ logb 6 4 < _ := kvocient (a₁ := 1.3862943) (a₂ := 1.3862944) (b₁ := 1.7917591) (b₂ := 1.7917602) (by norm_num)
    (by norm_num) (by linarith) (by linarith) (by linarith) (by linarith)
  have e' := e
  rw [show (9 : ℝ) * 4 = 36 by norm_num, l36] at e'
  exact ⟨e, by norm_num, l36, by rw [Real.logb_pow]; norm_num, by norm_num, (Real.logb_div (by norm_num) (by norm_num)).symm, by norm_num,
    vr (by norm_num) (by norm_num) (by norm_num), ⟨by linarith [q.2], by linarith [q.1]⟩, by linarith [q.1], by linarith [q.2]⟩
/-- Obrazec pri Primeru 2: logₐ x + logₐ y = logₐ(xy), logₐ x − logₐ y = logₐ(x/y), n·logₐ x = logₐ xⁿ (x, y > 0).
trditev: MAT-SS-2/logaritem#obrazec2
besedilo: »$\log_a x + \log_a y = \log_a (xy)$, $\;\log_a x - \log_a y = \log_a \dfrac{x}{y}$, $\;n \log_a x = \log_a x^n$« -/
theorem obrazec2 (a x y n : ℝ) (hx : 0 < x) (hy : 0 < y) : logb a x + logb a y = logb a (x * y) ∧ logb a x - logb a y = logb a (x / y) ∧
    n * logb a x = logb a (x ^ n) :=
  ⟨(Real.logb_mul hx.ne' hy.ne').symm, (Real.logb_div hx.ne' hy.ne').symm, (Real.logb_rpow_eq_mul_logb_of_pos hx).symm⟩
example := obrazec2 6 9 4 2 (by norm_num) (by norm_num)
/-- Primer 2 a): log₆ 9 + log₆ 4 = log₆(9·4) = log₆ 36; posamezni vrednosti nista celi števili (1 < log₆ 9 < 2, 0 < log₆ 4 < 1).
trditev: MAT-SS-2/logaritem#p2-vsota
besedilo: »a) Posamezna logaritma nista »lepi« števili, vsota pa je: $\log_6 9 + \log_6 4 = \log_6 (9 \cdot 4) = \log_6 36$.« -/
theorem p2_vsota : logb 6 9 + logb 6 4 = logb 6 (9 * 4) ∧ logb 6 (9 * 4) = logb 6 36 ∧ (1 < logb 6 9 ∧ logb 6 9 < 2) ∧ 0 < logb 6 4 ∧
    logb 6 4 < 1 := by
  obtain ⟨h1, h2, -, -, -, -, -, -, h3, h4⟩ := primer2
  exact ⟨h1, h2, ⟨by linarith [h3.1], by linarith [h3.2]⟩, by linarith [h4.1], by linarith [h4.2]⟩
/-- Primer 2 a): 6² = 36, zato log₆ 36 = 2.
trditev: MAT-SS-2/logaritem#p2-vrednost
besedilo: »Ker je $6^2 = 36$, je $\log_6 36 = 2$.« -/
theorem p2_vrednost : (6 : ℝ) ^ (2 : ℝ) = 36 ∧ logb 6 36 = 2 := ⟨by norm_num, primer2.2.2.1⟩
/-- Primer 2 b): 2 log₃ 6 = log₃ 6² = log₃ 36.
trditev: MAT-SS-2/logaritem#p2-koeficient
besedilo: »b) Najprej koeficient $2$ prenesemo v eksponent: $2\log_3 6 = \log_3 6^2 = \log_3 36$.« -/
theorem p2_koeficient : 2 * logb 3 6 = logb 3 (6 ^ 2) ∧ logb 3 (6 ^ 2) = logb 3 36 := ⟨primer2.2.2.2.1, by norm_num⟩
/-- Primer 2 b): log₃ 36 − log₃ 4 = log₃(36/4) = log₃ 9 = 2.
trditev: MAT-SS-2/logaritem#p2-razlika
besedilo: »Nato uporabimo pravilo za razliko: $\log_3 36 - \log_3 4 = \log_3 \dfrac{36}{4} = \log_3 9 = 2$.« -/
theorem p2_razlika : logb 3 36 - logb 3 4 = logb 3 (36 / 4) ∧ logb 3 (36 / 4) = logb 3 9 ∧ logb 3 9 = 2 :=
  ⟨primer2.2.2.2.2.2.1, by norm_num, primer2.2.2.2.2.2.2.2.1⟩

/-! ## Primer 3 -/
/-- Primer 3 a): 72 = 8·9 = 2³·3², log 72 = 3 log 2 + 2 log 3 ≈ 3·0,3010 + 2·0,4771 = 0,9030 + 0,9542 = 1,8572 (≈ 1,857; tudi prava vrednost log 72 ≈
1,857).
trditev: MAT-SS-2/logaritem#primer3a
besedilo: »$\log 72 = \log 2^3 + \log 3^2 = 3\log 2 + 2\log 3 \approx 3 \cdot 0{,}3010 + 2 \cdot 0{,}4771 = 0{,}9030 + 0{,}9542 = 1{,}8572$« -/
theorem primer3a : (72 : ℝ) = 8 * 9 ∧ (8 : ℝ) * 9 = 2 ^ 3 * 3 ^ 2 ∧ logb 10 72 = 3 * logb 10 2 + 2 * logb 10 3 ∧ (3 : ℝ)
    * 0.3010 + 2 * 0.4771 = 0.9030 + 0.9542 ∧ (0.9030 : ℝ) + 0.9542 = 1.8572 ∧ (1.8565 < logb 10 72 ∧ logb 10 72 < 1.8575) := by
  have e : logb 10 72 = 3 * logb 10 2 + 2 * logb 10 3 := by
    rw [show (72 : ℝ) = 2 ^ 3 * 3 ^ 2 by norm_num, Real.logb_mul (by norm_num) (by norm_num), Real.logb_pow, Real.logb_pow]; norm_num
  exact ⟨by norm_num, by norm_num, e, by norm_num, by norm_num, by linarith [lg2.1, lg3.1], by linarith [lg2.2, lg3.2]⟩
/-- Primer 3 b): log₆ 24 = log 24/log 6, 24 = 2³·3, 6 = 2·3, log 24 = 3 log 2 + log 3 ≈ 1,3801, log 6 = log 2 + log 3 ≈ 0,7781; 1,3801/0,7781 ≈ 1,7737 ≈
1,774 (tudi prava vrednost ≈ 1,774); 6¹ < 24 < 6², zato 1 < log₆ 24 < 2.
trditev: MAT-SS-2/logaritem#primer3b
besedilo: »b) Prehod na desetiški logaritem: $\log_6 24 = \dfrac{\log 24}{\log 6}$. 4. Razcepimo: $24 = 2^3 \cdot 3$ in $6 = 2 \cdot 3$. Zato je $\log 24 = 3\log 2 + \log 3 \approx 0{,}9030 + 0{,}4771 = 1{,}3801$ in $\log 6 = \log 2 + \log 3 \approx 0{,}7781$. 5. $\log_6 24 \approx \dfrac{1{,}3801}{0{,}7781} \approx 1{,}7737$, zaokroženo $1{,}774$. 6. Smiselnost: $6^1 = 6$ in $6^2 = 36$, število $24$ leži vmes, zato mora biti $\log_6 24$ med $1$ in $2$. Ujema se.« -/
theorem primer3b : logb 6 24 = logb 10 24 / logb 10 6 ∧ logb 10 24 = 3 * logb 10 2 + logb 10 3 ∧ logb 10 6 = logb 10 2 + logb 10 3 ∧
    (0.9030 : ℝ) + 0.4771 = 1.3801 ∧ (0.3010 : ℝ) + 0.4771 = 0.7781 ∧ (1.77365 < (1.3801 : ℝ) / 0.7781 ∧ (1.3801 : ℝ) / 0.7781 < 1.77375) ∧
    (1.7735 < logb 6 24 ∧ logb 6 24 < 1.7745) ∧ (1 < logb 6 24 ∧ logb 6 24 < 2) := by
  have e24 : logb 10 24 = 3 * logb 10 2 + logb 10 3 := by
    rw [show (24 : ℝ) = 2 ^ 3 * 3 by norm_num, Real.logb_mul (by norm_num) (by norm_num), Real.logb_pow]; norm_num
  have e6 : logb 10 6 = logb 10 2 + logb 10 3 := by rw [← Real.logb_mul (by norm_num) (by norm_num)]; norm_num
  obtain ⟨⟨g1, g2⟩, h1, h2⟩ := And.intro lg2 lg3
  have q := kvocient (a := logb 10 24) (b := logb 10 6) (a₁ := 1.3802) (a₂ := 1.38043) (b₁ := 0.7781) (b₂ := 0.77816) (by norm_num)
    (by norm_num) (by linarith) (by linarith) (by linarith) (by linarith)
  have hp := (prehod 6 24 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.1
  rw [← hp] at q
  exact ⟨hp, e24, e6, by norm_num, by norm_num, by norm_num, ⟨by linarith [q.1], by linarith [q.2]⟩, by linarith [q.1], by linarith [q.2]⟩
/-- Obrazec pri Primeru 3 (za desetiški logaritem): log(xy) = log x + log y, log xⁿ = n log x, logₐ b = log b/log a.
trditev: MAT-SS-2/logaritem#obrazec3
besedilo: »$\log (xy) = \log x + \log y$, $\;\log x^n = n \log x$, $\;\log_a b = \dfrac{\log b}{\log a}$« -/
theorem obrazec3 (a b x y n : ℝ) (hx : 0 < x) (hy : 0 < y) (ha : 0 < a) (ha1 : a ≠ 1) (hb : 0 < b) : logb 10 (x * y)
    = logb 10 x + logb 10 y ∧ logb 10 (x ^ n) = n * logb 10 x ∧ logb a b = logb 10 b / logb 10 a :=
  ⟨Real.logb_mul hx.ne' hy.ne', Real.logb_rpow_eq_mul_logb_of_pos hx, (prehod_log_ln a b ha ha1 hb).1⟩
example := obrazec3 6 24 8 9 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Primer 3 a): 72 = 8·9 = 2³·3², 2 in 3 pa sta praštevili.
trditev: MAT-SS-2/logaritem#p3-razcep
besedilo: »a) Število $72$ razcepimo na prafaktorje: $72 = 8 \cdot 9 = 2^3 \cdot 3^2$.« -/
theorem p3_razcep : 72 = 8 * 9 ∧ 8 * 9 = 2 ^ 3 * 3 ^ 2 ∧ Nat.Prime 2 ∧ Nat.Prime 3 := ⟨rfl, rfl, Nat.prime_two, Nat.prime_three⟩
/-- Primer 3 b): log₆ 24 = log 24/log 6.
trditev: MAT-SS-2/logaritem#p3-prehod
besedilo: »b) Prehod na desetiški logaritem: $\log_6 24 = \dfrac{\log 24}{\log 6}$.« -/
theorem p3_prehod : logb 6 24 = logb 10 24 / logb 10 6 := primer3b.1
/-- Primer 3 b): 24 = 2³·3, 6 = 2·3, log 24 = 3 log 2 + log 3 in log 6 = log 2 + log 3; 0,9030 + 0,4771 = 1,3801 se od log 24 razlikuje za manj kot 0,0002,
0,7781 od log 6 za manj kot 0,0001.
trditev: MAT-SS-2/logaritem#p3-stevec
besedilo: »Razcepimo: $24 = 2^3 \cdot 3$ in $6 = 2 \cdot 3$. Zato je $\log 24 = 3\log 2 + \log 3 \approx 0{,}9030 + 0{,}4771 = 1{,}3801$ in $\log 6 = \log 2 + \log 3 \approx 0{,}7781$.« -/
theorem p3_stevec : (24 = 2 ^ 3 * 3 ∧ 6 = 2 * 3) ∧ logb 10 24 = 3 * logb 10 2 + logb 10 3 ∧ (0.9030 : ℝ) + 0.4771 = 1.3801 ∧
    |logb 10 24 - 1.3801| < 0.0002 ∧ logb 10 6 = logb 10 2 + logb 10 3 ∧ |logb 10 6 - 0.7781| < 0.0001 := by
  have h := primer3b
  exact ⟨⟨rfl, rfl⟩, h.2.1, by norm_num, by rw [h.2.1, abs_lt]; constructor <;> linarith [lg2.1, lg2.2, lg3.1, lg3.2], h.2.2.1,
    by rw [h.2.2.1, abs_lt]; constructor <;> linarith [lg2.1, lg2.2, lg3.1, lg3.2]⟩
/-- Primer 3 b): 6¹ = 6 < 24 < 36 = 6², zato je log₆ 24 med 1 in 2.
trditev: MAT-SS-2/logaritem#p3-smiselnost
besedilo: »Smiselnost: $6^1 = 6$ in $6^2 = 36$, število $24$ leži vmes, zato mora biti $\log_6 24$ med $1$ in $2$. Ujema se.« -/
theorem p3_smiselnost : (6 : ℝ) ^ 1 = 6 ∧ (6 : ℝ) ^ 2 = 36 ∧ (6 < 24 ∧ 24 < 36) ∧ 1 < logb 6 24 ∧ logb 6 24 < 2 :=
  ⟨by norm_num, by norm_num, by norm_num, primer3b.2.2.2.2.2.2.2⟩

/-! ## Primer 4: tlak -/
/-- Primer 4: 1013·0,88ʰ = 500 ⟺ 0,88ʰ = 500/1013 ⟺ h = log₀,₈₈(500/1013) = log(500/1013)/log 0,88.
trditev: MAT-SS-2/logaritem#primer4
besedilo: »Enačba: $1013 \cdot 0{,}88^h = 500$.« -/
theorem primer4 (h : ℝ) : (1013 * (0.88 : ℝ) ^ h = 500 ↔ (0.88 : ℝ) ^ h = 500 / 1013) ∧
    ((0.88 : ℝ) ^ h = 500 / 1013 ↔ h = logb 0.88 (500 / 1013)) ∧ logb 0.88 (500 / 1013) = logb 10 (500 / 1013) / logb 10 0.88 := by
  refine ⟨by constructor <;> intro h1 <;> linarith, ?_,
    (prehod 0.88 (500 / 1013) 10 (by norm_num) (by norm_num) (by positivity) (by norm_num) (by positivity)).2.1⟩
  rw [eq_comm (a := h), definicija 0.88 (500 / 1013) h (by norm_num) (by norm_num) (by norm_num)]
/-- Primer 4, premisli: 500/1013 ≈ 0,4936; log 0,4936 ≈ −0,3066; log 0,88 ≈ −0,0555; h ≈ 5,52 (≈ 5,5 km); 0,88⁵ ≈ 0,53, 0,88⁶ ≈ 0,46, zato 5 < h < 6.
trditev: MAT-SS-2/logaritem#primer4-vrednost
besedilo: »$\log 0{,}4936 \approx -0{,}3066$ in $\log 0{,}88 \approx -0{,}0555$. Oba logaritma sta negativna (logaritmanda sta manjša od $1$), kvocient je pozitiven: $h \approx 5{,}52$. Smiselnost: $0{,}88^5 \approx 0{,}53$ in $0{,}88^6 \approx 0{,}46$, iskani $0{,}4936$ leži vmes, zato je $h$ med $5$ in $6$.« -/
theorem primer4_vrednost : ((0.49355 : ℝ) < 500 / 1013 ∧ (500 : ℝ) / 1013 < 0.49365) ∧
    (-0.30665 < logb 10 0.4936 ∧ logb 10 0.4936 < -0.30655) ∧ (-0.05555 < logb 10 0.88 ∧ logb 10 0.88 < -0.05545) ∧
    (5.515 < logb 0.88 (500 / 1013) ∧ logb 0.88 (500 / 1013) < 5.525) ∧ ((0.525 : ℝ) < 0.88 ^ 5 ∧ (0.88 : ℝ) ^ 5 < 0.535) ∧
    ((0.455 : ℝ) < 0.88 ^ 6 ∧ (0.88 : ℝ) ^ 6 < 0.465) ∧ (5 < logb 0.88 (500 / 1013) ∧ logb 0.88 (500 / 1013) < 6) := by
  have h88 := log_vrsta 0.12 (by norm_num [abs_of_pos]) 10
  have h13 := log_vrsta (13 / 1013) (by norm_num [abs_of_pos]) 5
  have h128 := log_vrsta 0.0128 (by norm_num [abs_of_pos]) 5
  norm_num [Finset.sum_range_succ, abs_of_pos] at h88 h13 h128; obtain ⟨⟨a1, a2⟩, _, b1, b2⟩ := And.intro ln2 ln10
  have p : ∀ x : ℝ, 0 < x → Real.log (2⁻¹ * x) = -Real.log 2 + Real.log x := fun x hx => by
    rw [Real.log_mul (by norm_num) hx.ne', Real.log_inv]
  have e5 := p (1000 / 1013) (by norm_num)
  have e4 := p (1234 / 1250) (by norm_num)
  rw [show (2⁻¹ * (1000 / 1013) : ℝ) = 500 / 1013 by norm_num] at e5; rw [show (2⁻¹ * (1234 / 1250) : ℝ) = 0.4936 by norm_num] at e4
  have k1 : 0.127833 < -Real.log 0.88 := by linarith [h88.1, h88.2]
  have k2 : -Real.log 0.88 < 0.127834 := by linarith [h88.1, h88.2]
  have qh := kvocient (a := -Real.log (500 / 1013)) (a₁ := 0.706063) (a₂ := 0.706064) (by norm_num) (by norm_num)
    (by linarith [h13.1, h13.2]) (by linarith [h13.1, h13.2]) k1 k2
  have q4 := kvocient (a := -Real.log 0.4936) (a₁ := 0.706029) (a₂ := 0.706031) (by norm_num) (by norm_num)
    (by linarith [h128.1, h128.2]) (by linarith [h128.1, h128.2]) b1 b2
  have q8 := kvocient (by norm_num) (by norm_num) k1 k2 b1 b2
  rw [neg_div_neg_eq] at qh; rw [neg_div] at q4 q8; simp only [logb]
  refine ⟨by norm_num, ?_, ?_, ?_, by norm_num, by norm_num, ?_⟩ <;> constructor <;> linarith [q4.1, q4.2, q8.1, q8.2, qh.1, qh.2]
/-- Obrazec pri Primeru 4: aˣ = b ⟺ x = logₐ b in logₐ b = log b/log a (a, b > 0, a ≠ 1).
trditev: MAT-SS-2/logaritem#obrazec4
besedilo: »$\;a^x = b \iff x = \log_a b$; $\;\log_a b = \dfrac{\log b}{\log a}$« -/
theorem obrazec4 (a b x : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hb : 0 < b) : (a ^ x = b ↔ x = logb a b) ∧ logb a b = logb 10 b / logb 10 a :=
  ⟨by rw [eq_comm (a := x)]; exact (definicija a b x ha ha1 hb).symm, (prehod_log_ln a b ha ha1 hb).1⟩
example := obrazec4 0.88 0.5 5 (by norm_num) (by norm_num) (by norm_num)
/-- Primer 4, korak 1: 1013·0,88ʰ = 500 ⟺ 0,88ʰ = 500/1013, to pa je med 0,49355 in 0,49365.
trditev: MAT-SS-2/logaritem#p4-delimo
besedilo: »Enačba: $1013 \cdot 0{,}88^h = 500$. Delimo s $1013$: $0{,}88^h = \dfrac{500}{1013} \approx 0{,}4936$.« -/
theorem p4_delimo (h : ℝ) : (1013 * (0.88 : ℝ) ^ h = 500 ↔ (0.88 : ℝ) ^ h = 500 / 1013) ∧ (0.49355 : ℝ) < 500 / 1013 ∧ (500 : ℝ)
    / 1013 < 0.49365 :=
  ⟨(primer4 h).1, primer4_vrednost.1⟩
/-- Primer 4, korak 2: 0,88ʰ = 0,4936 ⟺ h = log₀,₈₈ 0,4936, to pa je log 0,4936/log 0,88.
trditev: MAT-SS-2/logaritem#p4-prehod
besedilo: »Po definiciji je $h = \log_{0{,}88} 0{,}4936$. Take tipke ni, zato preidemo na desetiški logaritem: $h = \dfrac{\log 0{,}4936}{\log 0{,}88}$.« -/
theorem p4_prehod (h : ℝ) : ((0.88 : ℝ) ^ h = 0.4936 ↔ h = logb 0.88 0.4936) ∧ logb 0.88 0.4936 = logb 10 0.4936 / logb 10 0.88 :=
  obrazec4 0.88 0.4936 h (by norm_num) (by norm_num) (by norm_num)

/-! ## Primer 5: naravni logaritem -/
/-- Primer 5: a) ln e³ = 3, ln(1/e) = ln e⁻¹ = −1, vsota 3 − 1 = 2; b) 2 ln 3 = ln 3² = ln 9, e^(2 ln 3) = e^(ln 9) = 9; c) e^(2x−1) = 5 ⟺ 2x − 1 = ln 5 ⟺
x = (1 + ln 5)/2.
trditev: MAT-SS-2/logaritem#primer5
besedilo: »a) $\ln \mathrm{e}^3 = 3$ in $\ln \dfrac{1}{\mathrm{e}} = \ln \mathrm{e}^{-1} = -1$, vsota je $3 - 1 = 2$. 2. b) Koeficient $2$ prenesemo v eksponent: $2\ln 3 = \ln 3^2 = \ln 9$. 3. b) Zato je $\mathrm{e}^{2\ln 3} = \mathrm{e}^{\ln 9} = 9$. 4. c) Po definiciji je $2x - 1 = \ln 5$, zato je $x = \dfrac{1 + \ln 5}{2}$.« -/
theorem primer5 (x : ℝ) : Real.log (Real.exp 3) = 3 ∧ Real.log (1 / Real.exp 1) = Real.log (Real.exp (-1)) ∧ Real.log (Real.exp (-1))
    = -1 ∧ (3 : ℝ) - 1 = 2 ∧ 2 * Real.log 3 = Real.log (3 ^ 2) ∧ Real.log ((3 : ℝ) ^ 2) = Real.log 9 ∧ Real.exp (2 * Real.log 3) = 9 ∧
    (Real.exp (2 * x - 1) = 5 ↔ 2 * x - 1 = Real.log 5) ∧ (2 * x - 1 = Real.log 5 ↔ x = (1 + Real.log 5) / 2) := by
  have h9 : 2 * Real.log 3 = Real.log (3 ^ 2) := by rw [Real.log_pow]; norm_num
  exact ⟨Real.log_exp 3, by rw [one_div, Real.exp_neg], Real.log_exp (-1), by norm_num, h9, by norm_num,
    by rw [h9, Real.exp_log (by norm_num)]; norm_num, ⟨fun h => by rw [← h, Real.log_exp], fun h => by rw [h, Real.exp_log (by norm_num)]⟩,
    by constructor <;> intro h <;> linarith⟩
/-- Primer 5 c): ln 5 ≈ 1,6094, x = (1 + ln 5)/2 ≈ 2,6094/2 ≈ 1,3047 ≈ 1,30; preizkus 2·1,3047 − 1 = 1,6094 in e^1,6094 ≈ 5,000.
trditev: MAT-SS-2/logaritem#primer5-vrednost
besedilo: »c) Z računalom: $\ln 5 \approx 1{,}6094$ in $x \approx \dfrac{2{,}6094}{2} \approx 1{,}3047$, zaokroženo $1{,}30$. 6. Preizkus: $2 \cdot 1{,}3047 - 1 = 1{,}6094$ in $\mathrm{e}^{1{,}6094} \approx 5{,}000$.« -/
theorem primer5_vrednost : (1.60935 < Real.log 5 ∧ Real.log 5 < 1.60945) ∧
    (1.30465 < (1 + Real.log 5) / 2 ∧ (1 + Real.log 5) / 2 < 1.30475) ∧ (1.295 < (1 + Real.log 5) / 2 ∧ (1 + Real.log 5) / 2 < 1.305) ∧
    (2 : ℝ) * 1.3047 - 1 = 1.6094 ∧ (2.6094 : ℝ) / 2 = 1.3047 ∧ (4.9995 < Real.exp 1.6094 ∧ Real.exp 1.6094 < 5.0005) := by
  obtain ⟨c1, c2⟩ := ln5
  have e1 := Real.add_one_le_exp (1.6094 - Real.log 5)
  have e2 := Real.exp_le_one_iff.2 (show 1.6094 - Real.log 5 ≤ 0 by linarith)
  rw [Real.exp_sub, Real.exp_log (by norm_num)] at e1 e2
  refine ⟨?_, ?_, ?_, by norm_num, by norm_num, ?_⟩ <;> constructor <;> linarith
/-- Obrazec pri Primeru 5: ln eˣ = x, e^(ln b) = b, n·ln x = ln xⁿ (x > 0), eˣ = b ⟺ x = ln b (b > 0).
trditev: MAT-SS-2/logaritem#obrazec5
besedilo: »$\ln \mathrm{e}^x = x$, $\;\mathrm{e}^{\ln b} = b$, $\;n \ln x = \ln x^n$; $\;\mathrm{e}^x = b \iff x = \ln b$« -/
theorem obrazec5 (x z b n : ℝ) (hz : 0 < z) (hb : 0 < b) : Real.log (Real.exp x) = x ∧ Real.exp (Real.log b) = b ∧
    n * Real.log z = Real.log (z ^ n) ∧ (Real.exp x = b ↔ x = Real.log b) :=
  ⟨Real.log_exp x, Real.exp_log hb, (Real.log_rpow hz n).symm, fun h => by rw [← h, Real.log_exp], fun h => by rw [h, Real.exp_log hb]⟩
example := obrazec5 3 3 5 2 (by norm_num) (by norm_num)
/-- Primer 5 a): ln e³ = 3, ln(1/e) = ln e⁻¹ = −1, vsota 3 − 1 = 2.
trditev: MAT-SS-2/logaritem#p5-vsota
besedilo: »a) $\ln \mathrm{e}^3 = 3$ in $\ln \dfrac{1}{\mathrm{e}} = \ln \mathrm{e}^{-1} = -1$, vsota je $3 - 1 = 2$.« -/
theorem p5_vsota : Real.log (Real.exp 3) = 3 ∧ Real.log (1 / Real.exp 1) = Real.log (Real.exp (-1)) ∧ Real.log (Real.exp (-1)) = -1 ∧
    Real.log (Real.exp 3) + Real.log (1 / Real.exp 1) = 3 - 1 ∧ (3 : ℝ) - 1 = 2 := by
  obtain ⟨h1, h2, h3, h4, -⟩ := primer5 0
  exact ⟨h1, h2, h3, by rw [h1, h2, h3]; ring, h4⟩
/-- Primer 5 b): 2 ln 3 = ln 3² = ln 9.
trditev: MAT-SS-2/logaritem#p5-koeficient
besedilo: »b) Koeficient $2$ prenesemo v eksponent: $2\ln 3 = \ln 3^2 = \ln 9$.« -/
theorem p5_koeficient : 2 * Real.log 3 = Real.log (3 ^ 2) ∧ Real.log ((3 : ℝ) ^ 2) = Real.log 9 :=
  ⟨(primer5 0).2.2.2.2.1, (primer5 0).2.2.2.2.2.1⟩
/-- Primer 5 b): e^(2 ln 3) = e^(ln 9) = 9.
trditev: MAT-SS-2/logaritem#p5-potenca
besedilo: »b) Zato je $\mathrm{e}^{2\ln 3} = \mathrm{e}^{\ln 9} = 9$.« -/
theorem p5_potenca : Real.exp (2 * Real.log 3) = Real.exp (Real.log 9) ∧ Real.exp (Real.log 9) = 9 :=
  ⟨by rw [p5_koeficient.1, p5_koeficient.2], Real.exp_log (by norm_num)⟩
/-- Primer 5 c): e^(2x−1) = 5 ⟺ 2x − 1 = ln 5 ⟺ x = (1 + ln 5)/2.
trditev: MAT-SS-2/logaritem#p5-enacba
besedilo: »c) Po definiciji je $2x - 1 = \ln 5$, zato je $x = \dfrac{1 + \ln 5}{2}$.« -/
theorem p5_enacba (x : ℝ) : (Real.exp (2 * x - 1) = 5 ↔ 2 * x - 1 = Real.log 5) ∧ (2 * x - 1 = Real.log 5 ↔ x = (1 + Real.log 5) / 2) :=
  (primer5 x).2.2.2.2.2.2.2
/-- Primer 5 c), preizkus: 2·1,3047 − 1 = 1,6094 in e^1,6094 je med 4,9995 in 5,0005.
trditev: MAT-SS-2/logaritem#p5-preizkus
besedilo: »Preizkus: $2 \cdot 1{,}3047 - 1 = 1{,}6094$ in $\mathrm{e}^{1{,}6094} \approx 5{,}000$.« -/
theorem p5_preizkus : (2 : ℝ) * 1.3047 - 1 = 1.6094 ∧ 4.9995 < Real.exp 1.6094 ∧ Real.exp 1.6094 < 5.0005 :=
  ⟨by norm_num, primer5_vrednost.2.2.2.2.2⟩

/-! ## Primer 6: hitrost hoje -/
/-- Primer 6 a): pomnožitev P z 10 poveča v za 0,15; A + 3B = 1,10 in A + 4B = 1,25 ⟺ B = 0,15 in A = 1,10 − 0,45 = 0,65; preizkus z vsemi vrsticami (log
10³ = 3, …, log 10⁶ = 6).
trditev: MAT-SS-2/logaritem#primer6a
besedilo: »a) Ko se $P$ pomnoži z $10$, se $v$ poveča za $0{,}15\,\mathrm{m/s}$: enak količnik, enaka razlika. Model je torej $v = A + B \log P$. 2. a) Iz prvih dveh vrstic: $A + 3B = 1{,}10$ in $A + 4B = 1{,}25$. Odštejemo: $B = 0{,}15$, nato $A = 1{,}10 - 0{,}45 = 0{,}65$. 3. a) Preizkus z zadnjo vrstico: $0{,}65 + 0{,}15 \cdot 6 = 1{,}55$. Model je $v = 0{,}65 + 0{,}15 \log P$ (v $\mathrm{m/s}$).« -/
theorem primer6a (A B : ℝ) : ((1.25 : ℝ) - 1.10 = 0.15 ∧ (1.40 : ℝ) - 1.25 = 0.15 ∧ (1.55 : ℝ) - 1.40 = 0.15) ∧
    ((A + 3 * B = 1.10 ∧ A + 4 * B = 1.25) ↔ (B = 0.15 ∧ A = 0.65)) ∧ (1.10 : ℝ) - 0.45 = 0.65 ∧
    (0.65 + 0.15 * logb 10 1000 = (1.10 : ℝ) ∧ 0.65 + 0.15 * logb 10 10000 = (1.25 : ℝ) ∧ 0.65 + 0.15 * logb 10 100000 = (1.40 : ℝ) ∧
    0.65 + 0.15 * logb 10 1000000 = (1.55 : ℝ)) := by
  have lp : ∀ k z : ℝ, (10 : ℝ) ^ k = z → logb 10 z = k := fun k z h => vr (by norm_num) (by norm_num) h
  rw [lp 3 1000 (by norm_num), lp 4 10000 (by norm_num), lp 5 100000 (by norm_num), lp 6 1000000 (by norm_num)]
  exact ⟨by norm_num, ⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩⟩, by norm_num, by norm_num⟩
/-- Primer 6 b), c): log 300000 ≈ 5,4771, v ≈ 1,47; M: log P = 4 + 0,3 = 4,3, P = 10^4,3 ≈ 19952,6 ≈ 20000 (10^0,3 ≈ 2, ker log 2 ≈ 0,30); v = 0,65 +
0,15·4,3 = 1,295 ≈ 1,3; model je linearen v log P.
trditev: MAT-SS-2/logaritem#primer6bc
besedilo: »b) $\log 300\,000 \approx 5{,}4771$, zato je $v \approx 0{,}65 + 0{,}15 \cdot 5{,}4771 \approx 1{,}47\,\mathrm{m/s}$. 5. c) M leži pri $\log P = 4 + 0{,}3 = 4{,}3$, zato je $P = 10^{4{,}3} \approx 19\,953$, približno $20\,000$ prebivalcev (ker je $\log 2 \approx 0{,}30$, je to faktor $2$ nad $10^4$). 6. c) Točke ležijo na premici, ker je $v$ linearna funkcija števila $\log P$. Pri M je $v = 0{,}65 + 0{,}15 \cdot 4{,}3 \approx 1{,}3\,\mathrm{m/s}$.« -/
theorem primer6bc : (5.47705 < logb 10 300000 ∧ logb 10 300000 < 5.47715) ∧
    (1.465 < 0.65 + 0.15 * logb 10 300000 ∧ 0.65 + 0.15 * logb 10 300000 < 1.475) ∧ (4 : ℝ) + 0.3 = 4.3 ∧ logb 10 ((10 : ℝ) ^ (4.3 : ℝ))
    = 4.3 ∧ (19952.55 < (10 : ℝ) ^ (4.3 : ℝ) ∧ (10 : ℝ) ^ (4.3 : ℝ) < 19952.65) ∧
    (1.95 < (10 : ℝ) ^ (0.3 : ℝ) ∧ (10 : ℝ) ^ (0.3 : ℝ) < 2.05) ∧ (0.65 : ℝ) + 0.15 * 4.3 = 1.295 ∧
    ((1.25 : ℝ) < 1.295 ∧ (1.295 : ℝ) < 1.35) := by
  have e : logb 10 300000 = logb 10 3 + 5 := by
    rw [show (300000 : ℝ) = 3 * 10 ^ (5 : ℝ) by norm_num, Real.logb_mul (by norm_num) (by norm_num), log_pot 10 5 (by norm_num) (by norm_num)]
  obtain ⟨h1, h2⟩ := lg3
  rw [e]
  exact ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩, by norm_num, log_pot 10 _ (by norm_num) (by norm_num),
    koren_med (p := 43) (q := 10) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num),
    koren_med (p := 3) (q := 10) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num), by norm_num, by norm_num⟩
/-- Obrazec pri Primeru 6: točka t dekade desno od oznake 10ⁿ (tj. pri log b = n + t) pripada številu b = 10^(n+t).
trditev: MAT-SS-2/logaritem#obrazec6
besedilo: »točka $t$ dekade desno od oznake $10^n$ pripada številu $10^{n + t}$« -/
theorem obrazec6 (n t b : ℝ) (hb : 0 < b) : logb 10 b = logb 10 (10 ^ n) + t ↔ b = 10 ^ (n + t) := by
  rw [log_pot 10 n (by norm_num) (by norm_num), definicija 10 b _ (by norm_num) (by norm_num) hb, eq_comm]
example := obrazec6 4 0.3 20000 (by norm_num)
/-- Primer 6 a): v tabeli se P trikrat pomnoži z 10, v pa se vsakič poveča za 0,15; tako se obnaša model A + B log P z B = 0,15.
trditev: MAT-SS-2/logaritem#p6-korak
besedilo: »a) Ko se $P$ pomnoži z $10$, se $v$ poveča za $0{,}15\,\mathrm{m/s}$: enak količnik, enaka razlika. Model je torej $v = A + B \log P$.« -/
theorem p6_korak (A P : ℝ) (hP : 0 < P) : ((10000 : ℝ) = 10 * 1000 ∧ (100000 : ℝ) = 10 * 10000 ∧ (1000000 : ℝ) = 10 * 100000) ∧
    ((1.25 : ℝ) = 1.10 + 0.15 ∧ (1.40 : ℝ) = 1.25 + 0.15 ∧ (1.55 : ℝ) = 1.40 + 0.15) ∧ A + 0.15 * logb 10 (10 * P) = (A + 0.15 * logb 10 P)
    + 0.15 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  rw [Real.logb_mul (by norm_num) hP.ne', Real.logb_self_eq_one (by norm_num)]; ring
example := p6_korak 0.65 1000 (by norm_num)
/-- Primer 6 a): vrstici P = 10³ in P = 10⁴ dasta A + 3B = 1,10 in A + 4B = 1,25; sistem ima edino rešitev B = 0,15, A = 1,10 − 0,45 = 0,65.
trditev: MAT-SS-2/logaritem#p6-sistem
besedilo: »a) Iz prvih dveh vrstic: $A + 3B = 1{,}10$ in $A + 4B = 1{,}25$. Odštejemo: $B = 0{,}15$, nato $A = 1{,}10 - 0{,}45 = 0{,}65$.« -/
theorem p6_sistem (A B : ℝ) : (A + B * logb 10 1000 = A + 3 * B ∧ A + B * logb 10 10000 = A + 4 * B) ∧
    (A + 3 * B = 1.10 ∧ A + 4 * B = 1.25 ↔ B = 0.15 ∧ A = 1.10 - 0.45) ∧ (1.10 : ℝ) - 0.45 = 0.65 := by
  have h3 : logb 10 1000 = 3 := vr (by norm_num) (by norm_num) (by norm_num)
  have h4 : logb 10 10000 = 4 := vr (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by rw [h3, h4]; constructor <;> ring, ?_, by norm_num⟩
  rw [show (1.10 : ℝ) - 0.45 = 0.65 by norm_num]; exact (primer6a A B).2.1
/-- Primer 6 a): 0,65 + 0,15·6 = 1,55; model v = 0,65 + 0,15 log P da vse štiri vrednosti v tabeli.
trditev: MAT-SS-2/logaritem#p6-model
besedilo: »a) Preizkus z zadnjo vrstico: $0{,}65 + 0{,}15 \cdot 6 = 1{,}55$. Model je $v = 0{,}65 + 0{,}15 \log P$ (v $\mathrm{m/s}$).« -/
theorem p6_model (v : ℝ → ℝ) (hv : v = fun P => 0.65 + 0.15 * logb 10 P) : (0.65 : ℝ) + 0.15 * 6 = 1.55 ∧
    v 1000 = 1.10 ∧ v 10000 = 1.25 ∧ v 100000 = 1.40 ∧ v 1000000 = 1.55 := by subst hv; exact ⟨by norm_num, (primer6a 0 0).2.2.2⟩
example := p6_model _ rfl
/-- Primer 6 c): za P > 0 je log P = 4 + 0,3 ⟺ P = 10^4,3 = 10⁴·10^0,3; to je med 19952,5 in 19953,5, 10^0,3 pa se od 2 razlikuje za manj kot 0,01.
trditev: MAT-SS-2/logaritem#p6-mesto
besedilo: »c) M leži pri $\log P = 4 + 0{,}3 = 4{,}3$, zato je $P = 10^{4{,}3} \approx 19\,953$, približno $20\,000$ prebivalcev (ker je $\log 2 \approx 0{,}30$, je to faktor $2$ nad $10^4$).« -/
theorem p6_mesto (P : ℝ) (hP : 0 < P) : (logb 10 P = 4 + 0.3 ↔ P = 10 ^ (4.3 : ℝ)) ∧
    (19952.5 < (10 : ℝ) ^ (4.3 : ℝ) ∧ (10 : ℝ) ^ (4.3 : ℝ) < 19953.5) ∧ (10 : ℝ) ^ (4.3 : ℝ) = 10 ^ (4 : ℝ) * 10 ^ (0.3 : ℝ) ∧ |(10 : ℝ)
    ^ (0.3 : ℝ) - 2| < 0.01 ∧ 0.295 < logb 10 2 ∧ logb 10 2 < 0.305 := by
  have h := primer6bc.2.2.2.2.1
  have k : 1.99 < (10 : ℝ) ^ (0.3 : ℝ) ∧ (10 : ℝ) ^ (0.3 : ℝ) < 2.01 :=
    koren_med (p := 3) (q := 10) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨?_, ⟨by linarith [h.1], by linarith [h.2]⟩, ?_, ?_, by linarith [lg2.1], by linarith [lg2.2]⟩
  · rw [show (4 : ℝ) + 0.3 = 4.3 by norm_num, definicija 10 P _ (by norm_num) (by norm_num) hP, eq_comm]
  · rw [← Real.rpow_add (by norm_num)]; norm_num
  · rw [abs_lt]; constructor <;> linarith [k.1, k.2]
example := p6_mesto 20000 (by norm_num)
/-- Primer 6 c): v(P) = 0,65 + 0,15 log P je linearna funkcija števila u = log P (enak prirastek u da enak prirastek v); pri u = 4,3 je 0,65 + 0,15·4,3 =
1,295, kar je med 1,25 in 1,35.
trditev: MAT-SS-2/logaritem#p6-premica
besedilo: »c) Točke ležijo na premici, ker je $v$ linearna funkcija števila $\log P$. Pri M je $v = 0{,}65 + 0{,}15 \cdot 4{,}3 \approx 1{,}3\,\mathrm{m/s}$.« -/
theorem p6_premica (P Q : ℝ) (v : ℝ → ℝ) (hv : v = fun P => 0.65 + 0.15 * logb 10 P) : v Q - v P = 0.15 * (logb 10 Q - logb 10 P) ∧
    v (10 ^ (4.3 : ℝ)) = 0.65 + 0.15 * 4.3 ∧ (1.25 : ℝ) < 0.65 + 0.15 * 4.3 ∧ (0.65 : ℝ) + 0.15 * 4.3 < 1.35 := by
  subst hv; exact ⟨by ring, by simp only [log_pot 10 _ (show (0 : ℝ) < 10 by norm_num) (by norm_num)], by norm_num, by norm_num⟩
example := p6_premica 1000 10000 _ rfl
/-- Primer 6, odgovor: a) A + B log P gre skozi vrstici 10³ in 10⁴ natanko za A = 0,65 in B = 0,15; b) v(300 000) je med 1,465 in 1,475; c) P = 10^4,3 je
med 19 500 in 20 500, tam je v med 1,25 in 1,35.
trditev: MAT-SS-2/logaritem#p6-odgovor
besedilo: »Odgovor: a) $v = 0{,}65 + 0{,}15 \log P$; b) približno $1{,}47\,\mathrm{m/s}$; c) približno $20\,000$ prebivalcev in hitrost približno $1{,}3\,\mathrm{m/s}$.« -/
theorem p6_odgovor (A B : ℝ) : (A + B * logb 10 1000 = 1.10 ∧ A + B * logb 10 10000 = 1.25 ↔ B = 0.15 ∧ A = 0.65) ∧
    (1.465 < 0.65 + 0.15 * logb 10 300000 ∧ 0.65 + 0.15 * logb 10 300000 < 1.475) ∧
    (19500 < (10 : ℝ) ^ (4.3 : ℝ) ∧ (10 : ℝ) ^ (4.3 : ℝ) < 20500) ∧ 1.25 < 0.65 + 0.15 * logb 10 (10 ^ (4.3 : ℝ)) ∧
    0.65 + 0.15 * logb 10 (10 ^ (4.3 : ℝ)) < 1.35 := by
  have h := primer6bc.2.2.2.2.1
  refine ⟨?_, primer6bc.2.1, ⟨by linarith [h.1], by linarith [h.2]⟩, ?_⟩
  · rw [(p6_sistem A B).1.1, (p6_sistem A B).1.2]; exact (primer6a A B).2.1
  · rw [log_pot 10 _ (by norm_num) (by norm_num)]; norm_num

/-! ## Pogoste napake -/
/-- Pogoste napake: log(10 + 10) = log 20 ≈ 1,30 ≠ log 10 + log 10 = 2; log 100/log 10 = 2, log(100/10) = 1; log₂ 8 = log 8/log 2 = 3 (ne log 2/log 8 =
1/3; 2³ = 8); (log 1000)² = 9, log 1000² = 6; logₐ 1 = 0 (a⁰ = 1) za a > 0, a ≠ 1.
trditev: MAT-SS-2/logaritem#napake
besedilo: »Primer: $\dfrac{\log 100}{\log 10} = 2$, a $\log \dfrac{100}{10} = 1$.« -/
theorem napake (a : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : logb 10 (10 + 10) = logb 10 20 ∧ logb 10 20 ≠ logb 10 10 + logb 10 10 ∧
    logb 10 100 / logb 10 10 = 2 ∧ logb 10 (100 / 10) = 1 ∧ logb 2 8 = logb 10 8 / logb 10 2 ∧ logb 2 8 = 3 ∧
    logb 10 2 / logb 10 8 = 1 / 3 ∧ (logb 10 1000) ^ 2 = 9 ∧ logb 10 (1000 ^ 2) = 6 ∧ logb a 1 = 0 := by
  have _h := And.intro ha ha1
  have l1000 : logb 10 1000 = 3 := vr (by norm_num) (by norm_num) (by norm_num)
  have l100 : logb 10 100 = 2 := vr (by norm_num) (by norm_num) (by norm_num)
  have l10 : logb 10 10 = 1 := Real.logb_self_eq_one (by norm_num)
  have l8 : logb 2 8 = 3 := vr (by norm_num) (by norm_num) (by norm_num)
  have hp := (prehod 2 8 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.1
  exact ⟨by norm_num, by linarith [premisli_vsota.2.2.1.2], by rw [l100, l10]; norm_num, by rw [show (100 / 10 : ℝ) = 10 by norm_num, l10], hp,
    l8, by rw [← inv_div, ← hp, l8]; norm_num, by rw [l1000]; norm_num, by rw [Real.logb_pow, l1000]; norm_num, Real.logb_one⟩
example := napake (ha := (by norm_num : (0 : ℝ) < 10)) (ha1 := (by norm_num : (10 : ℝ) ≠ 1))
/-- Pogoste napake: za x, y > 0 je log x + log y = log(xy), zato log(x + y) = log x + log y velja le, če je x + y = xy; pri x = y = 10 ne velja (log 20 je
med 1,295 in 1,305, log 10 + log 10 = 2).
trditev: MAT-SS-2/logaritem#napaka-vsota
besedilo: »$\log (x + y) = \log x + \log y$ ne velja. Pravilo za vsoto logaritmov govori o **produktu**: $\log x + \log y = \log (xy)$. Preizkus: $\log (10 + 10) = \log 20 \approx 1{,}30$, $\log 10 + \log 10 = 2$« -/
theorem napaka_vsota (x y : ℝ) (hx : 0 < x) (hy : 0 < y) : logb 10 x + logb 10 y = logb 10 (x * y) ∧
    (logb 10 (x + y) = logb 10 x + logb 10 y ↔ x + y = x * y) ∧ logb 10 (10 + 10) = logb 10 20 ∧ (1.295 < logb 10 20 ∧ logb 10 20 < 1.305)
    ∧ logb 10 10 + logb 10 10 = 2 := by
  have e := (Real.logb_mul (b := 10) hx.ne' hy.ne').symm
  refine ⟨e, ?_, by norm_num, premisli_vsota.2.2⟩
  rw [e, (Real.logb_injOn_pos (by norm_num)).eq_iff (Set.mem_Ioi.2 (by positivity)) (Set.mem_Ioi.2 (by positivity))]
example := napaka_vsota 10 10 (by norm_num) (by norm_num)
/-- Pogoste napake in Ponovitev: za x, y > 0, y ≠ 1 je log x/log y = log_y x, log(x/y) pa log x − log y; pri x = 100, y = 10 je 2 ≠ 1.
trditev: MAT-SS-2/logaritem#napaka-kvocient
besedilo: »**Kvocient logaritmov namesto logaritma kvocienta.** $\dfrac{\log x}{\log y}$ ni enako $\log \dfrac{x}{y}$. Prvi izraz je po prehodu na novo osnovo $\log_y x$, drugi pa $\log x - \log y$. Primer: $\dfrac{\log 100}{\log 10} = 2$, a $\log \dfrac{100}{10} = 1$.« -/
theorem napaka_kvocient (x y : ℝ) (hx : 0 < x) (hy : 0 < y) (hy1 : y ≠ 1) : logb 10 x / logb 10 y = logb y x ∧ logb 10 (x / y)
    = logb 10 x - logb 10 y ∧ logb 10 100 / logb 10 10 = 2 ∧ logb 10 (100 / 10) = 1 :=
  have h := napake 10 (by norm_num) (by norm_num)
  ⟨(prehod_log_ln y x hy hy1 hx).1.symm, Real.logb_div hx.ne' hy.ne', h.2.2.1, h.2.2.2.1⟩
example := napaka_kvocient 100 10 (by norm_num) (by norm_num) (by norm_num)
/-- Pogoste napake: log₂ 8 = log 8/log 2 = 3 (2³ = 8), obrnjeni kvocient log 2/log 8 = 1/3 pa ni log₂ 8.
trditev: MAT-SS-2/logaritem#napaka-obrnjena
besedilo: »**Zamenjana števec in imenovalec pri prehodu (višja raven).** $\log_2 8 = \dfrac{\log 2}{\log 8} = \dfrac{1}{3}$ je napačno. Logaritmand gre v števec, osnova v imenovalec: $\log_2 8 = \dfrac{\log 8}{\log 2} = 3$. Hitri preizkus smiselnosti: $2^3 = 8$.« -/
theorem napaka_obrnjena : logb 2 8 = logb 10 8 / logb 10 2 ∧ logb 2 8 = 3 ∧ (2 : ℝ) ^ 3 = 8 ∧ logb 10 2 / logb 10 8 = 1 / 3 ∧
    logb 2 8 ≠ logb 10 2 / logb 10 8 := by
  obtain ⟨-, -, -, -, h1, h2, h3, -⟩ := napake 10 (by norm_num) (by norm_num)
  exact ⟨h1, h2, by norm_num, h3, by rw [h2, h3]; norm_num⟩
/-- Pogoste napake in Ponovitev: za x > 0 je log x² = 2 log x, (log x)² pa je temu enako le pri x = 1 ali x = 100; pri x = 1000 je 9 ≠ 6.
trditev: MAT-SS-2/logaritem#napaka-kvadrat
besedilo: »**Kvadrat logaritma in logaritem kvadrata.** $\left(\log x\right)^2$ ni isto kot $\log x^2$. Pravilo $\log x^2 = 2\log x$ velja le, ko je eksponent na logaritmandu. Za $x = 1000$: $\left(\log 1000\right)^2 = 9$, $\log 1000^2 = 6$.« -/
theorem napaka_kvadrat (x : ℝ) (hx : 0 < x) : logb 10 (x ^ 2) = 2 * logb 10 x ∧ (logb 10 x ^ 2 = logb 10 (x ^ 2) ↔ x = 1 ∨ x = 100) ∧
    logb 10 1000 ^ 2 = 9 ∧ logb 10 (1000 ^ 2) = 6 := by
  have e : logb 10 (x ^ 2) = 2 * logb 10 x := by rw [Real.logb_pow]; norm_num
  have h := napake 10 (by norm_num) (by norm_num)
  refine ⟨e, ?_, h.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2.1⟩
  rw [e, ← sub_eq_zero, show logb 10 x ^ 2 - 2 * logb 10 x = logb 10 x * (logb 10 x - 2) by ring, mul_eq_zero, sub_eq_zero,
    definicija 10 x 0 (by norm_num) (by norm_num) hx, definicija 10 x 2 (by norm_num) (by norm_num) hx, eq_comm, eq_comm (b := x)]
  norm_num
example := napaka_kvadrat 1000 (by norm_num)
/-- Pogoste napake: noben eksponent ne da 2ˣ = 0 ali 3ˣ = −9; pri a > 0 je aˣ > 0 za vsak x; a⁰ = 1, zato logₐ 1 = 0 ≠ 1.
trditev: MAT-SS-2/logaritem#napaka-nicla
besedilo: »**Logaritem ničle ali negativnega števila.** $\log_2 0 = 0$ ali $\log_3 (-9) = -2$ ni res. Logaritmand mora biti pozitiven, ker nobena potenca s pozitivno osnovo ni $0$ ali negativna. Pazi tudi: $\log_a 1 = 0$, ne $1$, ker je $a^0 = 1$.« -/
theorem napaka_nicla (a x : ℝ) (ha : 0 < a) : (¬ ∃ x : ℝ, (2 : ℝ) ^ x = 0) ∧ (¬ ∃ x : ℝ, (3 : ℝ) ^ x = -9) ∧ 0 < a ^ x ∧ a ^ (0 : ℝ) = 1 ∧
    logb a 1 = 0 ∧ logb a 1 ≠ 1 :=
  ⟨pogoji.2.2.2.1, pogoji.2.2.2.2.2, Real.rpow_pos_of_pos ha x, Real.rpow_zero a, Real.logb_one, by rw [Real.logb_one]; norm_num⟩
example := napaka_nicla 3 (-2) (by norm_num)
/-- Povzetek: logₐ 1 = 0 in logₐ a = 1 (a > 0, a ≠ 1).
trditev: MAT-SS-2/logaritem#povzetek-vrednosti
besedilo: »$$\log_a 1 = 0, \quad \log_a a = 1$$« -/
theorem povzetek_vrednosti (a : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : logb a 1 = 0 ∧ logb a a = 1 :=
  ⟨Real.logb_one, vr ha ha1 (Real.rpow_one a)⟩
example := povzetek_vrednosti 2 (by norm_num) (by norm_num)
/-- Povzetek: logₐ aˣ = x in a^(logₐ b) = b (a > 0, a ≠ 1, b > 0).
trditev: MAT-SS-2/logaritem#povzetek-inverz
besedilo: »$$\log_a a^x = x, \quad a^{\log_a b} = b$$« -/
theorem povzetek_inverz (a b x : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hb : 0 < b) : logb a (a ^ x) = x ∧ a ^ logb a b = b :=
  ⟨log_pot a x ha ha1, Real.rpow_logb ha ha1 hb⟩
example := povzetek_inverz 2 5 3 (by norm_num) (by norm_num) (by norm_num)
/-- Povzetek: logaritem z osnovo e je naravni logaritem.
trditev: MAT-SS-2/logaritem#povzetek-ln
besedilo: »**Naravni**: $\ln b = \log_{\mathrm{e}} b$.« -/
theorem povzetek_ln (b : ℝ) : Real.log b = logb (Real.exp 1) b := by rw [Real.logb, Real.log_exp, div_one]
/-- Povzetek, Ponovitev in Ustno vprašanje 2: logₐ(xy) = logₐ x + logₐ y za x, y > 0.
trditev: MAT-SS-2/logaritem#povzetek-produkt
besedilo: »\log_a (xy) = \log_a x + \log_a y« -/
theorem povzetek_produkt (a x y : ℝ) (hx : 0 < x) (hy : 0 < y) : logb a (x * y) = logb a x + logb a y := Real.logb_mul hx.ne' hy.ne'
example := povzetek_produkt 2 4 8 (by norm_num) (by norm_num)
/-- Povzetek: logₐ(x/y) = logₐ x − logₐ y za x, y > 0.
trditev: MAT-SS-2/logaritem#povzetek-kvocient
besedilo: »$$\log_a \frac{x}{y} = \log_a x - \log_a y$$« -/
theorem povzetek_kvocient (a x y : ℝ) (hx : 0 < x) (hy : 0 < y) : logb a (x / y) = logb a x - logb a y := Real.logb_div hx.ne' hy.ne'
example := povzetek_kvocient 2 4 8 (by norm_num) (by norm_num)
/-- Povzetek in Ponovitev: logₐ xⁿ = n·logₐ x za x > 0 in realen n.
trditev: MAT-SS-2/logaritem#povzetek-potenca
besedilo: »\log_a x^n = n \log_a x« -/
theorem povzetek_potenca (a x n : ℝ) (hx : 0 < x) : logb a (x ^ n) = n * logb a x := Real.logb_rpow_eq_mul_logb_of_pos hx
example := povzetek_potenca 3 9 5 (by norm_num)
/-- Povzetek: logₐ ⁿ√x = (1/n)·logₐ x za x > 0 in naravno n ≥ 2.
trditev: MAT-SS-2/logaritem#povzetek-koren
besedilo: »$$\log_a \sqrt[n]{x} = \frac{1}{n}\log_a x$$« -/
theorem povzetek_koren (a x : ℝ) (n : ℕ) (hn : 2 ≤ n) (hx : 0 < x) : logb a (x ^ (1 / n : ℝ)) = 1 / n * logb a x ∧ (x ^ (1 / n : ℝ))
    ^ n = x :=
  ⟨Real.logb_rpow_eq_mul_logb_of_pos hx, by rw [one_div, Real.rpow_inv_natCast_pow hx.le (by omega)]⟩
example := povzetek_koren 2 8 2 (by norm_num) (by norm_num)
/-- Ponovitev: logₐ 1 = 0, logₐ a = 1, a^(logₐ b) = b (a > 0, a ≠ 1, b > 0).
trditev: MAT-SS-2/logaritem#ponovitev-zveze
besedilo: »$\log_a 1 = 0$, $\;\log_a a = 1$, $\;a^{\log_a b} = b$ (na pamet)« -/
theorem ponovitev_zveze (a b : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hb : 0 < b) : logb a 1 = 0 ∧ logb a a = 1 ∧ a ^ logb a b = b :=
  ⟨Real.logb_one, (povzetek_vrednosti a ha ha1).2, Real.rpow_logb ha ha1 hb⟩
example := ponovitev_zveze 2 5 (by norm_num) (by norm_num) (by norm_num)
/-- Ponovitev: logₐ(x/y) = logₐ x − logₐ y za x, y > 0.
trditev: MAT-SS-2/logaritem#ponovitev-kvocient
besedilo: »$\log_a \dfrac{x}{y} = \log_a x - \log_a y$ (na pamet)« -/
theorem ponovitev_kvocient (a x y : ℝ) (hx : 0 < x) (hy : 0 < y) : logb a (x / y) = logb a x - logb a y := povzetek_kvocient a x y hx hy
example := ponovitev_kvocient 10 100 10 (by norm_num) (by norm_num)
/-- Ponovitev in Ustno vprašanje 3: logₐ b = log_c b/log_c a (a, b, c > 0; a, c ≠ 1).
trditev: MAT-SS-2/logaritem#ponovitev-prehod
besedilo: »$\log_a b = \dfrac{\log_c b}{\log_c a}$« -/
theorem ponovitev_prehod (a b c : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hb : 0 < b) (hc : 0 < c) (hc1 : c ≠ 1) :
    logb a b = logb c b / logb c a := prehod_formula a b c ha ha1 hb hc hc1
example := ponovitev_prehod 2 5 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Ponovitev: log(x + y) = log x + log y ne velja za vse x, y > 0 (velja le, če je x + y = xy).
trditev: MAT-SS-2/logaritem#ponovitev-vsota
besedilo: »$\log (x + y) \ne \log x + \log y$ (v splošnem): za vsoto pravila ni.« -/
theorem ponovitev_vsota (x y : ℝ) (hx : 0 < x) (hy : 0 < y) (h : x + y ≠ x * y) : logb 10 (x + y) ≠ logb 10 x + logb 10 y :=
  fun e => h ((napaka_vsota x y hx hy).2.1.1 e)
example := ponovitev_vsota 10 10 (by norm_num) (by norm_num) (by norm_num)
/-- Ponovitev: log x/log y = log_y x (x, y > 0, y ≠ 1), kar pri x = 100, y = 10 ni log(x/y).
trditev: MAT-SS-2/logaritem#ponovitev-novaosnova
besedilo: »$\dfrac{\log x}{\log y}$ ni $\log \dfrac{x}{y}$, ampak $\log_y x$.« -/
theorem ponovitev_novaosnova (x y : ℝ) (hx : 0 < x) (hy : 0 < y) (hy1 : y ≠ 1) : logb 10 x / logb 10 y = logb y x ∧
    logb 10 100 / logb 10 10 ≠ logb 10 (100 / 10) :=
  have h := napaka_kvocient x y hx hy hy1
  ⟨h.1, by rw [h.2.2.1, h.2.2.2]; norm_num⟩
example := ponovitev_novaosnova 8 2 (by norm_num) (by norm_num) (by norm_num)
/-- Ponovitev: (log x)² ≠ log x² za vsak x > 0 razen 1 in 100; pred logaritem gre eksponent logaritmanda (log x² = 2 log x).
trditev: MAT-SS-2/logaritem#ponovitev-kvadrat
besedilo: »$\left(\log x\right)^2 \ne \log x^2$ (v splošnem): pred logaritem gre le eksponent logaritmanda.« -/
theorem ponovitev_kvadrat (x : ℝ) (hx : 0 < x) (h1 : x ≠ 1) (h2 : x ≠ 100) : logb 10 x ^ 2 ≠ logb 10 (x ^ 2) ∧
    logb 10 (x ^ 2) = 2 * logb 10 x := ⟨fun e => ((napaka_kvadrat x hx).2.1.1 e).elim h1 h2, (napaka_kvadrat x hx).1⟩
example := ponovitev_kvadrat 1000 (by norm_num) (by norm_num) (by norm_num)

/-! ## Za maturo -/
/-- Za maturo, naloga 1 in RAČUN: log₂ 24 + log₂(2/3) = log₂(24·2/3) = log₂ 16 = 4, √5 = 5^(1/2), log₅ √5 = 1/2, vrednost 4 − 1/2 = 7/2.
trditev: MAT-SS-2/logaritem#matura1
besedilo: »Logaritma z osnovo $2$ združimo: $\log_2 24 + \log_2 \dfrac{2}{3} = \log_2 \left(24 \cdot \dfrac{2}{3}\right) = \log_2 16 = 4$. 2. Ker je $\sqrt{5} = 5^{\frac{1}{2}}$, je $\log_5 \sqrt{5} = \dfrac{1}{2}$. 3. Vrednost izraza je $4 - \dfrac{1}{2} = \dfrac{7}{2}$.« -/
theorem matura1 : logb 2 24 + logb 2 (2 / 3) = logb 2 (24 * (2 / 3)) ∧ (24 : ℝ) * (2 / 3) = 16 ∧ logb 2 16 = 4 ∧ logb 5 (√5) = 1 / 2 ∧
    (4 : ℝ) - 1 / 2 = 7 / 2 ∧ logb 2 24 + logb 2 (2 / 3) - logb 5 (√5) = 7 / 2 := by
  have h1 : logb 2 24 + logb 2 (2 / 3) = logb 2 (24 * (2 / 3)) := (Real.logb_mul (by norm_num) (by norm_num)).symm
  have h16 : logb 2 16 = 4 := vr (by norm_num) (by norm_num) (by norm_num)
  have h5 : logb 5 √5 = 1 / 2 := vr (by norm_num) (by norm_num) (Real.sqrt_eq_rpow 5).symm
  exact ⟨h1, by norm_num, h16, h5, by norm_num, by rw [h1, h5, show (24 : ℝ) * (2 / 3) = 16 by norm_num, h16]; norm_num⟩
/-- Za maturo, naloga 1: log₂ 24 + log₂(2/3) = log₂(24·2/3) = log₂ 16 = 4.
trditev: MAT-SS-2/logaritem#m1-zdruzimo
besedilo: »Logaritma z osnovo $2$ združimo: $\log_2 24 + \log_2 \dfrac{2}{3} = \log_2 \left(24 \cdot \dfrac{2}{3}\right) = \log_2 16 = 4$.« -/
theorem m1_zdruzimo : logb 2 24 + logb 2 (2 / 3) = logb 2 (24 * (2 / 3)) ∧ logb 2 (24 * (2 / 3)) = logb 2 16 ∧ logb 2 16 = 4 :=
  ⟨matura1.1, by norm_num, matura1.2.2.1⟩
/-- Za maturo, naloga 1: √5 = 5^(1/2), zato log₅ √5 = 1/2.
trditev: MAT-SS-2/logaritem#m1-koren
besedilo: »Ker je $\sqrt{5} = 5^{\frac{1}{2}}$, je $\log_5 \sqrt{5} = \dfrac{1}{2}$.« -/
theorem m1_koren : √5 = (5 : ℝ) ^ (1 / 2 : ℝ) ∧ logb 5 √5 = 1 / 2 := ⟨Real.sqrt_eq_rpow 5, matura1.2.2.2.1⟩
/-- Za maturo, naloga 1: vrednost izraza je 4 − 1/2 = 7/2.
trditev: MAT-SS-2/logaritem#m1-vrednost
besedilo: »Vrednost izraza je $4 - \dfrac{1}{2} = \dfrac{7}{2}$.« -/
theorem m1_vrednost : logb 2 24 + logb 2 (2 / 3) - logb 5 √5 = 4 - 1 / 2 ∧ (4 : ℝ) - 1 / 2 = 7 / 2 :=
  ⟨matura1.2.2.2.2.2.trans (by norm_num), by norm_num⟩
/-- Za maturo, naloga 2 a), b), d) in RAČUN: 10⁻⁶/10⁻¹² = 10⁶, L = 10 log 10⁶ = 60 dB; 3,2·10⁻⁵/10⁻¹² = 3,2·10⁷, L = 10(log 3,2 + 7) ≈ 10·7,50515 ≈ 75,05 ≈
75,1 dB; L(5I) = 10 log 5 + L(I), 10 log 5 ≈ 6,99 ≈ 7,0 dB (log 5 ≈ 0,69897).
trditev: MAT-SS-2/logaritem#matura2abd
besedilo: »a) $\dfrac{I}{I_0} = \dfrac{10^{-6}}{10^{-12}} = 10^6$, zato je $L = 10 \log 10^6 = 10 \cdot 6 = 60\,\mathrm{dB}$. 2. b) $\dfrac{I}{I_0} = \dfrac{3{,}2 \cdot 10^{-5}}{10^{-12}} = 3{,}2 \cdot 10^7$. 3. b) $L = 10 \log \left(3{,}2 \cdot 10^7\right) = 10 \left(\log 3{,}2 + 7\right) \approx 10 \cdot 7{,}50515 \approx 75{,}05$, zaokroženo $75{,}1\,\mathrm{dB}$.« -/
theorem matura2abd (I : ℝ) (hI : 0 < I) : (10 : ℝ) ^ (-6 : ℝ) / (10 : ℝ) ^ (-12 : ℝ) = (10 : ℝ) ^ (6 : ℝ) ∧
    10 * logb 10 ((10 : ℝ) ^ (6 : ℝ)) = 60 ∧ (3.2 * (10 : ℝ) ^ (-5 : ℝ)) / (10 : ℝ) ^ (-12 : ℝ) = 3.2 * (10 : ℝ) ^ (7 : ℝ) ∧
    logb 10 (3.2 * (10 : ℝ) ^ (7 : ℝ)) = logb 10 3.2 + 7 ∧ (7.505145 < logb 10 3.2 + 7 ∧ logb 10 3.2 + 7 < 7.505155) ∧
    (75.045 < 10 * (logb 10 3.2 + 7) ∧ 10 * (logb 10 3.2 + 7) < 75.055) ∧ (75.05 < 10 * (logb 10 3.2 + 7) ∧ 10 * (logb 10 3.2 + 7) < 75.15)
    ∧ 10 * logb 10 (5 * I / (10 : ℝ) ^ (-12 : ℝ)) = 10 * logb 10 5 + 10 * logb 10 (I / (10 : ℝ) ^ (-12 : ℝ)) ∧
    (0.698965 < logb 10 5 ∧ logb 10 5 < 0.698975) ∧ (6.985 < 10 * logb 10 5 ∧ 10 * logb 10 5 < 6.995) ∧
    (6.95 < 10 * logb 10 5 ∧ 10 * logb 10 5 < 7.05) := by
  have l32 : logb 10 3.2 = 5 * logb 10 2 - 1 := by
    rw [show (3.2 : ℝ) = 2 ^ 5 / 10 by norm_num, Real.logb_div (by norm_num) (by norm_num), Real.logb_pow, Real.logb_self_eq_one (by norm_num)]
    norm_num
  obtain ⟨g1, g2⟩ := lg2
  refine ⟨?_, by rw [log_pot 10 _ (by norm_num) (by norm_num)]; norm_num, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [← Real.rpow_sub (by norm_num)]; norm_num
  · rw [mul_div_assoc, ← Real.rpow_sub (by norm_num)]; norm_num
  · rw [Real.logb_mul (by norm_num) (by positivity), log_pot 10 _ (by norm_num) (by norm_num)]
  iterate 3 rw [l32]; constructor <;> linarith
  · rw [mul_div_assoc, Real.logb_mul (by norm_num) (by positivity)]; ring
  all_goals rw [lgx.1]; constructor <;> linarith
example :=
  have w : (0 : ℝ) < 10 ^ (-6 : ℝ) := Real.rpow_pos_of_pos (by norm_num) _
  matura2abd (hI := w)
/-- Za maturo, naloga 2 c): za I > 0 je 10 log(I/I₀) = 85 ⟺ log(I/I₀) = 8,5 ⟺ I/I₀ = 10^8,5 ⟺ I = 10⁻¹²·10^8,5 = 10^(−3,5) ≈ 3,162·10⁻⁴ ≈ 3,16·10⁻⁴ W/m².
trditev: MAT-SS-2/logaritem#matura2c
besedilo: »c) Iz $10 \log \dfrac{I}{I_0} = 85$ sledi $\log \dfrac{I}{I_0} = 8{,}5$ in po definiciji logaritma $\dfrac{I}{I_0} = 10^{8{,}5}$. 5. c) $I = 10^{-12} \cdot 10^{8{,}5} = 10^{-3{,}5} \approx 3{,}162 \cdot 10^{-4}$, zaokroženo $3{,}16 \cdot 10^{-4}\,\mathrm{W/m^2}$.« -/
theorem matura2c (I : ℝ) (hI : 0 < I) : (10 * logb 10 (I / (10 : ℝ) ^ (-12 : ℝ)) = 85 ↔ logb 10 (I / (10 : ℝ) ^ (-12 : ℝ)) = 8.5) ∧
    (logb 10 (I / (10 : ℝ) ^ (-12 : ℝ)) = 8.5 ↔ I / (10 : ℝ) ^ (-12 : ℝ) = (10 : ℝ) ^ (8.5 : ℝ)) ∧
    (I / (10 : ℝ) ^ (-12 : ℝ) = (10 : ℝ) ^ (8.5 : ℝ) ↔ I = (10 : ℝ) ^ (-12 : ℝ) * (10 : ℝ) ^ (8.5 : ℝ)) ∧ (10 : ℝ) ^ (-12 : ℝ) * (10 : ℝ)
    ^ (8.5 : ℝ) = (10 : ℝ) ^ (-3.5 : ℝ) ∧ (3.1615e-4 < (10 : ℝ) ^ (-3.5 : ℝ) ∧ (10 : ℝ) ^ (-3.5 : ℝ) < 3.1625e-4) ∧
    (3.155e-4 < (10 : ℝ) ^ (-3.5 : ℝ) ∧ (10 : ℝ) ^ (-3.5 : ℝ) < 3.165e-4) := by
  have hb : 3.1615e-4 < (10 : ℝ) ^ (-3.5 : ℝ) ∧ (10 : ℝ) ^ (-3.5 : ℝ) < 3.1625e-4 :=
    koren_med (p := -7) (q := 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨by constructor <;> intro h <;> linarith, (definicija 10 _ 8.5 (by norm_num) (by norm_num) (by positivity)).trans eq_comm,
    by rw [div_eq_iff (by positivity), mul_comm], by rw [← Real.rpow_add (by norm_num)]; norm_num, hb, by linarith [hb.1], by linarith [hb.2]⟩
example :=
  have w : (0 : ℝ) < 10 ^ (-3.5 : ℝ) := Real.rpow_pos_of_pos (by norm_num) _
  matura2c (hI := w)
/-- Za maturo, naloga 2 a): 10⁻⁶/10⁻¹² = 10⁶ in L = 10 log 10⁶ = 10·6 = 60.
trditev: MAT-SS-2/logaritem#m2-a
besedilo: »a) $\dfrac{I}{I_0} = \dfrac{10^{-6}}{10^{-12}} = 10^6$, zato je $L = 10 \log 10^6 = 10 \cdot 6 = 60\,\mathrm{dB}$.« -/
theorem m2_a : (10 : ℝ) ^ (-6 : ℝ) / 10 ^ (-12 : ℝ) = 10 ^ (6 : ℝ) ∧ 10 * logb 10 ((10 : ℝ) ^ (-6 : ℝ) / 10 ^ (-12 : ℝ)) = 10 * 6 ∧
    (10 : ℝ) * 6 = 60 := by
  have h := matura2abd 1 one_pos
  exact ⟨h.1, by rw [h.1, h.2.1]; norm_num, by norm_num⟩
/-- Za maturo, naloga 2 b): 3,2·10⁻⁵/10⁻¹² = 3,2·10⁷.
trditev: MAT-SS-2/logaritem#m2-b
besedilo: »b) $\dfrac{I}{I_0} = \dfrac{3{,}2 \cdot 10^{-5}}{10^{-12}} = 3{,}2 \cdot 10^7$.« -/
theorem m2_b : (3.2 * (10 : ℝ) ^ (-5 : ℝ)) / 10 ^ (-12 : ℝ) = 3.2 * 10 ^ (7 : ℝ) := (matura2abd 1 one_pos).2.2.1
/-- Za maturo, naloga 2 b): 10 log(3,2·10⁷) = 10(log 3,2 + 7); log 3,2 + 7 ≈ 7,50515, L ≈ 75,05, zaokroženo 75,1 (med 75,05 in 75,15).
trditev: MAT-SS-2/logaritem#m2-b-vrednost
besedilo: »b) $L = 10 \log \left(3{,}2 \cdot 10^7\right) = 10 \left(\log 3{,}2 + 7\right) \approx 10 \cdot 7{,}50515 \approx 75{,}05$, zaokroženo $75{,}1\,\mathrm{dB}$.« -/
theorem m2_b_vrednost : 10 * logb 10 (3.2 * (10 : ℝ) ^ (7 : ℝ)) = 10 * (logb 10 3.2 + 7) ∧ |logb 10 3.2 + 7 - 7.50515| < 0.000005 ∧
    |10 * (logb 10 3.2 + 7) - 75.05| < 0.005 ∧ 75.05 < 10 * (logb 10 3.2 + 7) ∧ 10 * (logb 10 3.2 + 7) < 75.15 := by
  obtain ⟨-, -, -, h1, h2, h3, h4, -⟩ := matura2abd 1 one_pos
  exact ⟨by rw [h1], by rw [abs_lt]; constructor <;> linarith [h2.1, h2.2], by rw [abs_lt]; constructor <;> linarith [h3.1, h3.2], h4⟩
/-- Za maturo, naloga 2 c): za I > 0 je 10 log(I/I₀) = 85 ⟺ log(I/I₀) = 8,5 ⟺ I/I₀ = 10^8,5.
trditev: MAT-SS-2/logaritem#m2-c
besedilo: »c) Iz $10 \log \dfrac{I}{I_0} = 85$ sledi $\log \dfrac{I}{I_0} = 8{,}5$ in po definiciji logaritma $\dfrac{I}{I_0} = 10^{8{,}5}$.« -/
theorem m2_c (I : ℝ) (hI : 0 < I) : (10 * logb 10 (I / (10 : ℝ) ^ (-12 : ℝ)) = 85 ↔ logb 10 (I / (10 : ℝ) ^ (-12 : ℝ)) = 8.5) ∧
    (logb 10 (I / (10 : ℝ) ^ (-12 : ℝ)) = 8.5 ↔ I / (10 : ℝ) ^ (-12 : ℝ) = 10 ^ (8.5 : ℝ)) := ⟨(matura2c I hI).1, (matura2c I hI).2.1⟩
example := m2_c 1 one_pos
/-- Za maturo, naloga 2 c): I/I₀ = 10^8,5 ⟺ I = 10⁻¹²·10^8,5 = 10^(−3,5); vrednost je med 3,1615·10⁻⁴ in 3,1625·10⁻⁴ (torej tudi med 3,155 in 3,165).
trditev: MAT-SS-2/logaritem#m2-c-vrednost
besedilo: »c) $I = 10^{-12} \cdot 10^{8{,}5} = 10^{-3{,}5} \approx 3{,}162 \cdot 10^{-4}$, zaokroženo $3{,}16 \cdot 10^{-4}\,\mathrm{W/m^2}$.« -/
theorem m2_c_vrednost (I : ℝ) : (I / (10 : ℝ) ^ (-12 : ℝ) = 10 ^ (8.5 : ℝ) ↔ I = 10 ^ (-12 : ℝ) * 10 ^ (8.5 : ℝ)) ∧ (10 : ℝ) ^ (-12 : ℝ)
    * 10 ^ (8.5 : ℝ) = 10 ^ (-3.5 : ℝ) ∧ (3.1615e-4 < (10 : ℝ) ^ (-3.5 : ℝ) ∧ (10 : ℝ) ^ (-3.5 : ℝ) < 3.1625e-4) ∧ 3.155e-4 < (10 : ℝ)
    ^ (-3.5 : ℝ) ∧ (10 : ℝ) ^ (-3.5 : ℝ) < 3.165e-4 :=
  ⟨by rw [div_eq_iff (by positivity), mul_comm], (matura2c 1 one_pos).2.2.2⟩
/-- Za maturo, naloga 2 d): pri jakosti 5I (I > 0) je 10 log(5I/I₀) = 10 log 5 + 10 log(I/I₀).
trditev: MAT-SS-2/logaritem#m2-d
besedilo: »d) Pri jakosti $5I$ je glasnost $10 \log \dfrac{5I}{I_0} = 10 \log 5 + 10 \log \dfrac{I}{I_0}$, kar je za $10 \log 5$ več kot prej.« -/
theorem m2_d (I : ℝ) (hI : 0 < I) : 10 * logb 10 (5 * I / (10 : ℝ) ^ (-12 : ℝ)) = 10 * logb 10 5 + 10 * logb 10 (I / (10 : ℝ) ^ (-12 : ℝ))
    :=
  (matura2abd I hI).2.2.2.2.2.2.2.1
example := m2_d 1 one_pos
/-- Za maturo, naloga 3 a)–c) in RAČUN (r = log₂ 3): log₂ 18 = 1 + 2r, log₂(9/16) = 2r − 4, log₃ 2 = 1/r, log₂ 12 = 2 + r, log₁₈ 12 = (2 + r)/(1 + 2r),
log₈ √27 = (3/2·r)/3 = r/2.
trditev: MAT-SS-2/logaritem#matura3abc
besedilo: »a) $\log_2 18 = \log_2 (2 \cdot 3^2) = \log_2 2 + 2\log_2 3 = 1 + 2r$. 2. a) $\log_2 \dfrac{9}{16} = \log_2 3^2 - \log_2 2^4 = 2r - 4$. 3. b) S prehodom na osnovo $2$: $\log_3 2 = \dfrac{\log_2 2}{\log_2 3} = \dfrac{1}{r}$. 4. b) $\log_{18} 12 = \dfrac{\log_2 12}{\log_2 18} = \dfrac{\log_2 (2^2 \cdot 3)}{1 + 2r} = \dfrac{2 + r}{1 + 2r}$, kjer smo imenovalec vzeli iz a). 5. c) $\sqrt{27} = 3^{\frac{3}{2}}$ in $8 = 2^3$, zato je $\log_8 \sqrt{27} = \dfrac{\log_2 3^{\frac{3}{2}}}{\log_2 8} = \dfrac{\frac{3}{2}r}{3} = \dfrac{r}{2}$.« -/
theorem matura3abc : logb 2 18 = 1 + 2 * logb 2 3 ∧ logb 2 (9 / 16) = 2 * logb 2 3 - 4 ∧ logb 3 2 = 1 / logb 2 3 ∧
    logb 2 12 = 2 + logb 2 3 ∧ logb 18 12 = logb 2 12 / logb 2 18 ∧ logb 18 12 = (2 + logb 2 3) / (1 + 2 * logb 2 3) ∧ logb 2 (√27)
    = 3 / 2 * logb 2 3 ∧ logb 8 (√27) = (3 / 2 * logb 2 3) / 3 ∧ logb 8 (√27) = logb 2 3 / 2 := by
  have l2 : logb 2 2 = 1 := Real.logb_self_eq_one (by norm_num)
  have l8 : logb 2 8 = 3 := vr (by norm_num) (by norm_num) (by norm_num)
  have l9 : logb 2 9 = 2 * logb 2 3 := by rw [show (9 : ℝ) = 3 ^ 2 by norm_num, Real.logb_pow]; norm_num
  have l18 : logb 2 18 = 1 + 2 * logb 2 3 := by
    rw [show (18 : ℝ) = 2 * 9 by norm_num, Real.logb_mul (by norm_num) (by norm_num), l2, l9]
  have l12 : logb 2 12 = 2 + logb 2 3 := by
    rw [show (12 : ℝ) = 2 ^ 2 * 3 by norm_num, Real.logb_mul (by norm_num) (by norm_num), Real.logb_pow, l2]; norm_num
  have ls : logb 2 √27 = 3 / 2 * logb 2 3 := by
    rw [Real.sqrt_eq_rpow, Real.logb_rpow_eq_mul_logb_of_pos (by norm_num), show (27 : ℝ) = 3 ^ 3 by norm_num, Real.logb_pow]; push_cast; ring
  have h18 := (prehod 18 12 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1
  have h8 := (prehod 8 √27 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by positivity)).1
  exact ⟨l18, by rw [Real.logb_div (by norm_num) (by norm_num), l9, show (16 : ℝ) = 2 ^ 4 by norm_num, Real.logb_pow, l2]; norm_num,
    by rw [← Real.inv_logb, inv_eq_one_div], l12, h18, by rw [h18, l12, l18], ls, by rw [h8, ls, l8], by rw [h8, ls, l8]; ring⟩
/-- Za maturo, naloga 3 a): log₂ 18 = log₂(2·3²) = log₂ 2 + 2 log₂ 3 = 1 + 2r za r = log₂ 3.
trditev: MAT-SS-2/logaritem#m3-a1
besedilo: »a) $\log_2 18 = \log_2 (2 \cdot 3^2) = \log_2 2 + 2\log_2 3 = 1 + 2r$.« -/
theorem m3_a1 (r : ℝ) (hr : r = logb 2 3) : logb 2 18 = logb 2 (2 * 3 ^ 2) ∧ logb 2 (2 * 3 ^ 2) = logb 2 2 + 2 * logb 2 3 ∧
    logb 2 2 + 2 * logb 2 3 = 1 + 2 * r :=
  ⟨by norm_num, by rw [Real.logb_mul (by norm_num) (by norm_num), Real.logb_pow]; norm_num, by rw [hr, Real.logb_self_eq_one (by norm_num)]⟩
example := m3_a1 _ rfl
/-- Za maturo, naloga 3 a): log₂(9/16) = log₂ 3² − log₂ 2⁴ = 2r − 4.
trditev: MAT-SS-2/logaritem#m3-a2
besedilo: »a) $\log_2 \dfrac{9}{16} = \log_2 3^2 - \log_2 2^4 = 2r - 4$.« -/
theorem m3_a2 (r : ℝ) (hr : r = logb 2 3) : logb 2 (9 / 16) = logb 2 (3 ^ 2) - logb 2 (2 ^ 4) ∧ logb 2 (3 ^ 2) - logb 2 (2 ^ 4)
    = 2 * r - 4 := by
  have e : logb 2 (9 / 16) = logb 2 (3 ^ 2) - logb 2 (2 ^ 4) := by rw [← Real.logb_div (by norm_num) (by norm_num)]; norm_num
  exact ⟨e, by rw [← e, hr]; exact matura3abc.2.1⟩
example := m3_a2 _ rfl
/-- Za maturo, naloga 3 b): log₃ 2 = log₂ 2/log₂ 3 = 1/r.
trditev: MAT-SS-2/logaritem#m3-b1
besedilo: »b) S prehodom na osnovo $2$: $\log_3 2 = \dfrac{\log_2 2}{\log_2 3} = \dfrac{1}{r}$.« -/
theorem m3_b1 (r : ℝ) (hr : r = logb 2 3) : logb 3 2 = logb 2 2 / logb 2 3 ∧ logb 2 2 / logb 2 3 = 1 / r :=
  ⟨prehod_formula 3 2 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num),
    by rw [hr, Real.logb_self_eq_one (by norm_num)]⟩
example := m3_b1 _ rfl
/-- Za maturo, naloga 3 b): log₁₈ 12 = log₂ 12/log₂ 18 = log₂(2²·3)/(1 + 2r) = (2 + r)/(1 + 2r).
trditev: MAT-SS-2/logaritem#m3-b2
besedilo: »b) $\log_{18} 12 = \dfrac{\log_2 12}{\log_2 18} = \dfrac{\log_2 (2^2 \cdot 3)}{1 + 2r} = \dfrac{2 + r}{1 + 2r}$, kjer smo imenovalec vzeli iz a).« -/
theorem m3_b2 (r : ℝ) (hr : r = logb 2 3) : logb 18 12 = logb 2 12 / logb 2 18 ∧ logb 2 12 / logb 2 18 = logb 2 (2 ^ 2 * 3) / (1 + 2 * r) ∧
    logb 2 (2 ^ 2 * 3) / (1 + 2 * r) = (2 + r) / (1 + 2 * r) := by
  obtain ⟨h1, -, -, h2, h3, -⟩ := matura3abc
  have e : logb 2 (2 ^ 2 * 3) = logb 2 12 := by norm_num
  exact ⟨h3, by rw [e, h1, hr], by rw [e, h2, hr]⟩
example := m3_b2 _ rfl
/-- Za maturo, naloga 3 c): √27 = 3^(3/2), 8 = 2³, log₈ √27 = log₂ 3^(3/2)/log₂ 8 = (3/2)r/3 = r/2.
trditev: MAT-SS-2/logaritem#m3-c
besedilo: »c) $\sqrt{27} = 3^{\frac{3}{2}}$ in $8 = 2^3$, zato je $\log_8 \sqrt{27} = \dfrac{\log_2 3^{\frac{3}{2}}}{\log_2 8} = \dfrac{\frac{3}{2}r}{3} = \dfrac{r}{2}$.« -/
theorem m3_c (r : ℝ) (hr : r = logb 2 3) : √27 = (3 : ℝ) ^ (3 / 2 : ℝ) ∧ (8 : ℝ) = 2 ^ 3 ∧ logb 8 √27 = logb 2 (3 ^ (3 / 2 : ℝ))
    / logb 2 8 ∧ logb 2 (3 ^ (3 / 2 : ℝ)) / logb 2 8 = 3 / 2 * r / 3 ∧ 3 / 2 * r / 3 = r / 2 := by
  have e : √27 = (3 : ℝ) ^ (3 / 2 : ℝ) := by
    rw [Real.sqrt_eq_rpow, show (27 : ℝ) = 3 ^ (3 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]; norm_num
  have k := prehod_formula 8 √27 2 (by norm_num) (by norm_num) (by positivity) (by norm_num) (by norm_num)
  exact ⟨e, by norm_num, by rw [k, e], by rw [← e, ← k, hr]; exact matura3abc.2.2.2.2.2.2.2.1, by ring⟩
example := m3_c _ rfl
/-- Za maturo, naloga 3 d): log_k(k + 1) = log(k + 1)/log k za k = 2, 3, …, 7.
trditev: MAT-SS-2/logaritem#m3-d-faktor
besedilo: »d) Vsak faktor zapišemo z desetiškimi logaritmi: $\log_k (k + 1) = \dfrac{\log (k + 1)}{\log k}$ za $k = 2, 3, \ldots, 7$.« -/
theorem m3_d_faktor (k : ℕ) (hk : k ∈ Finset.Icc 2 7) : logb k (k + 1) = logb 10 (k + 1) / logb 10 k := by
  have h : (2 : ℝ) ≤ k := by exact_mod_cast (Finset.mem_Icc.1 hk).1
  exact prehod_formula k (k + 1) 10 (by linarith) (by linarith) (by linarith) (by norm_num) (by norm_num)
example := m3_d_faktor 7 (by decide)
/-- Za maturo, naloga 3 d) in RAČUN: log₂ 3·log₃ 4·log₄ 5·log₅ 6·log₆ 7·log₇ 8 = log 8/log 2 = log₂ 8 = 3 (vsak števec se okrajša z naslednjim
imenovalcem, korak je `m3_d_krajsanje`).
trditev: MAT-SS-2/logaritem#matura3d
besedilo: »Ostane $\dfrac{\log 8}{\log 2} = \log_2 8 = 3$« -/
theorem matura3d : logb 2 3 * logb 3 4 * logb 4 5 * logb 5 6 * logb 6 7 * logb 7 8 = logb 10 8 / logb 10 2 ∧
    logb 10 8 / logb 10 2 = logb 2 8 ∧ logb 2 8 = 3 := by
  have p : ∀ x : ℝ, 1 < x → Real.log x ≠ 0 := fun x hx => (Real.log_pos hx).ne'
  have := p 10 (by norm_num)
  have := p 2 (by norm_num); have := p 3 (by norm_num); have := p 4 (by norm_num); have := p 5 (by norm_num)
  have := p 6 (by norm_num); have := p 7 (by norm_num)
  exact ⟨by simp only [logb]; field_simp, by simp only [logb]; field_simp, vr (a := 2) (by norm_num) (by norm_num) (by norm_num)⟩
/-- Za maturo, naloga 3 d): produkt šestih kvocientov desetiških logaritmov je zaradi krajšanja log 8/log 2.
trditev: MAT-SS-2/logaritem#m3-d-krajsanje
besedilo: »d) Produkt je $\dfrac{\log 3}{\log 2} \cdot \dfrac{\log 4}{\log 3} \cdot \dfrac{\log 5}{\log 4} \cdot \dfrac{\log 6}{\log 5} \cdot \dfrac{\log 7}{\log 6} \cdot \dfrac{\log 8}{\log 7}$. Vsak števec se okrajša z imenovalcem naslednjega faktorja.« -/
theorem m3_d_krajsanje : logb 10 3 / logb 10 2 * (logb 10 4 / logb 10 3) * (logb 10 5 / logb 10 4) * (logb 10 6 / logb 10 5)
    * (logb 10 7 / logb 10 6) * (logb 10 8 / logb 10 7) = logb 10 8 / logb 10 2 := by
  have p : ∀ x : ℝ, 1 < x → logb 10 x ≠ 0 := fun x hx => (Real.logb_pos (by norm_num) hx).ne'
  have := p 2 (by norm_num); have := p 3 (by norm_num); have := p 4 (by norm_num); have := p 5 (by norm_num)
  have := p 6 (by norm_num); have := p 7 (by norm_num)
  field_simp
/-- Za maturo, naloga 3 d): log 8/log 2 = log₂ 8 = 3, zato je produkt log₂ 3·log₃ 4·log₄ 5·log₅ 6·log₆ 7·log₇ 8 enak 3.
trditev: MAT-SS-2/logaritem#m3-d-konec
besedilo: »d) Ostane $\dfrac{\log 8}{\log 2} = \log_2 8 = 3$, kar smo želeli pokazati.« -/
theorem m3_d_konec : logb 10 8 / logb 10 2 = logb 2 8 ∧ logb 2 8 = 3 ∧
    logb 2 3 * logb 3 4 * logb 4 5 * logb 5 6 * logb 6 7 * logb 7 8 = 3 :=
  ⟨napaka_obrnjena.1.symm, napaka_obrnjena.2.1, matura3d.1.trans (matura3d.2.1.trans matura3d.2.2)⟩
/-- Za maturo, naloga 3 e) in RAČUN: oznaki 3 in 12 ležita pri r in 2 + r; sredina (r + (2 + r))/2 = 1 + r = log₂ 2 + log₂ 3 = log₂ 6 (oznaka števila 6, ne
(3 + 12)/2 = 7,5).
trditev: MAT-SS-2/logaritem#matura3e
besedilo: »e) Sredina med oznakama leži $\dfrac{r + (2 + r)}{2} = 1 + r$ centimetrov desno od oznake števila $1$. Ker je $1 + r = \log_2 2 + \log_2 3 = \log_2 6$, je tam oznaka števila $6$, ne aritmetične sredine $\dfrac{3 + 12}{2} = 7{,}5$.« -/
theorem matura3e : (logb 2 3 + logb 2 12) / 2 = 1 + logb 2 3 ∧ 1 + logb 2 3 = logb 2 6 ∧ ((3 : ℝ) + 12) / 2 = 7.5 ∧ (7.5 : ℝ) ≠ 6 := by
  have l12 := (matura3abc).2.2.2.1
  refine ⟨by rw [l12]; ring, ?_, by norm_num, by norm_num⟩
  rw [show (6 : ℝ) = 2 * 3 by norm_num, Real.logb_mul (by norm_num) (by norm_num), Real.logb_self_eq_one (by norm_num)]
/-- Za maturo, naloga 3 e): oznaka 3 leži pri log₂ 3 = r, oznaka 12 pri log₂ 12 = 2 + r.
trditev: MAT-SS-2/logaritem#m3-e-legi
besedilo: »e) Oznaka števila $3$ leži $\log_2 3 = r$ centimetrov desno od oznake števila $1$, oznaka števila $12$ pa $\log_2 12 = 2 + r$ centimetrov (kot v b)).« -/
theorem m3_e_legi (r : ℝ) (hr : r = logb 2 3) : logb 2 3 = r ∧ logb 2 12 = 2 + r := ⟨hr.symm, by rw [hr]; exact matura3abc.2.2.2.1⟩
example := m3_e_legi _ rfl
/-- Za maturo, naloga 3 e): sredina (r + (2 + r))/2 = 1 + r = log₂ 6; edino število x > 0 z oznako na sredini je 6, ne (3 + 12)/2 = 7,5.
trditev: MAT-SS-2/logaritem#m3-e-sredina
besedilo: »Sredina med oznakama leži $\dfrac{r + (2 + r)}{2} = 1 + r$ centimetrov desno od oznake števila $1$. Ker je $1 + r = \log_2 2 + \log_2 3 = \log_2 6$, je tam oznaka števila $6$, ne aritmetične sredine $\dfrac{3 + 12}{2} = 7{,}5$.« -/
theorem m3_e_sredina (r x : ℝ) (hr : r = logb 2 3) (hx : 0 < x) : (r + (2 + r)) / 2 = 1 + r ∧ 1 + r = logb 2 2 + logb 2 3 ∧
    logb 2 2 + logb 2 3 = logb 2 6 ∧ (logb 2 x = (r + (2 + r)) / 2 ↔ x = 6) ∧ ((3 : ℝ) + 12) / 2 = 7.5 := by
  have e : logb 2 2 + logb 2 3 = logb 2 6 := by rw [← Real.logb_mul (by norm_num) (by norm_num)]; norm_num
  have e1 : 1 + r = logb 2 2 + logb 2 3 := by rw [hr, Real.logb_self_eq_one (by norm_num)]
  refine ⟨by ring, e1, e, ?_, by norm_num⟩
  rw [show (r + (2 + r)) / 2 = 1 + r by ring, e1, e, (Real.logb_injOn_pos (by norm_num)).eq_iff (Set.mem_Ioi.2 hx) (Set.mem_Ioi.2 (by norm_num))]
example := m3_e_sredina _ 6 rfl (by norm_num)
/-- Za maturo, naloga 3, odgovor: vse iskane vrednosti, izražene z r = log₂ 3.
trditev: MAT-SS-2/logaritem#m3-odgovor
besedilo: »Odgovor: a) $1 + 2r$ in $2r - 4$; b) $\dfrac{1}{r}$ in $\dfrac{2 + r}{1 + 2r}$; c) $\dfrac{r}{2}$; d) produkt je enak $3$; e) oznaki ležita $r$ in $2 + r$ centimetrov desno od oznake števila $1$, na sredini med njima je oznaka števila $6$.« -/
theorem m3_odgovor (r : ℝ) (hr : r = logb 2 3) : (logb 2 18 = 1 + 2 * r ∧ logb 2 (9 / 16) = 2 * r - 4) ∧
    (logb 3 2 = 1 / r ∧ logb 18 12 = (2 + r) / (1 + 2 * r)) ∧ logb 8 √27 = r / 2 ∧
    logb 2 3 * logb 3 4 * logb 4 5 * logb 5 6 * logb 6 7 * logb 7 8 = 3 ∧ (logb 2 3 = r ∧ logb 2 12 = 2 + r) ∧ logb 2 6 = (r + (2 + r))
    / 2 := by
  have h := matura3abc
  have s := m3_e_sredina r 6 hr (by norm_num)
  subst hr; exact ⟨⟨h.1, h.2.1⟩, ⟨h.2.2.1, h.2.2.2.2.2.1⟩, h.2.2.2.2.2.2.2.2, m3_d_konec.2.2, ⟨rfl, h.2.2.2.1⟩, s.2.2.2.1.2 rfl⟩
example := m3_odgovor _ rfl
/-- Ustno vprašanje 2, dokaz: iz x = aᵘ, y = aᵛ sledi xy = aᵘ·aᵛ = a^(u+v), zato je logₐ(xy) = u + v = logₐ x + logₐ y.
trditev: MAT-SS-2/logaritem#ustno2
besedilo: »Po definiciji logaritma je $x = a^u$ in $y = a^v$. Po pravilu za množenje potenc z isto osnovo je $xy = a^u \cdot a^v = a^{u+v}$. Po definiciji logaritma je zato $\log_a (xy) = u + v = \log_a x + \log_a y$.« -/
theorem ustno2 (a x y u v : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hx : 0 < x) (hy : 0 < y) (hu : u = logb a x) (hv : v = logb a y) :
    (x = a ^ u ∧ y = a ^ v) ∧ (x * y = a ^ u * a ^ v ∧ a ^ u * a ^ v = a ^ (u + v)) ∧ logb a (x * y) = u + v ∧
    u + v = logb a x + logb a y := by
  have h := dokaz_produkta a x y ha ha1 hx hy
  subst hu hv; exact ⟨⟨h.1, h.2.1⟩, ⟨by rw [← h.1, ← h.2.1], (Real.rpow_add ha _ _).symm⟩, h.2.2.2, rfl⟩
example := ustno2 2 4 8 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl rfl
/-- Ustno vprašanje 3, izpeljava: x = logₐ b da aˣ = b in x·log_c a = log_c b; log_c a ≠ 0, zato je logₐ b = log_c b/log_c a.
trditev: MAT-SS-2/logaritem#ustno3
besedilo: »Naj bo $x = \log_a b$, torej $a^x = b$. Obe strani logaritmiramo z novo osnovo $c$, kjer je $c > 0$ in $c \ne 1$, in po pravilu za logaritem potence dobimo $x \cdot \log_c a = \log_c b$. Ker je $a \ne 1$, je $\log_c a \ne 0$, zato smemo deliti in dobimo $\log_a b = \dfrac{\log_c b}{\log_c a}$« -/
theorem ustno3 (a b c x : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hb : 0 < b) (hc : 0 < c) (hc1 : c ≠ 1) (hx : x = logb a b) : a ^ x = b ∧
    x * logb c a = logb c b ∧ logb c a ≠ 0 ∧ logb a b = logb c b / logb c a := by
  subst hx
  exact ⟨Real.rpow_logb ha ha1 hb, (prehod_izpeljava a b c ha ha1 hb).2, div_ne_zero (Real.log_ne_zero_of_pos_of_ne_one ha ha1)
    (Real.log_ne_zero_of_pos_of_ne_one hc hc1), prehod_formula a b c ha ha1 hb hc hc1⟩
example := ustno3 6 24 10 _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl

/-! ## Drugače -/
/-- Drugače, na sliki: tabela potenc 2ˣ za x = −2, …, 5 brana nazaj (log₂ 16 = 4), 4 < 5 < 8, zato 2 < log₂ 5 < 3; prebrana abscisa ≈ 2,32.
trditev: MAT-SS-2/logaritem#na-sliki
besedilo: »Če bereš od leve proti desni, potenciraš. Če bereš od desne proti levi, logaritmiraš: levo od $16$ piše eksponent $4$, zato je $\log_2 16 = 4$. Število $5$ v desnem stolpcu manjka, leži med $4$ in $8$, zato je $\log_2 5$ med $2$ in $3$.« -/
theorem na_sliki : (2 : ℝ) ^ (-2 : ℝ) = 1 / 4 ∧ (2 : ℝ) ^ (-1 : ℝ) = 1 / 2 ∧ (2 : ℝ) ^ (0 : ℝ) = 1 ∧ (2 : ℝ) ^ (1 : ℝ) = 2 ∧ (2 : ℝ)
    ^ (2 : ℝ) = 4 ∧ (2 : ℝ) ^ (3 : ℝ) = 8 ∧ (2 : ℝ) ^ (4 : ℝ) = 16 ∧ (2 : ℝ) ^ (5 : ℝ) = 32 ∧ logb 2 16 = 4 ∧ (2 < logb 2 5 ∧ logb 2 5 < 3)
    ∧ (2.315 < logb 2 5 ∧ logb 2 5 < 2.325) := by
  have h := log2_5.2.2.1
  exact ⟨by norm_num [Real.rpow_neg], by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    matura1.2.2.1, ⟨by linarith [h.1], by linarith [h.2]⟩, by linarith [h.1], by linarith [h.2]⟩
/-- Na sliki: vodoravna premica y = 5 seka graf 2ˣ natanko pri x = log₂ 5 (med 2,315 in 2,325); graf log₂ je zrcalna slika grafa 2ˣ čez y = x.
trditev: MAT-SS-2/logaritem#graf-branje
besedilo: »greš z osi $y$ (pri višini $5$) vodoravno do krivulje in nato navpično navzdol na os $x$. Prebrana abscisa, približno $2{,}32$, je $\log_2 5$. Če graf prezrcališ čez simetralo lihih kvadrantov $y = x$, dobiš krivuljo, s katere logaritme bereš kar navpično« -/
theorem graf_branje : {T : ℝ × ℝ | T.2 = 2 ^ T.1 ∧ T.2 = 5} = {(logb 2 5, 5)} ∧ (2.315 < logb 2 5 ∧ logb 2 5 < 2.325) ∧
    {T : ℝ × ℝ | 0 < T.1 ∧ T.2 = logb 2 T.1} = Prod.swap '' {T : ℝ × ℝ | T.2 = 2 ^ T.1} := by
  have d := fun b x hb => definicija 2 b x (by norm_num) (by norm_num) hb
  refine ⟨Set.ext fun ⟨x, y⟩ => ⟨?_, ?_⟩, na_sliki.2.2.2.2.2.2.2.2.2.2, Set.ext fun ⟨x, y⟩ => ⟨?_, ?_⟩⟩
  · rintro ⟨h1, h2⟩
    have h1' : y = 2 ^ x := h1
    have h2' : y = 5 := h2
    exact Prod.ext ((d 5 x (by norm_num)).2 (h1'.symm.trans h2')).symm h2'
  · intro e; obtain ⟨rfl, rfl⟩ := Prod.mk.inj (Set.mem_singleton_iff.1 e)
    exact ⟨((d 5 _ (by norm_num)).1 rfl).symm, rfl⟩
  · rintro ⟨h1, h2⟩; exact ⟨(y, x), ((d x y h1).1 (Eq.symm h2)).symm, rfl⟩
  · rintro ⟨⟨u, v⟩, h, e⟩; obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
    have h' : v = 2 ^ u := h
    have p : 0 < v := h' ▸ Real.rpow_pos_of_pos (by norm_num) u
    exact ⟨p, ((d v u p).2 h'.symm).symm⟩
/-- Drugače, iz vsakdanjega življenja: pH = −log c: pri c = 10⁻³ je pH = 3, pri c = 10⁻⁷ je pH = 7; pH 3 ima 10-krat večjo c kot pH 4; podvojitev jakosti
doda 10 log 2 ≈ 3 dB, log(2I/I₀) = log 2 + log(I/I₀).
trditev: MAT-SS-2/logaritem#vsakdanje
besedilo: »Pri $c = 0{,}001\,\text{mol/L} = 10^{-3}\,\text{mol/L}$ je $\mathrm{pH} = -(-3) = 3$, podobno kot pri kisu. Čista voda ima $c = 10^{-7}\,\text{mol/L}$ in $\mathrm{pH} = 7$.« -/
theorem vsakdanje (I : ℝ) (hI : 0 < I) : -logb 10 ((10 : ℝ) ^ (-3 : ℝ)) = 3 ∧ -logb 10 ((10 : ℝ) ^ (-7 : ℝ)) = 7 ∧ (10 : ℝ) ^ (-3 : ℝ)
    / (10 : ℝ) ^ (-4 : ℝ) = 10 ∧ (2.5 < 10 * logb 10 2 ∧ 10 * logb 10 2 < 3.5) ∧ logb 10 (2 * I / (10 : ℝ) ^ (-12 : ℝ))
    = logb 10 2 + logb 10 (I / (10 : ℝ) ^ (-12 : ℝ)) := by
  have lp := fun x => log_pot 10 x (by norm_num) (by norm_num)
  exact ⟨by rw [lp]; norm_num, by rw [lp]; norm_num, by rw [← Real.rpow_sub (by norm_num)]; norm_num, ⟨by linarith [lg2.1], by linarith [lg2.2]⟩,
    by rw [mul_div_assoc, Real.logb_mul (by norm_num) (by positivity)]⟩
example := vsakdanje (hI := (by norm_num : (0 : ℝ) < 1))
/-- Kislost: pH = −log c je 3 pri c = 0,001 = 10⁻³ in 7 pri c = 10⁻⁷; če ima ena raztopina pH 3, druga pa pH 4, je koncentracija prve desetkrat večja.
trditev: MAT-SS-2/logaritem#ph
besedilo: »Pri $c = 0{,}001\,\text{mol/L} = 10^{-3}\,\text{mol/L}$ je $\mathrm{pH} = -(-3) = 3$, podobno kot pri kisu. Čista voda ima $c = 10^{-7}\,\text{mol/L}$ in $\mathrm{pH} = 7$« -/
theorem ph (c₁ c₂ : ℝ) (h1 : 0 < c₁) (h2 : 0 < c₂) (p1 : -logb 10 c₁ = 3) (p2 : -logb 10 c₂ = 4) : (0.001 : ℝ) = 10 ^ (-3 : ℝ) ∧
    -logb 10 0.001 = -(-3) ∧ -logb 10 ((10 : ℝ) ^ (-7 : ℝ)) = 7 ∧ c₁ = 10 * c₂ := by
  refine ⟨by norm_num [Real.rpow_neg], by rw [p1d 0 |>.2.2.2], (vsakdanje 1 one_pos).2.1, ?_⟩
  rw [← (definicija 10 c₁ (-3) (by norm_num) (by norm_num) h1).1 (by linarith), ← (definicija 10 c₂ (-4) (by norm_num) (by norm_num) h2).1
    (by linarith)]
  norm_num [Real.rpow_neg]
example := ph (10 ^ (-3 : ℝ)) (10 ^ (-4 : ℝ)) (by positivity) (by positivity) (by rw [log_pot 10 _ (by norm_num) (by norm_num)]; norm_num)
  (by rw [log_pot 10 _ (by norm_num) (by norm_num)]; norm_num)
/-- Decibeli: pri podvojeni jakosti (I > 0) se L = 10 log(I/I₀) poveča za 10 log 2 (med 3,0 in 3,1), ker je log(2I/I₀) = log 2 + log(I/I₀).
trditev: MAT-SS-2/logaritem#decibeli
besedilo: »Če jakost podvojiš (na primer dva enaka zvočnika namesto enega), se glasnost poveča za $10 \log 2 \approx 3\,\text{dB}$, ne za dvakrat. Tu deluje pravilo za logaritem produkta: $\log \dfrac{2I}{I_0} = \log 2 + \log \dfrac{I}{I_0}$.« -/
theorem decibeli (I : ℝ) (hI : 0 < I) : logb 10 (2 * I / (10 : ℝ) ^ (-12 : ℝ)) = logb 10 2 + logb 10 (I / (10 : ℝ) ^ (-12 : ℝ)) ∧
    10 * logb 10 (2 * I / (10 : ℝ) ^ (-12 : ℝ)) - 10 * logb 10 (I / (10 : ℝ) ^ (-12 : ℝ)) = 10 * logb 10 2 ∧ 3.0 < 10 * logb 10 2 ∧
    10 * logb 10 2 < 3.1 :=
  have h := (vsakdanje I hI).2.2.2.2
  ⟨h, by rw [h]; ring, by linarith [lg2.1], by linarith [lg2.2]⟩
example := decibeli 1 one_pos
/-- Drugače, korak za korakom: za x, y, z > 0 je logₐ(x³√y/z²) = logₐ(x³√y) − logₐ z² = logₐ x³ + logₐ √y − logₐ z² = 3 logₐ x + (1/2) logₐ y − 2 logₐ z.
trditev: MAT-SS-2/logaritem#razcleni
besedilo: »Kvocient: $\log_a \left(x^3 \sqrt{y}\right) - \log_a z^2$. 2. Produkt v števcu: $\log_a x^3 + \log_a \sqrt{y} - \log_a z^2$. 3. Potence: $\sqrt{y} = y^{\frac{1}{2}}$, zato dobimo $3\log_a x + \dfrac{1}{2}\log_a y - 2\log_a z$.« -/
theorem razcleni (a x y z : ℝ) (hx : 0 < x) (hy : 0 < y) (hz : 0 < z) : logb a (x ^ 3 * Real.sqrt y / z ^ 2) = logb a (x ^ 3 * Real.sqrt y)
    - logb a (z ^ 2) ∧ logb a (x ^ 3 * Real.sqrt y) - logb a (z ^ 2) = logb a (x ^ 3) + logb a (Real.sqrt y) - logb a (z ^ 2) ∧
    logb a (x ^ 3) + logb a (Real.sqrt y) - logb a (z ^ 2) = 3 * logb a x + 1 / 2 * logb a y - 2 * logb a z := by
  have hs : 0 < √y := Real.sqrt_pos.mpr hy
  refine ⟨Real.logb_div (by positivity) (by positivity), by rw [Real.logb_mul (by positivity) hs.ne'], ?_⟩
  rw [Real.logb_pow, Real.logb_pow, Real.sqrt_eq_rpow, Real.logb_rpow_eq_mul_logb_of_pos hy]; norm_num
example := razcleni (hx := (by norm_num : (0 : ℝ) < 2)) (hy := (by norm_num : (0 : ℝ) < 2)) (hz := (by norm_num : (0 : ℝ) < 2))
/-- Korak za korakom: √y = y^(1/2), zato je logₐ(x³√y/z²) = 3 logₐ x + (1/2) logₐ y − 2 logₐ z (x, y, z > 0).
trditev: MAT-SS-2/logaritem#razcleni-potence
besedilo: »Potence: $\sqrt{y} = y^{\frac{1}{2}}$, zato dobimo $3\log_a x + \dfrac{1}{2}\log_a y - 2\log_a z$.« -/
theorem razcleni_potence (a x y z : ℝ) (hx : 0 < x) (hy : 0 < y) (hz : 0 < z) : √y = y ^ (1 / 2 : ℝ) ∧ logb a (x ^ 3 * √y / z ^ 2)
    = 3 * logb a x + 1 / 2 * logb a y - 2 * logb a z :=
  have h := razcleni a x y z hx hy hz
  ⟨Real.sqrt_eq_rpow y, h.1.trans (h.2.1.trans h.2.2)⟩
example := razcleni_potence 2 4 16 8 (by norm_num) (by norm_num) (by norm_num)
/-- Drugače, korak za korakom: log₃ 20 = log 20/log 3, log 20 ≈ 1,30103, log 3 ≈ 0,47712, 1,30103/0,47712 ≈ 2,7268; 3² = 9 < 20 < 27 = 3³, zato 2 < log₃ 20
< 3; ln 20 ≈ 2,99573, ln 3 ≈ 1,09861, 2,99573/1,09861 ≈ 2,7268 (tudi log₃ 20 ≈ 2,7268).
trditev: MAT-SS-2/logaritem#log3-20
besedilo: »Če ima računalo le »log« in »ln«, uporabimo prehod na novo osnovo: $\log_3 20 = \dfrac{\log 20}{\log 3}$. 2. $\log 20 \approx 1{,}30103$ in $\log 3 \approx 0{,}47712$. 3. Delimo: $\dfrac{1{,}30103}{0{,}47712} \approx 2{,}7268$. 4. Preverimo smiselnost: $3^2 = 9 < 20 < 27 = 3^3$, zato mora biti rezultat med $2$ in $3$. 5. Z naravnim logaritmom dobimo isto: $\dfrac{\ln 20}{\ln 3} \approx \dfrac{2{,}99573}{1{,}09861} \approx 2{,}7268$.« -/
theorem log3_20 : logb 3 20 = logb 10 20 / logb 10 3 ∧ (1.301025 < logb 10 20 ∧ logb 10 20 < 1.301035) ∧
    (0.477115 < logb 10 3 ∧ logb 10 3 < 0.477125) ∧ (2.72675 < (1.30103 : ℝ) / 0.47712 ∧ (1.30103 : ℝ) / 0.47712 < 2.72685) ∧
    (2 < logb 3 20 ∧ logb 3 20 < 3) ∧ (2.995725 < Real.log 20 ∧ Real.log 20 < 2.995735) ∧ (1.098605 < Real.log 3 ∧ Real.log 3 < 1.098615) ∧
    (2.72675 < (2.99573 : ℝ) / 1.09861 ∧ (2.99573 : ℝ) / 1.09861 < 2.72685) ∧ (2.72675 < logb 3 20 ∧ logb 3 20 < 2.72685) := by
  obtain ⟨⟨g1, g2⟩, ⟨h1, h2⟩, ⟨d1, d2⟩, e, b1, b2⟩ := And.intro lg2 (And.intro lg3 (And.intro ln3 ln20))
  have q : _ < logb 3 20 ∧ logb 3 20 < _ := kvocient (by norm_num) (by norm_num) b1 b2 d1 d2
  refine ⟨(prehod 3 20 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.1, ?_, ?_, by norm_num, ?_, ?_, ?_,
    by norm_num, ?_⟩ <;> constructor <;> linarith [q.1, q.2, lgx.2.1]
/-- Korak za korakom: log₃ 20 = log 20/log 3.
trditev: MAT-SS-2/logaritem#log3-prehod
besedilo: »Če ima računalo le »log« in »ln«, uporabimo prehod na novo osnovo: $\log_3 20 = \dfrac{\log 20}{\log 3}$.« -/
theorem log3_prehod : logb 3 20 = logb 10 20 / logb 10 3 := log3_20.1
/-- Korak za korakom: 3² = 9 < 20 < 27 = 3³, zato je log₃ 20 med 2 in 3.
trditev: MAT-SS-2/logaritem#log3-smiselnost
besedilo: »Preverimo smiselnost: $3^2 = 9 < 20 < 27 = 3^3$, zato mora biti rezultat med $2$ in $3$.« -/
theorem log3_smiselnost : (3 : ℝ) ^ 2 = 9 ∧ ((9 : ℝ) < 20 ∧ (20 : ℝ) < 27) ∧ (27 : ℝ) = 3 ^ 3 ∧ 2 < logb 3 20 ∧ logb 3 20 < 3 :=
  ⟨by norm_num, by norm_num, by norm_num, log3_20.2.2.2.2.1⟩
/-- Drugače, bolj natančno: za a > 0, a ≠ 1 in b > 0 obstaja natanko en x z aˣ = b (to je logₐ b); pri osnovi 1 je 1ˣ = b rešljiva le pri b = 1, in to s
poljubnim x.
trditev: MAT-SS-2/logaritem#dobro-definiran
besedilo: »Zato za vsak $b > 0$ obstaja **natanko en** $x$, da je $a^x = b$. Prav to število označimo z $\log_a b$. Obstoj zagotavlja zaloga vrednosti, enoličnost pa monotonost. Za $a = 1$ bi bila enačba $1^x = b$ rešljiva le pri $b = 1$, in to s poljubnim $x$, zato osnova $1$ ni dovoljena.« -/
theorem dobro_definiran (a b : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hb : 0 < b) : (∃! x : ℝ, a ^ x = b) ∧
    (∀ c : ℝ, (∃ x : ℝ, (1 : ℝ) ^ x = c) ↔ c = 1) ∧ ∀ x : ℝ, (1 : ℝ) ^ x = 1 := by
  refine ⟨⟨logb a b, Real.rpow_logb ha ha1 hb, fun y hy => (vr ha ha1 hy).symm⟩, fun c => ?_, Real.one_rpow⟩
  simp only [Real.one_rpow, exists_const, eq_comm]
example := dobro_definiran (ha := (by norm_num : (0 : ℝ) < 2)) (ha1 := (by norm_num : (2 : ℝ) ≠ 1)) (hb := (by norm_num : (0 : ℝ) < 5))
/-- Drugače, bolj natančno: dokaz pravila za potenco (u = logₐ x, x = aᵘ, xⁿ = a^(nu), logₐ xⁿ = nu) in kvocient kot x·y⁻¹: logₐ(x/y) = logₐ(x·y⁻¹) = logₐ
x − logₐ y.
trditev: MAT-SS-2/logaritem#dokaz-potence
besedilo: »Naj bo $u = \log_a x$, torej $x = a^u$. Potem je $x^n = \left(a^u\right)^n = a^{nu}$, zato je $\log_a x^n = nu = n\log_a x$. Pravilo za kvocient dobimo iz pravil za produkt in potenco: $\log_a \dfrac{x}{y} = \log_a \left(x \cdot y^{-1}\right) = \log_a x - \log_a y$.« -/
theorem dokaz_potence (a x y n : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hx : 0 < x) (hy : 0 < y) : x ^ n = a ^ (n * logb a x) ∧ logb a (x ^ n)
    = n * logb a x ∧ logb a (x / y) = logb a (x * y⁻¹) ∧ logb a (x * y⁻¹) = logb a x - logb a y := by
  have h1 : x ^ n = a ^ (n * logb a x) := by
    rw [mul_comm, Real.rpow_mul ha.le, Real.rpow_logb ha ha1 hx]
  refine ⟨h1, by rw [h1, log_pot a _ ha ha1], by rw [div_eq_mul_inv], ?_⟩
  rw [Real.logb_mul hx.ne' (inv_ne_zero hy.ne'), Real.logb_inv]; ring
example := dokaz_potence (ha := (by norm_num : (0 : ℝ) < 2)) (ha1 := (by norm_num : (2 : ℝ) ≠ 1)) (hx := (by norm_num : (0 : ℝ) < 4)) (hy := (by norm_num : (0 : ℝ) < 8))
/-- Drugače, bolj natančno: logₐ b = 1/log_b a; log_(aᵏ) b = (1/k)·logₐ b (a > 0, a ≠ 1, k ≠ 0); log₄ 8 = (1/2)·log₂ 8 = 3/2; logₐ b = (1/log_c a)·log_c b.
trditev: MAT-SS-2/logaritem#posledice
besedilo: »Če v formuli vzamemo $c = b$ (za $b \ne 1$), dobimo $\log_a b = \dfrac{1}{\log_b a}$. Prav tako velja $\log_{a^k} b = \dfrac{1}{k}\log_a b$, na primer $\log_4 8 = \dfrac{1}{2}\log_2 8 = \dfrac{3}{2}$, kar se ujema s Primerom 1. Ker so logaritmi z osnovo $a$ sorazmerni logaritmom z osnovo $c$ ($\log_a b = \dfrac{1}{\log_c a} \cdot \log_c b$ za vsak $b > 0$)« -/
theorem posledice (a b c k : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hb : 0 < b) (hb1 : b ≠ 1) (hk : k ≠ 0) (hc : 0 < c) (hc1 : c ≠ 1) :
    logb a b = 1 / logb b a ∧ logb (a ^ k) b = 1 / k * logb a b ∧ logb 4 8 = 1 / 2 * logb 2 8 ∧ (1 / 2 : ℝ) * logb 2 8 = 3 / 2 ∧
    logb a b = 1 / logb c a * logb c b := by
  have _h := hb1
  have h4 : logb 4 8 = 1 / 2 * logb 2 8 := by
    rw [show (4 : ℝ) = 2 ^ (2 : ℝ) by norm_num]; simp only [logb]; rw [Real.log_rpow (by norm_num)]; ring
  exact ⟨by rw [one_div, Real.inv_logb], by simp only [logb]; rw [Real.log_rpow ha]; field_simp, h4,
    by rw [(obratna 2 8 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.1]; norm_num,
    by rw [(prehod a b c hc hc1 ha ha1 hb).1]; ring⟩
example := posledice (ha := (by norm_num : (0 : ℝ) < 2)) (ha1 := (by norm_num : (2 : ℝ) ≠ 1)) (hb := (by norm_num : (0 : ℝ) < 8)) (hb1 := (by norm_num : (8 : ℝ) ≠ 1)) (hk := (by norm_num : (2 : ℝ) ≠ 0)) (hc := (by norm_num : (0 : ℝ) < 10)) (hc1 := (by norm_num : (10 : ℝ) ≠ 1))

/-! ## Preveri se -/
/-- Preveri se 1: log(xy) = log x + log y (x, y > 0); protiprimeri: log 20 ≠ log 10 + log 10, log 100/log 10 = 2 ≠ log 10 = 1, (log 1000)² = 9 ≠ 2 log 1000
= 6.
trditev: MAT-SS-2/logaritem#kviz1
besedilo: »Logaritem produkta je vsota logaritmov, ker se pri množenju potenc z isto osnovo eksponenta seštejeta.« -/
theorem kviz1 (x y : ℝ) (hx : 0 < x) (hy : 0 < y) : logb 10 (x * y) = logb 10 x + logb 10 y ∧ logb 10 20 ≠ logb 10 10 + logb 10 10 ∧
    logb 10 100 / logb 10 10 ≠ logb 10 (100 / 10) ∧ (logb 10 1000) ^ 2 ≠ 2 * logb 10 1000 := by
  have hn := napake 10 (by norm_num) (by norm_num)
  have l : logb 10 1000 = 3 := vr (by norm_num) (by norm_num) (by norm_num)
  exact ⟨Real.logb_mul hx.ne' hy.ne', hn.2.1, by rw [hn.2.2.1, hn.2.2.2.1]; norm_num, by rw [l]; norm_num⟩
example := kviz1 (hx := (by norm_num : (0 : ℝ) < 10)) (hy := (by norm_num : (0 : ℝ) < 10))
/-- Preveri se 1: pri x = y = 10 je log(x + y) = log 20 med 1,295 in 1,305, log x + log y pa 2, torej enakost ne velja.
trditev: MAT-SS-2/logaritem#kviz1-vsota
besedilo: »Pravilo za vsoto logaritmov govori o produktu. Za logaritem vsote pravila ni: $\log 20 \approx 1{,}30$, $\log 10 + \log 10 = 2$.« -/
theorem kviz1_vsota : (1.295 < logb 10 20 ∧ logb 10 20 < 1.305) ∧ logb 10 10 + logb 10 10 = 2 ∧ logb 10 (10 + 10)
    ≠ logb 10 10 + logb 10 10 := by
  have h := premisli_vsota.2.2
  exact ⟨h.1, h.2, by rw [h.2, show (10 : ℝ) + 10 = 20 by norm_num]; linarith [h.1.2]⟩
/-- Preveri se 1: za x, y > 0, y ≠ 1 je log x/log y = log_y x; pri x = 100, y = 10 je kvocient 2, log(100/10) = log 10 pa 1.
trditev: MAT-SS-2/logaritem#kviz1-kvocient
besedilo: »Kvocient logaritmov je po prehodu na novo osnovo $\log_y x$, ne logaritem kvocienta: $\dfrac{\log 100}{\log 10} = 2$, $\log 10 = 1$.« -/
theorem kviz1_kvocient (x y : ℝ) (hx : 0 < x) (hy : 0 < y) (hy1 : y ≠ 1) : logb 10 x / logb 10 y = logb y x ∧
    logb 10 100 / logb 10 10 = 2 ∧ logb 10 (100 / 10) = logb 10 10 ∧ logb 10 10 = 1 :=
  have h := napaka_kvocient x y hx hy hy1
  ⟨h.1, h.2.2.1, by norm_num, Real.logb_self_eq_one (by norm_num)⟩
example := kviz1_kvocient 100 10 (by norm_num) (by norm_num) (by norm_num)
/-- Preveri se 1: log x² = 2 log x za x > 0; pri x = 1000 je (log x)² = 9, 2 log x pa 6.
trditev: MAT-SS-2/logaritem#kviz1-kvadrat
besedilo: »Eksponent smeš prestaviti pred logaritem le, če je na logaritmandu: $\log x^2 = 2\log x$. Za $x = 1000$ je $(\log x)^2 = 9$, $2\log x = 6$.« -/
theorem kviz1_kvadrat (x : ℝ) (hx : 0 < x) : logb 10 (x ^ 2) = 2 * logb 10 x ∧ logb 10 1000 ^ 2 = 9 ∧ 2 * logb 10 1000 = 6 := by
  have h := napaka_kvadrat x hx
  refine ⟨h.1, h.2.2.1, ?_⟩
  rw [← (napaka_kvadrat 1000 (by norm_num)).1]; exact h.2.2.2
example := kviz1_kvadrat 1000 (by norm_num)
/-- Preveri se 2: log₂ 12 − log₂ 3 = log₂(12/3) = log₂ 4 = 2 (ne log₂ 9 in ne log₂ 36).
trditev: MAT-SS-2/logaritem#kviz2
besedilo: »$\log_2 \dfrac{12}{3} = \log_2 4 = 2$« -/
theorem kviz2 : logb 2 12 - logb 2 3 = logb 2 (12 / 3) ∧ logb 2 (12 / 3) = 2 ∧ logb 2 9 ≠ 2 ∧ logb 2 36 ≠ 2 := by
  have ne : ∀ y : ℝ, 0 < y → y ≠ 4 → logb 2 y ≠ 2 := fun y hy h4 h => h4 (by
    rw [definicija 2 y 2 (by norm_num) (by norm_num) hy] at h; rw [← h]; norm_num)
  exact ⟨(Real.logb_div (by norm_num) (by norm_num)).symm, vr (by norm_num) (by norm_num) (by norm_num),
    ne 9 (by norm_num) (by norm_num), ne 36 (by norm_num) (by norm_num)⟩
/-- Preveri se 2: 12/3 = 4 je logaritmand, vrednost je log₂ 4 = 2 (in ne 4).
trditev: MAT-SS-2/logaritem#kviz2-logaritmand
besedilo: »$\dfrac{12}{3} = 4$ je logaritmand. Treba je še logaritmirati: $\log_2 4 = 2$.« -/
theorem kviz2_logaritmand : (12 : ℝ) / 3 = 4 ∧ logb 2 4 = 2 ∧ logb 2 12 - logb 2 3 = 2 ∧ logb 2 12 - logb 2 3 ≠ 4 := by
  have h := kviz2.1.trans kviz2.2.1
  exact ⟨by norm_num, vr (by norm_num) (by norm_num) (by norm_num), h, by rw [h]; norm_num⟩
/-- Preveri se 3: log₃(9·27) = log₃ 9 + log₃ 27 = 2 + 3 = 5 (3⁵ = 243 = 9·27), ne log₃ 9·log₃ 27 = 6 (3⁶ = 729).
trditev: MAT-SS-2/logaritem#kviz3
besedilo: »$\log_3 (9 \cdot 27) = \log_3 9 + \log_3 27 = 2 + 3 = 5$; res je $3^5 = 243 = 9 \cdot 27$.« -/
theorem kviz3 : logb 3 (9 * 27) = logb 3 9 + logb 3 27 ∧ logb 3 9 = 2 ∧ logb 3 27 = 3 ∧ logb 3 (9 * 27) = 5 ∧ (3 : ℝ) ^ 5 = 243 ∧ (9 : ℝ)
    * 27 = 243 ∧ (3 : ℝ) ^ 6 = 729 ∧ logb 3 9 * logb 3 27 = 6 := by
  have l9 : logb 3 9 = 2 := vr (by norm_num) (by norm_num) (by norm_num)
  have l27 : logb 3 27 = 3 := vr (by norm_num) (by norm_num) (by norm_num)
  have hm : logb 3 (9 * 27) = logb 3 9 + logb 3 27 := Real.logb_mul (by norm_num) (by norm_num)
  refine ⟨hm, l9, l27, by rw [hm, l9, l27]; norm_num, by norm_num, by norm_num, by norm_num, by rw [l9, l27]; norm_num⟩
/-- Preveri se 3: 3³ = 27, zato je log₃ 27 = 3 res pravilno.
trditev: MAT-SS-2/logaritem#kviz3-prvi
besedilo: »Je: $3^3 = 27$. Napaka je že v prvem koraku.« -/
theorem kviz3_prvi : (3 : ℝ) ^ 3 = 27 ∧ logb 3 27 = 3 := ⟨by norm_num, kviz3.2.2.1⟩
/-- Preveri se 3: 3⁶ = 729, 9·27 = 243 = 3⁵, zato log₃(9·27) ni 6.
trditev: MAT-SS-2/logaritem#kviz3-preveri
besedilo: »Preveri: $3^6 = 729$, $9 \cdot 27 = 243 = 3^5$. Rezultat $6$ je napačen.« -/
theorem kviz3_preveri : (3 : ℝ) ^ 6 = 729 ∧ (9 : ℝ) * 27 = 243 ∧ (243 : ℝ) = 3 ^ 5 ∧ logb 3 (9 * 27) ≠ 6 :=
  ⟨by norm_num, by norm_num, by norm_num, by rw [kviz3.2.2.2.1]; norm_num⟩
/-- Preveri se 4: 2² < 7 < 2³ in 3¹ < 7 < 3², zato 2 < log₂ 7 < 3 in 1 < log₃ 7 < 2, torej log₂ 7 > log₃ 7; log₂ 7 ≈ 2,807, log₃ 7 ≈ 1,771; log₂ 4 = 2,
log₄ 4 = 1.
trditev: MAT-SS-2/logaritem#kviz4
besedilo: »$\log_2 7$ je med $2$ in $3$, $\log_3 7$ pa med $1$ in $2$. Prehod na novo osnovo: $\log_2 7 \approx 2{,}807$, $\log_3 7 \approx 1{,}771$.« -/
theorem kviz4 : logb 3 7 < logb 2 7 ∧ (2 < logb 2 7 ∧ logb 2 7 < 3) ∧ (1 < logb 3 7 ∧ logb 3 7 < 2) ∧
    (2.8065 < logb 2 7 ∧ logb 2 7 < 2.8075) ∧ (1.7705 < logb 3 7 ∧ logb 3 7 < 1.7715) ∧ logb 2 4 = 2 ∧ logb 4 4 = 1 := by
  have q2 : _ < logb 2 7 ∧ logb 2 7 < _ := kvocient (by norm_num) (by norm_num) ln7.1 ln7.2 ln2.1 ln2.2
  have q3 : _ < logb 3 7 ∧ logb 3 7 < _ := kvocient (by norm_num) (by norm_num) ln7.1 ln7.2 ln3.1 ln3.2
  norm_num at q2 q3
  refine ⟨by linarith [q2.1, q3.2], ?_, ?_, ?_, ?_, vr (by norm_num) (by norm_num) (by norm_num), Real.logb_self_eq_one (by norm_num)⟩ <;>
    constructor <;> linarith [q2.1, q2.2, q3.1, q3.2]
/-- Preveri se 4: isti logaritmand 4 da pri osnovi 2 vrednost 2, pri osnovi 4 pa 1.
trditev: MAT-SS-2/logaritem#kviz4-osnova
besedilo: »Logaritem je odvisen tudi od osnove: $\log_2 4 = 2$, $\log_4 4 = 1$.« -/
theorem kviz4_osnova : logb 2 4 = 2 ∧ logb 4 4 = 1 ∧ logb 2 4 ≠ logb 4 4 :=
  ⟨kviz4.2.2.2.2.2.1, kviz4.2.2.2.2.2.2, by rw [kviz4.2.2.2.2.2.1, kviz4.2.2.2.2.2.2]; norm_num⟩
/-- Preveri se 4: iz 2² < 7 < 2³ in 3¹ < 7 < 3² sledi 2 < log₂ 7 < 3 in 1 < log₃ 7 < 2, zato je log₂ 7 > log₃ 7.
trditev: MAT-SS-2/logaritem#kviz4-ocena
besedilo: »Dovolj je oceniti: $2^2 < 7 < 2^3$ in $3^1 < 7 < 3^2$.« -/
theorem kviz4_ocena : ((2 : ℝ) ^ 2 < 7 ∧ (7 : ℝ) < 2 ^ 3) ∧ ((3 : ℝ) ^ 1 < 7 ∧ (7 : ℝ) < 3 ^ 2) ∧ (2 < logb 2 7 ∧ logb 2 7 < 3) ∧
    (1 < logb 3 7 ∧ logb 3 7 < 2) ∧ logb 3 7 < logb 2 7 := ⟨by norm_num, by norm_num, kviz4.2.1, kviz4.2.2.1, kviz4.1⟩
/-- Preveri se 5: če je −log c₁ = 4,6 in −log c₂ = 5,6 (c₁, c₂ > 0), je log(c₁/c₂) = 1 in c₁/c₂ = 10.
trditev: MAT-SS-2/logaritem#kviz5
besedilo: »Naj bo $c_1$ koncentracija v kislem, $c_2$ pa v čistem dežju: $\log c_1 - \log c_2 = -4{,}6 + 5{,}6 = 1$, torej $\log \dfrac{c_1}{c_2} = 1$ in $\dfrac{c_1}{c_2} = 10$.« -/
theorem kviz5 (c₁ c₂ : ℝ) (h1 : 0 < c₁) (h2 : 0 < c₂) (p1 : -logb 10 c₁ = 4.6) (p2 : -logb 10 c₂ = 5.6) : logb 10 (c₁ / c₂) = 1 ∧
    c₁ / c₂ = 10 := by
  have h : logb 10 (c₁ / c₂) = 1 := by
    rw [Real.logb_div h1.ne' h2.ne']; linarith
  refine ⟨h, ?_⟩
  rw [definicija 10 _ 1 (by norm_num) (by norm_num) (div_pos h1 h2)] at h
  rw [← h]; norm_num
example := kviz5 (10 ^ (-4.6 : ℝ)) (10 ^ (-5.6 : ℝ)) (by positivity) (by positivity)
  (by rw [log_pot 10 _ (by norm_num) (by norm_num)]; norm_num) (by rw [log_pot 10 _ (by norm_num) (by norm_num)]; norm_num)
/-- Preveri se 5: log 100 = 2, zato bi razlika pH za 2 pomenila 100-kratno koncentracijo.
trditev: MAT-SS-2/logaritem#kviz5-sto
besedilo: »$100$-kratna bi bila pri razliki pH za $2$, ker je $\log 100 = 2$.« -/
theorem kviz5_sto (c₁ c₂ : ℝ) (h1 : 0 < c₁) (h2 : 0 < c₂) : logb 10 100 = 2 ∧ (-logb 10 c₂ - -logb 10 c₁ = 2 ↔ c₁ = 100 * c₂) := by
  refine ⟨vr (by norm_num) (by norm_num) (by norm_num), ?_⟩
  rw [show -logb 10 c₂ - -logb 10 c₁ = logb 10 c₁ - logb 10 c₂ by ring, ← Real.logb_div h1.ne' h2.ne',
    definicija 10 _ 2 (by norm_num) (by norm_num) (div_pos h1 h2), eq_comm, div_eq_iff h2.ne']
  norm_num
example := kviz5_sto 100 1 (by norm_num) (by norm_num)
/-- Preveri se 6: ln e⁴ + e^(ln 3) − ln 1 = 4 + 3 − 0 = 7.
trditev: MAT-SS-2/logaritem#kviz6
besedilo: »$\ln \mathrm{e}^4 = 4$, $\mathrm{e}^{\ln 3} = 3$ in $\ln 1 = 0$, zato je vrednost $4 + 3 - 0 = 7$.« -/
theorem kviz6 : Real.log (Real.exp 4) + Real.exp (Real.log 3) - Real.log 1 = 7 := by
  rw [Real.log_exp, Real.exp_log (by norm_num), Real.log_one]; norm_num
/-- Preveri se 6, napačna odgovora 6 in 8: vzela bi ln 1 = 1 oziroma ln 1 = −1; pravilno je ln 1 = 0, ker je e⁰ = 1.
trditev: MAT-SS-2/logaritem#kviz6-ln1
besedilo: »Pravilno je $\ln 1 = 0$, ker je $\mathrm{e}^0 = 1$.« -/
theorem kviz6_ln1 : Real.log 1 = 0 ∧ Real.exp 0 = 1 ∧ (4 : ℝ) + 3 - 1 = 6 ∧ (4 : ℝ) + 3 - (-1) = 8 ∧ Real.log (Real.exp 4)
    + Real.exp (Real.log 3) - Real.log 1 ≠ 6 ∧ Real.log (Real.exp 4) + Real.exp (Real.log 3) - Real.log 1 ≠ 8 := by
  rw [kviz6]; norm_num
/-- Preveri se 7 in RAČUN: 2,1 cm je 2,1/3 = 0,7 dekade; log b = 1 + 0,7 = 1,7, b = 10^1,7 ≈ 50,1 ≈ 50 (linearno branje bi dalo 10 + 0,7·90 = 73).
trditev: MAT-SS-2/logaritem#kviz7
besedilo: »$2{,}1 \text{cm}$ je $\dfrac{2{,}1}{3} = 0{,}7$ dekade. Točka leži pri $\log b = 1 + 0{,}7 = 1{,}7$, zato je $b = 10^{1{,}7} \approx 50$.« -/
theorem kviz7 : (2.1 : ℝ) / 3 = 0.7 ∧ (1 : ℝ) + 0.7 = 1.7 ∧ logb 10 ((10 : ℝ) ^ (1.7 : ℝ)) = 1.7 ∧
    (50.05 < (10 : ℝ) ^ (1.7 : ℝ) ∧ (10 : ℝ) ^ (1.7 : ℝ) < 50.15) ∧ (10 : ℝ) + 0.7 * 90 = 73 :=
  ⟨by norm_num, by norm_num, log_pot 10 _ (by norm_num) (by norm_num),
    koren_med (p := 17) (q := 10) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num),
    by norm_num⟩
/-- Preveri se 7, napačna pot: linearno branje da 10 + 0,7·90 = 73; prava vrednost je 10·10^0,7 = 10^1,7 (med 50 in 51), torej ne 73.
trditev: MAT-SS-2/logaritem#kviz7-linearno
besedilo: »Skalo si bral kot navadno: $10 + 0{,}7 \cdot 90 = 73$. Na logaritemski skali $0{,}7$ dekade pomeni faktor $10^{0{,}7}$.« -/
theorem kviz7_linearno : (10 : ℝ) + 0.7 * 90 = 73 ∧ (10 : ℝ) * 10 ^ (0.7 : ℝ) = 10 ^ (1.7 : ℝ) ∧ (10 : ℝ) ^ (1.7 : ℝ) ≠ 73 := by
  refine ⟨by norm_num, ?_, fun h => by linarith [kviz7.2.2.2.1.2]⟩
  rw [← Real.rpow_one_add' (by norm_num) (by norm_num)]; norm_num
/-- Preveri se 8 in RAČUN: A + B = 7, A + 2B = 11 ⟺ B = 4, A = 3; y(50) = 3 + 4 log 50 ≈ 3 + 4·1,6990 ≈ 9,80; linearna interpolacija v x bi dala ≈ 8,78.
trditev: MAT-SS-2/logaritem#kviz8
besedilo: »Iz $A + B = 7$ in $A + 2B = 11$ sledi $B = 4$ in $A = 3$. Zato je $y = 3 + 4 \log 50 \approx 3 + 4 \cdot 1{,}6990 \approx 9{,}80$.« -/
theorem kviz8 (A B : ℝ) : ((A + B * logb 10 10 = 7 ∧ A + B * logb 10 100 = 11) ↔ (B = 4 ∧ A = 3)) ∧
    (1.69895 < logb 10 50 ∧ logb 10 50 < 1.69905) ∧ (9.795 < 3 + 4 * logb 10 50 ∧ 3 + 4 * logb 10 50 < 9.805) ∧
    (8.775 < (7 : ℝ) + (50 - 10) / (100 - 10) * (11 - 7) ∧ (7 : ℝ) + (50 - 10) / (100 - 10) * (11 - 7) < 8.785) := by
  obtain ⟨g1, g2⟩ := lg2
  rw [show logb 10 10 = 1 from Real.logb_self_eq_one (by norm_num), show logb 10 100 = 2 from vr (by norm_num) (by norm_num) (by norm_num), lgx.2.2]
  exact ⟨⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩⟩, ⟨by linarith, by linarith⟩,
    ⟨by linarith, by linarith⟩, by norm_num⟩

end Evklid.Lekcije.MAT_SS_2.Logaritem
