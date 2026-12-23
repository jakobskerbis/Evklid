/-
vir: content/lessons/MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje.md
sha256: 43716f35659c704c2e2ad34776f5094ddb4948cce6f2d8a303155e2052e30d11
Model: zaporedje a₁, …, aₙ je `a : Fin n → ℝ`, urejeno zaporedje je `Monotone a`, razporeditev istih števil je
`b ∘ σ` s permutacijo σ; »enako urejeni« je `Monovary a b`, »nasprotno urejeni« `Antivary a b`. Obrnjeni vrstni red
bₙ, …, b₁ je `b (Fin.rev i)`. Dolžina puščice je norma v `EuclideanSpace ℝ (Fin 2)`, dolžina sence je
|a·b|/|b|, predznačena dolžina (a·b)/|b|, |b| ≠ 0. »Povprečje« n števil je vsota, deljena z n, n ≠ 0. Enote
(ure, evri, točke) so izpuščene; popusti so v odstotkih, prihranek v stotinah evra pri vseh razporeditvah kuponov.
Ni v Leanu: risbe pravokotnikov in puščic, potek simulacije (dokazane so njene vrednosti 70, 42, 5180),
zgodbe (žetoni, triatlonka, trgovina) kot besedilo,
navodila za reševanje (»preveri predznake«, »dokončaj sam«), vprašanja in ponujeni odgovori kvizov.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_SS.CauchySchwarzevaNeenakostInUrejanje

open Finset

/-! ## Zamenjava in neenakost urejanja -/

/-- Razlaga 1, tabela: množitelji 1, 2, 3 za žetone 2, 5, 8.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#zetoni-123
besedilo: »| $\times 1$ | $\times 2$ | $\times 3$ | $36$ |« -/
theorem zetoni_123 : (2 : ℝ) * 1 + 5 * 2 + 8 * 3 = 36 := by norm_num

/-- Razlaga 1, tabela: množitelji 1, 3, 2 za žetone 2, 5, 8.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#zetoni-132
besedilo: »| $\times 1$ | $\times 3$ | $\times 2$ | $33$ |« -/
theorem zetoni_132 : (2 : ℝ) * 1 + 5 * 3 + 8 * 2 = 33 := by norm_num

/-- Razlaga 1, tabela: množitelji 2, 1, 3 za žetone 2, 5, 8.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#zetoni-213
besedilo: »| $\times 2$ | $\times 1$ | $\times 3$ | $33$ |« -/
theorem zetoni_213 : (2 : ℝ) * 2 + 5 * 1 + 8 * 3 = 33 := by norm_num

/-- Razlaga 1, tabela: množitelji 2, 3, 1 za žetone 2, 5, 8.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#zetoni-231
besedilo: »| $\times 2$ | $\times 3$ | $\times 1$ | $27$ |« -/
theorem zetoni_231 : (2 : ℝ) * 2 + 5 * 3 + 8 * 1 = 27 := by norm_num

/-- Razlaga 1, tabela: množitelji 3, 1, 2 za žetone 2, 5, 8.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#zetoni-312
besedilo: »| $\times 3$ | $\times 1$ | $\times 2$ | $27$ |« -/
theorem zetoni_312 : (2 : ℝ) * 3 + 5 * 1 + 8 * 2 = 27 := by norm_num

/-- Razlaga 1, tabela: množitelji 3, 2, 1 za žetone 2, 5, 8.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#zetoni-321
besedilo: »| $\times 3$ | $\times 2$ | $\times 1$ | $24$ |« -/
theorem zetoni_321 : (2 : ℝ) * 3 + 5 * 2 + 8 * 1 = 24 := by norm_num

/-- Razlaga 1: vseh šest razporeditev množiteljev 1, 2, 3 na žetone 2, 5, 8 da 36, 33, 33, 27, 27, 24; enako urejena da največ, nasprotno urejena najmanj.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#zetoni-sest
besedilo: »V zgornji vrsti najširši pravokotnik dobi največjo višino in skupna ploščina je največja. V spodnji vrsti je ravno obratno. Vseh šest razporeditev pokaže tabela« -/
theorem zetoni_sest : Fintype.card (Equiv.Perm (Fin 3)) = 6 ∧
    (univ : Finset (Equiv.Perm (Fin 3))).val.map (fun σ => ∑ i, (![2, 5, 8] i : ℕ) * ![1, 2, 3] (σ i)) =
      {36, 33, 33, 27, 27, 24} ∧
    (∑ i, (![2, 5, 8] i : ℕ) * ![1, 2, 3] i = 36 ∧ ∀ σ : Equiv.Perm (Fin 3), ∑ i, (![2, 5, 8] i : ℕ) * ![1, 2, 3] (σ i) ≤ 36) ∧
    (∑ i, (![2, 5, 8] i : ℕ) * ![3, 2, 1] i = 24 ∧
      ∀ σ : Equiv.Perm (Fin 3), 24 ≤ ∑ i, (![2, 5, 8] i : ℕ) * ![1, 2, 3] (σ i)) :=
  ⟨rfl, by decide, ⟨by decide, by decide⟩, by decide, by decide⟩

/-- Razlaga 2: pri aᵢ < aⱼ in bᵢ < bⱼ je urejena razporeditev strogo večja od navzkrižne.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#zamenjava-visin
besedilo: »Če ožji dobi nižjo višino, širši pa višjo, je ploščina večja kot navzkriž.« -/
theorem zamenjava_visin {ai aj bi bj : ℝ} (ha : ai < aj) (hb : bi < bj) :
    ai * bj + aj * bi < ai * bi + aj * bj := by
  nlinarith [mul_pos (sub_pos.mpr ha) (sub_pos.mpr hb)]

example := zamenjava_visin (ai := 5) (aj := 8) (bi := 2) (bj := 3) (by norm_num) (by norm_num)

/-- Razlaga 2: razlika ploščin je ploščina majhnega pravokotnika.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#razlika-ploscin
besedilo: »(a_j b_j + a_i b_i) - (a_i b_j + a_j b_i) = (a_j - a_i)(b_j - b_i)« -/
theorem razlika_ploscin (ai aj bi bj : ℝ) :
    (aj * bj + ai * bi) - (ai * bj + aj * bi) = (aj - ai) * (bj - bi) := by ring

/-- Razlaga 2 (premisli): od 2·1 + 5·2 + 8·3 = 36 izgubiš 3 točke, 2·1 + 5·3 + 8·2 = 33.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#izguba-treh-tock
besedilo: »Izgubiš $(8 - 5)(3 - 2) = 3$ točke, ostane $33$.« -/
theorem izguba_treh_tock :
    ((8 : ℝ) - 5) * (3 - 2) = 3 ∧ (2 : ℝ) * 1 + 5 * 2 + 8 * 3 = 36 ∧ (36 : ℝ) - 3 = 33 ∧
      (2 : ℝ) * 1 + 5 * 3 + 8 * 2 = 33 := by norm_num

/-- Razlaga 3: zamenjava napačnega para (aᵢ ≤ aⱼ, a cᵢ ≥ cⱼ) vsoto spremeni za (aⱼ − aᵢ)(cᵢ − cⱼ) ≥ 0, torej je ne zmanjša.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#popravek-para
besedilo: »Ker lahko vsak napačen par popravimo z zamenjavo« -/
theorem popravek_para {n : ℕ} (a c : Fin n → ℝ) {i j : Fin n} (hij : i ≠ j) (ha : a i ≤ a j) (hc : c j ≤ c i) :
    ∑ k, a k * c (Equiv.swap i j k) - ∑ k, a k * c k = (a j - a i) * (c i - c j) ∧
      ∑ k, a k * c k ≤ ∑ k, a k * c (Equiv.swap i j k) := by
  have h : ∑ k, a k * c (Equiv.swap i j k) - ∑ k, a k * c k = (a j - a i) * (c i - c j) := by
    rw [← sum_sub_distrib, Fintype.sum_eq_add i j hij]
    · simp only [Equiv.swap_apply_left, Equiv.swap_apply_right]; ring
    · rintro x ⟨h1, h2⟩
      rw [Equiv.swap_apply_of_ne_of_ne h1 h2, sub_self]
  exact ⟨h, by nlinarith [mul_nonneg (sub_nonneg.mpr ha) (sub_nonneg.mpr hc)]⟩

example := popravek_para (![2, 5]) (![3, 1]) (i := 0) (j := 1) (by decide) (by simp; norm_num) (by simp)

/-- Razlaga 3, neenakost urejanja: vsaka razporeditev c = b ∘ σ da največ toliko kot enako urejena.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#urejanje-najvecja
besedilo: »a_1 c_1 + \dots + a_n c_n \le a_1 b_1 + \dots + a_n b_n« -/
theorem urejanje_najvecja {n : ℕ} {a b : Fin n → ℝ} (ha : Monotone a) (hb : Monotone b)
    (σ : Equiv.Perm (Fin n)) : ∑ i, a i * b (σ i) ≤ ∑ i, a i * b i :=
  (ha.monovary hb).sum_mul_comp_perm_le_sum_mul

example := urejanje_najvecja (a := fun i : Fin 3 => (i : ℝ)) (b := fun i : Fin 3 => (i : ℝ))
  (fun i j h => by simpa using h) (fun i j h => by simpa using h) (Equiv.swap 0 1)

