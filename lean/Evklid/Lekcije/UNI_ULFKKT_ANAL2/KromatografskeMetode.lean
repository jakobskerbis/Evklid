/-
vir: content/lessons/UNI-ULFKKT-ANAL2/kromatografske-metode.md
sha256: 726ca928207a0066c9cb7b1db6d836b065461a889e5fbab38440f89bcd06a5c3
Model: časi v min, dolžine kolone v m, koncentracije v mg/L, površine vrhov v mAU·s kot realna števila; enote so izpuščene. `lg` je log₁₀.
Predpostavke (zakoni in poenostavitve lekcije): vsaka snov zase prepusti delež svetlobe 10^(−εbc) in deleži se množijo; porazdelitveno ravnotežje je hitro, zato snov potuje s hitrostjo
u · (delež množine v mobilni fazi) (`Kolona`); vrh je Gaussova krivulja; pri isti vrsti kolone sta t_R in N sorazmerna z dolžino, širina pa je 4 t_R/√N (`Podaljsek`); odziv detektorja je
linearen, y = a + b c. Purnellova enačba velja pri enakih širinah w₁ = w₂ = 4 t_R,2/√N (lekcija: približno enakih). »≈« je dokazan z mejo pol enote zadnjega zapisanega mesta (kjer meja ni
taka, jo pove opis izreka). Računi so iz podatkov nalog; kjer lekcija vstavi vmesne zaokrožene vrednosti, je to povedano.
Ni v Leanu: razlogi za ločbo (polarnost, temperatura, parni tlak, difuzija), izbira tehnike GC ali HPLC in detektorja, lastnosti nosilnega plina, preglednica s tipičnimi kolonami, odziv FID,
temperaturni program in gradient, spektra benzena in toluena, opis vrha z ramo, uporaba v stroki. »Ločena do bazne linije« je dogovorjena meja R_s ≥ 1,5.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.UNI_ULFKKT_ANAL2.KromatografskeMetode

open MeasureTheory Set Filter

local notation "lg" => Real.logb 10

/-! ## Vsota absorbanc -/

/-- Prepuščeni deleži svetlobe 10^(−ε b c) se množijo, zato je absorbanca −log T vsota prispevkov vseh snovi (poljubno mnogo jih je).
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#vsota-absorbanc
besedilo: »$$A = b\,(\varepsilon_1 c_1 + \varepsilon_2 c_2 + \dots)$$« -/
theorem vsota_absorbanc {ι : Type*} (s : Finset ι) (b A : ℝ) (ε c : ι → ℝ) (h : A = -lg (∏ i ∈ s, (10 : ℝ) ^ (-(ε i * b * c i)))) : A = b * ∑ i ∈ s, ε i * c i := by
  rw [h, ← Real.rpow_sum_of_pos (by norm_num), Real.logb_rpow (by norm_num) (by norm_num), Finset.sum_neg_distrib, neg_neg, Finset.mul_sum]
  exact Finset.sum_congr rfl fun i _ => by ring

example := vsota_absorbanc (Finset.range 2) 1 _ (fun _ => 1) (fun _ => 1) rfl

/-- Iz ene vsote dveh neznank ni mogoče določiti: k vsakemu paru pozitivnih koncentracij obstaja drug pozitiven par z enako absorbanco.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#ena-vsota
besedilo: »Iz ene vsote ne razbereš dveh neznank« -/
theorem ena_vsota (b ε1 ε2 c1 c2 : ℝ) (h1 : 0 < ε1) (h2 : 0 < ε2) (h3 : 0 < c1) (h4 : 0 < c2) : ∃ d1 d2 : ℝ, 0 < d1 ∧ 0 < d2 ∧ d1 ≠ c1 ∧ d2 ≠ c2 ∧ b * (ε1 * d1 + ε2 * d2) = b * (ε1 * c1 + ε2 * c2) := by
  have p : 0 < ε1 * c1 / (2 * ε2) := by positivity
  refine ⟨c1 / 2, c2 + ε1 * c1 / (2 * ε2), by positivity, by positivity, by intro h; linarith, by intro h; linarith, ?_⟩
  field_simp; ring

example := ena_vsota 1 1 1 1 1 one_pos one_pos one_pos one_pos

/-! ## Retencija -/

/-- Kolona dolžine L: mobilna faza teče s hitrostjo u; snov (koncentraciji cS, cM v fazah s prostorninama VS, VM) ima povprečno hitrost u · (delež množine v mobilni fazi), v času tR prepotuje L;
tM je čas mobilne faze. -/
structure Kolona (cS cM VS VM L u tM tR : ℝ) : Prop where
  hS : 0 ≤ cS
  hM : 0 < cM
  hVS : 0 < VS
  hVM : 0 < VM
  hL : 0 < L
  hu : 0 < u
  mrtvi : u * tM = L
  pot : u * (cM * VM / (cM * VM + cS * VS)) * tR = L

