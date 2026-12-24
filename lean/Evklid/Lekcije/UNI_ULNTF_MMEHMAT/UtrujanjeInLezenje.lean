/-
vir: content/lessons/UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje.md
sha256: 19693fc3fb41033078c5b5459f56d38ec3eb7448ad33aa140558734dd6366655
Model: količine so realna števila; napetosti v MPa, temperature v kelvinih, čas do loma v urah, čas lezenja v sekundah, enote so izpuščene. Izkustveni
zakoni so predpostavke modela: Wöhlerjeva premica (v dvojno logaritemskem diagramu, `W`), Goodmanova premica mejnih stanj, linearno seštevanje
poškodb (Miner), Nortonov zakon z Arrheniusovim členom (`nor`) in stalen Larson-Millerjev parameter (`LM`). Obremenitev, ki niha med dvema mejama
(`Niha`), je srednja vrednost plus amplituda krat cos φ. »≈« je dokazan z mejo pol enote zadnjega zapisanega mesta; »=« pri zaokroženih
vrednostih je dokazan le kot ≈; besede »okoli« ob številu imajo mejo iz izjave izreka. Leto ima 8760 ur.
Ni v Leanu: da zakoni veljajo za resnične kovine, in izmerjene vrednosti (σ_D ≈ 0,5 R_m, N_D med 10⁶ in 10⁷, eksponenta k in m, C ≈ 20, 0,4 T_t,
izmerjeni D ob lomu med 0,3 in 3); zgodovina in uporaba v stroki; mehanizem utrujanja (razpoke, prelomna ploskev, zareze, korozija) in stopnje
lezenja; razlika med jeklom in aluminijem; risba krivulje; vpliv vrstnega reda obremenitev; da tlačna srednja napetost razpoke zapira; opozorila
»če ni zarez, korozije« in »ocena je optimistična«; učinek barve in trdnosti jekla v zadnjem vprašanju; besedila nalog (podatki so v predpostavkah
izrekov) in vprašanja.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false
set_option exponentiation.threshold 2000

namespace Evklid.Lekcije.UNI_ULNTF_MMEHMAT.UtrujanjeInLezenje

open Real

/-- Obremenitev m + a·cos φ (srednja napetost m, amplituda a) ima največjo vrednost M in najmanjšo mi. -/
def Niha (M mi m a : ℝ) : Prop :=
  IsGreatest (Set.range fun φ : ℝ => m + a * cos φ) M ∧ IsLeast (Set.range fun φ : ℝ => m + a * cos φ) mi

/-- Število ciklov do loma po Wöhlerjevi premici (za σ > σD). -/
noncomputable def W (ND σD k σ : ℝ) : ℝ := ND * (σD / σ) ^ k

/-- Gred iz Primera 1: σ_D = 240, N_D = 2·10⁶, k = 8. -/
noncomputable def gred (σ : ℝ) : ℝ := W (2 * 10 ^ 6) 240 8 σ

/-- Gred iz Primera 1 pri amplitudi σ zdrži n ciklov: pod trajno dinamično trdnostjo poljubno mnogo, nad njo največ `gred σ`. -/
def Zdrzi (σ n : ℝ) : Prop := σ ≤ 240 ∨ n ≤ gred σ

/-- Poškodba po Minerju za seznam blokov (število ciklov, amplituda); blok pod σ_D = 240 ne prispeva. -/
noncomputable def D (bloki : List (ℝ × ℝ)) : ℝ := (bloki.map fun b => if b.2 ≤ 240 then 0 else b.1 / gred b.2).sum

/-- Letni bloki iz Primera 3. -/
noncomputable def leto : List (ℝ × ℝ) := [(1000, 350), (10000, 300), (50000, 260), (10 ^ 6, 200)]

/-- Hitrost stacionarnega lezenja po Nortonu in Arrheniusu. -/
noncomputable def nor (B m Q Rp σ T : ℝ) : ℝ := B * σ ^ m * exp (-Q / (Rp * T))

/-- Larson-Millerjev parameter. -/
noncomputable def LM (C T t : ℝ) : ℝ := T * (C + logb 10 t)

/-! ## Pomožno -/

/-- pomozno -/
theorem niha_iff {M mi m a : ℝ} (ha : 0 ≤ a) : Niha M mi m a ↔ M = m + a ∧ mi = m - a := by
  have g : IsGreatest (Set.range fun φ : ℝ => m + a * cos φ) (m + a) :=
    ⟨⟨0, by simp⟩, by rintro _ ⟨φ, rfl⟩; have := mul_le_mul_of_nonneg_left (cos_le_one φ) ha; simp only; linarith⟩
  have l : IsLeast (Set.range fun φ : ℝ => m + a * cos φ) (m - a) :=
    ⟨⟨π, by simp; ring⟩, by rintro _ ⟨φ, rfl⟩; have := mul_le_mul_of_nonneg_left (neg_one_le_cos φ) ha; simp only; linarith⟩
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨h1.unique g, h2.unique l⟩
  · rintro ⟨rfl, rfl⟩; exact ⟨g, l⟩

/-- pomozno -/
theorem niha_sa {M mi m a : ℝ} (ha : 0 ≤ a) (h : Niha M mi m a) : m = (M + mi) / 2 ∧ a = (M - mi) / 2 := by
  obtain ⟨h1, h2⟩ := (niha_iff ha).1 h
  constructor <;> rw [h1, h2] <;> ring

/-- pomozno -/
theorem gred_eq (σ : ℝ) : gred σ = 2 * 10 ^ 6 * (240 / σ) ^ (8 : ℕ) := by
  unfold gred W; rw [← Real.rpow_natCast]; norm_num

/-- pomozno -/
theorem D_leto : D leto = 1000 / gred 350 + 10000 / gred 300 + 50000 / gred 260 := by
  norm_num [D, leto]; ring

/-- pomozno -/
theorem nor_je {m Q Rp σ T : ℝ} (hσ : 0 < σ) (v : ℝ) : nor (v / (σ ^ m * exp (-Q / (Rp * T)))) m Q Rp σ T = v := by
  have : 0 < σ ^ m := rpow_pos_of_pos hσ m
  have := exp_pos (-Q / (Rp * T))
  unfold nor; field_simp

/-- Razmerje hitrosti pri dveh pogojih; konstanta B odpade.
pomozno -/
theorem nor_razmerje {B m Q Rp σ₁ T₁ σ₂ T₂ : ℝ} (h1 : 0 < σ₁) (h2 : 0 < σ₂) (hT₁ : T₁ ≠ 0) (hT₂ : T₂ ≠ 0) (hR : Rp ≠ 0) :
    nor B m Q Rp σ₂ T₂ = nor B m Q Rp σ₁ T₁ * (σ₂ / σ₁) ^ m * exp (Q / Rp * (1 / T₁ - 1 / T₂)) := by
  have e : exp (-Q / (Rp * T₂)) = exp (-Q / (Rp * T₁)) * exp (Q / Rp * (1 / T₁ - 1 / T₂)) := by
    rw [← exp_add]; congr 1; field_simp; ring
  have := (rpow_pos_of_pos h1 m).ne'
  unfold nor
  rw [e, div_rpow h2.le h1.le]; field_simp

/-- pomozno -/
theorem LM_iff {C T t P : ℝ} (hT : 0 < T) (ht : 0 < t) : P = LM C T t ↔ t = 10 ^ (P / T - C) := by
  rw [← Real.logb_eq_iff_rpow_eq (by norm_num) (by norm_num) ht |>.trans eq_comm]
  unfold LM
  constructor
  · rintro rfl; field_simp; ring
  · intro h; rw [h]; field_simp; ring

/-- pomozno -/
theorem manj_pot10 {c : ℝ} (p q : ℕ) (hq : q ≠ 0) (h : c ^ q < 10 ^ p) : c < (10 : ℝ) ^ ((p : ℝ) / q) := by
  refine lt_of_pow_lt_pow_left₀ q (by positivity) ?_
  rwa [← Real.rpow_mul_natCast (by norm_num), div_mul_cancel₀ _ (Nat.cast_ne_zero.2 hq), Real.rpow_natCast]

/-- pomozno -/
theorem pot10_manj {c : ℝ} (hc : 0 ≤ c) (p q : ℕ) (hq : q ≠ 0) (h : 10 ^ p < c ^ q) : (10 : ℝ) ^ ((p : ℝ) / q) < c := by
  refine lt_of_pow_lt_pow_left₀ q hc ?_
  rwa [← Real.rpow_mul_natCast (by norm_num), div_mul_cancel₀ _ (Nat.cast_ne_zero.2 hq), Real.rpow_natCast]

/-- pomozno -/
theorem t1_meji : 328000 < (10 : ℝ) ^ ((21000 : ℝ) / 823 - 20) ∧ (10 : ℝ) ^ ((21000 : ℝ) / 823 - 20) < 328480 := by
  constructor
  · refine (manj_pot10 (c := 328000) 1379 250 (by norm_num) (by norm_num)).trans ?_
    exact Real.rpow_lt_rpow_of_exponent_lt (by norm_num) (by norm_num)
  · refine lt_trans ?_ (pot10_manj (c := 328480) (by norm_num) 502 91 (by norm_num) (by norm_num))
    exact Real.rpow_lt_rpow_of_exponent_lt (by norm_num) (by norm_num)

/-- pomozno -/
theorem t2_meji : 11200 < (10 : ℝ) ^ ((21000 : ℝ) / 873 - 20) ∧ (10 : ℝ) ^ ((21000 : ℝ) / 873 - 20) < 11380 := by
  constructor
  · refine (manj_pot10 (c := 11200) 81 20 (by norm_num) (by norm_num)).trans ?_
    exact Real.rpow_lt_rpow_of_exponent_lt (by norm_num) (by norm_num)
  · refine lt_trans ?_ (pot10_manj (c := 11380) (by norm_num) 811 200 (by norm_num) (by norm_num))
    exact Real.rpow_lt_rpow_of_exponent_lt (by norm_num) (by norm_num)

/-- pomozno -/
theorem t12_meji : 28.8 * (10 : ℝ) ^ ((21000 : ℝ) / 873 - 20) < 10 ^ ((21000 : ℝ) / 823 - 20) ∧
    (10 : ℝ) ^ ((21000 : ℝ) / 823 - 20) < 29 * 10 ^ ((21000 : ℝ) / 873 - 20) := by
  have p : (0 : ℝ) < 10 ^ ((21000 : ℝ) / 873 - 20) := by positivity
  rw [show (21000 : ℝ) / 823 - 20 = (21000 / 823 - 21000 / 873) + (21000 / 873 - 20) by ring, Real.rpow_add (by norm_num)]
  constructor <;> refine mul_lt_mul_of_pos_right ?_ p
  · refine (manj_pot10 (c := 28.8) 73 50 (by norm_num) (by norm_num)).trans ?_
    exact Real.rpow_lt_rpow_of_exponent_lt (by norm_num) (by norm_num)
  · refine lt_trans ?_ (pot10_manj (c := 29) (by norm_num) 19 13 (by norm_num) (by norm_num))
    exact Real.rpow_lt_rpow_of_exponent_lt (by norm_num) (by norm_num)

