/-
vir: content/lessons/UNI-ULBF-ASTAT/analiza-variance.md
sha256: cc06292117f96f6faf53349f55842c69b7a72c140c27feb1ca6ce4ebb9f93af2
Model: podatki so `y : (i : Fin k) → Fin (n i) → ℝ` (k skupin, i-ta ima n i meritev), `pov` je povprečje n števil, `SK` vsota kvadratov
odklonov od povprečja, `skupno` povprečje vseh meritev, `SSB`, `SSW`, `SST` vsote kvadratov po definicijah iz lekcije, `MSB`, `MSW`, `Fst`
srednja kvadrata in statistika F, `eta2` delež η². Verjetnostni model je Y_ij = μ_i + ε_ij, kjer je `Odkloni P ε v` družina neodvisnih
slučajnih spremenljivk s končnim drugim momentom, pričakovano vrednostjo 0 in varianco v (= σ²); E(T) = ∫ T dP. `gF d₁ d₂` je gostota
Fisherjeve porazdelitve F(d₁, d₂), `rep d₁ d₂ x` njen desni rep P(F ≥ x). p-vrednosti in kritične vrednosti za d₁ = 2 so dokazane iz gostote,
kvantili F(3, 20), t in q so podatki iz tabel (kot v lekciji). Enote so izpuščene. Približki imajo mejo polovice zadnjega mesta.
Ni v Leanu: zgodbe, risbi, simulacija, navodila za preverjanje predpostavk in uporaba v stroki; ocena 0,44 za sedem skupin; izrek, da ima
F ob H₀ Fisherjevo porazdelitev, in razlaga s hi-kvadrat (Cochranov izrek); družinska napaka Tukeyjevega testa in kvantili q, t ter F(3, 20);
razsežnosti podprostorov in povezava z regresijo; centralni limitni izrek. Neodvisnost povprečij je dokazana po parih (toliko rabi izpeljava).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULBF_ASTAT.AnalizaVariance

open MeasureTheory ProbabilityTheory Set Filter Topology

/-- Povprečje n števil. -/
noncomputable def pov {n : ℕ} (x : Fin n → ℝ) : ℝ := (∑ j, x j) / n

/-- Vsota kvadratov odklonov od povprečja. -/
noncomputable def SK {n : ℕ} (x : Fin n → ℝ) : ℝ := ∑ j, (x j - pov x) ^ 2

/-- Vzorčna varianca s². -/
noncomputable def s2 {n : ℕ} (x : Fin n → ℝ) : ℝ := 1 / ((n : ℝ) - 1) * ∑ j, (x j - pov x) ^ 2

/-- Število vseh meritev N. -/
def vseh {k : ℕ} (n : Fin k → ℕ) : ℕ := ∑ i, n i

/-- Povprečje vseh meritev. -/
noncomputable def skupno {k : ℕ} {n : Fin k → ℕ} (y : (i : Fin k) → Fin (n i) → ℝ) : ℝ := (∑ i, ∑ j, y i j) / vseh n

/-- Vsota kvadratov med skupinami. -/
noncomputable def SSB {k : ℕ} {n : Fin k → ℕ} (y : (i : Fin k) → Fin (n i) → ℝ) : ℝ := ∑ i, n i * (pov (y i) - skupno y) ^ 2

/-- Vsota kvadratov znotraj skupin. -/
noncomputable def SSW {k : ℕ} {n : Fin k → ℕ} (y : (i : Fin k) → Fin (n i) → ℝ) : ℝ := ∑ i, ∑ j, (y i j - pov (y i)) ^ 2

/-- Skupna vsota kvadratov. -/
noncomputable def SST {k : ℕ} {n : Fin k → ℕ} (y : (i : Fin k) → Fin (n i) → ℝ) : ℝ := ∑ i, ∑ j, (y i j - skupno y) ^ 2

/-- Srednji kvadrat med skupinami. -/
noncomputable def MSB {k : ℕ} {n : Fin k → ℕ} (y : (i : Fin k) → Fin (n i) → ℝ) : ℝ := SSB y / (k - 1)

/-- Srednji kvadrat znotraj skupin. -/
noncomputable def MSW {k : ℕ} {n : Fin k → ℕ} (y : (i : Fin k) → Fin (n i) → ℝ) : ℝ := SSW y / (vseh n - k)

/-- Testna statistika F. -/
noncomputable def Fst {k : ℕ} {n : Fin k → ℕ} (y : (i : Fin k) → Fin (n i) → ℝ) : ℝ := MSB y / MSW y

/-- Velikost učinka η². -/
noncomputable def eta2 {k : ℕ} {n : Fin k → ℕ} (y : (i : Fin k) → Fin (n i) → ℝ) : ℝ := SSB y / SST y

/-- Statistika t za par skupin iz razlike povprečij d, MS_W in velikosti skupin. -/
noncomputable def tst (d ms a b : ℝ) : ℝ := d / √(ms * (1 / a + 1 / b))

/-- Najmanjša značilna razlika po Tukeyju. -/
noncomputable def HSD (q ms n : ℝ) : ℝ := q * √(ms / n)

/-! ## Orodja -/

/-- |a − b| < c iz mej.
pomozno -/
theorem meja {a b c : ℝ} (h₁ : b - c < a) (h₂ : a < b + c) : |a - b| < c := abs_lt.2 ⟨by linarith, by linarith⟩

/-- Meje za q·√x iz kvadratov.
pomozno -/
theorem koren {q x a b : ℝ} (hq : 0 < q) (ha : 0 ≤ a) (hb : 0 < b) (h₁ : a ^ 2 < x * q ^ 2) (h₂ : x * q ^ 2 < b ^ 2) :
    a < q * √x ∧ q * √x < b := by
  have hx : 0 < x := by
    by_contra h
    nlinarith [sq_nonneg a, sq_nonneg q, mul_nonneg (neg_nonneg.2 (not_lt.1 h)) (sq_nonneg q)]
  have e : (q * √x) ^ 2 = x * q ^ 2 := by rw [mul_pow, Real.sq_sqrt hx.le]; ring
  have p : 0 < q * √x := by positivity
  exact ⟨by nlinarith [e], by nlinarith [e]⟩

/-- Meje za d/√x iz kvadratov.
pomozno -/
theorem kolicnik {d x a b : ℝ} (hx : 0 < x) (hd : 0 < d) (hb : 0 < b) (h₁ : a ^ 2 * x < d ^ 2) (h₂ : d ^ 2 < b ^ 2 * x) :
    a < d / √x ∧ d / √x < b := by
  have p : 0 < √x := Real.sqrt_pos.2 hx
  have e : √x ^ 2 = x := Real.sq_sqrt hx.le
  constructor
  · rw [lt_div_iff₀ p]; exact lt_of_pow_lt_pow_left₀ 2 hd.le (by rw [mul_pow, e]; exact h₁)
  · rw [div_lt_iff₀ p]; exact lt_of_pow_lt_pow_left₀ 2 (by positivity) (by rw [mul_pow, e]; exact h₂)

/-- Vsota je n-krat povprečje (tudi za n = 0).
pomozno -/
theorem vs_pov {n : ℕ} (x : Fin n → ℝ) : ∑ j, x j = n * pov x := by
  rcases Nat.eq_zero_or_pos n with h | h
  · subst h; simp
  · have : (n : ℝ) ≠ 0 := by positivity
    rw [pov]; field_simp

/-- Vsota odklonov od lastnega povprečja je nič.
pomozno -/
theorem odk0 {n : ℕ} (x : Fin n → ℝ) : ∑ j, (x j - pov x) = 0 := by
  rw [Finset.sum_sub_distrib, vs_pov]; simp

/-- Vsota kvadratov odklonov z množenjem.
pomozno -/
theorem SK_eq {n : ℕ} (x : Fin n → ℝ) : SK x = ∑ j, x j ^ 2 - n * pov x ^ 2 := by
  have : SK x = ∑ j, (x j ^ 2 - 2 * pov x * x j + pov x ^ 2) := Finset.sum_congr rfl fun j _ => by ring
  rw [this, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, vs_pov x]
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]; ring

