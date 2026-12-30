/-
vir: content/lessons/UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov.md
sha256: 78e5fad1ef1cf55ce7373e3e0b2efcedebb1fb904c5f8fd6d9a4e865fc27c2a0
Model: meritve so vektorji realnih števil x : Fin n → ℝ; `pov` je aritmetična sredina, `SK` vsota kvadratov odmikov od nje, `odk` standardni odklon vzorca √(SK/(n − 1)), `sir t x` polovična
širina intervala t·s/√n, `tizr` izračunani t. Enote so izpuščene. V izrekih o verjetnosti je P verjetnostna mera, meritve so neodvisne slučajne spremenljivke s končnim drugim momentom, standardni
odklon je √Var. Studentovi faktorji t so podatki iz tabele lekcije. »≈« je dokazan z mejo pol enote zadnjega zapisanega mesta (»≤«, kjer je vrednost točno na polovici); zaokroženi zapisi
rezultatov so primerjani z nezaokroženimi vrednostmi. Število značilnih števk zapisa (`znacilne`) je število števk celega števila, ki ostane brez decimalne vejice in vodilnih ničel.
Ni v Leanu: da količina (x̄ − μ)√n/s sledi Studentovi porazdelitvi z n − 1 prostostnimi stopnjami in vrednosti njene tabele (dokazano je, da je verjetnost intervala enaka verjetnosti P(|T| ≤ t));
definicije sredine, odklona, RSD in prostostnih stopenj same; da se s z več meritvami ne spremeni (lastnost metode); pravila za zapis značilnih števk kot dogovori; odločitev »sistematska napaka«
kot razlaga vzroka; kemijska reakcija titracije (razmerje 1 : 1 je podatek modela); zgodbe, kontrolne karte, validacija; besedila nalog (podatki so v definicijah in predpostavkah).
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.UNI_ULFKKT_ANAL1.StatisticnaObdelavaRezultatov

open MeasureTheory ProbabilityTheory Set
open scoped NNReal

/-- Vzorec: neodvisne X₁, …, X_n z E(X_i) = μ in D(X_i) = v (= σ²). -/
structure Vzorec {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) {n : ℕ} (X : Fin n → Ω → ℝ) (μ v : ℝ) : Prop where
  neodvisne : iIndepFun X P
  kvadrat : ∀ i, MemLp (X i) 2 P
  pricakovana : ∀ i, ∫ ω, X i ω ∂P = μ
  disperzija : ∀ i, Var[X i; P] = v

/-- Povprečje n števil. -/
noncomputable def pov {n : ℕ} (x : Fin n → ℝ) : ℝ := (∑ i, x i) / n

/-- Vsota kvadratov odmikov od povprečja. -/
noncomputable def SK {n : ℕ} (x : Fin n → ℝ) : ℝ := ∑ i, (x i - pov x) ^ 2

/-- Pomožno: vsota je n-krat povprečje.
pomozno -/
theorem vsota_pov {n : ℕ} (hn : 0 < n) (x : Fin n → ℝ) : ∑ i, x i = n * pov x := by
  have : (n : ℝ) ≠ 0 := by positivity
  rw [pov]; field_simp

/-- Pomožno: razcep vsote kvadratov odmikov od c.
pomozno -/
theorem razcep {n : ℕ} (hn : 0 < n) (x : Fin n → ℝ) (c : ℝ) :
    SK x = ∑ i, (x i - c) ^ 2 - n * (pov x - c) ^ 2 := by
  have h := vsota_pov hn x
  have h1 : ∀ d : ℝ, ∑ i, (x i - d) ^ 2 = ∑ i, x i ^ 2 - 2 * d * ∑ i, x i + n * d ^ 2 := by
    intro d
    simp_rw [sub_sq]
    rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
      nsmul_eq_mul, Finset.mul_sum]
    congr 2
    exact Finset.sum_congr rfl fun i _ => by ring
  rw [SK, h1, h1, h]; ring

/-- Pomožno: E(X̄) = μ (brez neodvisnosti).
pomozno -/
theorem E_pov {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) {n : ℕ} (hn : 0 < n) (X : Fin n → Ω → ℝ) (μ : ℝ)
    (hi : ∀ i, Integrable (X i) P) (hE : ∀ i, ∫ ω, X i ω ∂P = μ) : ∫ ω, pov (fun i => X i ω) ∂P = μ := by
  have : (n : ℝ) ≠ 0 := by positivity
  simp_rw [pov]
  rw [integral_div, integral_finsetSum _ fun i _ => hi i, Finset.sum_congr rfl fun i _ => hE i]
  simp [this]

/-- Standardni odklon vzorca. -/
noncomputable def odk {n : ℕ} (x : Fin n → ℝ) : ℝ := √(SK x / (n - 1))
/-- Polovična širina intervala zaupanja s faktorjem t. -/
noncomputable def sir {n : ℕ} (t : ℝ) (x : Fin n → ℝ) : ℝ := t * odk x / √n
/-- Izračunani t za referenčno vrednost m. -/
noncomputable def tizr {n : ℕ} (x : Fin n → ℝ) (m : ℝ) : ℝ := |pov x - m| * √n / odk x
/-- Število značilnih števk zapisa, ki je brez decimalne vejice celo število N (vodilne ničle odpadejo). -/
def znacilne (N : ℕ) : ℕ := (Nat.digits 10 N).length

/-- Mera n neodvisnih standardnih normalnih spremenljivk, za zglede izpolnljivosti. -/
noncomputable def mP (n : ℕ) : Measure (Fin n → ℝ) := Measure.pi fun _ => gaussianReal 0 1
instance (n : ℕ) : IsProbabilityMeasure (mP n) := by unfold mP; infer_instance

