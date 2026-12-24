/-
vir: content/lessons/UNI-ULFKKT-WMERDEL/merilna-negotovost.md
sha256: 59ef379d395c875d306171a3b6a16b6886cae06f99304909ebb13e39277c27c0
Model: P je verjetnostna mera, meritve in prispevki k negotovosti so slučajne spremenljivke s končnim drugim momentom, D(X) = `Var[X; P]`, standardni odmik in standardna negotovost sta √D.
Neodvisnost je predpostavka tam, kjer jo zahteva lekcija. Enakomerna porazdelitev na [μ − a, μ + a] je podana z gostoto 1/(2a) (`Een μ a g` je pričakovana vrednost g(X)). Nizi podatkov so vektorji
x : Fin n → ℝ, `pov` je povprečje, `odm` standardni odmik √(SK/(n − 1)). `kom s n a um` je kombinirana negotovost √((s/√n)² + (a/√3)² + um²) iz primera 3. Enote so izpuščene.
»≈« je dokazan z mejo pol enote zadnjega zapisanega mesta (kjer izrek pove drugače, je to v docstringu); računi so praviloma dokazani z nezaokroženimi in z zaokroženimi vmesnimi vrednostmi.
Ni v Leanu: definicije pojmov (ponovljivost, obnovljivost, tip A in B, kalibracija, etalon, pogrešek, faktor pokritja); da interval s k = 2 zajame pravo vrednost s približno 95 % verjetnostjo in da
je v pasu ± s približno dve tretjini meritev (normalna porazdelitev); kakovost linearnega približka pri zakonu razširjanja (dokazan je natančen izrek za linearizirano funkcijo); splošni člen za korelirane
vhode (dokazan je za skupni zamik v Nalogi 3); da s z več meritvami ostane enak; vsebina poročila, standardi in mejne vrednosti; zgodbe, analogija, risba; besedila nalog (podatki so v predpostavkah).
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.UNI_ULFKKT_WMERDEL.MerilnaNegotovost

open MeasureTheory ProbabilityTheory Set Filter Topology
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

/-- Standardni odmik niza meritev. -/
noncomputable def odm {n : ℕ} (x : Fin n → ℝ) : ℝ := √(SK x / (n - 1))
/-- Pričakovana vrednost g(X) za X, enakomerno porazdeljeno na [μ − a, μ + a] z gostoto 1/(2a). -/
noncomputable def Een (μ a : ℝ) (g : ℝ → ℝ) : ℝ := ∫ x in (μ - a)..(μ + a), g x * (1 / (2 * a))
/-- Kombinirana negotovost: ponovljivost s/√n, toleranca a s pravokotno porazdelitvijo, merilnik um. -/
noncomputable def kom (s : ℝ) (n : ℕ) (a um : ℝ) : ℝ := √((s / √n) ^ 2 + (a / √3) ^ 2 + um ^ 2)

