/-
vir: content/lessons/UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike.md
sha256: 3e6e6428c8fb76625a121d7e6d1ed42ded9cc4aad8e8d6afc6c0a308e7dde2fc
Model: količine so realna števila v osnovnih enotah SI (Pa, m³, J, K, mol), enote so izpuščene; `L` in `bar` sta faktorja, `R0` = 8,314.
`Delo pz V₁ V₂` = −∫ pz dV je delo, ki ga sistem prejme pri zunanjem tlaku pz (IUPAC); da je to delo sile na bat, dokaže `delo_na_meji`.
Naravni zakoni so predpostavke izrekov: prvi zakon `Prvi dU Q W` (dU = Q + W), plinska enačba p·V = n·R·T, notranja energija idealnega
plina kot funkcija same temperature `U : ℝ → ℝ` z odvodom n·C_V (`KapV`), reverzibilnost kot p_ex = p. »≈« je dokazan z mejo napake.
Ni v Leanu: prvi zakon in plinska enačba kot naravna zakona, C_V enoatomnih in dvoatomnih plinov (podatek), masa TNT, C_p − C_V benzena in
vode (meritve), Joulov poskus kot meritev, kinetična energija bata, analogija z jezerom, uporaba v stroki, risbi in interaktivna skica.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.UNI_ULFKKT_FIZKEM.PrviZakonTermodinamike

open MeasureTheory Filter Topology

/-- Delo, ki ga sistem prejme, ko gre prostornina od V₁ do V₂ pri zunanjem tlaku pz(V). -/
noncomputable def Delo (pz : ℝ → ℝ) (V₁ V₂ : ℝ) : ℝ := -∫ V in V₁..V₂, pz V
/-- Prvi zakon: sprememba notranje energije dU je vsota prejete toplote in prejetega dela. -/
def Prvi (dU Q W : ℝ) : Prop := dU = Q + W
/-- Entalpija. -/
def Ent (U p V : ℝ) : ℝ := U + p * V
/-- Tlak idealnega plina z množino n pri temperaturi T in prostornini V. -/
noncomputable def tlak (n R T V : ℝ) : ℝ := n * R * T / V
/-- C_V je molarna toplotna kapaciteta plina z notranjo energijo U(T): odvod U po T je n·C_V. -/
def KapV (U : ℝ → ℝ) (n CV : ℝ) : Prop := ∀ T, 0 < T → HasDerivAt U (n * CV) T
/-- Številska vrednost plinske konstante v lekciji. -/
noncomputable def R0 : ℝ := 8.314
/-- Liter v kubičnih metrih. -/
noncomputable def L : ℝ := 1 / 1000
/-- Bar v pascalih. -/
def bar : ℝ := 100000

/-! ## Orodje -/

/-- Meje za logaritem iz vrste za ln((1+x)/(1−x)).
pomozno -/
theorem ln_meje {y a b : ℝ} (n : ℕ) (hy : 1 ≤ y)
    (ha : a ≤ 2 * ∑ i ∈ Finset.range n, ((y - 1) / (y + 1)) ^ (2 * i + 1) / (2 * i + 1))
    (hb : 2 * ((∑ i ∈ Finset.range n, ((y - 1) / (y + 1)) ^ (2 * i + 1) / (2 * i + 1)) +
      ((y - 1) / (y + 1)) ^ (2 * n + 1) / (1 - ((y - 1) / (y + 1)) ^ 2)) ≤ b) : a ≤ Real.log y ∧ Real.log y ≤ b := by
  have h0 : 0 ≤ (y - 1) / (y + 1) := div_nonneg (by linarith) (by linarith)
  have h1 : (y - 1) / (y + 1) < 1 := by rw [div_lt_one (by linarith)]; linarith
  have e : (1 + (y - 1) / (y + 1)) / (1 - (y - 1) / (y + 1)) = y := by
    have : y + 1 ≠ 0 := by linarith
    field_simp
    ring_nf
  have l := Real.sum_range_le_log_div h0 h1 n
  have u := Real.log_div_le_sum_range_add h0 h1 n
  rw [e] at l u
  constructor <;> linarith

/-- pomozno -/
theorem ln54 : 0.2231435 ≤ Real.log (5 / 4) ∧ Real.log (5 / 4) ≤ 0.2231436 :=
  ln_meje 5 (by norm_num) (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])

/-- pomozno -/
theorem ln10 : 2.302585 ≤ Real.log 10 ∧ Real.log 10 ≤ 2.302586 := by
  have e : Real.log 10 = 3 * Real.log 2 + Real.log (5 / 4) := by
    rw [show (10 : ℝ) = 2 ^ 3 * (5 / 4) by norm_num, Real.log_mul (by norm_num) (by norm_num), Real.log_pow]; norm_num
  have := ln54; have := Real.log_two_gt_d9; have := Real.log_two_lt_d9
  rw [e]; constructor <;> linarith

/-- pomozno -/
theorem ln20 : 2.995732 ≤ Real.log 20 ∧ Real.log 20 ≤ 2.995733 := by
  have e : Real.log 20 = 4 * Real.log 2 + Real.log (5 / 4) := by
    rw [show (20 : ℝ) = 2 ^ 4 * (5 / 4) by norm_num, Real.log_mul (by norm_num) (by norm_num), Real.log_pow]; norm_num
  have := ln54; have := Real.log_two_gt_d9; have := Real.log_two_lt_d9
  rw [e]; constructor <;> linarith

/-- pomozno -/
theorem ln7 : 1.94591 ≤ Real.log 7 ∧ Real.log 7 ≤ 1.94592 := by
  have e : Real.log 7 = 3 * Real.log 2 - Real.log (8 / 7) := by
    rw [show (7 : ℝ) = 2 ^ 3 / (8 / 7) by norm_num, Real.log_div (by norm_num) (by norm_num), Real.log_pow]; norm_num
  have h : 0.1335313 ≤ Real.log (8 / 7) ∧ Real.log (8 / 7) ≤ 0.1335315 :=
    ln_meje 5 (by norm_num) (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])
  have := Real.log_two_gt_d9; have := Real.log_two_lt_d9
  rw [e]; constructor <;> linarith

/-- pomozno -/
theorem lnW : 3.08072 ≤ Real.log ((10.0 - 0.0427) / (0.500 - 0.0427)) ∧ Real.log ((10.0 - 0.0427) / (0.500 - 0.0427)) ≤ 3.08073 := by
  have e : Real.log ((10.0 - 0.0427) / (0.500 - 0.0427)) = 4 * Real.log 2 + Real.log (99573 / 73168) := by
    rw [show ((10.0 - 0.0427) / (0.500 - 0.0427) : ℝ) = 2 ^ 4 * (99573 / 73168) by norm_num,
      Real.log_mul (by norm_num) (by norm_num), Real.log_pow]; norm_num
  have h : 0.308132 ≤ Real.log (99573 / 73168) ∧ Real.log (99573 / 73168) ≤ 0.308134 :=
    ln_meje 5 (by norm_num) (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])
  have := Real.log_two_gt_d9; have := Real.log_two_lt_d9
  rw [e]; constructor <;> linarith

/-- pomozno -/
theorem pot27 : 0.63138 ≤ (0.200 : ℝ) ^ (2 / 7 : ℝ) ∧ (0.200 : ℝ) ^ (2 / 7 : ℝ) ≤ 0.63139 := by
  have h0 : (0 : ℝ) ≤ (0.200 : ℝ) ^ (2 / 7 : ℝ) := by positivity
  have h : ((0.200 : ℝ) ^ (2 / 7 : ℝ)) ^ 7 = 0.04 := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]; norm_num
  exact ⟨le_of_pow_le_pow_left₀ (n := 7) (by norm_num) h0 (by rw [h]; norm_num),
    le_of_pow_le_pow_left₀ (n := 7) (by norm_num) (by norm_num) (by rw [h]; norm_num)⟩

/-- pomozno -/
theorem pot25 : 0.3981 ≤ (0.1 : ℝ) ^ (2 / 5 : ℝ) ∧ (0.1 : ℝ) ^ (2 / 5 : ℝ) ≤ 0.39811 := by
  have h0 : (0 : ℝ) ≤ (0.1 : ℝ) ^ (2 / 5 : ℝ) := by positivity
  have h : ((0.1 : ℝ) ^ (2 / 5 : ℝ)) ^ 5 = 0.01 := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]; norm_num
  exact ⟨le_of_pow_le_pow_left₀ (n := 5) (by norm_num) h0 (by rw [h]; norm_num),
    le_of_pow_le_pow_left₀ (n := 5) (by norm_num) (by norm_num) (by rw [h]; norm_num)⟩

/-- Delo pri stalnem zunanjem tlaku.
pomozno -/
theorem delo_stalen (p V₁ V₂ : ℝ) : Delo (fun _ => p) V₁ V₂ = -(p * (V₂ - V₁)) := by
  rw [Delo, intervalIntegral.integral_const, smul_eq_mul, mul_comm]

/-- Izotermni korak: plin gre od tlaka pa do pe pri zunanjem tlaku pe; prostornina je V = K/p, K = nRT.
pomozno -/
theorem delo_korak (K pa pe : ℝ) (ha : pa ≠ 0) (he : pe ≠ 0) :
    Delo (fun _ => pe) (K / pa) (K / pe) = -(K * (1 - pe / pa)) := by rw [delo_stalen]; field_simp

/-- Linearna notranja energija ima stalno C_V (priča za izpolnljivost).
pomozno -/
theorem kap_lin (n CV : ℝ) : KapV (fun T => n * CV * T) n CV := fun T _ => by
  simpa using (hasDerivAt_id T).const_mul (n * CV)

/-- Tlak idealnega plina je zvezen na intervalu pozitivnih prostornin.
pomozno -/
theorem tlak_zvezen (n R T : ℝ) {a b : ℝ} (ha : 0 < a) : ContinuousOn (tlak n R T) (Set.Icc a b) :=
  ContinuousOn.div continuousOn_const continuousOn_id fun _ hv => (lt_of_lt_of_le ha hv.1).ne'

/-! ## Razlaga 1 do 4: delo na meji, en korak, dva koraka -/

/-- 1. Začetna prostornina argona iz plinske enačbe (na 0,005 L) in končna 24,8 L pri 1,00 bar (na 0,05 L).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#zacetna-prostornina
besedilo: »Obravnavamo ga kot idealni plin, zato je $V_1 = nRT/p_1 = 2{,}48\,\mathrm{L}$. Plin se razširi do tlaka $1{,}00\,\mathrm{bar}$ in prostornine $V_2 = 24{,}8\,\mathrm{L}$.« -/
theorem prostornini (V₁ V₂ : ℝ) (h₁ : 10.0 * bar * V₁ = 1.00 * R0 * 298) (h₂ : 1.00 * bar * V₂ = 1.00 * R0 * 298) :
    V₁ = 1.00 * R0 * 298 / (10.0 * bar) ∧ |V₁ / L - 2.48| ≤ 0.005 ∧ |V₂ / L - 24.8| ≤ 0.05 := by
  have e₁ : V₁ = 1.00 * R0 * 298 / (10.0 * bar) := by rw [eq_div_iff (by norm_num [bar])]; linarith
  have e₂ : V₂ = 1.00 * R0 * 298 / (1.00 * bar) := by rw [eq_div_iff (by norm_num [bar])]; linarith
  refine ⟨e₁, ?_, ?_⟩
  · rw [e₁, abs_le]; constructor <;> norm_num [R0, bar, L]
  · rw [e₂, abs_le]; constructor <;> norm_num [R0, bar, L]

example := prostornini (1.00 * R0 * 298 / (10.0 * bar)) (1.00 * R0 * 298 / (1.00 * bar)) (by norm_num [R0, bar]) (by norm_num [R0, bar])

/-- 2. Bat s ploščino A je na mestu x, prostornina je V₀ + A x. Delo sile okolice p_ex A na plin vzdolž poti od x₁ do x₂ (sila
kaže proti gibanju navzven) je −∫ p_ex A dx = −∫ p_ex dV.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#delo-na-meji
besedilo: »$$\delta W = -p_\mathrm{ex}\,A\,\mathrm{d}x = -p_\mathrm{ex}\,\mathrm{d}V$$« -/
theorem delo_na_meji (pz : ℝ → ℝ) (A V₀ x₁ x₂ : ℝ) :
    (∫ x in x₁..x₂, -(pz (V₀ + A * x) * A)) = Delo pz (V₀ + A * x₁) (V₀ + A * x₂) := by
  rw [Delo, ← intervalIntegral.mul_integral_comp_add_mul, intervalIntegral.integral_neg, intervalIntegral.integral_mul_const,
    mul_comm]

/-- 2. Predznak: pri zveznem pozitivnem zunanjem tlaku je prejeto delo pri razširjanju (a → b, a < b) negativno, pri stiskanju pozitivno.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#predznak-dela
besedilo: »Pri razširjanju je $W < 0$, pri stiskanju $W > 0$.« -/
theorem predznak (pz : ℝ → ℝ) (a b : ℝ) (hab : a < b) (hc : ContinuousOn pz (Set.Icc a b)) (hp : ∀ V ∈ Set.Icc a b, 0 < pz V) :
    Delo pz a b < 0 ∧ 0 < Delo pz b a := by
  have h : 0 < ∫ x in a..b, pz x := intervalIntegral.intervalIntegral_pos_of_pos_on
    (hc.intervalIntegrable_of_Icc hab.le) (fun x hx => hp x (Set.Ioo_subset_Icc_self hx)) hab
  have e : Delo pz b a = ∫ x in a..b, pz x := by rw [Delo, intervalIntegral.integral_symm, neg_neg]
  rw [e, Delo]; exact ⟨by linarith, h⟩

example := predznak (fun _ => 1) 0 1 (by norm_num) continuousOn_const (fun _ _ => by norm_num)

/-- 3. En korak pri stalnem zunanjem tlaku; za argon −2,23 kJ (na 5 J).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#en-korak
besedilo: »$$W = -p_\mathrm{ex}(V_2 - V_1) \approx -2{,}23\,\mathrm{kJ}$$« -/
theorem en_korak : (∀ p V₁ V₂ : ℝ, Delo (fun _ => p) V₁ V₂ = -p * (V₂ - V₁)) ∧
    |Delo (fun _ => 1.00 * bar) (1.00 * R0 * 298 / (10.0 * bar)) (1.00 * R0 * 298 / (1.00 * bar)) - -2230| ≤ 5 := by
  refine ⟨fun p V₁ V₂ => by rw [delo_stalen]; ring, ?_⟩
  rw [delo_stalen, abs_le]; constructor <;> norm_num [R0, bar]

/-- 4. Dva koraka z vmesnim tlakom 4,00 bar: prostornina 6,19 L, deli −1,49 kJ in −1,86 kJ, skupaj −3,34 kJ (vsak na 5 J).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#dva-koraka
besedilo: »Deli sta $-1{,}49\,\mathrm{kJ}$ in $-1{,}86\,\mathrm{kJ}$, skupaj $-3{,}34\,\mathrm{kJ}$ (vsota nezaokroženih vrednosti).« -/
theorem dva_koraka (V₁ Vm V₂ W₁ W₂ : ℝ) (h₁ : V₁ = 1.00 * R0 * 298 / (10.0 * bar)) (hm : Vm = 1.00 * R0 * 298 / (4.00 * bar))
    (h₂ : V₂ = 1.00 * R0 * 298 / (1.00 * bar)) (hW₁ : W₁ = Delo (fun _ => 4.00 * bar) V₁ Vm)
    (hW₂ : W₂ = Delo (fun _ => 1.00 * bar) Vm V₂) :
    |Vm / L - 6.19| ≤ 0.005 ∧ |W₁ - -1490| ≤ 5 ∧ |W₂ - -1860| ≤ 5 ∧ |W₁ + W₂ - -3340| ≤ 5 := by
  rw [delo_stalen] at hW₁ hW₂
  subst h₁ hm h₂ hW₁ hW₂
  refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num [R0, bar, L]

