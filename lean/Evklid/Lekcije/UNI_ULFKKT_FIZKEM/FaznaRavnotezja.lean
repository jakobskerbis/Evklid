/-
vir: content/lessons/UNI-ULFKKT-FIZKEM/fazna-ravnotezja.md
sha256: d1f415ef86ad59feefdaba9538fc97f1ae978205233c2603ab806bab22c2082b
Model: količine so realna števila, enote so izpuščene (tlak v kPa ali Pa, kot v lekciji); `R0` = 8,314, `K t` = t + 273,15.
Naravni zakoni so predpostavke izrekov: dμ = −S_m dT + V_m dp (`Pot` pove, da ima μ(T, p) ta diferencial), ravnotežje faz μ^α = μ^β,
plinska enačba V_m = RT/p, H = μ + T S. Parni tlak v primerih je pozitivno število, ki zadošča integrirani Clausius-Clapeyronovi enačbi `CC`;
to enačbo iz treh predpostavk izpelje izrek `clausius_clapeyron`. »≈« je dokazan z mejo napake.
Ni v Leanu: neodvisnost ravnotežnih pogojev v faznem pravilu (predpostavka: linearizirane enačbe so surjektivne), definicije faze in
komponente, kritična točka, metastabilna stanja in red prehoda, statistična obdelava petih meritev, lastnosti medenine in zdravil,
uporabe v stroki, razbiranje z risb (tudi kviz o CO₂) in interaktivna skica.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.UNI_ULFKKT_FIZKEM.FaznaRavnotezja

open Filter Topology

/-- Številska vrednost plinske konstante v lekciji. -/
noncomputable def R0 : ℝ := 8.314
/-- Absolutna temperatura za t stopinj Celzija. -/
noncomputable def K (t : ℝ) : ℝ := t + 273.15
/-- Število spremenljivk: T, p in C − 1 množinskih deležev v vsaki od P faz. -/
def spremenljivk (C P : ℕ) : ℕ := 2 + P * (C - 1)
/-- Število enačb: za vsako komponento P − 1 enakosti kemijskih potencialov. -/
def enacb (C P : ℕ) : ℕ := C * (P - 1)
/-- Kemijski potencial μ(T, p) ima v točki (T, p) diferencial −S dT + V dp. -/
def Pot (μ : ℝ × ℝ → ℝ) (S V T p : ℝ) : Prop :=
  HasFDerivAt μ ((-S) • ContinuousLinearMap.fst ℝ ℝ ℝ + V • ContinuousLinearMap.snd ℝ ℝ ℝ) (T, p)
/-- Integrirana Clausius-Clapeyronova enačba med točkama (T₁, p₁) in (T₂, p₂). -/
def CC (H T₁ p₁ T₂ p₂ : ℝ) : Prop := Real.log (p₂ / p₁) = -(H / R0) * (1 / T₂ - 1 / T₁)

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