/-- pomozno -/
theorem Kolona.osnove {cS cM VS VM L u tM tR : ℝ} (k : Kolona cS cM VS VM L u tM tR) : 0 < tM ∧ tM = L / u ∧ cM * VM / (cM * VM + cS * VS) = 1 / (1 + cS / cM * VS / VM) ∧
    tR = tM * (1 + cS / cM * VS / VM) ∧ (tR - tM) / tM = cS / cM * VS / VM := by
  obtain ⟨a, b, c, d, e, f, g, h⟩ := k
  have t : tM = L / u := by rw [eq_div_iff f.ne', ← g]; ring
  have t0 : 0 < tM := by rw [t]; positivity
  have q : cM * VM / (cM * VM + cS * VS) = 1 / (1 + cS / cM * VS / VM) := by
    have : 0 < cM * VM + cS * VS := by positivity
    have : 0 < 1 + cS / cM * VS / VM := by positivity
    field_simp
  have r : tR = tM * (1 + cS / cM * VS / VM) := by
    have p : 0 < 1 + cS / cM * VS / VM := by positivity
    rw [q, ← g] at h
    have h' : 1 / (1 + cS / cM * VS / VM) * tR = tM := mul_left_cancel₀ f.ne' (by rw [← h]; ring)
    rw [← h']; field_simp
  exact ⟨t0, t, q, r, by rw [r]; field_simp; ring⟩

/-- pomozno -/
theorem kPrica (x : ℝ) (hx : 0 ≤ x) : Kolona x 1 1 1 1 1 1 (1 + x) := ⟨hx, one_pos, one_pos, one_pos, one_pos, one_pos, by norm_num, by
  have : 0 < 1 + x := by linarith
  simp only [one_mul, mul_one]; field_simp⟩

/-- pomozno -/
theorem kasneje {cS cM cS' cM' VS VM L u tM tR tR' : ℝ} (k : Kolona cS cM VS VM L u tM tR) (k' : Kolona cS' cM' VS VM L u tM tR') : cS / cM < cS' / cM' ↔ tR < tR' := by
  have p := k.hVS; have q := k.hVM
  rw [k.osnove.2.2.2.1, k'.osnove.2.2.2.1, mul_lt_mul_iff_right₀ k.osnove.1, add_lt_add_iff_left, div_lt_div_iff_of_pos_right q, mul_lt_mul_iff_left₀ p]

/-- V isti koloni izide kasneje natanko snov z večjim porazdelitvenim koeficientom K = c_S/c_M.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#vecji-k-kasneje
besedilo: »Snov z večjim $K$ preživi več časa vezana, zato pride iz kolone kasneje.« -/
theorem vecji_k_kasneje (cS cM cS' cM' VS VM L u tM tR tR' : ℝ) (k : Kolona cS cM VS VM L u tM tR) (k' : Kolona cS' cM' VS VM L u tM tR') : cS / cM < cS' / cM' ↔ tR < tR' := kasneje k k'

example := vecji_k_kasneje _ _ _ _ _ _ _ _ _ _ _ (kPrica 1 zero_le_one) (kPrica 2 zero_le_two)

/-- Snov, ki je v stacionarni fazi ni (c_S = 0), in samo ta, izide v mrtvem času.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#mrtvi-cas
besedilo: »Snov, ki se sploh ne zadržuje, pride ven v **mrtvem času** $t_\mathrm{M}$.« -/
theorem mrtvi_cas (cS cM VS VM L u tM tR : ℝ) (k : Kolona cS cM VS VM L u tM tR) : cS = 0 ↔ tR = tM := by
  have o := k.osnove; have h1 := k.hM; have h2 := k.hVS; have h3 := k.hVM; have h4 := o.1
  constructor
  · intro h; rw [o.2.2.2.1, h]; simp
  · intro h; have e := o.2.2.2.2; rw [h, sub_self, zero_div] at e
    have := e.symm; field_simp at this; simpa [h2.ne'] using this

example := (mrtvi_cas _ _ _ _ _ _ _ _ (kPrica 0 le_rfl)).1 rfl

/-- Iz hitrosti u · (delež v mobilni fazi): k = (t_R − t_M)/t_M = K V_S/V_M in t_R = t_M(1 + k).
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#retencijski-faktor
besedilo: »*Definicija:* $k = (t_\mathrm{R} - t_\mathrm{M})/t_\mathrm{M}$. *Trditev:* naj bosta $V_\mathrm{S}$ in $V_\mathrm{M}$ prostornini stacionarne in mobilne faze v koloni in naj se porazdelitveno ravnotežje vzpostavlja hitro; potem je $k = K\,V_\mathrm{S}/V_\mathrm{M}$ in $t_\mathrm{R} = t_\mathrm{M}(1 + k)$« -/
theorem retencijski_faktor (cS cM VS VM L u tM tR K k : ℝ) (o : Kolona cS cM VS VM L u tM tR) (hK : K = cS / cM) (hk : k = (tR - tM) / tM) : k = K * VS / VM ∧ tR = tM * (1 + k) := by
  rw [hk, o.osnove.2.2.2.2, hK]; exact ⟨rfl, o.osnove.2.2.2.1⟩

example := retencijski_faktor _ _ _ _ _ _ _ _ _ _ (kPrica 1 zero_le_one) rfl rfl

/-- Izpeljava: delež v mobilni fazi, povprečna hitrost, t_M = L/u in k kot razmerje množin ter razmerje časov v stacionarni in mobilni fazi (čas v mobilni fazi je delež · t_R = t_M).
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#retencija-izpeljava
besedilo: »V njej je delež množine $\dfrac{c_\mathrm{M}V_\mathrm{M}}{c_\mathrm{M}V_\mathrm{M} + c_\mathrm{S}V_\mathrm{S}} = \dfrac{1}{1 + KV_\mathrm{S}/V_\mathrm{M}}$, tolikšen je tudi delež časa, ko se molekula giblje s hitrostjo mobilne faze $u$. Povprečna hitrost snovi je zato $u/(1 + KV_\mathrm{S}/V_\mathrm{M})$ in $t_\mathrm{R} = t_\mathrm{M}(1 + KV_\mathrm{S}/V_\mathrm{M})$, kjer je $t_\mathrm{M} = L/u$ in $L$ dolžina kolone. Ker je $KV_\mathrm{S}/V_\mathrm{M} = c_\mathrm{S}V_\mathrm{S}/(c_\mathrm{M}V_\mathrm{M})$, je $k$ razmerje množin snovi v stacionarni in mobilni fazi; v tem razmerju sta tudi časa, ki ju molekula preživi v eni in drugi fazi.« -/
theorem retencija_izpeljava (cS cM VS VM L u tM tR K d : ℝ) (o : Kolona cS cM VS VM L u tM tR) (hK : K = cS / cM) (hd : d = cM * VM / (cM * VM + cS * VS)) :
    d = 1 / (1 + K * VS / VM) ∧ L / tR = u / (1 + K * VS / VM) ∧ tM = L / u ∧ tR = tM * (1 + K * VS / VM) ∧ K * VS / VM = cS * VS / (cM * VM) ∧ d * tR = tM ∧
      (tR - d * tR) / (d * tR) = K * VS / VM := by
  obtain ⟨t0, t, q, r, z⟩ := o.osnove
  rw [← hK] at q r z
  have h1 := o.hM; have h2 := o.hVS; have h3 := o.hVM; have h4 := o.hu; have h5 := o.hL; have h6 := o.hS
  have p : 0 < 1 + K * VS / VM := by rw [hK]; positivity
  have e : d * tR = tM := by rw [hd, q, r]; rw [mul_left_comm, one_div_mul_cancel p.ne', mul_one]
  refine ⟨hd.trans q, ?_, t, r, by rw [hK]; field_simp, e, by rw [e]; exact z⟩
  rw [r, t]; field_simp

example := retencija_izpeljava _ _ _ _ _ _ _ _ _ _ (kPrica 1 zero_le_one) rfl rfl

/-- Selektivnost: razmerje retencijskih faktorjev je razmerje porazdelitvenih koeficientov; α ≥ 1 natanko tedaj, ko snov 2 ne izide prej.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#selektivnost
besedilo: »**Selektivnost** para snovi je $\alpha = k_2/k_1 = K_2/K_1$, kjer je snov 2 tista, ki izide kasneje ($\alpha \ge 1$).« -/
theorem selektivnost (cS cM cS' cM' VS VM L u tM t1 t2 k1 k2 : ℝ) (o : Kolona cS cM VS VM L u tM t1) (o' : Kolona cS' cM' VS VM L u tM t2) (h : 0 < cS) (h1 : k1 = (t1 - tM) / tM) (h2 : k2 = (t2 - tM) / tM) :
    k2 / k1 = cS' / cM' / (cS / cM) ∧ (1 ≤ k2 / k1 ↔ t1 ≤ t2) := by
  have a := o.hM; have b := o.hVS; have c := o.hVM; have d := o'.hM; have t0 := o.osnove.1
  have k0 : 0 < k1 := by rw [h1, o.osnove.2.2.2.2]; positivity
  constructor
  · rw [h1, h2, o.osnove.2.2.2.2, o'.osnove.2.2.2.2]; field_simp
  · rw [le_div_iff₀ k0, one_mul, h1, h2, div_le_div_iff_of_pos_right t0, sub_le_sub_iff_right]

example := selektivnost _ _ _ _ _ _ _ _ _ _ _ _ _ (kPrica 1 zero_le_one) (kPrica 2 zero_le_two) one_pos rfl rfl

/-! ## Gaussov vrh -/

/-- Gaussov vrh z višino 1, sredino m in standardnim odklonom σ. -/
noncomputable def gauss (m σ t : ℝ) : ℝ := Real.exp (-(t - m) ^ 2 / (2 * σ ^ 2))
/-- Naklon Gaussovega vrha. -/
noncomputable def gauss1 (m σ t : ℝ) : ℝ := -(t - m) / σ ^ 2 * gauss m σ t
/-- Tangenta na Gaussov vrh v točki s. -/
noncomputable def tangenta (m σ s t : ℝ) : ℝ := gauss m σ s + gauss1 m σ s * (t - s)

/-- pomozno -/
theorem odvod1 {m σ : ℝ} (hσ : 0 < σ) (t : ℝ) : HasDerivAt (gauss m σ) (gauss1 m σ t) t := by
  have h := (((((hasDerivAt_id t).sub_const m).pow 2).neg).div_const (2 * σ ^ 2)).exp
  refine h.congr_deriv ?_
  simp only [gauss1, gauss, id, Pi.pow_apply, Pi.neg_apply]; field_simp; ring_nf

/-- pomozno -/
theorem odvod2 {m σ : ℝ} (hσ : 0 < σ) (t : ℝ) : HasDerivAt (gauss1 m σ) (((t - m) ^ 2 - σ ^ 2) / σ ^ 4 * gauss m σ t) t := by
  have h := ((((hasDerivAt_id t).sub_const m).neg).div_const (σ ^ 2)).mul (odvod1 (m := m) hσ t)
  refine h.congr_deriv ?_
  simp only [gauss1, id, Pi.neg_apply]; field_simp; ring

/-- pomozno -/
theorem tangenti {m σ : ℝ} (hσ : 0 < σ) (t : ℝ) : (tangenta m σ (m + σ) t = 0 ↔ t = m + 2 * σ) ∧ (tangenta m σ (m - σ) t = 0 ↔ t = m - 2 * σ) := by
  have p : 0 < gauss m σ (m + σ) := Real.exp_pos _; have q : 0 < gauss m σ (m - σ) := Real.exp_pos _
  constructor
  · have : tangenta m σ (m + σ) t = gauss m σ (m + σ) * ((m + 2 * σ - t) / σ) := by unfold tangenta gauss1; field_simp; ring
    rw [this, mul_eq_zero, or_iff_right p.ne', div_eq_zero_iff, or_iff_left hσ.ne', sub_eq_zero, eq_comm]
  · have : tangenta m σ (m - σ) t = gauss m σ (m - σ) * ((t - (m - 2 * σ)) / σ) := by unfold tangenta gauss1; field_simp; ring
    rw [this, mul_eq_zero, or_iff_right q.ne', div_eq_zero_iff, or_iff_left hσ.ne', sub_eq_zero]

/-- Drugi odvod Gaussovega vrha je nič natanko pri m ± σ (prevoja); tangenti v prevojih sekata bazno linijo pri m ± 2σ, razdalja je w = 4σ, zato N = (t_R/σ)² = 16 (t_R/w)².
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#sirina-tangenti
besedilo: »**Širina na bazni liniji** $w$ iz tangent v prevojih je $4\sigma$, zato je $N = 16\,(t_\mathrm{R}/w)^2$« -/
theorem sirina_tangenti (m σ : ℝ) (hσ : 0 < σ) :
    (∀ t, HasDerivAt (gauss m σ) (gauss1 m σ t) t ∧ ∃ g, HasDerivAt (gauss1 m σ) g t ∧ (g = 0 ↔ t = m + σ ∨ t = m - σ)) ∧
      ∀ t1 t2 w, tangenta m σ (m - σ) t1 = 0 → tangenta m σ (m + σ) t2 = 0 → w = t2 - t1 → w = 4 * σ ∧ (m / σ) ^ 2 = 16 * (m / w) ^ 2 := by
  refine ⟨fun t => ⟨odvod1 hσ t, _, odvod2 hσ t, ?_⟩, fun t1 t2 w h1 h2 h => ?_⟩
  · have e0 : gauss m σ t ≠ 0 := (Real.exp_pos _).ne'
    rw [mul_eq_zero, or_iff_left e0, div_eq_zero_iff, or_iff_left (by positivity), sub_eq_zero, sq_eq_sq_iff_eq_or_eq_neg]
    constructor <;> rintro (h | h) <;> [left; right; left; right] <;> linarith
  · have e : w = 4 * σ := by rw [h, (tangenti hσ t2).1.1 h2, (tangenti hσ t1).2.1 h1]; ring
    exact ⟨e, by rw [e]; field_simp; norm_num⟩

example := (sirina_tangenti 1 1 one_pos).2 _ _ _ ((tangenti one_pos _).2.2 rfl) ((tangenti one_pos _).1.2 rfl) rfl

/-- pomozno -/
theorem polovica {m σ : ℝ} (hσ : 0 < σ) (t : ℝ) : gauss m σ t = 1 / 2 ↔ t = m + σ * √(2 * Real.log 2) ∨ t = m - σ * √(2 * Real.log 2) := by
  have l : 0 ≤ 2 * Real.log 2 := by have := Real.log_two_gt_d9; linarith
  have : gauss m σ t = 1 / 2 ↔ (t - m) ^ 2 = (σ * √(2 * Real.log 2)) ^ 2 := by
    rw [gauss, ← Real.exp_log (show (0 : ℝ) < 1 / 2 by norm_num), Real.exp_eq_exp, one_div, Real.log_inv, div_eq_iff (by positivity), mul_pow, Real.sq_sqrt l]
    constructor <;> intro h <;> linarith
  rw [this, sq_eq_sq_iff_eq_or_eq_neg]
  constructor <;> rintro (h | h) <;> [left; right; left; right] <;> linarith

/-- pomozno -/
theorem k2355 : 2.354 < 2 * √(2 * Real.log 2) ∧ 2 * √(2 * Real.log 2) < 2.355 := by
  have a := Real.log_two_gt_d9; have b := Real.log_two_lt_d9
  have c : 1.1774 < √(2 * Real.log 2) := Real.lt_sqrt_of_sq_lt (by norm_num at a ⊢; linarith)
  have d : √(2 * Real.log 2) < 1.17745 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num at b ⊢; linarith)
  constructor <;> linarith

/-- pomozno -/
theorem k554 : (2 * √(2 * Real.log 2)) ^ 2 = 8 * Real.log 2 ∧ |8 * Real.log 2 - 5.54| < 0.0055 := by
  have a := Real.log_two_gt_d9; have b := Real.log_two_lt_d9
  constructor
  · rw [mul_pow, Real.sq_sqrt (by linarith)]; ring
  · rw [abs_lt]; constructor <;> linarith

/-- Višini 1/2 Gaussovega vrha sta natanko pri m ± σ√(2 ln 2), zato je w₁/₂ = 2√(2 ln 2) σ ≈ 2,355 σ in N = 8 ln 2 · (t_R/w₁/₂)². Natančno je 8 ln 2 = 5,5452; dokazana razlika do 5,54 je pod 0,0055.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#sirina-polovicna
besedilo: »s širino na polovični višini $w_{1/2} = 2{,}355\,\sigma$ je $N \approx 5{,}54\,(t_\mathrm{R}/w_{1/2})^2$« -/
theorem sirina_polovicna (m σ t1 t2 w : ℝ) (hσ : 0 < σ) (h : t1 < t2) (h1 : gauss m σ t1 = 1 / 2) (h2 : gauss m σ t2 = 1 / 2) (hw : w = t2 - t1) :
    w = 2 * √(2 * Real.log 2) * σ ∧ |2 * √(2 * Real.log 2) - 2.355| < 0.001 ∧ (m / σ) ^ 2 = 8 * Real.log 2 * (m / w) ^ 2 ∧ |8 * Real.log 2 - 5.54| < 0.0055 := by
  have k := k2355
  have p : 0 < σ * √(2 * Real.log 2) := mul_pos hσ (by linarith)
  have e : w = 2 * √(2 * Real.log 2) * σ := by
    rcases (polovica hσ t1).1 h1 with a | a <;> rcases (polovica hσ t2).1 h2 with b | b <;> linarith
  refine ⟨e, by rw [abs_lt]; constructor <;> linarith, ?_, k554.2⟩
  have q : 0 < 2 * √(2 * Real.log 2) := by linarith
  rw [e, ← k554.1]; field_simp

example := sirina_polovicna 0 1 (0 - 1 * √(2 * Real.log 2)) (0 + 1 * √(2 * Real.log 2)) _ one_pos (by linarith [k2355.1]) ((polovica one_pos _).2 (Or.inr rfl)) ((polovica one_pos _).2 (Or.inl rfl)) rfl

/-- Vrh s t_R = 4,20 min in w = 4σ = 0,28 min ima 3600 teoretskih podov.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#podi-zgled
besedilo: »Za vrh s $t_\mathrm{R} = 4{,}20\,\mathrm{min}$ in $w = 0{,}28\,\mathrm{min}$ je $N = 16 \cdot 15^2 = 3600$.« -/
theorem podi_zgled (σ : ℝ) (h : 0.28 = 4 * σ) : (4.20 / σ) ^ 2 = 16 * (4.20 / 0.28) ^ 2 ∧ (4.20 / 0.28 : ℝ) = 15 ∧ (4.20 / σ) ^ 2 = 3600 := by
  have : σ = 0.07 := by norm_num at h ⊢; linarith
  rw [this]; norm_num

example := podi_zgled 0.07 (by norm_num)

/-! ## Ločljivost -/

/-- Ločljivost dveh vrhov s sredinama t₁, t₂ in širinama w₁, w₂ na bazni liniji. -/
noncomputable def Rs (t1 t2 w1 w2 : ℝ) : ℝ := 2 * (t2 - t1) / (w1 + w2)

/-- Ločljivost je razdalja med sredinama, deljena s povprečno širino; ne spremeni se, če vse čase izrazimo v drugi enoti.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#locljivost
besedilo: »$$R_\mathrm{s} = \frac{2\,(t_\mathrm{R,2} - t_\mathrm{R,1})}{w_1 + w_2}$$« -/
theorem locljivost (t1 t2 w1 w2 : ℝ) : 2 * (t2 - t1) / (w1 + w2) = (t2 - t1) / ((w1 + w2) / 2) ∧ ∀ e, e ≠ 0 → Rs (e * t1) (e * t2) (e * w1) (e * w2) = Rs t1 t2 w1 w2 := by
  refine ⟨by rw [div_div_eq_mul_div]; ring, fun e he => ?_⟩
  unfold Rs; rw [← mul_add, ← mul_sub, mul_left_comm, mul_div_mul_left _ _ he]

example := (locljivost 1 2 1 1).2 60 (by norm_num)

/-- pomozno -/
theorem rep {r r' : ℝ → ℝ} (hd : ∀ x, 2 ≤ x → HasDerivAt r (r' x) x) (h0 : ∀ x, 2 ≤ x → 0 ≤ r x ∧ r x ≤ 1) (hn : ∀ x, 2 ≤ x → 0 ≤ x * r x - r' x) :
    IntegrableOn (fun x => (x * r x - r' x) * Real.exp (-x ^ 2 / 2)) (Ioi 2) ∧ ∫ x in Ioi (2 : ℝ), (x * r x - r' x) * Real.exp (-x ^ 2 / 2) = r 2 * Real.exp (-2) := by
  have e : ∀ x, 2 ≤ x → HasDerivAt (fun x => -(r x * Real.exp (-x ^ 2 / 2))) ((x * r x - r' x) * Real.exp (-x ^ 2 / 2)) x := fun x hx => by
    have k := ((hd x hx).mul ((((hasDerivAt_id x).pow 2).neg.div_const 2).exp)).neg
    refine k.congr_deriv ?_
    simp only [id, Pi.pow_apply, Pi.neg_apply]; ring
  have t : Tendsto (fun x => -(r x * Real.exp (-x ^ 2 / 2))) atTop (nhds 0) := by
    rw [← neg_zero]; refine Tendsto.neg ?_
    refine squeeze_zero' (eventually_atTop.2 ⟨2, fun x hx => mul_nonneg (h0 x hx).1 (Real.exp_pos _).le⟩) (eventually_atTop.2 ⟨2, fun x hx => ?_⟩) Real.tendsto_exp_neg_atTop_nhds_zero
    calc r x * Real.exp (-x ^ 2 / 2) ≤ 1 * Real.exp (-x ^ 2 / 2) := mul_le_mul_of_nonneg_right (h0 x hx).2 (Real.exp_pos _).le
      _ ≤ Real.exp (-x) := by rw [one_mul]; exact Real.exp_le_exp.2 (by nlinarith)
  have i := integrableOn_Ioi_deriv_of_nonneg' (a := 2) (fun x hx => e x hx) (fun x hx => mul_nonneg (hn x (le_of_lt hx)) (Real.exp_pos _).le) t
  refine ⟨i, ?_⟩
  rw [integral_Ioi_of_hasDerivAt_of_tendsto' (fun x hx => e x hx) i t]
  norm_num

/-- pomozno -/
theorem rep_meje : 2 / 5 * Real.exp (-2) ≤ ∫ x in Ioi (2 : ℝ), Real.exp (-x ^ 2 / 2) ∧ ∫ x in Ioi (2 : ℝ), Real.exp (-x ^ 2 / 2) ≤ 3 / 7 * Real.exp (-2) := by
  have ig : IntegrableOn (fun x : ℝ => Real.exp (-x ^ 2 / 2)) (Ioi 2) := by
    have := (integrable_exp_neg_mul_sq (show (0 : ℝ) < 1 / 2 by norm_num)).integrableOn (s := Ioi 2)
    refine this.congr_fun (fun x _ => by dsimp only; congr 1; ring) measurableSet_Ioi
  have a := rep (r := fun x => x / (x ^ 2 + 1)) (r' := fun x => (1 - x ^ 2) / (x ^ 2 + 1) ^ 2) (fun x hx => by
      have k := (hasDerivAt_id x).div (((hasDerivAt_id x).pow 2).add_const (1 : ℝ)) (by simp only [id, Pi.pow_apply]; positivity)
      refine k.congr_deriv ?_
      simp only [id, Pi.pow_apply]; norm_num; congr 1; ring)
    (fun x hx => ⟨by positivity, by rw [div_le_one (by positivity)]; nlinarith⟩)
    (fun x hx => by
      have : x * (x / (x ^ 2 + 1)) - (1 - x ^ 2) / (x ^ 2 + 1) ^ 2 = (x ^ 4 + 2 * x ^ 2 - 1) / (x ^ 2 + 1) ^ 2 := by field_simp; ring
      rw [this]; exact div_nonneg (by nlinarith [sq_nonneg (x ^ 2)]) (by positivity))
  have b := rep (r := fun x => (x ^ 2 + 2) / (x ^ 3 + 3 * x)) (r' := fun x => (2 * x * (x ^ 3 + 3 * x) - (x ^ 2 + 2) * (3 * x ^ 2 + 3)) / (x ^ 3 + 3 * x) ^ 2) (fun x hx => by
      have p : 0 < x := by linarith
      have k := (((hasDerivAt_id x).pow 2).add_const (2 : ℝ)).div (((hasDerivAt_id x).pow 3).add ((hasDerivAt_id x).const_mul (3 : ℝ))) (by simp only [id, Pi.pow_apply, Pi.add_apply]; positivity)
      refine k.congr_deriv ?_
      simp only [id, Pi.pow_apply, Pi.add_apply]; norm_num)
    (fun x hx => by have p : 0 < x := by linarith
                    exact ⟨by positivity, by rw [div_le_one (by positivity)]; nlinarith [mul_pos p p]⟩)
    (fun x hx => by
      have p : 0 < x := by linarith
      have : x * ((x ^ 2 + 2) / (x ^ 3 + 3 * x)) - (2 * x * (x ^ 3 + 3 * x) - (x ^ 2 + 2) * (3 * x ^ 2 + 3)) / (x ^ 3 + 3 * x) ^ 2 = 1 + 6 / (x ^ 3 + 3 * x) ^ 2 := by field_simp; ring
      rw [this]; positivity)
  constructor
  · have : (fun x : ℝ => x / (x ^ 2 + 1)) 2 * Real.exp (-2) = 2 / 5 * Real.exp (-2) := by norm_num
    rw [← this, ← a.2]
    refine setIntegral_mono_on a.1 ig measurableSet_Ioi fun x _ => mul_le_of_le_one_left (Real.exp_pos _).le ?_
    have : x * (x / (x ^ 2 + 1)) - (1 - x ^ 2) / (x ^ 2 + 1) ^ 2 = 1 - 2 / (x ^ 2 + 1) ^ 2 := by field_simp; ring
    rw [this]; linarith [show 0 ≤ 2 / (x ^ 2 + 1) ^ 2 by positivity]
  · have : (fun x : ℝ => (x ^ 2 + 2) / (x ^ 3 + 3 * x)) 2 * Real.exp (-2) = 3 / 7 * Real.exp (-2) := by norm_num
    rw [← this, ← b.2]
    refine setIntegral_mono_on ig b.1 measurableSet_Ioi fun x hx => le_mul_of_one_le_left (Real.exp_pos _).le ?_
    have p : 0 < x := by have : (2 : ℝ) < x := hx
                         linarith
    have : x * ((x ^ 2 + 2) / (x ^ 3 + 3 * x)) - (2 * x * (x ^ 3 + 3 * x) - (x ^ 2 + 2) * (3 * x ^ 2 + 3)) / (x ^ 3 + 3 * x) ^ 2 = 1 + 6 / (x ^ 3 + 3 * x) ^ 2 := by field_simp; ring
    rw [this]; linarith [show 0 ≤ 6 / (x ^ 3 + 3 * x) ^ 2 by positivity]

/-- pomozno -/
theorem e2 : 0.1353 < Real.exp (-2) ∧ Real.exp (-2) < 0.1354 := by
  have a := Real.exp_one_gt_d9; have b := Real.exp_one_lt_d9
  have e : Real.exp (-2) = (Real.exp 1 ^ 2)⁻¹ := by rw [Real.exp_neg, ← Real.exp_nat_mul]; norm_num
  have p := Real.exp_pos 1
  have c : 7.389 < Real.exp 1 ^ 2 := lt_trans (by norm_num) (pow_lt_pow_left₀ a (by norm_num) two_ne_zero)
  have d : Real.exp 1 ^ 2 < 7.3891 := lt_trans (pow_lt_pow_left₀ b p.le two_ne_zero) (by norm_num)
  rw [e]; constructor
  · rw [lt_inv_comm₀ (by norm_num) (by positivity)]; exact d.trans (by norm_num)
  · rw [inv_lt_comm₀ (by positivity) (by norm_num)]; exact lt_trans (by norm_num) c

/-- Pri R_s = 1 in enakih širinah 4σ je razdalja med sredinama 4σ; čez sredino med vrhovoma (2σ od sredine vrha, v enotah σ torej od 2 naprej) sega delež ploščine Gaussovega vrha med 0,015 in 0,025,
torej okrog 2 %. Pri R_s ≥ 1,5 (in samo tedaj) je razdalja vsaj 6σ.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#prekrivanje
besedilo: »Pri $R_\mathrm{s} = 1$ se vrhova prekrivata za okrog $2\,\%$. Pri $R_\mathrm{s} \geq 1{,}5$ sta ločena do bazne linije, kar je cilj pri kvantitativni analizi.« -/
theorem prekrivanje (t1 t2 σ : ℝ) (hσ : 0 < σ) : (Rs t1 t2 (4 * σ) (4 * σ) = 1 ↔ (t2 - t1) / 2 = 2 * σ) ∧
    |(∫ x in Ioi (2 : ℝ), Real.exp (-x ^ 2 / 2)) / (∫ x : ℝ, Real.exp (-x ^ 2 / 2)) - 0.02| < 0.005 ∧ (1.5 ≤ Rs t1 t2 (4 * σ) (4 * σ) ↔ 6 * σ ≤ t2 - t1) := by
  refine ⟨?_, ?_, ?_⟩
  · unfold Rs; rw [div_eq_one_iff_eq (by positivity)]; constructor <;> intro h <;> linarith
  · have g : ∫ x : ℝ, Real.exp (-x ^ 2 / 2) = √(2 * Real.pi) := by
      have := integral_gaussian (1 / 2)
      rw [show Real.pi / (1 / 2) = 2 * Real.pi by ring] at this
      rw [← this]; congr 1; ext x; congr 1; ring
    have p1 := Real.pi_gt_d4; have p2 := Real.pi_lt_d4
    have a : 2.5 < √(2 * Real.pi) := Real.lt_sqrt_of_sq_lt (by norm_num at p1 ⊢; linarith)
    have b : √(2 * Real.pi) < 2.51 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num at p2 ⊢; linarith)
    have c := rep_meje; have d := e2
    have q : 0 < √(2 * Real.pi) := by linarith
    rw [g, abs_lt]; constructor
    · rw [lt_sub_iff_add_lt, lt_div_iff₀ q]; norm_num at *; linarith
    · rw [sub_lt_iff_lt_add, div_lt_iff₀ q]; norm_num at *; linarith
  · unfold Rs; rw [le_div_iff₀ (by positivity)]; constructor <;> intro h <;> linarith

example := prekrivanje 0 4 1 one_pos

/-- Širina na bazni liniji vrha s časom t in N podi. -/
noncomputable def Sir (t N : ℝ) : ℝ := 4 * t / √N

/-- Kolona iste vrste pri različnih dolžinah: za oba vrhova je t_R sorazmeren z L (t = L(1 + k)/u), N = L/H, širina pa 4 t_R/√N. -/
structure Podaljsek (t1 t2 w1 w2 : ℝ → ℝ) : Prop where
  obstaja : ∃ a1 a2 H1 H2 : ℝ, 0 < a1 ∧ 0 < a2 ∧ 0 < H1 ∧ 0 < H2 ∧ ∀ L, 0 < L → t1 L = a1 * L ∧ t2 L = a2 * L ∧ w1 L = Sir (a1 * L) (L / H1) ∧ w2 L = Sir (a2 * L) (L / H2)

/-- pomozno -/
theorem sir_r {a H L L' : ℝ} (hH : 0 < H) (h : 0 < L) (h' : 0 < L') : Sir (a * L') (L' / H) = √(L' / L) * Sir (a * L) (L / H) := by
  have e : L' / H = L' / L * (L / H) := by field_simp
  have q : 0 < √(L' / L) := Real.sqrt_pos.2 (by positivity)
  have q2 : 0 < √(L / H) := Real.sqrt_pos.2 (by positivity)
  have s : √(L' / L) * √(L' / L) = L' / L := Real.mul_self_sqrt (by positivity)
  have hL : L' = √(L' / L) * √(L' / L) * L := by rw [s]; field_simp
  unfold Sir
  rw [e, Real.sqrt_mul (by positivity), mul_div_assoc', div_eq_div_iff (by positivity) (by positivity)]
  linear_combination 4 * a * √(L / H) * hL

/-- pomozno -/
theorem Podaljsek.raste {t1 t2 w1 w2 : ℝ → ℝ} (p : Podaljsek t1 t2 w1 w2) {L L' : ℝ} (h : 0 < L) (h' : 0 < L') :
    t1 L' = L' / L * t1 L ∧ t2 L' = L' / L * t2 L ∧ w1 L' = √(L' / L) * w1 L ∧ w2 L' = √(L' / L) * w2 L ∧ Rs (t1 L') (t2 L') (w1 L') (w2 L') = √(L' / L) * Rs (t1 L) (t2 L) (w1 L) (w2 L) := by
  obtain ⟨a1, a2, H1, H2, h1, h2, h3, h4, k⟩ := p.obstaja
  obtain ⟨x1, x2, x3, x4⟩ := k L h; obtain ⟨y1, y2, y3, y4⟩ := k L' h'
  have z1 : t1 L' = L' / L * t1 L := by rw [x1, y1]; field_simp
  have z2 : t2 L' = L' / L * t2 L := by rw [x2, y2]; field_simp
  have z3 : w1 L' = √(L' / L) * w1 L := by rw [x3, y3]; exact sir_r h3 h h'
  have z4 : w2 L' = √(L' / L) * w2 L := by rw [x4, y4]; exact sir_r h4 h h'
  refine ⟨z1, z2, z3, z4, ?_⟩
  have q : 0 < √(L' / L) := Real.sqrt_pos.2 (by positivity)
  have s : √(L' / L) * √(L' / L) = L' / L := Real.mul_self_sqrt (by positivity)
  have w0 : 0 < w1 L + w2 L := by
    have r1 : 0 < √(L / H1) := Real.sqrt_pos.2 (by positivity)
    have r2 : 0 < √(L / H2) := Real.sqrt_pos.2 (by positivity)
    rw [x3, x4, Sir, Sir]; positivity
  unfold Rs
  rw [z1, z2, z3, z4, ← mul_add, mul_div_assoc', div_eq_div_iff (by positivity) (by positivity)]
  linear_combination -2 * (t2 L - t1 L) * (w1 L + w2 L) * s

/-- pomozno -/
theorem pPrica (a1 a2 H1 H2 : ℝ) (h1 : 0 < a1) (h2 : 0 < a2) (h3 : 0 < H1) (h4 : 0 < H2) :
    Podaljsek (fun L => a1 * L) (fun L => a2 * L) (fun L => Sir (a1 * L) (L / H1)) (fun L => Sir (a2 * L) (L / H2)) := ⟨a1, a2, H1, H2, h1, h2, h3, h4, fun _ _ => ⟨rfl, rfl, rfl, rfl⟩⟩

/-- pomozno -/
theorem k141 : |√2 - 1.41| < 0.005 := by
  have a : 1.41 < √2 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have b : √2 < 1.415 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  rw [abs_lt]; constructor <;> linarith

/-- Dvakratna dolžina: časa in razlika se podvojita, širini zrasteta √2-krat, ločljivost prav tako √2-krat (≈ 1,41).
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#premisli-dolzina
besedilo: »Približno $\sqrt{2} \approx 1{,}41$-krat, ne dvakrat. Retencijska časa in njuna razlika se podvojita. Število podov $N$ se tudi podvoji, širina pa je $w = 4\,t_\mathrm{R}/\sqrt{N}$, torej zraste za $2/\sqrt{2} = \sqrt{2}$. Razlika zraste dvakrat, širina $\sqrt{2}$-krat, razmerje pa $\sqrt{2}$-krat.« -/
theorem premisli_dolzina (t1 t2 w1 w2 : ℝ → ℝ) (p : Podaljsek t1 t2 w1 w2) (L : ℝ) (h : 0 < L) :
    t2 (2 * L) - t1 (2 * L) = 2 * (t2 L - t1 L) ∧ w1 (2 * L) = √2 * w1 L ∧ w2 (2 * L) = √2 * w2 L ∧ 2 / √2 = √2 ∧
      Rs (t1 (2 * L)) (t2 (2 * L)) (w1 (2 * L)) (w2 (2 * L)) = √2 * Rs (t1 L) (t2 L) (w1 L) (w2 L) ∧ |√2 - 1.41| < 0.005 := by
  have k := p.raste h (show 0 < 2 * L by positivity)
  rw [show 2 * L / L = 2 by field_simp] at k
  exact ⟨by rw [k.1, k.2.1]; ring, k.2.2.1, k.2.2.2.1, Real.div_sqrt, k.2.2.2.2, k141⟩

example := premisli_dolzina _ _ _ _ (pPrica 1 2 1 1 one_pos two_pos one_pos one_pos) 1 one_pos

/-- Desna stran Purnellove enačbe. -/
noncomputable def P (N α k : ℝ) : ℝ := √N / 4 * ((α - 1) / α) * (k / (1 + k))

/-- pomozno -/
theorem purnell {t1 t2 tM k1 k2 N w : ℝ} (hM : 0 < tM) (h1 : 0 < k1) (h2 : 0 < k2) (hN : 0 < N) (e1 : k1 = (t1 - tM) / tM) (e2 : k2 = (t2 - tM) / tM) (hw : w = Sir t2 N) :
    Rs t1 t2 w w = (t2 - t1) / w ∧ (t2 - t1) / w = √N / 4 * (tM * (k2 - k1) / (tM * (1 + k2))) ∧ (k2 - k1) / (1 + k2) = (k2 - k1) / k2 * (k2 / (1 + k2)) ∧
      (k2 - k1) / k2 = (k2 / k1 - 1) / (k2 / k1) ∧ Rs t1 t2 w w = P N (k2 / k1) k2 := by
  have q : 0 < √N := Real.sqrt_pos.2 hN
  have a1 : t1 = tM * (1 + k1) := by rw [e1]; field_simp; ring
  have a2 : t2 = tM * (1 + k2) := by rw [e2]; field_simp; ring
  have w0 : 0 < w := by rw [hw, Sir, a2]; positivity
  have r1 : Rs t1 t2 w w = (t2 - t1) / w := by unfold Rs; field_simp; ring
  have r2 : (t2 - t1) / w = √N / 4 * (tM * (k2 - k1) / (tM * (1 + k2))) := by rw [hw, Sir, a1, a2]; field_simp; ring
  have r3 : (k2 - k1) / (1 + k2) = (k2 - k1) / k2 * (k2 / (1 + k2)) := by field_simp
  have r4 : (k2 - k1) / k2 = (k2 / k1 - 1) / (k2 / k1) := by field_simp
  refine ⟨r1, r2, r3, r4, ?_⟩
  rw [r1, r2, mul_div_mul_left _ _ hM.ne', r3, r4, P, mul_assoc]

/-- Purnellova enačba: k₁, k₂ iz retencijskih časov, vrhova z enakim N in enako širino w = 4 t_R,2/√N.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#purnell-enacba
besedilo: »$$R_\mathrm{s} = \frac{\sqrt N}{4}\cdot\frac{\alpha - 1}{\alpha}\cdot\frac{k_2}{1 + k_2}$$« -/
theorem purnell_enacba (t1 t2 tM k1 k2 α N w : ℝ) (hM : 0 < tM) (h1 : 0 < k1) (h2 : 0 < k2) (hN : 0 < N) (e1 : k1 = (t1 - tM) / tM) (e2 : k2 = (t2 - tM) / tM) (hα : α = k2 / k1)
    (hw : w = 4 * t2 / √N) : Rs t1 t2 w w = √N / 4 * ((α - 1) / α) * (k2 / (1 + k2)) := by rw [hα]; exact (purnell hM h1 h2 hN e1 e2 hw).2.2.2.2

example := purnell_enacba 2 3 1 1 2 2 1 _ one_pos one_pos two_pos one_pos (by norm_num) (by norm_num) (by norm_num) rfl

/-- Vsi koraki izpeljave Purnellove enačbe.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#purnell-izpeljava
besedilo: »*Izpeljava:* $R_\mathrm{s} = \dfrac{t_\mathrm{R,2} - t_\mathrm{R,1}}{w_2} = \dfrac{\sqrt N}{4}\cdot\dfrac{t_\mathrm{M}(k_2 - k_1)}{t_\mathrm{M}(1 + k_2)}$ in $\dfrac{k_2 - k_1}{1 + k_2} = \dfrac{k_2 - k_1}{k_2}\cdot\dfrac{k_2}{1 + k_2} = \dfrac{\alpha - 1}{\alpha}\cdot\dfrac{k_2}{1 + k_2}$.« -/
theorem purnell_izpeljava (t1 t2 tM k1 k2 N w : ℝ) (hM : 0 < tM) (h1 : 0 < k1) (h2 : 0 < k2) (hN : 0 < N) (e1 : k1 = (t1 - tM) / tM) (e2 : k2 = (t2 - tM) / tM) (hw : w = 4 * t2 / √N) :
    Rs t1 t2 w w = (t2 - t1) / w ∧ (t2 - t1) / w = √N / 4 * (tM * (k2 - k1) / (tM * (1 + k2))) ∧ (k2 - k1) / (1 + k2) = (k2 - k1) / k2 * (k2 / (1 + k2)) ∧
      (k2 - k1) / k2 = (k2 / k1 - 1) / (k2 / k1) := by
  have h := purnell hM h1 h2 hN e1 e2 hw; exact ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1⟩

example := purnell_izpeljava 2 3 1 1 2 1 _ one_pos one_pos two_pos one_pos (by norm_num) (by norm_num) rfl

/-- Pri k ≥ 5 je člen k/(1+k) med 5/6 in 1, zato lahko ločljivost zraste največ še za petino; čas t_M(1 + k) pa raste brez meje sorazmerno z 1 + k.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#clen-zadrzevanja
besedilo: »nad $k \approx 5$ člen $k/(1+k)$ skoraj ne raste več, čas analize pa še narašča« -/
theorem clen_zadrzevanja (tM k k' : ℝ) (hM : 0 < tM) (h : 5 ≤ k) (h' : k < k') : 5 / 6 ≤ k / (1 + k) ∧ k / (1 + k) < k' / (1 + k') ∧ k' / (1 + k') < 1 ∧
    k' / (1 + k') / (k / (1 + k)) < 1.2 ∧ tM * (1 + k) < tM * (1 + k') := by
  have p : 0 < 1 + k := by linarith
  have p' : 0 < 1 + k' := by linarith
  have a : 5 / 6 ≤ k / (1 + k) := by rw [div_le_div_iff₀ (by norm_num) p]; linarith
  have c : k' / (1 + k') < 1 := by rw [div_lt_one p']; linarith
  refine ⟨a, by rw [div_lt_div_iff₀ p p']; nlinarith, c, ?_, by nlinarith⟩
  rw [div_lt_iff₀ (by linarith)]; norm_num at a ⊢; linarith

example := clen_zadrzevanja 1 5 10 one_pos le_rfl (by norm_num)

/-- N in čas sta sorazmerna z L, zato je ločljivost sorazmerna s √L.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#koren-dolzine
besedilo: »Ker je $N \propto L$, je $R_\mathrm{s} \propto \sqrt L$.« -/
theorem koren_dolzine (t1 t2 w1 w2 : ℝ → ℝ) (p : Podaljsek t1 t2 w1 w2) : ∃ C, ∀ L, 0 < L → Rs (t1 L) (t2 L) (w1 L) (w2 L) = C * √L :=
  ⟨Rs (t1 1) (t2 1) (w1 1) (w2 1), fun L h => by rw [(p.raste one_pos h).2.2.2.2, div_one, mul_comm]⟩

example := koren_dolzine _ _ _ _ (pPrica 1 2 1 1 one_pos two_pos one_pos one_pos)

/-- Manjši K skrajša retencijski čas (isti koloni in pretok).
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#premisli-acetonitril
besedilo: »Porazdelitveni koeficient $K$ se zmanjša in snovi prej zapustijo kolono.« -/
theorem premisli_acetonitril (cS cM cS' cM' VS VM L u tM tR tR' : ℝ) (k : Kolona cS cM VS VM L u tM tR) (k' : Kolona cS' cM' VS VM L u tM tR') (h : cS' / cM' < cS / cM) : tR' < tR := (kasneje k' k).1 h

example := premisli_acetonitril _ _ _ _ _ _ _ _ _ _ _ (kPrica 2 zero_le_two) (kPrica 1 zero_le_one) (by norm_num)

/-! ## Umeritev -/

section
variable {ι : Type*} (s : Finset ι) (c y : ι → ℝ)

/-- Povprečje. -/
noncomputable def pov (f : ι → ℝ) : ℝ := (∑ i ∈ s, f i) / s.card
/-- Vsota kvadratov odstopanj premice a + b c od meritev. -/
def Sk (a b : ℝ) : ℝ := ∑ i ∈ s, (y i - a - b * c i) ^ 2
/-- Vsota produktov odmikov. -/
noncomputable def Sxy : ℝ := ∑ i ∈ s, (c i - pov s c) * (y i - pov s y)
/-- Vsota kvadratov odmikov koncentracij. -/
noncomputable def Sxx : ℝ := ∑ i ∈ s, (c i - pov s c) ^ 2

/-- pomozno -/
theorem odmiki (hs : s.Nonempty) (f : ι → ℝ) : ∑ i ∈ s, (f i - pov s f) = 0 := by
  have : (s.card : ℝ) ≠ 0 := by exact_mod_cast hs.card_pos.ne'
  rw [Finset.sum_sub_distrib, Finset.sum_const, nsmul_eq_mul, pov]; field_simp; ring

/-- pomozno -/
theorem razvoj (hs : s.Nonempty) (a b : ℝ) :
    Sk s c y a b = ∑ i ∈ s, (y i - pov s y) ^ 2 - 2 * b * Sxy s c y + b ^ 2 * Sxx s c + s.card * (pov s y - a - b * pov s c) ^ 2 := by
  have h1 := odmiki s hs c; have h2 := odmiki s hs y
  have e : Sk s c y a b = ∑ i ∈ s, ((y i - pov s y) ^ 2 - 2 * b * ((c i - pov s c) * (y i - pov s y)) + b ^ 2 * (c i - pov s c) ^ 2 + (pov s y - a - b * pov s c) ^ 2 +
      2 * (pov s y - a - b * pov s c) * (y i - pov s y) - 2 * b * (pov s y - a - b * pov s c) * (c i - pov s c)) := Finset.sum_congr rfl fun i _ => by ring
  rw [e, Finset.sum_sub_distrib, Finset.sum_add_distrib, Finset.sum_add_distrib, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum, ← Finset.mul_sum, ← Finset.mul_sum,
    h1, h2, Finset.sum_const, nsmul_eq_mul]
  unfold Sxy Sxx; ring

/-- pomozno -/
theorem najmanjsi {ι : Type*} {s : Finset ι} {c y : ι → ℝ} (hs : s.Nonempty) (hx : 0 < Sxx s c) (a b : ℝ) : (∀ a' b', Sk s c y a b ≤ Sk s c y a' b') ↔ a = pov s y - b * pov s c ∧ b = Sxy s c y / Sxx s c := by
  have n : (0 : ℝ) < s.card := by exact_mod_cast hs.card_pos
  have k : Sxy s c y / Sxx s c * Sxx s c = Sxy s c y := div_mul_cancel₀ _ hx.ne'
  have d : ∀ a b, Sk s c y a b = Sk s c y (pov s y - Sxy s c y / Sxx s c * pov s c) (Sxy s c y / Sxx s c) + Sxx s c * (b - Sxy s c y / Sxx s c) ^ 2 + s.card * (pov s y - a - b * pov s c) ^ 2 := fun a b => by
    rw [razvoj s c y hs, razvoj s c y hs]; linear_combination (2 * b - 2 * (Sxy s c y / Sxx s c)) * k
  constructor
  · intro h
    have g := h (pov s y - Sxy s c y / Sxx s c * pov s c) (Sxy s c y / Sxx s c)
    rw [d a b] at g
    have p1 : 0 ≤ Sxx s c * (b - Sxy s c y / Sxx s c) ^ 2 := mul_nonneg hx.le (sq_nonneg _)
    have p2 : 0 ≤ s.card * (pov s y - a - b * pov s c) ^ 2 := mul_nonneg n.le (sq_nonneg _)
    have q1 : Sxx s c * (b - Sxy s c y / Sxx s c) ^ 2 = 0 := by linarith
    have q2 : s.card * (pov s y - a - b * pov s c) ^ 2 = 0 := by linarith
    have r1 := pow_eq_zero_iff (two_ne_zero) |>.1 ((mul_eq_zero.1 q1).resolve_left hx.ne')
    have r2 := pow_eq_zero_iff (two_ne_zero) |>.1 ((mul_eq_zero.1 q2).resolve_left n.ne')
    exact ⟨by linarith, by linarith⟩
  · rintro ⟨h1, h2⟩ a' b'
    rw [d a' b', h1, h2]
    have : 0 ≤ Sxx s c * (b' - Sxy s c y / Sxx s c) ^ 2 := mul_nonneg hx.le (sq_nonneg _)
    have : 0 ≤ s.card * (pov s y - a' - b' * pov s c) ^ 2 := mul_nonneg n.le (sq_nonneg _)
    linarith

/-- pomozno -/
theorem odvoda {ι : Type*} {s : Finset ι} {c y : ι → ℝ} (a b : ℝ) : HasDerivAt (fun a => Sk s c y a b) (-2 * ∑ i ∈ s, (y i - a - b * c i)) a ∧ HasDerivAt (fun b => Sk s c y a b) (-2 * ∑ i ∈ s, c i * (y i - a - b * c i)) b := by
  constructor <;> rw [Finset.mul_sum] <;> unfold Sk <;> refine HasDerivAt.fun_sum fun i _ => ?_
  · refine ((((hasDerivAt_id a).const_sub (y i)).sub_const (b * c i)).pow 2).congr_deriv ?_
    simp only [id]; ring
  · refine ((((hasDerivAt_id b).mul_const (c i)).const_sub (y i - a)).pow 2).congr_deriv ?_
    simp only [id]; ring
end

/-- Metoda najmanjših kvadratov: S je najmanjša natanko pri a = ȳ − b c̄ in b = Σ(c − c̄)(y − ȳ)/Σ(c − c̄)²; tam (in samo tam) sta oba parcialna odvoda 0. Pogoj: standardi nimajo vsi iste koncentracije.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#najmanjsi-kvadrati
besedilo: »Metoda poišče $a$ in $b$, pri katerih je $S = \sum (y_i - a - b\,c_i)^2$ najmanjša; predpostavlja, da so koncentracije standardov znane točno (napaka je le v $y$) in da je odziv v območju standardov linearen. Iz $\partial S/\partial a = 0$ sledi $a = \bar y - b\,\bar c$, iz $\partial S/\partial b = 0$ pa $b = \sum (c_i - \bar c)(y_i - \bar y)/\sum (c_i - \bar c)^2$.« -/
theorem najmanjsi_kvadrati {ι : Type*} (s : Finset ι) (c y : ι → ℝ) (hs : s.Nonempty) (hx : 0 < ∑ i ∈ s, (c i - pov s c) ^ 2) (a b : ℝ) :
    ((∀ a' b', Sk s c y a b ≤ Sk s c y a' b') ↔ a = pov s y - b * pov s c ∧ b = (∑ i ∈ s, (c i - pov s c) * (y i - pov s y)) / ∑ i ∈ s, (c i - pov s c) ^ 2) ∧
      (HasDerivAt (fun a => Sk s c y a b) 0 a ∧ HasDerivAt (fun b => Sk s c y a b) 0 b ↔ a = pov s y - b * pov s c ∧ b = (∑ i ∈ s, (c i - pov s c) * (y i - pov s y)) / ∑ i ∈ s, (c i - pov s c) ^ 2) := by
  have m := najmanjsi (y := y) hs hx a b
  refine ⟨m, fun h => ?_, fun h => ?_⟩
  · have e1 := h.1.unique (odvoda a b).1; have e2 := h.2.unique (odvoda a b).2
    have n : (0 : ℝ) < s.card := by exact_mod_cast hs.card_pos
    refine m.1 fun a' b' => ?_
    have : Sk s c y a' b' = Sk s c y a b + ∑ i ∈ s, (a' - a + (b' - b) * c i) ^ 2 - 2 * (a' - a) * ∑ i ∈ s, (y i - a - b * c i) - 2 * (b' - b) * ∑ i ∈ s, c i * (y i - a - b * c i) := by
      unfold Sk; rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun i _ => by ring
    have p : 0 ≤ ∑ i ∈ s, (a' - a + (b' - b) * c i) ^ 2 := Finset.sum_nonneg fun i _ => sq_nonneg _
    rw [this, show ∑ i ∈ s, (y i - a - b * c i) = 0 by linarith, show ∑ i ∈ s, c i * (y i - a - b * c i) = 0 by linarith]; linarith
  · have h := m.2 h
    have k1 := IsLocalMin.hasDerivAt_eq_zero (Eventually.of_forall fun a' => h a' b) (odvoda (s := s) (c := c) (y := y) a b).1
    have k2 := IsLocalMin.hasDerivAt_eq_zero (Eventually.of_forall fun b' => h a b') (odvoda (s := s) (c := c) (y := y) a b).2
    have o := odvoda (s := s) (c := c) (y := y) a b
    rw [k1, k2] at o; exact o

example := najmanjsi_kvadrati (Finset.univ : Finset (Fin 2)) (![0, 1]) (![0, 1]) (Finset.univ_nonempty) (by simp [pov, Fin.sum_univ_two]; norm_num) 0 1

/-- pomozno -/
theorem razmerje {rx ris cx cis V q Ax Ais Ax' Ais' : ℝ} (hV : 0 < V) (hq : 0 < q) (h1 : Ax = rx * (cx * V)) (h2 : Ais = ris * (cis * V)) (h1' : Ax' = rx * (cx * (q * V)))
    (h2' : Ais' = ris * (cis * (q * V))) : Ax' = q * Ax ∧ Ais' = q * Ais ∧ Ax' / Ais' = Ax / Ais ∧ Ax / Ais = rx * cx / (ris * cis) := by
  refine ⟨by rw [h1', h1]; ring, by rw [h2', h2]; ring, ?_, ?_⟩
  · rw [h1', h2', h1, h2, show rx * (cx * (q * V)) = q * (rx * (cx * V)) by ring, show ris * (cis * (q * V)) = q * (ris * (cis * V)) by ring, mul_div_mul_left _ _ hq.ne']
  · rw [h1, h2, ← mul_assoc, ← mul_assoc, mul_div_mul_right _ _ hV.ne']

/-- Pri 5 % manj injiciranega vzorca (prostornina 0,95 V) sta obe površini za 5 % manjši, razmerje pa enako; površina je odziv krat množina c V.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#notranji-standard
besedilo: »Če se injicira $5\,\%$ manj, se zmanjšata obe površini in razmerje ostane enako.« -/
theorem notranji_standard (rx ris cx cis V Ax Ais Ax' Ais' : ℝ) (hV : 0 < V) (h1 : Ax = rx * (cx * V)) (h2 : Ais = ris * (cis * V)) (h1' : Ax' = rx * (cx * (0.95 * V)))
    (h2' : Ais' = ris * (cis * (0.95 * V))) : Ax' = (1 - 0.05) * Ax ∧ Ais' = (1 - 0.05) * Ais ∧ Ax' / Ais' = Ax / Ais := by
  have k := razmerje hV (by norm_num) h1 h2 h1' h2'
  exact ⟨by rw [k.1]; norm_num, by rw [k.2.1]; norm_num, k.2.2.1⟩

example := notranji_standard 1 1 1 1 1 _ _ _ _ one_pos rfl rfl rfl rfl

/-! ## Primer 1 -/

/-- Obrazec za ločljivost pove, kolikokrat gre povprečna širina v razdaljo med sredinama.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#p1-formula
besedilo: »$R_\mathrm{s} = \dfrac{2\,(t_\mathrm{R,2} - t_\mathrm{R,1})}{w_1 + w_2}$« -/
theorem p1_formula (t1 t2 w1 w2 R : ℝ) (h : 0 < w1 + w2) : R = Rs t1 t2 w1 w2 ↔ R * ((w1 + w2) / 2) = t2 - t1 := by
  unfold Rs; rw [eq_div_iff h.ne']; constructor <;> intro h <;> linarith

example := p1_formula 1 2 1 1 1 (by norm_num)

/-- Razlika retencijskih časov.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#p1-razlika
besedilo: »Razlika retencijskih časov: $4{,}65 - 4{,}20 = 0{,}45$ min.« -/
theorem p1_razlika : (4.65 - 4.20 : ℝ) = 0.45 := by norm_num

/-- Vsota širin.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#p1-vsota
besedilo: »Vsota širin: $0{,}28 + 0{,}32 = 0{,}60$ min.« -/
theorem p1_vsota : (0.28 + 0.32 : ℝ) = 0.60 := by norm_num

/-- Ločljivost je 1,5; faktor 2 ustreza deljenju s povprečno širino 0,30.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#p1-rs
besedilo: »$R_\mathrm{s} = \dfrac{2 \cdot 0{,}45}{0{,}60} = 1{,}5$. Faktor $2$ je tu, ker primerjamo razdaljo s *povprečno* širino.« -/
theorem p1_rs : Rs 4.20 4.65 0.28 0.32 = 2 * 0.45 / 0.60 ∧ Rs 4.20 4.65 0.28 0.32 = 1.5 ∧ Rs 4.20 4.65 0.28 0.32 = 0.45 / ((0.28 + 0.32) / 2) := by unfold Rs; norm_num

/-- Vrhova dosežeta mejo 1,5 za bazno ločbo natanko; pri kateri koli večji vsoti širin je ne bi.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#p1-odgovor
besedilo: »Odgovor: $R_\mathrm{s} = 1{,}5$, vrhova sta ravno ločena do bazne linije.« -/
theorem p1_odgovor : Rs 4.20 4.65 0.28 0.32 = 1.5 ∧ ∀ w1 w2 : ℝ, 0.28 + 0.32 < w1 + w2 → Rs 4.20 4.65 w1 w2 < 1.5 := by
  refine ⟨by unfold Rs; norm_num, fun w1 w2 h => ?_⟩
  unfold Rs; rw [div_lt_iff₀ (by norm_num at h; linarith)]; norm_num at h ⊢; linarith

example := p1_odgovor.2 1 1 (by norm_num)

/-! ## Primer 2: kofein -/

/-- Koncentracije standardov. -/
def cS : Fin 4 → ℝ := ![10, 20, 40, 80]
/-- Površine vrhov standardov. -/
def AS : Fin 4 → ℝ := ![1250, 2410, 4890, 9700]
/-- Premica A = a + b c, ki standardom ustreza po metodi najmanjših kvadratov. -/
def Premica (a b : ℝ) : Prop := ∀ a' b', Sk Finset.univ cS AS a b ≤ Sk Finset.univ cS AS a' b'

/-- pomozno -/
theorem p2p : pov Finset.univ cS = 37.5 ∧ pov Finset.univ AS = 4562.5 := by
  constructor <;> simp [pov, cS, AS, Fin.sum_univ_four] <;> norm_num

/-- pomozno -/
theorem p2s : Sxy Finset.univ cS AS = 347925 ∧ Sxx Finset.univ cS = 2875 := by
  unfold Sxy Sxx; rw [p2p.1, p2p.2]; constructor <;> simp [cS, AS, Fin.sum_univ_four] <;> norm_num

/-- pomozno -/
theorem p2ab (a b : ℝ) : Premica a b ↔ a = 4562.5 - b * 37.5 ∧ b = 347925 / 2875 := by
  unfold Premica; rw [najmanjsi ⟨0, Finset.mem_univ _⟩ (by rw [p2s.2]; norm_num), p2p.1, p2p.2, p2s.1, p2s.2]

/-- pomozno -/
theorem p2w : Premica (4562.5 - 347925 / 2875 * 37.5) (347925 / 2875) := (p2ab _ _).2 ⟨rfl, rfl⟩

/-- Naklon in odsek iz najmanjših kvadratov ter račun koncentracije iz A = a + b c in c₀ = f c.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#p2-formula
besedilo: »$b = \dfrac{\sum (c_i - \bar c)(A_i - \bar A)}{\sum (c_i - \bar c)^2}$, $\quad a = \bar A - b\,\bar c$, $\quad c_0 = f \cdot \dfrac{A_\mathrm{vz} - a}{b}$« -/
theorem p2_formula (a b A c c0 f : ℝ) (p : Premica a b) (h : A = a + b * c) (h0 : c0 = f * c) :
    b = (∑ i, (cS i - pov Finset.univ cS) * (AS i - pov Finset.univ AS)) / ∑ i, (cS i - pov Finset.univ cS) ^ 2 ∧ a = pov Finset.univ AS - b * pov Finset.univ cS ∧ c0 = f * ((A - a) / b) := by
  have k := (najmanjsi ⟨0, Finset.mem_univ _⟩ (by rw [p2s.2]; norm_num) a b).1 p
  have b0 : b ≠ 0 := by rw [((p2ab a b).1 p).2]; norm_num
  exact ⟨k.2, k.1, by rw [h0, h]; field_simp; ring⟩

example := p2_formula _ _ _ 1 _ 10 p2w rfl rfl

/-- Povprečji.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#p2-povprecji
besedilo: »Povprečji: $\bar c = 37{,}5$ mg/L, $\bar A = 4562{,}5$ mAU·s.« -/
theorem p2_povprecji : (∑ i, cS i) / 4 = 37.5 ∧ (∑ i, AS i) / 4 = 4562.5 := by constructor <;> simp [cS, AS, Fin.sum_univ_four] <;> norm_num

/-- Vseh osem odmikov.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#p2-odmiki
besedilo: »Odmiki $c_i - \bar c$ so $-27{,}5$; $-17{,}5$; $2{,}5$; $42{,}5$. Odmiki $A_i - \bar A$ so $-3312{,}5$; $-2152{,}5$; $327{,}5$; $5137{,}5$.« -/
theorem p2_odmiki : (fun i => cS i - pov Finset.univ cS) = ![-27.5, -17.5, 2.5, 42.5] ∧ (fun i => AS i - pov Finset.univ AS) = ![-3312.5, -2152.5, 327.5, 5137.5] := by
  rw [p2p.1, p2p.2]; constructor <;> ext i <;> fin_cases i <;> simp [cS, AS] <;> norm_num

/-- Vsota produktov odmikov s posameznimi členi.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#p2-produkti
besedilo: »Vsota produktov odmikov: $91\,093{,}75 + 37\,668{,}75 + 818{,}75 + 218\,343{,}75 = 347\,925$.« -/
theorem p2_produkti : (fun i => (cS i - pov Finset.univ cS) * (AS i - pov Finset.univ AS)) = ![91093.75, 37668.75, 818.75, 218343.75] ∧ (91093.75 + 37668.75 + 818.75 + 218343.75 : ℝ) = 347925 ∧
    ∑ i, (cS i - pov Finset.univ cS) * (AS i - pov Finset.univ AS) = 347925 := by
  refine ⟨?_, by norm_num, p2s.1⟩
  rw [p2p.1, p2p.2]; ext i; fin_cases i <;> simp [cS, AS] <;> norm_num

/-- Vsota kvadratov odmikov koncentracij s posameznimi členi.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#p2-kvadrati
besedilo: »Vsota kvadratov odmikov $c$: $756{,}25 + 306{,}25 + 6{,}25 + 1806{,}25 = 2875$.« -/
theorem p2_kvadrati : (fun i => (cS i - pov Finset.univ cS) ^ 2) = ![756.25, 306.25, 6.25, 1806.25] ∧ (756.25 + 306.25 + 6.25 + 1806.25 : ℝ) = 2875 ∧ ∑ i, (cS i - pov Finset.univ cS) ^ 2 = 2875 := by
  refine ⟨?_, by norm_num, p2s.2⟩
  rw [p2p.1]; ext i; fin_cases i <;> simp [cS] <;> norm_num

/-- Naklon premice, ki standardom najbolje ustreza.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#p2-naklon
besedilo: »Naklon: $b = 347\,925 / 2875 \approx 121{,}02$ mAU·s na mg/L.« -/
theorem p2_naklon (a b : ℝ) (p : Premica a b) : b = 347925 / 2875 ∧ |b - 121.02| < 0.005 := by
  have k := ((p2ab a b).1 p).2; exact ⟨k, by rw [k]; norm_num [abs_lt]⟩

example := p2_naklon _ _ p2w

/-- Odsek: natančno 24,35; z zaokroženim naklonom 121,02 pa 24,25, kar je na meji zaokroževanja na 24,3 (zato ≤).
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#p2-odsek
besedilo: »Odsek: $a = 4562{,}5 - 121{,}02 \cdot 37{,}5 \approx 24{,}3$ mAU·s.« -/
theorem p2_odsek (a b : ℝ) (p : Premica a b) : a = 4562.5 - b * 37.5 ∧ |a - 24.3| < 0.05 ∧ |(4562.5 - 121.02 * 37.5 : ℝ) - 24.3| ≤ 0.05 := by
  have k := (p2ab a b).1 p
  exact ⟨k.1, by rw [k.1, k.2]; norm_num [abs_lt], by rw [abs_le]; constructor <;> norm_num⟩

example := p2_odsek _ _ p2w

/-- pomozno -/
theorem p2c {a b c : ℝ} (p : Premica a b) (h : 3900 = a + b * c) : |c - 32.0| < 0.05 := by
  obtain ⟨h1, h2⟩ := (p2ab a b).1 p
  rw [h1, h2] at h; rw [abs_lt]; constructor <;> norm_num at h ⊢ <;> linarith

/-- pomozno -/
theorem p2cw : (3900 : ℝ) = 4562.5 - 347925 / 2875 * 37.5 + 347925 / 2875 * ((3900 - (4562.5 - 347925 / 2875 * 37.5)) / (347925 / 2875)) := by norm_num

/-- Koncentracija v razredčenem vzorcu; brez odštetega odseka bi dobili 32,2.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#p2-vzorec
besedilo: »Razredčeni vzorec: $c = (3900 - 24{,}3) / 121{,}02 \approx 32{,}0$ mg/L. Odsek odštejemo, ker del signala ni sorazmeren s koncentracijo.« -/
theorem p2_vzorec (a b c : ℝ) (p : Premica a b) (h : 3900 = a + b * c) : |((3900 - 24.3) / 121.02 : ℝ) - 32.0| < 0.05 ∧ |c - 32.0| < 0.05 ∧ |3900 / b - 32.2| < 0.05 ∧ c ≠ 3900 / b := by
  have k := p2c p h
  have q : |3900 / b - 32.2| < 0.05 := by rw [((p2ab a b).1 p).2]; norm_num [abs_lt]
  refine ⟨by norm_num [abs_lt], k, q, fun e => ?_⟩
  rw [← e] at q; rw [abs_lt] at k q; norm_num at k q; linarith [k.2, q.1]

example := p2_vzorec _ _ _ p2w p2cw

/-- Pijača: desetkratnik; iz nezaokroženega računa 320,3 mg/L (razlika do 320 pod 0,5).
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#p2-pijaca
besedilo: »Pijača: $32{,}0 \cdot 10 = 320$ mg/L.« -/
theorem p2_pijaca (a b c c0 : ℝ) (p : Premica a b) (h : 3900 = a + b * c) (h0 : c0 = 10 * c) : (32.0 * 10 : ℝ) = 320 ∧ |c0 - 320| < 0.5 := by
  have k := p2c p h
  exact ⟨by norm_num, by rw [abs_lt] at k ⊢; rw [h0]; norm_num at k ⊢; constructor <;> linarith [k.1, k.2]⟩

example := p2_pijaca _ _ _ _ p2w p2cw rfl

/-- V 100 mL (0,1 L) pijače je okrog 32 mg kofeina.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#p2-odgovor
besedilo: »Odgovor: pijača vsebuje okrog $320\,\mathrm{mg/L}$ kofeina, kar je $32\,\mathrm{mg}$ na $100\,\mathrm{mL}$.« -/
theorem p2_odgovor (a b c c0 : ℝ) (p : Premica a b) (h : 3900 = a + b * c) (h0 : c0 = 10 * c) : |c0 - 320| < 0.5 ∧ (320 * (100 / 1000) : ℝ) = 32 ∧ |c0 * (100 / 1000) - 32| < 0.05 := by
  have k := (p2_pijaca a b c c0 p h h0).2
  exact ⟨k, by norm_num, by rw [abs_lt] at k ⊢; norm_num at k ⊢; constructor <;> linarith [k.1, k.2]⟩

example := p2_odgovor _ _ _ _ p2w p2cw rfl

/-! ## Primer 3: daljša kolona -/

/-- Retencijski faktor. -/
noncomputable def kf (tR tM : ℝ) : ℝ := (tR - tM) / tM

/-- Kritični par na koloni iste vrste, izmerjen pri 15 m. -/
structure Sonda (t1 t2 w1 w2 : ℝ → ℝ) : Prop where
  p : Podaljsek t1 t2 w1 w2
  a : t1 15 = 5.76
  b : t2 15 = 6.00
  c : w1 15 = 0.24
  d : w2 15 = 0.24

/-- pomozno -/
theorem sPrica : Sonda (fun L => 5.76 / 15 * L) (fun L => 6.00 / 15 * L) (fun L => Sir (5.76 / 15 * L) (L / (15 / 9216))) (fun L => Sir (6.00 / 15 * L) (L / (15 / 10000))) := by
  have a : √(9216 : ℝ) = 96 := by rw [show (9216 : ℝ) = 96 ^ 2 by norm_num]; exact Real.sqrt_sq (by norm_num)
  have b : √(10000 : ℝ) = 100 := by rw [show (10000 : ℝ) = 100 ^ 2 by norm_num]; exact Real.sqrt_sq (by norm_num)
  refine ⟨pPrica _ _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num), by norm_num, by norm_num, ?_, ?_⟩
  · simp only [Sir]; rw [show (15 : ℝ) / (15 / 9216) = 9216 by norm_num, a]; norm_num
  · simp only [Sir]; rw [show (15 : ℝ) / (15 / 10000) = 10000 by norm_num, b]; norm_num

/-- pomozno -/
theorem Sonda.rs {t1 t2 w1 w2 : ℝ → ℝ} (s : Sonda t1 t2 w1 w2) {L : ℝ} (h : 0 < L) : Rs (t1 L) (t2 L) (w1 L) (w2 L) = √(L / 15) ∧ t2 L = L / 15 * 6.00 := by
  have k := s.p.raste (show (0 : ℝ) < 15 by norm_num) h
  refine ⟨?_, by rw [k.2.1, s.b]⟩
  rw [k.2.2.2.2, s.a, s.b, s.c, s.d, show Rs 5.76 6.00 0.24 0.24 = 1 by unfold Rs; norm_num, mul_one]

/-- Obrazci: t_R = t_M(1 + k), Purnellova enačba in sorazmernosti R_s ∝ √N ∝ √L ter t_R ∝ L (razmerje dveh dolžin).
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#p3-formula
besedilo: »$k = \dfrac{t_\mathrm{R} - t_\mathrm{M}}{t_\mathrm{M}}$, $\quad R_\mathrm{s} = \dfrac{\sqrt N}{4}\cdot\dfrac{\alpha - 1}{\alpha}\cdot\dfrac{k_2}{1 + k_2}$; $\quad R_\mathrm{s} \propto \sqrt{N} \propto \sqrt{L}$, $\quad t_\mathrm{R} \propto L$« -/
theorem p3_formula (t1 t2 w1 w2 : ℝ → ℝ) (p : Podaljsek t1 t2 w1 w2) (L L' : ℝ) (h : 0 < L) (h' : 0 < L') : (∀ tM tR, tM ≠ 0 → tR = tM * (1 + kf tR tM)) ∧
    (∀ a b tM N, 0 < tM → 0 < kf a tM → 0 < kf b tM → 0 < N → Rs a b (4 * b / √N) (4 * b / √N) = P N (kf b tM / kf a tM) (kf b tM)) ∧
    Rs (t1 L') (t2 L') (w1 L') (w2 L') = √(L' / L) * Rs (t1 L) (t2 L) (w1 L) (w2 L) ∧ t2 L' = L' / L * t2 L :=
  ⟨fun tM tR h => by unfold kf; field_simp; ring, fun a b tM N h1 h2 h3 h4 => (purnell h1 h2 h3 h4 rfl rfl rfl).2.2.2.2, (p.raste h h').2.2.2.2, (p.raste h h').2.1⟩

example := p3_formula _ _ _ _ (pPrica 1 2 1 1 one_pos two_pos one_pos one_pos) 1 2 one_pos two_pos

/-- Retencijska faktorja in selektivnost.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#p3-faktorja
besedilo: »Retencijska faktorja: $k_1 = (5{,}76 - 1{,}20)/1{,}20 = 3{,}8$ in $k_2 = (6{,}00 - 1{,}20)/1{,}20 = 4{,}0$; selektivnost $\alpha = 4{,}0/3{,}8 \approx 1{,}053$.« -/
theorem p3_faktorja : kf 5.76 1.20 = 3.8 ∧ kf 6.00 1.20 = 4.0 ∧ kf 6.00 1.20 / kf 5.76 1.20 = 4.0 / 3.8 ∧ |(4.0 / 3.8 : ℝ) - 1.053| < 0.0005 := by unfold kf; norm_num [abs_lt]

/-- Število podov iz širine (w = 4 t_R/√N natanko pri N = 16 (t_R/w)²) in višina podu v m.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#p3-podi
besedilo: »Število podov iz drugega vrha: $N = 16 \cdot (6{,}00/0{,}24)^2 = 16 \cdot 625 = 10\,000$, torej $H = 15\,\mathrm{m}/10\,000 = 1{,}5\,\mathrm{mm}$.« -/
theorem p3_podi (N H : ℝ) (hN : 0 < N) (hw : 0.24 = Sir 6.00 N) (hH : H = 15 / N) : N = 16 * (6.00 / 0.24) ^ 2 ∧ (6.00 / 0.24 : ℝ) ^ 2 = 625 ∧ N = 10000 ∧ H * 1000 = 1.5 := by
  have q : 0 < √N := Real.sqrt_pos.2 hN
  have e : √N = 100 := by rw [Sir, eq_div_iff q.ne'] at hw; norm_num at hw ⊢; linarith
  have n : N = 10000 := by rw [← Real.sq_sqrt hN.le, e]; norm_num
  rw [hH, n]; norm_num

/-- pomozno -/
theorem k100 : √(10000 : ℝ) = 100 := by rw [show (10000 : ℝ) = 100 ^ 2 by norm_num]; exact Real.sqrt_sq (by norm_num)

example := p3_podi 10000 (15 / 10000) (by norm_num) (by rw [Sir, k100]; norm_num) rfl

/-- Ločljivost iz definicije in iz Purnellove enačbe je obakrat natanko 1,0.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#p3-locljivost
besedilo: »Ločljivost iz definicije: $R_\mathrm{s} = 2 \cdot 0{,}24/(0{,}24 + 0{,}24) = 1{,}0$. Purnell: $\dfrac{100}{4} \cdot \dfrac{0{,}2}{4{,}0} \cdot \dfrac{4{,}0}{5{,}0} = 25 \cdot 0{,}05 \cdot 0{,}8 = 1{,}0$, ker je $(\alpha - 1)/\alpha = (k_2 - k_1)/k_2$. Rezultata se ujemata.« -/
theorem p3_locljivost : Rs 5.76 6.00 0.24 0.24 = 2 * 0.24 / (0.24 + 0.24) ∧ Rs 5.76 6.00 0.24 0.24 = 1.0 ∧ P 10000 (4.0 / 3.8) 4.0 = 100 / 4 * (0.2 / 4.0) * (4.0 / 5.0) ∧
    (100 / 4 * (0.2 / 4.0) * (4.0 / 5.0) : ℝ) = 1.0 ∧ ∀ k1 k2 : ℝ, 0 < k1 → 0 < k2 → (k2 / k1 - 1) / (k2 / k1) = (k2 - k1) / k2 := by
  refine ⟨by unfold Rs; norm_num, by unfold Rs; norm_num, by rw [P, k100]; norm_num, by norm_num, fun k1 k2 h1 h2 => by field_simp⟩

example := p3_locljivost.2.2.2.2 3.8 4 (by norm_num) (by norm_num)

/-- Kolona 30 m da √2 ≈ 1,41, kar je manj od 1,5.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#p3-trideset
besedilo: »Pri $30\,\mathrm{m}$ se $N$ podvoji: $R_\mathrm{s} = 1{,}0 \cdot \sqrt{30/15} \approx 1{,}41$. To je manj kot $1{,}5$, kolona ne zadošča.« -/
theorem p3_trideset (t1 t2 w1 w2 : ℝ → ℝ) (s : Sonda t1 t2 w1 w2) : Rs (t1 30) (t2 30) (w1 30) (w2 30) = 1.0 * √(30 / 15) ∧ |Rs (t1 30) (t2 30) (w1 30) (w2 30) - 1.41| < 0.005 ∧
    Rs (t1 30) (t2 30) (w1 30) (w2 30) < 1.5 := by
  have k := (s.rs (show (0 : ℝ) < 30 by norm_num)).1
  have m := k141
  rw [k, show (30 / 15 : ℝ) = 2 by norm_num]
  exact ⟨by norm_num, m, by rw [abs_lt] at m; norm_num at m ⊢; linarith [m.2]⟩

example := p3_trideset _ _ _ _ sPrica

/-- Najkrajša kolona z R_s ≥ 1,5 meri natanko 33,75 m; tam je R_s = 1,5.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#p3-dolzina
besedilo: »Potrebna dolžina: $L = 15 \cdot (1{,}5/1{,}0)^2 = 33{,}75$ m. Ločljivost moramo povečati $1{,}5$-krat, dolžino pa zato kvadrat tega, $2{,}25$-krat.« -/
theorem p3_dolzina (t1 t2 w1 w2 : ℝ → ℝ) (s : Sonda t1 t2 w1 w2) : IsLeast {L | 0 < L ∧ 1.5 ≤ Rs (t1 L) (t2 L) (w1 L) (w2 L)} 33.75 ∧ Rs (t1 33.75) (t2 33.75) (w1 33.75) (w2 33.75) = 1.5 ∧
    (15 * (1.5 / 1.0) ^ 2 : ℝ) = 33.75 ∧ ((1.5 : ℝ) ^ 2 = 2.25) := by
  have e : Rs (t1 33.75) (t2 33.75) (w1 33.75) (w2 33.75) = 1.5 := by
    rw [(s.rs (by norm_num)).1, show (33.75 / 15 : ℝ) = 1.5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  refine ⟨⟨⟨by norm_num, e.ge⟩, fun L ⟨h, h'⟩ => ?_⟩, e, by norm_num, by norm_num⟩
  rw [(s.rs h).1, Real.le_sqrt' (by norm_num), le_div_iff₀ (by norm_num)] at h'
  norm_num at h' ⊢; linarith

example := p3_dolzina _ _ _ _ sPrica

/-- Retencijski čas drugega vrha pri 33,75 m.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#p3-cas
besedilo: »Retencijski čas raste sorazmerno z dolžino: $6{,}00 \cdot 2{,}25 = 13{,}5$ min.« -/
theorem p3_cas (t1 t2 w1 w2 : ℝ → ℝ) (s : Sonda t1 t2 w1 w2) : t2 33.75 = 6.00 * 2.25 ∧ t2 33.75 = 13.5 := by rw [(s.rs (by norm_num)).2]; norm_num

example := p3_cas _ _ _ _ sPrica

/-- Povzetek izida: 30 m ne zadošča, potrebnih je okrog 34 m, čas do drugega vrha pa je tedaj 13,5 min.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#p3-odgovor
besedilo: »Odgovor: $k_1 = 3{,}8$, $k_2 = 4{,}0$, $\alpha \approx 1{,}053$, $N = 10\,000$, $R_\mathrm{s} = 1{,}0$; kolona $30\,\mathrm{m}$ da le $R_\mathrm{s} \approx 1{,}41$. Za $R_\mathrm{s} = 1{,}5$ bi potrebovali okrog $34\,\mathrm{m}$, analiza pa bi se podaljšala na $13{,}5\,\mathrm{min}$« -/
theorem p3_odgovor (t1 t2 w1 w2 : ℝ → ℝ) (s : Sonda t1 t2 w1 w2) : kf (t1 15) 1.20 = 3.8 ∧ kf (t2 15) 1.20 = 4.0 ∧ Rs (t1 15) (t2 15) (w1 15) (w2 15) = 1.0 ∧ (16 * (t2 15 / w2 15) ^ 2 = 10000) ∧
    |Rs (t1 30) (t2 30) (w1 30) (w2 30) - 1.41| < 0.005 ∧ ∃ L, IsLeast {L | 0 < L ∧ 1.5 ≤ Rs (t1 L) (t2 L) (w1 L) (w2 L)} L ∧ |L - 34| < 0.5 ∧ t2 L = 13.5 := by
  refine ⟨by rw [s.a, kf]; norm_num, by rw [s.b, kf]; norm_num, by rw [s.a, s.b, s.c, s.d, Rs]; norm_num, by rw [s.b, s.d]; norm_num, (p3_trideset _ _ _ _ s).2.1, 33.75, (p3_dolzina _ _ _ _ s).1, by norm_num [abs_lt],
    (p3_cas _ _ _ _ s).2⟩

example := p3_odgovor _ _ _ _ sPrica

/-! ## Primer 4 in pogoste napake -/

/-- Iz premice y = a + b c in razredčitve c₀ = f c sledi obrazec za prvotno koncentracijo.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#p4-formula
besedilo: »$c_0 = f \cdot \dfrac{A_x/A_\mathrm{IS} - a}{b}$« -/
theorem p4_formula (y a b c c0 f : ℝ) (hb : b ≠ 0) (h0 : c0 = f * c) (h : y = a + b * c) : c0 = f * ((y - a) / b) := by rw [h0, h]; field_simp; ring

example := p4_formula 1 0 1 1 1 1 one_ne_zero (by norm_num) (by norm_num)

/-- Odštet odsek.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#p4-odsek
besedilo: »Od razmerja odštejemo odsek: $1{,}32 - 0{,}02 = 1{,}30$.« -/
theorem p4_odsek (c : ℝ) (h : 1.32 = 0.02 + 0.250 * c) : (1.32 - 0.02 : ℝ) = 1.30 ∧ 0.250 * c = 1.30 := by norm_num at h ⊢; linarith

example := p4_odsek 5.2 (by norm_num)

/-- Koncentracija v razredčenem vzorcu in v vodi.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#p4-odgovor
besedilo: »$c = 1{,}30 / 0{,}250 = 5{,}2$ mg/L v razredčenem vzorcu; v vodi $5{,}2 \cdot 5 = 26$ mg/L.« -/
theorem p4_odgovor (c c0 : ℝ) (h : 1.32 = 0.02 + 0.250 * c) (h0 : c0 = 5 * c) : c = 1.30 / 0.250 ∧ c = 5.2 ∧ c0 = 5.2 * 5 ∧ c0 = 26 := by
  have : c = 5.2 := by norm_num at h ⊢; linarith
  rw [h0, this]; norm_num

example := p4_odgovor 5.2 26 (by norm_num) (by norm_num)

/-- Pri isti razliki 0,45 min je lahko ločljivost poljubna: za vsak R > 0 obstaja širina, pri kateri je R_s = R.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#napaka-razlika
besedilo: »**Ločljivost je samo razlika retencijskih časov.** Vrhova $0{,}45\,\mathrm{min}$ narazen sta lahko lepo ločena (ozka vrhova) ali popolnoma zlita (široka vrhova). Razliko vedno primerjaj s širinama: $R_\mathrm{s} = \dfrac{2\,\Delta t_\mathrm{R}}{w_1 + w_2}$.« -/
theorem napaka_razlika (t1 t2 : ℝ) (h : t2 - t1 = 0.45) : (∀ R, 0 < R → ∃ w, 0 < w ∧ Rs t1 t2 w w = R) ∧ 1.5 < Rs t1 t2 0.10 0.10 ∧ Rs t1 t2 1.00 1.00 < 0.5 := by
  refine ⟨fun R hR => ⟨0.45 / R, by positivity, ?_⟩, ?_, ?_⟩ <;> unfold Rs <;> rw [h]
  · field_simp; norm_num
  · norm_num
  · norm_num

example := napaka_razlika 4.20 4.65 (by norm_num)

/-- Širini in ločljivost rastejo s √L; dvakratno ločljivost da natanko štirikrat daljša kolona, čas je tedaj štirikraten, dvakrat daljša kolona pa ločljivosti ne podvoji.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#napaka-dolzina
besedilo: »**Dvakrat daljša kolona, dvakrat večja ločljivost.** Širina vrhov raste s $\sqrt{L}$, zato ločljivost raste le s $\sqrt{L}$. Za dvakratno ločljivost potrebuješ štirikrat daljšo kolono in štirikrat daljšo analizo.« -/
theorem napaka_dolzina (t1 t2 w1 w2 : ℝ → ℝ) (p : Podaljsek t1 t2 w1 w2) (L L' : ℝ) (h : 0 < L) (h' : 0 < L') (hR : 0 < Rs (t1 L) (t2 L) (w1 L) (w2 L)) :
    w2 L' = √(L' / L) * w2 L ∧ (Rs (t1 L') (t2 L') (w1 L') (w2 L') = 2 * Rs (t1 L) (t2 L) (w1 L) (w2 L) ↔ L' = 4 * L) ∧ t2 (4 * L) = 4 * t2 L ∧
      Rs (t1 (2 * L)) (t2 (2 * L)) (w1 (2 * L)) (w2 (2 * L)) < 2 * Rs (t1 L) (t2 L) (w1 L) (w2 L) := by
  have k := p.raste h h'
  refine ⟨k.2.2.2.1, ?_, by rw [(p.raste h (show 0 < 4 * L by positivity)).2.1]; field_simp, ?_⟩
  · rw [k.2.2.2.2, mul_left_inj' hR.ne', Real.sqrt_eq_iff_mul_self_eq (by positivity) (by norm_num), div_eq_iff h.ne']
    constructor <;> intro h <;> linarith
  · rw [(p.raste h (show 0 < 2 * L by positivity)).2.2.2.2, show 2 * L / L = 2 by field_simp]
    have := k141; rw [abs_lt] at this
    exact mul_lt_mul_of_pos_right (by norm_num at this; linarith [this.2]) hR

example := napaka_dolzina _ _ _ _ sPrica.p 15 60 (by norm_num) (by norm_num) (by rw [(sPrica.rs (by norm_num)).1]; exact Real.sqrt_pos.2 (by norm_num))

/-- Enaki površini pri različnih odzivih b₁ ≠ b₂ pomenita različni koncentraciji.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#napaka-umeritev
besedilo: »Enaki površini benzena in toluena ne pomenita enakih koncentracij« -/
theorem napaka_umeritev (A b1 b2 c1 c2 : ℝ) (h0 : A ≠ 0) (h1 : A = b1 * c1) (h2 : A = b2 * c2) (hb : b1 ≠ b2) : c1 ≠ c2 := by
  rintro rfl
  have : c1 ≠ 0 := by rintro rfl; exact h0 (by rw [h1, mul_zero])
  exact hb (mul_right_cancel₀ this (h1.symm.trans h2))

example := napaka_umeritev 2 1 2 2 1 two_ne_zero (by norm_num) (by norm_num) (by norm_num)

/-- Pri premici A = a + b c je c = A/b natanko tedaj, ko je a = 0; pravilno je c₀ = f (A − a)/b.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#napaka-odsek
besedilo: »**Pozabljen odsek ali razredčitev.** $c = A/b$ je pravilno le, če je $a = 0$. Najprej odštej odsek, nato deli z naklonom in na koncu pomnoži s faktorjem razredčitve.« -/
theorem napaka_odsek (A a b c c0 f : ℝ) (hb : b ≠ 0) (h : A = a + b * c) (h0 : c0 = f * c) : (c = A / b ↔ a = 0) ∧ c0 = f * ((A - a) / b) := by
  refine ⟨?_, p4_formula A a b c c0 f hb h0 h⟩
  rw [eq_div_iff hb, h]; constructor <;> intro h <;> linarith

example := napaka_odsek 1 0 1 1 1 1 one_ne_zero (by norm_num) (by norm_num)

/-! ## Povzetek in izpit -/

/-- Absorbance snovi v isti kiveti se seštevajo.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#povzetek-absorbanca
besedilo: »Spektrometrija meri vse snovi v kiveti hkrati (absorbance se seštevajo)« -/
theorem povzetek_absorbanca (b ε1 ε2 c1 c2 A : ℝ) (h : A = -lg ((10 : ℝ) ^ (-(ε1 * b * c1)) * (10 : ℝ) ^ (-(ε2 * b * c2)))) : A = ε1 * b * c1 + ε2 * b * c2 := by
  rw [h, ← Real.rpow_add (by norm_num), Real.logb_rpow (by norm_num) (by norm_num)]; ring

example := povzetek_absorbanca 1 1 1 1 1 _ rfl

/-- Večji K = c_S/c_M pomeni daljši retencijski čas.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#povzetek-porazdelitev
besedilo: »Ločba temelji na porazdelitvi med stacionarno in mobilno fazo, $K = c_\mathrm{S}/c_\mathrm{M}$; večji $K$ pomeni daljši retencijski čas $t_\mathrm{R}$.« -/
theorem povzetek_porazdelitev (cS cM cS' cM' VS VM L u tM tR tR' : ℝ) (k : Kolona cS cM VS VM L u tM tR) (k' : Kolona cS' cM' VS VM L u tM tR') (h : cS / cM < cS' / cM') : tR < tR' := (kasneje k k').1 h

example := povzetek_porazdelitev _ _ _ _ _ _ _ _ _ _ _ (kPrica 1 zero_le_one) (kPrica 2 zero_le_two) (by norm_num)

/-- N iz širine w = 4σ, bazna ločba R_s ≥ 1,5 kot pogoj za razdaljo (vsaj 1,5 povprečne širine) in rast s √L.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#povzetek-locljivost
besedilo: »Število podov $N = 16\,(t_\mathrm{R}/w)^2$; ločljivost $R_\mathrm{s} = \dfrac{2\,(t_\mathrm{R,2} - t_\mathrm{R,1})}{w_1 + w_2}$; $R_\mathrm{s} \geq 1{,}5$ pomeni bazno ločbo. $R_\mathrm{s}$ raste s $\sqrt{L}$.« -/
theorem povzetek_locljivost (tR σ w : ℝ) (hσ : 0 < σ) (h : w = 4 * σ) : (tR / σ) ^ 2 = 16 * (tR / w) ^ 2 ∧ (∀ t1 t2 w1 w2 : ℝ, 0 < w1 + w2 → (1.5 ≤ Rs t1 t2 w1 w2 ↔ 1.5 * ((w1 + w2) / 2) ≤ t2 - t1)) ∧
    ∀ t1 t2 w1 w2 : ℝ → ℝ, Podaljsek t1 t2 w1 w2 → ∃ C, ∀ L, 0 < L → Rs (t1 L) (t2 L) (w1 L) (w2 L) = C * √L := by
  refine ⟨by rw [h]; field_simp; norm_num, fun t1 t2 w1 w2 h => ?_, koren_dolzine⟩
  unfold Rs; rw [le_div_iff₀ h]; constructor <;> intro h <;> linarith

example := povzetek_locljivost 1 1 4 one_pos (by norm_num)

/-- Račun koncentracije iz premice in notranji standard: razmerje površin ni odvisno od injicirane prostornine V.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#povzetek-kvantifikacija
besedilo: »Kvantifikacija: površina vrha proti koncentraciji standardov, premica $y = a + b\,c$ po metodi najmanjših kvadratov; $c = f \cdot (y - a)/b$. Notranji standard izniči nihanja injiciranega volumna.« -/
theorem povzetek_kvantifikacija (y a b c c0 f : ℝ) (hb : b ≠ 0) (h0 : c0 = f * c) (h : y = a + b * c) : c0 = f * (y - a) / b ∧
    ∀ rx ris cx cis V V' : ℝ, 0 < V → 0 < V' → rx * (cx * V') / (ris * (cis * V')) = rx * (cx * V) / (ris * (cis * V)) := by
  refine ⟨by rw [p4_formula y a b c c0 f hb h0 h, mul_div_assoc], fun rx ris cx cis V V' h1 h2 => ?_⟩
  rw [← mul_assoc, ← mul_assoc, mul_div_mul_right _ _ h2.ne', ← mul_assoc, ← mul_assoc, mul_div_mul_right _ _ h1.ne']

example := (povzetek_kvantifikacija 1 0 1 1 1 1 one_ne_zero (by norm_num) (by norm_num)).2 1 1 1 1 1 2 one_pos two_pos

/-- Obe zvezi iz modela hitrosti: t_R = t_M(1 + k) in k = K V_S/V_M; pogoji so v strukturi `Kolona`.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#izpit-retencija
besedilo: »izpeljavo $t_\mathrm{R} = t_\mathrm{M}(1 + k)$ in $k = KV_\mathrm{S}/V_\mathrm{M}$ s pogoji;« -/
theorem izpit_retencija (cS cM VS VM L u tM tR : ℝ) (o : Kolona cS cM VS VM L u tM tR) : tR = tM * (1 + kf tR tM) ∧ kf tR tM = cS / cM * VS / VM := by
  have h := retencijski_faktor _ _ _ _ _ _ _ _ _ _ o rfl rfl; exact ⟨h.2, h.1⟩

example := izpit_retencija _ _ _ _ _ _ _ _ (kPrica 1 zero_le_one)

/-- Gaussov vrh: w med presečiščema tangent v prevojih, w₁/₂ med točkama na polovični višini; koeficient 5,54 je zaokrožen 8 ln 2 (dokazana razlika pod 0,0055).
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#izpit-podi
besedilo: »zvezo $N = 16\,(t_\mathrm{R}/w)^2 \approx 5{,}54\,(t_\mathrm{R}/w_{1/2})^2$ za Gaussov vrh;« -/
theorem izpit_podi (tR σ s1 s2 h1 h2 : ℝ) (hσ : 0 < σ) (a1 : tangenta tR σ (tR - σ) s1 = 0) (a2 : tangenta tR σ (tR + σ) s2 = 0) (l : h1 < h2) (b1 : gauss tR σ h1 = 1 / 2) (b2 : gauss tR σ h2 = 1 / 2) :
    (tR / σ) ^ 2 = 16 * (tR / (s2 - s1)) ^ 2 ∧ (tR / σ) ^ 2 = 8 * Real.log 2 * (tR / (h2 - h1)) ^ 2 ∧ |8 * Real.log 2 - 5.54| < 0.0055 :=
  ⟨((sirina_tangenti tR σ hσ).2 s1 s2 _ a1 a2 rfl).2, (sirina_polovicna tR σ h1 h2 _ hσ l b1 b2 rfl).2.2.1, k554.2⟩

example := izpit_podi 0 1 _ _ (0 - 1 * √(2 * Real.log 2)) (0 + 1 * √(2 * Real.log 2)) one_pos ((tangenti one_pos _).2.2 rfl) ((tangenti one_pos _).1.2 rfl) (by linarith [k2355.1]) ((polovica one_pos _).2 (Or.inr rfl))
  ((polovica one_pos _).2 (Or.inl rfl))

/-- Purnellova enačba s posledico: pri nespremenjenih α in k je pri r-kratnem N (r-kratni dolžini) ločljivost √r-kratna.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#izpit-purnell
besedilo: »Purnellovo enačbo z izpeljavo in posledico $R_\mathrm{s} \propto \sqrt L$;« -/
theorem izpit_purnell (t1 t2 tM N w : ℝ) (hM : 0 < tM) (h1 : 0 < kf t1 tM) (h2 : 0 < kf t2 tM) (hN : 0 < N) (hw : w = 4 * t2 / √N) :
    Rs t1 t2 w w = P N (kf t2 tM / kf t1 tM) (kf t2 tM) ∧ ∀ r α k, 0 < r → P (r * N) α k = √r * P N α k :=
  ⟨(purnell hM h1 h2 hN rfl rfl hw).2.2.2.2, fun r α k h => by unfold P; rw [Real.sqrt_mul h.le]; ring⟩

example := (izpit_purnell 2 3 1 1 _ one_pos (by norm_num [kf]) (by norm_num [kf]) one_pos rfl).2 2 1 1 two_pos

/-! ## Naloga 1 -/

/-- Število podov in višina podu (v µm).
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#n1-podi
besedilo: »$N = 5{,}54 \cdot (3{,}30/0{,}0825)^2 = 5{,}54 \cdot 1600 = 8864$; $H = 0{,}150\,\mathrm{m}/8864 \approx 1{,}69 \cdot 10^{-5}\,\mathrm{m} = 16{,}9\,\mathrm{µm}$.« -/
theorem n1_podi : (3.30 / 0.0825 : ℝ) ^ 2 = 1600 ∧ (5.54 * (3.30 / 0.0825) ^ 2 : ℝ) = 8864 ∧ |(0.150 / 8864 : ℝ) - 1.69e-5| < 0.005e-5 ∧ |(0.150 / 8864 * 10 ^ 6 : ℝ) - 16.9| < 0.05 := by norm_num [abs_lt]

/-- Retencijska faktorja in selektivnost.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#n1-faktorja
besedilo: »$k_\mathrm{A} = (3{,}00 - 1{,}00)/1{,}00 = 2{,}00$, $k_\mathrm{B} = 2{,}30$, $\alpha = 2{,}30/2{,}00 = 1{,}15$.« -/
theorem n1_faktorja : kf 3.00 1.00 = 2.00 ∧ kf 3.30 1.00 = 2.30 ∧ kf 3.30 1.00 / kf 3.00 1.00 = 1.15 := by unfold kf; norm_num

/-- pomozno -/
theorem k8864 : 94.148 < √(8864 : ℝ) ∧ √(8864 : ℝ) < 94.15 := ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩

/-- Trije členi Purnellove enačbe.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#n1-cleni
besedilo: »Členi Purnellove enačbe: $\sqrt{8864}/4 \approx 23{,}54$; $(\alpha - 1)/\alpha = 0{,}15/1{,}15 \approx 0{,}1304$; $k_\mathrm{B}/(1 + k_\mathrm{B}) = 2{,}30/3{,}30 \approx 0{,}697$.« -/
theorem n1_cleni : |√8864 / 4 - 23.54| < 0.005 ∧ |((1.15 - 1) / 1.15 : ℝ) - 0.1304| < 0.00005 ∧ |(2.30 / (1 + 2.30) : ℝ) - 0.697| < 0.0005 := by
  have := k8864
  exact ⟨by rw [abs_lt]; constructor <;> linarith [this.1, this.2], by norm_num [abs_lt], by norm_num [abs_lt]⟩

/-- Ločljivost iz Purnellove enačbe (zmnožek zaokroženih členov in nezaokrožen račun); večja je od 1,5.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#n1-locljivost
besedilo: »$R_\mathrm{s} \approx 23{,}54 \cdot 0{,}1304 \cdot 0{,}697 \approx 2{,}14$; vrhova sta ločena z rezervo.« -/
theorem n1_locljivost : |(23.54 * 0.1304 * 0.697 : ℝ) - 2.14| < 0.005 ∧ |P 8864 1.15 2.30 - 2.14| < 0.005 ∧ 1.5 < P 8864 1.15 2.30 := by
  have := k8864
  unfold P
  refine ⟨by norm_num [abs_lt], by rw [abs_lt]; constructor <;> norm_num at * <;> linarith [this.1, this.2], by norm_num at *; linarith [this.1]⟩

/-- Najmanjši člen k/(1+k), ki še da R_s = 1,5.
pomozno -/
noncomputable def x0 : ℝ := 1.5 / (√8864 / 4 * ((1.15 - 1) / 1.15))

/-- pomozno -/
theorem x0m : 0.48857 < x0 ∧ x0 < 0.48860 := by
  have := k8864
  have p : 0 < √8864 / 4 * ((1.15 - 1) / 1.15) := mul_pos (by linarith [this.1]) (by norm_num)
  unfold x0; constructor
  · rw [lt_div_iff₀ p]; norm_num at *; linarith [this.2]
  · rw [div_lt_iff₀ p]; norm_num at *; linarith [this.1]

/-- pomozno -/
theorem pogoj (k : ℝ) : 1.5 ≤ P 8864 1.15 k ↔ x0 ≤ k / (1 + k) := by
  have p : 0 < √8864 / 4 * ((1.15 - 1) / 1.15) := mul_pos (by linarith [k8864.1]) (by norm_num)
  unfold x0 P; rw [div_le_iff₀ p, mul_comm (k / (1 + k))]

/-- pomozno -/
theorem obrat {x k : ℝ} (hk : 0 < k) (hx : x < 1) : x ≤ k / (1 + k) ↔ x / (1 - x) ≤ k := by
  rw [le_div_iff₀ (by linarith), div_le_iff₀ (by linarith)]; constructor <;> intro h <;> linarith

/-- Pogoj za k_B; meja je iz nezaokroženih členov 0,48859 (z zaokroženima 23,54 in 0,1304 bi bila 0,4887).
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#n1-pogoj
besedilo: »Pogoj $R_\mathrm{s} \ge 1{,}5$ pri nespremenjenih $N$ in $\alpha$: $\dfrac{k_\mathrm{B}}{1 + k_\mathrm{B}} \ge \dfrac{1{,}5}{23{,}54 \cdot 0{,}1304} \approx 0{,}4886$.« -/
theorem n1_pogoj (k : ℝ) : (1.5 ≤ P 8864 1.15 k ↔ 1.5 / (√8864 / 4 * ((1.15 - 1) / 1.15)) ≤ k / (1 + k)) ∧ |1.5 / (√8864 / 4 * ((1.15 - 1) / 1.15)) - 0.4886| < 0.00005 ∧ |(1.5 / (23.54 * 0.1304) : ℝ) - 0.4886| < 0.0001 := by
  have := x0m; unfold x0 at this
  exact ⟨pogoj k, by rw [abs_lt]; constructor <;> linarith [this.1, this.2], by norm_num [abs_lt]⟩

/-- pomozno -/
theorem kmin : 0.9553 < x0 / (1 - x0) ∧ x0 / (1 - x0) < 0.9555 := by
  have := x0m
  constructor
  · rw [lt_div_iff₀ (by linarith [this.2])]; linarith [this.1]
  · rw [div_lt_iff₀ (by linarith [this.2])]; linarith [this.2]

/-- Obrat x = k/(1+k) ↔ k = x/(1−x) in najmanjši dovoljeni k_B ≈ 0,955.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#n1-najmanj
besedilo: »Iz $x = k/(1+k)$ sledi $k = x/(1 - x)$, zato $k_\mathrm{B} \ge 0{,}4886/0{,}5114 \approx 0{,}955$.« -/
theorem n1_najmanj : (∀ x k : ℝ, x ≠ 1 → 1 + k ≠ 0 → (x = k / (1 + k) ↔ k = x / (1 - x))) ∧ IsLeast {k | 0 < k ∧ 1.5 ≤ P 8864 1.15 k} (x0 / (1 - x0)) ∧ |x0 / (1 - x0) - 0.955| < 0.0005 ∧ |(0.4886 / 0.5114 : ℝ) - 0.955| < 0.0005 := by
  have m := x0m; have k := kmin
  refine ⟨fun x k h1 h2 => ?_, ⟨⟨by linarith [k.1], ?_⟩, fun k' ⟨h, h'⟩ => (obrat h (by linarith [m.2])).1 ((pogoj k').1 h')⟩, by rw [abs_lt]; constructor <;> linarith [k.1, k.2], by norm_num [abs_lt]⟩
  · rw [eq_div_iff h2, eq_div_iff (sub_ne_zero.2 h1.symm)]; constructor <;> intro h <;> linarith
  · rw [pogoj, obrat (by linarith [k.1]) (by linarith [m.2])]

example := n1_najmanj.1 (1 / 2) 1 (by norm_num) (by norm_num)

/-- Časa pri najmanjšem k_B (nezaokrožen 0,9554): t_B ≈ 1,96, k_A ≈ 0,831, t_A ≈ 1,83. Iz zaokroženega 0,955 bi bil k_A = 0,8304.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#n1-casa
besedilo: »Pri $k_\mathrm{B} = 0{,}955$: $t_\mathrm{R,B} = 1{,}00 \cdot (1 + 0{,}955) \approx 1{,}96\,\mathrm{min}$; $k_\mathrm{A} = 0{,}955/1{,}15 \approx 0{,}831$, $t_\mathrm{R,A} \approx 1{,}83\,\mathrm{min}$.« -/
theorem n1_casa (kA kB tA tB : ℝ) (h : IsLeast {k | 0 < k ∧ 1.5 ≤ P 8864 1.15 k} kB) (h1 : kB / kA = 1.15) (h2 : kf tB 1.00 = kB) (h3 : kf tA 1.00 = kA) :
    |tB - 1.96| < 0.005 ∧ |kA - 0.831| < 0.0005 ∧ |tA - 1.83| < 0.005 := by
  have e := h.unique n1_najmanj.2.1; have k := kmin
  rw [← e] at k
  have a0 : kA ≠ 0 := by rintro rfl; norm_num at h1
  rw [div_eq_iff a0] at h1
  unfold kf at h2 h3
  refine ⟨?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num at * <;> linarith [k.1, k.2]

/-- pomozno -/
theorem n1w : x0 / (1 - x0) / (x0 / (1 - x0) / 1.15) = 1.15 := by
  have := kmin; have p : 0 < x0 / (1 - x0) := by linarith [this.1]
  generalize x0 / (1 - x0) = z at p; field_simp

example := n1_casa _ _ (1 + x0 / (1 - x0) / 1.15) (1 + x0 / (1 - x0)) n1_najmanj.2.1 n1w (by unfold kf; norm_num) (by unfold kf; norm_num)

/-- Odgovor: k_B okoli 0,96; čas do drugega vrha se s 3,30 min skrajša za okoli 40 % (dokazano med 40 in 41,5 %).
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#n1-odgovor
besedilo: »Odgovor: $N = 8864$, $H \approx 17\,\mathrm{µm}$, $k_\mathrm{A} = 2{,}00$, $k_\mathrm{B} = 2{,}30$, $\alpha = 1{,}15$, $R_\mathrm{s} \approx 2{,}1$; $k_\mathrm{B}$ lahko zmanjšamo na okoli $0{,}96$, snovi izideta pri $1{,}83$ in $1{,}96\,\mathrm{min}$, analiza se skrajša za okoli $40\,\%$.« -/
theorem n1_odgovor (kA kB tA tB : ℝ) (h : IsLeast {k | 0 < k ∧ 1.5 ≤ P 8864 1.15 k} kB) (h1 : kB / kA = 1.15) (h2 : kf tB 1.00 = kB) (h3 : kf tA 1.00 = kA) :
    |(0.150 / 8864 * 10 ^ 6 : ℝ) - 17| < 0.5 ∧ |P 8864 1.15 2.30 - 2.1| < 0.05 ∧ |kB - 0.96| < 0.005 ∧ |tA - 1.83| < 0.005 ∧ |tB - 1.96| < 0.005 ∧ 40 < (3.30 - tB) / 3.30 * 100 ∧ (3.30 - tB) / 3.30 * 100 < 41.5 := by
  have c := n1_casa kA kB tA tB h h1 h2 h3
  have e := h.unique n1_najmanj.2.1; have k := kmin
  rw [← e] at k
  have q := n1_locljivost.2.1
  have t := c.1; rw [abs_lt] at t q
  refine ⟨by norm_num [abs_lt], ?_, ?_, c.2.2, c.1, ?_, ?_⟩
  · rw [abs_lt]; constructor <;> norm_num at q ⊢ <;> linarith [q.1, q.2]
  · rw [abs_lt]; constructor <;> norm_num at k ⊢ <;> linarith [k.1, k.2]
  · norm_num at t ⊢; linarith [t.1, t.2]
  · norm_num at t ⊢; linarith [t.1, t.2]

example := n1_odgovor _ _ (1 + x0 / (1 - x0) / 1.15) (1 + x0 / (1 - x0)) n1_najmanj.2.1 n1w (by unfold kf; norm_num) (by unfold kf; norm_num)

/-! ## Naloga 2 -/

/-- k je hkrati razmerje časov in razmerje množin v stacionarni in mobilni fazi; snov 2 z večjim k izide kasneje.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#n2-definiciji
besedilo: »$k = (t_\mathrm{R} - t_\mathrm{M})/t_\mathrm{M}$ je razmerje časa (in množine) snovi v stacionarni fazi proti mobilni; $\alpha = k_2/k_1$, snov 2 izide kasneje.« -/
theorem n2_definiciji (cS cM cS' cM' VS VM L u tM t1 t2 d : ℝ) (o : Kolona cS cM VS VM L u tM t1) (o' : Kolona cS' cM' VS VM L u tM t2) (hd : d = cM * VM / (cM * VM + cS * VS)) :
    kf t1 tM = (t1 - d * t1) / (d * t1) ∧ kf t1 tM = cS * VS / (cM * VM) ∧ kf t2 tM / kf t1 tM = cS' / cM' / (cS / cM) ∧ (kf t1 tM < kf t2 tM ↔ t1 < t2) := by
  have h := retencija_izpeljava _ _ _ _ _ _ _ _ _ _ o rfl hd
  have t0 := o.osnove.1
  refine ⟨by rw [h.2.2.2.2.2.1]; rfl, by rw [kf, o.osnove.2.2.2.2, h.2.2.2.2.1], ?_, ?_⟩
  · have a := o.hVS; have b := o.hVM
    rw [kf, kf, o.osnove.2.2.2.2, o'.osnove.2.2.2.2, div_div_div_cancel_right₀ b.ne', mul_div_mul_right _ _ a.ne']
  · unfold kf; rw [div_lt_div_iff_of_pos_right t0, sub_lt_sub_iff_right]

example := n2_definiciji _ _ _ _ _ _ _ _ _ _ _ _ (kPrica 1 zero_le_one) (kPrica 2 zero_le_two) rfl

/-- Delež v mobilni fazi in povprečna hitrost L/t_R.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#n2-hitrost
besedilo: »Pri hitrem ravnotežju je delež množine v mobilni fazi $1/(1 + KV_\mathrm{S}/V_\mathrm{M})$; le takrat se molekula giblje s hitrostjo $u$, zato je njena povprečna hitrost $u/(1 + k)$ s $k = KV_\mathrm{S}/V_\mathrm{M}$.« -/
theorem n2_hitrost (cS cM VS VM L u tM tR : ℝ) (o : Kolona cS cM VS VM L u tM tR) : cM * VM / (cM * VM + cS * VS) = 1 / (1 + cS / cM * VS / VM) ∧ L / tR = u / (1 + kf tR tM) ∧ kf tR tM = cS / cM * VS / VM := by
  have h := retencija_izpeljava _ _ _ _ _ _ _ _ _ _ o rfl rfl
  have k : kf tR tM = cS / cM * VS / VM := o.osnove.2.2.2.2
  exact ⟨h.1, by rw [k]; exact h.2.1, k⟩

example := n2_hitrost _ _ _ _ _ _ _ _ (kPrica 1 zero_le_one)

/-- Čas za dolžino L.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#n2-cas
besedilo: »Čas za dolžino $L$: $t_\mathrm{R} = L(1 + k)/u = t_\mathrm{M}(1 + k)$.« -/
theorem n2_cas (cS cM VS VM L u tM tR : ℝ) (o : Kolona cS cM VS VM L u tM tR) : tR = L * (1 + kf tR tM) / u ∧ tR = tM * (1 + kf tR tM) := by
  have k : kf tR tM = cS / cM * VS / VM := o.osnove.2.2.2.2
  rw [k]; have h := o.osnove.2.2.2.1
  exact ⟨by rw [h, o.osnove.2.1]; ring, h⟩

example := n2_cas _ _ _ _ _ _ _ _ (kPrica 1 zero_le_one)

/-- Vstavljena širina w₁ = w₂ = 4 t_R,2/√N (enakost namesto približka).
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#n2-vstavitev
besedilo: »Predpostavimo Gaussova vrhova z enakim $N$ in $w_1 \approx w_2 = 4t_\mathrm{R,2}/\sqrt N$. Potem $R_\mathrm{s} = \dfrac{2\,\Delta t_\mathrm{R}}{w_1 + w_2} = \dfrac{\sqrt N\,t_\mathrm{M}(k_2 - k_1)}{4\,t_\mathrm{M}(1 + k_2)}$.« -/
theorem n2_vstavitev (t1 t2 tM N w : ℝ) (hM : 0 < tM) (h1 : 0 < kf t1 tM) (h2 : 0 < kf t2 tM) (hN : 0 < N) (hw : w = 4 * t2 / √N) :
    Rs t1 t2 w w = √N * tM * (kf t2 tM - kf t1 tM) / (4 * tM * (1 + kf t2 tM)) := by
  have h := purnell hM h1 h2 hN rfl rfl hw
  rw [h.1, h.2.1]; field_simp

example := n2_vstavitev 2 3 1 1 _ one_pos (by norm_num [kf]) (by norm_num [kf]) one_pos rfl

/-- Preoblikovanje člena in Purnellova enačba.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#n2-purnell
besedilo: »Z $\dfrac{k_2 - k_1}{1 + k_2} = \dfrac{\alpha - 1}{\alpha} \cdot \dfrac{k_2}{1 + k_2}$ dobimo $R_\mathrm{s} = \dfrac{\sqrt N}{4} \cdot \dfrac{\alpha - 1}{\alpha} \cdot \dfrac{k_2}{1 + k_2}$.« -/
theorem n2_purnell (t1 t2 tM N w α : ℝ) (hM : 0 < tM) (h1 : 0 < kf t1 tM) (h2 : 0 < kf t2 tM) (hN : 0 < N) (hw : w = 4 * t2 / √N) (hα : α = kf t2 tM / kf t1 tM) :
    (kf t2 tM - kf t1 tM) / (1 + kf t2 tM) = (α - 1) / α * (kf t2 tM / (1 + kf t2 tM)) ∧ Rs t1 t2 w w = √N / 4 * ((α - 1) / α) * (kf t2 tM / (1 + kf t2 tM)) := by
  have h := purnell hM h1 h2 hN rfl rfl hw
  rw [hα]; exact ⟨by rw [h.2.2.1, h.2.2.2.1], h.2.2.2.2⟩

example := n2_purnell 2 3 1 1 _ _ one_pos (by norm_num [kf]) (by norm_num [kf]) one_pos rfl rfl

/-- pomozno -/
theorem P_k {N α k k' : ℝ} (hN : 0 < N) (hα : 1 < α) : P N α k' / P N α k = k' / (1 + k') / (k / (1 + k)) := by
  have q : 0 < √N := Real.sqrt_pos.2 hN
  have : √N / 4 * ((α - 1) / α) ≠ 0 := (mul_pos (by positivity) (div_pos (by linarith) (by linarith))).ne'
  unfold P; rw [mul_div_mul_left _ _ this]

/-- Podvojitev k₂ z 10 na 20 poveča ločljivost za okoli 5 % (1,0476-krat), čas t_M(1 + k₂) pa 1,91-krat.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#n2-podvojitev
besedilo: »Podvojitev $k_2$: $k_2/(1 + k_2)$ zraste z $10/11 \approx 0{,}909$ na $20/21 \approx 0{,}952$, $R_\mathrm{s}$ le za okoli $5\,\%$, čas analize pa se skoraj podvoji.« -/
theorem n2_podvojitev (N α tM : ℝ) (hN : 0 < N) (hα : 1 < α) (hM : 0 < tM) : |(10 / (1 + 10) : ℝ) - 0.909| < 0.0005 ∧ |(20 / (1 + 20) : ℝ) - 0.952| < 0.0005 ∧
    |P N α 20 / P N α 10 - 1.05| < 0.005 ∧ |tM * (1 + 20) / (tM * (1 + 10)) - 1.91| < 0.005 := by
  refine ⟨by norm_num [abs_lt], by norm_num [abs_lt], by rw [P_k hN hα]; norm_num [abs_lt], by rw [mul_div_mul_left _ _ hM.ne']; norm_num [abs_lt]⟩

example := n2_podvojitev 1 2 1 one_pos one_lt_two one_pos

/-- pomozno -/
theorem P_a {N k : ℝ} (hN : 0 < N) (hk : 0 < k) : |P N 1.10 k / P N 1.05 k - 1.91| < 0.005 := by
  have q : 0 < √N := Real.sqrt_pos.2 hN
  have e : P N 1.10 k / P N 1.05 k = (1.10 - 1) / 1.10 / ((1.05 - 1) / 1.05) := by
    unfold P
    rw [mul_right_comm, mul_right_comm (√N / 4) ((1.05 - 1) / 1.05), mul_div_mul_left _ _ (by positivity)]
  rw [e]; norm_num [abs_lt]

/-- Povečanje α s 1,05 na 1,10 poveča ločljivost okoli 1,91-krat.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#n2-selektivnost
besedilo: »Večja selektivnost: $(\alpha - 1)/\alpha$ zraste z $0{,}05/1{,}05 \approx 0{,}0476$ na $0{,}10/1{,}10 \approx 0{,}0909$, $R_\mathrm{s}$ pa okoli $1{,}91$-krat.« -/
theorem n2_selektivnost (N k : ℝ) (hN : 0 < N) (hk : 0 < k) : |((1.05 - 1) / 1.05 : ℝ) - 0.0476| < 0.00005 ∧ |((1.10 - 1) / 1.10 : ℝ) - 0.0909| < 0.00005 ∧ |P N 1.10 k / P N 1.05 k - 1.91| < 0.005 :=
  ⟨by norm_num [abs_lt], by norm_num [abs_lt], P_a hN hk⟩

example := n2_selektivnost 1 10 one_pos (by norm_num)

/-- Od k₂ = 10 naprej še tako velik k poveča ločljivost manj kot za desetino, večji α (1,10) pa skoraj podvoji; zato je smiselno povečati α.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#n2-odgovor
besedilo: »Odgovor: pri velikem $k$ je smiselno povečati $\alpha$« -/
theorem n2_odgovor (N k : ℝ) (hN : 0 < N) (hk : 10 ≤ k) : P N 1.05 k / P N 1.05 10 < 1.1 ∧ 1.9 < P N 1.10 10 / P N 1.05 10 := by
  constructor
  · rw [P_k hN (by norm_num), div_lt_iff₀ (by norm_num), div_lt_iff₀ (by linarith)]; norm_num
  · have := P_a hN (show (0 : ℝ) < 10 by norm_num); rw [abs_lt] at this; norm_num at this ⊢; linarith [this.1]

example := n2_odgovor 1 20 one_pos (by norm_num)

/-! ## Na sliki in kviz -/

/-- Konci vrhov so sredina ± polovica širine; vrhova se ne prekrivata natanko pri R_s ≥ 1, dotikata se natanko pri R_s = 1. Pri podatkih primera 1 je med njima 0,15 min bazne linije.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#slika-vrhova
besedilo: »Benzenov vrh se začne pri $4{,}06$ in konča pri $4{,}34\,\mathrm{min}$ (sredina $\pm$ polovica širine), toluenov se začne pri $4{,}49\,\mathrm{min}$. Med njima je kratek odsek bazne linije, zato $R_\mathrm{s} = 1{,}5$ pomeni »ravno še ločena«. Pri $R_\mathrm{s} = 1$ bi se vrhova dotikala« -/
theorem slika_vrhova : (4.20 - 0.28 / 2 : ℝ) = 4.06 ∧ (4.20 + 0.28 / 2 : ℝ) = 4.34 ∧ (4.65 - 0.32 / 2 : ℝ) = 4.49 ∧ (4.49 - 4.34 : ℝ) = 0.15 ∧ Rs 4.20 4.65 0.28 0.32 = 1.5 ∧
    ∀ t1 t2 w1 w2 : ℝ, 0 < w1 + w2 → (Rs t1 t2 w1 w2 = 1 ↔ t1 + w1 / 2 = t2 - w2 / 2) ∧ (1 ≤ Rs t1 t2 w1 w2 ↔ t1 + w1 / 2 ≤ t2 - w2 / 2) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by unfold Rs; norm_num, fun t1 t2 w1 w2 h => ⟨?_, ?_⟩⟩
  · unfold Rs; rw [div_eq_one_iff_eq h.ne']; constructor <;> intro h <;> linarith
  · unfold Rs; rw [le_div_iff₀ h]; constructor <;> intro h <;> linarith

example := slika_vrhova.2.2.2.2.2 1 2 1 1 (by norm_num)

/-- Večji K pomeni večji delež časa v stacionarni fazi in kasnejši izid (napačna izbira trdi obratno).
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#kviz-prej
besedilo: »Večji $K$ pomeni, da je snov več časa v stacionarni fazi, zato izide kasneje.« -/
theorem kviz_prej (cS cM cS' cM' VS VM L u tM tR tR' : ℝ) (k : Kolona cS cM VS VM L u tM tR) (k' : Kolona cS' cM' VS VM L u tM tR') (h : cS / cM < cS' / cM') : (tR - tM) / tR < (tR' - tM) / tR' ∧ tR < tR' := by
  have l := (kasneje k k').1 h
  have t0 := k.osnove.1
  have r : tM ≤ tR := by
    have e := k.osnove.2.2.2.2
    have : 0 ≤ (tR - tM) / tM := by rw [e]; have := k.hS; have := k.hM; have := k.hVS; have := k.hVM; positivity
    have := (div_nonneg_iff.1 this).resolve_right (fun q => by linarith [q.2]); linarith [this.1]
  refine ⟨?_, l⟩
  rw [div_lt_div_iff₀ (by linarith) (by linarith)]; nlinarith

example := kviz_prej _ _ _ _ _ _ _ _ _ _ _ (kPrica 1 zero_le_one) (kPrica 2 zero_le_two) (by norm_num)

/-- 0,40 je razlika časov, ne ločljivost (ta je 1,0).
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#kviz-razlika
besedilo: »To je le razlika retencijskih časov v minutah, ne ločljivost. Primerjati jo moraš s širinama.« -/
theorem kviz_razlika : (7.80 - 7.40 : ℝ) = 0.40 ∧ Rs 7.40 7.80 0.40 0.40 ≠ 0.40 := by unfold Rs; norm_num

/-- Brez faktorja 2 pride 0,5, polovica prave vrednosti.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#kviz-faktor
besedilo: »Pozabil si faktor $2$ v števcu (razdaljo primerjamo s povprečno širino).« -/
theorem kviz_faktor : ((7.80 - 7.40) / (0.40 + 0.40) : ℝ) = 0.5 ∧ ((7.80 - 7.40) / (0.40 + 0.40) : ℝ) = Rs 7.40 7.80 0.40 0.40 / 2 := by unfold Rs; norm_num

/-- Dvojna razlika, deljena le z eno širino, da 2,0, dvakrat preveč.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#kviz-sirina
besedilo: »Razdaljo si delil le z eno širino. Imenovalec je vsota obeh širin.« -/
theorem kviz_sirina : (2 * (7.80 - 7.40) / 0.40 : ℝ) = 2.0 ∧ (2 * (7.80 - 7.40) / 0.40 : ℝ) = 2 * Rs 7.40 7.80 0.40 0.40 := by unfold Rs; norm_num

/-- Prava ločljivost 1,0 je pod mejo 1,5.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#kviz-locljivost
besedilo: »$R_\mathrm{s} = \dfrac{2 \cdot 0{,}40}{0{,}40 + 0{,}40} = 1{,}0$. Vrhova se še prekrivata, za bazno ločbo potrebujemo $1{,}5$.« -/
theorem kviz_locljivost : Rs 7.40 7.80 0.40 0.40 = 2 * 0.40 / (0.40 + 0.40) ∧ Rs 7.40 7.80 0.40 0.40 = 1.0 ∧ Rs 7.40 7.80 0.40 0.40 < 1.5 := by unfold Rs; norm_num

/-- pomozno -/
theorem kv {c : ℝ} (h : 1070 = 120 + 95 * c) : c = 10.0 := by norm_num at h ⊢; linarith

/-- Študentov račun 1070/95 ≈ 11,3 je previsok: odštevanje odseka 120 da manjšo koncentracijo.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#kviz-odsek
besedilo: »Rezultat je previsok: del površine ($120$) ni sorazmeren s koncentracijo in ga je treba odšteti.« -/
theorem kviz_odsek (c : ℝ) (h : 1070 = 120 + 95 * c) : |(1070 / 95 : ℝ) - 11.3| < 0.05 ∧ c < 1070 / 95 ∧ 1070 / 95 - c = 120 / 95 := by rw [kv h]; norm_num [abs_lt]

example := kviz_odsek 10 (by norm_num)

/-- Razredčeni vzorec ima f-krat manjšo koncentracijo (ista množina v f-kratni prostornini), zato pri f > 1 množimo s f.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#kviz-razredcitev
besedilo: »Vzorec je bil razredčen, zato je bil prvotno bolj koncentriran. Z razredčitvenim faktorjem množimo.« -/
theorem kviz_razredcitev (c c0 V f : ℝ) (hV : 0 < V) (hc : 0 < c) (hf : 1 < f) (h : c0 * V = c * (f * V)) : c0 = f * c ∧ c < c0 := by
  have e : c0 = f * c := mul_right_cancel₀ hV.ne' (by linarith)
  exact ⟨e, by rw [e]; nlinarith⟩

example := kviz_razredcitev 1 2 1 2 one_pos one_pos one_lt_two (by norm_num)

/-- Naklon: 1 mg/L več prinese 95 enot površine; koncentracijo dobimo z deljenjem prispevka z naklonom.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#kviz-naklon
besedilo: »Naklon $95$ pove, koliko površine prinese $1\,\mathrm{mg/L}$; koncentracijo dobiš z deljenjem.« -/
theorem kviz_naklon (A : ℝ → ℝ) (h : ∀ c, A c = 120 + 95 * c) (c : ℝ) : A (c + 1) - A c = 95 ∧ c = (A c - 120) / 95 := by
  rw [h, h]; constructor
  · ring
  · field_simp; ring

example := kviz_naklon _ (fun _ => rfl) 10

/-- Pravilni račun: 10,0 mg/L v razredčenem, 20,0 mg/L v prvotnem vzorcu.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#kviz-koncentracija
besedilo: »Iz $A = a + b\,c$ sledi $c = (A - a)/b = 950/95 = 10{,}0\,\mathrm{mg/L}$; z razredčitvijo $20{,}0\,\mathrm{mg/L}$.« -/
theorem kviz_koncentracija (c c0 : ℝ) (h : 1070 = 120 + 95 * c) (h0 : c0 = 2 * c) : (∀ A a b c : ℝ, b ≠ 0 → A = a + b * c → c = (A - a) / b) ∧ c = 950 / 95 ∧ c = 10.0 ∧ c0 = 20.0 := by
  refine ⟨fun A a b c hb h => by rw [h]; field_simp; ring, ?_, kv h, ?_⟩
  · rw [kv h]; norm_num
  · rw [h0, kv h]; norm_num

example := (kviz_koncentracija 10 20 (by norm_num) (by norm_num)).1 1 0 1 1 one_ne_zero (by norm_num)

/-- Pri manjši injicirani prostornini V' < V sta obe površini manjši, razmerje pa enako.
trditev: UNI-ULFKKT-ANAL2/kromatografske-metode#kviz-standard
besedilo: »Propan-1-ol je notranji standard. Če se injicira manj vzorca, se zmanjšata obe površini, razmerje pa ostane enako.« -/
theorem kviz_standard (rx ris cx cis V V' : ℝ) (h1 : 0 < rx) (h2 : 0 < ris) (h3 : 0 < cx) (h4 : 0 < cis) (h5 : 0 < V') (h : V' < V) : rx * (cx * V') < rx * (cx * V) ∧ ris * (cis * V') < ris * (cis * V) ∧
    rx * (cx * V') / (ris * (cis * V')) = rx * (cx * V) / (ris * (cis * V)) := by
  have : 0 < V := by linarith
  exact ⟨by gcongr, by gcongr, by field_simp⟩

example := kviz_standard 1 1 1 1 2 1 one_pos one_pos one_pos one_pos one_pos one_lt_two

end Evklid.Lekcije.UNI_ULFKKT_ANAL2.KromatografskeMetode
