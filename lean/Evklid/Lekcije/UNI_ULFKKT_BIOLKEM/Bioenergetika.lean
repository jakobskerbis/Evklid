/-
vir: content/lessons/UNI-ULFKKT-BIOLKEM/bioenergetika.md
sha256: 01af5756539c9b3ff0f8af55eddfaf6a1b5b03af625b58d52325adbcb4ad6c8c
Model: energije so v kJ/mol, koncentracije v mol/L (oziroma v zapisani enoti), potenciali v V, F = 96,485 kJ/(mol V). `dG g RT Q` je ΔG°′ + RT ln Q, `Kr g RT` je e^(−ΔG°′/(RT)). Kemijski potencial topljenca je μ = μ°′ + RT ln c (predpostavka idealne
raztopine), voda in H⁺ sta v μ°′; ΔG reakcije je vsota ν μ, zato so enačba za ΔG, zveza s K′ in seštevanje izpeljani. Reakcije so vektorji stehiometričnih koeficientov. Predpostavke so še ΔG = −zFE za polreakcijo in zakon o vplivu koncentracij pri tokovih J₊, J₋.
Vrednosti ΔG°′, E°′, koncentracij in RT = 2,478 oziroma 2,577 so podatki lekcije. »≈« in zaokroženi »=« so meje na zapisana mesta, tudi za račune z zaokroženimi vmesnimi vrednostmi.
Ni v Leanu: definicije Gibbsove energije, standardnih pogojev in E°′, da je −ΔG največje koristno delo, zgradba ATP in razlogi za hidrolizo, lestvica fosfatov in graf, kdaj sta reakciji sklopljeni, poskusi z NADH, vloge NAD in NADP,
uporaba v stroki, vpliv magnezija, plasti v blatu, čistilna naprava, vprašanja in besedila nalog.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option exponentiation.threshold 4000

namespace Evklid.Lekcije.UNI_ULFKKT_BIOLKEM.Bioenergetika

open Real Set Filter Topology

/-! ## Orodje -/

/-- Sprememba Gibbsove proste energije pri razmerju Q. -/
noncomputable def dG (g RT Q : ℝ) : ℝ := g + RT * log Q
/-- Ravnotežna konstanta iz standardne vrednosti. -/
noncomputable def Kr (g RT : ℝ) : ℝ := exp (-g / RT)
/-- Faradayeva konstanta v kJ/(mol V). -/
noncomputable def Fa : ℝ := 96.485
/-- Potencial para po Nernstovi enačbi (izpeljana v `nernst`), razmerje oks/red je x. -/
noncomputable def Er (E0 RT z x : ℝ) : ℝ := E0 + RT / (z * Fa) * log x

/-- pomozno -/
theorem ln_med {x : ℝ} (a : ℤ) (q : ℕ) (hq : 0 < q) (hx : 0 < x) : ((10 : ℝ) ^ a < x ^ q → (a : ℝ) / q * log 10 < log x) ∧ (x ^ q < (10 : ℝ) ^ a → log x < (a : ℝ) / q * log 10) := by
  have q0 : (0 : ℝ) < q := by exact_mod_cast hq
  constructor <;> intro h
  · have := Real.log_lt_log (by positivity) h
    rw [Real.log_zpow, Real.log_pow] at this
    rw [div_mul_eq_mul_div, div_lt_iff₀ q0]; linarith
  · have := Real.log_lt_log (by positivity) h
    rw [Real.log_zpow, Real.log_pow] at this
    rw [div_mul_eq_mul_div, lt_div_iff₀ q0]; linarith
/-- pomozno -/
theorem ln10 : 2.3025838 < log 10 ∧ log 10 < 2.3025855 := by
  have a := Real.log_two_gt_d9
  have b := Real.log_two_lt_d9
  have h1 : (2621 : ℕ) * log 2 < (789 : ℕ) * log 10 := by rw [← Real.log_pow, ← Real.log_pow]; exact Real.log_lt_log (by norm_num) (by norm_num)
  have h2 : (643 : ℕ) * log 10 < (2136 : ℕ) * log 2 := by rw [← Real.log_pow, ← Real.log_pow]; exact Real.log_lt_log (by norm_num) (by norm_num)
  push_cast at h1 h2
  constructor <;> norm_num at * <;> linarith
/-- pomozno -/
theorem l19 : 2.94435 < log (19 : ℝ) ∧ log (19 : ℝ) < 2.94455 := by
  have u := (ln_med (x := 19) (367) 287 (by norm_num) (by norm_num)).1 (by norm_num)
  have v := (ln_med (x := 19) (211) 165 (by norm_num) (by norm_num)).2 (by norm_num)
  obtain ⟨c, d⟩ := ln10
  constructor <;> norm_num at * <;> linarith
/-- pomozno -/
theorem lA : -8.60435 < log (11/60000 : ℝ) ∧ log (11/60000 : ℝ) < -8.60415 := by
  have u := (ln_med (x := 11/60000) (-2399) 642 (by norm_num) (by norm_num)).1 (by norm_num)
  have v := (ln_med (x := 11/60000) (-1902) 509 (by norm_num) (by norm_num)).2 (by norm_num)
  obtain ⟨c, d⟩ := ln10
  constructor <;> norm_num at * <;> linarith
/-- pomozno -/
theorem lB : -5.92705 < log (1/375 : ℝ) ∧ log (1/375 : ℝ) < -5.92685 := by
  have u := (ln_med (x := 1/375) (-139) 54 (by norm_num) (by norm_num)).1 (by norm_num)
  have v := (ln_med (x := 1/375) (-713) 277 (by norm_num) (by norm_num)).2 (by norm_num)
  obtain ⟨c, d⟩ := ln10
  constructor <;> norm_num at * <;> linarith
/-- pomozno -/
theorem lC : -12.20615 < log (1/200000 : ℝ) ∧ log (1/200000 : ℝ) < -12.20595 := by
  have u := (ln_med (x := 1/200000) (-1532) 289 (by norm_num) (by norm_num)).1 (by norm_num)
  have v := (ln_med (x := 1/200000) (-1039) 196 (by norm_num) (by norm_num)).2 (by norm_num)
  obtain ⟨c, d⟩ := ln10
  constructor <;> norm_num at * <;> linarith
/-- pomozno -/
theorem lD : -7.41865 < log (3/5000 : ℝ) ∧ log (3/5000 : ℝ) < -7.41845 := by
  have u := (ln_med (x := 3/5000) (-973) 302 (by norm_num) (by norm_num)).1 (by norm_num)
  have v := (ln_med (x := 3/5000) (-857) 266 (by norm_num) (by norm_num)).2 (by norm_num)
  obtain ⟨c, d⟩ := ln10
  constructor <;> norm_num at * <;> linarith
/-- pomozno -/
theorem l2500 : 7.8235 < log (2500 : ℝ) ∧ log (2500 : ℝ) < 7.8255 := by
  have u := (ln_med (x := 2500) (299) 88 (by norm_num) (by norm_num)).1 (by norm_num)
  have v := (ln_med (x := 2500) (333) 98 (by norm_num) (by norm_num)).2 (by norm_num)
  obtain ⟨c, d⟩ := ln10
  constructor <;> norm_num at * <;> linarith
/-- pomozno -/
theorem l500 : 6.2135 < log (500 : ℝ) ∧ log (500 : ℝ) < 6.2155 := by
  have u := (ln_med (x := 500) (197) 73 (by norm_num) (by norm_num)).1 (by norm_num)
  have v := (ln_med (x := 500) (278) 103 (by norm_num) (by norm_num)).2 (by norm_num)
  obtain ⟨c, d⟩ := ln10
  constructor <;> norm_num at * <;> linarith
/-- pomozno -/
theorem l9000 : 9.1035 < log (9000 : ℝ) ∧ log (9000 : ℝ) < 9.1055 := by
  have u := (ln_med (x := 9000) (257) 65 (by norm_num) (by norm_num)).1 (by norm_num)
  have v := (ln_med (x := 9000) (605) 153 (by norm_num) (by norm_num)).2 (by norm_num)
  obtain ⟨c, d⟩ := ln10
  constructor <;> norm_num at * <;> linarith
/-- pomozno -/
theorem x1 : 12.0125 < log (165000 : ℝ) ∧ log (165000 : ℝ) < 12.0145 := by
  have u := (ln_med (x := 165000) (120) 23 (by norm_num) (by norm_num)).1 (by norm_num)
  have v := (ln_med (x := 165000) (527) 101 (by norm_num) (by norm_num)).2 (by norm_num)
  obtain ⟨c, d⟩ := ln10
  constructor <;> norm_num at * <;> linarith
/-- pomozno -/
theorem x2 : 12.0715 < log (175000 : ℝ) ∧ log (175000 : ℝ) < 12.0735 := by
  have u := (ln_med (x := 175000) (367) 70 (by norm_num) (by norm_num)).1 (by norm_num)
  have v := (ln_med (x := 175000) (194) 37 (by norm_num) (by norm_num)).2 (by norm_num)
  obtain ⟨c, d⟩ := ln10
  constructor <;> norm_num at * <;> linarith
/-- pomozno -/
theorem x3 : 9.6215 < log (15100 : ℝ) ∧ log (15100 : ℝ) < 9.6235 := by
  have u := (ln_med (x := 15100) (117) 28 (by norm_num) (by norm_num)).1 (by norm_num)
  have v := (ln_med (x := 15100) (280) 67 (by norm_num) (by norm_num)).2 (by norm_num)
  obtain ⟨c, d⟩ := ln10
  constructor <;> norm_num at * <;> linarith
/-- pomozno -/
theorem x4 : 9.6285 < log (15200 : ℝ) ∧ log (15200 : ℝ) < 9.6305 := by
  have u := (ln_med (x := 15200) (46) 11 (by norm_num) (by norm_num)).1 (by norm_num)
  have v := (ln_med (x := 15200) (619) 148 (by norm_num) (by norm_num)).2 (by norm_num)
  obtain ⟨c, d⟩ := ln10
  constructor <;> norm_num at * <;> linarith
/-- pomozno -/
theorem eP : 0.00381 < exp (-13.8/2.478) ∧ exp (-13.8/2.478) < 0.00382 := by
  have u := (ln_med (x := 0.00381) (-104) 43 (by norm_num) (by norm_num)).2 (by norm_num)
  have v := (ln_med (x := 0.00382) (-133) 55 (by norm_num) (by norm_num)).1 (by norm_num)
  obtain ⟨c, d⟩ := ln10
  refine ⟨(Real.log_lt_iff_lt_exp (by norm_num)).1 ?_, (Real.lt_log_iff_exp_lt (by norm_num)).1 ?_⟩ <;> norm_num at * <;> linarith
/-- pomozno -/
theorem eG : 844.9 < exp (16.7/2.478) ∧ exp (16.7/2.478) < 845.1 := by
  have u := (ln_med (x := 844.9) (120) 41 (by norm_num) (by norm_num)).2 (by norm_num)
  have v := (ln_med (x := 845.1) (1001) 342 (by norm_num) (by norm_num)).1 (by norm_num)
  obtain ⟨c, d⟩ := ln10
  refine ⟨(Real.log_lt_iff_lt_exp (by norm_num)).1 ?_, (Real.lt_log_iff_exp_lt (by norm_num)).1 ?_⟩ <;> norm_num at * <;> linarith
/-- pomozno -/
theorem eL : 24900 < exp (25.0861/2.478) ∧ exp (25.0861/2.478) < 24950 := by
  have u := (ln_med (x := 24900) (233) 53 (by norm_num) (by norm_num)).2 (by norm_num)
  have v := (ln_med (x := 24950) (277) 63 (by norm_num) (by norm_num)).1 (by norm_num)
  obtain ⟨c, d⟩ := ln10
  refine ⟨(Real.log_lt_iff_lt_exp (by norm_num)).1 ?_, (Real.lt_log_iff_exp_lt (by norm_num)).1 ?_⟩ <;> norm_num at * <;> linarith
/-- pomozno -/
theorem eC : 161.5 < exp (12.6/2.478) ∧ exp (12.6/2.478) < 161.6 := by
  have u := (ln_med (x := 161.5) (594) 269 (by norm_num) (by norm_num)).2 (by norm_num)
  have v := (ln_med (x := 161.6) (53) 24 (by norm_num) (by norm_num)).1 (by norm_num)
  obtain ⟨c, d⟩ := ln10
  refine ⟨(Real.log_lt_iff_lt_exp (by norm_num)).1 ?_, (Real.lt_log_iff_exp_lt (by norm_num)).1 ?_⟩ <;> norm_num at * <;> linarith
/-- pomozno -/
theorem eV : 318000 < exp (31.4/2.478) ∧ exp (31.4/2.478) < 319000 := by
  have u := (ln_med (x := 318000) (875) 159 (by norm_num) (by norm_num)).2 (by norm_num)
  have v := (ln_med (x := 319000) (732) 133 (by norm_num) (by norm_num)).1 (by norm_num)
  obtain ⟨c, d⟩ := ln10
  refine ⟨(Real.log_lt_iff_lt_exp (by norm_num)).1 ?_, (Real.lt_log_iff_exp_lt (by norm_num)).1 ?_⟩ <;> norm_num at * <;> linarith
/-- pomozno -/
theorem eH : 221000 < exp (30.5/2.478) ∧ exp (30.5/2.478) < 222000 := by
  have u := (ln_med (x := 221000) (155) 29 (by norm_num) (by norm_num)).2 (by norm_num)
  have v := (ln_med (x := 222000) (139) 26 (by norm_num) (by norm_num)).1 (by norm_num)
  obtain ⟨c, d⟩ := ln10
  refine ⟨(Real.log_lt_iff_lt_exp (by norm_num)).1 ?_, (Real.lt_log_iff_exp_lt (by norm_num)).1 ?_⟩ <;> norm_num at * <;> linarith
/-- pomozno -/
theorem eJ : 9.86 < exp (5.9/2.577) ∧ exp (5.9/2.577) < 9.88 := by
  have u := (ln_med (x := 9.86) (163) 164 (by norm_num) (by norm_num)).2 (by norm_num)
  have v := (ln_med (x := 9.88) (175) 176 (by norm_num) (by norm_num)).1 (by norm_num)
  obtain ⟨c, d⟩ := ln10
  refine ⟨(Real.log_lt_iff_lt_exp (by norm_num)).1 ?_, (Real.lt_log_iff_exp_lt (by norm_num)).1 ?_⟩ <;> norm_num at * <;> linarith
/-- pomozno -/
theorem l1000 : log 1000 = 3 * log 10 ∧ log 100 = 2 * log 10 ∧ log 10000 = 4 * log 10 := by
  rw [show (1000 : ℝ) = 10 ^ 3 by norm_num, show (100 : ℝ) = 10 ^ 2 by norm_num, show (10000 : ℝ) = 10 ^ 4 by norm_num, Real.log_pow, Real.log_pow, Real.log_pow]; norm_num
