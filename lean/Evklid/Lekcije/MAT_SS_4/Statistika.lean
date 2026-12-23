/-
vir: content/lessons/MAT-SS-4/statistika.md
sha256: f2a4a20fd8b732fb7463eb52ab074403588ad293f3838c585e40ecf5f4e1fae3
Model: podatki x₁, …, x_N so funkcija `Fin N → ℝ` ali seznam; `enako N` je verjetnostna mera, pri kateri je vsak podatek
enako verjeten (1/N), zato je x̄ njena pričakovana vrednost in σ² njena varianca (Mathlib). Mediana je srednji element
urejene permutacije podatkov. X je normalno porazdeljena slučajna spremenljivka z gostoto f (`Nor μ σ`, Mathlibova
`gaussianReal`), Φ(z) = ∫₀ᶻ φ. Standardizacija, tabelne vrednosti Φ(0,5), Φ(1), Φ(1,25), Φ(1,5), Φ(1,75), Φ(2), Φ(3) in
pravilo 68–95–99,7 so dokazani (Taylorjev razvoj z oceno napake); računi v lekciji uporabljajo na štiri mesta zaokrožene
vrednosti, izreki povejo tudi, koliko prava verjetnost odstopa. Enote (h, g, minute) so izpuščene.
Ni v Leanu: histogram, simulacija, škatla z brki (risba), pravilo za osamelce kot dogovor (dokazane so le meje in
primerjave), vzorčni odklon in navodila za računalo, besedne razlage (premisli, ustna vprašanja, »Iz vsakdanjega
življenja«, zadnje vprašanje v Preveri se), besedila nalog z danimi podatki, vprašanja, ponujeni odgovori in točkovanje.
Opomba: `varianca_nenegativna` velja tudi pri N = 0, a le zaradi Leanovega dogovora x/0 = 0 (varianca 0);
v lekciji je N ≥ 1.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_4.Statistika

open Real MeasureTheory Set ProbabilityTheory

/-! ## Uvod in Razlaga 1: igrice (10 dijakov) -/

/-- Uvod: podatki o igranju (minute), urejeni po velikosti. -/
def igrice : List ℕ := [20, 30, 30, 40, 40, 40, 50, 60, 90, 400]

/-- Razlaga 1: aritmetična sredina je edino število m, pri katerem N enakih deležev m sestavi vsoto vseh podatkov (»minute
zložimo na kup in razdelimo na enake dele«): N·m = x₁ + … + x_N natanko tedaj, ko m = (x₁ + … + x_N)/N.
trditev: MAT-SS-4/statistika#sredina-formula
besedilo: »$\bar x = \frac{x_1 + x_2 + \dots + x_N}{N}$« -/
theorem sredina_formula (N : ℕ) (hN : 1 ≤ N) (x : Fin N → ℝ) (m : ℝ) :
    ∑ _i : Fin N, m = ∑ i, x i ↔ m = (∑ i, x i) / N := by
  have : (N : ℝ) ≠ 0 := by positivity
  rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, eq_div_iff this, mul_comm]
example := sredina_formula 3 (by norm_num) (![1, 2, 6]) 3

/-- Uvod in Razlaga 1: vsota je 800, x̄ = 800 : 10 = 80; več kot 80 minut igrata le dva od desetih.
trditev: MAT-SS-4/statistika#igrice-sredina
besedilo: »Za igrice: $\bar x = 800 : 10 = 80$ minut.« -/
theorem igrice_sredina : igrice.sum = 800 ∧ (800 : ℝ) / 10 = 80 ∧ igrice.length = 10 ∧
    (igrice.filter (fun x => 80 < x)).length = 2 := by
  refine ⟨by decide, by norm_num, by decide, by decide⟩

/-- Razlaga 1: niz je urejen; na 5. in 6. mestu sta 40 in 40, zato Me = (40 + 40)/2 = 40.
trditev: MAT-SS-4/statistika#igrice-mediana
besedilo: »Pri igricah sta na 5. in 6. mestu $40$ in $40$, zato je $\mathrm{Me} = 40$ minut.« -/
theorem igrice_mediana : igrice.Pairwise (· ≤ ·) ∧ igrice.getD 4 0 = 40 ∧ igrice.getD 5 0 = 40 ∧
    ((40 : ℝ) + 40) / 2 = 40 := by
  refine ⟨by decide, by decide, by decide, by norm_num⟩

/-- Razlaga 1: modus je 40 (pojavi se 3-krat, vsak drug podatek redkeje).
trditev: MAT-SS-4/statistika#igrice-modus
besedilo: »Tretja mera je **modus** $\mathrm{Mo}$, najpogostejši podatek. Tu je to $40$.« -/
theorem igrice_modus : igrice.count 40 = 3 ∧ ∀ x ∈ igrice, x ≠ 40 → igrice.count x < igrice.count 40 := by
  decide

/-- Razlaga 1: če 400 zamenjamo s 4000, ostane niz urejen in mediana 40.
trditev: MAT-SS-4/statistika#igrice-4000
besedilo: »Mediana gleda le *vrstni red*: če $400$ zamenjamo s $4000$, ostane $40$.« -/
theorem igrice_4000 : [20, 30, 30, 40, 40, 40, 50, 60, 90, 4000].Pairwise (· ≤ ·) ∧
    [20, 30, 30, 40, 40, 40, 50, 60, 90, 4000].getD 4 0 = 40 ∧
    [20, 30, 30, 40, 40, 40, 50, 60, 90, 4000].getD 5 0 = 40 := by decide

/-- Razlaga 1: za urejene podatke x₀ ≤ x₁ ≤ … ≤ x_{N−1} je mediana povprečje podatkov z indeksoma ⌊(N−1)/2⌋ in ⌊N/2⌋ (pri lihem N je to
isti, srednji podatek); vsaj N/2 podatkov je ≤ Me in vsaj N/2 podatkov je ≥ Me.
trditev: MAT-SS-4/statistika#mediana-polovici
besedilo: »Vsaj polovica podatkov je manjših ali enakih mediani in vsaj polovica večjih ali enakih.« -/
theorem mediana_polovici (N : ℕ) (hN : 1 ≤ N) (x : ℕ → ℝ) (hx : ∀ i j, i ≤ j → j < N → x i ≤ x j) (Me : ℝ)
    (hMe : Me = (x ((N - 1) / 2) + x (N / 2)) / 2) :
    (N : ℝ) / 2 ≤ ((Finset.range N).filter (fun i => x i ≤ Me)).card ∧
    (N : ℝ) / 2 ≤ ((Finset.range N).filter (fun i => Me ≤ x i)).card := by
  have h := hx ((N - 1) / 2) (N / 2) (by omega) (by omega)
  have h1 : Finset.range ((N - 1) / 2 + 1) ⊆ (Finset.range N).filter (fun i => x i ≤ Me) := fun i hi => by
    have hi := Finset.mem_range.1 hi
    exact Finset.mem_filter.2 ⟨Finset.mem_range.2 (by omega), by linarith [hx i ((N - 1) / 2) (by omega) (by omega)]⟩
  have h2 : Finset.Ico (N / 2) N ⊆ (Finset.range N).filter (fun i => Me ≤ x i) := fun i hi => by
    have hi := Finset.mem_Ico.1 hi
    exact Finset.mem_filter.2 ⟨Finset.mem_range.2 hi.2, by linarith [hx (N / 2) i hi.1 hi.2]⟩
  have c1 := Finset.card_le_card h1
  have c2 := Finset.card_le_card h2
  rw [Finset.card_range] at c1
  rw [Nat.card_Ico] at c2
  constructor <;> rw [div_le_iff₀ (by norm_num)] <;> norm_cast <;> omega
/-- Predpostavke trditve `mediana_polovici` se dajo izpolniti (podatki 0, 1, 2, 3; Me = 1,5). -/
example := mediana_polovici 4 (by norm_num) (fun i => (i : ℝ)) (fun _ _ h _ => by exact_mod_cast h) 1.5 (by norm_num)

/-- Razlaga 1, premisli: 400 popravimo na 100: vsota 500, sredina 50, niz ostane urejen, mediana 40.
trditev: MAT-SS-4/statistika#igrice-100
besedilo: »Sredina pade z $80$ na $50$ minut (vsota je $500$), mediana ostane $40$. Mediana se ni spremenila, ker je $100$ še vedno največji podatek in vrstni red ostane enak.« -/
theorem igrice_100 : [20, 30, 30, 40, 40, 40, 50, 60, 90, 100].sum = 500 ∧ (500 : ℝ) / 10 = 50 ∧
    [20, 30, 30, 40, 40, 40, 50, 60, 90, 100].Pairwise (· ≤ ·) ∧
    [20, 30, 30, 40, 40, 40, 50, 60, 90, 100].getD 4 0 = 40 ∧
    [20, 30, 30, 40, 40, 40, 50, 60, 90, 100].getD 5 0 = 40 := by
  refine ⟨by decide, by norm_num, by decide, by decide, by decide⟩

/-! ## Razlaga 2: razpršenost -/

/-- Mera na N podatkih, pri kateri je vsak podatek enako verjeten (1/N). -/
noncomputable def enako (N : ℕ) : Measure (Fin N) := (N : ENNReal)⁻¹ • Measure.count

/-- Povprečje po enako verjetnih podatkih je vsota, deljena z N.
pomozno -/
theorem povp (N : ℕ) (g : Fin N → ℝ) : ∫ i, g i ∂(enako N) = (∑ i, g i) / N := by
  rw [enako, integral_smul_measure, integral_count]
  simp [div_eq_inv_mul]

/-- Razlaga 2: varianca (povprečni kvadrat odklona od pričakovane vrednosti) za N enako verjetnih podatkov je
((x₁ − x̄)² + … + (x_N − x̄)²)/N, kjer je x̄ njihova pričakovana vrednost (N ≥ 1, le tedaj je `enako N` verjetnostna mera).
trditev: MAT-SS-4/statistika#varianca-formula
besedilo: »$$\sigma^2 = \frac{(x_1 - \bar x)^2 + \dots + (x_N - \bar x)^2}{N}$$« -/
theorem varianca_formula (N : ℕ) (hN : 1 ≤ N) (x : Fin N → ℝ) :
    (∫ i, x i ∂(enako N)) = (∑ i, x i) / N ∧
    Var[x; enako N] = (∑ i, (x i - (∑ j, x j) / N) ^ 2) / N ∧ IsProbabilityMeasure (enako N) := by
  refine ⟨povp N x, ?_, ⟨?_⟩⟩
  · rw [variance_eq_integral (Measurable.of_discrete.aemeasurable), povp N x, povp]
  · have h : (N : ENNReal) ≠ 0 := by exact_mod_cast (show N ≠ 0 by omega)
    simp [enako, Measure.count_univ, ENNReal.inv_mul_cancel h (ENNReal.natCast_ne_top N)]
example := varianca_formula 3 (by norm_num) (![1, 2, 6])

/-- Razlaga 2 in Povzetek: standardni odklon je edino nenegativno število, katerega kvadrat je varianca: σ = √σ².
trditev: MAT-SS-4/statistika#sigma-koren
besedilo: »$$\sigma = \sqrt{\sigma^2}$$« -/
theorem sigma_koren (σ V : ℝ) (hV : 0 ≤ V) : (0 ≤ σ ∧ σ ^ 2 = V ↔ σ = √V) ∧ (0 ≤ σ → σ = √(σ ^ 2)) := by
  refine ⟨⟨fun ⟨h, e⟩ => by rw [← e, Real.sqrt_sq h], ?_⟩, fun h => (Real.sqrt_sq h).symm⟩
  rintro rfl; exact ⟨Real.sqrt_nonneg _, Real.sq_sqrt hV⟩
example := (sigma_koren 2 4 (by norm_num)).2 (by norm_num)

/-- Povzetek: σ² = (1/N)·Σ(xᵢ − x̄)²; enako je povprečje kvadratov minus kvadrat povprečja.
trditev: MAT-SS-4/statistika#varianca-povzetek
besedilo: »$$\sigma^2 = \frac{1}{N}\sum (x_i - \bar x)^2$$« -/
theorem varianca_povzetek (N : ℕ) (hN : 1 ≤ N) (x : Fin N → ℝ) :
    Var[x; enako N] = 1 / N * ∑ i, (x i - (∑ j, x j) / N) ^ 2 ∧
    Var[x; enako N] = (∑ i, x i ^ 2) / N - ((∑ i, x i) / N) ^ 2 := by
  have hn : (N : ℝ) ≠ 0 := by positivity
  rw [(varianca_formula N hN x).2.1]
  refine ⟨by ring, ?_⟩
  set m := (∑ j, x j) / N with hm
  have hs : ∑ j, x j = N * m := by rw [hm]; field_simp
  have : ∑ i, (x i - m) ^ 2 = ∑ i, x i ^ 2 - N * m ^ 2 := by
    simp only [sub_sq, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.sum_mul, ← Finset.mul_sum, hs]
    simp; ring
  rw [this]; field_simp
example := varianca_povzetek 3 (by norm_num) (![1, 2, 6])

/-- Ponovitev: standardni odklon N podatkov (koren variance) je √((1/N)·Σ(xᵢ − x̄)²).
trditev: MAT-SS-4/statistika#sigma-povzetek
besedilo: »$\sigma = \sqrt{\frac{1}{N}\sum (x_i - \bar x)^2}$ (priloga)« -/
theorem sigma_povzetek (N : ℕ) (hN : 1 ≤ N) (x : Fin N → ℝ) (σ : ℝ) :
    0 ≤ σ ∧ σ ^ 2 = Var[x; enako N] ↔ σ = √(1 / N * ∑ i, (x i - (∑ j, x j) / N) ^ 2) := by
  rw [(varianca_povzetek N hN x).1]
  exact (sigma_koren σ _ (by positivity)).1
example := sigma_povzetek 3 (by norm_num) (![1, 2, 6]) 1