/-- Tlak iz Clausius-Clapeyronove enačbe.
pomozno -/
theorem iz_cc {H T₁ p₁ T₂ p₂ x : ℝ} (h₁ : 0 < p₁) (h₂ : 0 < p₂) (h : CC H T₁ p₁ T₂ p₂) (hx : -(H / 8.314) * (1 / T₂ - 1 / T₁) = x) :
    p₂ = p₁ * Real.exp x := by
  rw [CC, R0, hx] at h
  rw [← h, Real.exp_log (div_pos h₂ h₁), mul_div_cancel₀ _ h₁.ne']

/-- Za vsako temperaturo obstaja tlak, ki enačbi zadošča.
pomozno -/
theorem cc_prica (H T₁ p₁ T₂ : ℝ) (h₁ : 0 < p₁) : CC H T₁ p₁ T₂ (Real.exp (-(H / R0) * (1 / T₂ - 1 / T₁)) * p₁) := by
  rw [CC, mul_div_cancel_right₀ _ h₁.ne', Real.log_exp]

/-- Obratna temperatura iz Clausius-Clapeyronove enačbe.
pomozno -/
theorem cc_obrat {H T₁ p₁ T₂ p₂ : ℝ} (hH : H ≠ 0) (h : CC H T₁ p₁ T₂ p₂) : 1 / T₂ = 1 / T₁ - R0 / H * Real.log (p₂ / p₁) := by
  have : R0 ≠ 0 := by norm_num [R0]
  rw [h]; field_simp; ring

/-- Za vsak tlak obstaja temperatura, ki enačbi zadošča.
pomozno -/
theorem cc_prica_t (H T₁ p₁ p₂ : ℝ) (hH : H ≠ 0) : CC H T₁ p₁ (1 / (1 / T₁ - R0 / H * Real.log (p₂ / p₁))) p₂ := by
  have : R0 ≠ 0 := by norm_num [R0]
  rw [CC, one_div_one_div]; field_simp; ring

/-! ## Fazno pravilo -/

/-- Fazno pravilo, štetje: spremenljivke minus enačbe je C − P + 2.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#stetje
besedilo: »$$2 + P(C - 1) - C(P - 1) = C - P + 2.$$« -/
theorem stetje (C P : ℕ) (hC : 1 ≤ C) (hP : 1 ≤ P) : (spremenljivk C P : ℤ) - enacb C P = C - P + 2 := by
  obtain ⟨c, rfl⟩ := Nat.exists_eq_add_of_le' hC
  obtain ⟨p, rfl⟩ := Nat.exists_eq_add_of_le' hP
  simp only [spremenljivk, enacb, Nat.add_sub_cancel]
  push_cast; ring

example := stetje 1 1 le_rfl le_rfl

/-- Fazno pravilo: če so (linearizirani) ravnotežni pogoji neodvisni, ima prostor dovoljenih sprememb razsežnost F = C − P + 2.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#fazno-pravilo
besedilo: »$$F = C - P + 2.$$« -/
theorem fazno_pravilo (C P : ℕ) (hC : 1 ≤ C) (hP : 1 ≤ P) (E : (Fin (spremenljivk C P) → ℝ) →ₗ[ℝ] (Fin (enacb C P) → ℝ))
    (hE : Function.Surjective E) : (Module.finrank ℝ (LinearMap.ker E) : ℤ) = C - P + 2 := by
  have h := LinearMap.finrank_range_add_finrank_ker E
  rw [LinearMap.range_eq_top.2 hE, finrank_top, Module.finrank_fin_fun, Module.finrank_fin_fun] at h
  have s := stetje C P hC hP
  omega

example := fazno_pravilo 1 2 le_rfl (by norm_num) (LinearMap.funLeft ℝ ℝ (Fin.castLE (by decide)))
  (LinearMap.funLeft_surjective_of_injective _ _ _ (Fin.castLE_injective _))

/-- Čista snov neposredno iz dμ = −S_m dT + V_m dp: na meji dveh faz z različnima prostorninama dT določi dp, v trojni točki, kjer se meji
sekata (determinanta ni 0), pa ni dovoljena nobena sprememba T ali p.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#proste-izbire
besedilo: »V trojni točki so hkrati tri faze, temperatura in tlak pa sta natanko določena: **nobene** izbire.« -/
theorem proste_izbire (S₁ S₂ S₃ V₁ V₂ V₃ dT dp : ℝ) :
    (V₂ - V₁ ≠ 0 → (-S₁ * dT + V₁ * dp = -S₂ * dT + V₂ * dp ↔ dp = (S₂ - S₁) / (V₂ - V₁) * dT)) ∧
    ((S₂ - S₁) * (V₃ - V₁) - (S₃ - S₁) * (V₂ - V₁) ≠ 0 → -S₁ * dT + V₁ * dp = -S₂ * dT + V₂ * dp →
      -S₁ * dT + V₁ * dp = -S₃ * dT + V₃ * dp → dT = 0 ∧ dp = 0) := by
  refine ⟨fun h => ?_, fun h a b => ⟨?_, ?_⟩⟩
  · rw [div_mul_eq_mul_div, eq_div_iff h]; constructor <;> intro h <;> linarith
  · exact (mul_eq_zero.1 (by linear_combination (V₃ - V₁) * a - (V₂ - V₁) * b :
      ((S₂ - S₁) * (V₃ - V₁) - (S₃ - S₁) * (V₂ - V₁)) * dT = 0)).resolve_left h
  · exact (mul_eq_zero.1 (by linear_combination (S₃ - S₁) * a - (S₂ - S₁) * b :
      ((S₂ - S₁) * (V₃ - V₁) - (S₃ - S₁) * (V₂ - V₁)) * dp = 0)).resolve_left h

example := (proste_izbire 1 2 3 2 1 9 1 (-1)).1 (by norm_num)
example := (proste_izbire 1 2 3 2 1 9 0 0).2 (by norm_num) (by norm_num) (by norm_num)

/-- Predpisan tlak odvzame eno spremenljivko: ostane C − P + 1.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#stalen-tlak
besedilo: »izgubimo eno izbiro in ostane $C - P + 1$.« -/
theorem stalen_tlak (C P : ℕ) (hC : 1 ≤ C) (hP : 1 ≤ P) : ((spremenljivk C P : ℤ) - 1) - enacb C P = C - P + 1 := by
  have := stetje C P hC hP; omega

example := stalen_tlak 1 1 le_rfl le_rfl

/-- Čista snov: področje 2, meja 1, trojna točka 0; štirih faz čista snov v ravnotežju nima (F bi bil −1).
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#cista-snov
besedilo: »- **Čista snov:** področje $F = 2$, meja $F = 1$, trojna točka $F = 0$.« -/
theorem cista_snov : (spremenljivk 1 1 : ℤ) - enacb 1 1 = 2 ∧ (spremenljivk 1 2 : ℤ) - enacb 1 2 = 1 ∧
    (spremenljivk 1 3 : ℤ) - enacb 1 3 = 0 ∧ (spremenljivk 1 4 : ℤ) - enacb 1 4 = -1 := by decide

/-- Naloga 3 (b): voda, led in para.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#umerjanje
besedilo: »(b) $C = 1$ in $P = 3$, zato $F = 1 - 3 + 2 = 0$.« -/
theorem umerjanje : (spremenljivk 1 3 : ℤ) - enacb 1 3 = 1 - 3 + 2 ∧ (1 - 3 + 2 : ℤ) = 0 := by decide

/-- Naloga 3 (c): led in raztopina imata pri stalnem tlaku eno prostost, s trdnim hidratom nobene.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#hladilna-kopel
besedilo: »S trdnim hidratom so tri faze: $2 - 3 + 1 = 0$. Temperatura je stalna« -/
theorem hladilna_kopel : (spremenljivk 2 2 : ℤ) - 1 - enacb 2 2 = 1 ∧ (spremenljivk 2 3 : ℤ) - 1 - enacb 2 3 = 0 := by decide

/-- Kviz: vrstni red 0, 1, 2, 3.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#kviz-prostosti
besedilo: »po vrsti $1 - 3 + 2 = 0$, $1 - 2 + 2 = 1$, $1 - 1 + 2 = 2$ in $2 - 1 + 2 = 3$.« -/
theorem kviz_prostosti : (spremenljivk 1 3 : ℤ) - enacb 1 3 = 0 ∧ (spremenljivk 1 2 : ℤ) - enacb 1 2 = 1 ∧
    (spremenljivk 1 1 : ℤ) - enacb 1 1 = 2 ∧ (spremenljivk 2 1 : ℤ) - enacb 2 1 = 3 := by decide

/-! ## Kemijski potencial in meja -/

/-- Prehod dn molov iz α v β spremeni G = n^α μ^α + n^β μ^β za (μ^β − μ^α) dn.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#prehod-snovi
besedilo: »$$\mathrm{d}G = (\mu^\beta - \mu^\alpha)\,\mathrm{d}n.$$« -/
theorem prehod_snovi (μα μβ nα nβ dn : ℝ) : ((nα - dn) * μα + (nβ + dn) * μβ) - (nα * μα + nβ * μβ) = (μβ - μα) * dn := by ring

/-- Ravnotežje (noben majhen prehod v nobeno smer ne zmanjša G) je natanko enakost potencialov; sicer G zmanjša prehod v fazo z manjšim μ.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#ravnotezje-faz
besedilo: »v ravnotežju natanko tedaj, ko je $\mu^\alpha = \mu^\beta$.« -/
theorem ravnotezje_faz (μα μβ ε : ℝ) (hε : 0 < ε) : ((∀ dn, |dn| ≤ ε → 0 ≤ (μβ - μα) * dn) ↔ μα = μβ) ∧
    (μα = μβ → ∀ dn, (μβ - μα) * dn = 0) ∧ (μβ < μα → ∀ dn > 0, (μβ - μα) * dn < 0) ∧ (μα < μβ → ∀ dn < 0, (μβ - μα) * dn < 0) := by
  refine ⟨⟨fun h => ?_, fun h dn _ => by simp [h]⟩, fun h dn => by simp [h], fun h dn hd => mul_neg_of_neg_of_pos (sub_neg.2 h) hd,
    fun h dn hd => mul_neg_of_pos_of_neg (sub_pos.2 h) hd⟩
  have a := h ε (abs_of_pos hε).le
  have b := h (-ε) (by rw [abs_neg, abs_of_pos hε])
  have : (μβ - μα) * ε = 0 := by linarith
  rcases mul_eq_zero.1 this with h | h <;> linarith

example := (ravnotezje_faz 1 1 1 one_pos).2.1 rfl 1
example := (ravnotezje_faz 2 1 1 one_pos).2.2.1 (by norm_num) 1 one_pos
example := (ravnotezje_faz 1 2 1 one_pos).2.2.2 (by norm_num) (-1) (by norm_num)

/-- Stabilna je faza z najmanjšim μ: če je μ₀ najmanjši, je pri isti množini snovi G vsake porazdelitve po fazah vsaj toliko kot vse v tej
fazi, in strogo večja, če je kaj snovi v fazi z večjim μ.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#stabilna-faza
besedilo: »Stabilna je torej faza z **najmanjšim** $\mu$.« -/
theorem stabilna_faza {ι : Type} [Fintype ι] (μ n : ι → ℝ) (i₀ : ι) (hm : ∀ i, μ i₀ ≤ μ i) (hn : ∀ i, 0 ≤ n i) :
    (∑ i, n i) * μ i₀ ≤ ∑ i, n i * μ i ∧ ((∃ i, 0 < n i ∧ μ i₀ < μ i) → (∑ i, n i) * μ i₀ < ∑ i, n i * μ i) := by
  rw [Finset.sum_mul]
  have l : ∀ i ∈ Finset.univ, n i * μ i₀ ≤ n i * μ i := fun i _ => mul_le_mul_of_nonneg_left (hm i) (hn i)
  exact ⟨Finset.sum_le_sum l, fun ⟨i, a, b⟩ => Finset.sum_lt_sum l ⟨i, Finset.mem_univ i, mul_lt_mul_of_pos_left b a⟩⟩

example := (stabilna_faza (ι := Fin 2) (![1, 2]) (fun _ => 1) 0 (fun i => by fin_cases i <;> norm_num) (fun _ => zero_le_one)).2
  ⟨1, one_pos, by norm_num⟩

/-- Verižno pravilo za μ vzdolž krivulje (t(s), p(s)).
pomozno -/
theorem pot_krivulja (μ : ℝ × ℝ → ℝ) (t p : ℝ → ℝ) (S V t' p' s : ℝ) (h : Pot μ S V (t s) (p s)) (ht : HasDerivAt t t' s)
    (hp : HasDerivAt p p' s) : HasDerivAt (fun r => μ (t r, p r)) (-S * t' + V * p') s := by
  unfold Pot at h
  exact (HasFDerivAt.comp_hasDerivAt (f := fun r => (t r, p r)) s h (ht.prodMk hp)).congr_deriv (by simp)

/-- Iz dμ = −S_m dT + V_m dp: pri stalnem tlaku je naklon μ(T) enak −S_m in pri S_m > 0 negativen, pri stalni temperaturi je naklon μ(p)
enak V_m.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#naklon-mu
besedilo: »$\mu$ z rastočo temperaturo pada z naklonom $-S_\mathrm{m}$.« -/
theorem naklon_mu (μ : ℝ × ℝ → ℝ) (S V T p : ℝ) (h : Pot μ S V T p) :
    HasDerivAt (fun t => μ (t, p)) (-S) T ∧ HasDerivAt (fun q => μ (T, q)) V p ∧ (0 < S → deriv (fun t => μ (t, p)) T < 0) := by
  have d : HasDerivAt (fun t => μ (t, p)) (-S) T :=
    (pot_krivulja μ (fun t => t) (fun _ => p) S V 1 0 T h (hasDerivAt_id' T) (hasDerivAt_const T p)).congr_deriv (by ring)
  refine ⟨d, ?_, fun hS => by rw [d.deriv]; linarith⟩
  · exact (pot_krivulja μ (fun _ => T) (fun q => q) S V 0 1 p h (hasDerivAt_const p T) (hasDerivAt_id' p)).congr_deriv (by ring)

/-- Pri S_s < S_l < S_g ima črta trdnine po velikosti najmanjši naklon, črta plina največjega.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#strmine-crt
besedilo: »zato je premica trdnine najbolj položna, premica plina pa najbolj strma.« -/
theorem strmine_crt (μs μl μg : ℝ × ℝ → ℝ) (Ss Sl Sg Vs Vl Vg T p : ℝ) (hs : Pot μs Ss Vs T p) (hl : Pot μl Sl Vl T p) (hg : Pot μg Sg Vg T p)
    (h0 : 0 < Ss) (h₁ : Ss < Sl) (h₂ : Sl < Sg) :
    |deriv (fun t => μs (t, p)) T| < |deriv (fun t => μl (t, p)) T| ∧ |deriv (fun t => μl (t, p)) T| < |deriv (fun t => μg (t, p)) T| := by
  rw [(naklon_mu μs Ss Vs T p hs).1.deriv, (naklon_mu μl Sl Vl T p hl).1.deriv, (naklon_mu μg Sg Vg T p hg).1.deriv, abs_neg, abs_neg, abs_neg,
    abs_of_pos h0, abs_of_pos (h0.trans h₁), abs_of_pos ((h0.trans h₁).trans h₂)]
  exact ⟨h₁, h₂⟩

/-- Linearni potencial (priča).
pomozno -/
theorem pot_lin (a S V T p : ℝ) : Pot (fun x => a + (-S * x.1 + V * x.2)) S V T p := by
  have := ((((-S) • ContinuousLinearMap.fst ℝ ℝ ℝ + V • ContinuousLinearMap.snd ℝ ℝ ℝ)).hasFDerivAt (x := (T, p))).const_add a
  exact this

example := (naklon_mu _ 1 1 1 1 (pot_lin 0 1 1 1 1)).2.2 one_pos

example := strmine_crt _ _ _ 1 2 3 1 1 1 1 1 (pot_lin 0 1 1 1 1) (pot_lin 0 2 1 1 1) (pot_lin 0 3 1 1 1) one_pos (by norm_num) (by norm_num)

/-- Pod trojno točko tekočina ni nikjer najbolj stabilna (premice μ skozi skupno točko). Za vodo zadošča V_l ≤ V_s in V_l < V_g, za snov s
trdnino, gostejšo od tekočine (CO₂), pa, da je meja taljenja strmejša od meje izparevanja.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#pod-trojno-tocko
besedilo: »Še nižje premica tekočine ni nikjer najnižja, zato led **sublimira**« -/
theorem pod_trojno (Ss Sl Sg Vs Vl Vg T₃ p₃ m T p : ℝ) (h₁ : Ss < Sl) (h₂ : Sl < Sg)
    (hv : (Vl ≤ Vs ∧ Vl < Vg) ∨ (Vl - Vs) * (Sg - Sl) < (Vg - Vl) * (Sl - Ss)) (hp : p < p₃) :
    m - Ss * (T - T₃) + Vs * (p - p₃) < m - Sl * (T - T₃) + Vl * (p - p₃) ∨
    m - Sg * (T - T₃) + Vg * (p - p₃) < m - Sl * (T - T₃) + Vl * (p - p₃) := by
  have a := sub_pos.2 h₁
  have b := sub_pos.2 h₂
  have k : (Vl - Vs) * (Sg - Sl) < (Vg - Vl) * (Sl - Ss) := by
    rcases hv with ⟨u, v⟩ | v
    · exact lt_of_le_of_lt (mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.2 u) b.le) (mul_pos (sub_pos.2 v) a)
    · exact v
  by_contra c
  rw [not_or, not_lt, not_lt] at c
  have x := mul_le_mul_of_nonneg_left c.1 b.le
  have y := mul_le_mul_of_nonneg_left c.2 a.le
  have z := mul_lt_mul_of_neg_right k (sub_neg.2 hp)
  linarith

example := pod_trojno 1 2 3 2 1 9 1 1 0 1 0 (by norm_num) (by norm_num) (Or.inl (by norm_num)) (by norm_num)
example := pod_trojno 1 2 3 1 2 9 1 1 0 1 0 (by norm_num) (by norm_num) (Or.inr (by norm_num)) (by norm_num)

/-- Nad tlakom trojne točke (voda: V_l < V_s, V_l < V_g) je pri trojni temperaturi črta tekočine strogo najnižja, zato segrevanje pri takem
tlaku vodi skozi področje tekočine.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#nad-trojno-tocko
besedilo: »Pri $1\,\mathrm{kPa}$ pot pri vsaki hitrosti pelje skozi področje tekočine« -/
theorem nad_trojno (Ss Sl Sg Vs Vl Vg T₃ p₃ m p : ℝ) (hv : Vl < Vs) (hg : Vl < Vg) (hp : p₃ < p) :
    ∃ T, m - Sl * (T - T₃) + Vl * (p - p₃) < m - Ss * (T - T₃) + Vs * (p - p₃) ∧
      m - Sl * (T - T₃) + Vl * (p - p₃) < m - Sg * (T - T₃) + Vg * (p - p₃) :=
  ⟨T₃, by nlinarith [mul_pos (sub_pos.2 hv) (sub_pos.2 hp)], by nlinarith [mul_pos (sub_pos.2 hg) (sub_pos.2 hp)]⟩

example := nad_trojno 1 2 3 2 1 9 273.16 0.6117 0 1 (by norm_num) (by norm_num) (by norm_num)

/-- Tališče pod dodatnim tlakom Δp: premici se dvigneta za V_m Δp; novo presečišče je levo, kadar ima led večjo molsko prostornino, sicer desno.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#talisce-pod-tlakom
besedilo: »Premica ledu se dvigne bolj kot premica vode, zato se presečišče pomakne v levo: tališče se **zniža**« -/
theorem talisce (Ss Sl Vs Vl T₀ T' m dp : ℝ) (hS : Ss < Sl) (hp : 0 < dp)
    (h : m - Ss * (T' - T₀) + Vs * dp = m - Sl * (T' - T₀) + Vl * dp) :
    T' - T₀ = (Vl - Vs) * dp / (Sl - Ss) ∧ (Vl < Vs → T' < T₀) ∧ (Vs < Vl → T₀ < T') := by
  have p : 0 < Sl - Ss := sub_pos.2 hS
  have e : T' - T₀ = (Vl - Vs) * dp / (Sl - Ss) := by rw [eq_div_iff p.ne']; linarith
  refine ⟨e, fun v => ?_, fun v => ?_⟩
  · have := div_neg_of_neg_of_pos (mul_neg_of_neg_of_pos (sub_neg.2 v) hp) p; linarith
  · have := div_pos (mul_pos (sub_pos.2 v) hp) p; linarith

example := (talisce 1 2 2 1 1 0 0 1 (by norm_num) one_pos (by norm_num)).2.1 (by norm_num)
example := (talisce 1 2 1 2 0 1 0 1 (by norm_num) one_pos (by norm_num)).2.2 (by norm_num)

/-! ## Clapeyronova enačba -/

/-- Clapeyronova enačba: vzdolž meje p(T) sta potenciala enaka, zato je ΔV dp = ΔS dT; iz H = μ + T S sledi ΔS = ΔH/T.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#clapeyron
besedilo: »$$\frac{\mathrm{d}p}{\mathrm{d}T} = \frac{\Delta_\mathrm{tr}H}{T\,\Delta_\mathrm{tr}V}.$$« -/
theorem clapeyron (μα μβ : ℝ × ℝ → ℝ) (p : ℝ → ℝ) (p' T Sα Sβ Vα Vβ Hα Hβ : ℝ) (hT : T ≠ 0) (hV : Vβ - Vα ≠ 0)
    (hα : Pot μα Sα Vα T (p T)) (hβ : Pot μβ Sβ Vβ T (p T)) (hp : HasDerivAt p p' T) (hm : ∀ᶠ t in 𝓝 T, μα (t, p t) = μβ (t, p t))
    (eα : Hα = μα (T, p T) + T * Sα) (eβ : Hβ = μβ (T, p T) + T * Sβ) :
    -Sα + Vα * p' = -Sβ + Vβ * p' ∧ p' = (Sβ - Sα) / (Vβ - Vα) ∧ Sβ - Sα = (Hβ - Hα) / T ∧ p' = (Hβ - Hα) / (T * (Vβ - Vα)) := by
  have a : HasDerivAt (fun t => μα (t, p t)) (-Sα + Vα * p') T :=
    (pot_krivulja μα (fun t => t) p Sα Vα 1 p' T hα (hasDerivAt_id' T) hp).congr_deriv (by ring)
  have b : HasDerivAt (fun t => μβ (t, p t)) (-Sβ + Vβ * p') T :=
    (pot_krivulja μβ (fun t => t) p Sβ Vβ 1 p' T hβ (hasDerivAt_id' T) hp).congr_deriv (by ring)
  have e := a.unique (b.congr_of_eventuallyEq hm)
  have s : p' = (Sβ - Sα) / (Vβ - Vα) := by rw [eq_div_iff hV]; linarith
  have q : Sβ - Sα = (Hβ - Hα) / T := by rw [eq_div_iff hT, eα, eβ, hm.self_of_nhds]; ring
  exact ⟨e, s, q, by rw [s, q, div_div]⟩

example := clapeyron (fun x => 0 + (-1 * x.1 + 1 * x.2)) (fun x => 0 + (-2 * x.1 + 2 * x.2)) (fun t => t) 1 1 1 2 1 2 1 2 one_ne_zero (by norm_num)
  (pot_lin 0 1 1 1 1) (pot_lin 0 2 2 1 1) (hasDerivAt_id' 1) (Eventually.of_forall fun t => by ring) (by norm_num) (by norm_num)

/-- Led: naklon −1,35 · 10⁷ Pa/K (na 5 · 10⁴), torej 135 bar (1 bar = 10⁵ Pa) za kelvin.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#led
besedilo: »$$\frac{6010}{273{,}15 \cdot (-1{,}63 \cdot 10^{-6})} = -1{,}35 \cdot 10^{7}\,\mathrm{Pa/K}.$$« -/
theorem led : |(6010 / (273.15 * (-1.63e-6)) : ℝ) - -1.35e7| ≤ 5e4 ∧ (1.35e7 / 1e5 : ℝ) = 135 := by
  refine ⟨by rw [abs_le]; constructor <;> norm_num, by norm_num⟩

/-- Predznak naklona meje pri taljenju (ΔH > 0): pri ΔV < 0 (led) je negativen, pri ΔV > 0 (trdnina gostejša od tekočine) pozitiven.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#nagib-meje
besedilo: »Pri večini snovi je trdnina gostejša od tekočine in se tališče s tlakom zviša.« -/
theorem nagib (dH T dV : ℝ) (hH : 0 < dH) (hT : 0 < T) : (dV < 0 → dH / (T * dV) < 0) ∧ (0 < dV → 0 < dH / (T * dV)) :=
  ⟨fun h => div_neg_of_pos_of_neg hH (mul_neg_of_pos_of_neg hT h), fun h => div_pos hH (mul_pos hT h)⟩

example := (nagib 6010 273.15 (-1.63e-6) (by norm_num) (by norm_num)).1 (by norm_num)
example := (nagib 1 1 1 one_pos one_pos).2 one_pos

/-! ## Parni tlak -/

/-- Tabela: tretji stolpec je ln p (na 0,0005).
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#tabela-ln
besedilo: »| $40$ | $7{,}38$ | $1{,}999$ | | $60$ | $19{,}9$ | $2{,}991$ | | $80$ | $47{,}4$ | $3{,}859$ |« -/
theorem tabela_ln : |Real.log 2.34 - 0.850| ≤ 0.0005 ∧ |Real.log 7.38 - 1.999| ≤ 0.0005 ∧ |Real.log 19.9 - 2.991| ≤ 0.0005 ∧
    |Real.log 47.4 - 3.859| ≤ 0.0005 ∧ |Real.log 101.3 - 4.618| ≤ 0.0005 := by
  have a := (ln_ocena 1 : (0.8501507 : ℝ) ≤ Real.log (2.34) ∧ Real.log (2.34) ≤ 0.8501512)
  have b := (ln_ocena 2 : (1.9987734 : ℝ) ≤ Real.log (7.38) ∧ Real.log (7.38) ≤ 1.9987739)
  have c := (ln_ocena 4 : (2.9907195 : ℝ) ≤ Real.log (19.9) ∧ Real.log (19.9) ≤ 2.9907200)
  have d := (ln_ocena 5 : (3.8586220 : ℝ) ≤ Real.log (47.4) ∧ Real.log (47.4) ≤ 3.8586225)
  have e := (ln_ocena 6 : (4.6180862 : ℝ) ≤ Real.log (101.3) ∧ Real.log (101.3) ≤ 4.6180867)
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> linarith [a.1, a.2, b.1, b.2, c.1, c.2, d.1, d.2, e.1, e.2]

/-- Prvih 20 stopinj poveča tlak 3,2-krat, zadnjih 2,1-krat (na 0,05).
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#razmerja
besedilo: »Prvih $20$ stopinj poveča tlak $3{,}2$-krat, zadnjih le $2{,}1$-krat.« -/
theorem razmerja : |(7.38 / 2.34 : ℝ) - 3.2| ≤ 0.05 ∧ |(101.3 / 47.4 : ℝ) - 2.1| ≤ 0.05 := by
  constructor <;> rw [abs_le] <;> constructor <;> norm_num

/-- Skozi prve tri točke tabele ne gre nobena premica p = a + b t in nobena eksponentna funkcija p = a e^(b t).
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#ni-premica
besedilo: »Rast torej ni niti premica niti čista eksponentna funkcija temperature.« -/
theorem ni_premica : (¬∃ a b : ℝ, a + b * 20 = 2.34 ∧ a + b * 40 = 7.38 ∧ a + b * 60 = 19.9) ∧
    ¬∃ a b : ℝ, a * Real.exp (b * 20) = 2.34 ∧ a * Real.exp (b * 40) = 7.38 ∧ a * Real.exp (b * 60) = 19.9 := by
  constructor
  · rintro ⟨a, b, h₁, h₂, h₃⟩; linarith
  · rintro ⟨a, b, h₁, h₂, h₃⟩
    have e : Real.exp (b * 40) * Real.exp (b * 40) = Real.exp (b * 20) * Real.exp (b * 60) := by
      rw [← Real.exp_add, ← Real.exp_add]; congr 1; ring
    have q : (7.38 * 7.38 : ℝ) = 2.34 * 19.9 := by
      rw [← h₁, ← h₂, ← h₃]
      calc a * Real.exp (b * 40) * (a * Real.exp (b * 40)) = a * a * (Real.exp (b * 40) * Real.exp (b * 40)) := by ring
        _ = a * Real.exp (b * 20) * (a * Real.exp (b * 60)) := by rw [e]; ring
    norm_num at q

/-- Prirastek ln p, deljen s prirastkom 1/T: −5272, −5174, −5106 in −5004 K (na 0,5, iz tlakov v tabeli).
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#stalni-nakloni
besedilo: »dobiš $-5272$; $-5174$; $-5106$ in $-5004\,\mathrm{K}$.« -/
theorem stalni_nakloni : |Real.log (7.38 / 2.34) / (1 / K 40 - 1 / K 20) - -5272| ≤ 0.5 ∧
    |Real.log (19.9 / 7.38) / (1 / K 60 - 1 / K 40) - -5174| ≤ 0.5 ∧ |Real.log (47.4 / 19.9) / (1 / K 80 - 1 / K 60) - -5106| ≤ 0.5 ∧
    |Real.log (101.3 / 47.4) / (1 / K 100 - 1 / K 80) - -5004| ≤ 0.5 := by
  have a := (ln_ocena 1 : (1.1486225 : ℝ) ≤ Real.log (7.38 / 2.34) ∧ Real.log (7.38 / 2.34) ≤ 1.1486230)
  have b := (ln_ocena 1 : (0.9919458 : ℝ) ≤ Real.log (19.9 / 7.38) ∧ Real.log (19.9 / 7.38) ≤ 0.9919463)
  have c := (ln_ocena 1 : (0.8679022 : ℝ) ≤ Real.log (47.4 / 19.9) ∧ Real.log (47.4 / 19.9) ≤ 0.8679027)
  have d := (ln_ocena 1 : (0.7594639 : ℝ) ≤ Real.log (101.3 / 47.4) ∧ Real.log (101.3 / 47.4) ≤ 0.7594644)
  have e : ∀ x s t : ℝ, 0 < s → 0 < t → t = s + 20 → x / (1 / t - 1 / s) = x * -(s * t / 20) := by
    intro x s t hs ht h
    have : 1 / t - 1 / s = -(20 / (s * t)) := by rw [h]; field_simp; ring
    rw [this, div_neg, mul_neg, div_div_eq_mul_div, mul_div_assoc]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [e _ _ _ (by norm_num [K]) (by norm_num [K]) (by norm_num [K]), abs_le] <;> simp only [K] <;>
    constructor <;> linarith [a.1, a.2, b.1, b.2, c.1, c.2, d.1, d.2]

/-- Naklon premice je −ΔH/R: 43,8 in 41,6 kJ/mol (na 0,05).
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#entalpija-iz-naklona
besedilo: »Iz izmerjenih $-5272$ do $-5004\,\mathrm{K}$ tako dobimo od $43{,}8$ do $41{,}6\,\mathrm{kJ/mol}$« -/
theorem entalpija_iz_naklona (H₁ H₂ : ℝ) (h₁ : -(H₁ / R0) = -5272) (h₂ : -(H₂ / R0) = -5004) :
    |H₁ / 1000 - 43.8| ≤ 0.05 ∧ |H₂ / 1000 - 41.6| ≤ 0.05 := by
  have r : R0 ≠ 0 := by norm_num [R0]
  have a : H₁ = 5272 * R0 := (div_eq_iff r).1 (neg_injective h₁)
  have b : H₂ = 5004 * R0 := (div_eq_iff r).1 (neg_injective h₂)
  rw [a, b, R0]; constructor <;> rw [abs_le] <;> constructor <;> norm_num

example := entalpija_iz_naklona (5272 * R0) (5004 * R0) (by norm_num [R0]) (by norm_num [R0])

/-- Diferencialna oblika: iz Clapeyronove enačbe z ΔV = V_m(g) (tekočina zanemarjena) in V_m(g) = RT/p; enako za K = p/p°.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#diferencialna
besedilo: »$$\frac{\mathrm{d}\ln p}{\mathrm{d}T} = \frac{\Delta_\mathrm{vap}H}{RT^2}.$$« -/
theorem diferencialna (p : ℝ → ℝ) (p' T R H dV Vg : ℝ) (hT : 0 < T) (hR : 0 < R) (h0 : 0 < p T) (hp : HasDerivAt p p' T)
    (hc : p' = H / (T * dV)) (h₁ : dV = Vg) (h₂ : Vg = R * T / p T) :
    p' = p T * H / (R * T ^ 2) ∧ HasDerivAt (fun t => Real.log (p t)) (H / (R * T ^ 2)) T ∧
    ∀ p0 > 0, HasDerivAt (fun t => Real.log (p t / p0)) (H / (R * T ^ 2)) T := by
  have e : p' = p T * H / (R * T ^ 2) := by rw [hc, h₁, h₂]; field_simp
  have k : p' / p T = H / (R * T ^ 2) := by rw [e]; field_simp
  refine ⟨e, k ▸ hp.log h0.ne', fun p0 q => ?_⟩
  refine ((hp.div_const p0).log (div_pos h0 q).ne').congr_deriv ?_
  rw [← k]; field_simp

example := (diferencialna (fun t => t) 1 1 1 1 1 1 one_pos one_pos one_pos (hasDerivAt_id' 1) (by norm_num) rfl (by norm_num)).2.2 1 one_pos

/-- Clausius-Clapeyronova enačba: vse tri predpostavke (zanemarjena prostornina kondenzirane faze, idealna para, stalna entalpija) na
vsem območju; Clapeyronova enačba je predpostavka `hc`.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#clausius-clapeyron
besedilo: »$$\ln\frac{p_2}{p_1} = -\frac{\Delta_\mathrm{vap}H}{R}\left(\frac{1}{T_2} - \frac{1}{T_1}\right)$$« -/
theorem clausius_clapeyron (p p' dV Vg H : ℝ → ℝ) (R H₀ T₁ T₂ : ℝ) (hR : 0 < R) (h₁ : 0 < T₁) (h₂ : 0 < T₂)
    (h0 : ∀ t ∈ Set.uIcc T₁ T₂, 0 < p t) (hp : ∀ t ∈ Set.uIcc T₁ T₂, HasDerivAt p (p' t) t)
    (hc : ∀ t ∈ Set.uIcc T₁ T₂, p' t = H t / (t * dV t)) (a₁ : ∀ t ∈ Set.uIcc T₁ T₂, dV t = Vg t)
    (a₂ : ∀ t ∈ Set.uIcc T₁ T₂, Vg t = R * t / p t) (a₃ : ∀ t ∈ Set.uIcc T₁ T₂, H t = H₀) :
    Real.log (p T₂ / p T₁) = -(H₀ / R) * (1 / T₂ - 1 / T₁) := by
  have d : ∀ t ∈ Set.uIcc T₁ T₂, HasDerivAt (fun t => Real.log (p t)) ((H₀ + 0 * (t - T₁)) / (R * t ^ 2)) t := fun t ht => by
    have := (diferencialna p (p' t) t R (H t) (dV t) (Vg t) (lt_of_lt_of_le (lt_min h₁ h₂) ht.1) hR (h0 t ht) (hp t ht) (hc t ht)
      (a₁ t ht) (a₂ t ht)).2.1
    rw [a₃ t ht] at this
    simpa using this
  have := prirastek (fun t => Real.log (p t)) R H₀ 0 T₁ T₂ hR.ne' h₁ h₂ d
  rw [Real.log_div (h0 _ Set.right_mem_uIcc).ne' (h0 _ Set.left_mem_uIcc).ne', this]; ring

example := clausius_clapeyron (fun t => Real.exp (-t⁻¹)) (fun t => Real.exp (-t⁻¹) * (t ^ 2)⁻¹) (fun t => 1 * t / Real.exp (-t⁻¹))
  (fun t => 1 * t / Real.exp (-t⁻¹)) (fun _ => 1) 1 1 1 2 one_pos one_pos two_pos (fun _ _ => Real.exp_pos _)
  (fun t ht => by
    have : 0 < t := lt_of_lt_of_le (by norm_num) ht.1
    simpa using (hasDerivAt_inv this.ne').neg.exp)
  (fun t ht => by
    have : 0 < t := lt_of_lt_of_le (by norm_num) ht.1
    have := Real.exp_pos (-t⁻¹)
    field_simp) (fun _ _ => rfl) (fun _ _ => rfl) (fun _ _ => rfl)

/-- Naloga 2, korak 6: integral.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#integral
besedilo: »Entalpija je stalna, zato integriramo $\int T^{-2}\,\mathrm{d}T = -1/T$« -/
theorem integral_t (T : ℝ) (hT : T ≠ 0) : HasDerivAt (fun t : ℝ => -1 / t) (1 / T ^ 2) T := by
  convert (hasDerivAt_inv hT).const_mul (-1) using 1
  · funext t; rw [div_eq_mul_inv]
  · field_simp

example := integral_t 1 one_ne_zero

/-- Naloga 2, korak 7: sublimacijska entalpija je −R krat naklon premice ln p proti 1/T.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#iz-meritev
besedilo: »Sublimacijska entalpija je $-R$ krat naklon.« -/
theorem iz_meritev (H T₁ p₁ T₂ p₂ : ℝ) (hT : 1 / T₂ - 1 / T₁ ≠ 0) (h : CC H T₁ p₁ T₂ p₂) :
    H = -R0 * (Real.log (p₂ / p₁) / (1 / T₂ - 1 / T₁)) := by
  have : R0 ≠ 0 := by norm_num [R0]
  rw [h, mul_div_cancel_right₀ _ hT]; field_simp

example := iz_meritev 1 1 1 2 _ (by norm_num) (cc_prica 1 1 1 2 one_pos)

/-- Trojna točka: iz H_g − H_s = (H_l − H_s) + (H_g − H_l) in pozitivne talilne entalpije je sublimacijska večja, zato je pri istem T in isti
spremembi prostornine RT/p večji tudi naklon.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#sublimacija-strmejsa
besedilo: »$\Delta_\mathrm{sub}H = \Delta_\mathrm{fus}H + \Delta_\mathrm{vap}H$. Talilna entalpija je pozitivna, torej je sublimacijska večja.« -/
theorem sublimacija_strmejsa (Hs Hl Hg R T p : ℝ) (hf : 0 < Hl - Hs) (hR : 0 < R) (hT : 0 < T) (hp : 0 < p) :
    Hg - Hs = (Hl - Hs) + (Hg - Hl) ∧ Hg - Hl < Hg - Hs ∧ (Hg - Hl) / (T * (R * T / p)) < (Hg - Hs) / (T * (R * T / p)) := by
  refine ⟨by ring, by linarith, div_lt_div_of_pos_right (by linarith) (by positivity)⟩

example := sublimacija_strmejsa 0 1 2 1 1 1 (by norm_num) one_pos one_pos one_pos

/-- Preizkus predznaka: pri višji temperaturi je parni tlak večji.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#preizkus
besedilo: »Preizkus: pri višji temperaturi mora biti parni tlak večji.« -/
theorem preizkus (H T₁ p₁ T₂ p₂ : ℝ) (hH : 0 < H) (h₁ : 0 < T₁) (h : T₁ < T₂) (a₁ : 0 < p₁) (a₂ : 0 < p₂) (hc : CC H T₁ p₁ T₂ p₂) :
    p₁ < p₂ := by
  have d : 1 / T₂ - 1 / T₁ < 0 := sub_neg.2 (one_div_lt_one_div_of_lt h₁ h)
  have l : 0 < Real.log (p₂ / p₁) := by
    rw [hc]; exact mul_pos_of_neg_of_neg (neg_neg_of_pos (div_pos hH (by norm_num [R0]))) d
  exact (one_lt_div a₁).1 ((Real.log_pos_iff (div_pos a₂ a₁).le).1 l)

example := preizkus 1 1 1 2 _ one_pos one_pos (by norm_num) one_pos (mul_pos (Real.exp_pos _) one_pos) (cc_prica 1 1 1 2 one_pos)

/-- Stopinje Celzija v 1/T: pri podatkih primera 1 (100 in 121 °C) bi dobili tlak nad 4 · 10⁵ kPa, več kot tisočkrat preveč.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#celzij
besedilo: »S stopinjami Celzija dobiš tlake, napačne za več velikostnih redov.« -/
theorem celzij (p p' : ℝ) (h0 : 0 < p) (h0' : 0 < p') (h : CC 40700 100 101.3 121 p) (h' : CC 40700 373.15 101.3 394.15 p') :
    4e5 < p ∧ 1000 * p' < p := by
  have e := iz_cc (by norm_num) h0 h rfl
  have e' := iz_cc (by norm_num) h0' h' rfl
  have x := abs_le.1 (okoli (exp_ocena (8.4950745) (8.4970746) (ha := (ln_ocena (a := 8.4338105) (b := 8.4950745) (12)).2) (hb := (ln_ocena (a := 8.4970746) (b := 8.5564150) (12)).1)) :
      |Real.exp (-(40700 / 8.314) * (1 / 121 - 1 / 100)) - 4900| ≤ 300)
  have y := abs_le.1 (okoli (exp_ocena (0.6979702) (0.6999703) (ha := (ln_ocena (a := 0.6418528) (b := 0.6979702) (0)).2) (hb := (ln_ocena (a := 0.6999703) (b := 0.7419384) (1)).1)) :
      |Real.exp (-(40700 / 8.314) * (1 / 394.15 - 1 / 373.15)) - 2| ≤ 0.1)
  constructor <;> linarith [x.1, y.2]

example := celzij _ _ (mul_pos (Real.exp_pos _) (by norm_num)) (mul_pos (Real.exp_pos _) (by norm_num)) (cc_prica _ _ _ _ (by norm_num))
  (cc_prica _ _ _ _ (by norm_num))

/-- Bolj natančno: tekočina s potencialom, povečanim za V_m Δp, je v ravnotežju z idealno paro μ° + RT ln p.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#dodatni-tlak
besedilo: »$$\ln\frac{p}{p_0} = \frac{V_\mathrm{m}\,\Delta p}{RT}$$« -/
theorem dodatni_tlak (μl μg R T Vm dp p0 p : ℝ) (hR : 0 < R) (hT : 0 < T) (h0 : 0 < p0) (hp : 0 < p)
    (h₁ : μl = μg + R * T * Real.log p0) (h₂ : μl + Vm * dp = μg + R * T * Real.log p) : Real.log (p / p0) = Vm * dp / (R * T) := by
  rw [Real.log_div hp.ne' h0.ne', eq_div_iff (mul_pos hR hT).ne']; linarith

example := dodatni_tlak 0 0 1 1 0 1 1 1 one_pos one_pos one_pos one_pos (by simp) (by simp)

/-- Voda, 9 bar: povečanje pod 1 % za vsako V_m do 22 cm³/mol (tekoča voda ima okoli 18 cm³/mol) in T vsaj 273,15 K; podatka o V_m in T v
lekciji nista zapisana.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#devet-barov
besedilo: »Pri vodi in dodatnih $9\,\mathrm{bar}$ je to manj kot $1\,\%$.« -/
theorem devet_barov (Vm T p0 p : ℝ) (v0 : 0 < Vm) (hv : Vm ≤ 2.2e-5) (hT : 273.15 ≤ T) (h0 : 0 < p0) (hp : 0 < p)
    (h : Real.log (p / p0) = Vm * 9e5 / (R0 * T)) :
    p0 < p ∧ p < 1.01 * p0 := by
  have t : 0 < R0 * T := mul_pos (by norm_num [R0]) (by linarith)
  have b : Vm * 9e5 / (R0 * T) ≤ 0.0088 := by rw [div_le_iff₀ t, R0]; linarith
  have c : 0 < Vm * 9e5 / (R0 * T) := div_pos (by linarith) t
  have q := div_pos hp h0
  constructor
  · exact (one_lt_div h0).1 ((Real.log_pos_iff q.le).1 (by rw [h]; exact c))
  · have l := (ln_ocena 0 : (0.0099501 : ℝ) ≤ Real.log (1.01) ∧ Real.log (1.01) ≤ 0.0099506)
    exact (div_lt_iff₀ h0).1 ((Real.log_lt_log_iff q (by norm_num)).1 (by linarith [l.1]))

example := devet_barov 1.8e-5 300 1 (Real.exp (1.8e-5 * 9e5 / (R0 * 300))) (by norm_num) (by norm_num) (by norm_num) one_pos (Real.exp_pos _) (by rw [div_one, Real.log_exp])

/-! ## Primer 1 in 2 -/

/-- Primer 1: tlak v avtoklavu 203,8 kPa (na 0,05), zaokroženo 204 kPa, nadtlak 203,8 − 101,3 = 102,5 kPa (na 0,05),
približno 1 bar (na 0,03); od 205 kPa iz tabel se razlikuje za največ 1,3.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#avtoklav
besedilo: »$p_2 = 101{,}3 \cdot e^{0{,}699} = 203{,}8\,\mathrm{kPa}$, nadtlak je $203{,}8 - 101{,}3 = 102{,}5\,\mathrm{kPa}$.« -/
theorem avtoklav (p : ℝ) (h0 : 0 < p) (h : CC 40700 373.15 101.3 394.15 p) :
    |(1 / 373.15 - 1 / 394.15 : ℝ) - 1.428e-4| ≤ 5e-8 ∧ |Real.log (p / 101.3) - 0.699| ≤ 0.0005 ∧ |p - 203.8| ≤ 0.05 ∧ |p - 204| ≤ 0.5 ∧
    (203.8 - 101.3 : ℝ) = 102.5 ∧ |p - 101.3 - 102.5| ≤ 0.05 ∧ |(p - 101.3) / 100 - 1| ≤ 0.03 ∧ |p - 205| ≤ 1.3 := by
  have e := iz_cc (by norm_num) h0 h rfl
  have x := abs_le.1 (okoli (exp_ocena (0.6988509) (0.6990995) (ha := (ln_ocena (a := 0.6987305) (b := 0.6988509) 1).2) (hb := (ln_ocena (a := 0.6990995) (b := 0.6992297) 1).1)) :
      |Real.exp (-(40700 / 8.314) * (1 / 394.15 - 1 / 373.15)) - 2.0117| ≤ 0.0003)
  rw [CC, R0] at h
  refine ⟨by rw [abs_le]; constructor <;> norm_num, by rw [h, abs_le]; constructor <;> norm_num, ?_, ?_, by norm_num, ?_, ?_, ?_⟩ <;>
    rw [e, abs_le] <;> constructor <;> linarith [x.1, x.2]

example := avtoklav _ (mul_pos (Real.exp_pos _) (by norm_num)) (cc_prica _ _ _ _ (by norm_num))

/-- Primer 2: vrelišče etanola pri 10,0 kPa je 299 K (na 0,5), to je 26 °C, pod 40 °C.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#etanol
besedilo: »$T_2 = 299\,\mathrm{K}$, to je $26\,^\circ\mathrm{C}$.« -/
theorem etanol (T : ℝ) (h : CC 38600 351.45 101.3 T 10.0) :
    |Real.log (10.0 / 101.3) - -2.316| ≤ 0.0005 ∧ |(8.314 / 38600 * 2.316 : ℝ) - 4.988e-4| ≤ 5e-8 ∧ (2.8454 + 0.4988 : ℝ) = 3.3442 ∧
    |1 / T - 3.3442e-3| ≤ 2e-7 ∧ |T - 299| ≤ 0.5 ∧ |T - 273.15 - 26| ≤ 0.5 ∧ T < K 40 := by
  have l := (ln_ocena (-4) : (-2.3155016 : ℝ) ≤ Real.log (10.0 / 101.3) ∧ Real.log (10.0 / 101.3) ≤ -2.3155011)
  have e := cc_obrat (by norm_num) h
  rw [R0] at e
  have b : 3.34408e-3 ≤ 1 / T ∧ 1 / T ≤ 3.34409e-3 := by rw [e]; constructor <;> linarith [l.1, l.2]
  have t : |1 / (1 / T) - 299.035| ≤ 0.01 := okoli_obrat (by norm_num) (by norm_num) ⟨le_trans (by norm_num) b.1, b.2.trans (by norm_num)⟩
  rw [one_div_one_div, abs_le] at t
  refine ⟨?_, by rw [abs_le]; constructor <;> norm_num, by norm_num, ?_, ?_, ?_, by rw [K]; linarith [t.2]⟩ <;> rw [abs_le] <;> constructor <;>
    linarith [l.1, l.2, b.1, b.2, t.1, t.2]

example := etanol _ (cc_prica_t _ _ _ _ (by norm_num))

/-! ## Primer 3 -/

/-- Primer 3: trojna točka: enaka tlaka natanko pri T = 880/1,27 = 692,9 K (na 0,05), to je 419,8 °C.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#cink-trojna
besedilo: »Dobimo $T_3 = 880/1{,}27 = 692{,}9\,\mathrm{K}$ ($419{,}8\,^\circ\mathrm{C}$)« -/
theorem cink_trojna : (∀ T : ℝ, T ≠ 0 → (24.86 - 15120 / T = 23.59 - 14240 / T ↔ T = 880 / 1.27)) ∧
    |(880 / 1.27 : ℝ) - 692.9| ≤ 0.05 ∧ |(880 / 1.27 - 273.15 : ℝ) - 419.8| ≤ 0.05 := by
  refine ⟨fun T hT => ?_, by rw [abs_le]; constructor <;> norm_num, by rw [abs_le]; constructor <;> norm_num⟩
  rw [eq_div_iff (by norm_num)]
  constructor <;> intro h
  · field_simp at h; linarith
  · field_simp; linarith

example := cink_trojna.1 1 one_ne_zero

/-- Primer 3: ln p₃ = 3,039 in p₃ = 21 Pa (na 0,5); vrednost iz obeh enačb je ista.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#cink-tlak
besedilo: »$$\ln p_3 = 24{,}86 - \frac{15\,120}{692{,}9} = 3{,}039$$« -/
theorem cink_tlak (p : ℝ) (h0 : 0 < p) (h : Real.log p = 24.86 - 15120 / (880 / 1.27)) :
    Real.log p = 23.59 - 14240 / (880 / 1.27) ∧ |(24.86 - 15120 / 692.9 : ℝ) - 3.039| ≤ 0.0005 ∧ |Real.log p - 3.039| ≤ 0.0005 ∧
    |p - 21| ≤ 0.5 := by
  refine ⟨by rw [h]; norm_num, by rw [abs_le]; constructor <;> norm_num, by rw [h, abs_le]; constructor <;> norm_num, ?_⟩
  rw [iz_ln h0 h]
  exact (okoli (exp_ocena (3.0380909) (3.0400910) (ha := (ln_ocena (a := 3.0204238) (b := 3.0380909) 4).2) (hb := (ln_ocena (a := 3.0400910) (b := 3.0680540) 4).1)) :
      |Real.exp (24.86 - 15120 / (880 / 1.27)) - 21| ≤ 0.5)

example := cink_tlak _ (Real.exp_pos _) (Real.log_exp _)

/-- Primer 3: ln p = a − b/T zadošča Clausius-Clapeyronovi enačbi natanko pri ΔH = b R; za obe enačbi.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#cink-entalpiji
besedilo: »$$\Delta_\mathrm{sub}H = 15\,120 \cdot 8{,}314 = 125\,708\,\mathrm{J/mol}$$« -/
theorem cink_entalpiji : (∀ a b H T₁ T₂ p₁ p₂ : ℝ, 0 < p₁ → 0 < p₂ → 1 / T₂ - 1 / T₁ ≠ 0 → Real.log p₁ = a - b / T₁ →
      Real.log p₂ = a - b / T₂ → (CC H T₁ p₁ T₂ p₂ ↔ H = b * R0)) ∧
    |15120 * R0 - 125708| ≤ 0.5 ∧ |15120 * R0 / 1000 - 125.7| ≤ 0.05 ∧ |14240 * R0 - 118391| ≤ 0.5 ∧ |14240 * R0 / 1000 - 118.4| ≤ 0.05 := by
  refine ⟨fun a b H T₁ T₂ p₁ p₂ h₁ h₂ hT e₁ e₂ => ?_, ?_, ?_, ?_, ?_⟩
  · have r : R0 ≠ 0 := by norm_num [R0]
    rw [CC, Real.log_div h₂.ne' h₁.ne', e₁, e₂, show a - b / T₂ - (a - b / T₁) = -b * (1 / T₂ - 1 / T₁) by ring, mul_left_inj' hT, neg_inj,
      eq_div_iff r, eq_comm]
  all_goals rw [abs_le]; constructor <;> norm_num [R0]

example := cink_entalpiji.1 0 0 0 1 2 1 1 one_pos one_pos (by norm_num) (by simp) (by simp)

/-- Primer 3: talilna entalpija 7,3 kJ/mol in talilna entropija 10,6 J/(mol K) (na 0,05).
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#cink-taljenje
besedilo: »$$\Delta_\mathrm{fus}S = \frac{7316}{692{,}9} = 10{,}6\,\mathrm{J\,mol^{-1}\,K^{-1}}$$« -/
theorem cink_taljenje : (125.7 - 118.4 : ℝ) = 7.3 ∧ |15120 * R0 - 14240 * R0 - 7316| ≤ 0.5 ∧ |(7316 / 692.9 : ℝ) - 10.6| ≤ 0.05 ∧
    |(15120 * R0 - 14240 * R0) / (880 / 1.27) - 10.6| ≤ 0.05 := by
  refine ⟨by norm_num, ?_, ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num [R0]

/-- Primer 3: normalno vrelišče 1180 K (na 0,5), to je 907 °C.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#cink-vrelisce
besedilo: »$$T = \frac{14\,240}{23{,}59 - 11{,}526} = 1180\,\mathrm{K}$$« -/
theorem cink_vrelisce (T : ℝ) (hT : 0 < T) (h : Real.log 101300 = 23.59 - 14240 / T) :
    |Real.log 101300 - 11.526| ≤ 0.0005 ∧ T = 14240 / (23.59 - Real.log 101300) ∧ |T - 1180| ≤ 0.5 ∧ |T - 273.15 - 907| ≤ 0.5 := by
  have l := (ln_ocena 16 : (11.5258414 : ℝ) ≤ Real.log (101300) ∧ Real.log (101300) ≤ 11.5258419)
  have p : 0 < 23.59 - Real.log 101300 := by linarith [l.2]
  have e : T = 14240 / (23.59 - Real.log 101300) := by
    rw [eq_div_iff p.ne', h]; field_simp; ring
  have b : 1180.35 ≤ T ∧ T ≤ 1180.36 := by
    rw [e]; constructor
    · rw [le_div_iff₀ p]; linarith [l.1]
    · rw [div_le_iff₀ p]; linarith [l.2]
  refine ⟨?_, e, ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> linarith [l.1, l.2, b.1, b.2]

example := cink_vrelisce (14240 / (23.59 - Real.log 101300)) (div_pos (by norm_num) (by linarith [(ln_ocena 16 : (11.5258414 : ℝ) ≤ Real.log (101300) ∧ Real.log (101300) ≤ 11.5258419).2]))
  (by rw [div_div_cancel₀ (by norm_num)]; ring)

/-- Primer 3: pri 400 °C (pod trojno točko) je parni tlak trdnega cinka 11 Pa (na 0,5), več od 1 Pa v peči, zato sublimira.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#cink-pec
besedilo: »$\ln p = 24{,}86 - 22{,}46 = 2{,}40$ in $p = 11\,\mathrm{Pa}$. Tlak v peči je manjši, zato je stabilna para.« -/
theorem cink_pec (p : ℝ) (h0 : 0 < p) (h : Real.log p = 24.86 - 15120 / K 400) :
    K 400 = 673.15 ∧ K 400 < 880 / 1.27 ∧ |(15120 / 673.15 : ℝ) - 22.46| ≤ 0.005 ∧ (24.86 - 22.46 : ℝ) = 2.40 ∧ |p - 11| ≤ 0.5 ∧ 1 < p := by
  have k : K 400 = 673.15 := by norm_num [K]
  rw [k] at h
  have b : |p - 11| ≤ 0.5 := by
    rw [iz_ln h0 h]
    exact (okoli (exp_ocena (2.3974386) (2.3994387) (ha := (ln_ocena (a := 2.3513742) (b := 2.3974386) 3).2) (hb := (ln_ocena (a := 2.3994387) (b := 2.4423481) 3).1)) :
      |Real.exp (24.86 - 15120 / 673.15) - 11| ≤ 0.5)
  exact ⟨k, by rw [k]; norm_num, by rw [abs_le]; constructor <;> norm_num, by norm_num, b, by linarith [(abs_le.1 b).1]⟩

example := cink_pec _ (Real.exp_pos _) (Real.log_exp _)

/-- Primer 3: parni tlak trdnega cinka preseže 1 Pa natanko nad 15 120/24,86 = 608,2 K (na 0,05), kar je pod trojno točko.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#cink-pred-taljenjem
besedilo: »V peči cink sublimira, še preden se stali.« -/
theorem cink_pred_taljenjem : (∀ T p : ℝ, 0 < T → 0 < p → Real.log p = 24.86 - 15120 / T → (1 < p ↔ 15120 / 24.86 < T)) ∧
    |(15120 / 24.86 : ℝ) - 608.2| ≤ 0.05 ∧ (15120 / 24.86 : ℝ) < 880 / 1.27 := by
  refine ⟨fun T p hT hp h => ?_, by rw [abs_le]; constructor <;> norm_num, by norm_num⟩
  rw [← Real.log_pos_iff hp.le, h, sub_pos, div_lt_iff₀ hT, div_lt_iff₀ (by norm_num), mul_comm]

example := cink_pred_taljenjem.1 1 _ one_pos (Real.exp_pos _) (Real.log_exp _)

/-! ## Primer 4 -/

/-- Primer 4: parni tlak ledu pri −40 °C je 12,9 Pa (na 0,05).
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#liofilizacija
besedilo: »$p_2 = 611{,}7 \cdot e^{-3{,}861} = 12{,}9\,\mathrm{Pa}$.« -/
theorem liofilizacija (p : ℝ) (h0 : 0 < p) (h : CC 51100 273.16 611.7 233.15 p) :
    |(1 / 233.15 - 1 / 273.16 : ℝ) - 6.282e-4| ≤ 5e-8 ∧ |51100 / R0 - 6146| ≤ 0.5 ∧ |Real.log (p / 611.7) - -3.861| ≤ 0.0005 ∧
    |p - 12.9| ≤ 0.05 := by
  have e := iz_cc (by norm_num) h0 h rfl
  have x := abs_le.1 (okoli (exp_ocena (-3.8617610) (-3.8608103) (ha := (ln_ocena (a := -3.8622820) (b := -3.8617610) (-6)).2) (hb := (ln_ocena (a := -3.8608103) (b := -3.8603787) (-6)).1)) :
      |Real.exp (-(51100 / 8.314) * (1 / 233.15 - 1 / 273.16)) - 0.02104| ≤ 0.00002)
  rw [CC, R0] at h
  refine ⟨by rw [abs_le]; constructor <;> norm_num, by rw [abs_le]; constructor <;> norm_num [R0],
    by rw [h, abs_le]; constructor <;> norm_num, ?_⟩
  rw [e, abs_le]; constructor <;> linarith [x.1, x.2]

example := liofilizacija _ (mul_pos (Real.exp_pos _) (by norm_num)) (cc_prica _ _ _ _ (by norm_num))

/-- Isti podatki dajo pri −20 °C parni tlak ledu 0,1 kPa (na 0,005): tam led pri 0,1 kPa sublimira.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#tretji-poskus
besedilo: »Pri $0{,}1\,\mathrm{kPa}$ se to zgodi pri $-20\,^\circ\mathrm{C}$, kot v tretjem poskusu.« -/
theorem tretji_poskus (p : ℝ) (h0 : 0 < p) (h : CC 51100 273.16 0.6117 253.15 p) : |p - 0.1| ≤ 0.005 := by
  have e := iz_cc (by norm_num) h0 h rfl
  have x := abs_le.1 (okoli (exp_ocena (-1.7790853) (-1.7779010) (ha := (ln_ocena (a := -1.7796343) (b := -1.7790853) (-3)).2) (hb := (ln_ocena (a := -1.7779010) (b := -1.7772640) (-3)).1)) :
      |Real.exp (-(51100 / 8.314) * (1 / 253.15 - 1 / 273.16)) - 0.1689| ≤ 0.0002)
  rw [e, abs_le]; constructor <;> linarith [x.1, x.2]

example := tretji_poskus _ (mul_pos (Real.exp_pos _) (by norm_num)) (cc_prica _ _ _ _ (by norm_num))

/-! ## Za izpit, naloga 1 -/

/-- Naloga 1 (a): izparilna entalpija acetona 3,15 · 10⁴ J/mol (na 50).
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#aceton-entalpija
besedilo: »$$\Delta_\mathrm{vap}H = \frac{8{,}314 \cdot 0{,}8262}{2{,}179 \cdot 10^{-4}} = 3{,}15 \cdot 10^{4}\,\mathrm{J/mol}$$« -/
theorem aceton_entalpija (H : ℝ) (h : CC H 293.15 24.6 313.15 56.2) :
    |(1 / 293.15 - 1 / 313.15 : ℝ) - 2.179e-4| ≤ 5e-8 ∧ |Real.log (56.2 / 24.6) - 0.8262| ≤ 0.00005 ∧
    H = 8.314 * Real.log (56.2 / 24.6) / (1 / 293.15 - 1 / 313.15) ∧ |H - 3.15e4| ≤ 50 := by
  have l := (ln_ocena 1 : (0.8261701 : ℝ) ≤ Real.log (56.2 / 24.6) ∧ Real.log (56.2 / 24.6) ≤ 0.8261706)
  rw [CC, R0] at h
  have e : H = Real.log (56.2 / 24.6) * (8.314 * 293.15 * 313.15 / 20) := by rw [h]; ring
  refine ⟨by rw [abs_le]; constructor <;> norm_num, by rw [abs_le]; constructor <;> linarith [l.1, l.2], by rw [h]; ring, ?_⟩
  rw [e, abs_le]; constructor <;> linarith [l.1, l.2]

example := aceton_entalpija (Real.log (56.2 / 24.6) * (8.314 * 293.15 * 313.15 / 20)) (by rw [CC, R0]; ring)

/-- Naloga 1 (a): normalno vrelišče acetona 329 K (na 0,5), to je 56 °C (z zaokroženo entalpijo 31 500 J/mol).
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#aceton-vrelisce
besedilo: »$$\frac{1}{T} = \frac{1}{293{,}15} - \frac{8{,}314}{31\,500}\ln\frac{101{,}3}{24{,}6} = 3{,}038 \cdot 10^{-3}\,\mathrm{K^{-1}}$$« -/
theorem aceton_vrelisce (T : ℝ) (h : CC 31500 293.15 24.6 T 101.3) :
    1 / T = 1 / 293.15 - 8.314 / 31500 * Real.log (101.3 / 24.6) ∧ |1 / T - 3.038e-3| ≤ 5e-7 ∧ |T - 329| ≤ 0.5 ∧ |T - 273.15 - 56| ≤ 0.5 := by
  have l := (ln_ocena 2 : (1.4153397 : ℝ) ≤ Real.log (101.3 / 24.6) ∧ Real.log (101.3 / 24.6) ≤ 1.4153402)
  have e := cc_obrat (by norm_num) h
  rw [R0] at e
  have b : 3.03766e-3 ≤ 1 / T ∧ 1 / T ≤ 3.03767e-3 := by rw [e]; constructor <;> linarith [l.1, l.2]
  have t : |1 / (1 / T) - 329.2| ≤ 0.01 := okoli_obrat (by norm_num) (by norm_num) ⟨le_trans (by norm_num) b.1, b.2.trans (by norm_num)⟩
  rw [one_div_one_div, abs_le] at t
  refine ⟨e, ?_, ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> linarith [b.1, b.2, t.1, t.2]

example := aceton_vrelisce _ (cc_prica_t _ _ _ _ (by norm_num))

/-- Naloga 1 (b): parni tlak pri −20 °C je 3,19 kPa (na 0,005).
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#aceton-hladilnik
besedilo: »Zato je $\ln(p/24{,}6) = -2{,}042$ in $p = 3{,}19\,\mathrm{kPa}$.« -/
theorem aceton_hladilnik (p : ℝ) (h0 : 0 < p) (h : CC 31500 293.15 24.6 253.15 p) :
    |(1 / 253.15 - 1 / 293.15 : ℝ) - 5.390e-4| ≤ 5e-8 ∧ |Real.log (p / 24.6) - -2.042| ≤ 0.0005 ∧ |p - 3.19| ≤ 0.005 := by
  have e := iz_cc (by norm_num) h0 h rfl
  have x := abs_le.1 (okoli (exp_ocena (-2.0423525) (-2.0419671) (ha := (ln_ocena (a := -2.0425322) (b := -2.0423525) (-3)).2) (hb := (ln_ocena (a := -2.0419671) (b := -2.0417594) (-3)).1)) :
      |Real.exp (-(31500 / 8.314) * (1 / 253.15 - 1 / 293.15)) - 0.12975| ≤ 0.00005)
  rw [CC, R0] at h
  refine ⟨by rw [abs_le]; constructor <;> norm_num, by rw [h, abs_le]; constructor <;> norm_num, ?_⟩
  rw [e, abs_le]; constructor <;> linarith [x.1, x.2]

example := aceton_hladilnik _ (mul_pos (Real.exp_pos _) (by norm_num)) (cc_prica _ _ _ _ (by norm_num))

/-- Naloga 1 (b): razmerje množin je razmerje parcialnih tlakov (plinska enačba v istem V in T, Daltonov zakon), zato n = N p/(P − p).
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#mnozine-iz-tlakov
besedilo: »Razmerje množin je enako razmerju parcialnih tlakov.« -/
theorem mnozine (P p pN n N V R T : ℝ) (hV : 0 < V) (hN : 0 < N) (hR : 0 < R) (hT : 0 < T) (h₁ : p * V = n * R * T) (h₂ : pN * V = N * R * T)
    (hD : P = p + pN) : n / N = p / pN ∧ n = N * (p / (P - p)) := by
  have c : 0 < R * T := mul_pos hR hT
  have q : 0 < pN := by
    have : 0 < pN * V := by rw [h₂]; positivity
    exact pos_of_mul_pos_left this hV.le
  have e : n / N = p / pN := by
    rw [div_eq_div_iff hN.ne' q.ne']
    refine mul_right_cancel₀ (mul_pos c hV).ne' ?_
    calc n * pN * (R * T * V) = (n * R * T) * (pN * V) := by ring
      _ = (p * V) * (N * R * T) := by rw [h₁, h₂]
      _ = p * N * (R * T * V) := by ring
  refine ⟨e, ?_⟩
  rw [show P - p = pN by linarith, ← e, mul_div_cancel₀ _ hN.ne']

example := mnozine 2 1 1 1 1 1 1 1 one_pos one_pos one_pos one_pos (by norm_num) (by norm_num) (by norm_num)

/-- Naloga 1 (b): 321 mol vstopi, 32,5 mol izstopi, 288 mol se utekočini, delež 0,90.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#aceton-delez
besedilo: »Utekočini se $288\,\mathrm{mol}$, to je $288/321 = 0{,}90$.« -/
theorem aceton_delez : |(1000 * (24.6 / (101.3 - 24.6)) : ℝ) - 321| ≤ 0.5 ∧ |(1000 * (3.19 / (101.3 - 3.19)) : ℝ) - 32.5| ≤ 0.05 ∧
    |(1000 * (24.6 / (101.3 - 24.6)) - 1000 * (3.19 / (101.3 - 3.19)) : ℝ) - 288| ≤ 0.5 ∧ |(288 / 321 : ℝ) - 0.90| ≤ 0.005 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num

/-- Naloga 1 (c): 16,7 kg na uro (na 0,05) in −9,1 · 10³ kJ (na 50), torej 9,1 MJ odvedene toplote.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#aceton-masa
besedilo: »Masa je $288 \cdot 0{,}058\,08 = 16{,}7\,\mathrm{kg}$. Toplota, ki jo sistem prejme, je $-288 \cdot 31{,}5 = -9{,}1 \cdot 10^{3}\,\mathrm{kJ}$.« -/
theorem aceton_masa : |(288 * 0.05808 : ℝ) - 16.7| ≤ 0.05 ∧ |(-288 * 31.5 : ℝ) - -9.1e3| ≤ 50 := by
  constructor <;> rw [abs_le] <;> constructor <;> norm_num

/-! ## Drugače: Korak za korakom s številkami -/

/-- Gorska ambulanta: pri 72 kPa voda vre pri 363,7 K oziroma 90,5 °C (na 0,05), med 80 in 100 °C.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#ambulanta
besedilo: »$T = 363{,}7\,\mathrm{K}$, kar je $90{,}5\,^\circ\mathrm{C}$.« -/
theorem ambulanta (T : ℝ) (h : CC 40700 373.15 101.3 T 72) :
    |Real.log (101.3 / 72) - 0.341| ≤ 0.0005 ∧ |(8.314 / 40700 * 0.341 : ℝ) - 6.97e-5| ≤ 5e-8 ∧ (2.6799 + 0.0697 : ℝ) = 2.7496 ∧
    |1 / T - 2.7496e-3| ≤ 5e-8 ∧ |T - 363.7| ≤ 0.05 ∧ |T - 273.15 - 90.5| ≤ 0.05 ∧ K 80 < T ∧ T < K 100 := by
  have l := (ln_ocena 0 : (0.3414200 : ℝ) ≤ Real.log (101.3 / 72) ∧ Real.log (101.3 / 72) ≤ 0.3414205)
  have e := cc_obrat (by norm_num) h
  rw [R0, ← inv_div (101.3 : ℝ) 72, Real.log_inv] at e
  have b : 2.74963e-3 ≤ 1 / T ∧ 1 / T ≤ 2.749632e-3 := by rw [e]; constructor <;> linarith [l.1, l.2]
  have t : |1 / (1 / T) - 363.685| ≤ 0.001 := okoli_obrat (by norm_num) (by norm_num) ⟨le_trans (by norm_num) b.1, b.2.trans (by norm_num)⟩
  rw [one_div_one_div, abs_le] at t
  refine ⟨?_, by rw [abs_le]; constructor <;> norm_num, by norm_num, ?_, ?_, ?_, by rw [K]; linarith [t.1], by rw [K]; linarith [t.2]⟩ <;>
    rw [abs_le] <;> constructor <;> linarith [l.1, l.2, b.1, b.2, t.1, t.2]

example := ambulanta _ (cc_prica_t _ _ _ _ (by norm_num))

/-! ## Preveri se -/

/-- Kviz: inkubator, 6,29 kPa (na 0,005).
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#kviz-inkubator
besedilo: »zato $p = 2{,}34 \cdot 2{,}69 = 6{,}29\,\mathrm{kPa}$.« -/
theorem kviz_inkubator (p : ℝ) (h0 : 0 < p) (h : CC 44000 293.15 2.34 310.15 p) :
    |Real.log (p / 2.34) - 0.990| ≤ 0.0005 ∧ |(2.34 * 2.69 : ℝ) - 6.29| ≤ 0.005 ∧ |p - 6.29| ≤ 0.005 := by
  have e := iz_cc (by norm_num) h0 h rfl
  have x := abs_le.1 (okoli (exp_ocena (0.9895180) (0.9895553) (ha := (ln_ocena (a := 0.9895030) (b := 0.9895180) 1).2) (hb := (ln_ocena (a := 0.9895553) (b := 0.9895794) 1).1)) :
      |Real.exp (-(44000 / 8.314) * (1 / 310.15 - 1 / 293.15)) - 2.69| ≤ 0.0001)
  rw [CC, R0] at h
  refine ⟨by rw [h, abs_le]; constructor <;> norm_num, by rw [abs_le]; constructor <;> norm_num, ?_⟩
  rw [e, abs_le]; constructor <;> linarith [x.1, x.2]

example := kviz_inkubator _ (mul_pos (Real.exp_pos _) (by norm_num)) (cc_prica _ _ _ _ (by norm_num))

/-- Kviz: inkubator, napačni odgovori: obrnjen predznak 0,87, premo sorazmerje v °C 4,33, kilojouli v eksponentu 2,34 (na 0,005).
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#kviz-inkubator-napake
besedilo: »Entalpijo si vstavil v kilojoulih, zato je eksponent skoraj nič.« -/
theorem kviz_inkubator_napake : |2.34 * Real.exp (-(44000 / 8.314 * (1 / 293.15 - 1 / 310.15))) - 0.87| ≤ 0.005 ∧
    |(2.34 * (37 / 20) : ℝ) - 4.33| ≤ 0.005 ∧ |2.34 * Real.exp (44 / 8.314 * (1 / 293.15 - 1 / 310.15)) - 2.34| ≤ 0.005 := by
  have x := abs_le.1 (okoli (exp_ocena (-0.9905322) (-0.9885321) (ha := (ln_ocena (a := -0.9923632) (b := -0.9905322) (-2)).2) (hb := (ln_ocena (a := -0.9885321) (b := -0.9869804) (-2)).1)) :
      |Real.exp (-(44000 / 8.314 * (1 / 293.15 - 1 / 310.15))) - 0.3717| ≤ 0.001)
  have y := abs_le.1 (okoli (exp_ocena (0.0005018) (0.0014969) (ha := (ln_ocena (a := 0.0004988) (b := 0.0005018) (0)).2) (hb := (ln_ocena (a := 0.0014969) (b := 0.0014999) (0)).1)) :
      |Real.exp (44 / 8.314 * (1 / 293.15 - 1 / 310.15)) - 1.001| ≤ 0.0005)
  refine ⟨?_, ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> linarith [x.1, x.2, y.1, y.2]

/-- Kviz: etanol pri 25 °C ima parni tlak 9,5 kPa (na 0,05), manj od normalnega tlaka.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#kviz-etanol
besedilo: »Pravilno je $\ln(p_2/p_1) = -2{,}36$ in $p_2 = 9{,}5\,\mathrm{kPa}$.« -/
theorem kviz_etanol (p : ℝ) (h0 : 0 < p) (h : CC 38600 351.45 101.3 298.15 p) :
    |Real.log (p / 101.3) - -2.36| ≤ 0.005 ∧ |p - 9.5| ≤ 0.05 ∧ p < 101.3 := by
  have e := iz_cc (by norm_num) h0 h rfl
  have x := abs_le.1 (okoli (exp_ocena (-2.3616115) (-2.3615902) (ha := (ln_ocena (a := -2.3616251) (b := -2.3616115) (-4)).2) (hb := (ln_ocena (a := -2.3615902) (b := -2.3615806) (-4)).1)) :
      |Real.exp (-(38600 / 8.314) * (1 / 298.15 - 1 / 351.45)) - 0.094269| ≤ 0.000002)
  rw [CC, R0] at h
  refine ⟨by rw [h, abs_le]; constructor <;> norm_num, ?_, by rw [e]; linarith [x.2]⟩
  rw [e, abs_le]; constructor <;> linarith [x.1, x.2]

example := kviz_etanol _ (mul_pos (Real.exp_pos _) (by norm_num)) (cc_prica _ _ _ _ (by norm_num))

/-- Kviz: etanol, račun študentke brez minusa: eksponent 2,36 in tlak 1,07 · 10³ kPa (na 5), nad normalnim tlakom; pravilno je parni tlak
pod vreliščem (T < T₁) vedno manjši od tlaka pri vrelišču.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#kviz-etanol-napaka
besedilo: »pod vreliščem parni tlak ne more preseči normalnega tlaka.« -/
theorem kviz_etanol_napaka : |(38600 / 8.314 * (1 / 298.15 - 1 / 351.45) : ℝ) - 2.36| ≤ 0.005 ∧
    |101.3 * Real.exp (38600 / 8.314 * (1 / 298.15 - 1 / 351.45)) - 1.07e3| ≤ 5 ∧
    ∀ H T₁ p₁ T p : ℝ, 0 < H → 0 < T → T < T₁ → 0 < p₁ → 0 < p → CC H T₁ p₁ T p → p < p₁ := by
  have x := abs_le.1 (okoli (exp_ocena (2.3615161) (2.3617007) (ha := (ln_ocena (a := 2.3615131) (b := 2.3615161) (3)).2) (hb := (ln_ocena (a := 2.3617007) (b := 2.3617037) (3)).1)) :
      |Real.exp (38600 / 8.314 * (1 / 298.15 - 1 / 351.45)) - 10.608| ≤ 0.001)
  refine ⟨by rw [abs_le]; constructor <;> norm_num, by rw [abs_le]; constructor <;> linarith [x.1, x.2], fun H T₁ p₁ T p hH hT h a₁ a h' => ?_⟩
  refine preizkus H T p T₁ p₁ hH hT h a a₁ ?_
  rw [CC] at h' ⊢
  rw [← inv_div p p₁, Real.log_inv, h']; ring

example := kviz_etanol_napaka.2.2 1 2 1 1 _ one_pos one_pos (by norm_num) one_pos (mul_pos (Real.exp_pos _) one_pos) (cc_prica 1 2 1 1 one_pos)

/-- Kviz: led doseže parni tlak p < 0,6117 kPa pod trojno temperaturo, zato pri takem tlaku sublimira, še preden bi se stalil; 1 kPa bi
dosegel šele nad njo. Da pod trojnim tlakom tekočina ni nikjer najstabilnejša, dokaže `pod_trojno`.
trditev: UNI-ULFKKT-FIZKEM/fazna-ravnotezja#kviz-antibiotik
besedilo: »Pod tem tlakom tekočega območja ni, zato led pri segrevanju preide neposredno v paro« -/
theorem kviz_antibiotik (T p : ℝ) (hT : 0 < T) (h0 : 0 < p) (h : CC 51100 273.16 0.6117 T p) : (p < 0.6117 → T < 273.16) ∧ (p = 1 → 273.16 < T) := by
  have m := fun hs : (273.16 : ℝ) < T => preizkus 51100 273.16 0.6117 T p (by norm_num) (by norm_num) hs (by norm_num) h0 h
  have e : T = 273.16 → p = 0.6117 := by
    intro ht
    rw [CC, ht, sub_self, mul_zero] at h
    have := iz_ln (div_pos h0 (by norm_num)) h
    rw [Real.exp_zero, div_eq_one_iff_eq (by norm_num)] at this
    exact this
  have o := cc_obrat (by norm_num) h
  constructor
  · intro hp
    rcases lt_trichotomy T 273.16 with c | c | c
    · exact c
    · linarith [e c]
    · linarith [m c]
  · intro hp
    rw [hp] at o
    have l : 0 < R0 / 51100 * Real.log (1 / 0.6117) := mul_pos (by norm_num [R0]) (Real.log_pos (by norm_num))
    exact (one_div_lt_one_div hT (by norm_num)).1 (by linarith)

example := (kviz_antibiotik 253.15 _ (by norm_num) (mul_pos (Real.exp_pos _) (by norm_num)) (cc_prica _ _ _ _ (by norm_num))).1 (by
  have x := (abs_le.1 (tretji_poskus _ (mul_pos (Real.exp_pos _) (by norm_num)) (cc_prica _ _ _ _ (by norm_num)))).2
  linarith)
example := (kviz_antibiotik (1 / (1 / 273.16 - R0 / 51100 * Real.log (1 / 0.6117))) 1 (by
  have := Real.log_le_sub_one_of_pos (by norm_num : (0 : ℝ) < 1 / 0.6117)
  rw [one_div_pos, R0]; norm_num at this ⊢; linarith) one_pos (cc_prica_t _ _ _ _ (by norm_num))).2 rfl

end Evklid.Lekcije.UNI_ULFKKT_FIZKEM.FaznaRavnotezja