/-- pomozno -/
theorem dG_K (RT Q K : ℝ) (hR : 0 < RT) (hQ : 0 < Q) (hK : 0 < K) : (dG (-RT * log K) RT Q < 0 ↔ Q < K) ∧ (dG (-RT * log K) RT Q = 0 ↔ Q = K) ∧ (0 < dG (-RT * log K) RT Q ↔ K < Q) := by
  have e : dG (-RT * log K) RT Q = RT * (log Q - log K) := by unfold dG; ring
  rw [e, mul_pos_iff_of_pos_left hR, sub_pos, Real.log_lt_log_iff hK hQ, mul_eq_zero, sub_eq_zero]
  refine ⟨?_, ?_, Iff.rfl⟩
  · rw [← Real.log_lt_log_iff hQ hK]; constructor <;> intro h <;> nlinarith
  · exact ⟨fun h => Real.log_injOn_pos hQ hK (h.resolve_left hR.ne'), fun h => Or.inr (by rw [h])⟩
/-- pomozno -/
theorem Kr_g (g RT K : ℝ) (hR : 0 < RT) (hK : 0 < K) : (dG g RT K = 0 ↔ g = -RT * log K) ∧ (g = -RT * log K ↔ K = Kr g RT) ∧ 0 < Kr g RT := by
  refine ⟨by unfold dG; constructor <;> intro h <;> linarith, ?_, Real.exp_pos _⟩
  unfold Kr
  constructor
  · intro h; rw [h, show -(-RT * log K) / RT = log K by field_simp, Real.exp_log hK]
  · intro h; rw [h, Real.log_exp]; field_simp

/-! ## Smer reakcije -/

/-- Reakcija gre proti ravnotežni konstanti: predznak ΔG za standardno vrednost, ki da K′ = 19.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#proti-ravnotezju
besedilo: »desno, če je $Q < K'$, in levo, če je $Q > K'$« -/
theorem proti_ravnotezju (RT Q K : ℝ) (hR : 0 < RT) (hQ : 0 < Q) (hK : K = 19) : (dG (-RT * log K) RT Q < 0 ↔ Q < K) ∧ (0 < dG (-RT * log K) RT Q ↔ K < Q) :=
  ⟨(dG_K RT Q K hR hQ (by rw [hK]; norm_num)).1, (dG_K RT Q K hR hQ (by rw [hK]; norm_num)).2.2⟩
example := proti_ravnotezju 2.478 1 19 (by norm_num) one_pos rfl

/-- Naj bo G(ξ) prosta energija zmesi pri poteku reakcije ξ in ΔG njen odvod. Pri ΔG < 0 majhen korak naprej G zmanjša, pri ΔG > 0 jo zmanjša korak nazaj, v ravnotežju (najmanjša G) je ΔG = 0.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#smer
besedilo: »Pri $\Delta G = 0$ je v ravnotežju, pri $\Delta G > 0$ teče v obratno smer« -/
theorem smer (G : ℝ → ℝ) (d ξ : ℝ) (h : HasDerivAt G d ξ) : (IsLocalMin G ξ → d = 0) ∧ (d < 0 → ∀ᶠ ε in 𝓝[>] (0 : ℝ), G (ξ + ε) < G ξ) ∧ (0 < d → ∀ᶠ ε in 𝓝[<] (0 : ℝ), G (ξ + ε) < G ξ) := by
  have s := hasDerivAt_iff_tendsto_slope_zero.1 h
  refine ⟨fun m => m.hasDerivAt_eq_zero h, fun hd => ?_, fun hd => ?_⟩
  · filter_upwards [(s.mono_left (nhdsWithin_mono (0 : ℝ) (show Ioi (0 : ℝ) ⊆ {0}ᶜ from fun x hx => Set.mem_compl_singleton_iff.2 (Set.mem_Ioi.1 hx).ne'))).eventually (gt_mem_nhds hd), self_mem_nhdsWithin] with ε h1 h2
    have p : 0 < ε⁻¹ := inv_pos.2 h2
    rw [smul_eq_mul] at h1; by_contra q; push Not at q; nlinarith [mul_nonneg p.le (sub_nonneg.2 q)]
  · filter_upwards [(s.mono_left (nhdsWithin_mono (0 : ℝ) (show Iio (0 : ℝ) ⊆ {0}ᶜ from fun x hx => Set.mem_compl_singleton_iff.2 (Set.mem_Iio.1 hx).ne))).eventually (lt_mem_nhds hd), self_mem_nhdsWithin] with ε h1 h2
    have p : ε⁻¹ < 0 := inv_lt_zero.2 h2
    rw [smul_eq_mul] at h1; by_contra q; push Not at q; nlinarith [mul_nonneg_of_nonpos_of_nonpos p.le (sub_nonpos.2 q)]
example := (smer (fun x => -x) (-1) 0 (hasDerivAt_neg 0)).2.1 (by norm_num)
example := (smer (fun x => x) 1 0 (hasDerivAt_id 0)).2.2 one_pos
example := (smer (fun x => x ^ 2) 0 0 (by simpa using hasDerivAt_pow 2 (0 : ℝ))).1 (Filter.Eventually.of_forall fun x => by simpa using sq_nonneg x)

/-- Splošna reakcija s stehiometričnimi koeficienti ν (produkti +, reaktanti −): iz μ = μ°′ + RT ln c sledi enačba, Q je produkt potenc koncentracij.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#enacba
besedilo: »$$\Delta G = \Delta G^{\circ\prime} + RT\ln Q$$« -/
theorem enacba {ι : Type} [Fintype ι] (ν μ0 c : ι → ℝ) (RT D g Q : ℝ) (hc : ∀ i, 0 < c i) (hD : D = ∑ i, ν i * (μ0 i + RT * log (c i))) (hg : g = ∑ i, ν i * μ0 i) (hQ : Q = ∏ i, c i ^ ν i) : D = g + RT * log Q := by
  have l : log (∏ i, c i ^ ν i) = ∑ i, ν i * log (c i) := by
    rw [Real.log_prod fun i _ => (Real.rpow_pos_of_pos (hc i) _).ne']; exact Finset.sum_congr rfl fun i _ => Real.log_rpow (hc i) _
  rw [hD, hg, hQ, l, Finset.mul_sum, ← Finset.sum_add_distrib]; exact Finset.sum_congr rfl fun i _ => by ring
example := enacba (![-1, 1]) (![2, 3]) (fun _ => 5) 2.478 _ _ _ (fun _ => by norm_num) rfl rfl rfl
/-- Ista enačba v povzetku: iz nje sledi, da je ΔG°′ vrednost pri Q = 1 in da vsak faktor k v Q doda RT ln k.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#povzetek-enacba
besedilo: »$$\Delta G = \Delta G^{\circ\prime} + RT\ln Q$$« -/
theorem povzetek_enacba (g RT Q k : ℝ) (hQ : 0 < Q) (hk : 0 < k) (D : ℝ → ℝ) (h : ∀ q, 0 < q → D q = g + RT * log q) : D Q = g + RT * log Q ∧ D 1 = g ∧ D (Q * k) = D Q + RT * log k := by
  refine ⟨h Q hQ, by rw [h 1 one_pos, Real.log_one]; ring, by rw [h _ (mul_pos hQ hk), h _ hQ, Real.log_mul hQ.ne' hk.ne']; ring⟩
example := povzetek_enacba 5 2.478 2 3 two_pos (by norm_num) (dG 5 2.478) (fun _ _ => rfl)

/-- V ravnotežju je ΔG = 0 in Q = K′.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#izpeljava
besedilo: »V ravnotežju je $\Delta G = 0$ in $Q = K'$. Zato je $0 = \Delta G^{\circ\prime} + RT\ln K'$ oziroma« -/
theorem izpeljava (g RT Q K : ℝ) (h0 : dG g RT Q = 0) (hQ : Q = K) : 0 = g + RT * log K := by rw [← hQ, ← h0]; rfl
example := izpeljava 0 2.478 1 1 (by simp [dG]) rfl
/-- Zveza z ravnotežno konstanto; K′ je edino pozitivno razmerje z ΔG = 0.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#zveza-k
besedilo: »$$\Delta G^{\circ\prime} = -RT\ln K'$$« -/
theorem zveza_k (g RT K : ℝ) (hR : 0 < RT) (hK : 0 < K) : dG g RT K = 0 ↔ g = -RT * log K := (Kr_g g RT K hR hK).1
example := zveza_k 0 2.478 1 (by norm_num) one_pos
/-- Drug zapis: K′ = e^(−ΔG°′/(RT)).
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#povzetek-k
besedilo: »$$\Delta G^{\circ\prime} = -RT\ln K'$$« -/
theorem povzetek_k (g RT K : ℝ) (hR : 0 < RT) (hK : 0 < K) : g = -RT * log K ↔ K = exp (-g / RT) := (Kr_g g RT K hR hK).2.1
example := povzetek_k 0 2.478 1 (by norm_num) one_pos
/-- Izpeljava v rešitvi naloge 2.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#naloga2-izpeljava
besedilo: »V ravnotežju je $\Delta G = 0$ in $Q = K'$, od tod $\Delta G^{\circ\prime} = -RT\ln K'$« -/
theorem naloga2_izpeljava (g RT K : ℝ) (D : ℝ → ℝ) (hD : ∀ Q, D Q = g + RT * log Q) (h0 : D K = 0) : g = -RT * log K := by rw [hD] at h0; linarith
example := naloga2_izpeljava 0 2.478 1 (dG 0 2.478) (fun _ => rfl) (by simp [dG])
/-- Predznak ΔG in primerjava Q s K′ povesta isto.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#povzetek-smer
besedilo: »teče naprej, ko je $\Delta G < 0$ oziroma $Q < K'$« -/
theorem povzetek_smer (g RT Q K : ℝ) (hR : 0 < RT) (hQ : 0 < Q) (hK : K = Kr g RT) : dG g RT Q < 0 ↔ Q < K := by
  have k : 0 < K := by rw [hK]; exact Real.exp_pos _
  have := (Kr_g g RT K hR k).2.1.2 hK
  rw [this]; exact (dG_K RT Q K hR hQ k).1
example := povzetek_smer 5 2.478 1 _ (by norm_num) one_pos rfl

/-- RT pri 298 K.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#rt-298
besedilo: »je $RT = 2{,}478\,\mathrm{kJ/mol}$« -/
theorem rt_298 (RT : ℝ) (h : RT = 8.314 * 298 / 1000) : |RT - 2.478| < 0.0005 := by rw [h, abs_lt]; norm_num
example := rt_298 _ rfl
/-- Standardna vrednost za K′ = 19.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#fosfoglukomutaza
besedilo: »$$\Delta G^{\circ\prime} = -2{,}478 \cdot \ln 19 \approx -7{,}3\,\mathrm{kJ/mol}.$$« -/
theorem fosfoglukomutaza (g : ℝ) (h : dG g 2.478 19 = 0) : g = -2.478 * log 19 ∧ |g - (-7.3)| < 0.05 := by
  obtain ⟨a, b⟩ := l19
  have e : g = -2.478 * log 19 := (Kr_g g 2.478 19 (by norm_num) (by norm_num)).1.1 h
  exact ⟨e, by rw [e, abs_lt]; constructor <;> linarith⟩
example := fosfoglukomutaza (-2.478 * log 19) (by unfold dG; ring)
/-- Tri epruvete: vrednosti in predznaki.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#tri-epruvete
besedilo: »Pri $Q = 1$ je $\Delta G = -7{,}3$, pri $Q = 19$ je $0$ in pri $Q = 100$ je $+4{,}1\,\mathrm{kJ/mol}$. Predznak se ujema s tabelo.« -/
theorem tri_epruvete (g : ℝ) (h : dG g 2.478 19 = 0) : |dG g 2.478 1 - (-7.3)| < 0.05 ∧ dG g 2.478 19 = 0 ∧ |dG g 2.478 100 - 4.1| < 0.05 ∧ dG g 2.478 1 < 0 ∧ 0 < dG g 2.478 100 := by
  obtain ⟨a, b⟩ := l19
  obtain ⟨c, d⟩ := ln10
  have e := (fosfoglukomutaza g h).1
  have e1 : dG g 2.478 1 = -2.478 * log 19 := by unfold dG; rw [Real.log_one, e]; ring
  have e2 : dG g 2.478 100 = -2.478 * log 19 + 2.478 * (2 * log 10) := by unfold dG; rw [l1000.2.1, e]
  rw [e1, e2, abs_lt, abs_lt]; refine ⟨⟨?_, ?_⟩, h, ⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith
example := tri_epruvete (-2.478 * log 19) (by unfold dG; ring)
/-- pomozno -/
theorem deset : |2.478 * log 10 - 5.7| < 0.05 ∧ |2.577 * log 10 - 5.9| < 0.05 := by
  obtain ⟨c, d⟩ := ln10
  constructor <;> rw [abs_lt] <;> constructor <;> linarith
/-- Desetkratna sprememba Q pri 25 °C in 37 °C.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#desetkratna
besedilo: »Vsaka desetkratna sprememba $Q$ premakne $\Delta G$ za $5{,}7\,\mathrm{kJ/mol}$ (pri $37\,^\circ\mathrm{C}$ za $5{,}9$)« -/
theorem desetkratna (g RT Q : ℝ) (hQ : 0 < Q) : dG g RT (10 * Q) - dG g RT Q = RT * log 10 ∧ |2.478 * log 10 - 5.7| < 0.05 ∧ |2.577 * log 10 - 5.9| < 0.05 := by
  refine ⟨by unfold dG; rw [Real.log_mul (by norm_num) hQ.ne']; ring, deset⟩
example := desetkratna 5 2.478 1 one_pos
/-- Encim zniža obe pregradi za isti d: konstanti hitrosti (Arrhenius) zrasteta, njuno razmerje ostane.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#encim
besedilo: »Zniža aktivacijsko energijo v obe smeri, zato se ravnotežje vzpostavi prej, a pri istem $K'$.« -/
theorem encim (A Ea g RT d kf kr kf' kr' : ℝ) (hA : 0 < A) (hR : 0 < RT) (hd : 0 < d) (h1 : kf = A * exp (-Ea / RT)) (h2 : kr = A * exp (-(Ea - g) / RT)) (h3 : kf' = A * exp (-(Ea - d) / RT)) (h4 : kr' = A * exp (-(Ea - d - g) / RT)) :
    kf < kf' ∧ kr < kr' ∧ kf / kr = Kr g RT ∧ kf' / kr' = Kr g RT := by
  rw [h1, h2, h3, h4]; unfold Kr
  refine ⟨?_, ?_, ?_, ?_⟩
  · gcongr; linarith
  · gcongr; linarith
  · rw [mul_div_mul_left _ _ hA.ne', ← Real.exp_sub]; congr 1; ring
  · rw [mul_div_mul_left _ _ hA.ne', ← Real.exp_sub]; congr 1; ring
example := encim 1 50 5 2.478 10 _ _ _ _ one_pos (by norm_num) (by norm_num) rfl rfl rfl rfl
/-- Pri standardni vrednosti +5 zadošča desetkrat manj produkta.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#uganka-smer
besedilo: »Pri $37\,^\circ\mathrm{C}$ zadošča že, da je produkta desetkrat manj kot substrata: $5 - 5{,}9 < 0$« -/
theorem uganka_smer (p s : ℝ) (hp : 0 < p) (h : s = 10 * p) : dG 5 2.577 (p / s) = 5 - 2.577 * log 10 ∧ |2.577 * log 10 - 5.9| < 0.05 ∧ (5 : ℝ) - 5.9 < 0 ∧ dG 5 2.577 (p / s) < 0 := by
  have e : dG 5 2.577 (p / s) = 5 - 2.577 * log 10 := by rw [h, show p / (10 * p) = (10 : ℝ)⁻¹ by field_simp, dG, Real.log_inv]; ring
  have := abs_lt.1 deset.2
  exact ⟨e, deset.2, by norm_num, by rw [e]; linarith⟩
example := uganka_smer 1 10 one_pos (by norm_num)

/-! ## ATP v celici -/

/-- Razmerje iz stehiometrije hidrolize: ATP −1, ADP +1, fosfat +1 (voda je všteta v standardno vrednost).
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#razmerje-atp
besedilo: »$$Q = \frac{[\mathrm{ADP}][\mathrm{P_i}]}{[\mathrm{ATP}]}$$« -/
theorem razmerje_atp (t d p Q : ℝ) (hQ : Q = ∏ i, (![t, d, p] i) ^ (![(-1 : ℝ), 1, 1] i)) (ht : 0 < t) : Q = d * p / t := by
  rw [hQ]; simp [Fin.prod_univ_succ, Real.rpow_neg_one]; field_simp
example := razmerje_atp 2 1 1 _ rfl two_pos
/-- Hidroliza iz kemijskih potencialov (voda ima stalen μ_w).
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#primer1-obrazec
besedilo: »$\Delta G = \Delta G^{\circ\prime} + RT\ln\dfrac{[\mathrm{ADP}][\mathrm{P_i}]}{[\mathrm{ATP}]}$« -/
theorem primer1_obrazec (μt μw μd μp RT t d p D g : ℝ) (ht : 0 < t) (hd : 0 < d) (hp : 0 < p) (hD : D = (μd + RT * log d + (μp + RT * log p)) - (μt + RT * log t + μw)) (hg : g = (μd + μp) - (μt + μw)) : D = g + RT * log (d * p / t) := by
  rw [hD, hg, Real.log_div (by positivity) ht.ne', Real.log_mul hd.ne' hp.ne']; ring
example := primer1_obrazec 1 2 3 4 2.577 1 1 1 _ _ one_pos one_pos one_pos rfl rfl

/-- Q hidrolize; koncentracije so v mmol/L. -/
noncomputable def Qh (t d p : ℝ) : ℝ := (d * 10 ^ (-3 : ℤ)) * (p * 10 ^ (-3 : ℤ)) / (t * 10 ^ (-3 : ℤ))
/-- pomozno -/
theorem Qh_v : Qh 2.25 0.25 1.65 = 11 / 60000 ∧ Qh 0.90 0.40 6.0 = 1 / 375 ∧ Qh 10 0.05 1 = 1 / 200000 ∧ Qh 5 0.20 15 = 3 / 5000 := by unfold Qh; norm_num
/-- pomozno -/
theorem atp_v : (-52.674 < dG (-30.5) 2.577 (Qh 2.25 0.25 1.65) ∧ dG (-30.5) 2.577 (Qh 2.25 0.25 1.65) < -52.672) ∧ (-45.775 < dG (-30.5) 2.577 (Qh 0.90 0.40 6.0) ∧ dG (-30.5) 2.577 (Qh 0.90 0.40 6.0) < -45.773) ∧
    (-61.956 < dG (-30.5) 2.577 (Qh 10 0.05 1) ∧ dG (-30.5) 2.577 (Qh 10 0.05 1) < -61.954) ∧ -49.619 < dG (-30.5) 2.577 (Qh 5 0.20 15) ∧ dG (-30.5) 2.577 (Qh 5 0.20 15) < -49.617 := by
  obtain ⟨q1, q2, q3, q4⟩ := Qh_v
  have a := lA; have b := lB; have c := lC; have d := lD
  unfold dG; rw [q1, q2, q3, q4]
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith
/-- Rdeča krvna celica: Q, K′ in razdalja približno devet velikostnih redov (med 10^8,5 in 10^9,5), ΔG med −60 in −50.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#eritrocit
besedilo: »je zato okoli $1{,}8 \cdot 10^{-4}$, ravnotežna konstanta hidrolize pa $K' \approx 2{,}2 \cdot 10^{5}$. Celica drži ATP približno devet velikostnih redov od ravnotežja. $\Delta G$ hidrolize je v njej okoli $-50$ do $-60\,\mathrm{kJ/mol}$, skoraj dvakrat več kot v standardnih pogojih.« -/
theorem eritrocit (Q K : ℝ) (hQ : Q = Qh 2.25 0.25 1.65) (hK : K = Kr (-30.5) 2.478) : |Q - 1.8 * 10 ^ (-4 : ℤ)| < 0.05 * 10 ^ (-4 : ℤ) ∧ |K - 2.2 * 10 ^ 5| < 0.05 * 10 ^ 5 ∧ 10 ^ 17 < (K / Q) ^ 2 ∧ (K / Q) ^ 2 < 10 ^ 19 ∧
    -60 < dG (-30.5) 2.577 Q ∧ dG (-30.5) 2.577 Q < -50 ∧ 1.7 < dG (-30.5) 2.577 Q / (-30.5) ∧ dG (-30.5) 2.577 Q / (-30.5) < 2 := by
  obtain ⟨a, b⟩ := eH
  have k : K = exp (30.5 / 2.478) := by rw [hK]; unfold Kr; norm_num
  rw [← k] at a b
  obtain ⟨c, d⟩ := atp_v.1
  rw [← hQ] at c d
  have q := Qh_v.1
  rw [← hQ] at q
  have r : K / Q = K * (60000 / 11) := by rw [q]; field_simp
  have r1 : 1.2 * 10 ^ 9 < K / Q := by rw [r]; norm_num at *; linarith
  have r2 : K / Q < 1.3 * 10 ^ 9 := by rw [r]; norm_num at *; linarith
  refine ⟨by rw [q, abs_lt]; norm_num, by rw [abs_lt]; constructor <;> norm_num at * <;> linarith, by nlinarith, by nlinarith, by linarith, by linarith, ?_, ?_⟩
  · rw [lt_div_iff_of_neg (by norm_num)]; linarith
  · rw [div_lt_iff_of_neg (by norm_num)]; linarith
example := eritrocit _ _ rfl rfl

/-! ## Sklopljene reakcije -/

/-- Snovi v preglednici. -/
inductive Sn | glc | g6p | atp | adp | fosf | voda | pep | pir | pcr | cr
  deriving DecidableEq
open Sn
/-- Vse snovi. -/
instance : Fintype Sn := ⟨{glc, g6p, atp, adp, fosf, voda, pep, pir, pcr, cr}, fun x => by cases x <;> decide⟩
/-- Stehiometrični vektor: levo reaktanti, desno produkti. -/
def rx (l d : List Sn) (s : Sn) : ℤ := d.count s - l.count s
/-- Sprememba standardne proste energije reakcije iz standardnih kemijskih potencialov. -/
noncomputable def Gr (μ : Sn → ℝ) (r : Sn → ℤ) : ℝ := ∑ s, (r s : ℝ) * μ s
/-- pomozno -/
theorem Gr_add (μ : Sn → ℝ) (a b c : Sn → ℤ) (h : ∀ s, c s = a s + b s) : Gr μ c = Gr μ a + Gr μ b := by
  unfold Gr; rw [← Finset.sum_add_distrib]; exact Finset.sum_congr rfl fun s _ => by rw [h]; push_cast; ring
/-- pomozno -/
theorem Gr_neg (μ : Sn → ℝ) (l d : List Sn) : Gr μ (rx d l) = -Gr μ (rx l d) := by
  unfold Gr rx; rw [← Finset.sum_neg_distrib]; exact Finset.sum_congr rfl fun s _ => by push_cast; ring
/-- pomozno -/
noncomputable def μz : Sn → ℝ | atp => 30.5 | g6p => 13.8 | pep => 61.9 | pcr => 43.1 | _ => 0
/-- pomozno -/
theorem Gr_l (μ : Sn → ℝ) (r : Sn → ℤ) : Gr μ r = r glc * μ glc + r g6p * μ g6p + r atp * μ atp + r adp * μ adp + r fosf * μ fosf + r voda * μ voda + r pep * μ pep + r pir * μ pir + r pcr * μ pcr + r cr * μ cr := by
  unfold Gr
  rw [show (Finset.univ : Finset Sn) = {glc, g6p, atp, adp, fosf, voda, pep, pir, pcr, cr} by rfl]
  repeat rw [Finset.sum_insert (by decide)]
  rw [Finset.sum_singleton]; ring
/-- pomozno -/
theorem μz_v : Gr μz (rx [glc, fosf] [g6p, voda]) = 13.8 ∧ Gr μz (rx [atp, voda] [adp, fosf]) = -30.5 ∧ Gr μz (rx [pep, voda] [pir, fosf]) = -61.9 ∧ Gr μz (rx [pcr, voda] [cr, fosf]) = -43.1 := by
  simp only [Gr_l, μz, rx]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [List.count_cons]
/-- Heksokinaza: glukoza + fosfat → G6P + voda in hidroliza ATP se seštejeta v skupno reakcijo.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#heksokinaza
besedilo: »| glukoza + ATP → G6P + ADP | $+13{,}8$; $-30{,}5$ | $-16{,}7$ |« -/
theorem heksokinaza (μ : Sn → ℝ) (h1 : Gr μ (rx [glc, fosf] [g6p, voda]) = 13.8) (h2 : Gr μ (rx [atp, voda] [adp, fosf]) = -30.5) : Gr μ (rx [glc, atp] [g6p, adp]) = 13.8 + -30.5 ∧ Gr μ (rx [glc, atp] [g6p, adp]) = -16.7 := by
  have := Gr_add μ (rx [glc, fosf] [g6p, voda]) (rx [atp, voda] [adp, fosf]) (rx [glc, atp] [g6p, adp]) (fun s => by cases s <;> decide)
  rw [this, h1, h2]; norm_num
example := heksokinaza μz μz_v.1 μz_v.2.1
/-- Piruvat-kinaza: hidroliza PEP in obrnjena hidroliza ATP.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#piruvat-kinaza
besedilo: »| PEP + ADP → piruvat + ATP | $-61{,}9$; $+30{,}5$ | $-31{,}4$ |« -/
theorem piruvat_kinaza (μ : Sn → ℝ) (h1 : Gr μ (rx [pep, voda] [pir, fosf]) = -61.9) (h2 : Gr μ (rx [atp, voda] [adp, fosf]) = -30.5) : Gr μ (rx [adp, fosf] [atp, voda]) = 30.5 ∧ Gr μ (rx [pep, adp] [pir, atp]) = -31.4 := by
  have r : Gr μ (rx [adp, fosf] [atp, voda]) = 30.5 := by rw [Gr_neg, h2]; norm_num
  have := Gr_add μ (rx [pep, voda] [pir, fosf]) (rx [adp, fosf] [atp, voda]) (rx [pep, adp] [pir, atp]) (fun s => by cases s <;> decide)
  exact ⟨r, by rw [this, h1, r]; norm_num⟩
example := piruvat_kinaza μz μz_v.2.2.1 μz_v.2.1
/-- Kreatin-kinaza.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#kreatin-kinaza
besedilo: »| fosfokreatin + ADP → kreatin + ATP | $-43{,}1$; $+30{,}5$ | $-12{,}6$ |« -/
theorem kreatin_kinaza (μ : Sn → ℝ) (h1 : Gr μ (rx [pcr, voda] [cr, fosf]) = -43.1) (h2 : Gr μ (rx [atp, voda] [adp, fosf]) = -30.5) : Gr μ (rx [adp, fosf] [atp, voda]) = 30.5 ∧ Gr μ (rx [pcr, adp] [cr, atp]) = -12.6 := by
  have r : Gr μ (rx [adp, fosf] [atp, voda]) = 30.5 := by rw [Gr_neg, h2]; norm_num
  have := Gr_add μ (rx [pcr, voda] [cr, fosf]) (rx [adp, fosf] [atp, voda]) (rx [pcr, adp] [cr, atp]) (fun s => by cases s <;> decide)
  exact ⟨r, by rw [this, h1, r]; norm_num⟩
example := kreatin_kinaza μz μz_v.2.2.2 μz_v.2.1

/-- Izrek o seštevanju za poljubne snovi: reakcija 3 je vsota reakcij 1 in 2 (stehiometrični vektorji), prosta energija pa funkcija stanja.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#sestevanje
besedilo: »$$\Delta G^{\circ\prime}_3 = \Delta G^{\circ\prime}_1 + \Delta G^{\circ\prime}_2$$« -/
theorem sestevanje {ι : Type} [Fintype ι] (ν₁ ν₂ ν₃ μ0 : ι → ℝ) (g₁ g₂ g₃ : ℝ) (h : ∀ i, ν₃ i = ν₁ i + ν₂ i) (h1 : g₁ = ∑ i, ν₁ i * μ0 i) (h2 : g₂ = ∑ i, ν₂ i * μ0 i) (h3 : g₃ = ∑ i, ν₃ i * μ0 i) : g₃ = g₁ + g₂ := by
  rw [h1, h2, h3, ← Finset.sum_add_distrib]; exact Finset.sum_congr rfl fun i _ => by rw [h]; ring
example := sestevanje (fun _ : Fin 2 => 1) (fun _ => 2) (fun _ => 3) (fun _ => 5) _ _ _ (fun _ => by norm_num) rfl rfl rfl
/-- Ravnotežni konstanti se množita.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#mnozenje
besedilo: »$$K'_3 = K'_1 \cdot K'_2$$« -/
theorem mnozenje (g₁ g₂ g₃ RT K₁ K₂ K₃ : ℝ) (h : g₃ = g₁ + g₂) (h1 : K₁ = Kr g₁ RT) (h2 : K₂ = Kr g₂ RT) (h3 : K₃ = Kr g₃ RT) : K₃ = K₁ * K₂ := by
  rw [h1, h2, h3, h]; unfold Kr; rw [← Real.exp_add]; congr 1; ring
example := mnozenje 1 2 3 2.478 _ _ _ (by norm_num) rfl rfl rfl
/-- Pri dejanskih koncentracijah: Q₃ = Q₁Q₂ in ΔG₃ = ΔG₁ + ΔG₂.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#sestevanje-dejanske
besedilo: »Enako se seštejejo tudi dejanske vrednosti $\Delta G$.« -/
theorem sestevanje_dejanske {ι : Type} [Fintype ι] (ν₁ ν₂ ν₃ μ0 c : ι → ℝ) (RT : ℝ) (hc : ∀ i, 0 < c i) (h : ∀ i, ν₃ i = ν₁ i + ν₂ i) : ∏ i, c i ^ ν₃ i = (∏ i, c i ^ ν₁ i) * ∏ i, c i ^ ν₂ i ∧
    dG (∑ i, ν₃ i * μ0 i) RT (∏ i, c i ^ ν₃ i) = dG (∑ i, ν₁ i * μ0 i) RT (∏ i, c i ^ ν₁ i) + dG (∑ i, ν₂ i * μ0 i) RT (∏ i, c i ^ ν₂ i) := by
  have p : ∀ ν : ι → ℝ, 0 < ∏ i, c i ^ ν i := fun ν => Finset.prod_pos fun i _ => Real.rpow_pos_of_pos (hc i) _
  have e : ∏ i, c i ^ ν₃ i = (∏ i, c i ^ ν₁ i) * ∏ i, c i ^ ν₂ i := by
    rw [← Finset.prod_mul_distrib]; exact Finset.prod_congr rfl fun i _ => by rw [h, Real.rpow_add (hc i)]
  refine ⟨e, ?_⟩
  rw [sestevanje ν₁ ν₂ ν₃ μ0 _ _ _ h rfl rfl rfl, e]; unfold dG; rw [Real.log_mul (p _).ne' (p _).ne']; ring
example := sestevanje_dejanske (fun _ : Fin 2 => 1) (fun _ => 2) (fun _ => 3) (fun _ => 5) (fun _ => 7) 2.478 (fun _ => by norm_num) (fun _ => by norm_num)
/-- Dokaz: vstavimo zvezo s K′ in delimo z −RT.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#dokaz-sestevanja
besedilo: »Vstavimo $\Delta G^{\circ\prime} = -RT\ln K'$ in delimo z $-RT$: $\ln K'_3 = \ln K'_1 + \ln K'_2 = \ln(K'_1 K'_2)$. Od tod $K'_3 = K'_1 K'_2$.« -/
theorem dokaz_sestevanja (g₁ g₂ g₃ RT K₁ K₂ K₃ : ℝ) (hR : RT ≠ 0) (k1 : 0 < K₁) (k2 : 0 < K₂) (k3 : 0 < K₃) (h : g₃ = g₁ + g₂) (h1 : g₁ = -RT * log K₁) (h2 : g₂ = -RT * log K₂) (h3 : g₃ = -RT * log K₃) : log K₃ = log K₁ + log K₂ ∧ log K₁ + log K₂ = log (K₁ * K₂) ∧ K₃ = K₁ * K₂ := by
  have a : log K₃ = log K₁ + log K₂ := mul_left_cancel₀ (neg_ne_zero.2 hR) (by rw [← h3, h, h1, h2]; ring)
  have b : log K₁ + log K₂ = log (K₁ * K₂) := (Real.log_mul k1.ne' k2.ne').symm
  exact ⟨a, b, Real.log_injOn_pos k3 (mul_pos k1 k2) (a.trans b)⟩
example := dokaz_sestevanja 0 0 0 2.478 1 1 1 (by norm_num) one_pos one_pos one_pos (by norm_num) (by simp) (by simp) (by simp)
/-- Naloga 2: pot prek vmesnega stanja B; G je funkcija stanja.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#naloga2-vsota
besedilo: »$$\Delta G^{\circ\prime}_3 = \Delta G^{\circ\prime}_1 + \Delta G^{\circ\prime}_2.$$« -/
theorem naloga2_vsota {Stanje : Type} (G : Stanje → ℝ) (A B C : Stanje) (g₁ g₂ g₃ : ℝ) (h1 : g₁ = G B - G A) (h2 : g₂ = G C - G B) (h3 : g₃ = G C - G A) : g₃ = g₁ + g₂ := by rw [h1, h2, h3]; ring
example := naloga2_vsota (fun x : ℝ => x) 1 2 3 _ _ _ rfl rfl rfl
/-- Naloga 2: vstavljena zveza s K′.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#naloga2-vstavljeno
besedilo: »$$-RT\ln K'_3 = -RT(\ln K'_1 + \ln K'_2),$$« -/
theorem naloga2_vstavljeno (g₁ g₂ g₃ RT K₁ K₂ K₃ : ℝ) (h : g₃ = g₁ + g₂) (h1 : dG g₁ RT K₁ = 0) (h2 : dG g₂ RT K₂ = 0) (h3 : dG g₃ RT K₃ = 0) : -RT * log K₃ = -RT * (log K₁ + log K₂) := by unfold dG at *; linarith
example := naloga2_vstavljeno 0 0 0 2.478 1 1 1 (by norm_num) (by simp [dG]) (by simp [dG]) (by simp [dG])
/-- Naloga 2: sklep o konstantah.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#naloga2-produkt
besedilo: »torej $K'_3 = K'_1 K'_2$.« -/
theorem naloga2_produkt (RT K₁ K₂ K₃ : ℝ) (hR : RT ≠ 0) (k1 : 0 < K₁) (k2 : 0 < K₂) (k3 : 0 < K₃) (h : -RT * log K₃ = -RT * (log K₁ + log K₂)) : K₃ = K₁ * K₂ := by
  have := mul_left_cancel₀ (neg_ne_zero.2 hR) h
  rw [← Real.log_mul k1.ne' k2.ne'] at this
  exact Real.log_injOn_pos k3 (mul_pos k1 k2) this
example := naloga2_produkt 2.478 1 1 1 (by norm_num) one_pos one_pos one_pos (by simp)

/-! ## Elektroni -/

/-- Razlika potencialov: obe polreakciji zapišemo kot redukciji z ΔG = −zFE, donorjevo obrnemo. Reakcija je eksergona natanko, ko ima akceptor bolj pozitiven potencial.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#redoks
besedilo: »$$\Delta G^{\circ\prime} = -zF\,\Delta E^{\circ\prime}$$« -/
theorem redoks (z F Ea Ed gA gD g : ℝ) (hz : 0 < z) (hF : 0 < F) (h1 : gA = -(z * F * Ea)) (h2 : gD = -(z * F * Ed)) (h : g = gA - gD) : g = -(z * F * (Ea - Ed)) ∧ (g < 0 ↔ Ed < Ea) := by
  have p := mul_pos hz hF
  have e : g = -(z * F * (Ea - Ed)) := by rw [h, h1, h2]; ring
  exact ⟨e, by rw [e, neg_lt_zero, mul_pos_iff_of_pos_left p, sub_pos]⟩
example := redoks 2 96.485 0.8 (-0.3) _ _ _ two_pos (by norm_num) rfl rfl rfl
/-- Iz ΔG°′ = −zF ΔE°′ za skupno reakcijo je ΔE°′ nujno akceptor minus donor.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#delta-e
besedilo: »$$\Delta E^{\circ\prime} = E^{\circ\prime}_\text{akceptor} - E^{\circ\prime}_\text{donor}$$« -/
theorem delta_e (z F Ea Ed D : ℝ) (hz : 0 < z) (hF : 0 < F) (h : -(z * F * Ea) - -(z * F * Ed) = -(z * F * D)) : D = Ea - Ed := by
  have : z * F ≠ 0 := by positivity
  exact mul_left_cancel₀ this (by linarith)
example := delta_e 2 96.485 0.8 0.3 0.5 two_pos (by norm_num) (by norm_num)
/-- Povzetek: predznak ΔG°′ pri dani razliki potencialov.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#povzetek-redoks
besedilo: »$$\Delta G^{\circ\prime} = -zF\,\Delta E^{\circ\prime}$$« -/
theorem povzetek_redoks (z F Ea Ed g : ℝ) (hz : 0 < z) (hF : 0 < F) (h : g = -(z * F * Ea) - -(z * F * Ed)) : g = -(z * F * (Ea - Ed)) ∧ (Ed < Ea → g < 0) := by
  have r := redoks z F Ea Ed _ _ g hz hF rfl rfl h
  exact ⟨r.1, r.2.2⟩
example := (povzetek_redoks 2 96.485 0.8 0.3 _ two_pos (by norm_num) rfl).2 (by norm_num)
/-- Faradayeva konstanta: C V = J.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#faraday
besedilo: »$F = 96\,485\,\mathrm{C/mol} = 96{,}5\,\mathrm{kJ/(mol\,V)}$« -/
theorem faraday (F : ℝ) (h : F = 96485 / 1000) : F = 96.485 ∧ |F - 96.5| < 0.05 := by rw [h, abs_lt]; norm_num
example := faraday _ rfl
/-- Naboj z molov elektronov je zF (F = N_A e), delo je naboj krat napetost.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#elektricno-delo
besedilo: »En mol pretvorbe prenese $z$ molov elektronov, torej naboj velikosti $zF$. Največje koristno delo je enako $-\Delta G$, zato je $-\Delta G = zF\,\Delta E$.« -/
theorem elektricno_delo (z NA e F q E D : ℝ) (hF : F = NA * e) (hq : q = z * NA * e) (hD : -D = q * E) : q = z * F ∧ -D = z * F * E := by rw [hD, hq, hF]; constructor <;> ring
example := elektricno_delo 2 3 4 12 24 1 (-24) (by norm_num) (by norm_num) (by norm_num)
/-- Podvojena enačba: z in ΔG°′ se podvojita, potencial pa ostane.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#koeficienti
besedilo: »se pri podvojitvi enačbe ne spremeni. Podvojita se $z$ in $\Delta G^{\circ\prime}$.« -/
theorem koeficienti (z F g E E' : ℝ) (hz : 0 < z) (hF : 0 < F) (h : g = -(z * F * E)) (h' : 2 * g = -(2 * z * F * E')) : E' = E := by
  have : z * F ≠ 0 := by positivity
  exact mul_left_cancel₀ this (by linarith)
example := koeficienti 1 1 (-1) 1 1 one_pos one_pos (by norm_num) (by norm_num)
/-- pomozno -/
theorem Fa0 : (0 : ℝ) < Fa := by unfold Fa; norm_num
/-- Iz ΔG = ΔG°′ + RT ln Q in ΔG = −zF ΔE za celotno reakcijo.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#vstavimo
besedilo: »V $\Delta G = \Delta G^{\circ\prime} + RT\ln Q$ vstavimo $\Delta G = -zF\,\Delta E$« -/
theorem vstavimo (z RT E E0 Q : ℝ) (hz : 0 < z) (h : -(z * Fa * E) = dG (-(z * Fa * E0)) RT Q) : E = E0 - RT / (z * Fa) * log Q := by
  have p : z * Fa ≠ 0 := (mul_pos hz Fa0).ne'
  apply mul_left_cancel₀ p
  unfold dG at h
  have : z * Fa * E = z * Fa * E0 - RT * log Q := by linarith
  have f := Fa0.ne'
  rw [this]; field_simp
example := vstavimo 2 2.478 0 0 1 two_pos (by simp [dG])
/-- Nernstova enačba za par: polreakcija oks + z e⁻ → red ima Q = [red]/[oks].
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#nernst
besedilo: »$$E = E^{\circ\prime} + \frac{RT}{zF}\ln\frac{[\mathrm{oks}]}{[\mathrm{red}]}$$« -/
theorem nernst (z RT E E0 o r : ℝ) (hz : 0 < z) (ho : 0 < o) (hr : 0 < r) (h : -(z * Fa * E) = dG (-(z * Fa * E0)) RT (r / o)) : E = E0 + RT / (z * Fa) * log (o / r) ∧ E = Er E0 RT z (o / r) := by
  have e : E = E0 + RT / (z * Fa) * log (o / r) := by
    rw [vstavimo z RT E E0 _ hz h, Real.log_div hr.ne' ho.ne', Real.log_div ho.ne' hr.ne']; ring
  exact ⟨e, e⟩
example := nernst 2 2.478 0 0 1 1 two_pos one_pos one_pos (by simp [dG])
/-- pomozno -/
theorem Er_v (E0 x : ℝ) : Er E0 2.478 2 x = E0 + 2.478 / 192.97 * log x := by unfold Er Fa; norm_num
/-- Desetkratna sprememba razmerja pri z = 2.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#desetkrat-potencial
besedilo: »Pri $z = 2$ in $298\,\mathrm{K}$ desetkratna sprememba razmerja premakne potencial za $0{,}030\,\mathrm{V}$.« -/
theorem desetkrat_potencial (E0 x : ℝ) (hx : 0 < x) : Er E0 2.478 2 (10 * x) - Er E0 2.478 2 x = 2.478 / 192.97 * log 10 ∧ |2.478 / 192.97 * log 10 - 0.030| < 0.0005 := by
  obtain ⟨c, d⟩ := ln10
  refine ⟨by rw [Er_v, Er_v, Real.log_mul (by norm_num) hx.ne']; ring, ?_⟩
  rw [abs_lt]; constructor <;> norm_num at * <;> linarith
example := desetkrat_potencial 0 1 one_pos
/-- Par NADP⁺/NADPH pri razmerju 1 : 100.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#nadph
besedilo: »Pri razmerju $1 : 100$ je njegov potencial $-0{,}32 - 2 \cdot 0{,}030 = -0{,}38\,\mathrm{V}$« -/
theorem nadph (o r : ℝ) (ho : 0 < o) (h : r = 100 * o) : (-0.32 : ℝ) - 2 * 0.030 = -0.38 ∧ |Er (-0.32) 2.478 2 (o / r) - (-0.38)| < 0.005 ∧ Er (-0.32) 2.478 2 (o / r) < -0.32 := by
  obtain ⟨c, d⟩ := ln10
  have e : Er (-0.32) 2.478 2 (o / r) = -0.32 - 2.478 / 192.97 * (2 * log 10) := by rw [h, show o / (100 * o) = (100 : ℝ)⁻¹ by field_simp, Er_v, Real.log_inv, l1000.2.1]; ring
  rw [e, abs_lt]; refine ⟨by norm_num, ⟨?_, ?_⟩, ?_⟩ <;> norm_num at * <;> linarith
example := nadph 1 100 one_pos (by norm_num)

/-! ## Primer 1: vrečka krvi -/

/-- RT pri 310 K.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#primer1-rt
besedilo: »$$RT = 8{,}314 \cdot 310\,\mathrm{J/mol} \approx 2{,}577\,\mathrm{kJ/mol};$$« -/
theorem primer1_rt (RT : ℝ) (h : RT = 8.314 * 310) : |RT / 1000 - 2.577| < 0.0005 := by rw [h, abs_lt]; norm_num
example := primer1_rt _ rfl
/-- Q v sveži vrečki.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#primer1-q
besedilo: »$$Q = \dfrac{0{,}25 \cdot 10^{-3} \cdot 1{,}65 \cdot 10^{-3}}{2{,}25 \cdot 10^{-3}} \approx 1{,}83 \cdot 10^{-4}.$$« -/
theorem primer1_q (Q : ℝ) (h : Q = 0.25 * 10 ^ (-3 : ℤ) * (1.65 * 10 ^ (-3 : ℤ)) / (2.25 * 10 ^ (-3 : ℤ))) : |Q - 1.83 * 10 ^ (-4 : ℤ)| < 0.005 * 10 ^ (-4 : ℤ) := by rw [h, abs_lt]; norm_num
example := primer1_q _ rfl
/-- ΔG v sveži vrečki, z ln Q ≈ −8,60.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#primer1-sveza
besedilo: »$$\Delta G = -30{,}5 + 2{,}577 \cdot (-8{,}60) \approx -52{,}7\,\mathrm{kJ/mol}.$$« -/
theorem primer1_sveza (Q D : ℝ) (hQ : Q = Qh 2.25 0.25 1.65) (hD : D = dG (-30.5) 2.577 Q) : |log Q - (-8.60)| < 0.005 ∧ |-30.5 + 2.577 * (-8.60) - (-52.7 : ℝ)| < 0.05 ∧ |D - (-52.7)| < 0.05 := by
  have a := lA
  obtain ⟨b, c⟩ := atp_v.1
  rw [hD, hQ]; refine ⟨by rw [Qh_v.1, abs_lt]; constructor <;> linarith, by rw [abs_lt]; norm_num, by rw [abs_lt]; constructor <;> linarith⟩
example := primer1_sveza _ _ rfl rfl
/-- Q in ln Q v stari vrečki.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#primer1-stara-q
besedilo: »$Q \approx 2{,}67 \cdot 10^{-3}$, $\ln Q \approx -5{,}93$« -/
theorem primer1_stara_q (Q : ℝ) (hQ : Q = Qh 0.90 0.40 6.0) : |Q - 2.67 * 10 ^ (-3 : ℤ)| < 0.005 * 10 ^ (-3 : ℤ) ∧ |log Q - (-5.93)| < 0.005 := by
  have a := lB
  rw [hQ, Qh_v.2.1]; exact ⟨by rw [abs_lt]; norm_num, by rw [abs_lt]; constructor <;> linarith⟩
example := primer1_stara_q _ rfl
/-- ΔG v stari vrečki.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#primer1-stara
besedilo: »$$\Delta G = -30{,}5 + 2{,}577 \cdot (-5{,}93) \approx -45{,}8\,\mathrm{kJ/mol}.$$« -/
theorem primer1_stara (Q D : ℝ) (hQ : Q = Qh 0.90 0.40 6.0) (hD : D = dG (-30.5) 2.577 Q) : |-30.5 + 2.577 * (-5.93) - (-45.8 : ℝ)| < 0.05 ∧ |D - (-45.8)| < 0.05 := by
  obtain ⟨b, c⟩ := atp_v.2.1
  rw [hD, hQ]; exact ⟨by rw [abs_lt]; norm_num, by rw [abs_lt]; constructor <;> linarith⟩
example := primer1_stara _ _ rfl rfl
/-- Odgovor: ATP je v stari vrečki manj in da na mol manj energije.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#primer1-odgovor
besedilo: »mol ATP da v sveži vrečki $52{,}7\,\mathrm{kJ}$, v stari $45{,}8\,\mathrm{kJ}$. ATP je v stari vrečki manj *in* vsak je vreden manj« -/
theorem primer1_odgovor (s v : ℝ) (hs : s = -dG (-30.5) 2.577 (Qh 2.25 0.25 1.65)) (hv : v = -dG (-30.5) 2.577 (Qh 0.90 0.40 6.0)) : |s - 52.7| < 0.05 ∧ |v - 45.8| < 0.05 ∧ (0.90 : ℝ) < 2.25 ∧ v < s := by
  obtain ⟨b, c⟩ := atp_v.1
  obtain ⟨b', c'⟩ := atp_v.2.1
  rw [hs, hv, abs_lt, abs_lt]; refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, by norm_num, ?_⟩ <;> linarith
example := primer1_odgovor _ _ rfl rfl
/-- Milimoli v Q: rezultat je za RT ln 1000 preveč pozitiven, ne glede na koncentracije.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#milimoli
besedilo: »Kdor pri hidrolizi ATP vstavi $\mathrm{mmol/L}$, dobi za $RT\ln 1000 \approx 17{,}8\,\mathrm{kJ/mol}$ preveč pozitiven rezultat.« -/
theorem milimoli (t d p : ℝ) (ht : 0 < t) (hd : 0 < d) (hp : 0 < p) : dG (-30.5) 2.577 (d * p / t) - dG (-30.5) 2.577 (Qh t d p) = 2.577 * log 1000 ∧ |2.577 * log 1000 - 17.8| < 0.05 := by
  obtain ⟨c, e⟩ := ln10
  constructor
  · have : d * p / t = 1000 * Qh t d p := by unfold Qh; norm_num; field_simp
    have q : Qh t d p ≠ 0 := by unfold Qh; positivity
    rw [this]; unfold dG; rw [Real.log_mul (by norm_num) q]; ring
  · rw [l1000.1, abs_lt]; constructor <;> linarith
example := milimoli 2.25 0.25 1.65 (by norm_num) (by norm_num) (by norm_num)
/-- Povzetek: standardna vrednost in vrednosti v obravnavanih celicah.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#povzetek-atp
besedilo: »hidroliza ima $\Delta G^{\circ\prime} = -30{,}5\,\mathrm{kJ/mol}$, v celici okoli $-50$ do $-60\,\mathrm{kJ/mol}$.« -/
theorem povzetek_atp : dG (-30.5) 2.577 1 = -30.5 ∧ (-60 < dG (-30.5) 2.577 (Qh 2.25 0.25 1.65) ∧ dG (-30.5) 2.577 (Qh 2.25 0.25 1.65) < -50) ∧ |dG (-30.5) 2.577 (Qh 5 0.20 15) - (-50)| < 0.5 ∧ |dG (-30.5) 2.577 (Qh 10 0.05 1) - (-60)| < 2 := by
  obtain ⟨⟨a, b⟩, -, ⟨c, d⟩, e, f⟩ := atp_v
  refine ⟨by unfold dG; rw [Real.log_one]; ring, ⟨by linarith, by linarith⟩, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-! ## Primer 2: glukoza v moštu -/

/-- Obrazca: seštevanje in ravnotežna konstanta.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#primer2-obrazca
besedilo: »$\Delta G^{\circ\prime}_3 = \Delta G^{\circ\prime}_1 + \Delta G^{\circ\prime}_2$, $\quad K' = e^{-\Delta G^{\circ\prime}/(RT)}$« -/
theorem primer2_obrazca {ι : Type} [Fintype ι] (ν₁ ν₂ μ0 : ι → ℝ) (g RT K : ℝ) (hR : 0 < RT) (hK : 0 < K) (h : dG g RT K = 0) : ∑ i, (ν₁ i + ν₂ i) * μ0 i = ∑ i, ν₁ i * μ0 i + ∑ i, ν₂ i * μ0 i ∧ K = exp (-g / RT) := by
  refine ⟨sestevanje ν₁ ν₂ (fun i => ν₁ i + ν₂ i) μ0 _ _ _ (fun _ => rfl) rfl rfl rfl, (Kr_g g RT K hR hK).2.1.1 ((Kr_g g RT K hR hK).1.1 h)⟩
example := primer2_obrazca (fun _ : Fin 2 => 1) (fun _ => 2) (fun _ => 3) 0 2.478 1 (by norm_num) one_pos (by simp [dG])
/-- pomozno -/
theorem k1 (K : ℝ) (h : dG 13.8 2.478 K = 0) (hK : 0 < K) : K = exp (-13.8 / 2.478) ∧ 0.00381 < K ∧ K < 0.00382 := by
  have e : K = exp (-13.8 / 2.478) := (Kr_g _ _ K (by norm_num) hK).2.1.1 ((Kr_g _ _ K (by norm_num) hK).1.1 h)
  exact ⟨e, by rw [e]; exact eP⟩
/-- pomozno -/
theorem k3 (K : ℝ) (h : dG (13.8 - 30.5) 2.478 K = 0) (hK : 0 < K) : K = exp (16.7 / 2.478) ∧ 844.9 < K ∧ K < 845.1 := by
  have e : K = exp (16.7 / 2.478) := by
    rw [(Kr_g _ _ K (by norm_num) hK).2.1.1 ((Kr_g _ _ K (by norm_num) hK).1.1 h)]; unfold Kr; norm_num
  exact ⟨e, by rw [e]; exact eG⟩
/-- pomozno -/
theorem k_je (g RT : ℝ) (hR : 0 < RT) : dG g RT (Kr g RT) = 0 := (Kr_g g RT _ hR (Real.exp_pos _)).1.2 ((Kr_g g RT _ hR (Real.exp_pos _)).2.1.2 rfl)
/-- S fosfatom.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#primer2-k1
besedilo: »$K'_1 = e^{-13{,}8/2{,}478} \approx 3{,}8 \cdot 10^{-3}$.« -/
theorem primer2_k1 (K : ℝ) (hK : 0 < K) (h : dG 13.8 2.478 K = 0) : K = exp (-13.8 / 2.478) ∧ |K - 3.8 * 10 ^ (-3 : ℤ)| < 0.05 * 10 ^ (-3 : ℤ) := by
  obtain ⟨e, a, b⟩ := k1 K h hK
  exact ⟨e, by rw [abs_lt]; constructor <;> norm_num at * <;> linarith⟩
example := primer2_k1 (Kr 13.8 2.478) (Real.exp_pos _) (k_je _ _ (by norm_num))
/-- Ravnotežno razmerje [G6P]/[glukoza] pri 1 mmol/L fosfata: štiri molekule od milijona.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#primer2-razmerje
besedilo: »$$K'_1 \cdot [\mathrm{P_i}] = 3{,}8 \cdot 10^{-3} \cdot 1{,}0 \cdot 10^{-3} = 3{,}8 \cdot 10^{-6}.$$« -/
theorem primer2_razmerje (K p c r : ℝ) (hK : 0 < K) (h : dG 13.8 2.478 K = 0) (hp : p = 1.0 * 10 ^ (-3 : ℤ)) (hc : 0 < c) (hr : K = r * c / (c * p)) : r = K * p ∧ (3.8 * 10 ^ (-3 : ℤ) * (1.0 * 10 ^ (-3 : ℤ)) : ℝ) = 3.8 * 10 ^ (-6 : ℤ) ∧ |r - 3.8 * 10 ^ (-6 : ℤ)| < 0.05 * 10 ^ (-6 : ℤ) := by
  obtain ⟨-, a, b⟩ := k1 K h hK
  have p0 : 0 < p := by rw [hp]; norm_num
  have e : r = K * p := by rw [hr]; field_simp
  refine ⟨e, by norm_num, ?_⟩
  rw [e, hp, abs_lt]; constructor <;> norm_num at * <;> linarith
example := primer2_razmerje (Kr 13.8 2.478) _ 1 (Kr 13.8 2.478 * (1.0 * 10 ^ (-3 : ℤ))) (Real.exp_pos _) (k_je _ _ (by norm_num)) rfl one_pos (by field_simp)
/-- Skupna reakcija z ATP (stehiometrija kot v `heksokinaza`).
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#primer2-vsota
besedilo: »$$\Delta G^{\circ\prime}_3 = 13{,}8 - 30{,}5 = -16{,}7\,\mathrm{kJ/mol}$$« -/
theorem primer2_vsota (μ : Sn → ℝ) (h1 : Gr μ (rx [glc, fosf] [g6p, voda]) = 13.8) (h2 : Gr μ (rx [atp, voda] [adp, fosf]) = -30.5) : Gr μ (rx [glc, atp] [g6p, adp]) = 13.8 - 30.5 ∧ (13.8 - 30.5 : ℝ) = -16.7 := by
  rw [(heksokinaza μ h1 h2).1]; norm_num
example := primer2_vsota μz μz_v.1 μz_v.2.1
/-- Ravnotežna konstanta z ATP.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#primer2-k3
besedilo: »$K'_3 = e^{16{,}7/2{,}478} \approx 845$.« -/
theorem primer2_k3 (K : ℝ) (hK : 0 < K) (h : dG (13.8 - 30.5) 2.478 K = 0) : K = exp (16.7 / 2.478) ∧ |K - 845| < 0.5 := by
  obtain ⟨e, a, b⟩ := k3 K h hK
  exact ⟨e, by rw [abs_lt]; constructor <;> linarith⟩
example := primer2_k3 (Kr (13.8 - 30.5) 2.478) (Real.exp_pos _) (k_je _ _ (by norm_num))
/-- pomozno -/
theorem ostanek (K x : ℝ) (a : 844.9 < K) (b : K < 845.1) (h0 : 0 < x) (h1 : x < 0.050) (h : (0.050 - x) * (0.050 - x) = K * (x * (0.95 + x))) : 3.11 * 10 ^ (-6 : ℤ) < x ∧ x < 3.12 * 10 ^ (-6 : ℤ) := by
  have k : 0 < K := by linarith
  have u : x < 3.12 * 10 ^ (-6 : ℤ) := by
    have m1 : 844.9 * (x * (0.95 + x)) < K * (x * (0.95 + x)) := by have : 0 < x * (0.95 + x) := by positivity
                                                                    gcongr
    norm_num at *; nlinarith
  refine ⟨?_, u⟩
  have m2 : K * (x * (0.95 + x)) < 845.1 * (x * (0.95 + x)) := by have : 0 < x * (0.95 + x) := by positivity
                                                                  gcongr
  norm_num at *; nlinarith
/-- Preostala glukoza (mmol/L) po obrazcu s privzetkom in kot natančna rešitev ravnotežja [G6P][ADP] = K′[glukoza][ATP]: privzetek je upravičen.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#primer2-ostanek
besedilo: »$$\dfrac{[\mathrm{G6P}][\mathrm{ADP}]}{K'_3[\mathrm{ATP}]} = \dfrac{0{,}050 \cdot 0{,}050}{845 \cdot 0{,}95} \approx 3{,}1 \cdot 10^{-6}\,\mathrm{mmol/L}.$$« -/
theorem primer2_ostanek (K x : ℝ) (hK : 0 < K) (h : dG (13.8 - 30.5) 2.478 K = 0) (h0 : 0 < x) (h1 : x < 0.050) (hx : (0.050 - x) * (0.050 - x) = K * (x * (0.95 + x))) : |0.050 * 0.050 / (845 * 0.95) - (3.1 * 10 ^ (-6 : ℤ) : ℝ)| < 0.05 * 10 ^ (-6 : ℤ) ∧ |x - 3.1 * 10 ^ (-6 : ℤ)| < 0.05 * 10 ^ (-6 : ℤ) := by
  obtain ⟨-, a, b⟩ := k3 K h hK
  obtain ⟨c, d⟩ := ostanek K x a b h0 h1 hx
  refine ⟨by rw [abs_lt]; norm_num, by rw [abs_lt]; constructor <;> norm_num at * <;> linarith⟩
/-- pomozno -/
theorem ostanek_je : ∃ x, 0 < x ∧ x < 0.050 ∧ (0.050 - x) * (0.050 - x) = Kr (13.8 - 30.5) 2.478 * (x * (0.95 + x)) := by
  have p : 0 < Kr (13.8 - 30.5) 2.478 := Real.exp_pos _
  obtain ⟨x, hx, e⟩ := intermediate_value_Ioo (show (0 : ℝ) ≤ 0.050 by norm_num) (f := fun x => Kr (13.8 - 30.5) 2.478 * (x * (0.95 + x)) - (0.050 - x) * (0.050 - x)) (by fun_prop) (show (0 : ℝ) ∈ Ioo _ _ from ⟨by norm_num, by simp only [sub_self, mul_zero, sub_zero]; positivity⟩)
  exact ⟨x, hx.1, hx.2, by simp only at e; linarith⟩
example : ∃ x : ℝ, |x - 3.1 * (10 : ℝ) ^ (-6 : ℤ)| < 0.05 * (10 : ℝ) ^ (-6 : ℤ) := by
  obtain ⟨x, h0, h1, h⟩ := ostanek_je
  exact ⟨x, (primer2_ostanek (Kr (13.8 - 30.5) 2.478) x (Real.exp_pos _) (k_je _ _ (by norm_num)) h0 h1 h).2⟩
/-- Delež preostale glukoze.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#primer2-delez
besedilo: »$$\dfrac{3{,}1 \cdot 10^{-6}}{0{,}050} = 6{,}2 \cdot 10^{-5},$$« -/
theorem primer2_delez (K x : ℝ) (hK : 0 < K) (h : dG (13.8 - 30.5) 2.478 K = 0) (h0 : 0 < x) (h1 : x < 0.050) (hx : (0.050 - x) * (0.050 - x) = K * (x * (0.95 + x))) : (3.1 * 10 ^ (-6 : ℤ) / 0.050 : ℝ) = 6.2 * 10 ^ (-5 : ℤ) ∧ |x / 0.050 - 6.2 * 10 ^ (-5 : ℤ)| < 0.05 * 10 ^ (-5 : ℤ) := by
  obtain ⟨-, a, b⟩ := k3 K h hK
  obtain ⟨c, d⟩ := ostanek K x a b h0 h1 hx
  refine ⟨by norm_num, by rw [abs_lt]; constructor <;> norm_num at * <;> linarith⟩
example : ∃ x : ℝ, |x / 0.050 - 6.2 * (10 : ℝ) ^ (-5 : ℤ)| < 0.05 * (10 : ℝ) ^ (-5 : ℤ) := by
  obtain ⟨x, h0, h1, h⟩ := ostanek_je
  exact ⟨x, (primer2_delez (Kr (13.8 - 30.5) 2.478) x (Real.exp_pos _) (k_je _ _ (by norm_num)) h0 h1 h).2⟩
/-- Odgovor: brez ATP se je pretvori manj kot pet milijonink, z ATP je ostane 0,006 %.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#primer2-odgovor
besedilo: »brez ATP glukoza praktično ne zreagira, z njim je ostane le okoli $0{,}006\,\%$« -/
theorem primer2_odgovor (K₁ K x : ℝ) (hK₁ : 0 < K₁) (h' : dG 13.8 2.478 K₁ = 0) (hK : 0 < K) (h : dG (13.8 - 30.5) 2.478 K = 0) (h0 : 0 < x) (h1 : x < 0.050) (hx : (0.050 - x) * (0.050 - x) = K * (x * (0.95 + x))) : K₁ * 10 ^ (-3 : ℤ) < 5 * 10 ^ (-6 : ℤ) ∧ |x / 0.050 * 100 - 0.006| < 0.0005 := by
  obtain ⟨-, a, b⟩ := k3 K h hK
  obtain ⟨c, d⟩ := ostanek K x a b h0 h1 hx
  obtain ⟨-, e, f⟩ := k1 K₁ h' hK₁
  refine ⟨by norm_num at *; linarith, by rw [abs_lt]; constructor <;> norm_num at * <;> linarith⟩
example : ∃ x : ℝ, |x / 0.050 * 100 - 0.006| < 0.0005 := by
  obtain ⟨x, h0, h1, h⟩ := ostanek_je
  exact ⟨x, (primer2_odgovor (Kr 13.8 2.478) (Kr (13.8 - 30.5) 2.478) x (Real.exp_pos _) (k_je _ _ (by norm_num)) (Real.exp_pos _) (k_je _ _ (by norm_num)) h0 h1 h).2⟩

/-! ## Primer 3: konj po dirki -/

/-- Obrazci: redoks, ravnotežna konstanta in Nernstova enačba.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#primer3-obrazci
besedilo: »$\Delta G^{\circ\prime} = -zF\,\Delta E^{\circ\prime} = -RT\ln K'$, $\quad E = E^{\circ\prime} + \dfrac{RT}{zF}\ln\dfrac{[\mathrm{NAD^+}]}{[\mathrm{NADH}]}$« -/
theorem primer3_obrazci (z RT Ea Ed g K E E0 o r : ℝ) (hz : 0 < z) (hR : 0 < RT) (hK : 0 < K) (ho : 0 < o) (hr : 0 < r) (hg : g = -(z * Fa * Ea) - -(z * Fa * Ed)) (h0 : dG g RT K = 0) (h : -(z * Fa * E) = dG (-(z * Fa * E0)) RT (r / o)) :
    g = -(z * Fa * (Ea - Ed)) ∧ g = -RT * log K ∧ E = E0 + RT / (z * Fa) * log (o / r) :=
  ⟨(povzetek_redoks z Fa Ea Ed g hz Fa0 hg).1, (Kr_g g RT K hR hK).1.1 h0, (nernst z RT E E0 o r hz ho hr h).1⟩
example := primer3_obrazci 2 2.478 0 0 0 1 0 0 1 1 two_pos (by norm_num) one_pos one_pos one_pos (by norm_num) (by simp [dG]) (by simp [dG])
/-- Piruvat je akceptor.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#primer3-de
besedilo: »$$\Delta E^{\circ\prime} = -0{,}19 - (-0{,}32) = 0{,}13\,\mathrm{V}.$$« -/
theorem primer3_de (Ea Ed : ℝ) (h1 : Ea = -0.19) (h2 : Ed = -0.32) : Ea - Ed = -0.19 - (-0.32) ∧ Ea - Ed = 0.13 ∧ Ed < Ea := by rw [h1, h2]; norm_num
example := primer3_de _ _ rfl rfl
/-- pomozno -/
theorem ldh {g : ℝ} (h : g = -(2 * Fa * (-0.19 - (-0.32)))) : g = -25.0861 := by rw [h]; unfold Fa; norm_num
/-- Standardna vrednost laktat-dehidrogenaze.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#primer3-dg
besedilo: »$$\Delta G^{\circ\prime} = -2 \cdot 96{,}485 \cdot 0{,}13 \approx -25{,}1\,\mathrm{kJ/mol}.$$« -/
theorem primer3_dg (g : ℝ) (h : g = -(2 * Fa * (-0.19 - (-0.32)))) : g = -2 * 96.485 * 0.13 ∧ |g - (-25.1)| < 0.05 := by rw [ldh h, abs_lt]; norm_num
example := primer3_dg _ rfl
/-- pomozno -/
theorem ldh_k {g K : ℝ} (h : g = -(2 * Fa * (-0.19 - (-0.32)))) (hK : 0 < K) (h0 : dG g 2.478 K = 0) : log K = 25.0861 / 2.478 ∧ 24900 < K ∧ K < 24950 := by
  have e := (Kr_g g 2.478 K (by norm_num) hK).2.1.1 ((Kr_g g 2.478 K (by norm_num) hK).1.1 h0)
  rw [ldh h] at e
  have k : K = exp (25.0861 / 2.478) := by rw [e]; unfold Kr; norm_num
  exact ⟨by rw [k, Real.log_exp], by rw [k]; exact eL⟩
/-- Ravnotežna konstanta.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#primer3-k
besedilo: »$\ln K' = 25{,}09/2{,}478 \approx 10{,}13$, torej $K' \approx 2{,}5 \cdot 10^{4}$.« -/
theorem primer3_k (g K : ℝ) (h : g = -(2 * Fa * (-0.19 - (-0.32)))) (hK : 0 < K) (h0 : dG g 2.478 K = 0) : |-g - 25.09| < 0.005 ∧ |25.09 / 2.478 - (10.13 : ℝ)| < 0.005 ∧ |log K - 10.13| < 0.01 ∧ |K - 2.5 * 10 ^ 4| < 0.05 * 10 ^ 4 := by
  obtain ⟨e, a, b⟩ := ldh_k h hK h0
  refine ⟨by rw [ldh h, abs_lt]; norm_num, by rw [abs_lt]; norm_num, by rw [e, abs_lt]; norm_num, by rw [abs_lt]; constructor <;> norm_num at * <;> linarith⟩
example := primer3_k _ (Kr (-(2 * Fa * (-0.19 - (-0.32)))) 2.478) rfl (Real.exp_pos _) (k_je _ _ (by norm_num))
/-- K′ iz stehiometrije reakcije (H⁺ je vštet): produkta laktat in NAD⁺, reaktanta piruvat in NADH; razmerje NAD⁺/NADH je K′, deljen z laktat/piruvat.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#primer3-ravnotezje
besedilo: »$$K' = \dfrac{[\text{laktat}]}{[\text{piruvat}]} \cdot \dfrac{[\mathrm{NAD^+}]}{[\mathrm{NADH}]}.$$« -/
theorem primer3_ravnotezje (l p n h K : ℝ) (hl : 0 < l) (hp : 0 < p) (hn : 0 < n) (hh : 0 < h) (hK : K = ∏ i, (![l, n, p, h] i) ^ (![(1 : ℝ), 1, -1, -1] i)) : K = l / p * (n / h) ∧ n / h = K / (l / p) := by
  have e : K = l / p * (n / h) := by rw [hK]; simp [Fin.prod_univ_succ, Real.rpow_neg_one]; field_simp
  exact ⟨e, by rw [e]; field_simp⟩
example := primer3_ravnotezje 10 1 5 1 _ (by norm_num) one_pos (by norm_num) one_pos rfl
/-- pomozno -/
theorem konj {g K x y : ℝ} (h : g = -(2 * Fa * (-0.19 - (-0.32)))) (hK : 0 < K) (h0 : dG g 2.478 K = 0) (hx : K = 10 * x) (hy : K = 50 * y) : 2490 < x ∧ x < 2495 ∧ 498 < y ∧ y < 499 ∧ x = 5 * y := by
  obtain ⟨-, a, b⟩ := ldh_k h hK h0
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> linarith
/-- Razmerji NAD⁺/NADH: z zaokroženo in s točno K′ (na 1 % natančno).
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#primer3-razmerji
besedilo: »Mirovanje: $2{,}5 \cdot 10^{4} : 10 = 2500$. Po teku: $2{,}5 \cdot 10^{4} : 50 = 500$« -/
theorem primer3_razmerji (g K x y : ℝ) (h : g = -(2 * Fa * (-0.19 - (-0.32)))) (hK : 0 < K) (h0 : dG g 2.478 K = 0) (hx : K = 10 * x) (hy : K = 50 * y) : (2.5 * 10 ^ 4 / 10 : ℝ) = 2500 ∧ (2.5 * 10 ^ 4 / 50 : ℝ) = 500 ∧ |x - 2500| < 25 ∧ |y - 500| < 5 := by
  obtain ⟨a, b, c, d, -⟩ := konj h hK h0 hx hy
  refine ⟨by norm_num, by norm_num, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith
/-- pomozno -/
noncomputable def Kl : ℝ := Kr (-(2 * Fa * (-0.19 - (-0.32)))) 2.478
/-- pomozno -/
theorem Kl_v : 0 < Kl ∧ dG (-(2 * Fa * (-0.19 - (-0.32)))) 2.478 Kl = 0 := ⟨Real.exp_pos _, k_je _ _ (by norm_num)⟩
example := primer3_razmerji _ Kl (Kl / 10) (Kl / 50) rfl Kl_v.1 Kl_v.2 (by ring) (by ring)
/-- pomozno -/
theorem konj_E {g K x y : ℝ} (h : g = -(2 * Fa * (-0.19 - (-0.32)))) (hK : 0 < K) (h0 : dG g 2.478 K = 0) (hx : K = 10 * x) (hy : K = 50 * y) : (-0.2197 < Er (-0.32) 2.478 2 x ∧ Er (-0.32) 2.478 2 x < -0.2194) ∧ -0.2404 < Er (-0.32) 2.478 2 y ∧ Er (-0.32) 2.478 2 y < -0.2400 := by
  obtain ⟨a, b, c, d, -⟩ := konj h hK h0 hx hy
  have x0 : 0 < x := by linarith
  have y0 : 0 < y := by linarith
  have e := (ldh_k h hK h0).1
  have e1 : log x = 25.0861 / 2.478 - log 10 := by rw [← e, hx, Real.log_mul (by norm_num) x0.ne']; ring
  have e2 : log y = 25.0861 / 2.478 - (log 500 - log 10) := by rw [← e, hy, Real.log_mul (by norm_num) y0.ne', show (500 : ℝ) = 50 * 10 by norm_num, Real.log_mul (by norm_num) (by norm_num)]; ring
  obtain ⟨p, q⟩ := ln10
  obtain ⟨r, s⟩ := l500
  rw [Er_v, Er_v, e1, e2]; refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> norm_num at * <;> linarith
/-- Potencial v mirovanju, z zaokroženim in s točnim razmerjem.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#primer3-mirovanje
besedilo: »$$E = -0{,}32 + \dfrac{2{,}478}{2 \cdot 96{,}485}\ln 2500 \approx -0{,}22\,\mathrm{V}.$$« -/
theorem primer3_mirovanje (g K x : ℝ) (h : g = -(2 * Fa * (-0.19 - (-0.32)))) (hK : 0 < K) (h0 : dG g 2.478 K = 0) (hx : K = 10 * x) : |-0.32 + 2.478 / (2 * 96.485) * log 2500 - (-0.22)| < 0.005 ∧ |Er (-0.32) 2.478 2 x - (-0.22)| < 0.005 := by
  obtain ⟨p, q⟩ := l2500
  obtain ⟨a, b⟩ := (konj_E h hK h0 hx (y := K / 50) (by ring)).1
  constructor <;> rw [abs_lt] <;> constructor <;> norm_num at * <;> linarith
example := primer3_mirovanje _ Kl (Kl / 10) rfl Kl_v.1 Kl_v.2 (by ring)
/-- Potencial po teku.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#primer3-po-teku
besedilo: »$$E = -0{,}32 + 0{,}01284 \cdot \ln 500 \approx -0{,}24\,\mathrm{V}.$$« -/
theorem primer3_po_teku (g K y : ℝ) (h : g = -(2 * Fa * (-0.19 - (-0.32)))) (hK : 0 < K) (h0 : dG g 2.478 K = 0) (hy : K = 50 * y) : |2.478 / (2 * 96.485) - (0.01284 : ℝ)| < 0.000005 ∧ |-0.32 + 0.01284 * log 500 - (-0.24)| < 0.005 ∧ |Er (-0.32) 2.478 2 y - (-0.24)| < 0.005 := by
  obtain ⟨p, q⟩ := l500
  obtain ⟨a, b⟩ := (konj_E h hK h0 (x := K / 10) (by ring) hy).2
  refine ⟨by rw [abs_lt]; norm_num, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num at * <;> linarith
example := primer3_po_teku _ Kl (Kl / 50) rfl Kl_v.1 Kl_v.2 (by ring)
/-- Preizkus: potenciala parov piruvat/laktat (razmerje oks/red je 1/10) in NAD⁺/NADH sta v ravnotežju natanko enaka.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#primer3-preizkus
besedilo: »$$-0{,}19 - 0{,}01284 \cdot \ln 10 \approx -0{,}22\,\mathrm{V}.$$« -/
theorem primer3_preizkus (g K x : ℝ) (h : g = -(2 * Fa * (-0.19 - (-0.32)))) (hK : 0 < K) (h0 : dG g 2.478 K = 0) (hx : K = 10 * x) : |-0.19 - 0.01284 * log 10 - (-0.22)| < 0.005 ∧ Er (-0.19) 2.478 2 (1 / 10) = Er (-0.32) 2.478 2 x := by
  obtain ⟨p, q⟩ := ln10
  have x0 : 0 < x := by linarith
  have e := (ldh_k h hK h0).1
  have e1 : log x = 25.0861 / 2.478 - log 10 := by rw [← e, hx, Real.log_mul (by norm_num) x0.ne']; ring
  refine ⟨by rw [abs_lt]; constructor <;> linarith, ?_⟩
  rw [Er_v, Er_v, e1, one_div, Real.log_inv]; generalize log 10 = u; norm_num; ring
example := primer3_preizkus _ Kl (Kl / 10) rfl Kl_v.1 Kl_v.2 (by ring)
/-- Odgovor.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#primer3-odgovor
besedilo: »$\Delta G^{\circ\prime} \approx -25\,\mathrm{kJ/mol}$, $K' \approx 2{,}5 \cdot 10^{4}$. Razmerje $\mathrm{NAD^+/NADH}$ pade s približno $2500$ na $500$, potencial z $-0{,}22$ na $-0{,}24\,\mathrm{V}$. Citosol je po teku petkrat bolj reduciran« -/
theorem primer3_odgovor (g K x y : ℝ) (h : g = -(2 * Fa * (-0.19 - (-0.32)))) (hK : 0 < K) (h0 : dG g 2.478 K = 0) (hx : K = 10 * x) (hy : K = 50 * y) : |g - (-25)| < 0.5 ∧ |K - 2.5 * 10 ^ 4| < 0.05 * 10 ^ 4 ∧ |x - 2500| < 25 ∧ |y - 500| < 5 ∧
    |Er (-0.32) 2.478 2 x - (-0.22)| < 0.005 ∧ |Er (-0.32) 2.478 2 y - (-0.24)| < 0.005 ∧ 1 / y = 5 * (1 / x) := by
  have a := primer3_razmerji g K x y h hK h0 hx hy
  have f := (konj h hK h0 hx hy).2.2.2.2
  have y0 : 0 < y := by linarith
  exact ⟨by rw [ldh h, abs_lt]; norm_num, (primer3_k g K h hK h0).2.2.2, a.2.2.1, a.2.2.2, (primer3_mirovanje g K x h hK h0 hx).2, (primer3_po_teku g K y h hK h0 hy).2.2, by rw [f]; field_simp⟩
example := primer3_odgovor _ Kl (Kl / 10) (Kl / 50) rfl Kl_v.1 Kl_v.2 (by ring) (by ring)
/-- Z izmerjeno K′ = 9000 je razmerje 900; razlika ustreza 0,013 V; petkratni padec je neodvisen od K′.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#primer3-obcutljivost
besedilo: »iz neposredno izmerjene $K' \approx 9 \cdot 10^{3}$ dobimo za mirovanje okoli $900$. Razlika ustreza vsega $0{,}013\,\mathrm{V}$ v $\Delta E^{\circ\prime}$. Petkratni padec je neodvisen od izbire $K'$« -/
theorem primer3_obcutljivost (g K dE x y : ℝ) (h : g = -(2 * Fa * (-0.19 - (-0.32)))) (hK : 0 < K) (h0 : dG g 2.478 K = 0) (hE : dG (-(2 * Fa * dE)) 2.478 9000 = 0) (hx : 9000 = 10 * x) (hy : 9000 = 50 * y) : x = 900 ∧ |0.13 - dE - 0.013| < 0.0005 ∧ x / y = 5 ∧ ∀ k : ℝ, 0 < k → k / 10 / (k / 50) = 5 := by
  have e := (ldh_k h hK h0).1
  have l9 := l9000
  have d : dE = 2.478 / 192.97 * log 9000 := by unfold dG Fa at hE; norm_num at *; linarith
  refine ⟨by linarith, ?_, by rw [show x = 900 by linarith, show y = 180 by linarith]; norm_num, fun k hk => by field_simp; norm_num⟩
  rw [d, abs_lt]; constructor <;> norm_num at * <;> linarith
example := primer3_obcutljivost _ Kl (2.478 / 192.97 * log 9000) 900 180 rfl Kl_v.1 Kl_v.2 (by unfold dG Fa; ring) (by norm_num) (by norm_num)

/-! ## Primer 4: mišica v magnetu -/

/-- Ravnotežje kreatin-kinaze, rešeno po ADP.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#primer4-obrazec
besedilo: »$K' = \dfrac{[\mathrm{Cr}][\mathrm{ATP}]}{[\mathrm{PCr}][\mathrm{ADP}]}$, $\quad [\mathrm{ADP}] = \dfrac{[\mathrm{Cr}][\mathrm{ATP}]}{[\mathrm{PCr}]\,K'}$« -/
theorem primer4_obrazec (cr' atp' pcr' adp' K : ℝ) (h1 : 0 < cr') (h2 : 0 < atp') (h3 : 0 < pcr') (h4 : 0 < adp') (hK : K = ∏ i, (![cr', atp', pcr', adp'] i) ^ (![(1 : ℝ), 1, -1, -1] i)) : K = cr' * atp' / (pcr' * adp') ∧ adp' = cr' * atp' / (pcr' * K) := by
  have e : K = cr' * atp' / (pcr' * adp') := by rw [hK]; simp [Fin.prod_univ_succ, Real.rpow_neg_one]; field_simp
  exact ⟨e, by rw [e]; field_simp⟩
example := primer4_obrazec 9 8.2 33 0.014 _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl
/-- pomozno -/
theorem ck {K : ℝ} (hK : 0 < K) (h : dG (-12.6) 2.478 K = 0) : K = exp (12.6 / 2.478) ∧ 161.5 < K ∧ K < 161.6 := by
  have e : K = exp (12.6 / 2.478) := by
    rw [(Kr_g _ _ K (by norm_num) hK).2.1.1 ((Kr_g _ _ K (by norm_num) hK).1.1 h)]; unfold Kr; norm_num
  exact ⟨e, by rw [e]; exact eC⟩
/-- Ravnotežna konstanta kreatin-kinaze.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#primer4-k
besedilo: »$K' = e^{12{,}6/2{,}478} \approx 162$« -/
theorem primer4_k (K : ℝ) (hK : 0 < K) (h : dG (-12.6) 2.478 K = 0) : K = exp (12.6 / 2.478) ∧ |K - 162| < 0.5 := by
  obtain ⟨e, a, b⟩ := ck hK h
  exact ⟨e, by rw [abs_lt]; constructor <;> linarith⟩
example := primer4_k (Kr (-12.6) 2.478) (Real.exp_pos _) (k_je _ _ (by norm_num))
/-- pomozno -/
theorem adp_v {K a b : ℝ} (hK : 0 < K) (h : dG (-12.6) 2.478 K = 0) (ha : K = 9 * 8.2 / (33 * a)) (hb : K = 25 * 8.2 / (17 * b)) (a0 : 0 < a) (b0 : 0 < b) : (0.0138 < a ∧ a < 0.01385) ∧ 0.0746 < b ∧ b < 0.0747 := by
  obtain ⟨-, p, q⟩ := ck hK h
  have e : a = 9 * 8.2 / (33 * K) := by rw [ha]; field_simp
  have f : b = 25 * 8.2 / (17 * K) := by rw [hb]; field_simp
  rw [e, f, lt_div_iff₀ (by positivity), div_lt_iff₀ (by positivity), lt_div_iff₀ (by positivity), div_lt_iff₀ (by positivity)]; refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> norm_num at * <;> linarith
/-- pomozno -/
noncomputable def Kc : ℝ := Kr (-12.6) 2.478
/-- pomozno -/
theorem Kc_v : 0 < Kc ∧ dG (-12.6) 2.478 Kc = 0 ∧ Kc = 9 * 8.2 / (33 * (9 * 8.2 / (33 * Kc))) ∧ Kc = 25 * 8.2 / (17 * (25 * 8.2 / (17 * Kc))) ∧ 0 < 9 * 8.2 / (33 * Kc) ∧ 0 < 25 * 8.2 / (17 * Kc) := by
  have p : 0 < Kc := Real.exp_pos _
  exact ⟨p, k_je _ _ (by norm_num), by field_simp, by field_simp, by positivity, by positivity⟩
/-- ADP v mirovanju (mmol/L).
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#primer4-mirovanje
besedilo: »$$[\mathrm{ADP}] = \dfrac{9 \cdot 8{,}2}{33 \cdot 162} \approx 0{,}014\,\mathrm{mmol/L}.$$« -/
theorem primer4_mirovanje (K a : ℝ) (hK : 0 < K) (h : dG (-12.6) 2.478 K = 0) (a0 : 0 < a) (ha : K = 9 * 8.2 / (33 * a)) : |9 * 8.2 / (33 * 162) - (0.014 : ℝ)| < 0.0005 ∧ |a - 0.014| < 0.0005 := by
  have p := (adp_v hK h ha (b := 25 * 8.2 / (17 * K)) (by field_simp) a0 (by positivity)).1
  exact ⟨by rw [abs_lt]; norm_num, by rw [abs_lt]; constructor <;> linarith [p.1, p.2]⟩
example := primer4_mirovanje Kc _ Kc_v.1 Kc_v.2.1 Kc_v.2.2.2.2.1 Kc_v.2.2.1
/-- ADP po naporu: z zaokroženo K′ = 162 je 0,074; z nezaokroženo 0,0747.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#primer4-napor
besedilo: »$$[\mathrm{ADP}] = \dfrac{25 \cdot 8{,}2}{17 \cdot 162} \approx 0{,}074\,\mathrm{mmol/L},$$« -/
theorem primer4_napor (K b : ℝ) (hK : 0 < K) (h : dG (-12.6) 2.478 K = 0) (b0 : 0 < b) (hb : K = 25 * 8.2 / (17 * b)) : |25 * 8.2 / (17 * 162) - (0.074 : ℝ)| < 0.0005 ∧ |b - 0.074| < 0.001 := by
  have p := (adp_v hK h (a := 9 * 8.2 / (33 * K)) (by field_simp) hb (by positivity) b0).2
  exact ⟨by rw [abs_lt]; norm_num, by rw [abs_lt]; constructor <;> linarith [p.1, p.2]⟩
example := primer4_napor Kc _ Kc_v.1 Kc_v.2.1 Kc_v.2.2.2.2.2 Kc_v.2.2.2.1
/-- Rast ADP je približno petkratna; ATP se zmanjša, kolikor ADP zraste (vsota ATP + ADP je stalna); izginuli fosfokreatin je enak nastalemu fosfatu.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#primer4-razlaga
besedilo: »približno petkrat več. ATP se je spremenil le za okoli $0{,}06\,\mathrm{mmol/L}$, kar je pod natančnostjo meritve. Porabljeni ATP se je sproti obnavljal: del v presnovi goriv, del iz fosfokreatina, ki stoji na lestvici višje. Fosfokreatina je izginilo $16\,\mathrm{mmol/L}$ in prav toliko je zraslo fosfata: s $4$ na $20$« -/
theorem primer4_razlaga (K a b t t' : ℝ) (hK : 0 < K) (h : dG (-12.6) 2.478 K = 0) (a0 : 0 < a) (b0 : 0 < b) (ha : K = 9 * 8.2 / (33 * a)) (hb : K = 25 * 8.2 / (17 * b)) (ht : t + a = t' + b) : |b / a - 5| < 0.5 ∧ |t - t' - 0.06| < 0.005 ∧ (33 - 17 : ℝ) = 16 ∧ (20 - 4 : ℝ) = 16 := by
  obtain ⟨⟨p, q⟩, r, s⟩ := adp_v hK h ha hb a0 b0
  refine ⟨?_, by rw [show t - t' = b - a by linarith, abs_lt]; constructor <;> linarith, by norm_num, by norm_num⟩
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ a0, div_lt_iff₀ a0]; constructor <;> linarith
example := primer4_razlaga Kc _ _ (25 * 8.2 / (17 * Kc)) (9 * 8.2 / (33 * Kc)) Kc_v.1 Kc_v.2.1 Kc_v.2.2.2.2.1 Kc_v.2.2.2.2.2 Kc_v.2.2.1 Kc_v.2.2.2.1 (by ring)

/-! ## Naloga 1: srčna mišica -/

/-- RT za 310 K.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#naloga1-rt
besedilo: »$RT = 2{,}577\,\mathrm{kJ/mol}$« -/
theorem naloga1_rt (RT : ℝ) (h : RT = 8.314 * 310 / 1000) : |RT - 2.577| < 0.0005 := by rw [h, abs_lt]; norm_num
example := naloga1_rt _ rfl
/-- Q zdrave celice.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#naloga1-q
besedilo: »$$Q = \dfrac{0{,}05 \cdot 10^{-3} \cdot 1 \cdot 10^{-3}}{10 \cdot 10^{-3}} = 5 \cdot 10^{-6},$$« -/
theorem naloga1_q (Q : ℝ) (h : Q = 0.05 * 10 ^ (-3 : ℤ) * (1 * 10 ^ (-3 : ℤ)) / (10 * 10 ^ (-3 : ℤ))) : Q = 5 * 10 ^ (-6 : ℤ) := by rw [h]; norm_num
example := naloga1_q _ rfl
/-- ΔG zdrave celice.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#naloga1-dg
besedilo: »$$\Delta G = -30{,}5 - 2{,}577 \cdot 12{,}21 \approx -62{,}0\,\mathrm{kJ/mol}.$$« -/
theorem naloga1_dg (Q D : ℝ) (hQ : Q = Qh 10 0.05 1) (hD : D = dG (-30.5) 2.577 Q) : |log Q - (-12.21)| < 0.005 ∧ |-30.5 - 2.577 * 12.21 - (-62.0 : ℝ)| < 0.05 ∧ |D - (-62.0)| < 0.05 := by
  have a := lC
  obtain ⟨b, c⟩ := atp_v.2.2.1
  rw [hD, hQ]; refine ⟨by rw [Qh_v.2.2.1, abs_lt]; constructor <;> linarith, by rw [abs_lt]; norm_num, by rw [abs_lt]; constructor <;> linarith⟩
example := naloga1_dg _ _ rfl rfl
/-- Q brez pretoka.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#naloga1-q2
besedilo: »$$Q = \dfrac{0{,}20 \cdot 10^{-3} \cdot 15 \cdot 10^{-3}}{5 \cdot 10^{-3}} = 6 \cdot 10^{-4},$$« -/
theorem naloga1_q2 (Q : ℝ) (h : Q = 0.20 * 10 ^ (-3 : ℤ) * (15 * 10 ^ (-3 : ℤ)) / (5 * 10 ^ (-3 : ℤ))) : Q = 6 * 10 ^ (-4 : ℤ) := by rw [h]; norm_num
example := naloga1_q2 _ rfl
/-- ln Q in ΔG brez pretoka.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#naloga1-dg2
besedilo: »$\ln Q \approx -7{,}42$, $\Delta G \approx -49{,}6\,\mathrm{kJ/mol}$.« -/
theorem naloga1_dg2 (Q D : ℝ) (hQ : Q = Qh 5 0.20 15) (hD : D = dG (-30.5) 2.577 Q) : |log Q - (-7.42)| < 0.005 ∧ |D - (-49.6)| < 0.05 := by
  have a := lD
  obtain ⟨b, c⟩ := atp_v.2.2.2
  rw [hD, hQ]; exact ⟨by rw [Qh_v.2.2.2, abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith⟩
example := naloga1_dg2 _ _ rfl rfl
/-- Največji logaritem razmerja, pri katerem skupna sprememba ni pozitivna; pri njem je vsota nič.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#naloga1-meja
besedilo: »$$\ln(c_2/c_1)_\text{max} = \dfrac{-\Delta G_\text{ATP}}{2RT}.$$« -/
theorem naloga1_meja (RT g c₂ : ℝ) (hR : 0 < RT) (h2 : 0 < c₂) : IsGreatest {y | ∃ c₁, 0 < c₁ ∧ y = log (c₂ / c₁) ∧ 2 * (RT * log (c₂ / c₁)) + g ≤ 0} (-g / (2 * RT)) ∧ 2 * (RT * (-g / (2 * RT))) + g = 0 := by
  have z : 2 * (RT * (-g / (2 * RT))) + g = 0 := by field_simp; ring
  refine ⟨⟨⟨c₂ / exp (-g / (2 * RT)), by positivity, ?_, ?_⟩, ?_⟩, z⟩
  · rw [div_div_cancel₀ h2.ne', Real.log_exp]
  · rw [div_div_cancel₀ h2.ne', Real.log_exp, z]
  · rintro y ⟨c₁, -, rfl, h⟩
    rw [le_div_iff₀ (by positivity)]; linarith
example := naloga1_meja 2.577 (-50) 1 (by norm_num) one_pos
/-- pomozno -/
theorem razmerji {x y : ℝ} (hx : 0 < x) (hy : 0 < y) (h1 : 2 * (2.577 * log x) + dG (-30.5) 2.577 (Qh 10 0.05 1) = 0) (h2 : 2 * (2.577 * log y) + dG (-30.5) 2.577 (Qh 5 0.20 15) = 0) :
    (12.0205 < log x ∧ log x < 12.021) ∧ (9.6268 < log y ∧ log y < 9.6273) ∧ (165000 < x ∧ x < 175000) ∧ 15100 < y ∧ y < 15200 := by
  obtain ⟨-, -, ⟨a, b⟩, c, d⟩ := atp_v
  have a1 : 12.0205 < log x := by linarith
  have a2 : log x < 12.021 := by linarith
  have b1 : 9.6268 < log y := by linarith
  have b2 : log y < 9.6273 := by linarith
  refine ⟨⟨a1, a2⟩, ⟨b1, b2⟩, ⟨?_, ?_⟩, ?_, ?_⟩
  · exact (Real.log_lt_log_iff (by norm_num) hx).1 (by linarith [x1.2])
  · exact (Real.log_lt_log_iff hx (by norm_num)).1 (by linarith [x2.1])
  · exact (Real.log_lt_log_iff (by norm_num) hy).1 (by linarith [x3.2])
  · exact (Real.log_lt_log_iff hy (by norm_num)).1 (by linarith [x4.1])
/-- pomozno -/
theorem raz_je (g : ℝ) : 0 < exp (-g / (2 * 2.577)) ∧ 2 * (2.577 * log (exp (-g / (2 * 2.577)))) + g = 0 := ⟨Real.exp_pos _, by rw [Real.log_exp]; field_simp; ring⟩
/-- pomozno -/
theorem polovicni {x y : ℝ} (hx : 0 < x) (h1 : 2 * (2.577 * log x) + dG (-30.5) 2.577 (Qh 10 0.05 1) = 0) (hy : 0 < y) (h2 : 2 * (2.577 * log y) + dG (-30.5) 2.577 (Qh 5 0.20 15) = 0) : |61.96 / 5.155 - (12.02 : ℝ)| < 0.005 ∧ |log x - 12.02| < 0.005 ∧ |49.62 / 5.155 - (9.63 : ℝ)| < 0.005 ∧ |log y - 9.63| < 0.005 := by
  obtain ⟨⟨a, b⟩, ⟨c, d⟩, -⟩ := razmerji hx hy h1 h2
  refine ⟨by rw [abs_lt]; norm_num, ?_, by rw [abs_lt]; norm_num, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith
/-- Zdrava celica: logaritem največjega razmerja.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#naloga1-zdrava
besedilo: »$$\dfrac{61{,}96}{5{,}155} \approx 12{,}02,$$« -/
theorem naloga1_zdrava (x : ℝ) (hx : 0 < x) (h : 2 * (2.577 * log x) + dG (-30.5) 2.577 (Qh 10 0.05 1) = 0) : |61.96 / 5.155 - (12.02 : ℝ)| < 0.005 ∧ |log x - 12.02| < 0.005 := by
  have := polovicni hx h (raz_je (dG (-30.5) 2.577 (Qh 5 0.20 15))).1 (raz_je _).2
  exact ⟨this.1, this.2.1⟩
example := naloga1_zdrava _ ((raz_je (dG (-30.5) 2.577 (Qh 10 0.05 1))).1) ((raz_je _).2)
/-- Razmerje in najnižja koncentracija c₁ v µmol/L (c₂ = 1 mmol/L = 1000 µmol/L).
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#naloga1-zdrava-c
besedilo: »razmerje $\approx 1{,}7 \cdot 10^{5}$, najnižje $c_1 \approx 0{,}006\,\mathrm{\mu mol/L}$.« -/
theorem naloga1_zdrava_c (x c₁ : ℝ) (hx : 0 < x) (h : 2 * (2.577 * log x) + dG (-30.5) 2.577 (Qh 10 0.05 1) = 0) (hc : x = 1000 / c₁) : |x - 1.7 * 10 ^ 5| < 0.05 * 10 ^ 5 ∧ |c₁ - 0.006| < 0.0005 := by
  obtain ⟨-, -, ⟨a, b⟩, -⟩ := razmerji hx (raz_je (dG (-30.5) 2.577 (Qh 5 0.20 15))).1 h (raz_je _).2
  have e : c₁ = 1000 / x := by rw [hc, div_div_cancel₀ (by norm_num)]
  refine ⟨by rw [abs_lt]; constructor <;> norm_num at * <;> linarith, ?_⟩
  rw [e, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hx, div_lt_iff₀ hx]; constructor <;> linarith
example := naloga1_zdrava_c _ _ ((raz_je (dG (-30.5) 2.577 (Qh 10 0.05 1))).1) ((raz_je _).2) (div_div_cancel₀ (by norm_num)).symm
/-- Brez pretoka: logaritem razmerja.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#naloga1-brez
besedilo: »$$\dfrac{49{,}62}{5{,}155} \approx 9{,}63,$$« -/
theorem naloga1_brez (y : ℝ) (hy : 0 < y) (h : 2 * (2.577 * log y) + dG (-30.5) 2.577 (Qh 5 0.20 15) = 0) : |49.62 / 5.155 - (9.63 : ℝ)| < 0.005 ∧ |log y - 9.63| < 0.005 := by
  have := polovicni (raz_je (dG (-30.5) 2.577 (Qh 10 0.05 1))).1 (raz_je _).2 hy h
  exact this.2.2
example := naloga1_brez _ ((raz_je (dG (-30.5) 2.577 (Qh 5 0.20 15))).1) ((raz_je _).2)
/-- Brez pretoka: razmerje in najnižja koncentracija.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#naloga1-brez-c
besedilo: »razmerje $\approx 1{,}5 \cdot 10^{4}$, najnižje $c_1 \approx 0{,}066\,\mathrm{\mu mol/L}$.« -/
theorem naloga1_brez_c (y c₁ : ℝ) (hy : 0 < y) (h : 2 * (2.577 * log y) + dG (-30.5) 2.577 (Qh 5 0.20 15) = 0) (hc : y = 1000 / c₁) : |y - 1.5 * 10 ^ 4| < 0.05 * 10 ^ 4 ∧ |c₁ - 0.066| < 0.0005 := by
  obtain ⟨-, -, -, a, b⟩ := razmerji (raz_je (dG (-30.5) 2.577 (Qh 10 0.05 1))).1 hy (raz_je _).2 h
  have e : c₁ = 1000 / y := by rw [hc, div_div_cancel₀ (by norm_num)]
  refine ⟨by rw [abs_lt]; constructor <;> norm_num at * <;> linarith, ?_⟩
  rw [e, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hy, div_lt_iff₀ hy]; constructor <;> linarith
example := naloga1_brez_c _ _ ((raz_je (dG (-30.5) 2.577 (Qh 5 0.20 15))).1) ((raz_je _).2) (div_div_cancel₀ (by norm_num)).symm
/-- Potrebno delo za 0,1 µmol/L.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#naloga1-potrebno
besedilo: »Za $0{,}1\,\mathrm{\mu mol/L}$ je potrebno razmerje $10^{4}$, torej $2 \cdot 2{,}577 \cdot \ln 10^{4} \approx 47{,}5\,\mathrm{kJ}$ na mol ATP.« -/
theorem naloga1_potrebno (c₁ c₂ w : ℝ) (h1 : c₁ = 0.1 * 10 ^ (-6 : ℤ)) (h2 : c₂ = 1 * 10 ^ (-3 : ℤ)) (hw : w = 2 * (2.577 * log (c₂ / c₁))) : c₂ / c₁ = 10 ^ 4 ∧ |w - 47.5| < 0.05 := by
  have e : c₂ / c₁ = 10000 := by rw [h1, h2]; norm_num
  obtain ⟨a, b⟩ := ln10
  rw [hw, e, l1000.2.2]; exact ⟨by norm_num, by rw [abs_lt]; constructor <;> linarith⟩
example := naloga1_potrebno _ _ _ rfl rfl rfl
/-- Rezerva v obeh stanjih; polovica ATP je še v celici.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#naloga1-odgovor
besedilo: »na voljo je $62{,}0$ oziroma $49{,}6\,\mathrm{kJ/mol}$. V zdravem srcu je rezerve okoli $14{,}5\,\mathrm{kJ/mol}$, brez kisika le še okoli $2$. Polovica ATP je še v celici« -/
theorem naloga1_odgovor (z b w : ℝ) (hz : z = -dG (-30.5) 2.577 (Qh 10 0.05 1)) (hb : b = -dG (-30.5) 2.577 (Qh 5 0.20 15)) (hw : w = 2 * (2.577 * log 10000)) : |z - 62.0| < 0.05 ∧ |b - 49.6| < 0.05 ∧ |z - w - 14.5| < 0.05 ∧ |b - w - 2| < 0.5 ∧ (5 / 10 : ℝ) = 1 / 2 := by
  obtain ⟨-, -, ⟨a, a'⟩, c, d⟩ := atp_v
  obtain ⟨p, q⟩ := ln10
  rw [hw, hz, hb, l1000.2.2]
  refine ⟨?_, ?_, ?_, ?_, by norm_num⟩ <;> rw [abs_lt] <;> constructor <;> linarith
example := naloga1_odgovor _ _ _ rfl rfl rfl

/-! ## Naloga 3: blato v jezeru -/

/-- Naboj v polreakciji NAD⁺ + H⁺ + z e⁻ → NADH se ujema natanko pri z = 2.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#naloga3-z
besedilo: »Vsak NADH odda dva elektrona, $z = 2$.« -/
theorem naloga3_z (z : ℤ) : (1 : ℤ) + 1 + z * (-1) = 0 ↔ z = 2 := by omega
/-- pomozno -/
theorem akceptor (Ea g : ℝ) (h : g = -(2 * Fa * Ea) - -(2 * Fa * (-0.32))) : g = -(2 * 96.485 * (Ea + 0.32)) := by rw [h]; unfold Fa; ring
/-- Kisik: razlika potencialov.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#naloga3-kisik-e
besedilo: »$\Delta E^{\circ\prime} = 0{,}815 + 0{,}32 = 1{,}135\,\mathrm{V}$,« -/
theorem naloga3_kisik_e (Ea Ed : ℝ) (h1 : Ea = 0.815) (h2 : Ed = -0.32) : Ea - Ed = 0.815 + 0.32 ∧ Ea - Ed = 1.135 := by rw [h1, h2]; norm_num
example := naloga3_kisik_e _ _ rfl rfl
/-- Kisik.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#naloga3-kisik
besedilo: »$$\Delta G^{\circ\prime} = -2 \cdot 96{,}485 \cdot 1{,}135 \approx -219\,\mathrm{kJ/mol}.$$« -/
theorem naloga3_kisik (g : ℝ) (h : g = -(2 * Fa * 0.815) - -(2 * Fa * (-0.32))) : g = -2 * 96.485 * 1.135 ∧ |g - (-219)| < 0.5 := by rw [akceptor _ g h, abs_lt]; norm_num
example := naloga3_kisik _ rfl
/-- Nitrat: razlika potencialov.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#naloga3-nitrat-e
besedilo: »$\Delta E^{\circ\prime} = 0{,}42 + 0{,}32 = 0{,}74\,\mathrm{V}$,« -/
theorem naloga3_nitrat_e (Ea Ed : ℝ) (h1 : Ea = 0.42) (h2 : Ed = -0.32) : Ea - Ed = 0.42 + 0.32 ∧ Ea - Ed = 0.74 := by rw [h1, h2]; norm_num
example := naloga3_nitrat_e _ _ rfl rfl
/-- Nitrat.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#naloga3-nitrat
besedilo: »$$\Delta G^{\circ\prime} = -2 \cdot 96{,}485 \cdot 0{,}74 \approx -143\,\mathrm{kJ/mol}.$$« -/
theorem naloga3_nitrat (g : ℝ) (h : g = -(2 * Fa * 0.42) - -(2 * Fa * (-0.32))) : g = -2 * 96.485 * 0.74 ∧ |g - (-143)| < 0.5 := by rw [akceptor _ g h, abs_lt]; norm_num
example := naloga3_nitrat _ rfl
/-- Sulfat: razlika potencialov.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#naloga3-sulfat-e
besedilo: »$\Delta E^{\circ\prime} = -0{,}22 + 0{,}32 = 0{,}10\,\mathrm{V}$,« -/
theorem naloga3_sulfat_e (Ea Ed : ℝ) (h1 : Ea = -0.22) (h2 : Ed = -0.32) : Ea - Ed = -0.22 + 0.32 ∧ Ea - Ed = 0.10 := by rw [h1, h2]; norm_num
example := naloga3_sulfat_e _ _ rfl rfl
/-- Sulfat.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#naloga3-sulfat
besedilo: »$$\Delta G^{\circ\prime} = -2 \cdot 96{,}485 \cdot 0{,}10 \approx -19{,}3\,\mathrm{kJ/mol}.$$« -/
theorem naloga3_sulfat (g : ℝ) (h : g = -(2 * Fa * (-0.22)) - -(2 * Fa * (-0.32))) : g = -2 * 96.485 * 0.10 ∧ |g - (-19.3)| < 0.05 := by rw [akceptor _ g h, abs_lt]; norm_num
example := naloga3_sulfat _ rfl
/-- Zgornja meja za ATP pri 50 kJ/mol; pri sulfatu manj kot en ATP.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#naloga3-atp
besedilo: »Zgornja meja za ATP: $219/50 \approx 4{,}4$; $143/50 \approx 2{,}9$; $19{,}3/50 \approx 0{,}4$ mola na mol NADH. Pri sulfatu en NADH ne plača niti enega ATP« -/
theorem naloga3_atp (n₁ n₂ n₃ : ℝ) (h1 : n₁ * 50 = 2 * 96.485 * 1.135) (h2 : n₂ * 50 = 2 * 96.485 * 0.74) (h3 : n₃ * 50 = 2 * 96.485 * 0.10) : |219 / 50 - (4.4 : ℝ)| < 0.05 ∧ |143 / 50 - (2.9 : ℝ)| < 0.05 ∧ |19.3 / 50 - (0.4 : ℝ)| < 0.05 ∧
    |n₁ - 4.4| < 0.05 ∧ |n₂ - 2.9| < 0.05 ∧ |n₃ - 0.4| < 0.05 ∧ n₃ < 1 := by
  rw [show n₁ = 4.380419 by norm_num at *; linarith, show n₂ = 2.855956 by norm_num at *; linarith, show n₃ = 0.38594 by norm_num at *; linarith]
  simp only [abs_lt]; norm_num
example := naloga3_atp 4.380419 2.855956 0.38594 (by norm_num) (by norm_num) (by norm_num)

/-! ## Korak za korakom: obnavljanje ATP s PEP -/

/-- Seštevek z obrnjeno hidrolizo ATP.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#pep-vsota
besedilo: »$$-61{,}9 + 30{,}5 = -31{,}4\,\mathrm{kJ/mol}.$$« -/
theorem pep_vsota (μ : Sn → ℝ) (h1 : Gr μ (rx [pep, voda] [pir, fosf]) = -61.9) (h2 : Gr μ (rx [atp, voda] [adp, fosf]) = -30.5) : Gr μ (rx [pep, adp] [pir, atp]) = -61.9 + 30.5 ∧ (-61.9 + 30.5 : ℝ) = -31.4 := by rw [(piruvat_kinaza μ h1 h2).2]; norm_num
example := pep_vsota μz μz_v.2.2.1 μz_v.2.1
/-- pomozno -/
theorem pk {K : ℝ} (hK : 0 < K) (h : dG (-31.4) 2.478 K = 0) : K = exp (31.4 / 2.478) ∧ 318000 < K ∧ K < 319000 := by
  have e : K = exp (31.4 / 2.478) := by
    rw [(Kr_g _ _ K (by norm_num) hK).2.1.1 ((Kr_g _ _ K (by norm_num) hK).1.1 h)]; unfold Kr; norm_num
  exact ⟨e, by rw [e]; exact eV⟩
/-- Ravnotežna konstanta.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#pep-k
besedilo: »$K' = e^{31{,}4/2{,}478} \approx 3 \cdot 10^{5}$« -/
theorem pep_k (K : ℝ) (hK : 0 < K) (h : dG (-31.4) 2.478 K = 0) : K = exp (31.4 / 2.478) ∧ |K - 3 * 10 ^ 5| < 0.5 * 10 ^ 5 := by
  obtain ⟨e, a, b⟩ := pk hK h
  exact ⟨e, by rw [abs_lt]; constructor <;> norm_num at * <;> linarith⟩
example := pep_k (Kr (-31.4) 2.478) (Real.exp_pos _) (k_je _ _ (by norm_num))
/-- Q iz danih razmerij.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#pep-q
besedilo: »V reaktorju je razmerje piruvat/PEP $10$ in ATP/ADP $100$, zato je $Q = 1000$.« -/
theorem pep_q (py pe t d Q : ℝ) (hp : py / pe = 10) (ht : t / d = 100) (hQ : Q = py * t / (pe * d)) : Q = 1000 := by rw [hQ, mul_div_mul_comm, hp, ht]; norm_num
example := pep_q 10 1 100 1 _ (by norm_num) (by norm_num) rfl
/-- pomozno -/
theorem ln_tisoc : 17.117 < 2.478 * log 1000 ∧ 2.478 * log 1000 < 17.118 := by
  obtain ⟨a, b⟩ := ln10
  rw [l1000.1]; constructor <;> linarith
/-- Popravek zaradi koncentracij.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#pep-popravek
besedilo: »$$RT\ln Q = 2{,}478 \cdot \ln 1000 \approx 17{,}1\,\mathrm{kJ/mol}.$$« -/
theorem pep_popravek (Q : ℝ) (h : Q = 1000) : |2.478 * log Q - 17.1| < 0.05 := by
  obtain ⟨a, b⟩ := ln_tisoc
  rw [h, abs_lt]; constructor <;> linarith
example := pep_popravek _ rfl
/-- Dejanska sprememba; obnavljanje teče.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#pep-dg
besedilo: »$$\Delta G = -31{,}4 + 17{,}1 = -14{,}3\,\mathrm{kJ/mol}.$$« -/
theorem pep_dg (D : ℝ) (h : D = dG (-31.4) 2.478 1000) : (-31.4 + 17.1 : ℝ) = -14.3 ∧ |D - (-14.3)| < 0.05 ∧ D < 0 := by
  obtain ⟨a, b⟩ := ln_tisoc
  rw [h]; unfold dG; refine ⟨by norm_num, by rw [abs_lt]; constructor <;> linarith, by linarith⟩
example := pep_dg _ rfl
/-- Isti sklep brez logaritma.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#pep-presodi
besedilo: »$Q = 1000$ je manj kot $3 \cdot 10^{5}$, kar pove isto brez logaritma.« -/
theorem pep_presodi (K : ℝ) (hK : 0 < K) (h : dG (-31.4) 2.478 K = 0) : 1000 < 3 * (10 : ℝ) ^ 5 ∧ 1000 < K ∧ (dG (-31.4) 2.478 1000 < 0 ↔ 1000 < K) := by
  obtain ⟨e, a, -⟩ := pk hK h
  exact ⟨by norm_num, by linarith, povzetek_smer (-31.4) 2.478 1000 K (by norm_num) (by norm_num) (by rw [e]; unfold Kr; norm_num)⟩
example := pep_presodi (Kr (-31.4) 2.478) (Real.exp_pos _) (k_je _ _ (by norm_num))

/-! ## Bolj natančno -/

/-- Vpliv pH pri 298,15 K (RT v kJ/mol, p(H₂) = 1 bar, E° = 0): par 2H⁺/H₂ se premakne za −0,0591 V na enoto pH; en H⁺ na dva elektrona da natanko polovico, brez H⁺ premika ni.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#ph-premik
besedilo: »Pri pH $7$ Nernstova enačba da premik za $-0{,}0591 \cdot 7 \approx -0{,}41\,\mathrm{V}$. Premik dobijo le pari, pri katerih redukcija porabi protone; pri $\mathrm{NAD^+/NADH}$ (en $\mathrm{H^+}$ na dva elektrona) je pol manjši« -/
theorem ph_premik (RT H : ℝ) (hR : RT = 8.314 * 298.15 / 1000) (hH : H = 10 ^ (-7 : ℤ)) : |RT / Fa * log 10 - 0.0591| < 0.0001 ∧ |-0.0591 * 7 - (-0.41 : ℝ)| < 0.005 ∧ |Er 0 RT 2 (H ^ 2 / 1) - (-0.41)| < 0.005 ∧ RT / (2 * Fa) * log H = Er 0 RT 2 (H ^ 2 / 1) / 2 := by
  obtain ⟨a, b⟩ := ln10
  have l : log H = -(7 * log 10) := by rw [hH, Real.log_zpow]; push_cast; ring
  have e : Er 0 RT 2 (H ^ 2 / 1) = -(7 * (RT / Fa * log 10)) := by unfold Er; rw [div_one, Real.log_pow, l]; have := Fa0; push_cast; field_simp; ring
  have r : RT / Fa * log 10 = 2.4788191 / 96.485 * log 10 := by rw [hR]; unfold Fa; norm_num
  have r1 : 0.05915 < RT / Fa * log 10 := by rw [r]; norm_num at *; linarith
  have r2 : RT / Fa * log 10 < 0.05917 := by rw [r]; norm_num at *; linarith
  refine ⟨by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; norm_num, by rw [e, abs_lt]; constructor <;> linarith, ?_⟩
  rw [e, l]; have := Fa0; field_simp
example := ph_premik _ _ rfl rfl
/-- Elementarna reakcija A ⇌ B: J₊ = k₊[A], J₋ = k₋[B], v ravnotežju k₊/k₋ = K′.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#tokova
besedilo: »$$\frac{J_+}{J_-} = e^{-\Delta G/(RT)}$$« -/
theorem tokova (kf kr a b RT g Jf Jr : ℝ) (h1 : 0 < kf) (h2 : 0 < kr) (ha : 0 < a) (hb : 0 < b) (hR : 0 < RT) (hK : dG g RT (kf / kr) = 0) (hf : Jf = kf * a) (hr : Jr = kr * b) : Jf / Jr = exp (-dG g RT (b / a) / RT) := by
  have e := (Kr_g g RT (kf / kr) hR (by positivity)).1.1 hK
  have : -dG g RT (b / a) / RT = log (Jf / Jr) := by
    unfold dG
    rw [e, hf, hr, mul_div_mul_comm, Real.log_mul (by positivity) (by positivity), Real.log_div hb.ne' ha.ne', Real.log_div ha.ne' hb.ne']; field_simp; ring
  rw [this, Real.exp_log (by rw [hf, hr]; positivity)]
example := tokova 1 1 2 3 2.478 0 _ _ one_pos one_pos two_pos (by norm_num) (by norm_num) (by simp [dG]) rfl rfl
/-- Desetkrat večji tok naprej; pri ΔG = 0 sta tokova enaka.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#tokova-primer
besedilo: »Pri $\Delta G = -5{,}9\,\mathrm{kJ/mol}$ in $37\,^\circ\mathrm{C}$ je tok naprej desetkrat večji« -/
theorem tokova_primer (r : ℝ → ℝ) (h : ∀ D, r D = exp (-D / 2.577)) : |r (-5.9) - 10| < 0.5 ∧ r 0 = 1 := by
  obtain ⟨a, b⟩ := eJ
  have e : r (-5.9) = exp (5.9 / 2.577) := by rw [h]; norm_num
  exact ⟨by rw [e, abs_lt]; constructor <;> linarith, by rw [h]; simp⟩
example := tokova_primer _ (fun _ => rfl)

/-! ## Preveri se -/

/-- Premica z grafa seka os natanko pri log Q = 2, tam je Q = 100.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#kviz-ravnotezje
besedilo: »V ravnotežju je $\Delta G = 0$, kar je pri $\log Q = 2$, torej $K' = 10^2 = 100$. Do tega razmerja reakcija teče naprej.« -/
theorem kviz_ravnotezje (f : ℝ → ℝ) (hf : ∀ x, f x = -11.4 + 5.7 * x) (Q : ℝ) (hQ : 0 < Q) : (f (logb 10 Q) = 0 ↔ logb 10 Q = 2) ∧ (logb 10 Q = 2 ↔ Q = 10 ^ 2) ∧ (10 : ℝ) ^ 2 = 100 ∧ (Q < 100 → f (logb 10 Q) < 0) := by
  have k : logb 10 Q = 2 ↔ Q = 10 ^ 2 := by rw [Real.logb_eq_iff_rpow_eq (by norm_num) (by norm_num) hQ]; norm_num; exact eq_comm
  refine ⟨by rw [hf]; constructor <;> intro h <;> linarith, k, by norm_num, fun h => ?_⟩
  have : logb 10 Q < 2 := by rw [Real.logb_lt_iff_lt_rpow (by norm_num) hQ]; norm_num; exact h
  rw [hf]; linarith
example := (kviz_ravnotezje _ (fun _ => rfl) 50 (by norm_num)).2.2.2 (by norm_num)
/-- Na osi je logaritem: vrednost 2 ni K′.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#kviz-logaritem
besedilo: »To je $\log K'$. Na osi je logaritem, zato je $K' = 10^2$.« -/
theorem kviz_logaritem (K : ℝ) (hK : 0 < K) (h : logb 10 K = 2) : K = 10 ^ 2 ∧ K ≠ 2 := by
  have : K = 10 ^ 2 := ((kviz_ravnotezje _ (fun _ => rfl) K hK).2.1).1 h
  exact ⟨this, by rw [this]; norm_num⟩
example := kviz_logaritem (10 ^ 2) (by norm_num) (((kviz_ravnotezje _ (fun _ => rfl) (10 ^ 2) (by norm_num)).2.1).2 rfl)
/-- Vrednost −11,4 je ΔG°′, vrednost pri Q = 1, in ni nič.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#kviz-standardna
besedilo: »To je $\Delta G^{\circ\prime}$, vrednost pri $Q = 1$. Ravnotežje je tam, kjer je $\Delta G = 0$.« -/
theorem kviz_standardna (f : ℝ → ℝ) (hf : ∀ x, f x = -11.4 + 5.7 * x) : f (logb 10 1) = -11.4 ∧ f (logb 10 1) ≠ 0 := by rw [hf, Real.logb_one]; norm_num
example := kviz_standardna _ (fun _ => rfl)
/-- NADH in citokrom c, z = 2.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#kviz-citokrom
besedilo: »$\Delta E^{\circ\prime} = 0{,}25 - (-0{,}32) = 0{,}57\,\mathrm{V}$, zato je $\Delta G^{\circ\prime} = -2 \cdot 96{,}5 \cdot 0{,}57 \approx -110\,\mathrm{kJ/mol}$.« -/
theorem kviz_citokrom (Ea Ed g : ℝ) (h1 : Ea = 0.25) (h2 : Ed = -0.32) (h : g = -(2 * 96.5 * (Ea - Ed))) : Ea - Ed = 0.57 ∧ g = -2 * 96.5 * 0.57 ∧ |g - (-110)| < 0.5 := by rw [h, h1, h2, abs_lt]; norm_num
example := kviz_citokrom _ _ _ rfl rfl rfl
/-- Z enim elektronom pride polovica.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#kviz-en-elektron
besedilo: »Računal si z enim elektronom. NADH odda dva.« -/
theorem kviz_en_elektron (g₁ g₂ : ℝ) (h1 : g₁ = -(1 * 96.5 * 0.57)) (h2 : g₂ = -(2 * 96.5 * 0.57)) : |g₁ - (-55)| < 0.5 ∧ g₂ = 2 * g₁ ∧ g₁ ≠ g₂ := by rw [h1, h2, abs_lt]; norm_num
example := kviz_en_elektron _ _ rfl rfl
/-- Sešteta potenciala namesto razlike.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#kviz-sestevanje
besedilo: »Potenciala si seštel s predznakoma. Vzeti moraš razliko: akceptor minus donor.« -/
theorem kviz_sestevanje (g : ℝ) (h : g = -(2 * 96.5 * (0.25 + -0.32))) : |g - 13.5| < 0.05 ∧ g ≠ -(2 * 96.5 * (0.25 - -0.32)) := by rw [h, abs_lt]; norm_num
example := kviz_sestevanje _ rfl
/-- Veriga redukcij: vsak reducent ima bolj negativen potencial.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#kviz-veriga
besedilo: »Kdor reducira, elektrone odda in ima bolj negativen potencial. Elektroni tečejo po vrsti C → A → B → D.« -/
theorem kviz_veriga (A B C D : ℝ) (h1 : -(2 * Fa * (A - C)) < 0) (h2 : -(2 * Fa * (B - A)) < 0) (h3 : -(2 * Fa * (D - B)) < 0) : C < A ∧ A < B ∧ B < D := by
  have p := Fa0
  refine ⟨?_, ?_, ?_⟩ <;> nlinarith
example := kviz_veriga 1 2 0 3 (by have := Fa0; linarith) (by have := Fa0; linarith) (by have := Fa0; linarith)
/-- Vitamin C obnovi vitamin E.
trditev: UNI-ULFKKT-BIOLKEM/bioenergetika#kviz-vitamin
besedilo: »$\Delta E^{\circ\prime} = 0{,}50 - 0{,}28 = 0{,}22\,\mathrm{V}$ in $z = 1$, zato je $\Delta G^{\circ\prime} \approx -21\,\mathrm{kJ/mol}$. Vitamin C se porablja namesto vitamina E.« -/
theorem kviz_vitamin (Ea Ed g : ℝ) (h1 : Ea = 0.50) (h2 : Ed = 0.28) (h : g = -(1 * Fa * (Ea - Ed))) : Ea - Ed = 0.22 ∧ |g - (-21)| < 0.5 ∧ g < 0 := by rw [h, h1, h2, abs_lt]; unfold Fa; norm_num
example := kviz_vitamin _ _ _ rfl rfl rfl

end Evklid.Lekcije.UNI_ULFKKT_BIOLKEM.Bioenergetika