/-- Razlaga 2 in ustno vprašanje 3: vsota odklonov od sredine je vedno 0:
Σ(xᵢ − x̄) = Nx̄ − Nx̄ = 0, kjer je x̄ = (Σxᵢ)/N in N ≥ 1.
trditev: MAT-SS-4/statistika#vsota-odklonov
besedilo: »Odklonov ne smemo kar sešteti, ker je njihova vsota vedno $0$: $(x_1 - \bar x) + \dots + (x_N - \bar x) = N\bar x - N\bar x = 0$.« -/
theorem vsota_odklonov (N : ℕ) (hN : N ≠ 0) (x : Fin N → ℝ) :
    ∑ i, (x i - (∑ j, x j) / N) = 0 := by
  rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  have : (N : ℝ) ≠ 0 := by exact_mod_cast hN
  field_simp
  ring

/-- Predpostavka trditve `vsota_odklonov` se da izpolniti (N = 5). -/
example : (5 : ℕ) ≠ 0 := by norm_num

/-- Predpostavke trditve `vsota_odklonov` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (5 : ℕ) ≠ 0 := by norm_num
  vsota_odklonov (hN := w)

/-- Razlaga 2 in ustno vprašanje 3: varianca je nenegativna (vsota kvadratov, deljena z N), σ = √σ² ≥ 0
in σ² = (√σ²)², torej koren vrne varianco.
trditev: MAT-SS-4/statistika#varianca-nenegativna
besedilo: »Kvadrati so vsi nenegativni, zato se ne izničijo« -/
theorem varianca_nenegativna (N : ℕ) (x : Fin N → ℝ) (m : ℝ) :
    0 ≤ (∑ i, (x i - m) ^ 2) / N ∧ 0 ≤ √((∑ i, (x i - m) ^ 2) / N) ∧
    (√((∑ i, (x i - m) ^ 2) / N)) ^ 2 = (∑ i, (x i - m) ^ 2) / N := by
  have h : 0 ≤ (∑ i, (x i - m) ^ 2) / N := by positivity
  exact ⟨h, Real.sqrt_nonneg _, Real.sq_sqrt h⟩

/-! ## Razlaga 3: kvartili, medkvartilni razmik, osamelci -/

/-- Razlaga 3: spodnja polovica 20, 30, 30, 40, 40 ima mediano Q₁ = 30, zgornja 40, 50, 60, 90, 400
mediano Q₃ = 60 (polovici skupaj sta ves niz).
trditev: MAT-SS-4/statistika#igrice-kvartili
besedilo: »Pri igricah je spodnja polovica $20, 30, 30, 40, 40$, torej $Q_1 = 30$; zgornja je $40, 50, 60, 90, 400$, torej $Q_3 = 60$.« -/
theorem igrice_kvartili : [20, 30, 30, 40, 40] ++ [40, 50, 60, 90, 400] = igrice ∧
    [20, 30, 30, 40, 40].getD 2 0 = 30 ∧ [40, 50, 60, 90, 400].getD 2 0 = 60 := by decide

/-- Razlaga 3: Q₃ − Q₁ = 30, 1,5·30 = 45, meja 60 + 45 = 105; 400 > 105 je osamelec (edini v nizu).
trditev: MAT-SS-4/statistika#igrice-osamelec
besedilo: »Igralec s $400$ minutami je osamelec.« -/
theorem igrice_osamelec : (60 : ℝ) - 30 = 30 ∧ (1.5 : ℝ) * 30 = 45 ∧ (60 : ℝ) + 45 = 105 ∧
    (105 : ℝ) < 400 ∧ igrice.filter (fun x => 105 < x) = [400] := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by decide⟩

/-! ## Razlaga 5: gostota normalne porazdelitve -/

/-- Razlaga 5: gostota normalne porazdelitve f(x) = 1/(σ√(2π))·e^(−(x−μ)²/(2σ²)). -/
noncomputable def f (μ σ x : ℝ) : ℝ := 1 / (σ * √(2 * π)) * Real.exp (-(x - μ) ^ 2 / (2 * σ ^ 2))

/-- Razlaga 5: predpis iz lekcije je Mathlibova gostota normalne porazdelitve z varianco σ² (σ > 0).
trditev: MAT-SS-4/statistika#f-je-gauss
besedilo: »Gostota je $$f(x) = \frac{1}{\sigma\sqrt{2\pi}}\, e^{-\frac{(x - \mu)^2}{2\sigma^2}}$$« -/
theorem f_je_gauss (μ σ : ℝ) (hσ : 0 < σ) :
    f μ σ = gaussianPDFReal μ (σ ^ 2).toNNReal := by
  funext x
  simp only [f, gaussianPDFReal, Real.coe_toNNReal _ (sq_nonneg σ)]
  congr 1
  rw [Real.sqrt_mul (by positivity) (σ ^ 2), Real.sqrt_sq hσ.le]
  field_simp

/-- Predpostavka σ > 0 (v `f_je_gauss`, `var_ne_zero`, `f_integrabilna`, `f_ploscina`, `f_pozitivna`,
`f_maksimum`) se da izpolniti (σ = 2). -/
example : (0 : ℝ) < 2 := by norm_num

/-- Predpostavke trditve `f_je_gauss` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 : ℝ) < 2 := by norm_num
  f_je_gauss (hσ := w)

/-- Pomožno: pri σ > 0 je varianca σ² različna od 0.
pomozno -/
theorem var_ne_zero (σ : ℝ) (hσ : 0 < σ) : (σ ^ 2).toNNReal ≠ 0 := by
  intro h
  rw [Real.toNNReal_eq_zero] at h
  nlinarith

/-- Pomožno: gostota je integrabilna.
pomozno -/
theorem f_integrabilna (μ σ : ℝ) (hσ : 0 < σ) : Integrable (f μ σ) := by
  rw [f_je_gauss μ σ hσ]; exact integrable_gaussianPDFReal _ _

/-- Razlaga 5: ploščina pod celo krivuljo je 1 (in Preveri se 1, pravilni odgovor).
trditev: MAT-SS-4/statistika#f-ploscina
besedilo: »ploščina pod celo krivuljo pa je $1$.« -/
theorem f_ploscina (μ σ : ℝ) (hσ : 0 < σ) : ∫ x, f μ σ x = 1 := by
  rw [f_je_gauss μ σ hσ]; exact integral_gaussianPDFReal_eq_one μ (var_ne_zero σ hσ)

/-- Predpostavke trditve `f_ploscina` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 : ℝ) < 2 := by norm_num
  f_ploscina (hσ := w)

/-- Preveri se 1: krivulja leži povsod nad osjo x (f > 0), zato je v μ ± 3σ ne seka.
trditev: MAT-SS-4/statistika#f-pozitivna
besedilo: »Krivulja leži povsod nad osjo $x$« -/
theorem f_pozitivna (μ σ x : ℝ) (hσ : 0 < σ) : 0 < f μ σ x := by
  unfold f; positivity

/-- Predpostavke trditve `f_pozitivna` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 : ℝ) < 2 := by norm_num
  f_pozitivna (hσ := w)

/-- Razlaga 5: krivulja je simetrična glede na x = μ: f(μ + t) = f(μ − t).
trditev: MAT-SS-4/statistika#f-simetricna
besedilo: »Krivulja je simetrična glede na $x = \mu$« -/
theorem f_simetricna (μ σ t : ℝ) : f μ σ (μ + t) = f μ σ (μ - t) := by
  unfold f; ring_nf

/-- Razlaga 5 (in Preveri se 1): maksimum je pri x = μ, kjer je f(μ) = 1/(σ√(2π)).
trditev: MAT-SS-4/statistika#f-maksimum
besedilo: »Krivulja je simetrična glede na $x = \mu$ in tam doseže maksimum.« -/
theorem f_maksimum (μ σ x : ℝ) (hσ : 0 < σ) : f μ σ x ≤ f μ σ μ ∧ f μ σ μ = 1 / (σ * √(2 * π)) := by
  constructor
  · unfold f
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    apply Real.exp_le_exp.mpr
    have : 0 ≤ (x - μ) ^ 2 / (2 * σ ^ 2) := by positivity
    simp only [sub_self, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, neg_zero, zero_div]
    rw [neg_div]; linarith
  · simp [f]

/-- Predpostavke trditve `f_maksimum` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 : ℝ) < 2 := by norm_num
  f_maksimum (hσ := w)

/-- Odvod gostote: f'(x) = −(x − μ)/σ² · f(x).
pomozno -/
theorem f_odvod (μ σ x : ℝ) (hσ : 0 < σ) : HasDerivAt (f μ σ) (-(x - μ) / σ ^ 2 * f μ σ x) x := by
  have h : HasDerivAt (fun x => -(x - μ) ^ 2 / (2 * σ ^ 2)) (-(x - μ) / σ ^ 2) x := by
    have := (((hasDerivAt_id x).sub_const μ).pow 2).neg.div_const (2 * σ ^ 2)
    convert this using 1
    norm_num [id]; field_simp
    rw [show (2 : ℕ) - 1 = 1 from rfl, pow_one]; simp only [id]; push_cast; ring
  have h2 := h.exp.const_mul (1 / (σ * √(2 * π)))
  unfold f; convert h2 using 1; ring

/-- Drugi odvod gostote: f''(x) = f(x)·((x − μ)² − σ²)/σ⁴.
pomozno -/
theorem f_drugi (μ σ x : ℝ) (hσ : 0 < σ) :
    HasDerivAt (deriv (f μ σ)) (f μ σ x * (((x - μ) ^ 2 - σ ^ 2) / σ ^ 4)) x := by
  rw [funext fun x => (f_odvod μ σ x hσ).deriv]
  have h : HasDerivAt (fun x => -(x - μ) / σ ^ 2) (-1 / σ ^ 2) x :=
    ((hasDerivAt_id x).sub_const μ).neg.div_const (σ ^ 2)
  convert h.mul (f_odvod μ σ x hσ) using 1
  field_simp; ring