example := dva_koraka _ _ _ _ _ rfl rfl rfl rfl rfl

/-- 4. Dela v dveh korakih je natanko 1,5-krat toliko kot v enem koraku (K = nRT).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#polovico-vec
besedilo: »Začetek in konec sta ista kot prej, dela pa je za polovico več.« -/
theorem polovico_vec (K : ℝ) : Delo (fun _ => 4) (K / 10) (K / 4) + Delo (fun _ => 1) (K / 4) (K / 1) =
    1.5 * Delo (fun _ => 1) (K / 10) (K / 1) := by
  rw [delo_korak, delo_korak, delo_korak] <;> norm_num; ring

/-- 4. Najboljši vmesni tlak. Oddano delo dveh korakov od p₁ do p₂ < p₁ z vmesnim p je največje natanko pri p = √(p₁p₂); razmerji tlakov
sta tedaj enaki. Za p₁ = 10, p₂ = 1 je to √10 ≈ 3,2 (na 0,05).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#najboljsi-vmesni-tlak
besedilo: »Ta je pri $\sqrt{10}\,\mathrm{bar} \approx 3{,}2\,\mathrm{bar}$, torej pri enakih **razmerjih** tlakov v obeh korakih.« -/
theorem najboljsi_vmesni (K p₁ p₂ p s : ℝ) (hK : 0 < K) (h₁ : 0 < p₁) (h₂ : 0 < p₂) (hp : 0 < p) (hs : s = √(p₁ * p₂)) :
    -(Delo (fun _ => p) (K / p₁) (K / p) + Delo (fun _ => p₂) (K / p) (K / p₂)) ≤
      -(Delo (fun _ => s) (K / p₁) (K / s) + Delo (fun _ => p₂) (K / s) (K / p₂)) ∧
    (-(Delo (fun _ => p) (K / p₁) (K / p) + Delo (fun _ => p₂) (K / p) (K / p₂)) =
      -(Delo (fun _ => s) (K / p₁) (K / s) + Delo (fun _ => p₂) (K / s) (K / p₂)) ↔ p = s) ∧
    p₁ / s = s / p₂ ∧ √(10 * 1) = √10 ∧ |√10 - 3.2| ≤ 0.05 := by
  have s0 : 0 < s := by rw [hs]; positivity
  have ss : s * s = p₁ * p₂ := by rw [hs]; exact Real.mul_self_sqrt (by positivity)
  have key : -(Delo (fun _ => s) (K / p₁) (K / s) + Delo (fun _ => p₂) (K / s) (K / p₂)) -
      -(Delo (fun _ => p) (K / p₁) (K / p) + Delo (fun _ => p₂) (K / p) (K / p₂)) = K * (p - s) ^ 2 / (p * p₁) := by
    rw [delo_korak _ _ _ h₁.ne' hp.ne', delo_korak _ _ _ hp.ne' h₂.ne', delo_korak _ _ _ h₁.ne' s0.ne',
      delo_korak _ _ _ s0.ne' h₂.ne']
    have e : p₂ = s * s / p₁ := by rw [ss]; field_simp
    rw [e]; field_simp; ring
  have h0 : 0 ≤ K * (p - s) ^ 2 / (p * p₁) := by positivity
  refine ⟨by linarith, ⟨fun h => ?_, fun h => by rw [h]⟩, ?_, by norm_num, ?_⟩
  · have : K * (p - s) ^ 2 / (p * p₁) = 0 := by linarith
    have : K * (p - s) ^ 2 = 0 := by
      rcases div_eq_zero_iff.1 this with h | h
      · exact h
      · exact absurd h (by positivity)
    have : (p - s) ^ 2 = 0 := (mul_eq_zero.1 this).resolve_left hK.ne'
    linarith [pow_eq_zero_iff (two_ne_zero) |>.1 this]
  · rw [div_eq_div_iff s0.ne' h₂.ne', ss]
  · have a : (3.15 : ℝ) ≤ √10 := Real.le_sqrt_of_sq_le (by norm_num)
    have b : √10 ≤ (3.25 : ℝ) := Real.sqrt_le_iff.2 ⟨by norm_num, by norm_num⟩
    rw [abs_le]; constructor <;> linarith

example := najboljsi_vmesni 1 10 1 4 _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl

/-! ## Razlaga 5: reverzibilno razširjanje -/

/-- 5. Reverzibilno izotermno delo: p_ex = p = nRT/V.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#reverzibilno-delo
besedilo: »$$W_\mathrm{rev} = -\int_{V_1}^{V_2}\frac{nRT}{V}\,\mathrm{d}V = -nRT\ln\frac{V_2}{V_1}$$« -/
theorem delo_rev (n R T V₁ V₂ : ℝ) (h₁ : 0 < V₁) (h₂ : 0 < V₂) :
    Delo (tlak n R T) V₁ V₂ = -∫ V in V₁..V₂, n * R * T / V ∧ Delo (tlak n R T) V₁ V₂ = -(n * R * T * Real.log (V₂ / V₁)) := by
  refine ⟨rfl, ?_⟩
  simp only [Delo, tlak, div_eq_mul_inv (n * R * T)]
  rw [intervalIntegral.integral_const_mul, integral_inv_of_pos h₁ h₂]

example := delo_rev 1 1 1 1 2 (by norm_num) (by norm_num)

/-- 5. Reverzibilno delo za argon, −5,70 kJ (na 5 J).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#reverzibilno-argon
besedilo: »Za naš argon je $W_\mathrm{rev} = -5{,}70\,\mathrm{kJ}$.« -/
theorem delo_rev_argon :
    |Delo (tlak 1.00 R0 298) (1.00 * R0 * 298 / (10.0 * bar)) (1.00 * R0 * 298 / (1.00 * bar)) - -5700| ≤ 5 := by
  rw [(delo_rev _ _ _ _ _ (by norm_num [R0, bar]) (by norm_num [R0, bar])).2,
    show (1.00 * R0 * 298 / (1.00 * bar) / (1.00 * R0 * 298 / (10.0 * bar)) : ℝ) = 10 by norm_num [R0, bar]]
  have := ln10
  rw [R0, abs_le]; constructor <;> linarith