/-- Meji za e^x, 0 ≤ x ≤ 1, iz Taylorjeve vsote.
pomozno -/
theorem exp_meji {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1) :
    1 + x + x ^ 2 / 2 + x ^ 3 / 6 + x ^ 4 / 24 + x ^ 5 / 120 + x ^ 6 / 720 + x ^ 7 / 5040 ≤ exp x ∧
      exp x ≤ 1 + x + x ^ 2 / 2 + x ^ 3 / 6 + x ^ 4 / 24 + x ^ 5 / 120 + x ^ 6 / 720 + x ^ 7 / 5040 + x ^ 8 * 9 / 322560 := by
  have a := Real.sum_le_exp_of_nonneg h0 8
  have b := Real.exp_bound' h0 h1 (n := 8) (by norm_num)
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial] at a b
  norm_num at a b
  constructor <;> linarith

/-- pomozno -/
theorem exp_a : 10.38 < exp 2.34 ∧ exp 2.344 < 10.425 := by
  constructor
  · rw [show (2.34 : ℝ) = ((4 : ℕ) : ℝ) * 0.585 by norm_num, Real.exp_nat_mul]
    refine lt_of_lt_of_le ?_ (pow_le_pow_left₀ (by norm_num) (exp_meji (x := 0.585) (by norm_num) (by norm_num)).1 4)
    norm_num
  · rw [show (2.344 : ℝ) = ((4 : ℕ) : ℝ) * 0.586 by norm_num, Real.exp_nat_mul]
    refine lt_of_le_of_lt (pow_le_pow_left₀ (exp_pos _).le (exp_meji (x := 0.586) (by norm_num) (by norm_num)).2 4) ?_
    norm_num

/-- pomozno -/
theorem exp_T : 10.38 < exp (280000 / 8.314 * (1 / 823 - 1 / 873)) ∧ exp (280000 / 8.314 * (1 / 823 - 1 / 873)) < 10.425 :=
  ⟨exp_a.1.trans (exp_lt_exp.2 (by norm_num)), (exp_lt_exp.2 (by norm_num)).trans exp_a.2⟩

/-! ## Opis ciklične obremenitve -/

/-- Razlaga: srednja napetost je 0 natanko tedaj, ko je R = −1; najmanjša napetost je 0 natanko tedaj, ko je R = 0. Razmerje R = σ_min/σ_max ima
pomen le pri σ_max ≠ 0.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#izmenicna-utripna
besedilo: »Izmenična obremenitev ($\sigma_m = 0$) ima $R = -1$, utripna ($\sigma_{min} = 0$) $R = 0$.« -/
theorem izmenicna_utripna {M mi m a : ℝ} (ha : 0 ≤ a) (h : Niha M mi m a) (hM : M ≠ 0) :
    (m = 0 ↔ mi / M = -1) ∧ (mi = 0 ↔ mi / M = 0) := by
  rw [(niha_sa ha h).1, div_eq_iff hM]
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ?_⟩
  rw [div_eq_zero_iff]; simp [hM]

example := izmenicna_utripna (M := 5) (mi := -5) (m := 0) (a := 5) (by norm_num) ((niha_iff (by norm_num)).2 (by norm_num)) (by norm_num)

/-- Povzetek: če obremenitev m + a·cos φ (a ≥ 0) niha med σ_min in σ_max, je srednja napetost polovica vsote, amplituda polovica razlike, razmerje
R pa (m − a)/(m + a).
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#srednja-amplituda
besedilo: »$\sigma_m = (\sigma_{max} + \sigma_{min})/2$, $\sigma_a = (\sigma_{max} - \sigma_{min})/2$, $R = \sigma_{min}/\sigma_{max}$.« -/
theorem srednja_amplituda {M mi m a : ℝ} (ha : 0 ≤ a) (h : Niha M mi m a) : m = (M + mi) / 2 ∧ a = (M - mi) / 2 ∧ mi / M = (m - a) / (m + a) :=
  ⟨(niha_sa ha h).1, (niha_sa ha h).2, by rw [← ((niha_iff ha).1 h).1, ← ((niha_iff ha).1 h).2]⟩

example := srednja_amplituda (M := 250) (mi := 50) (m := 150) (a := 100) (by norm_num) ((niha_iff (by norm_num)).2 (by norm_num))

/-- Pogoste napake: amplituda ni razlika skrajnih napetosti, ampak njena polovica (razlika je dvakratna amplituda; pri a > 0 je od nje različna).
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#polovica-razlike
besedilo: »Amplituda je **polovica** razlike $\sigma_{max} - \sigma_{min}$« -/
theorem polovica_razlike {M mi m a : ℝ} (ha : 0 < a) (h : Niha M mi m a) : a = (M - mi) / 2 ∧ a ≠ M - mi := by
  have := (niha_sa ha.le h).2
  exact ⟨this, fun h => by linarith⟩

example := polovica_razlike (M := 160) (mi := -40) (m := 60) (a := 100) (by norm_num) ((niha_iff (by norm_num)).2 (by norm_num))

/-! ## Wöhlerjeva krivulja -/

/-- Razlaga: premica v dvojno logaritemskem diagramu z naklonom −k skozi točko (σ_D, N_D) je natanko ta potenčni zakon.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#wohler
besedilo: »$$N = N_D\left(\frac{\sigma_D}{\sigma_a}\right)^k \quad \text{za } \sigma_a > \sigma_D.$$« -/
theorem wohler {ND σD k σ N : ℝ} (hN : 0 < N) (hND : 0 < ND) (hD : 0 < σD) (hσ : σD < σ) :
    logb 10 N = logb 10 ND - k * (logb 10 σ - logb 10 σD) ↔ N = ND * (σD / σ) ^ k := by
  have hs : 0 < σ := hD.trans hσ
  have e : logb 10 (ND * (σD / σ) ^ k) = logb 10 ND - k * (logb 10 σ - logb 10 σD) := by
    rw [Real.logb_mul hND.ne' (rpow_pos_of_pos (div_pos hD hs) k).ne', Real.logb_rpow_eq_mul_logb_of_pos (div_pos hD hs),
      Real.logb_div hD.ne' hs.ne']; ring
  rw [← e]
  exact ⟨fun h => Real.logb_injOn_pos (by norm_num) (Set.mem_Ioi.2 hN) (Set.mem_Ioi.2 (by positivity)) h, fun h => by rw [h]⟩