/-- Ustno vprašanje 2: prevoja sta natanko pri x = μ − σ in x = μ + σ: f'' je tam 0, vmes negativen (konkavna), zunaj
pozitiven (konveksna).
trditev: MAT-SS-4/statistika#prevoja
besedilo: »Prevoja ima pri $x = \mu - \sigma$ in $x = \mu + \sigma$.« -/
theorem prevoja (μ σ x : ℝ) (hσ : 0 < σ) :
    (deriv (deriv (f μ σ)) x = 0 ↔ x = μ - σ ∨ x = μ + σ) ∧
    (deriv (deriv (f μ σ)) x < 0 ↔ μ - σ < x ∧ x < μ + σ) ∧
    (0 < deriv (deriv (f μ σ)) x ↔ x < μ - σ ∨ μ + σ < x) := by
  have e : deriv (deriv (f μ σ)) x = f μ σ x / σ ^ 4 * ((x - (μ - σ)) * (x - (μ + σ))) := by
    rw [(f_drugi μ σ x hσ).deriv]; ring
  have hc : 0 < f μ σ x / σ ^ 4 := div_pos (f_pozitivna μ σ x hσ) (by positivity)
  rw [e]
  refine ⟨?_, ?_, ?_⟩
  · rw [mul_eq_zero, mul_eq_zero, sub_eq_zero, sub_eq_zero]; simp [hc.ne']
  · rw [show ∀ b : ℝ, f μ σ x / σ ^ 4 * b < 0 ↔ b < 0 from fun b => ⟨fun h => by
      by_contra hb; push Not at hb; exact absurd h (not_lt.mpr (mul_nonneg hc.le hb)), mul_neg_of_pos_of_neg hc⟩, mul_neg_iff]
    constructor
    · rintro (h | h) <;> constructor <;> linarith [h.1, h.2]
    · intro h; left; constructor <;> linarith [h.1, h.2]
  · rw [mul_pos_iff_of_pos_left hc, mul_pos_iff]
    constructor
    · rintro (h | h)
      · right; linarith [h.1, h.2]
      · left; linarith [h.1, h.2]
    · rintro (h | h)
      · right; constructor <;> linarith
      · left; constructor <;> linarith
example := prevoja 20 2 18 (by norm_num)

/-- Razlaga 5: v prevojih x = μ ± σ je krivulja najbolj strma: |f'(x)| ≤ |f'(μ − σ)| = |f'(μ + σ)| za vsak x.
trditev: MAT-SS-4/statistika#najbolj-strma
besedilo: »**prevoja**, točki, v katerih je krivulja najbolj strma, pri $x = \mu - \sigma$ in $x = \mu + \sigma$.« -/
theorem najbolj_strma (μ σ x : ℝ) (hσ : 0 < σ) :
    |deriv (f μ σ) x| ≤ |deriv (f μ σ) (μ + σ)| ∧ |deriv (f μ σ) (μ - σ)| = |deriv (f μ σ) (μ + σ)| ∧
    deriv (deriv (f μ σ)) (μ - σ) = 0 ∧ deriv (deriv (f μ σ)) (μ + σ) = 0 := by
  have hA (y : ℝ) : |deriv (f μ σ) y| = 1 / (σ * √(2 * π)) / σ ^ 2 * (|y - μ| * exp (-(y - μ) ^ 2 / (2 * σ ^ 2))) := by
    rw [(f_odvod μ σ y hσ).deriv, abs_mul, abs_of_pos (f_pozitivna μ σ y hσ), abs_div, abs_neg,
      abs_of_pos (by positivity : 0 < σ ^ 2)]
    unfold f; ring
  refine ⟨?_, ?_, (prevoja μ σ _ hσ).1.mpr (Or.inl rfl), (prevoja μ σ _ hσ).1.mpr (Or.inr rfl)⟩
  · rw [hA, hA]
    refine mul_le_mul_of_nonneg_left ?_ (by positivity)
    rw [add_sub_cancel_left, abs_of_pos hσ, ← sq_abs (x - μ)]
    obtain ⟨t, ht⟩ : ∃ t, |x - μ| = t * σ := ⟨|x - μ| / σ, by field_simp⟩
    rw [ht, show -(t * σ) ^ 2 / (2 * σ ^ 2) = -(t ^ 2 / 2) by field_simp,
      show -σ ^ 2 / (2 * σ ^ 2) = (t ^ 2 - 1) / 2 + -(t ^ 2 / 2) by field_simp; ring, Real.exp_add]
    have h1 : t ≤ exp ((t ^ 2 - 1) / 2) := by
      nlinarith [Real.add_one_le_exp ((t ^ 2 - 1) / 2), sq_nonneg (t - 1)]
    have := mul_le_mul_of_nonneg_right h1 (mul_pos hσ (Real.exp_pos (-(t ^ 2 / 2)))).le
    linarith
  · rw [hA, hA, show μ - σ - μ = -σ by ring, add_sub_cancel_left, abs_neg, neg_sq]
example := najbolj_strma 20 2 18 (by norm_num)

/-- Ustno vprašanje 2: krivulja se na obeh straneh približuje osi x (f → 0 pri x → ±∞), a je nikoli ne doseže (f > 0).
trditev: MAT-SS-4/statistika#priblizuje
besedilo: »Krivulja leži povsod nad osjo $x$ in se ji na obeh straneh približuje, a je nikoli ne doseže.« -/
theorem priblizuje (μ σ : ℝ) (hσ : 0 < σ) : Filter.Tendsto (f μ σ) Filter.atTop (nhds 0) ∧
    Filter.Tendsto (f μ σ) Filter.atBot (nhds 0) ∧ ∀ x, 0 < f μ σ x := by
  have h : Filter.Tendsto (f μ σ) Filter.atTop (nhds 0) := by
    have a : Filter.Tendsto (fun x : ℝ => (x - μ) ^ 2 / (2 * σ ^ 2)) Filter.atTop Filter.atTop :=
      ((Filter.tendsto_pow_atTop two_ne_zero).comp (Filter.tendsto_atTop_add_const_right _ (-μ) Filter.tendsto_id)).atTop_div_const
        (by positivity)
    have b := (Real.tendsto_exp_neg_atTop_nhds_zero.comp a).const_mul (1 / (σ * √(2 * π)))
    rw [mul_zero] at b
    refine b.congr fun x => ?_
    simp only [Function.comp, f, neg_div]
  refine ⟨h, ?_, fun x => f_pozitivna μ σ x hσ⟩
  have a : Filter.Tendsto (fun x : ℝ => 2 * μ - x) Filter.atBot Filter.atTop :=
    Filter.tendsto_atTop_add_const_left _ _ Filter.tendsto_neg_atBot_atTop
  refine (h.comp a).congr fun x => ?_
  have := f_simetricna μ σ (μ - x)
  simp only [Function.comp]
  rw [show 2 * μ - x = μ + (μ - x) by ring, this]; congr 1; ring
example := priblizuje 20 2 (by norm_num)

/-- Preveri se 1: pri μ ± σ sta prevoja (f'' = 0), ne maksimum: f(μ ± σ) < f(μ); maksimum je samo pri x = μ.
trditev: MAT-SS-4/statistika#kviz1-prevoja
besedilo: »Pri $\mu \pm \sigma$ sta prevoja. Maksimum je na sredini, pri $x = \mu$.« -/
theorem kviz1_prevoja (μ σ x : ℝ) (hσ : 0 < σ) : deriv (deriv (f μ σ)) (μ + σ) = 0 ∧ deriv (deriv (f μ σ)) (μ - σ) = 0 ∧
    (x ≠ μ → f μ σ x < f μ σ μ) := by
  refine ⟨(prevoja μ σ _ hσ).1.mpr (Or.inr rfl), (prevoja μ σ _ hσ).1.mpr (Or.inl rfl), fun h => ?_⟩
  unfold f
  refine mul_lt_mul_of_pos_left (Real.exp_lt_exp.mpr ?_) (by positivity)
  have : 0 < (x - μ) ^ 2 / (2 * σ ^ 2) := by have := sub_ne_zero.mpr h; positivity
  rw [sub_self, neg_div]; norm_num; exact this
example := (kviz1_prevoja 20 2 22 (by norm_num)).2.2 (by norm_num)

/-- Razlaga 5: večji σ da nižjo krivuljo: za 0 < σ₁ < σ₂ je f_σ₂(μ) < f_σ₁(μ).
trditev: MAT-SS-4/statistika#f-nizja
besedilo: »Večji $\sigma$ pomeni širšo krivuljo, a tudi nižjo.« -/
theorem f_nizja (μ σ₁ σ₂ : ℝ) (h1 : 0 < σ₁) (h12 : σ₁ < σ₂) : f μ σ₂ μ < f μ σ₁ μ := by
  rw [(f_maksimum μ σ₂ μ (by linarith)).2, (f_maksimum μ σ₁ μ h1).2]
  have hs : 0 < √(2 * π) := Real.sqrt_pos.mpr (by positivity)
  apply one_div_lt_one_div_of_lt (by positivity)
  exact mul_lt_mul_of_pos_right h12 hs

/-- Predpostavke trditve `f_nizja` se dajo izpolniti (σ₁ = 1, σ₂ = 3). -/
example : (0 : ℝ) < 1 ∧ (1 : ℝ) < 3 := by norm_num

/-- Predpostavke trditve `f_nizja` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 : ℝ) < 1 ∧ (1 : ℝ) < 3 := by norm_num
  f_nizja (h1 := w.1) (h12 := w.2)

/-- Razlaga 5: večji σ da širšo krivuljo: za 0 < σ₁ < σ₂ je dovolj daleč od μ (|x − μ| > R)
f_σ₂(x) > f_σ₁(x), repa krivulje s σ₂ sta višja.
trditev: MAT-SS-4/statistika#f-sirsa
besedilo: »Večji $\sigma$ pomeni širšo krivuljo,« -/
theorem f_sirsa (μ σ₁ σ₂ : ℝ) (h1 : 0 < σ₁) (h12 : σ₁ < σ₂) :
    ∃ R : ℝ, ∀ x, R < |x - μ| → f μ σ₁ x < f μ σ₂ x := by
  have h2 : 0 < σ₂ := by linarith
  set c := 1 / (2 * σ₁ ^ 2) - 1 / (2 * σ₂ ^ 2) with hc
  have hc0 : 0 < c := by
    have : 1 / (2 * σ₂ ^ 2) < 1 / (2 * σ₁ ^ 2) :=
      one_div_lt_one_div_of_lt (by positivity) (by nlinarith)
    linarith
  refine ⟨√(σ₂ / σ₁ / c), fun x hx => ?_⟩
  have hpos : 0 < |x - μ| := lt_of_le_of_lt (Real.sqrt_nonneg _) hx
  have ht : σ₂ / σ₁ / c < (x - μ) ^ 2 := by
    have := (Real.sqrt_lt' hpos).mp hx
    rwa [sq_abs] at this
  set t := (x - μ) ^ 2 with htdef
  have htc : σ₂ / σ₁ < t * c := by rwa [div_lt_iff₀ hc0] at ht
  have hexp : σ₂ / σ₁ < exp (t * c) := by linarith [Real.add_one_le_exp (t * c)]
  rw [div_lt_iff₀ h1] at hexp
  have key : exp (-t / (2 * σ₂ ^ 2)) = exp (-t / (2 * σ₁ ^ 2)) * exp (t * c) := by
    rw [← Real.exp_add]; congr 1; rw [hc]; field_simp; ring
  unfold f
  rw [← htdef, key]
  have hs : 0 < √(2 * π) := Real.sqrt_pos.mpr (by positivity)
  have hE : 0 < exp (-t / (2 * σ₁ ^ 2)) := Real.exp_pos _
  rw [div_mul_eq_mul_div, div_mul_eq_mul_div, one_mul, one_mul,
    div_lt_div_iff₀ (by positivity) (by positivity)]
  have := mul_lt_mul_of_pos_left hexp (mul_pos hE hs)
  nlinarith

/-- Predpostavke trditve `f_sirsa` se dajo izpolniti (σ₁ = 1, σ₂ = 3). -/
example : (0 : ℝ) < 1 ∧ (1 : ℝ) < 3 := by norm_num

/-! ## Razlaga 6: standardizacija in Φ -/

/-- Razlaga 6: standardna gostota (μ = 0, σ = 1). -/
noncomputable def φ (x : ℝ) : ℝ := f 0 1 x

/-- Razlaga 6: Φ(z) je ploščina pod standardno krivuljo od 0 do z. -/
noncomputable def Φ (z : ℝ) : ℝ := ∫ x in (0 : ℝ)..z, φ x

/-- Predpostavke trditve `f_sirsa` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 : ℝ) < 1 ∧ (1 : ℝ) < 3 := by norm_num
  f_sirsa (h1 := w.1) (h12 := w.2)

/-- Pomožno: standardna gostota je soda, φ(−x) = φ(x).
pomozno -/
theorem φ_soda (x : ℝ) : φ (-x) = φ x := by
  have := f_simetricna 0 1 (-x)
  simp only [zero_add, zero_sub, neg_neg] at this
  exact this

/-- Pomožno: standardna gostota je integrabilna.
pomozno -/
theorem φ_integrabilna : Integrable φ := f_integrabilna 0 1 one_pos

/-- Razlaga 6: Φ(−z) = −Φ(z).
trditev: MAT-SS-4/statistika#liha
besedilo: »Za negativne $z$ velja $\Phi(-z) = -\Phi(z)$.« -/
theorem Φ_liha (z : ℝ) : Φ (-z) = -Φ z := by
  unfold Φ
  have h := intervalIntegral.integral_comp_neg (a := 0) (b := -z) φ
  simp only [neg_neg, neg_zero, φ_soda] at h
  rw [h, intervalIntegral.integral_symm]

/-- Razlaga 6: polovica ploščine je levo od μ = 0: ∫_{(−∞, 0]} φ = 0,5.
trditev: MAT-SS-4/statistika#polovica
besedilo: »Ker je polovica ploščine na vsaki strani $\mu$« -/
theorem polovica : ∫ x in Iic 0, φ x = 1 / 2 := by
  have hI := intervalIntegral.integral_Iic_add_Ioi (f := φ) (b := 0) (μ := volume)
    φ_integrabilna.integrableOn φ_integrabilna.integrableOn
  have h1 : ∫ x, φ x = 1 := f_ploscina 0 1 one_pos
  have hs := integral_comp_neg_Iic 0 φ
  simp only [neg_zero, φ_soda] at hs
  rw [h1, ← hs] at hI
  linarith

/-- Razlaga 6 (Povzetek): P(Z < z) = 0,5 + Φ(z) za standardno normalno Z.
trditev: MAT-SS-4/statistika#p-manj
besedilo: »$P(X < x) = 0{,}5 + \Phi(z)$« -/
theorem P_manj (z : ℝ) : ∫ x in Iic z, φ x = 1 / 2 + Φ z := by
  have h := intervalIntegral.integral_Iic_sub_Iic (f := φ) (a := 0) (b := z) (μ := volume)
    φ_integrabilna.integrableOn φ_integrabilna.integrableOn
  rw [polovica] at h
  unfold Φ; linarith

/-- Razlaga 6 (Povzetek): P(Z > z) = 0,5 − Φ(z).
trditev: MAT-SS-4/statistika#p-vec
besedilo: »$P(X > x) = 0{,}5 - \Phi(z)$« -/
theorem P_vec (z : ℝ) : ∫ x in Ioi z, φ x = 1 / 2 - Φ z := by
  have hI := intervalIntegral.integral_Iic_add_Ioi (f := φ) (b := z) (μ := volume)
    φ_integrabilna.integrableOn φ_integrabilna.integrableOn
  have h1 : ∫ x, φ x = 1 := f_ploscina 0 1 one_pos
  rw [h1, P_manj] at hI
  linarith

/-- Primer 4 (formula): P(a < Z < b) = ∫ₐᵇ φ = Φ(b) − Φ(a).
trditev: MAT-SS-4/statistika#p-med
besedilo: »$P(a < X < b) = \Phi(z_b) - \Phi(z_a)$« -/
theorem P_med (a b : ℝ) : ∫ x in a..b, φ x = Φ b - Φ a := by
  unfold Φ
  exact (intervalIntegral.integral_interval_sub_left (a := 0) (b := b) (c := a)
    φ_integrabilna.intervalIntegrable φ_integrabilna.intervalIntegrable).symm

/-- Normalna porazdelitev slučajne spremenljivke X s parametroma μ in σ (verjetnostna mera na ℝ). -/
noncomputable def Nor (μ σ : ℝ) : Measure ℝ := gaussianReal μ (σ ^ 2).toNNReal

/-- Verjetnost, da je X v s, je ploščina pod gostoto f nad s.
pomozno -/
theorem ver_gostota (μ σ : ℝ) (hσ : 0 < σ) (s : Set ℝ) : (Nor μ σ).real s = ∫ x in s, f μ σ x := by
  rw [Nor, measureReal_def, gaussianReal_apply_eq_integral _ (var_ne_zero σ hσ), f_je_gauss μ σ hσ,
    ENNReal.toReal_ofReal (integral_nonneg fun x => gaussianPDFReal_nonneg _ _ x)]

/-- Razlaga 5: normalna porazdelitev ima gostoto f: verjetnost, da je X med a in b, je ploščina pod f od a do b.
trditev: MAT-SS-4/statistika#gostota-verjetnost
besedilo: »$$f(x) = \frac{1}{\sigma\sqrt{2\pi}}\, e^{-\frac{(x - \mu)^2}{2\sigma^2}}$$« -/
theorem gostota_verjetnost (μ σ a b : ℝ) (hσ : 0 < σ) (hab : a ≤ b) :
    (Nor μ σ).real (Ioo a b) = ∫ x in a..b, 1 / (σ * √(2 * π)) * Real.exp (-(x - μ) ^ 2 / (2 * σ ^ 2)) := by
  rw [ver_gostota μ σ hσ, intervalIntegral.integral_of_le hab, integral_Ioc_eq_integral_Ioo]; rfl