/-- Pomožno: priča za vzorec.
pomozno -/
theorem vP (n : ℕ) : Vzorec (mP n) (fun i ω => ω i) 0 1 := by
  have hp : ∀ i : Fin n, MeasurePreserving (fun ω : Fin n → ℝ => ω i) (mP n) (gaussianReal 0 1) :=
    fun i => measurePreserving_eval (fun _ => gaussianReal 0 1) i
  refine ⟨iIndepFun_pi (X := fun _ x => x) fun _ => aemeasurable_id, fun i => ?_, fun i => ?_, fun i => ?_⟩
  · exact (memLp_id_gaussianReal' 2 (by norm_num)).comp_measurePreserving (hp i)
  · have := integral_map (hp i).measurable.aemeasurable (f := fun x : ℝ => x) (by rw [(hp i).map_eq]; fun_prop)
    rw [(hp i).map_eq, integral_id_gaussianReal] at this
    exact this.symm
  · have := (hp i).variance_fun_comp (f := fun x : ℝ => x) aemeasurable_id
    rw [variance_fun_id_gaussianReal] at this
    exact this

/-- Disperzija linearne kombinacije neodvisnih spremenljivk s končnim drugim momentom: D(∑ cᵢXᵢ) = ∑ cᵢ²D(Xᵢ).
pomozno -/
theorem D_lin {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {n : ℕ} {X : Fin n → Ω → ℝ} (hi : iIndepFun X P)
    (h2 : ∀ i, MemLp (X i) 2 P) (c : Fin n → ℝ) : Var[fun ω => ∑ i, c i * X i ω; P] = ∑ i, c i ^ 2 * Var[X i; P] := by
  have hY : iIndepFun (fun i ω => c i * X i ω) P := hi.comp (fun i x => c i * x) fun i => measurable_const_mul (c i)
  have e : (fun ω => ∑ i, c i * X i ω) = ∑ i, fun ω => c i * X i ω := by ext ω; rw [Finset.sum_apply]
  rw [e, IndepFun.variance_sum (fun i _ => (h2 i).const_mul (c i)) fun i _ j _ hij => hY.indepFun hij]
  exact Finset.sum_congr rfl fun i _ => variance_const_mul _ _ _

/-- Disperzija vsote in povprečja n neodvisnih spremenljivk z disperzijo v.
pomozno -/
theorem D_vsota {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {n : ℕ} {X : Fin n → Ω → ℝ} (hi : iIndepFun X P)
    (h2 : ∀ i, MemLp (X i) 2 P) {v : ℝ} (hv : ∀ i, Var[X i; P] = v) : Var[fun ω => ∑ i, X i ω; P] = n * v ∧
    Var[fun ω => pov (fun i => X i ω); P] = n * v / n ^ 2 := by
  have a : Var[fun ω => ∑ i, X i ω; P] = n * v := by
    have := D_lin hi h2 fun _ => 1
    simp only [one_mul, one_pow, hv, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at this
    exact this
  refine ⟨a, ?_⟩
  have e : (fun ω => pov (fun i => X i ω)) = fun ω => (1 / (n : ℝ)) * ∑ i, X i ω := by ext ω; rw [pov]; ring
  rw [e, variance_const_mul, a]; ring

/-- Standardni odklon povprečja je σ/√n.
pomozno -/
theorem sd_pov {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {n : ℕ} (hn : 0 < n) {X : Fin n → Ω → ℝ} (hi : iIndepFun X P)
    (h2 : ∀ i, MemLp (X i) 2 P) {σ : ℝ} (hσ : 0 ≤ σ) (hv : ∀ i, √Var[X i; P] = σ) : Var[fun ω => ∑ i, X i ω; P] = n * σ ^ 2 ∧
    Var[fun ω => pov (fun i => X i ω); P] = n * σ ^ 2 / n ^ 2 ∧ n * σ ^ 2 / n ^ 2 = σ ^ 2 / n ∧ √Var[fun ω => pov (fun i => X i ω); P] = σ / √n := by
  have hv' : ∀ i, Var[X i; P] = σ ^ 2 := fun i => by rw [← hv i, Real.sq_sqrt (variance_nonneg _ _)]
  have a := D_vsota hi h2 hv'
  have h0 : (n : ℝ) ≠ 0 := by positivity
  have e : n * σ ^ 2 / (n : ℝ) ^ 2 = σ ^ 2 / n := by field_simp
  exact ⟨a.1, a.2, e, by rw [a.2, e, Real.sqrt_div (sq_nonneg σ), Real.sqrt_sq hσ]⟩

/-- pomozno -/
theorem vP_sd (n : ℕ) : ∀ i, √Var[(fun i (ω : Fin n → ℝ) => ω i) i; mP n] = 1 := fun i => by rw [(vP n).disperzija i, Real.sqrt_one]

/-- Meji za kvadratni koren.
pomozno -/
theorem kor {l u a : ℝ} (hu : 0 < u) (h1 : l ^ 2 < a) (h2 : a < u ^ 2) : l < √a ∧ √a < u :=
  ⟨Real.lt_sqrt_of_sq_lt h1, (Real.sqrt_lt' hu).2 h2⟩

/-- pomozno -/
theorem vsota0 {n : ℕ} (hn : 0 < n) (x : Fin n → ℝ) : ∑ i, (x i - pov x) = 0 := by
  rw [Finset.sum_sub_distrib, vsota_pov hn, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, sub_self]

/-- Vsota kvadratov odmikov od a je najmanjša natanko pri povprečju.
pomozno -/
theorem najm {n : ℕ} (hn : 0 < n) (x : Fin n → ℝ) (a : ℝ) : ∑ i, (x i - a) ^ 2 = SK x + n * (pov x - a) ^ 2 ∧ SK x ≤ ∑ i, (x i - a) ^ 2 ∧
    (∑ i, (x i - a) ^ 2 = SK x ↔ a = pov x) := by
  have e : ∑ i, (x i - a) ^ 2 = SK x + n * (pov x - a) ^ 2 := by have := razcep hn x a; linarith
  have h0 : (0 : ℝ) < n := by exact_mod_cast hn
  refine ⟨e, by rw [e]; nlinarith [mul_nonneg h0.le (sq_nonneg (pov x - a))], ?_⟩
  rw [e, add_eq_left, mul_eq_zero, or_iff_right h0.ne', sq_eq_zero_iff, sub_eq_zero, eq_comm]

/-- Zvezi med intervalom in izračunanim t.
pomozno -/
theorem ttest {t s d r : ℝ} (hs : 0 < s) (hr : 0 < r) : d > t * s / r ↔ d * r / s > t := by
  rw [gt_iff_lt, gt_iff_lt, div_lt_iff₀ hr, lt_div_iff₀ hs]

/-- pomozno -/
theorem sir_eq {n : ℕ} (t : ℝ) (x : Fin n → ℝ) : sir t x = t * √(SK x / (n - 1) / n) := by
  rw [sir, odk, Real.sqrt_div' _ (Nat.cast_nonneg n)]; ring

/-- pomozno -/
theorem tizr_eq {n : ℕ} (x : Fin n → ℝ) (m : ℝ) : tizr x m = |pov x - m| * √(n / (SK x / (n - 1))) := by
  rw [tizr, odk, Real.sqrt_div (Nat.cast_nonneg n)]; ring

/-! ## Pet meritev trama in lastnosti povprečja -/

/-- Meritve dolžine trama. -/
def tram : Fin 5 → ℝ := ![2003, 2001, 2004, 2000, 2002]

/-- pomozno -/
theorem tram_v : ∑ i, tram i = 10010 ∧ pov tram = 2002 ∧ SK tram = 10 := by
  have a : ∑ i, tram i = 10010 := by simp [tram, Fin.sum_univ_succ]; norm_num
  have b : pov tram = 2002 := by rw [pov, a]; norm_num
  exact ⟨a, b, by rw [SK, b]; simp [tram, Fin.sum_univ_succ]; norm_num⟩

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#tram-povprecje
besedilo: »$$\bar x = \frac{1}{n}\sum_{i=1}^{n} x_i = \frac{10\,010\,\mathrm{mm}}{5} = 2002\,\mathrm{mm}$$« -/
theorem tram_povprecje : pov tram = 1 / 5 * ∑ i, tram i ∧ 1 / 5 * ∑ i, tram i = 10010 / 5 ∧ (10010 / 5 : ℝ) = 2002 :=
  ⟨by rw [pov]; push_cast; ring, by rw [tram_v.1]; norm_num, by norm_num⟩

/-- Vsota odmikov od povprečja je 0 za vsak niz n ≥ 1 meritev.
trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#vsota-odmikov
besedilo: »$\sum (x_i - \bar x) = \sum x_i - n\bar x = n\bar x - n\bar x = 0$« -/
theorem vsota_odmikov {n : ℕ} (hn : 0 < n) (x : Fin n → ℝ) : ∑ i, (x i - pov x) = ∑ i, x i - n * pov x ∧ ∑ i, x i = n * pov x ∧ ∑ i, (x i - pov x) = 0 := by
  refine ⟨?_, vsota_pov hn x, vsota0 hn x⟩
  rw [vsota0 hn, vsota_pov hn, sub_self]
example := vsota_odmikov (n := 5) (by norm_num) tram

/-- Trditev z vsemi koraki dokaza, za vsak niz n ≥ 1 meritev in vsak a.
trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#najmanjsi-kvadrati
besedilo: »**Trditev.** Povprečje je najboljša ocena prave vrednosti v tem smislu, da je vsota kvadratov odmikov $\sum (x_i - a)^2$ najmanjša natanko pri $a = \bar x$. *Dokaz:* $\sum (x_i - a)^2 = \sum \big((x_i - \bar x) + (\bar x - a)\big)^2 = \sum (x_i - \bar x)^2 + 2(\bar x - a)\sum (x_i - \bar x) + n(\bar x - a)^2$. Srednji člen je $0$, zadnji je $\ge 0$ in enak $0$ le pri $a = \bar x$.« -/
theorem najmanjsi_kvadrati {n : ℕ} (hn : 0 < n) (x : Fin n → ℝ) (a : ℝ) : ∑ i, (x i - a) ^ 2 = ∑ i, ((x i - pov x) + (pov x - a)) ^ 2 ∧
    ∑ i, ((x i - pov x) + (pov x - a)) ^ 2 = ∑ i, (x i - pov x) ^ 2 + 2 * (pov x - a) * ∑ i, (x i - pov x) + n * (pov x - a) ^ 2 ∧
    2 * (pov x - a) * ∑ i, (x i - pov x) = 0 ∧ 0 ≤ n * (pov x - a) ^ 2 ∧ (n * (pov x - a) ^ 2 = 0 ↔ a = pov x) ∧ IsLeast (range fun b => ∑ i, (x i - b) ^ 2) (∑ i, (x i - pov x) ^ 2) ∧
    (∑ i, (x i - a) ^ 2 = ∑ i, (x i - pov x) ^ 2 ↔ a = pov x) := by
  have h0 : (0 : ℝ) < n := by exact_mod_cast hn
  have k := najm hn x a
  have e : ∑ i, (x i - a) ^ 2 = ∑ i, ((x i - pov x) + (pov x - a)) ^ 2 := Finset.sum_congr rfl fun i _ => by ring
  refine ⟨e, ?_, by rw [vsota0 hn, mul_zero], by positivity, ?_, ⟨⟨pov x, rfl⟩, ?_⟩, k.2.2⟩
  · rw [← e, k.1, vsota0 hn, mul_zero, add_zero, SK]
  · rw [mul_eq_zero, or_iff_right h0.ne', sq_eq_zero_iff, sub_eq_zero, eq_comm]
  · rintro _ ⟨b, rfl⟩; exact (najm hn x b).2.1
example := najmanjsi_kvadrati (n := 5) (by norm_num) tram 2000

/-- Meji za koren.
pomozno -/
theorem k25 : 1.5811388 < √(10/4) ∧ √(10/4) < 1.5811389 := kor (by norm_num) (by norm_num) (by norm_num)

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#tram-odklon
besedilo: »Za tram: vsota kvadratov je $10\,\mathrm{mm^2}$, torej $s = \sqrt{10/4}\,\mathrm{mm} \approx 1{,}58\,\mathrm{mm}$.« -/
theorem tram_odklon : SK tram = 10 ∧ odk tram = √(10 / 4) ∧ |odk tram - 1.58| < 0.005 := by
  have e : odk tram = √(10 / 4) := by rw [odk, tram_v.2.2]; norm_num
  refine ⟨tram_v.2.2, e, ?_⟩
  rw [e, abs_lt]; constructor <;> linarith [k25.1, k25.2]

/-- Vsota odmikov je 0, zato je vsak odmik določen z ostalimi; pri petih meritvah je peti nasprotna vrednost vsote prvih štirih.
trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#peti-odmik
besedilo: »Ko poznaš štiri odmike, je peti določen (vsota mora biti $0$)« -/
theorem peti_odmik (x : Fin 5 → ℝ) : x 4 - pov x = -((x 0 - pov x) + (x 1 - pov x) + (x 2 - pov x) + (x 3 - pov x)) := by
  have := vsota0 (by norm_num) x
  rw [Fin.sum_univ_five] at this; linarith

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#tram-rsd
besedilo: »$\mathrm{RSD} = \dfrac{s}{\bar x}\cdot 100\,\%$. Za tram je približno $0{,}08\,\%$« -/
theorem tram_rsd : |odk tram / pov tram * 100 - 0.08| < 0.005 := by
  have e : odk tram = √(10 / 4) := by rw [odk, tram_v.2.2]; norm_num
  rw [e, tram_v.2.1, abs_lt]; constructor <;> linarith [k25.1, k25.2]

/-- Meji za koren.
pomozno -/
theorem k2 : 1.4142 < √(2) ∧ √(2) < 1.4143 := kor (by norm_num) (by norm_num) (by norm_num)

/-- Šesta meritev, enaka povprečju 2002: povprečje in vsota kvadratov ostaneta, s pade s √2,5 na √2.
trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#sesta-meritev
besedilo: »Zmanjša se. Vsota kvadratov ostane $10\,\mathrm{mm^2}$, delimo pa s $5$ namesto s $4$: $s = \sqrt{2}\,\mathrm{mm} \approx 1{,}41\,\mathrm{mm}$« -/
theorem sesta_meritev (y : Fin 6 → ℝ) (hy : y = ![2003, 2001, 2004, 2000, 2002, 2002]) : pov y = 2002 ∧ SK y = 10 ∧ odk y = √2 ∧ odk y < odk tram ∧ |odk y - 1.41| < 0.005 := by
  have b : pov y = 2002 := by rw [pov, hy]; simp [Fin.sum_univ_succ]; norm_num
  have c : SK y = 10 := by rw [SK, b, hy]; simp [Fin.sum_univ_succ]; norm_num
  have e : odk y = √2 := by rw [odk, c]; norm_num
  have f : odk tram = √(10 / 4) := by rw [odk, tram_v.2.2]; norm_num
  refine ⟨b, c, e, by rw [e, f]; linarith [k25.1, k2.2], ?_⟩
  rw [e, abs_lt]; constructor <;> linarith [k2.1, k2.2]
example := sesta_meritev _ rfl

/-- Meji za koren.
pomozno -/
theorem k3 : 1.7320 < √(3) ∧ √(3) < 1.7321 := kor (by norm_num) (by norm_num) (by norm_num)

/-- Meji za koren.
pomozno -/
theorem k5 : 2.2360 < √(5) ∧ √(5) < 2.2361 := kor (by norm_num) (by norm_num) (by norm_num)

/-- Meji za koren.
pomozno -/
theorem k6 : 2.4494 < √(6) ∧ √(6) < 2.4495 := kor (by norm_num) (by norm_num) (by norm_num)

/-- Meji za koren.
pomozno -/
theorem k7 : 2.6457 < √(7) ∧ √(7) < 2.6458 := kor (by norm_num) (by norm_num) (by norm_num)

/-- Meji za koren.
pomozno -/
theorem k10 : 3.1622 < √(10) ∧ √(10) < 3.1623 := kor (by norm_num) (by norm_num) (by norm_num)

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#tabela-3
besedilo: »| 3 | 1,58 | 4,303 | 3,9 |« -/
theorem tabela_3 : |4.303 * 1.58 / √3 - 3.9| < 0.05 := by
  have p : 0 < √3 := by linarith [k3.1]
  rw [abs_lt]; constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ p]; linarith [k3.2]
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ p]; linarith [k3.1]

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#tabela-5
besedilo: »| 5 | 1,58 | 2,776 | 2,0 |« -/
theorem tabela_5 : |2.776 * 1.58 / √5 - 2.0| < 0.05 := by
  have p : 0 < √5 := by linarith [k5.1]
  rw [abs_lt]; constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ p]; linarith [k5.2]
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ p]; linarith [k5.1]

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#tabela-10
besedilo: »| 10 | 1,58 | 2,262 | 1,1 |« -/
theorem tabela_10 : |2.262 * 1.58 / √10 - 1.1| < 0.05 := by
  have p : 0 < √10 := by linarith [k10.1]
  rw [abs_lt]; constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ p]; linarith [k10.2]
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ p]; linarith [k10.1]

/-! ## Standardni odklon povprečja in interval zaupanja -/

/-- Izrek z vsemi koraki dokaza: neodvisne meritve s končnim drugim momentom, vsaka s standardnim odklonom σ (enakost pričakovanih vrednosti ni potrebna).
trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#odklon-povprecja
besedilo: »**Izrek (standardni odklon povprečja).** Če so meritve $x_1, \dots, x_n$ med seboj neodvisne in ima vsaka standardni odklon $\sigma$, potem ima povprečje standardni odklon $\sigma_{\bar x} = \sigma/\sqrt n$. *Dokaz:* **varianca** je kvadrat standardnega odklona; variance neodvisnih količin se seštevajo, zato je varianca vsote $\sum x_i$ enaka $n\sigma^2$. Deljenje s konstanto $n$ deli varianco z $n^2$: varianca $\bar x$ je $n\sigma^2/n^2 = \sigma^2/n$, koren da $\sigma/\sqrt n$.« -/
theorem odklon_povprecja {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {n : ℕ} (hn : 0 < n) {X : Fin n → Ω → ℝ} (hi : iIndepFun X P)
    (h2 : ∀ i, MemLp (X i) 2 P) {σ : ℝ} (hσ : 0 ≤ σ) (hv : ∀ i, √Var[X i; P] = σ) : Var[fun ω => ∑ i, X i ω; P] = n * σ ^ 2 ∧
    Var[fun ω => pov (fun i => X i ω); P] = n * σ ^ 2 / n ^ 2 ∧ n * σ ^ 2 / n ^ 2 = σ ^ 2 / n ∧ √Var[fun ω => pov (fun i => X i ω); P] = σ / √n := sd_pov hn hi h2 hσ hv
example := odklon_povprecja (n := 3) (by norm_num) ((vP 3).neodvisne) ((vP 3).kvadrat) zero_le_one (vP_sd 3)

/-- pomozno -/
theorem v_intervalu {n : ℕ} (hn : 0 < n) {t m : ℝ} (x : Fin n → ℝ) (hs : 0 < odk x) : m ∈ Icc (pov x - sir t x) (pov x + sir t x) ↔ |(pov x - m) * √n / odk x| ≤ t := by
  have r : 0 < √(n : ℝ) := Real.sqrt_pos.2 (by exact_mod_cast hn)
  rw [abs_div, abs_mul, abs_of_pos r, abs_of_pos hs, div_le_iff₀ hs, ← le_div_iff₀ r, abs_le, mem_Icc, sir]
  constructor <;> rintro ⟨a, b⟩ <;> constructor <;> linarith

/-- Interval x̄ ± ts/√n vsebuje μ natanko tedaj, ko je |(x̄ − μ)√n/s| ≤ t (s > 0). Verjetnost, da interval zajame μ, je zato enaka verjetnosti dogodka |T| ≤ t; če je t iz tabele izbran tako,
da je ta verjetnost p, interval zajame μ z verjetnostjo p. (Da je T porazdeljen po Studentu, tu ni dokazano.)
trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#interval-zaupanja
besedilo: »$$\mu = \bar x \pm \frac{t \cdot s}{\sqrt{n}}$$« -/
theorem interval_zaupanja {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {n : ℕ} (hn : 0 < n) {X : Fin n → Ω → ℝ} {μ t p : ℝ} (hs : ∀ᵐ ω ∂P, 0 < odk fun i => X i ω)
    (ht : P.real {ω | |(pov (fun i => X i ω) - μ) * √n / odk (fun i => X i ω)| ≤ t} = p) :
    P.real {ω | μ ∈ Icc (pov (fun i => X i ω) - t * odk (fun i => X i ω) / √n) (pov (fun i => X i ω) + t * odk (fun i => X i ω) / √n)} = p := by
  rw [← ht]
  refine measureReal_congr ?_
  filter_upwards [hs] with ω hω
  exact v_intervalu hn (t := t) (m := μ) (fun i => X i ω) hω

/-- Priča: gotov izid z meritvama 0 in 2 (s = √2, x̄ = 1), μ = 1.
pomozno -/
theorem int_pric : pov (![0, 2] : Fin 2 → ℝ) = 1 ∧ 0 < odk (![0, 2] : Fin 2 → ℝ) := by
  have b : pov (![0, 2] : Fin 2 → ℝ) = 1 := by simp [pov, Fin.sum_univ_two]
  exact ⟨b, by rw [odk, SK, b]; norm_num [Fin.sum_univ_two]⟩

example := interval_zaupanja (P := Measure.dirac (0 : ℝ)) (n := 2) (X := fun i _ => (![0, 2] : Fin 2 → ℝ) i) (μ := 1) (t := 1) (p := 1) two_pos (Filter.Eventually.of_forall fun _ => int_pric.2)
  (by simp [int_pric.1])

/-- Obrazec za posamezen niz meritev: μ je v intervalu natanko tedaj, ko se od povprečja razlikuje za največ ts/√n.
trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#p2-obrazec
besedilo: »$\mu = \bar x \pm \dfrac{t \cdot s}{\sqrt{n}}$« -/
theorem p2_obrazec {n : ℕ} (x : Fin n → ℝ) (t m : ℝ) : m ∈ Icc (pov x - t * odk x / √n) (pov x + t * odk x / √n) ↔ |pov x - m| ≤ t * odk x / √n := by
  rw [abs_le, mem_Icc]; constructor <;> rintro ⟨a, b⟩ <;> constructor <;> linarith

/-- t-test je isto vprašanje kot lega μ₀ glede na interval zaupanja (s > 0, n ≥ 1).
trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#t-test
besedilo: »To je isto kot vprašanje, ali $\mu_0$ leži zunaj intervala zaupanja, saj je $|\bar x - \mu_0| > ts/\sqrt n$ natanko tedaj, ko je $t_\mathrm{izr} > t$.« -/
theorem t_test {n : ℕ} (hn : 0 < n) (x : Fin n → ℝ) (hs : 0 < odk x) (t m : ℝ) : (m ∉ Icc (pov x - sir t x) (pov x + sir t x) ↔ tizr x m > t) ∧ (|pov x - m| > t * odk x / √n ↔ tizr x m > t) := by
  have r : 0 < √(n : ℝ) := Real.sqrt_pos.2 (by exact_mod_cast hn)
  have e := ttest (t := t) (d := |pov x - m|) hs r
  refine ⟨?_, e⟩
  rw [show tizr x m > t ↔ |pov x - m| > t * odk x / √n from e.symm, gt_iff_lt, ← not_le, not_iff_not]; exact p2_obrazec x t m
example := t_test (n := 2) two_pos (![0, 2]) (int_pric.2) 1 5

/-- pomozno -/
theorem tram_poz : 0 < odk tram := by rw [odk, tram_v.2.2]; norm_num

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#povzetek-ttest
besedilo: »$t_\mathrm{izr} = |\bar x - \mu_0|\sqrt n/s > t$« -/
theorem povzetek_ttest {n : ℕ} (hn : 0 < n) (x : Fin n → ℝ) (hs : 0 < odk x) (t m : ℝ) : tizr x m = |pov x - m| * √n / odk x ∧ (tizr x m > t ↔ sir t x < |pov x - m|) := ⟨rfl, (t_test hn x hs t m).2.symm⟩
example := povzetek_ttest (by norm_num) tram tram_poz 2.776 2000

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#povzetek-interval
besedilo: »$\mu = \bar x \pm t s / \sqrt n$« -/
theorem povzetek_interval {n : ℕ} (hn : 0 < n) (x : Fin n → ℝ) (hs : 0 < odk x) (t m : ℝ) : m ∈ Icc (pov x - t * odk x / √n) (pov x + t * odk x / √n) ↔ |(pov x - m) * √n / odk x| ≤ t := v_intervalu hn x hs
example := povzetek_interval (by norm_num) tram tram_poz 2.776 2000

/-- Pri istem s je razmerje širin za n = 3 in n = 10 produkt dveh razmerij, obe sta večji od 1 (√10/√3 je manjše od 2, skupno pa je več kot 3).
trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#oba-ucinka
besedilo: »$t$ pade s $4{,}303$ na $2{,}262$. Oba učinka skupaj zožita interval.« -/
theorem oba_ucinka {s : ℝ} (hs : 0 < s) : (4.303 * s / √3) / (2.262 * s / √10) = 4.303 / 2.262 * (√10 / √3) ∧ 1 < (4.303 / 2.262 : ℝ) ∧ 1 < √10 / √3 ∧ √10 / √3 < 2 ∧
    3 < (4.303 * s / √3) / (2.262 * s / √10) := by
  have p : 0 < √3 := by linarith [k3.1]
  have q : 0 < √10 := by linarith [k10.1]
  have e : (4.303 * s / √3) / (2.262 * s / √10) = 4.303 / 2.262 * (√10 / √3) := by field_simp
  have a : 1.8 < √10 / √3 := by rw [lt_div_iff₀ p]; linarith [k3.2, k10.1]
  refine ⟨e, by norm_num, by linarith, by rw [div_lt_iff₀ p]; linarith [k3.1, k10.2], ?_⟩
  rw [e]; linarith
example := oba_ucinka (s := 1.58) (by norm_num)

/-! ## Značilne števke -/

/-- s = √2,5 = 1,5811388…: prvih osem števk.
trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#tram-kalkulator
besedilo: »Kalkulator za tram izpiše $\bar x = 2002$ in $s = 1{,}5811388\ldots$« -/
theorem tram_kalkulator : pov tram = 2002 ∧ 1.5811388 ≤ odk tram ∧ odk tram < 1.5811389 := by
  have e : odk tram = √(10 / 4) := by rw [odk, tram_v.2.2]; norm_num
  exact ⟨tram_v.2.1, by rw [e]; exact k25.1.le, by rw [e]; exact k25.2⟩

/-- 0,0450 = 450/10⁴: brez vodilnih ničel ostanejo števke 4, 5 in zadnja ničla.
trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#vodilne-nicle
besedilo: »$0{,}0450$ ima tri značilne števke ($4$, $5$ in zadnjo ničlo)« -/
theorem vodilne_nicle : (0.0450 : ℝ) = (450 : ℕ) / 10 ^ 4 ∧ znacilne 450 = 3 ∧ Nat.digits 10 450 = [0, 5, 4] := ⟨by norm_num, by simp [znacilne], by simp⟩

/-- Meji za koren.
pomozno -/
theorem r2 : 0.7071 < √(10/4/5) ∧ √(10/4/5) < 0.7072 := kor (by norm_num) (by norm_num) (by norm_num)

/-- Polovična širina 2,776·s/√5 ≈ 1,96 se zaokroži na 2.
trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#tram-rezultat
besedilo: »Za tram pri $n = 5$: $\mu = (2002 \pm 2)\,\mathrm{mm}$.« -/
theorem tram_rezultat : pov tram = 2002 ∧ |sir 2.776 tram - 2| < 0.5 := by
  have e : sir 2.776 tram = 2.776 * √(10 / 4 / 5) := by rw [sir_eq, tram_v.2.2]; norm_num
  exact ⟨tram_v.2.1, by rw [e, abs_lt]; constructor <;> linarith [r2.1, r2.2]⟩

/-! ## Primer 1: vlaga v mivki -/

/-- Deleži vode v odstotkih. -/
noncomputable def voda : Fin 4 → ℝ := ![5.2, 5.5, 5.3, 5.4]
/-- pomozno -/
theorem voda_v : ∑ i, voda i = 21.4 ∧ pov voda = 5.35 ∧ SK voda = 0.05 := by
  have a : ∑ i, voda i = 21.4 := by simp [voda, Fin.sum_univ_succ]; norm_num
  have b : pov voda = 5.35 := by rw [pov, a]; norm_num
  exact ⟨a, b, by rw [SK, b]; simp [voda, Fin.sum_univ_succ]; norm_num⟩

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#p1-povprecje
besedilo: »Vsota meritev: $5{,}2 + 5{,}5 + 5{,}3 + 5{,}4 = 21{,}4$, zato $\bar x = 21{,}4 / 4 = 5{,}35\,\%$.« -/
theorem p1_povprecje : ∑ i, voda i = 5.2 + 5.5 + 5.3 + 5.4 ∧ (5.2 + 5.5 + 5.3 + 5.4 : ℝ) = 21.4 ∧ pov voda = 21.4 / 4 ∧ (21.4 / 4 : ℝ) = 5.35 :=
  ⟨by rw [voda_v.1]; norm_num, by norm_num, by rw [voda_v.2.1]; norm_num, by norm_num⟩

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#p1-odmiki
besedilo: »Odmiki od povprečja so $-0{,}15$; $+0{,}15$; $-0{,}05$ in $+0{,}05$ (vsota je $0$, kar je dobra kontrola).« -/
theorem p1_odmiki : (fun i => voda i - pov voda) = ![-0.15, 0.15, -0.05, 0.05] ∧ ∑ i, (voda i - pov voda) = 0 := by
  refine ⟨?_, vsota0 (by norm_num) _⟩
  rw [voda_v.2.1]; funext i; fin_cases i <;> norm_num [voda]

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#p1-kvadrati
besedilo: »Kvadrati odmikov: $0{,}0225 + 0{,}0225 + 0{,}0025 + 0{,}0025 = 0{,}05$.« -/
theorem p1_kvadrati : SK voda = 0.0225 + 0.0225 + 0.0025 + 0.0025 ∧ (0.0225 + 0.0225 + 0.0025 + 0.0025 : ℝ) = 0.05 := ⟨by rw [voda_v.2.2]; norm_num, by norm_num⟩

/-- Meji za koren.
pomozno -/
theorem kv : 0.1290 < √(0.05/3) ∧ √(0.05/3) < 0.1292 := kor (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem voda_s : odk voda = √(0.05 / 3) := by rw [odk, voda_v.2.2]; norm_num

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#p1-odklon
besedilo: »Delimo s prostostnimi stopnjami $n - 1 = 3$ in korenimo: $s = \sqrt{0{,}05/3} \approx 0{,}129\,\%$.« -/
theorem p1_odklon : (4 - 1 : ℝ) = 3 ∧ odk voda = √(0.05 / 3) ∧ |odk voda - 0.129| < 0.0005 := by
  refine ⟨by norm_num, voda_s, ?_⟩
  rw [voda_s, abs_lt]; constructor <;> linarith [kv.1, kv.2]

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#p1-odgovor
besedilo: »Odgovor: povprečni delež vode je $5{,}35\,\%$, standardni odklon pa približno $0{,}13\,\%$.« -/
theorem p1_odgovor : pov voda = 5.35 ∧ |odk voda - 0.13| < 0.005 := by
  refine ⟨voda_v.2.1, ?_⟩
  rw [voda_s, abs_lt]; constructor <;> linarith [kv.1, kv.2]

/-! ## Primer 2: CaO v cementu -/

/-- Deleži CaO v odstotkih. -/
noncomputable def cao : Fin 5 → ℝ := ![63.2, 63.5, 63.1, 63.4, 63.3]
/-- pomozno -/
theorem cao_v : ∑ i, cao i = 316.5 ∧ pov cao = 63.3 ∧ SK cao = 0.10 := by
  have a : ∑ i, cao i = 316.5 := by simp [cao, Fin.sum_univ_succ]; norm_num
  have b : pov cao = 63.3 := by rw [pov, a]; norm_num
  exact ⟨a, b, by rw [SK, b]; simp [cao, Fin.sum_univ_succ]; norm_num⟩

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#p2-povprecje
besedilo: »Povprečje: $\bar x = 316{,}5\,\% / 5 = 63{,}3\,\%$.« -/
theorem p2_povprecje : pov cao = 316.5 / 5 ∧ (316.5 / 5 : ℝ) = 63.3 := ⟨by rw [cao_v.2.1]; norm_num, by norm_num⟩

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#p2-odmiki
besedilo: »Odmiki so $-0{,}1$; $+0{,}2$; $-0{,}2$; $+0{,}1$ in $0$. Vsota kvadratov je $0{,}10$.« -/
theorem p2_odmiki : (fun i => cao i - pov cao) = ![-0.1, 0.2, -0.2, 0.1, 0] ∧ SK cao = 0.10 := by
  refine ⟨?_, cao_v.2.2⟩
  rw [cao_v.2.1]; funext i; fin_cases i <;> norm_num [cao]

/-- Meji za koren.
pomozno -/
theorem kc : 0.1581 < √(0.10/4) ∧ √(0.10/4) < 0.1582 := kor (by norm_num) (by norm_num) (by norm_num)

/-- Meji za koren.
pomozno -/
theorem rc : 0.07071 < √(0.10/4/5) ∧ √(0.10/4/5) < 0.07072 := kor (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem cao_s : odk cao = √(0.10 / 4) ∧ sir 2.776 cao = 2.776 * √(0.10 / 4 / 5) := by
  constructor
  · rw [odk, cao_v.2.2]; norm_num
  · rw [sir_eq, cao_v.2.2]; norm_num

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#p2-odklon
besedilo: »$s = \sqrt{0{,}10/4} \approx 0{,}158\,\%$« -/
theorem p2_odklon : odk cao = √(0.10 / 4) ∧ |odk cao - 0.158| < 0.0005 := by
  refine ⟨cao_s.1, ?_⟩
  rw [cao_s.1, abs_lt]; constructor <;> linarith [kc.1, kc.2]

/-- Polovična širina z nezaokroženim s in z 0,158.
trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#p2-sirina
besedilo: »Polovična širina: $\dfrac{2{,}776 \cdot 0{,}158}{\sqrt 5} \approx 0{,}196\,\%$.« -/
theorem p2_sirina : |sir 2.776 cao - 0.196| < 0.0005 ∧ |2.776 * 0.158 / √5 - 0.196| < 0.0005 := by
  have p : 0 < √5 := by linarith [k5.1]
  refine ⟨by rw [cao_s.2, abs_lt]; constructor <;> linarith [rc.1, rc.2], ?_⟩
  rw [abs_lt]; constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ p]; linarith [k5.2]
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ p]; linarith [k5.1]

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#p2-odgovor
besedilo: »Odgovor: masni delež CaO je $(63{,}3 \pm 0{,}2)\,\%$ pri 95-% zaupanju.« -/
theorem p2_odgovor : pov cao = 63.3 ∧ |sir 2.776 cao - 0.2| < 0.05 := by
  refine ⟨cao_v.2.1, ?_⟩
  rw [cao_s.2, abs_lt]; constructor <;> linarith [rc.1, rc.2]

/-! ## Primer 3: referenčni material -/

/-- Določitve bakra v mg/kg. -/
noncomputable def baker : Fin 5 → ℝ := ![51.8, 49.9, 52.6, 50.7, 51.5]
/-- pomozno -/
theorem baker_v : ∑ i, baker i = 256.5 ∧ pov baker = 51.3 ∧ SK baker = 4.30 := by
  have a : ∑ i, baker i = 256.5 := by simp [baker, Fin.sum_univ_succ]; norm_num
  have b : pov baker = 51.3 := by rw [pov, a]; norm_num
  exact ⟨a, b, by rw [SK, b]; simp [baker, Fin.sum_univ_succ]; norm_num⟩

/-- Meji za koren.
pomozno -/
theorem kb : 1.0368 < √(4.30/4) ∧ √(4.30/4) < 1.0369 := kor (by norm_num) (by norm_num) (by norm_num)

/-- Meji za koren.
pomozno -/
theorem rb : 0.46367 < √(4.30/4/5) ∧ √(4.30/4/5) < 0.46369 := kor (by norm_num) (by norm_num) (by norm_num)

/-- Meji za koren.
pomozno -/
theorem qb : 2.1566 < √(5/(4.30/4)) ∧ √(5/(4.30/4)) < 2.1567 := kor (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem baker_s : odk baker = √(4.30 / 4) ∧ sir 2.776 baker = 2.776 * √(4.30 / 4 / 5) ∧ tizr baker 49.5 = 1.8 * √(5 / (4.30 / 4)) := by
  refine ⟨?_, ?_, ?_⟩
  · rw [odk, baker_v.2.2]; norm_num
  · rw [sir_eq, baker_v.2.2]; norm_num
  · rw [tizr_eq, baker_v.2.1, baker_v.2.2, show |(51.3 - 49.5 : ℝ)| = 1.8 by rw [abs_of_pos] <;> norm_num]; norm_num

/-- pomozno -/
theorem baker_poz : 0 < odk baker := by rw [baker_s.1]; linarith [kb.1]

/-- Obrazca primera: interval in izračunani t z zvezo med njima.
trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#p3-obrazec
besedilo: »$\mu = \bar x \pm \dfrac{t \cdot s}{\sqrt{n}}$, $\quad t_\mathrm{izr} = \dfrac{|\bar x - \mu_0|\sqrt n}{s}$« -/
theorem p3_obrazec {n : ℕ} (hn : 0 < n) (x : Fin n → ℝ) (hs : 0 < odk x) (t m : ℝ) : (m ∈ Icc (pov x - t * odk x / √n) (pov x + t * odk x / √n) ↔ |pov x - m| ≤ t * odk x / √n) ∧
    (m ∈ Icc (pov x - t * odk x / √n) (pov x + t * odk x / √n) ↔ |pov x - m| * √n / odk x ≤ t) := by
  refine ⟨p2_obrazec x t m, ?_⟩
  rw [← not_iff_not, not_le]; exact (t_test hn x hs t m).1
example := p3_obrazec (by norm_num) baker baker_poz 2.776 49.5

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#p3-povprecje
besedilo: »Povprečje: $\bar x = 256{,}5\,\mathrm{mg/kg} / 5 = 51{,}3\,\mathrm{mg/kg}$.« -/
theorem p3_povprecje : pov baker = 256.5 / 5 ∧ (256.5 / 5 : ℝ) = 51.3 := ⟨by rw [baker_v.2.1]; norm_num, by norm_num⟩

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#p3-odmiki
besedilo: »Odmiki so $+0{,}5$; $-1{,}4$; $+1{,}3$; $-0{,}6$ in $+0{,}2$ (vsota $0$). Vsota kvadratov je $0{,}25 + 1{,}96 + 1{,}69 + 0{,}36 + 0{,}04 = 4{,}30$.« -/
theorem p3_odmiki : (fun i => baker i - pov baker) = ![0.5, -1.4, 1.3, -0.6, 0.2] ∧ ∑ i, (baker i - pov baker) = 0 ∧ SK baker = 0.25 + 1.96 + 1.69 + 0.36 + 0.04 ∧
    (0.25 + 1.96 + 1.69 + 0.36 + 0.04 : ℝ) = 4.30 := by
  refine ⟨?_, vsota0 (by norm_num) _, by rw [baker_v.2.2]; norm_num, by norm_num⟩
  rw [baker_v.2.1]; funext i; fin_cases i <;> norm_num [baker]

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#p3-odklon
besedilo: »$s = \sqrt{4{,}30/4} \approx 1{,}037\,\mathrm{mg/kg}$, $\mathrm{RSD} \approx 2{,}0\,\%$.« -/
theorem p3_odklon : odk baker = √(4.30 / 4) ∧ |odk baker - 1.037| < 0.0005 ∧ |odk baker / pov baker * 100 - 2.0| < 0.05 := by
  refine ⟨baker_s.1, ?_, ?_⟩
  · rw [baker_s.1, abs_lt]; constructor <;> linarith [kb.1, kb.2]
  · have h := kb
    rw [baker_s.1, baker_v.2.1]
    rw [show √(4.30 / 4) / 51.3 * 100 = √(4.30 / 4) * (1000 / 513) by generalize √(4.30 / 4) = r; field_simp; ring, abs_lt]
    constructor <;> linarith [h.1, h.2]

/-- Polovična širina, zaokrožena na 1,3, in meji intervala na eno decimalko.
trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#p3-interval
besedilo: »Polovična širina: $\dfrac{2{,}776 \cdot 1{,}037}{\sqrt 5} \approx 1{,}29\,\mathrm{mg/kg}$, zaokroženo $1{,}3$. Rezultat je $(51{,}3 \pm 1{,}3)\,\mathrm{mg/kg}$, interval sega od $50{,}0$ do $52{,}6\,\mathrm{mg/kg}$.« -/
theorem p3_interval : |sir 2.776 baker - 1.29| < 0.005 ∧ |2.776 * 1.037 / √5 - 1.29| < 0.005 ∧ |sir 2.776 baker - 1.3| < 0.05 ∧ pov baker = 51.3 ∧ (51.3 - 1.3 : ℝ) = 50.0 ∧ (51.3 + 1.3 : ℝ) = 52.6 ∧
    |pov baker - sir 2.776 baker - 50.0| < 0.05 ∧ |pov baker + sir 2.776 baker - 52.6| < 0.05 := by
  have p : 0 < √5 := by linarith [k5.1]
  rw [baker_s.2.1, baker_v.2.1]
  refine ⟨?_, ?_, ?_, rfl, by norm_num, by norm_num, ?_, ?_⟩
  · rw [abs_lt]; constructor <;> linarith [rb.1, rb.2]
  · rw [abs_lt]; constructor
    · rw [lt_sub_iff_add_lt, lt_div_iff₀ p]; linarith [k5.2]
    · rw [sub_lt_iff_lt_add, div_lt_iff₀ p]; linarith [k5.1]
  all_goals rw [abs_lt]; constructor <;> linarith [rb.1, rb.2]

/-- 49,5 leži pod intervalom; t_izr ≈ 3,88 > 2,776; povprečje je od certificirane vrednosti višje za 1,8 (3,6 %).
trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#p3-ttest
besedilo: »Certificirana vrednost $49{,}5$ leži zunaj intervala. Enako pove t-test: $t_\mathrm{izr} = \dfrac{1{,}8 \cdot \sqrt 5}{1{,}037} \approx 3{,}88 > 2{,}776$. Razlika je značilna: metoda daje sistematsko previsoke rezultate, za okoli $1{,}8\,\mathrm{mg/kg}$ ($3{,}6\,\%$).« -/
theorem p3_ttest : 49.5 ∉ Icc (pov baker - sir 2.776 baker) (pov baker + sir 2.776 baker) ∧ |tizr baker 49.5 - 3.88| < 0.005 ∧ tizr baker 49.5 > 2.776 ∧ |1.8 * √5 / 1.037 - 3.88| < 0.005 ∧
    pov baker - 49.5 = 1.8 ∧ |(1.8 / 49.5 * 100 : ℝ) - 3.6| < 0.05 := by
  have t : tizr baker 49.5 > 2.776 := by rw [baker_s.2.2]; linarith [qb.1]
  refine ⟨(t_test (by norm_num) baker baker_poz _ _).1.2 t, ?_, t, ?_, by rw [baker_v.2.1]; norm_num, by rw [abs_lt]; constructor <;> norm_num⟩
  · rw [baker_s.2.2, abs_lt]; constructor <;> linarith [qb.1, qb.2]
  · rw [abs_lt]; constructor
    · rw [lt_sub_iff_add_lt, lt_div_iff₀ (by norm_num)]; linarith [k5.1]
    · rw [sub_lt_iff_lt_add, div_lt_iff₀ (by norm_num)]; linarith [k5.2]

/-- Polovični širini z istim s = √1,075 za n = 6 in n = 7.
pomozno -/
theorem p3_67 : 1.088 < 2.571 * √(4.30 / 4) / √6 ∧ 2.571 * √(4.30 / 4) / √6 < 1.0885 ∧ 0.9585 < 2.447 * √(4.30 / 4) / √7 ∧ 2.447 * √(4.30 / 4) / √7 < 0.9595 := by
  have p : 0 < √6 := by linarith [k6.1]
  have q : 0 < √7 := by linarith [k7.1]
  rw [lt_div_iff₀ p, div_lt_iff₀ p, lt_div_iff₀ q, div_lt_iff₀ q]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith [kb.1, kb.2, k6.1, k6.2, k7.1, k7.2]

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#p3-ozji
besedilo: »Ožji interval: pri $n = 6$ je polovična širina $\dfrac{2{,}571 \cdot 1{,}037}{\sqrt 6} \approx 1{,}09\,\mathrm{mg/kg}$, še preveč; pri $n = 7$ je $\dfrac{2{,}447 \cdot 1{,}037}{\sqrt 7} \approx 0{,}96\,\mathrm{mg/kg}$, kar ustreza.« -/
theorem p3_ozji : |2.571 * odk baker / √6 - 1.09| < 0.005 ∧ 2.571 * odk baker / √6 > 1.0 ∧ |2.447 * odk baker / √7 - 0.96| < 0.005 ∧ 2.447 * odk baker / √7 ≤ 1.0 := by
  have h := p3_67
  rw [baker_s.1]
  refine ⟨by rw [abs_lt]; constructor <;> linarith, by linarith, by rw [abs_lt]; constructor <;> linarith, by linarith⟩

/-- Najmanjše število ponovitev n ≥ 2 s polovično širino t(n)·s/√n ≤ 1,0 je 7: t(5), t(6), t(7) so iz tabele, t(n) z večanjem n ne narašča (lastnost tabele, predpostavka), s ostane √1,075.
trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#p3-odgovor
besedilo: »baker v referenčnem materialu je $(51{,}3 \pm 1{,}3)\,\mathrm{mg/kg}$; metoda ima sistematsko napako, za polovično širino do $1{,}0\,\mathrm{mg/kg}$ pa potrebujemo najmanj $7$ ponovitev.« -/
theorem p3_odgovor {t : ℕ → ℝ} (h5 : t 5 = 2.776) (h6 : t 6 = 2.571) (h7 : t 7 = 2.447) (hm : ∀ m n, 2 ≤ m → m ≤ n → t n ≤ t m) : pov baker = 51.3 ∧ |sir (t 5) baker - 1.3| < 0.05 ∧
    tizr baker 49.5 > t 5 ∧ IsLeast {n : ℕ | 2 ≤ n ∧ t n * odk baker / √n ≤ 1.0} 7 := by
  have h := p3_67
  refine ⟨baker_v.2.1, by rw [h5]; exact p3_interval.2.2.1, by rw [h5]; exact p3_ttest.2.2.1, ⟨by norm_num, ?_⟩, ?_⟩
  · rw [h7, baker_s.1]; push_cast; linarith
  · rintro n ⟨h2, hn⟩
    by_contra hc
    have hc' : n ≤ 6 := by omega
    have a := hm n 6 h2 hc'
    rw [h6] at a
    have r : 0 < √(n : ℝ) := Real.sqrt_pos.2 (by exact_mod_cast (by omega : 0 < n))
    have r6 : √(n : ℝ) ≤ √6 := Real.sqrt_le_sqrt (by exact_mod_cast hc')
    rw [baker_s.1, div_le_iff₀ r] at hn
    nlinarith [kb.1, k6.2]

/-- Priča: nenaraščajoče zaporedje s tabelnimi vrednostmi.
pomozno -/
theorem t_pric : ∀ m n : ℕ, 2 ≤ m → m ≤ n → (if n ≤ 5 then (2.776 : ℝ) else if n = 6 then 2.571 else 2.447) ≤ if m ≤ 5 then (2.776 : ℝ) else if m = 6 then 2.571 else 2.447 := by
  intro m n _ h; split_ifs <;> first | (exfalso; omega) | norm_num
example := p3_odgovor (t := fun n => if n ≤ 5 then 2.776 else if n = 6 then 2.571 else 2.447) (by norm_num) (by norm_num) (by norm_num) t_pric

/-! ## Primer 4: gostota opeke -/

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#p4-prostornina
besedilo: »Prostornina: $V = 0{,}250 \cdot 0{,}120 \cdot 0{,}065\,\mathrm{m^3} = 0{,}00195\,\mathrm{m^3}$ (vmesno ne zaokrožujemo).« -/
theorem p4_prostornina : (0.250 * 0.120 * 0.065 : ℝ) = 0.00195 := by norm_num

/-- Zapisi 3,482; 0,250; 0,120; 0,065 so 3482, 250, 120, 65 tisočin.
trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#p4-stevke
besedilo: »$3{,}482$ ima štiri, $0{,}250$ in $0{,}120$ po tri, $0{,}065$ pa le dve.« -/
theorem p4_stevke : (3.482 : ℝ) = (3482 : ℕ) / 10 ^ 3 ∧ (0.250 : ℝ) = (250 : ℕ) / 10 ^ 3 ∧ (0.120 : ℝ) = (120 : ℕ) / 10 ^ 3 ∧ (0.065 : ℝ) = (65 : ℕ) / 10 ^ 3 ∧ znacilne 3482 = 4 ∧
    znacilne 250 = 3 ∧ znacilne 120 = 3 ∧ znacilne 65 = 2 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, ?_, ?_, ?_, ?_⟩ <;> simp [znacilne]

/-- ρ = m/(abc) ≈ 1786; najmanj značilnih števk ima 0,065 (dve), zapis 1,8·10³ ima dve značilni števki in je zaokrožena vrednost.
trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#p4-gostota
besedilo: »$\rho = 3{,}482\,\mathrm{kg} / 0{,}00195\,\mathrm{m^3} \approx 1786\,\mathrm{kg/m^3}$. Najmanj značilnih števk (dve) ima $0{,}065\,\mathrm{m}$, zato zapišemo $\rho \approx 1{,}8 \cdot 10^3\,\mathrm{kg/m^3}$.« -/
theorem p4_gostota {m a b c ρ : ℝ} (hm : m = 3.482) (ha : a = 0.250) (hb : b = 0.120) (hc : c = 0.065) (h : ρ = m / (a * b * c)) : ρ = 3.482 / 0.00195 ∧ |ρ - 1786| < 0.5 ∧
    (znacilne 65 = 2 ∧ znacilne 65 < znacilne 120 ∧ znacilne 65 < znacilne 250 ∧ znacilne 65 < znacilne 3482) ∧ znacilne 18 = 2 ∧ |ρ - 1.8 * 10 ^ 3| < 0.05 * 10 ^ 3 := by
  subst hm ha hb hc h
  refine ⟨by norm_num, by rw [abs_lt]; constructor <;> norm_num, by simp [znacilne], by simp [znacilne], by rw [abs_lt]; constructor <;> norm_num⟩
example := p4_gostota rfl rfl rfl rfl rfl

/-! ## Pogoste napake in povzetek -/

/-- Pri raztrosu, različnem od 0, da deljenje z n manjšo vrednost od s (n ≥ 2).
trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#napaka-n
besedilo: »Tako dobiš premajhen $s$« -/
theorem napaka_n {n : ℕ} (hn : 2 ≤ n) (x : Fin n → ℝ) (hx : 0 < SK x) : √(SK x / n) < odk x := by
  have h : (2 : ℝ) ≤ n := by exact_mod_cast hn
  exact Real.sqrt_lt_sqrt (by positivity) (div_lt_div_of_pos_left hx (by linarith) (by linarith))
example := napaka_n (n := 5) (by norm_num) tram (by rw [tram_v.2.2]; norm_num)

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#napaka-196
besedilo: »Kdor vzame $1{,}96$ pri treh meritvah, dobi več kot dvakrat preozek interval.« -/
theorem napaka_196 (x : Fin 3 → ℝ) (hx : 0 < odk x) : 2 * sir 1.96 x < sir 4.303 x := by
  have p : 0 < odk x / √(3 : ℕ) := by positivity
  have e : ∀ t, sir t x = t * (odk x / √(3 : ℕ)) := fun t => by rw [sir]; ring
  rw [e, e]; linarith
/-- pomozno -/
theorem tri_pric : 0 < odk (![0, 1, 2] : Fin 3 → ℝ) := by
  have b : pov (![0, 1, 2] : Fin 3 → ℝ) = 1 := by simp [pov, Fin.sum_univ_succ]; norm_num
  rw [odk, SK, b]; norm_num [Fin.sum_univ_succ]
example := napaka_196 (![0, 1, 2]) tri_pric

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#znam-dokaz
besedilo: »dokaz, da je $\sum (x_i - \bar x) = 0$ in da je $\sum (x_i - a)^2$ najmanjša pri $a = \bar x$;« -/
theorem znam_dokaz {n : ℕ} (hn : 0 < n) (x : Fin n → ℝ) : ∑ i, (x i - pov x) = 0 ∧ ∀ a, ∑ i, (x i - pov x) ^ 2 ≤ ∑ i, (x i - a) ^ 2 ∧ (∑ i, (x i - a) ^ 2 = ∑ i, (x i - pov x) ^ 2 ↔ a = pov x) :=
  ⟨vsota0 hn x, fun a => (najm hn x a).2⟩
example := znam_dokaz (by norm_num) tram

/-! ## Naloga 1: titracija kisa -/

/-- Porabe NaOH v mL. -/
noncomputable def poraba : Fin 4 → ℝ := ![37.42, 37.55, 37.48, 37.39]
/-- pomozno -/
theorem poraba_v : ∑ i, poraba i = 149.84 ∧ pov poraba = 37.46 ∧ SK poraba = 0.0150 := by
  have a : ∑ i, poraba i = 149.84 := by simp [poraba, Fin.sum_univ_succ]; norm_num
  have b : pov poraba = 37.46 := by rw [pov, a]; norm_num
  exact ⟨a, b, by rw [SK, b]; simp [poraba, Fin.sum_univ_succ]; norm_num⟩

/-- Masne koncentracije kisa (g/L) iz porab: množina kisline v alikvotu cV·10⁻³ mol (razmerje 1 : 1) je v 25·25/250 = 2,5 mL kisa. -/
noncomputable def gama (V : ℝ) : ℝ := 0.1000 * V * 10 ^ (-3 : ℤ) * 60.05 / (25.00 * 25.00 / 250.0 * 10 ^ (-3 : ℤ))

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#n1-gama
besedilo: »Alikvot $25{,}00\,\mathrm{mL}$ desetkrat razredčenega kisa vsebuje kislino iz $2{,}500\,\mathrm{mL}$ kisa. Zato je $\gamma = \dfrac{0{,}1000 \cdot V \cdot 10^{-3} \cdot 60{,}05}{2{,}500 \cdot 10^{-3}}\,\mathrm{g/L} = 2{,}402\,\mathrm{g\,L^{-1}\,mL^{-1}} \cdot V$.« -/
theorem n1_gama (V : ℝ) : (25.00 * 25.00 / 250.0 : ℝ) = 2.500 ∧ gama V = 0.1000 * V * 10 ^ (-3 : ℤ) * 60.05 / (2.500 * 10 ^ (-3 : ℤ)) ∧ gama V = 2.402 * V := by
  refine ⟨by norm_num, by rw [gama]; norm_num, by rw [gama]; norm_num; ring⟩

/-- Meji za koren.
pomozno -/
theorem kp : 0.07071 < √(0.0150/3) ∧ √(0.0150/3) < 0.07072 := kor (by norm_num) (by norm_num) (by norm_num)

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#n1-poraba
besedilo: »Povprečna poraba: $\bar V = 149{,}84\,\mathrm{mL}/4 = 37{,}46\,\mathrm{mL}$. Odmiki: $-0{,}04$; $+0{,}09$; $+0{,}02$; $-0{,}07$. Vsota kvadratov $0{,}0150\,\mathrm{mL^2}$, $s_V = \sqrt{0{,}0150/3} \approx 0{,}0707\,\mathrm{mL}$.« -/
theorem n1_poraba : pov poraba = 149.84 / 4 ∧ (149.84 / 4 : ℝ) = 37.46 ∧ (fun i => poraba i - pov poraba) = ![-0.04, 0.09, 0.02, -0.07] ∧ SK poraba = 0.0150 ∧ odk poraba = √(0.0150 / 3) ∧
    |odk poraba - 0.0707| < 0.00005 := by
  have e : odk poraba = √(0.0150 / 3) := by rw [odk, poraba_v.2.2]; norm_num
  refine ⟨by rw [poraba_v.2.1]; norm_num, by norm_num, ?_, poraba_v.2.2, e, by rw [e, abs_lt]; constructor <;> linarith [kp.1, kp.2]⟩
  rw [poraba_v.2.1]; funext i; fin_cases i <;> norm_num [poraba]

/-- Množenje meritev s k pomnoži povprečje s k in standardni odklon z |k|.
pomozno -/
theorem skala {n : ℕ} (k : ℝ) (x : Fin n → ℝ) : pov (fun i => k * x i) = k * pov x ∧ odk (fun i => k * x i) = |k| * odk x := by
  have a : pov (fun i => k * x i) = k * pov x := by rw [pov, pov, ← Finset.mul_sum, mul_div_assoc]
  have b : SK (fun i => k * x i) = k ^ 2 * SK x := by
    rw [SK, SK, a, Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by ring
  exact ⟨a, by rw [odk, odk, b, mul_div_assoc, Real.sqrt_mul (sq_nonneg k), Real.sqrt_sq_eq_abs]⟩

/-- pomozno -/
theorem gama_v : pov (fun i => gama (poraba i)) = 2.402 * 37.46 ∧ odk (fun i => gama (poraba i)) = 2.402 * √(0.0150 / 3) := by
  have e : (fun i => gama (poraba i)) = fun i => 2.402 * poraba i := funext fun i => (n1_gama _).2.2
  rw [e, (skala _ _).1, (skala _ _).2, poraba_v.2.1, n1_poraba.2.2.2.2.1, abs_of_pos (by norm_num)]; exact ⟨rfl, rfl⟩

/-- Splošno: povprečje in standardni odklon se množita z istim (pozitivnim) faktorjem; za γ = 2,402·V dobimo ≈ 89,98 in ≈ 0,170.
trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#n1-faktor
besedilo: »Ker je $\gamma$ sorazmerna z $V$, se s istim faktorjem pomnožita povprečje in standardni odklon: $\bar\gamma = 2{,}402 \cdot 37{,}46 \approx 89{,}98\,\mathrm{g/L}$, $s_\gamma = 2{,}402 \cdot 0{,}0707 \approx 0{,}170\,\mathrm{g/L}$.« -/
theorem n1_faktor : (∀ (n : ℕ) (k : ℝ) (x : Fin n → ℝ), 0 < k → pov (fun i => k * x i) = k * pov x ∧ odk (fun i => k * x i) = k * odk x) ∧ pov (fun i => gama (poraba i)) = 2.402 * 37.46 ∧
    |pov (fun i => gama (poraba i)) - 89.98| < 0.005 ∧ |odk (fun i => gama (poraba i)) - 0.170| < 0.0005 ∧ |(2.402 * 0.0707 : ℝ) - 0.170| < 0.0005 := by
  refine ⟨fun n k x hk => ⟨(skala k x).1, by rw [(skala k x).2, abs_of_pos hk]⟩, gama_v.1, by rw [gama_v.1, abs_lt]; constructor <;> norm_num, ?_, by rw [abs_lt]; constructor <;> norm_num⟩
  rw [gama_v.2, abs_lt]; constructor <;> linarith [kp.1, kp.2]
example := n1_faktor.1 5 2 tram two_pos

/-- pomozno -/
theorem gama_s : sir 3.182 (fun i => gama (poraba i)) = 3.182 * (2.402 * √(0.0150 / 3)) / 2 := by
  rw [sir, gama_v.2]; congr 1
  rw [show ((4 : ℕ) : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq two_pos.le]

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#n1-sirina
besedilo: »Polovična širina: $\dfrac{3{,}182 \cdot 0{,}170}{\sqrt 4} \approx 0{,}27\,\mathrm{g/L}$, zaokroženo $0{,}3$; rezultat (a) je $\gamma = (90{,}0 \pm 0{,}3)\,\mathrm{g/L}$.« -/
theorem n1_sirina : |sir 3.182 (fun i => gama (poraba i)) - 0.27| < 0.005 ∧ |3.182 * 0.170 / √4 - 0.27| < 0.005 ∧ |sir 3.182 (fun i => gama (poraba i)) - 0.3| < 0.05 ∧
    |pov (fun i => gama (poraba i)) - 90.0| < 0.05 := by
  rw [gama_s, gama_v.1, show √(4 : ℝ) = 2 by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq two_pos.le]]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [kp.1, kp.2]

/-- pomozno -/
theorem gama_poz : 0 < odk (fun i => gama (poraba i)) := by rw [gama_v.2]; linarith [kp.1]

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#n1-ttest
besedilo: »(b) $t_\mathrm{izr} = \dfrac{|89{,}98 - 90{,}5| \cdot \sqrt 4}{0{,}170} \approx 6{,}1 > 3{,}182$, zato je razlika značilna; kis vsebuje manj kisline, kot navaja specifikacija.« -/
theorem n1_ttest : |tizr (fun i => gama (poraba i)) 90.5 - 6.1| < 0.05 ∧ |(|89.98 - 90.5| * √4 / 0.170 : ℝ) - 6.1| < 0.05 ∧ tizr (fun i => gama (poraba i)) 90.5 > 3.182 ∧
    pov (fun i => gama (poraba i)) < 90.5 := by
  have f : √(4 : ℝ) = 2 := by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq two_pos.le]
  have p := gama_poz
  have a : |pov (fun i => gama (poraba i)) - 90.5| = 0.52108 := by rw [gama_v.1, abs_of_neg] <;> norm_num
  have b : 6.13 < tizr (fun i => gama (poraba i)) 90.5 ∧ tizr (fun i => gama (poraba i)) 90.5 < 6.14 := by
    rw [tizr, a, show ((4 : ℕ) : ℝ) = 4 by norm_num, f, lt_div_iff₀ p, div_lt_iff₀ p, gama_v.2]
    constructor <;> linarith [kp.1, kp.2]
  refine ⟨by rw [abs_lt]; constructor <;> linarith, ?_, by linarith, by rw [gama_v.1]; norm_num⟩
  rw [f, show |(89.98 - 90.5 : ℝ)| = 0.52 by rw [abs_of_neg] <;> norm_num, abs_lt]; constructor <;> norm_num

/-- Razlika d je pri danih t, s in n zaznavna (d√n/s > t) natanko tedaj, ko je večja od ts/√n; ts/√n je natančna spodnja meja zaznavnih razlik (sama še ni zaznavna), v nalogi ≈ 0,27.
trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#n1-zaznavna
besedilo: »(c) Najmanjša zaznavna razlika je ravno polovična širina intervala, $ts/\sqrt n \approx 0{,}27\,\mathrm{g/L}$.« -/
theorem n1_zaznavna {t s : ℝ} {n : ℕ} (hs : 0 < s) (hn : 0 < n) : (∀ d, d * √n / s > t ↔ d > t * s / √n) ∧ IsGLB {d | d * √n / s > t} (t * s / √n) ∧ |sir 3.182 (fun i => gama (poraba i)) - 0.27| < 0.005 := by
  have r : 0 < √(n : ℝ) := Real.sqrt_pos.2 (by exact_mod_cast hn)
  have h : ∀ d, d * √n / s > t ↔ d > t * s / √n := fun d => (ttest hs r).symm
  refine ⟨h, ?_, n1_sirina.1⟩
  rw [show {d | d * √n / s > t} = Ioi (t * s / √n) from Set.ext fun d => h d]; exact isGLB_Ioi
example := n1_zaznavna (t := 3.182) (s := 0.17) (n := 4) (by norm_num) (by norm_num)

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#n1-odgovor
besedilo: »Odgovor: $\gamma = (90{,}0 \pm 0{,}3)\,\mathrm{g/L}$; od specifikacije $90{,}5\,\mathrm{g/L}$ se značilno razlikuje; zaznamo razlike, večje od okoli $0{,}3\,\mathrm{g/L}$.« -/
theorem n1_odgovor : (|pov (fun i => gama (poraba i)) - 90.0| < 0.05 ∧ |sir 3.182 (fun i => gama (poraba i)) - 0.3| < 0.05) ∧
    90.5 ∉ Icc (pov (fun i => gama (poraba i)) - sir 3.182 (fun i => gama (poraba i))) (pov (fun i => gama (poraba i)) + sir 3.182 (fun i => gama (poraba i))) ∧
    ∀ d, d * √(4 : ℕ) / odk (fun i => gama (poraba i)) > 3.182 ↔ d > sir 3.182 (fun i => gama (poraba i)) :=
  ⟨⟨n1_sirina.2.2.2, n1_sirina.2.2.1⟩, (t_test (by norm_num) _ gama_poz _ _).1.2 n1_ttest.2.2.1, fun d => (n1_zaznavna gama_poz (by norm_num)).1 d⟩

/-! ## Naloga 2 -/

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#n2-vsota
besedilo: »Za neodvisne količine je varianca vsote enaka vsoti varianc, zato ima $\sum x_i$ varianco $n\sigma^2$.« -/
theorem n2_vsota {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {n : ℕ} {X : Fin n → Ω → ℝ} (hi : iIndepFun X P) (h2 : ∀ i, MemLp (X i) 2 P) {σ : ℝ}
    (hv : ∀ i, Var[X i; P] = σ ^ 2) : Var[fun ω => ∑ i, X i ω; P] = ∑ i, Var[X i; P] ∧ Var[fun ω => ∑ i, X i ω; P] = n * σ ^ 2 := by
  have a := (D_vsota hi h2 hv).1
  exact ⟨by rw [a]; simp [hv], a⟩
example := n2_vsota ((vP 3).neodvisne) ((vP 3).kvadrat) (σ := 1) (by simpa using (vP 3).disperzija)

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#n2-povprecje
besedilo: »Za konstanto $k$ ima $kX$ varianco $k^2$-krat večjo. S $k = 1/n$ dobimo varianco povprečja $n\sigma^2/n^2 = \sigma^2/n$, torej $\sigma_{\bar x} = \sigma/\sqrt n$.« -/
theorem n2_povprecje {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {n : ℕ} (hn : 0 < n) {X : Fin n → Ω → ℝ} (hi : iIndepFun X P)
    (h2 : ∀ i, MemLp (X i) 2 P) {σ : ℝ} (hσ : 0 ≤ σ) (hv : ∀ i, √Var[X i; P] = σ) : (∀ (k : ℝ) (Y : Ω → ℝ), Var[fun ω => k * Y ω; P] = k ^ 2 * Var[Y; P]) ∧
    Var[fun ω => pov (fun i => X i ω); P] = n * σ ^ 2 / n ^ 2 ∧ n * σ ^ 2 / n ^ 2 = σ ^ 2 / n ∧ √Var[fun ω => pov (fun i => X i ω); P] = σ / √n :=
  ⟨fun k Y => variance_const_mul k Y P, (sd_pov hn hi h2 hσ hv).2⟩
example := n2_povprecje (n := 3) (by norm_num) ((vP 3).neodvisne) ((vP 3).kvadrat) zero_le_one (vP_sd 3)

/-- pomozno -/
theorem k416 : √(4 : ℝ) = 2 ∧ √(16 : ℝ) = 4 :=
  ⟨by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq two_pos.le], by rw [show (16 : ℝ) = 4 ^ 2 by norm_num, Real.sqrt_sq four_pos.le]⟩

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#n2-razmerje
besedilo: »Razmerje polovičnih širin: $\dfrac{2{,}131/\sqrt{16}}{3{,}182/\sqrt 4} = \dfrac{0{,}533}{1{,}591} \approx 0{,}335$.« -/
theorem n2_razmerje {s : ℝ} (hs : 0 < s) : (2.131 * s / √16) / (3.182 * s / √4) = (2.131 / √16) / (3.182 / √4) ∧ |2.131 / √16 - 0.533| < 0.0005 ∧ 3.182 / √4 = 1.591 ∧
    |(2.131 / √16) / (3.182 / √4) - 0.335| < 0.0005 ∧ |(0.533 / 1.591 : ℝ) - 0.335| < 0.0005 := by
  rw [k416.1, k416.2]
  refine ⟨by field_simp, ?_, by norm_num, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num
example := n2_razmerje one_pos

/-- Sam √n bi dal razmerje 1/2; s tabelnima t je razmerje manjše od 1/2 in približno 1/3.
trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#n2-odgovor
besedilo: »Odgovor: $\sigma_{\bar x} = \sigma/\sqrt n$; interval se ne zoži le na polovico (to bi dal sam $\sqrt n$), ampak na približno tretjino, ker se zmanjša tudi $t$.« -/
theorem n2_odgovor {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {n : ℕ} (hn : 0 < n) {X : Fin n → Ω → ℝ} (hi : iIndepFun X P)
    (h2 : ∀ i, MemLp (X i) 2 P) {σ : ℝ} (hσ : 0 ≤ σ) (hv : ∀ i, √Var[X i; P] = σ) : √Var[fun ω => pov (fun i => X i ω); P] = σ / √n ∧
    (1 / √16) / (1 / √4) = (1 / 2 : ℝ) ∧ (2.131 / √16) / (3.182 / √4) < (1 / 2 : ℝ) ∧ |(2.131 / √16) / (3.182 / √4) - 1 / 3| < (0.002 : ℝ) ∧ (2.131 : ℝ) < 3.182 := by
  refine ⟨(sd_pov hn hi h2 hσ hv).2.2.2, ?_, ?_, ?_, by norm_num⟩ <;> rw [k416.1, k416.2]
  · norm_num
  · norm_num
  · rw [abs_lt]; constructor <;> norm_num
example := n2_odgovor (n := 3) (by norm_num) ((vP 3).neodvisne) ((vP 3).kvadrat) zero_le_one (vP_sd 3)

/-! ## Korak za korakom: keramična ploščica -/

/-- Debeline v mm. -/
noncomputable def plosca : Fin 3 → ℝ := ![8.1, 8.3, 8.2]
/-- pomozno -/
theorem plosca_v : ∑ i, plosca i = 24.6 ∧ pov plosca = 8.2 ∧ SK plosca = 0.02 := by
  have a : ∑ i, plosca i = 24.6 := by simp [plosca, Fin.sum_univ_succ]; norm_num
  have b : pov plosca = 8.2 := by rw [pov, a]; norm_num
  exact ⟨a, b, by rw [SK, b]; simp [plosca, Fin.sum_univ_succ]; norm_num⟩

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#kor-povprecje
besedilo: »Seštej in deli: $\bar x = 24{,}6 / 3 = 8{,}2\,\mathrm{mm}$.« -/
theorem kor_povprecje : pov plosca = 24.6 / 3 ∧ (24.6 / 3 : ℝ) = 8.2 := ⟨by rw [plosca_v.2.1]; norm_num, by norm_num⟩

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#kor-odmiki
besedilo: »Odmiki: $-0{,}1$; $+0{,}1$; $0$. Kontrola: vsota je $0$.« -/
theorem kor_odmiki : (fun i => plosca i - pov plosca) = ![-0.1, 0.1, 0] ∧ ∑ i, (plosca i - pov plosca) = 0 := by
  refine ⟨?_, vsota0 (by norm_num) _⟩
  rw [plosca_v.2.1]; funext i; fin_cases i <;> norm_num [plosca]

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#kor-kvadrati
besedilo: »Kvadrati: $0{,}01 + 0{,}01 + 0 = 0{,}02$.« -/
theorem kor_kvadrati : SK plosca = 0.01 + 0.01 + 0 ∧ (0.01 + 0.01 + 0 : ℝ) = 0.02 := ⟨by rw [plosca_v.2.2]; norm_num, by norm_num⟩

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#kor-odklon
besedilo: »Deli z $n - 1 = 2$ in koreni: $s = \sqrt{0{,}01} = 0{,}1\,\mathrm{mm}$.« -/
theorem kor_odklon : (3 - 1 : ℝ) = 2 ∧ odk plosca = √0.01 ∧ √0.01 = (0.1 : ℝ) :=
  ⟨by norm_num, by rw [odk, plosca_v.2.2]; norm_num, by rw [show (0.01 : ℝ) = 0.1 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]⟩

/-- pomozno -/
theorem kor_s : 0.2484 < 4.303 * 0.1 / √3 ∧ 4.303 * 0.1 / √3 < 0.2485 := by
  have p : 0 < √3 := by linarith [k3.1]
  rw [lt_div_iff₀ p, div_lt_iff₀ p]; constructor <;> linarith [k3.1, k3.2]

/-- pomozno -/
theorem kor_sir : sir 4.303 plosca = 4.303 * 0.1 / √3 := by rw [sir, kor_odklon.2.1, kor_odklon.2.2]; norm_num

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#kor-sirina
besedilo: »Polovična širina: $4{,}303 \cdot 0{,}1 / \sqrt 3 \approx 0{,}25\,\mathrm{mm}$.« -/
theorem kor_sirina : sir 4.303 plosca = 4.303 * 0.1 / √3 ∧ |sir 4.303 plosca - 0.25| < 0.005 :=
  ⟨kor_sir, by rw [kor_sir, abs_lt]; constructor <;> linarith [kor_s.1, kor_s.2]⟩

/-- Nezaokrožena polovična širina 0,248… se na eno značilno števko zaokroži na 0,2.
trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#kor-zapis
besedilo: »Zapiši: debelina je $(8{,}2 \pm 0{,}2)\,\mathrm{mm}$ pri 95-% zaupanju.« -/
theorem kor_zapis : pov plosca = 8.2 ∧ |sir 4.303 plosca - 0.2| < 0.05 := ⟨plosca_v.2.1, by rw [kor_sir, abs_lt]; constructor <;> linarith [kor_s.1, kor_s.2]⟩

/-- Višine vrste opek drugega zidarja. -/
def zidar : Fin 5 → ℝ := ![74, 76, 75, 73, 77]
/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#zidar-raztros
besedilo: »raztros njegovega merjenja, okoli $1{,}6\,\mathrm{mm}$. Povprečje $75\,\mathrm{mm}$« -/
theorem zidar_raztros : pov zidar = 75 ∧ |odk zidar - 1.6| < 0.05 := by
  have b : pov zidar = 75 := by rw [pov]; simp [zidar, Fin.sum_univ_succ]; norm_num
  have c : SK zidar = 10 := by rw [SK, b]; simp [zidar, Fin.sum_univ_succ]; norm_num
  refine ⟨b, ?_⟩
  rw [odk, c, show (10 / (((5 : ℕ) : ℝ) - 1) : ℝ) = 10 / 4 by norm_num, abs_lt]; constructor <;> linarith [k25.1, k25.2]

/-! ## Preveri se -/

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#kviz-odmiki
besedilo: »Povprečje odmikov je vedno $0$, ker se pozitivni in negativni izničijo« -/
theorem kviz_odmiki {n : ℕ} (hn : 0 < n) (x : Fin n → ℝ) : pov (fun i => x i - pov x) = 0 := by rw [pov, vsota0 hn, zero_div]
example := kviz_odmiki (by norm_num) tram

/-- Mase vzorca v g. -/
noncomputable def masa : Fin 3 → ℝ := ![10.1, 10.3, 10.2]
/-- Povprečje in vsota kvadratov treh mas.
pomozno -/
theorem masa_v : pov masa = 10.2 ∧ SK masa = 0.02 ∧ odk masa = 0.1 := by
  have b : pov masa = 10.2 := by rw [pov]; simp [masa, Fin.sum_univ_succ]; norm_num
  have c : SK masa = 0.02 := by rw [SK, b]; simp [masa, Fin.sum_univ_succ]; norm_num
  refine ⟨b, c, ?_⟩
  rw [odk, c, show (0.02 / (((3 : ℕ) : ℝ) - 1) : ℝ) = 0.1 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#kviz-s
besedilo: »$\bar x = 10{,}2\,\mathrm{g}$, vsota kvadratov odmikov je $0{,}02\,\mathrm{g^2}$, $s = \sqrt{0{,}02/2}\,\mathrm{g} = 0{,}1\,\mathrm{g}$.« -/
theorem kviz_s : pov masa = 10.2 ∧ SK masa = 0.02 ∧ odk masa = √(0.02 / 2) ∧ odk masa = 0.1 := ⟨masa_v.1, masa_v.2.1, by rw [odk, masa_v.2.1]; norm_num, masa_v.2.2⟩

/-- Meji za koren.
pomozno -/
theorem km : 0.0816 < √(0.02/3) ∧ √(0.02/3) < 0.0817 := kor (by norm_num) (by norm_num) (by norm_num)

/-- Deljenje z n = 3 da √(0,02/3) ≈ 0,08, kar ni s = 0,1.
trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#kviz-n
besedilo: »Tako dobiš, če vsoto kvadratov deliš z $n = 3$ namesto z $n - 1 = 2$.« -/
theorem kviz_n : |√(SK masa / 3) - 0.08| < 0.005 ∧ √(SK masa / 3) ≠ odk masa ∧ odk masa = √(SK masa / (3 - 1)) := by
  rw [masa_v.2.2, masa_v.2.1]
  refine ⟨by rw [abs_lt]; constructor <;> linarith [km.1, km.2], by linarith [km.2] |> fun h : √(0.02 / 3) < 0.1 => h.ne, ?_⟩
  rw [show (0.02 / (3 - 1) : ℝ) = 0.1 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#kviz-razpon
besedilo: »To je razpon (največja minus najmanjša meritev), ne standardni odklon.« -/
theorem kviz_razpon : IsGreatest (range masa) 10.3 ∧ IsLeast (range masa) 10.1 ∧ (10.3 - 10.1 : ℝ) = 0.2 ∧ odk masa ≠ 0.2 := by
  refine ⟨⟨⟨1, by simp [masa]⟩, ?_⟩, ⟨⟨0, by simp [masa]⟩, ?_⟩, by norm_num, by rw [masa_v.2.2]; norm_num⟩
  · rintro _ ⟨i, rfl⟩; fin_cases i <;> norm_num [masa]
  · rintro _ ⟨i, rfl⟩; fin_cases i <;> norm_num [masa]

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#kviz-sqrt-n
besedilo: »To je $s/\sqrt n$, standardni odklon povprečja, ne posameznih meritev.« -/
theorem kviz_sqrt_n : |odk masa / √3 - 0.06| < 0.005 ∧ odk masa / √3 ≠ odk masa := by
  have p : 0 < √3 := by linarith [k3.1]
  have a : 0.0577 < 0.1 / √3 := by rw [lt_div_iff₀ p]; linarith [k3.2]
  have b : 0.1 / √3 < 0.0578 := by rw [div_lt_iff₀ p]; linarith [k3.1]
  rw [masa_v.2.2]
  exact ⟨by rw [abs_lt]; constructor <;> linarith, by linarith |> fun h : 0.1 / √3 < 0.1 => h.ne⟩

/-- 3,182·0,05/√4 = 0,07955 (na štiri decimalke 0,0796, točno na polovici), na eno značilno števko 0,08; povprečje na stotinko 20,46.
trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#kviz-zapis
besedilo: »$3{,}182 \cdot 0{,}05 / \sqrt 4 \approx 0{,}0796\,\mathrm{mL}$, kar zaokrožimo na eno značilno števko, $0{,}08\,\mathrm{mL}$. Povprečje zaokrožimo na isto decimalno mesto: $20{,}46\,\mathrm{mL}$.« -/
theorem kviz_zapis : 3.182 * 0.05 / √4 = 0.07955 ∧ |(0.07955 : ℝ) - 0.0796| ≤ 0.00005 ∧ |(0.07955 : ℝ) - 0.08| < 0.005 ∧ |(20.4625 : ℝ) - 20.46| < 0.005 := by
  rw [k416.1]; refine ⟨by norm_num, ?_, ?_, ?_⟩ <;> norm_num [abs_le, abs_lt]

/-- trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#kviz-zidarja
besedilo: »Prvi: $3{,}182 \cdot 2 / 2 \approx 3{,}2\,\mathrm{mm}$; drugi: $2{,}131 \cdot 2 / 4 \approx 1{,}1\,\mathrm{mm}$. Oži se zaradi $\sqrt n$ in zaradi manjšega $t$.« -/
theorem kviz_zidarja : |3.182 * 2 / √4 - 3.2| < 0.05 ∧ √4 = (2 : ℝ) ∧ |2.131 * 2 / √16 - 1.1| < 0.05 ∧ √16 = (4 : ℝ) ∧ (√4 : ℝ) < √16 ∧ (2.131 : ℝ) < 3.182 := by
  rw [k416.1, k416.2]; norm_num [abs_lt]

/-- Razmerje širin je večje od 2 (približno 3), ker se poleg √n zmanjša tudi t.
trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#kviz-vec-kot-dvakrat
besedilo: »Pozabil si, da se zmanjša tudi faktor $t$, zato je razlika večja od dvakratne.« -/
theorem kviz_vec {s : ℝ} (hs : 0 < s) : (s / √4) / (s / √16) = 2 ∧ (2.131 : ℝ) < 3.182 ∧ 2 < (3.182 * s / √4) / (2.131 * s / √16) ∧ |(3.182 * s / √4) / (2.131 * s / √16) - 3| < 0.05 := by
  have e : (3.182 * s / √4) / (2.131 * s / √16) = 6364 / 2131 := by rw [k416.1, k416.2]; field_simp; norm_num
  rw [e]
  refine ⟨by rw [k416.1, k416.2]; field_simp; norm_num, by norm_num, by norm_num, by norm_num [abs_lt]⟩
example := kviz_vec two_pos

/-- 1,55 je točno na sredini med 1,5 in 1,6; po dogovoru se zaokroži navzgor na 1,6.
trditev: UNI-ULFKKT-ANAL1/statisticna-obdelava-rezultatov#kviz-letvi
besedilo: »$1{,}25 + 0{,}3 = 1{,}55$, rezultat zaokrožimo na eno decimalno mesto (kot $0{,}3$): $1{,}6\,\mathrm{m}$.« -/
theorem kviz_letvi : (1.25 + 0.3 : ℝ) = 1.55 ∧ |(1.55 : ℝ) - 1.6| ≤ 0.05 := by norm_num [abs_le]

end Evklid.Lekcije.UNI_ULFKKT_ANAL1.StatisticnaObdelavaRezultatov