example := wohler (ND := 2) (σD := 1) (k := 1) (σ := 2) (N := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Obrazec v Primeru 1: nad σ_D je število ciklov manjše od N_D in z amplitudo strogo pada (k > 0).
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#wohler-pada
besedilo: »$N = N_D\left(\dfrac{\sigma_D}{\sigma_a}\right)^k$ za $\sigma_a > \sigma_D$« -/
theorem wohler_pada {ND σD k : ℝ} (hND : 0 < ND) (hD : 0 < σD) (hk : 0 < k) :
    (∀ σ, σD < σ → W ND σD k σ < ND) ∧ StrictAntiOn (W ND σD k) (Set.Ioi σD) := by
  have p : ∀ x y, 0 < x → x < y → W ND σD k y < W ND σD k x := fun x y hx hxy => by
    have hy := hx.trans hxy
    exact mul_lt_mul_of_pos_left (Real.rpow_lt_rpow (by positivity) (div_lt_div_of_pos_left hD hx hxy) hk) hND
  refine ⟨fun σ h => ?_, fun x hx y _ hxy => p x y (hD.trans hx) hxy⟩
  have := p σD σ hD h
  rwa [show W ND σD k σD = ND by simp [W, div_self hD.ne']] at this

example := (wohler_pada (ND := 2) (σD := 1) (k := 1) (by norm_num) (by norm_num) (by norm_num)).1 2 (by norm_num)

/-- Povzetek: iz zakona se izrazi tudi amplituda, ki da dano število ciklov.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#wohler-povzetek
besedilo: »nad $\sigma_D$ je $N = N_D(\sigma_D/\sigma_a)^k$.« -/
theorem wohler_povzetek {ND σD k σ N : ℝ} (hND : 0 < ND) (hD : 0 < σD) (hk : 0 < k) (hN : 0 < N) (hσ : σD < σ) :
    N = ND * (σD / σ) ^ k ↔ σ = σD * (ND / N) ^ (1 / k) := by
  have hs : 0 < σ := hD.trans hσ
  have a : N = ND * (σD / σ) ^ k ↔ ND / N = (σ / σD) ^ k := by
    rw [show σD / σ = (σ / σD)⁻¹ by rw [inv_div], Real.inv_rpow (by positivity)]
    have := rpow_pos_of_pos (div_pos hs hD) k
    constructor <;> intro h
    · rw [h]; field_simp
    · field_simp at h ⊢; linarith
  rw [a, ← Real.rpow_inv_eq (by positivity) (by positivity) hk.ne', one_div]
  constructor <;> intro h
  · rw [h]; field_simp
  · rw [eq_div_iff hD.ne']; linarith

example := wohler_povzetek (ND := 2) (σD := 1) (k := 1) (σ := 2) (N := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Premisli: pri k = 8 se pri 10 % večji amplitudi število ciklov pomnoži z 1,1⁻⁸ ≈ 0,47, torej zmanjša za več kot polovico.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#deset-odstotkov
besedilo: »Za več kot polovico: $N$ se pomnoži z $1{,}1^{-8} \approx 0{,}47$.« -/
theorem deset_odstotkov {ND σD σ : ℝ} (hσ : 0 < σ) :
    W ND σD 8 (1.1 * σ) = W ND σD 8 σ * 1.1 ^ (-8 : ℤ) ∧ |(1.1 : ℝ) ^ (-8 : ℤ) - 0.47| < 0.005 ∧ (1.1 : ℝ) ^ (-8 : ℤ) < 1 / 2 := by
  refine ⟨?_, by rw [abs_lt]; constructor <;> norm_num, by norm_num⟩
  have : ∀ s, W ND σD 8 s = ND * (σD / s) ^ (8 : ℕ) := fun s => by unfold W; rw [← Real.rpow_natCast]; norm_num
  rw [this, this, show σD / (1.1 * σ) = σD / σ * (1.1)⁻¹ by field_simp, mul_pow, zpow_neg]
  norm_num; ring

example := deset_odstotkov (ND := 2) (σD := 1) (σ := 3) (by norm_num)

/-- Pogoste napake: pri k = 8 dvakratna amplituda da 2⁸ = 256-krat manj ciklov (ne polovice).
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#podvojitev
besedilo: »Pri $k = 8$ podvojitev amplitude ne razpolovi, ampak zmanjša število ciklov za faktor $2^8 = 256$.« -/
theorem podvojitev {ND σD σ : ℝ} (hN : 0 < ND) (hD : 0 < σD) (hσ : 0 < σ) :
    W ND σD 8 (2 * σ) = W ND σD 8 σ / 256 ∧ (2 : ℝ) ^ 8 = 256 ∧ W ND σD 8 (2 * σ) ≠ W ND σD 8 σ / 2 := by
  have w : ∀ s, W ND σD 8 s = ND * (σD / s) ^ (8 : ℕ) := fun s => by unfold W; rw [← Real.rpow_natCast]; norm_num
  have e : W ND σD 8 (2 * σ) = W ND σD 8 σ / 256 := by
    rw [w, w, show σD / (2 * σ) = σD / σ / 2 by field_simp, div_pow]; norm_num; ring
  have p : 0 < W ND σD 8 σ := by rw [w]; positivity
  exact ⟨e, by norm_num, by rw [e]; intro h; linarith⟩

example := podvojitev (ND := 2) (σD := 1) (σ := 3) (by norm_num) (by norm_num) (by norm_num)

/-- Preveri se: amplituda 0,8σ namesto σ podaljša dobo za faktor 0,8⁻⁸ ≈ 6 (k = 8).
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#manjsa-amplituda
besedilo: »Pri $k = 8$ manjša amplituda za $20\,\%$ podaljša dobo za faktor $0{,}8^{-8} \approx 6$.« -/
theorem manjsa_amplituda {ND σD σ : ℝ} (hσ : 0 < σ) :
    W ND σD 8 ((1 - 20 / 100) * σ) = W ND σD 8 σ * 0.8 ^ (-8 : ℤ) ∧ |(0.8 : ℝ) ^ (-8 : ℤ) - 6| < 0.5 := by
  refine ⟨?_, by rw [abs_lt]; constructor <;> norm_num⟩
  have : ∀ s, W ND σD 8 s = ND * (σD / s) ^ (8 : ℕ) := fun s => by unfold W; rw [← Real.rpow_natCast]; norm_num
  rw [this, this, show (1 - 20 / 100 : ℝ) = 0.8 by norm_num, show σD / (0.8 * σ) = σD / σ * (0.8)⁻¹ by field_simp, mul_pow, zpow_neg]
  norm_num; ring

example := manjsa_amplituda (ND := 2) (σD := 1) (σ := 3) (by norm_num)

/-! ## Goodmanova premica -/

/-- Razlaga: varnostni faktor n je največje število, s katerim smemo hkrati pomnožiti amplitudo in srednjo napetost, da stanje ne preseže mejne
premice σ_a/σ_N + σ_m/R_m = 1. To je natanko Goodmanova enačba.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#goodman
besedilo: »$$\frac{\sigma_a}{\sigma_N} + \frac{\sigma_m}{R_m} = \frac{1}{n},$$« -/
theorem goodman {σa σm σN Rm n : ℝ} (hN : 0 < σN) (hR : 0 < Rm) (ha : 0 < σa) (hm : 0 ≤ σm) :
    IsGreatest {t : ℝ | t * σa / σN + t * σm / Rm ≤ 1} n ↔ σa / σN + σm / Rm = 1 / n := by
  have s : 0 < σa / σN + σm / Rm := by positivity
  have k : ∀ t, t * σa / σN + t * σm / Rm ≤ 1 ↔ t ≤ 1 / (σa / σN + σm / Rm) := fun t => by
    rw [le_div_iff₀ s, mul_add, mul_div_assoc, mul_div_assoc]
  have g : IsGreatest {t : ℝ | t * σa / σN + t * σm / Rm ≤ 1} (1 / (σa / σN + σm / Rm)) := ⟨(k _).2 le_rfl, fun t ht => (k t).1 ht⟩
  constructor
  · intro h; rw [h.unique g, one_div_one_div]
  · intro h; rw [h, one_div_one_div] at g; exact g

example := goodman (σa := 100) (σm := 150) (σN := 270) (Rm := 600) (n := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga: mejna premica gre skozi σ_N na osi amplitud (izmenična obremenitev, σ_m = 0) in skozi R_m na osi srednjih napetosti (σ_a = 0).
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#goodman-krajisci
besedilo: »**Goodmanova premica** poveže $\sigma_N$ (trajna trdnost pri $R = -1$) in natezno trdnost $R_m$:« -/
theorem goodman_krajisci {σN Rm : ℝ} (hN : 0 < σN) (hR : 0 < Rm) :
    (∀ σa, σa / σN + 0 / Rm = 1 ↔ σa = σN) ∧ ∀ σm, 0 / σN + σm / Rm = 1 ↔ σm = Rm := by
  constructor <;> intro x
  · rw [zero_div, add_zero, div_eq_one_iff_eq hN.ne']
  · rw [zero_div, zero_add, div_eq_one_iff_eq hR.ne']

example := goodman_krajisci (σN := 270) (Rm := 600) (by norm_num) (by norm_num)

/-- Razlaga: stanje z varnostnim faktorjem n leži na mejni premici natanko pri n = 1, pri n > 1 pa pod njo.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#goodman-meja
besedilo: »Pri $n = 1$ ležijo na premici mejna stanja.« -/
theorem goodman_meja {σa σm σN Rm n : ℝ} (hn : 0 < n) (h : σa / σN + σm / Rm = 1 / n) :
    (n = 1 ↔ σa / σN + σm / Rm = 1) ∧ (1 < n ↔ σa / σN + σm / Rm < 1) := by
  rw [h]
  exact ⟨by rw [div_eq_one_iff_eq hn.ne', eq_comm], by rw [div_lt_one hn]⟩

example := goodman_meja (σa := 1) (σm := 1) (σN := 4) (Rm := 4) (n := 2) (by norm_num) (by norm_num)

/-- Pogoste napake: dopustna amplituda pri danem faktorju n je σ_N(1/n − σ_m/R_m) in z natezno srednjo napetostjo strogo pada; faktor samo iz
σ_a/σ_N je zato pri σ_m > 0 večji od pravega.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#srednja-zmanjsa
besedilo: »Natezna $\sigma_m$ zmanjša dopustno amplitudo (Primer 2); račun samo s $\sigma_a/\sigma_N$ je preoptimističen.« -/
theorem srednja_zmanjsa {σN Rm n : ℝ} (hN : 0 < σN) (hR : 0 < Rm) :
    (∀ σa σm, σa / σN + σm / Rm = 1 / n ↔ σa = σN * (1 / n - σm / Rm)) ∧ StrictAnti (fun σm => σN * (1 / n - σm / Rm)) ∧
      ∀ σa σm, 0 < σa → 0 < σm → 1 / (σa / σN + σm / Rm) < 1 / (σa / σN) := by
  refine ⟨fun σa σm => ?_, fun x y h => ?_, fun σa σm ha hm => ?_⟩
  · rw [← eq_sub_iff_add_eq, div_eq_iff hN.ne', mul_comm]
  · have := div_lt_div_of_pos_right h hR
    exact mul_lt_mul_of_pos_left (by linarith) hN
  · exact one_div_lt_one_div_of_lt (by positivity) (by have : 0 < σm / Rm := by positivity
                                                       linarith)

example := (srednja_zmanjsa (σN := 270) (Rm := 600) (n := 1) (by norm_num) (by norm_num)).2.2 100 150 (by norm_num) (by norm_num)

/-- Povzetek: Goodmanova enačba določi varnostni faktor n = σ_N R_m/(σ_a R_m + σ_m σ_N).
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#goodman-povzetek
besedilo: »Goodman: $\sigma_a/\sigma_N + \sigma_m/R_m = 1/n$« -/
theorem goodman_povzetek {σa σm σN Rm n : ℝ} (hN : 0 < σN) (hR : 0 < Rm) (ha : 0 < σa) (hm : 0 ≤ σm) :
    σa / σN + σm / Rm = 1 / n ↔ n = σN * Rm / (σa * Rm + σm * σN) := by
  have s : 0 < σa * Rm + σm * σN := by positivity
  rw [show σa / σN + σm / Rm = 1 / (σN * Rm / (σa * Rm + σm * σN)) by field_simp, one_div, one_div, inv_inj, eq_comm]

example := goodman_povzetek (σa := 100) (σm := 150) (σN := 270) (Rm := 600) (n := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Minerjevo pravilo -/

/-- Razlaga: poškodba p_i(x) po x ciklih i-te amplitude se sešteva linearno (aditivna in nenegativna) in je po N_i ciklih enaka 1. Potem n_i ciklov
porabi delež n_i/N_i, skupna poškodba pa je vsota teh deležev.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#miner
besedilo: »$$D = \sum_i \frac{n_i}{N_i},$$« -/
theorem miner {r : ℕ} (n N : Fin r → ℕ) (p : Fin r → ℕ → ℝ) (hN : ∀ i, 0 < N i) (hsum : ∀ i a b, p i (a + b) = p i a + p i b)
    (hlom : ∀ i, p i (N i) = 1) : (∀ i, p i (n i) = n i / N i) ∧ ∑ i, p i (n i) = ∑ i, (n i : ℝ) / N i := by
  have k : ∀ i x, p i x = x * p i 1 := fun i x => by
    induction x with
    | zero => have := hsum i 0 0; simp only [add_zero] at this; push_cast; linarith
    | succ x ih => rw [hsum, ih]; push_cast; ring
  have e : ∀ i, p i (n i) = n i / N i := fun i => by
    have h := hlom i
    have : (0 : ℝ) < N i := Nat.cast_pos.2 (hN i)
    rw [k] at h ⊢; rw [eq_div_iff this.ne']; linear_combination (n i : ℝ) * h
  exact ⟨e, Finset.sum_congr rfl fun i _ => e i⟩

example := miner (![1, 2]) (![4, 5]) (![fun x => x / 4, fun x => x / 5]) (by decide) (by rw [Fin.forall_fin_two]; constructor <;> intro a b <;> simp <;> ring)
  (by rw [Fin.forall_fin_two]; norm_num)

/-- Razlaga: pri eni sami amplitudi doseže poškodba n/N vrednost 1 natanko pri n = N; če se blok s poškodbo d > 0 ponavlja, je vsota 1 po 1/d
ponovitvah.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#miner-lom
besedilo: »lom pa pričakujemo pri $D = 1$.« -/
theorem miner_lom {N d : ℝ} (hN : 0 < N) (hd : 0 < d) : (∀ n, n / N = 1 ↔ n = N) ∧ ∀ t, t * d = 1 ↔ t = 1 / d :=
  ⟨fun _ => div_eq_one_iff_eq hN.ne', fun _ => (eq_div_iff hd.ne').symm⟩

example := miner_lom (N := 100) (d := 1 / 4) (by norm_num) (by norm_num)

/-! ## Lezenje -/

/-- Razlaga: Nortonov zakon z Arrheniusovim členom pomeni, da je ln ε̇ linearna funkcija ln σ (naklon m) in 1/T (naklon −Q/R_p).
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#norton
besedilo: »$$\dot\varepsilon_s = B\,\sigma^m\,e^{-Q/(R_p T)},$$« -/
theorem norton {B σ m Q Rp T v : ℝ} (hv : 0 < v) (hB : 0 < B) (hσ : 0 < σ) (hR : Rp ≠ 0) (hT : T ≠ 0) :
    v = B * σ ^ m * exp (-Q / (Rp * T)) ↔ log v = log B + m * log σ - Q / Rp * (1 / T) := by
  have hs := rpow_pos_of_pos hσ m
  have e : log (B * σ ^ m * exp (-Q / (Rp * T))) = log B + m * log σ - Q / Rp * (1 / T) := by
    rw [log_mul (by positivity) (exp_pos _).ne', log_mul hB.ne' hs.ne', log_exp, log_rpow hσ]; field_simp; ring
  rw [← e]
  exact ⟨fun h => by rw [h], fun h => log_injOn_pos (Set.mem_Ioi.2 hv) (Set.mem_Ioi.2 (by positivity)) h⟩

example := norton (B := 1) (σ := 1) (m := 5) (Q := 2) (Rp := 8) (T := 800) (v := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: razmerje hitrosti pri dveh pogojih; konstanta B se okrajša.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#norton-povzetek
besedilo: »$\dot\varepsilon_s = B\sigma^m e^{-Q/(R_pT)}$.« -/
theorem norton_povzetek {B m Q Rp σ₁ T₁ σ₂ T₂ v₁ v₂ : ℝ} (h1 : 0 < σ₁) (h2 : 0 < σ₂) (hT₁ : 0 < T₁) (hT₂ : 0 < T₂) (hR : 0 < Rp)
    (e1 : v₁ = B * σ₁ ^ m * exp (-Q / (Rp * T₁))) (e2 : v₂ = B * σ₂ ^ m * exp (-Q / (Rp * T₂))) :
    v₂ = v₁ * (σ₂ / σ₁) ^ m * exp (Q / Rp * (1 / T₁ - 1 / T₂)) := by
  rw [e1, e2]; exact nor_razmerje h1 h2 hT₁.ne' hT₂.ne' hR.ne'

example := norton_povzetek (B := 1) (m := 5) (Q := 2) (Rp := 8) (σ₁ := 100) (T₁ := 823) (σ₂ := 120) (T₂ := 873) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) rfl rfl

/-- Preveri se: Arrheniusov člen (Q, R_p > 0) z absolutno temperaturo strogo raste; pri Q = 280 kJ/mol iz naloge se od 823 K do 873 K poveča več kot
desetkrat.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#arrhenius
besedilo: »Arrheniusov člen $e^{-Q/(R_pT)}$ se z višjo $T$ hitro poveča; že $50\,\mathrm{K}$ lahko pomeni desetkrat večjo hitrost.« -/
theorem arrhenius {Q Rp : ℝ} (hQ : 0 < Q) (hR : 0 < Rp) : StrictMonoOn (fun T => exp (-Q / (Rp * T))) (Set.Ioi 0) ∧
    10 * exp (-280000 / (8.314 * 823)) < exp (-280000 / (8.314 * (823 + 50))) := by
  constructor
  · intro x hx y hy h
    have hx' : 0 < x := hx
    have hy' : 0 < y := hy
    refine exp_lt_exp.2 ?_
    rw [neg_div, neg_div, neg_lt_neg_iff]
    exact div_lt_div_of_pos_left hQ (by positivity) (mul_lt_mul_of_pos_left h hR)
  · rw [show (-280000 / (8.314 * (823 + 50)) : ℝ) = 280000 / 8.314 * (1 / 823 - 1 / 873) + -280000 / (8.314 * 823) by norm_num, exp_add]
    exact mul_lt_mul_of_pos_right (by linarith [exp_T.1]) (exp_pos _)

example := arrhenius (Q := 280000) (Rp := 8.314) (by norm_num) (by norm_num)

/-- Razlaga: pri stalnem parametru P > 0 je logaritem časa P/T − C, zato višji temperaturi ustreza krajši čas do loma.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#larson-miller
besedilo: »$$P_{LM} = T\left(C + \log t_r\right),$$« -/
theorem larson_miller {C P : ℝ} (hP : 0 < P) :
    (∀ T t, 0 < T → 0 < t → (P = T * (C + logb 10 t) ↔ t = 10 ^ (P / T - C))) ∧
      ∀ T₁ T₂ t₁ t₂, 0 < T₁ → T₁ < T₂ → 0 < t₁ → 0 < t₂ → P = T₁ * (C + logb 10 t₁) → P = T₂ * (C + logb 10 t₂) → t₂ < t₁ := by
  refine ⟨fun T t hT ht => LM_iff hT ht, fun T₁ T₂ t₁ t₂ h h12 h1 h2 e1 e2 => ?_⟩
  rw [(LM_iff h h1).1 e1, (LM_iff (h.trans h12) h2).1 e2]
  exact Real.rpow_lt_rpow_of_exponent_lt (by norm_num) (by linarith [div_lt_div_of_pos_left hP h h12])

example := (larson_miller (C := 20) (P := 21000) (by norm_num)).1 823 1 (by norm_num) (by norm_num)
example := (larson_miller (C := 0) (P := 2) (by norm_num)).2 1 2 100 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by rw [show (100 : ℝ) = 10 ^ (2 : ℕ) by norm_num, Real.logb_pow]; norm_num) (by norm_num)

/-- Povzetek: iz para (T₁, t₁) napovemo čas pri drugi temperaturi z istim parametrom.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#larson-miller-povzetek
besedilo: »$P_{LM} = T(C + \log t_r)$« -/
theorem larson_miller_povzetek {C T₁ T₂ t₁ t₂ : ℝ} (h2 : 0 < T₂) (ht : 0 < t₂) :
    LM C T₂ t₂ = LM C T₁ t₁ ↔ t₂ = 10 ^ (T₁ * (C + logb 10 t₁) / T₂ - C) := by
  rw [eq_comm]; exact LM_iff h2 ht

example := larson_miller_povzetek (C := 20) (T₁ := 823) (T₂ := 873) (t₁ := 5) (t₂ := 1) (by norm_num) (by norm_num)

/-- Premisli: skupni raztezek ε je vsota elastičnega F/(EA) in trajnega dela c(t); če je ε stalen, trajni del pa s časom narašča, sila strogo pada.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#relaksacija
besedilo: »Sila pade. Skupni raztezek vijaka je stalen, lezenje pa del elastičnega raztezka pretvori v trajnega; elastični del, ki daje silo, se manjša.« -/
theorem relaksacija {E A ε : ℝ} {F c : ℝ → ℝ} (hE : 0 < E) (hA : 0 < A) (h : ∀ t, F t / (E * A) + c t = ε) (hc : StrictMono c) :
    StrictAnti (fun t => F t / (E * A)) ∧ StrictAnti F := by
  have k : StrictAnti (fun t => F t / (E * A)) := fun x y hxy => by
    have := hc hxy; have := h x; have := h y; simp only; linarith
  exact ⟨k, fun x y hxy => (div_lt_div_iff_of_pos_right (by positivity)).1 (k hxy)⟩

example := relaksacija (E := 1) (A := 1) (ε := 0) (F := fun t => -t) (c := fun t => t) (by norm_num) (by norm_num) (fun t => by norm_num) (fun _ _ h => h)

/-! ## Primer 1 -/

/-- Primer 1, korak 1: 300 > 240 = σ_D, razmerje je 0,8.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#primer1-razmerje
besedilo: »$\sigma_{a1} = 300\,\mathrm{MPa} > \sigma_D$, zato velja premica. Razmerje: $240/300 = 0{,}8$.« -/
theorem primer1_razmerje : (300 : ℝ) > 240 ∧ (240 / 300 : ℝ) = 0.8 ∧ gred 300 = 2 * 10 ^ 6 * 0.8 ^ 8 := by
  refine ⟨by norm_num, by norm_num, ?_⟩; rw [gred_eq]; norm_num

/-- Primer 1, korak 2.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#primer1-cikli
besedilo: »$0{,}8^8 \approx 0{,}168$, torej $N_1 = 2 \cdot 10^6 \cdot 0{,}168 \approx 3{,}4 \cdot 10^5$ ciklov.« -/
theorem primer1_cikli : |(0.8 : ℝ) ^ 8 - 0.168| < 0.0005 ∧ |2 * 10 ^ 6 * 0.168 - 3.4 * 10 ^ 5| < (0.05 * 10 ^ 5 : ℝ) ∧
    |gred 300 - 3.4 * 10 ^ 5| < 0.05 * 10 ^ 5 := by
  rw [gred_eq]; simp only [abs_lt]; norm_num

/-- Primer 1, korak 3: 200 je pod σ_D = 240, zato po modelu zdrži poljubno število ciklov.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#primer1-pod
besedilo: »$\sigma_{a2} = 200\,\mathrm{MPa} < \sigma_D$: amplituda je pod trajno dinamično trdnostjo.« -/
theorem primer1_pod : (200 : ℝ) < 240 ∧ ∀ n, Zdrzi 200 n := ⟨by norm_num, fun _ => Or.inl (by norm_num)⟩

/-- Primer 1, odgovor: pri 300 MPa zdrži n ciklov natanko za n ≤ N₁ ≈ 3,4·10⁵, pri 200 MPa vsak n.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#primer1-odgovor
besedilo: »pri $300\,\mathrm{MPa}$ gred zdrži okoli $3{,}4 \cdot 10^5$ ciklov, pri $200\,\mathrm{MPa}$ pa je trajno dinamično trdna« -/
theorem primer1_odgovor : (∃ N₁, (∀ n, Zdrzi 300 n ↔ n ≤ N₁) ∧ |N₁ - 3.4 * 10 ^ 5| < 0.05 * 10 ^ 5) ∧ ∀ n, Zdrzi 200 n :=
  ⟨⟨gred 300, fun n => ⟨fun h => h.resolve_left (by norm_num), Or.inr⟩, primer1_cikli.2.2⟩, primer1_pod.2⟩

/-! ## Primer 2 -/

/-- Obrazci v Primeru 2: iz skrajnih napetosti in Goodmanove enačbe je varnostni faktor določen: n = 2σ_N R_m/((σ_max − σ_min)R_m + (σ_max + σ_min)σ_N).
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#primer2-obrazci
besedilo: »$\sigma_m = \dfrac{\sigma_{max} + \sigma_{min}}{2}$, $\sigma_a = \dfrac{\sigma_{max} - \sigma_{min}}{2}$, $\dfrac{\sigma_a}{\sigma_N} + \dfrac{\sigma_m}{R_m} = \dfrac{1}{n}$« -/
theorem primer2_obrazci {M mi m a σN Rm n : ℝ} (ha : 0 ≤ a) (h : Niha M mi m a) (hN : 0 < σN) (hR : 0 < Rm) (hn : n ≠ 0)
    (g : a / σN + m / Rm = 1 / n) : m = (M + mi) / 2 ∧ a = (M - mi) / 2 ∧ n = 2 * σN * Rm / ((M - mi) * Rm + (M + mi) * σN) := by
  obtain ⟨h1, h2⟩ := niha_sa ha h
  refine ⟨h1, h2, ?_⟩
  have e : ((M - mi) * Rm + (M + mi) * σN) * n = 2 * σN * Rm := by rw [h1, h2] at g; field_simp at g; linarith
  have : (M - mi) * Rm + (M + mi) * σN ≠ 0 := fun h0 => by rw [h0, zero_mul] at e; have := mul_pos hN hR; linarith
  rw [eq_div_iff this]; linarith

example := primer2_obrazci (M := 2) (mi := 0) (m := 1) (a := 1) (σN := 4) (Rm := 4) (n := 2) (by norm_num) ((niha_iff (by norm_num)).2 (by norm_num))
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Vijak: napetost niha med 50 in 250.
pomozno -/
theorem vijak {m a : ℝ} (ha : 0 ≤ a) (h : Niha 250 50 m a) : m = 150 ∧ a = 100 := by
  obtain ⟨h1, h2⟩ := niha_sa ha h
  constructor <;> linarith

/-- pomozno -/
theorem vijak_je : Niha 250 50 150 100 := (niha_iff (by norm_num)).2 (by norm_num)

/-- Primer 2, korak 1.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#primer2-napetosti
besedilo: »$\sigma_m = (250 + 50)/2\,\mathrm{MPa} = 150\,\mathrm{MPa}$; $\sigma_a = (250 - 50)/2\,\mathrm{MPa} = 100\,\mathrm{MPa}$.« -/
theorem primer2_napetosti {m a : ℝ} (ha : 0 ≤ a) (h : Niha 250 50 m a) : m = (250 + 50) / 2 ∧ m = 150 ∧ a = (250 - 50) / 2 ∧ a = 100 := by
  obtain ⟨rfl, rfl⟩ := vijak ha h
  norm_num

example := primer2_napetosti (by norm_num) vijak_je

/-- Primer 2, korak 2: vsota je 0,6204, zapisana na tri mesta.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#primer2-vsota
besedilo: »$\frac{1}{n} = 100/270 + 150/600 \approx 0{,}370 + 0{,}250 = 0{,}620$.« -/
theorem primer2_vsota {m a n : ℝ} (ha : 0 ≤ a) (h : Niha 250 50 m a) (g : a / 270 + m / 600 = 1 / n) : 1 / n = 100 / 270 + 150 / 600 ∧
    |(100 / 270 : ℝ) - 0.370| < 0.0005 ∧ (150 / 600 : ℝ) = 0.250 ∧ (0.370 + 0.250 : ℝ) = 0.620 ∧ |1 / n - 0.620| < 0.0005 := by
  obtain ⟨rfl, rfl⟩ := vijak ha h
  rw [← g]; simp only [abs_lt]; norm_num

example := primer2_vsota (n := 1 / (100 / 270 + 150 / 600)) (by norm_num) vijak_je (by norm_num)

/-- pomozno -/
theorem vijak_n {m a n : ℝ} (ha : 0 ≤ a) (h : Niha 250 50 m a) (g : a / 270 + m / 600 = 1 / n) : n = 108 / 67 := by
  obtain ⟨rfl, rfl⟩ := vijak ha h
  rw [← one_div_one_div n, ← g]; norm_num

/-- Primer 2, korak 3.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#primer2-faktor
besedilo: »$n = 1/0{,}620 \approx 1{,}61$.« -/
theorem primer2_faktor {m a n : ℝ} (ha : 0 ≤ a) (h : Niha 250 50 m a) (g : a / 270 + m / 600 = 1 / n) :
    |(1 / 0.620 : ℝ) - 1.61| < 0.005 ∧ |n - 1.61| < 0.005 := by
  rw [vijak_n ha h g]; simp only [abs_lt]; norm_num

example := primer2_faktor (n := 1 / (100 / 270 + 150 / 600)) (by norm_num) vijak_je (by norm_num)

/-- Primer 2, korak 4: pri stalni σ_m = 150 je mejna amplituda (na premici z n = 1) natanko 202,5, to je 2,025-krat dejanska; faktor 1,61 je manjši.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#primer2-mejna
besedilo: »če bi $\sigma_m = 150\,\mathrm{MPa}$ ostala stalna (kot jo določa prednapetost), bi bila mejna amplituda $270 \cdot (1 - 150/600)\,\mathrm{MPa} = 202{,}5\,\mathrm{MPa}$, dvakrat več od dejanske.« -/
theorem primer2_mejna {m a n : ℝ} (ha : 0 ≤ a) (h : Niha 250 50 m a) (g : a / 270 + m / 600 = 1 / n) :
    (∀ x, x / 270 + m / 600 = 1 ↔ x = 270 * (1 - 150 / 600)) ∧ (270 * (1 - 150 / 600) : ℝ) = 202.5 ∧ 202.5 = 2.025 * a ∧ n < 202.5 / a := by
  rw [vijak_n ha h g]
  obtain ⟨rfl, rfl⟩ := vijak ha h
  refine ⟨fun x => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num, by norm_num, by norm_num⟩

example := primer2_mejna (n := 1 / (100 / 270 + 150 / 600)) (by norm_num) vijak_je (by norm_num)

/-- Primer 2, odgovor: brez srednje napetosti bi iz σ_a/σ_N = 1/n dobili 2,7, kar je preveč.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#primer2-odgovor
besedilo: »varnostni faktor je okoli $1{,}6$. Brez upoštevanja srednje napetosti bi dobili napačno $270/100 = 2{,}7$.« -/
theorem primer2_odgovor {m a n n' : ℝ} (ha : 0 ≤ a) (h : Niha 250 50 m a) (g : a / 270 + m / 600 = 1 / n) (g' : a / 270 = 1 / n') :
    |n - 1.6| < 0.05 ∧ n' = 270 / 100 ∧ n' = 2.7 ∧ n < n' := by
  rw [vijak_n ha h g]
  obtain ⟨rfl, rfl⟩ := vijak ha h
  have : n' = 2.7 := by rw [← one_div_one_div n', ← g']; norm_num
  rw [this]; simp only [abs_lt]; norm_num

example := primer2_odgovor (n := 1 / (100 / 270 + 150 / 600)) (n' := 2.7) (by norm_num) vijak_je (by norm_num) (by norm_num)

/-! ## Primer 3 -/

/-- Obrazca v Primeru 3: za bloke nad σ_D je vsota deležev enaka Σ n_i (σ_i/σ_D)^k / N_D.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#primer3-obrazca
besedilo: »$N_i = N_D\left(\dfrac{\sigma_D}{\sigma_{ai}}\right)^k$, $D = \sum \dfrac{n_i}{N_i}$« -/
theorem primer3_obrazca {r : ℕ} {ND σD k : ℝ} (n σ N : Fin r → ℝ) (hND : 0 < ND) (hD : 0 < σD) (hσ : ∀ i, σD < σ i)
    (hN : ∀ i, N i = ND * (σD / σ i) ^ k) : ∑ i, n i / N i = (∑ i, n i * (σ i / σD) ^ k) / ND := by
  rw [Finset.sum_div]
  refine Finset.sum_congr rfl fun i _ => ?_
  have hs := hD.trans (hσ i)
  have := rpow_pos_of_pos (div_pos hs hD) k
  rw [hN, show σD / σ i = (σ i / σD)⁻¹ by rw [inv_div], Real.inv_rpow (by positivity)]
  field_simp

example := primer3_obrazca (ND := 2) (σD := 1) (k := 3) (![1, 2]) (![2, 3]) (fun i => 2 * (1 / (![2, 3] : Fin 2 → ℝ) i) ^ (3 : ℝ)) (by norm_num)
  (by norm_num) (by rw [Fin.forall_fin_two]; norm_num) (fun _ => rfl)

/-- Primer 3, korak 1.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#primer3-blok1
besedilo: »$N_1 = 2 \cdot 10^6 \cdot (240/350)^8 \approx 9{,}78 \cdot 10^4$; delež $1000/97\,763 \approx 0{,}0102$.« -/
theorem primer3_blok1 : gred 350 = 2 * 10 ^ 6 * (240 / 350) ^ 8 ∧ |gred 350 - 9.78 * 10 ^ 4| < 0.005 * 10 ^ 4 ∧ |gred 350 - 97763| < 0.5 ∧
    |(1000 / 97763 : ℝ) - 0.0102| < 0.00005 ∧ |1000 / gred 350 - 0.0102| < 0.00005 := by
  rw [gred_eq]; simp only [abs_lt]; norm_num

/-- Primer 3, korak 2.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#primer3-blok2
besedilo: »$N_2 \approx 3{,}36 \cdot 10^5$ (Primer 1); delež $10\,000/335\,544 \approx 0{,}0298$.« -/
theorem primer3_blok2 : |gred 300 - 3.36 * 10 ^ 5| < 0.005 * 10 ^ 5 ∧ |gred 300 - 335544| < 0.5 ∧ |(10000 / 335544 : ℝ) - 0.0298| < 0.00005 ∧
    |10000 / gred 300 - 0.0298| < 0.00005 := by
  rw [gred_eq]; simp only [abs_lt]; norm_num

/-- Primer 3, korak 3.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#primer3-blok3
besedilo: »$N_3 = 2 \cdot 10^6 \cdot (240/260)^8 \approx 1{,}05 \cdot 10^6$; delež $50\,000/1\,054\,225 \approx 0{,}0474$.« -/
theorem primer3_blok3 : gred 260 = 2 * 10 ^ 6 * (240 / 260) ^ 8 ∧ |gred 260 - 1.05 * 10 ^ 6| < 0.005 * 10 ^ 6 ∧ |gred 260 - 1054225| < 0.5 ∧
    |(50000 / 1054225 : ℝ) - 0.0474| < 0.00005 ∧ |50000 / gred 260 - 0.0474| < 0.00005 := by
  rw [gred_eq]; simp only [abs_lt]; norm_num

/-- pomozno -/
theorem Dl_meji : 0.08745 < D leto ∧ D leto < 0.08747 := by
  rw [D_leto]; simp only [gred_eq]; norm_num

/-- Primer 3, korak 4: blok (10⁶ ciklov pri 200 MPa) poškodbe ne spremeni.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#primer3-blok4
besedilo: »Blok pri $200\,\mathrm{MPa}$ je pod $\sigma_D$; po osnovnem Minerjevem pravilu ne prispeva.« -/
theorem primer3_blok4 : (200 : ℝ) < 240 ∧ D [(10 ^ 6, 200)] = 0 ∧ D leto = D [(1000, 350), (10000, 300), (50000, 260)] := by
  refine ⟨by norm_num, by norm_num [D], by norm_num [D, leto]⟩

/-- Primer 3, korak 5: vsota zaokroženih deležev je 0,0874; prava vrednost 0,08746 se od nje razlikuje za manj kot 0,0001.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#primer3-letna
besedilo: »Letna poškodba: $D_l \approx 0{,}0102 + 0{,}0298 + 0{,}0474 = 0{,}0874$.« -/
theorem primer3_letna : (0.0102 + 0.0298 + 0.0474 : ℝ) = 0.0874 ∧ |D leto - 0.0874| < 0.0001 := by
  have := Dl_meji
  refine ⟨by norm_num, by rw [abs_lt]; constructor <;> linarith⟩

/-- Primer 3, korak 6: poškodba t let je t·D_l; vrednost 1 doseže natanko pri t = 1/D_l ≈ 11,4.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#primer3-doba
besedilo: »Do $D = 1$: $t = 1/0{,}0874 \approx 11{,}4$ leta.« -/
theorem primer3_doba : (∀ t, t * D leto = 1 ↔ t = 1 / D leto) ∧ |(1 / 0.0874 : ℝ) - 11.4| < 0.05 ∧ |1 / D leto - 11.4| < 0.05 := by
  obtain ⟨h1, h2⟩ := Dl_meji
  have p : 0 < D leto := by linarith
  refine ⟨fun t => (eq_div_iff p.ne').symm, by rw [abs_lt]; constructor <;> norm_num, ?_⟩
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ p, div_lt_iff₀ p]
  constructor <;> linarith

/-- Primer 3, korak 7.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#primer3-dvajset-let
besedilo: »V $20$ letih bi bila poškodba $20 \cdot 0{,}0874 \approx 1{,}75$, zahtevanih $0{,}5$ pa je doseženo že po $0{,}5/0{,}0874 \approx 5{,}7$ leta.« -/
theorem primer3_dvajset_let : |20 * 0.0874 - 1.75| < (0.005 : ℝ) ∧ |20 * D leto - 1.75| < 0.005 ∧ |(0.5 / 0.0874 : ℝ) - 5.7| < 0.05 ∧
    (∀ t, 0.5 ≤ t * D leto ↔ 0.5 / D leto ≤ t) ∧ |0.5 / D leto - 5.7| < 0.05 := by
  obtain ⟨h1, h2⟩ := Dl_meji
  have p : 0 < D leto := by linarith
  refine ⟨by rw [abs_lt]; constructor <;> norm_num, by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> norm_num,
    fun t => (div_le_iff₀ p).symm, ?_⟩
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ p, div_lt_iff₀ p]
  constructor <;> linarith

/-- Primer 3, odgovor: 20-letna poškodba preseže 0,5.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#primer3-odgovor
besedilo: »letna poškodba je okoli $0{,}087$, pričakovana doba okoli $11$ let; zahteve ($20$ let pri $D \le 0{,}5$) spoj ne izpolni.« -/
theorem primer3_odgovor : |D leto - 0.087| < 0.0005 ∧ |1 / D leto - 11| < 0.5 ∧ ¬ 20 * D leto ≤ 0.5 := by
  obtain ⟨h1, h2⟩ := Dl_meji
  have p : 0 < D leto := by linarith
  refine ⟨by rw [abs_lt]; constructor <;> linarith, ?_, by linarith⟩
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ p, div_lt_iff₀ p]
  constructor <;> linarith

/-! ## Primer 4 -/

/-- Obrazec v Primeru 4 (T ≠ 0).
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#primer4-obrazec
besedilo: »$P_{LM} = T\left(C + \log t_r\right)$, torej $\log t_r = \dfrac{P_{LM}}{T} - C$« -/
theorem primer4_obrazec {P T C t : ℝ} (hT : T ≠ 0) : P = T * (C + logb 10 t) ↔ logb 10 t = P / T - C := by
  rw [eq_sub_iff_add_eq, eq_div_iff hT]
  constructor <;> intro h <;> linarith

example := primer4_obrazec (P := 21000) (T := 823) (C := 20) (t := 5) (by norm_num)

/-- Primer 4, korak 1.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#primer4-log1
besedilo: »Pri $823\,\mathrm{K}$: $\log t_{r1} = 21\,000/823 - 20 \approx 5{,}516$.« -/
theorem primer4_log1 {t : ℝ} (h : 2.1 * 10 ^ 4 = LM 20 823 t) : logb 10 t = 21000 / 823 - 20 ∧ |logb 10 t - 5.516| < 0.0005 := by
  have e : logb 10 t = 21000 / 823 - 20 := by rw [(primer4_obrazec (by norm_num)).1 h]; norm_num
  rw [e, abs_lt]; norm_num

/-- pomozno -/
theorem lm_je {T : ℝ} (hT : 0 < T) : 2.1 * 10 ^ 4 = LM 20 T (10 ^ (2.1 * 10 ^ 4 / T - 20)) := (LM_iff hT (by positivity)).2 rfl

example := primer4_log1 (lm_je (by norm_num))

/-- pomozno -/
theorem lm_t {T t : ℝ} (hT : 0 < T) (ht : 0 < t) (h : 2.1 * 10 ^ 4 = LM 20 T t) : t = 10 ^ (21000 / T - 20) := by
  rw [(LM_iff hT ht).1 h]; norm_num

/-- Primer 4, korak 2: čas do loma v urah in letih (8760 ur).
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#primer4-cas1
besedilo: »$t_{r1} \approx 10^{5{,}516}\,\mathrm{h} \approx 3{,}3 \cdot 10^5\,\mathrm{h}$, kar je okoli $37$ let.« -/
theorem primer4_cas1 {t : ℝ} (ht : 0 < t) (h : 2.1 * 10 ^ 4 = LM 20 823 t) :
    |(10 : ℝ) ^ (5.516 : ℝ) - 3.3 * 10 ^ 5| < 0.05 * 10 ^ 5 ∧ |t - 3.3 * 10 ^ 5| < 0.05 * 10 ^ 5 ∧ |t / 8760 - 37| < 0.5 := by
  have e := lm_t (by norm_num) ht h
  obtain ⟨h1, h2⟩ := t1_meji
  rw [← e] at h1 h2
  have a := manj_pot10 (c := 328000) 1379 250 (by norm_num) (by norm_num)
  have b : (10 : ℝ) ^ (((1379 : ℕ) : ℝ) / (250 : ℕ)) < 328480 :=
    (Real.rpow_lt_rpow_of_exponent_lt (by norm_num) (by norm_num)).trans t1_meji.2
  rw [show (((1379 : ℕ) : ℝ) / (250 : ℕ)) = 5.516 by norm_num] at a b
  refine ⟨?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

example := primer4_cas1 (by positivity) (lm_je (by norm_num))

/-- Premisli po Primeru 4: čas pri 873 K, v letih, in razmerje časov (med 28,8 in 29, »skoraj tridesetkrat«).
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#primer4-cas2
besedilo: »$\log t_{r2} = 21\,000/873 - 20 \approx 4{,}055$, torej $t_{r2} \approx 1{,}1 \cdot 10^4\,\mathrm{h}$, približno $1{,}3$ leta. Za $50\,\mathrm{K}$ višja temperatura skrajša čas do loma skoraj tridesetkrat« -/
theorem primer4_cas2 {t₁ t₂ : ℝ} (h1 : 0 < t₁) (h2 : 0 < t₂) (e1 : 2.1 * 10 ^ 4 = LM 20 823 t₁) (e2 : 2.1 * 10 ^ 4 = LM 20 873 t₂) :
    logb 10 t₂ = 21000 / 873 - 20 ∧ |logb 10 t₂ - 4.055| < 0.0005 ∧ |t₂ - 1.1 * 10 ^ 4| < 0.05 * 10 ^ 4 ∧ |t₂ / 8760 - 1.3| < 0.05 ∧
      28.8 * t₂ < t₁ ∧ t₁ < 29 * t₂ := by
  have e : logb 10 t₂ = 21000 / 873 - 20 := by rw [(primer4_obrazec (by norm_num)).1 e2]; norm_num
  have a := t1_meji
  have b := t2_meji
  have c := t12_meji
  rw [← lm_t (by norm_num) h1 e1] at a c
  rw [← lm_t (by norm_num) h2 e2] at b c
  refine ⟨e, ?_, ?_, ?_, c.1, c.2⟩
  · rw [e, abs_lt]; norm_num
  all_goals rw [abs_lt]; constructor <;> linarith

example := primer4_cas2 (by positivity) (by positivity) (lm_je (by norm_num)) (lm_je (by norm_num))

/-! ## Naloga 1: lezenje jekla

Izmerjena hitrost v₀ = 1,0·10⁻¹¹ pri 100 MPa in 823 K je predpostavka, konstanta B je neznana. -/

/-- pomozno -/
theorem jeklo {B : ℝ} (h : nor B 5 280000 8.314 100 823 = 1.0 * 10 ^ (-11 : ℤ)) :
    (nor B 5 280000 8.314 120 873 = 10 ^ (-11 : ℤ) * 1.2 ^ 5 * exp (280000 / 8.314 * (1 / 823 - 1 / 873))) ∧
      ∀ σ, 0 < σ → nor B 5 280000 8.314 σ 823 = 10 ^ (-11 : ℤ) * (σ / 100) ^ 5 := by
  have r : ∀ x : ℝ, x ^ (5 : ℝ) = x ^ (5 : ℕ) := fun x => by rw [← Real.rpow_natCast]; norm_num
  constructor
  · rw [nor_razmerje (σ₁ := 100) (T₁ := 823) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num), h, r]; norm_num
  · intro σ hσ
    rw [nor_razmerje (σ₁ := 100) (T₁ := 823) (by norm_num) hσ (by norm_num) (by norm_num) (by norm_num), h, r, sub_self, mul_zero, exp_zero]
    norm_num

/-- Naloga 1 a: raztezek je hitrost krat čas.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#naloga1-a
besedilo: »a) $t = 10^5 \cdot 3600\,\mathrm{s} = 3{,}6 \cdot 10^8\,\mathrm{s}$; $\varepsilon = 1{,}0 \cdot 10^{-11} \cdot 3{,}6 \cdot 10^8 = 0{,}0036$, torej $0{,}36\,\%$.« -/
theorem naloga1_a {B t : ℝ} (h : nor B 5 280000 8.314 100 823 = 1.0 * 10 ^ (-11 : ℤ)) (ht : t = 10 ^ 5 * 3600) :
    t = 3.6 * 10 ^ 8 ∧ nor B 5 280000 8.314 100 823 * t = 0.0036 ∧ (0.0036 : ℝ) = 0.36 / 100 := by
  rw [h, ht]; norm_num

example := naloga1_a (nor_je (by norm_num) _) rfl

/-- Naloga 1 b: razmerje hitrosti pri 120 in 100 MPa (ista temperatura) je 1,2⁵.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#naloga1-napetostni
besedilo: »b) Napetostni faktor: $(120/100)^5 = 1{,}2^5 \approx 2{,}49$.« -/
theorem naloga1_napetostni {B : ℝ} (h : nor B 5 280000 8.314 100 823 = 1.0 * 10 ^ (-11 : ℤ)) :
    nor B 5 280000 8.314 120 823 / nor B 5 280000 8.314 100 823 = (120 / 100) ^ 5 ∧ (120 / 100 : ℝ) ^ 5 = 1.2 ^ 5 ∧ |(1.2 : ℝ) ^ 5 - 2.49| < 0.005 := by
  refine ⟨?_, by norm_num, by rw [abs_lt]; norm_num⟩
  rw [(jeklo h).2 120 (by norm_num), h]; norm_num

example := naloga1_napetostni (nor_je (by norm_num) _)

/-- Naloga 1 b: temperaturni faktor za 823 K → 873 K pri isti napetosti.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#naloga1-temperaturni
besedilo: »Temperaturni faktor: $e^{\frac{Q}{R_p}\left(\frac{1}{823} - \frac{1}{873}\right)}$; eksponent je $\frac{280\,000}{8{,}314} \cdot 6{,}96 \cdot 10^{-5} \approx 2{,}34$, faktor $e^{2{,}34} \approx 10{,}4$.« -/
theorem naloga1_temperaturni {B σ : ℝ} (hB : 0 < B) (hσ : 0 < σ) :
    nor B 5 280000 8.314 σ 873 / nor B 5 280000 8.314 σ 823 = exp (280000 / 8.314 * (1 / 823 - 1 / 873)) ∧
      |(1 / 823 - 1 / 873 : ℝ) - 6.96 * 10 ^ (-5 : ℤ)| < 0.005 * 10 ^ (-5 : ℤ) ∧ |280000 / 8.314 * (6.96 * 10 ^ (-5 : ℤ)) - 2.34| < (0.005 : ℝ) ∧
      |(280000 / 8.314 * (1 / 823 - 1 / 873) : ℝ) - 2.34| < 0.005 ∧ |exp 2.34 - 10.4| < 0.05 ∧
      |exp (280000 / 8.314 * (1 / 823 - 1 / 873)) - 10.4| < 0.05 := by
  have p : 0 < nor B 5 280000 8.314 σ 823 := by unfold nor; positivity
  refine ⟨?_, by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, ?_, ?_⟩
  · rw [nor_razmerje (σ₁ := σ) (T₁ := 823) hσ hσ (by norm_num) (by norm_num) (by norm_num), div_self hσ.ne', one_rpow]; field_simp
  · have : exp 2.34 < exp 2.344 := exp_lt_exp.2 (by norm_num)
    have := exp_a
    rw [abs_lt]; constructor <;> linarith
  · have := exp_T
    rw [abs_lt]; constructor <;> linarith

example := naloga1_temperaturni (B := 1) (σ := 100) (by norm_num) (by norm_num)

/-- pomozno -/
theorem v2_meji {B : ℝ} (h : nor B 5 280000 8.314 100 823 = 1.0 * 10 ^ (-11 : ℤ)) :
    2.582 * 10 ^ (-10 : ℤ) < nor B 5 280000 8.314 120 873 ∧ nor B 5 280000 8.314 120 873 < 2.595 * 10 ^ (-10 : ℤ) := by
  obtain ⟨a, b⟩ := exp_T
  rw [(jeklo h).1]
  constructor
  · calc (2.582 * 10 ^ (-10 : ℤ) : ℝ) < 10 ^ (-11 : ℤ) * 1.2 ^ 5 * 10.38 := by norm_num
      _ < _ := mul_lt_mul_of_pos_left a (by positivity)
  · calc _ < (10 ^ (-11 : ℤ) * 1.2 ^ 5 * 10.425 : ℝ) := mul_lt_mul_of_pos_left b (by positivity)
      _ < _ := by norm_num

/-- Naloga 1 b: hitrost pri 120 MPa in 873 K.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#naloga1-hitrost
besedilo: »$\dot\varepsilon_s \approx 1{,}0 \cdot 10^{-11} \cdot 2{,}49 \cdot 10{,}4\,\mathrm{s^{-1}} \approx 2{,}6 \cdot 10^{-10}\,\mathrm{s^{-1}}$.« -/
theorem naloga1_hitrost {B : ℝ} (h : nor B 5 280000 8.314 100 823 = 1.0 * 10 ^ (-11 : ℤ)) :
    |1.0 * 10 ^ (-11 : ℤ) * 2.49 * 10.4 - 2.6 * 10 ^ (-10 : ℤ)| < (0.05 * 10 ^ (-10 : ℤ) : ℝ) ∧
      |nor B 5 280000 8.314 120 873 - 2.6 * 10 ^ (-10 : ℤ)| < 0.05 * 10 ^ (-10 : ℤ) := by
  have := v2_meji h
  refine ⟨by rw [abs_lt]; norm_num, ?_⟩
  norm_num at this ⊢
  rw [abs_lt]; constructor <;> linarith

example := naloga1_hitrost (nor_je (by norm_num) _)

/-- Naloga 1 b: raztezek v 3,6·10⁸ s z nezaokroženo hitrostjo je 0,093 (na tri mesta), okoli 9 %.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#naloga1-raztezek
besedilo: »okoli $9\,\%$: cev bi se nedopustno raztegnila« -/
theorem naloga1_raztezek {B : ℝ} (h : nor B 5 280000 8.314 100 823 = 1.0 * 10 ^ (-11 : ℤ)) :
    |nor B 5 280000 8.314 120 873 * (3.6 * 10 ^ 8) - 0.093| < 0.0005 ∧ |nor B 5 280000 8.314 120 873 * (3.6 * 10 ^ 8) - 9 / 100| < 0.5 / 100 ∧
      0.01 < nor B 5 280000 8.314 120 873 * (3.6 * 10 ^ 8) := by
  have := v2_meji h
  norm_num at this ⊢
  refine ⟨?_, ?_, by linarith⟩ <;> rw [abs_lt] <;> constructor <;> linarith

example := naloga1_raztezek (nor_je (by norm_num) _)

/-- Naloga 1 c: raztezek v 3,6·10⁸ s je največ 1 % natanko tedaj, ko hitrost ne preseže 0,01/(3,6·10⁸) ≈ 2,78·10⁻¹¹.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#naloga1-dopustna
besedilo: »c) Dopustna hitrost: $0{,}01/(3{,}6 \cdot 10^8\,\mathrm{s}) \approx 2{,}78 \cdot 10^{-11}\,\mathrm{s^{-1}}$.« -/
theorem naloga1_dopustna : (∀ v : ℝ, v * (3.6 * 10 ^ 8) ≤ 0.01 ↔ v ≤ 0.01 / (3.6 * 10 ^ 8)) ∧
    |(0.01 / (3.6 * 10 ^ 8) : ℝ) - 2.78 * 10 ^ (-11 : ℤ)| < 0.005 * 10 ^ (-11 : ℤ) :=
  ⟨fun v => (le_div_iff₀ (by norm_num)).symm, by rw [abs_lt]; norm_num⟩

/-- pomozno -/
theorem peti {c : ℝ} (hc : 0 < c) : (c ^ (1 / 5 : ℝ)) ^ (5 : ℕ) = c := by
  rw [← Real.rpow_mul_natCast hc.le]; norm_num

/-- Največja dopustna napetost.
pomozno -/
theorem najvecja {B : ℝ} (h : nor B 5 280000 8.314 100 823 = 1.0 * 10 ^ (-11 : ℤ)) :
    IsGreatest {σ : ℝ | 0 < σ ∧ nor B 5 280000 8.314 σ 823 * (3.6 * 10 ^ 8) ≤ 0.01} (100 * (25 / 9) ^ (1 / 5 : ℝ)) ∧
      |100 * (25 / 9 : ℝ) ^ (1 / 5 : ℝ) - 123| < 0.5 := by
  have e := peti (c := 25 / 9) (by norm_num)
  have p : (0 : ℝ) < (25 / 9 : ℝ) ^ (1 / 5 : ℝ) := by positivity
  generalize (25 / 9 : ℝ) ^ (1 / 5 : ℝ) = x at e p
  have k : ∀ σ, 0 < σ → (nor B 5 280000 8.314 σ 823 * (3.6 * 10 ^ 8) ≤ 0.01 ↔ σ ≤ 100 * x) := fun σ hσ => by
    rw [(jeklo h).2 σ hσ]
    have : σ ≤ 100 * x ↔ (σ / 100) ^ 5 ≤ 25 / 9 := by
      rw [← e, pow_le_pow_iff_left₀ (by positivity) p.le (by norm_num), div_le_iff₀ (by norm_num), mul_comm]
    rw [this]; norm_num
    constructor <;> intro h <;> linarith
  refine ⟨⟨⟨by positivity, (k _ (by positivity)).2 le_rfl⟩, fun σ hσ => (k σ hσ.1).1 hσ.2⟩, ?_⟩
  have a : 1.225 < x := lt_of_pow_lt_pow_left₀ 5 p.le (by rw [e]; norm_num)
  have b : x < 1.235 := lt_of_pow_lt_pow_left₀ 5 (by norm_num) (by rw [e]; norm_num)
  rw [abs_lt]; constructor <;> linarith

/-- Naloga 1 c: hitrost je pri isti temperaturi sorazmerna s σ⁵; 100·(2,78)^(1/5) ≈ 123, kar je na cele MPa tudi največja dopustna napetost.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#naloga1-napetost
besedilo: »Pri isti temperaturi je $\dot\varepsilon_s \propto \sigma^5$: $\sigma = 100\,\mathrm{MPa} \cdot (2{,}78)^{1/5} \approx 123\,\mathrm{MPa}$.« -/
theorem naloga1_napetost {B : ℝ} (h : nor B 5 280000 8.314 100 823 = 1.0 * 10 ^ (-11 : ℤ)) :
    (∀ σ c, 0 < σ → 0 < c → nor B 5 280000 8.314 (c * σ) 823 = c ^ 5 * nor B 5 280000 8.314 σ 823) ∧
      |100 * (2.78 : ℝ) ^ (1 / 5 : ℝ) - 123| < 0.5 ∧
      ∃ σ₀, IsGreatest {σ : ℝ | 0 < σ ∧ nor B 5 280000 8.314 σ 823 * (3.6 * 10 ^ 8) ≤ 0.01} σ₀ ∧ |σ₀ - 123| < 0.5 := by
  refine ⟨fun σ c hσ hc => ?_, ?_, _, (najvecja h).1, (najvecja h).2⟩
  · rw [(jeklo h).2 _ (by positivity), (jeklo h).2 _ hσ]; ring
  · have e := peti (c := 2.78) (by norm_num)
    have p : (0 : ℝ) < (2.78 : ℝ) ^ (1 / 5 : ℝ) := by positivity
    have a : 1.225 < (2.78 : ℝ) ^ (1 / 5 : ℝ) := lt_of_pow_lt_pow_left₀ 5 p.le (by rw [e]; norm_num)
    have b : (2.78 : ℝ) ^ (1 / 5 : ℝ) < 1.235 := lt_of_pow_lt_pow_left₀ 5 (by norm_num) (by rw [e]; norm_num)
    rw [abs_lt]; constructor <;> linarith

example := naloga1_napetost (nor_je (by norm_num) _)
example := (naloga1_napetost (nor_je (by norm_num) _)).1 100 2 (by norm_num) (by norm_num)

/-- Naloga 1, odgovor: vsi trije izidi in faktor okoli 26 med hitrostma.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#naloga1-odgovor
besedilo: »a) $0{,}36\,\%$; b) okoli $2{,}6 \cdot 10^{-10}\,\mathrm{s^{-1}}$ in $9\,\%$; c) največ okoli $123\,\mathrm{MPa}$. Za $20\,\%$ večja napetost in $50\,\mathrm{K}$ višja temperatura povečata hitrost lezenja za faktor okoli $26$.« -/
theorem naloga1_odgovor {B : ℝ} (h : nor B 5 280000 8.314 100 823 = 1.0 * 10 ^ (-11 : ℤ)) :
    nor B 5 280000 8.314 100 823 * (3.6 * 10 ^ 8) = 0.36 / 100 ∧ |nor B 5 280000 8.314 120 873 - 2.6 * 10 ^ (-10 : ℤ)| < 0.05 * 10 ^ (-10 : ℤ) ∧
      |nor B 5 280000 8.314 120 873 * (3.6 * 10 ^ 8) - 9 / 100| < 0.5 / 100 ∧
      (∃ σ₀, IsGreatest {σ : ℝ | 0 < σ ∧ nor B 5 280000 8.314 σ 823 * (3.6 * 10 ^ 8) ≤ 0.01} σ₀ ∧ |σ₀ - 123| < 0.5) ∧
      |nor B 5 280000 8.314 ((1 + 20 / 100) * 100) (823 + 50) / nor B 5 280000 8.314 100 823 - 26| < 0.5 := by
  refine ⟨by rw [h]; norm_num, (naloga1_hitrost h).2, (naloga1_raztezek h).2.1, (naloga1_napetost h).2.2, ?_⟩
  have := v2_meji h
  rw [h, show ((1 + 20 / 100) * 100 : ℝ) = 120 by norm_num, show (823 + 50 : ℝ) = 873 by norm_num]
  norm_num at this ⊢
  rw [abs_lt]; constructor <;> linarith

example := naloga1_odgovor (nor_je (by norm_num) _)

/-! ## Korak za korakom s številkami -/

/-- Korak 1.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#koraki-250
besedilo: »$\sigma_a = 250\,\mathrm{MPa}$: $N = 2 \cdot 10^6 \cdot 0{,}96^8 \approx 1{,}44 \cdot 10^6$.« -/
theorem koraki_250 : gred 250 = 2 * 10 ^ 6 * 0.96 ^ 8 ∧ |gred 250 - 1.44 * 10 ^ 6| < 0.005 * 10 ^ 6 := by
  rw [gred_eq, abs_lt]; norm_num

/-- Korak 2: 300 je 1,25-kratnik σ_D.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#koraki-300
besedilo: »$\sigma_a = 300\,\mathrm{MPa}$: $N \approx 3{,}4 \cdot 10^5$ (Primer 1).« -/
theorem koraki_300 : gred 300 = 2 * 10 ^ 6 / 1.25 ^ 8 ∧ |gred 300 - 3.4 * 10 ^ 5| < 0.05 * 10 ^ 5 := by
  rw [gred_eq, abs_lt]; norm_num

/-- Korak 3.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#koraki-360
besedilo: »$\sigma_a = 360\,\mathrm{MPa}$: $(240/360)^8 = (2/3)^8 \approx 0{,}039$, torej $N \approx 7{,}8 \cdot 10^4$.« -/
theorem koraki_360 : (240 / 360 : ℝ) ^ 8 = (2 / 3) ^ 8 ∧ |(2 / 3 : ℝ) ^ 8 - 0.039| < 0.0005 ∧ |gred 360 - 7.8 * 10 ^ 4| < 0.05 * 10 ^ 4 := by
  rw [gred_eq]; simp only [abs_lt]; norm_num

/-- Korak 4: amplituda 2σ_D da N_D/256.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#koraki-480
besedilo: »$\sigma_a = 480\,\mathrm{MPa}$, dvakrat $\sigma_D$: $N = 2 \cdot 10^6/256 \approx 7{,}8 \cdot 10^3$.« -/
theorem koraki_480 : (480 : ℝ) = 2 * 240 ∧ gred 480 = 2 * 10 ^ 6 / 256 ∧ |gred 480 - 7.8 * 10 ^ 3| < 0.05 * 10 ^ 3 := by
  rw [gred_eq, abs_lt]; norm_num

/-- Sklep: razmerje amplitud je 1,92, razmerje števila ciklov pa med 184 in 185.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#koraki-sklep
besedilo: »Amplituda je zrasla z $250$ na $480\,\mathrm{MPa}$, manj kot dvakrat, število ciklov pa je padlo skoraj dvestokrat.« -/
theorem koraki_sklep : (480 : ℝ) < 2 * 250 ∧ 184 < gred 250 / gred 480 ∧ gred 250 / gred 480 < 185 := by
  rw [gred_eq, gred_eq]; norm_num

/-! ## Preveri se -/

/-- Kviz 2: razpon 200 je dvakratna amplituda, zato ni amplituda.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#kviz-razpon
besedilo: »To je razpon $\sigma_{max} - \sigma_{min}$; amplituda je njegova polovica.« -/
theorem kviz_razpon {m a : ℝ} (ha : 0 ≤ a) (h : Niha 160 (-40) m a) : (160 - (-40) : ℝ) = 200 ∧ a = 200 / 2 ∧ a ≠ 200 := by
  have := (niha_sa ha h).2
  refine ⟨by norm_num, by linarith, fun h => by linarith⟩

example := kviz_razpon (m := 60) (a := 100) (by norm_num) ((niha_iff (by norm_num)).2 (by norm_num))

/-- Kviz 2: 60 je srednja napetost in ni enaka amplitudi.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#kviz-srednja
besedilo: »To je srednja napetost $(160 - 40)/2$, ne amplituda.« -/
theorem kviz_srednja {m a : ℝ} (ha : 0 ≤ a) (h : Niha 160 (-40) m a) : m = (160 - 40) / 2 ∧ m = 60 ∧ m ≠ a := by
  obtain ⟨h1, h2⟩ := niha_sa ha h
  refine ⟨by linarith, by linarith, fun h => by linarith⟩

example := kviz_srednja (m := 60) (a := 100) (by norm_num) ((niha_iff (by norm_num)).2 (by norm_num))

/-- Kviz 2: pravilni odgovor.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#kviz-amplituda
besedilo: »$\sigma_a = (160 - (-40))/2 = 100\,\mathrm{MPa}$, $\sigma_m = 60\,\mathrm{MPa}$.« -/
theorem kviz_amplituda {m a : ℝ} (ha : 0 ≤ a) (h : Niha 160 (-40) m a) : a = (160 - (-40)) / 2 ∧ a = 100 ∧ m = 60 := by
  obtain ⟨h1, h2⟩ := niha_sa ha h
  refine ⟨h2, by linarith, by linarith⟩

example := kviz_amplituda (m := 60) (a := 100) (by norm_num) ((niha_iff (by norm_num)).2 (by norm_num))

/-- Kviz 4, korak (1): amplituda 120 je 0,40 trajne trdnosti 300, zato bi samo iz nje dobili n = 2,5.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#kviz-korak1
besedilo: »$120/300 = 0{,}40$ je pravilno.« -/
theorem kviz_korak1 : (120 / 300 : ℝ) = 0.40 ∧ ∀ n : ℝ, 0.40 = 1 / n ↔ n = 2.5 := by
  refine ⟨by norm_num, fun n => ⟨fun h => ?_, fun h => by rw [h]; norm_num⟩⟩
  rw [← one_div_one_div n, ← h]; norm_num

/-- Kviz 4, korak (2): srednja napetost 200 porabi četrtino natezne trdnosti 800, torej ni zanemarljiva.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#kviz-korak2
besedilo: »$200/800 = 0{,}25$ je pravilno.« -/
theorem kviz_korak2 : (200 / 800 : ℝ) = 0.25 ∧ (200 / 800 : ℝ) = 1 / 4 ∧ (200 / 800 : ℝ) ≠ 0 := by norm_num

/-- Kviz 4: pravi faktor je 1,54, napačni (brez srednje napetosti) 2,5.
trditev: UNI-ULNTF-MMEHMAT/utrujanje-in-lezenje#kviz-goodman
besedilo: »Srednjo napetost moramo upoštevati: $1/n = 0{,}40 + 0{,}25 = 0{,}65$, $n \approx 1{,}54$.« -/
theorem kviz_goodman {n : ℝ} (g : (120 : ℝ) / 300 + 200 / 800 = 1 / n) : 1 / n = 0.40 + 0.25 ∧ 1 / n = 0.65 ∧ |n - 1.54| < 0.005 ∧ n ≠ 1 / 0.40 := by
  have : n = 20 / 13 := by rw [← one_div_one_div n, ← g]; norm_num
  rw [this]; simp only [abs_lt]; norm_num

example := kviz_goodman (n := 20 / 13) (by norm_num)

end Evklid.Lekcije.UNI_ULNTF_MMEHMAT.UtrujanjeInLezenje