example := gostota_verjetnost 20 2 18 24 (by norm_num) (by norm_num)

/-- Razlaga 6 in Povzetek: če je X normalno porazdeljena z μ in σ, je standardizirana vrednost Z = (X − μ)/σ normalno
porazdeljena z μ = 0 in σ = 1; x je z = (x − μ)/σ standardnih odklonov od μ: x = μ + zσ.
trditev: MAT-SS-4/statistika#standardizacija
besedilo: »$z = \frac{x - \mu}{\sigma}$« -/
theorem standardizacija (μ σ x : ℝ) (hσ : 0 < σ) :
    (Nor μ σ).map (fun x => (x - μ) / σ) = Nor 0 1 ∧ x = μ + (x - μ) / σ * σ := by
  refine ⟨?_, by field_simp; ring⟩
  rw [show (fun x : ℝ => (x - μ) / σ) = (· / σ) ∘ (· - μ) from rfl, ← Measure.map_map (by fun_prop) (by fun_prop), Nor,
    gaussianReal_map_sub_const, gaussianReal_map_div_const, Nor, sub_self, zero_div]
  congr 1
  ext
  simp [Real.coe_toNNReal _ (sq_nonneg σ), hσ.ne']
example := standardizacija 20 2 23 (by norm_num)

/-- Verjetnost za X je verjetnost za standardizirano vrednost.
pomozno -/
theorem ver_std (μ σ : ℝ) (hσ : 0 < σ) (s : Set ℝ) (hs : MeasurableSet s) :
    (Nor μ σ).real ((fun x => (x - μ) / σ) ⁻¹' s) = ∫ x in s, φ x := by
  rw [← map_measureReal_apply (by fun_prop) hs, (standardizacija μ σ 0 hσ).1, ver_gostota 0 1 one_pos]; rfl

/-- P(X < x) = 0,5 + Φ(z) za poljubna μ in σ > 0.
pomozno -/
theorem X_manj (μ σ x : ℝ) (hσ : 0 < σ) : (Nor μ σ).real (Iio x) = 1 / 2 + Φ ((x - μ) / σ) := by
  rw [← P_manj, integral_Iic_eq_integral_Iio, ← ver_std μ σ hσ _ measurableSet_Iio]
  congr 1; ext y; simp [div_lt_div_iff_of_pos_right hσ]

/-- P(X > x) = 0,5 − Φ(z) za poljubna μ in σ > 0.
pomozno -/
theorem X_vec (μ σ x : ℝ) (hσ : 0 < σ) : (Nor μ σ).real (Ioi x) = 1 / 2 - Φ ((x - μ) / σ) := by
  rw [← P_vec, ← ver_std μ σ hσ _ measurableSet_Ioi]
  congr 1; ext y; simp [div_lt_div_iff_of_pos_right hσ]

/-- P(a < X < b) = Φ(z_b) − Φ(z_a) za poljubna μ in σ > 0.
pomozno -/
theorem X_med (μ σ a b : ℝ) (hσ : 0 < σ) (hab : a ≤ b) :
    (Nor μ σ).real (Ioo a b) = Φ ((b - μ) / σ) - Φ ((a - μ) / σ) := by
  have h : (a - μ) / σ ≤ (b - μ) / σ := by gcongr
  rw [← P_med, intervalIntegral.integral_of_le h, integral_Ioc_eq_integral_Ioo, ← ver_std μ σ hσ _ measurableSet_Ioo]
  congr 1; ext y; simp [div_lt_div_iff_of_pos_right hσ]

/-- Povzetek (za poljubna μ in σ > 0): P(X < x) = 0,5 + Φ(z), kjer je z = (x − μ)/σ.
trditev: MAT-SS-4/statistika#x-manj
besedilo: »$$P(X < x) = 0{,}5 + \Phi(z)$$« -/
theorem x_manj (μ σ x z : ℝ) (hσ : 0 < σ) (hz : z = (x - μ) / σ) : (Nor μ σ).real (Iio x) = 0.5 + Φ z := by
  rw [X_manj μ σ x hσ, hz]; norm_num
example := x_manj 20 2 23 1.5 (by norm_num) (by norm_num)

/-- Povzetek (za poljubna μ in σ > 0): P(X > x) = 0,5 − Φ(z), kjer je z = (x − μ)/σ.
trditev: MAT-SS-4/statistika#x-vec
besedilo: »$$P(X > x) = 0{,}5 - \Phi(z)$$« -/
theorem x_vec (μ σ x z : ℝ) (hσ : 0 < σ) (hz : z = (x - μ) / σ) : (Nor μ σ).real (Ioi x) = 0.5 - Φ z := by
  rw [X_vec μ σ x hσ, hz]; norm_num
example := x_vec 20 2 23 1.5 (by norm_num) (by norm_num)

/-! ## Tabelne vrednosti Φ -/

/-- Taylorjev približek za ∫₀ᶻ e^(−x²/2) dx. -/
noncomputable def S (z : ℝ) : ℝ := ∑ m ∈ Finset.range 26, (-1) ^ m * z ^ (2 * m + 1) / (2 ^ m * m.factorial * (2 * m + 1))

/-- Ostanek Taylorjeve vrste za e^(−x²/2) pri 0 ≤ x ≤ 3.
pomozno -/
theorem exp_ostanek (x : ℝ) (h0 : 0 ≤ x) (h3 : x ≤ 3) :
    |exp (-x ^ 2 / 2) - ∑ m ∈ Finset.range 26, (-x ^ 2 / 2) ^ m / m.factorial| ≤ 1 / 10 ^ 9 := by
  have hx : |(-x ^ 2 / 2)| ≤ 9 / 2 := by rw [abs_le]; constructor <;> nlinarith
  have h := Complex.exp_bound' (x := ((-x ^ 2 / 2 : ℝ) : ℂ)) (n := 26) (by
    rw [Complex.norm_real, Real.norm_eq_abs, div_le_iff₀ (by positivity)]; norm_num; linarith)
  rw [Complex.norm_real, Real.norm_eq_abs] at h
  have e : (Complex.exp ((-x ^ 2 / 2 : ℝ) : ℂ) - ∑ m ∈ Finset.range 26, ((-x ^ 2 / 2 : ℝ) : ℂ) ^ m / m.factorial) =
      ((exp (-x ^ 2 / 2) - ∑ m ∈ Finset.range 26, (-x ^ 2 / 2) ^ m / m.factorial : ℝ) : ℂ) := by push_cast; rfl
  rw [e, Complex.norm_real, Real.norm_eq_abs] at h
  refine h.trans ?_
  have : |(-x ^ 2 / 2)| ^ 26 ≤ (9 / 2) ^ 26 := pow_le_pow_left₀ (abs_nonneg _) hx 26
  calc _ ≤ (9 / 2 : ℝ) ^ 26 / (Nat.factorial 26 : ℕ) * 2 := by gcongr
    _ ≤ _ := by norm_num [Nat.factorial]

/-- Φ(z)·√(2π) se od Taylorjevega približka razlikuje za največ 3·10⁻⁹ (0 ≤ z ≤ 3).
pomozno -/
theorem Φ_vrsta (z : ℝ) (h0 : 0 ≤ z) (h3 : z ≤ 3) : |Φ z * √(2 * π) - S z| ≤ 3 / 10 ^ 9 := by
  have hs : √(2 * π) ≠ 0 := (Real.sqrt_pos.mpr (by positivity)).ne'
  have e1 : Φ z * √(2 * π) = ∫ x in (0 : ℝ)..z, exp (-x ^ 2 / 2) := by
    rw [Φ, ← intervalIntegral.integral_mul_const]
    refine intervalIntegral.integral_congr fun x _ => ?_
    simp only [φ, f, sub_zero, one_mul, one_pow, mul_one]; field_simp
  have e2 : S z = ∫ x in (0 : ℝ)..z, ∑ m ∈ Finset.range 26, (-x ^ 2 / 2) ^ m / m.factorial := by
    rw [intervalIntegral.integral_finsetSum fun m _ => by apply Continuous.intervalIntegrable; fun_prop, S]
    refine Finset.sum_congr rfl fun m _ => ?_
    rw [show (fun x : ℝ => (-x ^ 2 / 2) ^ m / (m.factorial : ℝ)) = fun x => (-1 : ℝ) ^ m / (2 ^ m * m.factorial) * x ^ (2 * m) by
      funext x; rw [div_pow, neg_pow, ← pow_mul]; field_simp, intervalIntegral.integral_const_mul, integral_pow]
    push_cast; field_simp; simp
  rw [e1, e2, ← intervalIntegral.integral_sub (by apply Continuous.intervalIntegrable; fun_prop)
    (by apply Continuous.intervalIntegrable; fun_prop)]
  have h := intervalIntegral.norm_integral_le_of_norm_le_const (a := (0 : ℝ)) (b := z) (C := 1 / 10 ^ 9)
    (f := fun x => exp (-x ^ 2 / 2) - ∑ m ∈ Finset.range 26, (-x ^ 2 / 2) ^ m / m.factorial) (fun x hx => by
      rw [uIoc_of_le h0] at hx
      exact exp_ostanek x hx.1.le (hx.2.trans h3))
  rw [Real.norm_eq_abs, sub_zero, abs_of_nonneg h0] at h
  refine h.trans ?_
  linarith

/-- Meji za Φ(z) iz Taylorjevega približka in mej za √(2π).
pomozno -/
theorem Φ_meji (z a b : ℝ) (h0 : 0 ≤ z) (h3 : z ≤ 3) (ha0 : 0 ≤ a) (hb0 : 0 ≤ b) (ha : a * 2.50662828 + 3 / 10 ^ 9 < S z)
    (hb : S z + 3 / 10 ^ 9 < b * 2.50662827) : a < Φ z ∧ Φ z < b := by
  have h := abs_le.mp (Φ_vrsta z h0 h3)
  have p1 := Real.pi_gt_d20
  have p2 := Real.pi_lt_d20
  have r1 : 2.50662827 < √(2 * π) := (Real.lt_sqrt (by norm_num)).mpr (by norm_num at p1 ⊢; linarith)
  have r2 : √(2 * π) < 2.50662828 := (Real.sqrt_lt' (by norm_num)).mpr (by norm_num at p2 ⊢; linarith)
  constructor
  · by_contra hc
    push Not at hc
    have : Φ z * √(2 * π) ≤ a * √(2 * π) := mul_le_mul_of_nonneg_right hc (Real.sqrt_nonneg _)
    have : a * √(2 * π) ≤ a * 2.50662828 := mul_le_mul_of_nonneg_left r2.le ha0
    linarith [h.1]
  · by_contra hc
    push Not at hc
    have : b * √(2 * π) ≤ Φ z * √(2 * π) := mul_le_mul_of_nonneg_right hc (Real.sqrt_nonneg _)
    have : b * 2.50662827 ≤ b * √(2 * π) := mul_le_mul_of_nonneg_left r1.le hb0
    linarith [h.2]

/-- Tabelne vrednosti Φ na sedem decimalk (0,5; 1; 1,25; 1,5; 1,75; 2; 3).
pomozno -/
theorem tabela : (0.1914624 < Φ 0.5 ∧ Φ 0.5 < 0.1914626) ∧ (0.3413447 < Φ 1 ∧ Φ 1 < 0.3413448) ∧
    (0.3943502 < Φ 1.25 ∧ Φ 1.25 < 0.3943503) ∧ (0.4331927 < Φ 1.5 ∧ Φ 1.5 < 0.4331929) ∧
    (0.4599408 < Φ 1.75 ∧ Φ 1.75 < 0.4599409) ∧ (0.4772498 < Φ 2 ∧ Φ 2 < 0.4772499) ∧
    (0.4986500 < Φ 3 ∧ Φ 3 < 0.4986502) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> refine Φ_meji _ _ _ ?_ ?_ ?_ ?_ ?_ ?_ <;>
    norm_num [S, Finset.sum_range_succ, Nat.factorial]

/-- Tabelne vrednosti iz lekcije so pravilno zaokrožene na štiri decimalna mesta.
pomozno -/
theorem tabela4 : |Φ 0.5 - 0.1915| < 0.00005 ∧ |Φ 1 - 0.3413| < 0.00005 ∧ |Φ 1.25 - 0.3944| < 0.00005 ∧
    |Φ 1.5 - 0.4332| < 0.00005 ∧ |Φ 1.75 - 0.4599| < 0.00005 ∧ |Φ 2 - 0.4772| < 0.00005 := by
  obtain ⟨a, b, c, d, e, g, -⟩ := tabela
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num at * <;> linarith

/-- P(μ − kσ < X < μ + kσ) = 2Φ(k) za vsako normalno porazdelitev.
pomozno -/
theorem pas_k (μ σ k : ℝ) (hσ : 0 < σ) (hk : 0 ≤ k) : (Nor μ σ).real (Ioo (μ - k * σ) (μ + k * σ)) = 2 * Φ k := by
  rw [X_med μ σ _ _ hσ (by nlinarith), show (μ + k * σ - μ) / σ = k by field_simp; ring,
    show (μ - k * σ - μ) / σ = -k by field_simp; ring, Φ_liha]; ring

/-- Razlaga 6: pri vsaki normalni porazdelitvi je v μ ± σ približno 68 %, v μ ± 2σ 95 % in v μ ± 3σ 99,7 % vrednosti
(napaka pod 0,5 odstotne točke oziroma 0,05 odstotne točke).
trditev: MAT-SS-4/statistika#pravilo-68-95
besedilo: »**6. Pravilo 68–95–99,7 in standardizacija.** Pri vsaki normalni porazdelitvi je približno $68\,\%$ vrednosti v intervalu $[\mu - \sigma, \mu + \sigma]$, $95\,\%$ v $[\mu - 2\sigma, \mu + 2\sigma]$ in $99{,}7\,\%$ v $[\mu - 3\sigma, \mu + 3\sigma]$.« -/
theorem pravilo_68_95 (μ σ : ℝ) (hσ : 0 < σ) :
    |(Nor μ σ).real (Icc (μ - σ) (μ + σ)) - 0.68| < 0.005 ∧
    |(Nor μ σ).real (Icc (μ - 2 * σ) (μ + 2 * σ)) - 0.95| < 0.005 ∧
    |(Nor μ σ).real (Icc (μ - 3 * σ) (μ + 3 * σ)) - 0.997| < 0.0005 := by
  have h (k : ℝ) (hk : 0 ≤ k) : (Nor μ σ).real (Icc (μ - k * σ) (μ + k * σ)) = 2 * Φ k := by
    rw [ver_gostota μ σ hσ, integral_Icc_eq_integral_Ioo, ← ver_gostota μ σ hσ, pas_k μ σ k hσ hk]
  have h1 := h 1 (by norm_num)
  rw [one_mul] at h1
  obtain ⟨-, b, -, -, -, g, t⟩ := tabela
  rw [h1, h 2 (by norm_num), h 3 (by norm_num)]
  refine ⟨?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num at * <;> linarith
example := pravilo_68_95 20 2 (by norm_num)

/-- Drugače: Na sliki (tabela pasov): med μ in μ + σ je 34,1 %, med μ + σ in μ + 2σ 13,6 %, nad μ + 2σ 2,3 % ploščine;
zaradi simetrije enako levo.
trditev: MAT-SS-4/statistika#pasovi-ploscine
besedilo: »Med $\mu$ in $\mu + \sigma$ je $34{,}1\,\%$, med $\mu + \sigma$ in $\mu + 2\sigma$ še $13{,}6\,\%$, naprej le še $2{,}3\,\%$« -/
theorem pasovi_ploscine (μ σ : ℝ) (hσ : 0 < σ) :
    |(Nor μ σ).real (Ioo μ (μ + σ)) - 0.341| < 0.0005 ∧ |(Nor μ σ).real (Ioo (μ + σ) (μ + 2 * σ)) - 0.136| < 0.0005 ∧
    |(Nor μ σ).real (Ioi (μ + 2 * σ)) - 0.023| < 0.0005 ∧ |(Nor μ σ).real (Ioo (μ - σ) μ) - 0.341| < 0.0005 ∧
    |(Nor μ σ).real (Ioo (μ - 2 * σ) (μ - σ)) - 0.136| < 0.0005 ∧ |(Nor μ σ).real (Iio (μ - 2 * σ)) - 0.023| < 0.0005 := by
  have e1 : (μ + σ - μ) / σ = 1 := by field_simp; ring
  have e2 : (μ + 2 * σ - μ) / σ = 2 := by field_simp; ring
  have e3 : (μ - σ - μ) / σ = -1 := by field_simp; ring
  have e4 : (μ - 2 * σ - μ) / σ = -2 := by field_simp; ring
  have z : Φ 0 = 0 := by simp [Φ]
  obtain ⟨-, b, -, -, -, g, -⟩ := tabela
  rw [X_med _ _ _ _ hσ (by linarith), X_med _ _ _ _ hσ (by linarith), X_med _ _ _ _ hσ (by linarith),
    X_med _ _ _ _ hσ (by linarith), X_vec _ _ _ hσ, X_manj _ _ _ hσ, e1, e2, e3, e4, sub_self, zero_div, z, Φ_liha, Φ_liha]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num at * <;> linarith
example := pasovi_ploscine 20 2 (by norm_num)

/-- Razlaga 6: z = (x − μ)/σ pove, koliko σ je x od μ: x = μ + kσ da z = k (σ ≠ 0).
trditev: MAT-SS-4/statistika#z-vrednost
besedilo: »ki pove, koliko standardnih odklonov je $x$ od $\mu$« -/
theorem z_vrednost (μ σ k : ℝ) (hσ : σ ≠ 0) : ((μ + k * σ) - μ) / σ = k := by
  field_simp; ring

/-- Predpostavka trditve `z_vrednost` se da izpolniti. -/
example : (2 : ℝ) ≠ 0 := by norm_num

/-- Predpostavke trditve `z_vrednost` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (2 : ℝ) ≠ 0 := by norm_num
  z_vrednost (hσ := w)

/-- Drugače: Na sliki: 2,3 + 13,6 + 34,1 = 50 (polovica); 2·34,1 = 68,2 ≈ 68; 2(34,1 + 13,6) = 95,4 ≈ 95.
trditev: MAT-SS-4/statistika#pasovi
besedilo: »Med $\mu$ in $\mu + \sigma$ je $34{,}1\,\%$, med $\mu + \sigma$ in $\mu + 2\sigma$ še $13{,}6\,\%$, naprej le še $2{,}3\,\%$.« -/
theorem pasovi : (2.3 : ℝ) + 13.6 + 34.1 = 50 ∧ 2 * (34.1 : ℝ) = 68.2 ∧ 2 * ((34.1 : ℝ) + 13.6) = 95.4 := by
  norm_num

/-! ## Primer 1: obvestila -/

/-- Primer 1, formula: aritmetična sredina je pričakovana vrednost naključno izbranega podatka, če so vsi podatki enako
verjetni; leži med najmanjšim in največjim podatkom.
trditev: MAT-SS-4/statistika#primer1-formula
besedilo: »$\bar x = \dfrac{x_1 + \dots + x_N}{N}$« -/
theorem primer1_formula (N : ℕ) (hN : 1 ≤ N) (x : Fin N → ℝ) (a b : ℝ) (h : ∀ i, a ≤ x i ∧ x i ≤ b) :
    ∫ i, x i ∂(enako N) = (∑ i, x i) / N ∧ a ≤ (∑ i, x i) / N ∧ (∑ i, x i) / N ≤ b := by
  have hn : (0 : ℝ) < N := by exact_mod_cast hN
  refine ⟨povp N x, ?_, ?_⟩
  · rw [le_div_iff₀ hn]
    calc a * N = ∑ _i : Fin N, a := by simp [mul_comm]
      _ ≤ _ := Finset.sum_le_sum fun i _ => (h i).1
  · rw [div_le_iff₀ hn]
    calc _ ≤ ∑ _i : Fin N, b := Finset.sum_le_sum fun i _ => (h i).2
      _ = b * N := by simp [mul_comm]
example := primer1_formula 2 (by norm_num) (fun _ => 1) 0 2 (fun _ => by norm_num)

/-- Primer 1: podatki (obvestila) po vrsti iz besedila. -/
def obvestila : List ℕ := [3, 8, 5, 12, 5, 7, 2]

/-- Primer 1, korak 1: vsota je 42.
trditev: MAT-SS-4/statistika#primer1-korak1
besedilo: »Vsota: $3 + 8 + 5 + 12 + 5 + 7 + 2 = 42$.« -/
theorem primer1_korak1 : obvestila = [3, 8, 5, 12, 5, 7, 2] ∧ 3 + 8 + 5 + 12 + 5 + 7 + 2 = 42 ∧ obvestila.sum = 42 := by
  decide

/-- Primer 1, korak 2: x̄ = 42 : 7 = 6.
trditev: MAT-SS-4/statistika#primer1-korak2
besedilo: »Sredina: $\bar x = 42 : 7 = 6$ obvestil.« -/
theorem primer1_korak2 : obvestila.length = 7 ∧ (obvestila.sum : ℝ) / obvestila.length = 42 / 7 ∧ (42 : ℝ) / 7 = 6 := by
  refine ⟨by decide, ?_, by norm_num⟩
  rw [show obvestila.sum = 42 by decide, show obvestila.length = 7 by decide]; norm_num

/-- Primer 1, korak 3: urejeni podatki so 2, 3, 5, 5, 7, 8, 12; na 4. mestu je 5; pred njim in za njim so po trije podatki.
trditev: MAT-SS-4/statistika#primer1-korak3
besedilo: »Uredimo, ker mediana gleda vrstni red: $2, 3, 5, 5, 7, 8, 12$. Na 4. mestu (sredini sedmih) je $5$, torej $\mathrm{Me} = 5$.« -/
theorem primer1_korak3 : List.Perm obvestila [2, 3, 5, 5, 7, 8, 12] ∧ [2, 3, 5, 5, 7, 8, 12].Pairwise (· ≤ ·) ∧
    [2, 3, 5, 5, 7, 8, 12][3]? = some 5 ∧ ([2, 3, 5, 5, 7, 8, 12].take 3).length = 3 ∧
    ([2, 3, 5, 5, 7, 8, 12].drop 4).length = 3 := by decide

/-- Primer 1, korak 4: edini podatek, ki se pojavi več kot enkrat, je 5 (dvakrat), vsak drug pa enkrat.
trditev: MAT-SS-4/statistika#primer1-korak4
besedilo: »Edini podatek, ki se ponovi, je $5$, zato $\mathrm{Mo} = 5$.« -/
theorem primer1_korak4 : obvestila.filter (fun x => 2 ≤ obvestila.count x) = [5, 5] ∧ obvestila.count 5 = 2 ∧
    (obvestila.filter fun x => x ≠ 5).all (fun x => obvestila.count x = 1) = true := by decide

/-- Primer 1: 3 + 8 + 5 + 12 + 5 + 7 + 2 = 42, x̄ = 42 : 7 = 6; urejeno 2, 3, 5, 5, 7, 8, 12 (permutacija
podatkov), na 4. mestu je 5 = Me; edini ponovljeni podatek je 5 = Mo.
trditev: MAT-SS-4/statistika#primer1
besedilo: »Odgovor: sredina je $6$ obvestil, mediana in modus pa $5$.« -/
theorem primer1 : [3, 8, 5, 12, 5, 7, 2].sum = 42 ∧ (42 : ℝ) / 7 = 6 ∧
    List.Perm [3, 8, 5, 12, 5, 7, 2] [2, 3, 5, 5, 7, 8, 12] ∧ [2, 3, 5, 5, 7, 8, 12].Pairwise (· ≤ ·) ∧
    [2, 3, 5, 5, 7, 8, 12].getD 3 0 = 5 ∧
    (∀ x ∈ [3, 8, 5, 12, 5, 7, 2], [3, 8, 5, 12, 5, 7, 2].count x ≥ 2 → x = 5) ∧
    [3, 8, 5, 12, 5, 7, 2].count 5 = 2 := by
  refine ⟨by decide, by norm_num, by decide, by decide, by decide, by decide, by decide⟩

/-- Predpostavki trditve `primer1` se dasta izpolniti (x = 5). -/
example := primer1.2.2.2.2.2.1 5 (by decide) (by decide)

/-! ## Primer 2: baterije -/

/-- Primer 2, formula: za N ≥ 1 enako verjetnih podatkov je σ² = ((x₁ − x̄)² + … + (x_N − x̄)²)/N in σ = √σ².
trditev: MAT-SS-4/statistika#primer2-formula
besedilo: »$\sigma^2 = \dfrac{(x_1 - \bar x)^2 + \dots + (x_N - \bar x)^2}{N}$, $\sigma = \sqrt{\sigma^2}$« -/
theorem primer2_formula (N : ℕ) (hN : 1 ≤ N) (x : Fin N → ℝ) (xm V σ : ℝ) (hx : xm = ∫ i, x i ∂(enako N))
    (hV : V = Var[x; enako N]) (h0 : 0 ≤ σ) (hs : σ ^ 2 = V) : σ ^ 2 = (∑ i, (x i - xm) ^ 2) / N ∧ σ = √V := by
  rw [hx, (varianca_formula N hN x).1]
  exact ⟨by rw [hs, hV, (varianca_formula N hN x).2.1], by rw [← hs, Real.sqrt_sq h0]⟩
example := primer2_formula 2 (by norm_num) (![1, 3]) _ _ 1 rfl rfl (by norm_num)
  (by rw [(varianca_formula 2 (by norm_num) _).2.1]; norm_num [Fin.sum_univ_succ])

/-- Primer 2, korak 1: sredini sta enaki, x̄_A = 100 : 5 = 20 in x̄_B = 100 : 5 = 20.
trditev: MAT-SS-4/statistika#primer2-korak1
besedilo: »Sredini: $\bar x_A = 100 : 5 = 20\,\mathrm{h}$ in $\bar x_B = 100 : 5 = 20\,\mathrm{h}$. Sredina ju ne loči.« -/
theorem primer2_korak1 : ∫ i, (![18, 20, 22, 19, 21] : Fin 5 → ℝ) i ∂(enako 5) = 100 / 5 ∧
    ∫ i, (![14, 26, 20, 16, 24] : Fin 5 → ℝ) i ∂(enako 5) = 100 / 5 ∧ (100 : ℝ) / 5 = 20 := by
  refine ⟨?_, ?_, by norm_num⟩ <;> rw [povp] <;> norm_num [Fin.sum_univ_succ]

/-- Primer 2, A: x̄ = 100 : 5 = 20; odkloni −2, 0, 2, −1, 1; kvadrati 4, 0, 4, 1, 1; vsota 10; σ² = 2.
trditev: MAT-SS-4/statistika#primer2-a
besedilo: »Vsota kvadratov je $10$, zato $\sigma_A^2 = 10 : 5 = 2$« -/
theorem primer2_A : ((18 : ℝ) + 20 + 22 + 19 + 21) = 100 ∧ (100 : ℝ) / 5 = 20 ∧
    ((18 : ℝ) - 20 = -2 ∧ (20 : ℝ) - 20 = 0 ∧ (22 : ℝ) - 20 = 2 ∧ (19 : ℝ) - 20 = -1 ∧ (21 : ℝ) - 20 = 1) ∧
    ((-2 : ℝ) ^ 2 = 4 ∧ (0 : ℝ) ^ 2 = 0 ∧ (2 : ℝ) ^ 2 = 4 ∧ (-1 : ℝ) ^ 2 = 1 ∧ (1 : ℝ) ^ 2 = 1) ∧
    (4 : ℝ) + 0 + 4 + 1 + 1 = 10 ∧ (10 : ℝ) / 5 = 2 := by norm_num

/-- Primer 2, A: σ_A = √2 ≈ 1,41 h.
trditev: MAT-SS-4/statistika#primer2-sigmaa
besedilo: »$\sigma_A = \sqrt{2} \approx 1{,}41\,\mathrm{h}$« -/
theorem primer2_sigmaA : |√(2 : ℝ) - 1.41| < 0.005 := by
  have h1 : (1.405 : ℝ) < √2 := (Real.lt_sqrt (by norm_num)).mpr (by norm_num)
  have h2 : √(2 : ℝ) < 1.415 := (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
  rw [abs_lt]; constructor <;> linarith

/-- Primer 2, korak 3: vsota kvadratov odklonov A je 10, zato je varianca podatkov 10 : 5 = 2 in σ_A = √2 ≈ 1,41 h.
trditev: MAT-SS-4/statistika#primer2-korak3
besedilo: »Vsota kvadratov je $10$, zato $\sigma_A^2 = 10 : 5 = 2$ in $\sigma_A = \sqrt{2} \approx 1{,}41\,\mathrm{h}$.« -/
theorem primer2_korak3 : ∑ i, ((![18, 20, 22, 19, 21] : Fin 5 → ℝ) i - 20) ^ 2 = 10 ∧
    Var[(![18, 20, 22, 19, 21] : Fin 5 → ℝ); enako 5] = 10 / 5 ∧ (10 : ℝ) / 5 = 2 ∧ |√(2 : ℝ) - 1.41| < 0.005 := by
  refine ⟨by norm_num [Fin.sum_univ_succ], ?_, by norm_num, primer2_sigmaA⟩
  rw [(varianca_formula 5 (by norm_num) _).2.1]; norm_num [Fin.sum_univ_succ]

/-- Primer 2, B: x̄ = 100 : 5 = 20; odkloni −6, 6, 0, −4, 4; kvadrati 36, 36, 0, 16, 16; vsota 104; σ² = 20,8.
trditev: MAT-SS-4/statistika#primer2-b
besedilo: »Za B so odkloni $-6, 6, 0, -4, 4$, kvadrati $36, 36, 0, 16, 16$, vsota $104$. Torej $\sigma_B^2 = 104 : 5 = 20{,}8$« -/
theorem primer2_B : ((14 : ℝ) + 26 + 20 + 16 + 24) = 100 ∧ (100 : ℝ) / 5 = 20 ∧
    ((14 : ℝ) - 20 = -6 ∧ (26 : ℝ) - 20 = 6 ∧ (20 : ℝ) - 20 = 0 ∧ (16 : ℝ) - 20 = -4 ∧ (24 : ℝ) - 20 = 4) ∧
    ((-6 : ℝ) ^ 2 = 36 ∧ (6 : ℝ) ^ 2 = 36 ∧ (0 : ℝ) ^ 2 = 0 ∧ (-4 : ℝ) ^ 2 = 16 ∧ (4 : ℝ) ^ 2 = 16) ∧
    (36 : ℝ) + 36 + 0 + 16 + 16 = 104 ∧ (104 : ℝ) / 5 = 20.8 := by norm_num

/-- Primer 2, B in odgovor: σ_B = √20,8 ≈ 4,56 h in σ_B > 3σ_A (»več kot trikrat manjši«).
trditev: MAT-SS-4/statistika#primer2-sigmab
besedilo: »Torej $\sigma_B^2 = 104 : 5 = 20{,}8$ in $\sigma_B \approx 4{,}56\,\mathrm{h}$.« -/
theorem primer2_sigmaB : |√(20.8 : ℝ) - 4.56| < 0.005 ∧ 3 * √(2 : ℝ) < √20.8 := by
  have h1 : (4.555 : ℝ) < √20.8 := (Real.lt_sqrt (by norm_num)).mpr (by norm_num)
  have h2 : √(20.8 : ℝ) < 4.565 := (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
  have h3 : √(2 : ℝ) < 1.415 := (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
  refine ⟨?_, by linarith⟩
  rw [abs_lt]; constructor <;> linarith

/-- Razlaga 2: variacijski razmik A je 22 − 18 = 4, B pa 26 − 14 = 12.
pomozno -/
theorem razmik : (22 : ℝ) - 18 = 4 ∧ (26 : ℝ) - 14 = 12 := by norm_num

/-! ## Primer 3 in 4: normalna porazdelitev (s tabelnimi vrednostmi iz lekcije) -/

/-- Primer 3, korak 1: z = (23 − 20)/2 = 1,5, meja je 1,5 standardnega odklona nad sredino: 23 = 20 + 1,5·2.
trditev: MAT-SS-4/statistika#primer3-korak1
besedilo: »Standardiziramo: $z = \dfrac{23 - 20}{2} = 1{,}5$. Meja je $1{,}5$ standardnega odklona nad sredino.« -/
theorem primer3_korak1 : ((23 : ℝ) - 20) / 2 = 1.5 ∧ (23 : ℝ) = 20 + 1.5 * 2 := by norm_num

/-- Primer 3, korak 2: pri X z μ = 20 in σ = 2 je P(X > 23) = 0,5 − Φ(1,5), desno od sredine je 0,5; s tabelno vrednostjo
0,5 − 0,4332 = 0,0668, kar je P(X > 23) na štiri decimalke.
trditev: MAT-SS-4/statistika#primer3-korak2
besedilo: »$\Phi(1{,}5)$ je ploščina od sredine do meje. Desno od sredine je $0{,}5$, zato $P(X > 23) \approx 0{,}5 - 0{,}4332 = 0{,}0668$.« -/
theorem primer3_korak2 : (Nor 20 2).real (Ioi 20) = 0.5 ∧ (Nor 20 2).real (Ioi 23) = 0.5 - Φ 1.5 ∧
    (0.5 : ℝ) - 0.4332 = 0.0668 ∧ |(Nor 20 2).real (Ioi 23) - 0.0668| < 0.00005 := by
  have h : (Nor 20 2).real (Ioi 23) = 0.5 - Φ 1.5 := x_vec 20 2 23 1.5 (by norm_num) (by norm_num)
  refine ⟨?_, h, by norm_num, ?_⟩
  · rw [x_vec 20 2 20 0 (by norm_num) (by norm_num)]; simp [Φ]
  · obtain ⟨-, -, -, d, -⟩ := tabela
    rw [h, abs_lt]; constructor <;> norm_num at * <;> linarith

/-- Primer 3, korak 3: 0,0668·5000 = 334; tudi pričakovano število 5000·P(X > 23) je, zaokroženo, 334.
trditev: MAT-SS-4/statistika#primer3-korak3
besedilo: »Delež pretvorimo v število: $0{,}0668 \cdot 5000 = 334$.« -/
theorem primer3_korak3 : (0.0668 : ℝ) * 5000 = 334 ∧ |(Nor 20 2).real (Ioi 23) * 5000 - 334| < 0.5 := by
  refine ⟨by norm_num, ?_⟩
  obtain ⟨-, -, -, d, -⟩ := tabela
  rw [primer3_korak2.2.1, abs_lt]; constructor <;> norm_num at * <;> linarith

/-- Primer 3: z = (23 − 20)/2 = 1,5; P = 0,5 − 0,4332 = 0,0668; 0,0668·5000 = 334 (6,68 % ≈ 6,7 %).
trditev: MAT-SS-4/statistika#primer3
besedilo: »Odgovor: približno $334$ telefonov ($6{,}7\,\%$) zdrži več kot $23$ ur.« -/
theorem primer3 : ((23 : ℝ) - 20) / 2 = 1.5 ∧ (0.5 : ℝ) - 0.4332 = 0.0668 ∧ (0.0668 : ℝ) * 5000 = 334 ∧
    |(0.0668 : ℝ) * 100 - 6.7| < 0.05 := by norm_num [abs_lt]

/-- Primer 4, formula (za poljubna μ in σ > 0): P(a < X < b) = Φ(z_b) − Φ(z_a) in Φ(−z) = −Φ(z).
trditev: MAT-SS-4/statistika#primer4-formula
besedilo: »$z = \dfrac{x - \mu}{\sigma}$, $P(a < X < b) = \Phi(z_b) - \Phi(z_a)$, $\Phi(-z) = -\Phi(z)$« -/
theorem primer4_formula (μ σ a b za zb : ℝ) (hσ : 0 < σ) (hab : a ≤ b) (ha : za = (a - μ) / σ) (hb : zb = (b - μ) / σ) :
    (Nor μ σ).real (Ioo a b) = Φ zb - Φ za ∧ ∀ z, Φ (-z) = -Φ z :=
  ⟨by rw [X_med μ σ a b hσ hab, ha, hb], Φ_liha⟩
example := primer4_formula 20 2 18 24 (-1) 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4, korak 1: z_a = (18 − 20)/2 = −1 in z_b = (24 − 20)/2 = 2; zato je P(18 < X < 24) = Φ(2) − Φ(−1).
trditev: MAT-SS-4/statistika#primer4-korak1
besedilo: »$z_a = \dfrac{18 - 20}{2} = -1$ in $z_b = \dfrac{24 - 20}{2} = 2$.« -/
theorem primer4_korak1 : ((18 : ℝ) - 20) / 2 = -1 ∧ ((24 : ℝ) - 20) / 2 = 2 ∧
    (Nor 20 2).real (Ioo 18 24) = Φ 2 - Φ (-1) :=
  ⟨by norm_num, by norm_num, (primer4_formula 20 2 18 24 (-1) 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1⟩

/-- Primer 4, izid: P(18 < X < 24) je 82 % (na cel odstotek); 0,8185 iz tabelnih vrednosti se od prave verjetnosti razlikuje
za manj kot 0,0001.
trditev: MAT-SS-4/statistika#primer4-odgovor
besedilo: »torej približno $82\,\%$ baterij.« -/
theorem primer4_odgovor : |(Nor 20 2).real (Ioo 18 24) - 0.8185| < 0.0001 ∧
    |(Nor 20 2).real (Ioo 18 24) * 100 - 82| < 0.5 := by
  obtain ⟨-, b, -, -, -, g, -⟩ := tabela
  rw [primer4_korak1.2.2, Φ_liha]
  constructor <;> rw [abs_lt] <;> constructor <;> norm_num at * <;> linarith

/-- Primer 4: P(18 < X < 24) = Φ(2) − Φ(−1) ≈ 0,4772 + 0,3413 = 0,8185 (napaka pod 0,0001), kar je približno 82 % (na cel
odstotek).
trditev: MAT-SS-4/statistika#primer4
besedilo: »$\Phi(2) - \Phi(-1) \approx 0{,}4772 + 0{,}3413 = 0{,}8185$, torej približno $82\,\%$ baterij.« -/
theorem primer4 : (Nor 20 2).real (Ioo 18 24) = Φ 2 - Φ (-1) ∧ |Φ 2 - Φ (-1) - 0.8185| < 0.0001 ∧
    (0.4772 : ℝ) + 0.3413 = 0.8185 ∧ |(Nor 20 2).real (Ioo 18 24) * 100 - 82| < 0.5 :=
  ⟨primer4_korak1.2.2, by rw [← primer4_korak1.2.2]; exact primer4_odgovor.1, by norm_num, primer4_odgovor.2⟩

/-- Primer 4: Φ(2) − Φ(−1) = Φ(2) + Φ(1) (iz Φ(−z) = −Φ(z)); vsota tabelnih vrednosti 0,8185 se od tega razlikuje za manj kot 0,0001.
trditev: MAT-SS-4/statistika#primer4-2
besedilo: »$\Phi(2) - \Phi(-1) \approx 0{,}4772 + 0{,}3413 = 0{,}8185$« -/
theorem primer4_Φ : Φ 2 - Φ (-1) = Φ 2 + Φ 1 ∧ (0.4772 : ℝ) + 0.3413 = 0.8185 ∧ |Φ 2 - Φ (-1) - 0.8185| < 0.0001 :=
  ⟨by rw [Φ_liha]; ring, by norm_num, by rw [← primer4_korak1.2.2]; exact primer4_odgovor.1⟩

/-! ## Pogoste napake -/

/-- Pogoste napake: Φ(z) je ploščina od sredine do z (ne od roba); od roba do x je 0,5 + Φ(z), od x do desnega roba 0,5 − Φ(z).
trditev: MAT-SS-4/statistika#napaka-fi
besedilo: »$\Phi(z)$ je ploščina od sredine do $z$, ne od roba. Za $P(X < x)$ prištej $0{,}5$, za $P(X > x)$ odštej $\Phi(z)$ od $0{,}5$.« -/
theorem napaka_fi (μ σ x z : ℝ) (hσ : 0 < σ) (hz : z = (x - μ) / σ) (hx : μ ≤ x) :
    (Nor μ σ).real (Ioo μ x) = Φ z ∧ (Nor μ σ).real (Iio x) = 0.5 + Φ z ∧ (Nor μ σ).real (Ioi x) = 0.5 - Φ z := by
  refine ⟨?_, x_manj μ σ x z hσ hz, x_vec μ σ x z hσ hz⟩
  rw [X_med μ σ μ x hσ hx, ← hz, sub_self, zero_div]; simp [Φ]
example := napaka_fi 20 2 23 1.5 (by norm_num) (by norm_num) (by norm_num)

/-- Pogoste napake: pri mediani je vsaj polovica podatkov ≥ Me (za poljubne urejene podatke), pri sredini to ni nujno: pri
igricah (x̄ = 80, Me = 40) sta nad 80 le 2 podatka od 10, tudi ≥ 80 sta le 2, ≥ 40 pa jih je 7.
trditev: MAT-SS-4/statistika#napaka-polovica
besedilo: »Pri mediani je vsaj polovica podatkov enakih ali večjih, pri sredini to ni nujno (igrice: nad $80$ sta le $2$ od $10$).« -/
theorem napaka_polovica : (∀ (N : ℕ) (x : ℕ → ℝ), 1 ≤ N → (∀ i j, i ≤ j → j < N → x i ≤ x j) →
      (N : ℝ) / 2 ≤ ((Finset.range N).filter (fun i => (x ((N - 1) / 2) + x (N / 2)) / 2 ≤ x i)).card) ∧
    igrice.length = 10 ∧ (igrice.sum : ℝ) / 10 = 80 ∧ (igrice.filter (fun x => 80 < x)).length = 2 ∧
    2 * (igrice.filter (fun x => 80 ≤ x)).length < 10 ∧ (igrice.filter (fun x => 40 ≤ x)).length = 7 := by
  refine ⟨fun N x hN hx => (mediana_polovici N hN x hx _ rfl).2, by decide, ?_, by decide, by decide, by decide⟩
  rw [igrice_sredina.1]; norm_num
example := napaka_polovica.1 4 (fun i => (i : ℝ)) (by norm_num) (fun _ _ h _ => by exact_mod_cast h)

/-- Pogoste napake: iz σ² = 4 in σ > 0 sledi σ = 2 (√4 = 2).
trditev: MAT-SS-4/statistika#sigma-iz-variance
besedilo: »Če je dana varianca $\sigma^2 = 4$, je $\sigma = 2$.« -/
theorem sigma_iz_variance (σ : ℝ) : (σ ^ 2 = 4 ∧ 0 < σ) ↔ σ = 2 := by
  constructor
  · rintro ⟨h, hσ⟩; nlinarith [sq_nonneg (σ - 2), sq_nonneg (σ + 2)]
  · rintro rfl; norm_num

/-- Pazi na: iz σ² = 4 (σ > 0) je σ = 2; deljenje z varianco da (x − μ)/4, kar je drugo število, če x ≠ μ.
trditev: MAT-SS-4/statistika#pazi-varianca
besedilo: »V $z$ deli s $\sigma$, ne z varianco: iz $\sigma^2 = 4$ je $\sigma = 2$.« -/
theorem pazi_varianca (μ σ x : ℝ) (hσ : 0 < σ) (hV : σ ^ 2 = 4) (hx : x ≠ μ) :
    σ = 2 ∧ (x - μ) / σ = (x - μ) / 2 ∧ (x - μ) / σ ^ 2 ≠ (x - μ) / σ := by
  have h : σ = 2 := (sigma_iz_variance σ).mp ⟨hV, hσ⟩
  subst h
  refine ⟨rfl, rfl, fun e => hx ?_⟩
  linarith
example := pazi_varianca 20 2 23 (by norm_num) (by norm_num) (by norm_num)

/-! ## Za maturo -/

/-- Matura 1: urejeno 8, 10, 12, 15, 16, 18, 20, 25, 30, 50 (permutacija podatkov); spodnja polovica
8, 10, 12, 15, 16 da Q₁ = 12, zgornja 18, 20, 25, 30, 50 da Q₃ = 25.
trditev: MAT-SS-4/statistika#matura1-kvartili
besedilo: »Prvi kvartil je mediana spodnje polovice, $Q_1 = 12$; tretji kvartil je mediana zgornje polovice, $Q_3 = 25$.« -/
theorem matura1_kvartili : List.Perm [15, 30, 8, 20, 12, 50, 16, 25, 10, 18] [8, 10, 12, 15, 16, 18, 20, 25, 30, 50] ∧
    [8, 10, 12, 15, 16, 18, 20, 25, 30, 50].Pairwise (· ≤ ·) ∧
    [8, 10, 12, 15, 16] ++ [18, 20, 25, 30, 50] = [8, 10, 12, 15, 16, 18, 20, 25, 30, 50] ∧
    [8, 10, 12, 15, 16].getD 2 0 = 12 ∧ [18, 20, 25, 30, 50].getD 2 0 = 25 := by decide

/-- Matura 1, korak 1: urejeni podatki so 8, 10, …, 50; spodnja polovica je prvih pet podatkov, zgornja zadnjih pet.
trditev: MAT-SS-4/statistika#matura1-korak1
besedilo: »Podatke uredimo po velikosti: $8, 10, 12, 15, 16, 18, 20, 25, 30, 50$. Spodnja polovica je $8, 10, 12, 15, 16$, zgornja $18, 20, 25, 30, 50$.« -/
theorem matura1_korak1 : List.Perm [15, 30, 8, 20, 12, 50, 16, 25, 10, 18] [8, 10, 12, 15, 16, 18, 20, 25, 30, 50] ∧
    [8, 10, 12, 15, 16, 18, 20, 25, 30, 50].Pairwise (· ≤ ·) ∧
    [8, 10, 12, 15, 16, 18, 20, 25, 30, 50].take 5 = [8, 10, 12, 15, 16] ∧
    [8, 10, 12, 15, 16, 18, 20, 25, 30, 50].drop 5 = [18, 20, 25, 30, 50] := by decide

/-- Matura 1, korak 3: Q₁ = 12 in Q₃ = 25 sta srednja podatka polovic, zato je razmik Q₃ − Q₁ = 25 − 12 = 13.
trditev: MAT-SS-4/statistika#matura1-korak3
besedilo: »Medkvartilni razmik: $Q_3 - Q_1 = 25 - 12 = 13$ minut.« -/
theorem matura1_korak3 : [8, 10, 12, 15, 16][2]? = some 12 ∧ [18, 20, 25, 30, 50][2]? = some 25 ∧ (25 : ℝ) - 12 = 13 :=
  ⟨by decide, by decide, by norm_num⟩

/-- Matura 1, korak 4: meja je 25 + 1,5·13 = 25 + 19,5 = 44,5; od danih podatkov je nad njo samo 50.
trditev: MAT-SS-4/statistika#matura1-korak4
besedilo: »Osamelci zgoraj so podatki nad $Q_3 + 1{,}5 \cdot 13 = 25 + 19{,}5 = 44{,}5$.« -/
theorem matura1_korak4 : (25 : ℝ) + 1.5 * 13 = 25 + 19.5 ∧ (25 : ℝ) + 19.5 = 44.5 ∧
    [15, 30, 8, 20, 12, 50, 16, 25, 10, 18].filter (fun x : ℚ => 44.5 < x) = [50] := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  norm_num [List.filter]

/-- Matura 1: Q₃ − Q₁ = 25 − 12 = 13; meja 25 + 1,5·13 = 25 + 19,5 = 44,5; 50 > 44,5, zato je 50 osamelec.
trditev: MAT-SS-4/statistika#matura1
besedilo: »Odgovor: medkvartilni razmik je $13$ minut. Ker je $50 > 44{,}5$, je podatek $50$ osamelec.« -/
theorem matura1 : (25 : ℝ) - 12 = 13 ∧ (25 : ℝ) + 1.5 * 13 = 25 + 19.5 ∧ (25 : ℝ) + 19.5 = 44.5 ∧
    (44.5 : ℝ) < 50 := by norm_num

/-- Matura 2: mase šestih jabolk (g). -/
noncomputable def mase : Fin 6 → ℝ := ![174, 186, 171, 189, 183, 177]

/-- Matura 2 a), korak 1: x̄ = (174 + 186 + 171 + 189 + 183 + 177)/6 = 1080/6 = 180.
trditev: MAT-SS-4/statistika#matura2a-korak1
besedilo: »a) $\bar x = \dfrac{174 + 186 + 171 + 189 + 183 + 177}{6} = \dfrac{1080}{6} = 180\,\mathrm{g}$.« -/
theorem matura2a_korak1 : ∫ i, mase i ∂(enako 6) = (174 + 186 + 171 + 189 + 183 + 177) / 6 ∧
    ((174 : ℝ) + 186 + 171 + 189 + 183 + 177) / 6 = 1080 / 6 ∧ (1080 : ℝ) / 6 = 180 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [povp]; norm_num [mase, Fin.sum_univ_succ]

/-- Matura 2 a), korak 2: odkloni od 180 so −6, 6, −9, 9, 3, −3, kvadrati 36, 36, 81, 81, 9, 9, vsota kvadratov 252.
trditev: MAT-SS-4/statistika#matura2a-korak2
besedilo: »Odkloni od sredine so $-6, 6, -9, 9, 3, -3$, njihovi kvadrati $36, 36, 81, 81, 9, 9$, vsota kvadratov je $252$.« -/
theorem matura2a_korak2 : (fun i => mase i - 180) = ![-6, 6, -9, 9, 3, -3] ∧
    (fun i => (mase i - 180) ^ 2) = ![36, 36, 81, 81, 9, 9] ∧ ∑ i, (mase i - 180) ^ 2 = 252 := by
  refine ⟨?_, ?_, by norm_num [mase, Fin.sum_univ_succ]⟩ <;> funext i <;> fin_cases i <;> norm_num [mase]

/-- Matura 2 a), korak 3: varianca šestih mas je 252 : 6 = 42, standardni odklon √42 = 6,4807… ≈ 6,48.
trditev: MAT-SS-4/statistika#matura2a-korak3
besedilo: »Varianca šestih mas je $252 : 6 = 42$, njihov standardni odklon pa $\sqrt{42} = 6{,}4807\ldots \approx 6{,}48\,\mathrm{g}$.« -/
theorem matura2a_korak3 : Var[mase; enako 6] = 252 / 6 ∧ (252 : ℝ) / 6 = 42 ∧ 6.4807 ≤ √(42 : ℝ) ∧ √(42 : ℝ) < 6.4808 ∧
    |√(42 : ℝ) - 6.48| < 0.005 := by
  have h1 : (6.4807 : ℝ) ≤ √42 := (Real.le_sqrt' (by norm_num)).mpr (by norm_num)
  have h2 : √(42 : ℝ) < 6.4808 := (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
  refine ⟨?_, by norm_num, h1, h2, by rw [abs_lt]; constructor <;> linarith⟩
  rw [(varianca_formula 6 (by norm_num) _).2.1]; norm_num [mase, Fin.sum_univ_succ]

/-- Matura 2 a): x̄ = 1080/6 = 180; odkloni −6, 6, −9, 9, 3, −3; kvadrati 36, 36, 81, 81, 9, 9; vsota 252;
varianca 252 : 6 = 42.
trditev: MAT-SS-4/statistika#matura2a
besedilo: »a) Varianca šestih mas je $252 : 6 = 42$« -/
theorem matura2a : (174 : ℝ) + 186 + 171 + 189 + 183 + 177 = 1080 ∧ (1080 : ℝ) / 6 = 180 ∧
    ((174 : ℝ) - 180 = -6 ∧ (186 : ℝ) - 180 = 6 ∧ (171 : ℝ) - 180 = -9 ∧ (189 : ℝ) - 180 = 9 ∧
      (183 : ℝ) - 180 = 3 ∧ (177 : ℝ) - 180 = -3) ∧
    ((-6 : ℝ) ^ 2 = 36 ∧ (6 : ℝ) ^ 2 = 36 ∧ (-9 : ℝ) ^ 2 = 81 ∧ (9 : ℝ) ^ 2 = 81 ∧ (3 : ℝ) ^ 2 = 9 ∧
      (-3 : ℝ) ^ 2 = 9) ∧
    (36 : ℝ) + 36 + 81 + 81 + 9 + 9 = 252 ∧ (252 : ℝ) / 6 = 42 := by norm_num

/-- Matura 2 a): σ = √42 = 6,4807… ≈ 6,48 g; točkovanje: z N − 1 bi bilo √(252/5) ≈ 7,10 g.
trditev: MAT-SS-4/statistika#matura2a-sigma
besedilo: »njihov standardni odklon pa $\sqrt{42} = 6{,}4807\ldots \approx 6{,}48\,\mathrm{g}$« -/
theorem matura2a_sigma : |√(42 : ℝ) - 6.4807| < 0.0001 ∧ |√(42 : ℝ) - 6.48| < 0.005 ∧
    |√((252 : ℝ) / 5) - 7.10| < 0.005 := by
  have h1 : (6.4806 : ℝ) < √42 := (Real.lt_sqrt (by norm_num)).mpr (by norm_num)
  have h2 : √(42 : ℝ) < 6.4808 := (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
  have h3 : (7.095 : ℝ) < √((252 : ℝ) / 5) := (Real.lt_sqrt (by norm_num)).mpr (by norm_num)
  have h4 : √((252 : ℝ) / 5) < 7.105 := (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
  refine ⟨?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Matura 2 b), korak 4: z = (170 − 180)/8 = −1,25, to je 1,25 standardnega odklona pod sredino.
trditev: MAT-SS-4/statistika#matura2b-korak4
besedilo: »b) Standardiziramo: $z = \dfrac{170 - 180}{8} = -1{,}25$.« -/
theorem matura2b_korak4 : ((170 : ℝ) - 180) / 8 = -1.25 ∧ (170 : ℝ) = 180 - 1.25 * 8 := by norm_num

/-- Matura 2 b), korak 5: P(X < 170) = 0,5 + Φ(−1,25) = 0,5 − Φ(1,25); račun s tabelno vrednostjo 0,3944 da 0,1056
(10,56 %), prava verjetnost se od tega razlikuje za manj kot 0,0001.
trditev: MAT-SS-4/statistika#matura2b-korak5
besedilo: »$P(X < 170) = 0{,}5 + \Phi(-1{,}25) \approx 0{,}5 - 0{,}3944 = 0{,}1056$, torej $10{,}56\,\%$« -/
theorem matura2b_korak5 : (Nor 180 8).real (Iio 170) = 0.5 + Φ (-1.25) ∧ (0.5 : ℝ) + Φ (-1.25) = 0.5 - Φ 1.25 ∧
    (0.5 : ℝ) - 0.3944 = 0.1056 ∧ (0.1056 : ℝ) * 100 = 10.56 ∧ |(Nor 180 8).real (Iio 170) - 0.1056| < 0.0001 := by
  have h : (Nor 180 8).real (Iio 170) = 0.5 + Φ (-1.25) := x_manj 180 8 170 (-1.25) (by norm_num) (by norm_num)
  refine ⟨h, by rw [Φ_liha]; ring, by norm_num, by norm_num, ?_⟩
  obtain ⟨-, -, c, -⟩ := tabela
  rw [h, Φ_liha, abs_lt]; constructor <;> norm_num at * <;> linarith