/-- Pomožno: D(X̄) = σ²/n.
pomozno -/
theorem Vzorec.D_pov {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {n : ℕ} (hn : 0 < n)
    {X : Fin n → Ω → ℝ} {μ v : ℝ} (h : Vzorec P X μ v) : Var[fun ω => pov (fun i => X i ω); P] = v / n := by
  have : (n : ℝ) ≠ 0 := by positivity
  have e : (fun ω => pov (fun i => X i ω)) = fun ω => (1 / (n : ℝ)) * (∑ i, X i) ω := by
    ext ω; rw [pov, Finset.sum_apply]; ring
  rw [e, variance_const_mul, IndepFun.variance_sum (fun i _ => h.kvadrat i) fun i _ j _ hij => h.neodvisne.indepFun hij,
    Finset.sum_congr rfl fun i _ => h.disperzija i]
  simp; field_simp

/-- Pomožno: E((T − E T)²) = D(T).
pomozno -/
theorem E_odmik {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {T : Ω → ℝ} (hT : MemLp T 2 P) {m : ℝ}
    (hm : ∫ ω, T ω ∂P = m) : ∫ ω, (T ω - m) ^ 2 ∂P = Var[T; P] := by
  rw [variance_eq_integral hT.aemeasurable, hm]

/-- Pomožno: X̄ ima končen drugi moment.
pomozno -/
theorem pov_L2 {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {n : ℕ} {X : Fin n → Ω → ℝ}
    (h : ∀ i, MemLp (X i) 2 P) : MemLp (fun ω => pov (fun i => X i ω)) 2 P := by
  have h1 := (memLp_finsetSum Finset.univ fun i _ => h i).const_mul ((n : ℝ)⁻¹)
  refine h1.ae_eq (Filter.Eventually.of_forall fun ω => ?_)
  simp only [pov]; ring

/-- Pomožno: pričakovane vrednosti v dokazu izreka o s².
pomozno -/
theorem Vzorec.E_SK {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {n : ℕ} (hn : 0 < n)
    {X : Fin n → Ω → ℝ} {μ v : ℝ} (h : Vzorec P X μ v) : ∫ ω, ∑ i, (X i ω - μ) ^ 2 ∂P = n * v ∧
    ∫ ω, n * (pov (fun i => X i ω) - μ) ^ 2 ∂P = v ∧ ∫ ω, SK (fun i => X i ω) ∂P = (n - 1) * v := by
  have h0 : (n : ℝ) ≠ 0 := by positivity
  have i1 : ∀ i, Integrable (fun ω => (X i ω - μ) ^ 2) P := fun i => ((h.kvadrat i).sub (memLp_const μ)).integrable_sq
  have i2 : Integrable (fun ω => n * (pov (fun i => X i ω) - μ) ^ 2) P :=
    (((pov_L2 h.kvadrat).sub (memLp_const μ)).integrable_sq).const_mul _
  have h1 : ∫ ω, ∑ i, (X i ω - μ) ^ 2 ∂P = n * v := by
    rw [integral_finsetSum _ fun i _ => i1 i,
      Finset.sum_congr rfl fun i _ => (E_odmik (h.kvadrat i) (h.pricakovana i)).trans (h.disperzija i)]
    simp
  have h2 : ∫ ω, n * (pov (fun i => X i ω) - μ) ^ 2 ∂P = v := by
    rw [integral_const_mul, E_odmik (pov_L2 h.kvadrat) (E_pov P hn X μ (fun i => (h.kvadrat i).integrable one_le_two)
      h.pricakovana), h.D_pov hn]
    field_simp
  refine ⟨h1, h2, ?_⟩
  simp_rw [fun ω => razcep hn (fun i => X i ω) μ]
  rw [integral_sub (integrable_finsetSum _ fun i _ => i1 i) i2, h1, h2]; ring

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

/-- Priča: neodvisni prispevki s predpisanimi negotovostmi uᵢ ≥ 0.
pomozno -/
theorem prisp {n : ℕ} (u : Fin n → ℝ) (hu : ∀ i, 0 ≤ u i) : iIndepFun (fun i (ω : Fin n → ℝ) => u i * ω i) (mP n) ∧ (∀ i, MemLp (fun ω : Fin n → ℝ => u i * ω i) 2 (mP n)) ∧
    ∀ i, √Var[fun ω : Fin n → ℝ => u i * ω i; mP n] = u i := by
  refine ⟨(vP n).neodvisne.comp (fun i x => u i * x) fun i => measurable_const_mul (u i), fun i => ((vP n).kvadrat i).const_mul (u i), fun i => ?_⟩
  rw [variance_const_mul, (vP n).disperzija i, mul_one, Real.sqrt_sq (hu i)]

/-- Vsota neodvisnih prispevkov: kvadrati negotovosti se seštejejo.
pomozno -/
theorem kvadrati {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {n : ℕ} {X : Fin n → Ω → ℝ} (hi : iIndepFun X P) (h2 : ∀ i, MemLp (X i) 2 P) {u : Fin n → ℝ}
    (hu : ∀ i, √Var[X i; P] = u i) : √Var[fun ω => ∑ i, X i ω; P] = √(∑ i, u i ^ 2) := by
  have a := D_lin hi h2 fun _ => 1
  simp only [one_mul, one_pow] at a
  rw [a]; congr 1
  exact Finset.sum_congr rfl fun i _ => by rw [← hu i, Real.sq_sqrt (variance_nonneg _ _)]

/-- pomozno -/
theorem kom_eq (s : ℝ) (n : ℕ) (a um : ℝ) : kom s n a um = √(s ^ 2 / n + a ^ 2 / 3 + um ^ 2) := by
  rw [kom, div_pow, div_pow, Real.sq_sqrt (Nat.cast_nonneg n), Real.sq_sqrt (by norm_num)]

/-- pomozno -/
theorem deli_koren {s x : ℝ} (hs : 0 ≤ s) (_hx : 0 ≤ x) : s / √x = √(s ^ 2 / x) := by rw [Real.sqrt_div (sq_nonneg s), Real.sqrt_sq hs]

/-! ## Negotovost povprečja -/

/-- pomozno -/
theorem izrek_pov {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {n : ℕ} (hn : 0 < n) {X : Fin n → Ω → ℝ} (hi : iIndepFun X P)
    (h2 : ∀ i, MemLp (X i) 2 P) {μ σ : ℝ} (hσ : 0 ≤ σ) (hE : ∀ i, ∫ ω, X i ω ∂P = μ) (hD : ∀ i, Var[X i; P] = σ ^ 2) : ∫ ω, pov (fun i => X i ω) ∂P = μ ∧
    Var[fun ω => pov (fun i => X i ω); P] = σ ^ 2 / n ∧ √Var[fun ω => pov (fun i => X i ω); P] = σ / √n := by
  have a := sd_pov hn hi h2 hσ fun i => by rw [hD i, Real.sqrt_sq hσ]
  exact ⟨E_pov P hn X μ (fun i => (h2 i).integrable one_le_two) hE, by rw [a.2.1, a.2.2.1], a.2.2.2⟩

/-- pomozno -/
theorem vP_D (n : ℕ) : ∀ i, Var[(fun i (ω : Fin n → ℝ) => ω i) i; mP n] = 1 ^ 2 := fun i => by rw [(vP n).disperzija i, one_pow]

/-- Neodvisne spremenljivke s končnim drugim momentom, enakim pričakovanjem in enako disperzijo.
trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#negotovost-povprecja
besedilo: »**Izrek (negotovost povprečja).** Naj bodo $X_1, \dots, X_n$ neodvisne slučajne spremenljivke z enakim pričakovanjem $\mu$ in enako disperzijo $\sigma^2$. Potem ima povprečje $\bar{X}$ pričakovanje $\mu$ in standardni odmik $\sigma/\sqrt{n}$.« -/
theorem negotovost_povprecja {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {n : ℕ} (hn : 0 < n) {X : Fin n → Ω → ℝ} (hi : iIndepFun X P)
    (h2 : ∀ i, MemLp (X i) 2 P) {μ σ : ℝ} (hσ : 0 ≤ σ) (hE : ∀ i, ∫ ω, X i ω ∂P = μ) (hD : ∀ i, Var[X i; P] = σ ^ 2) : ∫ ω, pov (fun i => X i ω) ∂P = μ ∧
    √Var[fun ω => pov (fun i => X i ω); P] = σ / √n := ⟨(izrek_pov hn hi h2 hσ hE hD).1, (izrek_pov hn hi h2 hσ hE hD).2.2⟩
example := negotovost_povprecja (n := 3) (by norm_num) ((vP 3).neodvisne) ((vP 3).kvadrat) zero_le_one ((vP 3).pricakovana) (vP_D 3)

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#dokaz-povprecja
besedilo: »$E(\bar{X}) = \frac{1}{n}\sum E(X_i) = \mu$. Disperzije neodvisnih spremenljivk se seštevajo, konstanta pa pride iz disperzije v kvadratu: $D(\bar{X}) = \frac{1}{n^2}\sum D(X_i) = \frac{\sigma^2}{n}$« -/
theorem dokaz_povprecja {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {n : ℕ} (hn : 0 < n) {X : Fin n → Ω → ℝ} (hi : iIndepFun X P)
    (h2 : ∀ i, MemLp (X i) 2 P) {μ σ : ℝ} (hσ : 0 ≤ σ) (hE : ∀ i, ∫ ω, X i ω ∂P = μ) (hD : ∀ i, Var[X i; P] = σ ^ 2) :
    (∫ ω, pov (fun i => X i ω) ∂P = 1 / n * ∑ i, ∫ ω, X i ω ∂P ∧ 1 / n * ∑ i, ∫ ω, X i ω ∂P = μ) ∧ Var[fun ω => ∑ i, X i ω; P] = ∑ i, Var[X i; P] ∧
    Var[fun ω => pov (fun i => X i ω); P] = 1 / n ^ 2 * ∑ i, Var[X i; P] ∧ 1 / n ^ 2 * ∑ i, Var[X i; P] = σ ^ 2 / n := by
  have h0 : (n : ℝ) ≠ 0 := by positivity
  have a := izrek_pov hn hi h2 hσ hE hD
  have b := (D_vsota hi h2 hD).1
  have s1 : ∑ i, ∫ ω, X i ω ∂P = n * μ := by simp [hE]
  have s2 : ∑ i, Var[X i; P] = n * σ ^ 2 := by simp [hD]
  refine ⟨⟨by rw [a.1, s1]; field_simp, by rw [s1]; field_simp⟩, by rw [b, s2], by rw [a.2.1, s2]; field_simp, by rw [s2]; field_simp⟩
example := dokaz_povprecja (n := 3) (by norm_num) ((vP 3).neodvisne) ((vP 3).kvadrat) zero_le_one ((vP 3).pricakovana) (vP_D 3)

/-- E(s²) = σ² za s² = ∑(Xᵢ − X̄)²/(n − 1), n ≥ 2, X₁, …, X_n neodvisne z istim pričakovanjem in disperzijo σ².
trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#nepristranska
besedilo: »$s^2$ v povprečju zadene $\sigma^2$ (je nepristranska cenilka)« -/
theorem nepristranska {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {n : ℕ} (hn : 2 ≤ n) {X : Fin n → Ω → ℝ} {μ σ : ℝ} (h : Vzorec P X μ (σ ^ 2)) :
    ∫ ω, SK (fun i => X i ω) / (n - 1) ∂P = σ ^ 2 := by
  have h1 : (2 : ℝ) ≤ n := by exact_mod_cast hn
  rw [integral_div, (h.E_SK (by omega)).2.2, mul_div_cancel_left₀ _ (by linarith)]
example := nepristranska (n := 3) (σ := 1) (by norm_num) (by rw [one_pow]; exact vP 3)

/-- Pri istem s je negotovost povprečja 20 meritev natanko polovica negotovosti povprečja 5 meritev; splošno štirikrat več meritev da polovico.
trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#polovica
besedilo: »štirikrat več meritev za pol manjšo negotovost« -/
theorem polovica (s : ℝ) (n : ℕ) : s / √((4 * n : ℕ) : ℝ) = 1 / 2 * (s / √n) ∧ s / √20 = 1 / 2 * (s / √5) := by
  have f : √(4 : ℝ) = 2 := by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq two_pos.le]
  constructor
  · push_cast; rw [Real.sqrt_mul (by norm_num), f]; ring
  · rw [show (20 : ℝ) = 4 * 5 by norm_num, Real.sqrt_mul (by norm_num), f]; ring

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#popravek
besedilo: »**Popravek** je razlika med referenco in odčitkom, tu $-0{,}4\,\mathrm{dB}$« -/
theorem popravek {ref od K : ℝ} (hr : ref = 94.0) (ho : od = 94.4) (hK : K = ref - od) : K = -0.4 ∧ od + K = ref := by subst hr ho hK; norm_num
example := popravek rfl rfl rfl

/-- Vse meritve imajo isti zamik δ (E(Xᵢ) = μ + δ): povprečje ima še vedno zamik δ pri vsakem n, standardni odmik povprečja pa je za n ≥ 2 manjši od σ.
trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#zamik
besedilo: »Ponovitve zmanjšajo negotovost povprečja, a vse nosijo isti zamik.« -/
theorem zamik {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {n : ℕ} (hn : 2 ≤ n) {X : Fin n → Ω → ℝ} (hi : iIndepFun X P)
    (h2 : ∀ i, MemLp (X i) 2 P) {μ δ σ : ℝ} (hσ : 0 < σ) (hE : ∀ i, ∫ ω, X i ω ∂P = μ + δ) (hD : ∀ i, Var[X i; P] = σ ^ 2) : ∫ ω, pov (fun i => X i ω) ∂P - μ = δ ∧
    √Var[fun ω => pov (fun i => X i ω); P] = σ / √n ∧ σ / √n < σ := by
  have a := izrek_pov (by omega) hi h2 hσ.le hE hD
  refine ⟨by rw [a.1]; ring, a.2.2, div_lt_self hσ ?_⟩
  rw [Real.lt_sqrt zero_le_one, one_pow]; exact_mod_cast (by omega : 1 < n)
example := zamik (n := 3) (μ := -0.1) (δ := 0.1) (by norm_num) ((vP 3).neodvisne) ((vP 3).kvadrat) one_pos (fun i => by rw [(vP 3).pricakovana i]; norm_num) (vP_D 3)

/-! ## Pravokotna porazdelitev -/

/-- Celotna verjetnost, pričakovanje in disperzija enakomerne porazdelitve.
pomozno -/
theorem enak {μ a : ℝ} (ha : 0 < a) : Een μ a (fun _ => 1) = 1 ∧ Een μ a (fun x => x) = μ ∧ Een μ a (fun x => (x - μ) ^ 2) = ∫ t in (-a)..a, t ^ 2 / (2 * a) ∧
    ∫ t in (-a)..a, t ^ 2 / (2 * a) = 1 / (2 * a) * (2 * a ^ 3 / 3) ∧ 1 / (2 * a) * (2 * a ^ 3 / 3) = a ^ 2 / 3 := by
  refine ⟨?_, ?_, ?_, ?_, by field_simp⟩
  · rw [Een, intervalIntegral.integral_mul_const, intervalIntegral.integral_const, smul_eq_mul]; field_simp; ring
  · rw [Een, intervalIntegral.integral_mul_const, integral_id]; field_simp; ring
  · rw [Een]
    have := intervalIntegral.integral_comp_sub_right (a := μ - a) (b := μ + a) (fun t : ℝ => t ^ 2 / (2 * a)) μ
    rw [show μ - a - μ = -a by ring, show μ + a - μ = a by ring] at this
    rw [← this]; congr 1; funext x; ring
  · rw [intervalIntegral.integral_div, integral_pow]; push_cast; ring

/-- pomozno -/
theorem enak_u {μ a : ℝ} (ha : 0 < a) : √(Een μ a fun x => (x - μ) ^ 2) = a / √3 := by
  have h := enak (μ := μ) ha
  rw [h.2.2.1, h.2.2.2.1, h.2.2.2.2, Real.sqrt_div (sq_nonneg a), Real.sqrt_sq ha.le]

/-- Enakomerna porazdelitev z gostoto 1/(2a) na [μ − a, μ + a] ima pričakovanje μ, disperzijo a²/3 in standardni odmik a/√3; ločljivost δ da mejo a = δ/2 in prispevek δ/(2√3).
trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#pravokotna
besedilo: »S $t = x - \mu$ je $D(X) = \int_{-a}^{a} \frac{t^2}{2a}\,\mathrm{d}t = \frac{1}{2a} \cdot \frac{2a^3}{3} = \frac{a^2}{3}$, torej $u = a/\sqrt{3}$. Ločljivost prikazovalnika $\delta$ da mejo $a = \delta/2$ in prispevek $\delta/(2\sqrt{3})$.« -/
theorem pravokotna {μ a δ : ℝ} (ha : 0 < a) (hδ : 0 < δ) : Een μ a (fun x => x) = μ ∧ (Een μ a (fun x => (x - μ) ^ 2) = ∫ t in (-a)..a, t ^ 2 / (2 * a)) ∧
    ∫ t in (-a)..a, t ^ 2 / (2 * a) = 1 / (2 * a) * (2 * a ^ 3 / 3) ∧ 1 / (2 * a) * (2 * a ^ 3 / 3) = a ^ 2 / 3 ∧ √(Een μ a fun x => (x - μ) ^ 2) = a / √3 ∧
    √(Een μ (δ / 2) fun x => (x - μ) ^ 2) = δ / (2 * √3) :=
  ⟨(enak ha).2.1, (enak ha).2.2.1, (enak (μ := μ) ha).2.2.2.1, (enak (μ := μ) ha).2.2.2.2, enak_u ha, by rw [enak_u (by positivity), div_div]⟩
example := pravokotna (μ := 5) (a := 0.3) (δ := 0.1) (by norm_num) (by norm_num)

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#znam-pravokotna
besedilo: »izpeljavo $u = a/\sqrt{3}$ za pravokotno porazdelitev in prispevek ločljivosti $\delta/(2\sqrt{3})$;« -/
theorem znam_pravokotna {μ a δ : ℝ} (ha : 0 < a) (hδ : 0 < δ) : √(Een μ a fun x => (x - μ) ^ 2) = a / √3 ∧ √(Een μ (δ / 2) fun x => (x - μ) ^ 2) = δ / (2 * √3) :=
  ⟨(pravokotna ha hδ).2.2.2.2.1, (pravokotna ha hδ).2.2.2.2.2⟩
example := znam_pravokotna (μ := 5) (a := 0.3) (δ := 0.1) (by norm_num) (by norm_num)

/-! ## Zakon razširjanja negotovosti -/

/-- Parcialni odvod kot koeficient linearne preslikave.
pomozno -/
theorem parc {n : ℕ} {f : (Fin n → ℝ) → ℝ} {L : (Fin n → ℝ) →L[ℝ] ℝ} {x₀ c : Fin n → ℝ} (hf : HasFDerivAt f L x₀)
    (hc : ∀ i, HasDerivAt (fun s => f (Function.update x₀ i s)) (c i) (x₀ i)) (v : Fin n → ℝ) : L v = ∑ i, c i * v i := by
  have e : ∀ i, L (Pi.single i 1) = c i := fun i => by
    have h1 : HasFDerivAt f L (Function.update x₀ i (x₀ i)) := by rw [Function.update_eq_self]; exact hf
    exact (h1.comp_hasDerivAt (x₀ i) (hasDerivAt_update x₀ i (x₀ i))).unique (hc i)
  have h := L.toLinearMap.pi_apply_eq_sum_univ v
  simp only [ContinuousLinearMap.coe_coe, smul_eq_mul] at h
  rw [h]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [mul_comm, ← e i]; congr 2
  funext j; simp [Pi.single_apply, eq_comm]

/-- pomozno -/
theorem razsir {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {n : ℕ} {f : (Fin n → ℝ) → ℝ} {L : (Fin n → ℝ) →L[ℝ] ℝ} {x₀ c u : Fin n → ℝ}
    (hf : HasFDerivAt f L x₀) (hc : ∀ i, HasDerivAt (fun s => f (Function.update x₀ i s)) (c i) (x₀ i)) {X : Fin n → Ω → ℝ} (hi : iIndepFun X P) (h2 : ∀ i, MemLp (X i) 2 P)
    (hu : ∀ i, √Var[X i; P] = u i) : Var[fun ω => f x₀ + L ((fun i => X i ω) - x₀); P] = ∑ i, c i ^ 2 * u i ^ 2 := by
  have e : (fun ω => f x₀ + L ((fun i => X i ω) - x₀)) = fun ω => (f x₀ - ∑ i, c i * x₀ i) + ∑ i, c i * X i ω := by
    funext ω
    rw [parc hf hc]; simp only [Pi.sub_apply, mul_sub, Finset.sum_sub_distrib]; ring
  have m : MemLp (fun ω => ∑ i, c i * X i ω) 2 P := memLp_finsetSum Finset.univ fun i _ => (h2 i).const_mul (c i)
  rw [e, variance_const_add m.aestronglyMeasurable, D_lin hi h2]
  exact Finset.sum_congr rfl fun i _ => by rw [← hu i, Real.sq_sqrt (variance_nonneg _ _)]

/-- Zakon razširjanja: y₀ + ∑ cᵢ(xᵢ − xᵢ₀) je linearni približek odvedljive f v x₀ (napaka je o(‖x − x₀‖)), cᵢ = ∂f/∂xᵢ v x₀. Disperzija tega približka je ∑ cᵢ²u²(xᵢ) za neodvisne vhode.
trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#zakon-razsirjanja
besedilo: »**Izrek (zakon razširjanja negotovosti).** Naj bo rezultat $y = f(x_1, \dots, x_N)$, kjer je $f$ odvedljiva, vhodne količine $x_i$ so med seboj neodvisne in njihove negotovosti $u(x_i)$ tako majhne, da je $f$ na tem območju približno linearna. Potem je v linearnem približku $u_c^2(y) = \sum_i c_i^2\, u^2(x_i)$ s koeficienti občutljivosti $c_i = \partial f / \partial x_i$, izračunanimi v točki najboljših ocen vhodov.« -/
theorem zakon_razsirjanja {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {n : ℕ} {f : (Fin n → ℝ) → ℝ} {L : (Fin n → ℝ) →L[ℝ] ℝ} {x₀ c u : Fin n → ℝ}
    (hf : HasFDerivAt f L x₀) (hc : ∀ i, HasDerivAt (fun s => f (Function.update x₀ i s)) (c i) (x₀ i)) {X : Fin n → Ω → ℝ} (hi : iIndepFun X P) (h2 : ∀ i, MemLp (X i) 2 P)
    (hu : ∀ i, √Var[X i; P] = u i) : (∀ x, L (x - x₀) = ∑ i, c i * (x i - x₀ i)) ∧ (fun x => f x - f x₀ - L (x - x₀)) =o[𝓝 x₀] (fun x => x - x₀) ∧
    Var[fun ω => f x₀ + L ((fun i => X i ω) - x₀); P] = ∑ i, c i ^ 2 * u i ^ 2 := ⟨fun _ => parc hf hc _, hf.isLittleO, razsir hf hc hi h2 hu⟩

/-- Priča: f(x) = 3x₀ + 3x₁ (linearna preslikava) v točki 0.
pomozno -/
theorem zakon_pric : ∃ L : (Fin 2 → ℝ) →L[ℝ] ℝ, HasFDerivAt (fun x : Fin 2 → ℝ => 3 * x 0 + 3 * x 1) L 0 ∧
    ∀ i : Fin 2, HasDerivAt (fun s => 3 * Function.update (0 : Fin 2 → ℝ) i s 0 + 3 * Function.update (0 : Fin 2 → ℝ) i s 1) ((fun _ => 3) i) ((0 : Fin 2 → ℝ) i) := by
  refine ⟨(3 : ℝ) • ContinuousLinearMap.proj 0 + (3 : ℝ) • ContinuousLinearMap.proj 1, ?_, ?_⟩
  · exact ((3 : ℝ) • ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 2 => ℝ) 0 + (3 : ℝ) • ContinuousLinearMap.proj 1).hasFDerivAt
  · intro i
    have h := (hasDerivAt_id (0 : ℝ)).const_mul 3
    fin_cases i
    · simpa using h
    · simpa using h
example := zakon_razsirjanja (zakon_pric.choose_spec.1) (zakon_pric.choose_spec.2) ((vP 2).neodvisne) ((vP 2).kvadrat) (vP_sd 2)

/-- Ista zveza kot obrazec za kvadrat kombinirane negotovosti lineariziranega rezultata.
trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#zakon-obrazec
besedilo: »$$u_c^2(y) = \sum_i c_i^2\, u^2(x_i)$$« -/
theorem zakon_obrazec {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {n : ℕ} {f : (Fin n → ℝ) → ℝ} {L : (Fin n → ℝ) →L[ℝ] ℝ} {x₀ c u : Fin n → ℝ} {uc : ℝ}
    (hf : HasFDerivAt f L x₀) (hc : ∀ i, HasDerivAt (fun s => f (Function.update x₀ i s)) (c i) (x₀ i)) {X : Fin n → Ω → ℝ} (hi : iIndepFun X P) (h2 : ∀ i, MemLp (X i) 2 P)
    (hu : ∀ i, √Var[X i; P] = u i) (huc : uc = √Var[fun ω => f x₀ + L ((fun i => X i ω) - x₀); P]) : uc ^ 2 = ∑ i, c i ^ 2 * u i ^ 2 := by
  rw [huc, Real.sq_sqrt (variance_nonneg _ _)]; exact razsir hf hc hi h2 hu
example := zakon_obrazec (zakon_pric.choose_spec.1) (zakon_pric.choose_spec.2) ((vP 2).neodvisne) ((vP 2).kvadrat) (vP_sd 2) rfl

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#linearna-kombinacija
besedilo: »Za tako kombinacijo velja $D\big(\sum c_i X_i\big) = \sum c_i^2 D(X_i)$« -/
theorem linearna_kombinacija {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {n : ℕ} {X : Fin n → Ω → ℝ} (hi : iIndepFun X P)
    (h2 : ∀ i, MemLp (X i) 2 P) (c : Fin n → ℝ) : Var[fun ω => ∑ i, c i * X i ω; P] = ∑ i, c i ^ 2 * Var[X i; P] := D_lin hi h2 c
example := linearna_kombinacija ((vP 3).neodvisne) ((vP 3).kvadrat) ![1, 2, 3]

/-- Kvocient y = x₁/(x₂x₃) (vsi xᵢ ≠ 0): parcialni odvodi so y/x₁, −y/x₂, −y/x₃; iz zakona razširjanja sledi vsota kvadratov relativnih negotovosti.
trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#kvocient
besedilo: »na primer $y = x_1/(x_2 x_3)$, je $c_1 = y/x_1$, $c_2 = -y/x_2$, $c_3 = -y/x_3$. Ko enačbo delimo z $y^2$, se seštevajo kvadrati **relativnih** negotovosti: $(u_c/y)^2 = \sum (u_i/x_i)^2$« -/
theorem kvocient {x₁ x₂ x₃ u₁ u₂ u₃ y uc : ℝ} (h1 : x₁ ≠ 0) (h2 : x₂ ≠ 0) (h3 : x₃ ≠ 0) (hy : y = x₁ / (x₂ * x₃)) :
    HasDerivAt (fun x => x / (x₂ * x₃)) (y / x₁) x₁ ∧ HasDerivAt (fun x => x₁ / (x * x₃)) (-y / x₂) x₂ ∧ HasDerivAt (fun x => x₁ / (x₂ * x)) (-y / x₃) x₃ ∧
    (uc ^ 2 = (y / x₁) ^ 2 * u₁ ^ 2 + (-y / x₂) ^ 2 * u₂ ^ 2 + (-y / x₃) ^ 2 * u₃ ^ 2 ↔ (uc / y) ^ 2 = (u₁ / x₁) ^ 2 + (u₂ / x₂) ^ 2 + (u₃ / x₃) ^ 2) := by
  have hy0 : y ≠ 0 := by rw [hy]; positivity
  refine ⟨?_, ?_, ?_, ?_⟩
  · refine ((hasDerivAt_id x₁).div_const (x₂ * x₃)).congr_deriv ?_
    rw [hy]; field_simp
  · refine ((hasDerivAt_const x₂ x₁).div ((hasDerivAt_id x₂).mul_const x₃) (mul_ne_zero h2 h3)).congr_deriv ?_
    rw [hy]; simp only [id]; field_simp; ring
  · refine ((hasDerivAt_const x₃ x₁).div ((hasDerivAt_id x₃).const_mul x₂) (mul_ne_zero h2 h3)).congr_deriv ?_
    rw [hy]; simp only [id]; field_simp; ring
  · rw [div_pow uc, div_eq_iff (pow_ne_zero 2 hy0)]
    have e : ((u₁ / x₁) ^ 2 + (u₂ / x₂) ^ 2 + (u₃ / x₃) ^ 2) * y ^ 2 = (y / x₁) ^ 2 * u₁ ^ 2 + (-y / x₂) ^ 2 * u₂ ^ 2 + (-y / x₃) ^ 2 * u₃ ^ 2 := by ring
    rw [e]
example := kvocient (x₁ := 6) (x₂ := 2) (x₃ := 3) (u₁ := 1) (u₂ := 1) (u₃ := 1) (y := 1) (uc := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Standardna negotovost povprečja n neodvisnih meritev z odmikom s je s/√n, pravokotne porazdelitve z mejo a pa a/√3.
trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#tip-a-b
besedilo: »$$u_A = \frac{s}{\sqrt{n}} \qquad u_B = \frac{a}{\sqrt{3}}$$« -/
theorem tip_a_b {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {n : ℕ} (hn : 0 < n) {X : Fin n → Ω → ℝ} (hi : iIndepFun X P) (h2 : ∀ i, MemLp (X i) 2 P)
    {s μ a uA uB : ℝ} (hs : 0 ≤ s) (hv : ∀ i, √Var[X i; P] = s) (ha : 0 < a) (hA : uA = √Var[fun ω => pov (fun i => X i ω); P]) (hB : uB = √(Een μ a fun x => (x - μ) ^ 2)) :
    uA = s / √n ∧ uB = a / √3 := ⟨by rw [hA]; exact (sd_pov hn hi h2 hs hv).2.2.2, by rw [hB]; exact enak_u ha⟩
example := tip_a_b (n := 3) (μ := 0) (by norm_num) ((vP 3).neodvisne) ((vP 3).kvadrat) zero_le_one (vP_sd 3) one_pos rfl rfl

/-- Vsota treh neodvisnih prispevkov z negotovostmi u₁, u₂, u₃ (vsi koeficienti občutljivosti so 1).
trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#kombinirana
besedilo: »$$u_c = \sqrt{u_1^2 + u_2^2 + u_3^2}$$« -/
theorem kombinirana {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : Fin 3 → Ω → ℝ} (hi : iIndepFun X P) (h2 : ∀ i, MemLp (X i) 2 P) {u : Fin 3 → ℝ}
    (hu : ∀ i, √Var[X i; P] = u i) : √Var[fun ω => X 0 ω + X 1 ω + X 2 ω; P] = √(u 0 ^ 2 + u 1 ^ 2 + u 2 ^ 2) := by
  have := kvadrati hi h2 hu
  simpa only [Fin.sum_univ_three] using this

/-- pomozno -/
theorem tri_u : ∀ i : Fin 3, (0 : ℝ) ≤ (![0.33, 0.17, 0.70] : Fin 3 → ℝ) i := by intro i; fin_cases i <;> norm_num
example := kombinirana ((prisp _ tri_u).1) ((prisp _ tri_u).2.1) ((prisp _ tri_u).2.2)

/-! ## Primer 1: ročna štoparica -/

/-- Časi teka v s. -/
noncomputable def tek : Fin 5 → ℝ := ![11.32, 11.18, 11.25, 11.41, 11.24]
/-- pomozno -/
theorem tek_v : ∑ i, tek i = 56.40 ∧ pov tek = 11.28 ∧ SK tek = 0.031 := by
  have a : ∑ i, tek i = 56.40 := by simp [tek, Fin.sum_univ_succ]; norm_num
  have b : pov tek = 11.28 := by rw [pov, a]; norm_num
  exact ⟨a, b, by rw [SK, b]; simp [tek, Fin.sum_univ_succ]; norm_num⟩

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#p1-povprecje
besedilo: »Vsota je $56{,}40\,\mathrm{s}$, zato $\bar{x} = 56{,}40 / 5 = 11{,}28\,\mathrm{s}$.« -/
theorem p1_povprecje : ∑ i, tek i = 56.40 ∧ pov tek = 56.40 / 5 ∧ (56.40 / 5 : ℝ) = 11.28 := ⟨tek_v.1, by rw [tek_v.2.1]; norm_num, by norm_num⟩

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#p1-odmiki
besedilo: »Odmiki od povprečja so $0{,}04$; $-0{,}10$; $-0{,}03$; $0{,}13$ in $-0{,}04\,\mathrm{s}$. Njihovi kvadrati dajo vsoto $0{,}031\,\mathrm{s^2}$.« -/
theorem p1_odmiki : (fun i => tek i - pov tek) = ![0.04, -0.10, -0.03, 0.13, -0.04] ∧ ∑ i, (tek i - pov tek) ^ 2 = 0.031 := by
  refine ⟨?_, tek_v.2.2⟩
  rw [tek_v.2.1]; funext i; fin_cases i <;> norm_num [tek]

/-- Meji za koren.
pomozno -/
theorem kt : 0.08803 < √(0.031/4) ∧ √(0.031/4) < 0.08804 := kor (by norm_num) (by norm_num) (by norm_num)

/-- Meji za koren.
pomozno -/
theorem rt : 0.03936 < √(0.031/4/5) ∧ √(0.031/4/5) < 0.03938 := kor (by norm_num) (by norm_num) (by norm_num)

/-- Meji za koren.
pomozno -/
theorem k5 : 2.2360 < √(5) ∧ √(5) < 2.2361 := kor (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem tek_s : odm tek = √(0.031 / 4) ∧ odm tek / √5 = √(0.031 / 4 / 5) := by
  have e : odm tek = √(0.031 / 4) := by rw [odm, tek_v.2.2]; norm_num
  exact ⟨e, by rw [e, ← Real.sqrt_div' _ (by norm_num : (0 : ℝ) ≤ 5)]⟩

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#p1-odmik
besedilo: »$s = \sqrt{0{,}031 / 4} \approx 0{,}088\,\mathrm{s}$.« -/
theorem p1_odmik : odm tek = √(0.031 / 4) ∧ |odm tek - 0.088| < 0.0005 := ⟨tek_s.1, by rw [tek_s.1, abs_lt]; constructor <;> linarith [kt.1, kt.2]⟩

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#p1-ua
besedilo: »Negotovost povprečja: $u_A = 0{,}088 / \sqrt{5} \approx 0{,}039\,\mathrm{s}$.« -/
theorem p1_ua : |odm tek / √5 - 0.039| < 0.0005 ∧ |0.088 / √5 - 0.039| < 0.0005 := by
  have p : 0 < √5 := by linarith [k5.1]
  refine ⟨by rw [tek_s.2, abs_lt]; constructor <;> linarith [rt.1, rt.2], ?_⟩
  rw [abs_lt]; constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ p]; linarith [k5.2]
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ p]; linarith [k5.1]

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#p1-odgovor
besedilo: »Odgovor: povprečni čas je $11{,}28\,\mathrm{s}$, raztros posamezne meritve je približno $0{,}09\,\mathrm{s}$, standardna negotovost povprečja pa je približno $0{,}04\,\mathrm{s}$.« -/
theorem p1_odgovor : pov tek = 11.28 ∧ |odm tek - 0.09| < 0.005 ∧ |odm tek / √5 - 0.04| < 0.005 := by
  refine ⟨tek_v.2.1, ?_, ?_⟩
  · rw [tek_s.1, abs_lt]; constructor <;> linarith [kt.1, kt.2]
  · rw [tek_s.2, abs_lt]; constructor <;> linarith [rt.1, rt.2]

/-! ## Primer 2: popravek iz kalibracije -/

/-- Meji za koren.
pomozno -/
theorem k3 : 1.7320 < √(3) ∧ √(3) < 1.7321 := kor (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem a3 : 0.1732 < 0.3 / √3 ∧ 0.3 / √3 < 0.1733 := by
  have p : 0 < √3 := by linarith [k3.1]
  rw [lt_div_iff₀ p, div_lt_iff₀ p]; constructor <;> linarith [k3.1, k3.2]

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#p2-popravek
besedilo: »Popravek: $K = 94{,}0 - 94{,}4 = -0{,}4\,\mathrm{dB}$. Merilnik kaže preveč, zato je popravek negativen.« -/
theorem p2_popravek {ref kal K : ℝ} (hr : ref = 94.0) (hk : kal = 94.4) (hK : K = ref - kal) : K = 94.0 - 94.4 ∧ K = -0.4 ∧ K < 0 ∧ ref < kal := by subst hr hk hK; norm_num
example := p2_popravek rfl rfl rfl

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#p2-raven
besedilo: »Popravljena raven: $L = 87{,}6 - 0{,}4 = 87{,}2\,\mathrm{dB}$.« -/
theorem p2_raven {ref kal od K L : ℝ} (hr : ref = 94.0) (hk : kal = 94.4) (hK : K = ref - kal) (ho : od = 87.6) (hL : L = od + K) : L = 87.6 - 0.4 ∧ L = 87.2 := by subst hr hk hK ho hL; norm_num
example := p2_raven rfl rfl rfl rfl rfl

/-- Toleranca ± 0,3 s pravokotno porazdelitvijo okoli poljubnega μ.
trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#p2-toleranca
besedilo: »Toleranca pove le mejo, zato uporabimo pravokotno porazdelitev: $u_B = 0{,}3 / \sqrt{3} \approx 0{,}17\,\mathrm{dB}$.« -/
theorem p2_toleranca (μ : ℝ) : √(Een μ 0.3 fun x => (x - μ) ^ 2) = 0.3 / √3 ∧ |0.3 / √3 - 0.17| < 0.005 :=
  ⟨enak_u (by norm_num), by rw [abs_lt]; constructor <;> linarith [a3.1, a3.2]⟩

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#p2-odgovor
besedilo: »Odgovor: popravljena raven je $87{,}2\,\mathrm{dB}$, kalibrator prispeva standardno negotovost približno $0{,}17\,\mathrm{dB}$.« -/
theorem p2_odgovor {ref kal od : ℝ} (hr : ref = 94.0) (hk : kal = 94.4) (ho : od = 87.6) (μ : ℝ) : od + (ref - kal) = 87.2 ∧ |√(Een μ 0.3 fun x => (x - μ) ^ 2) - 0.17| < 0.005 := by
  subst hr hk ho; exact ⟨by norm_num, by rw [(p2_toleranca μ).1]; exact (p2_toleranca μ).2⟩
example := p2_odgovor rfl rfl rfl 0

/-! ## Primer 3: proračun negotovosti -/

/-- Meji za koren.
pomozno -/
theorem ka : 0.3265 < √(0.64/6) ∧ √(0.64/6) < 0.3266 := kor (by norm_num) (by norm_num) (by norm_num)

/-- Meji za koren.
pomozno -/
theorem kk : 0.7916 < √(0.64/6+0.03+0.49) ∧ √(0.64/6+0.03+0.49) < 0.7917 := kor (by norm_num) (by norm_num) (by norm_num)

/-- Meji za koren.
pomozno -/
theorem kz : 0.7923 < √(0.33^2+0.17^2+0.70^2) ∧ √(0.33^2+0.17^2+0.70^2) < 0.7924 := kor (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem p3_ua : (0.8 : ℝ) / √((6 : ℕ) : ℝ) = √(0.64 / 6) := by rw [deli_koren (by norm_num) (by norm_num)]; norm_num

/-- pomozno -/
theorem p3_uc : kom 0.8 6 0.3 0.70 = √(0.64 / 6 + 0.03 + 0.49) := by rw [kom_eq]; norm_num

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#p3-prispevka
besedilo: »Tip A: $u_A = 0{,}8 / \sqrt{6} \approx 0{,}33\,\mathrm{dB}$. Tip B za kalibrator: $u_\mathrm{kal} = 0{,}3 / \sqrt{3} \approx 0{,}17\,\mathrm{dB}$.« -/
theorem p3_prispevka : |0.8 / √((6 : ℕ) : ℝ) - 0.33| < 0.005 ∧ |0.3 / √3 - 0.17| < 0.005 := by
  rw [p3_ua]; constructor <;> rw [abs_lt] <;> constructor <;> linarith [ka.1, ka.2, a3.1, a3.2]

/-- Vsota neodvisnih prispevkov z negotovostmi s/√n, a/√3, um ima negotovost `kom`; številčno ≈ 0,79 z natančnimi in z zaokroženimi prispevki. Kvadrat merilnika je večji od vsote ostalih dveh.
trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#p3-kombinirana
besedilo: »Kombinirana negotovost (vsi popravki se seštevajo, zato $c_i = 1$): $u_c = \sqrt{0{,}33^2 + 0{,}17^2 + 0{,}70^2} \approx 0{,}79\,\mathrm{dB}$. Prevlada merilnik.« -/
theorem p3_kombinirana {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : Fin 3 → Ω → ℝ} (hi : iIndepFun X P) (h2 : ∀ i, MemLp (X i) 2 P)
    (h0 : √Var[X 0; P] = 0.8 / √((6 : ℕ) : ℝ)) (h1 : √Var[X 1; P] = 0.3 / √3) (h3 : √Var[X 2; P] = 0.70) : √Var[fun ω => X 0 ω + X 1 ω + X 2 ω; P] = kom 0.8 6 0.3 0.70 ∧
    |kom 0.8 6 0.3 0.70 - 0.79| < 0.005 ∧ |√(0.33 ^ 2 + 0.17 ^ 2 + 0.70 ^ 2) - 0.79| < 0.005 ∧ (0.8 / √((6 : ℕ) : ℝ)) ^ 2 + (0.3 / √3) ^ 2 < 0.70 ^ 2 := by
  refine ⟨?_, by rw [p3_uc, abs_lt]; constructor <;> linarith [kk.1, kk.2], by rw [abs_lt]; constructor <;> linarith [kz.1, kz.2], ?_⟩
  · have := kombinirana hi h2 (u := fun i => √Var[X i; P]) fun _ => rfl
    simp only [h0, h1, h3] at this
    exact this
  · rw [div_pow, div_pow, Real.sq_sqrt (by norm_num), Real.sq_sqrt (by norm_num)]; norm_num

/-- Priča: prispevki s točno temi negotovostmi.
pomozno -/
theorem p3_u : ∀ i : Fin 3, (0 : ℝ) ≤ (![0.8 / √((6 : ℕ) : ℝ), 0.3 / √3, 0.70] : Fin 3 → ℝ) i := by intro i; fin_cases i <;> simp <;> positivity
example := p3_kombinirana ((prisp _ p3_u).1) ((prisp _ p3_u).2.1) ((prisp _ p3_u).2.2 0) ((prisp _ p3_u).2.2 1) ((prisp _ p3_u).2.2 2)

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#p3-razsirjena
besedilo: »Razširjena: $U = 2 \cdot 0{,}79 = 1{,}58\,\mathrm{dB}$, zaokroženo $1{,}6\,\mathrm{dB}$.« -/
theorem p3_razsirjena : |2 * kom 0.8 6 0.3 0.70 - 1.58| < 0.005 ∧ (2 * 0.79 : ℝ) = 1.58 ∧ |2 * kom 0.8 6 0.3 0.70 - 1.6| < 0.05 := by
  rw [p3_uc]; refine ⟨?_, by norm_num, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [kk.1, kk.2]

/-- Meji intervala 83,9 ± 2u_c na eno decimalko; z U = 1,6 natančno 82,3 in 85,5.
trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#p3-zapis
besedilo: »V poročilo zapišemo $L = (83{,}9 \pm 1{,}6)\,\mathrm{dB}$, $k = 2$. Interval sega od $82{,}3$ do $85{,}5\,\mathrm{dB}$.« -/
theorem p3_zapis : |83.9 - 2 * kom 0.8 6 0.3 0.70 - 82.3| < 0.05 ∧ |83.9 + 2 * kom 0.8 6 0.3 0.70 - 85.5| < 0.05 ∧ (83.9 - 1.6 : ℝ) = 82.3 ∧ (83.9 + 1.6 : ℝ) = 85.5 := by
  rw [p3_uc]; refine ⟨?_, ?_, by norm_num, by norm_num⟩ <;> rw [abs_lt] <;> constructor <;> linarith [kk.1, kk.2]

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#p3-vsebuje
besedilo: »Interval vsebuje $85\,\mathrm{dB}$« -/
theorem p3_vsebuje : (85 : ℝ) ∈ Icc (83.9 - 2 * kom 0.8 6 0.3 0.70) (83.9 + 2 * kom 0.8 6 0.3 0.70) ∧ (85 : ℝ) ∈ Icc (83.9 - 1.6 : ℝ) (83.9 + 1.6) := by
  rw [p3_uc]; refine ⟨⟨?_, ?_⟩, by norm_num, by norm_num⟩ <;> linarith [kk.1, kk.2]

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#p3-povprecje
besedilo: »Zgornji rob intervala mora ležati pod mejo: $\bar{x} + 1{,}6 < 85$, torej $\bar{x} < 85 - 1{,}6 = 83{,}4\,\mathrm{dB}$.« -/
theorem p3_povprecje (m : ℝ) : (m + 1.6 < 85 ↔ m < 85 - 1.6) ∧ (85 - 1.6 : ℝ) = 83.4 := ⟨by constructor <;> intro h <;> linarith, by norm_num⟩

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#p3-pogoj
besedilo: »Pri $\bar{x} = 83{,}9\,\mathrm{dB}$ mora veljati $U < 85 - 83{,}9 = 1{,}1\,\mathrm{dB}$, torej $u_c < 1{,}1 / 2 = 0{,}55\,\mathrm{dB}$.« -/
theorem p3_pogoj {U uc : ℝ} (hU : U = 2 * uc) : (83.9 + U < 85 ↔ U < 85 - 83.9) ∧ (85 - 83.9 : ℝ) = 1.1 ∧ (U < 1.1 ↔ uc < 1.1 / 2) ∧ (1.1 / 2 : ℝ) = 0.55 := by
  subst hU; refine ⟨?_, by norm_num, ?_, by norm_num⟩ <;> constructor <;> intro h <;> linarith
example := p3_pogoj (U := 1) (uc := 0.5) (by norm_num)

/-- Meji za koren.
pomozno -/
theorem km : 0.4072 < √(0.55^2-0.64/6-0.03) ∧ √(0.55^2-0.64/6-0.03) < 0.4073 := kor (by norm_num) (by norm_num) (by norm_num)

/-- Meji za koren.
pomozno -/
theorem kn : 0.4058 < √(0.55^2-0.33^2-0.17^2) ∧ √(0.55^2-0.33^2-0.17^2) < 0.4059 := kor (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem meja_um {um : ℝ} (h : 0 ≤ um) : (0.8 / √((6 : ℕ) : ℝ)) ^ 2 + (0.3 / √3) ^ 2 + um ^ 2 < 0.55 ^ 2 ↔ um < √(0.55 ^ 2 - 0.64 / 6 - 0.03) := by
  rw [div_pow, div_pow, Real.sq_sqrt (by norm_num), Real.sq_sqrt (by norm_num), Real.lt_sqrt h]; norm_num
  constructor <;> intro h <;> linarith

/-- Meja za negotovost merilnika je ≈ 0,41 z natančnimi in z zaokroženimi prispevki.
trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#p3-merilnik
besedilo: »Iz $u_A^2 + u_\mathrm{kal}^2 + u_\mathrm{m}^2 < 0{,}55^2$ sledi $u_\mathrm{m} < \sqrt{0{,}55^2 - 0{,}33^2 - 0{,}17^2} \approx 0{,}41\,\mathrm{dB}$.« -/
theorem p3_merilnik {um : ℝ} (h : 0 ≤ um) : ((0.8 / √((6 : ℕ) : ℝ)) ^ 2 + (0.3 / √3) ^ 2 + um ^ 2 < 0.55 ^ 2 ↔ um < √(0.55 ^ 2 - 0.64 / 6 - 0.03)) ∧ |√(0.55 ^ 2 - 0.64 / 6 - 0.03) - 0.41| < 0.005 ∧
    (0.33 ^ 2 + 0.17 ^ 2 + um ^ 2 < 0.55 ^ 2 ↔ um < √(0.55 ^ 2 - 0.33 ^ 2 - 0.17 ^ 2)) ∧ |√(0.55 ^ 2 - 0.33 ^ 2 - 0.17 ^ 2) - 0.41| < 0.005 := by
  refine ⟨meja_um h, by rw [abs_lt]; constructor <;> linarith [km.1, km.2], ?_, by rw [abs_lt]; constructor <;> linarith [kn.1, kn.2]⟩
  rw [Real.lt_sqrt h]; constructor <;> intro h <;> linarith
example := p3_merilnik (um := 0.4) (by norm_num)

/-- pomozno -/
theorem kom_meja {um : ℝ} (h : 0 ≤ um) : 83.9 + 2 * kom 0.8 6 0.3 um < 85 ↔ um < √(0.55 ^ 2 - 0.64 / 6 - 0.03) := by
  rw [← meja_um h, show (83.9 + 2 * kom 0.8 6 0.3 um < 85) ↔ kom 0.8 6 0.3 um < 0.55 by constructor <;> intro h <;> linarith, kom, Real.sqrt_lt' (by norm_num)]

/-- Rezultat in U na eno decimalko, mejna vrednost je v intervalu; pri U = 1,6 je zgornji rob pod 85 natanko za povprečje pod 83,4, pri povprečju 83,9 pa natanko za merilnik z u pod mejo ≈ 0,41.
trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#p3-odgovor
besedilo: »Odgovor: rezultat je $(83{,}9 \pm 1{,}6)\,\mathrm{dB}$, $k = 2$; skladnosti z opozorilno vrednostjo ne moremo potrditi. Potrdili bi jo lahko pri povprečju pod $83{,}4\,\mathrm{dB}$ ali z merilnikom, katerega standardna negotovost je pod približno $0{,}41\,\mathrm{dB}$.« -/
theorem p3_odgovor {um : ℝ} (h : 0 ≤ um) : |2 * kom 0.8 6 0.3 0.70 - 1.6| < 0.05 ∧ (85 : ℝ) ∈ Icc (83.9 - 2 * kom 0.8 6 0.3 0.70) (83.9 + 2 * kom 0.8 6 0.3 0.70) ∧
    (∀ m : ℝ, m + 1.6 < 85 ↔ m < 83.4) ∧ (83.9 + 2 * kom 0.8 6 0.3 um < 85 ↔ um < √(0.55 ^ 2 - 0.64 / 6 - 0.03)) ∧ |√(0.55 ^ 2 - 0.64 / 6 - 0.03) - 0.41| < 0.005 :=
  ⟨p3_razsirjena.2.2, p3_vsebuje.1, fun m => by constructor <;> intro h <;> linarith, kom_meja h, (p3_merilnik h).2.1⟩
example := p3_odgovor (um := 0.4) (by norm_num)

/-- Meji za koren.
pomozno -/
theorem kd : 0.2309 < √(0.64/12) ∧ √(0.64/12) < 0.2310 := kor (by norm_num) (by norm_num) (by norm_num)

/-- Meji za koren.
pomozno -/
theorem kf : 0.7571 < √(0.64/12+0.03+0.49) ∧ √(0.64/12+0.03+0.49) < 0.7572 := kor (by norm_num) (by norm_num) (by norm_num)

/-- Meji za koren.
pomozno -/
theorem kg : 0.7561 < √(0.23^2+0.17^2+0.70^2) ∧ √(0.23^2+0.17^2+0.70^2) < 0.7562 := kor (by norm_num) (by norm_num) (by norm_num)

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#dvanajst
besedilo: »Ne. $u_A = 0{,}8/\sqrt{12} \approx 0{,}23\,\mathrm{dB}$, $u_c = \sqrt{0{,}23^2 + 0{,}17^2 + 0{,}70^2} \approx 0{,}76\,\mathrm{dB}$ in $U \approx 1{,}5\,\mathrm{dB}$. Interval še vedno sega do $85{,}4\,\mathrm{dB}$, ker prevlada merilnik, ne ponovljivost.« -/
theorem dvanajst : |0.8 / √((12 : ℕ) : ℝ) - 0.23| < 0.005 ∧ |kom 0.8 12 0.3 0.70 - 0.76| < 0.005 ∧ |√(0.23 ^ 2 + 0.17 ^ 2 + 0.70 ^ 2) - 0.76| < 0.005 ∧ |2 * kom 0.8 12 0.3 0.70 - 1.5| < 0.05 ∧
    (83.9 + 1.5 : ℝ) = 85.4 ∧ |83.9 + 2 * kom 0.8 12 0.3 0.70 - 85.4| < 0.05 ∧ 85 < 83.9 + 2 * kom 0.8 12 0.3 0.70 ∧ (0.8 / √((12 : ℕ) : ℝ)) ^ 2 < 0.70 ^ 2 := by
  have e : (0.8 : ℝ) / √((12 : ℕ) : ℝ) = √(0.64 / 12) := by rw [deli_koren (by norm_num) (by norm_num)]; norm_num
  have f : kom 0.8 12 0.3 0.70 = √(0.64 / 12 + 0.03 + 0.49) := by rw [kom_eq]; norm_num
  rw [e, f, Real.sq_sqrt (by norm_num)]
  refine ⟨?_, ?_, ?_, ?_, by norm_num, ?_, by linarith [kf.1], by norm_num⟩ <;> rw [abs_lt] <;> constructor <;> linarith [kd.1, kd.2, kf.1, kf.2, kg.1, kg.2]

/-! ## Pogoste napake in povzetek -/

/-- Koren vsote kvadratov treh pozitivnih prispevkov je vedno manjši od njihove vsote; v primeru 1,20 proti ≈ 0,79.
trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#napaka-naravnost
besedilo: »$0{,}33 + 0{,}17 + 0{,}70 = 1{,}20\,\mathrm{dB}$ precenjuje negotovost« -/
theorem napaka_naravnost : (0.33 + 0.17 + 0.70 : ℝ) = 1.20 ∧ √(0.33 ^ 2 + 0.17 ^ 2 + 0.70 ^ 2) < 1.20 ∧ ∀ a b c : ℝ, 0 < a → 0 < b → 0 < c → √(a ^ 2 + b ^ 2 + c ^ 2) < a + b + c := by
  refine ⟨by norm_num, by linarith [kz.2], fun a b c ha hb hc => ?_⟩
  rw [Real.sqrt_lt' (by positivity)]; nlinarith [mul_pos ha hb, mul_pos ha hc, mul_pos hb hc]
example := napaka_naravnost.2.2 1 1 1 one_pos one_pos one_pos

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#napaka-povprecje
besedilo: »Povprečje $83{,}9\,\mathrm{dB}$ je pod $85\,\mathrm{dB}$, a interval $\pm U$ mejo prečka.« -/
theorem napaka_povprecje : (83.9 : ℝ) < 85 ∧ 83.9 - 2 * kom 0.8 6 0.3 0.70 < 85 ∧ 85 < 83.9 + 2 * kom 0.8 6 0.3 0.70 := by
  rw [p3_uc]; refine ⟨by norm_num, ?_, ?_⟩ <;> linarith [kk.1, kk.2]

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#povzetek-ua
besedilo: »negotovost povprečja je $u_A = s/\sqrt{n}$« -/
theorem povzetek_ua {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {n : ℕ} (hn : 0 < n) {X : Fin n → Ω → ℝ} (hi : iIndepFun X P) (h2 : ∀ i, MemLp (X i) 2 P)
    {s : ℝ} (hs : 0 ≤ s) (hv : ∀ i, √Var[X i; P] = s) : √Var[fun ω => pov (fun i => X i ω); P] = s / √n := (sd_pov hn hi h2 hs hv).2.2.2
example := povzetek_ua (n := 3) (by norm_num) ((vP 3).neodvisne) ((vP 3).kvadrat) zero_le_one (vP_sd 3)

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#povzetek-kvadrati
besedilo: »Neodvisne prispevke seštevamo v kvadratih: $u_c = \sqrt{\sum u_i^2}$« -/
theorem povzetek_kvadrati {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {n : ℕ} {X : Fin n → Ω → ℝ} (hi : iIndepFun X P) (h2 : ∀ i, MemLp (X i) 2 P) {u : Fin n → ℝ}
    (hu : ∀ i, √Var[X i; P] = u i) : √Var[fun ω => ∑ i, X i ω; P] = √(∑ i, u i ^ 2) := kvadrati hi h2 hu
example := povzetek_kvadrati ((prisp _ tri_u).1) ((prisp _ tri_u).2.1) ((prisp _ tri_u).2.2)

/-! ## Naloga 1: koncentracija prahu -/

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#n1-koncentracija
besedilo: »Prostornina zraka: $V = qt = 2{,}0 \cdot 480 = 960\,\mathrm{L} = 0{,}960\,\mathrm{m^3}$, koncentracija $c = 2{,}40 / 0{,}960 = 2{,}50\,\mathrm{mg/m^3}$.« -/
theorem n1_koncentracija {q t V m : ℝ} (hq : q = 2.0) (ht : t = 480) (hV : V = q * t * 10 ^ (-3 : ℤ)) (hm : m = 2.40) : q * t = 960 ∧ V = 0.960 ∧ m / V = 2.40 / 0.960 ∧ m / V = 2.50 := by
  subst hq ht hV hm; norm_num
example := n1_koncentracija rfl rfl rfl rfl

/-- Koeficienta občutljivosti c = m/(qt) (m, q, t ≠ 0) in relativna oblika zakona razširjanja (negotovost časa je zanemarjena).
trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#n1-obcutljivost
besedilo: »Koeficienta občutljivosti sta $\partial c/\partial m = 1/(qt) = c/m$ in $\partial c/\partial q = -m/(q^2 t) = -c/q$. Ker sta $m$ in $q$ neodvisna, zakon razširjanja da $\big(u(c)/c\big)^2 = \big(u(m)/m\big)^2 + \big(u(q)/q\big)^2$.« -/
theorem n1_obcutljivost {m q t c um uq uc : ℝ} (hm : m ≠ 0) (hq : q ≠ 0) (ht : t ≠ 0) (hc : c = m / (q * t)) : HasDerivAt (fun x => x / (q * t)) (1 / (q * t)) m ∧ 1 / (q * t) = c / m ∧
    HasDerivAt (fun x => m / (x * t)) (-m / (q ^ 2 * t)) q ∧ -m / (q ^ 2 * t) = -c / q ∧
    (uc ^ 2 = (1 / (q * t)) ^ 2 * um ^ 2 + (-m / (q ^ 2 * t)) ^ 2 * uq ^ 2 ↔ (uc / c) ^ 2 = (um / m) ^ 2 + (uq / q) ^ 2) := by
  have hc0 : c ≠ 0 := by rw [hc]; positivity
  have e1 : 1 / (q * t) = c / m := by rw [hc]; field_simp
  have e2 : -m / (q ^ 2 * t) = -c / q := by rw [hc]; field_simp
  refine ⟨(hasDerivAt_id m).div_const (q * t), e1, ?_, e2, ?_⟩
  · refine ((hasDerivAt_const q m).div ((hasDerivAt_id q).mul_const t) (mul_ne_zero hq ht)).congr_deriv ?_
    simp only [id]; field_simp; ring
  · rw [e1, e2, div_pow uc, div_eq_iff (pow_ne_zero 2 hc0), show ((um / m) ^ 2 + (uq / q) ^ 2) * c ^ 2 = (c / m) ^ 2 * um ^ 2 + (-c / q) ^ 2 * uq ^ 2 by ring]
example := n1_obcutljivost (m := 2.40) (q := 2) (t := 480) (c := 0.0025) (um := 0.05) (uq := 0.05) (uc := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem k4 : √(4 : ℝ) = 2 := by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq two_pos.le]

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#n1-masa
besedilo: »Tip A za maso: $u(m) = 0{,}10 / \sqrt{4} = 0{,}05\,\mathrm{mg}$, relativno $0{,}05 / 2{,}40 \approx 0{,}021$.« -/
theorem n1_masa : 0.10 / √4 = (0.05 : ℝ) ∧ |(0.05 / 2.40 : ℝ) - 0.021| < 0.0005 := by rw [k4]; norm_num [abs_lt]

/-- pomozno -/
theorem q3 : 0.0288 < 0.05 / √3 ∧ 0.05 / √3 < 0.0289 := by
  have p : 0 < √3 := by linarith [k3.1]
  rw [lt_div_iff₀ p, div_lt_iff₀ p]; constructor <;> linarith [k3.1, k3.2]

/-- Toleranca ± 5 % s pravokotno porazdelitvijo relativnega pretoka.
trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#n1-pretok
besedilo: »Tip B za pretok: $u(q)/q = 0{,}05 / \sqrt{3} \approx 0{,}029$.« -/
theorem n1_pretok (μ : ℝ) : √(Een μ 0.05 fun x => (x - μ) ^ 2) = 0.05 / √3 ∧ |0.05 / √3 - 0.029| < 0.0005 :=
  ⟨enak_u (by norm_num), by rw [abs_lt]; constructor <;> linarith [q3.1, q3.2]⟩

/-- Meji za koren.
pomozno -/
theorem kc : 0.03560 < √((0.05/2.40)^2+0.05^2/3) ∧ √((0.05/2.40)^2+0.05^2/3) < 0.03561 := kor (by norm_num) (by norm_num) (by norm_num)

/-- Meji za koren.
pomozno -/
theorem kh : 0.0358 < √(0.021^2+0.029^2) ∧ √(0.021^2+0.029^2) < 0.0359 := kor (by norm_num) (by norm_num) (by norm_num)

/-- Relativna negotovost koncentracije iz prispevkov u(m)/m = 0,05/2,40 in u(q)/q = 0,05/√3.
pomozno -/
theorem n1_rel : √((0.05 / 2.40) ^ 2 + (0.05 / √3) ^ 2) = √((0.05 / 2.40) ^ 2 + 0.05 ^ 2 / 3) := by rw [div_pow 0.05 (√3), Real.sq_sqrt (by norm_num)]

/-- u(c)/c, u(c) in U z natančnimi prispevki in z zaokroženimi vrednostmi lekcije.
trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#n1-uc
besedilo: »$u(c)/c = \sqrt{0{,}021^2 + 0{,}029^2} \approx 0{,}036$, zato $u(c) = 0{,}036 \cdot 2{,}50 = 0{,}09\,\mathrm{mg/m^3}$ in $U = 2 \cdot 0{,}09 = 0{,}18\,\mathrm{mg/m^3}$.« -/
theorem n1_uc {r : ℝ} (hr : r = √((0.05 / 2.40) ^ 2 + (0.05 / √3) ^ 2)) : |r - 0.036| < 0.0005 ∧ |√(0.021 ^ 2 + 0.029 ^ 2) - 0.036| < 0.0005 ∧ |r * 2.50 - 0.09| < 0.005 ∧ (0.036 * 2.50 : ℝ) = 0.09 ∧
    |2 * (r * 2.50) - 0.18| < 0.005 ∧ (2 * 0.09 : ℝ) = 0.18 := by
  rw [n1_rel] at hr
  subst hr
  refine ⟨?_, ?_, ?_, by norm_num, ?_, by norm_num⟩ <;> rw [abs_lt] <;> constructor <;> linarith [kc.1, kc.2, kh.1, kh.2]
example := n1_uc rfl

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#n1-meja
besedilo: »Rezultat $(2{,}50 \pm 0{,}18)\,\mathrm{mg/m^3}$, $k = 2$. Interval sega do $2{,}68\,\mathrm{mg/m^3}$, kar je pod $3{,}0\,\mathrm{mg/m^3}$, zato je mejna vrednost zanesljivo upoštevana.« -/
theorem n1_meja {r : ℝ} (hr : r = √((0.05 / 2.40) ^ 2 + (0.05 / √3) ^ 2)) : |2 * (r * 2.50) - 0.18| < 0.005 ∧ (2.50 + 0.18 : ℝ) = 2.68 ∧ (2.68 : ℝ) < 3.0 ∧ 2.50 + 2 * (r * 2.50) < 3.0 := by
  have h := (n1_uc hr).2.2.2.2.1
  exact ⟨h, by norm_num, by norm_num, by linarith [(abs_lt.1 h).2]⟩
example := n1_meja rfl

/-- Meji za koren.
pomozno -/
theorem kr : 0.01381 < √(0.025^2-(0.05/2.40)^2) ∧ √(0.025^2-(0.05/2.40)^2) < 0.01382 := kor (by norm_num) (by norm_num) (by norm_num)

/-- Meji za koren.
pomozno -/
theorem ks : 0.01356 < √(0.025^2-0.021^2) ∧ √(0.025^2-0.021^2) < 0.01357 := kor (by norm_num) (by norm_num) (by norm_num)

/-- Pogoj 2u(c)/c ≤ 0,05 za relativno negotovost pretoka r ≥ 0. Z zaokroženim 0,021 je meja 0,0136, z natančnim u(m)/m = 0,05/2,40 pa 0,0138.
trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#n1-pogoj
besedilo: »Za (c): $U/c \le 0{,}05$ pomeni $u(c)/c \le 0{,}025$, torej $u(q)/q \le \sqrt{0{,}025^2 - 0{,}021^2} \approx 0{,}0136$.« -/
theorem n1_pogoj {r : ℝ} (hr : 0 ≤ r) : (2 * √(0.021 ^ 2 + r ^ 2) ≤ 0.05 ↔ √(0.021 ^ 2 + r ^ 2) ≤ 0.025) ∧ (√(0.021 ^ 2 + r ^ 2) ≤ 0.025 ↔ r ≤ √(0.025 ^ 2 - 0.021 ^ 2)) ∧
    |√(0.025 ^ 2 - 0.021 ^ 2) - 0.0136| < 0.00005 ∧ (√((0.05 / 2.40) ^ 2 + r ^ 2) ≤ 0.025 ↔ r ≤ √(0.025 ^ 2 - (0.05 / 2.40) ^ 2)) ∧ |√(0.025 ^ 2 - (0.05 / 2.40) ^ 2) - 0.0138| < 0.00005 := by
  refine ⟨by constructor <;> intro h <;> linarith, ?_, by rw [abs_lt]; constructor <;> linarith [ks.1, ks.2], ?_, by rw [abs_lt]; constructor <;> linarith [kr.1, kr.2]⟩
  · rw [Real.sqrt_le_left (by norm_num), Real.le_sqrt hr (by norm_num)]; constructor <;> intro h <;> linarith
  · rw [Real.sqrt_le_left (by norm_num), Real.le_sqrt hr (by norm_num)]; constructor <;> intro h <;> linarith
example := n1_pogoj (r := 0.01) (by norm_num)

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#n1-toleranca
besedilo: »Pri pravokotni porazdelitvi je $p = \sqrt{3} \cdot 0{,}0136 \approx 0{,}024$.« -/
theorem n1_toleranca {p r : ℝ} (h : r = p / √3) : p = √3 * r ∧ |√3 * 0.0136 - 0.024| < 0.0005 ∧ |√3 * √(0.025 ^ 2 - (0.05 / 2.40) ^ 2) - 0.024| < 0.0005 := by
  have q : √(3 : ℝ) ≠ 0 := by linarith [k3.1] |> fun h : 0 < √(3 : ℝ) => h.ne'
  refine ⟨by rw [h]; field_simp, by rw [abs_lt]; constructor <;> linarith [k3.1, k3.2], ?_⟩
  rw [abs_lt]; constructor <;> nlinarith [k3.1, k3.2, kr.1, kr.2]
example := n1_toleranca (p := 1) rfl

/-- Koncentracija z U je pod 3,0; največja toleranca p pretoka, pri kateri relativna razširjena negotovost ne preseže 5 %, je √3·√(0,025² − (0,05/2,40)²) ≈ 2,4 %.
trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#n1-odgovor
besedilo: »Odgovor: koncentracija je $(2{,}50 \pm 0{,}18)\,\mathrm{mg/m^3}$ in je zanesljivo pod mejo; za relativno $U$ do $5\,\%$ bi potrebovali črpalko s toleranco pretoka največ približno $\pm 2{,}4\,\%$.« -/
theorem n1_odgovor {r : ℝ} (hr : r = √((0.05 / 2.40) ^ 2 + (0.05 / √3) ^ 2)) : |2 * (r * 2.50) - 0.18| < 0.005 ∧ 2.50 + 2 * (r * 2.50) < 3.0 ∧
    IsGreatest {p : ℝ | 0 ≤ p ∧ 2 * √((0.05 / 2.40) ^ 2 + (p / √3) ^ 2) ≤ 5 / 100} (√3 * √(0.025 ^ 2 - (0.05 / 2.40) ^ 2)) ∧ |√3 * √(0.025 ^ 2 - (0.05 / 2.40) ^ 2) * 100 - 2.4| < 0.05 := by
  have q : 0 < √(3 : ℝ) := by linarith [k3.1]
  have z : 0 < √(0.025 ^ 2 - (0.05 / 2.40) ^ 2) := by linarith [kr.1]
  refine ⟨(n1_meja hr).1, (n1_meja hr).2.2.2, ⟨⟨by positivity, ?_⟩, ?_⟩, ?_⟩
  · rw [mul_div_cancel_left₀ _ q.ne']
    have := ((n1_pogoj z.le).2.2.2.1).2 le_rfl; linarith
  · rintro p ⟨h0, h⟩
    have := ((n1_pogoj (r := p / √3) (by positivity)).2.2.2.1).1 (by linarith)
    rw [div_le_iff₀ q] at this; linarith
  · rw [abs_lt]; constructor <;> nlinarith [k3.1, k3.2, kr.1, kr.2]
example := n1_odgovor rfl

/-! ## Naloga 2 -/

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#n2-izrek
besedilo: »Izrek: naj bodo $X_1, \dots, X_n$ neodvisne z enakim pričakovanjem $\mu$ in disperzijo $\sigma^2$; potem je $E(\bar{X}) = \mu$ in standardni odmik $\bar{X}$ je $\sigma/\sqrt{n}$.« -/
theorem n2_izrek {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {n : ℕ} (hn : 0 < n) {X : Fin n → Ω → ℝ} (hi : iIndepFun X P)
    (h2 : ∀ i, MemLp (X i) 2 P) {μ σ : ℝ} (hσ : 0 ≤ σ) (hE : ∀ i, ∫ ω, X i ω ∂P = μ) (hD : ∀ i, Var[X i; P] = σ ^ 2) : ∫ ω, pov (fun i => X i ω) ∂P = μ ∧
    √Var[fun ω => pov (fun i => X i ω); P] = σ / √n := negotovost_povprecja hn hi h2 hσ hE hD
example := n2_izrek (n := 3) (by norm_num) ((vP 3).neodvisne) ((vP 3).kvadrat) zero_le_one ((vP 3).pricakovana) (vP_D 3)

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#n2-dokaz
besedilo: »Dokaz: $E(\bar{X}) = \frac{1}{n} \sum E(X_i) = \mu$ zaradi linearnosti. Zaradi neodvisnosti je $D\big(\sum X_i\big) = n\sigma^2$, zato $D(\bar{X}) = n\sigma^2/n^2 = \sigma^2/n$.« -/
theorem n2_dokaz {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {n : ℕ} (hn : 0 < n) {X : Fin n → Ω → ℝ} (hi : iIndepFun X P)
    (h2 : ∀ i, MemLp (X i) 2 P) {μ σ : ℝ} (hσ : 0 ≤ σ) (hE : ∀ i, ∫ ω, X i ω ∂P = μ) (hD : ∀ i, Var[X i; P] = σ ^ 2) :
    (∫ ω, pov (fun i => X i ω) ∂P = 1 / n * ∑ i, ∫ ω, X i ω ∂P ∧ 1 / n * ∑ i, ∫ ω, X i ω ∂P = μ) ∧ Var[fun ω => ∑ i, X i ω; P] = n * σ ^ 2 ∧
    Var[fun ω => pov (fun i => X i ω); P] = n * σ ^ 2 / n ^ 2 ∧ n * σ ^ 2 / (n : ℝ) ^ 2 = σ ^ 2 / n := by
  have h0 : (n : ℝ) ≠ 0 := by positivity
  exact ⟨(dokaz_povprecja hn hi h2 hσ hE hD).1, (D_vsota hi h2 hD).1, (D_vsota hi h2 hD).2, by field_simp⟩
example := n2_dokaz (n := 3) (by norm_num) ((vP 3).neodvisne) ((vP 3).kvadrat) zero_le_one ((vP 3).pricakovana) (vP_D 3)

/-- Pri stalnem s gre s/√n proti 0.
trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#n2-limita
besedilo: »Z večanjem $n$ gre $u_A = s/\sqrt{n}$ proti 0« -/
theorem n2_limita (s : ℝ) : Tendsto (fun n : ℕ => s / √n) atTop (𝓝 0) := tendsto_const_nhds.div_atTop (Real.tendsto_sqrt_atTop.comp tendsto_natCast_atTop_atTop)

/-- Meji za koren.
pomozno -/
theorem kb : 0.7203 < √(0.17^2+0.70^2) ∧ √(0.17^2+0.70^2) < 0.7204 := kor (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem spodaj (s : ℝ) (n : ℕ) : √(0.17 ^ 2 + 0.70 ^ 2) ≤ kom s n 0.3 0.70 := by
  rw [kom_eq]; refine Real.sqrt_le_sqrt ?_
  have : 0 ≤ s ^ 2 / (n : ℝ) := by positivity
  norm_num; linarith

/-- Za vsak s in vsako število ponovitev n: prispevka tipa B dasta spodnjo mejo.
trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#n2-meja
besedilo: »Prispevka tipa B (kalibrator in merilnik) sta od $n$ neodvisna: $u_c \ge \sqrt{0{,}17^2 + 0{,}70^2} \approx 0{,}72\,\mathrm{dB}$, torej $U \ge 2 \cdot 0{,}72 = 1{,}44\,\mathrm{dB}$.« -/
theorem n2_meja (s : ℝ) (n : ℕ) : √(0.17 ^ 2 + 0.70 ^ 2) ≤ kom s n 0.3 0.70 ∧ |√(0.17 ^ 2 + 0.70 ^ 2) - 0.72| < 0.005 ∧ (2 * 0.72 : ℝ) = 1.44 ∧ 1.44 ≤ 2 * kom s n 0.3 0.70 := by
  have h := spodaj s n
  exact ⟨h, by rw [abs_lt]; constructor <;> linarith [kb.1, kb.2], by norm_num, by linarith [kb.1]⟩

/-- Naključni del s/√n gre proti 0, razširjena negotovost pa je pri vsakem n vsaj 1,4; manjša negotovost merilnika ali kalibratorja jo zmanjša.
trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#n2-odgovor
besedilo: »Ponavljanje zmanjša le naključni del; negotovost ostane vsaj približno $1{,}4\,\mathrm{dB}$, zmanjšamo jo le z natančnejšim merilnikom in kalibratorjem.« -/
theorem n2_odgovor (s : ℝ) : Tendsto (fun n : ℕ => s / √n) atTop (𝓝 0) ∧ (∀ n : ℕ, 1.4 ≤ 2 * kom s n 0.3 0.70) ∧
    (∀ (n : ℕ) (a u u' : ℝ), 0 ≤ u' → u' < u → kom s n a u' < kom s n a u) ∧ ∀ (n : ℕ) (a a' u : ℝ), 0 ≤ a' → a' < a → kom s n a' u < kom s n a u := by
  refine ⟨n2_limita s, fun n => by linarith [(n2_meja s n).2.2.2], fun n a u u' h0 h => ?_, fun n a a' u h0 h => ?_⟩
  · rw [kom_eq, kom_eq]; refine Real.sqrt_lt_sqrt (by positivity) ?_
    have := pow_lt_pow_left₀ h h0 two_ne_zero; linarith
  · rw [kom_eq, kom_eq]; refine Real.sqrt_lt_sqrt (by positivity) ?_
    have := pow_lt_pow_left₀ h h0 two_ne_zero; linarith
example := (n2_odgovor 0.8).2.2.1 6 0.3 0.7 0.4 (by norm_num) (by norm_num)

/-! ## Naloga 3: razlika dveh ravni z istim merilnikom -/

/-- Model: L₁ = p₁ + δ + e₁ in L₂ = p₂ + δ + e₂ s skupnim zamikom δ = Z₀ ter neodvisnimi e₁ = Z₁, e₂ = Z₂. -/
structure Razlika {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (Z : Fin 3 → Ω → ℝ) (p₁ p₂ : ℝ) (L₁ L₂ : Ω → ℝ) : Prop where
  neodvisni : iIndepFun Z P
  kvadrat : ∀ i, MemLp (Z i) 2 P
  prva : ∀ ω, L₁ ω = p₁ + Z 0 ω + Z 1 ω
  druga : ∀ ω, L₂ ω = p₂ + Z 0 ω + Z 2 ω
  merilnik : √Var[Z 0; P] = 0.70
  a1 : √Var[Z 1; P] = 0.20
  a2 : √Var[Z 2; P] = 0.20

/-- pomozno -/
theorem raz_u : ∀ i : Fin 3, (0 : ℝ) ≤ (![0.70, 0.20, 0.20] : Fin 3 → ℝ) i := by intro i; fin_cases i <;> norm_num
/-- Priča za model.
pomozno -/
theorem raz_je : Razlika (mP 3) (fun i ω => (![0.70, 0.20, 0.20] : Fin 3 → ℝ) i * ω i) 92.3 84.1 (fun ω => 92.3 + (![0.70, 0.20, 0.20] : Fin 3 → ℝ) 0 * ω 0 + (![0.70, 0.20, 0.20] : Fin 3 → ℝ) 1 * ω 1)
    (fun ω => 84.1 + (![0.70, 0.20, 0.20] : Fin 3 → ℝ) 0 * ω 0 + (![0.70, 0.20, 0.20] : Fin 3 → ℝ) 2 * ω 2) :=
  ⟨(prisp _ raz_u).1, (prisp _ raz_u).2.1, fun _ => rfl, fun _ => rfl, (prisp _ raz_u).2.2 0, (prisp _ raz_u).2.2 1, (prisp _ raz_u).2.2 2⟩

/-- pomozno -/
theorem raz_D {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {Z : Fin 3 → Ω → ℝ} {p₁ p₂ : ℝ} {L₁ L₂ : Ω → ℝ} (h : Razlika P Z p₁ p₂ L₁ L₂) :
    √Var[fun ω => L₁ ω - L₂ ω; P] = √(0.20 ^ 2 + 0.20 ^ 2) := by
  have e : (fun ω => L₁ ω - L₂ ω) = fun ω => (p₁ - p₂) + ∑ i, (![0, 1, -1] : Fin 3 → ℝ) i * Z i ω := by
    funext ω; rw [h.prva, h.druga]; simp [Fin.sum_univ_three]; ring
  have m : MemLp (fun ω => ∑ i, (![0, 1, -1] : Fin 3 → ℝ) i * Z i ω) 2 P := memLp_finsetSum Finset.univ fun i _ => (h.kvadrat i).const_mul _
  have v : ∀ i, Var[Z i; P] = √Var[Z i; P] ^ 2 := fun i => (Real.sq_sqrt (variance_nonneg _ _)).symm
  rw [e, variance_const_add m.aestronglyMeasurable, D_lin h.neodvisni h.kvadrat, Fin.sum_univ_three, v 0, v 1, v 2, h.merilnik, h.a1, h.a2]
  simp

/-- Zamik se odšteje; prispevka istega merilnika imata r = 1 in koeficienta 1 in −1, zato člen −0,98 izniči 0,70² + 0,70².
trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#n3-razlika
besedilo: »Razlika: $\Delta L = L_1 - L_2 = (L_{1,\mathrm{prava}} - L_{2,\mathrm{prava}}) + e_1 - e_2$; zamik $\delta$ se odšteje. Z razširitvijo zakona za korelirane vhode: prispevka merilnika sta popolnoma korelirana ($r = 1$, $c_1 = 1$, $c_2 = -1$), zato člen $2 \cdot 1 \cdot (-1) \cdot 0{,}70 \cdot 0{,}70 = -0{,}98$ izniči $0{,}70^2 + 0{,}70^2$.« -/
theorem n3_razlika {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {Z : Fin 3 → Ω → ℝ} {p₁ p₂ : ℝ} {L₁ L₂ : Ω → ℝ} (h : Razlika P Z p₁ p₂ L₁ L₂) :
    (∀ ω, L₁ ω - L₂ ω = (p₁ - p₂) + Z 1 ω - Z 2 ω) ∧ cov[Z 0, Z 0; P] = 1 * 0.70 * 0.70 ∧ (2 * 1 * (-1) * 0.70 * 0.70 : ℝ) = -0.98 ∧ (0.70 ^ 2 + 0.70 ^ 2 + 2 * 1 * (-1) * 0.70 * 0.70 : ℝ) = 0 := by
  refine ⟨fun ω => by rw [h.prva, h.druga]; ring, ?_, by norm_num, by norm_num⟩
  rw [covariance_self (h.kvadrat 0).aestronglyMeasurable.aemeasurable, ← Real.sq_sqrt (variance_nonneg (Z 0) P), h.merilnik]; norm_num
example := n3_razlika raz_je

/-- Meji za koren.
pomozno -/
theorem kv : 0.2828 < √(0.20^2+0.20^2) ∧ √(0.20^2+0.20^2) < 0.2829 := kor (by norm_num) (by norm_num) (by norm_num)

/-- Meji za koren.
pomozno -/
theorem kw : 1.0295 < √(2*(0.20^2+0.70^2)) ∧ √(2*(0.20^2+0.70^2)) < 1.0296 := kor (by norm_num) (by norm_num) (by norm_num)

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#n3-negotovost
besedilo: »Ostane $u(\Delta L) = \sqrt{0{,}20^2 + 0{,}20^2} \approx 0{,}28\,\mathrm{dB}$ in $U = 2 \cdot 0{,}28 = 0{,}56 \approx 0{,}6\,\mathrm{dB}$.« -/
theorem n3_negotovost {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {Z : Fin 3 → Ω → ℝ} {p₁ p₂ : ℝ} {L₁ L₂ : Ω → ℝ} (h : Razlika P Z p₁ p₂ L₁ L₂) :
    √Var[fun ω => L₁ ω - L₂ ω; P] = √(0.20 ^ 2 + 0.20 ^ 2) ∧ |√(0.20 ^ 2 + 0.20 ^ 2) - 0.28| < 0.005 ∧ (2 * 0.28 : ℝ) = 0.56 ∧ |2 * √(0.20 ^ 2 + 0.20 ^ 2) - 0.6| < 0.05 ∧ |(0.56 : ℝ) - 0.6| < 0.05 := by
  refine ⟨raz_D h, ?_, by norm_num, ?_, by norm_num [abs_lt]⟩ <;> rw [abs_lt] <;> constructor <;> linarith [kv.1, kv.2]
example := n3_negotovost raz_je

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#n3-delta
besedilo: »$\Delta L = 92{,}3 - 84{,}1 = 8{,}2\,\mathrm{dB}$.« -/
theorem n3_delta : (92.3 - 84.1 : ℝ) = 8.2 := by norm_num

/-- Formula, ki bi veljala za neodvisna vhoda, da ≈ 1,03 in U ≈ 2,1; pri skupnem zamiku to ni negotovost razlike.
trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#n3-napacna
besedilo: »Predlagana formula da $\sqrt{2\,(0{,}20^2 + 0{,}70^2)} \approx 1{,}03\,\mathrm{dB}$ in $U \approx 2{,}1\,\mathrm{dB}$, kar je napačno, ker vhoda nista neodvisna.« -/
theorem n3_napacna {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {Z : Fin 3 → Ω → ℝ} {p₁ p₂ : ℝ} {L₁ L₂ : Ω → ℝ} (h : Razlika P Z p₁ p₂ L₁ L₂) :
    |√(2 * (0.20 ^ 2 + 0.70 ^ 2)) - 1.03| < 0.005 ∧ |2 * √(2 * (0.20 ^ 2 + 0.70 ^ 2)) - 2.1| < 0.05 ∧ √Var[fun ω => L₁ ω - L₂ ω; P] ≠ √(2 * (0.20 ^ 2 + 0.70 ^ 2)) := by
  refine ⟨by rw [abs_lt]; constructor <;> linarith [kw.1, kw.2], by rw [abs_lt]; constructor <;> linarith [kw.1, kw.2], ?_⟩
  rw [raz_D h]; intro e; linarith [kv.2, kw.1]
example := n3_napacna raz_je

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#n3-odgovor
besedilo: »zapora zniža hrup za $(8{,}2 \pm 0{,}6)\,\mathrm{dB}$, $k = 2$« -/
theorem n3_odgovor {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {Z : Fin 3 → Ω → ℝ} {p₁ p₂ : ℝ} {L₁ L₂ : Ω → ℝ} (h : Razlika P Z p₁ p₂ L₁ L₂) :
    (92.3 - 84.1 : ℝ) = 8.2 ∧ |2 * √Var[fun ω => L₁ ω - L₂ ω; P] - 0.6| < 0.05 := ⟨by norm_num, by rw [raz_D h]; exact (n3_negotovost h).2.2.2.1⟩
example := n3_odgovor raz_je

/-! ## Preveri se -/

/-- pomozno -/
theorem k9 : √(9 : ℝ) = 3 := by rw [show (9 : ℝ) = 3 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#kviz-ua
besedilo: »$u_A = \dfrac{s}{\sqrt{n}} = \dfrac{0{,}6}{3} = 0{,}2\,\mathrm{mg/m^3}$.« -/
theorem kviz_ua {s : ℝ} (hs : s = 0.6) : s / √9 = 0.6 / 3 ∧ (0.6 / 3 : ℝ) = 0.2 := by rw [hs, k9]; norm_num
example := kviz_ua rfl

/-- Deljenje z n = 9 da 0,6/9 ≈ 0,067, kar ni 0,6/√9 = 0,2.
trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#kviz-n
besedilo: »Delil si z $n = 9$ namesto s $\sqrt{n} = 3$.« -/
theorem kviz_n : √9 = (3 : ℝ) ∧ |(0.6 / 9 : ℝ) - 0.067| < 0.0005 ∧ (0.6 / 9 : ℝ) ≠ 0.6 / √9 := by rw [k9]; norm_num [abs_lt]

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#kviz-16
besedilo: »$\sqrt{16}/\sqrt{4} = 2$, zato je $u_A$ pol manjša« -/
theorem kviz_16 (s : ℝ) : √16 / √4 = (2 : ℝ) ∧ s / √16 = 1 / 2 * (s / √4) := by
  have h : √(16 : ℝ) = 4 := by rw [show (16 : ℝ) = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  rw [h, k4]; exact ⟨by norm_num, by ring⟩

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#kviz-kvadrati
besedilo: »Prispevke seštejemo v kvadratih: $u_c = \sqrt{0{,}3^2 + 0{,}4^2} = 0{,}5\,\mathrm{dB}$, nato $U = 1{,}0\,\mathrm{dB}$.« -/
theorem kviz_kvadrati : √(0.3 ^ 2 + 0.4 ^ 2) = (0.5 : ℝ) ∧ 2 * √(0.3 ^ 2 + 0.4 ^ 2) = (1.0 : ℝ) ∧ (0.3 + 0.4 : ℝ) ≠ √(0.3 ^ 2 + 0.4 ^ 2) := by
  rw [show (0.3 ^ 2 + 0.4 ^ 2 : ℝ) = 0.5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]; norm_num

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#kviz-pod-mejo
besedilo: »Povprečje je pod mejo, a interval sega do $5{,}4\,\mathrm{mg/m^3}$, torej čez mejo.« -/
theorem kviz_pod_mejo : (4.6 : ℝ) < 5 ∧ (4.6 + 0.8 : ℝ) = 5.4 ∧ (5 : ℝ) < 5.4 := by norm_num

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#kviz-nad-mejo
besedilo: »Interval sega tudi pod mejo (od $3{,}8$)« -/
theorem kviz_nad_mejo : (4.6 - 0.8 : ℝ) = 3.8 ∧ (3.8 : ℝ) < 5 := by norm_num

/-- trditev: UNI-ULFKKT-WMERDEL/merilna-negotovost#kviz-interval
besedilo: »Interval $3{,}8$ do $5{,}4\,\mathrm{mg/m^3}$ vsebuje mejno vrednost« -/
theorem kviz_interval : Icc (4.6 - 0.8 : ℝ) (4.6 + 0.8) = Icc 3.8 5.4 ∧ (5 : ℝ) ∈ Icc (4.6 - 0.8 : ℝ) (4.6 + 0.8) := by norm_num

end Evklid.Lekcije.UNI_ULFKKT_WMERDEL.MerilnaNegotovost