/-- 5. Stopnice se zlijejo z izotermo: delo k korakov z enakimi razmerji tlakov, p_i = p₁(p₂/p₁)^(i/k), gre pri k → ∞ proti
−nRT ln(V₂/V₁) (K = nRT, V = K/p).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#stopnice-limita
besedilo: »Tedaj smemo pisati $p_\mathrm{ex} = p = nRT/V$, stopnice pa se zlijejo z izotermo:« -/
theorem stopnice_limita (K p₁ p₂ : ℝ) (hK : K ≠ 0) (h₁ : 0 < p₁) (h₂ : 0 < p₂) :
    Tendsto (fun k : ℕ => ∑ i ∈ Finset.range k, Delo (fun _ => p₁ * (p₂ / p₁) ^ (((i + 1 : ℕ) : ℝ) / k))
      (K / (p₁ * (p₂ / p₁) ^ ((i : ℝ) / k))) (K / (p₁ * (p₂ / p₁) ^ (((i + 1 : ℕ) : ℝ) / k)))) atTop
      (𝓝 (-(K * Real.log ((K / p₂) / (K / p₁))))) := by
  set r := p₂ / p₁ with hr
  have r0 : 0 < r := div_pos h₂ h₁
  have d : HasDerivAt (fun x : ℝ => r ^ x) (Real.log r) 0 := by
    simpa using (hasDerivAt_id (0 : ℝ)).const_rpow r0
  have t := (hasDerivAt_iff_tendsto_slope_zero.1 d)
  have u : Tendsto (fun k : ℕ => (k : ℝ)⁻¹) atTop (𝓝[≠] 0) := by
    refine tendsto_nhdsWithin_iff.2 ⟨tendsto_inv_atTop_nhds_zero_nat, ?_⟩
    filter_upwards [eventually_gt_atTop 0] with k hk
    exact inv_ne_zero (Nat.cast_ne_zero.2 hk.ne')
  have v := (t.comp u).const_mul K
  have e : -(K * Real.log ((K / p₂) / (K / p₁))) = K * Real.log r := by
    rw [show (K / p₂) / (K / p₁) = r⁻¹ by rw [hr]; field_simp, Real.log_inv]; ring
  rw [e]
  refine v.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with k hk
  have k0 : (k : ℝ) ≠ 0 := Nat.cast_ne_zero.2 hk.ne'
  have c : ∀ i ∈ Finset.range k, Delo (fun _ => p₁ * r ^ (((i + 1 : ℕ) : ℝ) / k)) (K / (p₁ * r ^ ((i : ℝ) / k)))
      (K / (p₁ * r ^ (((i + 1 : ℕ) : ℝ) / k))) = K * (r ^ (k : ℝ)⁻¹ - 1) := by
    intro i _
    rw [delo_korak _ _ _ (by positivity) (by positivity), mul_div_mul_left _ _ h₁.ne', ← Real.rpow_sub r0,
      show ((i + 1 : ℕ) : ℝ) / k - (i : ℝ) / k = (k : ℝ)⁻¹ by push_cast; field_simp; ring]
    ring
  rw [Finset.sum_congr rfl c, Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  simp
  ring

example := stopnice_limita 1 10 1 (by norm_num) (by norm_num) (by norm_num)

/-- 5. Izrek o največjem delu: bat gre navzven le pri p_ex ≤ p, zato je oddano delo največ nRT ln(V₂/V₁).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#najvecje-delo
besedilo: »seštejemo po poti in dobimo $-W \le nRT\ln(V_2/V_1)$.« -/
theorem najvecje_delo (pz : ℝ → ℝ) (n R T V₁ V₂ : ℝ) (h₁ : 0 < V₁) (h : V₁ ≤ V₂) (hi : IntervalIntegrable pz volume V₁ V₂)
    (hp : ∀ V ∈ Set.Icc V₁ V₂, pz V ≤ tlak n R T V) : -Delo pz V₁ V₂ ≤ n * R * T * Real.log (V₂ / V₁) := by
  have e := (delo_rev n R T V₁ V₂ h₁ (h₁.trans_le h)).2
  have m := intervalIntegral.integral_mono_on h hi ((tlak_zvezen n R T h₁).intervalIntegrable_of_Icc h) hp
  rw [Delo] at e ⊢; linarith

example := najvecje_delo (fun _ => 0) 1 1 1 1 2 (by norm_num) (by norm_num) (by simp)
  (fun V hV => by have : (0 : ℝ) < V := lt_of_lt_of_le one_pos hV.1; unfold tlak; positivity)

/-- 5. Enakost: pri zveznem p_ex ≤ p je oddano delo največje natanko tedaj, ko je p_ex = p na vsej poti.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#najvecje-delo-enakost
besedilo: »Enakost velja le pri $p_\mathrm{ex} = p$.« -/
theorem najvecje_delo_enakost (pz : ℝ → ℝ) (n R T V₁ V₂ : ℝ) (h₁ : 0 < V₁) (h : V₁ < V₂) (hc : ContinuousOn pz (Set.Icc V₁ V₂))
    (hp : ∀ V ∈ Set.Icc V₁ V₂, pz V ≤ tlak n R T V) :
    -Delo pz V₁ V₂ = n * R * T * Real.log (V₂ / V₁) ↔ ∀ V ∈ Set.Icc V₁ V₂, pz V = tlak n R T V := by
  have e := (delo_rev n R T V₁ V₂ h₁ (h₁.trans h)).2
  constructor
  · intro q V hV
    by_contra hne
    have := intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt h hc (tlak_zvezen n R T h₁)
      (fun x hx => hp x (Set.Ioc_subset_Icc_self hx)) ⟨V, hV, lt_of_le_of_ne (hp V hV) hne⟩
    rw [Delo] at e q; linarith
  · intro q
    have : Delo pz V₁ V₂ = Delo (tlak n R T) V₁ V₂ := by
      rw [Delo, Delo, intervalIntegral.integral_congr fun x hx => q x (by rwa [Set.uIcc_of_le h.le] at hx)]
    rw [this, e, neg_neg]

example := najvecje_delo_enakost (tlak 1 1 1) 1 1 1 1 2 (by norm_num) (by norm_num) (tlak_zvezen 1 1 1 one_pos) (fun _ _ => le_rfl)

/-- Sprememba notranje energije idealnega plina: iz C_V = (1/n) dU/dT in stalne C_V sledi ΔU = n C_V ΔT za vsaki temperaturi (torej za
vsako spremembo, saj je U funkcija same temperature).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#notranja-energija-plina
besedilo: »$$\Delta U = nC_V\,\Delta T$$« -/
theorem dU_plin (U : ℝ → ℝ) (n CV T₁ T₂ : ℝ) (hU : KapV U n CV) (h₁ : 0 < T₁) (h₂ : 0 < T₂) : U T₂ - U T₁ = n * CV * (T₂ - T₁) := by
  rw [← intervalIntegral.integral_eq_sub_of_hasDerivAt (f' := fun _ => n * CV)
    (fun x hx => hU x (lt_of_lt_of_le (lt_min h₁ h₂) hx.1)) (by simp), intervalIntegral.integral_const, smul_eq_mul, mul_comm]

example := dU_plin _ 1 2 3 4 (kap_lin 1 2) (by norm_num) (by norm_num)

/-- Premisli: razširjanje v vakuum v izolirani posodi. Dela in toplote ni, energija in temperatura se ohranita, čeprav tlak pade na polovico
(prostornina se podvoji).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#vakuum
besedilo: »Nič dela, ker je $p_\mathrm{ex} = 0$. Tudi toplote ni, zato se energija plina ne spremeni in idealni plin ohrani temperaturo.« -/
theorem vakuum (U : ℝ → ℝ) (n R CV T₁ T₂ V₁ V₂ Q : ℝ) (hn : 0 < n) (hC : 0 < CV) (hR : 0 < R) (hU : KapV U n CV) (h₁ : 0 < T₁)
    (h₂ : 0 < T₂) (hV : 0 < V₁) (hV₂ : 0 < V₂) (hp : tlak n R T₂ V₂ = tlak n R T₁ V₁ / 2) (hQ : Q = 0)
    (h : Prvi (U T₂ - U T₁) Q (Delo (fun _ => 0) V₁ V₂)) :
    Delo (fun _ => 0) V₁ V₂ = 0 ∧ U T₂ = U T₁ ∧ T₂ = T₁ ∧ V₂ = 2 * V₁ := by
  have w : Delo (fun _ => 0) V₁ V₂ = 0 := by simp [Delo]
  rw [Prvi, w, hQ] at h
  have e : T₂ = T₁ := by
    rw [dU_plin U n CV T₁ T₂ hU h₁ h₂] at h
    have := (mul_eq_zero.1 (by linarith : n * CV * (T₂ - T₁) = 0)).resolve_left (by positivity)
    linarith
  refine ⟨w, by linarith, e, ?_⟩
  rw [e, tlak, tlak] at hp
  field_simp at hp
  linarith

example := vakuum _ 1 1 1 1 1 1 2 0 (by norm_num) (by norm_num) (by norm_num) (kap_lin 1 1) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num [tlak]) rfl (by norm_num [Prvi, Delo])

/-! ## Razlaga 6 do 8: prvi zakon in idealni plin -/

/-- 6. Tri poti med istima stanjema dajo različna dela; zato ni funkcije stanja F, katere razlika bi bila delo za vsak zunanji tlak
(že pri pozitivnih prostorninah).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#delo-ni-funkcija-stanja
besedilo: »Naše tri poti povezujejo isti stanji, dela pa so $-2{,}23$; $-3{,}34$ in $-5{,}70\,\mathrm{kJ}$: **delo ni funkcija stanja**.« -/
theorem delo_ni_funkcija_stanja (K : ℝ) (hK : 0 < K) :
    Delo (fun _ => 1) (K / 10) (K / 1) ≠ Delo (fun _ => 4) (K / 10) (K / 4) + Delo (fun _ => 1) (K / 4) (K / 1) ∧
    Delo (tlak 1 K 1) (K / 10) (K / 1) < Delo (fun _ => 4) (K / 10) (K / 4) + Delo (fun _ => 1) (K / 4) (K / 1) ∧
    ¬∃ F : ℝ → ℝ, ∀ (pz : ℝ → ℝ) (V₁ V₂ : ℝ), Continuous pz → 0 < V₁ → 0 < V₂ → Delo pz V₁ V₂ = F V₂ - F V₁ := by
  refine ⟨?_, ?_, ?_⟩
  · rw [delo_korak, delo_korak, delo_korak] <;> norm_num
    intro h; linarith
  · rw [(delo_rev _ _ _ _ _ (by positivity) (by positivity)).2, delo_korak _ _ _ (by norm_num) (by norm_num),
      delo_korak _ _ _ (by norm_num) (by norm_num), show K / 1 / (K / 10) = 10 by field_simp]
    have := ln10
    nlinarith
  · rintro ⟨F, hF⟩
    have a := hF (fun _ => 1) 1 2 continuous_const one_pos two_pos
    have b := hF (fun _ => 0) 1 2 continuous_const one_pos two_pos
    rw [delo_stalen] at a b
    linarith

example := delo_ni_funkcija_stanja 1 (by norm_num)

/-- 7. V izoliranem sistemu (Q = 0, W = 0) je ΔU = 0.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#izoliran-sistem
besedilo: »V izoliranem sistemu je $\Delta U = 0$.« -/
theorem izoliran (dU Q W : ℝ) (h : Prvi dU Q W) (hQ : Q = 0) (hW : W = 0) : dU = 0 := by rw [h, hQ, hW, add_zero]

example := izoliran 0 0 0 (by norm_num [Prvi]) rfl rfl

/-- 7. Starejši zapis: W' = −W je delo, ki ga sistem odda.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#stari-zapis
besedilo: »V starejših virih najdeš $\Delta U = Q - W$; tam je $W$ delo, ki ga sistem odda.« -/
theorem stari_zapis (dU Q W W' : ℝ) (h : W' = -W) : Prvi dU Q W ↔ dU = Q - W' := by rw [h, sub_neg_eq_add]; rfl

example := stari_zapis 1 3 (-2) 2 (by norm_num)

/-- 8. Izotermna sprememba idealnega plina: ΔU = 0 in Q = −W; pri reverzibilni je Q = nRT ln(V₂/V₁).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#izotermna-sprememba
besedilo: »Pri izotermni spremembi je torej $\Delta U = 0$ in $Q = -W$: argon je delo plačal s toploto iz kopeli.« -/
theorem izotermna (U : ℝ → ℝ) (T₁ T₂ Q W : ℝ) (hT : T₂ = T₁) (h : Prvi (U T₂ - U T₁) Q W) : U T₂ - U T₁ = 0 ∧ Q = -W := by
  rw [hT, Prvi, sub_self] at h; rw [hT]; exact ⟨sub_self _, by linarith⟩

example := izotermna id 5 5 3 (-3) rfl (by norm_num [Prvi])

/-! ## Entalpija -/

/-- Entalpija: pri stalnem tlaku p = p_ex in samo prostorninskem delu je ΔH = ΔU + pΔV = Q_p.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#entalpija-toplota
besedilo: »Pri stalnem tlaku je $\Delta H = \Delta U + p\Delta V$. Vstavimo $\Delta U = Q_p - p\Delta V$ in ostane $\Delta H = Q_p$.« -/
theorem entalpija (U₁ U₂ p V₁ V₂ Qp : ℝ) (h : Prvi (U₂ - U₁) Qp (Delo (fun _ => p) V₁ V₂)) :
    Ent U₂ p V₂ - Ent U₁ p V₁ = (U₂ - U₁) + p * (V₂ - V₁) ∧ U₂ - U₁ = Qp - p * (V₂ - V₁) ∧ Ent U₂ p V₂ - Ent U₁ p V₁ = Qp := by
  rw [Prvi, delo_stalen] at h
  unfold Ent
  exact ⟨by ring, by linarith, by linarith⟩

example := entalpija 0 3 1 1 2 4 (by rw [delo_stalen]; norm_num [Prvi])

/-- Stalna prostornina: dela ni, ΔU = Q_V.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#stalna-prostornina
besedilo: »Pri stalni prostornini je $W = 0$, zato je $\Delta U = Q_V$. Zaprta posoda izmeri $\Delta U$, odprta čaša $\Delta H$.« -/
theorem stalna_prostornina (pz : ℝ → ℝ) (dU QV V : ℝ) (h : Prvi dU QV (Delo pz V V)) : Delo pz V V = 0 ∧ dU = QV := by
  have w : Delo pz V V = 0 := by simp [Delo]
  rw [w] at h; exact ⟨w, by rw [h, add_zero]⟩

example := stalna_prostornina (fun _ => 5) 3 3 1 (by simp [Prvi, Delo])

/-- Zveza ΔH = ΔU + Δn_g RT: plini so idealni, prostornini kondenziranih faz zanemarimo (V je prostornina plina), temperatura je ista.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#entalpija-in-notranja-energija
besedilo: »$$\Delta H = \Delta U + \Delta n_\mathrm{g}RT$$« -/
theorem dH_dU (U₁ U₂ p₁ p₂ V₁ V₂ n₁ n₂ R T : ℝ) (h₁ : p₁ * V₁ = n₁ * R * T) (h₂ : p₂ * V₂ = n₂ * R * T) :
    Ent U₂ p₂ V₂ - Ent U₁ p₁ V₁ = (U₂ - U₁) + (n₂ - n₁) * R * T := by unfold Ent; rw [h₁, h₂]; ring

example := dH_dU 0 1 1 1 1 2 1 2 1 1 (by norm_num) (by norm_num)

/-- Mayerjeva zveza: H(T) = U(T) + nRT, C_V in C_p sta odvoda U in H po T, deljena z n.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#mayer
besedilo: »Odvajamo po $T$, delimo z $n$ in dobimo **Mayerjevo zvezo** $C_p - C_V = R$.« -/
theorem mayer (U : ℝ → ℝ) (n R CV Cp T : ℝ) (hn : n ≠ 0) (hU : HasDerivAt U (n * CV) T)
    (hH : HasDerivAt (fun t => U t + n * R * t) (n * Cp) T) : Cp - CV = R := by
  have h : HasDerivAt (fun t => U t + n * R * t) (n * CV + n * R) T := by
    have k := hU.add ((hasDerivAt_id' T).const_mul (n * R))
    rw [mul_one] at k; exact k
  have e := hH.unique h
  have := mul_left_cancel₀ hn (by linarith : n * Cp = n * (CV + R))
  linarith

example := mayer (fun t => 1 * 2 * t) 1 1 2 3 1 (by norm_num) (kap_lin 1 2 1 one_pos)
  (by convert (hasDerivAt_id (1 : ℝ)).const_mul (1 * 3 : ℝ) using 1 <;> [(ext t; simp; ring); norm_num])

/-- Entalpija idealnega plina se pri vsaki spremembi spremeni za n C_p ΔT (H = U + nRT, C_p = C_V + R).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#entalpija-plina
besedilo: »V vseh štirih vrsticah je $\Delta U = nC_V\Delta T$ in $\Delta H = nC_p\Delta T$.« -/
theorem dH_plin (U : ℝ → ℝ) (n R CV Cp T₁ T₂ p₁ p₂ V₁ V₂ : ℝ) (hU : KapV U n CV) (hm : Cp - CV = R) (h₁ : 0 < T₁) (h₂ : 0 < T₂)
    (e₁ : p₁ * V₁ = n * R * T₁) (e₂ : p₂ * V₂ = n * R * T₂) :
    U T₂ - U T₁ = n * CV * (T₂ - T₁) ∧ Ent (U T₂) p₂ V₂ - Ent (U T₁) p₁ V₁ = n * Cp * (T₂ - T₁) := by
  have := dU_plin U n CV T₁ T₂ hU h₁ h₂
  refine ⟨this, ?_⟩
  unfold Ent; rw [e₁, e₂, ← hm]; linear_combination this

example := dH_plin _ 1 1 2 3 1 2 1 1 1 2 (kap_lin 1 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Adiabatna sprememba -/

/-- Adiabatno je ΔU = W; plin, ki pri tem odda delo (W < 0), se ohladi.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#adiabatna-ohladitev
besedilo: »Vse delo se zato pozna na notranji energiji: $\Delta U = W$. Plin, ki se adiabatno razširja in oddaja delo, se ohlaja.« -/
theorem adiabatna (U : ℝ → ℝ) (n CV T₁ T₂ Q W : ℝ) (hn : 0 < n) (hC : 0 < CV) (hU : KapV U n CV) (h₁ : 0 < T₁) (h₂ : 0 < T₂)
    (hQ : Q = 0) (h : Prvi (U T₂ - U T₁) Q W) : U T₂ - U T₁ = W ∧ W = n * CV * (T₂ - T₁) ∧ (W < 0 → T₂ < T₁) := by
  rw [Prvi, hQ, zero_add] at h
  have e := dU_plin U n CV T₁ T₂ hU h₁ h₂
  refine ⟨h, by linarith, fun hw => ?_⟩
  by_contra hc
  have := mul_nonneg (mul_pos hn hC).le (sub_nonneg.2 (not_lt.1 hc))
  linarith

example := (adiabatna _ 1 1 2 1 0 (-1) (by norm_num) (by norm_num) (kap_lin 1 1) (by norm_num) (by norm_num) rfl
  (by norm_num [Prvi])).2.2 (by norm_num)

/-- Diferencialna oblika: na reverzibilni adiabati je dU = δW = −(nRT/V) dV, zato n C_V T' = −nRT/V in (dT/T)/dV = −(R/C_V)/V.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#adiabata-diferencial
besedilo: »Iz $\mathrm{d}U = \delta W$ sledi $nC_V\,\mathrm{d}T = -\frac{nRT}{V}\,\mathrm{d}V$. Ločimo spremenljivki: $\frac{\mathrm{d}T}{T} = -\frac{R}{C_V}\frac{\mathrm{d}V}{V}$.« -/
theorem adiabata_dif (U T : ℝ → ℝ) (n R CV V T' : ℝ) (hn : n ≠ 0) (hC : CV ≠ 0) (hU : KapV U n CV) (hT0 : 0 < T V)
    (hT : HasDerivAt T T' V) (hW : HasDerivAt (fun v => U (T v)) (-tlak n R (T V) V) V) :
    n * CV * T' = -(n * R * T V / V) ∧ T' / T V = -(R / CV) * (1 / V) := by
  have e : n * CV * T' = -(n * R * T V / V) := ((hU (T V) hT0).comp V hT).unique hW
  refine ⟨e, ?_⟩
  have : T' = -(n * R * T V / V) / (n * CV) := by rw [← e]; field_simp
  rw [this]
  have := hT0.ne'
  rcases eq_or_ne V 0 with rfl | h0
  · simp
  · field_simp

example := adiabata_dif (fun T => 1 * 1 * T) (fun v => v⁻¹) 1 1 1 1 (-((1 : ℝ) ^ 2)⁻¹) one_ne_zero one_ne_zero (kap_lin 1 1) (by norm_num)
  (hasDerivAt_inv one_ne_zero) (by convert hasDerivAt_inv (one_ne_zero (α := ℝ)) using 1 <;> [(ext v; ring); norm_num [tlak]])

/-- Reverzibilna adiabata idealnega plina s stalno C_V: iz ln T + (γ−1) ln V = konst. sledi, da je T V^(γ−1) na vsej poti V ∈ [a, b] enak;
γ = C_p/C_V, C_p = C_V + R. (Stiskanje je ista pot v obratni smeri.)
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#adiabata-tv
besedilo: »Ker je $R/C_V = \gamma - 1$, integral da $\ln T + (\gamma-1)\ln V = \text{konst.}$« -/
theorem adiabata_TV (U T T' : ℝ → ℝ) (n R CV γ a b : ℝ) (hn : n ≠ 0) (hC : CV ≠ 0) (hγ : γ = (CV + R) / CV) (hU : KapV U n CV)
    (ha : 0 < a) (hT0 : ∀ V ∈ Set.Icc a b, 0 < T V) (hT : ∀ V ∈ Set.Icc a b, HasDerivAt T (T' V) V)
    (hW : ∀ V ∈ Set.Icc a b, HasDerivAt (fun v => U (T v)) (-tlak n R (T V) V) V) :
    R / CV = γ - 1 ∧ (∀ V ∈ Set.Icc a b, Real.log (T V) + (γ - 1) * Real.log V = Real.log (T a) + (γ - 1) * Real.log a) ∧
      ∀ V ∈ Set.Icc a b, T V * V ^ (γ - 1) = T a * a ^ (γ - 1) := by
  have g : R / CV = γ - 1 := by rw [hγ]; field_simp; ring
  have d : ∀ V ∈ Set.Icc a b, HasDerivAt (fun v => Real.log (T v) + (γ - 1) * Real.log v) 0 V := by
    intro V hV
    have v0 : 0 < V := lt_of_lt_of_le ha hV.1
    have e := (adiabata_dif U T n R CV V (T' V) hn hC hU (hT0 V hV) (hT V hV) (hW V hV)).2
    convert ((hT V hV).log (hT0 V hV).ne').add ((Real.hasDerivAt_log v0.ne').const_mul (γ - 1)) using 1
    rw [e, g]; ring
  have c := constant_of_has_deriv_right_zero (f := fun v => Real.log (T v) + (γ - 1) * Real.log v)
    (fun V hV => (d V hV).continuousAt.continuousWithinAt) fun V hV => (d V (Set.Ico_subset_Icc_self hV)).hasDerivWithinAt
  refine ⟨g, c, fun V hV => ?_⟩
  have v0 : 0 < V := lt_of_lt_of_le ha hV.1
  have tV := hT0 V hV
  have ta := hT0 a ⟨le_rfl, hV.1.trans hV.2⟩
  refine Real.log_injOn_pos (Set.mem_Ioi.2 (by positivity)) (Set.mem_Ioi.2 (by positivity)) ?_
  rw [Real.log_mul tV.ne' (by positivity), Real.log_mul ta.ne' (by positivity), Real.log_rpow v0, Real.log_rpow ha]
  exact c V hV

example := adiabata_TV (fun T => 1 * 1 * T) (fun v => v⁻¹) (fun v => -(v ^ 2)⁻¹) 1 1 1 2 1 2 one_ne_zero one_ne_zero (by norm_num)
  (kap_lin 1 1) one_pos (fun V hV => inv_pos.2 (lt_of_lt_of_le one_pos hV.1))
  (fun V hV => hasDerivAt_inv (lt_of_lt_of_le one_pos hV.1).ne') (fun V hV => by
    have v0 : V ≠ 0 := (lt_of_lt_of_le one_pos hV.1).ne'
    convert hasDerivAt_inv v0 using 1
    · ext v; ring
    · rw [tlak]; field_simp)

/-- Druga oblika adiabate: iz T V^(γ−1) = konst. in pV = nRT sledi p V^γ = konst.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#adiabata-pv
besedilo: »$$TV^{\gamma-1} = \text{konst.} \qquad pV^{\gamma} = \text{konst.}$$« -/
theorem adiabata_pV (n R γ p₁ p₂ V₁ V₂ T₁ T₂ : ℝ) (v₁ : 0 < V₁) (v₂ : 0 < V₂) (e₁ : p₁ * V₁ = n * R * T₁)
    (e₂ : p₂ * V₂ = n * R * T₂) (h : T₁ * V₁ ^ (γ - 1) = T₂ * V₂ ^ (γ - 1)) : p₁ * V₁ ^ γ = p₂ * V₂ ^ γ := by
  have k : ∀ V : ℝ, 0 < V → V ^ γ = V ^ (γ - 1) * V := fun V hV => by rw [← Real.rpow_add_one hV.ne', sub_add_cancel]
  rw [k V₁ v₁, k V₂ v₂]
  linear_combination V₁ ^ (γ - 1) * e₁ - V₂ ^ (γ - 1) * e₂ + n * R * h

example := adiabata_pV 1 1 2 4 1 1 2 4 2 one_pos two_pos (by norm_num) (by norm_num) (by norm_num)

/-- Tretja oblika: iz T V^(γ−1) = konst. z V = nRT/p sledi T₂ = T₁ (p₂/p₁)^(R/C_p).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#adiabata-tp
besedilo: »$$T_2 = T_1\left(\frac{p_2}{p_1}\right)^{R/C_p}$$« -/
theorem adiabata_Tp (n R CV Cp γ p₁ p₂ V₁ V₂ T₁ T₂ : ℝ) (hn : 0 < n) (hR : 0 < R) (hC : 0 < CV) (hm : Cp - CV = R) (hγ : γ = Cp / CV)
    (p1 : 0 < p₁) (p2 : 0 < p₂) (t₁ : 0 < T₁) (t₂ : 0 < T₂) (e₁ : V₁ = n * R * T₁ / p₁) (e₂ : V₂ = n * R * T₂ / p₂)
    (h : T₁ * V₁ ^ (γ - 1) = T₂ * V₂ ^ (γ - 1)) : T₂ = T₁ * (p₂ / p₁) ^ (R / Cp) := by
  have cp : Cp = CV + R := by linarith
  have cp0 : 0 < Cp := by linarith
  have v₁ : 0 < V₁ := by rw [e₁]; positivity
  have v₂ : 0 < V₂ := by rw [e₂]; positivity
  have l := congrArg Real.log h
  rw [Real.log_mul t₁.ne' (by positivity), Real.log_mul t₂.ne' (by positivity), Real.log_rpow v₁, Real.log_rpow v₂, e₁, e₂,
    Real.log_div (by positivity) p1.ne', Real.log_div (by positivity) p2.ne', Real.log_mul (by positivity) t₁.ne',
    Real.log_mul (by positivity) t₂.ne', hγ, cp] at l
  refine Real.log_injOn_pos (Set.mem_Ioi.2 t₂) (Set.mem_Ioi.2 (by positivity)) ?_
  rw [Real.log_mul t₁.ne' (by positivity), Real.log_rpow (by positivity), Real.log_div p2.ne' p1.ne', cp]
  have : CV + R ≠ 0 := by positivity
  field_simp at l ⊢
  linear_combination -l

example := adiabata_Tp 1 1 1 2 2 4 1 1 2 4 2 one_pos one_pos one_pos (by norm_num) (by norm_num) (by norm_num) one_pos (by norm_num)
  two_pos (by norm_num) (by norm_num) (by norm_num)

/-- Ireverzibilna adiabata pri stalnem p_ex: ostane energijska bilanca.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#ireverzibilna-bilanca
besedilo: »Ostane bilanca $nC_V(T_2 - T_1) = -p_\mathrm{ex}(V_2 - V_1)$.« -/
theorem bilanca (U : ℝ → ℝ) (n CV T₁ T₂ V₁ V₂ pe Q : ℝ) (hU : KapV U n CV) (h₁ : 0 < T₁) (h₂ : 0 < T₂) (hQ : Q = 0)
    (h : Prvi (U T₂ - U T₁) Q (Delo (fun _ => pe) V₁ V₂)) : n * CV * (T₂ - T₁) = -pe * (V₂ - V₁) := by
  rw [Prvi, hQ, delo_stalen, dU_plin U n CV T₁ T₂ hU h₁ h₂] at h; linarith

example := bilanca _ 1 1 2 1 1 2 1 0 (kap_lin 1 1) two_pos one_pos rfl (by rw [delo_stalen]; norm_num [Prvi])

/-- Končna temperatura adiabatnega razširjanja proti stalnemu tlaku p₂: T₂ = T₁ (1 + (R/C_p)(p₂/p₁ − 1)).
pomozno -/
theorem T_irev (n R CV T₁ T₂ p₁ p₂ V₁ V₂ : ℝ) (hn : 0 < n) (hR : 0 < R) (hC : 0 < CV) (p1 : 0 < p₁)
    (e₁ : p₁ * V₁ = n * R * T₁) (e₂ : p₂ * V₂ = n * R * T₂) (h : n * CV * (T₂ - T₁) = -p₂ * (V₂ - V₁)) :
    T₂ = T₁ * (1 + R / (CV + R) * (p₂ / p₁ - 1)) := by
  have v : V₁ = n * R * T₁ / p₁ := by rw [eq_div_iff p1.ne']; linarith
  have k : n * ((CV + R) * T₂) = n * (T₁ * (CV + R * (p₂ / p₁))) := by
    have : p₂ * V₁ = n * R * T₁ * (p₂ / p₁) := by rw [v]; field_simp
    linear_combination h - e₂ + this
  have k' := mul_left_cancel₀ hn.ne' k
  have : CV + R ≠ 0 := by positivity
  field_simp at k' ⊢
  linear_combination k'

/-- Razlaga pri »Preveri se« in druga pogosta napaka: pri istem p₁ > p₂ je končna temperatura ireverzibilne adiabate višja od
reverzibilne, plin odda manj dela; v obeh primerih se ohladi.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#ireverzibilna-toplejsa
besedilo: »Proti stalnemu nizkemu tlaku plin odda manj dela, zato se manj ohladi (v Primeru 3 na $231\,\mathrm{K}$ namesto na $189\,\mathrm{K}$).« -/
theorem irev_toplejsa (n R CV T₁ T₂ p₁ p₂ V₁ V₂ : ℝ) (hn : 0 < n) (hR : 0 < R) (hC : 0 < CV) (t₁ : 0 < T₁) (p2 : 0 < p₂) (hp : p₂ < p₁)
    (e₁ : p₁ * V₁ = n * R * T₁) (e₂ : p₂ * V₂ = n * R * T₂) (h : n * CV * (T₂ - T₁) = -p₂ * (V₂ - V₁)) :
    T₁ * (p₂ / p₁) ^ (R / (CV + R)) < T₂ ∧ T₂ < T₁ ∧
      -(n * CV * (T₂ - T₁)) < -(n * CV * (T₁ * (p₂ / p₁) ^ (R / (CV + R)) - T₁)) := by
  have p1 := p2.trans hp
  have e := T_irev n R CV T₁ T₂ p₁ p₂ V₁ V₂ hn hR hC p1 e₁ e₂ h
  have r0 : 0 < p₂ / p₁ := div_pos p2 p1
  have r1 : p₂ / p₁ < 1 := (div_lt_one p1).2 hp
  have q0 : 0 < R / (CV + R) := by positivity
  have q1 : R / (CV + R) < 1 := (div_lt_one (by positivity)).2 (by linarith)
  have b := rpow_one_add_lt_one_add_mul_self (s := p₂ / p₁ - 1) (by linarith) (by linarith) q0 q1
  rw [add_sub_cancel] at b
  have a : T₁ * (p₂ / p₁) ^ (R / (CV + R)) < T₂ := by rw [e]; exact mul_lt_mul_of_pos_left b t₁
  refine ⟨a, ?_, ?_⟩
  · rw [e]; nlinarith [mul_pos t₁ (mul_pos q0 (sub_pos.2 r1))]
  · have := mul_lt_mul_of_pos_left a (mul_pos hn hC)
    linarith

example := irev_toplejsa 1 1 1 4 3 2 1 2 3 one_pos one_pos one_pos (by norm_num) one_pos (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Premisli pri risbi: reverzibilna adiabata argona (C_V = 3/2 R) z 298 K, 10 bar na 1 bar da 119 K (na 0,5 K) in 9,86 L (na 0,005 L);
prostornina je manjša kot pri izotermi, 24,8 L.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#adiabata-argon
besedilo: »Pri adiabati te toplote ni, plin se ohladi na $119\,\mathrm{K}$, hladnejši plin pa ima pri istem tlaku manjšo prostornino ($V = nRT/p$).« -/
theorem adiabata_argon (T₂ V₂ : ℝ) (hT : T₂ = 298 * (1.00 / 10.0 : ℝ) ^ (R0 / (3 / 2 * R0 + R0)))
    (hV : V₂ = 1.00 * R0 * T₂ / (1.00 * bar)) :
    |T₂ - 119| ≤ 0.5 ∧ |V₂ / L - 9.86| ≤ 0.005 ∧ V₂ < 1.00 * R0 * 298 / (1.00 * bar) := by
  rw [show (R0 / (3 / 2 * R0 + R0) : ℝ) = 2 / 5 by norm_num [R0], show (1.00 / 10.0 : ℝ) = 0.1 by norm_num] at hT
  have := pot25
  have a : 118.6 ≤ T₂ ∧ T₂ ≤ 118.65 := by constructor <;> linarith
  have b : 298 * 0.3981 ≤ T₂ ∧ T₂ ≤ 298 * 0.39811 := by constructor <;> linarith
  refine ⟨abs_le.2 ⟨by linarith, by linarith⟩, ?_, ?_⟩
  · rw [hV, abs_le]; norm_num [R0, bar, L]; constructor <;> linarith
  · rw [hV]; norm_num [R0, bar]; linarith

example := adiabata_argon _ _ rfl rfl

/-- Splošno: hladnejši plin ima pri istem tlaku manjšo prostornino.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#adiabata-pod-izotermo
besedilo: »Pri izotermi kopel sproti vrača energijo, ki jo plin odda kot delo.« -/
theorem manjsa_prostornina (U : ℝ → ℝ) (n R p T₁ T₂ Q W : ℝ) (hn : 0 < n) (hR : 0 < R) (hp : 0 < p) (hT : T₂ < T₁)
    (h : Prvi (U T₁ - U T₁) Q W) (hW : W < 0) : Q = -W ∧ 0 < Q ∧ n * R * T₂ / p < n * R * T₁ / p := by
  rw [Prvi, sub_self] at h
  exact ⟨by linarith, by linarith, by gcongr⟩

example := manjsa_prostornina id 1 1 1 2 1 1 (-1) one_pos one_pos one_pos (by norm_num) (by norm_num [Prvi]) (by norm_num)

/-! ## Pregled sprememb -/

/-- Pregled, izohorna vrstica.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#pregled-izohorna
besedilo: »| izohorna | $0$ | $nC_V\Delta T$ |« -/
theorem pregled_izohorna (U pz : ℝ → ℝ) (n CV T₁ T₂ V Q : ℝ) (hU : KapV U n CV) (h₁ : 0 < T₁) (h₂ : 0 < T₂)
    (h : Prvi (U T₂ - U T₁) Q (Delo pz V V)) : Delo pz V V = 0 ∧ Q = n * CV * (T₂ - T₁) := by
  have k := stalna_prostornina pz _ Q V h
  exact ⟨k.1, by rw [← k.2, dU_plin U n CV T₁ T₂ hU h₁ h₂]⟩

example := pregled_izohorna _ (fun _ => 1) 1 1 1 2 1 1 (kap_lin 1 1) one_pos two_pos (by norm_num [Prvi, Delo])

/-- Pregled, izobarna vrstica (p = p_ex, idealni plin, C_p = C_V + R).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#pregled-izobarna
besedilo: »| izobarna | $-p\Delta V$ | $nC_p\Delta T$ |« -/
theorem pregled_izobarna (U : ℝ → ℝ) (n R CV Cp T₁ T₂ p V₁ V₂ Q : ℝ) (hU : KapV U n CV) (hm : Cp - CV = R) (h₁ : 0 < T₁)
    (h₂ : 0 < T₂) (e₁ : p * V₁ = n * R * T₁) (e₂ : p * V₂ = n * R * T₂) (h : Prvi (U T₂ - U T₁) Q (Delo (fun _ => p) V₁ V₂)) :
    Delo (fun _ => p) V₁ V₂ = -(p * (V₂ - V₁)) ∧ Q = n * Cp * (T₂ - T₁) := by
  exact ⟨delo_stalen _ _ _, by rw [← (entalpija _ _ p V₁ V₂ Q h).2.2, (dH_plin U n R CV Cp T₁ T₂ p p V₁ V₂ hU hm h₁ h₂ e₁ e₂).2]⟩

example := pregled_izobarna _ 1 1 1 2 1 2 1 1 2 2 (kap_lin 1 1) (by norm_num) one_pos two_pos (by norm_num) (by norm_num)
  (by rw [delo_stalen]; norm_num [Prvi])

/-- Pregled, izotermna vrstica (reverzibilno).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#pregled-izotermna
besedilo: »| izotermna | $-nRT\ln\frac{V_2}{V_1}$ | $nRT\ln\frac{V_2}{V_1}$ |« -/
theorem pregled_izotermna (U : ℝ → ℝ) (n R T V₁ V₂ Q : ℝ) (h₁ : 0 < V₁) (h₂ : 0 < V₂)
    (h : Prvi (U T - U T) Q (Delo (tlak n R T) V₁ V₂)) :
    Delo (tlak n R T) V₁ V₂ = -(n * R * T * Real.log (V₂ / V₁)) ∧ Q = n * R * T * Real.log (V₂ / V₁) := by
  have e := (delo_rev n R T V₁ V₂ h₁ h₂).2
  exact ⟨e, by rw [(izotermna U T T Q _ rfl h).2, e, neg_neg]⟩

example := pregled_izotermna id 1 1 1 1 2 _ one_pos two_pos (by rw [Prvi, sub_self]; exact (neg_add_cancel _).symm)

/-- Pregled, adiabatna vrstica.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#pregled-adiabatna
besedilo: »| adiabatna | $nC_V\Delta T$ | $0$ |« -/
theorem pregled_adiabatna (U : ℝ → ℝ) (n CV T₁ T₂ W : ℝ) (hU : KapV U n CV) (h₁ : 0 < T₁) (h₂ : 0 < T₂)
    (h : Prvi (U T₂ - U T₁) 0 W) : W = n * CV * (T₂ - T₁) := by
  rw [Prvi, zero_add] at h; rw [← h, dU_plin U n CV T₁ T₂ hU h₁ h₂]

example := pregled_adiabatna _ 1 1 2 1 (-1) (kap_lin 1 1) two_pos one_pos (by norm_num [Prvi])

/-! ## Rešeni primeri -/

/-- Primer 1, koraka 1 in 2: delo −120 J in ΔU = −2420 J.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#primer1-notranja-energija
besedilo: »Prvi zakon: $\Delta U = -2300\,\mathrm{J} - 120\,\mathrm{J} = -2420\,\mathrm{J}$.« -/
theorem primer1_U (dU V : ℝ) (h : Prvi dU (-2300) (Delo (fun _ => 1.00 * 10 ^ 5) V (V + 1.20 * 10 ^ (-3 : ℤ)))) :
    Delo (fun _ => 1.00 * 10 ^ 5) V (V + 1.20 * 10 ^ (-3 : ℤ)) = -120 ∧ dU = -2300 - 120 ∧ dU = -2420 := by
  have w : Delo (fun _ => 1.00 * 10 ^ 5) V (V + 1.20 * 10 ^ (-3 : ℤ)) = -120 := by rw [delo_stalen, add_sub_cancel_left]; norm_num
  rw [w, Prvi] at h; exact ⟨w, by linarith, by linarith⟩

example := primer1_U (-2420) 1 (by rw [delo_stalen]; norm_num [Prvi])

/-- Primer 1, koraka 3 in 4: ΔH = Q = −2300 J; razlika 120 J je delo za napihovanje.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#primer1-entalpija
besedilo: »Odgovor: notranja energija se zmanjša za $2{,}42\,\mathrm{kJ}$, entalpija za $2{,}30\,\mathrm{kJ}$. Razlika je šla za napihovanje vreče.« -/
theorem primer1_H (U₁ U₂ V : ℝ) (h : Prvi (U₂ - U₁) (-2300) (Delo (fun _ => 1.00 * 10 ^ 5) V (V + 1.20 * 10 ^ (-3 : ℤ)))) :
    U₁ - U₂ = 2.42 * 1000 ∧ Ent U₂ (1.00 * 10 ^ 5) (V + 1.20 * 10 ^ (-3 : ℤ)) - Ent U₁ (1.00 * 10 ^ 5) V = -(2.30 * 1000) ∧
      2.42 * 1000 - 2.30 * 1000 = -Delo (fun _ => 1.00 * 10 ^ 5) V (V + 1.20 * 10 ^ (-3 : ℤ)) := by
  have a := primer1_U _ V h
  refine ⟨by linarith [a.2.2], ?_, by rw [a.1]; norm_num⟩
  rw [(entalpija U₁ U₂ _ _ _ _ h).2.2]; norm_num

example := primer1_H 2420 0 1 (by rw [delo_stalen]; norm_num [Prvi])

/-- Primer 2, korak 1: množina cinka in vodika (na 0,00005 mol).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#primer2-mnozina
besedilo: »Množina vodika je enaka množini cinka: $\Delta n_\mathrm{g} = \frac{5{,}00}{65{,}38}\,\mathrm{mol} \approx 0{,}0765\,\mathrm{mol}$.« -/
theorem primer2_n : |(5.00 / 65.38 : ℝ) - 0.0765| ≤ 0.00005 := by rw [abs_le]; constructor <;> norm_num

/-- Primer 2, korak 2: delo ob odrivanju zraka z zaokroženo in s točno množino, −190 J (na 1 J).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#primer2-delo
besedilo: »$$W = -\Delta n_\mathrm{g}RT = -0{,}0765 \cdot 8{,}314 \cdot 298\,\mathrm{J} \approx -190\,\mathrm{J}$$« -/
theorem primer2_W (p V₁ V₂ n₁ n₂ : ℝ) (h₁ : p * V₁ = n₁ * R0 * 298) (h₂ : p * V₂ = n₂ * R0 * 298) (hn : n₂ - n₁ = 5.00 / 65.38) :
    Delo (fun _ => p) V₁ V₂ = -((n₂ - n₁) * R0 * 298) ∧ |Delo (fun _ => p) V₁ V₂ - -190| ≤ 1 ∧
      |-0.0765 * 8.314 * 298 - (-190 : ℝ)| ≤ 1 := by
  have e : Delo (fun _ => p) V₁ V₂ = -((n₂ - n₁) * R0 * 298) := by rw [delo_stalen]; linear_combination h₁ - h₂
  refine ⟨e, ?_, ?_⟩
  · rw [e, hn, R0, abs_le]; constructor <;> norm_num
  · rw [abs_le]; constructor <;> norm_num

example := primer2_W 1 0 (5.00 / 65.38 * R0 * 298) 0 (5.00 / 65.38) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, koraki 3 do 5: Q_V = ΔU = ΔH − Δn_g RT = −11,96 kJ (na 5 J), razlika je 0,19 kJ.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#primer2-zaprta-posoda
besedilo: »V zaprti posodi dela ni, zato je $Q_V = \Delta U = -11{,}96\,\mathrm{kJ}$.« -/
theorem primer2_QV (dU W QV V : ℝ) (pz : ℝ → ℝ) (hW : W = -(5.00 / 65.38 * R0 * 298)) (h : Prvi dU (-11770) W)
    (hV : Prvi dU QV (Delo pz V V)) :
    -11.77 - 0.19 = (-11.96 : ℝ) ∧ QV = dU ∧ |QV - -11960| ≤ 5 ∧ |(-11770 - QV) - 190| ≤ 5 := by
  have q := (stalna_prostornina pz dU QV V hV).2
  rw [Prvi, hW] at h
  refine ⟨by norm_num, q.symm, ?_, ?_⟩ <;> rw [← q, h, R0, abs_le] <;> constructor <;> norm_num

example := primer2_QV (-11770 + -(5.00 / 65.38 * R0 * 298)) _ (-11770 + -(5.00 / 65.38 * R0 * 298)) 1 (fun _ => 0) rfl rfl (by simp [Prvi, Delo])

/-- Primer 3, korak 1: produkt nR (na 0,05 J/K).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#primer3-nr
besedilo: »$$nR = \frac{5{,}00\cdot10^5 \cdot 0{,}200}{300}\,\mathrm{J/K} \approx 333{,}3\,\mathrm{J/K}$$« -/
theorem primer3_nR (n R : ℝ) (h : 5.00 * 10 ^ 5 * 0.200 = n * R * 300) :
    n * R = 5.00 * 10 ^ 5 * 0.200 / 300 ∧ |n * R - 333.3| ≤ 0.05 := by
  have e : n * R = 5.00 * 10 ^ 5 * 0.200 / 300 := by linarith
  refine ⟨e, ?_⟩
  rw [e, abs_le]; constructor <;> norm_num

example := primer3_nR 1 (1000 / 3) (by norm_num)

/-- Primer 3 (a), korak 2: eksponent R/C_p = 2/7 in končna temperatura 189,4 K (na 0,05 K).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#primer3a-temperatura
besedilo: »(a) Eksponent je $\frac{R}{C_p} = \frac{2}{7}$: $T_2 = 300\,\mathrm{K}\cdot 0{,}200^{2/7} \approx 189{,}4\,\mathrm{K}$.« -/
theorem primer3a_T (R T₂ : ℝ) (hR : R ≠ 0) (hT : T₂ = 300 * (1.00 * 10 ^ 5 / (5.00 * 10 ^ 5) : ℝ) ^ (R / (7 / 2 * R))) :
    R / (7 / 2 * R) = 2 / 7 ∧ T₂ = 300 * (0.200 : ℝ) ^ (2 / 7 : ℝ) ∧ |T₂ - 189.4| ≤ 0.05 := by
  have e : R / (7 / 2 * R) = 2 / 7 := by field_simp
  rw [e, show (1.00 * 10 ^ 5 / (5.00 * 10 ^ 5) : ℝ) = 0.200 by norm_num] at hT
  have := pot27
  refine ⟨e, hT, ?_⟩
  rw [hT, abs_le]; constructor <;> linarith

example := primer3a_T 1 _ one_ne_zero rfl

/-- Primer 3 (a), korak 3: delo je sprememba notranje energije, −92,2 kJ (na 0,05 kJ).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#primer3a-delo
besedilo: »$$W_a = \frac{5}{2} \cdot 333{,}3 \cdot (189{,}4 - 300)\,\mathrm{J} \approx -92{,}2\,\mathrm{kJ}$$« -/
theorem primer3a_W (U : ℝ → ℝ) (n R T₂ W : ℝ) (hR : R ≠ 0) (hU : KapV U n (5 / 2 * R)) (hnR : 5.00 * 10 ^ 5 * 0.200 = n * R * 300)
    (hT : T₂ = 300 * (1.00 * 10 ^ 5 / (5.00 * 10 ^ 5) : ℝ) ^ (R / (7 / 2 * R))) (h : Prvi (U T₂ - U 300) 0 W) :
    W = 5 / 2 * (n * R) * (T₂ - 300) ∧ |W / 1000 - -92.2| ≤ 0.05 ∧ |5 / 2 * 333.3 * (189.4 - 300) / 1000 - (-92.2 : ℝ)| ≤ 0.05 := by
  have t := (primer3a_T R T₂ hR hT).2.1
  have b := pot27
  have e := pregled_adiabatna U n (5 / 2 * R) 300 T₂ W hU (by norm_num) (by rw [t]; positivity) h
  have k := (primer3_nR n R hnR).1
  have e' : W = 5 / 2 * (n * R) * (T₂ - 300) := by rw [e]; ring
  refine ⟨e', ?_, by rw [abs_le]; constructor <;> norm_num⟩
  rw [e', k, t, abs_le]; norm_num at b ⊢; constructor <;> linarith

example := primer3a_W _ 1 (1000 / 3) _ _ (by norm_num) (kap_lin 1 (5 / 2 * (1000 / 3))) (by norm_num) rfl (zero_add _).symm

/-- Primer 3 (b), koraka 4 in 5: bilanca z V = nRT/p, krajšana z nR, ima natanko eno rešitev T₂ = (2,7/3,5)·300 ≈ 231,43 K.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#primer3b-temperatura
besedilo: »Zberemo člene s $T_2$: $\frac{7}{2}T_2 = \left(\frac{5}{2} + 0{,}200\right)T_1$, torej $T_2 = \frac{2{,}7}{3{,}5}\cdot 300\,\mathrm{K} \approx 231{,}43\,\mathrm{K}$.« -/
theorem primer3b_T (n R T₂ p₁ p₂ V₁ V₂ : ℝ) (hnR : n * R ≠ 0) (hp₁ : p₁ = 5.00 * 10 ^ 5) (hp₂ : p₂ = 1.00 * 10 ^ 5)
    (e₁ : V₁ = n * R * 300 / p₁) (e₂ : V₂ = n * R * T₂ / p₂) :
    (n * (5 / 2 * R) * (T₂ - 300) = -p₂ * (V₂ - V₁) ↔ 5 / 2 * (T₂ - 300) = -(T₂ - 300 * (p₂ / p₁))) ∧
    (5 / 2 * (T₂ - 300) = -(T₂ - 300 * (p₂ / p₁)) ↔ 7 / 2 * T₂ = (5 / 2 + 0.200) * 300) ∧
    (7 / 2 * T₂ = (5 / 2 + 0.200) * 300 ↔ T₂ = 2.7 / 3.5 * 300) ∧ |2.7 / 3.5 * 300 - (231.43 : ℝ)| ≤ 0.005 := by
  have hp₁' : p₁ = 500000 := by rw [hp₁]; norm_num
  have hp₂' : p₂ = 100000 := by rw [hp₂]; norm_num
  clear hp₁ hp₂
  subst hp₁' hp₂' e₁ e₂
  refine ⟨⟨fun h => mul_left_cancel₀ hnR ?_, fun h => ?_⟩, ?_, ?_, by rw [abs_le]; constructor <;> norm_num⟩
  · linear_combination h
  · linear_combination n * R * h
  · rw [show (100000 / 500000 : ℝ) = 1 / 5 by norm_num, show (0.200 : ℝ) = 1 / 5 by norm_num]
    constructor <;> intro h <;> linarith
  · rw [show (0.200 : ℝ) = 1 / 5 by norm_num, show (2.7 / 3.5 : ℝ) = 27 / 35 by norm_num]
    constructor <;> intro h <;> linarith

example := primer3b_T 1 1 200 _ _ _ _ (by norm_num) rfl rfl rfl rfl

/-- Primer 3 (b), korak 6: delo −57,1 kJ (na 0,05 kJ).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#primer3b-delo
besedilo: »$$W_b = \frac{5}{2} \cdot 333{,}3 \cdot (231{,}43 - 300)\,\mathrm{J} \approx -57{,}1\,\mathrm{kJ}$$« -/
theorem primer3b_W (n R : ℝ) (hnR : 5.00 * 10 ^ 5 * 0.200 = n * R * 300) :
    |5 / 2 * (n * R) * (2.7 / 3.5 * 300 - 300) / 1000 - -57.1| ≤ 0.05 ∧
      |5 / 2 * 333.3 * (231.43 - 300) / 1000 - (-57.1 : ℝ)| ≤ 0.05 := by
  rw [(primer3_nR n R hnR).1]
  constructor <;> rw [abs_le] <;> constructor <;> norm_num

example := primer3b_W 1 (1000 / 3) (by norm_num)

/-- Primer 3 (a), zgornja meja: med vsemi adiabatnimi razširjanji od prostornine a do b s p_ex ≤ p, ki se končajo pri tlaku p₂, je končna
temperatura najmanj T₁ (p₂/p₁)^(R/C_p), oddano delo −ΔU pa največ tolikšno kot pri reverzibilnem. Prvi zakon je `hW`: dU = −p_ex dV.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#primer3-zgornja-meja
besedilo: »(a) $189\,\mathrm{K}$ in največ $92\,\mathrm{kJ}$ oddanega dela« -/
theorem adiabata_meja (U T T' pz : ℝ → ℝ) (n R CV a b p₁ p₂ : ℝ) (hn : 0 < n) (hR : 0 < R) (hC : 0 < CV) (hU : KapV U n CV) (ha : 0 < a)
    (hab : a ≤ b) (hT0 : ∀ V ∈ Set.Icc a b, 0 < T V) (hT : ∀ V ∈ Set.Icc a b, HasDerivAt T (T' V) V)
    (hW : ∀ V ∈ Set.Icc a b, HasDerivAt (fun v => U (T v)) (-pz V) V) (hp : ∀ V ∈ Set.Icc a b, pz V ≤ tlak n R (T V) V)
    (e₁ : p₁ = tlak n R (T a) a) (e₂ : p₂ = tlak n R (T b) b) :
    T a * (p₂ / p₁) ^ (R / (CV + R)) ≤ T b ∧
      -(U (T b) - U (T a)) ≤ -(n * CV * (T a * (p₂ / p₁) ^ (R / (CV + R)) - T a)) := by
  have ma : a ∈ Set.Icc a b := ⟨le_rfl, hab⟩
  have mb : b ∈ Set.Icc a b := ⟨hab, le_rfl⟩
  have b0 := ha.trans_le hab
  have ta := hT0 a ma
  have tb := hT0 b mb
  have d : ∀ V ∈ Set.Icc a b, HasDerivAt (fun v => Real.log (T v) + R / CV * Real.log v) (T' V / T V + R / CV * V⁻¹) V := fun V hV =>
    ((hT V hV).log (hT0 V hV).ne').add ((Real.hasDerivAt_log (ha.trans_le hV.1).ne').const_mul (R / CV))
  have nn : ∀ V ∈ Set.Icc a b, 0 ≤ T' V / T V + R / CV * V⁻¹ := fun V hV => by
    have v0 := ha.trans_le hV.1
    have t0 := hT0 V hV
    have e : n * CV * T' V = -pz V := ((hU (T V) t0).comp V (hT V hV)).unique (hW V hV)
    have k : T' V / T V + R / CV * V⁻¹ = (tlak n R (T V) V - pz V) / (n * CV * T V) := by
      rw [sub_eq_add_neg, ← e, tlak]; field_simp; ring
    rw [k]
    exact div_nonneg (sub_nonneg.2 (hp V hV)) (by positivity)
  have m : MonotoneOn (fun v => Real.log (T v) + R / CV * Real.log v) (Set.Icc a b) :=
    monotoneOn_of_hasDerivWithinAt_nonneg (convex_Icc a b) (fun V hV => (d V hV).continuousAt.continuousWithinAt)
      (fun V hV => (d V (interior_subset hV)).hasDerivWithinAt) fun V hV => nn V (interior_subset hV)
  have f : Real.log (T a) + R / CV * Real.log a ≤ Real.log (T b) + R / CV * Real.log b := m ma mb hab
  have q1 : 0 < p₁ := by rw [e₁, tlak]; positivity
  have q2 : 0 < p₂ := by rw [e₂, tlak]; positivity
  have l : Real.log (p₂ / p₁) = Real.log (T b) - Real.log b - (Real.log (T a) - Real.log a) := by
    rw [Real.log_div q2.ne' q1.ne', e₁, e₂, tlak, tlak, Real.log_div (by positivity) b0.ne', Real.log_div (by positivity) ha.ne',
      Real.log_mul (by positivity) tb.ne', Real.log_mul (by positivity) ta.ne']
    ring
  have g : T a * (p₂ / p₁) ^ (R / (CV + R)) ≤ T b := by
    rw [← Real.log_le_log_iff (by positivity) tb, Real.log_mul ta.ne' (by positivity), Real.log_rpow (by positivity), l]
    have h := mul_le_mul_of_nonneg_left f hC.le
    have e : ∀ x y : ℝ, CV * (x + R / CV * y) = CV * x + R * y := fun x y => by field_simp
    rw [e, e] at h
    rw [← sub_nonneg, show Real.log (T b) - (Real.log (T a) + R / (CV + R) * (Real.log (T b) - Real.log b - (Real.log (T a) - Real.log a))) =
      (CV * Real.log (T b) + R * Real.log b - (CV * Real.log (T a) + R * Real.log a)) / (CV + R) by field_simp; ring]
    exact div_nonneg (sub_nonneg.2 h) (by positivity)
  refine ⟨g, ?_⟩
  rw [dU_plin U n CV _ _ hU ta tb]
  have := mul_le_mul_of_nonneg_left g (mul_pos hn hC).le
  linarith

example := adiabata_meja (fun T => 1 * 1 * T) (fun _ => 1) (fun _ => 0) (fun _ => 0) 1 1 1 1 2 _ _ one_pos one_pos one_pos (kap_lin 1 1)
  one_pos (by norm_num) (fun _ _ => one_pos) (fun V _ => hasDerivAt_const V 1) (fun V _ => by simpa using hasDerivAt_const V (1 : ℝ))
  (fun V hV => by have : (0 : ℝ) < V := lt_of_lt_of_le one_pos hV.1; unfold tlak; positivity) rfl rfl

/-- Primer 3, odgovor: 189 K in 92 kJ, 231 K in 57 kJ; v (b) plin odda manj (splošna zgornja meja je `adiabata_meja`).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#primer3-odgovor
besedilo: »Odgovor: (a) $189\,\mathrm{K}$ in največ $92\,\mathrm{kJ}$ oddanega dela, (b) $231\,\mathrm{K}$ in $57\,\mathrm{kJ}$.« -/
theorem primer3_odgovor : |300 * (0.200 : ℝ) ^ (2 / 7 : ℝ) - 189| ≤ 0.5 ∧ |2.7 / 3.5 * 300 - (231 : ℝ)| ≤ 0.5 ∧
    |5 / 2 * (1000 / 3) * (300 - 300 * (0.200 : ℝ) ^ (2 / 7 : ℝ)) / 1000 - 92| ≤ 0.5 ∧
    |5 / 2 * (1000 / 3) * (300 - 2.7 / 3.5 * 300) / 1000 - (57 : ℝ)| ≤ 0.5 ∧
    5 / 2 * (1000 / 3) * (300 - 2.7 / 3.5 * 300) < 5 / 2 * (1000 / 3) * (300 - 300 * (0.200 : ℝ) ^ (2 / 7 : ℝ)) := by
  have := pot27
  refine ⟨abs_le.2 ⟨by linarith, by linarith⟩, by rw [abs_le]; constructor <;> norm_num, abs_le.2 ⟨by linarith, by linarith⟩,
    by rw [abs_le]; constructor <;> norm_num, by linarith⟩

/-- Primer 4, koraka 1 in 2: V₂/V₁ = p₁/p₂, zato W = nRT ln(p₂/p₁); nRT ≈ 24,53 kJ (na 5 J).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#primer4-ulomek
besedilo: »Pri stalni temperaturi je $V_2/V_1 = p_1/p_2$, zato se ulomek v logaritmu obrne.« -/
theorem primer4_ulomek (n R T p₁ p₂ V₁ V₂ : ℝ) (hK : 0 < n * R * T) (p1 : 0 < p₁) (p2 : 0 < p₂) (e₁ : V₁ = n * R * T / p₁)
    (e₂ : V₂ = n * R * T / p₂) : V₂ / V₁ = p₁ / p₂ ∧ Delo (tlak n R T) V₁ V₂ = n * R * T * Real.log (p₂ / p₁) := by
  have v₁ : 0 < V₁ := by rw [e₁]; positivity
  have v₂ : 0 < V₂ := by rw [e₂]; positivity
  have q : V₂ / V₁ = p₁ / p₂ := by
    rw [e₁, e₂, div_div_div_eq, mul_comm p₂, mul_div_mul_left _ _ hK.ne']
  refine ⟨q, ?_⟩
  rw [(delo_rev n R T V₁ V₂ v₁ v₂).2, q, ← inv_div p₂ p₁, Real.log_inv]; ring

example := primer4_ulomek 1 1 1 1 7 _ _ (by norm_num) one_pos (by norm_num) rfl rfl

/-- Primer 4, odgovor: W ≈ +47,7 kJ (na 0,05 kJ), Q = −W.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#primer4-odgovor
besedilo: »$W = 24{,}53\,\mathrm{kJ} \cdot \ln 7{,}00 \approx +47{,}7\,\mathrm{kJ}$ (plin delo prejme). Ker je $\Delta U = 0$, je $Q = -47{,}7\,\mathrm{kJ}$« -/
theorem primer4 (U : ℝ → ℝ) (Q V₁ V₂ : ℝ) (e₁ : V₁ = 10.0 * R0 * 295 / (1.00 * bar)) (e₂ : V₂ = 10.0 * R0 * 295 / (7.00 * bar))
    (h : Prvi (U 295 - U 295) Q (Delo (tlak 10.0 R0 295) V₁ V₂)) :
    |10.0 * R0 * 295 / 1000 - 24.53| ≤ 0.005 ∧ |Delo (tlak 10.0 R0 295) V₁ V₂ / 1000 - 47.7| ≤ 0.05 ∧ |Q / 1000 - -47.7| ≤ 0.05 := by
  have w := (primer4_ulomek 10.0 R0 295 (1.00 * bar) (7.00 * bar) V₁ V₂ (by norm_num [R0]) (by norm_num [bar]) (by norm_num [bar])
    e₁ e₂).2
  rw [show (7.00 * bar / (1.00 * bar) : ℝ) = 7 by norm_num [bar], R0] at w
  have q := (izotermna U 295 295 Q _ rfl h).2
  have := ln7
  rw [q]
  refine ⟨by rw [R0, abs_le]; constructor <;> norm_num, ?_, ?_⟩ <;> simp only [R0] at w ⊢ <;> rw [w, abs_le] <;>
    constructor <;> linarith

example := primer4 id _ _ _ rfl rfl (by rw [Prvi, sub_self]; exact (neg_add_cancel _).symm)

/-! ## Za izpit -/

/-- Naloga 1, A → B: izohorno segrevanje 300 → 600 K enega mola enoatomnega plina (C_V = 3/2 R).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#naloga1-ab
besedilo: »$W = 0$. $\Delta U = Q = \frac{3}{2} \cdot 8{,}314 \cdot 300\,\mathrm{J} \approx 3741\,\mathrm{J}$, $\Delta H = \frac{5}{2} \cdot 8{,}314 \cdot 300\,\mathrm{J} \approx 6236\,\mathrm{J}$. Tlak se podvoji na $2{,}00\,\mathrm{bar}$.« -/
theorem naloga1_AB (U pz : ℝ → ℝ) (Q V pA pB : ℝ) (hU : KapV U 1 (3 / 2 * R0)) (hV : 0 < V) (eA : pA * V = 1 * R0 * 300)
    (eB : pB * V = 1 * R0 * 600) (hA : pA = 1.00 * bar) (h : Prvi (U 600 - U 300) Q (Delo pz V V)) :
    Delo pz V V = 0 ∧ U 600 - U 300 = Q ∧ Q = 3 / 2 * 8.314 * 300 ∧ |Q - 3741| ≤ 0.5 ∧
      Ent (U 600) pB V - Ent (U 300) pA V = 5 / 2 * 8.314 * 300 ∧ |5 / 2 * 8.314 * 300 - (6236 : ℝ)| ≤ 0.5 ∧ pB = 2.00 * bar := by
  have a := pregled_izohorna U pz 1 (3 / 2 * R0) 300 600 V Q hU (by norm_num) (by norm_num) h
  have b := (dH_plin U 1 R0 (3 / 2 * R0) (5 / 2 * R0) 300 600 pA pB V V hU (by ring) (by norm_num) (by norm_num) eA eB).2
  have q : Q = 3 / 2 * 8.314 * 300 := by rw [a.2, R0]; norm_num
  refine ⟨a.1, (stalna_prostornina pz _ Q V h).2, q, ?_, by rw [b, R0]; norm_num, by rw [abs_le]; constructor <;> norm_num, ?_⟩
  · rw [q, abs_le]; constructor <;> norm_num
  · have : pB * V = 2 * pA * V := by rw [eB, mul_assoc 2, eA]; ring
    rw [mul_right_cancel₀ hV.ne' this, hA]; norm_num

example := naloga1_AB _ (fun _ => 0) (3 / 2 * R0 * 300) (R0 * 300 / bar) bar (2 * bar) (kap_lin 1 (3 / 2 * R0)) (by norm_num [R0, bar])
  (by norm_num [R0, bar]) (by norm_num [R0, bar]) (by norm_num) (by norm_num [Prvi, Delo, R0])

/-- Naloga 1, B → C: izoterma pri 600 K, tlak 2 bar → 1 bar, prostornina se podvoji; W ≈ −3458 J, Q ≈ +3458 J (na 0,5 J).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#naloga1-bc
besedilo: »Tlak pade na polovico, prostornina se podvoji: $W = -8{,}314 \cdot 600 \cdot \ln 2\,\mathrm{J} \approx -3458\,\mathrm{J}$, $Q = +3458\,\mathrm{J}$.« -/
theorem naloga1_BC (U : ℝ → ℝ) (Q VB VC : ℝ) (hV : 0 < VB) (eB : 2.00 * bar * VB = 1 * R0 * 600) (eC : 1.00 * bar * VC = 1 * R0 * 600)
    (h : Prvi (U 600 - U 600) Q (Delo (tlak 1 R0 600) VB VC)) :
    U 600 - U 600 = 0 ∧ Ent (U 600) (1.00 * bar) VC - Ent (U 600) (2.00 * bar) VB = 0 ∧ VC = 2 * VB ∧
      Delo (tlak 1 R0 600) VB VC = -(8.314 * 600 * Real.log 2) ∧ |Delo (tlak 1 R0 600) VB VC - -3458| ≤ 0.5 ∧ |Q - 3458| ≤ 0.5 := by
  have v : VC = 2 * VB := by norm_num [bar] at eB eC; linarith
  have w : Delo (tlak 1 R0 600) VB VC = -(8.314 * 600 * Real.log 2) := by
    rw [(delo_rev 1 R0 600 VB VC hV (by rw [v]; positivity)).2, v, mul_div_cancel_right₀ _ hV.ne', R0, one_mul]
  have q := (izotermna U 600 600 Q _ rfl h).2
  have := Real.log_two_gt_d9; have := Real.log_two_lt_d9
  refine ⟨sub_self _, by rw [Ent, Ent, eB, eC]; ring, v, w, ?_, ?_⟩
  · rw [w, abs_le]; constructor <;> linarith
  · rw [q, w, abs_le]; constructor <;> linarith

example := naloga1_BC id _ (R0 * 600 / (2 * bar)) (R0 * 600 / bar) (by norm_num [R0, bar]) (by norm_num [R0, bar]) (by norm_num [R0, bar])
  (by rw [Prvi, sub_self]; exact (neg_add_cancel _).symm)

/-- Naloga 1, C → A: izobarno ohlajanje 600 → 300 K; Q = ΔH ≈ −6236 J, ΔU ≈ −3741 J, W ≈ 2494 J (na 0,5 J).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#naloga1-ca
besedilo: »$$W = -p\Delta V = -nR\Delta T = 8{,}314 \cdot 300\,\mathrm{J} \approx 2494\,\mathrm{J}$$« -/
theorem naloga1_CA (U : ℝ → ℝ) (Q p VC VA : ℝ) (hU : KapV U 1 (3 / 2 * R0)) (eC : p * VC = 1 * R0 * 600) (eA : p * VA = 1 * R0 * 300)
    (h : Prvi (U 300 - U 600) Q (Delo (fun _ => p) VC VA)) :
    Delo (fun _ => p) VC VA = 8.314 * 300 ∧ |8.314 * 300 - (2494 : ℝ)| ≤ 0.5 ∧ Q = Ent (U 300) p VA - Ent (U 600) p VC ∧
      Q = -(5 / 2 * 8.314 * 300) ∧
      |Q - -6236| ≤ 0.5 ∧ |U 300 - U 600 - -3741| ≤ 0.5 := by
  have w : Delo (fun _ => p) VC VA = 8.314 * 300 := by rw [delo_stalen, mul_sub, eC, eA, R0]; norm_num
  have q := (pregled_izobarna U 1 R0 (3 / 2 * R0) (5 / 2 * R0) 600 300 p VC VA Q hU (by ring) (by norm_num) (by norm_num) eC eA h).2
  refine ⟨w, by rw [abs_le]; constructor <;> norm_num, (entalpija _ _ p VC VA Q h).2.2.symm, by rw [q, R0]; norm_num, ?_, ?_⟩
  · rw [q, R0, abs_le]; constructor <;> norm_num
  · rw [dU_plin U 1 _ 600 300 hU (by norm_num) (by norm_num), R0, abs_le]; constructor <;> norm_num

example := naloga1_CA _ (5 / 2 * R0 * (-300)) 1 (R0 * 600) (R0 * 300) (kap_lin 1 (3 / 2 * R0)) (by ring) (by ring)
  (by rw [delo_stalen]; norm_num [Prvi, R0])

/-- Delo sklenjenega kroga enega mola: izohora, izoterma pri 600 K, izobara pri p.
pomozno -/
theorem krog_delo (pz : ℝ → ℝ) (p V : ℝ) (hV : 0 < V) (h : p * V = 1 * R0 * 300) :
    Delo pz V V + Delo (tlak 1 R0 600) V (2 * V) + Delo (fun _ => p) (2 * V) V = -(8.314 * 600 * Real.log 2) + 8.314 * 300 := by
  rw [(delo_rev 1 R0 600 V (2 * V) hV (by positivity)).2, mul_div_cancel_right₀ _ hV.ne', delo_stalen,
    show Delo pz V V = 0 by simp [Delo]]
  rw [R0] at h ⊢; linear_combination h

/-- Naloga 1, preskus in odgovor: vsoti ΔU in ΔH sta 0; skupno prejeto delo korakov A → B → C → A je −964 J, neto prejeta toplota je po
prvem zakonu natanko nasprotna (na 1 J, zaokroženi vsoti −964 in 963 sta točni).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#naloga1-krog
besedilo: »Odgovor: plin v krogu odda približno $964\,\mathrm{J}$ dela in neto prejme enako toplote.« -/
theorem naloga1_krog : (∀ U H : ℝ → ℝ, (U 600 - U 300) + (U 600 - U 600) + (U 300 - U 600) = 0 ∧
      (H 600 - H 300) + (H 600 - H 600) + (H 300 - H 600) = 0) ∧
    (∀ (U pz : ℝ → ℝ) (V Q₁ Q₂ Q₃ W : ℝ), 0 < V → 1.00 * bar * V = 1 * R0 * 300 →
      W = Delo pz V V + Delo (tlak 1 R0 600) V (2 * V) + Delo (fun _ => 1.00 * bar) (2 * V) V →
      Prvi (U 600 - U 300) Q₁ (Delo pz V V) → Prvi (U 600 - U 600) Q₂ (Delo (tlak 1 R0 600) V (2 * V)) →
      Prvi (U 300 - U 600) Q₃ (Delo (fun _ => 1.00 * bar) (2 * V) V) →
        Q₁ + Q₂ + Q₃ = -W ∧ |W - -964| ≤ 1 ∧ |Q₁ + Q₂ + Q₃ - 964| ≤ 1) ∧
    -3458 + 2494 = (-964 : ℝ) ∧ 3741 + 3458 - 6236 = (963 : ℝ) := by
  have := Real.log_two_gt_d9; have := Real.log_two_lt_d9
  refine ⟨fun U H => ⟨by ring, by ring⟩, fun U pz V Q₁ Q₂ Q₃ W hV hp hW h₁ h₂ h₃ => ?_, by norm_num, by norm_num⟩
  have q : Q₁ + Q₂ + Q₃ = -W := by unfold Prvi at h₁ h₂ h₃; linarith
  have w := hW.trans (krog_delo pz _ V hV hp)
  refine ⟨q, ?_, ?_⟩
  · rw [w, abs_le]; constructor <;> linarith
  · rw [q, w, abs_le]; constructor <;> linarith

example := naloga1_krog.2.1 id (fun _ => 0) (R0 * 300 / bar) _ _ _ _ (by norm_num [R0, bar]) (by norm_num [R0, bar]) rfl
  (sub_add_cancel _ _).symm (sub_add_cancel _ _).symm (sub_add_cancel _ _).symm

/-- Tlak po van der Waalsovi enačbi. -/
noncomputable def pvdW (n R T a b V : ℝ) : ℝ := n * R * T / (V - n * b) - n ^ 2 * a / V ^ 2

/-- Odvod n²a/V.
pomozno -/
theorem odvod_a (n a V : ℝ) (h : V ≠ 0) : HasDerivAt (fun v => -(n ^ 2 * a / v)) (n ^ 2 * a / V ^ 2) V := by
  convert ((hasDerivAt_inv h).const_mul (n ^ 2 * a)).neg using 1
  · ext v; simp [div_eq_mul_inv]
  · simp [div_eq_mul_inv]

/-- Naloga 2, korak 1: izotermno reverzibilno delo van der Waalsovega plina (nb < V₁ ≤ V₂).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#naloga2-delo
besedilo: »$$W = -nRT\ln\frac{V_2 - nb}{V_1 - nb} - n^2a\left(\frac{1}{V_2} - \frac{1}{V_1}\right)$$« -/
theorem naloga2_W (n R T a b V₁ V₂ : ℝ) (hb : 0 ≤ n * b) (h₁ : n * b < V₁) (h : V₁ ≤ V₂) :
    Delo (pvdW n R T a b) V₁ V₂ = -(n * R * T * Real.log ((V₂ - n * b) / (V₁ - n * b))) - n ^ 2 * a * (1 / V₂ - 1 / V₁) := by
  have k : ∀ v ∈ Set.uIcc V₁ V₂, v ≠ 0 ∧ v - n * b ≠ 0 := fun v hv => by
    rw [Set.uIcc_of_le h] at hv
    exact ⟨(by linarith [hv.1] : 0 < v).ne', (by linarith [hv.1] : 0 < v - n * b).ne'⟩
  have d : ∀ v ∈ Set.uIcc V₁ V₂, HasDerivAt (fun v => n * R * T * Real.log (v - n * b) - -(n ^ 2 * a / v)) (pvdW n R T a b v) v := by
    intro v hv
    have := (((hasDerivAt_id v).sub_const (n * b)).log (k v hv).2).const_mul (n * R * T)
    convert this.sub (odvod_a n a v (k v hv).1) using 1
    · ext v; simp only [Pi.sub_apply, id]
    · simp only [pvdW, id]; ring
  have c : ContinuousOn (pvdW n R T a b) (Set.uIcc V₁ V₂) :=
    (ContinuousOn.div continuousOn_const (by fun_prop) fun v hv => (k v hv).2).sub
      (ContinuousOn.div continuousOn_const (by fun_prop) fun v hv => pow_ne_zero 2 (k v hv).1)
  rw [Delo, intervalIntegral.integral_eq_sub_of_hasDerivAt d c.intervalIntegrable,
    Real.log_div (by linarith) (by linarith)]
  ring

example := naloga2_W 1 1 1 1 1 2 3 (by norm_num) (by norm_num) (by norm_num)

/-- Naloga 2, korak 5: iz (∂U/∂V)_T = n²a/V² sledi sprememba notranje energije (V₁ > 0).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#naloga2-notranja-energija
besedilo: »$$\Delta U = \int \frac{n^2a}{V^2}\,\mathrm{d}V = -n^2a\left(\frac{1}{V_2} - \frac{1}{V_1}\right) \approx 692\,\mathrm{J}$$« -/
theorem naloga2_U (U : ℝ → ℝ) (n a V₁ V₂ : ℝ) (h₁ : 0 < V₁) (h : V₁ ≤ V₂) (hU : ∀ V, 0 < V → HasDerivAt U (n ^ 2 * a / V ^ 2) V) :
    U V₂ - U V₁ = (∫ V in V₁..V₂, n ^ 2 * a / V ^ 2) ∧ U V₂ - U V₁ = -(n ^ 2 * a) * (1 / V₂ - 1 / V₁) ∧
      |-(1 ^ 2 * 0.364) * (1 / (10.0 * L) - 1 / (0.500 * L)) - 692| ≤ 0.5 := by
  have k : ∀ v ∈ Set.uIcc V₁ V₂, 0 < v := fun v hv => by rw [Set.uIcc_of_le h] at hv; exact lt_of_lt_of_le h₁ hv.1
  have c : IntervalIntegrable (fun V => n ^ 2 * a / V ^ 2) volume V₁ V₂ :=
    (ContinuousOn.div continuousOn_const (by fun_prop) fun v hv => pow_ne_zero 2 (k v hv).ne').intervalIntegrable
  have e := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun v hv => hU v (k v hv)) c
  have e' := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun v hv => odvod_a n a v (k v hv).ne') c
  refine ⟨e.symm, by rw [← e, e']; ring, by rw [L, abs_le]; constructor <;> norm_num⟩

example := naloga2_U (fun v => -(1 ^ 2 * 1 / v)) 1 1 1 2 one_pos (by norm_num) (fun V hV => odvod_a 1 1 V hV.ne')

/-- Naloga 2, koraki 2 do 4: logaritem 3,081, člena −7941 J in 692 J, delo −7249 J (na 1 J).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#naloga2-delo-vrednost
besedilo: »Delo: $W = -7941\,\mathrm{J} + 692\,\mathrm{J} = -7249\,\mathrm{J}$.« -/
theorem naloga2_vrednosti : |Real.log ((10.0 - 0.0427) / (0.500 - 0.0427)) - 3.081| ≤ 0.0005 ∧
    |-8.314 * 310 * 3.081 - (-7941 : ℝ)| ≤ 0.5 ∧ |-0.364 * (100 - 2000) - (692 : ℝ)| ≤ 0.5 ∧ -7941 + 692 = (-7249 : ℝ) ∧
    |Delo (pvdW 1 R0 310 0.364 (4.27 * 10 ^ (-5 : ℤ))) (0.500 * L) (10.0 * L) - -7249| ≤ 1 := by
  have := lnW
  refine ⟨abs_le.2 ⟨by linarith, by linarith⟩, by rw [abs_le]; constructor <;> norm_num, by rw [abs_le]; constructor <;> norm_num,
    by norm_num, ?_⟩
  rw [naloga2_W _ _ _ _ _ _ _ (by norm_num) (by norm_num [L]) (by norm_num [L]),
    show ((10.0 * L - 1 * (4.27 * 10 ^ (-5 : ℤ))) / (0.500 * L - 1 * (4.27 * 10 ^ (-5 : ℤ))) : ℝ) =
      (10.0 - 0.0427) / (0.500 - 0.0427) by norm_num [L],
    show (1 : ℝ) ^ 2 * 0.364 * (1 / (10.0 * L) - 1 / (0.500 * L)) = -691.6 by norm_num [L], R0, abs_le]
  constructor <;> linarith

/-- Naloga 2, koraki 6 do 8: toplota 7941 J (na 1 J), idealni plin −7721 J (na 0,5 J); realni plin odda manj dela.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#naloga2-odgovor
besedilo: »Odgovor: $W \approx -7{,}25\,\mathrm{kJ}$, $\Delta U \approx 0{,}69\,\mathrm{kJ}$, $Q \approx 7{,}94\,\mathrm{kJ}$. Realni plin odda manj dela, ker del toplote porabi za razmikanje molekul, ki se privlačijo.« -/
theorem naloga2_odgovor (dU Q W Wid : ℝ) (hU : dU = -(1 ^ 2 * 0.364) * (1 / (10.0 * L) - 1 / (0.500 * L)))
    (hW : W = Delo (pvdW 1 R0 310 0.364 (4.27 * 10 ^ (-5 : ℤ))) (0.500 * L) (10.0 * L))
    (hid : Wid = Delo (tlak 1 R0 310) (0.500 * L) (10.0 * L)) (h : Prvi dU Q W) :
    Q = dU - W ∧ |W / 1000 - -7.25| ≤ 0.005 ∧ |dU / 1000 - 0.69| ≤ 0.005 ∧ |Q - 7941| ≤ 1 ∧ |Q / 1000 - 7.94| ≤ 0.005 ∧
      |Wid - -7721| ≤ 0.5 ∧ -W < -Wid := by
  have u : dU = 691.6 := by rw [hU]; norm_num [L]
  have := lnW; have := ln20
  have w : W = -(1 * 8.314 * 310 * Real.log ((10.0 - 0.0427) / (0.500 - 0.0427))) + 691.6 := by
    rw [hW, naloga2_W _ _ _ _ _ _ _ (by norm_num) (by norm_num [L]) (by norm_num [L]),
      show ((10.0 * L - 1 * (4.27 * 10 ^ (-5 : ℤ))) / (0.500 * L - 1 * (4.27 * 10 ^ (-5 : ℤ))) : ℝ) =
        (10.0 - 0.0427) / (0.500 - 0.0427) by norm_num [L],
      show (1 : ℝ) ^ 2 * 0.364 * (1 / (10.0 * L) - 1 / (0.500 * L)) = -691.6 by norm_num [L], R0]
    ring
  have i : Wid = -(1 * 8.314 * 310 * Real.log 20) := by
    rw [hid, (delo_rev _ _ _ _ _ (by norm_num [L]) (by norm_num [L])).2, show (10.0 * L / (0.500 * L) : ℝ) = 20 by norm_num [L], R0]
  rw [Prvi] at h
  have q : Q = dU - W := by linarith
  refine ⟨q, ?_, ?_, ?_, ?_, ?_, by linarith⟩ <;> rw [abs_le] <;> constructor <;> linarith

example := naloga2_odgovor _ _ _ _ rfl rfl rfl (by rw [Prvi]; exact (sub_add_cancel _ _).symm)

/-- Naloga 2, sklep: pri realnem plinu (a > 0) se notranja energija pri izotermnem razširjanju poveča.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#naloga2-izotermno
besedilo: »Pri realnem plinu »izotermno« ne pomeni $\Delta U = 0$.« -/
theorem naloga2_izotermno (U : ℝ → ℝ) (n a V₁ V₂ : ℝ) (hn : 0 < n) (ha : 0 < a) (h₁ : 0 < V₁) (h : V₁ < V₂)
    (hU : ∀ V, 0 < V → HasDerivAt U (n ^ 2 * a / V ^ 2) V) : 0 < U V₂ - U V₁ := by
  rw [(naloga2_U U n a V₁ V₂ h₁ h.le hU).2.1]
  have := one_div_lt_one_div_of_lt h₁ h
  nlinarith [mul_pos (mul_pos (pow_pos hn 2) ha) (sub_pos.2 this)]

example := naloga2_izotermno (fun v => -(1 ^ 2 * 1 / v)) 1 1 1 2 one_pos one_pos one_pos (by norm_num) (fun V hV => odvod_a 1 1 V hV.ne')

/-- Naloga 3 (a): v bombi je prostornina stalna, dela ni, zato izmerjena toplota je ΔU.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#naloga3-bomba
besedilo: »Prostornina je stalna, zato je prostorninsko delo $W = -\int p_\mathrm{ex}\,\mathrm{d}V = 0$. Če drugega dela ni, prvi zakon da $\Delta U = Q_V$.« -/
theorem naloga3a (pz : ℝ → ℝ) (dU QV V : ℝ) (h : Prvi dU QV (Delo pz V V)) : -(∫ v in V..V, pz v) = 0 ∧ dU = QV :=
  stalna_prostornina pz dU QV V h

example := naloga3a (fun _ => 5) 3 3 1 (by simp [Prvi, Delo])

/-- Naloga 3 (c): enačba gorenja glukoze je urejena (C, H, O), plina je prej in potem 6 mol (pV = 6RT), zato je ΔH = ΔU; pri Δn_g < 0 je ΔH < ΔU.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#naloga3-glukoza
besedilo: »Odgovor: pri glukozi je v tem približku $\Delta H = \Delta U$ in popravek ni potreben.« -/
theorem naloga3c (R T : ℝ) (hR : 0 < R) (hT : 0 < T) : (6 = 6 * 1 ∧ 12 = 6 * 2 ∧ 6 + 6 * 2 = 6 * 2 + 6 * 1) ∧
    (∀ U₁ U₂ p₁ p₂ V₁ V₂ : ℝ, p₁ * V₁ = 6 * R * T → p₂ * V₂ = 6 * R * T → Ent U₂ p₂ V₂ - Ent U₁ p₁ V₁ = U₂ - U₁) ∧ ∀ dH dU dn : ℝ, dn < 0 → dH = dU + dn * R * T → dH < dU := by
  refine ⟨by norm_num, fun U₁ U₂ p₁ p₂ V₁ V₂ h₁ h₂ => by
    rw [dH_dU U₁ U₂ p₁ p₂ V₁ V₂ 6 6 R T h₁ h₂]; ring, fun dH dU dn hn h => ?_⟩
  nlinarith [mul_pos (mul_pos (neg_pos.2 hn) hR) hT]

example := (naloga3c 1 1 one_pos one_pos).2.1 0 1 6 6 1 1 (by norm_num) (by norm_num)
example := (naloga3c 1 1 one_pos one_pos).2.2 0 1 (-1) (by norm_num) (by norm_num)

/-! ## Bolj natančno -/

/-- Integral dU po sklenjeni poti (V(0) = V(1), T(0) = T(1)) je nič; za delo to ne velja: krog iz naloge 1 (V = nRT/p pri
300 K in 1 bar) ima delo −964 J (na 1 J), ki ni nič.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#sklenjena-pot
besedilo: »Notranja energija ima popolni diferencial, zato je njen integral po vsaki sklenjeni poti nič: $\oint \mathrm{d}U = 0$. Za delo in toploto to ne velja; v Nalogi 1 je $\oint \delta W = -964\,\mathrm{J}$.« -/
theorem sklenjena_pot (U : ℝ × ℝ → ℝ) (c : ℝ → ℝ × ℝ) (u' : ℝ → ℝ) (h : c 1 = c 0)
    (hd : ∀ s ∈ Set.uIcc (0 : ℝ) 1, HasDerivAt (fun s => U (c s)) (u' s) s) (hi : IntervalIntegrable u' volume 0 1) :
    (∫ s in (0 : ℝ)..1, u' s) = 0 ∧ ∃ V W : ℝ, 0 < V ∧ 1.00 * bar * V = 1 * R0 * 300 ∧
      W = Delo (tlak 1 R0 300) V V + Delo (tlak 1 R0 600) V (2 * V) + Delo (fun _ => 1.00 * bar) (2 * V) V ∧ |W - -964| ≤ 1 ∧ W ≠ 0 := by
  constructor
  · rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd hi, h, sub_self]
  · have := Real.log_two_gt_d9; have := Real.log_two_lt_d9
    have v : 0 < 1 * R0 * 300 / (1.00 * bar) := by norm_num [R0, bar]
    have e : 1.00 * bar * (1 * R0 * 300 / (1.00 * bar)) = 1 * R0 * 300 := by norm_num [R0, bar]
    refine ⟨_, _, v, e, rfl, ?_, ?_⟩ <;> rw [krog_delo _ _ _ v e]
    · rw [abs_le]; constructor <;> linarith
    · intro k; linarith

example := sklenjena_pot (fun x => x.1) (fun s => (s * (1 - s), 0)) (fun s => 1 - 2 * s) (by norm_num)
  (fun s _ => by convert (hasDerivAt_id' s).mul ((hasDerivAt_id' s).const_sub 1) using 1; ring)
  (Continuous.intervalIntegrable (by fun_prop) _ _)

/-- Razlika toplotnih kapacitet za poljubno snov. U(T, V) je odvedljiva z delnima odvodoma C_V in UV, V(T) je prostornina pri stalnem p
z odvodom V'; C_p je odvod H(T) = U(T, V(T)) + pV(T).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#razlika-kapacitet
besedilo: »$$C_p - C_V = \left[p + \left(\frac{\partial U_\mathrm{m}}{\partial V_\mathrm{m}}\right)_T\right]\left(\frac{\partial V_\mathrm{m}}{\partial T}\right)_p$$« -/
theorem razlika_kapacitet (U : ℝ × ℝ → ℝ) (D : ℝ × ℝ →L[ℝ] ℝ) (V : ℝ → ℝ) (p T V' CV UV Cp : ℝ) (hU : HasFDerivAt U D (T, V T))
    (hC : HasDerivAt (fun t => U (t, V T)) CV T) (hUV : HasDerivAt (fun v => U (T, v)) UV (V T)) (hV : HasDerivAt V V' T)
    (hH : HasDerivAt (fun t => U (t, V t) + p * V t) Cp T) : Cp - CV = (p + UV) * V' := by
  have a : CV = D (1, 0) := hC.unique (hU.comp_hasDerivAt T ((hasDerivAt_id T).prodMk (hasDerivAt_const T (V T))))
  have b : UV = D (0, 1) := hUV.unique (hU.comp_hasDerivAt (V T) ((hasDerivAt_const (V T) T).prodMk (hasDerivAt_id (V T))))
  have c : Cp = D (1, V') + p * V' := hH.unique ((hU.comp_hasDerivAt T ((hasDerivAt_id T).prodMk hV)).add (hV.const_mul p))
  have d : D (1, V') = D (1, 0) + V' * D (0, 1) := by
    rw [← smul_eq_mul, ← map_smul, ← map_add]; simp
  rw [c, d, a, b]; ring

example := razlika_kapacitet (fun x => x.1) (ContinuousLinearMap.fst ℝ ℝ ℝ) (fun t => t) 1 1 1 1 0 2 hasFDerivAt_fst (hasDerivAt_id 1)
  (hasDerivAt_const 1 1) (hasDerivAt_id 1) (by convert (hasDerivAt_id (1 : ℝ)).const_mul 2 using 1 <;> [(ext t; simp; ring); norm_num])

/-- Za idealni plin je U funkcija same T, zato (∂U/∂V)_T = 0, in V = RT/p, torej (∂V/∂T)_p = R/p; ostane Mayerjeva zveza.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#razlika-kapacitet-plin
besedilo: »Pri idealnem plinu je prvi odvod nič, drugi pa $R/p$, in ostane Mayerjeva zveza.« -/
theorem razlika_plin (p R T : ℝ) (hp : p ≠ 0) : HasDerivAt (fun t => R * t / p) (R / p) T ∧ (p + 0) * (R / p) = R ∧
    (∀ (U : ℝ → ℝ) (V : ℝ), HasDerivAt (fun _ : ℝ => U T) 0 V) ∧
    ∀ (U : ℝ → ℝ) (CV Cp : ℝ), HasDerivAt U CV T → HasDerivAt (fun t => U t + p * (R * t / p)) Cp T → Cp - CV = R := by
  have d : HasDerivAt (fun t => R * t / p) (R / p) T := by simpa using ((hasDerivAt_id T).const_mul R).div_const p
  have e : (p + 0) * (R / p) = R := by rw [add_zero]; field_simp
  refine ⟨d, e, fun U V => hasDerivAt_const V (U T), fun U CV Cp hU hH => ?_⟩
  rw [hH.unique (hU.add (d.const_mul p))]
  linear_combination e

example := (razlika_plin 1 1 1 one_ne_zero).2.2.2 (fun t => 2 * t) 2 3 (by simpa using (hasDerivAt_id' (1 : ℝ)).const_mul 2)
  (by convert (hasDerivAt_id' (1 : ℝ)).const_mul 3 using 1 <;> [(ext t; ring); norm_num])

/-- Drugo delo pri stalnem tlaku.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#drugo-delo
besedilo: »Izrek $\Delta H = Q_p$ takrat ne velja več: pri stalnem tlaku je $\Delta H = Q_p + W_\mathrm{drugo}$.« -/
theorem drugo_delo (U₁ U₂ p V₁ V₂ Qp Wd : ℝ) (h : Prvi (U₂ - U₁) Qp (Delo (fun _ => p) V₁ V₂ + Wd)) :
    Ent U₂ p V₂ - Ent U₁ p V₁ = Qp + Wd ∧ (Wd ≠ 0 → Ent U₂ p V₂ - Ent U₁ p V₁ ≠ Qp) := by
  have e : Ent U₂ p V₂ - Ent U₁ p V₁ = Qp + Wd := by rw [Prvi, delo_stalen] at h; unfold Ent; linarith
  exact ⟨e, fun hw => by rw [e]; simpa using hw⟩

example := (drugo_delo 0 4 1 1 2 4 1 (by rw [delo_stalen]; norm_num [Prvi])).2 one_ne_zero

/-! ## Preveri se -/

/-- Preveri se, raztapljanje z mešanjem in brez: med istima stanjema je vsota Q + W enaka; kdor prejme več dela, prejme manj toplote.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#preveri-raztapljanje
besedilo: »$U$ je funkcija stanja. Vsota $Q + W$ je v obeh poskusih enaka, čeprav sta posamezna člena različna.« -/
theorem preveri_raztapljanje (U₁ U₂ Q W Q' W' : ℝ) (h : Prvi (U₂ - U₁) Q W) (h' : Prvi (U₂ - U₁) Q' W') (hw : W < W') :
    Q + W = Q' + W' ∧ Q' < Q := by unfold Prvi at h h'; constructor <;> linarith

example := preveri_raztapljanje 0 1 1 0 0 1 (by norm_num [Prvi]) (by norm_num [Prvi]) (by norm_num)

/-- Preveri se, vrstni red oddanega dela: vakuum < en korak < dva koraka < reverzibilno (p₂ < pm < p₁, V = nRT/p).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#preveri-vrstni-red
besedilo: »Večji ko je zunanji tlak med potjo, več dela plin odda. V vakuumu je $p_\mathrm{ex} = 0$, pri reverzibilni spremembi pa je zunanji tlak vedno največji možen, skoraj enak tlaku plina.« -/
theorem preveri_vrstni_red (n R T p₁ pm p₂ : ℝ) (hK : 0 < n * R * T) (h₂ : 0 < p₂) (hm : p₂ < pm) (h₁ : pm < p₁) :
    -Delo (fun _ => 0) (n * R * T / p₁) (n * R * T / p₂) < -Delo (fun _ => p₂) (n * R * T / p₁) (n * R * T / p₂) ∧
    -Delo (fun _ => p₂) (n * R * T / p₁) (n * R * T / p₂) <
      -(Delo (fun _ => pm) (n * R * T / p₁) (n * R * T / pm) + Delo (fun _ => p₂) (n * R * T / pm) (n * R * T / p₂)) ∧
    -(Delo (fun _ => pm) (n * R * T / p₁) (n * R * T / pm) + Delo (fun _ => p₂) (n * R * T / pm) (n * R * T / p₂)) <
      -Delo (tlak n R T) (n * R * T / p₁) (n * R * T / p₂) := by
  have pm0 := h₂.trans hm
  have p10 := pm0.trans h₁
  set K := n * R * T with hKd
  rw [(delo_rev n R T (K / p₁) (K / p₂) (by positivity) (by positivity)).2, delo_korak K p₁ p₂ p10.ne' h₂.ne',
    delo_korak K p₁ pm p10.ne' pm0.ne', delo_korak K pm p₂ pm0.ne' h₂.ne', delo_stalen, ← hKd,
    show K / p₂ / (K / p₁) = (pm / p₁)⁻¹ * (p₂ / pm)⁻¹ by field_simp, Real.log_mul (by positivity) (by positivity), Real.log_inv,
    Real.log_inv]
  have a1 : pm / p₁ < 1 := (div_lt_one p10).2 h₁
  have b1 : p₂ / pm < 1 := (div_lt_one pm0).2 hm
  have a := Real.log_lt_sub_one_of_pos (div_pos pm0 p10) a1.ne
  have b := Real.log_lt_sub_one_of_pos (div_pos h₂ pm0) b1.ne
  have c : p₂ / p₁ = pm / p₁ * (p₂ / pm) := by field_simp
  refine ⟨?_, ?_, ?_⟩
  · have : p₂ / p₁ < 1 := (div_lt_one p10).2 (hm.trans h₁)
    nlinarith [mul_pos hK (sub_pos.2 this)]
  · rw [c]; nlinarith [mul_pos hK (mul_pos (sub_pos.2 a1) (sub_pos.2 b1))]
  · nlinarith [mul_pos hK (sub_pos.2 a), mul_pos hK (sub_pos.2 b)]

example := preveri_vrstni_red 1 1 1 10 4 1 (by norm_num) one_pos (by norm_num) (by norm_num)

/-- Preveri se, pot A → B → C v diagramu: delo je −1600 J.
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#preveri-diagram
besedilo: »Od A do B je $W = -4\cdot10^5 \cdot 4\cdot10^{-3}\,\mathrm{J} = -1600\,\mathrm{J}$, od B do C se prostornina ne spremeni in dela ni.« -/
theorem preveri_diagram (pz : ℝ → ℝ) : Delo (fun _ => 4 * bar) (2 * L) (6 * L) = -4 * 10 ^ 5 * (4 * 10 ^ (-3 : ℤ)) ∧
    Delo (fun _ => 4 * bar) (2 * L) (6 * L) = -1600 ∧ Delo pz (6 * L) (6 * L) = 0 ∧
    Delo (fun _ => 4 * bar) (2 * L) (6 * L) + Delo pz (6 * L) (6 * L) = -1600 ∧ bar * L = 100 := by
  have z : Delo pz (6 * L) (6 * L) = 0 := by simp [Delo]
  rw [z, delo_stalen]; norm_num [bar, L]

/-- Preveri se, žganje apnenca: Δn_g = 1, ΔU ≈ 160,9 kJ (na 0,05 kJ); enačba je urejena (Ca, C, O).
trditev: UNI-ULFKKT-FIZKEM/prvi-zakon-termodinamike#preveri-apnenec
besedilo: »$\Delta n_\mathrm{g} = 1$, torej $\Delta U = 170{,}0\,\mathrm{kJ} - 8{,}314\cdot10^{-3} \cdot 1100\,\mathrm{kJ} \approx 160{,}9\,\mathrm{kJ}$.« -/
theorem preveri_apnenec (dU : ℝ) (h : 170.0 = dU + 1 * (8.314 * 10 ^ (-3 : ℤ)) * 1100) :
    (1 = 1 ∧ 1 = 1 ∧ 3 = 1 + 2) ∧ dU = 170.0 - 8.314 * 10 ^ (-3 : ℤ) * 1100 ∧ |dU - 160.9| ≤ 0.05 := by
  have e : dU = 170.0 - 8.314 * 10 ^ (-3 : ℤ) * 1100 := by linarith
  refine ⟨by norm_num, e, ?_⟩
  rw [e, abs_le]; constructor <;> norm_num

example := preveri_apnenec (170.0 - 8.314 * 10 ^ (-3 : ℤ) * 1100) (by norm_num)

end Evklid.Lekcije.UNI_ULFKKT_FIZKEM.PrviZakonTermodinamike