/-- Matura 2 b): P(X < 170) = 0,5 + Φ(−1,25) ≈ 0,5 − 0,3944 = 0,1056, v odstotkih 10,56 % (na dve decimalki).
trditev: MAT-SS-4/statistika#matura2b
besedilo: »b) $P(X < 170) = 0{,}5 + \Phi(-1{,}25) \approx 0{,}5 - 0{,}3944 = 0{,}1056$, torej $10{,}56\,\%$.« -/
theorem matura2b : (Nor 180 8).real (Iio 170) = 0.5 + Φ (-1.25) ∧ (0.5 : ℝ) - 0.3944 = 0.1056 ∧
    |(Nor 180 8).real (Iio 170) * 100 - 10.56| < 0.005 := by
  have h := matura2b_korak5
  have t := tabela.2.2.1
  refine ⟨h.1, by norm_num, ?_⟩
  rw [h.1, h.2.1, abs_lt]
  constructor <;> norm_num at * <;> linarith

/-- Matura 2 c), korak 6: z₁ = (176 − 180)/8 = −0,5 in z₂ = (194 − 180)/8 = 1,75.
trditev: MAT-SS-4/statistika#matura2c-korak6
besedilo: »c) Standardizirani meji: $z_1 = \dfrac{176 - 180}{8} = -0{,}5$ in $z_2 = \dfrac{194 - 180}{8} = 1{,}75$.« -/
theorem matura2c_korak6 : ((176 : ℝ) - 180) / 8 = -0.5 ∧ ((194 : ℝ) - 180) / 8 = 1.75 := by norm_num

