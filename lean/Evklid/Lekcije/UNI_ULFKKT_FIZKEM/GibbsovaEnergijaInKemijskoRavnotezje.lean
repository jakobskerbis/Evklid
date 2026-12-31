/-
vir: content/lessons/UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje.md
sha256: 16d6ae784abcd75870312c37341f3b99b6a1515eb1e581bbe973cb102a5f7192
Model: količine so realna števila v osnovnih enotah SI (J, mol, K), tlaki v aktivnostih so v bar, enote so izpuščene; `R0` = 8,314,
`K t` = t + 273,15. Naravni zakoni so predpostavke izrekov: prvi zakon `Prvi dU Q W` (dU = Q + W), drugi zakon `Drugi dS Q T`
(dS ≥ Q/T), dU = T dS − p dV za stalno sestavo, plinska enačba, dG/dT = −S. Kemijski potencial je `mu` = μ° + RT ln a (enačba iz lekcije,
za idealno zmes in topljence privzeta), `dGr` = Σ ν_i μ_i, `Qr` = Π a_i^ν_i. `Kr` = exp(−ΔrG°/RT); da je to kvocient Q v ravnotežju, dokaže
izrek `konstanta`. `Gz` je Gibbsova energija idealne zmesi A in B glede na čisti A. »≈« je dokazan z mejo napake.
Ni v Leanu: drugi zakon in μ = μ° + RT ln a kot naravna zakona, reakcija v čaši brez dela, ukrivljenost van 't Hoffovega grafa pri
Δ_rC_p ≠ 0, fugativnost in koeficienti aktivnosti, razvijanje beljakovin pri ohlajanju, hitrost reakcij, delovanje encimov
in celice (ustaljeno stanje), uporabe v stroki, zgodbe, risbe in interaktivna skica.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.UNI_ULFKKT_FIZKEM.GibbsovaEnergijaInKemijskoRavnotezje

open Filter Topology

/-- Številska vrednost plinske konstante v lekciji. -/
noncomputable def R0 : ℝ := 8.314
/-- Absolutna temperatura za t stopinj Celzija. -/
noncomputable def K (t : ℝ) : ℝ := t + 273.15
/-- Prvi zakon: dU = Q + W (prejeta toplota in prejeto delo). -/
def Prvi (dU Q W : ℝ) : Prop := dU = Q + W
/-- Drugi zakon (Clausiusova neenačba) za sistem, ki prejme toploto Q pri temperaturi T. -/
def Drugi (dS Q T : ℝ) : Prop := Q / T ≤ dS
/-- Gibbsova energija po definiciji. -/
noncomputable def G (H T S : ℝ) : ℝ := H - T * S
/-- Kemijski potencial pri aktivnosti a. -/
noncomputable def mu (R T μ0 a : ℝ) : ℝ := μ0 + R * T * Real.log a
/-- Reakcijska vsota Σ ν_i μ_i. -/
noncomputable def dGr {ι : Type} [Fintype ι] (ν μ : ι → ℝ) : ℝ := ∑ i, ν i * μ i
/-- Kvocient reakcije Π a_i^ν_i. -/
noncomputable def Qr {ι : Type} [Fintype ι] (ν a : ι → ℝ) : ℝ := ∏ i, a i ^ ν i
/-- Konstanta ravnotežja iz standardne reakcijske Gibbsove energije. -/
noncomputable def Kr (R T g : ℝ) : ℝ := Real.exp (-g / (R * T))
/-- Gibbsova energija mola idealne zmesi z deležem ξ snovi B; čisti A ima 0, čisti B ima g. -/
noncomputable def Gz (RT g ξ : ℝ) : ℝ := ξ * g + RT * ((1 - ξ) * Real.log (1 - ξ) + ξ * Real.log ξ)

/-! ## Orodje -/

/-- Meje za logaritem: y = 2^k · r z r ≥ 1, ln r iz vrste za ln((1+x)/(1−x)).
pomozno -/
theorem ln_ocena {y a b : ℝ} (k : ℤ) (hy : 1 ≤ y / 2 ^ k := by norm_num)
    (ha : a ≤ k * 0.69314718 - |(k : ℝ)| * 1e-8 +
      2 * ∑ i ∈ Finset.range 8, ((y / 2 ^ k - 1) / (y / 2 ^ k + 1)) ^ (2 * i + 1) / (2 * i + 1) := by norm_num [Finset.sum_range_succ])
    (hb : k * 0.69314718 + |(k : ℝ)| * 1e-8 +
      2 * ((∑ i ∈ Finset.range 8, ((y / 2 ^ k - 1) / (y / 2 ^ k + 1)) ^ (2 * i + 1) / (2 * i + 1)) +
        ((y / 2 ^ k - 1) / (y / 2 ^ k + 1)) ^ (2 * 8 + 1) / (1 - ((y / 2 ^ k - 1) / (y / 2 ^ k + 1)) ^ 2)) ≤ b := by
      norm_num [Finset.sum_range_succ]) : a ≤ Real.log y ∧ Real.log y ≤ b := by
  have p : (0 : ℝ) < 2 ^ k := by positivity
  have ey : Real.log y = k * Real.log 2 + Real.log (y / 2 ^ k) := by
    rw [← Real.log_zpow, ← Real.log_mul p.ne' (by linarith), mul_div_cancel₀ _ p.ne']
  generalize y / 2 ^ k = r at *
  have h0 : 0 ≤ (r - 1) / (r + 1) := div_nonneg (by linarith) (by linarith)
  have h1 : (r - 1) / (r + 1) < 1 := by rw [div_lt_one (by linarith)]; linarith
  have e : (1 + (r - 1) / (r + 1)) / (1 - (r - 1) / (r + 1)) = r := by
    have : r + 1 ≠ 0 := by linarith
    field_simp
    ring_nf
  have l := Real.sum_range_le_log_div h0 h1 8
  have u := Real.log_div_le_sum_range_add h0 h1 8
  rw [e] at l u
  have t : |(k : ℝ) * (Real.log 2 - 0.69314718)| ≤ |(k : ℝ)| * 1e-8 := by
    rw [abs_mul]
    refine mul_le_mul_of_nonneg_left ?_ (abs_nonneg _)
    have := Real.log_two_gt_d9; have := Real.log_two_lt_d9
    rw [abs_le]; constructor <;> linarith
  rw [abs_le] at t
  rw [ey]
  constructor <;> linarith [t.1, t.2]

/-- Meje za eksponentno funkcijo iz mej za logaritem.
pomozno -/
theorem exp_ocena {x a b : ℝ} (u v : ℝ) (hu : u ≤ x := by norm_num) (hv : x ≤ v := by norm_num)
    (a0 : 0 < a := by norm_num) (b0 : 0 < b := by norm_num) (ha : Real.log a ≤ u) (hb : v ≤ Real.log b) :
    a ≤ Real.exp x ∧ Real.exp x ≤ b :=
  ⟨(Real.log_le_iff_le_exp a0).1 (ha.trans hu), (Real.le_log_iff_exp_le b0).1 (hv.trans hb)⟩

/-- pomozno -/
theorem okoli {x c e : ℝ} (h : c - e ≤ x ∧ x ≤ c + e) : |x - c| ≤ e := abs_le.2 ⟨by linarith [h.1], by linarith [h.2]⟩

/-- pomozno -/
theorem okoli_obrat {x c e : ℝ} (h0 : 0 < c - e) (he : 0 ≤ e) (h : 1 / (c + e) ≤ x ∧ x ≤ 1 / (c - e)) : |1 / x - c| ≤ e := by
  have p : 0 < x := lt_of_lt_of_le (by have : 0 < c + e := by linarith
                                       positivity) h.1
  refine okoli ⟨?_, ?_⟩
  · rw [le_div_iff₀ p]; have := (le_div_iff₀ h0).1 h.2; linarith
  · rw [div_le_iff₀ p]; have := (div_le_iff₀ (by linarith : 0 < c + e)).1 h.1; linarith

/-- pomozno -/
theorem iz_ln {k x : ℝ} (hk : 0 < k) (h : Real.log k = x) : k = Real.exp x := by rw [← h, Real.exp_log hk]

/-- Prirastek funkcije z odvodom (H + C(t − T₁))/(R t²).
pomozno -/
theorem prirastek (f : ℝ → ℝ) (R H C T₁ T₂ : ℝ) (hR : R ≠ 0) (h₁ : 0 < T₁) (h₂ : 0 < T₂)
    (h : ∀ t ∈ Set.uIcc T₁ T₂, HasDerivAt f ((H + C * (t - T₁)) / (R * t ^ 2)) t) :
    f T₂ - f T₁ = -(H / R) * (1 / T₂ - 1 / T₁) + C / R * (Real.log (T₂ / T₁) + T₁ / T₂ - 1) := by
  have p : ∀ t ∈ Set.uIcc T₁ T₂, 0 < t := fun t ht => lt_of_lt_of_le (lt_min h₁ h₂) ht.1
  have d : ∀ t ∈ Set.uIcc T₁ T₂, HasDerivAt (fun t => -((H - C * T₁) / R) * t⁻¹ + C / R * Real.log t)
      ((H + C * (t - T₁)) / (R * t ^ 2)) t := by
    intro t ht
    have := (p t ht).ne'
    convert ((hasDerivAt_inv this).const_mul (-((H - C * T₁) / R))).add ((Real.hasDerivAt_log this).const_mul (C / R)) using 1
    field_simp; ring
  have c : IntervalIntegrable (fun t => (H + C * (t - T₁)) / (R * t ^ 2)) MeasureTheory.volume T₁ T₂ := by
    refine ContinuousOn.intervalIntegrable (ContinuousOn.div (by fun_prop) (by fun_prop) fun t ht => ?_)
    have := (p t ht).ne'
    positivity
  rw [← intervalIntegral.integral_eq_sub_of_hasDerivAt h c, intervalIntegral.integral_eq_sub_of_hasDerivAt d c,
    Real.log_div h₂.ne' h₁.ne']
  field_simp; ring

/-- pomozno -/
theorem kr {R T g x : ℝ} (h : -g / (R * T) = x) : Kr R T g = Real.exp x := by rw [Kr, h]

/-- pomozno -/
theorem kr_poz (R T g : ℝ) : 0 < Kr R T g := Real.exp_pos _

/-! ## Razlaga 1 do 3 -/

/-- 1. Entropija okolice: iz prvega zakona pri stalnem tlaku je q = dH, zato je vsota entropij ≥ 0 natanko tedaj, ko je dH − T dS ≤ 0.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#okolica
besedilo: »okolica jo odda, zato je $\mathrm{d}S_\mathrm{ok} = -\mathrm{d}H/T$.« -/
theorem okolica (dU q p dV dH dS dSok T : ℝ) (hT : 0 < T) (h₁ : Prvi dU q (-(p * dV))) (hH : dH = dU + p * dV) (ho : dSok = -q / T) :
    q = dH ∧ dSok = -dH / T ∧ (0 ≤ dS + dSok ↔ dH - T * dS ≤ 0) ∧ (0 < dS + dSok ↔ dH - T * dS < 0) := by
  have hq : q = dH := by rw [Prvi] at h₁; linarith
  have e : dS + dSok = (T * dS - dH) / T := by rw [ho, hq]; field_simp; ring
  refine ⟨hq, by rw [ho, hq], ?_, ?_⟩
  · rw [e, le_div_iff₀ hT]; constructor <;> intro h <;> linarith
  · rw [e, lt_div_iff₀ hT]; constructor <;> intro h <;> linarith

example := okolica 1 2 1 1 2 3 (-2) 1 one_pos (by norm_num [Prvi]) (by norm_num) (by norm_num)

/-- 1. Pri stalni temperaturi je dG = dH − T dS (tudi za končno spremembo, 3. razdelek).
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#sprememba-g
besedilo: »Pri stalni temperaturi je $\mathrm{d}G = \mathrm{d}H - T\,\mathrm{d}S$« -/
theorem sprememba (H₁ H₂ S₁ S₂ T : ℝ) : G H₂ T S₂ - G H₁ T S₁ = (H₂ - H₁) - T * (S₂ - S₁) := by unfold G; ring