/-- Vsota vseh je N-krat skupno povprečje.
pomozno -/
theorem vs_skupno {k : ℕ} {n : Fin k → ℕ} (y : (i : Fin k) → Fin (n i) → ℝ) : ∑ i, ∑ j, y i j = vseh n * skupno y := by
  rcases Nat.eq_zero_or_pos (vseh n) with h | h
  · have h' : ∀ i, n i = 0 := fun i => (Finset.sum_eq_zero_iff.1 h) i (Finset.mem_univ i)
    rw [h]; simp only [Nat.cast_zero, zero_mul]
    refine Finset.sum_eq_zero fun i _ => ?_
    have : IsEmpty (Fin (n i)) := by rw [h' i]; infer_instance
    simp
  · have : (vseh n : ℝ) ≠ 0 := by positivity
    rw [skupno]; field_simp

/-- Σ nᵢ ȳᵢ = N ȳ.
pomozno -/
theorem vs_n {k : ℕ} {n : Fin k → ℕ} (y : (i : Fin k) → Fin (n i) → ℝ) : ∑ i, n i * pov (y i) = vseh n * skupno y := by
  rw [← vs_skupno]; exact Finset.sum_congr rfl fun i _ => (vs_pov _).symm

/-- N kot realno število.
pomozno -/
theorem vseh_r {k : ℕ} (n : Fin k → ℕ) : (vseh n : ℝ) = ∑ i, (n i : ℝ) := by rw [vseh]; push_cast; rfl

/-- SS_B z množenjem.
pomozno -/
theorem SSB_eq {k : ℕ} {n : Fin k → ℕ} (y : (i : Fin k) → Fin (n i) → ℝ) : SSB y = ∑ i, n i * pov (y i) ^ 2 - vseh n * skupno y ^ 2 := by
  have : SSB y = ∑ i, (n i * pov (y i) ^ 2 - 2 * skupno y * (n i * pov (y i)) + n i * skupno y ^ 2) := Finset.sum_congr rfl fun j _ => by ring
  rw [this, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, vs_n, ← Finset.sum_mul, ← vseh_r]; ring

/-- SS_W je vsota po skupinah.
pomozno -/
theorem SSW_SK {k : ℕ} {n : Fin k → ℕ} (y : (i : Fin k) → Fin (n i) → ℝ) : SSW y = ∑ i, SK (y i) := by simp only [SSW, SK]

/-- Pri enako velikih skupinah je skupno povprečje povprečje povprečij.
pomozno -/
theorem skupno_enake {k m : ℕ} (hm : 0 < m) (y : (i : Fin k) → Fin ((fun _ => m) i) → ℝ) : skupno y = pov fun i => pov (y i) := by
  have h0 : (m : ℝ) ≠ 0 := by positivity
  have h : ∑ i, ∑ j, y i j = m * ∑ i, pov (y i) := by rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => vs_pov _
  have hv : (vseh (fun _ : Fin k => m) : ℝ) = k * m := by simp [vseh]
  rw [skupno, h, hv, pov]
  rcases Nat.eq_zero_or_pos k with hk | hk
  · subst hk; simp
  · have : (k : ℝ) ≠ 0 := by positivity
    field_simp

/-- SS_B pri enako velikih skupinah.
pomozno -/
theorem SSB_enake {k m : ℕ} (hm : 0 < m) (y : (i : Fin k) → Fin ((fun _ => m) i) → ℝ) : SSB y = m * SK fun i => pov (y i) := by
  rw [SSB, skupno_enake hm, SK, Finset.mul_sum]

/-! ## Uvod in podatki -/

/-- Neodvisni dogodki: verjetnost vsaj enega.
pomozno -/
theorem vsaj_eden {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {m : ℕ} {A : Fin m → Set Ω} (hA : ∀ l, MeasurableSet (A l)) (h : iIndepSet A P) {p : ℝ}
    (hp : ∀ l, P.real (A l) = p) : P.real (⋃ l, A l) = 1 - (1 - p) ^ m := by
  have := h.isProbabilityMeasure
  have e : P.real (⋂ l, (A l)ᶜ) = ∏ l, P.real (A l)ᶜ := by
    rw [iIndepSet_iff_iIndep] at h
    have := h.meas_iInter (s := fun l => (A l)ᶜ) fun l => MeasurableSet.compl (MeasurableSpace.measurableSet_generateFrom rfl)
    simp only [measureReal_def, this, ENNReal.toReal_prod]
  rw [← compl_iUnion, measureReal_compl (MeasurableSet.iUnion hA)] at e
  simp only [probReal_univ, measureReal_compl (hA _), hp, Finset.prod_const, Finset.card_univ, Fintype.card_fin] at e
  linarith

/-- 21 neodvisnih testov pri 5 %.
trditev: UNI-ULBF-ASTAT/analiza-variance#uganka
besedilo: »Parov pa je $\binom{7}{2} = 21$. Če bi bili testi neodvisni, bi bila verjetnost vsaj enega lažnega odkritja $1 - 0{,}95^{21} = 0{,}66$.« -/
theorem uganka : Nat.choose 7 2 = 21 ∧ (∀ {Ω : Type} [MeasurableSpace Ω] (P : Measure Ω) (A : Fin 21 → Set Ω), (∀ l, MeasurableSet (A l)) → iIndepSet A P →
    (∀ l, P.real (A l) = 0.05) → P.real (⋃ l, A l) = 1 - 0.95 ^ 21) ∧ |(1 - 0.95 ^ 21 : ℝ) - 0.66| < 0.005 := by
  refine ⟨by decide, fun P A hA h hp => ?_, by rw [abs_lt]; norm_num⟩
  rw [vsaj_eden hA h hp]; norm_num

/-- Mera m neodvisnih izidov na [0, 1], za zgled izpolnljivosti. -/
noncomputable def uP (m : ℕ) : Measure (Fin m → ℝ) := Measure.pi fun _ => volume.restrict (Icc (0 : ℝ) 1)
instance uP0 : IsProbabilityMeasure (volume.restrict (Icc (0 : ℝ) 1)) := ⟨by simp⟩
instance (m : ℕ) : IsProbabilityMeasure (uP m) := by unfold uP; infer_instance

/-- Priča: neodvisni dogodki z verjetnostjo 0,05.
pomozno -/
theorem uP_dog (m : ℕ) : iIndepSet (fun l : Fin m => {ω : Fin m → ℝ | ω l ∈ Icc (0 : ℝ) 0.05}) (uP m) ∧ ∀ l : Fin m, (uP m).real {ω | ω l ∈ Icc (0 : ℝ) 0.05} = 0.05 := by
  have hf : iIndepFun (fun (l : Fin m) (ω : Fin m → ℝ) => ω l) (uP m) := iIndepFun_pi (X := fun _ x => x) fun _ => aemeasurable_id
  constructor
  · have ms : ∀ l : Fin m, MeasurableSet {ω : Fin m → ℝ | ω l ∈ Icc (0 : ℝ) 0.05} := fun l => measurableSet_Icc.preimage (measurable_pi_apply l)
    rw [iIndepSet_iff_meas_biInter ms]
    exact fun s => hf.measure_inter_preimage_eq_mul s (sets := fun _ => Icc (0 : ℝ) 0.05) fun _ _ => measurableSet_Icc
  · intro l
    have hp : MeasurePreserving (fun ω : Fin m → ℝ => ω l) (uP m) (volume.restrict (Icc (0 : ℝ) 1)) := measurePreserving_eval (fun _ => _) l
    have := hp.measure_preimage (s := Icc (0 : ℝ) 0.05) measurableSet_Icc.nullMeasurableSet
    rw [Measure.restrict_apply measurableSet_Icc, inter_eq_left.2 (Icc_subset_Icc le_rfl (by norm_num)), Real.volume_Icc] at this
    rw [measureReal_def]
    change ((uP m) ((fun ω : Fin m → ℝ => ω l) ⁻¹' Icc 0 0.05)).toReal = _
    rw [this, ENNReal.toReal_ofReal (by norm_num)]; norm_num

example := uganka.2.1 (uP 21) (fun l => {ω | ω l ∈ Icc (0 : ℝ) 0.05}) (fun l => measurableSet_Icc.preimage (measurable_pi_apply l)) (uP_dog 21).1 (uP_dog 21).2

/-- Prodaja v 15 trgovinah (skupine A, B, C). -/
def trg : (i : Fin 3) → Fin ((fun _ => 5) i) → ℝ := ![![10, 12, 11, 13, 14], ![14, 15, 13, 17, 16], ![11, 13, 12, 15, 14]]

/-- Povprečja skupin trgovin.
trditev: UNI-ULBF-ASTAT/analiza-variance#trgovine-povprecja
besedilo: »| A | 10, 12, 11, 13, 14 | 12 | | B | 14, 15, 13, 17, 16 | 15 | | C | 11, 13, 12, 15, 14 | 13 |« -/
theorem trg_pov : pov (trg 0) = 12 ∧ pov (trg 1) = 15 ∧ pov (trg 2) = 13 := by
  refine ⟨?_, ?_, ?_⟩ <;> simp only [pov, trg, Fin.sum_univ_five] <;> norm_num [Matrix.cons_val_zero, Matrix.cons_val_one]

/-- Odkloni ε_ij: neodvisni, končen drugi moment, pričakovana vrednost 0, varianca v (= σ²). -/
structure Odkloni {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) {ι : Type*} (ε : ι → Ω → ℝ) (v : ℝ) : Prop where
  neodvisni : iIndepFun ε P
  kvadrat : ∀ i, MemLp (ε i) 2 P
  pricakovana : ∀ i, ∫ ω, ε i ω ∂P = 0
  varianca : ∀ i, Var[ε i; P] = v

/-- Meritev po modelu Y_ij = μ_i + ε_ij. -/
def Ym {Ω : Type*} {k : ℕ} {n : Fin k → ℕ} (μ : Fin k → ℝ) (ε : (Σ i, Fin (n i)) → Ω → ℝ) (i : Fin k) (j : Fin (n i)) (ω : Ω) : ℝ := μ i + ε ⟨i, j⟩ ω

/-- Mera neodvisnih standardnih normalnih odklonov, za zglede izpolnljivosti. -/
noncomputable def nP (ι : Type) [Fintype ι] : Measure (ι → ℝ) := Measure.pi fun _ => gaussianReal 0 1
instance (ι : Type) [Fintype ι] : IsProbabilityMeasure (nP ι) := by unfold nP; infer_instance

/-- Priča za odklone.
pomozno -/
theorem nP_odk (ι : Type) [Fintype ι] : Odkloni (nP ι) (fun i ω => ω i) 1 := by
  have hp : ∀ i : ι, MeasurePreserving (fun ω : ι → ℝ => ω i) (nP ι) (gaussianReal 0 1) := fun i => measurePreserving_eval (fun _ => gaussianReal 0 1) i
  refine ⟨iIndepFun_pi (X := fun _ x => x) fun _ => aemeasurable_id, fun i => ?_, fun i => ?_, fun i => ?_⟩
  · exact (memLp_id_gaussianReal' 2 (by norm_num)).comp_measurePreserving (hp i)
  · have := integral_map (hp i).measurable.aemeasurable (f := fun x : ℝ => x) (by rw [(hp i).map_eq]; fun_prop)
    rw [(hp i).map_eq, integral_id_gaussianReal] at this
    exact this.symm
  · have := (hp i).variance_fun_comp (f := fun x : ℝ => x) aemeasurable_id
    rw [variance_fun_id_gaussianReal] at this
    exact this

/-- Lastnosti meritve po modelu.
pomozno -/
theorem Ym_E {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {k : ℕ} {n : Fin k → ℕ} (μ : Fin k → ℝ) {ε : (Σ i, Fin (n i)) → Ω → ℝ} {v : ℝ}
    (h : Odkloni P ε v) (i : Fin k) (j : Fin (n i)) : MemLp (Ym μ ε i j) 2 P ∧ ∫ ω, Ym μ ε i j ω ∂P = μ i ∧ Var[Ym μ ε i j; P] = v := by
  refine ⟨(memLp_const (μ i)).add (h.kvadrat ⟨i, j⟩), ?_, ?_⟩
  · simp only [Ym]
    rw [integral_add (integrable_const _) ((h.kvadrat _).integrable one_le_two), h.pricakovana]; simp
  · exact (variance_const_add (h.kvadrat ⟨i, j⟩).aestronglyMeasurable (μ i)).trans (h.varianca _)

/-- Model enosmerne analize variance: μ_i je pričakovana vrednost meritev i-te skupine.
trditev: UNI-ULBF-ASTAT/analiza-variance#model
besedilo: »$$Y_{ij} = \mu_i + \varepsilon_{ij},$$ kjer je $\mu_i$ neznano pričakovano povprečje $i$-te skupine, $\varepsilon_{ij}$ pa slučajni odklon.« -/
theorem model {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {k : ℕ} {n : Fin k → ℕ} (μ : Fin k → ℝ) {ε : (Σ i, Fin (n i)) → Ω → ℝ} {σ : ℝ}
    (h : Odkloni P ε (σ ^ 2)) (i : Fin k) (j : Fin (n i)) : (∀ ω, Ym μ ε i j ω = μ i + ε ⟨i, j⟩ ω) ∧ ∫ ω, Ym μ ε i j ω ∂P = μ i ∧ Var[Ym μ ε i j; P] = σ ^ 2 :=
  ⟨fun _ => rfl, (Ym_E μ h i j).2⟩

example := model (k := 3) (n := fun _ => 5) (σ := 1) (fun i => i) (by rw [one_pow]; exact nP_odk _) 0 0

/-- H₁ je negacija H₀; dovolj je, da odstopa eno povprečje.
trditev: UNI-ULBF-ASTAT/analiza-variance#domnevi
besedilo: »- $H_0\colon \mu_1 = \mu_2 = \dots = \mu_k$ (faktor nima učinka na povprečje), - $H_1$: vsaj dve povprečji $\mu_i$ se razlikujeta.« -/
theorem domnevi {k : ℕ} (μ : Fin k → ℝ) : ¬(∀ i l, μ i = μ l) ↔ ∃ i l, μ i ≠ μ l := by push Not; rfl

/-- H₁ ne trdi, da so vsa povprečja različna.
trditev: UNI-ULBF-ASTAT/analiza-variance#eno-odstopa
besedilo: »ali $H_1$ trdi, da so vsa tri povprečja različna? Ne. Dovolj je, da eno odstopa.« -/
theorem eno_odstopa : ∃ μ : Fin 3 → ℝ, (∃ i l, μ i ≠ μ l) ∧ ¬∀ i l, i ≠ l → μ i ≠ μ l :=
  ⟨![0, 0, 1], ⟨0, 2, by simp⟩, fun h => h 0 1 (by decide) (by simp)⟩

/-! ## Razcep vsote kvadratov -/

/-- Razcep odklona.
trditev: UNI-ULBF-ASTAT/analiza-variance#razcep-odklona
besedilo: »$$y_{ij} - \bar y = (\bar y_i - \bar y) + (y_{ij} - \bar y_i).$$« -/
theorem razcep_odklona {k : ℕ} {n : Fin k → ℕ} (y : (i : Fin k) → Fin (n i) → ℝ) (i : Fin k) (j : Fin (n i)) :
    y i j - skupno y = (pov (y i) - skupno y) + (y i j - pov (y i)) := by ring

/-- Dokaz razcepa: kvadrat, mešani člen, notranja vsota.
trditev: UNI-ULBF-ASTAT/analiza-variance#razcep-dokaz
besedilo: »Mešani člen je $2\sum_i(\bar y_i - \bar y)\sum_j(y_{ij} - \bar y_i)$. Notranja vsota je v vsaki skupini nič, ker je vsota odklonov od lastnega povprečja vedno nič. Mešani člen zato izgine.« -/
theorem razcep_dokaz {k : ℕ} {n : Fin k → ℕ} (y : (i : Fin k) → Fin (n i) → ℝ) :
    SST y = SSB y + SSW y + 2 * ∑ i, (pov (y i) - skupno y) * ∑ j, (y i j - pov (y i)) ∧ (∀ i, ∑ j, (y i j - pov (y i)) = 0) ∧
    2 * ∑ i, (pov (y i) - skupno y) * ∑ j, (y i j - pov (y i)) = 0 := by
  refine ⟨?_, fun i => odk0 _, by simp only [odk0, mul_zero, Finset.sum_const_zero]⟩
  rw [SST, SSB, SSW, Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  have : ∀ j, (y i j - skupno y) ^ 2 = (pov (y i) - skupno y) ^ 2 + (y i j - pov (y i)) ^ 2 + 2 * (pov (y i) - skupno y) * (y i j - pov (y i)) := fun j => by ring
  simp_rw [this]
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib, ← Finset.mul_sum]
  simp; ring

/-- Izrek o razcepu vsote kvadratov, za poljubne podatke.
trditev: UNI-ULBF-ASTAT/analiza-variance#razcep
besedilo: »Za poljubne podatke, razdeljene v skupine, velja $\mathrm{SS}_T = \mathrm{SS}_B + \mathrm{SS}_W$.« -/
theorem razcep {k : ℕ} {n : Fin k → ℕ} (y : (i : Fin k) → Fin (n i) → ℝ) : SST y = SSB y + SSW y := by
  have h := razcep_dokaz y
  rw [h.1, h.2.2, add_zero]

/-- Vsote trgovin.
pomozno -/
theorem trg_v : skupno trg = 200 / 15 ∧ (∀ i, SK (trg i) = 10) ∧ SSW trg = 30 ∧ SSB trg = 70 / 3 ∧ SST trg = 160 / 3 := by
  have hs : skupno trg = 200 / 15 := by
    simp only [skupno, trg, vseh, Fin.sum_univ_three, Fin.sum_univ_five]; norm_num [Matrix.cons_val_zero, Matrix.cons_val_one]
  have hk : ∀ i, SK (trg i) = 10 := by
    intro i
    fin_cases i
    · change ∑ j, (trg 0 j - pov (trg 0)) ^ 2 = 10
      rw [trg_pov.1]; simp only [trg, Fin.sum_univ_five]; norm_num [Matrix.cons_val_zero, Matrix.cons_val_one]
    · change ∑ j, (trg 1 j - pov (trg 1)) ^ 2 = 10
      rw [trg_pov.2.1]; simp only [trg, Fin.sum_univ_five]; norm_num [Matrix.cons_val_zero, Matrix.cons_val_one]
    · change ∑ j, (trg 2 j - pov (trg 2)) ^ 2 = 10
      rw [trg_pov.2.2]; simp only [trg, Fin.sum_univ_five]; norm_num [Matrix.cons_val_zero, Matrix.cons_val_one]
  have hw : SSW trg = 30 := by rw [SSW_SK, Fin.sum_univ_three, hk, hk, hk]; norm_num
  have hb : SSB trg = 70 / 3 := by rw [SSB, Fin.sum_univ_three, hs, trg_pov.1, trg_pov.2.1, trg_pov.2.2]; norm_num
  exact ⟨hs, hk, hw, hb, by rw [razcep, hw, hb]; norm_num⟩

/-- Skupno povprečje in SS_W trgovin.
trditev: UNI-ULBF-ASTAT/analiza-variance#trgovine-ssw
besedilo: »Skupno povprečje trgovin je $\bar y = \frac{200}{15} = 13{,}33$. Vsaka skupina ima vsoto kvadratov odklonov $10$, zato je $\mathrm{SS}_W = 30$.« -/
theorem trg_ssw : skupno trg = 200 / 15 ∧ |(200 / 15 : ℝ) - 13.33| < 0.005 ∧ (∀ i, SK (trg i) = 10) ∧ SSW trg = 30 :=
  ⟨trg_v.1, by rw [abs_lt]; norm_num, trg_v.2.1, trg_v.2.2.1⟩

/-- SS_B trgovin.
trditev: UNI-ULBF-ASTAT/analiza-variance#trgovine-ssb
besedilo: »$$\mathrm{SS}_B = 5(1{,}778 + 2{,}778 + 0{,}111) = 23{,}33.$$« -/
theorem trg_ssb : SSB trg = 5 * ((12 - skupno trg) ^ 2 + (15 - skupno trg) ^ 2 + (13 - skupno trg) ^ 2) ∧ |(12 - skupno trg) ^ 2 - 1.778| < 0.0005 ∧
    |(15 - skupno trg) ^ 2 - 2.778| < 0.0005 ∧ |(13 - skupno trg) ^ 2 - 0.111| < 0.0005 ∧ |SSB trg - 23.33| < 0.005 := by
  rw [trg_v.1, trg_v.2.2.2.1]
  refine ⟨by norm_num, ?_, ?_, ?_, ?_⟩ <;> rw [abs_lt] <;> norm_num

/-- SS_T trgovin.
trditev: UNI-ULBF-ASTAT/analiza-variance#trgovine-sst
besedilo: »kolikšna je $\mathrm{SS}_T$? Seštejemo: $23{,}33 + 30 = 53{,}33$.« -/
theorem trg_sst : SST trg = SSB trg + SSW trg ∧ |SST trg - 53.33| < 0.005 := ⟨razcep _, by rw [trg_v.2.2.2.2, abs_lt]; norm_num⟩

/-! ## Srednja kvadrata in pričakovani vrednosti -/

/-- Prostostne stopnje se seštejejo; k povprečij veže ena zveza, prav tako odklone v vsaki skupini.
trditev: UNI-ULBF-ASTAT/analiza-variance#prostostne
besedilo: »Med skupinami jih je $k - 1$ (odkloni $k$ povprečij imajo eno zvezo), znotraj skupin $N - k$ (vsaka skupina izgubi eno zaradi svojega povprečja). Skupaj jih je $N - 1$.« -/
theorem prostostne {k : ℕ} {n : Fin k → ℕ} (y : (i : Fin k) → Fin (n i) → ℝ) : ∑ i, n i * (pov (y i) - skupno y) = 0 ∧ (∀ i, ∑ j, (y i j - pov (y i)) = 0) ∧
    ∑ i, ((n i : ℝ) - 1) = vseh n - k ∧ ((k : ℝ) - 1) + (vseh n - k) = vseh n - 1 := by
  refine ⟨?_, fun i => odk0 _, by rw [Finset.sum_sub_distrib, ← vseh_r]; simp, by ring⟩
  simp_rw [mul_sub]
  rw [Finset.sum_sub_distrib, vs_n, ← Finset.sum_mul, ← vseh_r, sub_self]

/-- Pričakovana vrednost vsote kvadratov odklonov po parih neodvisnih spremenljivk z enako varianco.
pomozno -/
theorem E_SK {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {m : ℕ} (hm : 0 < m) {X : Fin m → Ω → ℝ} {a : Fin m → ℝ} {v : ℝ}
    (hi : ∀ i l, i ≠ l → X i ⟂ᵢ[P] X l) (h2 : ∀ i, MemLp (X i) 2 P) (hE : ∀ i, ∫ ω, X i ω ∂P = a i) (hV : ∀ i, Var[X i; P] = v) :
    Integrable (fun ω => SK fun i => X i ω) P ∧ ∫ ω, SK (fun i => X i ω) ∂P = (m - 1) * v + SK a := by
  have h0 : (m : ℝ) ≠ 0 := by positivity
  have e : ∀ ω, SK (fun i => X i ω) = ∑ i, X i ω ^ 2 - 1 / (m : ℝ) * (∑ i, X i) ω ^ 2 := fun ω => by
    rw [SK_eq, pov, Finset.sum_apply]; field_simp
  have hS : MemLp (∑ i, X i) 2 P := memLp_finsetSum' _ fun i _ => h2 i
  have kv : ∀ {T : Ω → ℝ}, MemLp T 2 P → ∫ ω, T ω ^ 2 ∂P = Var[T; P] + (∫ ω, T ω ∂P) ^ 2 := fun {T} hT => by
    have := variance_eq_sub hT; simp only [Pi.pow_apply] at this; linarith
  have i1 : Integrable (fun ω => ∑ i, X i ω ^ 2) P := integrable_finsetSum _ fun i _ => (h2 i).integrable_sq
  have i2 : Integrable (fun ω => 1 / (m : ℝ) * (∑ i, X i) ω ^ 2) P := hS.integrable_sq.const_mul _
  have ES : ∫ ω, (∑ i, X i) ω ∂P = ∑ i, a i := by
    simp only [Finset.sum_apply]
    rw [integral_finsetSum _ fun i _ => (h2 i).integrable one_le_two]; exact Finset.sum_congr rfl fun i _ => hE i
  have VS : Var[∑ i, X i; P] = m * v := by
    rw [IndepFun.variance_sum (fun i _ => h2 i) fun i _ l _ hil => hi i l hil, Finset.sum_congr rfl fun i _ => hV i]; simp
  simp_rw [e]
  refine ⟨i1.sub i2, ?_⟩
  rw [integral_sub i1 i2, integral_const_mul, kv hS, ES, VS, integral_finsetSum _ fun i _ => (h2 i).integrable_sq,
    Finset.sum_congr rfl fun i _ => (kv (h2 i)).trans (by rw [hV i, hE i] : _ = v + a i ^ 2), Finset.sum_add_distrib, SK_eq, pov]
  simp; field_simp; ring

/-- Vsota kvadratov konstantnega zaporedja je nič.
pomozno -/
theorem SK_const (m : ℕ) (c : ℝ) : SK (fun _ : Fin m => c) = 0 := by
  rcases Nat.eq_zero_or_pos m with h | h
  · subst h; simp [SK]
  · have : (m : ℝ) ≠ 0 := by positivity
    simp [SK, pov, this]

/-- Neodvisnost meritev po modelu.
pomozno -/
theorem Ym_ind {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {k : ℕ} {n : Fin k → ℕ} (μ : Fin k → ℝ) {ε : (Σ i, Fin (n i)) → Ω → ℝ} {v : ℝ}
    (h : Odkloni P ε v) (i : Fin k) (j l : Fin (n i)) (hjl : j ≠ l) : Ym μ ε i j ⟂ᵢ[P] Ym μ ε i l := by
  have := h.neodvisni.indepFun (i := ⟨i, j⟩) (j := ⟨i, l⟩) (by simpa using hjl)
  exact this.comp (φ := fun x => μ i + x) (ψ := fun x => μ i + x) (by fun_prop) (by fun_prop)

/-- Pričakovana vrednost vsote kvadratov znotraj skupin.
pomozno -/
theorem E_SSW {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {k : ℕ} {n : Fin k → ℕ} (hn : ∀ i, 0 < n i) (μ : Fin k → ℝ)
    {ε : (Σ i, Fin (n i)) → Ω → ℝ} {v : ℝ} (h : Odkloni P ε v) : (∀ i, ∫ ω, SK (fun j => Ym μ ε i j ω) ∂P = (n i - 1) * v) ∧
    ∫ ω, SSW (fun i j => Ym μ ε i j ω) ∂P = (vseh n - k) * v := by
  have a := fun i => E_SK (hn i) (fun j l => Ym_ind μ h i j l) (fun j => (Ym_E μ h i j).1) (fun j => (Ym_E μ h i j).2.1) fun j => (Ym_E μ h i j).2.2
  have b : ∀ i, ∫ ω, SK (fun j => Ym μ ε i j ω) ∂P = (n i - 1) * v := fun i => by rw [(a i).2, SK_const, add_zero]
  refine ⟨b, ?_⟩
  simp only [SSW_SK]
  rw [integral_finsetSum _ fun i _ => (a i).1, Finset.sum_congr rfl fun i _ => b i, ← Finset.sum_mul, Finset.sum_sub_distrib, ← vseh_r]; simp

/-- Povprečje skupine po modelu: pričakovana vrednost, varianca, neodvisnost po parih.
pomozno -/
theorem pov_E {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {k : ℕ} {n : Fin k → ℕ} (hn : ∀ i, 0 < n i) (μ : Fin k → ℝ)
    {ε : (Σ i, Fin (n i)) → Ω → ℝ} {v : ℝ} (h : Odkloni P ε v) : (∀ i, MemLp (fun ω => pov fun j => Ym μ ε i j ω) 2 P) ∧
    (∀ i, ∫ ω, pov (fun j => Ym μ ε i j ω) ∂P = μ i) ∧ (∀ i, Var[fun ω => pov fun j => Ym μ ε i j ω; P] = v / n i) ∧
    ∀ i l, i ≠ l → (fun ω => pov fun j => Ym μ ε i j ω) ⟂ᵢ[P] (fun ω => pov fun j => Ym μ ε l j ω) := by
  have h0 : ∀ i, (n i : ℝ) ≠ 0 := fun i => by have := hn i; positivity
  have e : ∀ i, (fun ω => pov fun j => Ym μ ε i j ω) = fun ω => (1 / (n i : ℝ)) * (∑ j, Ym μ ε i j) ω := fun i => by
    ext ω; rw [pov, Finset.sum_apply]; ring
  refine ⟨fun i => ?_, fun i => ?_, fun i => ?_, fun i l hil => ?_⟩
  · rw [e]; exact (memLp_finsetSum' _ fun j _ => (Ym_E μ h i j).1).const_mul _
  · simp only [pov]
    rw [integral_div, integral_finsetSum _ fun j _ => (Ym_E μ h i j).1.integrable one_le_two, Finset.sum_congr rfl fun j _ => (Ym_E μ h i j).2.1]
    simp [h0 i]
  · rw [e, variance_const_mul, IndepFun.variance_sum (fun j _ => (Ym_E μ h i j).1) fun j _ l _ hjl => Ym_ind μ h i j l hjl,
      Finset.sum_congr rfl fun j _ => (Ym_E μ h i j).2.2]
    have := h0 i
    simp; field_simp
  · classical
    have q := h.neodvisni.indepFun_finset₀ (Finset.univ.filter fun p => p.1 = i) (Finset.univ.filter fun p => p.1 = l)
      (Finset.disjoint_filter.2 fun p _ a b => hil (a.symm.trans b)) fun p => (h.kvadrat p).aemeasurable
    have mm : ∀ i, Measurable (fun x : {p // p ∈ Finset.univ.filter fun p : (Σ i, Fin (n i)) => p.1 = i} → ℝ => pov fun j => μ i + x ⟨⟨i, j⟩, by simp⟩) := by
      intro i; unfold pov; fun_prop
    exact q.comp (mm i) (mm l)

/-- Pričakovani vrednosti srednjih kvadratov (izrek).
trditev: UNI-ULBF-ASTAT/analiza-variance#pricakovani
besedilo: »**Izrek.** Tedaj je $E(\mathrm{MS}_W) = \sigma^2$. Pri enako velikih skupinah ($n_i = n$) je $$E(\mathrm{MS}_B) = \sigma^2 + \frac{n}{k - 1}\sum_{i=1}^k(\mu_i - \mu)^2,$$ kjer je $\mu = \frac1k\sum_{i=1}^k\mu_i$ povprečje vseh $\mu_i$.« -/
theorem pricakovani {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {k : ℕ} (μ : Fin k → ℝ) (σ : ℝ) :
    (∀ {n : Fin k → ℕ} {ε : (Σ i, Fin (n i)) → Ω → ℝ}, (∀ i, 0 < n i) → k < vseh n → Odkloni P ε (σ ^ 2) → ∫ ω, MSW (fun i j => Ym μ ε i j ω) ∂P = σ ^ 2) ∧
    (∀ {n : ℕ} {ε : (Σ i : Fin k, Fin ((fun _ => n) i)) → Ω → ℝ}, 0 < n → 2 ≤ k → Odkloni P ε (σ ^ 2) →
      ∫ ω, MSB (fun i j => Ym μ ε i j ω) ∂P = σ ^ 2 + n / (k - 1) * ∑ i, (μ i - 1 / k * ∑ l, μ l) ^ 2) := by
  constructor
  · intro n ε hn hk h
    have : (0 : ℝ) < vseh n - k := by have : (k : ℝ) < vseh n := by exact_mod_cast hk
                                      linarith
    simp only [MSW]
    rw [integral_div, (E_SSW hn μ h).2]; field_simp
  · intro n ε hn hk h
    have h1 : (0 : ℝ) < k - 1 := by have : (2 : ℝ) ≤ k := by exact_mod_cast hk
                                    linarith
    have h0 : (n : ℝ) ≠ 0 := by positivity
    obtain ⟨a, b, c, d⟩ := pov_E (fun _ => hn) μ h
    have := (E_SK (by omega) d a b c).2
    simp only [MSB, SSB_enake hn]
    rw [integral_div, integral_const_mul, this, SK, pov]
    simp only [one_div, inv_mul_eq_div]
    field_simp

example := (pricakovani (P := nP _) (fun i : Fin 3 => (i : ℝ)) 1).1 (n := fun _ => 5) (ε := fun i ω => ω i) (by simp) (by simp [vseh]) (by rw [one_pow]; exact nP_odk _)
example := (pricakovani (P := nP _) (fun i : Fin 3 => (i : ℝ)) 1).2 (n := 5) (ε := fun i ω => ω i) (by simp) (by simp) (by rw [one_pow]; exact nP_odk _)

/-- Izpeljava pričakovanih vrednosti po korakih.
trditev: UNI-ULBF-ASTAT/analiza-variance#izpeljava
besedilo: »Vzorčna varianca $s_i^2$ je nepristranska cenilka za $\sigma^2$, zato je $E\left((n_i - 1)s_i^2\right) = (n_i - 1)\sigma^2$. Vsota po skupinah da $E(\mathrm{SS}_W) = (N - k)\sigma^2$. Povprečja $\bar Y_i$ so neodvisna, z varianco $\frac{\sigma^2}{n}$ in pričakovanimi vrednostmi $\mu_i$. Vsota kvadratov njihovih odklonov od skupnega povprečja ima zato pričakovano vrednost $(k - 1)\frac{\sigma^2}{n} + \sum_i(\mu_i - \mu)^2$. Pomnožimo z $n$ in delimo s $k - 1$.« -/
theorem izpeljava {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {k n : ℕ} (hk : 2 ≤ k) (hn : 2 ≤ n) (μ : Fin k → ℝ) (σ : ℝ)
    {ε : (Σ i : Fin k, Fin ((fun _ => n) i)) → Ω → ℝ} (h : Odkloni P ε (σ ^ 2)) :
    (∀ i, ∫ ω, ((n : ℝ) - 1) * s2 (fun j => Ym μ ε i j ω) ∂P = (n - 1) * σ ^ 2) ∧ ∫ ω, SSW (fun i j => Ym μ ε i j ω) ∂P = (vseh (fun _ : Fin k => n) - k) * σ ^ 2 ∧
    (∀ i l, i ≠ l → (fun ω => pov fun j => Ym μ ε i j ω) ⟂ᵢ[P] (fun ω => pov fun j => Ym μ ε l j ω)) ∧
    (∀ i, Var[fun ω => pov fun j => Ym μ ε i j ω; P] = σ ^ 2 / n ∧ ∫ ω, pov (fun j => Ym μ ε i j ω) ∂P = μ i) ∧
    ∫ ω, SK (fun i => pov fun j => Ym μ ε i j ω) ∂P = (k - 1) * (σ ^ 2 / n) + ∑ i, (μ i - pov μ) ^ 2 ∧
    ∀ ω, MSB (fun i j => Ym μ ε i j ω) = n * SK (fun i => pov fun j => Ym μ ε i j ω) / (k - 1) := by
  have hn' : ∀ _ : Fin k, 0 < n := fun _ => by omega
  obtain ⟨a, b, c, d⟩ := pov_E hn' μ h
  have h1 : (0 : ℝ) < n - 1 := by have : (2 : ℝ) ≤ n := by exact_mod_cast hn
                                  linarith
  refine ⟨fun i => ?_, (E_SSW hn' μ h).2, d, fun i => ⟨c i, b i⟩, (E_SK (by omega) d a b c).2, fun ω => by rw [MSB, SSB_enake (by omega)]⟩
  rw [← (E_SSW hn' μ h).1 i]
  refine integral_congr_ae (Eventually.of_forall fun ω => ?_)
  simp only [s2, SK]; field_simp

example := izpeljava (P := nP _) (k := 3) (n := 5) (by norm_num) (by norm_num) (fun i => i) 1 (ε := fun i ω => ω i) (by rw [one_pow]; exact nP_odk _)

/-- Števec oceni σ² natanko ob H₀, sicer je v povprečju večji.
trditev: UNI-ULBF-ASTAT/analiza-variance#stevec
besedilo: »Števec oceni isto, če $H_0$ velja, sicer pa je v povprečju večji.« -/
theorem stevec {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {k n : ℕ} (hk : 2 ≤ k) (hn : 0 < n) (μ : Fin k → ℝ) (σ : ℝ)
    {ε : (Σ i : Fin k, Fin ((fun _ => n) i)) → Ω → ℝ} (h : Odkloni P ε (σ ^ 2)) :
    ((∀ i l, μ i = μ l) → ∫ ω, MSB (fun i j => Ym μ ε i j ω) ∂P = σ ^ 2) ∧ ((∃ i l, μ i ≠ μ l) → σ ^ 2 < ∫ ω, MSB (fun i j => Ym μ ε i j ω) ∂P) := by
  have h1 : (0 : ℝ) < k - 1 := by have : (2 : ℝ) ≤ k := by exact_mod_cast hk
                                  linarith
  have h0 : (0 : ℝ) < n := by exact_mod_cast hn
  rw [(pricakovani μ σ).2 hn hk h]
  have e : ∑ i, (μ i - 1 / k * ∑ l, μ l) ^ 2 = SK μ := by simp only [SK, pov, one_div, inv_mul_eq_div]
  rw [e]
  constructor
  · intro he
    rw [show μ = fun _ => μ ⟨0, by omega⟩ from funext fun i => he _ _, SK_const]; simp
  · rintro ⟨i, l, hil⟩
    have : 0 < SK μ := by
      by_contra hc
      have z : SK μ = 0 := le_antisymm (not_lt.1 hc) (Finset.sum_nonneg fun _ _ => sq_nonneg _)
      rw [SK, Finset.sum_eq_zero_iff_of_nonneg fun _ _ => sq_nonneg _] at z
      have z1 := pow_eq_zero_iff two_ne_zero |>.1 (z i (Finset.mem_univ i))
      have z2 := pow_eq_zero_iff two_ne_zero |>.1 (z l (Finset.mem_univ l))
      exact hil (by linarith)
    have : 0 < n / (k - 1) * SK μ := by positivity
    linarith

example := (stevec (P := nP _) (k := 3) (n := 5) (by norm_num) (by norm_num) (fun _ => 0) 1 (ε := fun i ω => ω i) (by rw [one_pow]; exact nP_odk _)).1 fun _ _ => rfl
example := (stevec (P := nP _) (k := 3) (n := 5) (by norm_num) (by norm_num) (fun i => (i : ℝ)) 1 (ε := fun i ω => ω i) (by rw [one_pow]; exact nP_odk _)).2 ⟨0, 1, by simp⟩

/-! ## Fisherjeva porazdelitev -/

/-- Gostota Fisherjeve porazdelitve F(d₁, d₂) za x > 0. -/
noncomputable def gF (d₁ d₂ x : ℝ) : ℝ := Real.Gamma ((d₁ + d₂) / 2) / (Real.Gamma (d₁ / 2) * Real.Gamma (d₂ / 2)) * (d₁ / d₂) ^ (d₁ / 2) * x ^ (d₁ / 2 - 1) *
  (1 + d₁ / d₂ * x) ^ (-((d₁ + d₂) / 2))

/-- Desni rep P(F ≥ x). -/
noncomputable def rep (d₁ d₂ x : ℝ) : ℝ := ∫ t in Ioi x, gF d₁ d₂ t

/-- Desni rep porazdelitve F(2, ν).
pomozno -/
theorem rep2 {ν x : ℝ} (hν : 0 < ν) (hx : 0 ≤ x) : rep 2 ν x = (1 + 2 / ν * x) ^ (-(ν / 2)) := by
  have hg : ∀ t, gF 2 ν t = (1 + 2 / ν * t) ^ (-(ν / 2) - 1) := fun t => by
    have g : Real.Gamma ((2 + ν) / 2) = ν / 2 * Real.Gamma (ν / 2) := by rw [← Real.Gamma_add_one (by positivity)]; congr 1; ring
    have p := Real.Gamma_pos_of_pos (show 0 < ν / 2 by positivity)
    rw [gF, g, show (2 : ℝ) / 2 = 1 by norm_num, Real.Gamma_one, Real.rpow_one, sub_self, Real.rpow_zero, show -((2 + ν) / 2) = -(ν / 2) - 1 by ring]
    field_simp
  have pos : ∀ t, x ≤ t → 0 < 1 + 2 / ν * t := fun t ht => by have := hx.trans ht; positivity
  have hd : ∀ t ∈ Ici x, HasDerivAt (fun t => -(1 + 2 / ν * t) ^ (-(ν / 2))) (gF 2 ν t) t := fun t ht => by
    have a : HasDerivAt (fun t : ℝ => 1 + 2 / ν * t) (2 / ν) t := by simpa using ((hasDerivAt_id t).const_mul (2 / ν)).const_add 1
    refine (a.rpow_const (p := -(ν / 2)) (Or.inl (pos t ht).ne')).neg.congr_deriv ?_
    rw [hg]; field_simp
  have hl : Tendsto (fun t : ℝ => -(1 + 2 / ν * t) ^ (-(ν / 2))) atTop (𝓝 0) := by
    have a : Tendsto (fun t : ℝ => 1 + 2 / ν * t) atTop atTop := tendsto_atTop_add_const_left _ _ (tendsto_id.const_mul_atTop (by positivity))
    simpa using ((tendsto_rpow_neg_atTop (show 0 < ν / 2 by positivity)).comp a).neg
  rw [rep, integral_Ioi_of_hasDerivAt_of_nonneg' hd (fun t ht => by rw [hg]; exact (Real.rpow_pos_of_pos (pos t (le_of_lt ht)) _).le) hl]; ring

/-- Rep pri sodem ν = 2m.
pomozno -/
theorem rep2s {m : ℕ} (hm : 0 < m) {x : ℝ} (hx : 0 ≤ x) : rep 2 (2 * m) x = ((1 + x / m) ^ m)⁻¹ := by
  have h0 : (0 : ℝ) < m := by exact_mod_cast hm
  rw [rep2 (by positivity) hx, show (2 * (m : ℝ)) / 2 = m by ring, Real.rpow_neg (by positivity), Real.rpow_natCast]
  congr 3; field_simp

/-- Kvadrat repa pri ν = 9 in meje.
pomozno -/
theorem rep9 {x a b : ℝ} (hx : 0 ≤ x) (ha : 0 ≤ a) (hb : 0 < b) (h₁ : a ^ 2 < ((1 + 2 / 9 * x) ^ 9)⁻¹) (h₂ : ((1 + 2 / 9 * x) ^ 9)⁻¹ < b ^ 2) :
    a < rep 2 9 x ∧ rep 2 9 x < b := by
  have p : 0 < 1 + 2 / 9 * x := by positivity
  have e : rep 2 9 x ^ 2 = ((1 + 2 / 9 * x) ^ 9)⁻¹ := by
    rw [rep2 (by norm_num) hx, ← Real.rpow_natCast, ← Real.rpow_mul p.le, show -((9 : ℝ) / 2) * (2 : ℕ) = -((9 : ℕ) : ℝ) by push_cast; ring, Real.rpow_neg p.le, Real.rpow_natCast]
  have q : 0 < rep 2 9 x := by rw [rep2 (by norm_num) hx]; exact Real.rpow_pos_of_pos p _
  have ha' : 0 ≤ a := ha
  exact ⟨lt_of_pow_lt_pow_left₀ 2 q.le (e ▸ h₁), lt_of_pow_lt_pow_left₀ 2 hb.le (e ▸ h₂)⟩

/-- Rep strogo pada.
pomozno -/
theorem rep2_pada {ν : ℝ} (hν : 0 < ν) {x y : ℝ} (hx : 0 ≤ x) (hxy : x < y) : rep 2 ν y < rep 2 ν x := by
  rw [rep2 hν hx, rep2 hν (hx.trans hxy.le)]
  have : 2 / ν * x < 2 / ν * y := by gcongr
  exact Real.rpow_lt_rpow_of_neg (by positivity) (by linarith) (by linarith)

/-- Pogoj p ≤ α je isto kot F nad kritično vrednostjo c; tu je p desni rep pri F, kritična vrednost pa točka z repom α (za d₁ = 2, kot pri trgovinah).
trditev: UNI-ULBF-ASTAT/analiza-variance#p-vrednost
besedilo: »Pogoj $p \leq \alpha$ pomeni isto kot $F$ nad kritično vrednostjo.« -/
theorem p_vrednost {ν α c F : ℝ} (hν : 0 < ν) (hc : 0 ≤ c) (hα : rep 2 ν c = α) (hF : 0 ≤ F) : rep 2 ν F ≤ α ↔ c ≤ F := by
  subst hα
  constructor
  · intro h; by_contra hn; exact absurd h (not_le.2 (rep2_pada hν hF (not_le.1 hn)))
  · intro h
    rcases h.eq_or_lt with h | h
    · rw [h]
    · exact (rep2_pada hν hc h).le

example := p_vrednost (ν := 12) (c := 0) (F := 1) (by norm_num) le_rfl rfl zero_le_one

/-- Števec in imenovalec: ocena σ² se v količniku pokrajša.
trditev: UNI-ULBF-ASTAT/analiza-variance#sigma-pokrajsa
besedilo: »Neznani $\sigma^2$ se v količniku pokrajša.« -/
theorem sigma_pokrajsa {k : ℕ} {n : Fin k → ℕ} (y : (i : Fin k) → Fin (n i) → ℝ) {σ : ℝ} (hσ : σ ≠ 0) :
    (SSB y / σ ^ 2 / (k - 1)) / (SSW y / σ ^ 2 / (vseh n - k)) = Fst y := by
  have : (σ ^ 2)⁻¹ ≠ 0 := by positivity
  rw [Fst, MSB, MSW, show SSB y / σ ^ 2 / ((k : ℝ) - 1) = SSB y / (k - 1) * (σ ^ 2)⁻¹ by ring,
    show SSW y / σ ^ 2 / ((vseh n : ℝ) - k) = SSW y / (vseh n - k) * (σ ^ 2)⁻¹ by ring, mul_div_mul_right _ _ this]
example := sigma_pokrajsa trg one_ne_zero

/-- N in k pri trgovinah.
pomozno -/
theorem trg_ms : MSB trg = 35 / 3 ∧ MSW trg = 5 / 2 ∧ Fst trg = 14 / 3 := by
  have a : MSB trg = 35 / 3 := by rw [MSB, trg_v.2.2.2.1]; norm_num
  have b : MSW trg = 5 / 2 := by rw [MSW, trg_v.2.2.1]; norm_num [vseh]
  exact ⟨a, b, by rw [Fst, a, b]; norm_num⟩

/-- Srednja kvadrata trgovin.
trditev: UNI-ULBF-ASTAT/analiza-variance#trgovine-ms
besedilo: »Za naše trgovine je $\mathrm{MS}_B = \frac{23{,}33}{2} = 11{,}67$ in $\mathrm{MS}_W = \frac{30}{12} = 2{,}5$.« -/
theorem trgovine_ms : MSB trg = SSB trg / 2 ∧ |MSB trg - 11.67| < 0.005 ∧ MSW trg = 30 / 12 ∧ MSW trg = 2.5 := by
  refine ⟨by rw [MSB]; norm_num, by rw [trg_ms.1, abs_lt]; norm_num, by rw [trg_ms.2.1]; norm_num, by rw [trg_ms.2.1]; norm_num⟩

/-- Tabela ANOVA za trgovine (prostostne stopnje).
trditev: UNI-ULBF-ASTAT/analiza-variance#tabela
besedilo: »| med skupinami | 23,33 | 2 | 11,67 | | znotraj skupin | 30,00 | 12 | 2,50 | | skupaj | 53,33 | 14 | |« -/
theorem tabela : (3 - 1 = 2 ∧ vseh (fun _ : Fin 3 => 5) - 3 = 12 ∧ vseh (fun _ : Fin 3 => 5) - 1 = 14) ∧ |SSB trg - 23.33| < 0.005 ∧ |MSB trg - 11.67| < 0.005 ∧
    SSW trg = 30 ∧ MSW trg = 2.5 ∧ |SST trg - 53.33| < 0.005 :=
  ⟨by simp [vseh], trg_ssb.2.2.2.2, trgovine_ms.2.1, trg_v.2.2.1, trgovine_ms.2.2.2, trg_sst.2⟩

/-- Test za trgovine: kvantil se zaokroži na 3,89 (rep v 3,885 je večji, v 3,895 manjši od 0,05), p-vrednost je rep pri F.
trditev: UNI-ULBF-ASTAT/analiza-variance#trgovine-test
besedilo: »Statistika je $F = \frac{11{,}67}{2{,}5} = 4{,}67$, kritična vrednost pri $\alpha = 0{,}05$ pa $F_{2,\,12;\,0{,}95} = 3{,}89$. Ker je $4{,}67 > 3{,}89$, $H_0$ zavrnemo ($p = 0{,}032$).« -/
theorem trgovine_test : |Fst trg - 4.67| < 0.005 ∧ rep 2 12 3.895 < 0.05 ∧ 0.05 < rep 2 12 3.885 ∧ Fst trg > 3.89 ∧ |rep 2 12 (Fst trg) - 0.032| < 0.0005 := by
  have h : ∀ x : ℝ, 0 ≤ x → rep 2 12 x = ((1 + x / 6) ^ 6)⁻¹ := fun x hx => by
    have := rep2s (m := 6) (by norm_num) hx
    norm_num at this ⊢; exact this
  rw [trg_ms.2.2, h _ (by norm_num), h _ (by norm_num), h _ (by norm_num)]
  refine ⟨?_, by norm_num, by norm_num, by norm_num, ?_⟩ <;> rw [abs_lt] <;> norm_num

/-- Podatki s c-krat večjimi odkloni znotraj skupin in istimi povprečji. -/
noncomputable def raztegni {k : ℕ} {n : Fin k → ℕ} (c : ℝ) (y : (i : Fin k) → Fin (n i) → ℝ) (i : Fin k) (j : Fin (n i)) : ℝ := pov (y i) + c * (y i j - pov (y i))

/-- Raztezanje odklonov: povprečja in SS_B ostanejo, SS_W se pomnoži s c².
pomozno -/
theorem raztegni_v {k : ℕ} {n : Fin k → ℕ} (c : ℝ) (y : (i : Fin k) → Fin (n i) → ℝ) : (∀ i, pov (raztegni c y i) = pov (y i)) ∧ SSB (raztegni c y) = SSB y ∧
    SSW (raztegni c y) = c ^ 2 * SSW y := by
  have v : ∀ i, ∑ j, raztegni c y i j = ∑ j, y i j := fun i => by
    simp only [raztegni]; rw [Finset.sum_add_distrib, ← Finset.mul_sum, odk0, vs_pov (y i)]; simp
  have p : ∀ i, pov (raztegni c y i) = pov (y i) := fun i => by rw [pov, v, pov]
  have s : skupno (raztegni c y) = skupno y := by simp only [skupno, v]
  refine ⟨p, by simp only [SSB, p, s], ?_⟩
  simp only [SSW, p, Finset.mul_sum, raztegni]
  exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring

/-- Trikrat večji odkloni znotraj skupin.
trditev: UNI-ULBF-ASTAT/analiza-variance#premisli-trikrat
besedilo: »Vsote kvadratov znotraj skupin se povečajo devetkrat, $\mathrm{MS}_W = 22{,}5$, števec ostane $11{,}67$. Zato je $F = 0{,}52$ in $H_0$ ne zavrnemo.« -/
theorem trikrat : (∀ i, pov (raztegni 3 trg i) = pov (trg i)) ∧ SSW (raztegni 3 trg) = 9 * SSW trg ∧ MSW (raztegni 3 trg) = 22.5 ∧ MSB (raztegni 3 trg) = MSB trg ∧
    |MSB trg - 11.67| < 0.005 ∧ |Fst (raztegni 3 trg) - 0.52| < 0.005 ∧ Fst (raztegni 3 trg) < 3.89 := by
  obtain ⟨a, b, c⟩ := raztegni_v 3 trg
  have w : MSW (raztegni 3 trg) = 22.5 := by rw [MSW, c, trg_v.2.2.1]; norm_num [vseh]
  have d : MSB (raztegni 3 trg) = MSB trg := by rw [MSB, MSB, b]
  have f : Fst (raztegni 3 trg) = 35 / 3 / 22.5 := by rw [Fst, w, d, trg_ms.1]
  exact ⟨a, by rw [c]; norm_num, w, d, trgovine_ms.2.1, by rw [f, abs_lt]; norm_num, by rw [f]; norm_num⟩

/-! ## Post-hoc primerjave in velikost učinka -/

/-- Število parov.
trditev: UNI-ULBF-ASTAT/analiza-variance#pari
besedilo: »Pri $k$ skupinah je $m = \binom k2$ parov.« -/
theorem pari (k : ℕ) : ((Finset.univ : Finset (Fin k)).powersetCard 2).card = k.choose 2 ∧ k.choose 2 = k * (k - 1) / 2 :=
  ⟨by simp, Nat.choose_two_right k⟩

/-- Bonferronijev izrek z dokazom (A_l: test l lažno zavrne); neodvisnost ni potrebna.
trditev: UNI-ULBF-ASTAT/analiza-variance#bonferroni
besedilo: »Verjetnost unije ni večja od vsote verjetnosti, zato je $P(A_1 \cup \dots \cup A_m) \leq m \cdot \frac{\alpha}{m} = \alpha$.« -/
theorem bonferroni {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] {m : ℕ} (hm : 0 < m) (A : Fin m → Set Ω) {α : ℝ}
    (h : ∀ l, P.real (A l) ≤ α / m) : P.real (⋃ l, A l) ≤ ∑ l, P.real (A l) ∧ ∑ l, P.real (A l) ≤ m * (α / m) ∧ m * (α / m) = α := by
  have h0 : (m : ℝ) ≠ 0 := by positivity
  refine ⟨measureReal_iUnion_fintype_le A, ?_, by field_simp⟩
  exact (Finset.sum_le_sum fun l _ => h l).trans (by simp)

example := bonferroni (uP 6) (m := 6) (by norm_num) (fun _ => ∅) (α := 0.05) (by simp; norm_num)

/-- Statistika za par skupin; varianco ocenimo iz vseh skupin. Imenovalec je utemeljen z modelom: razlika povprečij dveh skupin ima varianco
σ²(1/n_i + 1/n_j), MS_W pa oceni σ² (`pricakovani`).
trditev: UNI-ULBF-ASTAT/analiza-variance#t-statistika
besedilo: »$$t = \frac{\bar y_i - \bar y_j}{\sqrt{\mathrm{MS}_W\left(\frac{1}{n_i} + \frac{1}{n_j}\right)}}$$« -/
theorem t_statistika {k : ℕ} {n : Fin k → ℕ} (i j : Fin k) :
    (∀ y : (i : Fin k) → Fin (n i) → ℝ, tst (pov (y i) - pov (y j)) (MSW y) (n i) (n j) = (pov (y i) - pov (y j)) / √(MSW y * (1 / n i + 1 / n j))) ∧
    ∀ {Ω : Type} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] (μ : Fin k → ℝ) (σ : ℝ) {ε : (Σ i, Fin (n i)) → Ω → ℝ}, (∀ i, 0 < n i) → i ≠ j →
      Odkloni P ε (σ ^ 2) → Var[fun ω => pov (fun l => Ym μ ε i l ω) - pov (fun l => Ym μ ε j l ω); P] = σ ^ 2 * (1 / n i + 1 / n j) := by
  refine ⟨fun y => by rw [tst], fun {Ω} _ {P} _ μ σ {ε} hn hij h => ?_⟩
  obtain ⟨h2, -, hV, hI⟩ := pov_E hn μ h
  have := variance_fun_sub (h2 i) (h2 j)
  rw [hV, hV, (hI i j hij).covariance_eq_zero (h2 i) (h2 j)] at this
  exact this.trans (by ring)

example := (t_statistika (k := 3) (n := fun _ => 5) 0 1).2 (P := nP _) (fun i => i) 1 (ε := fun i ω => ω i) (by simp) (by decide) (by rw [one_pow]; exact nP_odk _)

/-- Tukeyjev HSD za trgovine (q = 3,77 iz tabele).
trditev: UNI-ULBF-ASTAT/analiza-variance#hsd
besedilo: »$$\mathrm{HSD} = 3{,}77\sqrt{\frac{2{,}5}{5}} = 2{,}67.$$« -/
theorem hsd : HSD 3.77 (MSW trg) 5 = 3.77 * √(2.5 / 5) ∧ |HSD 3.77 (MSW trg) 5 - 2.67| < 0.005 := by
  have e : HSD 3.77 (MSW trg) 5 = 3.77 * √(2.5 / 5) := by rw [HSD, trgovine_ms.2.2.2]
  have := koren (q := 3.77) (x := 2.5 / 5) (a := 2.665) (b := 2.675) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨e, by rw [e]; exact meja (by linarith) (by linarith)⟩

/-- Razlike povprečij trgovin in HSD.
trditev: UNI-ULBF-ASTAT/analiza-variance#hsd-pari
besedilo: »Razlike so $3$ (B − A), $2$ (B − C) in $1$ (C − A). Značilno se razlikujeta le B in A.« -/
theorem hsd_pari : pov (trg 1) - pov (trg 0) = 3 ∧ pov (trg 1) - pov (trg 2) = 2 ∧ pov (trg 2) - pov (trg 0) = 1 ∧ HSD 3.77 (MSW trg) 5 ≤ 3 ∧
    2 < HSD 3.77 (MSW trg) 5 ∧ 1 < HSD 3.77 (MSW trg) 5 := by
  have h := abs_lt.1 hsd.2
  rw [trg_pov.1, trg_pov.2.1, trg_pov.2.2]
  exact ⟨by norm_num, by norm_num, by norm_num, by linarith [h.2], by linarith [h.1], by linarith [h.1]⟩

/-- Velikost učinka pri trgovinah.
trditev: UNI-ULBF-ASTAT/analiza-variance#eta
besedilo: »Pri trgovinah je $\eta^2 = \frac{23{,}33}{53{,}33} = 0{,}44$.« -/
theorem eta : eta2 trg = SSB trg / SST trg ∧ |eta2 trg - 0.44| < 0.005 := by
  refine ⟨by rw [eta2], ?_⟩
  rw [eta2, trg_v.2.2.2.1, trg_v.2.2.2.2, abs_lt]; norm_num

/-! ## Rešeni primeri -/

/-- Primer 1, nitrat: za vsake podatke s 4 skupinami po 6 meritev, SS_T = 200 in SS_W = 120.
trditev: UNI-ULBF-ASTAT/analiza-variance#nitrat
besedilo: »1. Razcep vsote kvadratov: $\mathrm{SS}_B = 200 - 120 = 80$. 2. Prostostne stopnje: $k - 1 = 3$ in $N - k = 20$; vsota $23$ je res $N - 1$. 3. Srednja kvadrata: $\mathrm{MS}_B = \frac{80}{3} = 26{,}67$ in $\mathrm{MS}_W = \frac{120}{20} = 6$. 4. Statistika: $F = \frac{26{,}67}{6} = 4{,}44$. 5. Ker je $4{,}44 > 3{,}10$, $H_0$ zavrnemo.« -/
theorem nitrat (y : (i : Fin 4) → Fin ((fun _ => 6) i) → ℝ) (hT : SST y = 200) (hW : SSW y = 120) : SSB y = 200 - 120 ∧ (200 - 120 : ℝ) = 80 ∧
    vseh (fun _ : Fin 4 => 6) = 24 ∧ 4 - 1 = 3 ∧ 24 - 4 = 20 ∧ 3 + 20 = 24 - 1 ∧ MSB y = 80 / 3 ∧ |MSB y - 26.67| < 0.005 ∧ MSW y = 120 / 20 ∧ MSW y = 6 ∧
    |Fst y - 4.44| < 0.005 ∧ Fst y > 3.10 := by
  have b : SSB y = 80 := by have := razcep y; linarith
  have v : vseh (fun _ : Fin 4 => 6) = 24 := by simp [vseh]
  have mb : MSB y = 80 / 3 := by rw [MSB, b]; norm_num
  have mw : MSW y = 6 := by rw [MSW, hW, v]; norm_num
  have f : Fst y = 40 / 9 := by rw [Fst, mb, mw]; norm_num
  refine ⟨by rw [b]; norm_num, by norm_num, v, by norm_num, by norm_num, by norm_num, mb, by rw [mb, abs_lt]; norm_num, by rw [mw]; norm_num, mw,
    by rw [f, abs_lt]; norm_num, by rw [f]; norm_num⟩

/-- Podatki po skupinah enakih velikosti: povprečje m_i, trije pari odklonov ±1,5 s_i, ±0,5 s_i, 0 (priča za povzetke). -/
noncomputable def prica (m s : Fin 4 → ℝ) : (i : Fin 4) → Fin ((fun _ => 6) i) → ℝ :=
  fun i => ![m i + 1.5 * s i, m i - 1.5 * s i, m i + 0.5 * s i, m i - 0.5 * s i, m i, m i]

/-- Lastnosti priče.
pomozno -/
theorem prica_v (m s : Fin 4 → ℝ) : (∀ i, pov (prica m s i) = m i) ∧ (∀ i, SK (prica m s i) = 5 * s i ^ 2) := by
  have a : ∀ i, pov (prica m s i) = m i := fun i => by simp only [pov, prica, Fin.sum_univ_six]; simp; ring
  refine ⟨a, fun i => ?_⟩
  rw [SK, a]; simp only [prica, Fin.sum_univ_six]; simp; ring

/-- Vsoti kvadratov priče.
pomozno -/
theorem prica_s (m s : Fin 4 → ℝ) : SSB (prica m s) = 6 * SK m ∧ SSW (prica m s) = 5 * (s 0 ^ 2 + s 1 ^ 2 + s 2 ^ 2 + s 3 ^ 2) := by
  refine ⟨?_, by rw [SSW_SK, Fin.sum_univ_four]; simp only [(prica_v m s).2]; ring⟩
  rw [SSB_enake (by norm_num), show (fun i => pov (prica m s i)) = m from funext (prica_v m s).1]; norm_num

example := nitrat (prica ![8 / 3, -2, 2 / 3, -4 / 3] ![2, 2, 4, 0]) (by
    rw [razcep, (prica_s _ _).1, (prica_s _ _).2, SK, pov, Fin.sum_univ_four, Fin.sum_univ_four]; simp; norm_num) (by
    rw [(prica_s _ _).2]; simp; norm_num)

/-- Velikosti skupin v primeru z antibiotiki. -/
abbrev nAnt : Fin 3 → ℕ := ![3, 4, 5]

/-- Premeri con pri treh antibiotikih. -/
def ant : (i : Fin 3) → Fin (nAnt i) → ℝ
  | 0 => (![15, 17, 16] : Fin 3 → ℝ)
  | 1 => (![19, 18, 20, 19] : Fin 4 → ℝ)
  | 2 => (![16, 17, 15, 18, 14] : Fin 5 → ℝ)

/-- Vsote antibiotikov.
pomozno -/
theorem ant_s : ∑ j, ant 0 j = 48 ∧ ∑ j, ant 1 j = 76 ∧ ∑ j, ant 2 j = 80 := by
  refine ⟨?_, ?_, ?_⟩
  · change ∑ j : Fin 3, (![15, 17, 16] : Fin 3 → ℝ) j = 48; simp [Fin.sum_univ_three]; norm_num
  · change ∑ j : Fin 4, (![19, 18, 20, 19] : Fin 4 → ℝ) j = 76; simp [Fin.sum_univ_four]; norm_num
  · change ∑ j : Fin 5, (![16, 17, 15, 18, 14] : Fin 5 → ℝ) j = 80; simp [Fin.sum_univ_five]; norm_num

/-- Povprečja antibiotikov.
pomozno -/
theorem ant_p : pov (ant 0) = 16 ∧ pov (ant 1) = 19 ∧ pov (ant 2) = 16 ∧ skupno ant = 17 ∧ vseh nAnt = 12 := by
  have v : vseh nAnt = 12 := by simp [vseh, Fin.sum_univ_three]
  refine ⟨?_, ?_, ?_, ?_, v⟩
  · rw [pov, ant_s.1]; norm_num
  · rw [pov, ant_s.2.1]; norm_num
  · rw [pov, ant_s.2.2]; norm_num
  · rw [skupno, Fin.sum_univ_three, ant_s.1, ant_s.2.1, ant_s.2.2, v]; norm_num

/-- Vsote kvadratov antibiotikov.
pomozno -/
theorem ant_k : SK (ant 0) = 2 ∧ SK (ant 1) = 2 ∧ SK (ant 2) = 10 ∧ SSW ant = 14 ∧ SSB ant = 24 := by
  have a : SK (ant 0) = 2 := by
    rw [SK, ant_p.1]; change ∑ j : Fin 3, ((![15, 17, 16] : Fin 3 → ℝ) j - 16) ^ 2 = 2; simp [Fin.sum_univ_three]; norm_num
  have b : SK (ant 1) = 2 := by
    rw [SK, ant_p.2.1]; change ∑ j : Fin 4, ((![19, 18, 20, 19] : Fin 4 → ℝ) j - 19) ^ 2 = 2; simp [Fin.sum_univ_four]; norm_num
  have c : SK (ant 2) = 10 := by
    rw [SK, ant_p.2.2.1]; change ∑ j : Fin 5, ((![16, 17, 15, 18, 14] : Fin 5 → ℝ) j - 16) ^ 2 = 10; simp [Fin.sum_univ_five]; norm_num
  refine ⟨a, b, c, by rw [SSW_SK, Fin.sum_univ_three, a, b, c]; norm_num, ?_⟩
  rw [SSB, Fin.sum_univ_three, ant_p.1, ant_p.2.1, ant_p.2.2.1, ant_p.2.2.2.1]; norm_num

/-- Primer 2, povprečja.
trditev: UNI-ULBF-ASTAT/analiza-variance#antibiotiki-povprecja
besedilo: »1. Povprečja: $\bar y_A = \frac{48}{3} = 16$, $\bar y_B = \frac{76}{4} = 19$, $\bar y_C = \frac{80}{5} = 16$. 2. Skupno povprečje je tehtano z velikostmi skupin: $\bar y = \frac{48 + 76 + 80}{12} = 17$.« -/
theorem ant_povprecja : pov (ant 0) = 48 / 3 ∧ pov (ant 0) = 16 ∧ pov (ant 1) = 76 / 4 ∧ pov (ant 1) = 19 ∧ pov (ant 2) = 80 / 5 ∧ pov (ant 2) = 16 ∧
    skupno ant = (48 + 76 + 80) / 12 ∧ skupno ant = 17 := by
  obtain ⟨a, b, c, d, -⟩ := ant_p
  rw [a, b, c, d]; norm_num

/-- Primer 2, vsote kvadratov.
trditev: UNI-ULBF-ASTAT/analiza-variance#antibiotiki-vsote
besedilo: »$$\begin{aligned}\mathrm{SS}_B &= 3 \cdot (-1)^2 + 4 \cdot 2^2 + 5 \cdot (-1)^2 \\ &= 24.\end{aligned}$$ 4. Znotraj skupin: v A je vsota $1 + 1 + 0 = 2$, v B $0 + 1 + 1 + 0 = 2$, v C $0 + 1 + 1 + 4 + 4 = 10$; skupaj $\mathrm{SS}_W = 14$.« -/
theorem ant_vsote : SSB ant = 3 * (-1) ^ 2 + 4 * 2 ^ 2 + 5 * (-1) ^ 2 ∧ SSB ant = 24 ∧ SK (ant 0) = 1 + 1 + 0 ∧ SK (ant 1) = 0 + 1 + 1 + 0 ∧
    SK (ant 2) = 0 + 1 + 1 + 4 + 4 ∧ SSW ant = 14 := by
  obtain ⟨a, b, c, d, e⟩ := ant_k
  rw [a, b, c, d, e]; norm_num

/-- Primer 2, test; kvantil je zaokrožen na 4,26, p-vrednost je rep pri F.
trditev: UNI-ULBF-ASTAT/analiza-variance#antibiotiki-test
besedilo: »5. Srednja kvadrata: $\mathrm{MS}_B = \frac{24}{2} = 12$ in $\mathrm{MS}_W = \frac{14}{9} = 1{,}56$. 6. Statistika: $F = \frac{12 \cdot 9}{14} = 7{,}71$. Ker je $7{,}71 > 4{,}26$, $H_0$ zavrnemo ($p = 0{,}011$).« -/
theorem ant_test : MSB ant = 12 ∧ MSW ant = 14 / 9 ∧ |MSW ant - 1.56| < 0.005 ∧ Fst ant = 12 * 9 / 14 ∧ |Fst ant - 7.71| < 0.005 ∧ Fst ant > 4.26 ∧
    rep 2 9 4.265 < 0.05 ∧ 0.05 < rep 2 9 4.255 ∧ |rep 2 9 (Fst ant) - 0.011| < 0.0005 := by
  have mb : MSB ant = 12 := by rw [MSB, ant_k.2.2.2.2]; norm_num
  have mw : MSW ant = 14 / 9 := by rw [MSW, ant_k.2.2.2.1, ant_p.2.2.2.2]; norm_num
  have f : Fst ant = 12 * 9 / 14 := by rw [Fst, mb, mw]; norm_num
  have p := rep9 (x := 12 * 9 / 14) (a := 0.0105) (b := 0.0115) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨mb, mw, by rw [mw, abs_lt]; norm_num, f, by rw [f, abs_lt]; norm_num, by rw [f]; norm_num,
    (rep9 (a := 0) (by norm_num) le_rfl (by norm_num) (by norm_num) (by norm_num)).2,
    (rep9 (b := 1) (by norm_num) (by norm_num) one_pos (by norm_num) (by norm_num)).1, ?_⟩
  rw [f]; exact meja (by linarith [p.1]) (by linarith [p.2])

/-- Količine iz povprečij in standardnih odklonov štirih odmerkov.
pomozno -/
theorem dus {y : (i : Fin 4) → Fin ((fun _ => 6) i) → ℝ} (hp : ∀ i, pov (y i) = ![5.0, 6.4, 7.2, 7.4] i) (hs : ∀ i, s2 (y i) = ![0.50, 0.60, 0.55, 0.45] i ^ 2) :
    SSW y = 5.575 ∧ skupno y = 6.5 ∧ SSB y = 21.36 ∧ MSW y = 0.27875 ∧ MSB y = 7.12 := by
  have k : ∀ i, SK (y i) = 5 * ![0.50, 0.60, 0.55, 0.45] i ^ 2 := fun i => by
    rw [← hs i, s2, SK]; push_cast; ring
  have w : SSW y = 5.575 := by rw [SSW_SK, Fin.sum_univ_four, k, k, k, k]; simp; norm_num
  have s : skupno y = 6.5 := by rw [skupno_enake (by norm_num), pov, Fin.sum_univ_four, hp, hp, hp, hp]; simp; norm_num
  have b : SSB y = 21.36 := by rw [SSB, s, Fin.sum_univ_four, hp, hp, hp, hp]; simp; norm_num
  exact ⟨w, s, b, by rw [MSW, w]; norm_num [vseh], by rw [MSB, b]; norm_num⟩

/-- Priča za povzetke štirih odmerkov.
pomozno -/
theorem dus_prica : (∀ i, pov (prica ![5.0, 6.4, 7.2, 7.4] ![0.50, 0.60, 0.55, 0.45] i) = ![5.0, 6.4, 7.2, 7.4] i) ∧
    ∀ i, s2 (prica ![5.0, 6.4, 7.2, 7.4] ![0.50, 0.60, 0.55, 0.45] i) = ![0.50, 0.60, 0.55, 0.45] i ^ 2 := by
  refine ⟨(prica_v _ _).1, fun i => ?_⟩
  have := (prica_v ![5.0, 6.4, 7.2, 7.4] ![0.50, 0.60, 0.55, 0.45]).2 i
  rw [SK] at this
  rw [s2, this]; push_cast; ring

/-- Primer 3 (a).
trditev: UNI-ULBF-ASTAT/analiza-variance#dusik-variance
besedilo: »Največji in najmanjši odklon sta v razmerju $\frac{0{,}60}{0{,}45} = 1{,}33$, kar je manj kot $2$.« -/
theorem dusik_a : (∀ i, ![0.50, 0.60, 0.55, 0.45] i ≤ (0.60 : ℝ) ∧ (0.45 : ℝ) ≤ ![0.50, 0.60, 0.55, 0.45] i) ∧ |(0.60 / 0.45 : ℝ) - 1.33| < 0.005 ∧ (0.60 / 0.45 : ℝ) < 2 := by
  refine ⟨fun i => ?_, by rw [abs_lt]; norm_num, by norm_num⟩
  fin_cases i <;> simp <;> norm_num

/-- Primer 3 (b), znotraj skupin.
trditev: UNI-ULBF-ASTAT/analiza-variance#dusik-ssw
besedilo: »$$\begin{aligned}\mathrm{SS}_W &= 5(0{,}25 + 0{,}36 + 0{,}3025 + 0{,}2025) \\ &= 5 \cdot 1{,}115 = 5{,}575,\end{aligned}$$ zato je $\mathrm{MS}_W = \frac{5{,}575}{20} = 0{,}279$. 3. Skupine so enako velike, zato je $\bar y = \frac{5{,}0 + 6{,}4 + 7{,}2 + 7{,}4}{4} = 6{,}5$.« -/
theorem dusik_w {y : (i : Fin 4) → Fin ((fun _ => 6) i) → ℝ} (hp : ∀ i, pov (y i) = ![5.0, 6.4, 7.2, 7.4] i) (hs : ∀ i, s2 (y i) = ![0.50, 0.60, 0.55, 0.45] i ^ 2) :
    SSW y = 5 * (0.25 + 0.36 + 0.3025 + 0.2025) ∧ SSW y = 5 * 1.115 ∧ SSW y = 5.575 ∧ MSW y = 5.575 / 20 ∧ |MSW y - 0.279| < 0.0005 ∧
    skupno y = (5.0 + 6.4 + 7.2 + 7.4) / 4 ∧ skupno y = 6.5 := by
  obtain ⟨a, b, -, d, -⟩ := dus hp hs
  rw [a, b, d]; refine ⟨by norm_num, by norm_num, rfl, by norm_num, by rw [abs_lt]; norm_num, by norm_num, rfl⟩
example := dusik_w (y := prica ![5.0, 6.4, 7.2, 7.4] ![0.50, 0.60, 0.55, 0.45]) dus_prica.1 dus_prica.2

/-- Primer 3 (b), med skupinami in F.
trditev: UNI-ULBF-ASTAT/analiza-variance#dusik-f
besedilo: »$$\begin{aligned}\mathrm{SS}_B &= 6(2{,}25 + 0{,}01 + 0{,}49 + 0{,}81) \\ &= 6 \cdot 3{,}56 = 21{,}36\end{aligned}$$ in $\mathrm{MS}_B = \frac{21{,}36}{3} = 7{,}12$. 5. $F = \frac{7{,}12}{0{,}27875} = 25{,}5$, precej več kot $3{,}10$.« -/
theorem dusik_f {y : (i : Fin 4) → Fin ((fun _ => 6) i) → ℝ} (hp : ∀ i, pov (y i) = ![5.0, 6.4, 7.2, 7.4] i) (hs : ∀ i, s2 (y i) = ![0.50, 0.60, 0.55, 0.45] i ^ 2) :
    SSB y = 6 * (2.25 + 0.01 + 0.49 + 0.81) ∧ SSB y = 6 * 3.56 ∧ SSB y = 21.36 ∧ MSB y = 21.36 / 3 ∧ MSB y = 7.12 ∧ Fst y = 7.12 / 0.27875 ∧
    |Fst y - 25.5| < 0.05 ∧ Fst y > 3.10 := by
  obtain ⟨-, -, c, d, e⟩ := dus hp hs
  rw [Fst, c, d, e]; refine ⟨by norm_num, by norm_num, rfl, by norm_num, rfl, rfl, by rw [abs_lt]; norm_num, by norm_num⟩
example := dusik_f (y := prica ![5.0, 6.4, 7.2, 7.4] ![0.50, 0.60, 0.55, 0.45]) dus_prica.1 dus_prica.2

/-- Primer 3 (c), HSD in pari.
trditev: UNI-ULBF-ASTAT/analiza-variance#dusik-hsd
besedilo: »$$\mathrm{HSD} = 3{,}96\sqrt{\frac{0{,}27875}{6}} = 0{,}85\,\mathrm{t/ha}.$$ 7. Brez gnojenja je pridelek od vseh odmerkov nižji za vsaj $1{,}4$, kar je značilno. Med $60$ in $180$ je razlika $1{,}0$, tudi značilna. Razliki $0{,}8$ (med $60$ in $120$) in $0{,}2$ (med $120$ in $180$) nista.« -/
theorem dusik_hsd {y : (i : Fin 4) → Fin ((fun _ => 6) i) → ℝ} (hp : ∀ i, pov (y i) = ![5.0, 6.4, 7.2, 7.4] i) (hs : ∀ i, s2 (y i) = ![0.50, 0.60, 0.55, 0.45] i ^ 2) :
    HSD 3.96 (MSW y) 6 = 3.96 * √(0.27875 / 6) ∧ |HSD 3.96 (MSW y) 6 - 0.85| < 0.005 ∧ (∀ i, i ≠ 0 → 1.4 ≤ pov (y i) - pov (y 0)) ∧ HSD 3.96 (MSW y) 6 ≤ 1.4 ∧
    pov (y 3) - pov (y 1) = 1.0 ∧ HSD 3.96 (MSW y) 6 ≤ 1.0 ∧ pov (y 2) - pov (y 1) = 0.8 ∧ 0.8 < HSD 3.96 (MSW y) 6 ∧ pov (y 3) - pov (y 2) = 0.2 ∧
    0.2 < HSD 3.96 (MSW y) 6 := by
  have e : HSD 3.96 (MSW y) 6 = 3.96 * √(0.27875 / 6) := by rw [HSD, (dus hp hs).2.2.2.1]
  obtain ⟨a, b⟩ := koren (q := 3.96) (x := 0.27875 / 6) (a := 0.845) (b := 0.855) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [← e] at a b
  simp only [hp]
  refine ⟨e, meja (by linarith) (by linarith), fun i hi => ?_, by linarith, by simp; norm_num, by linarith, by simp; norm_num, by linarith, by simp; norm_num, by linarith⟩
  fin_cases i
  · exact absurd rfl hi
  all_goals simp; norm_num
example := dusik_hsd (y := prica ![5.0, 6.4, 7.2, 7.4] ![0.50, 0.60, 0.55, 0.45]) dus_prica.1 dus_prica.2

/-- Prihodek po odbitku gnojila v EUR/ha pri pridelku p in odmerku d. -/
noncomputable def prih (p d : ℝ) : ℝ := 200 * p - 1.2 * d

/-- Primer 3 (d).
trditev: UNI-ULBF-ASTAT/analiza-variance#dusik-prihodek
besedilo: »$200 \cdot 5{,}0 = 1000$; $200 \cdot 6{,}4 - 1{,}2 \cdot 60 = 1208$; $200 \cdot 7{,}2 - 1{,}2 \cdot 120 = 1296$; $200 \cdot 7{,}4 - 1{,}2 \cdot 180 = 1264$. 9. Odgovor: po povprečjih je najdonosnejši odmerek $120\,\mathrm{kg/ha}$. Dodatnih $60\,\mathrm{kg}$ (do odmerka $180$) ne prinese dokazanega povečanja pridelka, stane pa $72\,€$ na hektar.« -/
theorem dusik_d : prih 5.0 0 = 1000 ∧ prih 6.4 60 = 1208 ∧ prih 7.2 120 = 1296 ∧ prih 7.4 180 = 1264 ∧ prih 5.0 0 < prih 7.2 120 ∧ prih 6.4 60 < prih 7.2 120 ∧
    prih 7.4 180 < prih 7.2 120 ∧ (1.2 * 60 : ℝ) = 72 := by simp only [prih]; norm_num

/-- p-vrednosti šestih parov. -/
def pv : Fin 6 → ℚ := ![0.0009, 0.0070, 0.0120, 0.0410, 0.2100, 0.6400]

/-- Primer 4, število parov in meja.
trditev: UNI-ULBF-ASTAT/analiza-variance#travniki-meja
besedilo: »1. Število parov je $m = \frac{4 \cdot 3}{2} = 6$, kar se ujema s številom $p$-vrednosti. 2. Popravljena meja je $\frac{0{,}05}{6} = 0{,}0083$.« -/
theorem travniki_meja : Nat.choose 4 2 = 4 * 3 / 2 ∧ 4 * 3 / 2 = 6 ∧ |(0.05 / 6 : ℝ) - 0.0083| < 0.00005 := by
  refine ⟨by decide, by norm_num, by rw [abs_lt]; norm_num⟩

/-- Primer 4, značilni pari.
trditev: UNI-ULBF-ASTAT/analiza-variance#travniki
besedilo: »S popravkom dva ($0{,}0009$ in $0{,}0070$), brez njega štirje. Para s $p = 0{,}0120$ in $0{,}0410$ brez popravka razglasimo za različna, a pri šestih testih za to nimamo dovolj trdnega dokaza.« -/
theorem travniki : (∀ i, pv i ≤ 0.05 / 6 ↔ i = 0 ∨ i = 1) ∧ (∀ i, pv i ≤ 0.05 ↔ i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3) := by
  constructor <;> intro i <;> fin_cases i <;> simp [pv] <;> norm_num

/-- Zamenjane prostostne stopnje, preizkus.
trditev: UNI-ULBF-ASTAT/analiza-variance#preizkus-stopenj
besedilo: »Znotraj skupin jih je $N - k$, ne $N - 1$ in ne $n - 1$. Preizkus: $(k - 1) + (N - k) = N - 1$.« -/
theorem preizkus_stopenj (N k : ℤ) : (k - 1) + (N - k) = N - 1 := by ring

/-- Statistika F iz vsot kvadratov.
trditev: UNI-ULBF-ASTAT/analiza-variance#statistika
besedilo: »$$F = \frac{\mathrm{SS}_B/(k - 1)}{\mathrm{SS}_W/(N - k)}.$$« -/
theorem statistika {k : ℕ} {n : Fin k → ℕ} (y : (i : Fin k) → Fin (n i) → ℝ) : Fst y = (SSB y / (k - 1)) / (SSW y / (vseh n - k)) := by rw [Fst, MSB, MSW]

/-! ## Izpitne naloge -/

/-- Obrazca za SS_W in SS_B z množenjem.
trditev: UNI-ULBF-ASTAT/analiza-variance#ssw-mnozenje
besedilo: »$$\mathrm{SS}_W = \sum\sum y_{ij}^2 - \sum n_i\bar y_i^2.$$« -/
theorem ssw_mnozenje {k : ℕ} {n : Fin k → ℕ} (y : (i : Fin k) → Fin (n i) → ℝ) : SSW y = ∑ i, ∑ j, y i j ^ 2 - ∑ i, n i * pov (y i) ^ 2 := by
  rw [SSW_SK, ← Finset.sum_sub_distrib]; exact Finset.sum_congr rfl fun i _ => SK_eq _

/-- Velikosti skupin pri kvasovkah. -/
abbrev nKv : Fin 3 → ℕ := ![8, 10, 7]

/-- Povzetki kvasovk: vsote po sevih in vsota kvadratov. -/
structure Kvas (y : (i : Fin 3) → Fin (nKv i) → ℝ) : Prop where
  a : ∑ j, y 0 j = 160
  b : ∑ j, y 1 j = 240
  c : ∑ j, y 2 j = 147
  kv : ∑ i, ∑ j, y i j ^ 2 = 12223

/-- Priča za kvasovke. -/
def kvP : (i : Fin 3) → Fin (nKv i) → ℝ
  | 0 => (![28, 12, 24, 16, 22, 18, 22, 18] : Fin 8 → ℝ)
  | 1 => fun _ => 24
  | 2 => fun _ => 21

/-- Priča izpolni povzetke.
pomozno -/
theorem kvP_v : Kvas kvP := by
  have b : ∀ f : ℝ → ℝ, ∑ j, f (kvP 1 j) = 10 * f 24 := fun f => by
    change ∑ _j : Fin 10, f 24 = _; simp
  have c : ∀ f : ℝ → ℝ, ∑ j, f (kvP 2 j) = 7 * f 21 := fun f => by
    change ∑ _j : Fin 7, f 21 = _; simp
  refine ⟨?_, ?_, ?_, ?_⟩
  · change ∑ j : Fin 8, (![28, 12, 24, 16, 22, 18, 22, 18] : Fin 8 → ℝ) j = 160; simp [Fin.sum_univ_eight]; norm_num
  · have := b fun x => x; norm_num at this; exact this
  · have := c fun x => x; norm_num at this; exact this
  · rw [Fin.sum_univ_three, b fun x => x ^ 2, c fun x => x ^ 2]
    change ∑ j : Fin 8, (![28, 12, 24, 16, 22, 18, 22, 18] : Fin 8 → ℝ) j ^ 2 + _ + _ = _; simp [Fin.sum_univ_eight]; norm_num

/-- Izračunane količine kvasovk.
pomozno -/
theorem kv_v {y : (i : Fin 3) → Fin (nKv i) → ℝ} (h : Kvas y) : pov (y 0) = 20 ∧ pov (y 1) = 24 ∧ pov (y 2) = 21 ∧ vseh nKv = 25 ∧ skupno y = 547 / 25 ∧
    ∑ i, nKv i * pov (y i) ^ 2 = 12047 ∧ SSW y = 176 ∧ SSB y = 12047 - 547 ^ 2 / 25 ∧ MSW y = 8 ∧ MSB y = 39.32 := by
  have a : pov (y 0) = 20 := by rw [pov, h.a]; norm_num
  have b : pov (y 1) = 24 := by rw [pov, h.b]; norm_num
  have c : pov (y 2) = 21 := by rw [pov, h.c]; norm_num
  have v : vseh nKv = 25 := by simp [vseh, Fin.sum_univ_three]
  have s : skupno y = 547 / 25 := by rw [skupno, Fin.sum_univ_three, h.a, h.b, h.c, v]; norm_num
  have q : ∑ i, nKv i * pov (y i) ^ 2 = 12047 := by rw [Fin.sum_univ_three, a, b, c]; norm_num
  have w : SSW y = 176 := by rw [ssw_mnozenje, h.kv, q]; norm_num
  have t : SSB y = 12047 - 547 ^ 2 / 25 := by rw [SSB_eq, q, s, v]; norm_num
  exact ⟨a, b, c, v, s, q, w, t, by rw [MSW, w, v]; norm_num, by rw [MSB, t]; norm_num⟩

/-- Naloga 1, povprečja.
trditev: UNI-ULBF-ASTAT/analiza-variance#kvas-povprecja
besedilo: »Povprečja: $\bar y_A = \frac{160}{8} = 20$, $\bar y_B = \frac{240}{10} = 24$, $\bar y_C = \frac{147}{7} = 21$. Vsota vseh meritev je $160 + 240 + 147 = 547$.« -/
theorem kvas_povprecja {y : (i : Fin 3) → Fin (nKv i) → ℝ} (h : Kvas y) : pov (y 0) = 160 / 8 ∧ pov (y 0) = 20 ∧ pov (y 1) = 240 / 10 ∧ pov (y 1) = 24 ∧
    pov (y 2) = 147 / 7 ∧ pov (y 2) = 21 ∧ ∑ i, ∑ j, y i j = 160 + 240 + 147 ∧ (160 + 240 + 147 : ℝ) = 547 := by
  obtain ⟨a, b, c, -⟩ := kv_v h
  rw [Fin.sum_univ_three, h.a, h.b, h.c, a, b, c]; norm_num
example := kvas_povprecja kvP_v

/-- Naloga 1 (a), vsote kvadratov.
trditev: UNI-ULBF-ASTAT/analiza-variance#kvas-ssw
besedilo: »$$\begin{aligned}\sum n_i\bar y_i^2 &= 8 \cdot 400 + 10 \cdot 576 + 7 \cdot 441 \\ &= 12047,\end{aligned}$$ zato je $$\mathrm{SS}_W = 12223 - 12047 = 176.$$« -/
theorem kvas_ssw {y : (i : Fin 3) → Fin (nKv i) → ℝ} (h : Kvas y) : ∑ i, nKv i * pov (y i) ^ 2 = 8 * 400 + 10 * 576 + 7 * 441 ∧
    ∑ i, nKv i * pov (y i) ^ 2 = 12047 ∧ SSW y = 12223 - 12047 ∧ SSW y = 176 := by
  obtain ⟨-, -, -, -, -, q, w, -⟩ := kv_v h
  rw [q, w]; norm_num
example := kvas_ssw kvP_v

/-- Naloga 1 (a), SS_B: splošni obrazec in vrednost.
trditev: UNI-ULBF-ASTAT/analiza-variance#kvas-ssb
besedilo: »$$\begin{aligned}\mathrm{SS}_B &= \sum n_i\bar y_i^2 - N\bar y^2 \\ &= 12047 - \frac{547^2}{25} = 78{,}64.\end{aligned}$$« -/
theorem kvas_ssb : (∀ {k : ℕ} {n : Fin k → ℕ} (y : (i : Fin k) → Fin (n i) → ℝ), SSB y = ∑ i, n i * pov (y i) ^ 2 - vseh n * skupno y ^ 2) ∧
    ∀ {y : (i : Fin 3) → Fin (nKv i) → ℝ}, Kvas y → SSB y = 12047 - 547 ^ 2 / 25 ∧ SSB y = 78.64 := by
  refine ⟨SSB_eq, fun h => ?_⟩
  rw [(kv_v h).2.2.2.2.2.2.2.1]; norm_num
example := kvas_ssb.2 kvP_v

/-- Naloga 1 (a), test; kvantil je zaokrožen na 3,44, p-vrednost je rep pri F.
trditev: UNI-ULBF-ASTAT/analiza-variance#kvas-test
besedilo: »4. Srednja kvadrata: $\mathrm{MS}_B = \frac{78{,}64}{2} = 39{,}32$ in $\mathrm{MS}_W = \frac{176}{22} = 8$. 5. $F = \frac{39{,}32}{8} = 4{,}92 > 3{,}44$, zato $H_0$ zavrnemo ($p = 0{,}017$).« -/
theorem kvas_test {y : (i : Fin 3) → Fin (nKv i) → ℝ} (h : Kvas y) : MSB y = 78.64 / 2 ∧ MSB y = 39.32 ∧ MSW y = 176 / 22 ∧ MSW y = 8 ∧ Fst y = 39.32 / 8 ∧
    |Fst y - 4.92| ≤ 0.005 ∧ Fst y > 3.44 ∧ rep 2 22 3.445 < 0.05 ∧ 0.05 < rep 2 22 3.435 ∧ |rep 2 22 (Fst y) - 0.017| < 0.0005 := by
  obtain ⟨-, -, -, -, -, -, -, -, mw, mb⟩ := kv_v h
  have r : ∀ x : ℝ, 0 ≤ x → rep 2 22 x = ((1 + x / 11) ^ 11)⁻¹ := fun x hx => by
    have := rep2s (m := 11) (by norm_num) hx
    norm_num at this ⊢; exact this
  rw [Fst, mw, mb, r _ (by norm_num), r _ (by norm_num), r _ (by norm_num)]
  refine ⟨by norm_num, rfl, by norm_num, rfl, rfl, by rw [abs_le]; norm_num, by norm_num, by norm_num, by norm_num, by rw [abs_lt]; norm_num⟩
example := kvas_test kvP_v

/-- Naloga 1 (b).
trditev: UNI-ULBF-ASTAT/analiza-variance#kvas-eta
besedilo: »$\eta^2 = \frac{78{,}64}{78{,}64 + 176} = 0{,}31$: sev pojasni slabo tretjino razpršenosti.« -/
theorem kvas_eta {y : (i : Fin 3) → Fin (nKv i) → ℝ} (h : Kvas y) : eta2 y = 78.64 / (78.64 + 176) ∧ |eta2 y - 0.31| < 0.005 ∧ eta2 y < 1 / 3 := by
  have e : eta2 y = 78.64 / (78.64 + 176) := by rw [eta2, razcep, (kvas_ssb.2 h).2, (kvas_ssw h).2.2.2]
  rw [e]; exact ⟨rfl, by rw [abs_lt]; norm_num, by norm_num⟩
example := kvas_eta kvP_v

/-- Naloga 1 (c), par B in A.
trditev: UNI-ULBF-ASTAT/analiza-variance#kvas-ba
besedilo: »$$t = \frac{4}{\sqrt{8\left(\frac18 + \frac1{10}\right)}} = 2{,}98,$$ kar je več kot $2{,}59$.« -/
theorem kvas_ba {y : (i : Fin 3) → Fin (nKv i) → ℝ} (h : Kvas y) : tst (pov (y 1) - pov (y 0)) (MSW y) 8 10 = 4 / √(8 * (1 / 8 + 1 / 10)) ∧
    |tst (pov (y 1) - pov (y 0)) (MSW y) 8 10 - 2.98| < 0.005 ∧ tst (pov (y 1) - pov (y 0)) (MSW y) 8 10 > 2.59 := by
  obtain ⟨a, b, -, -, -, -, -, -, mw, -⟩ := kv_v h
  have q := kolicnik (d := 4) (x := 8 * (1 / 8 + 1 / 10)) (a := 2.975) (b := 2.985) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [tst, mw, a, b, show (24 - 20 : ℝ) = 4 by norm_num]
  exact ⟨rfl, meja (by linarith) (by linarith), by linarith⟩
example := kvas_ba kvP_v

/-- Naloga 1 (c), para B, C in C, A.
trditev: UNI-ULBF-ASTAT/analiza-variance#kvas-drugi
besedilo: »$$t = \frac{3}{\sqrt{8\left(\frac1{10} + \frac17\right)}} = 2{,}15,$$ $$t = \frac{1}{\sqrt{8\left(\frac18 + \frac17\right)}} = 0{,}68.$$ Oba sta pod mejo.« -/
theorem kvas_drugi {y : (i : Fin 3) → Fin (nKv i) → ℝ} (h : Kvas y) : tst (pov (y 1) - pov (y 2)) (MSW y) 10 7 = 3 / √(8 * (1 / 10 + 1 / 7)) ∧
    |tst (pov (y 1) - pov (y 2)) (MSW y) 10 7 - 2.15| < 0.005 ∧ tst (pov (y 1) - pov (y 2)) (MSW y) 10 7 < 2.59 ∧
    tst (pov (y 2) - pov (y 0)) (MSW y) 8 7 = 1 / √(8 * (1 / 8 + 1 / 7)) ∧ |tst (pov (y 2) - pov (y 0)) (MSW y) 8 7 - 0.68| < 0.005 ∧
    tst (pov (y 2) - pov (y 0)) (MSW y) 8 7 < 2.59 := by
  obtain ⟨a, b, c, -, -, -, -, -, mw, -⟩ := kv_v h
  have q := kolicnik (d := 3) (x := 8 * (1 / 10 + 1 / 7)) (a := 2.145) (b := 2.155) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have r := kolicnik (d := 1) (x := 8 * (1 / 8 + 1 / 7)) (a := 0.675) (b := 0.685) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [tst, tst, mw, a, b, c, show (24 - 21 : ℝ) = 3 by norm_num, show (21 - 20 : ℝ) = 1 by norm_num]
  exact ⟨rfl, meja (by linarith) (by linarith), by linarith, rfl, meja (by linarith) (by linarith), by linarith⟩
example := kvas_drugi kvP_v

/-- Naloga 1 (d), interval zaupanja.
trditev: UNI-ULBF-ASTAT/analiza-variance#kvas-interval
besedilo: »Standardna napaka razlike je imenovalec iz točke 7, torej $\sqrt{1{,}8} = 1{,}34$, polovica širine $2{,}59 \cdot 1{,}34 = 3{,}47$. Interval je $4 \pm 3{,}47$, torej $[0{,}53;\; 7{,}47]\,\mathrm{g/L}$. 10. Odgovor: dokazano se razlikujeta samo seva B in A. Interval ne vsebuje ničle, kar se ujema s testom.« -/
theorem kvas_interval : (8 * (1 / 8 + 1 / 10) : ℝ) = 1.8 ∧ |√1.8 - 1.34| < 0.005 ∧ |2.59 * √1.8 - 3.47| < 0.005 ∧ |(4 - 2.59 * √1.8) - 0.53| < 0.005 ∧
    |(4 + 2.59 * √1.8) - 7.47| < 0.005 ∧ (0 : ℝ) ∉ Icc (4 - 2.59 * √1.8) (4 + 2.59 * √1.8) := by
  have q := koren (q := 1) (x := 1.8) (a := 1.3415) (b := 1.34165) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [one_mul] at q
  refine ⟨by norm_num, meja (by linarith) (by linarith), meja (by linarith) (by linarith), meja (by linarith) (by linarith), meja (by linarith) (by linarith), fun h => ?_⟩
  linarith [h.1]

/-- Naloga 2 (b), oklepaj v mešanem členu.
trditev: UNI-ULBF-ASTAT/analiza-variance#naloga-razcep
besedilo: »$$2\sum_i(\bar y_i - \bar y)\left(\sum_j y_{ij} - n_i\bar y_i\right).$$ Oklepaj je nič po definiciji povprečja, zato trditev velja.« -/
theorem naloga_razcep {k : ℕ} {n : Fin k → ℕ} (y : (i : Fin k) → Fin (n i) → ℝ) : (∀ i, ∑ j, y i j - n i * pov (y i) = 0) ∧
    SST y = SSB y + SSW y + 2 * ∑ i, (pov (y i) - skupno y) * (∑ j, y i j - n i * pov (y i)) ∧ SST y = SSB y + SSW y := by
  have a : ∀ i, ∑ j, y i j - n i * pov (y i) = 0 := fun i => sub_eq_zero.2 (vs_pov _)
  exact ⟨a, by simp only [a, mul_zero, Finset.sum_const_zero, add_zero]; exact razcep y, razcep y⟩

/-- Naloga 2 (c), nepristranskost brez pogoja o μ_i.
trditev: UNI-ULBF-ASTAT/analiza-variance#naloga-msw
besedilo: »$$\begin{aligned}E(\mathrm{SS}_W) &= \sigma^2\sum_i(n_i - 1) \\ &= (N - k)\sigma^2.\end{aligned}$$ Delimo z $N - k$ in dobimo $E(\mathrm{MS}_W) = \sigma^2$. Vrednosti $\mu_i$ nismo nikjer uporabili.« -/
theorem naloga_msw {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {k : ℕ} {n : Fin k → ℕ} (hn : ∀ i, 2 ≤ n i) (hk : 0 < k)
    (μ : Fin k → ℝ) (σ : ℝ) {ε : (Σ i, Fin (n i)) → Ω → ℝ} (h : Odkloni P ε (σ ^ 2)) : (∀ i, ∫ ω, s2 (fun j => Ym μ ε i j ω) ∂P = σ ^ 2) ∧
    (∀ ω, SSW (fun i j => Ym μ ε i j ω) = ∑ i, ((n i : ℝ) - 1) * s2 fun j => Ym μ ε i j ω) ∧
    ∫ ω, SSW (fun i j => Ym μ ε i j ω) ∂P = σ ^ 2 * ∑ i, ((n i : ℝ) - 1) ∧ σ ^ 2 * ∑ i, ((n i : ℝ) - 1) = (vseh n - k) * σ ^ 2 ∧
    ∫ ω, MSW (fun i j => Ym μ ε i j ω) ∂P = σ ^ 2 := by
  have hn' : ∀ i, 0 < n i := fun i => by have := hn i; omega
  have h1 : ∀ i, (0 : ℝ) < n i - 1 := fun i => by have : (2 : ℝ) ≤ n i := by exact_mod_cast hn i
                                                  linarith
  have e : σ ^ 2 * ∑ i, ((n i : ℝ) - 1) = (vseh n - k) * σ ^ 2 := by rw [Finset.sum_sub_distrib, ← vseh_r]; simp; ring
  have s : ∀ i (x : Fin (n i) → ℝ), SK x = ((n i : ℝ) - 1) * s2 x := fun i x => by have := h1 i; rw [SK, s2]; field_simp
  have hv : k < vseh n := by
    have : ∑ _i : Fin k, 2 ≤ ∑ i, n i := Finset.sum_le_sum fun i _ => hn i
    simp at this; rw [vseh]; omega
  refine ⟨fun i => ?_, fun ω => by rw [SSW_SK]; exact Finset.sum_congr rfl fun i _ => s i _, by rw [e]; exact (E_SSW hn' μ h).2, e, (pricakovani μ σ).1 hn' hv h⟩
  have a := (E_SSW hn' μ h).1 i
  simp only [s i] at a
  rw [integral_const_mul] at a
  exact mul_left_cancel₀ (h1 i).ne' a

example := naloga_msw (P := nP _) (k := 3) (n := fun _ => 5) (by simp) (by norm_num) (fun i => i) 1 (ε := fun i ω => ω i) (by rw [one_pow]; exact nP_odk _)

/-- Naloga 2 (d): dve jezeri v vsaki od treh skupin.
trditev: UNI-ULBF-ASTAT/analiza-variance#psevdoreplikacija
besedilo: »Ostane $N = 6$ vrednosti in $N - k = 3$ prostostne stopnje. 9. Odgovor: vrednost $57$ je psevdoreplikacija« -/
theorem psevdoreplikacija : vseh (fun _ : Fin 3 => 2) = 6 ∧ 6 - 3 = 3 ∧ vseh (fun _ : Fin 3 => 2 * 10) - 3 = 57 := by simp [vseh]

/-- Priča za dve skupini po pet: povprečji 12 in 15, odkloni ±2, ±1, 0. -/
def dveP : (i : Fin 2) → Fin ((fun _ => 5) i) → ℝ := ![![10, 11, 12, 13, 14], ![13, 14, 15, 16, 17]]

/-- Naloga 3 (a), vmesni koraki in F = t² pri dveh enako velikih skupinah.
trditev: UNI-ULBF-ASTAT/analiza-variance#f-t2
besedilo: »$$t^2 = \frac{d^2}{s_p^2 \cdot \frac2n} = \frac{n d^2}{2\,\mathrm{MS}_W} = \frac{\mathrm{MS}_B}{\mathrm{MS}_W} = F.$$« -/
theorem f_t2 {n : ℕ} (hn : 2 ≤ n) (y : (i : Fin 2) → Fin ((fun _ => n) i) → ℝ) (d sp2 : ℝ) (hd : d = pov (y 0) - pov (y 1)) (hs : sp2 = SSW y / (2 * n - 2)) :
    sp2 = MSW y ∧ tst d sp2 n n ^ 2 = d ^ 2 / (sp2 * (2 / n)) ∧ d ^ 2 / (sp2 * (2 / n)) = n * d ^ 2 / (2 * MSW y) ∧ n * d ^ 2 / (2 * MSW y) = MSB y / MSW y ∧
    MSB y / MSW y = Fst y := by
  have h0 : (0 : ℝ) < n := by have : 0 < n := by omega
                              exact_mod_cast this
  have h2 : (0 : ℝ) < 2 * n - 2 := by have : (2 : ℝ) ≤ n := by exact_mod_cast hn
                                      linarith
  have e : sp2 = MSW y := by rw [hs, MSW]; congr 1; simp [vseh]
  have hw : 0 ≤ SSW y := Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun _ _ => sq_nonneg _
  have p : 0 ≤ sp2 := by rw [hs]; positivity
  have b : MSB y = n * d ^ 2 / 2 := by
    rw [MSB, SSB, skupno_enake (by omega), pov, Fin.sum_univ_two, Fin.sum_univ_two, hd]; norm_num; ring
  refine ⟨e, ?_, ?_, ?_, by rw [Fst]⟩
  · rw [tst, div_pow, Real.sq_sqrt (by positivity)]; congr 2; ring
  · rw [e]
    rcases eq_or_ne (MSW y) 0 with z | z
    · rw [z]; simp
    · field_simp
  · rw [b]
    rcases eq_or_ne (MSW y) 0 with z | z
    · rw [z]; simp
    · field_simp

example := f_t2 (n := 5) (by norm_num) dveP (pov (dveP 0) - pov (dveP 1)) (SSW dveP / (2 * (5 : ℕ) - 2)) rfl rfl

/-- Naloga 3 (a), odkloni povprečij in SS_B.
trditev: UNI-ULBF-ASTAT/analiza-variance#dve-skupini-ssb
besedilo: »$$\mathrm{SS}_B = n\left(\frac{d^2}{4} + \frac{d^2}{4}\right) = \frac{n d^2}{2}.$$ Ker je $k - 1 = 1$, je to tudi $\mathrm{MS}_B$.« -/
theorem dve_ssb {n : ℕ} (hn : 0 < n) (y : (i : Fin 2) → Fin ((fun _ => n) i) → ℝ) (d : ℝ) (hd : d = pov (y 0) - pov (y 1)) :
    skupno y = (pov (y 0) + pov (y 1)) / 2 ∧ pov (y 0) - skupno y = d / 2 ∧ pov (y 1) - skupno y = -(d / 2) ∧ SSB y = n * (d ^ 2 / 4 + d ^ 2 / 4) ∧
    SSB y = n * d ^ 2 / 2 ∧ MSB y = n * d ^ 2 / 2 := by
  have s : skupno y = (pov (y 0) + pov (y 1)) / 2 := by rw [skupno_enake hn, pov, Fin.sum_univ_two]; norm_num
  have b : SSB y = n * d ^ 2 / 2 := by rw [SSB, s, Fin.sum_univ_two, hd]; ring
  exact ⟨s, by rw [s, hd]; ring, by rw [s, hd]; ring, by rw [b]; ring, b, by rw [MSB, b]; norm_num⟩

example := dve_ssb (n := 5) (by norm_num) dveP (pov (dveP 0) - pov (dveP 1)) rfl

/-- Naloga 3 (b): povprečji 12 in 15, vsoti kvadratov odklonov 10; F = 9 = t², zavrnitev po obeh testih.
trditev: UNI-ULBF-ASTAT/analiza-variance#kupci
besedilo: »$\mathrm{MS}_W = \frac{10 + 10}{8} = 2{,}5$. Potem je $|t| = \frac{3}{\sqrt{2{,}5 \cdot 0{,}4}} = 3$ in $F = \frac{5 \cdot 9}{2 \cdot 2{,}5} = 9 = 3^2$. 6. $3 > 2{,}306$, zato $H_0$ zavrnemo. Enako da $F$: kritična vrednost je $2{,}306^2 = 5{,}32$ in $9 > 5{,}32$.« -/
theorem kupci (y : (i : Fin 2) → Fin ((fun _ => 5) i) → ℝ) (h1 : pov (y 0) = 12) (h2 : pov (y 1) = 15) (h3 : ∀ i, SK (y i) = 10) : MSW y = (10 + 10) / 8 ∧
    MSW y = 2.5 ∧ |tst (pov (y 0) - pov (y 1)) (MSW y) 5 5| = 3 / √(2.5 * 0.4) ∧ |tst (pov (y 0) - pov (y 1)) (MSW y) 5 5| = 3 ∧ Fst y = 5 * 9 / (2 * 2.5) ∧
    Fst y = 9 ∧ (9 : ℝ) = 3 ^ 2 ∧ (3 : ℝ) > 2.306 ∧ |(2.306 ^ 2 : ℝ) - 5.32| < 0.005 ∧ (9 : ℝ) > 2.306 ^ 2 := by
  have w : SSW y = 20 := by rw [SSW_SK, Fin.sum_univ_two, h3, h3]; norm_num
  have mw : MSW y = 2.5 := by rw [MSW, w]; norm_num [vseh]
  have b : MSB y = 22.5 := by rw [(dve_ssb (by norm_num) y _ rfl).2.2.2.2.2, h1, h2]; norm_num
  have s : √(2.5 * 0.4 : ℝ) = 1 := by rw [show (2.5 * 0.4 : ℝ) = 1 by norm_num, Real.sqrt_one]
  have t : |tst (pov (y 0) - pov (y 1)) (MSW y) 5 5| = 3 / √(2.5 * 0.4) := by
    rw [tst, h1, h2, mw, show (2.5 * (1 / 5 + 1 / 5) : ℝ) = 2.5 * 0.4 by norm_num, s]; norm_num
  have f : Fst y = 9 := by rw [Fst, b, mw]; norm_num
  exact ⟨by rw [mw]; norm_num, mw, t, by rw [t, s]; norm_num, by rw [f]; norm_num, f, by norm_num, by norm_num, by rw [abs_lt]; norm_num, by norm_num⟩

/-- Lastnosti priče za dve skupini.
pomozno -/
theorem dveP_v : pov (dveP 0) = 12 ∧ pov (dveP 1) = 15 ∧ ∀ i, SK (dveP i) = 10 := by
  have a : pov (dveP 0) = 12 := by simp [pov, dveP, Fin.sum_univ_five]; norm_num
  have b : pov (dveP 1) = 15 := by simp [pov, dveP, Fin.sum_univ_five]; norm_num
  refine ⟨a, b, fun i => ?_⟩
  fin_cases i
  · change SK (dveP 0) = 10; rw [SK, a]; simp [dveP, Fin.sum_univ_five]; norm_num
  · change SK (dveP 1) = 10; rw [SK, b]; simp [dveP, Fin.sum_univ_five]; norm_num

example := kupci dveP dveP_v.1 dveP_v.2.1 dveP_v.2.2

/-- Naloga 3 (c): dvostranski dogodek za t je desnostranski za t², zato sta verjetnosti enaki.
trditev: UNI-ULBF-ASTAT/analiza-variance#dvostranski
besedilo: »Pogoj $|t| \geq c$ je isto kot $t^2 \geq c^2$. Velik pozitivni in velik negativni $t$ se preslikata v isti desni rep porazdelitve $F$« -/
theorem dvostranski {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (T : Ω → ℝ) {c : ℝ} (hc : 0 ≤ c) : (∀ t : ℝ, c ≤ |t| ↔ c ^ 2 ≤ t ^ 2) ∧
    {ω | c ≤ |T ω|} = {ω | c ≤ T ω} ∪ {ω | T ω ≤ -c} ∧ P {ω | c ≤ |T ω|} = P {ω | c ^ 2 ≤ T ω ^ 2} := by
  have a : ∀ t : ℝ, c ≤ |t| ↔ c ^ 2 ≤ t ^ 2 := fun t => by rw [← sq_abs t, pow_le_pow_iff_left₀ hc (abs_nonneg t) two_ne_zero]
  refine ⟨a, ?_, by simp only [a]⟩
  ext ω; simp only [mem_ofPred_eq, mem_union, le_abs]
  exact or_congr Iff.rfl ⟨fun h => by linarith, fun h => by linarith⟩
example := dvostranski (uP 1) (fun ω => ω 0) zero_le_one

/-! ## Bolj natančno in Preveri se -/

/-- Geometrijski pogled: skupna povprečja, skupinski odkloni in reziduali so paroma pravokotni, vsota kvadratov je Pitagorov izrek.
trditev: UNI-ULBF-ASTAT/analiza-variance#pitagora
besedilo: »Razcep vsote kvadratov je Pitagorov izrek« -/
theorem pitagora {k : ℕ} {n : Fin k → ℕ} (y : (i : Fin k) → Fin (n i) → ℝ) : ∑ i, ∑ _j : Fin (n i), skupno y * (pov (y i) - skupno y) = 0 ∧
    ∑ i, ∑ j, skupno y * (y i j - pov (y i)) = 0 ∧ ∑ i, ∑ j, (pov (y i) - skupno y) * (y i j - pov (y i)) = 0 ∧
    ∑ i, ∑ j, y i j ^ 2 = ∑ i, ∑ _j : Fin (n i), skupno y ^ 2 + ∑ i, ∑ _j : Fin (n i), (pov (y i) - skupno y) ^ 2 + ∑ i, ∑ j, (y i j - pov (y i)) ^ 2 := by
  refine ⟨?_, by simp only [← Finset.mul_sum, odk0, mul_zero, Finset.sum_const_zero], by simp only [← Finset.mul_sum, odk0, mul_zero, Finset.sum_const_zero], ?_⟩
  · have := (prostostne y).1
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    calc _ = skupno y * ∑ i, n i * (pov (y i) - skupno y) := by rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by ring
      _ = 0 := by rw [this, mul_zero]
  · have a := ssw_mnozenje y
    have b := SSB_eq y
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    rw [SSW] at a; rw [SSB] at b
    rw [← Finset.sum_mul, ← vseh_r]; linarith

/-- Preveri se: gojišča; povratna informacija po vrsti: MS_B, MS_W, F.
trditev: UNI-ULBF-ASTAT/analiza-variance#kviz-gojisca
besedilo: »$\mathrm{MS}_B = \frac{54}{3} = 18$, $\mathrm{MS}_W = \frac{48}{16} = 3$, $F = \frac{18}{3} = 6$.« -/
theorem kviz_gojisca (y : (i : Fin 4) → Fin ((fun _ => 5) i) → ℝ) (hB : SSB y = 54) (hW : SSW y = 48) : MSB y = 54 / 3 ∧ MSB y = 18 ∧ MSW y = 48 / 16 ∧
    MSW y = 3 ∧ Fst y = 18 / 3 ∧ Fst y = 6 := by
  have a : MSB y = 18 := by rw [MSB, hB]; norm_num
  have b : MSW y = 3 := by rw [MSW, hW]; norm_num [vseh]
  rw [Fst, a, b]; norm_num

/-- Priča za gojišča. -/
noncomputable def goj : (i : Fin 4) → Fin ((fun _ => 5) i) → ℝ := fun i => ![gm i + 3, gm i - 1, gm i - 1, gm i - 1, gm i]
where /-- Povprečja priče. -/ gm : Fin 4 → ℝ := ![14 / 5, -7 / 5, -4 / 5, -3 / 5]

/-- Lastnosti priče za gojišča.
pomozno -/
theorem goj_v : SSB goj = 54 ∧ SSW goj = 48 := by
  have p : ∀ i, pov (goj i) = goj.gm i := fun i => by simp only [pov, goj, Fin.sum_univ_five]; simp; ring
  constructor
  · rw [SSB_enake (by norm_num), show (fun i => pov (goj i)) = goj.gm from funext p, SK, pov]; simp [Fin.sum_univ_four, goj.gm]; norm_num
  · have : ∀ i, SK (goj i) = 12 := fun i => by rw [SK, p]; simp [goj, Fin.sum_univ_five]; norm_num
    rw [SSW_SK, Fin.sum_univ_four, this, this, this, this]; norm_num

example := kviz_gojisca goj goj_v.1 goj_v.2

/-- Preveri se: filtri, prostostne stopnje.
trditev: UNI-ULBF-ASTAT/analiza-variance#kviz-filtri
besedilo: »$47$ je $N - 1$, torej za vse skupaj. Znotraj skupin je $48 - 4 = 44$, kot je zapisal.« -/
theorem kviz_filtri : vseh (fun _ : Fin 4 => 12) = 48 ∧ 48 - 1 = 47 ∧ 48 - 4 = 44 := by simp [vseh]

/-- Preveri se: manjša razpršenost znotraj skupin pri istih povprečjih in velikostih da večji F.
trditev: UNI-ULBF-ASTAT/analiza-variance#kviz-razprsenost
besedilo: »Povprečja in velikosti skupin so enaki, zato je $\mathrm{MS}_B$ enak. V P so meritve bližje povprečjem, $\mathrm{MS}_W$ je manjši in $F$ večji.« -/
theorem kviz_razprsenost {n : Fin 3 → ℕ} (y z : (i : Fin 3) → Fin (n i) → ℝ) (hp : ∀ i, pov (y i) = pov (z i)) (hb : 0 < SSB y) (hN : 3 < vseh n)
    (hw0 : 0 < SSW y) (hw : SSW y < SSW z) : MSB y = MSB z ∧ MSW y < MSW z ∧ Fst z < Fst y := by
  have hs : skupno y = skupno z := by simp only [skupno, vs_pov, hp]
  have b : MSB y = MSB z := by simp only [MSB, SSB, hp, hs]
  have hN' : (0 : ℝ) < vseh n - (3 : ℕ) := by have : (3 : ℝ) < vseh n := by exact_mod_cast hN
                                              push_cast; linarith
  have m : MSW y < MSW z := by rw [MSW, MSW]; gcongr
  have p : 0 < MSW y := by rw [MSW]; positivity
  have q : 0 < MSB y := by rw [MSB]; norm_num; exact hb
  refine ⟨b, m, ?_⟩
  rw [Fst, Fst, ← b]; gcongr

example := kviz_razprsenost trg (raztegni 3 trg) (fun i => ((raztegni_v 3 trg).1 i).symm) (by rw [trg_v.2.2.2.1]; norm_num) (by simp [vseh]) (by rw [trg_v.2.2.1]; norm_num)
  (by rw [(raztegni_v 3 trg).2.2, trg_v.2.2.1]; norm_num)

/-- Preveri se: oglasi in HSD = 20.
trditev: UNI-ULBF-ASTAT/analiza-variance#kviz-oglasi
besedilo: »Primerjamo razlike s $\mathrm{HSD} = 20\,€$: $30 > 20$ je značilna, $15 < 20$ ni.« -/
theorem kviz_oglasi : (340 - 310 : ℝ) = 30 ∧ (30 : ℝ) > 20 ∧ (340 - 325 : ℝ) = 15 ∧ (325 - 310 : ℝ) = 15 ∧ (15 : ℝ) < 20 := by norm_num

end Evklid.Lekcije.UNI_ULBF_ASTAT.AnalizaVariance