/-- Matura 2 c), korak 7: P(176 < X < 194) = Φ(1,75) − Φ(−0,5) = Φ(1,75) + Φ(0,5); 0,4599 + 0,1915 = 0,6514, kar je
verjetnost na štiri decimalke.
trditev: MAT-SS-4/statistika#matura2c-korak7
besedilo: »c) Meji sta na različnih straneh sredine: $P(176 < X < 194) = \Phi(1{,}75) - \Phi(-0{,}5) \approx 0{,}4599 + 0{,}1915 = 0{,}6514$.« -/
theorem matura2c_korak7 : (176 : ℝ) < 180 ∧ (180 : ℝ) < 194 ∧ (Nor 180 8).real (Ioo 176 194) = Φ 1.75 - Φ (-0.5) ∧
    Φ 1.75 - Φ (-0.5) = Φ 1.75 + Φ 0.5 ∧ (0.4599 : ℝ) + 0.1915 = 0.6514 ∧
    |(Nor 180 8).real (Ioo 176 194) - 0.6514| < 0.00005 := by
  have h : (Nor 180 8).real (Ioo 176 194) = Φ 1.75 - Φ (-0.5) :=
    (primer4_formula 180 8 176 194 (-0.5) 1.75 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1
  refine ⟨by norm_num, by norm_num, h, by rw [Φ_liha]; ring, by norm_num, ?_⟩
  obtain ⟨a, -, -, -, e, -⟩ := tabela
  rw [h, Φ_liha, abs_lt]; constructor <;> norm_num at * <;> linarith

/-- Matura 2 c): z₁ = (176 − 180)/8 = −0,5, z₂ = (194 − 180)/8 = 1,75; 0,4599 + 0,1915 = 0,6514;
0,6514·2000 = 1302,8 ≈ 1303.
trditev: MAT-SS-4/statistika#matura2c
besedilo: »$0{,}6514 \cdot 2000 = 1302{,}8 \approx 1303$« -/
theorem matura2c : ((176 : ℝ) - 180) / 8 = -0.5 ∧ ((194 : ℝ) - 180) / 8 = 1.75 ∧
    (0.4599 : ℝ) + 0.1915 = 0.6514 ∧ (0.6514 : ℝ) * 2000 = 1302.8 ∧ |(1302.8 : ℝ) - 1303| < 0.5 := by
  norm_num [abs_lt]