/-- Razlaga 3, neenakost urejanja: vsaka razporeditev da vsaj toliko kot nasprotno urejena.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#urejanje-najmanjsa
besedilo: »a_1 c_1 + \dots + a_n c_n \ge a_1 b_n + \dots + a_n b_1« -/
theorem urejanje_najmanjsa {n : ℕ} {a b : Fin n → ℝ} (ha : Monotone a) (hb : Monotone b)
    (σ : Equiv.Perm (Fin n)) : ∑ i, a i * b (σ i) ≥ ∑ i, a i * b (Fin.rev i) := by
  have hr : Antitone (fun i => b (Fin.rev i)) := fun i j h => hb (Fin.rev_le_rev.mpr h)
  have h := (ha.antivary hr).sum_mul_le_sum_mul_comp_perm (σ := σ.trans Fin.revPerm)
  simpa using h

example := urejanje_najmanjsa (a := fun i : Fin 3 => (i : ℝ)) (b := fun i : Fin 3 => (i : ℝ))
  (fun i j h => by simpa using h) (fun i j h => by simpa using h) (Equiv.swap 0 1)

/-- Razlaga 3 (hiter primer): a² + b² + c² ≥ ab + bc + ca za vsa realna števila.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#kvadrati-in-produkti
besedilo: »Zato je $a \cdot a + b \cdot b + c \cdot c \ge a \cdot b + b \cdot c + c \cdot a$, torej $a^2 + b^2 + c^2 \ge ab + bc + ca$ za vsa realna števila.« -/
theorem kvadrati_in_produkti (a b c : ℝ) :
    a * a + b * b + c * c ≥ a * b + b * c + c * a ∧ a ^ 2 + b ^ 2 + c ^ 2 ≥ a * b + b * c + c * a := by
  constructor <;> nlinarith [sq_nonneg (a - b), sq_nonneg (b - c), sq_nonneg (c - a)]

/-! ## Čebišev -/

/-- Razlaga 4, prva vrstica tabele.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#vrstica-456
besedilo: »| $4, 5, 6$ | $1 \cdot 4 + 2 \cdot 5 + 3 \cdot 6 = 32$ |« -/
theorem vrstica_456 : (1 : ℝ) * 4 + 2 * 5 + 3 * 6 = 32 := by norm_num

/-- Razlaga 4, druga vrstica tabele.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#vrstica-564
besedilo: »| $5, 6, 4$ | $1 \cdot 5 + 2 \cdot 6 + 3 \cdot 4 = 29$ |« -/
theorem vrstica_564 : (1 : ℝ) * 5 + 2 * 6 + 3 * 4 = 29 := by norm_num

/-- Razlaga 4, tretja vrstica tabele.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#vrstica-645
besedilo: »| $6, 4, 5$ | $1 \cdot 6 + 2 \cdot 4 + 3 \cdot 5 = 29$ |« -/
theorem vrstica_645 : (1 : ℝ) * 6 + 2 * 4 + 3 * 5 = 29 := by norm_num

/-- Razlaga 4: vsota ciklično zamaknjenih vrstic je produkt vsot (splošno in za dana števila), 90 ≤ 96.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#vsota-vrstic
besedilo: »Vsota vseh treh vrstic je $90 = (1 + 2 + 3)(4 + 5 + 6)$: vsak $a_i$ se v treh vrsticah pomnoži z vsakim $b_j$ natanko enkrat. Vsaka vrstica je največ $32$, zato je $90 \le 3 \cdot 32 = 96$.« -/
theorem vsota_vrstic :
    (∀ a b : Fin 3 → ℝ, ∑ s : Fin 3, ∑ i, a i * b (i + s) = (∑ i, a i) * ∑ j, b j) ∧
      (32 : ℝ) + 29 + 29 = 90 ∧ (90 : ℝ) = (1 + 2 + 3) * (4 + 5 + 6) ∧ (32 : ℝ) ≤ 32 ∧ (29 : ℝ) ≤ 32 ∧
      (90 : ℝ) ≤ 3 * 32 ∧ (3 : ℝ) * 32 = 96 := by
  refine ⟨fun a b => ?_, by norm_num⟩
  simp only [Fin.sum_univ_three, Fin.isValue, Fin.reduceAdd]
  ring

/-- Razlaga 4, Čebiševa neenakost za enako urejeni zaporedji.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#cebisev
besedilo: »$$(a_1 + \dots + a_n)(b_1 + \dots + b_n) \le n(a_1 b_1 + \dots + a_n b_n)$$« -/
theorem cebisev {n : ℕ} {a b : Fin n → ℝ} (h : Monovary a b) :
    (∑ i, a i) * (∑ i, b i) ≤ n * ∑ i, a i * b i := by
  simpa using h.sum_mul_sum_le_card_mul_sum

example := cebisev (a := fun i : Fin 3 => (i : ℝ)) (b := fun i => (i : ℝ)) (fun _ _ h => h.le)

/-- Razlaga 4 (premisli): pri nasprotno urejenih je dana razporeditev najmanjša in neenakost se obrne.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#cebisev-nasprotno
besedilo: »Takrat je dana razporeditev najmanjša med vsemi, zato je vsaka vrstica ciklične tabele vsaj tolikšna kot ona. Dobimo $n(a_1 b_1 + \dots + a_n b_n) \le (a_1 + \dots + a_n)(b_1 + \dots + b_n)$.« -/
theorem cebisev_nasprotno {n : ℕ} {a b : Fin n → ℝ} (h : Antivary a b) :
    (∀ σ : Equiv.Perm (Fin n), ∑ i, a i * b i ≤ ∑ i, a i * b (σ i)) ∧
      n * ∑ i, a i * b i ≤ (∑ i, a i) * (∑ i, b i) :=
  ⟨fun _ => h.sum_mul_le_sum_mul_comp_perm, by simpa using h.card_mul_sum_le_sum_mul_sum⟩

example := cebisev_nasprotno (a := fun i : Fin 3 => (i : ℝ)) (b := fun i => -(i : ℝ))
  (fun _ _ h => (neg_lt_neg_iff.mp h).le)

/-! ## Cauchy-Schwarz in Engel -/

/-- Razlaga 5: skalarni produkt ne preseže produkta dolžin; dolžina je koren vsote kvadratov; kvadrirana oblika.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#cs-v-ravnini
besedilo: »Vsota $a_1 b_1 + a_2 b_2$ je skalarni produkt in nikoli ne preseže produkta dolžin. Dolžina puščice $(a_1, a_2)$ je $\sqrt{a_1^2 + a_2^2}$, zato po kvadriranju trdimo $(a_1 b_1 + a_2 b_2)^2 \le (a_1^2 + a_2^2)(b_1^2 + b_2^2)$.« -/
theorem cs_v_ravnini (a₁ a₂ b₁ b₂ : ℝ) :
    inner ℝ !₂[a₁, a₂] !₂[b₁, b₂] = a₁ * b₁ + a₂ * b₂ ∧ ‖!₂[a₁, a₂]‖ = √(a₁ ^ 2 + a₂ ^ 2) ∧
      a₁ * b₁ + a₂ * b₂ ≤ ‖!₂[a₁, a₂]‖ * ‖!₂[b₁, b₂]‖ ∧
      (a₁ * b₁ + a₂ * b₂) ^ 2 ≤ (a₁ ^ 2 + a₂ ^ 2) * (b₁ ^ 2 + b₂ ^ 2) := by
  have h1 : inner ℝ !₂[a₁, a₂] !₂[b₁, b₂] = a₁ * b₁ + a₂ * b₂ := by
    simp [PiLp.inner_apply, Fin.sum_univ_two]; ring
  refine ⟨h1, by simp [EuclideanSpace.norm_eq, Fin.sum_univ_two], h1 ▸ real_inner_le_norm _ _, ?_⟩
  nlinarith [sq_nonneg (a₁ * b₂ - a₂ * b₁)]

/-- Razlaga 5, Lagrangeva identiteta za n = 2.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#lagrange
besedilo: »(a_1^2 + a_2^2)(b_1^2 + b_2^2) - (a_1 b_1 + a_2 b_2)^2 = (a_1 b_2 - a_2 b_1)^2« -/
theorem lagrange (a₁ a₂ b₁ b₂ : ℝ) :
    (a₁ ^ 2 + a₂ ^ 2) * (b₁ ^ 2 + b₂ ^ 2) - (a₁ * b₁ + a₂ * b₂) ^ 2 = (a₁ * b₂ - a₂ * b₁) ^ 2 := by ring

/-- Razlaga 5, Cauchy-Schwarzeva neenakost za poljubna realna zaporedja.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#cauchy-schwarz
besedilo: »$$(a_1 b_1 + \dots + a_n b_n)^2 \le (a_1^2 + \dots + a_n^2)(b_1^2 + \dots + b_n^2)$$« -/
theorem cauchy_schwarz {n : ℕ} (a b : Fin n → ℝ) :
    (∑ i, a i * b i) ^ 2 ≤ (∑ i, a i ^ 2) * ∑ i, b i ^ 2 := sum_mul_sq_le_sq_mul_sq _ _ _

/-- Razpis f(x) = ∑ (aᵢx − bᵢ)² = Ax² + Bx + C.
pomozno -/
theorem razpis_f {n : ℕ} (a b : Fin n → ℝ) (x : ℝ) :
    ∑ i, (a i * x - b i) ^ 2 =
      (∑ i, a i ^ 2) * x ^ 2 + (-2 * ∑ i, a i * b i) * x + ∑ i, b i ^ 2 := by
  simp only [mul_sum, sum_mul, ← sum_add_distrib]
  exact sum_congr rfl fun i _ => by ring

