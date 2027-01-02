/-
vir: content/lessons/UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike.md
sha256: 1a92d52cde1d1824640eaaff66ea2e842c339752aec2689aefd78027b1a2aca8
Model: količine so realna števila v osnovnih enotah SI (Pa, m³, J, K, mol), enote so izpuščene; `R0` = 8,314, `K t` = t + 273,15.
Reverzibilna pot idealnega plina `Pot` je zvezno odvedljiva pot T(s), V(s), s ∈ [0, 1]; `dSpot` = ∫ δQ_rev/T vzdolž nje.
Naravni zakoni so predpostavke izrekov: prvi zakon `Prvi dU Q W` (dU = Q + W), drugi zakon `Drugi dS Q T` (Clausiusova neenačba
dS ≥ Q/T_ok), plinska enačba, U(T) z odvodom n·C_V in Boltzmannova enačba. `Stroj` je krog stroja: prejme Q_H > 0, prvi zakon za krog
0 = (Q_H + Q_C) + W; entropija rezervoarjev je `dSrez`. »≈« je dokazan z mejo napake.
Ni v Leanu: drugi in tretji zakon ter Boltzmannova enačba kot naravni zakoni, entropija kot funkcija stanja za poljubno snov (dokazana je
za idealni plin), model stroja z največjo močjo (samo številski vrednosti), lastnosti zlitin, beljakovin in zdravil, vzdrževanje in
obresti, zgodbe, primerjalna tabela U in S, risba Carnotovega kroga v diagramu p(V) in interaktivna skica.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.UNI_ULFKKT_FIZKEM.DrugiZakonTermodinamike

open MeasureTheory

/-- Številska vrednost plinske konstante v lekciji. -/
noncomputable def R0 : ℝ := 8.314
/-- Absolutna temperatura za t stopinj Celzija. -/
noncomputable def K (t : ℝ) : ℝ := t + 273.15
/-- Prvi zakon: dU = Q + W (prejeta toplota in prejeto delo). -/
def Prvi (dU Q W : ℝ) : Prop := dU = Q + W
/-- Drugi zakon (Clausiusova neenačba) za sistem, ki prejme toploto Q pri temperaturi okolice Tok in se mu entropija spremeni za dS. -/
def Drugi (dS Q Tok : ℝ) : Prop := Q / Tok ≤ dS
/-- Sprememba entropije velike okolice pri Tok, ki sistemu odda toploto Q. -/
noncomputable def dSok (Q Tok : ℝ) : ℝ := -Q / Tok
/-- Reverzibilna pot idealnega plina: T(s) in V(s) sta pozitivni in imata zvezna odvoda T', V' na [0, 1]. -/
structure Pot (T V T' V' : ℝ → ℝ) : Prop where
  hT : ∀ s ∈ Set.uIcc (0 : ℝ) 1, HasDerivAt T (T' s) s
  hV : ∀ s ∈ Set.uIcc (0 : ℝ) 1, HasDerivAt V (V' s) s
  T0 : ∀ s ∈ Set.uIcc (0 : ℝ) 1, 0 < T s
  V0 : ∀ s ∈ Set.uIcc (0 : ℝ) 1, 0 < V s
  cT : ContinuousOn T' (Set.uIcc (0 : ℝ) 1)
  cV : ContinuousOn V' (Set.uIcc (0 : ℝ) 1)
/-- Toplotni tok δQ_rev/ds idealnega plina na reverzibilni poti. -/
noncomputable def dQ (n R CV : ℝ) (T V T' V' : ℝ → ℝ) (s : ℝ) : ℝ := n * CV * T' s + n * R * T s / V s * V' s
/-- Sprememba entropije po definiciji: ∫ δQ_rev/T vzdolž poti. -/
noncomputable def dSpot (q T : ℝ → ℝ) : ℝ := ∫ s in (0 : ℝ)..1, q s / T s
/-- Sprememba entropije idealnega plina iz začetnega in končnega stanja. -/
noncomputable def dSplin (n R CV T₁ V₁ T₂ V₂ : ℝ) : ℝ := n * CV * Real.log (T₂ / T₁) + n * R * Real.log (V₂ / V₁)
/-- En krog toplotnega stroja: prejme QH > 0, notranja energija je po krogu ista (prvi zakon). -/
structure Stroj (QH QC W : ℝ) : Prop where
  prejme : 0 < QH
  krog : Prvi 0 (QH + QC) W
/-- Izkoristek stroja: oddano delo na prejeto toploto. -/
noncomputable def eta (W QH : ℝ) : ℝ := -W / QH
/-- Sprememba entropije obeh rezervoarjev. -/
noncomputable def dSrez (QH QC TH TC : ℝ) : ℝ := -(QH / TH) - QC / TC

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
theorem ln5 : 1.609437 ≤ Real.log 5 ∧ Real.log 5 ≤ 1.609438 := by
  have e : Real.log 5 = 2 * Real.log 2 + Real.log (5 / 4) := by
    rw [show (5 : ℝ) = 2 ^ 2 * (5 / 4) by norm_num, Real.log_mul (by norm_num) (by norm_num), Real.log_pow]; norm_num
  have := ln54; have := Real.log_two_gt_d9; have := Real.log_two_lt_d9
  rw [e]; constructor <;> linarith

/-- pomozno -/
theorem ln021 : -1.56065 ≤ Real.log 0.21 ∧ Real.log 0.21 ≤ -1.56064 := by
  have e : Real.log 0.21 = -(2 * Real.log 2 + Real.log (25 / 21)) := by
    rw [show (0.21 : ℝ) = (2 ^ 2 * (25 / 21))⁻¹ by norm_num, Real.log_inv, Real.log_mul (by norm_num) (by norm_num), Real.log_pow]
    norm_num
  have h : 0.174353 ≤ Real.log (25 / 21) ∧ Real.log (25 / 21) ≤ 0.174354 :=
    ln_meje 4 (by norm_num) (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])
  have := Real.log_two_gt_d9; have := Real.log_two_lt_d9
  rw [e]; constructor <;> linarith

/-- pomozno -/
theorem ln079 : -0.235723 ≤ Real.log 0.79 ∧ Real.log 0.79 ≤ -0.235722 := by
  have e : Real.log 0.79 = -Real.log (100 / 79) := by rw [← Real.log_inv]; norm_num
  have h : 0.235722 ≤ Real.log (100 / 79) ∧ Real.log (100 / 79) ≤ 0.235723 :=
    ln_meje 5 (by norm_num) (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])
  rw [e]; constructor <;> linarith

/-- pomozno -/
theorem lnA : 0.037296 ≤ Real.log (273.15 / 263.15) ∧ Real.log (273.15 / 263.15) ≤ 0.037297 :=
  ln_meje 3 (by norm_num) (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])

/-- pomozno -/
theorem lnA' : Real.log (263.15 / 273.15) = -Real.log (273.15 / 263.15) := by rw [← Real.log_inv, inv_div]

/-- pomozno -/
theorem lnB : 0.231334 ≤ Real.log (363.15 / 288.15) ∧ Real.log (363.15 / 288.15) ≤ 0.231335 :=
  ln_meje 5 (by norm_num) (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])

/-- pomozno -/
theorem lnC : -0.15511 ≤ Real.log (298 / 348) ∧ Real.log (298 / 348) ≤ -0.155108 := by
  have e : Real.log (298 / 348) = -Real.log (348 / 298) := by rw [← Real.log_inv, inv_div]
  have h : 0.155108 ≤ Real.log (348 / 298) ∧ Real.log (348 / 298) ≤ 0.15511 :=
    ln_meje 4 (by norm_num) (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])
  rw [e]; constructor <;> linarith

/-- Integral c/x.
pomozno -/
theorem int_c (c a b : ℝ) (ha : 0 < a) (hb : 0 < b) : ∫ x in a..b, c / x = c * Real.log (b / a) := by
  simp only [div_eq_mul_inv c]
  rw [intervalIntegral.integral_const_mul, integral_inv_of_pos ha hb]

/-! ## Razlaga 1 in 2: entropija idealnega plina -/