/-! ## Preveri se -/

/-- Preveri se 1: zunaj μ ± 3σ je približno 0,3 % ploščine (na desetinko odstotka), a f(x) > 0 za vsak x, ker je
eksponentna funkcija povsod pozitivna; krivulja osi x ne seka, tudi v μ ± 3σ ne.
trditev: MAT-SS-4/statistika#kviz1-trisigma
besedilo: »Zunaj $\mu \pm 3\sigma$ je le še $0{,}3\,\%$ ploščine, a krivulja osi $x$ nikoli ne doseže, saj je $e^{\ldots} > 0$.« -/
theorem kviz1_trisigma (μ σ : ℝ) (hσ : 0 < σ) :
    |(1 - (Nor μ σ).real (Ioo (μ - 3 * σ) (μ + 3 * σ))) * 100 - 0.3| < 0.05 ∧ (∀ t : ℝ, 0 < Real.exp t) ∧
    (∀ x, 0 < f μ σ x) ∧ f μ σ (μ + 3 * σ) ≠ 0 ∧ f μ σ (μ - 3 * σ) ≠ 0 := by
  refine ⟨?_, Real.exp_pos, fun x => f_pozitivna μ σ x hσ, (f_pozitivna _ _ _ hσ).ne', (f_pozitivna _ _ _ hσ).ne'⟩
  obtain ⟨-, -, -, -, -, -, t⟩ := tabela
  rw [pas_k μ σ 3 hσ (by norm_num), abs_lt]; constructor <;> norm_num at * <;> linarith