/-- Enakost v Cauchy-Schwarzu: za a ≠ 0 velja natanko pri bᵢ = t·aᵢ.
pomozno -/
theorem cs_enakost {n : ℕ} (a b : Fin n → ℝ) :
    ((∃ t : ℝ, ∀ i, b i = t * a i) →
      (∑ i, a i * b i) ^ 2 = (∑ i, a i ^ 2) * ∑ i, b i ^ 2) ∧
    (a ≠ 0 → (∑ i, a i * b i) ^ 2 = (∑ i, a i ^ 2) * ∑ i, b i ^ 2 → ∃ t : ℝ, ∀ i, b i = t * a i) := by
  constructor
  · rintro ⟨t, ht⟩
    have h1 : ∑ i, a i * b i = t * ∑ i, a i ^ 2 := by
      rw [mul_sum]; exact sum_congr rfl fun i _ => by rw [ht]; ring
    have h2 : ∑ i, b i ^ 2 = t ^ 2 * ∑ i, a i ^ 2 := by
      rw [mul_sum]; exact sum_congr rfl fun i _ => by rw [ht]; ring
    rw [h1, h2]; ring
  · intro ha h
    obtain ⟨j, hj⟩ := Function.ne_iff.mp ha
    have hA : 0 < ∑ i, a i ^ 2 :=
      sum_pos' (fun i _ => sq_nonneg _) ⟨j, Finset.mem_univ j, by have : a j ≠ 0 := hj; positivity⟩
    refine ⟨(∑ i, a i * b i) / ∑ i, a i ^ 2, fun i => ?_⟩
    have h0 : ∑ i, (a i * ((∑ i, a i * b i) / ∑ i, a i ^ 2) - b i) ^ 2 = 0 := by
      rw [razpis_f]
      field_simp
      linarith
    have := (sum_eq_zero_iff_of_nonneg (fun i _ => sq_nonneg _)).mp h0 i (Finset.mem_univ i)
    have h3 := pow_eq_zero_iff (two_ne_zero) |>.mp this
    linarith

/-- Razlaga 5, dokaz: pri a = 0 sta obe strani 0; pri a ≠ 0 je A > 0, f ≥ 0 z razpisom Ax² + Bx + C nima dveh različnih ničel in B² − 4AC ≤ 0. Enakost velja pri sorazmernih zaporedjih, pri a ≠ 0 samo tedaj.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#cs-dokaz
besedilo: »če so vsi $a_i$ enaki $0$, sta obe strani enaki $0$. Sicer vzemi funkcijo $f(x) = (a_1 x - b_1)^2 + \dots + (a_n x - b_n)^2$, ki ni nikoli negativna. Ko kvadrate razpišeš, je to kvadratna funkcija $Ax^2 + Bx + C$ z $A = a_1^2 + \dots + a_n^2 > 0$, $B = -2(a_1 b_1 + \dots + a_n b_n)$ in $C = b_1^2 + \dots + b_n^2$. Funkcija brez negativnih vrednosti nima dveh različnih ničel, zato $B^2 - 4AC \le 0$; po deljenju s $4$ je to natanko zgornja neenakost. Enakost velja, ko sta zaporedji **sorazmerni**: $b_i = t a_i$ za neko število $t$.« -/
theorem cs_dokaz {n : ℕ} (a b : Fin n → ℝ) {A B C : ℝ} (hA : A = ∑ i, a i ^ 2)
    (hB : B = -2 * ∑ i, a i * b i) (hC : C = ∑ i, b i ^ 2) :
    (∀ x : ℝ, 0 ≤ ∑ i, (a i * x - b i) ^ 2) ∧
      (∀ x : ℝ, ∑ i, (a i * x - b i) ^ 2 = A * x ^ 2 + B * x + C) ∧
      (a ≠ 0 → 0 < A ∧ ∀ x y : ℝ, ∑ i, (a i * x - b i) ^ 2 = 0 → ∑ i, (a i * y - b i) ^ 2 = 0 → x = y) ∧
      (a = 0 → (∑ i, a i * b i) ^ 2 = 0 ∧ (∑ i, a i ^ 2) * ∑ i, b i ^ 2 = 0) ∧ B ^ 2 - 4 * A * C ≤ 0 ∧
      (B ^ 2 - 4 * A * C ≤ 0 ↔ (∑ i, a i * b i) ^ 2 ≤ (∑ i, a i ^ 2) * ∑ i, b i ^ 2) ∧
      ((∃ t : ℝ, ∀ i, b i = t * a i) → (∑ i, a i * b i) ^ 2 = (∑ i, a i ^ 2) * ∑ i, b i ^ 2) ∧
      (a ≠ 0 → (∑ i, a i * b i) ^ 2 = (∑ i, a i ^ 2) * ∑ i, b i ^ 2 → ∃ t : ℝ, ∀ i, b i = t * a i) := by
  have h1 : ∀ x : ℝ, 0 ≤ ∑ i, (a i * x - b i) ^ 2 := fun x => sum_nonneg fun i _ => sq_nonneg _
  have h2 : ∀ x : ℝ, ∑ i, (a i * x - b i) ^ 2 = A * x ^ 2 + B * x + C := fun x => by
    rw [hA, hB, hC]; exact razpis_f a b x
  refine ⟨h1, h2, fun ha => ?_, fun ha => by simp [ha], ?_, ?_, cs_enakost a b⟩
  · obtain ⟨j, hj⟩ := Function.ne_iff.mp ha
    refine ⟨hA ▸ sum_pos' (fun i _ => sq_nonneg _)
      ⟨j, Finset.mem_univ j, by have : a j ≠ 0 := hj; positivity⟩, fun x y hx hy => ?_⟩
    have e1 := pow_eq_zero_iff two_ne_zero |>.mp
      ((sum_eq_zero_iff_of_nonneg (fun i _ => sq_nonneg _)).mp hx j (Finset.mem_univ j))
    have e2 := pow_eq_zero_iff two_ne_zero |>.mp
      ((sum_eq_zero_iff_of_nonneg (fun i _ => sq_nonneg _)).mp hy j (Finset.mem_univ j))
    exact mul_left_cancel₀ (show a j ≠ 0 from hj) (by linarith)
  · have := discrim_le_zero (a := A) (b := B) (c := C) fun x => by
      have h := h1 x
      rw [h2 x] at h
      linarith [h, sq x, mul_comm A (x * x), congrArg (A * ·) (sq x)]
    simpa [discrim] using this
  · rw [hA, hB, hC]
    constructor <;> intro h <;> linarith

example := cs_dokaz (![1, 2]) (![3, 4]) rfl rfl rfl
example := ((cs_dokaz (![1, 2]) (![2, 4]) rfl rfl rfl).2.2.1 (fun h => by simpa using congrFun h 0)).2 2 2
  (by norm_num [Fin.sum_univ_two]) (by norm_num [Fin.sum_univ_two])

/-- Razlaga 6: izbira aᵢ = xᵢ/√yᵢ, bᵢ = √yᵢ pri yᵢ > 0.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#engel-izbira
besedilo: »Če v Cauchy-Schwarzu vzameš $a_i = \frac{x_i}{\sqrt{y_i}}$ in $b_i = \sqrt{y_i}$, pri pozitivnih $y_i$ je $a_i b_i = x_i$, $a_i^2 = \frac{x_i^2}{y_i}$ in $b_i^2 = y_i$« -/
theorem engel_izbira (x : ℝ) {y : ℝ} (hy : 0 < y) :
    x / √y * √y = x ∧ (x / √y) ^ 2 = x ^ 2 / y ∧ √y ^ 2 = y := by
  have h : √y ≠ 0 := (Real.sqrt_pos.mpr hy).ne'
  exact ⟨div_mul_cancel₀ _ h, by rw [div_pow, Real.sq_sqrt hy.le], Real.sq_sqrt hy.le⟩

example := engel_izbira 3 (y := 4) (by norm_num)

/-- Razlaga 6, Engelova oblika pri pozitivnih yᵢ.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#engel
besedilo: »$$\frac{x_1^2}{y_1} + \dots + \frac{x_n^2}{y_n} \ge \frac{(x_1 + \dots + x_n)^2}{y_1 + \dots + y_n}$$« -/
theorem engel {n : ℕ} (x : Fin n → ℝ) {y : Fin n → ℝ} (hy : ∀ i, 0 < y i) :
    ∑ i, x i ^ 2 / y i ≥ (∑ i, x i) ^ 2 / ∑ i, y i := sq_sum_div_le_sum_sq_div _ _ fun i _ => hy i

example := engel (n := 2) (![1, 2]) (y := fun _ => 1) (fun _ => one_pos)