/-- 1. Merilo spontanosti: iz prvega in drugega zakona pri stalnih T in p ter samo prostorninskem delu je ΔG ≤ 0, enačaj velja natanko
pri reverzibilni spremembi, pri vsaki drugi se G zmanjša.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#merilo
besedilo: »za vsako spremembo velja $\mathrm{d}G \le 0$. Pri spontani spremembi se $G$ zmanjša« -/
theorem merilo (U₁ U₂ V₁ V₂ S₁ S₂ p q T : ℝ) (hT : 0 < T) (h₁ : Prvi (U₂ - U₁) q (-(p * (V₂ - V₁)))) (h₂ : Drugi (S₂ - S₁) q T) :
    G (U₂ + p * V₂) T S₂ - G (U₁ + p * V₁) T S₁ ≤ 0 ∧
    (G (U₂ + p * V₂) T S₂ - G (U₁ + p * V₁) T S₁ = 0 ↔ S₂ - S₁ = q / T) ∧
    (q / T < S₂ - S₁ → G (U₂ + p * V₂) T S₂ < G (U₁ + p * V₁) T S₁) := by
  rw [Prvi] at h₁
  have e : G (U₂ + p * V₂) T S₂ - G (U₁ + p * V₁) T S₁ = q - T * (S₂ - S₁) := by unfold G; linarith
  rw [Drugi, div_le_iff₀ hT] at h₂
  refine ⟨by rw [e]; linarith, ?_, fun h => ?_⟩
  · rw [e, eq_div_iff hT.ne']; constructor <;> intro h <;> linarith
  · rw [div_lt_iff₀ hT] at h; linarith

example := (merilo 0 1 0 1 0 3 1 2 1 one_pos (by norm_num [Prvi]) (by norm_num [Drugi])).2.2 (by norm_num)

/-- 1. Hitro preverjanje: sprememba, pri kateri entropija sistema pade, je dovoljena natanko tedaj, ko entropija okolice naraste vsaj za
toliko; okolica tedaj prejme toploto −dH > 0. Dovolj oddane toplote obstaja pri vsakem padcu.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#padec-entropije
besedilo: »da, če okolica dobi dovolj toplote; tako zmrzuje voda« -/
theorem padec_entropije (dS T : ℝ) (hT : 0 < T) (hS : dS < 0) :
    (∀ dH, dH - T * dS ≤ 0 ↔ -dS ≤ -dH / T) ∧ (∀ dH, dH - T * dS ≤ 0 → 0 < -dH) ∧ ∃ dH, dH - T * dS < 0 := by
  have n := mul_neg_of_pos_of_neg hT hS
  refine ⟨fun dH => ?_, fun dH h => by linarith, T * dS - 1, by linarith⟩
  rw [le_div_iff₀ hT]; constructor <;> intro h <;> linarith

example := (padec_entropije (-1) 1 one_pos (by norm_num)).2.1 (-2) (by norm_num)

/-- 2. Neprostorninsko delo w' iz obeh zakonov; enačaj natanko pri reverzibilni izvedbi q = T ΔS.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#najvecje-delo
besedilo: »$$w' \ge \Delta G.$$« -/
theorem delo (U₁ U₂ V₁ V₂ S₁ S₂ p q w T : ℝ) (hT : 0 < T) (h₁ : Prvi (U₂ - U₁) q (-(p * (V₂ - V₁)) + w)) (h₂ : Drugi (S₂ - S₁) q T) :
    (U₂ + p * V₂) - (U₁ + p * V₁) = q + w ∧ G (U₂ + p * V₂) T S₂ - G (U₁ + p * V₁) T S₁ ≤ w ∧
    (w = G (U₂ + p * V₂) T S₂ - G (U₁ + p * V₁) T S₁ ↔ q = T * (S₂ - S₁)) := by
  rw [Prvi] at h₁
  have e : G (U₂ + p * V₂) T S₂ - G (U₁ + p * V₁) T S₁ = q + w - T * (S₂ - S₁) := by unfold G; linarith
  rw [Drugi, div_le_iff₀ hT] at h₂
  refine ⟨by linarith, by rw [e]; linarith, ?_⟩
  rw [e]; constructor <;> intro h <;> linarith

example := delo 0 1 0 1 0 3 1 1 1 1 one_pos (by norm_num [Prvi]) (by norm_num [Drugi])

/-- 2. Pri ΔG = −30 kJ je iz obeh zakonov w' ≥ −30 kJ, oddano delo −w' največ 30 kJ, in 30 kJ natanko pri reverzibilni izvedbi q = T ΔS.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#trideset
besedilo: »sistem lahko odda **največ** $30\,\mathrm{kJ}$ neprostorninskega dela« -/
theorem trideset (U₁ U₂ V₁ V₂ S₁ S₂ p q w T : ℝ) (hT : 0 < T) (h₁ : Prvi (U₂ - U₁) q (-(p * (V₂ - V₁)) + w)) (h₂ : Drugi (S₂ - S₁) q T)
    (hG : G (U₂ + p * V₂) T S₂ - G (U₁ + p * V₁) T S₁ = -30) : -30 ≤ w ∧ -w ≤ 30 ∧ (-w = 30 ↔ q = T * (S₂ - S₁)) := by
  have d := delo U₁ U₂ V₁ V₂ S₁ S₂ p q w T hT h₁ h₂
  rw [hG] at d
  refine ⟨d.2.1, by linarith [d.2.1], Iff.trans ?_ d.2.2⟩
  constructor <;> intro h <;> linarith

example := trideset 0 (-20) 0 0 0 10 1 0 (-20) 1 one_pos (by norm_num [Prvi]) (by norm_num [Drugi]) (by norm_num [G])

/-- 3. Prvi vrstici tabele.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#tabela-vedno
besedilo: »| $-$ | $+$ | pri vsaki $T$ | | $+$ | $-$ | pri nobeni $T$ |« -/
theorem tabela_vedno (H S : ℝ) : (H < 0 → 0 < S → ∀ T > 0, H - T * S < 0) ∧ (0 < H → S < 0 → ∀ T > 0, ¬H - T * S < 0) := by
  refine ⟨fun h s T hT => ?_, fun h s T hT => ?_⟩
  · have := mul_pos hT s; linarith
  · have := mul_neg_of_pos_of_neg hT s; linarith

example := (tabela_vedno (-1) 1).1 (by norm_num) one_pos 1 one_pos
example := (tabela_vedno 1 (-1)).2 one_pos (by norm_num) 1 one_pos

/-- 3. Zadnji vrstici tabele: predznak se zamenja pri T = ΔH/ΔS.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#tabela-meja
besedilo: »V zadnjih dveh vrsticah se predznak zamenja pri temperaturi $T = \Delta H/\Delta S$« -/
theorem tabela_meja (H S T : ℝ) : (H < 0 → S < 0 → (H - T * S < 0 ↔ T < H / S) ∧ 0 < H / S) ∧
    (0 < H → 0 < S → (H - T * S < 0 ↔ H / S < T) ∧ 0 < H / S) ∧ (S ≠ 0 → (H - T * S = 0 ↔ T = H / S)) := by
  refine ⟨fun h s => ⟨?_, div_pos_of_neg_of_neg h s⟩, fun h s => ⟨?_, div_pos h s⟩, fun s => ?_⟩
  · rw [lt_div_iff_of_neg s]; constructor <;> intro h <;> linarith
  · rw [div_lt_iff₀ s]; constructor <;> intro h <;> linarith
  · rw [eq_div_iff s]; constructor <;> intro h <;> linarith

example := (tabela_meja (-1) (-1) 1).1 (by norm_num) (by norm_num)
example := (tabela_meja 1 1 1).2.1 one_pos one_pos
example := (tabela_meja 1 1 1).2.2 one_ne_zero

/-- 3. Beljakovina: 30,3 kJ/mol pri 37 °C, meja pri 334,4 K oziroma 61 °C; razvita oblika prevlada natanko nad mejo.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#beljakovina
besedilo: »$$\Delta G^\circ = 418 - 310{,}15 \cdot 1{,}25 = 30{,}3\,\mathrm{kJ/mol}.$$« -/
theorem beljakovina : |(418 - 310.15 * 1.25 : ℝ) - 30.3| ≤ 0.05 ∧ (418 / 1.25 : ℝ) = 334.4 ∧ |(334.4 - 273.15 : ℝ) - 61| ≤ 0.5 ∧
    ∀ T : ℝ, 418 - T * 1.25 < 0 ↔ 334.4 < T := by
  refine ⟨by rw [abs_le]; constructor <;> norm_num, by norm_num, by rw [abs_le]; constructor <;> norm_num, fun T => ?_⟩
  constructor <;> intro h <;> linarith

/-- 3. Odstotek napake v entropiji spremeni rezultat za 3,88 kJ/mol.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#odstotek
besedilo: »če entropijo določiš le za odstotek narobe, se $\Delta G^\circ$ pri telesni temperaturi spremeni za skoraj $4\,\mathrm{kJ/mol}$.« -/
theorem odstotek : 3.8 < |(418 - 310.15 * (1.25 * 1.01) : ℝ) - (418 - 310.15 * 1.25)| ∧
    |(418 - 310.15 * (1.25 * 1.01) : ℝ) - (418 - 310.15 * 1.25)| < 4 := by
  rw [show (418 - 310.15 * (1.25 * 1.01) : ℝ) - (418 - 310.15 * 1.25) = -3.876875 by norm_num, abs_neg]
  rw [abs_of_pos (by norm_num)]; constructor <;> norm_num

/-- 3. Pri 334,4 K je ΔG° = 0, torej K = 1 in delež razvite oblike K/(1 + K) je polovica.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#polovica
besedilo: »Pri $418/1{,}25 = 334{,}4\,\mathrm{K}$, torej pri $61\,^\circ\mathrm{C}$, je razvite in zvite oblike enako.« -/
theorem polovica (R : ℝ) : Kr R 334.4 (G 418 334.4 1.25) = 1 ∧ Kr R 334.4 (G 418 334.4 1.25) / (1 + Kr R 334.4 (G 418 334.4 1.25)) = 1 / 2 := by
  have e : Kr R 334.4 (G 418 334.4 1.25) = 1 := by rw [Kr, show G 418 334.4 1.25 = 0 by norm_num [G]]; simp
  exact ⟨e, by rw [e]; norm_num⟩

/-- 3, premisli. Pri ΔS > 0 člen −T ΔS z rastočo T pada; pri 334,4 K je po velikosti enak entalpijskemu, nad njo večji.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#entropijski-clen
besedilo: »člen $-T\Delta S^\circ$ z rastočo $T$ postaja bolj negativen. Pri $334{,}4\,\mathrm{K}$ dohiti entalpijskega, nad njo prevlada.« -/
theorem entropijski_clen : (∀ S T₁ T₂ : ℝ, 0 < S → T₁ < T₂ → -(T₂ * S) < -(T₁ * S)) ∧ (334.4 * 1.25 : ℝ) = 418 ∧
    ∀ T : ℝ, 334.4 < T → 418 < T * 1.25 :=
  ⟨fun _ _ _ hS h => neg_lt_neg (mul_lt_mul_of_pos_right h hS), by norm_num, fun T h => by linarith⟩

example := entropijski_clen.1 1 1 2 one_pos (by norm_num)
example := entropijski_clen.2.2 335 (by norm_num)

/-! ## Razlaga 4 in 5 -/

/-- 4. Tvorbene vrednosti: g_i je Gibbsova energija mola snovi, gf_i razlika do elementov (g0), e_ij število atomov. Ker reakcija ohranja
elemente, je Σ ν g = Σ ν gf; dvojni zapis enačbe vrednost podvoji.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#tvorbene
besedilo: »$$\Delta_\mathrm{r}G^\circ = \sum_i \nu_i\,\Delta_\mathrm{f}G_i^\circ$$« -/
theorem tvorbene {ι κ : Type} [Fintype ι] [Fintype κ] (ν g gf : ι → ℝ) (e : ι → κ → ℝ) (g0 : κ → ℝ)
    (hf : ∀ i, gf i = g i - ∑ j, e i j * g0 j) (hb : ∀ j, ∑ i, ν i * e i j = 0) :
    dGr ν g = ∑ i, ν i * gf i ∧ dGr (fun i => 2 * ν i) g = 2 * dGr ν g := by
  have z : ∑ i, ν i * ∑ j, e i j * g0 j = 0 := by
    simp_rw [Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_eq_zero fun j _ => ?_
    simp_rw [← mul_assoc]
    rw [← Finset.sum_mul, hb, zero_mul]
  constructor
  · simp_rw [hf, mul_sub]
    rw [Finset.sum_sub_distrib, z, sub_zero, dGr]
  · simp only [dGr, Finset.mul_sum, mul_assoc]

example := tvorbene (ι := Fin 2) (κ := Unit) (![1, -1]) (![5, 3]) (![4, 2]) (fun _ _ => 1) (fun _ => 1)
  (fun i => by fin_cases i <;> norm_num) (fun _ => by norm_num [Fin.sum_univ_two])

/-- 4. Drugi način: iz g_i = H_i − T S_i.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#iz-entalpije
besedilo: »$$\Delta_\mathrm{r}G^\circ = \Delta_\mathrm{r}H^\circ - T\,\Delta_\mathrm{r}S^\circ$$« -/
theorem iz_entalpije {ι : Type} [Fintype ι] (ν H S : ι → ℝ) (T : ℝ) :
    dGr ν (fun i => G (H i) T (S i)) = ∑ i, ν i * H i - T * ∑ i, ν i * S i := by
  rw [dGr, Finset.mul_sum, ← Finset.sum_sub_distrib]
  exact Finset.sum_congr rfl fun i _ => by unfold G; ring

/-- 5. Stalna sestava: vzdolž poljubne poti s, na kateri je dU = T dS − p dV, je dG = V dp − S dT.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#diferencial-g
besedilo: »$$\mathrm{d}G = V\,\mathrm{d}p - S\,\mathrm{d}T.$$« -/
theorem diferencial (U p V T S : ℝ → ℝ) (p' V' T' S' s : ℝ) (hp : HasDerivAt p p' s) (hV : HasDerivAt V V' s) (hT : HasDerivAt T T' s)
    (hS : HasDerivAt S S' s) (hU : HasDerivAt U (T s * S' - p s * V') s) :
    HasDerivAt (fun r => G (U r + p r * V r) (T r) (S r)) (V s * p' - S s * T') s := by
  unfold G
  convert (hU.add (hp.mul hV)).sub (hT.mul hS) using 1
  ring

example := diferencial (fun _ => 1) (fun _ => 1) (fun _ => 1) (fun _ => 1) (fun _ => 1) 0 0 0 0 0 (hasDerivAt_const _ _)
  (hasDerivAt_const _ _) (hasDerivAt_const _ _) (hasDerivAt_const _ _) (by simpa using hasDerivAt_const (0 : ℝ) (1 : ℝ))

/-- 5. Idealni plin, V_m = RT/p: integral od p° do p je razlika molske Gibbsove energije g pri stalni T (dg = V_m dp, iz `diferencial`);
pri p > p° ima plin večjo.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#stisnjen-plin
besedilo: »Integral od $p^\circ$ do $p$ je $RT\ln(p/p^\circ)$: stisnjen plin ima večjo Gibbsovo energijo.« -/
theorem stisnjen_plin (Vm : ℝ → ℝ) (R T p0 p : ℝ) (hR : 0 < R) (hT : 0 < T) (h0 : 0 < p0) (hp : 0 < p) (hV : ∀ x, Vm x = R * T / x)
    (g : ℝ → ℝ) (hg : ∀ x ∈ Set.uIcc p0 p, HasDerivAt g (Vm x) x) :
    ∫ x in p0..p, Vm x = R * T * Real.log (p / p0) ∧ g p - g p0 = R * T * Real.log (p / p0) ∧ (p0 < p → g p0 < g p) := by
  have e : ∫ x in p0..p, Vm x = R * T * Real.log (p / p0) := by
    simp only [hV, div_eq_mul_inv (R * T)]
    rw [intervalIntegral.integral_const_mul, integral_inv_of_pos h0 hp]
  have d : g p - g p0 = R * T * Real.log (p / p0) := by
    rw [← e, intervalIntegral.integral_eq_sub_of_hasDerivAt hg]
    rw [show Vm = fun x => R * T / x from funext hV]
    refine ContinuousOn.intervalIntegrable (ContinuousOn.div (by fun_prop) (by fun_prop) fun x hx => ?_)
    exact (lt_of_lt_of_le (lt_min h0 hp) hx.1).ne'
  refine ⟨e, d, fun h => ?_⟩
  have := mul_pos (mul_pos hR hT) (Real.log_pos ((one_lt_div h0).2 h))
  linarith

example := (stisnjen_plin (fun x => 1 * 1 / x) 1 1 1 2 one_pos one_pos one_pos two_pos (fun _ => rfl) Real.log (fun x hx => by
  have : 0 < x := lt_of_lt_of_le (by norm_num) hx.1
  simpa using Real.hasDerivAt_log this.ne')).2.2 (by norm_num)

/-- 5. Naklon krivulje G(ξ): G je odvedljiva funkcija množin s parcialnimi odvodi μ_i, množine so n_i + ν_i ξ.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#naklon
besedilo: »$$\Delta_\mathrm{r}G = \sum_i \nu_i\,\mu_i$$« -/
theorem naklon {ι : Type} [Fintype ι] (Gf : (ι → ℝ) → ℝ) (n ν μ : ι → ℝ) (ξ : ℝ)
    (h : HasFDerivAt Gf (∑ i, μ i • (ContinuousLinearMap.proj i : (ι → ℝ) →L[ℝ] ℝ)) (fun i => n i + ν i * ξ)) :
    HasDerivAt (fun x => Gf (fun i => n i + ν i * x)) (dGr ν μ) ξ := by
  have d : HasDerivAt (fun x : ℝ => fun i => n i + ν i * x) ν ξ :=
    hasDerivAt_pi.2 fun i => by simpa using ((hasDerivAt_id' ξ).const_mul (ν i)).const_add (n i)
  exact (h.comp_hasDerivAt ξ d).congr_deriv (by simp [dGr, sum_apply, mul_comm])

example := naklon (ι := Unit) (fun n => n ()) (fun _ => 1) (fun _ => 1) (fun _ => 1) 0
  (by simpa using hasFDerivAt_apply (𝕜 := ℝ) () (fun _ : Unit => (1 : ℝ)))

/-- 5. Vstavimo μ_i = μ_i° + RT ln a_i: vsota ν ln a je logaritem kvocienta. Pri vseh aktivnostih 1 ostane ΔrG°.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#kvocient
besedilo: »$$\Delta_\mathrm{r}G = \Delta_\mathrm{r}G^\circ + RT\ln Q.$$« -/
theorem kvocient {ι : Type} [Fintype ι] (ν μ0 a : ι → ℝ) (R T : ℝ) (ha : ∀ i, 0 < a i) :
    ∑ i, ν i * Real.log (a i) = Real.log (Qr ν a) ∧ dGr ν (fun i => mu R T (μ0 i) (a i)) = dGr ν μ0 + R * T * Real.log (Qr ν a) ∧
    dGr ν (fun i => mu R T (μ0 i) 1) = dGr ν μ0 := by
  have e : ∑ i, ν i * Real.log (a i) = Real.log (Qr ν a) := by
    rw [Qr, Real.log_prod fun i _ => (Real.rpow_pos_of_pos (ha i) _).ne']
    exact Finset.sum_congr rfl fun i _ => (Real.log_rpow (ha i) _).symm
  refine ⟨e, ?_, by simp [mu]⟩
  rw [← e, dGr, dGr, Finset.mul_sum, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun i _ => by unfold mu; ring

example := kvocient (ι := Unit) (fun _ => 1) (fun _ => 1) (fun _ => 1) 1 1 (fun _ => one_pos)

/-- Naloga 3 (c): snov, ki se po reakciji obnovi (ν = 0, encim), ne spremeni ΔrG° in s tem ne K.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#encim
besedilo: »encim pa se po reakciji obnovi in v njej ne nastopa. $K$ se ne spremeni.« -/
theorem encim {ι : Type} [Fintype ι] (ν μ0 : Option ι → ℝ) (R T : ℝ) (h : ν none = 0) :
    dGr ν μ0 = dGr (fun i => ν (some i)) (fun i => μ0 (some i)) ∧
      Kr R T (dGr ν μ0) = Kr R T (dGr (fun i => ν (some i)) (fun i => μ0 (some i))) := by
  have e : dGr ν μ0 = dGr (fun i => ν (some i)) (fun i => μ0 (some i)) := by simp [dGr, Fintype.sum_option, h]
  exact ⟨e, by rw [e]⟩

example := encim (ι := Unit) (fun _ => 0) (fun _ => 1) 1 1 rfl

/-! ## Razlaga 6: ravnotežje -/

/-- 6. V ravnotežju je naklon 0; tedaj je kvocient enak exp(−ΔrG°/RT) in obratno.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#konstanta
besedilo: »$$\Delta_\mathrm{r}G^\circ = -RT\ln K$$« -/
theorem konstanta {ι : Type} [Fintype ι] (ν μ0 a : ι → ℝ) (R T : ℝ) (hR : 0 < R) (hT : 0 < T) (ha : ∀ i, 0 < a i) :
    (dGr ν (fun i => mu R T (μ0 i) (a i)) = 0 ↔ dGr ν μ0 = -(R * T * Real.log (Qr ν a))) ∧
    (dGr ν (fun i => mu R T (μ0 i) (a i)) = 0 ↔ Qr ν a = Kr R T (dGr ν μ0)) := by
  have p : 0 < Qr ν a := Finset.prod_pos fun i _ => Real.rpow_pos_of_pos (ha i) _
  have c : 0 < R * T := mul_pos hR hT
  rw [(kvocient ν μ0 a R T ha).2.1]
  have a₁ : dGr ν μ0 + R * T * Real.log (Qr ν a) = 0 ↔ dGr ν μ0 = -(R * T * Real.log (Qr ν a)) := by
    constructor <;> intro h <;> linarith
  refine ⟨a₁, a₁.trans ⟨fun h => ?_, fun h => ?_⟩⟩
  · rw [Kr, h, neg_neg, mul_div_cancel_left₀ _ c.ne', Real.exp_log p]
  · rw [h, Kr, Real.log_exp]; field_simp

example := konstanta (ι := Unit) (fun _ => 1) (fun _ => 1) (fun _ => 1) 1 1 one_pos one_pos (fun _ => one_pos)

/-- 6 in naloga 3 (a), 3. korak: če je G vzdolž reakcije pri dosegu ξ najmanjša, je naklon ΔrG = 0, kvocient je K in ΔrG° = −RT ln Q.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#najmanjsa-g
besedilo: »V ravnotežju je $G$ najmanjša, zato $\Delta_\mathrm{r}G = 0$, aktivnosti so ravnotežne in $Q = K$.« -/
theorem najmanjsa {ι : Type} [Fintype ι] (Gf : (ι → ℝ) → ℝ) (n ν μ0 a : ι → ℝ) (R T ξ : ℝ) (hR : 0 < R) (hT : 0 < T) (ha : ∀ i, 0 < a i)
    (h : HasFDerivAt Gf (∑ i, mu R T (μ0 i) (a i) • (ContinuousLinearMap.proj i : (ι → ℝ) →L[ℝ] ℝ)) (fun i => n i + ν i * ξ))
    (hm : IsLocalMin (fun x => Gf (fun i => n i + ν i * x)) ξ) :
    dGr ν (fun i => mu R T (μ0 i) (a i)) = 0 ∧ Qr ν a = Kr R T (dGr ν μ0) ∧ dGr ν μ0 = -(R * T * Real.log (Qr ν a)) := by
  have z := hm.hasDerivAt_eq_zero (naklon Gf n ν _ ξ h)
  have k := konstanta ν μ0 a R T hR hT ha
  exact ⟨z, k.2.1 z, k.1.1 z⟩

example := najmanjsa (ι := Unit) (fun n => n () ^ 2) (fun _ => 0) (fun _ => 1) (fun _ => 0) (fun _ => 1) 1 1 0 one_pos one_pos (fun _ => one_pos)
  (by simpa [mu] using (hasFDerivAt_apply (𝕜 := ℝ) () (fun _ : Unit => (0 : ℝ))).pow 2)
  (Eventually.of_forall fun x => by simpa using sq_nonneg x)

/-- 6. Priročna oblika in smer: Q < K v desno, Q > K v levo, Q = K ravnotežje.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#smer
besedilo: »**Smer:** pri $Q < K$ v desno, pri $Q > K$ v levo.« -/
theorem smer (R T g Q : ℝ) (hR : 0 < R) (hT : 0 < T) (hQ : 0 < Q) :
    g + R * T * Real.log Q = R * T * Real.log (Q / Kr R T g) ∧ (g + R * T * Real.log Q < 0 ↔ Q < Kr R T g) ∧
    (0 < g + R * T * Real.log Q ↔ Kr R T g < Q) ∧ (g + R * T * Real.log Q = 0 ↔ Q = Kr R T g) := by
  have c : 0 < R * T := mul_pos hR hT
  have k : 0 < Kr R T g := Real.exp_pos _
  have lk : R * T * Real.log (Kr R T g) = -g := by rw [Kr, Real.log_exp]; field_simp
  have e : g + R * T * Real.log Q = R * T * (Real.log Q - Real.log (Kr R T g)) := by rw [mul_sub, lk]; ring
  refine ⟨by rw [e, Real.log_div hQ.ne' k.ne'], ?_, ?_, ?_⟩
  · rw [e, ← neg_pos, ← mul_neg, mul_pos_iff_of_pos_left c, neg_pos, sub_neg, Real.log_lt_log_iff hQ k]
  · rw [e, mul_pos_iff_of_pos_left c, sub_pos, Real.log_lt_log_iff k hQ]
  · rw [e, mul_eq_zero, or_iff_right c.ne', sub_eq_zero]
    exact ⟨fun h => Real.log_injOn_pos hQ k h, fun h => by rw [← h]⟩

example := smer 1 1 1 1 one_pos one_pos one_pos

/-- 6. Priročna oblika.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#q-proti-k
besedilo: »$$\Delta_\mathrm{r}G = RT\ln\frac{Q}{K}.$$« -/
theorem q_proti_k (R T g Q k : ℝ) (hQ : 0 < Q) (hk : 0 < k) (h : g = -(R * T * Real.log k)) :
    g + R * T * Real.log Q = R * T * Real.log (Q / k) := by rw [h, Real.log_div hQ.ne' hk.ne']; ring

example := q_proti_k 1 1 0 1 1 one_pos one_pos (by simp)

/-- 6. Krivulja G zmesi iz kemijskih potencialov; krajišči sta 0 in ΔrG°, vmes visi pod daljico.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#pod-daljico
besedilo: »Mešanje zniža $G$, zato krivulja visi pod njo in ima dno **vmes**.« -/
theorem pod_daljico (R T μA μB ξ : ℝ) (hR : 0 < R) (hT : 0 < T) (h0 : 0 < ξ) (h1 : ξ < 1) :
    (1 - ξ) * mu R T μA (1 - ξ) + ξ * mu R T μB ξ - μA = Gz (R * T) (μB - μA) ξ ∧ Gz (R * T) (μB - μA) 0 = 0 ∧
    Gz (R * T) (μB - μA) 1 = μB - μA ∧ Gz (R * T) (μB - μA) ξ < ξ * (μB - μA) := by
  refine ⟨by unfold mu Gz; ring, by simp [Gz], by simp [Gz], ?_⟩
  have a := mul_neg_of_pos_of_neg (sub_pos.2 h1) (Real.log_neg (sub_pos.2 h1) (by linarith))
  have b := mul_neg_of_pos_of_neg h0 (Real.log_neg h0 h1)
  have := mul_neg_of_pos_of_neg (mul_pos hR hT) (add_neg a b)
  unfold Gz; linarith

example := pod_daljico 1 1 1 1 (1 / 2) one_pos one_pos (by norm_num) (by norm_num)

/-- 6. Naklon krivulje pri deležu ξ je ΔrG° + RT ln Q s Q = ξ/(1 − ξ).
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#naklon-zmesi
besedilo: »naklon v izbrani točki pa $\Delta_\mathrm{r}G$ (drugačen pri vsaki sestavi).« -/
theorem naklon_zmesi (RT g ξ : ℝ) (h0 : 0 < ξ) (h1 : ξ < 1) : HasDerivAt (Gz RT g) (g + RT * Real.log (ξ / (1 - ξ))) ξ := by
  have a := (Real.hasDerivAt_mul_log (sub_pos.2 h1).ne').comp ξ ((hasDerivAt_id' ξ).const_sub 1)
  have b := Real.hasDerivAt_mul_log h0.ne'
  refine (((hasDerivAt_id' ξ).mul_const g).add ((a.add b).const_mul RT)).congr_deriv ?_
  rw [Real.log_div h0.ne' (sub_pos.2 h1).ne']; ring

example := naklon_zmesi 1 1 (1 / 2) (by norm_num) (by norm_num)

/-- 6. Dno doline je pri ξ₀ = K/(1 + K), strogo med 0 in 1 (popolne pretvorbe ni); tam je K = ξ₀/(1 − ξ₀), levo je naklon negativen, desno
pozitiven, in G je tam najmanjša na vsem intervalu.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#dno
besedilo: »Levo od dna je naklon negativen in reakcija teče v desno, desno od dna je pozitiven in teče nazaj.« -/
theorem dno (R T g ξ₀ : ℝ) (hR : 0 < R) (hT : 0 < T) (h : ξ₀ = Kr R T g / (1 + Kr R T g)) :
    (0 < ξ₀ ∧ ξ₀ < 1 ∧ Kr R T g = ξ₀ / (1 - ξ₀)) ∧
    (∀ ξ, 0 < ξ → ξ < 1 → (g + R * T * Real.log (ξ / (1 - ξ)) < 0 ↔ ξ < ξ₀) ∧ (0 < g + R * T * Real.log (ξ / (1 - ξ)) ↔ ξ₀ < ξ)) ∧
    ∀ ξ ∈ Set.Icc (0 : ℝ) 1, ξ ≠ ξ₀ → Gz (R * T) g ξ₀ < Gz (R * T) g ξ := by
  have k : 0 < Kr R T g := Real.exp_pos _
  have a0 : 0 < ξ₀ := by rw [h]; positivity
  have a1 : ξ₀ < 1 := by rw [h, div_lt_one (by linarith)]; linarith
  have s : ∀ ξ, 0 < ξ → ξ < 1 →
      (g + R * T * Real.log (ξ / (1 - ξ)) < 0 ↔ ξ < ξ₀) ∧ (0 < g + R * T * Real.log (ξ / (1 - ξ)) ↔ ξ₀ < ξ) := by
    intro ξ h0 h1
    have q : 0 < 1 - ξ := sub_pos.2 h1
    have t := smer R T g (ξ / (1 - ξ)) hR hT (div_pos h0 q)
    refine ⟨t.2.1.trans ?_, t.2.2.1.trans ?_⟩
    · rw [h, div_lt_iff₀ q, lt_div_iff₀ (by linarith)]; constructor <;> intro h <;> linarith
    · rw [h, lt_div_iff₀ q, div_lt_iff₀ (by linarith)]; constructor <;> intro h <;> linarith
  have c : Continuous (Gz (R * T) g) := by
    unfold Gz
    have m := Real.continuous_mul_log
    have m' : Continuous fun ξ : ℝ => (1 - ξ) * Real.log (1 - ξ) := m.comp (continuous_const.sub continuous_id)
    exact (continuous_id.mul continuous_const).add (continuous_const.mul (m'.add m))
  refine ⟨⟨a0, a1, ?_⟩, s, fun ξ hξ hn => ?_⟩
  · rw [h]; field_simp; ring
  · rcases lt_or_gt_of_ne hn with l | l
    · refine strictAntiOn_of_deriv_neg (convex_Icc 0 ξ₀) c.continuousOn (fun x hx => ?_) ⟨hξ.1, l.le⟩ ⟨a0.le, le_rfl⟩ l
      rw [interior_Icc] at hx
      have x1 : x < 1 := hx.2.trans a1
      rw [(naklon_zmesi (R * T) g x hx.1 x1).deriv]
      exact (s x hx.1 x1).1.2 hx.2
    · refine strictMonoOn_of_deriv_pos (convex_Icc ξ₀ 1) c.continuousOn (fun x hx => ?_) ⟨le_rfl, a1.le⟩ ⟨l.le, hξ.2⟩ l
      rw [interior_Icc] at hx
      have x0 : 0 < x := a0.trans hx.1
      rw [(naklon_zmesi (R * T) g x x0 hx.2).deriv]
      exact (s x x0 hx.2).2.2 hx.1

example := (dno 1 1 1 _ one_pos one_pos rfl).2.1 (1 / 2) (by norm_num) (by norm_num)
example := (dno 1 1 1 _ one_pos one_pos rfl).2.2 1 ⟨zero_le_one, le_rfl⟩ (dno 1 1 1 _ one_pos one_pos rfl).1.2.1.ne'

/-- 6. Če čisti B spustimo (manjša ΔrG°), se dno pomakne proti čistemu B, a ga ne doseže.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#premik-dna
besedilo: »Dno se pomakne k čistemu B, vendar ga nikoli ne doseže« -/
theorem premik_dna (R T g g' : ℝ) (hR : 0 < R) (hT : 0 < T) (h : g' < g) :
    Kr R T g / (1 + Kr R T g) < Kr R T g' / (1 + Kr R T g') ∧ Kr R T g' / (1 + Kr R T g') < 1 := by
  have k : 0 < Kr R T g := Real.exp_pos _
  have k' : 0 < Kr R T g' := Real.exp_pos _
  have l : Kr R T g < Kr R T g' := Real.exp_lt_exp.2 (div_lt_div_of_pos_right (by linarith) (mul_pos hR hT))
  refine ⟨?_, by rw [div_lt_one (by linarith)]; linarith⟩
  rw [div_lt_div_iff₀ (by linarith) (by linarith)]; linarith

example := premik_dna 1 1 2 (-6) one_pos one_pos (by norm_num)

/-- 6. Pri 2 kJ/mol in 25 °C je K = 0,45 (na 0,005) in delež B 0,31 (na 0,005).
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#tretjina
besedilo: »Pri standardni vrednosti $2\,\mathrm{kJ/mol}$ je $K = 0{,}45$ in $\xi = 0{,}45/1{,}45 = 0{,}31$.« -/
theorem tretjina : |Kr R0 (K 25) 2000 - 0.45| ≤ 0.005 ∧ |(0.45 / 1.45 : ℝ) - 0.31| ≤ 0.005 ∧
    |Kr R0 (K 25) 2000 / (1 + Kr R0 (K 25) 2000) - 0.31| ≤ 0.005 := by
  have h : |Kr R0 (K 25) 2000 - 0.45| ≤ 0.005 := (by rw [kr (x := -2000/(8.314*298.15)) (by norm_num [R0, K])]; exact okoli (exp_ocena (-0.8078359) (-0.8058358) (ha := (ln_ocena (a := -0.8096820) (b := -0.8078359) (-2)).2) (hb := (ln_ocena (a := -0.8058358) (b := -0.7874568) (-2)).1)))
  refine ⟨h, by rw [abs_le]; constructor <;> norm_num, ?_⟩
  rw [abs_le] at h
  have p : 0 < 1 + Kr R0 (K 25) 2000 := by linarith [h.1]
  refine okoli ⟨?_, ?_⟩
  · rw [le_div_iff₀ p]; linarith [h.1]
  · rw [div_le_iff₀ p]; linarith [h.2]

/-- 6. Tabela konstant pri 25 °C (na polovico zadnjega mesta) in RT = 2,479 kJ/mol.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#tabela-konstant
besedilo: »| $-10$ | $56$ | | $0$ | $1$ | | $+10$ | $0{,}018$ |« -/
theorem tabela_konstant : |R0 * K 25 / 1000 - 2.479| ≤ 0.0005 ∧ |Kr R0 (K 25) (-20000) - 3200| ≤ 50 ∧ |Kr R0 (K 25) (-10000) - 56| ≤ 0.5 ∧
    Kr R0 (K 25) 0 = 1 ∧ |Kr R0 (K 25) 10000 - 0.018| ≤ 0.0005 ∧ |Kr R0 (K 25) 20000 - 0.00031| ≤ 0.000005 := by
  refine ⟨by rw [abs_le]; constructor <;> norm_num [R0, K], (by rw [kr (x := 20000/(8.314*298.15)) (by norm_num [R0, K])]; exact okoli (exp_ocena (8.0673580) (8.0693581) (ha := (ln_ocena (a := 8.0551567) (b := 8.0673580) 11).2) (hb := (ln_ocena (a := 8.0693581) (b := 8.0864113) 11).1))),
    (by rw [kr (x := 10000/(8.314*298.15)) (by norm_num [R0, K])]; exact okoli (exp_ocena (4.0331790) (4.0342099) (ha := (ln_ocena (a := 4.0163820) (b := 4.0331790) 5).2) (hb := (ln_ocena (a := 4.0342099) (b := 4.0342417) 5).1))),
    by simp [Kr], (by rw [kr (x := -10000/(8.314*298.15)) (by norm_num [R0, K])]; exact okoli (exp_ocena (-4.0351791) (-4.0331790) (ha := (ln_ocena (a := -4.0455554) (b := -4.0351791) (-6)).2) (hb := (ln_ocena (a := -4.0331790) (b := -3.9899835) (-6)).1))),
    (by rw [kr (x := -20000/(8.314*298.15)) (by norm_num [R0, K])]; exact okoli (exp_ocena (-8.0693581) (-8.0673580) (ha := (ln_ocena (a := -8.0951998) (b := -8.0693581) (-12)).2) (hb := (ln_ocena (a := -8.0673580) (b := -8.0629369) (-12)).1)))⟩

/-- 6. Sprememba za RT ln 10 pomeni faktor 10; pri 25 °C je to 5,7 kJ/mol (na 0,05).
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#faktor-deset
besedilo: »Vsakih $5{,}7\,\mathrm{kJ/mol}$ ($RT\ln 10$) spremeni $K$ za faktor $10$.« -/
theorem faktor_deset : (∀ R T g : ℝ, R * T ≠ 0 → Kr R T (g - R * T * Real.log 10) = 10 * Kr R T g) ∧
    |R0 * K 25 * Real.log 10 - 5700| ≤ 50 := by
  constructor
  · intro R T g h
    rw [Kr, show -(g - R * T * Real.log 10) / (R * T) = Real.log 10 + -g / (R * T) by
      rw [neg_sub, sub_div, mul_div_cancel_left₀ _ h]; ring, Real.exp_add,
      Real.exp_log (by norm_num), Kr]
  · have h := (ln_ocena 3 : (2.3025848 : ℝ) ≤ Real.log (10) ∧ Real.log (10) ≤ 2.3025853)
    rw [R0, K, abs_le]; constructor <;> linarith [h.1, h.2]

example := faktor_deset.1 1 1 1 (by norm_num)

/-- 6, premisli. Ko gre Q proti 0, gre ΔrG proti −∞; nekaj produkta zato nastane vedno.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#samo-reaktanti
besedilo: »Brez produktov je $Q = 0$, zato $\ln Q$ pada proti $-\infty$ in je $\Delta_\mathrm{r}G$ negativna.« -/
theorem samo_reaktanti (R T g : ℝ) (hR : 0 < R) (hT : 0 < T) :
    Tendsto (fun Q => g + R * T * Real.log Q) (𝓝[>] 0) atBot ∧ ∀ᶠ Q in 𝓝[>] 0, g + R * T * Real.log Q < 0 := by
  have t : Tendsto (fun Q => g + R * T * Real.log Q) (𝓝[>] 0) atBot :=
    tendsto_atBot_add_const_left _ g (Real.tendsto_log_nhdsGT_zero.const_mul_atBot (mul_pos hR hT))
  exact ⟨t, t.eventually_lt_atBot 0⟩

example := samo_reaktanti 1 1 1 one_pos one_pos

/-! ## Razlaga 7 in 8 -/

/-- 7. Seštevanje reakcij: ΔrG° se seštejejo, konstante se množijo.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#sklopitev
besedilo: »$G$ je funkcija stanja, zato se pri seštevanju reakcij $\Delta_\mathrm{r}G^\circ$ seštevajo, konstante pa množijo.« -/
theorem sklopitev {ι : Type} [Fintype ι] (ν₁ ν₂ μ0 : ι → ℝ) (R T : ℝ) : dGr (fun i => ν₁ i + ν₂ i) μ0 = dGr ν₁ μ0 + dGr ν₂ μ0 ∧
    Kr R T (dGr (fun i => ν₁ i + ν₂ i) μ0) = Kr R T (dGr ν₁ μ0) * Kr R T (dGr ν₂ μ0) := by
  have e : dGr (fun i => ν₁ i + ν₂ i) μ0 = dGr ν₁ μ0 + dGr ν₂ μ0 := by simp only [dGr, add_mul, Finset.sum_add_distrib]
  refine ⟨e, ?_⟩
  rw [e, Kr, Kr, Kr, ← Real.exp_add]; congr 1; ring

/-- 8. Logaritem konstante iz entalpije in entropije.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#ln-k
besedilo: »$$\ln K = -\frac{\Delta_\mathrm{r}H^\circ}{RT} + \frac{\Delta_\mathrm{r}S^\circ}{R}$$« -/
theorem ln_k (R T H S k : ℝ) (hR : R ≠ 0) (hT : T ≠ 0) (h : H - T * S = -(R * T * Real.log k)) :
    Real.log k = -(H / (R * T)) + S / R := by
  have e : Real.log k = -(H - T * S) / (R * T) := by rw [h]; field_simp
  rw [e]; field_simp; ring

example := ln_k 1 1 0 0 1 one_ne_zero one_ne_zero (by simp)

/-- 8. Gibbs-Helmholtzova enačba iz (∂G/∂T)_p = −S in G = H − TS.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#gibbs-helmholtz
besedilo: »$$\left(\frac{\partial (G/T)}{\partial T}\right)_p = -\frac{H}{T^2}.$$« -/
theorem gibbs_helmholtz (g : ℝ → ℝ) (T H S : ℝ) (hT : T ≠ 0) (hd : HasDerivAt g (-S) T) (hg : g T = G H T S) :
    HasDerivAt (fun t => g t / t) (-(H / T ^ 2)) T := by
  convert hd.div (hasDerivAt_id' T) hT using 1
  rw [hg, G]; field_simp; ring

example := gibbs_helmholtz (fun _ => 1) 1 1 0 one_ne_zero (by simpa using hasDerivAt_const (1 : ℝ) (1 : ℝ)) (by norm_num [G])

/-- Naloga 3 (b), koraka 4 in 5: odvod količnika in poenostavitev desne strani.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#odvod-kolicnika
besedilo: »$$-\frac{T\Delta_\mathrm{r}S^\circ + \Delta_\mathrm{r}G^\circ}{T^2} = -\frac{\Delta_\mathrm{r}H^\circ}{T^2}$$« -/
theorem odvod_kolicnika (g : ℝ → ℝ) (T H S g' : ℝ) (hT : T ≠ 0) (hd : HasDerivAt g g' T) (hS : g' = -S) (hg : g T = G H T S) :
    HasDerivAt (fun t => g t / t) (1 / T * g' - g T / T ^ 2) T ∧ 1 / T * g' - g T / T ^ 2 = -((T * S + g T) / T ^ 2) ∧
    -((T * S + g T) / T ^ 2) = -(H / T ^ 2) := by
  refine ⟨?_, by rw [hS]; field_simp; ring, by rw [hg, G]; ring⟩
  convert hd.div (hasDerivAt_id' T) hT using 1
  field_simp

example := odvod_kolicnika (fun _ => 1) 1 1 0 0 one_ne_zero (hasDerivAt_const _ _) (by norm_num) (by norm_num [G])

/-- 8. Van 't Hoffova enačba: ΔrG°(t) = −Rt ln K(t) v okolici T, odvod ΔrG° je −ΔrS°. Stalna entalpija ni predpostavljena.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#vant-hoff
besedilo: »$$\frac{\mathrm{d}\ln K}{\mathrm{d}T} = \frac{\Delta_\mathrm{r}H^\circ}{RT^2}$$« -/
theorem vant_hoff (g k : ℝ → ℝ) (R T H S : ℝ) (hR : R ≠ 0) (hT : T ≠ 0) (hk : ∀ᶠ t in 𝓝 T, g t = -(R * t * Real.log (k t)))
    (hd : HasDerivAt g (-S) T) (hg : g T = G H T S) : HasDerivAt (fun t => Real.log (k t)) (H / (R * T ^ 2)) T := by
  have h := (gibbs_helmholtz g T H S hT hd hg).const_mul (-1 / R)
  have e : (fun t => Real.log (k t)) =ᶠ[𝓝 T] fun t => -1 / R * (g t / t) := by
    filter_upwards [hk, eventually_ne_nhds hT] with t a b
    rw [a]; field_simp
  convert h.congr_of_eventuallyEq e using 1
  field_simp

example := vant_hoff (fun _ => 0) (fun _ => 1) 1 1 0 0 one_ne_zero one_ne_zero (Eventually.of_forall fun t => by simp)
  (by simpa using hasDerivAt_const (1 : ℝ) (0 : ℝ)) (by norm_num [G])

/-- 8. Pri stalnih ΔrH° in ΔrS° je odvod izraza za ln K po T enak ΔrH°/(RT²).
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#odvod-ln-k
besedilo: »$$\frac{\mathrm{d}\ln K}{\mathrm{d}T} = \frac{\Delta_\mathrm{r}H^\circ}{RT^2}$$« -/
theorem odvod_ln_k (H S R T : ℝ) (hR : R ≠ 0) (hT : T ≠ 0) : HasDerivAt (fun t => -(H / (R * t)) + S / R) (H / (R * T ^ 2)) T := by
  convert ((hasDerivAt_inv hT).const_mul (-(H / R))).add_const (S / R) using 1
  · funext t; rw [← div_div]; ring
  · field_simp

example := odvod_ln_k 1 1 1 1 one_ne_zero one_ne_zero

/-- 8. Integrirana oblika pri stalni entalpiji.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#integrirana
besedilo: »$$\ln\frac{K_2}{K_1} = -\frac{\Delta_\mathrm{r}H^\circ}{R}\left(\frac{1}{T_2} - \frac{1}{T_1}\right).$$« -/
theorem integrirana (k : ℝ → ℝ) (R H T₁ T₂ : ℝ) (hR : R ≠ 0) (h₁ : 0 < T₁) (h₂ : 0 < T₂) (k₁ : 0 < k T₁) (k₂ : 0 < k T₂)
    (h : ∀ t ∈ Set.uIcc T₁ T₂, HasDerivAt (fun t => Real.log (k t)) (H / (R * t ^ 2)) t) :
    Real.log (k T₂ / k T₁) = -(H / R) * (1 / T₂ - 1 / T₁) := by
  have := prirastek (fun t => Real.log (k t)) R H 0 T₁ T₂ hR h₁ h₂ (by simpa using h)
  rw [Real.log_div k₂.ne' k₁.ne', this]; ring

example := integrirana (fun _ => 1) 1 0 1 2 one_ne_zero one_pos two_pos one_pos one_pos
  (fun t _ => by simpa using hasDerivAt_const t (0 : ℝ))

/-- 8. Smer vpliva temperature.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#vpliv-temperature
besedilo: »pri endotermni reakciji $K$ s temperaturo raste, pri eksotermni pada.« -/
theorem vpliv_temperature (R H T₁ T₂ k₁ k₂ : ℝ) (hR : 0 < R) (h₁ : 0 < T₁) (h₂ : T₁ < T₂) (a₁ : 0 < k₁) (a₂ : 0 < k₂)
    (h : Real.log (k₂ / k₁) = -(H / R) * (1 / T₂ - 1 / T₁)) : (0 < H → k₁ < k₂) ∧ (H < 0 → k₂ < k₁) ∧ (H = 0 → k₂ = k₁) := by
  have d : 1 / T₂ - 1 / T₁ < 0 := sub_neg.2 (one_div_lt_one_div_of_lt h₁ h₂)
  rw [Real.log_div a₂.ne' a₁.ne'] at h
  refine ⟨fun p => ?_, fun p => ?_, fun p => ?_⟩
  · have := mul_pos_of_neg_of_neg (neg_neg_of_pos (div_pos p hR)) d
    exact (Real.log_lt_log_iff a₁ a₂).1 (by linarith)
  · have := mul_neg_of_pos_of_neg (neg_pos.2 (div_neg_of_neg_of_pos p hR)) d
    exact (Real.log_lt_log_iff a₂ a₁).1 (by linarith)
  · rw [p, zero_div, neg_zero, zero_mul] at h
    exact Real.log_injOn_pos a₂ a₁ (by linarith)

example := (vpliv_temperature 1 0 1 2 1 1 one_pos one_pos (by norm_num) one_pos one_pos (by simp)).2.2 rfl
example := (vpliv_temperature 1 2 1 2 1 (Real.exp 1) one_pos one_pos (by norm_num) one_pos (Real.exp_pos _) (by norm_num)).1 two_pos
example := (vpliv_temperature 1 (-2) 1 2 1 (Real.exp (-1)) one_pos one_pos (by norm_num) one_pos (Real.exp_pos _) (by norm_num)).2.1
  (by norm_num)

/-- Bolj natančno: Kirchhoffova entalpija H + ΔC_p(T − T₁) doda popravek δ.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#toplotna-kapaciteta
besedilo: »$$\delta = \frac{\Delta_\mathrm{r}C_p}{R}\left(\ln\frac{T_2}{T_1} + \frac{T_1}{T_2} - 1\right).$$« -/
theorem toplotna_kapaciteta (k : ℝ → ℝ) (R H C T₁ T₂ : ℝ) (hR : R ≠ 0) (h₁ : 0 < T₁) (h₂ : 0 < T₂) (k₁ : 0 < k T₁) (k₂ : 0 < k T₂)
    (h : ∀ t ∈ Set.uIcc T₁ T₂, HasDerivAt (fun t => Real.log (k t)) ((H + C * (t - T₁)) / (R * t ^ 2)) t) :
    Real.log (k T₂ / k T₁) = -(H / R) * (1 / T₂ - 1 / T₁) + C / R * (Real.log (T₂ / T₁) + T₁ / T₂ - 1) := by
  rw [Real.log_div k₂.ne' k₁.ne']
  exact prirastek (fun t => Real.log (k t)) R H C T₁ T₂ hR h₁ h₂ h

example := toplotna_kapaciteta (fun _ => 1) 1 0 0 1 2 one_ne_zero one_pos two_pos one_pos one_pos
  (fun t _ => by simpa using hasDerivAt_const t (0 : ℝ))

/-! ## Primer 1 -/

/-- Primer 1: ΔrG° = −40,7 kJ/mol (na 0,05), RT = 2579 J/mol.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#dna-energija
besedilo: »$$\Delta_\mathrm{r}G^\circ = -326 + 310{,}15 \cdot 0{,}920 = -40{,}7\,\mathrm{kJ/mol}$$« -/
theorem dna_energija : G (-326) (K 37) (-0.920) = -326 + 310.15 * 0.920 ∧ (-326 + 310.15 * 0.920 : ℝ) = -40.662 ∧
    |(-40.662 : ℝ) - -40.7| ≤ 0.05 ∧ |R0 * K 37 - 2579| ≤ 0.5 := by
  refine ⟨by norm_num [G, K], by norm_num, ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num [R0, K]

/-- Primer 1: ln K = 15,77 (na 0,005) in K = 7,1 · 10⁶ (na 5 · 10⁴).
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#dna-konstanta
besedilo: »Iz $\ln K = 40\,662/2579 = 15{,}77$ sledi $K = 7{,}1 \cdot 10^{6}$« -/
theorem dna_konstanta : |(40662 / 2579 : ℝ) - 15.77| ≤ 0.005 ∧ |Real.log (Kr R0 (K 37) (-40662)) - 15.77| ≤ 0.005 ∧
    |Kr R0 (K 37) (-40662) - 7.1e6| ≤ 5e4 := by
  refine ⟨by rw [abs_le]; constructor <;> norm_num, ?_, (by rw [kr (x := 40662/(8.314*310.15)) (by norm_num [R0, K])]; exact okoli (exp_ocena (15.7688195) (15.7701009) (ha := (ln_ocena (a := 15.7685371) (b := 15.7688195) 22).2) (hb := (ln_ocena (a := 15.7701009) (b := 15.7826240) 22).1)))⟩
  rw [Kr, Real.log_exp, R0, K, abs_le]; constructor <;> norm_num

/-- Primer 1: meja 354 K oziroma 81 °C (na 0,5); tam je ΔrG° = 0.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#dna-meja
besedilo: »je $T_0 = 326/0{,}920 = 354\,\mathrm{K}$, to je $81\,^\circ\mathrm{C}$.« -/
theorem dna_meja : (∀ T, G (-326) T (-0.920) = 0 ↔ T = 326 / 0.920) ∧ |(326 / 0.920 : ℝ) - 354| ≤ 0.5 ∧
    |(326 / 0.920 - 273.15 : ℝ) - 81| ≤ 0.5 := by
  refine ⟨fun T => ?_, by rw [abs_le]; constructor <;> norm_num, by rw [abs_le]; constructor <;> norm_num⟩
  rw [G, eq_div_iff (by norm_num)]; constructor <;> intro h <;> linarith

/-- Primer 1: razredčeni verigi. Ko je polovica verig A spojena (koncentraciji vijačnice in proste A sta enaki, a) in je prosta B pod
1 mol/L (b < 1), je Q = a/(a b) > 1; ΔrG = 0, torej H − TS + RT ln Q = 0, je tedaj pri nižji temperaturi kot H/S.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#dna-razredcena
besedilo: »V epruveti se razklene že pod $81\,^\circ\mathrm{C}$, ker so verige mnogo bolj razredčene« -/
theorem dna_razredcena (R T H S a b : ℝ) (hR : 0 < R) (hS : S < 0) (hH : H < 0) (ha : 0 < a) (hb : 0 < b) (h1 : b < 1)
    (h : H - T * S + R * T * Real.log (a / (a * b)) = 0) : 1 < a / (a * b) ∧ T < H / S := by
  have hQ : 1 < a / (a * b) := by rw [one_lt_div (mul_pos ha hb)]; exact mul_lt_of_lt_one_right ha h1
  refine ⟨hQ, ?_⟩
  generalize a / (a * b) = Q at *
  have l : 0 < R * Real.log Q := mul_pos hR (Real.log_pos hQ)
  have e : T * (R * Real.log Q - S) = -H := by linarith
  have t : 0 < T := by
    by_contra n
    have := mul_nonpos_of_nonpos_of_nonneg (not_lt.1 n) (by linarith : 0 ≤ R * Real.log Q - S)
    linarith
  rw [lt_div_iff_of_neg hS]
  have := mul_pos t l
  linarith

example := dna_razredcena 1 1 (-2) (-1) 1 (Real.exp (-1)) one_pos (by norm_num) (by norm_num) one_pos (Real.exp_pos _)
  (by rw [← Real.exp_zero]; exact Real.exp_lt_exp.2 (by norm_num)) (by norm_num [Real.log_inv, Real.log_exp])

/-! ## Primer 2 -/

/-- Primer 2, korak 1: snovi po vrsti glukoza, Pi, G6P, voda, ATP, ADP. Vsota fosforilacije in hidrolize ATP nima več Pi in vode, ΔrG'° je
13,8 − 30,5 = −16,7 kJ/mol, kvocient pa [G6P][ADP]/([glukoza][ATP]).
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#glukoza-vsota
besedilo: »Fosfat in voda se pri seštevanju okrajšata« -/
theorem glukoza_vsota (μ0 : Fin 6 → ℝ) (g f x v t d : ℝ) (hg : 0 < g) (ht : 0 < t) (h₁ : dGr ![-1, -1, 1, 1, 0, 0] μ0 = 13.8)
    (h₂ : dGr ![0, 1, 0, -1, -1, 1] μ0 = -30.5) :
    (∀ i, (![-1, -1, 1, 1, 0, 0] : Fin 6 → ℝ) i + (![0, 1, 0, -1, -1, 1] : Fin 6 → ℝ) i = (![-1, 0, 1, 0, -1, 1] : Fin 6 → ℝ) i) ∧
    dGr ![-1, 0, 1, 0, -1, 1] μ0 = -16.7 ∧ Qr ![-1, 0, 1, 0, -1, 1] ![g, f, x, v, t, d] = x * d / (g * t) := by
  have s : ∀ i, (![-1, -1, 1, 1, 0, 0] : Fin 6 → ℝ) i + (![0, 1, 0, -1, -1, 1] : Fin 6 → ℝ) i = (![-1, 0, 1, 0, -1, 1] : Fin 6 → ℝ) i := by
    intro i; fin_cases i <;> norm_num
  refine ⟨s, ?_, ?_⟩
  · rw [← funext s, (sklopitev _ _ μ0 1 1).1, h₁, h₂]; norm_num
  · simp [Qr, Fin.prod_univ_succ, Real.rpow_neg_one]
    field_simp

example := glukoza_vsota (![0, 0, 13.8, 0, 0, -30.5]) 5 1 0.083 1 1.85 0.14 (by norm_num) (by norm_num)
  (by simp [dGr, Fin.sum_univ_succ]) (by simp [dGr, Fin.sum_univ_succ])

/-- Primer 2: vsota −16,7 kJ/mol; K' ≈ 650 (na 5), brez sklopitve 0,0047 (na 0,00005).
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#glukoza-konstanta
besedilo: »zato $\ln K' = 16\,700/2579 = 6{,}48$ in $K' \approx 650$. Brez sklopitve bi bil le $0{,}0047$.« -/
theorem glukoza_konstanta : (13.8 - 30.5 : ℝ) = -16.7 ∧ |(16700 / 2579 : ℝ) - 6.48| ≤ 0.005 ∧ |Kr R0 (K 37) (-16700) - 650| ≤ 5 ∧
    |Kr R0 (K 37) 13800 - 0.0047| ≤ 0.00005 := by
  refine ⟨by norm_num, by rw [abs_le]; constructor <;> norm_num, (by rw [kr (x := 16700/(8.314*310.15)) (by norm_num [R0, K])]; exact okoli (exp_ocena (6.4754149) (6.4774150) (ha := (ln_ocena (a := 6.4692493) (b := 6.4754149) 9).2) (hb := (ln_ocena (a := 6.4774150) (b := 6.4846363) 9).1))),
    (by rw [kr (x := -13800/(8.314*310.15)) (by norm_num [R0, K])]; exact okoli (exp_ocena (-5.3527681) (-5.3507680) (ha := (ln_ocena (a := -5.3708891) (b := -5.3527681) (-8)).2) (hb := (ln_ocena (a := -5.3507680) (b := -5.3496096) (-8)).1)))⟩

/-- Primer 2: kvocient; pretvorba iz mmol/L v mol/L ga ne spremeni.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#glukoza-kvocient
besedilo: »$$Q = \frac{0{,}083 \cdot 0{,}14}{5{,}0 \cdot 1{,}85} = 1{,}26 \cdot 10^{-3}$$« -/
theorem glukoza_kvocient : |(0.083 * 0.14 / (5.0 * 1.85) : ℝ) - 1.26e-3| ≤ 5e-6 ∧
    ∀ a b c d m : ℝ, m ≠ 0 → a * m * (b * m) / (c * m * (d * m)) = a * b / (c * d) := by
  refine ⟨by rw [abs_le]; constructor <;> norm_num, fun a b c d m h => ?_⟩
  rw [show a * m * (b * m) = a * b * (m * m) by ring, show c * m * (d * m) = c * d * (m * m) by ring,
    mul_div_mul_right _ _ (mul_ne_zero h h)]

example := glukoza_kvocient.2 1 1 1 1 1 one_ne_zero

/-- Primer 2: prispevek sestave −17,2 in skupaj −33,9 kJ/mol (na 0,05); Q < K'.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#glukoza-celica
besedilo: »$$\Delta_\mathrm{r}G = -16{,}7 - 17{,}2 = -33{,}9\,\mathrm{kJ/mol}$$« -/
theorem glukoza_celica : |Real.log (0.083 * 0.14 / (5.0 * 1.85)) - -6.68| ≤ 0.005 ∧
    |R0 * K 37 * Real.log (0.083 * 0.14 / (5.0 * 1.85)) / 1000 - -17.2| ≤ 0.05 ∧ (-16.7 - 17.2 : ℝ) = -33.9 ∧
    |(-16700 + R0 * K 37 * Real.log (0.083 * 0.14 / (5.0 * 1.85))) / 1000 - -33.9| ≤ 0.05 ∧
    0.083 * 0.14 / (5.0 * 1.85) < Kr R0 (K 37) (-16700) := by
  have h := (ln_ocena (-10) : (-6.6796513 : ℝ) ≤ Real.log (0.083 * 0.14 / (5.0 * 1.85)) ∧ Real.log (0.083 * 0.14 / (5.0 * 1.85)) ≤ -6.6796508)
  have k := abs_le.1 glukoza_konstanta.2.2.1
  refine ⟨?_, ?_, by norm_num, ?_, lt_of_lt_of_le (by norm_num) (by linarith [k.1] : (645 : ℝ) ≤ _)⟩ <;> rw [abs_le] <;>
    (try simp only [R0, K]) <;> constructor <;> linarith [h.1, h.2]

/-! ## Primer 3 -/

/-- Primer 3: ln K₁ = 10,13 in K₁ = 2,5 · 10⁴ (na 500).
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#metanol-k1
besedilo: »zato $\ln K_1 = 25\,100/2479 = 10{,}13$ in $K_1 = 2{,}5 \cdot 10^{4}$.« -/
theorem metanol_k1 : |R0 * 298.15 - 2479| ≤ 0.5 ∧ |(25100 / 2479 : ℝ) - 10.13| ≤ 0.005 ∧
    |Real.log (Kr R0 298.15 (-25100)) - 10.126| ≤ 0.0005 ∧ |Kr R0 298.15 (-25100) - 2.5e4| ≤ 500 := by
  refine ⟨by rw [abs_le]; constructor <;> norm_num [R0], by rw [abs_le]; constructor <;> norm_num, ?_,
    (by rw [kr (x := 25100/(8.314*298.15)) (by norm_num [R0, K])]; exact okoli (exp_ocena (10.1247893) (10.1267894) (ha := (ln_ocena (a := 10.1064273) (b := 10.1247893) 14).2) (hb := (ln_ocena (a := 10.1267894) (b := 10.1464348) 14).1)))⟩
  rw [Kr, Real.log_exp, R0, abs_le]; constructor <;> norm_num

/-- pomozno -/
theorem metanol_ln (k₂ : ℝ) (h0 : 0 < k₂)
    (h : Real.log (k₂ / Kr R0 298.15 (-25100)) = -(-90500 / R0) * (1 / 500 - 1 / 298.15)) :
    Real.log k₂ = 25100 / (8.314 * 298.15) + 90500 / 8.314 * (1 / 500 - 1 / 298.15) := by
  rw [Real.log_div h0.ne' (kr_poz _ _ _).ne', Kr, Real.log_exp, R0] at h
  rw [sub_eq_iff_eq_add.1 h]; norm_num

/-- Primer 3: razlika obratnih temperatur, 10 885 K, ln K₂ = −4,61 in K₂ = 9,9 · 10⁻³ iz van 't Hoffove enačbe.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#metanol-k2
besedilo: »$$\ln K_2 = 10{,}126 - 10\,885 \cdot 1{,}354 \cdot 10^{-3} = -4{,}61$$« -/
theorem metanol_k2 (k₂ : ℝ) (h0 : 0 < k₂) (h : Real.log (k₂ / Kr R0 298.15 (-25100)) = -(-90500 / R0) * (1 / 500 - 1 / 298.15)) :
    |(1 / 500 - 1 / 298.15 : ℝ) - -1.354e-3| ≤ 5e-7 ∧ |90500 / R0 - 10885| ≤ 0.5 ∧ |(10.126 - 10885 * 1.354e-3 : ℝ) - -4.61| ≤ 0.005 ∧
    |Real.log k₂ - -4.613| ≤ 0.0005 ∧ |k₂ - 9.9e-3| ≤ 5e-5 := by
  have e := metanol_ln k₂ h0 h
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [abs_le]; constructor <;> norm_num
  · rw [abs_le]; constructor <;> norm_num [R0]
  · rw [abs_le]; constructor <;> norm_num
  · rw [e, abs_le]; constructor <;> norm_num
  · rw [iz_ln h0 e]
    exact (okoli (exp_ocena (-4.6140232) (-4.6120231) (ha := (ln_ocena (a := -4.6202849) (b := -4.6140232) (-7)).2) (hb := (ln_ocena (a := -4.6120231) (b := -4.6101817) (-7)).1)) :
      |Real.exp (25100 / (8.314 * 298.15) + 90500 / 8.314 * (1 / 500 - 1 / 298.15)) - 9.9e-3| ≤ 5e-5)

example := metanol_k2 (Real.exp (-(-90500 / R0) * (1 / 500 - 1 / 298.15)) * Kr R0 298.15 (-25100))
  (mul_pos (Real.exp_pos _) (kr_poz _ _ _)) (by rw [mul_div_cancel_right₀ _ (kr_poz _ _ _).ne', Real.log_exp])

/-- Primer 3: Q = 7,4 · 10⁻⁴ in ΔrG = −10,8 kJ/mol (na 0,05), torej v desno.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#metanol-smer
besedilo: »$$\Delta_\mathrm{r}G = 4{,}157 \cdot (-7{,}208 + 4{,}613) = -10{,}8\,\mathrm{kJ/mol}$$« -/
theorem metanol_smer (k₂ : ℝ) (h0 : 0 < k₂) (h : Real.log (k₂ / Kr R0 298.15 (-25100)) = -(-90500 / R0) * (1 / 500 - 1 / 298.15)) :
    |(8.0 / (12 * 30 ^ 2) : ℝ) - 7.4e-4| ≤ 5e-6 ∧ |Real.log (8.0 / (12 * 30 ^ 2)) - -7.208| ≤ 0.0005 ∧
    |(4.157 * (-7.208 + 4.613) : ℝ) - -10.8| ≤ 0.05 ∧ |R0 * 500 * Real.log (8.0 / (12 * 30 ^ 2) / k₂) / 1000 - -10.8| ≤ 0.05 := by
  have e := metanol_ln k₂ h0 h
  have l := (ln_ocena (-11) : (-7.2078601 : ℝ) ≤ Real.log (8.0 / (12 * 30 ^ 2)) ∧ Real.log (8.0 / (12 * 30 ^ 2)) ≤ -7.2078596)
  refine ⟨by rw [abs_le]; constructor <;> norm_num, by rw [abs_le]; constructor <;> linarith [l.1, l.2],
    by rw [abs_le]; constructor <;> norm_num, ?_⟩
  have b : -4.6131 ≤ Real.log k₂ ∧ Real.log k₂ ≤ -4.613 := by rw [e]; constructor <;> norm_num
  rw [Real.log_div (by norm_num) h0.ne', R0, abs_le]; constructor <;> linarith [l.1, l.2, b.1, b.2]

example := metanol_smer (Real.exp (-(-90500 / R0) * (1 / 500 - 1 / 298.15)) * Kr R0 298.15 (-25100))
  (mul_pos (Real.exp_pos _) (kr_poz _ _ _)) (by rw [mul_div_cancel_right₀ _ (kr_poz _ _ _).ne', Real.log_exp])

/-- Primer 3: mejna temperatura iz K = Q je 568 K (na 0,5), to je 295 °C.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#metanol-meja
besedilo: »Na meji je $K = Q$, torej $\ln K = -7{,}208$. Iz van 't Hoffove enačbe dobimo $T = 568\,\mathrm{K}$« -/
theorem metanol_meja (T : ℝ) (h : Real.log (8.0 / (12 * 30 ^ 2) / Kr R0 298.15 (-25100)) = -(-90500 / R0) * (1 / T - 1 / 298.15)) :
    |1 / T - 1.762e-3| ≤ 5e-7 ∧ |T - 568| ≤ 0.5 ∧ |T - 273.15 - 295| ≤ 0.5 := by
  have l := (ln_ocena (-11) : (-7.2078601 : ℝ) ≤ Real.log (8.0 / (12 * 30 ^ 2)) ∧ Real.log (8.0 / (12 * 30 ^ 2)) ≤ -7.2078596)
  rw [Real.log_div (by norm_num) (kr_poz _ _ _).ne', Kr, Real.log_exp, R0] at h
  have e : 1 / T = 1 / 298.15 + 8.314 / 90500 * Real.log (8.0 / (12 * 30 ^ 2)) - 25100 / (90500 * 298.15) := by
    have h' : Real.log (8.0 / (12 * 30 ^ 2)) = -(-90500 / 8.314) * (1 / T - 1 / 298.15) + - -25100 / (8.314 * 298.15) := by linarith
    rw [h']; ring
  have b : 1.76161e-3 ≤ 1 / T ∧ 1 / T ≤ 1.76163e-3 := by
    rw [e]; constructor <;> linarith [l.1, l.2]
  have t : |1 / (1 / T) - 567.66| ≤ 0.01 := okoli_obrat (by norm_num) (by norm_num) ⟨le_trans (by norm_num) b.1, b.2.trans (by norm_num)⟩
  rw [one_div_one_div, abs_le] at t
  refine ⟨?_, ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> linarith [b.1, b.2, t.1, t.2]

example := metanol_meja (1 / (1 / 298.15 + R0 / 90500 * Real.log (8.0 / (12 * 30 ^ 2) / Kr R0 298.15 (-25100))))
  (by rw [one_div_one_div, R0]; ring)

/-- Primer 3: Q iz stehiometričnih števil (−1, −2, 1) je p(CH₃OH)/(p(CO) p(H₂)²); če vse tlake povečamo s-krat (s > 1), se Q zmanjša s²-krat.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#metanol-tlak
besedilo: »Visok tlak pomaga, ker zmanjša $Q$« -/
theorem metanol_tlak (a b c s : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hs : 1 < s) :
    Qr ![-1, -2, 1] ![a, b, c] = c / (a * b ^ 2) ∧
    Qr ![-1, -2, 1] ![s * a, s * b, s * c] = Qr ![-1, -2, 1] ![a, b, c] / s ^ 2 ∧
    Qr ![-1, -2, 1] ![s * a, s * b, s * c] < Qr ![-1, -2, 1] ![a, b, c] := by
  have s0 : 0 < s := one_pos.trans hs
  have q : ∀ x y z : ℝ, 0 < x → 0 < y → Qr ![-1, -2, 1] ![x, y, z] = z / (x * y ^ 2) := fun x y z hx hy => by
    simp [Qr, Fin.prod_univ_three, Real.rpow_neg_one, Real.rpow_neg hy.le, div_eq_mul_inv, mul_comm]
  have e : Qr ![-1, -2, 1] ![s * a, s * b, s * c] = Qr ![-1, -2, 1] ![a, b, c] / s ^ 2 := by
    rw [q _ _ _ (mul_pos s0 ha) (mul_pos s0 hb), q _ _ _ ha hb]; field_simp
  refine ⟨q _ _ _ ha hb, e, ?_⟩
  rw [e]
  refine div_lt_self ?_ (one_lt_pow₀ hs two_ne_zero)
  rw [q _ _ _ ha hb]; positivity

example := metanol_tlak 12 30 8 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3: pod mejno temperaturo je Q < K (metanol nastaja), nad njo Q > K (razpada); meja je 568 K (na 0,5).
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#metanol-razpad
besedilo: »Nad približno $568\,\mathrm{K}$ ($295\,^\circ\mathrm{C}$) bi začel razpadati.« -/
theorem metanol_razpad : ∃ Tm : ℝ, |Tm - 568| ≤ 0.5 ∧ ∀ T k : ℝ, 0 < T → 0 < k →
    Real.log (k / Kr R0 298.15 (-25100)) = -(-90500 / R0) * (1 / T - 1 / 298.15) →
      (8.0 / (12 * 30 ^ 2) < k ↔ T < Tm) ∧ (k < 8.0 / (12 * 30 ^ 2) ↔ Tm < T) := by
  refine ⟨1 / (1 / 298.15 + R0 / 90500 * Real.log (8.0 / (12 * 30 ^ 2) / Kr R0 298.15 (-25100))),
    (metanol_meja _ (by rw [one_div_one_div, R0]; ring)).2.1, fun T k hT hk h => ?_⟩
  have q0 : (0 : ℝ) < 8.0 / (12 * 30 ^ 2) := by norm_num
  have l := (ln_ocena (-11) : (-7.2078601 : ℝ) ≤ Real.log (8.0 / (12 * 30 ^ 2)) ∧ Real.log (8.0 / (12 * 30 ^ 2)) ≤ -7.2078596)
  rw [Real.log_div hk.ne' (kr_poz _ _ _).ne', Kr, Real.log_exp, R0] at h
  rw [Real.log_div q0.ne' (kr_poz _ _ _).ne', Kr, Real.log_exp, R0]
  have m : 0 < 1 / 298.15 + 8.314 / 90500 * (Real.log (8.0 / (12 * 30 ^ 2)) - - -25100 / (8.314 * 298.15)) := by linarith [l.1]
  have e : Real.log k = 90500 / 8.314 * (1 / T - 1 / 298.15) + 25100 / (8.314 * 298.15) := by linarith
  rw [lt_one_div hT m, one_div_lt m hT, ← Real.log_lt_log_iff q0 hk, ← Real.log_lt_log_iff hk q0, e]
  constructor <;> constructor <;> intro h <;> linarith

example := metanol_razpad.choose_spec.2 500 (Real.exp (-(-90500 / R0) * (1 / 500 - 1 / 298.15)) * Kr R0 298.15 (-25100)) (by norm_num)
  (mul_pos (Real.exp_pos _) (kr_poz _ _ _)) (by rw [mul_div_cancel_right₀ _ (kr_poz _ _ _).ne', Real.log_exp])

/-! ## Primer 4 -/

/-- Primer 4: ln K' = −0,659 in K' = 0,52.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#krvnicka-konstanta
besedilo: »Najprej $-1700/2579 = -0{,}659$. To je $\ln K'$, zato $K' = 0{,}52$.« -/
theorem krvnicka_konstanta : |(-1700 / 2579 : ℝ) - -0.659| ≤ 0.0005 ∧ |Real.log (Kr R0 (K 37) 1700) - -0.659| ≤ 0.0005 ∧
    |Kr R0 (K 37) 1700 - 0.52| ≤ 0.005 := by
  refine ⟨by rw [abs_le]; constructor <;> norm_num, ?_, (by rw [kr (x := -1700/(8.314*310.15)) (by norm_num [R0, K])]; exact okoli (exp_ocena (-0.6602758) (-0.6582757) (ha := (ln_ocena (a := -0.6635894) (b := -0.6602758) (-1)).2) (hb := (ln_ocena (a := -0.6582757) (b := -0.6443560) (-1)).1)))⟩
  rw [Kr, Real.log_exp, R0, K, abs_le]; constructor <;> norm_num

/-- Primer 4: Q = 0,169, ΔrG = −2,9 kJ/mol (na 0,05), Q < K'; delež F6P je 0,144 (na 0,0005), lega drsnika 0,145 je na 0,001.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#krvnicka-smer
besedilo: »$$\Delta_\mathrm{r}G = 1{,}7 + 2{,}579 \cdot (-1{,}78) = -2{,}9\,\mathrm{kJ/mol}.$$« -/
theorem krvnicka_smer : |(14 / 83 : ℝ) - 0.169| ≤ 0.0005 ∧ |Real.log (14 / 83) - -1.78| ≤ 0.005 ∧
    |(1700 + R0 * K 37 * Real.log (14 / 83)) / 1000 - -2.9| ≤ 0.05 ∧ 14 / 83 < Kr R0 (K 37) 1700 ∧
    |(14 / (83 + 14) : ℝ) - 0.144| ≤ 0.0005 ∧ |(14 / (83 + 14) : ℝ) - 0.145| ≤ 0.001 := by
  have h := (ln_ocena (-3) : (-1.7797835 : ℝ) ≤ Real.log (14 / 83) ∧ Real.log (14 / 83) ≤ -1.7797830)
  have k := abs_le.1 krvnicka_konstanta.2.2
  refine ⟨by rw [abs_le]; constructor <;> norm_num, by rw [abs_le]; constructor <;> linarith [h.1, h.2], ?_,
    lt_of_lt_of_le (by norm_num) (by linarith [k.1] : (0.515 : ℝ) ≤ _), by rw [abs_le]; constructor <;> norm_num, by rw [abs_le]; constructor <;> norm_num⟩
  rw [R0, K, abs_le]; constructor <;> linarith [h.1, h.2]

/-! ## Pogoste napake -/

/-- Standardna vrednost je 0 natanko pri K = 1.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#standardna-nic
besedilo: »Standardna vrednost je nič samo, če je $K = 1$.« -/
theorem standardna_nic (R T g : ℝ) (h : R * T ≠ 0) : g = 0 ↔ Kr R T g = 1 := by
  rw [Kr, Real.exp_eq_one_iff, div_eq_zero_iff, or_iff_left h, neg_eq_zero]

example := standardna_nic 1 1 1 (by norm_num)

/-- Kilojouli v eksponentu z R v joulih: pri 25 °C za vsako vrednost do 100 (kJ/mol) po velikosti dobimo K med 0,9 in 1,1.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#jouli-in-kilojouli
besedilo: »Če v eksponent vstaviš kilojoule in $R$ v joulih, dobiš $K \approx 1$ za skoraj vsako reakcijo.« -/
theorem kilojouli (g : ℝ) (h : |g| ≤ 100) : |Kr R0 (K 25) g - 1| ≤ 0.1 := by
  have c : R0 * K 25 = 2478.8191 := by norm_num [R0, K]
  have b : |-g / (R0 * K 25)| ≤ 0.05 := by
    rw [c, abs_div, abs_neg, abs_of_pos (by norm_num : (0 : ℝ) < 2478.8191), div_le_iff₀ (by norm_num)]; linarith
  rw [Kr]
  exact (Real.abs_exp_sub_one_le (b.trans (by norm_num))).trans (by linarith)

example := kilojouli (-40.7) (by rw [abs_le]; constructor <;> norm_num)

/-- Razlika obratnih vrednosti ni obratna vrednost razlike (ima celo nasprotni predznak).
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#obratne-temperature
besedilo: »Tudi $\dfrac{1}{T_2} - \dfrac{1}{T_1}$ ni enako $\dfrac{1}{T_2 - T_1}$.« -/
theorem obratne (T₁ T₂ : ℝ) (h₁ : 0 < T₁) (h : T₁ < T₂) : 1 / T₂ - 1 / T₁ < 0 ∧ 0 < 1 / (T₂ - T₁) ∧ 1 / T₂ - 1 / T₁ ≠ 1 / (T₂ - T₁) := by
  have a : 1 / T₂ - 1 / T₁ < 0 := sub_neg.2 (one_div_lt_one_div_of_lt h₁ h)
  have b : 0 < 1 / (T₂ - T₁) := one_div_pos.2 (sub_pos.2 h)
  exact ⟨a, b, by linarith [a, b] |> fun (h : 1 / T₂ - 1 / T₁ < 1 / (T₂ - T₁)) => h.ne⟩

example := obratne 1 2 one_pos (by norm_num)

/-! ## Za izpit -/

/-- Naloga 1, koraka 1 in 2: entalpija vezave iz dveh konstant je −53,0 kJ/mol (na 0,05).
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#vezava-entalpija
besedilo: »$$\Delta_\mathrm{r}H^\circ = -8{,}314 \cdot \frac{-1{,}435}{-2{,}252 \cdot 10^{-4}} = -5{,}30 \cdot 10^{4}\,\mathrm{J/mol}$$« -/
theorem vezava_entalpija (H : ℝ) (h : Real.log (1.0e6 / 4.2e6) = -(H / R0) * (1 / K 35 - 1 / K 15)) :
    |Real.log (1.0 / 4.2) - -1.435| ≤ 0.0005 ∧ |(1 / 308.15 - 1 / 288.15 : ℝ) - -2.252e-4| ≤ 5e-8 ∧
    H = 8.314 * Real.log (1.0 / 4.2) / (1 / 288.15 - 1 / 308.15) ∧ |H - -5.30e4| ≤ 50 := by
  have l := (ln_ocena (-3) : (-1.4350848 : ℝ) ≤ Real.log (1.0 / 4.2) ∧ Real.log (1.0 / 4.2) ≤ -1.4350843)
  rw [show (1.0e6 / 4.2e6 : ℝ) = 1.0 / 4.2 by norm_num, R0, K, K, show (35 + 273.15 : ℝ) = 308.15 by norm_num,
    show (15 + 273.15 : ℝ) = 288.15 by norm_num] at h
  have e : H = 8.314 * Real.log (1.0 / 4.2) / (1 / 288.15 - 1 / 308.15) := by rw [h]; ring
  refine ⟨by rw [abs_le]; constructor <;> linarith [l.1, l.2], by rw [abs_le]; constructor <;> norm_num, e, ?_⟩
  have e' : H = Real.log (1.0 / 4.2) * (8.314 * 308.15 * 288.15 / 20) := by rw [h]; ring
  rw [e', abs_le]; constructor <;> linarith [l.1, l.2]

example := vezava_entalpija (8.314 * Real.log (1.0 / 4.2) / (1 / 288.15 - 1 / 308.15))
  (by rw [show (1.0e6 / 4.2e6 : ℝ) = 1.0 / 4.2 by norm_num, R0, K, K]; ring)

/-- Naloga 1, koraki 3 do 5: ln K = 13,68, K = 8,8 · 10⁵, ΔrG° = −35,3 kJ/mol in ΔrS° = −57 J/(mol K) pri 37 °C.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#vezava-pri-37
besedilo: »$\ln K = 13{,}68$ in $K = 8{,}8 \cdot 10^{5}$.« -/
theorem vezava_37 (H k : ℝ) (h : Real.log (1.0e6 / 4.2e6) = -(H / R0) * (1 / K 35 - 1 / K 15)) (h0 : 0 < k)
    (hk : Real.log (k / 4.2e6) = -(H / R0) * (1 / K 37 - 1 / K 15)) :
    |(1 / 310.15 - 1 / 288.15 : ℝ) - -2.462e-4| ≤ 5e-8 ∧ |Real.log 4.2e6 - 15.251| ≤ 0.0005 ∧
    |Real.log 4.2e6 - Real.log k - 1.568| ≤ 0.0005 ∧ |Real.log k - 13.68| ≤ 0.005 ∧
    |k - 875200| ≤ 200 ∧ |k - 8.8e5| ≤ 5e3 ∧ |-(R0 * K 37 * Real.log k) / 1000 - -35.3| ≤ 0.05 ∧
    |(H - -(R0 * K 37 * Real.log k)) / K 37 - -57| ≤ 0.5 := by
  have l := (ln_ocena (-3) : (-1.4350848 : ℝ) ≤ Real.log (1.0 / 4.2) ∧ Real.log (1.0 / 4.2) ≤ -1.4350843)
  have m := (ln_ocena 22 : (15.2505948 : ℝ) ≤ Real.log (4.2e6) ∧ Real.log (4.2e6) ≤ 15.2505953)
  rw [show (1.0e6 / 4.2e6 : ℝ) = 1.0 / 4.2 by norm_num, R0, K, K, show (35 + 273.15 : ℝ) = 308.15 by norm_num,
    show (15 + 273.15 : ℝ) = 288.15 by norm_num] at h
  rw [Real.log_div h0.ne' (by norm_num), R0, K, K, show (37 + 273.15 : ℝ) = 310.15 by norm_num,
    show (15 + 273.15 : ℝ) = 288.15 by norm_num] at hk
  have b : 13.68217 ≤ Real.log k ∧ Real.log k ≤ 13.6822 := by
    constructor <;> linarith [l.1, l.2, m.1, m.2, h, hk]
  have e' : H = Real.log (1.0 / 4.2) * (8.314 * 308.15 * 288.15 / 20) := by rw [h]; ring
  have kb : |k - 875200| ≤ 200 := by
    rw [← Real.exp_log h0]
    exact (okoli (exp_ocena (13.6820805) (13.6823092) (hu := by linarith) (hv := by linarith) (ha := (ln_ocena (a := 13.6819781) (b := 13.6820805) 19).2) (hb := (ln_ocena (a := 13.6823092) (b := 13.6824373) 19).1)))
  refine ⟨by rw [abs_le]; constructor <;> norm_num, by rw [abs_le]; constructor <;> linarith [m.1, m.2],
    by rw [abs_le]; constructor <;> linarith [m.1, m.2, b.1, b.2], by rw [abs_le]; constructor <;> linarith [b.1, b.2], kb, ?_, ?_, ?_⟩
  · rw [abs_le] at kb ⊢; constructor <;> linarith [kb.1, kb.2]
  · rw [R0, K, abs_le]; constructor <;> linarith [b.1, b.2]
  · rw [R0, K, show (37 + 273.15 : ℝ) = 310.15 by norm_num, e']
    refine okoli ⟨?_, ?_⟩
    · rw [le_div_iff₀ (by norm_num)]; linarith [b.1, b.2, l.1, l.2]
    · rw [div_le_iff₀ (by norm_num)]; linarith [b.1, b.2, l.1, l.2]

example := vezava_37 (8.314 * Real.log (1.0 / 4.2) / (1 / 288.15 - 1 / 308.15))
  (Real.exp (-(8.314 * Real.log (1.0 / 4.2) / (1 / 288.15 - 1 / 308.15) / R0) * (1 / K 37 - 1 / K 15)) * 4.2e6)
  (by rw [show (1.0e6 / 4.2e6 : ℝ) = 1.0 / 4.2 by norm_num, R0, K, K]; ring) (by positivity)
  (by rw [mul_div_cancel_right₀ _ (by norm_num), Real.log_exp])

/-- Naloga 1, sklep: ΔrH° < 0 in ΔrS° < 0 pri 37 °C; ker je ΔrG° = ΔrH° − T ΔrS°, entropijski člen −T ΔrS° > 0 vezavi nasprotuje.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#vezava-poganja
besedilo: »vezavo poganja entalpija, entropija ji nasprotuje.« -/
theorem vezava_poganja (H k S : ℝ) (h : Real.log (1.0e6 / 4.2e6) = -(H / R0) * (1 / K 35 - 1 / K 15)) (h0 : 0 < k)
    (hk : Real.log (k / 4.2e6) = -(H / R0) * (1 / K 37 - 1 / K 15)) (hS : G H (K 37) S = -(R0 * K 37 * Real.log k)) :
    H < 0 ∧ S < 0 ∧ 0 < -(K 37 * S) ∧ G H (K 37) S < 0 ∧ |S - -57| ≤ 0.5 := by
  have a := abs_le.1 (vezava_entalpija H h).2.2.2
  have v := vezava_37 H k h h0 hk
  have c : (0 : ℝ) < K 37 := by norm_num [K]
  have e : (H - -(R0 * K 37 * Real.log k)) / K 37 = S := by
    rw [← hS, G, div_eq_iff c.ne']; ring
  have s := v.2.2.2.2.2.2.2
  rw [e] at s
  have g := abs_le.1 v.2.2.2.2.2.2.1
  have n : S < 0 := by linarith [(abs_le.1 s).2]
  exact ⟨by linarith [a.2], n, by linarith [mul_neg_of_pos_of_neg c n], by rw [hS]; linarith [g.2], s⟩

example := vezava_poganja (8.314 * Real.log (1.0 / 4.2) / (1 / 288.15 - 1 / 308.15))
  (Real.exp (-(8.314 * Real.log (1.0 / 4.2) / (1 / 288.15 - 1 / 308.15) / R0) * (1 / K 37 - 1 / K 15)) * 4.2e6)
  ((8.314 * Real.log (1.0 / 4.2) / (1 / 288.15 - 1 / 308.15) - -(R0 * K 37 * Real.log (Real.exp (-(8.314 * Real.log (1.0 / 4.2) /
    (1 / 288.15 - 1 / 308.15) / R0) * (1 / K 37 - 1 / K 15)) * 4.2e6))) / K 37)
  (by rw [show (1.0e6 / 4.2e6 : ℝ) = 1.0 / 4.2 by norm_num, R0, K, K]; ring) (by positivity)
  (by rw [mul_div_cancel_right₀ _ (by norm_num), Real.log_exp])
  (by rw [G, mul_div_cancel₀ _ (by norm_num [K])]; ring)

/-- Naloga 1, korak 6: zasedeni delež iz K = [RL]/([R][L]) in vrednost 0,81 (na 0,005) za K iz izreka `vezava_37`.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#zasedenost
besedilo: »\frac{K[\mathrm{L}]}{1 + K[\mathrm{L}]} = \frac{4{,}38}{5{,}38} = 0{,}81$$« -/
theorem zasedenost : (∀ r l rl k : ℝ, 0 < r → 0 < l → 0 < rl → k = rl / (r * l) → rl / (r + rl) = k * l / (1 + k * l)) ∧
    |(4.38 / 5.38 : ℝ) - 0.81| ≤ 0.005 ∧ ∀ k : ℝ, |k - 875200| ≤ 200 →
      |k * 5.0e-6 - 4.38| ≤ 0.005 ∧ |k * 5.0e-6 / (1 + k * 5.0e-6) - 0.81| ≤ 0.005 := by
  refine ⟨fun r l rl k hr hl hrl h => ?_, by rw [abs_le]; constructor <;> norm_num, fun k h => ?_⟩
  · have e : k * l = rl / r := by rw [h]; field_simp
    rw [e]; field_simp
  · rw [abs_le] at h
    have p : 0 < 1 + k * 5.0e-6 := by linarith [h.1]
    refine ⟨by rw [abs_le]; constructor <;> linarith [h.1, h.2], okoli ⟨?_, ?_⟩⟩
    · rw [le_div_iff₀ p]; linarith [h.1]
    · rw [div_le_iff₀ p]; linarith [h.2]

example := zasedenost.1 1 1 1 1 one_pos one_pos one_pos (by norm_num)
example := zasedenost.2.2 875200 (by norm_num)

/-- Naloga 2, koraka 1 in 2: ΔrS° = −151,5 J/(mol K) in ΔrG° = −144,3 kJ/mol pri 1000 °C (na 0,05).
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#baker-energija
besedilo: »$$\Delta_\mathrm{r}G^\circ = -337{,}2 + 1273{,}15 \cdot 0{,}1515 = -144{,}3\,\mathrm{kJ/mol}$$« -/
theorem baker_energija : |(2 * 93.14 - 4 * 33.15 - 205.15 : ℝ) - -151.5| ≤ 0.05 ∧ K 1000 = 1273.15 ∧
    |(-337.2 + 1273.15 * 0.1515 : ℝ) - -144.3| ≤ 0.05 ∧ |R0 * K 1000 - 10585| ≤ 0.5 := by
  refine ⟨?_, by norm_num [K], ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num [R0, K]

/-- Naloga 2, korak 3: trdnini imata aktivnost 1, zato je Q = 1/x za x = p(O₂)/p°. V ravnotežju je ln x = ΔrG°/RT = −13,63 in
x = 1,2 · 10⁻⁶ (na 5 · 10⁻⁸).
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#baker-tlak
besedilo: »$$\ln\frac{p_\mathrm{O_2}}{p^\circ} = \frac{\Delta_\mathrm{r}G^\circ}{RT} = \frac{-144\,300}{10\,585} = -13{,}63$$« -/
theorem baker_tlak (x : ℝ) (h0 : 0 < x) (h : -144300 + R0 * K 1000 * Real.log (Qr ![-4, -1, 2] ![1, x, 1]) = 0) :
    Qr ![-4, -1, 2] ![1, x, 1] = 1 / x ∧ Real.log x = -144300 / (R0 * K 1000) ∧ |(-144300 / 10585 : ℝ) - -13.63| ≤ 0.005 ∧
    |Real.log x - -13.63| ≤ 0.005 ∧ |x - 1.2e-6| ≤ 5e-8 := by
  have q : Qr ![-4, -1, 2] ![1, x, 1] = 1 / x := by
    simp [Qr, Fin.prod_univ_three, Real.rpow_neg_one]
  have p : R0 * K 1000 ≠ 0 := by norm_num [R0, K]
  rw [q, one_div, Real.log_inv] at h
  have e : Real.log x = -144300 / (R0 * K 1000) := by rw [eq_div_iff p]; linarith
  have e' : Real.log x = -144300 / (8.314 * 1273.15) := by rw [e]; norm_num [R0, K]
  refine ⟨q, e, by rw [abs_le]; constructor <;> norm_num, by rw [e', abs_le]; constructor <;> norm_num, ?_⟩
  rw [iz_ln h0 e']
  exact (okoli (exp_ocena (-13.6335387) (-13.6315386) (ha := (ln_ocena (a := -13.6757497) (b := -13.6335387) (-20)).2) (hb := (ln_ocena (a := -13.6315386) (b := -13.5923660) (-20)).1)) :
      |Real.exp (-144300 / (8.314 * 1273.15)) - 1.2e-6| ≤ 5e-8)

example := baker_tlak (Real.exp (-144300 / (R0 * K 1000))) (Real.exp_pos _) (by
  have p : R0 * K 1000 ≠ 0 := by norm_num [R0, K]
  have q : Qr ![-4, -1, 2] ![1, Real.exp (-144300 / (R0 * K 1000)), 1] = (Real.exp (-144300 / (R0 * K 1000)))⁻¹ := by
    simp [Qr, Fin.prod_univ_three, Real.rpow_neg_one]
  rw [q, Real.log_inv, Real.log_exp, mul_neg, mul_div_cancel₀ _ p]; norm_num)

/-- Naloga 2, korak 4: ΔrG = −15,1 kJ/mol (na 0,05), površina oksidira.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#baker-oksidira
besedilo: »$$\Delta_\mathrm{r}G = -144{,}3 + 10{,}585 \cdot 12{,}21 = -15{,}1\,\mathrm{kJ/mol}$$« -/
theorem baker_oksidira : |Real.log (1 / 5.0e-6) - 12.21| ≤ 0.005 ∧
    |(-144300 + R0 * K 1000 * Real.log (1 / 5.0e-6)) / 1000 - -15.1| ≤ 0.05 := by
  have l := (ln_ocena 17 : (12.2060724 : ℝ) ≤ Real.log (1 / 5.0e-6) ∧ Real.log (1 / 5.0e-6) ≤ 12.2060729)
  constructor <;> rw [abs_le] <;> (try simp only [R0, K]) <;> constructor <;> linarith [l.1, l.2]

/-- Naloga 2, sklep: baker se ne oksidira (ΔrG > 0) natanko pod ravnotežnim tlakom, ki je 1,2 · 10⁻⁶ bar (na 5 · 10⁻⁸); sedanji plin ima
Q < K.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#baker-ciscenje
besedilo: »Tlak kisika mora biti pod $1{,}2 \cdot 10^{-6}\,\mathrm{bar}$« -/
theorem baker_ciscenje : ∃ xr : ℝ, |xr - 1.2e-6| ≤ 5e-8 ∧
    (∀ x : ℝ, 0 < x → (0 < -144300 + R0 * K 1000 * Real.log (1 / x) ↔ x < xr)) ∧ 1 / 5.0e-6 < Kr R0 (K 1000) (-144300) := by
  have c : 0 < R0 * K 1000 := by norm_num [R0, K]
  have b := (baker_tlak (Real.exp (-144300 / (R0 * K 1000))) (Real.exp_pos _) (by
    have q : Qr ![-4, -1, 2] ![1, Real.exp (-144300 / (R0 * K 1000)), 1] = (Real.exp (-144300 / (R0 * K 1000)))⁻¹ := by
      simp [Qr, Fin.prod_univ_three, Real.rpow_neg_one]
    rw [q, Real.log_inv, Real.log_exp, mul_neg, mul_div_cancel₀ _ c.ne']; norm_num)).2.2.2.2
  refine ⟨_, b, fun x hx => ?_, ?_⟩
  · rw [one_div, Real.log_inv, ← Real.log_lt_iff_lt_exp hx, lt_div_iff₀ c]
    constructor <;> intro h <;> linarith
  · refine (smer R0 (K 1000) (-144300) (1 / 5.0e-6) (by norm_num [R0]) (by norm_num [K]) (by norm_num)).2.1.1 ?_
    linarith [(abs_le.1 baker_oksidira.2).2]

example := (baker_ciscenje.choose_spec.2.1 1e-6 (by norm_num))

/-- Naloga 2, korak 5: ΔrG(T) sedanjega plina je pozitivna natanko nad T = 337 200/(151,5 + R ln Q) = 1333 K (na 0,5), to je 1060 °C.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#baker-meja
besedilo: »$$T = \frac{337\,200}{151{,}5 + 101{,}5} = 1333\,\mathrm{K}$$« -/
theorem baker_meja : |R0 * Real.log (1 / 5.0e-6) - 101.5| ≤ 0.05 ∧
    (∀ T, 0 < -337200 - T * -151.5 + R0 * T * Real.log (1 / 5.0e-6) ↔ 337200 / (151.5 + R0 * Real.log (1 / 5.0e-6)) < T) ∧
    |337200 / (151.5 + R0 * Real.log (1 / 5.0e-6)) - 1333| ≤ 0.5 ∧
    |337200 / (151.5 + R0 * Real.log (1 / 5.0e-6)) - 273.15 - 1060| ≤ 0.5 := by
  have l := (ln_ocena 17 : (12.2060724 : ℝ) ≤ Real.log (1 / 5.0e-6) ∧ Real.log (1 / 5.0e-6) ≤ 12.2060729)
  have b : 101.481 ≤ R0 * Real.log (1 / 5.0e-6) ∧ R0 * Real.log (1 / 5.0e-6) ≤ 101.482 := by
    rw [R0]; constructor <;> linarith [l.1, l.2]
  have p : 0 < 151.5 + R0 * Real.log (1 / 5.0e-6) := by linarith [b.1]
  have c : 1332.85 ≤ 337200 / (151.5 + R0 * Real.log (1 / 5.0e-6)) ∧ 337200 / (151.5 + R0 * Real.log (1 / 5.0e-6)) ≤ 1333 := by
    constructor
    · rw [le_div_iff₀ p]; linarith [b.2]
    · rw [div_le_iff₀ p]; linarith [b.1]
  refine ⟨?_, fun T => ?_, ?_, ?_⟩
  · rw [abs_le]; constructor <;> linarith [b.1, b.2]
  · rw [div_lt_iff₀ p]; constructor <;> intro h <;> linarith
  · rw [abs_le]; constructor <;> linarith [c.1, c.2]
  · rw [abs_le]; constructor <;> linarith [c.1, c.2]

/-! ## Drugače: Na sliki -/

/-- Van 't Hoffov graf: na osi 1000/T je naklon 10,885; premica seka os pri 1000/T = 2,424, torej pri 413 K, obratna reakcija ima
nasprotno premico.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#premica
besedilo: »na osi $1000/T$ pa je naklon tisočkrat manjši: $10{,}885$ namesto $10\,885\,\mathrm{K}$.« -/
theorem premica : (∀ R H T c : ℝ, -(H / R) * (1 / T) + c = -(H / (1000 * R)) * (1000 / T) + c) ∧ |90500 / (1000 * R0) - 10.885| ≤ 0.0005 ∧
    (∀ x : ℝ, 10.126 + 10.885 * (x - 3.354) = 0 ↔ x = 3.354 - 10.126 / 10.885) ∧ |(3.354 - 10.126 / 10.885 : ℝ) - 2.424| ≤ 0.0005 ∧
    |(1000 / 2.424 : ℝ) - 413| ≤ 0.5 := by
  refine ⟨fun R H T c => ?_, ?_, fun x => ?_, ?_, ?_⟩
  · congr 1
    rw [← div_div, div_right_comm]; ring
  · rw [abs_le]; constructor <;> norm_num [R0]
  · constructor <;> intro h
    · linarith
    · rw [h]; norm_num
  · rw [abs_le]; constructor <;> norm_num
  · rw [abs_le]; constructor <;> norm_num

/-- V presečišču je K = 1, tedaj je T = ΔrH°/ΔrS°; obratna reakcija ima nasprotni logaritem.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#presecisce
besedilo: »V presečišču je $K = 1$; takrat je $T = \Delta_\mathrm{r}H^\circ/\Delta_\mathrm{r}S^\circ$.« -/
theorem presecisce (R T H S : ℝ) (h : R * T ≠ 0) (hS : S ≠ 0) :
    (Kr R T (G H T S) = 1 ↔ T = H / S) ∧ Real.log (Kr R T (-G H T S)) = -Real.log (Kr R T (G H T S)) := by
  refine ⟨?_, by rw [Kr, Kr, Real.log_exp, Real.log_exp]; ring⟩
  rw [← standardna_nic R T _ h, G, eq_div_iff hS, sub_eq_zero, eq_comm]

example := presecisce 1 1 1 1 (by norm_num) one_ne_zero

/-- Strmina premice ln K proti 1/T je −ΔrH°/R: po velikosti večja strmina pomeni po velikosti večjo entalpijo.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#strmina
besedilo: »Strmejša premica pomeni po absolutni vrednosti večjo reakcijsko entalpijo« -/
theorem strmina (R H H' : ℝ) (hR : 0 < R) : |-(H / R)| < |-(H' / R)| ↔ |H| < |H'| := by
  rw [abs_neg, abs_neg, abs_div, abs_div, div_lt_div_iff_of_pos_right (abs_pos.2 hR.ne')]

example := strmina 1 1 2 one_pos

/-! ## Preveri se -/

/-- Kviz 1: krivulja z grafa (RT = 2,48, ΔrG° = −2); v P (0,95) je naklon pozitiven, v N (0,2) negativen, dno M je pri 0,69 (na 0,005).
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#kviz-naklon
besedilo: »V točki P je naklon pozitiven, zato $G$ pada proti levi« -/
theorem kviz_naklon : (∃ d, HasDerivAt (Gz 2.48 (-2)) d 0.95 ∧ 0 < d) ∧ (∃ d, HasDerivAt (Gz 2.48 (-2)) d 0.2 ∧ d < 0) ∧
    |Kr 2.48 1 (-2) / (1 + Kr 2.48 1 (-2)) - 0.69| ≤ 0.005 := by
  have a := (ln_ocena 4 : (2.9444387 : ℝ) ≤ Real.log (0.95 / (1 - 0.95)) ∧ Real.log (0.95 / (1 - 0.95)) ≤ 2.9444392)
  have b := (ln_ocena (-2) : (-1.3862946 : ℝ) ≤ Real.log (0.2 / (1 - 0.2)) ∧ Real.log (0.2 / (1 - 0.2)) ≤ -1.3862941)
  refine ⟨⟨_, naklon_zmesi _ _ _ (by norm_num) (by norm_num), by linarith [a.1]⟩,
    ⟨_, naklon_zmesi _ _ _ (by norm_num) (by norm_num), by linarith [b.2]⟩, ?_⟩
  have h : |Kr 2.48 1 (-2) - 2.24| ≤ 0.01 := by
    rw [kr (x := 2 / 2.48) (by norm_num)]
    exact (okoli (exp_ocena (0.8054516) (0.8074517) (ha := (ln_ocena (a := 0.8020005) (b := 0.8054516) 1).2) (hb := (ln_ocena (a := 0.8074517) (b := 0.8109313) 1).1)) :
      |Real.exp (2 / 2.48) - 2.24| ≤ 0.01)
  rw [abs_le] at h
  have p : 0 < 1 + Kr 2.48 1 (-2) := by linarith [h.1]
  refine okoli ⟨?_, ?_⟩
  · rw [le_div_iff₀ p]; linarith [h.1]
  · rw [div_le_iff₀ p]; linarith [h.2]

/-- Kviz 2: K = 99 (na 0,5), eksponent 4,60.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#kviz-razcep
besedilo: »$K \approx 10^2$. Natančneje $e^{4{,}60} = 99$.« -/
theorem kviz_razcep : |11400 / (R0 * K 25) - 4.60| ≤ 0.005 ∧ |Kr R0 (K 25) (-11400) - 99| ≤ 0.5 ∧ (11.4 : ℝ) = 2 * 5.7 := by
  refine ⟨by rw [abs_le]; constructor <;> norm_num [R0, K], (by rw [kr (x := 11400/(8.314*298.15)) (by norm_num [R0, K])]; exact okoli (exp_ocena (4.5979640) (4.5995609) (ha := (ln_ocena (a := 4.5900555) (b := 4.5979640) 6).2) (hb := (ln_ocena (a := 4.5995609) (b := 4.6001587) 6).1))), by norm_num⟩

/-- Kviz 2, napačni odgovori: pri ΔrG° < 0 je K > 1; brez minusa dobimo 0,01 (na 0,001), s kilojouli 1,00 (na 0,005).
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#kviz-razcep-napake
besedilo: »pri negativni vrednosti sledi $K > 1$.« -/
theorem kviz_razcep_napake : (∀ R T g : ℝ, 0 < R → 0 < T → g < 0 → 1 < Kr R T g) ∧ |Kr R0 (K 25) 11400 - 0.01| ≤ 0.001 ∧
    |Kr R0 (K 25) (-11.4) - 1.00| ≤ 0.005 := by
  refine ⟨fun R T g hR hT hg => Real.one_lt_exp_iff.2 (div_pos (neg_pos.2 hg) (mul_pos hR hT)), ?_, ?_⟩
  · rw [kr (x := -11400 / (8.314 * 298.15)) (by norm_num [R0, K])]
    exact (okoli (exp_ocena (-4.5999641) (-4.5979640) (ha := (ln_ocena (a := -4.7105318) (b := -4.5999641) (-7)).2) (hb := (ln_ocena (a := -4.5979640) (b := -4.5098590) (-7)).1)) :
      |Real.exp (-11400 / (8.314 * 298.15)) - 0.01| ≤ 0.001)
  · rw [kr (x := 11.4 / (8.314 * 298.15)) (by norm_num [R0, K])]
    exact (okoli (exp_ocena (0.0035989) (0.0049856) (ha := (ln_ocena (a := -0.0050136) (b := 0.0035989) (-1)).2) (hb := (ln_ocena (a := 0.0049856) (b := 0.0049886) (0)).1)) :
      |Real.exp (11.4 / (8.314 * 298.15)) - 1.00| ≤ 0.005)

example := kviz_razcep_napake.1 1 1 (-1) one_pos one_pos (by norm_num)

/-- Kviz 3: prispevek okolice −ΔH/(RT) se pri eksotermni reakciji z rastočo T zmanjšuje.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#kviz-okolica
besedilo: »Ista toplota, deljena z večjo $T$, prispeva manj, zato $K$ pade.« -/
theorem kviz_okolica (R H S T₁ T₂ : ℝ) (hR : 0 < R) (hH : H < 0) (h₁ : 0 < T₁) (h : T₁ < T₂) :
    -H / (R * T₂) < -H / (R * T₁) ∧ Kr R T₂ (G H T₂ S) < Kr R T₁ (G H T₁ S) := by
  have h₂ : 0 < T₂ := h₁.trans h
  have a : -H / (R * T₂) < -H / (R * T₁) := div_lt_div_of_pos_left (by linarith) (mul_pos hR h₁) (mul_lt_mul_of_pos_left h hR)
  have e : ∀ T, 0 < T → -G H T S / (R * T) = -H / (R * T) + S / R := fun T hT => by unfold G; field_simp; ring
  refine ⟨a, Real.exp_lt_exp.2 ?_⟩
  rw [e _ h₁, e _ h₂]; linarith

example := kviz_okolica 1 (-1) 1 1 2 one_pos (by norm_num) one_pos (by norm_num)

/-- Kviz 4: podvojitev konstante med 25 in 35 °C da ΔrH° = 52,9 kJ/mol (na 0,05).
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#kviz-podvojitev
besedilo: »= \dfrac{5{,}763}{1{,}088 \cdot 10^{-4}} = 5{,}29 \cdot 10^{4}\,\mathrm{J/mol}$.« -/
theorem kviz_podvojitev (H k₁ k₂ : ℝ) (h0 : 0 < k₁) (h2 : k₂ = 2 * k₁)
    (h : Real.log (k₂ / k₁) = -(H / R0) * (1 / K 35 - 1 / K 25)) :
    H = 8.314 * Real.log 2 / (1 / 298.15 - 1 / 308.15) ∧ |8.314 * Real.log 2 - 5.763| ≤ 0.0005 ∧
    |(1 / 298.15 - 1 / 308.15 : ℝ) - 1.088e-4| ≤ 5e-8 ∧ |H / 1000 - 52.9| ≤ 0.05 := by
  have l := Real.log_two_gt_d9
  have l' := Real.log_two_lt_d9
  rw [h2, mul_div_cancel_right₀ _ h0.ne', R0, K, K, show (35 + 273.15 : ℝ) = 308.15 by norm_num,
    show (25 + 273.15 : ℝ) = 298.15 by norm_num] at h
  have e : H = 8.314 * Real.log 2 / (1 / 298.15 - 1 / 308.15) := by rw [h]; ring
  refine ⟨e, by rw [abs_le]; constructor <;> linarith, by rw [abs_le]; constructor <;> norm_num, ?_⟩
  have e' : H = Real.log 2 * (8.314 * 308.15 * 298.15 / 10) := by rw [h]; ring
  rw [e', abs_le]; constructor <;> linarith

example := kviz_podvojitev (8.314 * Real.log 2 / (1 / 298.15 - 1 / 308.15)) 1 2 one_pos (by norm_num)
  (by rw [div_one, R0, K, K]; ring)

/-- Kviz 4, napačna odgovora: z 1/(10 K) dobimo 0,058 (na 0,0005), s stopinjami Celzija v 1/T 0,50 (na 0,005).
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#kviz-podvojitev-napake
besedilo: »Delil si z $1/(10\,\mathrm{K})$, torej z obratno vrednostjo razlike.« -/
theorem kviz_podvojitev_napake : |8.314 * Real.log 2 / (1 / (308.15 - 298.15)) / 1000 - 0.058| ≤ 0.0005 ∧
    |8.314 * Real.log 2 / (1 / 25 - 1 / 35) / 1000 - 0.50| ≤ 0.005 := by
  have l := Real.log_two_gt_d9
  have l' := Real.log_two_lt_d9
  rw [show 8.314 * Real.log 2 / (1 / (308.15 - 298.15)) / 1000 = Real.log 2 * 0.08314 by ring,
    show 8.314 * Real.log 2 / (1 / 25 - 1 / 35) / 1000 = Real.log 2 * 0.727475 by ring]
  constructor <;> rw [abs_le] <;> constructor <;> linarith

/-- Kviz 5: Q = 0,005 < 7, zato je RT ln(Q/K) negativna; obrnjeni ulomek bi bil 200.
trditev: UNI-ULFKKT-FIZKEM/gibbsova-energija-in-kemijsko-ravnotezje#kviz-fluorid
besedilo: »$Q = [\mathrm{OH^-}]/[\mathrm{F^-}] = 1 \cdot 10^{-7}/(2 \cdot 10^{-5}) = 0{,}005 < 7$« -/
theorem kviz_fluorid : (1e-7 / 2e-5 : ℝ) = 0.005 ∧ (0.005 : ℝ) < 7 ∧ (2e-5 / 1e-7 : ℝ) = 200 ∧ ∀ R T : ℝ, 0 < R → 0 < T → R * T * Real.log (0.005 / 7) < 0 := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun R T hR hT => mul_neg_of_pos_of_neg (mul_pos hR hT) (Real.log_neg (by norm_num) (by norm_num))⟩

example := kviz_fluorid.2.2.2 1 1 one_pos one_pos

end Evklid.Lekcije.UNI_ULFKKT_FIZKEM.GibbsovaEnergijaInKemijskoRavnotezje