example := kviz1_trisigma 20 2 (by norm_num)

/-- Preveri se 2: 9, 4, 13, 7, 7 urejeno je 4, 7, 7, 9, 13, mediana (3. mesto) je 7; sredina 40 : 5 = 8;
srednji podatek neurejenega niza je 13.
trditev: MAT-SS-4/statistika#kviz2
besedilo: »Urejeno: $4, 7, 7, 9, 13$; na srednjem, 3. mestu je $7$.« -/
theorem kviz2 : List.Perm [9, 4, 13, 7, 7] [4, 7, 7, 9, 13] ∧ [4, 7, 7, 9, 13].Pairwise (· ≤ ·) ∧
    [4, 7, 7, 9, 13].getD 2 0 = 7 ∧ [9, 4, 13, 7, 7].sum = 40 ∧ (40 : ℝ) / 5 = 8 ∧
    [9, 4, 13, 7, 7].getD 2 0 = 13 := by
  refine ⟨by decide, by decide, by decide, by decide, by norm_num, by decide⟩

/-- Preveri se 3: z = (23 − 20)/2 = 1,5 (deli s σ = 2, ne s σ² = 4); 0,5 + 0,4332 = 0,9332 = 93,32 %;
0,5 − 0,4332 = 0,0668 = 6,68 % (napačni odgovor za »več«).
trditev: MAT-SS-4/statistika#kviz3
besedilo: »Vse baterije pod sredino ($50\,\%$) tudi zdržijo manj kot $23\,\mathrm{h}$: $0{,}5 + 0{,}4332 = 0{,}9332 = 93{,}32\,\%$.« -/
theorem kviz3 : ((23 : ℝ) - 20) / 2 = 1.5 ∧ (0.5 : ℝ) + 0.4332 = 0.9332 ∧ (0.9332 : ℝ) * 100 = 93.32 ∧
    (0.5 : ℝ) - 0.4332 = 0.0668 := by norm_num

/-- Preveri se 3: delež baterij, ki zdržijo manj kot 23 h, je P(X < 23) = 0,5 + Φ(1,5) = 93,32 % (na dve decimalki); Majin
odgovor 43,32 % je le P(20 < X < 23), 6,68 % pa P(X > 23).
trditev: MAT-SS-4/statistika#kviz3-maja
besedilo: »$\Phi(1{,}5)$ šteje le baterije med $20$ in $23\,\mathrm{h}$; pozabila je prišteti levo polovico.« -/
theorem kviz3_maja : (Nor 20 2).real (Ioo 20 23) = Φ 1.5 ∧ (Nor 20 2).real (Iio 23) = 0.5 + (Nor 20 2).real (Ioo 20 23) ∧
    |(Nor 20 2).real (Iio 23) * 100 - 93.32| < 0.005 ∧ |(Nor 20 2).real (Ioo 20 23) * 100 - 43.32| < 0.005 := by
  obtain ⟨h1, h2, -⟩ := napaka_fi 20 2 23 1.5 (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨-, -, -, d, -⟩ := tabela
  refine ⟨h1, by rw [h2, h1], ?_, ?_⟩
  · rw [h2, abs_lt]; constructor <;> norm_num at * <;> linarith
  · rw [h1, abs_lt]; constructor <;> norm_num at * <;> linarith

/-- Preveri se 4: meja 23 je pri A (σ = 1) z = 3, pri B (σ = 3) z = 1; pri B P = 0,5 − 0,3413 ≈ 16 %.
trditev: MAT-SS-4/statistika#kviz4
besedilo: »Pri B je $z = 1$, $P = 0{,}5 - 0{,}3413 \approx 16\,\%$; pri A je $z = 3$, $P \approx 0{,}13\,\%$.« -/
theorem kviz4 : ((23 : ℝ) - 20) / 1 = 3 ∧ ((23 : ℝ) - 20) / 3 = 1 ∧ (0.5 : ℝ) - 0.3413 = 0.1587 ∧
    |(0.1587 : ℝ) * 100 - 16| < 0.5 := by norm_num [abs_lt]

/-- Preveri se 4 (brez tabele): ker je Φ naraščajoča (φ > 0), je P(Z > 3) < P(Z > 1), torej je verjetnost
pri B večja kot pri A.
trditev: MAT-SS-4/statistika#kviz4-primerjava
besedilo: »Pri B je $z = 1$, $P = 0{,}5 - 0{,}3413 \approx 16\,\%$; pri A je $z = 3$, $P \approx 0{,}13\,\%$.« -/
theorem kviz4_primerjava : ∫ x in Ioi 3, φ x < ∫ x in Ioi 1, φ x := by
  rw [P_vec, P_vec]
  have h : 0 < ∫ x in (1 : ℝ)..3, φ x :=
    intervalIntegral.intervalIntegral_pos_of_pos_on φ_integrabilna.intervalIntegrable
      (fun x _ => f_pozitivna 0 1 x one_pos) (by norm_num)
  rw [P_med] at h
  linarith

/-- Preveri se 4, A (μ = 20, σ = 1): meja 23 je z = 3 standardne odklone nad sredino, preseže jo manj kot 0,2 % baterij;
med 17 in 23 jih je več kot 99,7 %.
trditev: MAT-SS-4/statistika#kviz4-a
besedilo: »Zanesljiv pomeni, da so vrednosti blizu $20$. Zato A redko pride do $23$ ($z = 3$).« -/
theorem kviz4_A : ((23 : ℝ) - 20) / 1 = 3 ∧ (Nor 20 1).real (Ioi 23) < 0.002 ∧ 0.997 < (Nor 20 1).real (Ioo 17 23) := by
  obtain ⟨-, -, -, -, -, -, t⟩ := tabela
  refine ⟨by norm_num, ?_, ?_⟩
  · rw [x_vec 20 1 23 3 (by norm_num) (by norm_num)]; norm_num at *; linarith
  · rw [show (17 : ℝ) = 20 - 3 * 1 by norm_num, show (23 : ℝ) = 20 + 3 * 1 by norm_num, pas_k _ _ _ (by norm_num) (by norm_num)]
    norm_num at *; linarith

/-- Preveri se 4: P_B(X > 23) ≈ 16 % (z = 1, σ = 3), P_A(X > 23) ≈ 0,13 % (z = 3, σ = 1); pri B je večja.
trditev: MAT-SS-4/statistika#kviz4-verjetnosti
besedilo: »$P = 0{,}5 - 0{,}3413 \approx 16\,\%$; pri A je $z = 3$, $P \approx 0{,}13\,\%$.« -/
theorem kviz4_verjetnosti : ((23 : ℝ) - 20) / 3 = 1 ∧ (Nor 20 3).real (Ioi 23) = 0.5 - Φ 1 ∧
    |(Nor 20 3).real (Ioi 23) * 100 - 16| < 0.5 ∧ ((23 : ℝ) - 20) / 1 = 3 ∧
    |(Nor 20 1).real (Ioi 23) * 100 - 0.13| ≤ 0.005 ∧ (Nor 20 1).real (Ioi 23) < (Nor 20 3).real (Ioi 23) := by
  obtain ⟨-, b, -, -, -, -, t⟩ := tabela
  have hB : (Nor 20 3).real (Ioi 23) = 0.5 - Φ 1 := x_vec 20 3 23 1 (by norm_num) (by norm_num)
  have hA : (Nor 20 1).real (Ioi 23) = 0.5 - Φ 3 := x_vec 20 1 23 3 (by norm_num) (by norm_num)
  refine ⟨by norm_num, hB, ?_, by norm_num, ?_, ?_⟩
  · rw [hB, abs_lt]; constructor <;> norm_num at * <;> linarith
  · rw [hA, abs_le]; constructor <;> norm_num at * <;> linarith
  · rw [hA, hB]; norm_num at *; linarith

/-! ## Primeri izpolnljivosti (izrek, uporabljen na konkretnih vrednostih) -/

/-- Predpostavke trditve `igrice_modus` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  igrice_modus.2 20 (by decide) (by decide)

end Evklid.Lekcije.MAT_SS_4.Statistika