/-- Razlaga 6: v Engelovi obliki velja enakost natanko tedaj, ko so vsi količniki xᵢ/yᵢ enaki; razlika strani je ∑ yᵢ(xᵢ/yᵢ − X/Y)².
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#engel-enakost
besedilo: »Enakost velja, ko so količniki $\frac{x_i}{y_i}$ vsi enaki.« -/
theorem engel_enakost {n : ℕ} (x : Fin n → ℝ) {y : Fin n → ℝ} (hy : ∀ i, 0 < y i) :
    ∑ i, x i ^ 2 / y i = (∑ i, x i) ^ 2 / ∑ i, y i ↔ ∀ i j, x i / y i = x j / y j := by
  rcases isEmpty_or_nonempty (Fin n) with hn | ⟨⟨j₀⟩⟩
  · simp
  have hY : 0 < ∑ i, y i := sum_pos (fun i _ => hy i) ⟨j₀, Finset.mem_univ _⟩
  constructor
  · intro h
    have e : ∑ i, y i * (x i / y i - (∑ i, x i) / ∑ i, y i) ^ 2 = 0 := by
      have e1 : ∀ i, y i * (x i / y i - (∑ i, x i) / ∑ i, y i) ^ 2 = x i ^ 2 / y i -
          2 * ((∑ i, x i) / ∑ i, y i) * x i + ((∑ i, x i) / ∑ i, y i) ^ 2 * y i := fun i => by
        have := (hy i).ne'
        generalize (∑ i, x i) / ∑ i, y i = s
        field_simp
        ring
      rw [sum_congr rfl fun i _ => e1 i, sum_add_distrib, sum_sub_distrib, ← mul_sum, ← mul_sum, h]
      field_simp
      ring
    have e2 := (sum_eq_zero_iff_of_nonneg fun i _ => mul_nonneg (hy i).le (sq_nonneg _)).mp e
    have e3 : ∀ i, x i / y i = (∑ i, x i) / ∑ i, y i := fun i => by
      have := pow_eq_zero_iff two_ne_zero |>.mp
        ((mul_eq_zero.mp (e2 i (Finset.mem_univ i))).resolve_left (hy i).ne')
      linarith
    exact fun i j => by rw [e3 i, e3 j]
  · intro h
    have e : ∀ i, x i = x j₀ / y j₀ * y i := fun i => (div_eq_iff (hy i).ne').mp (h i j₀)
    generalize x j₀ / y j₀ = k at e
    have e1 : ∑ i, x i ^ 2 / y i = k ^ 2 * ∑ i, y i := by
      rw [mul_sum]
      exact sum_congr rfl fun i _ => by rw [e i]; have := (hy i).ne'; field_simp
    have e2 : ∑ i, x i = k * ∑ i, y i := by rw [mul_sum]; exact sum_congr rfl fun i _ => e i
    rw [e1, e2]
    field_simp

example := engel_enakost (n := 2) (![1, 2]) (y := fun _ => 1) (fun _ => one_pos)

/-! ## Primer 1: žetoni -/

/-- Primer 1, korak 1.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#zetoni-urejeni
besedilo: »Žetone uredimo: $-2 < 1 < 3 < 5$.« -/
theorem zetoni_urejeni : (-2 : ℤ) < 1 ∧ (1 : ℤ) < 3 ∧ (3 : ℤ) < 5 := by norm_num

/-- Primer 1, korak 2: enako urejena razporeditev da 29, nobena od 24 razporeditev ne da več.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#zetoni-najvec
besedilo: »Največ: enako urejeno, $-2 \cdot 1 + 1 \cdot 2 + 3 \cdot 3 + 5 \cdot 4 = 29$.« -/
theorem zetoni_najvec : (-2 : ℤ) * 1 + 1 * 2 + 3 * 3 + 5 * 4 = 29 ∧
    ∀ σ : Equiv.Perm (Fin 4), ∑ i, (![-2, 1, 3, 5] i : ℤ) * ![1, 2, 3, 4] (σ i) ≤ 29 := by
  refine ⟨by norm_num, by decide⟩

/-- Primer 1, korak 3: nasprotno urejena razporeditev da 6, nobena ne da manj.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#zetoni-najmanj
besedilo: »Najmanj: nasprotno urejeno, $(-2) \cdot 4 + 1 \cdot 3 + 3 \cdot 2 + 5 \cdot 1 = 6$.« -/
theorem zetoni_najmanj : (-2 : ℤ) * 4 + 1 * 3 + 3 * 2 + 5 * 1 = 6 ∧
    ∀ σ : Equiv.Perm (Fin 4), 6 ≤ ∑ i, (![-2, 1, 3, 5] i : ℤ) * ![1, 2, 3, 4] (σ i) := by
  refine ⟨by norm_num, by decide⟩

/-! ## Primer 2: najmanjša vsota kvadratov -/

/-- Primer 2 (formula): Cauchy-Schwarz za n = 3 in enakost pri bᵢ = t·aᵢ.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#cs-tri
besedilo: »$(a_1 b_1 + a_2 b_2 + a_3 b_3)^2 \le (a_1^2 + a_2^2 + a_3^2)(b_1^2 + b_2^2 + b_3^2)$, enakost pri $b_i = t a_i$« -/
theorem cs_tri (a₁ a₂ a₃ b₁ b₂ b₃ : ℝ) :
    (a₁ * b₁ + a₂ * b₂ + a₃ * b₃) ^ 2 ≤ (a₁ ^ 2 + a₂ ^ 2 + a₃ ^ 2) * (b₁ ^ 2 + b₂ ^ 2 + b₃ ^ 2) ∧
      ∀ t : ℝ, (a₁ * (t * a₁) + a₂ * (t * a₂) + a₃ * (t * a₃)) ^ 2 =
        (a₁ ^ 2 + a₂ ^ 2 + a₃ ^ 2) * ((t * a₁) ^ 2 + (t * a₂) ^ 2 + (t * a₃) ^ 2) := by
  refine ⟨?_, fun t => by ring⟩
  nlinarith [sq_nonneg (a₁ * b₂ - a₂ * b₁), sq_nonneg (a₂ * b₃ - a₃ * b₂), sq_nonneg (a₁ * b₃ - a₃ * b₁)]

/-- Primer 2, korak 1: pri a = (1, 2, 2), b = (x, y, z) je leva vsota x + 2y + 2z.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#izbira-zaporedij
besedilo: »Izberemo $(a_1, a_2, a_3) = (1, 2, 2)$ in $(b_1, b_2, b_3) = (x, y, z)$, da je leva vsota natanko dani pogoj.« -/
theorem izbira_zaporedij (x y z : ℝ) :
    ∑ i, (![1, 2, 2] i : ℝ) * ![x, y, z] i = x + 2 * y + 2 * z := by
  simp [Fin.sum_univ_three]

/-- Primer 2, korak 2.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#primer2-cs
besedilo: »Cauchy-Schwarz: $9^2 \le (1 + 4 + 4)(x^2 + y^2 + z^2)$, torej $81 \le 9(x^2 + y^2 + z^2)$.« -/
theorem primer2_cs {x y z : ℝ} (h : x + 2 * y + 2 * z = 9) :
    (9 : ℝ) ^ 2 ≤ (1 + 4 + 4) * (x ^ 2 + y ^ 2 + z ^ 2) ∧ 81 ≤ 9 * (x ^ 2 + y ^ 2 + z ^ 2) := by
  have := (cs_tri 1 2 2 x y z).1
  rw [show 1 * x + 2 * y + 2 * z = (9 : ℝ) by linarith] at this
  constructor <;> linarith

example := primer2_cs (x := 1) (y := 2) (z := 2) (by norm_num)

/-- Primer 2, korak 3.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#primer2-meja
besedilo: »Delimo z $9$: $x^2 + y^2 + z^2 \ge 9$.« -/
theorem primer2_meja {x y z : ℝ} (h : x + 2 * y + 2 * z = 9) : x ^ 2 + y ^ 2 + z ^ 2 ≥ 9 := by
  linarith [(primer2_cs h).2]

example := primer2_meja (x := 1) (y := 2) (z := 2) (by norm_num)

/-- Primer 2, korak 4: sorazmerna trojica t(1, 2, 2) izpolni pogoj natanko pri t = 1.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#primer2-enakost
besedilo: »Enakost: $(x, y, z) = t(1, 2, 2)$. Vstavimo v pogoj: $t + 4t + 4t = 9$, torej $t = 1$.« -/
theorem primer2_enakost (t : ℝ) :
    (t * 1 + 2 * (t * 2) + 2 * (t * 2) = 9 ↔ t + 4 * t + 4 * t = 9) ∧ (t + 4 * t + 4 * t = 9 ↔ t = 1) := by
  constructor <;> constructor <;> intro h <;> linarith

/-- Primer 2, korak 5.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#primer2-preizkus
besedilo: »Preizkus: pogoj $1 + 2 \cdot 2 + 2 \cdot 2 = 9$ drži, vsota kvadratov pa je $1^2 + 2^2 + 2^2 = 9$.« -/
theorem primer2_preizkus :
    (1 : ℝ) + 2 * 2 + 2 * 2 = 9 ∧ (1 : ℝ) ^ 2 + 2 ^ 2 + 2 ^ 2 = 9 := by norm_num

/-- Primer 2, odgovor: 9 je najmanjša vrednost in jo doseže natanko (1, 2, 2).
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#primer2-odgovor
besedilo: »Odgovor: najmanjša vrednost je $9$, dosežemo jo pri $x = 1$, $y = 2$, $z = 2$.« -/
theorem primer2_odgovor :
    IsLeast {s : ℝ | ∃ x y z : ℝ, x + 2 * y + 2 * z = 9 ∧ s = x ^ 2 + y ^ 2 + z ^ 2} 9 ∧
      ∀ x y z : ℝ, (x + 2 * y + 2 * z = 9 ∧ x ^ 2 + y ^ 2 + z ^ 2 = 9) ↔ (x = 1 ∧ y = 2 ∧ z = 2) := by
  refine ⟨⟨⟨1, 2, 2, by norm_num, by norm_num⟩, ?_⟩, fun x y z => ⟨?_, ?_⟩⟩
  · rintro s ⟨x, y, z, h, rfl⟩
    exact primer2_meja h
  · rintro ⟨h, h9⟩
    have h0 : (x - 1) ^ 2 + (y - 2) ^ 2 + (z - 2) ^ 2 = 0 := by nlinarith
    refine ⟨?_, ?_, ?_⟩ <;>
      nlinarith [sq_nonneg (x - 1), sq_nonneg (y - 2), sq_nonneg (z - 2)]
  · rintro ⟨rfl, rfl, rfl⟩; norm_num

/-! ## Primer 3: triatlonka -/

/-- Primer 3 (formula): Engelova oblika za tri člene, enakost pri enakih količnikih xᵢ/yᵢ.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#engel-tri
besedilo: »Engelova oblika: $\dfrac{x_1^2}{y_1} + \dfrac{x_2^2}{y_2} + \dfrac{x_3^2}{y_3} \ge \dfrac{(x_1 + x_2 + x_3)^2}{y_1 + y_2 + y_3}$, enakost pri enakih $\dfrac{x_i}{y_i}$« -/
theorem engel_tri (x₁ x₂ x₃ : ℝ) {y₁ y₂ y₃ : ℝ} (h₁ : 0 < y₁) (h₂ : 0 < y₂) (h₃ : 0 < y₃) :
    x₁ ^ 2 / y₁ + x₂ ^ 2 / y₂ + x₃ ^ 2 / y₃ ≥ (x₁ + x₂ + x₃) ^ 2 / (y₁ + y₂ + y₃) ∧
      (x₁ / y₁ = x₂ / y₂ → x₂ / y₂ = x₃ / y₃ →
        x₁ ^ 2 / y₁ + x₂ ^ 2 / y₂ + x₃ ^ 2 / y₃ = (x₁ + x₂ + x₃) ^ 2 / (y₁ + y₂ + y₃)) := by
  constructor
  · have := engel (n := 3) ![x₁, x₂, x₃] (y := ![y₁, y₂, y₃])
      (by intro i; fin_cases i <;> simpa)
    simpa [Fin.sum_univ_three] using this
  · intro h12 h23
    obtain ⟨k, hk⟩ : ∃ k, k = x₁ / y₁ := ⟨_, rfl⟩
    have e1 : x₁ = k * y₁ := by rw [hk]; field_simp
    have e2 : x₂ = k * y₂ := by rw [hk, h12]; field_simp
    have e3 : x₃ = k * y₃ := by rw [hk, h12, h23]; field_simp
    have hs : y₁ + y₂ + y₃ ≠ 0 := by positivity
    rw [e1, e2, e3]
    field_simp

example := (engel_tri 2 4 6 (y₁ := 1) (y₂ := 2) (y₃ := 3) (by norm_num) (by norm_num) (by norm_num)).2
  (by norm_num) (by norm_num)

/-- Primer 3, korak 1.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#prvi-clen
besedilo: »Prvi člen zapišemo kot ulomek: $h_1^2 = \frac{h_1^2}{1}$.« -/
theorem prvi_clen (h₁ : ℝ) : h₁ ^ 2 = h₁ ^ 2 / 1 := by ring

/-- Primer 3, korak 2: pri 12 urah je U vsaj 24, enako 24 pa natanko pri (2, 4, 6).
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#triatlon-engel
besedilo: »Engel: $U \ge \frac{(h_1 + h_2 + h_3)^2}{1 + 2 + 3} = \frac{144}{6} = 24$.« -/
theorem triatlon_engel {h₁ h₂ h₃ : ℝ} (h : h₁ + h₂ + h₃ = 12) :
    h₁ ^ 2 + h₂ ^ 2 / 2 + h₃ ^ 2 / 3 ≥ (h₁ + h₂ + h₃) ^ 2 / (1 + 2 + 3) ∧
      (h₁ + h₂ + h₃) ^ 2 / (1 + 2 + 3) = 144 / 6 ∧ (144 : ℝ) / 6 = 24 ∧
      (h₁ ^ 2 + h₂ ^ 2 / 2 + h₃ ^ 2 / 3 = 24 ↔ h₁ = 2 ∧ h₂ = 4 ∧ h₃ = 6) := by
  have e := (engel_tri h₁ h₂ h₃ (y₁ := 1) (y₂ := 2) (y₃ := 3) (by norm_num) (by norm_num) (by norm_num)).1
  refine ⟨by simpa using e, by rw [h]; norm_num, by norm_num, fun hU => ?_, ?_⟩
  · have h0 : (h₁ - 2) ^ 2 + (h₂ - 4) ^ 2 / 2 + (h₃ - 6) ^ 2 / 3 = 0 := by nlinarith
    refine ⟨?_, ?_, ?_⟩ <;>
      nlinarith [sq_nonneg (h₁ - 2), sq_nonneg (h₂ - 4), sq_nonneg (h₃ - 6)]
  · rintro ⟨rfl, rfl, rfl⟩; norm_num

example := triatlon_engel (h₁ := 2) (h₂ := 4) (h₃ := 6) (by norm_num)

/-- Primer 3, korak 3.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#triatlon-enakost
besedilo: »Enakost: $\frac{h_1}{1} = \frac{h_2}{2} = \frac{h_3}{3} = k$, torej $h_1 = k$, $h_2 = 2k$, $h_3 = 3k$.« -/
theorem triatlon_enakost (h₁ h₂ h₃ k : ℝ) :
    (h₁ / 1 = k ∧ h₂ / 2 = k ∧ h₃ / 3 = k) ↔ (h₁ = k ∧ h₂ = 2 * k ∧ h₃ = 3 * k) := by
  constructor <;> rintro ⟨h1, h2, h3⟩ <;> refine ⟨?_, ?_, ?_⟩ <;> linarith

/-- Primer 3, korak 4.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#triatlon-k
besedilo: »Iz $k + 2k + 3k = 12$ sledi $k = 2$, torej $h_1 = 2$, $h_2 = 4$, $h_3 = 6$.« -/
theorem triatlon_k (h₁ h₂ h₃ k : ℝ) :
    (h₁ = k ∧ h₂ = 2 * k ∧ h₃ = 3 * k ∧ k + 2 * k + 3 * k = 12) ↔ (k = 2 ∧ h₁ = 2 ∧ h₂ = 4 ∧ h₃ = 6) := by
  constructor
  · rintro ⟨h1, h2, h3, h4⟩
    refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨rfl, rfl, rfl, rfl⟩; norm_num

/-- Primer 3, korak 5.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#triatlon-preizkus
besedilo: »Preizkus: $2^2 + \frac{4^2}{2} + \frac{6^2}{3} = 4 + 8 + 12 = 24$.« -/
theorem triatlon_preizkus :
    (2 : ℝ) ^ 2 + 4 ^ 2 / 2 + 6 ^ 2 / 3 = 4 + 8 + 12 ∧ (4 : ℝ) + 8 + 12 = 24 := by norm_num

/-! ## Primer 4: Čebišev -/

/-- Primer 4 (formula): Čebišev za n = 3; »enako urejeni« pomeni, da imata razliki para povsod enak predznak.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#cebisev-tri
besedilo: »Čebišev za $n = 3$: $(a_1 + a_2 + a_3)(b_1 + b_2 + b_3) \le 3(a_1 b_1 + a_2 b_2 + a_3 b_3)$ za enako urejeni zaporedji« -/
theorem cebisev_tri {a₁ a₂ a₃ b₁ b₂ b₃ : ℝ} (h12 : 0 ≤ (a₁ - a₂) * (b₁ - b₂))
    (h23 : 0 ≤ (a₂ - a₃) * (b₂ - b₃)) (h13 : 0 ≤ (a₁ - a₃) * (b₁ - b₃)) :
    (a₁ + a₂ + a₃) * (b₁ + b₂ + b₃) ≤ 3 * (a₁ * b₁ + a₂ * b₂ + a₃ * b₃) := by nlinarith

example := cebisev_tri (a₁ := 1) (a₂ := 2) (a₃ := 3) (b₁ := 4) (b₂ := 5) (b₃ := 6)
  (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4, korak 1: a³ = a·a², kvadriranje je na pozitivnih naraščajoče, zato je (u) enako urejeno kot (u²).
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#kubi-enako-urejeni
besedilo: »Zapišemo $a^3 = a \cdot a^2$. Zaporedji $(a, b, c)$ in $(a^2, b^2, c^2)$ sta enako urejeni, ker je kvadriranje pri pozitivnih številih naraščajoče.« -/
theorem kubi_enako_urejeni {u : Fin 3 → ℝ} (hu : ∀ i, 0 < u i) :
    (∀ i, u i ^ 3 = u i * u i ^ 2) ∧ StrictMonoOn (fun t : ℝ => t ^ 2) (Set.Ioi 0) ∧
      Monovary u (fun i => u i ^ 2) := by
  refine ⟨fun i => by ring, fun s hs t _ hst => ?_, fun i j h => ?_⟩
  · exact pow_lt_pow_left₀ hst (le_of_lt hs) two_ne_zero
  · exact (lt_of_pow_lt_pow_left₀ 2 (hu j).le h).le

example := kubi_enako_urejeni (u := ![1, 2, 3]) (by intro i; fin_cases i <;> norm_num)

/-- Identiteta za korak s Čebiševim: 3Σa³ − (Σa)(Σa²) = Σ(a − b)²(a + b).
pomozno -/
theorem kubi_razlika (a b c : ℝ) :
    3 * (a ^ 3 + b ^ 3 + c ^ 3) - (a + b + c) * (a ^ 2 + b ^ 2 + c ^ 2) =
      (a - b) ^ 2 * (a + b) + (b - c) ^ 2 * (b + c) + (c - a) ^ 2 * (c + a) := by ring

/-- Primer 4, korak 2.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#kubi-cebisev
besedilo: »Čebišev: $(a + b + c)(a^2 + b^2 + c^2) \le 3(a^3 + b^3 + c^3)$.« -/
theorem kubi_cebisev {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    (a + b + c) * (a ^ 2 + b ^ 2 + c ^ 2) ≤ 3 * (a ^ 3 + b ^ 3 + c ^ 3) := by
  have h := kubi_razlika a b c
  have : 0 ≤ (a - b) ^ 2 * (a + b) + (b - c) ^ 2 * (b + c) + (c - a) ^ 2 * (c + a) := by positivity
  linarith

example := kubi_cebisev (a := 1) (b := 1) (c := 1) one_pos one_pos one_pos

/-- Primer 4, dokazana trditev naloge.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#kubi-trditev
besedilo: »je $a^3 + b^3 + c^3 \ge a^2 + b^2 + c^2$.« -/
theorem kubi_trditev {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (h : a + b + c = 3) :
    a ^ 3 + b ^ 3 + c ^ 3 ≥ a ^ 2 + b ^ 2 + c ^ 2 := by
  have := kubi_cebisev ha hb hc
  rw [h] at this
  linarith

example := kubi_trditev (a := 1) (b := 1) (c := 1) one_pos one_pos one_pos (by norm_num)

/-- Primer 4, rešitev: leva stran je 3(a² + b² + c²), neenakost in enakost natanko pri a = b = c = 1.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#kubi-konec
besedilo: »Leva stran je $3(a^2 + b^2 + c^2)$, zato po deljenju s $3$ dobimo $a^2 + b^2 + c^2 \le a^3 + b^3 + c^3$. Enakost velja pri $a = b = c = 1$, ko so vsi členi enaki.« -/
theorem kubi_konec {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (h : a + b + c = 3) :
    (a + b + c) * (a ^ 2 + b ^ 2 + c ^ 2) = 3 * (a ^ 2 + b ^ 2 + c ^ 2) ∧
      a ^ 2 + b ^ 2 + c ^ 2 ≤ a ^ 3 + b ^ 3 + c ^ 3 ∧
      (a ^ 2 + b ^ 2 + c ^ 2 = a ^ 3 + b ^ 3 + c ^ 3 ↔ a = 1 ∧ b = 1 ∧ c = 1) := by
  refine ⟨by rw [h], kubi_trditev ha hb hc h, fun he => ?_, ?_⟩
  · have hr := kubi_razlika a b c
    rw [h, he] at hr
    have p1 : 0 ≤ (a - b) ^ 2 * (a + b) := by positivity
    have p2 : 0 ≤ (b - c) ^ 2 * (b + c) := by positivity
    have p3 : 0 ≤ (c - a) ^ 2 * (c + a) := by positivity
    have q1 : (a - b) ^ 2 * (a + b) = 0 := by linarith
    have q2 : (b - c) ^ 2 * (b + c) = 0 := by linarith
    have r1 : a - b = 0 := by
      rcases mul_eq_zero.mp q1 with h | h
      · exact pow_eq_zero_iff two_ne_zero |>.mp h
      · linarith
    have r2 : b - c = 0 := by
      rcases mul_eq_zero.mp q2 with h | h
      · exact pow_eq_zero_iff two_ne_zero |>.mp h
      · linarith
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨rfl, rfl, rfl⟩; norm_num

example := kubi_konec (a := 1 / 2) (b := 1) (c := 3 / 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Tipične napake in povzetek -/

/-- Tipična napaka: pri a = −1, b = 0 neenakost ne velja; −1 < 0, a (−1)² > 0².
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#napaka-urejenost
besedilo: »Pri negativnih številih to ne drži: $a^3 + b^3 \ge a^2 b + a b^2$ pri $a = -1$, $b = 0$ ne velja.« -/
theorem napaka_urejenost :
    ¬ ((-1 : ℝ) ^ 3 + 0 ^ 3 ≥ (-1) ^ 2 * 0 + (-1) * 0 ^ 2) ∧ (-1 : ℝ) < 0 ∧ (0 : ℝ) ^ 2 < (-1) ^ 2 := by
  norm_num

/-- Tipična napaka: pri bᵢ = t·aᵢ velja enakost (za vsak t); pri t ≠ 0 sta dva člena b enaka natanko, ko sta enaka pripadajoča a.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#napaka-enakost
besedilo: »Enakost velja pri sorazmernih zaporedjih, $b_i = t a_i$; pri $t \ne 0$ je enakost $x = y$ pravilna le, če so enaki tudi pripadajoči $a_i$.« -/
theorem napaka_enakost {n : ℕ} (a : Fin n → ℝ) (t : ℝ) :
    (∑ i, a i * (t * a i)) ^ 2 = (∑ i, a i ^ 2) * ∑ i, (t * a i) ^ 2 ∧
      (t ≠ 0 → ∀ i j, t * a i = t * a j ↔ a i = a j) :=
  ⟨(cs_enakost a (fun i => t * a i)).1 ⟨t, fun _ => rfl⟩, fun ht _ _ => mul_right_inj' ht⟩

example := (napaka_enakost (![1, 2, 2]) 3).2 (by norm_num) 1 2

/-- Tipična napaka: brez kvadrata na levi neenakost odpove pri vsakem a₁ = b₁ = t z 0 < t < 1.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#napaka-brez-kvadrata
besedilo: »Neenakost $a_1 b_1 + \dots + a_n b_n \le (a_1^2 + \dots)(b_1^2 + \dots)$ brez kvadrata na levi ni Cauchy-Schwarz in je pri majhnih številih napačna.« -/
theorem napaka_brez_kvadrata {t : ℝ} (h0 : 0 < t) (h1 : t < 1) :
    ¬ ∑ i : Fin 1, (![t] i) * (![t] i) ≤ (∑ i : Fin 1, (![t] i) ^ 2) * ∑ i : Fin 1, (![t] i) ^ 2 := by
  simp only [Fin.sum_univ_one, Matrix.cons_val_fin_one, not_le]
  have h2 : t ^ 2 < 1 := by nlinarith
  nlinarith [mul_pos (sq_pos_of_pos h0) (sub_pos.mpr h2)]

example := napaka_brez_kvadrata (t := 1 / 2) (by norm_num) (by norm_num)

/-- Tipična napaka: pri y₂ = −1 je leva stran −1/2, desna 4, neenakost ne velja.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#napaka-negativen-imenovalec
besedilo: »Pri negativnem imenovalcu sklep odpove: za $x_1 = x_2 = 1$, $y_1 = 2$, $y_2 = -1$ je leva stran $-\frac{1}{2}$, desna pa $4$.« -/
theorem napaka_negativen_imenovalec :
    (1 : ℝ) ^ 2 / 2 + 1 ^ 2 / (-1) = -(1 / 2) ∧ ((1 : ℝ) + 1) ^ 2 / (2 + -1) = 4 ∧
      ¬ ((1 : ℝ) ^ 2 / 2 + 1 ^ 2 / (-1) ≥ (1 + 1) ^ 2 / (2 + -1)) := by norm_num

/-- Povzetek: Čebišev za enako in za nasprotno urejeni zaporedji.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#povzetek-cebisev
besedilo: »Čebišev: za enako urejeni zaporedji je $(a_1 + \dots + a_n)(b_1 + \dots + b_n) \le n(a_1 b_1 + \dots + a_n b_n)$; za nasprotno urejeni se obrne.« -/
theorem povzetek_cebisev {n : ℕ} (a b : Fin n → ℝ) :
    (Monovary a b → (∑ i, a i) * (∑ i, b i) ≤ n * ∑ i, a i * b i) ∧
      (Antivary a b → n * ∑ i, a i * b i ≤ (∑ i, a i) * (∑ i, b i)) :=
  ⟨cebisev, fun h => (cebisev_nasprotno h).2⟩

example := (povzetek_cebisev (n := 3) (fun i => (i : ℝ)) (fun i => (i : ℝ))).1 (fun _ _ h => h.le)

/-- Povzetek: Cauchy-Schwarz z enakostjo pri sorazmernih zaporedjih (za a ≠ 0 natanko tedaj).
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#povzetek-cs
besedilo: »Cauchy-Schwarz: $(a_1 b_1 + \dots + a_n b_n)^2 \le (a_1^2 + \dots + a_n^2)(b_1^2 + \dots + b_n^2)$, enakost pri sorazmernih zaporedjih.« -/
theorem povzetek_cs {n : ℕ} (a b : Fin n → ℝ) :
    (∑ i, a i * b i) ^ 2 ≤ (∑ i, a i ^ 2) * ∑ i, b i ^ 2 ∧
      ((∃ t : ℝ, ∀ i, b i = t * a i) → (∑ i, a i * b i) ^ 2 = (∑ i, a i ^ 2) * ∑ i, b i ^ 2) ∧
      (a ≠ 0 → (∑ i, a i * b i) ^ 2 = (∑ i, a i ^ 2) * ∑ i, b i ^ 2 → ∃ t : ℝ, ∀ i, b i = t * a i) :=
  ⟨cauchy_schwarz a b, cs_enakost a b⟩

example := (povzetek_cs (![1, 2]) (![2, 4])).2.1 ⟨2, by intro i; fin_cases i <;> norm_num⟩

/-- Povzetek: Engelova oblika.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#povzetek-engel
besedilo: »Engelova oblika: $\sum \frac{x_i^2}{y_i} \ge \frac{(\sum x_i)^2}{\sum y_i}$ za pozitivne $y_i$.« -/
theorem povzetek_engel {n : ℕ} (x : Fin n → ℝ) {y : Fin n → ℝ} (hy : ∀ i, 0 < y i) :
    ∑ i, x i ^ 2 / y i ≥ (∑ i, x i) ^ 2 / ∑ i, y i := engel x hy

example := povzetek_engel (n := 2) (![1, 2]) (y := fun _ => 1) (fun _ => one_pos)

/-- Zakaj deluje: senca |a·b|/|b| je dolga največ |a|, predznačena dolžina je (a·b)/|b|, skalarni produkt je senca krat |b| in ne preseže |a|·|b|.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#senca
besedilo: »njena senca na tleh v smeri $b$ je dolga največ toliko kot palica. Skalarni produkt $a_1 b_1 + \dots + a_n b_n$ je dolžina sence, pomnožena z dolžino $|b|$, zato ne preseže $|a| \cdot |b|$.« -/
theorem senca {n : ℕ} (a b : Fin n → ℝ) (hb : 0 < √(∑ i, b i ^ 2)) :
    |∑ i, a i * b i| / √(∑ i, b i ^ 2) ≤ √(∑ i, a i ^ 2) ∧
      (∑ i, a i * b i) / √(∑ i, b i ^ 2) ≤ √(∑ i, a i ^ 2) ∧
      ∑ i, a i * b i = (∑ i, a i * b i) / √(∑ i, b i ^ 2) * √(∑ i, b i ^ 2) ∧
      ∑ i, a i * b i ≤ √(∑ i, a i ^ 2) * √(∑ i, b i ^ 2) ∧
      |∑ i, a i * b i| ≤ √(∑ i, a i ^ 2) * √(∑ i, b i ^ 2) := by
  have h := Real.sum_mul_le_sqrt_mul_sqrt univ a b
  have h' : |∑ i, a i * b i| ≤ √(∑ i, a i ^ 2) * √(∑ i, b i ^ 2) := by
    rw [← Real.sqrt_mul (sum_nonneg fun i _ => sq_nonneg _)]
    exact Real.abs_le_sqrt (cauchy_schwarz a b)
  exact ⟨(div_le_iff₀ hb).mpr h', (div_le_iff₀ hb).mpr h, (div_mul_cancel₀ _ hb.ne').symm, h, h'⟩

example := senca (n := 1) (![3]) (![1]) (by simp)

/-- Vsakdanji primer: prihranek 33,5 je največji, 20,5 pa najmanjši med vsemi razporeditvami kuponov.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#kuponi
besedilo: »Največji kupon daš najdražjemu izdelku: prihranek je $0{,}3 \cdot 80 + 0{,}2 \cdot 40 + 0{,}1 \cdot 15 = 33{,}5$ evra. Če bi kupone razdelil obratno, bi prihranil le $0{,}1 \cdot 80 + 0{,}2 \cdot 40 + 0{,}3 \cdot 15 = 20{,}5$ evra.« -/
theorem kuponi :
    (0.3 : ℝ) * 80 + 0.2 * 40 + 0.1 * 15 = 33.5 ∧ (0.1 : ℝ) * 80 + 0.2 * 40 + 0.3 * 15 = 20.5 ∧
      (∀ σ : Equiv.Perm (Fin 3), ∑ i, (![15, 40, 80] i : ℕ) * ![10, 20, 30] (σ i) ≤ 3350) ∧
      (∀ σ : Equiv.Perm (Fin 3), 2050 ≤ ∑ i, (![15, 40, 80] i : ℕ) * ![10, 20, 30] (σ i)) :=
  ⟨by norm_num, by norm_num, by decide, by decide⟩

/-! ## Preveri se -/

/-- Preveri se: Cauchy-Schwarz za n = 2 velja za vsa realna števila.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#kviz-cs-dva
besedilo: »To je Cauchy-Schwarz za $n = 2$ in velja za vsa realna števila, tudi negativna.« -/
theorem kviz_cs_dva (a b c d : ℝ) : (a * c + b * d) ^ 2 ≤ (a ^ 2 + b ^ 2) * (c ^ 2 + d ^ 2) := by
  nlinarith [sq_nonneg (a * d - b * c)]

/-- Preveri se: Cauchy-Schwarz z (1, 1, 1) in (a, b, c) da (a + b + c)² ≤ 3(a² + b² + c²) za vsa realna števila.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#kviz-enke
besedilo: »To je Cauchy-Schwarz z $(1, 1, 1)$ in $(a, b, c)$; velja za vsa realna števila.« -/
theorem kviz_enke (a b c : ℝ) :
    (1 * a + 1 * b + 1 * c) ^ 2 ≤ (1 ^ 2 + 1 ^ 2 + 1 ^ 2) * (a ^ 2 + b ^ 2 + c ^ 2) ∧
      (a + b + c) ^ 2 ≤ 3 * (a ^ 2 + b ^ 2 + c ^ 2) := by
  have h := (cs_tri 1 1 1 a b c).1
  exact ⟨h, by linarith⟩

/-- Preveri se: protiprimer, razlika strani, natančen pogoj; za nenegativna a, b sta (a, b) in (a², b²) enako urejena.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#kviz-razlika
besedilo: »Pri $a = -1$, $b = 0$ je leva stran $-1$, desna $0$. Razlika obeh strani je $(a + b)(a - b)^2$, zato neenakost velja natanko pri $a + b \ge 0$ ali $a = b$. Za nenegativna števila jo da že neenakost urejanja, ker sta takrat $(a, b)$ in $(a^2, b^2)$ enako urejena.« -/
theorem kviz_razlika (a b : ℝ) :
    ((-1 : ℝ) ^ 3 + 0 ^ 3 = -1 ∧ (-1 : ℝ) ^ 2 * 0 + (-1) * 0 ^ 2 = 0) ∧
      (a ^ 3 + b ^ 3) - (a ^ 2 * b + a * b ^ 2) = (a + b) * (a - b) ^ 2 ∧
      (a ^ 3 + b ^ 3 ≥ a ^ 2 * b + a * b ^ 2 ↔ 0 ≤ a + b ∨ a = b) ∧
      (0 ≤ a → 0 ≤ b → 0 ≤ (a - b) * (a ^ 2 - b ^ 2) ∧ a * a ^ 2 + b * b ^ 2 ≥ a * b ^ 2 + b * a ^ 2) := by
  have hr : (a ^ 3 + b ^ 3) - (a ^ 2 * b + a * b ^ 2) = (a + b) * (a - b) ^ 2 := by ring
  refine ⟨by norm_num, hr, ⟨fun h => ?_, fun h => ?_⟩, fun ha hb => ?_⟩
  · by_cases hab : a = b
    · exact Or.inr hab
    · have : 0 < (a - b) ^ 2 := by have := sub_ne_zero.mpr hab; positivity
      exact Or.inl (nonneg_of_mul_nonneg_left (by linarith) this)
  · rcases h with h | rfl
    · linarith [mul_nonneg h (sq_nonneg (a - b))]
    · linarith
  · have : 0 ≤ (a - b) * (a ^ 2 - b ^ 2) := by
      have e : (a - b) * (a ^ 2 - b ^ 2) = (a - b) ^ 2 * (a + b) := by ring
      rw [e]; positivity
    exact ⟨this, by linarith⟩

example := (kviz_razlika 1 2).2.2.2 (by norm_num) (by norm_num)

/-- Preveri se: 14² = 196 in vsota kvadratov koeficientov 49.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#kviz-49
besedilo: »To je $14^2$. Deliti moraš še z $2^2 + 3^2 + 6^2 = 49$.« -/
theorem kviz_49 : (14 : ℝ) ^ 2 = 196 ∧ (2 : ℝ) ^ 2 + 3 ^ 2 + 6 ^ 2 = 49 ∧ (196 : ℝ) / 49 = 4 := by norm_num

/-- Preveri se: pri 2x + 3y + 6z = 14 je x² + y² + z² ≥ 4, enakost natanko pri (2/7)(2, 3, 6).
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#kviz-najmanjsa
besedilo: »$14^2 \le 49(x^2 + y^2 + z^2)$, torej $x^2 + y^2 + z^2 \ge 4$. Enakost pri $(x, y, z) = t(2, 3, 6)$ s $t = \frac{2}{7}$.« -/
theorem kviz_najmanjsa {x y z : ℝ} (h : 2 * x + 3 * y + 6 * z = 14) :
    (14 : ℝ) ^ 2 ≤ 49 * (x ^ 2 + y ^ 2 + z ^ 2) ∧ x ^ 2 + y ^ 2 + z ^ 2 ≥ 4 ∧
      (x ^ 2 + y ^ 2 + z ^ 2 = 4 ↔ x = 2 / 7 * 2 ∧ y = 2 / 7 * 3 ∧ z = 2 / 7 * 6) := by
  have h0 : x ^ 2 + y ^ 2 + z ^ 2 - 4 = (x - 4 / 7) ^ 2 + (y - 6 / 7) ^ 2 + (z - 12 / 7) ^ 2 := by
    linear_combination (4 / 7) * h
  have hx := sq_nonneg (x - 4 / 7)
  have hy := sq_nonneg (y - 6 / 7)
  have hz := sq_nonneg (z - 12 / 7)
  refine ⟨by linarith, by linarith, fun he => ?_, ?_⟩
  · have ex : (x - 4 / 7) ^ 2 = 0 := by linarith
    have ey : (y - 6 / 7) ^ 2 = 0 := by linarith
    have ez : (z - 12 / 7) ^ 2 = 0 := by linarith
    rw [pow_eq_zero_iff two_ne_zero] at ex ey ez
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨rfl, rfl, rfl⟩; norm_num

example := kviz_najmanjsa (x := 4 / 7) (y := 6 / 7) (z := 12 / 7) (by norm_num)

/-- Preveri se: 40 pred zamenjavo, 44 po njej, razlika 4.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#kviz-zamenjava
besedilo: »Pred zamenjavo je $1 \cdot 2 + 3 \cdot 6 + 5 \cdot 4 = 40$, po njej $1 \cdot 2 + 3 \cdot 4 + 5 \cdot 6 = 44$. Razlika je $(5 - 3)(6 - 4) = 4$.« -/
theorem kviz_zamenjava : (1 : ℝ) * 2 + 3 * 6 + 5 * 4 = 40 ∧ (1 : ℝ) * 2 + 3 * 4 + 5 * 6 = 44 ∧
    (44 : ℝ) - 40 = (5 - 3) * (6 - 4) ∧ ((5 : ℝ) - 3) * (6 - 4) = 4 := by norm_num

/-- Preveri se: 4 = 2², zato je 1/x + 4/y = 1²/x + 2²/y.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#kviz-zapis
besedilo: »Zapis je pravilen: $4 = 2^2$.« -/
theorem kviz_zapis (x y : ℝ) : (4 : ℝ) = 2 ^ 2 ∧ 1 / x + 4 / y = 1 ^ 2 / x + 2 ^ 2 / y := by
  norm_num

/-- Preveri se: Engel pri x, y > 0, x + y = 1 da vsaj (1 + 2)² = 9.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#kviz-engel
besedilo: »Engelova oblika je uporabljena pravilno: $x, y > 0$, števca $1$ in $2$, $(1 + 2)^2 = 9$.« -/
theorem kviz_engel {x y : ℝ} (hx : 0 < x) (hy : 0 < y) (h : x + y = 1) :
    (1 : ℝ) ^ 2 / x + 2 ^ 2 / y ≥ (1 + 2) ^ 2 / (x + y) ∧ ((1 : ℝ) + 2) ^ 2 / (x + y) = 9 ∧
      ((1 : ℝ) + 2) ^ 2 = 9 := by
  have := engel (n := 2) ![1, 2] (y := ![x, y]) (by intro i; fin_cases i <;> simpa)
  refine ⟨by simpa [Fin.sum_univ_two] using this, by rw [h]; norm_num, by norm_num⟩

example := kviz_engel (x := 1 / 3) (y := 2 / 3) (by norm_num) (by norm_num) (by norm_num)

/-- Preveri se: 1/x = 2/y ⇔ y = 2x ⇔ (1/3, 2/3); tam je vrednost 9 (in samo tam), pri x = y = 1/2 je 10.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#kviz-enakost
besedilo: »Enakost velja pri $\frac{1}{x} = \frac{2}{y}$, torej $y = 2x$: $x = \frac{1}{3}$, $y = \frac{2}{3}$, kjer je vrednost $3 + 6 = 9$. Pri $x = y = \frac{1}{2}$ dobiš $2 + 8 = 10$.« -/
theorem kviz_enakost {x y : ℝ} (hx : 0 < x) (hy : 0 < y) (h : x + y = 1) :
    (1 / x + 4 / y = 9 ↔ 1 / x = 2 / y) ∧ (1 / x = 2 / y ↔ y = 2 * x) ∧
      (y = 2 * x ↔ x = 1 / 3 ∧ y = 2 / 3) ∧
      (1 : ℝ) / (1 / 3) + 4 / (2 / 3) = 3 + 6 ∧ (3 : ℝ) + 6 = 9 ∧
      (1 : ℝ) / (1 / 2) + 4 / (1 / 2) = 2 + 8 ∧ (2 : ℝ) + 8 = 10 := by
  have e2 : 1 / x = 2 / y ↔ y = 2 * x := by
    rw [div_eq_div_iff hx.ne' hy.ne']
    constructor <;> intro h <;> linarith
  refine ⟨?_, e2, ⟨fun h' => ⟨by linarith, by linarith⟩, fun h' => by linarith [h'.1, h'.2]⟩, by norm_num⟩
  rw [e2]
  have hy' : y = 1 - x := by linarith
  rw [div_add_div _ _ hx.ne' hy.ne', div_eq_iff (by positivity)]
  constructor
  · intro he
    have : (3 * x - 1) ^ 2 = 0 := by rw [hy'] at he; linarith
    have := pow_eq_zero_iff two_ne_zero |>.mp this
    linarith
  · intro he
    have : x = 1 / 3 := by linarith
    rw [he, this]; norm_num

example := kviz_enakost (x := 1 / 3) (y := 2 / 3) (by norm_num) (by norm_num) (by norm_num)

/-- Simulacija: širine 1, 2, 4, 7 in višine 2, 3, 5, 6; med vsemi razporeditvami je največja vsota 70, najmanjša 42, kvadrat vsote pa nikoli večji od 70 · 74 = 5180.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#simulacija
besedilo: »Opazi: največja vsota je $70$, najmanjša $42$, kvadrat vsote produktov pa nikoli ne preseže $5180$.« -/
theorem simulacija : ((∃ σ : Equiv.Perm (Fin 4), ∑ i, (![1, 2, 4, 7] i : ℕ) * ![2, 3, 5, 6] (σ i) = 70) ∧
      ∀ σ : Equiv.Perm (Fin 4), ∑ i, (![1, 2, 4, 7] i : ℕ) * ![2, 3, 5, 6] (σ i) ≤ 70) ∧
    ((∃ σ : Equiv.Perm (Fin 4), ∑ i, (![1, 2, 4, 7] i : ℕ) * ![2, 3, 5, 6] (σ i) = 42) ∧
      ∀ σ : Equiv.Perm (Fin 4), 42 ≤ ∑ i, (![1, 2, 4, 7] i : ℕ) * ![2, 3, 5, 6] (σ i)) ∧
    (∀ σ : Equiv.Perm (Fin 4), (∑ i, (![1, 2, 4, 7] i : ℕ) * ![2, 3, 5, 6] (σ i)) ^ 2 ≤ 5180) ∧
      (1 ^ 2 + 2 ^ 2 + 4 ^ 2 + 7 ^ 2) * (2 ^ 2 + 3 ^ 2 + 5 ^ 2 + 6 ^ 2) = 5180 :=
  ⟨⟨⟨1, by decide⟩, by decide⟩, ⟨⟨Fin.revPerm, by decide⟩, by decide⟩, by decide, by norm_num⟩

/-- Zakaj deluje: senca |a·b|/|b| je enako dolga kot palica |a| natanko tedaj, ko je a = t·b (pri b ≠ 0).
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#senca-enakost
besedilo: »Senca je enako dolga kot palica le, ko palica leži v smeri $b$; to je pogoj sorazmernosti.« -/
theorem senca_enakost {n : ℕ} (a b : Fin n → ℝ) (hb : b ≠ 0) :
    |∑ i, a i * b i| / √(∑ i, b i ^ 2) = √(∑ i, a i ^ 2) ↔ ∃ t : ℝ, ∀ i, a i = t * b i := by
  obtain ⟨j, hj⟩ := Function.ne_iff.mp hb
  have hB : 0 < ∑ i, b i ^ 2 :=
    sum_pos' (fun i _ => sq_nonneg _) ⟨j, Finset.mem_univ j, by have : b j ≠ 0 := hj; positivity⟩
  have hA : 0 ≤ ∑ i, a i ^ 2 := sum_nonneg fun i _ => sq_nonneg _
  have hs : ∑ i, a i * b i = ∑ i, b i * a i := sum_congr rfl fun i _ => mul_comm _ _
  rw [div_eq_iff (Real.sqrt_pos.mpr hB).ne', ← Real.sqrt_mul hA, eq_comm,
    Real.sqrt_eq_iff_mul_self_eq (mul_nonneg hA hB.le) (abs_nonneg _), abs_mul_abs_self, ← sq, hs, mul_comm (∑ i, a i ^ 2)]
  exact ⟨fun h => (cs_enakost b a).2 hb h.symm, fun h => ((cs_enakost b a).1 h).symm⟩

example := senca_enakost (![2, 4]) (![1, 2]) (fun h => by simpa using congrFun h 0)

/-- Razlaga 4, Čebišev s povprečji.
trditev: MAT-TEK-SS/cauchy-schwarzeva-neenakost-in-urejanje#cebisev-povprecji
besedilo: »Z besedami: povprečje produktov je vsaj produkt povprečij.« -/
theorem cebisev_povprecji {n : ℕ} (hn : n ≠ 0) {a b : Fin n → ℝ} (h : Monovary a b) :
    (∑ i, a i) / n * ((∑ i, b i) / n) ≤ (∑ i, a i * b i) / n := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast Nat.pos_of_ne_zero hn
  rw [div_mul_div_comm, div_le_div_iff₀ (by positivity) hn']
  nlinarith [mul_le_mul_of_nonneg_right (cebisev h) hn'.le]

example := cebisev_povprecji (n := 3) (by norm_num) (a := fun i => (i : ℝ)) (b := fun i => (i : ℝ)) (fun _ _ h => h.le)

end Evklid.Lekcije.MAT_TEK_SS.CauchySchwarzevaNeenakostInUrejanje