/-- Pretok toplote iz prvega zakona: U je funkcija T z odvodom n C_V, delo je −(nRT/V) dV (reverzibilno, p_ex = p); q je δQ_rev/ds.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#reverzibilna-toplota
besedilo: »Prvi zakon za reverzibilno spremembo da $\delta Q_\mathrm{rev} = nC_V\,\mathrm{d}T + \frac{nRT}{V}\,\mathrm{d}V$.« -/
theorem toplota_rev (U T V T' V' : ℝ → ℝ) (n R CV s q : ℝ) (hU : HasDerivAt U (n * CV) (T s)) (hT : HasDerivAt T (T' s) s)
    (h1 : ∃ dU : ℝ, HasDerivAt (fun r => U (T r)) dU s ∧ Prvi dU q (-(n * R * T s / V s) * V' s)) : q = dQ n R CV T V T' V' s := by
  obtain ⟨dU, hd, h⟩ := h1
  have e := hd.unique (hU.comp s hT)
  rw [Prvi, e] at h
  unfold dQ; linarith

example := toplota_rev (fun T => 1 * 1 * T) (fun s => s) (fun s => s) (fun _ => 1) (fun _ => 1) 1 1 1 1 2
  (by convert (hasDerivAt_id' (1 : ℝ)).const_mul (1 * 1) using 1; norm_num) (hasDerivAt_id' 1)
  ⟨1, by simpa using hasDerivAt_id' (1 : ℝ), by norm_num [Prvi]⟩

/-- 2. Entropija idealnega plina: ∫ δQ_rev/T je za vsako reverzibilno pot enak izrazu, ki vsebuje le končni stanji.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#entropija-plina
besedilo: »$$\Delta S = nC_V\ln\frac{T_2}{T_1} + nR\ln\frac{V_2}{V_1}$$« -/
theorem entropija_plina (n R CV : ℝ) (T V T' V' : ℝ → ℝ) (h : Pot T V T' V') :
    dSpot (dQ n R CV T V T' V') T = n * CV * Real.log (T 1 / T 0) + n * R * Real.log (V 1 / V 0) := by
  have m0 : (0 : ℝ) ∈ Set.uIcc (0 : ℝ) 1 := Set.left_mem_uIcc
  have m1 : (1 : ℝ) ∈ Set.uIcc (0 : ℝ) 1 := Set.right_mem_uIcc
  have d : ∀ s ∈ Set.uIcc (0 : ℝ) 1, HasDerivAt (fun s => n * CV * Real.log (T s) + n * R * Real.log (V s))
      (dQ n R CV T V T' V' s / T s) s := by
    intro s hs
    have a := h.T0 s hs
    have b := h.V0 s hs
    convert (((h.hT s hs).log a.ne').const_mul (n * CV)).add (((h.hV s hs).log b.ne').const_mul (n * R)) using 1
    unfold dQ; field_simp
  have cT : ContinuousOn T (Set.uIcc 0 1) := fun s hs => (h.hT s hs).continuousAt.continuousWithinAt
  have cV : ContinuousOn V (Set.uIcc 0 1) := fun s hs => (h.hV s hs).continuousAt.continuousWithinAt
  have c : ContinuousOn (fun s => dQ n R CV T V T' V' s / T s) (Set.uIcc 0 1) := by
    refine ContinuousOn.div ?_ cT fun s hs => (h.T0 s hs).ne'
    exact (continuousOn_const.mul h.cT).add (((continuousOn_const.mul cT).div cV fun s hs => (h.V0 s hs).ne').mul h.cV)
  rw [dSpot, intervalIntegral.integral_eq_sub_of_hasDerivAt d c.intervalIntegrable, Real.log_div (h.T0 1 m1).ne' (h.T0 0 m0).ne',
    Real.log_div (h.V0 1 m1).ne' (h.V0 0 m0).ne']
  ring

/-- Pot T = V = 1 + s.
pomozno -/
theorem pot_a : Pot (fun s => 1 + s) (fun s => 1 + s) (fun _ => 1) (fun _ => 1) := by
  refine ⟨fun s _ => (hasDerivAt_id' s).const_add 1, fun s _ => (hasDerivAt_id' s).const_add 1, ?_, ?_, continuousOn_const,
    continuousOn_const⟩ <;> intro s hs <;> rw [Set.uIcc_of_le zero_le_one] at hs <;> linarith [hs.1]

/-- Pot T = (1 + s)(1 + s − s²), V = 1 + s z istima krajiščema.
pomozno -/
theorem pot_b : Pot (fun s => 1 + 2 * s - s ^ 3) (fun s => 1 + s) (fun s => 2 - 3 * s ^ 2) (fun _ => 1) := by
  refine ⟨fun s _ => ?_, pot_a.hV, fun s hs => ?_, pot_a.V0, by fun_prop, continuousOn_const⟩
  · have := (((hasDerivAt_id' s).const_mul 2).const_add 1).sub (hasDerivAt_pow 3 s)
    convert this using 1
    norm_num
  · rw [Set.uIcc_of_le zero_le_one] at hs
    have : s ^ 3 ≤ s := by nlinarith [hs.1, hs.2, mul_nonneg hs.1 (sub_nonneg.2 hs.2), mul_nonneg hs.1 (mul_nonneg hs.1 (sub_nonneg.2 hs.2))]
    linarith [hs.1]

example := entropija_plina 1 1 1 _ _ _ _ pot_a

/-- `dSplin` je res sprememba entropije po definiciji ∫ δQ_rev/T: poljubni stanji s pozitivnima T in V povezuje reverzibilna pot, po vsaki taki
poti pa je integral enak `dSplin`.
pomozno -/
theorem dSplin_pot (n R CV T₁ V₁ T₂ V₂ : ℝ) (t₁ : 0 < T₁) (v₁ : 0 < V₁) (t₂ : 0 < T₂) (v₂ : 0 < V₂) :
    (∃ T V T' V' : ℝ → ℝ, Pot T V T' V' ∧ T 0 = T₁ ∧ V 0 = V₁ ∧ T 1 = T₂ ∧ V 1 = V₂) ∧
    ∀ T V T' V' : ℝ → ℝ, Pot T V T' V' → T 0 = T₁ → V 0 = V₁ → T 1 = T₂ → V 1 = V₂ →
      dSpot (dQ n R CV T V T' V') T = dSplin n R CV T₁ V₁ T₂ V₂ := by
  have d : ∀ a b s : ℝ, HasDerivAt (fun s => a + s * (b - a)) (b - a) s := fun a b s => by
    simpa using ((hasDerivAt_id' s).mul_const (b - a)).const_add a
  have p : ∀ a b : ℝ, 0 < a → 0 < b → ∀ s ∈ Set.uIcc (0 : ℝ) 1, 0 < a + s * (b - a) := fun a b ha hb s hs => by
    rw [Set.uIcc_of_le zero_le_one] at hs
    rcases le_total a b with h | h
    · nlinarith [mul_nonneg hs.1 (sub_nonneg.2 h)]
    · nlinarith [mul_nonneg (sub_nonneg.2 hs.2) (sub_nonneg.2 h)]
  refine ⟨⟨fun s => T₁ + s * (T₂ - T₁), fun s => V₁ + s * (V₂ - V₁), fun _ => T₂ - T₁, fun _ => V₂ - V₁,
    ⟨fun s _ => d _ _ s, fun s _ => d _ _ s, p _ _ t₁ t₂, p _ _ v₁ v₂, continuousOn_const, continuousOn_const⟩,
    by simp, by simp, by simp, by simp⟩, fun T V T' V' h a b c e => ?_⟩
  rw [entropija_plina n R CV T V T' V' h, a, b, c, e, dSplin]

/-- 2. Funkcija stanja: dve reverzibilni poti med istima stanjema dasta isto ΔS, toplota pa je lahko različna.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#funkcija-stanja
besedilo: »Toplota je odvisna od poti, **reverzibilna toplota, deljena s temperaturo, pa le od začetnega in končnega stanja**.« -/
theorem funkcija_stanja : (∀ (n R CV : ℝ) (T V T' V' S W S' W' : ℝ → ℝ), Pot T V T' V' → Pot S W S' W' → T 0 = S 0 → V 0 = W 0 →
      T 1 = S 1 → V 1 = W 1 → dSpot (dQ n R CV T V T' V') T = dSpot (dQ n R CV S W S' W') S) ∧
    ∃ T V T' V' S W S' W' : ℝ → ℝ, Pot T V T' V' ∧ Pot S W S' W' ∧ T 0 = S 0 ∧ V 0 = W 0 ∧ T 1 = S 1 ∧ V 1 = W 1 ∧
      ∫ s in (0 : ℝ)..1, dQ 1 1 1 T V T' V' s ≠ ∫ s in (0 : ℝ)..1, dQ 1 1 1 S W S' W' s := by
  refine ⟨fun n R CV T V T' V' S W S' W' h k a b c d => ?_, _, _, _, _, _, _, _, _, pot_a, pot_b, ?_, rfl, ?_, rfl, ?_⟩
  · rw [entropija_plina n R CV _ _ _ _ h, entropija_plina n R CV _ _ _ _ k, a, b, c, d]
  · norm_num
  · norm_num
  · have e₁ : (∫ s in (0 : ℝ)..1, dQ 1 1 1 (fun s => 1 + s) (fun s => 1 + s) (fun _ => 1) (fun _ => 1) s) = ∫ _ in (0 : ℝ)..1, (2 : ℝ) := by
      refine intervalIntegral.integral_congr fun s hs => ?_
      have := (pot_a.V0 s hs).ne'
      simp only [dQ] at this ⊢
      field_simp; ring
    have e₂ : (∫ s in (0 : ℝ)..1, dQ 1 1 1 (fun s => 1 + 2 * s - s ^ 3) (fun s => 1 + s) (fun s => 2 - 3 * s ^ 2) (fun _ => 1) s) =
        ∫ s in (0 : ℝ)..1, (3 + s - 4 * s ^ 2) := by
      refine intervalIntegral.integral_congr fun s hs => ?_
      have := (pot_a.V0 s hs).ne'
      simp only [dQ] at this ⊢
      field_simp; ring
    have d : ∀ s ∈ Set.uIcc (0 : ℝ) 1, HasDerivAt (fun s : ℝ => 3 * s + s ^ 2 / 2 - 4 * s ^ 3 / 3) (3 + s - 4 * s ^ 2) s := by
      intro s _
      have := (((hasDerivAt_id' s).const_mul 3).add ((hasDerivAt_pow 2 s).div_const 2)).sub (((hasDerivAt_pow 3 s).const_mul 4).div_const 3)
      convert this using 1
      norm_num; ring
    rw [e₁, e₂, intervalIntegral.integral_eq_sub_of_hasDerivAt d (Continuous.intervalIntegrable (by fun_prop) _ _)]
    norm_num

example := funkcija_stanja.1 1 1 1 _ _ _ _ _ _ _ _ pot_a pot_b (by norm_num) rfl (by norm_num) rfl

/-- Številske vrednosti toplot in entropij za tri izotermne poti.
pomozno -/
theorem tabela_st : (|R0 * 298 * (1 - 1 / 10) - 2230| ≤ 5 ∧ |dSok (R0 * 298 * (1 - 1 / 10)) 298 - -7.5| ≤ 0.05) ∧
    (|R0 * 298 * ((1 - 4 / 10) + (1 - 1 / 4)) - 3340| ≤ 5 ∧ |dSok (R0 * 298 * ((1 - 4 / 10) + (1 - 1 / 4))) 298 - -11.2| ≤ 0.05) ∧
    (|R0 * 298 * Real.log 10 - 5700| ≤ 5 ∧ |dSok (R0 * 298 * Real.log 10) 298 - -19.1| ≤ 0.05) ∧
    (∀ CV V : ℝ, 0 < V → dSplin 1 R0 CV 298 V 298 (10 * V) = R0 * Real.log 10) ∧ |R0 * Real.log 10 - 19.1| ≤ 0.05 := by
  have := ln10
  have e : dSok (R0 * 298 * Real.log 10) 298 = -(R0 * Real.log 10) := by rw [dSok]; ring
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_, ?_⟩
  · rw [R0, abs_le]; constructor <;> norm_num
  · rw [dSok, R0, abs_le]; constructor <;> norm_num
  · rw [R0, abs_le]; constructor <;> norm_num
  · rw [dSok, R0, abs_le]; constructor <;> norm_num
  · rw [R0, abs_le]; constructor <;> linarith
  · rw [e, R0, abs_le]; constructor <;> linarith
  · intro CV V hV
    rw [dSplin, mul_div_cancel_right₀ _ hV.ne', div_self (by norm_num), Real.log_one]; ring
  · rw [R0, abs_le]; constructor <;> linarith

/-- 1. Tabela: izotermno je ΔU = 0, zato prvi zakon da Q iz dela (tlaki v barih, V = K/p, K = nRT): en korak proti 1 bar, dva koraka prek
4 bar, reverzibilno. Kopel dobi −Q/T, plin R ln 10. Vrednosti so na 0,05 J/K, toplote na 5 J.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#tabela-poti
besedilo: »| reverzibilno | $5{,}70$ | $-19{,}1$ | $19{,}1$ |« -/
theorem tabela_poti (K Q₁ Q₂ Q₃ : ℝ) (hK : K = 1.00 * R0 * 298) (h₁ : Prvi 0 Q₁ (-(1 * (K / 1 - K / 10))))
    (h₂ : Prvi 0 Q₂ (-(4 * (K / 4 - K / 10)) + -(1 * (K / 1 - K / 4)))) (h₃ : Prvi 0 Q₃ (-∫ V in (K / 10)..(K / 1), K / V)) :
    (Q₁ = R0 * 298 * (1 - 1 / 10) ∧ Q₂ = R0 * 298 * ((1 - 4 / 10) + (1 - 1 / 4)) ∧ Q₃ = R0 * 298 * Real.log 10) ∧
    (|Q₁ - 2230| ≤ 5 ∧ |dSok Q₁ 298 - -7.5| ≤ 0.05) ∧ (|Q₂ - 3340| ≤ 5 ∧ |dSok Q₂ 298 - -11.2| ≤ 0.05) ∧
    (|Q₃ - 5700| ≤ 5 ∧ |dSok Q₃ 298 - -19.1| ≤ 0.05) ∧
    (∀ CV V : ℝ, 0 < V → dSplin 1 R0 CV 298 V 298 (10 * V) = R0 * Real.log 10) ∧ |R0 * Real.log 10 - 19.1| ≤ 0.05 := by
  have k0 : 0 < K := by rw [hK]; norm_num [R0]
  have k : K = R0 * 298 := by rw [hK]; norm_num
  rw [Prvi] at h₁ h₂ h₃
  rw [int_c _ _ _ (by positivity) (by positivity), show K / 1 / (K / 10) = 10 by field_simp] at h₃
  have q₁ : Q₁ = R0 * 298 * (1 - 1 / 10) := by rw [← k]; linarith
  have q₂ : Q₂ = R0 * 298 * ((1 - 4 / 10) + (1 - 1 / 4)) := by rw [← k]; linarith
  have q₃ : Q₃ = R0 * 298 * Real.log 10 := by rw [← k]; linarith
  refine ⟨⟨q₁, q₂, q₃⟩, ?_⟩
  rw [q₁, q₂, q₃]
  exact tabela_st

example := (tabela_poti _ _ _ _ rfl (Eq.symm (add_neg_cancel _)) (Eq.symm (neg_add_cancel _)) (Eq.symm (add_neg_cancel _))).2.2.2.2.1 1 1 one_pos

/-- 1. Zadnji stolpec: 5705/298 = 19,1 (na 0,05).
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#zadnji-stolpec
besedilo: »$5705\,\mathrm{J}/298\,\mathrm{K} = 19{,}1\,\mathrm{J/K}$« -/
theorem zadnji_stolpec : |(5705 / 298 : ℝ) - 19.1| ≤ 0.05 := by rw [abs_le]; constructor <;> norm_num

/-- 3. Skupna entropija plina in kopeli po treh poteh (toplote iz `tabela_poti`): 0, +7,9 in +11,7 J/K (na 0,05).
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#skupna-entropija-poti
besedilo: »Pri reverzibilni poti dobiš $0$, pri dveh korakih $+7{,}9\,\mathrm{J/K}$, pri enem $+11{,}7\,\mathrm{J/K}$.« -/
theorem skupna_poti : R0 * Real.log 10 + dSok (R0 * 298 * Real.log 10) 298 = 0 ∧
    |R0 * Real.log 10 + dSok (R0 * 298 * ((1 - 4 / 10) + (1 - 1 / 4))) 298 - 7.9| ≤ 0.05 ∧
    |R0 * Real.log 10 + dSok (R0 * 298 * (1 - 1 / 10)) 298 - 11.7| ≤ 0.05 := by
  have := ln10
  refine ⟨by rw [dSok]; ring, ?_, ?_⟩ <;> rw [dSok, R0, abs_le] <;> constructor <;> linarith

/-! ## Drugi zakon -/

/-- 3. Izoliran sistem: iz Clausiusove neenačbe pri Q = 0 sledi ΔS ≥ 0.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#izoliran-sistem
besedilo: »V izoliranem sistemu je $\delta Q = 0$, zato je $\Delta S \ge 0$.« -/
theorem izoliran (dS Q Tok : ℝ) (h : Drugi dS Q Tok) (hQ : Q = 0) : 0 ≤ dS := by rwa [Drugi, hQ, zero_div] at h

example := izoliran 1 0 1 (by norm_num [Drugi]) rfl

/-- 3. Sistem in okolica: Clausiusova neenačba je enakovredna ΔS_skup ≥ 0, enačaj enačaju.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#skupna-entropija
besedilo: »$$\Delta S_\mathrm{skup} = \Delta S + \Delta S_\mathrm{ok} \ge 0 \qquad \Delta S_\mathrm{ok} = -\frac{Q}{T_\mathrm{ok}}$$« -/
theorem skupna (dS Q Tok : ℝ) : dSok Q Tok = -(Q / Tok) ∧ (Drugi dS Q Tok ↔ 0 ≤ dS + dSok Q Tok) ∧
    (dS = Q / Tok ↔ dS + dSok Q Tok = 0) := by
  have e : dSok Q Tok = -(Q / Tok) := neg_div _ _
  refine ⟨e, ?_, ?_⟩
  · rw [e, Drugi]; constructor <;> intro h <;> linarith
  · rw [e]; constructor <;> intro h <;> linarith

/-- 4. Smer toplote: vsota entropij obeh teles je q(1/T_C − 1/T_H), pozitivna natanko pri T_C < T_H.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#smer-toplote
besedilo: »Vsota $q\left(\frac{1}{T_\mathrm{C}} - \frac{1}{T_\mathrm{H}}\right)$ je pozitivna natanko tedaj, ko je $T_\mathrm{C} < T_\mathrm{H}$.« -/
theorem smer_toplote (q TH TC : ℝ) (hq : 0 < q) (hH : 0 < TH) (hC : 0 < TC) :
    -(q / TH) + q / TC = q * (1 / TC - 1 / TH) ∧ (0 < q * (1 / TC - 1 / TH) ↔ TC < TH) := by
  refine ⟨by ring, ?_⟩
  rw [mul_pos_iff_of_pos_left hq, sub_pos, one_div_lt_one_div hH hC]

example := smer_toplote 1 2 1 one_pos two_pos one_pos

/-- 4. Clausiusova oblika: če velja drugi zakon za obe telesi skupaj, toplota q > 0 ne more preiti s hladnejšega na toplejše.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#clausiusova-oblika
besedilo: »To je **Clausiusova oblika** drugega zakona: toplota sama od sebe ne prehaja s hladnejšega na toplejše telo.« -/
theorem clausius (q Toddaja Tprejme : ℝ) (hq : 0 < q) (h₁ : 0 < Toddaja)
    (h : 0 ≤ -(q / Toddaja) + q / Tprejme) : ¬Toddaja < Tprejme := by
  intro k
  have := div_lt_div_of_pos_left hq h₁ k
  linarith

example := clausius 1 2 1 one_pos two_pos (by norm_num)

/-- Premisli: razširjanje v vakuum. Temperatura ostane ista, okolica ne prejme ničesar, entropija plina pa naraste za nR ln(V₂/V₁) > 0;
obratna sprememba bi drugi zakon kršila.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#vakuum
besedilo: »Poiščemo reverzibilno pot med istima stanjema: izotermno razširjanje s $\Delta S = nR\ln(V_2/V_1) > 0$.« -/
theorem vakuum (n R CV T Tok V₁ V₂ : ℝ) (hn : 0 < n) (hR : 0 < R) (hT : 0 < T) (h₁ : 0 < V₁) (h : V₁ < V₂) :
    dSplin n R CV T V₁ T V₂ = n * R * Real.log (V₂ / V₁) ∧ 0 < dSplin n R CV T V₁ T V₂ + dSok 0 Tok ∧
      ¬Drugi (dSplin n R CV T V₂ T V₁) 0 Tok := by
  have e : ∀ a b : ℝ, dSplin n R CV T a T b = n * R * Real.log (b / a) := fun a b => by
    rw [dSplin, div_self hT.ne', Real.log_one]; ring
  have p : 0 < n * R * Real.log (V₂ / V₁) := mul_pos (mul_pos hn hR) (Real.log_pos ((one_lt_div h₁).2 h))
  refine ⟨e _ _, by rw [e, dSok]; simpa using p, ?_⟩
  rw [Drugi, e, zero_div, ← inv_div V₂ V₁, Real.log_inv]; linarith

example := vakuum 1 1 1 1 1 1 2 one_pos one_pos one_pos one_pos (by norm_num)

/-- 5. Boltzmannova enačba kot predpostavka S = k ln Ω: če Ω naraste za faktor 2^N, je ΔS = kN ln 2 = R ln 2 ≈ 5,76 J/K (na 0,005); enako da
definicija s toploto pri podvojeni prostornini enega mola.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#boltzmann
besedilo: »Zato je na mol $\Delta S = k_\mathrm{B}N_\mathrm{A}\ln 2 = R\ln 2 \approx 5{,}76\,\mathrm{J/K}$, enako kot po definiciji s toploto.« -/
theorem boltzmann (k R Ω₁ Ω₂ S₁ S₂ : ℝ) (N : ℕ) (hR : R = k * N) (hΩ : 0 < Ω₁) (h : Ω₂ = 2 ^ N * Ω₁) (h₁ : S₁ = k * Real.log Ω₁)
    (h₂ : S₂ = k * Real.log Ω₂) : S₂ - S₁ = k * N * Real.log 2 ∧ S₂ - S₁ = R * Real.log 2 ∧ |R0 * Real.log 2 - 5.76| ≤ 0.005 ∧
      ∀ CV T V : ℝ, 0 < T → 0 < V → dSplin 1 R CV T V T (2 * V) = R * Real.log 2 := by
  have e : S₂ - S₁ = k * N * Real.log 2 := by
    rw [h₁, h₂, h, Real.log_mul (by positivity) hΩ.ne', Real.log_pow]; ring
  have := Real.log_two_gt_d9; have := Real.log_two_lt_d9
  refine ⟨e, by rw [e, hR], by rw [R0, abs_le]; constructor <;> linarith, fun CV T V hT hV => ?_⟩
  rw [dSplin, div_self hT.ne', Real.log_one, mul_div_cancel_right₀ _ hV.ne']; ring

example := boltzmann 1 3 1 8 _ _ 3 (by norm_num) one_pos (by norm_num) rfl rfl

/-! ## Razlaga 6: računanje po reverzibilni poti -/

/-- 6. Segrevanje pri stalnem tlaku: δQ_rev = nC_p dT.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#segrevanje
besedilo: »| segrevanje | $nC_p\ln\frac{T_2}{T_1}$ |« -/
theorem segrevanje (n Cp T₁ T₂ : ℝ) (h₁ : 0 < T₁) (h₂ : 0 < T₂) : ∫ T in T₁..T₂, n * Cp / T = n * Cp * Real.log (T₂ / T₁) :=
  int_c _ _ _ h₁ h₂

example := segrevanje 1 1 1 2 one_pos two_pos

/-- 6. Fazni prehod pri stalni ravnotežni temperaturi: q je dovajanje toplote vzdolž prehoda, njegov integral je ΔH.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#fazni-prehod
besedilo: »| fazni prehod | $\frac{\Delta H}{T}$ |« -/
theorem fazni_prehod (q : ℝ → ℝ) (dH T : ℝ) (h : ∫ s in (0 : ℝ)..1, q s = dH) : dSpot q (fun _ => T) = dH / T := by
  rw [dSpot, intervalIntegral.integral_div, h]

example := fazni_prehod (fun _ => 3) 3 2 (by simp)

/-- 6. Idealni plin s temperaturo in tlakom: V = nRT/p, C_p = C_V + R.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#plin-tlak
besedilo: »| idealni plin | $nC_p\ln\frac{T_2}{T_1} - nR\ln\frac{p_2}{p_1}$ |« -/
theorem plin_tlak (n R CV Cp T₁ T₂ p₁ p₂ V₁ V₂ : ℝ) (hm : Cp = CV + R) (hK : 0 < n * R) (t₁ : 0 < T₁) (t₂ : 0 < T₂) (q₁ : 0 < p₁)
    (q₂ : 0 < p₂) (e₁ : V₁ = n * R * T₁ / p₁) (e₂ : V₂ = n * R * T₂ / p₂) :
    dSplin n R CV T₁ V₁ T₂ V₂ = n * Cp * Real.log (T₂ / T₁) - n * R * Real.log (p₂ / p₁) := by
  have e : V₂ / V₁ = T₂ / T₁ / (p₂ / p₁) := by rw [e₁, e₂, div_div_div_eq, div_div_div_eq,
    show n * R * T₂ * p₁ = n * R * (T₂ * p₁) by ring, show p₂ * (n * R * T₁) = n * R * (T₁ * p₂) by ring, mul_div_mul_left _ _ hK.ne']
  rw [dSplin, e, Real.log_div (x := T₂ / T₁) (y := p₂ / p₁) (by positivity) (by positivity), hm]; ring

example := plin_tlak 1 1 1 2 1 2 1 3 _ _ (by norm_num) (by norm_num) one_pos two_pos one_pos (by norm_num) rfl rfl

/-- 6. Reverzibilna adiabata: ker je δQ_rev = 0, je ΔS = 0, torej tudi nC_V ln(T₂/T₁) + nR ln(V₂/V₁) = 0.
besedilo-kratko: vrstica tabele
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#rev-adiabata
besedilo: »| rev. adiabata | $0$ |« -/
theorem rev_adiabata (n R CV : ℝ) (T V T' V' : ℝ → ℝ) (h : Pot T V T' V') (hq : ∀ s ∈ Set.uIcc (0 : ℝ) 1, dQ n R CV T V T' V' s = 0) :
    dSpot (dQ n R CV T V T' V') T = 0 ∧ dSplin n R CV (T 0) (V 0) (T 1) (V 1) = 0 := by
  have e : dSpot (dQ n R CV T V T' V') T = 0 := by
    rw [dSpot, intervalIntegral.integral_congr (g := fun _ => (0 : ℝ)) fun s hs => by simp only [hq s hs, zero_div]]
    simp
  exact ⟨e, by rw [dSplin, ← entropija_plina n R CV _ _ _ _ h, e]⟩

/-- Reverzibilna adiabata T = 1/(1 + s), V = 1 + s za n = R = C_V = 1 (T V = 1).
pomozno -/
theorem pot_c : Pot (fun s => (1 + s)⁻¹) (fun s => 1 + s) (fun s => -((1 + s) ^ 2)⁻¹) (fun _ => 1) := by
  refine ⟨fun s hs => ?_, pot_a.hV, fun s hs => inv_pos.2 (pot_a.V0 s hs), pot_a.V0, ?_, continuousOn_const⟩
  · convert (pot_a.hV s hs).inv (pot_a.V0 s hs).ne' using 1
    ring
  · exact (ContinuousOn.inv₀ (by fun_prop) fun s hs => pow_ne_zero 2 (pot_a.V0 s hs).ne').neg

example := rev_adiabata 1 1 1 _ _ _ _ pot_c (fun s hs => by
  have : 1 + s ≠ 0 := (pot_a.V0 s hs).ne'
  simp only [dQ]; field_simp; ring)

/-- Mešanje idealnih plinov: vsaka sestavina se izotermno razširi z x_i V na V; vsota je −nR Σ x_i ln x_i in je pri deležih med 0 in 1 pozitivna.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#mesanje
besedilo: »$$\Delta S_\mathrm{meš} = -nR\sum_i x_i\ln x_i$$« -/
theorem mesanje {ι : Type} (s : Finset ι) (x CV : ι → ℝ) (n R T V : ℝ) (hn : 0 < n) (hR : 0 < R) (hT : 0 < T) (hV : 0 < V)
    (hs : s.Nonempty) (hx : ∀ i ∈ s, 0 < x i ∧ x i < 1) :
    (∀ i ∈ s, dSplin (x i * n) R (CV i) T (x i * V) T V = x i * n * R * Real.log (V / (x i * V)) ∧
      x i * n * R * Real.log (V / (x i * V)) = -(n * R) * (x i * Real.log (x i))) ∧
    ∑ i ∈ s, dSplin (x i * n) R (CV i) T (x i * V) T V = -(n * R) * ∑ i ∈ s, x i * Real.log (x i) ∧
    0 < ∑ i ∈ s, dSplin (x i * n) R (CV i) T (x i * V) T V := by
  have a : ∀ i ∈ s, dSplin (x i * n) R (CV i) T (x i * V) T V = x i * n * R * Real.log (V / (x i * V)) := fun i _ => by
    rw [dSplin, div_self hT.ne', Real.log_one]; ring
  have b : ∀ i ∈ s, x i * n * R * Real.log (V / (x i * V)) = -(n * R) * (x i * Real.log (x i)) := fun i hi => by
    have := (hx i hi).1.ne'
    rw [show V / (x i * V) = (x i)⁻¹ by field_simp, Real.log_inv]; ring
  refine ⟨fun i hi => ⟨a i hi, b i hi⟩, by rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun i hi => (a i hi).trans (b i hi), ?_⟩
  refine Finset.sum_pos (fun i hi => ?_) hs
  rw [a i hi, b i hi]
  have := mul_pos (mul_pos hn hR) (mul_pos (hx i hi).1 (neg_pos.2 (Real.log_neg (hx i hi).1 (hx i hi).2)))
  linarith

example := mesanje (Finset.univ : Finset (Fin 2)) (fun _ => 1 / 2) (fun _ => 1) 1 1 1 1 one_pos one_pos one_pos one_pos ⟨0, Finset.mem_univ 0⟩
  (fun _ _ => by norm_num)

/-- Zrak: 21 % kisika, 79 % dušika, 4,27 J/K na mol (na 0,005).
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#mesanje-zrak
besedilo: »Za zrak ($21\,\%$ kisika, preostanek obravnavamo kot dušik) dobimo $4{,}27\,\mathrm{J/K}$ na mol.« -/
theorem mesanje_zrak : (1 : ℝ) - 0.21 = 0.79 ∧ |-(1 * R0) * (0.21 * Real.log 0.21 + 0.79 * Real.log 0.79) - 4.27| ≤ 0.005 := by
  have := ln021; have := ln079
  refine ⟨by norm_num, ?_⟩
  rw [R0, abs_le]; constructor <;> linarith

/-- Najmanjše delo za popolno ločitev pri T: entropija sistema pade za S, ΔU = 0; prvi in drugi zakon dasta W ≥ TS. Pri 298 K je 298·4,27 ≈ 1270 J
(na 5 J).
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#locevanje
besedilo: »Popolno ločevanje pri $298\,\mathrm{K}$ mora to entropijo prenesti v okolico, kar stane vsaj $298 \cdot 4{,}27\,\mathrm{J} \approx 1{,}27\,\mathrm{kJ}$ dela na mol zraka.« -/
theorem locevanje (S T Q W : ℝ) (hT : 0 < T) (h₁ : Prvi 0 Q W) (h₂ : Drugi (-S) Q T) : T * S ≤ W ∧ |298 * 4.27 - (1270 : ℝ)| ≤ 5 := by
  rw [Drugi, div_le_iff₀ hT] at h₂
  rw [Prvi] at h₁
  exact ⟨by linarith, by rw [abs_le]; constructor <;> norm_num⟩

example := locevanje 1 1 (-2) 2 one_pos (by norm_num [Prvi]) (by norm_num [Drugi])

/-- Vrstni red dela, 4. korak: obratna sprememba (−ΔS, −Q) ima nasprotno skupno entropijo, zato pri negativni vsoti drugi zakon spremembe ne
dovoli, obratno pa.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#obratna-sprememba
besedilo: »Pozitivna vsota pomeni spontano spremembo, nič ravnotežje, negativna pa, da spontano teče obratna sprememba.« -/
theorem obratna (dS Q Tok : ℝ) : -dS + dSok (-Q) Tok = -(dS + dSok Q Tok) ∧
    (dS + dSok Q Tok < 0 ↔ 0 < -dS + dSok (-Q) Tok) ∧ (dS + dSok Q Tok < 0 ↔ ¬Drugi dS Q Tok) := by
  have e : -dS + dSok (-Q) Tok = -(dS + dSok Q Tok) := by unfold dSok; ring
  refine ⟨e, by rw [e, neg_pos], ?_⟩
  rw [(skupna dS Q Tok).2.1, not_le]

/-! ## Razlaga 7 do 10: toplotni stroj -/

/-- 7. Bilanca in izkoristek stroja.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#izkoristek
besedilo: »$$\eta = \frac{-W}{Q_\mathrm{H}} = 1 + \frac{Q_\mathrm{C}}{Q_\mathrm{H}}$$« -/
theorem izkoristek (QH QC W : ℝ) (h : Stroj QH QC W) : -W = QH + QC ∧ eta W QH = 1 + QC / QH := by
  have k := h.krog
  rw [Prvi] at k
  have e : -W = QH + QC := by linarith
  exact ⟨e, by rw [eta, e, add_div, div_self h.prejme.ne']⟩

example := izkoristek 3 (-2) (-1) ⟨by norm_num, by norm_num [Prvi]⟩

/-- 7. Carnotov izrek: S₁ = S₂ je entropija stroja pred krogom in po njem (funkcija stanja), skupna entropija ne pade. Tedaj je
Q_C/Q_H ≤ −T_C/T_H in η ≤ 1 − T_C/T_H; enačaj velja natanko pri ΔS_skup = 0 (reverzibilni stroj), ne glede na delovno snov.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#carnot
besedilo: »$$\eta \le 1 - \frac{T_\mathrm{C}}{T_\mathrm{H}}$$« -/
theorem carnot (QH QC W TH TC S₁ S₂ : ℝ) (hC : 0 < TC) (hH : TC < TH) (h : Stroj QH QC W) (hS : S₂ = S₁)
    (h2 : 0 ≤ (S₂ - S₁) + dSrez QH QC TH TC) :
    QC / QH ≤ -(TC / TH) ∧ eta W QH ≤ 1 - TC / TH ∧ (eta W QH = 1 - TC / TH ↔ (S₂ - S₁) + dSrez QH QC TH TC = 0) := by
  have q := h.prejme
  have t : 0 < TH := hC.trans hH
  have e := (izkoristek QH QC W h).2
  have k : -(TC / TH) - QC / QH = TC / QH * dSrez QH QC TH TC := by unfold dSrez; field_simp
  have c : 0 < TC / QH := by positivity
  rw [hS, sub_self, zero_add] at h2 ⊢
  have := mul_nonneg c.le h2
  refine ⟨by linarith, by rw [e]; linarith, ?_⟩
  rw [e]
  constructor
  · intro x
    have : TC / QH * dSrez QH QC TH TC = 0 := by linarith
    exact (mul_eq_zero.1 this).resolve_left c.ne'
  · intro x
    rw [x, mul_zero] at k; linarith

example := carnot 3 (-2) (-1) 2 1 5 5 one_pos (by norm_num) ⟨by norm_num, by norm_num [Prvi]⟩ rfl (by norm_num [dSrez])

/-- 7. Kelvinova oblika: stroj z enim samim rezervoarjem (Q_C = 0) ne more delovati.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#kelvinova-oblika
besedilo: »Če hladnega rezervoarja ne bi bilo, bi bila skupna sprememba $-Q_\mathrm{H}/T_\mathrm{H} < 0$.« -/
theorem kelvin (QH W TH TC : ℝ) (hH : 0 < TH) (h : Stroj QH 0 W) : -W = QH ∧ dSrez QH 0 TH TC = -(QH / TH) ∧ dSrez QH 0 TH TC < 0 ∧
    ¬0 ≤ dSrez QH 0 TH TC := by
  have e : dSrez QH 0 TH TC = -(QH / TH) := by unfold dSrez; ring
  have := div_pos h.prejme hH
  exact ⟨by linarith [(izkoristek QH 0 W h).1], e, by rw [e]; linarith, by rw [e]; linarith⟩

example := kelvin 1 (-1) 1 1 one_pos ⟨one_pos, by norm_num [Prvi]⟩

/-- 8. Carnotov krog enega mola med 600 K in 300 K, prostornina se pri 600 K podvoji (10 L → 20 L): η = 0,50, Q_H ≈ 3,46 kJ, delo ≈ 1,73 kJ
(na 5 J).
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#carnotov-krog
besedilo: »Pri teh temperaturah je $\eta = 1 - 300/600 = 0{,}50$. Od $3{,}46\,\mathrm{kJ}$ prejete toplote krog odda $1{,}73\,\mathrm{kJ}$ dela.« -/
theorem carnotov_krog (QH QC W : ℝ) (hQ : QH = ∫ V in (10 : ℝ)..20, 1 * R0 * 600 / V) (h : Stroj QH QC W)
    (hr : dSrez QH QC 600 300 = 0) : 1 - 300 / 600 = (0.50 : ℝ) ∧ |QH - 3460| ≤ 5 ∧ -W = 0.50 * QH ∧ |-W - 1730| ≤ 5 := by
  rw [int_c _ _ _ (by norm_num) (by norm_num), show (20 / 10 : ℝ) = 2 by norm_num, R0] at hQ
  have e := (izkoristek QH QC W h).1
  have w : -W = 0.50 * QH := by unfold dSrez at hr; linarith
  have := Real.log_two_gt_d9; have := Real.log_two_lt_d9
  refine ⟨by norm_num, ?_, w, ?_⟩
  · rw [hQ, abs_le]; constructor <;> linarith
  · rw [w, hQ, abs_le]; constructor <;> linarith

example := carnotov_krog (1 * R0 * 600 * Real.log (20 / 10)) (-(1 * R0 * 300 * Real.log (20 / 10))) (-(1 * R0 * 300 * Real.log (20 / 10)))
  (Eq.symm (int_c _ _ _ (by norm_num) (by norm_num)))
  ⟨mul_pos (by norm_num [R0]) (Real.log_pos (by norm_num)), by rw [Prvi]; ring⟩ (by unfold dSrez; ring)

/-- 9. Izgubljeno delo: razlika med Carnotovim in dejanskim delom pri isti Q_H je T_C ΔS_skup.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#izgubljeno-delo
besedilo: »$$W_\mathrm{izg} = T_\mathrm{C}\,\Delta S_\mathrm{skup}$$« -/
theorem izgubljeno (QH QC W TH TC : ℝ) (hH : TH ≠ 0) (hC : TC ≠ 0) (h : Stroj QH QC W) :
    QC = -W - QH ∧ (1 - TC / TH) * QH - -W = TC * dSrez QH QC TH TC := by
  have e : QC = -W - QH := by linarith [(izkoristek QH QC W h).1]
  refine ⟨e, ?_⟩
  rw [e, dSrez]; field_simp; ring

example := izgubljeno 3 (-2) (-1) 2 1 two_ne_zero one_ne_zero ⟨by norm_num, by norm_num [Prvi]⟩

/-- Premisli o elektrarni, splošno: znižanje T_C za d poveča Carnotovo mejo bolj kot zvišanje T_H za d.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#znizanje-hladne
besedilo: »Odloča razmerje $T_\mathrm{C}/T_\mathrm{H}$, isti $20\,\mathrm{K}$ pa je večji delež manjšega števila.« -/
theorem znizanje (TH TC d : ℝ) (hC : 0 < TC) (h : TC < TH) (hd : 0 < d) :
    1 - TC / TH < 1 - TC / (TH + d) ∧ 1 - TC / (TH + d) < 1 - (TC - d) / TH := by
  have t : 0 < TH := hC.trans h
  constructor
  · have := div_lt_div_of_pos_left hC t (by linarith : TH < TH + d)
    linarith
  · have : (TC - d) / TH < TC / (TH + d) := by
      rw [div_lt_div_iff₀ t (by linarith)]; nlinarith [mul_pos hd (sub_pos.2 h), mul_pos hd hd]
    linarith

example := znizanje 2 1 1 one_pos (by norm_num) one_pos

/-- Premisli o elektrarni, številke (na 0,05 odstotne točke).
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#znizanje-stevilke
besedilo: »Pri $300$ in $800\,\mathrm{K}$ je meja $62{,}5\,\%$; prvi ukrep da $63{,}4\,\%$, drugi $65{,}0\,\%$.« -/
theorem znizanje_st : (1 - 300 / 800 : ℝ) = 0.625 ∧ |(1 - 300 / 820 : ℝ) - 0.634| ≤ 0.0005 ∧ (1 - 280 / 800 : ℝ) = 0.650 :=
  ⟨by norm_num, by rw [abs_le]; constructor <;> norm_num, by norm_num⟩

/-- 10. Hladilno število: krog prejme delo W > 0 in toploto Q_C > 0 iz hladnega; drugi zakon omeji ε = Q_C/W.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#hladilno-stevilo
besedilo: »Po istem dokazu njegovo **hladilno število** $\varepsilon = Q_\mathrm{C}/W$ ne preseže $\frac{T_\mathrm{C}}{T_\mathrm{H} - T_\mathrm{C}}$.« -/
theorem hladilno (QH QC W TH TC : ℝ) (hC : 0 < TC) (hH : TC < TH) (hW : 0 < W) (h1 : Prvi 0 (QH + QC) W)
    (h2 : 0 ≤ dSrez QH QC TH TC) : QC / W ≤ TC / (TH - TC) := by
  have t : 0 < TH := hC.trans hH
  have e : QH = -W - QC := by rw [Prvi] at h1; linarith
  have k : TH * TC * dSrez QH QC TH TC = TC * W - QC * (TH - TC) := by rw [dSrez, e]; field_simp; ring
  have := mul_nonneg (mul_pos t hC).le h2
  rw [div_le_div_iff₀ hW (sub_pos.2 hH)]; linarith

example := hladilno (-2) 1 1 2 1 one_pos (by norm_num) one_pos (by norm_num [Prvi]) (by norm_num [dSrez])

/-- 10. Med 253 K in 293 K je meja 253/40 ≈ 6,3 (na 0,05).
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#hladilno-stevilo-vrednost
besedilo: »Med $253\,\mathrm{K}$ in $293\,\mathrm{K}$ je to $253/40 \approx 6{,}3$« -/
theorem hladilno_st : (253 / (293 - 253) : ℝ) = 253 / 40 ∧ |(253 / 40 : ℝ) - 6.3| ≤ 0.05 ∧ (1 : ℝ) < 253 / 40 :=
  ⟨by norm_num, by rw [abs_le]; constructor <;> norm_num, by norm_num⟩

/-! ## Rešeni primeri -/

/-- Primer 1, koraka 1 in 2: toplota in entropija ledu (na 0,05 J/K).
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#primer1-led
besedilo: »Led se tali pri ravnotežni temperaturi, zato je $\Delta S = \frac{167\,000}{273{,}15}\,\mathrm{J/K} \approx 611{,}4\,\mathrm{J/K}$.« -/
theorem primer1_led : (500 * 334 : ℝ) = 167000 ∧ |(167000 / 273.15 : ℝ) - 611.4| ≤ 0.05 :=
  ⟨by norm_num, by rw [abs_le]; constructor <;> norm_num⟩

/-- Primer 1, korak 3: entropija prostora (na 0,05 J/K).
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#primer1-prostor
besedilo: »$$\Delta S_\mathrm{ok} = -\frac{167\,000}{293{,}15}\,\mathrm{J/K} \approx -569{,}7\,\mathrm{J/K}$$« -/
theorem primer1_prostor : dSok 167000 293.15 = -(167000 / 293.15) ∧ |dSok 167000 293.15 - -569.7| ≤ 0.05 := by
  refine ⟨neg_div _ _, ?_⟩
  rw [dSok, abs_le]; constructor <;> norm_num

/-- Primer 1, koraka 4 in 5: skupaj 41,7 J/K, pozitivno, zato je taljenje spontano (zaokroženi vrednosti 611, 570 in 42 na 0,5).
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#primer1-skupaj
besedilo: »Odgovor: entropija ledu naraste za $611\,\mathrm{J/K}$, prostora pade za $570\,\mathrm{J/K}$, skupna naraste za $42\,\mathrm{J/K}$. Taljenje v toplem prostoru je spontano.« -/
theorem primer1_skupaj : (611.4 : ℝ) - 569.7 = 41.7 ∧ |167000 / 273.15 + dSok 167000 293.15 - 41.7| ≤ 0.05 ∧
    0 < 167000 / 273.15 + dSok 167000 293.15 ∧ |(611.4 : ℝ) - 611| ≤ 0.5 ∧ |(569.7 : ℝ) - 570| ≤ 0.5 ∧ |(41.7 : ℝ) - 42| ≤ 0.5 := by
  refine ⟨by norm_num, ?_, by norm_num [dSok], ?_, ?_, ?_⟩ <;> (try rw [dSok]) <;> rw [abs_le] <;> constructor <;> norm_num

/-- Primer 2, koraka 1 in 2: Carnotova meja 0,632 (na 0,0005) in izgubljeno delo 232 MJ (na 0,5 MJ).
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#primer2-izgubljeno
besedilo: »Izgubljeno delo: $W_\mathrm{izg} = 632\,\mathrm{MJ} - 400\,\mathrm{MJ} = 232\,\mathrm{MJ}$.« -/
theorem primer2_izg : |(1 - 303 / 823 : ℝ) - 0.632| ≤ 0.0005 ∧ (632 : ℝ) - 400 = 232 ∧ |(1 - 303 / 823) * 1000 - 400 - (232 : ℝ)| ≤ 0.5 := by
  refine ⟨?_, by norm_num, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num

/-- Primer 2, korak 3: Q_C = −600 MJ, ΔS_skup ≈ 0,765 MJ/K (na 0,0005) in T_C ΔS_skup je natanko izgubljeno delo.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#primer2-entropija
besedilo: »$$\Delta S_\mathrm{skup} = -\frac{1000}{823}\,\mathrm{MJ/K} + \frac{600}{303}\,\mathrm{MJ/K} \approx 0{,}765\,\mathrm{MJ/K}$$« -/
theorem primer2_S (QC : ℝ) (h : Stroj 1000 QC (-400)) : QC = -600 ∧ dSrez 1000 QC 823 303 = -(1000 / 823) + 600 / 303 ∧
    |dSrez 1000 QC 823 303 - 0.765| ≤ 0.0005 ∧ |303 * 0.765 - (232 : ℝ)| ≤ 0.5 ∧
    303 * dSrez 1000 QC 823 303 = (1 - 303 / 823) * 1000 - 400 := by
  have e : QC = -600 := by linarith [(izkoristek _ _ _ h).1]
  subst e
  refine ⟨rfl, by rw [dSrez]; ring, ?_, ?_, by rw [dSrez]; norm_num⟩
  · rw [dSrez, abs_le]; constructor <;> norm_num
  · rw [abs_le]; constructor <;> norm_num

example := primer2_S (-600) ⟨by norm_num, by norm_num [Prvi]⟩

/-- Primer 2, korak 4: nova meja 0,653, delež 0,633 (na 0,0005) in delo ≈ 413 MJ (na 0,5 MJ).
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#primer2-nova-zlitina
besedilo: »$$0{,}653 \cdot 0{,}633 \cdot 1000\,\mathrm{MJ} \approx 413\,\mathrm{MJ}$$« -/
theorem primer2_nova : |(1 - 303 / 873 : ℝ) - 0.653| ≤ 0.0005 ∧ |(400 / 632 : ℝ) - 0.633| ≤ 0.0005 ∧
    |0.653 * 0.633 * 1000 - (413 : ℝ)| ≤ 0.5 ∧ |(1 - 303 / 873) * (400 / ((1 - 303 / 823) * 1000)) * 1000 - (413 : ℝ)| ≤ 0.5 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num

/-- Primer 2, odgovor: 13 MJ več je dobre 3 % od 400 MJ.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#primer2-odgovor
besedilo: »nova zlitina prinese okoli $13\,\mathrm{MJ}$ več na vsakih $1000\,\mathrm{MJ}$ toplote, torej dobre $3\,\%$ več elektrike iz istega goriva.« -/
theorem primer2_odgovor : (413 : ℝ) - 400 = 13 ∧ (0.03 : ℝ) < 13 / 400 ∧ (13 / 400 : ℝ) < 0.035 := by norm_num

/-- Primer 3, korak 1: Carnotova meja 0,207 (na 0,0005); A jo presega, B ne.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#primer3-meja
besedilo: »Carnotova meja: $\eta_\mathrm{max} = 1 - \frac{288{,}15}{363{,}15} \approx 0{,}207$. Ponudba A jo presega.« -/
theorem primer3_meja : K 90 = 363.15 ∧ K 15 = 288.15 ∧ |1 - K 15 / K 90 - 0.207| ≤ 0.0005 ∧ 1 - K 15 / K 90 < 0.30 ∧ 0.12 < 1 - K 15 / K 90 := by
  refine ⟨by norm_num [K], by norm_num [K], ?_, by norm_num [K], by norm_num [K]⟩
  rw [K, K, abs_le]; constructor <;> norm_num

/-- Primer 3, korak 2: stroj A z η = 0,30 bi pri Q_H = 3600 kJ oddal −2520 kJ, skupna entropija bi padla za 1,17 kJ/K (na 0,005), zato ne obstaja.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#primer3-ponudba-a
besedilo: »$$\Delta S_\mathrm{skup} = -\frac{3600}{363{,}15}\,\mathrm{kJ/K} + \frac{2520}{288{,}15}\,\mathrm{kJ/K} \approx -1{,}17\,\mathrm{kJ/K}$$« -/
theorem primer3_A (QC W : ℝ) (h : Stroj 3600 QC W) (hη : eta W 3600 = 0.30) : QC = -2520 ∧
    dSrez 3600 QC 363.15 288.15 = -(3600 / 363.15) + 2520 / 288.15 ∧ |dSrez 3600 QC 363.15 288.15 - -1.17| ≤ 0.005 ∧
    ¬0 ≤ dSrez 3600 QC 363.15 288.15 := by
  have e : QC = -2520 := by have := (izkoristek _ _ _ h).2; rw [hη] at this; linarith
  subst e
  refine ⟨rfl, by rw [dSrez]; ring, ?_, by norm_num [dSrez]⟩
  rw [dSrez, abs_le]; constructor <;> norm_num

example := primer3_A (-2520) (-1080) ⟨by norm_num, by norm_num [Prvi]⟩ (by norm_num [eta])

/-- Primer 3, korak 3: za B je Q_C = −3168 kJ in skupna entropija naraste za 1,08 kJ/K (na 0,005).
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#primer3-ponudba-b
besedilo: »$$\Delta S_\mathrm{skup} = -\frac{3600}{363{,}15}\,\mathrm{kJ/K} + \frac{3168}{288{,}15}\,\mathrm{kJ/K} \approx 1{,}08\,\mathrm{kJ/K}$$« -/
theorem primer3_B (QC W : ℝ) (h : Stroj 3600 QC W) (hη : eta W 3600 = 0.12) : QC = -3168 ∧
    dSrez 3600 QC 363.15 288.15 = -(3600 / 363.15) + 3168 / 288.15 ∧ |dSrez 3600 QC 363.15 288.15 - 1.08| ≤ 0.005 ∧
    0 ≤ dSrez 3600 QC 363.15 288.15 := by
  have e : QC = -3168 := by have := (izkoristek _ _ _ h).2; rw [hη] at this; linarith
  subst e
  refine ⟨rfl, by rw [dSrez]; ring, ?_, by norm_num [dSrez]⟩
  rw [dSrez, abs_le]; constructor <;> norm_num

example := primer3_B (-3168) (-432) ⟨by norm_num, by norm_num [Prvi]⟩ (by norm_num [eta])

/-- Primer 3, korak 4: izgubljeno delo 311 kJ (na 0,5 kJ), to je 0,087 kWh (na 0,0005) na kWh toplote.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#primer3-izgubljeno
besedilo: »Izgubljeno delo: $W_\mathrm{izg} = 288{,}15 \cdot 1{,}081\,\mathrm{kJ} \approx 311\,\mathrm{kJ}$, kar je približno $0{,}087\,\mathrm{kWh}$ na kilovatno uro toplote.« -/
theorem primer3_izg : |288.15 * 1.081 - (311 : ℝ)| ≤ 0.5 ∧ |288.15 * dSrez 3600 (-3168) 363.15 288.15 - 311| ≤ 0.5 ∧
    |288.15 * dSrez 3600 (-3168) 363.15 288.15 / 3600 - 0.087| ≤ 0.0005 := by
  refine ⟨?_, ?_, ?_⟩ <;> (try rw [dSrez]) <;> rw [abs_le] <;> constructor <;> norm_num

/-- Primer 3, koraka 5 in 6: prihodek 2160 € na leto, doba vračila 4,5 leta.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#primer3-vracilo
besedilo: »Letni prihodek B: $20 \cdot 6000 \cdot 0{,}12 = 14\,400$ kWh, vredno $14\,400 \cdot 0{,}15 = 2160$ €.« -/
theorem primer3_vracilo : (20 * 6000 * 0.12 : ℝ) = 14400 ∧ (14400 * 0.15 : ℝ) = 2160 ∧ (9720 / 2160 : ℝ) = 4.5 := by norm_num

/-- Primer 3, odgovor: B dosega 58 % Carnotove meje (na 0,5 odstotne točke).
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#primer3-odgovor
besedilo: »B je izvedljiva, dosega $58\,\%$ Carnotove meje in se povrne v $4{,}5$ leta (brez vzdrževanja in obresti).« -/
theorem primer3_odgovor : |0.12 / (1 - 288.15 / 363.15) - (0.58 : ℝ)| ≤ 0.005 ∧ (9720 / (20 * 6000 * 0.12 * 0.15) : ℝ) = 4.5 := by
  refine ⟨?_, by norm_num⟩
  rw [abs_le]; constructor <;> norm_num

/-- Primer 3, tretja možnost: kot toplota 0,08 €, kot elektrika le 0,018 €.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#primer3-toplota
besedilo: »je kilovatna ura vroče vode kot toplota vredna $0{,}08$ €, kot elektrika iz naprave B pa le $0{,}12 \cdot 0{,}15 = 0{,}018$ €.« -/
theorem primer3_toplota : (0.12 * 0.15 : ℝ) = 0.018 ∧ (0.018 : ℝ) < 0.08 := by norm_num

/-- Primer 4, obrazca: pri stalni ΔC_p je d(ΔH)/dT = ΔC_p in d(ΔS)/dT = ΔC_p/T, pri T_m pa ΔS = ΔH/T_m.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#primer4-obrazca
besedilo: »$\Delta H(T) = \Delta H(T_\mathrm{m}) + \Delta C_p(T - T_\mathrm{m})$« -/
theorem primer4_obrazca (H Sr : ℝ → ℝ) (dC Tm T : ℝ) (hm : 0 < Tm) (hT : 0 < T) (hH : ∀ t, 0 < t → HasDerivAt H dC t)
    (hS : ∀ t, 0 < t → HasDerivAt Sr (dC / t) t) (h0 : Sr Tm = H Tm / Tm) :
    H T = H Tm + dC * (T - Tm) ∧ Sr T = H Tm / Tm + dC * Real.log (T / Tm) := by
  have p : ∀ t ∈ Set.uIcc Tm T, 0 < t := fun t ht => lt_of_lt_of_le (lt_min hm hT) ht.1
  have a := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t ht => hH t (p t ht)) (by simp : IntervalIntegrable (fun _ => dC) volume Tm T)
  have b := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t ht => hS t (p t ht))
    (ContinuousOn.div continuousOn_const continuousOn_id fun t ht => (p t ht).ne').intervalIntegrable
  rw [intervalIntegral.integral_const, smul_eq_mul] at a
  rw [int_c _ _ _ hm hT] at b
  exact ⟨by linarith, by linarith⟩

example := primer4_obrazca (fun t => t) (fun t => Real.log t + 1) 1 1 2 one_pos two_pos (fun t _ => hasDerivAt_id' t)
  (fun t ht => by simpa using (Real.hasDerivAt_log ht.ne').add_const 1) (by norm_num)

/-- Primer 4, koraka 1 in 2: entropija razvitja pri 348 K in pri 298 K (na 0,0005 kJ/(mol K)).
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#primer4-entropija
besedilo: »$$\Delta S = 1{,}4626 - 0{,}9772 \approx 0{,}485\,\mathrm{kJ\,mol^{-1}\,K^{-1}}$$« -/
theorem primer4_S : |(509 / 348 : ℝ) - 1.4626| ≤ 0.00005 ∧ |6.3 * Real.log (298 / 348) - -0.9772| ≤ 0.00005 ∧ |(1.4626 - 0.9772 : ℝ) - 0.485| ≤ 0.0005 ∧
    |509 / 348 + 6.3 * Real.log (298 / 348) - 0.485| ≤ 0.0005 := by
  have := lnC
  refine ⟨by rw [abs_le]; constructor <;> norm_num, ?_, by rw [abs_le]; constructor <;> norm_num, ?_⟩ <;> rw [abs_le] <;> constructor <;> linarith

/-- Primer 4, korak 3: entalpija razvitja pri 298 K.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#primer4-entalpija
besedilo: »$$\Delta H = 509 + 6{,}3 \cdot (298 - 348) = 194\,\mathrm{kJ/mol}$$« -/
theorem primer4_H : (509 + 6.3 * (298 - 348) : ℝ) = 194 := by norm_num

/-- Primer 4, odgovor: skupna entropija je negativna, −0,166 (na 0,0005), zato razvitje pri 298 K ni spontano.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#primer4-odgovor
besedilo: »$\Delta S_\mathrm{ok} = -\frac{194}{298} \approx -0{,}651\,\mathrm{kJ\,mol^{-1}\,K^{-1}}$, skupaj $0{,}485 - 0{,}651 = -0{,}166\,\mathrm{kJ\,mol^{-1}\,K^{-1}}$. Vsota je negativna, zato razvitje pri $25\,^\circ\mathrm{C}$ ni spontano« -/
theorem primer4_odgovor : |dSok 194 298 - -0.651| ≤ 0.0005 ∧ (0.485 : ℝ) - 0.651 = -0.166 ∧
    |509 / 348 + 6.3 * Real.log (298 / 348) + dSok 194 298 - -0.166| ≤ 0.0005 ∧
    0 < 509 / 348 + 6.3 * Real.log (298 / 348) ∧ ¬Drugi (509 / 348 + 6.3 * Real.log (298 / 348)) 194 298 := by
  have := lnC
  refine ⟨by rw [dSok, abs_le]; constructor <;> norm_num, by norm_num, ?_, by linarith, ?_⟩
  · rw [dSok, abs_le]; constructor <;> linarith
  · rw [Drugi, not_le]; linarith

/-! ## Pogoste napake -/

/-- Pri ireverzibilni spremembi je dejanska Q/T_ok manjša od ΔS sistema.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#premajhna-toplota
besedilo: »Pri ireverzibilni spremembi dejanska $Q/T_\mathrm{ok}$ pove, kaj se zgodi z okolico, za sistem pa je premajhna.« -/
theorem premajhna (dS Q Tok : ℝ) (h : Drugi dS Q Tok) (hi : dS ≠ Q / Tok) : Q / Tok < dS ∧ 0 < dS + dSok Q Tok := by
  have : Q / Tok < dS := lt_of_le_of_ne h hi.symm
  exact ⟨this, by rw [(skupna dS Q Tok).1]; linarith⟩

example := premajhna 1 0 1 (by norm_num [Drugi]) (by norm_num)

/-- Stopinje Celzija v Carnotovi formuli dajo 0,83 (na 0,005) namesto 0,207; razmerje se s premikom ničle spremeni.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#celzij
besedilo: »Izraz $1 - 15/90 = 0{,}83$ je napačen, ker razmerje temperatur nima smisla na lestvici s poljubno ničlo. Pretvori v kelvine: $0{,}207$.« -/
theorem celzij : |(1 - 15 / 90 : ℝ) - 0.83| ≤ 0.005 ∧ |1 - K 15 / K 90 - 0.207| ≤ 0.0005 ∧ (15 / 90 : ℝ) ≠ K 15 / K 90 :=
  ⟨by rw [abs_le]; constructor <;> norm_num, primer3_meja.2.2.1, by norm_num [K]⟩

/-- Sunkovito adiabatno razširjanje proti stalnemu tlaku p₂ < p₁ (bilanca nC_V(T₂−T₁) = −p₂(V₂−V₁)): entropija plina naraste.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#sunkovita-adiabata
besedilo: »Pri sunkovitem adiabatnem razširjanju entropija plina naraste.« -/
theorem sunkovita (n R CV T₁ T₂ p₁ p₂ V₁ V₂ : ℝ) (hn : 0 < n) (hR : 0 < R) (hC : 0 < CV) (t₁ : 0 < T₁) (q₂ : 0 < p₂) (hp : p₂ < p₁)
    (e₁ : V₁ = n * R * T₁ / p₁) (e₂ : V₂ = n * R * T₂ / p₂) (h : n * CV * (T₂ - T₁) = -p₂ * (V₂ - V₁)) :
    0 < dSplin n R CV T₁ V₁ T₂ V₂ := by
  have q₁ := q₂.trans hp
  have c : 0 < CV + R := by positivity
  have r0 : 0 < p₂ / p₁ := div_pos q₂ q₁
  have r1 : p₂ / p₁ < 1 := (div_lt_one q₁).2 hp
  have k : T₂ / T₁ = 1 + R / (CV + R) * (p₂ / p₁ - 1) := by
    have a : p₂ * V₂ = n * R * T₂ := by rw [e₂]; field_simp
    have b : p₂ * V₁ = n * R * T₁ * (p₂ / p₁) := by rw [e₁]; field_simp
    have u : n * ((CV + R) * T₂) = n * (T₁ * (CV + R * (p₂ / p₁))) := by linear_combination h - a + b
    have u' := mul_left_cancel₀ hn.ne' u
    rw [div_eq_iff t₁.ne']
    have : T₂ = T₁ * (CV + R * (p₂ / p₁)) / (CV + R) := by rw [eq_div_iff c.ne']; linarith
    rw [this]; field_simp; ring
  have w0 : 0 < R / (CV + R) := by positivity
  have w1 : R / (CV + R) < 1 := (div_lt_one c).2 (by linarith)
  have b := rpow_one_add_lt_one_add_mul_self (s := p₂ / p₁ - 1) (by linarith) (by linarith) w0 w1
  rw [add_sub_cancel, ← k] at b
  have z : 0 < T₂ / T₁ := (Real.rpow_pos_of_pos r0 _).trans b
  have t₂ : 0 < T₂ := by rw [div_pos_iff_of_pos_right t₁] at z; exact z
  have l := Real.log_lt_log (Real.rpow_pos_of_pos r0 _) b
  rw [Real.log_rpow r0] at l
  rw [plin_tlak n R CV (CV + R) T₁ T₂ p₁ p₂ V₁ V₂ rfl (by positivity) t₁ t₂ q₁ q₂ e₁ e₂]
  have m := mul_lt_mul_of_pos_left l (mul_pos hn c)
  have : n * (CV + R) * (R / (CV + R) * Real.log (p₂ / p₁)) = n * R * Real.log (p₂ / p₁) := by field_simp
  linarith

example := sunkovita 1 1 1 4 3 2 1 2 3 one_pos one_pos one_pos (by norm_num) one_pos (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Za izpit -/

/-- Naloga 1, koraki 2 do 5: entropija vode po nadomestni poti (vsak člen in vsota na 0,005 oziroma 0,01 J/K).
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#naloga1-voda
besedilo: »$$\Delta S = 2{,}81 - 22{,}00 - 1{,}41 = -20{,}60\,\mathrm{J/K}$$« -/
theorem naloga1_voda : |(∫ T in (263.15 : ℝ)..273.15, 1 * 75.3 / T) - 2.81| ≤ 0.005 ∧ |-(6010 / 273.15) - (-22.00 : ℝ)| ≤ 0.005 ∧
    |(∫ T in (273.15 : ℝ)..263.15, 1 * 37.7 / T) - -1.41| ≤ 0.005 ∧ (2.81 : ℝ) - 22.00 - 1.41 = -20.60 ∧
    |(∫ T in (263.15 : ℝ)..273.15, 1 * 75.3 / T) + -(6010 / 273.15) + (∫ T in (273.15 : ℝ)..263.15, 1 * 37.7 / T) - -20.60| ≤ 0.005 := by
  have := lnA
  rw [segrevanje _ _ _ _ (by norm_num) (by norm_num), segrevanje _ _ _ _ (by norm_num) (by norm_num), lnA']
  refine ⟨?_, ?_, ?_, by norm_num, ?_⟩ <;> rw [abs_le] <;> constructor <;> linarith

/-- Naloga 1, korak 6: entalpija po isti poti.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#naloga1-entalpija
besedilo: »$$\Delta H = 75{,}3 \cdot 10 - 6010 - 37{,}7 \cdot 10 = -5634\,\mathrm{J}$$« -/
theorem naloga1_H : (273.15 - 263.15 : ℝ) = 10 ∧ (75.3 * 10 - 6010 - 37.7 * 10 : ℝ) = -5634 := by norm_num

/-- Naloga 1, koraki 7 do 9: polica prejme 21,41 J/K, skupaj 0,81 J/K > 0 (na 0,005), čeprav entropija vode pade.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#naloga1-odgovor
besedilo: »Odgovor: skupna entropija naraste za $0{,}81\,\mathrm{J/K}$. Zmrzovanje je spontano, čeprav entropija vode pade.« -/
theorem naloga1_odgovor (dS : ℝ)
    (h : dS = (∫ T in (263.15 : ℝ)..273.15, 1 * 75.3 / T) + -(6010 / 273.15) + (∫ T in (273.15 : ℝ)..263.15, 1 * 37.7 / T)) :
    |dSok (-5634) 263.15 - 21.41| ≤ 0.005 ∧ (21.41 : ℝ) - 20.60 = 0.81 ∧ |dS + dSok (-5634) 263.15 - 0.81| ≤ 0.005 ∧
      0 < dS + dSok (-5634) 263.15 ∧ dS < 0 := by
  have := lnA
  rw [int_c _ _ _ (by norm_num) (by norm_num), int_c _ _ _ (by norm_num) (by norm_num), lnA'] at h
  rw [dSok, h]
  refine ⟨by rw [abs_le]; constructor <;> norm_num, by norm_num, ?_, by linarith, by linarith⟩
  rw [abs_le]; constructor <;> linarith

example := naloga1_odgovor _ rfl

/-- Naloga 2, koraka 1 in 2: voda mase m odda mc(T₁ − T₀), okolica prejme Q₀, delo je razlika (prvi zakon, `hW`). Drugi zakon omeji delo z W_max, enačaj velja
natanko pri ΔS_skup = 0, ko okolica prejme T₀mc ln(T₁/T₀).
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#naloga2-najvecje-delo
besedilo: »$$W_\mathrm{max} = mc\left[(T_1 - T_0) - T_0\ln\frac{T_1}{T_0}\right]$$« -/
theorem naloga2 (m c T₀ T₁ Q₀ W dS : ℝ) (h₀ : 0 < T₀) (h₁ : 0 < T₁) (hS : dS = ∫ T in T₁..T₀, m * c / T)
    (hW : W = m * c * (T₁ - T₀) - Q₀) (h2 : 0 ≤ dS + Q₀ / T₀) :
    dS = -(m * c * Real.log (T₁ / T₀)) ∧ W ≤ m * c * ((T₁ - T₀) - T₀ * Real.log (T₁ / T₀)) ∧
      (W = m * c * ((T₁ - T₀) - T₀ * Real.log (T₁ / T₀)) ↔ dS + Q₀ / T₀ = 0) ∧
      (dS + Q₀ / T₀ = 0 ↔ Q₀ = T₀ * (m * c) * Real.log (T₁ / T₀)) := by
  have e : dS = -(m * c * Real.log (T₁ / T₀)) := by rw [hS, int_c _ _ _ h₁ h₀, ← inv_div T₁ T₀, Real.log_inv]; ring
  have k : m * c * ((T₁ - T₀) - T₀ * Real.log (T₁ / T₀)) - W = T₀ * (dS + Q₀ / T₀) := by rw [hW, e]; field_simp; ring
  have := mul_nonneg h₀.le h2
  refine ⟨e, by linarith, ⟨fun x => ?_, fun x => by rw [x] at k; linarith⟩, ⟨fun x => ?_, fun x => by rw [e, x]; field_simp; ring⟩⟩
  · have : T₀ * (dS + Q₀ / T₀) = 0 := by linarith
    exact (mul_eq_zero.1 this).resolve_left h₀.ne'
  · have : Q₀ / T₀ = m * c * Real.log (T₁ / T₀) := by linarith
    rw [div_eq_iff h₀.ne'] at this; linarith

example := naloga2 1 1 1 2 1 0 (-Real.log 2) one_pos two_pos
  (by rw [int_c _ _ _ two_pos one_pos, one_div, Real.log_inv]; ring) (by norm_num) (by linarith [Real.log_two_lt_d9])

/-- Naloga 2, koraki 3 do 5: 313,5 MJ, 278,6 MJ in 34,9 MJ (na 0,05 MJ), to je 9,7 kWh (na 0,05).
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#naloga2-vrednost
besedilo: »$$W_\mathrm{max} = 313{,}5\,\mathrm{MJ} - 278{,}6\,\mathrm{MJ} = 34{,}9\,\mathrm{MJ}$$« -/
theorem naloga2_vrednost : (1000 * 4180 * 75 : ℝ) = 313.5 * 10 ^ 6 ∧
    |288.15 * 1000 * 4180 * Real.log (363.15 / 288.15) / 10 ^ 6 - 278.6| ≤ 0.05 ∧ (313.5 : ℝ) - 278.6 = 34.9 ∧
    |1000 * 4180 * ((363.15 - 288.15) - 288.15 * Real.log (363.15 / 288.15)) / 10 ^ 6 - 34.9| ≤ 0.05 ∧ |(34.9 / 3.6 : ℝ) - 9.7| ≤ 0.05 := by
  have := lnB
  refine ⟨by norm_num, ?_, by norm_num, ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num <;> linarith

/-- Naloga 2, odgovor: delež 11,1 % (na 0,05 odstotne točke) je pod Carnotovo mejo 20,7 %.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#naloga2-odgovor
besedilo: »Odgovor: dobimo največ $34{,}9\,\mathrm{MJ}$, torej $11{,}1\,\%$ toplote.« -/
theorem naloga2_odgovor : |((363.15 - 288.15) - 288.15 * Real.log (363.15 / 288.15)) / (363.15 - 288.15) - 0.111| ≤ 0.0005 ∧
    |(1 - 288.15 / 363.15 : ℝ) - 0.207| ≤ 0.0005 := by
  have := lnB
  constructor <;> rw [abs_le] <;> constructor <;> norm_num <;> linarith

/-- Naloga 2, sklep: za vsako ohlajanje s T₁ na T₀ < T₁ je delež W_max/(mc(T₁ − T₀)) manjši od Carnotove meje; meja z nižjo vročo temperaturo
je nižja.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#naloga2-carnot-prevec
besedilo: »Carnotova meja $20{,}7\,\%$ velja le za prvi joule; ko se voda ohlaja, se vroča temperatura niža in vsak naslednji joule je manj vreden.« -/
theorem naloga2_prevec (T₀ T₁ : ℝ) (h₀ : 0 < T₀) (h : T₀ < T₁) :
    ((T₁ - T₀) - T₀ * Real.log (T₁ / T₀)) / (T₁ - T₀) < 1 - T₀ / T₁ ∧ ∀ T, T₀ < T → T < T₁ → 1 - T₀ / T < 1 - T₀ / T₁ := by
  have t := h₀.trans h
  have l := Real.log_lt_sub_one_of_pos (div_pos h₀ t) ((div_lt_one t).2 h).ne
  rw [← inv_div T₁ T₀, Real.log_inv, inv_div] at l
  refine ⟨?_, fun T a b => ?_⟩
  · rw [div_lt_iff₀ (sub_pos.2 h)]
    have m := mul_lt_mul_of_pos_left l h₀
    have : (1 - T₀ / T₁) * (T₁ - T₀) = (T₁ - T₀) - T₀ * (1 - T₀ / T₁) := by field_simp
    rw [this]; linarith
  · have := div_lt_div_of_pos_left h₀ (h₀.trans a) b
    linarith

example := (naloga2_prevec 1 3 one_pos (by norm_num)).2 2 (by norm_num) (by norm_num)

/-- Naloga 3 (b), 2. korak: na izotermi je ΔU = 0, delo −∫ nRT/V dV, zato je Q = nRT ln(V₂/V₁).
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#naloga3-izotermi
besedilo: »(b) Pri izotermah je $\Delta U = 0$, zato je $Q_\mathrm{H} = nRT_\mathrm{H}\ln\frac{V_B}{V_A}$ in $Q_\mathrm{C} = nRT_\mathrm{C}\ln\frac{V_D}{V_C}$.« -/
theorem naloga3_izoterma (n R T V₁ V₂ Q : ℝ) (h₁ : 0 < V₁) (h₂ : 0 < V₂) (h : Prvi 0 Q (-∫ V in V₁..V₂, n * R * T / V)) :
    Q = n * R * T * Real.log (V₂ / V₁) := by
  rw [Prvi, int_c _ _ _ h₁ h₂] at h; linarith

example := naloga3_izoterma 1 1 1 1 2 _ one_pos two_pos (add_neg_cancel _).symm

/-- Naloga 3 (b), 3. korak: iz enačb adiabat sledi enako razmerje prostornin.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#naloga3-adiabati
besedilo: »Enačbi delimo in dobimo $\frac{V_B}{V_A} = \frac{V_C}{V_D}$.« -/
theorem naloga3_adiabati (TH TC γ VA VB VC VD : ℝ) (hH : 0 < TH) (hC : 0 < TC) (hγ : 1 < γ) (a : 0 < VA) (b : 0 < VB) (c : 0 < VC)
    (d : 0 < VD) (h₁ : TH * VB ^ (γ - 1) = TC * VC ^ (γ - 1)) (h₂ : TH * VA ^ (γ - 1) = TC * VD ^ (γ - 1)) : VB / VA = VC / VD := by
  have l₁ := congrArg Real.log h₁
  have l₂ := congrArg Real.log h₂
  rw [Real.log_mul hH.ne' (by positivity), Real.log_mul hC.ne' (by positivity), Real.log_rpow b, Real.log_rpow c] at l₁
  rw [Real.log_mul hH.ne' (by positivity), Real.log_mul hC.ne' (by positivity), Real.log_rpow a, Real.log_rpow d] at l₂
  refine Real.log_injOn_pos (Set.mem_Ioi.2 (by positivity)) (Set.mem_Ioi.2 (by positivity)) ?_
  rw [Real.log_div b.ne' a.ne', Real.log_div c.ne' d.ne']
  exact mul_left_cancel₀ (sub_pos.2 hγ).ne' (by linear_combination l₁ - l₂)

example := naloga3_adiabati 2 1 2 1 2 4 2 two_pos one_pos (by norm_num) one_pos two_pos (by norm_num) two_pos (by norm_num) (by norm_num)

/-- Naloga 3 (b), 4. korak: izkoristek Carnotovega kroga brez entropije, 1 − T_C/T_H (V_A < V_B). Enačbi reverzibilnih adiabat sta predpostavki
(dokazani v lekciji o prvem zakonu, `adiabata_TV`).
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#naloga3-izkoristek
besedilo: »Izkoristek je $\eta = 1 + \frac{Q_\mathrm{C}}{Q_\mathrm{H}} = 1 - \frac{T_\mathrm{C}}{T_\mathrm{H}}$.« -/
theorem naloga3_izkoristek (n R TH TC γ VA VB VC VD QH QC W : ℝ) (hK : 0 < n * R) (hH : 0 < TH) (hC : 0 < TC) (hγ : 1 < γ) (a : 0 < VA)
    (b : VA < VB) (c : 0 < VC) (d : 0 < VD) (h₁ : TH * VB ^ (γ - 1) = TC * VC ^ (γ - 1)) (h₂ : TH * VA ^ (γ - 1) = TC * VD ^ (γ - 1))
    (hQH : Prvi 0 QH (-∫ V in VA..VB, n * R * TH / V)) (hQC : Prvi 0 QC (-∫ V in VC..VD, n * R * TC / V)) (hW : Prvi 0 (QH + QC) W) :
    Real.log (VD / VC) = -Real.log (VB / VA) ∧ QC / QH = -(TC / TH) ∧ eta W QH = 1 - TC / TH := by
  have b0 := a.trans b
  have r := naloga3_adiabati TH TC γ VA VB VC VD hH hC hγ a b0 c d h₁ h₂
  have l : Real.log (VD / VC) = -Real.log (VB / VA) := by rw [r, ← Real.log_inv, inv_div]
  have eH := naloga3_izoterma n R TH VA VB QH a b0 hQH
  have eC := naloga3_izoterma n R TC VC VD QC c d hQC
  have p : 0 < Real.log (VB / VA) := Real.log_pos ((one_lt_div a).2 b)
  have q : 0 < QH := by rw [eH]; positivity
  have u : QC / QH = -(TC / TH) := by
    rw [eC, eH, l]
    rw [show n * R * TC * -Real.log (VB / VA) = n * R * Real.log (VB / VA) * -TC by ring,
      show n * R * TH * Real.log (VB / VA) = n * R * Real.log (VB / VA) * TH by ring, mul_div_mul_left _ _ (by positivity), neg_div]
  exact ⟨l, u, by rw [(izkoristek QH QC W ⟨q, hW⟩).2, u]; ring⟩

example := naloga3_izkoristek 1 1 2 1 2 1 2 4 2 (Real.log 2 * 2) (-Real.log 2) (-Real.log 2) (by norm_num) two_pos one_pos (by norm_num)
  one_pos (by norm_num) (by norm_num) two_pos (by norm_num) (by norm_num)
  (by rw [Prvi, int_c _ _ _ one_pos two_pos]; norm_num; ring)
  (by rw [Prvi, int_c _ _ _ (by norm_num) two_pos, show (2 / 4 : ℝ) = 2⁻¹ by norm_num, Real.log_inv]; ring) (by rw [Prvi]; ring)

/-- Naloga 3 (c): beljakovina ob zvijanju odda toploto (Q < 0) in s tem poveča entropijo okolice; tudi pri ΔS < 0 je skupna lahko pozitivna.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#naloga3-beljakovina
besedilo: »Pri zvijanju odda toploto in s tem poveča entropijo okolice, molekule vode ob nepolarnih delih pa postanejo gibljivejše. Pogoj je le $\Delta S_\mathrm{skup} > 0$.« -/
theorem naloga3c (Q Tok : ℝ) (hT : 0 < Tok) (hQ : Q < 0) : 0 < dSok Q Tok ∧ ∃ dS : ℝ, dS < 0 ∧ 0 < dS + dSok Q Tok := by
  have p : 0 < dSok Q Tok := div_pos (neg_pos.2 hQ) hT
  exact ⟨p, -(dSok Q Tok / 2), by linarith, by linarith⟩

example := naloga3c (-1) 1 one_pos (by norm_num)

/-! ## Na sliki in uporaba v stroki -/

/-- Diagram T(S): toplota je ∫ T dS; za pravokotnik je delo (T_H − T_C)ΔS, širina ΔS se krajša, η = 1 doseže šele pri T_C = 0.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#pravokotnik
besedilo: »Zgornja ploščina raste, spodnja se manjša, nikoli pa ne izgine: do $\eta = 1$ bi prišel šele pri $T_\mathrm{C} = 0\,\mathrm{K}$.« -/
theorem pravokotnik (TH TC S₁ S₂ : ℝ) (hH : 0 < TH) (hS : S₁ < S₂) :
    (∫ _ in S₁..S₂, TH) - (∫ _ in S₁..S₂, TC) = (TH - TC) * (S₂ - S₁) ∧
    ((∫ _ in S₁..S₂, TH) - ∫ _ in S₁..S₂, TC) / (∫ _ in S₁..S₂, TH) = 1 - TC / TH ∧ (1 - TC / TH = 1 ↔ TC = 0) := by
  have := (sub_pos.2 hS).ne'
  simp only [intervalIntegral.integral_const, smul_eq_mul]
  refine ⟨by ring, by field_simp, ?_⟩
  constructor
  · intro h
    have : TC / TH = 0 := by linarith
    exact (div_eq_zero_iff.1 this).resolve_right hH.ne'
  · intro h; rw [h]; simp

example := pravokotnik 2 1 0 1 two_pos one_pos

/-- Resnični krog v diagramu T(S), včrtan v pravokotnik med T_C in T_H: zgornja meja Tz ≤ T_H, spodnja Ts ≥ T_C in vsaj ena se vogalu
odmakne. Izkoristek 1 − ∫Ts/∫Tz je manjši od Carnotovega.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#vcrtan-krog
besedilo: »Vsak je včrtan v pravokotnik med svojo najvišjo in najnižjo temperaturo, zato je njegov izkoristek manjši.« -/
theorem vcrtan (Tz Ts : ℝ → ℝ) (TH TC S₁ S₂ : ℝ) (hC : 0 < TC) (hH : 0 < TH) (hS : S₁ < S₂) (cz : ContinuousOn Tz (Set.Icc S₁ S₂))
    (cs : ContinuousOn Ts (Set.Icc S₁ S₂)) (hz : ∀ S ∈ Set.Icc S₁ S₂, 0 < Tz S ∧ Tz S ≤ TH) (hs : ∀ S ∈ Set.Icc S₁ S₂, TC ≤ Ts S)
    (hne : ∃ S ∈ Set.Icc S₁ S₂, Tz S < TH ∨ TC < Ts S) : 1 - (∫ S in S₁..S₂, Ts S) / (∫ S in S₁..S₂, Tz S) < 1 - TC / TH := by
  have iz := cz.intervalIntegrable_of_Icc (μ := volume) hS.le
  have is := cs.intervalIntegrable_of_Icc (μ := volume) hS.le
  have p : 0 < ∫ S in S₁..S₂, Tz S := intervalIntegral.intervalIntegral_pos_of_pos_on iz
    (fun x hx => (hz x (Set.Ioo_subset_Icc_self hx)).1) hS
  have a := intervalIntegral.integral_mono_on hS.le iz (by simp : IntervalIntegrable (fun _ => TH) volume S₁ S₂) fun x hx => (hz x hx).2
  have b := intervalIntegral.integral_mono_on hS.le (by simp : IntervalIntegrable (fun _ => TC) volume S₁ S₂) is hs
  have key : TC * (∫ S in S₁..S₂, Tz S) < (∫ S in S₁..S₂, Ts S) * TH := by
    obtain ⟨S, m, h | h⟩ := hne
    · have a' := intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt hS cz continuousOn_const
        (fun x hx => (hz x (Set.Ioc_subset_Icc_self hx)).2) ⟨S, m, h⟩
      simp only [intervalIntegral.integral_const, smul_eq_mul] at a' b
      nlinarith [mul_lt_mul_of_pos_left a' hC, mul_le_mul_of_nonneg_left b hH.le]
    · have b' := intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt hS continuousOn_const cs
        (fun x hx => hs x (Set.Ioc_subset_Icc_self hx)) ⟨S, m, h⟩
      simp only [intervalIntegral.integral_const, smul_eq_mul] at a b'
      nlinarith [mul_le_mul_of_nonneg_left a hC.le, mul_lt_mul_of_pos_left b' hH]
  have := (div_lt_div_iff₀ hH p).2 key
  linarith

example := vcrtan (fun _ => 2) (fun _ => 1) 3 1 0 1 one_pos (by norm_num) one_pos continuousOn_const continuousOn_const
  (fun _ _ => by norm_num) (fun _ _ => le_rfl) ⟨0, by norm_num, Or.inl (by norm_num)⟩

/-- Izkoristek pri največji moči (obrazec 1 − √(T_C/T_H) je podatek modela): za 838 K in 298 K 40 % namesto 64 % (na 0,5 odstotne točke).
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#najvecja-moc
besedilo: »Za elektrarno med $838\,\mathrm{K}$ in $298\,\mathrm{K}$ je to $40\,\%$ namesto Carnotovih $64\,\%$« -/
theorem najvecja_moc : |1 - √(298 / 838) - 0.40| ≤ 0.005 ∧ |(1 - 298 / 838 : ℝ) - 0.64| ≤ 0.005 := by
  have a : (0.595 : ℝ) ≤ √(298 / 838) := Real.le_sqrt_of_sq_le (by norm_num)
  have b : √(298 / 838) ≤ (0.605 : ℝ) := Real.sqrt_le_iff.2 ⟨by norm_num, by norm_num⟩
  exact ⟨abs_le.2 ⟨by linarith, by linarith⟩, by rw [abs_le]; constructor <;> norm_num⟩

/-- Negotovost baze v DNA: štiri enako pogoste dajo 2 bita, ena sama 0.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#dna
besedilo: »Če so vse štiri baze enako pogoste, dobimo $2$ bita, če je baza vedno ista, $0$.« -/
theorem dna : -∑ _i : Fin 4, (1 / 4 : ℝ) * Real.logb 2 (1 / 4) = 2 ∧
    ∀ j : Fin 4, -∑ i : Fin 4, (if i = j then (1 : ℝ) else 0) * Real.logb 2 (if i = j then 1 else 0) = 0 := by
  have e : Real.logb 2 (1 / 4) = -2 := by
    rw [show (1 / 4 : ℝ) = 2 ^ (-2 : ℝ) by rw [Real.rpow_neg (by norm_num)]; norm_num, Real.logb_rpow (by norm_num) (by norm_num)]
  constructor
  · rw [e]; norm_num
  · intro j
    rw [neg_eq_zero]
    refine Finset.sum_eq_zero fun i _ => ?_
    split_ifs <;> simp

/-- Pet kovin v enakih deležih: −R Σ x ln x = R ln 5 ≈ 13,4 J/(mol K) (na 0,05).
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#zlitine
besedilo: »Če pomešamo pet kovin v enakih deležih, je entropija mešanja v idealnem približku $R\ln 5 \approx 13{,}4\,\mathrm{J\,mol^{-1}\,K^{-1}}$.« -/
theorem zlitine : -(1 * R0) * ∑ _i : Fin 5, (1 / 5 : ℝ) * Real.log (1 / 5) = R0 * Real.log 5 ∧ |R0 * Real.log 5 - 13.4| ≤ 0.05 := by
  have := ln5
  constructor
  · rw [one_div, Real.log_inv, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]; push_cast; ring
  · rw [R0, abs_le]; constructor <;> linarith

/-! ## Preveri se -/

/-- Preveri se, krog v diagramu T(S): delo je ploščina 450 kJ, prejeta toplota 1350 kJ, oddana 900 kJ.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#preveri-diagram
besedilo: »Delo je ploščina kroga: $(450 - 300)\,\mathrm{K} \cdot (5 - 2)\,\mathrm{kJ/K} = 450\,\mathrm{kJ}$.« -/
theorem preveri_diagram : (∫ _ in (2 : ℝ)..5, (450 : ℝ)) - (∫ _ in (2 : ℝ)..5, (300 : ℝ)) = (450 - 300) * (5 - 2) ∧
    ((450 - 300) * (5 - 2) : ℝ) = 450 ∧ (∫ _ in (2 : ℝ)..5, (450 : ℝ)) = 1350 ∧ (∫ _ in (2 : ℝ)..5, (300 : ℝ)) = 900 := by
  simp only [intervalIntegral.integral_const, smul_eq_mul]; norm_num

/-- Preveri se, sežigalnica: 500 °C in 20 °C, meja 0,62 (na 0,005).
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#preveri-sezigalnica
besedilo: »$1 - \frac{293}{773} \approx 0{,}62$. Dejanski izkoristek je zaradi ireverzibilnosti opazno manjši.« -/
theorem preveri_sezigalnica : |(1 - 293 / 773 : ℝ) - 0.62| ≤ 0.005 ∧ |1 - K 20 / K 500 - 0.62| ≤ 0.005 := by
  constructor <;> (try rw [K, K]) <;> rw [abs_le] <;> constructor <;> norm_num

/-- Preveri se: vsak stroj mora hladnemu rezervoarju oddati toploto (Q_C < 0) in z njo vsaj prejeto entropijo Q_H/T_H; izkoristek je pod 1.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#preveri-oddana-entropija
besedilo: »Po krogu mora biti entropija stroja spet enaka. Delo entropije ne prenaša, zato jo stroj lahko odda le s toploto.« -/
theorem preveri_oddana (QH QC W TH TC : ℝ) (hH : 0 < TH) (hC : 0 < TC) (h : Stroj QH QC W) (h2 : 0 ≤ dSrez QH QC TH TC) :
    QH / TH ≤ -QC / TC ∧ QC < 0 ∧ eta W QH < 1 := by
  have p := div_pos h.prejme hH
  have a : QH / TH ≤ -QC / TC := by rw [neg_div]; unfold dSrez at h2; linarith
  have b : QC < 0 := by
    have := lt_of_lt_of_le p a
    rw [div_pos_iff_of_pos_right hC] at this; linarith
  exact ⟨a, b, by rw [(izkoristek QH QC W h).2]; linarith [div_neg_of_neg_of_pos b h.prejme]⟩

example := preveri_oddana 3 (-2) (-1) 2 1 two_pos one_pos ⟨by norm_num, by norm_num [Prvi]⟩ (by norm_num [dSrez])

/-- Preveri se: reverzibilni stroj z η = 0,40 in T_C = 300 K prejema toploto pri 500 K.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#preveri-vroca-temperatura
besedilo: »$\frac{T_\mathrm{C}}{T_\mathrm{H}} = 0{,}60$, torej $T_\mathrm{H} = \frac{300\,\mathrm{K}}{0{,}60} = 500\,\mathrm{K}$.« -/
theorem preveri_vroca (TH : ℝ) (h : 0 < TH) : (1 - 300 / TH = 0.40 ↔ 300 / TH = 0.60) ∧ (300 / TH = 0.60 ↔ TH = 300 / 0.60) ∧
    (300 / 0.60 : ℝ) = 500 := by
  refine ⟨⟨fun k => by linarith, fun k => by linarith⟩, ?_, by norm_num⟩
  rw [div_eq_iff h.ne', eq_div_iff (by norm_num)]
  constructor <;> intro k <;> linarith

example := preveri_vroca 500 (by norm_num)

/-- Preveri se, kristalizacija: pri ΔS < 0 in ΔS − Q/T_ok > 0 je Q < 0 in entropija okolice naraste bolj, kot sistema pade.
trditev: UNI-ULFKKT-FIZKEM/drugi-zakon-termodinamike#preveri-kristalizacija
besedilo: »Spontanost zahteva $\Delta S - Q/T_\mathrm{ok} > 0$. Pri $\Delta S < 0$ mora biti $Q < 0$, torej je kristalizacija takrat eksotermna.« -/
theorem preveri_kristalizacija (dS Q Tok : ℝ) (hT : 0 < Tok) (hS : dS < 0) (h : 0 < dS - Q / Tok) : Q < 0 ∧ -dS < dSok Q Tok := by
  refine ⟨?_, by rw [(skupna dS Q Tok).1]; linarith⟩
  by_contra k
  have := div_nonneg (not_lt.1 k) hT.le
  linarith

example := preveri_kristalizacija (-1) (-2) 1 one_pos (by norm_num) (by norm_num)

end Evklid.Lekcije.UNI_ULFKKT_FIZKEM.DrugiZakonTermodinamike
